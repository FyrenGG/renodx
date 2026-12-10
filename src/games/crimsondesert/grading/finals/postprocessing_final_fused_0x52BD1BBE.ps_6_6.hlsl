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
  float _522;
  float _646;
  float _647;
  float _648;
  float _749;
  float _771;
  float _772;
  float _773;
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
  float _241;
  float _242;
  float _243;
  float _245;
  float _246;
  float _247;
  float _248;
  float _249;
  float _250;
  float _251;
  float _254;
  float _258;
  float _261;
  float _262;
  float _263;
  float _264;
  float _265;
  float _266;
  float _267;
  float _268;
  float _296;
  float _297;
  float _298;
  float _300;
  float _301;
  float _302;
  float _303;
  float _337;
  float _338;
  float _339;
  float _340;
  float _350;
  float _351;
  float _352;
  float _353;
  float _354;
  float _355;
  float _389;
  float _393;
  float _394;
  float _395;
  float _396;
  float _397;
  float _431;
  float _432;
  float _433;
  float _434;
  float _444;
  float _445;
  float _446;
  float _447;
  float _448;
  float _449;
  float _483;
  float _484;
  float _485;
  float _486;
  float _487;
  float _488;
  float _495;
  float _496;
  float _497;
  float _499;
  float _511;
  float _513;
  float _523;
  float _524;
  float _525;
  float _559;
  float _560;
  float _561;
  float _562;
  float _572;
  float _573;
  float _574;
  float _575;
  float _576;
  float _577;
  float _615;
  float _617;
  float _621;
  float _622;
  float _623;
  float _624;
  float _626;
  float _629;
  float _649;
  float _650;
  float _654;
  float _658;
  float _659;
  float _660;
  float _661;
  float _663;
  float _664;
  float _665;
  float _667;
  float _668;
  float _669;
  float _671;
  float _672;
  float _673;
  float _686;
  float _691;
  float _702;
  float _703;
  float _704;
  float _706;
  float _707;
  float _708;
  float _710;
  float _711;
  float _712;
  float _714;
  float _715;
  float _716;
  float _718;
  float _719;
  float _720;
  float _732;
  float _735;
  float _736;
  float _737;
  float _738;
  float _752;
  float _753;
  float _757;
  float _762;
  float _766;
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
  _177 = _userImageAdjust.z;
  _178 = (_174 * 0.65f) * _177;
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
  _241 = _toneMapParams1.w;
  _242 = _toneMapParams1.y;
  _243 = _toneMapParams1.x;
  _245 = _toneMapParams0.w;
  _246 = _toneMapParams0.z;
  _247 = _toneMapParams0.y;
  _248 = _toneMapParams0.x;
  _249 = _toneMapParams1.z;
  _250 = _248 * _249;
  _251 = _247 * _246;
  _254 = _245 * _243;
  _258 = _245 * _242;
  _261 = _243 / _242;
  _262 = ((((_250 + _251) * _249) + _254) / (((_250 + _247) * _249) + _258)) - _261;
  _263 = (lerp(_230, _226, _229)) * _241;  // [sem: blended]
  _264 = (lerp(_230, _227, _229)) * _241;  // [sem: blended]
  _265 = (lerp(_230, _228, _229)) * _241;  // [sem: blended]
  _266 = _263 * _248;
  _267 = _264 * _248;
  _268 = _265 * _248;
  _296 = saturate((((((_266 + _251) * _263) + _254) / (((_266 + _247) * _263) + _258)) - _261) / _262);  // [sem: expr_sat]
  _297 = saturate((((((_267 + _251) * _264) + _254) / (((_267 + _247) * _264) + _258)) - _261) / _262);  // [sem: expr_sat]
  _298 = saturate((((((_268 + _251) * _265) + _254) / (((_268 + _247) * _265) + _258)) - _261) / _262);  // [sem: expr_sat]
  _300 = _localToneMappingParams.x;
  _301 = _300 * _170;
  _302 = _300 * _171;
  _303 = _300 * _172;
  _337 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_301 * 1.70505f) - (_302 * 0.62179f)) - (_303 * 0.08326f)))) + _201))) * _205);
  _338 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_302 * 1.1408f) - (_301 * 0.13026f)) - (_303 * 0.01055f)))) + _202))) * _206);
  _339 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_301 * -0.024f) - (_302 * 0.12897f)) + (_303 * 1.15297f)))) + _203))) * _207);
  _340 = dot(float3(_337, _338, _339), float3(0.212671f, 0.71516f, 0.072169f));
  _350 = (lerp(_340, _337, _229)) * _241;  // [sem: blended]
  _351 = (lerp(_340, _338, _229)) * _241;  // [sem: blended]
  _352 = (lerp(_340, _339, _229)) * _241;  // [sem: blended]
  _353 = _350 * _248;
  _354 = _351 * _248;
  _355 = _352 * _248;
  _389 = dot(float3(saturate(saturate((((((_353 + _251) * _350) + _254) / (((_353 + _247) * _350) + _258)) - _261) / _262)), saturate(saturate((((((_354 + _251) * _351) + _254) / (((_354 + _247) * _351) + _258)) - _261) / _262)), saturate(saturate((((((_355 + _251) * _352) + _254) / (((_355 + _247) * _352) + _258)) - _261) / _262))), float3(0.1f, 0.7f, 0.2f));
  _393 = dot(float3(saturate(_296), saturate(_297), saturate(_298)), float3(0.1f, 0.7f, 0.2f));
  _394 = _localToneMappingParams.y;
  _395 = _394 * _170;
  _396 = _394 * _171;
  _397 = _394 * _172;
  _431 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_395 * 1.70505f) - (_396 * 0.62179f)) - (_397 * 0.08326f)))) + _201))) * _205);
  _432 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_396 * 1.1408f) - (_395 * 0.13026f)) - (_397 * 0.01055f)))) + _202))) * _206);
  _433 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_395 * -0.024f) - (_396 * 0.12897f)) + (_397 * 1.15297f)))) + _203))) * _207);
  _434 = dot(float3(_431, _432, _433), float3(0.212671f, 0.71516f, 0.072169f));
  _444 = (lerp(_434, _431, _229)) * _241;  // [sem: blended]
  _445 = (lerp(_434, _432, _229)) * _241;  // [sem: blended]
  _446 = (lerp(_434, _433, _229)) * _241;  // [sem: blended]
  _447 = _444 * _248;
  _448 = _445 * _248;
  _449 = _446 * _248;
  _483 = dot(float3(saturate(saturate((((((_447 + _251) * _444) + _254) / (((_447 + _247) * _444) + _258)) - _261) / _262)), saturate(saturate((((((_448 + _251) * _445) + _254) / (((_448 + _247) * _445) + _258)) - _261) / _262)), saturate(saturate((((((_449 + _251) * _446) + _254) / (((_449 + _247) * _446) + _258)) - _261) / _262))), float3(0.1f, 0.7f, 0.2f));
  _484 = _389 + -0.5f;
  _485 = _393 + -0.5f;
  _486 = _483 + -0.5f;
  _487 = _localToneMappingParams.z;
  _488 = _487 * -0.7213475f;
  _495 = exp2((_484 * _484) * _488);
  _496 = exp2((_485 * _485) * _488);
  _497 = exp2((_486 * _486) * _488);
  _499 = dot(float3(_495, _496, _497), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _511 = dot(float3(max(_296, 0.0f), max(_297, 0.0f), max(_298, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _513 = max(dot(float3(((_495 / _499) * _389), ((_496 / _499) * _393), ((_497 / _499) * _483)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _511;
  if (!(_511 > 0.007f)) {
    _522 = ((((_511 * _511) * 20408.16f) * (_513 + -1.0f)) + 1.0f);
  } else {
    _522 = _513;
  }
  _523 = _522 * _170;
  _524 = _522 * _171;
  _525 = _522 * _172;
  _559 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_523 * 1.70505f) - (_524 * 0.62179f)) - (_525 * 0.08326f)))) + _201))) * _205);
  _560 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_524 * 1.1408f) - (_523 * 0.13026f)) - (_525 * 0.01055f)))) + _202))) * _206);
  _561 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_523 * -0.024f) - (_524 * 0.12897f)) + (_525 * 1.15297f)))) + _203))) * _207);
  _562 = dot(float3(_559, _560, _561), float3(0.212671f, 0.71516f, 0.072169f));
  _572 = (lerp(_562, _559, _229)) * _241;  // [sem: blended]
  _573 = (lerp(_562, _560, _229)) * _241;  // [sem: blended]
  _574 = (lerp(_562, _561, _229)) * _241;  // [sem: blended]
  _575 = _572 * _248;
  _576 = _573 * _248;
  _577 = _574 * _248;
  _615 = _etcParams.w;
  _617 = 1.0f - abs(_615);
  _621 = saturate(_615);  // [sem: _615_sat]
  _622 = (_617 * saturate(max(saturate((((((_575 + _251) * _572) + _254) / (((_575 + _247) * _572) + _258)) - _261) / _262), 0.0f))) + _621;
  _623 = (_617 * saturate(max(saturate((((((_576 + _251) * _573) + _254) / (((_576 + _247) * _573) + _258)) - _261) / _262), 0.0f))) + _621;
  _624 = (_617 * saturate(max(saturate((((((_577 + _251) * _574) + _254) / (((_577 + _247) * _574) + _258)) - _261) / _262), 0.0f))) + _621;
  _626 = _colorGradingParams.w;
  if (_626 > 0.0f) {
    _629 = saturate(_626);  // [sem: _626_sat]
    _646 = (((max(0.0f, (1.0f - _622)) - _622) * _629) + _622);
    _647 = (((max(0.0f, (1.0f - _623)) - _623) * _629) + _623);
    _648 = (((max(0.0f, (1.0f - _624)) - _624) * _629) + _624);
  } else {
    _646 = _622;
    _647 = _623;
    _648 = _624;
  }
  _649 = _userImageAdjust.x;
  _650 = _userImageAdjust.y;
  _654 = _650 + 1.0f;
  _658 = _649 + 0.5f;
  _659 = ((_646 + -0.5f) * _654) + _658;
  _660 = ((_647 + -0.5f) * _654) + _658;
  _661 = ((_648 + -0.5f) * _654) + _658;
  _663 = _colorBlind0.x;
  _664 = _colorBlind0.y;
  _665 = _colorBlind0.z;
  _667 = _colorBlind1.x;
  _668 = _colorBlind1.y;
  _669 = _colorBlind1.z;
  _671 = _colorBlind2.x;
  _672 = _colorBlind2.y;
  _673 = _colorBlind2.z;
  _686 = _userImageAdjust.w;
  _691 = 2.2f / ((min(max(_686, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _702 = (TEXCOORD.x * 2.0f) + -1.0f;
  _703 = TEXCOORD.y * 2.0f;
  _704 = 1.0f - _703;
  _706 = _projToPrevProj[0].x;
  _707 = _projToPrevProj[1].x;
  _708 = _projToPrevProj[3].x;
  _710 = _projToPrevProj[0].y;
  _711 = _projToPrevProj[1].y;
  _712 = _projToPrevProj[3].y;
  _714 = _projToPrevProj[0].z;
  _715 = _projToPrevProj[1].z;
  _716 = _projToPrevProj[3].z;
  _718 = _projToPrevProj[0].w;
  _719 = _projToPrevProj[1].w;
  _720 = _projToPrevProj[3].w;
  _732 = mad(_716, 1e-07f, mad(_712, _704, (_708 * _702))) + _720;
  _735 = ((mad(_714, 1e-07f, mad(_710, _704, (_706 * _702))) + _718) / _732) - _702;
  _736 = ((mad(_715, 1e-07f, mad(_711, _704, (_707 * _702))) + _719) / _732) - _704;
  _737 = _postProcessParams.x;
  _738 = _localToneMappingParams.w;
  if (_738 > 0.0f) {
    _749 = saturate(1.0f - (sqrt((_736 * _736) + (_735 * _735)) * 2.0f));  // [sem: expr_sat]
  } else {
    _749 = 1.0f;  // [sem: expr_sat]
  }
  _752 = abs(_702);
  _753 = abs(_703 + -1.0f);
  _757 = saturate(1.0f - ((_749 * _737) * dot(float2(_752, _753), float2(_752, _753))));  // [sem: expr_sat]
  _762 = _viewDir.w;
  if (!(SV_Position.y < _762)) {
    _766 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_766 - _762))) {
      _771 = (_757 * exp2(log2(saturate(mad(_665, _661, mad(_664, _660, (_663 * _659))))) * _691));
      _772 = (_757 * exp2(log2(saturate(mad(_669, _661, mad(_668, _660, (_667 * _659))))) * _691));
      _773 = (_757 * exp2(log2(saturate(mad(_673, _661, mad(_672, _660, (_671 * _659))))) * _691));
    } else {
      _771 = 0.0f;
      _772 = 0.0f;
      _773 = 0.0f;
    }
  } else {
    _771 = 0.0f;
    _772 = 0.0f;
    _773 = 0.0f;
  }
  SV_Target.x = _771;
  SV_Target.y = _772;
  SV_Target.z = _773;
  SV_Target.w = _105;
  return SV_Target;
}
