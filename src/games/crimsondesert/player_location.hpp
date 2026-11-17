/*
 * Copyright (C) 2026 RenoDX contributors
 * SPDX-License-Identifier: MIT
 */

// Where the player stands, read from what the game itself keeps for its map. No hooks: the game's
// map window is found in memory by the name of its class (the game's code names its classes), and
// the window points at the player's own icon, which holds the player's place in the world.
//
// This file stands alone (Windows and the standard library only). It is used for one line in
// the support report, which says where the player was. The line it makes,
//
//   PT1:<game>:<x>,<y>,<z>
//
// can be pasted into the play tester add-on's Snapshots tab to be taken to that spot.
//
// Only reading is done. Every read is guarded and only pages in the game's working set are looked
// at. Nothing is believed on the strength of an offset alone:
//   - what the window points at has to be an icon of the map, by the name of its class;
//   - the place the icon holds has to be written down in many other places in the game's memory
//     too, as the place of the player is (the body, the camera's target, the things attached to
//     the player all keep it). This is looked for once, the first time a window is used.
// Where anything does not fit (another version of the game, no world loaded), there is simply no
// line.
//
// Tried and dropped as second witnesses in Crimson Desert: the map's fog (holds the player's place
// only once the map has been opened) and the actor the icon points at (not always pointed at).

#pragma once

#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#include <windows.h>

#include <psapi.h>

#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstring>
#include <functional>
#include <string>
#include <vector>

namespace player_location {

// What a game keeps: the classes of its map window and of an icon on it, as the compiler writes
// them (".?AVName@space@@"), where in the window the pointer to the player's own icon is, and
// where in an icon its place is (x, y, z).
struct Map {
  const char* game;   // as in the line
  const char* window_class;
  const char* icon_class;
  size_t icon_at, place_at;
};

// Crimson Desert 2.04. The same on three runs of the game, before the map was first opened too.
inline constexpr Map kCrimsonDesert = {"crimsondesert", ".?AVUIGamePlayControlRootWorldMap@uiCommonScript@pa@@",
                                       ".?AVUIGamePlayControlCommon_WorldMapIcon@uiCommonScript@pa@@", 0x5c8, 0xe0};

inline bool Read(uintptr_t at, void* out, size_t size) noexcept {
  __try {
    std::memcpy(out, reinterpret_cast<const void*>(at), size);
    return true;
  } __except (EXCEPTION_EXECUTE_HANDLER) {
    return false;
  }
}

// The table of virtual functions of a class named in the game's own code, or 0.
inline uintptr_t Table(const char* written) {
  const auto* base = reinterpret_cast<const uint8_t*>(GetModuleHandleW(nullptr));
  const auto* dos = reinterpret_cast<const IMAGE_DOS_HEADER*>(base);
  if (base == nullptr || dos->e_magic != IMAGE_DOS_SIGNATURE) return 0;
  const auto* nt = reinterpret_cast<const IMAGE_NT_HEADERS*>(base + dos->e_lfanew);
  if (nt->Signature != IMAGE_NT_SIGNATURE) return 0;
  struct Section {
    const uint8_t* begin;
    size_t size;
  };
  std::vector<Section> data;   // everything that is not code
  const IMAGE_SECTION_HEADER* section = IMAGE_FIRST_SECTION(nt);
  for (WORD i = 0; i < nt->FileHeader.NumberOfSections; ++i, ++section) {
    if ((section->Characteristics & IMAGE_SCN_MEM_EXECUTE) == 0) data.push_back({base + section->VirtualAddress, section->Misc.VirtualSize});
  }
  // The table that goes with a class's description: a locator names the description, and the
  // table is what follows the one pointer to the locator.
  const auto table_for = [&](uint32_t described) -> uintptr_t {
    for (const Section& s : data) {
      for (const uint8_t* p = s.begin + 12; p + 12 <= s.begin + s.size; p += 4) {
        uint32_t value;
        std::memcpy(&value, p, 4);
        if (value != described) continue;
        const uint8_t* locator = p - 12;
        uint32_t mark, part, self;
        std::memcpy(&mark, locator, 4), std::memcpy(&part, locator + 4, 4), std::memcpy(&self, locator + 20, 4);
        if (mark != 1 || part != 0 || self != static_cast<uint32_t>(locator - base)) continue;
        const auto wanted = reinterpret_cast<uintptr_t>(locator);
        for (const Section& t : data) {
          for (const uint8_t* q = t.begin; q + 16 <= t.begin + t.size; q += 8) {
            uintptr_t there;
            std::memcpy(&there, q, 8);
            if (there == wanted) return reinterpret_cast<uintptr_t>(q + 8);
          }
        }
      }
    }
    return 0;
  };
  // The name can be written in the code more than once (as plain text too): every place it is
  // written is tried, the name sitting 16 bytes into a class's description.
  const std::string needle(written, std::strlen(written) + 1);   // with its closing zero
  const std::boyer_moore_horspool_searcher searcher(needle.begin(), needle.end());
  for (const Section& s : data) {
    if (s.size < needle.size()) continue;
    const char* begin = reinterpret_cast<const char*>(s.begin);
    const char* end = begin + s.size;
    for (const char* at = begin; (at = std::search(at, end, searcher)) != end; ++at) {
      const auto offset = static_cast<size_t>(reinterpret_cast<const uint8_t*>(at) - base);
      if (offset < 0x10) continue;
      if (const uintptr_t table = table_for(static_cast<uint32_t>(offset - 0x10)); table != 0) return table;
    }
  }
  return 0;
}

// What is looked for in one pass through the game's memory: where a pointer is written, or how
// often a place is. Plain data, for the guarded reads.
struct Search {
  uintptr_t pointer;        // 0: none
  uintptr_t found[16];
  size_t pointers;
  bool place;               // is a place counted
  float x, y, z;
  size_t places;
};

inline void LookIn(const uint8_t* begin, size_t size, Search* search) noexcept {
  __try {
    if (search->pointer != 0) {
      const auto* p = reinterpret_cast<const uintptr_t*>(begin);
      for (const uintptr_t* stop = p + size / sizeof(uintptr_t); p < stop; ++p) {
        if (*p == search->pointer && search->pointers < 16) search->found[search->pointers++] = reinterpret_cast<uintptr_t>(p);
      }
    }
    if (search->place) {
      const auto* f = reinterpret_cast<const float*>(begin);
      const size_t count = size / sizeof(float);
      const float x0 = search->x - 0.5f, x1 = search->x + 0.5f;
      for (size_t k = 0; k + 2 < count; ++k) {
        const float a = f[k];
        if (!(a >= x0 && a <= x1)) continue;
        if (std::fabs(f[k + 2] - search->z) <= 0.5f && std::fabs(f[k + 1] - search->y) <= 3.0f) search->places += 1;
      }
    }
  } __except (EXCEPTION_EXECUTE_HANDLER) {
  }
}

// One pass through the game's own writable memory that is in its working set, the calling
// thread's stack left out (what is looked for lies on it).
inline void Look(Search* search) {
  SYSTEM_INFO info;
  GetSystemInfo(&info);
  ULONG_PTR stack_low = 0, stack_high = 0;
  GetCurrentThreadStackLimits(&stack_low, &stack_high);
  const size_t page = info.dwPageSize;
  std::vector<PSAPI_WORKING_SET_EX_INFORMATION> pages(4096);
  const HANDLE process = GetCurrentProcess();
  const auto* at = static_cast<const uint8_t*>(info.lpMinimumApplicationAddress);
  const auto* end = static_cast<const uint8_t*>(info.lpMaximumApplicationAddress);
  MEMORY_BASIC_INFORMATION m;
  while (at < end && VirtualQuery(at, &m, sizeof(m)) == sizeof(m)) {
    const auto* region = static_cast<const uint8_t*>(m.BaseAddress);
    const bool own_stack = reinterpret_cast<ULONG_PTR>(region) < stack_high && reinterpret_cast<ULONG_PTR>(region) + m.RegionSize > stack_low;
    if (m.State == MEM_COMMIT && m.Type == MEM_PRIVATE && (m.Protect == PAGE_READWRITE || m.Protect == PAGE_EXECUTE_READWRITE) && !own_stack) {
      for (size_t done = 0; done < m.RegionSize;) {
        const size_t count = (std::min)(pages.size(), (m.RegionSize - done) / page);
        if (count == 0) break;
        for (size_t i = 0; i < count; ++i) pages[i].VirtualAddress = const_cast<uint8_t*>(region + done + i * page);
        if (!QueryWorkingSetEx(process, pages.data(), static_cast<DWORD>(count * sizeof(pages[0])))) break;
        size_t run = 0;
        for (size_t i = 0; i <= count; ++i) {
          const bool in = i < count && pages[i].VirtualAttributes.Valid;
          if (in) {
            run += 1;
          } else if (run != 0) {
            LookIn(region + done + (i - run) * page, run * page, search);
            run = 0;
          }
        }
        done += count * page;
      }
    }
    at = region + m.RegionSize;
  }
}

// The place the player's own icon holds, as a window of the map has it: the window has to point
// at an icon, by its class.
inline bool PlaceIn(uintptr_t window, uintptr_t icon_table, const Map& map, float place[3]) {
  uintptr_t icon = 0, begins = 0;
  if (!Read(window + map.icon_at, &icon, sizeof(icon)) || icon < 0x10000) return false;
  if (!Read(icon, &begins, sizeof(begins)) || begins != icon_table) return false;
  if (!Read(icon + map.place_at, place, sizeof(float) * 3)) return false;
  for (int i = 0; i < 3; ++i) {
    if (!std::isfinite(place[i]) || std::fabs(place[i]) > 1e6f) return false;
  }
  return std::fabs(place[0]) + std::fabs(place[2]) > 1.0f;   // not an icon that holds nothing yet
}

// The player's place. The first call in a run of the game looks through the game's memory twice
// (for the map's window, then for how often the place it gives is written down elsewhere: about
// a second in all); after that it is three reads. False where the game keeps nothing that fits.
inline bool Place(const Map& map, float place[3]) {
  static uintptr_t window_table = 0, icon_table = 0, window = 0;
  static bool looked = false;
  if (!looked) looked = true, window_table = Table(map.window_class), icon_table = Table(map.icon_class);
  if (window_table == 0 || icon_table == 0) return false;
  if (window != 0) {   // a window that was believed before
    uintptr_t begins = 0;
    if (Read(window, &begins, sizeof(begins)) && begins == window_table && PlaceIn(window, icon_table, map, place)) return true;
    window = 0;        // gone, or made anew: looked for again
  }
  Search windows = {};
  windows.pointer = window_table;
  Look(&windows);
  for (size_t i = 0; i < windows.pointers; ++i) {
    if (!PlaceIn(windows.found[i], icon_table, map, place)) continue;
    Search copies = {};
    copies.place = true, copies.x = place[0], copies.y = place[1], copies.z = place[2];
    Look(&copies);
    if (copies.places < 12) continue;   // nothing else says the player is there: not believed
    window = windows.found[i];
    return true;
  }
  return false;
}

// A place as the report line writes it.
inline std::string Format(const Map& map, const float place[3]) {
  char text[120];
  std::snprintf(text, sizeof(text), "PT1:%s:%.2f,%.2f,%.2f", map.game, place[0], place[1], place[2]);
  return text;
}

// The line for a report, or nothing.
inline std::string Line(const Map& map = kCrimsonDesert) {
  float place[3];
  if (!Place(map, place)) return {};
  return Format(map, place);
}

}  // namespace player_location
