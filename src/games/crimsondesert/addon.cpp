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
#include <array>
#include <atomic>
#include <chrono>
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
#include "./shader_activity.hpp"
#include "./sky_sun_observer.hpp"
#include "./shared.h"

namespace {

ShaderInjectData shader_injection;

bool last_is_hdr = false;
float hdr_settings_toggle = 0.f;

bool debug = false;

// Master state for the Off preset. While this is 0 the addon declines every shader replacement, so
// the game's own pipelines run and the few hooks that are not replacements stand down as well.
float renodx_active = 1.f;

// RR Menu Noise Fix (rr_menu_reset.hpp): read on the present thread, off by default.
float rr_menu_noise_fix = 0.f;

// VRS is always disabled — forces full resolution 1x1 shading rate
// Decomp breaks shaders that use VRS so we hardcode to avoid issues
// with missing or transparent shaders like foliage

float disable_vrs = 1.f;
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
  if (disable_vrs == 0.f) return;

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
    {"ContactShadowQuality", 0.f},
    {"ShadowBandFix", 0.f},
    {"MicroShadowFlickerFix", 0.f},
    {"ShadowDistanceSeamFix", 0.f},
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

// Shadow-dispatch proxy for dawn/dusk weather transitions. Aurora keeps its
// own session because missing dispatches do not establish that daytime occurred.
bool night_shader_active = false;
bool night_shader_was_active = false;
bool night_shader_state_initialized = false;
int night_check_counter = 0;
renodx::games::crimsondesert::AuroraSession aurora_session;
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

// Character Shadow Flash Fix. On the frame a character's detail level switches, the game's ray traced sun shadow
// comes back dark over most of the body. The guarded variant of the shadow shader recognises that from what it
// showed the frame before (shadows/character_shadow_flash.hlsli), which takes memory the game does not provide: one
// 32-bit record per pixel, kept here in a buffer and bound to that shader by address at u0, space50.
// The row is read once, when the add-on loads: binding the buffer adds a parameter to the pipeline layouts, and the
// plain shader variant must be used wherever that parameter is absent. Off leaves layouts and shaders as they were.
namespace character_shadow_flash {

constexpr uint32_t kShaderHash = 0xD517F0F0u;
// Records in the buffer (44 MB): enough for a 5120 x 2160 picture. The shader uses the same number.
constexpr uint32_t kRecords = 5120u * 2160u;

float launch_value = 0.f;
bool enabled = false;

struct DeviceBuffer {
  reshade::api::resource buffer = {0u};
  reshade::api::resource_view view = {0u};
};
std::mutex mutex;
std::unordered_map<reshade::api::device*, DeviceBuffer> buffers;

// Called when the guarded shader is about to run. The buffer is made on first use and starts as zeros, which the
// shader reads as "no memory".
reshade::api::resource_view GetView(reshade::api::command_list* cmd_list) {
  auto* device = cmd_list->get_device();
  const std::scoped_lock lock(mutex);
  auto [it, inserted] = buffers.try_emplace(device);
  if (inserted) {
    const uint64_t elements = kRecords;
    const reshade::api::resource_desc desc(
        elements * sizeof(uint32_t), reshade::api::memory_heap::gpu_only, reshade::api::resource_usage::unordered_access);
    bool ok = device->create_resource(desc, nullptr, reshade::api::resource_usage::unordered_access, &it->second.buffer);
    if (ok) {
      ok = device->create_resource_view(
          it->second.buffer, reshade::api::resource_usage::unordered_access,
          reshade::api::resource_view_desc(reshade::api::format::r32_uint, 0u, elements), &it->second.view);
    }
    reshade::log::message(
        ok ? reshade::log::level::info : reshade::log::level::error,
        ok ? "character_shadow_flash: record buffer created" : "character_shadow_flash: record buffer could not be created");
  }
  return it->second.view;
}

void OnDestroyDevice(reshade::api::device* device) {
  const std::scoped_lock lock(mutex);
  const auto it = buffers.find(device);
  if (it == buffers.end()) return;
  if (it->second.view.handle != 0u) device->destroy_resource_view(it->second.view);
  if (it->second.buffer.handle != 0u) device->destroy_resource(it->second.buffer);
  buffers.erase(it);
}

// At load, before the shaders are registered.
void Configure(renodx::mods::shader::CustomShaders& shaders) {
  int value = 0;
  enabled = reshade::get_config_value(nullptr, "renodx", "CharacterShadowFlashFix", value) && value != 0;
  reshade::log::message(
      reshade::log::level::info,
      enabled ? "character_shadow_flash: on for this launch" : "character_shadow_flash: off for this launch");
  if (!enabled) return;
  const auto it = shaders.find(kShaderHash);
  if (it == shaders.end()) return;
  const std::span<const uint8_t> variants[] = {__SHADER_VARIANTS_0xD517F0F0};
  it->second.code = variants[SHADOW_FLASH_GUARD_VARIANT_GUARDED];
  it->second.views.push_back({
      .type = reshade::api::descriptor_type::buffer_unordered_access_view,
      .slot = 0u,
      .space = 50u,
      .get_view = &GetView,
  });
}

}  // namespace character_shadow_flash

renodx::mods::shader::CustomShaders custom_shaders = [] {
  auto shaders = renodx::mods::shader::CustomShaders{__ALL_CUSTOM_SHADERS};

  // Read the visible sky's sun elevation for confirmed day-to-night transitions.
  // The matching SceneConstantBuffer layout is documented in aurora_session.hpp.
  if (auto it = shaders.find(0x36371F38); it != shaders.end()) {
    auto previous_on_replace = std::move(it->second.on_replace);
    it->second.on_replace = [previous_on_replace = std::move(previous_on_replace)](reshade::api::command_list* cmd_list) {
      if ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__AURORA_BOREALIS) != 0u) {
        renodx::games::crimsondesert::sky_sun::Observe(cmd_list);
      }
      return previous_on_replace == nullptr || previous_on_replace(cmd_list);
    };
  }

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
  constexpr uint32_t kDlssRayReconstructionDetectorHash = 0xEA5B6880u;  // PrepareDlssRRCS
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
  constexpr uint32_t kSceneShadowTiledNightHash = 0xA9A30FD1u;  // SceneShadowTiledNightCS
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
           0x4FD1243Bu,
           0x99F9BC94u,
           0x60022FF4u,
           0x4955F25Eu,
           0xBBC8E114u,
           0x995CED3Du,
           0x86AB4347u,
           0x43CE522Eu,
           0x43CF818Cu,
           0x88E6D00Bu,
           0x66929B70u,
           0xF86FBF5Bu,
           0x040A7085u,
           0x140BC2CFu,
           0x74A3B07Eu,
           0x437119F3u,
           0x41884040u,
           0x0059908Du,
           0x840E72F7u,
           0xED7F5BF1u,
           0xB6438353u,
           0x155B3FB9u,
           0x20F49B0Cu,
           0x50AC1989u,
           0xA6E88065u,
           0x0E4F8D0Eu,
           0xEE811687u,
           0x4A8BE873u,
           0x7943BF7Du,
           0xA4451E3Fu,
           0x6C545628u,
           0xD3D19F3Cu,
           0x7DB66758u,
           0xCFC508D0u,
           0x1539BEF1u,
           0xFE61D9F0u,
           0x7142D818u,
           0x34B58B15u,
           0xE31C72FAu,
           0xCBB17C85u,
           0x0A10E2E0u,
           0xFC54CFDCu,
           0x7C532760u,
           0x4449404Fu,
           0xEFB3E8CEu,
           0x25B5660Eu,
           0x0DA3C57Du,
           0xE92F8A57u,
           0x2BC89048u,
           0x2C2DB9CDu,
           0x24BCCBC2u,
           0x9E614D8Cu,
           0x8E794A6Au,
           0x27766928u,
           0xF2A7861Bu,
           0xEEF3A71Bu,
           0x651B044Fu,
           0x45B66876u,
           0x502F8F37u,
           0x0E5CA890u,
           0x5CAB1F39u,
           0x7ABA92DBu,
           0x61F45573u,
           0xCC2FDA2Fu,
           0xDAF9D74Cu,
           0x50F72482u,
           0x91E79BDDu,
           0xB21895EFu,
           0xA699E9BEu,
           0xD32D62FAu,
           0x2F793F72u,
           0x48AE18BDu,
           0x356F52F3u,
           0xD270C02Cu,
           0x8E9C1A8Fu,
           0x0140938Au,
           0x7FA4FF15u,
           0x25C1BDE0u,
           0x8B71E89Eu,
           0x7D16EDCFu,
           0x0C06D6DFu,
           0xA51E4C71u,
           0xF1256DD3u,
           0x8CE4DFA5u,
           0xAD768FBEu,
           0xE7EC12CEu,
           0x1174DEC7u,
           0xE8716575u,
           0xDCE53C85u,
           0x50E434D7u,
           0x32FC21DAu,
           0xCAB6EE0Eu,
           0x6FFE0CFFu,
           0x26E0141Bu,
           0x8D783759u,
           0x9243FE40u,
           0x9AECEC3Au,
           0x5D8EA5D2u,
           0x11FC1CCEu,
           0x907CEAE9u,
           0x5F32DAE4u,
           0xFA0625BAu,
           0x8EA1FDE6u,
           0x89F12AD8u,
           0x85D45A77u,
           0x530EA650u,
           0xA49939A5u,
           0xE8FD9856u,
           0xCBBAF08Du,
           0x09748C96u,
           0x6158C406u,
           0x95685CAEu,
           0xB3BEF563u,
           0xBDA2751Bu,
           0x7F5BF2E8u,
           0x0032D237u,
           0x9713E383u,
           0x0458EA58u,
           0xC05966E9u,
           0x1E2B33A9u,
           0x27843A5Cu,
           0x42DAC63Bu,
           0xBBA86C29u,
           0x5F418F74u,
           0x6431263Eu,
           0x0E51455Fu,
           0xA2138D48u,
           0xED32E6ECu,
           0x4D8748F7u,
           0xF2588F12u,
           0x1BC8A06Eu,
           0x3634B1BEu,
           0xB938A09Fu,
           0xD14909D2u,
           0x3A99BE32u,
           0xE0EE164Au,
           0x13DFE098u,
           0x713BFEB2u,
           0xE7CB4983u,
           0x91DEC1BFu,
           0x2D661859u,
           0x310D5E6Eu,
           0x78B54D67u,
           0xA7693364u,
           0xE947DFE8u,
           0xEAFB0497u,
           0xF54FA50Fu,
           0xFF4207FDu,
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
  constexpr uint32_t kAdaptExposureDetectorHash = 0xC100F61Fu;           // AdaptExposureCS
  constexpr uint32_t kExposureHistogramDetectorHash = 0x3D16D4D4u;       // Histogram-AWB CS
  constexpr uint32_t kExposureHistogramGlareDetectorHash = 0x85889149u;  // Histogram-AWB CS, specular glare
  constexpr uint32_t kBloomDownsampleDetectorHash = 0x47E69540u;         // BloomDownsampleCS
  for (uint32_t hash : {kAdaptExposureDetectorHash, kExposureHistogramDetectorHash,
                        kExposureHistogramGlareDetectorHash, kBloomDownsampleDetectorHash}) {
    if (auto it = shaders.find(hash); it != shaders.end()) {
      MarkShaderDraw(it->second, &scene_output_draw);
    }
  }
  // UI/HUD draw gates from SDR/HDR DevKit snapshots.
  // These VSMain families cover the observed UI pixel shader variants
  for (uint32_t hash : {
           0x4A4004F5u,
           0x47D2AF49u,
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
  // passes (pixel shaders 0x6B2B79D1 and 0x77393C62), which the fix leaves alone.
  static constexpr uint32_t FINE_PARTICLE_VERTEX_SHADER = 0xA4DFD5F8u;
  static constexpr std::array<uint32_t, 2> FINE_PARTICLE_PIXEL_SHADERS = {0xBEB374B7u, 0x6B8C5E3Au};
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
      0x29C0614Bu,
      0x379643CCu,
      0xE48692C6u,
      0xDFAC5A1Eu,
      0xF1256DD3u,
      0x6158C406u,
      0x140BC2CFu,
      0xB938A09Fu,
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
         || section.starts_with("Local Lighting");
}

bool IsGraphicsVanillaPresetSection(const std::string& section) {
  return section.starts_with("Auto Exposure")
         || section.starts_with("Post Processing")
         || section.starts_with("Sky / Celestial")
         || section.starts_with("Atmosphere / Weather")
         || section.starts_with("World / Materials")
         || section.starts_with("Shadows");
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
          } },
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
          } },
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
            if (setting->is_global) continue;
            if (!IsGraphicsRecommendedPresetSection(setting->section)) continue;
            if (!setting->section.starts_with("Local Lighting")
                && setting->is_visible != nullptr
                && !setting->is_visible()) continue;
            renodx::utils::settings::UpdateSetting(setting->key, setting->default_value);
          } },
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
            if (setting->is_global) continue;
            if (!IsGraphicsVanillaPresetSection(setting->section)) continue;
            if (setting->is_visible != nullptr && !setting->is_visible()) continue;
            if (VANILLA_VALUES.contains(setting->key)) {
              renodx::utils::settings::UpdateSetting(setting->key, VANILLA_VALUES.at(setting->key));
              continue;
            }
            renodx::utils::settings::UpdateSetting(setting->key, setting->default_value);
          } },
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
        .min = 0.5f,
        .max = 20.f,
        .format = "%.1f s",
        .is_enabled = []() { return IMPROVED_AUTO_EXPOSURE == 2.f; },
        .is_visible = []() { return current_settings_mode == auto_exposure_group; },
        .is_logarithmic = true,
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
        .min = 1.f,
        .max = 90.f,
        .format = "%.1f s",
        .is_enabled = []() { return IMPROVED_AUTO_EXPOSURE == 2.f; },
        .is_visible = []() { return current_settings_mode == auto_exposure_group; },
        .is_logarithmic = true,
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
        // finals 0x1F3C5534 / 0xCE7E61B9 (SDR) and 0x8EF1F316 / 0xE80E776F (HDR).
        // With frame generation running the game draws its final through 0xB690521D /
        // 0xCED7213B (SDR) or 0x3D3715EC / 0x442C4FA8 (HDR) instead, which have no
        // sharpener and no depth input, and SDR DLAA skips the standalone final, so
        // Vanilla has nothing to scale in those modes (2.05 debug logs).
        .tooltip = "Selects Vanilla or RCAS sharpening. (DLAA and frame generation support RCAS only)",
        .labels = {"Vanilla", "RCAS"},
        .tint = effects,
        .is_visible = []() { return current_settings_mode == effects_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "FxSharpening",
        .binding = &shader_injection.custom_sharpening,
        .default_value = 0.f,
        .label = "Sharpening",
        .section = "Post Processing",
        .tooltip = "Adjusts sharpening strength. 100 = Vanilla. (DLAA and frame generation require RCAS type)",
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
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS__NIGHT_SKY_ATTENUATION},
        .can_reset = true,
        .label = "Darker Nights/Dawn/Dusk",
        .section = "Atmosphere / Weather",
        .tooltip = "Reduces sky brightness at night and during dawn/dusk.\n"
                   "Fixes the overly bright sky at 3-5am and after sunset.",
        .labels = {"Off", "On"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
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
        .default_value = 0.f,
        .packed_values = {0u, CUSTOM_FLAGS2__ATMOSPHERIC_FOLIAGE_FLICKER_FIX},
        .can_reset = true,
        .label = "Atmospheric Foliage Flicker Fix",
        .section = "World / Materials",
        .tooltip = "Reduces atmospheric flicker on distant foliage and sky visible between leaves.",
        .labels = {"Off", "On"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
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
                   "- Water/ice refraction surface shadowing\n"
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
    },
    new renodx::utils::settings::Setting{
        .key = "RRMenuNoiseFix",
        .binding = &rr_menu_noise_fix,
        .value_type = renodx::utils::settings::SettingValueType::BOOLEAN,
        .default_value = 0.f,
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
    },
    new renodx::utils::settings::Setting{
        .key = "ShadowBandFix",
        .binding = &shader_injection.custom_flags_2,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS2__SHADOW_BAND_FIX},
        .can_reset = true,
        .label = "Distant Shadow Band Fix",
        .section = "Shadows",
        .tooltip = "Removes stair-step banding in contact shadows on distant terrain.\n"
                   "Off = vanilla banding.\n"
                   "On = bands smoothed out; shadow depth and foliage self-shadow preserved.",
        .labels = {"Off", "On"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "MicroShadowFlickerFix",
        .binding = &shader_injection.custom_flags_2,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 0.f,
        .packed_values = {0u, CUSTOM_FLAGS2__MICRO_SHADOW_FLICKER_FIX},
        .can_reset = true,
        .label = "Micro Shadow Flicker Fix",
        .section = "Shadows",
        .tooltip = "Stabilises the frame-to-frame flicker in fine contact shadows on stairs, foliage and\n"
                   "displaced ground. Shadow samples are trusted in proportion to how firmly they survive the\n"
                   "upscaler's sub-pixel jitter, and the depth written into displaced-surface holes is steadied\n"
                   "at its source.\n"
                   "Off = vanilla shadows.\n"
                   "On = same shadow strength, steadier between frames.",
        .labels = {"Off", "On"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "ShadowDistanceSeamFix",
        .binding = &shader_injection.custom_flags_2,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 1.f,
        .packed_values = {0u, CUSTOM_FLAGS2__SHADOW_DISTANCE_SEAM_FIX},
        .can_reset = true,
        .label = "Shadow Distance Seam Fix",
        .section = "Shadows",
        .tooltip = "Dissolves the visible seam where near and far contact shadows meet at a fixed distance\n"
                   "from the camera on lighting settings that split the shadow march in two. The far side is\n"
                   "raised to match the near side at the boundary and eased back over distance, so close-range\n"
                   "shadows are untouched and the transition band gains detail instead of losing it.\n"
                   "Off = vanilla hard hand-over.\n"
                   "On = continuous hand-over.",
        .labels = {"Off", "On"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "ContactShadowQuality",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = MICRO_SHADOW_QUALITY_BALANCED,
        .packed_values = {0u, CUSTOM_FLAGS__MICRO_SHADOW_QUALITY_BIT0, CUSTOM_FLAGS__MICRO_SHADOW_QUALITY_BIT1, CUSTOM_FLAGS__MICRO_SHADOW_QUALITY_BIT0 | CUSTOM_FLAGS__MICRO_SHADOW_QUALITY_BIT1},
        .can_reset = true,
        .label = "Contact Micro Shadows",
        .section = "Shadows",
        .tooltip = "Controls contact micro shadow detail.\n"
                   "Off = stock contact shadows.\n"
                   "Low = subtle contact detail with conservative reach and strength.\n"
                   "Balanced = recommended contact micro shadow tuning.\n"
                   "Full = strongest contact micro shadow tuning.\n"
                   "Tuned for Lighting: Max; other lighting quality settings may have reduced coverage or visual artifacts.",
        .labels = {"Off", "Low", "Balanced", "Full"},
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "ShadowEdgeNoiseFix",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::BOOLEAN,
        .default_value = 0.f,
        .packed_values = {0u, CUSTOM_FLAGS__SHADOW_EDGE_NOISE_FIX},
        .can_reset = true,
        .label = "Screen Edge Flicker",
        .section = "Shadows",
        .tooltip = "Reduces stretched or flickering contact shadows along the left and right edges of the screen, especially while turning the camera.",
        .tint = rendering,
        .is_visible = []() { return current_settings_mode == rendering_group; },
    },
    new renodx::utils::settings::Setting{
        .key = "CharacterShadowFlashFix",
        .binding = &character_shadow_flash::launch_value,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 0.f,
        .can_reset = true,
        .label = "Character Shadow Flash Fix",
        .section = "Shadows",
        .tooltip = "Stops people and animals from flashing dark for a moment when the game swaps their detail level.\n"
                   "Takes effect after the game is restarted.\n"
                   "Needs ray traced sun shadows with Ray Reconstruction.",
        .labels = {"Off", "On"},
        .tint = rendering,
        .is_global = true,
        .is_visible = []() { return current_settings_mode == rendering_group; },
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
        .key = "TonemapDebugMode",
        .binding = &shader_injection.custom_flags,
        .value_type = renodx::utils::settings::SettingValueType::INTEGER,
        .default_value = 0.f,
        .packed_values = {0u, CUSTOM_FLAGS__TONEMAP_DEBUG_BIT0, CUSTOM_FLAGS__TONEMAP_DEBUG_BIT1, CUSTOM_FLAGS__TONEMAP_DEBUG_BIT0 | CUSTOM_FLAGS__TONEMAP_DEBUG_BIT1},
        .can_reset = true,
        .label = "Tonemap Debug",
        .section = "Debug",
        .tooltip = "Diagnostic overlay for the Crimson Desert tonemap passes.\n"
                   "Off = normal rendering.\n"
                   "Graph = RenoDX graph through HDR/SDR tonemapping.\n"
                   "Stats = HDR canvas panel with perceptual AE anchors.\n"
                   "Both = graph and stats together.",
        .labels = {"Off", "Graph", "Stats", "Both"},
        .is_visible = []() { return debug; },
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
      {"ContactShadowQuality", 0.f},
      {"ShadowBandFix", 0.f},
      {"MicroShadowFlickerFix", 0.f},
      {"ShadowDistanceSeamFix", 0.f},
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
  debug_log::OnPresentTick();
  debug_log::PollDeviceRemoved(swapchain != nullptr ? swapchain->get_device() : nullptr);
}

void OnPresent(reshade::api::command_queue* /*queue*/,
               reshade::api::swapchain* swapchain,
               const reshade::api::rect* /*source_rect*/,
               const reshade::api::rect* /*dest_rect*/,
               uint32_t /*dirty_rect_count*/,
               const reshade::api::rect* /*dirty_rects*/) {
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
  const auto scene_sun = renodx::games::crimsondesert::sky_sun::Consume(aurora_requested_enabled);
  if (aurora_session.Update(aurora_requested_enabled, scene_sun)) {
    RerollAuroraSessionSeed();
  }

  // The weather proxy crossfades its changes instead of replacing the aurora
  // session when a shadow dispatch disappears and returns.
  night_check_counter++;
  if (night_check_counter >= 30) {
    if (!night_shader_state_initialized) {
      // Establish the first sampled state without treating an already-night
      // save as a new dusk transition.
      night_shader_state_initialized = true;
    } else if (night_shader_active && !night_shader_was_active) {
      // Re-roll dawn/dusk weather seed at dusk (rising edge of night).
      // Start a blend from old preset to new preset so there's no hard pop.
      // Pass the raw counter as the seed (not hashed) so the shader can
      // derive the previous preset via sessionIndex - 1.
      dawn_dusk_day_counter++;
      shader_injection.dawn_dusk_weather_seed = static_cast<float>(dawn_dusk_day_counter) / 65535.f;
      dawn_dusk_blend_start = std::chrono::steady_clock::now();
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
  // Stored even while Debug Logging is off, so a later Start can write it.
  debug_log::LogDevice(device);
}

void OnDestroyDevice(reshade::api::device* device) {
  debug_log::OnDestroyDevice(device);
  character_shadow_flash::OnDestroyDevice(device);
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

// Runs before ReShade unloads the add-on (the game let go of its last device), outside the loader
// lock: the Debug Logging position thread is stopped and waited for here, since DllMain must not wait.
extern "C" __declspec(dllexport) void AddonUninit(HMODULE /*addon_module*/, HMODULE /*reshade_module*/) {
  position_trail::Shutdown();
}

BOOL APIENTRY DllMain(HMODULE h_module, DWORD fdw_reason, LPVOID lpv_reserved) {
  switch (fdw_reason) {
    case DLL_PROCESS_ATTACH:
      if (!reshade::register_addon(h_module)) return FALSE;
      DisableWineWorldLoadingReplacements();
      // while (IsDebuggerPresent() == 0) Sleep(100);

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

      character_shadow_flash::Configure(custom_shaders);

      break;
    case DLL_PROCESS_DETACH:
      // The clean-exit line the next session's previous session check looks for.
      debug_log::Shutdown();
      rr_menu_reset::Remove();
      reshade::unregister_event<reshade::addon_event::init_device>(OnInitDevice);
      reshade::unregister_event<reshade::addon_event::destroy_device>(OnDestroyDevice);
      reshade::unregister_event<reshade::addon_event::init_swapchain>(OnInitSwapchain);
      reshade::unregister_event<reshade::addon_event::present>(OnPresent);
      reshade::unregister_event<reshade::addon_event::bind_pipeline>(shader_activity::OnBindPipeline);
      reshade::unregister_event<reshade::addon_event::destroy_command_list>(OnVRSDestroyCommandList);
      reshade::unregister_event<reshade::addon_event::draw>(OnVRSDraw);
      reshade::unregister_event<reshade::addon_event::draw_indexed>(OnVRSDrawIndexed);
      reshade::unregister_event<reshade::addon_event::draw_or_dispatch_indirect>(OnVRSDrawOrDispatchIndirect);
      break;
  }

  renodx::utils::settings::Use(fdw_reason, &settings, &OnPresetOff);
  renodx::mods::shader::Use(fdw_reason, custom_shaders, &shader_injection);
  // The sun observer listens to every descriptor write, descriptor copy and root descriptor bind the
  // game makes, and only the aurora reads it. It is attached only when the aurora is on in the loaded
  // settings or saved on in any profile, so switching profiles keeps the sunset re-roll; ReShade's
  // event lists cannot change once the game renders. Turned on for the first time later in a
  // session, the aurora still runs, without the sunset re-roll until the next start.
  const auto aurora_wanted = []() {
    if ((CUSTOM_FLAGS_AS_UINT & CUSTOM_FLAGS__AURORA_BOREALIS) != 0u) return true;
    const int profiles = static_cast<int>(renodx::utils::settings::preset_strings.size());
    for (int index = 1; index < profiles; ++index) {
      int saved = 0;
      if (reshade::get_config_value(nullptr, renodx::utils::settings::GetPresetName(index).c_str(), "AuroraBorealis", saved)
          && saved != 0) {
        return true;
      }
    }
    return false;
  };
  if (fdw_reason != DLL_PROCESS_ATTACH || aurora_wanted()) {
    renodx::games::crimsondesert::sky_sun::Use(fdw_reason);
  }
  renodx::utils::random::Use(fdw_reason);

  if (fdw_reason == DLL_PROCESS_DETACH) {
    reshade::unregister_addon(h_module);
  }

  return TRUE;
}
