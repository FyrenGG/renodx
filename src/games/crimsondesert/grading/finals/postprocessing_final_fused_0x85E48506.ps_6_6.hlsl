Texture2D<float4> __3__36__0__0__g_sceneColor : register(t12, space36);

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
  float2 _sceneConstantDummy : packoffset(c172.z);
};

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b31, space35) {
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
  float4 _17;
  float _40;
  float _41;
  float _85;
  float _86;
  float _87;
  float _296;
  float _297;
  float _298;
  float _400;
  float _422;
  float _423;
  float _424;
  float _51;
  float _52;
  float _56;
  float _61;
  float _65;
  float _70;
  float _74;
  float _80;
  float _92;
  float _140;
  float _141;
  float _142;
  float _144;
  float _151;
  float _152;
  float _153;
  float _164;
  float _168;
  float _172;
  float _173;
  float _174;
  float _175;
  float _176;
  float _177;
  float _185;
  float _187;
  float _189;
  float _193;
  float _197;
  float _198;
  float _199;
  float _218;
  float _220;
  float _222;
  float _224;
  float _267;
  float _271;
  float _272;
  float _273;
  float _274;
  float _279;
  float _304;
  float _308;
  float _309;
  float _310;
  float _311;
  float _341;
  float _352;
  float _353;
  float _354;
  float _382;
  float _385;
  float _386;
  float _403;
  float _404;
  float _408;
  _17 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  if (_postProcessParams.w > 0.0f) {
    _40 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_postProcessParams.w * ((TEXCOORD.x * 0.003f) + -0.0015f)) + TEXCOORD.x), TEXCOORD.y), 0.0f))).x);
    _41 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, ((_postProcessParams.w * ((TEXCOORD.y * 0.003f) + -0.0015f)) + TEXCOORD.y)), 0.0f))).z);
  } else {
    _40 = _17.x;
    _41 = _17.z;
  }
  if (_slopeParams.w > 0.0f) {
    _51 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _time.x;
    _52 = _51 * 0.7692308f;
    _56 = frac(abs(_52));
    _61 = _51 * 0.08130081f;
    _65 = frac(abs(_61));
    _70 = ((select((_61 >= (-0.0f - _61)), _65, (-0.0f - _65)) * 1230.0f) + 10.0f) * ((select((_52 >= (-0.0f - _52)), _56, (-0.0f - _56)) * 13.0f) + 1.0f);
    _74 = frac(abs(_70));
    _80 = ((0.0075000525f - (select((_70 >= (-0.0f - _70)), _74, (-0.0f - _74)) * 0.15f)) * _slopeParams.w) + 1.0f;
    _85 = (_80 * _40);
    _86 = (_80 * _17.y);
    _87 = (_80 * _41);
  } else {
    _85 = _40;
    _86 = _17.y;
    _87 = _41;
  }
  _92 = _userImageAdjust.z * _exposure0.x;
  _140 = exp2(log2(max(0.0f, (_offsetParams.x + ((max(0.0f, (((_85 * 1.70505f) - (_86 * 0.62179f)) - (_87 * 0.08326f))) * _slopeParams.x) * _92)))) * _powerParams.x);
  _141 = exp2(log2(max(0.0f, (_offsetParams.y + ((_92 * _slopeParams.y) * max(0.0f, (((_86 * 1.1408f) - (_85 * 0.13026f)) - (_87 * 0.01055f))))))) * _powerParams.y);
  _142 = exp2(log2(max(0.0f, (((_92 * _slopeParams.z) * max(0.0f, (((_85 * -0.024f) - (_86 * 0.12897f)) + (_87 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _144 = dot(float3(_140, _141, _142), float3(0.212671f, 0.71516f, 0.072169f));
  _151 = ((_140 - _144) * _powerParams.w) + _144;
  _152 = ((_141 - _144) * _powerParams.w) + _144;
  _153 = ((_142 - _144) * _powerParams.w) + _144;
  _164 = ((_toneMapParams0.x - _toneMapParams0.z) * _toneMapParams0.w) / _toneMapParams0.y;
  _168 = (_toneMapParams0.x - _toneMapParams0.z) - (_164 * _toneMapParams0.y);
  _172 = _151 / _toneMapParams0.z;
  _173 = _152 / _toneMapParams0.z;
  _174 = _153 / _toneMapParams0.z;
  _175 = saturate(_172);  // [sem: _172_sat]
  _176 = saturate(_173);  // [sem: _173_sat]
  _177 = saturate(_174);  // [sem: _174_sat]
  _185 = (_175 * _175) * (3.0f - (_175 * 2.0f));
  _187 = (_176 * _176) * (3.0f - (_176 * 2.0f));
  _189 = (_177 * _177) * (3.0f - (_177 * 2.0f));
  _193 = _164 + _toneMapParams0.z;
  _197 = select((_151 < _193), 0.0f, 1.0f);
  _198 = select((_152 < _193), 0.0f, 1.0f);
  _199 = select((_153 < _193), 0.0f, 1.0f);
  _218 = _151 - _toneMapParams0.z;
  _220 = _152 - _toneMapParams0.z;
  _222 = _153 - _toneMapParams0.z;
  _224 = ((-0.0f - ((_toneMapParams0.x * _toneMapParams0.y) / _168)) / _toneMapParams0.x) * 1.442695f;
  _267 = 1.0f - abs(_etcParams.w);
  _271 = saturate(_etcParams.w);  // [sem: expr_sat]
  _272 = (_267 * saturate(saturate((((((pow(_172, _toneMapParams1.x)) * _toneMapParams0.z) + _toneMapParams1.y) * (1.0f - _185)) + ((_185 - _197) * ((_218 * _toneMapParams0.y) + _toneMapParams0.z))) + ((_toneMapParams0.x - (exp2(_224 * (_218 - _164)) * _168)) * _197)))) + _271;
  _273 = (_267 * saturate(saturate((((((pow(_173, _toneMapParams1.x)) * _toneMapParams0.z) + _toneMapParams1.y) * (1.0f - _187)) + ((_187 - _198) * ((_220 * _toneMapParams0.y) + _toneMapParams0.z))) + ((_toneMapParams0.x - (exp2(_224 * (_220 - _164)) * _168)) * _198)))) + _271;
  _274 = (_267 * saturate(saturate((((((pow(_174, _toneMapParams1.x)) * _toneMapParams0.z) + _toneMapParams1.y) * (1.0f - _189)) + ((_189 - _199) * ((_222 * _toneMapParams0.y) + _toneMapParams0.z))) + ((_toneMapParams0.x - (exp2(_224 * (_222 - _164)) * _168)) * _199)))) + _271;
  if (_colorGradingParams.w > 0.0f) {
    _279 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
    _296 = (((max(0.0f, (1.0f - _272)) - _272) * _279) + _272);
    _297 = (((max(0.0f, (1.0f - _273)) - _273) * _279) + _273);
    _298 = (((max(0.0f, (1.0f - _274)) - _274) * _279) + _274);
  } else {
    _296 = _272;
    _297 = _273;
    _298 = _274;
  }
  _304 = _userImageAdjust.y + 1.0f;
  _308 = _userImageAdjust.x + 0.5f;
  _309 = ((_296 + -0.5f) * _304) + _308;
  _310 = ((_297 + -0.5f) * _304) + _308;
  _311 = ((_298 + -0.5f) * _304) + _308;
  _341 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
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
  if (!(SV_Position.y < _viewDir.w)) {
    if (!(SV_Position.y >= (_screenSizeAndInvSize.y - _viewDir.w))) {
      _422 = (_408 * exp2(log2(saturate(mad(_colorBlind0.z, _311, mad(_colorBlind0.y, _310, (_colorBlind0.x * _309))))) * _341));
      _423 = (_408 * exp2(log2(saturate(mad(_colorBlind1.z, _311, mad(_colorBlind1.y, _310, (_colorBlind1.x * _309))))) * _341));
      _424 = (_408 * exp2(log2(saturate(mad(_colorBlind2.z, _311, mad(_colorBlind2.y, _310, (_colorBlind2.x * _309))))) * _341));
    } else {
      _422 = 0.0f;
      _423 = 0.0f;
      _424 = 0.0f;
    }
  } else {
    _422 = 0.0f;
    _423 = 0.0f;
    _424 = 0.0f;
  }
  SV_Target.x = _422;
  SV_Target.y = _423;
  SV_Target.z = _424;
  SV_Target.w = _17.w;
  return SV_Target;
}
