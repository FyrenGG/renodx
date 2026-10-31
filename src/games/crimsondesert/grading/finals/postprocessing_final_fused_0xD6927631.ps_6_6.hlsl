Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t79, space36);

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

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b47, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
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
  float _83;
  float _84;
  float _101;
  float _102;
  float _103;
  float _104;
  float _105;
  float _106;
  float _126;
  float _127;
  float _171;
  float _172;
  float _173;
  float _489;
  float _674;
  float _675;
  float _676;
  float _712;
  float _713;
  float _714;
  float _815;
  float _837;
  float _838;
  float _839;
  float _26;
  float _28;
  float _44;
  float _62;
  float _63;
  float4 _87;
  float4 _95;
  float _137;
  float _138;
  float _142;
  float _147;
  float _151;
  float _156;
  float _160;
  float _166;
  float _179;
  float _209;
  float _211;
  float _213;
  float _227;
  float _228;
  float _229;
  float _231;
  float _238;
  float _239;
  float _240;
  float _275;
  float _276;
  float _277;
  float _280;
  float _281;
  float _282;
  float _316;
  float _317;
  float _318;
  float _319;
  float _326;
  float _327;
  float _328;
  float _362;
  float _366;
  float _368;
  float _369;
  float _370;
  float _404;
  float _405;
  float _406;
  float _407;
  float _414;
  float _415;
  float _416;
  float _450;
  float _451;
  float _452;
  float _453;
  float _455;
  float _462;
  float _463;
  float _464;
  float _466;
  float _478;
  float _480;
  float _490;
  float _491;
  float _492;
  float _526;
  float _527;
  float _528;
  float _529;
  float _536;
  float _537;
  float _538;
  float _569;
  float _570;
  float _571;
  float _574;
  float _582;
  float _597;
  float _598;
  float _599;
  float _600;
  float _607;
  float _608;
  float _609;
  float _638;
  float _647;
  float _654;
  float _657;
  float _683;
  float _687;
  float _688;
  float _689;
  float _690;
  float _695;
  float _720;
  float _724;
  float _725;
  float _726;
  float _727;
  float _757;
  float _768;
  float _769;
  float _770;
  float _798;
  float _801;
  float _802;
  float _818;
  float _819;
  float _823;
  if (_postProcessParams1.z > 0.0f) {
    _26 = ((_postProcessParams1.x * 0.5f) * _screenSizeAndInvSize.y) * _screenSizeAndInvSize.z;
    _28 = _postProcessParams1.y * -0.5f;
    [branch]
    if (_postProcessParams1.w > 0.5f) {
      _44 = 1.0f - (max(max(max((abs(_26) - (_screenSizeAndInvSize.z * 4.0f)), 0.0f), max((abs(_28) - (_screenSizeAndInvSize.w * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _83 = min(max(((0.5f - _26) + (_44 * (TEXCOORD.x + -0.5f))), _screenSizeAndInvSize.z), (1.0f - _screenSizeAndInvSize.z));
      _84 = min(max(((0.5f - _28) + (_44 * (TEXCOORD.y + -0.5f))), _screenSizeAndInvSize.w), (1.0f - _screenSizeAndInvSize.w));
    } else {
      _62 = 1.0f - (_screenSizeAndInvSize.z * 2.0f);
      _63 = 1.0f - (_screenSizeAndInvSize.w * 2.0f);
      _83 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _screenSizeAndInvSize.z) - _26) / _62))) * _62) + _screenSizeAndInvSize.z);
      _84 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _28) - _screenSizeAndInvSize.w) / _63))) * _63) + _screenSizeAndInvSize.w);
    }
    _87 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_83, _84), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _101 = _83;
    _102 = _84;
    _103 = _87.x;
    _104 = _87.y;
    _105 = _87.z;
    _106 = _87.w;
  } else {
    _95 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _101 = TEXCOORD.x;
    _102 = TEXCOORD.y;
    _103 = _95.x;
    _104 = _95.y;
    _105 = _95.z;
    _106 = _95.w;
  }
  if (_postProcessParams.w > 0.0f) {
    _126 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_postProcessParams.w * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _101), _102), 0.0f))).x);
    _127 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, ((_postProcessParams.w * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _102)), 0.0f))).z);
  } else {
    _126 = _103;
    _127 = _105;
  }
  if (_slopeParams.w > 0.0f) {
    _137 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _time.x;
    _138 = _137 * 0.7692308f;
    _142 = frac(abs(_138));
    _147 = _137 * 0.08130081f;
    _151 = frac(abs(_147));
    _156 = ((select((_147 >= (-0.0f - _147)), _151, (-0.0f - _151)) * 1230.0f) + 10.0f) * ((select((_138 >= (-0.0f - _138)), _142, (-0.0f - _142)) * 13.0f) + 1.0f);
    _160 = frac(abs(_156));
    _166 = ((0.0075000525f - (select((_156 >= (-0.0f - _156)), _160, (-0.0f - _160)) * 0.15f)) * _slopeParams.w) + 1.0f;
    _171 = (_166 * _126);
    _172 = (_166 * _104);
    _173 = (_166 * _127);
  } else {
    _171 = _126;
    _172 = _104;
    _173 = _127;
  }
  _179 = (_exposure0.x * 0.65f) * _userImageAdjust.z;
  _209 = _179 * _slopeParams.x;
  _211 = _179 * _slopeParams.y;
  _213 = _179 * _slopeParams.z;
  _227 = exp2(log2(max(0.0f, (_offsetParams.x + (_209 * max(0.0f, (((_171 * 1.70505f) - (_172 * 0.62179f)) - (_173 * 0.08326f))))))) * _powerParams.x);
  _228 = exp2(log2(max(0.0f, (_offsetParams.y + (_211 * max(0.0f, (((_172 * 1.1408f) - (_171 * 0.13026f)) - (_173 * 0.01055f))))))) * _powerParams.y);
  _229 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_171 * -0.024f) - (_172 * 0.12897f)) + (_173 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _231 = dot(float3(_227, _228, _229), float3(0.212671f, 0.71516f, 0.072169f));
  _238 = ((_227 - _231) * _powerParams.w) + _231;
  _239 = ((_228 - _231) * _powerParams.w) + _231;
  _240 = ((_229 - _231) * _powerParams.w) + _231;
  // [sem: expr_sat]
  _275 = saturate(saturate((((_toneMapParams0.x * _238) + _toneMapParams0.y) * _238) / ((((_toneMapParams0.z * _238) + _toneMapParams0.w) * _238) + _toneMapParams1.x)));
  // [sem: expr_sat]
  _276 = saturate(saturate((((_toneMapParams0.x * _239) + _toneMapParams0.y) * _239) / ((((_toneMapParams0.z * _239) + _toneMapParams0.w) * _239) + _toneMapParams1.x)));
  // [sem: expr_sat]
  _277 = saturate(saturate((((_toneMapParams0.x * _240) + _toneMapParams0.y) * _240) / ((((_toneMapParams0.z * _240) + _toneMapParams0.w) * _240) + _toneMapParams1.x)));
  _280 = _localToneMappingParams.x * _171;
  _281 = _localToneMappingParams.x * _172;
  _282 = _localToneMappingParams.x * _173;
  _316 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_280 * 1.70505f) - (_281 * 0.62179f)) - (_282 * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
  _317 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_281 * 1.1408f) - (_280 * 0.13026f)) - (_282 * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
  _318 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_280 * -0.024f) - (_281 * 0.12897f)) + (_282 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _319 = dot(float3(_316, _317, _318), float3(0.212671f, 0.71516f, 0.072169f));
  _326 = ((_316 - _319) * _powerParams.w) + _319;
  _327 = ((_317 - _319) * _powerParams.w) + _319;
  _328 = ((_318 - _319) * _powerParams.w) + _319;
  _362 = dot(float3(saturate(saturate(saturate((((_326 * _toneMapParams0.x) + _toneMapParams0.y) * _326) / ((((_326 * _toneMapParams0.z) + _toneMapParams0.w) * _326) + _toneMapParams1.x)))), saturate(saturate(saturate((((_327 * _toneMapParams0.x) + _toneMapParams0.y) * _327) / ((((_327 * _toneMapParams0.z) + _toneMapParams0.w) * _327) + _toneMapParams1.x)))), saturate(saturate(saturate((((_328 * _toneMapParams0.x) + _toneMapParams0.y) * _328) / ((((_328 * _toneMapParams0.z) + _toneMapParams0.w) * _328) + _toneMapParams1.x))))), float3(0.1f, 0.7f, 0.2f));
  _366 = dot(float3(saturate(_275), saturate(_276), saturate(_277)), float3(0.1f, 0.7f, 0.2f));
  _368 = _localToneMappingParams.y * _171;
  _369 = _localToneMappingParams.y * _172;
  _370 = _localToneMappingParams.y * _173;
  _404 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_368 * 1.70505f) - (_369 * 0.62179f)) - (_370 * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
  _405 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_369 * 1.1408f) - (_368 * 0.13026f)) - (_370 * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
  _406 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_368 * -0.024f) - (_369 * 0.12897f)) + (_370 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _407 = dot(float3(_404, _405, _406), float3(0.212671f, 0.71516f, 0.072169f));
  _414 = ((_404 - _407) * _powerParams.w) + _407;
  _415 = ((_405 - _407) * _powerParams.w) + _407;
  _416 = ((_406 - _407) * _powerParams.w) + _407;
  _450 = dot(float3(saturate(saturate(saturate((((_414 * _toneMapParams0.x) + _toneMapParams0.y) * _414) / ((((_414 * _toneMapParams0.z) + _toneMapParams0.w) * _414) + _toneMapParams1.x)))), saturate(saturate(saturate((((_415 * _toneMapParams0.x) + _toneMapParams0.y) * _415) / ((((_415 * _toneMapParams0.z) + _toneMapParams0.w) * _415) + _toneMapParams1.x)))), saturate(saturate(saturate((((_416 * _toneMapParams0.x) + _toneMapParams0.y) * _416) / ((((_416 * _toneMapParams0.z) + _toneMapParams0.w) * _416) + _toneMapParams1.x))))), float3(0.1f, 0.7f, 0.2f));
  _451 = _362 + -0.5f;
  _452 = _366 + -0.5f;
  _453 = _450 + -0.5f;
  _455 = _localToneMappingParams.z * -0.7213475f;
  _462 = exp2((_451 * _451) * _455);
  _463 = exp2((_452 * _452) * _455);
  _464 = exp2((_453 * _453) * _455);
  _466 = dot(float3(_462, _463, _464), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _478 = dot(float3(max(_275, 0.0f), max(_276, 0.0f), max(_277, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _480 = max(dot(float3(((_462 / _466) * _362), ((_463 / _466) * _366), ((_464 / _466) * _450)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _478;
  if (!(_478 > 0.007f)) {
    _489 = ((((_478 * _478) * 20408.16f) * (_480 + -1.0f)) + 1.0f);
  } else {
    _489 = _480;
  }
  _490 = _489 * _171;
  _491 = _489 * _172;
  _492 = _489 * _173;
  _526 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_490 * 1.70505f) - (_491 * 0.62179f)) - (_492 * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
  _527 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_491 * 1.1408f) - (_490 * 0.13026f)) - (_492 * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
  _528 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_490 * -0.024f) - (_491 * 0.12897f)) + (_492 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _529 = dot(float3(_526, _527, _528), float3(0.212671f, 0.71516f, 0.072169f));
  _536 = ((_526 - _529) * _powerParams.w) + _529;
  _537 = ((_527 - _529) * _powerParams.w) + _529;
  _538 = ((_528 - _529) * _powerParams.w) + _529;
  _569 = max(saturate(saturate((((_536 * _toneMapParams0.x) + _toneMapParams0.y) * _536) / ((((_536 * _toneMapParams0.z) + _toneMapParams0.w) * _536) + _toneMapParams1.x))), 0.0f);
  _570 = max(saturate(saturate((((_537 * _toneMapParams0.x) + _toneMapParams0.y) * _537) / ((((_537 * _toneMapParams0.z) + _toneMapParams0.w) * _537) + _toneMapParams1.x))), 0.0f);
  _571 = max(saturate(saturate((((_538 * _toneMapParams0.x) + _toneMapParams0.y) * _538) / ((((_538 * _toneMapParams0.z) + _toneMapParams0.w) * _538) + _toneMapParams1.x))), 0.0f);
  _574 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_101, _102));  // [sem: _3__36__0__0__g_depth_sample]
  if (!((_574.x < 1e-07f) || (_574.x == 1.0f))) {
    _582 = select((_postProcessParams.z >= 1.0f), 1.0f, 0.25f);
    _597 = exp2(log2(max(0.0f, _offsetParams.x)) * _powerParams.x);
    _598 = exp2(log2(max(0.0f, _offsetParams.y)) * _powerParams.y);
    _599 = exp2(log2(max(0.0f, _offsetParams.z)) * _powerParams.z);
    _600 = dot(float3(_597, _598, _599), float3(0.212671f, 0.71516f, 0.072169f));
    _607 = ((_597 - _600) * _powerParams.w) + _600;
    _608 = ((_598 - _600) * _powerParams.w) + _600;
    _609 = ((_599 - _600) * _powerParams.w) + _600;
    // [sem: expr_sat]
    _638 = saturate(saturate((((_608 * _toneMapParams0.x) + _toneMapParams0.y) * _608) / ((((_608 * _toneMapParams0.z) + _toneMapParams0.w) * _608) + _toneMapParams1.x)));
    _647 = max(max(_570, _638), max(max(_638, _638), _638));
    _654 = sqrt(saturate(min(min(min(_570, _638), min(min(_638, _638), _638)), (1.0f - _647)) * (1.0f / _647))) * (-1.0f / (((1.0f - _582) * 8.0f) + (_582 * 5.0f)));
    _657 = 1.0f / ((_654 * 4.0f) + 1.0f);
    // [sem: expr_sat]
    _674 = saturate((((saturate(saturate((((_607 * _toneMapParams0.x) + _toneMapParams0.y) * _607) / ((((_607 * _toneMapParams0.z) + _toneMapParams0.w) * _607) + _toneMapParams1.x))) * 4.0f) * _654) + _569) * _657);
    _675 = saturate((((_638 * 4.0f) * _654) + _570) * _657);  // [sem: expr_sat]
    // [sem: expr_sat]
    _676 = saturate((((saturate(saturate((((_609 * _toneMapParams0.x) + _toneMapParams0.y) * _609) / ((((_609 * _toneMapParams0.z) + _toneMapParams0.w) * _609) + _toneMapParams1.x))) * 4.0f) * _654) + _571) * _657);
  } else {
    _674 = _569;  // [sem: expr_sat]
    _675 = _570;  // [sem: expr_sat]
    _676 = _571;  // [sem: expr_sat]
  }
  _683 = 1.0f - abs(_etcParams.w);
  _687 = saturate(_etcParams.w);  // [sem: expr_sat]
  _688 = (_683 * saturate(_674)) + _687;
  _689 = (_683 * saturate(_675)) + _687;
  _690 = (_683 * saturate(_676)) + _687;
  if (_colorGradingParams.w > 0.0f) {
    _695 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
    _712 = (((max(0.0f, (1.0f - _688)) - _688) * _695) + _688);
    _713 = (((max(0.0f, (1.0f - _689)) - _689) * _695) + _689);
    _714 = (((max(0.0f, (1.0f - _690)) - _690) * _695) + _690);
  } else {
    _712 = _688;
    _713 = _689;
    _714 = _690;
  }
  _720 = _userImageAdjust.y + 1.0f;
  _724 = _userImageAdjust.x + 0.5f;
  _725 = ((_712 + -0.5f) * _720) + _724;
  _726 = ((_713 + -0.5f) * _720) + _724;
  _727 = ((_714 + -0.5f) * _720) + _724;
  _757 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _768 = (TEXCOORD.x * 2.0f) + -1.0f;
  _769 = TEXCOORD.y * 2.0f;
  _770 = 1.0f - _769;
  _798 = mad((_projToPrevProj[3].z), 1e-07f, mad((_projToPrevProj[3].y), _770, ((_projToPrevProj[3].x) * _768))) + (_projToPrevProj[3].w);
  _801 = ((mad((_projToPrevProj[0].z), 1e-07f, mad((_projToPrevProj[0].y), _770, ((_projToPrevProj[0].x) * _768))) + (_projToPrevProj[0].w)) / _798) - _768;
  _802 = ((mad((_projToPrevProj[1].z), 1e-07f, mad((_projToPrevProj[1].y), _770, ((_projToPrevProj[1].x) * _768))) + (_projToPrevProj[1].w)) / _798) - _770;
  if (_localToneMappingParams.w > 0.0f) {
    _815 = saturate(1.0f - (sqrt((_802 * _802) + (_801 * _801)) * 2.0f));  // [sem: expr_sat]
  } else {
    _815 = 1.0f;  // [sem: expr_sat]
  }
  _818 = abs(_768);
  _819 = abs(_769 + -1.0f);
  _823 = saturate(1.0f - ((_815 * _postProcessParams.x) * dot(float2(_818, _819), float2(_818, _819))));  // [sem: expr_sat]
  if (!(SV_Position.y < _viewDir.w)) {
    if (!(SV_Position.y >= (_screenSizeAndInvSize.y - _viewDir.w))) {
      _837 = (_823 * exp2(log2(saturate(mad(_colorBlind0.z, _727, mad(_colorBlind0.y, _726, (_colorBlind0.x * _725))))) * _757));
      _838 = (_823 * exp2(log2(saturate(mad(_colorBlind1.z, _727, mad(_colorBlind1.y, _726, (_colorBlind1.x * _725))))) * _757));
      _839 = (_823 * exp2(log2(saturate(mad(_colorBlind2.z, _727, mad(_colorBlind2.y, _726, (_colorBlind2.x * _725))))) * _757));
    } else {
      _837 = 0.0f;
      _838 = 0.0f;
      _839 = 0.0f;
    }
  } else {
    _837 = 0.0f;
    _838 = 0.0f;
    _839 = 0.0f;
  }
  SV_Target.x = _837;
  SV_Target.y = _838;
  SV_Target.z = _839;
  SV_Target.w = _106;
  return SV_Target;
}
