struct PostProcessTransition_CDStruct {
  uint _chapterNoiseTex;
  uint _chapterCardTex;
  uint _lensDirtTex;
  float _chapterTransition;
  uint _sceneTintColor;
  uint _chapterCardColor;
  uint _chapterBackgroundColor;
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

struct BindlessParameters_PostProcessTransition_CD {
  PostProcessTransition_CDStruct BindlessParameters_PostProcessTransition_CD;
};

typedef BindlessParameters_PostProcessTransition_CD BindlessParameters_PostProcessTransition_CD_t;
ConstantBuffer<BindlessParameters_PostProcessTransition_CD_t> BindlessParameters_PostProcessTransition_CD[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _19;
  int _20;
  float _27;
  float _28;
  float _74;
  float _75;
  float _76;
  float _90;
  float _295;
  float _296;
  float _297;
  float _390;
  float _391;
  float _392;
  float _446;
  float _447;
  float _448;
  float _467;
  float _468;
  float _469;
  float _499;
  float _500;
  float _501;
  float _515;
  float _516;
  float _517;
  float4 _33;
  float _43;
  float _44;
  float _45;
  uint _77;
  float _79;
  float _92;
  bool _93;
  float _96;
  float _98;
  float _99;
  float _122;
  float _123;
  float _124;
  float _126;
  float _127;
  float _128;
  float _130;
  float _131;
  float _132;
  float _148;
  float _149;
  float _150;
  float _151;
  float _152;
  float _159;
  float _160;
  float _161;
  float _180;
  float _181;
  float _182;
  float _183;
  float _184;
  float _185;
  float _186;
  float _187;
  float _188;
  float _234;
  float _235;
  float _236;
  float _237;
  float _238;
  float _239;
  float _240;
  float _242;
  int _244;
  float _248;
  float _257;
  float _258;
  float _259;
  float _260;
  float _266;
  float _269;
  float _276;
  float _277;
  float _278;
  float _307;
  float _332;
  float _333;
  float _334;
  float _353;
  float _354;
  float _355;
  float _356;
  float _359;
  float _361;
  float _365;
  float _366;
  float _367;
  float _368;
  float _370;
  float _373;
  float _393;
  float _394;
  float _398;
  float _402;
  float _403;
  float _404;
  float _405;
  float _407;
  float _408;
  float _409;
  float _411;
  float _412;
  float _413;
  float _415;
  float _416;
  float _417;
  float _430;
  float _435;
  float _457;
  float _458;
  float _462;
  float _470;
  float _505;
  float _506;
  float _510;
  float _527;
  float _528;
  float _529;
  _19 = _materialIndex;
  _20 = WaveReadLaneFirst(_19);
  // [sem: bindlessParameters_PostProcessTransition_CD_load]
  _27 = BindlessParameters_PostProcessTransition_CD[((int)((uint)((uint)(select(((uint)_20 < (uint)170000), _20, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition_CD._chapterTransition;
  _28 = WaveReadLaneFirst(_27);  // [sem: bindlessParameters_PostProcessTransition_CD_load_derived]
  if (_28 > 0.0f) {
    _33 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _43 = (pow(_33.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _44 = (pow(_33.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _45 = (pow(_33.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _74 = (exp2(log2(max(0.0f, (_43 + -0.8359375f)) / (18.851562f - (_43 * 18.6875f))) * 6.277395f) * 10000.0f);
    _75 = (exp2(log2(max(0.0f, (_44 + -0.8359375f)) / (18.851562f - (_44 * 18.6875f))) * 6.277395f) * 10000.0f);
    _76 = (exp2(log2(max(0.0f, (_45 + -0.8359375f)) / (18.851562f - (_45 * 18.6875f))) * 6.277395f) * 10000.0f);
  } else {
    _74 = 0.0f;
    _75 = 0.0f;
    _76 = 0.0f;
  }
  _77 = (uint)(SV_Position.y);
  _79 = _etcParams.y;
  if (_79 == 1.0f) {
    _90 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _77, 0)))).x) & 127)))) + 0.5f);
  } else {
    _90 = 0.0f;
  }
  _92 = _localToneMappingParams.w;
  _93 = (_92 > 0.0f);
  if (_93) {
    _96 = _exposure0.x;
    _98 = _userImageAdjust.z;
    _99 = _98 * _96;
    _122 = _slopeParams.x;
    _123 = _slopeParams.y;
    _124 = _slopeParams.z;
    _126 = _offsetParams.x;
    _127 = _offsetParams.y;
    _128 = _offsetParams.z;
    _130 = _powerParams.x;
    _131 = _powerParams.y;
    _132 = _powerParams.z;
    _148 = exp2(log2(max(0.0f, (((_99 * max(0.0f, (((_74 * 1.70505f) - (_75 * 0.62179f)) - (_76 * 0.08326f)))) * _122) + _126))) * _130);
    _149 = exp2(log2(max(0.0f, (((max(0.0f, (((_75 * 1.1408f) - (_74 * 0.13026f)) - (_76 * 0.01055f))) * _99) * _123) + _127))) * _131);
    _150 = exp2(log2(max(0.0f, (((max(0.0f, (((_74 * -0.024f) - (_75 * 0.12897f)) + (_76 * 1.15297f))) * _99) * _124) + _128))) * _132);
    _151 = _powerParams.w;
    _152 = dot(float3(_148, _149, _150), float3(0.212671f, 0.71516f, 0.072169f));
    _159 = ((_148 - _152) * _151) + _152;
    _160 = ((_149 - _152) * _151) + _152;
    _161 = ((_150 - _152) * _151) + _152;
    _180 = min(max(log2(mad(_161, 0.079223745f, mad(_160, 0.0784336f, (_159 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _181 = min(max(log2(mad(_161, 0.07916613f, mad(_160, 0.87846863f, (_159 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _182 = min(max(log2(mad(_161, 0.879143f, mad(_160, 0.0784336f, (_159 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _183 = _180 * 0.060606062f;
    _184 = _181 * 0.060606062f;
    _185 = _182 * 0.060606062f;
    _186 = _183 * _183;
    _187 = _184 * _184;
    _188 = _185 * _185;
    _234 = min(0.0f, (-0.0f - (((_180 * 0.0072181816f) + ((_186 * 0.4298f) + (((_186 * _186) * ((31.96f - (_180 * 2.4327273f)) + (_186 * 15.5f))) - ((_180 * 0.41624245f) * _186)))) + -0.00232f)));
    _235 = min(0.0f, (-0.0f - (((_181 * 0.0072181816f) + ((_187 * 0.4298f) + (((_187 * _187) * ((31.96f - (_181 * 2.4327273f)) + (_187 * 15.5f))) - ((_181 * 0.41624245f) * _187)))) + -0.00232f)));
    _236 = min(0.0f, (-0.0f - (((_182 * 0.0072181816f) + ((_188 * 0.4298f) + (((_188 * _188) * ((31.96f - (_182 * 2.4327273f)) + (_188 * 15.5f))) - ((_182 * 0.41624245f) * _188)))) + -0.00232f)));
    _237 = -0.0f - _234;
    _238 = -0.0f - _235;
    _239 = -0.0f - _236;
    _240 = dot(float3(_237, _238, _239), float3(0.2126f, 0.7152f, 0.0722f));
    _242 = _exposure2.x;
    _244 = _nightToneParm;
    if (_244 == 1) {
      _248 = _time.w;
      _257 = exp2(exp2(log2(abs((_248 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _258 = -0.79999995f / _257;
      _259 = -1.2f / _257;
      _260 = 0.20000005f / _257;
      _266 = saturate((_242 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _269 = saturate((_242 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _276 = (_258 + 1.4f) + (_269 * (-0.39999998f - _258));
      _277 = (_259 + 1.6f) + (_269 * (-0.6f - _259));
      _278 = (_260 + 0.9f) + (_269 * (0.5f - _260));
      _295 = (lerp(_277, 1.2f, _266));  // [sem: blended]
      _296 = (lerp(_276, 1.0f, _266));  // [sem: blended]
      _297 = (lerp(_278, 1.4f, _266));  // [sem: blended]
    } else {
      _295 = ((saturate((_242 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _296 = 1.0f;  // [sem: blended]
      _297 = 1.4f;  // [sem: blended]
    }
    _307 = 1.0f - _295;
    _332 = ((exp2(log2(((saturate((_234 * _234) * _237) * _307) + _295) * _237) * _296) - _240) * _297) + _240;
    _333 = ((exp2(log2(((saturate((_235 * _235) * _238) * _307) + _295) * _238) * _296) - _240) * _297) + _240;
    _334 = ((exp2(log2(((saturate((_236 * _236) * _239) * _307) + _295) * _239) * _296) - _240) * _297) + _240;
    _353 = saturate(exp2(log2(mad(_334, -0.09902974f, mad(_333, -0.09802088f, (_332 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _354 = saturate(exp2(log2(mad(_334, -0.098961174f, mad(_333, 1.1519032f, (_332 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _355 = saturate(exp2(log2(mad(_334, 1.1510737f, mad(_333, -0.09804345f, (_332 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _356 = _etcParams.z;
    if (_356 == 0.0f) {
      _359 = _etcParams.w;
      _361 = 1.0f - abs(_359);
      _365 = saturate(_359);  // [sem: _359_sat]
      _366 = (_361 * _353) + _365;
      _367 = (_361 * _354) + _365;
      _368 = (_361 * _355) + _365;
      _370 = _colorGradingParams.w;
      if (_370 > 0.0f) {
        _373 = saturate(_370);  // [sem: _370_sat]
        _390 = (((max(0.0f, (1.0f - _366)) - _366) * _373) + _366);
        _391 = (((max(0.0f, (1.0f - _367)) - _367) * _373) + _367);
        _392 = (((max(0.0f, (1.0f - _368)) - _368) * _373) + _368);
      } else {
        _390 = _366;
        _391 = _367;
        _392 = _368;
      }
      _393 = _userImageAdjust.x;
      _394 = _userImageAdjust.y;
      _398 = _394 + 1.0f;
      _402 = _393 + 0.5f;
      _403 = ((_390 + -0.5f) * _398) + _402;
      _404 = ((_391 + -0.5f) * _398) + _402;
      _405 = ((_392 + -0.5f) * _398) + _402;
      _407 = _colorBlind0.x;
      _408 = _colorBlind0.y;
      _409 = _colorBlind0.z;
      _411 = _colorBlind1.x;
      _412 = _colorBlind1.y;
      _413 = _colorBlind1.z;
      _415 = _colorBlind2.x;
      _416 = _colorBlind2.y;
      _417 = _colorBlind2.z;
      _430 = _userImageAdjust.w;
      _435 = 2.2f / ((min(max(_430, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _446 = exp2(log2(saturate(mad(_409, _405, mad(_408, _404, (_407 * _403))))) * _435);
      _447 = exp2(log2(saturate(mad(_413, _405, mad(_412, _404, (_411 * _403))))) * _435);
      _448 = exp2(log2(saturate(mad(_417, _405, mad(_416, _404, (_415 * _403))))) * _435);
    } else {
      _446 = _353;
      _447 = _354;
      _448 = _355;
    }
  } else {
    _446 = _74;
    _447 = _75;
    _448 = _76;
  }
  if (_79 > 1.0f) {
    _457 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _458 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _462 = saturate(1.0f - (dot(float2(_457, _458), float2(_457, _458)) * saturate(_79 + -1.0f)));  // [sem: expr_sat]
    _467 = (_462 * _446);
    _468 = (_462 * _447);
    _469 = (_462 * _448);
  } else {
    _467 = _446;
    _468 = _447;
    _469 = _448;
  }
  _470 = _etcParams.z;
  if (and(_93, (_470 > 0.0f))) {
    _499 = select((_467 <= 0.0031308f), (_467 * 12.92f), (((pow(_467, 0.41666666f)) * 1.055f) + -0.055f));
    _500 = select((_468 <= 0.0031308f), (_468 * 12.92f), (((pow(_468, 0.41666666f)) * 1.055f) + -0.055f));
    _501 = select((_469 <= 0.0031308f), (_469 * 12.92f), (((pow(_469, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _499 = _467;
    _500 = _468;
    _501 = _469;
  }
  if (!(!(_79 >= 1.0f))) {
    _505 = _viewDir.w;
    _506 = (float)((uint)((uint)(_77)));
    if (!(_506 < _505)) {
      _510 = _screenSizeAndInvSize.y;
      if (!(_506 >= (_510 - _505))) {
        _515 = _499;
        _516 = _500;
        _517 = _501;
      } else {
        _515 = 0.0f;
        _516 = 0.0f;
        _517 = 0.0f;
      }
    } else {
      _515 = 0.0f;
      _516 = 0.0f;
      _517 = 0.0f;
    }
  } else {
    _515 = _499;
    _516 = _500;
    _517 = _501;
  }
  _527 = exp2(log2(_515 * 0.0001f) * 0.15930176f);
  _528 = exp2(log2(_516 * 0.0001f) * 0.15930176f);
  _529 = exp2(log2(_517 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_527 * 18.6875f) + 1.0f)) * ((_527 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_528 * 18.6875f) + 1.0f)) * ((_528 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_529 * 18.6875f) + 1.0f)) * ((_529 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _90;
  return SV_Target;
}
