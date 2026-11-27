# engine

Everything this add-on changes in the game itself. Shader replacements stay in the other folders.

A picture feature usually has two halves:

- **Engine side (CPU):** what exists and how much of it. Which bodies are ray traced, how far objects stay loaded, how many things the game handles per frame.
- **Shader side (GPU):** how that is drawn. How far rays may hit, which shadow term a pixel reads, how a contact shadow is marched.

Change the half that limits the result. When both do, one menu row switches both together. Do not push one half to make up for the other.

## Files

| File | What it holds |
|---|---|
| `memory.hpp` | The only code that writes game code and game constants. `FindUnique`, `CodePatch`, `Constant`, `EntryWrap`, the list of points, `Report`, `StatusLines`, `RestoreAll`. |
| `options.hpp` | `Option<T>`: one of the game's registered options, found by its hash. |
| `settings.hpp` | `Field<T>`: one field of the game's renderer settings (which passes run, with which variants), by name. |
| `engine.hpp` | `Tick` once per present, `Unload`. The add-on calls only these. Holds the switch for the development tools. |
| `shadows.hpp` | The engine half of the shadow rows: character shadow distance and count, the flash fix, the reach of the per-frame sun shadow maps, what the micro shadows need from the game's settings. |
| `performance.hpp` | Rows of the Performance section that are renderer settings of the game's own: Sun Shadow Map Passes (one field). |
| `mip_bias.hpp` | Texture Sharpness: the game's own DLSS limit on the material samplers' mip bias (one option); the bias global for the status lines. |
| `culling.hpp` | What the game leaves undrawn: the Distant Terrain Flash Fix (one renderer setting). |
| `world.hpp` | Development tools: rows for the game's detail distance options. |
| `console.hpp` | Development tools: `renodx-engine.txt` next to the game's exe, read again when it changes. Try an option, a settings field or code bytes while the game runs. |
| `live.hpp`, `live/` | Development tools: a small test module (`live/module.cpp`, built by `live/build.ps1`) that the add-on reloads while the game runs. |
| `launch.hpp` | Development tools: game options the game reads once while it starts, written when the graphics device is made from a hidden row saved before the launch. First use: the scale of the game's animated mesh buffers. |
| `probe.hpp` | Development tools: reads the game's own numbers on its ray traced bodies (count, class, distance, detail level, size, left unskinned) and on its distance field shape list (how full its fixed buffers are). |
| `check_points.py` | Checks every declared point against an exe file. Run it on patch day. |

## Points

Every place touched is a point: one line of declaration, found once, checked against what the game ships, put back when the row is Off and when the add-on unloads.

```cpp
// A game option: name for the log, hash, the default the game ships.
inline Option<float> range_class1("character range, class 1", 0xCC179737u, 20.0f);

// A few bytes of code: name, pattern that matches once, offset of the bytes, the bytes the game ships.
inline constexpr char kWalkPattern[] = "C6 40 70 01 48 8B 8F ?? ?? ?? ?? 83 39 01 ...";
inline CodePatch skin_while_rebuilding("flash fix, rule 1", kWalkPattern, 0x1A, {0x7C});

// A number in the game's read-only data with one reader: name, pattern of the reading instruction, where its
// relative address sits in the pattern, bytes behind that address, the value the game ships.
inline constexpr char kSunMapReachPattern[] = "48 8B 05 ?? ?? ?? ?? 48 89 85 70 01 00 00 ...";
inline Constant<float> sun_map_reach("sun shadow map reach", kSunMapReachPattern, 3, 4, 30.0f);

// A game function passed through one of ours: name, pattern inside it, the bytes it starts with.
inline EntryWrap walk("probe, body walk", kWalkPattern, {0x4C, 0x89, 0x44, 0x24, 0x18, ...});
```

Keep each declaration on one line in these forms: `check_points.py` reads them.

Which kind to use, in this order:

1. **Option.** The game reads it live, nothing in code changes, and a wrong value is undone by writing the old one. Most limits and distances are options.
2. **Field.** A renderer setting: a pass on or off, a quality variant, a culling distance. Written the way the game's own debug keys write it. Not for fields whose change handler rebuilds resources.
3. **Constant.** A number the game computes with that sits in its read-only data and has one reader. Nothing in code changes. Not for a number other code shares: change that at the one instruction, with a CodePatch.
4. **CodePatch.** For a limit that is a constant in code or a rule that is a branch. Change the fewest bytes that change the one decision.
5. **EntryWrap.** For reading what the game does (a probe), or when one function's result must change. Not for building a pipeline of our own beside the game's.

## Rules

- Engine code is only the first section, executable and not writable (named `.xpdata` in 2.05 and `.srdata` in 2.06; names change with every build, so the code never goes by name). The other executable sections belong to the game's copy protection: never read, never written, never worked around. If a change trips an integrity check, stop and report it.
- A constant is only written in the game's read-only data, the second section (neither executable nor writable), and only through a `Constant` point.
- No fixed addresses. A pattern must match exactly once; put `??` over addresses, displacements and over the bytes our own patch changes.
- An option is used only when its stored default is the one declared. A code place is written only when it holds the game's bytes or the ones we wrote last.
- The game's options are shared ground: other tools write them too. A row at vanilla writes nothing. A row that asks for a value writes it when it first asks and again after the game has put its own default back; when any other value turns up, it stops until the row asks for something new (`Option::Yielded`, shown under the row). A row going back to vanilla writes the game's default once, so whatever sets the option next starts from the game's number.
- A number the game reads only while it starts (a table size) is written when the graphics device is made, from the row as it was saved before the launch (`shadows::ApplyAtLaunch`). The row's text says it takes a restart, and a note under it says when the running game does not match it.
- Every row defaults to the game's behaviour. The Off profile runs the game's values.
- A row whose points are missing on this game version is greyed out. Nothing else changes.

## Adding a change

1. **Ask what limits the picture.** Measure first: a probe that reads the game's numbers, or a frozen frame.
2. **Find the lever offline.** Static reading of an exe snapshot in the reverse engineering workbench. Write down the function, what was confirmed in code and what is a guess.
3. **Declare the point** and run `check_points.py --exe <snapshot>`.
4. **Add a hidden dev row** that writes it, and prove the effect by numbers (see `probe.hpp`), then by a frozen picture switched in place.
5. **Decide the shader half.** If the engine now provides more than the shaders draw, change the shaders too and put both under one row.
6. **Make the row:** short tooltip, the game's value as default, available only when its points are.
7. **Measure the cost** at the top of the row's range and cap what does not pay.
8. **Remove the dev row** when the feature is final.

## Development tools

`RENODX_CRIMSONDESERT_DEV_TOOLS` in `engine.hpp` is 0 in what goes to players. Set it to 1 for a test build: that adds the hidden rows (written through `renodx-control.txt`, never shown in the menu), the probe and the row that writes one renderer settings field by offset. The probe line in ReShade.log is the proof a change needs before a picture is taken: it is how the character rows were measured.

Try a new lever without a build or a restart: with a test build running, write `renodx-engine.txt` next to the game's exe.

```text
option 0x0CB4D35F float 150
field  0x43 byte 0
code   "81 F9 ?? ?? ?? ?? 0F 87 ?? ?? ?? ?? 80 7D 77 00" 2 00 00 02 00
```

`peek` and `watch` lines read instead of write: an option, a settings field, bytes of code at a pattern, or memory behind a chain of pointers that starts in the game's image. `watch` logs again whenever the value changes.

```text
watch option 0x251F0577 int
peek  mem 0x0724B888 * +0x20 * 64
```

New test code without a relaunch: `live/module.cpp` is built into `renodx-engine-live.dll` by `live/build.ps1 -Install` in a few seconds. A test build of the add-on loads it, calls it once per present, and loads it again whenever the file changes (`live.hpp`). It can declare points of its own; they are put back before the module is swapped. What proves itself there moves into a header of this folder; the committed `module.cpp` is an empty frame.

A second file, `renodx-engine-launch.txt`, takes `option` and `code` lines for what the game reads only while it starts (the sizes it gives its buffers). It is read once when the graphics device is made, so each trial is one relaunch and no build.

The live file is read again whenever it changes. What its previous version changed is put back first, and an empty or deleted file puts everything back. Do not use it on a value a menu row already writes: the row writes its own value back every frame. A restart is then only needed for new add-on code.

## Patch day

```powershell
python src\games\crimsondesert\engine\check_points.py --exe <copy of the new CrimsonDesert.exe>
```

A line that says FAIL names the point to look at again. The add-on makes the same checks when it starts and writes `engine: points: ...` to ReShade.log.

With Debug Logging on, every engine line also goes to the add-on's debug log, and each time that log starts it gets one line per point (found, changed, not found on this game version). A player's report then shows which rows could work.
