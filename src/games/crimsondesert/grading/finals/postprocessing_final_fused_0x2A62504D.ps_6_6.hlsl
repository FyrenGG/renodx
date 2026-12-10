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
  float _488;
  float _606;
  float _607;
  float _608;
  float _709;
  float _731;
  float _732;
  float _733;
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
  float _237;
  float _238;
  float _239;
  float _241;
  float _243;
  float _244;
  float _245;
  float _246;
  float _274;
  float _275;
  float _276;
  float _278;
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
  float _366;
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
  float _453;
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
  float _575;
  float _577;
  float _581;
  float _582;
  float _583;
  float _584;
  float _586;
  float _589;
  float _609;
  float _610;
  float _614;
  float _618;
  float _619;
  float _620;
  float _621;
  float _623;
  float _624;
  float _625;
  float _627;
  float _628;
  float _629;
  float _631;
  float _632;
  float _633;
  float _646;
  float _651;
  float _662;
  float _663;
  float _664;
  float _666;
  float _667;
  float _668;
  float _670;
  float _671;
  float _672;
  float _674;
  float _675;
  float _676;
  float _678;
  float _679;
  float _680;
  float _692;
  float _695;
  float _696;
  float _697;
  float _698;
  float _712;
  float _713;
  float _717;
  float _722;
  float _726;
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
  _237 = ((_226 - _230) * _229) + _230;
  _238 = ((_227 - _230) * _229) + _230;
  _239 = ((_228 - _230) * _229) + _230;
  _241 = _toneMapParams1.x;
  _243 = _toneMapParams0.w;
  _244 = _toneMapParams0.z;
  _245 = _toneMapParams0.y;
  _246 = _toneMapParams0.x;
  _274 = saturate(saturate((((_246 * _237) + _245) * _237) / ((((_244 * _237) + _243) * _237) + _241)));  // [sem: expr_sat]
  _275 = saturate(saturate((((_246 * _238) + _245) * _238) / ((((_244 * _238) + _243) * _238) + _241)));  // [sem: expr_sat]
  _276 = saturate(saturate((((_246 * _239) + _245) * _239) / ((((_244 * _239) + _243) * _239) + _241)));  // [sem: expr_sat]
  _278 = _localToneMappingParams.x;
  _279 = _278 * _170;
  _280 = _278 * _171;
  _281 = _278 * _172;
  _315 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_279 * 1.70505f) - (_280 * 0.62179f)) - (_281 * 0.08326f)))) + _201))) * _205);
  _316 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_280 * 1.1408f) - (_279 * 0.13026f)) - (_281 * 0.01055f)))) + _202))) * _206);
  _317 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_279 * -0.024f) - (_280 * 0.12897f)) + (_281 * 1.15297f)))) + _203))) * _207);
  _318 = dot(float3(_315, _316, _317), float3(0.212671f, 0.71516f, 0.072169f));
  _325 = ((_315 - _318) * _229) + _318;
  _326 = ((_316 - _318) * _229) + _318;
  _327 = ((_317 - _318) * _229) + _318;
  _361 = dot(float3(saturate(saturate(saturate((((_325 * _246) + _245) * _325) / ((((_325 * _244) + _243) * _325) + _241)))), saturate(saturate(saturate((((_326 * _246) + _245) * _326) / ((((_326 * _244) + _243) * _326) + _241)))), saturate(saturate(saturate((((_327 * _246) + _245) * _327) / ((((_327 * _244) + _243) * _327) + _241))))), float3(0.1f, 0.7f, 0.2f));
  _365 = dot(float3(saturate(_274), saturate(_275), saturate(_276)), float3(0.1f, 0.7f, 0.2f));
  _366 = _localToneMappingParams.y;
  _367 = _366 * _170;
  _368 = _366 * _171;
  _369 = _366 * _172;
  _403 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_367 * 1.70505f) - (_368 * 0.62179f)) - (_369 * 0.08326f)))) + _201))) * _205);
  _404 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_368 * 1.1408f) - (_367 * 0.13026f)) - (_369 * 0.01055f)))) + _202))) * _206);
  _405 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_367 * -0.024f) - (_368 * 0.12897f)) + (_369 * 1.15297f)))) + _203))) * _207);
  _406 = dot(float3(_403, _404, _405), float3(0.212671f, 0.71516f, 0.072169f));
  _413 = ((_403 - _406) * _229) + _406;
  _414 = ((_404 - _406) * _229) + _406;
  _415 = ((_405 - _406) * _229) + _406;
  _449 = dot(float3(saturate(saturate(saturate((((_413 * _246) + _245) * _413) / ((((_413 * _244) + _243) * _413) + _241)))), saturate(saturate(saturate((((_414 * _246) + _245) * _414) / ((((_414 * _244) + _243) * _414) + _241)))), saturate(saturate(saturate((((_415 * _246) + _245) * _415) / ((((_415 * _244) + _243) * _415) + _241))))), float3(0.1f, 0.7f, 0.2f));
  _450 = _361 + -0.5f;
  _451 = _365 + -0.5f;
  _452 = _449 + -0.5f;
  _453 = _localToneMappingParams.z;
  _454 = _453 * -0.7213475f;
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
  _525 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_489 * 1.70505f) - (_490 * 0.62179f)) - (_491 * 0.08326f)))) + _201))) * _205);
  _526 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_490 * 1.1408f) - (_489 * 0.13026f)) - (_491 * 0.01055f)))) + _202))) * _206);
  _527 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_489 * -0.024f) - (_490 * 0.12897f)) + (_491 * 1.15297f)))) + _203))) * _207);
  _528 = dot(float3(_525, _526, _527), float3(0.212671f, 0.71516f, 0.072169f));
  _535 = ((_525 - _528) * _229) + _528;
  _536 = ((_526 - _528) * _229) + _528;
  _537 = ((_527 - _528) * _229) + _528;
  _575 = _etcParams.w;
  _577 = 1.0f - abs(_575);
  _581 = saturate(_575);  // [sem: _575_sat]
  _582 = (_577 * saturate(max(saturate(saturate((((_535 * _246) + _245) * _535) / ((((_535 * _244) + _243) * _535) + _241))), 0.0f))) + _581;
  _583 = (_577 * saturate(max(saturate(saturate((((_536 * _246) + _245) * _536) / ((((_536 * _244) + _243) * _536) + _241))), 0.0f))) + _581;
  _584 = (_577 * saturate(max(saturate(saturate((((_537 * _246) + _245) * _537) / ((((_537 * _244) + _243) * _537) + _241))), 0.0f))) + _581;
  _586 = _colorGradingParams.w;
  if (_586 > 0.0f) {
    _589 = saturate(_586);  // [sem: _586_sat]
    _606 = (((max(0.0f, (1.0f - _582)) - _582) * _589) + _582);
    _607 = (((max(0.0f, (1.0f - _583)) - _583) * _589) + _583);
    _608 = (((max(0.0f, (1.0f - _584)) - _584) * _589) + _584);
  } else {
    _606 = _582;
    _607 = _583;
    _608 = _584;
  }
  _609 = _userImageAdjust.x;
  _610 = _userImageAdjust.y;
  _614 = _610 + 1.0f;
  _618 = _609 + 0.5f;
  _619 = ((_606 + -0.5f) * _614) + _618;
  _620 = ((_607 + -0.5f) * _614) + _618;
  _621 = ((_608 + -0.5f) * _614) + _618;
  _623 = _colorBlind0.x;
  _624 = _colorBlind0.y;
  _625 = _colorBlind0.z;
  _627 = _colorBlind1.x;
  _628 = _colorBlind1.y;
  _629 = _colorBlind1.z;
  _631 = _colorBlind2.x;
  _632 = _colorBlind2.y;
  _633 = _colorBlind2.z;
  _646 = _userImageAdjust.w;
  _651 = 2.2f / ((min(max(_646, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _662 = (TEXCOORD.x * 2.0f) + -1.0f;
  _663 = TEXCOORD.y * 2.0f;
  _664 = 1.0f - _663;
  _666 = _projToPrevProj[0].x;
  _667 = _projToPrevProj[1].x;
  _668 = _projToPrevProj[3].x;
  _670 = _projToPrevProj[0].y;
  _671 = _projToPrevProj[1].y;
  _672 = _projToPrevProj[3].y;
  _674 = _projToPrevProj[0].z;
  _675 = _projToPrevProj[1].z;
  _676 = _projToPrevProj[3].z;
  _678 = _projToPrevProj[0].w;
  _679 = _projToPrevProj[1].w;
  _680 = _projToPrevProj[3].w;
  _692 = mad(_676, 1e-07f, mad(_672, _664, (_668 * _662))) + _680;
  _695 = ((mad(_674, 1e-07f, mad(_670, _664, (_666 * _662))) + _678) / _692) - _662;
  _696 = ((mad(_675, 1e-07f, mad(_671, _664, (_667 * _662))) + _679) / _692) - _664;
  _697 = _postProcessParams.x;
  _698 = _localToneMappingParams.w;
  if (_698 > 0.0f) {
    _709 = saturate(1.0f - (sqrt((_696 * _696) + (_695 * _695)) * 2.0f));  // [sem: expr_sat]
  } else {
    _709 = 1.0f;  // [sem: expr_sat]
  }
  _712 = abs(_662);
  _713 = abs(_663 + -1.0f);
  _717 = saturate(1.0f - ((_709 * _697) * dot(float2(_712, _713), float2(_712, _713))));  // [sem: expr_sat]
  _722 = _viewDir.w;
  if (!(SV_Position.y < _722)) {
    _726 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_726 - _722))) {
      _731 = (_717 * exp2(log2(saturate(mad(_625, _621, mad(_624, _620, (_623 * _619))))) * _651));
      _732 = (_717 * exp2(log2(saturate(mad(_629, _621, mad(_628, _620, (_627 * _619))))) * _651));
      _733 = (_717 * exp2(log2(saturate(mad(_633, _621, mad(_632, _620, (_631 * _619))))) * _651));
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
