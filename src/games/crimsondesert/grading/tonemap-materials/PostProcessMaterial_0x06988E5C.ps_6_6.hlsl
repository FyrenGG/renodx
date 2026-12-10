struct PostProcessOutlineStruct {
  float _outlineColorR;
  float _outlineColorG;
  float _outlineColorB;
};


Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

Texture2D<uint> __3__36__0__0__g_CustomRenderPassValue : register(t55, space36);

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

cbuffer __3__1__0__0__PostProcessMaterialIndex : register(b2, space1) {
  int _materialIndex : packoffset(c000.x);
  int _passIndex : packoffset(c000.y);
};

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b45, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};

struct BindlessParameters_PostProcessOutline {
  PostProcessOutlineStruct BindlessParameters_PostProcessOutline;
};

typedef BindlessParameters_PostProcessOutline BindlessParameters_PostProcessOutline_t;
ConstantBuffer<BindlessParameters_PostProcessOutline_t> BindlessParameters_PostProcessOutline[] : register(b0, space100);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _18;
  float _20;
  float _21;
  uint2 _29;
  float _77;
  float _78;
  float _79;
  float _93;
  float _298;
  float _299;
  float _300;
  float _393;
  float _394;
  float _395;
  float _449;
  float _450;
  float _451;
  float _470;
  float _471;
  float _472;
  float _502;
  float _503;
  float _504;
  float _518;
  float _519;
  float _520;
  int _49;
  float _56;
  float _57;
  int _58;
  float _65;
  float _66;
  int _67;
  float _74;
  float _75;
  uint _80;
  float _82;
  float _95;
  bool _96;
  float _99;
  float _101;
  float _102;
  float _125;
  float _126;
  float _127;
  float _129;
  float _130;
  float _131;
  float _133;
  float _134;
  float _135;
  float _151;
  float _152;
  float _153;
  float _154;
  float _155;
  float _162;
  float _163;
  float _164;
  float _183;
  float _184;
  float _185;
  float _186;
  float _187;
  float _188;
  float _189;
  float _190;
  float _191;
  float _237;
  float _238;
  float _239;
  float _240;
  float _241;
  float _242;
  float _243;
  float _245;
  int _247;
  float _251;
  float _260;
  float _261;
  float _262;
  float _263;
  float _269;
  float _272;
  float _279;
  float _280;
  float _281;
  float _310;
  float _335;
  float _336;
  float _337;
  float _356;
  float _357;
  float _358;
  float _359;
  float _362;
  float _364;
  float _368;
  float _369;
  float _370;
  float _371;
  float _373;
  float _376;
  float _396;
  float _397;
  float _401;
  float _405;
  float _406;
  float _407;
  float _408;
  float _410;
  float _411;
  float _412;
  float _414;
  float _415;
  float _416;
  float _418;
  float _419;
  float _420;
  float _433;
  float _438;
  float _460;
  float _461;
  float _465;
  float _473;
  float _508;
  float _509;
  float _513;
  float _530;
  float _531;
  float _532;
  _18 = _materialIndex;
  _20 = _bufferSizeAndInvSize.x;
  _21 = _bufferSizeAndInvSize.y;
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_29.x, _29.y);
  if (((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_29.x))))))) + 0.5f) * ((float)((int)((int)(_20 * TEXCOORD.x)))))), ((int)((((float)((int)((int)((float)((int)((int)(_29.y))))))) + 0.5f) * ((float)((int)((int)(_21 * TEXCOORD.y)))))), 0)))).x) & 255) == 30) {
    _49 = WaveReadLaneFirst(_18);
    // [sem: bindlessParameters_PostProcessOutline_load]
    _56 = BindlessParameters_PostProcessOutline[((int)((uint)((uint)(select(((uint)_49 < (uint)170000), _49, 0))) + (uint)(0)))].BindlessParameters_PostProcessOutline._outlineColorR;
    _57 = WaveReadLaneFirst(_56);  // [sem: bindlessParameters_PostProcessOutline_load_derived]
    _58 = WaveReadLaneFirst(_18);
    // [sem: bindlessParameters_PostProcessOutline_load]
    _65 = BindlessParameters_PostProcessOutline[((int)((uint)((uint)(select(((uint)_58 < (uint)170000), _58, 0))) + (uint)(0)))].BindlessParameters_PostProcessOutline._outlineColorB;
    _66 = WaveReadLaneFirst(_65);  // [sem: bindlessParameters_PostProcessOutline_load_derived]
    _67 = WaveReadLaneFirst(_18);
    // [sem: bindlessParameters_PostProcessOutline_load]
    _74 = BindlessParameters_PostProcessOutline[((int)((uint)((uint)(select(((uint)_67 < (uint)170000), _67, 0))) + (uint)(0)))].BindlessParameters_PostProcessOutline._outlineColorG;
    _75 = WaveReadLaneFirst(_74);  // [sem: bindlessParameters_PostProcessOutline_load_derived]
    _77 = _57;
    _78 = _66;
    _79 = _75;
  } else {
    _77 = 0.0f;
    _78 = 0.0f;
    _79 = 0.0f;
  }
  _80 = (uint)(SV_Position.y);
  _82 = _etcParams.y;
  if (_82 == 1.0f) {
    _93 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _80, 0)))).x) & 127)))) + 0.5f);
  } else {
    _93 = 1.0f;
  }
  _95 = _localToneMappingParams.w;
  _96 = (_95 > 0.0f);
  if (_96) {
    _99 = _exposure0.x;
    _101 = _userImageAdjust.z;
    _102 = _101 * _99;
    _125 = _slopeParams.x;
    _126 = _slopeParams.y;
    _127 = _slopeParams.z;
    _129 = _offsetParams.x;
    _130 = _offsetParams.y;
    _131 = _offsetParams.z;
    _133 = _powerParams.x;
    _134 = _powerParams.y;
    _135 = _powerParams.z;
    _151 = exp2(log2(max(0.0f, (((_102 * max(0.0f, (((_77 * 1.70505f) - (_78 * 0.62179f)) - (_79 * 0.08326f)))) * _125) + _129))) * _133);
    _152 = exp2(log2(max(0.0f, (((max(0.0f, (((_78 * 1.1408f) - (_77 * 0.13026f)) - (_79 * 0.01055f))) * _102) * _126) + _130))) * _134);
    _153 = exp2(log2(max(0.0f, (((max(0.0f, (((_77 * -0.024f) - (_78 * 0.12897f)) + (_79 * 1.15297f))) * _102) * _127) + _131))) * _135);
    _154 = _powerParams.w;
    _155 = dot(float3(_151, _152, _153), float3(0.212671f, 0.71516f, 0.072169f));
    _162 = ((_151 - _155) * _154) + _155;
    _163 = ((_152 - _155) * _154) + _155;
    _164 = ((_153 - _155) * _154) + _155;
    _183 = min(max(log2(mad(_164, 0.079223745f, mad(_163, 0.0784336f, (_162 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _184 = min(max(log2(mad(_164, 0.07916613f, mad(_163, 0.87846863f, (_162 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _185 = min(max(log2(mad(_164, 0.879143f, mad(_163, 0.0784336f, (_162 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _186 = _183 * 0.060606062f;
    _187 = _184 * 0.060606062f;
    _188 = _185 * 0.060606062f;
    _189 = _186 * _186;
    _190 = _187 * _187;
    _191 = _188 * _188;
    _237 = min(0.0f, (-0.0f - (((_183 * 0.0072181816f) + ((_189 * 0.4298f) + (((_189 * _189) * ((31.96f - (_183 * 2.4327273f)) + (_189 * 15.5f))) - ((_183 * 0.41624245f) * _189)))) + -0.00232f)));
    _238 = min(0.0f, (-0.0f - (((_184 * 0.0072181816f) + ((_190 * 0.4298f) + (((_190 * _190) * ((31.96f - (_184 * 2.4327273f)) + (_190 * 15.5f))) - ((_184 * 0.41624245f) * _190)))) + -0.00232f)));
    _239 = min(0.0f, (-0.0f - (((_185 * 0.0072181816f) + ((_191 * 0.4298f) + (((_191 * _191) * ((31.96f - (_185 * 2.4327273f)) + (_191 * 15.5f))) - ((_185 * 0.41624245f) * _191)))) + -0.00232f)));
    _240 = -0.0f - _237;
    _241 = -0.0f - _238;
    _242 = -0.0f - _239;
    _243 = dot(float3(_240, _241, _242), float3(0.2126f, 0.7152f, 0.0722f));
    _245 = _exposure2.x;
    _247 = _nightToneParm;
    if (_247 == 1) {
      _251 = _time.w;
      _260 = exp2(exp2(log2(abs((_251 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _261 = -0.79999995f / _260;
      _262 = -1.2f / _260;
      _263 = 0.20000005f / _260;
      _269 = saturate((_245 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _272 = saturate((_245 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _279 = (_261 + 1.4f) + (_272 * (-0.39999998f - _261));
      _280 = (_262 + 1.6f) + (_272 * (-0.6f - _262));
      _281 = (_263 + 0.9f) + (_272 * (0.5f - _263));
      _298 = (lerp(_280, 1.2f, _269));  // [sem: blended]
      _299 = (lerp(_279, 1.0f, _269));  // [sem: blended]
      _300 = (lerp(_281, 1.4f, _269));  // [sem: blended]
    } else {
      _298 = ((saturate((_245 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _299 = 1.0f;  // [sem: blended]
      _300 = 1.4f;  // [sem: blended]
    }
    _310 = 1.0f - _298;
    _335 = ((exp2(log2(((saturate((_237 * _237) * _240) * _310) + _298) * _240) * _299) - _243) * _300) + _243;
    _336 = ((exp2(log2(((saturate((_238 * _238) * _241) * _310) + _298) * _241) * _299) - _243) * _300) + _243;
    _337 = ((exp2(log2(((saturate((_239 * _239) * _242) * _310) + _298) * _242) * _299) - _243) * _300) + _243;
    _356 = saturate(exp2(log2(mad(_337, -0.09902974f, mad(_336, -0.09802088f, (_335 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _357 = saturate(exp2(log2(mad(_337, -0.098961174f, mad(_336, 1.1519032f, (_335 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _358 = saturate(exp2(log2(mad(_337, 1.1510737f, mad(_336, -0.09804345f, (_335 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _359 = _etcParams.z;
    if (_359 == 0.0f) {
      _362 = _etcParams.w;
      _364 = 1.0f - abs(_362);
      _368 = saturate(_362);  // [sem: _362_sat]
      _369 = (_364 * _356) + _368;
      _370 = (_364 * _357) + _368;
      _371 = (_364 * _358) + _368;
      _373 = _colorGradingParams.w;
      if (_373 > 0.0f) {
        _376 = saturate(_373);  // [sem: _373_sat]
        _393 = (((max(0.0f, (1.0f - _369)) - _369) * _376) + _369);
        _394 = (((max(0.0f, (1.0f - _370)) - _370) * _376) + _370);
        _395 = (((max(0.0f, (1.0f - _371)) - _371) * _376) + _371);
      } else {
        _393 = _369;
        _394 = _370;
        _395 = _371;
      }
      _396 = _userImageAdjust.x;
      _397 = _userImageAdjust.y;
      _401 = _397 + 1.0f;
      _405 = _396 + 0.5f;
      _406 = ((_393 + -0.5f) * _401) + _405;
      _407 = ((_394 + -0.5f) * _401) + _405;
      _408 = ((_395 + -0.5f) * _401) + _405;
      _410 = _colorBlind0.x;
      _411 = _colorBlind0.y;
      _412 = _colorBlind0.z;
      _414 = _colorBlind1.x;
      _415 = _colorBlind1.y;
      _416 = _colorBlind1.z;
      _418 = _colorBlind2.x;
      _419 = _colorBlind2.y;
      _420 = _colorBlind2.z;
      _433 = _userImageAdjust.w;
      _438 = 2.2f / ((min(max(_433, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _449 = exp2(log2(saturate(mad(_412, _408, mad(_411, _407, (_410 * _406))))) * _438);
      _450 = exp2(log2(saturate(mad(_416, _408, mad(_415, _407, (_414 * _406))))) * _438);
      _451 = exp2(log2(saturate(mad(_420, _408, mad(_419, _407, (_418 * _406))))) * _438);
    } else {
      _449 = _356;
      _450 = _357;
      _451 = _358;
    }
  } else {
    _449 = _77;
    _450 = _78;
    _451 = _79;
  }
  if (_82 > 1.0f) {
    _460 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _461 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _465 = saturate(1.0f - (dot(float2(_460, _461), float2(_460, _461)) * saturate(_82 + -1.0f)));  // [sem: expr_sat]
    _470 = (_465 * _449);
    _471 = (_465 * _450);
    _472 = (_465 * _451);
  } else {
    _470 = _449;
    _471 = _450;
    _472 = _451;
  }
  _473 = _etcParams.z;
  if (and(_96, (_473 > 0.0f))) {
    _502 = select((_470 <= 0.0031308f), (_470 * 12.92f), (((pow(_470, 0.41666666f)) * 1.055f) + -0.055f));
    _503 = select((_471 <= 0.0031308f), (_471 * 12.92f), (((pow(_471, 0.41666666f)) * 1.055f) + -0.055f));
    _504 = select((_472 <= 0.0031308f), (_472 * 12.92f), (((pow(_472, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _502 = _470;
    _503 = _471;
    _504 = _472;
  }
  if (!(!(_82 >= 1.0f))) {
    _508 = _viewDir.w;
    _509 = (float)((uint)((uint)(_80)));
    if (!(_509 < _508)) {
      _513 = _screenSizeAndInvSize.y;
      if (!(_509 >= (_513 - _508))) {
        _518 = _502;
        _519 = _503;
        _520 = _504;
      } else {
        _518 = 0.0f;
        _519 = 0.0f;
        _520 = 0.0f;
      }
    } else {
      _518 = 0.0f;
      _519 = 0.0f;
      _520 = 0.0f;
    }
  } else {
    _518 = _502;
    _519 = _503;
    _520 = _504;
  }
  _530 = exp2(log2(_518 * 0.0001f) * 0.15930176f);
  _531 = exp2(log2(_519 * 0.0001f) * 0.15930176f);
  _532 = exp2(log2(_520 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_530 * 18.6875f) + 1.0f)) * ((_530 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_531 * 18.6875f) + 1.0f)) * ((_531 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_532 * 18.6875f) + 1.0f)) * ((_532 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _93;
  return SV_Target;
}
