/*
 * Copyright (C) 2026 RenoDX contributors
 * SPDX-License-Identifier: MIT
 */

#pragma once

#include <array>
#include <cstdint>

// Ray reconstruction path of EvaluateSpecularRadianceCS, for the RR detector in addon.cpp.
//
// The family (package paths shadercache__/c8755039_792725e4_5_ba21fc61_3_*) has 288 permutations
// since 2.04.02. Game 2.05.00 (Steam build 26636972) and 2.06.00 (Steam build 26949954) each rebuilt all 288.
// Exactly half bind the game's own tiled radiance cache (g_tiledRadianceCacheOctahedron,
// g_tiledRadianceCacheOctahedronHitDistance, g_tiledRadianceCachePlane) and half do not (checked again on the
// 2.06.00 bindings). The half without the cache is the ray reconstruction path, which both upscalers select.
// Hashes here are the 2.06.00 successors, by package path, of the ones seen running in 2.04:
//   - DLSS Ray Reconstruction runs 0x34E1848E (the old single detector),
//   - FSR Ray Regeneration runs 0x4363DF59 (9070 XT debug log) and never runs the DLSS
//     prep pass, while FSR with Ray Regeneration off runs cache-side variants (2.04 hashes 0xDDECF72E,
//     0x97436BD6, 0x63EE02E0).
// The other options of the family (water, surfels, indirect cache quality) pick among these 144, so
// one hash per vendor is not enough.
//
// DETECTION ONLY, never replaced. Re-derive on every game update: extract the family and keep every
// permutation whose resource bindings have no g_tiledRadianceCache entry.

namespace renodx::games::crimsondesert {

inline constexpr std::array<uint32_t, 144> kRayReconstructionSpecularHashes = {
    0xB8549A5Au, 0xF8141373u, 0xE48B984Cu, 0x509D5703u, 0xB4126B43u, 0x14694A23u,
    0x6EA43B91u, 0x0A523ABBu, 0x083CE460u, 0x944890D2u, 0x8D9DC7AAu, 0x8B4210B0u,
    0x4C9A3A7Fu, 0x71B1F86Au, 0x81B8A334u, 0x6B2F9CFAu, 0x087EDBB1u, 0x335417FDu,
    0x050D3A7Du, 0x0C0F5D62u, 0xBA3B0C31u, 0x25D0E263u, 0x1DC18F6Au, 0x168844F7u,
    0x8F0F4865u, 0x41404BF5u, 0xB22CC80Au, 0x1C8E1D8Fu, 0x25EA9ABFu, 0x66E7F49Au,
    0x31AC5666u, 0xEF6EEB7Eu, 0xA3E0E7F1u, 0x918739B6u, 0xC1284188u, 0xF20A8C26u,
    0x1EBA166Au, 0x6329CCB6u, 0x24A29147u, 0xBCA39D5Cu, 0x98757F1Cu, 0xDEF1BF55u,
    0xFA88CB4Eu, 0xE0A51A5Du, 0x2BA3955Au, 0x2E6C4014u, 0x3999A2A5u, 0xD1547CE1u,
    0xA761C8DAu, 0xDF29000Cu, 0xA7D16CA7u, 0x75CC9EF6u, 0x7FADE903u, 0xB36BAC49u,
    0x58D02897u, 0xC5B27FDAu, 0x0A9D7740u, 0xABD03A20u, 0xB1571919u, 0xDEB24030u,
    0xE654F9B0u, 0xD359D236u, 0x44DB4ACDu, 0xA2EEF1D6u, 0x6FA09A06u, 0x0C70A637u,
    0xA72F3098u, 0xE503673Du, 0x390A642Eu, 0xFA1CF592u, 0xF9CC93F4u, 0x412E74C5u,
    0x1955BD93u, 0xA5D3CDE5u, 0x0C22F031u, 0xA6D8286Eu, 0x9AA4506Du, 0xB2D0BFC5u,
    0xC00936F9u, 0xB8DF0071u, 0xE7FE454Bu, 0x3A0D72BBu, 0x20EAC6B1u, 0x8163DEEAu,
    0x63952806u, 0xE409F252u, 0xA4591A69u, 0x270A4E35u, 0x27B4C91Du, 0x5B2FF12Bu,
    0xAC0FC2ACu, 0x432085B9u, 0x6610678Eu, 0x2905EC05u, 0x7E224983u, 0x14010903u,
    0x89C62E3Eu, 0x118F6596u, 0x324BE647u, 0x6E32A1E1u, 0x78B5A312u, 0xEFA77B38u,
    0x86A579B2u, 0x6065437Bu, 0x46A2336Du, 0xCD017B5Cu, 0x9EF97186u, 0xCA96B8FCu,
    0x76422875u, 0x80F3F258u, 0x1B57A4CCu, 0xC9F8870Fu, 0x6833C604u, 0x7BD625E7u,
    0x648D84EAu, 0x3361DA63u, 0xB235F858u, 0x88567E4Du, 0x3D444AA3u, 0x672AB723u,
    0x1AE36447u, 0x4363DF59u, 0x1339EE94u, 0xF1C134ADu, 0x34E1848Eu, 0x29BAFD33u,
    0x1F924FD0u, 0xF960CB89u, 0x8C1BB9AAu, 0x09BEAEEBu, 0x4658FB98u, 0x6C4703F4u,
    0x9CD9C7A3u, 0x78B8F797u, 0x2A77AD19u, 0xE861FED9u, 0x086545A2u, 0x5D35D5ECu,
    0xCD952E03u, 0x98FBDDD6u, 0xFF345DD5u, 0x4E25F379u, 0x62D5FA06u, 0xB202657Au,
};

}  // namespace renodx::games::crimsondesert
