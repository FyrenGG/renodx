Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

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
  float _15;
  float _81;
  float _82;
  float _99;
  float _100;
  float _101;
  float _102;
  float _103;
  float _104;
  float _124;
  float _125;
  float _169;
  float _170;
  float _171;
  float _516;
  float _517;
  float _518;
  float _551;
  float _552;
  float _553;
  float _636;
  float _19;
  float _20;
  float _21;
  float _24;
  float _25;
  float _26;
  float _27;
  float _28;
  float _42;
  float _60;
  float _61;
  float4 _85;
  float4 _93;
  float _106;
  float _127;
  float _134;
  float _135;
  float _136;
  float _140;
  float _145;
  float _149;
  float _154;
  float _158;
  float _164;
  float _175;
  float _176;
  uint _179;
  uint _180;
  float _182;
  float _184;
  float _185;
  float _204;
  float _205;
  float _206;
  float _208;
  float _209;
  float _210;
  float _212;
  float _213;
  float _214;
  float _215;
  float _217;
  float _219;
  float _233;
  float _234;
  float _235;
  float _236;
  float _237;
  float _244;
  float _245;
  float _246;
  float _249;
  float _255;
  float _257;
  float4 _265;
  float4 _270;
  float4 _275;
  float4 _280;
  float _317;
  float _318;
  float _319;
  float _320;
  float _325;
  float _359;
  float _360;
  float _361;
  float _362;
  float _367;
  float _401;
  float _402;
  float _403;
  float _404;
  float _409;
  float _443;
  float _444;
  float _445;
  float _446;
  float _451;
  float _459;
  float _466;
  float _469;
  float _478;
  float _498;
  float _499;
  float _500;
  float _505;
  float _506;
  float _507;
  float _508;
  float _520;
  float _522;
  float _526;
  float _527;
  float _528;
  float _529;
  float _531;
  float _534;
  float _560;
  float _561;
  float _562;
  float _588;
  float _589;
  float _590;
  float _592;
  float _593;
  float _594;
  float _596;
  float _597;
  float _598;
  float _600;
  float _601;
  float _602;
  float _604;
  float _605;
  float _606;
  float _618;
  float _621;
  float _622;
  float _623;
  float _625;
  float _639;
  float _640;
  float _644;
  float _654;
  float _655;
  float _656;
  float _685;
  bool _689;
  _15 = _postProcessParams1.z;
  if (_15 > 0.0f) {
    _19 = _screenSizeAndInvSize.y;
    _20 = _screenSizeAndInvSize.z;
    _21 = _postProcessParams1.x;
    _24 = ((_21 * 0.5f) * _19) * _20;
    _25 = _postProcessParams1.y;
    _26 = _25 * -0.5f;
    _27 = _screenSizeAndInvSize.w;
    _28 = _postProcessParams1.w;
    [branch]
    if (_28 > 0.5f) {
      _42 = 1.0f - (max(max(max((abs(_24) - (_20 * 4.0f)), 0.0f), max((abs(_26) - (_27 * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _81 = min(max(((0.5f - _24) + (_42 * (TEXCOORD.x + -0.5f))), _20), (1.0f - _20));
      _82 = min(max(((0.5f - _26) + (_42 * (TEXCOORD.y + -0.5f))), _27), (1.0f - _27));
    } else {
      _60 = 1.0f - (_20 * 2.0f);
      _61 = 1.0f - (_27 * 2.0f);
      _81 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _20) - _24) / _60))) * _60) + _20);
      _82 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _26) - _27) / _61))) * _61) + _27);
    }
    _85 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_81, _82), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _99 = _81;
    _100 = _82;
    _101 = _85.x;
    _102 = _85.y;
    _103 = _85.z;
    _104 = _85.w;
  } else {
    _93 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _99 = TEXCOORD.x;
    _100 = TEXCOORD.y;
    _101 = _93.x;
    _102 = _93.y;
    _103 = _93.z;
    _104 = _93.w;
  }
  _106 = _postProcessParams.w;
  if (_106 > 0.0f) {
    _124 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_106 * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _99), _100), 0.0f))).x);
    _125 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_99, ((_106 * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _100)), 0.0f))).z);
  } else {
    _124 = _101;
    _125 = _103;
  }
  _127 = _slopeParams.w;
  if (_127 > 0.0f) {
    _134 = _time.x;
    _135 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _134;
    _136 = _135 * 0.7692308f;
    _140 = frac(abs(_136));
    _145 = _135 * 0.08130081f;
    _149 = frac(abs(_145));
    _154 = ((select((_145 >= (-0.0f - _145)), _149, (-0.0f - _149)) * 1230.0f) + 10.0f) * ((select((_136 >= (-0.0f - _136)), _140, (-0.0f - _140)) * 13.0f) + 1.0f);
    _158 = frac(abs(_154));
    _164 = ((0.0075000525f - (select((_154 >= (-0.0f - _154)), _158, (-0.0f - _158)) * 0.15f)) * _127) + 1.0f;
    _169 = (_164 * _124);
    _170 = (_164 * _102);
    _171 = (_164 * _125);
  } else {
    _169 = _124;
    _170 = _102;
    _171 = _125;
  }
  _175 = _screenSizeAndInvSize.x;
  _176 = _screenSizeAndInvSize.y;
  _179 = (uint)(_175 * saturate(_99));
  _180 = (uint)(_176 * saturate(_100));
  _182 = _exposure0.x;
  _184 = _userImageAdjust.z;
  _185 = _184 * _182;
  _204 = _slopeParams.x;
  _205 = _slopeParams.y;
  _206 = _slopeParams.z;
  _208 = _offsetParams.x;
  _209 = _offsetParams.y;
  _210 = _offsetParams.z;
  _212 = _powerParams.x;
  _213 = _powerParams.y;
  _214 = _powerParams.z;
  _215 = _185 * _204;
  _217 = _185 * _205;
  _219 = _185 * _206;
  _233 = exp2(log2(max(0.0f, (_208 + (_215 * max(0.0f, (((_169 * 1.70505f) - (_170 * 0.62179f)) - (_171 * 0.08326f))))))) * _212);
  _234 = exp2(log2(max(0.0f, (_209 + (_217 * max(0.0f, (((_170 * 1.1408f) - (_169 * 0.13026f)) - (_171 * 0.01055f))))))) * _213);
  _235 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_169 * -0.024f) - (_170 * 0.12897f)) + (_171 * 1.15297f)))) + _210))) * _214);
  _236 = _powerParams.w;
  _237 = dot(float3(_233, _234, _235), float3(0.212671f, 0.71516f, 0.072169f));
  _244 = ((_233 - _237) * _236) + _237;
  _245 = ((_234 - _237) * _236) + _237;
  _246 = ((_235 - _237) * _236) + _237;
  _249 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_99, _100));  // [sem: _3__36__0__0__g_depth_sample]
  if (!or((_249.x < 1e-07f), (_249.x == 1.0f))) {
    _255 = _postProcessParams.z;
    _257 = select((_255 >= 1.0f), 1.0f, 0.25f);
    _265 = __3__36__0__0__g_sceneColor.Load(int3(_179, ((int)((uint)((uint)(_180)) + (uint)(-1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _270 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_179)) + (uint)(-1))), _180, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _275 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_179)) + (uint)(1))), _180, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _280 = __3__36__0__0__g_sceneColor.Load(int3(_179, ((int)((uint)((uint)(_180)) + (uint)(1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _317 = exp2(log2(max(0.0f, ((_215 * max(0.0f, (((_265.x * 1.70505f) - (_265.y * 0.62179f)) - (_265.z * 0.08326f)))) + _208))) * _212);
    _318 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_265.y * 1.1408f) - (_265.x * 0.13026f)) - (_265.z * 0.01055f)))) + _209))) * _213);
    _319 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_265.x * -0.024f) - (_265.y * 0.12897f)) + (_265.z * 1.15297f)))) + _210))) * _214);
    _320 = dot(float3(_317, _318, _319), float3(0.212671f, 0.71516f, 0.072169f));
    _325 = ((_318 - _320) * _236) + _320;
    _359 = exp2(log2(max(0.0f, ((_215 * max(0.0f, (((_270.x * 1.70505f) - (_270.y * 0.62179f)) - (_270.z * 0.08326f)))) + _208))) * _212);
    _360 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_270.y * 1.1408f) - (_270.x * 0.13026f)) - (_270.z * 0.01055f)))) + _209))) * _213);
    _361 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_270.x * -0.024f) - (_270.y * 0.12897f)) + (_270.z * 1.15297f)))) + _210))) * _214);
    _362 = dot(float3(_359, _360, _361), float3(0.212671f, 0.71516f, 0.072169f));
    _367 = ((_360 - _362) * _236) + _362;
    _401 = exp2(log2(max(0.0f, ((_215 * max(0.0f, (((_275.x * 1.70505f) - (_275.y * 0.62179f)) - (_275.z * 0.08326f)))) + _208))) * _212);
    _402 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_275.y * 1.1408f) - (_275.x * 0.13026f)) - (_275.z * 0.01055f)))) + _209))) * _213);
    _403 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_275.x * -0.024f) - (_275.y * 0.12897f)) + (_275.z * 1.15297f)))) + _210))) * _214);
    _404 = dot(float3(_401, _402, _403), float3(0.212671f, 0.71516f, 0.072169f));
    _409 = ((_402 - _404) * _236) + _404;
    _443 = exp2(log2(max(0.0f, ((_215 * max(0.0f, (((_280.x * 1.70505f) - (_280.y * 0.62179f)) - (_280.z * 0.08326f)))) + _208))) * _212);
    _444 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_280.y * 1.1408f) - (_280.x * 0.13026f)) - (_280.z * 0.01055f)))) + _209))) * _213);
    _445 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_280.x * -0.024f) - (_280.y * 0.12897f)) + (_280.z * 1.15297f)))) + _210))) * _214);
    _446 = dot(float3(_443, _444, _445), float3(0.212671f, 0.71516f, 0.072169f));
    _451 = ((_444 - _446) * _236) + _446;
    _459 = max(max(_245, _325), max(max(_367, _409), _451));
    _466 = sqrt(saturate(min(min(min(_245, _325), min(min(_367, _409), _451)), (1.0f - _459)) * (1.0f / _459))) * (-1.0f / (((1.0f - _257) * 8.0f) + (_257 * 5.0f)));
    _469 = 1.0f / ((_466 * 4.0f) + 1.0f);
    _478 = (_404 + (_362 + _320)) + _446;
    _498 = saturate(((_466 * (_478 + (((((_359 - _362) + (_317 - _320)) + (_401 - _404)) + (_443 - _446)) * _236))) + _244) * _469) - _244;
    _499 = saturate(((_466 * (((_367 + _325) + _409) + _451)) + _245) * _469) - _245;
    _500 = saturate(((_466 * (_478 + (((((_361 - _362) + (_319 - _320)) + (_403 - _404)) + (_445 - _446)) * _236))) + _246) * _469) - _246;
    _505 = 1.0f - dot(float3(abs(_498), abs(_499), abs(_500)), float3(0.212671f, 0.71516f, 0.072169f));
    _506 = _505 * _505;
    _507 = _506 * _506;
    _508 = _507 * _507;
    _516 = ((_508 * _498) + _244);
    _517 = ((_508 * _499) + _245);
    _518 = ((_508 * _500) + _246);
  } else {
    _516 = _244;
    _517 = _245;
    _518 = _246;
  }
  _520 = _etcParams.w;
  _522 = 1.0f - abs(_520);
  _526 = saturate(_520);  // [sem: _520_sat]
  _527 = (_522 * _516) + _526;
  _528 = (_522 * _517) + _526;
  _529 = (_522 * _518) + _526;
  _531 = _colorGradingParams.w;
  if (_531 > 0.0f) {
    _534 = saturate(_531);  // [sem: _531_sat]
    _551 = (((max(0.0f, (1.0f - _527)) - _527) * _534) + _527);
    _552 = (((max(0.0f, (1.0f - _528)) - _528) * _534) + _528);
    _553 = (((max(0.0f, (1.0f - _529)) - _529) * _534) + _529);
  } else {
    _551 = _527;
    _552 = _528;
    _553 = _529;
  }
  _560 = (pow(_551, 0.012683313f));
  _561 = (pow(_552, 0.012683313f));
  _562 = (pow(_553, 0.012683313f));
  _588 = (TEXCOORD.x * 2.0f) + -1.0f;
  _589 = TEXCOORD.y * 2.0f;
  _590 = 1.0f - _589;
  _592 = _projToPrevProj[0].x;
  _593 = _projToPrevProj[1].x;
  _594 = _projToPrevProj[3].x;
  _596 = _projToPrevProj[0].y;
  _597 = _projToPrevProj[1].y;
  _598 = _projToPrevProj[3].y;
  _600 = _projToPrevProj[0].z;
  _601 = _projToPrevProj[1].z;
  _602 = _projToPrevProj[3].z;
  _604 = _projToPrevProj[0].w;
  _605 = _projToPrevProj[1].w;
  _606 = _projToPrevProj[3].w;
  _618 = mad(_602, 1e-07f, mad(_598, _590, (_594 * _588))) + _606;
  _621 = ((mad(_600, 1e-07f, mad(_596, _590, (_592 * _588))) + _604) / _618) - _588;
  _622 = ((mad(_601, 1e-07f, mad(_597, _590, (_593 * _588))) + _605) / _618) - _590;
  _623 = _postProcessParams.x;
  _625 = _localToneMappingParams.w;
  if (_625 > 0.0f) {
    _636 = saturate(1.0f - (sqrt((_622 * _622) + (_621 * _621)) * 2.0f));  // [sem: expr_sat]
  } else {
    _636 = 1.0f;  // [sem: expr_sat]
  }
  _639 = abs(_588);
  _640 = abs(_589 + -1.0f);
  _644 = saturate(1.0f - ((_636 * _623) * dot(float2(_639, _640), float2(_639, _640))));  // [sem: expr_sat]
  _654 = exp2(log2(_644 * exp2(log2(max(0.0f, (_560 + -0.8359375f)) / (18.851562f - (_560 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _655 = exp2(log2(_644 * exp2(log2(max(0.0f, (_561 + -0.8359375f)) / (18.851562f - (_561 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _656 = exp2(log2(_644 * exp2(log2(max(0.0f, (_562 + -0.8359375f)) / (18.851562f - (_562 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _685 = _viewDir.w;
  _689 = and((!(SV_Position.y < _685)), (!(SV_Position.y >= (_176 - _685))));
  SV_Target.x = select(_689, exp2(log2((1.0f / ((_654 * 18.6875f) + 1.0f)) * ((_654 * 18.851562f) + 0.8359375f)) * 78.84375f), 0.0f);
  SV_Target.y = select(_689, exp2(log2((1.0f / ((_655 * 18.6875f) + 1.0f)) * ((_655 * 18.851562f) + 0.8359375f)) * 78.84375f), 0.0f);
  SV_Target.z = select(_689, exp2(log2((1.0f / ((_656 * 18.6875f) + 1.0f)) * ((_656 * 18.851562f) + 0.8359375f)) * 78.84375f), 0.0f);
  SV_Target.w = _104;
  return SV_Target;
}
