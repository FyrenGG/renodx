// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared RenoDX option macros required by Contact Micro Shadows; this declaration changes no native output by itself.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture3D<float2> __3__36__0__0__g_FASTNoise3D : register(t231, space36);

Texture2D<float4> __3__36__0__0__g_terrainShadowDepth : register(t47, space36);

Texture2DArray<float4> __3__36__0__0__g_dynamicShadowDepthArray : register(t247, space36);

Texture2DArray<uint2> __3__36__0__0__g_dynamicShadowStencilArray : register(t248, space36);

Texture2DArray<half4> __3__36__0__0__g_dynamicShadowColorArray : register(t249, space36);

Texture2DArray<float4> __3__36__0__0__g_shadowDepthArray : register(t250, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t25, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t63, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t64, space36);

Texture2D<float2> __3__36__0__0__g_raytracedShadow : register(t132, space36);

RWTexture2D<half4> __3__38__0__1__g_shadowColorResultUAV : register(u42, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b36, space35) {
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

cbuffer __3__35__0__0__ShadowConstantBuffer : register(b37, space35) {
  struct {
    float4 _shadowDepthRanges;
    float4 _massiveShadowSizeAndInvSize;
    uint4 _shadowParam;
    int4 _updateIndex;
    float4 _jitterOffset[8];
    float4 _shadowRelativePosition;
    float4 _dynmaicShadowSizeAndInvSize;
    column_major float4x4 _dynamicShadowProjTexScale[2];
    column_major float4x4 _dynamicShadowProjRelativeTexScale[2];
    float4 _dynamicShadowFrustumPlanes0[6];
    float4 _dynamicShadowFrustumPlanes1[6];
    column_major float4x4 _dynamicShadowViewProj[2];
    column_major float4x4 _dynamicShadowViewProjPrev[2];
    column_major float4x4 _invDynamicShadowViewProj[2];
    column_major float4x4 _invDynamicShadowViewProjPrev[2];
    float4 _dynamicShadowPosition[2];
    float4 _shadowSizeAndInvSize;
    column_major float4x4 _shadowProjTexScale[2];
    column_major float4x4 _shadowProjRelativeTexScale[2];
    float4 _staticShadowPosition[2];
    column_major float4x4 _shadowViewProj[2];
    column_major float4x4 _shadowViewProjRelative[2];
    column_major float4x4 _invShadowViewProj[2];
    float4 _currShadowFrustumPlanes[6];
    column_major float4x4 _currShadowViewProjRelative;
    column_major float4x4 _currInvShadowViewProjRelative;
    float4 _currStaticShadowPosition;
    float4 _currTerrainShadowFrustumPlanes[6];
    column_major float4x4 _terrainShadowProjTexScale;
    column_major float4x4 _terrainShadowProjRelativeTexScale;
    column_major float4x4 _terrainShadowViewProj;
    column_major float4x4 _nearFieldShadowViewProj;
    float4 _nearFieldShadowFlag;
    float4 _nearFieldShadowFrustumPlanes[6];
  } __3__35__0__0__ShadowConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__ShadowConstantBuffer_raw[163] : packoffset(c0);
  uint4 __3__35__0__0__ShadowConstantBuffer_raw_uint[163] : packoffset(c0);
};

cbuffer __3__35__0__0__TileConstantBuffer : register(b38, space35) {
  struct {
    uint4 g_tileIndex[4096];
  } __3__35__0__0__TileConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__TileConstantBuffer_raw[4096] : packoffset(c0);
  uint4 __3__35__0__0__TileConstantBuffer_raw_uint[4096] : packoffset(c0);
};

cbuffer __3__1__0__0__GlobalPushConstants : register(b0, space1) {
  float4 _shadowAOParams : packoffset(c000.x);
  float4 _tiledRadianceCacheParams : packoffset(c001.x);
};

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

SamplerComparisonState __3__40__0__0__g_samplerShadow : register(s0, space40);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

static const int _global_0[16] = { 1, -3, -1, 3, 5, 1, -3, -5, -5, 5, -7, -1, 3, 7, 7, -7 };
// RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
// Description: Pulls in the shared depth-bias micro detail shadow helper used by the contact
//              shadow region later in this shader. The include sits here rather than at the top
//              of the file because the helper references the shader-local resource and cbuffer
//              declarations above it. The helper returns its input unchanged when Contact Micro
//              Shadows is Off, so pulling it in adds no behavior on the vanilla path.
#include "micro_detail_shadows.hlsli"
#include "micro_detail_shadows_previous.hlsli"
// RenoDX: <<< [Patch: ContactMicroShadowsFamily]

[numthreads(8, 8, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
    // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
    // Description: Zero-initialized carrier variables for the contact-shadow ray direction and ray
    //              origin used by the micro detail shadow helper later in this shader. The native
    //              temporaries they copy are only assigned inside the shadow-evaluation gate that
    //              follows; reading those raw temporaries at the helper call site outside the gate
    //              compiles to undefined values on the gate's skip edge (phi-undef in DXIL). The
    //              helper call is gated on the same condition, so the zero fallbacks are never
    //              actually marched; they exist so every control path carries defined values. These
    //              are storage only and do not affect any native computation.
    float _rndxMicroDirX = 0.0f;
    float _rndxMicroDirY = 0.0f;
    float _rndxMicroDirZ = 0.0f;
    float _rndxMicroWorldPosX = 0.0f;
    float _rndxMicroWorldPosY = 0.0f;
    float _rndxMicroWorldPosZ = 0.0f;
    // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
  int4 _33;
  int _34;
  int _35;
  int _36;
  int _37;
  int _43;
  int _47;
  uint _59;
  uint _60;
  float _61;
  float _62;
  float _66;
  float _67;
  float _68;
  float _69;
  float _71;
  float _73;
  uint _75;
  int _77;
  float _80;
  int _81;
  uint _83;
  float _99;
  float _100;
  float _101;
  float _103;
  float _104;
  float _105;
  float _106;
  bool _108;
  int _376;
  float _555;
  float _568;
  float _569;
  float _570;
  float _644;
  int _645;
  float _646;
  float _710;
  int _711;
  int _712;
  float _713;
  float _775;
  int _776;
  int _777;
  float _826;
  int _827;
  int _828;
  float _1094;
  float _1095;
  bool _1096;
  half _1097;
  half _1098;
  half _1099;
  float _1343;
  float _1344;
  bool _1345;
  half _1346;
  half _1347;
  half _1348;
  half _1357;
  half _1358;
  half _1359;
  float _1360;
  float _1361;
  float _1362;
  half _1400;
  half _1401;
  half _1402;
  float _1422;
  float _1423;
  int _1424;
  float _1525;
  float _1599;
  float _1600;
  half _1601;
  half _1602;
  half _1603;
  float _1655;
  float _1656;
  float _1657;
  float _1757;
  float _1773;
  int _1945;
  float _1951;
  float _1963;
  float _1972;
  float _1973;
  float _1974;
  float _2122;
  float _2123;
  float _2124;
  float _2125;
  float _2126;
  int _2127;
  int _2128;
  float _2129;
  float _2130;
  bool _2197;
  int _2204;
  float _2229;
  int _2249;
  float _2250;
  float _2274;
  float _2275;
  float _2276;
  float _2277;
  float _2278;
  float _2282;
  float _2291;
  float _2292;
  float _2293;
  float _2294;
  int _2295;
  float _2376;
  float _2378;
  float _2402;
  float _2478;
  float _2481;
  float _2485;
  float _2503;
  float _2504;
  float _2505;
  float _2506;
  float _111;
  float _114;
  float _115;
  float _116;
  float _118;
  float _119;
  float _120;
  float _121;
  float _123;
  float _124;
  float _125;
  float _126;
  float _128;
  float _129;
  float _130;
  float _131;
  float _133;
  float _134;
  float _135;
  float _136;
  float _152;
  float _153;
  float _154;
  float _155;
  float _157;
  int _168;
  int _170;
  bool _171;
  float _173;
  float _174;
  float _175;
  float _177;
  float _178;
  float _179;
  float _181;
  float _182;
  float _183;
  float _185;
  float _186;
  float _187;
  float _191;
  float _195;
  float _199;
  float _210;
  float _221;
  float _222;
  float _227;
  float _232;
  uint _243;
  uint _251;
  uint _259;
  uint _267;
  uint _275;
  uint _283;
  uint _291;
  uint _299;
  uint _307;
  uint _315;
  uint _323;
  uint _331;
  uint _339;
  uint _347;
  uint _355;
  uint _363;
  uint _381;
  float _388;
  float _394;
  float _395;
  float _397;
  float _400;
  float _401;
  float _404;
  float _406;
  float _408;
  float _409;
  float _414;
  float4 _418;
  float _423;
  float _428;
  float _430;
  float _437;
  float _443;
  float _444;
  float _447;
  float _448;
  float _453;
  float4 _455;
  float _464;
  float _466;
  float _473;
  float _480;
  float _481;
  float _484;
  float _485;
  float _490;
  float4 _492;
  float _501;
  float _503;
  float _510;
  float _517;
  float _518;
  float _521;
  float _522;
  float _527;
  float4 _529;
  float _538;
  float _540;
  float _547;
  float _558;
  bool _559;
  float _572;
  float _578;
  float _580;
  float _581;
  float _582;
  float _584;
  float _585;
  float _586;
  float _588;
  float _589;
  float _590;
  float _592;
  float _593;
  float _594;
  float _598;
  float _602;
  float _606;
  float _607;
  float _608;
  float _633;
  float _634;
  float _640;
  float _648;
  float _649;
  float _650;
  float _652;
  float _653;
  float _654;
  float _656;
  float _657;
  float _658;
  float _660;
  float _661;
  float _662;
  float _666;
  float _670;
  float _674;
  float _699;
  float _700;
  float _706;
  bool _714;
  float _717;
  float _719;
  float _720;
  float _721;
  float _722;
  float _723;
  float _724;
  float _726;
  float _727;
  float _728;
  float _729;
  float _730;
  float _731;
  float _733;
  float _734;
  float _735;
  float _737;
  float _738;
  float _739;
  float _741;
  float _742;
  float _743;
  float _745;
  float _746;
  float _747;
  float _751;
  float _755;
  float _759;
  float _760;
  float _761;
  float _779;
  float _780;
  float _781;
  float _782;
  float _783;
  float _784;
  float _786;
  float _787;
  float _788;
  float _790;
  float _791;
  float _792;
  float _794;
  float _795;
  float _796;
  float _798;
  float _799;
  float _800;
  float _804;
  float _808;
  float _812;
  float _829;
  float _830;
  uint _834;
  uint _835;
  int _837;
  float2 _847;
  float _851;
  float _852;
  float _853;
  float _854;
  float _855;
  float _856;
  float _858;
  float _861;
  float _862;
  float _863;
  float _864;
  float _866;
  float _871;
  float _873;
  float _874;
  float _875;
  float _878;
  float _879;
  float _880;
  float _881;
  int _884;
  int _885;
  uint _886;
  uint _887;
  uint _888;
  uint _889;
  float4 _895;
  float4 _897;
  float4 _899;
  float4 _901;
  half4 _904;
  float _912;
  float _914;
  float _928;
  float _930;
  float _940;
  float _941;
  int _970;
  float4 _972;
  float _973;
  float _974;
  float _975;
  float4 _977;
  float _978;
  float _979;
  float _980;
  float4 _982;
  float _983;
  float _984;
  float _985;
  float4 _987;
  float _988;
  float _989;
  float _990;
  float _992;
  float _994;
  float _996;
  float _998;
  float _1000;
  float _1002;
  float _1003;
  float _1021;
  float _1023;
  float _1025;
  float _1043;
  float _1045;
  float _1047;
  float _1065;
  float _1067;
  float _1069;
  half _1100;
  half _1101;
  half _1102;
  float _1103;
  float _1104;
  float _1105;
  uint _1107;
  int _1109;
  float2 _1118;
  float _1125;
  float _1126;
  float _1129;
  float _1130;
  float _1131;
  float _1132;
  int _1135;
  int _1136;
  uint _1137;
  uint _1138;
  float4 _1144;
  float4 _1146;
  float4 _1148;
  float4 _1150;
  half4 _1153;
  float _1161;
  float _1163;
  float _1177;
  float _1179;
  float _1189;
  float _1190;
  int _1219;
  float4 _1221;
  float _1222;
  float _1223;
  float _1224;
  float4 _1226;
  float _1227;
  float _1228;
  float _1229;
  float4 _1231;
  float _1232;
  float _1233;
  float _1234;
  float4 _1236;
  float _1237;
  float _1238;
  float _1239;
  float _1241;
  float _1243;
  float _1245;
  float _1247;
  float _1249;
  float _1251;
  float _1252;
  float _1270;
  float _1272;
  float _1274;
  float _1292;
  float _1294;
  float _1296;
  float _1314;
  float _1316;
  float _1318;
  float _1364;
  float _1374;
  half _1378;
  half _1379;
  half _1380;
  float _1383;
  float _1384;
  float _1385;
  float _1386;
  float2 _1405;
  float _1410;
  float _1412;
  float _1413;
  float _1433;
  float _1434;
  float _1435;
  float _1436;
  float _1449;
  float _1450;
  float _1452;
  float _1453;
  float _1456;
  float _1457;
  float _1458;
  float _1459;
  float _1461;
  float _1462;
  float _1463;
  float _1464;
  float _1466;
  float _1467;
  float _1468;
  float _1469;
  float _1471;
  float _1472;
  float _1473;
  float _1474;
  float _1490;
  float _1494;
  float _1495;
  float _1496;
  float _1502;
  float _1504;
  float _1505;
  float _1527;
  float _1528;
  int _1529;
  float _1533;
  float _1534;
  float _1535;
  float _1536;
  float _1537;
  float _1538;
  float _1539;
  float _1540;
  float _1542;
  float _1546;
  float _1547;
  float _1548;
  float _1555;
  uint _1562;
  int _1564;
  float2 _1573;
  float _1580;
  float _1581;
  float _1592;
  float _1593;
  bool _1604;
  float _1606;
  float _1610;
  float _1622;
  float _1625;
  int _1635;
  bool _1636;
  bool _1637;
  bool _1638;
  float _1639;
  float _1642;
  float _1646;
  float _1649;
  float _1650;
  float _1652;
  float _1653;
  int _1658;
  int _1662;
  uint _1668;
  int _1673;
  int _1678;
  int _1680;
  float _1681;
  float _1692;
  float _1693;
  float _1698;
  float _1713;
  float _1714;
  float _1718;
  float _1721;
  float _1724;
  float _1725;
  float _1727;
  float _1730;
  float _1731;
  float _1732;
  float _1733;
  float _1742;
  float _1746;
  float _1750;
  int _1751;
  float _1763;
  float _1785;
  bool _1786;
  float _1790;
  float _1801;
  uint _1812;
  uint _1820;
  uint _1828;
  uint _1836;
  uint _1844;
  uint _1852;
  uint _1860;
  uint _1868;
  uint _1876;
  uint _1884;
  uint _1892;
  uint _1900;
  uint _1908;
  uint _1916;
  uint _1924;
  uint _1932;
  float _1967;
  float _1975;
  float _1976;
  float _1977;
  float _1979;
  float _1981;
  float _1983;
  float _1985;
  float _1989;
  float _1992;
  float _1996;
  float _2000;
  float _2002;
  float _2003;
  float _2004;
  float _2005;
  float _2007;
  float _2008;
  float _2009;
  float _2010;
  float _2012;
  float _2013;
  float _2014;
  float _2015;
  float _2017;
  float _2018;
  float _2019;
  float _2020;
  float _2032;
  float _2036;
  float _2040;
  float _2041;
  float _2042;
  float _2058;
  float _2059;
  float _2060;
  float _2061;
  float _2065;
  float _2066;
  float _2069;
  float _2080;
  float _2081;
  float _2087;
  float _2088;
  float _2100;
  float _2101;
  float _2103;
  float _2105;
  float _2106;
  float _2113;
  float _2120;
  uint _2139;
  int _2141;
  float _2144;
  int _2145;
  bool _2146;
  float _2147;
  float _2149;
  float _2151;
  float _2154;
  bool _2158;
  int _2159;
  float _2231;
  float _2234;
  int _2279;
  bool _2299;
  float _2313;
  float _2314;
  float _2316;
  float _2317;
  float _2318;
  float _2319;
  float _2321;
  float _2322;
  float _2323;
  float _2324;
  float _2326;
  float _2327;
  float _2328;
  float _2329;
  float _2331;
  float _2332;
  float _2333;
  float _2334;
  float _2350;
  bool _2367;
  float _2403;
  int _2404;
  float _2426;
  float _2427;
  uint4 _2433;
  float _2439;
  float _2442;
  float _2446;
  float _2447;
  float _2448;
  float _2449;
  float _2486;
  int __loop_jump_target = -1;
  int _19[4];
  float _27[2];
  float _28[2];
  float _29[2];
  _33 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _34 = _33.x;
  _35 = _33.y;
  _36 = _33.z;
  _37 = _33.w;
  _19[0] = _34;
  _19[1] = _35;
  _19[2] = _36;
  _19[3] = _37;
  _43 = _19[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _47 = select((((int)(SV_GroupID.x) & 16) == 0), _43, ((uint)((uint)(_43)) >> 16));
  _59 = (uint)((uint)((int)((int)(((int)((uint)((uint)(_47)) << 2)) & 1020) | (int)((int)(SV_GroupID.x) & 3)) << 3)) + (uint)(SV_GroupThreadID.x);
  _60 = (uint)((uint)((int)((int)(((uint)((uint)(_47)) >> 6) & 1020) | (int)(((uint)(SV_GroupID.x) >> 2) & 3)) << 3)) + (uint)(SV_GroupThreadID.y);
  _61 = (float)((uint)((uint)(_59)));
  _62 = (float)((uint)((uint)(_60)));
  _66 = _bufferSizeAndInvSize.z;
  _67 = _bufferSizeAndInvSize.w;
  _68 = (_61 + 0.5f) * _66;
  _69 = (_62 + 0.5f) * _67;
  _71 = (_68 * 2.0f) + -1.0f;
  _73 = 1.0f - (_69 * 2.0f);
  _75 = __3__36__0__0__g_depthStencil.Load(int3(_59, _60, 0));  // [sem: _3__36__0__0__g_depthStencil_load]
  _77 = (uint)((uint)(_75.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _80 = ((float)((uint)((uint)(_75.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _81 = _77 & 127;
  _83 = __3__36__0__0__g_sceneNormal.Load(int3(_59, _60, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
  _99 = min(1.0f, ((((float)((uint)((uint)(_83.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _100 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_83.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _101 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_83.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _103 = rsqrt(dot(float3(_99, _100, _101), float3(_99, _100, _101)));  // [sem: invLength]
  _104 = _103 * _99;
  _105 = _103 * _100;
  _106 = _103 * _101;
  _108 = (_80 == 1.0f);
  if (or((_80 < 1e-07f), _108)) {
    _111 = select(_108, 0.0f, 1.0f);
    _2503 = _111;
    _2504 = _111;
    _2505 = _111;
    _2506 = _111;  // [sem: expr_sat]
  } else {
    _114 = _nearFarProj.x;
    _115 = max(1e-07f, _80);
    _116 = _114 / _115;
    _118 = _invViewProjRelative[0].x;
    _119 = _invViewProjRelative[1].x;
    _120 = _invViewProjRelative[2].x;
    _121 = _invViewProjRelative[3].x;
    _123 = _invViewProjRelative[0].y;
    _124 = _invViewProjRelative[1].y;
    _125 = _invViewProjRelative[2].y;
    _126 = _invViewProjRelative[3].y;
    _128 = _invViewProjRelative[0].z;
    _129 = _invViewProjRelative[1].z;
    _130 = _invViewProjRelative[2].z;
    _131 = _invViewProjRelative[3].z;
    _133 = _invViewProjRelative[0].w;
    _134 = _invViewProjRelative[1].w;
    _135 = _invViewProjRelative[2].w;
    _136 = _invViewProjRelative[3].w;
    _152 = mad(_131, _115, mad(_126, _73, (_121 * _71))) + _136;
    _153 = (mad(_128, _115, mad(_123, _73, (_118 * _71))) + _133) / _152;
    _154 = (mad(_129, _115, mad(_124, _73, (_119 * _71))) + _134) / _152;
    _155 = (mad(_130, _115, mad(_125, _73, (_120 * _71))) + _135) / _152;
    _157 = rsqrt(dot(float3(_153, _154, _155), float3(_153, _154, _155)));  // [sem: invLength]
    _27[0] = 0.0f;
    _28[0] = 0.0f;
    _29[0] = 0.0f;
    _27[1] = 0.0f;
    _28[1] = 0.0f;
    _29[1] = 0.0f;
    _168 = _frameNumber.x;
    _170 = (int)(_81) + (int)(-51);
    _171 = ((uint)_170 < (uint)17);
    _173 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x;
    _174 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x;
    _175 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x;
    _177 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y;
    _178 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y;
    _179 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y;
    _181 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z;
    _182 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z;
    _183 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z;
    _185 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w;
    _186 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w;
    _187 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w;
    _191 = mad(_181, _155, mad(_177, _154, (_173 * _153))) + _185;
    _195 = mad(_182, _155, mad(_178, _154, (_174 * _153))) + _186;
    _199 = mad(_183, _155, mad(_179, _154, (_175 * _153))) + _187;
    if (saturate(_191) == _191) {
      if (and((_199 >= 0.0001f), and((_199 <= 1.0f), (saturate(_195) == _195)))) {
        _210 = (float)((uint)((uint)(_168)));
        _221 = (frac(((_210 * 92.0f) + _61) * 0.0078125f) * 128.0f) + -64.34062f;
        _222 = (frac(((_210 * 71.0f) + _62) * 0.0078125f) * 128.0f) + -72.46562f;
        _227 = frac(dot(float3((_221 * _221), (_222 * _222), (_222 * _221)), float3(20.390625f, 60.703125f, 2.4281209f)));
        _232 = _bufferSizeAndInvSize.x;
        _243 = (uint)((uint)((((int)((uint)((uint)((uint)(_168)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_168)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_168)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_62 * _232) + _61));
        _251 = (uint)((uint)((((int)((uint)((uint)((uint)(_243)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_243)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_243)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_168));
        _259 = (uint)((uint)((((int)((uint)((uint)((uint)(_251)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_251)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_251)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_243));
        _267 = (uint)((uint)((((int)((uint)((uint)((uint)(_259)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_259)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_259)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_251));
        _275 = (uint)((uint)((((int)((uint)((uint)((uint)(_267)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_267)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_267)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_259));
        _283 = (uint)((uint)((((int)((uint)((uint)((uint)(_275)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_275)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_275)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_267));
        _291 = (uint)((uint)((((int)((uint)((uint)((uint)(_283)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_283)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_283)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_275));
        _299 = (uint)((uint)((((int)((uint)((uint)((uint)(_291)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_291)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_291)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_283));
        _307 = (uint)((uint)((((int)((uint)((uint)((uint)(_299)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_299)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_299)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_291));
        _315 = (uint)((uint)((((int)((uint)((uint)((uint)(_307)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_307)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_307)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_299));
        _323 = (uint)((uint)((((int)((uint)((uint)((uint)(_315)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_315)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_315)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_307));
        _331 = (uint)((uint)((((int)((uint)((uint)((uint)(_323)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_323)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_323)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_315));
        _339 = (uint)((uint)((((int)((uint)((uint)((uint)(_331)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_331)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_331)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_323));
        _347 = (uint)((uint)((((int)((uint)((uint)((uint)(_339)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_339)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_339)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_331));
        _355 = (uint)((uint)((((int)((uint)((uint)((uint)(_347)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_347)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_347)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_339));
        _363 = (uint)((uint)((((int)((uint)((uint)((uint)(_355)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_355)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_355)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_347));
        if ((_355 & 16777215) == 0) {
          _376 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_363)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_363)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_363)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_355))));
        } else {
          _376 = _355;
        }
        _381 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_376)) * (uint)(48271))) & 16777215)))) * 3.8146377e-06f);
        _388 = frac((((float)((uint)((uint)(_381)))) * 0.015625f) + (((float)((uint)((uint)(((int)((uint)(_227 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f));
        _394 = (_388 * 2.0f) + -1.0f;
        _395 = (((float)((uint)((uint)(reversebits(_381) ^ ((int)((uint)(_227 * 2.8747837e+08f))))))) * 4.656613e-10f) + -1.0f;
        _397 = rsqrt(dot(float2(_394, _395), float2(_394, _395)));  // [sem: invLength]
        _400 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[0].x;
        _401 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[0].y;
        _404 = ((_388 * 0.0009765625f) + -0.00048828125f) * _397;
        _406 = (_395 * _397) * 0.00048828125f;
        _408 = (_404 * _400) + _191;
        _409 = (_406 * _401) + _195;
        _414 = frac((_408 * 1024.0f) + -0.5f);
        _418 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_408, _409));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _423 = _199 + -0.005f;
        _428 = select((_418.w > _423), 1.0f, 0.0f);
        _430 = select((_418.x > _423), 1.0f, 0.0f);
        _437 = ((select((_418.z > _423), 1.0f, 0.0f) - _428) * _414) + _428;
        _443 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[1].x;
        _444 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[1].y;
        _447 = (_443 * _404) + _191;
        _448 = (_444 * _406) + _195;
        _453 = frac((_447 * 1024.0f) + -0.5f);
        _455 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_447, _448));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _464 = select((_455.w > _423), 1.0f, 0.0f);
        _466 = select((_455.x > _423), 1.0f, 0.0f);
        _473 = ((select((_455.z > _423), 1.0f, 0.0f) - _464) * _453) + _464;
        _480 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[2].x;
        _481 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[2].y;
        _484 = (_480 * _404) + _191;
        _485 = (_481 * _406) + _195;
        _490 = frac((_484 * 1024.0f) + -0.5f);
        _492 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_484, _485));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _501 = select((_492.w > _423), 1.0f, 0.0f);
        _503 = select((_492.x > _423), 1.0f, 0.0f);
        _510 = ((select((_492.z > _423), 1.0f, 0.0f) - _501) * _490) + _501;
        _517 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[3].x;
        _518 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[3].y;
        _521 = (_517 * _404) + _191;
        _522 = (_518 * _406) + _195;
        _527 = frac((_521 * 1024.0f) + -0.5f);
        _529 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_521, _522));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _538 = select((_529.w > _423), 1.0f, 0.0f);
        _540 = select((_529.x > _423), 1.0f, 0.0f);
        _547 = ((select((_529.z > _423), 1.0f, 0.0f) - _538) * _527) + _538;
        _555 = ((((saturate((((((select((_455.y > _423), 1.0f, 0.0f) - _466) * _453) + _466) - _473) * frac((_448 * 1024.0f) + -0.5f)) + _473) + saturate((((((select((_418.y > _423), 1.0f, 0.0f) - _430) * _414) + _430) - _437) * frac((_409 * 1024.0f) + -0.5f)) + _437)) + saturate((((((select((_492.y > _423), 1.0f, 0.0f) - _503) * _490) + _503) - _510) * frac((_485 * 1024.0f) + -0.5f)) + _510)) + saturate((((((select((_529.y > _423), 1.0f, 0.0f) - _540) * _527) + _540) - _547) * frac((_522 * 1024.0f) + -0.5f)) + _547)) * 0.25f);
      } else {
        _555 = 1.0f;
      }
    } else {
      _555 = 1.0f;
    }
    _558 = min(max((_116 * 0.002f), 0.005f), 0.5f);
    _559 = ((uint)_170 > (uint)16);
    if (_559) {
      _568 = ((_558 * _104) + _153);
      _569 = ((_558 * _105) + _154);
      _570 = ((_558 * _106) + _155);
    } else {
      _568 = _153;
      _569 = _154;
      _570 = _155;
    }
    _572 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
    _578 = sqrt(((_154 * _154) + (_153 * _153)) + (_155 * _155));
    _580 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x;
    _581 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x;
    _582 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x;
    _584 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y;
    _585 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y;
    _586 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y;
    _588 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z;
    _589 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z;
    _590 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z;
    _592 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w;
    _593 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w;
    _594 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w;
    _598 = mad(_588, _570, mad(_584, _569, (_580 * _568))) + _592;
    _602 = mad(_589, _570, mad(_585, _569, (_581 * _568))) + _593;
    _606 = mad(_590, _570, mad(_586, _569, (_582 * _568))) + _594;
    _607 = 4.0f / _572;
    _608 = 1.0f - _607;
    if (!or(or((!(_598 <= _608)), (!(_598 >= _607))), (!(_602 <= _608)))) {
      if (and((_578 < 128.0f), and((_606 >= -1.0f), and((_606 <= 1.0f), (_602 >= _607))))) {
        _633 = max(0.0f, ((abs((_598 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _634 = max(0.0f, ((abs((_602 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _27[1] = _598;
        _28[1] = _602;
        _29[1] = _606;
        _640 = _terrainNormalParams.y;
        _644 = select((_640 > 0.0f), 2e-05f, 8e-05f);
        _645 = 1;
        _646 = sqrt((_634 * _634) + (_633 * _633));
      } else {
        _644 = 0.0f;
        _645 = 0;
        _646 = 0.0f;
      }
    } else {
      _644 = 0.0f;
      _645 = 0;
      _646 = 0.0f;
    }
    _648 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x;
    _649 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x;
    _650 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x;
    _652 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y;
    _653 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y;
    _654 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y;
    _656 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z;
    _657 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z;
    _658 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z;
    _660 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w;
    _661 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w;
    _662 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w;
    _666 = mad(_656, _570, mad(_652, _569, (_648 * _568))) + _660;
    _670 = mad(_657, _570, mad(_653, _569, (_649 * _568))) + _661;
    _674 = mad(_658, _570, mad(_654, _569, (_650 * _568))) + _662;
    if (!or(or((!(_666 >= _607)), (!(_666 <= _608))), (!(_670 <= _608)))) {
      if (and((_578 < 128.0f), and((_674 >= -1.0f), and((_670 >= _607), (_674 <= 1.0f))))) {
        _699 = max(0.0f, ((abs((_666 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _700 = max(0.0f, ((abs((_670 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _27[0] = _666;
        _28[0] = _670;
        _29[0] = _674;
        _706 = _terrainNormalParams.y;
        _710 = select((_706 > 0.0f), 5e-06f, 2e-05f);
        _711 = 1;
        _712 = 0;
        _713 = sqrt((_700 * _700) + (_699 * _699));
      } else {
        _710 = _644;
        _711 = _645;
        _712 = _645;
        _713 = _646;
      }
    } else {
      _710 = _644;
      _711 = _645;
      _712 = _645;
      _713 = _646;
    }
    _714 = (_711 == 0);
    [branch]
    if (_714) {
      _717 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
      _719 = _viewPos.x;
      _720 = _viewPos.y;
      _721 = _viewPos.z;
      _722 = _719 + _568;
      _723 = _720 + _569;
      _724 = _721 + _570;
      _726 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x;
      _727 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y;
      _728 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z;
      _729 = _722 - _726;
      _730 = _723 - _727;
      _731 = _724 - _728;
      _733 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x;
      _734 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x;
      _735 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x;
      _737 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y;
      _738 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y;
      _739 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y;
      _741 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z;
      _742 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z;
      _743 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z;
      _745 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w;
      _746 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w;
      _747 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w;
      _751 = mad(_741, _731, mad(_737, _730, (_733 * _729))) + _745;
      _755 = mad(_742, _731, mad(_738, _730, (_734 * _729))) + _746;
      _759 = mad(_743, _731, mad(_739, _730, (_735 * _729))) + _747;
      _760 = 2.0f / _717;
      _761 = 1.0f - _760;
      if (!or(or((!(_751 <= _761)), (!(_751 >= _760))), (!(_755 <= _761)))) {
        if (and((_759 >= 0.0001f), and((_759 <= 1.0f), (_755 >= _760)))) {
          _27[1] = _751;
          _28[1] = _755;
          _29[1] = _759;
          _775 = 0.0002f;
          _776 = 1;
          _777 = 1;
        } else {
          _775 = _710;
          _776 = 0;
          _777 = _712;
        }
      } else {
        _775 = _710;
        _776 = 0;
        _777 = _712;
      }
      _779 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x;
      _780 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y;
      _781 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z;
      _782 = _722 - _779;
      _783 = _723 - _780;
      _784 = _724 - _781;
      _786 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x;
      _787 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x;
      _788 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x;
      _790 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y;
      _791 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y;
      _792 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y;
      _794 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z;
      _795 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z;
      _796 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z;
      _798 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w;
      _799 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w;
      _800 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w;
      _804 = mad(_794, _784, mad(_790, _783, (_786 * _782))) + _798;
      _808 = mad(_795, _784, mad(_791, _783, (_787 * _782))) + _799;
      _812 = mad(_796, _784, mad(_792, _783, (_788 * _782))) + _800;
      if (!or(or((!(_804 >= _760)), (!(_804 <= _761))), (!(_808 <= _761)))) {
        if (and((_812 >= 0.0001f), and((_808 >= _760), (_812 <= 1.0f)))) {
          _27[0] = _804;
          _28[0] = _808;
          _29[0] = _812;
          _826 = 0.0002f;
          _827 = 1;
          _828 = 0;
        } else {
          _826 = _775;
          _827 = _776;
          _828 = _777;
        }
      } else {
        _826 = _775;
        _827 = _776;
        _828 = _777;
      }
    } else {
      _826 = _710;
      _827 = 1;
      _828 = _712;
    }
    _829 = _bufferSizeAndInvSize.x;
    _830 = _bufferSizeAndInvSize.y;
    _834 = (uint)((uint)(_168)) << 1;
    _835 = (uint)((uint)(_834)) + (uint)(51);
    _837 = (uint)((uint)(_835)) >> 5;
    _847 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_837)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_837)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_835 & 31), 0));
    [branch]
    if (_714) {
      _1533 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
      _1534 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
      _1535 = _27[min((uint)(_828), 1u)];
      _1536 = _28[min((uint)(_828), 1u)];
      _1537 = _29[min((uint)(_828), 1u)];
      _1538 = _1533 * 2.0f;
      _1539 = _1534 * 2.0f;
      _1540 = _1533 * 4.0f;
      _1542 = _1534 * 4.0f;
      _1546 = ((_1540 * _847.x) - _1538) + _1535;
      _1547 = ((_1542 * _847.y) - _1539) + _1536;
      _1548 = (float)((uint)((uint)(_828)));
      _1555 = _1537 - _826;
      _1562 = (uint)((uint)((int)(_834) | (int)(1))) + (uint)(51);
      _1564 = (uint)((uint)(_1562)) >> 5;
      _1573 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1564)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1564)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_1562 & 30), 0));
      _1580 = ((_1573.x * _1540) - _1538) + _1535;
      _1581 = ((_1573.y * _1542) - _1539) + _1536;
      _1592 = (saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1580, _1581, _1548), _1555)).x)) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1546, _1547, _1548), _1555)).x))) * 0.5f;
      _1593 = (max(0.0f, (_1537 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1580, _1581, _1548), 0.0f))).x))) + max(0.0f, (_1537 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1546, _1547, _1548), 0.0f))).x)))) * 0.5f;
      _1599 = saturate(_1592 * _1592);  // [sem: expr_sat]
      _1600 = saturate(_1593 * _1593);  // [sem: expr_sat]
      _1601 = 1.0h;
      _1602 = 1.0h;
      _1603 = 1.0h;
    } else {
      _851 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
      _852 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.z;
      _853 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.w;
      _854 = _27[min((uint)(_828), 1u)];
      _855 = _28[min((uint)(_828), 1u)];
      _856 = _29[min((uint)(_828), 1u)];
      _858 = select((_828 == 0), 2.5f, 1.0f);
      _861 = select(_171, (_858 * 0.75f), _858) * 0.66f;
      _862 = _861 * _852;
      _863 = _861 * _853;
      _864 = _862 * 2.0f;
      _866 = _863 * 2.0f;
      _871 = _shadowAOParams.y;
      _873 = min(100.0f, _871) * 0.85f;
      // RenoDX: >>> [Patch: ShadowMapStart] [Version: 2.05.01]
      // Description: Where the per-frame shadow maps take over from ray tracing. The game leaves every caster inside
      //              a box of this size to ray tracing alone, so bodies that are not ray traced cast nothing there.
      //              Past the row's distance from the camera (_116 is the pixel's view depth) the box closes to
      //              nothing and every caster in the maps counts; at Vanilla the game's own value is kept.
      if (SHADOW_MAP_START_STEP != 0.f) {
        _873 = lerp(_873, -12.0f, SHADOW_MAP_HAND_OVER(_116));
      }
      // RenoDX: <<< [Patch: ShadowMapStart]
      _874 = _854 + ((_864 * _847.x) - _862);
      _875 = _855 + ((_866 * _847.y) - _863);
      _878 = (_874 * _851) + -0.5f;
      _879 = (_875 * _572) + -0.5f;
      _880 = frac(_878);
      _881 = frac(_879);
      _884 = (int)(floor(_878));
      _885 = (int)(floor(_879));
      _886 = (uint)(_851);
      _887 = (uint)(_572);
      _888 = (uint)((uint)(_884)) + (uint)(1);
      _889 = (uint)((uint)(_885)) + (uint)(1);
      if (!or(((uint)_884 > (uint)_886), ((uint)_885 > (uint)_887))) {
        _895 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_884, _885, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _897 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_888, _885, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _899 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_884, _889, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _901 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_888, _889, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _904 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_884, _885, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _912 = max(0.0f, (_856 - _895.x));
        _914 = max(0.0f, (_856 - _899.x));
        _928 = saturate(exp2((_895.x - _856) * 432808.5f));  // [sem: expr_sat]
        _930 = saturate(exp2((_899.x - _856) * 432808.5f));  // [sem: expr_sat]
        _940 = ((saturate(exp2((_897.x - _856) * 432808.5f)) - _928) * _880) + _928;
        _941 = ((max(0.0f, (_856 - _897.x)) - _912) * _880) + _912;
        _970 = (int)(_828) << 2;
        _972 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_970) + (int)(58)))];
        _973 = _972.x;
        _974 = _972.y;
        _975 = _972.z;
        _977 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_970) + (int)(59)))];
        _978 = _977.x;
        _979 = _977.y;
        _980 = _977.z;
        _982 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_970) + (int)(60)))];
        _983 = _982.x;
        _984 = _982.y;
        _985 = _982.z;
        _987 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_970) + (int)(61)))];
        _988 = _987.x;
        _989 = _987.y;
        _990 = _987.z;
        _992 = mad(_978, _875, (_973 * _874));
        _994 = mad(_983, _895.x, _992) + _988;
        _996 = mad(_979, _875, (_974 * _874));
        _998 = mad(_984, _895.x, _996) + _989;
        _1000 = mad(_980, _875, (_975 * _874));
        _1002 = mad(_985, _895.x, _1000) + _990;
        _1003 = -4.0f - _873;
        _1021 = mad(_983, _897.x, _992) + _988;
        _1023 = mad(_984, _897.x, _996) + _989;
        _1025 = mad(_985, _897.x, _1000) + _990;
        _1043 = mad(_983, _899.x, _992) + _988;
        _1045 = mad(_984, _899.x, _996) + _989;
        _1047 = mad(_985, _899.x, _1000) + _990;
        _1065 = mad(_983, _901.x, _992) + _988;
        _1067 = mad(_984, _901.x, _996) + _989;
        _1069 = mad(_985, _901.x, _1000) + _990;
        _1094 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_884, _885, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_994 + _1003), (_1003 - _994)) * 0.25f), (max((_998 + _1003), (_1003 - _998)) * 0.25f)), (max((_1002 + _1003), (_1003 - _1002)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_888, _885, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1021 + _1003), (_1003 - _1021)) * 0.25f), (max((_1023 + _1003), (_1003 - _1023)) * 0.25f)), (max((_1025 + _1003), (_1003 - _1025)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_884, _889, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1043 + _1003), (_1003 - _1043)) * 0.25f), (max((_1045 + _1003), (_1003 - _1045)) * 0.25f)), (max((_1047 + _1003), (_1003 - _1047)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_888, _889, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1065 + _1003), (_1003 - _1065)) * 0.25f), (max((_1067 + _1003), (_1003 - _1067)) * 0.25f)), (max((_1069 + _1003), (_1003 - _1069)) * 0.25f)))))) * ((_940 + -1.0f) + (((_930 - _940) + ((saturate(exp2((_901.x - _856) * 432808.5f)) - _930) * _880)) * _881))) + 1.0f);
        _1095 = ((((_914 - _941) + ((max(0.0f, (_856 - _901.x)) - _914) * _880)) * _881) + _941);
        _1096 = false;
        _1097 = (half)(_904.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1098 = (half)(_904.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1099 = (half)(_904.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _1094 = 1.0f;
        _1095 = 0.0f;
        _1096 = true;
        _1097 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1098 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1099 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      _1100 = select(_1096, 0.0f, _1097);
      _1101 = select(_1096, 0.0f, _1098);
      _1102 = select(_1096, 0.0f, _1099);
      _1103 = select(_1096, 0.0f, _1094);
      _1104 = select(_1096, 0.0f, _1095);
      _1105 = select(_1096, 0.0f, 1.0f);
      _1107 = (uint)((uint)((int)(_834) | (int)(1))) + (uint)(51);
      _1109 = (uint)((uint)(_1107)) >> 5;
      _1118 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1109)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1109)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_1107 & 30), 0));
      _1125 = ((_1118.x * _864) - _862) + _854;
      _1126 = ((_1118.y * _866) - _863) + _855;
      _1129 = (_1125 * _851) + -0.5f;
      _1130 = (_1126 * _572) + -0.5f;
      _1131 = frac(_1129);
      _1132 = frac(_1130);
      _1135 = (int)(floor(_1129));
      _1136 = (int)(floor(_1130));
      _1137 = (uint)((uint)(_1135)) + (uint)(1);
      _1138 = (uint)((uint)(_1136)) + (uint)(1);
      if (!or(((uint)_1135 > (uint)_886), ((uint)_1136 > (uint)_887))) {
        _1144 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1135, _1136, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1146 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1137, _1136, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1148 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1135, _1138, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1150 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1137, _1138, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1153 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_1135, _1136, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _1161 = max(0.0f, (_856 - _1144.x));
        _1163 = max(0.0f, (_856 - _1148.x));
        _1177 = saturate(exp2((_1144.x - _856) * 432808.5f));  // [sem: expr_sat]
        _1179 = saturate(exp2((_1148.x - _856) * 432808.5f));  // [sem: expr_sat]
        _1189 = ((saturate(exp2((_1146.x - _856) * 432808.5f)) - _1177) * _1131) + _1177;
        _1190 = ((max(0.0f, (_856 - _1146.x)) - _1161) * _1131) + _1161;
        _1219 = (int)(_828) << 2;
        _1221 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1219) + (int)(58)))];
        _1222 = _1221.x;
        _1223 = _1221.y;
        _1224 = _1221.z;
        _1226 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1219) + (int)(59)))];
        _1227 = _1226.x;
        _1228 = _1226.y;
        _1229 = _1226.z;
        _1231 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1219) + (int)(60)))];
        _1232 = _1231.x;
        _1233 = _1231.y;
        _1234 = _1231.z;
        _1236 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1219) + (int)(61)))];
        _1237 = _1236.x;
        _1238 = _1236.y;
        _1239 = _1236.z;
        _1241 = mad(_1227, _1126, (_1222 * _1125));
        _1243 = mad(_1232, _1144.x, _1241) + _1237;
        _1245 = mad(_1228, _1126, (_1223 * _1125));
        _1247 = mad(_1233, _1144.x, _1245) + _1238;
        _1249 = mad(_1229, _1126, (_1224 * _1125));
        _1251 = mad(_1234, _1144.x, _1249) + _1239;
        _1252 = -4.0f - _873;
        _1270 = mad(_1232, _1146.x, _1241) + _1237;
        _1272 = mad(_1233, _1146.x, _1245) + _1238;
        _1274 = mad(_1234, _1146.x, _1249) + _1239;
        _1292 = mad(_1232, _1148.x, _1241) + _1237;
        _1294 = mad(_1233, _1148.x, _1245) + _1238;
        _1296 = mad(_1234, _1148.x, _1249) + _1239;
        _1314 = mad(_1232, _1150.x, _1241) + _1237;
        _1316 = mad(_1233, _1150.x, _1245) + _1238;
        _1318 = mad(_1234, _1150.x, _1249) + _1239;
        _1343 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1135, _1136, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1243 + _1252), (_1252 - _1243)) * 0.25f), (max((_1247 + _1252), (_1252 - _1247)) * 0.25f)), (max((_1251 + _1252), (_1252 - _1251)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1137, _1136, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1270 + _1252), (_1252 - _1270)) * 0.25f), (max((_1272 + _1252), (_1252 - _1272)) * 0.25f)), (max((_1274 + _1252), (_1252 - _1274)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1135, _1138, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1292 + _1252), (_1252 - _1292)) * 0.25f), (max((_1294 + _1252), (_1252 - _1294)) * 0.25f)), (max((_1296 + _1252), (_1252 - _1296)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1137, _1138, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1314 + _1252), (_1252 - _1314)) * 0.25f), (max((_1316 + _1252), (_1252 - _1316)) * 0.25f)), (max((_1318 + _1252), (_1252 - _1318)) * 0.25f)))))) * ((_1189 + -1.0f) + (((_1179 - _1189) + ((saturate(exp2((_1150.x - _856) * 432808.5f)) - _1179) * _1131)) * _1132))) + 1.0f);
        _1344 = ((((_1163 - _1190) + ((max(0.0f, (_856 - _1150.x)) - _1163) * _1131)) * _1132) + _1190);
        _1345 = false;
        _1346 = (half)(_1153.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1347 = (half)(_1153.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1348 = (half)(_1153.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _1343 = 1.0f;
        _1344 = 0.0f;
        _1345 = true;
        _1346 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1347 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1348 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_1345) {
        _1357 = ((half)(_1346 + _1100));
        _1358 = ((half)(_1347 + _1101));
        _1359 = ((half)(_1348 + _1102));
        _1360 = (_1343 + _1103);
        _1361 = (_1344 + _1104);
        _1362 = (_1105 + 1.0f);
      } else {
        _1357 = _1100;
        _1358 = _1101;
        _1359 = _1102;
        _1360 = _1103;
        _1361 = _1104;
        _1362 = _1105;
      }
      _1364 = 1.0f / max(_1362, 1.0f);
      _1374 = max((_1362 + 1.0f), 1.0f);
      _1378 = half(float(_1357 + _1346) / _1374);
      _1379 = half(float(_1358 + _1347) / _1374);
      _1380 = half(float(_1359 + _1348) / _1374);
      if (_828 == 1) {
        _1383 = float(_1378);
        _1384 = float(_1379);
        _1385 = float(_1380);
        _1386 = -0.0f - _713;
        _1400 = (half)(half((_1383 + _713) + (_1383 * _1386)));
        _1401 = (half)(half((_1384 + _713) + (_1384 * _1386)));
        _1402 = (half)(half((_1385 + _713) + (_1385 * _1386)));
      } else {
        _1400 = _1378;
        _1401 = _1379;
        _1402 = _1380;
      }
      _1405 = __3__36__0__0__g_raytracedShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_68, _69), 0.0f);  // [sem: _3__36__0__0__g_raytracedShadow_sampleLod]
      _1410 = _116 * 0.05f;
      _1412 = 1.0f / _829;
      _1413 = 1.0f / _830;
      _1422 = _1405.x;
      _1423 = 1.0f;
      _1424 = 0;
      while(true) {
        _1433 = (float)((int)(_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1424)) * (uint)(2))))), 15u)]));
        _1434 = (float)((int)(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1424)) * (uint)(2))))), 15u)]));
        _1435 = _1433 + _61;
        _1436 = _1434 + _62;
        _1449 = ((_1412 * 2.0f) * _1435) + -1.0f;
        _1450 = 1.0f - ((_1413 * 2.0f) * _1436);
        _1452 = _nearFarProj.x;
        _1453 = max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthStencil.Load(int3(((int)(_1435)), ((int)(_1436)), 0)))).x) & 16777215)))) * 5.960465e-08f));
        _1456 = _invViewProjRelative[0].x;
        _1457 = _invViewProjRelative[1].x;
        _1458 = _invViewProjRelative[2].x;
        _1459 = _invViewProjRelative[3].x;
        _1461 = _invViewProjRelative[0].y;
        _1462 = _invViewProjRelative[1].y;
        _1463 = _invViewProjRelative[2].y;
        _1464 = _invViewProjRelative[3].y;
        _1466 = _invViewProjRelative[0].z;
        _1467 = _invViewProjRelative[1].z;
        _1468 = _invViewProjRelative[2].z;
        _1469 = _invViewProjRelative[3].z;
        _1471 = _invViewProjRelative[0].w;
        _1472 = _invViewProjRelative[1].w;
        _1473 = _invViewProjRelative[2].w;
        _1474 = _invViewProjRelative[3].w;
        _1490 = mad(_1469, _1453, mad(_1464, _1450, (_1459 * _1449))) + _1474;
        _1494 = ((mad(_1466, _1453, mad(_1461, _1450, (_1456 * _1449))) + _1471) / _1490) - _153;
        _1495 = ((mad(_1467, _1453, mad(_1462, _1450, (_1457 * _1449))) + _1472) / _1490) - _154;
        _1496 = ((mad(_1468, _1453, mad(_1463, _1450, (_1458 * _1449))) + _1473) / _1490) - _155;
        _1502 = sqrt(((_1495 * _1495) + (_1494 * _1494)) + (_1496 * _1496));
        _1504 = abs((_1452 / _1453) - _116);
        _1505 = _1504 * _1504;
        if (!(_1505 > (_1410 * _1410))) {
          _1525 = (exp2((-1.442695f / ((_116 * 0.02f) + 0.25f)) * ((_1505 * 20.0f) + ((_1502 * _1502) * 0.02f))) * max(0.02f, _1405.y));
        } else {
          _1525 = 0.0f;
        }
        _1527 = (_1525 * (((float2)(__3__36__0__0__g_raytracedShadow.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((_1433 * _1412) + _68), ((_1434 * _1413) + _69)), 0.0f))).x)) + _1422;
        _1528 = _1525 + _1423;
        _1529 = (int)(_1424) + (int)(1);
        if (!(_1529 == 8)) {
          _1422 = _1527;
          _1423 = _1528;
          _1424 = _1529;
          continue;
        }
        break;
        break;
      }
      _1599 = min(_555, min((_1364 * _1360), ((1.0f / max(1e-06f, _1528)) * _1527)));  // [sem: expr_sat]
      _1600 = (_1364 * _1361);  // [sem: expr_sat]
      _1601 = _1400;
      _1602 = _1401;
      _1603 = _1402;
    }
    _1604 = (_827 != 0);
    _1606 = min(_555, select(_1604, _1599, 1.0f));
    _1610 = select((_711 != 0), select(_1604, (_1600 * 400.0f), 4e+06f), 1.0f);
    _1622 = _shadowAOParams.x;
    _1625 = (_1606 - (_1622 * _1606)) + _1622;
    [branch]
    if (_1625 > 0.0f) {
      _1635 = _77 & 126;
      _1636 = (_1635 == 64);
      _1637 = (_81 == 66);
      _1638 = or(_1636, _1637);
      _1639 = select(_1638, 2.0f, 4.0f);
      _1642 = _sunDirection.y;
      bool __branch_chain_1634;
      if (_1642 > 0.0f) {
        __branch_chain_1634 = true;
      } else {
        _1646 = _moonDirection.y;
        if (_1642 > _1646) {
          __branch_chain_1634 = true;
        } else {
          __branch_chain_1634 = false;
        }
      }
      if (__branch_chain_1634) {
        _1649 = _sunDirection.x;
        _1650 = _sunDirection.z;
        _1655 = _1649;
        _1656 = _1642;
        _1657 = _1650;
      } else {
        _1652 = _moonDirection.x;
        _1653 = _moonDirection.z;
        _1655 = _1652;
        _1656 = _1646;
        _1657 = _1653;
      }
      _1658 = _59 & 3;
      _1662 = _60 & 3;
      _1668 = (uint)((uint)((uint)(_168)) * (uint)(1551)) + (uint)((uint)((int)(((int)((int)((int)(_1662) << 1) | (int)(_1662)) << 1) & 10) | (int)(((int)((int)(_1658) << 1) | (int)(_1658)) & 5)));
      _1673 = (int)(((int)((uint)((uint)(_1668)) << 2)) & -858993460) | (int)(((uint)((uint)(_1668)) >> 2) & 858993459);
      _1678 = (int)(((int)((uint)((uint)(_1673)) << 1)) & 10) | (int)(((uint)((uint)(_1673)) >> 1) & 21);
      _1680 = _frameNumber.x;
      _1681 = (float)((uint)((uint)(_1680)));
      _1692 = (frac(((_1681 * 92.0f) + _61) * 0.0078125f) * 128.0f) + -64.34062f;
      _1693 = (frac(((_1681 * 71.0f) + _62) * 0.0078125f) * 128.0f) + -72.46562f;
      _1698 = frac(dot(float3((_1692 * _1692), (_1693 * _1693), (_1693 * _1692)), float3(20.390625f, 60.703125f, 2.4281209f)));
      _1713 = _shadowAOParams.z;
      _1714 = frac((((float)((uint)((uint)(((int)((uint)(_1698 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_1678)))) * 0.03125f)) * 6.2831855f;
      _1718 = (((1.0f - _1713) * 2.3283064e-10f) * ((float)((uint)((uint)(reversebits(_1678) ^ ((int)((uint)(_1698 * 2.8747837e+08f)))))))) + _1713;
      _1721 = sqrt(1.0f - (_1718 * _1718));
      _1724 = cos(_1714) * _1721;
      _1725 = sin(_1714) * _1721;
      _1727 = select((_1657 >= 0.0f), 1.0f, -1.0f);
      _1730 = -0.0f - (1.0f / (_1727 + _1657));
      _1731 = _1656 * _1730;
      _1732 = _1731 * _1655;
      _1733 = _1727 * _1655;
      _1742 = mad(_1718, _1655, mad(_1725, _1732, ((((_1733 * _1655) * _1730) + 1.0f) * _1724)));
      _1746 = mad(_1718, _1656, mad(_1725, (_1727 + (_1731 * _1656)), ((_1724 * _1727) * _1732)));
      _1750 = mad(_1718, _1657, mad(_1725, (-0.0f - _1656), (-0.0f - (_1733 * _1724))));
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla contact-shadow ray direction is the sun/moon direction rotated onto a
      //              randomly sampled cone that changes every frame, which the shadow denoiser is expected
      //              to resolve. Contact Micro Shadows adds extra sub-pixel occlusion on top of this march,
      //              and the per-frame cone wobble makes that added detail crawl and shimmer between frames.
      //              While any Contact Micro Shadows quality level is active this substitutes the unrotated
      //              light direction so the added detail is temporally stable; with the feature Off the
      //              vanilla jittered direction is left untouched.
      if (CONTACT_SHADOW_STABLE_DIRECTION == 1.f) {
        _1742 = _1655;
        _1746 = _1656;
        _1750 = _1657;
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _1751 = select(_1636, 10, 2);
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla screen-space contact-shadow ray takes only 2 or 10 march steps depending
      //              on the material class, which undersamples thin and small occluders and leaves gaps in
      //              the contact darkening. While a Contact Micro Shadows quality level is active this
      //              raises the step count toward the quality-dependent ray-traced-lane target; at the Off
      //              value the tuning weight is 0 and the vanilla step count is used unchanged.
      if (CONTACT_SHADOW_RT_TUNING > 0.f) {
        _1751 = (int)(lerp(float(_1751), CONTACT_SHADOW_RT_MARCH_SAMPLES, CONTACT_SHADOW_RT_TUNING) + 0.5f);
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_171) {
        _1757 = min(0.5f, ((_116 * 0.0025f) + 0.25f));
      } else {
        _1757 = 1.0f;
      }
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Sets how far along the light direction the contact shadow is allowed to march.
      //              Vanilla caps this path at a 0.01 world-space reach, which is too short to pick up
      //              contact occlusion from anything larger than immediate sub-pixel detail. The lerp
      //              extends the reach toward the quality-dependent ray-traced-lane target; at the Off
      //              value the tuning weight is 0 and the lerp returns the vanilla 0.01 exactly.
      _1763 = ((abs(_1656) * (select(_1638, 12.0f, 2.0f) - _1639)) + _1639) * select(_171, lerp(0.01f, CONTACT_SHADOW_RT_REACH_TARGET, CONTACT_SHADOW_RT_TUNING), 0.1f);
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_171) {
        _1773 = max((_116 * select(or((_81 == 40), ((uint)((int)(_81) + (int)(-11)) < (uint)9)), 0.008f, 0.03f)), _1763);
      } else {
        _1773 = _1763;
      }
      _1785 = _terrainNormalParams.z;
      _1786 = (_1785 > 0.0f);
      if (_1786) {
        _1790 = (float)((uint)((uint)(((int)((uint)((uint)(_1680)) * (uint)(73))) & 255)));
        _1951 = frac(frac(dot(float2(((_1790 * 32.665f) + _61), ((_1790 * 11.815f) + _62)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
      } else {
        _1801 = _bufferSizeAndInvSize.x;
        _1812 = (uint)((uint)((_1801 * _62) + _61)) + (uint)((uint)((((int)((uint)((uint)((uint)(_1680)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1680)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_1680)) >> 5) + (int)(-939442524))));
        _1820 = (uint)((uint)((((int)((uint)((uint)((uint)(_1812)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1812)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1812)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1680));
        _1828 = (uint)((uint)((((int)((uint)((uint)((uint)(_1820)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1820)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1820)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1812));
        _1836 = (uint)((uint)((((int)((uint)((uint)((uint)(_1828)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1828)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1828)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1820));
        _1844 = (uint)((uint)((((int)((uint)((uint)((uint)(_1836)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1836)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1836)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1828));
        _1852 = (uint)((uint)((((int)((uint)((uint)((uint)(_1844)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1844)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1844)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1836));
        _1860 = (uint)((uint)((((int)((uint)((uint)((uint)(_1852)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1852)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1852)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1844));
        _1868 = (uint)((uint)((((int)((uint)((uint)((uint)(_1860)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1860)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1860)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1852));
        _1876 = (uint)((uint)((((int)((uint)((uint)((uint)(_1868)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1868)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1868)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1860));
        _1884 = (uint)((uint)((((int)((uint)((uint)((uint)(_1876)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1876)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1876)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1868));
        _1892 = (uint)((uint)((((int)((uint)((uint)((uint)(_1884)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1884)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1884)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1876));
        _1900 = (uint)((uint)((((int)((uint)((uint)((uint)(_1892)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1892)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1892)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1884));
        _1908 = (uint)((uint)((((int)((uint)((uint)((uint)(_1900)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1900)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1900)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1892));
        _1916 = (uint)((uint)((((int)((uint)((uint)((uint)(_1908)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1908)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1908)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1900));
        _1924 = (uint)((uint)((((int)((uint)((uint)((uint)(_1916)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1916)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1916)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1908));
        _1932 = (uint)((uint)((((int)((uint)((uint)((uint)(_1924)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1924)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1924)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1916));
        if ((_1924 & 16777215) == 0) {
          _1945 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1932)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1932)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1932)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1924))));
        } else {
          _1945 = _1924;
        }
        _1951 = (((float)((uint)((uint)(((int)((uint)((uint)(_1945)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f);
      }
      if (and((_81 == 15), (!or(_1637, and((_81 != 15), ((uint)((int)(_81) + (int)(-12)) < (uint)7)))))) {
        // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
        // Description: The contact ray's first sample is offset by a per-pixel random value scaled by this
        //              factor, so neighbouring pixels start at different distances and the march dithers
        //              instead of banding. On this depth-faded material branch vanilla scales the random by
        //              up to 10 units, which pushes the first sample past small nearby occluders and loses
        //              their contact darkening entirely. The lerp pulls the start scale toward the
        //              quality-dependent ray-traced-lane target; at the Off value the tuning weight is 0 and
        //              the vanilla scale is returned exactly.
        _1963 = ((lerp((10.0f - (saturate(_116 * 0.001f) * 9.0f)), CONTACT_SHADOW_RT_START_TARGET, CONTACT_SHADOW_RT_TUNING)) * _1951);
        // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      } else {
        _1963 = _1951;
      }
      if (!_1786) {
        _1967 = saturate(_116 * 0.0625f) * 0.05f;
        _1972 = (_1967 * _104);
        _1973 = (_1967 * _105);
        _1974 = (_1967 * _106);
      } else {
        _1972 = 0.0f;
        _1973 = 0.0f;
        _1974 = 0.0f;
      }
      _1975 = _1972 + _153;
      _1976 = _1973 + _154;
      _1977 = _1974 + _155;
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Seeds the contact-shadow ray carriers with the dominant light direction and the
      //              world-space march origin the native contact path just computed. Runs on the main
      //              path of the native shadow-evaluation gate, so the carriers hold the native values
      //              on every path that can reach the micro detail helper call (which is gated on the
      //              same condition). This block only copies values and changes no native result.
      _rndxMicroDirX = _1655;
      _rndxMicroDirY = _1656;
      _rndxMicroDirZ = _1657;
      _rndxMicroWorldPosX = _1975;
      _rndxMicroWorldPosY = _1976;
      _rndxMicroWorldPosZ = _1977;
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _1979 = _viewRelative[2].x;
      _1981 = _viewRelative[2].y;
      _1983 = _viewRelative[2].z;
      _1985 = _viewRelative[2].w;
      _1989 = mad(_1983, _1977, mad(_1981, _1976, (_1979 * _1975))) + _1985;
      _1992 = mad(_1983, _1750, mad(_1981, _1746, (_1979 * _1742)));
      _1996 = _nearFarProj.x;
      _2000 = select((((_1992 * _1773) + _1989) < _1996), ((_1996 - _1989) / _1992), _1773);
      _2002 = _viewProjRelative[0].x;
      _2003 = _viewProjRelative[1].x;
      _2004 = _viewProjRelative[2].x;
      _2005 = _viewProjRelative[3].x;
      _2007 = _viewProjRelative[0].y;
      _2008 = _viewProjRelative[1].y;
      _2009 = _viewProjRelative[2].y;
      _2010 = _viewProjRelative[3].y;
      _2012 = _viewProjRelative[0].z;
      _2013 = _viewProjRelative[1].z;
      _2014 = _viewProjRelative[2].z;
      _2015 = _viewProjRelative[3].z;
      _2017 = _viewProjRelative[0].w;
      _2018 = _viewProjRelative[1].w;
      _2019 = _viewProjRelative[2].w;
      _2020 = _viewProjRelative[3].w;
      _2032 = mad(_2014, _1977, mad(_2009, _1976, (_2004 * _1975))) + _2019;
      _2036 = mad(_2015, _1977, mad(_2010, _1976, (_2005 * _1975))) + _2020;
      _2040 = (_2000 * _1742) + _1975;
      _2041 = (_2000 * _1746) + _1976;
      _2042 = (_2000 * _1750) + _1977;
      _2058 = mad(_2015, _2042, mad(_2010, _2041, (_2005 * _2040))) + _2020;
      _2059 = (mad(_2012, _1977, mad(_2007, _1976, (_2002 * _1975))) + _2017) / _2036;
      _2060 = (mad(_2013, _1977, mad(_2008, _1976, (_2003 * _1975))) + _2018) / _2036;
      _2061 = _2032 / _2036;
      _2065 = ((mad(_2012, _2042, mad(_2007, _2041, (_2002 * _2040))) + _2017) / _2058) - _2059;
      _2066 = ((mad(_2013, _2042, mad(_2008, _2041, (_2003 * _2040))) + _2018) / _2058) - _2060;
      _2069 = 1.0f / ((float)((uint)((uint)(_1751))));
      _2080 = max(_2069, (1.0f / min(1.0f, (max(((_829 * 0.5f) * abs(_2065)), ((_830 * 0.5f) * abs(_2066))) * _2069))));
      _2081 = _2080 * (((mad(_2014, _2042, mad(_2009, _2041, (_2004 * _2040))) + _2019) / _2058) - _2061);
      _2087 = _proj[2].z;
      _2088 = _proj[3].z;
      _2100 = ((_1757 * 0.5f) * max(abs(_2081), (_2061 - ((mad(_2087, _116, 0.0f) + _2032) / (mad(_2088, _116, 0.0f) + _2036))))) * max(0.0625f, _2069);
      _2101 = _2080 * _2069;
      _2103 = (_2065 * 0.5f) * _2101;
      _2105 = (_2066 * -0.5f) * _2101;
      _2106 = _2081 * _2069;
      _2113 = max(_1963, (1.0f / max((abs(_2103) * _829), (abs(_2105) * _830))));
      _2120 = 0.5f / _829;
      _2122 = (((_2059 * 0.5f) + 0.5f) + (_2113 * _2103));
      _2123 = ((0.5f - (_2060 * 0.5f)) + (_2113 * _2105));
      _2124 = ((_2113 * _2106) + _2061);
      _2125 = _1963;
      _2126 = saturate(((_116 * 0.01f) * (1.0f - saturate(dot(float3(_104, _105, _106), float3((-0.0f - (_153 * _157)), (-0.0f - (_154 * _157)), (-0.0f - (_155 * _157))))))) + 0.01f);
      _2127 = 0;
      _2128 = 0;
      _2129 = 0.0f;
      _2130 = 0.0f;
      int __loop_exit_2121 = -1;
      while(true) {
        _2139 = __3__36__0__0__g_depthStencil.Load(int3(((int)(min(max(_2122, _2120), (1.0f - _2120)) * _829)), ((int)(_2123 * _830)), 0));
        _2141 = (uint)((uint)(_2139.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2144 = ((float)((uint)((uint)(_2139.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2145 = _2141 & 127;
        _2146 = (_2127 == 0);
        _2147 = select(_2146, 1.0f, _2126);
        _2149 = _nearFarProj.x;
        _2151 = _2149 / max(1e-07f, _2144);
        _2154 = _2151 - (_2149 / max(1e-07f, _2124));
        _2158 = (abs((_2124 + _2100) - _2144) < _2100);
        _2159 = (int)(uint)(_2158);
        if (_2158) {
          bool __defer_2160_2196 = false;
          if (or((_2145 == 7), or((_2145 == 52), or(((_2141 & 126) == 66), or(((uint)((int)(_2145) + (int)(-5)) < (uint)2), or((_2145 == 107), or((_2145 == 26), or(((uint)((int)(_2145) + (int)(-27)) < (uint)2), or((_2145 == 106), or(((_2141 & 125) == 105), or((_2145 == 18), or((_2145 == 40), ((uint)((int)(_2145) + (int)(-19)) < (uint)2))))))))))))) {
            _2197 = true;
            __defer_2160_2196 = true;
          } else {
            if (and((_2145 != 67), ((uint)((int)(_2145) + (int)(-51)) < (uint)17))) {
              _2197 = (_2151 < 32.0f);
              __defer_2160_2196 = true;
            } else {
              _2204 = _2159;
            }
          }
          if (__defer_2160_2196) {
            _2204 = ((int)(uint)((int)(and((_2154 < 0.0f), (_2154 > select(_2197, -0.08f, -1.0f))))));
          }
        } else {
          _2204 = _2159;
        }
        if (!(_2204 == 0)) {
          if ((uint)_2145 > (uint)11) {
            if (!((uint)_2145 < (uint)16)) {
              if (!(_2145 == 17)) {
                if (!(_2145 == 16)) {
                  if (!or((_2145 == 18), or((_2145 == 107), ((uint)((int)(_2145) + (int)(-19)) < (uint)2)))) {
                    if (!(_2145 == 66)) {
                      if (!(_2145 == 40)) {
                        _2229 = 0.0f;
                      } else {
                        _2229 = 0.15f;
                      }
                    } else {
                      _2229 = 0.1f;
                    }
                  } else {
                    _2229 = 0.15f;
                  }
                } else {
                  _2229 = 0.1f;
                }
              } else {
                _2229 = 0.7f;
              }
            } else {
              _2229 = 0.9f;
            }
          } else {
            if (!(_2145 == 11)) {
              _2229 = 0.0f;
            } else {
              _2229 = 0.1f;
            }
          }
          _2231 = saturate(_2151 * 0.015625f);  // [sem: expr_sat]
          _2234 = (1.0f - _2231) + (_2231 * _2229);
          _2249 = _2145;
          // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
          // Description: Rewrites the contact-shadow accumulation so the occlusion term can be scaled
          //              without disturbing the base shadow it is added to. The vanilla expression is
          //              saturate(((saturate(1 - d*d*s) * (1 - base)) * fade) + base): d*d*s is the
          //              accumulated ray occlusion, (1 - base) limits the contribution to the light that is
          //              still unshadowed, and fade is an occluder thickness/penetration confidence ramp
          //              that discards hits whose depth delta is too large to be a real contact. The whole
          //              product is hoisted into a named value and multiplied by a quality-dependent gain so
          //              the ray-traced lane can deepen its own coarse contact term to match the finer
          //              sub-pixel detail composited later. At the Off value the tuning weight is 0, the gain
          //              is exactly 1.0, and the expression reduces to the vanilla one bit for bit.
          //              With the Micro Shadow Flicker Fix on, each hit is additionally weighted by its
          //              classification margin inside the thickness window divided by the sample's
          //              jitter-uncertainty band - the measured along-ray depth gradient per screen pixel
          //              times one texel of jitter envelope while jitter is live. A hit is trusted exactly in
          //              proportion to how far its classification sits from what one jitter step can
          //              overturn: stable flat content weighs 1, a texel that swaps surfaces between
          //              frames collapses in both frames, so sub-pixel alternation loses its amplitude
          //              instead of flipping the pixel's whole contact term. With the fix off the weight
          //              is exactly 1 and the expression is unchanged.
          float _rndxEvidenceW = 1.0f;
          if (MICRO_SHADOW_FLICKER_FIX != 0.f && !_2146) {
            float _rndxJitterPx = (length(_temporalAAJitter.xy - _temporalAAJitter.zw) > 0.0f) ? 1.0f : 0.0f;
            float _rndxStepPx = max(length(float2((_2126 * _2103) * _bufferSizeAndInvSize.x, (_2126 * _2105) * _bufferSizeAndInvSize.y)), 1.0f);
            float _rndxGradPerPx = abs(_2144 - _2129) / _rndxStepPx;
            float _rndxBand = _rndxGradPerPx * _rndxJitterPx;
            float _rndxMargin = _2100 - abs((_2124 + _2100) - _2144);
            _rndxEvidenceW = (_rndxBand > 0.0f) ? saturate(_rndxMargin / _rndxBand) : 1.0f;
          }
          float _rndxMicroFarAccum = (saturate(1.0f - ((_2234 * _2234) * _2229)) * (1.0f - _2130)) * saturate((-0.0f - _2154) / (_2125 * 0.0046548597f)) * _rndxEvidenceW;
          _2250 = saturate((_rndxMicroFarAccum * lerp(1.0f, CONTACT_SHADOW_RT_ACCUM_STRENGTH, CONTACT_SHADOW_RT_TUNING)) + _2130);
          // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
        } else {
          _2249 = _2128;
          _2250 = _2130;  // [sem: expr_sat]
        }
        if (and((_2145 != 0), (_2250 > 0.95f))) {
          __loop_exit_2121 = 0;
          break;
        } else {
          if ((uint)_2127 < (uint)((int)(_1751) + (int)(-1))) {
            _2274 = ((_2147 * _2103) + _2122);
            _2275 = ((_2147 * _2105) + _2123);
            _2276 = ((_2147 * _2106) + _2124);
            _2277 = (_2147 + _2125);
            _2278 = _2144;
          } else {
            _2274 = _2122;
            _2275 = _2123;
            _2276 = _2124;
            _2277 = _2125;
            _2278 = _2129;
          }
          _2279 = (int)(_2127) + (int)(1);
          if ((uint)_2279 < (uint)_1751) {
            _2122 = _2274;
            _2123 = _2275;
            _2124 = _2276;
            _2125 = _2277;
            _2126 = _2147;  // [sem: expr_sat]
            _2127 = _2279;
            _2128 = _2249;
            _2129 = _2278;
            _2130 = _2250;
            continue;
          } else {
            _2291 = 0.0f;
            _2292 = 0.0f;
            _2293 = -1.0f;
            _2294 = 0.0f;
            _2295 = _2249;
          }
        }
        __loop_exit_2121 = 1;
        break;
        break;
      }
      if (__loop_exit_2121 == 0) {
        if (!_2146) {
          _2282 = (saturate((_2129 - _2144) / (_2129 - _2124)) - min(_2125, _2147));
        } else {
          _2282 = 0.0f;
        }
        _2291 = ((_2282 * _2103) + _2122);
        _2292 = ((_2282 * _2105) + _2123);
        _2293 = ((_2282 * _2106) + _2124);
        _2294 = _2144;
        _2295 = _2145;
      }
      _2299 = (_2250 > 0.0f);
      bool __defer_2290_2310 = false;
      if (_2293 > 0.0f) {
        if (or(_2299, and(and((_2291 >= 0.0f), (_2291 <= 1.0f)), and((_2292 >= 0.0f), (_2292 <= 1.0f))))) {
          __defer_2290_2310 = true;
        } else {
          _2481 = 0.0f;
        }
      } else {
        if (_2299) {
          __defer_2290_2310 = true;
        } else {
          _2481 = 0.0f;
        }
      }
      if (__defer_2290_2310) {
        _2313 = (_2291 * 2.0f) + -1.0f;
        _2314 = 1.0f - (_2292 * 2.0f);
        _2316 = _invViewProjRelative[0].x;
        _2317 = _invViewProjRelative[1].x;
        _2318 = _invViewProjRelative[2].x;
        _2319 = _invViewProjRelative[3].x;
        _2321 = _invViewProjRelative[0].y;
        _2322 = _invViewProjRelative[1].y;
        _2323 = _invViewProjRelative[2].y;
        _2324 = _invViewProjRelative[3].y;
        _2326 = _invViewProjRelative[0].z;
        _2327 = _invViewProjRelative[1].z;
        _2328 = _invViewProjRelative[2].z;
        _2329 = _invViewProjRelative[3].z;
        _2331 = _invViewProjRelative[0].w;
        _2332 = _invViewProjRelative[1].w;
        _2333 = _invViewProjRelative[2].w;
        _2334 = _invViewProjRelative[3].w;
        _2350 = mad(_2329, _2293, mad(_2324, _2314, (_2319 * _2313))) + _2334;
        if (!(_2295 == 19)) {
          if (_2295 == 2) {
            if (!(_81 == 2)) {
              _2376 = 0.0f;
              _2378 = _2376;
            } else {
              _2378 = 20.0f;
            }
          } else {
            if (_2295 == 3) {
              _2376 = 0.0f;
              _2378 = _2376;
            } else {
              if (_2295 == 21) {
                if (!(_81 == 21)) {
                  _2376 = 0.0f;
                  _2378 = _2376;
                } else {
                  _2378 = 20.0f;
                }
              } else {
                _2367 = (_2295 == 22);
                if (!and((_81 == 22), _2367)) {
                  _2376 = select(_2367, 0.0f, 1.0f);
                  _2378 = _2376;
                } else {
                  _2378 = 20.0f;
                }
              }
            }
          }
        } else {
          _2376 = 1.0f;
          _2378 = _2376;
        }
        if (and(_559, (_2250 == 1.0f))) {
          _2402 = saturate(((((_1773 * 0.9375f) - max(0.0f, dot(float3(_1742, _1746, _1750), float3((((mad(_2326, _2293, mad(_2321, _2314, (_2316 * _2313))) + _2331) / _2350) - _1975), (((mad(_2327, _2293, mad(_2322, _2314, (_2317 * _2313))) + _2332) / _2350) - _1976), (((mad(_2328, _2293, mad(_2323, _2314, (_2318 * _2313))) + _2333) / _2350) - _1977))))) * ((_116 * 0.015625f) + 1.5f)) / _1773) * 0.9375f);
        } else {
          _2402 = _2250;  // [sem: expr_sat]
        }
        _2403 = _2402 * saturate(exp2(min(0.0f, (((_116 * 0.016f) + 0.4f) + (_2378 * ((_2149 / max(1e-07f, _2294)) - (_2149 / max(1e-07f, _2293)))))) * 1.442695f));
        _2404 = _2295 & -2;
        bool __defer_2401_2414 = false;
        if (!(_2404 == 6)) {
          bool __defer_2406_2416 = false;
          if ((((_81 == 33) && (_2295 == 33)) || (!(_81 == 33) && (and((_81 == 53), (_2295 == 53)))))) {
            __defer_2401_2414 = true;
          } else {
            __defer_2406_2416 = true;
          }
          if (__defer_2406_2416) {
            bool __defer_2416_2470 = false;
            if (!(or((_2295 == 52), (_2404 == 66))) || ((or((_2295 == 52), (_2404 == 66))) && (!(or((_1635 == 66), (_81 == 52)))))) {
              __defer_2416_2470 = true;
            } else {
              _2426 = _bufferSizeAndInvSize.x;
              _2427 = _bufferSizeAndInvSize.y;
              _2433 = __3__36__0__0__g_baseColor.Load(int3(((int)(_2426 * _2291)), ((int)(_2427 * _2292)), 0));  // [sem: _3__36__0__0__g_baseColor_load]
              _2439 = ((float)((uint)((uint)(((uint)((uint)(_2433.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2442 = ((float)((uint)((uint)(_2433.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2446 = ((float)((uint)((uint)(((uint)((uint)(_2433.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2447 = _2439 * _2439;
              _2448 = _2442 * _2442;
              _2449 = _2446 * _2446;
              _2481 = (saturate(1.0f - (dot(float3((((_2447 * 0.61312f) + (_2448 * 0.33951f)) + (_2449 * 0.04737f)), (((_2447 * 0.0702f) + (_2448 * 0.91636f)) + (_2449 * 0.01345f)), (((_2447 * 0.02062f) + (_2448 * 0.10958f)) + (_2449 * 0.8698f))), float3(0.212671f, 0.71516f, 0.072169f)) * 0.875f)) * _2403);
            }
            if (__defer_2416_2470) {
              if (!_171) {
                if ((uint)((int)((uint)((uint)(_2295)) + (uint)(-51))) < (uint)17) {
                  _2478 = saturate(_116 * 0.03125f);  // [sem: expr_sat]
                } else {
                  _2478 = 1.0f;  // [sem: expr_sat]
                }
                _2481 = (_2478 * _2403);
              } else {
                _2481 = _2403;
              }
            }
          }
        } else {
          __defer_2401_2414 = true;
        }
        if (__defer_2401_2414) {
          _2481 = (_2403 * 0.01f);
        }
      }
      _2485 = saturate(1.0f - _2481);  // [sem: expr_sat]
    } else {
      _2485 = 1.0f;  // [sem: expr_sat]
    }
    // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
    // Description: The native contact-shadow march is a short ray with very few steps, so it misses
    //              sub-pixel and small-scale occluders and leaves surface detail such as ground litter,
    //              pebbles, cloth folds and foliage sitting on the ground without any contact darkening.
    //              The pre-helper value is captured first so a later block can weigh the helper result
    //              against the unaided one. The shared depth-bias micro detail shadow helper re-marches
    //              the depth buffer with a continuous thickness window instead of a binary hit test and
    //              returns a darkened contact value; it returns its input unchanged when Contact Micro
    //              Shadows is Off, so the vanilla shadow value is preserved.
    //              The stencil argument is the masked material id (raw depth byte & 127), matching
    //              the other variants and the mask the helper applies to the ids it samples. The raw
    //              byte carries flag bits above the id, so passing it unmasked made the helper's
    //              excluded-material list silently miss any pixel with a flag bit set.
    //              The whole region is gated
    //              on the same native shadow-evaluation condition that seeds the ray carriers: when
    //              that gate is skipped the carriers were never given real values, and the native
    //              composite below takes min(gateValue, contactValue). On that edge the native else-branch
    //              sets contactValue to exactly 1.0 and gateValue is <= 0, so the min returns the gate value
    //              and the helper result could not affect the output there. The same holds if gateValue is
    //              NaN: the native if/else still yields 1.0 and the min resolves to the non-NaN operand, so
    //              gating actually restores vanilla for that pixel, where the un-gated form would have
    //              marched with unseeded carriers and could have returned less than 1.0. The gate makes the
    //              skip explicit instead of marching with unseeded carriers.
    if (_1625 > 0.0f) {
      float _rndxMicroBaseContact = _2485;
      _2485 = ApplyContactMicroDetailShadowPrevious(
          _2485,
          float2(_61, _62),
          _116,
          _81,
          float3(_rndxMicroDirX, _rndxMicroDirY, _rndxMicroDirZ),
          float3(_rndxMicroWorldPosX, _rndxMicroWorldPosY, _rndxMicroWorldPosZ),
          (MICRO_SHADOW_LAB_PREVIOUS != 0.f ? CONTACT_MICRO_DETAIL_STRENGTH_RT : 0.f),
          (CONTACT_SHADOW_IS_FULL ? CONTACT_MICRO_FADE_SLOPE_RT_FULL : -0.025f),
          (CONTACT_SHADOW_IS_FULL ? CONTACT_MICRO_FADE_OFFSET_RT_FULL : 3.0f),
          CONTACT_MICRO_RANGE_NEAR_RT,
          CONTACT_MICRO_RANGE_FAR_RT,
          CONTACT_MICRO_THICKNESS_MULTIPLIER_RT,
          CONTACT_MICRO_OCCLUSION_SCALE_RT,
          CONTACT_MICRO_SELF_REJECT_PIXELS_RT,
          CONTACT_MICRO_SELF_FADE_PIXELS_RT,
          CONTACT_MICRO_FOLIAGE_THICKNESS_BOOST_RT,
          CONTACT_MICRO_FOLIAGE_OCCLUSION_BOOST_RT);
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Final compositing step for the ray-traced contact lane. Both the unaided native
      //              contact value and the micro-detail-assisted value are deepened by the same
      //              quality-dependent final-strength gain, applied in occlusion space (1 - value) so the
      //              fully lit case stays fully lit. The two are then blended by distance to the frame
      //              border: the micro detail helper marches in screen space, so near the edges its ray
      //              walks out of the depth buffer, loses occluders and would otherwise leave an abrupt
      //              brightness seam, so the border falls back to the unaided value. The whole block is
      //              gated on the ray-traced tuning weight, which is 0 when Contact Micro Shadows is Off,
      //              leaving the vanilla value untouched.
      if (CONTACT_SHADOW_RT_TUNING > 0.f) {
        float _rndxMicroWithHelper = _2485;
        float _rndxMicroBaseBoosted = _rndxMicroBaseContact;
        float _rndxMicroHelperBoosted = _rndxMicroWithHelper;
        if (_rndxMicroBaseBoosted < 1.0f) {
          _rndxMicroBaseBoosted = saturate(1.0f - ((1.0f - _rndxMicroBaseBoosted) * lerp(1.0f, CONTACT_SHADOW_RT_FINAL_STRENGTH, CONTACT_SHADOW_RT_TUNING)));
        }
        if (_rndxMicroHelperBoosted < 1.0f) {
          _rndxMicroHelperBoosted = saturate(1.0f - ((1.0f - _rndxMicroHelperBoosted) * lerp(1.0f, CONTACT_SHADOW_RT_FINAL_STRENGTH, CONTACT_SHADOW_RT_TUNING)));
        }
        if (CONTACT_SHADOW_DETAIL_PATH == 1.f && _rndxMicroHelperBoosted < _rndxMicroBaseBoosted) {
          float2 _rndxMicroScreenUV = float2((_61 + 0.5f) * _bufferSizeAndInvSize.z,
                                             (_62 + 0.5f) * _bufferSizeAndInvSize.w);
          float2 _rndxMicroEdgeDist = min(_rndxMicroScreenUV, 1.0f - _rndxMicroScreenUV);
          float _rndxMicroEdgeFade = saturate(min(_rndxMicroEdgeDist.x, _rndxMicroEdgeDist.y) * 10.0f);
          _2485 = lerp(_rndxMicroBaseBoosted, _rndxMicroHelperBoosted, _rndxMicroEdgeFade);
        } else {
          _2485 = _rndxMicroHelperBoosted;
        }
      }
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
    // RenoDX: >>> [Patch: ContactMicroShadowsLab]
    // Description: The previous code above runs when it is selected; otherwise its tuning is off
    //              and the rebuilt helper adds its shadow here, per colour channel.
    float3 _labMicro = _2485;
    if (MICRO_SHADOW_LAB_PREVIOUS == 0.f && _1625 > 0.0f) {
      float4 _labColor = ApplyContactMicroDetailShadowColor(_2485, _1625, float2(_61, _62), _116, _81);
      _labMicro = _labColor.rgb;
      _2485 = _labColor.a;
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsLab]
    _2486 = min(_1625, _2485);
    _2503 = float(saturate((half)(half(min(_1625, _labMicro.r) * float(_1601)))));
    _2504 = float(saturate((half)(half(min(_1625, _labMicro.g) * float(_1602)))));
    _2505 = float(saturate((half)(half(min(_1625, _labMicro.b) * float(_1603)))));
    _2506 = saturate((1.0f - _555) + (exp2(log2(saturate(select(_171, (_1610 + 0.98f), _1610))) * 0.45454544f) * _555));  // [sem: expr_sat]
  }
  __3__38__0__1__g_shadowColorResultUAV[int2(_59, _60)] = float4((half)(half(_2503)), (half)(half(_2504)), (half)(half(_2505)), (half)(half(_2506)));
}
