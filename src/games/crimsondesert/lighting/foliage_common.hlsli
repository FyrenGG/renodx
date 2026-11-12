#ifndef FOLIAGE_COMMON_HLSLI
#define FOLIAGE_COMMON_HLSLI

#include "../shared.h"
#include "../sky-atmospheric/sky_dawn_dusk_common.hlsli"

// ============================================================================
// Color correction constants
// ============================================================================

static const float FC_HUE_CENTER         = 2.094f;  // 120 deg — green hue gate center
static const float FC_HUE_HALF_WIDTH     = 0.698f;  // 40 deg each side (80-160 deg)
static const float FC_HUE_EDGE           = 0.175f;  // 10 deg smoothstep transition
static const float FC_CHROMA_LOW         = 0.02f;   // OkLab chroma gate low
static const float FC_CHROMA_HIGH        = 0.06f;   // OkLab chroma gate high
static const float FC_GREEN_EXCESS_MIN   = 0.05f;   // green excess below this = no correction
static const float FC_SHADOW_DESAT_SCALE = 0.3f;    // shadow desat relative to sunlit
static const float FC_SHADOW_COOL_SHIFT  = -0.015f; // cool shift on b axis for shadowed foliage
static const float FC_SUN_ELEV_LOW       = 0.05f;   // sun elevation where correction begins
static const float FC_SUN_ELEV_HIGH      = 0.5f;    // sun elevation where correction is full
static const float FC_ATMOS_WARM_THR     = 0.7f;    // G/R ratio below which correction < 30%
static const float FC_GATE_EPSILON       = 0.01f;   // gate threshold for early-out
static const float FC_CHROMA_KNEE        = 0.08f;   // OkLab chroma below which extra desat is zero
static const float FC_CHROMA_FULL        = 0.16f;   // OkLab chroma at which extra desat is maximum
static const float FC_L_KNEE             = 0.45f;   // OkLab L below which no lightness reduction
static const float FC_L_FULL             = 0.75f;   // OkLab L at which lightness reduction is maximum
static const float FC_PULL_SLOPE_FLOOR   = 0.5f;    // least slope of the chroma and lightness pull-downs

// ============================================================================
// Transmission constants
// ============================================================================

static const float  FT_DISTORTION      = 0.3f;    // how far the surface normal bends the light direction
static const float  FT_POWER           = 2.f;     // width of the forward lobe around the line through the light
static const float  FT_TRANSMITTANCE   = 0.5f;    // share of the arriving light a thin leaf passes on
static const float3 FT_SUBSURFACE_TINT = float3(0.85f, 1.f, 0.55f);  // chlorophyll passes 550-600 nm best
static const float  FT_INV_PI          = 0.31830987f;
static const float  FT_GAME_BACK_SLOPE = 0.23190688f;  // the game's own foliage back-light slope

// ============================================================================
// Colour self gating
// ----------------------------------------------------------------------------
// Returns combined gate factor [0,1]. Near zero for non green foliage
// (desert scrub, dead grass, autumn, snow-dusted pines).
// Uses green excess ratio + OkLab hue angle + OkLab chroma.
// ============================================================================

float FoliageColorGate(float3 baseColor, float3 oklab) {
  float greenExcess = saturate((baseColor.y - max(baseColor.x, baseColor.z))
                               / max(baseColor.y, 1e-5f));
  if (greenExcess < FC_GREEN_EXCESS_MIN) return 0.f;

  float hue    = atan2(oklab.z, oklab.y);
  float chroma = sqrt(oklab.y * oklab.y + oklab.z * oklab.z);

  // Hue gate: smoothstep window 80-160 deg with 10 deg transition
  float hueDist = abs(hue - FC_HUE_CENTER);
  hueDist = min(hueDist, 6.28318530718f - hueDist);
  float hueGate = 1.f - smoothstep(FC_HUE_HALF_WIDTH - FC_HUE_EDGE,
                                    FC_HUE_HALF_WIDTH + FC_HUE_EDGE,
                                    hueDist);

  float chromaGate = smoothstep(FC_CHROMA_LOW, FC_CHROMA_HIGH, chroma);

  return greenExcess * hueGate * chromaGate;
}

// ============================================================================
// Sun elevation factor
// ----------------------------------------------------------------------------
// Maximum at midday and zero at night + reduced during golden hour since
// warm light naturally desaturates green reflectance.
// ============================================================================

float FoliageSunFactor(float sunElevation) {
  if (sunElevation <= 0.f) return 0.f;

  float sunFactor = smoothstep(FC_SUN_ELEV_LOW, FC_SUN_ELEV_HIGH, sunElevation);
  float dawnDusk  = DawnDuskFactor(sunElevation);
  sunFactor *= (1.f - dawnDusk * 0.7f);

  return sunFactor;
}

// ============================================================================
// Atmospheric warmth factor
// ----------------------------------------------------------------------------
// Near 1.0 for neutral midday light, drops for warm low-sun light
// based on green/red transmittance ratio.
// ============================================================================

float FoliageAtmosphericFactor(float3 atmosTransmittance) {
  float gOverR = atmosTransmittance.y / max(atmosTransmittance.x, 1e-5f);
  return smoothstep(FC_ATMOS_WARM_THR, 1.f, gOverR);
}

// ============================================================================
// Pull-down shoulder
// ----------------------------------------------------------------------------
// Returns how much to take off a value that is x above its knee. Near the knee
// it grows like x^2 / (2h) times (1 - floorSlope), the same start as the
// smoothstep pull-downs it replaces; further up its own slope stays below
// 1 - floorSlope, so the result keeps rising with its input and never reaches
// zero. h is where the easing happens.
// ============================================================================

float FoliagePullDown(float x, float h, float floorSlope) {
  float shoulder = floorSlope * x + (1.f - floorSlope) * h * (1.f - exp(-x / h));
  return x - shoulder;
}

// ============================================================================
// Dynamic foliage colour correction (OkLab)
// ----------------------------------------------------------------------------
// Self gates based on pixel color, sun elevation, shadow state, and
// atmospheric transmittance. Only affects saturated greens in the
// 80-160 deg hue range — desert, autumn, and snowy foliage pass through.
//
//   baseColor          — unpacked GBuffer albedo
//   sunDir             — _sunDirection.xyz
//   shadowVis          — shadow visibility [0,1]
//   atmosTransmittance — per-pixel RGB transmittance
// ============================================================================

float3 FoliageColorCorrect(float3 baseColor, float3 sunDir,
                           float shadowVis, float3 atmosTransmittance) {
  float3 oklab = renodx::color::oklab::from::BT709(baseColor);

  float colorGate = FoliageColorGate(baseColor, oklab);
  if (colorGate < FC_GATE_EPSILON) return baseColor;

  float sunFactor   = FoliageSunFactor(sunDir.y);
  float atmosFactor = FoliageAtmosphericFactor(atmosTransmittance);
  float strength    = colorGate * sunFactor * atmosFactor * FOLIAGE_CORRECTION_STRENGTH;
  if (strength < FC_GATE_EPSILON) return baseColor;

  // --- Base desaturation (shadow aware) ---
  float sunDesat    = FOLIAGE_DESAT_STRENGTH * strength;
  float shadowDesat = FC_SHADOW_DESAT_SCALE * FOLIAGE_DESAT_STRENGTH * strength;
  float desat       = lerp(shadowDesat, sunDesat, shadowVis);

  // --- Chroma proportional extra desaturation ---
  // Neon grass in direct sunlight gets an additional chroma reduction above
  // FC_CHROMA_KNEE. Taking chroma * gain * smoothstep off grew faster than the
  // chroma itself, so stronger greens (cabbage hearts, young leaves) came out
  // fully grey. The pull-down keeps the same start and stays monotonic, and
  // never takes more than that old form's maximum.
  float chroma    = sqrt(oklab.y * oklab.y + oklab.z * oklab.z);
  float extraGain = FOLIAGE_CHROMA_EXTRA_DESAT * strength * shadowVis;
  float chromaOut = chroma * (1.f - desat);
  float chromaX   = chroma - FC_CHROMA_KNEE;
  if (chromaX > 0.f && extraGain > 0.f) {
    float width = FC_CHROMA_FULL - FC_CHROMA_KNEE;
    float h = (1.f - desat) * (1.f - FC_PULL_SLOPE_FLOOR) * width * width / (6.f * FC_CHROMA_KNEE * extraGain);
    chromaOut -= min((1.f - desat) * FoliagePullDown(chromaX, h, FC_PULL_SLOPE_FLOOR), chroma * extraGain);
  }
  float chromaScale = chromaOut / max(chroma, 1e-6f);

  oklab.y *= chromaScale;
  oklab.z *= chromaScale;

  float hueRot = lerp(0.f, FOLIAGE_HUE_SHIFT * sunFactor, shadowVis) * strength;
  float cr = cos(hueRot);
  float sr = sin(hueRot);
  float a  = cr * oklab.y - sr * oklab.z;
  float b  = sr * oklab.y + cr * oklab.z;
  oklab.y  = a;
  oklab.z  = b;

  oklab.z += lerp(FC_SHADOW_COOL_SHIFT * strength, 0.f, shadowVis);

  // --- Lightness reduction (luminance proportional, shadow-aware) ---
  // Bright sunlit foliage gets pulled down more than dark foliage, by at most
  // lAmount. The smoothstep form took up to lAmount off within 0.3 of the knee,
  // so past about L 0.5 a brighter input came out darker, down to black on
  // bright greens. Same pull-down as the chroma above.
  float lAmount = lerp(FC_SHADOW_DESAT_SCALE, 1.f, shadowVis) * FOLIAGE_L_REDUCTION * strength;
  float lightX  = oklab.x - FC_L_KNEE;
  if (lightX > 0.f && lAmount > 0.f) {
    float width = FC_L_FULL - FC_L_KNEE;
    float h = (1.f - FC_PULL_SLOPE_FLOOR) * width * width / (6.f * lAmount);
    oklab.x -= min(FoliagePullDown(lightX, h, FC_PULL_SLOPE_FLOOR), lAmount);
  }

  float3 corrected = renodx::color::bt709::from::OkLab(oklab);
  return max(0.f, corrected);
}

// ============================================================================
// Thin foliage transmission
// ----------------------------------------------------------------------------
// Thin leaves and grass blades pass part of the light that reaches their
// lit side through to the other side, scattered mostly onward along the
// light's path. Seen against a low sun or the moon they glow; seen with the
// light beside or behind the viewer they do not.
//
// The lobe is the view dependent thin translucency of Barre-Brisebois and
// Bouchard (GDC 2011): the light direction is bent slightly by the normal and
// the view's alignment with the line through the light is raised to a power.
// The game already lights foliage from behind with a term that ignores the
// view, max(0, 0.3 - N.L) * FT_GAME_BACK_SLOPE. The result is capped so that
// term, the front Lambert lobe and this lobe together stay at or below 1/pi,
// the response of a white surface facing the light: a back-lit leaf is never
// brighter than the same leaf turned to face the light.
//
// Returns light in the units of the game's direct diffuse sum, before the
// surface colour is applied (the caller's sum is multiplied by it later).
//   V           surface to camera, unit length
//   L           surface to the sun or moon, unit length
//   N           the normal the game's N.L uses
//   NdotL       the game's N.L for this light
//   shadowColor g_sceneShadowColor RGB: how much of the light reaches here
//   lightColor  the sun or moon colour the game lights the surface with
// ============================================================================

float3 FoliageTransmission(float3 V, float3 L, float3 N, float NdotL,
                           float3 shadowColor, float3 lightColor) {
  float3 throughDir = -normalize(L + N * FT_DISTORTION);
  float  lobe       = pow(saturate(dot(V, throughDir)), FT_POWER);

  float gameBack = max(0.f, 0.3f - NdotL) * FT_GAME_BACK_SLOPE;
  float front    = saturate(NdotL) * FT_INV_PI;
  float headroom = max(0.f, FT_INV_PI - front - gameBack);

  float amount = min(FT_TRANSMITTANCE * FT_INV_PI * lobe, headroom);
  return amount * FT_SUBSURFACE_TINT * max(0.f, shadowColor) * max(0.f, lightColor);
}

// ============================================================================
// Selective Colour Adjustment
// ----------------------------------------------------------------------------
//   Yellows:       Yellow = +1.0  (deepens yellow saturation)
//   Yellow Greens: Black  = +1.0  (darkens yellow-greens)
//   Greens:        Black  = +1.0  (darkens greens)
// ============================================================================

float FoliageSelectiveHue(float3 c) {
  float mx = max(max(c.x, c.y), c.z);
  float mn = min(min(c.x, c.y), c.z);
  float chroma = mx - mn;
  if (chroma < 1e-5f) return 0.f;

  float hue;
  if (c.x >= c.y && c.x >= c.z)
    hue = (c.y - c.z) / chroma;        // between yellow & magenta
  else if (c.y >= c.x && c.y >= c.z)
    hue = 2.f + (c.z - c.x) / chroma;  // between cyan & yellow
  else
    hue = 4.f + (c.x - c.y) / chroma;  // between magenta & cyan

  hue /= 6.f;
  if (hue < 0.f) hue += 1.f;
  return hue;
}

float FoliageSelectiveCurve(float x) {
  return x * x * (3.f - 2.f * x);
}

float FoliageSelectiveAdjust(float scale, float colorvalue, float adjust, float bk) {
  return clamp(
    ((-1.f - adjust) * bk - adjust) * (1.f - colorvalue),
    -colorvalue,
    1.f - colorvalue
  ) * scale;
}

float3 FoliageSelectiveColor(float3 color) {
  color = saturate(color);

  float mn  = min(min(color.x, color.y), color.z);
  float mx  = max(max(color.x, color.y), color.z);
  float mid = color.x + color.y + color.z - mn - mx;
  float scalar     = mx - mn;
  float alt_scalar = (mid - mn) * 0.5f;
  float cmy_scalar = scalar * 0.5f;

  float hue = FoliageSelectiveHue(color);

  float sw_y  = FoliageSelectiveCurve(max(1.f - abs((hue - 2.f / 12.f) * 6.f), 0.f));
  float sw_yg = FoliageSelectiveCurve(max(1.f - abs((hue - 3.f / 12.f) * 6.f), 0.f));
  float sw_g  = FoliageSelectiveCurve(max(1.f - abs((hue - 4.f / 12.f) * 6.f), 0.f));

  float w_y  = sw_y  * cmy_scalar;
  float w_yg = sw_yg * alt_scalar;
  float w_g  = sw_g  * scalar;

  color.z += FoliageSelectiveAdjust(w_y, color.z, FOLIAGE_SC_YELLOW, 0.f);

  color.x += FoliageSelectiveAdjust(w_yg, color.x, 0.f, FOLIAGE_SC_YG_BLACK);
  color.y += FoliageSelectiveAdjust(w_yg, color.y, 0.f, FOLIAGE_SC_YG_BLACK);
  color.z += FoliageSelectiveAdjust(w_yg, color.z, 0.f, FOLIAGE_SC_YG_BLACK);

  color.x += FoliageSelectiveAdjust(w_g, color.x, 0.f, FOLIAGE_SC_GREEN_BLACK);
  color.y += FoliageSelectiveAdjust(w_g, color.y, 0.f, FOLIAGE_SC_GREEN_BLACK);
  color.z += FoliageSelectiveAdjust(w_g, color.z, 0.f, FOLIAGE_SC_GREEN_BLACK);

  return saturate(color);
}

#endif  // FOLIAGE_COMMON_HLSLI
