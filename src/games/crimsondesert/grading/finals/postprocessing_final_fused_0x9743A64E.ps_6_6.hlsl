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

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b45, space35) {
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
  float _16;
  float _82;
  float _83;
  float _100;
  float _101;
  float _102;
  float _103;
  float _104;
  float _105;
  float _125;
  float _126;
  float _170;
  float _171;
  float _172;
  float _366;
  float _402;
  float _413;
  float _601;
  float _602;
  float _603;
  float _705;
  float _727;
  float _728;
  float _729;
  float _20;
  float _21;
  float _22;
  float _25;
  float _26;
  float _27;
  float _28;
  float _29;
  float _43;
  float _61;
  float _62;
  float4 _86;
  float4 _94;
  float _107;
  float _128;
  float _135;
  float _136;
  float _137;
  float _141;
  float _146;
  float _150;
  float _155;
  float _159;
  float _165;
  float _174;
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
  float _225;
  float _226;
  float _227;
  float _228;
  float _229;
  float _236;
  float _239;
  float _240;
  float _243;
  float _246;
  float _249;
  float _252;
  float _255;
  float _258;
  float _259;
  float _263;
  float _264;
  float _265;
  float _274;
  float _290;
  float _291;
  float _292;
  float _306;
  float _307;
  float _308;
  float _311;
  float _314;
  float _317;
  float _321;
  float _326;
  float _339;
  float _340;
  float _341;
  float _342;
  float _346;
  float _357;
  float _367;
  float _368;
  float _369;
  float _370;
  float _377;
  float _380;
  float _382;
  bool _385;
  bool _386;
  bool _387;
  bool _388;
  float _397;
  float _404;
  float _417;
  float _421;
  float _427;
  float _440;
  float _441;
  float _442;
  float _443;
  float _444;
  float _445;
  float _447;
  float _449;
  float _451;
  float _488;
  float _489;
  float _490;
  float _506;
  float _507;
  float _508;
  float _530;
  float _531;
  float _532;
  float _548;
  float _549;
  float _550;
  float _570;
  float _572;
  float _576;
  float _577;
  float _578;
  float _579;
  float _581;
  float _584;
  float _604;
  float _605;
  float _609;
  float _613;
  float _614;
  float _615;
  float _616;
  float _618;
  float _619;
  float _620;
  float _622;
  float _623;
  float _624;
  float _626;
  float _627;
  float _628;
  float _641;
  float _646;
  float _657;
  float _658;
  float _659;
  float _661;
  float _662;
  float _663;
  float _665;
  float _666;
  float _667;
  float _669;
  float _670;
  float _671;
  float _673;
  float _674;
  float _675;
  float _687;
  float _690;
  float _691;
  float _692;
  float _694;
  float _708;
  float _709;
  float _713;
  float _718;
  float _722;
  _16 = _postProcessParams1.z;
  if (_16 > 0.0f) {
    _20 = _screenSizeAndInvSize.y;
    _21 = _screenSizeAndInvSize.z;
    _22 = _postProcessParams1.x;
    _25 = ((_22 * 0.5f) * _20) * _21;
    _26 = _postProcessParams1.y;
    _27 = _26 * -0.5f;
    _28 = _screenSizeAndInvSize.w;
    _29 = _postProcessParams1.w;
    [branch]
    if (_29 > 0.5f) {
      _43 = 1.0f - (max(max(max((abs(_25) - (_21 * 4.0f)), 0.0f), max((abs(_27) - (_28 * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _82 = min(max(((0.5f - _25) + (_43 * (TEXCOORD.x + -0.5f))), _21), (1.0f - _21));
      _83 = min(max(((0.5f - _27) + (_43 * (TEXCOORD.y + -0.5f))), _28), (1.0f - _28));
    } else {
      _61 = 1.0f - (_21 * 2.0f);
      _62 = 1.0f - (_28 * 2.0f);
      _82 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _21) - _25) / _61))) * _61) + _21);
      _83 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _27) - _28) / _62))) * _62) + _28);
    }
    _86 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_82, _83), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _100 = _82;
    _101 = _83;
    _102 = _86.x;
    _103 = _86.y;
    _104 = _86.z;
    _105 = _86.w;
  } else {
    _94 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _100 = TEXCOORD.x;
    _101 = TEXCOORD.y;
    _102 = _94.x;
    _103 = _94.y;
    _104 = _94.z;
    _105 = _94.w;
  }
  _107 = _postProcessParams.w;
  if (_107 > 0.0f) {
    _125 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_107 * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _100), _101), 0.0f))).x);
    _126 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_100, ((_107 * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _101)), 0.0f))).z);
  } else {
    _125 = _102;
    _126 = _104;
  }
  _128 = _slopeParams.w;
  if (_128 > 0.0f) {
    _135 = _time.x;
    _136 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _135;
    _137 = _136 * 0.7692308f;
    _141 = frac(abs(_137));
    _146 = _136 * 0.08130081f;
    _150 = frac(abs(_146));
    _155 = ((select((_146 >= (-0.0f - _146)), _150, (-0.0f - _150)) * 1230.0f) + 10.0f) * ((select((_137 >= (-0.0f - _137)), _141, (-0.0f - _141)) * 13.0f) + 1.0f);
    _159 = frac(abs(_155));
    _165 = ((0.0075000525f - (select((_155 >= (-0.0f - _155)), _159, (-0.0f - _159)) * 0.15f)) * _128) + 1.0f;
    _170 = (_165 * _125);
    _171 = (_165 * _103);
    _172 = (_165 * _126);
  } else {
    _170 = _125;
    _171 = _103;
    _172 = _126;
  }
  _174 = _exposure0.x;
  _176 = _userImageAdjust.z;
  _177 = _176 * _174;
  _196 = _slopeParams.x;
  _197 = _slopeParams.y;
  _198 = _slopeParams.z;
  _200 = _offsetParams.x;
  _201 = _offsetParams.y;
  _202 = _offsetParams.z;
  _204 = _powerParams.x;
  _205 = _powerParams.y;
  _206 = _powerParams.z;
  _225 = exp2(log2(max(0.0f, (_200 + ((max(0.0f, (((_170 * 1.70505f) - (_171 * 0.62179f)) - (_172 * 0.08326f))) * _196) * _177)))) * _204);
  _226 = exp2(log2(max(0.0f, (_201 + ((_177 * _197) * max(0.0f, (((_171 * 1.1408f) - (_170 * 0.13026f)) - (_172 * 0.01055f))))))) * _205);
  _227 = exp2(log2(max(0.0f, (((_177 * _198) * max(0.0f, (((_170 * -0.024f) - (_171 * 0.12897f)) + (_172 * 1.15297f)))) + _202))) * _206);
  _228 = _powerParams.w;
  _229 = dot(float3(_225, _226, _227), float3(0.212671f, 0.71516f, 0.072169f));
  _236 = ((_225 - _229) * _228) + _229;
  _239 = (lerp(_229, _226, _228)) * 3.0f;  // [sem: blended]
  _240 = (lerp(_229, _227, _228)) * 3.0f;  // [sem: blended]
  _243 = mad(-1.7106533e-05f, _240, mad(0.00040110573f, _239, (_236 * 3.0009599f)));
  _246 = mad(-2.34209e-05f, _240, mad(0.9997657f, _239, (_236 * -6.0908147e-05f)));
  _249 = mad(1.0005832f, _240, mad(8.34018e-05f, _239, (_236 * 4.855916e-05f)));
  _252 = mad(0.04736635f, _249, mad(0.33951214f, _246, (_243 * 0.61319155f)));
  _255 = mad(0.013450007f, _249, mad(0.91633576f, _246, (_243 * 0.07020692f)));
  _258 = mad(0.8696068f, _249, mad(0.1095673f, _246, (_243 * 0.020618873f)));
  _259 = dot(float3(_252, _255, _258), float3(0.27222872f, 0.67408174f, 0.053689517f));
  _263 = (_252 / _259) + -1.0f;
  _264 = (_255 / _259) + -1.0f;
  _265 = (_258 / _259) + -1.0f;
  _274 = (1.0f - exp2((_259 * _259) * -4.0f)) * (1.0f - exp2(dot(float3(_263, _264, _265), float3(_263, _264, _265)) * -4.0f));
  _290 = ((mad(-0.06368284f, _258, mad(-0.3292913f, _255, (_252 * 1.3704128f))) - _252) * _274) + _252;
  _291 = ((mad(-0.010861567f, _258, mad(1.0970908f, _255, (_252 * -0.08343426f))) - _255) * _274) + _255;
  _292 = ((mad(1.2036945f, _258, mad(-0.098625645f, _255, (_252 * -0.02579326f))) - _258) * _274) + _258;
  _306 = ((mad(0.061360642f, _292, mad(-4.5401976e-09f, _291, (_290 * 0.9386394f))) - _290) * 0.6f) + _290;
  _307 = ((mad(0.1692059f, _292, mad(0.8307942f, _291, (_290 * 6.775372e-08f))) - _291) * 0.6f) + _291;
  _308 = (mad(-2.3283064e-10f, _291, (_290 * -9.313226e-10f)) * 0.6f) + _292;
  _311 = mad(0.16386905f, _308, mad(0.14067869f, _307, (_306 * 0.6954522f)));
  _314 = mad(0.095534325f, _308, mad(0.8596711f, _307, (_306 * 0.04479458f)));
  _317 = mad(1.0015007f, _308, mad(0.00402521f, _307, (_306 * -0.005525883f)));
  _321 = max(max(_311, _314), _317);
  _326 = (max(_321, 1e-10f) - max(min(min(_311, _314), _317), 1e-10f)) / max(_321, 0.01f);
  _339 = ((_314 + _311) + _317) + (sqrt((((_317 - _314) * _317) + ((_314 - _311) * _314)) + ((_311 - _317) * _311)) * 1.75f);
  _340 = _339 * 0.33333334f;
  _341 = _326 + -0.4f;
  _342 = _341 * 5.0f;
  _346 = max((1.0f - abs(_341 * 2.5f)), 0.0f);
  _357 = ((((float)((int)((int)((int)(uint)((int)(_342 > 0.0f))) - (int)((int)(uint)((int)(_342 < 0.0f)))))) * (1.0f - (_346 * _346))) + 1.0f) * 0.025f;
  if (!(_340 <= 0.053333335f)) {
    if (!(_340 >= 0.16f)) {
      _366 = (((0.24f / _339) + -0.5f) * _357);
    } else {
      _366 = 0.0f;
    }
  } else {
    _366 = _357;
  }
  _367 = _366 + 1.0f;
  _368 = _367 * _311;
  _369 = _367 * _314;
  _370 = _367 * _317;
  if (!and((_368 == _369), (_369 == _370))) {
    _377 = ((_368 * 2.0f) - _369) - _370;
    _380 = ((_314 - _317) * 1.7320508f) * _367;
    _382 = atan(_380 / _377);
    _385 = (_377 < 0.0f);
    _386 = (_377 == 0.0f);
    _387 = (_380 >= 0.0f);
    _388 = (_380 < 0.0f);
    _397 = select(and(_387, _386), 90.0f, select(and(_388, _386), -90.0f, (select(and(_388, _385), (_382 + -3.1415927f), select(and(_387, _385), (_382 + 3.1415927f), _382)) * 57.295776f)));
    if (_397 < 0.0f) {
      _402 = (_397 + 360.0f);
    } else {
      _402 = _397;
    }
  } else {
    _402 = 0.0f;
  }
  _404 = min(max(_402, 0.0f), 360.0f);
  if (_404 < -180.0f) {
    _413 = (_404 + 360.0f);
  } else {
    if (_404 > 180.0f) {
      _413 = (_404 + -360.0f);
    } else {
      _413 = _404;
    }
  }
  _417 = saturate(1.0f - abs(_413 * 0.014814815f));  // [sem: expr_sat]
  _421 = (_417 * _417) * (3.0f - (_417 * 2.0f));
  _427 = ((_421 * _421) * ((_326 * 0.18f) * (0.03f - _368))) + _368;
  _440 = log2(max(0.0f, mad(-0.21492857f, _370, mad(-0.23651075f, _369, (_427 * 1.4514393f)))));
  _441 = log2(max(0.0f, mad(-0.09967592f, _370, mad(1.1762297f, _369, (_427 * -0.07655378f)))));
  _442 = log2(max(0.0f, mad(0.9977163f, _370, mad(-0.0060324497f, _369, (_427 * 0.008316148f)))));
  _443 = _440 * 0.30103f;
  _444 = _441 * 0.30103f;
  _445 = _442 * 0.30103f;
  _447 = (_440 * 0.2739373f) + 0.7790625f;
  _449 = (_441 * 0.2739373f) + 0.7790625f;
  _451 = (_442 * 0.2739373f) + 0.7790625f;
  _488 = select((_443 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_440 * 1.43712f)) + 1.0f)), _447);
  _489 = select((_444 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_441 * 1.43712f)) + 1.0f)), _449);
  _490 = select((_445 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_442 * 1.43712f)) + 1.0f)), _451);
  _506 = 1.0f - saturate(-0.78987026f - (_440 * 0.9446112f));
  _507 = 1.0f - saturate(-0.78987026f - (_441 * 0.9446112f));
  _508 = 1.0f - saturate(-0.78987026f - (_442 * 0.9446112f));
  _530 = max(0.0f, ((((_506 * _506) * (select((_443 > -0.57039833f), (1.04f - (1.56f / (exp2((_440 * 1.013354f) + 1.9201254f) + 1.0f))), _447) - _488)) * (3.0f - (_506 * 2.0f))) + _488));
  _531 = max(0.0f, ((((_507 * _507) * (select((_444 > -0.57039833f), (1.04f - (1.56f / (exp2((_441 * 1.013354f) + 1.9201254f) + 1.0f))), _449) - _489)) * (3.0f - (_507 * 2.0f))) + _489));
  _532 = max(0.0f, ((((_508 * _508) * (select((_445 > -0.57039833f), (1.04f - (1.56f / (exp2((_442 * 1.013354f) + 1.9201254f) + 1.0f))), _451) - _490)) * (3.0f - (_508 * 2.0f))) + _490));
  _548 = ((mad(-0.06537104f, _532, mad(1.4518155e-06f, _531, (_530 * 1.0653747f))) - _530) * 0.6f) + _530;
  _549 = ((mad(-0.2036677f, _532, mad(1.2036635f, _531, (_530 * -2.5716145e-07f))) - _531) * 0.6f) + _531;
  _550 = ((mad(0.99999964f, _532, mad(2.0954758e-08f, _531, (_530 * 1.8626451e-08f))) - _532) * 0.6f) + _532;
  _570 = _etcParams.w;
  _572 = 1.0f - abs(_570);
  _576 = saturate(_570);  // [sem: _570_sat]
  _577 = (_572 * saturate(saturate(max(0.0f, mad(-0.08325848f, _550, mad(-0.6217906f, _549, (_548 * 1.7050515f))))))) + _576;
  _578 = (_572 * saturate(saturate(max(0.0f, mad(-0.010548528f, _550, mad(1.1408027f, _549, (_548 * -0.13025719f))))))) + _576;
  _579 = (_572 * saturate(saturate(max(0.0f, mad(1.1529719f, _550, mad(-0.12896876f, _549, (_548 * -0.024003278f))))))) + _576;
  _581 = _colorGradingParams.w;
  if (_581 > 0.0f) {
    _584 = saturate(_581);  // [sem: _581_sat]
    _601 = (((max(0.0f, (1.0f - _577)) - _577) * _584) + _577);
    _602 = (((max(0.0f, (1.0f - _578)) - _578) * _584) + _578);
    _603 = (((max(0.0f, (1.0f - _579)) - _579) * _584) + _579);
  } else {
    _601 = _577;
    _602 = _578;
    _603 = _579;
  }
  _604 = _userImageAdjust.x;
  _605 = _userImageAdjust.y;
  _609 = _605 + 1.0f;
  _613 = _604 + 0.5f;
  _614 = ((_601 + -0.5f) * _609) + _613;
  _615 = ((_602 + -0.5f) * _609) + _613;
  _616 = ((_603 + -0.5f) * _609) + _613;
  _618 = _colorBlind0.x;
  _619 = _colorBlind0.y;
  _620 = _colorBlind0.z;
  _622 = _colorBlind1.x;
  _623 = _colorBlind1.y;
  _624 = _colorBlind1.z;
  _626 = _colorBlind2.x;
  _627 = _colorBlind2.y;
  _628 = _colorBlind2.z;
  _641 = _userImageAdjust.w;
  _646 = 2.2f / ((min(max(_641, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _657 = (TEXCOORD.x * 2.0f) + -1.0f;
  _658 = TEXCOORD.y * 2.0f;
  _659 = 1.0f - _658;
  _661 = _projToPrevProj[0].x;
  _662 = _projToPrevProj[1].x;
  _663 = _projToPrevProj[3].x;
  _665 = _projToPrevProj[0].y;
  _666 = _projToPrevProj[1].y;
  _667 = _projToPrevProj[3].y;
  _669 = _projToPrevProj[0].z;
  _670 = _projToPrevProj[1].z;
  _671 = _projToPrevProj[3].z;
  _673 = _projToPrevProj[0].w;
  _674 = _projToPrevProj[1].w;
  _675 = _projToPrevProj[3].w;
  _687 = mad(_671, 1e-07f, mad(_667, _659, (_663 * _657))) + _675;
  _690 = ((mad(_669, 1e-07f, mad(_665, _659, (_661 * _657))) + _673) / _687) - _657;
  _691 = ((mad(_670, 1e-07f, mad(_666, _659, (_662 * _657))) + _674) / _687) - _659;
  _692 = _postProcessParams.x;
  _694 = _localToneMappingParams.w;
  if (_694 > 0.0f) {
    _705 = saturate(1.0f - (sqrt((_691 * _691) + (_690 * _690)) * 2.0f));  // [sem: expr_sat]
  } else {
    _705 = 1.0f;  // [sem: expr_sat]
  }
  _708 = abs(_657);
  _709 = abs(_658 + -1.0f);
  _713 = saturate(1.0f - ((_705 * _692) * dot(float2(_708, _709), float2(_708, _709))));  // [sem: expr_sat]
  _718 = _viewDir.w;
  if (!(SV_Position.y < _718)) {
    _722 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_722 - _718))) {
      _727 = (_713 * exp2(log2(saturate(mad(_620, _616, mad(_619, _615, (_618 * _614))))) * _646));
      _728 = (_713 * exp2(log2(saturate(mad(_624, _616, mad(_623, _615, (_622 * _614))))) * _646));
      _729 = (_713 * exp2(log2(saturate(mad(_628, _616, mad(_627, _615, (_626 * _614))))) * _646));
    } else {
      _727 = 0.0f;
      _728 = 0.0f;
      _729 = 0.0f;
    }
  } else {
    _727 = 0.0f;
    _728 = 0.0f;
    _729 = 0.0f;
  }
  SV_Target.x = _727;
  SV_Target.y = _728;
  SV_Target.z = _729;
  SV_Target.w = _105;
  return SV_Target;
}
