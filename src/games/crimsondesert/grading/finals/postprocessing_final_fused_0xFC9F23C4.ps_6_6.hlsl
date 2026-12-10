Texture3D<float4> __3__36__0__0__g_displayRenderingTransformLUT : register(t145, space36);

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
  float _15;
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
  float _521;
  float _649;
  float _650;
  float _651;
  float _733;
  float _791;
  float _792;
  float _793;
  float _19;
  float _20;
  float _21;
  float _24;
  float _25;
  float _26;
  float _27;
  float _28;
  float _42;
  float _60;
  float _61;
  float4 _85;
  float4 _93;
  float _106;
  float _127;
  float _134;
  float _135;
  float _136;
  float _140;
  float _145;
  float _149;
  float _154;
  float _158;
  float _164;
  float _173;
  float _176;
  float _177;
  float _196;
  float _197;
  float _198;
  float _200;
  float _201;
  float _202;
  float _204;
  float _205;
  float _206;
  float _207;
  float _209;
  float _211;
  float _225;
  float _226;
  float _227;
  float _228;
  float _229;
  float _248;
  float _249;
  float _250;
  float4 _280;
  float _285;
  float _286;
  float _287;
  float _288;
  float _322;
  float _323;
  float _324;
  float _325;
  float _344;
  float _345;
  float _346;
  float4 _374;
  float _381;
  float _385;
  float _386;
  float _387;
  float _388;
  float _389;
  float _423;
  float _424;
  float _425;
  float _426;
  float _445;
  float _446;
  float _447;
  float4 _475;
  float _482;
  float _483;
  float _484;
  float _485;
  float _486;
  float _487;
  float _494;
  float _495;
  float _496;
  float _498;
  float _510;
  float _512;
  float _522;
  float _523;
  float _524;
  float _558;
  float _559;
  float _560;
  float _561;
  float _580;
  float _581;
  float _582;
  float4 _610;
  float _618;
  float _620;
  float _624;
  float _625;
  float _626;
  float _627;
  float _629;
  float _632;
  float _658;
  float _659;
  float _660;
  float _686;
  float _687;
  float _688;
  float _690;
  float _691;
  float _692;
  float _694;
  float _695;
  float _696;
  float _698;
  float _699;
  float _700;
  float _702;
  float _703;
  float _704;
  float _716;
  float _719;
  float _720;
  float _721;
  float _722;
  float _736;
  float _737;
  float _741;
  float _751;
  float _752;
  float _753;
  float _782;
  float _786;
  _15 = _postProcessParams1.z;
  if (_15 > 0.0f) {
    _19 = _screenSizeAndInvSize.y;
    _20 = _screenSizeAndInvSize.z;
    _21 = _postProcessParams1.x;
    _24 = ((_21 * 0.5f) * _19) * _20;
    _25 = _postProcessParams1.y;
    _26 = _25 * -0.5f;
    _27 = _screenSizeAndInvSize.w;
    _28 = _postProcessParams1.w;
    [branch]
    if (_28 > 0.5f) {
      _42 = 1.0f - (max(max(max((abs(_24) - (_20 * 4.0f)), 0.0f), max((abs(_26) - (_27 * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _81 = min(max(((0.5f - _24) + (_42 * (TEXCOORD.x + -0.5f))), _20), (1.0f - _20));
      _82 = min(max(((0.5f - _26) + (_42 * (TEXCOORD.y + -0.5f))), _27), (1.0f - _27));
    } else {
      _60 = 1.0f - (_20 * 2.0f);
      _61 = 1.0f - (_27 * 2.0f);
      _81 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _20) - _24) / _60))) * _60) + _20);
      _82 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _26) - _27) / _61))) * _61) + _27);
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
  _106 = _postProcessParams.w;
  if (_106 > 0.0f) {
    _124 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_106 * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _99), _100), 0.0f))).x);
    _125 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_99, ((_106 * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _100)), 0.0f))).z);
  } else {
    _124 = _101;
    _125 = _103;
  }
  _127 = _slopeParams.w;
  if (_127 > 0.0f) {
    _134 = _time.x;
    _135 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _134;
    _136 = _135 * 0.7692308f;
    _140 = frac(abs(_136));
    _145 = _135 * 0.08130081f;
    _149 = frac(abs(_145));
    _154 = ((select((_145 >= (-0.0f - _145)), _149, (-0.0f - _149)) * 1230.0f) + 10.0f) * ((select((_136 >= (-0.0f - _136)), _140, (-0.0f - _140)) * 13.0f) + 1.0f);
    _158 = frac(abs(_154));
    _164 = ((0.0075000525f - (select((_154 >= (-0.0f - _154)), _158, (-0.0f - _158)) * 0.15f)) * _127) + 1.0f;
    _169 = (_164 * _124);
    _170 = (_164 * _102);
    _171 = (_164 * _125);
  } else {
    _169 = _124;
    _170 = _102;
    _171 = _125;
  }
  _173 = _exposure0.x;
  _176 = _userImageAdjust.z;
  _177 = (_173 * 0.65f) * _176;
  _196 = _slopeParams.x;
  _197 = _slopeParams.y;
  _198 = _slopeParams.z;
  _200 = _offsetParams.x;
  _201 = _offsetParams.y;
  _202 = _offsetParams.z;
  _204 = _powerParams.x;
  _205 = _powerParams.y;
  _206 = _powerParams.z;
  _207 = _177 * _196;
  _209 = _177 * _197;
  _211 = _177 * _198;
  _225 = exp2(log2(max(0.0f, (_200 + (_207 * max(0.0f, (((_169 * 1.70505f) - (_170 * 0.62179f)) - (_171 * 0.08326f))))))) * _204);
  _226 = exp2(log2(max(0.0f, (_201 + (_209 * max(0.0f, (((_170 * 1.1408f) - (_169 * 0.13026f)) - (_171 * 0.01055f))))))) * _205);
  _227 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_169 * -0.024f) - (_170 * 0.12897f)) + (_171 * 1.15297f)))) + _202))) * _206);
  _228 = _powerParams.w;
  _229 = dot(float3(_225, _226, _227), float3(0.212671f, 0.71516f, 0.072169f));
  _248 = exp2(log2((lerp(_229, _225, _228)) * 0.00035099997f) * 0.15930176f);
  _249 = exp2(log2((lerp(_229, _226, _228)) * 0.00035099997f) * 0.15930176f);
  _250 = exp2(log2((lerp(_229, _227, _228)) * 0.00035099997f) * 0.15930176f);
  // [sem: _3__36__0__0__g_displayRenderingTransformLUT_sampleLod]
  _280 = __3__36__0__0__g_displayRenderingTransformLUT.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(exp2(log2((1.0f / ((_248 * 18.6875f) + 1.0f)) * ((_248 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_249 * 18.6875f) + 1.0f)) * ((_249 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_250 * 18.6875f) + 1.0f)) * ((_250 * 18.851562f) + 0.8359375f)) * 78.84375f)), 0.0f);
  _285 = _localToneMappingParams.x;
  _286 = _285 * _169;
  _287 = _285 * _170;
  _288 = _285 * _171;
  _322 = exp2(log2(max(0.0f, ((_207 * max(0.0f, (((_286 * 1.70505f) - (_287 * 0.62179f)) - (_288 * 0.08326f)))) + _200))) * _204);
  _323 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_287 * 1.1408f) - (_286 * 0.13026f)) - (_288 * 0.01055f)))) + _201))) * _205);
  _324 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_286 * -0.024f) - (_287 * 0.12897f)) + (_288 * 1.15297f)))) + _202))) * _206);
  _325 = dot(float3(_322, _323, _324), float3(0.212671f, 0.71516f, 0.072169f));
  _344 = exp2(log2((lerp(_325, _322, _228)) * 0.00035099997f) * 0.15930176f);
  _345 = exp2(log2((lerp(_325, _323, _228)) * 0.00035099997f) * 0.15930176f);
  _346 = exp2(log2((lerp(_325, _324, _228)) * 0.00035099997f) * 0.15930176f);
  // [sem: _3__36__0__0__g_displayRenderingTransformLUT_sampleLod]
  _374 = __3__36__0__0__g_displayRenderingTransformLUT.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(exp2(log2((1.0f / ((_344 * 18.6875f) + 1.0f)) * ((_344 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_345 * 18.6875f) + 1.0f)) * ((_345 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_346 * 18.6875f) + 1.0f)) * ((_346 * 18.851562f) + 0.8359375f)) * 78.84375f)), 0.0f);
  _381 = dot(float3(saturate(_374.x), saturate(_374.y), saturate(_374.z)), float3(0.1f, 0.7f, 0.2f));
  _385 = dot(float3(saturate(_280.x), saturate(_280.y), saturate(_280.z)), float3(0.1f, 0.7f, 0.2f));
  _386 = _localToneMappingParams.y;
  _387 = _386 * _169;
  _388 = _386 * _170;
  _389 = _386 * _171;
  _423 = exp2(log2(max(0.0f, ((_207 * max(0.0f, (((_387 * 1.70505f) - (_388 * 0.62179f)) - (_389 * 0.08326f)))) + _200))) * _204);
  _424 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_388 * 1.1408f) - (_387 * 0.13026f)) - (_389 * 0.01055f)))) + _201))) * _205);
  _425 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_387 * -0.024f) - (_388 * 0.12897f)) + (_389 * 1.15297f)))) + _202))) * _206);
  _426 = dot(float3(_423, _424, _425), float3(0.212671f, 0.71516f, 0.072169f));
  _445 = exp2(log2((lerp(_426, _423, _228)) * 0.00035099997f) * 0.15930176f);
  _446 = exp2(log2((lerp(_426, _424, _228)) * 0.00035099997f) * 0.15930176f);
  _447 = exp2(log2((lerp(_426, _425, _228)) * 0.00035099997f) * 0.15930176f);
  // [sem: _3__36__0__0__g_displayRenderingTransformLUT_sampleLod]
  _475 = __3__36__0__0__g_displayRenderingTransformLUT.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(exp2(log2((1.0f / ((_445 * 18.6875f) + 1.0f)) * ((_445 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_446 * 18.6875f) + 1.0f)) * ((_446 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_447 * 18.6875f) + 1.0f)) * ((_447 * 18.851562f) + 0.8359375f)) * 78.84375f)), 0.0f);
  _482 = dot(float3(saturate(_475.x), saturate(_475.y), saturate(_475.z)), float3(0.1f, 0.7f, 0.2f));
  _483 = _381 + -0.5f;
  _484 = _385 + -0.5f;
  _485 = _482 + -0.5f;
  _486 = _localToneMappingParams.z;
  _487 = _486 * -0.7213475f;
  _494 = exp2((_483 * _483) * _487);
  _495 = exp2((_484 * _484) * _487);
  _496 = exp2((_485 * _485) * _487);
  _498 = dot(float3(_494, _495, _496), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _510 = dot(float3(max(_280.x, 0.0f), max(_280.y, 0.0f), max(_280.z, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _512 = max(dot(float3(((_494 / _498) * _381), ((_495 / _498) * _385), ((_496 / _498) * _482)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _510;
  if (!(_510 > 0.007f)) {
    _521 = ((((_510 * _510) * 20408.16f) * (_512 + -1.0f)) + 1.0f);
  } else {
    _521 = _512;
  }
  _522 = _521 * _169;
  _523 = _521 * _170;
  _524 = _521 * _171;
  _558 = exp2(log2(max(0.0f, ((_207 * max(0.0f, (((_522 * 1.70505f) - (_523 * 0.62179f)) - (_524 * 0.08326f)))) + _200))) * _204);
  _559 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_523 * 1.1408f) - (_522 * 0.13026f)) - (_524 * 0.01055f)))) + _201))) * _205);
  _560 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_522 * -0.024f) - (_523 * 0.12897f)) + (_524 * 1.15297f)))) + _202))) * _206);
  _561 = dot(float3(_558, _559, _560), float3(0.212671f, 0.71516f, 0.072169f));
  _580 = exp2(log2((lerp(_561, _558, _228)) * 0.00035099997f) * 0.15930176f);
  _581 = exp2(log2((lerp(_561, _559, _228)) * 0.00035099997f) * 0.15930176f);
  _582 = exp2(log2((lerp(_561, _560, _228)) * 0.00035099997f) * 0.15930176f);
  // [sem: _3__36__0__0__g_displayRenderingTransformLUT_sampleLod]
  _610 = __3__36__0__0__g_displayRenderingTransformLUT.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(exp2(log2((1.0f / ((_580 * 18.6875f) + 1.0f)) * ((_580 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_581 * 18.6875f) + 1.0f)) * ((_581 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_582 * 18.6875f) + 1.0f)) * ((_582 * 18.851562f) + 0.8359375f)) * 78.84375f)), 0.0f);
  _618 = _etcParams.w;
  _620 = 1.0f - abs(_618);
  _624 = saturate(_618);  // [sem: _618_sat]
  _625 = (_620 * max(_610.x, 0.0f)) + _624;
  _626 = (_620 * max(_610.y, 0.0f)) + _624;
  _627 = (_620 * max(_610.z, 0.0f)) + _624;
  _629 = _colorGradingParams.w;
  if (_629 > 0.0f) {
    _632 = saturate(_629);  // [sem: _629_sat]
    _649 = (((max(0.0f, (1.0f - _625)) - _625) * _632) + _625);
    _650 = (((max(0.0f, (1.0f - _626)) - _626) * _632) + _626);
    _651 = (((max(0.0f, (1.0f - _627)) - _627) * _632) + _627);
  } else {
    _649 = _625;
    _650 = _626;
    _651 = _627;
  }
  _658 = (pow(_649, 0.012683313f));
  _659 = (pow(_650, 0.012683313f));
  _660 = (pow(_651, 0.012683313f));
  _686 = (TEXCOORD.x * 2.0f) + -1.0f;
  _687 = TEXCOORD.y * 2.0f;
  _688 = 1.0f - _687;
  _690 = _projToPrevProj[0].x;
  _691 = _projToPrevProj[1].x;
  _692 = _projToPrevProj[3].x;
  _694 = _projToPrevProj[0].y;
  _695 = _projToPrevProj[1].y;
  _696 = _projToPrevProj[3].y;
  _698 = _projToPrevProj[0].z;
  _699 = _projToPrevProj[1].z;
  _700 = _projToPrevProj[3].z;
  _702 = _projToPrevProj[0].w;
  _703 = _projToPrevProj[1].w;
  _704 = _projToPrevProj[3].w;
  _716 = mad(_700, 1e-07f, mad(_696, _688, (_692 * _686))) + _704;
  _719 = ((mad(_698, 1e-07f, mad(_694, _688, (_690 * _686))) + _702) / _716) - _686;
  _720 = ((mad(_699, 1e-07f, mad(_695, _688, (_691 * _686))) + _703) / _716) - _688;
  _721 = _postProcessParams.x;
  _722 = _localToneMappingParams.w;
  if (_722 > 0.0f) {
    _733 = saturate(1.0f - (sqrt((_720 * _720) + (_719 * _719)) * 2.0f));  // [sem: expr_sat]
  } else {
    _733 = 1.0f;  // [sem: expr_sat]
  }
  _736 = abs(_686);
  _737 = abs(_687 + -1.0f);
  _741 = saturate(1.0f - ((_733 * _721) * dot(float2(_736, _737), float2(_736, _737))));  // [sem: expr_sat]
  _751 = exp2(log2(_741 * exp2(log2(max(0.0f, (_658 + -0.8359375f)) / (18.851562f - (_658 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _752 = exp2(log2(_741 * exp2(log2(max(0.0f, (_659 + -0.8359375f)) / (18.851562f - (_659 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _753 = exp2(log2(_741 * exp2(log2(max(0.0f, (_660 + -0.8359375f)) / (18.851562f - (_660 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _782 = _viewDir.w;
  if (!(SV_Position.y < _782)) {
    _786 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_786 - _782))) {
      _791 = exp2(log2((1.0f / ((_751 * 18.6875f) + 1.0f)) * ((_751 * 18.851562f) + 0.8359375f)) * 78.84375f);
      _792 = exp2(log2((1.0f / ((_752 * 18.6875f) + 1.0f)) * ((_752 * 18.851562f) + 0.8359375f)) * 78.84375f);
      _793 = exp2(log2((1.0f / ((_753 * 18.6875f) + 1.0f)) * ((_753 * 18.851562f) + 0.8359375f)) * 78.84375f);
    } else {
      _791 = 0.0f;
      _792 = 0.0f;
      _793 = 0.0f;
    }
  } else {
    _791 = 0.0f;
    _792 = 0.0f;
    _793 = 0.0f;
  }
  SV_Target.x = _791;
  SV_Target.y = _792;
  SV_Target.z = _793;
  SV_Target.w = _104;
  return SV_Target;
}
