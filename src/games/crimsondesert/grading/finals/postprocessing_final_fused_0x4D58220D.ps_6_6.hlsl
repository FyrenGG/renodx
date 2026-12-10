Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b15, space35) {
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

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b45, space35) {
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
  float _16;
  float _82;
  float _83;
  float _100;
  float _101;
  float _102;
  float _103;
  float _104;
  float _105;
  float _125;
  float _126;
  float _170;
  float _171;
  float _172;
  float _400;
  float _491;
  float _492;
  float _493;
  float _594;
  float _616;
  float _617;
  float _618;
  float _20;
  float _21;
  float _22;
  float _25;
  float _26;
  float _27;
  float _28;
  float _29;
  float _43;
  float _61;
  float _62;
  float4 _86;
  float4 _94;
  float _107;
  float _128;
  float _135;
  float _136;
  float _137;
  float _141;
  float _146;
  float _150;
  float _155;
  float _159;
  float _165;
  float _174;
  float _177;
  float _178;
  float _197;
  float _198;
  float _199;
  float _201;
  float _202;
  float _203;
  float _205;
  float _206;
  float _207;
  float _208;
  float _210;
  float _212;
  float _226;
  float _227;
  float _228;
  float _229;
  float _230;
  float _240;
  float _241;
  float _242;
  float _244;
  float _245;
  float _246;
  float _247;
  float _281;
  float _282;
  float _283;
  float _284;
  float _300;
  float _304;
  float _305;
  float _306;
  float _307;
  float _308;
  float _342;
  float _343;
  float _344;
  float _345;
  float _361;
  float _362;
  float _363;
  float _364;
  float _365;
  float _366;
  float _373;
  float _374;
  float _375;
  float _377;
  float _389;
  float _391;
  float _401;
  float _402;
  float _403;
  float _437;
  float _438;
  float _439;
  float _440;
  float _460;
  float _462;
  float _466;
  float _467;
  float _468;
  float _469;
  float _471;
  float _474;
  float _494;
  float _495;
  float _499;
  float _503;
  float _504;
  float _505;
  float _506;
  float _508;
  float _509;
  float _510;
  float _512;
  float _513;
  float _514;
  float _516;
  float _517;
  float _518;
  float _531;
  float _536;
  float _547;
  float _548;
  float _549;
  float _551;
  float _552;
  float _553;
  float _555;
  float _556;
  float _557;
  float _559;
  float _560;
  float _561;
  float _563;
  float _564;
  float _565;
  float _577;
  float _580;
  float _581;
  float _582;
  float _583;
  float _597;
  float _598;
  float _602;
  float _607;
  float _611;
  _16 = _postProcessParams1.z;
  if (_16 > 0.0f) {
    _20 = _screenSizeAndInvSize.y;
    _21 = _screenSizeAndInvSize.z;
    _22 = _postProcessParams1.x;
    _25 = ((_22 * 0.5f) * _20) * _21;
    _26 = _postProcessParams1.y;
    _27 = _26 * -0.5f;
    _28 = _screenSizeAndInvSize.w;
    _29 = _postProcessParams1.w;
    [branch]
    if (_29 > 0.5f) {
      _43 = 1.0f - (max(max(max((abs(_25) - (_21 * 4.0f)), 0.0f), max((abs(_27) - (_28 * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _82 = min(max(((0.5f - _25) + (_43 * (TEXCOORD.x + -0.5f))), _21), (1.0f - _21));
      _83 = min(max(((0.5f - _27) + (_43 * (TEXCOORD.y + -0.5f))), _28), (1.0f - _28));
    } else {
      _61 = 1.0f - (_21 * 2.0f);
      _62 = 1.0f - (_28 * 2.0f);
      _82 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _21) - _25) / _61))) * _61) + _21);
      _83 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _27) - _28) / _62))) * _62) + _28);
    }
    _86 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_82, _83), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _100 = _82;
    _101 = _83;
    _102 = _86.x;
    _103 = _86.y;
    _104 = _86.z;
    _105 = _86.w;
  } else {
    _94 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _100 = TEXCOORD.x;
    _101 = TEXCOORD.y;
    _102 = _94.x;
    _103 = _94.y;
    _104 = _94.z;
    _105 = _94.w;
  }
  _107 = _postProcessParams.w;
  if (_107 > 0.0f) {
    _125 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_107 * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _100), _101), 0.0f))).x);
    _126 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_100, ((_107 * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _101)), 0.0f))).z);
  } else {
    _125 = _102;
    _126 = _104;
  }
  _128 = _slopeParams.w;
  if (_128 > 0.0f) {
    _135 = _time.x;
    _136 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _135;
    _137 = _136 * 0.7692308f;
    _141 = frac(abs(_137));
    _146 = _136 * 0.08130081f;
    _150 = frac(abs(_146));
    _155 = ((select((_146 >= (-0.0f - _146)), _150, (-0.0f - _150)) * 1230.0f) + 10.0f) * ((select((_137 >= (-0.0f - _137)), _141, (-0.0f - _141)) * 13.0f) + 1.0f);
    _159 = frac(abs(_155));
    _165 = ((0.0075000525f - (select((_155 >= (-0.0f - _155)), _159, (-0.0f - _159)) * 0.15f)) * _128) + 1.0f;
    _170 = (_165 * _125);
    _171 = (_165 * _103);
    _172 = (_165 * _126);
  } else {
    _170 = _125;
    _171 = _103;
    _172 = _126;
  }
  _174 = _exposure0.x;
  _177 = _userImageAdjust.z;
  _178 = (_174 * 0.65f) * _177;
  _197 = _slopeParams.x;
  _198 = _slopeParams.y;
  _199 = _slopeParams.z;
  _201 = _offsetParams.x;
  _202 = _offsetParams.y;
  _203 = _offsetParams.z;
  _205 = _powerParams.x;
  _206 = _powerParams.y;
  _207 = _powerParams.z;
  _208 = _178 * _197;
  _210 = _178 * _198;
  _212 = _178 * _199;
  _226 = exp2(log2(max(0.0f, (_201 + (_208 * max(0.0f, (((_170 * 1.70505f) - (_171 * 0.62179f)) - (_172 * 0.08326f))))))) * _205);
  _227 = exp2(log2(max(0.0f, (_202 + (_210 * max(0.0f, (((_171 * 1.1408f) - (_170 * 0.13026f)) - (_172 * 0.01055f))))))) * _206);
  _228 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_170 * -0.024f) - (_171 * 0.12897f)) + (_172 * 1.15297f)))) + _203))) * _207);
  _229 = _powerParams.w;
  _230 = dot(float3(_226, _227, _228), float3(0.212671f, 0.71516f, 0.072169f));
  _240 = saturate(lerp(_230, _226, _229));  // [sem: expr_sat]
  _241 = saturate(lerp(_230, _227, _229));  // [sem: expr_sat]
  _242 = saturate(lerp(_230, _228, _229));  // [sem: expr_sat]
  _244 = _localToneMappingParams.x;
  _245 = _244 * _170;
  _246 = _244 * _171;
  _247 = _244 * _172;
  _281 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_245 * 1.70505f) - (_246 * 0.62179f)) - (_247 * 0.08326f)))) + _201))) * _205);
  _282 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_246 * 1.1408f) - (_245 * 0.13026f)) - (_247 * 0.01055f)))) + _202))) * _206);
  _283 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_245 * -0.024f) - (_246 * 0.12897f)) + (_247 * 1.15297f)))) + _203))) * _207);
  _284 = dot(float3(_281, _282, _283), float3(0.212671f, 0.71516f, 0.072169f));
  _300 = dot(float3(saturate(saturate(lerp(_284, _281, _229))), saturate(saturate(lerp(_284, _282, _229))), saturate(saturate(lerp(_284, _283, _229)))), float3(0.1f, 0.7f, 0.2f));
  _304 = dot(float3(saturate(_240), saturate(_241), saturate(_242)), float3(0.1f, 0.7f, 0.2f));
  _305 = _localToneMappingParams.y;
  _306 = _305 * _170;
  _307 = _305 * _171;
  _308 = _305 * _172;
  _342 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_306 * 1.70505f) - (_307 * 0.62179f)) - (_308 * 0.08326f)))) + _201))) * _205);
  _343 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_307 * 1.1408f) - (_306 * 0.13026f)) - (_308 * 0.01055f)))) + _202))) * _206);
  _344 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_306 * -0.024f) - (_307 * 0.12897f)) + (_308 * 1.15297f)))) + _203))) * _207);
  _345 = dot(float3(_342, _343, _344), float3(0.212671f, 0.71516f, 0.072169f));
  _361 = dot(float3(saturate(saturate(lerp(_345, _342, _229))), saturate(saturate(lerp(_345, _343, _229))), saturate(saturate(lerp(_345, _344, _229)))), float3(0.1f, 0.7f, 0.2f));
  _362 = _300 + -0.5f;
  _363 = _304 + -0.5f;
  _364 = _361 + -0.5f;
  _365 = _localToneMappingParams.z;
  _366 = _365 * -0.7213475f;
  _373 = exp2((_362 * _362) * _366);
  _374 = exp2((_363 * _363) * _366);
  _375 = exp2((_364 * _364) * _366);
  _377 = dot(float3(_373, _374, _375), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _389 = dot(float3(max(_240, 0.0f), max(_241, 0.0f), max(_242, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _391 = max(dot(float3(((_373 / _377) * _300), ((_374 / _377) * _304), ((_375 / _377) * _361)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _389;
  if (!(_389 > 0.007f)) {
    _400 = ((((_389 * _389) * 20408.16f) * (_391 + -1.0f)) + 1.0f);
  } else {
    _400 = _391;
  }
  _401 = _400 * _170;
  _402 = _400 * _171;
  _403 = _400 * _172;
  _437 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_401 * 1.70505f) - (_402 * 0.62179f)) - (_403 * 0.08326f)))) + _201))) * _205);
  _438 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_402 * 1.1408f) - (_401 * 0.13026f)) - (_403 * 0.01055f)))) + _202))) * _206);
  _439 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_401 * -0.024f) - (_402 * 0.12897f)) + (_403 * 1.15297f)))) + _203))) * _207);
  _440 = dot(float3(_437, _438, _439), float3(0.212671f, 0.71516f, 0.072169f));
  _460 = _etcParams.w;
  _462 = 1.0f - abs(_460);
  _466 = saturate(_460);  // [sem: _460_sat]
  _467 = (_462 * saturate(max(saturate(lerp(_440, _437, _229)), 0.0f))) + _466;
  _468 = (_462 * saturate(max(saturate(lerp(_440, _438, _229)), 0.0f))) + _466;
  _469 = (_462 * saturate(max(saturate(lerp(_440, _439, _229)), 0.0f))) + _466;
  _471 = _colorGradingParams.w;
  if (_471 > 0.0f) {
    _474 = saturate(_471);  // [sem: _471_sat]
    _491 = (((max(0.0f, (1.0f - _467)) - _467) * _474) + _467);
    _492 = (((max(0.0f, (1.0f - _468)) - _468) * _474) + _468);
    _493 = (((max(0.0f, (1.0f - _469)) - _469) * _474) + _469);
  } else {
    _491 = _467;
    _492 = _468;
    _493 = _469;
  }
  _494 = _userImageAdjust.x;
  _495 = _userImageAdjust.y;
  _499 = _495 + 1.0f;
  _503 = _494 + 0.5f;
  _504 = ((_491 + -0.5f) * _499) + _503;
  _505 = ((_492 + -0.5f) * _499) + _503;
  _506 = ((_493 + -0.5f) * _499) + _503;
  _508 = _colorBlind0.x;
  _509 = _colorBlind0.y;
  _510 = _colorBlind0.z;
  _512 = _colorBlind1.x;
  _513 = _colorBlind1.y;
  _514 = _colorBlind1.z;
  _516 = _colorBlind2.x;
  _517 = _colorBlind2.y;
  _518 = _colorBlind2.z;
  _531 = _userImageAdjust.w;
  _536 = 2.2f / ((min(max(_531, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _547 = (TEXCOORD.x * 2.0f) + -1.0f;
  _548 = TEXCOORD.y * 2.0f;
  _549 = 1.0f - _548;
  _551 = _projToPrevProj[0].x;
  _552 = _projToPrevProj[1].x;
  _553 = _projToPrevProj[3].x;
  _555 = _projToPrevProj[0].y;
  _556 = _projToPrevProj[1].y;
  _557 = _projToPrevProj[3].y;
  _559 = _projToPrevProj[0].z;
  _560 = _projToPrevProj[1].z;
  _561 = _projToPrevProj[3].z;
  _563 = _projToPrevProj[0].w;
  _564 = _projToPrevProj[1].w;
  _565 = _projToPrevProj[3].w;
  _577 = mad(_561, 1e-07f, mad(_557, _549, (_553 * _547))) + _565;
  _580 = ((mad(_559, 1e-07f, mad(_555, _549, (_551 * _547))) + _563) / _577) - _547;
  _581 = ((mad(_560, 1e-07f, mad(_556, _549, (_552 * _547))) + _564) / _577) - _549;
  _582 = _postProcessParams.x;
  _583 = _localToneMappingParams.w;
  if (_583 > 0.0f) {
    _594 = saturate(1.0f - (sqrt((_581 * _581) + (_580 * _580)) * 2.0f));  // [sem: expr_sat]
  } else {
    _594 = 1.0f;  // [sem: expr_sat]
  }
  _597 = abs(_547);
  _598 = abs(_548 + -1.0f);
  _602 = saturate(1.0f - ((_594 * _582) * dot(float2(_597, _598), float2(_597, _598))));  // [sem: expr_sat]
  _607 = _viewDir.w;
  if (!(SV_Position.y < _607)) {
    _611 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_611 - _607))) {
      _616 = (_602 * exp2(log2(saturate(mad(_510, _506, mad(_509, _505, (_508 * _504))))) * _536));
      _617 = (_602 * exp2(log2(saturate(mad(_514, _506, mad(_513, _505, (_512 * _504))))) * _536));
      _618 = (_602 * exp2(log2(saturate(mad(_518, _506, mad(_517, _505, (_516 * _504))))) * _536));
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
  SV_Target.w = _105;
  return SV_Target;
}
