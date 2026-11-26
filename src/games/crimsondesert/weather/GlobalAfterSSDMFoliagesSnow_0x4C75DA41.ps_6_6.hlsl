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


Texture2D<float4> __3__36__0__0__g_captureScene : register(t0, space36);

Texture2D<float4> __3__36__0__0__g_terrainMeshHeightDepth : register(t14, space36);

Texture2D<float4> __3__36__0__0__g_climateTex1 : register(t54, space36);

Texture2D<float4> __3__36__0__0__g_puddleNoise : register(t34, space36);

Texture2D<float4> __3__36__0__0__g_puddleMask : register(t41, space36);

Texture2D<float4> __3__36__0__0__g_depth : register(t19, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t58, space36);

RWTexture2D<uint16_t> __3__38__0__1__g_sceneDecalMaskUAV : register(u17, space38);

RWTexture2D<uint4> __3__38__0__1__g_gbufferBaseColorUAV : register(u1, space38);

RWTexture2D<float4> __3__38__0__1__g_gbufferNormalUAV : register(u2, space38);

RWTexture2D<uint2> __3__38__0__1__g_materialIdStencilUAV : register(u4, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b18, space35) {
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

cbuffer __3__35__0__0__SceneCaptureConstantBuffer : register(b26, space35) {
  SceneCaptureTransform _sceneCapture[2] : packoffset(c000.x);
};

cbuffer __3__35__0__0__WeatherConstantBuffer : register(b43, space35) {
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
  float4 _29;
  int _226;
  float _303;
  float _318;
  float _497;
  float _498;
  float _499;
  float _37;
  float _39;
  float _40;
  float _42;
  float _43;
  float _44;
  float _45;
  float _47;
  float _48;
  float _49;
  float _50;
  float _52;
  float _53;
  float _54;
  float _55;
  float _57;
  float _58;
  float _59;
  float _60;
  float _76;
  float _81;
  float _82;
  float _83;
  float _84;
  float _85;
  int _87;
  int _88;
  float _94;
  float _95;
  float _112;
  float _114;
  float _116;
  int _126;
  int _132;
  int _133;
  int _134;
  float _137;
  float _138;
  float _139;
  float _140;
  float _142;
  float _164;
  float _165;
  float _166;
  float _168;
  float _169;
  float _170;
  float _171;
  float _174;
  float _175;
  float _178;
  float _179;
  float _183;
  float _185;
  float _186;
  float _187;
  float _188;
  float _190;
  float _193;
  float _194;
  float _195;
  float _196;
  float _205;
  float _209;
  float _213;
  float _215;
  float _216;
  float _217;
  float _218;
  float _228;
  float4 _245;
  float _248;
  float _255;
  float _257;
  float4 _262;
  float _268;
  float _288;
  int _291;
  bool _293;
  float _296;
  float _298;
  float _308;
  float _311;
  float _313;
  uint2 _325;
  float _327;
  float _328;
  float _329;
  float _330;
  float _332;
  float _333;
  float _335;
  float _336;
  float _338;
  float _339;
  float _342;
  float _345;
  float4 _365;
  float _370;
  float _372;
  float _374;
  float _376;
  float _383;
  int16_t _410;
  int _414;
  float _416;
  float _417;
  float _418;
  float _419;
  float _429;
  float _460;
  float _461;
  float _462;
  float _464;
  float _465;
  float _466;
  float _467;
  float _469;
  float _471;
  float _474;
  float _475;
  float _476;
  float _489;
  float _490;
  float _492;
  float _507;
  _26 = (uint)(SV_Position.x);
  _27 = (uint)(SV_Position.y);
  _29 = __3__36__0__0__g_depth.Load(int3(_26, _27, 0));  // [sem: _3__36__0__0__g_depth_load]
  if ((_29.x < 1e-07f) || (_29.x == 1.0f)) {
    if (true) discard;
  }
  _37 = (TEXCOORD.x * 2.0f) + -1.0f;
  _39 = 1.0f - (TEXCOORD.y * 2.0f);
  _40 = max(1e-07f, _29.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _42 = _invViewProjRelative[0].x;
  _43 = _invViewProjRelative[1].x;
  _44 = _invViewProjRelative[2].x;
  _45 = _invViewProjRelative[3].x;
  _47 = _invViewProjRelative[0].y;
  _48 = _invViewProjRelative[1].y;
  _49 = _invViewProjRelative[2].y;
  _50 = _invViewProjRelative[3].y;
  _52 = _invViewProjRelative[0].z;
  _53 = _invViewProjRelative[1].z;
  _54 = _invViewProjRelative[2].z;
  _55 = _invViewProjRelative[3].z;
  _57 = _invViewProjRelative[0].w;
  _58 = _invViewProjRelative[1].w;
  _59 = _invViewProjRelative[2].w;
  _60 = _invViewProjRelative[3].w;
  _76 = mad(_55, _40, mad(_50, _39, (_45 * _37))) + _60;
  _81 = _viewPos.x;
  _82 = _viewPos.y;
  _83 = _viewPos.z;
  _84 = _81 + ((mad(_52, _40, mad(_47, _39, (_42 * _37))) + _57) / _76);
  _85 = _83 + ((mad(_54, _40, mad(_49, _39, (_44 * _37))) + _59) / _76);
  _87 = _climateTextureSize.x;
  _88 = _climateTextureSize.y;
  _94 = _climateTextureOnePixelMeter.x;
  _95 = _climateTextureOnePixelMeter.y;
  _112 = min(max((((((float4)(__3__36__0__0__g_climateTex1.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((float)((int)((int)(_87) >> 1))) + (_84 / _94)) / ((float)((int)(_87)))), (1.0f - ((((float)((int)((int)(_88) >> 1))) + (_85 / _95)) / ((float)((int)(_88)))))), 0.0f))).x) * 100.0f) + -50.0f), -50.0f), 50.0f);
  _114 = _temperatureSnowStart;
  _116 = _temperatureSnowEnd;
  if (!(!(saturate((_112 - _114) / (_116 - _114)) <= 0.0f))) {
    if (true) discard;
  }
  _126 = (((uint2)(__3__36__0__0__g_stencil.Load(int3(_26, _27, 0)))).x) & 127;
  if (_126 == 97) {
    if (true) discard;
  }
  _132 = __3__38__0__1__g_gbufferBaseColorUAV[int2(_26, _27)].y;
  _133 = __3__38__0__1__g_gbufferBaseColorUAV[int2(_26, _27)].z;
  _134 = __3__38__0__1__g_gbufferBaseColorUAV[int2(_26, _27)].w;
  _137 = __3__38__0__1__g_gbufferNormalUAV[int2(_26, _27)].x;
  _138 = __3__38__0__1__g_gbufferNormalUAV[int2(_26, _27)].y;
  _139 = __3__38__0__1__g_gbufferNormalUAV[int2(_26, _27)].z;
  _140 = __3__38__0__1__g_gbufferNormalUAV[int2(_26, _27)].w;
  _142 = (float)((uint)((uint)(_132 & 255)));
  _164 = (saturate(_137 * 1.0009785f) * 2.0f) + -1.0f;
  _165 = (saturate(_138 * 1.0009785f) * 2.0f) + -1.0f;
  _166 = (saturate(_139 * 1.0009785f) * 2.0f) + -1.0f;
  _168 = rsqrt(dot(float3(_164, _165, _166), float3(_164, _165, _166)));  // [sem: invLength]
  _169 = _168 * _164;
  _170 = _168 * _165;
  _171 = _166 * _168;
  _174 = (((float)((uint)((uint)(((uint)((uint)(_134)) >> 8) & 255)))) * 0.007843138f) + -1.0f;
  _175 = (((float)((uint)((uint)(_134 & 255)))) * 0.007843138f) + -1.0f;
  _178 = (_174 + _175) * 0.5f;
  _179 = (_174 - _175) * 0.5f;
  _183 = (1.0f - abs(_178)) - abs(_179);
  _185 = rsqrt(dot(float3(_178, _179, _183), float3(_178, _179, _183)));  // [sem: invLength]
  _186 = _185 * _178;
  _187 = _185 * _179;
  _188 = _185 * _183;
  _190 = select((_171 >= 0.0f), 1.0f, -1.0f);
  _193 = -0.0f - (1.0f / (_190 + _171));
  _194 = _170 * _193;
  _195 = _194 * _169;
  _196 = _190 * _169;
  _205 = mad(_188, _169, mad(_187, _195, ((((_196 * _169) * _193) + 1.0f) * _186)));
  _209 = mad(_188, _170, mad(_187, (_190 + (_194 * _170)), ((_186 * _190) * _195)));
  _213 = mad(_188, _171, mad(_187, (-0.0f - _170), (-0.0f - (_196 * _186))));
  _215 = rsqrt(dot(float3(_205, _209, _213), float3(_205, _209, _213)));  // [sem: invLength]
  _216 = _215 * _205;
  _217 = _215 * _209;
  _218 = _215 * _213;
  if ((uint)((int)(_126) + (int)(-11)) < (uint)9) {
    _226 = ((int)min((uint)(((int)max((uint)(((int)((uint)(_142)))), (uint)(11)))), (uint)(19)));
  } else {
    _226 = _126;
  }
  _228 = _paramShading.y;
  bool __defer_225_241 = false;
  if (!(!(_228 >= 2.0f)) || ((!(_228 >= 2.0f)) && (!((_226 == 20) || (((_226 & -4) == 16) || ((_226 == 13) || ((_226 == 12) && (_228 >= 1.0f)))))))) {
    __defer_225_241 = true;
  } else {
  }
  if (__defer_225_241) {
    if (true) discard;
  }
  // [sem: _3__36__0__0__g_puddleMask_sampleLod]
  _245 = __3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
  _248 = dot(float3(_216, _217, _218), float3(0.0f, 1.0f, 0.0f));
  _255 = _snowRate;
  _257 = _puddleScale;
  // [sem: _3__36__0__0__g_puddleNoise_sampleLod]
  _262 = __3__36__0__0__g_puddleNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((_257 * _84), (_257 * _85)), 0.0f);
  _268 = sin((_262.x + _262.y) * 0.5f);
  _288 = _snowAmount;
  _291 = _weatherCheckFlag;
  _293 = ((_291 & 1) == 0);
  if (!_293) {
    _296 = _temperatureSnowStart;
    _298 = _temperatureSnowEnd;
    _303 = saturate((_112 - _296) / (_298 - _296));  // [sem: expr_sat]
  } else {
    _303 = 0.0f;  // [sem: expr_sat]
  }
  // RenoDX: >>> [Patch: FoliageSnowCoverEdge] [Version: 2.04.03]
  // Description: The snow amount (_308) is scaled by a screen-space cover mask (g_puddleMask, the same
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
  float _renodxSnowExposure = (1.0f - _245.y) * _245.x;
  if (FOLIAGE_SNOW_PATCH_FIX == 1.f) {
    _renodxSnowExposure = RenodxFoliageSnowExposure(RenodxFoliageSnowWideCover(float2(TEXCOORD.x, TEXCOORD.y)), RenodxFoliageSnowLeafKey(__3__38__0__1__g_gbufferBaseColorUAV[int2(_26, _27)].x, (uint)_132));
  }
  _308 = (_renodxSnowExposure * saturate(exp2(log2(_248 + 0.5f) * 5.0f))) * (_303 + (saturate((((exp2(log2(dot(float3(sqrt(_268 * _262.x), sqrt(_268 * _262.y), sqrt(_268 * _262.z)), float3(0.0f, 1.0f, 0.0f))) * (2.0f - (_255 * 1.4f))) * ((_255 * 2.4f) + 0.6f)) + -0.5f) * 3.5f) + 0.5f) * _288));
  // RenoDX: <<< [Patch: FoliageSnowCoverEdge]
  if (!_293) {
    _311 = _temperatureSnowStart;
    _313 = _temperatureSnowEnd;
    _318 = saturate((_112 - _311) / (_313 - _311));  // [sem: expr_sat]
  } else {
    _318 = 0.0f;  // [sem: expr_sat]
  }
  bool __defer_317_531 = false;
  bool __defer_317_407 = false;
  if ((_226 == 16) || ((uint)((int)((uint)((uint)(_226)) + (uint)(-17))) < (uint)2)) {
    __3__36__0__0__g_captureScene.GetDimensions(_325.x, _325.y);
    _327 = _sceneCapture[0]._captureMatrixRelativePosition.x;
    _328 = _84 - _327;
    _329 = _sceneCapture[0]._captureMatrixRelativePosition.z;
    _330 = _85 - _329;
    _332 = _sceneCapture[0]._captureMatrixRelativeTexScale[0].x;
    _333 = _sceneCapture[0]._captureMatrixRelativeTexScale[1].x;
    _335 = _sceneCapture[0]._captureMatrixRelativeTexScale[0].z;
    _336 = _sceneCapture[0]._captureMatrixRelativeTexScale[1].z;
    _338 = _sceneCapture[0]._captureMatrixRelativeTexScale[0].w;
    _339 = _sceneCapture[0]._captureMatrixRelativeTexScale[1].w;
    _342 = _338 + mad(_335, _330, (_332 * _328));
    _345 = mad(_336, _330, (_333 * _328)) + _339;
    if (saturate(_342) == _342) {
      if (((saturate(_345) == _345) && (_342 > (1.0f / ((float)((int)((int)(_325.x))))))) && (_345 > (1.0f / ((float)((int)((int)(_325.y))))))) {
        // [sem: _3__36__0__0__g_terrainMeshHeightDepth_sampleLod]
        _365 = __3__36__0__0__g_terrainMeshHeightDepth.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_342, _345), 0.0f);
        _370 = _sceneCapture[0]._captureMatrixInv[1].x;
        _372 = _sceneCapture[0]._captureMatrixInv[1].y;
        _374 = _sceneCapture[0]._captureMatrixInv[1].z;
        _376 = _sceneCapture[0]._captureMatrixInv[1].w;
        _383 = max(0.0f, (((_82 + ((mad(_53, _40, mad(_48, _39, (_43 * _37))) + _58) / _76)) - _376) - mad(_374, min(_365.x, min(_365.x, (((float4)(__3__36__0__0__g_captureScene.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_342, _345), 0.0f))).x))), mad(_372, _345, (_370 * _342)))));
        if ((((max((_318 + -0.2f), 0.0f) * 1.25f) - (max(_383, ((_383 * 3.0f) * (((float4)(__3__36__0__0__g_puddleNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((_84 * 0.5f), (_85 * 0.5f)), 0.0f))).y))) * 0.5f)) > 0.5f) || ((!(((max((_318 + -0.2f), 0.0f) * 1.25f) - (max(_383, ((_383 * 3.0f) * (((float4)(__3__36__0__0__g_puddleNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((_84 * 0.5f), (_85 * 0.5f)), 0.0f))).y))) * 0.5f)) > 0.5f)) && (saturate(dot(float3(_169, _170, _171), float3(0.0f, 1.0f, 0.0f))) < _308))) {
          __defer_317_407 = true;
        } else {
          __defer_317_531 = true;
        }
      } else {
        __defer_317_531 = true;
      }
    } else {
      __defer_317_531 = true;
    }
  } else {
    if (((_318 * 10.0f) * saturate(_248)) > (1.0f - _308)) {
      __defer_317_407 = true;
    } else {
      __defer_317_531 = true;
    }
  }
  if (__defer_317_407) {
    _410 = __3__38__0__1__g_sceneDecalMaskUAV[int2(_26, _27)];
    __3__38__0__1__g_sceneDecalMaskUAV[int2(_26, _27)] = ((int)((int16_t)(_410) | (int16_t)(254)));
    _414 = __3__38__0__1__g_materialIdStencilUAV[int2(_26, _27)].y;
    __3__38__0__1__g_materialIdStencilUAV[int2(_26, _27)] = int2(98, _414);
    _416 = rsqrt(dot(float3(_216, _217, _218), float3(_216, _217, _218)));  // [sem: invLength]
    _417 = _416 * _216;
    _418 = _416 * _217;
    _419 = _416 * _218;
    _429 = rsqrt(dot(float3(_169, _170, _171), float3(_169, _170, _171))) * 0.5f;
    _460 = (saturate(((float)((uint)((uint)(round(saturate((_429 * _169) + 0.5f) * 1022.0f))))) * 0.0009784736f) * 2.0f) + -1.0f;
    _461 = (saturate(((float)((uint)((uint)(round(saturate((_429 * _170) + 0.5f) * 1022.0f))))) * 0.0009784736f) * 2.0f) + -1.0f;
    _462 = (saturate(((float)((uint)((uint)(round(saturate((_429 * _171) + 0.5f) * 1022.0f))))) * 0.0009784736f) * 2.0f) + -1.0f;
    _464 = rsqrt(dot(float3(_460, _461, _462), float3(_460, _461, _462)));  // [sem: invLength]
    _465 = _464 * _460;
    _466 = _464 * _461;
    _467 = _462 * _464;
    _469 = saturate(dot(float3(_417, _418, _419), float3(_465, _466, _467)));  // [sem: expr_sat]
    _471 = select((_467 >= 0.0f), 1.0f, -1.0f);
    _474 = -0.0f - (1.0f / (_471 + _467));
    _475 = _466 * _474;
    _476 = _475 * _465;
    if (!(_469 > 0.999999f)) {
      _489 = dot(float3(_417, _418, _419), float3(((((_465 * _465) * _474) * _471) + 1.0f), (_476 * _471), (-0.0f - (_471 * _465))));
      _490 = dot(float3(_417, _418, _419), float3(_476, (_471 + (_475 * _466)), (-0.0f - _466)));
      _492 = rsqrt(dot(float3(_489, _490, _469), float3(_489, _490, _469)));  // [sem: invLength]
      _497 = (_492 * _489);
      _498 = (_492 * _490);
      _499 = (_492 * _469);
    } else {
      _497 = 0.0f;
      _498 = 0.0f;
      _499 = 1.0f;
    }
    _507 = 0.5f / ((abs(_498) + abs(_497)) + saturate(_499));
    SV_Target.x = 58596u;
    SV_Target.y = ((uint)((int)min((uint)(65535), (uint)(((int)((int)min((uint)(255), (uint)(((int)((uint)(round(saturate(_142 * 0.003921569f) * 255.0f))))))) | (int)(58368))))));
    SV_Target.z = ((uint)((int)min((uint)(65535), (uint)(((int)((int)min((uint)(255), (uint)(((int)((uint)(round(select((((int)((uint)((_140 * 3.0f) + 0.5f))) == 3), 0.0f, ((float)((uint)((uint)(_133 & 255)))))))))))) | (int)(52224))))));
    SV_Target.w = ((uint)((int)min((uint)(65535), (uint)(((int)((int)min((uint)(255), (uint)(((int)((uint)(round(saturate((_507 * (_497 - _498)) + 0.5f) * 255.0f))))))) | (int)((int)((uint)((uint)((int)min((uint)(255), (uint)(((int)((uint)(round(saturate((_507 * (_498 + _497)) + 0.5f) * 255.0f)))))))) << 8)))))));
  }
  if (__defer_317_531) {
    if (true) discard;
    SV_Target.x = 0u;
    SV_Target.y = 0u;
    SV_Target.z = 0u;
    SV_Target.w = 0u;
  }
  return SV_Target;
}
