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
  float _372;
  float _373;
  float _374;
  float _468;
  float _469;
  float _470;
  float _572;
  float _594;
  float _595;
  float _596;
  float _25;
  float _27;
  float _43;
  float _61;
  float _62;
  float4 _86;
  float4 _94;
  float _136;
  float _137;
  float _141;
  float _146;
  float _150;
  float _155;
  float _159;
  float _165;
  float _177;
  float _225;
  float _226;
  float _227;
  float _229;
  float _236;
  float _237;
  float _238;
  float _257;
  float _258;
  float _259;
  float _260;
  float _261;
  float _262;
  float _263;
  float _264;
  float _265;
  float _311;
  float _312;
  float _313;
  float _314;
  float _315;
  float _316;
  float _317;
  float _334;
  float _335;
  float _336;
  float _337;
  float _343;
  float _346;
  float _353;
  float _354;
  float _355;
  float _384;
  float _409;
  float _410;
  float _411;
  float _439;
  float _443;
  float _444;
  float _445;
  float _446;
  float _451;
  float _476;
  float _480;
  float _481;
  float _482;
  float _483;
  float _513;
  float _524;
  float _525;
  float _526;
  float _554;
  float _557;
  float _558;
  float _575;
  float _576;
  float _580;
  if (_postProcessParams1.z > 0.0f) {
    _25 = ((_postProcessParams1.x * 0.5f) * _screenSizeAndInvSize.y) * _screenSizeAndInvSize.z;
    _27 = _postProcessParams1.y * -0.5f;
    [branch]
    if (_postProcessParams1.w > 0.5f) {
      _43 = 1.0f - (max(max(max((abs(_25) - (_screenSizeAndInvSize.z * 4.0f)), 0.0f), max((abs(_27) - (_screenSizeAndInvSize.w * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _82 = min(max(((0.5f - _25) + (_43 * (TEXCOORD.x + -0.5f))), _screenSizeAndInvSize.z), (1.0f - _screenSizeAndInvSize.z));
      _83 = min(max(((0.5f - _27) + (_43 * (TEXCOORD.y + -0.5f))), _screenSizeAndInvSize.w), (1.0f - _screenSizeAndInvSize.w));
    } else {
      _61 = 1.0f - (_screenSizeAndInvSize.z * 2.0f);
      _62 = 1.0f - (_screenSizeAndInvSize.w * 2.0f);
      _82 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _screenSizeAndInvSize.z) - _25) / _61))) * _61) + _screenSizeAndInvSize.z);
      _83 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _27) - _screenSizeAndInvSize.w) / _62))) * _62) + _screenSizeAndInvSize.w);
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
  if (_postProcessParams.w > 0.0f) {
    _125 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_postProcessParams.w * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _100), _101), 0.0f))).x);
    _126 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_100, ((_postProcessParams.w * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _101)), 0.0f))).z);
  } else {
    _125 = _102;
    _126 = _104;
  }
  if (_slopeParams.w > 0.0f) {
    _136 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _time.x;
    _137 = _136 * 0.7692308f;
    _141 = frac(abs(_137));
    _146 = _136 * 0.08130081f;
    _150 = frac(abs(_146));
    _155 = ((select((_146 >= (-0.0f - _146)), _150, (-0.0f - _150)) * 1230.0f) + 10.0f) * ((select((_137 >= (-0.0f - _137)), _141, (-0.0f - _141)) * 13.0f) + 1.0f);
    _159 = frac(abs(_155));
    _165 = ((0.0075000525f - (select((_155 >= (-0.0f - _155)), _159, (-0.0f - _159)) * 0.15f)) * _slopeParams.w) + 1.0f;
    _170 = (_165 * _125);
    _171 = (_165 * _103);
    _172 = (_165 * _126);
  } else {
    _170 = _125;
    _171 = _103;
    _172 = _126;
  }
  _177 = _userImageAdjust.z * _exposure0.x;
  _225 = exp2(log2(max(0.0f, (_offsetParams.x + ((max(0.0f, (((_170 * 1.70505f) - (_171 * 0.62179f)) - (_172 * 0.08326f))) * _slopeParams.x) * _177)))) * _powerParams.x);
  _226 = exp2(log2(max(0.0f, (_offsetParams.y + ((_177 * _slopeParams.y) * max(0.0f, (((_171 * 1.1408f) - (_170 * 0.13026f)) - (_172 * 0.01055f))))))) * _powerParams.y);
  _227 = exp2(log2(max(0.0f, (((_177 * _slopeParams.z) * max(0.0f, (((_170 * -0.024f) - (_171 * 0.12897f)) + (_172 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _229 = dot(float3(_225, _226, _227), float3(0.212671f, 0.71516f, 0.072169f));
  _236 = ((_225 - _229) * _powerParams.w) + _229;
  _237 = ((_226 - _229) * _powerParams.w) + _229;
  _238 = ((_227 - _229) * _powerParams.w) + _229;
  _257 = min(max(log2(mad(_238, 0.079223745f, mad(_237, 0.0784336f, (_236 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
  _258 = min(max(log2(mad(_238, 0.07916613f, mad(_237, 0.87846863f, (_236 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
  _259 = min(max(log2(mad(_238, 0.879143f, mad(_237, 0.0784336f, (_236 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
  _260 = _257 * 0.060606062f;
  _261 = _258 * 0.060606062f;
  _262 = _259 * 0.060606062f;
  _263 = _260 * _260;
  _264 = _261 * _261;
  _265 = _262 * _262;
  _311 = min(0.0f, (-0.0f - (((_257 * 0.0072181816f) + ((_263 * 0.4298f) + (((_263 * _263) * ((31.96f - (_257 * 2.4327273f)) + (_263 * 15.5f))) - ((_257 * 0.41624245f) * _263)))) + -0.00232f)));
  _312 = min(0.0f, (-0.0f - (((_258 * 0.0072181816f) + ((_264 * 0.4298f) + (((_264 * _264) * ((31.96f - (_258 * 2.4327273f)) + (_264 * 15.5f))) - ((_258 * 0.41624245f) * _264)))) + -0.00232f)));
  _313 = min(0.0f, (-0.0f - (((_259 * 0.0072181816f) + ((_265 * 0.4298f) + (((_265 * _265) * ((31.96f - (_259 * 2.4327273f)) + (_265 * 15.5f))) - ((_259 * 0.41624245f) * _265)))) + -0.00232f)));
  _314 = -0.0f - _311;
  _315 = -0.0f - _312;
  _316 = -0.0f - _313;
  _317 = dot(float3(_314, _315, _316), float3(0.2126f, 0.7152f, 0.0722f));
  if (_nightToneParm == 1) {
    _334 = exp2(exp2(log2(abs((_time.w * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
    _335 = -0.79999995f / _334;
    _336 = -1.2f / _334;
    _337 = 0.20000005f / _334;
    _343 = saturate((_exposure2.x + -0.6f) * 0.10638298f);  // [sem: expr_sat]
    _346 = saturate((_exposure2.x + -0.1f) * 2.0f);  // [sem: expr_sat]
    _353 = (_335 + 1.4f) + (_346 * (-0.39999998f - _335));
    _354 = (_336 + 1.6f) + (_346 * (-0.6f - _336));
    _355 = (_337 + 0.9f) + (_346 * (0.5f - _337));
    _372 = (lerp(_354, 1.2f, _343));  // [sem: blended]
    _373 = (lerp(_353, 1.0f, _343));  // [sem: blended]
    _374 = (lerp(_355, 1.4f, _343));  // [sem: blended]
  } else {
    _372 = ((saturate((_exposure2.x + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
    _373 = 1.0f;  // [sem: blended]
    _374 = 1.4f;  // [sem: blended]
  }
  _384 = 1.0f - _372;
  _409 = ((exp2(log2(((saturate((_311 * _311) * _314) * _384) + _372) * _314) * _373) - _317) * _374) + _317;
  _410 = ((exp2(log2(((saturate((_312 * _312) * _315) * _384) + _372) * _315) * _373) - _317) * _374) + _317;
  _411 = ((exp2(log2(((saturate((_313 * _313) * _316) * _384) + _372) * _316) * _373) - _317) * _374) + _317;
  _439 = 1.0f - abs(_etcParams.w);
  _443 = saturate(_etcParams.w);  // [sem: expr_sat]
  _444 = (_439 * saturate(saturate(exp2(log2(mad(_411, -0.09902974f, mad(_410, -0.09802088f, (_409 * 1.196879f)))) * 2.2f)))) + _443;
  _445 = (_439 * saturate(saturate(exp2(log2(mad(_411, -0.098961174f, mad(_410, 1.1519032f, (_409 * -0.052896854f)))) * 2.2f)))) + _443;
  _446 = (_439 * saturate(saturate(exp2(log2(mad(_411, 1.1510737f, mad(_410, -0.09804345f, (_409 * -0.052971635f)))) * 2.2f)))) + _443;
  if (_colorGradingParams.w > 0.0f) {
    _451 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
    _468 = (((max(0.0f, (1.0f - _444)) - _444) * _451) + _444);
    _469 = (((max(0.0f, (1.0f - _445)) - _445) * _451) + _445);
    _470 = (((max(0.0f, (1.0f - _446)) - _446) * _451) + _446);
  } else {
    _468 = _444;
    _469 = _445;
    _470 = _446;
  }
  _476 = _userImageAdjust.y + 1.0f;
  _480 = _userImageAdjust.x + 0.5f;
  _481 = ((_468 + -0.5f) * _476) + _480;
  _482 = ((_469 + -0.5f) * _476) + _480;
  _483 = ((_470 + -0.5f) * _476) + _480;
  _513 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _524 = (TEXCOORD.x * 2.0f) + -1.0f;
  _525 = TEXCOORD.y * 2.0f;
  _526 = 1.0f - _525;
  _554 = mad((_projToPrevProj[3].z), 1e-07f, mad((_projToPrevProj[3].y), _526, ((_projToPrevProj[3].x) * _524))) + (_projToPrevProj[3].w);
  _557 = ((mad((_projToPrevProj[0].z), 1e-07f, mad((_projToPrevProj[0].y), _526, ((_projToPrevProj[0].x) * _524))) + (_projToPrevProj[0].w)) / _554) - _524;
  _558 = ((mad((_projToPrevProj[1].z), 1e-07f, mad((_projToPrevProj[1].y), _526, ((_projToPrevProj[1].x) * _524))) + (_projToPrevProj[1].w)) / _554) - _526;
  if (_localToneMappingParams.w > 0.0f) {
    _572 = saturate(1.0f - (sqrt((_558 * _558) + (_557 * _557)) * 2.0f));  // [sem: expr_sat]
  } else {
    _572 = 1.0f;  // [sem: expr_sat]
  }
  _575 = abs(_524);
  _576 = abs(_525 + -1.0f);
  _580 = saturate(1.0f - ((_572 * _postProcessParams.x) * dot(float2(_575, _576), float2(_575, _576))));  // [sem: expr_sat]
  if (!(SV_Position.y < _viewDir.w)) {
    if (!(SV_Position.y >= (_screenSizeAndInvSize.y - _viewDir.w))) {
      _594 = (_580 * exp2(log2(saturate(mad(_colorBlind0.z, _483, mad(_colorBlind0.y, _482, (_colorBlind0.x * _481))))) * _513));
      _595 = (_580 * exp2(log2(saturate(mad(_colorBlind1.z, _483, mad(_colorBlind1.y, _482, (_colorBlind1.x * _481))))) * _513));
      _596 = (_580 * exp2(log2(saturate(mad(_colorBlind2.z, _483, mad(_colorBlind2.y, _482, (_colorBlind2.x * _481))))) * _513));
    } else {
      _594 = 0.0f;
      _595 = 0.0f;
      _596 = 0.0f;
    }
  } else {
    _594 = 0.0f;
    _595 = 0.0f;
    _596 = 0.0f;
  }
  SV_Target.x = _594;
  SV_Target.y = _595;
  SV_Target.z = _596;
  SV_Target.w = _105;
  return SV_Target;
}
