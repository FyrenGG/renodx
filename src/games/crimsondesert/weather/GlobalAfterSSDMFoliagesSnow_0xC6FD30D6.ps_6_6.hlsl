// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 2.04.03]
// Description: Imports the shared RenoDX option macros used by the Foliage Snow Patch Fix; this declaration changes no native output by itself.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

struct SceneCaptureTransform {
  column_major float4x4 _captureMatrix;
  column_major float4x4 _captureMatrixInv;
  column_major float4x4 _captureMatrixTexScale;
  column_major float4x4 _captureMatrixInvTexScale;
  column_major float4x4 _captureMatrixRelative;
  column_major float4x4 _captureMatrixRelativePrev;
  column_major float4x4 _captureMatrixRelativeTexScale;
  column_major float4x4 _captureMatrixRelativeInvTexScale;
  float4 _captureMatrixRelativePosition;
  float4 _captureMatrixRelativePositionPrev;
  float4 _captureFrustumPlanes[6];
};


Texture2D<float4> __3__36__0__0__g_captureScene : register(t3, space36);

Texture2D<float4> __3__36__0__0__g_terrainMeshHeightDepth : register(t47, space36);

Texture2D<float4> __3__36__0__0__g_climateTex1 : register(t0, space36);

Texture2D<float4> __3__36__0__0__g_puddleNoise : register(t7, space36);

Texture2D<float4> __3__36__0__0__g_puddleMask : register(t16, space36);

Texture2D<float4> __3__36__0__0__g_depth : register(t36, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t23, space36);

RWTexture2D<uint16_t> __3__38__0__1__g_sceneDecalMaskUAV : register(u17, space38);

RWTexture2D<uint4> __3__38__0__1__g_gbufferBaseColorUAV : register(u1, space38);

RWTexture2D<float4> __3__38__0__1__g_gbufferNormalUAV : register(u2, space38);

RWTexture2D<uint2> __3__38__0__1__g_materialIdStencilUAV : register(u4, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b17, space35) {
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

cbuffer __3__35__0__0__SceneCaptureConstantBuffer : register(b25, space35) {
  SceneCaptureTransform _sceneCapture[2] : packoffset(c000.x);
};

cbuffer __3__35__0__0__WeatherConstantBuffer : register(b42, space35) {
  float _rain : packoffset(c000.x);
  float _windSpeed : packoffset(c000.y);
  float _puddleRate : packoffset(c000.z);
  float _humidity : packoffset(c000.w);
  float _puddleScale : packoffset(c001.x);
  float2 _windDir : packoffset(c001.y);
  float _snowAmount : packoffset(c001.w);
  float _snowDetail : packoffset(c002.x);
  float _iceRate : packoffset(c002.y);
  float _snowRate : packoffset(c002.z);
  uint _weatherCheckFlag : packoffset(c002.w);
  float2 _climateTextureOnePixelMeter : packoffset(c003.x);
  float2 _cloudScroll : packoffset(c003.z);
  int2 _climateTextureSize : packoffset(c004.x);
  float _heightScaleMin : packoffset(c004.z);
  float _heightScaleMax : packoffset(c004.w);
  float _temperatureSnowStart : packoffset(c005.x);
  float _temperatureSnowEnd : packoffset(c005.y);
  float _temperatureDeformableSnowStart : packoffset(c005.z);
  float _tempeartureDeformableSnowEnd : packoffset(c005.w);
  float _rainDropletAmount : packoffset(c006.x);
  float _rainDropletRate : packoffset(c006.y);
  float _puddleCloudAltitude : packoffset(c006.z);
  float _puddleCloudThickenss : packoffset(c006.w);
  float _windSpeedExceptAltitude : packoffset(c007.x);
  float3 _weatherConstantBufferDummy : packoffset(c007.y);
};

cbuffer __3__1__0__0__WeatherShadingConstants : register(b1, space1) {
  int4 _paramWeather : packoffset(c000.x);
  float4 _paramShading : packoffset(c001.x);
  int2 _readBackBufferSize : packoffset(c002.x);
  float _readBackFieldSize : packoffset(c002.z);
  int _enableSandAO : packoffset(c002.w);
  float4 _blurSourceSize : packoffset(c003.x);
  float4 _blurTargetSize : packoffset(c004.x);
  float2 _paramGlobalSand : packoffset(c005.x);
};

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

// RenoDX: >>> [Patch: FoliageSnowCoverEdge] [Version: 2.04.03]
// Description: Helpers for the cover edge below. RenodxFoliageSnowLeafKey turns the three colour bytes of
// the G-buffer base colour (leaf texture detail, so it moves with the leaf) into a value in 0..1; the
// wide cover helper averages the cover mask over a 16-tap disk of radius 10% of the screen height; the
// exposure helper rounds the cover to 4 steps with the leaf value as the rounding offset.
float RenodxFoliageSnowLeafKey(uint baseColorX, uint baseColorY) {
  float luma = (0.3f * (float)(baseColorX & 255u) + 0.6f * (float)((baseColorX >> 8) & 255u) + 0.1f * (float)((baseColorY >> 8) & 255u)) / 255.0f;
  return min(abs(frac(luma * 12.0f) * 2.0f - 1.0f), 0.999f);
}

float RenodxFoliageSnowWideCover(float2 uv) {
  float2 radius = float2(0.10f * (_screenSizeAndInvSize.y * _screenSizeAndInvSize.z), 0.10f);
  float sum = 0.0f;
  [unroll] for (int i = 0; i < 16; ++i) {
    float angle = i * 2.3999632f;
    float4 mask = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, uv + float2(cos(angle), sin(angle)) * (sqrt((i + 0.5f) / 16.0f) * radius), 0.0f);
    sum += (1.0f - mask.y) * mask.x;
  }
  return sum / 16.0f;
}

float RenodxFoliageSnowExposure(float mask, float leafKey) {
  return saturate(floor(mask * 4.0f + leafKey) / 4.0f);
}
// RenoDX: <<< [Patch: FoliageSnowCoverEdge]

uint4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  uint4 SV_Target;
  uint _26;
  uint _27;
  int _31;
  int _139;
  float _292;
  float _307;
  float _486;
  float _487;
  float _488;
  float4 _36;
  int _45;
  int _46;
  int _47;
  float _50;
  float _51;
  float _52;
  float _53;
  float _55;
  float _77;
  float _78;
  float _79;
  float _81;
  float _82;
  float _83;
  float _84;
  float _87;
  float _88;
  float _91;
  float _92;
  float _96;
  float _98;
  float _99;
  float _100;
  float _101;
  float _103;
  float _106;
  float _107;
  float _108;
  float _109;
  float _118;
  float _122;
  float _126;
  float _128;
  float _129;
  float _130;
  float _131;
  float _157;
  float _159;
  float _160;
  float _196;
  float _204;
  float _205;
  float _232;
  float4 _234;
  float _237;
  float4 _251;
  float _257;
  bool _282;
  float _297;
  uint2 _314;
  float _317;
  float _319;
  float _331;
  float _334;
  float4 _354;
  float _372;
  int16_t _399;
  int _403;
  float _405;
  float _406;
  float _407;
  float _408;
  float _418;
  float _449;
  float _450;
  float _451;
  float _453;
  float _454;
  float _455;
  float _456;
  float _458;
  float _460;
  float _463;
  float _464;
  float _465;
  float _478;
  float _479;
  float _481;
  float _496;
  _26 = (uint)(SV_Position.x);
  _27 = (uint)(SV_Position.y);
  _31 = (((uint2)(__3__36__0__0__g_stencil.Load(int3(_26, _27, 0)))).x) & 127;
  if (_31 == 97) {
    if (true) discard;
  }
  _36 = __3__36__0__0__g_depth.Load(int3(_26, _27, 0));  // [sem: _3__36__0__0__g_depth_load]
  if ((_36.x < 1e-07f) || (_36.x == 1.0f)) {
    if (true) discard;
  }
  _45 = __3__38__0__1__g_gbufferBaseColorUAV[int2(_26, _27)].y;
  _46 = __3__38__0__1__g_gbufferBaseColorUAV[int2(_26, _27)].z;
  _47 = __3__38__0__1__g_gbufferBaseColorUAV[int2(_26, _27)].w;
  _50 = __3__38__0__1__g_gbufferNormalUAV[int2(_26, _27)].x;
  _51 = __3__38__0__1__g_gbufferNormalUAV[int2(_26, _27)].y;
  _52 = __3__38__0__1__g_gbufferNormalUAV[int2(_26, _27)].z;
  _53 = __3__38__0__1__g_gbufferNormalUAV[int2(_26, _27)].w;
  _55 = (float)((uint)((uint)(_45 & 255)));
  _77 = (saturate(_50 * 1.0009785f) * 2.0f) + -1.0f;
  _78 = (saturate(_51 * 1.0009785f) * 2.0f) + -1.0f;
  _79 = (saturate(_52 * 1.0009785f) * 2.0f) + -1.0f;
  _81 = rsqrt(dot(float3(_77, _78, _79), float3(_77, _78, _79)));  // [sem: invLength]
  _82 = _81 * _77;
  _83 = _81 * _78;
  _84 = _79 * _81;
  _87 = (((float)((uint)((uint)(((uint)((uint)(_47)) >> 8) & 255)))) * 0.007843138f) + -1.0f;
  _88 = (((float)((uint)((uint)(_47 & 255)))) * 0.007843138f) + -1.0f;
  _91 = (_87 + _88) * 0.5f;
  _92 = (_87 - _88) * 0.5f;
  _96 = (1.0f - abs(_91)) - abs(_92);
  _98 = rsqrt(dot(float3(_91, _92, _96), float3(_91, _92, _96)));  // [sem: invLength]
  _99 = _98 * _91;
  _100 = _98 * _92;
  _101 = _98 * _96;
  _103 = select((_84 >= 0.0f), 1.0f, -1.0f);
  _106 = -0.0f - (1.0f / (_103 + _84));
  _107 = _83 * _106;
  _108 = _107 * _82;
  _109 = _103 * _82;
  _118 = mad(_101, _82, mad(_100, _108, ((((_109 * _82) * _106) + 1.0f) * _99)));
  _122 = mad(_101, _83, mad(_100, (_103 + (_107 * _83)), ((_99 * _103) * _108)));
  _126 = mad(_101, _84, mad(_100, (-0.0f - _83), (-0.0f - (_109 * _99))));
  _128 = rsqrt(dot(float3(_118, _122, _126), float3(_118, _122, _126)));  // [sem: invLength]
  _129 = _128 * _118;
  _130 = _128 * _122;
  _131 = _128 * _126;
  if ((uint)((int)(_31) + (int)(-11)) < (uint)9) {
    _139 = ((int)min((uint)(((int)max((uint)(((int)((uint)(_55)))), (uint)(11)))), (uint)(19)));
  } else {
    _139 = _31;
  }
  if (!(!(_paramShading.y >= 2.0f)) || ((!(_paramShading.y >= 2.0f)) && (!((_139 == 20) || (((_139 & -4) == 16) || ((_139 == 13) || ((_139 == 12) && (_paramShading.y >= 1.0f)))))))) {
    if (true) discard;
  } else {
    _157 = (TEXCOORD.x * 2.0f) + -1.0f;
    _159 = 1.0f - (TEXCOORD.y * 2.0f);
    _160 = max(1e-07f, _36.x);
    _196 = mad((_invViewProjRelative[3].z), _160, mad((_invViewProjRelative[3].y), _159, ((_invViewProjRelative[3].x) * _157))) + (_invViewProjRelative[3].w);
    _204 = _viewPos.x + ((mad((_invViewProjRelative[0].z), _160, mad((_invViewProjRelative[0].y), _159, ((_invViewProjRelative[0].x) * _157))) + (_invViewProjRelative[0].w)) / _196);
    _205 = _viewPos.z + ((mad((_invViewProjRelative[2].z), _160, mad((_invViewProjRelative[2].y), _159, ((_invViewProjRelative[2].x) * _157))) + (_invViewProjRelative[2].w)) / _196);
    _232 = min(max((((((float4)(__3__36__0__0__g_climateTex1.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + (_204 / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + (_205 / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f))).x) * 100.0f) + -50.0f), -50.0f), 50.0f);
    // [sem: _3__36__0__0__g_puddleMask_sampleLod]
    _234 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    _237 = dot(float3(_129, _130, _131), float3(0.0f, 1.0f, 0.0f));
    // [sem: _3__36__0__0__g_puddleNoise_sampleLod]
    _251 = __3__36__0__0__g_puddleNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((_puddleScale * _204), (_puddleScale * _205)), 0.0f);
    _257 = sin((_251.x + _251.y) * 0.5f);
    _282 = ((_weatherCheckFlag & 1) == 0);
    if (!_282) {
      _292 = saturate((_232 - _temperatureSnowStart) / (_temperatureSnowEnd - _temperatureSnowStart));  // [sem: expr_sat]
    } else {
      _292 = 0.0f;  // [sem: expr_sat]
    }
    // RenoDX: >>> [Patch: FoliageSnowCoverEdge] [Version: 2.04.03]
    // Description: The snow amount (_297) is scaled by a screen-space cover mask (g_puddleMask, the same
    // one puddles use). The mask is low resolution and its edge shifts a little every frame, and the leaf
    // tests below compare the scaled amount against per-leaf thresholds, so across a partly covered strip
    // each small mask change switched leaves between snow and bare: a hard edge that crawled and flickered
    // under partial cover such as open wooden frames. The mask is also a coarse blob that stays put while
    // leaves sway through it, and any cover above zero gave downward-facing leaves full snow, so the
    // blob's outline showed as a sharp, still shape on moving plants. On, the mask is averaged over a
    // wide disk, then rounded to 4 steps with a rounding offset per leaf pixel: downward-facing leaves
    // gain snow one by one as cover rises from 0 to 0.25 instead of all at once, so the outline fades
    // over a wide band, and the average stays at the native value. The offset comes from the leaf's base
    // colour, so the pattern moves with the leaf (an offset fixed per world cell left a still speckle).
    // At a fern view under a watchtower this drew 4.67% snow pixels per frame against 4.47% native.
    // Off keeps the native scaling.
    float _renodxSnowExposure = (1.0f - _234.y) * _234.x;
    if (FOLIAGE_SNOW_PATCH_FIX == 1.f) {
      _renodxSnowExposure = RenodxFoliageSnowExposure(RenodxFoliageSnowWideCover(float2(TEXCOORD.x, TEXCOORD.y)), RenodxFoliageSnowLeafKey(__3__38__0__1__g_gbufferBaseColorUAV[int2(_26, _27)].x, (uint)_45));
    }
    _297 = (_renodxSnowExposure * saturate(exp2(log2(_237 + 0.5f) * 5.0f))) * (_292 + (saturate((((exp2(log2(dot(float3(sqrt(_257 * _251.x), sqrt(_257 * _251.y), sqrt(_257 * _251.z)), float3(0.0f, 1.0f, 0.0f))) * (2.0f - (_snowRate * 1.4f))) * ((_snowRate * 2.4f) + 0.6f)) + -0.5f) * 3.5f) + 0.5f) * _snowAmount));
    // RenoDX: <<< [Patch: FoliageSnowCoverEdge]
    if (!_282) {
      _307 = saturate((_232 - _temperatureSnowStart) / (_temperatureSnowEnd - _temperatureSnowStart));  // [sem: expr_sat]
    } else {
      _307 = 0.0f;  // [sem: expr_sat]
    }
    if ((_139 == 16) || ((uint)((int)((uint)((uint)(_139)) + (uint)(-17))) < (uint)2)) {
      __3__36__0__0__g_captureScene.GetDimensions(_314.x, _314.y);
      _317 = _204 - (_sceneCapture[0]._captureMatrixRelativePosition.x);
      _319 = _205 - (_sceneCapture[0]._captureMatrixRelativePosition.z);
      _331 = (_sceneCapture[0]._captureMatrixRelativeTexScale[0].w) + mad((_sceneCapture[0]._captureMatrixRelativeTexScale[0].z), _319, ((_sceneCapture[0]._captureMatrixRelativeTexScale[0].x) * _317));
      _334 = mad((_sceneCapture[0]._captureMatrixRelativeTexScale[1].z), _319, ((_sceneCapture[0]._captureMatrixRelativeTexScale[1].x) * _317)) + (_sceneCapture[0]._captureMatrixRelativeTexScale[1].w);
      if (saturate(_331) == _331) {
        if (((saturate(_334) == _334) && (_331 > (1.0f / ((float)((int)((int)(_314.x))))))) && (_334 > (1.0f / ((float)((int)((int)(_314.y))))))) {
          // [sem: _3__36__0__0__g_terrainMeshHeightDepth_sampleLod]
          _354 = __3__36__0__0__g_terrainMeshHeightDepth.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_331, _334), 0.0f);
          _372 = max(0.0f, (((_viewPos.y + ((mad((_invViewProjRelative[1].z), _160, mad((_invViewProjRelative[1].y), _159, ((_invViewProjRelative[1].x) * _157))) + (_invViewProjRelative[1].w)) / _196)) - (_sceneCapture[0]._captureMatrixInv[1].w)) - mad((_sceneCapture[0]._captureMatrixInv[1].z), min(_354.x, min(_354.x, (((float4)(__3__36__0__0__g_captureScene.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_331, _334), 0.0f))).x))), mad((_sceneCapture[0]._captureMatrixInv[1].y), _334, ((_sceneCapture[0]._captureMatrixInv[1].x) * _331)))));
          if ((((max((_307 + -0.2f), 0.0f) * 1.25f) - (max(_372, ((_372 * 3.0f) * (((float4)(__3__36__0__0__g_puddleNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((_204 * 0.5f), (_205 * 0.5f)), 0.0f))).y))) * 0.5f)) > 0.5f) || ((!(((max((_307 + -0.2f), 0.0f) * 1.25f) - (max(_372, ((_372 * 3.0f) * (((float4)(__3__36__0__0__g_puddleNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((_204 * 0.5f), (_205 * 0.5f)), 0.0f))).y))) * 0.5f)) > 0.5f)) && (saturate(dot(float3(_82, _83, _84), float3(0.0f, 1.0f, 0.0f))) < _297))) {
            _399 = __3__38__0__1__g_sceneDecalMaskUAV[int2(_26, _27)];
            __3__38__0__1__g_sceneDecalMaskUAV[int2(_26, _27)] = ((int)((int16_t)(_399) | (int16_t)(254)));
            _403 = __3__38__0__1__g_materialIdStencilUAV[int2(_26, _27)].y;
            __3__38__0__1__g_materialIdStencilUAV[int2(_26, _27)] = int2(98, _403);
            _405 = rsqrt(dot(float3(_129, _130, _131), float3(_129, _130, _131)));  // [sem: invLength]
            _406 = _405 * _129;
            _407 = _405 * _130;
            _408 = _405 * _131;
            _418 = rsqrt(dot(float3(_82, _83, _84), float3(_82, _83, _84))) * 0.5f;
            _449 = (saturate(((float)((uint)((uint)(round(saturate((_418 * _82) + 0.5f) * 1022.0f))))) * 0.0009784736f) * 2.0f) + -1.0f;
            _450 = (saturate(((float)((uint)((uint)(round(saturate((_418 * _83) + 0.5f) * 1022.0f))))) * 0.0009784736f) * 2.0f) + -1.0f;
            _451 = (saturate(((float)((uint)((uint)(round(saturate((_418 * _84) + 0.5f) * 1022.0f))))) * 0.0009784736f) * 2.0f) + -1.0f;
            _453 = rsqrt(dot(float3(_449, _450, _451), float3(_449, _450, _451)));  // [sem: invLength]
            _454 = _453 * _449;
            _455 = _453 * _450;
            _456 = _451 * _453;
            _458 = saturate(dot(float3(_406, _407, _408), float3(_454, _455, _456)));  // [sem: expr_sat]
            _460 = select((_456 >= 0.0f), 1.0f, -1.0f);
            _463 = -0.0f - (1.0f / (_460 + _456));
            _464 = _455 * _463;
            _465 = _464 * _454;
            if (!(_458 > 0.999999f)) {
              _478 = dot(float3(_406, _407, _408), float3(((((_454 * _454) * _463) * _460) + 1.0f), (_465 * _460), (-0.0f - (_460 * _454))));
              _479 = dot(float3(_406, _407, _408), float3(_465, (_460 + (_464 * _455)), (-0.0f - _455)));
              _481 = rsqrt(dot(float3(_478, _479, _458), float3(_478, _479, _458)));  // [sem: invLength]
              _486 = (_481 * _478);
              _487 = (_481 * _479);
              _488 = (_481 * _458);
            } else {
              _486 = 0.0f;
              _487 = 0.0f;
              _488 = 1.0f;
            }
            _496 = 0.5f / ((abs(_487) + abs(_486)) + saturate(_488));
            SV_Target.x = 58596u;
            SV_Target.y = ((uint)((int)min((uint)(65535), (uint)(((int)((int)min((uint)(255), (uint)(((int)((uint)(round(saturate(_55 * 0.003921569f) * 255.0f))))))) | (int)(58368))))));
            SV_Target.z = ((uint)((int)min((uint)(65535), (uint)(((int)((int)min((uint)(255), (uint)(((int)((uint)(round(select((((int)((uint)((_53 * 3.0f) + 0.5f))) == 3), 0.0f, ((float)((uint)((uint)(_46 & 255)))))))))))) | (int)(52224))))));
            SV_Target.w = ((uint)((int)min((uint)(65535), (uint)(((int)((int)min((uint)(255), (uint)(((int)((uint)(round(saturate((_496 * (_486 - _487)) + 0.5f) * 255.0f))))))) | (int)((int)((uint)((uint)((int)min((uint)(255), (uint)(((int)((uint)(round(saturate((_496 * (_487 + _486)) + 0.5f) * 255.0f)))))))) << 8)))))));
          } else {
            if (true) discard;
            SV_Target.x = 0u;
            SV_Target.y = 0u;
            SV_Target.z = 0u;
            SV_Target.w = 0u;
          }
        } else {
          if (true) discard;
          SV_Target.x = 0u;
          SV_Target.y = 0u;
          SV_Target.z = 0u;
          SV_Target.w = 0u;
        }
      } else {
        if (true) discard;
        SV_Target.x = 0u;
        SV_Target.y = 0u;
        SV_Target.z = 0u;
        SV_Target.w = 0u;
      }
    } else {
      if (((_307 * 10.0f) * saturate(_237)) > (1.0f - _297)) {
        _399 = __3__38__0__1__g_sceneDecalMaskUAV[int2(_26, _27)];
        __3__38__0__1__g_sceneDecalMaskUAV[int2(_26, _27)] = ((int)((int16_t)(_399) | (int16_t)(254)));
        _403 = __3__38__0__1__g_materialIdStencilUAV[int2(_26, _27)].y;
        __3__38__0__1__g_materialIdStencilUAV[int2(_26, _27)] = int2(98, _403);
        _405 = rsqrt(dot(float3(_129, _130, _131), float3(_129, _130, _131)));  // [sem: invLength]
        _406 = _405 * _129;
        _407 = _405 * _130;
        _408 = _405 * _131;
        _418 = rsqrt(dot(float3(_82, _83, _84), float3(_82, _83, _84))) * 0.5f;
        _449 = (saturate(((float)((uint)((uint)(round(saturate((_418 * _82) + 0.5f) * 1022.0f))))) * 0.0009784736f) * 2.0f) + -1.0f;
        _450 = (saturate(((float)((uint)((uint)(round(saturate((_418 * _83) + 0.5f) * 1022.0f))))) * 0.0009784736f) * 2.0f) + -1.0f;
        _451 = (saturate(((float)((uint)((uint)(round(saturate((_418 * _84) + 0.5f) * 1022.0f))))) * 0.0009784736f) * 2.0f) + -1.0f;
        _453 = rsqrt(dot(float3(_449, _450, _451), float3(_449, _450, _451)));  // [sem: invLength]
        _454 = _453 * _449;
        _455 = _453 * _450;
        _456 = _451 * _453;
        _458 = saturate(dot(float3(_406, _407, _408), float3(_454, _455, _456)));  // [sem: expr_sat]
        _460 = select((_456 >= 0.0f), 1.0f, -1.0f);
        _463 = -0.0f - (1.0f / (_460 + _456));
        _464 = _455 * _463;
        _465 = _464 * _454;
        if (!(_458 > 0.999999f)) {
          _478 = dot(float3(_406, _407, _408), float3(((((_454 * _454) * _463) * _460) + 1.0f), (_465 * _460), (-0.0f - (_460 * _454))));
          _479 = dot(float3(_406, _407, _408), float3(_465, (_460 + (_464 * _455)), (-0.0f - _455)));
          _481 = rsqrt(dot(float3(_478, _479, _458), float3(_478, _479, _458)));  // [sem: invLength]
          _486 = (_481 * _478);
          _487 = (_481 * _479);
          _488 = (_481 * _458);
        } else {
          _486 = 0.0f;
          _487 = 0.0f;
          _488 = 1.0f;
        }
        _496 = 0.5f / ((abs(_487) + abs(_486)) + saturate(_488));
        SV_Target.x = 58596u;
        SV_Target.y = ((uint)((int)min((uint)(65535), (uint)(((int)((int)min((uint)(255), (uint)(((int)((uint)(round(saturate(_55 * 0.003921569f) * 255.0f))))))) | (int)(58368))))));
        SV_Target.z = ((uint)((int)min((uint)(65535), (uint)(((int)((int)min((uint)(255), (uint)(((int)((uint)(round(select((((int)((uint)((_53 * 3.0f) + 0.5f))) == 3), 0.0f, ((float)((uint)((uint)(_46 & 255)))))))))))) | (int)(52224))))));
        SV_Target.w = ((uint)((int)min((uint)(65535), (uint)(((int)((int)min((uint)(255), (uint)(((int)((uint)(round(saturate((_496 * (_486 - _487)) + 0.5f) * 255.0f))))))) | (int)((int)((uint)((uint)((int)min((uint)(255), (uint)(((int)((uint)(round(saturate((_496 * (_487 + _486)) + 0.5f) * 255.0f)))))))) << 8)))))));
      } else {
        if (true) discard;
        SV_Target.x = 0u;
        SV_Target.y = 0u;
        SV_Target.z = 0u;
        SV_Target.w = 0u;
      }
    }
  }
  _157 = (TEXCOORD.x * 2.0f) + -1.0f;
  _159 = 1.0f - (TEXCOORD.y * 2.0f);
  _160 = max(1e-07f, _36.x);
  _196 = mad((_invViewProjRelative[3].z), _160, mad((_invViewProjRelative[3].y), _159, ((_invViewProjRelative[3].x) * _157))) + (_invViewProjRelative[3].w);
  _204 = _viewPos.x + ((mad((_invViewProjRelative[0].z), _160, mad((_invViewProjRelative[0].y), _159, ((_invViewProjRelative[0].x) * _157))) + (_invViewProjRelative[0].w)) / _196);
  _205 = _viewPos.z + ((mad((_invViewProjRelative[2].z), _160, mad((_invViewProjRelative[2].y), _159, ((_invViewProjRelative[2].x) * _157))) + (_invViewProjRelative[2].w)) / _196);
  _232 = min(max((((((float4)(__3__36__0__0__g_climateTex1.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_climateTextureSize.x) >> 1))) + (_204 / _climateTextureOnePixelMeter.x)) / ((float)((int)(_climateTextureSize.x)))), (1.0f - ((((float)((int)((int)(_climateTextureSize.y) >> 1))) + (_205 / _climateTextureOnePixelMeter.y)) / ((float)((int)(_climateTextureSize.y)))))), 0.0f))).x) * 100.0f) + -50.0f), -50.0f), 50.0f);
  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
  _234 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
  _237 = dot(float3(_129, _130, _131), float3(0.0f, 1.0f, 0.0f));
  // [sem: _3__36__0__0__g_puddleNoise_sampleLod]
  _251 = __3__36__0__0__g_puddleNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((_puddleScale * _204), (_puddleScale * _205)), 0.0f);
  _257 = sin((_251.x + _251.y) * 0.5f);
  _282 = ((_weatherCheckFlag & 1) == 0);
  if (!_282) {
    _292 = saturate((_232 - _temperatureSnowStart) / (_temperatureSnowEnd - _temperatureSnowStart));  // [sem: expr_sat]
  } else {
    _292 = 0.0f;  // [sem: expr_sat]
  }
  // RenoDX: >>> [Patch: FoliageSnowCoverEdge] [Version: 2.04.03]
  // Description: Same cover edge as the first copy of this test.
  float _renodxSnowExposure = (1.0f - _234.y) * _234.x;
  if (FOLIAGE_SNOW_PATCH_FIX == 1.f) {
    _renodxSnowExposure = RenodxFoliageSnowExposure(RenodxFoliageSnowWideCover(float2(TEXCOORD.x, TEXCOORD.y)), RenodxFoliageSnowLeafKey(__3__38__0__1__g_gbufferBaseColorUAV[int2(_26, _27)].x, (uint)_45));
  }
  _297 = (_renodxSnowExposure * saturate(exp2(log2(_237 + 0.5f) * 5.0f))) * (_292 + (saturate((((exp2(log2(dot(float3(sqrt(_257 * _251.x), sqrt(_257 * _251.y), sqrt(_257 * _251.z)), float3(0.0f, 1.0f, 0.0f))) * (2.0f - (_snowRate * 1.4f))) * ((_snowRate * 2.4f) + 0.6f)) + -0.5f) * 3.5f) + 0.5f) * _snowAmount));
  // RenoDX: <<< [Patch: FoliageSnowCoverEdge]
  if (!_282) {
    _307 = saturate((_232 - _temperatureSnowStart) / (_temperatureSnowEnd - _temperatureSnowStart));  // [sem: expr_sat]
  } else {
    _307 = 0.0f;  // [sem: expr_sat]
  }
  if ((_139 == 16) || ((uint)((int)((uint)((uint)(_139)) + (uint)(-17))) < (uint)2)) {
    __3__36__0__0__g_captureScene.GetDimensions(_314.x, _314.y);
    _317 = _204 - (_sceneCapture[0]._captureMatrixRelativePosition.x);
    _319 = _205 - (_sceneCapture[0]._captureMatrixRelativePosition.z);
    _331 = (_sceneCapture[0]._captureMatrixRelativeTexScale[0].w) + mad((_sceneCapture[0]._captureMatrixRelativeTexScale[0].z), _319, ((_sceneCapture[0]._captureMatrixRelativeTexScale[0].x) * _317));
    _334 = mad((_sceneCapture[0]._captureMatrixRelativeTexScale[1].z), _319, ((_sceneCapture[0]._captureMatrixRelativeTexScale[1].x) * _317)) + (_sceneCapture[0]._captureMatrixRelativeTexScale[1].w);
    if (saturate(_331) == _331) {
      if (((saturate(_334) == _334) && (_331 > (1.0f / ((float)((int)((int)(_314.x))))))) && (_334 > (1.0f / ((float)((int)((int)(_314.y))))))) {
        // [sem: _3__36__0__0__g_terrainMeshHeightDepth_sampleLod]
        _354 = __3__36__0__0__g_terrainMeshHeightDepth.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_331, _334), 0.0f);
        _372 = max(0.0f, (((_viewPos.y + ((mad((_invViewProjRelative[1].z), _160, mad((_invViewProjRelative[1].y), _159, ((_invViewProjRelative[1].x) * _157))) + (_invViewProjRelative[1].w)) / _196)) - (_sceneCapture[0]._captureMatrixInv[1].w)) - mad((_sceneCapture[0]._captureMatrixInv[1].z), min(_354.x, min(_354.x, (((float4)(__3__36__0__0__g_captureScene.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_331, _334), 0.0f))).x))), mad((_sceneCapture[0]._captureMatrixInv[1].y), _334, ((_sceneCapture[0]._captureMatrixInv[1].x) * _331)))));
        if ((((max((_307 + -0.2f), 0.0f) * 1.25f) - (max(_372, ((_372 * 3.0f) * (((float4)(__3__36__0__0__g_puddleNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((_204 * 0.5f), (_205 * 0.5f)), 0.0f))).y))) * 0.5f)) > 0.5f) || ((!(((max((_307 + -0.2f), 0.0f) * 1.25f) - (max(_372, ((_372 * 3.0f) * (((float4)(__3__36__0__0__g_puddleNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((_204 * 0.5f), (_205 * 0.5f)), 0.0f))).y))) * 0.5f)) > 0.5f)) && (saturate(dot(float3(_82, _83, _84), float3(0.0f, 1.0f, 0.0f))) < _297))) {
          _399 = __3__38__0__1__g_sceneDecalMaskUAV[int2(_26, _27)];
          __3__38__0__1__g_sceneDecalMaskUAV[int2(_26, _27)] = ((int)((int16_t)(_399) | (int16_t)(254)));
          _403 = __3__38__0__1__g_materialIdStencilUAV[int2(_26, _27)].y;
          __3__38__0__1__g_materialIdStencilUAV[int2(_26, _27)] = int2(98, _403);
          _405 = rsqrt(dot(float3(_129, _130, _131), float3(_129, _130, _131)));  // [sem: invLength]
          _406 = _405 * _129;
          _407 = _405 * _130;
          _408 = _405 * _131;
          _418 = rsqrt(dot(float3(_82, _83, _84), float3(_82, _83, _84))) * 0.5f;
          _449 = (saturate(((float)((uint)((uint)(round(saturate((_418 * _82) + 0.5f) * 1022.0f))))) * 0.0009784736f) * 2.0f) + -1.0f;
          _450 = (saturate(((float)((uint)((uint)(round(saturate((_418 * _83) + 0.5f) * 1022.0f))))) * 0.0009784736f) * 2.0f) + -1.0f;
          _451 = (saturate(((float)((uint)((uint)(round(saturate((_418 * _84) + 0.5f) * 1022.0f))))) * 0.0009784736f) * 2.0f) + -1.0f;
          _453 = rsqrt(dot(float3(_449, _450, _451), float3(_449, _450, _451)));  // [sem: invLength]
          _454 = _453 * _449;
          _455 = _453 * _450;
          _456 = _451 * _453;
          _458 = saturate(dot(float3(_406, _407, _408), float3(_454, _455, _456)));  // [sem: expr_sat]
          _460 = select((_456 >= 0.0f), 1.0f, -1.0f);
          _463 = -0.0f - (1.0f / (_460 + _456));
          _464 = _455 * _463;
          _465 = _464 * _454;
          if (!(_458 > 0.999999f)) {
            _478 = dot(float3(_406, _407, _408), float3(((((_454 * _454) * _463) * _460) + 1.0f), (_465 * _460), (-0.0f - (_460 * _454))));
            _479 = dot(float3(_406, _407, _408), float3(_465, (_460 + (_464 * _455)), (-0.0f - _455)));
            _481 = rsqrt(dot(float3(_478, _479, _458), float3(_478, _479, _458)));  // [sem: invLength]
            _486 = (_481 * _478);
            _487 = (_481 * _479);
            _488 = (_481 * _458);
          } else {
            _486 = 0.0f;
            _487 = 0.0f;
            _488 = 1.0f;
          }
          _496 = 0.5f / ((abs(_487) + abs(_486)) + saturate(_488));
          SV_Target.x = 58596u;
          SV_Target.y = ((uint)((int)min((uint)(65535), (uint)(((int)((int)min((uint)(255), (uint)(((int)((uint)(round(saturate(_55 * 0.003921569f) * 255.0f))))))) | (int)(58368))))));
          SV_Target.z = ((uint)((int)min((uint)(65535), (uint)(((int)((int)min((uint)(255), (uint)(((int)((uint)(round(select((((int)((uint)((_53 * 3.0f) + 0.5f))) == 3), 0.0f, ((float)((uint)((uint)(_46 & 255)))))))))))) | (int)(52224))))));
          SV_Target.w = ((uint)((int)min((uint)(65535), (uint)(((int)((int)min((uint)(255), (uint)(((int)((uint)(round(saturate((_496 * (_486 - _487)) + 0.5f) * 255.0f))))))) | (int)((int)((uint)((uint)((int)min((uint)(255), (uint)(((int)((uint)(round(saturate((_496 * (_487 + _486)) + 0.5f) * 255.0f)))))))) << 8)))))));
        } else {
          if (true) discard;
          SV_Target.x = 0u;
          SV_Target.y = 0u;
          SV_Target.z = 0u;
          SV_Target.w = 0u;
        }
      } else {
        if (true) discard;
        SV_Target.x = 0u;
        SV_Target.y = 0u;
        SV_Target.z = 0u;
        SV_Target.w = 0u;
      }
    } else {
      if (true) discard;
      SV_Target.x = 0u;
      SV_Target.y = 0u;
      SV_Target.z = 0u;
      SV_Target.w = 0u;
    }
  } else {
    if (((_307 * 10.0f) * saturate(_237)) > (1.0f - _297)) {
      _399 = __3__38__0__1__g_sceneDecalMaskUAV[int2(_26, _27)];
      __3__38__0__1__g_sceneDecalMaskUAV[int2(_26, _27)] = ((int)((int16_t)(_399) | (int16_t)(254)));
      _403 = __3__38__0__1__g_materialIdStencilUAV[int2(_26, _27)].y;
      __3__38__0__1__g_materialIdStencilUAV[int2(_26, _27)] = int2(98, _403);
      _405 = rsqrt(dot(float3(_129, _130, _131), float3(_129, _130, _131)));  // [sem: invLength]
      _406 = _405 * _129;
      _407 = _405 * _130;
      _408 = _405 * _131;
      _418 = rsqrt(dot(float3(_82, _83, _84), float3(_82, _83, _84))) * 0.5f;
      _449 = (saturate(((float)((uint)((uint)(round(saturate((_418 * _82) + 0.5f) * 1022.0f))))) * 0.0009784736f) * 2.0f) + -1.0f;
      _450 = (saturate(((float)((uint)((uint)(round(saturate((_418 * _83) + 0.5f) * 1022.0f))))) * 0.0009784736f) * 2.0f) + -1.0f;
      _451 = (saturate(((float)((uint)((uint)(round(saturate((_418 * _84) + 0.5f) * 1022.0f))))) * 0.0009784736f) * 2.0f) + -1.0f;
      _453 = rsqrt(dot(float3(_449, _450, _451), float3(_449, _450, _451)));  // [sem: invLength]
      _454 = _453 * _449;
      _455 = _453 * _450;
      _456 = _451 * _453;
      _458 = saturate(dot(float3(_406, _407, _408), float3(_454, _455, _456)));  // [sem: expr_sat]
      _460 = select((_456 >= 0.0f), 1.0f, -1.0f);
      _463 = -0.0f - (1.0f / (_460 + _456));
      _464 = _455 * _463;
      _465 = _464 * _454;
      if (!(_458 > 0.999999f)) {
        _478 = dot(float3(_406, _407, _408), float3(((((_454 * _454) * _463) * _460) + 1.0f), (_465 * _460), (-0.0f - (_460 * _454))));
        _479 = dot(float3(_406, _407, _408), float3(_465, (_460 + (_464 * _455)), (-0.0f - _455)));
        _481 = rsqrt(dot(float3(_478, _479, _458), float3(_478, _479, _458)));  // [sem: invLength]
        _486 = (_481 * _478);
        _487 = (_481 * _479);
        _488 = (_481 * _458);
      } else {
        _486 = 0.0f;
        _487 = 0.0f;
        _488 = 1.0f;
      }
      _496 = 0.5f / ((abs(_487) + abs(_486)) + saturate(_488));
      SV_Target.x = 58596u;
      SV_Target.y = ((uint)((int)min((uint)(65535), (uint)(((int)((int)min((uint)(255), (uint)(((int)((uint)(round(saturate(_55 * 0.003921569f) * 255.0f))))))) | (int)(58368))))));
      SV_Target.z = ((uint)((int)min((uint)(65535), (uint)(((int)((int)min((uint)(255), (uint)(((int)((uint)(round(select((((int)((uint)((_53 * 3.0f) + 0.5f))) == 3), 0.0f, ((float)((uint)((uint)(_46 & 255)))))))))))) | (int)(52224))))));
      SV_Target.w = ((uint)((int)min((uint)(65535), (uint)(((int)((int)min((uint)(255), (uint)(((int)((uint)(round(saturate((_496 * (_486 - _487)) + 0.5f) * 255.0f))))))) | (int)((int)((uint)((uint)((int)min((uint)(255), (uint)(((int)((uint)(round(saturate((_496 * (_487 + _486)) + 0.5f) * 255.0f)))))))) << 8)))))));
    } else {
      if (true) discard;
      SV_Target.x = 0u;
      SV_Target.y = 0u;
      SV_Target.z = 0u;
      SV_Target.w = 0u;
    }
  }
  return SV_Target;
}
