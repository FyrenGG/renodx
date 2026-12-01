#ifndef RENODX_LOCAL_LIGHT_COMMON_HLSL_
#define RENODX_LOCAL_LIGHT_COMMON_HLSL_

#include "../shared.h"

// ============================================================================
// Local Light Hue Correction — MB Space (Stockman-Sharp LMS + BT.2020)
// ============================================================================
// Corrects authored pink/red flame light colour toward warm orange/yellow via MacLeod-Boynton chromaticity rotation.
//
// Reference fire colours in MB space (precomputed from Stockman-Sharp LMS):
//   ~2000K blackbody → warm orange, low S (blue cone), high L/(L+M)
//   Pink/magenta    → elevated S, shifted r from white
//
// The correction rotates the MB hue direction from white toward a target
// warm-fire hue, preserving MB luminosity (weighted L+M) and modulating
// purity independently.
//
static const float2 FIRE_TARGET_MB_DIR = float2(0.91618f, -0.40076f);
//
// Applies MB hue rotation toward warm fire target + optional purity scaling.
//
// hue_strength: 0 = no hue change, 1 = fully rotate to fire target direction.
// purity_scale: 1 = unchanged, >1 = more saturated, <1 = desaturated.
// Input/output: BT.709 linear, scene-referred (HDR values > 1.0 OK).
float3 ApplyLocalLightHueCorrection(float3 color_bt709, float hue_strength, float purity_scale) {
  const float kEps = 1e-6f;
  const float kNearWhiteEps = 1e-14f;

  if (hue_strength <= 0.f && abs(purity_scale - 1.f) <= kEps) {
    return color_bt709;
  }

  // BT.709 → BT.2020 → Stockman-Sharp LMS
  float3 bt2020 = renodx::color::bt2020::from::BT709(color_bt709);
  float3 lms = renodx::color::lms::from::BT2020(bt2020);

  // Pre-correct gamut (pull any negatives into valid range)
  lms = renodx::color::gamut::GamutCompressLMSBoundBT2020(lms);

  float3 mb = renodx::color::macleod_boynton::from::LMS(lms);
  float2 white = renodx::color::macleod_boynton::from::D65XY();

  float2 color_offset = mb.xy - white;
  float color_dist_sq = dot(color_offset, color_offset);

  // Near-achromatic: nothing to rotate
  if (color_dist_sq <= kNearWhiteEps) {
    return color_bt709;
  }

  float color_radius = sqrt(color_dist_sq);
  float2 color_dir = color_offset * rsqrt(color_dist_sq);

  // Only flame-like colours take the correction. Red, orange, yellow and the pink and magenta the game gives some
  // flames lie within about 50 degrees of the fire direction in this space; purple lies near 86, green near 130, blue
  // and cyan near 165. The weight is full up to 37 degrees and eases out to zero at 102, so neighbouring colours never
  // jump apart (magenta at 49 degrees still takes 94%) and green, blue, cyan and cool white light keep their own hue
  // and saturation.
  float fire_window = smoothstep(-0.2f, 0.8f, dot(color_dir, FIRE_TARGET_MB_DIR));
  // Only clearly coloured light is flame light. Smoke, steam and dust share the particle layer with the flames, and
  // lit by the sun or a fire they sit close to white in this space (white, cream and brown smoke up to about 0.025
  // from white) while flame light starts near 0.04 and embers and flame sprites lie further out. The weight eases in
  // between those, so smoke keeps its own colour and flames take the full correction.
  fire_window *= smoothstep(0.025f, 0.045f, color_radius);
  if (fire_window <= 0.f) {
    return color_bt709;
  }

  // Hue rotation: blend current MB direction toward fire target direction
  float hue_blend = saturate(hue_strength) * fire_window;
  float2 blended_dir = lerp(color_dir, FIRE_TARGET_MB_DIR, hue_blend);
  float blended_len_sq = dot(blended_dir, blended_dir);
  if (blended_len_sq <= kNearWhiteEps) {
    blended_dir = color_dir;
  } else {
    blended_dir *= rsqrt(blended_len_sq);
  }

  // Reconstruct MB chromaticity at same radius (preserves purity distance)
  float final_radius = color_radius;

  // Optional purity scaling, under the same flame window as the hue
  if (abs(purity_scale - 1.f) > kEps) {
    final_radius *= lerp(1.f, max(purity_scale, 0.f), fire_window);
  }

  // Keep the hue: a colour pushed past what BT.709 can show is pulled back toward white along its own direction,
  // so raising the saturation deepens an orange flame instead of bending it toward red. At a fixed MB luminance each
  // BT.709 channel changes linearly with the distance from white, so the largest distance that keeps every channel
  // at or above zero is exact. The pull-back follows the flame weight, so it fades out with the correction.
  float3 rgb_white = renodx::color::bt709::from::LMS(renodx::color::lms::from::MacLeodBoynton(float3(white, mb.z)));
  float3 rgb_step =
      renodx::color::bt709::from::LMS(renodx::color::lms::from::MacLeodBoynton(float3(white + blended_dir, mb.z)))
      - rgb_white;
  float max_radius = final_radius;
  [unroll]
  for (int channel = 0; channel < 3; ++channel) {
    if (rgb_step[channel] < 0.f) {
      max_radius = min(max_radius, max(rgb_white[channel], 0.f) / -rgb_step[channel]);
    }
  }
  final_radius = lerp(final_radius, min(final_radius, max_radius), fire_window);

  return rgb_white + rgb_step * final_radius;
}

#endif  // RENODX_LOCAL_LIGHT_COMMON_HLSL_
