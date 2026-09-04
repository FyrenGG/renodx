struct PostProcessWaterExitStruct {
  float _waterStreakProgress;
  float _waterDropletProgress;
  uint _waterTexture;
};


Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t63, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t12, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t18, space36);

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

cbuffer __3__1__0__0__PostProcessMaterialIndex : register(b2, space1) {
  int _materialIndex : packoffset(c000.x);
  int _passIndex : packoffset(c000.y);
};

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b47, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};

struct BindlessParameters_PostProcessWaterExit {
  PostProcessWaterExitStruct BindlessParameters_PostProcessWaterExit;
};

typedef BindlessParameters_PostProcessWaterExit BindlessParameters_PostProcessWaterExit_t;
ConstantBuffer<BindlessParameters_PostProcessWaterExit_t> BindlessParameters_PostProcessWaterExit[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  float4 _23;
  float _33;
  float _34;
  float _35;
  float _57;
  float _58;
  float _59;
  float4 _62;
  float _73;
  float _74;
  float _75;
  int _100;
  float _108;
  float _115;
  float _122;
  float _124;
  float _126;
  uint _128;
  float _142;
  float _347;
  float _348;
  float _349;
  float _442;
  float _443;
  float _444;
  float _498;
  float _499;
  float _500;
  float _519;
  float _520;
  float _521;
  float _551;
  float _552;
  float _553;
  float _567;
  float _568;
  float _569;
  bool _145;
  float _151;
  float _200;
  float _201;
  float _202;
  float _204;
  float _211;
  float _212;
  float _213;
  float _232;
  float _233;
  float _234;
  float _235;
  float _236;
  float _237;
  float _238;
  float _239;
  float _240;
  float _286;
  float _287;
  float _288;
  float _289;
  float _290;
  float _291;
  float _292;
  float _309;
  float _310;
  float _311;
  float _312;
  float _318;
  float _321;
  float _328;
  float _329;
  float _330;
  float _359;
  float _384;
  float _385;
  float _386;
  float _405;
  float _406;
  float _407;
  float _413;
  float _417;
  float _418;
  float _419;
  float _420;
  float _425;
  float _450;
  float _454;
  float _455;
  float _456;
  float _457;
  float _487;
  float _509;
  float _510;
  float _514;
  float _558;
  float _579;
  float _580;
  float _581;
  _23 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _33 = (pow(_23.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _34 = (pow(_23.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _35 = (pow(_23.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _57 = exp2(log2(max(0.0f, (_33 + -0.8359375f)) / (18.851562f - (_33 * 18.6875f))) * 6.277395f);
  _58 = exp2(log2(max(0.0f, (_34 + -0.8359375f)) / (18.851562f - (_34 * 18.6875f))) * 6.277395f);
  _59 = exp2(log2(max(0.0f, (_35 + -0.8359375f)) / (18.851562f - (_35 * 18.6875f))) * 6.277395f);
  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
  _62 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
  _73 = (pow(_62.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  _74 = (pow(_62.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  _75 = (pow(_62.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  _100 = WaveReadLaneFirst(_materialIndex);
  _108 = WaveReadLaneFirst(BindlessParameters_PostProcessWaterExit[((int)((uint)((uint)(select(((uint)_100 < (uint)170000), _100, 0))) + (uint)(0)))].BindlessParameters_PostProcessWaterExit._waterStreakProgress);
  _115 = saturate((1.0f - abs((_108 * 2.0f) + -1.0f)) * 8.0f) * _62.w;
  _122 = (_115 * (exp2(log2(max(0.0f, (_73 + -0.8359375f)) / (18.851562f - (_73 * 18.6875f))) * 6.277395f) - _57)) + _57;
  _124 = (_115 * (exp2(log2(max(0.0f, (_74 + -0.8359375f)) / (18.851562f - (_74 * 18.6875f))) * 6.277395f) - _58)) + _58;
  _126 = (_115 * (exp2(log2(max(0.0f, (_75 + -0.8359375f)) / (18.851562f - (_75 * 18.6875f))) * 6.277395f) - _59)) + _59;
  _128 = (uint)(SV_Position.y);
  if (_etcParams.y == 1.0f) {
    _142 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _128, 0)))).x) & 127)))) + 0.5f);
  } else {
    _142 = 1.0f;
  }
  _145 = (_localToneMappingParams.w > 0.0f);
  if (_145) {
    _151 = _userImageAdjust.z * _exposure0.x;
    _200 = exp2(log2(max(0.0f, (((_151 * max(0.0f, (((_122 * 17050.5f) - (_124 * 6217.9f)) - (_126 * 832.6f)))) * _slopeParams.x) + _offsetParams.x))) * _powerParams.x);
    _201 = exp2(log2(max(0.0f, (((max(0.0f, (((_124 * 11408.0f) - (_122 * 1302.6001f)) - (_126 * 105.5f))) * _151) * _slopeParams.y) + _offsetParams.y))) * _powerParams.y);
    _202 = exp2(log2(max(0.0f, (((max(0.0f, (((_122 * -240.0f) - (_124 * 1289.7f)) + (_126 * 11529.699f))) * _151) * _slopeParams.z) + _offsetParams.z))) * _powerParams.z);
    _204 = dot(float3(_200, _201, _202), float3(0.212671f, 0.71516f, 0.072169f));
    _211 = ((_200 - _204) * _powerParams.w) + _204;
    _212 = ((_201 - _204) * _powerParams.w) + _204;
    _213 = ((_202 - _204) * _powerParams.w) + _204;
    _232 = min(max(log2(mad(_213, 0.079223745f, mad(_212, 0.0784336f, (_211 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _233 = min(max(log2(mad(_213, 0.07916613f, mad(_212, 0.87846863f, (_211 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _234 = min(max(log2(mad(_213, 0.879143f, mad(_212, 0.0784336f, (_211 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _235 = _232 * 0.060606062f;
    _236 = _233 * 0.060606062f;
    _237 = _234 * 0.060606062f;
    _238 = _235 * _235;
    _239 = _236 * _236;
    _240 = _237 * _237;
    _286 = min(0.0f, (-0.0f - (((_232 * 0.0072181816f) + ((_238 * 0.4298f) + (((_238 * _238) * ((31.96f - (_232 * 2.4327273f)) + (_238 * 15.5f))) - ((_232 * 0.41624245f) * _238)))) + -0.00232f)));
    _287 = min(0.0f, (-0.0f - (((_233 * 0.0072181816f) + ((_239 * 0.4298f) + (((_239 * _239) * ((31.96f - (_233 * 2.4327273f)) + (_239 * 15.5f))) - ((_233 * 0.41624245f) * _239)))) + -0.00232f)));
    _288 = min(0.0f, (-0.0f - (((_234 * 0.0072181816f) + ((_240 * 0.4298f) + (((_240 * _240) * ((31.96f - (_234 * 2.4327273f)) + (_240 * 15.5f))) - ((_234 * 0.41624245f) * _240)))) + -0.00232f)));
    _289 = -0.0f - _286;
    _290 = -0.0f - _287;
    _291 = -0.0f - _288;
    _292 = dot(float3(_289, _290, _291), float3(0.2126f, 0.7152f, 0.0722f));
    if (_nightToneParm == 1) {
      _309 = exp2(exp2(log2(abs((_time.w * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _310 = -0.79999995f / _309;
      _311 = -1.2f / _309;
      _312 = 0.20000005f / _309;
      _318 = saturate((_exposure2.x + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _321 = saturate((_exposure2.x + -0.1f) * 2.0f);  // [sem: expr_sat]
      _328 = (_310 + 1.4f) + (_321 * (-0.39999998f - _310));
      _329 = (_311 + 1.6f) + (_321 * (-0.6f - _311));
      _330 = (_312 + 0.9f) + (_321 * (0.5f - _312));
      _347 = (lerp(_329, 1.2f, _318));  // [sem: blended]
      _348 = (lerp(_328, 1.0f, _318));  // [sem: blended]
      _349 = (lerp(_330, 1.4f, _318));  // [sem: blended]
    } else {
      _347 = ((saturate((_exposure2.x + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _348 = 1.0f;  // [sem: blended]
      _349 = 1.4f;  // [sem: blended]
    }
    _359 = 1.0f - _347;
    _384 = ((exp2(log2(((saturate((_286 * _286) * _289) * _359) + _347) * _289) * _348) - _292) * _349) + _292;
    _385 = ((exp2(log2(((saturate((_287 * _287) * _290) * _359) + _347) * _290) * _348) - _292) * _349) + _292;
    _386 = ((exp2(log2(((saturate((_288 * _288) * _291) * _359) + _347) * _291) * _348) - _292) * _349) + _292;
    _405 = saturate(exp2(log2(mad(_386, -0.09902974f, mad(_385, -0.09802088f, (_384 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _406 = saturate(exp2(log2(mad(_386, -0.098961174f, mad(_385, 1.1519032f, (_384 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _407 = saturate(exp2(log2(mad(_386, 1.1510737f, mad(_385, -0.09804345f, (_384 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    if (_etcParams.z == 0.0f) {
      _413 = 1.0f - abs(_etcParams.w);
      _417 = saturate(_etcParams.w);  // [sem: expr_sat]
      _418 = (_413 * _405) + _417;
      _419 = (_413 * _406) + _417;
      _420 = (_413 * _407) + _417;
      if (_colorGradingParams.w > 0.0f) {
        _425 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
        _442 = (((max(0.0f, (1.0f - _418)) - _418) * _425) + _418);
        _443 = (((max(0.0f, (1.0f - _419)) - _419) * _425) + _419);
        _444 = (((max(0.0f, (1.0f - _420)) - _420) * _425) + _420);
      } else {
        _442 = _418;
        _443 = _419;
        _444 = _420;
      }
      _450 = _userImageAdjust.y + 1.0f;
      _454 = _userImageAdjust.x + 0.5f;
      _455 = ((_442 + -0.5f) * _450) + _454;
      _456 = ((_443 + -0.5f) * _450) + _454;
      _457 = ((_444 + -0.5f) * _450) + _454;
      _487 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _498 = exp2(log2(saturate(mad(_colorBlind0.z, _457, mad(_colorBlind0.y, _456, (_colorBlind0.x * _455))))) * _487);
      _499 = exp2(log2(saturate(mad(_colorBlind1.z, _457, mad(_colorBlind1.y, _456, (_colorBlind1.x * _455))))) * _487);
      _500 = exp2(log2(saturate(mad(_colorBlind2.z, _457, mad(_colorBlind2.y, _456, (_colorBlind2.x * _455))))) * _487);
    } else {
      _498 = _405;
      _499 = _406;
      _500 = _407;
    }
  } else {
    _498 = (_122 * 10000.0f);
    _499 = (_124 * 10000.0f);
    _500 = (_126 * 10000.0f);
  }
  if (_etcParams.y > 1.0f) {
    _509 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _510 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _514 = saturate(1.0f - (dot(float2(_509, _510), float2(_509, _510)) * saturate(_etcParams.y + -1.0f)));  // [sem: expr_sat]
    _519 = (_514 * _498);
    _520 = (_514 * _499);
    _521 = (_514 * _500);
  } else {
    _519 = _498;
    _520 = _499;
    _521 = _500;
  }
  if (_145 && (_etcParams.z > 0.0f)) {
    _551 = select((_519 <= 0.0031308f), (_519 * 12.92f), (((pow(_519, 0.41666666f)) * 1.055f) + -0.055f));
    _552 = select((_520 <= 0.0031308f), (_520 * 12.92f), (((pow(_520, 0.41666666f)) * 1.055f) + -0.055f));
    _553 = select((_521 <= 0.0031308f), (_521 * 12.92f), (((pow(_521, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _551 = _519;
    _552 = _520;
    _553 = _521;
  }
  if (!(!(_etcParams.y >= 1.0f))) {
    _558 = (float)((uint)((uint)(_128)));
    if (!(_558 < _viewDir.w)) {
      if (!(_558 >= (_screenSizeAndInvSize.y - _viewDir.w))) {
        _567 = _551;
        _568 = _552;
        _569 = _553;
      } else {
        _567 = 0.0f;
        _568 = 0.0f;
        _569 = 0.0f;
      }
    } else {
      _567 = 0.0f;
      _568 = 0.0f;
      _569 = 0.0f;
    }
  } else {
    _567 = _551;
    _568 = _552;
    _569 = _553;
  }
  _579 = exp2(log2(_567 * 0.0001f) * 0.15930176f);
  _580 = exp2(log2(_568 * 0.0001f) * 0.15930176f);
  _581 = exp2(log2(_569 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_579 * 18.6875f) + 1.0f)) * ((_579 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_580 * 18.6875f) + 1.0f)) * ((_580 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_581 * 18.6875f) + 1.0f)) * ((_581 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _142;
  return SV_Target;
}
