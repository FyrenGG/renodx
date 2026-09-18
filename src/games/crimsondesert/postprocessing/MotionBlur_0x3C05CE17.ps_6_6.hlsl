// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports "../shared.h" for the effective RenoDX option gates and injected constants used below.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture3D<float4> __3__36__0__0__g_texFroxel : register(t153, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t12, space36);

Texture2D<float4> __3__36__0__0__g_depth : register(t17, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_velocityTile : register(t20, space36);

Texture2D<float4> __3__36__0__0__g_glareResult : register(t60, space36);

Texture2D<float4> __3__36__0__0__g_distortionOffsetHalf : register(t61, space36);

Texture2D<float4> __3__36__0__0__g_distortionOffsetQuarter : register(t62, space36);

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
  float2 _sceneConstantDummy;
};

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b31, space35) {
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

cbuffer __3__35__0__0__AutoWhiteBalanceColorConstantBuffer : register(b45, space35) {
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

static const float _global_0[12] = { -1.0f, -1.0f, 1.0f, 1.0f, 1.0f, 1.0f, 1.0f, -1.0f, 1.0f, -1.0f, 1.0f, 1.0f };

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
  float _268;
  float _291;
  float _292;
  float _293;
  float _294;
  int _295;
  int _296;
  float _365;
  float _366;
  float _367;
  float _368;
  float _627;
  float _628;
  float _640;
  float _907;
  float _908;
  float _926;
  float _927;
  float _1025;
  float _1026;
  float _1042;
  float _1043;
  float _1137;
  float _1138;
  float _1154;
  float _1155;
  float _1271;
  float _1272;
  float _1288;
  float _1289;
  float _1376;
  float _1377;
  float _1393;
  float _1394;
  float _1510;
  float _1511;
  float _1527;
  float _1528;
  float _1615;
  float _1616;
  float _1632;
  float _1633;
  float _1749;
  float _1750;
  float _1766;
  float _1767;
  float _1854;
  float _1855;
  float _1871;
  float _1872;
  float _1986;
  float _1987;
  float _1988;
  float _2208;
  float _2209;
  float _2221;
  float _2288;
  float _2289;
  float _2290;
  float _233;
  float _234;
  float _235;
  float _236;
  float _246;
  float _247;
  float4 _272;
  float _283;
  float _312;
  float _313;
  float4 _316;
  float _320;
  float _324;
  float4 _327;
  float _332;
  float _333;
  float _334;
  float _335;
  float _345;
  float _347;
  float _349;
  float _351;
  int _356;
  int _357;
  float _369;
  float _378;
  float _379;
  float _380;
  float _381;
  float4 _383;
  float _387;
  float4 _388;
  float _392;
  float4 _393;
  float4 _397;
  float _408;
  float _411;
  float _414;
  float _419;
  float _426;
  float _433;
  float _438;
  float _441;
  float _443;
  float _474;
  float _475;
  float _476;
  float _504;
  float _505;
  float _506;
  float _532;
  float _533;
  float _534;
  float _547;
  float _548;
  float _549;
  float _554;
  float _555;
  float _556;
  float _557;
  float _559;
  float _560;
  float _565;
  float _586;
  float _587;
  float _588;
  float _610;
  float _618;
  float _629;
  float _662;
  float _663;
  float _664;
  float _692;
  float _693;
  float _694;
  float _702;
  float _707;
  float _708;
  float _713;
  float _714;
  float _715;
  float _716;
  float _717;
  float _718;
  float4 _720;
  float _724;
  float _725;
  float _726;
  float _741;
  float _742;
  float4 _760;
  float4 _764;
  float _773;
  float _774;
  float4 _791;
  float4 _798;
  float _807;
  float _808;
  float4 _825;
  float4 _832;
  float _841;
  float _842;
  float4 _859;
  float4 _866;
  uint _879;
  uint _880;
  float2 _882;
  float _885;
  float _887;
  uint _891;
  bool _893;
  float4 _902;
  float _909;
  bool _911;
  float4 _920;
  float _932;
  float _935;
  float _936;
  float _940;
  float _941;
  float _942;
  float _945;
  float _946;
  float _951;
  float _954;
  float _957;
  float _960;
  bool _963;
  float _965;
  float _969;
  float _970;
  float _973;
  float _974;
  float _983;
  float _985;
  float _986;
  float _997;
  float _998;
  float _1001;
  float _1002;
  uint _1005;
  uint _1006;
  float2 _1007;
  float _1010;
  float4 _1020;
  float _1027;
  float4 _1036;
  float _1046;
  float _1047;
  float _1051;
  float _1052;
  float _1053;
  float _1056;
  float _1057;
  float _1062;
  float _1065;
  float _1068;
  float _1071;
  bool _1074;
  float _1076;
  float _1077;
  float _1080;
  float _1081;
  float _1087;
  float _1095;
  float4 _1097;
  float _1101;
  float _1106;
  float _1109;
  float _1112;
  uint _1117;
  uint _1118;
  float2 _1119;
  float _1122;
  float4 _1132;
  float _1139;
  float4 _1148;
  float _1158;
  float _1159;
  float _1163;
  float _1164;
  float _1165;
  float _1168;
  float _1169;
  float _1174;
  float _1177;
  float _1180;
  float _1183;
  bool _1186;
  float _1188;
  float _1189;
  float _1192;
  float _1193;
  float _1199;
  float _1203;
  float4 _1204;
  float _1208;
  float _1216;
  bool _1217;
  bool _1218;
  float _1220;
  float _1222;
  float _1229;
  float _1231;
  float _1232;
  float _1243;
  float _1244;
  float _1247;
  float _1248;
  uint _1251;
  uint _1252;
  float2 _1253;
  float _1256;
  float4 _1266;
  float _1273;
  float4 _1282;
  float _1292;
  float _1293;
  float _1297;
  float _1298;
  float _1299;
  float _1302;
  float _1303;
  float _1308;
  float _1311;
  float _1314;
  float _1317;
  bool _1320;
  float _1322;
  float _1323;
  float _1326;
  float _1327;
  float _1333;
  float _1337;
  float4 _1338;
  float _1342;
  float _1348;
  float _1351;
  uint _1356;
  uint _1357;
  float2 _1358;
  float _1361;
  float4 _1371;
  float _1378;
  float4 _1387;
  float _1397;
  float _1398;
  float _1402;
  float _1403;
  float _1404;
  float _1407;
  float _1408;
  float _1413;
  float _1416;
  float _1419;
  float _1422;
  bool _1425;
  float _1427;
  float _1428;
  float _1431;
  float _1432;
  float _1438;
  float _1442;
  float4 _1443;
  float _1447;
  float _1455;
  bool _1456;
  bool _1457;
  float _1459;
  float _1461;
  float _1468;
  float _1470;
  float _1471;
  float _1482;
  float _1483;
  float _1486;
  float _1487;
  uint _1490;
  uint _1491;
  float2 _1492;
  float _1495;
  float4 _1505;
  float _1512;
  float4 _1521;
  float _1531;
  float _1532;
  float _1536;
  float _1537;
  float _1538;
  float _1541;
  float _1542;
  float _1547;
  float _1550;
  float _1553;
  float _1556;
  bool _1559;
  float _1561;
  float _1562;
  float _1565;
  float _1566;
  float _1572;
  float _1576;
  float4 _1577;
  float _1581;
  float _1587;
  float _1590;
  uint _1595;
  uint _1596;
  float2 _1597;
  float _1600;
  float4 _1610;
  float _1617;
  float4 _1626;
  float _1636;
  float _1637;
  float _1641;
  float _1642;
  float _1643;
  float _1646;
  float _1647;
  float _1652;
  float _1655;
  float _1658;
  float _1661;
  bool _1664;
  float _1666;
  float _1667;
  float _1670;
  float _1671;
  float _1677;
  float _1681;
  float4 _1682;
  float _1686;
  float _1694;
  bool _1695;
  bool _1696;
  float _1698;
  float _1700;
  float _1709;
  float _1710;
  float _1721;
  float _1722;
  float _1725;
  float _1726;
  uint _1729;
  uint _1730;
  float2 _1731;
  float _1734;
  float4 _1744;
  float _1751;
  float4 _1760;
  float _1770;
  float _1771;
  float _1775;
  float _1776;
  float _1777;
  float _1780;
  float _1781;
  float _1786;
  float _1789;
  float _1792;
  float _1795;
  bool _1798;
  float _1800;
  float _1801;
  float _1804;
  float _1805;
  float _1811;
  float _1815;
  float4 _1816;
  float _1820;
  float _1826;
  float _1829;
  uint _1834;
  uint _1835;
  float2 _1836;
  float _1839;
  float4 _1849;
  float _1856;
  float4 _1865;
  float _1875;
  float _1876;
  float _1880;
  float _1881;
  float _1882;
  float _1885;
  float _1886;
  float _1891;
  float _1894;
  float _1897;
  float _1900;
  bool _1903;
  float _1905;
  float _1906;
  float _1909;
  float _1910;
  float _1916;
  float _1920;
  float4 _1921;
  float _1925;
  float _1933;
  bool _1934;
  bool _1935;
  float _1937;
  float _1939;
  float _1978;
  float _1989;
  float _1990;
  float _1996;
  float _2006;
  float _2010;
  float _2014;
  float _2019;
  float _2022;
  float _2024;
  float _2055;
  float _2056;
  float _2057;
  float _2085;
  float _2086;
  float _2087;
  float _2113;
  float _2114;
  float _2115;
  float _2128;
  float _2129;
  float _2130;
  float _2135;
  float _2136;
  float _2137;
  float _2138;
  float _2140;
  float _2141;
  float _2146;
  float _2167;
  float _2168;
  float _2169;
  float _2191;
  float _2199;
  float _2210;
  float _2243;
  float _2244;
  float _2245;
  float _2273;
  float _2274;
  float _2275;
  float _2283;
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
  if (_backgroundBlurParam1.z > 0.5f) {
    _233 = mad((_invViewProjRelative[3].z), _192, mad((_invViewProjRelative[3].y), _57, ((_invViewProjRelative[3].x) * _56))) + (_invViewProjRelative[3].w);
    _234 = (mad((_invViewProjRelative[0].z), _192, mad((_invViewProjRelative[0].y), _57, ((_invViewProjRelative[0].x) * _56))) + (_invViewProjRelative[0].w)) / _233;
    _235 = (mad((_invViewProjRelative[1].z), _192, mad((_invViewProjRelative[1].y), _57, ((_invViewProjRelative[1].x) * _56))) + (_invViewProjRelative[1].w)) / _233;
    _236 = (mad((_invViewProjRelative[2].z), _192, mad((_invViewProjRelative[2].y), _57, ((_invViewProjRelative[2].x) * _56))) + (_invViewProjRelative[2].w)) / _233;
    _246 = max(0.0f, (_volumeSize.z + -48.0f));
    _247 = max(0.0f, sqrt(((_235 * _235) + (_234 * _234)) + (_236 * _236)));
    if (!(_247 <= 128.0f)) {
      if (!(_246 <= 0.0f)) {
        _268 = ((log2((((_247 + -128.0f) * 0.0078125f) * (exp2(_246 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _268 = 48.0f;
      }
    } else {
      _268 = (log2((_247 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _272 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(TEXCOORD.x, TEXCOORD.y, (_268 / _volumeSize.z)), 0.0f);
    if (_272.w < 0.9f) {
      _283 = min((((saturate(_193 * 1e-05f) * 98.0f) + 2.0f) * (1.0f - sqrt(_272.w))), 2.2f);
      _291 = _47.x;
      _292 = _47.y;
      _293 = _47.z;
      _294 = _47.w;
      _295 = ((int)(uint)((int)((_60.x < 1e-07f) || (_60.x == 1.0f))));
      _296 = 0;
      while(true) {
        _312 = (((_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_296)) * (uint)(3))))), 11u)]) * _283) * _textureSizeAndInvSize.z) + TEXCOORD.x;
        _313 = (((_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_296)) * (uint)(3))))), 11u)]) * _283) * _textureSizeAndInvSize.w) + TEXCOORD.y;
        _316 = __3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_312, _313), 0.0f);  // [sem: _3__36__0__0__g_depth_sampleLod]
        _320 = saturate((_316.x - _60.x) * 10000.0f);  // [sem: expr_sat]
        _324 = _global_0[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(_296)) * (uint)(3))))), 11u)];
        _327 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_312, _313), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
        _332 = _327.x * _324;
        _333 = _327.y * _324;
        _334 = _327.z * _324;
        _335 = _327.w * _324;
        _345 = (_332 + _291) + ((_47.x - _332) * _320);
        _347 = (_333 + _292) + ((_47.y - _333) * _320);
        _349 = (_334 + _293) + ((_47.z - _334) * _320);
        _351 = (_335 + _294) + ((_47.w - _335) * _320);
        _356 = ((int)(uint)((int)((_316.x < 1e-07f) || (_316.x == 1.0f)))) & _295;
        _357 = (int)(_296) + (int)(1);
        if (!(_357 == 4)) {
          _291 = _345;
          _292 = _347;
          _293 = _349;
          _294 = _351;
          _295 = _356;
          _296 = _357;
          continue;
        }
        while(true) {
          if (_356 == 0) {
            _365 = (_345 * 0.2f);
            _366 = (_347 * 0.2f);
            _367 = (_349 * 0.2f);
            _368 = (_351 * 0.2f);
          } else {
            _365 = _47.x;
            _366 = _47.y;
            _367 = _47.z;
            _368 = _47.w;
          }
          break;
        }
        break;
      }
    } else {
      _365 = _47.x;
      _366 = _47.y;
      _367 = _47.z;
      _368 = _47.w;
    }
  } else {
    _365 = _47.x;
    _366 = _47.y;
    _367 = _47.z;
    _368 = _47.w;
  }
  _369 = _187 * _187;
  if (_369 < 0.25f) {
    _378 = _textureSizeAndInvSize.z * 4.0f;
    _379 = _textureSizeAndInvSize.w * 4.0f;
    _380 = TEXCOORD.x - _378;
    _381 = TEXCOORD.y - _379;
    // [sem: _3__36__0__0__g_glareResult_sampleLod]
    _383 = __3__36__0__0__g_glareResult.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_380, _381), 0.0f);
    _387 = _378 + TEXCOORD.x;
    // [sem: _3__36__0__0__g_glareResult_sampleLod]
    _388 = __3__36__0__0__g_glareResult.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_387, _381), 0.0f);
    _392 = _379 + TEXCOORD.y;
    // [sem: _3__36__0__0__g_glareResult_sampleLod]
    _393 = __3__36__0__0__g_glareResult.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_380, _392), 0.0f);
    // [sem: _3__36__0__0__g_glareResult_sampleLod]
    _397 = __3__36__0__0__g_glareResult.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_387, _392), 0.0f);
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
    _408 = (((_388.z + _383.z) + _393.z) + _397.z) / _bloomDecodeExp;
    _411 = (((_388.y + _383.y) + _393.y) + _397.y) / _bloomDecodeExp;
    _414 = (((_388.x + _383.x) + _393.x) + _397.x) / _bloomDecodeExp;
    // RenoDX: <<< [Patch: BloomExposureDecodeMatch]

    // RenoDX: >>> [Patch: BloomStrength] [Version: 1.16.00]
    // Description: Scales the decoded bloom/glare contribution before it is mixed into the scene
    //              colour so the effect's overall intensity becomes user controllable. The scale is
    //              1.0 at the default setting, which reproduces the native bloom amount exactly,
    //              and 0.0 removes bloom entirely.
    {
      float _bloomScale = BLOOM_STRENGTH;
      _408 *= _bloomScale;
      _411 *= _bloomScale;
      _414 *= _bloomScale;
    }
    // RenoDX: <<< [Patch: BloomStrength]
    _419 = ((((_411 * 0.33951f) + (_414 * 0.61312f)) + (_408 * 0.04737f)) * 0.25f) + _365;
    _426 = ((((_411 * 0.91636f) + (_414 * 0.0702f)) + (_408 * 0.01345f)) * 0.25f) + _366;
    _433 = ((((_411 * 0.10958f) + (_414 * 0.02062f)) + (_408 * 0.8698f)) * 0.25f) + _367;
    _438 = (float)((uint)((uint)(((uint)((uint)(_colorCorrectionColor.w)) >> 16) & 255)));
    _441 = (float)((uint)((uint)(((uint)((uint)(_colorCorrectionColor.w)) >> 8) & 255)));
    _443 = (float)((uint)((uint)(_colorCorrectionColor.w & 255)));
    _474 = _419 / max(1e-05f, select(((_438 * 0.003921569f) < 0.04045f), (_438 * 0.000303527f), exp2(log2((_438 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _475 = _426 / max(1e-05f, select(((_441 * 0.003921569f) < 0.04045f), (_441 * 0.000303527f), exp2(log2((_441 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _476 = _433 / max(1e-05f, select(((_443 * 0.003921569f) < 0.04045f), (_443 * 0.000303527f), exp2(log2((_443 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _504 = (_colorCorrectionIntensity.w * ((_419 - _474) + (((_419 / max(1e-05f, _autoWhiteBalanceColor.x)) - _419) * 0.75f))) + _474;
    _505 = (_colorCorrectionIntensity.w * ((_426 - _475) + (((_426 / max(1e-05f, _autoWhiteBalanceColor.y)) - _426) * 0.75f))) + _475;
    _506 = (((_433 - _476) + (((_433 / max(1e-05f, _autoWhiteBalanceColor.z)) - _433) * 0.75f)) * _colorCorrectionIntensity.w) + _476;
    _532 = select((_adaptationTintColor.x <= 0.0031308f), (_adaptationTintColor.x * 12.92f), (((pow(_adaptationTintColor.x, 0.41666666f)) * 1.055f) + -0.055f));
    _533 = select((_adaptationTintColor.y <= 0.0031308f), (_adaptationTintColor.y * 12.92f), (((pow(_adaptationTintColor.y, 0.41666666f)) * 1.055f) + -0.055f));
    _534 = select((_adaptationTintColor.z <= 0.0031308f), (_adaptationTintColor.z * 12.92f), (((pow(_adaptationTintColor.z, 0.41666666f)) * 1.055f) + -0.055f));
    _547 = ((_533 * 0.33951f) + (_532 * 0.61312f)) + (_534 * 0.04737f);
    _548 = ((_533 * 0.91636f) + (_532 * 0.0702f)) + (_534 * 0.01345f);
    _549 = ((_533 * 0.10958f) + (_532 * 0.02062f)) + (_534 * 0.8698f);
    _554 = max(dot(float3(_547, _548, _549), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _555 = (_547 * _504) / _554;
    _556 = (_548 * _505) / _554;
    _557 = (_549 * _506) / _554;
    _559 = saturate(_adaptationTintColor.w);  // [sem: expr_sat]
    _560 = dot(float3(_504, _505, _506), float3(0.212671f, 0.71516f, 0.072169f));
    _565 = max(dot(float3(_555, _556, _557), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _586 = -0.0f - min(0.0f, (-0.0f - (_504 + ((((_560 * _555) / _565) - _504) * _559))));
    _587 = -0.0f - min(0.0f, (-0.0f - (_505 + ((((_560 * _556) / _565) - _505) * _559))));
    _588 = -0.0f - min(0.0f, (-0.0f - (_506 + ((((_560 * _557) / _565) - _506) * _559))));
    _610 = min(max((9000.0f - (5000.0f / (exp2(exp2(log2(abs((_time.w * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f))), 1000.0f), 40000.0f) * 0.01f;
    if (!(_610 <= 66.0f)) {
      _618 = log2(_610 + -60.0f);
      _627 = (exp2(_618 * -0.075514846f) * 1.1298909f);
      _628 = saturate(exp2(_618 * -0.13320476f) * 1.2929362f);  // [sem: expr_sat]
    } else {
      _627 = ((log2(_610) * 0.27038395f) + -0.6318414f);
      _628 = 1.0f;  // [sem: expr_sat]
    }
    _629 = saturate(_627);  // [sem: _627_sat]
    if (!(_610 >= 66.0f)) {
      if (!(_610 <= 19.0f)) {
        _640 = saturate((log2(_610 + -10.0f) * 0.37652227f) + -1.1962541f);  // [sem: expr_sat]
      } else {
        _640 = 0.0f;  // [sem: expr_sat]
      }
    } else {
      _640 = 1.0f;  // [sem: expr_sat]
    }
    _662 = select((_628 < 0.04045f), (_628 * 0.07739938f), exp2(log2((_628 + 0.055f) * 0.94786733f) * 2.4f));
    _663 = select((_629 < 0.04045f), (_629 * 0.07739938f), exp2(log2((_629 + 0.055f) * 0.94786733f) * 2.4f));
    _664 = select((_640 < 0.04045f), (_640 * 0.07739938f), exp2(log2((_640 + 0.055f) * 0.94786733f) * 2.4f));
    _692 = _586 / max(1e-05f, ((((((_662 * 0.61312f) + -1.0f) + (_663 * 0.33951f)) + (_664 * 0.04737f)) * _renderParam.y) + 1.0f));
    _693 = _587 / max(1e-05f, ((((((_662 * 0.0702f) + -1.0f) + (_663 * 0.91636f)) + (_664 * 0.01345f)) * _renderParam.y) + 1.0f));
    _694 = _588 / max(1e-05f, ((((((_662 * 0.02062f) + -1.0f) + (_663 * 0.10958f)) + (_664 * 0.8698f)) * _renderParam.y) + 1.0f));
    _702 = ((max(max(_586, _587), _588) + min(min(_586, _587), _588)) * 0.5f) / max(1e-05f, ((max(max(_692, _693), _694) + min(min(_692, _693), _694)) * 0.5f));
    _2288 = (_702 * _692);
    _2289 = (_702 * _693);
    _2290 = (_702 * _694);
  } else {
    _707 = _textureSizeAndInvSize.z * 0.5f;
    _708 = _textureSizeAndInvSize.w * 0.5f;
    _713 = (_textureSizeAndInvSize.x + -0.5f) * _textureSizeAndInvSize.z;
    _714 = (_textureSizeAndInvSize.y + -0.5f) * _textureSizeAndInvSize.w;
    _715 = _textureSizeAndInvSize.z * _171;
    _716 = _textureSizeAndInvSize.w * _172;
    _717 = -0.0f - _715;
    _718 = -0.0f - _716;
    // [sem: _3__36__0__0__g_glareResult_sampleLod]
    _720 = __3__36__0__0__g_glareResult.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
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
    _724 = _720.x / _bloomDecodeExp2;  // [sem: _3__36__0__0__g_glareResult_sampleLod_derived]
    _725 = _720.y / _bloomDecodeExp2;  // [sem: _3__36__0__0__g_glareResult_sampleLod_derived]
    _726 = _720.z / _bloomDecodeExp2;  // [sem: _3__36__0__0__g_glareResult_sampleLod_derived]
    // RenoDX: <<< [Patch: BloomExposureDecodeMatch]

    // RenoDX: >>> [Patch: BloomStrength] [Version: 1.16.00]
    // Description: High-motion branch counterpart of the bloom intensity control. Scales the decoded
    //              bloom/glare contribution before it is mixed into the scene colour. The scale is
    //              1.0 at the default setting, reproducing the native bloom amount exactly, and 0.0
    //              removes bloom entirely.
    {
      float _bloomScale2 = BLOOM_STRENGTH;
      _724 *= _bloomScale2;
      _725 *= _bloomScale2;
      _726 *= _bloomScale2;
    }
    // RenoDX: <<< [Patch: BloomStrength]
    if ((_189 * _189) > (_369 * 0.4f)) {
      _741 = _35 * 0.25f;
      _742 = (1.0f - _35) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _760 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_715 * _741) + TEXCOORD.x), _707), _713), min(max(((_716 * _741) + TEXCOORD.y), _708), _714)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _764 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_742 * _717) + TEXCOORD.x), _707), _713), min(max(((_742 * _718) + TEXCOORD.y), _708), _714)), 0.0f);
      _773 = (_35 + 1.0f) * 0.25f;
      _774 = (2.0f - _35) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _791 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_715 * _773) + TEXCOORD.x), _707), _713), min(max(((_716 * _773) + TEXCOORD.y), _708), _714)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _798 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_774 * _717) + TEXCOORD.x), _707), _713), min(max(((_774 * _718) + TEXCOORD.y), _708), _714)), 0.0f);
      _807 = (_35 + 2.0f) * 0.25f;
      _808 = (3.0f - _35) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _825 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_715 * _807) + TEXCOORD.x), _707), _713), min(max(((_716 * _807) + TEXCOORD.y), _708), _714)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _832 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_808 * _717) + TEXCOORD.x), _707), _713), min(max(((_808 * _718) + TEXCOORD.y), _708), _714)), 0.0f);
      _841 = (_35 + 3.0f) * 0.25f;
      _842 = (4.0f - _35) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _859 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_715 * _841) + TEXCOORD.x), _707), _713), min(max(((_716 * _841) + TEXCOORD.y), _708), _714)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _866 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_842 * _717) + TEXCOORD.x), _707), _713), min(max(((_842 * _718) + TEXCOORD.y), _708), _714)), 0.0f);
      _1986 = ((((((((_764.x + _760.x) + _791.x) + _798.x) + _825.x) + _832.x) + _859.x) + _866.x) * 0.125f);
      _1987 = ((((((((_764.y + _760.y) + _791.y) + _798.y) + _825.y) + _832.y) + _859.y) + _866.y) * 0.125f);
      _1988 = ((((((((_764.z + _760.z) + _791.z) + _798.z) + _825.z) + _832.z) + _859.z) + _866.z) * 0.125f);
    } else {
      _879 = (uint)(_textureSizeAndInvSize.x * TEXCOORD.x);
      _880 = (uint)(_textureSizeAndInvSize.y * TEXCOORD.y);
      _882 = __3__36__0__0__g_velocity.Load(int3(_879, _880, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _885 = _882.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
      _887 = (_textureSizeAndInvSize.y / _textureSizeAndInvSize.x) * _motionBlurParam.x;
      _891 = (uint)(_backgroundBlurParam1.w);
      _893 = ((_891 & 1) == 0);
      if (!_893) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _902 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_879)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_880)))) * 0.5f))), 0));
        _907 = (_902.x + _885);
        _908 = _902.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _907 = _885;
        _908 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _909 = _908 - (_887 * _882.y);
      _911 = ((_891 & 2) == 0);
      if (!_911) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _920 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_879)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_880)))) * 0.25f))), 0));
        _926 = (_920.x + _907);
        _927 = (_920.y + _909);
      } else {
        _926 = _907;
        _927 = _909;
      }
      _932 = -0.0f - max(_temporalReprojectionParams.x, _temporalReprojectionParams.w);
      _935 = (_926 * _932) + _926;
      _936 = (_927 * _932) + _927;
      _940 = sqrt((_935 * _935) + (_936 * _936));
      _941 = abs(_936);
      _942 = abs(_935);
      _945 = min(_942, _941) / max(_942, _941);
      _946 = _945 * _945;
      _951 = ((((_946 * 0.0872929f) + -0.301895f) * _946) + 1.0f) * _945;
      _954 = select((_941 > _942), (1.5707964f - _951), _951);
      _957 = select((_935 < 0.0f), (3.1415927f - _954), _954);
      _960 = select((_936 < 0.0f), (-0.0f - _957), _957);
      _963 = isnan(_940) || isnan(_960);
      _965 = select(_963, 0.0f, _960);
      _969 = min((_textureSizeAndInvSize.x * 0.00026041668f), (_textureSizeAndInvSize.y * 0.00046296295f)) * 0.04f;
      _970 = min(select(_963, 0.0f, _940), _969);
      _973 = cos(_965) * _970;
      _974 = sin(_965) * _970;
      _983 = 4.0f / _187;
      _985 = _35 * 0.25f;
      _986 = (1.0f - _35) * 0.25f;
      _997 = min(max(((_715 * _985) + TEXCOORD.x), _707), _713);
      _998 = min(max(((_716 * _985) + TEXCOORD.y), _708), _714);
      _1001 = min(max(((_986 * _717) + TEXCOORD.x), _707), _713);
      _1002 = min(max(((_986 * _718) + TEXCOORD.y), _708), _714);
      _1005 = (uint)(_997 * _textureSizeAndInvSize.x);
      _1006 = (uint)(_998 * _textureSizeAndInvSize.y);
      _1007 = __3__36__0__0__g_velocity.Load(int3(_1005, _1006, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1010 = _1007.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
      if (!_893) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1020 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1005)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1006)))) * 0.5f))), 0));
        _1025 = (_1020.x + _1010);
        _1026 = _1020.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1025 = _1010;
        _1026 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1027 = _1026 - (_887 * _1007.y);
      if (!_911) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1036 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1005)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1006)))) * 0.25f))), 0));
        _1042 = (_1036.x + _1025);
        _1043 = (_1036.y + _1027);
      } else {
        _1042 = _1025;
        _1043 = _1027;
      }
      _1046 = (_1042 * _932) + _1042;
      _1047 = (_1043 * _932) + _1043;
      _1051 = sqrt((_1047 * _1047) + (_1046 * _1046));
      _1052 = abs(_1047);
      _1053 = abs(_1046);
      _1056 = min(_1053, _1052) / max(_1053, _1052);
      _1057 = _1056 * _1056;
      _1062 = ((((_1057 * 0.0872929f) + -0.301895f) * _1057) + 1.0f) * _1056;
      _1065 = select((_1052 > _1053), (1.5707964f - _1062), _1062);
      _1068 = select((_1046 < 0.0f), (3.1415927f - _1065), _1065);
      _1071 = select((_1047 < 0.0f), (-0.0f - _1068), _1068);
      _1074 = isnan(_1051) || isnan(_1071);
      _1076 = select(_1074, 0.0f, _1071);
      _1077 = min(select(_1074, 0.0f, _1051), _969);
      _1080 = cos(_1076) * _1077;
      _1081 = sin(_1076) * _1077;
      _1087 = min((sqrt((_1080 * _1080) + (_1081 * _1081)) * _53), _motionBlurParam.z);
      _1095 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_997, _998), 0.0f))).x));
      _1097 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_997, _998), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1101 = _1095 - _193;
      _1106 = _983 * max(0.0f, (min((sqrt((_973 * _973) + (_974 * _974)) * _53), _motionBlurParam.z) + -1.0f));
      _1109 = max((_35 + -1.0f), 0.0f);
      _1112 = saturate(_1106 - _1109);  // [sem: expr_sat]
      _1117 = (uint)(_1001 * _textureSizeAndInvSize.x);
      _1118 = (uint)(_1002 * _textureSizeAndInvSize.y);
      _1119 = __3__36__0__0__g_velocity.Load(int3(_1117, _1118, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1122 = _1119.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
      if (!_893) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1132 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1117)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1118)))) * 0.5f))), 0));
        _1137 = (_1132.x + _1122);
        _1138 = _1132.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1137 = _1122;
        _1138 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1139 = _1138 - (_887 * _1119.y);
      if (!_911) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1148 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1117)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1118)))) * 0.25f))), 0));
        _1154 = (_1148.x + _1137);
        _1155 = (_1148.y + _1139);
      } else {
        _1154 = _1137;
        _1155 = _1139;
      }
      _1158 = (_1154 * _932) + _1154;
      _1159 = (_1155 * _932) + _1155;
      _1163 = sqrt((_1159 * _1159) + (_1158 * _1158));
      _1164 = abs(_1159);
      _1165 = abs(_1158);
      _1168 = min(_1165, _1164) / max(_1165, _1164);
      _1169 = _1168 * _1168;
      _1174 = ((((_1169 * 0.0872929f) + -0.301895f) * _1169) + 1.0f) * _1168;
      _1177 = select((_1164 > _1165), (1.5707964f - _1174), _1174);
      _1180 = select((_1158 < 0.0f), (3.1415927f - _1177), _1177);
      _1183 = select((_1159 < 0.0f), (-0.0f - _1180), _1180);
      _1186 = isnan(_1163) || isnan(_1183);
      _1188 = select(_1186, 0.0f, _1183);
      _1189 = min(select(_1186, 0.0f, _1163), _969);
      _1192 = cos(_1188) * _1189;
      _1193 = sin(_1188) * _1189;
      _1199 = min((sqrt((_1192 * _1192) + (_1193 * _1193)) * _53), _motionBlurParam.z);
      _1203 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1001, _1002), 0.0f))).x));
      _1204 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1001, _1002), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1208 = _1203 - _193;
      _1216 = dot(float2(saturate(_1208 + 0.5f), saturate(0.5f - _1208)), float2(_1112, saturate((_1199 * _983) - _1109)));
      _1217 = (_1095 > _1203);
      _1218 = (_1199 > _1087);
      _1220 = select((_1218 && _1217), _1216, dot(float2(saturate(_1101 + 0.5f), saturate(0.5f - _1101)), float2(_1112, saturate((_1087 * _983) - _1109))));
      _1222 = select((_1218 || _1217), _1216, _1220);
      _1229 = _35 + 1.0f;
      _1231 = _1229 * 0.25f;
      _1232 = (2.0f - _35) * 0.25f;
      _1243 = min(max(((_715 * _1231) + TEXCOORD.x), _707), _713);
      _1244 = min(max(((_716 * _1231) + TEXCOORD.y), _708), _714);
      _1247 = min(max(((_1232 * _717) + TEXCOORD.x), _707), _713);
      _1248 = min(max(((_1232 * _718) + TEXCOORD.y), _708), _714);
      _1251 = (uint)(_1243 * _textureSizeAndInvSize.x);
      _1252 = (uint)(_1244 * _textureSizeAndInvSize.y);
      _1253 = __3__36__0__0__g_velocity.Load(int3(_1251, _1252, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1256 = _1253.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
      if (!_893) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1266 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1251)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1252)))) * 0.5f))), 0));
        _1271 = (_1266.x + _1256);
        _1272 = _1266.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1271 = _1256;
        _1272 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1273 = _1272 - (_887 * _1253.y);
      if (!_911) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1282 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1251)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1252)))) * 0.25f))), 0));
        _1288 = (_1282.x + _1271);
        _1289 = (_1282.y + _1273);
      } else {
        _1288 = _1271;
        _1289 = _1273;
      }
      _1292 = (_1288 * _932) + _1288;
      _1293 = (_1289 * _932) + _1289;
      _1297 = sqrt((_1293 * _1293) + (_1292 * _1292));
      _1298 = abs(_1293);
      _1299 = abs(_1292);
      _1302 = min(_1299, _1298) / max(_1299, _1298);
      _1303 = _1302 * _1302;
      _1308 = ((((_1303 * 0.0872929f) + -0.301895f) * _1303) + 1.0f) * _1302;
      _1311 = select((_1298 > _1299), (1.5707964f - _1308), _1308);
      _1314 = select((_1292 < 0.0f), (3.1415927f - _1311), _1311);
      _1317 = select((_1293 < 0.0f), (-0.0f - _1314), _1314);
      _1320 = isnan(_1297) || isnan(_1317);
      _1322 = select(_1320, 0.0f, _1317);
      _1323 = min(select(_1320, 0.0f, _1297), _969);
      _1326 = cos(_1322) * _1323;
      _1327 = sin(_1322) * _1323;
      _1333 = min((sqrt((_1326 * _1326) + (_1327 * _1327)) * _53), _motionBlurParam.z);
      _1337 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1243, _1244), 0.0f))).x));
      _1338 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1243, _1244), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1342 = _1337 - _193;
      _1348 = max(_35, 0.0f);
      _1351 = saturate(_1106 - _1348);  // [sem: expr_sat]
      _1356 = (uint)(_1247 * _textureSizeAndInvSize.x);
      _1357 = (uint)(_1248 * _textureSizeAndInvSize.y);
      _1358 = __3__36__0__0__g_velocity.Load(int3(_1356, _1357, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1361 = _1358.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
      if (!_893) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1371 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1356)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1357)))) * 0.5f))), 0));
        _1376 = (_1371.x + _1361);
        _1377 = _1371.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1376 = _1361;
        _1377 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1378 = _1377 - (_887 * _1358.y);
      if (!_911) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1387 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1356)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1357)))) * 0.25f))), 0));
        _1393 = (_1387.x + _1376);
        _1394 = (_1387.y + _1378);
      } else {
        _1393 = _1376;
        _1394 = _1378;
      }
      _1397 = (_1393 * _932) + _1393;
      _1398 = (_1394 * _932) + _1394;
      _1402 = sqrt((_1398 * _1398) + (_1397 * _1397));
      _1403 = abs(_1398);
      _1404 = abs(_1397);
      _1407 = min(_1404, _1403) / max(_1404, _1403);
      _1408 = _1407 * _1407;
      _1413 = ((((_1408 * 0.0872929f) + -0.301895f) * _1408) + 1.0f) * _1407;
      _1416 = select((_1403 > _1404), (1.5707964f - _1413), _1413);
      _1419 = select((_1397 < 0.0f), (3.1415927f - _1416), _1416);
      _1422 = select((_1398 < 0.0f), (-0.0f - _1419), _1419);
      _1425 = isnan(_1402) || isnan(_1422);
      _1427 = select(_1425, 0.0f, _1422);
      _1428 = min(select(_1425, 0.0f, _1402), _969);
      _1431 = cos(_1427) * _1428;
      _1432 = sin(_1427) * _1428;
      _1438 = min((sqrt((_1431 * _1431) + (_1432 * _1432)) * _53), _motionBlurParam.z);
      _1442 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1247, _1248), 0.0f))).x));
      _1443 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1247, _1248), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1447 = _1442 - _193;
      _1455 = dot(float2(saturate(_1447 + 0.5f), saturate(0.5f - _1447)), float2(_1351, saturate((_1438 * _983) - _1348)));
      _1456 = (_1337 > _1442);
      _1457 = (_1438 > _1333);
      _1459 = select((_1457 && _1456), _1455, dot(float2(saturate(_1342 + 0.5f), saturate(0.5f - _1342)), float2(_1351, saturate((_1333 * _983) - _1348))));
      _1461 = select((_1457 || _1456), _1455, _1459);
      _1468 = _35 + 2.0f;
      _1470 = _1468 * 0.25f;
      _1471 = (3.0f - _35) * 0.25f;
      _1482 = min(max(((_715 * _1470) + TEXCOORD.x), _707), _713);
      _1483 = min(max(((_716 * _1470) + TEXCOORD.y), _708), _714);
      _1486 = min(max(((_1471 * _717) + TEXCOORD.x), _707), _713);
      _1487 = min(max(((_1471 * _718) + TEXCOORD.y), _708), _714);
      _1490 = (uint)(_1482 * _textureSizeAndInvSize.x);
      _1491 = (uint)(_1483 * _textureSizeAndInvSize.y);
      _1492 = __3__36__0__0__g_velocity.Load(int3(_1490, _1491, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1495 = _1492.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
      if (!_893) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1505 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1490)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1491)))) * 0.5f))), 0));
        _1510 = (_1505.x + _1495);
        _1511 = _1505.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1510 = _1495;
        _1511 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1512 = _1511 - (_887 * _1492.y);
      if (!_911) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1521 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1490)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1491)))) * 0.25f))), 0));
        _1527 = (_1521.x + _1510);
        _1528 = (_1521.y + _1512);
      } else {
        _1527 = _1510;
        _1528 = _1512;
      }
      _1531 = (_1527 * _932) + _1527;
      _1532 = (_1528 * _932) + _1528;
      _1536 = sqrt((_1532 * _1532) + (_1531 * _1531));
      _1537 = abs(_1532);
      _1538 = abs(_1531);
      _1541 = min(_1538, _1537) / max(_1538, _1537);
      _1542 = _1541 * _1541;
      _1547 = ((((_1542 * 0.0872929f) + -0.301895f) * _1542) + 1.0f) * _1541;
      _1550 = select((_1537 > _1538), (1.5707964f - _1547), _1547);
      _1553 = select((_1531 < 0.0f), (3.1415927f - _1550), _1550);
      _1556 = select((_1532 < 0.0f), (-0.0f - _1553), _1553);
      _1559 = isnan(_1536) || isnan(_1556);
      _1561 = select(_1559, 0.0f, _1556);
      _1562 = min(select(_1559, 0.0f, _1536), _969);
      _1565 = cos(_1561) * _1562;
      _1566 = sin(_1561) * _1562;
      _1572 = min((sqrt((_1565 * _1565) + (_1566 * _1566)) * _53), _motionBlurParam.z);
      _1576 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1482, _1483), 0.0f))).x));
      _1577 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1482, _1483), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1581 = _1576 - _193;
      _1587 = max(_1229, 0.0f);
      _1590 = saturate(_1106 - _1587);  // [sem: expr_sat]
      _1595 = (uint)(_1486 * _textureSizeAndInvSize.x);
      _1596 = (uint)(_1487 * _textureSizeAndInvSize.y);
      _1597 = __3__36__0__0__g_velocity.Load(int3(_1595, _1596, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1600 = _1597.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
      if (!_893) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1610 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1595)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1596)))) * 0.5f))), 0));
        _1615 = (_1610.x + _1600);
        _1616 = _1610.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1615 = _1600;
        _1616 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1617 = _1616 - (_887 * _1597.y);
      if (!_911) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1626 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1595)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1596)))) * 0.25f))), 0));
        _1632 = (_1626.x + _1615);
        _1633 = (_1626.y + _1617);
      } else {
        _1632 = _1615;
        _1633 = _1617;
      }
      _1636 = (_1632 * _932) + _1632;
      _1637 = (_1633 * _932) + _1633;
      _1641 = sqrt((_1637 * _1637) + (_1636 * _1636));
      _1642 = abs(_1637);
      _1643 = abs(_1636);
      _1646 = min(_1643, _1642) / max(_1643, _1642);
      _1647 = _1646 * _1646;
      _1652 = ((((_1647 * 0.0872929f) + -0.301895f) * _1647) + 1.0f) * _1646;
      _1655 = select((_1642 > _1643), (1.5707964f - _1652), _1652);
      _1658 = select((_1636 < 0.0f), (3.1415927f - _1655), _1655);
      _1661 = select((_1637 < 0.0f), (-0.0f - _1658), _1658);
      _1664 = isnan(_1641) || isnan(_1661);
      _1666 = select(_1664, 0.0f, _1661);
      _1667 = min(select(_1664, 0.0f, _1641), _969);
      _1670 = cos(_1666) * _1667;
      _1671 = sin(_1666) * _1667;
      _1677 = min((sqrt((_1670 * _1670) + (_1671 * _1671)) * _53), _motionBlurParam.z);
      _1681 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1486, _1487), 0.0f))).x));
      _1682 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1486, _1487), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1686 = _1681 - _193;
      _1694 = dot(float2(saturate(_1686 + 0.5f), saturate(0.5f - _1686)), float2(_1590, saturate((_1677 * _983) - _1587)));
      _1695 = (_1576 > _1681);
      _1696 = (_1677 > _1572);
      _1698 = select((_1696 && _1695), _1694, dot(float2(saturate(_1581 + 0.5f), saturate(0.5f - _1581)), float2(_1590, saturate((_1572 * _983) - _1587))));
      _1700 = select((_1696 || _1695), _1694, _1698);
      _1709 = (_35 + 3.0f) * 0.25f;
      _1710 = (4.0f - _35) * 0.25f;
      _1721 = min(max(((_715 * _1709) + TEXCOORD.x), _707), _713);
      _1722 = min(max(((_716 * _1709) + TEXCOORD.y), _708), _714);
      _1725 = min(max(((_1710 * _717) + TEXCOORD.x), _707), _713);
      _1726 = min(max(((_1710 * _718) + TEXCOORD.y), _708), _714);
      _1729 = (uint)(_1721 * _textureSizeAndInvSize.x);
      _1730 = (uint)(_1722 * _textureSizeAndInvSize.y);
      _1731 = __3__36__0__0__g_velocity.Load(int3(_1729, _1730, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1734 = _1731.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
      if (!_893) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1744 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1729)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1730)))) * 0.5f))), 0));
        _1749 = (_1744.x + _1734);
        _1750 = _1744.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1749 = _1734;
        _1750 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1751 = _1750 - (_887 * _1731.y);
      if (!_911) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1760 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1729)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1730)))) * 0.25f))), 0));
        _1766 = (_1760.x + _1749);
        _1767 = (_1760.y + _1751);
      } else {
        _1766 = _1749;
        _1767 = _1751;
      }
      _1770 = (_1766 * _932) + _1766;
      _1771 = (_1767 * _932) + _1767;
      _1775 = sqrt((_1771 * _1771) + (_1770 * _1770));
      _1776 = abs(_1771);
      _1777 = abs(_1770);
      _1780 = min(_1777, _1776) / max(_1777, _1776);
      _1781 = _1780 * _1780;
      _1786 = ((((_1781 * 0.0872929f) + -0.301895f) * _1781) + 1.0f) * _1780;
      _1789 = select((_1776 > _1777), (1.5707964f - _1786), _1786);
      _1792 = select((_1770 < 0.0f), (3.1415927f - _1789), _1789);
      _1795 = select((_1771 < 0.0f), (-0.0f - _1792), _1792);
      _1798 = isnan(_1775) || isnan(_1795);
      _1800 = select(_1798, 0.0f, _1795);
      _1801 = min(select(_1798, 0.0f, _1775), _969);
      _1804 = cos(_1800) * _1801;
      _1805 = sin(_1800) * _1801;
      _1811 = min((sqrt((_1804 * _1804) + (_1805 * _1805)) * _53), _motionBlurParam.z);
      _1815 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1721, _1722), 0.0f))).x));
      _1816 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1721, _1722), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1820 = _1815 - _193;
      _1826 = max(_1468, 0.0f);
      _1829 = saturate(_1106 - _1826);  // [sem: expr_sat]
      _1834 = (uint)(_1725 * _textureSizeAndInvSize.x);
      _1835 = (uint)(_1726 * _textureSizeAndInvSize.y);
      _1836 = __3__36__0__0__g_velocity.Load(int3(_1834, _1835, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1839 = _1836.x * _motionBlurParam.x;  // [sem: _3__36__0__0__g_velocity_load_derived]
      if (!_893) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1849 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1834)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1835)))) * 0.5f))), 0));
        _1854 = (_1849.x + _1839);
        _1855 = _1849.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1854 = _1839;
        _1855 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1856 = _1855 - (_887 * _1836.y);
      if (!_911) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1865 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1834)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1835)))) * 0.25f))), 0));
        _1871 = (_1865.x + _1854);
        _1872 = (_1865.y + _1856);
      } else {
        _1871 = _1854;
        _1872 = _1856;
      }
      _1875 = (_1871 * _932) + _1871;
      _1876 = (_1872 * _932) + _1872;
      _1880 = sqrt((_1876 * _1876) + (_1875 * _1875));
      _1881 = abs(_1876);
      _1882 = abs(_1875);
      _1885 = min(_1882, _1881) / max(_1882, _1881);
      _1886 = _1885 * _1885;
      _1891 = ((((_1886 * 0.0872929f) + -0.301895f) * _1886) + 1.0f) * _1885;
      _1894 = select((_1881 > _1882), (1.5707964f - _1891), _1891);
      _1897 = select((_1875 < 0.0f), (3.1415927f - _1894), _1894);
      _1900 = select((_1876 < 0.0f), (-0.0f - _1897), _1897);
      _1903 = isnan(_1880) || isnan(_1900);
      _1905 = select(_1903, 0.0f, _1900);
      _1906 = min(select(_1903, 0.0f, _1880), _969);
      _1909 = cos(_1905) * _1906;
      _1910 = sin(_1905) * _1906;
      _1916 = min((sqrt((_1909 * _1909) + (_1910 * _1910)) * _53), _motionBlurParam.z);
      _1920 = _nearFarProj.x / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1725, _1726), 0.0f))).x));
      _1921 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1725, _1726), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1925 = _1920 - _193;
      _1933 = dot(float2(saturate(_1925 + 0.5f), saturate(0.5f - _1925)), float2(_1829, saturate((_1916 * _983) - _1826)));
      _1934 = (_1815 > _1920);
      _1935 = (_1916 > _1811);
      _1937 = select((_1935 && _1934), _1933, dot(float2(saturate(_1820 + 0.5f), saturate(0.5f - _1820)), float2(_1829, saturate((_1811 * _983) - _1826))));
      _1939 = select((_1935 || _1934), _1933, _1937);
      _1978 = 1.0f - ((((((((_1222 + _1220) + _1459) + _1461) + _1698) + _1700) + _1937) + _1939) * 0.125f);
      _1986 = ((_1978 * _365) + (((((((((_1222 * _1204.x) + (_1220 * _1097.x)) + (_1459 * _1338.x)) + (_1461 * _1443.x)) + (_1698 * _1577.x)) + (_1700 * _1682.x)) + (_1937 * _1816.x)) + (_1939 * _1921.x)) * 0.125f));
      _1987 = ((_1978 * _366) + (((((((((_1222 * _1204.y) + (_1220 * _1097.y)) + (_1459 * _1338.y)) + (_1461 * _1443.y)) + (_1698 * _1577.y)) + (_1700 * _1682.y)) + (_1937 * _1816.y)) + (_1939 * _1921.y)) * 0.125f));
      _1988 = ((_1978 * _367) + (((((((((_1222 * _1204.z) + (_1220 * _1097.z)) + (_1459 * _1338.z)) + (_1461 * _1443.z)) + (_1698 * _1577.z)) + (_1700 * _1682.z)) + (_1937 * _1816.z)) + (_1939 * _1921.z)) * 0.125f));
    }
    _1989 = _137 * 2.0f;
    _1990 = _138 * 2.0f;
    _1996 = saturate(sqrt((_1989 * _1989) + (_1990 * _1990)) * 25.0f);  // [sem: expr_sat]
    _2006 = ((((_724 * 0.61312f) + _365) + (_725 * 0.33951f)) + (_726 * 0.04737f)) + (_1996 * (_1986 - _365));
    _2010 = ((((_724 * 0.0702f) + _366) + (_725 * 0.91636f)) + (_726 * 0.01345f)) + (_1996 * (_1987 - _366));
    _2014 = ((((_724 * 0.02062f) + _367) + (_725 * 0.10958f)) + (_726 * 0.8698f)) + (_1996 * (_1988 - _367));
    _2019 = (float)((uint)((uint)(((uint)((uint)(_colorCorrectionColor.w)) >> 16) & 255)));
    _2022 = (float)((uint)((uint)(((uint)((uint)(_colorCorrectionColor.w)) >> 8) & 255)));
    _2024 = (float)((uint)((uint)(_colorCorrectionColor.w & 255)));
    _2055 = _2006 / max(1e-05f, select(((_2019 * 0.003921569f) < 0.04045f), (_2019 * 0.000303527f), exp2(log2((_2019 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _2056 = _2010 / max(1e-05f, select(((_2022 * 0.003921569f) < 0.04045f), (_2022 * 0.000303527f), exp2(log2((_2022 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _2057 = _2014 / max(1e-05f, select(((_2024 * 0.003921569f) < 0.04045f), (_2024 * 0.000303527f), exp2(log2((_2024 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _2085 = (_colorCorrectionIntensity.w * ((_2006 - _2055) + (((_2006 / max(1e-05f, _autoWhiteBalanceColor.x)) - _2006) * 0.75f))) + _2055;
    _2086 = (_colorCorrectionIntensity.w * ((_2010 - _2056) + (((_2010 / max(1e-05f, _autoWhiteBalanceColor.y)) - _2010) * 0.75f))) + _2056;
    _2087 = (((_2014 - _2057) + (((_2014 / max(1e-05f, _autoWhiteBalanceColor.z)) - _2014) * 0.75f)) * _colorCorrectionIntensity.w) + _2057;
    _2113 = select((_adaptationTintColor.x <= 0.0031308f), (_adaptationTintColor.x * 12.92f), (((pow(_adaptationTintColor.x, 0.41666666f)) * 1.055f) + -0.055f));
    _2114 = select((_adaptationTintColor.y <= 0.0031308f), (_adaptationTintColor.y * 12.92f), (((pow(_adaptationTintColor.y, 0.41666666f)) * 1.055f) + -0.055f));
    _2115 = select((_adaptationTintColor.z <= 0.0031308f), (_adaptationTintColor.z * 12.92f), (((pow(_adaptationTintColor.z, 0.41666666f)) * 1.055f) + -0.055f));
    _2128 = ((_2114 * 0.33951f) + (_2113 * 0.61312f)) + (_2115 * 0.04737f);
    _2129 = ((_2114 * 0.91636f) + (_2113 * 0.0702f)) + (_2115 * 0.01345f);
    _2130 = ((_2114 * 0.10958f) + (_2113 * 0.02062f)) + (_2115 * 0.8698f);
    _2135 = max(dot(float3(_2128, _2129, _2130), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _2136 = (_2128 * _2085) / _2135;
    _2137 = (_2129 * _2086) / _2135;
    _2138 = (_2130 * _2087) / _2135;
    _2140 = saturate(_adaptationTintColor.w);  // [sem: expr_sat]
    _2141 = dot(float3(_2085, _2086, _2087), float3(0.212671f, 0.71516f, 0.072169f));
    _2146 = max(dot(float3(_2136, _2137, _2138), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _2167 = -0.0f - min(0.0f, (-0.0f - (_2085 + ((((_2141 * _2136) / _2146) - _2085) * _2140))));
    _2168 = -0.0f - min(0.0f, (-0.0f - (_2086 + ((((_2141 * _2137) / _2146) - _2086) * _2140))));
    _2169 = -0.0f - min(0.0f, (-0.0f - (_2087 + ((((_2141 * _2138) / _2146) - _2087) * _2140))));
    _2191 = min(max((9000.0f - (5000.0f / (exp2(exp2(log2(abs((_time.w * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f))), 1000.0f), 40000.0f) * 0.01f;
    if (!(_2191 <= 66.0f)) {
      _2199 = log2(_2191 + -60.0f);
      _2208 = (exp2(_2199 * -0.075514846f) * 1.1298909f);
      _2209 = saturate(exp2(_2199 * -0.13320476f) * 1.2929362f);  // [sem: expr_sat]
    } else {
      _2208 = ((log2(_2191) * 0.27038395f) + -0.6318414f);
      _2209 = 1.0f;  // [sem: expr_sat]
    }
    _2210 = saturate(_2208);  // [sem: _2208_sat]
    if (!(_2191 >= 66.0f)) {
      if (!(_2191 <= 19.0f)) {
        _2221 = saturate((log2(_2191 + -10.0f) * 0.37652227f) + -1.1962541f);  // [sem: expr_sat]
      } else {
        _2221 = 0.0f;  // [sem: expr_sat]
      }
    } else {
      _2221 = 1.0f;  // [sem: expr_sat]
    }
    _2243 = select((_2209 < 0.04045f), (_2209 * 0.07739938f), exp2(log2((_2209 + 0.055f) * 0.94786733f) * 2.4f));
    _2244 = select((_2210 < 0.04045f), (_2210 * 0.07739938f), exp2(log2((_2210 + 0.055f) * 0.94786733f) * 2.4f));
    _2245 = select((_2221 < 0.04045f), (_2221 * 0.07739938f), exp2(log2((_2221 + 0.055f) * 0.94786733f) * 2.4f));
    _2273 = _2167 / max(1e-05f, ((((((_2243 * 0.61312f) + -1.0f) + (_2244 * 0.33951f)) + (_2245 * 0.04737f)) * _renderParam.y) + 1.0f));
    _2274 = _2168 / max(1e-05f, ((((((_2243 * 0.0702f) + -1.0f) + (_2244 * 0.91636f)) + (_2245 * 0.01345f)) * _renderParam.y) + 1.0f));
    _2275 = _2169 / max(1e-05f, ((((((_2243 * 0.02062f) + -1.0f) + (_2244 * 0.10958f)) + (_2245 * 0.8698f)) * _renderParam.y) + 1.0f));
    _2283 = ((max(max(_2167, _2168), _2169) + min(min(_2167, _2168), _2169)) * 0.5f) / max(1e-05f, ((max(max(_2273, _2274), _2275) + min(min(_2273, _2274), _2275)) * 0.5f));
    _2288 = (_2283 * _2273);
    _2289 = (_2283 * _2274);
    _2290 = (_2283 * _2275);
  }
  SV_Target.x = _2288;
  SV_Target.y = _2289;
  SV_Target.z = _2290;
  SV_Target.w = _368;
  return SV_Target;
}
