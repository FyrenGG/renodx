#ifndef SRC_GAMES_CRIMSONDESERT_ENGINE_PERFORMANCE_HPP_
#define SRC_GAMES_CRIMSONDESERT_ENGINE_PERFORMANCE_HPP_

// Rows of the Performance section that are renderer settings of the game's own (engine/settings.hpp).
//
// Sun Shadow Map Passes: _useShadowViewInstancing 1 -> 0. The game draws both per-frame sun shadow maps in one
// instanced pass; with the switch off it draws them one after the other. Measured on 2.05.01 at the Demeniss rooftop
// (2x frame generation, presents a second, four rounds in one launch): V2 shadow rows 72.37 -> 72.72,
// Max (reach 250 m) 69.5 -> 70.5 in one pair. Photo mode captures with the switch on and off match within the noise.
//
// The pass scheduling switch applies only to the sun shadow maps.
//
// Written into the renderer's source struct on every present while the row asks for it (the
// game puts its own value back when graphics options are applied), and back to the game's value at 1 (Vanilla) and under
// the Off profile.

#include <cstdint>

#include "./settings.hpp"

namespace renodx::games::crimsondesert::engine::performance {

// Bound to the row: 0 = 1 pass (Vanilla), 1 = 2 passes. Measured on 2.06.00 (Demeniss rooftop and dense
// forest, photo-mode pairs against same-state repeats): +0.3% at Shadow Map Reach 60 and +2.3% at 250, within the
// picture noise.
inline float split_shadow_maps = 0.f;

namespace internal {

inline settings::Field<uint8_t> shadow_view_instancing("_useShadowViewInstancing", 0xA1);

}  // namespace internal

// False when the game's renderer settings are not found on this game version (the row is greyed out then).
inline bool Available() { return !settings::internal::looked || settings::internal::site != nullptr; }

// Once per present. `game_values` is true under the Off profile.
inline void Tick(bool game_values) {
  if (split_shadow_maps != 0.f && !game_values) {
    internal::shadow_view_instancing.Set(0);
  } else {
    internal::shadow_view_instancing.Restore();
  }
}

}  // namespace renodx::games::crimsondesert::engine::performance

#endif  // SRC_GAMES_CRIMSONDESERT_ENGINE_PERFORMANCE_HPP_
