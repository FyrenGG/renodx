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
  float _523;
  float _720;
  float _721;
  float _722;
  float _758;
  float _759;
  float _760;
  float _861;
  float _883;
  float _884;
  float _885;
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
  float _179;
  float _209;
  float _211;
  float _213;
  float _227;
  float _228;
  float _229;
  float _231;
  float _251;
  float _252;
  float _255;
  float _259;
  float _262;
  float _263;
  float _264;
  float _265;
  float _266;
  float _267;
  float _268;
  float _269;
  float _297;
  float _298;
  float _299;
  float _302;
  float _303;
  float _304;
  float _338;
  float _339;
  float _340;
  float _341;
  float _351;
  float _352;
  float _353;
  float _354;
  float _355;
  float _356;
  float _390;
  float _394;
  float _396;
  float _397;
  float _398;
  float _432;
  float _433;
  float _434;
  float _435;
  float _445;
  float _446;
  float _447;
  float _448;
  float _449;
  float _450;
  float _484;
  float _485;
  float _486;
  float _487;
  float _489;
  float _496;
  float _497;
  float _498;
  float _500;
  float _512;
  float _514;
  float _524;
  float _525;
  float _526;
  float _560;
  float _561;
  float _562;
  float _563;
  float _573;
  float _574;
  float _575;
  float _576;
  float _577;
  float _578;
  float _609;
  float _610;
  float _611;
  float _614;
  float _622;
  float _637;
  float _638;
  float _639;
  float _640;
  float _650;
  float _651;
  float _652;
  float _653;
  float _654;
  float _655;
  float _684;
  float _693;
  float _700;
  float _703;
  float _729;
  float _733;
  float _734;
  float _735;
  float _736;
  float _741;
  float _766;
  float _770;
  float _771;
  float _772;
  float _773;
  float _803;
  float _814;
  float _815;
  float _816;
  float _844;
  float _847;
  float _848;
  float _864;
  float _865;
  float _869;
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
  _179 = (_exposure0.x * 0.65f) * _userImageAdjust.z;
  _209 = _179 * _slopeParams.x;
  _211 = _179 * _slopeParams.y;
  _213 = _179 * _slopeParams.z;
  _227 = exp2(log2(max(0.0f, (_offsetParams.x + (_209 * max(0.0f, (((_171 * 1.70505f) - (_172 * 0.62179f)) - (_173 * 0.08326f))))))) * _powerParams.x);
  _228 = exp2(log2(max(0.0f, (_offsetParams.y + (_211 * max(0.0f, (((_172 * 1.1408f) - (_171 * 0.13026f)) - (_173 * 0.01055f))))))) * _powerParams.y);
  _229 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_171 * -0.024f) - (_172 * 0.12897f)) + (_173 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _231 = dot(float3(_227, _228, _229), float3(0.212671f, 0.71516f, 0.072169f));
  _251 = _toneMapParams0.x * _toneMapParams1.z;
  _252 = _toneMapParams0.y * _toneMapParams0.z;
  _255 = _toneMapParams0.w * _toneMapParams1.x;
  _259 = _toneMapParams0.w * _toneMapParams1.y;
  _262 = _toneMapParams1.x / _toneMapParams1.y;
  _263 = ((((_251 + _252) * _toneMapParams1.z) + _255) / (((_251 + _toneMapParams0.y) * _toneMapParams1.z) + _259)) - _262;
  _264 = (lerp(_231, _227, _powerParams.w)) * _toneMapParams1.w;  // [sem: blended]
  _265 = (lerp(_231, _228, _powerParams.w)) * _toneMapParams1.w;  // [sem: blended]
  _266 = (lerp(_231, _229, _powerParams.w)) * _toneMapParams1.w;  // [sem: blended]
  _267 = _264 * _toneMapParams0.x;
  _268 = _265 * _toneMapParams0.x;
  _269 = _266 * _toneMapParams0.x;
  _297 = saturate((((((_267 + _252) * _264) + _255) / (((_267 + _toneMapParams0.y) * _264) + _259)) - _262) / _263);  // [sem: expr_sat]
  _298 = saturate((((((_268 + _252) * _265) + _255) / (((_268 + _toneMapParams0.y) * _265) + _259)) - _262) / _263);  // [sem: expr_sat]
  _299 = saturate((((((_269 + _252) * _266) + _255) / (((_269 + _toneMapParams0.y) * _266) + _259)) - _262) / _263);  // [sem: expr_sat]
  _302 = _localToneMappingParams.x * _171;
  _303 = _localToneMappingParams.x * _172;
  _304 = _localToneMappingParams.x * _173;
  _338 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_302 * 1.70505f) - (_303 * 0.62179f)) - (_304 * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
  _339 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_303 * 1.1408f) - (_302 * 0.13026f)) - (_304 * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
  _340 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_302 * -0.024f) - (_303 * 0.12897f)) + (_304 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _341 = dot(float3(_338, _339, _340), float3(0.212671f, 0.71516f, 0.072169f));
  _351 = (lerp(_341, _338, _powerParams.w)) * _toneMapParams1.w;  // [sem: blended]
  _352 = (lerp(_341, _339, _powerParams.w)) * _toneMapParams1.w;  // [sem: blended]
  _353 = (lerp(_341, _340, _powerParams.w)) * _toneMapParams1.w;  // [sem: blended]
  _354 = _351 * _toneMapParams0.x;
  _355 = _352 * _toneMapParams0.x;
  _356 = _353 * _toneMapParams0.x;
  _390 = dot(float3(saturate(saturate((((((_354 + _252) * _351) + _255) / (((_354 + _toneMapParams0.y) * _351) + _259)) - _262) / _263)), saturate(saturate((((((_355 + _252) * _352) + _255) / (((_355 + _toneMapParams0.y) * _352) + _259)) - _262) / _263)), saturate(saturate((((((_356 + _252) * _353) + _255) / (((_356 + _toneMapParams0.y) * _353) + _259)) - _262) / _263))), float3(0.1f, 0.7f, 0.2f));
  _394 = dot(float3(saturate(_297), saturate(_298), saturate(_299)), float3(0.1f, 0.7f, 0.2f));
  _396 = _localToneMappingParams.y * _171;
  _397 = _localToneMappingParams.y * _172;
  _398 = _localToneMappingParams.y * _173;
  _432 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_396 * 1.70505f) - (_397 * 0.62179f)) - (_398 * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
  _433 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_397 * 1.1408f) - (_396 * 0.13026f)) - (_398 * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
  _434 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_396 * -0.024f) - (_397 * 0.12897f)) + (_398 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _435 = dot(float3(_432, _433, _434), float3(0.212671f, 0.71516f, 0.072169f));
  _445 = (lerp(_435, _432, _powerParams.w)) * _toneMapParams1.w;  // [sem: blended]
  _446 = (lerp(_435, _433, _powerParams.w)) * _toneMapParams1.w;  // [sem: blended]
  _447 = (lerp(_435, _434, _powerParams.w)) * _toneMapParams1.w;  // [sem: blended]
  _448 = _445 * _toneMapParams0.x;
  _449 = _446 * _toneMapParams0.x;
  _450 = _447 * _toneMapParams0.x;
  _484 = dot(float3(saturate(saturate((((((_448 + _252) * _445) + _255) / (((_448 + _toneMapParams0.y) * _445) + _259)) - _262) / _263)), saturate(saturate((((((_449 + _252) * _446) + _255) / (((_449 + _toneMapParams0.y) * _446) + _259)) - _262) / _263)), saturate(saturate((((((_450 + _252) * _447) + _255) / (((_450 + _toneMapParams0.y) * _447) + _259)) - _262) / _263))), float3(0.1f, 0.7f, 0.2f));
  _485 = _390 + -0.5f;
  _486 = _394 + -0.5f;
  _487 = _484 + -0.5f;
  _489 = _localToneMappingParams.z * -0.7213475f;
  _496 = exp2((_485 * _485) * _489);
  _497 = exp2((_486 * _486) * _489);
  _498 = exp2((_487 * _487) * _489);
  _500 = dot(float3(_496, _497, _498), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _512 = dot(float3(max(_297, 0.0f), max(_298, 0.0f), max(_299, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _514 = max(dot(float3(((_496 / _500) * _390), ((_497 / _500) * _394), ((_498 / _500) * _484)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _512;
  if (!(_512 > 0.007f)) {
    _523 = ((((_512 * _512) * 20408.16f) * (_514 + -1.0f)) + 1.0f);
  } else {
    _523 = _514;
  }
  _524 = _523 * _171;
  _525 = _523 * _172;
  _526 = _523 * _173;
  _560 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_524 * 1.70505f) - (_525 * 0.62179f)) - (_526 * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
  _561 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_525 * 1.1408f) - (_524 * 0.13026f)) - (_526 * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
  _562 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_524 * -0.024f) - (_525 * 0.12897f)) + (_526 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _563 = dot(float3(_560, _561, _562), float3(0.212671f, 0.71516f, 0.072169f));
  _573 = (lerp(_563, _560, _powerParams.w)) * _toneMapParams1.w;  // [sem: blended]
  _574 = (lerp(_563, _561, _powerParams.w)) * _toneMapParams1.w;  // [sem: blended]
  _575 = (lerp(_563, _562, _powerParams.w)) * _toneMapParams1.w;  // [sem: blended]
  _576 = _573 * _toneMapParams0.x;
  _577 = _574 * _toneMapParams0.x;
  _578 = _575 * _toneMapParams0.x;
  _609 = max(saturate((((((_576 + _252) * _573) + _255) / (((_576 + _toneMapParams0.y) * _573) + _259)) - _262) / _263), 0.0f);
  _610 = max(saturate((((((_577 + _252) * _574) + _255) / (((_577 + _toneMapParams0.y) * _574) + _259)) - _262) / _263), 0.0f);
  _611 = max(saturate((((((_578 + _252) * _575) + _255) / (((_578 + _toneMapParams0.y) * _575) + _259)) - _262) / _263), 0.0f);
  _614 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_101, _102));  // [sem: _3__36__0__0__g_depth_sample]
  if (!((_614.x < 1e-07f) || (_614.x == 1.0f))) {
    _622 = select((_postProcessParams.z >= 1.0f), 1.0f, 0.25f);
    _637 = exp2(log2(max(0.0f, _offsetParams.x)) * _powerParams.x);
    _638 = exp2(log2(max(0.0f, _offsetParams.y)) * _powerParams.y);
    _639 = exp2(log2(max(0.0f, _offsetParams.z)) * _powerParams.z);
    _640 = dot(float3(_637, _638, _639), float3(0.212671f, 0.71516f, 0.072169f));
    _650 = (lerp(_640, _637, _powerParams.w)) * _toneMapParams1.w;  // [sem: blended]
    _651 = (lerp(_640, _638, _powerParams.w)) * _toneMapParams1.w;  // [sem: blended]
    _652 = (lerp(_640, _639, _powerParams.w)) * _toneMapParams1.w;  // [sem: blended]
    _653 = _650 * _toneMapParams0.x;
    _654 = _651 * _toneMapParams0.x;
    _655 = _652 * _toneMapParams0.x;
    _684 = saturate((((((_654 + _252) * _651) + _255) / (((_654 + _toneMapParams0.y) * _651) + _259)) - _262) / _263);  // [sem: expr_sat]
    _693 = max(max(_610, _684), max(max(_684, _684), _684));
    _700 = sqrt(saturate(min(min(min(_610, _684), min(min(_684, _684), _684)), (1.0f - _693)) * (1.0f / _693))) * (-1.0f / (((1.0f - _622) * 8.0f) + (_622 * 5.0f)));
    _703 = 1.0f / ((_700 * 4.0f) + 1.0f);
    // [sem: expr_sat]
    _720 = saturate((((saturate((((((_653 + _252) * _650) + _255) / (((_653 + _toneMapParams0.y) * _650) + _259)) - _262) / _263) * 4.0f) * _700) + _609) * _703);
    _721 = saturate((((_684 * 4.0f) * _700) + _610) * _703);  // [sem: expr_sat]
    // [sem: expr_sat]
    _722 = saturate((((saturate((((((_655 + _252) * _652) + _255) / (((_655 + _toneMapParams0.y) * _652) + _259)) - _262) / _263) * 4.0f) * _700) + _611) * _703);
  } else {
    _720 = _609;  // [sem: expr_sat]
    _721 = _610;  // [sem: expr_sat]
    _722 = _611;  // [sem: expr_sat]
  }
  _729 = 1.0f - abs(_etcParams.w);
  _733 = saturate(_etcParams.w);  // [sem: expr_sat]
  _734 = (_729 * saturate(_720)) + _733;
  _735 = (_729 * saturate(_721)) + _733;
  _736 = (_729 * saturate(_722)) + _733;
  if (_colorGradingParams.w > 0.0f) {
    _741 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
    _758 = (((max(0.0f, (1.0f - _734)) - _734) * _741) + _734);
    _759 = (((max(0.0f, (1.0f - _735)) - _735) * _741) + _735);
    _760 = (((max(0.0f, (1.0f - _736)) - _736) * _741) + _736);
  } else {
    _758 = _734;
    _759 = _735;
    _760 = _736;
  }
  _766 = _userImageAdjust.y + 1.0f;
  _770 = _userImageAdjust.x + 0.5f;
  _771 = ((_758 + -0.5f) * _766) + _770;
  _772 = ((_759 + -0.5f) * _766) + _770;
  _773 = ((_760 + -0.5f) * _766) + _770;
  _803 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _814 = (TEXCOORD.x * 2.0f) + -1.0f;
  _815 = TEXCOORD.y * 2.0f;
  _816 = 1.0f - _815;
  _844 = mad((_projToPrevProj[3].z), 1e-07f, mad((_projToPrevProj[3].y), _816, ((_projToPrevProj[3].x) * _814))) + (_projToPrevProj[3].w);
  _847 = ((mad((_projToPrevProj[0].z), 1e-07f, mad((_projToPrevProj[0].y), _816, ((_projToPrevProj[0].x) * _814))) + (_projToPrevProj[0].w)) / _844) - _814;
  _848 = ((mad((_projToPrevProj[1].z), 1e-07f, mad((_projToPrevProj[1].y), _816, ((_projToPrevProj[1].x) * _814))) + (_projToPrevProj[1].w)) / _844) - _816;
  if (_localToneMappingParams.w > 0.0f) {
    _861 = saturate(1.0f - (sqrt((_848 * _848) + (_847 * _847)) * 2.0f));  // [sem: expr_sat]
  } else {
    _861 = 1.0f;  // [sem: expr_sat]
  }
  _864 = abs(_814);
  _865 = abs(_815 + -1.0f);
  _869 = saturate(1.0f - ((_861 * _postProcessParams.x) * dot(float2(_864, _865), float2(_864, _865))));  // [sem: expr_sat]
  if (!(SV_Position.y < _viewDir.w)) {
    if (!(SV_Position.y >= (_screenSizeAndInvSize.y - _viewDir.w))) {
      _883 = (_869 * exp2(log2(saturate(mad(_colorBlind0.z, _773, mad(_colorBlind0.y, _772, (_colorBlind0.x * _771))))) * _803));
      _884 = (_869 * exp2(log2(saturate(mad(_colorBlind1.z, _773, mad(_colorBlind1.y, _772, (_colorBlind1.x * _771))))) * _803));
      _885 = (_869 * exp2(log2(saturate(mad(_colorBlind2.z, _773, mad(_colorBlind2.y, _772, (_colorBlind2.x * _771))))) * _803));
    } else {
      _883 = 0.0f;
      _884 = 0.0f;
      _885 = 0.0f;
    }
  } else {
    _883 = 0.0f;
    _884 = 0.0f;
    _885 = 0.0f;
  }
  SV_Target.x = _883;
  SV_Target.y = _884;
  SV_Target.z = _885;
  SV_Target.w = _106;
  return SV_Target;
}
