Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<float4> __3__36__0__0__g_sceneColorLightingOnlyForAwb : register(t58, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t79, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t17, space36);

Texture2D<float4> __3__36__0__0__g_vertexNormal : register(t37, space36);

RWStructuredBuffer<uint> __3__39__0__1__g_histogramUAV : register(u9, space39);

RWStructuredBuffer<uint> __3__39__0__1__g_histogram2UAV : register(u10, space39);

RWStructuredBuffer<uint> __3__39__0__1__g_histogramRUAV : register(u11, space39);

RWStructuredBuffer<uint> __3__39__0__1__g_histogramGUAV : register(u12, space39);

RWStructuredBuffer<uint> __3__39__0__1__g_histogramBUAV : register(u13, space39);

RWTexture2D<float3> __3__38__0__1__g_glareSourceUAV : register(u23, space38);

RWTexture2D<float3> __3__38__0__1__g_colorAdatationSourceUAV : register(u24, space38);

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
  bool _117;
  bool _118;
  bool _121;
  bool _122;
  bool _123;
  bool _124;
  float _226;
  float _239;
  float _356;
  float _357;
  float _358;
  float _104;
  float _105;
  float _106;
  float _109;
  bool _112;
  bool _113;
  bool _133;
  float _135;
  float _137;
  float _139;
  float _140;
  float4 _142;
  float _147;
  float4 _148;
  float _153;
  float4 _154;
  float4 _158;
  float _167;
  float _169;
  float _171;
  float _173;
  float _176;
  float _207;
  float _208;
  float _209;
  float _212;
  float _214;
  float _221;
  bool _228;
  float _230;
  float _240;
  float _241;
  float _242;
  float _243;
  float _250;
  float _251;
  float _252;
  float _253;
  int _255;
  float _258;
  float _261;
  float _265;
  float _266;
  float _267;
  float _282;
  bool _283;
  bool _286;
  float _288;
  float _289;
  float _293;
  float _300;
  float _301;
  float _302;
  float _311;
  float _314;
  float _315;
  float _316;
  float _317;
  float _324;
  float _325;
  float _326;
  int _328;
  float _334;
  float _335;
  float _336;
  float _337;
  float _348;
  float _349;
  float _351;
  uint _368;
  uint _370;
  uint _372;
  float _374;
  float _378;
  float _380;
  float _381;
  bool _385;
  float _389;
  float4 _392;
  bool _394;
  int _398;
  float _400;
  float _401;
  uint _416;
  uint _418;
  float _434;
  float _435;
  uint _455;
  uint _457;
  uint _459;
  int _463;
  int _466;
  int _471;
  int _475;
  int _479;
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
  bool __defer_0_116 = false;
  if (_97) {
    _104 = _sunDirection.x;
    _105 = _sunDirection.y;
    _106 = _sunDirection.z;
    _109 = _sunSizeAngleCosine;
    _117 = (dot(float3((_96 * _92), (_96 * _93), (_96 * _94)), float3(_104, _105, _106)) > _109);
    _118 = false;
    __defer_0_116 = true;
  } else {
    _112 = (_55 == 28);
    _113 = (_55 == 56);
    if (!or((_55 == 26), _112)) {
      _117 = false;
      _118 = _113;
      __defer_0_116 = true;
    } else {
      _121 = _113;
      _122 = _112;
      _123 = false;
      _124 = true;
    }
  }
  if (__defer_0_116) {
    _121 = _118;
    _122 = false;
    _123 = _117;
    _124 = (_55 == 27);
  }
  _133 = (((int)((uint)(((((float4)(__3__36__0__0__g_vertexNormal.Load(int3(((int)((uint)(_48))), ((int)((uint)(_49))), 0)))).w) * 3.0f) + 0.5f))) == 3);
  _135 = select(_124, 0.5f, select(_133, 1.0f, 0.0f));
  _137 = __3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_32, _33), 0.0f);  // [sem: _3__36__0__0__g_depth_sampleLod]
  _139 = _30 * _25;
  _140 = _31 * _26;
  _142 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_139, _140), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _147 = _30 * (_25 + 1.0f);
  _148 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_147, _140), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _153 = _31 * (_26 + 1.0f);
  _154 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_139, _153), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _158 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_147, _153), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _167 = 1.0f / (dot(float3(_142.x, _142.y, _142.z), float3(0.212671f, 0.71516f, 0.072169f)) + 10.0f);
  _169 = 1.0f / (dot(float3(_148.x, _148.y, _148.z), float3(0.212671f, 0.71516f, 0.072169f)) + 10.0f);
  _171 = 1.0f / (dot(float3(_154.x, _154.y, _154.z), float3(0.212671f, 0.71516f, 0.072169f)) + 10.0f);
  _173 = 1.0f / (dot(float3(_158.x, _158.y, _158.z), float3(0.212671f, 0.71516f, 0.072169f)) + 10.0f);
  _176 = ((_169 + _167) + _171) + _173;
  _207 = -0.0f - min(0.0f, (-0.0f - (((((_169 * _148.x) + (_167 * _142.x)) + (_171 * _154.x)) + (_173 * _158.x)) / _176)));
  _208 = -0.0f - min(0.0f, (-0.0f - (((((_169 * _148.y) + (_167 * _142.y)) + (_171 * _154.y)) + (_173 * _158.y)) / _176)));
  _209 = -0.0f - min(0.0f, (-0.0f - (((((_169 * _148.z) + (_167 * _142.z)) + (_171 * _154.z)) + (_173 * _158.z)) / _176)));
  if (_123) {
    _212 = _glareParam.w;
    _214 = _exposure2.x;
    _226 = (max(min(_214, 2.0f), 0.5f) * _212);
  } else {
    if (_122) {
      _221 = _exposure0.y;
      _226 = (120.0f / max(0.2f, min(_221, 0.4f)));
    } else {
      _226 = 1.0f;
    }
  }
  _228 = (_135 > 0.0f);
  _230 = _exposure0.y;
  if (_228) {
    _239 = ((_135 * 0.004f) * min(_230, 20.0f));
  } else {
    _239 = (min(_230, 25.0f) * 0.001f);
  }
  _240 = _239 * select(_121, 300.0f, _226);
  _241 = _240 * _207;
  _242 = _240 * _208;
  _243 = _240 * _209;
  _250 = _135 * 48.5203f;
  _251 = log2(_241 + 1.0f) * _250;
  _252 = log2(_242 + 1.0f) * _250;
  _253 = log2(_243 + 1.0f) * _250;
  _255 = _isPhotosensitiveMode_isAllolwBlood;
  _258 = select(((_255 & 2) != 0), 0.02f, 1.0f);
  _261 = saturate(dot(float3(_241, _242, _243), float3(0.212671f, 0.71516f, 0.072169f)) * 50.0f);  // [sem: expr_sat]
  _265 = select(_228, (_251 * _251), _241);
  _266 = select(_228, (_252 * _252), _242);
  _267 = select(_228, (_253 * _253), _243);
  __3__38__0__1__g_glareSourceUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float3((((_261 * (_241 - _265)) + _265) * _258), ((lerp(_266, _242, _261)) * _258), ((lerp(_267, _243, _261)) * _258));
  _282 = _whiteBalance.w;
  _283 = (_282 > 0.001f);
  _286 = or(((uint)((int)(_55) + (int)(-105)) < (uint)2), _124);
  _288 = (_41.x + _41.y) + _41.z;
  _289 = _288 * 0.33333334f;
  _293 = 1.5f - (saturate(_288 * 0.00033333333f) * 0.5f);
  _300 = (_293 * (_41.x - _289)) + _289;
  _301 = (_293 * (_41.y - _289)) + _289;
  _302 = (_293 * (_41.z - _289)) + _289;
  if (or(_286, _133)) {
    _311 = _exposure0.y;
    _314 = ((_289 / max((((_300 + _301) + _302) * 0.33333334f), 0.0001f)) * 0.002f) * min(_311, 20.0f);
    _315 = _314 * _300;
    _316 = _314 * _301;
    _317 = _314 * _302;
    _324 = log2(_315 + 1.0f) * 24.26015f;
    _325 = log2(_316 + 1.0f) * 24.26015f;
    _326 = log2(_317 + 1.0f) * 24.26015f;
    _328 = _isPhotosensitiveMode_isAllolwBlood;
    _334 = saturate(dot(float3(_315, _316, _317), float3(0.212671f, 0.71516f, 0.072169f)) * 50.0f);  // [sem: expr_sat]
    _335 = _324 * _324;
    _336 = _325 * _325;
    _337 = _326 * _326;
    _348 = _renderParam.z;
    _349 = _renderParam.w;
    _351 = select(_286, _348, _349) * select(((_328 & 2) != 0), 0.02f, 1.0f);
    _356 = (_351 * ((_334 * (_315 - _335)) + _335));
    _357 = (_351 * ((_334 * (_316 - _336)) + _336));
    _358 = (_351 * ((_334 * (_317 - _337)) + _337));
  } else {
    _356 = 0.0f;
    _357 = 0.0f;
    _358 = 0.0f;
  }
  __3__38__0__1__g_colorAdatationSourceUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float3(_356, _357, _358);
  _global_0[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
  _global_1[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
  if (_283) {
    _global_2[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
    _global_3[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
    _global_4[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
  }
  InterlockedMax(_global_5, (uint)((uint)((int)(uint)(_97))), _368);
  InterlockedMax(_global_6, (uint)((uint)((int)(uint)(_133))), _370);
  InterlockedMax(_global_7, (uint)((uint)((int)(uint)(_286))), _372);
  GroupMemoryBarrierWithGroupSync();
  _374 = _bufferSizeAndInvSize.y;
  _378 = _viewPos.w;
  _380 = max(0.0f, (_378 + -16.0f));
  _381 = (float)((int)((int)((uint)(_374 * _33))));
  _385 = and((!(_381 <= _380)), (!(_381 >= (_374 - _380))));
  _389 = dot(float3(select(_385, _41.x, 0.0f), select(_385, _41.y, 0.0f), select(_385, _41.z, 0.0f)), float3(0.212671f, 0.71516f, 0.072169f));
  // [sem: _3__36__0__0__g_sceneColorLightingOnlyForAwb_sampleLod]
  _392 = __3__36__0__0__g_sceneColorLightingOnlyForAwb.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_32, _33), 0.0f);
  _394 = (_392.w > 0.0f);  // [sem: _3__36__0__0__g_sceneColorLightingOnlyForAwb_sampleLod_derived]
  _398 = select(or((_137.x < 1e-07f), (_137.x == 1.0f)), 1, 4);
  _400 = _histogramParam.x;
  _401 = _histogramParam.y;
  InterlockedAdd(_global_1[min((uint)(((int)((uint)(saturate((log2(dot(float3(_207, _208, _209), float3(0.212671f, 0.71516f, 0.072169f))) * _400) + _401) * 255.0f)))), 255u)], (uint)((uint)(_398)), _416);
  InterlockedAdd(_global_0[min((uint)(((int)((uint)(saturate((log2(_389) * _400) + _401) * 255.0f)))), 255u)], (uint)((uint)(_398)), _418);
  if (and(((uint)((int)(_55) + (int)(-51)) > (uint)16), and((!(_137.x == 1.0f)), and((!(_137.x < 1e-07f)), _283)))) {
    _434 = _histogramParam.x;
    _435 = _histogramParam.y;
    InterlockedAdd(_global_2[min((uint)(((int)((uint)(saturate((log2(select(_394, _392.x, _389)) * _434) + _435) * 255.0f)))), 255u)], (uint)((uint)(_398)), _455);
    InterlockedAdd(_global_3[min((uint)(((int)((uint)(saturate((log2(select(_394, _392.y, _389)) * _434) + _435) * 255.0f)))), 255u)], (uint)((uint)(_398)), _457);
    InterlockedAdd(_global_4[min((uint)(((int)((uint)(saturate((log2(select(_394, _392.z, _389)) * _434) + _435) * 255.0f)))), 255u)], (uint)((uint)(_398)), _459);
  }
  GroupMemoryBarrierWithGroupSync();
  InterlockedAdd(__3__39__0__1__g_histogram2UAV[(int)(SV_GroupIndex)], (_global_1[min((uint)((int)(SV_GroupIndex)), 255u)]), _463);
  InterlockedAdd(__3__39__0__1__g_histogramUAV[(int)(SV_GroupIndex)], (_global_0[min((uint)((int)(SV_GroupIndex)), 255u)]), _466);
  if (_283) {
    InterlockedAdd(__3__39__0__1__g_histogramRUAV[(int)(SV_GroupIndex)], (_global_2[min((uint)((int)(SV_GroupIndex)), 255u)]), _471);
    InterlockedAdd(__3__39__0__1__g_histogramGUAV[(int)(SV_GroupIndex)], (_global_3[min((uint)((int)(SV_GroupIndex)), 255u)]), _475);
    InterlockedAdd(__3__39__0__1__g_histogramBUAV[(int)(SV_GroupIndex)], (_global_4[min((uint)((int)(SV_GroupIndex)), 255u)]), _479);
  }
}
