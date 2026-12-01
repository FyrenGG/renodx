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
  float _809;
  float _810;
  float _822;
  float _1077;
  float _1078;
  float _1096;
  float _1097;
  float _1195;
  float _1196;
  float _1212;
  float _1213;
  float _1307;
  float _1308;
  float _1324;
  float _1325;
  float _1441;
  float _1442;
  float _1458;
  float _1459;
  float _1546;
  float _1547;
  float _1563;
  float _1564;
  float _1680;
  float _1681;
  float _1697;
  float _1698;
  float _1785;
  float _1786;
  float _1802;
  float _1803;
  float _1919;
  float _1920;
  float _1936;
  float _1937;
  float _2024;
  float _2025;
  float _2041;
  float _2042;
  float _2156;
  float _2157;
  float _2158;
  float _2396;
  float _2397;
  float _2409;
  float _2476;
  float _2477;
  float _2478;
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
  float _668;
  float _676;
  float _686;
  float _687;
  float _688;
  float _690;
  float _691;
  float _692;
  float _714;
  float _715;
  float _716;
  float _729;
  float _730;
  float _731;
  float _736;
  float _737;
  float _738;
  float _739;
  float _740;
  float _741;
  float _742;
  float _747;
  float _761;
  float _768;
  float _769;
  float _770;
  float _778;
  float _792;
  float _800;
  float _811;
  float _844;
  float _845;
  float _846;
  float _874;
  float _875;
  float _876;
  float _884;
  float _889;
  float _890;
  float _891;
  float _892;
  float _895;
  float _896;
  float _897;
  float _898;
  float _899;
  float _900;
  float4 _902;
  float _911;
  float _912;
  float4 _930;
  float4 _934;
  float _943;
  float _944;
  float4 _961;
  float4 _968;
  float _977;
  float _978;
  float4 _995;
  float4 _1002;
  float _1011;
  float _1012;
  float4 _1029;
  float4 _1036;
  uint _1049;
  uint _1050;
  float2 _1052;
  float _1055;
  float _1057;
  float _1060;
  uint _1061;
  bool _1063;
  float4 _1072;
  float _1079;
  bool _1081;
  float4 _1090;
  float _1099;
  float _1100;
  float _1102;
  float _1105;
  float _1106;
  float _1110;
  float _1111;
  float _1112;
  float _1115;
  float _1116;
  float _1121;
  float _1124;
  float _1127;
  float _1130;
  bool _1133;
  float _1135;
  float _1139;
  float _1140;
  float _1143;
  float _1144;
  float _1153;
  float _1155;
  float _1156;
  float _1167;
  float _1168;
  float _1171;
  float _1172;
  uint _1175;
  uint _1176;
  float2 _1177;
  float _1180;
  float4 _1190;
  float _1197;
  float4 _1206;
  float _1216;
  float _1217;
  float _1221;
  float _1222;
  float _1223;
  float _1226;
  float _1227;
  float _1232;
  float _1235;
  float _1238;
  float _1241;
  bool _1244;
  float _1246;
  float _1247;
  float _1250;
  float _1251;
  float _1257;
  float _1263;
  float _1265;
  float4 _1267;
  float _1271;
  float _1276;
  float _1279;
  float _1282;
  uint _1287;
  uint _1288;
  float2 _1289;
  float _1292;
  float4 _1302;
  float _1309;
  float4 _1318;
  float _1328;
  float _1329;
  float _1333;
  float _1334;
  float _1335;
  float _1338;
  float _1339;
  float _1344;
  float _1347;
  float _1350;
  float _1353;
  bool _1356;
  float _1358;
  float _1359;
  float _1362;
  float _1363;
  float _1369;
  float _1373;
  float4 _1374;
  float _1378;
  float _1386;
  bool _1387;
  bool _1388;
  float _1390;
  float _1392;
  float _1399;
  float _1401;
  float _1402;
  float _1413;
  float _1414;
  float _1417;
  float _1418;
  uint _1421;
  uint _1422;
  float2 _1423;
  float _1426;
  float4 _1436;
  float _1443;
  float4 _1452;
  float _1462;
  float _1463;
  float _1467;
  float _1468;
  float _1469;
  float _1472;
  float _1473;
  float _1478;
  float _1481;
  float _1484;
  float _1487;
  bool _1490;
  float _1492;
  float _1493;
  float _1496;
  float _1497;
  float _1503;
  float _1507;
  float4 _1508;
  float _1512;
  float _1518;
  float _1521;
  uint _1526;
  uint _1527;
  float2 _1528;
  float _1531;
  float4 _1541;
  float _1548;
  float4 _1557;
  float _1567;
  float _1568;
  float _1572;
  float _1573;
  float _1574;
  float _1577;
  float _1578;
  float _1583;
  float _1586;
  float _1589;
  float _1592;
  bool _1595;
  float _1597;
  float _1598;
  float _1601;
  float _1602;
  float _1608;
  float _1612;
  float4 _1613;
  float _1617;
  float _1625;
  bool _1626;
  bool _1627;
  float _1629;
  float _1631;
  float _1638;
  float _1640;
  float _1641;
  float _1652;
  float _1653;
  float _1656;
  float _1657;
  uint _1660;
  uint _1661;
  float2 _1662;
  float _1665;
  float4 _1675;
  float _1682;
  float4 _1691;
  float _1701;
  float _1702;
  float _1706;
  float _1707;
  float _1708;
  float _1711;
  float _1712;
  float _1717;
  float _1720;
  float _1723;
  float _1726;
  bool _1729;
  float _1731;
  float _1732;
  float _1735;
  float _1736;
  float _1742;
  float _1746;
  float4 _1747;
  float _1751;
  float _1757;
  float _1760;
  uint _1765;
  uint _1766;
  float2 _1767;
  float _1770;
  float4 _1780;
  float _1787;
  float4 _1796;
  float _1806;
  float _1807;
  float _1811;
  float _1812;
  float _1813;
  float _1816;
  float _1817;
  float _1822;
  float _1825;
  float _1828;
  float _1831;
  bool _1834;
  float _1836;
  float _1837;
  float _1840;
  float _1841;
  float _1847;
  float _1851;
  float4 _1852;
  float _1856;
  float _1864;
  bool _1865;
  bool _1866;
  float _1868;
  float _1870;
  float _1879;
  float _1880;
  float _1891;
  float _1892;
  float _1895;
  float _1896;
  uint _1899;
  uint _1900;
  float2 _1901;
  float _1904;
  float4 _1914;
  float _1921;
  float4 _1930;
  float _1940;
  float _1941;
  float _1945;
  float _1946;
  float _1947;
  float _1950;
  float _1951;
  float _1956;
  float _1959;
  float _1962;
  float _1965;
  bool _1968;
  float _1970;
  float _1971;
  float _1974;
  float _1975;
  float _1981;
  float _1985;
  float4 _1986;
  float _1990;
  float _1996;
  float _1999;
  uint _2004;
  uint _2005;
  float2 _2006;
  float _2009;
  float4 _2019;
  float _2026;
  float4 _2035;
  float _2045;
  float _2046;
  float _2050;
  float _2051;
  float _2052;
  float _2055;
  float _2056;
  float _2061;
  float _2064;
  float _2067;
  float _2070;
  bool _2073;
  float _2075;
  float _2076;
  float _2079;
  float _2080;
  float _2086;
  float _2090;
  float4 _2091;
  float _2095;
  float _2103;
  bool _2104;
  bool _2105;
  float _2107;
  float _2109;
  float _2148;
  float _2159;
  float _2160;
  float _2166;
  float _2174;
  float _2177;
  float _2180;
  float _2185;
  float _2192;
  float _2199;
  int _2201;
  float _2204;
  float _2207;
  float _2209;
  float _2240;
  float _2241;
  float _2242;
  float _2244;
  float _2245;
  float _2246;
  float _2255;
  float _2263;
  float _2273;
  float _2274;
  float _2275;
  float _2277;
  float _2278;
  float _2279;
  float _2301;
  float _2302;
  float _2303;
  float _2316;
  float _2317;
  float _2318;
  float _2323;
  float _2324;
  float _2325;
  float _2326;
  float _2327;
  float _2328;
  float _2329;
  float _2334;
  float _2348;
  float _2355;
  float _2356;
  float _2357;
  float _2365;
  float _2379;
  float _2387;
  float _2398;
  float _2431;
  float _2432;
  float _2433;
  float _2461;
  float _2462;
  float _2463;
  float _2471;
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
    _668 = _autoWhiteBalanceColor.w;
    _676 = _colorCorrectionIntensity.w;
    _686 = (_676 * ((_592 - _653) + (((_592 / max(1e-05f, _657)) - _592) * _668))) + _653;
    _687 = (((_602 - _654) + ((((_602 / max(1e-05f, _658)) * 0.9920796f) - _602) * _668)) * _676) + _654;
    _688 = (((_612 - _655) + ((((_612 / max(1e-05f, _659)) * 0.9563378f) - _612) * _668)) * _676) + _655;
    _690 = _adaptationTintColor.x;
    _691 = _adaptationTintColor.y;
    _692 = _adaptationTintColor.z;
    _714 = select((_690 <= 0.0031308f), (_690 * 12.92f), (((pow(_690, 0.41666666f)) * 1.055f) + -0.055f));
    _715 = select((_691 <= 0.0031308f), (_691 * 12.92f), (((pow(_691, 0.41666666f)) * 1.055f) + -0.055f));
    _716 = select((_692 <= 0.0031308f), (_692 * 12.92f), (((pow(_692, 0.41666666f)) * 1.055f) + -0.055f));
    _729 = ((_715 * 0.33951f) + (_714 * 0.61312f)) + (_716 * 0.04737f);
    _730 = ((_715 * 0.91636f) + (_714 * 0.0702f)) + (_716 * 0.01345f);
    _731 = ((_715 * 0.10958f) + (_714 * 0.02062f)) + (_716 * 0.8698f);
    _736 = max(dot(float3(_729, _730, _731), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _737 = (_729 * _686) / _736;
    _738 = (_730 * _687) / _736;
    _739 = (_731 * _688) / _736;
    _740 = _adaptationTintColor.w;
    _741 = saturate(_740);  // [sem: _740_sat]
    _742 = dot(float3(_686, _687, _688), float3(0.212671f, 0.71516f, 0.072169f));
    _747 = max(dot(float3(_737, _738, _739), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _761 = _renderParam.y;
    _768 = -0.0f - min(0.0f, (-0.0f - (_686 + ((((_742 * _737) / _747) - _686) * _741))));
    _769 = -0.0f - min(0.0f, (-0.0f - (_687 + ((((_742 * _738) / _747) - _687) * _741))));
    _770 = -0.0f - min(0.0f, (-0.0f - (_688 + ((((_742 * _739) / _747) - _688) * _741))));
    _778 = _time.w;
    _792 = min(max((9000.0f - (5000.0f / (exp2(exp2(log2(abs((_778 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f))), 1000.0f), 40000.0f) * 0.01f;
    if (!(_792 <= 66.0f)) {
      _800 = log2(_792 + -60.0f);
      _809 = (exp2(_800 * -0.075514846f) * 1.1298909f);
      _810 = saturate(exp2(_800 * -0.13320476f) * 1.2929362f);  // [sem: expr_sat]
    } else {
      _809 = ((log2(_792) * 0.27038395f) + -0.6318414f);
      _810 = 1.0f;  // [sem: expr_sat]
    }
    _811 = saturate(_809);  // [sem: _809_sat]
    if (!(_792 >= 66.0f)) {
      if (!(_792 <= 19.0f)) {
        _822 = saturate((log2(_792 + -10.0f) * 0.37652227f) + -1.1962541f);  // [sem: expr_sat]
      } else {
        _822 = 0.0f;  // [sem: expr_sat]
      }
    } else {
      _822 = 1.0f;  // [sem: expr_sat]
    }
    _844 = select((_810 < 0.04045f), (_810 * 0.07739938f), exp2(log2((_810 + 0.055f) * 0.94786733f) * 2.4f));
    _845 = select((_811 < 0.04045f), (_811 * 0.07739938f), exp2(log2((_811 + 0.055f) * 0.94786733f) * 2.4f));
    _846 = select((_822 < 0.04045f), (_822 * 0.07739938f), exp2(log2((_822 + 0.055f) * 0.94786733f) * 2.4f));
    _874 = _768 / max(1e-05f, ((((((_844 * 0.61312f) + -1.0f) + (_845 * 0.33951f)) + (_846 * 0.04737f)) * _761) + 1.0f));
    _875 = _769 / max(1e-05f, ((((((_844 * 0.0702f) + -1.0f) + (_845 * 0.91636f)) + (_846 * 0.01345f)) * _761) + 1.0f));
    _876 = _770 / max(1e-05f, ((((((_844 * 0.02062f) + -1.0f) + (_845 * 0.10958f)) + (_846 * 0.8698f)) * _761) + 1.0f));
    _884 = ((max(max(_768, _769), _770) + min(min(_768, _769), _770)) * 0.5f) / max(1e-05f, ((max(max(_874, _875), _876) + min(min(_874, _875), _876)) * 0.5f));
    _2476 = (_884 * _874);
    _2477 = (_884 * _875);
    _2478 = (_884 * _876);
  } else {
    _889 = _530 * 0.5f;
    _890 = _531 * 0.5f;
    _891 = _textureSizeAndInvSize.x;
    _892 = _textureSizeAndInvSize.y;
    _895 = (_891 + -0.5f) * _530;
    _896 = (_892 + -0.5f) * _531;
    _897 = _530 * _331;
    _898 = _531 * _332;
    _899 = -0.0f - _897;
    _900 = -0.0f - _898;
    // [sem: _3__36__0__0__g_glareResult_sampleLod]
    _902 = __3__36__0__0__g_glareResult.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
    if ((_349 * _349) > (_527 * 0.4f)) {
      _911 = _36 * 0.25f;
      _912 = (1.0f - _36) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _930 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_897 * _911) + TEXCOORD.x), _889), _895), min(max(((_898 * _911) + TEXCOORD.y), _890), _896)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _934 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_912 * _899) + TEXCOORD.x), _889), _895), min(max(((_912 * _900) + TEXCOORD.y), _890), _896)), 0.0f);
      _943 = (_36 + 1.0f) * 0.25f;
      _944 = (2.0f - _36) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _961 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_897 * _943) + TEXCOORD.x), _889), _895), min(max(((_898 * _943) + TEXCOORD.y), _890), _896)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _968 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_944 * _899) + TEXCOORD.x), _889), _895), min(max(((_944 * _900) + TEXCOORD.y), _890), _896)), 0.0f);
      _977 = (_36 + 2.0f) * 0.25f;
      _978 = (3.0f - _36) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _995 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_897 * _977) + TEXCOORD.x), _889), _895), min(max(((_898 * _977) + TEXCOORD.y), _890), _896)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1002 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_978 * _899) + TEXCOORD.x), _889), _895), min(max(((_978 * _900) + TEXCOORD.y), _890), _896)), 0.0f);
      _1011 = (_36 + 3.0f) * 0.25f;
      _1012 = (4.0f - _36) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1029 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_897 * _1011) + TEXCOORD.x), _889), _895), min(max(((_898 * _1011) + TEXCOORD.y), _890), _896)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1036 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_1012 * _899) + TEXCOORD.x), _889), _895), min(max(((_1012 * _900) + TEXCOORD.y), _890), _896)), 0.0f);
      _2156 = ((((((((_934.x + _930.x) + _961.x) + _968.x) + _995.x) + _1002.x) + _1029.x) + _1036.x) * 0.125f);
      _2157 = ((((((((_934.y + _930.y) + _961.y) + _968.y) + _995.y) + _1002.y) + _1029.y) + _1036.y) * 0.125f);
      _2158 = ((((((((_934.z + _930.z) + _961.z) + _968.z) + _995.z) + _1002.z) + _1029.z) + _1036.z) * 0.125f);
    } else {
      _1049 = (uint)(_891 * TEXCOORD.x);
      _1050 = (uint)(_892 * TEXCOORD.y);
      _1052 = __3__36__0__0__g_velocity.Load(int3(_1049, _1050, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1055 = _1052.x * _29;
      _1057 = (_892 / _891) * _29;
      _1060 = _backgroundBlurParam1.w;
      _1061 = (uint)(_1060);
      _1063 = ((_1061 & 1) == 0);
      if (!_1063) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1072 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1049)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1050)))) * 0.5f))), 0));
        _1077 = (_1072.x + _1055);
        _1078 = _1072.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1077 = _1055;
        _1078 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1079 = _1078 - (_1057 * _1052.y);
      _1081 = ((_1061 & 2) == 0);
      if (!_1081) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1090 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1049)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1050)))) * 0.25f))), 0));
        _1096 = (_1090.x + _1077);
        _1097 = (_1090.y + _1079);
      } else {
        _1096 = _1077;
        _1097 = _1079;
      }
      _1099 = _temporalReprojectionParams.w;
      _1100 = _temporalReprojectionParams.x;
      _1102 = -0.0f - max(_1100, _1099);
      _1105 = (_1096 * _1102) + _1096;
      _1106 = (_1097 * _1102) + _1097;
      _1110 = sqrt((_1105 * _1105) + (_1106 * _1106));
      _1111 = abs(_1106);
      _1112 = abs(_1105);
      _1115 = min(_1112, _1111) / max(_1112, _1111);
      _1116 = _1115 * _1115;
      _1121 = ((((_1116 * 0.0872929f) + -0.301895f) * _1116) + 1.0f) * _1115;
      _1124 = select((_1111 > _1112), (1.5707964f - _1121), _1121);
      _1127 = select((_1105 < 0.0f), (3.1415927f - _1124), _1124);
      _1130 = select((_1106 < 0.0f), (-0.0f - _1127), _1127);
      _1133 = or(isnan(_1110), isnan(_1130));
      _1135 = select(_1133, 0.0f, _1130);
      _1139 = min((_891 * 0.00026041668f), (_892 * 0.00046296295f)) * 0.04f;
      _1140 = min(select(_1133, 0.0f, _1110), _1139);
      _1143 = cos(_1135) * _1140;
      _1144 = sin(_1135) * _1140;
      _1153 = 4.0f / _347;
      _1155 = _36 * 0.25f;
      _1156 = (1.0f - _36) * 0.25f;
      _1167 = min(max(((_897 * _1155) + TEXCOORD.x), _889), _895);
      _1168 = min(max(((_898 * _1155) + TEXCOORD.y), _890), _896);
      _1171 = min(max(((_1156 * _899) + TEXCOORD.x), _889), _895);
      _1172 = min(max(((_1156 * _900) + TEXCOORD.y), _890), _896);
      _1175 = (uint)(_1167 * _891);
      _1176 = (uint)(_1168 * _892);
      _1177 = __3__36__0__0__g_velocity.Load(int3(_1175, _1176, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1180 = _1177.x * _29;
      if (!_1063) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1190 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1175)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1176)))) * 0.5f))), 0));
        _1195 = (_1190.x + _1180);
        _1196 = _1190.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1195 = _1180;
        _1196 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1197 = _1196 - (_1057 * _1177.y);
      if (!_1081) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1206 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1175)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1176)))) * 0.25f))), 0));
        _1212 = (_1206.x + _1195);
        _1213 = (_1206.y + _1197);
      } else {
        _1212 = _1195;
        _1213 = _1197;
      }
      _1216 = (_1212 * _1102) + _1212;
      _1217 = (_1213 * _1102) + _1213;
      _1221 = sqrt((_1217 * _1217) + (_1216 * _1216));
      _1222 = abs(_1217);
      _1223 = abs(_1216);
      _1226 = min(_1223, _1222) / max(_1223, _1222);
      _1227 = _1226 * _1226;
      _1232 = ((((_1227 * 0.0872929f) + -0.301895f) * _1227) + 1.0f) * _1226;
      _1235 = select((_1222 > _1223), (1.5707964f - _1232), _1232);
      _1238 = select((_1216 < 0.0f), (3.1415927f - _1235), _1235);
      _1241 = select((_1217 < 0.0f), (-0.0f - _1238), _1238);
      _1244 = or(isnan(_1221), isnan(_1241));
      _1246 = select(_1244, 0.0f, _1241);
      _1247 = min(select(_1244, 0.0f, _1221), _1139);
      _1250 = cos(_1246) * _1247;
      _1251 = sin(_1246) * _1247;
      _1257 = min((sqrt((_1250 * _1250) + (_1251 * _1251)) * _54), _30);
      _1263 = _nearFarProj.x;
      _1265 = _1263 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1167, _1168), 0.0f))).x));
      _1267 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1167, _1168), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1271 = _1265 - _352;
      _1276 = _1153 * max(0.0f, (min((sqrt((_1143 * _1143) + (_1144 * _1144)) * _54), _30) + -1.0f));
      _1279 = max((_36 + -1.0f), 0.0f);
      _1282 = saturate(_1276 - _1279);  // [sem: expr_sat]
      _1287 = (uint)(_1171 * _891);
      _1288 = (uint)(_1172 * _892);
      _1289 = __3__36__0__0__g_velocity.Load(int3(_1287, _1288, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1292 = _1289.x * _29;
      if (!_1063) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1302 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1287)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1288)))) * 0.5f))), 0));
        _1307 = (_1302.x + _1292);
        _1308 = _1302.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1307 = _1292;
        _1308 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1309 = _1308 - (_1057 * _1289.y);
      if (!_1081) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1318 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1287)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1288)))) * 0.25f))), 0));
        _1324 = (_1318.x + _1307);
        _1325 = (_1318.y + _1309);
      } else {
        _1324 = _1307;
        _1325 = _1309;
      }
      _1328 = (_1324 * _1102) + _1324;
      _1329 = (_1325 * _1102) + _1325;
      _1333 = sqrt((_1329 * _1329) + (_1328 * _1328));
      _1334 = abs(_1329);
      _1335 = abs(_1328);
      _1338 = min(_1335, _1334) / max(_1335, _1334);
      _1339 = _1338 * _1338;
      _1344 = ((((_1339 * 0.0872929f) + -0.301895f) * _1339) + 1.0f) * _1338;
      _1347 = select((_1334 > _1335), (1.5707964f - _1344), _1344);
      _1350 = select((_1328 < 0.0f), (3.1415927f - _1347), _1347);
      _1353 = select((_1329 < 0.0f), (-0.0f - _1350), _1350);
      _1356 = or(isnan(_1333), isnan(_1353));
      _1358 = select(_1356, 0.0f, _1353);
      _1359 = min(select(_1356, 0.0f, _1333), _1139);
      _1362 = cos(_1358) * _1359;
      _1363 = sin(_1358) * _1359;
      _1369 = min((sqrt((_1362 * _1362) + (_1363 * _1363)) * _54), _30);
      _1373 = _1263 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1171, _1172), 0.0f))).x));
      _1374 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1171, _1172), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1378 = _1373 - _352;
      _1386 = dot(float2(saturate(_1378 + 0.5f), saturate(0.5f - _1378)), float2(_1282, saturate((_1369 * _1153) - _1279)));
      _1387 = (_1265 > _1373);
      _1388 = (_1369 > _1257);
      _1390 = select(and(_1388, _1387), _1386, dot(float2(saturate(_1271 + 0.5f), saturate(0.5f - _1271)), float2(_1282, saturate((_1257 * _1153) - _1279))));
      _1392 = select(or(_1388, _1387), _1386, _1390);
      _1399 = _36 + 1.0f;
      _1401 = _1399 * 0.25f;
      _1402 = (2.0f - _36) * 0.25f;
      _1413 = min(max(((_897 * _1401) + TEXCOORD.x), _889), _895);
      _1414 = min(max(((_898 * _1401) + TEXCOORD.y), _890), _896);
      _1417 = min(max(((_1402 * _899) + TEXCOORD.x), _889), _895);
      _1418 = min(max(((_1402 * _900) + TEXCOORD.y), _890), _896);
      _1421 = (uint)(_1413 * _891);
      _1422 = (uint)(_1414 * _892);
      _1423 = __3__36__0__0__g_velocity.Load(int3(_1421, _1422, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1426 = _1423.x * _29;
      if (!_1063) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1436 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1421)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1422)))) * 0.5f))), 0));
        _1441 = (_1436.x + _1426);
        _1442 = _1436.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1441 = _1426;
        _1442 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1443 = _1442 - (_1057 * _1423.y);
      if (!_1081) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1452 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1421)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1422)))) * 0.25f))), 0));
        _1458 = (_1452.x + _1441);
        _1459 = (_1452.y + _1443);
      } else {
        _1458 = _1441;
        _1459 = _1443;
      }
      _1462 = (_1458 * _1102) + _1458;
      _1463 = (_1459 * _1102) + _1459;
      _1467 = sqrt((_1463 * _1463) + (_1462 * _1462));
      _1468 = abs(_1463);
      _1469 = abs(_1462);
      _1472 = min(_1469, _1468) / max(_1469, _1468);
      _1473 = _1472 * _1472;
      _1478 = ((((_1473 * 0.0872929f) + -0.301895f) * _1473) + 1.0f) * _1472;
      _1481 = select((_1468 > _1469), (1.5707964f - _1478), _1478);
      _1484 = select((_1462 < 0.0f), (3.1415927f - _1481), _1481);
      _1487 = select((_1463 < 0.0f), (-0.0f - _1484), _1484);
      _1490 = or(isnan(_1467), isnan(_1487));
      _1492 = select(_1490, 0.0f, _1487);
      _1493 = min(select(_1490, 0.0f, _1467), _1139);
      _1496 = cos(_1492) * _1493;
      _1497 = sin(_1492) * _1493;
      _1503 = min((sqrt((_1496 * _1496) + (_1497 * _1497)) * _54), _30);
      _1507 = _1263 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1413, _1414), 0.0f))).x));
      _1508 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1413, _1414), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1512 = _1507 - _352;
      _1518 = max(_36, 0.0f);
      _1521 = saturate(_1276 - _1518);  // [sem: expr_sat]
      _1526 = (uint)(_1417 * _891);
      _1527 = (uint)(_1418 * _892);
      _1528 = __3__36__0__0__g_velocity.Load(int3(_1526, _1527, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1531 = _1528.x * _29;
      if (!_1063) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1541 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1526)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1527)))) * 0.5f))), 0));
        _1546 = (_1541.x + _1531);
        _1547 = _1541.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1546 = _1531;
        _1547 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1548 = _1547 - (_1057 * _1528.y);
      if (!_1081) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1557 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1526)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1527)))) * 0.25f))), 0));
        _1563 = (_1557.x + _1546);
        _1564 = (_1557.y + _1548);
      } else {
        _1563 = _1546;
        _1564 = _1548;
      }
      _1567 = (_1563 * _1102) + _1563;
      _1568 = (_1564 * _1102) + _1564;
      _1572 = sqrt((_1568 * _1568) + (_1567 * _1567));
      _1573 = abs(_1568);
      _1574 = abs(_1567);
      _1577 = min(_1574, _1573) / max(_1574, _1573);
      _1578 = _1577 * _1577;
      _1583 = ((((_1578 * 0.0872929f) + -0.301895f) * _1578) + 1.0f) * _1577;
      _1586 = select((_1573 > _1574), (1.5707964f - _1583), _1583);
      _1589 = select((_1567 < 0.0f), (3.1415927f - _1586), _1586);
      _1592 = select((_1568 < 0.0f), (-0.0f - _1589), _1589);
      _1595 = or(isnan(_1572), isnan(_1592));
      _1597 = select(_1595, 0.0f, _1592);
      _1598 = min(select(_1595, 0.0f, _1572), _1139);
      _1601 = cos(_1597) * _1598;
      _1602 = sin(_1597) * _1598;
      _1608 = min((sqrt((_1601 * _1601) + (_1602 * _1602)) * _54), _30);
      _1612 = _1263 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1417, _1418), 0.0f))).x));
      _1613 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1417, _1418), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1617 = _1612 - _352;
      _1625 = dot(float2(saturate(_1617 + 0.5f), saturate(0.5f - _1617)), float2(_1521, saturate((_1608 * _1153) - _1518)));
      _1626 = (_1507 > _1612);
      _1627 = (_1608 > _1503);
      _1629 = select(and(_1627, _1626), _1625, dot(float2(saturate(_1512 + 0.5f), saturate(0.5f - _1512)), float2(_1521, saturate((_1503 * _1153) - _1518))));
      _1631 = select(or(_1627, _1626), _1625, _1629);
      _1638 = _36 + 2.0f;
      _1640 = _1638 * 0.25f;
      _1641 = (3.0f - _36) * 0.25f;
      _1652 = min(max(((_897 * _1640) + TEXCOORD.x), _889), _895);
      _1653 = min(max(((_898 * _1640) + TEXCOORD.y), _890), _896);
      _1656 = min(max(((_1641 * _899) + TEXCOORD.x), _889), _895);
      _1657 = min(max(((_1641 * _900) + TEXCOORD.y), _890), _896);
      _1660 = (uint)(_1652 * _891);
      _1661 = (uint)(_1653 * _892);
      _1662 = __3__36__0__0__g_velocity.Load(int3(_1660, _1661, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1665 = _1662.x * _29;
      if (!_1063) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1675 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1660)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1661)))) * 0.5f))), 0));
        _1680 = (_1675.x + _1665);
        _1681 = _1675.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1680 = _1665;
        _1681 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1682 = _1681 - (_1057 * _1662.y);
      if (!_1081) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1691 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1660)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1661)))) * 0.25f))), 0));
        _1697 = (_1691.x + _1680);
        _1698 = (_1691.y + _1682);
      } else {
        _1697 = _1680;
        _1698 = _1682;
      }
      _1701 = (_1697 * _1102) + _1697;
      _1702 = (_1698 * _1102) + _1698;
      _1706 = sqrt((_1702 * _1702) + (_1701 * _1701));
      _1707 = abs(_1702);
      _1708 = abs(_1701);
      _1711 = min(_1708, _1707) / max(_1708, _1707);
      _1712 = _1711 * _1711;
      _1717 = ((((_1712 * 0.0872929f) + -0.301895f) * _1712) + 1.0f) * _1711;
      _1720 = select((_1707 > _1708), (1.5707964f - _1717), _1717);
      _1723 = select((_1701 < 0.0f), (3.1415927f - _1720), _1720);
      _1726 = select((_1702 < 0.0f), (-0.0f - _1723), _1723);
      _1729 = or(isnan(_1706), isnan(_1726));
      _1731 = select(_1729, 0.0f, _1726);
      _1732 = min(select(_1729, 0.0f, _1706), _1139);
      _1735 = cos(_1731) * _1732;
      _1736 = sin(_1731) * _1732;
      _1742 = min((sqrt((_1735 * _1735) + (_1736 * _1736)) * _54), _30);
      _1746 = _1263 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1652, _1653), 0.0f))).x));
      _1747 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1652, _1653), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1751 = _1746 - _352;
      _1757 = max(_1399, 0.0f);
      _1760 = saturate(_1276 - _1757);  // [sem: expr_sat]
      _1765 = (uint)(_1656 * _891);
      _1766 = (uint)(_1657 * _892);
      _1767 = __3__36__0__0__g_velocity.Load(int3(_1765, _1766, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1770 = _1767.x * _29;
      if (!_1063) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1780 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1765)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1766)))) * 0.5f))), 0));
        _1785 = (_1780.x + _1770);
        _1786 = _1780.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1785 = _1770;
        _1786 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1787 = _1786 - (_1057 * _1767.y);
      if (!_1081) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1796 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1765)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1766)))) * 0.25f))), 0));
        _1802 = (_1796.x + _1785);
        _1803 = (_1796.y + _1787);
      } else {
        _1802 = _1785;
        _1803 = _1787;
      }
      _1806 = (_1802 * _1102) + _1802;
      _1807 = (_1803 * _1102) + _1803;
      _1811 = sqrt((_1807 * _1807) + (_1806 * _1806));
      _1812 = abs(_1807);
      _1813 = abs(_1806);
      _1816 = min(_1813, _1812) / max(_1813, _1812);
      _1817 = _1816 * _1816;
      _1822 = ((((_1817 * 0.0872929f) + -0.301895f) * _1817) + 1.0f) * _1816;
      _1825 = select((_1812 > _1813), (1.5707964f - _1822), _1822);
      _1828 = select((_1806 < 0.0f), (3.1415927f - _1825), _1825);
      _1831 = select((_1807 < 0.0f), (-0.0f - _1828), _1828);
      _1834 = or(isnan(_1811), isnan(_1831));
      _1836 = select(_1834, 0.0f, _1831);
      _1837 = min(select(_1834, 0.0f, _1811), _1139);
      _1840 = cos(_1836) * _1837;
      _1841 = sin(_1836) * _1837;
      _1847 = min((sqrt((_1840 * _1840) + (_1841 * _1841)) * _54), _30);
      _1851 = _1263 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1656, _1657), 0.0f))).x));
      _1852 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1656, _1657), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1856 = _1851 - _352;
      _1864 = dot(float2(saturate(_1856 + 0.5f), saturate(0.5f - _1856)), float2(_1760, saturate((_1847 * _1153) - _1757)));
      _1865 = (_1746 > _1851);
      _1866 = (_1847 > _1742);
      _1868 = select(and(_1866, _1865), _1864, dot(float2(saturate(_1751 + 0.5f), saturate(0.5f - _1751)), float2(_1760, saturate((_1742 * _1153) - _1757))));
      _1870 = select(or(_1866, _1865), _1864, _1868);
      _1879 = (_36 + 3.0f) * 0.25f;
      _1880 = (4.0f - _36) * 0.25f;
      _1891 = min(max(((_897 * _1879) + TEXCOORD.x), _889), _895);
      _1892 = min(max(((_898 * _1879) + TEXCOORD.y), _890), _896);
      _1895 = min(max(((_1880 * _899) + TEXCOORD.x), _889), _895);
      _1896 = min(max(((_1880 * _900) + TEXCOORD.y), _890), _896);
      _1899 = (uint)(_1891 * _891);
      _1900 = (uint)(_1892 * _892);
      _1901 = __3__36__0__0__g_velocity.Load(int3(_1899, _1900, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1904 = _1901.x * _29;
      if (!_1063) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1914 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1899)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1900)))) * 0.5f))), 0));
        _1919 = (_1914.x + _1904);
        _1920 = _1914.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1919 = _1904;
        _1920 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1921 = _1920 - (_1057 * _1901.y);
      if (!_1081) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1930 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1899)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1900)))) * 0.25f))), 0));
        _1936 = (_1930.x + _1919);
        _1937 = (_1930.y + _1921);
      } else {
        _1936 = _1919;
        _1937 = _1921;
      }
      _1940 = (_1936 * _1102) + _1936;
      _1941 = (_1937 * _1102) + _1937;
      _1945 = sqrt((_1941 * _1941) + (_1940 * _1940));
      _1946 = abs(_1941);
      _1947 = abs(_1940);
      _1950 = min(_1947, _1946) / max(_1947, _1946);
      _1951 = _1950 * _1950;
      _1956 = ((((_1951 * 0.0872929f) + -0.301895f) * _1951) + 1.0f) * _1950;
      _1959 = select((_1946 > _1947), (1.5707964f - _1956), _1956);
      _1962 = select((_1940 < 0.0f), (3.1415927f - _1959), _1959);
      _1965 = select((_1941 < 0.0f), (-0.0f - _1962), _1962);
      _1968 = or(isnan(_1945), isnan(_1965));
      _1970 = select(_1968, 0.0f, _1965);
      _1971 = min(select(_1968, 0.0f, _1945), _1139);
      _1974 = cos(_1970) * _1971;
      _1975 = sin(_1970) * _1971;
      _1981 = min((sqrt((_1974 * _1974) + (_1975 * _1975)) * _54), _30);
      _1985 = _1263 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1891, _1892), 0.0f))).x));
      _1986 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1891, _1892), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1990 = _1985 - _352;
      _1996 = max(_1638, 0.0f);
      _1999 = saturate(_1276 - _1996);  // [sem: expr_sat]
      _2004 = (uint)(_1895 * _891);
      _2005 = (uint)(_1896 * _892);
      _2006 = __3__36__0__0__g_velocity.Load(int3(_2004, _2005, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _2009 = _2006.x * _29;
      if (!_1063) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _2019 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_2004)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_2005)))) * 0.5f))), 0));
        _2024 = (_2019.x + _2009);
        _2025 = _2019.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _2024 = _2009;
        _2025 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _2026 = _2025 - (_1057 * _2006.y);
      if (!_1081) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _2035 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_2004)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_2005)))) * 0.25f))), 0));
        _2041 = (_2035.x + _2024);
        _2042 = (_2035.y + _2026);
      } else {
        _2041 = _2024;
        _2042 = _2026;
      }
      _2045 = (_2041 * _1102) + _2041;
      _2046 = (_2042 * _1102) + _2042;
      _2050 = sqrt((_2046 * _2046) + (_2045 * _2045));
      _2051 = abs(_2046);
      _2052 = abs(_2045);
      _2055 = min(_2052, _2051) / max(_2052, _2051);
      _2056 = _2055 * _2055;
      _2061 = ((((_2056 * 0.0872929f) + -0.301895f) * _2056) + 1.0f) * _2055;
      _2064 = select((_2051 > _2052), (1.5707964f - _2061), _2061);
      _2067 = select((_2045 < 0.0f), (3.1415927f - _2064), _2064);
      _2070 = select((_2046 < 0.0f), (-0.0f - _2067), _2067);
      _2073 = or(isnan(_2050), isnan(_2070));
      _2075 = select(_2073, 0.0f, _2070);
      _2076 = min(select(_2073, 0.0f, _2050), _1139);
      _2079 = cos(_2075) * _2076;
      _2080 = sin(_2075) * _2076;
      _2086 = min((sqrt((_2079 * _2079) + (_2080 * _2080)) * _54), _30);
      _2090 = _1263 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1895, _1896), 0.0f))).x));
      _2091 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1895, _1896), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _2095 = _2090 - _352;
      _2103 = dot(float2(saturate(_2095 + 0.5f), saturate(0.5f - _2095)), float2(_1999, saturate((_2086 * _1153) - _1996)));
      _2104 = (_1985 > _2090);
      _2105 = (_2086 > _1981);
      _2107 = select(and(_2105, _2104), _2103, dot(float2(saturate(_1990 + 0.5f), saturate(0.5f - _1990)), float2(_1999, saturate((_1981 * _1153) - _1996))));
      _2109 = select(or(_2105, _2104), _2103, _2107);
      _2148 = 1.0f - ((((((((_1392 + _1390) + _1629) + _1631) + _1868) + _1870) + _2107) + _2109) * 0.125f);
      _2156 = ((_2148 * _523) + (((((((((_1392 * _1374.x) + (_1390 * _1267.x)) + (_1629 * _1508.x)) + (_1631 * _1613.x)) + (_1868 * _1747.x)) + (_1870 * _1852.x)) + (_2107 * _1986.x)) + (_2109 * _2091.x)) * 0.125f));
      _2157 = ((_2148 * _524) + (((((((((_1392 * _1374.y) + (_1390 * _1267.y)) + (_1629 * _1508.y)) + (_1631 * _1613.y)) + (_1868 * _1747.y)) + (_1870 * _1852.y)) + (_2107 * _1986.y)) + (_2109 * _2091.y)) * 0.125f));
      _2158 = ((_2148 * _525) + (((((((((_1392 * _1374.z) + (_1390 * _1267.z)) + (_1629 * _1508.z)) + (_1631 * _1613.z)) + (_1868 * _1747.z)) + (_1870 * _1852.z)) + (_2107 * _1986.z)) + (_2109 * _2091.z)) * 0.125f));
    }
    _2159 = _297 * 2.0f;
    _2160 = _298 * 2.0f;
    _2166 = saturate(sqrt((_2159 * _2159) + (_2160 * _2160)) * 25.0f);  // [sem: expr_sat]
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
    //              bloom sample _902, so the bloom sample is decoded into its own locals here, scaled
    //              by the BloomStrength block, and recombined with the untouched native specular
    //              addend in the block after it.
    float _bloomDecodeExp2 = (IMPROVED_AUTO_EXPOSURE >= 1) ? max(_exposure4.z, 0.001f) : _exposure0.x;
    float _rndx_bloom2x = _902.x / _bloomDecodeExp2;  // [sem: _3__36__0__0__g_glareResult_sampleLod_derived]
    float _rndx_bloom2y = _902.y / _bloomDecodeExp2;  // [sem: _3__36__0__0__g_glareResult_sampleLod_derived]
    float _rndx_bloom2z = _902.z / _bloomDecodeExp2;  // [sem: _3__36__0__0__g_glareResult_sampleLod_derived]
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
      _2174 = (_220 / _534) + _rndx_bloom2z;
      _2177 = (_219 / _534) + _rndx_bloom2y;
      _2180 = (_218 / _534) + _rndx_bloom2x;
    } else {
      _2174 = (_220 + _902.z) / _534;
      _2177 = (_219 + _902.y) / _534;
      _2180 = (_218 + _902.x) / _534;
    }
    // RenoDX: <<< [Patch: BloomExposureDecodeMatch]
    _2185 = ((((_2166 * (_2156 - _523)) + _523) + (_2180 * 0.61312f)) + (_2177 * 0.33951f)) + (_2174 * 0.04737f);
    _2192 = ((((_2166 * (_2157 - _524)) + _524) + (_2180 * 0.0702f)) + (_2177 * 0.91636f)) + (_2174 * 0.01345f);
    _2199 = ((((_2166 * (_2158 - _525)) + _525) + (_2180 * 0.02062f)) + (_2177 * 0.10958f)) + (_2174 * 0.8698f);
    _2201 = _colorCorrectionColor.w;
    _2204 = (float)((uint)((uint)(((uint)((uint)(_2201)) >> 16) & 255)));
    _2207 = (float)((uint)((uint)(((uint)((uint)(_2201)) >> 8) & 255)));
    _2209 = (float)((uint)((uint)(_2201 & 255)));
    _2240 = _2185 / max(1e-05f, select(((_2204 * 0.003921569f) < 0.04045f), (_2204 * 0.000303527f), exp2(log2((_2204 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _2241 = _2192 / max(1e-05f, select(((_2207 * 0.003921569f) < 0.04045f), (_2207 * 0.000303527f), exp2(log2((_2207 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _2242 = _2199 / max(1e-05f, select(((_2209 * 0.003921569f) < 0.04045f), (_2209 * 0.000303527f), exp2(log2((_2209 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _2244 = _autoWhiteBalanceColor.x;
    _2245 = _autoWhiteBalanceColor.y;
    _2246 = _autoWhiteBalanceColor.z;
    _2255 = _autoWhiteBalanceColor.w;
    _2263 = _colorCorrectionIntensity.w;
    _2273 = (_2263 * ((_2185 - _2240) + (((_2185 / max(1e-05f, _2244)) - _2185) * _2255))) + _2240;
    _2274 = (((_2192 - _2241) + ((((_2192 / max(1e-05f, _2245)) * 0.9920796f) - _2192) * _2255)) * _2263) + _2241;
    _2275 = (((_2199 - _2242) + ((((_2199 / max(1e-05f, _2246)) * 0.9563378f) - _2199) * _2255)) * _2263) + _2242;
    _2277 = _adaptationTintColor.x;
    _2278 = _adaptationTintColor.y;
    _2279 = _adaptationTintColor.z;
    _2301 = select((_2277 <= 0.0031308f), (_2277 * 12.92f), (((pow(_2277, 0.41666666f)) * 1.055f) + -0.055f));
    _2302 = select((_2278 <= 0.0031308f), (_2278 * 12.92f), (((pow(_2278, 0.41666666f)) * 1.055f) + -0.055f));
    _2303 = select((_2279 <= 0.0031308f), (_2279 * 12.92f), (((pow(_2279, 0.41666666f)) * 1.055f) + -0.055f));
    _2316 = ((_2302 * 0.33951f) + (_2301 * 0.61312f)) + (_2303 * 0.04737f);
    _2317 = ((_2302 * 0.91636f) + (_2301 * 0.0702f)) + (_2303 * 0.01345f);
    _2318 = ((_2302 * 0.10958f) + (_2301 * 0.02062f)) + (_2303 * 0.8698f);
    _2323 = max(dot(float3(_2316, _2317, _2318), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _2324 = (_2316 * _2273) / _2323;
    _2325 = (_2317 * _2274) / _2323;
    _2326 = (_2318 * _2275) / _2323;
    _2327 = _adaptationTintColor.w;
    _2328 = saturate(_2327);  // [sem: _2327_sat]
    _2329 = dot(float3(_2273, _2274, _2275), float3(0.212671f, 0.71516f, 0.072169f));
    _2334 = max(dot(float3(_2324, _2325, _2326), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _2348 = _renderParam.y;
    _2355 = -0.0f - min(0.0f, (-0.0f - (_2273 + ((((_2329 * _2324) / _2334) - _2273) * _2328))));
    _2356 = -0.0f - min(0.0f, (-0.0f - (_2274 + ((((_2329 * _2325) / _2334) - _2274) * _2328))));
    _2357 = -0.0f - min(0.0f, (-0.0f - (_2275 + ((((_2329 * _2326) / _2334) - _2275) * _2328))));
    _2365 = _time.w;
    _2379 = min(max((9000.0f - (5000.0f / (exp2(exp2(log2(abs((_2365 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f))), 1000.0f), 40000.0f) * 0.01f;
    if (!(_2379 <= 66.0f)) {
      _2387 = log2(_2379 + -60.0f);
      _2396 = (exp2(_2387 * -0.075514846f) * 1.1298909f);
      _2397 = saturate(exp2(_2387 * -0.13320476f) * 1.2929362f);  // [sem: expr_sat]
    } else {
      _2396 = ((log2(_2379) * 0.27038395f) + -0.6318414f);
      _2397 = 1.0f;  // [sem: expr_sat]
    }
    _2398 = saturate(_2396);  // [sem: _2396_sat]
    if (!(_2379 >= 66.0f)) {
      if (!(_2379 <= 19.0f)) {
        _2409 = saturate((log2(_2379 + -10.0f) * 0.37652227f) + -1.1962541f);  // [sem: expr_sat]
      } else {
        _2409 = 0.0f;  // [sem: expr_sat]
      }
    } else {
      _2409 = 1.0f;  // [sem: expr_sat]
    }
    _2431 = select((_2397 < 0.04045f), (_2397 * 0.07739938f), exp2(log2((_2397 + 0.055f) * 0.94786733f) * 2.4f));
    _2432 = select((_2398 < 0.04045f), (_2398 * 0.07739938f), exp2(log2((_2398 + 0.055f) * 0.94786733f) * 2.4f));
    _2433 = select((_2409 < 0.04045f), (_2409 * 0.07739938f), exp2(log2((_2409 + 0.055f) * 0.94786733f) * 2.4f));
    _2461 = _2355 / max(1e-05f, ((((((_2431 * 0.61312f) + -1.0f) + (_2432 * 0.33951f)) + (_2433 * 0.04737f)) * _2348) + 1.0f));
    _2462 = _2356 / max(1e-05f, ((((((_2431 * 0.0702f) + -1.0f) + (_2432 * 0.91636f)) + (_2433 * 0.01345f)) * _2348) + 1.0f));
    _2463 = _2357 / max(1e-05f, ((((((_2431 * 0.02062f) + -1.0f) + (_2432 * 0.10958f)) + (_2433 * 0.8698f)) * _2348) + 1.0f));
    _2471 = ((max(max(_2355, _2356), _2357) + min(min(_2355, _2356), _2357)) * 0.5f) / max(1e-05f, ((max(max(_2461, _2462), _2463) + min(min(_2461, _2462), _2463)) * 0.5f));
    _2476 = (_2471 * _2461);
    _2477 = (_2471 * _2462);
    _2478 = (_2471 * _2463);
  }
  SV_Target.x = _2476;
  SV_Target.y = _2477;
  SV_Target.z = _2478;
  SV_Target.w = _526;
  return SV_Target;
}
