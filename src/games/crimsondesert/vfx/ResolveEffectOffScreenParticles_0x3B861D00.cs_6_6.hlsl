// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 2.04.08]
// Description: Imports "../shared.h" for the Smoke Fix level and "smoke_fix.hlsl" for the depth match limit,
//              the search reach and the sharper sample used at level 3.
#include "../shared.h"
#include "smoke_fix.hlsl"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float> __3__36__0__0__g_sceneDepth : register(t5, space36);

Texture2D<float> __3__36__0__0__g_atmosphericScatteringDepth : register(t6, space36);

Texture2D<float4> __3__36__0__0__g_offScreenParticleAlphaBlendQuarter : register(t8, space36);

Texture2D<float4> __3__36__0__0__g_offscreenParticleDepth : register(t9, space36);

Texture2D<float4> __3__36__0__0__g_offscreenParticleDepthQuarter : register(t10, space36);

Texture2D<uint> __3__36__0__0__g_effectTileCoords : register(t12, space36);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u0, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b4, space35) {
  float4 _time;
  float4 _timeNoScale;
  uint4 _frameNumber;
  float4 _screenSizeAndInvSize;
  float4 _bufferSizeAndInvSize;
  float4 _hiZUVScaleAndInvScale;
  float4 _resolutionScale;
  float4 _temporalReprojectionParams;
  float4 _viewPos;
  float4 _viewDir;
  column_major float4x4 _viewProj;
  column_major float4x4 _viewProjNoJitter;
  column_major float4x4 _viewProjRelative;
  column_major float4x4 _viewProjRelativeNoJitter;
  column_major float4x4 _invViewProj;
  column_major float4x4 _invViewProjRelative;
  column_major float4x4 _invViewProjRelativeNoJitter;
  column_major float4x4 _viewProjRelativeOrtho;
  float4 _sunDirection;
  float4 _moonDirection;
  float4 _moonRight;
  float4 _moonUp;
  float4 _ssaoRandomDirection[16];
  column_major float4x4 _view;
  column_major float4x4 _viewRelative;
  column_major float4x4 _viewRelativePrev;
  column_major float4x4 _proj;
  column_major float4x4 _projNoJitter;
  float4 _viewPosPrev;
  column_major float4x4 _viewProjNoJitterPrev;
  column_major float4x4 _viewProjRelativePrev;
  column_major float4x4 _viewProjRelativeNoJitterPrev;
  column_major float4x4 _invViewProjPrev;
  column_major float4x4 _invViewProjRelativePrev;
  column_major float4x4 _projToPrevProj;
  column_major float4x4 _projToPrevProjNoTranslation;
  column_major float4x4 _viewProjectionTexScale;
  float4 _temporalAAJitter;
  float4 _temporalAAJitterParams;
  float4 _frustumPlanes[6];
  float4 _frustumPlanesPrev[6];
  float4 _frustumCornerDirs[4];
  float4 _screenPercentage;
  float4 _nearFarProj;
  float4 _renderingOriginPos;
  float4 _renderingOriginPosPrev;
  float4 _lodMaskRenderRate;
  float4 _terrainNormalParams;
  int4 _hiZMapInfo;
  int4 _hiZMapInfoCurrent;
  float4 _treeParams;
  uint4 _clusterSize;
  uint4 _globalLightParams;
  float4 _bevelParams;
  float4 _variableRateShadingParams;
  float4 _cavityParams;
  float4 _customRenderPassSizeInvSize;
  uint4 _impostorParams;
  float4 _clusterDecalSizeAndInvSize;
  uint4 _globalWindParams;
  float4 _windFluidVolumeParams;
  float4 _windFluidTextureParams;
  float4 _raytracingAccelerationStructureOrigin;
  float4 _debugBaseColor;
  float4 _debugNormal;
  float4 _debugMaterial;
  float4 _debugMultiplier;
  half4 _debugBaseColor16;
  half4 _debugNormal16;
  half4 _debugMaterial16;
  half4 _debugMultiplier16;
  float4 _debugCursorWorldPos;
  uint4 _debugRenderToggle01;
  uint4 _debugTreeShapeVariation;
  float4 _positionBasedDynamicsParameter;
  float _effectiveMetallicForVelvet;
  float _debugCharacterSnowRate;
  uint _systemRandomSeed;
  uint _skinnedMeshDebugFlag;
  float4 _viewPosShifted;
  float4 _viewPosShiftedPrev;
  float4 _viewTileRelativePos;
  float4 _viewTileRelativePosPrev;
  int2 _viewTileIndex;
  int2 _viewTileIndexPrev;
  float4 _worldVolume;
  float3 _diffViewPosAccurate;
  uint _isPhotosensitiveMode_isAllolwBlood;
  float _earthRadius;
  float _scaleInTransition;
  uint _sceneVisibilityLayerMask;
  float _sceneConstantDummy;
};

cbuffer __3__1__0__0__EffectOffScreenParticleConstants : register(b0, space1) {
  int2 _effectTileDataSize : packoffset(c000.x);
  float2 _effectTileDataSizeInv : packoffset(c000.z);
  int2 _renderTargetSize : packoffset(c001.x);
  float2 _renderTargetSizeInv : packoffset(c001.z);
  int2 _inputTextureSizeForTileData : packoffset(c002.x);
  int _isRenderedOffscreenParticlesHalf : packoffset(c002.z);
  int _isRenderedOffscreenParticlesQuarter : packoffset(c002.w);
  float _compositeAlphaRangeMax : packoffset(c003.x);
};

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

groupshared float _global_0[36];
groupshared float _global_1[36];
static const int _global_2[4] = { 0, 1, 3, 2 };

[numthreads(8, 8, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  int _19;
  uint _23;
  int _25;
  int _26;
  uint _29;
  uint _30;
  int _31;
  int _32;
  int _34;
  int _35;
  float _43;
  float _44;
  int _50;
  int _156;
  float _157;
  float _158;
  int _159;
  int _160;
  int _165;
  float _166;
  float _167;
  int _168;
  int _169;
  float _257;
  float _353;
  int _59;
  int _60;
  float _67;
  float _68;
  float4 _71;
  float _80;
  float4 _81;
  float _90;
  float4 _91;
  float4 _100;
  uint _114;
  float _123;
  float _124;
  int _128;
  int _130;
  float _136;
  float _137;
  float4 _139;
  int _140;
  int _141;
  float _152;
  float _154;
  int _162;
  uint _170;
  uint _171;
  int _173;
  int _177;
  float _188;
  float _190;
  float _191;
  float _192;
  float _196;
  float _197;
  bool _198;
  float _199;
  int _200;
  int _201;
  int _202;
  float _205;
  float _206;
  int _209;
  int _210;
  int _213;
  int _214;
  float4 _217;
  float4 _222;
  float _232;
  float _235;
  float _258;
  float _259;
  float _260;
  float _261;
  float _262;
  int _271;
  int _272;
  uint _273;
  uint _274;
  uint _275;
  int _279;
  uint _283;
  uint _284;
  uint _289;
  uint _290;
  int _294;
  uint _298;
  uint _302;
  uint _306;
  uint _310;
  float _313;
  float _317;
  float _355;
  bool _370;
  float _371;
  float _372;
  float _373;
  float _374;
  float _376;
  float _385;
  float _389;
  float _390;
  float _391;
  float _396;
  float _397;
  float _398;
  float _405;
  float _406;
  float _407;
  bool _408;
  int __loop_jump_target = -1;
  _19 = _effectTileDataSize.x;
  // [sem: _3__36__0__0__g_effectTileCoords_load]
  _23 = __3__36__0__0__g_effectTileCoords.Load(int3(((int)((uint)(SV_GroupID.x) % (uint)((uint)(_19)))), ((int)((uint)(SV_GroupID.x) / (uint)((uint)(_19)))), 0));
  _25 = (uint)((uint)(_23.x)) >> 16;  // [sem: _3__36__0__0__g_effectTileCoords_load_derived]
  _26 = _23.x & 65535;  // [sem: _3__36__0__0__g_effectTileCoords_load_derived]
  _29 = (uint)((uint)((int)(_25) << 3)) + (uint)(SV_GroupThreadID.x);
  _30 = (uint)((uint)((int)(_26) << 3)) + (uint)(SV_GroupThreadID.y);
  _31 = (int)(_25) << 2;
  _32 = (int)(_26) << 2;
  _34 = _renderTargetSize.x;
  _35 = _renderTargetSize.y;
  _43 = _renderTargetSizeInv.x;
  _44 = _renderTargetSizeInv.y;
  if ((uint)(int)(SV_GroupIndex) < (uint)36) {
    _50 = (int)(SV_GroupIndex);
    [loop]
    do {
      _59 = min((int)(max((int)(((int)((int)(_31) + (int)(-1)) + (int)((int)((uint)((uint)(_50)) % (uint)(6))))), (int)(0))), (int)(max((int)(0), (int)(((int)((int)((uint)((uint)(_34)) + (uint)(-1))) / (int)(2))))));
      _60 = min((int)(max((int)(((int)((int)(_32) + (int)(-1)) + (int)((int)((uint)((uint)(_50)) / (uint)(6))))), (int)(0))), (int)(max((int)(0), (int)(((int)((int)((uint)((uint)(_35)) + (uint)(-1))) / (int)(2))))));
      _67 = (_43 * 0.5f) * ((float)((int)((int)((int)((uint)((uint)(_59)) << 2)) | (int)(1))));
      _68 = (_44 * 0.5f) * ((float)((int)((int)((int)((uint)((uint)(_60)) << 2)) | (int)(1))));
      _71 = __3__36__0__0__g_sceneDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_67, _68));  // [sem: _3__36__0__0__g_sceneDepth_gather]
      _80 = _67 + _43;
      _81 = __3__36__0__0__g_sceneDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_80, _68));  // [sem: _3__36__0__0__g_sceneDepth_gather]
      _90 = _68 + _44;
      _91 = __3__36__0__0__g_sceneDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_67, _90));  // [sem: _3__36__0__0__g_sceneDepth_gather]
      _100 = __3__36__0__0__g_sceneDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_80, _90));  // [sem: _3__36__0__0__g_sceneDepth_gather]
      _global_0[min((uint)(_50), 35u)] = max(max(max(max(0.0f, max(max(_71.x, _71.y), max(_71.z, _71.w))), max(max(_81.x, _81.y), max(_81.z, _81.w))), max(max(_91.x, _91.y), max(_91.z, _91.w))), max(max(_100.x, _100.y), max(_100.z, _100.w)));
      _global_1[min((uint)(_50), 35u)] = (((float4)(__3__36__0__0__g_offscreenParticleDepthQuarter.Load(int3(_59, _60, 0)))).z);
      _114 = (uint)((uint)(_50)) + (uint)(64);
      if ((uint)_114 < (uint)36) {
        _50 = _114;
        continue;
      }
      break;
    } while (true);
  }
  GroupMemoryBarrierWithGroupSync();
  _123 = _renderTargetSizeInv.x;
  _124 = _renderTargetSizeInv.y;
  _128 = _renderTargetSize.x;
  _130 = _renderTargetSize.y;
  if (and(((int)_128 > (int)_29), ((int)_130 > (int)_30))) {
    _136 = __3__38__0__1__g_sceneColorUAV[int2(_29, _30)].x;
    _137 = __3__38__0__1__g_sceneColorUAV[int2(_29, _30)].z;
    _139 = __3__36__0__0__g_offscreenParticleDepth.Load(int3(_29, _30, 0));  // [sem: _3__36__0__0__g_offscreenParticleDepth_load]
    _140 = (int)(_29) / (int)(2);
    _141 = (int)(_30) / (int)(2);
    _152 = _nearFarProj.x;
    _154 = _152 / max(1e-07f, ((__3__36__0__0__g_atmosphericScatteringDepth.Load(int3(((int)((uint)((uint)((int)(_29) % (int)(2))) + (uint)((uint)((int)(_140) << 1)))), ((int)((uint)((uint)((int)(_30) % (int)(2))) + (uint)((uint)((int)(_141) << 1)))), 0))).x));
    _156 = -1;
    _157 = 1.0f;
    _158 = 0.0f;
    _159 = _140;
    _160 = _141;
    // RenoDX: >>> [Patch: SmokeFix] [Version: 2.04.08]
    // Description: This pass brings quarter-size particles (most smoke) up to half size. Near a depth
    //              edge the game copies the single quarter-size texel whose depth is closest to this
    //              pixel. The quarter grid has no depth of its own: each texel borrows one of its four
    //              half-size depths, a different one every frame (_global_2), so the copied texel
    //              changes from frame to frame. That is the blocks and the flicker around trees,
    //              roofs and characters. From Smoke Fix level 1, the same 3x3 texels the game already
    //              inspects are blended instead, weighted by depth match and by distance. When only
    //              one texel matches, the blend is that texel, so no separate fallback is needed.
    //              When none of the nine matches, the patch after the loops looks further out.
    //              Level 0 runs the game's dataflow.
    const uint rndx_smoke_level = SMOKE_FIX_LEVEL;
    const bool rndx_smoke_fix = rndx_smoke_level >= 1u;
    float4 rndx_smoke_sum = 0.0f;
    float rndx_smoke_weight = 0.0f;
    uint rndx_quarter_width = 0u;
    uint rndx_quarter_height = 0u;
    if (rndx_smoke_fix) {
      __3__36__0__0__g_offScreenParticleAlphaBlendQuarter.GetDimensions(rndx_quarter_width, rndx_quarter_height);
    }
    // RenoDX: <<< [Patch: SmokeFix]
    while(true) {
      _165 = -1;
      _166 = _157;
      _167 = _158;
      _168 = _159;
      _169 = _160;
      while(true) {
        _170 = (uint)((uint)(_165)) + (uint)((uint)(_140));
        _171 = (uint)((uint)(_156)) + (uint)((uint)(_141));
        _173 = _frameNumber.x;
        _177 = _global_2[(((int)((uint)((uint)(_173)) + (uint)((uint)(_170)))) & 3)];
        _188 = _nearFarProj.x;
        _190 = _188 / max(1e-07f, ((__3__36__0__0__g_atmosphericScatteringDepth.Load(int3(((int)((uint)((uint)((int)(_177) % (int)(2))) + (uint)((uint)((uint)(_170)) << 1))), ((int)((uint)((uint)((int)(_177) / (int)(2))) + (uint)((uint)((uint)(_171)) << 1))), 0))).x));
        _191 = min(_154, _190);
        _192 = max(_154, _190);
        _196 = select((_192 > 0.0f), ((_192 - _191) / _192), 0.0f);
        // RenoDX: >>> [Patch: SmokeFix] [Version: 2.04.08]
        // Description: Adds this neighbour to the blend. _196 is the game's relative depth mismatch between
        //              this half-size pixel and the neighbour.
        if (rndx_smoke_fix) {
          int2 rndx_tap = int2((int)_170, (int)_171);
          if (all(rndx_tap >= 0) && all(rndx_tap < int2(rndx_quarter_width, rndx_quarter_height))) {
            // Distance from this pixel to the texel centre in quarter-size texels: 0.25, 0.75 or 1.25
            // per axis, so a tent of radius 1.5 covers the 3x3 and stays continuous from pixel to pixel.
            float2 rndx_distance = abs((float2((int)_29, (int)_30) + 0.5f) * 0.5f - (float2(rndx_tap) + 0.5f));
            // A 1% depth mismatch halves the weight, the same scale as the game's own 1% edge test.
            float rndx_tap_weight = max(0.0f, 1.5f - rndx_distance.x) * max(0.0f, 1.5f - rndx_distance.y) * exp2(-100.0f * _196);
            rndx_smoke_sum += rndx_tap_weight * __3__36__0__0__g_offScreenParticleAlphaBlendQuarter.Load(int3(rndx_tap, 0));
            rndx_smoke_weight += rndx_tap_weight;
          }
        }
        // RenoDX: <<< [Patch: SmokeFix]
        _197 = max(_167, _196);
        _198 = (_196 < _166);
        _199 = select(_198, _196, _166);
        _200 = select(_198, _170, _168);
        _201 = select(_198, _171, _169);
        _202 = (int)(_165) + (int)(1);
        if (!(_202 == 2)) {
          _165 = _202;
          _166 = _199;
          _167 = _197;
          _168 = _200;
          _169 = _201;
          continue;
        }
        break;
        break;
      }
      _162 = (int)(_156) + (int)(1);
      if (!(_162 == 2)) {
        _156 = _162;
        _157 = _199;
        _158 = _197;
        _159 = _200;
        _160 = _201;
        continue;
      }
      break;
      break;
    }
    // RenoDX: >>> [Patch: SmokeFix] [Version: 2.05.00]
    // Description: In thin gaps (sky between pine needles, a twig in front of a plume) there are frames
    //              where none of the nine texels above borrowed a depth close to this pixel's. The
    //              game's pick, and the blend, then come from another surface: a pixel of sky takes the
    //              empty texel of the needle in front of it and the bright background shows through for
    //              that frame, and a needle takes the smoke behind it. _199 is the best mismatch found
    //              in the 3x3. When it is no match, look at the texels further out with the same depth
    //              rule, one square ring at a time, and blend the matches of the first ring that has
    //              any. Most pixels find one in the nearest ring, so the wider rings are rarely read.
    //              If no ring has a match, the game's pick stands. The tile list shader (0x9E0076BE)
    //              lists the tiles within that reach of smoke from level 1, so this pass also runs on
    //              pixels whose smoke sits across tile borders.
    //              The borrowed-depth table is the game's _global_2 (_global_0 and _global_1 are its
    //              groupshared depth tiles).
    if (rndx_smoke_fix && _199 > SMOKE_FIX_DEPTH_MATCH) {
      float4 rndx_wide_sum = 0.0f;
      float rndx_wide_weight = 0.0f;
      float rndx_wide_best = _199;
      int2 rndx_wide_pick = int2(_200, _201);
      for (int rndx_ring = 2; rndx_ring <= SMOKE_FIX_SEARCH_REACH && rndx_wide_weight == 0.0f; ++rndx_ring) {
        // A ring has four sides of 2 * ring texels each.
        for (int rndx_side = 0; rndx_side < 4; ++rndx_side) {
          for (int rndx_along = -rndx_ring; rndx_along < rndx_ring; ++rndx_along) {
            int2 rndx_offset = (rndx_side == 0)   ? int2(rndx_along, -rndx_ring)
                               : (rndx_side == 1) ? int2(rndx_ring, rndx_along)
                               : (rndx_side == 2) ? int2(-rndx_along, rndx_ring)
                                                  : int2(-rndx_ring, -rndx_along);
            int2 rndx_tap = int2(_140, _141) + rndx_offset;
            if (all(rndx_tap >= 0) && all(rndx_tap < int2(rndx_quarter_width, rndx_quarter_height))) {
              // The same borrowed depth the game uses for a quarter-size texel this frame.
              int rndx_probe = _global_2[(((int)_frameNumber.x) + rndx_tap.x) & 3];
              float rndx_depth = _152 / max(1e-07f, __3__36__0__0__g_atmosphericScatteringDepth.Load(int3((rndx_probe % 2) + (rndx_tap.x << 1), (rndx_probe / 2) + (rndx_tap.y << 1), 0)).x);
              float rndx_far = max(_154, rndx_depth);
              float rndx_mismatch = (rndx_far > 0.0f) ? ((rndx_far - min(_154, rndx_depth)) / rndx_far) : 0.0f;
              if (rndx_mismatch <= SMOKE_FIX_DEPTH_MATCH) {
                float2 rndx_distance = abs((float2((int)_29, (int)_30) + 0.5f) * 0.5f - (float2(rndx_tap) + 0.5f));
                float2 rndx_tent = max(0.0f, (rndx_ring + 0.5f) - rndx_distance);
                float rndx_tap_weight = rndx_tent.x * rndx_tent.y * exp2(-100.0f * rndx_mismatch);
                rndx_wide_sum += rndx_tap_weight * __3__36__0__0__g_offScreenParticleAlphaBlendQuarter.Load(int3(rndx_tap, 0));
                rndx_wide_weight += rndx_tap_weight;
                if (rndx_mismatch < rndx_wide_best) {
                  rndx_wide_best = rndx_mismatch;
                  rndx_wide_pick = rndx_tap;
                }
              }
            }
          }
        }
      }
      if (rndx_wide_weight > 0.0f) {
        // The selected texel also supplies the depth used to order the two smoke layers.
        _200 = rndx_wide_pick.x;
        _201 = rndx_wide_pick.y;
        rndx_smoke_sum = rndx_wide_sum;
        rndx_smoke_weight = rndx_wide_weight;
      }
    }
    // RenoDX: <<< [Patch: SmokeFix]
    _205 = __3__38__0__1__g_sceneColorUAV[int2(_29, _30)].y;
    _206 = __3__38__0__1__g_sceneColorUAV[int2(_29, _30)].w;
    _209 = _renderTargetSize.x;
    _210 = _renderTargetSize.y;
    _213 = min((int)(max((int)(_200), (int)(0))), (int)(_209));
    _214 = min((int)(max((int)(_201), (int)(0))), (int)(_210));
    // [sem: _3__36__0__0__g_offScreenParticleAlphaBlendQuarter_sample]
    _217 = __3__36__0__0__g_offScreenParticleAlphaBlendQuarter.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_123 * (((float)((int)(_29))) + 0.5f)), (_124 * (((float)((int)(_30))) + 0.5f))));
    // RenoDX: >>> [Patch: SmokeFix] [Version: 2.04.08]
    // Description: At level 3 the smooth sample is taken with the sharper filter instead of the bilinear one.
    //              It reads one texel further out than the game does.
    if (rndx_smoke_level >= 3u) {
      int2 rndx_quarter_size = int2(rndx_quarter_width, rndx_quarter_height);
      float2 rndx_uv = float2(((((float)((int)(_29))) + 0.5f) * _123), ((((float)((int)(_30))) + 0.5f) * _124));
      _217 = SmokeFixSharpSample(__3__36__0__0__g_offScreenParticleAlphaBlendQuarter, rndx_uv * float2(rndx_quarter_size) - 0.5f, rndx_quarter_size);
    }
    // RenoDX: <<< [Patch: SmokeFix]
    _222 = __3__36__0__0__g_offScreenParticleAlphaBlendQuarter.Load(int3(_213, _214, 0));  // [sem: _3__36__0__0__g_offScreenParticleAlphaBlendQuarter_load]
    // RenoDX: >>> [Patch: SmokeFix] [Version: 2.04.08]
    // Description: Replaces the single copied texel with the blend. Colour is premultiplied and W is
    //              transmittance, so one set of weights serves all four channels. The game's own blend
    //              amount and depth ordering below are unchanged.
    //              The game's blend amount has a second form (_355, below): where the particles
    //              stand clearly in front of every surface in the 3x3 quarter-size neighbourhood the game uses
    //              the smooth sample alone, so this blend only reaches pixels the game still edge-picks.
    if (rndx_smoke_fix && rndx_smoke_weight > 0.0f) {
      _222 = rndx_smoke_sum / rndx_smoke_weight;
    }
    // RenoDX: <<< [Patch: SmokeFix]
    _232 = max((((float4)(__3__36__0__0__g_offscreenParticleDepthQuarter.Load(int3(_213, _214, 0)))).x), (((float4)(__3__36__0__0__g_offscreenParticleDepthQuarter.Load(int3(_140, _141, 0)))).x));
    _235 = max(1e-07f, _232);
    if (or(((_188 * 1e+07f) <= _192), (_191 < (_188 / _235)))) {
      _257 = (_197 * 100.0f);
    } else {
      _257 = ((exp2(log2(abs(_217.w - _222.w) * _197) * 0.5f) * 4.0f) * saturate((1.0f - _222.w) + saturate(exp2(_192 * -0.014426949f))));
    }
    _258 = saturate(_257);  // [sem: _257_sat]
    _259 = _222.x - _217.x;
    _260 = _222.y - _217.y;
    _261 = _222.z - _217.z;
    _262 = _222.w - _217.w;
    _271 = (int)(_140) - (int)(_31);
    _272 = (int)(_141) - (int)(_32);
    _273 = (uint)((uint)(_271)) + (uint)(1);
    _274 = (uint)((uint)(_272)) * (uint)(6);
    _275 = (uint)((uint)(_274)) + (uint)((uint)(_271));
    _279 = (int)(_274) + (int)(_273);
    _283 = (uint)((uint)(_271)) + (uint)(2);
    _284 = (uint)((uint)(_274)) + (uint)((uint)(_283));
    _289 = (uint)((uint)((uint)(_272)) * (uint)(6)) + (uint)(6);
    _290 = (uint)((uint)(_289)) + (uint)((uint)(_271));
    _294 = (int)(_289) + (int)(_273);
    _298 = (uint)((uint)(_289)) + (uint)((uint)(_283));
    _302 = (uint)((uint)(_275)) + (uint)(12);
    _306 = (uint)((uint)(_275)) + (uint)(13);
    _310 = (uint)((uint)(_275)) + (uint)(14);
    _313 = max(max(max(max(max(max(max(max(max(0.0f, (_global_1[min((uint)(_275), 35u)])), (_global_1[min((uint)(_279), 35u)])), (_global_1[min((uint)(_284), 35u)])), (_global_1[min((uint)(_290), 35u)])), (_global_1[min((uint)(_294), 35u)])), (_global_1[min((uint)(_298), 35u)])), (_global_1[min((uint)(_302), 35u)])), (_global_1[min((uint)(_306), 35u)])), (_global_1[min((uint)(_310), 35u)]));
    if (!(_313 <= 0.0f)) {
      _317 = _nearFarProj.x;
      _353 = select((((_313 * 0.08f) + 1.0f) < ((_317 / max(1e-07f, max(max(max(max(max(max(max(max(max(0.0f, (_global_0[min((uint)(_275), 35u)])), (_global_0[min((uint)(_279), 35u)])), (_global_0[min((uint)(_284), 35u)])), (_global_0[min((uint)(_290), 35u)])), (_global_0[min((uint)(_294), 35u)])), (_global_0[min((uint)(_298), 35u)])), (_global_0[min((uint)(_302), 35u)])), (_global_0[min((uint)(_306), 35u)])), (_global_0[min((uint)(_310), 35u)])))) - _313)), 1.0f, 0.0f);
    } else {
      _353 = 0.0f;
    }
    _355 = _258 - (_353 * _258);
    _370 = or((!(((_258 * _262) + _217.w) == 1.0f)), or((!(((_258 * _261) + _217.z) == 0.0f)), or((!(((_258 * _259) + _217.x) == 0.0f)), (!(((_258 * _260) + _217.y) == 0.0f)))));
    _371 = select(_370, ((_355 * _259) + _217.x), 0.0f);
    _372 = select(_370, ((_355 * _260) + _217.y), 0.0f);
    _373 = select(_370, ((_355 * _261) + _217.z), 0.0f);
    _374 = select(_370, ((_355 * _262) + _217.w), 1.0f);
    _376 = _nearFarProj.x;
    _385 = 1.0f - exp2(max(0.0f, abs((_376 / max(1e-07f, _139.x)) - (_376 / _235))) * -1.442695f);
    _389 = (_371 * _206) + _136;
    _390 = (_372 * _206) + _205;
    _391 = (_373 * _206) + _137;
    _396 = (_374 * _136) + _371;
    _397 = (_374 * _205) + _372;
    _398 = (_374 * _137) + _373;
    _405 = ((_396 - _389) * 0.5f) + _389;
    _406 = ((_397 - _390) * 0.5f) + _390;
    _407 = ((_398 - _391) * 0.5f) + _391;
    _408 = (_139.x < _232);
    __3__38__0__1__g_sceneColorUAV[int2(_29, _30)] = float4((((select(_408, _396, _389) - _405) * _385) + _405), (((select(_408, _397, _390) - _406) * _385) + _406), (((select(_408, _398, _391) - _407) * _385) + _407), (_374 * _206));
  }
}
