#ifndef SRC_GAMES_CRIMSONDESERT_ENGINE_LAUNCH_HPP_
#define SRC_GAMES_CRIMSONDESERT_ENGINE_LAUNCH_HPP_

// DEV BUILD ONLY, until a row is made of it. Game options the game reads once while it starts: they cannot be
// switched while the game runs, so the add-on writes them when the graphics device is made, before the game creates
// what they size. The value comes from a hidden row saved in ReShade.ini and is read at the next launch.
//
// Character buffer scale: one option (default 1) multiplies the size of every buffer the game keeps for animated
// meshes: skinning matrices and their per-frame copies (scale x 102400), animation matrices (scale x 24576), the
// link table from mesh parts to objects (scale x 65535) and more. Kept as a trial for scenes with far more people
// than the game ships with; costs video memory, not measured yet. The dark boxes around ray traced bodies in such
// scenes were NOT one of these buffers: see the box fix in shadows.hpp.

#include <algorithm>
#include <cstdint>

#include "./memory.hpp"
#include "./options.hpp"

namespace renodx::games::crimsondesert::engine::launch {

// Bound to the hidden row; only what the add-on read at launch is applied.
inline float dev_character_buffer_scale = 1.f;

namespace internal {

inline Option<int32_t> character_buffer_scale("character buffer scale", 0xD0F7F5C9u, 1);

}  // namespace internal

// Called once, when the graphics device is made. `scale` is the row's value as saved before this launch.
inline void Apply(float scale) {
  const int32_t wanted = std::clamp(static_cast<int32_t>(scale + 0.5f), 1, 4);
  if (wanted == 1) {
    Log("launch: character buffer scale left at the game's 1");
    return;
  }
  if (internal::character_buffer_scale.Bind()) internal::character_buffer_scale.Set(wanted);
  // The list of options was read early here; the rows look again at their first tick, when the game has
  // registered all of them.
  options_internal::searched = false;
  options_internal::descriptors.clear();
}

// What this launch runs with, for the log and the probe line.
inline int32_t CharacterBufferScale() { return internal::character_buffer_scale.Get(); }

}  // namespace renodx::games::crimsondesert::engine::launch

#endif  // SRC_GAMES_CRIMSONDESERT_ENGINE_LAUNCH_HPP_
