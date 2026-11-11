// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 2.04.08]
// Description: Imports "../shared.h" for the Smoke Fix level and "smoke_fix.hlsl" for the sharper sample used at level 3.
#include "../shared.h"
#include "smoke_fix.hlsl"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float> __3__36__0__0__g_atmosphericScatteringDepth : register(t6, space36);

Texture2D<float4> __3__36__0__0__g_offScreenParticleAlphaBlendQuarter : register(t8, space36);

Texture2D<float2> __3__36__0__0__g_offscreenParticleDepth : register(t9, space36);

Texture2D<float2> __3__36__0__0__g_offscreenParticleDepthQuarter : register(t10, space36);

Texture2D<uint> __3__36__0__0__g_effectTileCoords : register(t12, space36);

RWTexture2D<float4> __3__38__0__1__g_sceneColorUAV : register(u0, space38);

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

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

static const int _global_0[4] = { 0, 1, 3, 2 };

[numthreads(8, 8, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  int _16;
  uint _20;
  uint _26;
  uint _27;
  float _33;
  float _34;
  int _38;
  int _40;
  float _66;
  float _67;
  int _68;
  int _69;
  int _70;
  float _75;
  float _76;
  int _77;
  int _78;
  int _79;
  float _167;
  float _46;
  float _47;
  float2 _49;
  int _50;
  int _51;
  float _62;
  float _64;
  int _72;
  uint _80;
  uint _81;
  int _83;
  int _87;
  float _98;
  float _100;
  float _101;
  float _102;
  float _106;
  float _107;
  bool _108;
  float _109;
  int _110;
  int _111;
  int _112;
  float _115;
  float _116;
  int _119;
  int _120;
  int _123;
  int _124;
  float4 _127;
  float4 _132;
  float _142;
  float _146;
  float _168;
  float _177;
  float _178;
  float _179;
  float _180;
  float _188;
  float _192;
  float _193;
  float _194;
  float _199;
  float _200;
  float _201;
  float _208;
  float _209;
  float _210;
  bool _211;
  int __loop_jump_target = -1;
  _16 = _effectTileDataSize.x;
  // [sem: _3__36__0__0__g_effectTileCoords_load]
  _20 = __3__36__0__0__g_effectTileCoords.Load(int3(((int)((uint)(SV_GroupID.x) % (uint)((uint)(_16)))), ((int)((uint)(SV_GroupID.x) / (uint)((uint)(_16)))), 0));
  _26 = (uint)((uint)((int)((uint)((uint)(_20.x)) >> 16) << 3)) + (uint)(SV_GroupThreadID.x);  // [sem: _3__36__0__0__g_effectTileCoords_load_derived]
  _27 = (uint)((uint)(((int)((uint)((uint)(_20.x)) << 3)) & 524280)) + (uint)(SV_GroupThreadID.y);  // [sem: _3__36__0__0__g_effectTileCoords_load_derived]
  _33 = _renderTargetSizeInv.x;
  _34 = _renderTargetSizeInv.y;
  _38 = _renderTargetSize.x;
  _40 = _renderTargetSize.y;
  if (((int)_38 > (int)_26) && ((int)_40 > (int)_27)) {
    _46 = __3__38__0__1__g_sceneColorUAV[int2(_26, _27)].x;
    _47 = __3__38__0__1__g_sceneColorUAV[int2(_26, _27)].z;
    _49 = __3__36__0__0__g_offscreenParticleDepth.Load(int3(_26, _27, 0));  // [sem: _3__36__0__0__g_offscreenParticleDepth_load]
    _50 = (int)(_26) / (int)(2);
    _51 = (int)(_27) / (int)(2);
    _62 = _nearFarProj.x;
    _64 = _62 / max(1e-07f, ((__3__36__0__0__g_atmosphericScatteringDepth.Load(int3(((int)((uint)((uint)((int)(_26) % (int)(2))) + (uint)((uint)((int)(_50) << 1)))), ((int)((uint)((uint)((int)(_27) % (int)(2))) + (uint)((uint)((int)(_51) << 1)))), 0))).x));
    _66 = 1.0f;
    _67 = 0.0f;
    _68 = -1;
    _69 = _50;
    _70 = _51;
    // RenoDX: >>> [Patch: SmokeFix] [Version: 2.04.08]
    // Description: This pass brings quarter-size particles (most smoke) up to half size. Near a depth
    //              edge the game copies the single quarter-size texel whose depth is closest to this
    //              pixel. The quarter grid has no depth of its own: each texel borrows one of its four
    //              half-size depths, a different one every frame (_global_0), so the copied texel
    //              changes from frame to frame. That is the blocks and the flicker around trees,
    //              roofs and characters. From Smoke Fix level 1, the same 3x3 texels the game already
    //              inspects are blended instead, weighted by depth match and by distance. When only
    //              one texel matches, the blend is that texel, so no separate fallback is needed.
    //              Only texels the game itself may read are read. Level 0 runs the game's dataflow.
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
      _75 = _66;
      _76 = _67;
      _77 = -1;
      _78 = _69;
      _79 = _70;
      while(true) {
        _80 = (uint)((uint)(_77)) + (uint)((uint)(_50));
        _81 = (uint)((uint)(_68)) + (uint)((uint)(_51));
        _83 = _frameNumber.x;
        _87 = _global_0[(((int)((uint)((uint)(_83)) + (uint)((uint)(_80)))) & 3)];
        _98 = _nearFarProj.x;
        _100 = _98 / max(1e-07f, ((__3__36__0__0__g_atmosphericScatteringDepth.Load(int3(((int)((uint)((uint)((int)(_87) % (int)(2))) + (uint)((uint)((uint)(_80)) << 1))), ((int)((uint)((uint)((int)(_87) / (int)(2))) + (uint)((uint)((uint)(_81)) << 1))), 0))).x));
        _101 = min(_64, _100);
        _102 = max(_64, _100);
        _106 = select((_102 > 0.0f), ((_102 - _101) / _102), 0.0f);
        // RenoDX: >>> [Patch: SmokeFix] [Version: 2.04.08]
        // Description: Adds this neighbour to the blend. _106 is the game's relative depth mismatch between
        //              this half-size pixel and the neighbour.
        if (rndx_smoke_fix) {
          int2 rndx_tap = int2((int)_80, (int)_81);
          if (all(rndx_tap >= 0) && all(rndx_tap < int2(rndx_quarter_width, rndx_quarter_height))) {
            // Distance from this pixel to the texel centre in quarter-size texels: 0.25, 0.75 or 1.25
            // per axis, so a tent of radius 1.5 covers the 3x3 and stays continuous from pixel to pixel.
            float2 rndx_distance = abs((float2((int)_26, (int)_27) + 0.5f) * 0.5f - (float2(rndx_tap) + 0.5f));
            // A 1% depth mismatch halves the weight, the same scale as the game's own 1% edge test.
            float rndx_tap_weight = max(0.0f, 1.5f - rndx_distance.x) * max(0.0f, 1.5f - rndx_distance.y) * exp2(-100.0f * _106);
            rndx_smoke_sum += rndx_tap_weight * __3__36__0__0__g_offScreenParticleAlphaBlendQuarter.Load(int3(rndx_tap, 0));
            rndx_smoke_weight += rndx_tap_weight;
          }
        }
        // RenoDX: <<< [Patch: SmokeFix]
        _107 = max(_76, _106);
        _108 = (_106 < _75);
        _109 = select(_108, _106, _75);
        _110 = select(_108, _80, _78);
        _111 = select(_108, _81, _79);
        _112 = (int)(_77) + (int)(1);
        if (!(_112 == 2)) {
          _75 = _109;
          _76 = _107;
          _77 = _112;
          _78 = _110;
          _79 = _111;
          continue;
        }
        break;
        break;
      }
      _72 = (int)(_68) + (int)(1);
      if (!(_72 == 2)) {
        _66 = _109;
        _67 = _107;
        _68 = _72;
        _69 = _110;
        _70 = _111;
        continue;
      }
      break;
      break;
    }
    _115 = __3__38__0__1__g_sceneColorUAV[int2(_26, _27)].y;
    _116 = __3__38__0__1__g_sceneColorUAV[int2(_26, _27)].w;
    _119 = _renderTargetSize.x;
    _120 = _renderTargetSize.y;
    _123 = min((int)(max((int)(_110), (int)(0))), (int)(_119));
    _124 = min((int)(max((int)(_111), (int)(0))), (int)(_120));
    // [sem: _3__36__0__0__g_offScreenParticleAlphaBlendQuarter_sample]
    _127 = __3__36__0__0__g_offScreenParticleAlphaBlendQuarter.Sample(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)(_26))) + 0.5f) * _33), ((((float)((int)(_27))) + 0.5f) * _34)));
    // RenoDX: >>> [Patch: SmokeFix] [Version: 2.04.08]
    // Description: At level 3 the smooth sample is taken with the sharper filter instead of the bilinear one.
    //              It reads one texel further out than the game does.
    if (rndx_smoke_level >= 3u) {
      int2 rndx_quarter_size = int2(rndx_quarter_width, rndx_quarter_height);
      float2 rndx_uv = float2(((((float)((int)(_26))) + 0.5f) * _33), ((((float)((int)(_27))) + 0.5f) * _34));
      _127 = SmokeFixSharpSample(__3__36__0__0__g_offScreenParticleAlphaBlendQuarter, rndx_uv * float2(rndx_quarter_size) - 0.5f, rndx_quarter_size);
    }
    // RenoDX: <<< [Patch: SmokeFix]
    _132 = __3__36__0__0__g_offScreenParticleAlphaBlendQuarter.Load(int3(_123, _124, 0));  // [sem: _3__36__0__0__g_offScreenParticleAlphaBlendQuarter_load]
    // RenoDX: >>> [Patch: SmokeFix] [Version: 2.04.08]
    // Description: Replaces the single copied texel with the blend. Colour is premultiplied and W is
    //              transmittance, so one set of weights serves all four channels. The game's own blend
    //              amount and depth ordering below are unchanged.
    if (rndx_smoke_fix && rndx_smoke_weight > 0.0f) {
      _132 = rndx_smoke_sum / rndx_smoke_weight;
    }
    // RenoDX: <<< [Patch: SmokeFix]
    _142 = max((((float2)(__3__36__0__0__g_offscreenParticleDepthQuarter.Load(int3(_123, _124, 0)))).x), (((float2)(__3__36__0__0__g_offscreenParticleDepthQuarter.Load(int3(_50, _51, 0)))).x));
    _146 = _98 / max(1e-07f, _142);
    if (((_98 * 1e+07f) <= _102) || (_101 < _146)) {
      _167 = (_107 * 100.0f);
    } else {
      _167 = ((exp2(log2(abs(_127.w - _132.w) * _107) * 0.5f) * 4.0f) * saturate((1.0f - _132.w) + saturate(exp2(_102 * -0.014426949f))));
    }
    _168 = saturate(_167);  // [sem: _167_sat]
    _177 = (_168 * (_132.x - _127.x)) + _127.x;
    _178 = (_168 * (_132.y - _127.y)) + _127.y;
    _179 = (_168 * (_132.z - _127.z)) + _127.z;
    _180 = (_168 * (_132.w - _127.w)) + _127.w;
    _188 = 1.0f - exp2(max(0.0f, abs((_98 / max(1e-07f, _49.x)) - _146)) * -1.442695f);
    _192 = (_177 * _116) + _46;
    _193 = (_178 * _116) + _115;
    _194 = (_179 * _116) + _47;
    _199 = (_180 * _46) + _177;
    _200 = (_180 * _115) + _178;
    _201 = (_180 * _47) + _179;
    _208 = ((_199 - _192) * 0.5f) + _192;
    _209 = ((_200 - _193) * 0.5f) + _193;
    _210 = ((_201 - _194) * 0.5f) + _194;
    _211 = (_49.x < _142);
    __3__38__0__1__g_sceneColorUAV[int2(_26, _27)] = float4((((select(_211, _199, _192) - _208) * _188) + _208), (((select(_211, _200, _193) - _209) * _188) + _209), (((select(_211, _201, _194) - _210) * _188) + _210), (_180 * _116));
  }
}
