/*
 * Copyright (C) 2026 RenoDX contributors
 * SPDX-License-Identifier: MIT
 */

#pragma once

#include <algorithm>
#include <cstdint>
#include <map>
#include <optional>
#include <span>
#include <utility>
#include <vector>

#include <include/reshade_api.hpp>

#include "./aurora_session.hpp"

namespace renodx::games::crimsondesert::sky_sun {

struct SceneBinding {
  uint32_t param;
  uint32_t binding;
  bool root;
};

// Resolve while the layout-creation arguments are alive. Retain values only;
// descriptor range arrays belong to the caller and may be temporary.
inline std::optional<SceneBinding> ResolveSceneBinding(std::span<const reshade::api::pipeline_layout_param> params) {
  std::optional<SceneBinding> result;
  for (uint32_t p = 0; p < params.size() && !result; ++p) {
    const auto& param = params[p];
    const auto find = [&](const reshade::api::descriptor_range& range, bool root) {
      using reshade::api::shader_stage;
      if (range.type != reshade::api::descriptor_type::constant_buffer
          || (range.visibility & shader_stage::compute) != shader_stage::compute
          || range.dx_register_space != kSceneSunSpace || range.dx_register_index > kSceneSunRegister
          || kSceneSunRegister - range.dx_register_index >= range.count) return;
      const uint64_t binding = uint64_t{range.binding} + kSceneSunRegister - range.dx_register_index;
      if (binding <= UINT32_MAX) result = SceneBinding{p, static_cast<uint32_t>(binding), root};
    };
    using reshade::api::pipeline_layout_param_type;
    switch (param.type) {
      case pipeline_layout_param_type::push_descriptors:
        find(param.push_descriptors, true);
        break;
      case pipeline_layout_param_type::descriptor_table:
      case pipeline_layout_param_type::push_descriptors_with_ranges:
        if (param.descriptor_table.ranges == nullptr) break;
        for (uint32_t r = 0; r < param.descriptor_table.count; ++r) {
          find(param.descriptor_table.ranges[r], param.type == pipeline_layout_param_type::push_descriptors_with_ranges);
        }
        break;
      case pipeline_layout_param_type::descriptor_table_with_static_samplers:
      case pipeline_layout_param_type::push_descriptors_with_static_samplers:
        if (param.descriptor_table_with_static_samplers.ranges == nullptr) break;
        for (uint32_t r = 0; r < param.descriptor_table_with_static_samplers.count; ++r) {
          find(param.descriptor_table_with_static_samplers.ranges[r],
               param.type == pipeline_layout_param_type::push_descriptors_with_static_samplers);
        }
        break;
      default:
        break;
    }
  }
  return result;
}

// Retain only CBVs large enough to contain the solar data. Texture descriptors
// occupy no storage, even in large bindless heaps. The caller supplies locking.
class SceneDescriptors {
 public:
  using Buffer = reshade::api::buffer_range;
  using Key = std::pair<uint64_t, uint32_t>;

  [[nodiscard]] bool Empty() const { return buffers_.empty(); }
  [[nodiscard]] size_t Size() const { return buffers_.size(); }

  [[nodiscard]] Buffer Find(uint64_t heap, uint32_t offset) const {
    const auto it = buffers_.find({heap, offset});
    return it == buffers_.end() ? Buffer{} : it->second;
  }

  void Update(uint64_t heap, uint32_t offset, uint32_t count, const Buffer* buffers) {
    if (buffers == nullptr) {
      Erase(heap, offset, count);
      return;
    }
    const uint64_t end = End(offset, count);
    for (uint64_t slot = offset; slot < end; ++slot) {
      const Key key{heap, static_cast<uint32_t>(slot)};
      const auto& buffer = buffers[slot - offset];
      if (buffer.buffer.handle != 0 && buffer.size >= kSceneSunBytes) {
        buffers_.insert_or_assign(key, buffer);
      } else {
        buffers_.erase(key);
      }
    }
  }

  void Copy(uint64_t source_heap, uint32_t source_offset,
            uint64_t dest_heap, uint32_t dest_offset, uint32_t count) {
    const uint64_t source_end = End(source_offset, count);
    const uint64_t dest_end = End(dest_offset, count);
    copy_scratch_.clear();
    for (auto it = buffers_.lower_bound({source_heap, source_offset});
         it != buffers_.end() && it->first.first == source_heap && it->first.second < source_end; ++it) {
      const uint64_t dest = uint64_t{dest_offset} + it->first.second - source_offset;
      if (dest < dest_end) copy_scratch_.push_back({{dest_heap, static_cast<uint32_t>(dest)}, it->second});
    }
    // Untracked source slots represent non-scene descriptors and must erase
    // any previous CBVs at the destination. Snapshot first for overlapping ranges.
    auto dest = buffers_.lower_bound({dest_heap, dest_offset});
    for (const auto& entry : copy_scratch_) {
      while (dest != buffers_.end() && dest->first < entry.first) dest = buffers_.erase(dest);
      if (dest != buffers_.end() && dest->first == entry.first) {
        dest->second = entry.second;
        ++dest;
      } else {
        buffers_.emplace_hint(dest, entry);
      }
    }
    while (dest != buffers_.end() && dest->first.first == dest_heap && dest->first.second < dest_end) {
      dest = buffers_.erase(dest);
    }
  }

 private:
  static uint64_t End(uint32_t offset, uint32_t count) {
    return std::min(uint64_t{offset} + count, uint64_t{UINT32_MAX} + 1);
  }

  void Erase(uint64_t heap, uint32_t offset, uint32_t count) {
    const uint64_t end = End(offset, count);
    auto it = buffers_.lower_bound({heap, offset});
    while (it != buffers_.end() && it->first.first == heap && it->first.second < end) it = buffers_.erase(it);
  }

  std::map<Key, Buffer> buffers_;
  std::vector<std::pair<Key, Buffer>> copy_scratch_;
};

}  // namespace renodx::games::crimsondesert::sky_sun
