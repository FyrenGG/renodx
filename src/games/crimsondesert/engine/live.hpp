#ifndef SRC_GAMES_CRIMSONDESERT_ENGINE_LIVE_HPP_
#define SRC_GAMES_CRIMSONDESERT_ENGINE_LIVE_HPP_

// DEV TOOLS: test code swapped while the game runs.
//
// renodx-engine-live.dll next to the game's exe is a small module built from live/module.cpp (live/build.ps1, a few
// seconds). The add-on loads it, calls its LiveTick once per present, and loads it again whenever the file changes:
// a new probe or a new patch runs in the game that is already open, with no relaunch.
//
// The file itself is never loaded: it is copied to the temp folder first, so the next build can overwrite it.
// Before a module goes, its LiveUnload puts back every byte of game code it changed. The module stays in memory
// for a few seconds after that, because a game thread may still be inside one of its functions.

#include <windows.h>

#include <format>
#include <string>
#include <vector>

#include "./memory.hpp"

namespace renodx::games::crimsondesert::engine::live {

namespace internal {

struct Loaded {
  HMODULE module = nullptr;
  void (*tick)() = nullptr;
  void (*unload)() = nullptr;
  std::wstring copy;
  int presents_left = 0;  // for a retired module: presents until it is freed
};

inline Loaded current;
inline std::vector<Loaded> retired;
inline FILETIME seen = {};
inline bool seen_any = false;
inline ULONGLONG last_poll = 0;
inline int loads = 0;

inline std::wstring Source() {
  wchar_t buffer[MAX_PATH] = {};
  const DWORD length = GetModuleFileNameW(nullptr, buffer, MAX_PATH);
  std::wstring path(buffer, length);
  const size_t slash = path.find_last_of(L"\\/");
  return (slash == std::wstring::npos ? std::wstring() : path.substr(0, slash + 1)) + L"renodx-engine-live.dll";
}

inline void Retire() {
  if (current.module == nullptr) return;
  if (current.unload != nullptr) current.unload();
  current.presents_left = 300;
  retired.push_back(current);
  current = {};
  Log("live: module told to put its changes back; it is freed in a few seconds");
}

inline void Load() {
  wchar_t temp[MAX_PATH] = {};
  if (GetTempPathW(MAX_PATH, temp) == 0) return;
  const std::wstring copy = std::format(L"{}renodx-engine-live-{}-{}.dll", std::wstring(temp), GetCurrentProcessId(), ++loads);
  if (CopyFileW(Source().c_str(), copy.c_str(), FALSE) == 0) {
    Log("live: the module file could not be copied (still being written?); trying again in a second");
    seen = {};
    return;
  }
  const HMODULE module = LoadLibraryW(copy.c_str());
  if (module == nullptr) {
    Log(std::format("live: the module could not be loaded (error {})", GetLastError()));
    DeleteFileW(copy.c_str());
    return;
  }
  current.module = module;
  current.copy = copy;
  current.tick = reinterpret_cast<void (*)()>(GetProcAddress(module, "LiveTick"));
  current.unload = reinterpret_cast<void (*)()>(GetProcAddress(module, "LiveUnload"));
  Log(std::format("live: module {} loaded{}", loads, current.tick == nullptr ? ", but it has no LiveTick" : ""));
}

}  // namespace internal

// Once per present.
inline void Tick(bool game_values) {
  for (auto it = internal::retired.begin(); it != internal::retired.end();) {
    if (--it->presents_left > 0) {
      ++it;
      continue;
    }
    FreeLibrary(it->module);
    DeleteFileW(it->copy.c_str());
    it = internal::retired.erase(it);
  }
  const ULONGLONG now = GetTickCount64();
  if (now - internal::last_poll >= 1000u) {
    internal::last_poll = now;
    WIN32_FILE_ATTRIBUTE_DATA info = {};
    const bool there = !game_values && GetFileAttributesExW(internal::Source().c_str(), GetFileExInfoStandard, &info) != 0;
    const bool changed = there != internal::seen_any || (there && CompareFileTime(&info.ftLastWriteTime, &internal::seen) != 0);
    if (changed) {
      internal::seen_any = there;
      internal::seen = info.ftLastWriteTime;
      internal::Retire();
      if (there) internal::Load();
    }
  }
  if (internal::current.tick != nullptr) internal::current.tick();
}

// At unload of the add-on. The module is freed at once: nothing of the add-on runs after this either.
inline void Unload() {
  internal::Retire();
  for (internal::Loaded& old : internal::retired) {
    FreeLibrary(old.module);
    DeleteFileW(old.copy.c_str());
  }
  internal::retired.clear();
}

}  // namespace renodx::games::crimsondesert::engine::live

#endif  // SRC_GAMES_CRIMSONDESERT_ENGINE_LIVE_HPP_
