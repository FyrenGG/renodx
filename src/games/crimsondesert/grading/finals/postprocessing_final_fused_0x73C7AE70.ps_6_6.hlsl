Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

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
  float _80;
  float _81;
  float _98;
  float _99;
  float _100;
  float _101;
  float _102;
  float _103;
  float _123;
  float _124;
  float _168;
  float _169;
  float _170;
  float _269;
  float _270;
  float _271;
  float _354;
  float _412;
  float _413;
  float _414;
  float _23;
  float _25;
  float _41;
  float _59;
  float _60;
  float4 _84;
  float4 _92;
  float _134;
  float _135;
  float _139;
  float _144;
  float _148;
  float _153;
  float _157;
  float _163;
  float _175;
  float _223;
  float _224;
  float _225;
  float _227;
  float _240;
  float _244;
  float _245;
  float _246;
  float _247;
  float _252;
  float _278;
  float _279;
  float _280;
  float _306;
  float _307;
  float _308;
  float _336;
  float _339;
  float _340;
  float _357;
  float _358;
  float _362;
  float _372;
  float _373;
  float _374;
  if (_postProcessParams1.z > 0.0f) {
    _23 = ((_postProcessParams1.x * 0.5f) * _screenSizeAndInvSize.y) * _screenSizeAndInvSize.z;
    _25 = _postProcessParams1.y * -0.5f;
    [branch]
    if (_postProcessParams1.w > 0.5f) {
      _41 = 1.0f - (max(max(max((abs(_23) - (_screenSizeAndInvSize.z * 4.0f)), 0.0f), max((abs(_25) - (_screenSizeAndInvSize.w * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _80 = min(max(((0.5f - _23) + (_41 * (TEXCOORD.x + -0.5f))), _screenSizeAndInvSize.z), (1.0f - _screenSizeAndInvSize.z));
      _81 = min(max(((0.5f - _25) + (_41 * (TEXCOORD.y + -0.5f))), _screenSizeAndInvSize.w), (1.0f - _screenSizeAndInvSize.w));
    } else {
      _59 = 1.0f - (_screenSizeAndInvSize.z * 2.0f);
      _60 = 1.0f - (_screenSizeAndInvSize.w * 2.0f);
      _80 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _screenSizeAndInvSize.z) - _23) / _59))) * _59) + _screenSizeAndInvSize.z);
      _81 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _25) - _screenSizeAndInvSize.w) / _60))) * _60) + _screenSizeAndInvSize.w);
    }
    _84 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_80, _81), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _98 = _80;
    _99 = _81;
    _100 = _84.x;
    _101 = _84.y;
    _102 = _84.z;
    _103 = _84.w;
  } else {
    _92 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _98 = TEXCOORD.x;
    _99 = TEXCOORD.y;
    _100 = _92.x;
    _101 = _92.y;
    _102 = _92.z;
    _103 = _92.w;
  }
  if (_postProcessParams.w > 0.0f) {
    _123 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_postProcessParams.w * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _98), _99), 0.0f))).x);
    _124 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_98, ((_postProcessParams.w * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _99)), 0.0f))).z);
  } else {
    _123 = _100;
    _124 = _102;
  }
  if (_slopeParams.w > 0.0f) {
    _134 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _time.x;
    _135 = _134 * 0.7692308f;
    _139 = frac(abs(_135));
    _144 = _134 * 0.08130081f;
    _148 = frac(abs(_144));
    _153 = ((select((_144 >= (-0.0f - _144)), _148, (-0.0f - _148)) * 1230.0f) + 10.0f) * ((select((_135 >= (-0.0f - _135)), _139, (-0.0f - _139)) * 13.0f) + 1.0f);
    _157 = frac(abs(_153));
    _163 = ((0.0075000525f - (select((_153 >= (-0.0f - _153)), _157, (-0.0f - _157)) * 0.15f)) * _slopeParams.w) + 1.0f;
    _168 = (_163 * _123);
    _169 = (_163 * _101);
    _170 = (_163 * _124);
  } else {
    _168 = _123;
    _169 = _101;
    _170 = _124;
  }
  _175 = _userImageAdjust.z * _exposure0.x;
  _223 = exp2(log2(max(0.0f, (_offsetParams.x + ((max(0.0f, (((_168 * 1.70505f) - (_169 * 0.62179f)) - (_170 * 0.08326f))) * _slopeParams.x) * _175)))) * _powerParams.x);
  _224 = exp2(log2(max(0.0f, (_offsetParams.y + ((_175 * _slopeParams.y) * max(0.0f, (((_169 * 1.1408f) - (_168 * 0.13026f)) - (_170 * 0.01055f))))))) * _powerParams.y);
  _225 = exp2(log2(max(0.0f, (((_175 * _slopeParams.z) * max(0.0f, (((_168 * -0.024f) - (_169 * 0.12897f)) + (_170 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _227 = dot(float3(_223, _224, _225), float3(0.212671f, 0.71516f, 0.072169f));
  _240 = 1.0f - abs(_etcParams.w);
  _244 = saturate(_etcParams.w);  // [sem: expr_sat]
  _245 = ((lerp(_227, _223, _powerParams.w)) * _240) + _244;
  _246 = ((lerp(_227, _224, _powerParams.w)) * _240) + _244;
  _247 = ((lerp(_227, _225, _powerParams.w)) * _240) + _244;
  if (_colorGradingParams.w > 0.0f) {
    _252 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
    _269 = (((max(0.0f, (1.0f - _245)) - _245) * _252) + _245);
    _270 = (((max(0.0f, (1.0f - _246)) - _246) * _252) + _246);
    _271 = (((max(0.0f, (1.0f - _247)) - _247) * _252) + _247);
  } else {
    _269 = _245;
    _270 = _246;
    _271 = _247;
  }
  _278 = (pow(_269, 0.012683313f));
  _279 = (pow(_270, 0.012683313f));
  _280 = (pow(_271, 0.012683313f));
  _306 = (TEXCOORD.x * 2.0f) + -1.0f;
  _307 = TEXCOORD.y * 2.0f;
  _308 = 1.0f - _307;
  _336 = mad((_projToPrevProj[3].z), 1e-07f, mad((_projToPrevProj[3].y), _308, ((_projToPrevProj[3].x) * _306))) + (_projToPrevProj[3].w);
  _339 = ((mad((_projToPrevProj[0].z), 1e-07f, mad((_projToPrevProj[0].y), _308, ((_projToPrevProj[0].x) * _306))) + (_projToPrevProj[0].w)) / _336) - _306;
  _340 = ((mad((_projToPrevProj[1].z), 1e-07f, mad((_projToPrevProj[1].y), _308, ((_projToPrevProj[1].x) * _306))) + (_projToPrevProj[1].w)) / _336) - _308;
  if (_localToneMappingParams.w > 0.0f) {
    _354 = saturate(1.0f - (sqrt((_340 * _340) + (_339 * _339)) * 2.0f));  // [sem: expr_sat]
  } else {
    _354 = 1.0f;  // [sem: expr_sat]
  }
  _357 = abs(_306);
  _358 = abs(_307 + -1.0f);
  _362 = saturate(1.0f - ((_354 * _postProcessParams.x) * dot(float2(_357, _358), float2(_357, _358))));  // [sem: expr_sat]
  _372 = exp2(log2(_362 * exp2(log2(max(0.0f, (_278 + -0.8359375f)) / (18.851562f - (_278 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _373 = exp2(log2(_362 * exp2(log2(max(0.0f, (_279 + -0.8359375f)) / (18.851562f - (_279 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _374 = exp2(log2(_362 * exp2(log2(max(0.0f, (_280 + -0.8359375f)) / (18.851562f - (_280 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  if (!(SV_Position.y < _viewDir.w)) {
    if (!(SV_Position.y >= (_screenSizeAndInvSize.y - _viewDir.w))) {
      _412 = exp2(log2((1.0f / ((_372 * 18.6875f) + 1.0f)) * ((_372 * 18.851562f) + 0.8359375f)) * 78.84375f);
      _413 = exp2(log2((1.0f / ((_373 * 18.6875f) + 1.0f)) * ((_373 * 18.851562f) + 0.8359375f)) * 78.84375f);
      _414 = exp2(log2((1.0f / ((_374 * 18.6875f) + 1.0f)) * ((_374 * 18.851562f) + 0.8359375f)) * 78.84375f);
    } else {
      _412 = 0.0f;
      _413 = 0.0f;
      _414 = 0.0f;
    }
  } else {
    _412 = 0.0f;
    _413 = 0.0f;
    _414 = 0.0f;
  }
  SV_Target.x = _412;
  SV_Target.y = _413;
  SV_Target.z = _414;
  SV_Target.w = _103;
  return SV_Target;
}
