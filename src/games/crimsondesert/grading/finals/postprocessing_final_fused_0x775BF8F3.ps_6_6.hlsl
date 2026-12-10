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
  float _390;
  float _534;
  float _535;
  float _536;
  float _569;
  float _570;
  float _571;
  float _653;
  float _711;
  float _712;
  float _713;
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
  float _173;
  float _176;
  float _177;
  float _196;
  float _197;
  float _198;
  float _200;
  float _201;
  float _202;
  float _204;
  float _205;
  float _206;
  float _207;
  float _209;
  float _211;
  float _225;
  float _226;
  float _227;
  float _228;
  float _229;
  float _236;
  float _237;
  float _238;
  float _240;
  float _241;
  float _242;
  float _243;
  float _277;
  float _278;
  float _279;
  float _280;
  float _293;
  float _297;
  float _298;
  float _299;
  float _300;
  float _301;
  float _335;
  float _336;
  float _337;
  float _338;
  float _351;
  float _352;
  float _353;
  float _354;
  float _355;
  float _356;
  float _363;
  float _364;
  float _365;
  float _367;
  float _379;
  float _381;
  float _391;
  float _392;
  float _393;
  float _427;
  float _428;
  float _429;
  float _430;
  float _440;
  float _441;
  float _442;
  float _445;
  float _451;
  float _453;
  float _468;
  float _469;
  float _470;
  float _471;
  float _476;
  float _484;
  float _491;
  float _494;
  float _495;
  float _496;
  float _516;
  float _517;
  float _518;
  float _523;
  float _524;
  float _525;
  float _526;
  float _538;
  float _540;
  float _544;
  float _545;
  float _546;
  float _547;
  float _549;
  float _552;
  float _578;
  float _579;
  float _580;
  float _606;
  float _607;
  float _608;
  float _610;
  float _611;
  float _612;
  float _614;
  float _615;
  float _616;
  float _618;
  float _619;
  float _620;
  float _622;
  float _623;
  float _624;
  float _636;
  float _639;
  float _640;
  float _641;
  float _642;
  float _656;
  float _657;
  float _661;
  float _671;
  float _672;
  float _673;
  float _702;
  float _706;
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
  _173 = _exposure0.x;
  _176 = _userImageAdjust.z;
  _177 = (_173 * 0.65f) * _176;
  _196 = _slopeParams.x;
  _197 = _slopeParams.y;
  _198 = _slopeParams.z;
  _200 = _offsetParams.x;
  _201 = _offsetParams.y;
  _202 = _offsetParams.z;
  _204 = _powerParams.x;
  _205 = _powerParams.y;
  _206 = _powerParams.z;
  _207 = _177 * _196;
  _209 = _177 * _197;
  _211 = _177 * _198;
  _225 = exp2(log2(max(0.0f, (_200 + (_207 * max(0.0f, (((_169 * 1.70505f) - (_170 * 0.62179f)) - (_171 * 0.08326f))))))) * _204);
  _226 = exp2(log2(max(0.0f, (_201 + (_209 * max(0.0f, (((_170 * 1.1408f) - (_169 * 0.13026f)) - (_171 * 0.01055f))))))) * _205);
  _227 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_169 * -0.024f) - (_170 * 0.12897f)) + (_171 * 1.15297f)))) + _202))) * _206);
  _228 = _powerParams.w;
  _229 = dot(float3(_225, _226, _227), float3(0.212671f, 0.71516f, 0.072169f));
  _236 = ((_225 - _229) * _228) + _229;
  _237 = ((_226 - _229) * _228) + _229;
  _238 = ((_227 - _229) * _228) + _229;
  _240 = _localToneMappingParams.x;
  _241 = _240 * _169;
  _242 = _240 * _170;
  _243 = _240 * _171;
  _277 = exp2(log2(max(0.0f, ((_207 * max(0.0f, (((_241 * 1.70505f) - (_242 * 0.62179f)) - (_243 * 0.08326f)))) + _200))) * _204);
  _278 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_242 * 1.1408f) - (_241 * 0.13026f)) - (_243 * 0.01055f)))) + _201))) * _205);
  _279 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_241 * -0.024f) - (_242 * 0.12897f)) + (_243 * 1.15297f)))) + _202))) * _206);
  _280 = dot(float3(_277, _278, _279), float3(0.212671f, 0.71516f, 0.072169f));
  _293 = dot(float3(saturate(lerp(_280, _277, _228)), saturate(lerp(_280, _278, _228)), saturate(lerp(_280, _279, _228))), float3(0.1f, 0.7f, 0.2f));
  _297 = dot(float3(saturate(_236), saturate(_237), saturate(_238)), float3(0.1f, 0.7f, 0.2f));
  _298 = _localToneMappingParams.y;
  _299 = _298 * _169;
  _300 = _298 * _170;
  _301 = _298 * _171;
  _335 = exp2(log2(max(0.0f, ((_207 * max(0.0f, (((_299 * 1.70505f) - (_300 * 0.62179f)) - (_301 * 0.08326f)))) + _200))) * _204);
  _336 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_300 * 1.1408f) - (_299 * 0.13026f)) - (_301 * 0.01055f)))) + _201))) * _205);
  _337 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_299 * -0.024f) - (_300 * 0.12897f)) + (_301 * 1.15297f)))) + _202))) * _206);
  _338 = dot(float3(_335, _336, _337), float3(0.212671f, 0.71516f, 0.072169f));
  _351 = dot(float3(saturate(lerp(_338, _335, _228)), saturate(lerp(_338, _336, _228)), saturate(lerp(_338, _337, _228))), float3(0.1f, 0.7f, 0.2f));
  _352 = _293 + -0.5f;
  _353 = _297 + -0.5f;
  _354 = _351 + -0.5f;
  _355 = _localToneMappingParams.z;
  _356 = _355 * -0.7213475f;
  _363 = exp2((_352 * _352) * _356);
  _364 = exp2((_353 * _353) * _356);
  _365 = exp2((_354 * _354) * _356);
  _367 = dot(float3(_363, _364, _365), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _379 = dot(float3(max(_236, 0.0f), max(_237, 0.0f), max(_238, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _381 = max(dot(float3(((_363 / _367) * _293), ((_364 / _367) * _297), ((_365 / _367) * _351)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _379;
  if (!(_379 > 0.007f)) {
    _390 = ((((_379 * _379) * 20408.16f) * (_381 + -1.0f)) + 1.0f);
  } else {
    _390 = _381;
  }
  _391 = _390 * _169;
  _392 = _390 * _170;
  _393 = _390 * _171;
  _427 = exp2(log2(max(0.0f, ((_207 * max(0.0f, (((_391 * 1.70505f) - (_392 * 0.62179f)) - (_393 * 0.08326f)))) + _200))) * _204);
  _428 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_392 * 1.1408f) - (_391 * 0.13026f)) - (_393 * 0.01055f)))) + _201))) * _205);
  _429 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_391 * -0.024f) - (_392 * 0.12897f)) + (_393 * 1.15297f)))) + _202))) * _206);
  _430 = dot(float3(_427, _428, _429), float3(0.212671f, 0.71516f, 0.072169f));
  _440 = max((lerp(_430, _427, _228)), 0.0f);
  _441 = max((lerp(_430, _428, _228)), 0.0f);
  _442 = max((lerp(_430, _429, _228)), 0.0f);
  _445 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_99, _100));  // [sem: _3__36__0__0__g_depth_sample]
  if (!or((_445.x < 1e-07f), (_445.x == 1.0f))) {
    _451 = _postProcessParams.z;
    _453 = select((_451 >= 1.0f), 1.0f, 0.25f);
    _468 = exp2(log2(max(0.0f, _200)) * _204);
    _469 = exp2(log2(max(0.0f, _201)) * _205);
    _470 = exp2(log2(max(0.0f, _202)) * _206);
    _471 = dot(float3(_468, _469, _470), float3(0.212671f, 0.71516f, 0.072169f));
    _476 = ((_469 - _471) * _228) + _471;
    _484 = max(max(_441, _476), max(max(_476, _476), _476));
    _491 = sqrt(saturate(min(min(min(_441, _476), min(min(_476, _476), _476)), (1.0f - _484)) * (1.0f / _484))) * (-1.0f / (((1.0f - _453) * 8.0f) + (_453 * 5.0f)));
    _494 = 1.0f / ((_491 * 4.0f) + 1.0f);
    _495 = _471 * 2.0f;
    _496 = _228 * 4.0f;
    _516 = saturate(((_491 * (((_496 * (_468 - _471)) + _495) + _495)) + _440) * _494) - _440;
    _517 = saturate((((_476 * 4.0f) * _491) + _441) * _494) - _441;
    _518 = saturate(((_491 * (((_496 * (_470 - _471)) + _495) + _495)) + _442) * _494) - _442;
    _523 = 1.0f - dot(float3(abs(_516), abs(_517), abs(_518)), float3(0.212671f, 0.71516f, 0.072169f));
    _524 = _523 * _523;
    _525 = _524 * _524;
    _526 = _525 * _525;
    _534 = ((_526 * _516) + _440);
    _535 = ((_526 * _517) + _441);
    _536 = ((_526 * _518) + _442);
  } else {
    _534 = _440;
    _535 = _441;
    _536 = _442;
  }
  _538 = _etcParams.w;
  _540 = 1.0f - abs(_538);
  _544 = saturate(_538);  // [sem: _538_sat]
  _545 = (_540 * _534) + _544;
  _546 = (_540 * _535) + _544;
  _547 = (_540 * _536) + _544;
  _549 = _colorGradingParams.w;
  if (_549 > 0.0f) {
    _552 = saturate(_549);  // [sem: _549_sat]
    _569 = (((max(0.0f, (1.0f - _545)) - _545) * _552) + _545);
    _570 = (((max(0.0f, (1.0f - _546)) - _546) * _552) + _546);
    _571 = (((max(0.0f, (1.0f - _547)) - _547) * _552) + _547);
  } else {
    _569 = _545;
    _570 = _546;
    _571 = _547;
  }
  _578 = (pow(_569, 0.012683313f));
  _579 = (pow(_570, 0.012683313f));
  _580 = (pow(_571, 0.012683313f));
  _606 = (TEXCOORD.x * 2.0f) + -1.0f;
  _607 = TEXCOORD.y * 2.0f;
  _608 = 1.0f - _607;
  _610 = _projToPrevProj[0].x;
  _611 = _projToPrevProj[1].x;
  _612 = _projToPrevProj[3].x;
  _614 = _projToPrevProj[0].y;
  _615 = _projToPrevProj[1].y;
  _616 = _projToPrevProj[3].y;
  _618 = _projToPrevProj[0].z;
  _619 = _projToPrevProj[1].z;
  _620 = _projToPrevProj[3].z;
  _622 = _projToPrevProj[0].w;
  _623 = _projToPrevProj[1].w;
  _624 = _projToPrevProj[3].w;
  _636 = mad(_620, 1e-07f, mad(_616, _608, (_612 * _606))) + _624;
  _639 = ((mad(_618, 1e-07f, mad(_614, _608, (_610 * _606))) + _622) / _636) - _606;
  _640 = ((mad(_619, 1e-07f, mad(_615, _608, (_611 * _606))) + _623) / _636) - _608;
  _641 = _postProcessParams.x;
  _642 = _localToneMappingParams.w;
  if (_642 > 0.0f) {
    _653 = saturate(1.0f - (sqrt((_640 * _640) + (_639 * _639)) * 2.0f));  // [sem: expr_sat]
  } else {
    _653 = 1.0f;  // [sem: expr_sat]
  }
  _656 = abs(_606);
  _657 = abs(_607 + -1.0f);
  _661 = saturate(1.0f - ((_653 * _641) * dot(float2(_656, _657), float2(_656, _657))));  // [sem: expr_sat]
  _671 = exp2(log2(_661 * exp2(log2(max(0.0f, (_578 + -0.8359375f)) / (18.851562f - (_578 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _672 = exp2(log2(_661 * exp2(log2(max(0.0f, (_579 + -0.8359375f)) / (18.851562f - (_579 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _673 = exp2(log2(_661 * exp2(log2(max(0.0f, (_580 + -0.8359375f)) / (18.851562f - (_580 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _702 = _viewDir.w;
  if (!(SV_Position.y < _702)) {
    _706 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_706 - _702))) {
      _711 = exp2(log2((1.0f / ((_671 * 18.6875f) + 1.0f)) * ((_671 * 18.851562f) + 0.8359375f)) * 78.84375f);
      _712 = exp2(log2((1.0f / ((_672 * 18.6875f) + 1.0f)) * ((_672 * 18.851562f) + 0.8359375f)) * 78.84375f);
      _713 = exp2(log2((1.0f / ((_673 * 18.6875f) + 1.0f)) * ((_673 * 18.851562f) + 0.8359375f)) * 78.84375f);
    } else {
      _711 = 0.0f;
      _712 = 0.0f;
      _713 = 0.0f;
    }
  } else {
    _711 = 0.0f;
    _712 = 0.0f;
    _713 = 0.0f;
  }
  SV_Target.x = _711;
  SV_Target.y = _712;
  SV_Target.z = _713;
  SV_Target.w = _104;
  return SV_Target;
}
