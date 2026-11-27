#ifndef SRC_GAMES_CRIMSONDESERT_ENGINE_SHADOWS_HPP_
#define SRC_GAMES_CRIMSONDESERT_ENGINE_SHADOWS_HPP_

// The engine side of the shadow rows: what the game decides on the CPU. The shader side (what is drawn from it)
// stays in shadows/ and in the rows of addon.cpp.
//
// 1. Character shadow distance and count. With ray traced sun shadows, a person or animal casts a ray traced shadow
//    only while its body is in the game's ray tracing scene. Once a frame the game picks those bodies by class:
//      class 1 (most people and animals)  within 20 m of the camera, plus a 3 m margin on the way out;
//      class 2 (the default class)        within 100 m, but no further than a cap of 50 m;
//      class 3 (one body in every frame measured: the player)  within 200 m;
//    sorts them (higher class first, then nearest) and takes at most 30.
//    In the observed character set, class 1 is what people carry and wear as separate pieces (20 m), class 2 is
//    people and animals (they are traced to about 47 m, the cap), class 3 the player.
//    Character Shadow Distance sets all of these to one distance, also below the game's own (0 m traces nobody,
//    for telling the shadow layers apart); the player's class is only touched under 20 m. Character Shadow Count
//    raises the 30. Past the game's sun shadow maps the rays only reach these bodies with far tracing on, which the
//    distance row asks for itself (addon.cpp, shadow_rows).
//    With the diagnostic probe disabled, a frozen crowd measured 72.5 presents per second
//    at 240 traced bodies and 72.8 at 30. Animation cost is outside this measurement.
//      - at the game's own values a crowded street has 44 to 92 bodies in range that the limit of 30 keeps out.
//      - the game's own frame-interval throttle for far bodies (its option 0x57273BD9, off as shipped) made no
//        difference to the frame rate and is not used.
//
// 2. Character shadow flash fix. Every ray traced body has a byte that says whether its mesh is skinned, and the game
//    switches it off while the body's old mesh is still in the scene:
//      rule 1: the mesh for a new detail level is being made and the new level is 2 or coarser.
//    The old mesh then keeps last frame's pose and the body's shadow goes dark until the new mesh is done. One byte
//    keeps the skinning on (jl -> jmp). The game's option behind rule 1 is not used for this: other code reads it as
//    the boundary between streamed and base detail levels.
//    The new mesh is started from the body's own update: rule 1 is checked once when it starts, and the byte is set
//    again when the new mesh is done. Mesh starts have no limit per frame.
//
// 3. What the micro shadow rows need from the game's renderer settings (engine/settings.hpp).
//    - The contact micro shadows are drawn in the game's sun shadow pass, in the variant the game runs with its own
//      contact shadow and its high quality switch on. Measured in the stair scene: with either one
//      off the picture is the game's own again (darkening 0.1 codes against 1.6). MicroShadowsDrawn() tells the
//      menu, which says so under the rows; nothing is forced.
//    - Displaced Surface Flicker Fix: the game steadies its displaced stone and ground by reprojecting them from
//      the previous frame, a setting of its own. Same scene, share of pixels that change by more than 3 codes from
//      frame to frame: the game's picture 9.3% with it, 11.5% without; Released micro shadows 11.8% with it, 17.0%
//      without. The row switches it on where the game's settings have it off.
//
// 4. Shadow Map Reach: the reach of the game's two per-frame sun shadow maps. Every frame the game puts their far
//    end at 30 + 50 * (1 - field of view / 60 degrees) metres from the camera. The 30 is a number in its read-only
//    data with one reader (one code reference in 2.05.01); the 50 is shared with other code
//    and stays. Past that end the sun's shadows come from maps the game refreshes in slices, which hold no moving
//    body. Both per-frame maps keep their size, so a longer reach makes every shadow in them coarser.
//    For a flock on a slope 15 to 45 m from the camera, at 60 and at 120 every animal
//    and rider has a shadow map shadow where at 30 almost none had; 68 to 69 presents a second against 70 to 71.
//    Not looked at: whether the game's own sun shadow rays follow the longer reach. The hidden row DevSunMapReach
//    (dev tools) overrides the row with a value in metres.
//    The split between the two maps grows with the reach too (about 10 m at 30, 16 m at 60, 55 m at 250, fov 45
//    degrees), so a long reach also spreads the sharper near map over more ground: at 250 m its 55 m leaves speckled
//    acne on the ground of a crowd and a coarse shadow by the camera. Above Vanilla the row therefore keeps the near
//    map within kSharpMapReach (map builder wrapped, see map_build below); the far map holds the rest. Measured at
//    Max (reach 250, 2.05.01): with the near map at 30 m the acne is gone, near shadows are sharper and the frame is
//    0.3 to 0.4% faster. At reaches where the game's own split is already shorter nothing changes.
//
// 5. Character shadow box fix. With ray traced sun shadows the game packs every animated body's vertices into a
//    cube around the body (about 4 m for a person) and keeps one such cube per animated object in a table built in
//    blocks of 5461. As shipped the game loads about 1700 animated objects and never leaves the first block. With
//    far more people loaded (measured on 2.05.01 with a population of five times the game's: 8386
//    objects) every ray traced body whose object number is 5461 or more is traced as its whole cube: a black box
//    around it. Seen on two of two such bodies, on none of 196 below that number; with one block of 16384 and 13
//    such bodies in view, no box. Why the game's second block fails is not known, so this is a larger first block,
//    not a repair: it holds up to 16384 animated objects. The block size is one number the game reads once, while
//    it creates its character tables at start-up, so the row acts from the next start (ApplyAtLaunch).
//
// Sharing the game's values with other tools: the options of part 1 are plain numbers anyone can write. A row at
// vanilla writes nothing. A row that asks for a value writes it once and yields when another value appears
// (engine/options.hpp); OthersSetCharacterValues() tells the menu. Going back to vanilla puts the game's own number
// back, so whatever takes over starts from it.
//
// Everything here goes through engine/memory.hpp, engine/options.hpp and engine/settings.hpp: found by pattern, hash
// or name, checked against the game's own bytes and defaults, put back when the row goes off and when the add-on
// unloads.

#include <algorithm>
#include <atomic>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <iterator>

#include "./memory.hpp"
#include "./options.hpp"
#include "./settings.hpp"

namespace renodx::games::crimsondesert::engine::shadows {

// The three rows below are plain numbers in the game's own units. A row at the game's number writes nothing.
// How far the game itself traces people and animals: its 100 m range, held by the 50 m cap. The row at 50 is the
// game's own mix of ranges; every other number is one distance for every class.
inline constexpr float kGamePeopleDistance = 50.f;
inline constexpr float kMaxPeopleDistance = 400.f;
// The base reach of the game's per-frame sun shadow maps in metres, and how far the row may move it.
inline constexpr float kGameMapReach = 30.f;
inline constexpr float kMinMapReach = 10.f;
inline constexpr float kMaxMapReach = 500.f;
// How far the sharper near per-frame map reaches at most while Shadow Map Reach is above Vanilla.
inline constexpr float kSharpMapReach = 30.f;
// The game's own limit of bodies it ray traces in a frame, and how far the row may raise it.
inline constexpr int kGameBodies = 30;
inline constexpr int kMaxBodies = 500;

// Bound to the rows.
inline float character_distance = kGamePeopleDistance;  // metres
inline float character_count = 30.f;                    // bodies
inline float map_reach = kGameMapReach;                 // metres
inline float flash_fix = 1.f;
// The box fix row. Only its value as saved before the launch acts (ApplyAtLaunch); this one feeds the menu note.
inline float box_fix = 1.f;
// Set by the add-on before Tick: the Displaced Surface Flicker Fix row (its shader half is a flag of its own).
inline bool flicker_fix = false;
// DEV TOOLS (hidden rows; -1 follows the rows above): the game's class 1 range written as it is, also below the
// game's own 20 m, to prove what the option does; the body limit; the skinning budget as a power of two times the
// game's.
inline float dev_class1_range = -1.f;
inline float dev_bodies = -1.f;
inline float dev_budget_steps = -1.f;
// DEV TOOLS (hidden row): the base reach of the per-frame sun shadow maps in metres, -1 = the game's 30.
inline float dev_sun_map_reach = -1.f;

namespace internal {

inline bool searched = false;

// Where the game starts the mesh for a body's new detail level, after it has started the work: movzx eax,[body+1ECh]
// (the new level) / cmp eax,[option] / jl (rule 1) / mov rax,[body+220h] (the ray tracing record) / mov byte
// [rax+39h],0 (the skinned byte).
inline constexpr char kNewMeshPattern[] = "41 0F B6 86 ?? ?? ?? ?? 3B 05 ?? ?? ?? ?? ?? 0B 49 8B 86 ?? ?? ?? ?? C6 40 39 00";
// Inside the game's per-frame walk over its ray traced bodies: cmp ecx,8000h / ja: the skinning work one bucket of
// bodies may add up to in a frame. The byte after cmp byte [rbp+..] is a frame slot that moves between game builds.
inline constexpr char kBudgetPattern[] = "81 F9 ?? ?? ?? ?? 0F 87 ?? ?? ?? ?? 80 7D ?? 00";

inline CodePatch skin_while_rebuilding("flash fix, rule 1", kNewMeshPattern, 0x0E, {0x7C});
inline CodePatch skinning_budget("character skinning budget", kBudgetPattern, 2, {0x00, 0x80, 0x00, 0x00});

inline Option<float> range_class1("character range, class 1", 0xCC179737u, 20.0f);
inline Option<float> range_class2("character range, class 2", 0x2A062594u, 100.0f);
inline Option<float> range_class3("character range, class 3", 0xEF539A21u, 200.0f);
inline Option<float> range_cap("character range cap", 0x4D627C32u, 50.0f);
inline Option<float> range_cap_flagged("character range cap, flagged", 0x6F9ECFC7u, 150.0f);
inline Option<int32_t> bodies_per_frame("characters per frame", 0x251F0577u, 30);

inline settings::Field<uint8_t> game_contact_shadow("_enableContactShadow", 0x77);
inline settings::Field<uint8_t> game_shadow_high_quality("_renderShadowHighQuality", 0x7A);
inline settings::Field<uint8_t> displacement("_screenSpaceDisplacementMapping", 0x40);
inline settings::Field<uint8_t> displacement_reprojection("_enableSSDMTemporalReprojection", 0x43);
// The game's ray tracing switch and its ray traced sun and moon shadows, as the renderer runs them now.
inline settings::Field<uint8_t> game_ray_tracing("_enableRaytracing", 0x267);
inline settings::Field<uint8_t> game_traced_sun("_renderRaytracedDirectionalLights", 0x26B);

// mov rax,[near, far] / mov [rbp+170h],rax / mov rax,[rsi+800h] / vmovss xmm0,[rax+214h] / vdivss xmm1,xmm0,[60 deg]
inline constexpr char kSunMapReachPattern[] = "48 8B 05 ?? ?? ?? ?? 48 89 85 70 01 00 00 48 8B 86 00 08 00 00 C5 FA 10 80 14 02 00 00 C5 FA 5E 0D";
inline Constant<float> sun_map_reach("sun shadow map reach", kSunMapReachPattern, 3, 4, 30.0f);

// The builder of one per-frame sun shadow map: view in rcx, the map's record in r9, which starts with near and far
// at +0x1AC and +0x1B0. Right after the reach above, the game puts the split between the two maps at
// 0.6 * near * sqrt(far / near) + 0.4 * (near + (far - near) / 2) (view +0x580, the near map's far end, and +0x738,
// the far map's near end; +0x57C and +0x73C hold the near map's near end and the far map's far end) and builds the
// near map (record at view +0x3D0), then the far map (view +0x58C). Same offsets on 2.05.01 and 2.06.00.
// vmovss xmm3,[r9+1B0h] / vmovss xmm2,[r9+1ACh] / mov rsi,r9, after the prologue.
inline constexpr char kMapBuildPattern[] = "C4 C1 7A 10 99 B0 01 00 00 C4 C1 7A 10 91 AC 01 00 00 49 8B F1";
// mov rax,rsp / mov [rax+10h],rbx / mov [rax+18h],rsi / mov [rax+20h],rdi: the builder's first 15 bytes.
inline EntryWrap map_build("sun shadow map build", kMapBuildPattern, {0x48, 0x8B, 0xC4, 0x48, 0x89, 0x58, 0x10, 0x48, 0x89, 0x70, 0x18, 0x48, 0x89, 0x78, 0x20});
using MapBuild = void* (*)(void*, void*, void*, void*, void*, void*, void*, void*);
inline MapBuild real_map_build = nullptr;
// The longest split allowed in metres, or 0 for the game's own.
inline std::atomic<float> split_limit = 0.f;
inline bool map_build_tried = false;

// Shortens the split before the near map is built. Both maps are built from it in the same frame, so they stay
// seamless. Six arguments are taken; eight are passed on.
inline void* HookMapBuild(void* view, void* a2, void* a3, void* record, void* a5, void* a6, void* a7, void* a8) {
  const float limit = split_limit.load(std::memory_order_relaxed);
  auto* base = static_cast<uint8_t*>(view);
  if (limit > 0.f && base != nullptr && record == base + 0x3D0) {
    float near_end = 0.f;
    float split = 0.f;
    float far_start = 0.f;
    float far_end = 0.f;
    std::memcpy(&near_end, base + 0x57C, sizeof(float));
    std::memcpy(&split, base + 0x580, sizeof(float));
    std::memcpy(&far_start, base + 0x738, sizeof(float));
    std::memcpy(&far_end, base + 0x73C, sizeof(float));
    // Only on the layout described above: both ends of the split agree and lie between near and far.
    if (split == far_start && near_end > 0.f && split > near_end && far_end > split && far_end < 10000.f && split > limit) {
      const float moved = (std::max)(limit, near_end + 1.f);
      if (moved < split) {
        std::memcpy(base + 0x580, &moved, sizeof(float));
        std::memcpy(base + 0x738, &moved, sizeof(float));
      }
    }
  }
  return real_map_build(view, a2, a3, record, a5, a6, a7, a8);
}

// mov [rsp+28h],18h / mov [rsp+20h],18h / mov r9d,r14d / mov r8d,1555h: the block size (5461) of the table of
// 24-byte packing cubes, where the game creates it. One place in 2.05.01. Only the two low bytes of the number
// change (0x1555 to 0x4000).
inline constexpr char kPackingBoxPattern[] = "C7 44 24 28 18 00 00 00 C7 44 24 20 18 00 00 00 45 8B CE 41 B8 55 15 00 00";
inline CodePatch packing_box_block("character packing box block", kPackingBoxPattern, 21, {0x55, 0x15});
// 0 not read yet, 1 off for this launch, 2 on, 3 asked for but the place is not there or not the game's bytes.
inline int box_fix_launch = 0;

inline void Find() {
  searched = true;
  sun_map_reach.Bind();
  map_build.Bind();
  skin_while_rebuilding.Bind();
  skinning_budget.Bind();
  range_class1.Bind();
  range_class2.Bind();
  range_class3.Bind();
  range_cap.Bind();
  range_cap_flagged.Bind();
  bodies_per_frame.Bind();
}

inline void RestoreRange() {
  range_class1.Restore();
  range_class2.Restore();
  range_class3.Restore();
  range_cap.Restore();
  range_cap_flagged.Restore();
}

inline void RestoreCount() {
  bodies_per_frame.Restore();
  skinning_budget.Restore();
}

}  // namespace internal

// False when this game version does not have the places the row needs (the row is greyed out then).
inline bool FlashFixAvailable() {
  return !internal::searched || internal::skin_while_rebuilding.Bound();
}

inline bool CharacterDistanceAvailable() {
  return !internal::searched || (internal::range_class1.Bound() && internal::range_class2.Bound() && internal::range_class3.Bound() &&
                                 internal::range_cap.Bound() && internal::range_cap_flagged.Bound());
}

inline bool MapReachAvailable() { return !internal::searched || internal::sun_map_reach.Bound(); }

// The Character Shadow Distance row in metres, or -1 at Vanilla.
inline float CharacterDistance() {
  const float distance = std::round(character_distance);
  return distance == kGamePeopleDistance ? -1.f : std::clamp(distance, 0.f, kMaxPeopleDistance);
}

// How far from the camera people and animals are ray traced with the row as it stands.
inline float TracedPeopleDistance() {
  const float distance = CharacterDistance();
  return distance < 0.f ? kGamePeopleDistance : distance;
}

// The Shadow Map Reach row in metres.
inline float MapReach() { return std::clamp(std::round(map_reach), kMinMapReach, kMaxMapReach); }

// The Character Shadow Count row.
inline int Bodies() { return std::clamp(static_cast<int>(std::lround(character_count)), 1, kMaxBodies); }

namespace internal {
// The two answers below, read from the game's settings once per present (Tick). About eight menu rows ask for them
// every frame the overlay draws; each fresh read is several guarded memory reads.
inline std::atomic<bool> micro_shadows_drawn = true;
inline std::atomic<bool> traced_sun_shadows_on = true;

inline void ReadGameShadowState() {
  const bool known = settings::Source() != nullptr;  // not known yet: say nothing
  micro_shadows_drawn.store(!known || (game_contact_shadow.Game() != 0 && game_shadow_high_quality.Game() != 0),
                            std::memory_order_relaxed);
  traced_sun_shadows_on.store(!known || (game_ray_tracing.Game() != 0 && game_traced_sun.Game() != 0),
                              std::memory_order_relaxed);
}
}  // namespace internal

// False when the game's own settings run the sun shadow pass in a variant without the contact micro shadows.
inline bool MicroShadowsDrawn() { return internal::micro_shadows_drawn.load(std::memory_order_relaxed); }

// False when the game's settings have ray traced sun shadows off. The ray traced rows are greyed out then and
// their values are not applied.
inline bool TracedSunShadowsOn() { return internal::traced_sun_shadows_on.load(std::memory_order_relaxed); }

inline bool CharacterCountAvailable() {
  return !internal::searched || (internal::bodies_per_frame.Bound() && internal::skinning_budget.Bound());
}

// True while the distance or count row asks for a value that something else keeps overwriting.
inline bool OthersSetCharacterValues() {
  return internal::range_class1.Yielded() || internal::range_class2.Yielded() || internal::range_class3.Yielded() || internal::range_cap.Yielded() ||
         internal::range_cap_flagged.Yielded() || internal::bodies_per_frame.Yielded();
}

// Once, when the graphics device is made and before the game creates its character tables. `box_fix` is the
// Character Shadow Box Fix row as it was saved before this launch.
inline void ApplyAtLaunch(bool box_fix) {
  if (internal::box_fix_launch != 0) return;
  if (!box_fix) {
    internal::box_fix_launch = 1;
    return;
  }
  const bool written = internal::packing_box_block.Bind() && internal::packing_box_block.Write({0x00, 0x40});
  internal::box_fix_launch = written ? 2 : 3;
  Log(written ? "character shadow box fix: on for this launch (packing cubes in blocks of 16384)"
              : "character shadow box fix: asked for, but the place is not as the game ships it; nothing changed");
}

// What this launch runs with: 1 off, 2 on, 3 asked for but not available (0 before the device is made).
inline int BoxFixAtLaunch() { return internal::box_fix_launch; }

// Once per present. `game_values` is true under the Off profile: everything is as the game ships it.
inline void Tick(bool game_values) {
  if (!internal::searched) internal::Find();
  internal::ReadGameShadowState();

  const bool fix = flash_fix != 0.f && !game_values;
  internal::skin_while_rebuilding.Write({static_cast<uint8_t>(fix ? 0xEB : 0x7C)});

  // Displaced Surface Flicker Fix, engine half.
  if (flicker_fix && !game_values && internal::displacement.Game() != 0) {
    internal::displacement_reprojection.Set(1);
  } else {
    internal::displacement_reprojection.Restore();
  }

  // The reach, distance and count rows act only while the game's ray traced sun shadows run.
  const bool traced_rows = !game_values && TracedSunShadowsOn();

  // Shadow Map Reach.
  {
    float reach = (traced_rows && MapReach() != kGameMapReach) ? MapReach() : -1.f;
#if RENODX_CRIMSONDESERT_DEV_TOOLS
    if (dev_sun_map_reach >= 1.f) reach = std::clamp(dev_sun_map_reach, 10.f, 500.f);
#endif
    if (reach >= 1.f && !game_values) {
      internal::sun_map_reach.Set(reach);
    } else {
      internal::sun_map_reach.Restore();
    }
    // The near map keeps its sharpness: above Vanilla it reaches at most kSharpMapReach. The builder is wrapped
    // only while that applies.
    const float limit = (reach > kGameMapReach && internal::map_build.Bound()) ? kSharpMapReach : 0.f;
    internal::split_limit.store(limit, std::memory_order_relaxed);
    if (limit > 0.f) {
      if (!internal::map_build_tried) {
        internal::map_build_tried = true;
        internal::real_map_build = reinterpret_cast<internal::MapBuild>(internal::map_build.Install(&internal::HookMapBuild));
      }
    } else if (internal::map_build.Installed()) {
      internal::map_build.Remove();
      internal::map_build_tried = false;
    }
  }

  // Distance: one distance for every class and both caps. The player's class is only brought down for the steps
  // under the game's shortest range, which are there to look at the picture without traced bodies.
  if (CharacterDistanceAvailable()) {
    const float distance = traced_rows ? CharacterDistance() : -1.f;
    if (dev_class1_range >= 0.f && !game_values) {
      internal::range_class1.Set(dev_class1_range);
    } else if (distance < 0.f) {
      internal::RestoreRange();
    } else {
      internal::range_class1.Set(distance);
      internal::range_class2.Set(distance);
      internal::range_cap.Set(distance);
      internal::range_cap_flagged.Set(distance);
      if (distance < 20.f) {
        internal::range_class3.Set(distance);
      } else {
        internal::range_class3.Restore();
      }
    }
  }

  // Count: the body limit. The skinning budget stays the game's: 0x8000 is not a tuning number but the size of the
  // two buffers the game writes one record per body part into (_skinnedMeshGlobalRaytracingRenderParameterIndexBuffer
  // and its Low twin, 32768 records of 44 bytes each). A body that does not fit, and every body after it in the walk,
  // is left out of the ray traced scene for that frame. A bigger budget without bigger buffers would send records
  // past their end, so only the hidden row raises it, for trials.
  if (CharacterCountAvailable()) {
    int bodies = traced_rows ? Bodies() : kGameBodies;
    int doublings = 0;
    if (!game_values && dev_bodies >= 0.f) bodies = static_cast<int>(dev_bodies);
    if (!game_values && dev_budget_steps >= 0.f) doublings = std::clamp(static_cast<int>(dev_budget_steps), 0, 6);
    if (bodies == kGameBodies && doublings == 0) {
      internal::RestoreCount();
    } else {
      internal::bodies_per_frame.Set(bodies);
      const uint32_t budget = 0x8000u << doublings;
      internal::skinning_budget.Write({static_cast<uint8_t>(budget), static_cast<uint8_t>(budget >> 8), static_cast<uint8_t>(budget >> 16),
                                       static_cast<uint8_t>(budget >> 24)});
    }
  }
}

}  // namespace renodx::games::crimsondesert::engine::shadows

#endif  // SRC_GAMES_CRIMSONDESERT_ENGINE_SHADOWS_HPP_
