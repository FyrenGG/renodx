/*
 * Copyright (C) 2026 RenoDX contributors
 * SPDX-License-Identifier: MIT
 */

// The player's place in the debug log, so a log that ends in a crash says where the player was.
//
// While Debug Logging is on, a thread of its own (lowest priority) looks every 5 seconds and writes
//   position PT1:crimsondesert:<x>,<y>,<z>
// when the player has moved 5 m or more since the last line (the same text the support report has,
// which the play tester add-on takes). One line says when the place is lost (menus, loading).
//
// Finding the place the first time looks through the game's memory, about a second
// (player_location.hpp); after that each look is three reads. So the looking never runs on the
// game's threads, and while nothing is found it is tried less and less often: after 10, 20, 40, 80 s
// and then every 2 minutes.
//
// player_location keeps what it found in statics, so every call goes through Line() or the thread,
// both under one lock. The thread holds a reference to this add-on and leaves through
// FreeLibraryAndExitThread, so the add-on cannot be unloaded under it; Shutdown, from ReShade's
// AddonUninit, stops it and waits for it before ReShade lets the add-on go.

#pragma once

#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#include <windows.h>

#include <atomic>
#include <mutex>
#include <string>

#include "./debug_log.hpp"
#include "./player_location.hpp"

namespace renodx::games::crimsondesert::position_trail {

namespace internal {

inline constexpr DWORD kFirstLookMs = 1000;
inline constexpr DWORD kLookMs = 5000;
inline constexpr DWORD kFirstRetryMs = 10000;
inline constexpr DWORD kLongestRetryMs = 120000;
inline constexpr float kMoveMeters = 5.0f;

inline std::mutex place_mutex;
inline std::atomic<bool> wanted{false};
inline std::atomic<bool> running{false};
inline std::atomic<HANDLE> wake{nullptr};
inline std::atomic<HANDLE> thread{nullptr};

inline DWORD WINAPI Run(void* module) {
  SetThreadPriority(GetCurrentThread(), THREAD_PRIORITY_LOWEST);
  float last[3] = {};
  bool have_last = false;
  bool said_lost = false;
  DWORD wait_ms = kFirstLookMs;
  for (;;) {
    WaitForSingleObject(wake.load(std::memory_order_acquire), wait_ms);
    if (!wanted.load(std::memory_order_acquire)) {
      running.store(false, std::memory_order_release);
      // A Start between the check and the store saw this thread running and started none: carry on.
      if (!wanted.load(std::memory_order_acquire) || running.exchange(true, std::memory_order_acq_rel)) break;
      continue;
    }
    float place[3] = {};
    bool found = false;
    {
      const std::lock_guard lock(place_mutex);
      found = player_location::Place(player_location::kCrimsonDesert, place);
    }
    if (found) {
      wait_ms = kLookMs;
      said_lost = false;
      const float dx = place[0] - last[0];
      const float dy = place[1] - last[1];
      const float dz = place[2] - last[2];
      if (!have_last || dx * dx + dy * dy + dz * dz >= kMoveMeters * kMoveMeters) {
        debug_log::Write("position %s", player_location::Format(player_location::kCrimsonDesert, place).c_str());
        last[0] = place[0], last[1] = place[1], last[2] = place[2];
        have_last = true;
      }
    } else {
      wait_ms = wait_ms < kFirstRetryMs ? kFirstRetryMs : (wait_ms >= kLongestRetryMs / 2 ? kLongestRetryMs : wait_ms * 2);
      // Written again once found, even at the same spot.
      have_last = false;
      if (!said_lost) {
        debug_log::Write("position not found (menu or loading screen, or a game version this build does not know)");
        said_lost = true;
      }
    }
  }
  FreeLibraryAndExitThread(static_cast<HMODULE>(module), 0);
}

}  // namespace internal

// The report line (see player_location::Line), under the lock the thread uses. Can wait about a
// second while the thread is looking through the game's memory.
inline std::string Line() {
  const std::lock_guard lock(internal::place_mutex);
  return player_location::Line();
}

// Debug Logging on: starts the thread, or keeps the one that is still running.
inline void Start() {
  using namespace internal;
  wanted.store(true, std::memory_order_release);
  if (wake.load(std::memory_order_acquire) == nullptr) wake.store(CreateEventW(nullptr, FALSE, FALSE, nullptr), std::memory_order_release);
  if (wake.load(std::memory_order_acquire) == nullptr) return;
  if (running.exchange(true, std::memory_order_acq_rel)) {
    SetEvent(wake.load(std::memory_order_acquire));
    return;
  }
  HMODULE module = nullptr;
  if (GetModuleHandleExW(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS, reinterpret_cast<LPCWSTR>(&Run), &module) == FALSE) {
    running.store(false, std::memory_order_release);
    return;
  }
  HANDLE started = CreateThread(nullptr, 0, &Run, module, 0, nullptr);
  if (started == nullptr) {
    FreeLibrary(module);
    running.store(false, std::memory_order_release);
    return;
  }
  // The handle of a thread that has ended since is closed here.
  if (HANDLE old = thread.exchange(started, std::memory_order_acq_rel); old != nullptr) CloseHandle(old);
}

// Debug Logging off: the thread ends at its next wake, which this brings forward.
inline void Stop() {
  internal::wanted.store(false, std::memory_order_release);
  if (HANDLE event = internal::wake.load(std::memory_order_acquire); event != nullptr) SetEvent(event);
}

// Before the add-on is unloaded (AddonUninit, never DllMain): stops the thread and waits for it, at
// most 5 seconds (a look through memory takes about one).
inline void Shutdown() {
  Stop();
  if (HANDLE old = internal::thread.exchange(nullptr, std::memory_order_acq_rel); old != nullptr) {
    WaitForSingleObject(old, 5000);
    CloseHandle(old);
  }
}

}  // namespace renodx::games::crimsondesert::position_trail
