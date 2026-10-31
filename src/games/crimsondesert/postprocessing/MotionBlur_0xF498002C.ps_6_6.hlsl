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
  uint _25;
  uint _26;
  float _30;
  float _31;
  float _35;
  float4 _47;
  float _53;
  float _56;
  float _57;
  float4 _60;
  float4 _78;
  float _86;
  float _87;
  float _91;
  float _94;
  float _95;
  float _96;
  float _99;
  float _100;
  float _104;
  float _105;
  float _106;
  float _109;
  float _110;
  float _115;
  float _118;
  float _121;
  float _124;
  bool _127;
  float _129;
  float _133;
  float _134;
  float _137;
  float _138;
  float _142;
  float _143;
  float _144;
  float _147;
  float _148;
  float _153;
  float _156;
  float _159;
  float _162;
  bool _165;
  float _167;
  float _171;
  float _172;
  float _173;
  float _174;
  float _175;
  float _187;
  float _189;
  float _192;
  float _193;
  uint _196;
  float _275;
  float _302;
  float _303;
  float _304;
  float _305;
  int _306;
  int _307;
  float _364;
  float _365;
  float _366;
  float _367;
  float _626;
  float _627;
  float _639;
  float _906;
  float _907;
  float _925;
  float _926;
  float _1024;
  float _1025;
  float _1041;
  float _1042;
  float _1136;
  float _1137;
  float _1153;
  float _1154;
  float _1270;
  float _1271;
  float _1287;
  float _1288;
  float _1375;
  float _1376;
  float _1392;
  float _1393;
  float _1509;
  float _1510;
  float _1526;
  float _1527;
  float _1614;
  float _1615;
  float _1631;
  float _1632;
  float _1748;
  float _1749;
  float _1765;
  float _1766;
  float _1853;
  float _1854;
  float _1870;
  float _1871;
  float _1985;
  float _1986;
  float _1987;
  float _2207;
  float _2208;
  float _2220;
  float _2287;
  float _2288;
  float _2289;
  float _240;
  float _241;
  float _242;
  float _243;
  float _253;
  float _254;
  float4 _279;
  float _290;
  int _308;
  float _319;
  float _320;
  float4 _323;
  float _327;
  float4 _330;
  float _344;
  float _346;
  float _348;
  float _350;
  int _355;
  int _356;
  float _368;
  float _377;
  float _378;
  float _379;
  float _380;
  float4 _382;
  float _386;
  float4 _387;
  float _391;
  float4 _392;
  float4 _396;
  float _407;
  float _410;
  float _413;
  float _418;
  float _425;
  float _432;
  float _437;
  float _440;
  float _442;
  float _473;
  float _474;
  float _475;
  float _503;
  float _504;
  float _505;
  float _531;
  float _532;
  float _533;
  float _546;
  float _547;
  float _548;
  float _553;
  float _554;
  float _555;
  float _556;
  float _558;
  float _559;
  float _564;
  float _585;
  float _586;
  float _587;
  float _609;
  float _617;
  float _628;
  float _661;
  float _662;
  float _663;
  float _691;
  float _692;
  float _693;
  float _701;
  float _706;
  float _707;
  float _712;
  float _713;
  float _714;
  float _715;
  float _716;
  float _717;
  float4 _719;
  float _723;
  float _724;
  float _725;
  float _740;
  float _741;
  float4 _759;
  float4 _763;
  float _772;
  float _773;
  float4 _790;
  float4 _797;
  float _806;
  float _807;
  float4 _824;
  float4 _831;
  float _840;
  float _841;
  float4 _858;
  float4 _865;
  uint _878;
  uint _879;
  float2 _881;
  float _884;
  float _886;
  uint _890;
  bool _892;
  float4 _901;
  float _908;
  bool _910;
  float4 _919;
  float _931;
  float _934;
  float _935;
  float _939;
  float _940;
  float _941;
  float _944;
  float _945;
  float _950;
  float _953;
  float _956;
  float _959;
  bool _962;
  float _964;
  float _968;
  float _969;
  float _972;
  float _973;
  float _982;
  float _984;
  float _985;
  float _996;
  float _997;
  float _1000;
  float _1001;
  uint _1004;
  uint _1005;
  float2 _1006;
  float _1009;
  float4 _1019;
  float _1026;
  float4 _1035;
  float _1045;
  float _1046;
  float _1050;
  float _1051;
  float _1052;
  float _1055;
  float _1056;
  float _1061;
  float _1064;
  float _1067;
  float _1070;
  bool _1073;
  float _1075;
  float _1076;
  float _1079;
  float _1080;
  float _1086;
  float _1094;
  float4 _1096;
  float _1100;
  float _1105;
  float _1108;
  float _1111;
  uint _1116;
  uint _1117;
  float2 _1118;
  float _1121;
  float4 _1131;
  float _1138;
  float4 _1147;
  float _1157;
  float _1158;
  float _1162;
  float _1163;
  float _1164;
  float _1167;
  float _1168;
  float _1173;
  float _1176;
  float _1179;
  float _1182;
  bool _1185;
  float _1187;
  float _1188;
  float _1191;
  float _1192;
  float _1198;
  float _1202;
  float4 _1203;
  float _1207;
  float _1215;
  bool _1216;
  bool _1217;
  float _1219;
  float _1221;
  float _1228;
  float _1230;
  float _1231;
  float _1242;
  float _1243;
  float _1246;
  float _1247;
  uint _1250;
  uint _1251;
  float2 _1252;
  float _1255;
  float4 _1265;
  float _1272;
  float4 _1281;
  float _1291;
  float _1292;
  float _1296;
  float _1297;
  float _1298;
  float _1301;
  float _1302;
  float _1307;
  float _1310;
  float _1313;
  float _1316;
  bool _1319;
  float _1321;
  float _1322;
  float _1325;
  float _1326;
  float _1332;
  float _1336;
  float4 _1337;
  float _1341;
  float _1347;
  float _1350;
  uint _1355;
  uint _1356;
  float2 _1357;
  float _1360;
  float4 _1370;
  float _1377;
  float4 _1386;
  float _1396;
  float _1397;
  float _1401;
  float _1402;
  float _1403;
  float _1406;
  float _1407;
  float _1412;
  float _1415;
  float _1418;
  float _1421;
  bool _1424;
  float _1426;
  float _1427;
  float _1430;
  float _1431;
  float _1437;
  float _1441;
  float4 _1442;
  float _1446;
  float _1454;
  bool _1455;
  bool _1456;
  float _1458;
  float _1460;
  float _1467;
  float _1469;
  float _1470;
  float _1481;
  float _1482;
  float _1485;
  float _1486;
  uint _1489;
  uint _1490;
  float2 _1491;
  float _1494;
  float4 _1504;
  float _1511;
  float4 _1520;
  float _1530;
  float _1531;
  float _1535;
  float _1536;
  float _1537;
  float _1540;
  float _1541;
  float _1546;
  float _1549;
  float _1552;
  float _1555;
  bool _1558;
  float _1560;
  float _1561;
  float _1564;
  float _1565;
  float _1571;
  float _1575;
  float4 _1576;
  float _1580;
  float _1586;
  float _1589;
  uint _1594;
  uint _1595;
  float2 _1596;
  float _1599;
  float4 _1609;
  float _1616;
  float4 _1625;
  float _1635;
  float _1636;
  float _1640;
  float _1641;
  float _1642;
  float _1645;
  float _1646;
  float _1651;
  float _1654;
  float _1657;
  float _1660;
  bool _1663;
  float _1665;
  float _1666;
  float _1669;
  float _1670;
  float _1676;
  float _1680;
  float4 _1681;
  float _1685;
  float _1693;
  bool _1694;
  bool _1695;
  float _1697;
  float _1699;
  float _1708;
  float _1709;
  float _1720;
  float _1721;
  float _1724;
  float _1725;
  uint _1728;
  uint _1729;
  float2 _1730;
  float _1733;
  float4 _1743;
  float _1750;
  float4 _1759;
  float _1769;
  float _1770;
  float _1774;
  float _1775;
  float _1776;
  float _1779;
  float _1780;
  float _1785;
  float _1788;
  float _1791;
  float _1794;
  bool _1797;
  float _1799;
  float _1800;
  float _1803;
  float _1804;
  float _1810;
  float _1814;
  float4 _1815;
  float _1819;
  float _1825;
  float _1828;
  uint _1833;
  uint _1834;
  float2 _1835;
  float _1838;
  float4 _1848;
  float _1855;
  float4 _1864;
  float _1874;
  float _1875;
  float _1879;
  float _1880;
  float _1881;
  float _1884;
  float _1885;
  float _1890;
  float _1893;
  float _1896;
  float _1899;
  bool _1902;
  float _1904;
  float _1905;
  float _1908;
  float _1909;
  float _1915;
  float _1919;
  float4 _1920;
  float _1924;
  float _1932;
  bool _1933;
  bool _1934;
  float _1936;
  float _1938;
  float _1977;
  float _1988;
  float _1989;
  float _1995;
  float _2005;
  float _2009;
  float _2013;
  float _2018;
  float _2021;
  float _2023;
  float _2054;
  float _2055;
  float _2056;
  float _2084;
  float _2085;
  float _2086;
  float _2112;
  float _2113;
  float _2114;
  float _2127;
  float _2128;
  float _2129;
  float _2134;
  float _2135;
  float _2136;
  float _2137;
  float _2139;
  float _2140;
  float _2145;
  float _2166;
  float _2167;
  float _2168;
  float _2190;
  float _2198;
  float _2209;
  float _2242;
  float _2243;
  float _2244;
  float _2272;
  float _2273;
  float _2274;
  float _2282;
  int __loop_jump_target = -1;
  _25 = (uint)(SV_Position.x);
  _26 = (uint)(SV_Position.y);
  _30 = (float)((uint)((uint)(_25)));
  _31 = (float)((uint)((uint)(_26)));
  _35 = frac(frac(dot(float2(_30, _31), float2(0.06711056f, 0.00583715f))) * 52.982918f);
  _47 = __3__36__0__0__g_sceneColor.Load(int3(_25, _26, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
  _53 = min(_motionBlurParam.y, 1000.0f);
  _56 = (TEXCOORD.x * 2.0f) + -1.0f;
  _57 = 1.0f - (TEXCOORD.y * 2.0f);
  _60 = __3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);  // [sem: _3__36__0__0__g_depth_sampleLod]
  // [sem: _3__36__0__0__g_velocityTile_sampleLod]
  _78 = __3__36__0__0__g_velocityTile.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(saturate(_tileSizeAndInvSize.z * min(((_tileSizeAndInvSize.x * TEXCOORD.x) + ((_35 + -0.5f) * 0.5f)), _tileSizeAndInvSize.x)), saturate(min(((_tileSizeAndInvSize.y * TEXCOORD.y) + ((frac(frac(dot(float2((_30 + 32.665f), (_31 + 11.815f)), float2(0.06711056f, 0.00583715f))) * 52.982918f) + -0.5f) * 0.5f)), _tileSizeAndInvSize.y) * _tileSizeAndInvSize.w)), 0.0f);
  _86 = _textureSizeAndInvSize.y / _textureSizeAndInvSize.x;
  _87 = _86 * _78.w;
  _91 = max(_temporalReprojectionParams.x, _temporalReprojectionParams.w);
  _94 = _78.z - (_91 * _78.z);
  _95 = (_91 * _87) - _87;
  _96 = _86 * _78.y;
  _99 = _78.x - (_91 * _78.x);
  _100 = (_91 * _96) - _96;
  _104 = sqrt((_94 * _94) + (_95 * _95));
  _105 = abs(_95);
  _106 = abs(_94);
  _109 = min(_106, _105) / max(_106, _105);
  _110 = _109 * _109;
  _115 = ((((_110 * 0.0872929f) + -0.301895f) * _110) + 1.0f) * _109;
  _118 = select((_105 > _106), (1.5707964f - _115), _115);
  _121 = select((_94 < 0.0f), (3.1415927f - _118), _118);
  _124 = select((_95 < 0.0f), (-0.0f - _121), _121);
  _127 = isnan(_104) || isnan(_124);
  _129 = select(_127, 0.0f, _124);
  _133 = min((_textureSizeAndInvSize.x * 0.00026041668f), (_textureSizeAndInvSize.y * 0.00046296295f)) * 0.04f;
  _134 = min(select(_127, 0.0f, _104), _133);
  _137 = cos(_129) * _134;
  _138 = sin(_129) * _134;
  _142 = sqrt((_99 * _99) + (_100 * _100));
  _143 = abs(_100);
  _144 = abs(_99);
  _147 = min(_144, _143) / max(_144, _143);
  _148 = _147 * _147;
  _153 = ((((_148 * 0.0872929f) + -0.301895f) * _148) + 1.0f) * _147;
  _156 = select((_143 > _144), (1.5707964f - _153), _153);
  _159 = select((_99 < 0.0f), (3.1415927f - _156), _156);
  _162 = select((_100 < 0.0f), (-0.0f - _159), _159);
  _165 = isnan(_142) || isnan(_162);
  _167 = select(_165, 0.0f, _162);
  _171 = _137 * _53;
  _172 = _138 * _53;
  _173 = min(select(_165, 0.0f, _142), _133) * _53;
  _174 = cos(_167) * _173;
  _175 = _173 * sin(_167);
  _187 = max(0.0f, (min(sqrt((_171 * _171) + (_172 * _172)), _motionBlurParam.z) + -1.0f));
  _189 = max(0.0f, (min(sqrt((_174 * _174) + (_175 * _175)), _motionBlurParam.z) + -1.0f));
  _192 = max(1e-07f, _60.x);  // [sem: _3__36__0__0__g_depth_sampleLod_derived]
  _193 = _nearFarProj.x / _192;
  _196 = (uint)((uint)((uint)(_26)) * (uint)(1013904223)) + (uint)((uint)((uint)(_25)) * (uint)(1664525));
  if (_backgroundBlurParam1.z > 0.5f) {
    _240 = mad((_invViewProjRelative[3].z), _192, mad((_invViewProjRelative[3].y), _57, ((_invViewProjRelative[3].x) * _56))) + (_invViewProjRelative[3].w);
    _241 = (mad((_invViewProjRelative[0].z), _192, mad((_invViewProjRelative[0].y), _57, ((_invViewProjRelative[0].x) * _56))) + (_invViewProjRelative[0].w)) / _240;
    _242 = (mad((_invViewProjRelative[1].z), _192, mad((_invViewProjRelative[1].y), _57, ((_invViewProjRelative[1].x) * _56))) + (_invViewProjRelative[1].w)) / _240;
    _243 = (mad((_invViewProjRelative[2].z), _192, mad((_invViewProjRelative[2].y), _57, ((_invViewProjRelative[2].x) * _56))) + (_invViewProjRelative[2].w)) / _240;
    _253 = max(0.0f, (_volumeSize.z + -48.0f));
    _254 = max(0.0f, sqrt(((_242 * _242) + (_241 * _241)) + (_243 * _243)));
    if (!(_254 <= 128.0f)) {
      if (!(_253 <= 0.0f)) {
        _275 = ((log2((((_254 + -128.0f) * 0.0078125f) * (exp2(_253 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _275 = 48.0f;
      }
    } else {
      _275 = (log2((_254 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _279 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(TEXCOORD.x, TEXCOORD.y, (_275 / _volumeSize.z)), 0.0f);
    if (_279.w < 0.9f) {
      _290 = min((((saturate(_193 * 1e-05f) * 98.0f) + 2.0f) * (1.0f - sqrt(_279.w))), 2.2f);
      _302 = _47.x;
      _303 = _47.y;
      _304 = _47.z;
      _305 = _47.w;
      _306 = ((int)(uint)((int)((_60.x < 1e-07f) || (_60.x == 1.0f))));
      _307 = 0;
      while(true) {
        _308 = (int)(_307) + (int)(((int)((uint)((uint)(((uint)((uint)(_196)) >> 16) ^ _196)) << 2)) & 28);
        _319 = ((_290 * _textureSizeAndInvSize.z) * (_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_308)) * (uint)(2))))), 63u)])) + TEXCOORD.x;
        _320 = ((_290 * _textureSizeAndInvSize.w) * (_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_308)) * (uint)(2))))), 63u)])) + TEXCOORD.y;
        _323 = __3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_319, _320), 0.0f);  // [sem: _3__36__0__0__g_depth_sampleLod]
        _327 = saturate((_323.x - _60.x) * 10000.0f);  // [sem: expr_sat]
        _330 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_319, _320), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
        _344 = (_330.x + _302) + ((_47.x - _330.x) * _327);
        _346 = (_330.y + _303) + ((_47.y - _330.y) * _327);
        _348 = (_330.z + _304) + ((_47.z - _330.z) * _327);
        _350 = (_330.w + _305) + ((_47.w - _330.w) * _327);
        _355 = ((int)(uint)((int)((_323.x < 1e-07f) || (_323.x == 1.0f)))) & _306;
        _356 = (int)(_307) + (int)(1);
        if (!(_356 == 4)) {
          _302 = _344;
          _303 = _346;
          _304 = _348;
          _305 = _350;
          _306 = _355;
          _307 = _356;
          continue;
        }
        while(true) {
          if (_355 == 0) {
            _364 = (_344 * 0.2f);
            _365 = (_346 * 0.2f);
            _366 = (_348 * 0.2f);
            _367 = (_350 * 0.2f);
          } else {
            _364 = _47.x;
            _365 = _47.y;
            _366 = _47.z;
            _367 = _47.w;
          }
          break;
        }
        break;
      }
    } else {
      _364 = _47.x;
      _365 = _47.y;
      _366 = _47.z;
      _367 = _47.w;
    }
  } else {
    _364 = _47.x;
    _365 = _47.y;
    _366 = _47.z;
    _367 = _47.w;
  }
  _368 = _187 * _187;
  if (_368 < 0.25f) {
    _377 = _textureSizeAndInvSize.z * 4.0f;
    _378 = _textureSizeAndInvSize.w * 4.0f;
    _379 = TEXCOORD.x - _377;
    _380 = TEXCOORD.y - _378;
    // [sem: _3__36__0__0__g_glareResult_sampleLod]
    _382 = __3__36__0__0__g_glareResult.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_379, _380), 0.0f);
    _386 = _377 + TEXCOORD.x;
    // [sem: _3__36__0__0__g_glareResult_sampleLod]
    _387 = __3__36__0__0__g_glareResult.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_386, _380), 0.0f);
    _391 = _378 + TEXCOORD.y;
    // [sem: _3__36__0__0__g_glareResult_sampleLod]
    _392 = __3__36__0__0__g_glareResult.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_379, _391), 0.0f);
    // [sem: _3__36__0__0__g_glareResult_sampleLod]
    _396 = __3__36__0__0__g_glareResult.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_386, _391), 0.0f);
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
    float _bloomDecodeExp = (IMPROVED_AUTO_EXPOSURE >= 1) ? max(_exposure4.z, 0.001f) : _exposure0.x;
    _407 = (((_387.z + _382.z) + _392.z) + _396.z) / _bloomDecodeExp;
    _410 = (((_387.y + _382.y) + _392.y) + _396.y) / _bloomDecodeExp;
    _413 = (((_387.x + _382.x) + _392.x) + _396.x) / _bloomDecodeExp;
    // RenoDX: <<< [Patch: BloomExposureDecodeMatch]

    // RenoDX: >>> [Patch: BloomStrength] [Version: 1.16.00]
    // Description: Scales the decoded bloom/glare contribution before it is mixed into the scene
    //              colour so the effect's overall intensity becomes user controllable. The scale is
    //              1.0 at the default setting, which reproduces the native bloom amount exactly,
    //              and 0.0 removes bloom entirely.
    {
      float _bloomScale = BLOOM_STRENGTH;
      _407 *= _bloomScale;
      _410 *= _bloomScale;
      _413 *= _bloomScale;
    }
    // RenoDX: <<< [Patch: BloomStrength]
    _418 = ((((_410 * 0.33951f) + (_413 * 0.61312f)) + (_407 * 0.04737f)) * 0.25f) + _364;
    _425 = ((((_410 * 0.91636f) + (_413 * 0.0702f)) + (_407 * 0.01345f)) * 0.25f) + _365;
    _432 = ((((_410 * 0.10958f) + (_413 * 0.02062f)) + (_407 * 0.8698f)) * 0.25f) + _366;
    _437 = (float)((uint)((uint)(((uint)((uint)(_colorCorrectionColor.w)) >> 16) & 255)));
    _440 = (float)((uint)((uint)(((uint)((uint)(_colorCorrectionColor.w)) >> 8) & 255)));
    _442 = (float)((uint)((uint)(_colorCorrectionColor.w & 255)));
    _473 = _418 / max(1e-05f, select(((_437 * 0.003921569f) < 0.04045f), (_437 * 0.000303527f), exp2(log2((_437 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _474 = _425 / max(1e-05f, select(((_440 * 0.003921569f) < 0.04045f), (_440 * 0.000303527f), exp2(log2((_440 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _475 = _432 / max(1e-05f, select(((_442 * 0.003921569f) < 0.04045f), (_442 * 0.000303527f), exp2(log2((_442 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _503 = (_colorCorrectionIntensity.w * ((_418 - _473) + (((_418 / max(1e-05f, _autoWhiteBalanceColor.x)) - _418) * 0.75f))) + _473;
    _504 = (_colorCorrectionIntensity.w * ((_425 - _474) + (((_425 / max(1e-05f, _autoWhiteBalanceColor.y)) - _425) * 0.75f))) + _474;
    _505 = (((_432 - _475) + (((_432 / max(1e-05f, _autoWhiteBalanceColor.z)) - _432) * 0.75f)) * _colorCorrectionIntensity.w) + _475;
    _531 = select((_adaptationTintColor.x <= 0.0031308f), (_adaptationTintColor.x * 12.92f), (((pow(_adaptationTintColor.x, 0.41666666f)) * 1.055f) + -0.055f));
    _532 = select((_adaptationTintColor.y <= 0.0031308f), (_adaptationTintColor.y * 12.92f), (((pow(_adaptationTintColor.y, 0.41666666f)) * 1.055f) + -0.055f));
    _533 = select((_adaptationTintColor.z <= 0.0031308f), (_adaptationTintColor.z * 12.92f), (((pow(_adaptationTintColor.z, 0.41666666f)) * 1.055f) + -0.055f));
    _546 = ((_532 * 0.33951f) + (_531 * 0.61312f)) + (_533 * 0.04737f);
    _547 = ((_532 * 0.91636f) + (_531 * 0.0702f)) + (_533 * 0.01345f);
    _548 = ((_532 * 0.10958f) + (_531 * 0.02062f)) + (_533 * 0.8698f);
    _553 = max(dot(float3(_546, _547, _548), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _554 = (_546 * _503) / _553;
    _555 = (_547 * _504) / _553;
    _556 = (_548 * _505) / _553;
    _558 = saturate(_adaptationTintColor.w);  // [sem: expr_sat]
    _559 = dot(float3(_503, _504, _505), float3(0.212671f, 0.71516f, 0.072169f));
    _564 = max(dot(float3(_554, _555, _556), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _585 = -0.0f - min(0.0f, (-0.0f - (_503 + ((((_559 * _554) / _564) - _503) * _558))));
    _586 = -0.0f - min(0.0f, (-0.0f - (_504 + ((((_559 * _555) / _564) - _504) * _558))));
    _587 = -0.0f - min(0.0f, (-0.0f - (_505 + ((((_559 * _556) / _564) - _505) * _558))));
    _609 = min(max((9000.0f - (5000.0f / (exp2(exp2(log2(abs((_time.w * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f))), 1000.0f), 40000.0f) * 0.01f;
    if (!(_609 <= 66.0f)) {
      _617 = log2(_609 + -60.0f);
      _626 = (exp2(_617 * -0.075514846f) * 1.1298909f);
      _627 = saturate(exp2(_617 * -0.13320476f) * 1.2929362f);  // [sem: expr_sat]
    } else {
      _626 = ((log2(_609) * 0.27038395f) + -0.6318414f);
      _627 = 1.0f;  // [sem: expr_sat]
    }
    _628 = saturate(_626);  // [sem: _626_sat]
    if (!(_609 >= 66.0f)) {
      if (!(_609 <= 19.0f)) {
        _639 = saturate((log2(_609 + -10.0f) * 0.37652227f) + -1.1962541f);  // [sem: expr_sat]
      } else {
        _639 = 0.0f;  // [sem: expr_sat]
      }
    } else {
      _639 = 1.0f;  // [sem: expr_sat]
    }
    _661 = select((_627 < 0.04045f), (_627 * 0.07739938f), exp2(log2((_627 + 0.055f) * 0.94786733f) * 2.4f));
    _662 = select((_628 < 0.04045f), (_628 * 0.07739938f), exp2(log2((_628 + 0.055f) * 0.94786733f) * 2.4f));
    _663 = select((_639 < 0.04045f), (_639 * 0.07739938f), exp2(log2((_639 + 0.055f) * 0.94786733f) * 2.4f));
    _691 = _585 / max(1e-05f, ((((((_661 * 0.61312f) + -1.0f) + (_662 * 0.33951f)) + (_663 * 0.04737f)) * _renderParam.y) + 1.0f));
    _692 = _586 / max(1e-05f, ((((((_661 * 0.0702f) + -1.0f) + (_662 * 0.91636f)) + (_663 * 0.01345f)) * _renderParam.y) + 1.0f));
    _693 = _587 / max(1e-05f, ((((((_661 * 0.02062f) + -1.0f) + (_662 * 0.10958f)) + (_663 * 0.8698f)) * _renderParam.y) + 1.0f));
    _701 = ((max(max(_585, _586), _587) + min(min(_585, _586), _587)) * 0.5f) / max(1e-05f, ((max(max(_691, _692), _693) + min(min(_691, _692), _693)) * 0.5f));
    _2287 = (_701 * _691);
    _2288 = (_701 * _692);
    _2289 = (_701 * _693);
  } else {
    _706 = _textureSizeAndInvSize.z * 0.5f;
    _707 = _textureSizeAndInvSize.w * 0.5f;
    _712 = (_textureSizeAndInvSize.x + -0.5f) * _textureSizeAndInvSize.z;
    _713 = (_textureSizeAndInvSize.y + -0.5f) * _textureSizeAndInvSize.w;
    _714 = _textureSizeAndInvSize.z * _171;
    _715 = _textureSizeAndInvSize.w * _172;
    _716 = -0.0f - _714;
    _717 = -0.0f - _715;
    // [sem: _3__36__0__0__g_glareResult_sampleLod]
    _719 = __3__36__0__0__g_glareResult.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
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
    float _bloomDecodeExp2 = (IMPROVED_AUTO_EXPOSURE >= 1) ? max(_exposure4.z, 0.001f) : _exposure0.x;
    _723 = _719.x / _bloomDecodeExp2;  // [sem: _3__36__0__0__g_glareResult_sampleLod_derived]
    _724 = _719.y / _bloomDecodeExp2;  // [sem: _3__36__0__0__g_glareResult_sampleLod_derived]
    _725 = _719.z / _bloomDecodeExp2;  // [sem: _3__36__0__0__g_glareResult_sampleLod_derived]
    // RenoDX: <<< [Patch: BloomExposureDecodeMatch]

    // RenoDX: >>> [Patch: BloomStrength] [Version: 1.16.00]
    // Description: High-motion branch counterpart of the bloom intensity control. Scales the decoded
    //              bloom/glare contribution before it is mixed into the scene colour. The scale is
    //              1.0 at the default setting, reproducing the native bloom amount exactly, and 0.0
    //              removes bloom entirely.
    {
      float _bloomScale2 = BLOOM_STRENGTH;
      _723 *= _bloomScale2;
      _724 *= _bloomScale2;
      _725 *= _bloomScale2;
    }
    // RenoDX: <<< [Patch: BloomStrength]
    if ((_189 * _189) > (_368 * 0.4f)) {
      _740 = _35 * 0.25f;
      _741 = (1.0f - _35) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _759 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_714 * _740) + TEXCOORD.x), _706), _712), min(max(((_715 * _740) + TEXCOORD.y), _707), _713)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _763 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_741 * _716) + TEXCOORD.x), _706), _712), min(max(((_741 * _717) + TEXCOORD.y), _707), _713)), 0.0f);
      _772 = (_35 + 1.0f) * 0.25f;
      _773 = (2.0f - _35) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _790 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_714 * _772) + TEXCOORD.x), _706), _712), min(max(((_715 * _772) + TEXCOORD.y), _707), _713)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _797 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_773 * _716) + TEXCOORD.x), _706), _712), min(max(((_773 * _717) + TEXCOORD.y), _707), _713)), 0.0f);
      _806 = (_35 + 2.0f) * 0.25f;
      _807 = (3.0f - _35) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _824 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_714 * _806) + TEXCOORD.x), _706), _712), min(max(((_715 * _806) + TEXCOORD.y), _707), _713)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _831 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_807 * _716) + TEXCOORD.x), _706), _712), min(max(((_807 * _717) + TEXCOORD.y), _707), _713)), 0.0f);
      _840 = (_35 + 3.0f) * 0.25f;
      _841 = (4.0f - _35) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _858 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_714 * _840) + TEXCOORD.x), _706), _712), min(max(((_715 * _840) + TEXCOORD.y), _707), _713)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _865 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_841 * _716) + TEXCOORD.x), _706), _712), min(max(((_841 * _717) + TEXCOORD.y), _707), _713)), 0.0f);
      _1985 = ((((((((_763.x + _759.x) + _790.x) + _797.x) + _824.x) + _831.x) + _858.x) + _865.x) * 0.125f);
      _1986 = ((((((((_763.y + _759.y) + _790.y) + _797.y) + _824.y) + _831.y) + _858.y) + _865.y) * 0.125f);
      _1987 = ((((((((_763.z + _759.z) + _790.z) + _797.z) + _824.z) + _831.z) + _858.z) + _865.z) * 0.125f);
    } else {
      _878 = (uint)(_textureSizeAndInvSize.x * TEXCOORD.x);
      _879 = (uint)(_textureSizeAndInvSize.y * TEXCOORD.y);
      _881 = __3__36__0__0__g_velocity.Load(int3(_878, _879, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _884 = _881.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
      _886 = (_textureSizeAndInvSize.y / _textureSizeAndInvSize.x) * _motionBlurParam.x;
      _890 = (uint)(_backgroundBlurParam1.w);
      _892 = ((_890 & 1) == 0);
      if (!_892) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _901 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_878)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_879)))) * 0.5f))), 0));
        _906 = (_901.x + _884);
        _907 = _901.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _906 = _884;
        _907 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _908 = _907 - (_886 * _881.y);
      _910 = ((_890 & 2) == 0);
      if (!_910) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _919 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_878)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_879)))) * 0.25f))), 0));
        _925 = (_919.x + _906);
        _926 = (_919.y + _908);
      } else {
        _925 = _906;
        _926 = _908;
      }
      _931 = -0.0f - max(_temporalReprojectionParams.x, _temporalReprojectionParams.w);
      _934 = (_925 * _931) + _925;
      _935 = (_926 * _931) + _926;
      _939 = sqrt((_934 * _934) + (_935 * _935));
      _940 = abs(_935);
      _941 = abs(_934);
      _944 = min(_941, _940) / max(_941, _940);
      _945 = _944 * _944;
      _950 = ((((_945 * 0.0872929f) + -0.301895f) * _945) + 1.0f) * _944;
      _953 = select((_940 > _941), (1.5707964f - _950), _950);
      _956 = select((_934 < 0.0f), (3.1415927f - _953), _953);
      _959 = select((_935 < 0.0f), (-0.0f - _956), _956);
      _962 = isnan(_939) || isnan(_959);
      _964 = select(_962, 0.0f, _959);
      _968 = min((_textureSizeAndInvSize.x * 0.00026041668f), (_textureSizeAndInvSize.y * 0.00046296295f)) * 0.04f;
      _969 = min(select(_962, 0.0f, _939), _968);
      _972 = cos(_964) * _969;
      _973 = sin(_964) * _969;
      _982 = 4.0f / _187;
      _984 = _35 * 0.25f;
      _985 = (1.0f - _35) * 0.25f;
      _996 = min(max(((_714 * _984) + TEXCOORD.x), _706), _712);
      _997 = min(max(((_715 * _984) + TEXCOORD.y), _707), _713);
      _1000 = min(max(((_985 * _716) + TEXCOORD.x), _706), _712);
      _1001 = min(max(((_985 * _717) + TEXCOORD.y), _707), _713);
      _1004 = (uint)(_996 * _textureSizeAndInvSize.x);
      _1005 = (uint)(_997 * _textureSizeAndInvSize.y);
      _1006 = __3__36__0__0__g_velocity.Load(int3(_1004, _1005, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1009 = _1006.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
      if (!_892) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1019 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1004)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1005)))) * 0.5f))), 0));
        _1024 = (_1019.x + _1009);
        _1025 = _1019.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1024 = _1009;
        _1025 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1026 = _1025 - (_886 * _1006.y);
      if (!_910) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1035 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1004)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1005)))) * 0.25f))), 0));
        _1041 = (_1035.x + _1024);
        _1042 = (_1035.y + _1026);
      } else {
        _1041 = _1024;
        _1042 = _1026;
      }
      _1045 = (_1041 * _931) + _1041;
      _1046 = (_1042 * _931) + _1042;
      _1050 = sqrt((_1046 * _1046) + (_1045 * _1045));
      _1051 = abs(_1046);
      _1052 = abs(_1045);
      _1055 = min(_1052, _1051) / max(_1052, _1051);
      _1056 = _1055 * _1055;
      _1061 = ((((_1056 * 0.0872929f) + -0.301895f) * _1056) + 1.0f) * _1055;
      _1064 = select((_1051 > _1052), (1.5707964f - _1061), _1061);
      _1067 = select((_1045 < 0.0f), (3.1415927f - _1064), _1064);
      _1070 = select((_1046 < 0.0f), (-0.0f - _1067), _1067);
      _1073 = isnan(_1050) || isnan(_1070);
      _1075 = select(_1073, 0.0f, _1070);
      _1076 = min(select(_1073, 0.0f, _1050), _968);
      _1079 = cos(_1075) * _1076;
      _1080 = sin(_1075) * _1076;
      _1086 = min((sqrt((_1079 * _1079) + (_1080 * _1080)) * _53), _motionBlurParam.z);
      _1094 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_996, _997), 0.0f))).x));
      _1096 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_996, _997), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1100 = _1094 - _193;
      _1105 = _982 * max(0.0f, (min((sqrt((_972 * _972) + (_973 * _973)) * _53), _motionBlurParam.z) + -1.0f));
      _1108 = max((_35 + -1.0f), 0.0f);
      _1111 = saturate(_1105 - _1108);  // [sem: expr_sat]
      _1116 = (uint)(_1000 * _textureSizeAndInvSize.x);
      _1117 = (uint)(_1001 * _textureSizeAndInvSize.y);
      _1118 = __3__36__0__0__g_velocity.Load(int3(_1116, _1117, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1121 = _1118.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
      if (!_892) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1131 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1116)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1117)))) * 0.5f))), 0));
        _1136 = (_1131.x + _1121);
        _1137 = _1131.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1136 = _1121;
        _1137 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1138 = _1137 - (_886 * _1118.y);
      if (!_910) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1147 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1116)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1117)))) * 0.25f))), 0));
        _1153 = (_1147.x + _1136);
        _1154 = (_1147.y + _1138);
      } else {
        _1153 = _1136;
        _1154 = _1138;
      }
      _1157 = (_1153 * _931) + _1153;
      _1158 = (_1154 * _931) + _1154;
      _1162 = sqrt((_1158 * _1158) + (_1157 * _1157));
      _1163 = abs(_1158);
      _1164 = abs(_1157);
      _1167 = min(_1164, _1163) / max(_1164, _1163);
      _1168 = _1167 * _1167;
      _1173 = ((((_1168 * 0.0872929f) + -0.301895f) * _1168) + 1.0f) * _1167;
      _1176 = select((_1163 > _1164), (1.5707964f - _1173), _1173);
      _1179 = select((_1157 < 0.0f), (3.1415927f - _1176), _1176);
      _1182 = select((_1158 < 0.0f), (-0.0f - _1179), _1179);
      _1185 = isnan(_1162) || isnan(_1182);
      _1187 = select(_1185, 0.0f, _1182);
      _1188 = min(select(_1185, 0.0f, _1162), _968);
      _1191 = cos(_1187) * _1188;
      _1192 = sin(_1187) * _1188;
      _1198 = min((sqrt((_1191 * _1191) + (_1192 * _1192)) * _53), _motionBlurParam.z);
      _1202 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1000, _1001), 0.0f))).x));
      _1203 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1000, _1001), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1207 = _1202 - _193;
      _1215 = dot(float2(saturate(_1207 + 0.5f), saturate(0.5f - _1207)), float2(_1111, saturate((_1198 * _982) - _1108)));
      _1216 = (_1094 > _1202);
      _1217 = (_1198 > _1086);
      _1219 = select((_1217 && _1216), _1215, dot(float2(saturate(_1100 + 0.5f), saturate(0.5f - _1100)), float2(_1111, saturate((_1086 * _982) - _1108))));
      _1221 = select((_1217 || _1216), _1215, _1219);
      _1228 = _35 + 1.0f;
      _1230 = _1228 * 0.25f;
      _1231 = (2.0f - _35) * 0.25f;
      _1242 = min(max(((_714 * _1230) + TEXCOORD.x), _706), _712);
      _1243 = min(max(((_715 * _1230) + TEXCOORD.y), _707), _713);
      _1246 = min(max(((_1231 * _716) + TEXCOORD.x), _706), _712);
      _1247 = min(max(((_1231 * _717) + TEXCOORD.y), _707), _713);
      _1250 = (uint)(_1242 * _textureSizeAndInvSize.x);
      _1251 = (uint)(_1243 * _textureSizeAndInvSize.y);
      _1252 = __3__36__0__0__g_velocity.Load(int3(_1250, _1251, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1255 = _1252.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
      if (!_892) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1265 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1250)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1251)))) * 0.5f))), 0));
        _1270 = (_1265.x + _1255);
        _1271 = _1265.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1270 = _1255;
        _1271 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1272 = _1271 - (_886 * _1252.y);
      if (!_910) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1281 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1250)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1251)))) * 0.25f))), 0));
        _1287 = (_1281.x + _1270);
        _1288 = (_1281.y + _1272);
      } else {
        _1287 = _1270;
        _1288 = _1272;
      }
      _1291 = (_1287 * _931) + _1287;
      _1292 = (_1288 * _931) + _1288;
      _1296 = sqrt((_1292 * _1292) + (_1291 * _1291));
      _1297 = abs(_1292);
      _1298 = abs(_1291);
      _1301 = min(_1298, _1297) / max(_1298, _1297);
      _1302 = _1301 * _1301;
      _1307 = ((((_1302 * 0.0872929f) + -0.301895f) * _1302) + 1.0f) * _1301;
      _1310 = select((_1297 > _1298), (1.5707964f - _1307), _1307);
      _1313 = select((_1291 < 0.0f), (3.1415927f - _1310), _1310);
      _1316 = select((_1292 < 0.0f), (-0.0f - _1313), _1313);
      _1319 = isnan(_1296) || isnan(_1316);
      _1321 = select(_1319, 0.0f, _1316);
      _1322 = min(select(_1319, 0.0f, _1296), _968);
      _1325 = cos(_1321) * _1322;
      _1326 = sin(_1321) * _1322;
      _1332 = min((sqrt((_1325 * _1325) + (_1326 * _1326)) * _53), _motionBlurParam.z);
      _1336 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1242, _1243), 0.0f))).x));
      _1337 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1242, _1243), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1341 = _1336 - _193;
      _1347 = max(_35, 0.0f);
      _1350 = saturate(_1105 - _1347);  // [sem: expr_sat]
      _1355 = (uint)(_1246 * _textureSizeAndInvSize.x);
      _1356 = (uint)(_1247 * _textureSizeAndInvSize.y);
      _1357 = __3__36__0__0__g_velocity.Load(int3(_1355, _1356, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1360 = _1357.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
      if (!_892) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1370 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1355)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1356)))) * 0.5f))), 0));
        _1375 = (_1370.x + _1360);
        _1376 = _1370.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1375 = _1360;
        _1376 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1377 = _1376 - (_886 * _1357.y);
      if (!_910) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1386 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1355)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1356)))) * 0.25f))), 0));
        _1392 = (_1386.x + _1375);
        _1393 = (_1386.y + _1377);
      } else {
        _1392 = _1375;
        _1393 = _1377;
      }
      _1396 = (_1392 * _931) + _1392;
      _1397 = (_1393 * _931) + _1393;
      _1401 = sqrt((_1397 * _1397) + (_1396 * _1396));
      _1402 = abs(_1397);
      _1403 = abs(_1396);
      _1406 = min(_1403, _1402) / max(_1403, _1402);
      _1407 = _1406 * _1406;
      _1412 = ((((_1407 * 0.0872929f) + -0.301895f) * _1407) + 1.0f) * _1406;
      _1415 = select((_1402 > _1403), (1.5707964f - _1412), _1412);
      _1418 = select((_1396 < 0.0f), (3.1415927f - _1415), _1415);
      _1421 = select((_1397 < 0.0f), (-0.0f - _1418), _1418);
      _1424 = isnan(_1401) || isnan(_1421);
      _1426 = select(_1424, 0.0f, _1421);
      _1427 = min(select(_1424, 0.0f, _1401), _968);
      _1430 = cos(_1426) * _1427;
      _1431 = sin(_1426) * _1427;
      _1437 = min((sqrt((_1430 * _1430) + (_1431 * _1431)) * _53), _motionBlurParam.z);
      _1441 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1246, _1247), 0.0f))).x));
      _1442 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1246, _1247), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1446 = _1441 - _193;
      _1454 = dot(float2(saturate(_1446 + 0.5f), saturate(0.5f - _1446)), float2(_1350, saturate((_1437 * _982) - _1347)));
      _1455 = (_1336 > _1441);
      _1456 = (_1437 > _1332);
      _1458 = select((_1456 && _1455), _1454, dot(float2(saturate(_1341 + 0.5f), saturate(0.5f - _1341)), float2(_1350, saturate((_1332 * _982) - _1347))));
      _1460 = select((_1456 || _1455), _1454, _1458);
      _1467 = _35 + 2.0f;
      _1469 = _1467 * 0.25f;
      _1470 = (3.0f - _35) * 0.25f;
      _1481 = min(max(((_714 * _1469) + TEXCOORD.x), _706), _712);
      _1482 = min(max(((_715 * _1469) + TEXCOORD.y), _707), _713);
      _1485 = min(max(((_1470 * _716) + TEXCOORD.x), _706), _712);
      _1486 = min(max(((_1470 * _717) + TEXCOORD.y), _707), _713);
      _1489 = (uint)(_1481 * _textureSizeAndInvSize.x);
      _1490 = (uint)(_1482 * _textureSizeAndInvSize.y);
      _1491 = __3__36__0__0__g_velocity.Load(int3(_1489, _1490, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1494 = _1491.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
      if (!_892) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1504 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1489)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1490)))) * 0.5f))), 0));
        _1509 = (_1504.x + _1494);
        _1510 = _1504.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1509 = _1494;
        _1510 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1511 = _1510 - (_886 * _1491.y);
      if (!_910) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1520 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1489)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1490)))) * 0.25f))), 0));
        _1526 = (_1520.x + _1509);
        _1527 = (_1520.y + _1511);
      } else {
        _1526 = _1509;
        _1527 = _1511;
      }
      _1530 = (_1526 * _931) + _1526;
      _1531 = (_1527 * _931) + _1527;
      _1535 = sqrt((_1531 * _1531) + (_1530 * _1530));
      _1536 = abs(_1531);
      _1537 = abs(_1530);
      _1540 = min(_1537, _1536) / max(_1537, _1536);
      _1541 = _1540 * _1540;
      _1546 = ((((_1541 * 0.0872929f) + -0.301895f) * _1541) + 1.0f) * _1540;
      _1549 = select((_1536 > _1537), (1.5707964f - _1546), _1546);
      _1552 = select((_1530 < 0.0f), (3.1415927f - _1549), _1549);
      _1555 = select((_1531 < 0.0f), (-0.0f - _1552), _1552);
      _1558 = isnan(_1535) || isnan(_1555);
      _1560 = select(_1558, 0.0f, _1555);
      _1561 = min(select(_1558, 0.0f, _1535), _968);
      _1564 = cos(_1560) * _1561;
      _1565 = sin(_1560) * _1561;
      _1571 = min((sqrt((_1564 * _1564) + (_1565 * _1565)) * _53), _motionBlurParam.z);
      _1575 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1481, _1482), 0.0f))).x));
      _1576 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1481, _1482), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1580 = _1575 - _193;
      _1586 = max(_1228, 0.0f);
      _1589 = saturate(_1105 - _1586);  // [sem: expr_sat]
      _1594 = (uint)(_1485 * _textureSizeAndInvSize.x);
      _1595 = (uint)(_1486 * _textureSizeAndInvSize.y);
      _1596 = __3__36__0__0__g_velocity.Load(int3(_1594, _1595, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1599 = _1596.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
      if (!_892) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1609 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1594)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1595)))) * 0.5f))), 0));
        _1614 = (_1609.x + _1599);
        _1615 = _1609.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1614 = _1599;
        _1615 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1616 = _1615 - (_886 * _1596.y);
      if (!_910) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1625 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1594)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1595)))) * 0.25f))), 0));
        _1631 = (_1625.x + _1614);
        _1632 = (_1625.y + _1616);
      } else {
        _1631 = _1614;
        _1632 = _1616;
      }
      _1635 = (_1631 * _931) + _1631;
      _1636 = (_1632 * _931) + _1632;
      _1640 = sqrt((_1636 * _1636) + (_1635 * _1635));
      _1641 = abs(_1636);
      _1642 = abs(_1635);
      _1645 = min(_1642, _1641) / max(_1642, _1641);
      _1646 = _1645 * _1645;
      _1651 = ((((_1646 * 0.0872929f) + -0.301895f) * _1646) + 1.0f) * _1645;
      _1654 = select((_1641 > _1642), (1.5707964f - _1651), _1651);
      _1657 = select((_1635 < 0.0f), (3.1415927f - _1654), _1654);
      _1660 = select((_1636 < 0.0f), (-0.0f - _1657), _1657);
      _1663 = isnan(_1640) || isnan(_1660);
      _1665 = select(_1663, 0.0f, _1660);
      _1666 = min(select(_1663, 0.0f, _1640), _968);
      _1669 = cos(_1665) * _1666;
      _1670 = sin(_1665) * _1666;
      _1676 = min((sqrt((_1669 * _1669) + (_1670 * _1670)) * _53), _motionBlurParam.z);
      _1680 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1485, _1486), 0.0f))).x));
      _1681 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1485, _1486), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1685 = _1680 - _193;
      _1693 = dot(float2(saturate(_1685 + 0.5f), saturate(0.5f - _1685)), float2(_1589, saturate((_1676 * _982) - _1586)));
      _1694 = (_1575 > _1680);
      _1695 = (_1676 > _1571);
      _1697 = select((_1695 && _1694), _1693, dot(float2(saturate(_1580 + 0.5f), saturate(0.5f - _1580)), float2(_1589, saturate((_1571 * _982) - _1586))));
      _1699 = select((_1695 || _1694), _1693, _1697);
      _1708 = (_35 + 3.0f) * 0.25f;
      _1709 = (4.0f - _35) * 0.25f;
      _1720 = min(max(((_714 * _1708) + TEXCOORD.x), _706), _712);
      _1721 = min(max(((_715 * _1708) + TEXCOORD.y), _707), _713);
      _1724 = min(max(((_1709 * _716) + TEXCOORD.x), _706), _712);
      _1725 = min(max(((_1709 * _717) + TEXCOORD.y), _707), _713);
      _1728 = (uint)(_1720 * _textureSizeAndInvSize.x);
      _1729 = (uint)(_1721 * _textureSizeAndInvSize.y);
      _1730 = __3__36__0__0__g_velocity.Load(int3(_1728, _1729, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1733 = _1730.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
      if (!_892) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1743 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1728)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1729)))) * 0.5f))), 0));
        _1748 = (_1743.x + _1733);
        _1749 = _1743.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1748 = _1733;
        _1749 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1750 = _1749 - (_886 * _1730.y);
      if (!_910) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1759 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1728)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1729)))) * 0.25f))), 0));
        _1765 = (_1759.x + _1748);
        _1766 = (_1759.y + _1750);
      } else {
        _1765 = _1748;
        _1766 = _1750;
      }
      _1769 = (_1765 * _931) + _1765;
      _1770 = (_1766 * _931) + _1766;
      _1774 = sqrt((_1770 * _1770) + (_1769 * _1769));
      _1775 = abs(_1770);
      _1776 = abs(_1769);
      _1779 = min(_1776, _1775) / max(_1776, _1775);
      _1780 = _1779 * _1779;
      _1785 = ((((_1780 * 0.0872929f) + -0.301895f) * _1780) + 1.0f) * _1779;
      _1788 = select((_1775 > _1776), (1.5707964f - _1785), _1785);
      _1791 = select((_1769 < 0.0f), (3.1415927f - _1788), _1788);
      _1794 = select((_1770 < 0.0f), (-0.0f - _1791), _1791);
      _1797 = isnan(_1774) || isnan(_1794);
      _1799 = select(_1797, 0.0f, _1794);
      _1800 = min(select(_1797, 0.0f, _1774), _968);
      _1803 = cos(_1799) * _1800;
      _1804 = sin(_1799) * _1800;
      _1810 = min((sqrt((_1803 * _1803) + (_1804 * _1804)) * _53), _motionBlurParam.z);
      _1814 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1720, _1721), 0.0f))).x));
      _1815 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1720, _1721), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1819 = _1814 - _193;
      _1825 = max(_1467, 0.0f);
      _1828 = saturate(_1105 - _1825);  // [sem: expr_sat]
      _1833 = (uint)(_1724 * _textureSizeAndInvSize.x);
      _1834 = (uint)(_1725 * _textureSizeAndInvSize.y);
      _1835 = __3__36__0__0__g_velocity.Load(int3(_1833, _1834, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1838 = _1835.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
      if (!_892) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1848 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1833)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1834)))) * 0.5f))), 0));
        _1853 = (_1848.x + _1838);
        _1854 = _1848.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1853 = _1838;
        _1854 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1855 = _1854 - (_886 * _1835.y);
      if (!_910) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1864 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1833)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1834)))) * 0.25f))), 0));
        _1870 = (_1864.x + _1853);
        _1871 = (_1864.y + _1855);
      } else {
        _1870 = _1853;
        _1871 = _1855;
      }
      _1874 = (_1870 * _931) + _1870;
      _1875 = (_1871 * _931) + _1871;
      _1879 = sqrt((_1875 * _1875) + (_1874 * _1874));
      _1880 = abs(_1875);
      _1881 = abs(_1874);
      _1884 = min(_1881, _1880) / max(_1881, _1880);
      _1885 = _1884 * _1884;
      _1890 = ((((_1885 * 0.0872929f) + -0.301895f) * _1885) + 1.0f) * _1884;
      _1893 = select((_1880 > _1881), (1.5707964f - _1890), _1890);
      _1896 = select((_1874 < 0.0f), (3.1415927f - _1893), _1893);
      _1899 = select((_1875 < 0.0f), (-0.0f - _1896), _1896);
      _1902 = isnan(_1879) || isnan(_1899);
      _1904 = select(_1902, 0.0f, _1899);
      _1905 = min(select(_1902, 0.0f, _1879), _968);
      _1908 = cos(_1904) * _1905;
      _1909 = sin(_1904) * _1905;
      _1915 = min((sqrt((_1908 * _1908) + (_1909 * _1909)) * _53), _motionBlurParam.z);
      _1919 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1724, _1725), 0.0f))).x));
      _1920 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1724, _1725), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1924 = _1919 - _193;
      _1932 = dot(float2(saturate(_1924 + 0.5f), saturate(0.5f - _1924)), float2(_1828, saturate((_1915 * _982) - _1825)));
      _1933 = (_1814 > _1919);
      _1934 = (_1915 > _1810);
      _1936 = select((_1934 && _1933), _1932, dot(float2(saturate(_1819 + 0.5f), saturate(0.5f - _1819)), float2(_1828, saturate((_1810 * _982) - _1825))));
      _1938 = select((_1934 || _1933), _1932, _1936);
      _1977 = 1.0f - ((((((((_1221 + _1219) + _1458) + _1460) + _1697) + _1699) + _1936) + _1938) * 0.125f);
      _1985 = ((_1977 * _364) + (((((((((_1221 * _1203.x) + (_1219 * _1096.x)) + (_1458 * _1337.x)) + (_1460 * _1442.x)) + (_1697 * _1576.x)) + (_1699 * _1681.x)) + (_1936 * _1815.x)) + (_1938 * _1920.x)) * 0.125f));
      _1986 = ((_1977 * _365) + (((((((((_1221 * _1203.y) + (_1219 * _1096.y)) + (_1458 * _1337.y)) + (_1460 * _1442.y)) + (_1697 * _1576.y)) + (_1699 * _1681.y)) + (_1936 * _1815.y)) + (_1938 * _1920.y)) * 0.125f));
      _1987 = ((_1977 * _366) + (((((((((_1221 * _1203.z) + (_1219 * _1096.z)) + (_1458 * _1337.z)) + (_1460 * _1442.z)) + (_1697 * _1576.z)) + (_1699 * _1681.z)) + (_1936 * _1815.z)) + (_1938 * _1920.z)) * 0.125f));
    }
    _1988 = _137 * 2.0f;
    _1989 = _138 * 2.0f;
    _1995 = saturate(sqrt((_1988 * _1988) + (_1989 * _1989)) * 25.0f);  // [sem: expr_sat]
    _2005 = ((((_723 * 0.61312f) + _364) + (_724 * 0.33951f)) + (_725 * 0.04737f)) + (_1995 * (_1985 - _364));
    _2009 = ((((_723 * 0.0702f) + _365) + (_724 * 0.91636f)) + (_725 * 0.01345f)) + (_1995 * (_1986 - _365));
    _2013 = ((((_723 * 0.02062f) + _366) + (_724 * 0.10958f)) + (_725 * 0.8698f)) + (_1995 * (_1987 - _366));
    _2018 = (float)((uint)((uint)(((uint)((uint)(_colorCorrectionColor.w)) >> 16) & 255)));
    _2021 = (float)((uint)((uint)(((uint)((uint)(_colorCorrectionColor.w)) >> 8) & 255)));
    _2023 = (float)((uint)((uint)(_colorCorrectionColor.w & 255)));
    _2054 = _2005 / max(1e-05f, select(((_2018 * 0.003921569f) < 0.04045f), (_2018 * 0.000303527f), exp2(log2((_2018 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _2055 = _2009 / max(1e-05f, select(((_2021 * 0.003921569f) < 0.04045f), (_2021 * 0.000303527f), exp2(log2((_2021 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _2056 = _2013 / max(1e-05f, select(((_2023 * 0.003921569f) < 0.04045f), (_2023 * 0.000303527f), exp2(log2((_2023 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _2084 = (_colorCorrectionIntensity.w * ((_2005 - _2054) + (((_2005 / max(1e-05f, _autoWhiteBalanceColor.x)) - _2005) * 0.75f))) + _2054;
    _2085 = (_colorCorrectionIntensity.w * ((_2009 - _2055) + (((_2009 / max(1e-05f, _autoWhiteBalanceColor.y)) - _2009) * 0.75f))) + _2055;
    _2086 = (((_2013 - _2056) + (((_2013 / max(1e-05f, _autoWhiteBalanceColor.z)) - _2013) * 0.75f)) * _colorCorrectionIntensity.w) + _2056;
    _2112 = select((_adaptationTintColor.x <= 0.0031308f), (_adaptationTintColor.x * 12.92f), (((pow(_adaptationTintColor.x, 0.41666666f)) * 1.055f) + -0.055f));
    _2113 = select((_adaptationTintColor.y <= 0.0031308f), (_adaptationTintColor.y * 12.92f), (((pow(_adaptationTintColor.y, 0.41666666f)) * 1.055f) + -0.055f));
    _2114 = select((_adaptationTintColor.z <= 0.0031308f), (_adaptationTintColor.z * 12.92f), (((pow(_adaptationTintColor.z, 0.41666666f)) * 1.055f) + -0.055f));
    _2127 = ((_2113 * 0.33951f) + (_2112 * 0.61312f)) + (_2114 * 0.04737f);
    _2128 = ((_2113 * 0.91636f) + (_2112 * 0.0702f)) + (_2114 * 0.01345f);
    _2129 = ((_2113 * 0.10958f) + (_2112 * 0.02062f)) + (_2114 * 0.8698f);
    _2134 = max(dot(float3(_2127, _2128, _2129), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _2135 = (_2127 * _2084) / _2134;
    _2136 = (_2128 * _2085) / _2134;
    _2137 = (_2129 * _2086) / _2134;
    _2139 = saturate(_adaptationTintColor.w);  // [sem: expr_sat]
    _2140 = dot(float3(_2084, _2085, _2086), float3(0.212671f, 0.71516f, 0.072169f));
    _2145 = max(dot(float3(_2135, _2136, _2137), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _2166 = -0.0f - min(0.0f, (-0.0f - (_2084 + ((((_2140 * _2135) / _2145) - _2084) * _2139))));
    _2167 = -0.0f - min(0.0f, (-0.0f - (_2085 + ((((_2140 * _2136) / _2145) - _2085) * _2139))));
    _2168 = -0.0f - min(0.0f, (-0.0f - (_2086 + ((((_2140 * _2137) / _2145) - _2086) * _2139))));
    _2190 = min(max((9000.0f - (5000.0f / (exp2(exp2(log2(abs((_time.w * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f))), 1000.0f), 40000.0f) * 0.01f;
    if (!(_2190 <= 66.0f)) {
      _2198 = log2(_2190 + -60.0f);
      _2207 = (exp2(_2198 * -0.075514846f) * 1.1298909f);
      _2208 = saturate(exp2(_2198 * -0.13320476f) * 1.2929362f);  // [sem: expr_sat]
    } else {
      _2207 = ((log2(_2190) * 0.27038395f) + -0.6318414f);
      _2208 = 1.0f;  // [sem: expr_sat]
    }
    _2209 = saturate(_2207);  // [sem: _2207_sat]
    if (!(_2190 >= 66.0f)) {
      if (!(_2190 <= 19.0f)) {
        _2220 = saturate((log2(_2190 + -10.0f) * 0.37652227f) + -1.1962541f);  // [sem: expr_sat]
      } else {
        _2220 = 0.0f;  // [sem: expr_sat]
      }
    } else {
      _2220 = 1.0f;  // [sem: expr_sat]
    }
    _2242 = select((_2208 < 0.04045f), (_2208 * 0.07739938f), exp2(log2((_2208 + 0.055f) * 0.94786733f) * 2.4f));
    _2243 = select((_2209 < 0.04045f), (_2209 * 0.07739938f), exp2(log2((_2209 + 0.055f) * 0.94786733f) * 2.4f));
    _2244 = select((_2220 < 0.04045f), (_2220 * 0.07739938f), exp2(log2((_2220 + 0.055f) * 0.94786733f) * 2.4f));
    _2272 = _2166 / max(1e-05f, ((((((_2242 * 0.61312f) + -1.0f) + (_2243 * 0.33951f)) + (_2244 * 0.04737f)) * _renderParam.y) + 1.0f));
    _2273 = _2167 / max(1e-05f, ((((((_2242 * 0.0702f) + -1.0f) + (_2243 * 0.91636f)) + (_2244 * 0.01345f)) * _renderParam.y) + 1.0f));
    _2274 = _2168 / max(1e-05f, ((((((_2242 * 0.02062f) + -1.0f) + (_2243 * 0.10958f)) + (_2244 * 0.8698f)) * _renderParam.y) + 1.0f));
    _2282 = ((max(max(_2166, _2167), _2168) + min(min(_2166, _2167), _2168)) * 0.5f) / max(1e-05f, ((max(max(_2272, _2273), _2274) + min(min(_2272, _2273), _2274)) * 0.5f));
    _2287 = (_2282 * _2272);
    _2288 = (_2282 * _2273);
    _2289 = (_2282 * _2274);
  }
  SV_Target.x = _2287;
  SV_Target.y = _2288;
  SV_Target.z = _2289;
  SV_Target.w = _367;
  return SV_Target;
}
