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
  float _667;
  float _668;
  float _669;
  float _705;
  float _706;
  float _707;
  float _809;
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
  uint _181;
  uint _182;
  float _187;
  float _217;
  float _219;
  float _221;
  float _235;
  float _236;
  float _237;
  float _239;
  float _246;
  float _247;
  float _248;
  float _283;
  float _284;
  float _285;
  float _288;
  float _296;
  float4 _304;
  float4 _309;
  float4 _314;
  float4 _319;
  float _356;
  float _357;
  float _358;
  float _359;
  float _366;
  float _367;
  float _368;
  float _397;
  float _432;
  float _433;
  float _434;
  float _435;
  float _442;
  float _443;
  float _444;
  float _473;
  float _508;
  float _509;
  float _510;
  float _511;
  float _518;
  float _519;
  float _520;
  float _549;
  float _584;
  float _585;
  float _586;
  float _587;
  float _594;
  float _595;
  float _596;
  float _625;
  float _634;
  float _641;
  float _644;
  float _676;
  float _680;
  float _681;
  float _682;
  float _683;
  float _688;
  float _713;
  float _717;
  float _718;
  float _719;
  float _720;
  float _750;
  float _761;
  float _762;
  float _763;
  float _791;
  float _794;
  float _795;
  float _812;
  float _813;
  float _817;
  bool _826;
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
  _181 = (uint)(_screenSizeAndInvSize.x * saturate(_101));
  _182 = (uint)(_screenSizeAndInvSize.y * saturate(_102));
  _187 = _userImageAdjust.z * _exposure0.x;
  _217 = _187 * _slopeParams.x;
  _219 = _187 * _slopeParams.y;
  _221 = _187 * _slopeParams.z;
  _235 = exp2(log2(max(0.0f, (_offsetParams.x + (_217 * max(0.0f, (((_171 * 1.70505f) - (_172 * 0.62179f)) - (_173 * 0.08326f))))))) * _powerParams.x);
  _236 = exp2(log2(max(0.0f, (_offsetParams.y + (_219 * max(0.0f, (((_172 * 1.1408f) - (_171 * 0.13026f)) - (_173 * 0.01055f))))))) * _powerParams.y);
  _237 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_171 * -0.024f) - (_172 * 0.12897f)) + (_173 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _239 = dot(float3(_235, _236, _237), float3(0.212671f, 0.71516f, 0.072169f));
  _246 = ((_235 - _239) * _powerParams.w) + _239;
  _247 = ((_236 - _239) * _powerParams.w) + _239;
  _248 = ((_237 - _239) * _powerParams.w) + _239;
  // [sem: expr_sat]
  _283 = saturate(saturate((((_toneMapParams0.x * _246) + _toneMapParams0.y) * _246) / ((((_toneMapParams0.z * _246) + _toneMapParams0.w) * _246) + _toneMapParams1.x)));
  // [sem: expr_sat]
  _284 = saturate(saturate((((_toneMapParams0.x * _247) + _toneMapParams0.y) * _247) / ((((_toneMapParams0.z * _247) + _toneMapParams0.w) * _247) + _toneMapParams1.x)));
  // [sem: expr_sat]
  _285 = saturate(saturate((((_toneMapParams0.x * _248) + _toneMapParams0.y) * _248) / ((((_toneMapParams0.z * _248) + _toneMapParams0.w) * _248) + _toneMapParams1.x)));
  _288 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_101, _102));  // [sem: _3__36__0__0__g_depth_sample]
  if (!((_288.x < 1e-07f) || (_288.x == 1.0f))) {
    _296 = select((_postProcessParams.z >= 1.0f), 1.0f, 0.25f);
    _304 = __3__36__0__0__g_sceneColor.Load(int3(_181, ((int)((uint)((uint)(_182)) + (uint)(-1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _309 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_181)) + (uint)(-1))), _182, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _314 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_181)) + (uint)(1))), _182, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _319 = __3__36__0__0__g_sceneColor.Load(int3(_181, ((int)((uint)((uint)(_182)) + (uint)(1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _356 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_304.x * 1.70505f) - (_304.y * 0.62179f)) - (_304.z * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
    _357 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_304.y * 1.1408f) - (_304.x * 0.13026f)) - (_304.z * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
    _358 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_304.x * -0.024f) - (_304.y * 0.12897f)) + (_304.z * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
    _359 = dot(float3(_356, _357, _358), float3(0.212671f, 0.71516f, 0.072169f));
    _366 = ((_356 - _359) * _powerParams.w) + _359;
    _367 = ((_357 - _359) * _powerParams.w) + _359;
    _368 = ((_358 - _359) * _powerParams.w) + _359;
    // [sem: expr_sat]
    _397 = saturate(saturate((((_367 * _toneMapParams0.x) + _toneMapParams0.y) * _367) / ((((_367 * _toneMapParams0.z) + _toneMapParams0.w) * _367) + _toneMapParams1.x)));
    _432 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_309.x * 1.70505f) - (_309.y * 0.62179f)) - (_309.z * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
    _433 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_309.y * 1.1408f) - (_309.x * 0.13026f)) - (_309.z * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
    _434 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_309.x * -0.024f) - (_309.y * 0.12897f)) + (_309.z * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
    _435 = dot(float3(_432, _433, _434), float3(0.212671f, 0.71516f, 0.072169f));
    _442 = ((_432 - _435) * _powerParams.w) + _435;
    _443 = ((_433 - _435) * _powerParams.w) + _435;
    _444 = ((_434 - _435) * _powerParams.w) + _435;
    // [sem: expr_sat]
    _473 = saturate(saturate((((_443 * _toneMapParams0.x) + _toneMapParams0.y) * _443) / ((((_443 * _toneMapParams0.z) + _toneMapParams0.w) * _443) + _toneMapParams1.x)));
    _508 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_314.x * 1.70505f) - (_314.y * 0.62179f)) - (_314.z * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
    _509 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_314.y * 1.1408f) - (_314.x * 0.13026f)) - (_314.z * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
    _510 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_314.x * -0.024f) - (_314.y * 0.12897f)) + (_314.z * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
    _511 = dot(float3(_508, _509, _510), float3(0.212671f, 0.71516f, 0.072169f));
    _518 = ((_508 - _511) * _powerParams.w) + _511;
    _519 = ((_509 - _511) * _powerParams.w) + _511;
    _520 = ((_510 - _511) * _powerParams.w) + _511;
    // [sem: expr_sat]
    _549 = saturate(saturate((((_519 * _toneMapParams0.x) + _toneMapParams0.y) * _519) / ((((_519 * _toneMapParams0.z) + _toneMapParams0.w) * _519) + _toneMapParams1.x)));
    _584 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_319.x * 1.70505f) - (_319.y * 0.62179f)) - (_319.z * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
    _585 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_319.y * 1.1408f) - (_319.x * 0.13026f)) - (_319.z * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
    _586 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_319.x * -0.024f) - (_319.y * 0.12897f)) + (_319.z * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
    _587 = dot(float3(_584, _585, _586), float3(0.212671f, 0.71516f, 0.072169f));
    _594 = ((_584 - _587) * _powerParams.w) + _587;
    _595 = ((_585 - _587) * _powerParams.w) + _587;
    _596 = ((_586 - _587) * _powerParams.w) + _587;
    // [sem: expr_sat]
    _625 = saturate(saturate((((_595 * _toneMapParams0.x) + _toneMapParams0.y) * _595) / ((((_595 * _toneMapParams0.z) + _toneMapParams0.w) * _595) + _toneMapParams1.x)));
    _634 = max(max(_284, _397), max(max(_473, _549), _625));
    _641 = sqrt(saturate(min(min(min(_284, _397), min(min(_473, _549), _625)), (1.0f - _634)) * (1.0f / _634))) * (-1.0f / (((1.0f - _296) * 8.0f) + (_296 * 5.0f)));
    _644 = 1.0f / ((_641 * 4.0f) + 1.0f);
    // [sem: expr_sat]
    _667 = saturate(((_641 * (((saturate(saturate((((_442 * _toneMapParams0.x) + _toneMapParams0.y) * _442) / ((((_442 * _toneMapParams0.z) + _toneMapParams0.w) * _442) + _toneMapParams1.x))) + saturate(saturate((((_366 * _toneMapParams0.x) + _toneMapParams0.y) * _366) / ((((_366 * _toneMapParams0.z) + _toneMapParams0.w) * _366) + _toneMapParams1.x)))) + saturate(saturate((((_518 * _toneMapParams0.x) + _toneMapParams0.y) * _518) / ((((_518 * _toneMapParams0.z) + _toneMapParams0.w) * _518) + _toneMapParams1.x)))) + saturate(saturate((((_594 * _toneMapParams0.x) + _toneMapParams0.y) * _594) / ((((_594 * _toneMapParams0.z) + _toneMapParams0.w) * _594) + _toneMapParams1.x))))) + _283) * _644);
    _668 = saturate(((_641 * (((_473 + _397) + _549) + _625)) + _284) * _644);  // [sem: expr_sat]
    // [sem: expr_sat]
    _669 = saturate(((_641 * (((saturate(saturate((((_444 * _toneMapParams0.x) + _toneMapParams0.y) * _444) / ((((_444 * _toneMapParams0.z) + _toneMapParams0.w) * _444) + _toneMapParams1.x))) + saturate(saturate((((_368 * _toneMapParams0.x) + _toneMapParams0.y) * _368) / ((((_368 * _toneMapParams0.z) + _toneMapParams0.w) * _368) + _toneMapParams1.x)))) + saturate(saturate((((_520 * _toneMapParams0.x) + _toneMapParams0.y) * _520) / ((((_520 * _toneMapParams0.z) + _toneMapParams0.w) * _520) + _toneMapParams1.x)))) + saturate(saturate((((_596 * _toneMapParams0.x) + _toneMapParams0.y) * _596) / ((((_596 * _toneMapParams0.z) + _toneMapParams0.w) * _596) + _toneMapParams1.x))))) + _285) * _644);
  } else {
    _667 = _283;  // [sem: expr_sat]
    _668 = _284;  // [sem: expr_sat]
    _669 = _285;  // [sem: expr_sat]
  }
  _676 = 1.0f - abs(_etcParams.w);
  _680 = saturate(_etcParams.w);  // [sem: expr_sat]
  _681 = (_676 * saturate(_667)) + _680;
  _682 = (_676 * saturate(_668)) + _680;
  _683 = (_676 * saturate(_669)) + _680;
  if (_colorGradingParams.w > 0.0f) {
    _688 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
    _705 = (((max(0.0f, (1.0f - _681)) - _681) * _688) + _681);
    _706 = (((max(0.0f, (1.0f - _682)) - _682) * _688) + _682);
    _707 = (((max(0.0f, (1.0f - _683)) - _683) * _688) + _683);
  } else {
    _705 = _681;
    _706 = _682;
    _707 = _683;
  }
  _713 = _userImageAdjust.y + 1.0f;
  _717 = _userImageAdjust.x + 0.5f;
  _718 = ((_705 + -0.5f) * _713) + _717;
  _719 = ((_706 + -0.5f) * _713) + _717;
  _720 = ((_707 + -0.5f) * _713) + _717;
  _750 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _761 = (TEXCOORD.x * 2.0f) + -1.0f;
  _762 = TEXCOORD.y * 2.0f;
  _763 = 1.0f - _762;
  _791 = mad((_projToPrevProj[3].z), 1e-07f, mad((_projToPrevProj[3].y), _763, ((_projToPrevProj[3].x) * _761))) + (_projToPrevProj[3].w);
  _794 = ((mad((_projToPrevProj[0].z), 1e-07f, mad((_projToPrevProj[0].y), _763, ((_projToPrevProj[0].x) * _761))) + (_projToPrevProj[0].w)) / _791) - _761;
  _795 = ((mad((_projToPrevProj[1].z), 1e-07f, mad((_projToPrevProj[1].y), _763, ((_projToPrevProj[1].x) * _761))) + (_projToPrevProj[1].w)) / _791) - _763;
  if (_localToneMappingParams.w > 0.0f) {
    _809 = saturate(1.0f - (sqrt((_795 * _795) + (_794 * _794)) * 2.0f));  // [sem: expr_sat]
  } else {
    _809 = 1.0f;  // [sem: expr_sat]
  }
  _812 = abs(_761);
  _813 = abs(_762 + -1.0f);
  _817 = saturate(1.0f - ((_809 * _postProcessParams.x) * dot(float2(_812, _813), float2(_812, _813))));  // [sem: expr_sat]
  _826 = (!(SV_Position.y < _viewDir.w)) && (!(SV_Position.y >= (_screenSizeAndInvSize.y - _viewDir.w)));
  SV_Target.x = select(_826, (_817 * exp2(log2(saturate(mad(_colorBlind0.z, _720, mad(_colorBlind0.y, _719, (_colorBlind0.x * _718))))) * _750)), 0.0f);
  SV_Target.y = select(_826, (_817 * exp2(log2(saturate(mad(_colorBlind1.z, _720, mad(_colorBlind1.y, _719, (_colorBlind1.x * _718))))) * _750)), 0.0f);
  SV_Target.z = select(_826, (_817 * exp2(log2(saturate(mad(_colorBlind2.z, _720, mad(_colorBlind2.y, _719, (_colorBlind2.x * _718))))) * _750)), 0.0f);
  SV_Target.w = _106;
  return SV_Target;
}
