/*
 * Copyright (C) 2026 RenoDX contributors
 * SPDX-License-Identifier: MIT
 */

// Ray Reconstruction keeps its history behind crafting menus.
//
// While a crafting menu such as the cauldron is open, the game draws the room from the menu's own
// camera and raises Streamline's reset flag on every frame, starting while the camera still moves in.
// The camera it reports to Streamline stays the gameplay one. A reset makes the upscaler drop
// everything it has gathered, so with Ray Reconstruction every such frame is denoised from that
// frame's samples alone: the room looks blotchy, smeared and shimmers. Closing the menu stops the
// resets and the picture settles. Measured at the cauldron: the reset flag on every evaluate with the
// menu open, on none with it closed; motion vectors near zero and depth consistent in both.
//
// The hook on slSetConstants passes the first resets of a run on as the game sent them and clears the
// flag after that. What the reported camera does on a frame decides the rest:
//   - a jump (a cut, a teleport) starts the count again, so the upscaler is reset as the game asked;
//   - smooth movement goes through as it is, with the flag cleared: the upscaler follows a moving
//     camera in play without resets and does so here;
//   - creep and standstill are held. The reported camera does not stay exactly put behind the menu:
//     it eases to a stop over a second or two and then still shifts by single rounding steps, while
//     the picture, drawn from the menu's camera, does not move. The values of the first such frame
//     are sent in place of the later ones for as long as the reported camera stays close to them, so
//     the upscaler sees a camera that does not move, which is what the picture shows.
// The game's own structure is put back after the call.
//
// The hook is attached the first time the row is on and stays attached; while the row is off or
// RenoDX is in its Off profile it only counts.

#pragma once

#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#include <windows.h>

#include <detours.h>

#include <algorithm>
#include <array>
#include <atomic>
#include <cmath>
#include <cstdint>
#include <cstring>

#include <sl_consts.h>
#include <sl_core_types.h>

#include "./debug_log.hpp"

namespace renodx::games::crimsondesert::rr_menu_reset {

// Distances are game units (about a metre), angles degrees between the forward or up axes of two
// reported cameras, projection the largest change of one projection term (near, far and field of view
// as a share of their value).
struct Tuning {
  // Resets at the start of a run, and after a jump, that pass as the game sent them.
  uint32_t passed_resets = 3;
  // A step from one frame to the next beyond any of these is a jump. Far above what the camera does
  // while it moves into a menu (up to 0.011 units and 0.004 of a projection term a frame).
  float jump_distance = 0.5f;
  float jump_degrees = 5.f;
  float jump_projection = 0.05f;
  // A step within all of these is creep: the tail of the move into the menu (up to 0.001 units and
  // 0.0001 of a projection term a frame) and the single rounding steps after it.
  float creep_distance = 0.002f;
  float creep_degrees = 0.02f;
  float creep_projection = 2e-4f;
  // How far the reported camera may get from the held one before it is let go and held anew.
  float hold_distance = 0.25f;
  float hold_degrees = 2.f;
  float hold_projection = 5e-3f;
  // Debug Logging: reset frames at the start of each run written out one by one. 0 writes none.
#if defined(RENODX_RR_MENU_RESET_TUNABLE)
  uint32_t trace_frames = 240;
#else
  uint32_t trace_frames = 0;
#endif
};

namespace internal {

inline Tuning tuning;

// The camera fields the game reports; jitter is left out, it moves every frame.
struct Camera {
  float view_to_clip[16];
  float pos[3];
  float up[3];
  float right[3];
  float fwd[3];
  float near_plane;
  float far_plane;
  float fov;
  uint32_t viewport;
};

inline Camera Read(const sl::Constants& c, uint32_t viewport) {
  Camera camera = {};
  for (uint32_t r = 0; r < 4; ++r) {
    const sl::float4& row = c.cameraViewToClip[r];
    camera.view_to_clip[r * 4 + 0] = row.x;
    camera.view_to_clip[r * 4 + 1] = row.y;
    camera.view_to_clip[r * 4 + 2] = row.z;
    camera.view_to_clip[r * 4 + 3] = row.w;
  }
  const auto copy3 = [](float* to, const sl::float3& from) {
    to[0] = from.x;
    to[1] = from.y;
    to[2] = from.z;
  };
  copy3(camera.pos, c.cameraPos);
  copy3(camera.up, c.cameraUp);
  copy3(camera.right, c.cameraRight);
  copy3(camera.fwd, c.cameraFwd);
  camera.near_plane = c.cameraNear;
  camera.far_plane = c.cameraFar;
  camera.fov = c.cameraFOV;
  camera.viewport = viewport;
  return camera;
}

// How far one reported camera is from another.
struct Drift {
  float distance = 0.f;
  float degrees = 0.f;
  float projection = 0.f;
};

inline Drift Measure(const Camera& a, const Camera& b) {
  Drift drift;
  float distance_sq = 0.f;
  float fwd_chord_sq = 0.f;
  float up_chord_sq = 0.f;
  for (int i = 0; i < 3; ++i) {
    const float step = a.pos[i] - b.pos[i];
    const float fwd_step = a.fwd[i] - b.fwd[i];
    const float up_step = a.up[i] - b.up[i];
    distance_sq += step * step;
    fwd_chord_sq += fwd_step * fwd_step;
    up_chord_sq += up_step * up_step;
  }
  drift.distance = std::sqrt(distance_sq);
  // The axes are unit vectors: the angle from the chord between them, exact for small angles.
  const float chord = std::sqrt((std::max)(fwd_chord_sq, up_chord_sq));
  drift.degrees = 2.f * std::asin((std::min)(chord * 0.5f, 1.f)) * 57.29578f;
  for (int i = 0; i < 16; ++i) {
    drift.projection = (std::max)(drift.projection, std::fabs(a.view_to_clip[i] - b.view_to_clip[i]));
  }
  const auto share = [](float value, float base) {
    return std::fabs(value - base) / (std::max)(std::fabs(base), 1e-6f);
  };
  drift.projection = (std::max)(drift.projection, share(a.near_plane, b.near_plane));
  drift.projection = (std::max)(drift.projection, share(a.far_plane, b.far_plane));
  drift.projection = (std::max)(drift.projection, share(a.fov, b.fov));
  return drift;
}

// Written so that a value that is not a number is outside.
inline bool Within(const Drift& drift, float distance, float degrees, float projection) {
  return drift.distance <= distance && drift.degrees <= degrees && drift.projection <= projection;
}

// The game's own values of the camera fields on one frame, to send while the camera is held.
struct HeldFields {
  sl::float4x4 view_to_clip;
  sl::float4x4 clip_to_view;
  sl::float4x4 clip_to_prev;
  sl::float4x4 prev_to_clip;
  sl::float3 pos;
  sl::float3 up;
  sl::float3 right;
  sl::float3 fwd;
  float near_plane;
  float far_plane;
  float fov;
};

inline HeldFields Take(const sl::Constants& c) {
  return {c.cameraViewToClip, c.clipToCameraView, c.clipToPrevClip, c.prevClipToClip,
          c.cameraPos, c.cameraUp, c.cameraRight, c.cameraFwd,
          c.cameraNear, c.cameraFar, c.cameraFOV};
}

inline void Put(sl::Constants& c, const HeldFields& fields) {
  c.cameraViewToClip = fields.view_to_clip;
  c.clipToCameraView = fields.clip_to_view;
  c.clipToPrevClip = fields.clip_to_prev;
  c.prevClipToClip = fields.prev_to_clip;
  c.cameraPos = fields.pos;
  c.cameraUp = fields.up;
  c.cameraRight = fields.right;
  c.cameraFwd = fields.fwd;
  c.cameraNear = fields.near_plane;
  c.cameraFar = fields.far_plane;
  c.cameraFOV = fields.fov;
}

// What the render thread hands to the log: the moments the state changes, and single frames.
enum class Note : uint8_t { kFrame, kStarted, kStopped, kJump, kClearing, kHolding, kReleased };
enum class Motion : uint8_t { kStill, kCreep, kMoving, kJump };

struct Trace {
  Note note = Note::kFrame;
  Motion motion = Motion::kStill;
  bool cleared = false;
  bool held = false;
  uint32_t frame = 0;  // reset frames since the game started raising them
  uint32_t run = 0;    // reset frames since the last jump
  float distance = 0.f;
  float degrees = 0.f;
  float projection = 0.f;
  float fov = 0.f;
};

inline constexpr uint32_t kTraceSlots = 1024;
inline std::array<Trace, kTraceSlots> traces;
inline std::atomic<uint32_t> trace_written{0};
inline uint32_t trace_read = 0;  // present thread

inline void Push(const Trace& trace) {
  const uint32_t at = trace_written.load(std::memory_order_relaxed);
  traces[at % kTraceSlots] = trace;
  trace_written.store(at + 1, std::memory_order_release);
}

// sl::Result slSetConstants(const sl::Constants&, const sl::FrameToken&, const sl::ViewportHandle&)
using SetConstants = int (*)(const sl::Constants*, const void*, const sl::ViewportHandle*);
inline SetConstants real_set_constants = nullptr;
inline bool hooked = false;
inline bool attach_failed = false;

// Render thread only.
inline Camera last_camera = {};
inline bool have_last = false;
inline Camera held_camera = {};
inline HeldFields held_fields = {};
inline bool have_held = false;
inline bool held_unchanged = false;  // the held values come from a frame on which nothing changed
inline uint32_t reset_frames = 0;    // since the game started raising resets
inline uint32_t reset_run = 0;       // since the last jump
inline bool clearing = false;
inline bool holding = false;

inline std::atomic<bool> active{false};
inline std::atomic<uint64_t> calls{0};
inline std::atomic<uint64_t> game_resets{0};
inline std::atomic<uint64_t> cleared{0};
// For the log: reset frames on which the reported camera differed from the frame before, the largest
// such step, frames sent with the held camera, and the furthest the camera got from it while held.
inline std::atomic<uint64_t> moved{0};
inline std::atomic<uint64_t> held_sent{0};
inline std::atomic<float> step_distance{0.f};
inline std::atomic<float> step_degrees{0.f};
inline std::atomic<float> step_projection{0.f};
inline std::atomic<float> held_distance{0.f};
inline std::atomic<float> held_degrees{0.f};

inline void Raise(std::atomic<float>& largest, float value) {
  if (value > largest.load(std::memory_order_relaxed)) largest.store(value, std::memory_order_relaxed);
}

inline int HookSetConstants(const sl::Constants* values, const void* frame, const sl::ViewportHandle* viewport) {
  if (values == nullptr) return real_set_constants(values, frame, viewport);
  calls.fetch_add(1, std::memory_order_relaxed);

  const Camera camera = Read(*values, viewport != nullptr ? static_cast<uint32_t>(*viewport) : 0u);
  const Camera previous = last_camera;
  const bool had_previous = have_last;
  last_camera = camera;
  have_last = true;

  if (values->reset != sl::Boolean::eTrue) {
    if (reset_frames != 0) Push({.note = Note::kStopped, .frame = reset_frames});
    reset_frames = 0;
    reset_run = 0;
    have_held = false;
    clearing = false;
    holding = false;
    return real_set_constants(values, frame, viewport);
  }
  game_resets.fetch_add(1, std::memory_order_relaxed);
  if (reset_frames < UINT32_MAX) ++reset_frames;
  if (reset_frames == 1) Push({.note = Note::kStarted, .frame = 1});

  const Tuning& t = tuning;
  const bool changed = !had_previous || std::memcmp(&camera, &previous, sizeof(Camera)) != 0;
  Drift step;
  if (had_previous && changed) {
    step = Measure(camera, previous);
    moved.fetch_add(1, std::memory_order_relaxed);
    Raise(step_distance, step.distance);
    Raise(step_degrees, step.degrees);
    Raise(step_projection, step.projection);
  }
  const bool smooth = had_previous && camera.viewport == previous.viewport
                      && Within(step, t.jump_distance, t.jump_degrees, t.jump_projection);
  const bool creep = smooth && Within(step, t.creep_distance, t.creep_degrees, t.creep_projection);
  const Motion motion = !smooth ? Motion::kJump : (!changed ? Motion::kStill : (creep ? Motion::kCreep : Motion::kMoving));

  if (!smooth) {
    if (reset_frames > 1) {
      Push({.note = Note::kJump, .motion = motion, .frame = reset_frames, .distance = step.distance,
            .degrees = step.degrees, .projection = step.projection});
    }
    reset_run = 1;
    have_held = false;
  } else if (reset_run < UINT32_MAX) {
    ++reset_run;
  }

  // Creep and standstill are held; a camera that moves, or has got too far from the held one, is let go.
  if (have_held) {
    const Drift from_held = Measure(camera, held_camera);
    if (!creep || camera.viewport != held_camera.viewport
        || !Within(from_held, t.hold_distance, t.hold_degrees, t.hold_projection)) {
      have_held = false;
    }
  }
  if (creep && !have_held) {
    held_camera = camera;
    held_fields = Take(*values);
    held_unchanged = !changed;
    have_held = true;
  } else if (have_held && !held_unchanged && !changed) {
    // The first frame on which nothing changed carries the game's own values for a camera at rest.
    held_camera = camera;
    held_fields = Take(*values);
    held_unchanged = true;
  }

  const bool clear = active.load(std::memory_order_relaxed) && reset_run > t.passed_resets;
  const bool send_held = clear && have_held && std::memcmp(&camera, &held_camera, sizeof(Camera)) != 0;
  if (clear && !clearing) Push({.note = Note::kClearing, .motion = motion, .frame = reset_frames});
  if (clear && have_held && !holding) Push({.note = Note::kHolding, .motion = motion, .frame = reset_frames});
  if (clear && !have_held && holding) Push({.note = Note::kReleased, .motion = motion, .frame = reset_frames});
  clearing = clear;
  holding = clear && have_held;
  if (reset_frames <= t.trace_frames) {
    Push({.note = Note::kFrame, .motion = motion, .cleared = clear, .held = clear && have_held,
          .frame = reset_frames, .run = reset_run, .distance = step.distance, .degrees = step.degrees,
          .projection = step.projection, .fov = camera.fov});
  }
  if (!clear) return real_set_constants(values, frame, viewport);

  cleared.fetch_add(1, std::memory_order_relaxed);
  auto* writable = const_cast<sl::Constants*>(values);
  HeldFields own = {};
  if (send_held) {
    const Drift drift = Measure(camera, held_camera);
    Raise(held_distance, drift.distance);
    Raise(held_degrees, drift.degrees);
    held_sent.fetch_add(1, std::memory_order_relaxed);
    own = Take(*writable);
    Put(*writable, held_fields);
  }
  writable->reset = sl::Boolean::eFalse;
  const int result = real_set_constants(values, frame, viewport);
  writable->reset = sl::Boolean::eTrue;
  if (send_held) Put(*writable, own);
  return result;
}

inline bool Attach() {
  if (hooked) return true;
  if (attach_failed) return false;
  const HMODULE library = GetModuleHandleW(L"sl.interposer.dll");
  if (library == nullptr) return false;
  const FARPROC entry = GetProcAddress(library, "slSetConstants");
  if (entry == nullptr) {
    attach_failed = true;
    debug_log::Write("rr menu reset: sl.interposer.dll has no slSetConstants; the fix stays off");
    return false;
  }
  real_set_constants = reinterpret_cast<SetConstants>(entry);
  DetourTransactionBegin();
  DetourUpdateThread(GetCurrentThread());
  DetourAttach(reinterpret_cast<PVOID*>(&real_set_constants), reinterpret_cast<PVOID>(&HookSetConstants));
  hooked = DetourTransactionCommit() == NO_ERROR;
  if (!hooked) {
    real_set_constants = nullptr;
    attach_failed = true;
    debug_log::Write("rr menu reset: could not hook slSetConstants; the fix stays off");
  } else {
    debug_log::Write("rr menu reset: hooked slSetConstants");
  }
  return hooked;
}

inline const char* Name(Motion motion) {
  switch (motion) {
    case Motion::kStill: return "still";
    case Motion::kCreep: return "creeping";
    case Motion::kMoving: return "moving";
    default: return "jumped";
  }
}

// Debug Logging: the state changes as they happen, then one summary every five seconds while the
// counts move.
inline uint64_t logged_ms = 0;
inline uint64_t logged_calls = 0;
inline uint64_t logged_resets = 0;
inline uint64_t logged_cleared = 0;

inline void WriteTrace(const Trace& trace) {
  switch (trace.note) {
    case Note::kStarted:
      debug_log::Write("rr menu event: the game started raising resets");
      break;
    case Note::kStopped:
      debug_log::Write("rr menu event: resets stopped after %u frames", trace.frame);
      break;
    case Note::kJump:
      debug_log::Write("rr menu event: camera jumped at reset frame %u (%.4f units, %.3f deg, projection %.2e); "
                       "resets pass again",
                       trace.frame, static_cast<double>(trace.distance), static_cast<double>(trace.degrees),
                       static_cast<double>(trace.projection));
      break;
    case Note::kClearing:
      debug_log::Write("rr menu event: clearing resets from reset frame %u (camera %s)", trace.frame,
                       Name(trace.motion));
      break;
    case Note::kHolding:
      debug_log::Write("rr menu event: holding the camera from reset frame %u", trace.frame);
      break;
    case Note::kReleased:
      debug_log::Write("rr menu event: camera %s at reset frame %u, hold let go", Name(trace.motion), trace.frame);
      break;
    default:
      debug_log::Write("rr menu trace: %u run %u %s step %.5f units %.4f deg projection %.2e fov %.5f %s%s",
                       trace.frame, trace.run, Name(trace.motion), static_cast<double>(trace.distance),
                       static_cast<double>(trace.degrees), static_cast<double>(trace.projection),
                       static_cast<double>(trace.fov), trace.cleared ? "cleared" : "passed",
                       trace.held ? " held" : "");
      break;
  }
}

inline void OnPresentLog() {
  if (!hooked || !debug_log::Enabled()) return;
  const uint32_t written = trace_written.load(std::memory_order_acquire);
  if (written - trace_read > kTraceSlots) trace_read = written - kTraceSlots;
  for (; trace_read != written; ++trace_read) WriteTrace(traces[trace_read % kTraceSlots]);

  const uint64_t now = GetTickCount64();
  if (now - logged_ms < 5000) return;
  logged_ms = now;
  const uint64_t c = calls.load(std::memory_order_relaxed);
  const uint64_t r = game_resets.load(std::memory_order_relaxed);
  const uint64_t x = cleared.load(std::memory_order_relaxed);
  const uint64_t moved_now = moved.exchange(0, std::memory_order_relaxed);
  const uint64_t held_now = held_sent.exchange(0, std::memory_order_relaxed);
  const float step_units = step_distance.exchange(0.f, std::memory_order_relaxed);
  const float step_angle = step_degrees.exchange(0.f, std::memory_order_relaxed);
  const float step_terms = step_projection.exchange(0.f, std::memory_order_relaxed);
  const float held_units = held_distance.exchange(0.f, std::memory_order_relaxed);
  const float held_angle = held_degrees.exchange(0.f, std::memory_order_relaxed);
  if (r == logged_resets && x == logged_cleared) {
    logged_calls = c;
    return;
  }
  debug_log::Write("rr menu reset: %llu frames, %llu with the game's reset flag, %llu cleared (fix %s)",
                   static_cast<unsigned long long>(c - logged_calls),
                   static_cast<unsigned long long>(r - logged_resets),
                   static_cast<unsigned long long>(x - logged_cleared),
                   active.load(std::memory_order_relaxed) ? "on" : "off");
  if (moved_now != 0 || held_now != 0) {
    debug_log::Write("rr menu reset: camera moved on %llu reset frames, largest step %.5f units, %.4f deg, "
                     "projection %.2e; held camera sent on %llu, furthest from it %.5f units, %.4f deg",
                     static_cast<unsigned long long>(moved_now),
                     static_cast<double>(step_units), static_cast<double>(step_angle),
                     static_cast<double>(step_terms),
                     static_cast<unsigned long long>(held_now),
                     static_cast<double>(held_units), static_cast<double>(held_angle));
  }
  logged_calls = c;
  logged_resets = r;
  logged_cleared = x;
}

}  // namespace internal

#if defined(RENODX_RR_MENU_RESET_TUNABLE)
// Test builds: the live test module finds the limits through this and changes them while the game runs.
extern "C" __declspec(dllexport) inline Tuning* RenoDXRrMenuResetTuning() {
  return &internal::tuning;
}
#endif

// Present thread. `on` is the row and RenoDX's master state together.
inline void Tick(bool on) {
  if (on) internal::Attach();
  internal::active.store(on && internal::hooked, std::memory_order_relaxed);
}

inline void Register() {
  debug_log::AddPart({.on_present = &internal::OnPresentLog});
}

inline void Remove() {
  internal::active.store(false, std::memory_order_relaxed);
  if (!internal::hooked) return;
  DetourTransactionBegin();
  DetourUpdateThread(GetCurrentThread());
  DetourDetach(reinterpret_cast<PVOID*>(&internal::real_set_constants),
               reinterpret_cast<PVOID>(&internal::HookSetConstants));
  DetourTransactionCommit();
  internal::hooked = false;
}

}  // namespace renodx::games::crimsondesert::rr_menu_reset
