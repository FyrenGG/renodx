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
// since 2.04.02. Game 2.05.00 (Steam build 26636972) rebuilt all 288; the hashes below are that
// build's. Exactly half bind the game's own tiled radiance cache (g_tiledRadianceCacheOctahedron,
// g_tiledRadianceCacheOctahedronHitDistance, g_tiledRadianceCachePlane) and half do not. The half
// without the cache is the ray reconstruction path, which both upscalers select. Hashes here are the
// 2.05.00 successors, by package path, of the ones seen running in 2.04:
//   - DLSS Ray Reconstruction runs 0xD308165E (the old single detector),
//   - FSR Ray Regeneration runs 0xABCDC70A (9070 XT debug log) and never runs the DLSS
//     prep pass, while FSR with Ray Regeneration off runs cache-side variants (0xDDECF72E,
//     0x97436BD6, 0x63EE02E0).
// The other options of the family (water, surfels, indirect cache quality) pick among these 144, so
// one hash per vendor is not enough.
//
// DETECTION ONLY, never replaced. Re-derive on every game update: extract the family and keep every
// permutation whose resource bindings have no g_tiledRadianceCache entry.

namespace renodx::games::crimsondesert {

inline constexpr std::array<uint32_t, 144> kRayReconstructionSpecularHashes = {
    0x7B5E0CE2u, 0x87E399C1u, 0xFF2722E0u, 0xFFE39F84u, 0xEB3A2448u, 0x1452F3DDu,
    0xB2C8E832u, 0x88A2CCC5u, 0xCAC258E0u, 0x9F061D99u, 0x4651E514u, 0x268FEE49u,
    0x2193C09Cu, 0x6D098D7Du, 0x878C2866u, 0x4E696FBCu, 0x9CDACD8Cu, 0x29C7F3A6u,
    0x111A66D5u, 0x20593106u, 0x1CA9DE71u, 0x53998F0Du, 0x03C6326Cu, 0xF6C5FDF2u,
    0xC903F755u, 0xDF7EE0D6u, 0x7B8CD651u, 0x370147B2u, 0xBB8F2B8Du, 0xA96CBDCAu,
    0xBCB5E3DAu, 0x0E0FBBA2u, 0xC2A3CA98u, 0x18519B01u, 0xF2C92B3Au, 0x8B91F3BEu,
    0x900C67C3u, 0xC0358B44u, 0x052EBAF4u, 0x15077655u, 0x0A164929u, 0x075D2879u,
    0x4E4B6B2Eu, 0xD120577Cu, 0x3DCE85C4u, 0x12B8BE7Du, 0xFC1431B5u, 0xA2813480u,
    0x7CAED864u, 0x187B5025u, 0x478648D6u, 0x10574545u, 0xE44CCB47u, 0x568A12DFu,
    0x46D0F195u, 0x19DFDBECu, 0xC4ECEC50u, 0x6B0946CCu, 0x5465EF83u, 0x29798785u,
    0xC6558825u, 0xDC4B1466u, 0x2BEDA2B5u, 0x420AE83Fu, 0x6930A910u, 0xAF30EBD6u,
    0xABB5585Cu, 0xC23F142Cu, 0x37E9D146u, 0xA2B357BEu, 0x005BC89Du, 0xEE3B40FFu,
    0x8A7735BEu, 0xDD75E601u, 0x78FE02BAu, 0x9FD9F446u, 0x31CFD820u, 0x5C31DBEDu,
    0x008C009Du, 0x1B6F6DE6u, 0x2131AD3Du, 0x5FC6BA92u, 0x8DC50649u, 0x703A983Fu,
    0xB48E905Bu, 0xAE64D796u, 0xC83BD2C1u, 0xC1E6470Fu, 0x528E7DA1u, 0xD2A9ABEDu,
    0x1119D507u, 0xDF4E08DDu, 0x4C74F7ACu, 0x8A1DBBA4u, 0x9D1E366Au, 0x5E9A89EEu,
    0x280E236Du, 0x44542C8Du, 0x42B70816u, 0x32376C1Eu, 0x276E1CFFu, 0x982F68DBu,
    0x3FF5EE6Cu, 0x63A716B7u, 0xE63C5676u, 0xDF75A3B9u, 0x5A013394u, 0x118EEF33u,
    0x24EA87C8u, 0x6B5E3494u, 0xB1CB5F76u, 0x72641E88u, 0x656F4052u, 0x1C940BE5u,
    0x7C6275F4u, 0x98F167C8u, 0xEFBB614Fu, 0x26A6943Eu, 0x4A9518FCu, 0xC27FA296u,
    0xD14485CAu, 0xABCDC70Au, 0xF88AF0A8u, 0x5EB47920u, 0xD308165Eu, 0xA5838DD1u,
    0x763B395Fu, 0x125BA354u, 0xDD6A2B3Fu, 0x44C8C650u, 0xBE4A098Au, 0x93E1DC1Cu,
    0x43DF2EB2u, 0xC6122C36u, 0x87A17EFBu, 0x700114F4u, 0xCBEF9E73u, 0xEEF92CA7u,
    0x948E4CAFu, 0x46405330u, 0x41EDE6ACu, 0x8C0A97A4u, 0x71AFE38Fu, 0xB105330Du,
};

}  // namespace renodx::games::crimsondesert
