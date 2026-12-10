#ifndef SRC_CRIMSONDESERT_SKY_ATMOSPHERIC_SKY_DAWN_DUSK_COMMON_HLSLI_
#define SRC_CRIMSONDESERT_SKY_ATMOSPHERIC_SKY_DAWN_DUSK_COMMON_HLSLI_

#include "../shared.h"
#include "sky_weather_common.hlsli"
// [DAWN_DUSK] [NIGHT_SKY_ATTENUATION]

float DawnDuskFactor(float sunElevation) {
  if (DAWN_DUSK_IMPROVEMENTS == 0.f) return 0.f;

  float rise = smoothstep(-0.17f, 0.0f, sunElevation);
  float fall = 1.f - smoothstep(0.087f, 0.26f, sunElevation);
  return rise * fall;
}

// --- Night sky attenuation ---
// Full strength leaves 10% of night inscatter below about five degrees of sun elevation
// and returns to unity by ten degrees. Scale the reduction in exposure stops.
float NightSkyAttenuation(float sunElevation, float strengthScale = 1.f) {
  if (NIGHT_SKY_ATTENUATION == 0.f) return 1.f;
  uint reduction = (CUSTOM_FLAGS3_AS_UINT >> NIGHT_STRENGTH_SHIFT) & NIGHT_STRENGTH_MASK;
  float strength = (1.f - float(reduction) / 100.f) * strengthScale;
  float fullStrength = lerp(0.10f, 1.f, smoothstep(0.087f, 0.17f, sunElevation));
  return strength == 1.f ? fullStrength : pow(fullStrength, strength);
}

float NightProbeAttenuation(float sunElevation) {
  uint shift = (CUSTOM_FLAGS3_AS_UINT & CUSTOM_FLAGS3__NATIVE_HDR) != 0u
                   ? NIGHT_SKYLIGHT_HDR_SHIFT : NIGHT_SKYLIGHT_SDR_SHIFT;
  uint relief = (CUSTOM_FLAGS3_AS_UINT >> shift) & NIGHT_SKYLIGHT_MASK;
  return NightSkyAttenuation(sunElevation, 1.f - float(relief) / 500.f);
}

float MiePhaseBoostedG(float baseG, float dawnDuskFactor) {
  if (dawnDuskFactor == 0.f) return baseG;

  float boostStrength = 0.45f;
  float maxG = 0.98f;
  float boostedG = lerp(baseG, maxG, dawnDuskFactor * boostStrength);
  return min(boostedG, maxG);
}

// Inscatter colour bias — adds directional warm/cool distinction between
// the sun-facing and away-from-sun hemispheres. Base game scattering on
// east and west looks very similar; this adds hue differences at the
// horizon. Hues are picked from the spectral Rayleigh we added.
//
// When Custom Weather Editing is on, the weather system additionally
// shifts the warm tint from yellow toward orange. All colour math lives
// in sky_weather_common.hlsli (WeatherInscatterBias).
float3 InscatterColorBias(float viewSunDot, float dawnDuskFactor,
                          float3 extinctionRGB) {
  return WeatherInscatterBias(viewSunDot, dawnDuskFactor);
}

// Probe variant: attenuated weather LMS shift for the offscreen sky probe
// that feeds the GI cubemap. Prevents oversaturated indirect lighting.
float3 InscatterColorBiasProbe(float viewSunDot, float dawnDuskFactor,
                               float3 extinctionRGB) {
  return WeatherInscatterBiasProbe(viewSunDot, dawnDuskFactor);
}

// Adds directional bias into the L1 SH band along the sun direction,
// scaled by L0 so it tracks overall sky brightness. Taken from CP2077.
void SHDirectionalBias(float3 sunDir, float dawnDuskFactor, float3 L0,
                       out float3 biasR, out float3 biasG, out float3 biasB) {
  if (dawnDuskFactor == 0.f) {
    biasR = 0.f; biasG = 0.f; biasB = 0.f;
    return;
  }

  float shScale = 0.3253f;
  float elevBlend = saturate(sunDir.y * 4.f);
  float3 warmth = WeatherSHWarmth(elevBlend);

  float biasStrength = 0.35f;
  float magR = L0.x * biasStrength * dawnDuskFactor * warmth.x * shScale;
  float magG = L0.y * biasStrength * dawnDuskFactor * warmth.y * shScale;
  float magB = L0.z * biasStrength * dawnDuskFactor * warmth.z * shScale;

  biasR = sunDir * magR;
  biasG = sunDir * magG;
  biasB = sunDir * magB;
}

// Restores directional contrast to ambient since the sky probe is low res
// and inscatter gets heavily averaged at mip 4. Not a big deal with direct
// sun/moon lighting but during dawn/dusk it creates flat GI.
// INTENTIONALLY UNCALLED. This is the per-pixel form of the correction SHDirectionalBias (above,
// consumed by PrecomputeAmbient) applies at the source, in the SH coefficients
// themselves. Calling both would apply it twice, once in the probe reduction and again per pixel
// in the lighting pass. Kept as reference for the tuning it encodes; delete only if the SH-side
// approach is ever abandoned.
float3 DawnDuskAmbientBoost(float3 ambientRGB, float3 surfaceNormal,
                            float3 sunDir, float dawnDuskFactor,
                            float3 shL0) {
  if (dawnDuskFactor == 0.f) return ambientRGB;

  float nDotSun = dot(surfaceNormal, sunDir);
  float sunFacing = mad(nDotSun, 0.5f, 0.5f);

  float3 warm = WeatherAmbientWarmth();
  float3 cool = float3(0.94f, 1.00f, 1.06f);
  float3 tint = lerp(cool, warm, sunFacing);

  float directionalMul = lerp(0.7f, 1.3f, sunFacing);

  float boostStrength = 2.0f;
  float3 directionalAmbient = ambientRGB * directionalMul * tint;
  float3 boosted = lerp(ambientRGB, directionalAmbient, dawnDuskFactor * boostStrength);

  // Use luminance of L0 as a neutral reference so the floor doesnt inherit
  // the sky colour bias (tent interiors were becoming way too red otherwise)
  float shL0Lum = renodx::color::y::from::BT709(shL0);
  float floorFraction = 0.15f;
  float3 floorRGB = shL0Lum * floorFraction * dawnDuskFactor;

  boosted = max(boosted, floorRGB);

  return boosted;
}

#endif  // SRC_CRIMSONDESERT_SKY_ATMOSPHERIC_SKY_DAWN_DUSK_COMMON_HLSLI_
