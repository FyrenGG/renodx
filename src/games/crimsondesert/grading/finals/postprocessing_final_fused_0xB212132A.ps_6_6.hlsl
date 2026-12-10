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
  float _17;
  float _83;
  float _84;
  float _101;
  float _102;
  float _103;
  float _104;
  float _105;
  float _106;
  float _126;
  float _127;
  float _171;
  float _172;
  float _173;
  float _489;
  float _674;
  float _675;
  float _676;
  float _712;
  float _713;
  float _714;
  float _815;
  float _837;
  float _838;
  float _839;
  float _21;
  float _22;
  float _23;
  float _26;
  float _27;
  float _28;
  float _29;
  float _30;
  float _44;
  float _62;
  float _63;
  float4 _87;
  float4 _95;
  float _108;
  float _129;
  float _136;
  float _137;
  float _138;
  float _142;
  float _147;
  float _151;
  float _156;
  float _160;
  float _166;
  float _175;
  float _178;
  float _179;
  float _198;
  float _199;
  float _200;
  float _202;
  float _203;
  float _204;
  float _206;
  float _207;
  float _208;
  float _209;
  float _211;
  float _213;
  float _227;
  float _228;
  float _229;
  float _230;
  float _231;
  float _238;
  float _239;
  float _240;
  float _242;
  float _244;
  float _245;
  float _246;
  float _247;
  float _275;
  float _276;
  float _277;
  float _279;
  float _280;
  float _281;
  float _282;
  float _316;
  float _317;
  float _318;
  float _319;
  float _326;
  float _327;
  float _328;
  float _362;
  float _366;
  float _367;
  float _368;
  float _369;
  float _370;
  float _404;
  float _405;
  float _406;
  float _407;
  float _414;
  float _415;
  float _416;
  float _450;
  float _451;
  float _452;
  float _453;
  float _454;
  float _455;
  float _462;
  float _463;
  float _464;
  float _466;
  float _478;
  float _480;
  float _490;
  float _491;
  float _492;
  float _526;
  float _527;
  float _528;
  float _529;
  float _536;
  float _537;
  float _538;
  float _569;
  float _570;
  float _571;
  float _574;
  float _580;
  float _582;
  float _597;
  float _598;
  float _599;
  float _600;
  float _607;
  float _608;
  float _609;
  float _638;
  float _647;
  float _654;
  float _657;
  float _681;
  float _683;
  float _687;
  float _688;
  float _689;
  float _690;
  float _692;
  float _695;
  float _715;
  float _716;
  float _720;
  float _724;
  float _725;
  float _726;
  float _727;
  float _729;
  float _730;
  float _731;
  float _733;
  float _734;
  float _735;
  float _737;
  float _738;
  float _739;
  float _752;
  float _757;
  float _768;
  float _769;
  float _770;
  float _772;
  float _773;
  float _774;
  float _776;
  float _777;
  float _778;
  float _780;
  float _781;
  float _782;
  float _784;
  float _785;
  float _786;
  float _798;
  float _801;
  float _802;
  float _803;
  float _804;
  float _818;
  float _819;
  float _823;
  float _828;
  float _832;
  _17 = _postProcessParams1.z;
  if (_17 > 0.0f) {
    _21 = _screenSizeAndInvSize.y;
    _22 = _screenSizeAndInvSize.z;
    _23 = _postProcessParams1.x;
    _26 = ((_23 * 0.5f) * _21) * _22;
    _27 = _postProcessParams1.y;
    _28 = _27 * -0.5f;
    _29 = _screenSizeAndInvSize.w;
    _30 = _postProcessParams1.w;
    [branch]
    if (_30 > 0.5f) {
      _44 = 1.0f - (max(max(max((abs(_26) - (_22 * 4.0f)), 0.0f), max((abs(_28) - (_29 * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _83 = min(max(((0.5f - _26) + (_44 * (TEXCOORD.x + -0.5f))), _22), (1.0f - _22));
      _84 = min(max(((0.5f - _28) + (_44 * (TEXCOORD.y + -0.5f))), _29), (1.0f - _29));
    } else {
      _62 = 1.0f - (_22 * 2.0f);
      _63 = 1.0f - (_29 * 2.0f);
      _83 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _22) - _26) / _62))) * _62) + _22);
      _84 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _28) - _29) / _63))) * _63) + _29);
    }
    _87 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_83, _84), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _101 = _83;
    _102 = _84;
    _103 = _87.x;
    _104 = _87.y;
    _105 = _87.z;
    _106 = _87.w;
  } else {
    _95 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _101 = TEXCOORD.x;
    _102 = TEXCOORD.y;
    _103 = _95.x;
    _104 = _95.y;
    _105 = _95.z;
    _106 = _95.w;
  }
  _108 = _postProcessParams.w;
  if (_108 > 0.0f) {
    _126 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_108 * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _101), _102), 0.0f))).x);
    _127 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, ((_108 * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _102)), 0.0f))).z);
  } else {
    _126 = _103;
    _127 = _105;
  }
  _129 = _slopeParams.w;
  if (_129 > 0.0f) {
    _136 = _time.x;
    _137 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _136;
    _138 = _137 * 0.7692308f;
    _142 = frac(abs(_138));
    _147 = _137 * 0.08130081f;
    _151 = frac(abs(_147));
    _156 = ((select((_147 >= (-0.0f - _147)), _151, (-0.0f - _151)) * 1230.0f) + 10.0f) * ((select((_138 >= (-0.0f - _138)), _142, (-0.0f - _142)) * 13.0f) + 1.0f);
    _160 = frac(abs(_156));
    _166 = ((0.0075000525f - (select((_156 >= (-0.0f - _156)), _160, (-0.0f - _160)) * 0.15f)) * _129) + 1.0f;
    _171 = (_166 * _126);
    _172 = (_166 * _104);
    _173 = (_166 * _127);
  } else {
    _171 = _126;
    _172 = _104;
    _173 = _127;
  }
  _175 = _exposure0.x;
  _178 = _userImageAdjust.z;
  _179 = (_175 * 0.65f) * _178;
  _198 = _slopeParams.x;
  _199 = _slopeParams.y;
  _200 = _slopeParams.z;
  _202 = _offsetParams.x;
  _203 = _offsetParams.y;
  _204 = _offsetParams.z;
  _206 = _powerParams.x;
  _207 = _powerParams.y;
  _208 = _powerParams.z;
  _209 = _179 * _198;
  _211 = _179 * _199;
  _213 = _179 * _200;
  _227 = exp2(log2(max(0.0f, (_202 + (_209 * max(0.0f, (((_171 * 1.70505f) - (_172 * 0.62179f)) - (_173 * 0.08326f))))))) * _206);
  _228 = exp2(log2(max(0.0f, (_203 + (_211 * max(0.0f, (((_172 * 1.1408f) - (_171 * 0.13026f)) - (_173 * 0.01055f))))))) * _207);
  _229 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_171 * -0.024f) - (_172 * 0.12897f)) + (_173 * 1.15297f)))) + _204))) * _208);
  _230 = _powerParams.w;
  _231 = dot(float3(_227, _228, _229), float3(0.212671f, 0.71516f, 0.072169f));
  _238 = ((_227 - _231) * _230) + _231;
  _239 = ((_228 - _231) * _230) + _231;
  _240 = ((_229 - _231) * _230) + _231;
  _242 = _toneMapParams1.x;
  _244 = _toneMapParams0.w;
  _245 = _toneMapParams0.z;
  _246 = _toneMapParams0.y;
  _247 = _toneMapParams0.x;
  _275 = saturate(saturate((((_247 * _238) + _246) * _238) / ((((_245 * _238) + _244) * _238) + _242)));  // [sem: expr_sat]
  _276 = saturate(saturate((((_247 * _239) + _246) * _239) / ((((_245 * _239) + _244) * _239) + _242)));  // [sem: expr_sat]
  _277 = saturate(saturate((((_247 * _240) + _246) * _240) / ((((_245 * _240) + _244) * _240) + _242)));  // [sem: expr_sat]
  _279 = _localToneMappingParams.x;
  _280 = _279 * _171;
  _281 = _279 * _172;
  _282 = _279 * _173;
  _316 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_280 * 1.70505f) - (_281 * 0.62179f)) - (_282 * 0.08326f)))) + _202))) * _206);
  _317 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_281 * 1.1408f) - (_280 * 0.13026f)) - (_282 * 0.01055f)))) + _203))) * _207);
  _318 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_280 * -0.024f) - (_281 * 0.12897f)) + (_282 * 1.15297f)))) + _204))) * _208);
  _319 = dot(float3(_316, _317, _318), float3(0.212671f, 0.71516f, 0.072169f));
  _326 = ((_316 - _319) * _230) + _319;
  _327 = ((_317 - _319) * _230) + _319;
  _328 = ((_318 - _319) * _230) + _319;
  _362 = dot(float3(saturate(saturate(saturate((((_326 * _247) + _246) * _326) / ((((_326 * _245) + _244) * _326) + _242)))), saturate(saturate(saturate((((_327 * _247) + _246) * _327) / ((((_327 * _245) + _244) * _327) + _242)))), saturate(saturate(saturate((((_328 * _247) + _246) * _328) / ((((_328 * _245) + _244) * _328) + _242))))), float3(0.1f, 0.7f, 0.2f));
  _366 = dot(float3(saturate(_275), saturate(_276), saturate(_277)), float3(0.1f, 0.7f, 0.2f));
  _367 = _localToneMappingParams.y;
  _368 = _367 * _171;
  _369 = _367 * _172;
  _370 = _367 * _173;
  _404 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_368 * 1.70505f) - (_369 * 0.62179f)) - (_370 * 0.08326f)))) + _202))) * _206);
  _405 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_369 * 1.1408f) - (_368 * 0.13026f)) - (_370 * 0.01055f)))) + _203))) * _207);
  _406 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_368 * -0.024f) - (_369 * 0.12897f)) + (_370 * 1.15297f)))) + _204))) * _208);
  _407 = dot(float3(_404, _405, _406), float3(0.212671f, 0.71516f, 0.072169f));
  _414 = ((_404 - _407) * _230) + _407;
  _415 = ((_405 - _407) * _230) + _407;
  _416 = ((_406 - _407) * _230) + _407;
  _450 = dot(float3(saturate(saturate(saturate((((_414 * _247) + _246) * _414) / ((((_414 * _245) + _244) * _414) + _242)))), saturate(saturate(saturate((((_415 * _247) + _246) * _415) / ((((_415 * _245) + _244) * _415) + _242)))), saturate(saturate(saturate((((_416 * _247) + _246) * _416) / ((((_416 * _245) + _244) * _416) + _242))))), float3(0.1f, 0.7f, 0.2f));
  _451 = _362 + -0.5f;
  _452 = _366 + -0.5f;
  _453 = _450 + -0.5f;
  _454 = _localToneMappingParams.z;
  _455 = _454 * -0.7213475f;
  _462 = exp2((_451 * _451) * _455);
  _463 = exp2((_452 * _452) * _455);
  _464 = exp2((_453 * _453) * _455);
  _466 = dot(float3(_462, _463, _464), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _478 = dot(float3(max(_275, 0.0f), max(_276, 0.0f), max(_277, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _480 = max(dot(float3(((_462 / _466) * _362), ((_463 / _466) * _366), ((_464 / _466) * _450)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _478;
  if (!(_478 > 0.007f)) {
    _489 = ((((_478 * _478) * 20408.16f) * (_480 + -1.0f)) + 1.0f);
  } else {
    _489 = _480;
  }
  _490 = _489 * _171;
  _491 = _489 * _172;
  _492 = _489 * _173;
  _526 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_490 * 1.70505f) - (_491 * 0.62179f)) - (_492 * 0.08326f)))) + _202))) * _206);
  _527 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_491 * 1.1408f) - (_490 * 0.13026f)) - (_492 * 0.01055f)))) + _203))) * _207);
  _528 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_490 * -0.024f) - (_491 * 0.12897f)) + (_492 * 1.15297f)))) + _204))) * _208);
  _529 = dot(float3(_526, _527, _528), float3(0.212671f, 0.71516f, 0.072169f));
  _536 = ((_526 - _529) * _230) + _529;
  _537 = ((_527 - _529) * _230) + _529;
  _538 = ((_528 - _529) * _230) + _529;
  _569 = max(saturate(saturate((((_536 * _247) + _246) * _536) / ((((_536 * _245) + _244) * _536) + _242))), 0.0f);
  _570 = max(saturate(saturate((((_537 * _247) + _246) * _537) / ((((_537 * _245) + _244) * _537) + _242))), 0.0f);
  _571 = max(saturate(saturate((((_538 * _247) + _246) * _538) / ((((_538 * _245) + _244) * _538) + _242))), 0.0f);
  _574 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_101, _102));  // [sem: _3__36__0__0__g_depth_sample]
  if (!or((_574.x < 1e-07f), (_574.x == 1.0f))) {
    _580 = _postProcessParams.z;
    _582 = select((_580 >= 1.0f), 1.0f, 0.25f);
    _597 = exp2(log2(max(0.0f, _202)) * _206);
    _598 = exp2(log2(max(0.0f, _203)) * _207);
    _599 = exp2(log2(max(0.0f, _204)) * _208);
    _600 = dot(float3(_597, _598, _599), float3(0.212671f, 0.71516f, 0.072169f));
    _607 = ((_597 - _600) * _230) + _600;
    _608 = ((_598 - _600) * _230) + _600;
    _609 = ((_599 - _600) * _230) + _600;
    _638 = saturate(saturate((((_608 * _247) + _246) * _608) / ((((_608 * _245) + _244) * _608) + _242)));  // [sem: expr_sat]
    _647 = max(max(_570, _638), max(max(_638, _638), _638));
    _654 = sqrt(saturate(min(min(min(_570, _638), min(min(_638, _638), _638)), (1.0f - _647)) * (1.0f / _647))) * (-1.0f / (((1.0f - _582) * 8.0f) + (_582 * 5.0f)));
    _657 = 1.0f / ((_654 * 4.0f) + 1.0f);
    // [sem: expr_sat]
    _674 = saturate((((saturate(saturate((((_607 * _247) + _246) * _607) / ((((_607 * _245) + _244) * _607) + _242))) * 4.0f) * _654) + _569) * _657);
    _675 = saturate((((_638 * 4.0f) * _654) + _570) * _657);  // [sem: expr_sat]
    // [sem: expr_sat]
    _676 = saturate((((saturate(saturate((((_609 * _247) + _246) * _609) / ((((_609 * _245) + _244) * _609) + _242))) * 4.0f) * _654) + _571) * _657);
  } else {
    _674 = _569;  // [sem: expr_sat]
    _675 = _570;  // [sem: expr_sat]
    _676 = _571;  // [sem: expr_sat]
  }
  _681 = _etcParams.w;
  _683 = 1.0f - abs(_681);
  _687 = saturate(_681);  // [sem: _681_sat]
  _688 = (_683 * saturate(_674)) + _687;
  _689 = (_683 * saturate(_675)) + _687;
  _690 = (_683 * saturate(_676)) + _687;
  _692 = _colorGradingParams.w;
  if (_692 > 0.0f) {
    _695 = saturate(_692);  // [sem: _692_sat]
    _712 = (((max(0.0f, (1.0f - _688)) - _688) * _695) + _688);
    _713 = (((max(0.0f, (1.0f - _689)) - _689) * _695) + _689);
    _714 = (((max(0.0f, (1.0f - _690)) - _690) * _695) + _690);
  } else {
    _712 = _688;
    _713 = _689;
    _714 = _690;
  }
  _715 = _userImageAdjust.x;
  _716 = _userImageAdjust.y;
  _720 = _716 + 1.0f;
  _724 = _715 + 0.5f;
  _725 = ((_712 + -0.5f) * _720) + _724;
  _726 = ((_713 + -0.5f) * _720) + _724;
  _727 = ((_714 + -0.5f) * _720) + _724;
  _729 = _colorBlind0.x;
  _730 = _colorBlind0.y;
  _731 = _colorBlind0.z;
  _733 = _colorBlind1.x;
  _734 = _colorBlind1.y;
  _735 = _colorBlind1.z;
  _737 = _colorBlind2.x;
  _738 = _colorBlind2.y;
  _739 = _colorBlind2.z;
  _752 = _userImageAdjust.w;
  _757 = 2.2f / ((min(max(_752, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _768 = (TEXCOORD.x * 2.0f) + -1.0f;
  _769 = TEXCOORD.y * 2.0f;
  _770 = 1.0f - _769;
  _772 = _projToPrevProj[0].x;
  _773 = _projToPrevProj[1].x;
  _774 = _projToPrevProj[3].x;
  _776 = _projToPrevProj[0].y;
  _777 = _projToPrevProj[1].y;
  _778 = _projToPrevProj[3].y;
  _780 = _projToPrevProj[0].z;
  _781 = _projToPrevProj[1].z;
  _782 = _projToPrevProj[3].z;
  _784 = _projToPrevProj[0].w;
  _785 = _projToPrevProj[1].w;
  _786 = _projToPrevProj[3].w;
  _798 = mad(_782, 1e-07f, mad(_778, _770, (_774 * _768))) + _786;
  _801 = ((mad(_780, 1e-07f, mad(_776, _770, (_772 * _768))) + _784) / _798) - _768;
  _802 = ((mad(_781, 1e-07f, mad(_777, _770, (_773 * _768))) + _785) / _798) - _770;
  _803 = _postProcessParams.x;
  _804 = _localToneMappingParams.w;
  if (_804 > 0.0f) {
    _815 = saturate(1.0f - (sqrt((_802 * _802) + (_801 * _801)) * 2.0f));  // [sem: expr_sat]
  } else {
    _815 = 1.0f;  // [sem: expr_sat]
  }
  _818 = abs(_768);
  _819 = abs(_769 + -1.0f);
  _823 = saturate(1.0f - ((_815 * _803) * dot(float2(_818, _819), float2(_818, _819))));  // [sem: expr_sat]
  _828 = _viewDir.w;
  if (!(SV_Position.y < _828)) {
    _832 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_832 - _828))) {
      _837 = (_823 * exp2(log2(saturate(mad(_731, _727, mad(_730, _726, (_729 * _725))))) * _757));
      _838 = (_823 * exp2(log2(saturate(mad(_735, _727, mad(_734, _726, (_733 * _725))))) * _757));
      _839 = (_823 * exp2(log2(saturate(mad(_739, _727, mad(_738, _726, (_737 * _725))))) * _757));
    } else {
      _837 = 0.0f;
      _838 = 0.0f;
      _839 = 0.0f;
    }
  } else {
    _837 = 0.0f;
    _838 = 0.0f;
    _839 = 0.0f;
  }
  SV_Target.x = _837;
  SV_Target.y = _838;
  SV_Target.z = _839;
  SV_Target.w = _106;
  return SV_Target;
}
