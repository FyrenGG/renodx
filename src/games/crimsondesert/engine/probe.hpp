#ifndef SRC_GAMES_CRIMSONDESERT_ENGINE_PROBE_HPP_
#define SRC_GAMES_CRIMSONDESERT_ENGINE_PROBE_HPP_

// DEV BUILD ONLY. Numbers from the game's own per-frame walk over the bodies it ray traces, to see what the
// character range options do without judging pictures.
//
// The walk (the function the skinning budget bytes sit in) is wrapped while the hidden row DevGatherProbe is on
// (EntryWrap in memory.hpp). After each call the wrapper reads, from the object the game passes as `this`:
//   +0xF0 / +0xF8  the array of candidate bodies and its count (filled by the game's candidate selection),
//   +0xC8, +0xD8, +0xE8  the counts of the three lists the walk fills (taking part, parked, torn down),
// and from each candidate the class byte (+0x1ED), the squared distance to the camera (+0x88) and its ray tracing
// record (+0x220), whose level byte (+0x18) is 0 to 3 once a mesh is built and 4 before, and whose byte +0x39 says
// whether the body is skinned. A body with a built mesh and that byte at 0 keeps last frame's pose in the ray tracing
// scene: the state the flash fix removes. The record's dword +0x1C is the size the game's skinning budget counts for
// the body. (Offsets of game 2.06.00. In 2.05.01: class +0x1EA, held +0x1EB, record +0x208, level +0x50, skinned
// +0x70, size +0x54.)
// Once a second one line goes to ReShade.log. Nothing is written to the game.
//
// A second wrap reads the game's signed distance field shapes: pieces of ground and objects the game draws by ray
// marching (renderer settings _enableRayMarchingSDFs, mode _rayMarchingRenderMode). Its update function copies the
// scene's shape list (scene +0xFE0: entries of 0x168 bytes at +0x20, count at +0x28, in-use byte at entry +0x161,
// search tree at +0x30 with its node count at +8) into two GPU buffers of fixed size: 2048 shapes and 2048 tree
// nodes. What does not fit is left out without a word, and in modes 3 and 4 a small ray tracing scene of one box
// per shape is built from buffers made for about 256 shapes. The line says how full each of those is, to see
// whether box-shaped pieces of ground appear when more of the world is loaded than the game ships with.

#include <windows.h>

#include <algorithm>
#include <atomic>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <format>
#include <vector>

#include "./memory.hpp"
#include "./shadows.hpp"

namespace renodx::games::crimsondesert::engine::probe {

inline float row_value = 0.f;

namespace internal {

// Eight arguments are passed on: more than the walk is known to take, so nothing it reads is lost.
using Walk = void* (*)(void*, void*, void*, void*, void*, void*, void*, void*);
inline Walk real_walk = nullptr;
// mov [rsp+18h],r8 / mov [rsp+10h],rdx / push rbp / push rbx / push rsi / push rdi: the walk's first 14 bytes in game
// 2.06.00 (2.05.01 also stored rcx and had no pushes in its first 15).
inline EntryWrap walk("probe, body walk", shadows::internal::kBudgetPattern, {0x4C, 0x89, 0x44, 0x24, 0x18, 0x48, 0x89, 0x54, 0x24, 0x10, 0x55, 0x53, 0x56, 0x57});
inline bool tried = false;

inline std::atomic<uint32_t> calls = 0;
inline std::atomic<uint32_t> max_candidates = 0;
inline std::atomic<uint32_t> max_taking_part = 0;
inline std::atomic<uint32_t> max_parked = 0;
inline std::atomic<uint32_t> max_torn_down = 0;
inline std::atomic<uint32_t> class_counts[5] = {};
// Candidates, and those with a built mesh, nearer than 20, 50, 100 m and beyond.
inline std::atomic<uint32_t> near_counts[4] = {};
inline std::atomic<uint32_t> built_counts[4] = {};
// Bodies with a built mesh that the walk left unskinned: the most in one frame, and frames with any.
// Bodies and summed size per ray tracing detail level (0 finest to 3), from the last walk of the second.
inline std::atomic<uint32_t> level_bodies[4] = {};
inline std::atomic<uint32_t> level_size[4] = {};
inline std::atomic<uint32_t> max_stale = 0;
// Bodies whose byte +0x1EE is 0 after the walk: held back this frame by the game's frame-interval throttle.
inline std::atomic<uint32_t> max_held = 0;
inline std::atomic<uint32_t> stale_frames = 0;
inline std::atomic<float> farthest = 0.f;

inline void Raise(std::atomic<uint32_t>& slot, uint32_t value) {
  uint32_t seen = slot.load();
  while (value > seen && !slot.compare_exchange_weak(seen, value)) {
  }
}

inline void* HookWalk(void* self, void* a2, void* a3, void* a4, void* a5, void* a6, void* a7, void* a8) {
  void* result = real_walk(self, a2, a3, a4, a5, a6, a7, a8);
  const auto* base = static_cast<const uint8_t*>(self);
  if (!Readable(base + 0xC0, 0x40)) return result;
  uint8_t** candidates = nullptr;
  uint32_t count = 0;
  uint32_t taking_part = 0;
  uint32_t parked = 0;
  uint32_t torn_down = 0;
  std::memcpy(&candidates, base + 0xF0, sizeof(candidates));
  std::memcpy(&count, base + 0xF8, sizeof(count));
  std::memcpy(&taking_part, base + 0xC8, sizeof(taking_part));
  std::memcpy(&parked, base + 0xD8, sizeof(parked));
  std::memcpy(&torn_down, base + 0xE8, sizeof(torn_down));
  ++calls;
  if (count > 100000u) return result;  // not the layout this was written for
  Raise(max_candidates, count);
  Raise(max_taking_part, taking_part);
  Raise(max_parked, parked);
  Raise(max_torn_down, torn_down);
  if (count == 0u || !Readable(candidates, static_cast<size_t>(count) * sizeof(uint8_t*))) return result;
  uint32_t classes[5] = {};
  uint32_t nears[4] = {};
  uint32_t builts[4] = {};
  uint32_t stale = 0;
  uint32_t held = 0;
  uint32_t levels[4] = {};
  uint32_t sizes[4] = {};
  float far_squared = 0.f;
  const uint32_t limit = (std::min)(count, 512u);
  for (uint32_t i = 0; i < limit; ++i) {
    const uint8_t* body = candidates[i];
    if (!Readable(body + 0x88, 0x1A0)) continue;
    const uint8_t cls = body[0x1ED];
    ++classes[cls <= 3u ? cls : 4u];
    if (body[0x1EE] == 0u) ++held;
    float squared = 0.f;
    std::memcpy(&squared, body + 0x88, sizeof(squared));
    if (squared > far_squared && squared < 1e12f) far_squared = squared;
    const int ring = squared < 400.f ? 0 : squared < 2500.f ? 1 : squared < 10000.f ? 2 : 3;
    ++nears[ring];
    const uint8_t* record = nullptr;
    std::memcpy(&record, body + 0x220, sizeof(record));
    if (record != nullptr && Readable(record, 0x40) && record[0x18] <= 3u) {
      ++builts[ring];
      if (record[0x39] == 0u) ++stale;
      uint32_t size = 0;
      std::memcpy(&size, record + 0x1C, sizeof(size));
      ++levels[record[0x18]];
      if (size < 0x1000000u) sizes[record[0x18]] += size;
    }
  }
  for (int i = 0; i < 5; ++i) Raise(class_counts[i], classes[i]);
  for (int i = 0; i < 4; ++i) {
    Raise(near_counts[i], nears[i]);
    Raise(built_counts[i], builts[i]);
  }
  for (int i = 0; i < 4; ++i) {
    level_bodies[i] = levels[i];
    level_size[i] = sizes[i];
  }
  Raise(max_stale, stale);
  Raise(max_held, held);
  if (stale != 0u) ++stale_frames;
  const float distance = std::sqrt(far_squared);
  float seen = farthest.load();
  while (distance > seen && !farthest.compare_exchange_weak(seen, distance)) {
  }
  return result;
}

// The shape list update takes four arguments; eight are passed on like above.
inline Walk real_shape_update = nullptr;
inline constexpr char kShapeUpdatePattern[] = "41 BC 00 08 00 00 C5 C8 57 F6 85 FF 0F 84 ?? ?? ?? ??";
// mov rax,rsp / mov [rax+20h],r9b / mov [rax+18h],r8 / mov [rax+10h],rdx: the update's first 15 bytes in game 2.05.01.
inline EntryWrap shape_update("probe, shape list update", kShapeUpdatePattern, {0x48, 0x8B, 0xC4, 0x44, 0x88, 0x48, 0x20, 0x4C, 0x89, 0x40, 0x18, 0x48, 0x89, 0x50, 0x10});

inline std::atomic<uint32_t> shape_rebuilds = 0;
inline std::atomic<uint32_t> shapes_listed = 0;
inline std::atomic<uint32_t> shapes_in_use = 0;
inline std::atomic<uint32_t> shapes_sent = 0;
inline std::atomic<uint32_t> tree_nodes = 0;
inline std::atomic<uint32_t> tree_nodes_sent = 0;
inline std::atomic<uint32_t> shape_mode = 0;

// The scene's shape list, or nullptr when the layout is not the one this was written for.
inline const uint8_t* ShapeList(const void* manager) {
  const auto* base = static_cast<const uint8_t*>(manager);
  if (!Readable(base, 0x30)) return nullptr;
  const uint8_t* scene = nullptr;
  std::memcpy(&scene, base + 0x08, sizeof(scene));
  if (scene == nullptr || !Readable(scene + 0xFE0, sizeof(void*))) return nullptr;
  const uint8_t* list = nullptr;
  std::memcpy(&list, scene + 0xFE0, sizeof(list));
  return list != nullptr && Readable(list, 0x38) ? list : nullptr;
}

inline void* HookShapeUpdate(void* self, void* a2, void* a3, void* a4, void* a5, void* a6, void* a7, void* a8) {
  // The game only rebuilds when the list's first byte is 1, and clears it when done.
  const uint8_t* list = ShapeList(self);
  const bool rebuild = list != nullptr && list[0] == 1u;
  void* result = real_shape_update(self, a2, a3, a4, a5, a6, a7, a8);
  if (!rebuild) return result;
  ++shape_rebuilds;
  shape_mode = static_cast<uint32_t>(reinterpret_cast<uintptr_t>(a4) & 0xFFu);
  const auto* base = static_cast<const uint8_t*>(self);
  uint32_t sent = 0;
  uint32_t nodes_sent = 0;
  std::memcpy(&sent, base + 0x28, sizeof(sent));
  std::memcpy(&nodes_sent, base + 0x2C, sizeof(nodes_sent));
  const uint8_t* entries = nullptr;
  uint32_t count = 0;
  const uint8_t* tree = nullptr;
  std::memcpy(&entries, list + 0x20, sizeof(entries));
  std::memcpy(&count, list + 0x28, sizeof(count));
  std::memcpy(&tree, list + 0x30, sizeof(tree));
  uint32_t nodes = 0;
  if (tree != nullptr && Readable(tree, 0x10)) std::memcpy(&nodes, tree + 0x08, sizeof(nodes));
  uint32_t in_use = 0;
  if (count != 0u && count <= 100000u && Readable(entries, static_cast<size_t>(count) * 0x168u)) {
    for (uint32_t i = 0; i < count; ++i) {
      if (entries[static_cast<size_t>(i) * 0x168u + 0x161u] != 0u) ++in_use;
    }
  }
  Raise(shapes_listed, count);
  Raise(shapes_in_use, in_use);
  Raise(shapes_sent, sent);
  Raise(tree_nodes, nodes);
  Raise(tree_nodes_sent, nodes_sent);
  return result;
}

}  // namespace internal

// Once per present.
inline void Tick() {
  const bool want = row_value != 0.f;
  if (!want) {
    if (internal::walk.Installed()) {
      internal::walk.Remove();
      Log("probe: walk unwrapped");
    }
    if (internal::shape_update.Installed()) {
      internal::shape_update.Remove();
      Log("probe: shape list update unwrapped");
    }
    internal::tried = false;
    return;
  }
  if (!internal::tried) {
    internal::tried = true;
    internal::real_walk = reinterpret_cast<internal::Walk>(internal::walk.Install(&internal::HookWalk));
    internal::real_shape_update = reinterpret_cast<internal::Walk>(internal::shape_update.Install(&internal::HookShapeUpdate));
  }
  static ULONGLONG last = 0;
  const ULONGLONG now = GetTickCount64();
  if (now - last < 1000u) return;
  last = now;
  // The shape list only changes when shapes come and go, so its line is written when the game rebuilt it.
  if (internal::shape_update.Installed() && internal::shape_rebuilds.load() != 0u) {
    Log(std::format("probe: shapes: listed {}, in use {}, sent {} of 2048, tree nodes {}, sent {} of 2048, mode {} (3 and 4 trace boxes, "
                    "made for about 256), rebuilt {} times",
                    internal::shapes_listed.exchange(0), internal::shapes_in_use.exchange(0), internal::shapes_sent.exchange(0),
                    internal::tree_nodes.exchange(0), internal::tree_nodes_sent.exchange(0), internal::shape_mode.load(),
                    internal::shape_rebuilds.exchange(0)));
  }
  if (!internal::walk.Installed()) return;
  Log(std::format("probe: walks {}, candidates {}, taking part {}, parked {}, torn down {}, classes 1/2/3/other {}/{}/{}/{}, "
                  "under 20/50/100 m/beyond: candidates {}/{}/{}/{}, built {}/{}/{}/{}, farthest {:.0f} m, "
                  "left unskinned with a mesh: {} at most, in {} frames, levels 0/1/2/3: bodies {}/{}/{}/{}, size {}/{}/{}/{}, held by the throttle {}",
                  internal::calls.exchange(0), internal::max_candidates.exchange(0), internal::max_taking_part.exchange(0),
                  internal::max_parked.exchange(0), internal::max_torn_down.exchange(0), internal::class_counts[1].exchange(0),
                  internal::class_counts[2].exchange(0), internal::class_counts[3].exchange(0),
                  internal::class_counts[0].exchange(0) + internal::class_counts[4].exchange(0),
                  internal::near_counts[0].exchange(0), internal::near_counts[1].exchange(0), internal::near_counts[2].exchange(0),
                  internal::near_counts[3].exchange(0), internal::built_counts[0].exchange(0), internal::built_counts[1].exchange(0),
                  internal::built_counts[2].exchange(0), internal::built_counts[3].exchange(0), internal::farthest.exchange(0.f),
                  internal::max_stale.exchange(0), internal::stale_frames.exchange(0), internal::level_bodies[0].load(),
                  internal::level_bodies[1].load(), internal::level_bodies[2].load(), internal::level_bodies[3].load(),
                  internal::level_size[0].load(), internal::level_size[1].load(), internal::level_size[2].load(),
                  internal::level_size[3].load(), internal::max_held.exchange(0)));
}

}  // namespace renodx::games::crimsondesert::engine::probe

#endif  // SRC_GAMES_CRIMSONDESERT_ENGINE_PROBE_HPP_
