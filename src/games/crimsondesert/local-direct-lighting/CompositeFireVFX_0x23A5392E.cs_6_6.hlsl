// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports "../shared.h" for the effective RenoDX option gates and injected constants used below; imports "local_light_common.hlsl" for the local-light color and saturation helper.
#include "../shared.h"
#include "local_light_common.hlsl"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
// RenoDX: >>> [Patch: SmokeFix] [Version: 2.04.08]
// Description: Imports the sharper sample used at Smoke Fix level 3.
#include "../vfx/smoke_fix.hlsl"
// RenoDX: <<< [Patch: SmokeFix]

Texture2D<float4> __3__36__0__0__g_inputSceneColor : register(t2, space36);

Texture2D<float> __3__36__0__0__g_sceneDepth : register(t3, space36);

Texture2D<float> __3__36__0__0__g_atmosphericScatteringDepth : register(t4, space36);

Texture2D<float4> __3__36__0__0__g_offScreenParticleAlphaBlend : register(t5, space36);

Texture2D<float2> __3__36__0__0__g_offscreenParticleDepth : register(t7, space36);

Texture2D<float2> __3__36__0__0__g_offscreenParticleDepthQuarter : register(t13, space36);

Texture2D<uint> __3__36__0__0__g_effectTileCoords : register(t15, space36);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u0, space38);

RWTexture2D<uint> __3__38__0__1__g_materialIdUAV : register(u10, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b3, space35) {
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
  uint _24;
  uint _30;
  uint _31;
  float _67;
  int _68;
  float _69;
  float _70;
  float _71;
  float _72;
  float _73;
  float _177;
  bool _207;
  bool _237;
  float _238;
  float _239;
  float _240;
  float _241;
  float _46;
  float _47;
  float _55;
  float _56;
  float _57;
  float _77;
  float _85;
  float _86;
  float _87;
  float _94;
  bool _95;
  float _96;
  float _100;
  float _104;
  float _105;
  float _106;
  float _111;
  float _113;
  bool _114;
  float _116;
  float _118;
  int _119;
  float4 _124;
  float4 _129;
  float2 _135;
  float2 _137;
  float2 _140;
  float _178;
  float _187;
  float _188;
  float _189;
  float _190;
  float _208;
  float _209;
  float _210;
  float _211;
  float4 _224;
  float _233;
  float _234;
  float _235;
  int _260;
  int _268;
  int __loop_jump_target = -1;
  // [sem: _3__36__0__0__g_effectTileCoords_load]
  _24 = __3__36__0__0__g_effectTileCoords.Load(int3(((int)((uint)(SV_GroupID.x) % (uint)((uint)(_effectTileDataSize.x)))), ((int)((uint)(SV_GroupID.x) / (uint)((uint)(_effectTileDataSize.x)))), 0));
  _30 = (uint)((uint)((int)((uint)((uint)(_24.x)) >> 16) << 4)) + (uint)(SV_GroupThreadID.x);  // [sem: _3__36__0__0__g_effectTileCoords_load_derived]
  _31 = (uint)((uint)(((int)((uint)((uint)(_24.x)) << 4)) & 1048560)) + (uint)(SV_GroupThreadID.y);  // [sem: _3__36__0__0__g_effectTileCoords_load_derived]
  if ((uint)_renderTargetSize.x > (uint)_30) {
    if ((uint)_renderTargetSize.y > (uint)_31) {
      _46 = _renderTargetSizeInv.x * (((float)((uint)((uint)(_30)))) + 0.5f);
      _47 = _renderTargetSizeInv.y * (((float)((uint)((uint)(_31)))) + 0.5f);
      _55 = _nearFarProj.x / max(1e-07f, ((__3__36__0__0__g_sceneDepth.Sample(__0__4__0__0__g_staticPointClamp, float2(_46, _47))).x));
      _56 = (float)((int)(_renderTargetSize.x));
      _57 = (float)((int)(_renderTargetSize.y));
      _67 = _55;
      _68 = 0;
      _69 = _55;
      _70 = _55;
      _71 = 0.0f;
      _72 = _46;
      _73 = _47;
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
        _77 = (((float)((int)((int)(_68) * (int)((int)((int)((int)(_31) % (int)(2)) << 1) + (int)(-1))))) * (2.0f / _57)) + _47;
        _85 = _nearFarProj.x / max(1e-07f, ((__3__36__0__0__g_atmosphericScatteringDepth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_46, _77), 0.0f)).x));
        _86 = min(_69, _85);
        _87 = max(_70, _85);
        _94 = abs(_85 - _55);
        _95 = (_94 < _67);
        _96 = select(_95, _94, _67);
        _100 = (((float)((int)((int)((int)((int)(_30) % (int)(2)) << 1) + (int)(-1)))) * (2.0f / _56)) + _46;
        _104 = _nearFarProj.x / max(1e-07f, ((__3__36__0__0__g_atmosphericScatteringDepth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_100, _77), 0.0f)).x));
        _105 = min(_86, _104);
        _106 = max(_87, _104);
        _111 = max(max(_71, select((_87 > 0.0f), ((_87 - _86) / _87), 0.0f)), select((_106 > 0.0f), ((_106 - _105) / _106), 0.0f));
        _113 = abs(_104 - _55);
        // RenoDX: >>> [Patch: SmokeFix] [Version: 2.04.08]
        // Description: Adds this row's two texels to the blend: the pixel's own column (_46) and the neighbour
        //              column (_100). The pixel sits a quarter texel from its own texel's centre, so the bilinear
        //              shares are 0.75 and 0.25 per axis. A 1% depth mismatch halves a texel's weight.
        //              The game later tests the picked texel for being exactly empty (0, 0, 0, 1) and skips the
        //              pixel and its material id write when it is. Two things keep that test working with a blend:
        //              a texel whose depth match is under 1/256 (about 8% away, another surface) is left out
        //              entirely, so smoke behind a character or wall cannot leak a vanishing amount onto it; and
        //              the sum and the weight add up in the same order, so a blend of empty texels divides to
        //              exactly (0, 0, 0, 1). If no texel is close enough, the weight stays 0 and the game's pick stands.
        if (rndx_smoke_level >= 1u) {
          rndx_best_mismatch = min(rndx_best_mismatch, min(_94 / max(max(_85, _55), 1e-6f), _113 / max(max(_104, _55), 1e-6f)));
        }
        if (rndx_smoke_level >= 2u) {
          float rndx_row_share = (_68 == 0) ? 0.75f : 0.25f;
          float rndx_match_own = exp2(-100.0f * _94 / max(max(_85, _55), 1e-6f));
          float rndx_match_next = exp2(-100.0f * _113 / max(max(_104, _55), 1e-6f));
          if (rndx_match_own >= 0.00390625f) {
            float rndx_weight_own = 0.75f * rndx_row_share * rndx_match_own;
            rndx_smoke_sum += rndx_weight_own * __3__36__0__0__g_offScreenParticleAlphaBlend.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_46, _77), 0.0f);
            rndx_smoke_weight += rndx_weight_own;
          }
          if (rndx_match_next >= 0.00390625f) {
            float rndx_weight_next = 0.25f * rndx_row_share * rndx_match_next;
            rndx_smoke_sum += rndx_weight_next * __3__36__0__0__g_offScreenParticleAlphaBlend.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_100, _77), 0.0f);
            rndx_smoke_weight += rndx_weight_next;
          }
        }
        // RenoDX: <<< [Patch: SmokeFix]
        _114 = (_113 < _96);
        _116 = select(_114, _100, select(_95, _46, _72));
        _118 = select((_114 || _95), _77, _73);
        _119 = (int)(_68) + (int)(1);
        if (!(_119 == 2)) {
          _67 = select(_114, _113, _96);
          _68 = _119;
          _69 = _105;
          _70 = _106;
          _71 = _111;
          _72 = _116;
          _73 = _118;
          continue;
        }
        // [sem: _3__36__0__0__g_offScreenParticleAlphaBlend_sampleLod]
        _124 = __3__36__0__0__g_offScreenParticleAlphaBlend.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_46, _47), 0.0f);
        // RenoDX: >>> [Patch: SmokeFix] [Version: 2.04.08]
        // Description: At level 3 the smooth sample is taken with the sharper filter instead of the bilinear one.
        if (rndx_smoke_level >= 3u) {
          uint rndx_half_width, rndx_half_height;
          __3__36__0__0__g_offScreenParticleAlphaBlend.GetDimensions(rndx_half_width, rndx_half_height);
          int2 rndx_half_size = int2(rndx_half_width, rndx_half_height);
          _124 = SmokeFixSharpSample(__3__36__0__0__g_offScreenParticleAlphaBlend, float2(_46, _47) * float2(rndx_half_size) - 0.5f, rndx_half_size);
        }
        // RenoDX: <<< [Patch: SmokeFix]
        // [sem: _3__36__0__0__g_offScreenParticleAlphaBlend_sampleLod]
        _129 = __3__36__0__0__g_offScreenParticleAlphaBlend.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_116, _118), 0.0f);
        // RenoDX: >>> [Patch: SmokeFix] [Version: 2.04.08]
        // Description: Replaces the single copied texel with the blend. The game's blend amount, its empty-texel
        //              test and everything after it are unchanged.
        if (rndx_smoke_level >= 2u && rndx_smoke_weight > 0.0f) {
          _129 = rndx_smoke_sum / rndx_smoke_weight;
        }
        // RenoDX: <<< [Patch: SmokeFix]
        // RenoDX: >>> [Patch: SmokeFix] [Version: 2.05.00]
        // Description: A pixel whose depth none of the four texels matches is a feature thinner than a
        //              half-size texel: a sliver of sky between pine needles, or a needle in front of sky.
        //              The game's pick then belongs to the other surface, so the sliver of sky gets the tree's
        //              smoke (none) and shows as a bright dot in front of a plume. For those pixels, from
        //              Smoke Fix level 1, look further out, one square ring of half-size texels at a time,
        //              and blend the depth matches of the first ring that has any. The nearest of them also
        //              supplies the particle depth and material ID used later in this pass.
        if (rndx_smoke_level >= 1u && rndx_best_mismatch > SMOKE_FIX_COMPOSITE_TRIGGER) {
          uint rndx_wide_width, rndx_wide_height;
          __3__36__0__0__g_offScreenParticleAlphaBlend.GetDimensions(rndx_wide_width, rndx_wide_height);
          const int2 rndx_home = int2(_30, _31) >> 1;
          const float2 rndx_position = (float2((int)_30, (int)_31) + 0.5f) * 0.5f;
          float4 rndx_wide_sum = 0.0f;
          float rndx_wide_weight = 0.0f;
          float rndx_wide_near = 3.4028235e+38f;
          int2 rndx_wide_pick = rndx_home;
          for (int rndx_ring = 1; rndx_ring <= SMOKE_FIX_COMPOSITE_REACH && rndx_wide_weight == 0.0f; ++rndx_ring) {
            // A ring has four sides of 2 * ring texels each.
            for (int rndx_i = 0; rndx_i < 8 * rndx_ring; ++rndx_i) {
              int rndx_side = rndx_i / (2 * rndx_ring);
              int rndx_along = rndx_i - rndx_side * 2 * rndx_ring - rndx_ring;
              int2 rndx_offset = (rndx_side == 0)   ? int2(rndx_along, -rndx_ring)
                                 : (rndx_side == 1) ? int2(rndx_ring, rndx_along)
                                 : (rndx_side == 2) ? int2(-rndx_along, rndx_ring)
                                                    : int2(-rndx_ring, -rndx_along);
              int2 rndx_tap = rndx_home + rndx_offset;
              if (all(rndx_tap >= 0) && all(rndx_tap < int2(rndx_wide_width, rndx_wide_height))) {
                float rndx_depth = _nearFarProj.x / max(1e-07f, __3__36__0__0__g_atmosphericScatteringDepth.Load(int3(rndx_tap, 0)).x);
                float rndx_far = max(_55, rndx_depth);
                float rndx_mismatch = (rndx_far > 0.0f) ? ((rndx_far - min(_55, rndx_depth)) / rndx_far) : 0.0f;
                if (rndx_mismatch <= SMOKE_FIX_DEPTH_MATCH) {
                  float2 rndx_distance = abs(rndx_position - (float2(rndx_tap) + 0.5f));
                  float2 rndx_tent = max(0.0f, (rndx_ring + 1.0f) - rndx_distance);
                  float rndx_tap_weight = rndx_tent.x * rndx_tent.y * exp2(-100.0f * rndx_mismatch);
                  rndx_wide_sum += rndx_tap_weight * __3__36__0__0__g_offScreenParticleAlphaBlend.Load(int3(rndx_tap, 0));
                  rndx_wide_weight += rndx_tap_weight;
                  float rndx_range = dot(rndx_distance, rndx_distance);
                  if (rndx_range < rndx_wide_near) {
                    rndx_wide_near = rndx_range;
                    rndx_wide_pick = rndx_tap;
                  }
                }
              }
            }
          }
          if (rndx_wide_weight > 0.0f) {
            _129 = rndx_wide_sum / rndx_wide_weight;
            _116 = (float2(rndx_wide_pick).x + 0.5f) / float(rndx_wide_width);
            _118 = (float2(rndx_wide_pick).y + 0.5f) / float(rndx_wide_height);
          }
        }
        // RenoDX: <<< [Patch: SmokeFix]
        // [sem: _3__36__0__0__g_offscreenParticleDepth_sampleLod]
        _135 = __3__36__0__0__g_offscreenParticleDepth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_46, _47), 0.0f);
        // [sem: _3__36__0__0__g_offscreenParticleDepth_sampleLod]
        _137 = __3__36__0__0__g_offscreenParticleDepth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_116, _118), 0.0f);
        // [sem: _3__36__0__0__g_offscreenParticleDepthQuarter_sampleLod]
        _140 = __3__36__0__0__g_offscreenParticleDepthQuarter.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_46, _47), 0.0f);
        if (((_nearFarProj.x * 1e+07f) <= _106) || (_105 < (_nearFarProj.x / max(1e-07f, max((((float2)(__3__36__0__0__g_offscreenParticleDepth.Load(int3(_30, _31, 0)))).x), (((float2)(__3__36__0__0__g_offscreenParticleDepthQuarter.Load(int3(((int)((_56 * 0.5f) * _116)), ((int)((_57 * 0.5f) * _118)), 0)))).x)))))) {
          _177 = (_111 * 100.0f);
        } else {
          _177 = ((exp2(log2(abs(_124.w - _129.w) * _111) * 0.5f) * 4.0f) * saturate((1.0f - _129.w) + saturate(exp2(_106 * -0.014426949f))));
        }
        _178 = saturate(_177);  // [sem: _177_sat]
        _187 = (_178 * (_129.x - _124.x)) + _124.x;
        _188 = (_178 * (_129.y - _124.y)) + _124.y;
        _189 = (_178 * (_129.z - _124.z)) + _124.z;
        _190 = (_178 * (_129.w - _124.w)) + _124.w;
        if ((!(_190 == 1.0f)) || ((!(_189 == 0.0f)) || ((!(_187 == 0.0f)) || (!(_188 == 0.0f))))) {
          _207 = ((!(_129.w == 1.0f)) || ((!(_129.z == 0.0f)) || ((!(_129.x == 0.0f)) || (!(_129.y == 0.0f)))));
        } else {
          _207 = false;
        }
        _208 = select(_207, _187, 0.0f);
        _209 = select(_207, _188, 0.0f);
        _210 = select(_207, _189, 0.0f);
        // RenoDX: >>> [Patch: LocalLightHueCorrection] [Version: 1.16.00]
        // Description: Corrects the resolved local-light RGB toward the configured warm-fire hue and saturation before
        //              the color reaches its alpha, geometry, or scene-composite consumers. Only the already-resolved
        //              X/Y/Z color channels are rewritten; the W channel and resource index remain untouched.
        //              The explicit neutral-settings gate performs no helper call or RGB write when hue is 0 and
        //              saturation is 1, so the disabled path is the native dataflow exactly.
        if (LOCAL_LIGHT_HUE_CORRECTION > 0.0f || abs(LOCAL_LIGHT_SATURATION - 1.0f) > 1e-6f) {
          float3 _rndx_local_light_corrected = ApplyLocalLightHueCorrection(
              float3(_208, _209, _210),
              LOCAL_LIGHT_HUE_CORRECTION,
              LOCAL_LIGHT_SATURATION);
          _208 = _rndx_local_light_corrected.x;
          _209 = _rndx_local_light_corrected.y;
          _210 = _rndx_local_light_corrected.z;
        }
        // RenoDX: <<< [Patch: LocalLightHueCorrection]
        _211 = select(_207, _190, 1.0f);
        _224 = __3__36__0__0__g_inputSceneColor.Load(int3(_30, _31, 0));  // [sem: _3__36__0__0__g_inputSceneColor_load]
        if (_224.w == 0.0f) {
          _233 = __3__38__0__1__g_sceneColorUAV[int2(_30, _31)].x;
          _234 = __3__38__0__1__g_sceneColorUAV[int2(_30, _31)].y;
          _235 = __3__38__0__1__g_sceneColorUAV[int2(_30, _31)].z;
          _237 = _207;
          _238 = _233;
          _239 = _234;
          _240 = _235;
          _241 = 0.0f;  // [sem: _3__36__0__0__g_inputSceneColor_load_derived]
        } else {
          _237 = true;
          _238 = _224.x;
          _239 = _224.y;
          _240 = _224.z;
          _241 = _224.w;  // [sem: _3__36__0__0__g_inputSceneColor_load_derived]
        }
        __3__38__0__1__g_sceneColorUAV[int2(_30, _31)] = float4(((_238 * _211) + _208), ((_239 * _211) + _209), ((_240 * _211) + _210), (min(_211, saturate(1.0f - (dot(float3(_208, _209, _210), float3(0.212671f, 0.71516f, 0.072169f)) * 0.1f))) * saturate(1.0f - _241)));
        if (_237) {
          _260 = select(((_135.y == 0.0f) && (_140.y == 0.0f)), 0, select((((_135.y == 28.0f) || (_137.y == 28.0f)) || (_140.y == 28.0f)), 28, select(((_135.y == 27.0f) || (_137.y == 27.0f)), 27, 26)));
          if (!((_260 != 26) && ((uint)((int)(_260) + (int)(-27)) > (uint)1))) {
            _268 = __3__38__0__1__g_materialIdUAV[int2(_30, _31)];
            __3__38__0__1__g_materialIdUAV[int2(_30, _31)] = ((int)(_268 & 128) | (int)(_260));
          }
        }
        break;
      }
    }
  }
}
