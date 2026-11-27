/*
 * Copyright (C) 2026 RenoDX contributors
 * SPDX-License-Identifier: MIT
 */

#pragma once

#include <d3d12.h>

#include <array>
#include <atomic>
#include <chrono>
#include <mutex>
#include <optional>

#include <include/reshade.hpp>

#include "./aurora_session.hpp"

// Reads the sun's height from the game's scene constants.
//
// The game keeps the scene constants its shaders bind in GPU-only memory and fills them every frame
// with a buffer copy from memory it writes on the CPU. The observer listens to buffer copies only:
//  - Learning: for a short window it looks at the source of small copies and keeps the destinations
//    whose source holds scene constants, which is a unit sun direction and a frame number that goes
//    up from one frame to the next in the same destination.
//  - Tracking: after that every copy costs one compare with the learned destination, and four times
//    a second the sun is read from the source of a copy into it.
// It never maps GPU-only memory and adds no GPU copy, state change or wait.
namespace renodx::games::crimsondesert::sky_sun {

inline std::mutex sample_mutex;
inline std::optional<SceneSunSample> pending_sample;
inline AuroraSampleGate sample_gate;
// Set by Use() when the hooks are attached for this launch.
inline bool attached = false;

// Outcome of the last read attempt, for Debug Logging.
enum class ReadResult : int {
  kNotTried,
  kNoCopySeen,
  kCopySourceNotCpuVisible,
  kNotSunData,
  kNotRepeating,
  kBadRange,
  kMapFailed,
  kSample,
};
inline std::atomic<int> last_result = static_cast<int>(ReadResult::kNotTried);

inline const char* ReadResultText(int result) {
  switch (static_cast<ReadResult>(result)) {
    case ReadResult::kNoCopySeen:     return "the game made no small buffer copy that could hold the scene constants";
    case ReadResult::kCopySourceNotCpuVisible:
      return "the game's small buffer copies come from GPU-only memory";
    case ReadResult::kNotSunData:     return "no buffer copy carried a sun direction";
    case ReadResult::kNotRepeating:
      return "buffer copies carried a sun direction, but none went to the same buffer with a rising frame number";
    case ReadResult::kBadRange:       return "the copy into the scene constants names a range outside its source";
    case ReadResult::kMapFailed:      return "the memory the scene constants are copied from could not be mapped";
    case ReadResult::kSample:         return "reading";
    default:                          return "no buffer copy looked at yet";
  }
}

enum Mode : int { kIdle, kLearn, kTrack };
inline std::atomic<int> mode = kIdle;
// The learned destination of the scene constants' copy. copy_offset is guarded by sample_mutex.
inline std::atomic<uint64_t> copy_target = 0;
inline uint64_t copy_offset = 0;

// Learning looks at copies of this size only. The scene constants are a few kilobytes; geometry and
// texture uploads are skipped unread.
inline constexpr uint64_t kLearnMaxCopyBytes = 16384;
// Copies looked at per frame while a learning window is open.
inline constexpr int kLearnCopiesPerFrame = 512;
// Learning runs for the first 10 s, then for 1 s in every 30 s until it succeeds.
inline constexpr int64_t kLearnFirstWindowMs = 10000;
inline constexpr int64_t kLearnPeriodMs = 30000;
inline constexpr int64_t kLearnWindowMs = 1000;
// Tracking goes back to learning after this long without a sample (the game made a new buffer).
inline constexpr int64_t kLostMs = 5000;

inline std::atomic<int> learn_budget = 0;
// Counts since learning started, for Debug Logging: copies looked at, those from CPU-readable
// memory, those with a sun direction.
inline std::atomic<uint32_t> learn_seen = 0;
inline std::atomic<uint32_t> learn_readable = 0;
inline std::atomic<uint32_t> learn_decoded = 0;

// Guarded by sample_mutex.
struct Candidate {
  uint64_t buffer = 0;
  uint64_t offset = 0;
  uint32_t frame = 0;
  unsigned rises = 0;
};
inline std::array<Candidate, 16> candidates = {};
inline size_t candidate_next = 0;
inline int64_t learn_since_ms = 0;
inline int64_t last_sample_ms = 0;

inline int64_t NowMs() {
  return std::chrono::duration_cast<std::chrono::milliseconds>(
             std::chrono::steady_clock::now().time_since_epoch()).count();
}

// The caller holds sample_mutex.
inline void StartLearning(int64_t now_ms) {
  copy_target.store(0, std::memory_order_relaxed);
  candidates = {};
  candidate_next = 0;
  learn_since_ms = now_ms;
  learn_seen.store(0, std::memory_order_relaxed);
  learn_readable.store(0, std::memory_order_relaxed);
  learn_decoded.store(0, std::memory_order_relaxed);
  mode.store(kLearn, std::memory_order_relaxed);
}

// Once per present. Returns the sample read since the last call and runs the learn/track schedule.
inline std::optional<SceneSunSample> Consume(bool enabled) {
  const std::lock_guard lock(sample_mutex);
  auto sample = pending_sample;
  pending_sample.reset();
  const int64_t now_ms = NowMs();
  sample_gate.OnPresent(enabled, now_ms);
  if (!attached) return sample;
  int current = mode.load(std::memory_order_relaxed);
  if (!enabled) {
    if (current != kIdle) {
      learn_budget.store(0, std::memory_order_relaxed);
      mode.store(kIdle, std::memory_order_relaxed);
    }
    return sample;
  }
  if (current == kIdle) {
    if (copy_target.load(std::memory_order_relaxed) != 0) {
      last_sample_ms = now_ms;
      mode.store(current = kTrack, std::memory_order_relaxed);
    } else {
      StartLearning(now_ms);
      current = kLearn;
    }
  }
  if (current == kTrack) {
    if (sample.has_value()) {
      last_sample_ms = now_ms;
    } else if (now_ms - last_sample_ms > kLostMs) {
      StartLearning(now_ms);
      current = kLearn;
    }
  }
  if (current == kLearn) {
    const int64_t elapsed = now_ms - learn_since_ms;
    const bool window = elapsed < kLearnFirstWindowMs || elapsed % kLearnPeriodMs < kLearnWindowMs;
    learn_budget.store(window ? kLearnCopiesPerFrame : 0, std::memory_order_relaxed);
    const uint32_t seen = learn_seen.load(std::memory_order_relaxed);
    const ReadResult why = learn_decoded.load(std::memory_order_relaxed) != 0 ? ReadResult::kNotRepeating
                           : seen == 0                                         ? ReadResult::kNoCopySeen
                           : learn_readable.load(std::memory_order_relaxed) == 0
                               ? ReadResult::kCopySourceNotCpuVisible
                               : ReadResult::kNotSunData;
    last_result.store(static_cast<int>(why), std::memory_order_relaxed);
  }
  return sample;
}

// True when the buffer's memory can be mapped and read on the CPU: upload and readback heaps, custom
// heaps with CPU pages, and GPU upload heaps. Default heaps and reserved resources cannot.
inline bool CpuReadable(reshade::api::resource buffer) {
  constexpr int kGpuUploadHeap = 5;  // D3D12_HEAP_TYPE_GPU_UPLOAD
  D3D12_HEAP_PROPERTIES heap = {};
  D3D12_HEAP_FLAGS flags = D3D12_HEAP_FLAG_NONE;
  if (FAILED(reinterpret_cast<ID3D12Resource*>(buffer.handle)->GetHeapProperties(&heap, &flags))) return false;
  switch (heap.Type) {
    case D3D12_HEAP_TYPE_UPLOAD:
    case D3D12_HEAP_TYPE_READBACK:
      return true;
    case D3D12_HEAP_TYPE_CUSTOM:
      return heap.CPUPageProperty == D3D12_CPU_PAGE_PROPERTY_WRITE_COMBINE
             || heap.CPUPageProperty == D3D12_CPU_PAGE_PROPERTY_WRITE_BACK;
    default:
      return static_cast<int>(heap.Type) == kGpuUploadHeap;
  }
}

// Decodes scene constants that start at offset in a CPU-readable buffer. The decode reads 20 bytes;
// upload memory is write-combined and slow to read in bulk.
inline std::optional<SceneSunSample> ReadSun(reshade::api::device* device, reshade::api::resource buffer,
                                             uint64_t offset, ReadResult& result) {
  const auto desc = device->get_resource_desc(buffer);
  if (desc.type != reshade::api::resource_type::buffer
      || offset > desc.buffer.size || kSceneSunBytes > desc.buffer.size - offset) {
    result = ReadResult::kBadRange;
    return std::nullopt;
  }
  void* mapped = nullptr;
  if (!device->map_buffer_region(buffer, offset, kSceneSunBytes, reshade::api::map_access::read_only, &mapped)
      || mapped == nullptr) {
    result = ReadResult::kMapFailed;
    return std::nullopt;
  }
  const auto sample = DecodeSceneSun({static_cast<const std::byte*>(mapped), kSceneSunBytes});
  device->unmap_buffer_region(buffer);
  result = sample.has_value() ? ReadResult::kSample : ReadResult::kNotSunData;
  return sample;
}

// One small copy inside a learning window. The destination is learned once its source has held a
// sun direction three times with the frame number rising by a few frames each time.
inline void Learn(reshade::api::device* device, reshade::api::resource source, uint64_t source_offset,
                  reshade::api::resource dest, uint64_t dest_offset) {
  if (device->get_api() != reshade::api::device_api::d3d12
      || learn_budget.fetch_sub(1, std::memory_order_relaxed) <= 0) return;
  learn_seen.fetch_add(1, std::memory_order_relaxed);
  if (!CpuReadable(source)) return;
  learn_readable.fetch_add(1, std::memory_order_relaxed);
  ReadResult result = ReadResult::kNotTried;
  const auto sample = ReadSun(device, source, source_offset, result);
  if (!sample.has_value()) return;
  learn_decoded.fetch_add(1, std::memory_order_relaxed);
  const std::lock_guard lock(sample_mutex);
  if (mode.load(std::memory_order_relaxed) != kLearn) return;
  Candidate* candidate = nullptr;
  for (auto& entry : candidates) {
    if (entry.buffer == dest.handle && entry.offset == dest_offset) candidate = &entry;
  }
  if (candidate == nullptr) {
    candidates[candidate_next] = {dest.handle, dest_offset, sample->frame, 0};
    candidate_next = (candidate_next + 1) % candidates.size();
    return;
  }
  const uint32_t step = sample->frame - candidate->frame;
  if (step == 0) return;  // another view of the same frame
  candidate->rises = step <= 8 ? candidate->rises + 1 : 0;
  candidate->frame = sample->frame;
  if (candidate->rises < 2) return;
  copy_offset = dest_offset;
  copy_target.store(dest.handle, std::memory_order_relaxed);
  last_sample_ms = NowMs();
  if (!pending_sample.has_value()) pending_sample = sample;
  last_result.store(static_cast<int>(ReadResult::kSample), std::memory_order_relaxed);
  learn_budget.store(0, std::memory_order_relaxed);
  mode.store(kTrack, std::memory_order_relaxed);
}

// A copy into the learned destination. Reads at most one sample per permit of the sample gate.
inline void Track(reshade::api::device* device, reshade::api::resource source, uint64_t source_offset,
                  uint64_t dest_offset, uint64_t size) {
  if (size < kSceneSunBytes) return;
  const std::lock_guard lock(sample_mutex);
  if (dest_offset != copy_offset || pending_sample.has_value() || !sample_gate.TryAcquire()) return;
  ReadResult result = ReadResult::kCopySourceNotCpuVisible;
  if (CpuReadable(source)) pending_sample = ReadSun(device, source, source_offset, result);
  last_result.store(static_cast<int>(result), std::memory_order_relaxed);
}

// Every buffer copy the game records passes here. While tracking, and for copies that are not the
// scene constants, the cost is two loads and a compare.
inline bool OnCopyBufferRegion(reshade::api::command_list* cmd_list,
                               reshade::api::resource source, uint64_t source_offset,
                               reshade::api::resource dest, uint64_t dest_offset, uint64_t size) {
  const int current = mode.load(std::memory_order_relaxed);
  if (current == kTrack) {
    if (dest.handle == copy_target.load(std::memory_order_relaxed)) {
      Track(cmd_list->get_device(), source, source_offset, dest_offset, size);
    }
  } else if (current == kLearn && size >= kSceneSunBytes && size <= kLearnMaxCopyBytes
             && learn_budget.load(std::memory_order_relaxed) > 0) {
    Learn(cmd_list->get_device(), source, source_offset, dest, dest_offset);
  }
  return false;
}

// A whole-resource copy, in case the game fills the scene constants that way.
inline bool OnCopyResource(reshade::api::command_list* cmd_list,
                           reshade::api::resource source, reshade::api::resource dest) {
  const int current = mode.load(std::memory_order_relaxed);
  if (current == kTrack) {
    if (dest.handle == copy_target.load(std::memory_order_relaxed)) {
      Track(cmd_list->get_device(), source, 0, 0, UINT64_MAX);
    }
  } else if (current == kLearn && learn_budget.load(std::memory_order_relaxed) > 0) {
    auto* device = cmd_list->get_device();
    if (device->get_api() != reshade::api::device_api::d3d12) return false;
    const auto desc = device->get_resource_desc(source);
    if (desc.type == reshade::api::resource_type::buffer
        && desc.buffer.size >= kSceneSunBytes && desc.buffer.size <= kLearnMaxCopyBytes) {
      Learn(device, source, 0, dest, 0);
    }
  }
  return false;
}

inline void Use(DWORD reason) {
  if (reason == DLL_PROCESS_ATTACH) {
    attached = true;
    reshade::register_event<reshade::addon_event::copy_buffer_region>(OnCopyBufferRegion);
    reshade::register_event<reshade::addon_event::copy_resource>(OnCopyResource);
  } else if (reason == DLL_PROCESS_DETACH) {
    reshade::unregister_event<reshade::addon_event::copy_buffer_region>(OnCopyBufferRegion);
    reshade::unregister_event<reshade::addon_event::copy_resource>(OnCopyResource);
  }
}

}  // namespace renodx::games::crimsondesert::sky_sun
