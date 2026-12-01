/*
 * Copyright (C) 2026 RenoDX contributors
 * SPDX-License-Identifier: MIT
 */

// Ray Reconstruction keeps its history behind crafting menus.
//
// While a crafting menu such as the cauldron is open, the game raises Streamline's reset flag on every
// frame. A reset makes the upscaler drop everything it has gathered, so with Ray Reconstruction each
// such frame is denoised from its own samples alone and the room behind the menu looks blotchy and
// shimmers. A real reset (a cut, a teleport, a load) is a single frame.
//
// The hook on slSetConstants lets the first resets of a run through and clears the flag on the rest,
// until the game stops raising it. A jump of the reported camera inside a run lets resets through
// again. Everything else goes to Streamline as the game sent it; the flag is cleared on a copy, which
// Streamline keeps in place of the game's own.
//
// The hook is attached the first time the row is on and stays attached; while the row is off or
// RenoDX is in its Off profile it lets every call through.

#pragma once

#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#include <windows.h>

#include <detours.h>

#include <algorithm>
#include <atomic>
#include <cmath>
#include <cstdint>
#include <cstring>

#include <sl_consts.h>
#include <sl_core_types.h>

#include "./debug_log.hpp"

namespace renodx::games::crimsondesert::rr_menu_reset {

namespace internal {

// Resets at the start of a run, and after a camera jump, that go through as the game sent them.
inline constexpr uint32_t kPassedResets = 3;
// A step of the reported camera from one frame to the next beyond any of these is a jump. The move
// into a menu stays far below them (up to 0.011 units and 0.4% of the field of view a frame).
inline constexpr float kJumpDistance = 0.5f;    // game units, about a metre
inline constexpr float kJumpCosine = 0.9962f;   // 5 degrees between the forward axes
inline constexpr float kJumpFieldOfView = 0.05f;  // share of the field of view

// The calls this hook understands: the layout this add-on was built against. Any other version of
// the structure goes through untouched.
inline bool Known(const sl::Constants& c) {
  return c.structType == sl::Constants::s_structType && c.structVersion == sl::kStructVersion2;
}

struct Camera {
  sl::float3 pos;
  sl::float3 fwd;
  float fov = 0.f;
  uint32_t viewport = 0;
};

inline bool Jumped(const Camera& a, const Camera& b) {
  if (a.viewport != b.viewport) return true;
  const float dx = a.pos.x - b.pos.x;
  const float dy = a.pos.y - b.pos.y;
  const float dz = a.pos.z - b.pos.z;
  const float la = std::sqrt(a.fwd.x * a.fwd.x + a.fwd.y * a.fwd.y + a.fwd.z * a.fwd.z);
  const float lb = std::sqrt(b.fwd.x * b.fwd.x + b.fwd.y * b.fwd.y + b.fwd.z * b.fwd.z);
  const float cosine = (a.fwd.x * b.fwd.x + a.fwd.y * b.fwd.y + a.fwd.z * b.fwd.z) / (la * lb);
  const float fov_share = std::fabs(a.fov - b.fov) / (std::max)(std::fabs(b.fov), 1e-6f);
  // Written so that a value that is not a number counts as a jump.
  const bool within_limits = dx * dx + dy * dy + dz * dz <= kJumpDistance * kJumpDistance
                    && cosine >= kJumpCosine && fov_share <= kJumpFieldOfView;
  return !within_limits;
}

// sl::Result slSetConstants(const sl::Constants&, const sl::FrameToken&, const sl::ViewportHandle&)
using SetConstants = int (*)(const sl::Constants*, const void*, const sl::ViewportHandle*);
inline SetConstants real_set_constants = nullptr;
inline bool hooked = false;
inline bool attach_failed = false;

// The game calls slSetConstants from its render thread.
inline Camera last_camera = {};
inline bool have_last = false;
inline uint32_t run = 0;  // reset frames since the run began or the camera last jumped

inline std::atomic<bool> active{false};
inline std::atomic<uint64_t> calls{0};
inline std::atomic<uint64_t> game_resets{0};
inline std::atomic<uint64_t> cleared{0};
inline std::atomic<uint64_t> jumps{0};
inline std::atomic<uint64_t> unknown{0};

inline int HookSetConstants(const sl::Constants* values, const void* frame, const sl::ViewportHandle* viewport) {
  if (values == nullptr) return real_set_constants(values, frame, viewport);
  calls.fetch_add(1, std::memory_order_relaxed);
  if (!Known(*values)) {
    unknown.fetch_add(1, std::memory_order_relaxed);
    return real_set_constants(values, frame, viewport);
  }

  const Camera camera = {values->cameraPos, values->cameraFwd, values->cameraFOV,
                         viewport != nullptr ? static_cast<uint32_t>(*viewport) : 0u};
  const bool jumped = !have_last || Jumped(camera, last_camera);
  last_camera = camera;
  have_last = true;

  if (values->reset != sl::Boolean::eTrue) {
    run = 0;
    return real_set_constants(values, frame, viewport);
  }
  game_resets.fetch_add(1, std::memory_order_relaxed);
  if (run == 0 || jumped) {
    if (run != 0) jumps.fetch_add(1, std::memory_order_relaxed);
    run = 1;
  } else if (run < UINT32_MAX) {
    ++run;
  }
  if (!active.load(std::memory_order_relaxed) || run <= kPassedResets) {
    return real_set_constants(values, frame, viewport);
  }

  cleared.fetch_add(1, std::memory_order_relaxed);
  sl::Constants copy = *values;
  copy.reset = sl::Boolean::eFalse;
  return real_set_constants(&copy, frame, viewport);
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
    attach_failed = true;
    debug_log::Write("rr menu reset: could not hook slSetConstants; the fix stays off");
  } else {
    debug_log::Write("rr menu reset: hooked slSetConstants");
  }
  return hooked;
}

// Debug Logging: one summary every five seconds while the game raises resets.
inline uint64_t logged_ms = 0;
inline uint64_t logged_calls = 0;
inline uint64_t logged_resets = 0;
inline uint64_t logged_cleared = 0;
inline uint64_t logged_jumps = 0;
inline uint64_t logged_unknown = 0;

inline void OnPresentLog() {
  if (!hooked || !debug_log::Enabled()) return;
  const uint64_t now = GetTickCount64();
  if (now - logged_ms < 5000) return;
  logged_ms = now;
  const uint64_t c = calls.load(std::memory_order_relaxed);
  const uint64_t r = game_resets.load(std::memory_order_relaxed);
  const uint64_t x = cleared.load(std::memory_order_relaxed);
  const uint64_t j = jumps.load(std::memory_order_relaxed);
  const uint64_t u = unknown.load(std::memory_order_relaxed);
  if (u != logged_unknown) {
    debug_log::Write("rr menu reset: %llu calls with a Streamline structure version this build does not know, "
                     "passed untouched",
                     static_cast<unsigned long long>(u - logged_unknown));
    logged_unknown = u;
  }
  if (r == logged_resets) {
    logged_calls = c;
    return;
  }
  debug_log::Write("rr menu reset: %llu frames, %llu with the game's reset flag, %llu cleared, %llu camera jumps (fix %s)",
                   static_cast<unsigned long long>(c - logged_calls),
                   static_cast<unsigned long long>(r - logged_resets),
                   static_cast<unsigned long long>(x - logged_cleared),
                   static_cast<unsigned long long>(j - logged_jumps),
                   active.load(std::memory_order_relaxed) ? "on" : "off");
  logged_calls = c;
  logged_resets = r;
  logged_cleared = x;
  logged_jumps = j;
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
