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

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Reuses this shader's native SceneConstantBuffer time field, imports the shared tonemap declarations consumed by the fused final grading path, and begins suppressing the duplicate native exposure declaration.
#define RENODX_TONEMAP_EXTERNAL_SCENE_CONSTANT_BUFFER 1
#define RENODX_TONEMAP_SCENE_TIME_W _time.w
#include "../tonemap.hlsli"
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b30, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of the native ExposureConstantBuffer so any intervening unrelated native declarations remain live.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Begins suppressing native GlobalPushConstants because tonemap.hlsli provides the ABI-compatible live declaration consumed by the fused final grading path.
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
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
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of native GlobalPushConstants so the following unrelated native declarations remain live.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Begins suppressing the native ColorBlindConstantBuffer because tonemap.hlsli provides the ABI-compatible live declaration used by the fused final grading path.
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b47, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of the native ColorBlindConstantBuffer so all following native declarations compile normally.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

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
  // RenoDX: >>> [Patch: FinalChromaticAberration] [Version: 1.16.00]
  // Description: Scales only the native red/blue chromatic-aberration offsets between the unchanged center sample and native shifted samples. The effective scalar is 1 when RenoDX is Off, preserving the native offsets.
  _126 = lerp(_103, _126, CUSTOM_CHROMATIC_ABERRATION);
  _127 = lerp(_105, _127, CUSTOM_CHROMATIC_ABERRATION);
  // RenoDX: <<< [Patch: FinalChromaticAberration]

  _129 = _slopeParams.w;
  // RenoDX: >>> [Patch: CustomFilmGrainGate] [Version: 1.16.00]
  // Description: Keeps the native film-grain branch enabled only when its native strength is positive and RenoDX custom film grain is not selected. RenoDX Off clears the custom type flag, restoring the native condition.
  bool vanilla_film_grain = (_slopeParams.w > 0.0f) && CUSTOM_FILM_GRAIN_TYPE == 0;
  if (vanilla_film_grain) {
  // RenoDX: <<< [Patch: CustomFilmGrainGate]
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
  // RenoDX: >>> [Patch: FusedFinalTonemapReplace] [Version: 1.13.00]
  // Description: This standalone-final permutation inlines the vanilla tonemap pipeline directly in the final pass and runs it unconditionally on the raw scene color, so an unreplaced permutation renders the whole screen with the vanilla look whenever the game selects it. This block replaces everything from the color-matrix grade through the per-permutation tone curve and output transform with the shared TonemapReplacer. The vanilla screen fade that was fused with the curve output is re-emitted below so the untouched downstream suite - wash, user brightness and contrast, user gamma, color-blind matrix where present, vignette, letterbox, and the alpha passthrough - keeps running unchanged on the replaced color.
  float3 _rndx_tonemapped_color = TonemapReplacer(float3(_171, _172, _173));
  // RenoDX: <<< [Patch: FusedFinalTonemapReplace]
  // RenoDX: >>> [Patch: FusedFinalSharpening] [Version: 1.13.00]
  // Description: The standalone final pass is where RenoDX RCAS sharpening runs, but this fused permutation tonemaps inside the final pass itself, so no completed final-color texture exists to sample neighbor pixels from. Reconstruct the four RCAS neighbor taps by sampling the raw scene color one texel away in each direction and pass each tap through the same TonemapReplacer applied to the center pixel, then run the shared RCAS resolve. The fused vanilla sharpener, where this permutation carried one, was removed together with the replaced tonemap segment above. The neighbor taps are centered on the native screen-shift UV float2(_101, _102), the UV the center color was sampled at, so the taps stay aligned with the center while the shift is active (the UV equals TEXCOORD when it is not).
  if (CUSTOM_SHARPENING_TYPE == 1 && CUSTOM_SHARPENING > 0.f) {
    uint _rndx_scene_w, _rndx_scene_h;
    __3__36__0__0__g_sceneColor.GetDimensions(_rndx_scene_w, _rndx_scene_h);
    float2 _rndx_texel = 1.0f / float2(_rndx_scene_w, _rndx_scene_h);
    float3 _rndx_tap_b = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, _102) + float2(0.0f, -_rndx_texel.y), 0).rgb);
    float3 _rndx_tap_d = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, _102) + float2(-_rndx_texel.x, 0.0f), 0).rgb);
    float3 _rndx_tap_f = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, _102) + float2(_rndx_texel.x, 0.0f), 0).rgb);
    float3 _rndx_tap_h = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, _102) + float2(0.0f, _rndx_texel.y), 0).rgb);
    _rndx_tonemapped_color = ApplyRCASTaps(_rndx_tonemapped_color, _rndx_tap_b, _rndx_tap_d, _rndx_tap_f, _rndx_tap_h);
  }
  // RenoDX: <<< [Patch: FusedFinalSharpening]
  // RenoDX: >>> [Patch: FusedFinalFilmGrain] [Version: 1.13.00]
  // Description: The standalone final pass is where RenoDX custom film grain runs. This fused permutation is the visible final output whenever it draws, so apply the custom film grain to the tonemapped color here, in the same pipeline position the slim standalone finals apply it. The vanilla film grain earlier in this shader stays under the CustomFilmGrainGate patch and only runs when custom grain is off.
  if (CUSTOM_FILM_GRAIN_TYPE != 0) {
    _rndx_tonemapped_color = renodx::effects::ApplyFilmGrain(_rndx_tonemapped_color, TEXCOORD, CUSTOM_RANDOM, CUSTOM_FILM_GRAIN_STRENGTH * 0.03f);
  }
  // RenoDX: <<< [Patch: FusedFinalFilmGrain]
  // RenoDX: >>> [Patch: FusedFinalFadeRestore] [Version: 1.13.00]
  // Description: Re-emits the vanilla screen-fade lines that were fused with the replaced tone curve so the downstream final-output suite consumes the replaced color through the original variables.
  _2785 = 1.0f - abs(_etcParams.w);
  _2789 = saturate(_etcParams.w);
  _2790 = (_2785 * saturate(_rndx_tonemapped_color.x)) + _2789;
  _2791 = (_2785 * saturate(_rndx_tonemapped_color.y)) + _2789;
  _2792 = (_2785 * saturate(_rndx_tonemapped_color.z)) + _2789;
  // RenoDX: <<< [Patch: FusedFinalFadeRestore]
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
  // RenoDX: >>> [Patch: FinalVignetteStrength] [Version: 1.16.00]
  // Description: The native final pass derives its vignette attenuation from _postProcessParams.x and the squared screen-space radius. This block multiplies only that native coefficient by CUSTOM_VIGNETTE so the control scales the existing vignette without changing its center, falloff equation, saturation, or output routing. CUSTOM_VIGNETTE resolves to 1 when RenoDX is Off, restoring the native expression.
  _2925 = saturate(1.0f - ((_2917 * _2905 * CUSTOM_VIGNETTE) * dot(float2(_2920, _2921), float2(_2920, _2921))));  // [sem: expr_sat]
  // RenoDX: <<< [Patch: FinalVignetteStrength]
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

  // RenoDX: >>> [Patch: FinalizePostProcessSDR] [Version: 1.13.00]
  // Description: Runs the shared SDR finalizer after the native output has been assembled so enabled RenoDX display adjustments are applied once. Its effective controls are neutral when RenoDX is Off.
  SV_Target.xyz = FinalizeSDR(SV_Target.xyz, _sunDirection.y, _moonDirection.y);
  // RenoDX: <<< [Patch: FinalizePostProcessSDR]
  return SV_Target;
}
