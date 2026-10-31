Texture3D<float4> __3__36__0__0__g_displayRenderingTransformLUT : register(t144, space36);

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
  float _81;
  float _82;
  float _99;
  float _100;
  float _101;
  float _102;
  float _103;
  float _104;
  float _124;
  float _125;
  float _169;
  float _170;
  float _171;
  float _315;
  float _316;
  float _317;
  float _400;
  float _458;
  float _459;
  float _460;
  float _24;
  float _26;
  float _42;
  float _60;
  float _61;
  float4 _85;
  float4 _93;
  float _135;
  float _136;
  float _140;
  float _145;
  float _149;
  float _154;
  float _158;
  float _164;
  float _176;
  float _224;
  float _225;
  float _226;
  float _228;
  float _247;
  float _248;
  float _249;
  float4 _279;
  float _286;
  float _290;
  float _291;
  float _292;
  float _293;
  float _298;
  float _324;
  float _325;
  float _326;
  float _352;
  float _353;
  float _354;
  float _382;
  float _385;
  float _386;
  float _403;
  float _404;
  float _408;
  float _418;
  float _419;
  float _420;
  if (_postProcessParams1.z > 0.0f) {
    _24 = ((_postProcessParams1.x * 0.5f) * _screenSizeAndInvSize.y) * _screenSizeAndInvSize.z;
    _26 = _postProcessParams1.y * -0.5f;
    [branch]
    if (_postProcessParams1.w > 0.5f) {
      _42 = 1.0f - (max(max(max((abs(_24) - (_screenSizeAndInvSize.z * 4.0f)), 0.0f), max((abs(_26) - (_screenSizeAndInvSize.w * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _81 = min(max(((0.5f - _24) + (_42 * (TEXCOORD.x + -0.5f))), _screenSizeAndInvSize.z), (1.0f - _screenSizeAndInvSize.z));
      _82 = min(max(((0.5f - _26) + (_42 * (TEXCOORD.y + -0.5f))), _screenSizeAndInvSize.w), (1.0f - _screenSizeAndInvSize.w));
    } else {
      _60 = 1.0f - (_screenSizeAndInvSize.z * 2.0f);
      _61 = 1.0f - (_screenSizeAndInvSize.w * 2.0f);
      _81 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _screenSizeAndInvSize.z) - _24) / _60))) * _60) + _screenSizeAndInvSize.z);
      _82 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _26) - _screenSizeAndInvSize.w) / _61))) * _61) + _screenSizeAndInvSize.w);
    }
    _85 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_81, _82), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _99 = _81;
    _100 = _82;
    _101 = _85.x;
    _102 = _85.y;
    _103 = _85.z;
    _104 = _85.w;
  } else {
    _93 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _99 = TEXCOORD.x;
    _100 = TEXCOORD.y;
    _101 = _93.x;
    _102 = _93.y;
    _103 = _93.z;
    _104 = _93.w;
  }
  if (_postProcessParams.w > 0.0f) {
    _124 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_postProcessParams.w * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _99), _100), 0.0f))).x);
    _125 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_99, ((_postProcessParams.w * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _100)), 0.0f))).z);
  } else {
    _124 = _101;
    _125 = _103;
  }
  if (_slopeParams.w > 0.0f) {
    _135 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _time.x;
    _136 = _135 * 0.7692308f;
    _140 = frac(abs(_136));
    _145 = _135 * 0.08130081f;
    _149 = frac(abs(_145));
    _154 = ((select((_145 >= (-0.0f - _145)), _149, (-0.0f - _149)) * 1230.0f) + 10.0f) * ((select((_136 >= (-0.0f - _136)), _140, (-0.0f - _140)) * 13.0f) + 1.0f);
    _158 = frac(abs(_154));
    _164 = ((0.0075000525f - (select((_154 >= (-0.0f - _154)), _158, (-0.0f - _158)) * 0.15f)) * _slopeParams.w) + 1.0f;
    _169 = (_164 * _124);
    _170 = (_164 * _102);
    _171 = (_164 * _125);
  } else {
    _169 = _124;
    _170 = _102;
    _171 = _125;
  }
  _176 = _userImageAdjust.z * _exposure0.x;
  _224 = exp2(log2(max(0.0f, (_offsetParams.x + ((max(0.0f, (((_169 * 1.70505f) - (_170 * 0.62179f)) - (_171 * 0.08326f))) * _slopeParams.x) * _176)))) * _powerParams.x);
  _225 = exp2(log2(max(0.0f, (_offsetParams.y + ((_176 * _slopeParams.y) * max(0.0f, (((_170 * 1.1408f) - (_169 * 0.13026f)) - (_171 * 0.01055f))))))) * _powerParams.y);
  _226 = exp2(log2(max(0.0f, (((_176 * _slopeParams.z) * max(0.0f, (((_169 * -0.024f) - (_170 * 0.12897f)) + (_171 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _228 = dot(float3(_224, _225, _226), float3(0.212671f, 0.71516f, 0.072169f));
  _247 = exp2(log2((lerp(_228, _224, _powerParams.w)) * 0.00035099997f) * 0.15930176f);
  _248 = exp2(log2((lerp(_228, _225, _powerParams.w)) * 0.00035099997f) * 0.15930176f);
  _249 = exp2(log2((lerp(_228, _226, _powerParams.w)) * 0.00035099997f) * 0.15930176f);
  // [sem: _3__36__0__0__g_displayRenderingTransformLUT_sampleLod]
  _279 = __3__36__0__0__g_displayRenderingTransformLUT.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(exp2(log2((1.0f / ((_247 * 18.6875f) + 1.0f)) * ((_247 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_248 * 18.6875f) + 1.0f)) * ((_248 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_249 * 18.6875f) + 1.0f)) * ((_249 * 18.851562f) + 0.8359375f)) * 78.84375f)), 0.0f);
  _286 = 1.0f - abs(_etcParams.w);
  _290 = saturate(_etcParams.w);  // [sem: expr_sat]
  _291 = (_286 * _279.x) + _290;
  _292 = (_286 * _279.y) + _290;
  _293 = (_286 * _279.z) + _290;
  if (_colorGradingParams.w > 0.0f) {
    _298 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
    _315 = (((max(0.0f, (1.0f - _291)) - _291) * _298) + _291);
    _316 = (((max(0.0f, (1.0f - _292)) - _292) * _298) + _292);
    _317 = (((max(0.0f, (1.0f - _293)) - _293) * _298) + _293);
  } else {
    _315 = _291;
    _316 = _292;
    _317 = _293;
  }
  _324 = (pow(_315, 0.012683313f));
  _325 = (pow(_316, 0.012683313f));
  _326 = (pow(_317, 0.012683313f));
  _352 = (TEXCOORD.x * 2.0f) + -1.0f;
  _353 = TEXCOORD.y * 2.0f;
  _354 = 1.0f - _353;
  _382 = mad((_projToPrevProj[3].z), 1e-07f, mad((_projToPrevProj[3].y), _354, ((_projToPrevProj[3].x) * _352))) + (_projToPrevProj[3].w);
  _385 = ((mad((_projToPrevProj[0].z), 1e-07f, mad((_projToPrevProj[0].y), _354, ((_projToPrevProj[0].x) * _352))) + (_projToPrevProj[0].w)) / _382) - _352;
  _386 = ((mad((_projToPrevProj[1].z), 1e-07f, mad((_projToPrevProj[1].y), _354, ((_projToPrevProj[1].x) * _352))) + (_projToPrevProj[1].w)) / _382) - _354;
  if (_localToneMappingParams.w > 0.0f) {
    _400 = saturate(1.0f - (sqrt((_386 * _386) + (_385 * _385)) * 2.0f));  // [sem: expr_sat]
  } else {
    _400 = 1.0f;  // [sem: expr_sat]
  }
  _403 = abs(_352);
  _404 = abs(_353 + -1.0f);
  _408 = saturate(1.0f - ((_400 * _postProcessParams.x) * dot(float2(_403, _404), float2(_403, _404))));  // [sem: expr_sat]
  _418 = exp2(log2(_408 * exp2(log2(max(0.0f, (_324 + -0.8359375f)) / (18.851562f - (_324 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _419 = exp2(log2(_408 * exp2(log2(max(0.0f, (_325 + -0.8359375f)) / (18.851562f - (_325 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _420 = exp2(log2(_408 * exp2(log2(max(0.0f, (_326 + -0.8359375f)) / (18.851562f - (_326 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  if (!(SV_Position.y < _viewDir.w)) {
    if (!(SV_Position.y >= (_screenSizeAndInvSize.y - _viewDir.w))) {
      _458 = exp2(log2((1.0f / ((_418 * 18.6875f) + 1.0f)) * ((_418 * 18.851562f) + 0.8359375f)) * 78.84375f);
      _459 = exp2(log2((1.0f / ((_419 * 18.6875f) + 1.0f)) * ((_419 * 18.851562f) + 0.8359375f)) * 78.84375f);
      _460 = exp2(log2((1.0f / ((_420 * 18.6875f) + 1.0f)) * ((_420 * 18.851562f) + 0.8359375f)) * 78.84375f);
    } else {
      _458 = 0.0f;
      _459 = 0.0f;
      _460 = 0.0f;
    }
  } else {
    _458 = 0.0f;
    _459 = 0.0f;
    _460 = 0.0f;
  }
  SV_Target.x = _458;
  SV_Target.y = _459;
  SV_Target.z = _460;
  SV_Target.w = _104;
  return SV_Target;
}
