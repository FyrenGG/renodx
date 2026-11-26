// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports "../shared.h" for the effective RenoDX option gates and injected constants used below.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture3D<float4> __3__36__0__0__g_texFroxel : register(t142, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<float4> __3__36__0__0__g_depth : register(t5, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t6, space36);

Texture2D<float4> __3__36__0__0__g_velocityTile : register(t66, space36);

Texture2D<float4> __3__36__0__0__g_glareResult : register(t20, space36);

Texture2D<float3> __3__36__0__0__g_SpecularGlareSource : register(t22, space36);

Texture2D<float4> __3__36__0__0__g_distortionOffsetHalf : register(t23, space36);

Texture2D<float4> __3__36__0__0__g_distortionOffsetQuarter : register(t24, space36);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b16, space35) {
  float4 _time;
  float4 _timeNoScale;
  uint4 _frameNumber;
  float4 _screenSizeAndInvSize;
  float4 _bufferSizeAndInvSize;
  float4 _hiZUVScaleAndInvScale;
  float4 _resolutionScale;
  float4 _temporalReprojectionParams;
  float4 _viewPos;
  float4 _viewDir;
  column_major float4x4 _viewProj;
  column_major float4x4 _viewProjNoJitter;
  column_major float4x4 _viewProjRelative;
  column_major float4x4 _viewProjRelativeNoJitter;
  column_major float4x4 _invViewProj;
  column_major float4x4 _invViewProjRelative;
  column_major float4x4 _invViewProjRelativeNoJitter;
  column_major float4x4 _viewProjRelativeOrtho;
  float4 _sunDirection;
  float4 _moonDirection;
  float4 _moonRight;
  float4 _moonUp;
  float4 _ssaoRandomDirection[16];
  column_major float4x4 _view;
  column_major float4x4 _viewRelative;
  column_major float4x4 _viewRelativePrev;
  column_major float4x4 _proj;
  column_major float4x4 _projNoJitter;
  float4 _viewPosPrev;
  column_major float4x4 _viewProjNoJitterPrev;
  column_major float4x4 _viewProjRelativePrev;
  column_major float4x4 _viewProjRelativeNoJitterPrev;
  column_major float4x4 _invViewProjPrev;
  column_major float4x4 _invViewProjRelativePrev;
  column_major float4x4 _projToPrevProj;
  column_major float4x4 _projToPrevProjNoTranslation;
  column_major float4x4 _viewProjectionTexScale;
  float4 _temporalAAJitter;
  float4 _temporalAAJitterParams;
  float4 _frustumPlanes[6];
  float4 _frustumPlanesPrev[6];
  float4 _frustumCornerDirs[4];
  float4 _screenPercentage;
  float4 _nearFarProj;
  float4 _renderingOriginPos;
  float4 _renderingOriginPosPrev;
  float4 _lodMaskRenderRate;
  float4 _terrainNormalParams;
  int4 _hiZMapInfo;
  int4 _hiZMapInfoCurrent;
  float4 _treeParams;
  uint4 _clusterSize;
  uint4 _globalLightParams;
  float4 _bevelParams;
  float4 _variableRateShadingParams;
  float4 _cavityParams;
  float4 _customRenderPassSizeInvSize;
  uint4 _impostorParams;
  float4 _clusterDecalSizeAndInvSize;
  uint4 _globalWindParams;
  float4 _windFluidVolumeParams;
  float4 _windFluidTextureParams;
  float4 _raytracingAccelerationStructureOrigin;
  float4 _debugBaseColor;
  float4 _debugNormal;
  float4 _debugMaterial;
  float4 _debugMultiplier;
  half4 _debugBaseColor16;
  half4 _debugNormal16;
  half4 _debugMaterial16;
  half4 _debugMultiplier16;
  float4 _debugCursorWorldPos;
  uint4 _debugRenderToggle01;
  uint4 _debugTreeShapeVariation;
  float4 _positionBasedDynamicsParameter;
  float _effectiveMetallicForVelvet;
  float _debugCharacterSnowRate;
  uint _systemRandomSeed;
  uint _skinnedMeshDebugFlag;
  float4 _viewPosShifted;
  float4 _viewPosShiftedPrev;
  float4 _viewTileRelativePos;
  float4 _viewTileRelativePosPrev;
  int2 _viewTileIndex;
  int2 _viewTileIndexPrev;
  float4 _worldVolume;
  float3 _diffViewPosAccurate;
  uint _isPhotosensitiveMode_isAllolwBlood;
  float _earthRadius;
  float _scaleInTransition;
  uint _sceneVisibilityLayerMask;
  float _sceneConstantDummy;
};

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b30, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__1__0__0__GlobalPushConstants : register(b0, space1) {
  float4 _textureSizeAndInvSize : packoffset(c000.x);
  float4 _tileSizeAndInvSize : packoffset(c001.x);
  float4 _motionBlurParam : packoffset(c002.x);
  float4 _backgroundBlurParam0 : packoffset(c003.x);
  float4 _backgroundBlurParam1 : packoffset(c004.x);
  float4 _renderParam : packoffset(c005.x);
  uint4 _colorCorrectionColor : packoffset(c006.x);
  float4 _colorCorrectionIntensity : packoffset(c007.x);
  float4 _volumeSize : packoffset(c008.x);
};

cbuffer __3__35__0__0__AutoWhiteBalanceColorConstantBuffer : register(b46, space35) {
  float4 _autoWhiteBalanceColor : packoffset(c000.x);
  float4 _adaptationTintColor : packoffset(c001.x);
};

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticBilinearBlackBorder : register(s4, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

SamplerState __0__4__0__0__g_staticPointBlackBorder : register(s11, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

static const float _global_0[64] = { 0.980785f, 0.19509f, -0.980785f, -0.19509f, -0.19509f, 0.980785f, 0.19509f, -0.980785f, 0.92388f, 0.382683f, -0.92388f, -0.382683f, -0.382683f, 0.92388f, 0.382683f, -0.92388f, 0.83147f, 0.55557f, -0.83147f, -0.55557f, -0.55557f, 0.83147f, 0.55557f, -0.83147f, 0.707107f, 0.707107f, -0.707107f, -0.707107f, -0.707107f, 0.707107f, 0.707107f, -0.707107f, 0.55557f, 0.83147f, -0.55557f, -0.83147f, -0.83147f, 0.55557f, 0.83147f, -0.55557f, 0.382683f, 0.92388f, -0.382683f, -0.92388f, -0.92388f, 0.382683f, 0.92388f, -0.382683f, 0.19509f, 0.980785f, -0.19509f, -0.980785f, -0.980785f, 0.19509f, 0.980785f, -0.19509f, 0.065403f, 0.997859f, -0.065403f, -0.997859f, -0.997859f, 0.065403f, 0.997859f, -0.065403f };

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  uint _26;
  uint _27;
  float _29;
  float _30;
  float _31;
  float _32;
  float _36;
  float4 _48;
  float _53;
  float _54;
  float _57;
  float _58;
  float4 _61;
  float _64;
  float _65;
  float _66;
  float _67;
  float _68;
  float _78;
  float _79;
  float _81;
  float _83;
  float _92;
  float _93;
  float _94;
  float _95;
  int _99;
  float _103;
  float _116;
  float _117;
  float _118;
  float _120;
  float _121;
  float _122;
  int _123;
  float _137;
  float _138;
  float _139;
  int _140;
  float _434;
  float _461;
  float _462;
  float _463;
  float _464;
  int _465;
  int _466;
  float _523;
  float _524;
  float _525;
  float _526;
  float _797;
  float _798;
  float _810;
  float _1065;
  float _1066;
  float _1084;
  float _1085;
  float _1183;
  float _1184;
  float _1200;
  float _1201;
  float _1295;
  float _1296;
  float _1312;
  float _1313;
  float _1429;
  float _1430;
  float _1446;
  float _1447;
  float _1534;
  float _1535;
  float _1551;
  float _1552;
  float _1668;
  float _1669;
  float _1685;
  float _1686;
  float _1773;
  float _1774;
  float _1790;
  float _1791;
  float _1907;
  float _1908;
  float _1924;
  float _1925;
  float _2012;
  float _2013;
  float _2029;
  float _2030;
  float _2144;
  float _2145;
  float _2146;
  float _2372;
  float _2373;
  float _2385;
  float _2452;
  float _2453;
  float _2454;
  float3 _108;
  float _125;
  float _129;
  float _130;
  int _134;
  float _148;
  int _149;
  float _157;
  float _163;
  float _165;
  float _167;
  float _169;
  float3 _174;
  float3 _180;
  float _190;
  float _191;
  float _192;
  int _193;
  float _196;
  float _197;
  float _198;
  float _199;
  float _200;
  float _201;
  float _205;
  float _206;
  float _207;
  float _211;
  float _212;
  float _213;
  float _217;
  float _218;
  float _219;
  float _220;
  float _222;
  float _223;
  float _230;
  float _231;
  float4 _238;
  float _244;
  float _245;
  float _246;
  float _247;
  float _249;
  float _250;
  float _251;
  float _254;
  float _255;
  float _256;
  float _259;
  float _260;
  float _264;
  float _265;
  float _266;
  float _269;
  float _270;
  float _275;
  float _278;
  float _281;
  float _284;
  bool _287;
  float _289;
  float _293;
  float _294;
  float _297;
  float _298;
  float _302;
  float _303;
  float _304;
  float _307;
  float _308;
  float _313;
  float _316;
  float _319;
  float _322;
  bool _325;
  float _327;
  float _331;
  float _332;
  float _333;
  float _334;
  float _335;
  float _347;
  float _349;
  float _351;
  float _352;
  uint _355;
  float _361;
  float _365;
  float _366;
  float _367;
  float _368;
  float _370;
  float _371;
  float _372;
  float _373;
  float _375;
  float _376;
  float _377;
  float _378;
  float _380;
  float _381;
  float _382;
  float _383;
  float _399;
  float _400;
  float _401;
  float _402;
  float _410;
  float _412;
  float _413;
  float4 _438;
  float _449;
  float _450;
  float _451;
  int _467;
  float _478;
  float _479;
  float4 _482;
  float _486;
  float4 _489;
  float _503;
  float _505;
  float _507;
  float _509;
  int _514;
  int _515;
  float _527;
  float _530;
  float _531;
  float _534;
  float _536;
  float _537;
  float _538;
  float _539;
  float4 _541;
  float _545;
  float4 _546;
  float _550;
  float4 _551;
  float4 _555;
  float _559;
  float _560;
  float _561;
  float _578;
  float _581;
  float _584;
  float _592;
  float _602;
  float _612;
  int _614;
  float _617;
  float _620;
  float _622;
  float _653;
  float _654;
  float _655;
  float _657;
  float _658;
  float _659;
  float _667;
  float _674;
  float _675;
  float _676;
  float _678;
  float _679;
  float _680;
  float _702;
  float _703;
  float _704;
  float _717;
  float _718;
  float _719;
  float _724;
  float _725;
  float _726;
  float _727;
  float _728;
  float _729;
  float _730;
  float _735;
  float _749;
  float _756;
  float _757;
  float _758;
  float _766;
  float _780;
  float _788;
  float _799;
  float _832;
  float _833;
  float _834;
  float _862;
  float _863;
  float _864;
  float _872;
  float _877;
  float _878;
  float _879;
  float _880;
  float _883;
  float _884;
  float _885;
  float _886;
  float _887;
  float _888;
  float4 _890;
  float _899;
  float _900;
  float4 _918;
  float4 _922;
  float _931;
  float _932;
  float4 _949;
  float4 _956;
  float _965;
  float _966;
  float4 _983;
  float4 _990;
  float _999;
  float _1000;
  float4 _1017;
  float4 _1024;
  uint _1037;
  uint _1038;
  float2 _1040;
  float _1043;
  float _1045;
  float _1048;
  uint _1049;
  bool _1051;
  float4 _1060;
  float _1067;
  bool _1069;
  float4 _1078;
  float _1087;
  float _1088;
  float _1090;
  float _1093;
  float _1094;
  float _1098;
  float _1099;
  float _1100;
  float _1103;
  float _1104;
  float _1109;
  float _1112;
  float _1115;
  float _1118;
  bool _1121;
  float _1123;
  float _1127;
  float _1128;
  float _1131;
  float _1132;
  float _1141;
  float _1143;
  float _1144;
  float _1155;
  float _1156;
  float _1159;
  float _1160;
  uint _1163;
  uint _1164;
  float2 _1165;
  float _1168;
  float4 _1178;
  float _1185;
  float4 _1194;
  float _1204;
  float _1205;
  float _1209;
  float _1210;
  float _1211;
  float _1214;
  float _1215;
  float _1220;
  float _1223;
  float _1226;
  float _1229;
  bool _1232;
  float _1234;
  float _1235;
  float _1238;
  float _1239;
  float _1245;
  float _1251;
  float _1253;
  float4 _1255;
  float _1259;
  float _1264;
  float _1267;
  float _1270;
  uint _1275;
  uint _1276;
  float2 _1277;
  float _1280;
  float4 _1290;
  float _1297;
  float4 _1306;
  float _1316;
  float _1317;
  float _1321;
  float _1322;
  float _1323;
  float _1326;
  float _1327;
  float _1332;
  float _1335;
  float _1338;
  float _1341;
  bool _1344;
  float _1346;
  float _1347;
  float _1350;
  float _1351;
  float _1357;
  float _1361;
  float4 _1362;
  float _1366;
  float _1374;
  bool _1375;
  bool _1376;
  float _1378;
  float _1380;
  float _1387;
  float _1389;
  float _1390;
  float _1401;
  float _1402;
  float _1405;
  float _1406;
  uint _1409;
  uint _1410;
  float2 _1411;
  float _1414;
  float4 _1424;
  float _1431;
  float4 _1440;
  float _1450;
  float _1451;
  float _1455;
  float _1456;
  float _1457;
  float _1460;
  float _1461;
  float _1466;
  float _1469;
  float _1472;
  float _1475;
  bool _1478;
  float _1480;
  float _1481;
  float _1484;
  float _1485;
  float _1491;
  float _1495;
  float4 _1496;
  float _1500;
  float _1506;
  float _1509;
  uint _1514;
  uint _1515;
  float2 _1516;
  float _1519;
  float4 _1529;
  float _1536;
  float4 _1545;
  float _1555;
  float _1556;
  float _1560;
  float _1561;
  float _1562;
  float _1565;
  float _1566;
  float _1571;
  float _1574;
  float _1577;
  float _1580;
  bool _1583;
  float _1585;
  float _1586;
  float _1589;
  float _1590;
  float _1596;
  float _1600;
  float4 _1601;
  float _1605;
  float _1613;
  bool _1614;
  bool _1615;
  float _1617;
  float _1619;
  float _1626;
  float _1628;
  float _1629;
  float _1640;
  float _1641;
  float _1644;
  float _1645;
  uint _1648;
  uint _1649;
  float2 _1650;
  float _1653;
  float4 _1663;
  float _1670;
  float4 _1679;
  float _1689;
  float _1690;
  float _1694;
  float _1695;
  float _1696;
  float _1699;
  float _1700;
  float _1705;
  float _1708;
  float _1711;
  float _1714;
  bool _1717;
  float _1719;
  float _1720;
  float _1723;
  float _1724;
  float _1730;
  float _1734;
  float4 _1735;
  float _1739;
  float _1745;
  float _1748;
  uint _1753;
  uint _1754;
  float2 _1755;
  float _1758;
  float4 _1768;
  float _1775;
  float4 _1784;
  float _1794;
  float _1795;
  float _1799;
  float _1800;
  float _1801;
  float _1804;
  float _1805;
  float _1810;
  float _1813;
  float _1816;
  float _1819;
  bool _1822;
  float _1824;
  float _1825;
  float _1828;
  float _1829;
  float _1835;
  float _1839;
  float4 _1840;
  float _1844;
  float _1852;
  bool _1853;
  bool _1854;
  float _1856;
  float _1858;
  float _1867;
  float _1868;
  float _1879;
  float _1880;
  float _1883;
  float _1884;
  uint _1887;
  uint _1888;
  float2 _1889;
  float _1892;
  float4 _1902;
  float _1909;
  float4 _1918;
  float _1928;
  float _1929;
  float _1933;
  float _1934;
  float _1935;
  float _1938;
  float _1939;
  float _1944;
  float _1947;
  float _1950;
  float _1953;
  bool _1956;
  float _1958;
  float _1959;
  float _1962;
  float _1963;
  float _1969;
  float _1973;
  float4 _1974;
  float _1978;
  float _1984;
  float _1987;
  uint _1992;
  uint _1993;
  float2 _1994;
  float _1997;
  float4 _2007;
  float _2014;
  float4 _2023;
  float _2033;
  float _2034;
  float _2038;
  float _2039;
  float _2040;
  float _2043;
  float _2044;
  float _2049;
  float _2052;
  float _2055;
  float _2058;
  bool _2061;
  float _2063;
  float _2064;
  float _2067;
  float _2068;
  float _2074;
  float _2078;
  float4 _2079;
  float _2083;
  float _2091;
  bool _2092;
  bool _2093;
  float _2095;
  float _2097;
  float _2136;
  float _2147;
  float _2148;
  float _2154;
  float _2162;
  float _2165;
  float _2168;
  float _2173;
  float _2180;
  float _2187;
  int _2189;
  float _2192;
  float _2195;
  float _2197;
  float _2228;
  float _2229;
  float _2230;
  float _2232;
  float _2233;
  float _2234;
  float _2242;
  float _2249;
  float _2250;
  float _2251;
  float _2253;
  float _2254;
  float _2255;
  float _2277;
  float _2278;
  float _2279;
  float _2292;
  float _2293;
  float _2294;
  float _2299;
  float _2300;
  float _2301;
  float _2302;
  float _2303;
  float _2304;
  float _2305;
  float _2310;
  float _2324;
  float _2331;
  float _2332;
  float _2333;
  float _2341;
  float _2355;
  float _2363;
  float _2374;
  float _2407;
  float _2408;
  float _2409;
  float _2437;
  float _2438;
  float _2439;
  float _2447;
  int __loop_jump_target = -1;
  _26 = (uint)(SV_Position.x);
  _27 = (uint)(SV_Position.y);
  _29 = _motionBlurParam.x;
  _30 = _motionBlurParam.z;
  _31 = (float)((uint)((uint)(_26)));
  _32 = (float)((uint)((uint)(_27)));
  _36 = frac(frac(dot(float2(_31, _32), float2(0.06711056f, 0.00583715f))) * 52.982918f);
  _48 = __3__36__0__0__g_sceneColor.Load(int3(_26, _27, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
  _53 = _motionBlurParam.y;
  _54 = min(_53, 1000.0f);
  _57 = (TEXCOORD.x * 2.0f) + -1.0f;
  _58 = 1.0f - (TEXCOORD.y * 2.0f);
  _61 = __3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);  // [sem: _3__36__0__0__g_depth_sampleLod]
  _64 = _nearFarProj.x;
  _65 = max(1e-07f, _61.x);  // [sem: _3__36__0__0__g_depth_sampleLod_derived]
  _66 = _64 / _65;
  _67 = TEXCOORD.x + -0.5f;
  _68 = TEXCOORD.y + -0.5f;
  _78 = QuadReadLaneAt(_66, 0);
  _79 = QuadReadLaneAt(_66, 1);
  _81 = QuadReadLaneAt(_66, 2);
  _83 = QuadReadLaneAt(_66, 3);
  _92 = _textureSizeAndInvSize.z;
  _93 = _textureSizeAndInvSize.w;
  _94 = _92 * (((float)((uint)((uint)(_26 & -2)))) + 1.0f);
  _95 = _93 * (((float)((uint)((uint)(_27 & -2)))) + 1.0f);
  _99 = (int)(((int)((uint)((uint)(_27)) << 1)) & 2) | (int)(_26 & 1);
  _103 = (saturate((((_79 + _78) + _81) + _83) * 0.0025f) * 3.0f) + 1.7f;
  [branch]
  if (_99 == 0) {
    // [sem: _3__36__0__0__g_SpecularGlareSource_sampleLod]
    _108 = __3__36__0__0__g_SpecularGlareSource.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_94, _95), 0.0f);
    _116 = (_108.x * 3.0f);  // [sem: _3__36__0__0__g_SpecularGlareSource_sampleLod_derived]
    _117 = (_108.y * 3.0f);  // [sem: _3__36__0__0__g_SpecularGlareSource_sampleLod_derived]
    _118 = (_108.z * 3.0f);  // [sem: _3__36__0__0__g_SpecularGlareSource_sampleLod_derived]
  } else {
    _116 = 0.0f;  // [sem: _3__36__0__0__g_SpecularGlareSource_sampleLod_derived]
    _117 = 0.0f;  // [sem: _3__36__0__0__g_SpecularGlareSource_sampleLod_derived]
    _118 = 0.0f;  // [sem: _3__36__0__0__g_SpecularGlareSource_sampleLod_derived]
  }
  _120 = _116;
  _121 = _117;
  _122 = _118;
  _123 = 0;
  while(true) {
    _125 = ((float)((int)(_123))) * 1.0471976f;
    _129 = _bufferSizeAndInvSize.z;
    _130 = _bufferSizeAndInvSize.w;
    _137 = _120;
    _138 = _121;
    _139 = _122;
    _140 = ((int)((int)(_99) << 1) | (int)(1));
    while(true) {
      _148 = 1.0f / exp2(log2(max(((float)((int)(max((int)(_140), (int)(((int)((uint)(0) - (uint)((uint)(_140))))))))), 1.0f)) * _103);
      _149 = (int)(_140) + (int)(1);
      _157 = 1.0f / exp2(log2(max(((float)((int)(max((int)(_149), (int)((_140 ^ -1)))))), 1.0f)) * _103);
      _163 = _157 + _148;
      _165 = (((_157 * ((float)((int)(_149)))) + (_148 * ((float)((int)(_140))))) / _163) * 2.3333333f;
      _167 = (_129 * cos(_125)) * _165;
      _169 = (_130 * sin(_125)) * _165;
      // [sem: _3__36__0__0__g_SpecularGlareSource_sampleLod]
      _174 = __3__36__0__0__g_SpecularGlareSource.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2((_167 + _94), (_169 + _95)), 0.0f);
      // [sem: _3__36__0__0__g_SpecularGlareSource_sampleLod]
      _180 = __3__36__0__0__g_SpecularGlareSource.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2((_94 - _167), (_95 - _169)), 0.0f);
      _190 = ((_180.x + _174.x) * _163) + _137;
      _191 = ((_180.y + _174.y) * _163) + _138;
      _192 = ((_180.z + _174.z) * _163) + _139;
      _193 = (int)(_140) + (int)(8);
      if ((int)_193 < (int)31) {
        _137 = _190;
        _138 = _191;
        _139 = _192;
        _140 = _193;
        continue;
      }
      break;
      break;
    }
    _134 = (int)(_123) + (int)(1);
    if (!(_134 == 3)) {
      _120 = _190;
      _121 = _191;
      _122 = _192;
      _123 = _134;
      continue;
    }
    break;
    break;
  }
  _196 = QuadReadLaneAt(_190, 0);
  _197 = QuadReadLaneAt(_191, 0);
  _198 = QuadReadLaneAt(_192, 0);
  _199 = QuadReadLaneAt(_190, 1);
  _200 = QuadReadLaneAt(_191, 1);
  _201 = QuadReadLaneAt(_192, 1);
  _205 = QuadReadLaneAt(_190, 2);
  _206 = QuadReadLaneAt(_191, 2);
  _207 = QuadReadLaneAt(_192, 2);
  _211 = QuadReadLaneAt(_190, 3);
  _212 = QuadReadLaneAt(_191, 3);
  _213 = QuadReadLaneAt(_192, 3);
  _217 = exp2(log2(1.0f - saturate(sqrt((_68 * _68) + (_67 * _67)) * 2.0f))) * 0.05464481f;
  _218 = (((_199 + _196) + _205) + _211) * _217;
  _219 = (((_200 + _197) + _206) + _212) * _217;
  _220 = (((_201 + _198) + _207) + _213) * _217;
  _222 = _tileSizeAndInvSize.x;
  _223 = _tileSizeAndInvSize.y;
  _230 = _tileSizeAndInvSize.z;
  _231 = _tileSizeAndInvSize.w;
  // [sem: _3__36__0__0__g_velocityTile_sampleLod]
  _238 = __3__36__0__0__g_velocityTile.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(saturate(_230 * min(((_222 * TEXCOORD.x) + ((_36 + -0.5f) * 0.5f)), _222)), saturate(min(((_223 * TEXCOORD.y) + ((frac(frac(dot(float2((_31 + 32.665f), (_32 + 11.815f)), float2(0.06711056f, 0.00583715f))) * 52.982918f) + -0.5f) * 0.5f)), _223) * _231)), 0.0f);
  _244 = _textureSizeAndInvSize.y;
  _245 = _textureSizeAndInvSize.x;
  _246 = _244 / _245;
  _247 = _246 * _238.w;
  _249 = _temporalReprojectionParams.w;
  _250 = _temporalReprojectionParams.x;
  _251 = max(_250, _249);
  _254 = _238.z - (_251 * _238.z);
  _255 = (_251 * _247) - _247;
  _256 = _246 * _238.y;
  _259 = _238.x - (_251 * _238.x);
  _260 = (_251 * _256) - _256;
  _264 = sqrt((_254 * _254) + (_255 * _255));
  _265 = abs(_255);
  _266 = abs(_254);
  _269 = min(_266, _265) / max(_266, _265);
  _270 = _269 * _269;
  _275 = ((((_270 * 0.0872929f) + -0.301895f) * _270) + 1.0f) * _269;
  _278 = select((_265 > _266), (1.5707964f - _275), _275);
  _281 = select((_254 < 0.0f), (3.1415927f - _278), _278);
  _284 = select((_255 < 0.0f), (-0.0f - _281), _281);
  _287 = or(isnan(_264), isnan(_284));
  _289 = select(_287, 0.0f, _284);
  _293 = min((_245 * 0.00026041668f), (_244 * 0.00046296295f)) * 0.04f;
  _294 = min(select(_287, 0.0f, _264), _293);
  _297 = cos(_289) * _294;
  _298 = sin(_289) * _294;
  _302 = sqrt((_259 * _259) + (_260 * _260));
  _303 = abs(_260);
  _304 = abs(_259);
  _307 = min(_304, _303) / max(_304, _303);
  _308 = _307 * _307;
  _313 = ((((_308 * 0.0872929f) + -0.301895f) * _308) + 1.0f) * _307;
  _316 = select((_303 > _304), (1.5707964f - _313), _313);
  _319 = select((_259 < 0.0f), (3.1415927f - _316), _316);
  _322 = select((_260 < 0.0f), (-0.0f - _319), _319);
  _325 = or(isnan(_302), isnan(_322));
  _327 = select(_325, 0.0f, _322);
  _331 = _297 * _54;
  _332 = _298 * _54;
  _333 = min(select(_325, 0.0f, _302), _293) * _54;
  _334 = cos(_327) * _333;
  _335 = _333 * sin(_327);
  _347 = max(0.0f, (min(sqrt((_331 * _331) + (_332 * _332)), _30) + -1.0f));
  _349 = max(0.0f, (min(sqrt((_334 * _334) + (_335 * _335)), _30) + -1.0f));
  _351 = _nearFarProj.x;
  _352 = _351 / _65;
  _355 = (uint)((uint)((uint)(_27)) * (uint)(1013904223)) + (uint)((uint)((uint)(_26)) * (uint)(1664525));
  _361 = _backgroundBlurParam1.z;
  if (_361 > 0.5f) {
    _365 = _invViewProjRelative[0].x;
    _366 = _invViewProjRelative[1].x;
    _367 = _invViewProjRelative[2].x;
    _368 = _invViewProjRelative[3].x;
    _370 = _invViewProjRelative[0].y;
    _371 = _invViewProjRelative[1].y;
    _372 = _invViewProjRelative[2].y;
    _373 = _invViewProjRelative[3].y;
    _375 = _invViewProjRelative[0].z;
    _376 = _invViewProjRelative[1].z;
    _377 = _invViewProjRelative[2].z;
    _378 = _invViewProjRelative[3].z;
    _380 = _invViewProjRelative[0].w;
    _381 = _invViewProjRelative[1].w;
    _382 = _invViewProjRelative[2].w;
    _383 = _invViewProjRelative[3].w;
    _399 = mad(_378, _65, mad(_373, _58, (_368 * _57))) + _383;
    _400 = (mad(_375, _65, mad(_370, _58, (_365 * _57))) + _380) / _399;
    _401 = (mad(_376, _65, mad(_371, _58, (_366 * _57))) + _381) / _399;
    _402 = (mad(_377, _65, mad(_372, _58, (_367 * _57))) + _382) / _399;
    _410 = _volumeSize.z;
    _412 = max(0.0f, (_410 + -48.0f));
    _413 = max(0.0f, sqrt(((_401 * _401) + (_400 * _400)) + (_402 * _402)));
    if (!(_413 <= 128.0f)) {
      if (!(_412 <= 0.0f)) {
        _434 = ((log2((((_413 + -128.0f) * 0.0078125f) * (exp2(_412 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _434 = 48.0f;
      }
    } else {
      _434 = (log2((_413 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _438 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(TEXCOORD.x, TEXCOORD.y, (_434 / _410)), 0.0f);
    if (_438.w < 0.9f) {
      _449 = min((((saturate(_352 * 1e-05f) * 98.0f) + 2.0f) * (1.0f - sqrt(_438.w))), 2.2f);
      _450 = _textureSizeAndInvSize.z;
      _451 = _textureSizeAndInvSize.w;
      _461 = _48.x;
      _462 = _48.y;
      _463 = _48.z;
      _464 = _48.w;
      _465 = ((int)(uint)((int)(or((_61.x < 1e-07f), (_61.x == 1.0f)))));
      _466 = 0;
      while(true) {
        _467 = (int)(_466) + (int)(((int)((uint)((uint)(((uint)((uint)(_355)) >> 16) ^ _355)) << 2)) & 28);
        _478 = ((_449 * _450) * (_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_467)) * (uint)(2))))), 63u)])) + TEXCOORD.x;
        _479 = ((_449 * _451) * (_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_467)) * (uint)(2))))), 63u)])) + TEXCOORD.y;
        _482 = __3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_478, _479), 0.0f);  // [sem: _3__36__0__0__g_depth_sampleLod]
        _486 = saturate((_482.x - _61.x) * 10000.0f);  // [sem: expr_sat]
        _489 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_478, _479), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
        _503 = (_489.x + _461) + ((_48.x - _489.x) * _486);
        _505 = (_489.y + _462) + ((_48.y - _489.y) * _486);
        _507 = (_489.z + _463) + ((_48.z - _489.z) * _486);
        _509 = (_489.w + _464) + ((_48.w - _489.w) * _486);
        _514 = ((int)(uint)((int)(or((_482.x < 1e-07f), (_482.x == 1.0f))))) & _465;
        _515 = (int)(_466) + (int)(1);
        if (!(_515 == 4)) {
          _461 = _503;
          _462 = _505;
          _463 = _507;
          _464 = _509;
          _465 = _514;
          _466 = _515;
          continue;
        }
        break;
        break;
      }
      if (_514 == 0) {
        _523 = (_503 * 0.2f);
        _524 = (_505 * 0.2f);
        _525 = (_507 * 0.2f);
        _526 = (_509 * 0.2f);
      } else {
        _523 = _48.x;
        _524 = _48.y;
        _525 = _48.z;
        _526 = _48.w;
      }
    } else {
      _523 = _48.x;
      _524 = _48.y;
      _525 = _48.z;
      _526 = _48.w;
    }
  } else {
    _523 = _48.x;
    _524 = _48.y;
    _525 = _48.z;
    _526 = _48.w;
  }
  _527 = _347 * _347;
  _530 = _textureSizeAndInvSize.z;
  _531 = _textureSizeAndInvSize.w;
  _534 = _exposure0.x;
  if (_527 < 0.25f) {
    _536 = _530 * 4.0f;
    _537 = _531 * 4.0f;
    _538 = TEXCOORD.x - _536;
    _539 = TEXCOORD.y - _537;
    // [sem: _3__36__0__0__g_glareResult_sampleLod]
    _541 = __3__36__0__0__g_glareResult.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_538, _539), 0.0f);
    _545 = _536 + TEXCOORD.x;
    // [sem: _3__36__0__0__g_glareResult_sampleLod]
    _546 = __3__36__0__0__g_glareResult.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_545, _539), 0.0f);
    _550 = _537 + TEXCOORD.y;
    // [sem: _3__36__0__0__g_glareResult_sampleLod]
    _551 = __3__36__0__0__g_glareResult.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_538, _550), 0.0f);
    // [sem: _3__36__0__0__g_glareResult_sampleLod]
    _555 = __3__36__0__0__g_glareResult.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_545, _550), 0.0f);
    _559 = _218 / _534;
    _560 = _219 / _534;
    _561 = _220 / _534;
    // RenoDX: >>> [Patch: BloomExposureDecodeMatch] [Version: 1.16.00]
    // Description: The glare/bloom buffer is written pre-multiplied by whatever exposure value the
    //              histogram/auto-exposure pass used when it encoded it, and this pass divides that
    //              factor back out. The native path always divides by the instantaneous exposure
    //              (_exposure0.x). When the RenoDX improved auto-exposure path is active the encode
    //              side uses the slow/filtered exposure instead, so dividing by the instantaneous
    //              value here leaves a mismatched scale and bloom visibly pumps or flickers as the
    //              exposure adapts. This block selects the matching slow-filtered exposure
    //              (_exposure4.z, floored to avoid a divide by zero) whenever the improved
    //              auto-exposure path is enabled, and falls back to the untouched native
    //              _exposure0.x otherwise.
    //              Specular-glare build: only the g_glareResult (bloom) decode is changed. The native
    //              specular-glare addend decoded just above (_559/_560/_561 from the blurred
    //              g_SpecularGlareSource sum) is not written by RenoDX and keeps its native divide.
    float _bloomDecodeExp = (IMPROVED_AUTO_EXPOSURE >= 1) ? max(_exposure4.z, 0.001f) : _exposure0.x;
    _578 = (((_546.z + _541.z) + _551.z) + _555.z) / _bloomDecodeExp;
    _581 = (((_546.y + _541.y) + _551.y) + _555.y) / _bloomDecodeExp;
    _584 = (((_546.x + _541.x) + _551.x) + _555.x) / _bloomDecodeExp;
    // RenoDX: <<< [Patch: BloomExposureDecodeMatch]

    // RenoDX: >>> [Patch: BloomStrength] [Version: 1.16.00]
    // Description: Scales the decoded bloom/glare contribution before it is mixed into the scene
    //              colour so the effect's overall intensity becomes user controllable. The scale is
    //              1.0 at the default setting, which reproduces the native bloom amount exactly,
    //              and 0.0 removes bloom entirely.
    {
      float _bloomScale = BLOOM_STRENGTH;
      _578 *= _bloomScale;
      _581 *= _bloomScale;
      _584 *= _bloomScale;
    }
    // RenoDX: <<< [Patch: BloomStrength]
    _592 = ((((_559 * 0.61312f) + _523) + (_560 * 0.33951f)) + (_561 * 0.04737f)) + ((((_581 * 0.33951f) + (_584 * 0.61312f)) + (_578 * 0.04737f)) * 0.25f);
    _602 = ((((_559 * 0.0702f) + _524) + (_560 * 0.91636f)) + (_561 * 0.01345f)) + ((((_581 * 0.91636f) + (_584 * 0.0702f)) + (_578 * 0.01345f)) * 0.25f);
    _612 = ((((_559 * 0.02062f) + _525) + (_560 * 0.10958f)) + (_561 * 0.8698f)) + ((((_581 * 0.10958f) + (_584 * 0.02062f)) + (_578 * 0.8698f)) * 0.25f);
    _614 = _colorCorrectionColor.w;
    _617 = (float)((uint)((uint)(((uint)((uint)(_614)) >> 16) & 255)));
    _620 = (float)((uint)((uint)(((uint)((uint)(_614)) >> 8) & 255)));
    _622 = (float)((uint)((uint)(_614 & 255)));
    _653 = _592 / max(1e-05f, select(((_617 * 0.003921569f) < 0.04045f), (_617 * 0.000303527f), exp2(log2((_617 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _654 = _602 / max(1e-05f, select(((_620 * 0.003921569f) < 0.04045f), (_620 * 0.000303527f), exp2(log2((_620 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _655 = _612 / max(1e-05f, select(((_622 * 0.003921569f) < 0.04045f), (_622 * 0.000303527f), exp2(log2((_622 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _657 = _autoWhiteBalanceColor.x;
    _658 = _autoWhiteBalanceColor.y;
    _659 = _autoWhiteBalanceColor.z;
    _667 = _colorCorrectionIntensity.w;
    _674 = (_667 * ((_592 / max(1e-05f, _657)) - _653)) + _653;
    _675 = (_667 * ((_602 / max(1e-05f, _658)) - _654)) + _654;
    _676 = (_667 * ((_612 / max(1e-05f, _659)) - _655)) + _655;
    _678 = _adaptationTintColor.x;
    _679 = _adaptationTintColor.y;
    _680 = _adaptationTintColor.z;
    _702 = select((_678 <= 0.0031308f), (_678 * 12.92f), (((pow(_678, 0.41666666f)) * 1.055f) + -0.055f));
    _703 = select((_679 <= 0.0031308f), (_679 * 12.92f), (((pow(_679, 0.41666666f)) * 1.055f) + -0.055f));
    _704 = select((_680 <= 0.0031308f), (_680 * 12.92f), (((pow(_680, 0.41666666f)) * 1.055f) + -0.055f));
    _717 = ((_703 * 0.33951f) + (_702 * 0.61312f)) + (_704 * 0.04737f);
    _718 = ((_703 * 0.91636f) + (_702 * 0.0702f)) + (_704 * 0.01345f);
    _719 = ((_703 * 0.10958f) + (_702 * 0.02062f)) + (_704 * 0.8698f);
    _724 = max(dot(float3(_717, _718, _719), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _725 = (_717 * _674) / _724;
    _726 = (_718 * _675) / _724;
    _727 = (_719 * _676) / _724;
    _728 = _adaptationTintColor.w;
    _729 = saturate(_728);  // [sem: _728_sat]
    _730 = dot(float3(_674, _675, _676), float3(0.212671f, 0.71516f, 0.072169f));
    _735 = max(dot(float3(_725, _726, _727), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _749 = _renderParam.y;
    _756 = -0.0f - min(0.0f, (-0.0f - (_674 + ((((_730 * _725) / _735) - _674) * _729))));
    _757 = -0.0f - min(0.0f, (-0.0f - (_675 + ((((_730 * _726) / _735) - _675) * _729))));
    _758 = -0.0f - min(0.0f, (-0.0f - (_676 + ((((_730 * _727) / _735) - _676) * _729))));
    _766 = _time.w;
    _780 = min(max((9000.0f - (5000.0f / (exp2(exp2(log2(abs((_766 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f))), 1000.0f), 40000.0f) * 0.01f;
    if (!(_780 <= 66.0f)) {
      _788 = log2(_780 + -60.0f);
      _797 = (exp2(_788 * -0.075514846f) * 1.1298909f);
      _798 = saturate(exp2(_788 * -0.13320476f) * 1.2929362f);  // [sem: expr_sat]
    } else {
      _797 = ((log2(_780) * 0.27038395f) + -0.6318414f);
      _798 = 1.0f;  // [sem: expr_sat]
    }
    _799 = saturate(_797);  // [sem: _797_sat]
    if (!(_780 >= 66.0f)) {
      if (!(_780 <= 19.0f)) {
        _810 = saturate((log2(_780 + -10.0f) * 0.37652227f) + -1.1962541f);  // [sem: expr_sat]
      } else {
        _810 = 0.0f;  // [sem: expr_sat]
      }
    } else {
      _810 = 1.0f;  // [sem: expr_sat]
    }
    _832 = select((_798 < 0.04045f), (_798 * 0.07739938f), exp2(log2((_798 + 0.055f) * 0.94786733f) * 2.4f));
    _833 = select((_799 < 0.04045f), (_799 * 0.07739938f), exp2(log2((_799 + 0.055f) * 0.94786733f) * 2.4f));
    _834 = select((_810 < 0.04045f), (_810 * 0.07739938f), exp2(log2((_810 + 0.055f) * 0.94786733f) * 2.4f));
    _862 = _756 / max(1e-05f, ((((((_832 * 0.61312f) + -1.0f) + (_833 * 0.33951f)) + (_834 * 0.04737f)) * _749) + 1.0f));
    _863 = _757 / max(1e-05f, ((((((_832 * 0.0702f) + -1.0f) + (_833 * 0.91636f)) + (_834 * 0.01345f)) * _749) + 1.0f));
    _864 = _758 / max(1e-05f, ((((((_832 * 0.02062f) + -1.0f) + (_833 * 0.10958f)) + (_834 * 0.8698f)) * _749) + 1.0f));
    _872 = ((max(max(_756, _757), _758) + min(min(_756, _757), _758)) * 0.5f) / max(1e-05f, ((max(max(_862, _863), _864) + min(min(_862, _863), _864)) * 0.5f));
    _2452 = (_872 * _862);
    _2453 = (_872 * _863);
    _2454 = (_872 * _864);
  } else {
    _877 = _530 * 0.5f;
    _878 = _531 * 0.5f;
    _879 = _textureSizeAndInvSize.x;
    _880 = _textureSizeAndInvSize.y;
    _883 = (_879 + -0.5f) * _530;
    _884 = (_880 + -0.5f) * _531;
    _885 = _530 * _331;
    _886 = _531 * _332;
    _887 = -0.0f - _885;
    _888 = -0.0f - _886;
    // [sem: _3__36__0__0__g_glareResult_sampleLod]
    _890 = __3__36__0__0__g_glareResult.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    if ((_349 * _349) > (_527 * 0.4f)) {
      _899 = _36 * 0.25f;
      _900 = (1.0f - _36) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _918 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_885 * _899) + TEXCOORD.x), _877), _883), min(max(((_886 * _899) + TEXCOORD.y), _878), _884)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _922 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_900 * _887) + TEXCOORD.x), _877), _883), min(max(((_900 * _888) + TEXCOORD.y), _878), _884)), 0.0f);
      _931 = (_36 + 1.0f) * 0.25f;
      _932 = (2.0f - _36) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _949 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_885 * _931) + TEXCOORD.x), _877), _883), min(max(((_886 * _931) + TEXCOORD.y), _878), _884)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _956 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_932 * _887) + TEXCOORD.x), _877), _883), min(max(((_932 * _888) + TEXCOORD.y), _878), _884)), 0.0f);
      _965 = (_36 + 2.0f) * 0.25f;
      _966 = (3.0f - _36) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _983 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_885 * _965) + TEXCOORD.x), _877), _883), min(max(((_886 * _965) + TEXCOORD.y), _878), _884)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _990 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_966 * _887) + TEXCOORD.x), _877), _883), min(max(((_966 * _888) + TEXCOORD.y), _878), _884)), 0.0f);
      _999 = (_36 + 3.0f) * 0.25f;
      _1000 = (4.0f - _36) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1017 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_885 * _999) + TEXCOORD.x), _877), _883), min(max(((_886 * _999) + TEXCOORD.y), _878), _884)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1024 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_1000 * _887) + TEXCOORD.x), _877), _883), min(max(((_1000 * _888) + TEXCOORD.y), _878), _884)), 0.0f);
      _2144 = ((((((((_922.x + _918.x) + _949.x) + _956.x) + _983.x) + _990.x) + _1017.x) + _1024.x) * 0.125f);
      _2145 = ((((((((_922.y + _918.y) + _949.y) + _956.y) + _983.y) + _990.y) + _1017.y) + _1024.y) * 0.125f);
      _2146 = ((((((((_922.z + _918.z) + _949.z) + _956.z) + _983.z) + _990.z) + _1017.z) + _1024.z) * 0.125f);
    } else {
      _1037 = (uint)(_879 * TEXCOORD.x);
      _1038 = (uint)(_880 * TEXCOORD.y);
      _1040 = __3__36__0__0__g_velocity.Load(int3(_1037, _1038, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1043 = _1040.x * _29;
      _1045 = (_880 / _879) * _29;
      _1048 = _backgroundBlurParam1.w;
      _1049 = (uint)(_1048);
      _1051 = ((_1049 & 1) == 0);
      if (!_1051) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1060 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1037)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1038)))) * 0.5f))), 0));
        _1065 = (_1060.x + _1043);
        _1066 = _1060.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1065 = _1043;
        _1066 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1067 = _1066 - (_1045 * _1040.y);
      _1069 = ((_1049 & 2) == 0);
      if (!_1069) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1078 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1037)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1038)))) * 0.25f))), 0));
        _1084 = (_1078.x + _1065);
        _1085 = (_1078.y + _1067);
      } else {
        _1084 = _1065;
        _1085 = _1067;
      }
      _1087 = _temporalReprojectionParams.w;
      _1088 = _temporalReprojectionParams.x;
      _1090 = -0.0f - max(_1088, _1087);
      _1093 = (_1084 * _1090) + _1084;
      _1094 = (_1085 * _1090) + _1085;
      _1098 = sqrt((_1093 * _1093) + (_1094 * _1094));
      _1099 = abs(_1094);
      _1100 = abs(_1093);
      _1103 = min(_1100, _1099) / max(_1100, _1099);
      _1104 = _1103 * _1103;
      _1109 = ((((_1104 * 0.0872929f) + -0.301895f) * _1104) + 1.0f) * _1103;
      _1112 = select((_1099 > _1100), (1.5707964f - _1109), _1109);
      _1115 = select((_1093 < 0.0f), (3.1415927f - _1112), _1112);
      _1118 = select((_1094 < 0.0f), (-0.0f - _1115), _1115);
      _1121 = or(isnan(_1098), isnan(_1118));
      _1123 = select(_1121, 0.0f, _1118);
      _1127 = min((_879 * 0.00026041668f), (_880 * 0.00046296295f)) * 0.04f;
      _1128 = min(select(_1121, 0.0f, _1098), _1127);
      _1131 = cos(_1123) * _1128;
      _1132 = sin(_1123) * _1128;
      _1141 = 4.0f / _347;
      _1143 = _36 * 0.25f;
      _1144 = (1.0f - _36) * 0.25f;
      _1155 = min(max(((_885 * _1143) + TEXCOORD.x), _877), _883);
      _1156 = min(max(((_886 * _1143) + TEXCOORD.y), _878), _884);
      _1159 = min(max(((_1144 * _887) + TEXCOORD.x), _877), _883);
      _1160 = min(max(((_1144 * _888) + TEXCOORD.y), _878), _884);
      _1163 = (uint)(_1155 * _879);
      _1164 = (uint)(_1156 * _880);
      _1165 = __3__36__0__0__g_velocity.Load(int3(_1163, _1164, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1168 = _1165.x * _29;
      if (!_1051) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1178 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1163)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1164)))) * 0.5f))), 0));
        _1183 = (_1178.x + _1168);
        _1184 = _1178.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1183 = _1168;
        _1184 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1185 = _1184 - (_1045 * _1165.y);
      if (!_1069) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1194 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1163)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1164)))) * 0.25f))), 0));
        _1200 = (_1194.x + _1183);
        _1201 = (_1194.y + _1185);
      } else {
        _1200 = _1183;
        _1201 = _1185;
      }
      _1204 = (_1200 * _1090) + _1200;
      _1205 = (_1201 * _1090) + _1201;
      _1209 = sqrt((_1205 * _1205) + (_1204 * _1204));
      _1210 = abs(_1205);
      _1211 = abs(_1204);
      _1214 = min(_1211, _1210) / max(_1211, _1210);
      _1215 = _1214 * _1214;
      _1220 = ((((_1215 * 0.0872929f) + -0.301895f) * _1215) + 1.0f) * _1214;
      _1223 = select((_1210 > _1211), (1.5707964f - _1220), _1220);
      _1226 = select((_1204 < 0.0f), (3.1415927f - _1223), _1223);
      _1229 = select((_1205 < 0.0f), (-0.0f - _1226), _1226);
      _1232 = or(isnan(_1209), isnan(_1229));
      _1234 = select(_1232, 0.0f, _1229);
      _1235 = min(select(_1232, 0.0f, _1209), _1127);
      _1238 = cos(_1234) * _1235;
      _1239 = sin(_1234) * _1235;
      _1245 = min((sqrt((_1238 * _1238) + (_1239 * _1239)) * _54), _30);
      _1251 = _nearFarProj.x;
      _1253 = _1251 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1155, _1156), 0.0f))).x));
      _1255 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1155, _1156), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1259 = _1253 - _352;
      _1264 = _1141 * max(0.0f, (min((sqrt((_1131 * _1131) + (_1132 * _1132)) * _54), _30) + -1.0f));
      _1267 = max((_36 + -1.0f), 0.0f);
      _1270 = saturate(_1264 - _1267);  // [sem: expr_sat]
      _1275 = (uint)(_1159 * _879);
      _1276 = (uint)(_1160 * _880);
      _1277 = __3__36__0__0__g_velocity.Load(int3(_1275, _1276, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1280 = _1277.x * _29;
      if (!_1051) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1290 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1275)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1276)))) * 0.5f))), 0));
        _1295 = (_1290.x + _1280);
        _1296 = _1290.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1295 = _1280;
        _1296 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1297 = _1296 - (_1045 * _1277.y);
      if (!_1069) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1306 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1275)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1276)))) * 0.25f))), 0));
        _1312 = (_1306.x + _1295);
        _1313 = (_1306.y + _1297);
      } else {
        _1312 = _1295;
        _1313 = _1297;
      }
      _1316 = (_1312 * _1090) + _1312;
      _1317 = (_1313 * _1090) + _1313;
      _1321 = sqrt((_1317 * _1317) + (_1316 * _1316));
      _1322 = abs(_1317);
      _1323 = abs(_1316);
      _1326 = min(_1323, _1322) / max(_1323, _1322);
      _1327 = _1326 * _1326;
      _1332 = ((((_1327 * 0.0872929f) + -0.301895f) * _1327) + 1.0f) * _1326;
      _1335 = select((_1322 > _1323), (1.5707964f - _1332), _1332);
      _1338 = select((_1316 < 0.0f), (3.1415927f - _1335), _1335);
      _1341 = select((_1317 < 0.0f), (-0.0f - _1338), _1338);
      _1344 = or(isnan(_1321), isnan(_1341));
      _1346 = select(_1344, 0.0f, _1341);
      _1347 = min(select(_1344, 0.0f, _1321), _1127);
      _1350 = cos(_1346) * _1347;
      _1351 = sin(_1346) * _1347;
      _1357 = min((sqrt((_1350 * _1350) + (_1351 * _1351)) * _54), _30);
      _1361 = _1251 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1159, _1160), 0.0f))).x));
      _1362 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1159, _1160), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1366 = _1361 - _352;
      _1374 = dot(float2(saturate(_1366 + 0.5f), saturate(0.5f - _1366)), float2(_1270, saturate((_1357 * _1141) - _1267)));
      _1375 = (_1253 > _1361);
      _1376 = (_1357 > _1245);
      _1378 = select(and(_1376, _1375), _1374, dot(float2(saturate(_1259 + 0.5f), saturate(0.5f - _1259)), float2(_1270, saturate((_1245 * _1141) - _1267))));
      _1380 = select(or(_1376, _1375), _1374, _1378);
      _1387 = _36 + 1.0f;
      _1389 = _1387 * 0.25f;
      _1390 = (2.0f - _36) * 0.25f;
      _1401 = min(max(((_885 * _1389) + TEXCOORD.x), _877), _883);
      _1402 = min(max(((_886 * _1389) + TEXCOORD.y), _878), _884);
      _1405 = min(max(((_1390 * _887) + TEXCOORD.x), _877), _883);
      _1406 = min(max(((_1390 * _888) + TEXCOORD.y), _878), _884);
      _1409 = (uint)(_1401 * _879);
      _1410 = (uint)(_1402 * _880);
      _1411 = __3__36__0__0__g_velocity.Load(int3(_1409, _1410, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1414 = _1411.x * _29;
      if (!_1051) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1424 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1409)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1410)))) * 0.5f))), 0));
        _1429 = (_1424.x + _1414);
        _1430 = _1424.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1429 = _1414;
        _1430 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1431 = _1430 - (_1045 * _1411.y);
      if (!_1069) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1440 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1409)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1410)))) * 0.25f))), 0));
        _1446 = (_1440.x + _1429);
        _1447 = (_1440.y + _1431);
      } else {
        _1446 = _1429;
        _1447 = _1431;
      }
      _1450 = (_1446 * _1090) + _1446;
      _1451 = (_1447 * _1090) + _1447;
      _1455 = sqrt((_1451 * _1451) + (_1450 * _1450));
      _1456 = abs(_1451);
      _1457 = abs(_1450);
      _1460 = min(_1457, _1456) / max(_1457, _1456);
      _1461 = _1460 * _1460;
      _1466 = ((((_1461 * 0.0872929f) + -0.301895f) * _1461) + 1.0f) * _1460;
      _1469 = select((_1456 > _1457), (1.5707964f - _1466), _1466);
      _1472 = select((_1450 < 0.0f), (3.1415927f - _1469), _1469);
      _1475 = select((_1451 < 0.0f), (-0.0f - _1472), _1472);
      _1478 = or(isnan(_1455), isnan(_1475));
      _1480 = select(_1478, 0.0f, _1475);
      _1481 = min(select(_1478, 0.0f, _1455), _1127);
      _1484 = cos(_1480) * _1481;
      _1485 = sin(_1480) * _1481;
      _1491 = min((sqrt((_1484 * _1484) + (_1485 * _1485)) * _54), _30);
      _1495 = _1251 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1401, _1402), 0.0f))).x));
      _1496 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1401, _1402), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1500 = _1495 - _352;
      _1506 = max(_36, 0.0f);
      _1509 = saturate(_1264 - _1506);  // [sem: expr_sat]
      _1514 = (uint)(_1405 * _879);
      _1515 = (uint)(_1406 * _880);
      _1516 = __3__36__0__0__g_velocity.Load(int3(_1514, _1515, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1519 = _1516.x * _29;
      if (!_1051) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1529 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1514)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1515)))) * 0.5f))), 0));
        _1534 = (_1529.x + _1519);
        _1535 = _1529.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1534 = _1519;
        _1535 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1536 = _1535 - (_1045 * _1516.y);
      if (!_1069) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1545 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1514)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1515)))) * 0.25f))), 0));
        _1551 = (_1545.x + _1534);
        _1552 = (_1545.y + _1536);
      } else {
        _1551 = _1534;
        _1552 = _1536;
      }
      _1555 = (_1551 * _1090) + _1551;
      _1556 = (_1552 * _1090) + _1552;
      _1560 = sqrt((_1556 * _1556) + (_1555 * _1555));
      _1561 = abs(_1556);
      _1562 = abs(_1555);
      _1565 = min(_1562, _1561) / max(_1562, _1561);
      _1566 = _1565 * _1565;
      _1571 = ((((_1566 * 0.0872929f) + -0.301895f) * _1566) + 1.0f) * _1565;
      _1574 = select((_1561 > _1562), (1.5707964f - _1571), _1571);
      _1577 = select((_1555 < 0.0f), (3.1415927f - _1574), _1574);
      _1580 = select((_1556 < 0.0f), (-0.0f - _1577), _1577);
      _1583 = or(isnan(_1560), isnan(_1580));
      _1585 = select(_1583, 0.0f, _1580);
      _1586 = min(select(_1583, 0.0f, _1560), _1127);
      _1589 = cos(_1585) * _1586;
      _1590 = sin(_1585) * _1586;
      _1596 = min((sqrt((_1589 * _1589) + (_1590 * _1590)) * _54), _30);
      _1600 = _1251 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1405, _1406), 0.0f))).x));
      _1601 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1405, _1406), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1605 = _1600 - _352;
      _1613 = dot(float2(saturate(_1605 + 0.5f), saturate(0.5f - _1605)), float2(_1509, saturate((_1596 * _1141) - _1506)));
      _1614 = (_1495 > _1600);
      _1615 = (_1596 > _1491);
      _1617 = select(and(_1615, _1614), _1613, dot(float2(saturate(_1500 + 0.5f), saturate(0.5f - _1500)), float2(_1509, saturate((_1491 * _1141) - _1506))));
      _1619 = select(or(_1615, _1614), _1613, _1617);
      _1626 = _36 + 2.0f;
      _1628 = _1626 * 0.25f;
      _1629 = (3.0f - _36) * 0.25f;
      _1640 = min(max(((_885 * _1628) + TEXCOORD.x), _877), _883);
      _1641 = min(max(((_886 * _1628) + TEXCOORD.y), _878), _884);
      _1644 = min(max(((_1629 * _887) + TEXCOORD.x), _877), _883);
      _1645 = min(max(((_1629 * _888) + TEXCOORD.y), _878), _884);
      _1648 = (uint)(_1640 * _879);
      _1649 = (uint)(_1641 * _880);
      _1650 = __3__36__0__0__g_velocity.Load(int3(_1648, _1649, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1653 = _1650.x * _29;
      if (!_1051) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1663 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1648)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1649)))) * 0.5f))), 0));
        _1668 = (_1663.x + _1653);
        _1669 = _1663.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1668 = _1653;
        _1669 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1670 = _1669 - (_1045 * _1650.y);
      if (!_1069) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1679 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1648)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1649)))) * 0.25f))), 0));
        _1685 = (_1679.x + _1668);
        _1686 = (_1679.y + _1670);
      } else {
        _1685 = _1668;
        _1686 = _1670;
      }
      _1689 = (_1685 * _1090) + _1685;
      _1690 = (_1686 * _1090) + _1686;
      _1694 = sqrt((_1690 * _1690) + (_1689 * _1689));
      _1695 = abs(_1690);
      _1696 = abs(_1689);
      _1699 = min(_1696, _1695) / max(_1696, _1695);
      _1700 = _1699 * _1699;
      _1705 = ((((_1700 * 0.0872929f) + -0.301895f) * _1700) + 1.0f) * _1699;
      _1708 = select((_1695 > _1696), (1.5707964f - _1705), _1705);
      _1711 = select((_1689 < 0.0f), (3.1415927f - _1708), _1708);
      _1714 = select((_1690 < 0.0f), (-0.0f - _1711), _1711);
      _1717 = or(isnan(_1694), isnan(_1714));
      _1719 = select(_1717, 0.0f, _1714);
      _1720 = min(select(_1717, 0.0f, _1694), _1127);
      _1723 = cos(_1719) * _1720;
      _1724 = sin(_1719) * _1720;
      _1730 = min((sqrt((_1723 * _1723) + (_1724 * _1724)) * _54), _30);
      _1734 = _1251 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1640, _1641), 0.0f))).x));
      _1735 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1640, _1641), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1739 = _1734 - _352;
      _1745 = max(_1387, 0.0f);
      _1748 = saturate(_1264 - _1745);  // [sem: expr_sat]
      _1753 = (uint)(_1644 * _879);
      _1754 = (uint)(_1645 * _880);
      _1755 = __3__36__0__0__g_velocity.Load(int3(_1753, _1754, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1758 = _1755.x * _29;
      if (!_1051) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1768 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1753)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1754)))) * 0.5f))), 0));
        _1773 = (_1768.x + _1758);
        _1774 = _1768.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1773 = _1758;
        _1774 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1775 = _1774 - (_1045 * _1755.y);
      if (!_1069) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1784 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1753)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1754)))) * 0.25f))), 0));
        _1790 = (_1784.x + _1773);
        _1791 = (_1784.y + _1775);
      } else {
        _1790 = _1773;
        _1791 = _1775;
      }
      _1794 = (_1790 * _1090) + _1790;
      _1795 = (_1791 * _1090) + _1791;
      _1799 = sqrt((_1795 * _1795) + (_1794 * _1794));
      _1800 = abs(_1795);
      _1801 = abs(_1794);
      _1804 = min(_1801, _1800) / max(_1801, _1800);
      _1805 = _1804 * _1804;
      _1810 = ((((_1805 * 0.0872929f) + -0.301895f) * _1805) + 1.0f) * _1804;
      _1813 = select((_1800 > _1801), (1.5707964f - _1810), _1810);
      _1816 = select((_1794 < 0.0f), (3.1415927f - _1813), _1813);
      _1819 = select((_1795 < 0.0f), (-0.0f - _1816), _1816);
      _1822 = or(isnan(_1799), isnan(_1819));
      _1824 = select(_1822, 0.0f, _1819);
      _1825 = min(select(_1822, 0.0f, _1799), _1127);
      _1828 = cos(_1824) * _1825;
      _1829 = sin(_1824) * _1825;
      _1835 = min((sqrt((_1828 * _1828) + (_1829 * _1829)) * _54), _30);
      _1839 = _1251 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1644, _1645), 0.0f))).x));
      _1840 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1644, _1645), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1844 = _1839 - _352;
      _1852 = dot(float2(saturate(_1844 + 0.5f), saturate(0.5f - _1844)), float2(_1748, saturate((_1835 * _1141) - _1745)));
      _1853 = (_1734 > _1839);
      _1854 = (_1835 > _1730);
      _1856 = select(and(_1854, _1853), _1852, dot(float2(saturate(_1739 + 0.5f), saturate(0.5f - _1739)), float2(_1748, saturate((_1730 * _1141) - _1745))));
      _1858 = select(or(_1854, _1853), _1852, _1856);
      _1867 = (_36 + 3.0f) * 0.25f;
      _1868 = (4.0f - _36) * 0.25f;
      _1879 = min(max(((_885 * _1867) + TEXCOORD.x), _877), _883);
      _1880 = min(max(((_886 * _1867) + TEXCOORD.y), _878), _884);
      _1883 = min(max(((_1868 * _887) + TEXCOORD.x), _877), _883);
      _1884 = min(max(((_1868 * _888) + TEXCOORD.y), _878), _884);
      _1887 = (uint)(_1879 * _879);
      _1888 = (uint)(_1880 * _880);
      _1889 = __3__36__0__0__g_velocity.Load(int3(_1887, _1888, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1892 = _1889.x * _29;
      if (!_1051) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1902 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1887)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1888)))) * 0.5f))), 0));
        _1907 = (_1902.x + _1892);
        _1908 = _1902.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1907 = _1892;
        _1908 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1909 = _1908 - (_1045 * _1889.y);
      if (!_1069) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1918 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1887)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1888)))) * 0.25f))), 0));
        _1924 = (_1918.x + _1907);
        _1925 = (_1918.y + _1909);
      } else {
        _1924 = _1907;
        _1925 = _1909;
      }
      _1928 = (_1924 * _1090) + _1924;
      _1929 = (_1925 * _1090) + _1925;
      _1933 = sqrt((_1929 * _1929) + (_1928 * _1928));
      _1934 = abs(_1929);
      _1935 = abs(_1928);
      _1938 = min(_1935, _1934) / max(_1935, _1934);
      _1939 = _1938 * _1938;
      _1944 = ((((_1939 * 0.0872929f) + -0.301895f) * _1939) + 1.0f) * _1938;
      _1947 = select((_1934 > _1935), (1.5707964f - _1944), _1944);
      _1950 = select((_1928 < 0.0f), (3.1415927f - _1947), _1947);
      _1953 = select((_1929 < 0.0f), (-0.0f - _1950), _1950);
      _1956 = or(isnan(_1933), isnan(_1953));
      _1958 = select(_1956, 0.0f, _1953);
      _1959 = min(select(_1956, 0.0f, _1933), _1127);
      _1962 = cos(_1958) * _1959;
      _1963 = sin(_1958) * _1959;
      _1969 = min((sqrt((_1962 * _1962) + (_1963 * _1963)) * _54), _30);
      _1973 = _1251 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1879, _1880), 0.0f))).x));
      _1974 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1879, _1880), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1978 = _1973 - _352;
      _1984 = max(_1626, 0.0f);
      _1987 = saturate(_1264 - _1984);  // [sem: expr_sat]
      _1992 = (uint)(_1883 * _879);
      _1993 = (uint)(_1884 * _880);
      _1994 = __3__36__0__0__g_velocity.Load(int3(_1992, _1993, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1997 = _1994.x * _29;
      if (!_1051) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _2007 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1992)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1993)))) * 0.5f))), 0));
        _2012 = (_2007.x + _1997);
        _2013 = _2007.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _2012 = _1997;
        _2013 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _2014 = _2013 - (_1045 * _1994.y);
      if (!_1069) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _2023 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1992)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1993)))) * 0.25f))), 0));
        _2029 = (_2023.x + _2012);
        _2030 = (_2023.y + _2014);
      } else {
        _2029 = _2012;
        _2030 = _2014;
      }
      _2033 = (_2029 * _1090) + _2029;
      _2034 = (_2030 * _1090) + _2030;
      _2038 = sqrt((_2034 * _2034) + (_2033 * _2033));
      _2039 = abs(_2034);
      _2040 = abs(_2033);
      _2043 = min(_2040, _2039) / max(_2040, _2039);
      _2044 = _2043 * _2043;
      _2049 = ((((_2044 * 0.0872929f) + -0.301895f) * _2044) + 1.0f) * _2043;
      _2052 = select((_2039 > _2040), (1.5707964f - _2049), _2049);
      _2055 = select((_2033 < 0.0f), (3.1415927f - _2052), _2052);
      _2058 = select((_2034 < 0.0f), (-0.0f - _2055), _2055);
      _2061 = or(isnan(_2038), isnan(_2058));
      _2063 = select(_2061, 0.0f, _2058);
      _2064 = min(select(_2061, 0.0f, _2038), _1127);
      _2067 = cos(_2063) * _2064;
      _2068 = sin(_2063) * _2064;
      _2074 = min((sqrt((_2067 * _2067) + (_2068 * _2068)) * _54), _30);
      _2078 = _1251 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1883, _1884), 0.0f))).x));
      _2079 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1883, _1884), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _2083 = _2078 - _352;
      _2091 = dot(float2(saturate(_2083 + 0.5f), saturate(0.5f - _2083)), float2(_1987, saturate((_2074 * _1141) - _1984)));
      _2092 = (_1973 > _2078);
      _2093 = (_2074 > _1969);
      _2095 = select(and(_2093, _2092), _2091, dot(float2(saturate(_1978 + 0.5f), saturate(0.5f - _1978)), float2(_1987, saturate((_1969 * _1141) - _1984))));
      _2097 = select(or(_2093, _2092), _2091, _2095);
      _2136 = 1.0f - ((((((((_1380 + _1378) + _1617) + _1619) + _1856) + _1858) + _2095) + _2097) * 0.125f);
      _2144 = ((_2136 * _523) + (((((((((_1380 * _1362.x) + (_1378 * _1255.x)) + (_1617 * _1496.x)) + (_1619 * _1601.x)) + (_1856 * _1735.x)) + (_1858 * _1840.x)) + (_2095 * _1974.x)) + (_2097 * _2079.x)) * 0.125f));
      _2145 = ((_2136 * _524) + (((((((((_1380 * _1362.y) + (_1378 * _1255.y)) + (_1617 * _1496.y)) + (_1619 * _1601.y)) + (_1856 * _1735.y)) + (_1858 * _1840.y)) + (_2095 * _1974.y)) + (_2097 * _2079.y)) * 0.125f));
      _2146 = ((_2136 * _525) + (((((((((_1380 * _1362.z) + (_1378 * _1255.z)) + (_1617 * _1496.z)) + (_1619 * _1601.z)) + (_1856 * _1735.z)) + (_1858 * _1840.z)) + (_2095 * _1974.z)) + (_2097 * _2079.z)) * 0.125f));
    }
    _2147 = _297 * 2.0f;
    _2148 = _298 * 2.0f;
    _2154 = saturate(sqrt((_2147 * _2147) + (_2148 * _2148)) * 25.0f);  // [sem: expr_sat]
    // RenoDX: >>> [Patch: BloomExposureDecodeMatch] [Version: 1.16.00]
    // Description: High-motion branch counterpart of the bloom decode fix. The glare/bloom buffer is
    //              stored pre-multiplied by the exposure value used when it was encoded, and this
    //              pass divides that factor back out. The native path always divides by the instantaneous
    //              exposure (_exposure0.x); when the RenoDX improved auto-exposure path is active the
    //              encode side uses the slow/filtered exposure, so the native divisor leaves a
    //              mismatched scale and bloom pumps as the exposure adapts. This block selects the
    //              matching slow-filtered exposure (_exposure4.z, floored to avoid a divide by zero)
    //              when the improved auto-exposure path is enabled and otherwise keeps the native
    //              _exposure0.x divisor.
    //              Specular-glare build: the compiler folded the native specular-glare addend
    //              (_218/_219/_220, the blurred g_SpecularGlareSource sum) into the same divide as the
    //              bloom sample _890, so the bloom sample is decoded into its own locals here, scaled
    //              by the BloomStrength block, and recombined with the untouched native specular
    //              addend in the block after it.
    float _bloomDecodeExp2 = (IMPROVED_AUTO_EXPOSURE >= 1) ? max(_exposure4.z, 0.001f) : _exposure0.x;
    float _rndx_bloom2x = _890.x / _bloomDecodeExp2;  // [sem: _3__36__0__0__g_glareResult_sampleLod_derived]
    float _rndx_bloom2y = _890.y / _bloomDecodeExp2;  // [sem: _3__36__0__0__g_glareResult_sampleLod_derived]
    float _rndx_bloom2z = _890.z / _bloomDecodeExp2;  // [sem: _3__36__0__0__g_glareResult_sampleLod_derived]
    // RenoDX: <<< [Patch: BloomExposureDecodeMatch]

    // RenoDX: >>> [Patch: BloomStrength] [Version: 1.16.00]
    // Description: High-motion branch counterpart of the bloom intensity control. Scales the decoded
    //              bloom/glare contribution before it is mixed into the scene colour. The scale is
    //              1.0 at the default setting, reproducing the native bloom amount exactly, and 0.0
    //              removes bloom entirely.
    {
      float _bloomScale2 = BLOOM_STRENGTH;
      _rndx_bloom2x *= _bloomScale2;
      _rndx_bloom2y *= _bloomScale2;
      _rndx_bloom2z *= _bloomScale2;
    }
    // RenoDX: <<< [Patch: BloomStrength]

    // RenoDX: >>> [Patch: BloomExposureDecodeMatch] [Version: 1.16.00]
    // Description: Specular-glare build recombination (see the decode block above). The decoded and
    //              scaled bloom addend is added to the native specular-glare addend, which keeps its
    //              own instantaneous _exposure0.x divide because RenoDX does not change how the
    //              specular glare source is encoded. With the improved auto-exposure path off and
    //              bloom strength at 1.0 the folded native expression is used bit for bit.
    if ((IMPROVED_AUTO_EXPOSURE >= 1) || (BLOOM_STRENGTH != 1.0f)) {
      _2162 = (_220 / _534) + _rndx_bloom2z;
      _2165 = (_219 / _534) + _rndx_bloom2y;
      _2168 = (_218 / _534) + _rndx_bloom2x;
    } else {
      _2162 = (_220 + _890.z) / _534;
      _2165 = (_219 + _890.y) / _534;
      _2168 = (_218 + _890.x) / _534;
    }
    // RenoDX: <<< [Patch: BloomExposureDecodeMatch]
    _2173 = ((((_2154 * (_2144 - _523)) + _523) + (_2168 * 0.61312f)) + (_2165 * 0.33951f)) + (_2162 * 0.04737f);
    _2180 = ((((_2154 * (_2145 - _524)) + _524) + (_2168 * 0.0702f)) + (_2165 * 0.91636f)) + (_2162 * 0.01345f);
    _2187 = ((((_2154 * (_2146 - _525)) + _525) + (_2168 * 0.02062f)) + (_2165 * 0.10958f)) + (_2162 * 0.8698f);
    _2189 = _colorCorrectionColor.w;
    _2192 = (float)((uint)((uint)(((uint)((uint)(_2189)) >> 16) & 255)));
    _2195 = (float)((uint)((uint)(((uint)((uint)(_2189)) >> 8) & 255)));
    _2197 = (float)((uint)((uint)(_2189 & 255)));
    _2228 = _2173 / max(1e-05f, select(((_2192 * 0.003921569f) < 0.04045f), (_2192 * 0.000303527f), exp2(log2((_2192 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _2229 = _2180 / max(1e-05f, select(((_2195 * 0.003921569f) < 0.04045f), (_2195 * 0.000303527f), exp2(log2((_2195 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _2230 = _2187 / max(1e-05f, select(((_2197 * 0.003921569f) < 0.04045f), (_2197 * 0.000303527f), exp2(log2((_2197 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _2232 = _autoWhiteBalanceColor.x;
    _2233 = _autoWhiteBalanceColor.y;
    _2234 = _autoWhiteBalanceColor.z;
    _2242 = _colorCorrectionIntensity.w;
    _2249 = (_2242 * ((_2173 / max(1e-05f, _2232)) - _2228)) + _2228;
    _2250 = (_2242 * ((_2180 / max(1e-05f, _2233)) - _2229)) + _2229;
    _2251 = (_2242 * ((_2187 / max(1e-05f, _2234)) - _2230)) + _2230;
    _2253 = _adaptationTintColor.x;
    _2254 = _adaptationTintColor.y;
    _2255 = _adaptationTintColor.z;
    _2277 = select((_2253 <= 0.0031308f), (_2253 * 12.92f), (((pow(_2253, 0.41666666f)) * 1.055f) + -0.055f));
    _2278 = select((_2254 <= 0.0031308f), (_2254 * 12.92f), (((pow(_2254, 0.41666666f)) * 1.055f) + -0.055f));
    _2279 = select((_2255 <= 0.0031308f), (_2255 * 12.92f), (((pow(_2255, 0.41666666f)) * 1.055f) + -0.055f));
    _2292 = ((_2278 * 0.33951f) + (_2277 * 0.61312f)) + (_2279 * 0.04737f);
    _2293 = ((_2278 * 0.91636f) + (_2277 * 0.0702f)) + (_2279 * 0.01345f);
    _2294 = ((_2278 * 0.10958f) + (_2277 * 0.02062f)) + (_2279 * 0.8698f);
    _2299 = max(dot(float3(_2292, _2293, _2294), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _2300 = (_2292 * _2249) / _2299;
    _2301 = (_2293 * _2250) / _2299;
    _2302 = (_2294 * _2251) / _2299;
    _2303 = _adaptationTintColor.w;
    _2304 = saturate(_2303);  // [sem: _2303_sat]
    _2305 = dot(float3(_2249, _2250, _2251), float3(0.212671f, 0.71516f, 0.072169f));
    _2310 = max(dot(float3(_2300, _2301, _2302), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _2324 = _renderParam.y;
    _2331 = -0.0f - min(0.0f, (-0.0f - (_2249 + ((((_2305 * _2300) / _2310) - _2249) * _2304))));
    _2332 = -0.0f - min(0.0f, (-0.0f - (_2250 + ((((_2305 * _2301) / _2310) - _2250) * _2304))));
    _2333 = -0.0f - min(0.0f, (-0.0f - (_2251 + ((((_2305 * _2302) / _2310) - _2251) * _2304))));
    _2341 = _time.w;
    _2355 = min(max((9000.0f - (5000.0f / (exp2(exp2(log2(abs((_2341 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f))), 1000.0f), 40000.0f) * 0.01f;
    if (!(_2355 <= 66.0f)) {
      _2363 = log2(_2355 + -60.0f);
      _2372 = (exp2(_2363 * -0.075514846f) * 1.1298909f);
      _2373 = saturate(exp2(_2363 * -0.13320476f) * 1.2929362f);  // [sem: expr_sat]
    } else {
      _2372 = ((log2(_2355) * 0.27038395f) + -0.6318414f);
      _2373 = 1.0f;  // [sem: expr_sat]
    }
    _2374 = saturate(_2372);  // [sem: _2372_sat]
    if (!(_2355 >= 66.0f)) {
      if (!(_2355 <= 19.0f)) {
        _2385 = saturate((log2(_2355 + -10.0f) * 0.37652227f) + -1.1962541f);  // [sem: expr_sat]
      } else {
        _2385 = 0.0f;  // [sem: expr_sat]
      }
    } else {
      _2385 = 1.0f;  // [sem: expr_sat]
    }
    _2407 = select((_2373 < 0.04045f), (_2373 * 0.07739938f), exp2(log2((_2373 + 0.055f) * 0.94786733f) * 2.4f));
    _2408 = select((_2374 < 0.04045f), (_2374 * 0.07739938f), exp2(log2((_2374 + 0.055f) * 0.94786733f) * 2.4f));
    _2409 = select((_2385 < 0.04045f), (_2385 * 0.07739938f), exp2(log2((_2385 + 0.055f) * 0.94786733f) * 2.4f));
    _2437 = _2331 / max(1e-05f, ((((((_2407 * 0.61312f) + -1.0f) + (_2408 * 0.33951f)) + (_2409 * 0.04737f)) * _2324) + 1.0f));
    _2438 = _2332 / max(1e-05f, ((((((_2407 * 0.0702f) + -1.0f) + (_2408 * 0.91636f)) + (_2409 * 0.01345f)) * _2324) + 1.0f));
    _2439 = _2333 / max(1e-05f, ((((((_2407 * 0.02062f) + -1.0f) + (_2408 * 0.10958f)) + (_2409 * 0.8698f)) * _2324) + 1.0f));
    _2447 = ((max(max(_2331, _2332), _2333) + min(min(_2331, _2332), _2333)) * 0.5f) / max(1e-05f, ((max(max(_2437, _2438), _2439) + min(min(_2437, _2438), _2439)) * 0.5f));
    _2452 = (_2447 * _2437);
    _2453 = (_2447 * _2438);
    _2454 = (_2447 * _2439);
  }
  SV_Target.x = _2452;
  SV_Target.y = _2453;
  SV_Target.z = _2454;
  SV_Target.w = _526;
  return SV_Target;
}
