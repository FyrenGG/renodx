#ifndef SRC_CRIMSONDESERT_SHARED_H_
#define SRC_CRIMSONDESERT_SHARED_H_

#ifdef __cplusplus
#include <bit>
#include <cstdint>
#endif

// Feature gates packed into custom_flags. Off states should preserve vanilla behavior.
#define CUSTOM_FLAGS__TONE_MAP_TYPE                     0b0000000000000000001u
#define CUSTOM_FLAGS__SDR_BLACK_CRUSH_FIX               0b0000000000000000010u
#define CUSTOM_FLAGS__IMPROVED_AUTO_EXPOSURE            0b0000000000000000100u
#define CUSTOM_FLAGS__DISABLE_AWB                       0b0000000000000001000u
#define CUSTOM_FLAGS__DISABLE_HERO_LIGHTS               0b0000000000000010000u
#define CUSTOM_FLAGS__FILM_GRAIN_TYPE                   0b0000000000000100000u
#define CUSTOM_FLAGS__SHARPENING_TYPE                   0b0000000000001000000u
#define CUSTOM_FLAGS__SKY_SCATTERING                    0b0000000000010000000u
#define CUSTOM_FLAGS__SUN_IMPROVEMENTS                  0b0000000000100000000u
#define CUSTOM_FLAGS__SUN_MOON_ADJUSTMENTS              CUSTOM_FLAGS__SUN_IMPROVEMENTS
#define CUSTOM_FLAGS__MICRO_SHADOW_QUALITY_BIT0         0b0000000001000000000u
#define CUSTOM_FLAGS__MICRO_SHADOW_QUALITY_BIT1         0b100000000000000000000000000u
#define CUSTOM_FLAGS__RT_QUALITY_BIT0                   0b0000000010000000000u
#define CUSTOM_FLAGS__RT_QUALITY_BIT1                   0b0000000100000000000u
#define CUSTOM_FLAGS__MATERIAL_IMPROVEMENTS             0b0000001000000000000u
#define CUSTOM_FLAGS__IMPROVED_AUTO_EXPOSURE_PERCEPTUAL 0b0000010000000000000u
#define CUSTOM_FLAGS__DAWN_DUSK_IMPROVEMENTS            0b0000100000000000000u
#define CUSTOM_FLAGS__SNOW_FOG_FIX                      0b0001000000000000000u
#define CUSTOM_FLAGS__TONEMAP_DEBUG_BIT0                0b0010000000000000000u
#define CUSTOM_FLAGS__TONEMAP_DEBUG_BIT1                0b0100000000000000000u
#define CUSTOM_FLAGS__RR_ENABLED                        0b1000000000000000000u
#define CUSTOM_FLAGS__AURORA_BOREALIS                   0b10000000000000000000u
#define CUSTOM_FLAGS__NIGHT_SKY_ATTENUATION             0b100000000000000000000u
//#define CUSTOM_FLAGS__D93_WHITE_POINT                 0b1000000000000000000000u
#define CUSTOM_FLAGS__FOLIAGE_IMPROVEMENTS              0b10000000000000000000000u
#define CUSTOM_FLAGS__FOLIAGE_IMPROVEMENTS_BIT1         0b1000000000000000000000u
#define CUSTOM_FLAGS__PURKINJE_EFFECT                   0b100000000000000000000000u
#define CUSTOM_FLAGS__CUSTOM_WEATHER_EDITING            0b1000000000000000000000000u
#define CUSTOM_FLAGS__MOON_ADJUSTMENTS                  0b10000000000000000000000000u
#define CUSTOM_FLAGS__BASIC_POSTPROCESS_FINAL           0b1000000000000000000000000000u
#define CUSTOM_FLAGS__FOLIAGE_SPEEDTREE_WIND_COHERENCE  0b10000000000000000000000000000u
#define CUSTOM_FLAGS__SHADOW_EDGE_NOISE_FIX             0x20000000u
#define CUSTOM_FLAGS__MILKY_WAY_ALPHA_OCCLUSION         0x40000000u
#define CUSTOM_FLAGS__DISABLE_DISTORTION                0x80000000u

#define CUSTOM_FLAGS                               shader_injection.custom_flags

// Second flag word: custom_flags is fully allocated (32/32 bits).
#define CUSTOM_FLAGS2__DIRECT_LIGHT_MATRIX_FIX          0b1u
// Spectral Sky is a single two-bit field (reusing the bits freed when the aerial and ambient
// surfaces were folded in): 00 = Off, 01 = Subtle, 10 = Balanced, 11 = Full. The master gate is
// "field is non-zero", so one setting carries the whole state; the old master bit in the first
// flag word (CUSTOM_FLAGS__SKY_SCATTERING) is dormant.
#define CUSTOM_FLAGS2__SPECTRAL_STRENGTH_SUBTLE         0b10u
#define CUSTOM_FLAGS2__SPECTRAL_STRENGTH_BALANCED       0b100u
#define CUSTOM_FLAGS2__SPECTRAL_FIELD                   (CUSTOM_FLAGS2__SPECTRAL_STRENGTH_SUBTLE | CUSTOM_FLAGS2__SPECTRAL_STRENGTH_BALANCED)
#define CUSTOM_FLAGS2__SHADOW_BAND_FIX                  0b1000u
#define CUSTOM_FLAGS2__MICRO_SHADOW_FLICKER_FIX         0b10000u
// Shadow Map Start: eight bits (6, 15, 19, 24 and 26 to 29) hold where the per-frame shadow maps take over from
// ray tracing: 0 is the game's own, 1 to 255 are 0 to 254 m.
#define CUSTOM_FLAGS2__SHADOW_MAP_START_BIT0            0b1000000u
#define CUSTOM_FLAGS2__SHADOW_MAP_START_BIT1            0x8000u
#define CUSTOM_FLAGS2__SHADOW_MAP_START_BIT2            0x80000u
#define CUSTOM_FLAGS2__SHADOW_MAP_START_BIT3            0x1000000u
#define CUSTOM_FLAGS2__SHADOW_MAP_START_HIGH            0x3C000000u
#define CUSTOM_FLAGS2__ATMOSPHERIC_FOLIAGE_FLICKER_FIX   0x100u
#define CUSTOM_FLAGS2__FOLIAGE_SNOW_PATCH_FIX           0x200u
#define CUSTOM_FLAGS2__SMOKE_FIX_BIT0                   0x400u
#define CUSTOM_FLAGS2__SMOKE_FIX_BIT1                   0x800u
#define CUSTOM_FLAGS2__SMOKE_FIX_FIELD                  (CUSTOM_FLAGS2__SMOKE_FIX_BIT0 | CUSTOM_FLAGS2__SMOKE_FIX_BIT1)
#define CUSTOM_FLAGS2__FINE_PARTICLE_FIX                0x1000u
#define CUSTOM_FLAGS2__MICRO_SHADOW_STRENGTH_SUBTLE      0x2000u
#define CUSTOM_FLAGS2__MICRO_SHADOW_STRENGTH_STRONG      0x4000u
#define CUSTOM_FLAGS2__LAB_MEDIUM                       0x10000u
#define CUSTOM_FLAGS2__LAB_CROSSING                     0x20000u
#define CUSTOM_FLAGS2__LAB_PREVIOUS                     0x40000u
// Building Shadow Distance: three bits (the third is bit 31) pick the reach of the game's ray tracing scene.
#define CUSTOM_FLAGS2__RT_RANGE_BIT0                    0x100000u
#define CUSTOM_FLAGS2__RT_RANGE_BIT1                    0x200000u
#define CUSTOM_FLAGS2__LAB_MARCH_BIT0                   0x400000u
#define CUSTOM_FLAGS2__LAB_MARCH_BIT1                   0x800000u
#define CUSTOM_FLAGS2__LAB_FAR_RT                       0x2000000u
// Bit 30 stays clear: with it the word could hold every exponent bit, which is not a number when read as a float.
#define CUSTOM_FLAGS2__RT_RANGE_BIT2                    0x80000000u
#define CUSTOM_FLAGS2                              shader_injection.custom_flags_2

// Third flag word. Bit 30 stays clear here as well.
// Bounce Light History row: the temporal bounce light pass stores its sample count and age where it reads them.
#define CUSTOM_FLAGS3__BOUNCE_HISTORY_FIX               0b1u
// Bounce Light Sky Pixels row: set = the spatial bounce light pass searches neighbours for sky pixels too, as the game does.
#define CUSTOM_FLAGS3__GI_SKY_SEARCH                    0b10u
// Bounce Light History row, last choice: the stored sample count may reach 1023, the game's own cap, not 63.
#define CUSTOM_FLAGS3__BOUNCE_HISTORY_LONG              0b100u
// Night controls share the existing word to preserve constant-buffer and root-constant layouts.
#define NIGHT_STRENGTH_SHIFT                            3u
#define NIGHT_STRENGTH_MASK                             0x7fu
#define NIGHT_SKYLIGHT_SDR_SHIFT                        10u
#define NIGHT_SKYLIGHT_HDR_SHIFT                        19u
#define NIGHT_SKYLIGHT_MASK                             0x1ffu
#define CUSTOM_FLAGS3__NATIVE_HDR                       (1u << 28u)
#define CUSTOM_FLAGS3                              shader_injection.custom_flags_3

#ifdef __cplusplus
#define CUSTOM_FLAGS_AS_UINT                   (std::bit_cast<uint32_t>(CUSTOM_FLAGS))
#define CUSTOM_FLAGS2_AS_UINT                  (std::bit_cast<uint32_t>(CUSTOM_FLAGS2))
#define CUSTOM_FLAGS3_AS_UINT                  (std::bit_cast<uint32_t>(CUSTOM_FLAGS3))
#else
#define CUSTOM_FLAGS_AS_UINT                   (asuint(CUSTOM_FLAGS))
#define CUSTOM_FLAGS2_AS_UINT                  (asuint(CUSTOM_FLAGS2))
#define CUSTOM_FLAGS3_AS_UINT                  (asuint(CUSTOM_FLAGS3))
#endif

#define BOUNCE_HISTORY_FIX                     ((CUSTOM_FLAGS3_AS_UINT & CUSTOM_FLAGS3__BOUNCE_HISTORY_FIX) != 0u)
#define GI_SPATIAL_SKY_SEARCH                  ((CUSTOM_FLAGS3_AS_UINT & CUSTOM_FLAGS3__GI_SKY_SEARCH) != 0u)
#define BOUNCE_HISTORY_LONG                    ((CUSTOM_FLAGS3_AS_UINT & CUSTOM_FLAGS3__BOUNCE_HISTORY_LONG) != 0u)

// The game converts the direct beam's per-wavelength transmittance to working space twice
// (s*M*M*T where the sky gets M*T once). M has unit row sums, so the extra application is
// luminance-neutral pure desaturation, strongest at low sun. On selects the single application.
#define DIRECT_LIGHT_MATRIX_FIX                ((CUSTOM_FLAGS2_AS_UINT & CUSTOM_FLAGS2__DIRECT_LIGHT_MATRIX_FIX) != 0u ? 1.f : 0.f)
// The aerial-perspective (long-distance haze) and sky-ambient (world GI tint) spectral surfaces
// follow the Spectral Sky master toggle: haze that converts differently from the dome it fades
// into reads as a seam, and the ambient share is too subtle to earn its own switch but keeps the
// world's tint consistent with the corrected sky. The call sites keep their own macro names so the
// surfaces stay separable if they ever need to be judged independently again.
#define SPECTRAL_AERIAL_PERSPECTIVE            SKY_SCATTERING
#define SPECTRAL_SKY_AMBIENT                   SKY_SCATTERING
// Artistic dial between the game's own conversion (0) and the fitted spectral one (1). Both
// endpoint matrices have near-unit row sums, so every blend between them is as energy-safe as
// either endpoint; the dial chooses saturation character, never correctness of the fence.
// Field decode: 01 = Subtle, 10 = Balanced, 11 = Full (unused when the field is 00 = Off).
#define SKY_SPECTRAL_STRENGTH                  (((CUSTOM_FLAGS2_AS_UINT & CUSTOM_FLAGS2__SPECTRAL_FIELD) == CUSTOM_FLAGS2__SPECTRAL_STRENGTH_SUBTLE) ? 0.35f : (((CUSTOM_FLAGS2_AS_UINT & CUSTOM_FLAGS2__SPECTRAL_FIELD) == CUSTOM_FLAGS2__SPECTRAL_STRENGTH_BALANCED) ? 0.7f : 1.f))
// Master gate for the far-contact shadow banding suppression (the connected-patch envelope and its
// receiver-plane guard in the SceneShadowTiled far march). Off keeps the guard reject false and the
// envelope factor at 1.0, so the accumulation resolves to the native expression exactly.
// Both act from 8 m of view depth on and come in evenly up to 16 m (BandFixSoftStart).
#define SHADOW_BAND_FIX                        ((CUSTOM_FLAGS2_AS_UINT & CUSTOM_FLAGS2__SHADOW_BAND_FIX) != 0u ? 1.f : 0.f)
// Displaced Surface Flicker Fix: the jitter-stable SSDM fill-hole depth displacement (ssdm/FillHoles). Off keeps
// that pass bit-for-bit vanilla. The flag keeps its old name, MICRO_SHADOW_FLICKER_FIX, with the saved setting.
#define DISPLACED_DEPTH_FLICKER_FIX            ((CUSTOM_FLAGS2_AS_UINT & CUSTOM_FLAGS2__MICRO_SHADOW_FLICKER_FIX) != 0u ? 1.f : 0.f)
// Gate for the distant range of the contact micro shadow march (see micro_detail_shadows.hlsli): shadows of people,
// animals, carts and small overhangs past the distance where the per-frame cascades and the ray traced term end.
// Retired test switch: its bit now carries Shadow Map Start; the code behind it compiles out.
#define DISTANT_CASTER_SHADOWS                 0.f
// Test build selectors for the contact micro shadow models (see micro_detail_shadows.hlsli).
#define MICRO_SHADOW_LAB_MEDIUM                ((CUSTOM_FLAGS2_AS_UINT & CUSTOM_FLAGS2__LAB_MEDIUM) != 0u ? 1.f : 0.f)
#define MICRO_SHADOW_LAB_CROSSING              ((CUSTOM_FLAGS2_AS_UINT & CUSTOM_FLAGS2__LAB_CROSSING) != 0u ? 1.f : 0.f)
#define MICRO_SHADOW_LAB_PREVIOUS              ((CUSTOM_FLAGS2_AS_UINT & CUSTOM_FLAGS2__LAB_PREVIOUS) != 0u ? 1.f : 0.f)
#define MICRO_SHADOW_LAB_DISTANT_CROSSING      0.f
// Retired test switches (greener light inside grass; sun-size filter of the cached cascades). Their bits now carry
// the ray traced range; the code behind them compiles out.
#define MICRO_SHADOW_LAB_TINT                  0.f
#define MICRO_SHADOW_LAB_SOFT                  0.f
// Building Shadow Distance (rt/RaytracingVisibility_0x25229FF0): how far from the ray origin the game's ray tracing
// scene keeps its instances visible to rays. Step 0 is the game's own 150; step 7 means no limit (0 here).
#define RT_VISIBILITY_RANGE_STEP               (((CUSTOM_FLAGS2_AS_UINT >> 20u) & 3u) | (((CUSTOM_FLAGS2_AS_UINT >> 31u) & 1u) << 2u))
#define RT_VISIBILITY_RANGE                    (RT_VISIBILITY_RANGE_STEP == 0u ? 150.0f : RT_VISIBILITY_RANGE_STEP == 1u ? 200.0f : RT_VISIBILITY_RANGE_STEP == 2u ? 300.0f : RT_VISIBILITY_RANGE_STEP == 3u ? 400.0f : RT_VISIBILITY_RANGE_STEP == 4u ? 600.0f : RT_VISIBILITY_RANGE_STEP == 5u ? 800.0f : RT_VISIBILITY_RANGE_STEP == 6u ? 1200.0f : 0.0f)
// Test build selector for the game's own long contact march: 0 as the game runs it, 1 the previous tuning of it
// (more samples, gains, fixed direction) without the previous micro shadow code, 2 more samples only as the ray
// traced shadows run out, 3 the same with a reach sized from the light's height (see SceneShadowTiled_0xA613DD95).
#define MICRO_SHADOW_LAB_MARCH                 ((float)((CUSTOM_FLAGS2_AS_UINT >> 22u) & 3u))
#define MICRO_SHADOW_LAB_OLD_MARCH             ((MICRO_SHADOW_LAB_PREVIOUS != 0.f || MICRO_SHADOW_LAB_MARCH == 1.f) ? 1.f : 0.f)
#define MICRO_SHADOW_LAB_MARCH_SAMPLES         (MICRO_SHADOW_QUALITY == MICRO_SHADOW_QUALITY_LOW ? 24.0f : 32.0f)
// Height over the receiver of the tallest caster the reach is sized for: a rider.
#define MICRO_SHADOW_LAB_CASTER_HEIGHT         2.5f
// Test build: past the per-frame shadow maps the result is the darker of the cached shadow map and the ray traced
// sun shadow. That term is empty there unless the ray generation library was replaced at launch (addon.cpp,
// namespace rt_shadow_range), which the same row asks for.
#define MICRO_SHADOW_LAB_FAR_RT                ((CUSTOM_FLAGS2_AS_UINT & CUSTOM_FLAGS2__LAB_FAR_RT) != 0u ? 1.f : 0.f)
// Test build: the long shadows of the distant range begin where the game's own shadows of figures end, not before.
#define MICRO_SHADOW_LAB_HANDOVER              0.f
// Shadow Map Start (the four SceneShadowTiled lanes with ray traced sun shadows). With ray tracing on the game still
// draws every caster into its per-frame shadow maps, but the composite only lets a map texel count when its caster
// lies outside a box round the middle of the map (half size 4 + 0.85 x min(100, _shadowAOParams.y), fading in over
// 4): nearer casters are left to ray tracing. People and animals that are not ray traced therefore have no sun
// shadow inside that box. Step 0 keeps the game's box. Steps 1 to 255 open the box for every pixel that lies further
// from the camera than the step's distance (view depth: step 1 is 0 m, each further step one metre more), fading in
// over a quarter of that distance and never less than 2 m, so the hand-over is a distance on the ground and not a
// place in the map.
#define SHADOW_MAP_START_STEP                  ((float)(((CUSTOM_FLAGS2_AS_UINT >> 6u) & 1u) | (((CUSTOM_FLAGS2_AS_UINT >> 15u) & 1u) << 1u) | (((CUSTOM_FLAGS2_AS_UINT >> 19u) & 1u) << 2u) | (((CUSTOM_FLAGS2_AS_UINT >> 24u) & 1u) << 3u) | (((CUSTOM_FLAGS2_AS_UINT >> 26u) & 15u) << 4u)))
#define SHADOW_MAP_START_DISTANCE               max(0.0f, SHADOW_MAP_START_STEP - 1.0f)
// How open the box is for a pixel at this view depth: 0 the game's box, 1 every caster counts.
#define SHADOW_MAP_HAND_OVER(view_depth)       saturate(((view_depth) - SHADOW_MAP_START_DISTANCE) / max(2.0f, SHADOW_MAP_START_DISTANCE * 0.25f))
// Retired test switches: cast shadows of people past the range where the game ray traces them
// (micro_detail_shadows.hlsli, ApplyFigureCastShadow). No row ever set them; four of their bits now carry Shadow Map
// Start, and the code behind them compiles out.
#define MICRO_SHADOW_LAB_PEOPLE_RANGE          0.f
#define MICRO_SHADOW_LAB_PEOPLE_DARK           0.f
#define MICRO_SHADOW_LAB_PEOPLE_NEAR           0.f
// LAB_PREVIOUS_MACROS: tuning of the previous contact micro shadow code, active only when it is selected. The gates of
// the game's own march also open with the far contact march selector on 1.
#define MICRO_SHADOW_FLICKER_FIX               (MICRO_SHADOW_LAB_PREVIOUS != 0.f ? (((CUSTOM_FLAGS2_AS_UINT & CUSTOM_FLAGS2__MICRO_SHADOW_FLICKER_FIX) != 0u ? 1.f : 0.f)) : 0.f)
#define CONTACT_SHADOW_IS_LOW                  (MICRO_SHADOW_QUALITY == MICRO_SHADOW_QUALITY_LOW)
#define CONTACT_SHADOW_IS_BALANCED             (MICRO_SHADOW_QUALITY == MICRO_SHADOW_QUALITY_BALANCED)
#define CONTACT_SHADOW_IS_FULL                 (MICRO_SHADOW_QUALITY >= MICRO_SHADOW_QUALITY_FULL)
#define CONTACT_SHADOW_DETAIL_PATH             (MICRO_SHADOW_LAB_OLD_MARCH != 0.f ? ((MICRO_SHADOW_QUALITY > MICRO_SHADOW_QUALITY_OFF ? 1.f : 0.f)) : 0.f)
#define CONTACT_SHADOW_MARCH_BLEND             (MICRO_SHADOW_LAB_OLD_MARCH != 0.f ? ((MICRO_SHADOW_QUALITY == MICRO_SHADOW_QUALITY_LOW ? 0.25f : (MICRO_SHADOW_QUALITY == MICRO_SHADOW_QUALITY_BALANCED ? 0.50f : (MICRO_SHADOW_QUALITY >= MICRO_SHADOW_QUALITY_FULL ? 1.00f : 0.f)))) : 0.f)
#define CONTACT_SHADOW_REACH_BLEND             (MICRO_SHADOW_LAB_OLD_MARCH != 0.f ? ((MICRO_SHADOW_QUALITY == MICRO_SHADOW_QUALITY_LOW ? 0.30f : (MICRO_SHADOW_QUALITY == MICRO_SHADOW_QUALITY_BALANCED ? 0.50f : (MICRO_SHADOW_QUALITY >= MICRO_SHADOW_QUALITY_FULL ? 1.00f : 0.f)))) : 0.f)
#define CONTACT_SHADOW_START_BLEND             (MICRO_SHADOW_LAB_OLD_MARCH != 0.f ? ((MICRO_SHADOW_QUALITY == MICRO_SHADOW_QUALITY_LOW ? 0.35f : (MICRO_SHADOW_QUALITY == MICRO_SHADOW_QUALITY_BALANCED ? 0.50f : (MICRO_SHADOW_QUALITY >= MICRO_SHADOW_QUALITY_FULL ? 1.00f : 0.f)))) : 0.f)
#define CONTACT_MICRO_DETAIL_STRENGTH          (MICRO_SHADOW_QUALITY == MICRO_SHADOW_QUALITY_LOW ? 0.45f : (MICRO_SHADOW_QUALITY == MICRO_SHADOW_QUALITY_BALANCED ? 0.65f : (MICRO_SHADOW_QUALITY >= MICRO_SHADOW_QUALITY_FULL ? 1.00f : 0.f)))
#define CONTACT_MICRO_RANGE_NEAR               (CONTACT_SHADOW_IS_FULL ? 0.10f : 0.12f)
#define CONTACT_MICRO_RANGE_FAR                (CONTACT_SHADOW_IS_FULL ? 0.90f : 0.80f)
#define CONTACT_MICRO_THICKNESS_MULTIPLIER     0.50f
#define CONTACT_MICRO_OCCLUSION_SCALE          2.50f
#define CONTACT_MICRO_SELF_REJECT_PIXELS       (CONTACT_SHADOW_IS_FULL ? 0.95f : 1.50f)
#define CONTACT_SHADOW_BASE_TUNING             max(CONTACT_SHADOW_MARCH_BLEND, max(CONTACT_SHADOW_REACH_BLEND, CONTACT_SHADOW_START_BLEND))
#define CONTACT_SHADOW_STABLE_DIRECTION        (MICRO_SHADOW_LAB_OLD_MARCH != 0.f ? ((max(CONTACT_SHADOW_BASE_TUNING, CONTACT_MICRO_DETAIL_STRENGTH) > 0.f ? 1.f : 0.f)) : 0.f)
#define CONTACT_SHADOW_RT_TUNING               (MICRO_SHADOW_LAB_OLD_MARCH != 0.f ? ((MICRO_SHADOW_QUALITY > MICRO_SHADOW_QUALITY_OFF ? 1.f : 0.f)) : 0.f)
#define CONTACT_SHADOW_RT_FULL_MARCH_SAMPLES   24.0f
#define CONTACT_SHADOW_RT_FULL_REACH_TARGET    0.080f
#define CONTACT_SHADOW_RT_FULL_START_TARGET    1.00f
#define CONTACT_SHADOW_RT_FULL_ACCUM_STRENGTH  2.10f
#define CONTACT_SHADOW_RT_FULL_FINAL_STRENGTH  1.50f
#define CONTACT_MICRO_DETAIL_STRENGTH_RT_FULL  1.35f
#define CONTACT_SHADOW_RT_MARCH_SAMPLES        (CONTACT_SHADOW_IS_FULL ? CONTACT_SHADOW_RT_FULL_MARCH_SAMPLES : (CONTACT_SHADOW_IS_BALANCED ? 24.0f : 16.0f))
#define CONTACT_SHADOW_RT_REACH_TARGET         (CONTACT_SHADOW_IS_FULL ? CONTACT_SHADOW_RT_FULL_REACH_TARGET : (CONTACT_SHADOW_IS_BALANCED ? 0.080f : 0.050f))
#define CONTACT_SHADOW_RT_START_TARGET         (CONTACT_SHADOW_IS_FULL ? CONTACT_SHADOW_RT_FULL_START_TARGET : (CONTACT_SHADOW_IS_BALANCED ? 1.00f : 2.00f))
#define CONTACT_SHADOW_RT_ACCUM_STRENGTH       (CONTACT_SHADOW_IS_FULL ? CONTACT_SHADOW_RT_FULL_ACCUM_STRENGTH : (CONTACT_SHADOW_IS_BALANCED ? 1.75f : (CONTACT_SHADOW_IS_LOW ? 1.15f : 1.0f)))
#define CONTACT_SHADOW_RT_FINAL_STRENGTH       (CONTACT_SHADOW_IS_FULL ? CONTACT_SHADOW_RT_FULL_FINAL_STRENGTH : (CONTACT_SHADOW_IS_BALANCED ? 1.35f : (CONTACT_SHADOW_IS_LOW ? 1.10f : 1.0f)))
#define CONTACT_MICRO_DETAIL_STRENGTH_RT       (CONTACT_SHADOW_IS_FULL ? CONTACT_MICRO_DETAIL_STRENGTH_RT_FULL : (CONTACT_SHADOW_IS_BALANCED ? 1.00f : (CONTACT_SHADOW_IS_LOW ? 0.65f : 0.f)))
#define CONTACT_MICRO_RANGE_NEAR_RT            (CONTACT_SHADOW_IS_FULL ? 0.10f : 0.12f)
#define CONTACT_MICRO_RANGE_FAR_RT_FULL        0.80f
#define CONTACT_MICRO_FADE_SLOPE_RT_FULL       -0.019f
#define CONTACT_MICRO_FADE_OFFSET_RT_FULL      3.35f
#define CONTACT_MICRO_THICKNESS_RT_FULL        0.50f
#define CONTACT_MICRO_OCCLUSION_RT_FULL        2.50f
#define CONTACT_MICRO_SELF_REJECT_RT_FULL      1.50f
#define CONTACT_MICRO_SELF_FADE_PIXELS_RT_FULL 2.00f
#define CONTACT_MICRO_RANGE_FAR_RT             (CONTACT_SHADOW_IS_FULL ? CONTACT_MICRO_RANGE_FAR_RT_FULL : (CONTACT_SHADOW_IS_BALANCED ? 0.80f : 0.65f))
#define CONTACT_MICRO_THICKNESS_MULTIPLIER_RT  (CONTACT_SHADOW_IS_FULL ? CONTACT_MICRO_THICKNESS_RT_FULL : 0.50f)
#define CONTACT_MICRO_OCCLUSION_SCALE_RT       (CONTACT_SHADOW_IS_FULL ? CONTACT_MICRO_OCCLUSION_RT_FULL : (CONTACT_SHADOW_IS_BALANCED ? 2.50f : 2.00f))
#define CONTACT_MICRO_SELF_REJECT_PIXELS_RT    (CONTACT_SHADOW_IS_FULL ? CONTACT_MICRO_SELF_REJECT_RT_FULL : 1.50f)
#define CONTACT_MICRO_SELF_FADE_PIXELS_RT      (CONTACT_SHADOW_IS_FULL ? CONTACT_MICRO_SELF_FADE_PIXELS_RT_FULL : 2.00f)
#define CONTACT_MICRO_FOLIAGE_THICKNESS_BOOST_RT 1.80f
#define CONTACT_MICRO_FOLIAGE_OCCLUSION_BOOST_RT 1.40f

#define ATMOSPHERIC_FOLIAGE_FLICKER_FIX         ((CUSTOM_FLAGS2_AS_UINT & CUSTOM_FLAGS2__ATMOSPHERIC_FOLIAGE_FLICKER_FIX) != 0u ? 1.f : 0.f)
// Gate for the foliage snow fix in GlobalAfterSSDMFoliagesSnow. Off keeps the native pass; On softens the
// cover mask edge (pixel shader). Up to game 2.04 On also kept every grid vertex so snow was decided per
// pixel; since 2.05.00 the game's vertex shader passes every vertex through and its pixel shader decides,
// so the vertex shader is no longer replaced.
#define FOLIAGE_SNOW_PATCH_FIX                  ((CUSTOM_FLAGS2_AS_UINT & CUSTOM_FLAGS2__FOLIAGE_SNOW_PATCH_FIX) != 0u ? 1.f : 0.f)
// Smoke Fix level, a two-bit field. Smoke is drawn at quarter size and enlarged twice: quarter to half in
// ResolveEffectOffScreenParticles, half to full in CompositeFireVFX. Each level includes the one before it.
// 0 = Off: the game's own passes.
// 1 = Depth-Aware: the quarter-to-half pass blends its 3x3 texels by depth match where the game copies one.
// 2 = Depth-Aware 2-Pass: the half-to-full pass does the same with its 2x2 texels.
// 3 = 2-Pass + Sharp: both passes take their smooth sample with a sharper, overshoot-clamped bicubic filter.
#define SMOKE_FIX_LEVEL                         ((CUSTOM_FLAGS2_AS_UINT & CUSTOM_FLAGS2__SMOKE_FIX_FIELD) >> 10u)
// Gate for the Fine Particle Fix in RenderGPUParticles (vfx/fine_particle_fix.hlsl). It only acts with Ray
// Reconstruction on: the plain upscaler shows a sprite smaller than a pixel as a fine point, and Ray
// Reconstruction smears it into a glow. Read by the add-on, not by the shaders: while it is 0 the add-on
// declines their replacement and the game's own shaders run.
#define FINE_PARTICLE_FIX                       ((RR_ENABLED == 1.f && (CUSTOM_FLAGS2_AS_UINT & CUSTOM_FLAGS2__FINE_PARTICLE_FIX) != 0u) ? 1.f : 0.f)

#define RENODX_TONE_MAP_TYPE                   ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__TONE_MAP_TYPE) != 0u ? 1.f : 0.f)
#define RENODX_PEAK_WHITE_NITS                 shader_injection.peak_white_nits
#define RENODX_DIFFUSE_WHITE_NITS              shader_injection.diffuse_white_nits
#define RENODX_GRAPHICS_WHITE_NITS             shader_injection.graphics_white_nits
#define RENODX_GAMMA_CORRECTION                0 // shader_injection.gamma_correction
#define CUSTOM_SDR_BLACK_CRUSH_FIX             ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__SDR_BLACK_CRUSH_FIX) != 0u ? 1.f : 0.f)

#define RENODX_TONE_MAP_HUE_RESTORE            shader_injection.tone_map_hue_restore
#define RENODX_TONE_MAP_BLOWOUT                shader_injection.tone_map_blowout
#define CUSTOM_TONE_MAP_MIDGRAY_ADJUST         shader_injection.custom_tone_map_midgray_adjust
#define COLOR_TEMP_KELVIN                      shader_injection.color_temp_kelvin
#define RENODX_COLOR_GRADE_STRENGTH            1.f

#define RENODX_TONE_MAP_EXPOSURE               shader_injection.tone_map_exposure
#define RENODX_TONE_MAP_HIGHLIGHTS             shader_injection.tone_map_highlights
#define RENODX_TONE_MAP_SHADOWS                shader_injection.tone_map_shadows
#define RENODX_TONE_MAP_CONTRAST               shader_injection.tone_map_contrast
#define RENODX_TONE_MAP_SATURATION             shader_injection.tone_map_saturation
#define RENODX_TONE_MAP_HIGHLIGHT_SATURATION   shader_injection.tone_map_highlight_saturation
#define RENODX_TONE_MAP_FLARE                  shader_injection.tone_map_flare

#define CUSTOM_FILM_GRAIN_TYPE                 ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__FILM_GRAIN_TYPE) != 0u ? 1.f : 0.f)
#define CUSTOM_FILM_GRAIN_STRENGTH             shader_injection.custom_film_grain
#define CUSTOM_RANDOM                          shader_injection.custom_random
#define CUSTOM_CHROMATIC_ABERRATION            shader_injection.custom_chromatic_aberration
#define CUSTOM_SHARPENING_TYPE                 ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__SHARPENING_TYPE) != 0u ? 1.f : 0.f)
#define CUSTOM_SHARPENING                      shader_injection.custom_sharpening
#define CUSTOM_VIGNETTE                        shader_injection.custom_vignette
#define LENS_FLARE_STRENGTH                    shader_injection.lens_flare_strength
#define BLOOM_STRENGTH                         shader_injection.bloom_strength
#define GI_SPATIAL_SAMPLES                     ((int)(shader_injection.gi_spatial_samples + 0.5f))
#define CUSTOM_BASIC_POSTPROCESS_FINAL          ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__BASIC_POSTPROCESS_FINAL) != 0u ? 1.f : 0.f)

#define MICRO_SHADOW_QUALITY_OFF               0.f
#define MICRO_SHADOW_QUALITY_LOW               1.f
#define MICRO_SHADOW_QUALITY_BALANCED          2.f
#define MICRO_SHADOW_QUALITY_FULL              3.f
// Contact shadow tier (Contact Shadow Reach while Contact Shadows is on): reach and sampling of the screen-space micro shadow march (shadows/micro_detail_shadows.hlsli).
// Off keeps the game's shader result.
#define MICRO_SHADOW_QUALITY                   ((float)((((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__MICRO_SHADOW_QUALITY_BIT0) != 0u) ? 1u : 0u) | (((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__MICRO_SHADOW_QUALITY_BIT1) != 0u) ? 2u : 0u)))
// Micro shadow strength, separate from quality. The field is 0 for Normal so presets that clear the flag word land on it.
#define MICRO_SHADOW_STRENGTH_NORMAL           0.f
#define MICRO_SHADOW_STRENGTH_SUBTLE           1.f
#define MICRO_SHADOW_STRENGTH_STRONG           2.f
#define MICRO_SHADOW_STRENGTH                  ((float)((((CUSTOM_FLAGS2_AS_UINT & CUSTOM_FLAGS2__MICRO_SHADOW_STRENGTH_SUBTLE) != 0u) ? 1u : 0u) | (((CUSTOM_FLAGS2_AS_UINT & CUSTOM_FLAGS2__MICRO_SHADOW_STRENGTH_STRONG) != 0u) ? 2u : 0u)))
// Foliage Improvements read packed UI bits directly; 1.10 SceneAOTiled_CS and RenderDiffuseTiledCS family replacements cover both RR-enabled and RR-disabled settings.
#define FOLIAGE_IMPROVEMENTS                   ((float)((((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__FOLIAGE_IMPROVEMENTS) != 0u) ? 1u : 0u) | (((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__FOLIAGE_IMPROVEMENTS_BIT1) != 0u) ? 2u : 0u)))
#define FOLIAGE_TRANSMISSION                   (FOLIAGE_IMPROVEMENTS >= 2.f ? 1.0f : 0.0f)
#define RT_QUALITY                             (RR_ENABLED == 1.f ? (float)((CUSTOM_FLAGS_AS_UINT >> 10u) & 0x3u) : 0.f)
#define RR_ENABLED                             ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__RR_ENABLED) != 0u ? 1.f : 0.f)
#define FOLIAGE_SPEEDTREE_WIND_COHERENCE       ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__FOLIAGE_SPEEDTREE_WIND_COHERENCE) != 0u ? 1.f : 0.f)
#define SHADOW_CONTACT_SAMPLE_X(sample_x, half_texel_x) \
  (((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__SHADOW_EDGE_NOISE_FIX) != 0u) ? (sample_x) : min(max((sample_x), (half_texel_x)), (1.0f - (half_texel_x))))
#define AURORA_BOREALIS_ENABLED                ((RR_ENABLED == 1.f && (CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__AURORA_BOREALIS) != 0u) ? 1.f : 0.f)
#define RT_GI_KNEE                             2.0f
#define RT_GI_STRENGTH                         0.07f
#define MATERIAL_IMPROVEMENTS                  ((RR_ENABLED == 1.f && (CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__MATERIAL_IMPROVEMENTS) != 0u) ? 1.f : 0.f)
#define DIFFUSE_BRDF_MODE                      0.0f
#define SMOOTH_TERMINATOR                      (MATERIAL_IMPROVEMENTS == 1.f ? 1.0f : 0.0f)
#define SPECULAR_AA                            (MATERIAL_IMPROVEMENTS == 1.f ? 1.0f : 0.0f)
#define DIFFRACTION                            0.0f
#define FOLIAGE_COLOR_CORRECT                  (FOLIAGE_IMPROVEMENTS >= 2.f ? 1.0f : 0.0f)
#define FOLIAGE_DESAT_STRENGTH                 0.55f
#define FOLIAGE_HUE_SHIFT                      0.0f
#define FOLIAGE_CORRECTION_STRENGTH            0.60f
#define FOLIAGE_CHROMA_EXTRA_DESAT             10.0f
#define FOLIAGE_L_REDUCTION                    2.0f
#define FOLIAGE_AO_STRENGTH                    (FOLIAGE_IMPROVEMENTS >= 1.f ? 1.0f : 0.0f)
#define FOLIAGE_SC_YELLOW                      1.0f
#define FOLIAGE_SC_YG_BLACK                    1.0f
#define FOLIAGE_SC_GREEN_BLACK                 1.0f
#define LOCAL_LIGHT_HUE_CORRECTION             shader_injection.local_light_hue_correction
#define LOCAL_LIGHT_SATURATION                 shader_injection.local_light_saturation
#define DISABLE_AWB                            ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__DISABLE_AWB) != 0u ? 1.f : 0.f)
#define DISABLE_HERO_LIGHTS                    ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__DISABLE_HERO_LIGHTS) != 0u ? 1.f : 0.f)
//#define D93_WHITE_POINT                      ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__D93_WHITE_POINT) != 0u ? 1.f : 0.f)

#define IMPROVED_AUTO_EXPOSURE                 ((float)((((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__IMPROVED_AUTO_EXPOSURE) != 0u) ? 1u : 0u) | (((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__IMPROVED_AUTO_EXPOSURE_PERCEPTUAL) != 0u) ? 2u : 0u)))

// Sun and moon are independent toggles so either disk can return to vanilla.
#define SUN_IMPROVEMENTS                       ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__SUN_IMPROVEMENTS) != 0u ? 1.f : 0.f)
#define MOON_ADJUSTMENTS                       ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__MOON_ADJUSTMENTS) != 0u ? 1.f : 0.f)
#define SUN_MOON_ADJUSTMENTS                   (((SUN_IMPROVEMENTS == 1.f) || (MOON_ADJUSTMENTS == 1.f)) ? 1.f : 0.f)
#define MOON_DISK_SIZE                         shader_injection.moon_disk_size
#define STYLIZED_LUNAR_PHASE                   shader_injection.stylized_lunar_phase
#define MOON_BRIGHTNESS                        3.50f
#define MOON_GLOW_STRENGTH                     1.00f
#define MOON_LIMB_DARKENING                    1.00f
// The gate derives from the Spectral Sky strength field (non-zero = on), so one setting carries
// the whole state. The first flag word's CUSTOM_FLAGS__SKY_SCATTERING bit is dormant.
#define SKY_SCATTERING                         ((CUSTOM_FLAGS2_AS_UINT & CUSTOM_FLAGS2__SPECTRAL_FIELD) != 0u ? 1.f : 0.f)
#define DAWN_DUSK_IMPROVEMENTS                 ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__DAWN_DUSK_IMPROVEMENTS) != 0u ? 1.f : 0.f)
// Snow / Fog Lighting Fixes is default-on; Off preserves vanilla snow/fog scattering and surfel voxel quantization.
#define SNOW_FOG_FIX                           ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__SNOW_FOG_FIX) != 0u ? 1.f : 0.f)
#define DAWN_DUSK_GI_ENERGY                    0.7f
#define DAWN_DUSK_WEATHER_SEED                 shader_injection.dawn_dusk_weather_seed
#define DAWN_DUSK_WEATHER_BLEND                shader_injection.dawn_dusk_weather_blend
#define AURORA_GI_ENERGY                       1.0f
#define AURORA_BRIGHTNESS                      shader_injection.aurora_brightness
#define AURORA_CHANCE                          shader_injection.aurora_chance
#define AURORA_NIGHT_SEED                      shader_injection.aurora_night_seed
#define MILKY_WAY_LIGHT_INTENSITY              shader_injection.milky_way_light_intensity
#define MILKY_WAY_ALPHA_OCCLUSION              ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__MILKY_WAY_ALPHA_OCCLUSION) != 0u ? 1.f : 0.f)
// Skips the distortion composite, which upsamples half- and quarter-resolution buffers and shows as
// particle noise. Clear leaves the game's distortion pass running unchanged.
#define DISABLE_DISTORTION                     ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__DISABLE_DISTORTION) != 0u ? 1.f : 0.f)
#define NIGHT_SKY_ATTENUATION                  ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__NIGHT_SKY_ATTENUATION) != 0u ? 1.f : 0.f)
#define PURKINJE_EFFECT                        ((RR_ENABLED == 1.f && (CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__PURKINJE_EFFECT) != 0u) ? 1.f : 0.f)
#define CUSTOM_WEATHER_EDITING                 ((RR_ENABLED == 1.f && (CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__CUSTOM_WEATHER_EDITING) != 0u) ? 1.f : 0.f)

// Auto exposure tuning
//#define AE_DARK_POWER_OUTDOOR                shader_injection.ae_dark_power_outdoor
#define AE_DYNAMISM_HIGH                       shader_injection.ae_dynamism_high
#define AE_DYNAMISM_LOW                        shader_injection.ae_dynamism_low
#define AE_SPEED                               shader_injection.ae_speed
#define AE_DARK_TO_LIGHT_TIME                  shader_injection.ae_dark_to_light_time
#define AE_LIGHT_TO_DARK_TIME                  shader_injection.ae_light_to_dark_time
#define AE_ENVIRONMENT_BIAS                    shader_injection.ae_environment_bias
#define AE_PERCEPTUAL_MIN_BRIGHTNESS           shader_injection.ae_perceptual_min_brightness
#define AE_PERCEPTUAL_MAX_BRIGHTNESS           shader_injection.ae_perceptual_max_brightness
#define AE_TARGET_SMOOTHING_TIME               shader_injection.ae_target_smoothing_time
#define CUSTOM_TONEMAP_DEBUG                   0
#define CUSTOM_TONEMAP_DEBUG_GRAPH             ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__TONEMAP_DEBUG_BIT0) != 0u ? 1.f : 0.f)
#define CUSTOM_TONEMAP_DEBUG_STATS             ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__TONEMAP_DEBUG_BIT1) != 0u ? 1.f : 0.f)
// Bounce Light Flash Clamp row: the Graph bit of Tonemap Debug. The shader side of Tonemap Debug is compiled out
// (CUSTOM_TONEMAP_DEBUG 0) and there is no Tonemap Debug row, so the bit is free. Not bit 30 of custom_flags_2, which
// must stay clear (see there).
#define CUSTOM_FLAGS__BOUNCE_FLASH_CLAMP        CUSTOM_FLAGS__TONEMAP_DEBUG_BIT0
#define BOUNCE_FLASH_CLAMP                     ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__BOUNCE_FLASH_CLAMP) != 0u ? 1.f : 0.f)
#define FOLIAGE_SHADOW_SENSITIVITY             0
#define AE_DARK_POWER_OUTDOOR                  0.45f
#define AE_DARK_POWER_INDOOR                   0.55f
#define AE_BRIGHT_POWER_OUTDOOR                1.00f
#define AE_BRIGHT_POWER_INDOOR                 1.00f
#define AE_ADAPT_SPEED_BOOST                   3.00f
#define AE_EV_BIAS                             -1.00f
// Luminance clamp overrides — locks out per-region/weather dynamic adjustments
#define AE_MIN_LUM                             0.001f
#define AE_MAX_LUM                             10.00f

// Must be 32bit aligned
// On D3D12 this block reaches the shaders as a constant buffer (mods/shader.hpp). That takes two root
// signature slots whatever the block holds, and the buffer grows in 256 byte steps (64 floats), so the
// float count is not a limit there.
//
// The count matters only when that buffer cannot be created. The block then goes in as root constants,
// one slot per float out of the 64 a root signature has, shared with the game; a layout without room
// gets no settings at all. At this size some layouts already lack room on that path (FSR's first), and
// every added float costs more of them.
struct ShaderInjectData {
  float peak_white_nits;
  float diffuse_white_nits;
  float graphics_white_nits;
  float custom_flags;

  float tone_map_hue_restore;
  float tone_map_blowout;
  float custom_tone_map_midgray_adjust;
  float color_temp_kelvin;

  float tone_map_exposure;
  float tone_map_highlights;
  float tone_map_shadows;
  float tone_map_contrast;
  float tone_map_saturation;
  float tone_map_highlight_saturation;
  float tone_map_flare;

  float custom_film_grain;
  float custom_random;
  float custom_chromatic_aberration;
  float custom_sharpening;
  float custom_vignette;
  float local_light_hue_correction;
  float local_light_saturation;

  //float ae_dark_power_outdoor;
  float ae_dynamism_high;
  float ae_dynamism_low;
  float ae_speed;
  float ae_dark_to_light_time;
  float ae_light_to_dark_time;
  float ae_environment_bias;
  float ae_perceptual_min_brightness;
  float ae_perceptual_max_brightness;
  float ae_target_smoothing_time;

  float moon_disk_size;
  float stylized_lunar_phase;
  float lens_flare_strength;
  float bloom_strength;
  float aurora_brightness;
  float aurora_chance;
  float aurora_night_seed;  // Exact 24-bit integer ID, carried without normalization.
  float dawn_dusk_weather_seed;
  float dawn_dusk_weather_blend;
  float milky_way_light_intensity;
  // Second 32-bit flag word, not a scalar.
  float custom_flags_2;
  // Third 32-bit flag word.
  float custom_flags_3;
  // Bounce Light Samples row: neighbours the spatial bounce light pass mixes into a settled reservoir (8 = the game's).
  float gi_spatial_samples;
};

#ifndef __cplusplus
#if ((__SHADER_TARGET_MAJOR == 5 && __SHADER_TARGET_MINOR >= 1) || __SHADER_TARGET_MAJOR >= 6)
cbuffer injectedBuffer : register(b13, space50) {
#elif (__SHADER_TARGET_MAJOR < 5) || ((__SHADER_TARGET_MAJOR == 5) && (__SHADER_TARGET_MINOR < 1))
cbuffer injectedBuffer : register(b13) {
#endif
  ShaderInjectData shader_injection : packoffset(c0);
}

#if (__SHADER_TARGET_MAJOR >= 6)
#pragma dxc diagnostic ignored "-Wparentheses-equality"
#endif

#include "../../shaders/renodx.hlsl"
#endif

#endif  // SRC_CRIMSONDESERT_SHARED_H_
