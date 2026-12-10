// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 2.07.00]
// Description: Read the exposure and white balance settings for the low-cost histogram.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float4> __3__36__0__0__g_sceneColorLightingOnlyForAwb : register(t80, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_vertexNormal : register(t65, space36);

RWStructuredBuffer<uint> __3__39__0__1__g_histogramUAV : register(u9, space39);

RWStructuredBuffer<uint> __3__39__0__1__g_histogram2UAV : register(u10, space39);

RWStructuredBuffer<uint> __3__39__0__1__g_histogramRUAV : register(u11, space39);

RWStructuredBuffer<uint> __3__39__0__1__g_histogramGUAV : register(u12, space39);

RWStructuredBuffer<uint> __3__39__0__1__g_histogramBUAV : register(u13, space39);

RWTexture2D<float3> __3__38__0__1__g_glareSourceUAV : register(u23, space38);

RWTexture2D<float3> __3__38__0__1__g_colorAdatationSourceUAV : register(u24, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b15, space35) {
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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b30, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__1__0__0__GlobalPushConstants : register(b0, space1) {
  float4 _textureSizeAndInvSize : packoffset(c000.x);
  float4 _blurParam : packoffset(c001.x);
  float4 _glareParam : packoffset(c002.x);
  float4 _renderParam : packoffset(c003.x);
  float4 _exposureParam : packoffset(c004.x);
  float4 _histogramParam : packoffset(c005.x);
  float4 _whiteBalance : packoffset(c006.x);
  float4 _glareBlurParam : packoffset(c007.x);
  float4 _preFrameViewPosition : packoffset(c008.x);
};

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

groupshared uint _global_0[256];
groupshared uint _global_1[256];
groupshared uint _global_2[256];
groupshared uint _global_3[256];
groupshared uint _global_4[256];
groupshared uint _global_5;
groupshared uint _global_6;
groupshared uint _global_7;

[numthreads(16, 16, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  float _28;
  float _29;
  float _30;
  float _31;
  float4 _34;
  float _39;
  float _40;
  float _41;
  float _42;
  uint2 _46;
  int _48;
  int _51;
  bool _62;
  float _64;
  float _67;
  int _71;
  float _75;
  float _81;
  float _94;
  float _95;
  float _96;
  float _172;
  float _173;
  float _174;
  float _98;
  bool _99;
  bool _102;
  float _104;
  float _105;
  float _109;
  float _116;
  float _117;
  float _118;
  float _127;
  float _130;
  float _131;
  float _132;
  float _133;
  float _140;
  float _141;
  float _142;
  int _144;
  float _150;
  float _151;
  float _152;
  float _153;
  float _164;
  float _165;
  float _167;
  uint _184;
  uint _186;
  uint _188;
  float _190;
  float _194;
  float _196;
  float _197;
  bool _201;
  float _205;
  float4 _208;
  bool _210;
  int _214;
  float _216;
  float _217;
  uint _232;
  uint _234;
  float _250;
  float _251;
  uint _271;
  uint _273;
  uint _275;
  int _279;
  int _282;
  int _287;
  int _291;
  int _295;
  _global_5 = 0;
  _global_6 = 0;
  _global_7 = 0;
  GroupMemoryBarrierWithGroupSync();
  _28 = _textureSizeAndInvSize.z;
  _29 = _textureSizeAndInvSize.w;
  _30 = _28 * (((float)((uint)(SV_DispatchThreadID.x))) + 0.5f);
  _31 = _29 * (((float)((uint)(SV_DispatchThreadID.y))) + 0.5f);
  _34 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_30, _31), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _39 = _bufferSizeAndInvSize.x;
  _40 = _bufferSizeAndInvSize.y;
  _41 = _39 * _30;
  _42 = _40 * _31;
  _46 = __3__36__0__0__g_stencil.Load(int3(((int)(_41)), ((int)(_42)), 0));  // [sem: _3__36__0__0__g_stencil_load]
  _48 = _46.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _51 = _46.x & 126;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _62 = (((int)((uint)(((((float4)(__3__36__0__0__g_vertexNormal.Load(int3(((int)((uint)(_41))), ((int)((uint)(_42))), 0)))).w) * 3.0f) + 0.5f))) == 3);
  _64 = __3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_30, _31), 0.0f);  // [sem: _3__36__0__0__g_depth_sampleLod]
  // RenoDX: >>> [Patch: GlareSourceFilteredExposure] [Version: 2.07.00]
  // Description: Use the adapted exposure for glare to keep frame-to-frame metering noise out of bloom.
  _67 = IMPROVED_AUTO_EXPOSURE >= 1 ? max(_exposure4.z, 0.001f) : _exposure0.y;
  // RenoDX: <<< [Patch: GlareSourceFilteredExposure]
  _71 = _isPhotosensitiveMode_isAllolwBlood;
  _75 = (min(_67, 25.0f) * 0.001f) * select(((_71 & 2) != 0), 0.02f, 1.0f);
  __3__38__0__1__g_glareSourceUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float3((_75 * _34.x), (_75 * _34.y), (_75 * _34.z));
  _81 = _glareParam.z;
  if (and((_51 == 64), (_81 > 0.5f))) {
    _94 = (_34.x * 3.0f);
    _95 = (_34.y * 3.0f);
    _96 = (_34.z * 3.0f);
  } else {
    _94 = (_34.x * 0.0001f);
    _95 = (_34.y * 0.0001f);
    _96 = (_34.z * 0.0001f);
  }
  _98 = _whiteBalance.w;
  _99 = (_98 > 0.001f);
  _102 = or(((uint)((int)(_48) + (int)(-105)) < (uint)2), or((_51 == 26), (_48 == 28)));
  _104 = (_34.x + _34.y) + _34.z;
  _105 = _104 * 0.33333334f;
  _109 = 1.5f - (saturate(_104 * 0.00033333333f) * 0.5f);
  _116 = (_109 * (_34.x - _105)) + _105;
  _117 = (_109 * (_34.y - _105)) + _105;
  _118 = (_109 * (_34.z - _105)) + _105;
  if (or(_102, _62)) {
    // RenoDX: >>> [Patch: GlareSourceFilteredExposure] [Version: 2.07.00]
    // Description: Apply the same exposure to the color adaptation source as to glare.
    _127 = _67;
    // RenoDX: <<< [Patch: GlareSourceFilteredExposure]
    _130 = ((_105 / max((((_116 + _117) + _118) * 0.33333334f), 0.0001f)) * 0.002f) * min(_127, 20.0f);
    _131 = _130 * _116;
    _132 = _130 * _117;
    _133 = _130 * _118;
    _140 = log2(_131 + 1.0f) * 24.26015f;
    _141 = log2(_132 + 1.0f) * 24.26015f;
    _142 = log2(_133 + 1.0f) * 24.26015f;
    _144 = _isPhotosensitiveMode_isAllolwBlood;
    _150 = saturate(dot(float3(_131, _132, _133), float3(0.212671f, 0.71516f, 0.072169f)) * 50.0f);  // [sem: expr_sat]
    _151 = _140 * _140;
    _152 = _141 * _141;
    _153 = _142 * _142;
    _164 = _renderParam.z;
    _165 = _renderParam.w;
    _167 = select(_102, _164, _165) * select(((_144 & 2) != 0), 0.02f, 1.0f);
    _172 = (_167 * ((_150 * (_131 - _151)) + _151));
    _173 = (_167 * ((_150 * (_132 - _152)) + _152));
    _174 = (_167 * ((_150 * (_133 - _153)) + _153));
  } else {
    _172 = 0.0f;
    _173 = 0.0f;
    _174 = 0.0f;
  }
  __3__38__0__1__g_colorAdatationSourceUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float3(_172, _173, _174);
  _global_0[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
  _global_1[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
  if (_99) {
    _global_2[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
    _global_3[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
    _global_4[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
  }
  InterlockedMax(_global_5, (uint)((uint)((int)(uint)((int)(_48 == 0)))), _184);
  InterlockedMax(_global_6, (uint)((uint)((int)(uint)(_62))), _186);
  InterlockedMax(_global_7, (uint)((uint)((int)(uint)(_102))), _188);
  GroupMemoryBarrierWithGroupSync();
  _190 = _bufferSizeAndInvSize.y;
  _194 = _viewPos.w;
  _196 = max(0.0f, (_194 + -16.0f));
  _197 = (float)((int)((int)((uint)(_190 * _31))));
  _201 = and((!(_197 <= _196)), (!(_197 >= (_190 - _196))));
  _205 = dot(float3(select(_201, _34.x, 0.0f), select(_201, _34.y, 0.0f), select(_201, _34.z, 0.0f)), float3(0.212671f, 0.71516f, 0.072169f));
  // [sem: _3__36__0__0__g_sceneColorLightingOnlyForAwb_sampleLod]
  _208 = __3__36__0__0__g_sceneColorLightingOnlyForAwb.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_30, _31), 0.0f);
  _210 = (_208.w > 0.0f);  // [sem: _3__36__0__0__g_sceneColorLightingOnlyForAwb_sampleLod_derived]
  _214 = select(or((_64.x < 1e-07f), (_64.x == 1.0f)), 1, 4);
  // RenoDX: >>> [Patch: PerceptualAEHistogramMetering] [Version: 2.07.00]
  // Description: Meter uncropped scene luminance with the center weighting used by Perceptual
  // exposure. Retain the game's sky and foreground weights at the edges of the frame.
  [branch]
  if (IMPROVED_AUTO_EXPOSURE == 2) {
    _205 = renodx::color::yf::from::BT709(_34.rgb);
    float2 meterOffset = float2(_30, _31) - 0.5f;
    const float meterSigma = 0.25f;
    float centerWeight = exp(-0.5f * dot(meterOffset, meterOffset) / (meterSigma * meterSigma));
    _214 = max(_214, (int)round((float)_214 * centerWeight * 4.0f));
  }
  // RenoDX: <<< [Patch: PerceptualAEHistogramMetering]
  _216 = _histogramParam.x;
  _217 = _histogramParam.y;
  InterlockedAdd(_global_1[min((uint)(((int)((uint)(saturate((log2(dot(float3(_94, _95, _96), float3(0.212671f, 0.71516f, 0.072169f))) * _216) + _217) * 255.0f)))), 255u)], (uint)((uint)(_214)), _232);
  InterlockedAdd(_global_0[min((uint)(((int)((uint)(saturate((log2(_205) * _216) + _217) * 255.0f)))), 255u)], (uint)((uint)(_214)), _234);
  if (and(((uint)((int)(_48) + (int)(-51)) > (uint)16), and((!(_64.x == 1.0f)), and((!(_64.x < 1e-07f)), _99)))) {
    _250 = _histogramParam.x;
    _251 = _histogramParam.y;
    // RenoDX: >>> [Patch: AWBNeutralHistogramFallback] [Version: 2.07.00]
    // Description: Disabling white balance gives all three channels the same luminance bin.
    // Hero lights use that neutral correction. Disabling those lights too leaves the bins empty.
    if (DISABLE_AWB > 0.0f) {
      if (DISABLE_HERO_LIGHTS < 0.5f) {
        uint neutralBin = (uint)(saturate(log2(_205) * _250 + _251) * 255.0f);
        InterlockedAdd(_global_2[neutralBin], (uint)_214, _271);
        InterlockedAdd(_global_3[neutralBin], (uint)_214, _273);
        InterlockedAdd(_global_4[neutralBin], (uint)_214, _275);
      }
    } else {
      InterlockedAdd(_global_2[min((uint)(((int)((uint)(saturate((log2(select(_210, _208.x, _205)) * _250) + _251) * 255.0f)))), 255u)], (uint)((uint)(_214)), _271);
      InterlockedAdd(_global_3[min((uint)(((int)((uint)(saturate((log2(select(_210, _208.y, _205)) * _250) + _251) * 255.0f)))), 255u)], (uint)((uint)(_214)), _273);
      InterlockedAdd(_global_4[min((uint)(((int)((uint)(saturate((log2(select(_210, _208.z, _205)) * _250) + _251) * 255.0f)))), 255u)], (uint)((uint)(_214)), _275);
    }
    // RenoDX: <<< [Patch: AWBNeutralHistogramFallback]
  }
  GroupMemoryBarrierWithGroupSync();
  InterlockedAdd(__3__39__0__1__g_histogram2UAV[(int)(SV_GroupIndex)], (_global_1[min((uint)((int)(SV_GroupIndex)), 255u)]), _279);
  InterlockedAdd(__3__39__0__1__g_histogramUAV[(int)(SV_GroupIndex)], (_global_0[min((uint)((int)(SV_GroupIndex)), 255u)]), _282);
  if (_99) {
    InterlockedAdd(__3__39__0__1__g_histogramRUAV[(int)(SV_GroupIndex)], (_global_2[min((uint)((int)(SV_GroupIndex)), 255u)]), _287);
    InterlockedAdd(__3__39__0__1__g_histogramGUAV[(int)(SV_GroupIndex)], (_global_3[min((uint)((int)(SV_GroupIndex)), 255u)]), _291);
    InterlockedAdd(__3__39__0__1__g_histogramBUAV[(int)(SV_GroupIndex)], (_global_4[min((uint)((int)(SV_GroupIndex)), 255u)]), _295);
  }
}
