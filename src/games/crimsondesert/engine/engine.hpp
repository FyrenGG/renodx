#ifndef SRC_GAMES_CRIMSONDESERT_ENGINE_ENGINE_HPP_
#define SRC_GAMES_CRIMSONDESERT_ENGINE_ENGINE_HPP_

// The engine side of the add-on in two calls: Tick once per present, Unload when the add-on goes.
// One header per feature area holds the points and what the rows do with them; README.md says how to add one.

// 1 builds the development tools in: the hidden test rows (set through the control file), the probe that reads the
// game's own count of ray traced bodies (probe.hpp), the detail distance rows (world.hpp) and the row that writes
// one renderer settings field by offset (settings.hpp), the live test file renodx-engine.txt (console.hpp) and the
// options written once at launch (launch.hpp, called by the add-on when the graphics device is made).
// 0 for anything that goes to players.
#define RENODX_CRIMSONDESERT_DEV_TOOLS 0

#include "./memory.hpp"
#include "./options.hpp"
#include "./settings.hpp"
#include "./culling.hpp"
#include "./performance.hpp"
#include "./shadows.hpp"
#include "./mip_bias.hpp"
#if RENODX_CRIMSONDESERT_DEV_TOOLS
#include "./console.hpp"
#include "./launch.hpp"
#include "./live.hpp"
#include "./probe.hpp"
#include "./world.hpp"
#endif

namespace renodx::games::crimsondesert::engine {

// `game_values` is true under the Off profile: everything is as the game ships it.
inline void Tick(bool game_values) {
  shadows::Tick(game_values);
  culling::Tick(game_values);
  performance::Tick(game_values);
  mip_bias::Tick(game_values);
#if RENODX_CRIMSONDESERT_DEV_TOOLS
  world::Tick(game_values);
  probe::Tick();
  settings::dev::Tick(game_values);
  console::Tick(game_values);
  live::Tick(game_values);
#endif
  // One report once the game's renderer is up (its settings are the last thing that can be found), or after ten
  // seconds without one.
  static bool reported = false;
  static ULONGLONG first_tick = GetTickCount64();
  if (!reported && (settings::Source() != nullptr || GetTickCount64() - first_tick > 10000u)) {
    reported = true;
    Report();
#if RENODX_CRIMSONDESERT_DEV_TOOLS
    settings::dev::LogShadowFields();
#endif
  }
}

inline void Unload() {
#if RENODX_CRIMSONDESERT_DEV_TOOLS
  settings::dev::Undo();
  console::UndoLaunch();
  live::Unload();
#endif
  RestoreAll();
}

}  // namespace renodx::games::crimsondesert::engine

#endif  // SRC_GAMES_CRIMSONDESERT_ENGINE_ENGINE_HPP_
