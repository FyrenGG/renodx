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
  float _401;
  float _532;
  float _533;
  float _534;
  float _570;
  float _571;
  float _572;
  float _673;
  float _695;
  float _696;
  float _697;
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
  float _241;
  float _242;
  float _243;
  float _245;
  float _246;
  float _247;
  float _248;
  float _282;
  float _283;
  float _284;
  float _285;
  float _301;
  float _305;
  float _306;
  float _307;
  float _308;
  float _309;
  float _343;
  float _344;
  float _345;
  float _346;
  float _362;
  float _363;
  float _364;
  float _365;
  float _366;
  float _367;
  float _374;
  float _375;
  float _376;
  float _378;
  float _390;
  float _392;
  float _402;
  float _403;
  float _404;
  float _438;
  float _439;
  float _440;
  float _441;
  float _454;
  float _455;
  float _456;
  float _459;
  float _465;
  float _467;
  float _482;
  float _483;
  float _484;
  float _485;
  float _496;
  float _505;
  float _512;
  float _515;
  float _539;
  float _541;
  float _545;
  float _546;
  float _547;
  float _548;
  float _550;
  float _553;
  float _573;
  float _574;
  float _578;
  float _582;
  float _583;
  float _584;
  float _585;
  float _587;
  float _588;
  float _589;
  float _591;
  float _592;
  float _593;
  float _595;
  float _596;
  float _597;
  float _610;
  float _615;
  float _626;
  float _627;
  float _628;
  float _630;
  float _631;
  float _632;
  float _634;
  float _635;
  float _636;
  float _638;
  float _639;
  float _640;
  float _642;
  float _643;
  float _644;
  float _656;
  float _659;
  float _660;
  float _661;
  float _662;
  float _676;
  float _677;
  float _681;
  float _686;
  float _690;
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
  _241 = saturate(lerp(_231, _227, _230));  // [sem: expr_sat]
  _242 = saturate(lerp(_231, _228, _230));  // [sem: expr_sat]
  _243 = saturate(lerp(_231, _229, _230));  // [sem: expr_sat]
  _245 = _localToneMappingParams.x;
  _246 = _245 * _171;
  _247 = _245 * _172;
  _248 = _245 * _173;
  _282 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_246 * 1.70505f) - (_247 * 0.62179f)) - (_248 * 0.08326f)))) + _202))) * _206);
  _283 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_247 * 1.1408f) - (_246 * 0.13026f)) - (_248 * 0.01055f)))) + _203))) * _207);
  _284 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_246 * -0.024f) - (_247 * 0.12897f)) + (_248 * 1.15297f)))) + _204))) * _208);
  _285 = dot(float3(_282, _283, _284), float3(0.212671f, 0.71516f, 0.072169f));
  _301 = dot(float3(saturate(saturate(lerp(_285, _282, _230))), saturate(saturate(lerp(_285, _283, _230))), saturate(saturate(lerp(_285, _284, _230)))), float3(0.1f, 0.7f, 0.2f));
  _305 = dot(float3(saturate(_241), saturate(_242), saturate(_243)), float3(0.1f, 0.7f, 0.2f));
  _306 = _localToneMappingParams.y;
  _307 = _306 * _171;
  _308 = _306 * _172;
  _309 = _306 * _173;
  _343 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_307 * 1.70505f) - (_308 * 0.62179f)) - (_309 * 0.08326f)))) + _202))) * _206);
  _344 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_308 * 1.1408f) - (_307 * 0.13026f)) - (_309 * 0.01055f)))) + _203))) * _207);
  _345 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_307 * -0.024f) - (_308 * 0.12897f)) + (_309 * 1.15297f)))) + _204))) * _208);
  _346 = dot(float3(_343, _344, _345), float3(0.212671f, 0.71516f, 0.072169f));
  _362 = dot(float3(saturate(saturate(lerp(_346, _343, _230))), saturate(saturate(lerp(_346, _344, _230))), saturate(saturate(lerp(_346, _345, _230)))), float3(0.1f, 0.7f, 0.2f));
  _363 = _301 + -0.5f;
  _364 = _305 + -0.5f;
  _365 = _362 + -0.5f;
  _366 = _localToneMappingParams.z;
  _367 = _366 * -0.7213475f;
  _374 = exp2((_363 * _363) * _367);
  _375 = exp2((_364 * _364) * _367);
  _376 = exp2((_365 * _365) * _367);
  _378 = dot(float3(_374, _375, _376), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _390 = dot(float3(max(_241, 0.0f), max(_242, 0.0f), max(_243, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _392 = max(dot(float3(((_374 / _378) * _301), ((_375 / _378) * _305), ((_376 / _378) * _362)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _390;
  if (!(_390 > 0.007f)) {
    _401 = ((((_390 * _390) * 20408.16f) * (_392 + -1.0f)) + 1.0f);
  } else {
    _401 = _392;
  }
  _402 = _401 * _171;
  _403 = _401 * _172;
  _404 = _401 * _173;
  _438 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_402 * 1.70505f) - (_403 * 0.62179f)) - (_404 * 0.08326f)))) + _202))) * _206);
  _439 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_403 * 1.1408f) - (_402 * 0.13026f)) - (_404 * 0.01055f)))) + _203))) * _207);
  _440 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_402 * -0.024f) - (_403 * 0.12897f)) + (_404 * 1.15297f)))) + _204))) * _208);
  _441 = dot(float3(_438, _439, _440), float3(0.212671f, 0.71516f, 0.072169f));
  _454 = max(saturate(lerp(_441, _438, _230)), 0.0f);
  _455 = max(saturate(lerp(_441, _439, _230)), 0.0f);
  _456 = max(saturate(lerp(_441, _440, _230)), 0.0f);
  _459 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_101, _102));  // [sem: _3__36__0__0__g_depth_sample]
  if (!or((_459.x < 1e-07f), (_459.x == 1.0f))) {
    _465 = _postProcessParams.z;
    _467 = select((_465 >= 1.0f), 1.0f, 0.25f);
    _482 = exp2(log2(max(0.0f, _202)) * _206);
    _483 = exp2(log2(max(0.0f, _203)) * _207);
    _484 = exp2(log2(max(0.0f, _204)) * _208);
    _485 = dot(float3(_482, _483, _484), float3(0.212671f, 0.71516f, 0.072169f));
    _496 = saturate(lerp(_485, _483, _230));  // [sem: expr_sat]
    _505 = max(max(_455, _496), max(max(_496, _496), _496));
    _512 = sqrt(saturate(min(min(min(_455, _496), min(min(_496, _496), _496)), (1.0f - _505)) * (1.0f / _505))) * (-1.0f / (((1.0f - _467) * 8.0f) + (_467 * 5.0f)));
    _515 = 1.0f / ((_512 * 4.0f) + 1.0f);
    _532 = saturate((((saturate(lerp(_485, _482, _230)) * 4.0f) * _512) + _454) * _515);  // [sem: expr_sat]
    _533 = saturate((((_496 * 4.0f) * _512) + _455) * _515);  // [sem: expr_sat]
    _534 = saturate((((saturate(lerp(_485, _484, _230)) * 4.0f) * _512) + _456) * _515);  // [sem: expr_sat]
  } else {
    _532 = _454;  // [sem: expr_sat]
    _533 = _455;  // [sem: expr_sat]
    _534 = _456;  // [sem: expr_sat]
  }
  _539 = _etcParams.w;
  _541 = 1.0f - abs(_539);
  _545 = saturate(_539);  // [sem: _539_sat]
  _546 = (_541 * saturate(_532)) + _545;
  _547 = (_541 * saturate(_533)) + _545;
  _548 = (_541 * saturate(_534)) + _545;
  _550 = _colorGradingParams.w;
  if (_550 > 0.0f) {
    _553 = saturate(_550);  // [sem: _550_sat]
    _570 = (((max(0.0f, (1.0f - _546)) - _546) * _553) + _546);
    _571 = (((max(0.0f, (1.0f - _547)) - _547) * _553) + _547);
    _572 = (((max(0.0f, (1.0f - _548)) - _548) * _553) + _548);
  } else {
    _570 = _546;
    _571 = _547;
    _572 = _548;
  }
  _573 = _userImageAdjust.x;
  _574 = _userImageAdjust.y;
  _578 = _574 + 1.0f;
  _582 = _573 + 0.5f;
  _583 = ((_570 + -0.5f) * _578) + _582;
  _584 = ((_571 + -0.5f) * _578) + _582;
  _585 = ((_572 + -0.5f) * _578) + _582;
  _587 = _colorBlind0.x;
  _588 = _colorBlind0.y;
  _589 = _colorBlind0.z;
  _591 = _colorBlind1.x;
  _592 = _colorBlind1.y;
  _593 = _colorBlind1.z;
  _595 = _colorBlind2.x;
  _596 = _colorBlind2.y;
  _597 = _colorBlind2.z;
  _610 = _userImageAdjust.w;
  _615 = 2.2f / ((min(max(_610, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _626 = (TEXCOORD.x * 2.0f) + -1.0f;
  _627 = TEXCOORD.y * 2.0f;
  _628 = 1.0f - _627;
  _630 = _projToPrevProj[0].x;
  _631 = _projToPrevProj[1].x;
  _632 = _projToPrevProj[3].x;
  _634 = _projToPrevProj[0].y;
  _635 = _projToPrevProj[1].y;
  _636 = _projToPrevProj[3].y;
  _638 = _projToPrevProj[0].z;
  _639 = _projToPrevProj[1].z;
  _640 = _projToPrevProj[3].z;
  _642 = _projToPrevProj[0].w;
  _643 = _projToPrevProj[1].w;
  _644 = _projToPrevProj[3].w;
  _656 = mad(_640, 1e-07f, mad(_636, _628, (_632 * _626))) + _644;
  _659 = ((mad(_638, 1e-07f, mad(_634, _628, (_630 * _626))) + _642) / _656) - _626;
  _660 = ((mad(_639, 1e-07f, mad(_635, _628, (_631 * _626))) + _643) / _656) - _628;
  _661 = _postProcessParams.x;
  _662 = _localToneMappingParams.w;
  if (_662 > 0.0f) {
    _673 = saturate(1.0f - (sqrt((_660 * _660) + (_659 * _659)) * 2.0f));  // [sem: expr_sat]
  } else {
    _673 = 1.0f;  // [sem: expr_sat]
  }
  _676 = abs(_626);
  _677 = abs(_627 + -1.0f);
  _681 = saturate(1.0f - ((_673 * _661) * dot(float2(_676, _677), float2(_676, _677))));  // [sem: expr_sat]
  _686 = _viewDir.w;
  if (!(SV_Position.y < _686)) {
    _690 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_690 - _686))) {
      _695 = (_681 * exp2(log2(saturate(mad(_589, _585, mad(_588, _584, (_587 * _583))))) * _615));
      _696 = (_681 * exp2(log2(saturate(mad(_593, _585, mad(_592, _584, (_591 * _583))))) * _615));
      _697 = (_681 * exp2(log2(saturate(mad(_597, _585, mad(_596, _584, (_595 * _583))))) * _615));
    } else {
      _695 = 0.0f;
      _696 = 0.0f;
      _697 = 0.0f;
    }
  } else {
    _695 = 0.0f;
    _696 = 0.0f;
    _697 = 0.0f;
  }
  SV_Target.x = _695;
  SV_Target.y = _696;
  SV_Target.z = _697;
  SV_Target.w = _106;
  return SV_Target;
}
