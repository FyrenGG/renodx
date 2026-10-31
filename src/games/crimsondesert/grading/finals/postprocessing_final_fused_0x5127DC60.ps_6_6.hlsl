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
  float _488;
  float _606;
  float _607;
  float _608;
  float _709;
  float _731;
  float _732;
  float _733;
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
  float _178;
  float _208;
  float _210;
  float _212;
  float _226;
  float _227;
  float _228;
  float _230;
  float _237;
  float _238;
  float _239;
  float _274;
  float _275;
  float _276;
  float _279;
  float _280;
  float _281;
  float _315;
  float _316;
  float _317;
  float _318;
  float _325;
  float _326;
  float _327;
  float _361;
  float _365;
  float _367;
  float _368;
  float _369;
  float _403;
  float _404;
  float _405;
  float _406;
  float _413;
  float _414;
  float _415;
  float _449;
  float _450;
  float _451;
  float _452;
  float _454;
  float _461;
  float _462;
  float _463;
  float _465;
  float _477;
  float _479;
  float _489;
  float _490;
  float _491;
  float _525;
  float _526;
  float _527;
  float _528;
  float _535;
  float _536;
  float _537;
  float _577;
  float _581;
  float _582;
  float _583;
  float _584;
  float _589;
  float _614;
  float _618;
  float _619;
  float _620;
  float _621;
  float _651;
  float _662;
  float _663;
  float _664;
  float _692;
  float _695;
  float _696;
  float _712;
  float _713;
  float _717;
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
  _178 = (_exposure0.x * 0.65f) * _userImageAdjust.z;
  _208 = _178 * _slopeParams.x;
  _210 = _178 * _slopeParams.y;
  _212 = _178 * _slopeParams.z;
  _226 = exp2(log2(max(0.0f, (_offsetParams.x + (_208 * max(0.0f, (((_170 * 1.70505f) - (_171 * 0.62179f)) - (_172 * 0.08326f))))))) * _powerParams.x);
  _227 = exp2(log2(max(0.0f, (_offsetParams.y + (_210 * max(0.0f, (((_171 * 1.1408f) - (_170 * 0.13026f)) - (_172 * 0.01055f))))))) * _powerParams.y);
  _228 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_170 * -0.024f) - (_171 * 0.12897f)) + (_172 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _230 = dot(float3(_226, _227, _228), float3(0.212671f, 0.71516f, 0.072169f));
  _237 = ((_226 - _230) * _powerParams.w) + _230;
  _238 = ((_227 - _230) * _powerParams.w) + _230;
  _239 = ((_228 - _230) * _powerParams.w) + _230;
  // [sem: expr_sat]
  _274 = saturate(saturate((((_toneMapParams0.x * _237) + _toneMapParams0.y) * _237) / ((((_toneMapParams0.z * _237) + _toneMapParams0.w) * _237) + _toneMapParams1.x)));
  // [sem: expr_sat]
  _275 = saturate(saturate((((_toneMapParams0.x * _238) + _toneMapParams0.y) * _238) / ((((_toneMapParams0.z * _238) + _toneMapParams0.w) * _238) + _toneMapParams1.x)));
  // [sem: expr_sat]
  _276 = saturate(saturate((((_toneMapParams0.x * _239) + _toneMapParams0.y) * _239) / ((((_toneMapParams0.z * _239) + _toneMapParams0.w) * _239) + _toneMapParams1.x)));
  _279 = _localToneMappingParams.x * _170;
  _280 = _localToneMappingParams.x * _171;
  _281 = _localToneMappingParams.x * _172;
  _315 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_279 * 1.70505f) - (_280 * 0.62179f)) - (_281 * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
  _316 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_280 * 1.1408f) - (_279 * 0.13026f)) - (_281 * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
  _317 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_279 * -0.024f) - (_280 * 0.12897f)) + (_281 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _318 = dot(float3(_315, _316, _317), float3(0.212671f, 0.71516f, 0.072169f));
  _325 = ((_315 - _318) * _powerParams.w) + _318;
  _326 = ((_316 - _318) * _powerParams.w) + _318;
  _327 = ((_317 - _318) * _powerParams.w) + _318;
  _361 = dot(float3(saturate(saturate(saturate((((_325 * _toneMapParams0.x) + _toneMapParams0.y) * _325) / ((((_325 * _toneMapParams0.z) + _toneMapParams0.w) * _325) + _toneMapParams1.x)))), saturate(saturate(saturate((((_326 * _toneMapParams0.x) + _toneMapParams0.y) * _326) / ((((_326 * _toneMapParams0.z) + _toneMapParams0.w) * _326) + _toneMapParams1.x)))), saturate(saturate(saturate((((_327 * _toneMapParams0.x) + _toneMapParams0.y) * _327) / ((((_327 * _toneMapParams0.z) + _toneMapParams0.w) * _327) + _toneMapParams1.x))))), float3(0.1f, 0.7f, 0.2f));
  _365 = dot(float3(saturate(_274), saturate(_275), saturate(_276)), float3(0.1f, 0.7f, 0.2f));
  _367 = _localToneMappingParams.y * _170;
  _368 = _localToneMappingParams.y * _171;
  _369 = _localToneMappingParams.y * _172;
  _403 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_367 * 1.70505f) - (_368 * 0.62179f)) - (_369 * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
  _404 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_368 * 1.1408f) - (_367 * 0.13026f)) - (_369 * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
  _405 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_367 * -0.024f) - (_368 * 0.12897f)) + (_369 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _406 = dot(float3(_403, _404, _405), float3(0.212671f, 0.71516f, 0.072169f));
  _413 = ((_403 - _406) * _powerParams.w) + _406;
  _414 = ((_404 - _406) * _powerParams.w) + _406;
  _415 = ((_405 - _406) * _powerParams.w) + _406;
  _449 = dot(float3(saturate(saturate(saturate((((_413 * _toneMapParams0.x) + _toneMapParams0.y) * _413) / ((((_413 * _toneMapParams0.z) + _toneMapParams0.w) * _413) + _toneMapParams1.x)))), saturate(saturate(saturate((((_414 * _toneMapParams0.x) + _toneMapParams0.y) * _414) / ((((_414 * _toneMapParams0.z) + _toneMapParams0.w) * _414) + _toneMapParams1.x)))), saturate(saturate(saturate((((_415 * _toneMapParams0.x) + _toneMapParams0.y) * _415) / ((((_415 * _toneMapParams0.z) + _toneMapParams0.w) * _415) + _toneMapParams1.x))))), float3(0.1f, 0.7f, 0.2f));
  _450 = _361 + -0.5f;
  _451 = _365 + -0.5f;
  _452 = _449 + -0.5f;
  _454 = _localToneMappingParams.z * -0.7213475f;
  _461 = exp2((_450 * _450) * _454);
  _462 = exp2((_451 * _451) * _454);
  _463 = exp2((_452 * _452) * _454);
  _465 = dot(float3(_461, _462, _463), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _477 = dot(float3(max(_274, 0.0f), max(_275, 0.0f), max(_276, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _479 = max(dot(float3(((_461 / _465) * _361), ((_462 / _465) * _365), ((_463 / _465) * _449)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _477;
  if (!(_477 > 0.007f)) {
    _488 = ((((_477 * _477) * 20408.16f) * (_479 + -1.0f)) + 1.0f);
  } else {
    _488 = _479;
  }
  _489 = _488 * _170;
  _490 = _488 * _171;
  _491 = _488 * _172;
  _525 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_489 * 1.70505f) - (_490 * 0.62179f)) - (_491 * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
  _526 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_490 * 1.1408f) - (_489 * 0.13026f)) - (_491 * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
  _527 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_489 * -0.024f) - (_490 * 0.12897f)) + (_491 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _528 = dot(float3(_525, _526, _527), float3(0.212671f, 0.71516f, 0.072169f));
  _535 = ((_525 - _528) * _powerParams.w) + _528;
  _536 = ((_526 - _528) * _powerParams.w) + _528;
  _537 = ((_527 - _528) * _powerParams.w) + _528;
  _577 = 1.0f - abs(_etcParams.w);
  _581 = saturate(_etcParams.w);  // [sem: expr_sat]
  _582 = (_577 * saturate(max(saturate(saturate((((_535 * _toneMapParams0.x) + _toneMapParams0.y) * _535) / ((((_535 * _toneMapParams0.z) + _toneMapParams0.w) * _535) + _toneMapParams1.x))), 0.0f))) + _581;
  _583 = (_577 * saturate(max(saturate(saturate((((_536 * _toneMapParams0.x) + _toneMapParams0.y) * _536) / ((((_536 * _toneMapParams0.z) + _toneMapParams0.w) * _536) + _toneMapParams1.x))), 0.0f))) + _581;
  _584 = (_577 * saturate(max(saturate(saturate((((_537 * _toneMapParams0.x) + _toneMapParams0.y) * _537) / ((((_537 * _toneMapParams0.z) + _toneMapParams0.w) * _537) + _toneMapParams1.x))), 0.0f))) + _581;
  if (_colorGradingParams.w > 0.0f) {
    _589 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
    _606 = (((max(0.0f, (1.0f - _582)) - _582) * _589) + _582);
    _607 = (((max(0.0f, (1.0f - _583)) - _583) * _589) + _583);
    _608 = (((max(0.0f, (1.0f - _584)) - _584) * _589) + _584);
  } else {
    _606 = _582;
    _607 = _583;
    _608 = _584;
  }
  _614 = _userImageAdjust.y + 1.0f;
  _618 = _userImageAdjust.x + 0.5f;
  _619 = ((_606 + -0.5f) * _614) + _618;
  _620 = ((_607 + -0.5f) * _614) + _618;
  _621 = ((_608 + -0.5f) * _614) + _618;
  _651 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _662 = (TEXCOORD.x * 2.0f) + -1.0f;
  _663 = TEXCOORD.y * 2.0f;
  _664 = 1.0f - _663;
  _692 = mad((_projToPrevProj[3].z), 1e-07f, mad((_projToPrevProj[3].y), _664, ((_projToPrevProj[3].x) * _662))) + (_projToPrevProj[3].w);
  _695 = ((mad((_projToPrevProj[0].z), 1e-07f, mad((_projToPrevProj[0].y), _664, ((_projToPrevProj[0].x) * _662))) + (_projToPrevProj[0].w)) / _692) - _662;
  _696 = ((mad((_projToPrevProj[1].z), 1e-07f, mad((_projToPrevProj[1].y), _664, ((_projToPrevProj[1].x) * _662))) + (_projToPrevProj[1].w)) / _692) - _664;
  if (_localToneMappingParams.w > 0.0f) {
    _709 = saturate(1.0f - (sqrt((_696 * _696) + (_695 * _695)) * 2.0f));  // [sem: expr_sat]
  } else {
    _709 = 1.0f;  // [sem: expr_sat]
  }
  _712 = abs(_662);
  _713 = abs(_663 + -1.0f);
  _717 = saturate(1.0f - ((_709 * _postProcessParams.x) * dot(float2(_712, _713), float2(_712, _713))));  // [sem: expr_sat]
  if (!(SV_Position.y < _viewDir.w)) {
    if (!(SV_Position.y >= (_screenSizeAndInvSize.y - _viewDir.w))) {
      _731 = (_717 * exp2(log2(saturate(mad(_colorBlind0.z, _621, mad(_colorBlind0.y, _620, (_colorBlind0.x * _619))))) * _651));
      _732 = (_717 * exp2(log2(saturate(mad(_colorBlind1.z, _621, mad(_colorBlind1.y, _620, (_colorBlind1.x * _619))))) * _651));
      _733 = (_717 * exp2(log2(saturate(mad(_colorBlind2.z, _621, mad(_colorBlind2.y, _620, (_colorBlind2.x * _619))))) * _651));
    } else {
      _731 = 0.0f;
      _732 = 0.0f;
      _733 = 0.0f;
    }
  } else {
    _731 = 0.0f;
    _732 = 0.0f;
    _733 = 0.0f;
  }
  SV_Target.x = _731;
  SV_Target.y = _732;
  SV_Target.z = _733;
  SV_Target.w = _105;
  return SV_Target;
}
