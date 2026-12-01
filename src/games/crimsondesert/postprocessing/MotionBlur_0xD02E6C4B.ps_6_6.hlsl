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
  float _629;
  float _630;
  float _642;
  float _909;
  float _910;
  float _928;
  float _929;
  float _1027;
  float _1028;
  float _1044;
  float _1045;
  float _1139;
  float _1140;
  float _1156;
  float _1157;
  float _1273;
  float _1274;
  float _1290;
  float _1291;
  float _1378;
  float _1379;
  float _1395;
  float _1396;
  float _1512;
  float _1513;
  float _1529;
  float _1530;
  float _1617;
  float _1618;
  float _1634;
  float _1635;
  float _1751;
  float _1752;
  float _1768;
  float _1769;
  float _1856;
  float _1857;
  float _1873;
  float _1874;
  float _1988;
  float _1989;
  float _1990;
  float _2213;
  float _2214;
  float _2226;
  float _2293;
  float _2294;
  float _2295;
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
  float _488;
  float _496;
  float _506;
  float _507;
  float _508;
  float _510;
  float _511;
  float _512;
  float _534;
  float _535;
  float _536;
  float _549;
  float _550;
  float _551;
  float _556;
  float _557;
  float _558;
  float _559;
  float _560;
  float _561;
  float _562;
  float _567;
  float _581;
  float _588;
  float _589;
  float _590;
  float _598;
  float _612;
  float _620;
  float _631;
  float _664;
  float _665;
  float _666;
  float _694;
  float _695;
  float _696;
  float _704;
  float _709;
  float _710;
  float _711;
  float _712;
  float _715;
  float _716;
  float _717;
  float _718;
  float _719;
  float _720;
  float4 _722;
  float _726;
  float _727;
  float _728;
  float _743;
  float _744;
  float4 _762;
  float4 _766;
  float _775;
  float _776;
  float4 _793;
  float4 _800;
  float _809;
  float _810;
  float4 _827;
  float4 _834;
  float _843;
  float _844;
  float4 _861;
  float4 _868;
  uint _881;
  uint _882;
  float2 _884;
  float _887;
  float _889;
  float _892;
  uint _893;
  bool _895;
  float4 _904;
  float _911;
  bool _913;
  float4 _922;
  float _931;
  float _932;
  float _934;
  float _937;
  float _938;
  float _942;
  float _943;
  float _944;
  float _947;
  float _948;
  float _953;
  float _956;
  float _959;
  float _962;
  bool _965;
  float _967;
  float _971;
  float _972;
  float _975;
  float _976;
  float _985;
  float _987;
  float _988;
  float _999;
  float _1000;
  float _1003;
  float _1004;
  uint _1007;
  uint _1008;
  float2 _1009;
  float _1012;
  float4 _1022;
  float _1029;
  float4 _1038;
  float _1048;
  float _1049;
  float _1053;
  float _1054;
  float _1055;
  float _1058;
  float _1059;
  float _1064;
  float _1067;
  float _1070;
  float _1073;
  bool _1076;
  float _1078;
  float _1079;
  float _1082;
  float _1083;
  float _1089;
  float _1095;
  float _1097;
  float4 _1099;
  float _1103;
  float _1108;
  float _1111;
  float _1114;
  uint _1119;
  uint _1120;
  float2 _1121;
  float _1124;
  float4 _1134;
  float _1141;
  float4 _1150;
  float _1160;
  float _1161;
  float _1165;
  float _1166;
  float _1167;
  float _1170;
  float _1171;
  float _1176;
  float _1179;
  float _1182;
  float _1185;
  bool _1188;
  float _1190;
  float _1191;
  float _1194;
  float _1195;
  float _1201;
  float _1205;
  float4 _1206;
  float _1210;
  float _1218;
  bool _1219;
  bool _1220;
  float _1222;
  float _1224;
  float _1231;
  float _1233;
  float _1234;
  float _1245;
  float _1246;
  float _1249;
  float _1250;
  uint _1253;
  uint _1254;
  float2 _1255;
  float _1258;
  float4 _1268;
  float _1275;
  float4 _1284;
  float _1294;
  float _1295;
  float _1299;
  float _1300;
  float _1301;
  float _1304;
  float _1305;
  float _1310;
  float _1313;
  float _1316;
  float _1319;
  bool _1322;
  float _1324;
  float _1325;
  float _1328;
  float _1329;
  float _1335;
  float _1339;
  float4 _1340;
  float _1344;
  float _1350;
  float _1353;
  uint _1358;
  uint _1359;
  float2 _1360;
  float _1363;
  float4 _1373;
  float _1380;
  float4 _1389;
  float _1399;
  float _1400;
  float _1404;
  float _1405;
  float _1406;
  float _1409;
  float _1410;
  float _1415;
  float _1418;
  float _1421;
  float _1424;
  bool _1427;
  float _1429;
  float _1430;
  float _1433;
  float _1434;
  float _1440;
  float _1444;
  float4 _1445;
  float _1449;
  float _1457;
  bool _1458;
  bool _1459;
  float _1461;
  float _1463;
  float _1470;
  float _1472;
  float _1473;
  float _1484;
  float _1485;
  float _1488;
  float _1489;
  uint _1492;
  uint _1493;
  float2 _1494;
  float _1497;
  float4 _1507;
  float _1514;
  float4 _1523;
  float _1533;
  float _1534;
  float _1538;
  float _1539;
  float _1540;
  float _1543;
  float _1544;
  float _1549;
  float _1552;
  float _1555;
  float _1558;
  bool _1561;
  float _1563;
  float _1564;
  float _1567;
  float _1568;
  float _1574;
  float _1578;
  float4 _1579;
  float _1583;
  float _1589;
  float _1592;
  uint _1597;
  uint _1598;
  float2 _1599;
  float _1602;
  float4 _1612;
  float _1619;
  float4 _1628;
  float _1638;
  float _1639;
  float _1643;
  float _1644;
  float _1645;
  float _1648;
  float _1649;
  float _1654;
  float _1657;
  float _1660;
  float _1663;
  bool _1666;
  float _1668;
  float _1669;
  float _1672;
  float _1673;
  float _1679;
  float _1683;
  float4 _1684;
  float _1688;
  float _1696;
  bool _1697;
  bool _1698;
  float _1700;
  float _1702;
  float _1711;
  float _1712;
  float _1723;
  float _1724;
  float _1727;
  float _1728;
  uint _1731;
  uint _1732;
  float2 _1733;
  float _1736;
  float4 _1746;
  float _1753;
  float4 _1762;
  float _1772;
  float _1773;
  float _1777;
  float _1778;
  float _1779;
  float _1782;
  float _1783;
  float _1788;
  float _1791;
  float _1794;
  float _1797;
  bool _1800;
  float _1802;
  float _1803;
  float _1806;
  float _1807;
  float _1813;
  float _1817;
  float4 _1818;
  float _1822;
  float _1828;
  float _1831;
  uint _1836;
  uint _1837;
  float2 _1838;
  float _1841;
  float4 _1851;
  float _1858;
  float4 _1867;
  float _1877;
  float _1878;
  float _1882;
  float _1883;
  float _1884;
  float _1887;
  float _1888;
  float _1893;
  float _1896;
  float _1899;
  float _1902;
  bool _1905;
  float _1907;
  float _1908;
  float _1911;
  float _1912;
  float _1918;
  float _1922;
  float4 _1923;
  float _1927;
  float _1935;
  bool _1936;
  bool _1937;
  float _1939;
  float _1941;
  float _1980;
  float _1991;
  float _1992;
  float _1998;
  float _2008;
  float _2012;
  float _2016;
  int _2018;
  float _2021;
  float _2024;
  float _2026;
  float _2057;
  float _2058;
  float _2059;
  float _2061;
  float _2062;
  float _2063;
  float _2072;
  float _2080;
  float _2090;
  float _2091;
  float _2092;
  float _2094;
  float _2095;
  float _2096;
  float _2118;
  float _2119;
  float _2120;
  float _2133;
  float _2134;
  float _2135;
  float _2140;
  float _2141;
  float _2142;
  float _2143;
  float _2144;
  float _2145;
  float _2146;
  float _2151;
  float _2165;
  float _2172;
  float _2173;
  float _2174;
  float _2182;
  float _2196;
  float _2204;
  float _2215;
  float _2248;
  float _2249;
  float _2250;
  float _2278;
  float _2279;
  float _2280;
  float _2288;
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
    _488 = _autoWhiteBalanceColor.w;
    _496 = _colorCorrectionIntensity.w;
    _506 = (_496 * ((_418 - _473) + (((_418 / max(1e-05f, _477)) - _418) * _488))) + _473;
    _507 = (((_425 - _474) + ((((_425 / max(1e-05f, _478)) * 0.9920796f) - _425) * _488)) * _496) + _474;
    _508 = (((_432 - _475) + ((((_432 / max(1e-05f, _479)) * 0.9563378f) - _432) * _488)) * _496) + _475;
    _510 = _adaptationTintColor.x;
    _511 = _adaptationTintColor.y;
    _512 = _adaptationTintColor.z;
    _534 = select((_510 <= 0.0031308f), (_510 * 12.92f), (((pow(_510, 0.41666666f)) * 1.055f) + -0.055f));
    _535 = select((_511 <= 0.0031308f), (_511 * 12.92f), (((pow(_511, 0.41666666f)) * 1.055f) + -0.055f));
    _536 = select((_512 <= 0.0031308f), (_512 * 12.92f), (((pow(_512, 0.41666666f)) * 1.055f) + -0.055f));
    _549 = ((_535 * 0.33951f) + (_534 * 0.61312f)) + (_536 * 0.04737f);
    _550 = ((_535 * 0.91636f) + (_534 * 0.0702f)) + (_536 * 0.01345f);
    _551 = ((_535 * 0.10958f) + (_534 * 0.02062f)) + (_536 * 0.8698f);
    _556 = max(dot(float3(_549, _550, _551), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _557 = (_549 * _506) / _556;
    _558 = (_550 * _507) / _556;
    _559 = (_551 * _508) / _556;
    _560 = _adaptationTintColor.w;
    _561 = saturate(_560);  // [sem: _560_sat]
    _562 = dot(float3(_506, _507, _508), float3(0.212671f, 0.71516f, 0.072169f));
    _567 = max(dot(float3(_557, _558, _559), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _581 = _renderParam.y;
    _588 = -0.0f - min(0.0f, (-0.0f - (_506 + ((((_562 * _557) / _567) - _506) * _561))));
    _589 = -0.0f - min(0.0f, (-0.0f - (_507 + ((((_562 * _558) / _567) - _507) * _561))));
    _590 = -0.0f - min(0.0f, (-0.0f - (_508 + ((((_562 * _559) / _567) - _508) * _561))));
    _598 = _time.w;
    _612 = min(max((9000.0f - (5000.0f / (exp2(exp2(log2(abs((_598 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f))), 1000.0f), 40000.0f) * 0.01f;
    if (!(_612 <= 66.0f)) {
      _620 = log2(_612 + -60.0f);
      _629 = (exp2(_620 * -0.075514846f) * 1.1298909f);
      _630 = saturate(exp2(_620 * -0.13320476f) * 1.2929362f);  // [sem: expr_sat]
    } else {
      _629 = ((log2(_612) * 0.27038395f) + -0.6318414f);
      _630 = 1.0f;  // [sem: expr_sat]
    }
    _631 = saturate(_629);  // [sem: _629_sat]
    if (!(_612 >= 66.0f)) {
      if (!(_612 <= 19.0f)) {
        _642 = saturate((log2(_612 + -10.0f) * 0.37652227f) + -1.1962541f);  // [sem: expr_sat]
      } else {
        _642 = 0.0f;  // [sem: expr_sat]
      }
    } else {
      _642 = 1.0f;  // [sem: expr_sat]
    }
    _664 = select((_630 < 0.04045f), (_630 * 0.07739938f), exp2(log2((_630 + 0.055f) * 0.94786733f) * 2.4f));
    _665 = select((_631 < 0.04045f), (_631 * 0.07739938f), exp2(log2((_631 + 0.055f) * 0.94786733f) * 2.4f));
    _666 = select((_642 < 0.04045f), (_642 * 0.07739938f), exp2(log2((_642 + 0.055f) * 0.94786733f) * 2.4f));
    _694 = _588 / max(1e-05f, ((((((_664 * 0.61312f) + -1.0f) + (_665 * 0.33951f)) + (_666 * 0.04737f)) * _581) + 1.0f));
    _695 = _589 / max(1e-05f, ((((((_664 * 0.0702f) + -1.0f) + (_665 * 0.91636f)) + (_666 * 0.01345f)) * _581) + 1.0f));
    _696 = _590 / max(1e-05f, ((((((_664 * 0.02062f) + -1.0f) + (_665 * 0.10958f)) + (_666 * 0.8698f)) * _581) + 1.0f));
    _704 = ((max(max(_588, _589), _590) + min(min(_588, _589), _590)) * 0.5f) / max(1e-05f, ((max(max(_694, _695), _696) + min(min(_694, _695), _696)) * 0.5f));
    _2293 = (_704 * _694);
    _2294 = (_704 * _695);
    _2295 = (_704 * _696);
  } else {
    _709 = _371 * 0.5f;
    _710 = _372 * 0.5f;
    _711 = _textureSizeAndInvSize.x;
    _712 = _textureSizeAndInvSize.y;
    _715 = (_711 + -0.5f) * _371;
    _716 = (_712 + -0.5f) * _372;
    _717 = _371 * _171;
    _718 = _372 * _172;
    _719 = -0.0f - _717;
    _720 = -0.0f - _718;
    // [sem: _3__36__0__0__g_glareResult_sampleLod]
    _722 = __3__36__0__0__g_glareResult.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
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
    _726 = _722.x / _bloomDecodeExp2;
    _727 = _722.y / _bloomDecodeExp2;
    _728 = _722.z / _bloomDecodeExp2;
    // RenoDX: <<< [Patch: BloomExposureDecodeMatch]

    // RenoDX: >>> [Patch: BloomStrength] [Version: 1.16.00]
    // Description: High-motion branch counterpart of the bloom intensity control. Scales the decoded
    //              bloom/glare contribution before it is mixed into the scene colour. The scale is
    //              1.0 at the default setting, reproducing the native bloom amount exactly, and 0.0
    //              removes bloom entirely.
    {
      float _bloomScale2 = BLOOM_STRENGTH;
      _726 *= _bloomScale2;
      _727 *= _bloomScale2;
      _728 *= _bloomScale2;
    }
    // RenoDX: <<< [Patch: BloomStrength]
    if ((_189 * _189) > (_368 * 0.4f)) {
      _743 = _35 * 0.25f;
      _744 = (1.0f - _35) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _762 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_717 * _743) + TEXCOORD.x), _709), _715), min(max(((_718 * _743) + TEXCOORD.y), _710), _716)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _766 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_744 * _719) + TEXCOORD.x), _709), _715), min(max(((_744 * _720) + TEXCOORD.y), _710), _716)), 0.0f);
      _775 = (_35 + 1.0f) * 0.25f;
      _776 = (2.0f - _35) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _793 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_717 * _775) + TEXCOORD.x), _709), _715), min(max(((_718 * _775) + TEXCOORD.y), _710), _716)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _800 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_776 * _719) + TEXCOORD.x), _709), _715), min(max(((_776 * _720) + TEXCOORD.y), _710), _716)), 0.0f);
      _809 = (_35 + 2.0f) * 0.25f;
      _810 = (3.0f - _35) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _827 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_717 * _809) + TEXCOORD.x), _709), _715), min(max(((_718 * _809) + TEXCOORD.y), _710), _716)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _834 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_810 * _719) + TEXCOORD.x), _709), _715), min(max(((_810 * _720) + TEXCOORD.y), _710), _716)), 0.0f);
      _843 = (_35 + 3.0f) * 0.25f;
      _844 = (4.0f - _35) * 0.25f;
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _861 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_717 * _843) + TEXCOORD.x), _709), _715), min(max(((_718 * _843) + TEXCOORD.y), _710), _716)), 0.0f);
      // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _868 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(max(((_844 * _719) + TEXCOORD.x), _709), _715), min(max(((_844 * _720) + TEXCOORD.y), _710), _716)), 0.0f);
      _1988 = ((((((((_766.x + _762.x) + _793.x) + _800.x) + _827.x) + _834.x) + _861.x) + _868.x) * 0.125f);
      _1989 = ((((((((_766.y + _762.y) + _793.y) + _800.y) + _827.y) + _834.y) + _861.y) + _868.y) * 0.125f);
      _1990 = ((((((((_766.z + _762.z) + _793.z) + _800.z) + _827.z) + _834.z) + _861.z) + _868.z) * 0.125f);
    } else {
      _881 = (uint)(_711 * TEXCOORD.x);
      _882 = (uint)(_712 * TEXCOORD.y);
      _884 = __3__36__0__0__g_velocity.Load(int3(_881, _882, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _887 = _884.x * _28;
      _889 = (_712 / _711) * _28;
      _892 = _backgroundBlurParam1.w;
      _893 = (uint)(_892);
      _895 = ((_893 & 1) == 0);
      if (!_895) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _904 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_881)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_882)))) * 0.5f))), 0));
        _909 = (_904.x + _887);
        _910 = _904.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _909 = _887;
        _910 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _911 = _910 - (_889 * _884.y);
      _913 = ((_893 & 2) == 0);
      if (!_913) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _922 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_881)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_882)))) * 0.25f))), 0));
        _928 = (_922.x + _909);
        _929 = (_922.y + _911);
      } else {
        _928 = _909;
        _929 = _911;
      }
      _931 = _temporalReprojectionParams.w;
      _932 = _temporalReprojectionParams.x;
      _934 = -0.0f - max(_932, _931);
      _937 = (_928 * _934) + _928;
      _938 = (_929 * _934) + _929;
      _942 = sqrt((_937 * _937) + (_938 * _938));
      _943 = abs(_938);
      _944 = abs(_937);
      _947 = min(_944, _943) / max(_944, _943);
      _948 = _947 * _947;
      _953 = ((((_948 * 0.0872929f) + -0.301895f) * _948) + 1.0f) * _947;
      _956 = select((_943 > _944), (1.5707964f - _953), _953);
      _959 = select((_937 < 0.0f), (3.1415927f - _956), _956);
      _962 = select((_938 < 0.0f), (-0.0f - _959), _959);
      _965 = or(isnan(_942), isnan(_962));
      _967 = select(_965, 0.0f, _962);
      _971 = min((_711 * 0.00026041668f), (_712 * 0.00046296295f)) * 0.04f;
      _972 = min(select(_965, 0.0f, _942), _971);
      _975 = cos(_967) * _972;
      _976 = sin(_967) * _972;
      _985 = 4.0f / _187;
      _987 = _35 * 0.25f;
      _988 = (1.0f - _35) * 0.25f;
      _999 = min(max(((_717 * _987) + TEXCOORD.x), _709), _715);
      _1000 = min(max(((_718 * _987) + TEXCOORD.y), _710), _716);
      _1003 = min(max(((_988 * _719) + TEXCOORD.x), _709), _715);
      _1004 = min(max(((_988 * _720) + TEXCOORD.y), _710), _716);
      _1007 = (uint)(_999 * _711);
      _1008 = (uint)(_1000 * _712);
      _1009 = __3__36__0__0__g_velocity.Load(int3(_1007, _1008, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1012 = _1009.x * _28;
      if (!_895) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1022 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1007)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1008)))) * 0.5f))), 0));
        _1027 = (_1022.x + _1012);
        _1028 = _1022.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1027 = _1012;
        _1028 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1029 = _1028 - (_889 * _1009.y);
      if (!_913) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1038 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1007)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1008)))) * 0.25f))), 0));
        _1044 = (_1038.x + _1027);
        _1045 = (_1038.y + _1029);
      } else {
        _1044 = _1027;
        _1045 = _1029;
      }
      _1048 = (_1044 * _934) + _1044;
      _1049 = (_1045 * _934) + _1045;
      _1053 = sqrt((_1049 * _1049) + (_1048 * _1048));
      _1054 = abs(_1049);
      _1055 = abs(_1048);
      _1058 = min(_1055, _1054) / max(_1055, _1054);
      _1059 = _1058 * _1058;
      _1064 = ((((_1059 * 0.0872929f) + -0.301895f) * _1059) + 1.0f) * _1058;
      _1067 = select((_1054 > _1055), (1.5707964f - _1064), _1064);
      _1070 = select((_1048 < 0.0f), (3.1415927f - _1067), _1067);
      _1073 = select((_1049 < 0.0f), (-0.0f - _1070), _1070);
      _1076 = or(isnan(_1053), isnan(_1073));
      _1078 = select(_1076, 0.0f, _1073);
      _1079 = min(select(_1076, 0.0f, _1053), _971);
      _1082 = cos(_1078) * _1079;
      _1083 = sin(_1078) * _1079;
      _1089 = min((sqrt((_1082 * _1082) + (_1083 * _1083)) * _53), _29);
      _1095 = _nearFarProj.x;
      _1097 = _1095 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_999, _1000), 0.0f))).x));
      _1099 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_999, _1000), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1103 = _1097 - _193;
      _1108 = _985 * max(0.0f, (min((sqrt((_975 * _975) + (_976 * _976)) * _53), _29) + -1.0f));
      _1111 = max((_35 + -1.0f), 0.0f);
      _1114 = saturate(_1108 - _1111);  // [sem: expr_sat]
      _1119 = (uint)(_1003 * _711);
      _1120 = (uint)(_1004 * _712);
      _1121 = __3__36__0__0__g_velocity.Load(int3(_1119, _1120, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1124 = _1121.x * _28;
      if (!_895) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1134 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1119)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1120)))) * 0.5f))), 0));
        _1139 = (_1134.x + _1124);
        _1140 = _1134.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1139 = _1124;
        _1140 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1141 = _1140 - (_889 * _1121.y);
      if (!_913) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1150 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1119)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1120)))) * 0.25f))), 0));
        _1156 = (_1150.x + _1139);
        _1157 = (_1150.y + _1141);
      } else {
        _1156 = _1139;
        _1157 = _1141;
      }
      _1160 = (_1156 * _934) + _1156;
      _1161 = (_1157 * _934) + _1157;
      _1165 = sqrt((_1161 * _1161) + (_1160 * _1160));
      _1166 = abs(_1161);
      _1167 = abs(_1160);
      _1170 = min(_1167, _1166) / max(_1167, _1166);
      _1171 = _1170 * _1170;
      _1176 = ((((_1171 * 0.0872929f) + -0.301895f) * _1171) + 1.0f) * _1170;
      _1179 = select((_1166 > _1167), (1.5707964f - _1176), _1176);
      _1182 = select((_1160 < 0.0f), (3.1415927f - _1179), _1179);
      _1185 = select((_1161 < 0.0f), (-0.0f - _1182), _1182);
      _1188 = or(isnan(_1165), isnan(_1185));
      _1190 = select(_1188, 0.0f, _1185);
      _1191 = min(select(_1188, 0.0f, _1165), _971);
      _1194 = cos(_1190) * _1191;
      _1195 = sin(_1190) * _1191;
      _1201 = min((sqrt((_1194 * _1194) + (_1195 * _1195)) * _53), _29);
      _1205 = _1095 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1003, _1004), 0.0f))).x));
      _1206 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1003, _1004), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1210 = _1205 - _193;
      _1218 = dot(float2(saturate(_1210 + 0.5f), saturate(0.5f - _1210)), float2(_1114, saturate((_1201 * _985) - _1111)));
      _1219 = (_1097 > _1205);
      _1220 = (_1201 > _1089);
      _1222 = select(and(_1220, _1219), _1218, dot(float2(saturate(_1103 + 0.5f), saturate(0.5f - _1103)), float2(_1114, saturate((_1089 * _985) - _1111))));
      _1224 = select(or(_1220, _1219), _1218, _1222);
      _1231 = _35 + 1.0f;
      _1233 = _1231 * 0.25f;
      _1234 = (2.0f - _35) * 0.25f;
      _1245 = min(max(((_717 * _1233) + TEXCOORD.x), _709), _715);
      _1246 = min(max(((_718 * _1233) + TEXCOORD.y), _710), _716);
      _1249 = min(max(((_1234 * _719) + TEXCOORD.x), _709), _715);
      _1250 = min(max(((_1234 * _720) + TEXCOORD.y), _710), _716);
      _1253 = (uint)(_1245 * _711);
      _1254 = (uint)(_1246 * _712);
      _1255 = __3__36__0__0__g_velocity.Load(int3(_1253, _1254, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1258 = _1255.x * _28;
      if (!_895) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1268 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1253)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1254)))) * 0.5f))), 0));
        _1273 = (_1268.x + _1258);
        _1274 = _1268.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1273 = _1258;
        _1274 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1275 = _1274 - (_889 * _1255.y);
      if (!_913) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1284 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1253)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1254)))) * 0.25f))), 0));
        _1290 = (_1284.x + _1273);
        _1291 = (_1284.y + _1275);
      } else {
        _1290 = _1273;
        _1291 = _1275;
      }
      _1294 = (_1290 * _934) + _1290;
      _1295 = (_1291 * _934) + _1291;
      _1299 = sqrt((_1295 * _1295) + (_1294 * _1294));
      _1300 = abs(_1295);
      _1301 = abs(_1294);
      _1304 = min(_1301, _1300) / max(_1301, _1300);
      _1305 = _1304 * _1304;
      _1310 = ((((_1305 * 0.0872929f) + -0.301895f) * _1305) + 1.0f) * _1304;
      _1313 = select((_1300 > _1301), (1.5707964f - _1310), _1310);
      _1316 = select((_1294 < 0.0f), (3.1415927f - _1313), _1313);
      _1319 = select((_1295 < 0.0f), (-0.0f - _1316), _1316);
      _1322 = or(isnan(_1299), isnan(_1319));
      _1324 = select(_1322, 0.0f, _1319);
      _1325 = min(select(_1322, 0.0f, _1299), _971);
      _1328 = cos(_1324) * _1325;
      _1329 = sin(_1324) * _1325;
      _1335 = min((sqrt((_1328 * _1328) + (_1329 * _1329)) * _53), _29);
      _1339 = _1095 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1245, _1246), 0.0f))).x));
      _1340 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1245, _1246), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1344 = _1339 - _193;
      _1350 = max(_35, 0.0f);
      _1353 = saturate(_1108 - _1350);  // [sem: expr_sat]
      _1358 = (uint)(_1249 * _711);
      _1359 = (uint)(_1250 * _712);
      _1360 = __3__36__0__0__g_velocity.Load(int3(_1358, _1359, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1363 = _1360.x * _28;
      if (!_895) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1373 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1358)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1359)))) * 0.5f))), 0));
        _1378 = (_1373.x + _1363);
        _1379 = _1373.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1378 = _1363;
        _1379 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1380 = _1379 - (_889 * _1360.y);
      if (!_913) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1389 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1358)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1359)))) * 0.25f))), 0));
        _1395 = (_1389.x + _1378);
        _1396 = (_1389.y + _1380);
      } else {
        _1395 = _1378;
        _1396 = _1380;
      }
      _1399 = (_1395 * _934) + _1395;
      _1400 = (_1396 * _934) + _1396;
      _1404 = sqrt((_1400 * _1400) + (_1399 * _1399));
      _1405 = abs(_1400);
      _1406 = abs(_1399);
      _1409 = min(_1406, _1405) / max(_1406, _1405);
      _1410 = _1409 * _1409;
      _1415 = ((((_1410 * 0.0872929f) + -0.301895f) * _1410) + 1.0f) * _1409;
      _1418 = select((_1405 > _1406), (1.5707964f - _1415), _1415);
      _1421 = select((_1399 < 0.0f), (3.1415927f - _1418), _1418);
      _1424 = select((_1400 < 0.0f), (-0.0f - _1421), _1421);
      _1427 = or(isnan(_1404), isnan(_1424));
      _1429 = select(_1427, 0.0f, _1424);
      _1430 = min(select(_1427, 0.0f, _1404), _971);
      _1433 = cos(_1429) * _1430;
      _1434 = sin(_1429) * _1430;
      _1440 = min((sqrt((_1433 * _1433) + (_1434 * _1434)) * _53), _29);
      _1444 = _1095 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1249, _1250), 0.0f))).x));
      _1445 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1249, _1250), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1449 = _1444 - _193;
      _1457 = dot(float2(saturate(_1449 + 0.5f), saturate(0.5f - _1449)), float2(_1353, saturate((_1440 * _985) - _1350)));
      _1458 = (_1339 > _1444);
      _1459 = (_1440 > _1335);
      _1461 = select(and(_1459, _1458), _1457, dot(float2(saturate(_1344 + 0.5f), saturate(0.5f - _1344)), float2(_1353, saturate((_1335 * _985) - _1350))));
      _1463 = select(or(_1459, _1458), _1457, _1461);
      _1470 = _35 + 2.0f;
      _1472 = _1470 * 0.25f;
      _1473 = (3.0f - _35) * 0.25f;
      _1484 = min(max(((_717 * _1472) + TEXCOORD.x), _709), _715);
      _1485 = min(max(((_718 * _1472) + TEXCOORD.y), _710), _716);
      _1488 = min(max(((_1473 * _719) + TEXCOORD.x), _709), _715);
      _1489 = min(max(((_1473 * _720) + TEXCOORD.y), _710), _716);
      _1492 = (uint)(_1484 * _711);
      _1493 = (uint)(_1485 * _712);
      _1494 = __3__36__0__0__g_velocity.Load(int3(_1492, _1493, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1497 = _1494.x * _28;
      if (!_895) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1507 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1492)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1493)))) * 0.5f))), 0));
        _1512 = (_1507.x + _1497);
        _1513 = _1507.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1512 = _1497;
        _1513 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1514 = _1513 - (_889 * _1494.y);
      if (!_913) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1523 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1492)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1493)))) * 0.25f))), 0));
        _1529 = (_1523.x + _1512);
        _1530 = (_1523.y + _1514);
      } else {
        _1529 = _1512;
        _1530 = _1514;
      }
      _1533 = (_1529 * _934) + _1529;
      _1534 = (_1530 * _934) + _1530;
      _1538 = sqrt((_1534 * _1534) + (_1533 * _1533));
      _1539 = abs(_1534);
      _1540 = abs(_1533);
      _1543 = min(_1540, _1539) / max(_1540, _1539);
      _1544 = _1543 * _1543;
      _1549 = ((((_1544 * 0.0872929f) + -0.301895f) * _1544) + 1.0f) * _1543;
      _1552 = select((_1539 > _1540), (1.5707964f - _1549), _1549);
      _1555 = select((_1533 < 0.0f), (3.1415927f - _1552), _1552);
      _1558 = select((_1534 < 0.0f), (-0.0f - _1555), _1555);
      _1561 = or(isnan(_1538), isnan(_1558));
      _1563 = select(_1561, 0.0f, _1558);
      _1564 = min(select(_1561, 0.0f, _1538), _971);
      _1567 = cos(_1563) * _1564;
      _1568 = sin(_1563) * _1564;
      _1574 = min((sqrt((_1567 * _1567) + (_1568 * _1568)) * _53), _29);
      _1578 = _1095 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1484, _1485), 0.0f))).x));
      _1579 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1484, _1485), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1583 = _1578 - _193;
      _1589 = max(_1231, 0.0f);
      _1592 = saturate(_1108 - _1589);  // [sem: expr_sat]
      _1597 = (uint)(_1488 * _711);
      _1598 = (uint)(_1489 * _712);
      _1599 = __3__36__0__0__g_velocity.Load(int3(_1597, _1598, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1602 = _1599.x * _28;
      if (!_895) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1612 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1597)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1598)))) * 0.5f))), 0));
        _1617 = (_1612.x + _1602);
        _1618 = _1612.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1617 = _1602;
        _1618 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1619 = _1618 - (_889 * _1599.y);
      if (!_913) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1628 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1597)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1598)))) * 0.25f))), 0));
        _1634 = (_1628.x + _1617);
        _1635 = (_1628.y + _1619);
      } else {
        _1634 = _1617;
        _1635 = _1619;
      }
      _1638 = (_1634 * _934) + _1634;
      _1639 = (_1635 * _934) + _1635;
      _1643 = sqrt((_1639 * _1639) + (_1638 * _1638));
      _1644 = abs(_1639);
      _1645 = abs(_1638);
      _1648 = min(_1645, _1644) / max(_1645, _1644);
      _1649 = _1648 * _1648;
      _1654 = ((((_1649 * 0.0872929f) + -0.301895f) * _1649) + 1.0f) * _1648;
      _1657 = select((_1644 > _1645), (1.5707964f - _1654), _1654);
      _1660 = select((_1638 < 0.0f), (3.1415927f - _1657), _1657);
      _1663 = select((_1639 < 0.0f), (-0.0f - _1660), _1660);
      _1666 = or(isnan(_1643), isnan(_1663));
      _1668 = select(_1666, 0.0f, _1663);
      _1669 = min(select(_1666, 0.0f, _1643), _971);
      _1672 = cos(_1668) * _1669;
      _1673 = sin(_1668) * _1669;
      _1679 = min((sqrt((_1672 * _1672) + (_1673 * _1673)) * _53), _29);
      _1683 = _1095 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1488, _1489), 0.0f))).x));
      _1684 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1488, _1489), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1688 = _1683 - _193;
      _1696 = dot(float2(saturate(_1688 + 0.5f), saturate(0.5f - _1688)), float2(_1592, saturate((_1679 * _985) - _1589)));
      _1697 = (_1578 > _1683);
      _1698 = (_1679 > _1574);
      _1700 = select(and(_1698, _1697), _1696, dot(float2(saturate(_1583 + 0.5f), saturate(0.5f - _1583)), float2(_1592, saturate((_1574 * _985) - _1589))));
      _1702 = select(or(_1698, _1697), _1696, _1700);
      _1711 = (_35 + 3.0f) * 0.25f;
      _1712 = (4.0f - _35) * 0.25f;
      _1723 = min(max(((_717 * _1711) + TEXCOORD.x), _709), _715);
      _1724 = min(max(((_718 * _1711) + TEXCOORD.y), _710), _716);
      _1727 = min(max(((_1712 * _719) + TEXCOORD.x), _709), _715);
      _1728 = min(max(((_1712 * _720) + TEXCOORD.y), _710), _716);
      _1731 = (uint)(_1723 * _711);
      _1732 = (uint)(_1724 * _712);
      _1733 = __3__36__0__0__g_velocity.Load(int3(_1731, _1732, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1736 = _1733.x * _28;
      if (!_895) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1746 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1731)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1732)))) * 0.5f))), 0));
        _1751 = (_1746.x + _1736);
        _1752 = _1746.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1751 = _1736;
        _1752 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1753 = _1752 - (_889 * _1733.y);
      if (!_913) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1762 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1731)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1732)))) * 0.25f))), 0));
        _1768 = (_1762.x + _1751);
        _1769 = (_1762.y + _1753);
      } else {
        _1768 = _1751;
        _1769 = _1753;
      }
      _1772 = (_1768 * _934) + _1768;
      _1773 = (_1769 * _934) + _1769;
      _1777 = sqrt((_1773 * _1773) + (_1772 * _1772));
      _1778 = abs(_1773);
      _1779 = abs(_1772);
      _1782 = min(_1779, _1778) / max(_1779, _1778);
      _1783 = _1782 * _1782;
      _1788 = ((((_1783 * 0.0872929f) + -0.301895f) * _1783) + 1.0f) * _1782;
      _1791 = select((_1778 > _1779), (1.5707964f - _1788), _1788);
      _1794 = select((_1772 < 0.0f), (3.1415927f - _1791), _1791);
      _1797 = select((_1773 < 0.0f), (-0.0f - _1794), _1794);
      _1800 = or(isnan(_1777), isnan(_1797));
      _1802 = select(_1800, 0.0f, _1797);
      _1803 = min(select(_1800, 0.0f, _1777), _971);
      _1806 = cos(_1802) * _1803;
      _1807 = sin(_1802) * _1803;
      _1813 = min((sqrt((_1806 * _1806) + (_1807 * _1807)) * _53), _29);
      _1817 = _1095 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1723, _1724), 0.0f))).x));
      _1818 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1723, _1724), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1822 = _1817 - _193;
      _1828 = max(_1470, 0.0f);
      _1831 = saturate(_1108 - _1828);  // [sem: expr_sat]
      _1836 = (uint)(_1727 * _711);
      _1837 = (uint)(_1728 * _712);
      _1838 = __3__36__0__0__g_velocity.Load(int3(_1836, _1837, 0));  // [sem: _3__36__0__0__g_velocity_load]
      _1841 = _1838.x * _28;
      if (!_895) {
        // [sem: _3__36__0__0__g_distortionOffsetHalf_load]
        _1851 = __3__36__0__0__g_distortionOffsetHalf.Load(int3(((int)((uint)(((float)((uint)((uint)(_1836)))) * 0.5f))), ((int)((uint)(((float)((uint)((uint)(_1837)))) * 0.5f))), 0));
        _1856 = (_1851.x + _1841);
        _1857 = _1851.y;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      } else {
        _1856 = _1841;
        _1857 = -0.0f;  // [sem: _3__36__0__0__g_distortionOffsetHalf_load_derived]
      }
      _1858 = _1857 - (_889 * _1838.y);
      if (!_913) {
        // [sem: _3__36__0__0__g_distortionOffsetQuarter_load]
        _1867 = __3__36__0__0__g_distortionOffsetQuarter.Load(int3(((int)((uint)(((float)((uint)((uint)(_1836)))) * 0.25f))), ((int)((uint)(((float)((uint)((uint)(_1837)))) * 0.25f))), 0));
        _1873 = (_1867.x + _1856);
        _1874 = (_1867.y + _1858);
      } else {
        _1873 = _1856;
        _1874 = _1858;
      }
      _1877 = (_1873 * _934) + _1873;
      _1878 = (_1874 * _934) + _1874;
      _1882 = sqrt((_1878 * _1878) + (_1877 * _1877));
      _1883 = abs(_1878);
      _1884 = abs(_1877);
      _1887 = min(_1884, _1883) / max(_1884, _1883);
      _1888 = _1887 * _1887;
      _1893 = ((((_1888 * 0.0872929f) + -0.301895f) * _1888) + 1.0f) * _1887;
      _1896 = select((_1883 > _1884), (1.5707964f - _1893), _1893);
      _1899 = select((_1877 < 0.0f), (3.1415927f - _1896), _1896);
      _1902 = select((_1878 < 0.0f), (-0.0f - _1899), _1899);
      _1905 = or(isnan(_1882), isnan(_1902));
      _1907 = select(_1905, 0.0f, _1902);
      _1908 = min(select(_1905, 0.0f, _1882), _971);
      _1911 = cos(_1907) * _1908;
      _1912 = sin(_1907) * _1908;
      _1918 = min((sqrt((_1911 * _1911) + (_1912 * _1912)) * _53), _29);
      _1922 = _1095 / max(1e-07f, (((float4)(__3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1727, _1728), 0.0f))).x));
      _1923 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1727, _1728), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
      _1927 = _1922 - _193;
      _1935 = dot(float2(saturate(_1927 + 0.5f), saturate(0.5f - _1927)), float2(_1831, saturate((_1918 * _985) - _1828)));
      _1936 = (_1817 > _1922);
      _1937 = (_1918 > _1813);
      _1939 = select(and(_1937, _1936), _1935, dot(float2(saturate(_1822 + 0.5f), saturate(0.5f - _1822)), float2(_1831, saturate((_1813 * _985) - _1828))));
      _1941 = select(or(_1937, _1936), _1935, _1939);
      _1980 = 1.0f - ((((((((_1224 + _1222) + _1461) + _1463) + _1700) + _1702) + _1939) + _1941) * 0.125f);
      _1988 = ((_1980 * _364) + (((((((((_1224 * _1206.x) + (_1222 * _1099.x)) + (_1461 * _1340.x)) + (_1463 * _1445.x)) + (_1700 * _1579.x)) + (_1702 * _1684.x)) + (_1939 * _1818.x)) + (_1941 * _1923.x)) * 0.125f));
      _1989 = ((_1980 * _365) + (((((((((_1224 * _1206.y) + (_1222 * _1099.y)) + (_1461 * _1340.y)) + (_1463 * _1445.y)) + (_1700 * _1579.y)) + (_1702 * _1684.y)) + (_1939 * _1818.y)) + (_1941 * _1923.y)) * 0.125f));
      _1990 = ((_1980 * _366) + (((((((((_1224 * _1206.z) + (_1222 * _1099.z)) + (_1461 * _1340.z)) + (_1463 * _1445.z)) + (_1700 * _1579.z)) + (_1702 * _1684.z)) + (_1939 * _1818.z)) + (_1941 * _1923.z)) * 0.125f));
    }
    _1991 = _137 * 2.0f;
    _1992 = _138 * 2.0f;
    _1998 = saturate(sqrt((_1991 * _1991) + (_1992 * _1992)) * 25.0f);  // [sem: expr_sat]
    _2008 = ((((_726 * 0.61312f) + _364) + (_727 * 0.33951f)) + (_728 * 0.04737f)) + (_1998 * (_1988 - _364));
    _2012 = ((((_726 * 0.0702f) + _365) + (_727 * 0.91636f)) + (_728 * 0.01345f)) + (_1998 * (_1989 - _365));
    _2016 = ((((_726 * 0.02062f) + _366) + (_727 * 0.10958f)) + (_728 * 0.8698f)) + (_1998 * (_1990 - _366));
    _2018 = _colorCorrectionColor.w;
    _2021 = (float)((uint)((uint)(((uint)((uint)(_2018)) >> 16) & 255)));
    _2024 = (float)((uint)((uint)(((uint)((uint)(_2018)) >> 8) & 255)));
    _2026 = (float)((uint)((uint)(_2018 & 255)));
    _2057 = _2008 / max(1e-05f, select(((_2021 * 0.003921569f) < 0.04045f), (_2021 * 0.000303527f), exp2(log2((_2021 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _2058 = _2012 / max(1e-05f, select(((_2024 * 0.003921569f) < 0.04045f), (_2024 * 0.000303527f), exp2(log2((_2024 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _2059 = _2016 / max(1e-05f, select(((_2026 * 0.003921569f) < 0.04045f), (_2026 * 0.000303527f), exp2(log2((_2026 * 0.003717127f) + 0.052132703f) * 2.4f)));
    _2061 = _autoWhiteBalanceColor.x;
    _2062 = _autoWhiteBalanceColor.y;
    _2063 = _autoWhiteBalanceColor.z;
    _2072 = _autoWhiteBalanceColor.w;
    _2080 = _colorCorrectionIntensity.w;
    _2090 = (_2080 * ((_2008 - _2057) + (((_2008 / max(1e-05f, _2061)) - _2008) * _2072))) + _2057;
    _2091 = (((_2012 - _2058) + ((((_2012 / max(1e-05f, _2062)) * 0.9920796f) - _2012) * _2072)) * _2080) + _2058;
    _2092 = (((_2016 - _2059) + ((((_2016 / max(1e-05f, _2063)) * 0.9563378f) - _2016) * _2072)) * _2080) + _2059;
    _2094 = _adaptationTintColor.x;
    _2095 = _adaptationTintColor.y;
    _2096 = _adaptationTintColor.z;
    _2118 = select((_2094 <= 0.0031308f), (_2094 * 12.92f), (((pow(_2094, 0.41666666f)) * 1.055f) + -0.055f));
    _2119 = select((_2095 <= 0.0031308f), (_2095 * 12.92f), (((pow(_2095, 0.41666666f)) * 1.055f) + -0.055f));
    _2120 = select((_2096 <= 0.0031308f), (_2096 * 12.92f), (((pow(_2096, 0.41666666f)) * 1.055f) + -0.055f));
    _2133 = ((_2119 * 0.33951f) + (_2118 * 0.61312f)) + (_2120 * 0.04737f);
    _2134 = ((_2119 * 0.91636f) + (_2118 * 0.0702f)) + (_2120 * 0.01345f);
    _2135 = ((_2119 * 0.10958f) + (_2118 * 0.02062f)) + (_2120 * 0.8698f);
    _2140 = max(dot(float3(_2133, _2134, _2135), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _2141 = (_2133 * _2090) / _2140;
    _2142 = (_2134 * _2091) / _2140;
    _2143 = (_2135 * _2092) / _2140;
    _2144 = _adaptationTintColor.w;
    _2145 = saturate(_2144);  // [sem: _2144_sat]
    _2146 = dot(float3(_2090, _2091, _2092), float3(0.212671f, 0.71516f, 0.072169f));
    _2151 = max(dot(float3(_2141, _2142, _2143), float3(0.212671f, 0.71516f, 0.072169f)), 0.0001f);
    _2165 = _renderParam.y;
    _2172 = -0.0f - min(0.0f, (-0.0f - (_2090 + ((((_2146 * _2141) / _2151) - _2090) * _2145))));
    _2173 = -0.0f - min(0.0f, (-0.0f - (_2091 + ((((_2146 * _2142) / _2151) - _2091) * _2145))));
    _2174 = -0.0f - min(0.0f, (-0.0f - (_2092 + ((((_2146 * _2143) / _2151) - _2092) * _2145))));
    _2182 = _time.w;
    _2196 = min(max((9000.0f - (5000.0f / (exp2(exp2(log2(abs((_2182 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f))), 1000.0f), 40000.0f) * 0.01f;
    if (!(_2196 <= 66.0f)) {
      _2204 = log2(_2196 + -60.0f);
      _2213 = (exp2(_2204 * -0.075514846f) * 1.1298909f);
      _2214 = saturate(exp2(_2204 * -0.13320476f) * 1.2929362f);  // [sem: expr_sat]
    } else {
      _2213 = ((log2(_2196) * 0.27038395f) + -0.6318414f);
      _2214 = 1.0f;  // [sem: expr_sat]
    }
    _2215 = saturate(_2213);  // [sem: _2213_sat]
    if (!(_2196 >= 66.0f)) {
      if (!(_2196 <= 19.0f)) {
        _2226 = saturate((log2(_2196 + -10.0f) * 0.37652227f) + -1.1962541f);  // [sem: expr_sat]
      } else {
        _2226 = 0.0f;  // [sem: expr_sat]
      }
    } else {
      _2226 = 1.0f;  // [sem: expr_sat]
    }
    _2248 = select((_2214 < 0.04045f), (_2214 * 0.07739938f), exp2(log2((_2214 + 0.055f) * 0.94786733f) * 2.4f));
    _2249 = select((_2215 < 0.04045f), (_2215 * 0.07739938f), exp2(log2((_2215 + 0.055f) * 0.94786733f) * 2.4f));
    _2250 = select((_2226 < 0.04045f), (_2226 * 0.07739938f), exp2(log2((_2226 + 0.055f) * 0.94786733f) * 2.4f));
    _2278 = _2172 / max(1e-05f, ((((((_2248 * 0.61312f) + -1.0f) + (_2249 * 0.33951f)) + (_2250 * 0.04737f)) * _2165) + 1.0f));
    _2279 = _2173 / max(1e-05f, ((((((_2248 * 0.0702f) + -1.0f) + (_2249 * 0.91636f)) + (_2250 * 0.01345f)) * _2165) + 1.0f));
    _2280 = _2174 / max(1e-05f, ((((((_2248 * 0.02062f) + -1.0f) + (_2249 * 0.10958f)) + (_2250 * 0.8698f)) * _2165) + 1.0f));
    _2288 = ((max(max(_2172, _2173), _2174) + min(min(_2172, _2173), _2174)) * 0.5f) / max(1e-05f, ((max(max(_2278, _2279), _2280) + min(min(_2278, _2279), _2280)) * 0.5f));
    _2293 = (_2288 * _2278);
    _2294 = (_2288 * _2279);
    _2295 = (_2288 * _2280);
  }
  SV_Target.x = _2293;
  SV_Target.y = _2294;
  SV_Target.z = _2295;
  SV_Target.w = _367;
  return SV_Target;
}
