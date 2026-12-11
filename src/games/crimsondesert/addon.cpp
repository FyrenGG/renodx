/*
 * Copyright (C) 2023 Carlos Lopez
 * SPDX-License-Identifier: MIT
 */

#include <string>
#define ImTextureID ImU64

#define DEBUG_LEVEL_0

#include <embed/shaders.h>

#include <d3d12.h>
#include <deps/imgui/imgui.h>
#include <algorithm>
#include <array>
#include <atomic>
#include <chrono>
#include <cmath>
#include <include/reshade.hpp>
#include <mutex>
#include <span>
#include <unordered_map>


#include "../../mods/shader.hpp"
#include "../../templates/settings.hpp"
#include "../../utils/random.hpp"
#include "../../utils/settings.hpp"
#include "../../utils/swapchain.hpp"
#include "./aurora_session.hpp"
#include "./debug_log.hpp"
#include "./game_settings.hpp"
#include "./player_location.hpp"
#include "./position_trail.hpp"
#include "./rr_detector_hashes.h"
#include "./rr_menu_reset.hpp"
#include "./engine/engine.hpp"
#include "./shader_activity.hpp"
#include "./shadows/rt_shadow_range_payload.h"
#include "./sky_sun_observer.hpp"
#include "./shared.h"

namespace {

ShaderInjectData shader_injection;

bool last_is_hdr = false;
float hdr_settings_toggle = 0.f;

float WithNightField(uint32_t shift, uint32_t mask, uint32_t value) {
  return std::bit_cast<float>((CUSTOM_FLAGS3_AS_UINT & ~(mask << shift)) | (value << shift));
}

float PackNightStrength(float value) {
  // Zero in the strength field means the full released curve. Keep its original master bit.
  const float strength = std::clamp(value, 0.f, 1.f);
  shader_injection.custom_flags_3 = WithNightField(NIGHT_STRENGTH_SHIFT, NIGHT_STRENGTH_MASK,
                                                   static_cast<uint32_t>(std::lround((1.f - strength) * 100.f)));
  const uint32_t flags = CUSTOM_FLAGS_AS_UINT;
  return std::bit_cast<float>(strength > 0.f ? flags | CUSTOM_FLAGS__NIGHT_SKY_ATTENUATION
                                            : flags & ~CUSTOM_FLAGS__NIGHT_SKY_ATTENUATION);
}

float PackNightSkylight(float percent, uint32_t shift) {
  // At 10% the probe uses the full sky curve. At sqrt(0.1) it uses half the darkening in stops.
  const float relief = std::log10(std::clamp(percent, 10.f, 100.f) / 10.f);
  return WithNightField(shift, NIGHT_SKYLIGHT_MASK, static_cast<uint32_t>(std::lround(relief * 500.f)));
}

bool debug = false;

// Master state for the Off preset. While this is 0 the addon declines every shader replacement, so
// the game's own pipelines run and the few hooks that are not replacements stand down as well.
float renodx_active = 1.f;

// RR Menu Noise Fix (rr_menu_reset.hpp): read on the present thread, off by default.
float rr_menu_noise_fix = 1.f;

// VRS is disabled by default: forces full resolution 1x1 shading rate.
// Decomp broke shaders that use VRS (missing or transparent foliage); the replaced foliage vertex
// shaders write the game's per-primitive rate again, so the Variable Rate Shading row can hand the
// rates back to the game. Measured at the Demeniss rooftop: about 0.7% of the frame.

float disable_vrs = 1.f;
// Variable Rate Shading row: 0 = 2x2 (Vanilla), the game's own rates (its leaf and grass vertex shaders ask for 2x2),
// 1 = 1x1, full rate everywhere (the override below).
float full_rate_vrs = 1.f;
float disable_ui_shaders = 0.f;

// --- VRS override via pre-draw injection ---
// The game uses Tier 2 VRS (per primitive via SV_ShadingRate in vertex shaders),
// not per-draw RSSetShadingRate calls. To disable VRS we must inject
// RSSetShadingRate(1X1, {OVERRIDE, OVERRIDE}) before each draw, which tells
// the hardware to ignore the per primitive and per tile shading rates.

using PFN_RSSetShadingRate = void(STDMETHODCALLTYPE*)(
    ID3D12GraphicsCommandList5*, D3D12_SHADING_RATE, const D3D12_SHADING_RATE_COMBINER*);

// 0 = not yet checked, 1 = resolved (may still be null if unsupported), -1 = unsupported
static std::atomic<int> vrs_resolve_state{0};
static std::atomic<PFN_RSSetShadingRate> native_rs_set_shading_rate{nullptr};
static std::mutex vrs_resolve_mutex;

// Every draw needs the command list's ID3D12GraphicsCommandList5 and whether it is a direct or bundle
// list. Both are fixed for the list's life, so each recording thread keeps the answer for the last list
// it saw and drops it whenever any command list is destroyed, since a new list can take an old address.
static std::atomic<uint32_t> vrs_list_generation{0u};
struct VRSListCache {
  reshade::api::command_list* cmd_list = nullptr;
  uint32_t generation = 0u;
  // Borrowed: the game's own reference keeps it alive while cmd_list exists. Null = no override here.
  ID3D12GraphicsCommandList5* list5 = nullptr;
};
static thread_local VRSListCache vrs_list_cache;

static void OnVRSDestroyCommandList(reshade::api::command_list*) {
  vrs_list_generation.fetch_add(1u, std::memory_order_release);
}

static ID3D12GraphicsCommandList5* LookUpVRSList(reshade::api::command_list* cmd_list) {
  if (cmd_list->get_device()->get_api() != reshade::api::device_api::d3d12) return nullptr;
  auto* native_cmd_list = reinterpret_cast<IUnknown*>(cmd_list->get_native());
  if (native_cmd_list == nullptr) return nullptr;

  ID3D12GraphicsCommandList5* cmd_list5 = nullptr;
  const HRESULT hr = native_cmd_list->QueryInterface(__uuidof(ID3D12GraphicsCommandList5), reinterpret_cast<void**>(&cmd_list5));
  if (FAILED(hr) || cmd_list5 == nullptr) return nullptr;

  // The shading rate is graphics state: direct command lists and their bundles may set it. The
  // indirect hook also fires for ExecuteIndirect on the game's compute queues (about a thousand times
  // a second), where the call is invalid and only works while the driver ignores it.
  const D3D12_COMMAND_LIST_TYPE list_type = cmd_list5->GetType();
  cmd_list5->Release();
  if (list_type != D3D12_COMMAND_LIST_TYPE_DIRECT && list_type != D3D12_COMMAND_LIST_TYPE_BUNDLE) return nullptr;
  return cmd_list5;
}

// Pre draw hook: inject RSSetShadingRate(1X1, {OVERRIDE, OVERRIDE}) to disable per primitive VRS
static void OnVRSPreDraw(reshade::api::command_list* cmd_list) {
  // Not a shader replacement, so the master gate has to be checked here. Ceasing to issue the
  // override is enough to restore native VRS: a reset command list defaults to 1X1 with
  // {PASSTHROUGH, PASSTHROUGH}, which forwards the game's per-primitive and per-tile rates.
  if (renodx_active == 0.f) return;
  if (disable_vrs == 0.f || full_rate_vrs == 0.f) return;

  // Fast path: already determined VRS is unsupported on this GPU
  int state = vrs_resolve_state.load(std::memory_order_relaxed);
  if (state == -1) return;

  const uint32_t generation = vrs_list_generation.load(std::memory_order_acquire);
  VRSListCache& cache = vrs_list_cache;
  if (cache.cmd_list != cmd_list || cache.generation != generation) {
    cache = {cmd_list, generation, LookUpVRSList(cmd_list)};
  }
  ID3D12GraphicsCommandList5* cmd_list5 = cache.list5;
  if (cmd_list5 == nullptr) return;

  // Resolve the vtable function pointer once (double-checked lock)
  auto resolved = native_rs_set_shading_rate.load(std::memory_order_relaxed);
  if (resolved == nullptr && state == 0) {
    const std::lock_guard lock(vrs_resolve_mutex);
    resolved = native_rs_set_shading_rate.load(std::memory_order_relaxed);
    if (resolved == nullptr && vrs_resolve_state.load(std::memory_order_relaxed) == 0) {
      // Check VRS Tier 2 support before resolving — AMD exposes the interface
      // but calling RSSetShadingRate without Tier 2 causes DXGI_ERROR_DEVICE_HUNG
      ID3D12Device* device = nullptr;
      HRESULT hr = cmd_list5->GetDevice(__uuidof(ID3D12Device), reinterpret_cast<void**>(&device));
      if (SUCCEEDED(hr) && device != nullptr) {
        D3D12_FEATURE_DATA_D3D12_OPTIONS6 options6 = {};
        hr = device->CheckFeatureSupport(D3D12_FEATURE_D3D12_OPTIONS6, &options6, sizeof(options6));
        device->Release();

        if (SUCCEEDED(hr) && options6.VariableShadingRateTier >= D3D12_VARIABLE_SHADING_RATE_TIER_2) {
          void** vtable = *reinterpret_cast<void***>(cmd_list5);
          resolved = reinterpret_cast<PFN_RSSetShadingRate>(vtable[77]);
          if (resolved != nullptr) {
            native_rs_set_shading_rate.store(resolved, std::memory_order_relaxed);
            vrs_resolve_state.store(1, std::memory_order_relaxed);
            reshade::log::message(reshade::log::level::info, "VRS: Resolved native RSSetShadingRate function pointer for pre-draw injection");
          }
        } else {
          reshade::log::message(reshade::log::level::warning, "VRS: GPU does not support VRS Tier 2 — VRS override disabled");
          vrs_resolve_state.store(-1, std::memory_order_relaxed);
        }
      } else {
        reshade::log::message(reshade::log::level::warning, "VRS: Could not get ID3D12Device — VRS override disabled");
        vrs_resolve_state.store(-1, std::memory_order_relaxed);
      }
    }
  }

  if (resolved == nullptr) return;

  D3D12_SHADING_RATE_COMBINER combiners[2] = {
      D3D12_SHADING_RATE_COMBINER_OVERRIDE,  // overrides per-primitive (VS SV_ShadingRate)
      D3D12_SHADING_RATE_COMBINER_OVERRIDE   // overrides per-tile (shading rate image)
  };
  resolved(cmd_list5, D3D12_SHADING_RATE_1X1, combiners);
}

static bool OnVRSDraw(reshade::api::command_list* cmd_list, uint32_t, uint32_t, uint32_t, uint32_t) {
  OnVRSPreDraw(cmd_list);
  return false;  // don't skip the draw
}
static bool OnVRSDrawIndexed(reshade::api::command_list* cmd_list, uint32_t, uint32_t, uint32_t, int32_t, uint32_t) {
  OnVRSPreDraw(cmd_list);
  return false;
}
static bool OnVRSDrawOrDispatchIndirect(reshade::api::command_list* cmd_list, reshade::api::indirect_command kind, reshade::api::resource, uint64_t, uint32_t, uint32_t) {
  // Dispatches never rasterize. ReShade reports most of this game's indirect commands as unknown,
  // so the command list type check in OnVRSPreDraw does most of the filtering.
  if (kind == reshade::api::indirect_command::dispatch || kind == reshade::api::indirect_command::dispatch_rays) return false;
  OnVRSPreDraw(cmd_list);
  return false;
}

const std::unordered_map<std::string, float> VANILLA_VALUES = {
    {"SDRBlackCrushFix", 0.f},
    {"ToneMapType", 0.f},

    {"LocalLightHueCorrection", 0.f},
    {"LocalLightSaturation", 50.f},

    {"ImprovedAutoExposure", 0.f},
    // {"AE_PerceptualMinBrightness", 0.f},
    // {"AE_PerceptualMaxBrightness", 0.f},
    // {"AE_TargetSmoothing", 13.f},
    // {"AE_EnvironmentBias", 100.f},
    // {"AE_DarkToLightTime", 1.6f},
    // {"AE_LightToDarkTime", 4.3f},
    //{"AE_DynamismHigh", 50.f},

    {"DisableAWB", 0.f},

    {"FxFilmGrainType", 0.f},
    {"FxChromaticAberration", 100.f},
    {"FxSharpeningType", 0.f},
    {"FxSharpening", 100.f},
    {"FxLensFlareStrength", 100.f},
    {"BloomStrength", 100.f},
    {"FxVignette", 100.f},
    {"DisableDistortion", 0.f},

    {"SpectralSky", 0.f},
    {"DirectLightColorFix", 0.f},
    {"SunImprovements", 0.f},
    {"MoonAdjustments", 0.f},
    {"MoonDiskSize", 1.f},
    {"StylizedLunarPhase", 0.f},
    {"ContactShadows", 0.f},
    {"ContactShadowReach", 1.f},
    {"MicroShadowStrength", 1.f},
    {"ShadowBandFix", 0.f},
    {"MicroShadowFlickerFix", 0.f},
    {"CharacterShadowFlashFix", 0.f},
    {"CharacterShadowBoxFix", 0.f},
    {"DistantTerrainFlashFix", 0.f},
    {"FoliageImprovements", 0.f},
    {"MaterialImprovements", 0.f},
    {"FoliageSpeedTreeWindCoherence", 0.f},
    {"AtmosphericFoliageFlickerFix", 0.f},
    {"FoliageSnowPatchFix", 0.f},
    {"SmokeFix", 0.f},
    {"FineParticleFix", 0.f},
    {"RRMenuNoiseFix", 0.f},
    {"ShadowEdgeNoiseFix", 0.f},
    {"DawnDuskImprovements", 0.f},
    {"CustomWeatherEditing", 0.f},
    {"SnowFogFix", 0.f},
    {"SPMISQuality", 0.f},
    {"AuroraBorealis", 0.f},
    {"AuroraBrightness", 25.f},
    {"AuroraChance", 40.f},
    {"NightSkyAttenuation", 0.f},
    {"MilkyWayLightIntensity", 1.f},
    {"MilkyWayAlphaOcclusion", 0.f},
    {"PurkinjeEffect", 0.f},
    {"DisableUIShaders", 0.f},

    // Performance rows that do not start on the game's value.
    {"VariableRateShadingMode", 0.f},
};

const std::unordered_map<std::string, float> EXPERIMENTAL_RECOMMENDED_VALUES = {
    {"SPMISQuality", 0.f},
    {"AuroraBorealis", 0.f},
    {"AuroraBrightness", 25.f},
    {"AuroraChance", 40.f},
    {"StylizedLunarPhase", 100.f},
    {"MilkyWayAlphaOcclusion", 0.f},
    {"DisableUIShaders", 0.f},
};

const std::unordered_map<std::string, float> NEUTRAL_VALUES = {
    {"ColorGradeShadows", 50.f},
    {"ToneMapFlare", 0.f},
    {"ColorGradeContrast", 50.f},
    {"ColorGradeSaturation", 50.f},
    {"ColorGradeHighlightSaturation", 50.f},
    {"ColorGradeHighlights", 50.f},
    {"CustomToneMapMidgrayAdjust", 0.f},
    //{"LocalLightHueCorrection", 15.f},
    //{"LocalLightSaturation", 50.f},
};

const std::unordered_map<std::string, float> HDR_LOOK_VALUES = {
    {"ColorGradeExposure", 1.f},
    {"ColorGradeShadows", 50.f},
    {"ToneMapFlare", 5.f},
    {"ColorGradeContrast", 60.f},
    {"ColorGradeSaturation", 55.f},
    {"ColorGradeHighlightSaturation", 54.f},
    {"ColorGradeHighlights", 55.f},
    {"ToneMapHueRestore", 100.f},
    {"ToneMapBlowout", 5.f},
    {"CustomToneMapMidgrayAdjust", 50.f},
    {"ColorGradeWhitePointKelvin", 65.f},
};

bool rr_draw = false;
// Presents since the last Ray Reconstruction detector dispatch (see OnPresent).
int presents_since_rr_draw = 1000;

// Night shadow pass detector, the fallback for dawn/dusk weather transitions while the sky sun
// observer has no recent sample. SceneShadowTiledNight runs only with ray traced sun/moon shadows
// Off. Aurora keeps its own session because missing dispatches do not establish that daytime occurred.
bool night_shader_active = false;
bool night_shader_was_active = false;
bool night_shader_state_initialized = false;
int night_check_counter = 0;
renodx::games::crimsondesert::AuroraSession aurora_session;
renodx::games::crimsondesert::DuskEndEdge dawn_dusk_sun_edge;
std::chrono::steady_clock::time_point dawn_dusk_last_sun_sample{};
// Set by each re-roll, cleared by daylight, so the observer and the fallback roll once per night.
bool dawn_dusk_rolled_this_night = false;
uint32_t dawn_dusk_day_counter = 0;
std::chrono::steady_clock::time_point dawn_dusk_blend_start{};
float dawn_dusk_blend_duration = 60.f;  // seconds to crossfade between presets
bool postprocess_material_draw = false;
bool scene_output_draw = false;
// Presents-since-last-sighting counters for basic postprocess final detection (see
// OnPresent). Initialized high so the flag starts disengaged until each path is seen.
int presents_since_material_draw = 1000;
// Presents since a scene-render detector (exposure/histogram/bloom) was seen (see
// custom_shaders). Arms the Disable UI/HUD skip: boot logos, the title screen, and
// front-end menus are UI-only frames, so a saved-on setting stays inert there instead
// of blacking out the startup path. Initialized high so the gate starts disarmed.
int presents_since_scene_output_draw = 1000;

using renodx::games::crimsondesert::kAuroraSessionSeedMask;

uint32_t MixAuroraSeedBits(uint32_t value) {
  value ^= value >> 16u;
  value *= 0x7feb352du;
  value ^= value >> 15u;
  value *= 0x846ca68bu;
  value ^= value >> 16u;
  return value;
}

void RerollAuroraSessionSeed() {
  const auto now = static_cast<uint64_t>(std::chrono::steady_clock::now().time_since_epoch().count());
  const auto frame_random = static_cast<uint32_t>(shader_injection.custom_random * static_cast<float>(kAuroraSessionSeedMask));
  uint32_t seed_bits = MixAuroraSeedBits(
      static_cast<uint32_t>(now)
      ^ static_cast<uint32_t>(now >> 32u)
      ^ frame_random)
      & kAuroraSessionSeedMask;
  if (seed_bits == 0u) seed_bits = 1u;
  shader_injection.aurora_night_seed = renodx::games::crimsondesert::EncodeAuroraSessionSeed(seed_bits);
}

// Dynamic Dawn/Dusk Hues: next preset. The raw counter is the seed so the shader can find the
// previous preset at day - 1 and crossfade from it.
void RerollDawnDuskWeather() {
  dawn_dusk_day_counter++;
  shader_injection.dawn_dusk_weather_seed = static_cast<float>(dawn_dusk_day_counter) / 65535.f;
  dawn_dusk_blend_start = std::chrono::steady_clock::now();
  dawn_dusk_rolled_this_night = true;
}

// The line under Dynamic Dawn/Dusk Hues while its new look each day waits for a restart: the sky sun observer is
// attached only at start, and without it only the night shadow pass re-rolls, which runs with ray traced sun/moon
// shadows Off. Null otherwise.
const char* DawnDuskHuesNote() {
  if ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__CUSTOM_WEATHER_EDITING) == 0u || !RR_ENABLED
      || DAWN_DUSK_IMPROVEMENTS != 1.f || renodx::games::crimsondesert::sky_sun::attached
      || !renodx::games::crimsondesert::engine::shadows::TracedSunShadowsOn()) {
    return nullptr;
  }
  return "Restart the game for a new look each day.";
}

renodx::mods::shader::CustomShader CreateDetectionShader(
    uint32_t crc32,
    std::function<bool(reshade::api::command_list*)> callback) {
  renodx::mods::shader::CustomShader shader = {};
  shader.crc32 = crc32;
  shader.on_replace = std::move(callback);
  return shader;
}

void MarkShaderDraw(renodx::mods::shader::CustomShader& shader, bool* marker) {
  auto previous_on_replace = std::move(shader.on_replace);
  shader.on_replace = [previous_on_replace = std::move(previous_on_replace), marker](reshade::api::command_list* cmd_list) {
    *marker = true;
    return previous_on_replace == nullptr || previous_on_replace(cmd_list);
  };
}

// How many presents scene-output evidence stays fresh for the UI/HUD skip. Long enough to
// bridge frame-generation presents and brief postprocess arrangement switches, short enough
// that quitting to the title screen brings the UI back within about half a second.
constexpr int kUIDisableSceneLookback = 30;

void AttachUIShaderDrawGate(renodx::mods::shader::CustomShaders& shaders, uint32_t hash) {
  auto [it, inserted] = shaders.try_emplace(hash);
  if (inserted) {
    it->second.crc32 = hash;
    // A gate with no replacement code: nothing on this stage reads the injection buffer.
    it->second.on_inject = [](reshade::api::command_list*) { return false; };
  }

  auto previous_on_draw = std::move(it->second.on_draw);
  it->second.on_draw = [previous_on_draw = std::move(previous_on_draw)](reshade::api::command_list* cmd_list) {
    // on_draw runs before on_replace and can skip the draw outright, so the master gate cannot
    // reach this through the replacement veto and is checked directly.
    // Scene check: UI-only frames (boot logos, title screen, front-end menus) never arm
    // the skip, so a saved-on setting cannot black out the startup path. The live bool
    // covers the current frame; the counter covers recent presents (frame-gen gaps).
    if (renodx_active != 0.f && disable_ui_shaders != 0.f
        && (scene_output_draw || presents_since_scene_output_draw <= kUIDisableSceneLookback)) {
      return false;
    }
    return previous_on_draw == nullptr || previous_on_draw(cmd_list);
  };
}

// Declines every replacement while the master is off, which leaves the game's own pipeline bound and
// its native shader running. Applied last so it wraps the draw detectors rather than the reverse: the
// inner callback still runs, so Ray Reconstruction and night-transition detection keep tracking while
// off and the scene comes back as it was instead of re-converging over several seconds.
void AttachReplacementMasterGate(renodx::mods::shader::CustomShaders& shaders) {
  for (auto& [hash, shader] : shaders) {
    auto previous_on_replace = std::move(shader.on_replace);
    shader.on_replace = [previous_on_replace = std::move(previous_on_replace)](reshade::api::command_list* cmd_list) {
      const bool replace = previous_on_replace == nullptr || previous_on_replace(cmd_list);
      return renodx_active != 0.f && replace;
    };
  }
}

renodx::mods::shader::CustomShaders custom_shaders = [] {
  auto shaders = renodx::mods::shader::CustomShaders{__ALL_CUSTOM_SHADERS};

  // Ray Reconstruction/Regeneration detectors:
  // - kDlssRayReconstructionDetectorHash: DLSS RR prep signal, observed when NVIDIA Ray Reconstruction is enabled.
  // - kRayReconstructionSpecularHashes (rr_detector_hashes.h): every EvaluateSpecularRadianceCS
  //   permutation of the ray reconstruction path. DLSS Ray Reconstruction and FSR Ray Regeneration
  //   both select one of them; FSR never runs the DLSS prep pass.
  //
  // These are DETECTION-ONLY hashes: the addon never replaces these shaders, it only watches for them
  // being drawn. That makes them invisible to any hash remap driven by the replacement-file set, so they
  // must be re-derived directly from the game package on every game update. When they go stale nothing
  // fails — the draw simply never matches, RR is never detected, and every RR-gated setting silently
  // greys out. Verify with tools/crimsondesert/shader-port/audit-addon-hash-literals.py, which checks
  // every literal here against the old and new package indexes.
  constexpr uint32_t kDlssRayReconstructionDetectorHash = 0xCE907702u;  // PrepareDlssRRCS
  auto add_rr_detector = [&shaders](uint32_t hash) {
    if (auto it = shaders.find(hash); it != shaders.end()) {
      MarkShaderDraw(it->second, &rr_draw);
    } else {
      shaders[hash] = CreateDetectionShader(hash, [](reshade::api::command_list*) {
        rr_draw = true;
        return false;
      });
    }
  };
  add_rr_detector(kDlssRayReconstructionDetectorHash);
  for (uint32_t hash : renodx::games::crimsondesert::kRayReconstructionSpecularHashes) {
    add_rr_detector(hash);
  }

  // Night-only SceneShadowTiled compute replacements.
  // These are draw detectors for SceneShadowTiledNight variants; they do not change
  // rendering by themselves, but mark night_shader_active for transition timing.
  // Game version 1.16.00 merged the two SceneShadowTiledNight build variants into a single
  // shader, so the former A/B hash pair is now one hash.
  constexpr uint32_t kSceneShadowTiledNightHash = 0x609D0CE5u;  // SceneShadowTiledNightCS
  for (uint32_t hash : {kSceneShadowTiledNightHash}) {
    if (auto it = shaders.find(hash); it != shaders.end()) {
      MarkShaderDraw(it->second, &night_shader_active);
    } else {
      shaders[hash] = CreateDetectionShader(hash, [](reshade::api::command_list*) {
        night_shader_active = true;
        return false;
      });
    }
  }

  // SDR material/postprocess draw gates. These paths can produce the visible SDR
  // postprocess output even though they are not the standalone final-pass shaders.
  // While any of them draws, OnPresent keeps BASIC_POSTPROCESS_FINAL active for the
  // material composite path; the shaders themselves decide final-vs-intermediate per draw via the
  // game's _etcParams.z encode toggle.
  // The list covers all 148 SDR PostProcessMaterial tonemap permutations in the
  // current package, including composites, screen effects, KnowledgeGain, and
  // underwater variants across the native final-path arrangements.
  for (uint32_t hash : {
           0x7C3E2736u,
           0xA37E42FCu,
           0x44EDC6F1u,
           0x236611ABu,
           0x0FB2AFE0u,
           0x5F43E9C8u,
           0x000ADC3Du,
           0x3AA98E78u,
           0x36686C01u,
           0xAF25C6FBu,
           0x00C28D33u,
           0x495B3FCBu,
           0xD9569C4Au,
           0x785BC468u,
           0x8749F86Fu,
           0xA5F69167u,
           0x158E51FEu,
           0x87A8F499u,
           0x9443644Du,
           0x34202B25u,
           0xF5A6ADE3u,
           0xA7B90069u,
           0x17702E04u,
           0x9B0FD7A2u,
           0xA742BC41u,
           0xFA3C5910u,
           0x80BBBA28u,
           0xC4AA9FDAu,
           0xF4DA5F12u,
           0x9E09621Eu,
           0x83C43F34u,
           0xBBF93FE1u,
           0xC164FE74u,
           0xC73C5345u,
           0xC9CCB7DCu,
           0x5FB62576u,
           0x3118F099u,
           0xC38BF4A4u,
           0x3C3BD3B3u,
           0x2D111A5Au,
           0xCFFF3DB1u,
           0x6C6110D2u,
           0x29D240C3u,
           0x77DCD3B6u,
           0x9FDB2B8Bu,
           0x991BF2E1u,
           0x8F4C67D1u,
           0x0441FCB6u,
           0x41D21D86u,
           0xD555550Fu,
           0xFABEEBCEu,
           0x93172F59u,
           0xA30EEDC5u,
           0xFB2FD49Du,
           0x10EA577Bu,
           0x0A5BFC99u,
           0x83667974u,
           0x543BF940u,
           0x2FC571DAu,
           0x5B276B5Cu,
           0x9D174C94u,
           0xF2214CC3u,
           0xD64A0810u,
           0xE2CD2FD6u,
           0xE50B27ADu,
           0x0164FA77u,
           0xF8565F48u,
           0x49345218u,
           0xB70517F6u,
           0x4D7B3BACu,
           0x2E0FD5A4u,
           0x084C7B0Du,
           0x7053E656u,
           0xAAF5B42Du,
           0x861E597Bu,
           0xB51210F3u,
           0x571A31BDu,
           0x98751A03u,
           0x631C8407u,
           0x19F5B698u,
           0xD395886Eu,
           0x40AA6F43u,
           0x426EBBD7u,
           0x1FB8BB8Cu,
           0x9BF641AAu,
           0x69711D8Du,
           0xC42219B9u,
           0x4711E9D4u,
           0x899D9202u,
           0x4F759819u,
           0x4388B7AAu,
           0x7D94E328u,
           0x6A4880CAu,
           0x5A3D87FDu,
           0x061078C1u,
           0x8E361E4Cu,
           0x56594BA8u,
           0x33C43022u,
           0xE48FBDCDu,
           0x0D816441u,
           0x36EB5518u,
           0x96798BBBu,
           0x1B1421A6u,
           0x2EB5D433u,
           0xE58E56A7u,
           0x4DC8B145u,
           0x86ECAAD7u,
           0xC28BFF77u,
           0xF395A11Eu,
           0x3D549E63u,
           0xCABEE7ACu,
           0x4CD78CCCu,
           0x63EAD075u,
           0x8AFAF6BDu,
           0xB7898146u,
           0xCF68ADC5u,
           0x2246C1D0u,
           0x34A99295u,
           0xA9F54090u,
           0xDAA53F11u,
           0xBAFAF217u,
           0xCB77AC9Fu,
           0xDBE13268u,
           0xEA7B7C38u,
           0x423A87F4u,
           0x256423CCu,
           0x7F15BE16u,
           0x8EFB9035u,
           0x171FCE2Bu,
           0x68B32581u,
           0xFA0F2397u,
           0xC5796865u,
           0x9C5F809Eu,
           0x4E2B30DDu,
           0x45985BB7u,
           0x7E258C0Du,
           0x063D6642u,
           0xF25787A4u,
           0xE6FED6F6u,
           0x538432F1u,
           0x5189E991u,
           0xF8D505A1u,
           0xA9ABE02Eu,
           0x76D85B59u,
           0x5C116819u,
           0x6CE7C383u,
           0xF13293A9u,
           0x73142FBAu,
       }) {
    if (auto it = shaders.find(hash); it != shaders.end()) {
      MarkShaderDraw(it->second, &postprocess_material_draw);
    }
  }
  // Scene-render detectors for the Disable UI/HUD gate. AdaptExposure, the exposure
  // histogram, and the bloom downsample run every frame the 3D scene renders, in SDR
  // and HDR alike, and never on the UI-only frames of the startup path (boot logos,
  // title screen, front-end menus): with UI draws skipped those frames were fully
  // black, so no scene pass can be running there. While none has drawn recently the
  // UI/HUD skip stays inert.
  // 2.04.00 builds the histogram twice: without and with the specular glare source.
  constexpr uint32_t kAdaptExposureDetectorHash = 0x682116D0u;           // AdaptExposureCS
  constexpr uint32_t kExposureHistogramDetectorHash = 0x314234F7u;       // Histogram-AWB CS
  constexpr uint32_t kExposureHistogramGlareDetectorHash = 0x811A4395u;  // Histogram-AWB CS, specular glare
  constexpr uint32_t kBloomDownsampleDetectorHash = 0xF5D95250u;         // BloomDownsampleCS
  for (uint32_t hash : {kAdaptExposureDetectorHash, kExposureHistogramDetectorHash,
                        kExposureHistogramGlareDetectorHash, kBloomDownsampleDetectorHash}) {
    if (auto it = shaders.find(hash); it != shaders.end()) {
      MarkShaderDraw(it->second, &scene_output_draw);
    }
  }
  // UI/HUD draw gates from SDR/HDR DevKit snapshots.
  // These VSMain families cover the observed UI pixel shader variants
  for (uint32_t hash : {
           0xB9EC16BDu,
           0xB4122EA1u,
       }) {
    AttachUIShaderDrawGate(shaders, hash);
  }

  // The Fine Particle Fix's RenderGPUParticles shaders are swapped in only while the fix is acting. Off, or
  // without Ray Reconstruction, the replacements are declined and the game's own shaders run untouched, so
  // nothing then depends on how closely the replacement bodies reproduce the game's.
  //
  // They also go in only as a pair. The vertex shader enlarges a fine sprite and counts on the pixel shader to
  // draw the glint inside it, so with a pixel shader that lacks the fix the sprite would come out as a plain
  // square. A draw is swapped only when it uses this vertex shader together with one of these pixel shaders;
  // any other pairing keeps the game's own shaders on both sides. That includes the low-resolution particle
  // passes (pixel shaders 0x0878AC06 and 0xA54BF04D), which the fix leaves alone.
  static constexpr uint32_t FINE_PARTICLE_VERTEX_SHADER = 0x8F5840DAu;
  static constexpr std::array<uint32_t, 2> FINE_PARTICLE_PIXEL_SHADERS = {0x03E32AF7u, 0x81FBD07Du};
  const auto is_fine_particle_pair = [](reshade::api::command_list* cmd_list) {
    auto* state = renodx::utils::shader::GetCurrentState(cmd_list);
    if (state == nullptr) return false;
    if (renodx::utils::shader::GetCurrentVertexShaderHash(state) != FINE_PARTICLE_VERTEX_SHADER) return false;
    const uint32_t pixel_shader = renodx::utils::shader::GetCurrentPixelShaderHash(state);
    for (const uint32_t known : FINE_PARTICLE_PIXEL_SHADERS) {
      if (pixel_shader == known) return true;
    }
    return false;
  };
  for (uint32_t hash : {FINE_PARTICLE_VERTEX_SHADER, FINE_PARTICLE_PIXEL_SHADERS[0], FINE_PARTICLE_PIXEL_SHADERS[1]}) {
    if (auto it = shaders.find(hash); it != shaders.end()) {
      auto previous_on_replace = std::move(it->second.on_replace);
      it->second.on_replace = [is_fine_particle_pair, previous_on_replace = std::move(previous_on_replace)](reshade::api::command_list* cmd_list) {
        return FINE_PARTICLE_FIX == 1.f
               && is_fine_particle_pair(cmd_list)
               && (previous_on_replace == nullptr || previous_on_replace(cmd_list));
      };
    }
  }

  // Replacements that step aside while every RenoDX block in them is switched off. In those states the
  // replacement body is the game's own dataflow, so the game's shader runs instead and gives the same
  // picture without the cost of the replacement. Each test reads the same values the shader's blocks
  // test, so the swap follows a setting change on the frame it takes effect. The inner callbacks still
  // run, so a draw detector on the same hash keeps counting.
  const auto attach_vanilla_state_decline = [&shaders](std::initializer_list<uint32_t> hashes, bool (*runs_vanilla)()) {
    for (const uint32_t hash : hashes) {
      if (auto it = shaders.find(hash); it != shaders.end()) {
        auto previous_on_replace = std::move(it->second.on_replace);
        it->second.on_replace = [runs_vanilla, previous_on_replace = std::move(previous_on_replace)](reshade::api::command_list* cmd_list) {
          const bool replace = previous_on_replace == nullptr || previous_on_replace(cmd_list);
          return replace && !runs_vanilla();
        };
      }
    }
  };

  // Smoke Fix Off: the smoke tile list (0x9E0076BE) and the first smoke upsample (0x1A5FB3A7) only
  // differ from the game in blocks gated on SMOKE_FIX_LEVEL >= 1.
  attach_vanilla_state_decline({0x9E0076BEu, 0x1A5FB3A7u}, []() {
    return SMOKE_FIX_LEVEL == 0u;
  });
  // The fire composites (second smoke upsample) add the Smoke Fix blocks and the Flame Hue Correction /
  // Flame Saturation block, which the shader skips at hue 0 and saturation 1.
  attach_vanilla_state_decline({0x20C04A01u, 0x0476C0B7u}, []() {
    return SMOKE_FIX_LEVEL == 0u
           && LOCAL_LIGHT_HUE_CORRECTION == 0.f
           && LOCAL_LIGHT_SATURATION == 1.f;
  });

  // Auto Exposure Vanilla: the bloom chain's replacements only switch the bloom decode to the RenoDX
  // exposure (Auto Exposure Custom or Perceptual) and scale by Bloom Strength and Lens Flare Strength,
  // an exact multiply by 1 at 100. BloomDownsample (0xF5D95250) has only the exposure block.
  attach_vanilla_state_decline({0xF5D95250u}, []() {
    return IMPROVED_AUTO_EXPOSURE == 0.f;
  });
  attach_vanilla_state_decline({0x8DA9814Du}, []() {
    return IMPROVED_AUTO_EXPOSURE == 0.f && LENS_FLARE_STRENGTH == 1.f;
  });
  // MotionBlur (0xC9947BB0, 0x064BAE57) mixes the bloom in; where the Motion Blur switch exists it also
  // scales the blur by it.
  attach_vanilla_state_decline({0xC9947BB0u, 0x064BAE57u}, []() {
    return IMPROVED_AUTO_EXPOSURE == 0.f && BLOOM_STRENGTH == 1.f
#ifdef CUSTOM_FLAGS2__MOTION_BLUR_OFF
           && CUSTOM_MOTION_BLUR == 1.f
#endif
        ;
  });

  AttachReplacementMasterGate(shaders);

  return shaders;
}();

bool IsRunningUnderWine() {
  const HMODULE ntdll = GetModuleHandleW(L"ntdll.dll");
  return ntdll != nullptr
         && GetProcAddress(ntdll, "wine_get_version") != nullptr;
}

void DisableWineWorldLoadingReplacements() {
  if (!IsRunningUnderWine()) return;

  // Wine/vkd3d crashes while creating replacement pipelines for these 1.18
  // WorldLoading variants. Keep them packaged for Windows, but use vanilla under Wine.
  constexpr std::array<uint32_t, 8> world_loading_hashes = {
      0x0AB0D384u,
      0x09A2BD58u,
      0x62A3936Du,
      0xDB0ED380u,
      0x426EBBD7u,
      0xCABEE7ACu,
      0x785BC468u,
      0x9C5F809Eu,
  };

  std::size_t removed_count = 0;
  for (const uint32_t hash : world_loading_hashes) {
    removed_count += custom_shaders.erase(hash);
  }

  std::stringstream message;
  message << "Wine detected: disabled " << removed_count
          << " WorldLoading shader replacements";
  reshade::log::message(reshade::log::level::info, message.str().c_str());
}

// --- Debug Logging (Troubleshooting section) ---
// Off by default. While it is off the session log, the shader activity hook and the present-time
// checks each stop at one atomic load. Turning it on applies at once, with no restart.
namespace debug_log = renodx::games::crimsondesert::debug_log;
namespace shader_activity = renodx::games::crimsondesert::shader_activity;
namespace position_trail = renodx::games::crimsondesert::position_trail;
namespace rr_menu_reset = renodx::games::crimsondesert::rr_menu_reset;

constexpr const char* kBuildFlavor = "Standard";

uint64_t debug_present_count = 0;
uint64_t debug_settings_logged_ms = 0;

// [R] when RenoDX replaces the shader, [D] when it only watches for it. Present thread only.
char TagShader(uint32_t hash) {
  auto it = custom_shaders.find(hash);
  if (it == custom_shaders.end()) return 0;
  return (it->second.code.empty() && it->second.code_by_device.empty()) ? 'D' : 'R';
}

// The Troubleshooting rows live in the Experimental settings tab. Defined after the tab globals.
bool ExperimentalTabShown();
bool DebugLoggingRowsShown();

renodx::utils::settings::Setting* debug_copy_setup_setting = new renodx::utils::settings::Setting{
    .key = "DebugLoggingCopySetup",
    .value_type = renodx::utils::settings::SettingValueType::BOOLEAN,
    .default_value = 0.f,
    // Not reset by the presets, like Debug Logging.
    .can_reset = false,
    .label = "Copy Add-ons and Settings",
    .section = "Troubleshooting",
    .tooltip = "Also copies your other add-ons and settings files to the log folder, for a report.",
    // on_change runs before the menu writes the value back, so it reads the slider's own value.
    .on_change = []() {
      if (debug_copy_setup_setting->GetValue() != 0.f) debug_log::CopySetup();
    },
    .is_visible = []() { return DebugLoggingRowsShown(); },
};

void ApplyDebugLogging(bool on) {
  if (on) {
    debug_log::Start(kBuildFlavor);
    if (debug_copy_setup_setting->GetValue() != 0.f) debug_log::CopySetup();
  } else {
    debug_log::Stop();
  }
}

renodx::utils::settings::Setting* debug_logging_setting = new renodx::utils::settings::Setting{
    .key = "DebugLogging",
    .value_type = renodx::utils::settings::SettingValueType::BOOLEAN,
    .default_value = 0.f,
    // Not reset by the presets, which reset every resettable key.
    .can_reset = false,
    .label = "Debug Logging",
    .section = "Troubleshooting",
    .tooltip =
        "Saves a log for bug reports to the renodx-debug folder next to the game.\n"
        "For a report, zip that folder and send it.\n"
        "Costs a little performance. Turn it on when asked for a report.",
    // on_change runs before the menu writes the value back, so it reads the slider's own value.
    .on_change = []() { ApplyDebugLogging(debug_logging_setting->GetValue() != 0.f); },
    .is_global = true,
    .is_visible = []() { return ExperimentalTabShown(); },
};

bool DebugLoggingRowsShown() {
  return ExperimentalTabShown() && debug_logging_setting->GetValue() != 0.f;
}

const std::string build_date = __DATE__;
const std::string build_time = __TIME__;

// The game's own settings in the debug log: when the log starts, then again each time the game saves
// them. The file's time is looked at every 5 seconds from the present thread (one file query).
std::atomic<uint64_t> game_settings_logged_time = 0;
uint64_t game_settings_checked_ms = 0;

void LogGameSettings() {
  game_settings_logged_time.store(game_settings::WriteTime(), std::memory_order_relaxed);
  const std::string block = game_settings::Block();
  size_t start = 0;
  while (start < block.size()) {
    size_t end = block.find('\n', start);
    if (end == std::string::npos) end = block.size();
    debug_log::Write("%.*s", static_cast<int>(end - start), block.c_str() + start);
    start = end + 1;
  }
}

void OnPresentGameSettings() {
  if (!debug_log::Enabled()) return;
  const uint64_t now_ms = GetTickCount64();
  if (now_ms - game_settings_checked_ms < 5000) return;
  game_settings_checked_ms = now_ms;
  if (game_settings::WriteTime() != game_settings_logged_time.load(std::memory_order_relaxed)) LogGameSettings();
}

// Build, system, place, the game's settings and every setting that differs from its default, for
// pasting into a report.
std::string BuildSupportReport(const renodx::utils::settings::Settings& all_settings) {
  std::string report = "Crimson Desert RenoDX build " + build_date + " " + build_time + " (" + kBuildFlavor + ")\n";
  report += debug_log::HeaderText();
  if (report.back() != '\n') report += '\n';
  // Where the player stands, so the spot a report is about can be gone back to. Left out when
  // the game keeps nothing that fits (the main menu, another version of the game).
  if (const std::string location = position_trail::Line(); !location.empty()) report += "Location: " + location + "\n";
  report += game_settings::Block();
  report += "Changed settings:";
  for (const auto* setting : all_settings) {
    if (setting->key.empty()) continue;
    if (setting->value_type != renodx::utils::settings::SettingValueType::FLOAT
        && setting->value_type != renodx::utils::settings::SettingValueType::INTEGER
        && setting->value_type != renodx::utils::settings::SettingValueType::BOOLEAN) continue;
    const float value = setting->GetValue();
    if (value == setting->default_value) continue;
    char entry[160] = {};
    snprintf(entry, sizeof(entry), " %s=%g", setting->key.c_str(), value);
    report += entry;
  }
  report += "\n";
  return report;
}

float current_settings_mode = 0;

int crimson = 0xD7263D;
int gold = 0xF2C14E;

// Colors
int tone_mapping = gold;
int advanced_tone_mapping = crimson;
int color_grading = gold;
int local_lighting = crimson;
int auto_exposure = gold;
int effects = gold;
int rendering = gold;
int wiprendering = crimson;

// Menu Groupings
#define BASIC         0.f
#define COLOR_GRADING 1.f
#define GRAPHICS      2.f
#define EXPERIMENTAL  3.f
float basic_group = BASIC;
float tone_mapping_group = COLOR_GRADING;
float color_grading_group = COLOR_GRADING;
float local_lighting_group = COLOR_GRADING;
float auto_exposure_group = GRAPHICS;
float effects_group = GRAPHICS;
float rendering_group = GRAPHICS;
float experimental_group = EXPERIMENTAL;

bool ExperimentalTabShown() {
  return current_settings_mode == experimental_group;
}

renodx::utils::settings::Setting* tone_map_peak_nits_setting = nullptr;
renodx::utils::settings::Setting* tone_map_diffuse_white_setting = nullptr;

bool IsGraphicsRecommendedPresetSection(const std::string& section) {
  return section.starts_with("Auto Exposure")
         || section.starts_with("Post Processing")
         || section.starts_with("Sky / Celestial")
         || section.starts_with("Atmosphere / Weather")
         || section.starts_with("World / Materials")
         || section.starts_with("Shadows")
         || section.starts_with("Performance")
         || section.starts_with("Local Lighting");
}

bool IsGraphicsVanillaPresetSection(const std::string& section) {
  return section.starts_with("Auto Exposure")
         || section.starts_with("Post Processing")
         || section.starts_with("Sky / Celestial")
         || section.starts_with("Atmosphere / Weather")
         || section.starts_with("World / Materials")
         || section.starts_with("Shadows")
         || section.starts_with("Performance");
}

bool IsExperimentalPresetSection(const std::string& section) {
  return section.starts_with("Experimental Raytracing")
         || section.starts_with("Aurora")
         || section.starts_with("Sky / Celestial")
         || section.starts_with("Effects")
         || section.starts_with("Capture Tools");
}

bool IsPresetBrightnessSetting(const std::string& key) {
  return key == "ToneMapPeakNits" || key == "ToneMapGameNits";
}

// Grey for the notes and group headers of the Shadows section.
const ImVec4 kMenuDimText(0.55f, 0.55f, 0.55f, 1.0f);
// Orange for a note that says its row needs a game restart.
const ImVec4 kMenuRestartText(1.0f, 0.6f, 0.2f, 1.0f);

// One wrapped note line under a Shadows row: orange when it asks for a game restart, grey otherwise.
bool DrawShadowNote(const char* text, bool restart) {
  ImGui::PushStyleColor(ImGuiCol_Text, restart ? kMenuRestartText : kMenuDimText);
  ImGui::TextWrapped("%s", text);
  ImGui::PopStyleColor();
  return false;
}

// Translate the shadow settings into shader flags once per frame. The matching engine controls
// are in engine/shadows.hpp. Contact Shadows V1 uses the selected reach. V2 traces each pixel,
// treats grass as a partially transparent volume, and keeps thin occluders narrow.
// Buildings and characters beyond the near shadow maps need ray-traced sun shadows. Extend
// the ray-tracing scene's range to cover the selected shadow distance.
namespace shadow_rows {

// Contact Shadows: 0 Vanilla (the game's own), 1 V1 (the contact shadows of the releases up to 2.05), 2 V2 (rebuilt).
float contact = 1.f;
// Contact Shadow Reach: 0 Short, 1 Medium, 2 Long. With Contact Shadows on it selects the shaders' quality tier 1 to 3.
float reach = 1.f;
// Shadow Map Start: 0 to 254 are metres from the camera, where the two per-frame shadow maps start to count next
// to ray tracing (the shaders' SHADOW_MAP_START_STEP); -1, the left end of the row, is Vanilla: the game's own
// rule. Vanilla sits on the left like on the other Shadows rows, although 0 m right next to it is the strongest
// setting and higher numbers lead back toward the game. That rule is not a distance. The game lets a map texel count only when its caster, placed with the map's own
// matrix (_invDynamicShadowViewProj), lies outside a cube of half size 4 + 0.85 x min(100, _shadowAOParams.y) = 89
// (a game option of 100). At the game's own map reach nothing passes, so people
// and animals get no shadow map shadow; with the reach at 60 or 120 m a flock 15 to 45 m away passed. Only the
// lanes with ray traced sun shadows read the row.
constexpr float kMapStartVanilla = -1.f;
constexpr float kMaxMapStart = 254.f;
float map_start = kMapStartVanilla;
// DEV BUILD ONLY (rows not in the menu, set through the control file): -1 follows the rows; 0 to 3 force the
// micro shadow code (0 rebuilt, 1 released, 2 deep grass) or the far contact march (0 game,
// 1 previous tuning, 2 dense, 3 sun reach), to compare them in one frozen frame.
float dev_model = -1.f;
float dev_march = -1.f;
// Read at launch (rt_shadow_range): the library can only be replaced when the game creates its pipeline.
// 0 = the game's own; 1 to 8 = far ray tracing with the scene's range at 150, 200, 300, 400, 600, 800, 1200 m, no limit.
float rt_distance = 0.f;
// Set once the sun shadow ray library has been replaced in this launch. Until then the far path must not read the
// ray traced term past the per-frame shadow maps: the game leaves it untraced there.
std::atomic<bool> far_rt_ready = false;
// What the launch row was when this launch read it: 0 not read yet, 1 off, 2 on.
std::atomic<int> far_rt_read = 0;
// Size of the game's sun shadow library when this launch found it but could not take the copy (0 otherwise): the
// copy was built from another library, so far ray tracing cannot run on this game version.
std::atomic<size_t> far_rt_found_size = 0;
// Sun Shadow Rays row (rt_shadow_range): 0 Vanilla, 1 no ray for sky pixels. Read when the game creates its ray
// tracing pipeline; what this launch runs: 0 not read yet, 1 Vanilla, 2 Skip Sky.
float sun_rays_skip_sky = 0.f;
std::atomic<int> sun_rays_sky_launch = 0;

constexpr uint32_t kOwnedBits =
    CUSTOM_FLAGS2__SHADOW_MAP_START_BIT0 | CUSTOM_FLAGS2__SHADOW_MAP_START_BIT1 | CUSTOM_FLAGS2__SHADOW_MAP_START_BIT2 |
    CUSTOM_FLAGS2__SHADOW_MAP_START_BIT3 | CUSTOM_FLAGS2__LAB_MEDIUM | CUSTOM_FLAGS2__LAB_CROSSING |
    CUSTOM_FLAGS2__LAB_PREVIOUS | CUSTOM_FLAGS2__RT_RANGE_BIT0 |
    CUSTOM_FLAGS2__RT_RANGE_BIT1 | CUSTOM_FLAGS2__LAB_MARCH_BIT0 | CUSTOM_FLAGS2__LAB_MARCH_BIT1 |
    CUSTOM_FLAGS2__LAB_FAR_RT | CUSTOM_FLAGS2__SHADOW_MAP_START_HIGH | CUSTOM_FLAGS2__RT_RANGE_BIT2;

// True when Character Shadow Distance is above the game's own range.
bool CharactersWantFar() { return renodx::games::crimsondesert::engine::shadows::CharacterDistance() > 20.5f; }

// True when this launch started without the longer ray tracing, so a distance row that asks for it waits for a restart.
bool FarRtNeedsRestart() { return !far_rt_ready.load() && far_rt_read.load() == 1; }

// The restart line for right under each of the two distance rows; null while the row is not waiting for one.
const char* BuildingDistanceNote() {
  return rt_distance != 0.f && FarRtNeedsRestart() ? "Restart the game to turn this on." : nullptr;
}
const char* CharacterDistanceNote() {
  return CharactersWantFar() && FarRtNeedsRestart() ? "Restart the game to turn this distance on." : nullptr;
}

// A line for under the two distance rows about what this launch runs; null otherwise. `restart` is set when the
// line is about a game restart.
const char* FarRtNote(bool& restart) {
  restart = false;
  const bool on = rt_distance != 0.f || CharactersWantFar();
  if (far_rt_ready.load()) {
#if RENODX_CRIMSONDESERT_DEV_TOOLS
    return nullptr;  // test builds keep it ready at every launch
#else
    restart = !on;
    return on ? nullptr : "Both distances at Vanilla now. Their frame rate cost stays until the game is restarted.";
#endif
  }
  if (on && far_rt_found_size.load() != 0) {
    return "Not running: this game version is not supported yet.";
  }
  if (on && far_rt_read.load() == 2) {
    return "Not running. It starts with ray traced sun shadows; if it stays off in the world, this game"
           " version is not supported yet.";
  }
  return nullptr;
}

// The line under the Sun Shadow Rays row (orange, about a restart or a game version without the copy); null while
// this launch runs what the row says.
const char* SunRaysNote() {
  const int launch = sun_rays_sky_launch.load();
  const bool on = sun_rays_skip_sky >= 0.5f;
  if (launch == 0) return nullptr;
  if (on && launch == 2 && far_rt_found_size.load() != 0) return "Not running: this game version is not supported yet.";
  if ((launch == 2) != on) return on ? "Restart the game to turn this on." : "Restart the game to turn this off.";
  return nullptr;
}

// A line for under the box fix row when this launch does not match it; null otherwise. `restart` is set when the
// line is about a game restart.
const char* BoxFixNote(bool& restart) {
  const bool on = renodx::games::crimsondesert::engine::shadows::box_fix != 0.f;
  restart = renodx::games::crimsondesert::engine::shadows::BoxFixAtLaunch() != 3;
  switch (renodx::games::crimsondesert::engine::shadows::BoxFixAtLaunch()) {
    case 1: return on ? "Restart the game to turn the fix on." : nullptr;
    case 2: return on ? nullptr : "Still on. It goes off when the game is restarted.";
    case 3: return on ? "Not running: this game version is not supported yet, or something else has already changed it." : nullptr;
    default: return nullptr;
  }
}

// A line for under the two character rows while something else keeps writing the values they set; null otherwise.
const char* CharacterRowsNote() {
  return renodx::games::crimsondesert::engine::shadows::OthersSetCharacterValues()
             ? "Something else is also setting these values and has the last word. Leave one of the two at vanilla."
             : nullptr;
}

// True at the left end of the row: the game's own rule stays.
bool MapStartIsVanilla() { return std::round(map_start) < 0.f; }
// Where the per-frame shadow maps take over, in metres from the camera (shared.h, SHADOW_MAP_START_DISTANCE).
float MapStartDistance() { return std::clamp(std::round(map_start), 0.f, kMaxMapStart); }

// A number row after a change: a typed value is rounded to a whole number and held to the row's limits before it
// is written. Dragging stays inside the slider; typing into it (Ctrl+Click) may go up to the row's `max`.
void TidyNumber(const char* key) {
  auto* setting = renodx::utils::settings::FindSetting(key);
  if (setting == nullptr) return;
  setting->Set(std::clamp(std::round(setting->value), setting->min, setting->max));
}

// These rows were once saved as a step of a list. They are numbers now and saved under new names; a saved step is
// carried over once, while the new name has nothing yet. The step that was the game's own number as a distance of
// ours (people at 50 m) moves one metre up: that number is Vanilla now.
void CarryOverSavedSteps() {
  struct Row {
    const char* old_key;
    const char* key;
    std::vector<float> steps;
    bool is_global;
  };
  static const Row rows[] = {
      {"CharacterShadowRange", "CharacterShadowDistance", {50.f, 0.f, 1.f, 5.f, 10.f, 20.f, 30.f, 51.f, 75.f, 100.f, 140.f, 160.f, 200.f}, true},
      {"CharacterShadowCount", "CharacterShadowBodies", {30.f, 60.f, 90.f, 120.f, 180.f, 240.f}, true},
      {"ShadowMapStart", "ShadowMapStartDistance", {kMapStartVanilla, 0.f, 2.f, 5.f, 10.f, 15.f, 20.f, 25.f, 30.f, 40.f, 50.f, 60.f, 80.f, 100.f, 120.f, 150.f}, false},
      {"ShadowMapReach", "ShadowMapReachDistance", {30.f, 45.f, 60.f, 90.f, 120.f, 180.f, 250.f}, true},
      {"BounceLightSamples", "BounceLightSampleCount", {8.f, 7.f, 6.f, 5.f, 4.f, 3.f, 2.f}, false},
  };
  for (const auto& row : rows) {
    const int first = row.is_global ? 0 : 1;
    const int last = row.is_global ? 0 : 9;
    for (int profile = first; profile <= last; ++profile) {
      const std::string section = profile == 0 ? renodx::utils::settings::global_name : renodx::utils::settings::GetPresetName(profile);
      float number = 0.f;
      int step = 0;
      if (reshade::get_config_value(nullptr, section.c_str(), row.key, number)) continue;
      if (!reshade::get_config_value(nullptr, section.c_str(), row.old_key, step)) continue;
      step = std::clamp(step, 0, static_cast<int>(row.steps.size()) - 1);
      reshade::set_config_value(nullptr, section.c_str(), row.key, row.steps[step]);
    }
  }
}

// One bar from the camera outward, 0 to 200 m, for the sun shadows of people and animals: where they are ray traced,
// where the shadow maps draw them, where both do and where neither does. It shows the rows under it and takes no
// input. The shadow maps end at Shadow Map Reach.
bool DrawRangeBar() {
  constexpr float kEnd = 200.f;
  const float maps_end = (std::min)(renodx::games::crimsondesert::engine::shadows::MapReach(), kEnd);
  const float traced = (std::min)(renodx::games::crimsondesert::engine::shadows::TracedPeopleDistance(), kEnd);
  // At Vanilla the bar shows no shadow map range: at the game's own reach its rule lets nothing through.
  const float maps = MapStartIsVanilla() ? maps_end : (std::min)(MapStartDistance(), maps_end);
  const float width = (std::max)(160.f, ImGui::GetContentRegionAvail().x);
  const float height = ImGui::GetFrameHeight() * 0.8f;
  const ImVec2 at = ImGui::GetCursorScreenPos();
  ImDrawList* draw = ImGui::GetWindowDrawList();
  const auto x = [&](float metres) { return at.x + width * std::clamp(metres / kEnd, 0.f, 1.f); };
  const auto span = [&](float from, float to, ImU32 color) {
    if (to > from) draw->AddRectFilled(ImVec2(x(from), at.y), ImVec2(x(to), at.y + height), color);
  };
  constexpr ImU32 kNeither = IM_COL32(70, 70, 70, 255);
  constexpr ImU32 kTraced = IM_COL32(226, 148, 52, 255);
  constexpr ImU32 kMaps = IM_COL32(72, 132, 208, 255);
  constexpr ImU32 kBoth = IM_COL32(140, 190, 120, 255);
  span(0.f, kEnd, kNeither);
  span(0.f, (std::min)(traced, maps), kTraced);
  span(maps, (std::min)(traced, maps_end), kBoth);
  span((std::max)(traced, maps), maps_end, kMaps);
  span(maps_end, traced, kTraced);  // nothing unless tracing reaches past the maps' end
  for (float mark = 50.f; mark < kEnd; mark += 50.f) {
    draw->AddLine(ImVec2(x(mark), at.y), ImVec2(x(mark), at.y + height), IM_COL32(20, 20, 20, 160));
  }
  ImGui::Dummy(ImVec2(width, height));
  ImGui::PushStyleColor(ImGuiCol_Text, kMenuDimText);
  ImGui::TextWrapped("People and animals, 0 to 200 m from the camera. Orange: ray traced. Blue: shadow maps. "
                     "Green: both. Grey: no sun shadow. Marks every 50 m.");
  ImGui::PopStyleColor();
  return false;
}

// Once per present.
void Tick() {
  uint32_t bits = 0u;
  uint32_t tier = 0u;
  if (renodx::utils::settings::preset_index != 0) {  // the Off profile runs the game's own shadows
    const int kind = static_cast<int>(contact + 0.5f);
    if (kind > 0) tier = static_cast<uint32_t>(std::clamp(static_cast<int>(reach + 0.5f), 0, 2)) + 1u;
    if (kind <= 1) {
      bits |= CUSTOM_FLAGS2__LAB_PREVIOUS;
    } else {
      bits |= CUSTOM_FLAGS2__LAB_MEDIUM | CUSTOM_FLAGS2__LAB_CROSSING | CUSTOM_FLAGS2__LAB_MARCH_BIT0;
    }
    const int rt = static_cast<int>(rt_distance + 0.5f);
    if ((rt > 0 || CharactersWantFar()) && far_rt_ready.load()) {
      bits |= CUSTOM_FLAGS2__LAB_FAR_RT;
      // The scene is traced at least as far as the people in it: the first range step (150, 200, 300, 400 m) that
      // covers the character row.
      const float people_distance = renodx::games::crimsondesert::engine::shadows::CharacterDistance();
      const int people = people_distance > 300.5f ? 3 : people_distance > 200.5f ? 2 : people_distance > 150.5f ? 1 : 0;  // NOLINT(readability-avoid-nested-conditional-operator)
      const int step = std::max(std::clamp(rt - 1, 0, 7), CharactersWantFar() ? people : 0);
      if ((step & 1) != 0) bits |= CUSTOM_FLAGS2__RT_RANGE_BIT0;
      if ((step & 2) != 0) bits |= CUSTOM_FLAGS2__RT_RANGE_BIT1;
      if ((step & 4) != 0) bits |= CUSTOM_FLAGS2__RT_RANGE_BIT2;
    }
    // 0 keeps the game's own hand-over; 1 to 255 are 0 to 254 m.
    const uint32_t start = MapStartIsVanilla() ? 0u : static_cast<uint32_t>(MapStartDistance()) + 1u;
    if ((start & 1u) != 0u) bits |= CUSTOM_FLAGS2__SHADOW_MAP_START_BIT0;
    if ((start & 2u) != 0u) bits |= CUSTOM_FLAGS2__SHADOW_MAP_START_BIT1;
    if ((start & 4u) != 0u) bits |= CUSTOM_FLAGS2__SHADOW_MAP_START_BIT2;
    if ((start & 8u) != 0u) bits |= CUSTOM_FLAGS2__SHADOW_MAP_START_BIT3;
    bits |= ((start >> 4u) & 15u) << 26u;  // CUSTOM_FLAGS2__SHADOW_MAP_START_HIGH
    if (dev_model >= 0.f) {
      bits &= ~(CUSTOM_FLAGS2__LAB_PREVIOUS | CUSTOM_FLAGS2__LAB_MEDIUM | CUSTOM_FLAGS2__LAB_CROSSING);
      const int model = static_cast<int>(dev_model + 0.5f);
      if (model == 1) bits |= CUSTOM_FLAGS2__LAB_PREVIOUS;
      if (model >= 2) bits |= CUSTOM_FLAGS2__LAB_MEDIUM | CUSTOM_FLAGS2__LAB_CROSSING;
    }
    if (dev_march >= 0.f) {
      bits &= ~(CUSTOM_FLAGS2__LAB_MARCH_BIT0 | CUSTOM_FLAGS2__LAB_MARCH_BIT1);
      const int march = static_cast<int>(dev_march + 0.5f);
      if ((march & 1) != 0) bits |= CUSTOM_FLAGS2__LAB_MARCH_BIT0;
      if ((march & 2) != 0) bits |= CUSTOM_FLAGS2__LAB_MARCH_BIT1;
    }
  }
  const uint32_t word = CUSTOM_FLAGS2_AS_UINT;
  const uint32_t next = (word & ~kOwnedBits) | bits;
  if (next != word) shader_injection.custom_flags_2 = std::bit_cast<float>(next);
  constexpr uint32_t kTierBits = CUSTOM_FLAGS__MICRO_SHADOW_QUALITY_BIT0 | CUSTOM_FLAGS__MICRO_SHADOW_QUALITY_BIT1;
  const uint32_t tier_bits = ((tier & 1u) != 0u ? CUSTOM_FLAGS__MICRO_SHADOW_QUALITY_BIT0 : 0u) |
                             ((tier & 2u) != 0u ? CUSTOM_FLAGS__MICRO_SHADOW_QUALITY_BIT1 : 0u);
  const uint32_t flags = CUSTOM_FLAGS_AS_UINT;
  const uint32_t next_flags = (flags & ~kTierBits) | tier_bits;
  if (next_flags != flags) shader_injection.custom_flags = std::bit_cast<float>(next_flags);
}

// The preset buttons of the Shadows section: 0 Vanilla, 1 V1 (Recommended), 2 V2 (WIP), 3 Max (WIP). The menu's own
// Recommended and Vanilla buttons use 1 and 0 for this section, so they give the same rows as the buttons here.
// Defined after the settings list, which it walks.
void ApplyPreset(int preset);

}  // namespace shadow_rows

renodx::utils::settings::Settings settings = {
    new renodx::utils::settings::Setting{
        .key = "SettingsMode",
        .binding = &current_settings_mode,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 0.f,
        .can_reset = false,
        .label = "Settings Mode",
        .labels = {"Basic", "Color Grading", "Graphics", "Experimental"},
        .is_global = true,
    },
    // ----------------Basic Menu Presets - Controls everything------------------
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::BUTTON,
        .label = "Recommended",
        .section = "Presets",
        .group = "button-line-1",
        .tooltip = "Default settings",
        .on_change = []() {
          for (auto setting : settings) {
            if (setting->key.empty()) continue;
            if (!setting->can_reset) continue;
            if (IsPresetBrightnessSetting(setting->key)) continue;
            renodx::utils::settings::UpdateSetting(setting->key, setting->default_value);
          }
          shadow_rows::ApplyPreset(1); },
        .is_visible = []() { return current_settings_mode == basic_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::BUTTON,
        .label = "Vanilla",
        .section = "Presets",
        .group = "button-line-1",
        .tooltip = "Sets everything to Vanilla values and behavior",
        .on_change = []() {
          for (auto* setting : settings) {
            if (setting->key.empty()) continue;
            if (!setting->can_reset) continue;
            if (IsPresetBrightnessSetting(setting->key)) continue;
            if (VANILLA_VALUES.contains(setting->key)) {
              renodx::utils::settings::UpdateSetting(setting->key, VANILLA_VALUES.at(setting->key));
              continue;
            }
            renodx::utils::settings::UpdateSetting(setting->key, setting->default_value);
          }
          shadow_rows::ApplyPreset(0); },
        .is_visible = []() { return current_settings_mode == basic_group; },
    },
    // ------------------------End Basic Presets--------------------------------
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::BUTTON,
        .label = "Recommended",
        .section = "Grading Presets",
        .group = "button-line-1",
        .tooltip = "Default settings, which are our hand-tuned adjustments that we feel look good.",
        .on_change = []() {
          for (auto setting : settings) {
            if (setting->key.empty()) continue;
            if (!setting->can_reset) continue;
            if (IsPresetBrightnessSetting(setting->key)) continue;
            if (!setting->section.starts_with("Tone Mapping")
                && !setting->section.starts_with("Color Grading")
                && !setting->section.starts_with("Local Lighting")) continue;
            renodx::utils::settings::UpdateSetting(setting->key, setting->default_value);
          } },
        .is_visible = []() { return current_settings_mode == color_grading_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::BUTTON,
        .label = "Neutral",
        .section = "Grading Presets",
        .group = "button-line-1",
        .tooltip = "Neutral color and contrast.",
        .on_change = []() {
          for (auto* setting : settings) {
            if (setting->key.empty()) continue;
            if (!setting->can_reset) continue;
            if (IsPresetBrightnessSetting(setting->key)) continue;
            if (!setting->section.starts_with("Tone Mapping")
                && !setting->section.starts_with("Color Grading")
                && !setting->section.starts_with("Local Lighting")) continue;
            if (NEUTRAL_VALUES.contains(setting->key)) {
              renodx::utils::settings::UpdateSetting(setting->key, NEUTRAL_VALUES.at(setting->key));
              continue;
            }
            renodx::utils::settings::UpdateSetting(setting->key, setting->default_value);
          } },
        .is_visible = []() { return current_settings_mode == color_grading_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::BUTTON,
        .label = "HDR Look",
        .section = "Grading Presets",
        .group = "button-line-1",
        .tooltip = "Preset values that align with people's expectations for how HDR should look. Does not work well in SDR.",
        .on_change = []() {
          for (auto* setting : settings) {
            if (setting->key.empty()) continue;
            if (!setting->can_reset) continue;
            if (IsPresetBrightnessSetting(setting->key)) continue;
            if (!setting->section.starts_with("Tone Mapping")
                && !setting->section.starts_with("Color Grading")
                && !setting->section.starts_with("Local Lighting")) continue;
            if (HDR_LOOK_VALUES.contains(setting->key)) {
              renodx::utils::settings::UpdateSetting(setting->key, HDR_LOOK_VALUES.at(setting->key));
              continue;
            }
            renodx::utils::settings::UpdateSetting(setting->key, setting->default_value);
          } },
        .is_visible = []() { return current_settings_mode == color_grading_group && hdr_settings_toggle == 1; },
    },
    new renodx::utils::settings::Setting{
        .key = "ToneMapType",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS__TONE_MAP_TYPE},
        .can_reset = true,
        .label = "Tone Mapper",
        .section = "Tone Mapping",
        .tooltip = "Sets the tone mapper type."
                   "\nVanilla SDR uses AgX."
                   "\nVanilla HDR uses ACESv2 tone mapper with in-game sliders."
                   "\nPsychoV uses a custom psychovisual tone mapping system.",
        .labels = {"Vanilla (AgX SDR/ACESv2 HDR)", "PsychoV Custom"},
        .tint = tone_mapping,
        .parse = [](float value) { return value; },
        .is_visible = []() { return current_settings_mode == tone_mapping_group; },
    },
    tone_map_peak_nits_setting = new renodx::utils::settings::Setting{
        .key = "ToneMapPeakNits",
        .binding = &shader_injection.peak_white_nits,
        .default_value = 1000.f,
        .can_reset = true,
        .label = "Peak Brightness",
        .section = "Tone Mapping",
        .tooltip = "Sets the value of peak white in nits",
        .tint = tone_mapping,
        .min = 80.f,
        .max = 4000.f,
        .is_enabled = []() { return RENODX_TONE_MAP_TYPE != 0; },
        .is_visible = []() { return hdr_settings_toggle == 1 && (current_settings_mode == basic_group || current_settings_mode == tone_mapping_group); },
    },
    // new renodx::utils::settings::Setting{
    //     .value_type = renodx::utils::settings::SettingValueType::TEXT,
    //     .label = "Adjust brightness with the perceptual auto exposure controls.\n",
    //     .section = "Tone Mapping",
    //     //.tint = tone_mapping,
    //     .is_visible = []() { return hdr_settings_toggle == 1 && ((current_settings_mode == basic_group || current_settings_mode == tone_mapping_group) && IMPROVED_AUTO_EXPOSURE == 2); },
    // },
    tone_map_diffuse_white_setting = new renodx::utils::settings::Setting{
        .key = "ToneMapGameNits",
        .binding = &shader_injection.diffuse_white_nits,
        .default_value = 203.f,
        .can_reset = true,
        .label = "Game Brightness",
        .section = "Tone Mapping",
        .tooltip = "Sets the value of 100% white in nits",
        .tint = tone_mapping,
        .min = 80.f,
        .max = 500.f,
        .is_enabled = []() { return RENODX_TONE_MAP_TYPE != 0; },
        .is_visible = []() { return hdr_settings_toggle == 1 && (current_settings_mode == basic_group || current_settings_mode == tone_mapping_group); },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::TEXT,
        .label = "Adjust UI brightness with the in-game slider.\n",
        .section = "Tone Mapping",
        //.tint = tone_mapping,
        .is_visible = []() { return hdr_settings_toggle == 1 && (current_settings_mode == basic_group || current_settings_mode == tone_mapping_group); },
    },
    new renodx::utils::settings::Setting{
        .key = "SDRBlackCrushFix",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS__SDR_BLACK_CRUSH_FIX},
        .label = "Gamma",
        .section = "Tone Mapping",
        .tooltip = "Adjusts the game's final encoding. This should match the gamma used by your display. If you aren't sure, 2.2 is probably correct.",
        .labels = {"sRGB", "2.2"},
        .tint = tone_mapping,
        //.is_enabled = []() { return RENODX_TONE_MAP_TYPE != 0; },
        .is_visible = []() { return hdr_settings_toggle == 0 && (current_settings_mode == basic_group || current_settings_mode == tone_mapping_group); },
    },
    //     new renodx::utils::settings::Setting{
    //     .key = "ColorGradeStrength",
    //     .binding = &shader_injection.color_grade_strength,
    //     .default_value = 100.f,
    //     .label = "Pre-Tonemap Grade Strength",
    //     .section = "Advanced Tone Mapping Properties",
    //     .tooltip = "Adjusts how much of the game's dynamic grading applies to the image.",
    //     .max = 100.f,
    //     .is_enabled = []() { return RENODX_TONE_MAP_TYPE != 0; },
    //     .parse = [](float value) { return value * 0.01f; },
    //     .is_visible = []() { return current_settings_mode >= 1 && hdr_settings_toggle == 1; },
    // },
    new renodx::utils::settings::Setting{
        .key = "ColorGradeExposure",
        .binding = &shader_injection.tone_map_exposure,
        .default_value = 1.f,
        .label = "Exposure",
        .section = "Color Grading",
        .tint = color_grading,
        .max = 2.f,
        .format = "%.2f",
        .is_enabled = []() { return RENODX_TONE_MAP_TYPE != 0; },
        .is_visible = []() { return current_settings_mode == color_grading_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "ColorGradeHighlights",
        .binding = &shader_injection.tone_map_highlights,
        .default_value = 50.f,
        .label = "Highlights",
        .section = "Color Grading",
        .tint = color_grading,
        .max = 100.f,
        .is_enabled = []() { return RENODX_TONE_MAP_TYPE != 0; },
        .parse = [](float value) { return value * 0.02f; },
        .is_visible = []() { return current_settings_mode == color_grading_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "ColorGradeShadows",
        .binding = &shader_injection.tone_map_shadows,
        .default_value = 50.f,
        .label = "Shadows",
        .section = "Color Grading",
        .tint = color_grading,
        .max = 100.f,
        .is_enabled = []() { return RENODX_TONE_MAP_TYPE != 0; },
        .parse = [](float value) { return value * 0.02f; },
        .is_visible = []() { return current_settings_mode == color_grading_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "ColorGradeContrast",
        .binding = &shader_injection.tone_map_contrast,
        .default_value = 60.f,
        .label = "Contrast",
        .section = "Color Grading",
        .tint = color_grading,
        .max = 100.f,
        .is_enabled = []() { return RENODX_TONE_MAP_TYPE != 0.f; },
        .parse = [](float value) { return value * 0.02f; },
        .is_visible = []() { return current_settings_mode == color_grading_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "ColorGradeSaturation",
        .binding = &shader_injection.tone_map_saturation,
        .default_value = 55.f,
        .label = "Saturation",
        .section = "Color Grading",
        .tint = color_grading,
        .max = 100.f,
        .is_enabled = []() { return RENODX_TONE_MAP_TYPE != 0; },
        .parse = [](float value) { return value * 0.02f; },
        .is_visible = []() { return current_settings_mode == color_grading_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "ColorGradeHighlightSaturation",
        .binding = &shader_injection.tone_map_highlight_saturation,
        .default_value = 50.f,
        .label = "Highlight Saturation",
        .section = "Color Grading",
        .tooltip = "Adds or removes color from highlights.",
        .tint = color_grading,
        .max = 100.f,
        .is_enabled = []() { return RENODX_TONE_MAP_TYPE != 0; },
        .parse = [](float value) { return value * 0.02f; },
        .is_visible = []() { return current_settings_mode == color_grading_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "ToneMapFlare",
        .binding = &shader_injection.tone_map_flare,
        .default_value = 0.f,
        .label = "Flare",
        .section = "Color Grading",
        .tooltip = "Raises shadow contrast response in the PsychoV tone mapper.",
        .tint = color_grading,
        .max = 100.f,
        .is_enabled = []() { return RENODX_TONE_MAP_TYPE != 0.f; },
        .parse = [](float value) { return value * 0.0005f; },
        .is_visible = []() { return current_settings_mode == color_grading_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "ToneMapHueRestore",
        .binding = &shader_injection.tone_map_hue_restore,
        .default_value = 100.f,
        .label = "Hue Restore",
        .section = "Color Grading",
        .tooltip = "Hue retention strength.",
        .tint = tone_mapping,
        .min = 0.f,
        .max = 100.f,
        .is_enabled = []() { return RENODX_TONE_MAP_TYPE != 0; },
        .parse = [](float value) { return value * 0.01f; },
        .is_visible = []() { return current_settings_mode == color_grading_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "ToneMapBlowout",
        .binding = &shader_injection.tone_map_blowout,
        .default_value = 0.f,
        .label = "Blowout",
        .section = "Color Grading",
        .tooltip = "Desaturates the brightest portions of the image, also relative to peak brightness.",
        .tint = tone_mapping,
        .max = 100.f,
        .is_enabled = []() { return RENODX_TONE_MAP_TYPE != 0; },
        .parse = [](float value) { return fmax(value * 0.01f, 0.000001f); },
        .is_visible = []() { return current_settings_mode == color_grading_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "CustomToneMapMidgrayAdjust",
        .binding = &shader_injection.custom_tone_map_midgray_adjust,
        .default_value = 50.f,
        .label = "Original Midgray",
        .section = "Color Grading",
        .tooltip = "Controls matching mid-gray of the SDR tone mapper. Applies to Vanilla/Custom AE only. 100 = Vanilla, 0 = Neutral.",
        .tint = tone_mapping,
        .max = 100.f,
        .is_enabled = []() { return RENODX_TONE_MAP_TYPE != 0 && IMPROVED_AUTO_EXPOSURE != 2.f; },
        .parse = [](float value) { return value * 0.01f; },
        .is_visible = []() { return current_settings_mode == color_grading_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "ColorGradeWhitePointKelvin",
        .binding = &shader_injection.color_temp_kelvin,
        .default_value = 65.f,
        .can_reset = true,
        .label = "White Point",
        .section = "Color Grading",
        .tooltip = "Adjusts white point.\n"
                   "6500 K = neutral. Higher values are cooler, lower values are warmer.",
        .tint = color_grading,
        .min = 40.f,
        .max = 93.f,
        .format = "%.0f00K",  // Written this way to increment by 100s
        .is_visible = []() { return current_settings_mode == color_grading_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::BUTTON,
        .label = "Recommended",
        .section = "Graphics Presets",
        .group = "button-line-1",
        //.is_enabled = []() { return shader_injection.last_is_hdr; },
        .tooltip = "Settings built and tested at max settings with Ray Reconstruction. There may be graphical issues with other configurations.",
        .on_change = []() {
          for (auto* setting : settings) {
            if (setting->key.empty()) continue;
            if (!setting->can_reset) continue;
            if (IsPresetBrightnessSetting(setting->key)) continue;
            // Rows saved for every profile count too; the Shadows ones are left to the Shadows preset below.
            if (setting->is_global && setting->section.starts_with("Shadows")) continue;
            if (!IsGraphicsRecommendedPresetSection(setting->section)) continue;
            if (!setting->section.starts_with("Local Lighting")
                && setting->is_visible != nullptr
                && !setting->is_visible()) continue;
            renodx::utils::settings::UpdateSetting(setting->key, setting->default_value);
          }
          shadow_rows::ApplyPreset(1); },
        .is_visible = []() { return current_settings_mode == 2.f; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::BUTTON,
        .label = "Vanilla",
        .section = "Graphics Presets",
        .group = "button-line-1",
        //.is_enabled = []() { return shader_injection.last_is_hdr; },
        .on_change = []() {
          for (auto* setting : settings) {
            if (setting->key.empty()) continue;
            if (!setting->can_reset) continue;
            if (IsPresetBrightnessSetting(setting->key)) continue;
            // Rows saved for every profile count too; the Shadows ones are left to the Shadows preset below.
            if (setting->is_global && setting->section.starts_with("Shadows")) continue;
            if (!IsGraphicsVanillaPresetSection(setting->section)) continue;
            if (setting->is_visible != nullptr && !setting->is_visible()) continue;
            if (VANILLA_VALUES.contains(setting->key)) {
              renodx::utils::settings::UpdateSetting(setting->key, VANILLA_VALUES.at(setting->key));
              continue;
            }
            renodx::utils::settings::UpdateSetting(setting->key, setting->default_value);
          }
          shadow_rows::ApplyPreset(0); },
        .is_visible = []() { return current_settings_mode == 2.f; },
    },
    new renodx::utils::settings::Setting{
        .key = "LocalLightHueCorrection",
        .binding = &shader_injection.local_light_hue_correction,
        .default_value = 0.f,
        .can_reset = true,
        .label = "Flame Hue Correction",
        .section = "Local Lighting",
        .tooltip = "Corrects pink/red flame and torch colors toward warm orange/yellow.\n"
                   "Uses MacLeod-Boynton chromaticity rotation in Stockman-Sharp LMS.\n"
                   "0 = no correction (vanilla pink/red), 100 = full warm fire hue.",
        .tint = local_lighting,
        .max = 100.f,
        .parse = [](float value) { return value * 0.01f; },
        .is_visible = []() { return current_settings_mode == local_lighting_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "LocalLightSaturation",
        .binding = &shader_injection.local_light_saturation,
        .default_value = 50.f,
        .can_reset = true,
        .label = "Flame Saturation",
        .section = "Local Lighting",
        .tooltip = "Adjusts saturation of local light sources (fire, torches, braziers).\n"
                   "Controls MacLeod-Boynton purity distance from achromatic axis.\n"
                   "0 = fully desaturated, 50 = unchanged, 100 = maximum saturation.",
        .tint = local_lighting,
        .max = 100.f,
        .parse = [](float value) { return value * 0.02f; },
        .is_visible = []() { return current_settings_mode == local_lighting_group; },
    },
    // new renodx::utils::settings::Setting{
    //     .value_type = renodx::utils::settings::SettingValueType::TEXT,
    //     .label = "Alternative Auto Exposure was made with HDR output + max settings + RR in mind (other settings may result in overly dark or blown out scenes). It fixes nuclear highlight issues whilst also making night scenes actually dark\n",
    //     .section = "Auto Exposure",
    //     //.tint = auto_exposure,
    //     .is_visible = []() { return current_settings_mode >= 1.f; },
    // },
    new renodx::utils::settings::Setting{
        .key = "ImprovedAutoExposure",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 2.f,
        .packed_values = {0u, CUSTOM_FLAGS__IMPROVED_AUTO_EXPOSURE, CUSTOM_FLAGS__IMPROVED_AUTO_EXPOSURE_PERCEPTUAL},
        .can_reset = true,
        .label = "Auto Exposure",
        .section = "Auto Exposure",
        .tooltip = "Enables control over the brightness of dark and bright scenes.\nCustom provides control over dark and bright scene brightness, anchored in vanilla behavior.\nCustom Perceptual uses a more advanced system that attempts to emulate the human eye, and is meant to work with PsychoV.",
        .labels = {"Vanilla", "Custom", "Perceptual (PsychoV)"},
        .tint = auto_exposure,
        .is_visible = []() { return current_settings_mode == auto_exposure_group; },
        .changed_in = "2.07",
    },
    //     new renodx::utils::settings::Setting{
    //     .key = "AE_DarkPowerOutdoor",
    //     .binding = &shader_injection.ae_dark_power_outdoor,
    //     .default_value = 50.f,
    //     .can_reset = true,
    //     .label = "Low Light Exposure Limit",
    //     .section = "Auto Exposure",
    //     .tooltip = "Adjusts the max exposure value that can be applied, controlling how dark the game is allowed to get.",
    //     .tint = auto_exposure,
    //     .max = 100.f,
    //     .is_enabled = []() { return IMPROVED_AUTO_EXPOSURE > 0; },
    //     .parse = [](float value) { return value * 0.01f; },
    //     .is_visible = []() { return current_settings_mode >= 1.f; },
    //     //.is_visible = []() { return debug; },
    // },
    new renodx::utils::settings::Setting{
        .key = "AE_DynamismHigh",
        .binding = &shader_injection.ae_dynamism_high,
        .default_value = 40.f,
        .can_reset = true,
        .label = "Auto Exposure Darkness",
        .section = "Auto Exposure",
        .tooltip = "Controls brightness level of dark scenes. 50 = neutral",
        .tint = auto_exposure,
        .max = 100.f,
        .is_enabled = []() { return IMPROVED_AUTO_EXPOSURE == 1.f; },
        .parse = [](float value) { return value * 0.02f; },
        .is_visible = []() { return current_settings_mode == auto_exposure_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "AE_DynamismLow",
        .binding = &shader_injection.ae_dynamism_low,
        .default_value = 50.f,
        .can_reset = true,
        .label = "Auto Exposure Brightness",
        .section = "Auto Exposure",
        .tooltip = "Controls brightness level of bright scenes. 50 = neutral",
        .tint = auto_exposure,
        .max = 100.f,
        .is_enabled = []() { return IMPROVED_AUTO_EXPOSURE == 1.f; },
        .parse = [](float value) { return value * 0.02f; },
        .is_visible = []() { return current_settings_mode == auto_exposure_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "AE_Speed",
        .binding = &shader_injection.ae_speed,
        .default_value = 50.f,
        .can_reset = true,
        .label = "Adaptation Speed",
        .section = "Auto Exposure",
        .tooltip = "Controls the speed of Custom auto exposure adaptation. 0 = Vanilla speed",
        .tint = auto_exposure,
        .max = 100.f,
        .is_enabled = []() { return IMPROVED_AUTO_EXPOSURE == 1; },
        .parse = [](float value) { return value * 0.01f; },
        .is_visible = []() { return current_settings_mode == auto_exposure_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "AE_PerceptualMinBrightness",
        .binding = &shader_injection.ae_perceptual_min_brightness,
        .default_value = 0.2f,
        .can_reset = true,
        .label = "Minimum Brightness",
        .section = "Auto Exposure",
        .tooltip = "Minimum brightness bound for Perceptual.\nValues are percentages of diffuse white.\n0 = no minimum bound.\nWith both min and max at 0, Perceptual targets its adapted field directly.",
        .tint = auto_exposure,
        .min = 0.f,
        .max = 4.f,
        .format = "%.2f%%",
        .is_enabled = []() { return IMPROVED_AUTO_EXPOSURE == 2.f; },
        .parse = [](float value) { return value * 0.01f; },
        .is_visible = []() { return current_settings_mode == auto_exposure_group; },
        .changed_in = "2.06",
    },
    new renodx::utils::settings::Setting{
        .key = "AE_PerceptualMaxBrightness",
        .binding = &shader_injection.ae_perceptual_max_brightness,
        .default_value = 7.f,
        .can_reset = true,
        .label = "Maximum Brightness",
        .section = "Auto Exposure",
        .tooltip = "Maximum brightness bound for Perceptual.\nValues are percentages of diffuse white.\n0 = no maximum bound.\nWith both min and max at 0, Perceptual targets its adapted field directly.",
        .tint = auto_exposure,
        .min = 0.f,
        .max = 30.f,
        .format = "%.0f%%",
        .is_enabled = []() { return IMPROVED_AUTO_EXPOSURE == 2.f; },
        .parse = [](float value) { return value * 0.01f; },
        .is_visible = []() { return current_settings_mode == auto_exposure_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "AE_DarkToLightTime",
        .binding = &shader_injection.ae_dark_to_light_time,
        .default_value = 0.6f,
        .can_reset = true,
        .label = "Short-Term Adaptation",
        .section = "Auto Exposure",
        .tooltip = "Controls the short adaptation time constant in Perceptual.\nUsed directly for brightening, and as the fast branch for darkening before bleaching becomes significant.\nLower values react faster to short scene changes.\nHigher values reduce snapping and transient flicker.",
        .tint = auto_exposure,
        .min = 0.05f,
        .max = 20.f,
        .format = "%.2f s",
        .is_enabled = []() { return IMPROVED_AUTO_EXPOSURE == 2.f; },
        .is_visible = []() { return current_settings_mode == auto_exposure_group; },
        .is_logarithmic = true,
        .changed_in = "2.07",
    },
    new renodx::utils::settings::Setting{
        .key = "AE_LightToDarkTime",
        .binding = &shader_injection.ae_light_to_dark_time,
        .default_value = 1.2f,
        .can_reset = true,
        .label = "Long-Term Adaptation",
        .section = "Auto Exposure",
        .tooltip = "Controls the slow dark-adaptation time constant in Perceptual.\nThe actual darkening rate blends from Short-Term Adaptation toward this value using the Rushton-Henry bleached fraction of the previous adaptation state.\nLower values settle to the new scene sooner.\nHigher values preserve longer recovery only after very bright preadaptation.",
        .tint = auto_exposure,
        .min = 0.5f,
        .max = 90.f,
        .format = "%.1f s",
        .is_enabled = []() { return IMPROVED_AUTO_EXPOSURE == 2.f; },
        .is_visible = []() { return current_settings_mode == auto_exposure_group; },
        .is_logarithmic = true,
        .changed_in = "2.07",
    },
    new renodx::utils::settings::Setting{
        .key = "AE_EnvironmentBias",
        .binding = &shader_injection.ae_environment_bias,
        .default_value = 0.f,
        .can_reset = true,
        .label = "Environment Bias",
        .section = "Auto Exposure",
        .tooltip = "Controls how strongly Perceptual follows the game's own exposure limits.\n0 = ignore them.\n100 = follow them fully.",
        .tint = auto_exposure,
        .max = 100.f,
        .is_enabled = []() { return IMPROVED_AUTO_EXPOSURE == 2.f; },
        .parse = [](float value) { return value * 0.01f; },
        .is_visible = []() { return current_settings_mode == auto_exposure_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "AE_TargetSmoothing",
        .binding = &shader_injection.ae_target_smoothing_time,
        .default_value = 100.f,
        .can_reset = true,
        .label = "Metering Delay",
        .section = "Auto Exposure",
        .tooltip = "Smooths measured scene brightness before auto exposure reacts.\nValues are in milliseconds.\n0 = off.\nHigher values reduce pulsing but make the meter react more slowly.",
        .tint = auto_exposure,
        .min = 0.f,
        .max = 1000.f,
        .format = "%.0f ms",
        .is_enabled = []() { return IMPROVED_AUTO_EXPOSURE > 0.f; },
        .parse = [](float value) { return value * 0.001f; },
        .is_visible = []() { return current_settings_mode == auto_exposure_group; },
        .changed_in = "2.07",
    },
    // new renodx::utils::settings::Setting{
    //     .key = "AE_DarkPowerIndoor",
    //     .binding = &shader_injection.ae_dark_power_indoor,
    //     .default_value = 55.f,
    //     .can_reset = true,
    //     .label = "Dark Power (Indoor)",
    //     .section = "Auto Exposure",
    //     .tooltip = "Controls how aggressively auto exposure compensates for dark indoor scenes.\n"
    //                "Lower = less brightening of dark areas.",
    //     .tint = auto_exposure,
    //     .max = 100.f,
    //     .is_enabled = []() { return IMPROVED_AUTO_EXPOSURE > 1; },
    //     .parse = [](float value) { return value * 0.01f; },
    //     .is_visible = []() { return debug; },
    // },
    // new renodx::utils::settings::Setting{
    //     .key = "AE_BrightPowerOutdoor",
    //     .binding = &shader_injection.ae_bright_power_outdoor,
    //     .default_value = 100.f,
    //     .can_reset = true,
    //     .label = "Bright Power (Outdoor)",
    //     .section = "Auto Exposure",
    //     .tooltip = "Controls how aggressively auto exposure compensates for bright outdoor scenes.\n"
    //                "Lower = less dimming of bright areas.",
    //     .tint = auto_exposure,
    //     .max = 150.f,
    //     .is_enabled = []() { return IMPROVED_AUTO_EXPOSURE > 1; },
    //     .parse = [](float value) { return value * 0.01f; },
    //     .is_visible = []() { return debug; },
    // },
    // new renodx::utils::settings::Setting{
    //     .key = "AE_BrightPowerIndoor",
    //     .binding = &shader_injection.ae_bright_power_indoor,
    //     .default_value = 100.f,
    //     .can_reset = true,
    //     .label = "Bright Power (Indoor)",
    //     .section = "Auto Exposure",
    //     .tooltip = "Controls how aggressively auto exposure compensates for bright indoor scenes.\n"
    //                "Lower = less dimming of bright areas.",
    //     .tint = auto_exposure,
    //     .max = 100.f,
    //     .is_enabled = []() { return IMPROVED_AUTO_EXPOSURE > 1; },
    //     .parse = [](float value) { return value * 0.01f; },
    //     .is_visible = []() { return debug; },
    // },
    // new renodx::utils::settings::Setting{
    //     .key = "AE_AdaptSpeedBoost",
    //     .binding = &shader_injection.ae_adapt_speed_boost,
    //     .default_value = 30.f,
    //     .can_reset = true,
    //     .label = "Adaptation Speed Boost",
    //     .section = "Auto Exposure",
    //     .tooltip = "Multiplier for temporal adaptation speed.\n"
    //                "Higher = faster eye adaptation.",
    //     .tint = auto_exposure,
    //     .max = 100.f,
    //     .is_enabled = []() { return IMPROVED_AUTO_EXPOSURE > 1; },
    //     .parse = [](float value) { return value * 0.1f; },
    //     .is_visible = []() { return debug; },
    // },
    // new renodx::utils::settings::Setting{
    //     .key = "AE_EVBias",
    //     .binding = &shader_injection.ae_ev_bias,
    //     .default_value = -1.f,
    //     .can_reset = true,
    //     .label = "EV Bias",
    //     .section = "Auto Exposure",
    //     .tooltip = "Exposure Value bias applied to the final exposure output.\n"
    //                "Negative = darker, Positive = brighter.",
    //     .tint = auto_exposure,
    //     .min = -4.f,
    //     .max = 4.f,
    //     .format = "%.1f EV",
    //     .is_enabled = []() { return IMPROVED_AUTO_EXPOSURE > 1; },
    //     .is_visible = []() { return debug; },
    // },
    // new renodx::utils::settings::Setting{
    //     .key = "AE_MinLum",
    //     .binding = &shader_injection.ae_min_lum,
    //     .default_value = 1.f,
    //     .can_reset = true,
    //     .label = "Min Luminance",
    //     .section = "Auto Exposure",
    //     .tooltip = "Minimum luminance clamp (overrides per region/ToD values).\n"
    //                "Slider value is multiplied by 0.001.",
    //     .tint = auto_exposure,
    //     .max = 100.f,
    //     .is_enabled = []() { return IMPROVED_AUTO_EXPOSURE > 1; },
    //     .parse = [](float value) { return value * 0.001f; },
    //     .is_visible = []() { return debug; },
    // },
    // new renodx::utils::settings::Setting{
    //     .key = "AE_MaxLum",
    //     .binding = &shader_injection.ae_max_lum,
    //     .default_value = 100.f,
    //     .can_reset = true,
    //     .label = "Max Luminance",
    //     .section = "Auto Exposure",
    //     .tooltip = "Maximum luminance clamp (overrides per region/ToD values).\n"
    //                "Slider value is multiplied by 0.1.",
    //     .tint = auto_exposure,
    //     .min = 1.f,
    //     .max = 100.f,
    //     .is_enabled = []() { return IMPROVED_AUTO_EXPOSURE > 1; },
    //     .parse = [](float value) { return value * 0.1f; },
    //     .is_visible = []() { return debug; },
    // },
    new renodx::utils::settings::Setting{
        .key = "DisableAWB",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS__DISABLE_AWB, CUSTOM_FLAGS__DISABLE_AWB | CUSTOM_FLAGS__DISABLE_HERO_LIGHTS},
        .can_reset = true,
        .label = "Auto White Balance",
        .section = "Auto Exposure",
        .tooltip = "Controls the game's per channel auto white balance and hero lights.\n"
                   "Vanilla = AWB enabled (can cause hue shifts in HDR).\n"
                   "Disable AWB = AWB disabled, hero/fill lights remain.\n"
                   "Disable AWB + No Hero Lights = AWB and hero lights disabled.",
        .labels = {"Vanilla", "Disable AWB", "Disable AWB + No Hero Lights"},
        .tint = auto_exposure,
        .is_visible = []() { return current_settings_mode == auto_exposure_group; },
        .changed_in = "2.07",
    },
    new renodx::utils::settings::Setting{
        .key = "FxFilmGrainType",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS__FILM_GRAIN_TYPE},
        .label = "Film Grain Type",
        .section = "Post Processing",
        .tooltip = "Selects between original or RenoDX film grain",
        .labels = {"Vanilla", "Perceptual"},
        .tint = effects,
        //.is_enabled = []() { return RENODX_TONE_MAP_TYPE != 0; },
        .is_visible = []() { return current_settings_mode == effects_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "FxFilmGrain",
        .binding = &shader_injection.custom_film_grain,
        .default_value = 10.f,
        .label = "FilmGrain",
        .section = "Post Processing",
        .tooltip = "Controls new perceptual film grain. Reduces banding.",
        .tint = effects,
        .max = 100.f,
        .is_enabled = []() { return CUSTOM_FILM_GRAIN_TYPE != 0; },
        .parse = [](float value) { return value * 0.01f; },
        .is_visible = []() { return current_settings_mode == effects_group || current_settings_mode == basic_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "FxChromaticAberration",
        .binding = &shader_injection.custom_chromatic_aberration,
        .default_value = 0.f,
        .label = "Chromatic Aberration",
        .section = "Post Processing",
        .tooltip = "Adjusts chromatic aberration strength. 100 = Vanilla",
        .tint = effects,
        .max = 100.f,
        .parse = [](float value) { return value * 0.01f; },
        .is_visible = []() { return current_settings_mode == effects_group || current_settings_mode == basic_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "FxVignette",
        .binding = &shader_injection.custom_vignette,
        .default_value = 0.f,
        .label = "Vignette",
        .section = "Post Processing",
        .tooltip = "Adjusts vignette strength. 100 = Vanilla",
        .tint = effects,
        .max = 100.f,
        .parse = [](float value) { return value * 0.01f; },
        .is_visible = []() { return current_settings_mode == effects_group || current_settings_mode == basic_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "FxSharpeningType",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS__SHARPENING_TYPE},
        .label = "Sharpening Type",
        .section = "Post Processing",
        // Vanilla only scales the game's own sharpener, which lives in the standalone
        // finals 0xB846F607 / 0x6E159EDE (SDR) and 0xEEF0C591 / 0x23A24047 (HDR).
        // With frame generation running and the game's Sharpen Before Frame Generation
        // option on, the game keeps drawing the standalone final. With that option off it
        // draws its final through 0x6F4E9593 / 0xF1B7E4E6 (SDR) or 0x586DEDDD / 0x42D0E181
        // (HDR) instead, which have no sharpener and no depth input, and SDR DLAA skips the
        // standalone final, so Vanilla has nothing to scale in those modes.
        .tooltip = "Selects Vanilla or RCAS sharpening. (DLAA, and frame generation with the game's Sharpen Before Frame Generation off, support RCAS only)",
        .labels = {"Vanilla", "RCAS"},
        .tint = effects,
        .is_visible = []() { return current_settings_mode == effects_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "FxSharpening",
        .binding = &shader_injection.custom_sharpening,
        .default_value = 100.f,
        .label = "Sharpening",
        .section = "Post Processing",
        .tooltip = "Adjusts sharpening strength. 100 = Vanilla. (DLAA, and frame generation with the game's Sharpen Before Frame Generation off, require RCAS type)",
        .tint = effects,
        // Typed values above the visible slider range persist across restarts up to
        // 200 (the load clamp uses max, the slider shows slider_max). Values above
        // 100 are accepted for typed input only and are not presented in the tooltip.
        // The vanilla sharpener can use the full range; the RCAS path applies its own
        // safety cap at 1.33 (see RcasStrengthStabilityCap in lilium_rcas.hlsl).
        .max = 200.f,
        .slider_max = 100.f,
        .parse = [](float value) { return value * 0.01f; },
        .is_visible = []() { return current_settings_mode == effects_group || current_settings_mode == basic_group; },
        .changed_in = "2.06",
    },
    new renodx::utils::settings::Setting{
        .key = "FxLensFlareStrength",
        .binding = &shader_injection.lens_flare_strength,
        .default_value = 100.f,
        .label = "Lens Flare Strength",
        .section = "Post Processing",
        .tooltip = "Controls the intensity of all lens flare effects. 100 = Vanilla, 0 = Off.",
        .tint = effects,
        .max = 100.f,
        .parse = [](float value) { return value * 0.01f; },
        .is_visible = []() { return current_settings_mode == effects_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "BloomStrength",
        .binding = &shader_injection.bloom_strength,
        .default_value = 100.f,
        .can_reset = true,
        .label = "Bloom Strength",
        .section = "Post Processing",
        .tooltip = "Controls the overall intensity of the bloom effect.\n"
                   "100 = Vanilla strength, 0 = bloom disabled.",
        .tint = effects,
        .max = 100.f,
        .parse = [](float value) { return value * 0.01f; },
        .is_visible = []() { return current_settings_mode == effects_group; },
    },
    //     new renodx::utils::settings::Setting{
    //     .value_type = renodx::utils::settings::SettingValueType::TEXT,
    //     .label = "This section includes graphical changes to various parts of the game\n",
    //     .section = "Rendering",
    //     //.tint = rendering,
    //     .is_visible = []() { return current_settings_mode >= 1.f; },
    // },

    new renodx::utils::settings::Setting{
        .key = "SpectralSky",
        .binding = &shader_injection.custom_flags_2,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 2.f,
        .packed_values = {0u, CUSTOM_FLAGS2__SPECTRAL_STRENGTH_SUBTLE, CUSTOM_FLAGS2__SPECTRAL_STRENGTH_BALANCED, CUSTOM_FLAGS2__SPECTRAL_FIELD},
        .can_reset = true,
        .label = "Spectral Sky",
        .section = "Sky / Celestial",
        .tooltip = "More natural sky colors, applied to the sky dome, distant haze, and the sky's ambient light together.\n"
                   "Off = vanilla sky, untouched.\n"
                   "Subtle keeps most of vanilla's saturated blue; Full is the most natural fit, warmer and softer.\n"
                   "Brightness is unchanged at every step.",
        .labels = {"Off", "Subtle", "Balanced", "Full"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "DirectLightColorFix",
        .binding = &shader_injection.custom_flags_2,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS2__DIRECT_LIGHT_MATRIX_FIX},
        .can_reset = true,
        .label = "Direct Light Color Fix",
        .section = "Sky / Celestial",
        .tooltip = "Fixes sun and moon light losing color to a doubled color conversion bug in vanilla.\n"
                   "Off = vanilla, noticeably gray light at dawn and dusk.\n"
                   "On = low sun light keeps the color of the sky it shines through.",
        .labels = {"Off", "On"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "SunImprovements",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS__SUN_IMPROVEMENTS},
        .can_reset = true,
        .label = "Sun Improvements",
        .section = "Sky / Celestial",
        .tooltip = "Improves the visible sun disk and suppresses vanilla sun bloom blowout.\n"
                   "Off = vanilla hard/shimmery sun disk.\n"
                   "On = wider softened disk, chromatic edge, limb darkening, corona, and Mie halo.",
        .labels = {"Off", "On"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "MoonAdjustments",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS__MOON_ADJUSTMENTS},
        .can_reset = true,
        .label = "Moon Adjustments",
        .section = "Sky / Celestial",
        .tooltip = "Improves moon disk rendering.\n"
                   "Off = vanilla moon size, luminance, and simple shading.\n"
                   "On = Moon Disk Size slider, reduced luminance, limb darkening, inner glow, EON diffuse shading, and stylized phase styling.",
        .labels = {"Off", "On"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "MoonDiskSize",
        .binding = &shader_injection.moon_disk_size,
        .default_value = 4.f,
        .can_reset = true,
        .label = "Moon Disk Size",
        .section = "Sky / Celestial",
        .tooltip = "Scales the angular size of the moon disk.\n"
                   "1 = vanilla size. 10 = 10x larger.",
        .tint = rendering,
        .min = 1.f,
        .max = 200.f,
        .slider_max = 20.f,
        .format = "%.1fx",
        .is_enabled = []() { return MOON_ADJUSTMENTS == 1.f; },
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "MilkyWayLightIntensity",
        .binding = &shader_injection.milky_way_light_intensity,
        .default_value = 1.f,
        .can_reset = true,
        .label = "Milky Way Light Intensity",
        .section = "Sky / Celestial",
        .tooltip = "Scales the Milky Way texture contribution in the night sky.\n"
                   "1 = vanilla intensity. 10 = 10x.\n"
                   "Stars, moon, aurora, and atmospheric scattering are unchanged.",
        .tint = rendering,
        .min = 0.f,
        .max = 200.f,
        .slider_max = 10.f,
        .format = "%.1fx",
        .parse = [](float value) { return value * 100.f; },
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "DawnDuskImprovements",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS__DAWN_DUSK_IMPROVEMENTS},
        .can_reset = true,
        .label = "Dawn/Dusk Improvements",
        .section = "Atmosphere / Weather",
        .tooltip = "Directionality additions to atmospheric lighting at dawn/dusk.\n",
        .labels = {"Off", "On"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "NightSkyAttenuation",
        .binding = &shader_injection.custom_flags,
        .default_value = 1.f,
        .can_reset = true,
        .label = "Darker Nights/Dawn/Dusk",
        .section = "Atmosphere / Weather",
        .tooltip = "Darkens the night and twilight sky, including haze seen over water. Lower the strength to reveal more cloud detail and light shafts.",
        .tint = rendering,
        .max = 1.f,
        .format = "%.2f",
        .named_value = 0.f,
        .named_format = "%.2f (Vanilla)",
        .parse = PackNightStrength,
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .changed_in = "2.07",
    },
    new renodx::utils::settings::Setting{
        .key = "NightSkylightHDR",
        .binding = &shader_injection.custom_flags_3,
        .default_value = 10.f,
        .label = "Night Skylight (HDR)",
        .section = "Atmosphere / Weather",
        .tooltip = "Sets how much skylight reaches shaded terrain at full night-darkening strength. Raise it to reveal more detail on shaded surfaces.",
        .tint = rendering,
        .min = 10.f,
        .max = 100.f,
        .format = "%.1f%%",
        .is_enabled = []() { return NIGHT_SKY_ATTENUATION != 0.f; },
        .parse = [](float value) { return PackNightSkylight(value, NIGHT_SKYLIGHT_HDR_SHIFT); },
        .is_visible = []() { return current_settings_mode == rendering_group && last_is_hdr; },
        .new_in = "2.07",
    },
    new renodx::utils::settings::Setting{
        .key = "NightSkylightSDR",
        .binding = &shader_injection.custom_flags_3,
        .default_value = 10.f,
        .label = "Night Skylight (SDR)",
        .section = "Atmosphere / Weather",
        .tooltip = "Sets how much skylight reaches shaded terrain at full night-darkening strength. Raise it to reveal more detail on shaded surfaces.",
        .tint = rendering,
        .min = 10.f,
        .max = 100.f,
        .format = "%.1f%%",
        .is_enabled = []() { return NIGHT_SKY_ATTENUATION != 0.f; },
        .parse = [](float value) { return PackNightSkylight(value, NIGHT_SKYLIGHT_SDR_SHIFT); },
        .is_visible = []() { return current_settings_mode == rendering_group && !last_is_hdr; },
        .new_in = "2.07",
    },
    new renodx::utils::settings::Setting{
        .key = "SnowFogFix",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS__SNOW_FOG_FIX},
        .can_reset = true,
        .label = "Snow / Fog Lighting Fixes",
        .section = "Atmosphere / Weather",
        .tooltip = "Fixes snow-region lighting artifacts.\n"
                   "Off = vanilla snow/fog scattering and surfel voxel GI.\n"
                   "On = clamps heavy snow-fog brightness swings and breaks up blocky surfel voxel GI patches.",
        .labels = {"Off", "On"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::TEXT,
        .label = "Detected: Ray Reconstruction / Ray Regeneration is active.\n",
        .section = "Atmosphere / Weather",
        .is_visible = []() { return current_settings_mode == rendering_group && RR_ENABLED; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::TEXT,
        .label = "Not detected: controls below require Ray Reconstruction / Ray Regeneration.\n",
        .section = "Atmosphere / Weather",
        .tint = 0xaa0000,
        .is_visible = []() { return current_settings_mode == rendering_group && !RR_ENABLED; },
    },
    new renodx::utils::settings::Setting{
        .key = "CustomWeatherEditing",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS__CUSTOM_WEATHER_EDITING},
        .can_reset = true,
        .label = "Dynamic Dawn/Dusk Hues",
        .section = "Atmosphere / Weather",
        .tooltip = "Randomises dawn/dusk colour hues each day cycle.\n"
                   "Off = vanilla dawn/dusk hues.\n"
                   "On = uses randomised hue presets that vary per dawn.\n"
                   "Disabled until Ray Reconstruction / Ray Regeneration is detected and Dawn/Dusk Improvements is enabled.",
        .labels = {"Off", "On"},
        .tint = rendering,
        .is_enabled = []() { return RR_ENABLED && DAWN_DUSK_IMPROVEMENTS == 1.f; },
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .changed_in = "2.06",
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::CUSTOM,
        .section = "Atmosphere / Weather",
        .on_draw = []() { return DrawShadowNote(DawnDuskHuesNote(), true); },
        .is_visible = []() { return current_settings_mode == rendering_group && DawnDuskHuesNote() != nullptr; },
    },
    new renodx::utils::settings::Setting{
        .key = "PurkinjeEffect",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 0.f,
        .packed_values = {0u, CUSTOM_FLAGS__PURKINJE_EFFECT},
        .can_reset = true,
        .label = "Purkinje Effect",
        .section = "Atmosphere / Weather",
        .tooltip = "Shifts nights from yellow toward blue.\n"
                   "Simulates the Purkinje effect at low light levels\n"
                   "Off = vanilla yellow moonlight.\n"
                   "On = cooler and desaturated night scenes.\n"
                   "Disabled until Ray Reconstruction / Ray Regeneration is detected.",
        .labels = {"Off", "On"},
        .tint = wiprendering,
        .is_enabled = []() { return RR_ENABLED; },
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "TextureSharpness",
        .binding = &renodx::games::crimsondesert::engine::mip_bias::corrected,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 0.f,
        .can_reset = true,
        .label = "Texture Sharpness",
        .section = "World / Materials",
        .tooltip = "Sharpest texture mip bias DLSS may use when the game renders below screen size.\n"
                   "-1 (Vanilla) is the game's limit. -2 lets each DLSS mode use the sharpness DLSS is meant to use;\n"
                   "may shimmer on fine patterns.",
        .labels = {"-1 (Vanilla)", "-2"},
        .tint = rendering,
        .is_enabled = []() { return renodx::games::crimsondesert::engine::mip_bias::Available(); },
        .is_global = true,
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .new_in = "2.06",
    },
    new renodx::utils::settings::Setting{
        .key = "FoliageImprovements",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 2.f,
        .packed_values = {0u, CUSTOM_FLAGS__FOLIAGE_IMPROVEMENTS, CUSTOM_FLAGS__FOLIAGE_IMPROVEMENTS | CUSTOM_FLAGS__FOLIAGE_IMPROVEMENTS_BIT1},
        .can_reset = true,
        .label = "Grass/Foliage Improvements",
        .section = "World / Materials",
        .tooltip = "Toggles foliage rendering improvements.\n"
                   "Off = vanilla foliage.\n"
                   "AO = adds ambient occlusion for foliage materials (base game lacks it entirely).\n"
                   "AO + Desaturation/Hue = also applies dynamic colour correction, selective colour,\n"
                   "and transmission (diffuse scattering through vegetation).\n"
                   "Tuned for Lighting: Max; other lighting quality settings may have reduced coverage or visual artifacts.",
        .labels = {"Off", "AO", "AO + Desaturation/Hue"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .changed_in = "2.06",
    },
    new renodx::utils::settings::Setting{
        .key = "FoliageSpeedTreeWindCoherence",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::BOOLEAN,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS__FOLIAGE_SPEEDTREE_WIND_COHERENCE},
        .can_reset = true,
        .label = "Foliage Wind Fixes",
        .section = "World / Materials",
        .tooltip = "Reduces black flicker or unstable shadows on wind-animated foliage.",
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "AtmosphericFoliageFlickerFix",
        .binding = &shader_injection.custom_flags_2,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS2__ATMOSPHERIC_FOLIAGE_FLICKER_FIX},
        .can_reset = true,
        .label = "Atmospheric Foliage Flicker Fix",
        .section = "World / Materials",
        .tooltip = "Reduces atmospheric flicker on distant foliage and sky visible between leaves.",
        .labels = {"Off", "On"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .changed_in = "2.07",
    },
    new renodx::utils::settings::Setting{
        .key = "FoliageSnowPatchFix",
        .binding = &shader_injection.custom_flags_2,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS2__FOLIAGE_SNOW_PATCH_FIX},
        .can_reset = true,
        .label = "Foliage Snow Patch Fix",
        .section = "World / Materials",
        .tooltip = "Fixes flickering bare patches and hard edges in the snow on plants.",
        .labels = {"Off", "On"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "SmokeFix",
        .binding = &shader_injection.custom_flags_2,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS2__SMOKE_FIX_BIT0, CUSTOM_FLAGS2__SMOKE_FIX_BIT1, CUSTOM_FLAGS2__SMOKE_FIX_FIELD},
        .can_reset = true,
        .label = "Smoke Fix",
        .section = "World / Materials",
        .tooltip = "Smoke is drawn at quarter resolution and upscaled in two passes. At edges the game copies single\n"
                   "low-res pixels, which shows as flickering blocks around trees, roofs and characters.\n"
                   "Depth-Aware: the first pass blends neighbouring pixels by depth instead.\n"
                   "2-Pass: the second pass does the same.\n"
                   "Sharp: both passes also use a Catmull-Rom filter, which is sharper than the game's bilinear one.",
        .labels = {"Off", "Depth-Aware", "Depth-Aware 2-Pass", "2-Pass + Sharp"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::TEXT,
        .label = "Detected: Ray Reconstruction / Ray Regeneration is active.\n",
        .section = "World / Materials",
        .is_visible = []() { return current_settings_mode == rendering_group && RR_ENABLED; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::TEXT,
        .label = "Not detected: controls below require Ray Reconstruction / Ray Regeneration.\n",
        .section = "World / Materials",
        .tint = 0xaa0000,
        .is_visible = []() { return current_settings_mode == rendering_group && !RR_ENABLED; },
    },
    new renodx::utils::settings::Setting{
        .key = "MaterialImprovements",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS__MATERIAL_IMPROVEMENTS},
        .can_reset = true,
        .label = "Material Improvements",
        .section = "World / Materials",
        .tooltip = "Enables material/lighting improvements:\n"
                   "- Smooth terminator for direct lighting\n"
                   "- Geometric specular anti aliasing\n"
                   "Disabled until Ray Reconstruction / Ray Regeneration is detected.",
        .labels = {"Off", "On"},
        .tint = wiprendering,
        .is_enabled = []() { return RR_ENABLED; },
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "FineParticleFix",
        .binding = &shader_injection.custom_flags_2,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS2__FINE_PARTICLE_FIX},
        .can_reset = true,
        .label = "RR Fine Particles Fix",
        .section = "World / Materials",
        .tooltip = "Ray Reconstruction often blurs and smears fine particles smaller than a pixel, such as sparks.\n"
                   "On = draws them as small steady points so they stay sharp.\n"
                   "Disabled until Ray Reconstruction / Ray Regeneration is detected.",
        .labels = {"Off", "On"},
        .tint = wiprendering,
        .is_enabled = []() { return RR_ENABLED; },
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .new_in = "2.04.08",
    },
    new renodx::utils::settings::Setting{
        .key = "RRMenuNoiseFix",
        .binding = &rr_menu_noise_fix,
        .value_type = renodx::utils::settings::SettingValueType::BOOLEAN,
        .default_value = 1.f,
        .can_reset = true,
        .label = "RR Menu Noise Fix",
        .section = "World / Materials",
        .tooltip = "Behind crafting menus such as the cauldron the game makes Ray Reconstruction start over every frame,\n"
                   "so the room looks blotchy and shimmers.\n"
                   "On = lets it keep building the picture while the menu camera holds still.",
        .labels = {"Off", "On"},
        .tint = wiprendering,
        .is_enabled = []() { return RR_ENABLED; },
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .new_in = "2.05",
    },
    // Four presets of this section, one click each (shadow_rows::ApplyPreset).
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::BUTTON,
        .label = "Vanilla",
        .section = "Shadows",
        .group = "shadow-presets",
        .tooltip = "The game's own shadows: every row of this section at vanilla and every fix off.",
        .on_change = []() { shadow_rows::ApplyPreset(0); },
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::BUTTON,
        .label = "V1 (Recommended)",
        .section = "Shadows",
        .group = "shadow-presets",
        .tooltip = "The contact shadows of the last release with every fix on. Ray traced shadows as the game has them.",
        .on_change = []() { shadow_rows::ApplyPreset(1); },
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::BUTTON,
        .label = "V2 (WIP)",
        .section = "Shadows",
        .group = "shadow-presets",
        .tooltip = "The rebuilt contact shadows (Short reach, Light) with every fix on, ray traced shadows of\n"
                   "buildings to 800 m, and of up to 180 people and animals to 160 m, shadow maps from 20 to 60 m.\n"
                   "Still being tuned. The two distance rows need a game restart.",
        .on_change = []() { shadow_rows::ApplyPreset(2); },
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::BUTTON,
        .label = "Max (WIP)",
        .section = "Shadows",
        .group = "shadow-presets",
        .tooltip = "The highest settings: rebuilt contact shadows at long reach and dark, ray traced shadows\n"
                   "without a limit, up to 240 people and animals to 200 m, shadow maps from 20 to 60 m, every\n"
                   "fix on. Still being tuned. The two distance rows need a game restart.",
        .on_change = []() { shadow_rows::ApplyPreset(3); },
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "ContactShadows",
        .binding = &shadow_rows::contact,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .can_reset = true,
        .label = "Contact Shadows",
        .section = "Shadows",
        .tooltip = "The small shadows where things touch: stone and ground relief, props, grass.\n"
                   "Vanilla = the game's own only.\n"
                   "V1 = adds the ones the game leaves out.\n"
                   "V2 = rebuilt: thin objects cast thin shadows, deeper shade in grass and stone joints.",
        .labels = {"Vanilla", "V1", "V2"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .new_in = "2.05 Update 2",
    },
    new renodx::utils::settings::Setting{
        .key = "ContactShadowReach",
        .binding = &shadow_rows::reach,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .can_reset = true,
        .label = "Contact Shadow Reach",
        .section = "Shadows",
        .tooltip = "How far a contact shadow reaches from what casts it, near the camera. Longer costs a little more.\n"
                   "With V1 a longer reach is also darker.",
        .labels = {"Short", "Medium", "Long"},
        .tint = rendering,
        .is_enabled = []() { return shadow_rows::contact >= 0.5f; },
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .new_in = "2.05 Update 2",
    },
    new renodx::utils::settings::Setting{
        .key = "MicroShadowStrength",
        .binding = &shader_injection.custom_flags_2,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {CUSTOM_FLAGS2__MICRO_SHADOW_STRENGTH_SUBTLE, 0u, CUSTOM_FLAGS2__MICRO_SHADOW_STRENGTH_STRONG},
        .can_reset = true,
        .label = "Contact Shadow Darkness",
        .section = "Shadows",
        .tooltip = "How dark the contact shadows are. Works with V2.\n"
                   "Dark = fuller and darker, with a little more shimmer in grass.",
        .labels = {"Light", "Normal", "Dark"},
        .tint = rendering,
        .is_enabled = []() { return shadow_rows::contact >= 1.5f; },
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .new_in = "2.05 Update 2",
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::CUSTOM,
        .section = "Shadows",
        .on_draw = []() {
          ImGui::PushStyleColor(ImGuiCol_Text, kMenuDimText);
          ImGui::TextWrapped("Not drawn now: the game's shadow settings are too low for them. Raise its shadow quality.");
          ImGui::PopStyleColor();
          return false; },
        .is_visible = []() { return current_settings_mode == rendering_group && MICRO_SHADOW_QUALITY > MICRO_SHADOW_QUALITY_OFF &&
                                    !renodx::games::crimsondesert::engine::shadows::MicroShadowsDrawn(); },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::CUSTOM,
        .label = "Ray Traced Shadows",
        .section = "Shadows",
        .on_draw = []() {
          ImGui::PushStyleColor(ImGuiCol_Text, kMenuDimText);
          ImGui::SeparatorText("Ray Traced Shadows (requires Sun RT)");
          if (!renodx::games::crimsondesert::engine::shadows::TracedSunShadowsOn()) {
            ImGui::TextWrapped("Off now: the game's Raytraced Sun/Moon Light Shadows setting is off.");
          }
          ImGui::PopStyleColor();
          return false; },
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::CUSTOM,
        .section = "Shadows",
        .on_draw = []() { return shadow_rows::DrawRangeBar(); },
        .is_visible = []() { return current_settings_mode == rendering_group &&
                                    renodx::games::crimsondesert::engine::shadows::TracedSunShadowsOn(); },
    },
    new renodx::utils::settings::Setting{
        .key = "RayTracedShadowDistance",
        .binding = &shadow_rows::rt_distance,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 0.f,
        .can_reset = true,
        .label = "Building Shadow Distance",
        .section = "Shadows",
        .tooltip = "How far ray traced sun shadows of buildings, trees and terrain reach.\n"
                   "Vanilla = only near the camera. The values trace further out; the game keeps little loaded past\n"
                   "about 250 m. Costs frame rate.\n"
                   "Turning it on needs a game restart.\n"
                   "Needs ray traced sun shadows with Ray Reconstruction.",
        .labels = {"Vanilla", "150 m", "200 m", "300 m", "400 m", "600 m", "800 m", "1200 m", "No Limit"},
        .tint = rendering,
        .is_enabled = []() { return renodx::games::crimsondesert::engine::shadows::TracedSunShadowsOn(); },
        .is_global = true,
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .new_in = "2.05 Update 2",
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::CUSTOM,
        .section = "Shadows",
        .on_draw = []() { return DrawShadowNote(shadow_rows::BuildingDistanceNote(), true); },
        .is_visible = []() { return current_settings_mode == rendering_group && shadow_rows::BuildingDistanceNote() != nullptr; },
    },
    // The four rows from here to Shadow Map Reach are numbers in the game's own units, and the game's own number is
    // named Vanilla on the slider. The slider covers the usual range; a value typed into it (Ctrl+Click) may go up
    // to `max` (shadow_rows::TidyNumber). Shadow Map Start has no vanilla number (the game's rule there is not a
    // distance): the left end of its slider is Vanilla.
    new renodx::utils::settings::Setting{
        .key = "CharacterShadowDistance",
        .binding = &renodx::games::crimsondesert::engine::shadows::character_distance,
        .default_value = renodx::games::crimsondesert::engine::shadows::kGamePeopleDistance,
        .can_reset = true,
        .label = "Character Shadow Distance",
        .section = "Shadows",
        .tooltip = "How far from the camera people and animals cast ray traced shadows, with what they carry, in metres.\n"
                   "Vanilla = about 50 m for people and animals, 20 m for what they carry.\n"
                   "0 m to 10 m are for looking at the other shadow layers without ray traced people.\n"
                   "Above 20 m, buildings and terrain are traced at least as far.\n"
                   "Any distance above 20 m other than Vanilla needs a game restart.\n"
                   "Needs ray traced sun shadows with Ray Reconstruction.",
        .tint = rendering,
        .min = 0.f,
        .max = renodx::games::crimsondesert::engine::shadows::kMaxPeopleDistance,
        .slider_max = 200.f,
        .format = "%.0f m",
        .named_value = renodx::games::crimsondesert::engine::shadows::kGamePeopleDistance,
        .named_format = "%.0f m (Vanilla)",
        .is_enabled = []() { return renodx::games::crimsondesert::engine::shadows::CharacterDistanceAvailable() &&
                                    renodx::games::crimsondesert::engine::shadows::TracedSunShadowsOn(); },
        .on_change = []() { shadow_rows::TidyNumber("CharacterShadowDistance"); },
        .is_global = true,
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .new_in = "2.05 Update 2",
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::CUSTOM,
        .section = "Shadows",
        .on_draw = []() { return DrawShadowNote(shadow_rows::CharacterDistanceNote(), true); },
        .is_visible = []() { return current_settings_mode == rendering_group && shadow_rows::CharacterDistanceNote() != nullptr; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::CUSTOM,
        .section = "Shadows",
        .on_draw = []() {
          bool restart = false;
          const char* note = shadow_rows::FarRtNote(restart);
          return DrawShadowNote(note, restart); },
        .is_visible = []() {
          bool restart = false;
          return current_settings_mode == rendering_group && shadow_rows::FarRtNote(restart) != nullptr; },
    },
    new renodx::utils::settings::Setting{
        .key = "CharacterShadowBodies",
        .binding = &renodx::games::crimsondesert::engine::shadows::character_count,
        .default_value = static_cast<float>(renodx::games::crimsondesert::engine::shadows::kGameBodies),
        .can_reset = true,
        .label = "Character Shadow Count",
        .section = "Shadows",
        .tooltip = "How many people and animals cast ray traced shadows at once, nearest first.\n"
                   "Vanilla = 30, which leaves people in a crowd without them. Higher can cost frame rate in crowds.\n"
                   "Needs ray traced sun shadows.",
        .tint = rendering,
        .min = 1.f,
        .max = static_cast<float>(renodx::games::crimsondesert::engine::shadows::kMaxBodies),
        .slider_max = 240.f,
        .format = "%.0f",
        .named_value = static_cast<float>(renodx::games::crimsondesert::engine::shadows::kGameBodies),
        .named_format = "%.0f (Vanilla)",
        .is_enabled = []() { return renodx::games::crimsondesert::engine::shadows::CharacterCountAvailable() &&
                                    renodx::games::crimsondesert::engine::shadows::TracedSunShadowsOn(); },
        .on_change = []() { shadow_rows::TidyNumber("CharacterShadowBodies"); },
        .is_global = true,
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .new_in = "2.05 Update 2",
    },
    new renodx::utils::settings::Setting{
        .key = "ShadowMapStartDistance",
        .binding = &shadow_rows::map_start,
        .default_value = shadow_rows::kMapStartVanilla,
        .can_reset = true,
        .label = "Shadow Map Start",
        .section = "Shadows",
        .tooltip = "How far from the camera the game's shadow maps for people, animals and props start to count,\n"
                   "in metres. With ray tracing on the game leaves them out, so people and animals that are not\n"
                   "ray traced have no sun shadow. A distance fills them in from there on with softer shadow map\n"
                   "shadows; fixed objects in that range take theirs too.\n"
                   "Vanilla (the left end) = the game's own rule. Needs ray traced sun shadows.",
        .tint = rendering,
        .min = shadow_rows::kMapStartVanilla,
        .max = shadow_rows::kMaxMapStart,
        .format = "%.0f m",
        .named_value = shadow_rows::kMapStartVanilla,
        .named_format = "Vanilla",
        .is_enabled = []() { return renodx::games::crimsondesert::engine::shadows::TracedSunShadowsOn(); },
        .on_change = []() { shadow_rows::TidyNumber("ShadowMapStartDistance"); },
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .new_in = "2.05 Update 2",
    },
    new renodx::utils::settings::Setting{
        .key = "ShadowMapReachDistance",
        .binding = &renodx::games::crimsondesert::engine::shadows::map_reach,
        .default_value = renodx::games::crimsondesert::engine::shadows::kGameMapReach,
        .can_reset = true,
        .label = "Shadow Map Reach",
        .section = "Shadows",
        .tooltip = "How far from the camera the game's shadow maps for moving things reach, in metres.\n"
                   "Vanilla = 30 m, more when zoomed in. Further gives more people, animals and props a shadow\n"
                   "map shadow; the maps keep their size, so every shadow in them gets softer.",
        .tint = rendering,
        .min = renodx::games::crimsondesert::engine::shadows::kMinMapReach,
        .max = renodx::games::crimsondesert::engine::shadows::kMaxMapReach,
        .slider_max = 250.f,
        .format = "%.0f m",
        .named_value = renodx::games::crimsondesert::engine::shadows::kGameMapReach,
        .named_format = "%.0f m (Vanilla)",
        .is_enabled = []() { return renodx::games::crimsondesert::engine::shadows::MapReachAvailable() &&
                                    renodx::games::crimsondesert::engine::shadows::TracedSunShadowsOn(); },
        .on_change = []() { shadow_rows::TidyNumber("ShadowMapReachDistance"); },
        .is_global = true,
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .new_in = "2.05 Update 2",
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::CUSTOM,
        .section = "Shadows",
        .on_draw = []() {
          ImGui::PushStyleColor(ImGuiCol_Text, kMenuDimText);
          ImGui::TextWrapped("The greyed rows are not available on this game version yet.");
          ImGui::PopStyleColor();
          return false; },
        .is_visible = []() { return current_settings_mode == rendering_group &&
                                    (!renodx::games::crimsondesert::engine::shadows::CharacterDistanceAvailable() ||
                                     !renodx::games::crimsondesert::engine::shadows::CharacterCountAvailable()); },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::CUSTOM,
        .section = "Shadows",
        .on_draw = []() {
          ImGui::PushStyleColor(ImGuiCol_Text, kMenuDimText);
          ImGui::TextWrapped("%s", shadow_rows::CharacterRowsNote());
          ImGui::PopStyleColor();
          return false; },
        .is_visible = []() { return current_settings_mode == rendering_group && shadow_rows::CharacterRowsNote() != nullptr; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::CUSTOM,
        .label = "Fixes",
        .section = "Shadows",
        .on_draw = []() {
          ImGui::PushStyleColor(ImGuiCol_Text, kMenuDimText);
          ImGui::SeparatorText("Fixes");
          ImGui::PopStyleColor();
          return false; },
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "CharacterShadowFlashFix",
        .binding = &renodx::games::crimsondesert::engine::shadows::flash_fix,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .can_reset = true,
        .label = "Character Shadow Flash Fix",
        .section = "Shadows",
        .tooltip = "Stops people and animals from flashing dark for a moment when the game swaps their detail level.\n"
                   "Needs ray traced sun shadows.",
        .labels = {"Off", "On"},
        .tint = rendering,
        .is_enabled = []() { return renodx::games::crimsondesert::engine::shadows::FlashFixAvailable(); },
        .is_global = true,
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::CUSTOM,
        .section = "Shadows",
        .on_draw = []() {
          ImGui::PushStyleColor(ImGuiCol_Text, kMenuDimText);
          ImGui::TextWrapped("The greyed row is not available on this game version yet.");
          ImGui::PopStyleColor();
          return false; },
        .is_visible = []() { return current_settings_mode == rendering_group &&
                                    !renodx::games::crimsondesert::engine::shadows::FlashFixAvailable(); },
    },
    new renodx::utils::settings::Setting{
        .key = "CharacterShadowBoxFix",
        .binding = &renodx::games::crimsondesert::engine::shadows::box_fix,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .can_reset = true,
        .label = "Character Shadow Box Fix",
        .section = "Shadows",
        .tooltip = "Stops black box shadows around people and animals when far more of them are loaded than the game ships with.\n"
                   "Needs ray traced sun shadows. Takes effect at the next game start.",
        .labels = {"Off", "On"},
        .tint = rendering,
        .is_global = true,
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .new_in = "2.05 Update 2",
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::CUSTOM,
        .section = "Shadows",
        .on_draw = []() {
          bool restart = false;
          const char* note = shadow_rows::BoxFixNote(restart);
          return DrawShadowNote(note, restart); },
        .is_visible = []() {
          bool restart = false;
          return current_settings_mode == rendering_group && shadow_rows::BoxFixNote(restart) != nullptr; },
    },
    new renodx::utils::settings::Setting{
        .key = "MicroShadowFlickerFix",
        .binding = &shader_injection.custom_flags_2,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS2__MICRO_SHADOW_FLICKER_FIX},
        .can_reset = true,
        .label = "Displaced Surface Flicker Fix",
        .section = "Shadows",
        .tooltip = "Steadies the frame-to-frame flicker of displaced stone and ground.\n"
                   "With V1 the contact shadows also get a little lighter.",
        .labels = {"Off", "On"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    // The two distant terrain fixes sit together: one engine setting, one shader fix.
    new renodx::utils::settings::Setting{
        .key = "DistantTerrainFlashFix",
        .binding = &renodx::games::crimsondesert::engine::culling::terrain_flash_fix,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .can_reset = true,
        .label = "Distant Terrain Flash Fix",
        .section = "Shadows",
        .tooltip = "Stops pieces of distant terrain and cliffs from flashing dark for a moment while the camera moves.",
        .labels = {"Off", "On"},
        .tint = rendering,
        .is_enabled = []() { return renodx::games::crimsondesert::engine::culling::TerrainFlashFixAvailable(); },
        .is_global = true,
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .new_in = "2.05 Update 2",
    },
    new renodx::utils::settings::Setting{
        .key = "ShadowBandFix",
        .binding = &shader_injection.custom_flags_2,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS2__SHADOW_BAND_FIX},
        .can_reset = true,
        .label = "Distant Terrain Band Fix",
        .section = "Shadows",
        .tooltip = "Removes the stair-step bands distant terrain casts onto itself in contact shadows.\n"
                   "It fades in between 8 and 16 m.",
        .labels = {"Off", "On"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "ShadowEdgeNoiseFix",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::BOOLEAN,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS__SHADOW_EDGE_NOISE_FIX},
        .can_reset = true,
        .label = "Screen Edge Flicker Fix",
        .section = "Shadows",
        .tooltip = "Reduces stretched or flickering contact shadows along the left and right edges of the screen, especially while turning the camera.",
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
#if RENODX_CRIMSONDESERT_DEV_TOOLS
    // DEV TOOLS: never shown; the control file sets them.
    new renodx::utils::settings::Setting{
        .key = "DevMicroShadowModel",
        .binding = &shadow_rows::dev_model,
        .value_type = renodx::utils::settings::SettingValueType::FLOAT,
        .default_value = -1.f,
        .label = "Dev: Micro Shadow Model",
        .section = "Shadows",
        .min = -1.f,
        .max = 3.f,
        .is_global = true,
        .is_visible = []() { return false; },
    },
    new renodx::utils::settings::Setting{
        .key = "DevFarContactMarch",
        .binding = &shadow_rows::dev_march,
        .value_type = renodx::utils::settings::SettingValueType::FLOAT,
        .default_value = -1.f,
        .label = "Dev: Far Contact March",
        .section = "Shadows",
        .min = -1.f,
        .max = 3.f,
        .is_global = true,
        .is_visible = []() { return false; },
    },
    new renodx::utils::settings::Setting{
        .key = "DevGatherProbe",
        .binding = &renodx::games::crimsondesert::engine::probe::row_value,
        .value_type = renodx::utils::settings::SettingValueType::FLOAT,
        .default_value = 0.f,
        .label = "Dev: Body Walk Probe",
        .section = "Shadows",
        .min = 0.f,
        .max = 1.f,
        .is_global = true,
        .is_visible = []() { return false; },
    },
    new renodx::utils::settings::Setting{
        .key = "DevDetailDistance",
        .binding = &renodx::games::crimsondesert::engine::world::dev_detail_distance,
        .value_type = renodx::utils::settings::SettingValueType::FLOAT,
        .default_value = -1.f,
        .label = "Dev: Detail Distance",
        .section = "Shadows",
        .min = -1.f,
        .max = 300.f,
        .is_global = true,
        .is_visible = []() { return false; },
    },
    new renodx::utils::settings::Setting{
        .key = "DevBuildingDistance",
        .binding = &renodx::games::crimsondesert::engine::world::dev_building_distance,
        .value_type = renodx::utils::settings::SettingValueType::FLOAT,
        .default_value = -1.f,
        .label = "Dev: Building Distance",
        .section = "Shadows",
        .min = -1.f,
        .max = 2.f,
        .is_global = true,
        .is_visible = []() { return false; },
    },
    new renodx::utils::settings::Setting{
        .key = "DevBodies",
        .binding = &renodx::games::crimsondesert::engine::shadows::dev_bodies,
        .value_type = renodx::utils::settings::SettingValueType::FLOAT,
        .default_value = -1.f,
        .label = "Dev: Body Limit",
        .section = "Shadows",
        .min = -1.f,
        .max = 4000.f,
        .is_global = true,
        .is_visible = []() { return false; },
    },
    new renodx::utils::settings::Setting{
        .key = "DevBudgetSteps",
        .binding = &renodx::games::crimsondesert::engine::shadows::dev_budget_steps,
        .value_type = renodx::utils::settings::SettingValueType::FLOAT,
        .default_value = -1.f,
        .label = "Dev: Budget Steps",
        .section = "Shadows",
        .min = -1.f,
        .max = 6.f,
        .is_global = true,
        .is_visible = []() { return false; },
    },
    new renodx::utils::settings::Setting{
        .key = "DevFieldAt",
        .binding = &renodx::games::crimsondesert::engine::settings::dev::at,
        .value_type = renodx::utils::settings::SettingValueType::FLOAT,
        .default_value = -1.f,
        .label = "Dev: Settings Field Offset",
        .section = "Shadows",
        .min = -1.f,
        .max = 840.f,
        .is_global = true,
        .is_visible = []() { return false; },
    },
    new renodx::utils::settings::Setting{
        .key = "DevFieldByte",
        .binding = &renodx::games::crimsondesert::engine::settings::dev::byte_value,
        .value_type = renodx::utils::settings::SettingValueType::FLOAT,
        .default_value = -1.f,
        .label = "Dev: Settings Field Byte",
        .section = "Shadows",
        .min = -1.f,
        .max = 255.f,
        .is_global = true,
        .is_visible = []() { return false; },
    },
    new renodx::utils::settings::Setting{
        .key = "DevFieldFloat",
        .binding = &renodx::games::crimsondesert::engine::settings::dev::float_value,
        .value_type = renodx::utils::settings::SettingValueType::FLOAT,
        .default_value = -9999.f,
        .label = "Dev: Settings Field Float",
        .section = "Shadows",
        .min = -9999.f,
        .max = 100000.f,
        .is_global = true,
        .is_visible = []() { return false; },
    },
    new renodx::utils::settings::Setting{
        .key = "DevCharacterRange",
        .binding = &renodx::games::crimsondesert::engine::shadows::dev_class1_range,
        .value_type = renodx::utils::settings::SettingValueType::FLOAT,
        .default_value = -1.f,
        .label = "Dev: Character Range",
        .section = "Shadows",
        .min = -1.f,
        .max = 400.f,
        .is_global = true,
        .is_visible = []() { return false; },
    },
    new renodx::utils::settings::Setting{
        .key = "DevSunMapReach",
        .binding = &renodx::games::crimsondesert::engine::shadows::dev_sun_map_reach,
        .value_type = renodx::utils::settings::SettingValueType::FLOAT,
        .default_value = -1.f,
        .label = "Dev: Sun Shadow Map Reach",
        .section = "Shadows",
        .min = -1.f,
        .max = 500.f,
        .is_global = true,
        .is_visible = []() { return false; },
    },
    // Read at the next launch (OnInitDevice): the game sizes its animated mesh buffers once.
    new renodx::utils::settings::Setting{
        .key = "DevCharacterBufferScale",
        .binding = &renodx::games::crimsondesert::engine::launch::dev_character_buffer_scale,
        .value_type = renodx::utils::settings::SettingValueType::FLOAT,
        .default_value = 1.f,
        .label = "Dev: Character Buffer Scale (next launch)",
        .section = "Shadows",
        .min = 1.f,
        .max = 4.f,
        .is_global = true,
        .is_visible = []() { return false; },
    },
#endif
    new renodx::utils::settings::Setting{
        .key = "VariableRateShadingMode",
        .binding = &full_rate_vrs,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .can_reset = true,
        .label = "Variable Rate Shading",
        .section = "Performance (WIP)",
        .tooltip = "Shading rate of leaves and grass. 2x2 (Vanilla), the game's own, shades each 2x2 block of pixels\n"
                   "once; 1x1 shades every pixel, slower.",
        .labels = {"2x2 (Vanilla)", "1x1"},
        .tint = rendering,
        .is_global = true,
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "BounceLightSampleCount",
        .binding = &shader_injection.gi_spatial_samples,
        .value_type = renodx::utils::settings::SettingValueType::FLOAT,
        .default_value = 8.f,
        .can_reset = true,
        .label = "Bounce Light Samples",
        .section = "Performance (WIP)",
        .tooltip = "Nearby pixels the ray traced bounce light borrows each frame where the light has settled; newly\n"
                   "seen areas take twice as many, at least 8. Lower is a little faster, and rooms and shaded\n"
                   "corners come out a little brighter. Higher is slower. Vanilla = 8, and 16 where newly seen.\n"
                   "Greyed out with Ray Reconstruction Improvements.",
        .tint = rendering,
        .min = 2.f,
        .max = 32.f,
        .format = "%.0f",
        .named_value = 8.f,
        .named_format = "%.0f (Vanilla)",
        // The brightness the pass settles to depends on the count (the shader block has the reasoning): photo-mode
        // pairs at 2 read up to 11% brighter in a sunlit inn, which is why the row is the player's choice.
        // The SPMIS tiers return before the game's neighbour loop, so the row has nothing to change there.
        .is_enabled = []() { return RT_QUALITY == 0.f; },
        .on_change = []() { shadow_rows::TidyNumber("BounceLightSampleCount"); },
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .new_in = "2.06",
    },
    // The cap is the one the game already puts on the sky term of the same sum. It acts on the hit's radiance before
    // the inverse-PDF weight, so it trims any hit above the cap, not only rare ones: a real bright patch (a sunlit
    // wall seen from a dark room) loses its excess too. Photo-mode pairs on 2.05 showed shaded areas within noise.
    new renodx::utils::settings::Setting{
        .key = "BounceLightFlashClamp",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 0.f,
        .packed_values = {0u, CUSTOM_FLAGS__BOUNCE_FLASH_CLAMP},
        .can_reset = true,
        .label = "Bounce Light Flash Clamp",
        .section = "Performance (WIP)",
        .tooltip = "2048x Exposure caps how bright one ray of bounce light can be, the limit the game already puts\n"
                   "on sky light, so single rays stop flashing bright spots in dark rooms. Bounce light from very bright\n"
                   "spots, such as a sunlit wall seen from a dark room, is cut too and can come out a little darker.",
        .labels = {"No Cap (Vanilla)", "2048x Exposure"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .new_in = "2.06",
    },
    // The temporal bounce light pass (0x91427C00) reads its sample count from bits 0-9 and the sample age from bits
    // 10-15 of the reservoir, but writes them the other way round, so the count the spatial pass sees is 1 on every
    // frame a new ray wins. Fixed writes each where it is read. The game's code gives two limits for the count: its
    // writer stops at 63 (Fixed), its reader takes up to 1023 (Fixed, Longer). With 1023 only the game's own restart
    // rule limits the history: a random restart about once every 64 frames in bright scenes and up to 256 in dark ones,
    // 32 on characters. So the two choices differ only in darker scenes.
    // Measured with Fixed in a dark room: about 20% fewer one-frame flashes after a camera turn, still grain the same,
    // the darkest floor about 10% brighter, no slower response when candles are lit or put out.
    new renodx::utils::settings::Setting{
        .key = "BounceLightHistory",
        .binding = &shader_injection.custom_flags_3,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 0.f,
        .packed_values = {0u, CUSTOM_FLAGS3__BOUNCE_HISTORY_FIX,
                          CUSTOM_FLAGS3__BOUNCE_HISTORY_FIX | CUSTOM_FLAGS3__BOUNCE_HISTORY_LONG},
        .can_reset = true,
        .label = "Bounce Light History",
        .section = "Performance (WIP)",
        .tooltip = "Vanilla = the bounce light restarts its history almost every frame, so dark areas show stray bright\n"
                   "flecks after the camera moves. Fixed lets it build up: fewer flecks and slightly brighter shade.\n"
                   "Fixed, Longer builds up for longer in darker scenes, which can make light changes linger.",
        .labels = {"Vanilla", "Fixed", "Fixed, Longer"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .new_in = "2.06",
    },
    // The sky skip of the spatial bounce light pass changes no picture, only frame rate. The row starts on the game's
    // own search; Skipped is the player's choice.
    new renodx::utils::settings::Setting{
        .key = "BounceLightSkyPixels",
        .binding = &shader_injection.custom_flags_3,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 0.f,
        .packed_values = {CUSTOM_FLAGS3__GI_SKY_SEARCH, 0u},
        .can_reset = true,
        .label = "Bounce Light Sky Pixels",
        .section = "Performance (WIP)",
        .tooltip = "Skipped leaves out the bounce light's work on sky pixels, which the sky draws over anyway: the same\n"
                   "picture, faster the more sky is in view. Searched (Vanilla) is the game's behaviour.\n"
                   "Greyed out with Ray Reconstruction Improvements.",
        .labels = {"Searched (Vanilla)", "Skipped"},
        .tint = rendering,
        .is_enabled = []() { return RT_QUALITY == 0.f; },
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .new_in = "2.06",
    },
    new renodx::utils::settings::Setting{
        .key = "SplitShadowMaps",
        .binding = &renodx::games::crimsondesert::engine::performance::split_shadow_maps,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 0.f,
        .can_reset = true,
        .label = "Sun Shadow Map Passes",
        .section = "Performance (WIP)",
        .tooltip = "Passes that draw the two sun shadow maps. 1 (Vanilla) draws both at once; 2 draws them one\n"
                   "after the other, faster with a long Shadow Map Reach.",
        .labels = {"1 (Vanilla)", "2"},
        .tint = rendering,
        .is_enabled = []() { return renodx::games::crimsondesert::engine::performance::Available(); },
        .is_global = true,
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .new_in = "2.06",
    },
    new renodx::utils::settings::Setting{
        .key = "SunShadowRaysSkipSky",
        .binding = &shadow_rows::sun_rays_skip_sky,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 0.f,
        .can_reset = true,
        .label = "Sun Shadow Rays",
        .section = "Performance (WIP)",
        .tooltip = "Every Pixel (Vanilla) fires a sun shadow ray for each pixel; Skip Sky fires none for open sky.\n"
                   "The picture is meant to stay the same. Changing it needs a game restart.\n"
                   "Needs ray traced sun shadows.",
        .labels = {"Every Pixel (Vanilla)", "Skip Sky"},
        .tint = rendering,
        .is_enabled = []() { return renodx::games::crimsondesert::engine::shadows::TracedSunShadowsOn(); },
        .is_global = true,
        .is_visible = []() { return current_settings_mode == rendering_group; },
        .new_in = "2.06",
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::CUSTOM,
        .section = "Performance (WIP)",
        .on_draw = []() { return DrawShadowNote(shadow_rows::SunRaysNote(), true); },
        .is_visible = []() { return current_settings_mode == rendering_group && shadow_rows::SunRaysNote() != nullptr; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::TEXT,
        .label = "Experimental settings may change, break, or be removed at any time.\n",
        .section = "Experimental Presets",
        .tint = wiprendering,
        .is_visible = []() { return current_settings_mode == experimental_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::BUTTON,
        .label = "Recommended",
        .section = "Experimental Presets",
        .group = "button-line-1",
        .tooltip = "Applies recommended values for visible experimental controls.",
        .on_change = []() {
          for (auto* setting : settings) {
            if (setting->key.empty()) continue;
            if (!setting->can_reset) continue;
            if (IsPresetBrightnessSetting(setting->key)) continue;
            if (setting->is_global) continue;
            if (!IsExperimentalPresetSection(setting->section)) continue;
            if (setting->is_visible != nullptr && !setting->is_visible()) continue;
            if (EXPERIMENTAL_RECOMMENDED_VALUES.contains(setting->key)) {
              renodx::utils::settings::UpdateSetting(setting->key, EXPERIMENTAL_RECOMMENDED_VALUES.at(setting->key));
              continue;
            }
            renodx::utils::settings::UpdateSetting(setting->key, setting->default_value);
          } },
        .is_visible = []() { return current_settings_mode == experimental_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::BUTTON,
        .label = "Vanilla",
        .section = "Experimental Presets",
        .group = "button-line-1",
        .tooltip = "Restores visible experimental controls to vanilla/off behavior.",
        .on_change = []() {
          for (auto* setting : settings) {
            if (setting->key.empty()) continue;
            if (!setting->can_reset) continue;
            if (IsPresetBrightnessSetting(setting->key)) continue;
            if (setting->is_global) continue;
            if (!IsExperimentalPresetSection(setting->section)) continue;
            if (setting->is_visible != nullptr && !setting->is_visible()) continue;
            if (VANILLA_VALUES.contains(setting->key)) {
              renodx::utils::settings::UpdateSetting(setting->key, VANILLA_VALUES.at(setting->key));
              continue;
            }
            renodx::utils::settings::UpdateSetting(setting->key, setting->default_value);
          } },
        .is_visible = []() { return current_settings_mode == experimental_group; },
    },
    new renodx::utils::settings::Setting{
        // Key is intentionally "SPMISQuality" (not the historical "RaytracingQuality" or the
        // dev-only "RaytracingQualityDev"): dev-test configs may carry a nonzero value under
        // the old dev key, and reusing it would silently arm a tier once RR is detected. The
        // new key orphans those stale values and always starts at Off.
        .key = "SPMISQuality",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 0.f,
        // Shipping SPMIS quality ladder (RT_QUALITY, 2 bits). Every active tier runs the
        // stochastic pairwise MIS wide-pooling resampler (Hedstrom et al., Eurographics 2026)
        // in the spatial shader; the tiers are incremental left->right:
        //   RT_QUALITY==0 "Off"            = pure vanilla RT lighting (only the unconditional
        //                                    F3 reservoir age-mask defect fix runs).
        //   RT_QUALITY==2 "SPMIS Balanced" = conditioning (wide-kernel pairwise-MIS pooling
        //                                    with compatibility-guided selection, raygen and
        //                                    temporal decorrelation) plus the variance-gated
        //                                    de-clamp knee that restores bright indirect light
        //                                    the engine's asymmetric resolve saturate clips.
        //   RT_QUALITY==3 "SPMIS Boosted"  = Balanced + a confidence+variance-gated energy
        //                                    lift past the vanilla ceiling ([Patch: RRLadderLift]).
        // RT_QUALITY==1 (conditioning only, no energy change) remains implemented in the
        // shaders but is not exposed here: it does not beat vanilla noise on its own, and the
        // pooling brightness bias it revealed is awaiting an unbiasedness audit before that
        // tier can honestly be offered as a denoise option.
        .packed_values = {0u, CUSTOM_FLAGS__RT_QUALITY_BIT1, CUSTOM_FLAGS__RT_QUALITY_BIT0 | CUSTOM_FLAGS__RT_QUALITY_BIT1},
        .can_reset = true,
        .label = "Ray Reconstruction Improvements",
        .section = "Experimental Raytracing",
        // Stochastic pairwise MIS resampling (Hedstrom et al., Eurographics 2026): Balanced adds pairwise MIS
        // resampling, compatibility-guided neighbour selection and a variance-gated de-clamp; Boosted adds a
        // confidence-gated lift.
        .tooltip = "Brighter, fuller indirect light from ray tracing. Each option includes the previous one.\n"
                   "Off - vanilla RT lighting\n"
                   "SPMIS Balanced - restores bright bounce light the game clips; fuller sun and sky bounce outdoors\n"
                   "SPMIS Boosted - bolder indirect light; slightly noisier than Off in places",
        .labels = {"Off", "SPMIS Balanced", "SPMIS Boosted"},
        .tint = wiprendering,
        .is_enabled = []() { return RR_ENABLED; },
        .is_visible = []() { return current_settings_mode == experimental_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::TEXT,
        .label = "Aurora uses in-game time, nightly variation, and expanded color presets.\n",
        .section = "Aurora",
        .is_visible = []() { return current_settings_mode == experimental_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::TEXT,
        .label = "Detected: Ray Reconstruction / Ray Regeneration is active.\n",
        .section = "Aurora",
        .is_visible = []() { return current_settings_mode == experimental_group && RR_ENABLED; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::TEXT,
        .label = "Not detected: controls below require Ray Reconstruction / Ray Regeneration.\n",
        .section = "Aurora",
        .tint = 0xaa0000,
        .is_visible = []() { return current_settings_mode == experimental_group && !RR_ENABLED; },
    },
    new renodx::utils::settings::Setting{
        .key = "AuroraBorealis",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 0.f,
        .packed_values = {0u, CUSTOM_FLAGS__AURORA_BOREALIS},
        .can_reset = true,
        .label = "Aurora Borealis",
        .section = "Aurora",
        .tooltip = "Adds an aurora borealis effect to the night sky.\n"
                   "Off = no aurora. On = aurora enabled.\n"
                   "Turning it off and on rolls a new color, shape, and appearance chance.\n"
                   "If no profile had it on when the game started, a new look each night starts after a restart.\n"
                   "Disabled until Ray Reconstruction / Ray Regeneration is detected.",
        .labels = {"Off", "On"},
        .tint = wiprendering,
        .is_enabled = []() { return RR_ENABLED; },
        .is_visible = []() { return current_settings_mode == experimental_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "AuroraBrightness",
        .binding = &shader_injection.aurora_brightness,
        .default_value = 25.f,
        .label = "Aurora Brightness",
        .section = "Aurora",
        .tooltip = "Controls the overall brightness of the aurora borealis effect.\n"
                   "Disabled until Ray Reconstruction / Ray Regeneration is detected and Aurora Borealis is enabled.",
        .tint = wiprendering,
        .max = 100.f,
        .is_enabled = []() { return RR_ENABLED && (CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__AURORA_BOREALIS) != 0u; },
        .is_visible = []() { return current_settings_mode == experimental_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "AuroraChance",
        .binding = &shader_injection.aurora_chance,
        .default_value = 40.f,
        .label = "Aurora Appearance Chance",
        .section = "Aurora",
        .tooltip = "Percentage chance for the aurora to appear each night.\n"
                   "0 = never appears, 100 = always appears.\n"
                   "Disabled until Ray Reconstruction / Ray Regeneration is detected and Aurora Borealis is enabled.",
        .tint = wiprendering,
        .max = 100.f,
        .is_enabled = []() { return RR_ENABLED && (CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__AURORA_BOREALIS) != 0u; },
        .is_visible = []() { return current_settings_mode == experimental_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "StylizedLunarPhase",
        .binding = &shader_injection.stylized_lunar_phase,
        .default_value = 0.f,
        .can_reset = true,
        .label = "Stylized Lunar Phase / Eclipse",
        .section = "Sky / Celestial",
        .tooltip = "Controls a stylized lunar phase/eclipse effect with eclipsing shadow, shadow-side fill, and red terminator glow.\n"
                   "This is not a realistic lunar phase or eclipse simulation.\n"
                   "0 = vanilla/no stylized eclipse. 100 = recommended stylized crescent. 200 = full stylized eclipse.",
        .min = 0.f,
        .max = 200.f,
        .format = "%.0f%%",
        .is_enabled = []() { return MOON_ADJUSTMENTS == 1.f; },
        .is_visible = []() { return current_settings_mode == experimental_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "MilkyWayAlphaOcclusion",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 0.f,
        .packed_values = {0u, CUSTOM_FLAGS__MILKY_WAY_ALPHA_OCCLUSION},
        .can_reset = true,
        .label = "Milky Way Alpha Occlusion",
        .section = "Sky / Celestial",
        .tooltip = "Experimental: for replacement Milky Way textures that carry their own alpha.\n"
                   "Off = the texture's alpha is ignored.\n"
                   "On = alpha controls procedural star and sparkle visibility in the visible sky. Alpha 0 leaves stars visible; alpha 1 fully occludes them behind custom texture content.\n"
                   "Do not use with the game's vanilla Milky Way texture or replacement textures without authored alpha coverage; no-alpha/full-alpha textures can make stars and sparkle highlights disappear.",
        .labels = {"Off", "On"},
        .is_visible = []() { return current_settings_mode == experimental_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "DisableDistortion",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS__DISABLE_DISTORTION},
        .can_reset = true,
        .label = "Disable Distortion",
        .section = "Effects",
        .tooltip = "The game's heat-haze and screen distortion effects run at reduced resolution,\n"
                   "which looks like particle noise around the source.\n"
                   "Vanilla = distortion on, with the noise.\n"
                   "Disabled = skips the pass, removing the noise.",
        .labels = {"Vanilla", "Disabled"},
        .is_visible = []() { return current_settings_mode == experimental_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "DisableUIShaders",
        .binding = &disable_ui_shaders,
        .value_type = renodx::utils::settings::SettingValueType::BOOLEAN,
        .default_value = 0.f,
        .can_reset = true,
        .label = "Disable UI/HUD",
        .section = "Capture Tools",
        .tooltip = "Skips known UI vertex shader draw families for gameplay captures.\n"
                   "Only takes effect while gameplay is rendering: boot logos, the title\n"
                   "screen, and menus before a save is loaded keep their UI, so starting\n"
                   "the game with this enabled never shows a black screen.\n"
                   "Off = normal UI/HUD rendering.",
        .labels = {"Off", "On"},
        .is_visible = []() { return current_settings_mode == experimental_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "SDRHDRToggle",
        .binding = &hdr_settings_toggle,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .can_reset = false,
        .label = "UI Mode Override",
        .section = "Utility",
        .tooltip = "This is automatically set based on the detected color space, but this control is provided in case of errors.",
        .labels = {"SDR", "HDR"},
        .is_global = true,
        .is_visible = []() { return current_settings_mode == tone_mapping_group || current_settings_mode == basic_group; },
    },
    // Troubleshooting is shown in the Experimental tab; the copy, marker, folder and notice rows only
    // while Debug Logging is on.
    debug_logging_setting,
    debug_copy_setup_setting,
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::BUTTON,
        .label = "Copy Support Report",
        .section = "Troubleshooting",
        .tooltip = "Copies the build, the system and the changed settings\nto the clipboard, to paste into a report.\nAlso copies the game's own graphics settings.",
        .on_click = []() {
          const std::string report = BuildSupportReport(settings);
          ImGui::SetClipboardText(report.c_str());
          return false; },
        .is_visible = []() { return ExperimentalTabShown(); },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::BUTTON,
        .label = "Add Log Marker",
        .section = "Troubleshooting",
        .group = "button-line-1",
        .tooltip = "Writes a numbered marker and the shaders running right now to the log.",
        .on_click = []() {
          shader_activity::Marker();
          return false; },
        .is_visible = []() { return DebugLoggingRowsShown(); },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::BUTTON,
        .label = "Open Log Folder",
        .section = "Troubleshooting",
        .group = "button-line-1",
        .tooltip = "Opens the folder with the log files.",
        .on_click = []() {
          debug_log::OpenFolder();
          return false; },
        .is_visible = []() { return DebugLoggingRowsShown(); },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::TEXT,
        .label = "The last session ended unexpectedly. Send the newest files from the log folder.",
        .section = "Troubleshooting",
        .is_visible = []() { return DebugLoggingRowsShown() && debug_log::PreviousSessionUnclean(); },
    },
    // The game can delete its crash file when it starts (past 8 MB or 2 days), so save it before relaunch.
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::TEXT,
        .label = "After a crash, copy the newest file in %LOCALAPPDATA%\\Pearl Abyss\\DumpCache\\reports before starting the game again.",
        .section = "Troubleshooting",
        .is_visible = []() { return DebugLoggingRowsShown() && debug_log::PreviousSessionUnclean(); },
    },
    // new renodx::utils::settings::Setting{
    //     .value_type = renodx::utils::settings::SettingValueType::BUTTON,
    //     .label = "Reset All",
    //     .section = "Options",
    //     .group = "button-line-2",
    //     .on_change = []() {
    //       for (auto* setting : settings) {
    //         if (setting->key.empty()) continue;
    //         if (!setting->can_reset) continue;
    //         renodx::utils::settings::UpdateSetting(setting->key, setting->default_value);
    //       }
    //     },
    // },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::TEXT,
        .label = "Out of the box, the mod uses our recommended settings. These have been carefully selected to offer a good balance for everybody. A ton of controls are provided for tuning to preference by adjusting the settings mode, if desired.",
        .section = "Tips",
        .is_visible = []() { return current_settings_mode == basic_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::CUSTOM,
        .label = "Links",
        .section = "Links",
        .group = "button-line-1",
        .on_draw = []() {
          ImGui::TextLinkOpenURL("RenoDX Discord", "https://discord.gg/QgXDCfccRy");
          ImGui::SameLine();
          ImGui::TextLinkOpenURL("Github", "https://github.com/clshortfuse/renodx");
          ImGui::SameLine();
          ImGui::TextLinkOpenURL("More RenoDX Mods", "https://github.com/clshortfuse/renodx/wiki/Mods/");
          ImGui::SameLine();
          ImGui::TextLinkOpenURL("Forge's Ko-Fi", "https://ko-fi.com/forge87682");
          ImGui::SameLine();
          ImGui::TextLinkOpenURL("Jon's Ko-Fi", "https://ko-fi.com/kickfister");
          ImGui::SameLine();
          ImGui::TextLinkOpenURL("ShortFuse's Ko-Fi", "https://ko-fi.com/shortfuse");
          return false; },
        .is_visible = []() { return current_settings_mode == basic_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::TEXT,
        .label =
            "Crimson Desert mod by Forge, Jon (OopyDoopy/Kickfister), FyrenGG, and Shortfuse. Built on Shortfuse's RenoDX framework.",
        .section = "About",
        .is_visible = []() { return current_settings_mode == basic_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::TEXT,
        .label = "Credit to Lilium for the RCAS implementation!",
        .section = "About",
        .is_visible = []() { return current_settings_mode == basic_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::TEXT,
        .label = "Credits and ty to both Gerardo LCDF for Godot & KnighTec for Blitz-FX source which helped with aurora borealis implementation",
        .section = "About",
        .is_visible = []() { return current_settings_mode == basic_group; },
    },
    new renodx::utils::settings::Setting{
        .value_type = renodx::utils::settings::SettingValueType::TEXT,
        .label = "This build was compiled on " + build_date + " at " + build_time + ".",
        .section = "About",
        .is_visible = []() { return current_settings_mode == basic_group; },
    },
    // Master state, kept last on purpose: loading a preset writes settings in list order, so every
    // feature is restored before this reopens the gate and no frame sees a half-loaded preset.
    // Presets written before this key existed fall back to the active default.
    new renodx::utils::settings::Setting{
        .key = "RenoDXActive",
        .binding = &renodx_active,
        .value_type = renodx::utils::settings::SettingValueType::BOOLEAN,
        .default_value = 1.f,
        .can_reset = false,
        .label = "RenoDX Active",
        .is_visible = []() { return false; },
    },
};

void OnPresetOff() {
  renodx::utils::settings::UpdateSettings({
      // First in the batch so replacements stop before the individual values are neutralized;
      // otherwise draw threads briefly see active replacements running against vanilla values.
      {"RenoDXActive", 0.f},
      {"ToneMapType", 0.f},
      {"ToneMapPeakNits", 1000.f},
      {"ToneMapGameNits", 203.f},
      {"SDRBlackCrushFix", 0.f},

      {"ToneMapHueRestore", 10.f},
      {"ToneMapBlowout", 0.f},

      {"ColorGradeExposure", 1.f},
      {"ColorGradeHighlights", 50.f},
      {"ColorGradeShadows", 50.f},
      {"ColorGradeContrast", 50.f},
      {"ColorGradeSaturation", 50.f},
      {"ColorGradeHighlightSaturation", 50.f},
      {"ToneMapFlare", 0.f},
      {"ColorGradeWhitePointKelvin", 65.f},
      {"CustomToneMapMidgrayAdjust", 100.f},

      {"FxFilmGrainType", 0.f},
      {"FxFilmGrain", 50.f},
      {"FxChromaticAberration", 100.f},
      {"FxLensFlareStrength", 100.f},
      {"FxSharpeningType", 0.f},
      {"FxSharpening", 100.f},
      {"FxVignette", 100.f},

      {"BloomStrength", 100.f},

      {"LocalLightHueCorrection", 0.f},
      {"LocalLightSaturation", 50.f},

      {"SpectralSky", 0.f},
      {"DirectLightColorFix", 0.f},
      {"SunImprovements", 0.f},
      {"MoonAdjustments", 0.f},
      {"MoonDiskSize", 1.f},
      {"StylizedLunarPhase", 0.f},
      {"ContactShadows", 0.f},
      {"ContactShadowReach", 1.f},
      {"MicroShadowStrength", 1.f},
      {"ShadowBandFix", 0.f},
      {"MicroShadowFlickerFix", 0.f},
      {"FoliageImprovements", 0.f},
      {"SPMISQuality", 0.f},
      {"MaterialImprovements", 0.f},
      {"FoliageSpeedTreeWindCoherence", 0.f},
      {"AtmosphericFoliageFlickerFix", 0.f},
      {"FoliageSnowPatchFix", 0.f},
      {"SmokeFix", 0.f},
      {"FineParticleFix", 0.f},
      {"RRMenuNoiseFix", 0.f},
      {"ShadowEdgeNoiseFix", 0.f},
      {"DawnDuskImprovements", 0.f},
      {"CustomWeatherEditing", 0.f},
      {"SnowFogFix", 0.f},
      {"DisableAWB", 0.f},
      {"AuroraBorealis", 0.f},
      {"AuroraBrightness", 25.f},
      {"AuroraChance", 40.f},
      {"NightSkyAttenuation", 0.f},
      {"MilkyWayLightIntensity", 1.f},
      {"MilkyWayAlphaOcclusion", 0.f},
      {"PurkinjeEffect", 0.f},
      {"DisableUIShaders", 0.f},
      {"DisableDistortion", 0.f},

      {"ImprovedAutoExposure", 0.f},
      {"AE_PerceptualMinBrightness", 1.f},
      {"AE_PerceptualMaxBrightness", 5.f},
      {"AE_TargetSmoothing", 100.f},
      {"AE_DynamismHigh", 40.f},
      {"AE_DynamismLow", 50.f},
      {"AE_Speed", 50.f},
      {"AE_DarkToLightTime", 1.f},
      {"AE_LightToDarkTime", 4.3f},
      {"AE_EnvironmentBias", 0.f},
  });
}

bool fired_on_init_swapchain = false;

// Debug Logging work for one present. The log's parts run every present so a switch flip is picked up
// there; everything else returns at once while the log is off.
void OnPresentDebugLogging(reshade::api::swapchain* swapchain) {
  ++debug_present_count;
  debug_log::SetFrame(debug_present_count);
  debug_log::RunPresentParts();
  if (!debug_log::Enabled()) return;
  const uint64_t now_ms = GetTickCount64();
  if (now_ms - debug_settings_logged_ms >= 1000) {
    debug_settings_logged_ms = now_ms;
    debug_log::LogSettings(settings);
  }
  debug_log::LogFlags(CUSTOM_FLAGS_AS_UINT);
  debug_log::LogFlags2(CUSTOM_FLAGS2_AS_UINT);
  debug_log::LogFlags3(CUSTOM_FLAGS3_AS_UINT);
  debug_log::OnPresentTick();
  debug_log::PollDeviceRemoved(swapchain != nullptr ? swapchain->get_device() : nullptr);
}

void OnPresent(reshade::api::command_queue* /*queue*/,
               reshade::api::swapchain* swapchain,
               const reshade::api::rect* /*source_rect*/,
               const reshade::api::rect* /*dest_rect*/,
               uint32_t /*dirty_rect_count*/,
               const reshade::api::rect* /*dirty_rects*/) {
  renodx::games::crimsondesert::engine::shadows::flicker_fix =
      MICRO_SHADOW_QUALITY > MICRO_SHADOW_QUALITY_OFF && (CUSTOM_FLAGS2_AS_UINT & CUSTOM_FLAGS2__MICRO_SHADOW_FLICKER_FIX) != 0u;
  renodx::games::crimsondesert::engine::Tick(renodx::utils::settings::preset_index == 0);
  shadow_rows::Tick();

  // Basic postprocess final-output detector. The flag marks that the SDR material
  // composite render path is active; the final-vs-intermediate decision happens per draw
  // inside the PostProcessMaterial composite shader via the game's own _etcParams.z constant
  // (the composite manually sRGB-encodes only when feeding a standalone SDR final;
  // when it writes the display target directly the sRGB view encodes in hardware and
  // _etcParams.z is 0). The in-shader test has zero latency; a CPU-side windowed
  // detector cannot keep up with transitions while gliding or loading, when the game
  // swaps between composite-final and standalone-final arrangements. Those delayed
  // detections leave a few wrong-state frames, visible as gamma/vignette flashes.
  constexpr int kBasicPostprocessLookback = 4;
  if (presents_since_material_draw < 1000) {
    presents_since_material_draw++;
  }
  if (presents_since_scene_output_draw < 1000) {
    presents_since_scene_output_draw++;
  }
  if (postprocess_material_draw) {
    presents_since_material_draw = 0;
  }
  if (scene_output_draw) {
    presents_since_scene_output_draw = 0;
  }
  postprocess_material_draw = false;
  scene_output_draw = false;

  uint32_t custom_flags = CUSTOM_FLAGS_AS_UINT;
  const bool basic_postprocess_now = !last_is_hdr
                                     && presents_since_material_draw <= kBasicPostprocessLookback;
  if (basic_postprocess_now) {
    custom_flags |= CUSTOM_FLAGS__BASIC_POSTPROCESS_FINAL;
  } else {
    custom_flags &= ~CUSTOM_FLAGS__BASIC_POSTPROCESS_FINAL;
  }

  // Ray Reconstruction detection uses a long grace period after the last detector dispatch.
  // The RR detector dispatches (PrepareDlssRRCS / EvaluateSpecularRadianceCS) can stop
  // running while OnPresent continues during loading screens, location discovery, or menus.
  // A short grace period (on the order of 30 presents) reads those pauses as "RR turned off",
  // making every RR_ENABLED
  // consumer (MATERIAL_IMPROVEMENTS, RT_QUALITY, PURKINJE_EFFECT,
  // AURORA_BOREALIS_ENABLED, CUSTOM_WEATHER_EDITING) snap off and back on across
  // the whole scene as an abrupt color/lighting shift. Real RR settings changes go
  // through the game menu, so reflecting them within the grace period is not visible
  // during gameplay, and after a pause the flag turns on again as soon as an RR detector
  // dispatch is seen.
  constexpr int kRRDropoutLookback = 240;
  if (presents_since_rr_draw < 10000) {
    presents_since_rr_draw++;
  }
  if (rr_draw) {
    presents_since_rr_draw = 0;
  }
  rr_draw = false;
  if (presents_since_rr_draw <= kRRDropoutLookback) {
    custom_flags |= CUSTOM_FLAGS__RR_ENABLED;
  } else {
    custom_flags &= ~CUSTOM_FLAGS__RR_ENABLED;
  }

  shader_injection.custom_flags = std::bit_cast<float>(custom_flags);

  // Seed at startup, on deliberate re-enable, or at sunset after observed daylight.
  // RR recovery and shadow-dispatch gaps preserve the current night's variation.
  const bool aurora_requested_enabled = (custom_flags & CUSTOM_FLAGS__AURORA_BOREALIS) != 0u;
  const bool weather_requested_enabled = (custom_flags & CUSTOM_FLAGS__CUSTOM_WEATHER_EDITING) != 0u;
  const auto scene_sun = renodx::games::crimsondesert::sky_sun::Consume(
      aurora_requested_enabled || weather_requested_enabled);
  if (aurora_session.Update(aurora_requested_enabled, scene_sun)) {
    RerollAuroraSessionSeed();
  }

  // Dynamic Dawn/Dusk Hues takes a new preset once per night, from the sky sun observer when it
  // has a recent sample, otherwise from the night shadow pass below.
  const auto now = std::chrono::steady_clock::now();
  if (scene_sun.has_value()) dawn_dusk_last_sun_sample = now;
  const bool sun_observer_live = dawn_dusk_last_sun_sample != std::chrono::steady_clock::time_point{}
                                 && now - dawn_dusk_last_sun_sample < std::chrono::seconds(10);
  const bool dusk_ended = dawn_dusk_sun_edge.Update(scene_sun);

  // Debug Logging trail of the re-roll: whether the observer reads the sun (or why not, after 10 s without a
  // sample), and each daylight and sunset it acts on.
  if (weather_requested_enabled && debug_log::Enabled()) {
    namespace sky_sun = renodx::games::crimsondesert::sky_sun;
    static std::chrono::steady_clock::time_point trail_since = now;
    static int logged_result = -1;
    static bool was_daylight = false;
    constexpr int kSample = static_cast<int>(sky_sun::ReadResult::kSample);
    if (!sky_sun::attached) {
      if (logged_result == -1) {
        debug_log::Write("dawn/dusk hues: the sky sun observer is not attached in this launch (Dynamic Dawn/Dusk Hues"
                         " and the aurora were off at start); new presets come only from the night shadow pass,"
                         " which runs with ray traced sun/moon shadows Off");
        logged_result = 0;
      }
    } else if (scene_sun.has_value()) {
      if (logged_result != kSample) {
        debug_log::Write("dawn/dusk hues: the sky sun observer reads the sun (height %.3f), from the memory the"
                         " game copies its scene constants from",
                         scene_sun->elevation);
        logged_result = kSample;
      }
    } else if (!sun_observer_live && now - trail_since >= std::chrono::seconds(10)) {
      const int result = sky_sun::last_result.load(std::memory_order_relaxed);
      if (result != logged_result && result != kSample) {
        debug_log::Write("dawn/dusk hues: the sky sun observer has no sample for 10 s: %s"
                         " (small copies looked at %u, from CPU-readable memory %u, with a sun direction %u)",
                         sky_sun::ReadResultText(result),
                         sky_sun::learn_seen.load(std::memory_order_relaxed),
                         sky_sun::learn_readable.load(std::memory_order_relaxed),
                         sky_sun::learn_decoded.load(std::memory_order_relaxed));
        logged_result = result;
      }
    }
    const bool daylight = dawn_dusk_sun_edge.DaylightConfirmed();
    if (daylight != was_daylight && scene_sun.has_value()) {
      if (daylight) {
        debug_log::Write("dawn/dusk hues: daylight seen (sun height %.3f), the next dusk picks a new preset",
                         scene_sun->elevation);
      } else if (dawn_dusk_sun_edge.Evening() || dusk_ended) {
        debug_log::Write("dawn/dusk hues: sunset seen (sun height %.3f)", scene_sun->elevation);
      }
    }
    was_daylight = daylight;
  }

  if (dusk_ended && !dawn_dusk_rolled_this_night) {
    RerollDawnDuskWeather();
    debug_log::Write("dawn/dusk hues: new preset for day %u, from the sky sun observer (sun height %.3f)",
                     dawn_dusk_day_counter, scene_sun.has_value() ? scene_sun->elevation : 0.f);
  }
  if (dawn_dusk_sun_edge.DaylightConfirmed()) dawn_dusk_rolled_this_night = false;

  night_check_counter++;
  if (night_check_counter >= 30) {
    if (!night_shader_state_initialized) {
      // Establish the first sampled state without treating an already-night
      // save as a new dusk transition.
      night_shader_state_initialized = true;
    } else if (night_shader_active && !night_shader_was_active) {
      if (!sun_observer_live && !dawn_dusk_rolled_this_night) {
        RerollDawnDuskWeather();
        debug_log::Write("dawn/dusk hues: new preset for day %u, from the night shadow pass", dawn_dusk_day_counter);
      }
    } else if (!night_shader_active && night_shader_was_active && !sun_observer_live) {
      // The night pass stopping is the fallback's evidence of daylight.
      dawn_dusk_rolled_this_night = false;
    }
    night_shader_was_active = night_shader_active;
    night_shader_active = false;
    night_check_counter = 0;
  }

  // --- Dawn/dusk weather blend ramp ---
  // After a seed re-roll, ramp blend from 0 to 1 over dawn_dusk_blend_duration seconds.
  // The shader lerps between previous and current preset using this value.
  {
    auto elapsed = std::chrono::steady_clock::now() - dawn_dusk_blend_start;
    float seconds = std::chrono::duration<float>(elapsed).count();
    float blend = (dawn_dusk_blend_duration > 0.f) ? (seconds / dawn_dusk_blend_duration) : 1.f;
    shader_injection.dawn_dusk_weather_blend = (blend >= 1.f) ? 1.f : blend;
  }

  // Last, so the flags it logs are the ones this present published.
  rr_menu_reset::Tick(rr_menu_noise_fix != 0.f && renodx_active != 0.f);
  OnPresentDebugLogging(swapchain);
}

void OnInitSwapchain(reshade::api::swapchain* swapchain, bool resize) {
  // Stored even while Debug Logging is off, so a later Start can write it.
  debug_log::LogSwapchain(swapchain, resize);

  last_is_hdr = renodx::utils::swapchain::IsHDRColorSpace(swapchain);
  {
    const std::unique_lock lock(renodx::utils::mutex::global_mutex);
    const uint32_t flags = CUSTOM_FLAGS3_AS_UINT;
    shader_injection.custom_flags_3 = std::bit_cast<float>(last_is_hdr ? flags | CUSTOM_FLAGS3__NATIVE_HDR
                                                                       : flags & ~CUSTOM_FLAGS3__NATIVE_HDR);
  }

  hdr_settings_toggle = last_is_hdr ? 1.f : 0.f;
  renodx::utils::settings::UpdateSetting("SDRHDRToggle", hdr_settings_toggle);

  if (fired_on_init_swapchain) return;
  fired_on_init_swapchain = true;

  auto peak = renodx::utils::swapchain::GetPeakNits(swapchain);
  if (peak.has_value()) {
    tone_map_peak_nits_setting->default_value = roundf(peak.value());
  } else {
    tone_map_peak_nits_setting->default_value = 1000.f;
  }
  tone_map_diffuse_white_setting->default_value = fmin(renodx::utils::swapchain::ComputeReferenceWhite(tone_map_peak_nits_setting->default_value), 203.f);
}

void OnInitDevice(reshade::api::device* device) {
  {
    // Before the game creates its character tables: the box fix row as it was saved before this launch; On, the
    // row's default, when it was never saved.
    int box_fix = 1;
    reshade::get_config_value(nullptr, "renodx", "CharacterShadowBoxFix", box_fix);
    renodx::games::crimsondesert::engine::shadows::ApplyAtLaunch(box_fix != 0);
  }
#if RENODX_CRIMSONDESERT_DEV_TOOLS
  // Before the game creates its animated mesh buffers: the scale saved by the hidden row in an earlier session.
  static bool launch_applied = false;
  if (!launch_applied) {
    launch_applied = true;
    float scale = 1.f;
    reshade::get_config_value(nullptr, "renodx", "DevCharacterBufferScale", scale);
    renodx::games::crimsondesert::engine::launch::Apply(scale);
    renodx::games::crimsondesert::engine::console::Launch();
  }
#endif
  // Stored even while Debug Logging is off, so a later Start can write it.
  debug_log::LogDevice(device);
}

void OnDestroyDevice(reshade::api::device* device) {
  debug_log::OnDestroyDevice(device);
}

}  // namespace

extern "C" __declspec(dllexport) constexpr const char* NAME = "RenoDX - Crimson Desert";
extern "C" __declspec(dllexport) constexpr const char* DESCRIPTION = "RenoDX for Crimson Desert";

// Runs after DllMain, outside the loader lock. Debug Logging saved as on starts here, because opening
// the log reads files and takes a module snapshot, which DllMain must not do. Returning false would
// make ReShade unload the add-on.
extern "C" __declspec(dllexport) bool AddonInit(HMODULE /*addon_module*/, HMODULE /*reshade_module*/) {
  if (debug_logging_setting->GetValue() != 0.f) ApplyDebugLogging(true);
  return true;
}

// Releases up to 2.05 saved one row, ContactShadowQuality (0 off, 1 to 3 its tiers); test builds also saved
// MicroShadowMethod. A profile that has those and not the rows that replaced them gets the same picture from the new
// ones, once.
static void CarryOverContactShadowRows() {
  const std::string profile = renodx::utils::settings::GetCurrentPresetName();
  if (profile.empty()) return;
  float saved = 0.f;
  if (reshade::get_config_value(nullptr, profile.c_str(), "ContactShadows", saved)) return;
  float tier = 0.f;
  if (!reshade::get_config_value(nullptr, profile.c_str(), "ContactShadowQuality", tier)) return;
  float method = 0.f;
  reshade::get_config_value(nullptr, profile.c_str(), "MicroShadowMethod", method);
  const float contact = tier < 0.5f ? 0.f : (method > 0.5f ? 2.f : 1.f);
  const float reach = tier < 0.5f ? 1.f : std::clamp(tier - 1.f, 0.f, 2.f);
  renodx::utils::settings::UpdateSetting("ContactShadows", contact);
  renodx::utils::settings::UpdateSetting("ContactShadowReach", reach);
  reshade::set_config_value(nullptr, profile.c_str(), "ContactShadows", contact);
  reshade::set_config_value(nullptr, profile.c_str(), "ContactShadowReach", reach);
}

// Runs before ReShade unloads the add-on (the game let go of its last device), outside the loader
// lock: the Debug Logging position thread is stopped and waited for here, since DllMain must not wait.
extern "C" __declspec(dllexport) void AddonUninit(HMODULE /*addon_module*/, HMODULE /*reshade_module*/) {
  position_trail::Shutdown();
}

namespace {
namespace shadow_rows {

// Every row of the Shadows section gets a value. Vanilla is every row at the game's own and every fix off. The
// other three turn every fix on: V1 is the contact shadows of the last release with the ray traced rows at vanilla,
// V2 the rebuilt ones (shadow maps from 20 to 60 m), Max (WIP) the other rows at the end of their sliders with the
// same shadow maps as V2. The two shadow map rows stay at vanilla in Vanilla and V1.
void ApplyPreset(int preset) {
  static const std::unordered_map<std::string, float> fixes = {
      {"CharacterShadowFlashFix", 1.f},
      {"CharacterShadowBoxFix", 1.f},
      {"DistantTerrainFlashFix", 1.f},
      {"ShadowBandFix", 1.f},
      {"MicroShadowFlickerFix", 1.f},
      {"ShadowEdgeNoiseFix", 1.f},
  };
  static const std::unordered_map<std::string, float> rows[4] = {
      {{"ContactShadows", 0.f}, {"ContactShadowReach", 1.f}, {"MicroShadowStrength", 1.f}},
      {{"ContactShadows", 1.f}, {"ContactShadowReach", 1.f}, {"MicroShadowStrength", 1.f}},
      {{"ContactShadows", 2.f},
       {"ContactShadowReach", 0.f},
       {"MicroShadowStrength", 0.f},
       {"RayTracedShadowDistance", 6.f},
       {"CharacterShadowDistance", 160.f},
       {"CharacterShadowBodies", 180.f},
       {"ShadowMapStartDistance", 20.f},
       {"ShadowMapReachDistance", 60.f}},
      {{"ContactShadows", 2.f},
       {"ContactShadowReach", 2.f},
       {"MicroShadowStrength", 2.f},
       {"RayTracedShadowDistance", 8.f},
       {"CharacterShadowDistance", 200.f},
       {"CharacterShadowBodies", 240.f},
       {"ShadowMapStartDistance", 20.f},
       {"ShadowMapReachDistance", 60.f}},
  };
  const auto& table = rows[std::clamp(preset, 0, 3)];
  for (auto* setting : settings) {
    if (setting->section != "Shadows" || setting->key.empty() || !setting->can_reset) continue;
    float value = 0.f;  // a list row has the game's own at 0
    if (table.contains(setting->key)) {
      value = table.at(setting->key);
    } else if (setting->named_value.has_value()) {
      value = setting->named_value.value();  // a number row has it at the number named Vanilla
    } else if (preset != 0 && fixes.contains(setting->key)) {
      value = fixes.at(setting->key);
    } else if (setting->key.starts_with("Dev")) {
      continue;  // hidden development rows keep what they have
    }
    renodx::utils::settings::UpdateSetting(setting->key, value);
  }
}

}  // namespace shadow_rows
}  // namespace

// Far ray traced sun shadows (test row). The game's sun shadow ray generation shader only traces pixels that lie
// inside its per-frame shadow cascades (128 units), although the ray tracing world reaches further (about 200 units).
// A copy of that library with the one branch operand changed (shadows/rt_shadow_range_payload.h) is written over the
// game's copy in memory when the ray tracing pipeline is created, so the pipeline is built from the game's own
// description and nothing else in it differs. Shaders are matched by hash: after a game update that changes the
// library nothing is replaced. The row is read once, when the pipeline is created, so it takes a restart.
namespace rt_shadow_range {

std::once_flag wanted_once;
// The ray's instance mask is left as the game has it. Copies with the mask of the game's other rays (571) and with
// every low mask bit (767) were tried on 2.04.08 and 2.05.00: animated bodies past about 24 m from the camera got no
// shadow from either, so they are not in the acceleration structure there and no mask can reach them.
bool wanted = false;
// Sun Shadow Rays row as saved before this launch: the copy whose ray generation leaves sky pixels (depth at the far
// plane) before tracing, storing the game's own untraced values (lit, 65535). With both distance rows at Vanilla it
// is the game's code with only that exit (PAYLOAD_GAME_SKY_SKIP).
bool skip_sky = false;
// Set once any copy has been written in this launch.
std::atomic<bool> replaced = false;
// Counts each final state of the library in this launch (no copy wanted, replaced, refused), so the Debug Logging
// summary, first written while the game is still starting, is written again once the state is decided.
std::atomic<int> status_changes = 0;

// Past the cascades the ray tracing world holds simpler models than the ones drawn. With the game's own ray start
// (2 mm off the surface) rays on distant roofs began inside those models and hit them: false shadows in stripes along
// the tile rows. The copies therefore lift a ray that starts outside the cascades off the surface by a share of the
// pixel's view depth, 1 mm per metre; inside the cascades the start is the game's. Half and twice that lift, the
// game's own start and a sweep were compared on 2.04.08 and 2.05.00; only this copy is kept.

void Log(const char* text, uint32_t hash, size_t size) {
  char line[192];
  snprintf(line, sizeof(line), "rt_shadow_range: %s (0x%08X, %zu bytes)", text, hash, size);
  reshade::log::message(reshade::log::level::info, line);
}

void ReadWanted() {
  int value = 0;
  float characters = renodx::games::crimsondesert::engine::shadows::kGamePeopleDistance;
  // The character row asks for it at every distance above 20 m but the game's own number (Vanilla).
  wanted = (reshade::get_config_value(nullptr, "renodx", "RayTracedShadowDistance", value) && value != 0) ||
           (reshade::get_config_value(nullptr, "renodx", "CharacterShadowDistance", characters) && characters > 20.5f &&
            std::round(characters) != renodx::games::crimsondesert::engine::shadows::kGamePeopleDistance);
#if RENODX_CRIMSONDESERT_DEV_TOOLS
  // Test builds make it ready at every launch, so both distance rows can be switched without a restart.
  wanted = true;
#endif
  shadow_rows::far_rt_read = wanted ? 2 : 1;
  Log(wanted ? "on for this launch" : "off for this launch", PAYLOAD_NATIVE_HASH, sizeof(PAYLOAD));
  float sky = 0.f;
  skip_sky = reshade::get_config_value(nullptr, "renodx", "SunShadowRaysSkipSky", sky) && sky >= 0.5f;
  shadow_rows::sun_rays_sky_launch = skip_sky ? 2 : 1;
  Log(skip_sky ? "sky skip on for this launch" : "sky skip off for this launch", PAYLOAD_NATIVE_HASH,
      sizeof(PAYLOAD_SKY_SKIP));
  if (!wanted && !skip_sky) ++status_changes;  // nothing will be written in this launch
}

// Ray generation libraries the game has created in this launch while a copy was wanted.
std::atomic<int> libraries_seen = 0;

// Length of the copy's leading bytes that are the game's own: the container header and every part before the DXIL
// part, up to that part's code. Bytes 4 to 19 (the digest) differ. 0 when the copy has no DXIL part.
size_t GameOwnedBytes() {
  uint32_t count = 0;
  memcpy(&count, PAYLOAD + 28, sizeof(count));
  for (uint32_t i = 0; i < count && 32 + 4 * i + 4 <= sizeof(PAYLOAD); ++i) {
    uint32_t offset = 0;
    memcpy(&offset, PAYLOAD + 32 + 4 * i, sizeof(offset));
    if (offset + 8 <= sizeof(PAYLOAD) && memcmp(PAYLOAD + offset, "DXIL", 4) == 0) return offset + 8;
  }
  return 0;
}

void Visit(const reshade::api::shader_desc& desc) {
  if (desc.code == nullptr || desc.code_size < 32) return;
  ++libraries_seen;
  const uint32_t hash = renodx::utils::hash::ComputeCRC32(static_cast<const uint8_t*>(desc.code), desc.code_size);
  if (hash != PAYLOAD_NATIVE_HASH) return;
  // A copy made from another library than the one the hash names (another game version) is never written: its size
  // differs, or the game's own parts before the code do.
  const size_t owned = GameOwnedBytes();
  if (desc.code_size != sizeof(PAYLOAD) || owned <= 20 ||
      memcmp(static_cast<const uint8_t*>(desc.code) + 20, PAYLOAD + 20, owned - 20) != 0) {
    shadow_rows::far_rt_found_size = desc.code_size;
    char line[256];
    snprintf(line, sizeof(line),
             "rt_shadow_range: NOT INSTALLED: game library 0x%08X is %zu bytes, the copy %zu bytes%s; built from"
             " another library, far ray traced shadows stay off",
             hash, desc.code_size, sizeof(PAYLOAD), desc.code_size == sizeof(PAYLOAD) ? " (same size, parts differ)" : "");
    reshade::log::message(reshade::log::level::warning, line);
    debug_log::Write("%s", line);
    ++status_changes;
    return;
  }
  void* target = const_cast<void*>(desc.code);
  DWORD old_protect = 0;
  if (VirtualProtect(target, desc.code_size, PAGE_READWRITE, &old_protect) == 0) {
    Log("memory could not be written, left alone", hash, desc.code_size);
    debug_log::Write("rt_shadow_range: memory could not be written, library left alone (0x%08X, %zu bytes)", hash,
                     desc.code_size);
    return;
  }
  const uint8_t* copy = wanted ? (skip_sky ? PAYLOAD_SKY_SKIP : PAYLOAD) : PAYLOAD_GAME_SKY_SKIP;
  memcpy(target, copy, sizeof(PAYLOAD));
  VirtualProtect(target, desc.code_size, old_protect, &old_protect);
  replaced = true;
  if (wanted) shadow_rows::far_rt_ready = true;
  ++status_changes;
  Log(copy == PAYLOAD ? "library replaced in place"
                      : (wanted ? "library replaced in place, sky skip with it" : "library replaced in place, sky skip only"),
      hash, desc.code_size);
}

bool OnCreatePipeline(
    reshade::api::device* device,
    reshade::api::pipeline_layout layout,
    uint32_t subobject_count,
    const reshade::api::pipeline_subobject* subobjects) {
  for (uint32_t i = 0; i < subobject_count; ++i) {
    const auto& subobject = subobjects[i];
    if (subobject.type != reshade::api::pipeline_subobject_type::raygen_shader) continue;
    std::call_once(wanted_once, ReadWanted);
    if (!wanted && !skip_sky) return false;
    for (uint32_t j = 0; j < subobject.count; ++j) {
      Visit(static_cast<const reshade::api::shader_desc*>(subobject.data)[j]);
    }
  }
  return false;  // nothing in the description itself is changed
}

// The library's state for the Debug Logging summary.
void LibraryStatus(char* out, size_t size) {
  const size_t found = shadow_rows::far_rt_found_size.load();
  if (replaced.load()) {
    snprintf(out, size, "replaced (0x%08X, %zu bytes%s)", PAYLOAD_NATIVE_HASH, sizeof(PAYLOAD),
             !skip_sky ? "" : (wanted ? ", sky skip with it" : ", sky skip only"));
  } else if (found != 0) {
    snprintf(out, size, "NOT INSTALLED: game library 0x%08X is %zu bytes, the copy %zu bytes", PAYLOAD_NATIVE_HASH,
             found, sizeof(PAYLOAD));
  } else if (shadow_rows::far_rt_read.load() == 2 || skip_sky) {
    snprintf(out, size, "NOT INSTALLED: 0x%08X (%zu bytes) not among the %d ray generation libraries created so far",
             PAYLOAD_NATIVE_HASH, sizeof(PAYLOAD), libraries_seen.load());
  } else {
    snprintf(out, size, "not replaced");
  }
}

}  // namespace rt_shadow_range

BOOL APIENTRY DllMain(HMODULE h_module, DWORD fdw_reason, LPVOID lpv_reserved) {
  switch (fdw_reason) {
    case DLL_PROCESS_ATTACH:
      if (!reshade::register_addon(h_module)) return FALSE;
      shadow_rows::CarryOverSavedSteps();  // before the settings and the launch rows are read
      renodx::utils::settings::highlight_versions = {"2.07", "2.06", "2.05 Update 2", "2.05", "2.04.08"};  // rows marked as new or reworked
      renodx::utils::settings::control_share = 0.5f;  // controls and row names share the panel half and half
      DisableWineWorldLoadingReplacements();
      // while (IsDebuggerPresent() == 0) Sleep(100);

      reshade::register_event<reshade::addon_event::create_pipeline>(rt_shadow_range::OnCreatePipeline);
      reshade::register_event<reshade::addon_event::init_device>(OnInitDevice);  // Vendor detection
      reshade::register_event<reshade::addon_event::destroy_device>(OnDestroyDevice);

      reshade::register_event<reshade::addon_event::init_swapchain>(OnInitSwapchain);
      reshade::register_event<reshade::addon_event::present>(OnPresent);

      // Shader activity for Debug Logging. Registered once and left in place; while the switch is off
      // the hook is one atomic load. It reads the hash from the pipeline handle, so its order
      // relative to the mods::shader bind hook does not matter.
      shader_activity::SetTagger(&TagShader);
      reshade::register_event<reshade::addon_event::bind_pipeline>(shader_activity::OnBindPipeline);
      rr_menu_reset::Register();
      debug_log::AddPart({
          .on_start = []() { shader_activity::SetEnabled(true); },
          .on_stop = []() { shader_activity::SetEnabled(false); },
          .on_present = &shader_activity::OnPresent,
          .on_gpu_loss = &shader_activity::OnGpuLost,
      });
      // The game's own settings and the player's place, so the renodx-debug folder alone makes a
      // report. Both cost nothing while the switch is off.
      debug_log::AddPart({
          .on_start = &LogGameSettings,
          .on_present = &OnPresentGameSettings,
      });
      debug_log::AddPart({
          .on_start = &position_trail::Start,
          .on_stop = &position_trail::Stop,
      });
      // The engine side (engine/) writes to the same log: its lines as they come, and each time the log comes on
      // one line per point and the state of far ray tracing, so a report shows which rows could work. On the
      // present thread, where the points are switched.
      renodx::games::crimsondesert::engine::log_sink = [](const char* text) { debug_log::Write("engine: %s", text); };
      debug_log::AddPart({
          .on_present = []() {
            static bool was_on = false;
            static int library_changes_written = -1;
            const bool on = debug_log::Enabled();
            if (on && !was_on) {
              for (const std::string& line : renodx::games::crimsondesert::engine::StatusLines()) {
                debug_log::Write("engine: %s", line.c_str());
              }
              debug_log::Write("engine: %s", renodx::games::crimsondesert::engine::mip_bias::StatusLine().c_str());
            }
            // The far ray traced shadow line: when the log comes on, and again each time the library's state is
            // decided (the summary at launch comes before the game creates its ray tracing pipeline).
            const int library_changes = rt_shadow_range::status_changes.load();
            if (on && (!was_on || library_changes != library_changes_written)) {
              const int read = shadow_rows::far_rt_read.load();
              char library[192];
              rt_shadow_range::LibraryStatus(library, sizeof(library));
              debug_log::Write("engine: far ray traced shadows: %s at launch, library %s",
                               read == 2 ? "asked for" : read == 1 ? "not asked for" : "not decided yet", library);
              library_changes_written = library_changes;
            }
            was_on = on;
          },
      });

      // Register VRS override hooks BEFORE mods::shader registers its draw hooks,
      // so our pre draw injection fires first
      reshade::register_event<reshade::addon_event::destroy_command_list>(OnVRSDestroyCommandList);
      reshade::register_event<reshade::addon_event::draw>(OnVRSDraw);
      reshade::register_event<reshade::addon_event::draw_indexed>(OnVRSDrawIndexed);
      reshade::register_event<reshade::addon_event::draw_or_dispatch_indirect>(OnVRSDrawOrDispatchIndirect);

      renodx::mods::shader::expected_constant_buffer_space = 50;
      renodx::mods::shader::expected_constant_buffer_index = 13;

      renodx::utils::random::binds.push_back(&shader_injection.custom_random);  // film grain

      renodx::mods::shader::allow_multiple_push_constants = true;
      renodx::mods::shader::force_pipeline_cloning = true;

      // Replacement must be owned by the per-draw path, which is the only one that consults
      // on_replace and therefore the only one the master gate can reach. The bind-time path applies
      // replacements straight from OnBindPipeline. mods::shader::Use clears this itself, but only
      // after utils::shader::Use has already published the value to cross-addon shared state, so
      // setting it here — before either runs — is what actually takes effect.
      renodx::utils::shader::use_replace_on_bind = false;

      renodx::utils::settings::on_preset_changed_callbacks.emplace_back(&CarryOverContactShadowRows);

      break;
    case DLL_PROCESS_DETACH:
      // The clean-exit line the next session's previous session check looks for.
      debug_log::Shutdown();
      rr_menu_reset::Remove();
      reshade::unregister_event<reshade::addon_event::create_pipeline>(rt_shadow_range::OnCreatePipeline);
      reshade::unregister_event<reshade::addon_event::init_device>(OnInitDevice);
      reshade::unregister_event<reshade::addon_event::destroy_device>(OnDestroyDevice);
      reshade::unregister_event<reshade::addon_event::init_swapchain>(OnInitSwapchain);
      reshade::unregister_event<reshade::addon_event::present>(OnPresent);
      reshade::unregister_event<reshade::addon_event::bind_pipeline>(shader_activity::OnBindPipeline);
      renodx::games::crimsondesert::engine::Unload();
      reshade::unregister_event<reshade::addon_event::destroy_command_list>(OnVRSDestroyCommandList);
      reshade::unregister_event<reshade::addon_event::draw>(OnVRSDraw);
      reshade::unregister_event<reshade::addon_event::draw_indexed>(OnVRSDrawIndexed);
      reshade::unregister_event<reshade::addon_event::draw_or_dispatch_indirect>(OnVRSDrawOrDispatchIndirect);
      break;
  }

  renodx::utils::settings::Use(fdw_reason, &settings, &OnPresetOff);
  renodx::mods::shader::Use(fdw_reason, custom_shaders, &shader_injection);
  // The sun observer listens to every buffer copy the game records (one compare each once it knows the
  // scene constants), and only the aurora's new look each night and Dynamic Dawn/Dusk Hues' new preset each
  // day read it. It is attached only when one of them is on in the loaded settings or saved on in any
  // profile, so switching profiles keeps the sunset re-roll; ReShade's event lists cannot change once
  // the game renders. Turned on for the first time later in a session, both still run, without the
  // sunset re-roll until the next start (the hues keep the night shadow pass, which runs with ray
  // traced sun/moon shadows Off).
  const auto observer_wanted = []() {
    if ((CUSTOM_FLAGS_AS_UINT & (CUSTOM_FLAGS__AURORA_BOREALIS | CUSTOM_FLAGS__CUSTOM_WEATHER_EDITING)) != 0u) return true;
    const int profiles = static_cast<int>(renodx::utils::settings::preset_strings.size());
    for (int index = 1; index < profiles; ++index) {
      const std::string profile = renodx::utils::settings::GetPresetName(index);
      for (const char* key : {"AuroraBorealis", "CustomWeatherEditing"}) {
        int saved = 0;
        if (reshade::get_config_value(nullptr, profile.c_str(), key, saved) && saved != 0) return true;
      }
    }
    return false;
  };
  if (fdw_reason != DLL_PROCESS_ATTACH || observer_wanted()) {
    renodx::games::crimsondesert::sky_sun::Use(fdw_reason);
  }
  renodx::utils::random::Use(fdw_reason);

  if (fdw_reason == DLL_PROCESS_DETACH) {
    reshade::unregister_addon(h_module);
  }

  return TRUE;
}
