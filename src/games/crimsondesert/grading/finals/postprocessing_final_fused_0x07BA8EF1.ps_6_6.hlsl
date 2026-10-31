Texture3D<float4> __3__36__0__0__g_displayRenderingTransformLUT : register(t144, space36);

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
  float _750;
  float _751;
  float _752;
  float _785;
  float _786;
  float _787;
  float _869;
  float _927;
  float _928;
  float _929;
  float _25;
  float _27;
  float _43;
  float _61;
  float _62;
  float4 _86;
  float4 _94;
  float _136;
  float _137;
  float _141;
  float _146;
  float _150;
  float _155;
  float _159;
  float _165;
  float _178;
  float _208;
  float _210;
  float _212;
  float _226;
  float _227;
  float _228;
  float _230;
  float _249;
  float _250;
  float _251;
  float4 _281;
  float _287;
  float _288;
  float _289;
  float _323;
  float _324;
  float _325;
  float _326;
  float _345;
  float _346;
  float _347;
  float4 _375;
  float _382;
  float _386;
  float _388;
  float _389;
  float _390;
  float _424;
  float _425;
  float _426;
  float _427;
  float _446;
  float _447;
  float _448;
  float4 _476;
  float _483;
  float _484;
  float _485;
  float _486;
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
  float _581;
  float _582;
  float _583;
  float4 _611;
  float _615;
  float _616;
  float _617;
  float _620;
  float _628;
  float _643;
  float _644;
  float _645;
  float _646;
  float _665;
  float _666;
  float _667;
  float4 _695;
  float _706;
  float _713;
  float _716;
  float _732;
  float _733;
  float _734;
  float _739;
  float _740;
  float _741;
  float _742;
  float _756;
  float _760;
  float _761;
  float _762;
  float _763;
  float _768;
  float _794;
  float _795;
  float _796;
  float _822;
  float _823;
  float _824;
  float _852;
  float _855;
  float _856;
  float _872;
  float _873;
  float _877;
  float _887;
  float _888;
  float _889;
  if (_postProcessParams1.z > 0.0f) {
    _25 = ((_postProcessParams1.x * 0.5f) * _screenSizeAndInvSize.y) * _screenSizeAndInvSize.z;
    _27 = _postProcessParams1.y * -0.5f;
    [branch]
    if (_postProcessParams1.w > 0.5f) {
      _43 = 1.0f - (max(max(max((abs(_25) - (_screenSizeAndInvSize.z * 4.0f)), 0.0f), max((abs(_27) - (_screenSizeAndInvSize.w * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _82 = min(max(((0.5f - _25) + (_43 * (TEXCOORD.x + -0.5f))), _screenSizeAndInvSize.z), (1.0f - _screenSizeAndInvSize.z));
      _83 = min(max(((0.5f - _27) + (_43 * (TEXCOORD.y + -0.5f))), _screenSizeAndInvSize.w), (1.0f - _screenSizeAndInvSize.w));
    } else {
      _61 = 1.0f - (_screenSizeAndInvSize.z * 2.0f);
      _62 = 1.0f - (_screenSizeAndInvSize.w * 2.0f);
      _82 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _screenSizeAndInvSize.z) - _25) / _61))) * _61) + _screenSizeAndInvSize.z);
      _83 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _27) - _screenSizeAndInvSize.w) / _62))) * _62) + _screenSizeAndInvSize.w);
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
  if (_postProcessParams.w > 0.0f) {
    _125 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_postProcessParams.w * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _100), _101), 0.0f))).x);
    _126 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_100, ((_postProcessParams.w * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _101)), 0.0f))).z);
  } else {
    _125 = _102;
    _126 = _104;
  }
  if (_slopeParams.w > 0.0f) {
    _136 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _time.x;
    _137 = _136 * 0.7692308f;
    _141 = frac(abs(_137));
    _146 = _136 * 0.08130081f;
    _150 = frac(abs(_146));
    _155 = ((select((_146 >= (-0.0f - _146)), _150, (-0.0f - _150)) * 1230.0f) + 10.0f) * ((select((_137 >= (-0.0f - _137)), _141, (-0.0f - _141)) * 13.0f) + 1.0f);
    _159 = frac(abs(_155));
    _165 = ((0.0075000525f - (select((_155 >= (-0.0f - _155)), _159, (-0.0f - _159)) * 0.15f)) * _slopeParams.w) + 1.0f;
    _170 = (_165 * _125);
    _171 = (_165 * _103);
    _172 = (_165 * _126);
  } else {
    _170 = _125;
    _171 = _103;
    _172 = _126;
  }
  _178 = (_exposure0.x * 0.65f) * _userImageAdjust.z;
  _208 = _178 * _slopeParams.x;
  _210 = _178 * _slopeParams.y;
  _212 = _178 * _slopeParams.z;
  _226 = exp2(log2(max(0.0f, (_offsetParams.x + (_208 * max(0.0f, (((_170 * 1.70505f) - (_171 * 0.62179f)) - (_172 * 0.08326f))))))) * _powerParams.x);
  _227 = exp2(log2(max(0.0f, (_offsetParams.y + (_210 * max(0.0f, (((_171 * 1.1408f) - (_170 * 0.13026f)) - (_172 * 0.01055f))))))) * _powerParams.y);
  _228 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_170 * -0.024f) - (_171 * 0.12897f)) + (_172 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _230 = dot(float3(_226, _227, _228), float3(0.212671f, 0.71516f, 0.072169f));
  _249 = exp2(log2((lerp(_230, _226, _powerParams.w)) * 0.00035099997f) * 0.15930176f);
  _250 = exp2(log2((lerp(_230, _227, _powerParams.w)) * 0.00035099997f) * 0.15930176f);
  _251 = exp2(log2((lerp(_230, _228, _powerParams.w)) * 0.00035099997f) * 0.15930176f);
  // [sem: _3__36__0__0__g_displayRenderingTransformLUT_sampleLod]
  _281 = __3__36__0__0__g_displayRenderingTransformLUT.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(exp2(log2((1.0f / ((_249 * 18.6875f) + 1.0f)) * ((_249 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_250 * 18.6875f) + 1.0f)) * ((_250 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_251 * 18.6875f) + 1.0f)) * ((_251 * 18.851562f) + 0.8359375f)) * 78.84375f)), 0.0f);
  _287 = _localToneMappingParams.x * _170;
  _288 = _localToneMappingParams.x * _171;
  _289 = _localToneMappingParams.x * _172;
  _323 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_287 * 1.70505f) - (_288 * 0.62179f)) - (_289 * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
  _324 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_288 * 1.1408f) - (_287 * 0.13026f)) - (_289 * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
  _325 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_287 * -0.024f) - (_288 * 0.12897f)) + (_289 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _326 = dot(float3(_323, _324, _325), float3(0.212671f, 0.71516f, 0.072169f));
  _345 = exp2(log2((lerp(_326, _323, _powerParams.w)) * 0.00035099997f) * 0.15930176f);
  _346 = exp2(log2((lerp(_326, _324, _powerParams.w)) * 0.00035099997f) * 0.15930176f);
  _347 = exp2(log2((lerp(_326, _325, _powerParams.w)) * 0.00035099997f) * 0.15930176f);
  // [sem: _3__36__0__0__g_displayRenderingTransformLUT_sampleLod]
  _375 = __3__36__0__0__g_displayRenderingTransformLUT.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(exp2(log2((1.0f / ((_345 * 18.6875f) + 1.0f)) * ((_345 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_346 * 18.6875f) + 1.0f)) * ((_346 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_347 * 18.6875f) + 1.0f)) * ((_347 * 18.851562f) + 0.8359375f)) * 78.84375f)), 0.0f);
  _382 = dot(float3(saturate(_375.x), saturate(_375.y), saturate(_375.z)), float3(0.1f, 0.7f, 0.2f));
  _386 = dot(float3(saturate(_281.x), saturate(_281.y), saturate(_281.z)), float3(0.1f, 0.7f, 0.2f));
  _388 = _localToneMappingParams.y * _170;
  _389 = _localToneMappingParams.y * _171;
  _390 = _localToneMappingParams.y * _172;
  _424 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_388 * 1.70505f) - (_389 * 0.62179f)) - (_390 * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
  _425 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_389 * 1.1408f) - (_388 * 0.13026f)) - (_390 * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
  _426 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_388 * -0.024f) - (_389 * 0.12897f)) + (_390 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _427 = dot(float3(_424, _425, _426), float3(0.212671f, 0.71516f, 0.072169f));
  _446 = exp2(log2((lerp(_427, _424, _powerParams.w)) * 0.00035099997f) * 0.15930176f);
  _447 = exp2(log2((lerp(_427, _425, _powerParams.w)) * 0.00035099997f) * 0.15930176f);
  _448 = exp2(log2((lerp(_427, _426, _powerParams.w)) * 0.00035099997f) * 0.15930176f);
  // [sem: _3__36__0__0__g_displayRenderingTransformLUT_sampleLod]
  _476 = __3__36__0__0__g_displayRenderingTransformLUT.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(exp2(log2((1.0f / ((_446 * 18.6875f) + 1.0f)) * ((_446 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_447 * 18.6875f) + 1.0f)) * ((_447 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_448 * 18.6875f) + 1.0f)) * ((_448 * 18.851562f) + 0.8359375f)) * 78.84375f)), 0.0f);
  _483 = dot(float3(saturate(_476.x), saturate(_476.y), saturate(_476.z)), float3(0.1f, 0.7f, 0.2f));
  _484 = _382 + -0.5f;
  _485 = _386 + -0.5f;
  _486 = _483 + -0.5f;
  _488 = _localToneMappingParams.z * -0.7213475f;
  _495 = exp2((_484 * _484) * _488);
  _496 = exp2((_485 * _485) * _488);
  _497 = exp2((_486 * _486) * _488);
  _499 = dot(float3(_495, _496, _497), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _511 = dot(float3(max(_281.x, 0.0f), max(_281.y, 0.0f), max(_281.z, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _513 = max(dot(float3(((_495 / _499) * _382), ((_496 / _499) * _386), ((_497 / _499) * _483)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _511;
  if (!(_511 > 0.007f)) {
    _522 = ((((_511 * _511) * 20408.16f) * (_513 + -1.0f)) + 1.0f);
  } else {
    _522 = _513;
  }
  _523 = _522 * _170;
  _524 = _522 * _171;
  _525 = _522 * _172;
  _559 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_523 * 1.70505f) - (_524 * 0.62179f)) - (_525 * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
  _560 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_524 * 1.1408f) - (_523 * 0.13026f)) - (_525 * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
  _561 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_523 * -0.024f) - (_524 * 0.12897f)) + (_525 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _562 = dot(float3(_559, _560, _561), float3(0.212671f, 0.71516f, 0.072169f));
  _581 = exp2(log2((lerp(_562, _559, _powerParams.w)) * 0.00035099997f) * 0.15930176f);
  _582 = exp2(log2((lerp(_562, _560, _powerParams.w)) * 0.00035099997f) * 0.15930176f);
  _583 = exp2(log2((lerp(_562, _561, _powerParams.w)) * 0.00035099997f) * 0.15930176f);
  // [sem: _3__36__0__0__g_displayRenderingTransformLUT_sampleLod]
  _611 = __3__36__0__0__g_displayRenderingTransformLUT.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(exp2(log2((1.0f / ((_581 * 18.6875f) + 1.0f)) * ((_581 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_582 * 18.6875f) + 1.0f)) * ((_582 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_583 * 18.6875f) + 1.0f)) * ((_583 * 18.851562f) + 0.8359375f)) * 78.84375f)), 0.0f);
  _615 = max(_611.x, 0.0f);  // [sem: _3__36__0__0__g_displayRenderingTransformLUT_sampleLod_derived]
  _616 = max(_611.y, 0.0f);  // [sem: _3__36__0__0__g_displayRenderingTransformLUT_sampleLod_derived]
  _617 = max(_611.z, 0.0f);  // [sem: _3__36__0__0__g_displayRenderingTransformLUT_sampleLod_derived]
  _620 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_100, _101));  // [sem: _3__36__0__0__g_depth_sample]
  if (!((_620.x < 1e-07f) || (_620.x == 1.0f))) {
    _628 = select((_postProcessParams.z >= 1.0f), 1.0f, 0.25f);
    _643 = exp2(log2(max(0.0f, _offsetParams.x)) * _powerParams.x);
    _644 = exp2(log2(max(0.0f, _offsetParams.y)) * _powerParams.y);
    _645 = exp2(log2(max(0.0f, _offsetParams.z)) * _powerParams.z);
    _646 = dot(float3(_643, _644, _645), float3(0.212671f, 0.71516f, 0.072169f));
    _665 = exp2(log2((lerp(_646, _643, _powerParams.w)) * 0.00035099997f) * 0.15930176f);
    _666 = exp2(log2((lerp(_646, _644, _powerParams.w)) * 0.00035099997f) * 0.15930176f);
    _667 = exp2(log2((lerp(_646, _645, _powerParams.w)) * 0.00035099997f) * 0.15930176f);
    // [sem: _3__36__0__0__g_displayRenderingTransformLUT_sampleLod]
    _695 = __3__36__0__0__g_displayRenderingTransformLUT.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(exp2(log2((1.0f / ((_665 * 18.6875f) + 1.0f)) * ((_665 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_666 * 18.6875f) + 1.0f)) * ((_666 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_667 * 18.6875f) + 1.0f)) * ((_667 * 18.851562f) + 0.8359375f)) * 78.84375f)), 0.0f);
    _706 = max(max(_616, _695.y), max(max(_695.y, _695.y), _695.y));
    _713 = sqrt(saturate(min(min(min(_616, _695.y), min(min(_695.y, _695.y), _695.y)), (1.0f - _706)) * (1.0f / _706))) * (-1.0f / (((1.0f - _628) * 8.0f) + (_628 * 5.0f)));
    _716 = 1.0f / ((_713 * 4.0f) + 1.0f);
    _732 = saturate((((_695.x * 4.0f) * _713) + _615) * _716) - _615;
    _733 = saturate((((_695.y * 4.0f) * _713) + _616) * _716) - _616;
    _734 = saturate((((_695.z * 4.0f) * _713) + _617) * _716) - _617;
    _739 = 1.0f - dot(float3(abs(_732), abs(_733), abs(_734)), float3(0.212671f, 0.71516f, 0.072169f));
    _740 = _739 * _739;
    _741 = _740 * _740;
    _742 = _741 * _741;
    _750 = ((_742 * _732) + _615);
    _751 = ((_742 * _733) + _616);
    _752 = ((_742 * _734) + _617);
  } else {
    _750 = _615;
    _751 = _616;
    _752 = _617;
  }
  _756 = 1.0f - abs(_etcParams.w);
  _760 = saturate(_etcParams.w);  // [sem: expr_sat]
  _761 = (_756 * _750) + _760;
  _762 = (_756 * _751) + _760;
  _763 = (_756 * _752) + _760;
  if (_colorGradingParams.w > 0.0f) {
    _768 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
    _785 = (((max(0.0f, (1.0f - _761)) - _761) * _768) + _761);
    _786 = (((max(0.0f, (1.0f - _762)) - _762) * _768) + _762);
    _787 = (((max(0.0f, (1.0f - _763)) - _763) * _768) + _763);
  } else {
    _785 = _761;
    _786 = _762;
    _787 = _763;
  }
  _794 = (pow(_785, 0.012683313f));
  _795 = (pow(_786, 0.012683313f));
  _796 = (pow(_787, 0.012683313f));
  _822 = (TEXCOORD.x * 2.0f) + -1.0f;
  _823 = TEXCOORD.y * 2.0f;
  _824 = 1.0f - _823;
  _852 = mad((_projToPrevProj[3].z), 1e-07f, mad((_projToPrevProj[3].y), _824, ((_projToPrevProj[3].x) * _822))) + (_projToPrevProj[3].w);
  _855 = ((mad((_projToPrevProj[0].z), 1e-07f, mad((_projToPrevProj[0].y), _824, ((_projToPrevProj[0].x) * _822))) + (_projToPrevProj[0].w)) / _852) - _822;
  _856 = ((mad((_projToPrevProj[1].z), 1e-07f, mad((_projToPrevProj[1].y), _824, ((_projToPrevProj[1].x) * _822))) + (_projToPrevProj[1].w)) / _852) - _824;
  if (_localToneMappingParams.w > 0.0f) {
    _869 = saturate(1.0f - (sqrt((_856 * _856) + (_855 * _855)) * 2.0f));  // [sem: expr_sat]
  } else {
    _869 = 1.0f;  // [sem: expr_sat]
  }
  _872 = abs(_822);
  _873 = abs(_823 + -1.0f);
  _877 = saturate(1.0f - ((_869 * _postProcessParams.x) * dot(float2(_872, _873), float2(_872, _873))));  // [sem: expr_sat]
  _887 = exp2(log2(_877 * exp2(log2(max(0.0f, (_794 + -0.8359375f)) / (18.851562f - (_794 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _888 = exp2(log2(_877 * exp2(log2(max(0.0f, (_795 + -0.8359375f)) / (18.851562f - (_795 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _889 = exp2(log2(_877 * exp2(log2(max(0.0f, (_796 + -0.8359375f)) / (18.851562f - (_796 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  if (!(SV_Position.y < _viewDir.w)) {
    if (!(SV_Position.y >= (_screenSizeAndInvSize.y - _viewDir.w))) {
      _927 = exp2(log2((1.0f / ((_887 * 18.6875f) + 1.0f)) * ((_887 * 18.851562f) + 0.8359375f)) * 78.84375f);
      _928 = exp2(log2((1.0f / ((_888 * 18.6875f) + 1.0f)) * ((_888 * 18.851562f) + 0.8359375f)) * 78.84375f);
      _929 = exp2(log2((1.0f / ((_889 * 18.6875f) + 1.0f)) * ((_889 * 18.851562f) + 0.8359375f)) * 78.84375f);
    } else {
      _927 = 0.0f;
      _928 = 0.0f;
      _929 = 0.0f;
    }
  } else {
    _927 = 0.0f;
    _928 = 0.0f;
    _929 = 0.0f;
  }
  SV_Target.x = _927;
  SV_Target.y = _928;
  SV_Target.z = _929;
  SV_Target.w = _105;
  return SV_Target;
}
