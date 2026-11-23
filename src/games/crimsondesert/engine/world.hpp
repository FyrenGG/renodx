#ifndef SRC_GAMES_CRIMSONDESERT_ENGINE_WORLD_HPP_
#define SRC_GAMES_CRIMSONDESERT_ENGINE_WORLD_HPP_

// DEV BUILD ONLY. The game's two detail distance options, to measure whether the ray tracing scene (which holds only
// objects the game has loaded in full) reaches further when they are raised:
//   detail distance    float, 30 in the game: how far objects keep their detailed meshes;
//   building distance  float, 0.25 in the game: the same for buildings and large objects, as a factor.
// Hidden rows DevDetailDistance and DevBuildingDistance; -1 leaves the game's value.

#include "./options.hpp"

namespace renodx::games::crimsondesert::engine::world {

inline float dev_detail_distance = -1.f;
inline float dev_building_distance = -1.f;

namespace internal {

inline bool searched = false;
inline Option<float> detail_distance("detail distance", 0x0CB4D35Fu, 30.0f);
inline Option<float> building_distance("building distance", 0xB37A80EBu, 0.25f);

}  // namespace internal

// Once per present. `game_values` is true under the Off profile.
inline void Tick(bool game_values) {
  if (!internal::searched) {
    internal::searched = true;
    internal::detail_distance.Bind();
    internal::building_distance.Bind();
  }
  if (dev_detail_distance > 0.f && !game_values) {
    internal::detail_distance.Set(dev_detail_distance);
  } else {
    internal::detail_distance.Restore();
  }
  if (dev_building_distance > 0.f && !game_values) {
    internal::building_distance.Set(dev_building_distance);
  } else {
    internal::building_distance.Restore();
  }
}

}  // namespace renodx::games::crimsondesert::engine::world

#endif  // SRC_GAMES_CRIMSONDESERT_ENGINE_WORLD_HPP_
