#ifndef SRC_GAMES_CRIMSONDESERT_ENGINE_SETTINGS_HPP_
#define SRC_GAMES_CRIMSONDESERT_ENGINE_SETTINGS_HPP_

// The game's renderer settings: one struct of a few hundred named fields (what its graphics menu and its quality
// presets fill in). Unlike the registered options, these decide which passes run and with which shader variants.
//
// Read in the game's code (2.05.01, again in 2.06.00): the renderer owns a SOURCE struct (renderer + 0x5E8). At the
// start of every frame the renderer copies it into one of two slots of a global array, and the views read that slot.
// Since 2.06.00 the game then compares the two slots (their first 0x330 bytes) and raises a changed flag of its own
// for that frame when they differ, so a field written here raises it once on the frame it changes. The game's
// own debug keys change a setting by writing the source and nothing else, so a value written to the source acts on
// the next frame. (A few fields also have a change handler that rebuilds resources; those are not written here.)
//
// The source is found through the copy function: one pattern names the struct size, the offset of the source
// pointer in the renderer, the array global and the current slot global. Nothing is used unless the size is the one
// this file was written for and the source points back at its renderer.
//
// A field is declared by its reflected name and offset; check_points.py derives the offset again from the name in
// an exe file (the game registers a getter per field: mov rax,[rcx+28h] / add rax,offset / ret).

#include <cstdint>
#include <cstring>
#include <format>
#include <type_traits>

#include "./memory.hpp"

namespace renodx::games::crimsondesert::engine::settings {

// 2.06.00: mov rcx,[array] / mov rbp,rdx / imul rsi,rdi,<size> / mov rdx,[rbx+<source>] / add rcx,rsi / call copy /
// movzx eax,[rbx+..] / mov r8d,<compare length> / mov [rbx+..],al / mov eax,1 / sub eax,edi / mov [index],edi. Since
// 2.06.00 the game then compares the slot it filled with the other one and raises a changed flag when they differ.
inline constexpr char kApplyPattern[] =
    "48 8B 0D ?? ?? ?? ?? 48 8B EA 48 69 F7 ?? ?? ?? ?? 48 8B 93 ?? ?? ?? ?? 48 03 CE E8 ?? ?? ?? ?? 0F B6 83 ?? ?? ?? ?? "
    "41 B8 ?? ?? ?? ?? 88 83 ?? ?? ?? ?? B8 01 00 00 00 2B C7 89 3D";
// Where the pattern holds the array global (rel32), the struct size, the source offset and the slot index global (rel32).
inline constexpr size_t kApplyArrayAt = 0x03;
inline constexpr size_t kApplySizeAt = 0x0D;
inline constexpr size_t kApplySourceAt = 0x14;
inline constexpr size_t kApplyIndexAt = 0x3C;
inline constexpr uint32_t kStructSize = 0x348;

namespace internal {

inline bool looked = false;
inline uint8_t* site = nullptr;

}  // namespace internal

// The struct the game copies from every frame, or nullptr while there is none (before the renderer exists) or when
// this game version does not match.
inline uint8_t* Source() {
  if (!internal::looked) {
    internal::looked = true;
    uint8_t* site = FindUnique("renderer settings", kApplyPattern);
    uint32_t size = 0;
    if (site != nullptr) std::memcpy(&size, site + kApplySizeAt, sizeof(size));
    if (site != nullptr && size != kStructSize) {
      Log(std::format("renderer settings: struct size is 0x{:X}, expected 0x{:X}; settings left alone", size, kStructSize));
      site = nullptr;
    }
    internal::site = site;
  }
  const uint8_t* site = internal::site;
  if (site == nullptr) return nullptr;
  int32_t source_at = 0;
  std::memcpy(&source_at, site + kApplySourceAt, sizeof(source_at));
  const uint8_t* array_global = Rel32Target(site + kApplyArrayAt);
  const uint8_t* index_global = Rel32Target(site + kApplyIndexAt);
  if (source_at <= 0 || !InImage(array_global, 8) || !InImage(index_global, 4)) return nullptr;
  uint8_t* array = nullptr;
  uint32_t index = 0;
  std::memcpy(&array, array_global, sizeof(array));
  std::memcpy(&index, index_global, sizeof(index));
  // Rows ask for the struct several times a frame, so the three pointers on the way are followed with guarded
  // copies and not checked with the system (see Peek). The struct counts only when it points back at its renderer.
  uint8_t* renderer = nullptr;
  uint8_t* source = nullptr;
  uint8_t* back = nullptr;
  if (array == nullptr || index > 1u || !Peek(array + static_cast<size_t>(index) * kStructSize, &renderer, sizeof(renderer))) return nullptr;
  if (renderer == nullptr || !Peek(renderer + source_at, &source, sizeof(source))) return nullptr;
  if (source == nullptr || !Peek(source, &back, sizeof(back))) return nullptr;
  return back == renderer ? source : nullptr;
}

// One field of the renderer settings, of type T (uint8_t for the game's bools, float, int32_t).
template <typename T>
class Field : public Point {
 public:
  Field(const char* name, size_t offset) : Point("setting", name), offset_(offset) {}

  [[nodiscard]] bool Usable() const { return Source() != nullptr; }
  [[nodiscard]] State Status() const override {
    if (!internal::looked) return State::kNotLooked;
    if (internal::site == nullptr) return State::kMissing;
    return written_ ? State::kChanged : State::kReady;
  }

  // The value the game has now (the user's own setting, unless written by us).
  [[nodiscard]] T Get() const {
    T value{};
    if (const uint8_t* source = Source(); source != nullptr) std::memcpy(&value, source + offset_, sizeof(T));
    return value;
  }

  // The game's own value: what was there before the first write, or what is there now.
  [[nodiscard]] T Game() const {
    return written_ && Source() == source_ ? original_ : Get();
  }

  // Writes the value when it differs. The game's value is noted at the first write and comes back with Restore.
  void Set(T value) {
    uint8_t* source = Source();
    if (source == nullptr) return;
    T now{};
    std::memcpy(&now, source + offset_, sizeof(T));
    if (source != source_) {  // a new renderer: what is there is the game's again
      source_ = source;
      written_ = false;
    }
    if (!written_) original_ = now;
    if (now == value) {
      written_ = written_ || value != original_;
      return;
    }
    std::memcpy(source + offset_, &value, sizeof(T));
    written_ = true;
    Log(std::format("setting {}: {} (the game's: {})", name_, Show(value), Show(original_)));
  }

  void Restore() {
    if (!written_) return;
    if (uint8_t* source = Source(); source != nullptr && source == source_) {
      std::memcpy(source + offset_, &original_, sizeof(T));
      Log(std::format("setting {}: back to {}", name_, Show(original_)));
    }
    written_ = false;
  }
  void PutBack() override { Restore(); }

 private:
  static auto Show(T value) {
    if constexpr (std::is_floating_point_v<T>) {
      return value;
    } else {
      return static_cast<int64_t>(value);
    }
  }

  size_t offset_;
  uint8_t* source_ = nullptr;
  T original_{};
  bool written_ = false;
};

#if RENODX_CRIMSONDESERT_DEV_TOOLS
// DEV TOOLS: one field at a time, by offset, through three hidden rows, to measure what a setting does before
// it gets a declaration of its own. DevFieldAt = offset (-1 none); DevFieldByte = byte value (-1 none);
// DevFieldFloat = float value (-9999 none). The field goes back to the game's value when the rows change.
namespace dev {

inline float at = -1.f;
inline float byte_value = -1.f;
inline float float_value = -9999.f;

inline int active_at = -1;
inline bool active_float = false;
inline uint8_t* active_source = nullptr;
inline uint32_t original = 0;
inline float last_byte = -1.f;
inline float last_float = -9999.f;

inline void Undo() {
  if (active_at < 0) return;
  if (uint8_t* source = Source(); source != nullptr && source == active_source) {
    std::memcpy(source + active_at, &original, active_float ? 4 : 1);
    Log(std::format("dev setting +0x{:X}: back to the game's value", active_at));
  }
  active_at = -1;
}

inline void Tick(bool game_values) {
  const int want_at = game_values ? -1 : static_cast<int>(at);
  const bool want_float = float_value > -9998.f;
  const bool want_byte = !want_float && byte_value >= 0.f;
  const bool want = want_at >= 0 && want_at + 4 <= static_cast<int>(kStructSize) && (want_float || want_byte);
  if (active_at >= 0 && (!want || want_at != active_at || want_float != active_float || byte_value != last_byte || float_value != last_float)) Undo();
  if (!want || active_at >= 0) return;
  uint8_t* source = Source();
  if (source == nullptr) return;
  original = 0;
  std::memcpy(&original, source + want_at, want_float ? 4 : 1);
  float as_float = 0.f;
  std::memcpy(&as_float, source + want_at, sizeof(as_float));
  if (want_float) {
    std::memcpy(source + want_at, &float_value, sizeof(float_value));
    Log(std::format("dev setting +0x{:X}: float {} (the game's: {})", want_at, float_value, as_float));
  } else {
    const auto value = static_cast<uint8_t>(byte_value);
    std::memcpy(source + want_at, &value, 1);
    Log(std::format("dev setting +0x{:X}: byte {} (the game's: {})", want_at, value, original & 0xFFu));
  }
  active_at = want_at;
  active_float = want_float;
  active_source = source;
  last_byte = byte_value;
  last_float = float_value;
}

// One line with the game's current values of the fields the shadow work looks at.
inline void LogShadowFields() {
  const uint8_t* s = Source();
  if (s == nullptr) return;
  float cull = 0.f;
  float pixel = 0.f;
  std::memcpy(&cull, s + 0x19C, sizeof(cull));
  std::memcpy(&pixel, s + 0x1A0, sizeof(pixel));
  Log(std::format("settings now: displacement {} (reprojection {}, disocclusion fix {}), sun shadow {}, near field shadow {}, contact shadow {}, "
                  "shadow AO {}, interleaved {}, high quality {}, bent cone {}, shadow quality level {}, people shadow cull {} at {} m, small pixel {}",
                  s[0x40], s[0x43], s[0x45], s[0x71], s[0x73], s[0x77], s[0x78], s[0x79], s[0x7A], s[0x7C], s[0xA4], s[0x198], cull, pixel));
}

}  // namespace dev
#endif

}  // namespace renodx::games::crimsondesert::engine::settings

#endif  // SRC_GAMES_CRIMSONDESERT_ENGINE_SETTINGS_HPP_
