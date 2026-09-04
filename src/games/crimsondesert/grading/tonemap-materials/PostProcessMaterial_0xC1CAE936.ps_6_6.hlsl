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
  float4 _29;
  int _34;
  float _42;
  float _49;
  float _56;
  float _57;
  float _58;
  uint _59;
  float _73;
  float _278;
  float _279;
  float _280;
  float _373;
  float _374;
  float _375;
  float _429;
  float _430;
  float _431;
  float _450;
  float _451;
  float _452;
  float _482;
  float _483;
  float _484;
  float _498;
  float _499;
  float _500;
  bool _76;
  float _82;
  float _131;
  float _132;
  float _133;
  float _135;
  float _142;
  float _143;
  float _144;
  float _163;
  float _164;
  float _165;
  float _166;
  float _167;
  float _168;
  float _169;
  float _170;
  float _171;
  float _217;
  float _218;
  float _219;
  float _220;
  float _221;
  float _222;
  float _223;
  float _240;
  float _241;
  float _242;
  float _243;
  float _249;
  float _252;
  float _259;
  float _260;
  float _261;
  float _290;
  float _315;
  float _316;
  float _317;
  float _336;
  float _337;
  float _338;
  float _344;
  float _348;
  float _349;
  float _350;
  float _351;
  float _356;
  float _381;
  float _385;
  float _386;
  float _387;
  float _388;
  float _418;
  float _440;
  float _441;
  float _445;
  float _489;
  _23 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
  _29 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
  _34 = WaveReadLaneFirst(_materialIndex);
  _42 = WaveReadLaneFirst(BindlessParameters_PostProcessWaterExit[((int)((uint)((uint)(select(((uint)_34 < (uint)170000), _34, 0))) + (uint)(0)))].BindlessParameters_PostProcessWaterExit._waterStreakProgress);
  _49 = saturate((1.0f - abs((_42 * 2.0f) + -1.0f)) * 8.0f) * _29.w;
  _56 = (_49 * (_29.x - _23.x)) + _23.x;
  _57 = (_49 * (_29.y - _23.y)) + _23.y;
  _58 = (_49 * (_29.z - _23.z)) + _23.z;
  _59 = (uint)(SV_Position.y);
  if (_etcParams.y == 1.0f) {
    _73 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _59, 0)))).x) & 127)))) + 0.5f);
  } else {
    _73 = 1.0f;
  }
  _76 = (_localToneMappingParams.w > 0.0f);
  if (_76) {
    _82 = _userImageAdjust.z * _exposure0.x;
    _131 = exp2(log2(max(0.0f, (((_82 * max(0.0f, (((_56 * 1.70505f) - (_57 * 0.62179f)) - (_58 * 0.08326f)))) * _slopeParams.x) + _offsetParams.x))) * _powerParams.x);
    _132 = exp2(log2(max(0.0f, (((max(0.0f, (((_57 * 1.1408f) - (_56 * 0.13026f)) - (_58 * 0.01055f))) * _82) * _slopeParams.y) + _offsetParams.y))) * _powerParams.y);
    _133 = exp2(log2(max(0.0f, (((max(0.0f, (((_56 * -0.024f) - (_57 * 0.12897f)) + (_58 * 1.15297f))) * _82) * _slopeParams.z) + _offsetParams.z))) * _powerParams.z);
    _135 = dot(float3(_131, _132, _133), float3(0.212671f, 0.71516f, 0.072169f));
    _142 = ((_131 - _135) * _powerParams.w) + _135;
    _143 = ((_132 - _135) * _powerParams.w) + _135;
    _144 = ((_133 - _135) * _powerParams.w) + _135;
    _163 = min(max(log2(mad(_144, 0.079223745f, mad(_143, 0.0784336f, (_142 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _164 = min(max(log2(mad(_144, 0.07916613f, mad(_143, 0.87846863f, (_142 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _165 = min(max(log2(mad(_144, 0.879143f, mad(_143, 0.0784336f, (_142 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _166 = _163 * 0.060606062f;
    _167 = _164 * 0.060606062f;
    _168 = _165 * 0.060606062f;
    _169 = _166 * _166;
    _170 = _167 * _167;
    _171 = _168 * _168;
    _217 = min(0.0f, (-0.0f - (((_163 * 0.0072181816f) + ((_169 * 0.4298f) + (((_169 * _169) * ((31.96f - (_163 * 2.4327273f)) + (_169 * 15.5f))) - ((_163 * 0.41624245f) * _169)))) + -0.00232f)));
    _218 = min(0.0f, (-0.0f - (((_164 * 0.0072181816f) + ((_170 * 0.4298f) + (((_170 * _170) * ((31.96f - (_164 * 2.4327273f)) + (_170 * 15.5f))) - ((_164 * 0.41624245f) * _170)))) + -0.00232f)));
    _219 = min(0.0f, (-0.0f - (((_165 * 0.0072181816f) + ((_171 * 0.4298f) + (((_171 * _171) * ((31.96f - (_165 * 2.4327273f)) + (_171 * 15.5f))) - ((_165 * 0.41624245f) * _171)))) + -0.00232f)));
    _220 = -0.0f - _217;
    _221 = -0.0f - _218;
    _222 = -0.0f - _219;
    _223 = dot(float3(_220, _221, _222), float3(0.2126f, 0.7152f, 0.0722f));
    if (_nightToneParm == 1) {
      _240 = exp2(exp2(log2(abs((_time.w * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _241 = -0.79999995f / _240;
      _242 = -1.2f / _240;
      _243 = 0.20000005f / _240;
      _249 = saturate((_exposure2.x + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _252 = saturate((_exposure2.x + -0.1f) * 2.0f);  // [sem: expr_sat]
      _259 = (_241 + 1.4f) + (_252 * (-0.39999998f - _241));
      _260 = (_242 + 1.6f) + (_252 * (-0.6f - _242));
      _261 = (_243 + 0.9f) + (_252 * (0.5f - _243));
      _278 = (lerp(_260, 1.2f, _249));  // [sem: blended]
      _279 = (lerp(_259, 1.0f, _249));  // [sem: blended]
      _280 = (lerp(_261, 1.4f, _249));  // [sem: blended]
    } else {
      _278 = ((saturate((_exposure2.x + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _279 = 1.0f;  // [sem: blended]
      _280 = 1.4f;  // [sem: blended]
    }
    _290 = 1.0f - _278;
    _315 = ((exp2(log2(((saturate((_217 * _217) * _220) * _290) + _278) * _220) * _279) - _223) * _280) + _223;
    _316 = ((exp2(log2(((saturate((_218 * _218) * _221) * _290) + _278) * _221) * _279) - _223) * _280) + _223;
    _317 = ((exp2(log2(((saturate((_219 * _219) * _222) * _290) + _278) * _222) * _279) - _223) * _280) + _223;
    _336 = saturate(exp2(log2(mad(_317, -0.09902974f, mad(_316, -0.09802088f, (_315 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _337 = saturate(exp2(log2(mad(_317, -0.098961174f, mad(_316, 1.1519032f, (_315 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _338 = saturate(exp2(log2(mad(_317, 1.1510737f, mad(_316, -0.09804345f, (_315 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    if (_etcParams.z == 0.0f) {
      _344 = 1.0f - abs(_etcParams.w);
      _348 = saturate(_etcParams.w);  // [sem: expr_sat]
      _349 = (_344 * _336) + _348;
      _350 = (_344 * _337) + _348;
      _351 = (_344 * _338) + _348;
      if (_colorGradingParams.w > 0.0f) {
        _356 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
        _373 = (((max(0.0f, (1.0f - _349)) - _349) * _356) + _349);
        _374 = (((max(0.0f, (1.0f - _350)) - _350) * _356) + _350);
        _375 = (((max(0.0f, (1.0f - _351)) - _351) * _356) + _351);
      } else {
        _373 = _349;
        _374 = _350;
        _375 = _351;
      }
      _381 = _userImageAdjust.y + 1.0f;
      _385 = _userImageAdjust.x + 0.5f;
      _386 = ((_373 + -0.5f) * _381) + _385;
      _387 = ((_374 + -0.5f) * _381) + _385;
      _388 = ((_375 + -0.5f) * _381) + _385;
      _418 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _429 = exp2(log2(saturate(mad(_colorBlind0.z, _388, mad(_colorBlind0.y, _387, (_colorBlind0.x * _386))))) * _418);
      _430 = exp2(log2(saturate(mad(_colorBlind1.z, _388, mad(_colorBlind1.y, _387, (_colorBlind1.x * _386))))) * _418);
      _431 = exp2(log2(saturate(mad(_colorBlind2.z, _388, mad(_colorBlind2.y, _387, (_colorBlind2.x * _386))))) * _418);
    } else {
      _429 = _336;
      _430 = _337;
      _431 = _338;
    }
  } else {
    _429 = _56;
    _430 = _57;
    _431 = _58;
  }
  if (_etcParams.y > 1.0f) {
    _440 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _441 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _445 = saturate(1.0f - (dot(float2(_440, _441), float2(_440, _441)) * saturate(_etcParams.y + -1.0f)));  // [sem: expr_sat]
    _450 = (_445 * _429);
    _451 = (_445 * _430);
    _452 = (_445 * _431);
  } else {
    _450 = _429;
    _451 = _430;
    _452 = _431;
  }
  if (_76 && (_etcParams.z > 0.0f)) {
    _482 = select((_450 <= 0.0031308f), (_450 * 12.92f), (((pow(_450, 0.41666666f)) * 1.055f) + -0.055f));
    _483 = select((_451 <= 0.0031308f), (_451 * 12.92f), (((pow(_451, 0.41666666f)) * 1.055f) + -0.055f));
    _484 = select((_452 <= 0.0031308f), (_452 * 12.92f), (((pow(_452, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _482 = _450;
    _483 = _451;
    _484 = _452;
  }
  if (!(!(_etcParams.y >= 1.0f))) {
    _489 = (float)((uint)((uint)(_59)));
    if (!(_489 < _viewDir.w)) {
      if (!(_489 >= (_screenSizeAndInvSize.y - _viewDir.w))) {
        _498 = _482;
        _499 = _483;
        _500 = _484;
      } else {
        _498 = 0.0f;
        _499 = 0.0f;
        _500 = 0.0f;
      }
    } else {
      _498 = 0.0f;
      _499 = 0.0f;
      _500 = 0.0f;
    }
  } else {
    _498 = _482;
    _499 = _483;
    _500 = _484;
  }
  SV_Target.x = _498;
  SV_Target.y = _499;
  SV_Target.z = _500;
  SV_Target.w = _73;
  return SV_Target;
}
