struct PostProcessMirrorStruct {
  float _ratio;
};


Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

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

struct BindlessParameters_PostProcessMirror {
  PostProcessMirrorStruct BindlessParameters_PostProcessMirror;
};

typedef BindlessParameters_PostProcessMirror BindlessParameters_PostProcessMirror_t;
ConstantBuffer<BindlessParameters_PostProcessMirror_t> BindlessParameters_PostProcessMirror[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  float _18;
  int _20;
  int _21;
  float _28;
  float _29;
  float4 _35;
  uint _39;
  float _41;
  float _53;
  float _258;
  float _259;
  float _260;
  float _353;
  float _354;
  float _355;
  float _409;
  float _410;
  float _411;
  float _430;
  float _431;
  float _432;
  float _462;
  float _463;
  float _464;
  float _478;
  float _479;
  float _480;
  float _55;
  bool _56;
  float _59;
  float _61;
  float _62;
  float _85;
  float _86;
  float _87;
  float _89;
  float _90;
  float _91;
  float _93;
  float _94;
  float _95;
  float _111;
  float _112;
  float _113;
  float _114;
  float _115;
  float _122;
  float _123;
  float _124;
  float _143;
  float _144;
  float _145;
  float _146;
  float _147;
  float _148;
  float _149;
  float _150;
  float _151;
  float _197;
  float _198;
  float _199;
  float _200;
  float _201;
  float _202;
  float _203;
  float _205;
  int _207;
  float _211;
  float _220;
  float _221;
  float _222;
  float _223;
  float _229;
  float _232;
  float _239;
  float _240;
  float _241;
  float _270;
  float _295;
  float _296;
  float _297;
  float _316;
  float _317;
  float _318;
  float _319;
  float _322;
  float _324;
  float _328;
  float _329;
  float _330;
  float _331;
  float _333;
  float _336;
  float _356;
  float _357;
  float _361;
  float _365;
  float _366;
  float _367;
  float _368;
  float _370;
  float _371;
  float _372;
  float _374;
  float _375;
  float _376;
  float _378;
  float _379;
  float _380;
  float _393;
  float _398;
  float _420;
  float _421;
  float _425;
  float _433;
  float _468;
  float _469;
  float _473;
  _18 = _postProcessParams.x;
  _20 = _materialIndex;
  _21 = WaveReadLaneFirst(_20);
  // [sem: bindlessParameters_PostProcessMirror_load]
  _28 = BindlessParameters_PostProcessMirror[((int)((uint)((uint)(select(((uint)_21 < (uint)170000), _21, 0))) + (uint)(0)))].BindlessParameters_PostProcessMirror._ratio;
  _29 = WaveReadLaneFirst(_28);  // [sem: bindlessParameters_PostProcessMirror_load_derived]
  // [sem: _3__36__0__0__g_sceneColor_sample]
  _35 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2(select((_29 > 0.5f), (1.0f - TEXCOORD.x), TEXCOORD.x), TEXCOORD.y));
  _39 = (uint)(SV_Position.y);
  _41 = _etcParams.y;
  if (_41 == 1.0f) {
    _53 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _39, 0)))).x) & 127)))) + 0.5f);
  } else {
    _53 = _18;
  }
  _55 = _localToneMappingParams.w;
  _56 = (_55 > 0.0f);
  if (_56) {
    _59 = _exposure0.x;
    _61 = _userImageAdjust.z;
    _62 = _61 * _59;
    _85 = _slopeParams.x;
    _86 = _slopeParams.y;
    _87 = _slopeParams.z;
    _89 = _offsetParams.x;
    _90 = _offsetParams.y;
    _91 = _offsetParams.z;
    _93 = _powerParams.x;
    _94 = _powerParams.y;
    _95 = _powerParams.z;
    _111 = exp2(log2(max(0.0f, (((_62 * max(0.0f, (((_35.x * 1.70505f) - (_35.y * 0.62179f)) - (_35.z * 0.08326f)))) * _85) + _89))) * _93);
    _112 = exp2(log2(max(0.0f, (((max(0.0f, (((_35.y * 1.1408f) - (_35.x * 0.13026f)) - (_35.z * 0.01055f))) * _62) * _86) + _90))) * _94);
    _113 = exp2(log2(max(0.0f, (((max(0.0f, (((_35.x * -0.024f) - (_35.y * 0.12897f)) + (_35.z * 1.15297f))) * _62) * _87) + _91))) * _95);
    _114 = _powerParams.w;
    _115 = dot(float3(_111, _112, _113), float3(0.212671f, 0.71516f, 0.072169f));
    _122 = ((_111 - _115) * _114) + _115;
    _123 = ((_112 - _115) * _114) + _115;
    _124 = ((_113 - _115) * _114) + _115;
    _143 = min(max(log2(mad(_124, 0.079223745f, mad(_123, 0.0784336f, (_122 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _144 = min(max(log2(mad(_124, 0.07916613f, mad(_123, 0.87846863f, (_122 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _145 = min(max(log2(mad(_124, 0.879143f, mad(_123, 0.0784336f, (_122 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _146 = _143 * 0.060606062f;
    _147 = _144 * 0.060606062f;
    _148 = _145 * 0.060606062f;
    _149 = _146 * _146;
    _150 = _147 * _147;
    _151 = _148 * _148;
    _197 = min(0.0f, (-0.0f - (((_143 * 0.0072181816f) + ((_149 * 0.4298f) + (((_149 * _149) * ((31.96f - (_143 * 2.4327273f)) + (_149 * 15.5f))) - ((_143 * 0.41624245f) * _149)))) + -0.00232f)));
    _198 = min(0.0f, (-0.0f - (((_144 * 0.0072181816f) + ((_150 * 0.4298f) + (((_150 * _150) * ((31.96f - (_144 * 2.4327273f)) + (_150 * 15.5f))) - ((_144 * 0.41624245f) * _150)))) + -0.00232f)));
    _199 = min(0.0f, (-0.0f - (((_145 * 0.0072181816f) + ((_151 * 0.4298f) + (((_151 * _151) * ((31.96f - (_145 * 2.4327273f)) + (_151 * 15.5f))) - ((_145 * 0.41624245f) * _151)))) + -0.00232f)));
    _200 = -0.0f - _197;
    _201 = -0.0f - _198;
    _202 = -0.0f - _199;
    _203 = dot(float3(_200, _201, _202), float3(0.2126f, 0.7152f, 0.0722f));
    _205 = _exposure2.x;
    _207 = _nightToneParm;
    if (_207 == 1) {
      _211 = _time.w;
      _220 = exp2(exp2(log2(abs((_211 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _221 = -0.79999995f / _220;
      _222 = -1.2f / _220;
      _223 = 0.20000005f / _220;
      _229 = saturate((_205 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _232 = saturate((_205 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _239 = (_221 + 1.4f) + (_232 * (-0.39999998f - _221));
      _240 = (_222 + 1.6f) + (_232 * (-0.6f - _222));
      _241 = (_223 + 0.9f) + (_232 * (0.5f - _223));
      _258 = (lerp(_240, 1.2f, _229));  // [sem: blended]
      _259 = (lerp(_239, 1.0f, _229));  // [sem: blended]
      _260 = (lerp(_241, 1.4f, _229));  // [sem: blended]
    } else {
      _258 = ((saturate((_205 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _259 = 1.0f;  // [sem: blended]
      _260 = 1.4f;  // [sem: blended]
    }
    _270 = 1.0f - _258;
    _295 = ((exp2(log2(((saturate((_197 * _197) * _200) * _270) + _258) * _200) * _259) - _203) * _260) + _203;
    _296 = ((exp2(log2(((saturate((_198 * _198) * _201) * _270) + _258) * _201) * _259) - _203) * _260) + _203;
    _297 = ((exp2(log2(((saturate((_199 * _199) * _202) * _270) + _258) * _202) * _259) - _203) * _260) + _203;
    _316 = saturate(exp2(log2(mad(_297, -0.09902974f, mad(_296, -0.09802088f, (_295 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _317 = saturate(exp2(log2(mad(_297, -0.098961174f, mad(_296, 1.1519032f, (_295 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _318 = saturate(exp2(log2(mad(_297, 1.1510737f, mad(_296, -0.09804345f, (_295 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _319 = _etcParams.z;
    if (_319 == 0.0f) {
      _322 = _etcParams.w;
      _324 = 1.0f - abs(_322);
      _328 = saturate(_322);  // [sem: _322_sat]
      _329 = (_324 * _316) + _328;
      _330 = (_324 * _317) + _328;
      _331 = (_324 * _318) + _328;
      _333 = _colorGradingParams.w;
      if (_333 > 0.0f) {
        _336 = saturate(_333);  // [sem: _333_sat]
        _353 = (((max(0.0f, (1.0f - _329)) - _329) * _336) + _329);
        _354 = (((max(0.0f, (1.0f - _330)) - _330) * _336) + _330);
        _355 = (((max(0.0f, (1.0f - _331)) - _331) * _336) + _331);
      } else {
        _353 = _329;
        _354 = _330;
        _355 = _331;
      }
      _356 = _userImageAdjust.x;
      _357 = _userImageAdjust.y;
      _361 = _357 + 1.0f;
      _365 = _356 + 0.5f;
      _366 = ((_353 + -0.5f) * _361) + _365;
      _367 = ((_354 + -0.5f) * _361) + _365;
      _368 = ((_355 + -0.5f) * _361) + _365;
      _370 = _colorBlind0.x;
      _371 = _colorBlind0.y;
      _372 = _colorBlind0.z;
      _374 = _colorBlind1.x;
      _375 = _colorBlind1.y;
      _376 = _colorBlind1.z;
      _378 = _colorBlind2.x;
      _379 = _colorBlind2.y;
      _380 = _colorBlind2.z;
      _393 = _userImageAdjust.w;
      _398 = 2.2f / ((min(max(_393, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _409 = exp2(log2(saturate(mad(_372, _368, mad(_371, _367, (_370 * _366))))) * _398);
      _410 = exp2(log2(saturate(mad(_376, _368, mad(_375, _367, (_374 * _366))))) * _398);
      _411 = exp2(log2(saturate(mad(_380, _368, mad(_379, _367, (_378 * _366))))) * _398);
    } else {
      _409 = _316;
      _410 = _317;
      _411 = _318;
    }
  } else {
    _409 = _35.x;
    _410 = _35.y;
    _411 = _35.z;
  }
  if (_41 > 1.0f) {
    _420 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _421 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _425 = saturate(1.0f - (dot(float2(_420, _421), float2(_420, _421)) * saturate(_41 + -1.0f)));  // [sem: expr_sat]
    _430 = (_425 * _409);
    _431 = (_425 * _410);
    _432 = (_425 * _411);
  } else {
    _430 = _409;
    _431 = _410;
    _432 = _411;
  }
  _433 = _etcParams.z;
  if (and(_56, (_433 > 0.0f))) {
    _462 = select((_430 <= 0.0031308f), (_430 * 12.92f), (((pow(_430, 0.41666666f)) * 1.055f) + -0.055f));
    _463 = select((_431 <= 0.0031308f), (_431 * 12.92f), (((pow(_431, 0.41666666f)) * 1.055f) + -0.055f));
    _464 = select((_432 <= 0.0031308f), (_432 * 12.92f), (((pow(_432, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _462 = _430;
    _463 = _431;
    _464 = _432;
  }
  if (!(!(_41 >= 1.0f))) {
    _468 = _viewDir.w;
    _469 = (float)((uint)((uint)(_39)));
    if (!(_469 < _468)) {
      _473 = _screenSizeAndInvSize.y;
      if (!(_469 >= (_473 - _468))) {
        _478 = _462;
        _479 = _463;
        _480 = _464;
      } else {
        _478 = 0.0f;
        _479 = 0.0f;
        _480 = 0.0f;
      }
    } else {
      _478 = 0.0f;
      _479 = 0.0f;
      _480 = 0.0f;
    }
  } else {
    _478 = _462;
    _479 = _463;
    _480 = _464;
  }
  SV_Target.x = _478;
  SV_Target.y = _479;
  SV_Target.z = _480;
  SV_Target.w = _53;
  return SV_Target;
}
