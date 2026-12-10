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
  float _1600;
  float _1601;
  bool _1602;
  half _1603;
  half _1604;
  half _1605;
  half _1614;
  half _1615;
  half _1616;
  float _1617;
  float _1618;
  float _1619;
  float _1857;
  float _1858;
  bool _1859;
  half _1860;
  half _1861;
  half _1862;
  half _1871;
  half _1872;
  half _1873;
  float _1874;
  float _1875;
  float _1876;
  half _1914;
  half _1915;
  half _1916;
  float _1936;
  float _1937;
  int _1938;
  float _2039;
  float _2175;
  float _2176;
  half _2177;
  half _2178;
  half _2179;
  float _2231;
  float _2232;
  float _2233;
  float _2333;
  float _2349;
  int _2521;
  float _2527;
  float _2539;
  float _2548;
  float _2549;
  float _2550;
  float _2698;
  float _2699;
  float _2700;
  float _2701;
  float _2702;
  int _2703;
  int _2704;
  float _2705;
  float _2706;
  bool _2773;
  int _2780;
  float _2805;
  int _2825;
  float _2826;
  float _2850;
  float _2851;
  float _2852;
  float _2853;
  float _2854;
  float _2858;
  float _2867;
  float _2868;
  float _2869;
  float _2870;
  int _2871;
  float _2952;
  float _2954;
  float _2978;
  float _3054;
  float _3057;
  float _3061;
  float _3079;
  float _3080;
  float _3081;
  float _3082;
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
  uint _1364;
  int _1366;
  float2 _1375;
  float _1382;
  float _1383;
  float _1386;
  float _1387;
  float _1388;
  float _1389;
  int _1392;
  int _1393;
  uint _1394;
  uint _1395;
  float4 _1401;
  float4 _1403;
  float4 _1405;
  float4 _1407;
  half4 _1410;
  float _1418;
  float _1420;
  float _1434;
  float _1436;
  float _1446;
  float _1447;
  int _1476;
  float4 _1478;
  float _1479;
  float _1480;
  float _1481;
  float4 _1483;
  float _1484;
  float _1485;
  float _1486;
  float4 _1488;
  float _1489;
  float _1490;
  float _1491;
  float4 _1493;
  float _1494;
  float _1495;
  float _1496;
  float _1498;
  float _1500;
  float _1502;
  float _1504;
  float _1506;
  float _1508;
  float _1509;
  float _1527;
  float _1529;
  float _1531;
  float _1549;
  float _1551;
  float _1553;
  float _1571;
  float _1573;
  float _1575;
  uint _1621;
  int _1623;
  float2 _1632;
  float _1639;
  float _1640;
  float _1643;
  float _1644;
  float _1645;
  float _1646;
  int _1649;
  int _1650;
  uint _1651;
  uint _1652;
  float4 _1658;
  float4 _1660;
  float4 _1662;
  float4 _1664;
  half4 _1667;
  float _1675;
  float _1677;
  float _1691;
  float _1693;
  float _1703;
  float _1704;
  int _1733;
  float4 _1735;
  float _1736;
  float _1737;
  float _1738;
  float4 _1740;
  float _1741;
  float _1742;
  float _1743;
  float4 _1745;
  float _1746;
  float _1747;
  float _1748;
  float4 _1750;
  float _1751;
  float _1752;
  float _1753;
  float _1755;
  float _1757;
  float _1759;
  float _1761;
  float _1763;
  float _1765;
  float _1766;
  float _1784;
  float _1786;
  float _1788;
  float _1806;
  float _1808;
  float _1810;
  float _1828;
  float _1830;
  float _1832;
  float _1878;
  float _1888;
  half _1892;
  half _1893;
  half _1894;
  float _1897;
  float _1898;
  float _1899;
  float _1900;
  float2 _1919;
  float _1924;
  float _1926;
  float _1927;
  float _1947;
  float _1948;
  float _1949;
  float _1950;
  float _1963;
  float _1964;
  float _1966;
  float _1967;
  float _1970;
  float _1971;
  float _1972;
  float _1973;
  float _1975;
  float _1976;
  float _1977;
  float _1978;
  float _1980;
  float _1981;
  float _1982;
  float _1983;
  float _1985;
  float _1986;
  float _1987;
  float _1988;
  float _2004;
  float _2008;
  float _2009;
  float _2010;
  float _2016;
  float _2018;
  float _2019;
  float _2041;
  float _2042;
  int _2043;
  float _2047;
  float _2048;
  float _2049;
  float _2050;
  float _2051;
  float _2052;
  float _2053;
  float _2054;
  float _2056;
  float _2060;
  float _2061;
  float _2062;
  float _2069;
  uint _2076;
  int _2078;
  float2 _2087;
  float _2094;
  float _2095;
  uint _2107;
  int _2109;
  float2 _2118;
  float _2125;
  float _2126;
  uint _2138;
  int _2140;
  float2 _2149;
  float _2156;
  float _2157;
  float _2168;
  float _2169;
  bool _2180;
  float _2182;
  float _2186;
  float _2198;
  float _2201;
  int _2211;
  bool _2212;
  bool _2213;
  bool _2214;
  float _2215;
  float _2218;
  float _2222;
  float _2225;
  float _2226;
  float _2228;
  float _2229;
  int _2234;
  int _2238;
  uint _2244;
  int _2249;
  int _2254;
  int _2256;
  float _2257;
  float _2268;
  float _2269;
  float _2274;
  float _2289;
  float _2290;
  float _2294;
  float _2297;
  float _2300;
  float _2301;
  float _2303;
  float _2306;
  float _2307;
  float _2308;
  float _2309;
  float _2318;
  float _2322;
  float _2326;
  int _2327;
  float _2339;
  float _2361;
  bool _2362;
  float _2366;
  float _2377;
  uint _2388;
  uint _2396;
  uint _2404;
  uint _2412;
  uint _2420;
  uint _2428;
  uint _2436;
  uint _2444;
  uint _2452;
  uint _2460;
  uint _2468;
  uint _2476;
  uint _2484;
  uint _2492;
  uint _2500;
  uint _2508;
  float _2543;
  float _2551;
  float _2552;
  float _2553;
  float _2555;
  float _2557;
  float _2559;
  float _2561;
  float _2565;
  float _2568;
  float _2572;
  float _2576;
  float _2578;
  float _2579;
  float _2580;
  float _2581;
  float _2583;
  float _2584;
  float _2585;
  float _2586;
  float _2588;
  float _2589;
  float _2590;
  float _2591;
  float _2593;
  float _2594;
  float _2595;
  float _2596;
  float _2608;
  float _2612;
  float _2616;
  float _2617;
  float _2618;
  float _2634;
  float _2635;
  float _2636;
  float _2637;
  float _2641;
  float _2642;
  float _2645;
  float _2656;
  float _2657;
  float _2663;
  float _2664;
  float _2676;
  float _2677;
  float _2679;
  float _2681;
  float _2682;
  float _2689;
  float _2696;
  uint _2715;
  int _2717;
  float _2720;
  int _2721;
  bool _2722;
  float _2723;
  float _2725;
  float _2727;
  float _2730;
  bool _2734;
  int _2735;
  float _2807;
  float _2810;
  int _2855;
  bool _2875;
  float _2889;
  float _2890;
  float _2892;
  float _2893;
  float _2894;
  float _2895;
  float _2897;
  float _2898;
  float _2899;
  float _2900;
  float _2902;
  float _2903;
  float _2904;
  float _2905;
  float _2907;
  float _2908;
  float _2909;
  float _2910;
  float _2926;
  bool _2943;
  float _2979;
  int _2980;
  float _3002;
  float _3003;
  uint4 _3009;
  float _3015;
  float _3018;
  float _3022;
  float _3023;
  float _3024;
  float _3025;
  float _3062;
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
    _3079 = _111;
    _3080 = _111;
    _3081 = _111;
    _3082 = _111;  // [sem: expr_sat]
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
    _834 = (uint)((uint)(_168)) << 2;
    _835 = (uint)((uint)(_834)) + (uint)(51);
    _837 = (uint)((uint)(_835)) >> 5;
    _847 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_837)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_837)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_835 & 31), 0));
    [branch]
    if (_714) {
      _2047 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
      _2048 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
      _2049 = _27[min((uint)(_828), 1u)];
      _2050 = _28[min((uint)(_828), 1u)];
      _2051 = _29[min((uint)(_828), 1u)];
      _2052 = _2047 * 2.0f;
      _2053 = _2048 * 2.0f;
      _2054 = _2047 * 4.0f;
      _2056 = _2048 * 4.0f;
      _2060 = ((_2054 * _847.x) - _2052) + _2049;
      _2061 = ((_2056 * _847.y) - _2053) + _2050;
      _2062 = (float)((uint)((uint)(_828)));
      _2069 = _2051 - _826;
      _2076 = (uint)((uint)((int)(_834) | (int)(1))) + (uint)(51);
      _2078 = (uint)((uint)(_2076)) >> 5;
      _2087 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_2078)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_2078)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_2076 & 28), 0));
      _2094 = ((_2087.x * _2054) - _2052) + _2049;
      _2095 = ((_2087.y * _2056) - _2053) + _2050;
      _2107 = (uint)((uint)((int)(_834) | (int)(2))) + (uint)(51);
      _2109 = (uint)((uint)(_2107)) >> 5;
      _2118 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_2109)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_2109)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_2107 & 29), 0));
      _2125 = ((_2118.x * _2054) - _2052) + _2049;
      _2126 = ((_2118.y * _2056) - _2053) + _2050;
      _2138 = (uint)((uint)((int)(_834) | (int)(3))) + (uint)(51);
      _2140 = (uint)((uint)(_2138)) >> 5;
      _2149 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_2140)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_2140)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_2138 & 30), 0));
      _2156 = ((_2149.x * _2054) - _2052) + _2049;
      _2157 = ((_2149.y * _2056) - _2053) + _2050;
      _2168 = (((saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_2094, _2095, _2062), _2069)).x)) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_2060, _2061, _2062), _2069)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_2125, _2126, _2062), _2069)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_2156, _2157, _2062), _2069)).x))) * 0.25f;
      _2169 = (((max(0.0f, (_2051 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2094, _2095, _2062), 0.0f))).x))) + max(0.0f, (_2051 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2060, _2061, _2062), 0.0f))).x)))) + max(0.0f, (_2051 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2125, _2126, _2062), 0.0f))).x)))) + max(0.0f, (_2051 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_2156, _2157, _2062), 0.0f))).x)))) * 0.25f;
      _2175 = saturate(_2168 * _2168);  // [sem: expr_sat]
      _2176 = saturate(_2169 * _2169);  // [sem: expr_sat]
      _2177 = 1.0h;
      _2178 = 1.0h;
      _2179 = 1.0h;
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
      _1118 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1109)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1109)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_1107 & 28), 0));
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
      _1364 = (uint)((uint)((int)(_834) | (int)(2))) + (uint)(51);
      _1366 = (uint)((uint)(_1364)) >> 5;
      _1375 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1366)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1366)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_1364 & 29), 0));
      _1382 = ((_1375.x * _864) - _862) + _854;
      _1383 = ((_1375.y * _866) - _863) + _855;
      _1386 = (_1382 * _851) + -0.5f;
      _1387 = (_1383 * _572) + -0.5f;
      _1388 = frac(_1386);
      _1389 = frac(_1387);
      _1392 = (int)(floor(_1386));
      _1393 = (int)(floor(_1387));
      _1394 = (uint)((uint)(_1392)) + (uint)(1);
      _1395 = (uint)((uint)(_1393)) + (uint)(1);
      if (!or(((uint)_1392 > (uint)_886), ((uint)_1393 > (uint)_887))) {
        _1401 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1392, _1393, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1403 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1394, _1393, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1405 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1392, _1395, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1407 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1394, _1395, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1410 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_1392, _1393, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _1418 = max(0.0f, (_856 - _1401.x));
        _1420 = max(0.0f, (_856 - _1405.x));
        _1434 = saturate(exp2((_1401.x - _856) * 432808.5f));  // [sem: expr_sat]
        _1436 = saturate(exp2((_1405.x - _856) * 432808.5f));  // [sem: expr_sat]
        _1446 = ((saturate(exp2((_1403.x - _856) * 432808.5f)) - _1434) * _1388) + _1434;
        _1447 = ((max(0.0f, (_856 - _1403.x)) - _1418) * _1388) + _1418;
        _1476 = (int)(_828) << 2;
        _1478 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1476) + (int)(58)))];
        _1479 = _1478.x;
        _1480 = _1478.y;
        _1481 = _1478.z;
        _1483 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1476) + (int)(59)))];
        _1484 = _1483.x;
        _1485 = _1483.y;
        _1486 = _1483.z;
        _1488 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1476) + (int)(60)))];
        _1489 = _1488.x;
        _1490 = _1488.y;
        _1491 = _1488.z;
        _1493 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1476) + (int)(61)))];
        _1494 = _1493.x;
        _1495 = _1493.y;
        _1496 = _1493.z;
        _1498 = mad(_1484, _1383, (_1479 * _1382));
        _1500 = mad(_1489, _1401.x, _1498) + _1494;
        _1502 = mad(_1485, _1383, (_1480 * _1382));
        _1504 = mad(_1490, _1401.x, _1502) + _1495;
        _1506 = mad(_1486, _1383, (_1481 * _1382));
        _1508 = mad(_1491, _1401.x, _1506) + _1496;
        _1509 = -4.0f - _873;
        _1527 = mad(_1489, _1403.x, _1498) + _1494;
        _1529 = mad(_1490, _1403.x, _1502) + _1495;
        _1531 = mad(_1491, _1403.x, _1506) + _1496;
        _1549 = mad(_1489, _1405.x, _1498) + _1494;
        _1551 = mad(_1490, _1405.x, _1502) + _1495;
        _1553 = mad(_1491, _1405.x, _1506) + _1496;
        _1571 = mad(_1489, _1407.x, _1498) + _1494;
        _1573 = mad(_1490, _1407.x, _1502) + _1495;
        _1575 = mad(_1491, _1407.x, _1506) + _1496;
        _1600 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1392, _1393, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1500 + _1509), (_1509 - _1500)) * 0.25f), (max((_1504 + _1509), (_1509 - _1504)) * 0.25f)), (max((_1508 + _1509), (_1509 - _1508)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1394, _1393, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1527 + _1509), (_1509 - _1527)) * 0.25f), (max((_1529 + _1509), (_1509 - _1529)) * 0.25f)), (max((_1531 + _1509), (_1509 - _1531)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1392, _1395, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1549 + _1509), (_1509 - _1549)) * 0.25f), (max((_1551 + _1509), (_1509 - _1551)) * 0.25f)), (max((_1553 + _1509), (_1509 - _1553)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1394, _1395, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1571 + _1509), (_1509 - _1571)) * 0.25f), (max((_1573 + _1509), (_1509 - _1573)) * 0.25f)), (max((_1575 + _1509), (_1509 - _1575)) * 0.25f)))))) * ((_1446 + -1.0f) + (((_1436 - _1446) + ((saturate(exp2((_1407.x - _856) * 432808.5f)) - _1436) * _1388)) * _1389))) + 1.0f);
        _1601 = ((((_1420 - _1447) + ((max(0.0f, (_856 - _1407.x)) - _1420) * _1388)) * _1389) + _1447);
        _1602 = false;
        _1603 = (half)(_1410.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1604 = (half)(_1410.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1605 = (half)(_1410.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _1600 = 1.0f;
        _1601 = 0.0f;
        _1602 = true;
        _1603 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1604 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1605 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_1602) {
        _1614 = ((half)(_1603 + _1357));
        _1615 = ((half)(_1604 + _1358));
        _1616 = ((half)(_1605 + _1359));
        _1617 = (_1600 + _1360);
        _1618 = (_1601 + _1361);
        _1619 = (_1362 + 1.0f);
      } else {
        _1614 = _1357;
        _1615 = _1358;
        _1616 = _1359;
        _1617 = _1360;
        _1618 = _1361;
        _1619 = _1362;
      }
      _1621 = (uint)((uint)((int)(_834) | (int)(3))) + (uint)(51);
      _1623 = (uint)((uint)(_1621)) >> 5;
      _1632 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1623)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1623)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_1621 & 30), 0));
      _1639 = ((_1632.x * _864) - _862) + _854;
      _1640 = ((_1632.y * _866) - _863) + _855;
      _1643 = (_1639 * _851) + -0.5f;
      _1644 = (_1640 * _572) + -0.5f;
      _1645 = frac(_1643);
      _1646 = frac(_1644);
      _1649 = (int)(floor(_1643));
      _1650 = (int)(floor(_1644));
      _1651 = (uint)((uint)(_1649)) + (uint)(1);
      _1652 = (uint)((uint)(_1650)) + (uint)(1);
      if (!or(((uint)_1649 > (uint)_886), ((uint)_1650 > (uint)_887))) {
        _1658 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1649, _1650, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1660 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1651, _1650, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1662 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1649, _1652, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1664 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1651, _1652, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1667 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_1649, _1650, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _1675 = max(0.0f, (_856 - _1658.x));
        _1677 = max(0.0f, (_856 - _1662.x));
        _1691 = saturate(exp2((_1658.x - _856) * 432808.5f));  // [sem: expr_sat]
        _1693 = saturate(exp2((_1662.x - _856) * 432808.5f));  // [sem: expr_sat]
        _1703 = ((saturate(exp2((_1660.x - _856) * 432808.5f)) - _1691) * _1645) + _1691;
        _1704 = ((max(0.0f, (_856 - _1660.x)) - _1675) * _1645) + _1675;
        _1733 = (int)(_828) << 2;
        _1735 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1733) + (int)(58)))];
        _1736 = _1735.x;
        _1737 = _1735.y;
        _1738 = _1735.z;
        _1740 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1733) + (int)(59)))];
        _1741 = _1740.x;
        _1742 = _1740.y;
        _1743 = _1740.z;
        _1745 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1733) + (int)(60)))];
        _1746 = _1745.x;
        _1747 = _1745.y;
        _1748 = _1745.z;
        _1750 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1733) + (int)(61)))];
        _1751 = _1750.x;
        _1752 = _1750.y;
        _1753 = _1750.z;
        _1755 = mad(_1741, _1640, (_1736 * _1639));
        _1757 = mad(_1746, _1658.x, _1755) + _1751;
        _1759 = mad(_1742, _1640, (_1737 * _1639));
        _1761 = mad(_1747, _1658.x, _1759) + _1752;
        _1763 = mad(_1743, _1640, (_1738 * _1639));
        _1765 = mad(_1748, _1658.x, _1763) + _1753;
        _1766 = -4.0f - _873;
        _1784 = mad(_1746, _1660.x, _1755) + _1751;
        _1786 = mad(_1747, _1660.x, _1759) + _1752;
        _1788 = mad(_1748, _1660.x, _1763) + _1753;
        _1806 = mad(_1746, _1662.x, _1755) + _1751;
        _1808 = mad(_1747, _1662.x, _1759) + _1752;
        _1810 = mad(_1748, _1662.x, _1763) + _1753;
        _1828 = mad(_1746, _1664.x, _1755) + _1751;
        _1830 = mad(_1747, _1664.x, _1759) + _1752;
        _1832 = mad(_1748, _1664.x, _1763) + _1753;
        _1857 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1649, _1650, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1757 + _1766), (_1766 - _1757)) * 0.25f), (max((_1761 + _1766), (_1766 - _1761)) * 0.25f)), (max((_1765 + _1766), (_1766 - _1765)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1651, _1650, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1784 + _1766), (_1766 - _1784)) * 0.25f), (max((_1786 + _1766), (_1766 - _1786)) * 0.25f)), (max((_1788 + _1766), (_1766 - _1788)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1649, _1652, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1806 + _1766), (_1766 - _1806)) * 0.25f), (max((_1808 + _1766), (_1766 - _1808)) * 0.25f)), (max((_1810 + _1766), (_1766 - _1810)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1651, _1652, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1828 + _1766), (_1766 - _1828)) * 0.25f), (max((_1830 + _1766), (_1766 - _1830)) * 0.25f)), (max((_1832 + _1766), (_1766 - _1832)) * 0.25f)))))) * ((_1703 + -1.0f) + (((_1693 - _1703) + ((saturate(exp2((_1664.x - _856) * 432808.5f)) - _1693) * _1645)) * _1646))) + 1.0f);
        _1858 = ((((_1677 - _1704) + ((max(0.0f, (_856 - _1664.x)) - _1677) * _1645)) * _1646) + _1704);
        _1859 = false;
        _1860 = (half)(_1667.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1861 = (half)(_1667.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1862 = (half)(_1667.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _1857 = 1.0f;
        _1858 = 0.0f;
        _1859 = true;
        _1860 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1861 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1862 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_1859) {
        _1871 = ((half)(_1860 + _1614));
        _1872 = ((half)(_1861 + _1615));
        _1873 = ((half)(_1862 + _1616));
        _1874 = (_1857 + _1617);
        _1875 = (_1858 + _1618);
        _1876 = (_1619 + 1.0f);
      } else {
        _1871 = _1614;
        _1872 = _1615;
        _1873 = _1616;
        _1874 = _1617;
        _1875 = _1618;
        _1876 = _1619;
      }
      _1878 = 1.0f / max(_1876, 1.0f);
      _1888 = max((_1876 + 1.0f), 1.0f);
      _1892 = half(float(_1871 + _1860) / _1888);
      _1893 = half(float(_1872 + _1861) / _1888);
      _1894 = half(float(_1873 + _1862) / _1888);
      if (_828 == 1) {
        _1897 = float(_1892);
        _1898 = float(_1893);
        _1899 = float(_1894);
        _1900 = -0.0f - _713;
        _1914 = (half)(half((_1897 + _713) + (_1897 * _1900)));
        _1915 = (half)(half((_1898 + _713) + (_1898 * _1900)));
        _1916 = (half)(half((_1899 + _713) + (_1899 * _1900)));
      } else {
        _1914 = _1892;
        _1915 = _1893;
        _1916 = _1894;
      }
      _1919 = __3__36__0__0__g_raytracedShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_68, _69), 0.0f);  // [sem: _3__36__0__0__g_raytracedShadow_sampleLod]
      _1924 = _116 * 0.05f;
      _1926 = 1.0f / _829;
      _1927 = 1.0f / _830;
      _1936 = _1919.x;
      _1937 = 1.0f;
      _1938 = 0;
      while(true) {
        _1947 = (float)((int)(_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1938)) * (uint)(2))))), 15u)]));
        _1948 = (float)((int)(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1938)) * (uint)(2))))), 15u)]));
        _1949 = _1947 + _61;
        _1950 = _1948 + _62;
        _1963 = ((_1926 * 2.0f) * _1949) + -1.0f;
        _1964 = 1.0f - ((_1927 * 2.0f) * _1950);
        _1966 = _nearFarProj.x;
        _1967 = max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthStencil.Load(int3(((int)(_1949)), ((int)(_1950)), 0)))).x) & 16777215)))) * 5.960465e-08f));
        _1970 = _invViewProjRelative[0].x;
        _1971 = _invViewProjRelative[1].x;
        _1972 = _invViewProjRelative[2].x;
        _1973 = _invViewProjRelative[3].x;
        _1975 = _invViewProjRelative[0].y;
        _1976 = _invViewProjRelative[1].y;
        _1977 = _invViewProjRelative[2].y;
        _1978 = _invViewProjRelative[3].y;
        _1980 = _invViewProjRelative[0].z;
        _1981 = _invViewProjRelative[1].z;
        _1982 = _invViewProjRelative[2].z;
        _1983 = _invViewProjRelative[3].z;
        _1985 = _invViewProjRelative[0].w;
        _1986 = _invViewProjRelative[1].w;
        _1987 = _invViewProjRelative[2].w;
        _1988 = _invViewProjRelative[3].w;
        _2004 = mad(_1983, _1967, mad(_1978, _1964, (_1973 * _1963))) + _1988;
        _2008 = ((mad(_1980, _1967, mad(_1975, _1964, (_1970 * _1963))) + _1985) / _2004) - _153;
        _2009 = ((mad(_1981, _1967, mad(_1976, _1964, (_1971 * _1963))) + _1986) / _2004) - _154;
        _2010 = ((mad(_1982, _1967, mad(_1977, _1964, (_1972 * _1963))) + _1987) / _2004) - _155;
        _2016 = sqrt(((_2009 * _2009) + (_2008 * _2008)) + (_2010 * _2010));
        _2018 = abs((_1966 / _1967) - _116);
        _2019 = _2018 * _2018;
        if (!(_2019 > (_1924 * _1924))) {
          _2039 = (exp2((-1.442695f / ((_116 * 0.02f) + 0.25f)) * ((_2019 * 20.0f) + ((_2016 * _2016) * 0.02f))) * max(0.02f, _1919.y));
        } else {
          _2039 = 0.0f;
        }
        _2041 = (_2039 * (((float2)(__3__36__0__0__g_raytracedShadow.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((_1947 * _1926) + _68), ((_1948 * _1927) + _69)), 0.0f))).x)) + _1936;
        _2042 = _2039 + _1937;
        _2043 = (int)(_1938) + (int)(1);
        if (!(_2043 == 8)) {
          _1936 = _2041;
          _1937 = _2042;
          _1938 = _2043;
          continue;
        }
        break;
        break;
      }
      _2175 = min(_555, min((_1878 * _1874), ((1.0f / max(1e-06f, _2042)) * _2041)));  // [sem: expr_sat]
      _2176 = (_1878 * _1875);  // [sem: expr_sat]
      _2177 = _1914;
      _2178 = _1915;
      _2179 = _1916;
    }
    _2180 = (_827 != 0);
    _2182 = min(_555, select(_2180, _2175, 1.0f));
    _2186 = select((_711 != 0), select(_2180, (_2176 * 400.0f), 4e+06f), 1.0f);
    _2198 = _shadowAOParams.x;
    _2201 = (_2182 - (_2198 * _2182)) + _2198;
    [branch]
    if (_2201 > 0.0f) {
      _2211 = _77 & 126;
      _2212 = (_2211 == 64);
      _2213 = (_81 == 66);
      _2214 = or(_2212, _2213);
      _2215 = select(_2214, 2.0f, 4.0f);
      _2218 = _sunDirection.y;
      bool __branch_chain_2210;
      if (_2218 > 0.0f) {
        __branch_chain_2210 = true;
      } else {
        _2222 = _moonDirection.y;
        if (_2218 > _2222) {
          __branch_chain_2210 = true;
        } else {
          __branch_chain_2210 = false;
        }
      }
      if (__branch_chain_2210) {
        _2225 = _sunDirection.x;
        _2226 = _sunDirection.z;
        _2231 = _2225;
        _2232 = _2218;
        _2233 = _2226;
      } else {
        _2228 = _moonDirection.x;
        _2229 = _moonDirection.z;
        _2231 = _2228;
        _2232 = _2222;
        _2233 = _2229;
      }
      _2234 = _59 & 3;
      _2238 = _60 & 3;
      _2244 = (uint)((uint)((uint)(_168)) * (uint)(1551)) + (uint)((uint)((int)(((int)((int)((int)(_2238) << 1) | (int)(_2238)) << 1) & 10) | (int)(((int)((int)(_2234) << 1) | (int)(_2234)) & 5)));
      _2249 = (int)(((int)((uint)((uint)(_2244)) << 2)) & -858993460) | (int)(((uint)((uint)(_2244)) >> 2) & 858993459);
      _2254 = (int)(((int)((uint)((uint)(_2249)) << 1)) & 10) | (int)(((uint)((uint)(_2249)) >> 1) & 21);
      _2256 = _frameNumber.x;
      _2257 = (float)((uint)((uint)(_2256)));
      _2268 = (frac(((_2257 * 92.0f) + _61) * 0.0078125f) * 128.0f) + -64.34062f;
      _2269 = (frac(((_2257 * 71.0f) + _62) * 0.0078125f) * 128.0f) + -72.46562f;
      _2274 = frac(dot(float3((_2268 * _2268), (_2269 * _2269), (_2269 * _2268)), float3(20.390625f, 60.703125f, 2.4281209f)));
      _2289 = _shadowAOParams.z;
      _2290 = frac((((float)((uint)((uint)(((int)((uint)(_2274 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_2254)))) * 0.03125f)) * 6.2831855f;
      _2294 = (((1.0f - _2289) * 2.3283064e-10f) * ((float)((uint)((uint)(reversebits(_2254) ^ ((int)((uint)(_2274 * 2.8747837e+08f)))))))) + _2289;
      _2297 = sqrt(1.0f - (_2294 * _2294));
      _2300 = cos(_2290) * _2297;
      _2301 = sin(_2290) * _2297;
      _2303 = select((_2233 >= 0.0f), 1.0f, -1.0f);
      _2306 = -0.0f - (1.0f / (_2303 + _2233));
      _2307 = _2232 * _2306;
      _2308 = _2307 * _2231;
      _2309 = _2303 * _2231;
      _2318 = mad(_2294, _2231, mad(_2301, _2308, ((((_2309 * _2231) * _2306) + 1.0f) * _2300)));
      _2322 = mad(_2294, _2232, mad(_2301, (_2303 + (_2307 * _2232)), ((_2300 * _2303) * _2308)));
      _2326 = mad(_2294, _2233, mad(_2301, (-0.0f - _2232), (-0.0f - (_2309 * _2300))));
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla contact-shadow ray direction is the sun/moon direction rotated onto a
      //              randomly sampled cone that changes every frame, which the shadow denoiser is expected
      //              to resolve. Contact Micro Shadows adds extra sub-pixel occlusion on top of this march,
      //              and the per-frame cone wobble makes that added detail crawl and shimmer between frames.
      //              While any Contact Micro Shadows quality level is active this substitutes the unrotated
      //              light direction so the added detail is temporally stable; with the feature Off the
      //              vanilla jittered direction is left untouched.
      if (CONTACT_SHADOW_STABLE_DIRECTION == 1.f) {
        _2318 = _2231;
        _2322 = _2232;
        _2326 = _2233;
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _2327 = select(_2212, 10, 6);
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla screen-space contact-shadow ray takes only 6 or 10 march steps depending
      //              on the material class, which undersamples thin and small occluders and leaves gaps in
      //              the contact darkening. While a Contact Micro Shadows quality level is active this
      //              raises the step count toward the quality-dependent ray-traced-lane target; at the Off
      //              value the tuning weight is 0 and the vanilla step count is used unchanged.
      if (CONTACT_SHADOW_RT_TUNING > 0.f) {
        _2327 = (int)(lerp(float(_2327), CONTACT_SHADOW_RT_MARCH_SAMPLES, CONTACT_SHADOW_RT_TUNING) + 0.5f);
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_171) {
        _2333 = min(0.5f, ((_116 * 0.0025f) + 0.25f));
      } else {
        _2333 = 1.0f;
      }
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Sets how far along the light direction the contact shadow is allowed to march.
      //              Vanilla caps this path at a 0.01 world-space reach, which is too short to pick up
      //              contact occlusion from anything larger than immediate sub-pixel detail. The lerp
      //              extends the reach toward the quality-dependent ray-traced-lane target; at the Off
      //              value the tuning weight is 0 and the lerp returns the vanilla 0.01 exactly.
      _2339 = ((abs(_2232) * (select(_2214, 12.0f, 2.0f) - _2215)) + _2215) * select(_171, lerp(0.01f, CONTACT_SHADOW_RT_REACH_TARGET, CONTACT_SHADOW_RT_TUNING), 0.1f);
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_171) {
        _2349 = max((_116 * select(or((_81 == 40), ((uint)((int)(_81) + (int)(-11)) < (uint)9)), 0.008f, 0.03f)), _2339);
      } else {
        _2349 = _2339;
      }
      _2361 = _terrainNormalParams.z;
      _2362 = (_2361 > 0.0f);
      if (_2362) {
        _2366 = (float)((uint)((uint)(((int)((uint)((uint)(_2256)) * (uint)(73))) & 255)));
        _2527 = frac(frac(dot(float2(((_2366 * 32.665f) + _61), ((_2366 * 11.815f) + _62)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
      } else {
        _2377 = _bufferSizeAndInvSize.x;
        _2388 = (uint)((uint)((_2377 * _62) + _61)) + (uint)((uint)((((int)((uint)((uint)((uint)(_2256)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2256)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_2256)) >> 5) + (int)(-939442524))));
        _2396 = (uint)((uint)((((int)((uint)((uint)((uint)(_2388)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2388)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_2388)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2256));
        _2404 = (uint)((uint)((((int)((uint)((uint)((uint)(_2396)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2396)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_2396)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2388));
        _2412 = (uint)((uint)((((int)((uint)((uint)((uint)(_2404)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2404)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_2404)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2396));
        _2420 = (uint)((uint)((((int)((uint)((uint)((uint)(_2412)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2412)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_2412)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2404));
        _2428 = (uint)((uint)((((int)((uint)((uint)((uint)(_2420)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2420)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_2420)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2412));
        _2436 = (uint)((uint)((((int)((uint)((uint)((uint)(_2428)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2428)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_2428)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2420));
        _2444 = (uint)((uint)((((int)((uint)((uint)((uint)(_2436)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2436)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_2436)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2428));
        _2452 = (uint)((uint)((((int)((uint)((uint)((uint)(_2444)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2444)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_2444)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2436));
        _2460 = (uint)((uint)((((int)((uint)((uint)((uint)(_2452)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2452)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_2452)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2444));
        _2468 = (uint)((uint)((((int)((uint)((uint)((uint)(_2460)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2460)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_2460)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2452));
        _2476 = (uint)((uint)((((int)((uint)((uint)((uint)(_2468)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2468)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_2468)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2460));
        _2484 = (uint)((uint)((((int)((uint)((uint)((uint)(_2476)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2476)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_2476)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2468));
        _2492 = (uint)((uint)((((int)((uint)((uint)((uint)(_2484)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2484)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_2484)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2476));
        _2500 = (uint)((uint)((((int)((uint)((uint)((uint)(_2492)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2492)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_2492)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2484));
        _2508 = (uint)((uint)((((int)((uint)((uint)((uint)(_2500)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2500)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_2500)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2492));
        if ((_2500 & 16777215) == 0) {
          _2521 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_2508)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2508)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_2508)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2500))));
        } else {
          _2521 = _2500;
        }
        _2527 = (((float)((uint)((uint)(((int)((uint)((uint)(_2521)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f);
      }
      if (and((_81 == 15), (!or(_2213, and((_81 != 15), ((uint)((int)(_81) + (int)(-12)) < (uint)7)))))) {
        // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
        // Description: The contact ray's first sample is offset by a per-pixel random value scaled by this
        //              factor, so neighbouring pixels start at different distances and the march dithers
        //              instead of banding. On this depth-faded material branch vanilla scales the random by
        //              up to 10 units, which pushes the first sample past small nearby occluders and loses
        //              their contact darkening entirely. The lerp pulls the start scale toward the
        //              quality-dependent ray-traced-lane target; at the Off value the tuning weight is 0 and
        //              the vanilla scale is returned exactly.
        _2539 = ((lerp((10.0f - (saturate(_116 * 0.001f) * 9.0f)), CONTACT_SHADOW_RT_START_TARGET, CONTACT_SHADOW_RT_TUNING)) * _2527);
        // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      } else {
        _2539 = _2527;
      }
      if (!_2362) {
        _2543 = saturate(_116 * 0.0625f) * 0.05f;
        _2548 = (_2543 * _104);
        _2549 = (_2543 * _105);
        _2550 = (_2543 * _106);
      } else {
        _2548 = 0.0f;
        _2549 = 0.0f;
        _2550 = 0.0f;
      }
      _2551 = _2548 + _153;
      _2552 = _2549 + _154;
      _2553 = _2550 + _155;
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Seeds the contact-shadow ray carriers with the dominant light direction and the
      //              world-space march origin the native contact path just computed. Runs on the main
      //              path of the native shadow-evaluation gate, so the carriers hold the native values
      //              on every path that can reach the micro detail helper call (which is gated on the
      //              same condition). This block only copies values and changes no native result.
      _rndxMicroDirX = _2231;
      _rndxMicroDirY = _2232;
      _rndxMicroDirZ = _2233;
      _rndxMicroWorldPosX = _2551;
      _rndxMicroWorldPosY = _2552;
      _rndxMicroWorldPosZ = _2553;
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _2555 = _viewRelative[2].x;
      _2557 = _viewRelative[2].y;
      _2559 = _viewRelative[2].z;
      _2561 = _viewRelative[2].w;
      _2565 = mad(_2559, _2553, mad(_2557, _2552, (_2555 * _2551))) + _2561;
      _2568 = mad(_2559, _2326, mad(_2557, _2322, (_2555 * _2318)));
      _2572 = _nearFarProj.x;
      _2576 = select((((_2568 * _2349) + _2565) < _2572), ((_2572 - _2565) / _2568), _2349);
      _2578 = _viewProjRelative[0].x;
      _2579 = _viewProjRelative[1].x;
      _2580 = _viewProjRelative[2].x;
      _2581 = _viewProjRelative[3].x;
      _2583 = _viewProjRelative[0].y;
      _2584 = _viewProjRelative[1].y;
      _2585 = _viewProjRelative[2].y;
      _2586 = _viewProjRelative[3].y;
      _2588 = _viewProjRelative[0].z;
      _2589 = _viewProjRelative[1].z;
      _2590 = _viewProjRelative[2].z;
      _2591 = _viewProjRelative[3].z;
      _2593 = _viewProjRelative[0].w;
      _2594 = _viewProjRelative[1].w;
      _2595 = _viewProjRelative[2].w;
      _2596 = _viewProjRelative[3].w;
      _2608 = mad(_2590, _2553, mad(_2585, _2552, (_2580 * _2551))) + _2595;
      _2612 = mad(_2591, _2553, mad(_2586, _2552, (_2581 * _2551))) + _2596;
      _2616 = (_2576 * _2318) + _2551;
      _2617 = (_2576 * _2322) + _2552;
      _2618 = (_2576 * _2326) + _2553;
      _2634 = mad(_2591, _2618, mad(_2586, _2617, (_2581 * _2616))) + _2596;
      _2635 = (mad(_2588, _2553, mad(_2583, _2552, (_2578 * _2551))) + _2593) / _2612;
      _2636 = (mad(_2589, _2553, mad(_2584, _2552, (_2579 * _2551))) + _2594) / _2612;
      _2637 = _2608 / _2612;
      _2641 = ((mad(_2588, _2618, mad(_2583, _2617, (_2578 * _2616))) + _2593) / _2634) - _2635;
      _2642 = ((mad(_2589, _2618, mad(_2584, _2617, (_2579 * _2616))) + _2594) / _2634) - _2636;
      _2645 = 1.0f / ((float)((uint)((uint)(_2327))));
      _2656 = max(_2645, (1.0f / min(1.0f, (max(((_829 * 0.5f) * abs(_2641)), ((_830 * 0.5f) * abs(_2642))) * _2645))));
      _2657 = _2656 * (((mad(_2590, _2618, mad(_2585, _2617, (_2580 * _2616))) + _2595) / _2634) - _2637);
      _2663 = _proj[2].z;
      _2664 = _proj[3].z;
      _2676 = ((_2333 * 0.5f) * max(abs(_2657), (_2637 - ((mad(_2663, _116, 0.0f) + _2608) / (mad(_2664, _116, 0.0f) + _2612))))) * max(0.0625f, _2645);
      _2677 = _2656 * _2645;
      _2679 = (_2641 * 0.5f) * _2677;
      _2681 = (_2642 * -0.5f) * _2677;
      _2682 = _2657 * _2645;
      _2689 = max(_2539, (1.0f / max((abs(_2679) * _829), (abs(_2681) * _830))));
      _2696 = 0.5f / _829;
      _2698 = (((_2635 * 0.5f) + 0.5f) + (_2689 * _2679));
      _2699 = ((0.5f - (_2636 * 0.5f)) + (_2689 * _2681));
      _2700 = ((_2689 * _2682) + _2637);
      _2701 = _2539;
      _2702 = saturate(((_116 * 0.01f) * (1.0f - saturate(dot(float3(_104, _105, _106), float3((-0.0f - (_153 * _157)), (-0.0f - (_154 * _157)), (-0.0f - (_155 * _157))))))) + 0.01f);
      _2703 = 0;
      _2704 = 0;
      _2705 = 0.0f;
      _2706 = 0.0f;
      int __loop_exit_2697 = -1;
      while(true) {
        _2715 = __3__36__0__0__g_depthStencil.Load(int3(((int)(min(max(_2698, _2696), (1.0f - _2696)) * _829)), ((int)(_2699 * _830)), 0));
        _2717 = (uint)((uint)(_2715.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2720 = ((float)((uint)((uint)(_2715.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2721 = _2717 & 127;
        _2722 = (_2703 == 0);
        _2723 = select(_2722, 1.0f, _2702);
        _2725 = _nearFarProj.x;
        _2727 = _2725 / max(1e-07f, _2720);
        _2730 = _2727 - (_2725 / max(1e-07f, _2700));
        _2734 = (abs((_2700 + _2676) - _2720) < _2676);
        _2735 = (int)(uint)(_2734);
        if (_2734) {
          bool __defer_2736_2772 = false;
          if (or((_2721 == 7), or((_2721 == 52), or(((_2717 & 126) == 66), or(((uint)((int)(_2721) + (int)(-5)) < (uint)2), or((_2721 == 107), or((_2721 == 26), or(((uint)((int)(_2721) + (int)(-27)) < (uint)2), or((_2721 == 106), or(((_2717 & 125) == 105), or((_2721 == 18), or((_2721 == 40), ((uint)((int)(_2721) + (int)(-19)) < (uint)2))))))))))))) {
            _2773 = true;
            __defer_2736_2772 = true;
          } else {
            if (and((_2721 != 67), ((uint)((int)(_2721) + (int)(-51)) < (uint)17))) {
              _2773 = (_2727 < 32.0f);
              __defer_2736_2772 = true;
            } else {
              _2780 = _2735;
            }
          }
          if (__defer_2736_2772) {
            _2780 = ((int)(uint)((int)(and((_2730 < 0.0f), (_2730 > select(_2773, -0.08f, -1.0f))))));
          }
        } else {
          _2780 = _2735;
        }
        if (!(_2780 == 0)) {
          if ((uint)_2721 > (uint)11) {
            if (!((uint)_2721 < (uint)16)) {
              if (!(_2721 == 17)) {
                if (!(_2721 == 16)) {
                  if (!or((_2721 == 18), or((_2721 == 107), ((uint)((int)(_2721) + (int)(-19)) < (uint)2)))) {
                    if (!(_2721 == 66)) {
                      if (!(_2721 == 40)) {
                        _2805 = 0.0f;
                      } else {
                        _2805 = 0.15f;
                      }
                    } else {
                      _2805 = 0.1f;
                    }
                  } else {
                    _2805 = 0.15f;
                  }
                } else {
                  _2805 = 0.1f;
                }
              } else {
                _2805 = 0.7f;
              }
            } else {
              _2805 = 0.9f;
            }
          } else {
            if (!(_2721 == 11)) {
              _2805 = 0.0f;
            } else {
              _2805 = 0.1f;
            }
          }
          _2807 = saturate(_2727 * 0.015625f);  // [sem: expr_sat]
          _2810 = (1.0f - _2807) + (_2807 * _2805);
          _2825 = _2721;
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
          if (MICRO_SHADOW_FLICKER_FIX != 0.f && !_2722) {
            float _rndxJitterPx = (length(_temporalAAJitter.xy - _temporalAAJitter.zw) > 0.0f) ? 1.0f : 0.0f;
            float _rndxStepPx = max(length(float2((_2702 * _2679) * _bufferSizeAndInvSize.x, (_2702 * _2681) * _bufferSizeAndInvSize.y)), 1.0f);
            float _rndxGradPerPx = abs(_2720 - _2705) / _rndxStepPx;
            float _rndxBand = _rndxGradPerPx * _rndxJitterPx;
            float _rndxMargin = _2676 - abs((_2700 + _2676) - _2720);
            _rndxEvidenceW = (_rndxBand > 0.0f) ? saturate(_rndxMargin / _rndxBand) : 1.0f;
          }
          float _rndxMicroFarAccum = (saturate(1.0f - ((_2810 * _2810) * _2805)) * (1.0f - _2706)) * saturate((-0.0f - _2730) / (_2701 * 0.0046548597f)) * _rndxEvidenceW;
          _2826 = saturate((_rndxMicroFarAccum * lerp(1.0f, CONTACT_SHADOW_RT_ACCUM_STRENGTH, CONTACT_SHADOW_RT_TUNING)) + _2706);
          // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
        } else {
          _2825 = _2704;
          _2826 = _2706;  // [sem: expr_sat]
        }
        if (and((_2721 != 0), (_2826 > 0.95f))) {
          __loop_exit_2697 = 0;
          break;
        } else {
          if ((uint)_2703 < (uint)((int)(_2327) + (int)(-1))) {
            _2850 = ((_2723 * _2679) + _2698);
            _2851 = ((_2723 * _2681) + _2699);
            _2852 = ((_2723 * _2682) + _2700);
            _2853 = (_2723 + _2701);
            _2854 = _2720;
          } else {
            _2850 = _2698;
            _2851 = _2699;
            _2852 = _2700;
            _2853 = _2701;
            _2854 = _2705;
          }
          _2855 = (int)(_2703) + (int)(1);
          if ((uint)_2855 < (uint)_2327) {
            _2698 = _2850;
            _2699 = _2851;
            _2700 = _2852;
            _2701 = _2853;
            _2702 = _2723;  // [sem: expr_sat]
            _2703 = _2855;
            _2704 = _2825;
            _2705 = _2854;
            _2706 = _2826;
            continue;
          } else {
            _2867 = 0.0f;
            _2868 = 0.0f;
            _2869 = -1.0f;
            _2870 = 0.0f;
            _2871 = _2825;
          }
        }
        __loop_exit_2697 = 1;
        break;
        break;
      }
      if (__loop_exit_2697 == 0) {
        if (!_2722) {
          _2858 = (saturate((_2705 - _2720) / (_2705 - _2700)) - min(_2701, _2723));
        } else {
          _2858 = 0.0f;
        }
        _2867 = ((_2858 * _2679) + _2698);
        _2868 = ((_2858 * _2681) + _2699);
        _2869 = ((_2858 * _2682) + _2700);
        _2870 = _2720;
        _2871 = _2721;
      }
      _2875 = (_2826 > 0.0f);
      bool __defer_2866_2886 = false;
      if (_2869 > 0.0f) {
        if (or(_2875, and(and((_2867 >= 0.0f), (_2867 <= 1.0f)), and((_2868 >= 0.0f), (_2868 <= 1.0f))))) {
          __defer_2866_2886 = true;
        } else {
          _3057 = 0.0f;
        }
      } else {
        if (_2875) {
          __defer_2866_2886 = true;
        } else {
          _3057 = 0.0f;
        }
      }
      if (__defer_2866_2886) {
        _2889 = (_2867 * 2.0f) + -1.0f;
        _2890 = 1.0f - (_2868 * 2.0f);
        _2892 = _invViewProjRelative[0].x;
        _2893 = _invViewProjRelative[1].x;
        _2894 = _invViewProjRelative[2].x;
        _2895 = _invViewProjRelative[3].x;
        _2897 = _invViewProjRelative[0].y;
        _2898 = _invViewProjRelative[1].y;
        _2899 = _invViewProjRelative[2].y;
        _2900 = _invViewProjRelative[3].y;
        _2902 = _invViewProjRelative[0].z;
        _2903 = _invViewProjRelative[1].z;
        _2904 = _invViewProjRelative[2].z;
        _2905 = _invViewProjRelative[3].z;
        _2907 = _invViewProjRelative[0].w;
        _2908 = _invViewProjRelative[1].w;
        _2909 = _invViewProjRelative[2].w;
        _2910 = _invViewProjRelative[3].w;
        _2926 = mad(_2905, _2869, mad(_2900, _2890, (_2895 * _2889))) + _2910;
        if (!(_2871 == 19)) {
          if (_2871 == 2) {
            if (!(_81 == 2)) {
              _2952 = 0.0f;
              _2954 = _2952;
            } else {
              _2954 = 20.0f;
            }
          } else {
            if (_2871 == 3) {
              _2952 = 0.0f;
              _2954 = _2952;
            } else {
              if (_2871 == 21) {
                if (!(_81 == 21)) {
                  _2952 = 0.0f;
                  _2954 = _2952;
                } else {
                  _2954 = 20.0f;
                }
              } else {
                _2943 = (_2871 == 22);
                if (!and((_81 == 22), _2943)) {
                  _2952 = select(_2943, 0.0f, 1.0f);
                  _2954 = _2952;
                } else {
                  _2954 = 20.0f;
                }
              }
            }
          }
        } else {
          _2952 = 1.0f;
          _2954 = _2952;
        }
        if (and(_559, (_2826 == 1.0f))) {
          _2978 = saturate(((((_2349 * 0.9375f) - max(0.0f, dot(float3(_2318, _2322, _2326), float3((((mad(_2902, _2869, mad(_2897, _2890, (_2892 * _2889))) + _2907) / _2926) - _2551), (((mad(_2903, _2869, mad(_2898, _2890, (_2893 * _2889))) + _2908) / _2926) - _2552), (((mad(_2904, _2869, mad(_2899, _2890, (_2894 * _2889))) + _2909) / _2926) - _2553))))) * ((_116 * 0.015625f) + 1.5f)) / _2349) * 0.9375f);
        } else {
          _2978 = _2826;  // [sem: expr_sat]
        }
        _2979 = _2978 * saturate(exp2(min(0.0f, (((_116 * 0.018666666f) + 0.13333334f) + (_2954 * ((_2725 / max(1e-07f, _2870)) - (_2725 / max(1e-07f, _2869)))))) * 1.442695f));
        _2980 = _2871 & -2;
        bool __defer_2977_2990 = false;
        if (!(_2980 == 6)) {
          bool __defer_2982_2992 = false;
          if ((((_81 == 33) && (_2871 == 33)) || (!(_81 == 33) && (and((_81 == 53), (_2871 == 53)))))) {
            __defer_2977_2990 = true;
          } else {
            __defer_2982_2992 = true;
          }
          if (__defer_2982_2992) {
            bool __defer_2992_3046 = false;
            if (!(or((_2871 == 52), (_2980 == 66))) || ((or((_2871 == 52), (_2980 == 66))) && (!(or((_2211 == 66), (_81 == 52)))))) {
              __defer_2992_3046 = true;
            } else {
              _3002 = _bufferSizeAndInvSize.x;
              _3003 = _bufferSizeAndInvSize.y;
              _3009 = __3__36__0__0__g_baseColor.Load(int3(((int)(_3002 * _2867)), ((int)(_3003 * _2868)), 0));  // [sem: _3__36__0__0__g_baseColor_load]
              _3015 = ((float)((uint)((uint)(((uint)((uint)(_3009.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _3018 = ((float)((uint)((uint)(_3009.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _3022 = ((float)((uint)((uint)(((uint)((uint)(_3009.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _3023 = _3015 * _3015;
              _3024 = _3018 * _3018;
              _3025 = _3022 * _3022;
              _3057 = (saturate(1.0f - (dot(float3((((_3023 * 0.61312f) + (_3024 * 0.33951f)) + (_3025 * 0.04737f)), (((_3023 * 0.0702f) + (_3024 * 0.91636f)) + (_3025 * 0.01345f)), (((_3023 * 0.02062f) + (_3024 * 0.10958f)) + (_3025 * 0.8698f))), float3(0.212671f, 0.71516f, 0.072169f)) * 0.875f)) * _2979);
            }
            if (__defer_2992_3046) {
              if (!_171) {
                if ((uint)((int)((uint)((uint)(_2871)) + (uint)(-51))) < (uint)17) {
                  _3054 = saturate(_116 * 0.03125f);  // [sem: expr_sat]
                } else {
                  _3054 = 1.0f;  // [sem: expr_sat]
                }
                _3057 = (_3054 * _2979);
              } else {
                _3057 = _2979;
              }
            }
          }
        } else {
          __defer_2977_2990 = true;
        }
        if (__defer_2977_2990) {
          _3057 = (_2979 * 0.01f);
        }
      }
      _3061 = saturate(1.0f - _3057);  // [sem: expr_sat]
    } else {
      _3061 = 1.0f;  // [sem: expr_sat]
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
    if (_2201 > 0.0f) {
      float _rndxMicroBaseContact = _3061;
      _3061 = ApplyContactMicroDetailShadowPrevious(
          _3061,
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
        float _rndxMicroWithHelper = _3061;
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
          _3061 = lerp(_rndxMicroBaseBoosted, _rndxMicroHelperBoosted, _rndxMicroEdgeFade);
        } else {
          _3061 = _rndxMicroHelperBoosted;
        }
      }
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
    // RenoDX: >>> [Patch: ContactMicroShadowsLab]
    // Description: The previous code above runs when it is selected; otherwise its tuning is off
    //              and the rebuilt helper adds its shadow here, per colour channel.
    float3 _labMicro = _3061;
    if (MICRO_SHADOW_LAB_PREVIOUS == 0.f && _2201 > 0.0f) {
      float4 _labColor = ApplyContactMicroDetailShadowColor(_3061, _2201, float2(_61, _62), _116, _81);
      _labMicro = _labColor.rgb;
      _3061 = _labColor.a;
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsLab]
    _3062 = min(_2201, _3061);
    _3079 = float(saturate((half)(half(min(_2201, _labMicro.r) * float(_2177)))));
    _3080 = float(saturate((half)(half(min(_2201, _labMicro.g) * float(_2178)))));
    _3081 = float(saturate((half)(half(min(_2201, _labMicro.b) * float(_2179)))));
    _3082 = saturate((1.0f - _555) + (exp2(log2(saturate(select(_171, (_2186 + 0.98f), _2186))) * 0.45454544f) * _555));  // [sem: expr_sat]
  }
  __3__38__0__1__g_shadowColorResultUAV[int2(_59, _60)] = float4((half)(half(_3079)), (half)(half(_3080)), (half)(half(_3081)), (half)(half(_3082)));
}
