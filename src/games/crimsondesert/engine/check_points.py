"""check_points.py --exe <snapshot of CrimsonDesert.exe> [--engine <this folder>]

Patch-day check for the add-on's engine points. Reads the declarations in the *.hpp files of this folder and tests
each one against an exe FILE, without running the game:

  CodePatch   its pattern must match exactly once in the code section, and the bytes at pattern + offset must be
              the game bytes the declaration names; a patch of several bytes must not cross a 64-byte line (the
              game may run that instruction while it is written);
  Constant    its pattern must match once, and the address behind the pattern's relative address must lie in the
              read-only data (the second section) and hold the declared value. That the value has one reader is not
              checked here: establish it again by hand when the pattern or the address moves;
  EntryWrap   its pattern must match once, and the function that holds the match (from the exe's exception table)
              must start with the declared bytes;
  Option      the game must register an option with that hash, and the default its initializer stores must be the
              declared one;
  patterns that are only searched (the option registry) must match once.

Prints one line per point and a count. Exit code 0 when every point holds, 1 otherwise.

Rules (the same as the add-on's): only the first section, which must be executable read-only code, is searched for
patterns. Other executable sections belong to the game's copy protection and are not read. Give it a copy of the exe
(a snapshot kept outside the Steam folder); it refuses a path inside a Steam library.
"""
import argparse
import re
import struct
import sys
from pathlib import Path

ap = argparse.ArgumentParser()
ap.add_argument("--exe", required=True)
ap.add_argument("--engine", default=str(Path(__file__).resolve().parent))
args = ap.parse_args()

exe = Path(args.exe)
if "steamapps" in str(exe).lower():
    raise SystemExit("give a snapshot copy of the exe, not the file in the Steam library")
engine = Path(args.engine)
if not engine.is_dir():
    raise SystemExit("engine folder not found: pass --engine")

data = exe.read_bytes()
pe = struct.unpack_from("<I", data, 0x3C)[0]
if data[pe:pe + 4] != b"PE\0\0":
    raise SystemExit("not a PE file")
section_count = struct.unpack_from("<H", data, pe + 6)[0]
optional_size = struct.unpack_from("<H", data, pe + 20)[0]
optional = pe + 24
sections = []
for n in range(section_count):
    at = optional + optional_size + n * 40
    name = data[at:at + 8].rstrip(b"\0").decode("ascii", "replace")
    vsize, vaddr, rsize, raddr = struct.unpack_from("<4I", data, at + 8)
    flags = struct.unpack_from("<I", data, at + 36)[0]
    sections.append((name, vaddr, vsize, raddr, rsize, flags))
# Section names change with every game build (2.05 ".xpdata" / ".sxdata", 2.06 ".srdata" / ".sdata"), so the two
# sections are found by place and kind, as the add-on does: the first section is the game's code, executable and
# not writable; the second is its read-only data, neither executable nor writable.
EXECUTE, WRITE = 0x20000000, 0x80000000
if len(sections) < 2 or not sections[0][5] & EXECUTE or sections[0][5] & WRITE:
    raise SystemExit("first section %r is not executable read-only code: not the exe the add-on expects" % sections[0][0])
if sections[1][5] & (EXECUTE | WRITE):
    raise SystemExit("second section %r is not read-only data: not the exe the add-on expects" % sections[1][0])
data_name = sections[1][0]
sections = [s[:5] for s in sections]
code_name, code_rva, code_vsize, code_raw, code_rsize = sections[0]
code = data[code_raw:code_raw + min(code_vsize, code_rsize)]


def file_offset(rva):
    for name, vaddr, vsize, raddr, rsize in sections:
        if vaddr <= rva < vaddr + max(vsize, rsize):
            return raddr + (rva - vaddr) if rva - vaddr < rsize else None
    return None


# The exception table (data directory 3): sorted RUNTIME_FUNCTION records {begin, end, unwind}.
exc_rva, exc_size = struct.unpack_from("<2I", data, optional + 112 + 3 * 8)
exc_off = file_offset(exc_rva)
functions = []
if exc_off is not None:
    for i in range(exc_size // 12):
        begin, end, _ = struct.unpack_from("<3I", data, exc_off + i * 12)
        if begin:
            functions.append((begin, end))
functions.sort()


def function_of(rva):
    lo, hi = 0, len(functions) - 1
    while lo <= hi:
        mid = (lo + hi) // 2
        begin, end = functions[mid]
        if rva < begin:
            hi = mid - 1
        elif rva >= end:
            lo = mid + 1
        else:
            return begin, end
    return None


def find(pattern):
    """RVAs in the code section that match a text pattern ("AA BB ?? CC")."""
    parts = pattern.split()
    rx = b"".join(b"." if p in ("??", "?") else re.escape(bytes([int(p, 16)])) for p in parts)
    return [code_rva + m.start() for m in re.finditer(rx, code, re.S)]


def code_bytes(rva, count):
    at = rva - code_rva
    return code[at:at + count] if 0 <= at and at + count <= len(code) else b""


# ---- read the declarations
source = ""
for header in sorted(engine.glob("*.hpp")):
    source += header.read_text(encoding="utf-8") + "\n"
patterns = {}
for m in re.finditer(r"inline constexpr char (k\w+)\[\]\s*=\s*((?:\s*\"[^\"]*\")+)\s*;", source):
    patterns[m.group(1)] = "".join(re.findall(r'"([^"]*)"', m.group(2)))


def pattern_of(token):
    token = token.strip()
    if token.startswith('"'):
        return token.strip('"')
    token = token.split("::")[-1]
    if token not in patterns:
        raise SystemExit("pattern constant %s not found in the engine headers" % token)
    return patterns[token]


def byte_list(text):
    return bytes(int(v, 16) for v in re.findall(r"0x([0-9A-Fa-f]{1,2})", text))


results = []


def report(ok, kind, name, detail):
    results.append(ok)
    print("%-4s %-7s %-42s %s" % ("ok" if ok else "FAIL", kind, name, detail))


used = set()
for m in re.finditer(r"\bCodePatch\s+\w+\(\s*\"([^\"]+)\"\s*,\s*([\w:]+|\"[^\"]*\")\s*,\s*(0x[0-9A-Fa-f]+|\d+)\s*,\s*\{([^}]*)\}\s*\)", source):
    name, token, offset, game = m.group(1), m.group(2), int(m.group(3), 0), byte_list(m.group(4))
    pattern = pattern_of(token)
    used.add(pattern)
    hits = find(pattern)
    if len(hits) != 1:
        report(False, "code", name, "pattern matches %d times" % len(hits))
        continue
    there = code_bytes(hits[0] + offset, len(game))
    split = len(game) > 1 and (hits[0] + offset) % 64 + len(game) > 64
    report(there == game and not split, "code", name, "RVA 0x%08X, bytes %s%s%s" % (
        hits[0] + offset, there.hex(" "), "" if there == game else " (expected %s)" % game.hex(" "),
        " (crosses a 64-byte line: not written in one step)" if split else ""))

for m in re.finditer(r"\bEntryWrap\s+\w+\(\s*\"([^\"]+)\"\s*,\s*([\w:]+|\"[^\"]*\")\s*,\s*\{([^}]*)\}\s*\)", source):
    name, token, first = m.group(1), m.group(2), byte_list(m.group(3))
    pattern = pattern_of(token)
    used.add(pattern)
    hits = find(pattern)
    if len(hits) != 1:
        report(False, "wrap", name, "pattern matches %d times" % len(hits))
        continue
    function = function_of(hits[0])
    if function is None:
        report(False, "wrap", name, "no function holds RVA 0x%08X" % hits[0])
        continue
    there = code_bytes(function[0], len(first))
    report(there == first, "wrap", name, "function 0x%08X, starts %s%s" % (function[0], there.hex(" "), "" if there == first else " (expected %s)" % first.hex(" ")))

# ---- constants: Constant<T> name("...", pattern, where the rel32 sits, bytes behind its target, the game's value).
for m in re.finditer(r"\bConstant<\s*(\w+)\s*>\s+\w+\(\s*\"([^\"]+)\"\s*,\s*([\w:]+|\"[^\"]*\")\s*,\s*(0x[0-9A-Fa-f]+|\d+)\s*,\s*(0x[0-9A-Fa-f]+|\d+)\s*,\s*([-0-9.]+)f?\s*\)", source):
    ctype, name, token, rel_at, skip, default = m.group(1), m.group(2), m.group(3), int(m.group(4), 0), int(m.group(5), 0), m.group(6)
    pattern = pattern_of(token)
    used.add(pattern)
    hits = find(pattern)
    if len(hits) != 1:
        report(False, "const", name, "pattern matches %d times" % len(hits))
        continue
    target = hits[0] + rel_at + 4 + struct.unpack("<i", code_bytes(hits[0] + rel_at, 4))[0] + skip
    holder = next((s[0] for s in sections if s[1] <= target < s[1] + s[2]), None)
    at = file_offset(target)
    if holder != data_name or at is None:
        report(False, "const", name, "RVA 0x%08X is in %s, not in the read-only data %s" % (target, holder, data_name))
        continue
    if ctype == "float":
        stored, want = struct.unpack_from("<f", data, at)[0], float(default)
        same = abs(stored - want) < 1e-6
    else:
        stored, want = struct.unpack_from("<i", data, at)[0], int(float(default))
        same = stored == want
    report(same, "const", name, "RVA 0x%08X, value %s%s" % (target, stored, "" if same else " (expected %s)" % want))

# Patterns that are declared but belong to no patch (searched by code): must still match once.
for constant, pattern in patterns.items():
    if pattern in used:
        continue
    hits = find(pattern)
    report(len(hits) == 1, "pattern", constant, "matches %d time(s)%s" % (len(hits), ", RVA 0x%08X" % hits[0] if len(hits) == 1 else ""))

# ---- options: the game registers each in a static initializer: lea rcx,[descriptor] ... mov r8d,<hash> ... call
# the option constructor. The constructor is the function that holds the registry pattern.
options = re.findall(r"\bOption<\s*(\w+)\s*>\s+\w+\(\s*\"([^\"]+)\"\s*,\s*(0x[0-9A-Fa-f]+)u?\s*,\s*([-0-9.]+)f?\s*\)", source)
constructor = None
if "kRegistryPattern" in patterns:
    hits = find(patterns["kRegistryPattern"])
    if len(hits) == 1:
        function = function_of(hits[0])
        constructor = function[0] if function else None
if options and constructor is None:
    for _, name, _, _ in options:
        report(False, "option", name, "the option constructor was not found (registry pattern)")
elif options:
    wanted = {int(h, 0): (t, name, default) for t, name, h, default in options}
    found = {}
    for m in re.finditer(rb"\x41\xB8(....)", code, re.S):
        value = struct.unpack("<I", m.group(1))[0]
        if value not in wanted:
            continue
        # A call to the constructor within the next 48 bytes.
        at = m.start()
        for k in range(at + 6, min(at + 48, len(code) - 5)):
            if code[k] == 0xE8 and code_rva + k + 5 + struct.unpack_from("<i", code, k + 1)[0] == constructor:
                found.setdefault(value, []).append((at, k))
                break
    for value, (ctype, name, default) in wanted.items():
        sites = found.get(value, [])
        if len(sites) != 1:
            report(False, "option", name, "hash 0x%08X registered %d times" % (value, len(sites)))
            continue
        at, call = sites[0]
        # The descriptor: the last lea rcx,[rip+d] before the call. Its default is stored at descriptor + 0x3C by the
        # initializer after the call: mov dword [rip+d],imm32 for ints, vmovss [rip+d],xmm for floats (the value then
        # comes from the last float constant loaded).
        k = code.rfind(b"\x48\x8D\x0D", max(0, call - 48), call)
        if k < 0:
            report(False, "option", name, "hash found, descriptor not decoded")
            continue
        descriptor = code_rva + k + 7 + struct.unpack_from("<i", code, k + 3)[0]
        function = function_of(code_rva + call)
        end = (function[1] - code_rva) if function else call + 400
        stored = None
        last_float = None
        q = call + 5
        while q < end - 8 and stored is None:
            if code[q:q + 3] == b"\xC5\xFA\x10" and (code[q + 3] & 0xC7) == 0x05:
                target = code_rva + q + 8 + struct.unpack_from("<i", code, q + 4)[0]
                o = file_offset(target)
                if o is not None:
                    last_float = struct.unpack_from("<f", data, o)[0]
            if code[q:q + 3] == b"\x66\xC7\x05":
                # One-byte options: mov word [descriptor+0x38],imm16 = value in the low byte, default in the high.
                target = code_rva + q + 9 + struct.unpack_from("<i", code, q + 3)[0]
                if target == descriptor + 0x38:
                    stored = code[q + 8]
            elif code[q:q + 2] == b"\xC7\x05":
                target = code_rva + q + 10 + struct.unpack_from("<i", code, q + 2)[0]
                if target == descriptor + 0x3C:
                    stored = struct.unpack_from("<i", code, q + 6)[0]
                    if ctype == "float":
                        stored = struct.unpack("<f", struct.pack("<i", stored))[0]
            if code[q] == 0xC5 and code[q + 1:q + 3] == b"\xFA\x11" and (code[q + 3] & 0xC7) == 0x05:
                target = code_rva + q + 8 + struct.unpack_from("<i", code, q + 4)[0]
                if target == descriptor + 0x3C:
                    stored = last_float
            q += 1
        want = float(default) if ctype == "float" else int(float(default))
        if stored is None:
            report(False, "option", name, "hash 0x%08X registered, default not decoded (check by hand)" % value)
        else:
            same = abs(stored - want) < 1e-6 if ctype == "float" else stored == want
            report(same, "option", name, "hash 0x%08X, default %s%s" % (value, stored, "" if same else " (expected %s)" % want))

# ---- renderer settings fields: Field<T> name("_reflectedName", 0xOFFSET). The game registers a getter per field
# (mov rax,[rcx+28h] / add rax,offset / ret) next to a lea of the field's name string, so the offset can be derived
# from the name: find the NUL-terminated name in the string section, every lea rdx,[name] in code, and within the
# next 0x90 bytes the first lea of a function of the getter form.
fields = re.findall(r"\bField<\s*(\w+)\s*>\s+\w+\(\s*\"([^\"]+)\"\s*,\s*(0x[0-9A-Fa-f]+|\d+)\s*\)", source)
size_declared = re.search(r"kStructSize\s*=\s*(0x[0-9A-Fa-f]+)", source)
size_at = re.search(r"kApplySizeAt\s*=\s*(0x[0-9A-Fa-f]+|\d+)", source)
if size_declared and "kApplyPattern" in patterns:
    hits = find(patterns["kApplyPattern"])
    if len(hits) == 1:
        there = struct.unpack("<I", code_bytes(hits[0] + (int(size_at.group(1), 0) if size_at else 3), 4))[0]
        report(there == int(size_declared.group(1), 16), "setting", "renderer settings struct size", "0x%X%s" % (there, "" if there == int(size_declared.group(1), 16) else " (expected %s)" % size_declared.group(1)))


def getter_offset(rva):
    b = code_bytes(rva, 11)
    if len(b) < 11 or b[:4] != b"\x48\x8B\x41\x28":
        return None
    if b[4:7] == b"\x48\x83\xC0" and b[8] == 0xC3:
        return b[7]
    if b[4:6] == b"\x48\x05" and b[10] == 0xC3:
        return struct.unpack_from("<I", b, 6)[0]
    return None


if fields:
    strings = next(((vaddr, raddr, rsize) for name, vaddr, vsize, raddr, rsize in sections if name == data_name), None)
    for ctype, name, offset in fields:
        want = int(offset, 0)
        found_offsets = set()
        if strings is not None:
            vaddr, raddr, rsize = strings
            blob = data[raddr:raddr + rsize]
            needle = b"\0" + name.encode("ascii") + b"\0"
            at = blob.find(needle)
            while at >= 0:
                target = vaddr + at + 1
                for m in re.finditer(rb"\x48\x8D\x15", code):
                    p = m.start()
                    if code_rva + p + 7 + struct.unpack_from("<i", code, p + 3)[0] != target:
                        continue
                    for q in range(p + 7, min(p + 0x90, len(code) - 7)):
                        if code[q] == 0x48 and code[q + 1] == 0x8D and code[q + 2] in (0x05, 0x0D):
                            got = getter_offset(code_rva + q + 7 + struct.unpack_from("<i", code, q + 3)[0])
                            if got is not None:
                                found_offsets.add(got)
                                break
                at = blob.find(needle, at + 1)
        if found_offsets == {want}:
            report(True, "setting", name, "offset 0x%X from the name" % want)
        else:
            report(False, "setting", name, "declared 0x%X, the name gives %s" % (want, sorted("0x%X" % v for v in found_offsets) or "nothing"))

bad = results.count(False)
print("%d points checked, %d hold, %d do not" % (len(results), len(results) - bad, bad))
sys.exit(1 if bad else 0)
