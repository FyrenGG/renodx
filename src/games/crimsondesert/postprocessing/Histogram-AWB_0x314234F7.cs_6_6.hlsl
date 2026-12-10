// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports "../shared.h" for the effective RenoDX option gates and injected constants used below.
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

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b25, space35) {
  float _sunLightIntensity : packoffset(c000.x);
  float _sunLightPreset : packoffset(c000.y);
  float _sunSizeAngle : packoffset(c000.z);
  float _sunSizeAngleCosine : packoffset(c000.w);
  float _sunDirY : packoffset(c001.x);
  float _moonLightIntensity : packoffset(c001.y);
  float _moonLightPreset : packoffset(c001.z);
  float _moonSizeAngle : packoffset(c001.w);
  float _moonSizeAngleCosine : packoffset(c002.x);
  float _moonDirY : packoffset(c002.y);
  float _earthAxisTilt : packoffset(c002.z);
  float _latitude : packoffset(c002.w);
  float _atmosphereSeaBaseline : packoffset(c003.x);
  float _atmosphereThickness : packoffset(c003.y);
  float _rayleighScaledHeight : packoffset(c003.z);
  uint _rayleighScatteringColor : packoffset(c003.w);
  float _mieScaledHeight : packoffset(c004.x);
  float _mieAerosolDensity : packoffset(c004.y);
  float _mieAerosolAbsorption : packoffset(c004.z);
  float _miePhaseConst : packoffset(c004.w);
  float _ozoneRatio : packoffset(c005.x);
  float _directionalLightLuminanceScale : packoffset(c005.y);
  float _distanceScale : packoffset(c005.z);
  float _heightFogDensity : packoffset(c005.w);
  float _heightFogBaseline : packoffset(c006.x);
  float _heightFogFalloff : packoffset(c006.y);
  float _heightFogScale : packoffset(c006.z);
  float _cloudBaseDensity : packoffset(c006.w);
  float _cloudBaseContrast : packoffset(c007.x);
  float _cloudBaseScale : packoffset(c007.y);
  float _cloudAlpha : packoffset(c007.z);
  float _cloudScrollMultiplier : packoffset(c007.w);
  float _cloudScatteringCoefficient : packoffset(c008.x);
  float _cloudPhaseConstFront : packoffset(c008.y);
  float _cloudPhaseConstBack : packoffset(c008.z);
  float _cloudAltitude : packoffset(c008.w);
  float _cloudThickness : packoffset(c009.x);
  float _cloudVisibleRange : packoffset(c009.y);
  float _cloudNear : packoffset(c009.z);
  float _cloudFadeRange : packoffset(c009.w);
  float _cloudDetailRatio : packoffset(c010.x);
  float _cloudDetailScale : packoffset(c010.y);
  float _cloudMultiRatio : packoffset(c010.z);
  float _cloudBeerPowderRatio : packoffset(c010.w);
  float _cloudCirrusAltitude : packoffset(c011.x);
  float _cloudCirrusDensity : packoffset(c011.y);
  float _cloudCirrusScale : packoffset(c011.z);
  float _cloudCirrusWeightR : packoffset(c011.w);
  float _cloudCirrusWeightG : packoffset(c012.x);
  float _cloudCirrusWeightB : packoffset(c012.y);
  float _cloudFlow : packoffset(c012.z);
  float _cloudSeed : packoffset(c012.w);
  float4 _volumeFogScatterColor : packoffset(c013.x);
  float4 _mieScatterColor : packoffset(c014.x);
  float _underwaterExtinctionStartDepth : packoffset(c015.x);
  float _underwaterExtinctionEndDepth : packoffset(c015.y);
  float _underwaterLightExtinction : packoffset(c015.z);
  float _inverseExposureBoostMax : packoffset(c015.w);
  float4 _underwatertExtinctionScale : packoffset(c016.x);
  float4 _heightFogNoiseRange_reserved : packoffset(c017.x);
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

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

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
  float _25;
  float _26;
  float _30;
  float _31;
  float _32;
  float _33;
  float _36;
  float _38;
  float4 _41;
  float _46;
  float _47;
  float _48;
  float _49;
  int _55;
  float _57;
  float _58;
  float _59;
  float _60;
  float _62;
  float _63;
  float _64;
  float _65;
  float _67;
  float _68;
  float _69;
  float _70;
  float _72;
  float _73;
  float _74;
  float _75;
  float _91;
  float _92;
  float _93;
  float _94;
  float _96;
  bool _97;
  bool _116;
  bool _119;
  bool _120;
  float _157;
  float _240;
  float _357;
  float _358;
  float _359;
  float _104;
  float _105;
  float _106;
  float _109;
  bool _129;
  float _131;
  float _133;
  float _137;
  float _139;
  float _147;
  float _158;
  float _159;
  float4 _161;
  float _166;
  float4 _167;
  float _172;
  float4 _173;
  float4 _177;
  float _186;
  float _188;
  float _190;
  float _192;
  float _195;
  float _226;
  float _227;
  float _228;
  bool _229;
  float _231;
  float _241;
  float _242;
  float _243;
  float _244;
  float _251;
  float _252;
  float _253;
  float _254;
  int _256;
  float _259;
  float _262;
  float _266;
  float _267;
  float _268;
  float _283;
  bool _284;
  bool _287;
  float _289;
  float _290;
  float _294;
  float _301;
  float _302;
  float _303;
  float _312;
  float _315;
  float _316;
  float _317;
  float _318;
  float _325;
  float _326;
  float _327;
  int _329;
  float _335;
  float _336;
  float _337;
  float _338;
  float _349;
  float _350;
  float _352;
  uint _369;
  uint _371;
  uint _373;
  float _375;
  float _379;
  float _381;
  float _382;
  bool _386;
  float _390;
  float4 _393;
  bool _395;
  int _399;
  float _401;
  float _402;
  uint _417;
  uint _419;
  float _435;
  float _436;
  uint _456;
  uint _458;
  uint _460;
  int _464;
  int _467;
  int _472;
  int _476;
  int _480;
  _global_5 = 0;
  _global_6 = 0;
  _global_7 = 0;
  GroupMemoryBarrierWithGroupSync();
  _25 = (float)((uint)(SV_DispatchThreadID.x));
  _26 = (float)((uint)(SV_DispatchThreadID.y));
  _30 = _textureSizeAndInvSize.z;
  _31 = _textureSizeAndInvSize.w;
  _32 = _30 * (_25 + 0.5f);
  _33 = _31 * (_26 + 0.5f);
  _36 = (_32 * 2.0f) + -1.0f;
  _38 = -0.0f - ((_33 * 2.0f) + -1.0f);
  _41 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_32, _33), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _46 = _bufferSizeAndInvSize.x;
  _47 = _bufferSizeAndInvSize.y;
  _48 = _46 * _32;
  _49 = _47 * _33;
  _55 = (((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)(_48)), ((int)(_49)), 0)))).x) & 127;
  _57 = _invViewProjRelative[0].x;
  _58 = _invViewProjRelative[1].x;
  _59 = _invViewProjRelative[2].x;
  _60 = _invViewProjRelative[3].x;
  _62 = _invViewProjRelative[0].y;
  _63 = _invViewProjRelative[1].y;
  _64 = _invViewProjRelative[2].y;
  _65 = _invViewProjRelative[3].y;
  _67 = _invViewProjRelative[0].z;
  _68 = _invViewProjRelative[1].z;
  _69 = _invViewProjRelative[2].z;
  _70 = _invViewProjRelative[3].z;
  _72 = _invViewProjRelative[0].w;
  _73 = _invViewProjRelative[1].w;
  _74 = _invViewProjRelative[2].w;
  _75 = _invViewProjRelative[3].w;
  _91 = mad(_70, 1e-07f, mad(_65, _38, (_60 * _36))) + _75;
  _92 = (mad(_67, 1e-07f, mad(_62, _38, (_57 * _36))) + _72) / _91;
  _93 = (mad(_68, 1e-07f, mad(_63, _38, (_58 * _36))) + _73) / _91;
  _94 = (mad(_69, 1e-07f, mad(_64, _38, (_59 * _36))) + _74) / _91;
  _96 = rsqrt(dot(float3(_92, _93, _94), float3(_92, _93, _94)));  // [sem: invLength]
  _97 = (_55 == 0);
  // RenoDX: >>> [Patch: SunBloomExclusion] [Version: 1.16.00]
  // Description: Declares the wider sun-disk test used further down to keep the sun out of the
  //              bloom/glare extraction input. The stock test only covers the sun disk itself
  //              (angle < _sunSizeAngle); the visible corona and near-disk glow extend well beyond
  //              it, so the bloom pyramid still picks the sun up and smears a large halo over the
  //              sky. This flag marks any sky pixel whose angle to the sun direction is within 2.5x
  //              the sun's angular radius, matching the radius the sky material uses for the sun's
  //              own corona falloff. It is only computed here; it is consumed at the glare-source
  //              store.
  bool _sunBloomExclude = false;
  // RenoDX: <<< [Patch: SunBloomExclusion]
  bool __defer_0_115 = false;
  if (_97) {
    _104 = _sunDirection.x;
    _105 = _sunDirection.y;
    _106 = _sunDirection.z;
    _109 = _sunSizeAngleCosine;
    _116 = (dot(float3((_96 * _92), (_96 * _93), (_96 * _94)), float3(_104, _105, _106)) > _109);
    // RenoDX: >>> [Patch: SunBloomExclusion] [Version: 1.16.00]
    // Description: Evaluates the widened sun-disk test for sky pixels. _sunSizeAngle is the sun's
    //              angular radius in degrees, so it is converted to radians and compared against the
    //              angle between the view ray and the sun direction. The 2.5x multiplier widens the
    //              disk to also cover the corona and near-disk glow, which the stock
    //              _sunSizeAngleCosine test excludes.
    {
      float _sunAngleRadius = _sunSizeAngle * 0.01745329238474369f;
      // The dot product is clamped to acos's valid domain: both operands are only approximately unit
      // length, so rounding can push the product a few ULP past 1.0, and acos outside [-1, 1] returns
      // NaN. Every comparison against NaN is false, so an overshoot would silently report "not the
      // sun" for the pixel pointing most directly at it - exactly the pixel this test exists to
      // exclude. Clamping costs nothing and changes no in-domain result.
      float _sunCosAngle = clamp(dot(float3((_96 * _92), (_96 * _93), (_96 * _94)), float3(_104, _105, _106)), -1.0f, 1.0f);
      _sunBloomExclude = (acos(_sunCosAngle) < (_sunAngleRadius * 2.5f));
    }
    // RenoDX: <<< [Patch: SunBloomExclusion]
    __defer_0_115 = true;
  } else {
    if (!or((_55 == 26), (_55 == 28))) {
      _116 = false;
      __defer_0_115 = true;
    } else {
      _119 = false;
      _120 = true;
    }
  }
  if (__defer_0_115) {
    _119 = _116;
    _120 = (_55 == 27);
  }
  _129 = (((int)((uint)(((((float4)(__3__36__0__0__g_vertexNormal.Load(int3(((int)((uint)(_48))), ((int)((uint)(_49))), 0)))).w) * 3.0f) + 0.5f))) == 3);
  _131 = select(_120, 0.5f, select(_129, 1.0f, 0.0f));
  _133 = __3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_32, _33), 0.0f);  // [sem: _3__36__0__0__g_depth_sampleLod]
  // RenoDX: >>> [Patch: GlareSourceFilteredExposure] [Version: 2.07.00]
  // Description: Use the slowly filtered exposure for glare while preserving the native material-specific multipliers.
  float _glareExposure = IMPROVED_AUTO_EXPOSURE >= 1 ? max(_exposure4.z, 0.001f) : _exposure0.y;
  // RenoDX: <<< [Patch: GlareSourceFilteredExposure]
  if (_119) {
    _137 = _glareParam.w;
    _139 = _exposure2.x;
    _157 = (max(min(_139, 2.0f), 0.5f) * _137);
  } else {
    if (_55 == 28) {
      // RenoDX: >>> [Patch: GlareSourceFilteredExposure] [Version: 2.07.00]
      // Description: Use the same filtered value for this material's glare multiplier.
      _147 = _glareExposure;
      // RenoDX: <<< [Patch: GlareSourceFilteredExposure]
      _157 = (120.0f / max(0.2f, min(_147, 0.4f)));
    } else {
      if (!(_55 == 56)) {
        _157 = select((_55 == 108), 10.0f, 1.0f);
      } else {
        _157 = 300.0f;
      }
    }
  }
  _158 = _30 * _25;
  _159 = _31 * _26;
  _161 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_158, _159), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _166 = _30 * (_25 + 1.0f);
  _167 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_166, _159), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _172 = _31 * (_26 + 1.0f);
  _173 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_158, _172), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _177 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_166, _172), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _186 = 1.0f / (dot(float3(_161.x, _161.y, _161.z), float3(0.212671f, 0.71516f, 0.072169f)) + 10.0f);
  _188 = 1.0f / (dot(float3(_167.x, _167.y, _167.z), float3(0.212671f, 0.71516f, 0.072169f)) + 10.0f);
  _190 = 1.0f / (dot(float3(_173.x, _173.y, _173.z), float3(0.212671f, 0.71516f, 0.072169f)) + 10.0f);
  _192 = 1.0f / (dot(float3(_177.x, _177.y, _177.z), float3(0.212671f, 0.71516f, 0.072169f)) + 10.0f);
  _195 = ((_188 + _186) + _190) + _192;
  _226 = -0.0f - min(0.0f, (-0.0f - (((((_188 * _167.x) + (_186 * _161.x)) + (_190 * _173.x)) + (_192 * _177.x)) / _195)));
  _227 = -0.0f - min(0.0f, (-0.0f - (((((_188 * _167.y) + (_186 * _161.y)) + (_190 * _173.y)) + (_192 * _177.y)) / _195)));
  _228 = -0.0f - min(0.0f, (-0.0f - (((((_188 * _167.z) + (_186 * _161.z)) + (_190 * _173.z)) + (_192 * _177.z)) / _195)));
  _229 = (_131 > 0.0f);
  // RenoDX: >>> [Patch: GlareSourceFilteredExposure] [Version: 2.07.00]
  // Description: Apply the filtered exposure to the glare source.
  _231 = _exposure0.y;
  if (_229) {
    _240 = ((_131 * 0.004f) * min(_glareExposure, 20.0f));
  } else {
    _240 = (min(_glareExposure, 25.0f) * 0.001f);
  }
  // RenoDX: <<< [Patch: GlareSourceFilteredExposure]
  _241 = _240 * _157;
  _242 = _241 * _226;
  _243 = _241 * _227;
  _244 = _241 * _228;
  _251 = _131 * 48.5203f;
  _252 = log2(_242 + 1.0f) * _251;
  _253 = log2(_243 + 1.0f) * _251;
  _254 = log2(_244 + 1.0f) * _251;
  _256 = _isPhotosensitiveMode_isAllolwBlood;
  _259 = select(((_256 & 2) != 0), 0.02f, 1.0f);
  _262 = saturate(dot(float3(_242, _243, _244), float3(0.212671f, 0.71516f, 0.072169f)) * 50.0f);  // [sem: expr_sat]
  _266 = select(_229, (_252 * _252), _242);
  _267 = select(_229, (_253 * _253), _243);
  _268 = select(_229, (_254 * _254), _244);
  // RenoDX: >>> [Patch: SunBloomExclusion] [Version: 1.16.00]
  // Description: Zeroes the glare/bloom extraction source for sky pixels that fall inside the
  //              widened sun disk. The sun is by far the brightest thing in the frame, so feeding it
  //              into the bloom pyramid produces an oversized, low-frequency halo that washes out
  //              the sky and hides cloud detail. Bloom for every other bright source (emissives,
  //              particles, specular highlights, the moon) is untouched because only the sun-disk
  //              mask is applied here. The sun's own appearance - disk, corona and Mie halo - is
  //              produced by the sky material and composited into scene colour, so it is unaffected;
  //              this only removes the sun from the bloom extraction input. The mask is 1.0
  //              (no change) unless the sun improvements feature is enabled.
  float _sunBloomMask = (_sunBloomExclude && SUN_IMPROVEMENTS == 1.f) ? 0.0f : 1.0f;
  __3__38__0__1__g_glareSourceUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float3(((((_262 * (_242 - _266)) + _266) * _259) * _sunBloomMask), (((lerp(_267, _243, _262)) * _259) * _sunBloomMask), (((lerp(_268, _244, _262)) * _259) * _sunBloomMask));
  // RenoDX: <<< [Patch: SunBloomExclusion]
  _283 = _whiteBalance.w;
  _284 = (_283 > 0.001f);
  _287 = or(((uint)((int)(_55) + (int)(-105)) < (uint)2), _120);
  _289 = (_41.x + _41.y) + _41.z;
  _290 = _289 * 0.33333334f;
  _294 = 1.5f - (saturate(_289 * 0.00033333333f) * 0.5f);
  _301 = (_294 * (_41.x - _290)) + _290;
  _302 = (_294 * (_41.y - _290)) + _290;
  _303 = (_294 * (_41.z - _290)) + _290;
  if (or(_287, _129)) {
    _312 = _exposure0.y;
    // RenoDX: >>> [Patch: GlareSourceFilteredExposure] [Version: 1.16.00]
    // Description: Same exposure-source substitution applied to the colour-adaptation source buffer.
    //              Vanilla scales it by the fast per-frame exposure (_exposure0.y), which carries the
    //              metering jitter into the adaptation input and makes the white-balance/adaptation
    //              result wobble frame to frame. _glareExposure resolves to the slow filtered
    //              exposure when the improved auto-exposure path is enabled and to the untouched
    //              vanilla _exposure0.y otherwise.
    _315 = ((_290 / max((((_301 + _302) + _303) * 0.33333334f), 0.0001f)) * 0.002f) * min(_glareExposure, 20.0f);
    // RenoDX: <<< [Patch: GlareSourceFilteredExposure]
    _316 = _315 * _301;
    _317 = _315 * _302;
    _318 = _315 * _303;
    _325 = log2(_316 + 1.0f) * 24.26015f;
    _326 = log2(_317 + 1.0f) * 24.26015f;
    _327 = log2(_318 + 1.0f) * 24.26015f;
    _329 = _isPhotosensitiveMode_isAllolwBlood;
    _335 = saturate(dot(float3(_316, _317, _318), float3(0.212671f, 0.71516f, 0.072169f)) * 50.0f);  // [sem: expr_sat]
    _336 = _325 * _325;
    _337 = _326 * _326;
    _338 = _327 * _327;
    _349 = _renderParam.z;
    _350 = _renderParam.w;
    _352 = select(_287, _349, _350) * select(((_329 & 2) != 0), 0.02f, 1.0f);
    _357 = (_352 * ((_335 * (_316 - _336)) + _336));
    _358 = (_352 * ((_335 * (_317 - _337)) + _337));
    _359 = (_352 * ((_335 * (_318 - _338)) + _338));
  } else {
    _357 = 0.0f;
    _358 = 0.0f;
    _359 = 0.0f;
  }
  __3__38__0__1__g_colorAdatationSourceUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float3(_357, _358, _359);
  _global_0[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
  _global_1[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
  if (_284) {
    _global_2[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
    _global_3[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
    _global_4[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
  }
  InterlockedMax(_global_5, (uint)((uint)((int)(uint)(_97))), _369);
  InterlockedMax(_global_6, (uint)((uint)((int)(uint)(_129))), _371);
  InterlockedMax(_global_7, (uint)((uint)((int)(uint)(_287))), _373);
  GroupMemoryBarrierWithGroupSync();
  _375 = _bufferSizeAndInvSize.y;
  _379 = _viewPos.w;
  _381 = max(0.0f, (_379 + -16.0f));
  _382 = (float)((int)((int)((uint)(_375 * _33))));
  _386 = and((!(_382 <= _381)), (!(_382 >= (_375 - _381))));
  _390 = dot(float3(select(_386, _41.x, 0.0f), select(_386, _41.y, 0.0f), select(_386, _41.z, 0.0f)), float3(0.212671f, 0.71516f, 0.072169f));
  _393 = __3__36__0__0__g_sceneColorLightingOnlyForAwb.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_32, _33), 0.0f);
  _395 = (_393.w > 0.0f);  // [sem: _3__36__0__0__g_sceneColorLightingOnlyForAwb_sampleLod_derived]
  _399 = select(or((_133.x < 1e-07f), (_133.x == 1.0f)), 1, 4);
  // RenoDX: >>> [Patch: PerceptualAEHistogramMetering] [Version: 1.16.00]
  // Description: Replaces the metering rule that feeds the luminance histogram when the perceptual
  //              auto-exposure mode is selected. Vanilla meters only a horizontal centre strip of the
  //              frame (_386 zeroes everything outside it inside _390) and bins Rec.709 luminance
  //              with a flat per-pixel weight. That crop makes exposure lurch whenever bright or
  //              dark content crosses the strip boundary, and Rec.709 luminance under-weights
  //              saturated colours relative to how bright they actually look. This block instead
  //              meters the whole frame, bins a perceptual luminance (Yf) and applies a gaussian
  //              centre weight (sigma 0.25 in normalised screen space, up to 4x the base sample
  //              weight) so the centre of the frame still dominates adaptation without a hard
  //              cutoff. 2.04.00: the game inlined the cropped scene-colour locals into the _390
  //              dot product and moved glare-instance detection out of this shader, so the metered
  //              luminance is overwritten directly from the uncropped scene colour _41.
  //              Only active when the perceptual auto-exposure mode is selected.
  [branch]
  if (IMPROVED_AUTO_EXPOSURE == 2) {
    _390 = renodx::color::yf::from::BT709(float3(_41.x, _41.y, _41.z));
    float _psychov17_du = _32 - 0.5f;
    float _psychov17_dv = _33 - 0.5f;
    float _psychov17_sigma = 0.25f;
    float _psychov17_radius2 = (_psychov17_du * _psychov17_du) + (_psychov17_dv * _psychov17_dv);
    float _psychov17_gaussian = exp((-0.5f * _psychov17_radius2) / (_psychov17_sigma * _psychov17_sigma));
    _399 = max(_399, (int)(round((float)(_399) * _psychov17_gaussian * 4.0f)));
  }
  // RenoDX: <<< [Patch: PerceptualAEHistogramMetering]
  _401 = _histogramParam.x;
  _402 = _histogramParam.y;
  InterlockedAdd(_global_1[min((uint)(((int)((uint)(saturate((log2(dot(float3(_226, _227, _228), float3(0.212671f, 0.71516f, 0.072169f))) * _401) + _402) * 255.0f)))), 255u)], (uint)((uint)(_399)), _417);
  InterlockedAdd(_global_0[min((uint)(((int)((uint)(saturate((log2(_390) * _401) + _402) * 255.0f)))), 255u)], (uint)((uint)(_399)), _419);
  if (and(((uint)((int)(_55) + (int)(-51)) > (uint)16), and((!(_133.x == 1.0f)), and((!(_133.x < 1e-07f)), _284)))) {
    _435 = _histogramParam.x;
    _436 = _histogramParam.y;
    // RenoDX: >>> [Patch: AWBNeutralHistogramFallback] [Version: 1.16.00]
    // Description: Keeps the per-channel R/G/B histograms populated when automatic white balance is
    //              switched off. A later pass packs the R/G/B histogram result into a colour
    //              correction stored in _exposure1.z, and the many-lights bounds pass uses that
    //              correction to decide which lights survive. Hero lights and character fill lights
    //              are authored with negative raw channel values that only become positive once the
    //              white-balance matrix is applied, so an all-zero correction silently drops them and
    //              those lights go dark. Writing the neutral luminance bin into all three channels
    //              gives the three histograms an identical distribution, which packs to a neutral
    //              (1,1,1) correction and leaves those lights intact while still disabling any actual
    //              white-balance shift. If hero/fill lights are deliberately disabled as well, the
    //              write is skipped so the histograms stay zero and those lights are excluded as
    //              intended. With automatic white balance enabled the original per-channel path runs
    //              unchanged.
    if (DISABLE_AWB > 0.0f) {
      if (DISABLE_HERO_LIGHTS < 0.5f) {
        InterlockedAdd(_global_2[min((uint)(((int)((uint)(saturate((log2(_390) * _435) + _436) * 255.0f)))), 255u)], (uint)((uint)(_399)), _456);
        InterlockedAdd(_global_3[min((uint)(((int)((uint)(saturate((log2(_390) * _435) + _436) * 255.0f)))), 255u)], (uint)((uint)(_399)), _458);
        InterlockedAdd(_global_4[min((uint)(((int)((uint)(saturate((log2(_390) * _435) + _436) * 255.0f)))), 255u)], (uint)((uint)(_399)), _460);
      }
    } else {
      // Original per-channel white-balance histogram writes, unchanged.
      InterlockedAdd(_global_2[min((uint)(((int)((uint)(saturate((log2(select(_395, _393.x, _390)) * _435) + _436) * 255.0f)))), 255u)], (uint)((uint)(_399)), _456);
      InterlockedAdd(_global_3[min((uint)(((int)((uint)(saturate((log2(select(_395, _393.y, _390)) * _435) + _436) * 255.0f)))), 255u)], (uint)((uint)(_399)), _458);
      InterlockedAdd(_global_4[min((uint)(((int)((uint)(saturate((log2(select(_395, _393.z, _390)) * _435) + _436) * 255.0f)))), 255u)], (uint)((uint)(_399)), _460);
    }
    // RenoDX: <<< [Patch: AWBNeutralHistogramFallback]
  }
  GroupMemoryBarrierWithGroupSync();
  InterlockedAdd(__3__39__0__1__g_histogram2UAV[(int)(SV_GroupIndex)], (_global_1[min((uint)((int)(SV_GroupIndex)), 255u)]), _464);
  InterlockedAdd(__3__39__0__1__g_histogramUAV[(int)(SV_GroupIndex)], (_global_0[min((uint)((int)(SV_GroupIndex)), 255u)]), _467);
  if (_284) {
    InterlockedAdd(__3__39__0__1__g_histogramRUAV[(int)(SV_GroupIndex)], (_global_2[min((uint)((int)(SV_GroupIndex)), 255u)]), _472);
    InterlockedAdd(__3__39__0__1__g_histogramGUAV[(int)(SV_GroupIndex)], (_global_3[min((uint)((int)(SV_GroupIndex)), 255u)]), _476);
    InterlockedAdd(__3__39__0__1__g_histogramBUAV[(int)(SV_GroupIndex)], (_global_4[min((uint)((int)(SV_GroupIndex)), 255u)]), _480);
  }
}
