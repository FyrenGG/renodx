struct GlareInstanceData {
  float4 _uv;
  float4 _position;
  float4 _luminance;
  float4 _vertexNormal;
};


Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<float4> __3__36__0__0__g_sceneColorLightingOnlyForAwb : register(t58, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t79, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t17, space36);

Texture2D<float4> __3__36__0__0__g_vertexNormal : register(t37, space36);

Texture2D<float3> __3__36__0__0__g_SpecularGlareSource : register(t22, space36);

RWStructuredBuffer<uint> __3__39__0__1__g_histogramUAV : register(u9, space39);

RWStructuredBuffer<uint> __3__39__0__1__g_histogram2UAV : register(u10, space39);

RWStructuredBuffer<uint> __3__39__0__1__g_histogramRUAV : register(u11, space39);

RWStructuredBuffer<uint> __3__39__0__1__g_histogramGUAV : register(u12, space39);

RWStructuredBuffer<uint> __3__39__0__1__g_histogramBUAV : register(u13, space39);

RWTexture2D<float3> __3__38__0__1__g_glareSourceUAV : register(u23, space38);

RWTexture2D<float3> __3__38__0__1__g_colorAdatationSourceUAV : register(u24, space38);

RWStructuredBuffer<GlareInstanceData> __3__39__0__1__g_glareInstanceUAV : register(u5, space39);

RWByteAddressBuffer __3__39__0__1__g_glareInstanceCounterUAV : register(u1, space39);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b16, space35) {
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

SamplerState __0__4__0__0__g_staticBilinearBlackBorder : register(s4, space4);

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
  float _29;
  float _30;
  float _34;
  float _35;
  float _36;
  float _37;
  float _40;
  float _42;
  float4 _45;
  float _50;
  float _51;
  float _52;
  float _53;
  uint2 _57;
  int _59;
  float _61;
  float _62;
  float _63;
  float _64;
  float _66;
  float _67;
  float _68;
  float _69;
  float _71;
  float _72;
  float _73;
  float _74;
  float _76;
  float _77;
  float _78;
  float _79;
  float _95;
  float _96;
  float _97;
  float _98;
  float _100;
  bool _101;
  bool _121;
  bool _122;
  bool _125;
  bool _126;
  bool _127;
  bool _128;
  float _254;
  float _267;
  float _412;
  float _413;
  float _414;
  float _108;
  float _109;
  float _110;
  float _113;
  bool _116;
  bool _117;
  float4 _132;
  bool _140;
  float _142;
  float _152;
  float _153;
  float _154;
  float _156;
  float _161;
  float _164;
  float _165;
  float _166;
  float _167;
  float _168;
  float4 _170;
  float _175;
  float4 _176;
  float _181;
  float4 _182;
  float4 _186;
  float _195;
  float _197;
  float _199;
  float _201;
  float _204;
  float _235;
  float _236;
  float _237;
  float _240;
  float _242;
  float _249;
  bool _256;
  float _258;
  float _268;
  float _269;
  float _270;
  float _271;
  float _278;
  float _279;
  float _280;
  float _281;
  int _283;
  float _286;
  float _289;
  float _293;
  float _294;
  float _295;
  float3 _310;
  float _314;
  float _315;
  float _329;
  float _330;
  float _331;
  float _332;
  float _338;
  bool _339;
  bool _342;
  float _344;
  float _345;
  float _349;
  float _356;
  float _357;
  float _358;
  float _367;
  float _370;
  float _371;
  float _372;
  float _373;
  float _380;
  float _381;
  float _382;
  int _384;
  float _390;
  float _391;
  float _392;
  float _393;
  float _404;
  float _405;
  float _407;
  uint _424;
  uint _426;
  uint _428;
  float _433;
  float _437;
  float _439;
  float _440;
  bool _444;
  float _448;
  float4 _451;
  bool _453;
  bool _454;
  int _457;
  float _459;
  float _460;
  uint _475;
  uint _477;
  bool _480;
  int _482;
  float _493;
  float _494;
  uint _514;
  uint _516;
  uint _518;
  int _522;
  int _525;
  int _530;
  int _534;
  int _538;
  float _542;
  int _565;
  float _569;
  float _570;
  float _571;
  float _572;
  float _574;
  float _575;
  float _576;
  float _577;
  float _579;
  float _580;
  float _581;
  float _582;
  float _584;
  float _585;
  float _586;
  float _587;
  float _603;
  _global_5 = 0;
  _global_6 = 0;
  _global_7 = 0;
  GroupMemoryBarrierWithGroupSync();
  _29 = (float)((uint)(SV_DispatchThreadID.x));
  _30 = (float)((uint)(SV_DispatchThreadID.y));
  _34 = _textureSizeAndInvSize.z;
  _35 = _textureSizeAndInvSize.w;
  _36 = _34 * (_29 + 0.5f);
  _37 = _35 * (_30 + 0.5f);
  _40 = (_36 * 2.0f) + -1.0f;
  _42 = -0.0f - ((_37 * 2.0f) + -1.0f);
  _45 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_36, _37), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _50 = _bufferSizeAndInvSize.x;
  _51 = _bufferSizeAndInvSize.y;
  _52 = _50 * _36;
  _53 = _51 * _37;
  _57 = __3__36__0__0__g_stencil.Load(int3(((int)(_52)), ((int)(_53)), 0));  // [sem: _3__36__0__0__g_stencil_load]
  _59 = _57.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _61 = _invViewProjRelative[0].x;
  _62 = _invViewProjRelative[1].x;
  _63 = _invViewProjRelative[2].x;
  _64 = _invViewProjRelative[3].x;
  _66 = _invViewProjRelative[0].y;
  _67 = _invViewProjRelative[1].y;
  _68 = _invViewProjRelative[2].y;
  _69 = _invViewProjRelative[3].y;
  _71 = _invViewProjRelative[0].z;
  _72 = _invViewProjRelative[1].z;
  _73 = _invViewProjRelative[2].z;
  _74 = _invViewProjRelative[3].z;
  _76 = _invViewProjRelative[0].w;
  _77 = _invViewProjRelative[1].w;
  _78 = _invViewProjRelative[2].w;
  _79 = _invViewProjRelative[3].w;
  _95 = mad(_74, 1e-07f, mad(_69, _42, (_64 * _40))) + _79;
  _96 = (mad(_71, 1e-07f, mad(_66, _42, (_61 * _40))) + _76) / _95;
  _97 = (mad(_72, 1e-07f, mad(_67, _42, (_62 * _40))) + _77) / _95;
  _98 = (mad(_73, 1e-07f, mad(_68, _42, (_63 * _40))) + _78) / _95;
  _100 = rsqrt(dot(float3(_96, _97, _98), float3(_96, _97, _98)));  // [sem: invLength]
  _101 = (_59 == 0);
  bool __defer_0_120 = false;
  if (_101) {
    _108 = _sunDirection.x;
    _109 = _sunDirection.y;
    _110 = _sunDirection.z;
    _113 = _sunSizeAngleCosine;
    _121 = (dot(float3((_100 * _96), (_100 * _97), (_100 * _98)), float3(_108, _109, _110)) > _113);
    _122 = false;
    __defer_0_120 = true;
  } else {
    _116 = (_59 == 28);
    _117 = (_59 == 56);
    if (!or((_59 == 26), _116)) {
      _121 = false;
      _122 = _117;
      __defer_0_120 = true;
    } else {
      _125 = _117;
      _126 = _116;
      _127 = false;
      _128 = true;
    }
  }
  if (__defer_0_120) {
    _125 = _122;
    _126 = false;
    _127 = _121;
    _128 = (_59 == 27);
  }
  _132 = __3__36__0__0__g_vertexNormal.Load(int3(((int)((uint)(_52))), ((int)((uint)(_53))), 0));  // [sem: _3__36__0__0__g_vertexNormal_load]
  _140 = (((int)((uint)((_132.w * 3.0f) + 0.5f))) == 3);  // [sem: _3__36__0__0__g_vertexNormal_load_derived]
  _142 = select(_128, 0.5f, select(_140, 1.0f, 0.0f));
  _152 = (saturate(_132.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_vertexNormal_load_derived]
  _153 = (saturate(_132.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_vertexNormal_load_derived]
  _154 = (saturate(_132.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_vertexNormal_load_derived]
  _156 = rsqrt(dot(float3(_152, _153, _154), float3(_152, _153, _154)));  // [sem: invLength]
  _161 = __3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_36, _37), 0.0f);  // [sem: _3__36__0__0__g_depth_sampleLod]
  _164 = _nearFarProj.x;
  _165 = max(1e-07f, _161.x);  // [sem: _3__36__0__0__g_depth_sampleLod_derived]
  _166 = _164 / _165;
  _167 = _34 * _29;
  _168 = _35 * _30;
  _170 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_167, _168), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _175 = _34 * (_29 + 1.0f);
  _176 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_175, _168), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _181 = _35 * (_30 + 1.0f);
  _182 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_167, _181), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _186 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_175, _181), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _195 = 1.0f / (dot(float3(_170.x, _170.y, _170.z), float3(0.212671f, 0.71516f, 0.072169f)) + 10.0f);
  _197 = 1.0f / (dot(float3(_176.x, _176.y, _176.z), float3(0.212671f, 0.71516f, 0.072169f)) + 10.0f);
  _199 = 1.0f / (dot(float3(_182.x, _182.y, _182.z), float3(0.212671f, 0.71516f, 0.072169f)) + 10.0f);
  _201 = 1.0f / (dot(float3(_186.x, _186.y, _186.z), float3(0.212671f, 0.71516f, 0.072169f)) + 10.0f);
  _204 = ((_197 + _195) + _199) + _201;
  _235 = -0.0f - min(0.0f, (-0.0f - (((((_197 * _176.x) + (_195 * _170.x)) + (_199 * _182.x)) + (_201 * _186.x)) / _204)));
  _236 = -0.0f - min(0.0f, (-0.0f - (((((_197 * _176.y) + (_195 * _170.y)) + (_199 * _182.y)) + (_201 * _186.y)) / _204)));
  _237 = -0.0f - min(0.0f, (-0.0f - (((((_197 * _176.z) + (_195 * _170.z)) + (_199 * _182.z)) + (_201 * _186.z)) / _204)));
  if (_127) {
    _240 = _glareParam.w;
    _242 = _exposure2.x;
    _254 = (max(min(_242, 2.0f), 0.5f) * _240);
  } else {
    if (_126) {
      _249 = _exposure0.y;
      _254 = (120.0f / max(0.2f, min(_249, 0.4f)));
    } else {
      _254 = 1.0f;
    }
  }
  _256 = (_142 > 0.0f);
  _258 = _exposure0.y;
  if (_256) {
    _267 = ((_142 * 0.004f) * min(_258, 20.0f));
  } else {
    _267 = (min(_258, 25.0f) * 0.001f);
  }
  _268 = _267 * select(_125, 300.0f, _254);
  _269 = _268 * _235;
  _270 = _268 * _236;
  _271 = _268 * _237;
  _278 = _142 * 48.5203f;
  _279 = log2(_269 + 1.0f) * _278;
  _280 = log2(_270 + 1.0f) * _278;
  _281 = log2(_271 + 1.0f) * _278;
  _283 = _isPhotosensitiveMode_isAllolwBlood;
  _286 = select(((_283 & 2) != 0), 0.02f, 1.0f);
  _289 = saturate(dot(float3(_269, _270, _271), float3(0.212671f, 0.71516f, 0.072169f)) * 50.0f);  // [sem: expr_sat]
  _293 = select(_256, (_279 * _279), _269);
  _294 = select(_256, (_280 * _280), _270);
  _295 = select(_256, (_281 * _281), _271);
  // [sem: _3__36__0__0__g_SpecularGlareSource_sampleLod]
  _310 = __3__36__0__0__g_SpecularGlareSource.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_36, _37), 0.0f);
  _314 = _36 + -0.5f;
  _315 = _37 + -0.5f;
  _329 = (1.0f - saturate(_166 * 0.001f)) * (exp2(log2(1.0f - saturate(sqrt((_314 * _314) + (_315 * _315)) * 2.0f))) * 0.125f);
  _330 = _329 * _310.x;
  _331 = _329 * _310.y;
  _332 = _329 * _310.z;
  __3__38__0__1__g_glareSourceUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float3((_330 + (((_289 * (_269 - _293)) + _293) * _286)), (_331 + ((lerp(_294, _270, _289)) * _286)), (_332 + ((lerp(_295, _271, _289)) * _286)));
  _338 = _whiteBalance.w;
  _339 = (_338 > 0.001f);
  _342 = or(((uint)((int)(_59) + (int)(-105)) < (uint)2), _128);
  _344 = (_45.x + _45.y) + _45.z;
  _345 = _344 * 0.33333334f;
  _349 = 1.5f - (saturate(_344 * 0.00033333333f) * 0.5f);
  _356 = (_349 * (_45.x - _345)) + _345;
  _357 = (_349 * (_45.y - _345)) + _345;
  _358 = (_349 * (_45.z - _345)) + _345;
  if (or(_342, _140)) {
    _367 = _exposure0.y;
    _370 = ((_345 / max((((_356 + _357) + _358) * 0.33333334f), 0.0001f)) * 0.002f) * min(_367, 20.0f);
    _371 = _370 * _356;
    _372 = _370 * _357;
    _373 = _370 * _358;
    _380 = log2(_371 + 1.0f) * 24.26015f;
    _381 = log2(_372 + 1.0f) * 24.26015f;
    _382 = log2(_373 + 1.0f) * 24.26015f;
    _384 = _isPhotosensitiveMode_isAllolwBlood;
    _390 = saturate(dot(float3(_371, _372, _373), float3(0.212671f, 0.71516f, 0.072169f)) * 50.0f);  // [sem: expr_sat]
    _391 = _380 * _380;
    _392 = _381 * _381;
    _393 = _382 * _382;
    _404 = _renderParam.z;
    _405 = _renderParam.w;
    _407 = select(_342, _404, _405) * select(((_384 & 2) != 0), 0.02f, 1.0f);
    _412 = (_407 * ((_390 * (_371 - _391)) + _391));
    _413 = (_407 * ((_390 * (_372 - _392)) + _392));
    _414 = (_407 * ((_390 * (_373 - _393)) + _393));
  } else {
    _412 = 0.0f;
    _413 = 0.0f;
    _414 = 0.0f;
  }
  __3__38__0__1__g_colorAdatationSourceUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float3(_412, _413, _414);
  _global_0[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
  _global_1[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
  if (_339) {
    _global_2[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
    _global_3[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
    _global_4[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
  }
  InterlockedMax(_global_5, (uint)((uint)((int)(uint)(_101))), _424);
  InterlockedMax(_global_6, (uint)((uint)((int)(uint)(_140))), _426);
  InterlockedMax(_global_7, (uint)((uint)((int)(uint)(_342))), _428);
  GroupMemoryBarrierWithGroupSync();
  _433 = _bufferSizeAndInvSize.y;
  _437 = _viewPos.w;
  _439 = max(0.0f, (_437 + -16.0f));
  _440 = (float)((int)((int)((uint)(_433 * _37))));
  _444 = and((!(_440 <= _439)), (!(_440 >= (_433 - _439))));
  _448 = dot(float3(select(_444, _45.x, 0.0f), select(_444, _45.y, 0.0f), select(_444, _45.z, 0.0f)), float3(0.212671f, 0.71516f, 0.072169f));
  // [sem: _3__36__0__0__g_sceneColorLightingOnlyForAwb_sampleLod]
  _451 = __3__36__0__0__g_sceneColorLightingOnlyForAwb.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_36, _37), 0.0f);
  _453 = (_451.w > 0.0f);  // [sem: _3__36__0__0__g_sceneColorLightingOnlyForAwb_sampleLod_derived]
  _454 = (_161.x < 1e-07f);  // [sem: _3__36__0__0__g_depth_sampleLod_derived]
  _457 = select(or(_454, (_161.x == 1.0f)), 1, 4);
  _459 = _histogramParam.x;
  _460 = _histogramParam.y;
  InterlockedAdd(_global_1[min((uint)(((int)((uint)(saturate((log2(dot(float3(_235, _236, _237), float3(0.212671f, 0.71516f, 0.072169f))) * _459) + _460) * 255.0f)))), 255u)], (uint)((uint)(_457)), _475);
  InterlockedAdd(_global_0[min((uint)(((int)((uint)(saturate((log2(_448) * _459) + _460) * 255.0f)))), 255u)], (uint)((uint)(_457)), _477);
  _480 = !(_161.x == 1.0f);  // [sem: _3__36__0__0__g_depth_sampleLod_derived]
  _482 = (int)(_59) + (int)(-51);
  if (and(((uint)_482 > (uint)16), and(_480, and((!(_161.x < 1e-07f)), _339)))) {
    _493 = _histogramParam.x;
    _494 = _histogramParam.y;
    InterlockedAdd(_global_2[min((uint)(((int)((uint)(saturate((log2(select(_453, _451.x, _448)) * _493) + _494) * 255.0f)))), 255u)], (uint)((uint)(_457)), _514);
    InterlockedAdd(_global_3[min((uint)(((int)((uint)(saturate((log2(select(_453, _451.y, _448)) * _493) + _494) * 255.0f)))), 255u)], (uint)((uint)(_457)), _516);
    InterlockedAdd(_global_4[min((uint)(((int)((uint)(saturate((log2(select(_453, _451.z, _448)) * _493) + _494) * 255.0f)))), 255u)], (uint)((uint)(_457)), _518);
  }
  GroupMemoryBarrierWithGroupSync();
  InterlockedAdd(__3__39__0__1__g_histogram2UAV[(int)(SV_GroupIndex)], (_global_1[min((uint)((int)(SV_GroupIndex)), 255u)]), _522);
  InterlockedAdd(__3__39__0__1__g_histogramUAV[(int)(SV_GroupIndex)], (_global_0[min((uint)((int)(SV_GroupIndex)), 255u)]), _525);
  if (_339) {
    InterlockedAdd(__3__39__0__1__g_histogramRUAV[(int)(SV_GroupIndex)], (_global_2[min((uint)((int)(SV_GroupIndex)), 255u)]), _530);
    InterlockedAdd(__3__39__0__1__g_histogramGUAV[(int)(SV_GroupIndex)], (_global_3[min((uint)((int)(SV_GroupIndex)), 255u)]), _534);
    InterlockedAdd(__3__39__0__1__g_histogramBUAV[(int)(SV_GroupIndex)], (_global_4[min((uint)((int)(SV_GroupIndex)), 255u)]), _538);
  }
  _542 = _329 * ((_310.z + _310.x) + _310.y);
  if (and(_480, (!or(_454, or((!(_542 > 0.5f)), (((int)((int)(_global_6) | (int)(_global_5)) | (int)(_global_7)) != 0)))))) {
    __3__39__0__1__g_glareInstanceCounterUAV.InterlockedAdd(0, 1, _565);
    if ((uint)_565 < (uint)999) {
      _569 = _invViewProj[0].x;
      _570 = _invViewProj[1].x;
      _571 = _invViewProj[2].x;
      _572 = _invViewProj[3].x;
      _574 = _invViewProj[0].y;
      _575 = _invViewProj[1].y;
      _576 = _invViewProj[2].y;
      _577 = _invViewProj[3].y;
      _579 = _invViewProj[0].z;
      _580 = _invViewProj[1].z;
      _581 = _invViewProj[2].z;
      _582 = _invViewProj[3].z;
      _584 = _invViewProj[0].w;
      _585 = _invViewProj[1].w;
      _586 = _invViewProj[2].w;
      _587 = _invViewProj[3].w;
      _603 = mad(_582, _165, mad(_577, _42, (_572 * _40))) + _587;
      GlareInstanceData __struct_store_0;
      __struct_store_0._uv = float4(_36, _37, 0.0f, _166);
      __struct_store_0._position = float4(((mad(_579, _165, mad(_574, _42, (_569 * _40))) + _584) / _603), ((mad(_580, _165, mad(_575, _42, (_570 * _40))) + _585) / _603), ((mad(_581, _165, mad(_576, _42, (_571 * _40))) + _586) / _603), select(((uint)_482 < (uint)17), 1.0f, 0.0f));
      __struct_store_0._luminance = float4(_330, _331, _332, _542);
      __struct_store_0._vertexNormal = float4((_156 * _152), (_156 * _153), (_154 * _156), select(or((_59 == 11), or(((_57.x & 126) == 12), or(((_57.x & 125) == 17), (_59 == 18)))), 1.0f, 0.0f));
      __3__39__0__1__g_glareInstanceUAV[_565] = __struct_store_0;
    }
  }
}
