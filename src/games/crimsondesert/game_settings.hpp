/*
 * Copyright (C) 2026 RenoDX contributors
 * SPDX-License-Identifier: MIT
 */

// The game's own graphics settings, for the support report and the debug log.
//
// Crimson Desert keeps them in
//   %LOCALAPPDATA%\Pearl Abyss\CD\save\user_engine_option_save.xml
// as plain XML, next to the per-account save folders (which are encrypted and not read). The game
// writes into it only what the player has set; everything else comes from the template each part
// names (the graphics part names its quality preset, "Cinematic.engineoptiongraphics"). So:
//   - a graphics setting in the file was changed from that preset;
//   - an on/off setting in the file with no value is Off (the game's templates give these none);
//   - anything else the file leaves out is at the game's default, which is not in the file.
//
// Read: the video, resolution and graphics parts. Left out: controls, audio, language, camera and
// interface options, and the file's own path. The file holds no account or name.
//
// Stands alone (Windows and the standard library only). Describe() works on a string, so it can be
// tried offline on a copy of the file. Reading the file never throws and never fails the caller:
// a missing or unreadable file gives one line that says so.

#pragma once

#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#include <windows.h>

#include <cstdint>
#include <cstdio>
#include <cstring>
#include <string>
#include <string_view>
#include <vector>

namespace game_settings {

// One option as the file has it.
struct Option {
  std::string name;    // "_enableHDR"
  std::string kind;    // the element: "OptionBool", "EnumSelectQualityLevel", ...
  std::string value;   // _value or _select, decoded; empty when the file gives none
  bool has_value = false;
  char part = 0;       // 'V' video, 'R' resolution, 'G' graphics
};

struct Parsed {
  bool found_root = false;
  std::string preset;          // _selectPreset on the root ("Custom", "Ultra", ...)
  std::string graphics_base;   // the graphics template's preset ("Cinematic")
  std::vector<Option> options;
};

namespace internal {

inline std::string Decode(std::string_view text) {
  std::string out;
  out.reserve(text.size());
  for (size_t i = 0; i < text.size(); ++i) {
    if (text[i] != '&') {
      out += text[i];
      continue;
    }
    struct Entity {
      std::string_view code;
      char ch;
    };
    static constexpr Entity kEntities[] = {{"&amp;", '&'}, {"&lt;", '<'}, {"&gt;", '>'}, {"&quot;", '"'}, {"&apos;", '\''}};
    bool done = false;
    for (const Entity& entity : kEntities) {
      if (text.substr(i, entity.code.size()) == entity.code) {
        out += entity.ch;
        i += entity.code.size() - 1;
        done = true;
        break;
      }
    }
    if (!done) out += '&';
  }
  return out;
}

// The value of attribute `name` in a tag's attribute text, decoded.
inline bool Attribute(std::string_view attributes, std::string_view name, std::string* out) {
  size_t at = 0;
  while ((at = attributes.find(name, at)) != std::string_view::npos) {
    const bool starts = at == 0 || attributes[at - 1] == ' ' || attributes[at - 1] == '\t'
                        || attributes[at - 1] == '\n' || attributes[at - 1] == '\r';
    const size_t eq = at + name.size();
    if (starts && eq + 1 < attributes.size() && attributes[eq] == '=' && (attributes[eq + 1] == '"' || attributes[eq + 1] == '\'')) {
      const char quote = attributes[eq + 1];
      const size_t end = attributes.find(quote, eq + 2);
      if (end == std::string_view::npos) return false;
      *out = Decode(attributes.substr(eq + 2, end - eq - 2));
      return true;
    }
    at = eq;
  }
  return false;
}

inline bool StartsWith(std::string_view text, std::string_view prefix) {
  return text.substr(0, prefix.size()) == prefix;
}

// "/OS_M_Windows::Cinematic.engineoptiongraphics" -> "Cinematic".
inline std::string TemplateName(const std::string& path) {
  const size_t colons = path.rfind("::");
  const size_t begin = colons == std::string::npos ? 0 : colons + 2;
  const size_t dot = path.find('.', begin);
  return path.substr(begin, dot == std::string::npos ? std::string::npos : dot - begin);
}

}  // namespace internal

// Every option element of the video, resolution and graphics parts.
inline Parsed Parse(std::string_view xml) {
  using namespace internal;
  Parsed parsed;
  char part = 0;
  size_t at = 0;
  while ((at = xml.find('<', at)) != std::string_view::npos) {
    ++at;
    if (at >= xml.size()) break;
    const char first = xml[at];
    if (first == '/' || first == '?' || first == '!') continue;
    // The tag ends at the first '>' outside quotes.
    size_t end = at;
    char quote = 0;
    for (; end < xml.size(); ++end) {
      const char c = xml[end];
      if (quote != 0) {
        if (c == quote) quote = 0;
      } else if (c == '"' || c == '\'') {
        quote = c;
      } else if (c == '>') {
        break;
      }
    }
    if (end >= xml.size()) break;
    const std::string_view tag_text = xml.substr(at, end - at);
    at = end + 1;
    size_t name_end = 0;
    while (name_end < tag_text.size() && tag_text[name_end] != ' ' && tag_text[name_end] != '\t' && tag_text[name_end] != '\n'
           && tag_text[name_end] != '\r' && tag_text[name_end] != '/') {
      ++name_end;
    }
    const std::string_view tag = tag_text.substr(0, name_end);
    const std::string_view attributes = tag_text.substr(name_end);

    if (tag == "EngineOptionSave") {
      parsed.found_root = true;
      Attribute(attributes, "_selectPreset", &parsed.preset);
      continue;
    }
    if (StartsWith(tag, "EngineOption")) {
      if (tag == "EngineOptionVideo") {
        part = 'V';
      } else if (tag == "EngineOptionResolution") {
        part = 'R';
      } else if (tag == "EngineOptionGraphics") {
        part = 'G';
        std::string path;
        if (Attribute(attributes, "Template", &path)) parsed.graphics_base = TemplateName(path);
      } else if (tag != "EngineOption") {
        part = 0;   // controls, audio, language, version
      }
      continue;
    }
    if (part == 0 || tag == "Vector") continue;
    Option option;
    if (!Attribute(attributes, "Name", &option.name)) continue;   // list entries inside an option
    option.kind = std::string(tag);
    option.part = part;
    option.has_value = Attribute(attributes, "_value", &option.value) || Attribute(attributes, "_select", &option.value);
    parsed.options.push_back(std::move(option));
  }
  return parsed;
}

namespace internal {

inline const Option* Find(const Parsed& parsed, std::string_view name) {
  for (const Option& option : parsed.options) {
    if (option.name == name) return &option;
  }
  return nullptr;
}

inline bool IsBool(const Option& option) {
  return option.kind == "OptionBool";
}

// "True" -> "On", "False" -> "Off"; an on/off setting with no value is Off.
inline std::string Value(const Option& option) {
  if (IsBool(option)) return (option.has_value && option.value == "True") ? "On" : "Off";
  if (!option.has_value) return "default";
  if (option.value == "True") return "On";
  if (option.value == "False") return "Off";
  return option.value;
}

inline bool IsOn(const Parsed& parsed, std::string_view name) {
  const Option* option = Find(parsed, name);
  return option != nullptr && option->has_value && option->value == "True";
}

struct Label {
  std::string_view name;
  std::string_view label;   // empty: not reported
};

// Graphics settings, in the menu's order. Changes from the preset are listed in this order, then any
// the list does not know, in the file's order.
inline constexpr Label kGraphics[] = {
    {"_modelQualityLevelSelect", "Model quality"},
    {"_displacementScale", "Displacement"},
    {"_enableParallaxOcclusionMapping", "Parallax occlusion"},
    {"_textureQualityLevelSelect", "Texture quality"},
    {"_shadowQualityLevelSelect", "Shadow quality"},
    {"_enableRaytracing", "Ray tracing"},
    {"_enableEnhancedRaytracing", "Enhanced ray tracing"},
    {"_enableRaytracedDirectionalLightShadows", "Ray traced sun shadows"},
    {"_lightingQualityLevelSelect", "Lighting quality"},
    {"_reflectionQualityLevelSelect", "Reflection quality"},
    {"_enableAdvancedWeatherEffect", "Advanced weather effects"},
    {"_waterQualityLevelSelect", "Water quality"},
    {"_foliageDensityLevelSelect", "Foliage density"},
    {"_enableSmallScaleAutoplacement", "Extra ground detail"},
    {"_volumetricFogQualityLevelSelect", "Volumetric fog quality"},
    {"_effectQualityLevelSelect", "Effect quality"},
    {"_simulationQualityLevelSelect", "Simulation quality"},
    {"_postProcessingQualityLevelSelect", "Post processing quality"},
    {"_frameRateLimit", "Frame rate limit"},
};

// Video and resolution settings that have a line of their own (empty label), the other ones that
// matter for how the game looks, and the ones left out (camera, interface, console only).
inline constexpr Label kOther[] = {
    // Lines of their own.
    {"_enableFrameGeneration", ""},
    {"_frameGenerationModeSelect", ""},
    {"_numFramesToGenerate", ""},
    {"_dynamicMultiFrameGeneration", ""},
    {"_enableRayReconstruction", ""},
    {"_enableNvidiaReflex", ""},
    {"_enableVsync", ""},
    {"_enableHDR", ""},
    {"_peakLuminance", ""},
    {"_display", ""},
    {"_displayType", ""},
    {"_viewportSize", ""},
    {"_upscaleModeSelect", ""},
    {"_upscaleResolution", ""},
    // Listed under "Other" when set.
    {"_enableHDR10PlusGaming", "HDR10+"},
    {"_exposure", "Exposure"},
    {"_brightness", "Brightness"},
    {"_contrast", "Contrast"},
    {"_gammaCorrection", "Gamma"},
    {"_uiLuminance", "Interface brightness"},
    {"_enableNightColorToneAdjustment", "Night color adjustment"},
    {"_screenBlurScale", "Screen blur"},
    {"_sharpen", "Sharpening"},
    {"_enableDepthOfField", "Depth of field"},
    {"_chromaticAberration", "Chromatic aberration"},
    {"_particleQuantity", "Particle amount"},
    {"_cameraFovRate", "Field of view"},
    {"_photoSensitiveMode", "Photosensitivity mode"},
    {"_colorBlindMode", "Color blind mode"},
    // Not reported.
    {"_isLinkZoomDistanceRateWithFov", ""},
    {"_cameraShakeScale", ""},
    {"_cameraZoomDistanceRate", ""},
    {"_cameraUpOffsetRate", ""},
    {"_cameraRightOffsetRate", ""},
    {"_enableCameraFollowYawPitch", ""},
    {"_enableCameraOffsetByVelocity", ""},
    {"_uiScale", ""},
    {"_uiHudScale", ""},
    {"_uiMinFontSize", ""},
    {"_uiSubTitleScaleType", ""},
    {"_uiUseSubTitle", ""},
    {"_isAllowBlood", ""},
    {"_enableHighFrameRate", ""},
    {"_fixed4KOutput", ""},
    {"_pssrSharpness", ""},
    {"_maximumRenderTargetSizeOrNone", ""},
    {"_fixUpscaleMode", ""},
};

template <size_t N>
inline const Label* LabelOf(const Label (&labels)[N], std::string_view name) {
  for (const Label& label : labels) {
    if (label.name == name) return &label;
  }
  return nullptr;
}

// A name the lists do not know, in words: "_enableNightColorToneAdjustment" -> "Night color tone
// adjustment". So a setting a later patch adds still shows.
inline std::string Words(std::string_view name) {
  if (StartsWith(name, "_")) name.remove_prefix(1);
  if (StartsWith(name, "enable") && name.size() > 6) name.remove_prefix(6);
  else if (StartsWith(name, "is") && name.size() > 2 && name[2] >= 'A' && name[2] <= 'Z') name.remove_prefix(2);
  constexpr std::string_view kSuffixes[] = {"LevelSelect", "Select"};
  for (std::string_view suffix : kSuffixes) {
    if (name.size() > suffix.size() && name.substr(name.size() - suffix.size()) == suffix) {
      name.remove_suffix(suffix.size());
      break;
    }
  }
  std::string out;
  for (size_t i = 0; i < name.size(); ++i) {
    char c = name[i];
    const bool upper = c >= 'A' && c <= 'Z';
    if (upper && i > 0) out += ' ';
    if (upper && i > 0) c = static_cast<char>(c - 'A' + 'a');
    if (!upper && i == 0 && c >= 'a' && c <= 'z') c = static_cast<char>(c - 'a' + 'A');
    out += c;
  }
  return out;
}

// "67%" -> "Quality (67%)"; "AA" -> "Native AA".
inline std::string UpscaleMode(const std::string& select) {
  if (select == "AA") return "Native AA";
  if (select == "67%") return "Quality (67%)";
  if (select == "59%") return "Balanced (59%)";
  if (select == "50%") return "Performance (50%)";
  if (select == "33%") return "Ultra Performance (33%)";
  return select;
}

inline std::string DisplayMode(const std::string& select) {
  if (select == "FullScreen") return "Fullscreen";
  if (select == "Borderless") return "Borderless window";
  return select;
}

inline void Join(std::string* list, const std::string& item) {
  if (!list->empty()) *list += ", ";
  *list += item;
}

}  // namespace internal

// The block for a report: a heading line, then one "  Label: value" line per setting. `saved` goes in
// the heading when not empty (when the game last wrote the file).
inline std::string Describe(std::string_view xml, const std::string& saved = {}) {
  using namespace internal;
  const Parsed parsed = Parse(xml);
  std::string out = "Game settings";
  if (!saved.empty()) out += " (saved " + saved + ")";
  if (!parsed.found_root) return out + ": not in the expected form\n";
  out += ":\n";
  const auto line = [&out](std::string_view label, const std::string& value) {
    out += "  ";
    out += label;
    out += ": ";
    out += value;
    out += '\n';
  };

  // Screen.
  if (const Option* display = Find(parsed, "_displayType"); display != nullptr && display->has_value) {
    line("Display mode", DisplayMode(display->value));
  } else {
    line("Display mode", "default");
  }
  if (const Option* size = Find(parsed, "_viewportSize"); size != nullptr && size->has_value) {
    std::string text = size->value;
    for (char& c : text) {
      if (c == ' ') c = 'x';
    }
    line("Resolution", text);
  }
  if (const Option* monitor = Find(parsed, "_display"); monitor != nullptr && monitor->has_value) line("Monitor", monitor->value);

  // Upscaler, frame generation and the NVIDIA options.
  {
    const Option* upscaler = Find(parsed, "_upscaleModeSelect");
    const Option* mode = Find(parsed, "_upscaleResolution");
    std::string text = upscaler == nullptr || !upscaler->has_value ? "default"
                       : upscaler->value == "None"                 ? "Off"
                                                                   : upscaler->value;
    if (mode != nullptr && mode->has_value && mode->value != "Off" && text != "Off") text += ", " + UpscaleMode(mode->value);
    line("Upscaler", text);
  }
  // Since 2.05 frame generation is a choice of kind, "None" (the default) when off. The older
  // _enableFrameGeneration switch stays in the file without a value and no longer decides it.
  if (const Option* kind = Find(parsed, "_frameGenerationModeSelect"); kind != nullptr && kind->has_value && kind->value != "None") {
    std::string details = kind->value;
    if (const Option* frames = Find(parsed, "_numFramesToGenerate"); frames != nullptr && frames->has_value) Join(&details, frames->value + "x");
    if (IsOn(parsed, "_dynamicMultiFrameGeneration")) Join(&details, "dynamic");
    line("Frame generation", "On (" + details + ")");
  } else {
    line("Frame generation", "Off");
  }
  line("Ray reconstruction", IsOn(parsed, "_enableRayReconstruction") ? "On" : "Off");
  line("NVIDIA Reflex", IsOn(parsed, "_enableNvidiaReflex") ? "On" : "Off");
  if (const Option* vsync = Find(parsed, "_enableVsync"); vsync != nullptr) {
    line("V-sync", Value(*vsync));
  } else {
    line("V-sync", "default");
  }

  // HDR.
  if (IsOn(parsed, "_enableHDR")) {
    const Option* peak = Find(parsed, "_peakLuminance");
    line("HDR", peak != nullptr && peak->has_value ? "On, peak brightness " + peak->value + " nits" : "On");
  } else {
    line("HDR", "Off");
  }

  // Graphics preset and what was changed from it.
  {
    std::string preset = parsed.preset.empty() ? "default" : parsed.preset;
    if (!parsed.graphics_base.empty() && parsed.graphics_base != parsed.preset) preset += " (from " + parsed.graphics_base + ")";
    line("Quality preset", preset);
    std::string changed;
    for (const Label& label : kGraphics) {
      for (const Option& option : parsed.options) {
        if (option.part == 'G' && option.name == label.name) Join(&changed, std::string(label.label) + " " + Value(option));
      }
    }
    for (const Option& option : parsed.options) {
      if (option.part == 'G' && LabelOf(kGraphics, option.name) == nullptr) Join(&changed, Words(option.name) + " " + Value(option));
    }
    if (!changed.empty()) line("Changed from the preset", changed);
  }

  // Other video settings the player set, known ones by name, new ones in words.
  {
    std::string other;
    for (const Option& option : parsed.options) {
      if (option.part == 'G') continue;
      const Label* label = LabelOf(kOther, option.name);
      if (label != nullptr && label->label.empty()) continue;
      if (!IsBool(option) && !option.has_value) continue;
      Join(&other, (label != nullptr ? std::string(label->label) : Words(option.name)) + " " + Value(option));
    }
    if (!other.empty()) line("Other", other);
  }
  return out;
}

// %LOCALAPPDATA%\Pearl Abyss\CD\save\user_engine_option_save.xml, or L"".
inline std::wstring FilePath() {
  wchar_t base[MAX_PATH];
  const DWORD n = GetEnvironmentVariableW(L"LOCALAPPDATA", base, MAX_PATH);
  if (n == 0 || n >= MAX_PATH) return {};
  return std::wstring(base) + L"\\Pearl Abyss\\CD\\save\\user_engine_option_save.xml";
}

// When the game last wrote the file (0 when there is none). One file query.
inline uint64_t WriteTime() {
  const std::wstring path = FilePath();
  WIN32_FILE_ATTRIBUTE_DATA data = {};
  if (path.empty() || GetFileAttributesExW(path.c_str(), GetFileExInfoStandard, &data) == FALSE) return 0;
  return (static_cast<uint64_t>(data.ftLastWriteTime.dwHighDateTime) << 32) | data.ftLastWriteTime.dwLowDateTime;
}

// The block for the file on this PC. Never fails: a missing or unreadable file gives one line.
inline std::string Block() {
  const std::wstring path = FilePath();
  if (path.empty()) return "Game settings: not found\n";
  HANDLE file = CreateFileW(path.c_str(), GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE, nullptr,
                            OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, nullptr);
  if (file == INVALID_HANDLE_VALUE) {
    const DWORD error = GetLastError();
    return (error == ERROR_FILE_NOT_FOUND || error == ERROR_PATH_NOT_FOUND)
               ? "Game settings: not found (the game writes them once its options are changed)\n"
               : "Game settings: could not be read\n";
  }
  std::string text;
  std::string saved;
  LARGE_INTEGER size = {};
  FILETIME written = {};
  if (GetFileSizeEx(file, &size) != FALSE && size.QuadPart > 0 && size.QuadPart <= (1 << 20)) {
    text.resize(static_cast<size_t>(size.QuadPart));
    DWORD read = 0;
    if (ReadFile(file, text.data(), static_cast<DWORD>(text.size()), &read, nullptr) == FALSE) read = 0;
    text.resize(read);
  }
  if (GetFileTime(file, nullptr, nullptr, &written) != FALSE) {
    FILETIME local_time = {};
    SYSTEMTIME local = {};
    if (FileTimeToLocalFileTime(&written, &local_time) != FALSE && FileTimeToSystemTime(&local_time, &local) != FALSE) {
      char stamp[32];
      std::snprintf(stamp, sizeof(stamp), "%04u-%02u-%02u %02u:%02u", local.wYear, local.wMonth, local.wDay, local.wHour,
                    local.wMinute);
      saved = stamp;
    }
  }
  CloseHandle(file);
  if (text.empty()) return "Game settings: could not be read\n";
  return Describe(text, saved);
}

}  // namespace game_settings
