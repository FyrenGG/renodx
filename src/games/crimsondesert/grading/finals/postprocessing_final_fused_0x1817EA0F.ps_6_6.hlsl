Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b16, space35) {
  float4 _time : packoffset(c000.x);
  float4 _timeNoScale : packoffset(c001.x);
  uint4 _frameNumber : packoffset(c002.x);
  float4 _screenSizeAndInvSize : packoffset(c003.x);
  float4 _bufferSizeAndInvSize : packoffset(c004.x);
  float4 _hiZUVScaleAndInvScale : packoffset(c005.x);
  float4 _resolutionScale : packoffset(c006.x);
  float4 _temporalReprojectionParams : packoffset(c007.x);
  float4 _viewPos : packoffset(c008.x);
  float4 _viewDir : packoffset(c009.x);
  column_major float4x4 _viewProj : packoffset(c010.x);
  column_major float4x4 _viewProjNoJitter : packoffset(c014.x);
  column_major float4x4 _viewProjRelative : packoffset(c018.x);
  column_major float4x4 _viewProjRelativeNoJitter : packoffset(c022.x);
  column_major float4x4 _invViewProj : packoffset(c026.x);
  column_major float4x4 _invViewProjRelative : packoffset(c030.x);
  column_major float4x4 _invViewProjRelativeNoJitter : packoffset(c034.x);
  column_major float4x4 _viewProjRelativeOrtho : packoffset(c038.x);
  float4 _sunDirection : packoffset(c042.x);
  float4 _moonDirection : packoffset(c043.x);
  float4 _moonRight : packoffset(c044.x);
  float4 _moonUp : packoffset(c045.x);
  float4 _ssaoRandomDirection[16] : packoffset(c046.x);
  column_major float4x4 _view : packoffset(c062.x);
  column_major float4x4 _viewRelative : packoffset(c066.x);
  column_major float4x4 _viewRelativePrev : packoffset(c070.x);
  column_major float4x4 _proj : packoffset(c074.x);
  column_major float4x4 _projNoJitter : packoffset(c078.x);
  float4 _viewPosPrev : packoffset(c082.x);
  column_major float4x4 _viewProjNoJitterPrev : packoffset(c083.x);
  column_major float4x4 _viewProjRelativePrev : packoffset(c087.x);
  column_major float4x4 _viewProjRelativeNoJitterPrev : packoffset(c091.x);
  column_major float4x4 _invViewProjPrev : packoffset(c095.x);
  column_major float4x4 _invViewProjRelativePrev : packoffset(c099.x);
  column_major float4x4 _projToPrevProj : packoffset(c103.x);
  column_major float4x4 _projToPrevProjNoTranslation : packoffset(c107.x);
  column_major float4x4 _viewProjectionTexScale : packoffset(c111.x);
  float4 _temporalAAJitter : packoffset(c115.x);
  float4 _temporalAAJitterParams : packoffset(c116.x);
  float4 _frustumPlanes[6] : packoffset(c117.x);
  float4 _frustumPlanesPrev[6] : packoffset(c123.x);
  float4 _frustumCornerDirs[4] : packoffset(c129.x);
  float4 _screenPercentage : packoffset(c133.x);
  float4 _nearFarProj : packoffset(c134.x);
  float4 _renderingOriginPos : packoffset(c135.x);
  float4 _renderingOriginPosPrev : packoffset(c136.x);
  float4 _lodMaskRenderRate : packoffset(c137.x);
  float4 _terrainNormalParams : packoffset(c138.x);
  int4 _hiZMapInfo : packoffset(c139.x);
  int4 _hiZMapInfoCurrent : packoffset(c140.x);
  float4 _treeParams : packoffset(c141.x);
  uint4 _clusterSize : packoffset(c142.x);
  uint4 _globalLightParams : packoffset(c143.x);
  float4 _bevelParams : packoffset(c144.x);
  float4 _variableRateShadingParams : packoffset(c145.x);
  float4 _cavityParams : packoffset(c146.x);
  float4 _customRenderPassSizeInvSize : packoffset(c147.x);
  uint4 _impostorParams : packoffset(c148.x);
  float4 _clusterDecalSizeAndInvSize : packoffset(c149.x);
  uint4 _globalWindParams : packoffset(c150.x);
  float4 _windFluidVolumeParams : packoffset(c151.x);
  float4 _windFluidTextureParams : packoffset(c152.x);
  float4 _raytracingAccelerationStructureOrigin : packoffset(c153.x);
  float4 _debugBaseColor : packoffset(c154.x);
  float4 _debugNormal : packoffset(c155.x);
  float4 _debugMaterial : packoffset(c156.x);
  float4 _debugMultiplier : packoffset(c157.x);
  uint2 _debugBaseColor16 : packoffset(c158.x);
  uint2 _debugNormal16 : packoffset(c158.z);
  uint2 _debugMaterial16 : packoffset(c159.x);
  uint2 _debugMultiplier16 : packoffset(c159.z);
  float4 _debugCursorWorldPos : packoffset(c160.x);
  uint4 _debugRenderToggle01 : packoffset(c161.x);
  uint4 _debugTreeShapeVariation : packoffset(c162.x);
  float4 _positionBasedDynamicsParameter : packoffset(c163.x);
  float _effectiveMetallicForVelvet : packoffset(c164.x);
  float _debugCharacterSnowRate : packoffset(c164.y);
  uint _systemRandomSeed : packoffset(c164.z);
  uint _skinnedMeshDebugFlag : packoffset(c164.w);
  float4 _viewPosShifted : packoffset(c165.x);
  float4 _viewPosShiftedPrev : packoffset(c166.x);
  float4 _viewTileRelativePos : packoffset(c167.x);
  float4 _viewTileRelativePosPrev : packoffset(c168.x);
  int2 _viewTileIndex : packoffset(c169.x);
  int2 _viewTileIndexPrev : packoffset(c169.z);
  float4 _worldVolume : packoffset(c170.x);
  float3 _diffViewPosAccurate : packoffset(c171.x);
  uint _isPhotosensitiveMode_isAllolwBlood : packoffset(c171.w);
  float _earthRadius : packoffset(c172.x);
  float _scaleInTransition : packoffset(c172.y);
  uint _sceneVisibilityLayerMask : packoffset(c172.z);
  float _sceneConstantDummy : packoffset(c172.w);
};

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b30, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__1__0__0__GlobalPushConstants : register(b0, space1) {
  float4 _postProcessParams : packoffset(c000.x);
  float4 _postProcessParams1 : packoffset(c001.x);
  float4 _toneMapParams0 : packoffset(c002.x);
  float4 _toneMapParams1 : packoffset(c003.x);
  float4 _colorGradingParams : packoffset(c004.x);
  float4 _colorCorrectionParams : packoffset(c005.x);
  float4 _localToneMappingParams : packoffset(c006.x);
  float4 _etcParams : packoffset(c007.x);
  float4 _userImageAdjust : packoffset(c008.x);
  float4 _slopeParams : packoffset(c009.x);
  float4 _offsetParams : packoffset(c010.x);
  float4 _powerParams : packoffset(c011.x);
  int _nightToneParm : packoffset(c012.x);
  int3 _padding : packoffset(c012.y);
};

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointBlackBorder : register(s11, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  float _80;
  float _81;
  float _98;
  float _99;
  float _100;
  float _101;
  float _102;
  float _103;
  float _123;
  float _124;
  float _168;
  float _169;
  float _170;
  float _389;
  float _474;
  float _475;
  float _476;
  float _558;
  float _616;
  float _617;
  float _618;
  float _23;
  float _25;
  float _41;
  float _59;
  float _60;
  float4 _84;
  float4 _92;
  float _134;
  float _135;
  float _139;
  float _144;
  float _148;
  float _153;
  float _157;
  float _163;
  float _176;
  float _206;
  float _208;
  float _210;
  float _224;
  float _225;
  float _226;
  float _228;
  float _235;
  float _236;
  float _237;
  float _240;
  float _241;
  float _242;
  float _276;
  float _277;
  float _278;
  float _279;
  float _292;
  float _296;
  float _298;
  float _299;
  float _300;
  float _334;
  float _335;
  float _336;
  float _337;
  float _350;
  float _351;
  float _352;
  float _353;
  float _355;
  float _362;
  float _363;
  float _364;
  float _366;
  float _378;
  float _380;
  float _390;
  float _391;
  float _392;
  float _426;
  float _427;
  float _428;
  float _429;
  float _445;
  float _449;
  float _450;
  float _451;
  float _452;
  float _457;
  float _483;
  float _484;
  float _485;
  float _511;
  float _512;
  float _513;
  float _541;
  float _544;
  float _545;
  float _561;
  float _562;
  float _566;
  float _576;
  float _577;
  float _578;
  if (_postProcessParams1.z > 0.0f) {
    _23 = ((_postProcessParams1.x * 0.5f) * _screenSizeAndInvSize.y) * _screenSizeAndInvSize.z;
    _25 = _postProcessParams1.y * -0.5f;
    [branch]
    if (_postProcessParams1.w > 0.5f) {
      _41 = 1.0f - (max(max(max((abs(_23) - (_screenSizeAndInvSize.z * 4.0f)), 0.0f), max((abs(_25) - (_screenSizeAndInvSize.w * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _80 = min(max(((0.5f - _23) + (_41 * (TEXCOORD.x + -0.5f))), _screenSizeAndInvSize.z), (1.0f - _screenSizeAndInvSize.z));
      _81 = min(max(((0.5f - _25) + (_41 * (TEXCOORD.y + -0.5f))), _screenSizeAndInvSize.w), (1.0f - _screenSizeAndInvSize.w));
    } else {
      _59 = 1.0f - (_screenSizeAndInvSize.z * 2.0f);
      _60 = 1.0f - (_screenSizeAndInvSize.w * 2.0f);
      _80 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _screenSizeAndInvSize.z) - _23) / _59))) * _59) + _screenSizeAndInvSize.z);
      _81 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _25) - _screenSizeAndInvSize.w) / _60))) * _60) + _screenSizeAndInvSize.w);
    }
    _84 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_80, _81), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _98 = _80;
    _99 = _81;
    _100 = _84.x;
    _101 = _84.y;
    _102 = _84.z;
    _103 = _84.w;
  } else {
    _92 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _98 = TEXCOORD.x;
    _99 = TEXCOORD.y;
    _100 = _92.x;
    _101 = _92.y;
    _102 = _92.z;
    _103 = _92.w;
  }
  if (_postProcessParams.w > 0.0f) {
    _123 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_postProcessParams.w * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _98), _99), 0.0f))).x);
    _124 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_98, ((_postProcessParams.w * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _99)), 0.0f))).z);
  } else {
    _123 = _100;
    _124 = _102;
  }
  if (_slopeParams.w > 0.0f) {
    _134 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _time.x;
    _135 = _134 * 0.7692308f;
    _139 = frac(abs(_135));
    _144 = _134 * 0.08130081f;
    _148 = frac(abs(_144));
    _153 = ((select((_144 >= (-0.0f - _144)), _148, (-0.0f - _148)) * 1230.0f) + 10.0f) * ((select((_135 >= (-0.0f - _135)), _139, (-0.0f - _139)) * 13.0f) + 1.0f);
    _157 = frac(abs(_153));
    _163 = ((0.0075000525f - (select((_153 >= (-0.0f - _153)), _157, (-0.0f - _157)) * 0.15f)) * _slopeParams.w) + 1.0f;
    _168 = (_163 * _123);
    _169 = (_163 * _101);
    _170 = (_163 * _124);
  } else {
    _168 = _123;
    _169 = _101;
    _170 = _124;
  }
  _176 = (_exposure0.x * 0.65f) * _userImageAdjust.z;
  _206 = _176 * _slopeParams.x;
  _208 = _176 * _slopeParams.y;
  _210 = _176 * _slopeParams.z;
  _224 = exp2(log2(max(0.0f, (_offsetParams.x + (_206 * max(0.0f, (((_168 * 1.70505f) - (_169 * 0.62179f)) - (_170 * 0.08326f))))))) * _powerParams.x);
  _225 = exp2(log2(max(0.0f, (_offsetParams.y + (_208 * max(0.0f, (((_169 * 1.1408f) - (_168 * 0.13026f)) - (_170 * 0.01055f))))))) * _powerParams.y);
  _226 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_168 * -0.024f) - (_169 * 0.12897f)) + (_170 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _228 = dot(float3(_224, _225, _226), float3(0.212671f, 0.71516f, 0.072169f));
  _235 = ((_224 - _228) * _powerParams.w) + _228;
  _236 = ((_225 - _228) * _powerParams.w) + _228;
  _237 = ((_226 - _228) * _powerParams.w) + _228;
  _240 = _localToneMappingParams.x * _168;
  _241 = _localToneMappingParams.x * _169;
  _242 = _localToneMappingParams.x * _170;
  _276 = exp2(log2(max(0.0f, ((_206 * max(0.0f, (((_240 * 1.70505f) - (_241 * 0.62179f)) - (_242 * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
  _277 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_241 * 1.1408f) - (_240 * 0.13026f)) - (_242 * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
  _278 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_240 * -0.024f) - (_241 * 0.12897f)) + (_242 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _279 = dot(float3(_276, _277, _278), float3(0.212671f, 0.71516f, 0.072169f));
  _292 = dot(float3(saturate(lerp(_279, _276, _powerParams.w)), saturate(lerp(_279, _277, _powerParams.w)), saturate(lerp(_279, _278, _powerParams.w))), float3(0.1f, 0.7f, 0.2f));
  _296 = dot(float3(saturate(_235), saturate(_236), saturate(_237)), float3(0.1f, 0.7f, 0.2f));
  _298 = _localToneMappingParams.y * _168;
  _299 = _localToneMappingParams.y * _169;
  _300 = _localToneMappingParams.y * _170;
  _334 = exp2(log2(max(0.0f, ((_206 * max(0.0f, (((_298 * 1.70505f) - (_299 * 0.62179f)) - (_300 * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
  _335 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_299 * 1.1408f) - (_298 * 0.13026f)) - (_300 * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
  _336 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_298 * -0.024f) - (_299 * 0.12897f)) + (_300 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _337 = dot(float3(_334, _335, _336), float3(0.212671f, 0.71516f, 0.072169f));
  _350 = dot(float3(saturate(lerp(_337, _334, _powerParams.w)), saturate(lerp(_337, _335, _powerParams.w)), saturate(lerp(_337, _336, _powerParams.w))), float3(0.1f, 0.7f, 0.2f));
  _351 = _292 + -0.5f;
  _352 = _296 + -0.5f;
  _353 = _350 + -0.5f;
  _355 = _localToneMappingParams.z * -0.7213475f;
  _362 = exp2((_351 * _351) * _355);
  _363 = exp2((_352 * _352) * _355);
  _364 = exp2((_353 * _353) * _355);
  _366 = dot(float3(_362, _363, _364), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _378 = dot(float3(max(_235, 0.0f), max(_236, 0.0f), max(_237, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _380 = max(dot(float3(((_362 / _366) * _292), ((_363 / _366) * _296), ((_364 / _366) * _350)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _378;
  if (!(_378 > 0.007f)) {
    _389 = ((((_378 * _378) * 20408.16f) * (_380 + -1.0f)) + 1.0f);
  } else {
    _389 = _380;
  }
  _390 = _389 * _168;
  _391 = _389 * _169;
  _392 = _389 * _170;
  _426 = exp2(log2(max(0.0f, ((_206 * max(0.0f, (((_390 * 1.70505f) - (_391 * 0.62179f)) - (_392 * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
  _427 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_391 * 1.1408f) - (_390 * 0.13026f)) - (_392 * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
  _428 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_390 * -0.024f) - (_391 * 0.12897f)) + (_392 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _429 = dot(float3(_426, _427, _428), float3(0.212671f, 0.71516f, 0.072169f));
  _445 = 1.0f - abs(_etcParams.w);
  _449 = saturate(_etcParams.w);  // [sem: expr_sat]
  _450 = (_445 * max((lerp(_429, _426, _powerParams.w)), 0.0f)) + _449;
  _451 = (_445 * max((lerp(_429, _427, _powerParams.w)), 0.0f)) + _449;
  _452 = (_445 * max((lerp(_429, _428, _powerParams.w)), 0.0f)) + _449;
  if (_colorGradingParams.w > 0.0f) {
    _457 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
    _474 = (((max(0.0f, (1.0f - _450)) - _450) * _457) + _450);
    _475 = (((max(0.0f, (1.0f - _451)) - _451) * _457) + _451);
    _476 = (((max(0.0f, (1.0f - _452)) - _452) * _457) + _452);
  } else {
    _474 = _450;
    _475 = _451;
    _476 = _452;
  }
  _483 = (pow(_474, 0.012683313f));
  _484 = (pow(_475, 0.012683313f));
  _485 = (pow(_476, 0.012683313f));
  _511 = (TEXCOORD.x * 2.0f) + -1.0f;
  _512 = TEXCOORD.y * 2.0f;
  _513 = 1.0f - _512;
  _541 = mad((_projToPrevProj[3].z), 1e-07f, mad((_projToPrevProj[3].y), _513, ((_projToPrevProj[3].x) * _511))) + (_projToPrevProj[3].w);
  _544 = ((mad((_projToPrevProj[0].z), 1e-07f, mad((_projToPrevProj[0].y), _513, ((_projToPrevProj[0].x) * _511))) + (_projToPrevProj[0].w)) / _541) - _511;
  _545 = ((mad((_projToPrevProj[1].z), 1e-07f, mad((_projToPrevProj[1].y), _513, ((_projToPrevProj[1].x) * _511))) + (_projToPrevProj[1].w)) / _541) - _513;
  if (_localToneMappingParams.w > 0.0f) {
    _558 = saturate(1.0f - (sqrt((_545 * _545) + (_544 * _544)) * 2.0f));  // [sem: expr_sat]
  } else {
    _558 = 1.0f;  // [sem: expr_sat]
  }
  _561 = abs(_511);
  _562 = abs(_512 + -1.0f);
  _566 = saturate(1.0f - ((_558 * _postProcessParams.x) * dot(float2(_561, _562), float2(_561, _562))));  // [sem: expr_sat]
  _576 = exp2(log2(_566 * exp2(log2(max(0.0f, (_483 + -0.8359375f)) / (18.851562f - (_483 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _577 = exp2(log2(_566 * exp2(log2(max(0.0f, (_484 + -0.8359375f)) / (18.851562f - (_484 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _578 = exp2(log2(_566 * exp2(log2(max(0.0f, (_485 + -0.8359375f)) / (18.851562f - (_485 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  if (!(SV_Position.y < _viewDir.w)) {
    if (!(SV_Position.y >= (_screenSizeAndInvSize.y - _viewDir.w))) {
      _616 = exp2(log2((1.0f / ((_576 * 18.6875f) + 1.0f)) * ((_576 * 18.851562f) + 0.8359375f)) * 78.84375f);
      _617 = exp2(log2((1.0f / ((_577 * 18.6875f) + 1.0f)) * ((_577 * 18.851562f) + 0.8359375f)) * 78.84375f);
      _618 = exp2(log2((1.0f / ((_578 * 18.6875f) + 1.0f)) * ((_578 * 18.851562f) + 0.8359375f)) * 78.84375f);
    } else {
      _616 = 0.0f;
      _617 = 0.0f;
      _618 = 0.0f;
    }
  } else {
    _616 = 0.0f;
    _617 = 0.0f;
    _618 = 0.0f;
  }
  SV_Target.x = _616;
  SV_Target.y = _617;
  SV_Target.z = _618;
  SV_Target.w = _103;
  return SV_Target;
}
