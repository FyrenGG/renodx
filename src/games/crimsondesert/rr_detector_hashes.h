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
//   - DLSS Ray Reconstruction runs 0x3F0A995B (the old single detector),
//   - FSR Ray Regeneration runs 0xE823F99B (9070 XT debug log) and never runs the DLSS
//     prep pass, while FSR with Ray Regeneration off runs cache-side variants (2.04 hashes 0xDDECF72E,
//     0x97436BD6, 0x63EE02E0).
// The other options of the family (water, surfels, indirect cache quality) pick among these 144, so
// one hash per vendor is not enough.
//
// DETECTION ONLY, never replaced. Re-derive on every game update: extract the family and keep every
// permutation whose resource bindings have no g_tiledRadianceCache entry.

namespace renodx::games::crimsondesert {

inline constexpr std::array<uint32_t, 144> kRayReconstructionSpecularHashes = {
    0x9BAA4F75u, 0x8262BE2Bu, 0x460031EDu, 0xB7F36012u, 0x72E89200u, 0xF862E4D4u,
    0x6BCEA080u, 0x0A451838u, 0xF243012Eu, 0x4D9F1628u, 0xE43E4B80u, 0x2FF766B7u,
    0xB6CF645Cu, 0x2E6D6BC8u, 0x4CD04F45u, 0x5F12FF52u, 0x74DD3BDDu, 0xA814A03Au,
    0x35E2199Eu, 0x0ECDBD14u, 0x675E1333u, 0x0E65FED8u, 0x25D187D3u, 0x887AA250u,
    0xAAAFA582u, 0xF67AE401u, 0x9A6F58DFu, 0x7F56E5D4u, 0x85344A4Du, 0x5E2C6303u,
    0x7BD55E68u, 0xB6197F89u, 0x39F86933u, 0x3EE8717Cu, 0x7068818Bu, 0x91E3BAB0u,
    0x1FCD11E0u, 0x30B63EBBu, 0xA5C89293u, 0xE33E0996u, 0x081FFAB9u, 0xD064E5FFu,
    0x1C993BD8u, 0xBC7E6326u, 0x31EC9112u, 0x0E4DC654u, 0x7FC681F9u, 0x578F7028u,
    0xC4C3E24Bu, 0x64D8FAE4u, 0xA32A7F75u, 0x03F9C5F8u, 0x3D6D2BA0u, 0x2720DC06u,
    0xB47610F8u, 0xA121D937u, 0x4CB7EE35u, 0xB97362D9u, 0x0C845940u, 0xAAE285C9u,
    0x6EAEAB64u, 0xC03B814Fu, 0xD16F6E03u, 0x4B02A233u, 0x525DD400u, 0xF9BF7B40u,
    0x5DFB5A4Eu, 0x84F07767u, 0x3E246F09u, 0xC7BB21A3u, 0xE77359DDu, 0xA18E5826u,
    0xDCD0EE2Fu, 0xADD4E3A2u, 0xDFBB8B71u, 0xFE87F66Du, 0xCAC1622Du, 0x0A121E74u,
    0x1D0C44C0u, 0x17C9EE4Du, 0x6BDDD2C3u, 0x94B5AC23u, 0xD2E2D0EFu, 0x9777EB2Cu,
    0xADD7ADD2u, 0x3F78E4EBu, 0xC79DE0BAu, 0xA5C5B502u, 0x1BE09319u, 0xEC3C21B3u,
    0x474F002Fu, 0x710833E8u, 0xFE815085u, 0xDFAA0CE3u, 0x7AAE8D43u, 0xA0FE394Eu,
    0x7F5F009Du, 0x752C8C08u, 0xF8F77993u, 0xBC8CC77Au, 0x4D6414EBu, 0x2EA5C63Bu,
    0x3ED08C42u, 0x1CA2ED49u, 0x9EC2EC0Au, 0x6ABE651Cu, 0x9C93D531u, 0x82F447FBu,
    0x7DB89C2Eu, 0x35CCC220u, 0x93281D16u, 0x4C28EBE8u, 0xD83D7305u, 0xA379F3B8u,
    0xB13F65E9u, 0x9AB0661Bu, 0xC346BC53u, 0x1ED12123u, 0x0B5C7596u, 0xA1FA8BD4u,
    0x70E13413u, 0xE823F99Bu, 0x342D4EEFu, 0x01077FAEu, 0x3F0A995Bu, 0xE65FECB4u,
    0xE5014B7Bu, 0x09FE6E8Fu, 0x11C11180u, 0x048BC1B3u, 0x486F5C1Eu, 0xD9DEC714u,
    0x324A14BAu, 0x11D7C6D6u, 0x440D66BEu, 0xA6B4EFA5u, 0x7569F35Au, 0x3ECE0E8Au,
    0xC7984CC7u, 0x628444ACu, 0x064DC3ADu, 0x452D7E00u, 0x9793BDDBu, 0x6AB6B35Du,
};

}  // namespace renodx::games::crimsondesert
