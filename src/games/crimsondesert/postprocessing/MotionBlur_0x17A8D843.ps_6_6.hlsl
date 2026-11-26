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
  float _28;
  float _29;
  float _30;
  float _31;
  float _35;
  float4 _47;
  float _52;
  float _53;
  float _56;
  float _57;
  float4 _60;
  float _63;
  float _64;
  float _71;
  float _72;
  float4 _78;
  float _84;
  float _85;
  float _86;
  float _87;
  float _89;
  float _90;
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
  float _191;
  float _192;
  float _193;
  uint _196;
  float _202;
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
  float _617;
  float _618;
  float _630;
  float _897;
  float _898;
  float _916;
  float _917;
  float _1015;
  float _1016;
  float _1032;
  float _1033;
  float _1127;
  float _1128;
  float _1144;
  float _1145;
  float _1261;
  float _1262;
  float _1278;
  float _1279;
  float _1366;
  float _1367;
  float _1383;
  float _1384;
  float _1500;
  float _1501;
  float _1517;
  float _1518;
  float _1605;
  float _1606;
  float _1622;
  float _1623;
  float _1739;
  float _1740;
  float _1756;
  float _1757;
  float _1844;
  float _1845;
  float _1861;
  float _1862;
  float _1976;
  float _1977;
  float _1978;
  float _2189;
  float _2190;
  float _2202;
  float _2269;
  float _2270;
  float _2271;
  float _206;
  float _207;
  float _208;
  float _209;
  float _211;
  float _212;
  float _213;
  float _214;
  float _216;
  float _217;
  float _218;
  float _219;
  float _221;
  float _222;
  float _223;
  float _224;
  float _240;
  float _241;
  float _242;
  float _243;
  float _251;
  float _253;
  float _254;
  float4 _279;
  float _290;
  float _291;
  float _292;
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
  float _371;
  float _372;
  float _375;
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
  int _434;
  float _437;
  float _440;
  float _442;
  float _473;
  float _474;
  float _475;
  float _477;
  float _478;
  float _479;
  float _487;
  float _494;
  float _495;
  float _496;
  float _498;
  float _499;
  float _500;
  float _522;
  float _523;
  float _524;
  float _537;
  float _538;
  float _539;
  float _544;
  float _545;
  float _546;
  float _547;
  float _548;
  float _549;
  float _550;
  float _555;
  float _569;
  float _576;
  float _577;
  float _578;
  float _586;
  float _600;
  float _608;
  float _619;
  float _652;
  float _653;
  float _654;
  float _682;
  float _683;
  float _684;
  float _692;
  float _697;
  float _698;
  float _699;
  float _700;
  float _703;
  float _704;
  float _705;
  float _706;
  float _707;
  float _708;
  float4 _710;
  float _714;
  float _715;
  float _716;
  float _731;
  float _732;
  float4 _750;
  float4 _754;
  float _763;
  float _764;
  float4 _781;
  float4 _788;
  float _797;
  float _798;
  float4 _815;
  float4 _822;
  float _831;
  float _832;
  float4 _849;
  float4 _856;
  uint _869;
  uint _870;
  float2 _872;
  float _875;
  float _877;
  float _880;
  uint _881;
  bool _883;
  float4 _892;
  float _899;
  bool _901;
  float4 _910;
  float _919;
  float _920;
  float _922;
  float _925;
  float _926;
  float _930;
  float _931;
  float _932;
  float _935;
  float _936;
  float _941;
  float _944;
  float _947;
  float _950;
  bool _953;
  float _955;
  float _959;
  float _960;
  float _963;
  float _964;
  float _973;
  float _975;
  float _976;
  float _987;
  float _988;
  float _991;
  float _992;
  uint _995;
  uint _996;
  float2 _997;
  float _1000;
  float4 _1010;
  float _1017;
  float4 _1026;
  float _1036;
  float _1037;
  float _1041;
  float _1042;
  float _1043;
  float _1046;
  float _1047;
  float _1052;
  float _1055;
  float _1058;
  float _1061;
  bool _1064;
  float _1066;
  float _1067;
  float _1070;
  float _1071;
  float _1077;
  float _1083;
  float _1085;
  float4 _1087;
  float _1091;
  float _1096;
  float _1099;
  float _1102;
  uint _1107;
  uint _1108;
  float2 _1109;
  float _1112;
  float4 _1122;
  float _1129;
  float4 _1138;
  float _1148;
  float _1149;
  float _1153;
  float _1154;
  float _1155;
  float _1158;
  float _1159;
  float _1164;
  float _1167;
  float _1170;
  float _1173;
  bool _1176;
  float _1178;
  float _1179;
  float _1182;
  float _1183;
  float _1189;
  float _1193;
  float4 _1194;
  float _1198;
  float _1206;
  bool _1207;
  bool _1208;
  float _1210;
  float _1212;
  float _1219;
  float _1221;
  float _1222;
  float _1233;
  float _1234;
  float _1237;
  float _1238;
  uint _1241;
  uint _1242;
  float2 _1243;
  float _1246;
  float4 _1256;
  float _1263;
  float4 _1272;
  float _1282;
  float _1283;
  float _1287;
  float _1288;
  float _1289;
  float _1292;
  float _1293;
  float _1298;
  float _1301;
  float _1304;
  float _1307;
  bool _1310;
  float _1312;
  float _1313;
  float _1316;
  float _1317;
  float _1323;
  float _1327;
  float4 _1328;
  float _1332;
  float _1338;
  float _1341;
  uint _1346;
  uint _1347;
  float2 _1348;
  float _1351;
  float4 _1361;
  float _1368;
  float4 _1377;
  float _1387;
  float _1388;
  float _1392;
  float _1393;
  float _1394;
  float _1397;
  float _1398;
  float _1403;
  float _1406;
  float _1409;
  float _1412;
  bool _1415;
  float _1417;
  float _1418;
  float _1421;
  float _1422;
  float _1428;
  float _1432;
  float4 _1433;
  float _1437;
  float _1445;
  bool _1446;
  bool _1447;
  float _1449;
  float _1451;
  float _1458;
  float _1460;
  float _1461;
  float _1472;
  float _1473;
  float _1476;
  float _1477;
  uint _1480;
  uint _1481;
  float2 _1482;
  float _1485;
  float4 _1495;
  float _1502;
  float4 _1511;
  float _1521;
  float _1522;
  float _1526;
  float _1527;
  float _1528;
  float _1531;
  float _1532;
  float _1537;
  float _1540;
  float _1543;
  float _1546;
  bool _1549;
  float _1551;
  float _1552;
  float _1555;
  float _1556;
  float _1562;
  float _1566;
  float4 _1567;
  float _1571;
  float _1577;
  float _1580;
  uint _1585;
  uint _1586;
  float2 _1587;
  float _1590;
  float4 _1600;
  float _1607;
  float4 _1616;
  float _1626;
  float _1627;
  float _1631;
  float _1632;
  float _1633;
  float _1636;
  float _1637;
  float _1642;
  float _1645;
  float _1648;
  float _1651;
  bool _1654;
  float _1656;
  float _1657;
  float _1660;
  float _1661;
  float _1667;
  float _1671;
  float4 _1672;
  float _1676;
  float _1684;
  bool _1685;
  bool _1686;
  float _1688;
  float _1690;
  float _1699;
  float _1700;
  float _1711;
  float _1712;
  float _1715;
  float _1716;
  uint _1719;
  uint _1720;
  float2 _1721;
  float _1724;
  float4 _1734;
  float _1741;
  float4 _1750;
  float _1760;
  float _1761;
  float _1765;
  float _1766;
  float _1767;
  float _1770;
  float _1771;
  float _1776;
  float _1779;
  float _1782;
  float _1785;
  bool _1788;
  float _1790;
  float _1791;
  float _1794;
  float _1795;
  float _1801;
  float _1805;
  float4 _1806;
  float _1810;
  float _1816;
  float _1819;
  uint _1824;
  uint _1825;
  float2 _1826;
  float _1829;
  float4 _1839;
  float _1846;
  float4 _1855;
  float _1865;
  float _1866;
  float _1870;
  float _1871;
  float _1872;
  float _1875;
  float _1876;
  float _1881;
  float _1884;
  float _1887;
  float _1890;
  bool _1893;
  float _1895;
  float _1896;
  float _1899;
  float _1900;
  float _1906;
  float _1910;
  float4 _1911;
  float _1915;
  float _1923;
  bool _1924;
  bool _1925;
  float _1927;
  float _1929;
  float _1968;
  float _1979;
  float _1980;
  float _1986;
  float _1996;
  float _2000;
  float _2004;
  int _2006;
  float _2009;
  float _2012;
  float _2014;
  float _2045;
  float _2046;
  float _2047;
  float _2049;
  float _2050;
  float _2051;
  float _2059;
  float _2066;
  float _2067;
  float _2068;
  float _2070;
  float _2071;
  float _2072;
  float _2094;
  float _2095;
  float _2096;
  float _2109;
  float _2110;
  float _2111;
  float _2116;
  float _2117;
  float _2118;
  float _2119;
  float _2120;
  float _2121;
  float _2122;
  float _2127;
  float _2141;
  float _2148;
  float _2149;
  float _2150;
  float _2158;
  float _2172;
  float _2180;
  float _2191;
  float _2224;
  float _2225;
  float _2226;
  float _2254;
  float _2255;
  float _2256;
  float _2264;
  int __loop_jump_target = -1;
  _25 = (uint)(SV_Position.x);
  _26 = (uint)(SV_Position.y);
  _28 = _motionBlurParam.x;
  _29 = _motionBlurParam.z;
  _30 = (float)((uint)((uint)(_25)));
  _31 = (float)((uint)((uint)(_26)));
  _35 = frac(frac(dot(float2(_30, _31), float2(0.06711056f, 0.00583715f))) * 52.982918f);
  _47 = __3__36__0__0__g_sceneColor.Load(int3(_25, _26, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
  _52 = _motionBlurParam.y;
  _53 = min(_52, 1000.0f);
  _56 = (TEXCOORD.x * 2.0f) + -1.0f;
  _57 = 1.0f - (TEXCOORD.y * 2.0f);
  _60 = __3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);  // [sem: _3__36__0__0__g_depth_sampleLod]
  _63 = _tileSizeAndInvSize.x;
  _64 = _tileSizeAndInvSize.y;
  _71 = _tileSizeAndInvSize.z;
  _72 = _tileSizeAndInvSize.w;
  // [sem: _3__36__0__0__g_velocityTile_sampleLod]
  _78 = __3__36__0__0__g_velocityTile.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(saturate(_71 * min(((_63 * TEXCOORD.x) + ((_35 + -0.5f) * 0.5f)), _63)), saturate(min(((_64 * TEXCOORD.y) + ((frac(frac(dot(float2((_30 + 32.665f), (_31 + 11.815f)), float2(0.06711056f, 0.00583715f))) * 52.982918f) + -0.5f) * 0.5f)), _64) * _72)), 0.0f);
  _84 = _textureSizeAndInvSize.y;
  _85 = _textureSizeAndInvSize.x;
  _86 = _84 / _85;
  _87 = _86 * _78.w;
  _89 = _temporalReprojectionParams.w;
  _90 = _temporalReprojectionParams.x;
  _91 = max(_90, _89);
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
  _127 = or(isnan(_104), isnan(_124));
  _129 = select(_127, 0.0f, _124);
  _133 = min((_85 * 0.00026041668f), (_84 * 0.00046296295f)) * 0.04f;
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
  _165 = or(isnan(_142), isnan(_162));
  _167 = select(_165, 0.0f, _162);
  _171 = _137 * _53;
  _172 = _138 * _53;
  _173 = min(select(_165, 0.0f, _142), _133) * _53;
  _174 = cos(_167) * _173;
  _175 = _173 * sin(_167);
  _187 = max(0.0f, (min(sqrt((_171 * _171) + (_172 * _172)), _29) + -1.0f));
  _189 = max(0.0f, (min(sqrt((_174 * _174) + (_175 * _175)), _29) + -1.0f));
  _191 = _nearFarProj.x;
  _192 = max(1e-07f, _60.x);  // [sem: _3__36__0__0__g_depth_sampleLod_derived]
  _193 = _191 / _192;
  _196 = (uint)((uint)((uint)(_26)) * (uint)(1013904223)) + (uint)((uint)((uint)(_25)) * (uint)(1664525));
  _202 = _backgroundBlurParam1.z;
  if (_202 > 0.5f) {
    _206 = _invViewProjRelative[0].x;
    _207 = _invViewProjRelative[1].x;
    _208 = _invViewProjRelative[2].x;
    _209 = _invViewProjRelative[3].x;
    _211 = _invViewProjRelative[0].y;
    _212 = _invViewProjRelative[1].y;
    _213 = _invViewProjRelative[2].y;
    _214 = _invViewProjRelative[3].y;
    _216 = _invViewProjRelative[0].z;
    _217 = _invViewProjRelative[1].z;
    _218 = _invViewProjRelative[2].z;
    _219 = _invViewProjRelative[3].z;
    _221 = _invViewProjRelative[0].w;
    _222 = _invViewProjRelative[1].w;
    _223 = _invViewProjRelative[2].w;
    _224 = _invViewProjRelative[3].w;
    _240 = mad(_219, _192, mad(_214, _57, (_209 * _56))) + _224;
    _241 = (mad(_216, _192, mad(_211, _57, (_206 * _56))) + _221) / _240;
    _242 = (mad(_217, _192, mad(_212, _57, (_207 * _56))) + _222) / _240;
    _243 = (mad(_218, _192, mad(_213, _57, (_208 * _56))) + _223) / _240;
    _251 = _volumeSize.z;
    _253 = max(0.0f, (_251 + -48.0f));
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
    _279 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(TEXCOORD.x, TEXCOORD.y, (_275 / _251)), 0.0f);
    if (_279.w < 0.9f) {
      _290 = min((((saturate(_193 * 1e-05f) * 98.0f) + 2.0f) * (1.0f - sqrt(_279.w))), 2.2f);
      _291 = _textureSizeAndInvSize.z;
      _292 = _textureSizeAndInvSize.w;
      _302 = _47.x;
      _303 = _47.y;
      _304 = _47.z;
      _305 = _47.w;
      _306 = ((int)(uint)((int)(or((_60.x < 1e-07f), (_60.x == 1.0f)))));
      _307 = 0;
      while(true) {
        _308 = (int)(_307) + (int)(((int)((uint)((uint)(((uint)((uint)(_196)) >> 16) ^ _196)) << 2)) & 28);
        _319 = ((_290 * _291) * (_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_308)) * (uint)(2))))), 63u)])) + TEXCOORD.x;
        _320 = ((_290 * _292) * (_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_308)) * (uint)(2))))), 63u)])) + TEXCOORD.y;
        _323 = __3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_319, _320), 0.0f);  // [sem: _3__36__0__0__g_depth_sampleLod]
        _327 = saturate((_323.x - _60.x) * 10000.0f);  // [sem: expr_sat]
        _330 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_319, _320), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
        _344 = (_330.x + _302) + ((_47.x - _330.x) * _327);
        _346 = (_330.y + _303) + ((_47.y - _330.y) * _327);
        _348 = (_330.z + _304) + ((_47.z - _330.z) * _327);
        _350 = (_330.w + _305) + ((_47.w - _330.w) * _327);
        _355 = ((int)(uint)((int)(or((_323.x < 1e-07f), (_323.x == 1.0f))))) & _306;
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
        break;
        break;
      }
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
  _371 = _textureSizeAndInvSize.z;
  _372 = _textureSizeAndInvSize.w;
  _375 = _exposure0.x;
  if (_368 < 0.25f) {
    _377 = _371 * 4.0f;
    _378 = _372 * 4.0f;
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
    _434 = _colorCorrectionColor.w;
    _437 = (float)((uint)((uint)(((uint)((uint)(_434)) >> 16) & 255)));
    _440 = (float)((uint)((uint)(((uint)((uint)(_434)) >> 8) & 255)));
    _442 = (float)((uint)((uint)(_434 & 255)));
    _473 = _418 / max(1e-05f, select(((_437 * 0.003921569f) < 0.04045f), (_437 * 0.000303527f), exp2(log2((_437 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _474 = _425 / max(1e-05f, select(((_440 * 0.003921569f) < 0.04045f), (_440 * 0.000303527f), exp2(log2((_440 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _475 = _432 / max(1e-05f, select(((_442 * 0.003921569f) < 0.04045f), (_442 * 0.000303527f), exp2(log2((_442 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _477 = _autoWhiteBalanceColor.x;
    _478 = _autoWhiteBalanceColor.y;
    _479 = _autoWhiteBalanceColor.z;
    _487 = _colorCorrectionIntensity.w;
    _494 = (_487 * ((_418 / max(1e-05f, _477)) - _473)) + _473;
    _495 = (_487 * ((_425 / max(1e-05f, _478)) - _474)) + _474;
    _496 = (_487 * ((_432 / max(1e-05f, _479)) - _475)) + _475;
    _498 = _adaptationTintColor.x;
    _499 = _adaptationTintColor.y;
    _500 = _adaptationTintColor.z;
    _522 = select((_498 <= 0.0031308f), (_498 * 12.92f), (((pow(_498, 0.41666666f)) * 1.055f) + -0.055f));
    _523 = select((_499 <= 0.0031308f), (_499 * 12.92f), (((pow(_499, 0.41666666f)) * 1.055f) + -0.055f));
    _524 = select((_500 <= 0.0031308f), (_500 * 12.92f), (((pow(_500, 0.41666666f)) * 1.055f) + -0.055f));
    _537 = ((_523 * 0.33951f) + (_522 * 0.61312f)) + (_524 * 0.04737f);
    _538 = ((_523 * 0.91636f) + (_522 * 0.0702f)) + (_524 * 0.01345f);
    _539 = ((_523 * 0.10958f) + (_522 * 0.02062f)) + (_524 * 0.8698f);
    _544 = max(dot(float3(_537, _538, _539), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _545 = (_537 * _494) / _544;
    _546 = (_538 * _495) / _544;
    _547 = (_539 * _496) / _544;
    _548 = _adaptationTintColor.w;
    _549 = saturate(_548);  // [sem: _548_sat]
    _550 = dot(float3(_494, _495, _496), float3(0.212671f, 0.71516f, 0.072169f));
    _555 = max(dot(float3(_545, _546, _547), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _569 = _renderParam.y;
    _576 = -0.0f - min(0.0f, (-0.0f - (_494 + ((((_550 * _545) / _555) - _494) * _549))));
    _577 = -0.0f - min(0.0f, (-0.0f - (_495 + ((((_550 * _546) / _555) - _495) * _549))));
    _578 = -0.0f - min(0.0f, (-0.0f - (_496 + ((((_550 * _547) / _555) - _496) * _549))));
    _586 = _time.w;
    _600 = min(max((9000.0f - (5000.0f / (exp2(exp2(log2(abs((_586 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f))), 1000.0f), 40000.0f) * 0.01f;
    if (!(_600 <= 66.0f)) {
      _608 = log2(_600 + -60.0f);
      _617 = (exp2(_608 * -0.075514846f) * 1.1298909f);
      _618 = saturate(exp2(_608 * -0.13320476f) * 1.2929362f);  // [sem: expr_sat]
    } else {
      _617 = ((log2(_600) * 0.27038395f) + -0.6318414f);
      _618 = 1.0f;  // [sem: expr_sat]
    }
    _619 = saturate(_617);  // [sem: _617_sat]
    if (!(_600 >= 66.0f)) {
      if (!(_600 <= 19.0f)) {
        _630 = saturate((log2(_600 + -10.0f) * 0.37652227f) + -1.1962541f);  // [sem: expr_sat]
      } else {
        _630 = 0.0f;  // [sem: expr_sat]
      }
    } else {
      _630 = 1.0f;  // [sem: expr_sat]
    }
    _652 = select((_618 < 0.04045f), (_618 * 0.07739938f), exp2(log2((_618 + 0.055f) * 0.94786733f) * 2.4f));
    _653 = select((_619 < 0.04045f), (_619 * 0.07739938f), exp2(log2((_619 + 0.055f) * 0.94786733f) * 2.4f));
    _654 = select((_630 < 0.04045f), (_630 * 0.07739938f), exp2(log2((_630 + 0.055f) * 0.94786733f) * 2.4f));
    _682 = _576 / max(1e-05f, ((((((_652 * 0.61312f) + -1.0f) + (_653 * 0.33951f)) + (_654 * 0.04737f)) * _569) + 1.0f));
    _683 = _577 / max(1e-05f, ((((((_652 * 0.0702f) + -1.0f) + (_653 * 0.91636f)) + (_654 * 0.01345f)) * _569) + 1.0f));
    _684 = _578 / max(1e-05f, ((((((_652 * 0.02062f) + -1.0f) + (_653 * 0.10958f)) + (_654 * 0.8698f)) * _569) + 1.0f));
    _692 = ((max(max(_576, _577), _578) + min(min(_576, _577), _578)) * 0.5f) / max(1e-05f, ((max(max(_682, _683), _684) + min(min(_682, _683), _684)) * 0.5f));
    _2269 = (_692 * _682);
    _2270 = (_692 * _683);
    _2271 = (_692 * _684);
  } else {
    _697 = _371 * 0.5f;
    _698 = _372 * 0.5f;
    _699 = _textureSizeAndInvSize.x;
    _700 = _textureSizeAndInvSize.y;
    _703 = (_699 + -0.5f) * _371;
    _704 = (_700 + -0.5f) * _372;
    _705 = _371 * _171;
    _706 = _372 * _172;
    _707 = -0.0f - _705;
    _708 = -0.0f - _706;
    // [sem: _3__36__0__0__g_glareResult_sampleLod]
    _710 = __3__36__0__0__g_glareResult.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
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
    _714 = _710.x / _bloomDecodeExp2;
    _715 = _710.y / _bloomDecodeExp2;
    _716 = _710.z / _bloomDecodeExp2;
    // RenoDX: <<< [Patch: BloomExposureDecodeMatch]

    // RenoDX: >>> [Patch: BloomStrength] [Version: 1.16.00]
    // Description: High-motion branch counterpart of the bloom intensity control. Scales the decoded
    //              bloom/glare contribution before it is mixed into the scene colour. The scale is
    //              1.0 at the default setting, reproducing the native bloom amount exactly, and 0.0
    //              removes bloom entirely.
    {
      float _bloomScale2 = BLOOM_STRENGTH;
      _714 *= _bloomScale2;
      _715 *= _bloomScale2;
      _716 *= _bloomScale2;
    }
    // RenoDX: <<< [Patch: BloomStrength]
    if ((_189 * _189) > (_368 * 0.4f)) {
      _731 = _35 * 0.25f;
      _732 = (1.0f - _35) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _750 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_705 * _731) + TEXCOORD.x), _697), _703), min(max(((_706 * _731) + TEXCOORD.y), _698), _704)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _754 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_732 * _707) + TEXCOORD.x), _697), _703), min(max(((_732 * _708) + TEXCOORD.y), _698), _704)), 0.0f);
      _763 = (_35 + 1.0f) * 0.25f;
      _764 = (2.0f - _35) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _781 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_705 * _763) + TEXCOORD.x), _697), _703), min(max(((_706 * _763) + TEXCOORD.y), _698), _704)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _788 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_764 * _707) + TEXCOORD.x), _697), _703), min(max(((_764 * _708) + TEXCOORD.y), _698), _704)), 0.0f);
      _797 = (_35 + 2.0f) * 0.25f;
      _798 = (3.0f - _35) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _815 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_705 * _797) + TEXCOORD.x), _697), _703), min(max(((_706 * _797) + TEXCOORD.y), _698), _704)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _822 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_798 * _707) + TEXCOORD.x), _697), _703), min(max(((_798 * _708) + TEXCOORD.y), _698), _704)), 0.0f);
      _831 = (_35 + 3.0f) * 0.25f;
      _832 = (4.0f - _35) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _849 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_705 * _831) + TEXCOORD.x), _697), _703), min(max(((_706 * _831) + TEXCOORD.y), _698), _704)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _856 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_832 * _707) + TEXCOORD.x), _697), _703), min(max(((_832 * _708) + TEXCOORD.y), _698), _704)), 0.0f);
      _1976 = ((((((((_754.x + _750.x) + _781.x) + _788.x) + _815.x) + _822.x) + _849.x) + _856.x) * 0.125f);
      _1977 = ((((((((_754.y + _750.y) + _781.y) + _788.y) + _815.y) + _822.y) + _849.y) + _856.y) * 0.125f);
      _1978 = ((((((((_754.z + _750.z) + _781.z) + _788.z) + _815.z) + _822.z) + _849.z) + _856.z) * 0.125f);
    } else {
      _869 = (uint)(_699 * TEXCOORD.x);
      _870 = (uint)(_700 * TEXCOORD.y);
      _872 = __3__36__0__0__g_velocity.Load(int3(_869, _870, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _875 = _872.x * _28;
      _877 = (_700 / _699) * _28;
      _880 = _backgroundBlurParam1.w;
      _881 = (uint)(_880);
      _883 = ((_881 & 1) == 0);
      if (!_883) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _892 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_869)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_870)))) * 0.5f))), 0));
        _897 = (_892.x + _875);
        _898 = _892.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _897 = _875;
        _898 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _899 = _898 - (_877 * _872.y);
      _901 = ((_881 & 2) == 0);
      if (!_901) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _910 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_869)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_870)))) * 0.25f))), 0));
        _916 = (_910.x + _897);
        _917 = (_910.y + _899);
      } else {
        _916 = _897;
        _917 = _899;
      }
      _919 = _temporalReprojectionParams.w;
      _920 = _temporalReprojectionParams.x;
      _922 = -0.0f - max(_920, _919);
      _925 = (_916 * _922) + _916;
      _926 = (_917 * _922) + _917;
      _930 = sqrt((_925 * _925) + (_926 * _926));
      _931 = abs(_926);
      _932 = abs(_925);
      _935 = min(_932, _931) / max(_932, _931);
      _936 = _935 * _935;
      _941 = ((((_936 * 0.0872929f) + -0.301895f) * _936) + 1.0f) * _935;
      _944 = select((_931 > _932), (1.5707964f - _941), _941);
      _947 = select((_925 < 0.0f), (3.1415927f - _944), _944);
      _950 = select((_926 < 0.0f), (-0.0f - _947), _947);
      _953 = or(isnan(_930), isnan(_950));
      _955 = select(_953, 0.0f, _950);
      _959 = min((_699 * 0.00026041668f), (_700 * 0.00046296295f)) * 0.04f;
      _960 = min(select(_953, 0.0f, _930), _959);
      _963 = cos(_955) * _960;
      _964 = sin(_955) * _960;
      _973 = 4.0f / _187;
      _975 = _35 * 0.25f;
      _976 = (1.0f - _35) * 0.25f;
      _987 = min(max(((_705 * _975) + TEXCOORD.x), _697), _703);
      _988 = min(max(((_706 * _975) + TEXCOORD.y), _698), _704);
      _991 = min(max(((_976 * _707) + TEXCOORD.x), _697), _703);
      _992 = min(max(((_976 * _708) + TEXCOORD.y), _698), _704);
      _995 = (uint)(_987 * _699);
      _996 = (uint)(_988 * _700);
      _997 = __3__36__0__0__g_velocity.Load(int3(_995, _996, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1000 = _997.x * _28;
      if (!_883) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1010 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_995)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_996)))) * 0.5f))), 0));
        _1015 = (_1010.x + _1000);
        _1016 = _1010.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1015 = _1000;
        _1016 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1017 = _1016 - (_877 * _997.y);
      if (!_901) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1026 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_995)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_996)))) * 0.25f))), 0));
        _1032 = (_1026.x + _1015);
        _1033 = (_1026.y + _1017);
      } else {
        _1032 = _1015;
        _1033 = _1017;
      }
      _1036 = (_1032 * _922) + _1032;
      _1037 = (_1033 * _922) + _1033;
      _1041 = sqrt((_1037 * _1037) + (_1036 * _1036));
      _1042 = abs(_1037);
      _1043 = abs(_1036);
      _1046 = min(_1043, _1042) / max(_1043, _1042);
      _1047 = _1046 * _1046;
      _1052 = ((((_1047 * 0.0872929f) + -0.301895f) * _1047) + 1.0f) * _1046;
      _1055 = select((_1042 > _1043), (1.5707964f - _1052), _1052);
      _1058 = select((_1036 < 0.0f), (3.1415927f - _1055), _1055);
      _1061 = select((_1037 < 0.0f), (-0.0f - _1058), _1058);
      _1064 = or(isnan(_1041), isnan(_1061));
      _1066 = select(_1064, 0.0f, _1061);
      _1067 = min(select(_1064, 0.0f, _1041), _959);
      _1070 = cos(_1066) * _1067;
      _1071 = sin(_1066) * _1067;
      _1077 = min((sqrt((_1070 * _1070) + (_1071 * _1071)) * _53), _29);
      _1083 = _nearFarProj.x;
      _1085 = _1083 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_987, _988), 0.0f))).x));
      _1087 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_987, _988), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1091 = _1085 - _193;
      _1096 = _973 * max(0.0f, (min((sqrt((_963 * _963) + (_964 * _964)) * _53), _29) + -1.0f));
      _1099 = max((_35 + -1.0f), 0.0f);
      _1102 = saturate(_1096 - _1099);  // [sem: expr_sat]
      _1107 = (uint)(_991 * _699);
      _1108 = (uint)(_992 * _700);
      _1109 = __3__36__0__0__g_velocity.Load(int3(_1107, _1108, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1112 = _1109.x * _28;
      if (!_883) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1122 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1107)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1108)))) * 0.5f))), 0));
        _1127 = (_1122.x + _1112);
        _1128 = _1122.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1127 = _1112;
        _1128 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1129 = _1128 - (_877 * _1109.y);
      if (!_901) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1138 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1107)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1108)))) * 0.25f))), 0));
        _1144 = (_1138.x + _1127);
        _1145 = (_1138.y + _1129);
      } else {
        _1144 = _1127;
        _1145 = _1129;
      }
      _1148 = (_1144 * _922) + _1144;
      _1149 = (_1145 * _922) + _1145;
      _1153 = sqrt((_1149 * _1149) + (_1148 * _1148));
      _1154 = abs(_1149);
      _1155 = abs(_1148);
      _1158 = min(_1155, _1154) / max(_1155, _1154);
      _1159 = _1158 * _1158;
      _1164 = ((((_1159 * 0.0872929f) + -0.301895f) * _1159) + 1.0f) * _1158;
      _1167 = select((_1154 > _1155), (1.5707964f - _1164), _1164);
      _1170 = select((_1148 < 0.0f), (3.1415927f - _1167), _1167);
      _1173 = select((_1149 < 0.0f), (-0.0f - _1170), _1170);
      _1176 = or(isnan(_1153), isnan(_1173));
      _1178 = select(_1176, 0.0f, _1173);
      _1179 = min(select(_1176, 0.0f, _1153), _959);
      _1182 = cos(_1178) * _1179;
      _1183 = sin(_1178) * _1179;
      _1189 = min((sqrt((_1182 * _1182) + (_1183 * _1183)) * _53), _29);
      _1193 = _1083 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_991, _992), 0.0f))).x));
      _1194 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_991, _992), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1198 = _1193 - _193;
      _1206 = dot(float2(saturate(_1198 + 0.5f), saturate(0.5f - _1198)), float2(_1102, saturate((_1189 * _973) - _1099)));
      _1207 = (_1085 > _1193);
      _1208 = (_1189 > _1077);
      _1210 = select(and(_1208, _1207), _1206, dot(float2(saturate(_1091 + 0.5f), saturate(0.5f - _1091)), float2(_1102, saturate((_1077 * _973) - _1099))));
      _1212 = select(or(_1208, _1207), _1206, _1210);
      _1219 = _35 + 1.0f;
      _1221 = _1219 * 0.25f;
      _1222 = (2.0f - _35) * 0.25f;
      _1233 = min(max(((_705 * _1221) + TEXCOORD.x), _697), _703);
      _1234 = min(max(((_706 * _1221) + TEXCOORD.y), _698), _704);
      _1237 = min(max(((_1222 * _707) + TEXCOORD.x), _697), _703);
      _1238 = min(max(((_1222 * _708) + TEXCOORD.y), _698), _704);
      _1241 = (uint)(_1233 * _699);
      _1242 = (uint)(_1234 * _700);
      _1243 = __3__36__0__0__g_velocity.Load(int3(_1241, _1242, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1246 = _1243.x * _28;
      if (!_883) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1256 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1241)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1242)))) * 0.5f))), 0));
        _1261 = (_1256.x + _1246);
        _1262 = _1256.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1261 = _1246;
        _1262 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1263 = _1262 - (_877 * _1243.y);
      if (!_901) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1272 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1241)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1242)))) * 0.25f))), 0));
        _1278 = (_1272.x + _1261);
        _1279 = (_1272.y + _1263);
      } else {
        _1278 = _1261;
        _1279 = _1263;
      }
      _1282 = (_1278 * _922) + _1278;
      _1283 = (_1279 * _922) + _1279;
      _1287 = sqrt((_1283 * _1283) + (_1282 * _1282));
      _1288 = abs(_1283);
      _1289 = abs(_1282);
      _1292 = min(_1289, _1288) / max(_1289, _1288);
      _1293 = _1292 * _1292;
      _1298 = ((((_1293 * 0.0872929f) + -0.301895f) * _1293) + 1.0f) * _1292;
      _1301 = select((_1288 > _1289), (1.5707964f - _1298), _1298);
      _1304 = select((_1282 < 0.0f), (3.1415927f - _1301), _1301);
      _1307 = select((_1283 < 0.0f), (-0.0f - _1304), _1304);
      _1310 = or(isnan(_1287), isnan(_1307));
      _1312 = select(_1310, 0.0f, _1307);
      _1313 = min(select(_1310, 0.0f, _1287), _959);
      _1316 = cos(_1312) * _1313;
      _1317 = sin(_1312) * _1313;
      _1323 = min((sqrt((_1316 * _1316) + (_1317 * _1317)) * _53), _29);
      _1327 = _1083 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1233, _1234), 0.0f))).x));
      _1328 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1233, _1234), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1332 = _1327 - _193;
      _1338 = max(_35, 0.0f);
      _1341 = saturate(_1096 - _1338);  // [sem: expr_sat]
      _1346 = (uint)(_1237 * _699);
      _1347 = (uint)(_1238 * _700);
      _1348 = __3__36__0__0__g_velocity.Load(int3(_1346, _1347, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1351 = _1348.x * _28;
      if (!_883) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1361 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1346)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1347)))) * 0.5f))), 0));
        _1366 = (_1361.x + _1351);
        _1367 = _1361.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1366 = _1351;
        _1367 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1368 = _1367 - (_877 * _1348.y);
      if (!_901) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1377 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1346)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1347)))) * 0.25f))), 0));
        _1383 = (_1377.x + _1366);
        _1384 = (_1377.y + _1368);
      } else {
        _1383 = _1366;
        _1384 = _1368;
      }
      _1387 = (_1383 * _922) + _1383;
      _1388 = (_1384 * _922) + _1384;
      _1392 = sqrt((_1388 * _1388) + (_1387 * _1387));
      _1393 = abs(_1388);
      _1394 = abs(_1387);
      _1397 = min(_1394, _1393) / max(_1394, _1393);
      _1398 = _1397 * _1397;
      _1403 = ((((_1398 * 0.0872929f) + -0.301895f) * _1398) + 1.0f) * _1397;
      _1406 = select((_1393 > _1394), (1.5707964f - _1403), _1403);
      _1409 = select((_1387 < 0.0f), (3.1415927f - _1406), _1406);
      _1412 = select((_1388 < 0.0f), (-0.0f - _1409), _1409);
      _1415 = or(isnan(_1392), isnan(_1412));
      _1417 = select(_1415, 0.0f, _1412);
      _1418 = min(select(_1415, 0.0f, _1392), _959);
      _1421 = cos(_1417) * _1418;
      _1422 = sin(_1417) * _1418;
      _1428 = min((sqrt((_1421 * _1421) + (_1422 * _1422)) * _53), _29);
      _1432 = _1083 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1237, _1238), 0.0f))).x));
      _1433 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1237, _1238), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1437 = _1432 - _193;
      _1445 = dot(float2(saturate(_1437 + 0.5f), saturate(0.5f - _1437)), float2(_1341, saturate((_1428 * _973) - _1338)));
      _1446 = (_1327 > _1432);
      _1447 = (_1428 > _1323);
      _1449 = select(and(_1447, _1446), _1445, dot(float2(saturate(_1332 + 0.5f), saturate(0.5f - _1332)), float2(_1341, saturate((_1323 * _973) - _1338))));
      _1451 = select(or(_1447, _1446), _1445, _1449);
      _1458 = _35 + 2.0f;
      _1460 = _1458 * 0.25f;
      _1461 = (3.0f - _35) * 0.25f;
      _1472 = min(max(((_705 * _1460) + TEXCOORD.x), _697), _703);
      _1473 = min(max(((_706 * _1460) + TEXCOORD.y), _698), _704);
      _1476 = min(max(((_1461 * _707) + TEXCOORD.x), _697), _703);
      _1477 = min(max(((_1461 * _708) + TEXCOORD.y), _698), _704);
      _1480 = (uint)(_1472 * _699);
      _1481 = (uint)(_1473 * _700);
      _1482 = __3__36__0__0__g_velocity.Load(int3(_1480, _1481, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1485 = _1482.x * _28;
      if (!_883) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1495 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1480)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1481)))) * 0.5f))), 0));
        _1500 = (_1495.x + _1485);
        _1501 = _1495.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1500 = _1485;
        _1501 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1502 = _1501 - (_877 * _1482.y);
      if (!_901) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1511 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1480)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1481)))) * 0.25f))), 0));
        _1517 = (_1511.x + _1500);
        _1518 = (_1511.y + _1502);
      } else {
        _1517 = _1500;
        _1518 = _1502;
      }
      _1521 = (_1517 * _922) + _1517;
      _1522 = (_1518 * _922) + _1518;
      _1526 = sqrt((_1522 * _1522) + (_1521 * _1521));
      _1527 = abs(_1522);
      _1528 = abs(_1521);
      _1531 = min(_1528, _1527) / max(_1528, _1527);
      _1532 = _1531 * _1531;
      _1537 = ((((_1532 * 0.0872929f) + -0.301895f) * _1532) + 1.0f) * _1531;
      _1540 = select((_1527 > _1528), (1.5707964f - _1537), _1537);
      _1543 = select((_1521 < 0.0f), (3.1415927f - _1540), _1540);
      _1546 = select((_1522 < 0.0f), (-0.0f - _1543), _1543);
      _1549 = or(isnan(_1526), isnan(_1546));
      _1551 = select(_1549, 0.0f, _1546);
      _1552 = min(select(_1549, 0.0f, _1526), _959);
      _1555 = cos(_1551) * _1552;
      _1556 = sin(_1551) * _1552;
      _1562 = min((sqrt((_1555 * _1555) + (_1556 * _1556)) * _53), _29);
      _1566 = _1083 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1472, _1473), 0.0f))).x));
      _1567 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1472, _1473), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1571 = _1566 - _193;
      _1577 = max(_1219, 0.0f);
      _1580 = saturate(_1096 - _1577);  // [sem: expr_sat]
      _1585 = (uint)(_1476 * _699);
      _1586 = (uint)(_1477 * _700);
      _1587 = __3__36__0__0__g_velocity.Load(int3(_1585, _1586, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1590 = _1587.x * _28;
      if (!_883) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1600 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1585)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1586)))) * 0.5f))), 0));
        _1605 = (_1600.x + _1590);
        _1606 = _1600.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1605 = _1590;
        _1606 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1607 = _1606 - (_877 * _1587.y);
      if (!_901) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1616 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1585)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1586)))) * 0.25f))), 0));
        _1622 = (_1616.x + _1605);
        _1623 = (_1616.y + _1607);
      } else {
        _1622 = _1605;
        _1623 = _1607;
      }
      _1626 = (_1622 * _922) + _1622;
      _1627 = (_1623 * _922) + _1623;
      _1631 = sqrt((_1627 * _1627) + (_1626 * _1626));
      _1632 = abs(_1627);
      _1633 = abs(_1626);
      _1636 = min(_1633, _1632) / max(_1633, _1632);
      _1637 = _1636 * _1636;
      _1642 = ((((_1637 * 0.0872929f) + -0.301895f) * _1637) + 1.0f) * _1636;
      _1645 = select((_1632 > _1633), (1.5707964f - _1642), _1642);
      _1648 = select((_1626 < 0.0f), (3.1415927f - _1645), _1645);
      _1651 = select((_1627 < 0.0f), (-0.0f - _1648), _1648);
      _1654 = or(isnan(_1631), isnan(_1651));
      _1656 = select(_1654, 0.0f, _1651);
      _1657 = min(select(_1654, 0.0f, _1631), _959);
      _1660 = cos(_1656) * _1657;
      _1661 = sin(_1656) * _1657;
      _1667 = min((sqrt((_1660 * _1660) + (_1661 * _1661)) * _53), _29);
      _1671 = _1083 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1476, _1477), 0.0f))).x));
      _1672 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1476, _1477), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1676 = _1671 - _193;
      _1684 = dot(float2(saturate(_1676 + 0.5f), saturate(0.5f - _1676)), float2(_1580, saturate((_1667 * _973) - _1577)));
      _1685 = (_1566 > _1671);
      _1686 = (_1667 > _1562);
      _1688 = select(and(_1686, _1685), _1684, dot(float2(saturate(_1571 + 0.5f), saturate(0.5f - _1571)), float2(_1580, saturate((_1562 * _973) - _1577))));
      _1690 = select(or(_1686, _1685), _1684, _1688);
      _1699 = (_35 + 3.0f) * 0.25f;
      _1700 = (4.0f - _35) * 0.25f;
      _1711 = min(max(((_705 * _1699) + TEXCOORD.x), _697), _703);
      _1712 = min(max(((_706 * _1699) + TEXCOORD.y), _698), _704);
      _1715 = min(max(((_1700 * _707) + TEXCOORD.x), _697), _703);
      _1716 = min(max(((_1700 * _708) + TEXCOORD.y), _698), _704);
      _1719 = (uint)(_1711 * _699);
      _1720 = (uint)(_1712 * _700);
      _1721 = __3__36__0__0__g_velocity.Load(int3(_1719, _1720, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1724 = _1721.x * _28;
      if (!_883) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1734 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1719)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1720)))) * 0.5f))), 0));
        _1739 = (_1734.x + _1724);
        _1740 = _1734.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1739 = _1724;
        _1740 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1741 = _1740 - (_877 * _1721.y);
      if (!_901) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1750 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1719)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1720)))) * 0.25f))), 0));
        _1756 = (_1750.x + _1739);
        _1757 = (_1750.y + _1741);
      } else {
        _1756 = _1739;
        _1757 = _1741;
      }
      _1760 = (_1756 * _922) + _1756;
      _1761 = (_1757 * _922) + _1757;
      _1765 = sqrt((_1761 * _1761) + (_1760 * _1760));
      _1766 = abs(_1761);
      _1767 = abs(_1760);
      _1770 = min(_1767, _1766) / max(_1767, _1766);
      _1771 = _1770 * _1770;
      _1776 = ((((_1771 * 0.0872929f) + -0.301895f) * _1771) + 1.0f) * _1770;
      _1779 = select((_1766 > _1767), (1.5707964f - _1776), _1776);
      _1782 = select((_1760 < 0.0f), (3.1415927f - _1779), _1779);
      _1785 = select((_1761 < 0.0f), (-0.0f - _1782), _1782);
      _1788 = or(isnan(_1765), isnan(_1785));
      _1790 = select(_1788, 0.0f, _1785);
      _1791 = min(select(_1788, 0.0f, _1765), _959);
      _1794 = cos(_1790) * _1791;
      _1795 = sin(_1790) * _1791;
      _1801 = min((sqrt((_1794 * _1794) + (_1795 * _1795)) * _53), _29);
      _1805 = _1083 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1711, _1712), 0.0f))).x));
      _1806 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1711, _1712), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1810 = _1805 - _193;
      _1816 = max(_1458, 0.0f);
      _1819 = saturate(_1096 - _1816);  // [sem: expr_sat]
      _1824 = (uint)(_1715 * _699);
      _1825 = (uint)(_1716 * _700);
      _1826 = __3__36__0__0__g_velocity.Load(int3(_1824, _1825, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1829 = _1826.x * _28;
      if (!_883) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1839 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1824)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1825)))) * 0.5f))), 0));
        _1844 = (_1839.x + _1829);
        _1845 = _1839.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1844 = _1829;
        _1845 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1846 = _1845 - (_877 * _1826.y);
      if (!_901) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1855 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1824)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1825)))) * 0.25f))), 0));
        _1861 = (_1855.x + _1844);
        _1862 = (_1855.y + _1846);
      } else {
        _1861 = _1844;
        _1862 = _1846;
      }
      _1865 = (_1861 * _922) + _1861;
      _1866 = (_1862 * _922) + _1862;
      _1870 = sqrt((_1866 * _1866) + (_1865 * _1865));
      _1871 = abs(_1866);
      _1872 = abs(_1865);
      _1875 = min(_1872, _1871) / max(_1872, _1871);
      _1876 = _1875 * _1875;
      _1881 = ((((_1876 * 0.0872929f) + -0.301895f) * _1876) + 1.0f) * _1875;
      _1884 = select((_1871 > _1872), (1.5707964f - _1881), _1881);
      _1887 = select((_1865 < 0.0f), (3.1415927f - _1884), _1884);
      _1890 = select((_1866 < 0.0f), (-0.0f - _1887), _1887);
      _1893 = or(isnan(_1870), isnan(_1890));
      _1895 = select(_1893, 0.0f, _1890);
      _1896 = min(select(_1893, 0.0f, _1870), _959);
      _1899 = cos(_1895) * _1896;
      _1900 = sin(_1895) * _1896;
      _1906 = min((sqrt((_1899 * _1899) + (_1900 * _1900)) * _53), _29);
      _1910 = _1083 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1715, _1716), 0.0f))).x));
      _1911 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1715, _1716), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1915 = _1910 - _193;
      _1923 = dot(float2(saturate(_1915 + 0.5f), saturate(0.5f - _1915)), float2(_1819, saturate((_1906 * _973) - _1816)));
      _1924 = (_1805 > _1910);
      _1925 = (_1906 > _1801);
      _1927 = select(and(_1925, _1924), _1923, dot(float2(saturate(_1810 + 0.5f), saturate(0.5f - _1810)), float2(_1819, saturate((_1801 * _973) - _1816))));
      _1929 = select(or(_1925, _1924), _1923, _1927);
      _1968 = 1.0f - ((((((((_1212 + _1210) + _1449) + _1451) + _1688) + _1690) + _1927) + _1929) * 0.125f);
      _1976 = ((_1968 * _364) + (((((((((_1212 * _1194.x) + (_1210 * _1087.x)) + (_1449 * _1328.x)) + (_1451 * _1433.x)) + (_1688 * _1567.x)) + (_1690 * _1672.x)) + (_1927 * _1806.x)) + (_1929 * _1911.x)) * 0.125f));
      _1977 = ((_1968 * _365) + (((((((((_1212 * _1194.y) + (_1210 * _1087.y)) + (_1449 * _1328.y)) + (_1451 * _1433.y)) + (_1688 * _1567.y)) + (_1690 * _1672.y)) + (_1927 * _1806.y)) + (_1929 * _1911.y)) * 0.125f));
      _1978 = ((_1968 * _366) + (((((((((_1212 * _1194.z) + (_1210 * _1087.z)) + (_1449 * _1328.z)) + (_1451 * _1433.z)) + (_1688 * _1567.z)) + (_1690 * _1672.z)) + (_1927 * _1806.z)) + (_1929 * _1911.z)) * 0.125f));
    }
    _1979 = _137 * 2.0f;
    _1980 = _138 * 2.0f;
    _1986 = saturate(sqrt((_1979 * _1979) + (_1980 * _1980)) * 25.0f);  // [sem: expr_sat]
    _1996 = ((((_714 * 0.61312f) + _364) + (_715 * 0.33951f)) + (_716 * 0.04737f)) + (_1986 * (_1976 - _364));
    _2000 = ((((_714 * 0.0702f) + _365) + (_715 * 0.91636f)) + (_716 * 0.01345f)) + (_1986 * (_1977 - _365));
    _2004 = ((((_714 * 0.02062f) + _366) + (_715 * 0.10958f)) + (_716 * 0.8698f)) + (_1986 * (_1978 - _366));
    _2006 = _colorCorrectionColor.w;
    _2009 = (float)((uint)((uint)(((uint)((uint)(_2006)) >> 16) & 255)));
    _2012 = (float)((uint)((uint)(((uint)((uint)(_2006)) >> 8) & 255)));
    _2014 = (float)((uint)((uint)(_2006 & 255)));
    _2045 = _1996 / max(1e-05f, select(((_2009 * 0.003921569f) < 0.04045f), (_2009 * 0.000303527f), exp2(log2((_2009 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _2046 = _2000 / max(1e-05f, select(((_2012 * 0.003921569f) < 0.04045f), (_2012 * 0.000303527f), exp2(log2((_2012 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _2047 = _2004 / max(1e-05f, select(((_2014 * 0.003921569f) < 0.04045f), (_2014 * 0.000303527f), exp2(log2((_2014 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _2049 = _autoWhiteBalanceColor.x;
    _2050 = _autoWhiteBalanceColor.y;
    _2051 = _autoWhiteBalanceColor.z;
    _2059 = _colorCorrectionIntensity.w;
    _2066 = (_2059 * ((_1996 / max(1e-05f, _2049)) - _2045)) + _2045;
    _2067 = (_2059 * ((_2000 / max(1e-05f, _2050)) - _2046)) + _2046;
    _2068 = (_2059 * ((_2004 / max(1e-05f, _2051)) - _2047)) + _2047;
    _2070 = _adaptationTintColor.x;
    _2071 = _adaptationTintColor.y;
    _2072 = _adaptationTintColor.z;
    _2094 = select((_2070 <= 0.0031308f), (_2070 * 12.92f), (((pow(_2070, 0.41666666f)) * 1.055f) + -0.055f));
    _2095 = select((_2071 <= 0.0031308f), (_2071 * 12.92f), (((pow(_2071, 0.41666666f)) * 1.055f) + -0.055f));
    _2096 = select((_2072 <= 0.0031308f), (_2072 * 12.92f), (((pow(_2072, 0.41666666f)) * 1.055f) + -0.055f));
    _2109 = ((_2095 * 0.33951f) + (_2094 * 0.61312f)) + (_2096 * 0.04737f);
    _2110 = ((_2095 * 0.91636f) + (_2094 * 0.0702f)) + (_2096 * 0.01345f);
    _2111 = ((_2095 * 0.10958f) + (_2094 * 0.02062f)) + (_2096 * 0.8698f);
    _2116 = max(dot(float3(_2109, _2110, _2111), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _2117 = (_2109 * _2066) / _2116;
    _2118 = (_2110 * _2067) / _2116;
    _2119 = (_2111 * _2068) / _2116;
    _2120 = _adaptationTintColor.w;
    _2121 = saturate(_2120);  // [sem: _2120_sat]
    _2122 = dot(float3(_2066, _2067, _2068), float3(0.212671f, 0.71516f, 0.072169f));
    _2127 = max(dot(float3(_2117, _2118, _2119), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _2141 = _renderParam.y;
    _2148 = -0.0f - min(0.0f, (-0.0f - (_2066 + ((((_2122 * _2117) / _2127) - _2066) * _2121))));
    _2149 = -0.0f - min(0.0f, (-0.0f - (_2067 + ((((_2122 * _2118) / _2127) - _2067) * _2121))));
    _2150 = -0.0f - min(0.0f, (-0.0f - (_2068 + ((((_2122 * _2119) / _2127) - _2068) * _2121))));
    _2158 = _time.w;
    _2172 = min(max((9000.0f - (5000.0f / (exp2(exp2(log2(abs((_2158 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f))), 1000.0f), 40000.0f) * 0.01f;
    if (!(_2172 <= 66.0f)) {
      _2180 = log2(_2172 + -60.0f);
      _2189 = (exp2(_2180 * -0.075514846f) * 1.1298909f);
      _2190 = saturate(exp2(_2180 * -0.13320476f) * 1.2929362f);  // [sem: expr_sat]
    } else {
      _2189 = ((log2(_2172) * 0.27038395f) + -0.6318414f);
      _2190 = 1.0f;  // [sem: expr_sat]
    }
    _2191 = saturate(_2189);  // [sem: _2189_sat]
    if (!(_2172 >= 66.0f)) {
      if (!(_2172 <= 19.0f)) {
        _2202 = saturate((log2(_2172 + -10.0f) * 0.37652227f) + -1.1962541f);  // [sem: expr_sat]
      } else {
        _2202 = 0.0f;  // [sem: expr_sat]
      }
    } else {
      _2202 = 1.0f;  // [sem: expr_sat]
    }
    _2224 = select((_2190 < 0.04045f), (_2190 * 0.07739938f), exp2(log2((_2190 + 0.055f) * 0.94786733f) * 2.4f));
    _2225 = select((_2191 < 0.04045f), (_2191 * 0.07739938f), exp2(log2((_2191 + 0.055f) * 0.94786733f) * 2.4f));
    _2226 = select((_2202 < 0.04045f), (_2202 * 0.07739938f), exp2(log2((_2202 + 0.055f) * 0.94786733f) * 2.4f));
    _2254 = _2148 / max(1e-05f, ((((((_2224 * 0.61312f) + -1.0f) + (_2225 * 0.33951f)) + (_2226 * 0.04737f)) * _2141) + 1.0f));
    _2255 = _2149 / max(1e-05f, ((((((_2224 * 0.0702f) + -1.0f) + (_2225 * 0.91636f)) + (_2226 * 0.01345f)) * _2141) + 1.0f));
    _2256 = _2150 / max(1e-05f, ((((((_2224 * 0.02062f) + -1.0f) + (_2225 * 0.10958f)) + (_2226 * 0.8698f)) * _2141) + 1.0f));
    _2264 = ((max(max(_2148, _2149), _2150) + min(min(_2148, _2149), _2150)) * 0.5f) / max(1e-05f, ((max(max(_2254, _2255), _2256) + min(min(_2254, _2255), _2256)) * 0.5f));
    _2269 = (_2264 * _2254);
    _2270 = (_2264 * _2255);
    _2271 = (_2264 * _2256);
  }
  SV_Target.x = _2269;
  SV_Target.y = _2270;
  SV_Target.z = _2271;
  SV_Target.w = _367;
  return SV_Target;
}
