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
  float _31;
  float _32;
  float _36;
  float4 _48;
  float _54;
  float _57;
  float _58;
  float4 _61;
  float _65;
  float _66;
  float _67;
  float _68;
  float _78;
  float _79;
  float _81;
  float _83;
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
  float _806;
  float _807;
  float _819;
  float _1074;
  float _1075;
  float _1093;
  float _1094;
  float _1192;
  float _1193;
  float _1209;
  float _1210;
  float _1304;
  float _1305;
  float _1321;
  float _1322;
  float _1438;
  float _1439;
  float _1455;
  float _1456;
  float _1543;
  float _1544;
  float _1560;
  float _1561;
  float _1677;
  float _1678;
  float _1694;
  float _1695;
  float _1782;
  float _1783;
  float _1799;
  float _1800;
  float _1916;
  float _1917;
  float _1933;
  float _1934;
  float _2021;
  float _2022;
  float _2038;
  float _2039;
  float _2153;
  float _2154;
  float _2155;
  float _2390;
  float _2391;
  float _2403;
  float _2470;
  float _2471;
  float _2472;
  float3 _108;
  float _125;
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
  float4 _238;
  float _246;
  float _247;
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
  float _352;
  uint _355;
  float _399;
  float _400;
  float _401;
  float _402;
  float _412;
  float _413;
  float4 _438;
  float _449;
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
  float _617;
  float _620;
  float _622;
  float _653;
  float _654;
  float _655;
  float _683;
  float _684;
  float _685;
  float _711;
  float _712;
  float _713;
  float _726;
  float _727;
  float _728;
  float _733;
  float _734;
  float _735;
  float _736;
  float _738;
  float _739;
  float _744;
  float _765;
  float _766;
  float _767;
  float _789;
  float _797;
  float _808;
  float _841;
  float _842;
  float _843;
  float _871;
  float _872;
  float _873;
  float _881;
  float _886;
  float _887;
  float _892;
  float _893;
  float _894;
  float _895;
  float _896;
  float _897;
  float4 _899;
  float _908;
  float _909;
  float4 _927;
  float4 _931;
  float _940;
  float _941;
  float4 _958;
  float4 _965;
  float _974;
  float _975;
  float4 _992;
  float4 _999;
  float _1008;
  float _1009;
  float4 _1026;
  float4 _1033;
  uint _1046;
  uint _1047;
  float2 _1049;
  float _1052;
  float _1054;
  uint _1058;
  bool _1060;
  float4 _1069;
  float _1076;
  bool _1078;
  float4 _1087;
  float _1099;
  float _1102;
  float _1103;
  float _1107;
  float _1108;
  float _1109;
  float _1112;
  float _1113;
  float _1118;
  float _1121;
  float _1124;
  float _1127;
  bool _1130;
  float _1132;
  float _1136;
  float _1137;
  float _1140;
  float _1141;
  float _1150;
  float _1152;
  float _1153;
  float _1164;
  float _1165;
  float _1168;
  float _1169;
  uint _1172;
  uint _1173;
  float2 _1174;
  float _1177;
  float4 _1187;
  float _1194;
  float4 _1203;
  float _1213;
  float _1214;
  float _1218;
  float _1219;
  float _1220;
  float _1223;
  float _1224;
  float _1229;
  float _1232;
  float _1235;
  float _1238;
  bool _1241;
  float _1243;
  float _1244;
  float _1247;
  float _1248;
  float _1254;
  float _1262;
  float4 _1264;
  float _1268;
  float _1273;
  float _1276;
  float _1279;
  uint _1284;
  uint _1285;
  float2 _1286;
  float _1289;
  float4 _1299;
  float _1306;
  float4 _1315;
  float _1325;
  float _1326;
  float _1330;
  float _1331;
  float _1332;
  float _1335;
  float _1336;
  float _1341;
  float _1344;
  float _1347;
  float _1350;
  bool _1353;
  float _1355;
  float _1356;
  float _1359;
  float _1360;
  float _1366;
  float _1370;
  float4 _1371;
  float _1375;
  float _1383;
  bool _1384;
  bool _1385;
  float _1387;
  float _1389;
  float _1396;
  float _1398;
  float _1399;
  float _1410;
  float _1411;
  float _1414;
  float _1415;
  uint _1418;
  uint _1419;
  float2 _1420;
  float _1423;
  float4 _1433;
  float _1440;
  float4 _1449;
  float _1459;
  float _1460;
  float _1464;
  float _1465;
  float _1466;
  float _1469;
  float _1470;
  float _1475;
  float _1478;
  float _1481;
  float _1484;
  bool _1487;
  float _1489;
  float _1490;
  float _1493;
  float _1494;
  float _1500;
  float _1504;
  float4 _1505;
  float _1509;
  float _1515;
  float _1518;
  uint _1523;
  uint _1524;
  float2 _1525;
  float _1528;
  float4 _1538;
  float _1545;
  float4 _1554;
  float _1564;
  float _1565;
  float _1569;
  float _1570;
  float _1571;
  float _1574;
  float _1575;
  float _1580;
  float _1583;
  float _1586;
  float _1589;
  bool _1592;
  float _1594;
  float _1595;
  float _1598;
  float _1599;
  float _1605;
  float _1609;
  float4 _1610;
  float _1614;
  float _1622;
  bool _1623;
  bool _1624;
  float _1626;
  float _1628;
  float _1635;
  float _1637;
  float _1638;
  float _1649;
  float _1650;
  float _1653;
  float _1654;
  uint _1657;
  uint _1658;
  float2 _1659;
  float _1662;
  float4 _1672;
  float _1679;
  float4 _1688;
  float _1698;
  float _1699;
  float _1703;
  float _1704;
  float _1705;
  float _1708;
  float _1709;
  float _1714;
  float _1717;
  float _1720;
  float _1723;
  bool _1726;
  float _1728;
  float _1729;
  float _1732;
  float _1733;
  float _1739;
  float _1743;
  float4 _1744;
  float _1748;
  float _1754;
  float _1757;
  uint _1762;
  uint _1763;
  float2 _1764;
  float _1767;
  float4 _1777;
  float _1784;
  float4 _1793;
  float _1803;
  float _1804;
  float _1808;
  float _1809;
  float _1810;
  float _1813;
  float _1814;
  float _1819;
  float _1822;
  float _1825;
  float _1828;
  bool _1831;
  float _1833;
  float _1834;
  float _1837;
  float _1838;
  float _1844;
  float _1848;
  float4 _1849;
  float _1853;
  float _1861;
  bool _1862;
  bool _1863;
  float _1865;
  float _1867;
  float _1876;
  float _1877;
  float _1888;
  float _1889;
  float _1892;
  float _1893;
  uint _1896;
  uint _1897;
  float2 _1898;
  float _1901;
  float4 _1911;
  float _1918;
  float4 _1927;
  float _1937;
  float _1938;
  float _1942;
  float _1943;
  float _1944;
  float _1947;
  float _1948;
  float _1953;
  float _1956;
  float _1959;
  float _1962;
  bool _1965;
  float _1967;
  float _1968;
  float _1971;
  float _1972;
  float _1978;
  float _1982;
  float4 _1983;
  float _1987;
  float _1993;
  float _1996;
  uint _2001;
  uint _2002;
  float2 _2003;
  float _2006;
  float4 _2016;
  float _2023;
  float4 _2032;
  float _2042;
  float _2043;
  float _2047;
  float _2048;
  float _2049;
  float _2052;
  float _2053;
  float _2058;
  float _2061;
  float _2064;
  float _2067;
  bool _2070;
  float _2072;
  float _2073;
  float _2076;
  float _2077;
  float _2083;
  float _2087;
  float4 _2088;
  float _2092;
  float _2100;
  bool _2101;
  bool _2102;
  float _2104;
  float _2106;
  float _2145;
  float _2156;
  float _2157;
  float _2163;
  float _2171;
  float _2174;
  float _2177;
  float _2182;
  float _2189;
  float _2196;
  float _2201;
  float _2204;
  float _2206;
  float _2237;
  float _2238;
  float _2239;
  float _2267;
  float _2268;
  float _2269;
  float _2295;
  float _2296;
  float _2297;
  float _2310;
  float _2311;
  float _2312;
  float _2317;
  float _2318;
  float _2319;
  float _2320;
  float _2322;
  float _2323;
  float _2328;
  float _2349;
  float _2350;
  float _2351;
  float _2373;
  float _2381;
  float _2392;
  float _2425;
  float _2426;
  float _2427;
  float _2455;
  float _2456;
  float _2457;
  float _2465;
  int __loop_jump_target = -1;
  _26 = (uint)(SV_Position.x);
  _27 = (uint)(SV_Position.y);
  _31 = (float)((uint)((uint)(_26)));
  _32 = (float)((uint)((uint)(_27)));
  _36 = frac(frac(dot(float2(_31, _32), float2(0.06711056f, 0.00583715f))) * 52.982918f);
  _48 = __3__36__0__0__g_sceneColor.Load(int3(_26, _27, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
  _54 = min(_motionBlurParam.y, 1000.0f);
  _57 = (TEXCOORD.x * 2.0f) + -1.0f;
  _58 = 1.0f - (TEXCOORD.y * 2.0f);
  _61 = __3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);  // [sem: _3__36__0__0__g_depth_sampleLod]
  _65 = max(1e-07f, _61.x);  // [sem: _3__36__0__0__g_depth_sampleLod_derived]
  _66 = _nearFarProj.x / _65;
  _67 = TEXCOORD.x + -0.5f;
  _68 = TEXCOORD.y + -0.5f;
  _78 = QuadReadLaneAt(_66, 0);
  _79 = QuadReadLaneAt(_66, 1);
  _81 = QuadReadLaneAt(_66, 2);
  _83 = QuadReadLaneAt(_66, 3);
  _94 = _textureSizeAndInvSize.z * (((float)((uint)((uint)(_26 & -2)))) + 1.0f);
  _95 = _textureSizeAndInvSize.w * (((float)((uint)((uint)(_27 & -2)))) + 1.0f);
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
      _167 = (_bufferSizeAndInvSize.z * cos(_125)) * _165;
      _169 = (_bufferSizeAndInvSize.w * sin(_125)) * _165;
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
      while(true) {
        _134 = (int)(_123) + (int)(1);
        if (!(_134 == 3)) {
          _120 = _190;
          _121 = _191;
          _122 = _192;
          _123 = _134;
          __loop_jump_target = 119;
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
        // [sem: _3__36__0__0__g_velocityTile_sampleLod]
        _238 = __3__36__0__0__g_velocityTile.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(saturate(_tileSizeAndInvSize.z * min(((_tileSizeAndInvSize.x * TEXCOORD.x) + ((_36 + -0.5f) * 0.5f)), _tileSizeAndInvSize.x)), saturate(min(((_tileSizeAndInvSize.y * TEXCOORD.y) + ((frac(frac(dot(float2((_31 + 32.665f), (_32 + 11.815f)), float2(0.06711056f, 0.00583715f))) * 52.982918f) + -0.5f) * 0.5f)), _tileSizeAndInvSize.y) * _tileSizeAndInvSize.w)), 0.0f);
        _246 = _textureSizeAndInvSize.y / _textureSizeAndInvSize.x;
        _247 = _246 * _238.w;
        _251 = max(_temporalReprojectionParams.x, _temporalReprojectionParams.w);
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
        _287 = isnan(_264) || isnan(_284);
        _289 = select(_287, 0.0f, _284);
        _293 = min((_textureSizeAndInvSize.x * 0.00026041668f), (_textureSizeAndInvSize.y * 0.00046296295f)) * 0.04f;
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
        _325 = isnan(_302) || isnan(_322);
        _327 = select(_325, 0.0f, _322);
        _331 = _297 * _54;
        _332 = _298 * _54;
        _333 = min(select(_325, 0.0f, _302), _293) * _54;
        _334 = cos(_327) * _333;
        _335 = _333 * sin(_327);
        _347 = max(0.0f, (min(sqrt((_331 * _331) + (_332 * _332)), _motionBlurParam.z) + -1.0f));
        _349 = max(0.0f, (min(sqrt((_334 * _334) + (_335 * _335)), _motionBlurParam.z) + -1.0f));
        _352 = _nearFarProj.x / _65;
        _355 = (uint)((uint)((uint)(_27)) * (uint)(1013904223)) + (uint)((uint)((uint)(_26)) * (uint)(1664525));
        if (_backgroundBlurParam1.z > 0.5f) {
          _399 = mad((_invViewProjRelative[3].z), _65, mad((_invViewProjRelative[3].y), _58, ((_invViewProjRelative[3].x) * _57))) + (_invViewProjRelative[3].w);
          _400 = (mad((_invViewProjRelative[0].z), _65, mad((_invViewProjRelative[0].y), _58, ((_invViewProjRelative[0].x) * _57))) + (_invViewProjRelative[0].w)) / _399;
          _401 = (mad((_invViewProjRelative[1].z), _65, mad((_invViewProjRelative[1].y), _58, ((_invViewProjRelative[1].x) * _57))) + (_invViewProjRelative[1].w)) / _399;
          _402 = (mad((_invViewProjRelative[2].z), _65, mad((_invViewProjRelative[2].y), _58, ((_invViewProjRelative[2].x) * _57))) + (_invViewProjRelative[2].w)) / _399;
          _412 = max(0.0f, (_volumeSize.z + -48.0f));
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
          _438 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(TEXCOORD.x, TEXCOORD.y, (_434 / _volumeSize.z)), 0.0f);
          if (_438.w < 0.9f) {
            _449 = min((((saturate(_352 * 1e-05f) * 98.0f) + 2.0f) * (1.0f - sqrt(_438.w))), 2.2f);
            _461 = _48.x;
            _462 = _48.y;
            _463 = _48.z;
            _464 = _48.w;
            _465 = ((int)(uint)((int)((_61.x < 1e-07f) || (_61.x == 1.0f))));
            _466 = 0;
            while(true) {
              _467 = (int)(_466) + (int)(((int)((uint)((uint)(((uint)((uint)(_355)) >> 16) ^ _355)) << 2)) & 28);
              _478 = ((_449 * _textureSizeAndInvSize.z) * (_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_467)) * (uint)(2))))), 63u)])) + TEXCOORD.x;
              _479 = ((_449 * _textureSizeAndInvSize.w) * (_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_467)) * (uint)(2))))), 63u)])) + TEXCOORD.y;
              _482 = __3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_478, _479), 0.0f);  // [sem: _3__36__0__0__g_depth_sampleLod]
              _486 = saturate((_482.x - _61.x) * 10000.0f);  // [sem: expr_sat]
              // [sem: _3__36__0__0__g_sceneColor_sampleLod]
              _489 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_478, _479), 0.0f);
              _503 = (_489.x + _461) + ((_48.x - _489.x) * _486);
              _505 = (_489.y + _462) + ((_48.y - _489.y) * _486);
              _507 = (_489.z + _463) + ((_48.z - _489.z) * _486);
              _509 = (_489.w + _464) + ((_48.w - _489.w) * _486);
              _514 = ((int)(uint)((int)((_482.x < 1e-07f) || (_482.x == 1.0f)))) & _465;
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
              while(true) {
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
                break;
              }
              break;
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
        if (_527 < 0.25f) {
          _536 = _textureSizeAndInvSize.z * 4.0f;
          _537 = _textureSizeAndInvSize.w * 4.0f;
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
          _559 = _218 / _exposure0.x;
          _560 = _219 / _exposure0.x;
          _561 = _220 / _exposure0.x;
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
          _617 = (float)((uint)((uint)(((uint)((uint)(_colorCorrectionColor.w)) >> 16) & 255)));
          _620 = (float)((uint)((uint)(((uint)((uint)(_colorCorrectionColor.w)) >> 8) & 255)));
          _622 = (float)((uint)((uint)(_colorCorrectionColor.w & 255)));
          _653 = _592 / max(1e-05f, select(((_617 * 0.003921569f) < 0.04045f), (_617 * 0.000303527f), exp2(log2((_617 * 0.003717127f) + 0.052132703f) * 2.4f)));
          _654 = _602 / max(1e-05f, select(((_620 * 0.003921569f) < 0.04045f), (_620 * 0.000303527f), exp2(log2((_620 * 0.003717127f) + 0.052132703f) * 2.4f)));
          _655 = _612 / max(1e-05f, select(((_622 * 0.003921569f) < 0.04045f), (_622 * 0.000303527f), exp2(log2((_622 * 0.003717127f) + 0.052132703f) * 2.4f)));
          _683 = (_colorCorrectionIntensity.w * ((_592 - _653) + (((_592 / max(1e-05f, _autoWhiteBalanceColor.x)) - _592) * 0.75f))) + _653;
          _684 = (_colorCorrectionIntensity.w * ((_602 - _654) + (((_602 / max(1e-05f, _autoWhiteBalanceColor.y)) - _602) * 0.75f))) + _654;
          _685 = (((_612 - _655) + (((_612 / max(1e-05f, _autoWhiteBalanceColor.z)) - _612) * 0.75f)) * _colorCorrectionIntensity.w) + _655;
          _711 = select((_adaptationTintColor.x <= 0.0031308f), (_adaptationTintColor.x * 12.92f), (((pow(_adaptationTintColor.x, 0.41666666f)) * 1.055f) + -0.055f));
          _712 = select((_adaptationTintColor.y <= 0.0031308f), (_adaptationTintColor.y * 12.92f), (((pow(_adaptationTintColor.y, 0.41666666f)) * 1.055f) + -0.055f));
          _713 = select((_adaptationTintColor.z <= 0.0031308f), (_adaptationTintColor.z * 12.92f), (((pow(_adaptationTintColor.z, 0.41666666f)) * 1.055f) + -0.055f));
          _726 = ((_712 * 0.33951f) + (_711 * 0.61312f)) + (_713 * 0.04737f);
          _727 = ((_712 * 0.91636f) + (_711 * 0.0702f)) + (_713 * 0.01345f);
          _728 = ((_712 * 0.10958f) + (_711 * 0.02062f)) + (_713 * 0.8698f);
          _733 = max(dot(float3(_726, _727, _728), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
          _734 = (_726 * _683) / _733;
          _735 = (_727 * _684) / _733;
          _736 = (_728 * _685) / _733;
          _738 = saturate(_adaptationTintColor.w);  // [sem: expr_sat]
          _739 = dot(float3(_683, _684, _685), float3(0.212671f, 0.71516f, 0.072169f));
          _744 = max(dot(float3(_734, _735, _736), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
          _765 = -0.0f - min(0.0f, (-0.0f - (_683 + ((((_739 * _734) / _744) - _683) * _738))));
          _766 = -0.0f - min(0.0f, (-0.0f - (_684 + ((((_739 * _735) / _744) - _684) * _738))));
          _767 = -0.0f - min(0.0f, (-0.0f - (_685 + ((((_739 * _736) / _744) - _685) * _738))));
          _789 = min(max((9000.0f - (5000.0f / (exp2(exp2(log2(abs((_time.w * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f))), 1000.0f), 40000.0f) * 0.01f;
          if (!(_789 <= 66.0f)) {
            _797 = log2(_789 + -60.0f);
            _806 = (exp2(_797 * -0.075514846f) * 1.1298909f);
            _807 = saturate(exp2(_797 * -0.13320476f) * 1.2929362f);  // [sem: expr_sat]
          } else {
            _806 = ((log2(_789) * 0.27038395f) + -0.6318414f);
            _807 = 1.0f;  // [sem: expr_sat]
          }
          _808 = saturate(_806);  // [sem: _806_sat]
          if (!(_789 >= 66.0f)) {
            if (!(_789 <= 19.0f)) {
              _819 = saturate((log2(_789 + -10.0f) * 0.37652227f) + -1.1962541f);  // [sem: expr_sat]
            } else {
              _819 = 0.0f;  // [sem: expr_sat]
            }
          } else {
            _819 = 1.0f;  // [sem: expr_sat]
          }
          _841 = select((_807 < 0.04045f), (_807 * 0.07739938f), exp2(log2((_807 + 0.055f) * 0.94786733f) * 2.4f));
          _842 = select((_808 < 0.04045f), (_808 * 0.07739938f), exp2(log2((_808 + 0.055f) * 0.94786733f) * 2.4f));
          _843 = select((_819 < 0.04045f), (_819 * 0.07739938f), exp2(log2((_819 + 0.055f) * 0.94786733f) * 2.4f));
          _871 = _765 / max(1e-05f, ((((((_841 * 0.61312f) + -1.0f) + (_842 * 0.33951f)) + (_843 * 0.04737f)) * _renderParam.y) + 1.0f));
          _872 = _766 / max(1e-05f, ((((((_841 * 0.0702f) + -1.0f) + (_842 * 0.91636f)) + (_843 * 0.01345f)) * _renderParam.y) + 1.0f));
          _873 = _767 / max(1e-05f, ((((((_841 * 0.02062f) + -1.0f) + (_842 * 0.10958f)) + (_843 * 0.8698f)) * _renderParam.y) + 1.0f));
          _881 = ((max(max(_765, _766), _767) + min(min(_765, _766), _767)) * 0.5f) / max(1e-05f, ((max(max(_871, _872), _873) + min(min(_871, _872), _873)) * 0.5f));
          _2470 = (_881 * _871);
          _2471 = (_881 * _872);
          _2472 = (_881 * _873);
        } else {
          _886 = _textureSizeAndInvSize.z * 0.5f;
          _887 = _textureSizeAndInvSize.w * 0.5f;
          _892 = (_textureSizeAndInvSize.x + -0.5f) * _textureSizeAndInvSize.z;
          _893 = (_textureSizeAndInvSize.y + -0.5f) * _textureSizeAndInvSize.w;
          _894 = _textureSizeAndInvSize.z * _331;
          _895 = _textureSizeAndInvSize.w * _332;
          _896 = -0.0f - _894;
          _897 = -0.0f - _895;
          // [sem: _3__36__0__0__g_glareResult_sampleLod]
          _899 = __3__36__0__0__g_glareResult.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
          if ((_349 * _349) > (_527 * 0.4f)) {
            _908 = _36 * 0.25f;
            _909 = (1.0f - _36) * 0.25f;
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _927 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_894 * _908) + TEXCOORD.x), _886), _892), min(max(((_895 * _908) + TEXCOORD.y), _887), _893)), 0.0f);
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _931 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_909 * _896) + TEXCOORD.x), _886), _892), min(max(((_909 * _897) + TEXCOORD.y), _887), _893)), 0.0f);
            _940 = (_36 + 1.0f) * 0.25f;
            _941 = (2.0f - _36) * 0.25f;
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _958 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_894 * _940) + TEXCOORD.x), _886), _892), min(max(((_895 * _940) + TEXCOORD.y), _887), _893)), 0.0f);
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _965 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_941 * _896) + TEXCOORD.x), _886), _892), min(max(((_941 * _897) + TEXCOORD.y), _887), _893)), 0.0f);
            _974 = (_36 + 2.0f) * 0.25f;
            _975 = (3.0f - _36) * 0.25f;
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _992 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_894 * _974) + TEXCOORD.x), _886), _892), min(max(((_895 * _974) + TEXCOORD.y), _887), _893)), 0.0f);
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _999 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_975 * _896) + TEXCOORD.x), _886), _892), min(max(((_975 * _897) + TEXCOORD.y), _887), _893)), 0.0f);
            _1008 = (_36 + 3.0f) * 0.25f;
            _1009 = (4.0f - _36) * 0.25f;
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _1026 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_894 * _1008) + TEXCOORD.x), _886), _892), min(max(((_895 * _1008) + TEXCOORD.y), _887), _893)), 0.0f);
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _1033 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_1009 * _896) + TEXCOORD.x), _886), _892), min(max(((_1009 * _897) + TEXCOORD.y), _887), _893)), 0.0f);
            _2153 = ((((((((_931.x + _927.x) + _958.x) + _965.x) + _992.x) + _999.x) + _1026.x) + _1033.x) * 0.125f);
            _2154 = ((((((((_931.y + _927.y) + _958.y) + _965.y) + _992.y) + _999.y) + _1026.y) + _1033.y) * 0.125f);
            _2155 = ((((((((_931.z + _927.z) + _958.z) + _965.z) + _992.z) + _999.z) + _1026.z) + _1033.z) * 0.125f);
          } else {
            _1046 = (uint)(_textureSizeAndInvSize.x * TEXCOORD.x);
            _1047 = (uint)(_textureSizeAndInvSize.y * TEXCOORD.y);
            _1049 = __3__36__0__0__g_velocity.Load(int3(_1046, _1047, 0));  // [sem: _3__36__0__0__g_velocity_load]
            _1052 = _1049.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
            _1054 = (_textureSizeAndInvSize.y / _textureSizeAndInvSize.x) * _motionBlurParam.x;
            _1058 = (uint)(_backgroundBlurParam1.w);
            _1060 = ((_1058 & 1) == 0);
            if (!_1060) {
              // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
              _1069 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1046)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1047)))) * 0.5f))), 0));
              _1074 = (_1069.x + _1052);
              _1075 = _1069.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
            } else {
              _1074 = _1052;
              _1075 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
            }
            _1076 = _1075 - (_1054 * _1049.y);
            _1078 = ((_1058 & 2) == 0);
            if (!_1078) {
              // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
              _1087 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1046)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1047)))) * 0.25f))), 0));
              _1093 = (_1087.x + _1074);
              _1094 = (_1087.y + _1076);
            } else {
              _1093 = _1074;
              _1094 = _1076;
            }
            _1099 = -0.0f - max(_temporalReprojectionParams.x, _temporalReprojectionParams.w);
            _1102 = (_1093 * _1099) + _1093;
            _1103 = (_1094 * _1099) + _1094;
            _1107 = sqrt((_1102 * _1102) + (_1103 * _1103));
            _1108 = abs(_1103);
            _1109 = abs(_1102);
            _1112 = min(_1109, _1108) / max(_1109, _1108);
            _1113 = _1112 * _1112;
            _1118 = ((((_1113 * 0.0872929f) + -0.301895f) * _1113) + 1.0f) * _1112;
            _1121 = select((_1108 > _1109), (1.5707964f - _1118), _1118);
            _1124 = select((_1102 < 0.0f), (3.1415927f - _1121), _1121);
            _1127 = select((_1103 < 0.0f), (-0.0f - _1124), _1124);
            _1130 = isnan(_1107) || isnan(_1127);
            _1132 = select(_1130, 0.0f, _1127);
            _1136 = min((_textureSizeAndInvSize.x * 0.00026041668f), (_textureSizeAndInvSize.y * 0.00046296295f)) * 0.04f;
            _1137 = min(select(_1130, 0.0f, _1107), _1136);
            _1140 = cos(_1132) * _1137;
            _1141 = sin(_1132) * _1137;
            _1150 = 4.0f / _347;
            _1152 = _36 * 0.25f;
            _1153 = (1.0f - _36) * 0.25f;
            _1164 = min(max(((_894 * _1152) + TEXCOORD.x), _886), _892);
            _1165 = min(max(((_895 * _1152) + TEXCOORD.y), _887), _893);
            _1168 = min(max(((_1153 * _896) + TEXCOORD.x), _886), _892);
            _1169 = min(max(((_1153 * _897) + TEXCOORD.y), _887), _893);
            _1172 = (uint)(_1164 * _textureSizeAndInvSize.x);
            _1173 = (uint)(_1165 * _textureSizeAndInvSize.y);
            _1174 = __3__36__0__0__g_velocity.Load(int3(_1172, _1173, 0));  // [sem: _3__36__0__0__g_velocity_load]
            _1177 = _1174.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
            if (!_1060) {
              // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
              _1187 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1172)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1173)))) * 0.5f))), 0));
              _1192 = (_1187.x + _1177);
              _1193 = _1187.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
            } else {
              _1192 = _1177;
              _1193 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
            }
            _1194 = _1193 - (_1054 * _1174.y);
            if (!_1078) {
              // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
              _1203 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1172)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1173)))) * 0.25f))), 0));
              _1209 = (_1203.x + _1192);
              _1210 = (_1203.y + _1194);
            } else {
              _1209 = _1192;
              _1210 = _1194;
            }
            _1213 = (_1209 * _1099) + _1209;
            _1214 = (_1210 * _1099) + _1210;
            _1218 = sqrt((_1214 * _1214) + (_1213 * _1213));
            _1219 = abs(_1214);
            _1220 = abs(_1213);
            _1223 = min(_1220, _1219) / max(_1220, _1219);
            _1224 = _1223 * _1223;
            _1229 = ((((_1224 * 0.0872929f) + -0.301895f) * _1224) + 1.0f) * _1223;
            _1232 = select((_1219 > _1220), (1.5707964f - _1229), _1229);
            _1235 = select((_1213 < 0.0f), (3.1415927f - _1232), _1232);
            _1238 = select((_1214 < 0.0f), (-0.0f - _1235), _1235);
            _1241 = isnan(_1218) || isnan(_1238);
            _1243 = select(_1241, 0.0f, _1238);
            _1244 = min(select(_1241, 0.0f, _1218), _1136);
            _1247 = cos(_1243) * _1244;
            _1248 = sin(_1243) * _1244;
            _1254 = min((sqrt((_1247 * _1247) + (_1248 * _1248)) * _54), _motionBlurParam.z);
            _1262 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1164, _1165), 0.0f))).x));
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _1264 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1164, _1165), 0.0f);
            _1268 = _1262 - _352;
            _1273 = _1150 * max(0.0f, (min((sqrt((_1140 * _1140) + (_1141 * _1141)) * _54), _motionBlurParam.z) + -1.0f));
            _1276 = max((_36 + -1.0f), 0.0f);
            _1279 = saturate(_1273 - _1276);  // [sem: expr_sat]
            _1284 = (uint)(_1168 * _textureSizeAndInvSize.x);
            _1285 = (uint)(_1169 * _textureSizeAndInvSize.y);
            _1286 = __3__36__0__0__g_velocity.Load(int3(_1284, _1285, 0));  // [sem: _3__36__0__0__g_velocity_load]
            _1289 = _1286.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
            if (!_1060) {
              // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
              _1299 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1284)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1285)))) * 0.5f))), 0));
              _1304 = (_1299.x + _1289);
              _1305 = _1299.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
            } else {
              _1304 = _1289;
              _1305 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
            }
            _1306 = _1305 - (_1054 * _1286.y);
            if (!_1078) {
              // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
              _1315 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1284)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1285)))) * 0.25f))), 0));
              _1321 = (_1315.x + _1304);
              _1322 = (_1315.y + _1306);
            } else {
              _1321 = _1304;
              _1322 = _1306;
            }
            _1325 = (_1321 * _1099) + _1321;
            _1326 = (_1322 * _1099) + _1322;
            _1330 = sqrt((_1326 * _1326) + (_1325 * _1325));
            _1331 = abs(_1326);
            _1332 = abs(_1325);
            _1335 = min(_1332, _1331) / max(_1332, _1331);
            _1336 = _1335 * _1335;
            _1341 = ((((_1336 * 0.0872929f) + -0.301895f) * _1336) + 1.0f) * _1335;
            _1344 = select((_1331 > _1332), (1.5707964f - _1341), _1341);
            _1347 = select((_1325 < 0.0f), (3.1415927f - _1344), _1344);
            _1350 = select((_1326 < 0.0f), (-0.0f - _1347), _1347);
            _1353 = isnan(_1330) || isnan(_1350);
            _1355 = select(_1353, 0.0f, _1350);
            _1356 = min(select(_1353, 0.0f, _1330), _1136);
            _1359 = cos(_1355) * _1356;
            _1360 = sin(_1355) * _1356;
            _1366 = min((sqrt((_1359 * _1359) + (_1360 * _1360)) * _54), _motionBlurParam.z);
            _1370 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1168, _1169), 0.0f))).x));
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _1371 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1168, _1169), 0.0f);
            _1375 = _1370 - _352;
            _1383 = dot(float2(saturate(_1375 + 0.5f), saturate(0.5f - _1375)), float2(_1279, saturate((_1366 * _1150) - _1276)));
            _1384 = (_1262 > _1370);
            _1385 = (_1366 > _1254);
            _1387 = select((_1385 && _1384), _1383, dot(float2(saturate(_1268 + 0.5f), saturate(0.5f - _1268)), float2(_1279, saturate((_1254 * _1150) - _1276))));
            _1389 = select((_1385 || _1384), _1383, _1387);
            _1396 = _36 + 1.0f;
            _1398 = _1396 * 0.25f;
            _1399 = (2.0f - _36) * 0.25f;
            _1410 = min(max(((_894 * _1398) + TEXCOORD.x), _886), _892);
            _1411 = min(max(((_895 * _1398) + TEXCOORD.y), _887), _893);
            _1414 = min(max(((_1399 * _896) + TEXCOORD.x), _886), _892);
            _1415 = min(max(((_1399 * _897) + TEXCOORD.y), _887), _893);
            _1418 = (uint)(_1410 * _textureSizeAndInvSize.x);
            _1419 = (uint)(_1411 * _textureSizeAndInvSize.y);
            _1420 = __3__36__0__0__g_velocity.Load(int3(_1418, _1419, 0));  // [sem: _3__36__0__0__g_velocity_load]
            _1423 = _1420.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
            if (!_1060) {
              // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
              _1433 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1418)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1419)))) * 0.5f))), 0));
              _1438 = (_1433.x + _1423);
              _1439 = _1433.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
            } else {
              _1438 = _1423;
              _1439 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
            }
            _1440 = _1439 - (_1054 * _1420.y);
            if (!_1078) {
              // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
              _1449 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1418)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1419)))) * 0.25f))), 0));
              _1455 = (_1449.x + _1438);
              _1456 = (_1449.y + _1440);
            } else {
              _1455 = _1438;
              _1456 = _1440;
            }
            _1459 = (_1455 * _1099) + _1455;
            _1460 = (_1456 * _1099) + _1456;
            _1464 = sqrt((_1460 * _1460) + (_1459 * _1459));
            _1465 = abs(_1460);
            _1466 = abs(_1459);
            _1469 = min(_1466, _1465) / max(_1466, _1465);
            _1470 = _1469 * _1469;
            _1475 = ((((_1470 * 0.0872929f) + -0.301895f) * _1470) + 1.0f) * _1469;
            _1478 = select((_1465 > _1466), (1.5707964f - _1475), _1475);
            _1481 = select((_1459 < 0.0f), (3.1415927f - _1478), _1478);
            _1484 = select((_1460 < 0.0f), (-0.0f - _1481), _1481);
            _1487 = isnan(_1464) || isnan(_1484);
            _1489 = select(_1487, 0.0f, _1484);
            _1490 = min(select(_1487, 0.0f, _1464), _1136);
            _1493 = cos(_1489) * _1490;
            _1494 = sin(_1489) * _1490;
            _1500 = min((sqrt((_1493 * _1493) + (_1494 * _1494)) * _54), _motionBlurParam.z);
            _1504 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1410, _1411), 0.0f))).x));
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _1505 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1410, _1411), 0.0f);
            _1509 = _1504 - _352;
            _1515 = max(_36, 0.0f);
            _1518 = saturate(_1273 - _1515);  // [sem: expr_sat]
            _1523 = (uint)(_1414 * _textureSizeAndInvSize.x);
            _1524 = (uint)(_1415 * _textureSizeAndInvSize.y);
            _1525 = __3__36__0__0__g_velocity.Load(int3(_1523, _1524, 0));  // [sem: _3__36__0__0__g_velocity_load]
            _1528 = _1525.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
            if (!_1060) {
              // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
              _1538 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1523)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1524)))) * 0.5f))), 0));
              _1543 = (_1538.x + _1528);
              _1544 = _1538.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
            } else {
              _1543 = _1528;
              _1544 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
            }
            _1545 = _1544 - (_1054 * _1525.y);
            if (!_1078) {
              // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
              _1554 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1523)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1524)))) * 0.25f))), 0));
              _1560 = (_1554.x + _1543);
              _1561 = (_1554.y + _1545);
            } else {
              _1560 = _1543;
              _1561 = _1545;
            }
            _1564 = (_1560 * _1099) + _1560;
            _1565 = (_1561 * _1099) + _1561;
            _1569 = sqrt((_1565 * _1565) + (_1564 * _1564));
            _1570 = abs(_1565);
            _1571 = abs(_1564);
            _1574 = min(_1571, _1570) / max(_1571, _1570);
            _1575 = _1574 * _1574;
            _1580 = ((((_1575 * 0.0872929f) + -0.301895f) * _1575) + 1.0f) * _1574;
            _1583 = select((_1570 > _1571), (1.5707964f - _1580), _1580);
            _1586 = select((_1564 < 0.0f), (3.1415927f - _1583), _1583);
            _1589 = select((_1565 < 0.0f), (-0.0f - _1586), _1586);
            _1592 = isnan(_1569) || isnan(_1589);
            _1594 = select(_1592, 0.0f, _1589);
            _1595 = min(select(_1592, 0.0f, _1569), _1136);
            _1598 = cos(_1594) * _1595;
            _1599 = sin(_1594) * _1595;
            _1605 = min((sqrt((_1598 * _1598) + (_1599 * _1599)) * _54), _motionBlurParam.z);
            _1609 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1414, _1415), 0.0f))).x));
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _1610 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1414, _1415), 0.0f);
            _1614 = _1609 - _352;
            _1622 = dot(float2(saturate(_1614 + 0.5f), saturate(0.5f - _1614)), float2(_1518, saturate((_1605 * _1150) - _1515)));
            _1623 = (_1504 > _1609);
            _1624 = (_1605 > _1500);
            _1626 = select((_1624 && _1623), _1622, dot(float2(saturate(_1509 + 0.5f), saturate(0.5f - _1509)), float2(_1518, saturate((_1500 * _1150) - _1515))));
            _1628 = select((_1624 || _1623), _1622, _1626);
            _1635 = _36 + 2.0f;
            _1637 = _1635 * 0.25f;
            _1638 = (3.0f - _36) * 0.25f;
            _1649 = min(max(((_894 * _1637) + TEXCOORD.x), _886), _892);
            _1650 = min(max(((_895 * _1637) + TEXCOORD.y), _887), _893);
            _1653 = min(max(((_1638 * _896) + TEXCOORD.x), _886), _892);
            _1654 = min(max(((_1638 * _897) + TEXCOORD.y), _887), _893);
            _1657 = (uint)(_1649 * _textureSizeAndInvSize.x);
            _1658 = (uint)(_1650 * _textureSizeAndInvSize.y);
            _1659 = __3__36__0__0__g_velocity.Load(int3(_1657, _1658, 0));  // [sem: _3__36__0__0__g_velocity_load]
            _1662 = _1659.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
            if (!_1060) {
              // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
              _1672 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1657)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1658)))) * 0.5f))), 0));
              _1677 = (_1672.x + _1662);
              _1678 = _1672.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
            } else {
              _1677 = _1662;
              _1678 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
            }
            _1679 = _1678 - (_1054 * _1659.y);
            if (!_1078) {
              // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
              _1688 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1657)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1658)))) * 0.25f))), 0));
              _1694 = (_1688.x + _1677);
              _1695 = (_1688.y + _1679);
            } else {
              _1694 = _1677;
              _1695 = _1679;
            }
            _1698 = (_1694 * _1099) + _1694;
            _1699 = (_1695 * _1099) + _1695;
            _1703 = sqrt((_1699 * _1699) + (_1698 * _1698));
            _1704 = abs(_1699);
            _1705 = abs(_1698);
            _1708 = min(_1705, _1704) / max(_1705, _1704);
            _1709 = _1708 * _1708;
            _1714 = ((((_1709 * 0.0872929f) + -0.301895f) * _1709) + 1.0f) * _1708;
            _1717 = select((_1704 > _1705), (1.5707964f - _1714), _1714);
            _1720 = select((_1698 < 0.0f), (3.1415927f - _1717), _1717);
            _1723 = select((_1699 < 0.0f), (-0.0f - _1720), _1720);
            _1726 = isnan(_1703) || isnan(_1723);
            _1728 = select(_1726, 0.0f, _1723);
            _1729 = min(select(_1726, 0.0f, _1703), _1136);
            _1732 = cos(_1728) * _1729;
            _1733 = sin(_1728) * _1729;
            _1739 = min((sqrt((_1732 * _1732) + (_1733 * _1733)) * _54), _motionBlurParam.z);
            _1743 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1649, _1650), 0.0f))).x));
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _1744 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1649, _1650), 0.0f);
            _1748 = _1743 - _352;
            _1754 = max(_1396, 0.0f);
            _1757 = saturate(_1273 - _1754);  // [sem: expr_sat]
            _1762 = (uint)(_1653 * _textureSizeAndInvSize.x);
            _1763 = (uint)(_1654 * _textureSizeAndInvSize.y);
            _1764 = __3__36__0__0__g_velocity.Load(int3(_1762, _1763, 0));  // [sem: _3__36__0__0__g_velocity_load]
            _1767 = _1764.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
            if (!_1060) {
              // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
              _1777 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1762)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1763)))) * 0.5f))), 0));
              _1782 = (_1777.x + _1767);
              _1783 = _1777.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
            } else {
              _1782 = _1767;
              _1783 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
            }
            _1784 = _1783 - (_1054 * _1764.y);
            if (!_1078) {
              // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
              _1793 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1762)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1763)))) * 0.25f))), 0));
              _1799 = (_1793.x + _1782);
              _1800 = (_1793.y + _1784);
            } else {
              _1799 = _1782;
              _1800 = _1784;
            }
            _1803 = (_1799 * _1099) + _1799;
            _1804 = (_1800 * _1099) + _1800;
            _1808 = sqrt((_1804 * _1804) + (_1803 * _1803));
            _1809 = abs(_1804);
            _1810 = abs(_1803);
            _1813 = min(_1810, _1809) / max(_1810, _1809);
            _1814 = _1813 * _1813;
            _1819 = ((((_1814 * 0.0872929f) + -0.301895f) * _1814) + 1.0f) * _1813;
            _1822 = select((_1809 > _1810), (1.5707964f - _1819), _1819);
            _1825 = select((_1803 < 0.0f), (3.1415927f - _1822), _1822);
            _1828 = select((_1804 < 0.0f), (-0.0f - _1825), _1825);
            _1831 = isnan(_1808) || isnan(_1828);
            _1833 = select(_1831, 0.0f, _1828);
            _1834 = min(select(_1831, 0.0f, _1808), _1136);
            _1837 = cos(_1833) * _1834;
            _1838 = sin(_1833) * _1834;
            _1844 = min((sqrt((_1837 * _1837) + (_1838 * _1838)) * _54), _motionBlurParam.z);
            _1848 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1653, _1654), 0.0f))).x));
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _1849 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1653, _1654), 0.0f);
            _1853 = _1848 - _352;
            _1861 = dot(float2(saturate(_1853 + 0.5f), saturate(0.5f - _1853)), float2(_1757, saturate((_1844 * _1150) - _1754)));
            _1862 = (_1743 > _1848);
            _1863 = (_1844 > _1739);
            _1865 = select((_1863 && _1862), _1861, dot(float2(saturate(_1748 + 0.5f), saturate(0.5f - _1748)), float2(_1757, saturate((_1739 * _1150) - _1754))));
            _1867 = select((_1863 || _1862), _1861, _1865);
            _1876 = (_36 + 3.0f) * 0.25f;
            _1877 = (4.0f - _36) * 0.25f;
            _1888 = min(max(((_894 * _1876) + TEXCOORD.x), _886), _892);
            _1889 = min(max(((_895 * _1876) + TEXCOORD.y), _887), _893);
            _1892 = min(max(((_1877 * _896) + TEXCOORD.x), _886), _892);
            _1893 = min(max(((_1877 * _897) + TEXCOORD.y), _887), _893);
            _1896 = (uint)(_1888 * _textureSizeAndInvSize.x);
            _1897 = (uint)(_1889 * _textureSizeAndInvSize.y);
            _1898 = __3__36__0__0__g_velocity.Load(int3(_1896, _1897, 0));  // [sem: _3__36__0__0__g_velocity_load]
            _1901 = _1898.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
            if (!_1060) {
              // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
              _1911 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1896)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1897)))) * 0.5f))), 0));
              _1916 = (_1911.x + _1901);
              _1917 = _1911.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
            } else {
              _1916 = _1901;
              _1917 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
            }
            _1918 = _1917 - (_1054 * _1898.y);
            if (!_1078) {
              // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
              _1927 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1896)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1897)))) * 0.25f))), 0));
              _1933 = (_1927.x + _1916);
              _1934 = (_1927.y + _1918);
            } else {
              _1933 = _1916;
              _1934 = _1918;
            }
            _1937 = (_1933 * _1099) + _1933;
            _1938 = (_1934 * _1099) + _1934;
            _1942 = sqrt((_1938 * _1938) + (_1937 * _1937));
            _1943 = abs(_1938);
            _1944 = abs(_1937);
            _1947 = min(_1944, _1943) / max(_1944, _1943);
            _1948 = _1947 * _1947;
            _1953 = ((((_1948 * 0.0872929f) + -0.301895f) * _1948) + 1.0f) * _1947;
            _1956 = select((_1943 > _1944), (1.5707964f - _1953), _1953);
            _1959 = select((_1937 < 0.0f), (3.1415927f - _1956), _1956);
            _1962 = select((_1938 < 0.0f), (-0.0f - _1959), _1959);
            _1965 = isnan(_1942) || isnan(_1962);
            _1967 = select(_1965, 0.0f, _1962);
            _1968 = min(select(_1965, 0.0f, _1942), _1136);
            _1971 = cos(_1967) * _1968;
            _1972 = sin(_1967) * _1968;
            _1978 = min((sqrt((_1971 * _1971) + (_1972 * _1972)) * _54), _motionBlurParam.z);
            _1982 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1888, _1889), 0.0f))).x));
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _1983 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1888, _1889), 0.0f);
            _1987 = _1982 - _352;
            _1993 = max(_1635, 0.0f);
            _1996 = saturate(_1273 - _1993);  // [sem: expr_sat]
            _2001 = (uint)(_1892 * _textureSizeAndInvSize.x);
            _2002 = (uint)(_1893 * _textureSizeAndInvSize.y);
            _2003 = __3__36__0__0__g_velocity.Load(int3(_2001, _2002, 0));  // [sem: _3__36__0__0__g_velocity_load]
            _2006 = _2003.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
            if (!_1060) {
              // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
              _2016 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_2001)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_2002)))) * 0.5f))), 0));
              _2021 = (_2016.x + _2006);
              _2022 = _2016.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
            } else {
              _2021 = _2006;
              _2022 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
            }
            _2023 = _2022 - (_1054 * _2003.y);
            if (!_1078) {
              // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
              _2032 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_2001)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_2002)))) * 0.25f))), 0));
              _2038 = (_2032.x + _2021);
              _2039 = (_2032.y + _2023);
            } else {
              _2038 = _2021;
              _2039 = _2023;
            }
            _2042 = (_2038 * _1099) + _2038;
            _2043 = (_2039 * _1099) + _2039;
            _2047 = sqrt((_2043 * _2043) + (_2042 * _2042));
            _2048 = abs(_2043);
            _2049 = abs(_2042);
            _2052 = min(_2049, _2048) / max(_2049, _2048);
            _2053 = _2052 * _2052;
            _2058 = ((((_2053 * 0.0872929f) + -0.301895f) * _2053) + 1.0f) * _2052;
            _2061 = select((_2048 > _2049), (1.5707964f - _2058), _2058);
            _2064 = select((_2042 < 0.0f), (3.1415927f - _2061), _2061);
            _2067 = select((_2043 < 0.0f), (-0.0f - _2064), _2064);
            _2070 = isnan(_2047) || isnan(_2067);
            _2072 = select(_2070, 0.0f, _2067);
            _2073 = min(select(_2070, 0.0f, _2047), _1136);
            _2076 = cos(_2072) * _2073;
            _2077 = sin(_2072) * _2073;
            _2083 = min((sqrt((_2076 * _2076) + (_2077 * _2077)) * _54), _motionBlurParam.z);
            _2087 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1892, _1893), 0.0f))).x));
            // [sem: _3__36__0__0__g_sceneColor_sampleLod]
            _2088 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1892, _1893), 0.0f);
            _2092 = _2087 - _352;
            _2100 = dot(float2(saturate(_2092 + 0.5f), saturate(0.5f - _2092)), float2(_1996, saturate((_2083 * _1150) - _1993)));
            _2101 = (_1982 > _2087);
            _2102 = (_2083 > _1978);
            _2104 = select((_2102 && _2101), _2100, dot(float2(saturate(_1987 + 0.5f), saturate(0.5f - _1987)), float2(_1996, saturate((_1978 * _1150) - _1993))));
            _2106 = select((_2102 || _2101), _2100, _2104);
            _2145 = 1.0f - ((((((((_1389 + _1387) + _1626) + _1628) + _1865) + _1867) + _2104) + _2106) * 0.125f);
            _2153 = ((_2145 * _523) + (((((((((_1389 * _1371.x) + (_1387 * _1264.x)) + (_1626 * _1505.x)) + (_1628 * _1610.x)) + (_1865 * _1744.x)) + (_1867 * _1849.x)) + (_2104 * _1983.x)) + (_2106 * _2088.x)) * 0.125f));
            _2154 = ((_2145 * _524) + (((((((((_1389 * _1371.y) + (_1387 * _1264.y)) + (_1626 * _1505.y)) + (_1628 * _1610.y)) + (_1865 * _1744.y)) + (_1867 * _1849.y)) + (_2104 * _1983.y)) + (_2106 * _2088.y)) * 0.125f));
            _2155 = ((_2145 * _525) + (((((((((_1389 * _1371.z) + (_1387 * _1264.z)) + (_1626 * _1505.z)) + (_1628 * _1610.z)) + (_1865 * _1744.z)) + (_1867 * _1849.z)) + (_2104 * _1983.z)) + (_2106 * _2088.z)) * 0.125f));
          }
          _2156 = _297 * 2.0f;
          _2157 = _298 * 2.0f;
          _2163 = saturate(sqrt((_2156 * _2156) + (_2157 * _2157)) * 25.0f);  // [sem: expr_sat]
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
          //              bloom sample _899, so the bloom sample is decoded into its own locals here, scaled
          //              by the BloomStrength block, and recombined with the untouched native specular
          //              addend in the block after it.
          float _bloomDecodeExp2 = (IMPROVED_AUTO_EXPOSURE >= 1) ? max(_exposure4.z, 0.001f) : _exposure0.x;
          float _rndx_bloom2x = _899.x / _bloomDecodeExp2;  // [sem: _3__36__0__0__g_glareResult_sampleLod_derived]
          float _rndx_bloom2y = _899.y / _bloomDecodeExp2;  // [sem: _3__36__0__0__g_glareResult_sampleLod_derived]
          float _rndx_bloom2z = _899.z / _bloomDecodeExp2;  // [sem: _3__36__0__0__g_glareResult_sampleLod_derived]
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
            _2171 = (_220 / _exposure0.x) + _rndx_bloom2z;
            _2174 = (_219 / _exposure0.x) + _rndx_bloom2y;
            _2177 = (_218 / _exposure0.x) + _rndx_bloom2x;
          } else {
            _2171 = (_220 + _899.z) / _exposure0.x;
            _2174 = (_219 + _899.y) / _exposure0.x;
            _2177 = (_218 + _899.x) / _exposure0.x;
          }
          // RenoDX: <<< [Patch: BloomExposureDecodeMatch]
          _2182 = ((((_2163 * (_2153 - _523)) + _523) + (_2177 * 0.61312f)) + (_2174 * 0.33951f)) + (_2171 * 0.04737f);
          _2189 = ((((_2163 * (_2154 - _524)) + _524) + (_2177 * 0.0702f)) + (_2174 * 0.91636f)) + (_2171 * 0.01345f);
          _2196 = ((((_2163 * (_2155 - _525)) + _525) + (_2177 * 0.02062f)) + (_2174 * 0.10958f)) + (_2171 * 0.8698f);
          _2201 = (float)((uint)((uint)(((uint)((uint)(_colorCorrectionColor.w)) >> 16) & 255)));
          _2204 = (float)((uint)((uint)(((uint)((uint)(_colorCorrectionColor.w)) >> 8) & 255)));
          _2206 = (float)((uint)((uint)(_colorCorrectionColor.w & 255)));
          _2237 = _2182 / max(1e-05f, select(((_2201 * 0.003921569f) < 0.04045f), (_2201 * 0.000303527f), exp2(log2((_2201 * 0.003717127f) + 0.052132703f) * 2.4f)));
          _2238 = _2189 / max(1e-05f, select(((_2204 * 0.003921569f) < 0.04045f), (_2204 * 0.000303527f), exp2(log2((_2204 * 0.003717127f) + 0.052132703f) * 2.4f)));
          _2239 = _2196 / max(1e-05f, select(((_2206 * 0.003921569f) < 0.04045f), (_2206 * 0.000303527f), exp2(log2((_2206 * 0.003717127f) + 0.052132703f) * 2.4f)));
          _2267 = (_colorCorrectionIntensity.w * ((_2182 - _2237) + (((_2182 / max(1e-05f, _autoWhiteBalanceColor.x)) - _2182) * 0.75f))) + _2237;
          _2268 = (_colorCorrectionIntensity.w * ((_2189 - _2238) + (((_2189 / max(1e-05f, _autoWhiteBalanceColor.y)) - _2189) * 0.75f))) + _2238;
          _2269 = (((_2196 - _2239) + (((_2196 / max(1e-05f, _autoWhiteBalanceColor.z)) - _2196) * 0.75f)) * _colorCorrectionIntensity.w) + _2239;
          _2295 = select((_adaptationTintColor.x <= 0.0031308f), (_adaptationTintColor.x * 12.92f), (((pow(_adaptationTintColor.x, 0.41666666f)) * 1.055f) + -0.055f));
          _2296 = select((_adaptationTintColor.y <= 0.0031308f), (_adaptationTintColor.y * 12.92f), (((pow(_adaptationTintColor.y, 0.41666666f)) * 1.055f) + -0.055f));
          _2297 = select((_adaptationTintColor.z <= 0.0031308f), (_adaptationTintColor.z * 12.92f), (((pow(_adaptationTintColor.z, 0.41666666f)) * 1.055f) + -0.055f));
          _2310 = ((_2296 * 0.33951f) + (_2295 * 0.61312f)) + (_2297 * 0.04737f);
          _2311 = ((_2296 * 0.91636f) + (_2295 * 0.0702f)) + (_2297 * 0.01345f);
          _2312 = ((_2296 * 0.10958f) + (_2295 * 0.02062f)) + (_2297 * 0.8698f);
          _2317 = max(dot(float3(_2310, _2311, _2312), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
          _2318 = (_2310 * _2267) / _2317;
          _2319 = (_2311 * _2268) / _2317;
          _2320 = (_2312 * _2269) / _2317;
          _2322 = saturate(_adaptationTintColor.w);  // [sem: expr_sat]
          _2323 = dot(float3(_2267, _2268, _2269), float3(0.212671f, 0.71516f, 0.072169f));
          _2328 = max(dot(float3(_2318, _2319, _2320), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
          _2349 = -0.0f - min(0.0f, (-0.0f - (_2267 + ((((_2323 * _2318) / _2328) - _2267) * _2322))));
          _2350 = -0.0f - min(0.0f, (-0.0f - (_2268 + ((((_2323 * _2319) / _2328) - _2268) * _2322))));
          _2351 = -0.0f - min(0.0f, (-0.0f - (_2269 + ((((_2323 * _2320) / _2328) - _2269) * _2322))));
          _2373 = min(max((9000.0f - (5000.0f / (exp2(exp2(log2(abs((_time.w * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f))), 1000.0f), 40000.0f) * 0.01f;
          if (!(_2373 <= 66.0f)) {
            _2381 = log2(_2373 + -60.0f);
            _2390 = (exp2(_2381 * -0.075514846f) * 1.1298909f);
            _2391 = saturate(exp2(_2381 * -0.13320476f) * 1.2929362f);  // [sem: expr_sat]
          } else {
            _2390 = ((log2(_2373) * 0.27038395f) + -0.6318414f);
            _2391 = 1.0f;  // [sem: expr_sat]
          }
          _2392 = saturate(_2390);  // [sem: _2390_sat]
          if (!(_2373 >= 66.0f)) {
            if (!(_2373 <= 19.0f)) {
              _2403 = saturate((log2(_2373 + -10.0f) * 0.37652227f) + -1.1962541f);  // [sem: expr_sat]
            } else {
              _2403 = 0.0f;  // [sem: expr_sat]
            }
          } else {
            _2403 = 1.0f;  // [sem: expr_sat]
          }
          _2425 = select((_2391 < 0.04045f), (_2391 * 0.07739938f), exp2(log2((_2391 + 0.055f) * 0.94786733f) * 2.4f));
          _2426 = select((_2392 < 0.04045f), (_2392 * 0.07739938f), exp2(log2((_2392 + 0.055f) * 0.94786733f) * 2.4f));
          _2427 = select((_2403 < 0.04045f), (_2403 * 0.07739938f), exp2(log2((_2403 + 0.055f) * 0.94786733f) * 2.4f));
          _2455 = _2349 / max(1e-05f, ((((((_2425 * 0.61312f) + -1.0f) + (_2426 * 0.33951f)) + (_2427 * 0.04737f)) * _renderParam.y) + 1.0f));
          _2456 = _2350 / max(1e-05f, ((((((_2425 * 0.0702f) + -1.0f) + (_2426 * 0.91636f)) + (_2427 * 0.01345f)) * _renderParam.y) + 1.0f));
          _2457 = _2351 / max(1e-05f, ((((((_2425 * 0.02062f) + -1.0f) + (_2426 * 0.10958f)) + (_2427 * 0.8698f)) * _renderParam.y) + 1.0f));
          _2465 = ((max(max(_2349, _2350), _2351) + min(min(_2349, _2350), _2351)) * 0.5f) / max(1e-05f, ((max(max(_2455, _2456), _2457) + min(min(_2455, _2456), _2457)) * 0.5f));
          _2470 = (_2465 * _2455);
          _2471 = (_2465 * _2456);
          _2472 = (_2465 * _2457);
        }
        SV_Target.x = _2470;
        SV_Target.y = _2471;
        SV_Target.z = _2472;
        SV_Target.w = _526;
        break;
      }
      if (__loop_jump_target != -1) {
        break;
      }
      break;
    }
    if (__loop_jump_target == 119) {
      __loop_jump_target = -1;
      continue;
    }
    if (__loop_jump_target != -1) {
      break;
    }
    break;
  }
  return SV_Target;
}
