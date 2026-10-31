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
// in 2.04.02, unchanged in Steam build 26345091. Exactly half bind the game's own tiled radiance
// cache (g_tiledRadianceCacheOctahedron, g_tiledRadianceCacheOctahedronHitDistance,
// g_tiledRadianceCachePlane) and half do not. The half without the cache is the ray reconstruction
// path, which both upscalers select:
//   - DLSS Ray Reconstruction runs 0xE0B1AB90 (the old single detector),
//   - FSR Ray Regeneration runs 0xDA57C607 (9070 XT debug log) and never runs the DLSS
//     prep pass, while FSR with Ray Regeneration off runs cache-side variants (0x212CDDD6,
//     0xBFD5578A, 0xEC56FFBE).
// The other options of the family (water, surfels, indirect cache quality) pick among these 144, so
// one hash per vendor is not enough.
//
// DETECTION ONLY, never replaced. Re-derive on every game update: extract the family and keep every
// permutation whose resource bindings have no g_tiledRadianceCache entry.

namespace renodx::games::crimsondesert {

inline constexpr std::array<uint32_t, 144> kRayReconstructionSpecularHashes = {
    0x0229796Au, 0x047FE148u, 0x06D55B7Bu, 0x0B30FFD2u, 0x10263BCEu, 0x12155C30u,
    0x1A2E4CDEu, 0x1A61A969u, 0x1AD0F6AFu, 0x1B2EAD25u, 0x1BBACD89u, 0x1F20FA94u,
    0x210008AAu, 0x258241D5u, 0x27B7A01Du, 0x28D64ADCu, 0x2C928667u, 0x3259F920u,
    0x328C46C3u, 0x3380EC63u, 0x364C595Cu, 0x37415A10u, 0x3AB24810u, 0x3B296B6Fu,
    0x3D26F165u, 0x40FFE46Fu, 0x4117D86Fu, 0x46B8C39Bu, 0x47D01512u, 0x4A5D95F3u,
    0x4A891FCAu, 0x4AD51BC7u, 0x4C6BB43Eu, 0x4CDAE614u, 0x4DADEF0Du, 0x4E152E04u,
    0x4FBC9850u, 0x54684D6Cu, 0x5486B732u, 0x55FBFB4Eu, 0x5D25F1ADu, 0x627086E4u,
    0x62A7AFF4u, 0x62D90299u, 0x6509903Eu, 0x659CD940u, 0x661454DEu, 0x6802108Du,
    0x683E5542u, 0x6AB5FBA5u, 0x6AD7E526u, 0x6AF0C41Fu, 0x6CE32AE5u, 0x7200B7BBu,
    0x7916DC52u, 0x7985AA16u, 0x7A30DDBEu, 0x7AC9B89Du, 0x7B3BF24Fu, 0x7F88AA50u,
    0x813AE2A9u, 0x81DFDF8Fu, 0x836F7311u, 0x87655F87u, 0x88A09BE1u, 0x88DB20CEu,
    0x89A0DF7Cu, 0x8AACB575u, 0x8B505DA1u, 0x8B54C619u, 0x90054AC1u, 0x91A4F120u,
    0x9577CF2Du, 0x9597F5C3u, 0x96ECC27Bu, 0x9DDB1FDBu, 0x9DE98841u, 0xA2408013u,
    0xA26E735Fu, 0xA2D53954u, 0xA2FA1AEAu, 0xA331CBD1u, 0xA40E3B7Cu, 0xA6C94A4Au,
    0xA70E84D4u, 0xAB1B8B55u, 0xAB840593u, 0xAC162C34u, 0xAC231FDAu, 0xAC4DDA68u,
    0xAFE5EC7Du, 0xB05E8BE7u, 0xB145ED30u, 0xB1FBD7B7u, 0xB63A90C5u, 0xB7E9B718u,
    0xB88DC503u, 0xB9FF87A3u, 0xBBCD58A9u, 0xBC048AE8u, 0xBC5A305Du, 0xBE01960Au,
    0xBFA9C056u, 0xC1C063A7u, 0xC2B66BBCu, 0xC2DD232Eu, 0xC7FF4172u, 0xC950FD3Du,
    0xCA33E927u, 0xCAF2E52Au, 0xCCDF9398u, 0xCE0747C6u, 0xCF5651A4u, 0xCF6E53D2u,
    0xCFA68F7Fu, 0xD007785Du, 0xD30C11A9u, 0xD397B8FFu, 0xD3EFDEFEu, 0xD65B9134u,
    0xD812182Eu, 0xDA57C607u, 0xDA921F9Bu, 0xE092709Au, 0xE0B1AB90u, 0xE2592DABu,
    0xE4719307u, 0xE63D8952u, 0xE7A97FBCu, 0xE9C738D2u, 0xEB83B6DEu, 0xEFE170F0u,
    0xF02CC6F7u, 0xF08919FCu, 0xF1C878EEu, 0xF3F6AF00u, 0xF4118C98u, 0xF4AB8018u,
    0xF620BCD6u, 0xF8600D5Bu, 0xF96D82CDu, 0xFAC47B49u, 0xFDC50EF3u, 0xFFA3134Eu,
};

}  // namespace renodx::games::crimsondesert
