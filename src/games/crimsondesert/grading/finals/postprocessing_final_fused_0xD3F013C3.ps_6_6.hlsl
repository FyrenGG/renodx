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
  float _965;
  float _966;
  float _967;
  float _1003;
  float _1004;
  float _1005;
  float _1109;
  float _1131;
  float _1132;
  float _1133;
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
  float _259;
  float _263;
  float _267;
  float _268;
  float _269;
  float _270;
  float _271;
  float _272;
  float _280;
  float _282;
  float _284;
  float _288;
  float _292;
  float _293;
  float _294;
  float _313;
  float _315;
  float _317;
  float _319;
  float _353;
  float _354;
  float _355;
  float _358;
  float _366;
  float4 _374;
  float4 _379;
  float4 _384;
  float4 _389;
  float _426;
  float _427;
  float _428;
  float _429;
  float _436;
  float _437;
  float _438;
  float _439;
  float _440;
  float _441;
  float _442;
  float _443;
  float _444;
  float _452;
  float _454;
  float _456;
  float _463;
  float _464;
  float _465;
  float _484;
  float _486;
  float _488;
  float _524;
  float _559;
  float _560;
  float _561;
  float _562;
  float _569;
  float _570;
  float _571;
  float _572;
  float _573;
  float _574;
  float _575;
  float _576;
  float _577;
  float _585;
  float _587;
  float _589;
  float _596;
  float _597;
  float _598;
  float _617;
  float _619;
  float _621;
  float _657;
  float _692;
  float _693;
  float _694;
  float _695;
  float _702;
  float _703;
  float _704;
  float _705;
  float _706;
  float _707;
  float _708;
  float _709;
  float _710;
  float _718;
  float _720;
  float _722;
  float _729;
  float _730;
  float _731;
  float _750;
  float _752;
  float _754;
  float _790;
  float _825;
  float _826;
  float _827;
  float _828;
  float _835;
  float _836;
  float _837;
  float _838;
  float _839;
  float _840;
  float _841;
  float _842;
  float _843;
  float _851;
  float _853;
  float _855;
  float _862;
  float _863;
  float _864;
  float _883;
  float _885;
  float _887;
  float _923;
  float _932;
  float _939;
  float _942;
  float _974;
  float _978;
  float _979;
  float _980;
  float _981;
  float _986;
  float _1012;
  float _1016;
  float _1017;
  float _1018;
  float _1019;
  float _1049;
  float _1060;
  float _1061;
  float _1062;
  float _1090;
  float _1093;
  float _1094;
  float _1112;
  float _1113;
  float _1117;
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
  _259 = ((_toneMapParams0.x - _toneMapParams0.z) * _toneMapParams0.w) / _toneMapParams0.y;
  _263 = (_toneMapParams0.x - _toneMapParams0.z) - (_259 * _toneMapParams0.y);
  _267 = _246 / _toneMapParams0.z;
  _268 = _247 / _toneMapParams0.z;
  _269 = _248 / _toneMapParams0.z;
  _270 = saturate(_267);  // [sem: _267_sat]
  _271 = saturate(_268);  // [sem: _268_sat]
  _272 = saturate(_269);  // [sem: _269_sat]
  _280 = (_270 * _270) * (3.0f - (_270 * 2.0f));
  _282 = (_271 * _271) * (3.0f - (_271 * 2.0f));
  _284 = (_272 * _272) * (3.0f - (_272 * 2.0f));
  _288 = _259 + _toneMapParams0.z;
  _292 = select((_246 < _288), 0.0f, 1.0f);
  _293 = select((_247 < _288), 0.0f, 1.0f);
  _294 = select((_248 < _288), 0.0f, 1.0f);
  _313 = _246 - _toneMapParams0.z;
  _315 = _247 - _toneMapParams0.z;
  _317 = _248 - _toneMapParams0.z;
  _319 = ((-0.0f - ((_toneMapParams0.x * _toneMapParams0.y) / _263)) / _toneMapParams0.x) * 1.442695f;
  // [sem: expr_sat]
  _353 = saturate((((((pow(_267, _toneMapParams1.x)) * _toneMapParams0.z) + _toneMapParams1.y) * (1.0f - _280)) + ((_280 - _292) * ((_313 * _toneMapParams0.y) + _toneMapParams0.z))) + ((_toneMapParams0.x - (exp2(_319 * (_313 - _259)) * _263)) * _292));
  // [sem: expr_sat]
  _354 = saturate((((((pow(_268, _toneMapParams1.x)) * _toneMapParams0.z) + _toneMapParams1.y) * (1.0f - _282)) + ((_282 - _293) * ((_315 * _toneMapParams0.y) + _toneMapParams0.z))) + ((_toneMapParams0.x - (exp2(_319 * (_315 - _259)) * _263)) * _293));
  // [sem: expr_sat]
  _355 = saturate((((((pow(_269, _toneMapParams1.x)) * _toneMapParams0.z) + _toneMapParams1.y) * (1.0f - _284)) + ((_284 - _294) * ((_317 * _toneMapParams0.y) + _toneMapParams0.z))) + ((_toneMapParams0.x - (exp2(_319 * (_317 - _259)) * _263)) * _294));
  _358 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_101, _102));  // [sem: _3__36__0__0__g_depth_sample]
  if (!((_358.x < 1e-07f) || (_358.x == 1.0f))) {
    _366 = select((_postProcessParams.z >= 1.0f), 1.0f, 0.25f);
    _374 = __3__36__0__0__g_sceneColor.Load(int3(_181, ((int)((uint)((uint)(_182)) + (uint)(-1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _379 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_181)) + (uint)(-1))), _182, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _384 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_181)) + (uint)(1))), _182, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _389 = __3__36__0__0__g_sceneColor.Load(int3(_181, ((int)((uint)((uint)(_182)) + (uint)(1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _426 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_374.x * 1.70505f) - (_374.y * 0.62179f)) - (_374.z * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
    _427 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_374.y * 1.1408f) - (_374.x * 0.13026f)) - (_374.z * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
    _428 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_374.x * -0.024f) - (_374.y * 0.12897f)) + (_374.z * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
    _429 = dot(float3(_426, _427, _428), float3(0.212671f, 0.71516f, 0.072169f));
    _436 = ((_426 - _429) * _powerParams.w) + _429;
    _437 = ((_427 - _429) * _powerParams.w) + _429;
    _438 = ((_428 - _429) * _powerParams.w) + _429;
    _439 = _436 / _toneMapParams0.z;
    _440 = _437 / _toneMapParams0.z;
    _441 = _438 / _toneMapParams0.z;
    _442 = saturate(_439);  // [sem: _439_sat]
    _443 = saturate(_440);  // [sem: _440_sat]
    _444 = saturate(_441);  // [sem: _441_sat]
    _452 = (_442 * _442) * (3.0f - (_442 * 2.0f));
    _454 = (_443 * _443) * (3.0f - (_443 * 2.0f));
    _456 = (_444 * _444) * (3.0f - (_444 * 2.0f));
    _463 = select((_436 < _288), 0.0f, 1.0f);
    _464 = select((_437 < _288), 0.0f, 1.0f);
    _465 = select((_438 < _288), 0.0f, 1.0f);
    _484 = _436 - _toneMapParams0.z;
    _486 = _437 - _toneMapParams0.z;
    _488 = _438 - _toneMapParams0.z;
    // [sem: expr_sat]
    _524 = saturate((((((pow(_440, _toneMapParams1.x)) * _toneMapParams0.z) + _toneMapParams1.y) * (1.0f - _454)) + ((_454 - _464) * ((_486 * _toneMapParams0.y) + _toneMapParams0.z))) + ((_toneMapParams0.x - (exp2(_319 * (_486 - _259)) * _263)) * _464));
    _559 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_379.x * 1.70505f) - (_379.y * 0.62179f)) - (_379.z * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
    _560 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_379.y * 1.1408f) - (_379.x * 0.13026f)) - (_379.z * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
    _561 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_379.x * -0.024f) - (_379.y * 0.12897f)) + (_379.z * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
    _562 = dot(float3(_559, _560, _561), float3(0.212671f, 0.71516f, 0.072169f));
    _569 = ((_559 - _562) * _powerParams.w) + _562;
    _570 = ((_560 - _562) * _powerParams.w) + _562;
    _571 = ((_561 - _562) * _powerParams.w) + _562;
    _572 = _569 / _toneMapParams0.z;
    _573 = _570 / _toneMapParams0.z;
    _574 = _571 / _toneMapParams0.z;
    _575 = saturate(_572);  // [sem: _572_sat]
    _576 = saturate(_573);  // [sem: _573_sat]
    _577 = saturate(_574);  // [sem: _574_sat]
    _585 = (_575 * _575) * (3.0f - (_575 * 2.0f));
    _587 = (_576 * _576) * (3.0f - (_576 * 2.0f));
    _589 = (_577 * _577) * (3.0f - (_577 * 2.0f));
    _596 = select((_569 < _288), 0.0f, 1.0f);
    _597 = select((_570 < _288), 0.0f, 1.0f);
    _598 = select((_571 < _288), 0.0f, 1.0f);
    _617 = _569 - _toneMapParams0.z;
    _619 = _570 - _toneMapParams0.z;
    _621 = _571 - _toneMapParams0.z;
    // [sem: expr_sat]
    _657 = saturate((((((pow(_573, _toneMapParams1.x)) * _toneMapParams0.z) + _toneMapParams1.y) * (1.0f - _587)) + ((_587 - _597) * ((_619 * _toneMapParams0.y) + _toneMapParams0.z))) + ((_toneMapParams0.x - (exp2(_319 * (_619 - _259)) * _263)) * _597));
    _692 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_384.x * 1.70505f) - (_384.y * 0.62179f)) - (_384.z * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
    _693 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_384.y * 1.1408f) - (_384.x * 0.13026f)) - (_384.z * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
    _694 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_384.x * -0.024f) - (_384.y * 0.12897f)) + (_384.z * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
    _695 = dot(float3(_692, _693, _694), float3(0.212671f, 0.71516f, 0.072169f));
    _702 = ((_692 - _695) * _powerParams.w) + _695;
    _703 = ((_693 - _695) * _powerParams.w) + _695;
    _704 = ((_694 - _695) * _powerParams.w) + _695;
    _705 = _702 / _toneMapParams0.z;
    _706 = _703 / _toneMapParams0.z;
    _707 = _704 / _toneMapParams0.z;
    _708 = saturate(_705);  // [sem: _705_sat]
    _709 = saturate(_706);  // [sem: _706_sat]
    _710 = saturate(_707);  // [sem: _707_sat]
    _718 = (_708 * _708) * (3.0f - (_708 * 2.0f));
    _720 = (_709 * _709) * (3.0f - (_709 * 2.0f));
    _722 = (_710 * _710) * (3.0f - (_710 * 2.0f));
    _729 = select((_702 < _288), 0.0f, 1.0f);
    _730 = select((_703 < _288), 0.0f, 1.0f);
    _731 = select((_704 < _288), 0.0f, 1.0f);
    _750 = _702 - _toneMapParams0.z;
    _752 = _703 - _toneMapParams0.z;
    _754 = _704 - _toneMapParams0.z;
    // [sem: expr_sat]
    _790 = saturate((((((pow(_706, _toneMapParams1.x)) * _toneMapParams0.z) + _toneMapParams1.y) * (1.0f - _720)) + ((_720 - _730) * ((_752 * _toneMapParams0.y) + _toneMapParams0.z))) + ((_toneMapParams0.x - (exp2(_319 * (_752 - _259)) * _263)) * _730));
    _825 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_389.x * 1.70505f) - (_389.y * 0.62179f)) - (_389.z * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
    _826 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_389.y * 1.1408f) - (_389.x * 0.13026f)) - (_389.z * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
    _827 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_389.x * -0.024f) - (_389.y * 0.12897f)) + (_389.z * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
    _828 = dot(float3(_825, _826, _827), float3(0.212671f, 0.71516f, 0.072169f));
    _835 = ((_825 - _828) * _powerParams.w) + _828;
    _836 = ((_826 - _828) * _powerParams.w) + _828;
    _837 = ((_827 - _828) * _powerParams.w) + _828;
    _838 = _835 / _toneMapParams0.z;
    _839 = _836 / _toneMapParams0.z;
    _840 = _837 / _toneMapParams0.z;
    _841 = saturate(_838);  // [sem: _838_sat]
    _842 = saturate(_839);  // [sem: _839_sat]
    _843 = saturate(_840);  // [sem: _840_sat]
    _851 = (_841 * _841) * (3.0f - (_841 * 2.0f));
    _853 = (_842 * _842) * (3.0f - (_842 * 2.0f));
    _855 = (_843 * _843) * (3.0f - (_843 * 2.0f));
    _862 = select((_835 < _288), 0.0f, 1.0f);
    _863 = select((_836 < _288), 0.0f, 1.0f);
    _864 = select((_837 < _288), 0.0f, 1.0f);
    _883 = _835 - _toneMapParams0.z;
    _885 = _836 - _toneMapParams0.z;
    _887 = _837 - _toneMapParams0.z;
    // [sem: expr_sat]
    _923 = saturate((((((pow(_839, _toneMapParams1.x)) * _toneMapParams0.z) + _toneMapParams1.y) * (1.0f - _853)) + ((_853 - _863) * ((_885 * _toneMapParams0.y) + _toneMapParams0.z))) + ((_toneMapParams0.x - (exp2(_319 * (_885 - _259)) * _263)) * _863));
    _932 = max(max(_354, _524), max(max(_657, _790), _923));
    _939 = sqrt(saturate(min(min(min(_354, _524), min(min(_657, _790), _923)), (1.0f - _932)) * (1.0f / _932))) * (-1.0f / (((1.0f - _366) * 8.0f) + (_366 * 5.0f)));
    _942 = 1.0f / ((_939 * 4.0f) + 1.0f);
    // [sem: expr_sat]
    _965 = saturate(((_939 * (((saturate((((((pow(_572, _toneMapParams1.x)) * _toneMapParams0.z) + _toneMapParams1.y) * (1.0f - _585)) + ((_585 - _596) * ((_617 * _toneMapParams0.y) + _toneMapParams0.z))) + ((_toneMapParams0.x - (exp2(_319 * (_617 - _259)) * _263)) * _596)) + saturate((((((pow(_439, _toneMapParams1.x)) * _toneMapParams0.z) + _toneMapParams1.y) * (1.0f - _452)) + ((_452 - _463) * ((_484 * _toneMapParams0.y) + _toneMapParams0.z))) + ((_toneMapParams0.x - (exp2(_319 * (_484 - _259)) * _263)) * _463))) + saturate((((((pow(_705, _toneMapParams1.x)) * _toneMapParams0.z) + _toneMapParams1.y) * (1.0f - _718)) + ((_718 - _729) * ((_750 * _toneMapParams0.y) + _toneMapParams0.z))) + ((_toneMapParams0.x - (exp2(_319 * (_750 - _259)) * _263)) * _729))) + saturate((((((pow(_838, _toneMapParams1.x)) * _toneMapParams0.z) + _toneMapParams1.y) * (1.0f - _851)) + ((_851 - _862) * ((_883 * _toneMapParams0.y) + _toneMapParams0.z))) + ((_toneMapParams0.x - (exp2(_319 * (_883 - _259)) * _263)) * _862)))) + _353) * _942);
    _966 = saturate(((_939 * (((_657 + _524) + _790) + _923)) + _354) * _942);  // [sem: expr_sat]
    // [sem: expr_sat]
    _967 = saturate(((_939 * (((saturate((((((pow(_574, _toneMapParams1.x)) * _toneMapParams0.z) + _toneMapParams1.y) * (1.0f - _589)) + ((_589 - _598) * ((_621 * _toneMapParams0.y) + _toneMapParams0.z))) + ((_toneMapParams0.x - (exp2(_319 * (_621 - _259)) * _263)) * _598)) + saturate((((((pow(_441, _toneMapParams1.x)) * _toneMapParams0.z) + _toneMapParams1.y) * (1.0f - _456)) + ((_456 - _465) * ((_488 * _toneMapParams0.y) + _toneMapParams0.z))) + ((_toneMapParams0.x - (exp2(_319 * (_488 - _259)) * _263)) * _465))) + saturate((((((pow(_707, _toneMapParams1.x)) * _toneMapParams0.z) + _toneMapParams1.y) * (1.0f - _722)) + ((_722 - _731) * ((_754 * _toneMapParams0.y) + _toneMapParams0.z))) + ((_toneMapParams0.x - (exp2(_319 * (_754 - _259)) * _263)) * _731))) + saturate((((((pow(_840, _toneMapParams1.x)) * _toneMapParams0.z) + _toneMapParams1.y) * (1.0f - _855)) + ((_855 - _864) * ((_887 * _toneMapParams0.y) + _toneMapParams0.z))) + ((_toneMapParams0.x - (exp2(_319 * (_887 - _259)) * _263)) * _864)))) + _355) * _942);
  } else {
    _965 = _353;  // [sem: expr_sat]
    _966 = _354;  // [sem: expr_sat]
    _967 = _355;  // [sem: expr_sat]
  }
  _974 = 1.0f - abs(_etcParams.w);
  _978 = saturate(_etcParams.w);  // [sem: expr_sat]
  _979 = (_974 * saturate(_965)) + _978;
  _980 = (_974 * saturate(_966)) + _978;
  _981 = (_974 * saturate(_967)) + _978;
  if (_colorGradingParams.w > 0.0f) {
    _986 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
    _1003 = (((max(0.0f, (1.0f - _979)) - _979) * _986) + _979);
    _1004 = (((max(0.0f, (1.0f - _980)) - _980) * _986) + _980);
    _1005 = (((max(0.0f, (1.0f - _981)) - _981) * _986) + _981);
  } else {
    _1003 = _979;
    _1004 = _980;
    _1005 = _981;
  }
  _1012 = _userImageAdjust.y + 1.0f;
  _1016 = _userImageAdjust.x + 0.5f;
  _1017 = (_1012 * (_1003 + -0.5f)) + _1016;
  _1018 = (_1012 * (_1004 + -0.5f)) + _1016;
  _1019 = (_1012 * (_1005 + -0.5f)) + _1016;
  _1049 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _1060 = (TEXCOORD.x * 2.0f) + -1.0f;
  _1061 = TEXCOORD.y * 2.0f;
  _1062 = 1.0f - _1061;
  _1090 = mad((_projToPrevProj[3].z), 1e-07f, mad((_projToPrevProj[3].y), _1062, ((_projToPrevProj[3].x) * _1060))) + (_projToPrevProj[3].w);
  _1093 = ((mad((_projToPrevProj[0].z), 1e-07f, mad((_projToPrevProj[0].y), _1062, ((_projToPrevProj[0].x) * _1060))) + (_projToPrevProj[0].w)) / _1090) - _1060;
  _1094 = ((mad((_projToPrevProj[1].z), 1e-07f, mad((_projToPrevProj[1].y), _1062, ((_projToPrevProj[1].x) * _1060))) + (_projToPrevProj[1].w)) / _1090) - _1062;
  if (_localToneMappingParams.w > 0.0f) {
    _1109 = saturate(1.0f - (sqrt((_1094 * _1094) + (_1093 * _1093)) * 2.0f));  // [sem: expr_sat]
  } else {
    _1109 = 1.0f;  // [sem: expr_sat]
  }
  _1112 = abs(_1060);
  _1113 = abs(_1061 + -1.0f);
  _1117 = saturate(1.0f - ((_1109 * _postProcessParams.x) * dot(float2(_1112, _1113), float2(_1112, _1113))));  // [sem: expr_sat]
  if (!(SV_Position.y < _viewDir.w)) {
    if (!(SV_Position.y >= (_screenSizeAndInvSize.y - _viewDir.w))) {
      _1131 = (_1117 * exp2(log2(saturate(mad(_colorBlind0.z, _1019, mad(_colorBlind0.y, _1018, (_1017 * _colorBlind0.x))))) * _1049));
      _1132 = (_1117 * exp2(log2(saturate(mad(_colorBlind1.z, _1019, mad(_colorBlind1.y, _1018, (_1017 * _colorBlind1.x))))) * _1049));
      _1133 = (_1117 * exp2(log2(saturate(mad(_colorBlind2.z, _1019, mad(_colorBlind2.y, _1018, (_1017 * _colorBlind2.x))))) * _1049));
    } else {
      _1131 = 0.0f;
      _1132 = 0.0f;
      _1133 = 0.0f;
    }
  } else {
    _1131 = 0.0f;
    _1132 = 0.0f;
    _1133 = 0.0f;
  }
  SV_Target.x = _1131;
  SV_Target.y = _1132;
  SV_Target.z = _1133;
  SV_Target.w = _106;
  return SV_Target;
}
