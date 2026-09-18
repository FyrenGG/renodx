struct GlareInstanceData {
  float4 _data0;
  float4 _data1;
  float4 _luminance;
  float4 _vertexNormal;
};


Texture2D<float4> __3__36__0__0__g_sceneColor : register(t12, space36);

Texture2D<float4> __3__36__0__0__g_sceneColorLightingOnlyForAwb : register(t41, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t22, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t18, space36);

Texture2D<float4> __3__36__0__0__g_vertexNormal : register(t87, space36);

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
  float2 _sceneConstantDummy;
};

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b31, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b26, space35) {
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
  float _27;
  float _28;
  float _34;
  float _35;
  float _38;
  float _40;
  float4 _43;
  float _50;
  float _51;
  uint2 _55;
  int _57;
  float _93;
  float _94;
  float _95;
  float _96;
  float _98;
  bool _99;
  bool _119;
  bool _120;
  bool _123;
  bool _124;
  bool _125;
  bool _126;
  float _215;
  float _228;
  float _345;
  float _346;
  float _347;
  bool _114;
  bool _115;
  float4 _130;
  bool _138;
  float _140;
  float _150;
  float _151;
  float _152;
  float _154;
  float _158;
  float _159;
  float4 _161;
  float _166;
  float4 _167;
  float _172;
  float4 _173;
  float4 _177;
  float _196;
  float _197;
  float _198;
  bool _217;
  float _229;
  float _230;
  float _231;
  float _232;
  float _239;
  float _240;
  float _241;
  float _242;
  float _247;
  float _250;
  float _254;
  float _255;
  float _256;
  bool _272;
  bool _275;
  float _277;
  float _278;
  float _282;
  float _289;
  float _290;
  float _291;
  float _303;
  float _304;
  float _305;
  float _306;
  float _313;
  float _314;
  float _315;
  float _323;
  float _324;
  float _325;
  float _326;
  float _340;
  uint _357;
  uint _359;
  uint _361;
  float _372;
  float _373;
  bool _377;
  float _378;
  float _379;
  float _380;
  float _381;
  float4 _384;
  bool _386;
  float _388;
  bool _390;
  int _393;
  uint _411;
  uint _413;
  bool _416;
  int _418;
  uint _450;
  uint _452;
  uint _454;
  int _458;
  int _461;
  int _466;
  int _470;
  int _474;
  float _478;
  float _479;
  float _481;
  float _487;
  bool _501;
  float _504;
  int _518;
  float _560;
  _global_5 = 0;
  _global_6 = 0;
  _global_7 = 0;
  GroupMemoryBarrierWithGroupSync();
  _27 = (float)((uint)(SV_DispatchThreadID.x));
  _28 = (float)((uint)(SV_DispatchThreadID.y));
  _34 = _textureSizeAndInvSize.z * (_27 + 0.5f);
  _35 = _textureSizeAndInvSize.w * (_28 + 0.5f);
  _38 = (_34 * 2.0f) + -1.0f;
  _40 = -0.0f - ((_35 * 2.0f) + -1.0f);
  _43 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_34, _35), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _50 = _bufferSizeAndInvSize.x * _34;
  _51 = _bufferSizeAndInvSize.y * _35;
  _55 = __3__36__0__0__g_stencil.Load(int3(((int)(_50)), ((int)(_51)), 0));  // [sem: _3__36__0__0__g_stencil_load]
  _57 = _55.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _93 = mad((_invViewProjRelative[3].z), 1e-07f, mad((_invViewProjRelative[3].y), _40, ((_invViewProjRelative[3].x) * _38))) + (_invViewProjRelative[3].w);
  _94 = (mad((_invViewProjRelative[0].z), 1e-07f, mad((_invViewProjRelative[0].y), _40, ((_invViewProjRelative[0].x) * _38))) + (_invViewProjRelative[0].w)) / _93;
  _95 = (mad((_invViewProjRelative[1].z), 1e-07f, mad((_invViewProjRelative[1].y), _40, ((_invViewProjRelative[1].x) * _38))) + (_invViewProjRelative[1].w)) / _93;
  _96 = (mad((_invViewProjRelative[2].z), 1e-07f, mad((_invViewProjRelative[2].y), _40, ((_invViewProjRelative[2].x) * _38))) + (_invViewProjRelative[2].w)) / _93;
  _98 = rsqrt(dot(float3(_94, _95, _96), float3(_94, _95, _96)));  // [sem: invLength]
  _99 = (_57 == 0);
  if (_99) {
    _119 = (dot(float3((_98 * _94), (_98 * _95), (_98 * _96)), float3(_sunDirection.x, _sunDirection.y, _sunDirection.z)) > _sunSizeAngleCosine);
    _120 = false;
    _123 = _120;
    _124 = false;
    _125 = _119;
    _126 = (_57 == 27);
  } else {
    _114 = (_57 == 28);
    _115 = (_57 == 56);
    if (!((_57 == 26) || _114)) {
      _119 = false;
      _120 = _115;
      _123 = _120;
      _124 = false;
      _125 = _119;
      _126 = (_57 == 27);
    } else {
      _123 = _115;
      _124 = _114;
      _125 = false;
      _126 = true;
    }
  }
  _130 = __3__36__0__0__g_vertexNormal.Load(int3(((int)((uint)(_50))), ((int)((uint)(_51))), 0));  // [sem: _3__36__0__0__g_vertexNormal_load]
  _138 = (((int)((uint)((_130.w * 3.0f) + 0.5f))) == 3);  // [sem: _3__36__0__0__g_vertexNormal_load_derived]
  _140 = select(_126, 0.5f, select(_138, 1.0f, 0.0f));
  _150 = (saturate(_130.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_vertexNormal_load_derived]
  _151 = (saturate(_130.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_vertexNormal_load_derived]
  _152 = (saturate(_130.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_vertexNormal_load_derived]
  _154 = rsqrt(dot(float3(_150, _151, _152), float3(_150, _151, _152)));  // [sem: invLength]
  _158 = _textureSizeAndInvSize.z * _27;
  _159 = _textureSizeAndInvSize.w * _28;
  _161 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_158, _159), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _166 = _textureSizeAndInvSize.z * (_27 + 1.0f);
  _167 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_166, _159), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _172 = _textureSizeAndInvSize.w * (_28 + 1.0f);
  _173 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_158, _172), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _177 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_166, _172), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _196 = -0.0f - min(0.0f, ((((_167.x + _161.x) + _173.x) + _177.x) * -0.25f));
  _197 = -0.0f - min(0.0f, ((((_167.y + _161.y) + _173.y) + _177.y) * -0.25f));
  _198 = -0.0f - min(0.0f, ((((_167.z + _161.z) + _173.z) + _177.z) * -0.25f));
  if (_125) {
    _215 = (max(min(_exposure2.x, 2.0f), 0.5f) * _glareParam.w);
  } else {
    if (_124) {
      _215 = (120.0f / max(0.2f, min(_exposure0.y, 0.4f)));
    } else {
      _215 = 1.0f;
    }
  }
  _217 = (_140 > 0.0f);
  if (_217) {
    _228 = ((_140 * 0.004f) * min(_exposure0.y, 20.0f));
  } else {
    _228 = (min(_exposure0.y, 25.0f) * 0.001f);
  }
  _229 = _228 * select(_123, 300.0f, _215);
  _230 = _229 * _196;
  _231 = _229 * _197;
  _232 = _229 * _198;
  _239 = _140 * 48.5203f;
  _240 = log2(_230 + 1.0f) * _239;
  _241 = log2(_231 + 1.0f) * _239;
  _242 = log2(_232 + 1.0f) * _239;
  _247 = select(((_isPhotosensitiveMode_isAllolwBlood & 2) != 0), 0.02f, 1.0f);
  _250 = saturate(dot(float3(_230, _231, _232), float3(0.212671f, 0.71516f, 0.072169f)) * 50.0f);  // [sem: expr_sat]
  _254 = select(_217, (_240 * _240), _230);
  _255 = select(_217, (_241 * _241), _231);
  _256 = select(_217, (_242 * _242), _232);
  __3__38__0__1__g_glareSourceUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float3((((_250 * (_230 - _254)) + _254) * _247), ((lerp(_255, _231, _250)) * _247), ((lerp(_256, _232, _250)) * _247));
  _272 = (_whiteBalance.w > 0.001f);
  _275 = ((uint)((int)(_57) + (int)(-105)) < (uint)2) || _126;
  _277 = (_43.x + _43.y) + _43.z;
  _278 = _277 * 0.33333334f;
  _282 = 1.5f - (saturate(_277 * 0.00033333333f) * 0.5f);
  _289 = (_282 * (_43.x - _278)) + _278;
  _290 = (_282 * (_43.y - _278)) + _278;
  _291 = (_282 * (_43.z - _278)) + _278;
  if (_275 || _138) {
    _303 = ((_278 / max((((_289 + _290) + _291) * 0.33333334f), 0.0001f)) * 0.002f) * min(_exposure0.y, 20.0f);
    _304 = _303 * _289;
    _305 = _303 * _290;
    _306 = _303 * _291;
    _313 = log2(_304 + 1.0f) * 24.26015f;
    _314 = log2(_305 + 1.0f) * 24.26015f;
    _315 = log2(_306 + 1.0f) * 24.26015f;
    _323 = saturate(dot(float3(_304, _305, _306), float3(0.212671f, 0.71516f, 0.072169f)) * 50.0f);  // [sem: expr_sat]
    _324 = _313 * _313;
    _325 = _314 * _314;
    _326 = _315 * _315;
    _340 = select(_275, _renderParam.z, _renderParam.w) * select(((_isPhotosensitiveMode_isAllolwBlood & 2) != 0), 0.02f, 1.0f);
    _345 = (_340 * ((_323 * (_304 - _324)) + _324));
    _346 = (_340 * ((_323 * (_305 - _325)) + _325));
    _347 = (_340 * ((_323 * (_306 - _326)) + _326));
  } else {
    _345 = 0.0f;
    _346 = 0.0f;
    _347 = 0.0f;
  }
  __3__38__0__1__g_colorAdatationSourceUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float3(_345, _346, _347);
  _global_0[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
  _global_1[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
  if (_272) {
    _global_2[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
    _global_3[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
    _global_4[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
  }
  InterlockedMax(_global_5, (uint)((uint)((int)(uint)(_99))), _357);
  InterlockedMax(_global_6, (uint)((uint)((int)(uint)(_138))), _359);
  InterlockedMax(_global_7, (uint)((uint)((int)(uint)(_275))), _361);
  GroupMemoryBarrierWithGroupSync();
  _372 = max(0.0f, (_viewPos.w + -16.0f));
  _373 = (float)((int)((int)((uint)(_bufferSizeAndInvSize.y * _35))));
  _377 = (!(_373 <= _372)) && (!(_373 >= (_bufferSizeAndInvSize.y - _372)));
  _378 = select(_377, _43.x, 0.0f);
  _379 = select(_377, _43.y, 0.0f);
  _380 = select(_377, _43.z, 0.0f);
  _381 = dot(float3(_378, _379, _380), float3(0.212671f, 0.71516f, 0.072169f));
  // [sem: _3__36__0__0__g_sceneColorLightingOnlyForAwb_sampleLod]
  _384 = __3__36__0__0__g_sceneColorLightingOnlyForAwb.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_34, _35), 0.0f);
  _386 = (_384.w > 0.0f);  // [sem: _3__36__0__0__g_sceneColorLightingOnlyForAwb_sampleLod_derived]
  _388 = __3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_34, _35), 0.0f);  // [sem: _3__36__0__0__g_depth_sampleLod]
  _390 = (_388.x < 1e-07f);  // [sem: _3__36__0__0__g_depth_sampleLod_derived]
  _393 = select((_390 || (_388.x == 1.0f)), 1, 4);
  InterlockedAdd(_global_1[min((uint)(((int)((uint)(saturate((log2(dot(float3(_196, _197, _198), float3(0.212671f, 0.71516f, 0.072169f))) * _histogramParam.x) + _histogramParam.y) * 255.0f)))), 255u)], (uint)((uint)(_393)), _411);
  InterlockedAdd(_global_0[min((uint)(((int)((uint)(saturate((log2(_381) * _histogramParam.x) + _histogramParam.y) * 255.0f)))), 255u)], (uint)((uint)(_393)), _413);
  _416 = !(_388.x == 1.0f);  // [sem: _3__36__0__0__g_depth_sampleLod_derived]
  _418 = (int)(_57) + (int)(-52);
  if (((uint)_418 > (uint)15) && (_416 && (_272 && (!(_388.x < 1e-07f))))) {
    InterlockedAdd(_global_2[min((uint)(((int)((uint)(saturate((log2(select(_386, _384.x, _381)) * _histogramParam.x) + _histogramParam.y) * 255.0f)))), 255u)], (uint)((uint)(_393)), _450);
    InterlockedAdd(_global_3[min((uint)(((int)((uint)(saturate((log2(select(_386, _384.y, _381)) * _histogramParam.x) + _histogramParam.y) * 255.0f)))), 255u)], (uint)((uint)(_393)), _452);
    InterlockedAdd(_global_4[min((uint)(((int)((uint)(saturate((log2(select(_386, _384.z, _381)) * _histogramParam.x) + _histogramParam.y) * 255.0f)))), 255u)], (uint)((uint)(_393)), _454);
  }
  GroupMemoryBarrierWithGroupSync();
  InterlockedAdd(__3__39__0__1__g_histogram2UAV[(int)(SV_GroupIndex)], (_global_1[min((uint)((int)(SV_GroupIndex)), 255u)]), _458);
  InterlockedAdd(__3__39__0__1__g_histogramUAV[(int)(SV_GroupIndex)], (_global_0[min((uint)((int)(SV_GroupIndex)), 255u)]), _461);
  if (_272) {
    InterlockedAdd(__3__39__0__1__g_histogramRUAV[(int)(SV_GroupIndex)], (_global_2[min((uint)((int)(SV_GroupIndex)), 255u)]), _466);
    InterlockedAdd(__3__39__0__1__g_histogramGUAV[(int)(SV_GroupIndex)], (_global_3[min((uint)((int)(SV_GroupIndex)), 255u)]), _470);
    InterlockedAdd(__3__39__0__1__g_histogramBUAV[(int)(SV_GroupIndex)], (_global_4[min((uint)((int)(SV_GroupIndex)), 255u)]), _474);
  }
  _478 = max(1e-07f, _388.x);  // [sem: _3__36__0__0__g_depth_sampleLod_derived]
  _479 = _nearFarProj.x / _478;
  _481 = (_379 + _378) + _380;
  _487 = ((saturate(_exposure2.x) * 900.0f) + 100.0f) * _exposure2.x;
  _501 = (_57 == 11) || (((_55.x & 126) == 12) || (((_55.x & 125) == 17) || (_57 == 18)));
  _504 = (((saturate(_479 * 0.005f) * 4.0f) * _487) + _487) * select(_501, 0.1f, 1.0f);
  if (_416 && (!(_390 || ((((int)((int)(_global_6) | (int)(_global_5)) | (int)(_global_7)) != 0) || (!(_481 > _504)))))) {
    __3__39__0__1__g_glareInstanceCounterUAV.InterlockedAdd(0, 1, _518);
    if ((uint)_518 < (uint)999) {
      _560 = mad((_invViewProj[3].z), _478, mad((_invViewProj[3].y), _40, ((_invViewProj[3].x) * _38))) + (_invViewProj[3].w);
      GlareInstanceData __struct_store_0;
      __struct_store_0._data0 = float4(_34, _35, 0.0f, _479);
      __struct_store_0._data1 = float4(((mad((_invViewProj[0].z), _478, mad((_invViewProj[0].y), _40, ((_invViewProj[0].x) * _38))) + (_invViewProj[0].w)) / _560), ((mad((_invViewProj[1].z), _478, mad((_invViewProj[1].y), _40, ((_invViewProj[1].x) * _38))) + (_invViewProj[1].w)) / _560), ((mad((_invViewProj[2].z), _478, mad((_invViewProj[2].y), _40, ((_invViewProj[2].x) * _38))) + (_invViewProj[2].w)) / _560), select(((uint)_418 < (uint)16), 1.0f, 0.0f));
      __struct_store_0._luminance = float4((_378 / _504), (_379 / _504), (_380 / _504), ((_481 - _504) / _504));
      __struct_store_0._vertexNormal = float4((_154 * _150), (_154 * _151), (_152 * _154), select(_501, 1.0f, 0.0f));
      __3__39__0__1__g_glareInstanceUAV[_518] = __struct_store_0;
    }
  }
}
