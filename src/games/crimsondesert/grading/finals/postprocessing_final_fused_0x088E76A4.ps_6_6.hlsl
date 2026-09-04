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
  float _287;
  float _288;
  float _289;
  float _383;
  float _384;
  float _385;
  float _487;
  float _509;
  float _510;
  float _511;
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
  float _172;
  float _173;
  float _174;
  float _175;
  float _176;
  float _177;
  float _178;
  float _179;
  float _180;
  float _226;
  float _227;
  float _228;
  float _229;
  float _230;
  float _231;
  float _232;
  float _249;
  float _250;
  float _251;
  float _252;
  float _258;
  float _261;
  float _268;
  float _269;
  float _270;
  float _299;
  float _324;
  float _325;
  float _326;
  float _354;
  float _358;
  float _359;
  float _360;
  float _361;
  float _366;
  float _391;
  float _395;
  float _396;
  float _397;
  float _398;
  float _428;
  float _439;
  float _440;
  float _441;
  float _469;
  float _472;
  float _473;
  float _490;
  float _491;
  float _495;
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
  _172 = min(max(log2(mad(_153, 0.079223745f, mad(_152, 0.0784336f, (_151 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
  _173 = min(max(log2(mad(_153, 0.07916613f, mad(_152, 0.87846863f, (_151 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
  _174 = min(max(log2(mad(_153, 0.879143f, mad(_152, 0.0784336f, (_151 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
  _175 = _172 * 0.060606062f;
  _176 = _173 * 0.060606062f;
  _177 = _174 * 0.060606062f;
  _178 = _175 * _175;
  _179 = _176 * _176;
  _180 = _177 * _177;
  _226 = min(0.0f, (-0.0f - (((_172 * 0.0072181816f) + ((_178 * 0.4298f) + (((_178 * _178) * ((31.96f - (_172 * 2.4327273f)) + (_178 * 15.5f))) - ((_172 * 0.41624245f) * _178)))) + -0.00232f)));
  _227 = min(0.0f, (-0.0f - (((_173 * 0.0072181816f) + ((_179 * 0.4298f) + (((_179 * _179) * ((31.96f - (_173 * 2.4327273f)) + (_179 * 15.5f))) - ((_173 * 0.41624245f) * _179)))) + -0.00232f)));
  _228 = min(0.0f, (-0.0f - (((_174 * 0.0072181816f) + ((_180 * 0.4298f) + (((_180 * _180) * ((31.96f - (_174 * 2.4327273f)) + (_180 * 15.5f))) - ((_174 * 0.41624245f) * _180)))) + -0.00232f)));
  _229 = -0.0f - _226;
  _230 = -0.0f - _227;
  _231 = -0.0f - _228;
  _232 = dot(float3(_229, _230, _231), float3(0.2126f, 0.7152f, 0.0722f));
  if (_nightToneParm == 1) {
    _249 = exp2(exp2(log2(abs((_time.w * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
    _250 = -0.79999995f / _249;
    _251 = -1.2f / _249;
    _252 = 0.20000005f / _249;
    _258 = saturate((_exposure2.x + -0.6f) * 0.10638298f);  // [sem: expr_sat]
    _261 = saturate((_exposure2.x + -0.1f) * 2.0f);  // [sem: expr_sat]
    _268 = (_250 + 1.4f) + (_261 * (-0.39999998f - _250));
    _269 = (_251 + 1.6f) + (_261 * (-0.6f - _251));
    _270 = (_252 + 0.9f) + (_261 * (0.5f - _252));
    _287 = (lerp(_269, 1.2f, _258));  // [sem: blended]
    _288 = (lerp(_268, 1.0f, _258));  // [sem: blended]
    _289 = (lerp(_270, 1.4f, _258));  // [sem: blended]
  } else {
    _287 = ((saturate((_exposure2.x + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
    _288 = 1.0f;  // [sem: blended]
    _289 = 1.4f;  // [sem: blended]
  }
  _299 = 1.0f - _287;
  _324 = ((exp2(log2(((saturate((_226 * _226) * _229) * _299) + _287) * _229) * _288) - _232) * _289) + _232;
  _325 = ((exp2(log2(((saturate((_227 * _227) * _230) * _299) + _287) * _230) * _288) - _232) * _289) + _232;
  _326 = ((exp2(log2(((saturate((_228 * _228) * _231) * _299) + _287) * _231) * _288) - _232) * _289) + _232;
  _354 = 1.0f - abs(_etcParams.w);
  _358 = saturate(_etcParams.w);  // [sem: expr_sat]
  _359 = (_354 * saturate(saturate(exp2(log2(mad(_326, -0.09902974f, mad(_325, -0.09802088f, (_324 * 1.196879f)))) * 2.2f)))) + _358;
  _360 = (_354 * saturate(saturate(exp2(log2(mad(_326, -0.098961174f, mad(_325, 1.1519032f, (_324 * -0.052896854f)))) * 2.2f)))) + _358;
  _361 = (_354 * saturate(saturate(exp2(log2(mad(_326, 1.1510737f, mad(_325, -0.09804345f, (_324 * -0.052971635f)))) * 2.2f)))) + _358;
  if (_colorGradingParams.w > 0.0f) {
    _366 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
    _383 = (((max(0.0f, (1.0f - _359)) - _359) * _366) + _359);
    _384 = (((max(0.0f, (1.0f - _360)) - _360) * _366) + _360);
    _385 = (((max(0.0f, (1.0f - _361)) - _361) * _366) + _361);
  } else {
    _383 = _359;
    _384 = _360;
    _385 = _361;
  }
  _391 = _userImageAdjust.y + 1.0f;
  _395 = _userImageAdjust.x + 0.5f;
  _396 = ((_383 + -0.5f) * _391) + _395;
  _397 = ((_384 + -0.5f) * _391) + _395;
  _398 = ((_385 + -0.5f) * _391) + _395;
  _428 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _439 = (TEXCOORD.x * 2.0f) + -1.0f;
  _440 = TEXCOORD.y * 2.0f;
  _441 = 1.0f - _440;
  _469 = mad((_projToPrevProj[3].z), 1e-07f, mad((_projToPrevProj[3].y), _441, ((_projToPrevProj[3].x) * _439))) + (_projToPrevProj[3].w);
  _472 = ((mad((_projToPrevProj[0].z), 1e-07f, mad((_projToPrevProj[0].y), _441, ((_projToPrevProj[0].x) * _439))) + (_projToPrevProj[0].w)) / _469) - _439;
  _473 = ((mad((_projToPrevProj[1].z), 1e-07f, mad((_projToPrevProj[1].y), _441, ((_projToPrevProj[1].x) * _439))) + (_projToPrevProj[1].w)) / _469) - _441;
  if (_localToneMappingParams.w > 0.0f) {
    _487 = saturate(1.0f - (sqrt((_473 * _473) + (_472 * _472)) * 2.0f));  // [sem: expr_sat]
  } else {
    _487 = 1.0f;  // [sem: expr_sat]
  }
  _490 = abs(_439);
  _491 = abs(_440 + -1.0f);
  _495 = saturate(1.0f - ((_487 * _postProcessParams.x) * dot(float2(_490, _491), float2(_490, _491))));  // [sem: expr_sat]
  if (!(SV_Position.y < _viewDir.w)) {
    if (!(SV_Position.y >= (_screenSizeAndInvSize.y - _viewDir.w))) {
      _509 = (_495 * exp2(log2(saturate(mad(_colorBlind0.z, _398, mad(_colorBlind0.y, _397, (_colorBlind0.x * _396))))) * _428));
      _510 = (_495 * exp2(log2(saturate(mad(_colorBlind1.z, _398, mad(_colorBlind1.y, _397, (_colorBlind1.x * _396))))) * _428));
      _511 = (_495 * exp2(log2(saturate(mad(_colorBlind2.z, _398, mad(_colorBlind2.y, _397, (_colorBlind2.x * _396))))) * _428));
    } else {
      _509 = 0.0f;
      _510 = 0.0f;
      _511 = 0.0f;
    }
  } else {
    _509 = 0.0f;
    _510 = 0.0f;
    _511 = 0.0f;
  }
  SV_Target.x = _509;
  SV_Target.y = _510;
  SV_Target.z = _511;
  SV_Target.w = _17.w;
  return SV_Target;
}
