#ifndef SRC_GAMES_CRIMSONDESERT_ENGINE_CULLING_HPP_
#define SRC_GAMES_CRIMSONDESERT_ENGINE_CULLING_HPP_

// What the game leaves undrawn because it judges it covered by something nearer.
//
// Distant Terrain Flash Fix. Before drawing, the game checks every object against a small depth pyramid of the
// scene and leaves out what lies behind it. As shipped, the renderer setting _buildHiZFromSDF makes it draw that
// pyramid from its signed distance volume, the low-detail model of the world it keeps for lighting. While the
// camera moves in play, that model lags behind the view for a few frames, far cliffs and terrain are judged covered
// although they are in sight, and they are left out: pieces of the distance flash dark. With the setting off the
// game builds the pyramid from the depth buffer of the frame it rendered last, which holds the real scene.
//
// Camera motion exposes the stale occluders. A stationary photo-mode view does not reproduce the flashing.
//
// The setting is written into the renderer's source struct like every other field (engine/settings.hpp), on every
// present while the row is on, because the game puts its own value back when graphics options are applied.

#include <cstdint>

#include "./settings.hpp"

namespace renodx::games::crimsondesert::engine::culling {

// Bound to the row.
inline float terrain_flash_fix = 1.f;

namespace internal {

inline settings::Field<uint8_t> depth_pyramid_from_volume("_buildHiZFromSDF", 0x1BF);

}  // namespace internal

// False when the game's renderer settings are not found on this game version (the row is greyed out then).
inline bool TerrainFlashFixAvailable() { return !settings::internal::looked || settings::internal::site != nullptr; }

// Once per present. `game_values` is true under the Off profile.
inline void Tick(bool game_values) {
  if (terrain_flash_fix != 0.f && !game_values) {
    internal::depth_pyramid_from_volume.Set(0);
  } else {
    internal::depth_pyramid_from_volume.Restore();
  }
}

}  // namespace renodx::games::crimsondesert::engine::culling

#endif  // SRC_GAMES_CRIMSONDESERT_ENGINE_CULLING_HPP_
