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
  float _672;
  float _857;
  float _858;
  float _859;
  float _961;
  float _983;
  float _984;
  float _985;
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
  float _175;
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
  float _242;
  float _244;
  float _245;
  float _246;
  float _247;
  float _250;
  float _254;
  float _258;
  float _259;
  float _260;
  float _261;
  float _262;
  float _263;
  float _271;
  float _273;
  float _275;
  float _279;
  float _283;
  float _284;
  float _285;
  float _304;
  float _306;
  float _308;
  float _310;
  float _344;
  float _345;
  float _346;
  float _348;
  float _349;
  float _350;
  float _351;
  float _385;
  float _386;
  float _387;
  float _388;
  float _395;
  float _396;
  float _397;
  float _398;
  float _399;
  float _400;
  float _401;
  float _402;
  float _403;
  float _411;
  float _413;
  float _415;
  float _422;
  float _423;
  float _424;
  float _443;
  float _445;
  float _447;
  float _488;
  float _492;
  float _493;
  float _494;
  float _495;
  float _496;
  float _530;
  float _531;
  float _532;
  float _533;
  float _540;
  float _541;
  float _542;
  float _543;
  float _544;
  float _545;
  float _546;
  float _547;
  float _548;
  float _556;
  float _558;
  float _560;
  float _567;
  float _568;
  float _569;
  float _588;
  float _590;
  float _592;
  float _633;
  float _634;
  float _635;
  float _636;
  float _637;
  float _638;
  float _645;
  float _646;
  float _647;
  float _649;
  float _661;
  float _663;
  float _673;
  float _674;
  float _675;
  float _677;
  float _678;
  float _701;
  float _702;
  float _703;
  float _719;
  float _720;
  float _721;
  float _722;
  float _729;
  float _730;
  float _731;
  float _732;
  float _733;
  float _734;
  float _735;
  float _736;
  float _737;
  float _745;
  float _747;
  float _749;
  float _756;
  float _757;
  float _758;
  float _777;
  float _779;
  float _781;
  float _826;
  float _828;
  float _832;
  float _833;
  float _834;
  float _835;
  float _837;
  float _840;
  float _860;
  float _861;
  float _865;
  float _869;
  float _870;
  float _871;
  float _872;
  float _874;
  float _875;
  float _876;
  float _878;
  float _879;
  float _880;
  float _882;
  float _883;
  float _884;
  float _897;
  float _902;
  float _913;
  float _914;
  float _915;
  float _917;
  float _918;
  float _919;
  float _921;
  float _922;
  float _923;
  float _925;
  float _926;
  float _927;
  float _929;
  float _930;
  float _931;
  float _943;
  float _946;
  float _947;
  float _949;
  float _950;
  float _964;
  float _965;
  float _969;
  float _974;
  float _978;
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
  _175 = _174 * 0.65f;
  _177 = _userImageAdjust.z;
  _178 = _175 * _177;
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
  _241 = _toneMapParams1.y;
  _242 = _toneMapParams1.x;
  _244 = _toneMapParams0.w;
  _245 = _toneMapParams0.z;
  _246 = _toneMapParams0.y;
  _247 = _toneMapParams0.x;
  _250 = ((_247 - _245) * _244) / _246;
  _254 = (_247 - _245) - (_250 * _246);
  _258 = _237 / _245;
  _259 = _238 / _245;
  _260 = _239 / _245;
  _261 = saturate(_258);  // [sem: _258_sat]
  _262 = saturate(_259);  // [sem: _259_sat]
  _263 = saturate(_260);  // [sem: _260_sat]
  _271 = (_261 * _261) * (3.0f - (_261 * 2.0f));
  _273 = (_262 * _262) * (3.0f - (_262 * 2.0f));
  _275 = (_263 * _263) * (3.0f - (_263 * 2.0f));
  _279 = _250 + _245;
  _283 = select((_237 < _279), 0.0f, 1.0f);
  _284 = select((_238 < _279), 0.0f, 1.0f);
  _285 = select((_239 < _279), 0.0f, 1.0f);
  _304 = _237 - _245;
  _306 = _238 - _245;
  _308 = _239 - _245;
  _310 = ((-0.0f - ((_247 * _246) / _254)) / _247) * 1.442695f;
  // [sem: expr_sat]
  _344 = saturate((((((pow(_258, _242)) * _245) + _241) * (1.0f - _271)) + ((_271 - _283) * ((_304 * _246) + _245))) + ((_247 - (exp2(_310 * (_304 - _250)) * _254)) * _283));
  // [sem: expr_sat]
  _345 = saturate((((((pow(_259, _242)) * _245) + _241) * (1.0f - _273)) + ((_273 - _284) * ((_306 * _246) + _245))) + ((_247 - (exp2(_310 * (_306 - _250)) * _254)) * _284));
  // [sem: expr_sat]
  _346 = saturate((((((pow(_260, _242)) * _245) + _241) * (1.0f - _275)) + ((_275 - _285) * ((_308 * _246) + _245))) + ((_247 - (exp2(_310 * (_308 - _250)) * _254)) * _285));
  _348 = _localToneMappingParams.x;
  _349 = _348 * _170;
  _350 = _348 * _171;
  _351 = _348 * _172;
  _385 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_349 * 1.70505f) - (_350 * 0.62179f)) - (_351 * 0.08326f)))) + _201))) * _205);
  _386 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_350 * 1.1408f) - (_349 * 0.13026f)) - (_351 * 0.01055f)))) + _202))) * _206);
  _387 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_349 * -0.024f) - (_350 * 0.12897f)) + (_351 * 1.15297f)))) + _203))) * _207);
  _388 = dot(float3(_385, _386, _387), float3(0.212671f, 0.71516f, 0.072169f));
  _395 = ((_385 - _388) * _229) + _388;
  _396 = ((_386 - _388) * _229) + _388;
  _397 = ((_387 - _388) * _229) + _388;
  _398 = _395 / _245;
  _399 = _396 / _245;
  _400 = _397 / _245;
  _401 = saturate(_398);  // [sem: _398_sat]
  _402 = saturate(_399);  // [sem: _399_sat]
  _403 = saturate(_400);  // [sem: _400_sat]
  _411 = (_401 * _401) * (3.0f - (_401 * 2.0f));
  _413 = (_402 * _402) * (3.0f - (_402 * 2.0f));
  _415 = (_403 * _403) * (3.0f - (_403 * 2.0f));
  _422 = select((_395 < _279), 0.0f, 1.0f);
  _423 = select((_396 < _279), 0.0f, 1.0f);
  _424 = select((_397 < _279), 0.0f, 1.0f);
  _443 = _395 - _245;
  _445 = _396 - _245;
  _447 = _397 - _245;
  _488 = dot(float3(saturate(saturate((((((pow(_398, _242)) * _245) + _241) * (1.0f - _411)) + ((_411 - _422) * ((_443 * _246) + _245))) + ((_247 - (exp2(_310 * (_443 - _250)) * _254)) * _422))), saturate(saturate((((((pow(_399, _242)) * _245) + _241) * (1.0f - _413)) + ((_413 - _423) * ((_445 * _246) + _245))) + ((_247 - (exp2(_310 * (_445 - _250)) * _254)) * _423))), saturate(saturate((((((pow(_400, _242)) * _245) + _241) * (1.0f - _415)) + ((_415 - _424) * ((_447 * _246) + _245))) + ((_247 - (exp2(_310 * (_447 - _250)) * _254)) * _424)))), float3(0.1f, 0.7f, 0.2f));
  _492 = dot(float3(saturate(_344), saturate(_345), saturate(_346)), float3(0.1f, 0.7f, 0.2f));
  _493 = _localToneMappingParams.y;
  _494 = _493 * _170;
  _495 = _493 * _171;
  _496 = _493 * _172;
  _530 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_494 * 1.70505f) - (_495 * 0.62179f)) - (_496 * 0.08326f)))) + _201))) * _205);
  _531 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_495 * 1.1408f) - (_494 * 0.13026f)) - (_496 * 0.01055f)))) + _202))) * _206);
  _532 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_494 * -0.024f) - (_495 * 0.12897f)) + (_496 * 1.15297f)))) + _203))) * _207);
  _533 = dot(float3(_530, _531, _532), float3(0.212671f, 0.71516f, 0.072169f));
  _540 = ((_530 - _533) * _229) + _533;
  _541 = ((_531 - _533) * _229) + _533;
  _542 = ((_532 - _533) * _229) + _533;
  _543 = _540 / _245;
  _544 = _541 / _245;
  _545 = _542 / _245;
  _546 = saturate(_543);  // [sem: _543_sat]
  _547 = saturate(_544);  // [sem: _544_sat]
  _548 = saturate(_545);  // [sem: _545_sat]
  _556 = (_546 * _546) * (3.0f - (_546 * 2.0f));
  _558 = (_547 * _547) * (3.0f - (_547 * 2.0f));
  _560 = (_548 * _548) * (3.0f - (_548 * 2.0f));
  _567 = select((_540 < _279), 0.0f, 1.0f);
  _568 = select((_541 < _279), 0.0f, 1.0f);
  _569 = select((_542 < _279), 0.0f, 1.0f);
  _588 = _540 - _245;
  _590 = _541 - _245;
  _592 = _542 - _245;
  _633 = dot(float3(saturate(saturate((((((pow(_543, _242)) * _245) + _241) * (1.0f - _556)) + ((_556 - _567) * ((_588 * _246) + _245))) + ((_247 - (exp2(_310 * (_588 - _250)) * _254)) * _567))), saturate(saturate((((((pow(_544, _242)) * _245) + _241) * (1.0f - _558)) + ((_558 - _568) * ((_590 * _246) + _245))) + ((_247 - (exp2(_310 * (_590 - _250)) * _254)) * _568))), saturate(saturate((((((pow(_545, _242)) * _245) + _241) * (1.0f - _560)) + ((_560 - _569) * ((_592 * _246) + _245))) + ((_247 - (exp2(_310 * (_592 - _250)) * _254)) * _569)))), float3(0.1f, 0.7f, 0.2f));
  _634 = _488 + -0.5f;
  _635 = _492 + -0.5f;
  _636 = _633 + -0.5f;
  _637 = _localToneMappingParams.z;
  _638 = _637 * -0.7213475f;
  _645 = exp2((_634 * _634) * _638);
  _646 = exp2((_635 * _635) * _638);
  _647 = exp2((_636 * _636) * _638);
  _649 = dot(float3(_645, _646, _647), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _661 = dot(float3(max(_344, 0.0f), max(_345, 0.0f), max(_346, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _663 = max(dot(float3(((_645 / _649) * _488), ((_646 / _649) * _492), ((_647 / _649) * _633)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _661;
  if (!(_661 > 0.007f)) {
    _672 = ((((_661 * _661) * 20408.16f) * (_663 + -1.0f)) + 1.0f);
  } else {
    _672 = _663;
  }
  _673 = _672 * _170;
  _674 = _672 * _171;
  _675 = _672 * _172;
  _677 = _userImageAdjust.z;
  _678 = _677 * _175;
  _701 = _slopeParams.x;
  _702 = _slopeParams.y;
  _703 = _slopeParams.z;
  _719 = exp2(log2(max(0.0f, (((_678 * max(0.0f, (((_673 * 1.70505f) - (_674 * 0.62179f)) - (_675 * 0.08326f)))) * _701) + _201))) * _205);
  _720 = exp2(log2(max(0.0f, (((max(0.0f, (((_674 * 1.1408f) - (_673 * 0.13026f)) - (_675 * 0.01055f))) * _678) * _702) + _202))) * _206);
  _721 = exp2(log2(max(0.0f, (((max(0.0f, (((_673 * -0.024f) - (_674 * 0.12897f)) + (_675 * 1.15297f))) * _678) * _703) + _203))) * _207);
  _722 = dot(float3(_719, _720, _721), float3(0.212671f, 0.71516f, 0.072169f));
  _729 = ((_719 - _722) * _229) + _722;
  _730 = ((_720 - _722) * _229) + _722;
  _731 = ((_721 - _722) * _229) + _722;
  _732 = _729 / _245;
  _733 = _730 / _245;
  _734 = _731 / _245;
  _735 = saturate(_732);  // [sem: _732_sat]
  _736 = saturate(_733);  // [sem: _733_sat]
  _737 = saturate(_734);  // [sem: _734_sat]
  _745 = (_735 * _735) * (3.0f - (_735 * 2.0f));
  _747 = (_736 * _736) * (3.0f - (_736 * 2.0f));
  _749 = (_737 * _737) * (3.0f - (_737 * 2.0f));
  _756 = select((_729 < _279), 0.0f, 1.0f);
  _757 = select((_730 < _279), 0.0f, 1.0f);
  _758 = select((_731 < _279), 0.0f, 1.0f);
  _777 = _729 - _245;
  _779 = _730 - _245;
  _781 = _731 - _245;
  _826 = _etcParams.w;
  _828 = 1.0f - abs(_826);
  _832 = saturate(_826);  // [sem: _826_sat]
  _833 = (_828 * saturate(max(saturate((((((pow(_732, _242)) * _245) + _241) * (1.0f - _745)) + ((_745 - _756) * ((_777 * _246) + _245))) + ((_247 - (exp2(_310 * (_777 - _250)) * _254)) * _756)), 0.0f))) + _832;
  _834 = (_828 * saturate(max(saturate((((((pow(_733, _242)) * _245) + _241) * (1.0f - _747)) + ((_747 - _757) * ((_779 * _246) + _245))) + ((_247 - (exp2(_310 * (_779 - _250)) * _254)) * _757)), 0.0f))) + _832;
  _835 = (_828 * saturate(max(saturate((((((pow(_734, _242)) * _245) + _241) * (1.0f - _749)) + ((_749 - _758) * ((_781 * _246) + _245))) + ((_247 - (exp2(_310 * (_781 - _250)) * _254)) * _758)), 0.0f))) + _832;
  _837 = _colorGradingParams.w;
  if (_837 > 0.0f) {
    _840 = saturate(_837);  // [sem: _837_sat]
    _857 = (((max(0.0f, (1.0f - _833)) - _833) * _840) + _833);
    _858 = (((max(0.0f, (1.0f - _834)) - _834) * _840) + _834);
    _859 = (((max(0.0f, (1.0f - _835)) - _835) * _840) + _835);
  } else {
    _857 = _833;
    _858 = _834;
    _859 = _835;
  }
  _860 = _userImageAdjust.x;
  _861 = _userImageAdjust.y;
  _865 = _861 + 1.0f;
  _869 = _860 + 0.5f;
  _870 = ((_857 + -0.5f) * _865) + _869;
  _871 = ((_858 + -0.5f) * _865) + _869;
  _872 = ((_859 + -0.5f) * _865) + _869;
  _874 = _colorBlind0.x;
  _875 = _colorBlind0.y;
  _876 = _colorBlind0.z;
  _878 = _colorBlind1.x;
  _879 = _colorBlind1.y;
  _880 = _colorBlind1.z;
  _882 = _colorBlind2.x;
  _883 = _colorBlind2.y;
  _884 = _colorBlind2.z;
  _897 = _userImageAdjust.w;
  _902 = 2.2f / ((min(max(_897, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _913 = (TEXCOORD.x * 2.0f) + -1.0f;
  _914 = TEXCOORD.y * 2.0f;
  _915 = 1.0f - _914;
  _917 = _projToPrevProj[0].x;
  _918 = _projToPrevProj[1].x;
  _919 = _projToPrevProj[3].x;
  _921 = _projToPrevProj[0].y;
  _922 = _projToPrevProj[1].y;
  _923 = _projToPrevProj[3].y;
  _925 = _projToPrevProj[0].z;
  _926 = _projToPrevProj[1].z;
  _927 = _projToPrevProj[3].z;
  _929 = _projToPrevProj[0].w;
  _930 = _projToPrevProj[1].w;
  _931 = _projToPrevProj[3].w;
  _943 = mad(_927, 1e-07f, mad(_923, _915, (_919 * _913))) + _931;
  _946 = ((mad(_925, 1e-07f, mad(_921, _915, (_917 * _913))) + _929) / _943) - _913;
  _947 = ((mad(_926, 1e-07f, mad(_922, _915, (_918 * _913))) + _930) / _943) - _915;
  _949 = _postProcessParams.x;
  _950 = _localToneMappingParams.w;
  if (_950 > 0.0f) {
    _961 = saturate(1.0f - (sqrt((_947 * _947) + (_946 * _946)) * 2.0f));  // [sem: expr_sat]
  } else {
    _961 = 1.0f;  // [sem: expr_sat]
  }
  _964 = abs(_913);
  _965 = abs(_914 + -1.0f);
  _969 = saturate(1.0f - ((_961 * _949) * dot(float2(_964, _965), float2(_964, _965))));  // [sem: expr_sat]
  _974 = _viewDir.w;
  if (!(SV_Position.y < _974)) {
    _978 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_978 - _974))) {
      _983 = (_969 * exp2(log2(saturate(mad(_876, _872, mad(_875, _871, (_874 * _870))))) * _902));
      _984 = (_969 * exp2(log2(saturate(mad(_880, _872, mad(_879, _871, (_878 * _870))))) * _902));
      _985 = (_969 * exp2(log2(saturate(mad(_884, _872, mad(_883, _871, (_882 * _870))))) * _902));
    } else {
      _983 = 0.0f;
      _984 = 0.0f;
      _985 = 0.0f;
    }
  } else {
    _983 = 0.0f;
    _984 = 0.0f;
    _985 = 0.0f;
  }
  SV_Target.x = _983;
  SV_Target.y = _984;
  SV_Target.z = _985;
  SV_Target.w = _105;
  return SV_Target;
}
