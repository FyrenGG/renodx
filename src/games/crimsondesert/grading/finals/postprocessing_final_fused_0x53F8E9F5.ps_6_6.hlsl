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
  float _381;
  float _382;
  float _383;
  float _485;
  float _507;
  float _508;
  float _509;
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
  float _243;
  float _244;
  float _245;
  float _246;
  float _249;
  float _253;
  float _257;
  float _258;
  float _259;
  float _260;
  float _261;
  float _262;
  float _270;
  float _272;
  float _274;
  float _278;
  float _282;
  float _283;
  float _284;
  float _303;
  float _305;
  float _307;
  float _309;
  float _350;
  float _352;
  float _356;
  float _357;
  float _358;
  float _359;
  float _361;
  float _364;
  float _384;
  float _385;
  float _389;
  float _393;
  float _394;
  float _395;
  float _396;
  float _398;
  float _399;
  float _400;
  float _402;
  float _403;
  float _404;
  float _406;
  float _407;
  float _408;
  float _421;
  float _426;
  float _437;
  float _438;
  float _439;
  float _441;
  float _442;
  float _443;
  float _445;
  float _446;
  float _447;
  float _449;
  float _450;
  float _451;
  float _453;
  float _454;
  float _455;
  float _467;
  float _470;
  float _471;
  float _472;
  float _474;
  float _488;
  float _489;
  float _493;
  float _498;
  float _502;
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
  _176 = _userImageAdjust.z;
  _177 = _176 * _174;
  _196 = _slopeParams.x;
  _197 = _slopeParams.y;
  _198 = _slopeParams.z;
  _200 = _offsetParams.x;
  _201 = _offsetParams.y;
  _202 = _offsetParams.z;
  _204 = _powerParams.x;
  _205 = _powerParams.y;
  _206 = _powerParams.z;
  _225 = exp2(log2(max(0.0f, (_200 + ((max(0.0f, (((_170 * 1.70505f) - (_171 * 0.62179f)) - (_172 * 0.08326f))) * _196) * _177)))) * _204);
  _226 = exp2(log2(max(0.0f, (_201 + ((_177 * _197) * max(0.0f, (((_171 * 1.1408f) - (_170 * 0.13026f)) - (_172 * 0.01055f))))))) * _205);
  _227 = exp2(log2(max(0.0f, (((_177 * _198) * max(0.0f, (((_170 * -0.024f) - (_171 * 0.12897f)) + (_172 * 1.15297f)))) + _202))) * _206);
  _228 = _powerParams.w;
  _229 = dot(float3(_225, _226, _227), float3(0.212671f, 0.71516f, 0.072169f));
  _236 = ((_225 - _229) * _228) + _229;
  _237 = ((_226 - _229) * _228) + _229;
  _238 = ((_227 - _229) * _228) + _229;
  _240 = _toneMapParams1.y;
  _241 = _toneMapParams1.x;
  _243 = _toneMapParams0.w;
  _244 = _toneMapParams0.z;
  _245 = _toneMapParams0.y;
  _246 = _toneMapParams0.x;
  _249 = ((_246 - _244) * _243) / _245;
  _253 = (_246 - _244) - (_249 * _245);
  _257 = _236 / _244;
  _258 = _237 / _244;
  _259 = _238 / _244;
  _260 = saturate(_257);  // [sem: _257_sat]
  _261 = saturate(_258);  // [sem: _258_sat]
  _262 = saturate(_259);  // [sem: _259_sat]
  _270 = (_260 * _260) * (3.0f - (_260 * 2.0f));
  _272 = (_261 * _261) * (3.0f - (_261 * 2.0f));
  _274 = (_262 * _262) * (3.0f - (_262 * 2.0f));
  _278 = _249 + _244;
  _282 = select((_236 < _278), 0.0f, 1.0f);
  _283 = select((_237 < _278), 0.0f, 1.0f);
  _284 = select((_238 < _278), 0.0f, 1.0f);
  _303 = _236 - _244;
  _305 = _237 - _244;
  _307 = _238 - _244;
  _309 = ((-0.0f - ((_246 * _245) / _253)) / _246) * 1.442695f;
  _350 = _etcParams.w;
  _352 = 1.0f - abs(_350);
  _356 = saturate(_350);  // [sem: _350_sat]
  _357 = (_352 * saturate(saturate((((((pow(_257, _241)) * _244) + _240) * (1.0f - _270)) + ((_270 - _282) * ((_303 * _245) + _244))) + ((_246 - (exp2(_309 * (_303 - _249)) * _253)) * _282)))) + _356;
  _358 = (_352 * saturate(saturate((((((pow(_258, _241)) * _244) + _240) * (1.0f - _272)) + ((_272 - _283) * ((_305 * _245) + _244))) + ((_246 - (exp2(_309 * (_305 - _249)) * _253)) * _283)))) + _356;
  _359 = (_352 * saturate(saturate((((((pow(_259, _241)) * _244) + _240) * (1.0f - _274)) + ((_274 - _284) * ((_307 * _245) + _244))) + ((_246 - (exp2(_309 * (_307 - _249)) * _253)) * _284)))) + _356;
  _361 = _colorGradingParams.w;
  if (_361 > 0.0f) {
    _364 = saturate(_361);  // [sem: _361_sat]
    _381 = (((max(0.0f, (1.0f - _357)) - _357) * _364) + _357);
    _382 = (((max(0.0f, (1.0f - _358)) - _358) * _364) + _358);
    _383 = (((max(0.0f, (1.0f - _359)) - _359) * _364) + _359);
  } else {
    _381 = _357;
    _382 = _358;
    _383 = _359;
  }
  _384 = _userImageAdjust.x;
  _385 = _userImageAdjust.y;
  _389 = _385 + 1.0f;
  _393 = _384 + 0.5f;
  _394 = ((_381 + -0.5f) * _389) + _393;
  _395 = ((_382 + -0.5f) * _389) + _393;
  _396 = ((_383 + -0.5f) * _389) + _393;
  _398 = _colorBlind0.x;
  _399 = _colorBlind0.y;
  _400 = _colorBlind0.z;
  _402 = _colorBlind1.x;
  _403 = _colorBlind1.y;
  _404 = _colorBlind1.z;
  _406 = _colorBlind2.x;
  _407 = _colorBlind2.y;
  _408 = _colorBlind2.z;
  _421 = _userImageAdjust.w;
  _426 = 2.2f / ((min(max(_421, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _437 = (TEXCOORD.x * 2.0f) + -1.0f;
  _438 = TEXCOORD.y * 2.0f;
  _439 = 1.0f - _438;
  _441 = _projToPrevProj[0].x;
  _442 = _projToPrevProj[1].x;
  _443 = _projToPrevProj[3].x;
  _445 = _projToPrevProj[0].y;
  _446 = _projToPrevProj[1].y;
  _447 = _projToPrevProj[3].y;
  _449 = _projToPrevProj[0].z;
  _450 = _projToPrevProj[1].z;
  _451 = _projToPrevProj[3].z;
  _453 = _projToPrevProj[0].w;
  _454 = _projToPrevProj[1].w;
  _455 = _projToPrevProj[3].w;
  _467 = mad(_451, 1e-07f, mad(_447, _439, (_443 * _437))) + _455;
  _470 = ((mad(_449, 1e-07f, mad(_445, _439, (_441 * _437))) + _453) / _467) - _437;
  _471 = ((mad(_450, 1e-07f, mad(_446, _439, (_442 * _437))) + _454) / _467) - _439;
  _472 = _postProcessParams.x;
  _474 = _localToneMappingParams.w;
  if (_474 > 0.0f) {
    _485 = saturate(1.0f - (sqrt((_471 * _471) + (_470 * _470)) * 2.0f));  // [sem: expr_sat]
  } else {
    _485 = 1.0f;  // [sem: expr_sat]
  }
  _488 = abs(_437);
  _489 = abs(_438 + -1.0f);
  _493 = saturate(1.0f - ((_485 * _472) * dot(float2(_488, _489), float2(_488, _489))));  // [sem: expr_sat]
  _498 = _viewDir.w;
  if (!(SV_Position.y < _498)) {
    _502 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_502 - _498))) {
      _507 = (_493 * exp2(log2(saturate(mad(_400, _396, mad(_399, _395, (_398 * _394))))) * _426));
      _508 = (_493 * exp2(log2(saturate(mad(_404, _396, mad(_403, _395, (_402 * _394))))) * _426));
      _509 = (_493 * exp2(log2(saturate(mad(_408, _396, mad(_407, _395, (_406 * _394))))) * _426));
    } else {
      _507 = 0.0f;
      _508 = 0.0f;
      _509 = 0.0f;
    }
  } else {
    _507 = 0.0f;
    _508 = 0.0f;
    _509 = 0.0f;
  }
  SV_Target.x = _507;
  SV_Target.y = _508;
  SV_Target.z = _509;
  SV_Target.w = _105;
  return SV_Target;
}
