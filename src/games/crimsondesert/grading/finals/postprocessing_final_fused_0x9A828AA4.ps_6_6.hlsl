Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t79, space36);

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
  float _555;
  float _556;
  float _557;
  float _593;
  float _594;
  float _595;
  float _697;
  float _26;
  float _28;
  float _44;
  float _62;
  float _63;
  float4 _87;
  float4 _95;
  float _137;
  float _138;
  float _142;
  float _147;
  float _151;
  float _156;
  float _160;
  float _166;
  uint _181;
  uint _182;
  float _187;
  float _217;
  float _219;
  float _221;
  float _235;
  float _236;
  float _237;
  float _239;
  float _246;
  float _247;
  float _248;
  float _255;
  float _256;
  float _257;
  float _260;
  float _268;
  float4 _276;
  float4 _281;
  float4 _286;
  float4 _291;
  float _328;
  float _329;
  float _330;
  float _331;
  float _338;
  float _339;
  float _340;
  float _348;
  float _383;
  float _384;
  float _385;
  float _386;
  float _393;
  float _394;
  float _395;
  float _403;
  float _438;
  float _439;
  float _440;
  float _441;
  float _448;
  float _449;
  float _450;
  float _458;
  float _493;
  float _494;
  float _495;
  float _496;
  float _503;
  float _504;
  float _505;
  float _513;
  float _522;
  float _529;
  float _532;
  float _564;
  float _568;
  float _569;
  float _570;
  float _571;
  float _576;
  float _601;
  float _605;
  float _606;
  float _607;
  float _608;
  float _638;
  float _649;
  float _650;
  float _651;
  float _679;
  float _682;
  float _683;
  float _700;
  float _701;
  float _705;
  bool _714;
  if (_postProcessParams1.z > 0.0f) {
    _26 = ((_postProcessParams1.x * 0.5f) * _screenSizeAndInvSize.y) * _screenSizeAndInvSize.z;
    _28 = _postProcessParams1.y * -0.5f;
    [branch]
    if (_postProcessParams1.w > 0.5f) {
      _44 = 1.0f - (max(max(max((abs(_26) - (_screenSizeAndInvSize.z * 4.0f)), 0.0f), max((abs(_28) - (_screenSizeAndInvSize.w * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _83 = min(max(((0.5f - _26) + (_44 * (TEXCOORD.x + -0.5f))), _screenSizeAndInvSize.z), (1.0f - _screenSizeAndInvSize.z));
      _84 = min(max(((0.5f - _28) + (_44 * (TEXCOORD.y + -0.5f))), _screenSizeAndInvSize.w), (1.0f - _screenSizeAndInvSize.w));
    } else {
      _62 = 1.0f - (_screenSizeAndInvSize.z * 2.0f);
      _63 = 1.0f - (_screenSizeAndInvSize.w * 2.0f);
      _83 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _screenSizeAndInvSize.z) - _26) / _62))) * _62) + _screenSizeAndInvSize.z);
      _84 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _28) - _screenSizeAndInvSize.w) / _63))) * _63) + _screenSizeAndInvSize.w);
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
  if (_postProcessParams.w > 0.0f) {
    _126 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_postProcessParams.w * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _101), _102), 0.0f))).x);
    _127 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, ((_postProcessParams.w * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _102)), 0.0f))).z);
  } else {
    _126 = _103;
    _127 = _105;
  }
  if (_slopeParams.w > 0.0f) {
    _137 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _time.x;
    _138 = _137 * 0.7692308f;
    _142 = frac(abs(_138));
    _147 = _137 * 0.08130081f;
    _151 = frac(abs(_147));
    _156 = ((select((_147 >= (-0.0f - _147)), _151, (-0.0f - _151)) * 1230.0f) + 10.0f) * ((select((_138 >= (-0.0f - _138)), _142, (-0.0f - _142)) * 13.0f) + 1.0f);
    _160 = frac(abs(_156));
    _166 = ((0.0075000525f - (select((_156 >= (-0.0f - _156)), _160, (-0.0f - _160)) * 0.15f)) * _slopeParams.w) + 1.0f;
    _171 = (_166 * _126);
    _172 = (_166 * _104);
    _173 = (_166 * _127);
  } else {
    _171 = _126;
    _172 = _104;
    _173 = _127;
  }
  _181 = (uint)(_screenSizeAndInvSize.x * saturate(_101));
  _182 = (uint)(_screenSizeAndInvSize.y * saturate(_102));
  _187 = _userImageAdjust.z * _exposure0.x;
  _217 = _187 * _slopeParams.x;
  _219 = _187 * _slopeParams.y;
  _221 = _187 * _slopeParams.z;
  _235 = exp2(log2(max(0.0f, (_offsetParams.x + (_217 * max(0.0f, (((_171 * 1.70505f) - (_172 * 0.62179f)) - (_173 * 0.08326f))))))) * _powerParams.x);
  _236 = exp2(log2(max(0.0f, (_offsetParams.y + (_219 * max(0.0f, (((_172 * 1.1408f) - (_171 * 0.13026f)) - (_173 * 0.01055f))))))) * _powerParams.y);
  _237 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_171 * -0.024f) - (_172 * 0.12897f)) + (_173 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _239 = dot(float3(_235, _236, _237), float3(0.212671f, 0.71516f, 0.072169f));
  _246 = ((_235 - _239) * _powerParams.w) + _239;
  _247 = ((_236 - _239) * _powerParams.w) + _239;
  _248 = ((_237 - _239) * _powerParams.w) + _239;
  _255 = saturate(_246 / (_246 + 1.0f));  // [sem: expr_sat]
  _256 = saturate(_247 / (_247 + 1.0f));  // [sem: expr_sat]
  _257 = saturate(_248 / (_248 + 1.0f));  // [sem: expr_sat]
  _260 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_101, _102));  // [sem: _3__36__0__0__g_depth_sample]
  if (!((_260.x < 1e-07f) || (_260.x == 1.0f))) {
    _268 = select((_postProcessParams.z >= 1.0f), 1.0f, 0.25f);
    _276 = __3__36__0__0__g_sceneColor.Load(int3(_181, ((int)((uint)((uint)(_182)) + (uint)(-1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _281 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_181)) + (uint)(-1))), _182, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _286 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_181)) + (uint)(1))), _182, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _291 = __3__36__0__0__g_sceneColor.Load(int3(_181, ((int)((uint)((uint)(_182)) + (uint)(1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _328 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_276.x * 1.70505f) - (_276.y * 0.62179f)) - (_276.z * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
    _329 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_276.y * 1.1408f) - (_276.x * 0.13026f)) - (_276.z * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
    _330 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_276.x * -0.024f) - (_276.y * 0.12897f)) + (_276.z * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
    _331 = dot(float3(_328, _329, _330), float3(0.212671f, 0.71516f, 0.072169f));
    _338 = ((_328 - _331) * _powerParams.w) + _331;
    _339 = ((_329 - _331) * _powerParams.w) + _331;
    _340 = ((_330 - _331) * _powerParams.w) + _331;
    _348 = saturate(_339 / (_339 + 1.0f));  // [sem: expr_sat]
    _383 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_281.x * 1.70505f) - (_281.y * 0.62179f)) - (_281.z * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
    _384 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_281.y * 1.1408f) - (_281.x * 0.13026f)) - (_281.z * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
    _385 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_281.x * -0.024f) - (_281.y * 0.12897f)) + (_281.z * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
    _386 = dot(float3(_383, _384, _385), float3(0.212671f, 0.71516f, 0.072169f));
    _393 = ((_383 - _386) * _powerParams.w) + _386;
    _394 = ((_384 - _386) * _powerParams.w) + _386;
    _395 = ((_385 - _386) * _powerParams.w) + _386;
    _403 = saturate(_394 / (_394 + 1.0f));  // [sem: expr_sat]
    _438 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_286.x * 1.70505f) - (_286.y * 0.62179f)) - (_286.z * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
    _439 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_286.y * 1.1408f) - (_286.x * 0.13026f)) - (_286.z * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
    _440 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_286.x * -0.024f) - (_286.y * 0.12897f)) + (_286.z * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
    _441 = dot(float3(_438, _439, _440), float3(0.212671f, 0.71516f, 0.072169f));
    _448 = ((_438 - _441) * _powerParams.w) + _441;
    _449 = ((_439 - _441) * _powerParams.w) + _441;
    _450 = ((_440 - _441) * _powerParams.w) + _441;
    _458 = saturate(_449 / (_449 + 1.0f));  // [sem: expr_sat]
    _493 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_291.x * 1.70505f) - (_291.y * 0.62179f)) - (_291.z * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
    _494 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_291.y * 1.1408f) - (_291.x * 0.13026f)) - (_291.z * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
    _495 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_291.x * -0.024f) - (_291.y * 0.12897f)) + (_291.z * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
    _496 = dot(float3(_493, _494, _495), float3(0.212671f, 0.71516f, 0.072169f));
    _503 = ((_493 - _496) * _powerParams.w) + _496;
    _504 = ((_494 - _496) * _powerParams.w) + _496;
    _505 = ((_495 - _496) * _powerParams.w) + _496;
    _513 = saturate(_504 / (_504 + 1.0f));  // [sem: expr_sat]
    _522 = max(max(_256, _348), max(max(_403, _458), _513));
    _529 = sqrt(saturate(min(min(min(_256, _348), min(min(_403, _458), _513)), (1.0f - _522)) * (1.0f / _522))) * (-1.0f / (((1.0f - _268) * 8.0f) + (_268 * 5.0f)));
    _532 = 1.0f / ((_529 * 4.0f) + 1.0f);
    // [sem: expr_sat]
    _555 = saturate(((_529 * (((saturate(_393 / (_393 + 1.0f)) + saturate(_338 / (_338 + 1.0f))) + saturate(_448 / (_448 + 1.0f))) + saturate(_503 / (_503 + 1.0f)))) + _255) * _532);
    _556 = saturate(((_529 * (((_403 + _348) + _458) + _513)) + _256) * _532);  // [sem: expr_sat]
    // [sem: expr_sat]
    _557 = saturate(((_529 * (((saturate(_395 / (_395 + 1.0f)) + saturate(_340 / (_340 + 1.0f))) + saturate(_450 / (_450 + 1.0f))) + saturate(_505 / (_505 + 1.0f)))) + _257) * _532);
  } else {
    _555 = _255;  // [sem: expr_sat]
    _556 = _256;  // [sem: expr_sat]
    _557 = _257;  // [sem: expr_sat]
  }
  _564 = 1.0f - abs(_etcParams.w);
  _568 = saturate(_etcParams.w);  // [sem: expr_sat]
  _569 = (_564 * saturate(_555)) + _568;
  _570 = (_564 * saturate(_556)) + _568;
  _571 = (_564 * saturate(_557)) + _568;
  if (_colorGradingParams.w > 0.0f) {
    _576 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
    _593 = (((max(0.0f, (1.0f - _569)) - _569) * _576) + _569);
    _594 = (((max(0.0f, (1.0f - _570)) - _570) * _576) + _570);
    _595 = (((max(0.0f, (1.0f - _571)) - _571) * _576) + _571);
  } else {
    _593 = _569;
    _594 = _570;
    _595 = _571;
  }
  _601 = _userImageAdjust.y + 1.0f;
  _605 = _userImageAdjust.x + 0.5f;
  _606 = ((_593 + -0.5f) * _601) + _605;
  _607 = ((_594 + -0.5f) * _601) + _605;
  _608 = ((_595 + -0.5f) * _601) + _605;
  _638 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _649 = (TEXCOORD.x * 2.0f) + -1.0f;
  _650 = TEXCOORD.y * 2.0f;
  _651 = 1.0f - _650;
  _679 = mad((_projToPrevProj[3].z), 1e-07f, mad((_projToPrevProj[3].y), _651, ((_projToPrevProj[3].x) * _649))) + (_projToPrevProj[3].w);
  _682 = ((mad((_projToPrevProj[0].z), 1e-07f, mad((_projToPrevProj[0].y), _651, ((_projToPrevProj[0].x) * _649))) + (_projToPrevProj[0].w)) / _679) - _649;
  _683 = ((mad((_projToPrevProj[1].z), 1e-07f, mad((_projToPrevProj[1].y), _651, ((_projToPrevProj[1].x) * _649))) + (_projToPrevProj[1].w)) / _679) - _651;
  if (_localToneMappingParams.w > 0.0f) {
    _697 = saturate(1.0f - (sqrt((_683 * _683) + (_682 * _682)) * 2.0f));  // [sem: expr_sat]
  } else {
    _697 = 1.0f;  // [sem: expr_sat]
  }
  _700 = abs(_649);
  _701 = abs(_650 + -1.0f);
  _705 = saturate(1.0f - ((_697 * _postProcessParams.x) * dot(float2(_700, _701), float2(_700, _701))));  // [sem: expr_sat]
  _714 = (!(SV_Position.y < _viewDir.w)) && (!(SV_Position.y >= (_screenSizeAndInvSize.y - _viewDir.w)));
  SV_Target.x = select(_714, (_705 * exp2(log2(saturate(mad(_colorBlind0.z, _608, mad(_colorBlind0.y, _607, (_colorBlind0.x * _606))))) * _638)), 0.0f);
  SV_Target.y = select(_714, (_705 * exp2(log2(saturate(mad(_colorBlind1.z, _608, mad(_colorBlind1.y, _607, (_colorBlind1.x * _606))))) * _638)), 0.0f);
  SV_Target.z = select(_714, (_705 * exp2(log2(saturate(mad(_colorBlind2.z, _608, mad(_colorBlind2.y, _607, (_colorBlind2.x * _606))))) * _638)), 0.0f);
  SV_Target.w = _106;
  return SV_Target;
}
