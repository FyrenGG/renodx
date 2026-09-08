/*
 * Copyright (C) 2026 RenoDX contributors
 * SPDX-License-Identifier: MIT
 */

#pragma once

#include <chrono>
#include <mutex>
#include <optional>
#include <shared_mutex>
#include <unordered_map>

#include "../../utils/shader.hpp"
#include "./aurora_session.hpp"
#include "./sky_sun_descriptors.hpp"

namespace renodx::games::crimsondesert::sky_sun {

struct __declspec(uuid("fbf0494e-5e9d-4545-b5c3-e6c887f0741e")) DeviceData {
  SceneDescriptors descriptors;
  std::shared_mutex mutex;
  std::unordered_map<uint64_t, SceneBinding> scene_bindings;
  std::shared_mutex layout_mutex;
};

struct __declspec(uuid("c2e3b7e4-1894-4a20-a787-dde4107d5352")) CommandListData {
  reshade::api::pipeline_layout layout = {0};
  std::optional<SceneBinding> scene;
  reshade::api::buffer_range root_buffer = {};
  reshade::api::descriptor_table table = {0};

  void Clear() {
    layout = {0};
    scene.reset();
    root_buffer = {};
    table = {0};
  }
};

inline std::mutex sample_mutex;
inline std::optional<SceneSunSample> pending_sample;
inline AuroraSampleGate sample_gate;

inline std::optional<SceneSunSample> Consume(bool enabled) {
  const std::lock_guard lock(sample_mutex);
  auto sample = pending_sample;
  pending_sample.reset();
  const auto now_ms = std::chrono::duration_cast<std::chrono::milliseconds>(
                          std::chrono::steady_clock::now().time_since_epoch()).count();
  sample_gate.OnPresent(enabled, now_ms);
  return sample;
}

inline void OnInitDevice(reshade::api::device* device) {
  if (device->get_api() == reshade::api::device_api::d3d12) renodx::utils::data::Create<DeviceData>(device);
}

inline void OnDestroyDevice(reshade::api::device* device) {
  renodx::utils::data::Delete<DeviceData>(device);
}

inline void OnInitPipelineLayout(reshade::api::device* device, uint32_t count,
                                 const reshade::api::pipeline_layout_param* params,
                                 reshade::api::pipeline_layout layout) {
  auto* data = renodx::utils::data::Get<DeviceData>(device);
  if (data == nullptr || layout.handle == 0) return;
  const auto scene = ResolveSceneBinding({params, count});
  const std::unique_lock lock(data->layout_mutex);
  if (scene) data->scene_bindings.insert_or_assign(layout.handle, *scene);
  else data->scene_bindings.erase(layout.handle);
}

inline void OnDestroyPipelineLayout(reshade::api::device* device, reshade::api::pipeline_layout layout) {
  if (auto* data = renodx::utils::data::Get<DeviceData>(device)) {
    const std::unique_lock lock(data->layout_mutex);
    data->scene_bindings.erase(layout.handle);
  }
}

inline bool OnUpdateDescriptorTables(reshade::api::device* device, uint32_t count,
                                     const reshade::api::descriptor_table_update* updates) {
  if (count == 0) return false;
  auto* data = renodx::utils::data::Get<DeviceData>(device);
  if (data == nullptr) return false;
  const std::unique_lock lock(data->mutex);
  for (uint32_t i = 0; i < count; ++i) {
    const auto& update = updates[i];
    const bool cbv = update.type == reshade::api::descriptor_type::constant_buffer;
    if (update.count == 0 || (!cbv && data->descriptors.Empty())) continue;
    reshade::api::descriptor_heap heap = {};
    uint32_t offset = 0;
    device->get_descriptor_heap_offset(update.table, update.binding, update.array_offset, &heap, &offset);
    data->descriptors.Update(heap.handle, offset, update.count,
                             cbv ? static_cast<const reshade::api::buffer_range*>(update.descriptors) : nullptr);
  }
  return false;
}

inline bool OnCopyDescriptorTables(reshade::api::device* device, uint32_t count,
                                   const reshade::api::descriptor_table_copy* copies) {
  if (count == 0) return false;
  auto* data = renodx::utils::data::Get<DeviceData>(device);
  if (data == nullptr) return false;
  const std::unique_lock lock(data->mutex);
  if (data->descriptors.Empty()) return false;
  for (uint32_t i = 0; i < count; ++i) {
    const auto& copy = copies[i];
    if (copy.count == 0) continue;
    reshade::api::descriptor_heap source_heap = {}, dest_heap = {};
    uint32_t source_offset = 0, dest_offset = 0;
    device->get_descriptor_heap_offset(copy.source_table, copy.source_binding, copy.source_array_offset,
                                       &source_heap, &source_offset);
    device->get_descriptor_heap_offset(copy.dest_table, copy.dest_binding, copy.dest_array_offset,
                                       &dest_heap, &dest_offset);
    data->descriptors.Copy(source_heap.handle, source_offset, dest_heap.handle, dest_offset, copy.count);
  }
  return false;
}

inline void OnInitCommandList(reshade::api::command_list* cmd_list) {
  renodx::utils::data::Create<CommandListData>(cmd_list);
}

inline void OnDestroyCommandList(reshade::api::command_list* cmd_list) {
  renodx::utils::data::Delete<CommandListData>(cmd_list);
}

inline void OnResetCommandList(reshade::api::command_list* cmd_list) {
  if (auto* data = renodx::utils::data::Get<CommandListData>(cmd_list)) data->Clear();
}

inline CommandListData* SetLayout(reshade::api::command_list* cmd_list, reshade::api::pipeline_layout layout) {
  auto* data = renodx::utils::data::Get<CommandListData>(cmd_list);
  if (data == nullptr || data->layout == layout) return data;
  data->Clear();
  data->layout = layout;
  // Cache the resolved value (or its absence) until this command list changes layout.
  if (auto* device_data = renodx::utils::data::Get<DeviceData>(cmd_list->get_device())) {
    const std::shared_lock lock(device_data->layout_mutex);
    if (const auto it = device_data->scene_bindings.find(layout.handle); it != device_data->scene_bindings.end()) {
      data->scene = it->second;
    }
  }
  return data;
}

inline void OnBindDescriptorTables(reshade::api::command_list* cmd_list,
                                   reshade::api::shader_stage stages,
                                   reshade::api::pipeline_layout layout,
                                   uint32_t first, uint32_t count, const reshade::api::descriptor_table* tables) {
  if (!renodx::utils::bitwise::HasFlag(stages, reshade::api::shader_stage::compute)) return;
  auto* data = SetLayout(cmd_list, layout);
  if (data == nullptr || !data->scene || data->scene->root || tables == nullptr) return;
  const auto param = data->scene->param;
  if (param >= first && param - first < count) data->table = tables[param - first];
}

inline void OnPushDescriptors(reshade::api::command_list* cmd_list,
                              reshade::api::shader_stage stages,
                              reshade::api::pipeline_layout layout, uint32_t param_index,
                              const reshade::api::descriptor_table_update& update) {
  if (!renodx::utils::bitwise::HasFlag(stages, reshade::api::shader_stage::compute)) return;
  auto* data = SetLayout(cmd_list, layout);
  if (data == nullptr || !data->scene || !data->scene->root || data->scene->param != param_index
      || update.type != reshade::api::descriptor_type::constant_buffer
      || update.descriptors == nullptr) return;
  const auto binding = data->scene->binding;
  if (binding >= update.binding && binding - update.binding < update.count) {
    data->root_buffer = static_cast<const reshade::api::buffer_range*>(update.descriptors)[binding - update.binding];
  }
}

inline reshade::api::buffer_range FindSceneBuffer(reshade::api::command_list* cmd_list,
                                                 reshade::api::pipeline_layout layout) {
  const auto* bindings = renodx::utils::data::Get<CommandListData>(cmd_list);
  if (bindings == nullptr || bindings->layout != layout || !bindings->scene) return {};
  if (bindings->scene->root) return bindings->root_buffer;
  if (bindings->table.handle == 0) return {};
  auto* device = cmd_list->get_device();
  auto* data = renodx::utils::data::Get<DeviceData>(device);
  if (data == nullptr) return {};
  reshade::api::descriptor_heap heap = {};
  uint32_t offset = 0;
  device->get_descriptor_heap_offset(bindings->table, bindings->scene->binding, 0, &heap, &offset);
  const std::shared_lock lock(data->mutex);
  return data->descriptors.Find(heap.handle, offset);
}

inline void Observe(reshade::api::command_list* cmd_list) {
  if (!sample_gate.TryAcquire()) return;
  auto* device = cmd_list->get_device();
  if (device->get_api() != reshade::api::device_api::d3d12) return;
  // An unreadable source leaves the current night intact; it is never
  // interpreted as daylight or a setting change.
  const std::lock_guard lock(sample_mutex);
  if (pending_sample.has_value()) return;
  auto* shaders = renodx::utils::shader::GetCurrentState(cmd_list);
  if (shaders == nullptr) return;
  auto* compute = renodx::utils::shader::GetCurrentComputeState(shaders);
  renodx::utils::shader::PopulateStageState(compute);
  if (compute->pipeline_details == nullptr) return;
  const auto buffer = FindSceneBuffer(cmd_list, compute->pipeline_details->layout);
  if (buffer.buffer.handle == 0 || buffer.size < kSceneSunBytes) return;
  const auto desc = device->get_resource_desc(buffer.buffer);
  // Reading an upload allocation needs no GPU copy, barrier, fence or wait.
  // Never attempt to map a GPU-only constant buffer.
  if (desc.type != reshade::api::resource_type::buffer
      || (desc.heap != reshade::api::memory_heap::cpu_to_gpu && desc.heap != reshade::api::memory_heap::cpu_only)
      || buffer.offset > desc.buffer.size || kSceneSunBytes > desc.buffer.size - buffer.offset) return;
  void* mapped = nullptr;
  if (!device->map_buffer_region(buffer.buffer, buffer.offset, kSceneSunBytes,
                                 reshade::api::map_access::read_only, &mapped)) return;
  if (mapped != nullptr) pending_sample = DecodeSceneSun({static_cast<const std::byte*>(mapped), kSceneSunBytes});
  device->unmap_buffer_region(buffer.buffer);
}

inline void Use(DWORD reason) {
  if (reason == DLL_PROCESS_ATTACH) {
    reshade::register_event<reshade::addon_event::init_device>(OnInitDevice);
    reshade::register_event<reshade::addon_event::destroy_device>(OnDestroyDevice);
    reshade::register_event<reshade::addon_event::init_pipeline_layout>(OnInitPipelineLayout);
    reshade::register_event<reshade::addon_event::destroy_pipeline_layout>(OnDestroyPipelineLayout);
    reshade::register_event<reshade::addon_event::update_descriptor_tables>(OnUpdateDescriptorTables);
    reshade::register_event<reshade::addon_event::copy_descriptor_tables>(OnCopyDescriptorTables);
    reshade::register_event<reshade::addon_event::init_command_list>(OnInitCommandList);
    reshade::register_event<reshade::addon_event::destroy_command_list>(OnDestroyCommandList);
    reshade::register_event<reshade::addon_event::reset_command_list>(OnResetCommandList);
    reshade::register_event<reshade::addon_event::push_descriptors>(OnPushDescriptors);
    reshade::register_event<reshade::addon_event::bind_descriptor_tables>(OnBindDescriptorTables);
  } else if (reason == DLL_PROCESS_DETACH) {
    reshade::unregister_event<reshade::addon_event::init_device>(OnInitDevice);
    reshade::unregister_event<reshade::addon_event::destroy_device>(OnDestroyDevice);
    reshade::unregister_event<reshade::addon_event::init_pipeline_layout>(OnInitPipelineLayout);
    reshade::unregister_event<reshade::addon_event::destroy_pipeline_layout>(OnDestroyPipelineLayout);
    reshade::unregister_event<reshade::addon_event::update_descriptor_tables>(OnUpdateDescriptorTables);
    reshade::unregister_event<reshade::addon_event::copy_descriptor_tables>(OnCopyDescriptorTables);
    reshade::unregister_event<reshade::addon_event::init_command_list>(OnInitCommandList);
    reshade::unregister_event<reshade::addon_event::destroy_command_list>(OnDestroyCommandList);
    reshade::unregister_event<reshade::addon_event::reset_command_list>(OnResetCommandList);
    reshade::unregister_event<reshade::addon_event::push_descriptors>(OnPushDescriptors);
    reshade::unregister_event<reshade::addon_event::bind_descriptor_tables>(OnBindDescriptorTables);
  }
}

}  // namespace renodx::games::crimsondesert::sky_sun
