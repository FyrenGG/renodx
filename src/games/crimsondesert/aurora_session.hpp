/*
 * Copyright (C) 2026 RenoDX contributors
 * SPDX-License-Identifier: MIT
 */

#pragma once

#include <algorithm>
#include <atomic>
#include <cmath>
#include <cstddef>
#include <cstdint>
#include <cstring>
#include <optional>
#include <span>

namespace renodx::games::crimsondesert {

inline constexpr uint32_t kAuroraSessionSeedMask = 0x00ffffffu;

// Every 24-bit integer is exact in binary32. Keep the ID intact across the
// injection boundary instead of normalizing it and reconstructing it in HLSL.
inline constexpr float EncodeAuroraSessionSeed(uint32_t bits) {
  return static_cast<float>(bits & kAuroraSessionSeedMask);
}

struct SceneSunSample {
  uint32_t frame;
  float elevation;
};

// SceneConstantBuffer contract: byte offsets of _frameNumber.x and _sunDirection. Verify
// this group against the visible sky shader (SkyMaterial) when porting to a new game version.
inline constexpr size_t kSceneFrameOffset = 32;
inline constexpr size_t kSceneSunOffset = 672;
inline constexpr size_t kSceneSunBytes = kSceneSunOffset + sizeof(float) * 4;

// Solar transitions are slow compared with rendering. Permit one read attempt
// per 250 ms, including unreadable sources, instead of reading on every copy.
class AuroraSampleGate {
 public:
  void OnPresent(bool enabled, int64_t now_ms) {
    if (!enabled) {
      due_.store(false, std::memory_order_relaxed);
    } else if (!was_enabled_ || now_ms >= next_sample_ms_) {
      next_sample_ms_ = now_ms + 250;
      due_.store(true, std::memory_order_relaxed);
    }
    was_enabled_ = enabled;
  }

  [[nodiscard]] bool TryAcquire() {
    return due_.load(std::memory_order_relaxed) && due_.exchange(false, std::memory_order_relaxed);
  }

 private:
  std::atomic<bool> due_ = false;
  bool was_enabled_ = false;
  int64_t next_sample_ms_ = 0;
};

inline std::optional<SceneSunSample> DecodeSceneSun(std::span<const std::byte> bytes) {
  if (bytes.size() < kSceneSunBytes) return std::nullopt;
  uint32_t frame;
  float sun[4];
  std::memcpy(&frame, bytes.data() + kSceneFrameOffset, sizeof(frame));
  std::memcpy(sun, bytes.data() + kSceneSunOffset, sizeof(sun));
  const float length_squared = sun[0] * sun[0] + sun[1] * sun[1] + sun[2] * sun[2];
  if (!std::isfinite(length_squared) || length_squared < 0.9f || length_squared > 1.1f
      || !std::isfinite(sun[1]) || sun[1] < -1.f || sun[1] > 1.f) {
    return std::nullopt;
  }
  return SceneSunSample{frame, sun[1]};
}

// A new night requires positive daylight evidence. Rendering availability and
// shadow dispatches are deliberately absent from this state machine.
class AuroraSession {
 public:
  [[nodiscard]] bool Update(bool requested_enabled, std::optional<SceneSunSample> sun = std::nullopt) {
    bool new_night = false;
    if (sun.has_value() && std::isfinite(sun->elevation)
        && sun->elevation >= -1.f && sun->elevation <= 1.f
        && (!last_frame_.has_value() || sun->frame != *last_frame_)) {
      const bool frame_went_back = last_frame_.has_value()
                                  && uint32_t{sun->frame - *last_frame_} > 0x7fffffffu;
      last_frame_ = sun->frame;
      if (frame_went_back) {
        // Stale draws and game-frame resets cannot complete a sunset using
        // evidence from another frame sequence. Normal uint32 wrap is forward.
        day_samples_ = 0;
        day_armed_ = false;
      } else if (sun->elevation >= 0.1f) {
        // Confirm daylight in two different game frames. The gap above the
        // sunset threshold prevents repeated rolls from horizon jitter.
        if (day_samples_ < 2) ++day_samples_;
        if (day_samples_ == 2) day_armed_ = true;
      } else {
        day_samples_ = 0;
        if (sun->elevation <= 0.f && day_armed_) {
          new_night = true;
          day_armed_ = false;
        }
      }
    }
    const bool reroll = !initialized_ || (requested_enabled && !was_requested_enabled_) || new_night;
    initialized_ = true;
    was_requested_enabled_ = requested_enabled;
    return reroll;
  }

 private:
  bool initialized_ = false;
  bool was_requested_enabled_ = false;
  bool day_armed_ = false;
  unsigned day_samples_ = 0;
  std::optional<uint32_t> last_frame_;
};

// The dawn/dusk hues are zero once the sun height is below this value
// (DawnDuskFactor in sky-atmospheric/sky_dawn_dusk_common.hlsli).
inline constexpr float kDuskEndSunHeight = -0.17f;

// One edge per evening for Dynamic Dawn/Dusk Hues, after the same daylight
// confirmation as AuroraSession. It fires once the sun has set and then either
// leaves the dawn/dusk window, stops sinking (a night whose lowest sun stays
// inside the window), or daylight returns without either (a time skip), so a
// new preset takes over while the dawn/dusk hues are off or at their weakest.
class DuskEndEdge {
 public:
  [[nodiscard]] bool Update(std::optional<SceneSunSample> sun) {
    if (!sun.has_value() || !std::isfinite(sun->elevation)
        || sun->elevation < -1.f || sun->elevation > 1.f
        || (last_frame_.has_value() && sun->frame == *last_frame_)) {
      return false;
    }
    const bool frame_went_back = last_frame_.has_value()
                                 && uint32_t{sun->frame - *last_frame_} > 0x7fffffffu;
    last_frame_ = sun->frame;
    if (frame_went_back) {
      day_samples_ = 0;
      day_armed_ = false;
      evening_ = false;
      return false;
    }
    const float height = sun->elevation;
    if (height >= 0.1f) {
      if (day_samples_ < 2) ++day_samples_;
      if (day_samples_ < 2) return false;
      const bool night_skipped = evening_;
      evening_ = false;
      day_armed_ = true;
      return night_skipped;
    }
    day_samples_ = 0;
    if (day_armed_ && height <= 0.f) {
      day_armed_ = false;
      evening_ = true;
      lowest_ = height;
    }
    if (!evening_) return false;
    lowest_ = (std::min)(lowest_, height);
    if (height > kDuskEndSunHeight && height < lowest_ + 0.02f) return false;
    evening_ = false;
    return true;
  }

  // True from confirmed daylight until sunset.
  [[nodiscard]] bool DaylightConfirmed() const { return day_armed_; }
  // True from sunset until the edge fires.
  [[nodiscard]] bool Evening() const { return evening_; }

 private:
  bool day_armed_ = false;
  bool evening_ = false;
  float lowest_ = 0.f;
  unsigned day_samples_ = 0;
  std::optional<uint32_t> last_frame_;
};

}  // namespace renodx::games::crimsondesert
