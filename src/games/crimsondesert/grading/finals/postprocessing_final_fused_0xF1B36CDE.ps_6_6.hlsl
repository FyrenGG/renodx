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
  float _333;
  float _334;
  float _335;
  float _437;
  float _459;
  float _460;
  float _461;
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
  float _240;
  float _241;
  float _242;
  float _244;
  float _245;
  float _246;
  float _247;
  float _248;
  float _249;
  float _250;
  float _253;
  float _257;
  float _260;
  float _261;
  float _262;
  float _263;
  float _264;
  float _265;
  float _266;
  float _267;
  float _302;
  float _304;
  float _308;
  float _309;
  float _310;
  float _311;
  float _313;
  float _316;
  float _336;
  float _337;
  float _341;
  float _345;
  float _346;
  float _347;
  float _348;
  float _350;
  float _351;
  float _352;
  float _354;
  float _355;
  float _356;
  float _358;
  float _359;
  float _360;
  float _373;
  float _378;
  float _389;
  float _390;
  float _391;
  float _393;
  float _394;
  float _395;
  float _397;
  float _398;
  float _399;
  float _401;
  float _402;
  float _403;
  float _405;
  float _406;
  float _407;
  float _419;
  float _422;
  float _423;
  float _424;
  float _426;
  float _440;
  float _441;
  float _445;
  float _450;
  float _454;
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
  _240 = _toneMapParams1.w;
  _241 = _toneMapParams1.y;
  _242 = _toneMapParams1.x;
  _244 = _toneMapParams0.w;
  _245 = _toneMapParams0.z;
  _246 = _toneMapParams0.y;
  _247 = _toneMapParams0.x;
  _248 = _toneMapParams1.z;
  _249 = _247 * _248;
  _250 = _246 * _245;
  _253 = _244 * _242;
  _257 = _244 * _241;
  _260 = _242 / _241;
  _261 = ((((_249 + _250) * _248) + _253) / (((_249 + _246) * _248) + _257)) - _260;
  _262 = (lerp(_229, _225, _228)) * _240;  // [sem: blended]
  _263 = (lerp(_229, _226, _228)) * _240;  // [sem: blended]
  _264 = (lerp(_229, _227, _228)) * _240;  // [sem: blended]
  _265 = _262 * _247;
  _266 = _263 * _247;
  _267 = _264 * _247;
  _302 = _etcParams.w;
  _304 = 1.0f - abs(_302);
  _308 = saturate(_302);  // [sem: _302_sat]
  _309 = (_304 * saturate(saturate((((((_265 + _250) * _262) + _253) / (((_265 + _246) * _262) + _257)) - _260) / _261))) + _308;
  _310 = (_304 * saturate(saturate((((((_266 + _250) * _263) + _253) / (((_266 + _246) * _263) + _257)) - _260) / _261))) + _308;
  _311 = (_304 * saturate(saturate((((((_267 + _250) * _264) + _253) / (((_267 + _246) * _264) + _257)) - _260) / _261))) + _308;
  _313 = _colorGradingParams.w;
  if (_313 > 0.0f) {
    _316 = saturate(_313);  // [sem: _313_sat]
    _333 = (((max(0.0f, (1.0f - _309)) - _309) * _316) + _309);
    _334 = (((max(0.0f, (1.0f - _310)) - _310) * _316) + _310);
    _335 = (((max(0.0f, (1.0f - _311)) - _311) * _316) + _311);
  } else {
    _333 = _309;
    _334 = _310;
    _335 = _311;
  }
  _336 = _userImageAdjust.x;
  _337 = _userImageAdjust.y;
  _341 = _337 + 1.0f;
  _345 = _336 + 0.5f;
  _346 = ((_333 + -0.5f) * _341) + _345;
  _347 = ((_334 + -0.5f) * _341) + _345;
  _348 = ((_335 + -0.5f) * _341) + _345;
  _350 = _colorBlind0.x;
  _351 = _colorBlind0.y;
  _352 = _colorBlind0.z;
  _354 = _colorBlind1.x;
  _355 = _colorBlind1.y;
  _356 = _colorBlind1.z;
  _358 = _colorBlind2.x;
  _359 = _colorBlind2.y;
  _360 = _colorBlind2.z;
  _373 = _userImageAdjust.w;
  _378 = 2.2f / ((min(max(_373, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _389 = (TEXCOORD.x * 2.0f) + -1.0f;
  _390 = TEXCOORD.y * 2.0f;
  _391 = 1.0f - _390;
  _393 = _projToPrevProj[0].x;
  _394 = _projToPrevProj[1].x;
  _395 = _projToPrevProj[3].x;
  _397 = _projToPrevProj[0].y;
  _398 = _projToPrevProj[1].y;
  _399 = _projToPrevProj[3].y;
  _401 = _projToPrevProj[0].z;
  _402 = _projToPrevProj[1].z;
  _403 = _projToPrevProj[3].z;
  _405 = _projToPrevProj[0].w;
  _406 = _projToPrevProj[1].w;
  _407 = _projToPrevProj[3].w;
  _419 = mad(_403, 1e-07f, mad(_399, _391, (_395 * _389))) + _407;
  _422 = ((mad(_401, 1e-07f, mad(_397, _391, (_393 * _389))) + _405) / _419) - _389;
  _423 = ((mad(_402, 1e-07f, mad(_398, _391, (_394 * _389))) + _406) / _419) - _391;
  _424 = _postProcessParams.x;
  _426 = _localToneMappingParams.w;
  if (_426 > 0.0f) {
    _437 = saturate(1.0f - (sqrt((_423 * _423) + (_422 * _422)) * 2.0f));  // [sem: expr_sat]
  } else {
    _437 = 1.0f;  // [sem: expr_sat]
  }
  _440 = abs(_389);
  _441 = abs(_390 + -1.0f);
  _445 = saturate(1.0f - ((_437 * _424) * dot(float2(_440, _441), float2(_440, _441))));  // [sem: expr_sat]
  _450 = _viewDir.w;
  if (!(SV_Position.y < _450)) {
    _454 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_454 - _450))) {
      _459 = (_445 * exp2(log2(saturate(mad(_352, _348, mad(_351, _347, (_350 * _346))))) * _378));
      _460 = (_445 * exp2(log2(saturate(mad(_356, _348, mad(_355, _347, (_354 * _346))))) * _378));
      _461 = (_445 * exp2(log2(saturate(mad(_360, _348, mad(_359, _347, (_358 * _346))))) * _378));
    } else {
      _459 = 0.0f;
      _460 = 0.0f;
      _461 = 0.0f;
    }
  } else {
    _459 = 0.0f;
    _460 = 0.0f;
    _461 = 0.0f;
  }
  SV_Target.x = _459;
  SV_Target.y = _460;
  SV_Target.z = _461;
  SV_Target.w = _105;
  return SV_Target;
}
