/*
 * Copyright (C) 2026 RenoDX contributors
 * SPDX-License-Identifier: MIT
 */

#pragma once

// Shader activity for the Debug Logging switch: which pixel and compute shaders start and stop
// running, so a player who flips a game setting shows us the shaders that change with it.
//
// Every bind_pipeline records the original (pre-replacement) hash of the pipeline's pixel and compute
// shader into a fixed open-addressing table of atomics. OnPresent closes a window every second of
// wall time and logs:
//   shaders started: CS 0xEA5B6880 [R] PS 0x1234ABCD*
//   shaders stopped: PS 0x0BADF00D [D]
// Started = seen in the window just ended and not active before (never seen, or absent for the last
// 3 windows). Stopped = active and absent for 3 windows in a row. '*' marks the first start this
// session. [R] = RenoDX replaces it, [D] = RenoDX only watches for it (from the tagger).
//
// Marker() (the Add Log Marker button) writes "=== marker <n> ===", the full active set sorted by
// stage then hash ("marker <n> shaders: ..."), and "marker <n> counts: CS=.. PS=.. total=..". The
// same set goes out every 60 windows as "--- active set ---" / "active set shaders: ..." /
// "active set counts: ...", so a log without markers still has snapshots.
//
// GPU loss (OnGpuLost, the part's on_gpu_loss, right before the "device removed" line) closes the open
// window at once, because the game often ends before another present would: "shaders started before
// GPU loss: ..." holds what began in the frames the GPU never finished, then "shaders at GPU loss:
// ..." / "shaders at GPU loss counts: ..." the full set seen in the last few windows.
//
// Threads: OnBindPipeline runs on any recording thread and is lock-free (one relaxed load and a return
// while off). OnPresent does all logging and table scans and must run on one thread at a time (a
// second concurrent caller returns at once). Marker and SetEnabled only raise atomics that OnPresent
// picks up.
//
// RENODX_CRIMSONDESERT_DEBUG_STANDALONE (see debug_log.hpp) drops the ReShade bind hook and keeps the
// table core for offline tests.

#include <algorithm>
#include <atomic>
#include <cstdint>
#include <cstdio>

#ifndef RENODX_CRIMSONDESERT_DEBUG_STANDALONE
#include <include/reshade.hpp>
#include "../../utils/shader.hpp"
#endif

#include "./debug_log.hpp"

namespace renodx::games::crimsondesert::shader_activity {

inline constexpr uint32_t kStagePixel = 1u;
inline constexpr uint32_t kStageCompute = 2u;

namespace internal {

inline constexpr uint32_t kSlotBits = 14;
inline constexpr uint32_t kSlots = 1u << kSlotBits;  // 16384
inline constexpr uint32_t kSlotMask = kSlots - 1u;
static_assert((kSlots & kSlotMask) == 0u, "slot count must be a power of two");
// Probe limit: inserts give up (and count as overflow) instead of scanning a nearly full table on
// every bind of an untracked shader.
inline constexpr uint32_t kMaxProbes = 512;
inline constexpr uint32_t kStopWindows = 3;
inline constexpr uint32_t kItemsPerLine = 16;
inline constexpr uint32_t kActiveSetEveryWindows = 60;
inline constexpr uint64_t kWindowMs = 1000;

// Window indices start at 1 so 0 means "never".
struct Slot {
  std::atomic<uint32_t> hash{0};
  std::atomic<uint32_t> stages{0};
  std::atomic<uint32_t> last_window{0};
  std::atomic<uint32_t> first_window{0};
};
inline Slot slots[kSlots];

inline std::atomic<bool> enabled{false};
inline std::atomic<uint32_t> current_window{1};
inline std::atomic<uint64_t> overflow{0};
inline std::atomic<uint64_t> unknown_pipeline_binds{0};
inline std::atomic<uint32_t> pending_markers{0};
inline std::atomic<char (*)(uint32_t)> tagger{nullptr};
inline std::atomic_flag present_busy = ATOMIC_FLAG_INIT;

// Present-thread state, indexed like slots.
inline constexpr uint8_t kActive = 1u;
inline constexpr uint8_t kEverStarted = 2u;
inline uint8_t slot_state[kSlots] = {};
inline uint32_t seen_at_close[kSlots] = {};  // last_window as read at the previous window close

struct Item {
  uint32_t stages;
  uint32_t hash;
  bool first;
};
// Started items fill from the front, stopped items from the back; a slot is in at most one list.
inline Item items[kSlots];

inline bool was_enabled = false;
inline uint64_t window_start_ms = 0;
inline uint32_t windows_closed = 0;
inline uint32_t marker_count = 0;
inline bool overflow_logged = false;

using Sink = void (*)(debug_log::LineKind kind, const char* text);
inline void DefaultSink(debug_log::LineKind kind, const char* text) {
  debug_log::internal::WriteKindF(kind, "%s", text);
}
// Tests swap this to capture lines; the addon keeps the session log.
inline Sink sink = &DefaultSink;

inline void Emit(debug_log::LineKind kind, const char* text) {
  if (debug_log::Enabled() || sink != &DefaultSink) sink(kind, text);
}

inline uint32_t SlotIndex(uint32_t hash) {
  return (hash * 0x9E3779B1u) >> (32u - kSlotBits);
}

// Any thread. Lock-free: compare-exchange claims an empty slot, then the stage bit and the window
// only ever grow, so concurrent recorders of the same hash agree.
inline void Record(uint32_t hash, uint32_t stage_bit) {
  if (hash == 0u) return;
  const uint32_t window = current_window.load(std::memory_order_relaxed);
  uint32_t index = SlotIndex(hash);
  for (uint32_t probe = 0; probe < kMaxProbes; ++probe, index = (index + 1u) & kSlotMask) {
    Slot& slot = slots[index];
    uint32_t stored = slot.hash.load(std::memory_order_acquire);
    if (stored == 0u) {
      uint32_t expected = 0u;
      if (slot.hash.compare_exchange_strong(expected, hash, std::memory_order_acq_rel, std::memory_order_acquire)) {
        slot.first_window.store(window, std::memory_order_relaxed);
        stored = hash;
      } else {
        stored = expected;
      }
    }
    if (stored != hash) continue;
    if ((slot.stages.load(std::memory_order_relaxed) & stage_bit) == 0u) {
      slot.stages.fetch_or(stage_bit, std::memory_order_relaxed);
    }
    uint32_t last = slot.last_window.load(std::memory_order_relaxed);
    while (last < window && !slot.last_window.compare_exchange_weak(last, window, std::memory_order_relaxed)) {
    }
    return;
  }
  overflow.fetch_add(1, std::memory_order_relaxed);
}

inline const char* StageName(uint32_t stages) {
  if (stages == kStageCompute) return "CS";
  if (stages == kStagePixel) return "PS";
  return "PS/CS";
}

inline int StageRank(uint32_t stages) {
  if (stages == kStageCompute) return 0;
  if (stages == kStagePixel) return 1;
  return 2;
}

inline void SortItems(Item* begin, Item* end) {
  std::sort(begin, end, [](const Item& a, const Item& b) {
    const int ra = StageRank(a.stages);
    const int rb = StageRank(b.stages);
    if (ra != rb) return ra < rb;
    return a.hash < b.hash;
  });
}

// "CS 0xEA5B6880* [R]" into dst; returns chars written.
inline int FormatItem(char* dst, size_t cap, const Item& item, bool with_star, char tag) {
  char tag_text[8] = "";
  if (tag != 0) std::snprintf(tag_text, sizeof(tag_text), " [%c]", tag);
  const int n = std::snprintf(dst, cap, "%s 0x%08X%s%s", StageName(item.stages), item.hash,
                              (with_star && item.first) ? "*" : "", tag_text);
  return n < 0 ? 0 : n;
}

// "<label>: item item ..." with up to kItemsPerLine items per line.
inline void EmitList(debug_log::LineKind kind, const char* label, const Item* begin, const Item* end, bool with_star) {
  auto* tag_fn = tagger.load(std::memory_order_relaxed);
  char line[debug_log::internal::kMaxLineSize];
  size_t pos = 0;
  uint32_t in_line = 0;
  for (const Item* item = begin; item != end; ++item) {
    if (in_line == 0) {
      const int n = std::snprintf(line, sizeof(line), "%s:", label);
      pos = n < 0 ? 0 : static_cast<size_t>(n);
    }
    line[pos++] = ' ';
    pos += FormatItem(line + pos, sizeof(line) - pos, *item, with_star, tag_fn != nullptr ? tag_fn(item->hash) : 0);
    if (++in_line == kItemsPerLine) {
      Emit(kind, line);
      in_line = 0;
    }
  }
  if (in_line != 0) Emit(kind, line);
}

inline bool ReadSlot(uint32_t index, uint32_t* hash, uint32_t* stages, uint32_t* last) {
  *hash = slots[index].hash.load(std::memory_order_acquire);
  if (*hash == 0u) return false;
  *stages = slots[index].stages.load(std::memory_order_relaxed);
  *last = slots[index].last_window.load(std::memory_order_relaxed);
  // A slot claimed this instant may not have its stage or window yet; the next close picks it up.
  return *stages != 0u && *last != 0u;
}

// Active set: active slots plus anything seen since the last close.
inline void EmitActiveSet(const char* label, const char* counts_label,
                          debug_log::LineKind list_kind = debug_log::LineKind::kBulk) {
  uint32_t count = 0;
  uint32_t cs = 0;
  uint32_t ps = 0;
  for (uint32_t i = 0; i < kSlots; ++i) {
    uint32_t hash = 0;
    uint32_t stages = 0;
    uint32_t last = 0;
    if (!ReadSlot(i, &hash, &stages, &last)) continue;
    if ((slot_state[i] & kActive) == 0u && last <= seen_at_close[i]) continue;
    items[count++] = {stages, hash, false};
    if ((stages & kStageCompute) != 0u) ++cs;
    if ((stages & kStagePixel) != 0u) ++ps;
  }
  SortItems(items, items + count);
  EmitList(list_kind, label, items, items + count, false);
  char line[256];
  int n = std::snprintf(line, sizeof(line), "%s: CS=%u PS=%u total=%u", counts_label, cs, ps, count);
  // Binds the table could not hold, and binds of pipelines utils::shader never saw created.
  const uint64_t lost = overflow.load(std::memory_order_relaxed);
  const uint64_t unknown = unknown_pipeline_binds.load(std::memory_order_relaxed);
  if (n > 0 && lost != 0u) {
    n += std::snprintf(line + n, sizeof(line) - n, " untracked=%llu", static_cast<unsigned long long>(lost));
  }
  if (n > 0 && static_cast<size_t>(n) < sizeof(line) && unknown != 0u) {
    std::snprintf(line + n, sizeof(line) - n, " unknown_pipeline_binds=%llu", static_cast<unsigned long long>(unknown));
  }
  Emit(debug_log::LineKind::kNormal, line);
}

// at_gpu_loss: only the started list is written, under its own label and as a normal line so the
// size cap cannot drop it; stopped lines and the periodic active set are left out.
inline void CloseWindow(bool at_gpu_loss = false) {
  const uint32_t closing = current_window.load(std::memory_order_relaxed);
  current_window.store(closing + 1u, std::memory_order_relaxed);
  ++windows_closed;

  uint32_t started = 0;
  uint32_t stopped = 0;
  for (uint32_t i = 0; i < kSlots; ++i) {
    uint32_t hash = 0;
    uint32_t stages = 0;
    uint32_t last = 0;
    if (!ReadSlot(i, &hash, &stages, &last)) continue;
    const bool seen = last > seen_at_close[i];
    seen_at_close[i] = last;
    uint8_t& state = slot_state[i];
    if ((state & kActive) == 0u) {
      if (!seen) continue;
      const bool first = (state & kEverStarted) == 0u;
      state |= kActive | kEverStarted;
      items[started++] = {stages, hash, first};
    } else if (last + kStopWindows <= closing) {
      state &= static_cast<uint8_t>(~kActive);
      items[kSlots - 1u - stopped] = {stages, hash, false};
      ++stopped;
    }
  }

  SortItems(items, items + started);
  if (at_gpu_loss) {
    EmitList(debug_log::LineKind::kNormal, "shaders started before GPU loss", items, items + started, true);
    return;
  }
  SortItems(items + kSlots - stopped, items + kSlots);
  EmitList(debug_log::LineKind::kActivity, "shaders started", items, items + started, true);
  EmitList(debug_log::LineKind::kActivity, "shaders stopped", items + kSlots - stopped, items + kSlots, false);

  if (!overflow_logged && overflow.load(std::memory_order_relaxed) != 0u) {
    overflow_logged = true;
    Emit(debug_log::LineKind::kNormal, "shader table full: some shaders are no longer tracked");
  }

  if (windows_closed % kActiveSetEveryWindows == 0u) {
    Emit(debug_log::LineKind::kBulk, "--- active set ---");
    EmitActiveSet("active set shaders", "active set counts");
  }
}

inline void WriteMarker() {
  ++marker_count;
  char header[64];
  std::snprintf(header, sizeof(header), "=== marker %u ===", marker_count);
  Emit(debug_log::LineKind::kNormal, header);
  char label[48];
  char counts[48];
  std::snprintf(label, sizeof(label), "marker %u shaders", marker_count);
  std::snprintf(counts, sizeof(counts), "marker %u counts", marker_count);
  EmitActiveSet(label, counts);
}

// Turning on starts from a clean slate: earlier sightings stay in the table (so '*' still means
// "first time this session") but nothing is active, so no stale "stopped" lines follow.
inline void Resume(uint64_t now_ms) {
  current_window.fetch_add(1u, std::memory_order_relaxed);
  for (uint32_t i = 0; i < kSlots; ++i) {
    slot_state[i] &= static_cast<uint8_t>(~kActive);
    seen_at_close[i] = slots[i].last_window.load(std::memory_order_relaxed);
  }
  window_start_ms = now_ms;
  Emit(debug_log::LineKind::kNormal, "shader activity on");
}

inline void OnPresentAt(uint64_t now_ms) {
  if (present_busy.test_and_set(std::memory_order_acquire)) return;
  const bool on = enabled.load(std::memory_order_relaxed);
  if (on != was_enabled) {
    was_enabled = on;
    if (on) Resume(now_ms);
  }
  if (on) {
    if (now_ms - window_start_ms >= kWindowMs) {
      CloseWindow();
      window_start_ms = now_ms;
    }
    for (uint32_t n = pending_markers.exchange(0u, std::memory_order_relaxed); n > 0u; --n) WriteMarker();
  } else {
    pending_markers.store(0u, std::memory_order_relaxed);
  }
  present_busy.clear(std::memory_order_release);
}

// GPU loss: the window still open holds the binds of the last frames, the ones the GPU never
// finished, and the game often ends before another present would close it. This closes it at once,
// then writes everything seen in the last few windows. It can run on the destroy_device thread, so
// it takes the present thread's flag and gives up when a present holds it.
inline void OnGpuLost() {
  if (!enabled.load(std::memory_order_relaxed)) return;
  if (present_busy.test_and_set(std::memory_order_acquire)) {
    Emit(debug_log::LineKind::kNormal, "shaders at GPU loss: not written, a present was running");
    return;
  }
  if (was_enabled) {
    CloseWindow(true);
    EmitActiveSet("shaders at GPU loss", "shaders at GPU loss counts", debug_log::LineKind::kNormal);
  }
  present_busy.clear(std::memory_order_release);
}

}  // namespace internal

// Present thread: closes the 1 s window, writes start/stop lines and pending markers.
inline void OnPresent() {
  internal::OnPresentAt(GetTickCount64());
}

// The log part's on_gpu_loss: writes the shaders of the frames the GPU never finished.
inline void OnGpuLost() {
  internal::OnGpuLost();
}

// Any thread: the next present writes a numbered marker and the active set.
inline void Marker() {
  if (!internal::enabled.load(std::memory_order_relaxed)) return;
  internal::pending_markers.fetch_add(1u, std::memory_order_relaxed);
}

// 'R' when RenoDX replaces the shader, 'D' when it only detects it, 0 otherwise. Called from the
// present thread only, so it may read the custom_shaders map.
inline void SetTagger(char (*tag)(uint32_t hash)) {
  internal::tagger.store(tag, std::memory_order_relaxed);
}

inline void SetEnabled(bool on) {
  internal::enabled.store(on, std::memory_order_relaxed);
}

#ifndef RENODX_CRIMSONDESERT_DEBUG_STANDALONE

// Registered once in DllMain and left registered. The hash comes from the pipeline handle being bound
// now, so it does not depend on whether utils::shader saw this bind first. The map is read under its
// own shared lock (utils::shader::GetPipelineShaderDetails is not used: it logs an error for unknown
// pipelines and hands back a pointer after the lock is gone). The stored hash is the original one,
// before any replacement, which is what custom_shaders is keyed on.
inline void OnBindPipeline(reshade::api::command_list* /*cmd_list*/, reshade::api::pipeline_stage stage,
                           reshade::api::pipeline pipeline) {
  if (!internal::enabled.load(std::memory_order_relaxed)) return;
  if (pipeline.handle == 0u) return;
  const bool all = stage == reshade::api::pipeline_stage::all;
  const bool want_pixel = all || renodx::utils::bitwise::HasFlag(stage, reshade::api::pipeline_stage::pixel_shader);
  const bool want_compute = all || renodx::utils::bitwise::HasFlag(stage, reshade::api::pipeline_stage::compute_shader);
  if (!want_pixel && !want_compute) return;
  auto* data = renodx::utils::shader::shared.data;
  if (data == nullptr) return;

  uint32_t pixel_hash = 0u;
  uint32_t compute_hash = 0u;
  const bool found = data->pipeline_shader_details.if_contains(
      pipeline.handle,
      [&](const std::pair<const uint64_t, renodx::utils::shader::PipelineShaderDetails>& pair) {
        pixel_hash = pair.second.compatible_shader_infos[renodx::utils::shader::PIXEL_INDEX].shader_hash;
        compute_hash = pair.second.compatible_shader_infos[renodx::utils::shader::COMPUTE_INDEX].shader_hash;
      });
  if (!found) {
    internal::unknown_pipeline_binds.fetch_add(1u, std::memory_order_relaxed);
    return;
  }
  if (want_pixel) internal::Record(pixel_hash, kStagePixel);
  if (want_compute) internal::Record(compute_hash, kStageCompute);
}

#endif  // RENODX_CRIMSONDESERT_DEBUG_STANDALONE

}  // namespace renodx::games::crimsondesert::shader_activity
