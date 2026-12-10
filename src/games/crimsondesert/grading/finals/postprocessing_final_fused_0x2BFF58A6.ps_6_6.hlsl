Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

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
  float _17;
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
  float _382;
  float _383;
  float _384;
  float _654;
  float _655;
  float _656;
  float _889;
  float _890;
  float _891;
  float _1124;
  float _1125;
  float _1126;
  float _1359;
  float _1360;
  float _1361;
  float _1460;
  float _1461;
  float _1462;
  float _1498;
  float _1499;
  float _1500;
  float _1602;
  float _21;
  float _22;
  float _23;
  float _26;
  float _27;
  float _28;
  float _29;
  float _30;
  float _44;
  float _62;
  float _63;
  float4 _87;
  float4 _95;
  float _108;
  float _129;
  float _136;
  float _137;
  float _138;
  float _142;
  float _147;
  float _151;
  float _156;
  float _160;
  float _166;
  float _177;
  float _178;
  uint _181;
  uint _182;
  float _184;
  float _186;
  float _187;
  float _206;
  float _207;
  float _208;
  float _210;
  float _211;
  float _212;
  float _214;
  float _215;
  float _216;
  float _217;
  float _219;
  float _221;
  float _235;
  float _236;
  float _237;
  float _238;
  float _239;
  float _246;
  float _247;
  float _248;
  float _267;
  float _268;
  float _269;
  float _270;
  float _271;
  float _272;
  float _273;
  float _274;
  float _275;
  float _321;
  float _322;
  float _323;
  float _324;
  float _325;
  float _326;
  float _327;
  float _329;
  int _331;
  bool _332;
  float _335;
  float _344;
  float _345;
  float _346;
  float _347;
  float _353;
  float _356;
  float _363;
  float _364;
  float _365;
  float _394;
  float _419;
  float _420;
  float _421;
  float _440;
  float _441;
  float _442;
  float _445;
  float _451;
  float _453;
  float4 _461;
  float4 _466;
  float4 _471;
  float4 _476;
  float _513;
  float _514;
  float _515;
  float _516;
  float _523;
  float _524;
  float _525;
  float _544;
  float _545;
  float _546;
  float _547;
  float _548;
  float _549;
  float _550;
  float _551;
  float _552;
  float _598;
  float _599;
  float _600;
  float _601;
  float _602;
  float _603;
  float _604;
  float _607;
  float _616;
  float _617;
  float _618;
  float _619;
  float _625;
  float _628;
  float _635;
  float _636;
  float _637;
  float _666;
  float _691;
  float _692;
  float _693;
  float _713;
  float _748;
  float _749;
  float _750;
  float _751;
  float _758;
  float _759;
  float _760;
  float _779;
  float _780;
  float _781;
  float _782;
  float _783;
  float _784;
  float _785;
  float _786;
  float _787;
  float _833;
  float _834;
  float _835;
  float _836;
  float _837;
  float _838;
  float _839;
  float _842;
  float _851;
  float _852;
  float _853;
  float _854;
  float _860;
  float _863;
  float _870;
  float _871;
  float _872;
  float _901;
  float _926;
  float _927;
  float _928;
  float _948;
  float _983;
  float _984;
  float _985;
  float _986;
  float _993;
  float _994;
  float _995;
  float _1014;
  float _1015;
  float _1016;
  float _1017;
  float _1018;
  float _1019;
  float _1020;
  float _1021;
  float _1022;
  float _1068;
  float _1069;
  float _1070;
  float _1071;
  float _1072;
  float _1073;
  float _1074;
  float _1077;
  float _1086;
  float _1087;
  float _1088;
  float _1089;
  float _1095;
  float _1098;
  float _1105;
  float _1106;
  float _1107;
  float _1136;
  float _1161;
  float _1162;
  float _1163;
  float _1183;
  float _1218;
  float _1219;
  float _1220;
  float _1221;
  float _1228;
  float _1229;
  float _1230;
  float _1249;
  float _1250;
  float _1251;
  float _1252;
  float _1253;
  float _1254;
  float _1255;
  float _1256;
  float _1257;
  float _1303;
  float _1304;
  float _1305;
  float _1306;
  float _1307;
  float _1308;
  float _1309;
  float _1312;
  float _1321;
  float _1322;
  float _1323;
  float _1324;
  float _1330;
  float _1333;
  float _1340;
  float _1341;
  float _1342;
  float _1371;
  float _1396;
  float _1397;
  float _1398;
  float _1418;
  float _1427;
  float _1434;
  float _1437;
  float _1467;
  float _1469;
  float _1473;
  float _1474;
  float _1475;
  float _1476;
  float _1478;
  float _1481;
  float _1501;
  float _1502;
  float _1506;
  float _1510;
  float _1511;
  float _1512;
  float _1513;
  float _1515;
  float _1516;
  float _1517;
  float _1519;
  float _1520;
  float _1521;
  float _1523;
  float _1524;
  float _1525;
  float _1538;
  float _1543;
  float _1554;
  float _1555;
  float _1556;
  float _1558;
  float _1559;
  float _1560;
  float _1562;
  float _1563;
  float _1564;
  float _1566;
  float _1567;
  float _1568;
  float _1570;
  float _1571;
  float _1572;
  float _1584;
  float _1587;
  float _1588;
  float _1589;
  float _1591;
  float _1605;
  float _1606;
  float _1610;
  float _1615;
  bool _1619;
  _17 = _postProcessParams1.z;
  if (_17 > 0.0f) {
    _21 = _screenSizeAndInvSize.y;
    _22 = _screenSizeAndInvSize.z;
    _23 = _postProcessParams1.x;
    _26 = ((_23 * 0.5f) * _21) * _22;
    _27 = _postProcessParams1.y;
    _28 = _27 * -0.5f;
    _29 = _screenSizeAndInvSize.w;
    _30 = _postProcessParams1.w;
    [branch]
    if (_30 > 0.5f) {
      _44 = 1.0f - (max(max(max((abs(_26) - (_22 * 4.0f)), 0.0f), max((abs(_28) - (_29 * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _83 = min(max(((0.5f - _26) + (_44 * (TEXCOORD.x + -0.5f))), _22), (1.0f - _22));
      _84 = min(max(((0.5f - _28) + (_44 * (TEXCOORD.y + -0.5f))), _29), (1.0f - _29));
    } else {
      _62 = 1.0f - (_22 * 2.0f);
      _63 = 1.0f - (_29 * 2.0f);
      _83 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _22) - _26) / _62))) * _62) + _22);
      _84 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _28) - _29) / _63))) * _63) + _29);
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
  _108 = _postProcessParams.w;
  if (_108 > 0.0f) {
    _126 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_108 * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _101), _102), 0.0f))).x);
    _127 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, ((_108 * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _102)), 0.0f))).z);
  } else {
    _126 = _103;
    _127 = _105;
  }
  _129 = _slopeParams.w;
  if (_129 > 0.0f) {
    _136 = _time.x;
    _137 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _136;
    _138 = _137 * 0.7692308f;
    _142 = frac(abs(_138));
    _147 = _137 * 0.08130081f;
    _151 = frac(abs(_147));
    _156 = ((select((_147 >= (-0.0f - _147)), _151, (-0.0f - _151)) * 1230.0f) + 10.0f) * ((select((_138 >= (-0.0f - _138)), _142, (-0.0f - _142)) * 13.0f) + 1.0f);
    _160 = frac(abs(_156));
    _166 = ((0.0075000525f - (select((_156 >= (-0.0f - _156)), _160, (-0.0f - _160)) * 0.15f)) * _129) + 1.0f;
    _171 = (_166 * _126);
    _172 = (_166 * _104);
    _173 = (_166 * _127);
  } else {
    _171 = _126;
    _172 = _104;
    _173 = _127;
  }
  _177 = _screenSizeAndInvSize.x;
  _178 = _screenSizeAndInvSize.y;
  _181 = (uint)(_177 * saturate(_101));
  _182 = (uint)(_178 * saturate(_102));
  _184 = _exposure0.x;
  _186 = _userImageAdjust.z;
  _187 = _186 * _184;
  _206 = _slopeParams.x;
  _207 = _slopeParams.y;
  _208 = _slopeParams.z;
  _210 = _offsetParams.x;
  _211 = _offsetParams.y;
  _212 = _offsetParams.z;
  _214 = _powerParams.x;
  _215 = _powerParams.y;
  _216 = _powerParams.z;
  _217 = _187 * _206;
  _219 = _187 * _207;
  _221 = _187 * _208;
  _235 = exp2(log2(max(0.0f, (_210 + (_217 * max(0.0f, (((_171 * 1.70505f) - (_172 * 0.62179f)) - (_173 * 0.08326f))))))) * _214);
  _236 = exp2(log2(max(0.0f, (_211 + (_219 * max(0.0f, (((_172 * 1.1408f) - (_171 * 0.13026f)) - (_173 * 0.01055f))))))) * _215);
  _237 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_171 * -0.024f) - (_172 * 0.12897f)) + (_173 * 1.15297f)))) + _212))) * _216);
  _238 = _powerParams.w;
  _239 = dot(float3(_235, _236, _237), float3(0.212671f, 0.71516f, 0.072169f));
  _246 = ((_235 - _239) * _238) + _239;
  _247 = ((_236 - _239) * _238) + _239;
  _248 = ((_237 - _239) * _238) + _239;
  _267 = min(max(log2(mad(_248, 0.079223745f, mad(_247, 0.0784336f, (_246 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
  _268 = min(max(log2(mad(_248, 0.07916613f, mad(_247, 0.87846863f, (_246 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
  _269 = min(max(log2(mad(_248, 0.879143f, mad(_247, 0.0784336f, (_246 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
  _270 = _267 * 0.060606062f;
  _271 = _268 * 0.060606062f;
  _272 = _269 * 0.060606062f;
  _273 = _270 * _270;
  _274 = _271 * _271;
  _275 = _272 * _272;
  _321 = min(0.0f, (-0.0f - (((_267 * 0.0072181816f) + ((_273 * 0.4298f) + (((_273 * _273) * ((31.96f - (_267 * 2.4327273f)) + (_273 * 15.5f))) - ((_267 * 0.41624245f) * _273)))) + -0.00232f)));
  _322 = min(0.0f, (-0.0f - (((_268 * 0.0072181816f) + ((_274 * 0.4298f) + (((_274 * _274) * ((31.96f - (_268 * 2.4327273f)) + (_274 * 15.5f))) - ((_268 * 0.41624245f) * _274)))) + -0.00232f)));
  _323 = min(0.0f, (-0.0f - (((_269 * 0.0072181816f) + ((_275 * 0.4298f) + (((_275 * _275) * ((31.96f - (_269 * 2.4327273f)) + (_275 * 15.5f))) - ((_269 * 0.41624245f) * _275)))) + -0.00232f)));
  _324 = -0.0f - _321;
  _325 = -0.0f - _322;
  _326 = -0.0f - _323;
  _327 = dot(float3(_324, _325, _326), float3(0.2126f, 0.7152f, 0.0722f));
  _329 = _exposure2.x;
  _331 = _nightToneParm;
  _332 = (_331 == 1);
  if (_332) {
    _335 = _time.w;
    _344 = exp2(exp2(log2(abs((_335 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
    _345 = -0.79999995f / _344;
    _346 = -1.2f / _344;
    _347 = 0.20000005f / _344;
    _353 = saturate((_329 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
    _356 = saturate((_329 + -0.1f) * 2.0f);  // [sem: expr_sat]
    _363 = (_345 + 1.4f) + (_356 * (-0.39999998f - _345));
    _364 = (_346 + 1.6f) + (_356 * (-0.6f - _346));
    _365 = (_347 + 0.9f) + (_356 * (0.5f - _347));
    _382 = (lerp(_364, 1.2f, _353));  // [sem: blended]
    _383 = (lerp(_363, 1.0f, _353));  // [sem: blended]
    _384 = (lerp(_365, 1.4f, _353));  // [sem: blended]
  } else {
    _382 = ((saturate((_329 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
    _383 = 1.0f;  // [sem: blended]
    _384 = 1.4f;  // [sem: blended]
  }
  _394 = 1.0f - _382;
  _419 = ((exp2(log2(((saturate((_321 * _321) * _324) * _394) + _382) * _324) * _383) - _327) * _384) + _327;
  _420 = ((exp2(log2(((saturate((_322 * _322) * _325) * _394) + _382) * _325) * _383) - _327) * _384) + _327;
  _421 = ((exp2(log2(((saturate((_323 * _323) * _326) * _394) + _382) * _326) * _383) - _327) * _384) + _327;
  _440 = saturate(exp2(log2(mad(_421, -0.09902974f, mad(_420, -0.09802088f, (_419 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
  _441 = saturate(exp2(log2(mad(_421, -0.098961174f, mad(_420, 1.1519032f, (_419 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
  _442 = saturate(exp2(log2(mad(_421, 1.1510737f, mad(_420, -0.09804345f, (_419 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
  _445 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_101, _102));  // [sem: _3__36__0__0__g_depth_sample]
  if (!or((_445.x < 1e-07f), (_445.x == 1.0f))) {
    _451 = _postProcessParams.z;
    _453 = select((_451 >= 1.0f), 1.0f, 0.25f);
    _461 = __3__36__0__0__g_sceneColor.Load(int3(_181, ((int)((uint)((uint)(_182)) + (uint)(-1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _466 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_181)) + (uint)(-1))), _182, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _471 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_181)) + (uint)(1))), _182, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _476 = __3__36__0__0__g_sceneColor.Load(int3(_181, ((int)((uint)((uint)(_182)) + (uint)(1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _513 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_461.x * 1.70505f) - (_461.y * 0.62179f)) - (_461.z * 0.08326f)))) + _210))) * _214);
    _514 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_461.y * 1.1408f) - (_461.x * 0.13026f)) - (_461.z * 0.01055f)))) + _211))) * _215);
    _515 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_461.x * -0.024f) - (_461.y * 0.12897f)) + (_461.z * 1.15297f)))) + _212))) * _216);
    _516 = dot(float3(_513, _514, _515), float3(0.212671f, 0.71516f, 0.072169f));
    _523 = ((_513 - _516) * _238) + _516;
    _524 = ((_514 - _516) * _238) + _516;
    _525 = ((_515 - _516) * _238) + _516;
    _544 = min(max(log2(mad(_525, 0.079223745f, mad(_524, 0.0784336f, (_523 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _545 = min(max(log2(mad(_525, 0.07916613f, mad(_524, 0.87846863f, (_523 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _546 = min(max(log2(mad(_525, 0.879143f, mad(_524, 0.0784336f, (_523 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _547 = _544 * 0.060606062f;
    _548 = _545 * 0.060606062f;
    _549 = _546 * 0.060606062f;
    _550 = _547 * _547;
    _551 = _548 * _548;
    _552 = _549 * _549;
    _598 = min(0.0f, (-0.0f - (((_544 * 0.0072181816f) + ((_550 * 0.4298f) + (((_550 * _550) * ((31.96f - (_544 * 2.4327273f)) + (_550 * 15.5f))) - ((_544 * 0.41624245f) * _550)))) + -0.00232f)));
    _599 = min(0.0f, (-0.0f - (((_545 * 0.0072181816f) + ((_551 * 0.4298f) + (((_551 * _551) * ((31.96f - (_545 * 2.4327273f)) + (_551 * 15.5f))) - ((_545 * 0.41624245f) * _551)))) + -0.00232f)));
    _600 = min(0.0f, (-0.0f - (((_546 * 0.0072181816f) + ((_552 * 0.4298f) + (((_552 * _552) * ((31.96f - (_546 * 2.4327273f)) + (_552 * 15.5f))) - ((_546 * 0.41624245f) * _552)))) + -0.00232f)));
    _601 = -0.0f - _598;
    _602 = -0.0f - _599;
    _603 = -0.0f - _600;
    _604 = dot(float3(_601, _602, _603), float3(0.2126f, 0.7152f, 0.0722f));
    if (_332) {
      _607 = _time.w;
      _616 = exp2(exp2(log2(abs((_607 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _617 = -0.79999995f / _616;
      _618 = -1.2f / _616;
      _619 = 0.20000005f / _616;
      _625 = saturate((_329 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _628 = saturate((_329 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _635 = (_617 + 1.4f) + (_628 * (-0.39999998f - _617));
      _636 = (_618 + 1.6f) + (_628 * (-0.6f - _618));
      _637 = (_619 + 0.9f) + (_628 * (0.5f - _619));
      _654 = (lerp(_636, 1.2f, _625));  // [sem: blended]
      _655 = (lerp(_635, 1.0f, _625));  // [sem: blended]
      _656 = (lerp(_637, 1.4f, _625));  // [sem: blended]
    } else {
      _654 = ((saturate((_329 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _655 = 1.0f;  // [sem: blended]
      _656 = 1.4f;  // [sem: blended]
    }
    _666 = 1.0f - _654;
    _691 = ((exp2(log2(((saturate((_598 * _598) * _601) * _666) + _654) * _601) * _655) - _604) * _656) + _604;
    _692 = ((exp2(log2(((saturate((_599 * _599) * _602) * _666) + _654) * _602) * _655) - _604) * _656) + _604;
    _693 = ((exp2(log2(((saturate((_600 * _600) * _603) * _666) + _654) * _603) * _655) - _604) * _656) + _604;
    _713 = saturate(exp2(log2(mad(_693, -0.098961174f, mad(_692, 1.1519032f, (_691 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _748 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_466.x * 1.70505f) - (_466.y * 0.62179f)) - (_466.z * 0.08326f)))) + _210))) * _214);
    _749 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_466.y * 1.1408f) - (_466.x * 0.13026f)) - (_466.z * 0.01055f)))) + _211))) * _215);
    _750 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_466.x * -0.024f) - (_466.y * 0.12897f)) + (_466.z * 1.15297f)))) + _212))) * _216);
    _751 = dot(float3(_748, _749, _750), float3(0.212671f, 0.71516f, 0.072169f));
    _758 = ((_748 - _751) * _238) + _751;
    _759 = ((_749 - _751) * _238) + _751;
    _760 = ((_750 - _751) * _238) + _751;
    _779 = min(max(log2(mad(_760, 0.079223745f, mad(_759, 0.0784336f, (_758 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _780 = min(max(log2(mad(_760, 0.07916613f, mad(_759, 0.87846863f, (_758 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _781 = min(max(log2(mad(_760, 0.879143f, mad(_759, 0.0784336f, (_758 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _782 = _779 * 0.060606062f;
    _783 = _780 * 0.060606062f;
    _784 = _781 * 0.060606062f;
    _785 = _782 * _782;
    _786 = _783 * _783;
    _787 = _784 * _784;
    _833 = min(0.0f, (-0.0f - (((_779 * 0.0072181816f) + ((_785 * 0.4298f) + (((_785 * _785) * ((31.96f - (_779 * 2.4327273f)) + (_785 * 15.5f))) - ((_779 * 0.41624245f) * _785)))) + -0.00232f)));
    _834 = min(0.0f, (-0.0f - (((_780 * 0.0072181816f) + ((_786 * 0.4298f) + (((_786 * _786) * ((31.96f - (_780 * 2.4327273f)) + (_786 * 15.5f))) - ((_780 * 0.41624245f) * _786)))) + -0.00232f)));
    _835 = min(0.0f, (-0.0f - (((_781 * 0.0072181816f) + ((_787 * 0.4298f) + (((_787 * _787) * ((31.96f - (_781 * 2.4327273f)) + (_787 * 15.5f))) - ((_781 * 0.41624245f) * _787)))) + -0.00232f)));
    _836 = -0.0f - _833;
    _837 = -0.0f - _834;
    _838 = -0.0f - _835;
    _839 = dot(float3(_836, _837, _838), float3(0.2126f, 0.7152f, 0.0722f));
    if (_332) {
      _842 = _time.w;
      _851 = exp2(exp2(log2(abs((_842 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _852 = -0.79999995f / _851;
      _853 = -1.2f / _851;
      _854 = 0.20000005f / _851;
      _860 = saturate((_329 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _863 = saturate((_329 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _870 = (_852 + 1.4f) + (_863 * (-0.39999998f - _852));
      _871 = (_853 + 1.6f) + (_863 * (-0.6f - _853));
      _872 = (_854 + 0.9f) + (_863 * (0.5f - _854));
      _889 = (lerp(_871, 1.2f, _860));  // [sem: blended]
      _890 = (lerp(_870, 1.0f, _860));  // [sem: blended]
      _891 = (lerp(_872, 1.4f, _860));  // [sem: blended]
    } else {
      _889 = ((saturate((_329 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _890 = 1.0f;  // [sem: blended]
      _891 = 1.4f;  // [sem: blended]
    }
    _901 = 1.0f - _889;
    _926 = ((exp2(log2(((saturate((_833 * _833) * _836) * _901) + _889) * _836) * _890) - _839) * _891) + _839;
    _927 = ((exp2(log2(((saturate((_834 * _834) * _837) * _901) + _889) * _837) * _890) - _839) * _891) + _839;
    _928 = ((exp2(log2(((saturate((_835 * _835) * _838) * _901) + _889) * _838) * _890) - _839) * _891) + _839;
    _948 = saturate(exp2(log2(mad(_928, -0.098961174f, mad(_927, 1.1519032f, (_926 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _983 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_471.x * 1.70505f) - (_471.y * 0.62179f)) - (_471.z * 0.08326f)))) + _210))) * _214);
    _984 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_471.y * 1.1408f) - (_471.x * 0.13026f)) - (_471.z * 0.01055f)))) + _211))) * _215);
    _985 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_471.x * -0.024f) - (_471.y * 0.12897f)) + (_471.z * 1.15297f)))) + _212))) * _216);
    _986 = dot(float3(_983, _984, _985), float3(0.212671f, 0.71516f, 0.072169f));
    _993 = ((_983 - _986) * _238) + _986;
    _994 = ((_984 - _986) * _238) + _986;
    _995 = ((_985 - _986) * _238) + _986;
    _1014 = min(max(log2(mad(_995, 0.079223745f, mad(_994, 0.0784336f, (_993 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1015 = min(max(log2(mad(_995, 0.07916613f, mad(_994, 0.87846863f, (_993 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1016 = min(max(log2(mad(_995, 0.879143f, mad(_994, 0.0784336f, (_993 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1017 = _1014 * 0.060606062f;
    _1018 = _1015 * 0.060606062f;
    _1019 = _1016 * 0.060606062f;
    _1020 = _1017 * _1017;
    _1021 = _1018 * _1018;
    _1022 = _1019 * _1019;
    _1068 = min(0.0f, (-0.0f - (((_1014 * 0.0072181816f) + ((_1020 * 0.4298f) + (((_1020 * _1020) * ((31.96f - (_1014 * 2.4327273f)) + (_1020 * 15.5f))) - ((_1014 * 0.41624245f) * _1020)))) + -0.00232f)));
    _1069 = min(0.0f, (-0.0f - (((_1015 * 0.0072181816f) + ((_1021 * 0.4298f) + (((_1021 * _1021) * ((31.96f - (_1015 * 2.4327273f)) + (_1021 * 15.5f))) - ((_1015 * 0.41624245f) * _1021)))) + -0.00232f)));
    _1070 = min(0.0f, (-0.0f - (((_1016 * 0.0072181816f) + ((_1022 * 0.4298f) + (((_1022 * _1022) * ((31.96f - (_1016 * 2.4327273f)) + (_1022 * 15.5f))) - ((_1016 * 0.41624245f) * _1022)))) + -0.00232f)));
    _1071 = -0.0f - _1068;
    _1072 = -0.0f - _1069;
    _1073 = -0.0f - _1070;
    _1074 = dot(float3(_1071, _1072, _1073), float3(0.2126f, 0.7152f, 0.0722f));
    if (_332) {
      _1077 = _time.w;
      _1086 = exp2(exp2(log2(abs((_1077 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _1087 = -0.79999995f / _1086;
      _1088 = -1.2f / _1086;
      _1089 = 0.20000005f / _1086;
      _1095 = saturate((_329 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _1098 = saturate((_329 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _1105 = (_1087 + 1.4f) + (_1098 * (-0.39999998f - _1087));
      _1106 = (_1088 + 1.6f) + (_1098 * (-0.6f - _1088));
      _1107 = (_1089 + 0.9f) + (_1098 * (0.5f - _1089));
      _1124 = (lerp(_1107, 1.4f, _1095));  // [sem: blended]
      _1125 = (lerp(_1105, 1.0f, _1095));  // [sem: blended]
      _1126 = (lerp(_1106, 1.2f, _1095));  // [sem: blended]
    } else {
      _1124 = 1.4f;  // [sem: blended]
      _1125 = 1.0f;  // [sem: blended]
      _1126 = ((saturate((_329 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
    }
    _1136 = 1.0f - _1126;
    _1161 = ((exp2(log2(((saturate((_1068 * _1068) * _1071) * _1136) + _1126) * _1071) * _1125) - _1074) * _1124) + _1074;
    _1162 = ((exp2(log2(((saturate((_1069 * _1069) * _1072) * _1136) + _1126) * _1072) * _1125) - _1074) * _1124) + _1074;
    _1163 = ((exp2(log2(((saturate((_1070 * _1070) * _1073) * _1136) + _1126) * _1073) * _1125) - _1074) * _1124) + _1074;
    _1183 = saturate(exp2(log2(mad(_1163, -0.098961174f, mad(_1162, 1.1519032f, (_1161 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _1218 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_476.x * 1.70505f) - (_476.y * 0.62179f)) - (_476.z * 0.08326f)))) + _210))) * _214);
    _1219 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_476.y * 1.1408f) - (_476.x * 0.13026f)) - (_476.z * 0.01055f)))) + _211))) * _215);
    _1220 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_476.x * -0.024f) - (_476.y * 0.12897f)) + (_476.z * 1.15297f)))) + _212))) * _216);
    _1221 = dot(float3(_1218, _1219, _1220), float3(0.212671f, 0.71516f, 0.072169f));
    _1228 = ((_1218 - _1221) * _238) + _1221;
    _1229 = ((_1219 - _1221) * _238) + _1221;
    _1230 = ((_1220 - _1221) * _238) + _1221;
    _1249 = min(max(log2(mad(_1230, 0.079223745f, mad(_1229, 0.0784336f, (_1228 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1250 = min(max(log2(mad(_1230, 0.07916613f, mad(_1229, 0.87846863f, (_1228 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1251 = min(max(log2(mad(_1230, 0.879143f, mad(_1229, 0.0784336f, (_1228 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1252 = _1249 * 0.060606062f;
    _1253 = _1250 * 0.060606062f;
    _1254 = _1251 * 0.060606062f;
    _1255 = _1252 * _1252;
    _1256 = _1253 * _1253;
    _1257 = _1254 * _1254;
    _1303 = min(0.0f, (-0.0f - (((_1249 * 0.0072181816f) + ((_1255 * 0.4298f) + (((_1255 * _1255) * ((31.96f - (_1249 * 2.4327273f)) + (_1255 * 15.5f))) - ((_1249 * 0.41624245f) * _1255)))) + -0.00232f)));
    _1304 = min(0.0f, (-0.0f - (((_1250 * 0.0072181816f) + ((_1256 * 0.4298f) + (((_1256 * _1256) * ((31.96f - (_1250 * 2.4327273f)) + (_1256 * 15.5f))) - ((_1250 * 0.41624245f) * _1256)))) + -0.00232f)));
    _1305 = min(0.0f, (-0.0f - (((_1251 * 0.0072181816f) + ((_1257 * 0.4298f) + (((_1257 * _1257) * ((31.96f - (_1251 * 2.4327273f)) + (_1257 * 15.5f))) - ((_1251 * 0.41624245f) * _1257)))) + -0.00232f)));
    _1306 = -0.0f - _1303;
    _1307 = -0.0f - _1304;
    _1308 = -0.0f - _1305;
    _1309 = dot(float3(_1306, _1307, _1308), float3(0.2126f, 0.7152f, 0.0722f));
    if (_332) {
      _1312 = _time.w;
      _1321 = exp2(exp2(log2(abs((_1312 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _1322 = -0.79999995f / _1321;
      _1323 = -1.2f / _1321;
      _1324 = 0.20000005f / _1321;
      _1330 = saturate((_329 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _1333 = saturate((_329 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _1340 = (_1322 + 1.4f) + (_1333 * (-0.39999998f - _1322));
      _1341 = (_1323 + 1.6f) + (_1333 * (-0.6f - _1323));
      _1342 = (_1324 + 0.9f) + (_1333 * (0.5f - _1324));
      _1359 = (lerp(_1341, 1.2f, _1330));  // [sem: blended]
      _1360 = (lerp(_1340, 1.0f, _1330));  // [sem: blended]
      _1361 = (lerp(_1342, 1.4f, _1330));  // [sem: blended]
    } else {
      _1359 = ((saturate((_329 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _1360 = 1.0f;  // [sem: blended]
      _1361 = 1.4f;  // [sem: blended]
    }
    _1371 = 1.0f - _1359;
    _1396 = ((exp2(log2(((saturate((_1303 * _1303) * _1306) * _1371) + _1359) * _1306) * _1360) - _1309) * _1361) + _1309;
    _1397 = ((exp2(log2(((saturate((_1304 * _1304) * _1307) * _1371) + _1359) * _1307) * _1360) - _1309) * _1361) + _1309;
    _1398 = ((exp2(log2(((saturate((_1305 * _1305) * _1308) * _1371) + _1359) * _1308) * _1360) - _1309) * _1361) + _1309;
    _1418 = saturate(exp2(log2(mad(_1398, -0.098961174f, mad(_1397, 1.1519032f, (_1396 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _1427 = max(max(_441, _713), max(max(_948, _1183), _1418));
    _1434 = sqrt(saturate(min(min(min(_441, _713), min(min(_948, _1183), _1418)), (1.0f - _1427)) * (1.0f / _1427))) * (-1.0f / (((1.0f - _453) * 8.0f) + (_453 * 5.0f)));
    _1437 = 1.0f / ((_1434 * 4.0f) + 1.0f);
    // [sem: expr_sat]
    _1460 = saturate(((_1434 * (((saturate(exp2(log2(mad(_928, -0.09902974f, mad(_927, -0.09802088f, (_926 * 1.196879f)))) * 2.2f)) + saturate(exp2(log2(mad(_693, -0.09902974f, mad(_692, -0.09802088f, (_691 * 1.196879f)))) * 2.2f))) + saturate(exp2(log2(mad(_1163, -0.09902974f, mad(_1162, -0.09802088f, (_1161 * 1.196879f)))) * 2.2f))) + saturate(exp2(log2(mad(_1398, -0.09902974f, mad(_1397, -0.09802088f, (_1396 * 1.196879f)))) * 2.2f)))) + _440) * _1437);
    _1461 = saturate(((_1434 * (((_948 + _713) + _1183) + _1418)) + _441) * _1437);  // [sem: expr_sat]
    // [sem: expr_sat]
    _1462 = saturate(((_1434 * (((saturate(exp2(log2(mad(_928, 1.1510737f, mad(_927, -0.09804345f, (_926 * -0.052971635f)))) * 2.2f)) + saturate(exp2(log2(mad(_693, 1.1510737f, mad(_692, -0.09804345f, (_691 * -0.052971635f)))) * 2.2f))) + saturate(exp2(log2(mad(_1163, 1.1510737f, mad(_1162, -0.09804345f, (_1161 * -0.052971635f)))) * 2.2f))) + saturate(exp2(log2(mad(_1398, 1.1510737f, mad(_1397, -0.09804345f, (_1396 * -0.052971635f)))) * 2.2f)))) + _442) * _1437);
  } else {
    _1460 = _440;  // [sem: expr_sat]
    _1461 = _441;  // [sem: expr_sat]
    _1462 = _442;  // [sem: expr_sat]
  }
  _1467 = _etcParams.w;
  _1469 = 1.0f - abs(_1467);
  _1473 = saturate(_1467);  // [sem: _1467_sat]
  _1474 = (_1469 * saturate(_1460)) + _1473;
  _1475 = (_1469 * saturate(_1461)) + _1473;
  _1476 = (_1469 * saturate(_1462)) + _1473;
  _1478 = _colorGradingParams.w;
  if (_1478 > 0.0f) {
    _1481 = saturate(_1478);  // [sem: _1478_sat]
    _1498 = (((max(0.0f, (1.0f - _1474)) - _1474) * _1481) + _1474);
    _1499 = (((max(0.0f, (1.0f - _1475)) - _1475) * _1481) + _1475);
    _1500 = (((max(0.0f, (1.0f - _1476)) - _1476) * _1481) + _1476);
  } else {
    _1498 = _1474;
    _1499 = _1475;
    _1500 = _1476;
  }
  _1501 = _userImageAdjust.x;
  _1502 = _userImageAdjust.y;
  _1506 = _1502 + 1.0f;
  _1510 = _1501 + 0.5f;
  _1511 = ((_1498 + -0.5f) * _1506) + _1510;
  _1512 = ((_1499 + -0.5f) * _1506) + _1510;
  _1513 = ((_1500 + -0.5f) * _1506) + _1510;
  _1515 = _colorBlind0.x;
  _1516 = _colorBlind0.y;
  _1517 = _colorBlind0.z;
  _1519 = _colorBlind1.x;
  _1520 = _colorBlind1.y;
  _1521 = _colorBlind1.z;
  _1523 = _colorBlind2.x;
  _1524 = _colorBlind2.y;
  _1525 = _colorBlind2.z;
  _1538 = _userImageAdjust.w;
  _1543 = 2.2f / ((min(max(_1538, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _1554 = (TEXCOORD.x * 2.0f) + -1.0f;
  _1555 = TEXCOORD.y * 2.0f;
  _1556 = 1.0f - _1555;
  _1558 = _projToPrevProj[0].x;
  _1559 = _projToPrevProj[1].x;
  _1560 = _projToPrevProj[3].x;
  _1562 = _projToPrevProj[0].y;
  _1563 = _projToPrevProj[1].y;
  _1564 = _projToPrevProj[3].y;
  _1566 = _projToPrevProj[0].z;
  _1567 = _projToPrevProj[1].z;
  _1568 = _projToPrevProj[3].z;
  _1570 = _projToPrevProj[0].w;
  _1571 = _projToPrevProj[1].w;
  _1572 = _projToPrevProj[3].w;
  _1584 = mad(_1568, 1e-07f, mad(_1564, _1556, (_1560 * _1554))) + _1572;
  _1587 = ((mad(_1566, 1e-07f, mad(_1562, _1556, (_1558 * _1554))) + _1570) / _1584) - _1554;
  _1588 = ((mad(_1567, 1e-07f, mad(_1563, _1556, (_1559 * _1554))) + _1571) / _1584) - _1556;
  _1589 = _postProcessParams.x;
  _1591 = _localToneMappingParams.w;
  if (_1591 > 0.0f) {
    _1602 = saturate(1.0f - (sqrt((_1588 * _1588) + (_1587 * _1587)) * 2.0f));  // [sem: expr_sat]
  } else {
    _1602 = 1.0f;  // [sem: expr_sat]
  }
  _1605 = abs(_1554);
  _1606 = abs(_1555 + -1.0f);
  _1610 = saturate(1.0f - ((_1602 * _1589) * dot(float2(_1605, _1606), float2(_1605, _1606))));  // [sem: expr_sat]
  _1615 = _viewDir.w;
  _1619 = and((!(SV_Position.y < _1615)), (!(SV_Position.y >= (_178 - _1615))));
  SV_Target.x = select(_1619, (_1610 * exp2(log2(saturate(mad(_1517, _1513, mad(_1516, _1512, (_1515 * _1511))))) * _1543)), 0.0f);
  SV_Target.y = select(_1619, (_1610 * exp2(log2(saturate(mad(_1521, _1513, mad(_1520, _1512, (_1519 * _1511))))) * _1543)), 0.0f);
  SV_Target.z = select(_1619, (_1610 * exp2(log2(saturate(mad(_1525, _1513, mad(_1524, _1512, (_1523 * _1511))))) * _1543)), 0.0f);
  SV_Target.w = _106;
  return SV_Target;
}
