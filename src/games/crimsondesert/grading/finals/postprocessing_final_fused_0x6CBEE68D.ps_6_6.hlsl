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
  float _374;
  float _375;
  float _376;
  float _614;
  float _615;
  float _616;
  float _861;
  float _862;
  float _863;
  float _964;
  float _1142;
  float _1143;
  float _1144;
  float _1372;
  float _1373;
  float _1374;
  float _1482;
  float _1483;
  float _1484;
  float _1583;
  float _1584;
  float _1585;
  float _1684;
  float _1685;
  float _1686;
  float _1776;
  float _1777;
  float _1778;
  float _1814;
  float _1815;
  float _1816;
  float _1917;
  float _1939;
  float _1940;
  float _1941;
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
  float _175;
  float _178;
  float _179;
  float _198;
  float _199;
  float _200;
  float _202;
  float _203;
  float _204;
  float _206;
  float _207;
  float _208;
  float _209;
  float _211;
  float _213;
  float _227;
  float _228;
  float _229;
  float _230;
  float _231;
  float _238;
  float _239;
  float _240;
  float _259;
  float _260;
  float _261;
  float _262;
  float _263;
  float _264;
  float _265;
  float _266;
  float _267;
  float _313;
  float _314;
  float _315;
  float _316;
  float _317;
  float _318;
  float _319;
  float _321;
  int _323;
  bool _324;
  float _327;
  float _336;
  float _337;
  float _338;
  float _339;
  float _345;
  float _348;
  float _355;
  float _356;
  float _357;
  float _386;
  float _411;
  float _412;
  float _413;
  float _432;
  float _433;
  float _434;
  float _436;
  float _437;
  float _438;
  float _439;
  float _473;
  float _474;
  float _475;
  float _476;
  float _483;
  float _484;
  float _485;
  float _504;
  float _505;
  float _506;
  float _507;
  float _508;
  float _509;
  float _510;
  float _511;
  float _512;
  float _558;
  float _559;
  float _560;
  float _561;
  float _562;
  float _563;
  float _564;
  float _567;
  float _576;
  float _577;
  float _578;
  float _579;
  float _585;
  float _588;
  float _595;
  float _596;
  float _597;
  float _626;
  float _651;
  float _652;
  float _653;
  float _678;
  float _682;
  float _683;
  float _684;
  float _685;
  float _686;
  float _720;
  float _721;
  float _722;
  float _723;
  float _730;
  float _731;
  float _732;
  float _751;
  float _752;
  float _753;
  float _754;
  float _755;
  float _756;
  float _757;
  float _758;
  float _759;
  float _805;
  float _806;
  float _807;
  float _808;
  float _809;
  float _810;
  float _811;
  float _814;
  float _823;
  float _824;
  float _825;
  float _826;
  float _832;
  float _835;
  float _842;
  float _843;
  float _844;
  float _873;
  float _898;
  float _899;
  float _900;
  float _925;
  float _926;
  float _927;
  float _928;
  float _929;
  float _930;
  float _937;
  float _938;
  float _939;
  float _941;
  float _953;
  float _955;
  float _965;
  float _966;
  float _967;
  float _1001;
  float _1002;
  float _1003;
  float _1004;
  float _1011;
  float _1012;
  float _1013;
  float _1032;
  float _1033;
  float _1034;
  float _1035;
  float _1036;
  float _1037;
  float _1038;
  float _1039;
  float _1040;
  float _1086;
  float _1087;
  float _1088;
  float _1089;
  float _1090;
  float _1091;
  float _1092;
  float _1095;
  float _1104;
  float _1105;
  float _1106;
  float _1107;
  float _1113;
  float _1116;
  float _1123;
  float _1124;
  float _1125;
  float _1154;
  float _1179;
  float _1180;
  float _1181;
  float _1203;
  float _1204;
  float _1205;
  float _1208;
  float _1214;
  float _1216;
  float _1231;
  float _1232;
  float _1233;
  float _1234;
  float _1241;
  float _1242;
  float _1243;
  float _1262;
  float _1263;
  float _1264;
  float _1265;
  float _1266;
  float _1267;
  float _1268;
  float _1269;
  float _1270;
  float _1316;
  float _1317;
  float _1318;
  float _1319;
  float _1320;
  float _1321;
  float _1322;
  float _1325;
  float _1334;
  float _1335;
  float _1336;
  float _1337;
  float _1343;
  float _1346;
  float _1353;
  float _1354;
  float _1355;
  float _1381;
  float _1382;
  float _1383;
  float _1384;
  float _1409;
  float _1410;
  float _1411;
  float _1431;
  float _1435;
  float _1444;
  float _1445;
  float _1446;
  float _1447;
  float _1453;
  float _1456;
  float _1463;
  float _1464;
  float _1465;
  float _1485;
  float _1510;
  float _1511;
  float _1512;
  float _1532;
  float _1536;
  float _1545;
  float _1546;
  float _1547;
  float _1548;
  float _1554;
  float _1557;
  float _1564;
  float _1565;
  float _1566;
  float _1586;
  float _1611;
  float _1612;
  float _1613;
  float _1633;
  float _1637;
  float _1646;
  float _1647;
  float _1648;
  float _1649;
  float _1655;
  float _1658;
  float _1665;
  float _1666;
  float _1667;
  float _1687;
  float _1712;
  float _1713;
  float _1714;
  float _1734;
  float _1743;
  float _1750;
  float _1753;
  float _1783;
  float _1785;
  float _1789;
  float _1790;
  float _1791;
  float _1792;
  float _1794;
  float _1797;
  float _1817;
  float _1818;
  float _1822;
  float _1826;
  float _1827;
  float _1828;
  float _1829;
  float _1831;
  float _1832;
  float _1833;
  float _1835;
  float _1836;
  float _1837;
  float _1839;
  float _1840;
  float _1841;
  float _1854;
  float _1859;
  float _1870;
  float _1871;
  float _1872;
  float _1874;
  float _1875;
  float _1876;
  float _1878;
  float _1879;
  float _1880;
  float _1882;
  float _1883;
  float _1884;
  float _1886;
  float _1887;
  float _1888;
  float _1900;
  float _1903;
  float _1904;
  float _1905;
  float _1906;
  float _1920;
  float _1921;
  float _1925;
  float _1930;
  float _1934;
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
  _175 = _exposure0.x;
  _178 = _userImageAdjust.z;
  _179 = (_175 * 0.65f) * _178;
  _198 = _slopeParams.x;
  _199 = _slopeParams.y;
  _200 = _slopeParams.z;
  _202 = _offsetParams.x;
  _203 = _offsetParams.y;
  _204 = _offsetParams.z;
  _206 = _powerParams.x;
  _207 = _powerParams.y;
  _208 = _powerParams.z;
  _209 = _179 * _198;
  _211 = _179 * _199;
  _213 = _179 * _200;
  _227 = exp2(log2(max(0.0f, (_202 + (_209 * max(0.0f, (((_171 * 1.70505f) - (_172 * 0.62179f)) - (_173 * 0.08326f))))))) * _206);
  _228 = exp2(log2(max(0.0f, (_203 + (_211 * max(0.0f, (((_172 * 1.1408f) - (_171 * 0.13026f)) - (_173 * 0.01055f))))))) * _207);
  _229 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_171 * -0.024f) - (_172 * 0.12897f)) + (_173 * 1.15297f)))) + _204))) * _208);
  _230 = _powerParams.w;
  _231 = dot(float3(_227, _228, _229), float3(0.212671f, 0.71516f, 0.072169f));
  _238 = ((_227 - _231) * _230) + _231;
  _239 = ((_228 - _231) * _230) + _231;
  _240 = ((_229 - _231) * _230) + _231;
  _259 = min(max(log2(mad(_240, 0.079223745f, mad(_239, 0.0784336f, (_238 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
  _260 = min(max(log2(mad(_240, 0.07916613f, mad(_239, 0.87846863f, (_238 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
  _261 = min(max(log2(mad(_240, 0.879143f, mad(_239, 0.0784336f, (_238 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
  _262 = _259 * 0.060606062f;
  _263 = _260 * 0.060606062f;
  _264 = _261 * 0.060606062f;
  _265 = _262 * _262;
  _266 = _263 * _263;
  _267 = _264 * _264;
  _313 = min(0.0f, (-0.0f - (((_259 * 0.0072181816f) + ((_265 * 0.4298f) + (((_265 * _265) * ((31.96f - (_259 * 2.4327273f)) + (_265 * 15.5f))) - ((_259 * 0.41624245f) * _265)))) + -0.00232f)));
  _314 = min(0.0f, (-0.0f - (((_260 * 0.0072181816f) + ((_266 * 0.4298f) + (((_266 * _266) * ((31.96f - (_260 * 2.4327273f)) + (_266 * 15.5f))) - ((_260 * 0.41624245f) * _266)))) + -0.00232f)));
  _315 = min(0.0f, (-0.0f - (((_261 * 0.0072181816f) + ((_267 * 0.4298f) + (((_267 * _267) * ((31.96f - (_261 * 2.4327273f)) + (_267 * 15.5f))) - ((_261 * 0.41624245f) * _267)))) + -0.00232f)));
  _316 = -0.0f - _313;
  _317 = -0.0f - _314;
  _318 = -0.0f - _315;
  _319 = dot(float3(_316, _317, _318), float3(0.2126f, 0.7152f, 0.0722f));
  _321 = _exposure2.x;
  _323 = _nightToneParm;
  _324 = (_323 == 1);
  if (_324) {
    _327 = _time.w;
    _336 = exp2(exp2(log2(abs((_327 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
    _337 = -0.79999995f / _336;
    _338 = -1.2f / _336;
    _339 = 0.20000005f / _336;
    _345 = saturate((_321 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
    _348 = saturate((_321 + -0.1f) * 2.0f);  // [sem: expr_sat]
    _355 = (_337 + 1.4f) + (_348 * (-0.39999998f - _337));
    _356 = (_338 + 1.6f) + (_348 * (-0.6f - _338));
    _357 = (_339 + 0.9f) + (_348 * (0.5f - _339));
    _374 = (lerp(_356, 1.2f, _345));  // [sem: blended]
    _375 = (lerp(_355, 1.0f, _345));  // [sem: blended]
    _376 = (lerp(_357, 1.4f, _345));  // [sem: blended]
  } else {
    _374 = ((saturate((_321 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
    _375 = 1.0f;  // [sem: blended]
    _376 = 1.4f;  // [sem: blended]
  }
  _386 = 1.0f - _374;
  _411 = ((exp2(log2(((saturate((_313 * _313) * _316) * _386) + _374) * _316) * _375) - _319) * _376) + _319;
  _412 = ((exp2(log2(((saturate((_314 * _314) * _317) * _386) + _374) * _317) * _375) - _319) * _376) + _319;
  _413 = ((exp2(log2(((saturate((_315 * _315) * _318) * _386) + _374) * _318) * _375) - _319) * _376) + _319;
  _432 = saturate(exp2(log2(mad(_413, -0.09902974f, mad(_412, -0.09802088f, (_411 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
  _433 = saturate(exp2(log2(mad(_413, -0.098961174f, mad(_412, 1.1519032f, (_411 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
  _434 = saturate(exp2(log2(mad(_413, 1.1510737f, mad(_412, -0.09804345f, (_411 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
  _436 = _localToneMappingParams.x;
  _437 = _436 * _171;
  _438 = _436 * _172;
  _439 = _436 * _173;
  _473 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_437 * 1.70505f) - (_438 * 0.62179f)) - (_439 * 0.08326f)))) + _202))) * _206);
  _474 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_438 * 1.1408f) - (_437 * 0.13026f)) - (_439 * 0.01055f)))) + _203))) * _207);
  _475 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_437 * -0.024f) - (_438 * 0.12897f)) + (_439 * 1.15297f)))) + _204))) * _208);
  _476 = dot(float3(_473, _474, _475), float3(0.212671f, 0.71516f, 0.072169f));
  _483 = ((_473 - _476) * _230) + _476;
  _484 = ((_474 - _476) * _230) + _476;
  _485 = ((_475 - _476) * _230) + _476;
  _504 = min(max(log2(mad(_485, 0.079223745f, mad(_484, 0.0784336f, (_483 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
  _505 = min(max(log2(mad(_485, 0.07916613f, mad(_484, 0.87846863f, (_483 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
  _506 = min(max(log2(mad(_485, 0.879143f, mad(_484, 0.0784336f, (_483 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
  _507 = _504 * 0.060606062f;
  _508 = _505 * 0.060606062f;
  _509 = _506 * 0.060606062f;
  _510 = _507 * _507;
  _511 = _508 * _508;
  _512 = _509 * _509;
  _558 = min(0.0f, (-0.0f - (((_504 * 0.0072181816f) + ((_510 * 0.4298f) + (((_510 * _510) * ((31.96f - (_504 * 2.4327273f)) + (_510 * 15.5f))) - ((_504 * 0.41624245f) * _510)))) + -0.00232f)));
  _559 = min(0.0f, (-0.0f - (((_505 * 0.0072181816f) + ((_511 * 0.4298f) + (((_511 * _511) * ((31.96f - (_505 * 2.4327273f)) + (_511 * 15.5f))) - ((_505 * 0.41624245f) * _511)))) + -0.00232f)));
  _560 = min(0.0f, (-0.0f - (((_506 * 0.0072181816f) + ((_512 * 0.4298f) + (((_512 * _512) * ((31.96f - (_506 * 2.4327273f)) + (_512 * 15.5f))) - ((_506 * 0.41624245f) * _512)))) + -0.00232f)));
  _561 = -0.0f - _558;
  _562 = -0.0f - _559;
  _563 = -0.0f - _560;
  _564 = dot(float3(_561, _562, _563), float3(0.2126f, 0.7152f, 0.0722f));
  if (_324) {
    _567 = _time.w;
    _576 = exp2(exp2(log2(abs((_567 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
    _577 = -0.79999995f / _576;
    _578 = -1.2f / _576;
    _579 = 0.20000005f / _576;
    _585 = saturate((_321 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
    _588 = saturate((_321 + -0.1f) * 2.0f);  // [sem: expr_sat]
    _595 = (_577 + 1.4f) + (_588 * (-0.39999998f - _577));
    _596 = (_578 + 1.6f) + (_588 * (-0.6f - _578));
    _597 = (_579 + 0.9f) + (_588 * (0.5f - _579));
    _614 = (lerp(_596, 1.2f, _585));  // [sem: blended]
    _615 = (lerp(_595, 1.0f, _585));  // [sem: blended]
    _616 = (lerp(_597, 1.4f, _585));  // [sem: blended]
  } else {
    _614 = ((saturate((_321 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
    _615 = 1.0f;  // [sem: blended]
    _616 = 1.4f;  // [sem: blended]
  }
  _626 = 1.0f - _614;
  _651 = ((exp2(log2(((saturate((_558 * _558) * _561) * _626) + _614) * _561) * _615) - _564) * _616) + _564;
  _652 = ((exp2(log2(((saturate((_559 * _559) * _562) * _626) + _614) * _562) * _615) - _564) * _616) + _564;
  _653 = ((exp2(log2(((saturate((_560 * _560) * _563) * _626) + _614) * _563) * _615) - _564) * _616) + _564;
  _678 = dot(float3(saturate(saturate(exp2(log2(mad(_653, -0.09902974f, mad(_652, -0.09802088f, (_651 * 1.196879f)))) * 2.2f))), saturate(saturate(exp2(log2(mad(_653, -0.098961174f, mad(_652, 1.1519032f, (_651 * -0.052896854f)))) * 2.2f))), saturate(saturate(exp2(log2(mad(_653, 1.1510737f, mad(_652, -0.09804345f, (_651 * -0.052971635f)))) * 2.2f)))), float3(0.1f, 0.7f, 0.2f));
  _682 = dot(float3(saturate(_432), saturate(_433), saturate(_434)), float3(0.1f, 0.7f, 0.2f));
  _683 = _localToneMappingParams.y;
  _684 = _683 * _171;
  _685 = _683 * _172;
  _686 = _683 * _173;
  _720 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_684 * 1.70505f) - (_685 * 0.62179f)) - (_686 * 0.08326f)))) + _202))) * _206);
  _721 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_685 * 1.1408f) - (_684 * 0.13026f)) - (_686 * 0.01055f)))) + _203))) * _207);
  _722 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_684 * -0.024f) - (_685 * 0.12897f)) + (_686 * 1.15297f)))) + _204))) * _208);
  _723 = dot(float3(_720, _721, _722), float3(0.212671f, 0.71516f, 0.072169f));
  _730 = ((_720 - _723) * _230) + _723;
  _731 = ((_721 - _723) * _230) + _723;
  _732 = ((_722 - _723) * _230) + _723;
  _751 = min(max(log2(mad(_732, 0.079223745f, mad(_731, 0.0784336f, (_730 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
  _752 = min(max(log2(mad(_732, 0.07916613f, mad(_731, 0.87846863f, (_730 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
  _753 = min(max(log2(mad(_732, 0.879143f, mad(_731, 0.0784336f, (_730 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
  _754 = _751 * 0.060606062f;
  _755 = _752 * 0.060606062f;
  _756 = _753 * 0.060606062f;
  _757 = _754 * _754;
  _758 = _755 * _755;
  _759 = _756 * _756;
  _805 = min(0.0f, (-0.0f - (((_751 * 0.0072181816f) + ((_757 * 0.4298f) + (((_757 * _757) * ((31.96f - (_751 * 2.4327273f)) + (_757 * 15.5f))) - ((_751 * 0.41624245f) * _757)))) + -0.00232f)));
  _806 = min(0.0f, (-0.0f - (((_752 * 0.0072181816f) + ((_758 * 0.4298f) + (((_758 * _758) * ((31.96f - (_752 * 2.4327273f)) + (_758 * 15.5f))) - ((_752 * 0.41624245f) * _758)))) + -0.00232f)));
  _807 = min(0.0f, (-0.0f - (((_753 * 0.0072181816f) + ((_759 * 0.4298f) + (((_759 * _759) * ((31.96f - (_753 * 2.4327273f)) + (_759 * 15.5f))) - ((_753 * 0.41624245f) * _759)))) + -0.00232f)));
  _808 = -0.0f - _805;
  _809 = -0.0f - _806;
  _810 = -0.0f - _807;
  _811 = dot(float3(_808, _809, _810), float3(0.2126f, 0.7152f, 0.0722f));
  if (_324) {
    _814 = _time.w;
    _823 = exp2(exp2(log2(abs((_814 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
    _824 = -0.79999995f / _823;
    _825 = -1.2f / _823;
    _826 = 0.20000005f / _823;
    _832 = saturate((_321 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
    _835 = saturate((_321 + -0.1f) * 2.0f);  // [sem: expr_sat]
    _842 = (_824 + 1.4f) + (_835 * (-0.39999998f - _824));
    _843 = (_825 + 1.6f) + (_835 * (-0.6f - _825));
    _844 = (_826 + 0.9f) + (_835 * (0.5f - _826));
    _861 = (lerp(_843, 1.2f, _832));  // [sem: blended]
    _862 = (lerp(_842, 1.0f, _832));  // [sem: blended]
    _863 = (lerp(_844, 1.4f, _832));  // [sem: blended]
  } else {
    _861 = ((saturate((_321 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
    _862 = 1.0f;  // [sem: blended]
    _863 = 1.4f;  // [sem: blended]
  }
  _873 = 1.0f - _861;
  _898 = ((exp2(log2(((saturate((_805 * _805) * _808) * _873) + _861) * _808) * _862) - _811) * _863) + _811;
  _899 = ((exp2(log2(((saturate((_806 * _806) * _809) * _873) + _861) * _809) * _862) - _811) * _863) + _811;
  _900 = ((exp2(log2(((saturate((_807 * _807) * _810) * _873) + _861) * _810) * _862) - _811) * _863) + _811;
  _925 = dot(float3(saturate(saturate(exp2(log2(mad(_900, -0.09902974f, mad(_899, -0.09802088f, (_898 * 1.196879f)))) * 2.2f))), saturate(saturate(exp2(log2(mad(_900, -0.098961174f, mad(_899, 1.1519032f, (_898 * -0.052896854f)))) * 2.2f))), saturate(saturate(exp2(log2(mad(_900, 1.1510737f, mad(_899, -0.09804345f, (_898 * -0.052971635f)))) * 2.2f)))), float3(0.1f, 0.7f, 0.2f));
  _926 = _678 + -0.5f;
  _927 = _682 + -0.5f;
  _928 = _925 + -0.5f;
  _929 = _localToneMappingParams.z;
  _930 = _929 * -0.7213475f;
  _937 = exp2((_926 * _926) * _930);
  _938 = exp2((_927 * _927) * _930);
  _939 = exp2((_928 * _928) * _930);
  _941 = dot(float3(_937, _938, _939), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _953 = dot(float3(max(_432, 0.0f), max(_433, 0.0f), max(_434, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _955 = max(dot(float3(((_937 / _941) * _678), ((_938 / _941) * _682), ((_939 / _941) * _925)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _953;
  if (!(_953 > 0.007f)) {
    _964 = ((((_953 * _953) * 20408.16f) * (_955 + -1.0f)) + 1.0f);
  } else {
    _964 = _955;
  }
  _965 = _964 * _171;
  _966 = _964 * _172;
  _967 = _964 * _173;
  _1001 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_965 * 1.70505f) - (_966 * 0.62179f)) - (_967 * 0.08326f)))) + _202))) * _206);
  _1002 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_966 * 1.1408f) - (_965 * 0.13026f)) - (_967 * 0.01055f)))) + _203))) * _207);
  _1003 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_965 * -0.024f) - (_966 * 0.12897f)) + (_967 * 1.15297f)))) + _204))) * _208);
  _1004 = dot(float3(_1001, _1002, _1003), float3(0.212671f, 0.71516f, 0.072169f));
  _1011 = ((_1001 - _1004) * _230) + _1004;
  _1012 = ((_1002 - _1004) * _230) + _1004;
  _1013 = ((_1003 - _1004) * _230) + _1004;
  _1032 = min(max(log2(mad(_1013, 0.079223745f, mad(_1012, 0.0784336f, (_1011 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
  _1033 = min(max(log2(mad(_1013, 0.07916613f, mad(_1012, 0.87846863f, (_1011 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
  _1034 = min(max(log2(mad(_1013, 0.879143f, mad(_1012, 0.0784336f, (_1011 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
  _1035 = _1032 * 0.060606062f;
  _1036 = _1033 * 0.060606062f;
  _1037 = _1034 * 0.060606062f;
  _1038 = _1035 * _1035;
  _1039 = _1036 * _1036;
  _1040 = _1037 * _1037;
  _1086 = min(0.0f, (-0.0f - (((_1032 * 0.0072181816f) + ((_1038 * 0.4298f) + (((_1038 * _1038) * ((31.96f - (_1032 * 2.4327273f)) + (_1038 * 15.5f))) - ((_1032 * 0.41624245f) * _1038)))) + -0.00232f)));
  _1087 = min(0.0f, (-0.0f - (((_1033 * 0.0072181816f) + ((_1039 * 0.4298f) + (((_1039 * _1039) * ((31.96f - (_1033 * 2.4327273f)) + (_1039 * 15.5f))) - ((_1033 * 0.41624245f) * _1039)))) + -0.00232f)));
  _1088 = min(0.0f, (-0.0f - (((_1034 * 0.0072181816f) + ((_1040 * 0.4298f) + (((_1040 * _1040) * ((31.96f - (_1034 * 2.4327273f)) + (_1040 * 15.5f))) - ((_1034 * 0.41624245f) * _1040)))) + -0.00232f)));
  _1089 = -0.0f - _1086;
  _1090 = -0.0f - _1087;
  _1091 = -0.0f - _1088;
  _1092 = dot(float3(_1089, _1090, _1091), float3(0.2126f, 0.7152f, 0.0722f));
  if (_324) {
    _1095 = _time.w;
    _1104 = exp2(exp2(log2(abs((_1095 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
    _1105 = -0.79999995f / _1104;
    _1106 = -1.2f / _1104;
    _1107 = 0.20000005f / _1104;
    _1113 = saturate((_321 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
    _1116 = saturate((_321 + -0.1f) * 2.0f);  // [sem: expr_sat]
    _1123 = (_1105 + 1.4f) + (_1116 * (-0.39999998f - _1105));
    _1124 = (_1106 + 1.6f) + (_1116 * (-0.6f - _1106));
    _1125 = (_1107 + 0.9f) + (_1116 * (0.5f - _1107));
    _1142 = (lerp(_1124, 1.2f, _1113));  // [sem: blended]
    _1143 = (lerp(_1123, 1.0f, _1113));  // [sem: blended]
    _1144 = (lerp(_1125, 1.4f, _1113));  // [sem: blended]
  } else {
    _1142 = ((saturate((_321 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
    _1143 = 1.0f;  // [sem: blended]
    _1144 = 1.4f;  // [sem: blended]
  }
  _1154 = 1.0f - _1142;
  _1179 = ((exp2(log2(((saturate((_1086 * _1086) * _1089) * _1154) + _1142) * _1089) * _1143) - _1092) * _1144) + _1092;
  _1180 = ((exp2(log2(((saturate((_1087 * _1087) * _1090) * _1154) + _1142) * _1090) * _1143) - _1092) * _1144) + _1092;
  _1181 = ((exp2(log2(((saturate((_1088 * _1088) * _1091) * _1154) + _1142) * _1091) * _1143) - _1092) * _1144) + _1092;
  _1203 = max(saturate(exp2(log2(mad(_1181, -0.09902974f, mad(_1180, -0.09802088f, (_1179 * 1.196879f)))) * 2.2f)), 0.0f);
  _1204 = max(saturate(exp2(log2(mad(_1181, -0.098961174f, mad(_1180, 1.1519032f, (_1179 * -0.052896854f)))) * 2.2f)), 0.0f);
  _1205 = max(saturate(exp2(log2(mad(_1181, 1.1510737f, mad(_1180, -0.09804345f, (_1179 * -0.052971635f)))) * 2.2f)), 0.0f);
  _1208 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_101, _102));  // [sem: _3__36__0__0__g_depth_sample]
  if (!or((_1208.x < 1e-07f), (_1208.x == 1.0f))) {
    _1214 = _postProcessParams.z;
    _1216 = select((_1214 >= 1.0f), 1.0f, 0.25f);
    _1231 = exp2(log2(max(0.0f, _202)) * _206);
    _1232 = exp2(log2(max(0.0f, _203)) * _207);
    _1233 = exp2(log2(max(0.0f, _204)) * _208);
    _1234 = dot(float3(_1231, _1232, _1233), float3(0.212671f, 0.71516f, 0.072169f));
    _1241 = ((_1231 - _1234) * _230) + _1234;
    _1242 = ((_1232 - _1234) * _230) + _1234;
    _1243 = ((_1233 - _1234) * _230) + _1234;
    _1262 = min(max(log2(mad(_1243, 0.079223745f, mad(_1242, 0.0784336f, (_1241 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1263 = min(max(log2(mad(_1243, 0.07916613f, mad(_1242, 0.87846863f, (_1241 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1264 = min(max(log2(mad(_1243, 0.879143f, mad(_1242, 0.0784336f, (_1241 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1265 = _1262 * 0.060606062f;
    _1266 = _1263 * 0.060606062f;
    _1267 = _1264 * 0.060606062f;
    _1268 = _1265 * _1265;
    _1269 = _1266 * _1266;
    _1270 = _1267 * _1267;
    _1316 = min(0.0f, (-0.0f - (((_1262 * 0.0072181816f) + ((_1268 * 0.4298f) + (((_1268 * _1268) * ((31.96f - (_1262 * 2.4327273f)) + (_1268 * 15.5f))) - ((_1262 * 0.41624245f) * _1268)))) + -0.00232f)));
    _1317 = min(0.0f, (-0.0f - (((_1263 * 0.0072181816f) + ((_1269 * 0.4298f) + (((_1269 * _1269) * ((31.96f - (_1263 * 2.4327273f)) + (_1269 * 15.5f))) - ((_1263 * 0.41624245f) * _1269)))) + -0.00232f)));
    _1318 = min(0.0f, (-0.0f - (((_1264 * 0.0072181816f) + ((_1270 * 0.4298f) + (((_1270 * _1270) * ((31.96f - (_1264 * 2.4327273f)) + (_1270 * 15.5f))) - ((_1264 * 0.41624245f) * _1270)))) + -0.00232f)));
    _1319 = -0.0f - _1316;
    _1320 = -0.0f - _1317;
    _1321 = -0.0f - _1318;
    _1322 = dot(float3(_1319, _1320, _1321), float3(0.2126f, 0.7152f, 0.0722f));
    if (_324) {
      _1325 = _time.w;
      _1334 = exp2(exp2(log2(abs((_1325 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _1335 = -0.79999995f / _1334;
      _1336 = -1.2f / _1334;
      _1337 = 0.20000005f / _1334;
      _1343 = saturate((_321 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _1346 = saturate((_321 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _1353 = (_1335 + 1.4f) + (_1346 * (-0.39999998f - _1335));
      _1354 = (_1336 + 1.6f) + (_1346 * (-0.6f - _1336));
      _1355 = (_1337 + 0.9f) + (_1346 * (0.5f - _1337));
      _1372 = (lerp(_1354, 1.2f, _1343));  // [sem: blended]
      _1373 = (lerp(_1353, 1.0f, _1343));  // [sem: blended]
      _1374 = (lerp(_1355, 1.4f, _1343));  // [sem: blended]
    } else {
      _1372 = ((saturate((_321 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _1373 = 1.0f;  // [sem: blended]
      _1374 = 1.4f;  // [sem: blended]
    }
    _1381 = saturate((_1316 * _1316) * _1319);  // [sem: expr_sat]
    _1382 = saturate((_1317 * _1317) * _1320);  // [sem: expr_sat]
    _1383 = saturate((_1318 * _1318) * _1321);  // [sem: expr_sat]
    _1384 = 1.0f - _1372;
    _1409 = ((exp2(log2(((_1381 * _1384) + _1372) * _1319) * _1373) - _1322) * _1374) + _1322;
    _1410 = ((exp2(log2(((_1382 * _1384) + _1372) * _1320) * _1373) - _1322) * _1374) + _1322;
    _1411 = ((exp2(log2(((_1383 * _1384) + _1372) * _1321) * _1373) - _1322) * _1374) + _1322;
    _1431 = saturate(exp2(log2(mad(_1411, -0.098961174f, mad(_1410, 1.1519032f, (_1409 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    if (_324) {
      _1435 = _time.w;
      _1444 = exp2(exp2(log2(abs((_1435 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _1445 = -0.79999995f / _1444;
      _1446 = -1.2f / _1444;
      _1447 = 0.20000005f / _1444;
      _1453 = saturate((_321 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _1456 = saturate((_321 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _1463 = (_1445 + 1.4f) + (_1456 * (-0.39999998f - _1445));
      _1464 = (_1446 + 1.6f) + (_1456 * (-0.6f - _1446));
      _1465 = (_1447 + 0.9f) + (_1456 * (0.5f - _1447));
      _1482 = (lerp(_1464, 1.2f, _1453));  // [sem: blended]
      _1483 = (lerp(_1463, 1.0f, _1453));  // [sem: blended]
      _1484 = (lerp(_1465, 1.4f, _1453));  // [sem: blended]
    } else {
      _1482 = ((saturate((_321 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _1483 = 1.0f;  // [sem: blended]
      _1484 = 1.4f;  // [sem: blended]
    }
    _1485 = 1.0f - _1482;
    _1510 = ((exp2(log2(((_1485 * _1381) + _1482) * _1319) * _1483) - _1322) * _1484) + _1322;
    _1511 = ((exp2(log2(((_1485 * _1382) + _1482) * _1320) * _1483) - _1322) * _1484) + _1322;
    _1512 = ((exp2(log2(((_1485 * _1383) + _1482) * _1321) * _1483) - _1322) * _1484) + _1322;
    _1532 = saturate(exp2(log2(mad(_1512, -0.098961174f, mad(_1511, 1.1519032f, (_1510 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    if (_324) {
      _1536 = _time.w;
      _1545 = exp2(exp2(log2(abs((_1536 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _1546 = -0.79999995f / _1545;
      _1547 = -1.2f / _1545;
      _1548 = 0.20000005f / _1545;
      _1554 = saturate((_321 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _1557 = saturate((_321 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _1564 = (_1546 + 1.4f) + (_1557 * (-0.39999998f - _1546));
      _1565 = (_1547 + 1.6f) + (_1557 * (-0.6f - _1547));
      _1566 = (_1548 + 0.9f) + (_1557 * (0.5f - _1548));
      _1583 = (lerp(_1566, 1.4f, _1554));  // [sem: blended]
      _1584 = (lerp(_1564, 1.0f, _1554));  // [sem: blended]
      _1585 = (lerp(_1565, 1.2f, _1554));  // [sem: blended]
    } else {
      _1583 = 1.4f;  // [sem: blended]
      _1584 = 1.0f;  // [sem: blended]
      _1585 = ((saturate((_321 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
    }
    _1586 = 1.0f - _1585;
    _1611 = ((exp2(log2(((_1586 * _1381) + _1585) * _1319) * _1584) - _1322) * _1583) + _1322;
    _1612 = ((exp2(log2(((_1586 * _1382) + _1585) * _1320) * _1584) - _1322) * _1583) + _1322;
    _1613 = ((exp2(log2(((_1586 * _1383) + _1585) * _1321) * _1584) - _1322) * _1583) + _1322;
    _1633 = saturate(exp2(log2(mad(_1613, -0.098961174f, mad(_1612, 1.1519032f, (_1611 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    if (_324) {
      _1637 = _time.w;
      _1646 = exp2(exp2(log2(abs((_1637 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _1647 = -0.79999995f / _1646;
      _1648 = -1.2f / _1646;
      _1649 = 0.20000005f / _1646;
      _1655 = saturate((_321 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _1658 = saturate((_321 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _1665 = (_1647 + 1.4f) + (_1658 * (-0.39999998f - _1647));
      _1666 = (_1648 + 1.6f) + (_1658 * (-0.6f - _1648));
      _1667 = (_1649 + 0.9f) + (_1658 * (0.5f - _1649));
      _1684 = (lerp(_1666, 1.2f, _1655));  // [sem: blended]
      _1685 = (lerp(_1665, 1.0f, _1655));  // [sem: blended]
      _1686 = (lerp(_1667, 1.4f, _1655));  // [sem: blended]
    } else {
      _1684 = ((saturate((_321 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _1685 = 1.0f;  // [sem: blended]
      _1686 = 1.4f;  // [sem: blended]
    }
    _1687 = 1.0f - _1684;
    _1712 = ((exp2(log2(((_1687 * _1381) + _1684) * _1319) * _1685) - _1322) * _1686) + _1322;
    _1713 = ((exp2(log2(((_1687 * _1382) + _1684) * _1320) * _1685) - _1322) * _1686) + _1322;
    _1714 = ((exp2(log2(((_1687 * _1383) + _1684) * _1321) * _1685) - _1322) * _1686) + _1322;
    _1734 = saturate(exp2(log2(mad(_1714, -0.098961174f, mad(_1713, 1.1519032f, (_1712 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _1743 = max(max(_1204, _1431), max(max(_1532, _1633), _1734));
    _1750 = sqrt(saturate(min(min(min(_1204, _1431), min(min(_1532, _1633), _1734)), (1.0f - _1743)) * (1.0f / _1743))) * (-1.0f / (((1.0f - _1216) * 8.0f) + (_1216 * 5.0f)));
    _1753 = 1.0f / ((_1750 * 4.0f) + 1.0f);
    // [sem: expr_sat]
    _1776 = saturate(((_1750 * (((saturate(exp2(log2(mad(_1512, -0.09902974f, mad(_1511, -0.09802088f, (_1510 * 1.196879f)))) * 2.2f)) + saturate(exp2(log2(mad(_1411, -0.09902974f, mad(_1410, -0.09802088f, (_1409 * 1.196879f)))) * 2.2f))) + saturate(exp2(log2(mad(_1613, -0.09902974f, mad(_1612, -0.09802088f, (_1611 * 1.196879f)))) * 2.2f))) + saturate(exp2(log2(mad(_1714, -0.09902974f, mad(_1713, -0.09802088f, (_1712 * 1.196879f)))) * 2.2f)))) + _1203) * _1753);
    _1777 = saturate(((_1750 * (((_1532 + _1431) + _1633) + _1734)) + _1204) * _1753);  // [sem: expr_sat]
    // [sem: expr_sat]
    _1778 = saturate(((_1750 * (((saturate(exp2(log2(mad(_1512, 1.1510737f, mad(_1511, -0.09804345f, (_1510 * -0.052971635f)))) * 2.2f)) + saturate(exp2(log2(mad(_1411, 1.1510737f, mad(_1410, -0.09804345f, (_1409 * -0.052971635f)))) * 2.2f))) + saturate(exp2(log2(mad(_1613, 1.1510737f, mad(_1612, -0.09804345f, (_1611 * -0.052971635f)))) * 2.2f))) + saturate(exp2(log2(mad(_1714, 1.1510737f, mad(_1713, -0.09804345f, (_1712 * -0.052971635f)))) * 2.2f)))) + _1205) * _1753);
  } else {
    _1776 = _1203;  // [sem: expr_sat]
    _1777 = _1204;  // [sem: expr_sat]
    _1778 = _1205;  // [sem: expr_sat]
  }
  _1783 = _etcParams.w;
  _1785 = 1.0f - abs(_1783);
  _1789 = saturate(_1783);  // [sem: _1783_sat]
  _1790 = (_1785 * saturate(_1776)) + _1789;
  _1791 = (_1785 * saturate(_1777)) + _1789;
  _1792 = (_1785 * saturate(_1778)) + _1789;
  _1794 = _colorGradingParams.w;
  if (_1794 > 0.0f) {
    _1797 = saturate(_1794);  // [sem: _1794_sat]
    _1814 = (((max(0.0f, (1.0f - _1790)) - _1790) * _1797) + _1790);
    _1815 = (((max(0.0f, (1.0f - _1791)) - _1791) * _1797) + _1791);
    _1816 = (((max(0.0f, (1.0f - _1792)) - _1792) * _1797) + _1792);
  } else {
    _1814 = _1790;
    _1815 = _1791;
    _1816 = _1792;
  }
  _1817 = _userImageAdjust.x;
  _1818 = _userImageAdjust.y;
  _1822 = _1818 + 1.0f;
  _1826 = _1817 + 0.5f;
  _1827 = ((_1814 + -0.5f) * _1822) + _1826;
  _1828 = ((_1815 + -0.5f) * _1822) + _1826;
  _1829 = ((_1816 + -0.5f) * _1822) + _1826;
  _1831 = _colorBlind0.x;
  _1832 = _colorBlind0.y;
  _1833 = _colorBlind0.z;
  _1835 = _colorBlind1.x;
  _1836 = _colorBlind1.y;
  _1837 = _colorBlind1.z;
  _1839 = _colorBlind2.x;
  _1840 = _colorBlind2.y;
  _1841 = _colorBlind2.z;
  _1854 = _userImageAdjust.w;
  _1859 = 2.2f / ((min(max(_1854, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _1870 = (TEXCOORD.x * 2.0f) + -1.0f;
  _1871 = TEXCOORD.y * 2.0f;
  _1872 = 1.0f - _1871;
  _1874 = _projToPrevProj[0].x;
  _1875 = _projToPrevProj[1].x;
  _1876 = _projToPrevProj[3].x;
  _1878 = _projToPrevProj[0].y;
  _1879 = _projToPrevProj[1].y;
  _1880 = _projToPrevProj[3].y;
  _1882 = _projToPrevProj[0].z;
  _1883 = _projToPrevProj[1].z;
  _1884 = _projToPrevProj[3].z;
  _1886 = _projToPrevProj[0].w;
  _1887 = _projToPrevProj[1].w;
  _1888 = _projToPrevProj[3].w;
  _1900 = mad(_1884, 1e-07f, mad(_1880, _1872, (_1876 * _1870))) + _1888;
  _1903 = ((mad(_1882, 1e-07f, mad(_1878, _1872, (_1874 * _1870))) + _1886) / _1900) - _1870;
  _1904 = ((mad(_1883, 1e-07f, mad(_1879, _1872, (_1875 * _1870))) + _1887) / _1900) - _1872;
  _1905 = _postProcessParams.x;
  _1906 = _localToneMappingParams.w;
  if (_1906 > 0.0f) {
    _1917 = saturate(1.0f - (sqrt((_1904 * _1904) + (_1903 * _1903)) * 2.0f));  // [sem: expr_sat]
  } else {
    _1917 = 1.0f;  // [sem: expr_sat]
  }
  _1920 = abs(_1870);
  _1921 = abs(_1871 + -1.0f);
  _1925 = saturate(1.0f - ((_1917 * _1905) * dot(float2(_1920, _1921), float2(_1920, _1921))));  // [sem: expr_sat]
  _1930 = _viewDir.w;
  if (!(SV_Position.y < _1930)) {
    _1934 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_1934 - _1930))) {
      _1939 = (_1925 * exp2(log2(saturate(mad(_1833, _1829, mad(_1832, _1828, (_1831 * _1827))))) * _1859));
      _1940 = (_1925 * exp2(log2(saturate(mad(_1837, _1829, mad(_1836, _1828, (_1835 * _1827))))) * _1859));
      _1941 = (_1925 * exp2(log2(saturate(mad(_1841, _1829, mad(_1840, _1828, (_1839 * _1827))))) * _1859));
    } else {
      _1939 = 0.0f;
      _1940 = 0.0f;
      _1941 = 0.0f;
    }
  } else {
    _1939 = 0.0f;
    _1940 = 0.0f;
    _1941 = 0.0f;
  }
  SV_Target.x = _1939;
  SV_Target.y = _1940;
  SV_Target.z = _1941;
  SV_Target.w = _106;
  return SV_Target;
}
