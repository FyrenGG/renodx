/*
 * Copyright (C) 2026 RenoDX contributors
 * SPDX-License-Identifier: MIT
 */

// Ray Reconstruction keeps its history behind still menus.
//
// While a crafting menu such as the cauldron is open, the game draws the room from the menu's own
// camera and raises Streamline's reset flag on every frame. The camera it reports to Streamline stays
// the gameplay one and does not move. A reset makes the upscaler drop everything it has gathered, so
// with Ray Reconstruction every menu frame is denoised from that frame's samples alone: the room looks
// blotchy, smeared and shimmers. Closing the menu stops the resets and the picture settles. Measured
// at the cauldron on 2.05.00: the reset flag on 300 of 300 evaluates with the menu open, 0 of 300 with
// it closed; motion vectors near zero and depth consistent in both.
//
// The hook on slSetConstants passes the first resets of a run on as the game sent them (the cut into
// the menu is a real one) and clears the flag after that, for as long as the reported camera stays
// exactly where it was on the frame before. A reset on a frame where the camera moved, and a short
// run, go through untouched, so cuts and teleports still reset the upscaler. The game's own structure
// is put back after the call.
//
// The hook is attached the first time the row is on and stays attached; while the row is off or
// RenoDX is in its Off profile it only counts.

#pragma once

#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#include <windows.h>

#include <detours.h>

#include <atomic>
#include <cstdint>
#include <cstring>

#include <sl_consts.h>
#include <sl_core_types.h>

#include "./debug_log.hpp"

namespace renodx::games::crimsondesert::rr_menu_reset {

// Resets the game raises on consecutive still frames before the flag is cleared. The cut into the
// cauldron menu is a single frame; ten covers a short settle at menu frame rates (about a third of
// a second at 30 fps).
inline constexpr uint32_t kPassedResets = 10;

namespace internal {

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

// sl::Result slSetConstants(const sl::Constants&, const sl::FrameToken&, const sl::ViewportHandle&)
using SetConstants = int (*)(const sl::Constants*, const void*, const sl::ViewportHandle*);
inline SetConstants real_set_constants = nullptr;
inline bool hooked = false;
inline bool attach_failed = false;

// Render thread only.
inline Camera last_camera = {};
inline bool have_last = false;
inline uint32_t reset_run = 0;

inline std::atomic<bool> active{false};
inline std::atomic<uint64_t> calls{0};
inline std::atomic<uint64_t> game_resets{0};
inline std::atomic<uint64_t> cleared{0};

inline int HookSetConstants(const sl::Constants* values, const void* frame, const sl::ViewportHandle* viewport) {
  if (values == nullptr) return real_set_constants(values, frame, viewport);
  calls.fetch_add(1, std::memory_order_relaxed);

  const Camera camera = Read(*values, viewport != nullptr ? static_cast<uint32_t>(*viewport) : 0u);
  const bool still = have_last && std::memcmp(&camera, &last_camera, sizeof(Camera)) == 0;
  last_camera = camera;
  have_last = true;

  if (values->reset != sl::Boolean::eTrue) {
    reset_run = 0;
    return real_set_constants(values, frame, viewport);
  }
  game_resets.fetch_add(1, std::memory_order_relaxed);
  // A moving camera starts the count again: only a run of still frames is cleared.
  reset_run = still ? (reset_run < UINT32_MAX ? reset_run + 1 : reset_run) : 1u;
  if (!active.load(std::memory_order_relaxed) || reset_run <= kPassedResets) {
    return real_set_constants(values, frame, viewport);
  }

  cleared.fetch_add(1, std::memory_order_relaxed);
  auto* writable = const_cast<sl::Constants*>(values);
  writable->reset = sl::Boolean::eFalse;
  const int result = real_set_constants(values, frame, viewport);
  writable->reset = sl::Boolean::eTrue;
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

// Debug Logging: one line every five seconds while the counts move.
inline uint64_t logged_ms = 0;
inline uint64_t logged_calls = 0;
inline uint64_t logged_resets = 0;
inline uint64_t logged_cleared = 0;

inline void OnPresentLog() {
  if (!hooked || !debug_log::Enabled()) return;
  const uint64_t now = GetTickCount64();
  if (now - logged_ms < 5000) return;
  logged_ms = now;
  const uint64_t c = calls.load(std::memory_order_relaxed);
  const uint64_t r = game_resets.load(std::memory_order_relaxed);
  const uint64_t x = cleared.load(std::memory_order_relaxed);
  if (r == logged_resets && x == logged_cleared) {
    logged_calls = c;
    return;
  }
  debug_log::Write("rr menu reset: %llu frames, %llu with the game's reset flag, %llu cleared (fix %s)",
                   static_cast<unsigned long long>(c - logged_calls),
                   static_cast<unsigned long long>(r - logged_resets),
                   static_cast<unsigned long long>(x - logged_cleared),
                   active.load(std::memory_order_relaxed) ? "on" : "off");
  logged_calls = c;
  logged_resets = r;
  logged_cleared = x;
}

}  // namespace internal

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
