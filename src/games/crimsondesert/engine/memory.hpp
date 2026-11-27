#ifndef SRC_GAMES_CRIMSONDESERT_ENGINE_MEMORY_HPP_
#define SRC_GAMES_CRIMSONDESERT_ENGINE_MEMORY_HPP_

// engine/ holds every change this add-on makes to the game itself, as opposed to the shaders it replaces.
// README.md in this folder says how a change is added. This file is the only code that writes game code.
//
// Everything the add-on touches in the game is a POINT: one declared thing with a name, found once, checked against
// what the game ships, switched by a feature, and put back. Four kinds:
//   CodePatch   a few bytes of game code (this file); EntryWrap uses one to pass a game function's calls
//               through a function of ours;
//   Constant    a number in the game's read-only data that one instruction reads (this file);
//   Option      one of the game's registered options, found by its hash (options.hpp);
//   Field       one field of the game's renderer settings (settings.hpp).
//
// Rules this file enforces:
//   - Engine code is only looked at and written in the game's first section, which must be executable and not
//     writable: the game's code. The other executable sections belong to the game's copy protection and are never
//     read or written. Section names change with every game build (2.05 ".xpdata", 2.06 ".srdata"), so the
//     sections are known by place and kind, never by name.
//   - A Constant is only written in the game's read-only data, the second section (neither executable nor
//     writable), and is found through the instruction that reads it.
//   - A place in code is found by a byte pattern that must match exactly once. No fixed addresses.
//   - Before the first write the bytes there must be the ones the game ships. Afterwards only the game's bytes or
//     the ones written last are accepted. Anything else: nothing is written and the point reports "refused".
//   - Every point is in one list: Report() logs what was found, RestoreAll() puts everything back at unload.
//   - One line in ReShade.log per place found, written or refused.
//
// Declarations keep to one line each, in the forms check_points.py (this folder) reads, so the same patterns, bytes
// and hashes can be checked against a new game exe before the add-on ever runs on it.

#include <windows.h>

#include <cstddef>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <format>
#include <initializer_list>
#include <map>
#include <string>
#include <vector>

#include <include/reshade.hpp>

namespace renodx::games::crimsondesert::engine {

// A second place for every line: the add-on's debug log. Set once while the add-on loads.
inline void (*log_sink)(const char* text) = nullptr;

inline void Log(const std::string& text) {
  reshade::log::message(reshade::log::level::info, ("engine: " + text).c_str());
  if (log_sink != nullptr) log_sink(text.c_str());
}

struct Image {
  uint8_t* base = nullptr;
  size_t size = 0;
  uint8_t* code = nullptr;
  size_t code_size = 0;
  // The game's read-only data, the second section: its constants and names. Null when that section is not
  // read-only data.
  uint8_t* data = nullptr;
  size_t data_size = 0;
  bool ok = false;
};

// The game's main module, read once. ok is false when the first section is not the expected code section.
inline const Image& GameImage() {
  static const Image image = [] {
    Image out;
    auto* base = reinterpret_cast<uint8_t*>(GetModuleHandleW(nullptr));
    if (base == nullptr) return out;
    const auto* dos = reinterpret_cast<const IMAGE_DOS_HEADER*>(base);
    if (dos->e_magic != IMAGE_DOS_SIGNATURE) return out;
    const auto* nt = reinterpret_cast<const IMAGE_NT_HEADERS64*>(base + dos->e_lfanew);
    if (nt->Signature != IMAGE_NT_SIGNATURE || nt->FileHeader.NumberOfSections == 0) return out;
    const IMAGE_SECTION_HEADER* section = IMAGE_FIRST_SECTION(nt);
    char name[9] = {};
    std::memcpy(name, section->Name, 8);
    out.base = base;
    out.size = nt->OptionalHeader.SizeOfImage;
    // The game's code is executable and not writable; the copy protection's executable sections are writable.
    if ((section->Characteristics & IMAGE_SCN_MEM_EXECUTE) == 0 || (section->Characteristics & IMAGE_SCN_MEM_WRITE) != 0) {
      Log(std::format("first section '{}' is not read-only code; no engine change is made", name));
      return out;
    }
    out.code = base + section->VirtualAddress;
    out.code_size = section->Misc.VirtualSize;
    out.ok = true;
    // As shipped the read-only data is neither code nor writable. Anything else is not the section this file knows.
    if (nt->FileHeader.NumberOfSections > 1
        && (section[1].Characteristics & (IMAGE_SCN_MEM_EXECUTE | IMAGE_SCN_MEM_WRITE)) == 0) {
      out.data = base + section[1].VirtualAddress;
      out.data_size = section[1].Misc.VirtualSize;
    }
    return out;
  }();
  return image;
}

inline uint32_t Rva(const void* address) {
  return static_cast<uint32_t>(static_cast<const uint8_t*>(address) - GameImage().base);
}

// True when [address, address + size) lies inside the game's image.
inline bool InImage(const void* address, size_t size) {
  const Image& image = GameImage();
  const auto* p = static_cast<const uint8_t*>(address);
  return image.base != nullptr && p >= image.base && p + size <= image.base + image.size;
}

inline bool InCode(const void* address, size_t size) {
  const Image& image = GameImage();
  const auto* p = static_cast<const uint8_t*>(address);
  return image.ok && p >= image.code && p + size <= image.code + image.code_size;
}

// True when the range lies inside the game's read-only data section.
inline bool InData(const void* address, size_t size) {
  const Image& image = GameImage();
  const auto* p = static_cast<const uint8_t*>(address);
  return image.ok && image.data != nullptr && p >= image.data && p + size <= image.data + image.data_size;
}

// True when the range is committed memory that can be read (for pointers the game keeps outside its image).
inline bool Readable(const void* address, size_t size) {
  MEMORY_BASIC_INFORMATION info = {};
  if (address == nullptr || VirtualQuery(address, &info, sizeof(info)) == 0) return false;
  if (info.State != MEM_COMMIT || (info.Protect & (PAGE_NOACCESS | PAGE_GUARD)) != 0) return false;
  const auto* end = static_cast<const uint8_t*>(info.BaseAddress) + info.RegionSize;
  return static_cast<const uint8_t*>(address) + size <= end;
}

// Copies `size` bytes out of memory the game owns; false when the memory is not there. For pointers that are followed
// every frame. Readable() must not be used for those: to answer, the system walks the pages behind the address, which
// measured 20 microseconds on a 16 MB block in use, 370 on 256 MB and 1.8 ms on 1 GB, per call. A guarded copy costs
// nothing while the memory is good.
inline bool Peek(const void* from, void* to, size_t size) {
  __try {
    std::memcpy(to, from, size);
    return true;
  } __except (GetExceptionCode() == EXCEPTION_ACCESS_VIOLATION || GetExceptionCode() == EXCEPTION_GUARD_PAGE ||
                      GetExceptionCode() == EXCEPTION_IN_PAGE_ERROR
                  ? EXCEPTION_EXECUTE_HANDLER
                  : EXCEPTION_CONTINUE_SEARCH) {
    return false;
  }
}

// A byte pattern as text: hex bytes separated by spaces, "??" for a byte that may be anything (addresses,
// displacements, and the bytes a patch of ours changes, so the pattern still matches after a reload).
using Pattern = const char*;

// The one place in the code section that matches, or nullptr when there are none or several. A pattern is searched
// once; points that share it get the same answer.
inline uint8_t* FindUnique(const char* what, Pattern pattern) {
  static std::map<std::string, uint8_t*> found_before;
  if (const auto it = found_before.find(pattern); it != found_before.end()) return it->second;
  uint8_t*& answer = found_before[pattern];
  answer = nullptr;
  std::vector<int> bytes;
  for (const char* at = pattern; *at != '\0';) {
    if (*at == ' ') {
      ++at;
    } else if (at[0] == '?') {
      bytes.push_back(-1);
      at += at[1] == '?' ? 2 : 1;
    } else {
      char* end = nullptr;
      bytes.push_back(static_cast<int>(std::strtoul(at, &end, 16)));
      if (end == at) return nullptr;
      at = end;
    }
  }
  const Image& image = GameImage();
  if (!image.ok || bytes.empty() || bytes[0] < 0 || image.code_size < bytes.size()) return nullptr;
  const uint8_t* end = image.code + image.code_size - bytes.size();
  uint8_t* found = nullptr;
  int count = 0;
  const uint8_t* at = image.code;
  while (at <= end) {
    at = static_cast<const uint8_t*>(std::memchr(at, bytes[0], static_cast<size_t>(end - at) + 1));
    if (at == nullptr) break;
    bool match = true;
    for (size_t i = 1; i < bytes.size(); ++i) {
      if (bytes[i] >= 0 && at[i] != static_cast<uint8_t>(bytes[i])) {
        match = false;
        break;
      }
    }
    if (match) {
      ++count;
      found = const_cast<uint8_t*>(at);
    }
    ++at;
  }
  if (count != 1) {
    Log(std::format("{}: place found {} times, expected once; left alone", what, count));
    return nullptr;
  }
  Log(std::format("{}: place found at RVA 0x{:08X}", what, Rva(found)));
  answer = found;
  return found;
}

// The address a 4-byte relative displacement at `at` points to (the instruction ends right after it).
inline uint8_t* Rel32Target(const uint8_t* at) {
  int32_t displacement = 0;
  std::memcpy(&displacement, at, sizeof(displacement));
  return const_cast<uint8_t*>(at) + 4 + displacement;
}

// The start of the game function that holds `inside`, from the code bytes alone: the nearest 16-byte boundary at or
// before it that follows int3 padding (0xCC), searched back at most 64 KiB. The exe's exception table lies in a section
// of the copy protection and is never read. A wrong start is caught by the caller's check of the declared first bytes.
inline uint8_t* FunctionStart(uint8_t* inside) {
  if (inside == nullptr || !InCode(inside, 1)) return nullptr;
  auto at = reinterpret_cast<uintptr_t>(inside) & ~static_cast<uintptr_t>(15);
  for (int steps = 0; steps < 4096; ++steps, at -= 16) {
    auto* start = reinterpret_cast<uint8_t*>(at);
    if (!InCode(start - 1, 17)) return nullptr;
    if (start[-1] == 0xCC) return start;
  }
  return nullptr;
}

// One thing the add-on touches in the game.
class Point {
 public:
  enum class State { kNotLooked, kMissing, kRefused, kReady, kChanged };

  Point(const char* kind, const char* name) : kind_(kind), name_(name) { All().push_back(this); }
  Point(const Point&) = delete;
  Point& operator=(const Point&) = delete;
  virtual ~Point() = default;

  [[nodiscard]] const char* Kind() const { return kind_; }
  [[nodiscard]] const char* Name() const { return name_; }
  [[nodiscard]] virtual State Status() const = 0;
  // Back to what the game ships.
  virtual void PutBack() = 0;

  static std::vector<Point*>& All() {
    static std::vector<Point*> all;
    return all;
  }

 protected:
  const char* kind_;
  const char* name_;
};

// A few bytes of game code that can be switched between what the game ships and other values of the same length.
// Declared with the pattern that finds the place, the offset of the bytes from the pattern's start, and the bytes
// the game ships there.
class CodePatch : public Point {
 public:
  CodePatch(const char* name, Pattern pattern, size_t offset, std::initializer_list<uint8_t> game)
      : Point("code", name), pattern_(pattern), offset_(offset), game_(game), written_(game) {}

  // Finds and checks the place once. False: the point stays unusable.
  bool Bind() {
    if (looked_) return at_ != nullptr;
    uint8_t* site = FindUnique(name_, pattern_);
    return BindAt(site == nullptr ? nullptr : site + offset_);
  }

  // The same for a place found another way. `at` must hold the game's bytes (or ours, after a reload).
  bool BindAt(uint8_t* at) {
    looked_ = true;
    at_ = nullptr;
    if (at == nullptr || !InCode(at, game_.size())) return false;
    if (std::memcmp(at, game_.data(), game_.size()) != 0) {
      Log(std::format("{}: bytes at RVA 0x{:08X} are not the game's; left alone", name_, Rva(at)));
      refused_ = true;
      return false;
    }
    at_ = at;
    return true;
  }

  [[nodiscard]] bool Bound() const { return at_ != nullptr; }
  [[nodiscard]] uint8_t* At() const { return at_; }
  [[nodiscard]] State Status() const override {
    if (refused_) return State::kRefused;
    if (!looked_) return State::kNotLooked;
    if (at_ == nullptr) return State::kMissing;
    return written_ != game_ ? State::kChanged : State::kReady;
  }

  // Writes `bytes` (same length as the game's). Returns false and writes nothing when the place holds neither the
  // game's bytes nor the ones written last; from then on the place is left alone, so a row that asks every frame
  // does not log every frame.
  bool Write(const std::vector<uint8_t>& bytes) {
    if (at_ == nullptr || refused_ || bytes.size() != game_.size()) return false;
    if (std::memcmp(at_, bytes.data(), bytes.size()) == 0) {
      written_ = bytes;
      return true;
    }
    if (std::memcmp(at_, game_.data(), game_.size()) != 0 && std::memcmp(at_, written_.data(), written_.size()) != 0) {
      Log(std::format("{}: bytes changed under us at RVA 0x{:08X}; write refused", name_, Rva(at_)));
      refused_ = true;
      return false;
    }
    DWORD old = 0;
    if (VirtualProtect(at_, bytes.size(), PAGE_EXECUTE_READWRITE, &old) == 0) return false;
    std::memcpy(at_, bytes.data(), bytes.size());
    DWORD ignored = 0;
    VirtualProtect(at_, bytes.size(), old, &ignored);
    FlushInstructionCache(GetCurrentProcess(), at_, bytes.size());
    written_ = bytes;
    Log(std::format("{}: {} at RVA 0x{:08X}", name_, bytes == game_ ? "game's bytes back" : "changed", Rva(at_)));
    return true;
  }

  bool Restore() { return at_ == nullptr || Write(game_); }
  void PutBack() override { Restore(); }

 private:
  Pattern pattern_;
  size_t offset_;
  std::vector<uint8_t> game_;
  std::vector<uint8_t> written_;
  uint8_t* at_ = nullptr;
  bool looked_ = false;
  bool refused_ = false;
};

// A number in the game's read-only data that the game computes with but has no option or setting for. Declared with
// the pattern of the instruction that reads it, where in the pattern that instruction's 4-byte relative address
// sits, how many bytes behind that address the value is, and the value the game ships.
// Only for a number with a single reader (say at the declaration how that is known). A number that other code
// shares is changed at the one instruction that should see another value, with a CodePatch.
template <typename T>
class Constant : public Point {
 public:
  Constant(const char* name, Pattern reader, size_t rel32_at, size_t skip, T game)
      : Point("constant", name), reader_(reader), rel32_at_(rel32_at), skip_(skip), game_(game), written_(game) {}

  // Finds and checks the place once. False: the point stays unusable.
  bool Bind() {
    if (looked_) return at_ != nullptr;
    looked_ = true;
    const uint8_t* site = FindUnique(name_, reader_);
    if (site == nullptr) return false;
    uint8_t* at = Rel32Target(site + rel32_at_) + skip_;
    if (!InData(at, sizeof(T))) {
      Log(std::format("{}: the value is not in the game's read-only data; left alone", name_));
      return false;
    }
    T now;
    std::memcpy(&now, at, sizeof(T));
    if (now != game_) {
      Log(std::format("{}: value at RVA 0x{:08X} is {}, expected {}; left alone", name_, Rva(at), now, game_));
      refused_ = true;
      return false;
    }
    at_ = at;
    return true;
  }

  [[nodiscard]] bool Bound() const { return at_ != nullptr; }
  [[nodiscard]] T Game() const { return game_; }
  [[nodiscard]] State Status() const override {
    if (refused_) return State::kRefused;
    if (!looked_) return State::kNotLooked;
    if (at_ == nullptr) return State::kMissing;
    return written_ != game_ ? State::kChanged : State::kReady;
  }

  // Writes the value when it differs. Refuses when the place holds neither the game's value nor the one written
  // last, and leaves it alone from then on.
  bool Set(T value) {
    if (at_ == nullptr || refused_) return false;
    T now;
    std::memcpy(&now, at_, sizeof(T));
    if (now == value) {
      written_ = value;
      return true;
    }
    if (now != game_ && now != written_) {
      Log(std::format("{}: value changed under us at RVA 0x{:08X}; write refused", name_, Rva(at_)));
      refused_ = true;
      return false;
    }
    DWORD old = 0;
    if (VirtualProtect(at_, sizeof(T), PAGE_READWRITE, &old) == 0) return false;
    std::memcpy(at_, &value, sizeof(T));
    DWORD ignored = 0;
    VirtualProtect(at_, sizeof(T), old, &ignored);
    written_ = value;
    Log(std::format("{}: {}{}", name_, value, value == game_ ? " (the game's value back)" : ""));
    return true;
  }

  bool Restore() { return at_ == nullptr || Set(game_); }
  void PutBack() override { Restore(); }

 private:
  Pattern reader_;
  size_t rel32_at_;
  size_t skip_;
  T game_;
  T written_;
  uint8_t* at_ = nullptr;
  bool looked_ = false;
  bool refused_ = false;
};

// A game function whose calls pass through a function of ours. Declared with a pattern that matches once inside
// the function and the bytes the function starts with. Those first bytes (15 here: whole instructions that only
// move registers to the stack, so they run from anywhere) give way to a jump to the wrapper; a small trampoline
// holds them and a jump back, and is what the wrapper calls to run the game's function.
// For reading what the game does, or for changing one function's result. The wrapper must take and pass on every
// argument the function reads.
class EntryWrap {
 public:
  EntryWrap(const char* name, Pattern inside, std::initializer_list<uint8_t> first_bytes)
      : name_(name), inside_(inside), entry_(name, "", 0, first_bytes), length_(first_bytes.size()) {}

  bool Bind() {
    if (looked_) return entry_.Bound();
    looked_ = true;
    uint8_t* start = FunctionStart(FindUnique(name_, inside_));
    if (start == nullptr || length_ < 14) return false;
    return entry_.BindAt(start);
  }

  [[nodiscard]] bool Bound() const { return entry_.Bound(); }
  [[nodiscard]] bool Installed() const { return installed_; }

  // Routes the function through `wrapper`. Returns what the wrapper calls to run the game's function, or nullptr.
  void* Install(const void* wrapper) {
    if (!Bind()) return nullptr;
    if (trampoline_ == nullptr) {
      trampoline_ = static_cast<uint8_t*>(VirtualAlloc(nullptr, 64, MEM_COMMIT | MEM_RESERVE, PAGE_EXECUTE_READWRITE));
      if (trampoline_ == nullptr) return nullptr;
      // The first bytes, then jmp [rip+0] with the address behind them.
      std::memcpy(trampoline_, entry_.At(), length_);
      const uint8_t jump[6] = {0xFF, 0x25, 0x00, 0x00, 0x00, 0x00};
      std::memcpy(trampoline_ + length_, jump, sizeof(jump));
      const uint8_t* back = entry_.At() + length_;
      std::memcpy(trampoline_ + length_ + sizeof(jump), &back, sizeof(back));
      FlushInstructionCache(GetCurrentProcess(), trampoline_, 64);
    }
    // jmp [rip+0], the wrapper's address, and nops up to the next instruction.
    std::vector<uint8_t> bytes(length_, 0x90);
    const uint8_t jump[6] = {0xFF, 0x25, 0x00, 0x00, 0x00, 0x00};
    std::memcpy(bytes.data(), jump, sizeof(jump));
    std::memcpy(bytes.data() + sizeof(jump), &wrapper, sizeof(wrapper));
    installed_ = entry_.Write(bytes);
    Log(std::format("{}: function at RVA 0x{:08X} {}", name_, Rva(entry_.At()), installed_ ? "wrapped" : "could not be wrapped"));
    return installed_ ? trampoline_ : nullptr;
  }

  // The game's bytes go back. The trampoline stays: a call may still be inside it.
  void Remove() {
    if (!installed_) return;
    entry_.Restore();
    installed_ = false;
  }

 private:
  const char* name_;
  Pattern inside_;
  CodePatch entry_;
  size_t length_;
  uint8_t* trampoline_ = nullptr;
  bool looked_ = false;
  bool installed_ = false;
};

// One line: how many points this game version has, and the names of those it does not.
inline void Report() {
  int ready = 0;
  int not_looked = 0;
  std::string missing;
  for (const Point* point : Point::All()) {
    const Point::State state = point->Status();
    if (state == Point::State::kNotLooked) {
      ++not_looked;
    } else if (state == Point::State::kMissing || state == Point::State::kRefused) {
      missing += std::format("{}{} ({})", missing.empty() ? "" : ", ", point->Name(), state == Point::State::kRefused ? "refused" : "not found");
    } else {
      ++ready;
    }
  }
  Log(std::format("points: {} ready, {} not looked for yet{}{}", ready, not_looked, missing.empty() ? "" : "; unusable: ", missing));
}

// One line per point for the add-on's debug log: what a player's report needs to show which rows could work.
// Present thread only, like everything that switches a point.
inline std::vector<std::string> StatusLines() {
  std::vector<std::string> lines;
  for (const Point* point : Point::All()) {
    const char* state = "?";
    switch (point->Status()) {
      case Point::State::kNotLooked: state = "not looked for yet"; break;
      case Point::State::kMissing:   state = "not found on this game version"; break;
      case Point::State::kRefused:   state = "refused: not what the game ships"; break;
      case Point::State::kReady:     state = "found, as the game ships it"; break;
      case Point::State::kChanged:   state = "found, changed"; break;
    }
    lines.push_back(std::format("{} '{}': {}", point->Kind(), point->Name(), state));
  }
  return lines;
}

// Everything back as the game ships it (unload).
inline void RestoreAll() {
  for (Point* point : Point::All()) point->PutBack();
}

}  // namespace renodx::games::crimsondesert::engine

#endif  // SRC_GAMES_CRIMSONDESERT_ENGINE_MEMORY_HPP_
