#ifndef SRC_GAMES_CRIMSONDESERT_ENGINE_CONSOLE_HPP_
#define SRC_GAMES_CRIMSONDESERT_ENGINE_CONSOLE_HPP_

// DEV TOOLS: try an engine change while the game runs, without a build or a restart.
//
// The file renodx-engine.txt next to the game's exe is read again whenever it changes (checked once a second).
// Everything the previous version of the file changed is put back first, then every line is applied:
//
//   option <hash> <float|int|byte> <value>      one of the game's registered options, by its 32-bit name hash
//   field  <offset> <float|int|byte> <value>    one field of the game's renderer settings, by offset
//   code   "<pattern>" <offset> <bytes...>      bytes of game code at a pattern that matches once, plus offset
//   peek   option|field|code|mem ...            reads and logs, writes nothing (see Peek below)
//   watch  option|field|code|mem ...            the same, read again once a second and logged when it changes
//   # anything                                  a comment
//
//   option 0x0CB4D35F float 150
//   field  0x43 byte 0
//   code   "81 F9 ?? ?? ?? ?? 0F 87 ?? ?? ?? ?? 80 7D 77 00" 2 00 00 02 00
//   watch  option 0x251F0577 int
//   peek   mem 0x0724B888 * +0x20 * 64
//
// An empty or deleted file puts everything back. Each line is logged with the value that was there. The same
// checks as everywhere in this folder apply (an option must exist, a pattern must match once in the engine's code
// section); what a line proves here still needs a declaration of its own before it becomes a row.

#include <windows.h>

#include <algorithm>
#include <cstdint>
#include <cstring>
#include <format>
#include <fstream>
#include <sstream>
#include <string>
#include <utility>
#include <vector>

#include "./memory.hpp"
#include "./options.hpp"
#include "./settings.hpp"

namespace renodx::games::crimsondesert::engine::console {

namespace internal {

struct Applied {
  uint8_t* at = nullptr;
  std::vector<uint8_t> before;
  std::vector<uint8_t> written;
  bool code = false;
};

inline std::vector<Applied> applied;
inline std::vector<Applied> launched;     // what the launch file changed: kept apart, put back only at unload
inline std::vector<std::string> waiting;  // lines that need the renderer settings, which are not there yet
inline std::vector<std::pair<std::string, std::string>> watches;  // watch lines and what they last showed
inline FILETIME seen = {};
inline bool seen_any = false;
inline ULONGLONG last_poll = 0;

inline std::wstring Path() {
  wchar_t buffer[MAX_PATH] = {};
  const DWORD length = GetModuleFileNameW(nullptr, buffer, MAX_PATH);
  std::wstring path(buffer, length);
  const size_t slash = path.find_last_of(L"\\/");
  return (slash == std::wstring::npos ? std::wstring() : path.substr(0, slash + 1)) + L"renodx-engine.txt";
}

inline bool Poke(uint8_t* at, const std::vector<uint8_t>& bytes, bool code) {
  if (code) {
    DWORD old = 0;
    if (VirtualProtect(at, bytes.size(), PAGE_EXECUTE_READWRITE, &old) == 0) return false;
    std::memcpy(at, bytes.data(), bytes.size());
    DWORD ignored = 0;
    VirtualProtect(at, bytes.size(), old, &ignored);
    FlushInstructionCache(GetCurrentProcess(), at, bytes.size());
    return true;
  }
  if (!Readable(at, bytes.size())) return false;
  std::memcpy(at, bytes.data(), bytes.size());
  return true;
}

inline void Write(uint8_t* at, const std::vector<uint8_t>& bytes, bool code, const std::string& what) {
  Applied entry;
  entry.at = at;
  entry.before.assign(at, at + bytes.size());
  entry.written = bytes;
  entry.code = code;
  if (!Poke(at, bytes, code)) {
    Log("console: " + what + ": could not be written");
    return;
  }
  applied.push_back(entry);
}

inline std::vector<uint8_t> Value(const std::string& type, const std::string& text, std::string* shown_before, const uint8_t* at) {
  std::vector<uint8_t> bytes;
  if (type == "float") {
    const float value = std::strtof(text.c_str(), nullptr);
    bytes.resize(4);
    std::memcpy(bytes.data(), &value, 4);
    float before = 0.f;
    std::memcpy(&before, at, 4);
    *shown_before = std::format("{}", before);
  } else if (type == "int") {
    const auto value = static_cast<int32_t>(std::strtol(text.c_str(), nullptr, 0));
    bytes.resize(4);
    std::memcpy(bytes.data(), &value, 4);
    int32_t before = 0;
    std::memcpy(&before, at, 4);
    *shown_before = std::format("{}", before);
  } else if (type == "byte") {
    bytes.push_back(static_cast<uint8_t>(std::strtol(text.c_str(), nullptr, 0)));
    *shown_before = std::format("{}", static_cast<int>(*at));
  }
  return bytes;
}

// What a peek or watch line reads, as text. Nothing is written to the game.
//   option <hash> <float|int|byte>     field <offset> <float|int|byte>     code "<pattern>" <offset> <count>
//   mem <rva> [* | +<offset>]... <count>   bytes behind a chain that starts at an address in the game's image:
//                                          * follows the pointer stored there, +<offset> moves on from it
inline std::string Peek(const std::string& line, const std::string& what, std::istringstream& words) {
  if (what == "option" || what == "field") {
    std::string where;
    std::string type;
    words >> where >> type;
    const auto number = static_cast<uint32_t>(std::strtoul(where.c_str(), nullptr, 0));
    const uint8_t* at = nullptr;
    if (what == "option") {
      if (!options_internal::searched) options_internal::FindRegistry();
      const auto it = options_internal::descriptors.find(number);
      if (it != options_internal::descriptors.end()) at = it->second + options_internal::kValueAt;
    } else if (settings::Source() != nullptr && number + 4u <= settings::kStructSize) {
      at = settings::Source() + number;
    }
    if (at == nullptr || !Readable(at, 4)) return "not found";
    std::string shown;
    Value(type, "0", &shown, at);
    return shown.empty() ? "type not understood" : shown;
  }
  const uint8_t* at = nullptr;
  size_t count = 0;
  if (what == "code") {
    const size_t open = line.find('"');
    const size_t close = line.find('"', open + 1);
    if (open == std::string::npos || close == std::string::npos) return "not understood";
    std::istringstream rest(line.substr(close + 1));
    std::string offset_text;
    rest >> offset_text >> count;
    const uint8_t* site = FindUnique("console", line.substr(open + 1, close - open - 1).c_str());
    if (site == nullptr) return "pattern not found once";
    at = site + std::strtoul(offset_text.c_str(), nullptr, 0);
  } else if (what == "mem") {
    std::vector<std::string> steps;
    for (std::string step; words >> step;) steps.push_back(step);
    if (steps.size() < 2) return "not understood";
    count = std::strtoul(steps.back().c_str(), nullptr, 0);
    steps.pop_back();
    at = GameImage().base + std::strtoull(steps.front().c_str(), nullptr, 0);
    for (size_t i = 1; i < steps.size(); ++i) {
      if (steps[i] == "*") {
        if (!Readable(at, sizeof(at))) return std::format("step {}: cannot be read", i);
        std::memcpy(&at, at, sizeof(at));
      } else {
        at += std::strtoll(steps[i].c_str(), nullptr, 0);
      }
    }
  } else {
    return "not understood";
  }
  count = (std::min<size_t>)(count == 0 ? 16 : count, 256);
  if (!Readable(at, count)) return "cannot be read";
  std::string shown;
  for (size_t i = 0; i < count; ++i) shown += std::format("{:02X}{}", at[i], (i % 8) == 7 ? "  " : " ");
  return shown;
}

// False when the line has to wait for the renderer settings.
inline bool Apply(const std::string& line) {
  std::istringstream words(line);
  std::string kind;
  words >> kind;
  if (kind.empty() || kind[0] == '#') return true;
  if (kind == "peek" || kind == "watch") {
    std::string what;
    words >> what;
    if (what == "field" && settings::Source() == nullptr) return false;
    const std::string shown = Peek(line, what, words);
    Log(std::format("console: {} = {}", line, shown));
    if (kind == "watch") watches.push_back({line, shown});
    return true;
  }
  if (kind == "option" || kind == "field") {
    std::string where;
    std::string type;
    std::string text;
    words >> where >> type >> text;
    const auto number = static_cast<uint32_t>(std::strtoul(where.c_str(), nullptr, 0));
    uint8_t* at = nullptr;
    if (kind == "option") {
      if (!options_internal::searched) options_internal::FindRegistry();
      const auto it = options_internal::descriptors.find(number);
      if (it != options_internal::descriptors.end()) at = it->second + options_internal::kValueAt;
    } else {
      uint8_t* source = settings::Source();
      if (source == nullptr) return false;
      if (number + 4u <= settings::kStructSize) at = source + number;
    }
    std::string before;
    const std::vector<uint8_t> bytes = at == nullptr ? std::vector<uint8_t>() : Value(type, text, &before, at);
    if (bytes.empty()) {
      Log("console: not understood or not found: " + line);
      return true;
    }
    Write(at, bytes, false, line);
    Log(std::format("console: {} (was {})", line, before));
    return true;
  }
  if (kind == "code") {
    const size_t open = line.find('"');
    const size_t close = line.find('"', open + 1);
    if (open == std::string::npos || close == std::string::npos) {
      Log("console: not understood: " + line);
      return true;
    }
    const std::string pattern = line.substr(open + 1, close - open - 1);
    std::istringstream rest(line.substr(close + 1));
    std::string offset_text;
    rest >> offset_text;
    std::vector<uint8_t> bytes;
    for (std::string byte; rest >> byte;) bytes.push_back(static_cast<uint8_t>(std::strtoul(byte.c_str(), nullptr, 16)));
    uint8_t* site = FindUnique("console", pattern.c_str());
    const auto offset = static_cast<size_t>(std::strtoul(offset_text.c_str(), nullptr, 0));
    if (site == nullptr || bytes.empty() || !InCode(site + offset, bytes.size())) {
      Log("console: pattern not found once, or nothing to write: " + line);
      return true;
    }
    std::string before;
    for (size_t i = 0; i < bytes.size(); ++i) before += std::format("{:02X} ", site[offset + i]);
    Write(site + offset, bytes, true, line);
    Log(std::format("console: {} (was {})", line, before));
    return true;
  }
  Log("console: not understood: " + line);
  return true;
}

}  // namespace internal

// A second file, renodx-engine-launch.txt, for what the game reads only while it starts (the sizes it gives its
// buffers): read once when the graphics device is made, before the game creates them. Option and code lines only;
// the renderer settings do not exist yet. Its changes stay for the whole run and go back when the add-on unloads.
inline void Launch() {
  std::wstring path = internal::Path();
  path.replace(path.size() - 4, 4, L"-launch.txt");
  std::ifstream file(path);
  if (!file) return;
  std::vector<internal::Applied> live;
  live.swap(internal::applied);
  int lines = 0;
  for (std::string line; std::getline(file, line);) {
    while (!line.empty() && (line.back() == '\r' || line.back() == ' ')) line.pop_back();
    if (line.empty() || line[0] == '#') continue;
    if (line.rfind("field", 0) == 0) {
      Log("console: launch file: a field line cannot be applied at launch: " + line);
      continue;
    }
    internal::Apply(line);
    ++lines;
  }
  Log(std::format("console: launch file: {} line(s), {} change(s) written", lines, internal::applied.size()));
  internal::launched.swap(internal::applied);
  internal::applied.swap(live);
  // The list of options was read early here; the rows look again at their first tick, when the game has
  // registered all of them.
  options_internal::searched = false;
  options_internal::descriptors.clear();
}

// Everything the file changed goes back, newest first, where it still holds what was written.
inline void Undo() {
  int count = 0;
  for (auto it = internal::applied.rbegin(); it != internal::applied.rend(); ++it) {
    const bool ours = it->code ? InCode(it->at, it->written.size()) : Readable(it->at, it->written.size());
    if (ours && std::memcmp(it->at, it->written.data(), it->written.size()) == 0 && internal::Poke(it->at, it->before, it->code)) ++count;
  }
  if (!internal::applied.empty()) Log(std::format("console: {} of {} changes put back", count, internal::applied.size()));
  internal::applied.clear();
  internal::waiting.clear();
  internal::watches.clear();
}

// At unload: what the launch file changed goes back too.
inline void UndoLaunch() {
  internal::applied.insert(internal::applied.begin(), internal::launched.begin(), internal::launched.end());
  internal::launched.clear();
  Undo();
}

// Once per present.
inline void Tick(bool game_values) {
  const ULONGLONG now = GetTickCount64();
  if (now - internal::last_poll < 1000u) return;
  internal::last_poll = now;
  WIN32_FILE_ATTRIBUTE_DATA info = {};
  const bool there = !game_values && GetFileAttributesExW(internal::Path().c_str(), GetFileExInfoStandard, &info) != 0;
  const bool changed = there != internal::seen_any || (there && CompareFileTime(&info.ftLastWriteTime, &internal::seen) != 0);
  if (changed) {
    Undo();
    internal::seen_any = there;
    internal::seen = info.ftLastWriteTime;
    if (there) {
      std::ifstream file(internal::Path());
      for (std::string line; std::getline(file, line);) {
        while (!line.empty() && (line.back() == '\r' || line.back() == ' ')) line.pop_back();
        if (!line.empty()) internal::waiting.push_back(line);
      }
    }
  }
  // A watch line is read again once a second and logged when what it shows has changed.
  for (auto& [line, last] : internal::watches) {
    std::istringstream words(line);
    std::string kind;
    std::string what;
    words >> kind >> what;
    const std::string shown = internal::Peek(line, what, words);
    if (shown == last) continue;
    last = shown;
    Log(std::format("console: {} = {}", line, shown));
  }
  if (internal::waiting.empty()) return;
  std::vector<std::string> still;
  for (const std::string& line : internal::waiting) {
    if (!internal::Apply(line)) still.push_back(line);
  }
  internal::waiting = still;
}

}  // namespace renodx::games::crimsondesert::engine::console

#endif  // SRC_GAMES_CRIMSONDESERT_ENGINE_CONSOLE_HPP_
