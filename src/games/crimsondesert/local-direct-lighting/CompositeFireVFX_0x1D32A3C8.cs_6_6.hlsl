// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports "../shared.h" for the effective RenoDX option gates and injected constants used below; imports "local_light_common.hlsl" for the local-light color and saturation helper.
#include "../shared.h"
#include "local_light_common.hlsl"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
// RenoDX: >>> [Patch: SmokeFix] [Version: 2.04.08]
// Description: Imports the sharper sample used at Smoke Fix level 3.
#include "../vfx/smoke_fix.hlsl"
// RenoDX: <<< [Patch: SmokeFix]

Texture2D<float4> __3__36__0__0__g_inputSceneColor : register(t4, space36);

Texture2D<float> __3__36__0__0__g_sceneDepth : register(t5, space36);

Texture2D<float> __3__36__0__0__g_atmosphericScatteringDepth : register(t6, space36);

Texture2D<float4> __3__36__0__0__g_offScreenParticleAlphaBlend : register(t7, space36);

Texture2D<uint> __3__36__0__0__g_effectTileData : register(t11, space36);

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

[numthreads(16, 16, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  int _16;
  float _75;
  float _76;
  float _77;
  float _78;
  int _79;
  float _80;
  float _81;
  float _155;
  bool _185;
  int _19;
  float _22;
  float _23;
  float _24;
  float _25;
  int _29;
  int _30;
  float4 _44;
  float _54;
  float _55;
  float _56;
  float _57;
  float _63;
  float _65;
  float _85;
  float _91;
  float _93;
  float _94;
  float _95;
  float _102;
  bool _103;
  float _104;
  float _108;
  float _112;
  float _113;
  float _114;
  float _119;
  float _121;
  bool _122;
  float _124;
  float _126;
  int _127;
  float4 _132;
  float4 _137;
  float _156;
  float _165;
  float _166;
  float _167;
  float _168;
  float _189;
  float4 _191;
  int __loop_jump_target = -1;
  _16 = _renderTargetSize.x;
  if ((uint)_16 > (uint)(int)(SV_DispatchThreadID.x)) {
    _19 = _renderTargetSize.y;
    if ((uint)_19 > (uint)(int)(SV_DispatchThreadID.y)) {
      _22 = (float)((uint)(SV_DispatchThreadID.x));
      _23 = (float)((uint)(SV_DispatchThreadID.y));
      _24 = (float)((int)(_16));
      _25 = (float)((int)(_19));
      _29 = _effectTileDataSize.x;
      _30 = _effectTileDataSize.y;
      if (((((uint)(__3__36__0__0__g_effectTileData.Load(int3(((int)((uint)(((float)((int)(_29))) * (_22 / _24)))), ((int)((uint)(((float)((int)(_30))) * (_23 / _25)))), 0)))).x) & 3) == 0) {
        // [sem: _3__36__0__0__g_inputSceneColor_load]
        _44 = __3__36__0__0__g_inputSceneColor.Load(int3((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y), 0));
        __3__38__0__1__g_sceneColorUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_44.x, _44.y, _44.z, _44.w);
      } else {
        _54 = _renderTargetSizeInv.x;
        _55 = _renderTargetSizeInv.y;
        _56 = _54 * (_22 + 0.5f);
        _57 = _55 * (_23 + 0.5f);
        _63 = _nearFarProj.x;
        _65 = _63 / max(1e-07f, ((__3__36__0__0__g_sceneDepth.Sample(__0__4__0__0__g_staticPointClamp, float2(_56, _57))).x));
        _75 = _65;
        _76 = _65;
        _77 = _65;
        _78 = 0.0f;
        _79 = 0;
        _80 = _56;
        _81 = _57;
        // RenoDX: >>> [Patch: SmokeFix] [Version: 2.04.08]
        // Description: This pass brings the half-size particle layer up to full size. Like the quarter-to-half
        //              pass, near a depth edge it copies the one half-size texel whose depth is closest. From
        //              Smoke Fix level 2 the same four texels (this pixel's bilinear footprint) are blended
        //              instead, weighted by their bilinear share and by depth match. Below level 2 nothing here
        //              runs and the game's dataflow is unchanged.
        const uint rndx_smoke_level = SMOKE_FIX_LEVEL;
        float4 rndx_smoke_sum = 0.0f;
        float rndx_smoke_weight = 0.0f;
        // The closest depth match among the four texels, as a share of the farther depth. Read after the loop.
        float rndx_best_mismatch = 1.0f;
        // RenoDX: <<< [Patch: SmokeFix]
        while(true) {
          _85 = (((float)((int)((int)(_79) * (int)((int)((int)((int)((int)(SV_DispatchThreadID.y)) % (int)(2)) << 1) + (int)(-1))))) * (2.0f / _25)) + _57;
          _91 = _nearFarProj.x;
          _93 = _91 / max(1e-07f, ((__3__36__0__0__g_atmosphericScatteringDepth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_56, _85), 0.0f)).x));
          _94 = min(_76, _93);
          _95 = max(_77, _93);
          _102 = abs(_93 - _65);
          _103 = (_102 < _75);
          _104 = select(_103, _102, _75);
          _108 = (((float)((int)((int)((int)((int)((int)(SV_DispatchThreadID.x)) % (int)(2)) << 1) + (int)(-1)))) * (2.0f / _24)) + _56;
          _112 = _91 / max(1e-07f, ((__3__36__0__0__g_atmosphericScatteringDepth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_108, _85), 0.0f)).x));
          _113 = min(_94, _112);
          _114 = max(_95, _112);
          _119 = max(max(_78, select((_95 > 0.0f), ((_95 - _94) / _95), 0.0f)), select((_114 > 0.0f), ((_114 - _113) / _114), 0.0f));
          _121 = abs(_112 - _65);
          // RenoDX: >>> [Patch: SmokeFix] [Version: 2.04.08]
          // Description: Adds this row's two texels to the blend: the pixel's own column (_56) and the neighbour
          //              column (_108). The pixel sits a quarter texel from its own texel's centre, so the bilinear
          //              shares are 0.75 and 0.25 per axis. A 1% depth mismatch halves a texel's weight.
          //              The game later tests the picked texel for being exactly empty (0, 0, 0, 1) and leaves the
          //              pixel's scene colour as it is when it is. Two things keep that test working with a blend:
          //              a texel whose depth match is under 1/256 (about 8% away, another surface) is left out
          //              entirely, so smoke behind a character or wall cannot leak a vanishing amount onto it; and
          //              the sum and the weight add up in the same order, so a blend of empty texels divides to
          //              exactly (0, 0, 0, 1). If no texel is close enough, the weight stays 0 and the game's pick stands.
          if (rndx_smoke_level >= 1u) {
            rndx_best_mismatch = min(rndx_best_mismatch, min(_102 / max(max(_93, _65), 1e-6f), _121 / max(max(_112, _65), 1e-6f)));
          }
          if (rndx_smoke_level >= 2u) {
            float rndx_row_share = (_79 == 0) ? 0.75f : 0.25f;
            float rndx_match_own = exp2(-100.0f * _102 / max(max(_93, _65), 1e-6f));
            float rndx_match_next = exp2(-100.0f * _121 / max(max(_112, _65), 1e-6f));
            if (rndx_match_own >= 0.00390625f) {
              float rndx_weight_own = 0.75f * rndx_row_share * rndx_match_own;
              rndx_smoke_sum += rndx_weight_own * __3__36__0__0__g_offScreenParticleAlphaBlend.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_56, _85), 0.0f);
              rndx_smoke_weight += rndx_weight_own;
            }
            if (rndx_match_next >= 0.00390625f) {
              float rndx_weight_next = 0.25f * rndx_row_share * rndx_match_next;
              rndx_smoke_sum += rndx_weight_next * __3__36__0__0__g_offScreenParticleAlphaBlend.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_108, _85), 0.0f);
              rndx_smoke_weight += rndx_weight_next;
            }
          }
          // RenoDX: <<< [Patch: SmokeFix]
          _122 = (_121 < _104);
          _124 = select(_122, _108, select(_103, _56, _80));
          _126 = select(or(_122, _103), _85, _81);
          _127 = (int)(_79) + (int)(1);
          if (!(_127 == 2)) {
            _75 = select(_122, _121, _104);
            _76 = _113;
            _77 = _114;
            _78 = _119;
            _79 = _127;
            _80 = _124;
            _81 = _126;
            continue;
          }
          break;
          break;
        }
        // [sem: _3__36__0__0__g_offScreenParticleAlphaBlend_sampleLod]
        _132 = __3__36__0__0__g_offScreenParticleAlphaBlend.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_56, _57), 0.0f);
        // RenoDX: >>> [Patch: SmokeFix] [Version: 2.04.08]
        // Description: At level 3 the smooth sample is taken with the sharper filter instead of the bilinear one.
        if (rndx_smoke_level >= 3u) {
          uint rndx_half_width, rndx_half_height;
          __3__36__0__0__g_offScreenParticleAlphaBlend.GetDimensions(rndx_half_width, rndx_half_height);
          int2 rndx_half_size = int2(rndx_half_width, rndx_half_height);
          _132 = SmokeFixSharpSample(__3__36__0__0__g_offScreenParticleAlphaBlend, float2(_56, _57) * float2(rndx_half_size) - 0.5f, rndx_half_size);
        }
        // RenoDX: <<< [Patch: SmokeFix]
        // [sem: _3__36__0__0__g_offScreenParticleAlphaBlend_sampleLod]
        _137 = __3__36__0__0__g_offScreenParticleAlphaBlend.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_124, _126), 0.0f);
        // RenoDX: >>> [Patch: SmokeFix] [Version: 2.04.08]
        // Description: Replaces the single copied texel with the blend. The game's blend amount, its empty-texel
        //              test and everything after it are unchanged.
        if (rndx_smoke_level >= 2u && rndx_smoke_weight > 0.0f) {
          _137 = rndx_smoke_sum / rndx_smoke_weight;
        }
        // RenoDX: <<< [Patch: SmokeFix]
        // RenoDX: >>> [Patch: SmokeFix] [Version: 2.05.00]
        // Description: A pixel whose depth none of the four texels matches is a feature thinner than a
        //              half-size texel: a sliver of sky between pine needles, or a needle in front of sky.
        //              The game's pick then belongs to the other surface, so the sliver of sky gets the tree's
        //              smoke (none) and shows as a bright dot in front of a plume. For those pixels, from
        //              Smoke Fix level 1, look further out, one square ring of half-size texels at a time,
        //              and blend the depth matches of the first ring that has any. This variant reads no particle
        //              depth or material ID from the selected texel afterward, so keep its original coordinates.
        if (rndx_smoke_level >= 1u && rndx_best_mismatch > SMOKE_FIX_COMPOSITE_TRIGGER) {
          uint rndx_wide_width, rndx_wide_height;
          __3__36__0__0__g_offScreenParticleAlphaBlend.GetDimensions(rndx_wide_width, rndx_wide_height);
          const int2 rndx_home = int2(SV_DispatchThreadID.x, SV_DispatchThreadID.y) >> 1;
          const float2 rndx_position = (float2((int)SV_DispatchThreadID.x, (int)SV_DispatchThreadID.y) + 0.5f) * 0.5f;
          float4 rndx_wide_sum = 0.0f;
          float rndx_wide_weight = 0.0f;
          for (int rndx_ring = 1; rndx_ring <= SMOKE_FIX_COMPOSITE_REACH && rndx_wide_weight == 0.0f; ++rndx_ring) {
            // A ring has four sides of 2 * ring texels each.
            for (int rndx_side = 0; rndx_side < 4; ++rndx_side) {
              for (int rndx_along = -rndx_ring; rndx_along < rndx_ring; ++rndx_along) {
                int2 rndx_offset = (rndx_side == 0)   ? int2(rndx_along, -rndx_ring)
                                   : (rndx_side == 1) ? int2(rndx_ring, rndx_along)
                                   : (rndx_side == 2) ? int2(-rndx_along, rndx_ring)
                                                      : int2(-rndx_ring, -rndx_along);
                int2 rndx_tap = rndx_home + rndx_offset;
                if (all(rndx_tap >= 0) && all(rndx_tap < int2(rndx_wide_width, rndx_wide_height))) {
                  float rndx_depth = _nearFarProj.x / max(1e-07f, __3__36__0__0__g_atmosphericScatteringDepth.Load(int3(rndx_tap, 0)).x);
                  float rndx_far = max(_65, rndx_depth);
                  float rndx_mismatch = (rndx_far > 0.0f) ? ((rndx_far - min(_65, rndx_depth)) / rndx_far) : 0.0f;
                  if (rndx_mismatch <= SMOKE_FIX_DEPTH_MATCH) {
                    float2 rndx_distance = abs(rndx_position - (float2(rndx_tap) + 0.5f));
                    float2 rndx_tent = max(0.0f, (rndx_ring + 1.0f) - rndx_distance);
                    float rndx_tap_weight = rndx_tent.x * rndx_tent.y * exp2(-100.0f * rndx_mismatch);
                    rndx_wide_sum += rndx_tap_weight * __3__36__0__0__g_offScreenParticleAlphaBlend.Load(int3(rndx_tap, 0));
                    rndx_wide_weight += rndx_tap_weight;
                  }
                }
              }
            }
          }
          if (rndx_wide_weight > 0.0f) {
            _137 = rndx_wide_sum / rndx_wide_weight;
          }
        }
        // RenoDX: <<< [Patch: SmokeFix]
        if (!((_91 * 1e+07f) <= _114)) {
          _155 = ((_119 * 20.0f) * exp2(log2(abs(_132.w - _137.w)) * 0.5f));
        } else {
          _155 = ceil(_119);
        }
        _156 = saturate(_155);  // [sem: _155_sat]
        _165 = (_156 * (_137.x - _132.x)) + _132.x;
        _166 = (_156 * (_137.y - _132.y)) + _132.y;
        _167 = (_156 * (_137.z - _132.z)) + _132.z;
        _168 = (_156 * (_137.w - _132.w)) + _132.w;
        if (or((!(_168 == 1.0f)), or((!(_167 == 0.0f)), or((!(_165 == 0.0f)), (!(_166 == 0.0f)))))) {
          _185 = or((!(_137.w == 1.0f)), or((!(_137.z == 0.0f)), or((!(_137.x == 0.0f)), (!(_137.y == 0.0f)))));
        } else {
          _185 = false;
        }
        // RenoDX: >>> [Patch: LocalLightHueCorrection] [Version: 1.16.00]
        // Description: Corrects the resolved local-light RGB toward the configured warm-fire hue and saturation before
        //              the color reaches its alpha, geometry, or scene-composite consumers. Only the already-resolved
        //              X/Y/Z color channels are rewritten; the W channel and resource index remain untouched.
        //              The explicit neutral-settings gate performs no helper call or RGB write when hue is 0 and
        //              saturation is 1, so the disabled path is the native dataflow exactly.
        if (LOCAL_LIGHT_HUE_CORRECTION > 0.0f || abs(LOCAL_LIGHT_SATURATION - 1.0f) > 1e-6f) {
          float3 _rndx_local_light_corrected = ApplyLocalLightHueCorrection(
              float3(_165, _166, _167),
              LOCAL_LIGHT_HUE_CORRECTION,
              LOCAL_LIGHT_SATURATION);
          _165 = _rndx_local_light_corrected.x;
          _166 = _rndx_local_light_corrected.y;
          _167 = _rndx_local_light_corrected.z;
        }
        // RenoDX: <<< [Patch: LocalLightHueCorrection]
        _189 = select(_185, _168, 1.0f);
        // [sem: _3__36__0__0__g_inputSceneColor_load]
        _191 = __3__36__0__0__g_inputSceneColor.Load(int3((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y), 0));
        __3__38__0__1__g_sceneColorUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(((_191.x * _189) + select(_185, _165, 0.0f)), ((_191.y * _189) + select(_185, _166, 0.0f)), ((_191.z * _189) + select(_185, _167, 0.0f)), _191.w);
      }
    }
  }
}
