#ifndef SRC_GAMES_CRIMSONDESERT_ENGINE_OPTIONS_HPP_
#define SRC_GAMES_CRIMSONDESERT_ENGINE_OPTIONS_HPP_

// The game's own tuning options. The engine registers several thousand of them (ints, floats, bools) and reads
// each one where it is used, every frame, so a value written here acts at once and needs no code change.
//
// Read in the game's code (2.05.01): every option is a static descriptor with its 32-bit name hash at +0x28, its
// value at +0x38 and its default at +0x3C (one-byte options: default at +0x39). The option constructor adds the descriptor to a registry: a static
// object with a pointer array at +0x88 and a count at +0x90. The registry is found through the constructor (by
// signature), then the option by its hash. An option is only used when the default stored in its descriptor is
// the one this file expects, so a game update that changes an option's meaning switches the lever off.

#include <cstdint>
#include <cstring>
#include <format>
#include <unordered_map>
#include <vector>

#include "./memory.hpp"

namespace renodx::games::crimsondesert::engine {

namespace options_internal {

inline bool searched = false;
inline std::unordered_map<uint32_t, uint8_t*> descriptors;

inline constexpr size_t kHashAt = 0x28;
inline constexpr size_t kValueAt = 0x38;
inline constexpr size_t kDefaultAt = 0x3C;
inline constexpr size_t kByteDefaultAt = 0x39;
inline constexpr size_t kDescriptorBytes = 0x48;

// Inside the option constructor: call the registry getter, then walk its array (count at +0x90, array at +0x88).
// The two short jumps skip to the same place in 2.05.01 and 2.06.00; only their distance changed, so it is not part
// of the pattern.
inline constexpr char kRegistryPattern[] =
    "E8 ?? ?? ?? ?? 48 8B F0 48 8D 58 38 48 89 5C 24 58 48 8B 0B 48 8B 51 08 48 8B CB FF D2 90 45 8B 46 28 45 85 C0 74 ?? "
    "8B 96 90 00 00 00 85 D2 74 ?? 4C 8B 8E 88 00 00 00";

inline void FindRegistry() {
  searched = true;
  uint8_t* site = FindUnique("option registry", kRegistryPattern);
  if (site == nullptr) return;
  const Image& image = GameImage();
  const uint8_t* getter = Rel32Target(site + 1);
  if (getter < image.code || getter + 0x40 > image.code + image.code_size) return;
  // The getter hands out the address of the static registry object twice: lea rbx,[registry] where it builds the
  // object on first use and lea rax,[registry] on the short way out. Both must be there and agree.
  const uint8_t* registry = nullptr;
  for (size_t i = 0; i + 7 <= 0x80 && registry == nullptr; ++i) {
    if (getter[i] != 0x48 || getter[i + 1] != 0x8D || getter[i + 2] != 0x1D) continue;
    const uint8_t* candidate = Rel32Target(getter + i + 3);
    for (size_t j = 0; j + 7 <= 0x80; ++j) {
      if (getter[j] == 0x48 && getter[j + 1] == 0x8D && getter[j + 2] == 0x05 && Rel32Target(getter + j + 3) == candidate) {
        registry = candidate;
        break;
      }
    }
  }
  if (registry == nullptr || !InImage(registry, 0x98)) {
    Log("option registry: the getter does not look as expected; options left alone");
    return;
  }
  uint8_t** array = nullptr;
  uint32_t count = 0;
  std::memcpy(&array, registry + 0x88, sizeof(array));
  std::memcpy(&count, registry + 0x90, sizeof(count));
  if (count < 100u || count > 200000u || !Readable(array, static_cast<size_t>(count) * sizeof(uint8_t*))) {
    Log(std::format("option registry: count {} or its array not usable; options left alone", count));
    return;
  }
  descriptors.reserve(count);
  for (uint32_t i = 0; i < count; ++i) {
    uint8_t* descriptor = array[i];
    if (!InImage(descriptor, kDescriptorBytes)) continue;
    uint32_t hash = 0;
    std::memcpy(&hash, descriptor + kHashAt, sizeof(hash));
    if (hash != 0u) descriptors.emplace(hash, descriptor);
  }
  Log(std::format("option registry: {} options listed, {} usable", count, descriptors.size()));
}

}  // namespace options_internal

// One engine option of type T (float, int32_t, or uint8_t for the game's one-byte switches).
template <typename T>
class Option : public Point {
 public:
  Option(const char* name, uint32_t hash, T game_default) : Point("option", name), hash_(hash), game_default_(game_default) {}

  // Looks the option up once. False when it is not there or its default is not the expected one.
  bool Bind() {
    if (tried_) return value_ != nullptr;
    tried_ = true;
    if (!options_internal::searched) options_internal::FindRegistry();
    const auto it = options_internal::descriptors.find(hash_);
    if (it == options_internal::descriptors.end()) {
      Log(std::format("option {} (0x{:08X}): not found", name_, hash_));
      return false;
    }
    T stored_default;
    std::memcpy(&stored_default, it->second + (sizeof(T) == 1 ? options_internal::kByteDefaultAt : options_internal::kDefaultAt), sizeof(T));
    if (stored_default != game_default_) {
      Log(std::format("option {} (0x{:08X}): default is {}, expected {}; left alone", name_, hash_, stored_default, game_default_));
      return false;
    }
    uint8_t* value = it->second + options_internal::kValueAt;
    MEMORY_BASIC_INFORMATION info = {};
    if (VirtualQuery(value, &info, sizeof(info)) == 0 || (info.Protect & (PAGE_READWRITE | PAGE_WRITECOPY)) == 0) {
      Log(std::format("option {} (0x{:08X}): its memory cannot be written; left alone", name_, hash_));
      return false;
    }
    value_ = value;
    const T found = Get();
    Log(std::format("option {} (0x{:08X}): found at RVA 0x{:08X}, value {}{}", name_, hash_, Rva(value_), found,
                    found != game_default_ ? " (not the game's own: something else has set it)" : ""));
    return true;
  }

  [[nodiscard]] bool Bound() const { return value_ != nullptr; }
  // The game's own value: the default the option carries, checked at Bind.
  [[nodiscard]] T Original() const { return game_default_; }
  // True while a row asks for a value here but something else keeps another one in place.
  [[nodiscard]] bool Yielded() const { return hold_ == Hold::kYielded; }

  [[nodiscard]] T Get() const {
    T value = game_default_;
    if (value_ != nullptr) std::memcpy(&value, value_, sizeof(T));
    return value;
  }

  // Asks for `value`, once per present while a row wants it. The value is written when the row first asks for it
  // and when the game has put its own default back (it does that when graphics options are applied). Any other
  // value turning up means something else is setting the option: this side then stops writing until the row asks
  // for a different value, so two writers never chase each other. The same after the default came back several
  // times in a few seconds: then something else is holding the default.
  void Set(T value) {
    if (value_ == nullptr) return;
    const T now = Get();
    if (hold_ != Hold::kNone && value == wanted_) {
      if (now == value) {
        hold_ = Hold::kHolding;
        return;
      }
      if (hold_ == Hold::kYielded) return;
      const uint64_t tick = GetTickCount64();
      if (tick - window_start_ > kWindowMs) {
        window_start_ = tick;
        rewrites_ = 0;
      }
      if (now != game_default_ || ++rewrites_ > kRewritesPerWindow) {
        hold_ = Hold::kYielded;
        Log(std::format("option {}: reads {} while the row asks for {}; left to whatever else sets it", name_, now, value));
        return;
      }
    }
    wanted_ = value;
    hold_ = Hold::kHolding;
    if (now == value) return;
    std::memcpy(value_, &value, sizeof(T));
    Log(std::format("option {}: {}", name_, value));
  }

  // The row is back at vanilla. Nothing is written unless a row had asked for a value here; then the game's own
  // default goes back once, also over a value something else wrote meanwhile, so that whatever sets the option
  // next starts from the game's number.
  void Restore() {
    if (value_ == nullptr || hold_ == Hold::kNone) return;
    hold_ = Hold::kNone;
    if (Get() == game_default_) return;
    std::memcpy(value_, &game_default_, sizeof(T));
    Log(std::format("option {}: the game's {} back", name_, game_default_));
  }

  void PutBack() override { Restore(); }
  [[nodiscard]] State Status() const override {
    if (!tried_) return State::kNotLooked;
    if (value_ == nullptr) return State::kMissing;
    return hold_ != Hold::kNone ? State::kChanged : State::kReady;
  }

 private:
  enum class Hold { kNone, kHolding, kYielded };
  static constexpr uint64_t kWindowMs = 10000;
  static constexpr int kRewritesPerWindow = 5;

  uint32_t hash_;
  T game_default_;
  uint8_t* value_ = nullptr;
  T wanted_{};
  Hold hold_ = Hold::kNone;
  uint64_t window_start_ = 0;
  int rewrites_ = 0;
  bool tried_ = false;
};

}  // namespace renodx::games::crimsondesert::engine

#endif  // SRC_GAMES_CRIMSONDESERT_ENGINE_OPTIONS_HPP_
