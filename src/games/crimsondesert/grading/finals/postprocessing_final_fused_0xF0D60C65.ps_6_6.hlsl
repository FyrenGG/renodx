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
  float _555;
  float _556;
  float _557;
  float _593;
  float _594;
  float _595;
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
  float _177;
  float _178;
  uint _181;
  uint _182;
  float _184;
  float _186;
  float _187;
  float _206;
  float _207;
  float _208;
  float _210;
  float _211;
  float _212;
  float _214;
  float _215;
  float _216;
  float _217;
  float _219;
  float _221;
  float _235;
  float _236;
  float _237;
  float _238;
  float _239;
  float _246;
  float _247;
  float _248;
  float _255;
  float _256;
  float _257;
  float _260;
  float _266;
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
  float _562;
  float _564;
  float _568;
  float _569;
  float _570;
  float _571;
  float _573;
  float _576;
  float _596;
  float _597;
  float _601;
  float _605;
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
  float _633;
  float _638;
  float _649;
  float _650;
  float _651;
  float _653;
  float _654;
  float _655;
  float _657;
  float _658;
  float _659;
  float _661;
  float _662;
  float _663;
  float _665;
  float _666;
  float _667;
  float _679;
  float _682;
  float _683;
  float _684;
  float _686;
  float _700;
  float _701;
  float _705;
  float _710;
  bool _714;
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
  _177 = _screenSizeAndInvSize.x;
  _178 = _screenSizeAndInvSize.y;
  _181 = (uint)(_177 * saturate(_101));
  _182 = (uint)(_178 * saturate(_102));
  _184 = _exposure0.x;
  _186 = _userImageAdjust.z;
  _187 = _186 * _184;
  _206 = _slopeParams.x;
  _207 = _slopeParams.y;
  _208 = _slopeParams.z;
  _210 = _offsetParams.x;
  _211 = _offsetParams.y;
  _212 = _offsetParams.z;
  _214 = _powerParams.x;
  _215 = _powerParams.y;
  _216 = _powerParams.z;
  _217 = _187 * _206;
  _219 = _187 * _207;
  _221 = _187 * _208;
  _235 = exp2(log2(max(0.0f, (_210 + (_217 * max(0.0f, (((_171 * 1.70505f) - (_172 * 0.62179f)) - (_173 * 0.08326f))))))) * _214);
  _236 = exp2(log2(max(0.0f, (_211 + (_219 * max(0.0f, (((_172 * 1.1408f) - (_171 * 0.13026f)) - (_173 * 0.01055f))))))) * _215);
  _237 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_171 * -0.024f) - (_172 * 0.12897f)) + (_173 * 1.15297f)))) + _212))) * _216);
  _238 = _powerParams.w;
  _239 = dot(float3(_235, _236, _237), float3(0.212671f, 0.71516f, 0.072169f));
  _246 = ((_235 - _239) * _238) + _239;
  _247 = ((_236 - _239) * _238) + _239;
  _248 = ((_237 - _239) * _238) + _239;
  _255 = saturate(_246 / (_246 + 1.0f));  // [sem: expr_sat]
  _256 = saturate(_247 / (_247 + 1.0f));  // [sem: expr_sat]
  _257 = saturate(_248 / (_248 + 1.0f));  // [sem: expr_sat]
  _260 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_101, _102));  // [sem: _3__36__0__0__g_depth_sample]
  if (!or((_260.x < 1e-07f), (_260.x == 1.0f))) {
    _266 = _postProcessParams.z;
    _268 = select((_266 >= 1.0f), 1.0f, 0.25f);
    _276 = __3__36__0__0__g_sceneColor.Load(int3(_181, ((int)((uint)((uint)(_182)) + (uint)(-1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _281 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_181)) + (uint)(-1))), _182, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _286 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_181)) + (uint)(1))), _182, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _291 = __3__36__0__0__g_sceneColor.Load(int3(_181, ((int)((uint)((uint)(_182)) + (uint)(1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _328 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_276.x * 1.70505f) - (_276.y * 0.62179f)) - (_276.z * 0.08326f)))) + _210))) * _214);
    _329 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_276.y * 1.1408f) - (_276.x * 0.13026f)) - (_276.z * 0.01055f)))) + _211))) * _215);
    _330 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_276.x * -0.024f) - (_276.y * 0.12897f)) + (_276.z * 1.15297f)))) + _212))) * _216);
    _331 = dot(float3(_328, _329, _330), float3(0.212671f, 0.71516f, 0.072169f));
    _338 = ((_328 - _331) * _238) + _331;
    _339 = ((_329 - _331) * _238) + _331;
    _340 = ((_330 - _331) * _238) + _331;
    _348 = saturate(_339 / (_339 + 1.0f));  // [sem: expr_sat]
    _383 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_281.x * 1.70505f) - (_281.y * 0.62179f)) - (_281.z * 0.08326f)))) + _210))) * _214);
    _384 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_281.y * 1.1408f) - (_281.x * 0.13026f)) - (_281.z * 0.01055f)))) + _211))) * _215);
    _385 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_281.x * -0.024f) - (_281.y * 0.12897f)) + (_281.z * 1.15297f)))) + _212))) * _216);
    _386 = dot(float3(_383, _384, _385), float3(0.212671f, 0.71516f, 0.072169f));
    _393 = ((_383 - _386) * _238) + _386;
    _394 = ((_384 - _386) * _238) + _386;
    _395 = ((_385 - _386) * _238) + _386;
    _403 = saturate(_394 / (_394 + 1.0f));  // [sem: expr_sat]
    _438 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_286.x * 1.70505f) - (_286.y * 0.62179f)) - (_286.z * 0.08326f)))) + _210))) * _214);
    _439 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_286.y * 1.1408f) - (_286.x * 0.13026f)) - (_286.z * 0.01055f)))) + _211))) * _215);
    _440 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_286.x * -0.024f) - (_286.y * 0.12897f)) + (_286.z * 1.15297f)))) + _212))) * _216);
    _441 = dot(float3(_438, _439, _440), float3(0.212671f, 0.71516f, 0.072169f));
    _448 = ((_438 - _441) * _238) + _441;
    _449 = ((_439 - _441) * _238) + _441;
    _450 = ((_440 - _441) * _238) + _441;
    _458 = saturate(_449 / (_449 + 1.0f));  // [sem: expr_sat]
    _493 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_291.x * 1.70505f) - (_291.y * 0.62179f)) - (_291.z * 0.08326f)))) + _210))) * _214);
    _494 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_291.y * 1.1408f) - (_291.x * 0.13026f)) - (_291.z * 0.01055f)))) + _211))) * _215);
    _495 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_291.x * -0.024f) - (_291.y * 0.12897f)) + (_291.z * 1.15297f)))) + _212))) * _216);
    _496 = dot(float3(_493, _494, _495), float3(0.212671f, 0.71516f, 0.072169f));
    _503 = ((_493 - _496) * _238) + _496;
    _504 = ((_494 - _496) * _238) + _496;
    _505 = ((_495 - _496) * _238) + _496;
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
  _562 = _etcParams.w;
  _564 = 1.0f - abs(_562);
  _568 = saturate(_562);  // [sem: _562_sat]
  _569 = (_564 * saturate(_555)) + _568;
  _570 = (_564 * saturate(_556)) + _568;
  _571 = (_564 * saturate(_557)) + _568;
  _573 = _colorGradingParams.w;
  if (_573 > 0.0f) {
    _576 = saturate(_573);  // [sem: _573_sat]
    _593 = (((max(0.0f, (1.0f - _569)) - _569) * _576) + _569);
    _594 = (((max(0.0f, (1.0f - _570)) - _570) * _576) + _570);
    _595 = (((max(0.0f, (1.0f - _571)) - _571) * _576) + _571);
  } else {
    _593 = _569;
    _594 = _570;
    _595 = _571;
  }
  _596 = _userImageAdjust.x;
  _597 = _userImageAdjust.y;
  _601 = _597 + 1.0f;
  _605 = _596 + 0.5f;
  _606 = ((_593 + -0.5f) * _601) + _605;
  _607 = ((_594 + -0.5f) * _601) + _605;
  _608 = ((_595 + -0.5f) * _601) + _605;
  _610 = _colorBlind0.x;
  _611 = _colorBlind0.y;
  _612 = _colorBlind0.z;
  _614 = _colorBlind1.x;
  _615 = _colorBlind1.y;
  _616 = _colorBlind1.z;
  _618 = _colorBlind2.x;
  _619 = _colorBlind2.y;
  _620 = _colorBlind2.z;
  _633 = _userImageAdjust.w;
  _638 = 2.2f / ((min(max(_633, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _649 = (TEXCOORD.x * 2.0f) + -1.0f;
  _650 = TEXCOORD.y * 2.0f;
  _651 = 1.0f - _650;
  _653 = _projToPrevProj[0].x;
  _654 = _projToPrevProj[1].x;
  _655 = _projToPrevProj[3].x;
  _657 = _projToPrevProj[0].y;
  _658 = _projToPrevProj[1].y;
  _659 = _projToPrevProj[3].y;
  _661 = _projToPrevProj[0].z;
  _662 = _projToPrevProj[1].z;
  _663 = _projToPrevProj[3].z;
  _665 = _projToPrevProj[0].w;
  _666 = _projToPrevProj[1].w;
  _667 = _projToPrevProj[3].w;
  _679 = mad(_663, 1e-07f, mad(_659, _651, (_655 * _649))) + _667;
  _682 = ((mad(_661, 1e-07f, mad(_657, _651, (_653 * _649))) + _665) / _679) - _649;
  _683 = ((mad(_662, 1e-07f, mad(_658, _651, (_654 * _649))) + _666) / _679) - _651;
  _684 = _postProcessParams.x;
  _686 = _localToneMappingParams.w;
  if (_686 > 0.0f) {
    _697 = saturate(1.0f - (sqrt((_683 * _683) + (_682 * _682)) * 2.0f));  // [sem: expr_sat]
  } else {
    _697 = 1.0f;  // [sem: expr_sat]
  }
  _700 = abs(_649);
  _701 = abs(_650 + -1.0f);
  _705 = saturate(1.0f - ((_697 * _684) * dot(float2(_700, _701), float2(_700, _701))));  // [sem: expr_sat]
  _710 = _viewDir.w;
  _714 = and((!(SV_Position.y < _710)), (!(SV_Position.y >= (_178 - _710))));
  SV_Target.x = select(_714, (_705 * exp2(log2(saturate(mad(_612, _608, mad(_611, _607, (_610 * _606))))) * _638)), 0.0f);
  SV_Target.y = select(_714, (_705 * exp2(log2(saturate(mad(_616, _608, mad(_615, _607, (_614 * _606))))) * _638)), 0.0f);
  SV_Target.z = select(_714, (_705 * exp2(log2(saturate(mad(_620, _608, mad(_619, _607, (_618 * _606))))) * _638)), 0.0f);
  SV_Target.w = _106;
  return SV_Target;
}
