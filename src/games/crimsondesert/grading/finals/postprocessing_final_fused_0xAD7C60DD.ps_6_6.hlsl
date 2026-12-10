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
  float _324;
  float _325;
  float _326;
  float _428;
  float _450;
  float _451;
  float _452;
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
  float _239;
  float _240;
  float _243;
  float _246;
  float _249;
  float _271;
  float _272;
  float _273;
  float _293;
  float _295;
  float _299;
  float _300;
  float _301;
  float _302;
  float _304;
  float _307;
  float _327;
  float _328;
  float _332;
  float _336;
  float _337;
  float _338;
  float _339;
  float _341;
  float _342;
  float _343;
  float _345;
  float _346;
  float _347;
  float _349;
  float _350;
  float _351;
  float _364;
  float _369;
  float _380;
  float _381;
  float _382;
  float _384;
  float _385;
  float _386;
  float _388;
  float _389;
  float _390;
  float _392;
  float _393;
  float _394;
  float _396;
  float _397;
  float _398;
  float _410;
  float _413;
  float _414;
  float _415;
  float _417;
  float _431;
  float _432;
  float _436;
  float _441;
  float _445;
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
  _239 = (lerp(_229, _226, _228)) * 1.6666666f;  // [sem: blended]
  _240 = (lerp(_229, _227, _228)) * 1.6666666f;  // [sem: blended]
  _243 = mad(0.04823f, _240, mad(0.35458f, _239, (_236 * 0.9953167f)));
  _246 = mad(0.01566f, _240, mad(0.90834f, _239, (_236 * 0.12666667f)));
  _249 = mad(0.83777f, _240, mad(0.13383f, _239, (_236 * 0.047333334f)));
  _271 = (((_243 + 0.0245786f) * _243) + -9.0537e-05f) / ((((_243 * 0.983729f) + 0.432951f) * _243) + 0.238081f);
  _272 = (((_246 + 0.0245786f) * _246) + -9.0537e-05f) / ((((_246 * 0.983729f) + 0.432951f) * _246) + 0.238081f);
  _273 = (((_249 + 0.0245786f) * _249) + -9.0537e-05f) / ((((_249 * 0.983729f) + 0.432951f) * _249) + 0.238081f);
  _293 = _etcParams.w;
  _295 = 1.0f - abs(_293);
  _299 = saturate(_293);  // [sem: _293_sat]
  _300 = (_295 * saturate(saturate(saturate(mad(-0.07367f, _273, mad(-0.53108f, _272, (_271 * 1.60475f))))))) + _299;
  _301 = (_295 * saturate(saturate(saturate(mad(-0.00605f, _273, mad(1.10813f, _272, (_271 * -0.10208f))))))) + _299;
  _302 = (_295 * saturate(saturate(saturate(mad(1.07602f, _273, mad(-0.07276f, _272, (_271 * -0.00327f))))))) + _299;
  _304 = _colorGradingParams.w;
  if (_304 > 0.0f) {
    _307 = saturate(_304);  // [sem: _304_sat]
    _324 = (((max(0.0f, (1.0f - _300)) - _300) * _307) + _300);
    _325 = (((max(0.0f, (1.0f - _301)) - _301) * _307) + _301);
    _326 = (((max(0.0f, (1.0f - _302)) - _302) * _307) + _302);
  } else {
    _324 = _300;
    _325 = _301;
    _326 = _302;
  }
  _327 = _userImageAdjust.x;
  _328 = _userImageAdjust.y;
  _332 = _328 + 1.0f;
  _336 = _327 + 0.5f;
  _337 = ((_324 + -0.5f) * _332) + _336;
  _338 = ((_325 + -0.5f) * _332) + _336;
  _339 = ((_326 + -0.5f) * _332) + _336;
  _341 = _colorBlind0.x;
  _342 = _colorBlind0.y;
  _343 = _colorBlind0.z;
  _345 = _colorBlind1.x;
  _346 = _colorBlind1.y;
  _347 = _colorBlind1.z;
  _349 = _colorBlind2.x;
  _350 = _colorBlind2.y;
  _351 = _colorBlind2.z;
  _364 = _userImageAdjust.w;
  _369 = 2.2f / ((min(max(_364, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _380 = (TEXCOORD.x * 2.0f) + -1.0f;
  _381 = TEXCOORD.y * 2.0f;
  _382 = 1.0f - _381;
  _384 = _projToPrevProj[0].x;
  _385 = _projToPrevProj[1].x;
  _386 = _projToPrevProj[3].x;
  _388 = _projToPrevProj[0].y;
  _389 = _projToPrevProj[1].y;
  _390 = _projToPrevProj[3].y;
  _392 = _projToPrevProj[0].z;
  _393 = _projToPrevProj[1].z;
  _394 = _projToPrevProj[3].z;
  _396 = _projToPrevProj[0].w;
  _397 = _projToPrevProj[1].w;
  _398 = _projToPrevProj[3].w;
  _410 = mad(_394, 1e-07f, mad(_390, _382, (_386 * _380))) + _398;
  _413 = ((mad(_392, 1e-07f, mad(_388, _382, (_384 * _380))) + _396) / _410) - _380;
  _414 = ((mad(_393, 1e-07f, mad(_389, _382, (_385 * _380))) + _397) / _410) - _382;
  _415 = _postProcessParams.x;
  _417 = _localToneMappingParams.w;
  if (_417 > 0.0f) {
    _428 = saturate(1.0f - (sqrt((_414 * _414) + (_413 * _413)) * 2.0f));  // [sem: expr_sat]
  } else {
    _428 = 1.0f;  // [sem: expr_sat]
  }
  _431 = abs(_380);
  _432 = abs(_381 + -1.0f);
  _436 = saturate(1.0f - ((_428 * _415) * dot(float2(_431, _432), float2(_431, _432))));  // [sem: expr_sat]
  _441 = _viewDir.w;
  if (!(SV_Position.y < _441)) {
    _445 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_445 - _441))) {
      _450 = (_436 * exp2(log2(saturate(mad(_343, _339, mad(_342, _338, (_341 * _337))))) * _369));
      _451 = (_436 * exp2(log2(saturate(mad(_347, _339, mad(_346, _338, (_345 * _337))))) * _369));
      _452 = (_436 * exp2(log2(saturate(mad(_351, _339, mad(_350, _338, (_349 * _337))))) * _369));
    } else {
      _450 = 0.0f;
      _451 = 0.0f;
      _452 = 0.0f;
    }
  } else {
    _450 = 0.0f;
    _451 = 0.0f;
    _452 = 0.0f;
  }
  SV_Target.x = _450;
  SV_Target.y = _451;
  SV_Target.z = _452;
  SV_Target.w = _105;
  return SV_Target;
}
