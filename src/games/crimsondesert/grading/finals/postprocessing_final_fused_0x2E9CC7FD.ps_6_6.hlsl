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
  float _368;
  float _404;
  float _415;
  float _746;
  float _782;
  float _793;
  float _1131;
  float _1167;
  float _1178;
  float _1373;
  float _1550;
  float _1586;
  float _1597;
  float _1918;
  float _1954;
  float _1965;
  float _2125;
  float _2161;
  float _2172;
  float _2331;
  float _2367;
  float _2378;
  float _2537;
  float _2573;
  float _2584;
  float _2776;
  float _2777;
  float _2778;
  float _2814;
  float _2815;
  float _2816;
  float _2917;
  float _2939;
  float _2940;
  float _2941;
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
  float _241;
  float _242;
  float _245;
  float _248;
  float _251;
  float _254;
  float _257;
  float _260;
  float _261;
  float _265;
  float _266;
  float _267;
  float _276;
  float _292;
  float _293;
  float _294;
  float _308;
  float _309;
  float _310;
  float _313;
  float _316;
  float _319;
  float _323;
  float _328;
  float _341;
  float _342;
  float _343;
  float _344;
  float _348;
  float _359;
  float _369;
  float _370;
  float _371;
  float _372;
  float _379;
  float _382;
  float _384;
  bool _387;
  bool _388;
  bool _389;
  bool _390;
  float _399;
  float _406;
  float _419;
  float _423;
  float _429;
  float _442;
  float _443;
  float _444;
  float _445;
  float _446;
  float _447;
  float _449;
  float _451;
  float _453;
  float _490;
  float _491;
  float _492;
  float _508;
  float _509;
  float _510;
  float _532;
  float _533;
  float _534;
  float _550;
  float _551;
  float _552;
  float _565;
  float _566;
  float _567;
  float _569;
  float _570;
  float _571;
  float _572;
  float _606;
  float _607;
  float _608;
  float _609;
  float _616;
  float _619;
  float _620;
  float _623;
  float _626;
  float _629;
  float _632;
  float _635;
  float _638;
  float _639;
  float _643;
  float _644;
  float _645;
  float _654;
  float _670;
  float _671;
  float _672;
  float _686;
  float _687;
  float _688;
  float _691;
  float _694;
  float _697;
  float _701;
  float _706;
  float _719;
  float _720;
  float _721;
  float _722;
  float _726;
  float _737;
  float _747;
  float _748;
  float _749;
  float _750;
  float _757;
  float _760;
  float _762;
  bool _765;
  bool _766;
  bool _767;
  bool _768;
  float _777;
  float _784;
  float _797;
  float _801;
  float _807;
  float _820;
  float _821;
  float _822;
  float _823;
  float _824;
  float _825;
  float _827;
  float _829;
  float _831;
  float _868;
  float _869;
  float _870;
  float _886;
  float _887;
  float _888;
  float _910;
  float _911;
  float _912;
  float _928;
  float _929;
  float _930;
  float _949;
  float _953;
  float _954;
  float _955;
  float _956;
  float _957;
  float _991;
  float _992;
  float _993;
  float _994;
  float _1001;
  float _1004;
  float _1005;
  float _1008;
  float _1011;
  float _1014;
  float _1017;
  float _1020;
  float _1023;
  float _1024;
  float _1028;
  float _1029;
  float _1030;
  float _1039;
  float _1055;
  float _1056;
  float _1057;
  float _1071;
  float _1072;
  float _1073;
  float _1076;
  float _1079;
  float _1082;
  float _1086;
  float _1091;
  float _1104;
  float _1105;
  float _1106;
  float _1107;
  float _1111;
  float _1122;
  float _1132;
  float _1133;
  float _1134;
  float _1135;
  float _1142;
  float _1145;
  float _1147;
  bool _1150;
  bool _1151;
  bool _1152;
  bool _1153;
  float _1162;
  float _1169;
  float _1182;
  float _1186;
  float _1192;
  float _1205;
  float _1206;
  float _1207;
  float _1208;
  float _1209;
  float _1210;
  float _1212;
  float _1214;
  float _1216;
  float _1253;
  float _1254;
  float _1255;
  float _1271;
  float _1272;
  float _1273;
  float _1295;
  float _1296;
  float _1297;
  float _1313;
  float _1314;
  float _1315;
  float _1334;
  float _1335;
  float _1336;
  float _1337;
  float _1338;
  float _1339;
  float _1346;
  float _1347;
  float _1348;
  float _1350;
  float _1362;
  float _1364;
  float _1374;
  float _1375;
  float _1376;
  float _1410;
  float _1411;
  float _1412;
  float _1413;
  float _1420;
  float _1423;
  float _1424;
  float _1427;
  float _1430;
  float _1433;
  float _1436;
  float _1439;
  float _1442;
  float _1443;
  float _1447;
  float _1448;
  float _1449;
  float _1458;
  float _1474;
  float _1475;
  float _1476;
  float _1490;
  float _1491;
  float _1492;
  float _1495;
  float _1498;
  float _1501;
  float _1505;
  float _1510;
  float _1523;
  float _1524;
  float _1525;
  float _1526;
  float _1530;
  float _1541;
  float _1551;
  float _1552;
  float _1553;
  float _1554;
  float _1561;
  float _1564;
  float _1566;
  bool _1569;
  bool _1570;
  bool _1571;
  bool _1572;
  float _1581;
  float _1588;
  float _1601;
  float _1605;
  float _1611;
  float _1624;
  float _1625;
  float _1626;
  float _1627;
  float _1628;
  float _1629;
  float _1631;
  float _1633;
  float _1635;
  float _1672;
  float _1673;
  float _1674;
  float _1690;
  float _1691;
  float _1692;
  float _1714;
  float _1715;
  float _1716;
  float _1732;
  float _1733;
  float _1734;
  float _1750;
  float _1751;
  float _1752;
  float _1755;
  float _1761;
  float _1763;
  float _1778;
  float _1779;
  float _1780;
  float _1781;
  float _1788;
  float _1791;
  float _1792;
  float _1795;
  float _1798;
  float _1801;
  float _1804;
  float _1807;
  float _1810;
  float _1811;
  float _1815;
  float _1816;
  float _1817;
  float _1826;
  float _1842;
  float _1843;
  float _1844;
  float _1858;
  float _1859;
  float _1860;
  float _1863;
  float _1866;
  float _1869;
  float _1873;
  float _1878;
  float _1891;
  float _1892;
  float _1893;
  float _1894;
  float _1898;
  float _1909;
  bool _1910;
  float _1919;
  float _1920;
  float _1921;
  float _1922;
  float _1929;
  float _1932;
  float _1934;
  bool _1937;
  bool _1938;
  bool _1939;
  bool _1940;
  float _1949;
  float _1956;
  float _1969;
  float _1973;
  float _1975;
  float _1979;
  float _1992;
  float _1993;
  float _1994;
  float _1995;
  float _1996;
  float _1997;
  float _1999;
  float _2001;
  float _2003;
  float _2040;
  float _2041;
  float _2042;
  float _2058;
  float _2059;
  float _2060;
  float _2082;
  float _2083;
  float _2084;
  float _2100;
  float _2101;
  float _2102;
  float _2116;
  float _2126;
  float _2127;
  float _2128;
  float _2129;
  float _2136;
  float _2139;
  float _2141;
  bool _2144;
  bool _2145;
  bool _2146;
  bool _2147;
  float _2156;
  float _2163;
  float _2176;
  float _2180;
  float _2185;
  float _2198;
  float _2199;
  float _2200;
  float _2201;
  float _2202;
  float _2203;
  float _2205;
  float _2207;
  float _2209;
  float _2246;
  float _2247;
  float _2248;
  float _2264;
  float _2265;
  float _2266;
  float _2288;
  float _2289;
  float _2290;
  float _2306;
  float _2307;
  float _2308;
  float _2322;
  float _2332;
  float _2333;
  float _2334;
  float _2335;
  float _2342;
  float _2345;
  float _2347;
  bool _2350;
  bool _2351;
  bool _2352;
  bool _2353;
  float _2362;
  float _2369;
  float _2382;
  float _2386;
  float _2391;
  float _2404;
  float _2405;
  float _2406;
  float _2407;
  float _2408;
  float _2409;
  float _2411;
  float _2413;
  float _2415;
  float _2452;
  float _2453;
  float _2454;
  float _2470;
  float _2471;
  float _2472;
  float _2494;
  float _2495;
  float _2496;
  float _2512;
  float _2513;
  float _2514;
  float _2528;
  float _2538;
  float _2539;
  float _2540;
  float _2541;
  float _2548;
  float _2551;
  float _2553;
  bool _2556;
  bool _2557;
  bool _2558;
  bool _2559;
  float _2568;
  float _2575;
  float _2588;
  float _2592;
  float _2597;
  float _2610;
  float _2611;
  float _2612;
  float _2613;
  float _2614;
  float _2615;
  float _2617;
  float _2619;
  float _2621;
  float _2658;
  float _2659;
  float _2660;
  float _2676;
  float _2677;
  float _2678;
  float _2700;
  float _2701;
  float _2702;
  float _2718;
  float _2719;
  float _2720;
  float _2734;
  float _2743;
  float _2750;
  float _2753;
  float _2783;
  float _2785;
  float _2789;
  float _2790;
  float _2791;
  float _2792;
  float _2794;
  float _2797;
  float _2817;
  float _2818;
  float _2822;
  float _2826;
  float _2827;
  float _2828;
  float _2829;
  float _2831;
  float _2832;
  float _2833;
  float _2835;
  float _2836;
  float _2837;
  float _2839;
  float _2840;
  float _2841;
  float _2854;
  float _2859;
  float _2870;
  float _2871;
  float _2872;
  float _2874;
  float _2875;
  float _2876;
  float _2878;
  float _2879;
  float _2880;
  float _2882;
  float _2883;
  float _2884;
  float _2886;
  float _2887;
  float _2888;
  float _2900;
  float _2903;
  float _2904;
  float _2905;
  float _2906;
  float _2920;
  float _2921;
  float _2925;
  float _2930;
  float _2934;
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
  _241 = (lerp(_231, _228, _230)) * 3.0f;  // [sem: blended]
  _242 = (lerp(_231, _229, _230)) * 3.0f;  // [sem: blended]
  _245 = mad(-1.7106533e-05f, _242, mad(0.00040110573f, _241, (_238 * 3.0009599f)));
  _248 = mad(-2.34209e-05f, _242, mad(0.9997657f, _241, (_238 * -6.0908147e-05f)));
  _251 = mad(1.0005832f, _242, mad(8.34018e-05f, _241, (_238 * 4.855916e-05f)));
  _254 = mad(0.04736635f, _251, mad(0.33951214f, _248, (_245 * 0.61319155f)));
  _257 = mad(0.013450007f, _251, mad(0.91633576f, _248, (_245 * 0.07020692f)));
  _260 = mad(0.8696068f, _251, mad(0.1095673f, _248, (_245 * 0.020618873f)));
  _261 = dot(float3(_254, _257, _260), float3(0.27222872f, 0.67408174f, 0.053689517f));
  _265 = (_254 / _261) + -1.0f;
  _266 = (_257 / _261) + -1.0f;
  _267 = (_260 / _261) + -1.0f;
  _276 = (1.0f - exp2((_261 * _261) * -4.0f)) * (1.0f - exp2(dot(float3(_265, _266, _267), float3(_265, _266, _267)) * -4.0f));
  _292 = ((mad(-0.06368284f, _260, mad(-0.3292913f, _257, (_254 * 1.3704128f))) - _254) * _276) + _254;
  _293 = ((mad(-0.010861567f, _260, mad(1.0970908f, _257, (_254 * -0.08343426f))) - _257) * _276) + _257;
  _294 = ((mad(1.2036945f, _260, mad(-0.098625645f, _257, (_254 * -0.02579326f))) - _260) * _276) + _260;
  _308 = ((mad(0.061360642f, _294, mad(-4.5401976e-09f, _293, (_292 * 0.9386394f))) - _292) * 0.6f) + _292;
  _309 = ((mad(0.1692059f, _294, mad(0.8307942f, _293, (_292 * 6.775372e-08f))) - _293) * 0.6f) + _293;
  _310 = (mad(-2.3283064e-10f, _293, (_292 * -9.313226e-10f)) * 0.6f) + _294;
  _313 = mad(0.16386905f, _310, mad(0.14067869f, _309, (_308 * 0.6954522f)));
  _316 = mad(0.095534325f, _310, mad(0.8596711f, _309, (_308 * 0.04479458f)));
  _319 = mad(1.0015007f, _310, mad(0.00402521f, _309, (_308 * -0.005525883f)));
  _323 = max(max(_313, _316), _319);
  _328 = (max(_323, 1e-10f) - max(min(min(_313, _316), _319), 1e-10f)) / max(_323, 0.01f);
  _341 = ((_316 + _313) + _319) + (sqrt((((_319 - _316) * _319) + ((_316 - _313) * _316)) + ((_313 - _319) * _313)) * 1.75f);
  _342 = _341 * 0.33333334f;
  _343 = _328 + -0.4f;
  _344 = _343 * 5.0f;
  _348 = max((1.0f - abs(_343 * 2.5f)), 0.0f);
  _359 = ((((float)((int)((int)((int)(uint)((int)(_344 > 0.0f))) - (int)((int)(uint)((int)(_344 < 0.0f)))))) * (1.0f - (_348 * _348))) + 1.0f) * 0.025f;
  if (!(_342 <= 0.053333335f)) {
    if (!(_342 >= 0.16f)) {
      _368 = (((0.24f / _341) + -0.5f) * _359);
    } else {
      _368 = 0.0f;
    }
  } else {
    _368 = _359;
  }
  _369 = _368 + 1.0f;
  _370 = _369 * _313;
  _371 = _369 * _316;
  _372 = _369 * _319;
  if (!and((_370 == _371), (_371 == _372))) {
    _379 = ((_370 * 2.0f) - _371) - _372;
    _382 = ((_316 - _319) * 1.7320508f) * _369;
    _384 = atan(_382 / _379);
    _387 = (_379 < 0.0f);
    _388 = (_379 == 0.0f);
    _389 = (_382 >= 0.0f);
    _390 = (_382 < 0.0f);
    _399 = select(and(_389, _388), 90.0f, select(and(_390, _388), -90.0f, (select(and(_390, _387), (_384 + -3.1415927f), select(and(_389, _387), (_384 + 3.1415927f), _384)) * 57.295776f)));
    if (_399 < 0.0f) {
      _404 = (_399 + 360.0f);
    } else {
      _404 = _399;
    }
  } else {
    _404 = 0.0f;
  }
  _406 = min(max(_404, 0.0f), 360.0f);
  if (_406 < -180.0f) {
    _415 = (_406 + 360.0f);
  } else {
    if (_406 > 180.0f) {
      _415 = (_406 + -360.0f);
    } else {
      _415 = _406;
    }
  }
  _419 = saturate(1.0f - abs(_415 * 0.014814815f));  // [sem: expr_sat]
  _423 = (_419 * _419) * (3.0f - (_419 * 2.0f));
  _429 = ((_423 * _423) * ((_328 * 0.18f) * (0.03f - _370))) + _370;
  _442 = log2(max(0.0f, mad(-0.21492857f, _372, mad(-0.23651075f, _371, (_429 * 1.4514393f)))));
  _443 = log2(max(0.0f, mad(-0.09967592f, _372, mad(1.1762297f, _371, (_429 * -0.07655378f)))));
  _444 = log2(max(0.0f, mad(0.9977163f, _372, mad(-0.0060324497f, _371, (_429 * 0.008316148f)))));
  _445 = _442 * 0.30103f;
  _446 = _443 * 0.30103f;
  _447 = _444 * 0.30103f;
  _449 = (_442 * 0.2739373f) + 0.7790625f;
  _451 = (_443 * 0.2739373f) + 0.7790625f;
  _453 = (_444 * 0.2739373f) + 0.7790625f;
  _490 = select((_445 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_442 * 1.43712f)) + 1.0f)), _449);
  _491 = select((_446 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_443 * 1.43712f)) + 1.0f)), _451);
  _492 = select((_447 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_444 * 1.43712f)) + 1.0f)), _453);
  _508 = 1.0f - saturate(-0.78987026f - (_442 * 0.9446112f));
  _509 = 1.0f - saturate(-0.78987026f - (_443 * 0.9446112f));
  _510 = 1.0f - saturate(-0.78987026f - (_444 * 0.9446112f));
  _532 = max(0.0f, ((((_508 * _508) * (select((_445 > -0.57039833f), (1.04f - (1.56f / (exp2((_442 * 1.013354f) + 1.9201254f) + 1.0f))), _449) - _490)) * (3.0f - (_508 * 2.0f))) + _490));
  _533 = max(0.0f, ((((_509 * _509) * (select((_446 > -0.57039833f), (1.04f - (1.56f / (exp2((_443 * 1.013354f) + 1.9201254f) + 1.0f))), _451) - _491)) * (3.0f - (_509 * 2.0f))) + _491));
  _534 = max(0.0f, ((((_510 * _510) * (select((_447 > -0.57039833f), (1.04f - (1.56f / (exp2((_444 * 1.013354f) + 1.9201254f) + 1.0f))), _453) - _492)) * (3.0f - (_510 * 2.0f))) + _492));
  _550 = ((mad(-0.06537104f, _534, mad(1.4518155e-06f, _533, (_532 * 1.0653747f))) - _532) * 0.6f) + _532;
  _551 = ((mad(-0.2036677f, _534, mad(1.2036635f, _533, (_532 * -2.5716145e-07f))) - _533) * 0.6f) + _533;
  _552 = ((mad(0.99999964f, _534, mad(2.0954758e-08f, _533, (_532 * 1.8626451e-08f))) - _534) * 0.6f) + _534;
  _565 = saturate(max(0.0f, mad(-0.08325848f, _552, mad(-0.6217906f, _551, (_550 * 1.7050515f)))));  // [sem: expr_sat]
  _566 = saturate(max(0.0f, mad(-0.010548528f, _552, mad(1.1408027f, _551, (_550 * -0.13025719f)))));  // [sem: expr_sat]
  _567 = saturate(max(0.0f, mad(1.1529719f, _552, mad(-0.12896876f, _551, (_550 * -0.024003278f)))));  // [sem: expr_sat]
  _569 = _localToneMappingParams.x;
  _570 = _569 * _171;
  _571 = _569 * _172;
  _572 = _569 * _173;
  _606 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_570 * 1.70505f) - (_571 * 0.62179f)) - (_572 * 0.08326f)))) + _202))) * _206);
  _607 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_571 * 1.1408f) - (_570 * 0.13026f)) - (_572 * 0.01055f)))) + _203))) * _207);
  _608 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_570 * -0.024f) - (_571 * 0.12897f)) + (_572 * 1.15297f)))) + _204))) * _208);
  _609 = dot(float3(_606, _607, _608), float3(0.212671f, 0.71516f, 0.072169f));
  _616 = ((_606 - _609) * _230) + _609;
  _619 = (lerp(_609, _607, _230)) * 3.0f;  // [sem: blended]
  _620 = (lerp(_609, _608, _230)) * 3.0f;  // [sem: blended]
  _623 = mad(-1.7106533e-05f, _620, mad(0.00040110573f, _619, (_616 * 3.0009599f)));
  _626 = mad(-2.34209e-05f, _620, mad(0.9997657f, _619, (_616 * -6.0908147e-05f)));
  _629 = mad(1.0005832f, _620, mad(8.34018e-05f, _619, (_616 * 4.855916e-05f)));
  _632 = mad(0.04736635f, _629, mad(0.33951214f, _626, (_623 * 0.61319155f)));
  _635 = mad(0.013450007f, _629, mad(0.91633576f, _626, (_623 * 0.07020692f)));
  _638 = mad(0.8696068f, _629, mad(0.1095673f, _626, (_623 * 0.020618873f)));
  _639 = dot(float3(_632, _635, _638), float3(0.27222872f, 0.67408174f, 0.053689517f));
  _643 = (_632 / _639) + -1.0f;
  _644 = (_635 / _639) + -1.0f;
  _645 = (_638 / _639) + -1.0f;
  _654 = (1.0f - exp2((_639 * _639) * -4.0f)) * (1.0f - exp2(dot(float3(_643, _644, _645), float3(_643, _644, _645)) * -4.0f));
  _670 = ((mad(-0.06368284f, _638, mad(-0.3292913f, _635, (_632 * 1.3704128f))) - _632) * _654) + _632;
  _671 = ((mad(-0.010861567f, _638, mad(1.0970908f, _635, (_632 * -0.08343426f))) - _635) * _654) + _635;
  _672 = ((mad(1.2036945f, _638, mad(-0.098625645f, _635, (_632 * -0.02579326f))) - _638) * _654) + _638;
  _686 = ((mad(0.061360642f, _672, mad(-4.5401976e-09f, _671, (_670 * 0.9386394f))) - _670) * 0.6f) + _670;
  _687 = ((mad(0.1692059f, _672, mad(0.8307942f, _671, (_670 * 6.775372e-08f))) - _671) * 0.6f) + _671;
  _688 = (mad(-2.3283064e-10f, _671, (_670 * -9.313226e-10f)) * 0.6f) + _672;
  _691 = mad(0.16386905f, _688, mad(0.14067869f, _687, (_686 * 0.6954522f)));
  _694 = mad(0.095534325f, _688, mad(0.8596711f, _687, (_686 * 0.04479458f)));
  _697 = mad(1.0015007f, _688, mad(0.00402521f, _687, (_686 * -0.005525883f)));
  _701 = max(max(_691, _694), _697);
  _706 = (max(_701, 1e-10f) - max(min(min(_691, _694), _697), 1e-10f)) / max(_701, 0.01f);
  _719 = ((_694 + _691) + _697) + (sqrt((((_697 - _694) * _697) + ((_694 - _691) * _694)) + ((_691 - _697) * _691)) * 1.75f);
  _720 = _719 * 0.33333334f;
  _721 = _706 + -0.4f;
  _722 = _721 * 5.0f;
  _726 = max((1.0f - abs(_721 * 2.5f)), 0.0f);
  _737 = ((((float)((int)((int)((int)(uint)((int)(_722 > 0.0f))) - (int)((int)(uint)((int)(_722 < 0.0f)))))) * (1.0f - (_726 * _726))) + 1.0f) * 0.025f;
  if (!(_720 <= 0.053333335f)) {
    if (!(_720 >= 0.16f)) {
      _746 = (((0.24f / _719) + -0.5f) * _737);
    } else {
      _746 = 0.0f;
    }
  } else {
    _746 = _737;
  }
  _747 = _746 + 1.0f;
  _748 = _747 * _691;
  _749 = _747 * _694;
  _750 = _747 * _697;
  if (!and((_748 == _749), (_749 == _750))) {
    _757 = ((_748 * 2.0f) - _749) - _750;
    _760 = ((_694 - _697) * 1.7320508f) * _747;
    _762 = atan(_760 / _757);
    _765 = (_757 < 0.0f);
    _766 = (_757 == 0.0f);
    _767 = (_760 >= 0.0f);
    _768 = (_760 < 0.0f);
    _777 = select(and(_767, _766), 90.0f, select(and(_768, _766), -90.0f, (select(and(_768, _765), (_762 + -3.1415927f), select(and(_767, _765), (_762 + 3.1415927f), _762)) * 57.295776f)));
    if (_777 < 0.0f) {
      _782 = (_777 + 360.0f);
    } else {
      _782 = _777;
    }
  } else {
    _782 = 0.0f;
  }
  _784 = min(max(_782, 0.0f), 360.0f);
  if (_784 < -180.0f) {
    _793 = (_784 + 360.0f);
  } else {
    if (_784 > 180.0f) {
      _793 = (_784 + -360.0f);
    } else {
      _793 = _784;
    }
  }
  _797 = saturate(1.0f - abs(_793 * 0.014814815f));  // [sem: expr_sat]
  _801 = (_797 * _797) * (3.0f - (_797 * 2.0f));
  _807 = ((_801 * _801) * ((_706 * 0.18f) * (0.03f - _748))) + _748;
  _820 = log2(max(0.0f, mad(-0.21492857f, _750, mad(-0.23651075f, _749, (_807 * 1.4514393f)))));
  _821 = log2(max(0.0f, mad(-0.09967592f, _750, mad(1.1762297f, _749, (_807 * -0.07655378f)))));
  _822 = log2(max(0.0f, mad(0.9977163f, _750, mad(-0.0060324497f, _749, (_807 * 0.008316148f)))));
  _823 = _820 * 0.30103f;
  _824 = _821 * 0.30103f;
  _825 = _822 * 0.30103f;
  _827 = (_820 * 0.2739373f) + 0.7790625f;
  _829 = (_821 * 0.2739373f) + 0.7790625f;
  _831 = (_822 * 0.2739373f) + 0.7790625f;
  _868 = select((_823 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_820 * 1.43712f)) + 1.0f)), _827);
  _869 = select((_824 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_821 * 1.43712f)) + 1.0f)), _829);
  _870 = select((_825 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_822 * 1.43712f)) + 1.0f)), _831);
  _886 = 1.0f - saturate(-0.78987026f - (_820 * 0.9446112f));
  _887 = 1.0f - saturate(-0.78987026f - (_821 * 0.9446112f));
  _888 = 1.0f - saturate(-0.78987026f - (_822 * 0.9446112f));
  _910 = max(0.0f, ((((_886 * _886) * (select((_823 > -0.57039833f), (1.04f - (1.56f / (exp2((_820 * 1.013354f) + 1.9201254f) + 1.0f))), _827) - _868)) * (3.0f - (_886 * 2.0f))) + _868));
  _911 = max(0.0f, ((((_887 * _887) * (select((_824 > -0.57039833f), (1.04f - (1.56f / (exp2((_821 * 1.013354f) + 1.9201254f) + 1.0f))), _829) - _869)) * (3.0f - (_887 * 2.0f))) + _869));
  _912 = max(0.0f, ((((_888 * _888) * (select((_825 > -0.57039833f), (1.04f - (1.56f / (exp2((_822 * 1.013354f) + 1.9201254f) + 1.0f))), _831) - _870)) * (3.0f - (_888 * 2.0f))) + _870));
  _928 = ((mad(-0.06537104f, _912, mad(1.4518155e-06f, _911, (_910 * 1.0653747f))) - _910) * 0.6f) + _910;
  _929 = ((mad(-0.2036677f, _912, mad(1.2036635f, _911, (_910 * -2.5716145e-07f))) - _911) * 0.6f) + _911;
  _930 = ((mad(0.99999964f, _912, mad(2.0954758e-08f, _911, (_910 * 1.8626451e-08f))) - _912) * 0.6f) + _912;
  _949 = dot(float3(saturate(saturate(max(0.0f, mad(-0.08325848f, _930, mad(-0.6217906f, _929, (_928 * 1.7050515f)))))), saturate(saturate(max(0.0f, mad(-0.010548528f, _930, mad(1.1408027f, _929, (_928 * -0.13025719f)))))), saturate(saturate(max(0.0f, mad(1.1529719f, _930, mad(-0.12896876f, _929, (_928 * -0.024003278f))))))), float3(0.1f, 0.7f, 0.2f));
  _953 = dot(float3(saturate(_565), saturate(_566), saturate(_567)), float3(0.1f, 0.7f, 0.2f));
  _954 = _localToneMappingParams.y;
  _955 = _954 * _171;
  _956 = _954 * _172;
  _957 = _954 * _173;
  _991 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_955 * 1.70505f) - (_956 * 0.62179f)) - (_957 * 0.08326f)))) + _202))) * _206);
  _992 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_956 * 1.1408f) - (_955 * 0.13026f)) - (_957 * 0.01055f)))) + _203))) * _207);
  _993 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_955 * -0.024f) - (_956 * 0.12897f)) + (_957 * 1.15297f)))) + _204))) * _208);
  _994 = dot(float3(_991, _992, _993), float3(0.212671f, 0.71516f, 0.072169f));
  _1001 = ((_991 - _994) * _230) + _994;
  _1004 = (lerp(_994, _992, _230)) * 3.0f;  // [sem: blended]
  _1005 = (lerp(_994, _993, _230)) * 3.0f;  // [sem: blended]
  _1008 = mad(-1.7106533e-05f, _1005, mad(0.00040110573f, _1004, (_1001 * 3.0009599f)));
  _1011 = mad(-2.34209e-05f, _1005, mad(0.9997657f, _1004, (_1001 * -6.0908147e-05f)));
  _1014 = mad(1.0005832f, _1005, mad(8.34018e-05f, _1004, (_1001 * 4.855916e-05f)));
  _1017 = mad(0.04736635f, _1014, mad(0.33951214f, _1011, (_1008 * 0.61319155f)));
  _1020 = mad(0.013450007f, _1014, mad(0.91633576f, _1011, (_1008 * 0.07020692f)));
  _1023 = mad(0.8696068f, _1014, mad(0.1095673f, _1011, (_1008 * 0.020618873f)));
  _1024 = dot(float3(_1017, _1020, _1023), float3(0.27222872f, 0.67408174f, 0.053689517f));
  _1028 = (_1017 / _1024) + -1.0f;
  _1029 = (_1020 / _1024) + -1.0f;
  _1030 = (_1023 / _1024) + -1.0f;
  _1039 = (1.0f - exp2((_1024 * _1024) * -4.0f)) * (1.0f - exp2(dot(float3(_1028, _1029, _1030), float3(_1028, _1029, _1030)) * -4.0f));
  _1055 = ((mad(-0.06368284f, _1023, mad(-0.3292913f, _1020, (_1017 * 1.3704128f))) - _1017) * _1039) + _1017;
  _1056 = ((mad(-0.010861567f, _1023, mad(1.0970908f, _1020, (_1017 * -0.08343426f))) - _1020) * _1039) + _1020;
  _1057 = ((mad(1.2036945f, _1023, mad(-0.098625645f, _1020, (_1017 * -0.02579326f))) - _1023) * _1039) + _1023;
  _1071 = ((mad(0.061360642f, _1057, mad(-4.5401976e-09f, _1056, (_1055 * 0.9386394f))) - _1055) * 0.6f) + _1055;
  _1072 = ((mad(0.1692059f, _1057, mad(0.8307942f, _1056, (_1055 * 6.775372e-08f))) - _1056) * 0.6f) + _1056;
  _1073 = (mad(-2.3283064e-10f, _1056, (_1055 * -9.313226e-10f)) * 0.6f) + _1057;
  _1076 = mad(0.16386905f, _1073, mad(0.14067869f, _1072, (_1071 * 0.6954522f)));
  _1079 = mad(0.095534325f, _1073, mad(0.8596711f, _1072, (_1071 * 0.04479458f)));
  _1082 = mad(1.0015007f, _1073, mad(0.00402521f, _1072, (_1071 * -0.005525883f)));
  _1086 = max(max(_1076, _1079), _1082);
  _1091 = (max(_1086, 1e-10f) - max(min(min(_1076, _1079), _1082), 1e-10f)) / max(_1086, 0.01f);
  _1104 = ((_1079 + _1076) + _1082) + (sqrt((((_1082 - _1079) * _1082) + ((_1079 - _1076) * _1079)) + ((_1076 - _1082) * _1076)) * 1.75f);
  _1105 = _1104 * 0.33333334f;
  _1106 = _1091 + -0.4f;
  _1107 = _1106 * 5.0f;
  _1111 = max((1.0f - abs(_1106 * 2.5f)), 0.0f);
  _1122 = ((((float)((int)((int)((int)(uint)((int)(_1107 > 0.0f))) - (int)((int)(uint)((int)(_1107 < 0.0f)))))) * (1.0f - (_1111 * _1111))) + 1.0f) * 0.025f;
  if (!(_1105 <= 0.053333335f)) {
    if (!(_1105 >= 0.16f)) {
      _1131 = (((0.24f / _1104) + -0.5f) * _1122);
    } else {
      _1131 = 0.0f;
    }
  } else {
    _1131 = _1122;
  }
  _1132 = _1131 + 1.0f;
  _1133 = _1132 * _1076;
  _1134 = _1132 * _1079;
  _1135 = _1132 * _1082;
  if (!and((_1133 == _1134), (_1134 == _1135))) {
    _1142 = ((_1133 * 2.0f) - _1134) - _1135;
    _1145 = ((_1079 - _1082) * 1.7320508f) * _1132;
    _1147 = atan(_1145 / _1142);
    _1150 = (_1142 < 0.0f);
    _1151 = (_1142 == 0.0f);
    _1152 = (_1145 >= 0.0f);
    _1153 = (_1145 < 0.0f);
    _1162 = select(and(_1152, _1151), 90.0f, select(and(_1153, _1151), -90.0f, (select(and(_1153, _1150), (_1147 + -3.1415927f), select(and(_1152, _1150), (_1147 + 3.1415927f), _1147)) * 57.295776f)));
    if (_1162 < 0.0f) {
      _1167 = (_1162 + 360.0f);
    } else {
      _1167 = _1162;
    }
  } else {
    _1167 = 0.0f;
  }
  _1169 = min(max(_1167, 0.0f), 360.0f);
  if (_1169 < -180.0f) {
    _1178 = (_1169 + 360.0f);
  } else {
    if (_1169 > 180.0f) {
      _1178 = (_1169 + -360.0f);
    } else {
      _1178 = _1169;
    }
  }
  _1182 = saturate(1.0f - abs(_1178 * 0.014814815f));  // [sem: expr_sat]
  _1186 = (_1182 * _1182) * (3.0f - (_1182 * 2.0f));
  _1192 = ((_1186 * _1186) * ((_1091 * 0.18f) * (0.03f - _1133))) + _1133;
  _1205 = log2(max(0.0f, mad(-0.21492857f, _1135, mad(-0.23651075f, _1134, (_1192 * 1.4514393f)))));
  _1206 = log2(max(0.0f, mad(-0.09967592f, _1135, mad(1.1762297f, _1134, (_1192 * -0.07655378f)))));
  _1207 = log2(max(0.0f, mad(0.9977163f, _1135, mad(-0.0060324497f, _1134, (_1192 * 0.008316148f)))));
  _1208 = _1205 * 0.30103f;
  _1209 = _1206 * 0.30103f;
  _1210 = _1207 * 0.30103f;
  _1212 = (_1205 * 0.2739373f) + 0.7790625f;
  _1214 = (_1206 * 0.2739373f) + 0.7790625f;
  _1216 = (_1207 * 0.2739373f) + 0.7790625f;
  _1253 = select((_1208 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1205 * 1.43712f)) + 1.0f)), _1212);
  _1254 = select((_1209 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1206 * 1.43712f)) + 1.0f)), _1214);
  _1255 = select((_1210 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1207 * 1.43712f)) + 1.0f)), _1216);
  _1271 = 1.0f - saturate(-0.78987026f - (_1205 * 0.9446112f));
  _1272 = 1.0f - saturate(-0.78987026f - (_1206 * 0.9446112f));
  _1273 = 1.0f - saturate(-0.78987026f - (_1207 * 0.9446112f));
  _1295 = max(0.0f, ((((_1271 * _1271) * (select((_1208 > -0.57039833f), (1.04f - (1.56f / (exp2((_1205 * 1.013354f) + 1.9201254f) + 1.0f))), _1212) - _1253)) * (3.0f - (_1271 * 2.0f))) + _1253));
  _1296 = max(0.0f, ((((_1272 * _1272) * (select((_1209 > -0.57039833f), (1.04f - (1.56f / (exp2((_1206 * 1.013354f) + 1.9201254f) + 1.0f))), _1214) - _1254)) * (3.0f - (_1272 * 2.0f))) + _1254));
  _1297 = max(0.0f, ((((_1273 * _1273) * (select((_1210 > -0.57039833f), (1.04f - (1.56f / (exp2((_1207 * 1.013354f) + 1.9201254f) + 1.0f))), _1216) - _1255)) * (3.0f - (_1273 * 2.0f))) + _1255));
  _1313 = ((mad(-0.06537104f, _1297, mad(1.4518155e-06f, _1296, (_1295 * 1.0653747f))) - _1295) * 0.6f) + _1295;
  _1314 = ((mad(-0.2036677f, _1297, mad(1.2036635f, _1296, (_1295 * -2.5716145e-07f))) - _1296) * 0.6f) + _1296;
  _1315 = ((mad(0.99999964f, _1297, mad(2.0954758e-08f, _1296, (_1295 * 1.8626451e-08f))) - _1297) * 0.6f) + _1297;
  _1334 = dot(float3(saturate(saturate(max(0.0f, mad(-0.08325848f, _1315, mad(-0.6217906f, _1314, (_1313 * 1.7050515f)))))), saturate(saturate(max(0.0f, mad(-0.010548528f, _1315, mad(1.1408027f, _1314, (_1313 * -0.13025719f)))))), saturate(saturate(max(0.0f, mad(1.1529719f, _1315, mad(-0.12896876f, _1314, (_1313 * -0.024003278f))))))), float3(0.1f, 0.7f, 0.2f));
  _1335 = _949 + -0.5f;
  _1336 = _953 + -0.5f;
  _1337 = _1334 + -0.5f;
  _1338 = _localToneMappingParams.z;
  _1339 = _1338 * -0.7213475f;
  _1346 = exp2((_1335 * _1335) * _1339);
  _1347 = exp2((_1336 * _1336) * _1339);
  _1348 = exp2((_1337 * _1337) * _1339);
  _1350 = dot(float3(_1346, _1347, _1348), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _1362 = dot(float3(max(_565, 0.0f), max(_566, 0.0f), max(_567, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _1364 = max(dot(float3(((_1346 / _1350) * _949), ((_1347 / _1350) * _953), ((_1348 / _1350) * _1334)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _1362;
  if (!(_1362 > 0.007f)) {
    _1373 = ((((_1362 * _1362) * 20408.16f) * (_1364 + -1.0f)) + 1.0f);
  } else {
    _1373 = _1364;
  }
  _1374 = _1373 * _171;
  _1375 = _1373 * _172;
  _1376 = _1373 * _173;
  _1410 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_1374 * 1.70505f) - (_1375 * 0.62179f)) - (_1376 * 0.08326f)))) + _202))) * _206);
  _1411 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_1375 * 1.1408f) - (_1374 * 0.13026f)) - (_1376 * 0.01055f)))) + _203))) * _207);
  _1412 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_1374 * -0.024f) - (_1375 * 0.12897f)) + (_1376 * 1.15297f)))) + _204))) * _208);
  _1413 = dot(float3(_1410, _1411, _1412), float3(0.212671f, 0.71516f, 0.072169f));
  _1420 = ((_1410 - _1413) * _230) + _1413;
  _1423 = (lerp(_1413, _1411, _230)) * 3.0f;  // [sem: blended]
  _1424 = (lerp(_1413, _1412, _230)) * 3.0f;  // [sem: blended]
  _1427 = mad(-1.7106533e-05f, _1424, mad(0.00040110573f, _1423, (_1420 * 3.0009599f)));
  _1430 = mad(-2.34209e-05f, _1424, mad(0.9997657f, _1423, (_1420 * -6.0908147e-05f)));
  _1433 = mad(1.0005832f, _1424, mad(8.34018e-05f, _1423, (_1420 * 4.855916e-05f)));
  _1436 = mad(0.04736635f, _1433, mad(0.33951214f, _1430, (_1427 * 0.61319155f)));
  _1439 = mad(0.013450007f, _1433, mad(0.91633576f, _1430, (_1427 * 0.07020692f)));
  _1442 = mad(0.8696068f, _1433, mad(0.1095673f, _1430, (_1427 * 0.020618873f)));
  _1443 = dot(float3(_1436, _1439, _1442), float3(0.27222872f, 0.67408174f, 0.053689517f));
  _1447 = (_1436 / _1443) + -1.0f;
  _1448 = (_1439 / _1443) + -1.0f;
  _1449 = (_1442 / _1443) + -1.0f;
  _1458 = (1.0f - exp2((_1443 * _1443) * -4.0f)) * (1.0f - exp2(dot(float3(_1447, _1448, _1449), float3(_1447, _1448, _1449)) * -4.0f));
  _1474 = ((mad(-0.06368284f, _1442, mad(-0.3292913f, _1439, (_1436 * 1.3704128f))) - _1436) * _1458) + _1436;
  _1475 = ((mad(-0.010861567f, _1442, mad(1.0970908f, _1439, (_1436 * -0.08343426f))) - _1439) * _1458) + _1439;
  _1476 = ((mad(1.2036945f, _1442, mad(-0.098625645f, _1439, (_1436 * -0.02579326f))) - _1442) * _1458) + _1442;
  _1490 = ((mad(0.061360642f, _1476, mad(-4.5401976e-09f, _1475, (_1474 * 0.9386394f))) - _1474) * 0.6f) + _1474;
  _1491 = ((mad(0.1692059f, _1476, mad(0.8307942f, _1475, (_1474 * 6.775372e-08f))) - _1475) * 0.6f) + _1475;
  _1492 = (mad(-2.3283064e-10f, _1475, (_1474 * -9.313226e-10f)) * 0.6f) + _1476;
  _1495 = mad(0.16386905f, _1492, mad(0.14067869f, _1491, (_1490 * 0.6954522f)));
  _1498 = mad(0.095534325f, _1492, mad(0.8596711f, _1491, (_1490 * 0.04479458f)));
  _1501 = mad(1.0015007f, _1492, mad(0.00402521f, _1491, (_1490 * -0.005525883f)));
  _1505 = max(max(_1495, _1498), _1501);
  _1510 = (max(_1505, 1e-10f) - max(min(min(_1495, _1498), _1501), 1e-10f)) / max(_1505, 0.01f);
  _1523 = ((_1498 + _1495) + _1501) + (sqrt((((_1501 - _1498) * _1501) + ((_1498 - _1495) * _1498)) + ((_1495 - _1501) * _1495)) * 1.75f);
  _1524 = _1523 * 0.33333334f;
  _1525 = _1510 + -0.4f;
  _1526 = _1525 * 5.0f;
  _1530 = max((1.0f - abs(_1525 * 2.5f)), 0.0f);
  _1541 = ((((float)((int)((int)((int)(uint)((int)(_1526 > 0.0f))) - (int)((int)(uint)((int)(_1526 < 0.0f)))))) * (1.0f - (_1530 * _1530))) + 1.0f) * 0.025f;
  if (!(_1524 <= 0.053333335f)) {
    if (!(_1524 >= 0.16f)) {
      _1550 = (((0.24f / _1523) + -0.5f) * _1541);
    } else {
      _1550 = 0.0f;
    }
  } else {
    _1550 = _1541;
  }
  _1551 = _1550 + 1.0f;
  _1552 = _1551 * _1495;
  _1553 = _1551 * _1498;
  _1554 = _1551 * _1501;
  if (!and((_1552 == _1553), (_1553 == _1554))) {
    _1561 = ((_1552 * 2.0f) - _1553) - _1554;
    _1564 = ((_1498 - _1501) * 1.7320508f) * _1551;
    _1566 = atan(_1564 / _1561);
    _1569 = (_1561 < 0.0f);
    _1570 = (_1561 == 0.0f);
    _1571 = (_1564 >= 0.0f);
    _1572 = (_1564 < 0.0f);
    _1581 = select(and(_1571, _1570), 90.0f, select(and(_1572, _1570), -90.0f, (select(and(_1572, _1569), (_1566 + -3.1415927f), select(and(_1571, _1569), (_1566 + 3.1415927f), _1566)) * 57.295776f)));
    if (_1581 < 0.0f) {
      _1586 = (_1581 + 360.0f);
    } else {
      _1586 = _1581;
    }
  } else {
    _1586 = 0.0f;
  }
  _1588 = min(max(_1586, 0.0f), 360.0f);
  if (_1588 < -180.0f) {
    _1597 = (_1588 + 360.0f);
  } else {
    if (_1588 > 180.0f) {
      _1597 = (_1588 + -360.0f);
    } else {
      _1597 = _1588;
    }
  }
  _1601 = saturate(1.0f - abs(_1597 * 0.014814815f));  // [sem: expr_sat]
  _1605 = (_1601 * _1601) * (3.0f - (_1601 * 2.0f));
  _1611 = ((_1605 * _1605) * ((_1510 * 0.18f) * (0.03f - _1552))) + _1552;
  _1624 = log2(max(0.0f, mad(-0.21492857f, _1554, mad(-0.23651075f, _1553, (_1611 * 1.4514393f)))));
  _1625 = log2(max(0.0f, mad(-0.09967592f, _1554, mad(1.1762297f, _1553, (_1611 * -0.07655378f)))));
  _1626 = log2(max(0.0f, mad(0.9977163f, _1554, mad(-0.0060324497f, _1553, (_1611 * 0.008316148f)))));
  _1627 = _1624 * 0.30103f;
  _1628 = _1625 * 0.30103f;
  _1629 = _1626 * 0.30103f;
  _1631 = (_1624 * 0.2739373f) + 0.7790625f;
  _1633 = (_1625 * 0.2739373f) + 0.7790625f;
  _1635 = (_1626 * 0.2739373f) + 0.7790625f;
  _1672 = select((_1627 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1624 * 1.43712f)) + 1.0f)), _1631);
  _1673 = select((_1628 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1625 * 1.43712f)) + 1.0f)), _1633);
  _1674 = select((_1629 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1626 * 1.43712f)) + 1.0f)), _1635);
  _1690 = 1.0f - saturate(-0.78987026f - (_1624 * 0.9446112f));
  _1691 = 1.0f - saturate(-0.78987026f - (_1625 * 0.9446112f));
  _1692 = 1.0f - saturate(-0.78987026f - (_1626 * 0.9446112f));
  _1714 = max(0.0f, ((((_1690 * _1690) * (select((_1627 > -0.57039833f), (1.04f - (1.56f / (exp2((_1624 * 1.013354f) + 1.9201254f) + 1.0f))), _1631) - _1672)) * (3.0f - (_1690 * 2.0f))) + _1672));
  _1715 = max(0.0f, ((((_1691 * _1691) * (select((_1628 > -0.57039833f), (1.04f - (1.56f / (exp2((_1625 * 1.013354f) + 1.9201254f) + 1.0f))), _1633) - _1673)) * (3.0f - (_1691 * 2.0f))) + _1673));
  _1716 = max(0.0f, ((((_1692 * _1692) * (select((_1629 > -0.57039833f), (1.04f - (1.56f / (exp2((_1626 * 1.013354f) + 1.9201254f) + 1.0f))), _1635) - _1674)) * (3.0f - (_1692 * 2.0f))) + _1674));
  _1732 = ((mad(-0.06537104f, _1716, mad(1.4518155e-06f, _1715, (_1714 * 1.0653747f))) - _1714) * 0.6f) + _1714;
  _1733 = ((mad(-0.2036677f, _1716, mad(1.2036635f, _1715, (_1714 * -2.5716145e-07f))) - _1715) * 0.6f) + _1715;
  _1734 = ((mad(0.99999964f, _1716, mad(2.0954758e-08f, _1715, (_1714 * 1.8626451e-08f))) - _1716) * 0.6f) + _1716;
  _1750 = max(saturate(max(0.0f, mad(-0.08325848f, _1734, mad(-0.6217906f, _1733, (_1732 * 1.7050515f))))), 0.0f);
  _1751 = max(saturate(max(0.0f, mad(-0.010548528f, _1734, mad(1.1408027f, _1733, (_1732 * -0.13025719f))))), 0.0f);
  _1752 = max(saturate(max(0.0f, mad(1.1529719f, _1734, mad(-0.12896876f, _1733, (_1732 * -0.024003278f))))), 0.0f);
  _1755 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_101, _102));  // [sem: _3__36__0__0__g_depth_sample]
  if (!or((_1755.x < 1e-07f), (_1755.x == 1.0f))) {
    _1761 = _postProcessParams.z;
    _1763 = select((_1761 >= 1.0f), 1.0f, 0.25f);
    _1778 = exp2(log2(max(0.0f, _202)) * _206);
    _1779 = exp2(log2(max(0.0f, _203)) * _207);
    _1780 = exp2(log2(max(0.0f, _204)) * _208);
    _1781 = dot(float3(_1778, _1779, _1780), float3(0.212671f, 0.71516f, 0.072169f));
    _1788 = ((_1778 - _1781) * _230) + _1781;
    _1791 = (lerp(_1781, _1779, _230)) * 3.0f;  // [sem: blended]
    _1792 = (lerp(_1781, _1780, _230)) * 3.0f;  // [sem: blended]
    _1795 = mad(-1.7106533e-05f, _1792, mad(0.00040110573f, _1791, (_1788 * 3.0009599f)));
    _1798 = mad(-2.34209e-05f, _1792, mad(0.9997657f, _1791, (_1788 * -6.0908147e-05f)));
    _1801 = mad(1.0005832f, _1792, mad(8.34018e-05f, _1791, (_1788 * 4.855916e-05f)));
    _1804 = mad(0.04736635f, _1801, mad(0.33951214f, _1798, (_1795 * 0.61319155f)));
    _1807 = mad(0.013450007f, _1801, mad(0.91633576f, _1798, (_1795 * 0.07020692f)));
    _1810 = mad(0.8696068f, _1801, mad(0.1095673f, _1798, (_1795 * 0.020618873f)));
    _1811 = dot(float3(_1804, _1807, _1810), float3(0.27222872f, 0.67408174f, 0.053689517f));
    _1815 = (_1804 / _1811) + -1.0f;
    _1816 = (_1807 / _1811) + -1.0f;
    _1817 = (_1810 / _1811) + -1.0f;
    _1826 = (1.0f - exp2((_1811 * _1811) * -4.0f)) * (1.0f - exp2(dot(float3(_1815, _1816, _1817), float3(_1815, _1816, _1817)) * -4.0f));
    _1842 = ((mad(-0.06368284f, _1810, mad(-0.3292913f, _1807, (_1804 * 1.3704128f))) - _1804) * _1826) + _1804;
    _1843 = ((mad(-0.010861567f, _1810, mad(1.0970908f, _1807, (_1804 * -0.08343426f))) - _1807) * _1826) + _1807;
    _1844 = ((mad(1.2036945f, _1810, mad(-0.098625645f, _1807, (_1804 * -0.02579326f))) - _1810) * _1826) + _1810;
    _1858 = ((mad(0.061360642f, _1844, mad(-4.5401976e-09f, _1843, (_1842 * 0.9386394f))) - _1842) * 0.6f) + _1842;
    _1859 = ((mad(0.1692059f, _1844, mad(0.8307942f, _1843, (_1842 * 6.775372e-08f))) - _1843) * 0.6f) + _1843;
    _1860 = (mad(-2.3283064e-10f, _1843, (_1842 * -9.313226e-10f)) * 0.6f) + _1844;
    _1863 = mad(0.16386905f, _1860, mad(0.14067869f, _1859, (_1858 * 0.6954522f)));
    _1866 = mad(0.095534325f, _1860, mad(0.8596711f, _1859, (_1858 * 0.04479458f)));
    _1869 = mad(1.0015007f, _1860, mad(0.00402521f, _1859, (_1858 * -0.005525883f)));
    _1873 = max(max(_1863, _1866), _1869);
    _1878 = (max(_1873, 1e-10f) - max(min(min(_1863, _1866), _1869), 1e-10f)) / max(_1873, 0.01f);
    _1891 = ((_1866 + _1863) + _1869) + (sqrt((((_1869 - _1866) * _1869) + ((_1866 - _1863) * _1866)) + ((_1863 - _1869) * _1863)) * 1.75f);
    _1892 = _1891 * 0.33333334f;
    _1893 = _1878 + -0.4f;
    _1894 = _1893 * 5.0f;
    _1898 = max((1.0f - abs(_1893 * 2.5f)), 0.0f);
    _1909 = ((((float)((int)((int)((int)(uint)((int)(_1894 > 0.0f))) - (int)((int)(uint)((int)(_1894 < 0.0f)))))) * (1.0f - (_1898 * _1898))) + 1.0f) * 0.025f;
    _1910 = !(_1892 <= 0.053333335f);
    if (_1910) {
      if (!(_1892 >= 0.16f)) {
        _1918 = (((0.24f / _1891) + -0.5f) * _1909);
      } else {
        _1918 = 0.0f;
      }
    } else {
      _1918 = _1909;
    }
    _1919 = _1918 + 1.0f;
    _1920 = _1919 * _1863;
    _1921 = _1919 * _1866;
    _1922 = _1919 * _1869;
    if (!and((_1920 == _1921), (_1921 == _1922))) {
      _1929 = ((_1920 * 2.0f) - _1921) - _1922;
      _1932 = ((_1866 - _1869) * 1.7320508f) * _1919;
      _1934 = atan(_1932 / _1929);
      _1937 = (_1929 < 0.0f);
      _1938 = (_1929 == 0.0f);
      _1939 = (_1932 >= 0.0f);
      _1940 = (_1932 < 0.0f);
      _1949 = select(and(_1939, _1938), 90.0f, select(and(_1940, _1938), -90.0f, (select(and(_1940, _1937), (_1934 + -3.1415927f), select(and(_1939, _1937), (_1934 + 3.1415927f), _1934)) * 57.295776f)));
      if (_1949 < 0.0f) {
        _1954 = (_1949 + 360.0f);
      } else {
        _1954 = _1949;
      }
    } else {
      _1954 = 0.0f;
    }
    _1956 = min(max(_1954, 0.0f), 360.0f);
    if (_1956 < -180.0f) {
      _1965 = (_1956 + 360.0f);
    } else {
      if (_1956 > 180.0f) {
        _1965 = (_1956 + -360.0f);
      } else {
        _1965 = _1956;
      }
    }
    _1969 = saturate(1.0f - abs(_1965 * 0.014814815f));  // [sem: expr_sat]
    _1973 = (_1969 * _1969) * (3.0f - (_1969 * 2.0f));
    _1975 = _1878 * 0.18f;
    _1979 = ((_1973 * _1973) * ((0.03f - _1920) * _1975)) + _1920;
    _1992 = log2(max(0.0f, mad(-0.21492857f, _1922, mad(-0.23651075f, _1921, (_1979 * 1.4514393f)))));
    _1993 = log2(max(0.0f, mad(-0.09967592f, _1922, mad(1.1762297f, _1921, (_1979 * -0.07655378f)))));
    _1994 = log2(max(0.0f, mad(0.9977163f, _1922, mad(-0.0060324497f, _1921, (_1979 * 0.008316148f)))));
    _1995 = _1992 * 0.30103f;
    _1996 = _1993 * 0.30103f;
    _1997 = _1994 * 0.30103f;
    _1999 = (_1992 * 0.2739373f) + 0.7790625f;
    _2001 = (_1993 * 0.2739373f) + 0.7790625f;
    _2003 = (_1994 * 0.2739373f) + 0.7790625f;
    _2040 = select((_1995 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1992 * 1.43712f)) + 1.0f)), _1999);
    _2041 = select((_1996 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1993 * 1.43712f)) + 1.0f)), _2001);
    _2042 = select((_1997 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1994 * 1.43712f)) + 1.0f)), _2003);
    _2058 = 1.0f - saturate(-0.78987026f - (_1992 * 0.9446112f));
    _2059 = 1.0f - saturate(-0.78987026f - (_1993 * 0.9446112f));
    _2060 = 1.0f - saturate(-0.78987026f - (_1994 * 0.9446112f));
    _2082 = max(0.0f, ((((_2058 * _2058) * (select((_1995 > -0.57039833f), (1.04f - (1.56f / (exp2((_1992 * 1.013354f) + 1.9201254f) + 1.0f))), _1999) - _2040)) * (3.0f - (_2058 * 2.0f))) + _2040));
    _2083 = max(0.0f, ((((_2059 * _2059) * (select((_1996 > -0.57039833f), (1.04f - (1.56f / (exp2((_1993 * 1.013354f) + 1.9201254f) + 1.0f))), _2001) - _2041)) * (3.0f - (_2059 * 2.0f))) + _2041));
    _2084 = max(0.0f, ((((_2060 * _2060) * (select((_1997 > -0.57039833f), (1.04f - (1.56f / (exp2((_1994 * 1.013354f) + 1.9201254f) + 1.0f))), _2003) - _2042)) * (3.0f - (_2060 * 2.0f))) + _2042));
    _2100 = ((mad(-0.06537104f, _2084, mad(1.4518155e-06f, _2083, (_2082 * 1.0653747f))) - _2082) * 0.6f) + _2082;
    _2101 = ((mad(-0.2036677f, _2084, mad(1.2036635f, _2083, (_2082 * -2.5716145e-07f))) - _2083) * 0.6f) + _2083;
    _2102 = ((mad(0.99999964f, _2084, mad(2.0954758e-08f, _2083, (_2082 * 1.8626451e-08f))) - _2084) * 0.6f) + _2084;
    _2116 = saturate(max(0.0f, mad(-0.010548528f, _2102, mad(1.1408027f, _2101, (_2100 * -0.13025719f)))));  // [sem: expr_sat]
    if (_1910) {
      if (!(_1892 >= 0.16f)) {
        _2125 = (((0.24f / _1891) + -0.5f) * _1909);
      } else {
        _2125 = 0.0f;
      }
    } else {
      _2125 = _1909;
    }
    _2126 = _2125 + 1.0f;
    _2127 = _2126 * _1863;
    _2128 = _2126 * _1866;
    _2129 = _2126 * _1869;
    if (!and((_2127 == _2128), (_2128 == _2129))) {
      _2136 = ((_2127 * 2.0f) - _2128) - _2129;
      _2139 = ((_1866 - _1869) * 1.7320508f) * _2126;
      _2141 = atan(_2139 / _2136);
      _2144 = (_2136 < 0.0f);
      _2145 = (_2136 == 0.0f);
      _2146 = (_2139 >= 0.0f);
      _2147 = (_2139 < 0.0f);
      _2156 = select(and(_2146, _2145), 90.0f, select(and(_2147, _2145), -90.0f, (select(and(_2147, _2144), (_2141 + -3.1415927f), select(and(_2146, _2144), (_2141 + 3.1415927f), _2141)) * 57.295776f)));
      if (_2156 < 0.0f) {
        _2161 = (_2156 + 360.0f);
      } else {
        _2161 = _2156;
      }
    } else {
      _2161 = 0.0f;
    }
    _2163 = min(max(_2161, 0.0f), 360.0f);
    if (_2163 < -180.0f) {
      _2172 = (_2163 + 360.0f);
    } else {
      if (_2163 > 180.0f) {
        _2172 = (_2163 + -360.0f);
      } else {
        _2172 = _2163;
      }
    }
    _2176 = saturate(1.0f - abs(_2172 * 0.014814815f));  // [sem: expr_sat]
    _2180 = (_2176 * _2176) * (3.0f - (_2176 * 2.0f));
    _2185 = ((_2180 * _2180) * ((0.03f - _2127) * _1975)) + _2127;
    _2198 = log2(max(0.0f, mad(-0.21492857f, _2129, mad(-0.23651075f, _2128, (_2185 * 1.4514393f)))));
    _2199 = log2(max(0.0f, mad(-0.09967592f, _2129, mad(1.1762297f, _2128, (_2185 * -0.07655378f)))));
    _2200 = log2(max(0.0f, mad(0.9977163f, _2129, mad(-0.0060324497f, _2128, (_2185 * 0.008316148f)))));
    _2201 = _2198 * 0.30103f;
    _2202 = _2199 * 0.30103f;
    _2203 = _2200 * 0.30103f;
    _2205 = (_2198 * 0.2739373f) + 0.7790625f;
    _2207 = (_2199 * 0.2739373f) + 0.7790625f;
    _2209 = (_2200 * 0.2739373f) + 0.7790625f;
    _2246 = select((_2201 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_2198 * 1.43712f)) + 1.0f)), _2205);
    _2247 = select((_2202 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_2199 * 1.43712f)) + 1.0f)), _2207);
    _2248 = select((_2203 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_2200 * 1.43712f)) + 1.0f)), _2209);
    _2264 = 1.0f - saturate(-0.78987026f - (_2198 * 0.9446112f));
    _2265 = 1.0f - saturate(-0.78987026f - (_2199 * 0.9446112f));
    _2266 = 1.0f - saturate(-0.78987026f - (_2200 * 0.9446112f));
    _2288 = max(0.0f, ((((_2264 * _2264) * (select((_2201 > -0.57039833f), (1.04f - (1.56f / (exp2((_2198 * 1.013354f) + 1.9201254f) + 1.0f))), _2205) - _2246)) * (3.0f - (_2264 * 2.0f))) + _2246));
    _2289 = max(0.0f, ((((_2265 * _2265) * (select((_2202 > -0.57039833f), (1.04f - (1.56f / (exp2((_2199 * 1.013354f) + 1.9201254f) + 1.0f))), _2207) - _2247)) * (3.0f - (_2265 * 2.0f))) + _2247));
    _2290 = max(0.0f, ((((_2266 * _2266) * (select((_2203 > -0.57039833f), (1.04f - (1.56f / (exp2((_2200 * 1.013354f) + 1.9201254f) + 1.0f))), _2209) - _2248)) * (3.0f - (_2266 * 2.0f))) + _2248));
    _2306 = ((mad(-0.06537104f, _2290, mad(1.4518155e-06f, _2289, (_2288 * 1.0653747f))) - _2288) * 0.6f) + _2288;
    _2307 = ((mad(-0.2036677f, _2290, mad(1.2036635f, _2289, (_2288 * -2.5716145e-07f))) - _2289) * 0.6f) + _2289;
    _2308 = ((mad(0.99999964f, _2290, mad(2.0954758e-08f, _2289, (_2288 * 1.8626451e-08f))) - _2290) * 0.6f) + _2290;
    _2322 = saturate(max(0.0f, mad(-0.010548528f, _2308, mad(1.1408027f, _2307, (_2306 * -0.13025719f)))));  // [sem: expr_sat]
    if (_1910) {
      if (!(_1892 >= 0.16f)) {
        _2331 = (((0.24f / _1891) + -0.5f) * _1909);
      } else {
        _2331 = 0.0f;
      }
    } else {
      _2331 = _1909;
    }
    _2332 = _2331 + 1.0f;
    _2333 = _2332 * _1863;
    _2334 = _2332 * _1866;
    _2335 = _2332 * _1869;
    if (!and((_2333 == _2334), (_2334 == _2335))) {
      _2342 = ((_2333 * 2.0f) - _2334) - _2335;
      _2345 = ((_1866 - _1869) * 1.7320508f) * _2332;
      _2347 = atan(_2345 / _2342);
      _2350 = (_2342 < 0.0f);
      _2351 = (_2342 == 0.0f);
      _2352 = (_2345 >= 0.0f);
      _2353 = (_2345 < 0.0f);
      _2362 = select(and(_2352, _2351), 90.0f, select(and(_2353, _2351), -90.0f, (select(and(_2353, _2350), (_2347 + -3.1415927f), select(and(_2352, _2350), (_2347 + 3.1415927f), _2347)) * 57.295776f)));
      if (_2362 < 0.0f) {
        _2367 = (_2362 + 360.0f);
      } else {
        _2367 = _2362;
      }
    } else {
      _2367 = 0.0f;
    }
    _2369 = min(max(_2367, 0.0f), 360.0f);
    if (_2369 < -180.0f) {
      _2378 = (_2369 + 360.0f);
    } else {
      if (_2369 > 180.0f) {
        _2378 = (_2369 + -360.0f);
      } else {
        _2378 = _2369;
      }
    }
    _2382 = saturate(1.0f - abs(_2378 * 0.014814815f));  // [sem: expr_sat]
    _2386 = (_2382 * _2382) * (3.0f - (_2382 * 2.0f));
    _2391 = ((_2386 * _2386) * ((0.03f - _2333) * _1975)) + _2333;
    _2404 = log2(max(0.0f, mad(-0.21492857f, _2335, mad(-0.23651075f, _2334, (_2391 * 1.4514393f)))));
    _2405 = log2(max(0.0f, mad(-0.09967592f, _2335, mad(1.1762297f, _2334, (_2391 * -0.07655378f)))));
    _2406 = log2(max(0.0f, mad(0.9977163f, _2335, mad(-0.0060324497f, _2334, (_2391 * 0.008316148f)))));
    _2407 = _2404 * 0.30103f;
    _2408 = _2405 * 0.30103f;
    _2409 = _2406 * 0.30103f;
    _2411 = (_2404 * 0.2739373f) + 0.7790625f;
    _2413 = (_2405 * 0.2739373f) + 0.7790625f;
    _2415 = (_2406 * 0.2739373f) + 0.7790625f;
    _2452 = select((_2407 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_2404 * 1.43712f)) + 1.0f)), _2411);
    _2453 = select((_2408 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_2405 * 1.43712f)) + 1.0f)), _2413);
    _2454 = select((_2409 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_2406 * 1.43712f)) + 1.0f)), _2415);
    _2470 = 1.0f - saturate(-0.78987026f - (_2404 * 0.9446112f));
    _2471 = 1.0f - saturate(-0.78987026f - (_2405 * 0.9446112f));
    _2472 = 1.0f - saturate(-0.78987026f - (_2406 * 0.9446112f));
    _2494 = max(0.0f, ((((_2470 * _2470) * (select((_2407 > -0.57039833f), (1.04f - (1.56f / (exp2((_2404 * 1.013354f) + 1.9201254f) + 1.0f))), _2411) - _2452)) * (3.0f - (_2470 * 2.0f))) + _2452));
    _2495 = max(0.0f, ((((_2471 * _2471) * (select((_2408 > -0.57039833f), (1.04f - (1.56f / (exp2((_2405 * 1.013354f) + 1.9201254f) + 1.0f))), _2413) - _2453)) * (3.0f - (_2471 * 2.0f))) + _2453));
    _2496 = max(0.0f, ((((_2472 * _2472) * (select((_2409 > -0.57039833f), (1.04f - (1.56f / (exp2((_2406 * 1.013354f) + 1.9201254f) + 1.0f))), _2415) - _2454)) * (3.0f - (_2472 * 2.0f))) + _2454));
    _2512 = ((mad(-0.06537104f, _2496, mad(1.4518155e-06f, _2495, (_2494 * 1.0653747f))) - _2494) * 0.6f) + _2494;
    _2513 = ((mad(-0.2036677f, _2496, mad(1.2036635f, _2495, (_2494 * -2.5716145e-07f))) - _2495) * 0.6f) + _2495;
    _2514 = ((mad(0.99999964f, _2496, mad(2.0954758e-08f, _2495, (_2494 * 1.8626451e-08f))) - _2496) * 0.6f) + _2496;
    _2528 = saturate(max(0.0f, mad(-0.010548528f, _2514, mad(1.1408027f, _2513, (_2512 * -0.13025719f)))));  // [sem: expr_sat]
    if (_1910) {
      if (!(_1892 >= 0.16f)) {
        _2537 = (((0.24f / _1891) + -0.5f) * _1909);
      } else {
        _2537 = 0.0f;
      }
    } else {
      _2537 = _1909;
    }
    _2538 = _2537 + 1.0f;
    _2539 = _2538 * _1863;
    _2540 = _2538 * _1866;
    _2541 = _2538 * _1869;
    if (!and((_2539 == _2540), (_2540 == _2541))) {
      _2548 = ((_2539 * 2.0f) - _2540) - _2541;
      _2551 = ((_1866 - _1869) * 1.7320508f) * _2538;
      _2553 = atan(_2551 / _2548);
      _2556 = (_2548 < 0.0f);
      _2557 = (_2548 == 0.0f);
      _2558 = (_2551 >= 0.0f);
      _2559 = (_2551 < 0.0f);
      _2568 = select(and(_2558, _2557), 90.0f, select(and(_2559, _2557), -90.0f, (select(and(_2559, _2556), (_2553 + -3.1415927f), select(and(_2558, _2556), (_2553 + 3.1415927f), _2553)) * 57.295776f)));
      if (_2568 < 0.0f) {
        _2573 = (_2568 + 360.0f);
      } else {
        _2573 = _2568;
      }
    } else {
      _2573 = 0.0f;
    }
    _2575 = min(max(_2573, 0.0f), 360.0f);
    if (_2575 < -180.0f) {
      _2584 = (_2575 + 360.0f);
    } else {
      if (_2575 > 180.0f) {
        _2584 = (_2575 + -360.0f);
      } else {
        _2584 = _2575;
      }
    }
    _2588 = saturate(1.0f - abs(_2584 * 0.014814815f));  // [sem: expr_sat]
    _2592 = (_2588 * _2588) * (3.0f - (_2588 * 2.0f));
    _2597 = ((_2592 * _2592) * ((0.03f - _2539) * _1975)) + _2539;
    _2610 = log2(max(0.0f, mad(-0.21492857f, _2541, mad(-0.23651075f, _2540, (_2597 * 1.4514393f)))));
    _2611 = log2(max(0.0f, mad(-0.09967592f, _2541, mad(1.1762297f, _2540, (_2597 * -0.07655378f)))));
    _2612 = log2(max(0.0f, mad(0.9977163f, _2541, mad(-0.0060324497f, _2540, (_2597 * 0.008316148f)))));
    _2613 = _2610 * 0.30103f;
    _2614 = _2611 * 0.30103f;
    _2615 = _2612 * 0.30103f;
    _2617 = (_2610 * 0.2739373f) + 0.7790625f;
    _2619 = (_2611 * 0.2739373f) + 0.7790625f;
    _2621 = (_2612 * 0.2739373f) + 0.7790625f;
    _2658 = select((_2613 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_2610 * 1.43712f)) + 1.0f)), _2617);
    _2659 = select((_2614 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_2611 * 1.43712f)) + 1.0f)), _2619);
    _2660 = select((_2615 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_2612 * 1.43712f)) + 1.0f)), _2621);
    _2676 = 1.0f - saturate(-0.78987026f - (_2610 * 0.9446112f));
    _2677 = 1.0f - saturate(-0.78987026f - (_2611 * 0.9446112f));
    _2678 = 1.0f - saturate(-0.78987026f - (_2612 * 0.9446112f));
    _2700 = max(0.0f, ((((_2676 * _2676) * (select((_2613 > -0.57039833f), (1.04f - (1.56f / (exp2((_2610 * 1.013354f) + 1.9201254f) + 1.0f))), _2617) - _2658)) * (3.0f - (_2676 * 2.0f))) + _2658));
    _2701 = max(0.0f, ((((_2677 * _2677) * (select((_2614 > -0.57039833f), (1.04f - (1.56f / (exp2((_2611 * 1.013354f) + 1.9201254f) + 1.0f))), _2619) - _2659)) * (3.0f - (_2677 * 2.0f))) + _2659));
    _2702 = max(0.0f, ((((_2678 * _2678) * (select((_2615 > -0.57039833f), (1.04f - (1.56f / (exp2((_2612 * 1.013354f) + 1.9201254f) + 1.0f))), _2621) - _2660)) * (3.0f - (_2678 * 2.0f))) + _2660));
    _2718 = ((mad(-0.06537104f, _2702, mad(1.4518155e-06f, _2701, (_2700 * 1.0653747f))) - _2700) * 0.6f) + _2700;
    _2719 = ((mad(-0.2036677f, _2702, mad(1.2036635f, _2701, (_2700 * -2.5716145e-07f))) - _2701) * 0.6f) + _2701;
    _2720 = ((mad(0.99999964f, _2702, mad(2.0954758e-08f, _2701, (_2700 * 1.8626451e-08f))) - _2702) * 0.6f) + _2702;
    _2734 = saturate(max(0.0f, mad(-0.010548528f, _2720, mad(1.1408027f, _2719, (_2718 * -0.13025719f)))));  // [sem: expr_sat]
    _2743 = max(max(_1751, _2116), max(max(_2322, _2528), _2734));
    _2750 = sqrt(saturate(min(min(min(_1751, _2116), min(min(_2322, _2528), _2734)), (1.0f - _2743)) * (1.0f / _2743))) * (-1.0f / (((1.0f - _1763) * 8.0f) + (_1763 * 5.0f)));
    _2753 = 1.0f / ((_2750 * 4.0f) + 1.0f);
    // [sem: expr_sat]
    _2776 = saturate(((_2750 * (((saturate(max(0.0f, mad(-0.08325848f, _2308, mad(-0.6217906f, _2307, (_2306 * 1.7050515f))))) + saturate(max(0.0f, mad(-0.08325848f, _2102, mad(-0.6217906f, _2101, (_2100 * 1.7050515f)))))) + saturate(max(0.0f, mad(-0.08325848f, _2514, mad(-0.6217906f, _2513, (_2512 * 1.7050515f)))))) + saturate(max(0.0f, mad(-0.08325848f, _2720, mad(-0.6217906f, _2719, (_2718 * 1.7050515f))))))) + _1750) * _2753);
    _2777 = saturate(((_2750 * (((_2322 + _2116) + _2528) + _2734)) + _1751) * _2753);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2778 = saturate(((_2750 * (((saturate(max(0.0f, mad(1.1529719f, _2308, mad(-0.12896876f, _2307, (_2306 * -0.024003278f))))) + saturate(max(0.0f, mad(1.1529719f, _2102, mad(-0.12896876f, _2101, (_2100 * -0.024003278f)))))) + saturate(max(0.0f, mad(1.1529719f, _2514, mad(-0.12896876f, _2513, (_2512 * -0.024003278f)))))) + saturate(max(0.0f, mad(1.1529719f, _2720, mad(-0.12896876f, _2719, (_2718 * -0.024003278f))))))) + _1752) * _2753);
  } else {
    _2776 = _1750;  // [sem: expr_sat]
    _2777 = _1751;  // [sem: expr_sat]
    _2778 = _1752;  // [sem: expr_sat]
  }
  _2783 = _etcParams.w;
  _2785 = 1.0f - abs(_2783);
  _2789 = saturate(_2783);  // [sem: _2783_sat]
  _2790 = (_2785 * saturate(_2776)) + _2789;
  _2791 = (_2785 * saturate(_2777)) + _2789;
  _2792 = (_2785 * saturate(_2778)) + _2789;
  _2794 = _colorGradingParams.w;
  if (_2794 > 0.0f) {
    _2797 = saturate(_2794);  // [sem: _2794_sat]
    _2814 = (((max(0.0f, (1.0f - _2790)) - _2790) * _2797) + _2790);
    _2815 = (((max(0.0f, (1.0f - _2791)) - _2791) * _2797) + _2791);
    _2816 = (((max(0.0f, (1.0f - _2792)) - _2792) * _2797) + _2792);
  } else {
    _2814 = _2790;
    _2815 = _2791;
    _2816 = _2792;
  }
  _2817 = _userImageAdjust.x;
  _2818 = _userImageAdjust.y;
  _2822 = _2818 + 1.0f;
  _2826 = _2817 + 0.5f;
  _2827 = ((_2814 + -0.5f) * _2822) + _2826;
  _2828 = ((_2815 + -0.5f) * _2822) + _2826;
  _2829 = ((_2816 + -0.5f) * _2822) + _2826;
  _2831 = _colorBlind0.x;
  _2832 = _colorBlind0.y;
  _2833 = _colorBlind0.z;
  _2835 = _colorBlind1.x;
  _2836 = _colorBlind1.y;
  _2837 = _colorBlind1.z;
  _2839 = _colorBlind2.x;
  _2840 = _colorBlind2.y;
  _2841 = _colorBlind2.z;
  _2854 = _userImageAdjust.w;
  _2859 = 2.2f / ((min(max(_2854, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _2870 = (TEXCOORD.x * 2.0f) + -1.0f;
  _2871 = TEXCOORD.y * 2.0f;
  _2872 = 1.0f - _2871;
  _2874 = _projToPrevProj[0].x;
  _2875 = _projToPrevProj[1].x;
  _2876 = _projToPrevProj[3].x;
  _2878 = _projToPrevProj[0].y;
  _2879 = _projToPrevProj[1].y;
  _2880 = _projToPrevProj[3].y;
  _2882 = _projToPrevProj[0].z;
  _2883 = _projToPrevProj[1].z;
  _2884 = _projToPrevProj[3].z;
  _2886 = _projToPrevProj[0].w;
  _2887 = _projToPrevProj[1].w;
  _2888 = _projToPrevProj[3].w;
  _2900 = mad(_2884, 1e-07f, mad(_2880, _2872, (_2876 * _2870))) + _2888;
  _2903 = ((mad(_2882, 1e-07f, mad(_2878, _2872, (_2874 * _2870))) + _2886) / _2900) - _2870;
  _2904 = ((mad(_2883, 1e-07f, mad(_2879, _2872, (_2875 * _2870))) + _2887) / _2900) - _2872;
  _2905 = _postProcessParams.x;
  _2906 = _localToneMappingParams.w;
  if (_2906 > 0.0f) {
    _2917 = saturate(1.0f - (sqrt((_2904 * _2904) + (_2903 * _2903)) * 2.0f));  // [sem: expr_sat]
  } else {
    _2917 = 1.0f;  // [sem: expr_sat]
  }
  _2920 = abs(_2870);
  _2921 = abs(_2871 + -1.0f);
  _2925 = saturate(1.0f - ((_2917 * _2905) * dot(float2(_2920, _2921), float2(_2920, _2921))));  // [sem: expr_sat]
  _2930 = _viewDir.w;
  if (!(SV_Position.y < _2930)) {
    _2934 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_2934 - _2930))) {
      _2939 = (_2925 * exp2(log2(saturate(mad(_2833, _2829, mad(_2832, _2828, (_2831 * _2827))))) * _2859));
      _2940 = (_2925 * exp2(log2(saturate(mad(_2837, _2829, mad(_2836, _2828, (_2835 * _2827))))) * _2859));
      _2941 = (_2925 * exp2(log2(saturate(mad(_2841, _2829, mad(_2840, _2828, (_2839 * _2827))))) * _2859));
    } else {
      _2939 = 0.0f;
      _2940 = 0.0f;
      _2941 = 0.0f;
    }
  } else {
    _2939 = 0.0f;
    _2940 = 0.0f;
    _2941 = 0.0f;
  }
  SV_Target.x = _2939;
  SV_Target.y = _2940;
  SV_Target.z = _2941;
  SV_Target.w = _106;
  return SV_Target;
}
