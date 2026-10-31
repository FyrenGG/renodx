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
  float _418;
  float _515;
  float _516;
  float _517;
  float _618;
  float _640;
  float _641;
  float _642;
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
  float _246;
  float _247;
  float _248;
  float _251;
  float _252;
  float _253;
  float _287;
  float _288;
  float _289;
  float _290;
  float _297;
  float _298;
  float _299;
  float _312;
  float _316;
  float _318;
  float _319;
  float _320;
  float _354;
  float _355;
  float _356;
  float _357;
  float _364;
  float _365;
  float _366;
  float _379;
  float _380;
  float _381;
  float _382;
  float _384;
  float _391;
  float _392;
  float _393;
  float _395;
  float _407;
  float _409;
  float _419;
  float _420;
  float _421;
  float _455;
  float _456;
  float _457;
  float _458;
  float _465;
  float _466;
  float _467;
  float _486;
  float _490;
  float _491;
  float _492;
  float _493;
  float _498;
  float _523;
  float _527;
  float _528;
  float _529;
  float _530;
  float _560;
  float _571;
  float _572;
  float _573;
  float _601;
  float _604;
  float _605;
  float _621;
  float _622;
  float _626;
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
  _246 = saturate(_237 / (_237 + 1.0f));  // [sem: expr_sat]
  _247 = saturate(_238 / (_238 + 1.0f));  // [sem: expr_sat]
  _248 = saturate(_239 / (_239 + 1.0f));  // [sem: expr_sat]
  _251 = _localToneMappingParams.x * _170;
  _252 = _localToneMappingParams.x * _171;
  _253 = _localToneMappingParams.x * _172;
  _287 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_251 * 1.70505f) - (_252 * 0.62179f)) - (_253 * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
  _288 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_252 * 1.1408f) - (_251 * 0.13026f)) - (_253 * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
  _289 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_251 * -0.024f) - (_252 * 0.12897f)) + (_253 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _290 = dot(float3(_287, _288, _289), float3(0.212671f, 0.71516f, 0.072169f));
  _297 = ((_287 - _290) * _powerParams.w) + _290;
  _298 = ((_288 - _290) * _powerParams.w) + _290;
  _299 = ((_289 - _290) * _powerParams.w) + _290;
  _312 = dot(float3(saturate(saturate(_297 / (_297 + 1.0f))), saturate(saturate(_298 / (_298 + 1.0f))), saturate(saturate(_299 / (_299 + 1.0f)))), float3(0.1f, 0.7f, 0.2f));
  _316 = dot(float3(saturate(_246), saturate(_247), saturate(_248)), float3(0.1f, 0.7f, 0.2f));
  _318 = _localToneMappingParams.y * _170;
  _319 = _localToneMappingParams.y * _171;
  _320 = _localToneMappingParams.y * _172;
  _354 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_318 * 1.70505f) - (_319 * 0.62179f)) - (_320 * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
  _355 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_319 * 1.1408f) - (_318 * 0.13026f)) - (_320 * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
  _356 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_318 * -0.024f) - (_319 * 0.12897f)) + (_320 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _357 = dot(float3(_354, _355, _356), float3(0.212671f, 0.71516f, 0.072169f));
  _364 = ((_354 - _357) * _powerParams.w) + _357;
  _365 = ((_355 - _357) * _powerParams.w) + _357;
  _366 = ((_356 - _357) * _powerParams.w) + _357;
  _379 = dot(float3(saturate(saturate(_364 / (_364 + 1.0f))), saturate(saturate(_365 / (_365 + 1.0f))), saturate(saturate(_366 / (_366 + 1.0f)))), float3(0.1f, 0.7f, 0.2f));
  _380 = _312 + -0.5f;
  _381 = _316 + -0.5f;
  _382 = _379 + -0.5f;
  _384 = _localToneMappingParams.z * -0.7213475f;
  _391 = exp2((_380 * _380) * _384);
  _392 = exp2((_381 * _381) * _384);
  _393 = exp2((_382 * _382) * _384);
  _395 = dot(float3(_391, _392, _393), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _407 = dot(float3(max(_246, 0.0f), max(_247, 0.0f), max(_248, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _409 = max(dot(float3(((_391 / _395) * _312), ((_392 / _395) * _316), ((_393 / _395) * _379)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _407;
  if (!(_407 > 0.007f)) {
    _418 = ((((_407 * _407) * 20408.16f) * (_409 + -1.0f)) + 1.0f);
  } else {
    _418 = _409;
  }
  _419 = _418 * _170;
  _420 = _418 * _171;
  _421 = _418 * _172;
  _455 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_419 * 1.70505f) - (_420 * 0.62179f)) - (_421 * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
  _456 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_420 * 1.1408f) - (_419 * 0.13026f)) - (_421 * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
  _457 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_419 * -0.024f) - (_420 * 0.12897f)) + (_421 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _458 = dot(float3(_455, _456, _457), float3(0.212671f, 0.71516f, 0.072169f));
  _465 = ((_455 - _458) * _powerParams.w) + _458;
  _466 = ((_456 - _458) * _powerParams.w) + _458;
  _467 = ((_457 - _458) * _powerParams.w) + _458;
  _486 = 1.0f - abs(_etcParams.w);
  _490 = saturate(_etcParams.w);  // [sem: expr_sat]
  _491 = (_486 * saturate(max(saturate(_465 / (_465 + 1.0f)), 0.0f))) + _490;
  _492 = (_486 * saturate(max(saturate(_466 / (_466 + 1.0f)), 0.0f))) + _490;
  _493 = (_486 * saturate(max(saturate(_467 / (_467 + 1.0f)), 0.0f))) + _490;
  if (_colorGradingParams.w > 0.0f) {
    _498 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
    _515 = (((max(0.0f, (1.0f - _491)) - _491) * _498) + _491);
    _516 = (((max(0.0f, (1.0f - _492)) - _492) * _498) + _492);
    _517 = (((max(0.0f, (1.0f - _493)) - _493) * _498) + _493);
  } else {
    _515 = _491;
    _516 = _492;
    _517 = _493;
  }
  _523 = _userImageAdjust.y + 1.0f;
  _527 = _userImageAdjust.x + 0.5f;
  _528 = ((_515 + -0.5f) * _523) + _527;
  _529 = ((_516 + -0.5f) * _523) + _527;
  _530 = ((_517 + -0.5f) * _523) + _527;
  _560 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _571 = (TEXCOORD.x * 2.0f) + -1.0f;
  _572 = TEXCOORD.y * 2.0f;
  _573 = 1.0f - _572;
  _601 = mad((_projToPrevProj[3].z), 1e-07f, mad((_projToPrevProj[3].y), _573, ((_projToPrevProj[3].x) * _571))) + (_projToPrevProj[3].w);
  _604 = ((mad((_projToPrevProj[0].z), 1e-07f, mad((_projToPrevProj[0].y), _573, ((_projToPrevProj[0].x) * _571))) + (_projToPrevProj[0].w)) / _601) - _571;
  _605 = ((mad((_projToPrevProj[1].z), 1e-07f, mad((_projToPrevProj[1].y), _573, ((_projToPrevProj[1].x) * _571))) + (_projToPrevProj[1].w)) / _601) - _573;
  if (_localToneMappingParams.w > 0.0f) {
    _618 = saturate(1.0f - (sqrt((_605 * _605) + (_604 * _604)) * 2.0f));  // [sem: expr_sat]
  } else {
    _618 = 1.0f;  // [sem: expr_sat]
  }
  _621 = abs(_571);
  _622 = abs(_572 + -1.0f);
  _626 = saturate(1.0f - ((_618 * _postProcessParams.x) * dot(float2(_621, _622), float2(_621, _622))));  // [sem: expr_sat]
  if (!(SV_Position.y < _viewDir.w)) {
    if (!(SV_Position.y >= (_screenSizeAndInvSize.y - _viewDir.w))) {
      _640 = (_626 * exp2(log2(saturate(mad(_colorBlind0.z, _530, mad(_colorBlind0.y, _529, (_colorBlind0.x * _528))))) * _560));
      _641 = (_626 * exp2(log2(saturate(mad(_colorBlind1.z, _530, mad(_colorBlind1.y, _529, (_colorBlind1.x * _528))))) * _560));
      _642 = (_626 * exp2(log2(saturate(mad(_colorBlind2.z, _530, mad(_colorBlind2.y, _529, (_colorBlind2.x * _528))))) * _560));
    } else {
      _640 = 0.0f;
      _641 = 0.0f;
      _642 = 0.0f;
    }
  } else {
    _640 = 0.0f;
    _641 = 0.0f;
    _642 = 0.0f;
  }
  SV_Target.x = _640;
  SV_Target.y = _641;
  SV_Target.z = _642;
  SV_Target.w = _105;
  return SV_Target;
}
