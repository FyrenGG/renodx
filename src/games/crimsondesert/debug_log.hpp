/*
 * Copyright (C) 2026 RenoDX contributors
 * SPDX-License-Identifier: MIT
 */

#pragma once

// Session log for the Debug Logging switch.
//
// One file per process, opened the first time the switch is on:
//   <folder of the game exe>\renodx-debug\renodx-YYYYMMDD-HHMMSS-pid<PID>.log
// with %LOCALAPPDATA%\RenoDX\CrimsonDesert\debug\ as the fallback when the game folder cannot be
// created or written. Turning the switch off writes "debug logging off" and stops writing; turning it
// on again appends to the same file. The newest 10 renodx-*.log files are kept.
//
// Previous session check: before the first Start opens its file, the tail of the newest earlier log is
// read. The "shutdown presents=" line comes from DLL_PROCESS_DETACH, which the game usually skips on a
// normal quit, so a log without it is checked against the game's own log of that process
// (%LOCALAPPDATA%\Pearl Abyss\log\Launcher_*_<pid>.log): when that one ends with the game's
// "Terminate" line the quit was normal. Otherwise the new log says the previous session ended without
// a clean shutdown. It also names the newest game crash dump (DumpCache\reports) and the game's crash
// marker (DumpCache\last_crash) written after that log was created. The game removes large dumps at
// its next launch, before this runs, so the marker is often all that is left. Those files are only
// read, never copied, moved or deleted.
//
// Modules: the header lists the upscaler, frame generation and add-on modules loaded so far. Later
// loads come from a loader notification (LdrRegisterDllNotification) that copies the name into a
// small lock-free queue, drained on the present thread, so no module snapshot runs on a timer.
//
// Add-ons and settings: CopySetup, once per session when asked for, copies ReShade.ini, the effect
// preset, the other add-ons and their own settings files into renodx-debug\addons + settings
// (CopySetupLocked).
//
// ReShade.log: ReShade starts its log anew at every launch, so the one from a session that crashed is
// gone once the game is started again. While the switch is on, what ReShade adds to its log is copied
// every 2 seconds into reshade-<the session log's date and pid>.log in the same folder (CopyReShadeLog).
// ReShade's file is only read, shared, never locked. The copy keeps the first 1 MB of ReShade's log,
// then the newest lines: past 1 MB of new lines in one look, or 16 MB in all, what lies between is
// left out with a line that says so. The newest 10 copies are kept. The game's crash reporter runs
// ReShade too, so the game's log can be ReShade.log1 or later: the copy takes the log whose loading
// thread belongs to this process (FindOwnReShadeLog). Presents stop when the GPU is lost,
// so the GPU loss handler starts a short burst of copies on a thread of its own (right away, then over
// the next 8 seconds) to catch ReShade's last lines; a clean exit and the switch going off copy once more.
//
// Parts: a feature adds to the log through AddPart, while the add-on loads, instead of this file or
// the add-on's switch knowing about it. A part hears when the log starts and stops or the GPU is lost
// and runs every present (struct Part), and writes with Write and friends. Shader activity is one.
//
// GPU loss: the first Start also installs a first-chance exception handler for the DXGI error the
// game raises when its device is lost. The report (the parts' lines, then the "device
// removed" line) goes out from the present poll, destroy_device or that handler, whichever sees the
// loss first (GpuLossCatch and above it).
//
// GPU: init_device only stores the device. The adapter queries (ReShade's get_property and the DXGI
// query each create a DXGI factory) wait until logging is on.
//
// Every line goes straight to WriteFile (no CRT buffering), so it is in the OS file cache once the
// call returns and survives a process crash. FlushFileBuffers runs only after crash, GPU removal and
// shutdown lines (WriteImportant). The last 64 lines also sit in a static ring that the crash writer
// copies without touching the heap (CopyRecentLines).
//
// Line format: [HH:MM:SS.mmm +SSSS.SSSs f=<presents>] <text>
//   HH:MM:SS.mmm  local wall time
//   +SSSS.SSS     seconds since the game process started
//   f             present count the caller last passed to SetFrame
//
// Size: at 64 MB shader activity lines stop (one "log size cap reached" line); setting, flag, crash
// and GPU lines go on. At twice that only WriteImportant lines are written, so no caller can fill a
// disk.
//
// Threads: Write and friends are safe from any thread and never take a lock. When the switch is off
// they are one relaxed atomic load and a return. Start, Stop, LogDevice, LogSwapchain, OnDestroyDevice
// and HeaderText share one mutex, which OnPresentTick takes only to write queued module loads.
// LogSettings, LogFlags and OnPresentTick keep present-thread state and must be called from the
// present thread only.
//
// Define RENODX_CRIMSONDESERT_DEBUG_STANDALONE before including this file to build the writer, the
// formatter, the ring and the flag logger without ReShade (offline tests). LogDevice, LogSwapchain,
// LogSettings and the ReShade.log line drop out in that mode.

#include <windows.h>

#include <tlhelp32.h>

#include <algorithm>
#include <atomic>
#include <cstdarg>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <cwchar>
#include <iterator>
#include <limits>
#include <mutex>
#include <string>
#include <vector>
// The GPU loss handler needs only the D3D12 types, so offline tests build it too.
#include <d3d12.h>

#ifndef RENODX_CRIMSONDESERT_DEBUG_STANDALONE
#include <dxgi1_4.h>
#include <include/reshade.hpp>
#include "../../utils/settings.hpp"
#endif

#include "./shared.h"

namespace renodx::games::crimsondesert::debug_log {

enum class LineKind : uint8_t {
  kNormal,     // kept up to the hard cap
  kImportant,  // crash, GPU removal, shutdown: always written, then flushed to disk
  kActivity,   // shader activity: dropped once the file reaches the size cap
  kBulk,       // full shader lists: dropped at the size cap and kept out of the recent-lines ring
};

// A feature that adds to the log (AddPart). Every callback is optional.
struct Part {
  // The log opened or the switch came back on / the switch is about to go off. Both run on the thread
  // that flipped the switch, outside this file's lock, and may write to the log.
  void (*on_start)() = nullptr;
  void (*on_stop)() = nullptr;
  // Present thread, every present, also while the switch is off, so a part can see it flip.
  void (*on_present)() = nullptr;
  // The GPU was lost, right before the flushed "device removed" line, once. Runs on whichever thread saw
  // it first, which can be inside the exception handler while other threads are stuck, so it must not
  // wait for anything.
  void (*on_gpu_loss)() = nullptr;
};

namespace internal {

inline constexpr size_t kRingLines = 64;
inline constexpr size_t kRingLineSize = 256;
inline constexpr size_t kMaxLineSize = 4096;
inline constexpr uint64_t kSizeCap = 64ull * 1024ull * 1024ull;
inline constexpr uint64_t kHardSizeCap = 2ull * kSizeCap;
inline constexpr size_t kKeepLogs = 10;
inline constexpr size_t kPathSize = 1024;
inline constexpr uint32_t kMaxFlagLinesPerSecond = 20;
inline constexpr uint64_t kAliveIntervalMs = 30000;
inline constexpr size_t kMaxTrackedModules = 256;

inline std::atomic<bool> enabled{false};
inline std::atomic<HANDLE> file{nullptr};
inline std::atomic<uint64_t> frame{0};
inline std::atomic<uint64_t> bytes_written{0};
inline std::atomic<bool> cap_logged{false};
inline std::atomic<bool> hard_cap_logged{false};

// Clock: seconds since process start = origin_seconds + (QPC - qpc_origin) / qpc_frequency.
inline std::atomic<int64_t> qpc_origin{0};
inline std::atomic<int64_t> qpc_frequency{1};
inline std::atomic<double> origin_seconds{0.0};

// Recent-lines ring. Writers claim a slot with one fetch_add and copy into it; the crash writer reads
// it without synchronisation and accepts a torn line.
inline char ring[kRingLines][kRingLineSize] = {};
inline std::atomic<uint64_t> ring_next{0};

// Guards everything below that is not atomic. Never taken by the Write path.
inline std::mutex state_mutex;
inline std::atomic<bool> folder_ready{false};
inline bool folder_is_fallback = false;
inline wchar_t folder[kPathSize] = {};
inline wchar_t path[kPathSize] = {};
inline char flavor[32] = {};

struct StaticFacts {
  bool gathered = false;
  char addon_path[kPathSize] = {};
  uint32_t addon_timestamp = 0;
  char exe_path[kPathSize] = {};
  char exe_version[32] = "unknown";
  uint32_t exe_timestamp = 0;
  uint32_t exe_image_size = 0;
  char steam_build[32] = "unknown";
  char steam_manifest[kPathSize] = {};
  char os[64] = "unknown";
  char wine[96] = "no";
  char reshade_version[64] = "unknown";
  char reshade_path[kPathSize] = {};
  wchar_t reshade_module[kPathSize] = {};
};
inline StaticFacts facts;

inline char gpu_summary[512] = {};
inline char gpu_caps[256] = {};
inline bool gpu_known = false;
// gpu_known for the present thread, read without the state mutex.
inline std::atomic<bool> gpu_known_ready{false};
inline char swapchain_summary[256] = {};
inline bool swapchain_known = false;

inline uintptr_t logged_modules[kMaxTrackedModules] = {};
inline size_t logged_module_count = 0;

// Previous session check, filled once by the first Start before the new log is opened.
inline constexpr DWORD kPreviousTailBytes = 4096;
enum class GameExit : uint8_t {
  kNotChecked,  // the session log had its shutdown line, or no earlier log
  kNoGameLog,   // no game log for that process
  kNormal,      // the game log ends with its "Terminate" line
  kAbnormal,    // the game log ends without it
};
inline std::atomic<bool> previous_unclean{false};
inline char previous_log_name[MAX_PATH * 3] = {};
inline char previous_dump_path[kPathSize * 3] = {};
inline char previous_game_log_name[MAX_PATH * 3] = {};
inline GameExit previous_game_exit = GameExit::kNotChecked;
inline char previous_crash_marker[64] = {};
// %LOCALAPPDATA%\Pearl Abyss (DumpCache\reports, DumpCache\last_crash, log\). Tests point this
// somewhere else; the addon leaves it empty.
inline wchar_t pearl_abyss_folder_override[kPathSize] = {};

// Late module loads, from the loader notification to the present thread. A slot goes 0 (free) ->
// 1 (being written by the notification) -> 2 (ready) -> 0 (taken by the drain).
inline constexpr size_t kModuleQueueSlots = 32;
struct ModuleNote {
  std::atomic<uint32_t> state{0};
  const void* base = nullptr;
  uint32_t size = 0;
  wchar_t path[kPathSize] = {};
};
inline ModuleNote module_queue[kModuleQueueSlots];
inline std::atomic<uint32_t> module_queue_next{0};
inline std::atomic<uint32_t> module_queue_pending{0};
inline std::atomic<uint32_t> module_queue_dropped{0};
inline std::atomic<void*> module_cookie{nullptr};
inline std::atomic<bool> module_notifications{false};
inline bool module_notifications_tried = false;
inline constexpr uint32_t kModuleRescanAliveLines = 10;  // fallback without notifications: every 5 min

inline std::atomic<bool> device_removed_logged{false};

inline constexpr size_t kMaxParts = 8;
inline Part parts[kMaxParts];
inline std::atomic<size_t> part_count{0};
inline std::atomic<bool> parts_started{false};

inline void RunParts(void (*Part::*callback)()) {
  const size_t count = part_count.load(std::memory_order_acquire);
  for (size_t i = 0; i < count; ++i) {
    if (void (*run)() = parts[i].*callback) run();
  }
}

// Present-thread baselines. Start raises these so the next call writes a full dump.
inline std::atomic<bool> settings_need_dump{true};
inline std::atomic<bool> tick_need_reset{true};

struct FlagWordState {
  std::atomic<bool> need_dump{true};
  std::atomic<uint32_t> last_value{0};
  uint32_t logged = 0;
  uint32_t lines_this_second = 0;
  uint32_t suppressed = 0;
};
inline FlagWordState flag_words[3];

struct TickState {
  uint64_t last_second_ms = 0;
  uint64_t last_alive_ms = 0;
  uint64_t frame_at_alive = 0;
  uint32_t alive_lines = 0;
};
inline TickState tick;

struct FlagName {
  uint32_t bit;
  const char* name;
};

// Bit names from shared.h. CUSTOM_FLAGS__SUN_MOON_ADJUSTMENTS aliases SUN_IMPROVEMENTS and is left out.
inline constexpr FlagName kCustomFlagNames[] = {
    {CUSTOM_FLAGS__TONE_MAP_TYPE, "TONE_MAP_TYPE"},
    {CUSTOM_FLAGS__SDR_BLACK_CRUSH_FIX, "SDR_BLACK_CRUSH_FIX"},
    {CUSTOM_FLAGS__IMPROVED_AUTO_EXPOSURE, "IMPROVED_AUTO_EXPOSURE"},
    {CUSTOM_FLAGS__DISABLE_AWB, "DISABLE_AWB"},
    {CUSTOM_FLAGS__DISABLE_HERO_LIGHTS, "DISABLE_HERO_LIGHTS"},
    {CUSTOM_FLAGS__FILM_GRAIN_TYPE, "FILM_GRAIN_TYPE"},
    {CUSTOM_FLAGS__SHARPENING_TYPE, "SHARPENING_TYPE"},
    {CUSTOM_FLAGS__SKY_SCATTERING, "SKY_SCATTERING"},
    {CUSTOM_FLAGS__SUN_IMPROVEMENTS, "SUN_IMPROVEMENTS"},
    {CUSTOM_FLAGS__MICRO_SHADOW_QUALITY_BIT0, "MICRO_SHADOW_QUALITY_BIT0"},
    {CUSTOM_FLAGS__MICRO_SHADOW_QUALITY_BIT1, "MICRO_SHADOW_QUALITY_BIT1"},
    {CUSTOM_FLAGS__RT_QUALITY_BIT0, "RT_QUALITY_BIT0"},
    {CUSTOM_FLAGS__RT_QUALITY_BIT1, "RT_QUALITY_BIT1"},
    {CUSTOM_FLAGS__MATERIAL_IMPROVEMENTS, "MATERIAL_IMPROVEMENTS"},
    {CUSTOM_FLAGS__IMPROVED_AUTO_EXPOSURE_PERCEPTUAL, "IMPROVED_AUTO_EXPOSURE_PERCEPTUAL"},
    {CUSTOM_FLAGS__DAWN_DUSK_IMPROVEMENTS, "DAWN_DUSK_IMPROVEMENTS"},
    {CUSTOM_FLAGS__SNOW_FOG_FIX, "SNOW_FOG_FIX"},
    {CUSTOM_FLAGS__BOUNCE_FLASH_CLAMP, "BOUNCE_FLASH_CLAMP"},
    {CUSTOM_FLAGS__TONEMAP_DEBUG_BIT1, "TONEMAP_DEBUG_BIT1"},
    {CUSTOM_FLAGS__RR_ENABLED, "RR_ENABLED"},
    {CUSTOM_FLAGS__AURORA_BOREALIS, "AURORA_BOREALIS"},
    {CUSTOM_FLAGS__NIGHT_SKY_ATTENUATION, "NIGHT_SKY_ATTENUATION"},
    {CUSTOM_FLAGS__FOLIAGE_IMPROVEMENTS, "FOLIAGE_IMPROVEMENTS"},
    {CUSTOM_FLAGS__FOLIAGE_IMPROVEMENTS_BIT1, "FOLIAGE_IMPROVEMENTS_BIT1"},
    {CUSTOM_FLAGS__PURKINJE_EFFECT, "PURKINJE_EFFECT"},
    {CUSTOM_FLAGS__CUSTOM_WEATHER_EDITING, "CUSTOM_WEATHER_EDITING"},
    {CUSTOM_FLAGS__MOON_ADJUSTMENTS, "MOON_ADJUSTMENTS"},
    {CUSTOM_FLAGS__BASIC_POSTPROCESS_FINAL, "BASIC_POSTPROCESS_FINAL"},
    {CUSTOM_FLAGS__FOLIAGE_SPEEDTREE_WIND_COHERENCE, "FOLIAGE_SPEEDTREE_WIND_COHERENCE"},
    {CUSTOM_FLAGS__SHADOW_EDGE_NOISE_FIX, "SHADOW_EDGE_NOISE_FIX"},
    {CUSTOM_FLAGS__MILKY_WAY_ALPHA_OCCLUSION, "MILKY_WAY_ALPHA_OCCLUSION"},
    {CUSTOM_FLAGS__DISABLE_DISTORTION, "DISABLE_DISTORTION"},
};

inline constexpr FlagName kCustomFlags2Names[] = {
    {CUSTOM_FLAGS2__DIRECT_LIGHT_MATRIX_FIX, "DIRECT_LIGHT_MATRIX_FIX"},
    {CUSTOM_FLAGS2__SPECTRAL_STRENGTH_SUBTLE, "SPECTRAL_STRENGTH_SUBTLE"},
    {CUSTOM_FLAGS2__SPECTRAL_STRENGTH_BALANCED, "SPECTRAL_STRENGTH_BALANCED"},
    {CUSTOM_FLAGS2__SHADOW_BAND_FIX, "SHADOW_BAND_FIX"},
    {CUSTOM_FLAGS2__MICRO_SHADOW_FLICKER_FIX, "DISPLACED_DEPTH_FLICKER_FIX"},
    {CUSTOM_FLAGS2__MICRO_SHADOW_STRENGTH_SUBTLE, "MICRO_SHADOW_STRENGTH_SUBTLE"},
    {CUSTOM_FLAGS2__MICRO_SHADOW_STRENGTH_STRONG, "MICRO_SHADOW_STRENGTH_STRONG"},
    {CUSTOM_FLAGS2__ATMOSPHERIC_FOLIAGE_FLICKER_FIX, "ATMOSPHERIC_FOLIAGE_FLICKER_FIX"},
    {CUSTOM_FLAGS2__FOLIAGE_SNOW_PATCH_FIX, "FOLIAGE_SNOW_PATCH_FIX"},
    {CUSTOM_FLAGS2__SMOKE_FIX_BIT0, "SMOKE_FIX_BIT0"},
    {CUSTOM_FLAGS2__SMOKE_FIX_BIT1, "SMOKE_FIX_BIT1"},
    {CUSTOM_FLAGS2__FINE_PARTICLE_FIX, "FINE_PARTICLE_FIX"},
};

inline constexpr FlagName kCustomFlags3Names[] = {
    {CUSTOM_FLAGS3__BOUNCE_HISTORY_FIX, "BOUNCE_HISTORY_FIX"},
    {CUSTOM_FLAGS3__GI_SKY_SEARCH, "GI_SKY_SEARCH"},
    {CUSTOM_FLAGS3__BOUNCE_HISTORY_LONG, "BOUNCE_HISTORY_LONG"},
};

// ---------------------------------------------------------------------------------------------
// Pure formatting (no globals, tested offline)

inline size_t FormatPrefix(char* dst, size_t cap, const SYSTEMTIME& local, double seconds, uint64_t presents) {
  if (dst == nullptr || cap == 0) return 0;
  const int n = std::snprintf(
      dst, cap, "[%02u:%02u:%02u.%03u +%08.3fs f=%llu] ",
      static_cast<unsigned>(local.wHour), static_cast<unsigned>(local.wMinute),
      static_cast<unsigned>(local.wSecond), static_cast<unsigned>(local.wMilliseconds),
      seconds, static_cast<unsigned long long>(presents));
  if (n < 0) {
    dst[0] = '\0';
    return 0;
  }
  return (std::min)(static_cast<size_t>(n), cap - 1);
}

// Prefix + text + '\n', NUL terminated. Embedded line breaks become spaces so every entry stays one
// line. Returns the length including the trailing '\n', or 0 when cap is too small.
inline size_t FormatLineV(char* dst, size_t cap, const SYSTEMTIME& local, double seconds, uint64_t presents,
                          const char* fmt, va_list args) {
  if (dst == nullptr || cap < 3) return 0;
  const size_t prefix = FormatPrefix(dst, cap - 1, local, seconds, presents);
  const size_t room = cap - 1 - prefix;  // vsnprintf writes at most room - 1 chars plus the NUL
  const int m = std::vsnprintf(dst + prefix, room, fmt, args);
  size_t text = 0;
  if (m > 0) text = (std::min)(static_cast<size_t>(m), room - 1);
  size_t len = prefix + text;
  for (size_t i = prefix; i < len; ++i) {
    if (dst[i] == '\n' || dst[i] == '\r') dst[i] = ' ';
  }
  dst[len++] = '\n';
  dst[len] = '\0';
  return len;
}

inline size_t FormatLine(char* dst, size_t cap, const SYSTEMTIME& local, double seconds, uint64_t presents,
                         const char* fmt, ...) {
  va_list args;
  va_start(args, fmt);
  const size_t len = FormatLineV(dst, cap, local, seconds, presents, fmt, args);
  va_end(args);
  return len;
}

inline size_t Append(char* dst, size_t cap, size_t pos, const char* text) {
  if (dst == nullptr || cap == 0 || pos >= cap - 1) return pos;
  while (*text != '\0' && pos < cap - 1) dst[pos++] = *text++;
  dst[pos] = '\0';
  return pos;
}

inline const char* FlagBitName(uint32_t bit, const FlagName* names, size_t count, char* scratch, size_t scratch_cap) {
  for (size_t i = 0; i < count; ++i) {
    if (names[i].bit == bit) return names[i].name;
  }
  unsigned index = 0;
  while (index < 32 && (bit >> index) != 1u) ++index;
  std::snprintf(scratch, scratch_cap, "BIT%u", index);
  return scratch;
}

// "<label> 0x0000ABCD NAME NAME" for a full dump.
inline size_t FormatFlagsFull(char* dst, size_t cap, const char* label, uint32_t value,
                              const FlagName* names, size_t count) {
  if (dst == nullptr || cap == 0) return 0;
  const int n = std::snprintf(dst, cap, "%s 0x%08X", label, value);
  size_t pos = n < 0 ? 0 : (std::min)(static_cast<size_t>(n), cap - 1);
  char scratch[16];
  for (uint32_t i = 0; i < 32; ++i) {
    const uint32_t bit = 1u << i;
    if ((value & bit) == 0u) continue;
    pos = Append(dst, cap, pos, " ");
    pos = Append(dst, cap, pos, FlagBitName(bit, names, count, scratch, sizeof(scratch)));
  }
  return pos;
}

// "<label> +SET -CLEARED" for a change. Returns 0 when nothing changed.
inline size_t FormatFlagsChange(char* dst, size_t cap, const char* label, uint32_t before, uint32_t after,
                                const FlagName* names, size_t count) {
  if (dst == nullptr || cap == 0) return 0;
  dst[0] = '\0';
  if (before == after) return 0;
  size_t pos = Append(dst, cap, 0, label);
  char scratch[16];
  for (uint32_t i = 0; i < 32; ++i) {
    const uint32_t bit = 1u << i;
    if ((after & bit) != 0u && (before & bit) == 0u) {
      pos = Append(dst, cap, pos, " +");
      pos = Append(dst, cap, pos, FlagBitName(bit, names, count, scratch, sizeof(scratch)));
    }
  }
  for (uint32_t i = 0; i < 32; ++i) {
    const uint32_t bit = 1u << i;
    if ((before & bit) != 0u && (after & bit) == 0u) {
      pos = Append(dst, cap, pos, " -");
      pos = Append(dst, cap, pos, FlagBitName(bit, names, count, scratch, sizeof(scratch)));
    }
  }
  return pos;
}

// Name for a GetDeviceRemovedReason result.
inline const char* DeviceRemovedReasonName(HRESULT reason) {
  switch (reason) {
    case DXGI_ERROR_DEVICE_HUNG:           return "DXGI_ERROR_DEVICE_HUNG";
    case DXGI_ERROR_DEVICE_REMOVED:        return "DXGI_ERROR_DEVICE_REMOVED";
    case DXGI_ERROR_DEVICE_RESET:          return "DXGI_ERROR_DEVICE_RESET";
    case DXGI_ERROR_DRIVER_INTERNAL_ERROR: return "DXGI_ERROR_DRIVER_INTERNAL_ERROR";
    case DXGI_ERROR_INVALID_CALL:          return "DXGI_ERROR_INVALID_CALL";
    case E_OUTOFMEMORY:                    return "E_OUTOFMEMORY";
    default:                               return "unknown";
  }
}

inline bool ContainsText(const char* text, size_t len, const char* needle) {
  const size_t needle_len = std::strlen(needle);
  if (text == nullptr || needle_len == 0 || len < needle_len) return false;
  for (size_t i = 0; i + needle_len <= len; ++i) {
    if (std::memcmp(text + i, needle, needle_len) == 0) return true;
  }
  return false;
}

// True when the text holds the line a clean exit writes last.
inline bool HasShutdownLine(const char* text, size_t len) {
  return ContainsText(text, len, "shutdown presents=");
}

// True when a game log (Launcher_*.log) holds the line the game writes when it quits normally:
// "(<time>) (<id>) [I] [Success](0) [Terminate ...]".
inline bool HasGameTerminateLine(const char* text, size_t len) {
  return ContainsText(text, len, "[Terminate ");
}

// Process id from a session log name, "renodx-YYYYMMDD-HHMMSS-pid<PID>.log". 0 when there is none.
inline DWORD PidFromLogName(const wchar_t* name) {
  const wchar_t* at = std::wcsstr(name, L"-pid");
  if (at == nullptr) return 0;
  at += 4;
  DWORD pid = 0;
  const wchar_t* digits = at;
  for (; *at >= L'0' && *at <= L'9'; ++at) pid = pid * 10u + static_cast<DWORD>(*at - L'0');
  return (at != digits && *at == L'.') ? pid : 0;
}

// Keeps the printable ASCII of a small marker file ("2026-09-29T10:14:31.417178Z").
inline void SanitizeMarker(const char* src, size_t len, char* dst, size_t cap) {
  if (cap == 0) return;
  size_t out = 0;
  for (size_t i = 0; i < len && out < cap - 1; ++i) {
    const char c = src[i];
    if (c > ' ' && c < 0x7F) dst[out++] = c;
  }
  dst[out] = '\0';
}

inline void WideToUtf8(const wchar_t* src, char* dst, size_t cap) {
  if (dst == nullptr || cap == 0) return;
  dst[0] = '\0';
  if (src == nullptr || src[0] == L'\0') return;
  const int n = WideCharToMultiByte(CP_UTF8, 0, src, -1, dst, static_cast<int>(cap), nullptr, nullptr);
  if (n <= 0) {
    // Too long for dst: keep the ASCII part rather than nothing.
    size_t i = 0;
    for (; src[i] != L'\0' && i < cap - 1; ++i) dst[i] = (src[i] < 0x80) ? static_cast<char>(src[i]) : '?';
    dst[i] = '\0';
  }
  dst[cap - 1] = '\0';
}

// ---------------------------------------------------------------------------------------------
// Writer

inline void InitClock() {
  LARGE_INTEGER frequency = {};
  LARGE_INTEGER now = {};
  QueryPerformanceFrequency(&frequency);
  QueryPerformanceCounter(&now);
  double since_start = 0.0;
  FILETIME creation = {};
  FILETIME exit_time = {};
  FILETIME kernel = {};
  FILETIME user = {};
  if (GetProcessTimes(GetCurrentProcess(), &creation, &exit_time, &kernel, &user) != FALSE) {
    FILETIME system_now = {};
    GetSystemTimeAsFileTime(&system_now);
    const uint64_t c = (static_cast<uint64_t>(creation.dwHighDateTime) << 32u) | creation.dwLowDateTime;
    const uint64_t s = (static_cast<uint64_t>(system_now.dwHighDateTime) << 32u) | system_now.dwLowDateTime;
    if (s > c) since_start = static_cast<double>(s - c) / 1e7;
  }
  qpc_frequency.store(frequency.QuadPart > 0 ? frequency.QuadPart : 1, std::memory_order_relaxed);
  qpc_origin.store(now.QuadPart, std::memory_order_relaxed);
  origin_seconds.store(since_start, std::memory_order_relaxed);
}

inline double ElapsedSeconds() {
  LARGE_INTEGER now = {};
  QueryPerformanceCounter(&now);
  return origin_seconds.load(std::memory_order_relaxed)
         + static_cast<double>(now.QuadPart - qpc_origin.load(std::memory_order_relaxed))
               / static_cast<double>(qpc_frequency.load(std::memory_order_relaxed));
}

inline void RingPush(const char* line, size_t len) {
  const uint64_t index = ring_next.fetch_add(1, std::memory_order_relaxed);
  char* slot = ring[index % kRingLines];
  if (len > 0 && line[len - 1] == '\n') --len;
  len = (std::min)(len, kRingLineSize - 1);
  std::memcpy(slot, line, len);
  slot[len] = '\0';
}

inline void WriteKindV(LineKind kind, const char* fmt, va_list args);

inline void WriteKindF(LineKind kind, const char* fmt, ...) {
  va_list args;
  va_start(args, fmt);
  WriteKindV(kind, fmt, args);
  va_end(args);
}

inline void Emit(LineKind kind, const char* line, size_t len) {
  if (kind != LineKind::kBulk) RingPush(line, len);
  HANDLE handle = file.load(std::memory_order_acquire);
  if (handle == nullptr) return;

  const uint64_t size = bytes_written.load(std::memory_order_relaxed);
  if (kind == LineKind::kActivity || kind == LineKind::kBulk) {
    if (size >= kSizeCap) {
      if (!cap_logged.exchange(true)) {
        WriteKindF(LineKind::kNormal, "log size cap reached: shader activity is no longer logged");
      }
      return;
    }
  } else if (kind == LineKind::kNormal && size >= kHardSizeCap) {
    if (!hard_cap_logged.exchange(true)) {
      WriteKindF(LineKind::kImportant, "log hard size cap reached: only crash and GPU lines from here");
    }
    return;
  }

  DWORD written = 0;
  if (WriteFile(handle, line, static_cast<DWORD>(len), &written, nullptr) != FALSE) {
    bytes_written.fetch_add(written, std::memory_order_relaxed);
  }
  if (kind == LineKind::kImportant) FlushFileBuffers(handle);
}

inline void WriteKindV(LineKind kind, const char* fmt, va_list args) {
  char line[kMaxLineSize];
  SYSTEMTIME local = {};
  GetLocalTime(&local);
  const size_t len = FormatLineV(line, sizeof(line), local, ElapsedSeconds(),
                                 frame.load(std::memory_order_relaxed), fmt, args);
  if (len != 0) Emit(kind, line, len);
}

// ---------------------------------------------------------------------------------------------
// Folder, file and retention

inline bool TryFolder(const wchar_t* dir) {
  if (CreateDirectoryW(dir, nullptr) == FALSE && GetLastError() != ERROR_ALREADY_EXISTS) return false;
  wchar_t probe[kPathSize];
  if (swprintf_s(probe, L"%ls\\renodx-write-test-%lu.tmp", dir, GetCurrentProcessId()) < 0) return false;
  HANDLE handle = CreateFileW(probe, GENERIC_WRITE, 0, nullptr, CREATE_ALWAYS,
                              FILE_ATTRIBUTE_TEMPORARY | FILE_FLAG_DELETE_ON_CLOSE, nullptr);
  if (handle == INVALID_HANDLE_VALUE) return false;
  CloseHandle(handle);
  return true;
}

inline bool FallbackFolder(wchar_t* out, size_t cap) {
  wchar_t base[kPathSize];
  const DWORD n = GetEnvironmentVariableW(L"LOCALAPPDATA", base, static_cast<DWORD>(kPathSize));
  if (n == 0 || n >= kPathSize) return false;
  if (swprintf_s(out, cap, L"%ls\\RenoDX", base) < 0) return false;
  CreateDirectoryW(out, nullptr);
  if (swprintf_s(out, cap, L"%ls\\RenoDX\\CrimsonDesert", base) < 0) return false;
  CreateDirectoryW(out, nullptr);
  if (swprintf_s(out, cap, L"%ls\\RenoDX\\CrimsonDesert\\debug", base) < 0) return false;
  return TryFolder(out);
}

// Caller holds state_mutex.
inline void ResolveFolderLocked(bool skip_primary) {
  wchar_t candidate[kPathSize];
  if (!skip_primary) {
    wchar_t exe[kPathSize];
    const DWORD n = GetModuleFileNameW(nullptr, exe, static_cast<DWORD>(kPathSize));
    if (n > 0 && n < kPathSize) {
      wchar_t* slash = std::wcsrchr(exe, L'\\');
      if (slash != nullptr) {
        *slash = L'\0';
        if (swprintf_s(candidate, L"%ls\\renodx-debug", exe) > 0 && TryFolder(candidate)) {
          wcscpy_s(folder, candidate);
          folder_is_fallback = false;
          return;
        }
      }
    }
  }
  if (FallbackFolder(candidate, kPathSize)) {
    wcscpy_s(folder, candidate);
    folder_is_fallback = true;
    return;
  }
  folder[0] = L'\0';
}

inline bool EndsWithInsensitive(const wchar_t* text, const wchar_t* suffix) {
  const size_t a = std::wcslen(text);
  const size_t b = std::wcslen(suffix);
  return a >= b && _wcsicmp(text + a - b, suffix) == 0;
}

inline bool StartsWithInsensitive(const wchar_t* text, const wchar_t* prefix) {
  return _wcsnicmp(text, prefix, std::wcslen(prefix)) == 0;
}

// ASCII-only variants without the CRT locale, safe from the loader notification.
inline wchar_t AsciiLower(wchar_t c) {
  return (c >= L'A' && c <= L'Z') ? static_cast<wchar_t>(c - L'A' + L'a') : c;
}

inline bool EqualsAsciiInsensitive(const wchar_t* a, const wchar_t* b, size_t count) {
  for (size_t i = 0; i < count; ++i) {
    if (AsciiLower(a[i]) != AsciiLower(b[i])) return false;
  }
  return true;
}

inline bool StartsWithAsciiInsensitive(const wchar_t* text, const wchar_t* prefix) {
  size_t n = 0;
  while (prefix[n] != L'\0') {
    if (text[n] == L'\0') return false;
    ++n;
  }
  return EqualsAsciiInsensitive(text, prefix, n);
}

inline bool EndsWithAsciiInsensitive(const wchar_t* text, const wchar_t* suffix) {
  const size_t a = std::wcslen(text);
  const size_t b = std::wcslen(suffix);
  return a >= b && EqualsAsciiInsensitive(text + a - b, suffix, b);
}

// Keeps the newest kKeepLogs session logs (or ReShade.log copies, prefix L"reshade-"), counting the
// one about to be opened, and removes 0-byte leftovers. Crash and GPU reports have their own names
// and caps and are not touched here.
inline void PruneLogs(const wchar_t* dir, const wchar_t* keep_name, const wchar_t* prefix = L"renodx-") {
  struct Entry {
    FILETIME time;
    std::wstring name;
  };
  std::vector<Entry> entries;
  wchar_t pattern[kPathSize];
  if (swprintf_s(pattern, L"%ls\\%ls*.log", dir, prefix) < 0) return;
  WIN32_FIND_DATAW data = {};
  HANDLE find = FindFirstFileExW(pattern, FindExInfoBasic, &data, FindExSearchNameMatch, nullptr, 0);
  if (find == INVALID_HANDLE_VALUE) return;
  do {
    if ((data.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) != 0) continue;
    if (!StartsWithInsensitive(data.cFileName, prefix)) continue;
    if (!EndsWithInsensitive(data.cFileName, L".log")) continue;
    if (StartsWithInsensitive(data.cFileName, L"renodx-crash-") || StartsWithInsensitive(data.cFileName, L"renodx-gpu-")) continue;
    if (_wcsicmp(data.cFileName, keep_name) == 0) continue;
    if (data.nFileSizeHigh == 0 && data.nFileSizeLow == 0) {
      wchar_t victim[kPathSize];
      if (swprintf_s(victim, L"%ls\\%ls", dir, data.cFileName) > 0) DeleteFileW(victim);
      continue;
    }
    entries.push_back({data.ftLastWriteTime, data.cFileName});
  } while (FindNextFileW(find, &data) != FALSE);
  FindClose(find);

  std::sort(entries.begin(), entries.end(), [](const Entry& a, const Entry& b) {
    return CompareFileTime(&a.time, &b.time) > 0;
  });
  for (size_t i = kKeepLogs - 1; i < entries.size(); ++i) {
    wchar_t victim[kPathSize];
    if (swprintf_s(victim, L"%ls\\%ls", dir, entries[i].name.c_str()) > 0) DeleteFileW(victim);
  }
}

inline HANDLE OpenLog(const wchar_t* dir, const wchar_t* name) {
  wchar_t full[kPathSize];
  if (swprintf_s(full, L"%ls\\%ls", dir, name) < 0) return INVALID_HANDLE_VALUE;
  return CreateFileW(full, FILE_APPEND_DATA, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE,
                     nullptr, OPEN_ALWAYS, FILE_ATTRIBUTE_NORMAL, nullptr);
}

// Up to the last cap bytes of a file. Read only.
inline DWORD ReadTail(const wchar_t* file_path, char* out, DWORD cap) {
  HANDLE handle = CreateFileW(file_path, GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE,
                              nullptr, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nullptr);
  if (handle == INVALID_HANDLE_VALUE) return 0;
  DWORD total = 0;
  LARGE_INTEGER size = {};
  if (GetFileSizeEx(handle, &size) != FALSE) {
    LARGE_INTEGER offset = {};
    offset.QuadPart = size.QuadPart > static_cast<LONGLONG>(cap) ? size.QuadPart - cap : 0;
    if (SetFilePointerEx(handle, offset, nullptr, FILE_BEGIN) != FALSE) {
      DWORD read = 0;
      while (total < cap && ReadFile(handle, out + total, cap - total, &read, nullptr) != FALSE && read > 0) {
        total += read;
      }
    }
  }
  CloseHandle(handle);
  return total;
}

// %LOCALAPPDATA%\Pearl Abyss: the game's crash dumps (DumpCache) and its own logs (log).
inline bool PearlAbyssFolder(wchar_t* out, size_t cap) {
  if (pearl_abyss_folder_override[0] != L'\0') return wcscpy_s(out, cap, pearl_abyss_folder_override) == 0;
  wchar_t base[kPathSize];
  const DWORD n = GetEnvironmentVariableW(L"LOCALAPPDATA", base, static_cast<DWORD>(kPathSize));
  if (n == 0 || n >= kPathSize) return false;
  return swprintf_s(out, cap, L"%ls\\Pearl Abyss", base) > 0;
}

// The game's own log for one process, Launcher_YYYY_MM_DD_HH_MM_SS_<pid>.log (newest when a pid was
// reused), and whether it ends with the line of a normal quit. Read only.
inline GameExit CheckGameLog(const wchar_t* pearl_abyss, DWORD pid, char* tail, DWORD tail_cap) {
  if (pid == 0) return GameExit::kNoGameLog;
  wchar_t pattern[kPathSize];
  if (swprintf_s(pattern, L"%ls\\log\\Launcher_*_%lu.log", pearl_abyss, pid) < 0) return GameExit::kNoGameLog;
  wchar_t suffix[32];
  if (swprintf_s(suffix, L"_%lu.log", pid) < 0) return GameExit::kNoGameLog;
  WIN32_FIND_DATAW data = {};
  HANDLE find = FindFirstFileExW(pattern, FindExInfoBasic, &data, FindExSearchNameMatch, nullptr, 0);
  if (find == INVALID_HANDLE_VALUE) return GameExit::kNoGameLog;
  bool found = false;
  FILETIME newest = {};
  wchar_t name[MAX_PATH] = {};
  do {
    if ((data.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) != 0) continue;
    // The pattern can also match a short 8.3 name; the long name must end with "_<pid>.log".
    if (!StartsWithInsensitive(data.cFileName, L"Launcher_") || !EndsWithInsensitive(data.cFileName, suffix)) continue;
    if (found && CompareFileTime(&data.ftCreationTime, &newest) <= 0) continue;
    found = true;
    newest = data.ftCreationTime;
    wcscpy_s(name, data.cFileName);
  } while (FindNextFileW(find, &data) != FALSE);
  FindClose(find);
  if (!found) return GameExit::kNoGameLog;
  WideToUtf8(name, previous_game_log_name, sizeof(previous_game_log_name));
  wchar_t game_log[kPathSize];
  if (swprintf_s(game_log, L"%ls\\log\\%ls", pearl_abyss, name) < 0) return GameExit::kNoGameLog;
  const DWORD size = ReadTail(game_log, tail, tail_cap);
  return HasGameTerminateLine(tail, size) ? GameExit::kNormal : GameExit::kAbnormal;
}

// Previous session check, before the new log exists: the newest earlier session log, whether its
// tail has the "shutdown presents=" line a clean exit writes (and, without it, how the game's own log
// of that process ends), the newest game crash dump and the game's crash marker written after that
// log was created. Everything here only reads; the game's files are never copied, moved or deleted.
// Caller holds state_mutex.
inline void CheckPreviousSessionLocked(const wchar_t* dir, const wchar_t* skip_name) {
  previous_unclean.store(false, std::memory_order_relaxed);
  previous_log_name[0] = '\0';
  previous_dump_path[0] = '\0';
  previous_game_log_name[0] = '\0';
  previous_game_exit = GameExit::kNotChecked;
  previous_crash_marker[0] = '\0';

  wchar_t pattern[kPathSize];
  if (swprintf_s(pattern, L"%ls\\renodx-*.log", dir) < 0) return;
  WIN32_FIND_DATAW data = {};
  HANDLE find = FindFirstFileExW(pattern, FindExInfoBasic, &data, FindExSearchNameMatch, nullptr, 0);
  if (find == INVALID_HANDLE_VALUE) return;
  bool found = false;
  FILETIME newest_write = {};
  FILETIME newest_creation = {};
  wchar_t newest_name[MAX_PATH] = {};
  do {
    if ((data.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) != 0) continue;
    if (!EndsWithInsensitive(data.cFileName, L".log")) continue;
    if (_wcsicmp(data.cFileName, skip_name) == 0) continue;
    if (data.nFileSizeHigh == 0 && data.nFileSizeLow == 0) continue;
    if (found && CompareFileTime(&data.ftLastWriteTime, &newest_write) <= 0) continue;
    found = true;
    newest_write = data.ftLastWriteTime;
    newest_creation = data.ftCreationTime;
    wcscpy_s(newest_name, data.cFileName);
  } while (FindNextFileW(find, &data) != FALSE);
  FindClose(find);
  if (!found) return;

  wchar_t log_path[kPathSize];
  if (swprintf_s(log_path, L"%ls\\%ls", dir, newest_name) < 0) return;
  static char tail[kPreviousTailBytes];
  const DWORD tail_size = ReadTail(log_path, tail, kPreviousTailBytes);
  WideToUtf8(newest_name, previous_log_name, sizeof(previous_log_name));
  const bool has_shutdown = HasShutdownLine(tail, tail_size);

  wchar_t pearl_abyss[kPathSize];
  const bool have_pearl_abyss = PearlAbyssFolder(pearl_abyss, kPathSize);
  if (!has_shutdown) {
    // The game usually ends a normal quit without DLL_PROCESS_DETACH, so the add-on's shutdown line is
    // missing then; the game's own log of that process tells a normal quit from a crash or a kill.
    previous_game_exit = have_pearl_abyss
                             ? CheckGameLog(pearl_abyss, PidFromLogName(newest_name), tail, kPreviousTailBytes)
                             : GameExit::kNoGameLog;
  }
  previous_unclean.store(!has_shutdown && previous_game_exit != GameExit::kNormal, std::memory_order_relaxed);
  if (!have_pearl_abyss) return;

  // Sentry's crash marker: an RFC 3339 UTC time, rewritten at every crash and kept by the game.
  wchar_t marker_path[kPathSize];
  WIN32_FILE_ATTRIBUTE_DATA marker = {};
  if (swprintf_s(marker_path, L"%ls\\DumpCache\\last_crash", pearl_abyss) > 0
      && GetFileAttributesExW(marker_path, GetFileExInfoStandard, &marker) != FALSE
      && CompareFileTime(&marker.ftLastWriteTime, &newest_creation) > 0) {
    char text[64];
    const DWORD size = ReadTail(marker_path, text, sizeof(text));
    SanitizeMarker(text, size, previous_crash_marker, sizeof(previous_crash_marker));
    if (previous_crash_marker[0] == '\0') strncpy_s(previous_crash_marker, "unreadable", _TRUNCATE);
  }

  wchar_t dumps[kPathSize];
  if (swprintf_s(dumps, L"%ls\\DumpCache\\reports", pearl_abyss) < 0) return;
  if (swprintf_s(pattern, L"%ls\\*.dmp", dumps) < 0) return;
  find = FindFirstFileExW(pattern, FindExInfoBasic, &data, FindExSearchNameMatch, nullptr, 0);
  if (find == INVALID_HANDLE_VALUE) return;
  bool dump_found = false;
  FILETIME dump_time = {};
  wchar_t dump_name[MAX_PATH] = {};
  do {
    if ((data.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) != 0) continue;
    if (CompareFileTime(&data.ftLastWriteTime, &newest_creation) <= 0) continue;
    if (dump_found && CompareFileTime(&data.ftLastWriteTime, &dump_time) <= 0) continue;
    dump_found = true;
    dump_time = data.ftLastWriteTime;
    wcscpy_s(dump_name, data.cFileName);
  } while (FindNextFileW(find, &data) != FALSE);
  FindClose(find);
  if (!dump_found) return;
  wchar_t dump_path[kPathSize];
  if (swprintf_s(dump_path, L"%ls\\%ls", dumps, dump_name) < 0) return;
  WideToUtf8(dump_path, previous_dump_path, sizeof(previous_dump_path));
}

// Caller holds state_mutex.
inline void WritePreviousSessionLocked() {
  if (previous_unclean.load(std::memory_order_relaxed)) {
    WriteKindF(LineKind::kNormal, "previous session ended without a clean shutdown: %s", previous_log_name);
  }
  switch (previous_game_exit) {
    case GameExit::kNormal:
      WriteKindF(LineKind::kNormal, "previous session: no add-on shutdown line, game log shows a normal quit: %s",
                 previous_game_log_name);
      break;
    case GameExit::kAbnormal:
      WriteKindF(LineKind::kNormal, "previous session: game log ends without a normal quit: %s", previous_game_log_name);
      break;
    case GameExit::kNoGameLog:
      WriteKindF(LineKind::kNormal, "previous session: no game log found for that process");
      break;
    case GameExit::kNotChecked:
      break;
  }
  if (previous_dump_path[0] != '\0') {
    WriteKindF(LineKind::kNormal, "game crash dump: %s", previous_dump_path);
  }
  if (previous_crash_marker[0] != '\0') {
    if (previous_dump_path[0] != '\0') {
      WriteKindF(LineKind::kNormal, "game crash marker: %s UTC", previous_crash_marker);
    } else {
      WriteKindF(LineKind::kNormal, "game crash marker: %s UTC (dump removed by the game at launch)", previous_crash_marker);
    }
  }
}

// ---------------------------------------------------------------------------------------------
// Process facts

inline bool PeFacts(HMODULE module, uint32_t* timestamp, uint32_t* image_size) {
  if (module == nullptr) return false;
  const auto* base = reinterpret_cast<const uint8_t*>(module);
  const auto* dos = reinterpret_cast<const IMAGE_DOS_HEADER*>(base);
  if (dos->e_magic != IMAGE_DOS_SIGNATURE) return false;
  const auto* nt = reinterpret_cast<const IMAGE_NT_HEADERS*>(base + dos->e_lfanew);
  if (nt->Signature != IMAGE_NT_SIGNATURE) return false;
  if (timestamp != nullptr) *timestamp = nt->FileHeader.TimeDateStamp;
  if (image_size != nullptr) *image_size = nt->OptionalHeader.SizeOfImage;
  return true;
}

// File version from the loaded module's own version resource, so version.lib is not needed.
inline bool ModuleVersion(HMODULE module, char* out, size_t cap) {
  if (cap == 0) return false;
  out[0] = '\0';
  if (module == nullptr) return false;
  HRSRC resource = FindResourceW(module, MAKEINTRESOURCEW(1), MAKEINTRESOURCEW(16));  // RT_VERSION
  if (resource == nullptr) return false;
  const DWORD size = SizeofResource(module, resource);
  HGLOBAL global = LoadResource(module, resource);
  if (global == nullptr) return false;
  const auto* bytes = static_cast<const uint8_t*>(LockResource(global));
  if (bytes == nullptr) return false;
  for (DWORD offset = 0; offset + sizeof(VS_FIXEDFILEINFO) <= size; offset += 4) {
    uint32_t signature = 0;
    std::memcpy(&signature, bytes + offset, sizeof(signature));
    if (signature != 0xFEEF04BDu) continue;
    VS_FIXEDFILEINFO info = {};
    std::memcpy(&info, bytes + offset, sizeof(info));
    std::snprintf(out, cap, "%u.%u.%u.%u",
                  HIWORD(info.dwFileVersionMS), LOWORD(info.dwFileVersionMS),
                  HIWORD(info.dwFileVersionLS), LOWORD(info.dwFileVersionLS));
    return true;
  }
  return false;
}

inline bool ReadSmallFile(const wchar_t* file_path, std::string* out) {
  HANDLE handle = CreateFileW(file_path, GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE,
                              nullptr, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nullptr);
  if (handle == INVALID_HANDLE_VALUE) return false;
  char buffer[4096];
  DWORD read = 0;
  while (out->size() < 256u * 1024u && ReadFile(handle, buffer, sizeof(buffer), &read, nullptr) != FALSE && read > 0) {
    out->append(buffer, read);
  }
  CloseHandle(handle);
  return true;
}

// "buildid" from steamapps\appmanifest_3321460.acf; bin64 sits under steamapps\common\<game>\.
inline void FindSteamBuild(const wchar_t* exe_path) {
  wchar_t dir[kPathSize];
  if (wcscpy_s(dir, exe_path) != 0) return;
  for (int level = 0; level < 6; ++level) {
    wchar_t* slash = std::wcsrchr(dir, L'\\');
    if (slash == nullptr) return;
    *slash = L'\0';
    const wchar_t* leaf = std::wcsrchr(dir, L'\\');
    leaf = (leaf != nullptr) ? leaf + 1 : dir;
    if (_wcsicmp(leaf, L"steamapps") != 0) continue;

    wchar_t manifest[kPathSize];
    if (swprintf_s(manifest, L"%ls\\appmanifest_3321460.acf", dir) < 0) return;
    std::string text;
    if (!ReadSmallFile(manifest, &text)) return;
    WideToUtf8(manifest, facts.steam_manifest, sizeof(facts.steam_manifest));
    const size_t key = text.find("\"buildid\"");
    if (key == std::string::npos) return;
    const size_t open = text.find('"', key + 9);
    if (open == std::string::npos) return;
    const size_t close = text.find('"', open + 1);
    if (close == std::string::npos || close - open - 1 >= sizeof(facts.steam_build)) return;
    std::memcpy(facts.steam_build, text.data() + open + 1, close - open - 1);
    facts.steam_build[close - open - 1] = '\0';
    return;
  }
}

inline void FindOsFacts() {
  HMODULE ntdll = GetModuleHandleW(L"ntdll.dll");
  if (ntdll == nullptr) return;
  using RtlGetVersionFn = LONG(WINAPI*)(PRTL_OSVERSIONINFOW);
  auto* rtl_get_version = reinterpret_cast<RtlGetVersionFn>(reinterpret_cast<void*>(GetProcAddress(ntdll, "RtlGetVersion")));
  if (rtl_get_version != nullptr) {
    RTL_OSVERSIONINFOW version = {};
    version.dwOSVersionInfoSize = sizeof(version);
    if (rtl_get_version(&version) == 0) {
      DWORD ubr = 0;
      // Update build revision through a late-bound RegGetValueW, so no import is added.
      HMODULE advapi = GetModuleHandleW(L"advapi32.dll");
      using RegGetValueFn = LSTATUS(WINAPI*)(HKEY, LPCWSTR, LPCWSTR, DWORD, LPDWORD, PVOID, LPDWORD);
      auto* reg_get_value = advapi != nullptr
                                ? reinterpret_cast<RegGetValueFn>(reinterpret_cast<void*>(GetProcAddress(advapi, "RegGetValueW")))
                                : nullptr;
      if (reg_get_value != nullptr) {
        DWORD size = sizeof(ubr);
        if (reg_get_value(HKEY_LOCAL_MACHINE, L"SOFTWARE\\Microsoft\\Windows NT\\CurrentVersion", L"UBR",
                          RRF_RT_REG_DWORD, nullptr, &ubr, &size)
            != ERROR_SUCCESS) {
          ubr = 0;
        }
      }
      std::snprintf(facts.os, sizeof(facts.os), "Windows %lu.%lu.%lu.%lu",
                    version.dwMajorVersion, version.dwMinorVersion, version.dwBuildNumber, ubr);
    }
  }
  using WineGetVersionFn = const char*(CDECL*)();
  auto* wine_get_version = reinterpret_cast<WineGetVersionFn>(reinterpret_cast<void*>(GetProcAddress(ntdll, "wine_get_version")));
  if (wine_get_version != nullptr) {
    const char* version = wine_get_version();
    std::snprintf(facts.wine, sizeof(facts.wine), "yes %s", version != nullptr ? version : "");
  }
}

template <typename F>
inline void ForEachModule(F&& f) {
  HANDLE snapshot = INVALID_HANDLE_VALUE;
  for (int attempt = 0; attempt < 4; ++attempt) {
    snapshot = CreateToolhelp32Snapshot(TH32CS_SNAPMODULE, 0);
    if (snapshot != INVALID_HANDLE_VALUE || GetLastError() != ERROR_BAD_LENGTH) break;
  }
  if (snapshot == INVALID_HANDLE_VALUE) return;
  MODULEENTRY32W entry = {};
  entry.dwSize = sizeof(entry);
  for (BOOL ok = Module32FirstW(snapshot, &entry); ok != FALSE; ok = Module32NextW(snapshot, &entry)) {
    f(entry);
  }
  CloseHandle(snapshot);
}

// Also called from the loader notification, so it uses no CRT locale functions.
inline bool IsInterestingModule(const wchar_t* name) {
  if (EndsWithAsciiInsensitive(name, L".addon64") || EndsWithAsciiInsensitive(name, L".addon")) return true;
  static constexpr const wchar_t* kPrefixes[] = {
      L"nvngx_",
      L"sl.",
      L"amd_fidelityfx",
      L"ffx",
      L"libxess",
      L"amdxc",  // amdxc64.dll (D3D12 driver) and amdxcffx64.dll (the driver's FSR 4 part)
      L"nvapi64",
  };
  for (const wchar_t* prefix : kPrefixes) {
    if (StartsWithAsciiInsensitive(name, prefix)) return true;
  }
  return false;
}

inline void FindReShade() {
  ForEachModule([](const MODULEENTRY32W& entry) {
    if (facts.reshade_path[0] != '\0') return;
    if (GetProcAddress(entry.hModule, "ReShadeRegisterAddon") == nullptr) return;
    WideToUtf8(entry.szExePath, facts.reshade_path, sizeof(facts.reshade_path));
    wcscpy_s(facts.reshade_module, entry.szExePath);
    // ReShade exports the version as a data symbol: const char *ReShadeVersion.
    const auto* version = reinterpret_cast<const char* const*>(reinterpret_cast<void*>(GetProcAddress(entry.hModule, "ReShadeVersion")));
    if (version != nullptr && *version != nullptr) {
      strncpy_s(facts.reshade_version, *version, _TRUNCATE);
    }
  });
}

// Caller holds state_mutex.
inline void GatherStaticFactsLocked() {
  if (facts.gathered) return;
  facts.gathered = true;

  HMODULE addon = nullptr;
  if (GetModuleHandleExW(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS | GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT,
                         reinterpret_cast<LPCWSTR>(&GatherStaticFactsLocked), &addon)
      != FALSE) {
    wchar_t addon_path[kPathSize];
    const DWORD n = GetModuleFileNameW(addon, addon_path, static_cast<DWORD>(kPathSize));
    if (n > 0 && n < kPathSize) WideToUtf8(addon_path, facts.addon_path, sizeof(facts.addon_path));
    PeFacts(addon, &facts.addon_timestamp, nullptr);
  }

  HMODULE exe = GetModuleHandleW(nullptr);
  wchar_t exe_path[kPathSize];
  const DWORD n = GetModuleFileNameW(nullptr, exe_path, static_cast<DWORD>(kPathSize));
  if (n > 0 && n < kPathSize) {
    WideToUtf8(exe_path, facts.exe_path, sizeof(facts.exe_path));
    FindSteamBuild(exe_path);
  }
  if (!ModuleVersion(exe, facts.exe_version, sizeof(facts.exe_version))) {
    strncpy_s(facts.exe_version, "unknown", _TRUNCATE);
  }
  PeFacts(exe, &facts.exe_timestamp, &facts.exe_image_size);
  FindOsFacts();
  FindReShade();
}

// One "module" line for a module not listed yet. The module is pinned while its version resource is
// read, so an unload on another thread cannot pull it away (neither call waits for the loader lock).
// Caller holds state_mutex.
inline void LogModuleLocked(const void* base, uint32_t size, const wchar_t* module_path) {
  const auto key = reinterpret_cast<uintptr_t>(base) ^ static_cast<uintptr_t>(size);
  for (size_t i = 0; i < logged_module_count; ++i) {
    if (logged_modules[i] == key) return;
  }
  if (logged_module_count < kMaxTrackedModules) logged_modules[logged_module_count++] = key;
  char path_utf8[kPathSize];
  WideToUtf8(module_path, path_utf8, sizeof(path_utf8));
  char version[32] = "unknown";
  uint32_t timestamp = 0;
  HMODULE pinned = nullptr;
  if (GetModuleHandleExW(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS, static_cast<LPCWSTR>(base), &pinned) != FALSE) {
    if (reinterpret_cast<const void*>(pinned) == base) {
      if (!ModuleVersion(pinned, version, sizeof(version))) strncpy_s(version, "unknown", _TRUNCATE);
      PeFacts(pinned, &timestamp, nullptr);
    }
    FreeLibrary(pinned);
  } else {
    strncpy_s(version, "unknown (already unloaded)", _TRUNCATE);
  }
  WriteKindF(LineKind::kNormal, "module %s version %s ts=0x%08X", path_utf8, version, timestamp);
}

// One line per upscaler, frame generation or add-on module not listed yet, from a module snapshot.
// Runs at Start, device init and swapchain init. Loads after that come from the loader notification.
// Caller holds state_mutex.
inline void LogNewModulesLocked() {
  if (!enabled.load(std::memory_order_relaxed)) return;
  ForEachModule([](const MODULEENTRY32W& entry) {
    if (!IsInterestingModule(entry.szModule)) return;
    LogModuleLocked(entry.modBaseAddr, entry.modBaseSize, entry.szExePath);
  });
}

// Layout of ntdll's LDR_DLL_LOADED_NOTIFICATION_DATA (winternl.h is not needed for four fields).
struct DllNotificationString {
  USHORT length;
  USHORT maximum_length;
  PWSTR buffer;
};
struct DllLoadedNotification {
  ULONG flags;
  const DllNotificationString* full_name;
  const DllNotificationString* base_name;
  PVOID base;
  ULONG size;
};
inline constexpr ULONG kDllNotificationLoaded = 1;
using DllNotificationFn = VOID(CALLBACK*)(ULONG, const DllLoadedNotification*, PVOID);
using LdrRegisterDllNotificationFn = LONG(NTAPI*)(ULONG, DllNotificationFn, PVOID, PVOID*);
using LdrUnregisterDllNotificationFn = LONG(NTAPI*)(PVOID);

inline void CopyNotificationString(const DllNotificationString* src, wchar_t* dst, size_t cap) {
  dst[0] = L'\0';
  if (src == nullptr || src->buffer == nullptr) return;
  const size_t count = (std::min)(static_cast<size_t>(src->length / sizeof(wchar_t)), cap - 1);
  for (size_t i = 0; i < count; ++i) dst[i] = src->buffer[i];
  dst[count] = L'\0';
}

// Runs inside the loader with its lock held: no locks, no heap, no file or module calls. While logging
// is on, an interesting module goes into a free queue slot for the present thread; a full queue only
// counts the drop.
inline VOID CALLBACK OnDllNotification(ULONG reason, const DllLoadedNotification* data, PVOID /*context*/) {
  if (reason != kDllNotificationLoaded || data == nullptr) return;
  if (!enabled.load(std::memory_order_relaxed)) return;
  wchar_t base_name[MAX_PATH];
  CopyNotificationString(data->base_name, base_name, MAX_PATH);
  if (!IsInterestingModule(base_name)) return;
  ModuleNote& note = module_queue[module_queue_next.fetch_add(1, std::memory_order_relaxed) % kModuleQueueSlots];
  uint32_t expected = 0;
  if (!note.state.compare_exchange_strong(expected, 1, std::memory_order_acquire, std::memory_order_relaxed)) {
    module_queue_dropped.fetch_add(1, std::memory_order_relaxed);
    return;
  }
  note.base = data->base;
  note.size = data->size;
  CopyNotificationString(data->full_name, note.path, kPathSize);
  note.state.store(2, std::memory_order_release);
  module_queue_pending.fetch_add(1, std::memory_order_release);
}

// Once per process, at the first Start (outside the loader lock). Without the notification (an old
// Wine, say) the alive line falls back to a module snapshot every few minutes. Caller holds state_mutex.
inline void RegisterModuleNotificationsLocked() {
  if (module_notifications_tried) return;
  module_notifications_tried = true;
  HMODULE ntdll = GetModuleHandleW(L"ntdll.dll");
  if (ntdll == nullptr) return;
  auto* register_fn = reinterpret_cast<LdrRegisterDllNotificationFn>(
      reinterpret_cast<void*>(GetProcAddress(ntdll, "LdrRegisterDllNotification")));
  if (register_fn == nullptr) return;
  void* cookie = nullptr;
  if (register_fn(0, &OnDllNotification, nullptr, &cookie) != 0 || cookie == nullptr) return;
  module_cookie.store(cookie, std::memory_order_release);
  module_notifications.store(true, std::memory_order_release);
}

// At DLL_PROCESS_DETACH, so the loader never calls into an unloaded add-on.
inline void UnregisterModuleNotifications() {
  void* cookie = module_cookie.exchange(nullptr, std::memory_order_acq_rel);
  if (cookie == nullptr) return;
  module_notifications.store(false, std::memory_order_release);
  HMODULE ntdll = GetModuleHandleW(L"ntdll.dll");
  if (ntdll == nullptr) return;
  auto* unregister_fn = reinterpret_cast<LdrUnregisterDllNotificationFn>(
      reinterpret_cast<void*>(GetProcAddress(ntdll, "LdrUnregisterDllNotification")));
  if (unregister_fn != nullptr) unregister_fn(cookie);
}

// Present thread: writes the queued late loads. One atomic load when the queue is empty; the mutex is
// taken only when there is something to write.
inline void DrainModuleNotes() {
  if (module_queue_pending.load(std::memory_order_acquire) == 0
      && module_queue_dropped.load(std::memory_order_relaxed) == 0) {
    return;
  }
  const std::lock_guard lock(state_mutex);
  for (ModuleNote& note : module_queue) {
    if (note.state.load(std::memory_order_acquire) != 2) continue;
    const void* base = note.base;
    const uint32_t size = note.size;
    wchar_t module_path[kPathSize];
    wcscpy_s(module_path, note.path);
    note.state.store(0, std::memory_order_release);
    module_queue_pending.fetch_sub(1, std::memory_order_relaxed);
    LogModuleLocked(base, size, module_path);
  }
  const uint32_t dropped = module_queue_dropped.exchange(0, std::memory_order_relaxed);
  if (dropped != 0) WriteKindF(LineKind::kNormal, "module list: %u late loads not listed (queue full)", dropped);
}

// Caller holds state_mutex.
inline void WriteHeaderLocked() {
  WriteKindF(LineKind::kNormal, "RenoDX Crimson Desert debug log, build %s %s, flavor %s", __DATE__, __TIME__, flavor);
  WriteKindF(LineKind::kNormal, "line times: local clock, +seconds since the game started, f=presents");
  WriteKindF(LineKind::kNormal, "addon %s ts=0x%08X", facts.addon_path, facts.addon_timestamp);
  WriteKindF(LineKind::kNormal, "game %s version %s ts=0x%08X size=0x%08X",
             facts.exe_path, facts.exe_version, facts.exe_timestamp, facts.exe_image_size);
  if (facts.steam_manifest[0] != '\0') {
    WriteKindF(LineKind::kNormal, "steam build %s (%s)", facts.steam_build, facts.steam_manifest);
  } else {
    WriteKindF(LineKind::kNormal, "steam build unknown (no appmanifest found above the game folder)");
  }
  WriteKindF(LineKind::kNormal, "os %s wine %s", facts.os, facts.wine);
  if (facts.reshade_path[0] != '\0') {
    WriteKindF(LineKind::kNormal, "reshade %s %s", facts.reshade_version, facts.reshade_path);
  } else {
    WriteKindF(LineKind::kNormal, "reshade module not found");
  }
  LogNewModulesLocked();
}

// Caller holds state_mutex.
inline void WriteGpuLinesLocked() {
  if (!gpu_known) return;
  WriteKindF(LineKind::kNormal, "adapter %s", gpu_summary);
  if (gpu_caps[0] != '\0') WriteKindF(LineKind::kNormal, "adapter caps %s", gpu_caps);
}

#ifndef RENODX_CRIMSONDESERT_DEBUG_STANDALONE
// Runs the adapter queries for the device init_device stored, once. Defined with LogDevice below.
// Caller holds state_mutex. Returns true when it filled in new GPU facts.
inline bool CompleteGpuFactsLocked();
#endif

inline void ResetBaselines() {
  settings_need_dump.store(true, std::memory_order_relaxed);
  tick_need_reset.store(true, std::memory_order_relaxed);
  flag_words[0].need_dump.store(true, std::memory_order_relaxed);
  flag_words[1].need_dump.store(true, std::memory_order_relaxed);
  flag_words[2].need_dump.store(true, std::memory_order_relaxed);
}

inline void LogFlagWord(int word, uint32_t value, const char* label, const FlagName* names, size_t count) {
  FlagWordState& state = flag_words[word];
  state.last_value.store(value, std::memory_order_relaxed);
  char text[kMaxLineSize];
  if (state.need_dump.exchange(false, std::memory_order_relaxed)) {
    FormatFlagsFull(text, sizeof(text), label, value, names, count);
    WriteKindF(LineKind::kNormal, "%s", text);
    state.logged = value;
    state.lines_this_second = 0;
    state.suppressed = 0;
    return;
  }
  if (value == state.logged) return;
  if (state.lines_this_second >= kMaxFlagLinesPerSecond) {
    // Flags flipping every present would flood the log; the net change is written next second.
    ++state.suppressed;
    return;
  }
  ++state.lines_this_second;
  FormatFlagsChange(text, sizeof(text), label, state.logged, value, names, count);
  WriteKindF(LineKind::kNormal, "%s", text);
  state.logged = value;
}

// ---------------------------------------------------------------------------------------------
// Add-ons and settings copy

inline constexpr const wchar_t* kSetupFolderName = L"addons + settings";
inline bool setup_copied = false;  // state_mutex
// Total size copied per session. Files past it get a "not copied" line, so a large add-on folder
// cannot fill a disk.
inline constexpr uint64_t kSetupCopyCap = 128ull * 1024ull * 1024ull;

struct SetupCopy {
  wchar_t dest[kPathSize] = {};
  wchar_t own_addon[kPathSize] = {};
  std::vector<std::wstring> sources;
  uint64_t bytes = 0;
  uint32_t copied = 0;
};

inline bool IsFolder(const wchar_t* candidate) {
  const DWORD attributes = GetFileAttributesW(candidate);
  return attributes != INVALID_FILE_ATTRIBUTES && (attributes & FILE_ATTRIBUTE_DIRECTORY) != 0;
}

inline bool IsFile(const wchar_t* candidate) {
  const DWORD attributes = GetFileAttributesW(candidate);
  return attributes != INVALID_FILE_ATTRIBUTES && (attributes & FILE_ATTRIBUTE_DIRECTORY) == 0;
}

inline const wchar_t* FileNamePart(const wchar_t* candidate) {
  const wchar_t* name = candidate;
  for (const wchar_t* c = candidate; *c != L'\0'; ++c) {
    if (*c == L'\\' || *c == L'/') name = c + 1;
  }
  return name;
}

inline bool ParentFolder(const wchar_t* file_path, wchar_t* out, size_t cap) {
  if (wcscpy_s(out, cap, file_path) != 0) return false;
  const size_t name_at = static_cast<size_t>(FileNamePart(out) - out);
  if (name_at == 0) return false;
  out[name_at - 1] = L'\0';
  return true;
}

// A path from ReShade.ini or the environment, as ReShade reads it: %VARS% expanded, a relative path
// taken from base, then made absolute.
inline bool ResolveSettingPath(const wchar_t* value, const wchar_t* base, wchar_t* out, size_t cap) {
  if (value[0] == L'\0') return false;
  wchar_t expanded[kPathSize];
  const DWORD n = ExpandEnvironmentStringsW(value, expanded, static_cast<DWORD>(kPathSize));
  if (n == 0 || n > kPathSize) return false;
  const bool absolute = expanded[0] == L'\\' || expanded[0] == L'/' || (expanded[0] != L'\0' && expanded[1] == L':');
  wchar_t joined[kPathSize];
  if (absolute) {
    if (wcscpy_s(joined, expanded) != 0) return false;
  } else if (swprintf_s(joined, L"%ls\\%ls", base, expanded) < 0) {
    return false;
  }
  const DWORD full = GetFullPathNameW(joined, static_cast<DWORD>(cap), out, nullptr);
  return full > 0 && full < cap;
}

inline void CopySetupFile(SetupCopy& copy, const wchar_t* source) {
  wchar_t full[kPathSize];
  const DWORD n = GetFullPathNameW(source, static_cast<DWORD>(kPathSize), full, nullptr);
  if (n == 0 || n >= kPathSize) return;
  if (copy.own_addon[0] != L'\0' && _wcsicmp(full, copy.own_addon) == 0) return;
  for (const std::wstring& seen : copy.sources) {
    if (_wcsicmp(seen.c_str(), full) == 0) return;
  }
  copy.sources.emplace_back(full);

  char full_utf8[kPathSize * 3];
  WideToUtf8(full, full_utf8, sizeof(full_utf8));
  WIN32_FILE_ATTRIBUTE_DATA data = {};
  if (GetFileAttributesExW(full, GetFileExInfoStandard, &data) == FALSE) {
    WriteKindF(LineKind::kNormal, "not copied %s: error %lu", full_utf8, GetLastError());
    return;
  }
  const uint64_t size = (static_cast<uint64_t>(data.nFileSizeHigh) << 32) | data.nFileSizeLow;
  if (copy.bytes + size > kSetupCopyCap) {
    WriteKindF(LineKind::kNormal, "not copied %s (%llu bytes): past the %llu MB total", full_utf8,
               static_cast<unsigned long long>(size), static_cast<unsigned long long>(kSetupCopyCap >> 20));
    return;
  }
  wchar_t target[kPathSize];
  if (swprintf_s(target, L"%ls\\%ls", copy.dest, FileNamePart(full)) < 0) return;
  // Fails when an earlier file of this session had the same name, which keeps the first one.
  if (CopyFileW(full, target, TRUE) == FALSE) {
    WriteKindF(LineKind::kNormal, "not copied %s: error %lu", full_utf8, GetLastError());
    return;
  }
  copy.bytes += size;
  ++copy.copied;
  WriteKindF(LineKind::kNormal, "copied %s (%llu bytes)", full_utf8, static_cast<unsigned long long>(size));
}

// An add-on, then the files next to it that share its name and have a settings extension
// (Example.ini next to Example.addon64).
inline void CopySetupAddon(SetupCopy& copy, const wchar_t* addon_path) {
  wchar_t stem[kPathSize];
  const DWORD n = GetFullPathNameW(addon_path, static_cast<DWORD>(kPathSize), stem, nullptr);
  if (n == 0 || n >= kPathSize) return;
  if (copy.own_addon[0] != L'\0' && _wcsicmp(stem, copy.own_addon) == 0) return;
  CopySetupFile(copy, stem);
  wchar_t* dot = std::wcsrchr(stem, L'.');
  if (dot == nullptr || dot < FileNamePart(stem)) return;
  *dot = L'\0';
  wchar_t pattern[kPathSize];
  wchar_t dir[kPathSize];
  if (swprintf_s(pattern, L"%ls.*", stem) < 0 || !ParentFolder(stem, dir, kPathSize)) return;
  static constexpr const wchar_t* kSettingsExtensions[] = {L".ini", L".toml", L".json", L".cfg", L".yaml", L".yml"};
  WIN32_FIND_DATAW data = {};
  HANDLE find = FindFirstFileExW(pattern, FindExInfoBasic, &data, FindExSearchNameMatch, nullptr, 0);
  if (find == INVALID_HANDLE_VALUE) return;
  do {
    if ((data.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) != 0) continue;
    for (const wchar_t* extension : kSettingsExtensions) {
      if (!EndsWithAsciiInsensitive(data.cFileName, extension)) continue;
      wchar_t companion[kPathSize];
      if (swprintf_s(companion, L"%ls\\%ls", dir, data.cFileName) > 0) CopySetupFile(copy, companion);
      break;
    }
  } while (FindNextFileW(find, &data) != FALSE);
  FindClose(find);
}

// ReShade's folder by ReShade's rule: [INSTALL] BasePath in the ReShade.ini next to the game, else
// RESHADE_BASE_PATH_OVERRIDE, else the folder ReShade itself is in (reshade_dir), which relative paths
// start from. ReShade.ini, the preset and ReShade.log are there. base holds kPathSize.
inline void ReShadeBaseFolder(const wchar_t* reshade_dir, const wchar_t* exe_dir, wchar_t* base) {
  wchar_t value[kPathSize];
  wchar_t ini[kPathSize];
  bool have_base = exe_dir[0] != L'\0' && swprintf_s(ini, L"%ls\\ReShade.ini", exe_dir) > 0
                   && GetPrivateProfileStringW(L"INSTALL", L"BasePath", L"", value, static_cast<DWORD>(kPathSize), ini) > 0
                   && ResolveSettingPath(value, reshade_dir, base, kPathSize) && IsFolder(base);
  if (!have_base) {
    const DWORD n = GetEnvironmentVariableW(L"RESHADE_BASE_PATH_OVERRIDE", value, static_cast<DWORD>(kPathSize));
    have_base = n > 0 && n < kPathSize && ResolveSettingPath(value, reshade_dir, base, kPathSize) && IsFolder(base);
  }
  if (!have_base) wcscpy_s(base, kPathSize, reshade_dir);
}

// ReShade.log copy (see the top of this file). Opened by the first Start under state_mutex and
// published by reshade_copy_ready; after that it is touched only by whoever holds reshade_copy_busy
// (the present thread, the GPU loss burst, the shutdown and switch-off copies).
inline constexpr uint64_t kReShadeCopyIntervalMs = 2000;
inline constexpr uint64_t kReShadeCopyHead = 1ull << 20;
inline constexpr uint64_t kReShadeCopyStep = 1ull << 20;
inline constexpr uint64_t kReShadeCopyCap = 16ull << 20;

struct ReShadeLogCopy {
  HANDLE source = INVALID_HANDLE_VALUE;
  HANDLE dest = INVALID_HANDLE_VALUE;
  uint64_t offset = 0;     // next byte of ReShade's log to copy
  uint64_t written = 0;    // size of the copy
  uint64_t head_end = 0;   // end of the copy's first part (the start of ReShade's log), 0 until complete
  uint64_t last_ms = 0;
  char buffer[64 * 1024];
};
inline ReShadeLogCopy reshade_copy;
inline std::atomic<bool> reshade_copy_ready{false};

inline bool CopyWrite(const char* data, DWORD size) {
  DWORD done = 0;
  if (WriteFile(reshade_copy.dest, data, size, &done, nullptr) == FALSE || done != size) return false;
  reshade_copy.written += done;
  return true;
}

inline void CopyNote(const char* fmt, unsigned long long kilobytes) {
  char note[160];
  const int n = std::snprintf(note, sizeof(note), fmt, kilobytes);
  if (n > 0) CopyWrite(note, static_cast<DWORD>(std::min<size_t>(static_cast<size_t>(n), sizeof(note) - 1)));
}

// Copies ReShade's log from offset up to end. False when a read or write fails.
inline bool CopyRange(uint64_t end) {
  while (reshade_copy.offset < end) {
    const DWORD want = static_cast<DWORD>(std::min<uint64_t>(end - reshade_copy.offset, sizeof(reshade_copy.buffer)));
    OVERLAPPED at = {};
    at.Offset = static_cast<DWORD>(reshade_copy.offset);
    at.OffsetHigh = static_cast<DWORD>(reshade_copy.offset >> 32);
    DWORD read = 0;
    if (ReadFile(reshade_copy.source, reshade_copy.buffer, want, &read, &at) == FALSE) return false;
    if (read == 0) return true;   // shorter than its size said a moment ago
    if (!CopyWrite(reshade_copy.buffer, read)) return false;
    reshade_copy.offset += read;
  }
  return true;
}

// ReShade names its log ReShade.log, or ReShade.log1 up to .log10 when that name is already held by
// another process running the same ReShade, such as the game's crash reporter (crashpad_handler.exe),
// which loads ReShade from bin64 too and can start first. The first line of each log carries the id of
// the thread that loaded ReShade; this process's log is the one whose thread belongs to this process.
// Returns 2 for that, 1 for a log loaded into this exe whose thread is gone, 0 otherwise.
inline int ReShadeLogOwnership(const wchar_t* path, const char* exe_utf8) {
  HANDLE f = CreateFileW(path, GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE, nullptr,
                         OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nullptr);
  if (f == INVALID_HANDLE_VALUE) return 0;
  char line[2048] = {};
  DWORD got = 0;
  const BOOL read_ok = ReadFile(f, line, sizeof(line) - 1, &got, nullptr);
  CloseHandle(f);
  if (read_ok == FALSE || got == 0) return 0;
  line[got] = '\0';
  if (char* end = std::strpbrk(line, "\r\n")) *end = '\0';
  const char* open = std::strchr(line, '[');
  if (open != nullptr) {
    const DWORD thread_id = static_cast<DWORD>(std::strtoul(open + 1, nullptr, 10));
    if (thread_id != 0) {
      if (HANDLE thread = OpenThread(THREAD_QUERY_LIMITED_INFORMATION, FALSE, thread_id)) {
        const DWORD owner = GetProcessIdOfThread(thread);
        CloseHandle(thread);
        if (owner == GetCurrentProcessId()) return 2;
      }
    }
  }
  const char* into = std::strstr(line, " into '");
  if (into == nullptr) return 0;
  into += 7;
  const char* quote = std::strchr(into, '\'');
  const size_t n = quote != nullptr ? static_cast<size_t>(quote - into) : std::strlen(into);
  return (n == std::strlen(exe_utf8) && _strnicmp(into, exe_utf8, n) == 0) ? 1 : 0;
}

// This process's ReShade log in dir: ReShade.log, ReShade.log1 .. ReShade.log10 (ReShade tries up to
// ten numbered names, only while the earlier one exists and is in use). Prefers the one whose
// loading thread is ours, then the newest one loaded into this exe, then ReShade.log. Empty if none.
inline void FindOwnReShadeLog(const wchar_t* dir, const char* exe_utf8, wchar_t* out, size_t out_size) {
  out[0] = L'\0';
  wchar_t candidate[kPathSize];
  wchar_t same_exe[kPathSize] = {};
  FILETIME same_exe_time = {};
  for (int number = 0; number <= 10; ++number) {
    const int written = number == 0 ? swprintf_s(candidate, L"%ls\\ReShade.log", dir)
                                    : swprintf_s(candidate, L"%ls\\ReShade.log%d", dir, number);
    if (written <= 0 || !IsFile(candidate)) continue;
    if (number == 0) wcscpy_s(out, out_size, candidate);
    const int ownership = ReShadeLogOwnership(candidate, exe_utf8);
    if (ownership == 2) {
      wcscpy_s(out, out_size, candidate);
      return;
    }
    WIN32_FILE_ATTRIBUTE_DATA info = {};
    if (ownership == 1 && GetFileAttributesExW(candidate, GetFileExInfoStandard, &info) != FALSE
        && (same_exe[0] == L'\0' || CompareFileTime(&info.ftLastWriteTime, &same_exe_time) > 0)) {
      wcscpy_s(same_exe, candidate);
      same_exe_time = info.ftLastWriteTime;
    }
  }
  if (same_exe[0] != L'\0') wcscpy_s(out, out_size, same_exe);
}

// Finds this process's ReShade log (ReShade's folder, then the folder ReShade is in) and opens the copy
// next to the session log. Caller holds state_mutex, after GatherStaticFactsLocked.
inline void OpenReShadeCopyLocked(const wchar_t* session_name) {
  wchar_t reshade_dir[kPathSize] = {};
  wchar_t exe_dir[kPathSize] = {};
  wchar_t exe[kPathSize] = {};
  const DWORD exe_n = GetModuleFileNameW(nullptr, exe, static_cast<DWORD>(kPathSize));
  if (exe_n > 0 && exe_n < kPathSize) ParentFolder(exe, exe_dir, kPathSize);
  else exe[0] = L'\0';
  if (facts.reshade_module[0] == L'\0' || !ParentFolder(facts.reshade_module, reshade_dir, kPathSize)) {
    WriteKindF(LineKind::kNormal, "reshade log copy: ReShade not found");
    return;
  }
  wchar_t base[kPathSize] = {};
  ReShadeBaseFolder(reshade_dir, exe_dir, base);
  char exe_utf8[kPathSize * 3] = {};
  WideToUtf8(exe, exe_utf8, sizeof(exe_utf8));
  wchar_t source_path[kPathSize] = {};
  for (const wchar_t* dir : {static_cast<const wchar_t*>(base), static_cast<const wchar_t*>(reshade_dir)}) {
    FindOwnReShadeLog(dir, exe_utf8, source_path, kPathSize);
    if (source_path[0] != L'\0') break;
  }
  if (source_path[0] == L'\0') {
    WriteKindF(LineKind::kNormal, "reshade log copy: no ReShade.log found");
    return;
  }
  // renodx-<date>-pid<PID>.log -> reshade-<date>-pid<PID>.log
  const wchar_t* tail = StartsWithInsensitive(session_name, L"renodx-") ? session_name + 7 : session_name;
  wchar_t copy_name[MAX_PATH];
  wchar_t copy_path[kPathSize];
  if (swprintf_s(copy_name, L"reshade-%ls", tail) < 0 || swprintf_s(copy_path, L"%ls\\%ls", folder, copy_name) < 0) return;
  PruneLogs(folder, copy_name, L"reshade-");
  reshade_copy.source = CreateFileW(source_path, GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE, nullptr,
                                    OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nullptr);
  if (reshade_copy.source == INVALID_HANDLE_VALUE) {
    WriteKindF(LineKind::kNormal, "reshade log copy: ReShade.log not opened, error %lu", GetLastError());
    return;
  }
  reshade_copy.dest = CreateFileW(copy_path, GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_DELETE, nullptr, CREATE_ALWAYS,
                                  FILE_ATTRIBUTE_NORMAL, nullptr);
  if (reshade_copy.dest == INVALID_HANDLE_VALUE) {
    WriteKindF(LineKind::kNormal, "reshade log copy: %ls not created, error %lu", copy_name, GetLastError());
    CloseHandle(reshade_copy.source);
    reshade_copy.source = INVALID_HANDLE_VALUE;
    return;
  }
  char source_utf8[kPathSize * 3];
  char copy_utf8[MAX_PATH * 3];
  WideToUtf8(source_path, source_utf8, sizeof(source_utf8));
  WideToUtf8(copy_name, copy_utf8, sizeof(copy_utf8));
  WriteKindF(LineKind::kNormal, "reshade log copy: %s, from %s", copy_utf8, source_utf8);
  reshade_copy_ready.store(true, std::memory_order_release);
}

// Every 2 seconds from OnPresentTick: what ReShade added since the last look. A failed read or
// write stops the copy for the session, with one line in the session log.
// One copier at a time: the present thread every 2 s, the burst thread after a GPU loss, and the
// shutdown and switch-off copies. The present thread skips a look while another copies; a forced copy
// waits up to about 100 ms and then gives up rather than hang an ending process.
inline std::atomic<bool> reshade_copy_busy{false};

inline bool AcquireReShadeCopy(bool force) {
  for (int tries = 0;; ++tries) {
    if (!reshade_copy_busy.exchange(true, std::memory_order_acquire)) return true;
    if (!force || tries >= 20) return false;
    Sleep(5);
  }
}

// Caller holds reshade_copy_busy.
inline void CopyReShadeLogBusy(uint64_t now_ms) {
  reshade_copy.last_ms = now_ms;
  LARGE_INTEGER size = {};
  if (GetFileSizeEx(reshade_copy.source, &size) == FALSE) return;
  const uint64_t end = static_cast<uint64_t>(size.QuadPart);
  if (end < reshade_copy.offset) reshade_copy.offset = 0;   // ReShade started its log over
  if (end == reshade_copy.offset) return;
  bool ok = true;
  if (reshade_copy.head_end == 0) {
    ok = CopyRange(std::min<uint64_t>(end, kReShadeCopyHead));
    if (ok && reshade_copy.offset >= kReShadeCopyHead) reshade_copy.head_end = reshade_copy.written;
  }
  if (ok && reshade_copy.head_end != 0 && end > reshade_copy.offset) {
    if (end - reshade_copy.offset > kReShadeCopyStep) {
      CopyNote("\r\n[RenoDX: %llu KB of ReShade.log left out here]\r\n", (end - kReShadeCopyStep - reshade_copy.offset) / 1024);
      reshade_copy.offset = end - kReShadeCopyStep;
    }
    ok = CopyRange(end);
  }
  if (ok && reshade_copy.written > kReShadeCopyCap) {
    // Back to the first part; the newest lines follow from the next look.
    const uint64_t dropped = reshade_copy.written - reshade_copy.head_end;
    LARGE_INTEGER to = {};
    to.QuadPart = static_cast<LONGLONG>(reshade_copy.head_end);
    ok = SetFilePointerEx(reshade_copy.dest, to, nullptr, FILE_BEGIN) != FALSE && SetEndOfFile(reshade_copy.dest) != FALSE;
    if (ok) {
      reshade_copy.written = reshade_copy.head_end;
      CopyNote("\r\n[RenoDX: %llu KB of ReShade.log left out here, to keep this copy small]\r\n", dropped / 1024);
    }
  }
  if (!ok) {
    WriteKindF(LineKind::kNormal, "reshade log copy: stopped, error %lu", GetLastError());
    reshade_copy_ready.store(false, std::memory_order_relaxed);
  }
}

// force: copy now whatever the 2 s interval says (GPU loss, shutdown, switch off).
inline void CopyReShadeLog(uint64_t now_ms, bool force = false) {
  if (!reshade_copy_ready.load(std::memory_order_acquire)) return;
  if (!force && reshade_copy.last_ms != 0 && now_ms - reshade_copy.last_ms < kReShadeCopyIntervalMs) return;
  if (!AcquireReShadeCopy(force)) return;
  CopyReShadeLogBusy(now_ms);
  reshade_copy_busy.store(false, std::memory_order_release);
}

// After a GPU loss the game ends within seconds, often without another present, and ReShade writes its
// own "device lost" lines a little after the game raises the error. A thread of its own copies right
// away and then over the next 8 seconds, so the copy holds ReShade's last lines however the game ends.
inline std::atomic<bool> reshade_burst_started{false};

inline DWORD WINAPI ReShadeCopyBurst(LPVOID /*unused*/) {
  static constexpr DWORD kDelaysMs[] = {0, 100, 150, 250, 500, 1000, 1000, 2000, 3000};
  for (const DWORD delay : kDelaysMs) {
    if (delay != 0) Sleep(delay);
    CopyReShadeLog(GetTickCount64(), true);
  }
  return 0;
}

// Never waits: safe from the GPU loss exception handler.
inline void StartReShadeCopyBurst() {
  if (!reshade_copy_ready.load(std::memory_order_acquire)) return;
  if (reshade_burst_started.exchange(true, std::memory_order_relaxed)) return;
  if (HANDLE thread = CreateThread(nullptr, 0, &ReShadeCopyBurst, nullptr, 0, nullptr)) CloseHandle(thread);
}

// Copies the setup a report needs into <log folder>\addons + settings, once per session when
// asked for (CopySetup): ReShade.ini (which also holds every RenoDX setting), the effect preset it names, every
// other add-on loaded in this process and every add-on file in ReShade's add-on folder (so one that
// failed to load shows too), each with its own settings files. This add-on is left out: the header
// names its build. The folder only ever holds the newest session's copy, so files an earlier session
// left there are removed first. ReShade's folder follows ReShade's rule: [INSTALL] BasePath in the
// ReShade.ini next to the game, else RESHADE_BASE_PATH_OVERRIDE, else ReShade's own folder; relative
// paths in its settings start there. One line per file, then a total. Caller holds state_mutex; only
// the lock-free writer is used, so the loader notification and other writers never wait on it.
inline void CopySetupLocked(const wchar_t* log_folder) {
  SetupCopy copy;
  if (swprintf_s(copy.dest, L"%ls\\%ls", log_folder, kSetupFolderName) < 0) return;
  if (CreateDirectoryW(copy.dest, nullptr) == FALSE && GetLastError() != ERROR_ALREADY_EXISTS) {
    WriteKindF(LineKind::kNormal, "addons + settings: folder not created, error %lu", GetLastError());
    return;
  }
  {
    wchar_t pattern[kPathSize];
    if (swprintf_s(pattern, L"%ls\\*", copy.dest) > 0) {
      WIN32_FIND_DATAW data = {};
      HANDLE find = FindFirstFileExW(pattern, FindExInfoBasic, &data, FindExSearchNameMatch, nullptr, 0);
      if (find != INVALID_HANDLE_VALUE) {
        do {
          if ((data.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) != 0) continue;
          wchar_t old_copy[kPathSize];
          if (swprintf_s(old_copy, L"%ls\\%ls", copy.dest, data.cFileName) < 0) continue;
          // A copy keeps its source's attributes, so a read-only one has to be cleared first.
          SetFileAttributesW(old_copy, FILE_ATTRIBUTE_NORMAL);
          DeleteFileW(old_copy);
        } while (FindNextFileW(find, &data) != FALSE);
        FindClose(find);
      }
    }
  }

  HMODULE own = nullptr;
  if (GetModuleHandleExW(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS | GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT,
                         reinterpret_cast<LPCWSTR>(&CopySetupLocked), &own)
      != FALSE) {
    wchar_t own_path[kPathSize];
    const DWORD n = GetModuleFileNameW(own, own_path, static_cast<DWORD>(kPathSize));
    const DWORD full = (n > 0 && n < kPathSize)
                           ? GetFullPathNameW(own_path, static_cast<DWORD>(kPathSize), copy.own_addon, nullptr)
                           : 0;
    if (full == 0 || full >= kPathSize) copy.own_addon[0] = L'\0';
  }

  wchar_t reshade_dir[kPathSize] = {};
  std::vector<std::wstring> loaded_addons;
  ForEachModule([&](const MODULEENTRY32W& entry) {
    if (reshade_dir[0] == L'\0' && GetProcAddress(entry.hModule, "ReShadeRegisterAddon") != nullptr) {
      ParentFolder(entry.szExePath, reshade_dir, kPathSize);
    }
    if (EndsWithAsciiInsensitive(entry.szModule, L".addon64") || EndsWithAsciiInsensitive(entry.szModule, L".addon")) {
      loaded_addons.emplace_back(entry.szExePath);
    }
  });
  wchar_t exe[kPathSize];
  wchar_t exe_dir[kPathSize] = {};
  const DWORD exe_n = GetModuleFileNameW(nullptr, exe, static_cast<DWORD>(kPathSize));
  if (exe_n > 0 && exe_n < kPathSize) ParentFolder(exe, exe_dir, kPathSize);
  if (reshade_dir[0] == L'\0') wcscpy_s(reshade_dir, exe_dir);

  wchar_t base[kPathSize] = {};
  wchar_t value[kPathSize];
  wchar_t ini[kPathSize];
  ReShadeBaseFolder(reshade_dir, exe_dir, base);

  char dest_utf8[kPathSize * 3];
  WideToUtf8(copy.dest, dest_utf8, sizeof(dest_utf8));
  WriteKindF(LineKind::kNormal, "addons + settings: copying to %s", dest_utf8);

  if (swprintf_s(ini, L"%ls\\ReShade.ini", base) > 0) {
    if (IsFile(ini)) {
      CopySetupFile(copy, ini);
    } else {
      WriteKindF(LineKind::kNormal, "addons + settings: no ReShade.ini in ReShade's folder");
    }
  }
  wchar_t setting[kPathSize];
  if (GetPrivateProfileStringW(L"GENERAL", L"PresetPath", L"ReShadePreset.ini", value, static_cast<DWORD>(kPathSize), ini) > 0
      && ResolveSettingPath(value, base, setting, kPathSize) && IsFile(setting)) {
    CopySetupFile(copy, setting);
  }

  for (const std::wstring& addon : loaded_addons) CopySetupAddon(copy, addon.c_str());
  wchar_t addon_dir[kPathSize];
  if (GetPrivateProfileStringW(L"ADDON", L"AddonPath", L"", value, static_cast<DWORD>(kPathSize), ini) == 0
      || !ResolveSettingPath(value, base, addon_dir, kPathSize) || !IsFolder(addon_dir)) {
    wcscpy_s(addon_dir, base);
  }
  wchar_t pattern[kPathSize];
  if (swprintf_s(pattern, L"%ls\\*.addon*", addon_dir) > 0) {
    WIN32_FIND_DATAW data = {};
    HANDLE find = FindFirstFileExW(pattern, FindExInfoBasic, &data, FindExSearchNameMatch, nullptr, 0);
    if (find != INVALID_HANDLE_VALUE) {
      do {
        if ((data.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) != 0) continue;
        if (!EndsWithAsciiInsensitive(data.cFileName, L".addon64") && !EndsWithAsciiInsensitive(data.cFileName, L".addon")) continue;
        wchar_t addon[kPathSize];
        if (swprintf_s(addon, L"%ls\\%ls", addon_dir, data.cFileName) > 0) CopySetupAddon(copy, addon);
      } while (FindNextFileW(find, &data) != FALSE);
      FindClose(find);
    }
  }

  WriteKindF(LineKind::kNormal, "addons + settings: %u files, %llu bytes", copy.copied,
             static_cast<unsigned long long>(copy.bytes));
}

// ---------------------------------------------------------------------------------------------
// The game's GPU loss error
//
// When its GPU device is lost the game raises the removal reason, a DXGI error, as an exception on
// its own thread and ends without another present or a device teardown, so PollDeviceRemoved never
// sees the loss. A vectored handler sees that exception first, writes the GPU loss report and passes
// it on.
//
// No D3D12 DRED breadcrumbs: with DRED's auto-breadcrumbs on, even alone, the game's device is
// removed with DXGI_ERROR_INVALID_CALL during startup (game 2.04.04).

// The device for the handler: the first D3D12 device seen, replaced by the one the game presents
// with, cleared at its destroy_device. Not referenced: it is only used while the game still holds it.
inline std::atomic<ID3D12Device*> loss_device{nullptr};
inline std::atomic<PVOID> gpu_loss_catch{nullptr};

// The parts' lines come first, so all of it reaches the disk with the flushed line.
inline void ReportGpuLoss(HRESULT reason) {
  RunParts(&Part::on_gpu_loss);
  WriteKindF(LineKind::kImportant, "device removed: reason 0x%08lX (%s)", static_cast<unsigned long>(reason),
             DeviceRemovedReasonName(reason));
  StartReShadeCopyBurst();
}

// Any DXGI error: the game raises whatever reason the device reports, DXGI_ERROR_DEVICE_HUNG for a
// hang or DXGI_ERROR_INVALID_CALL when the runtime removed the device, for example.
inline bool IsDxgiErrorCode(DWORD code) {
  return (code & 0xFFFF0000u) == 0x887A0000u;
}

// First-chance. The same code thrown and caught elsewhere while the GPU is fine is ignored, because
// the device then still reports no removal.
inline LONG CALLBACK GpuLossCatch(EXCEPTION_POINTERS* info) {
  if (info == nullptr || info->ExceptionRecord == nullptr) return EXCEPTION_CONTINUE_SEARCH;
  const DWORD code = info->ExceptionRecord->ExceptionCode;
  if (!IsDxgiErrorCode(code) || !enabled.load(std::memory_order_relaxed)) return EXCEPTION_CONTINUE_SEARCH;
  ID3D12Device* device = loss_device.load(std::memory_order_acquire);
  if (device == nullptr) return EXCEPTION_CONTINUE_SEARCH;
  const HRESULT reason = device->GetDeviceRemovedReason();
  if (SUCCEEDED(reason)) return EXCEPTION_CONTINUE_SEARCH;
  if (device_removed_logged.exchange(true, std::memory_order_relaxed)) return EXCEPTION_CONTINUE_SEARCH;
  WriteKindF(LineKind::kNormal, "game raised GPU error 0x%08lX (%s) on thread %lu", static_cast<unsigned long>(code),
             DeviceRemovedReasonName(static_cast<HRESULT>(code)), GetCurrentThreadId());
  ReportGpuLoss(reason);
  return EXCEPTION_CONTINUE_SEARCH;
}

// Caller holds state_mutex. First Start only.
inline void StartGpuLossCatchLocked() {
  if (gpu_loss_catch.load(std::memory_order_relaxed) == nullptr) {
    gpu_loss_catch.store(AddVectoredExceptionHandler(1, &GpuLossCatch), std::memory_order_relaxed);
  }
}

}  // namespace internal

// ---------------------------------------------------------------------------------------------
// Public interface

inline bool Enabled() {
  return internal::enabled.load(std::memory_order_relaxed);
}

inline void Write(const char* fmt, ...) {
  if (!internal::enabled.load(std::memory_order_relaxed)) return;
  va_list args;
  va_start(args, fmt);
  internal::WriteKindV(LineKind::kNormal, fmt, args);
  va_end(args);
}

// Crash, GPU removal and shutdown lines: never capped, flushed to disk after writing.
inline void WriteImportant(const char* fmt, ...) {
  if (!internal::enabled.load(std::memory_order_relaxed)) return;
  va_list args;
  va_start(args, fmt);
  internal::WriteKindV(LineKind::kImportant, fmt, args);
  va_end(args);
}

// Shader activity lines: dropped once the file reaches the size cap.
inline void WriteActivity(const char* fmt, ...) {
  if (!internal::enabled.load(std::memory_order_relaxed)) return;
  va_list args;
  va_start(args, fmt);
  internal::WriteKindV(LineKind::kActivity, fmt, args);
  va_end(args);
}

// Long shader lists: dropped at the size cap and kept out of the recent-lines ring, so a full active
// set cannot push the lines before a crash out of the crash report.
inline void WriteBulk(const char* fmt, ...) {
  if (!internal::enabled.load(std::memory_order_relaxed)) return;
  va_list args;
  va_start(args, fmt);
  internal::WriteKindV(LineKind::kBulk, fmt, args);
  va_end(args);
}

inline void SetFrame(uint64_t presents) {
  internal::frame.store(presents, std::memory_order_relaxed);
}

// While the add-on loads, before the first Start. False when the table is full.
inline bool AddPart(const Part& part) {
  const size_t count = internal::part_count.load(std::memory_order_relaxed);
  if (count >= internal::kMaxParts) return false;
  internal::parts[count] = part;
  internal::part_count.store(count + 1, std::memory_order_release);
  return true;
}

// Present thread, every present, also while the switch is off.
inline void RunPresentParts() {
  internal::RunParts(&Part::on_present);
}

// Log folder without a trailing separator, or L"" when neither location is writable. Resolved (and
// created) on the first call, so call it once from the arming path before a crash needs it.
inline const wchar_t* Folder() {
  if (!internal::folder_ready.load(std::memory_order_acquire)) {
    const std::lock_guard lock(internal::state_mutex);
    if (!internal::folder_ready.load(std::memory_order_relaxed)) {
      internal::ResolveFolderLocked(false);
      internal::folder_ready.store(true, std::memory_order_release);
    }
  }
  return internal::folder;
}

// Full path of this session's log, or L"" before the first Start.
inline const wchar_t* Path() {
  return internal::path;
}

// Opens the session log on the first call (folder, retention, header, ReShade.log pointer line), and
// on later calls only turns writing back on. Returns false when no log could be opened.
inline bool StartFile(const char* build_flavor) {
  using namespace internal;
  Folder();
  const std::lock_guard lock(state_mutex);
  if (file.load(std::memory_order_acquire) != nullptr) {
    if (!enabled.load(std::memory_order_relaxed)) {
      enabled.store(true, std::memory_order_release);
      ResetBaselines();
      WriteKindF(LineKind::kNormal, "debug logging on");
      // A device created while the switch was off, and modules loaded meanwhile (the loader
      // notification ignores loads while off).
#ifndef RENODX_CRIMSONDESERT_DEBUG_STANDALONE
      if (CompleteGpuFactsLocked()) WriteGpuLinesLocked();
#endif
      LogNewModulesLocked();
    }
    return true;
  }

  if (build_flavor != nullptr) strncpy_s(flavor, build_flavor, _TRUNCATE);
  InitClock();
  if (folder[0] == L'\0') return false;

  SYSTEMTIME local = {};
  GetLocalTime(&local);
  wchar_t name[96];
  swprintf_s(name, L"renodx-%04u%02u%02u-%02u%02u%02u-pid%lu.log",
             local.wYear, local.wMonth, local.wDay, local.wHour, local.wMinute, local.wSecond,
             GetCurrentProcessId());

  CheckPreviousSessionLocked(folder, name);
  PruneLogs(folder, name);
  HANDLE handle = OpenLog(folder, name);
  if (handle == INVALID_HANDLE_VALUE && !folder_is_fallback) {
    // The write probe passed but the log itself could not be created: try the fallback location.
    ResolveFolderLocked(true);
    if (folder[0] != L'\0') {
      CheckPreviousSessionLocked(folder, name);
      PruneLogs(folder, name);
      handle = OpenLog(folder, name);
    }
  }
  if (handle == INVALID_HANDLE_VALUE) return false;

  swprintf_s(path, L"%ls\\%ls", folder, name);
  LARGE_INTEGER size = {};
  if (GetFileSizeEx(handle, &size) != FALSE) bytes_written.store(static_cast<uint64_t>(size.QuadPart), std::memory_order_relaxed);

  GatherStaticFactsLocked();
  file.store(handle, std::memory_order_release);
  enabled.store(true, std::memory_order_release);
  ResetBaselines();
  // Before the header's module snapshot, so a load in between is caught by one or the other.
  RegisterModuleNotificationsLocked();

  WriteHeaderLocked();
  WritePreviousSessionLocked();
#ifndef RENODX_CRIMSONDESERT_DEBUG_STANDALONE
  CompleteGpuFactsLocked();
#endif
  WriteGpuLinesLocked();
  if (swapchain_known) WriteKindF(LineKind::kNormal, "%s", swapchain_summary);
  StartGpuLossCatchLocked();
  OpenReShadeCopyLocked(name);

#ifndef RENODX_CRIMSONDESERT_DEBUG_STANDALONE
  {
    char utf8[kPathSize * 3];
    WideToUtf8(path, utf8, sizeof(utf8));
    std::string message = "RenoDX debug logging on: ";
    message += utf8;
    reshade::log::message(reshade::log::level::info, message.c_str());
  }
#endif
  return true;
}

// Opens the log, or turns it back on, then tells the parts.
inline bool Start(const char* build_flavor) {
  if (!StartFile(build_flavor)) return false;
  if (!internal::parts_started.exchange(true, std::memory_order_acq_rel)) internal::RunParts(&Part::on_start);
  return true;
}

// Copies the add-ons and settings, the first time it runs with the log on in a session.
inline void CopySetup() {
  using namespace internal;
  const std::lock_guard lock(state_mutex);
  if (!enabled.load(std::memory_order_relaxed) || setup_copied) return;
  setup_copied = true;
  CopySetupLocked(folder);
}

// Tells the parts, writes "debug logging off" and stops writing. The file stays open for a later Start.
inline void Stop() {
  if (internal::parts_started.exchange(false, std::memory_order_acq_rel)) internal::RunParts(&Part::on_stop);
  internal::CopyReShadeLog(GetTickCount64(), true);
  const std::lock_guard lock(internal::state_mutex);
  if (!internal::enabled.load(std::memory_order_relaxed)) return;
  internal::WriteKindF(LineKind::kNormal, "debug logging off");
  internal::enabled.store(false, std::memory_order_release);
}

// Last line of a clean exit (DLL_PROCESS_DETACH), flushed. The handle is left to the OS. Written
// whenever the file was opened this session, also after the switch went off, because the next
// session's previous session check reads a missing line as an unclean end (unless the game's own log
// shows a normal quit, since the game usually skips DLL_PROCESS_DETACH). Also removes the loader
// notification.
inline void Shutdown() {
  internal::UnregisterModuleNotifications();
  // The handler lives in this module, which may be unloaded right after.
  if (PVOID handler = internal::gpu_loss_catch.exchange(nullptr, std::memory_order_relaxed)) {
    RemoveVectoredExceptionHandler(handler);
  }
  if (internal::file.load(std::memory_order_acquire) == nullptr) return;
  internal::CopyReShadeLog(GetTickCount64(), true);
  internal::WriteKindF(LineKind::kImportant, "shutdown presents=%llu",
                       static_cast<unsigned long long>(internal::frame.load(std::memory_order_relaxed)));
}

// True when the previous session check at the first Start found an earlier session log without a
// clean shutdown line whose game log does not show a normal quit either.
inline bool PreviousSessionUnclean() {
  return internal::previous_unclean.load(std::memory_order_relaxed);
}

// Opens the log folder in Explorer. Starts explorer.exe as its own process, so neither shell32 nor COM
// is pulled into the game.
inline bool OpenFolder() {
  const wchar_t* dir = Folder();
  if (dir[0] == L'\0') return false;
  wchar_t windows_dir[MAX_PATH];
  const UINT n = GetWindowsDirectoryW(windows_dir, MAX_PATH);
  if (n == 0 || n >= MAX_PATH) return false;
  wchar_t explorer[MAX_PATH + 16];
  if (swprintf_s(explorer, L"%ls\\explorer.exe", windows_dir) < 0) return false;
  wchar_t command[internal::kPathSize + MAX_PATH + 16];
  if (swprintf_s(command, L"\"%ls\" \"%ls\"", explorer, dir) < 0) return false;
  STARTUPINFOW startup = {};
  startup.cb = sizeof(startup);
  PROCESS_INFORMATION process = {};
  if (CreateProcessW(explorer, command, nullptr, nullptr, FALSE, 0, nullptr, nullptr, &startup, &process) == FALSE) {
    return false;
  }
  CloseHandle(process.hThread);
  CloseHandle(process.hProcess);
  return true;
}

// Copies the recent-lines ring, oldest first, one line per '\n', NUL terminated, keeping the newest
// lines that fit. No heap, no locks: safe from a crash writer while other threads write (a line being
// rewritten at that moment may come out torn). Returns the chars written, not counting the NUL.
inline size_t CopyRecentLines(char* dst, size_t cap) {
  using namespace internal;
  if (dst == nullptr || cap == 0) return 0;
  dst[0] = '\0';
  const uint64_t end = ring_next.load(std::memory_order_acquire);
  const uint64_t begin = end > kRingLines ? end - kRingLines : 0;

  auto line_length = [](const char* slot) {
    size_t len = 0;
    while (len < kRingLineSize - 1 && slot[len] != '\0') ++len;
    return len;
  };

  // Walk back from the newest line to the oldest one that still fits.
  uint64_t first = end;
  size_t total = 0;
  while (first > begin) {
    const size_t len = line_length(ring[(first - 1) % kRingLines]);
    if (total + len + 1 > cap - 1) break;
    total += len + 1;
    --first;
  }

  size_t out = 0;
  for (uint64_t i = first; i < end; ++i) {
    const char* slot = ring[i % kRingLines];
    const size_t len = line_length(slot);
    if (len == 0) continue;
    if (out + len + 1 > cap - 1) break;
    std::memcpy(dst + out, slot, len);
    out += len;
    dst[out++] = '\n';
  }
  dst[out] = '\0';
  return out;
}

// custom_flags, every present: a full line after Start, then "flags +SET -CLEARED" on change (at most
// 20 lines a second; the net change of anything held back follows a second later).
inline void LogFlags(uint32_t custom_flags) {
  if (!Enabled()) return;
  internal::LogFlagWord(0, custom_flags, "flags", internal::kCustomFlagNames, std::size(internal::kCustomFlagNames));
}

// custom_flags_2, same rules, logged as "flags2 ...".
inline void LogFlags2(uint32_t custom_flags_2) {
  if (!Enabled()) return;
  internal::LogFlagWord(1, custom_flags_2, "flags2", internal::kCustomFlags2Names, std::size(internal::kCustomFlags2Names));
}

// custom_flags_3, same rules, logged as "flags3 ...".
inline void LogFlags3(uint32_t custom_flags_3) {
  if (!Enabled()) return;
  internal::LogFlagWord(2, custom_flags_3, "flags3", internal::kCustomFlags3Names, std::size(internal::kCustomFlags3Names));
}

// Every present: late module loads, the flag rate-limit second, the 30 s alive line and the 2 s
// ReShade.log copy.
inline void OnPresentTick() {
  using namespace internal;
  if (!Enabled()) return;
  DrainModuleNotes();
  const uint64_t now = GetTickCount64();
  const uint64_t presents = frame.load(std::memory_order_relaxed);
  if (tick_need_reset.exchange(false, std::memory_order_relaxed)) {
    tick.last_second_ms = now;
    tick.last_alive_ms = now;
    tick.frame_at_alive = presents;
  }
  if (now - tick.last_second_ms >= 1000) {
    tick.last_second_ms = now;
    for (int word = 0; word < 3; ++word) {
      FlagWordState& state = flag_words[word];
      if (state.suppressed != 0) {
        WriteKindF(LineKind::kNormal, "%s changed %u more times in the last second (net change follows)",
                   word == 0 ? "flags" : (word == 1 ? "flags2" : "flags3"), state.suppressed);
      }
      state.suppressed = 0;
      state.lines_this_second = 0;
    }
  }
  if (now - tick.last_alive_ms >= kAliveIntervalMs) {
    const double seconds = static_cast<double>(now - tick.last_alive_ms) / 1000.0;
    const double fps = seconds > 0.0 ? static_cast<double>(presents - tick.frame_at_alive) / seconds : 0.0;
    WriteKindF(LineKind::kNormal, "alive presents=%llu fps=%.1f", static_cast<unsigned long long>(presents), fps);
    tick.last_alive_ms = now;
    tick.frame_at_alive = presents;
    // A module snapshot costs a millisecond or more and waits for any DllMain running elsewhere, so it
    // runs here only without the loader notification, and then only every few minutes.
    if (!module_notifications.load(std::memory_order_acquire) && ++tick.alive_lines % kModuleRescanAliveLines == 0) {
      const std::lock_guard lock(state_mutex);
      LogNewModulesLocked();
    }
  }
  CopyReShadeLog(now);
}

// Summary for the crash report: build, flavor, GPU, driver, display, game and Steam build, OS, Wine,
// last frame and flags. Built fresh on every call into one of two static buffers, so the pointer
// stays valid until the call after next; copy it (crash::SetHeaderText) rather than keeping it.
inline const char* HeaderText() {
  using namespace internal;
  static char buffers[2][4096];
  static int current = 0;
  const std::lock_guard lock(state_mutex);
  GatherStaticFactsLocked();
  current ^= 1;
  char* out = buffers[current];
  const size_t cap = sizeof(buffers[0]);

  char flags_text[kMaxLineSize];
  char flags2_text[kMaxLineSize];
  FormatFlagsFull(flags_text, sizeof(flags_text), "Flags:", flag_words[0].last_value.load(std::memory_order_relaxed),
                  kCustomFlagNames, std::size(kCustomFlagNames));
  FormatFlagsFull(flags2_text, sizeof(flags2_text), "Flags2:", flag_words[1].last_value.load(std::memory_order_relaxed),
                  kCustomFlags2Names, std::size(kCustomFlags2Names));
  char flags3_text[kMaxLineSize];
  FormatFlagsFull(flags3_text, sizeof(flags3_text), "Flags3:", flag_words[2].last_value.load(std::memory_order_relaxed),
                  kCustomFlags3Names, std::size(kCustomFlags3Names));
  char log_path[kPathSize * 3];
  WideToUtf8(path, log_path, sizeof(log_path));

  std::snprintf(out, cap,
                "RenoDX Crimson Desert, flavor %s, built %s %s\n"
                "Addon: %s ts=0x%08X\n"
                "GPU: %s\n"
                "GPU caps: %s\n"
                "Display: %s\n"
                "Game: %s version %s ts=0x%08X size=0x%08X\n"
                "Steam build: %s\n"
                "OS: %s\n"
                "Wine: %s\n"
                "ReShade: %s %s\n"
                "Last frame: %llu\n"
                "%s\n"
                "%s\n"
                "%s\n"
                "Session log: %s\n",
                flavor, __DATE__, __TIME__,
                facts.addon_path, facts.addon_timestamp,
                gpu_known ? gpu_summary : "unknown (no device yet)",
                gpu_caps[0] != '\0' ? gpu_caps : "unknown",
                swapchain_known ? swapchain_summary : "unknown (no swapchain yet)",
                facts.exe_path, facts.exe_version, facts.exe_timestamp, facts.exe_image_size,
                facts.steam_build,
                facts.os,
                facts.wine,
                facts.reshade_version, facts.reshade_path,
                static_cast<unsigned long long>(frame.load(std::memory_order_relaxed)),
                flags_text,
                flags2_text,
                flags3_text,
                log_path[0] != '\0' ? log_path : "not open");
  return out;
}

#ifndef RENODX_CRIMSONDESERT_DEBUG_STANDALONE

namespace internal {

// Adapter facts DXGI has and D3D12 does not: dedicated VRAM and the user-mode driver version. The
// factory comes from the system dxgi.dll by full path, so a dxgi.dll proxy in the game folder (ReShade
// or another wrapper) is not involved, and no dxgi.lib import is added.
inline bool QueryAdapter(LUID luid, uint64_t* vram_mb, char* umd, size_t umd_cap, char* name, size_t name_cap) {
  wchar_t system_dir[MAX_PATH];
  const UINT n = GetSystemDirectoryW(system_dir, MAX_PATH);
  if (n == 0 || n >= MAX_PATH) return false;
  wchar_t dll_path[MAX_PATH + 16];
  if (swprintf_s(dll_path, L"%ls\\dxgi.dll", system_dir) < 0) return false;
  HMODULE dxgi = LoadLibraryExW(dll_path, nullptr, 0);
  if (dxgi == nullptr) return false;

  bool found = false;
  using CreateFactoryFn = HRESULT(WINAPI*)(REFIID, void**);
  auto* create_factory = reinterpret_cast<CreateFactoryFn>(reinterpret_cast<void*>(GetProcAddress(dxgi, "CreateDXGIFactory1")));
  IDXGIFactory4* factory = nullptr;
  if (create_factory != nullptr && SUCCEEDED(create_factory(__uuidof(IDXGIFactory4), reinterpret_cast<void**>(&factory)))) {
    IDXGIAdapter1* adapter = nullptr;
    if (SUCCEEDED(factory->EnumAdapterByLuid(luid, __uuidof(IDXGIAdapter1), reinterpret_cast<void**>(&adapter)))) {
      DXGI_ADAPTER_DESC1 desc = {};
      if (SUCCEEDED(adapter->GetDesc1(&desc))) {
        *vram_mb = static_cast<uint64_t>(desc.DedicatedVideoMemory) / (1024ull * 1024ull);
        WideToUtf8(desc.Description, name, name_cap);
        found = true;
      }
      LARGE_INTEGER version = {};
      if (SUCCEEDED(adapter->CheckInterfaceSupport(__uuidof(IDXGIDevice), &version))) {
        std::snprintf(umd, umd_cap, "%u.%u.%u.%u",
                      HIWORD(static_cast<DWORD>(version.HighPart)), LOWORD(static_cast<DWORD>(version.HighPart)),
                      HIWORD(version.LowPart), LOWORD(version.LowPart));
      }
      adapter->Release();
    }
    factory->Release();
  }
  FreeLibrary(dxgi);
  return found;
}

inline void QueryD3D12Caps(ID3D12Device* device, char* out, size_t cap) {
  out[0] = '\0';
  unsigned shader_model = 0;
  for (unsigned model = 0x69; model >= 0x60; --model) {
    D3D12_FEATURE_DATA_SHADER_MODEL data = {static_cast<D3D_SHADER_MODEL>(model)};
    if (SUCCEEDED(device->CheckFeatureSupport(D3D12_FEATURE_SHADER_MODEL, &data, sizeof(data)))) {
      shader_model = static_cast<unsigned>(data.HighestShaderModel);
      break;
    }
  }
  D3D12_FEATURE_DATA_D3D12_OPTIONS5 options5 = {};
  const bool has5 = SUCCEEDED(device->CheckFeatureSupport(D3D12_FEATURE_D3D12_OPTIONS5, &options5, sizeof(options5)));
  D3D12_FEATURE_DATA_D3D12_OPTIONS6 options6 = {};
  const bool has6 = SUCCEEDED(device->CheckFeatureSupport(D3D12_FEATURE_D3D12_OPTIONS6, &options6, sizeof(options6)));
  std::snprintf(out, cap, "d3d12 shader model %u.%u raytracing tier %d vrs tier %d",
                shader_model >> 4u, shader_model & 0xFu,
                has5 ? static_cast<int>(options5.RaytracingTier) : -1,
                has6 ? static_cast<int>(options6.VariableShadingRateTier) : -1);
}

inline const char* FormatName(reshade::api::format format) {
  switch (format) {
    case reshade::api::format::r8g8b8a8_unorm:      return "r8g8b8a8_unorm";
    case reshade::api::format::r8g8b8a8_unorm_srgb: return "r8g8b8a8_unorm_srgb";
    case reshade::api::format::b8g8r8a8_unorm:      return "b8g8r8a8_unorm";
    case reshade::api::format::b8g8r8a8_unorm_srgb: return "b8g8r8a8_unorm_srgb";
    case reshade::api::format::r10g10b10a2_unorm:   return "r10g10b10a2_unorm";
    case reshade::api::format::b10g10r10a2_unorm:   return "b10g10r10a2_unorm";
    case reshade::api::format::r16g16b16a16_float:  return "r16g16b16a16_float";
    case reshade::api::format::r11g11b10_float:     return "r11g11b10_float";
    default:                                        return "other";
  }
}

inline const char* ColorSpaceName(reshade::api::color_space color_space) {
  switch (color_space) {
    case reshade::api::color_space::srgb:      return "srgb";
    case reshade::api::color_space::scrgb:     return "scrgb";
    case reshade::api::color_space::hdr10_pq:  return "hdr10_pq";
    case reshade::api::color_space::hdr10_hlg: return "hdr10_hlg";
    default:                                   return "unknown";
  }
}

inline bool IsLoggedSetting(const renodx::utils::settings::Setting* setting) {
  if (setting == nullptr || setting->key.empty()) return false;
  switch (setting->value_type) {
    case renodx::utils::settings::SettingValueType::FLOAT:
    case renodx::utils::settings::SettingValueType::INTEGER:
    case renodx::utils::settings::SettingValueType::BOOLEAN:
    case renodx::utils::settings::SettingValueType::HOTKEY:
    case renodx::utils::settings::SettingValueType::CUSTOM:
      return true;
    default:
      return false;
  }
}

inline void FormatSettingValue(const renodx::utils::settings::Setting& setting, float value, bool with_label,
                               char* out, size_t cap) {
  if (setting.value_type == renodx::utils::settings::SettingValueType::FLOAT
      || setting.value_type == renodx::utils::settings::SettingValueType::CUSTOM) {
    std::snprintf(out, cap, "%g", value);
    return;
  }
  const int index = static_cast<int>(value);
  if (with_label && setting.value_type == renodx::utils::settings::SettingValueType::INTEGER
      && index >= 0 && static_cast<size_t>(index) < setting.labels.size()) {
    std::snprintf(out, cap, "%d (%s)", index, setting.labels[index].c_str());
    return;
  }
  std::snprintf(out, cap, "%d", index);
}

// The device init_device stored and the queries have not run for yet. Guarded by state_mutex and
// cleared at destroy_device, so it never points at a released device.
inline reshade::api::device* pending_device = nullptr;

inline bool CompleteGpuFactsLocked() {
  reshade::api::device* device = pending_device;
  if (device == nullptr) return false;
  pending_device = nullptr;

  uint32_t vendor_id = 0;
  uint32_t device_id = 0;
  uint32_t driver_version = 0;
  char description[256] = {};
  device->get_property(reshade::api::device_properties::vendor_id, &vendor_id);
  device->get_property(reshade::api::device_properties::device_id, &device_id);
  device->get_property(reshade::api::device_properties::driver_version, &driver_version);
  device->get_property(reshade::api::device_properties::description, description);
  description[sizeof(description) - 1] = '\0';

  char umd[32] = "unknown";
  char adapter_name[256] = {};
  uint64_t vram_mb = 0;
  char caps[256] = {};
  if (device->get_api() == reshade::api::device_api::d3d12) {
    auto* native = reinterpret_cast<ID3D12Device*>(device->get_native());
    if (native != nullptr) {
      QueryAdapter(native->GetAdapterLuid(), &vram_mb, umd, sizeof(umd), adapter_name, sizeof(adapter_name));
      QueryD3D12Caps(native, caps, sizeof(caps));
    }
  }

  std::snprintf(gpu_summary, sizeof(gpu_summary), "%s [%04X:%04X] driver %s (reshade %u) vram %llu MB",
                adapter_name[0] != '\0' ? adapter_name : description, vendor_id, device_id, umd, driver_version,
                static_cast<unsigned long long>(vram_mb));
  strncpy_s(gpu_caps, caps, _TRUNCATE);
  gpu_known = true;
  gpu_known_ready.store(true, std::memory_order_relaxed);
  return true;
}

}  // namespace internal

// GPU facts, at init_device. While logging is off this only stores the device: ReShade's
// get_property and the DXGI query each create a DXGI factory, so they run at the next Start instead.
inline void LogDevice(reshade::api::device* device) {
  using namespace internal;
  if (device == nullptr) return;
  // Only the first D3D12 device. The game and its plugins create other devices later (some not
  // D3D12) and destroy them again, which used to replace or clear the GPU line.
  if (device->get_api() != reshade::api::device_api::d3d12) return;
  ID3D12Device* none = nullptr;
  loss_device.compare_exchange_strong(none, reinterpret_cast<ID3D12Device*>(device->get_native()), std::memory_order_acq_rel);
  const std::lock_guard lock(state_mutex);
  if (gpu_known || pending_device != nullptr) return;
  pending_device = device;
  if (!enabled.load(std::memory_order_relaxed)) return;
  if (CompleteGpuFactsLocked()) WriteGpuLinesLocked();
  LogNewModulesLocked();
}

// Swapchain facts, at every init_swapchain (resize = true on a resize). Stored like LogDevice.
inline void LogSwapchain(reshade::api::swapchain* swapchain, bool resize = false) {
  using namespace internal;
  if (swapchain == nullptr) return;
  auto* device = swapchain->get_device();
  if (device == nullptr) return;
  const auto desc = device->get_resource_desc(swapchain->get_current_back_buffer());
  const auto color_space = swapchain->get_color_space();
  const bool hdr = color_space == reshade::api::color_space::hdr10_pq
                   || color_space == reshade::api::color_space::scrgb
                   || color_space == reshade::api::color_space::hdr10_hlg;

  const std::lock_guard lock(state_mutex);
  // The swapchain's device is the game's own. Other devices (an upscaler's, a capability probe) can
  // be created later and destroyed, which clears the one LogDevice stored, so take this one too.
  if (!gpu_known) pending_device = device;
  std::snprintf(swapchain_summary, sizeof(swapchain_summary),
                "swapchain %s %ux%u format %s (%u) color space %s hdr %s buffers %u",
                resize ? "resize" : "init", desc.texture.width, desc.texture.height,
                FormatName(desc.texture.format), static_cast<uint32_t>(desc.texture.format),
                ColorSpaceName(color_space), hdr ? "yes" : "no", swapchain->get_back_buffer_count());
  swapchain_known = true;
  if (!enabled.load(std::memory_order_relaxed)) return;
  if (!gpu_known && CompleteGpuFactsLocked()) WriteGpuLinesLocked();
  WriteKindF(LineKind::kNormal, "%s", swapchain_summary);
  LogNewModulesLocked();
}

// GPU device loss: every present while logging is on, GetDeviceRemovedReason on the native D3D12
// device (a cached result in the runtime, no GPU work). ReShade raises the present event before the
// real Present, so after a removal the game often presents once more and then ends; a sparser poll
// would miss it. Also called from destroy_device. The first failure writes the GPU loss report
// ending in one flushed "device removed" line; later calls stay quiet. The present path also keeps
// the game's device for the exception handler (GpuLossCatch).
inline void PollDeviceRemoved(reshade::api::device* device, bool from_present = true) {
  using namespace internal;
  if (!Enabled()) return;
  if (device == nullptr) return;
  if (device_removed_logged.load(std::memory_order_relaxed)) return;
  if (device->get_api() != reshade::api::device_api::d3d12) return;
  // The device the game presents with is its own, so it fills the GPU line when logging was turned
  // on after the stored device was lost. One relaxed load per present once it is known.
  if (!gpu_known_ready.load(std::memory_order_relaxed)) {
    const std::lock_guard lock(state_mutex);
    if (!gpu_known) {
      pending_device = device;
      if (CompleteGpuFactsLocked()) WriteGpuLinesLocked();
    }
  }
  auto* native = reinterpret_cast<ID3D12Device*>(device->get_native());
  if (native == nullptr) return;
  if (from_present) loss_device.store(native, std::memory_order_release);
  const HRESULT reason = native->GetDeviceRemovedReason();
  if (SUCCEEDED(reason)) return;
  if (device_removed_logged.exchange(true, std::memory_order_relaxed)) return;
  ReportGpuLoss(reason);
}

// At destroy_device: a removal that ends the session still gets its line, and the stored device is
// dropped before it is released.
inline void OnDestroyDevice(reshade::api::device* device) {
  using namespace internal;
  if (device == nullptr) return;
  PollDeviceRemoved(device, false);
  if (device->get_api() == reshade::api::device_api::d3d12) {
    ID3D12Device* native = reinterpret_cast<ID3D12Device*>(device->get_native());
    loss_device.compare_exchange_strong(native, nullptr, std::memory_order_acq_rel);
  }
  const std::lock_guard lock(state_mutex);
  if (pending_device == device) pending_device = nullptr;
}

// Settings, once per second from the present thread: every key=value after Start, then only the
// changes as "setting <Key>: <old> -> <new>". Buttons and text rows are skipped.
inline void LogSettings(const std::vector<renodx::utils::settings::Setting*>& settings) {
  using namespace internal;
  if (!Enabled()) return;
  static std::vector<float> previous;
  const bool dump = settings_need_dump.exchange(false, std::memory_order_relaxed) || previous.size() != settings.size();
  char value_text[96];
  if (dump) {
    previous.assign(settings.size(), std::numeric_limits<float>::quiet_NaN());
    char line[kMaxLineSize];
    size_t pos = Append(line, sizeof(line), 0, "settings:");
    for (size_t i = 0; i < settings.size(); ++i) {
      const auto* setting = settings[i];
      if (!IsLoggedSetting(setting)) continue;
      const float value = setting->GetValue();
      previous[i] = value;
      FormatSettingValue(*setting, value, false, value_text, sizeof(value_text));
      if (pos + setting->key.size() + std::strlen(value_text) + 2 > 240) {
        WriteKindF(LineKind::kNormal, "%s", line);
        pos = Append(line, sizeof(line), 0, "settings:");
      }
      pos = Append(line, sizeof(line), pos, " ");
      pos = Append(line, sizeof(line), pos, setting->key.c_str());
      pos = Append(line, sizeof(line), pos, "=");
      pos = Append(line, sizeof(line), pos, value_text);
    }
    WriteKindF(LineKind::kNormal, "%s", line);
    return;
  }
  char old_text[96];
  for (size_t i = 0; i < settings.size(); ++i) {
    const auto* setting = settings[i];
    if (!IsLoggedSetting(setting)) continue;
    const float value = setting->GetValue();
    if (std::memcmp(&value, &previous[i], sizeof(float)) == 0) continue;
    FormatSettingValue(*setting, previous[i], true, old_text, sizeof(old_text));
    FormatSettingValue(*setting, value, true, value_text, sizeof(value_text));
    WriteKindF(LineKind::kNormal, "setting %s: %s -> %s", setting->key.c_str(), old_text, value_text);
    previous[i] = value;
  }
}

#endif  // RENODX_CRIMSONDESERT_DEBUG_STANDALONE

}  // namespace renodx::games::crimsondesert::debug_log
