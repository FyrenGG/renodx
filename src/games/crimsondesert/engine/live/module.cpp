// The test module a development build of the add-on reloads while the game runs (see ../live.hpp).
// Build and send it to the game with build.ps1 in this folder: a few seconds, no relaunch.
//
// Whatever is being tried is written into Tick below and taken out again once it has become a declared point or
// a row in the add-on. What is committed here is the empty frame.
//
// The module has its own copy of everything in the engine headers (its own points, its own list of options), apart
// from the add-on's. A point declared here is bound and switched here, and LiveUnload puts every one of them back
// before the add-on lets the module go.

#include <windows.h>

#include <format>

#include "../memory.hpp"
#include "../options.hpp"
#include "../settings.hpp"

namespace {

using namespace renodx::games::crimsondesert::engine;  // NOLINT(google-build-using-namespace)

// Once per present, on the present thread.
void Tick() {
  static ULONGLONG last = 0;
  const ULONGLONG now = GetTickCount64();
  if (now - last < 1000u) return;
  last = now;
  // Example, once a second:
  //   static Option<int32_t> bodies("characters per frame", 0x251F0577u, 30);
  //   if (bodies.Bind()) Log(std::format("live: the game ray traces up to {} bodies a frame", bodies.Get()));
}

}  // namespace

extern "C" __declspec(dllexport) void LiveTick() { Tick(); }

extern "C" __declspec(dllexport) void LiveUnload() { RestoreAll(); }
