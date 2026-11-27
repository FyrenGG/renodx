#ifndef SRC_GAMES_CRIMSONDESERT_ENGINE_MIP_BIAS_HPP_
#define SRC_GAMES_CRIMSONDESERT_ENGINE_MIP_BIAS_HPP_

// Texture Sharpness row: the mip level bias of the game's material samplers with DLSS.
//
// Read in code (2.06.00): the frame setup computes the bias into a global float every frame. For
// upscaler method 4 (DLSS) it is max(floor, min(log2(render scale) + offset, 0)), with offset option 0x850793DA
// (-1.0) and floor option 0xE0458B65 (-1.0), both read from their descriptors every frame (2.06.00: floor read at RVA
// 0x040127FB, global written at 0x0401281F). Methods 5 to 7 use floor option 0x11318D34 (-2.0). With DLSS the -1.0
// floor always wins (log2(0.58) - 1 = -1.79), so the global stays at -1.0 at every DLSS mode.
// The renderer checks the global once a frame (kBiasReadPattern; RVA 0x03DB1C40 on 2.06.00) against the value it used
// last and rebuilds its two biased anisotropic samplers when it differs. So Corrected sets the DLSS floor to -2.0, the
// game's floor for its other upscalers: the engine then computes log2(scale) - 1 for whatever DLSS mode is set and
// makes the samplers with it itself. Vanilla puts the game's -1.0 back, which rebuilds them again.

#include <cmath>
#include <cstdint>
#include <cstring>
#include <format>
#include <limits>
#include <string>

#include "./memory.hpp"
#include "./options.hpp"

namespace renodx::games::crimsondesert::engine::mip_bias {

// Bound to the row: 0 = Vanilla, 1 = Corrected.
inline float corrected = 0.f;

inline constexpr float kCorrectedFloor = -2.0f;

namespace internal {

inline Option<float> dlss_floor("DLSS texture sharpness limit", 0xE0458B65u, -1.0f);

// mov rbx,rdx / mov rdi,rcx / vmovss xmm6,[bias] / mov ecx,9Ch: the per-frame sampler check reading the bias global.
inline constexpr char kBiasReadPattern[] = "48 8B DA 48 8B F9 C5 FA 10 35 ?? ?? ?? ?? B9 9C 00 00 00";
inline const float* bias_global = nullptr;

inline bool searched = false;
inline bool was_corrected = false;
inline int report_in = 0;  // presents until the bias global is logged after a change

inline void Find() {
  searched = true;
  dlss_floor.Bind();
  uint8_t* site = FindUnique("mip bias global (reader)", kBiasReadPattern);
  if (site == nullptr) return;
  const uint8_t* global = Rel32Target(site + 10);
  if (InImage(global, sizeof(float)) && !InCode(global, sizeof(float))) bias_global = reinterpret_cast<const float*>(global);
}

}  // namespace internal

// False when the option is not found on this game version (the row is greyed out then).
inline bool Available() { return !internal::searched || internal::dlss_floor.Bound(); }

// The bias the game computed last frame; not a number when the global was not found.
inline float BiasNow() {
  float value = std::numeric_limits<float>::quiet_NaN();
  if (internal::bias_global != nullptr) Peek(internal::bias_global, &value, sizeof(value));
  return value;
}

// One line for the engine's status lines.
inline std::string StatusLine() {
  const float bias = BiasNow();
  return std::isnan(bias) ? std::string("mip bias global: not found")
                          : std::format("mip bias global: {:.3f} (DLSS limit {:.1f})", bias, internal::dlss_floor.Get());
}

// Once per present. `game_values` is true under the Off profile.
inline void Tick(bool game_values) {
  if (!internal::searched) internal::Find();
  const bool want = corrected != 0.f && !game_values;
  if (want) {
    internal::dlss_floor.Set(kCorrectedFloor);
  } else {
    internal::dlss_floor.Restore();
  }
  if (want != internal::was_corrected) {
    internal::was_corrected = want;
    internal::report_in = 60;
  }
  if (internal::report_in > 0 && --internal::report_in == 0) Log(StatusLine());
}

}  // namespace renodx::games::crimsondesert::engine::mip_bias

#endif  // SRC_GAMES_CRIMSONDESERT_ENGINE_MIP_BIAS_HPP_
