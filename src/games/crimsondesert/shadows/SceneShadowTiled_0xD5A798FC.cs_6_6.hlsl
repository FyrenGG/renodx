// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared RenoDX option macros required by Contact Micro Shadows; this declaration changes no native output by itself.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_terrainShadowDepth : register(t43, space36);

Texture2DArray<float4> __3__36__0__0__g_dynamicShadowDepthArray : register(t246, space36);

Texture2DArray<half4> __3__36__0__0__g_dynamicShadowColorArray : register(t248, space36);

Texture2DArray<float4> __3__36__0__0__g_shadowDepthArray : register(t249, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t20, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t24, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t23, space36);

Texture2D<float> __3__36__0__0__g_nearFieldShadowDepth : register(t130, space36);

RWTexture2D<half4> __3__38__0__1__g_shadowColorResultUAV : register(u41, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b17, space35) {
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

cbuffer __3__35__0__0__ShadowConstantBuffer : register(b36, space35) {
  float4 _shadowDepthRanges : packoffset(c000.x);
  float4 _massiveShadowSizeAndInvSize : packoffset(c001.x);
  uint4 _shadowParam : packoffset(c002.x);
  int4 _updateIndex : packoffset(c003.x);
  float4 _jitterOffset[8] : packoffset(c004.x);
  float4 _shadowRelativePosition : packoffset(c012.x);
  float4 _dynmaicShadowSizeAndInvSize : packoffset(c013.x);
  column_major float4x4 _dynamicShadowProjTexScale[2] : packoffset(c014.x);
  column_major float4x4 _dynamicShadowProjRelativeTexScale[2] : packoffset(c022.x);
  float4 _dynamicShadowFrustumPlanes0[6] : packoffset(c030.x);
  float4 _dynamicShadowFrustumPlanes1[6] : packoffset(c036.x);
  column_major float4x4 _dynamicShadowViewProj[2] : packoffset(c042.x);
  column_major float4x4 _dynamicShadowViewProjPrev[2] : packoffset(c050.x);
  column_major float4x4 _invDynamicShadowViewProj[2] : packoffset(c058.x);
  column_major float4x4 _invDynamicShadowViewProjPrev[2] : packoffset(c066.x);
  float4 _dynamicShadowPosition[2] : packoffset(c074.x);
  float4 _shadowSizeAndInvSize : packoffset(c076.x);
  column_major float4x4 _shadowProjTexScale[2] : packoffset(c077.x);
  column_major float4x4 _shadowProjRelativeTexScale[2] : packoffset(c085.x);
  float4 _staticShadowPosition[2] : packoffset(c093.x);
  column_major float4x4 _shadowViewProj[2] : packoffset(c095.x);
  column_major float4x4 _shadowViewProjRelative[2] : packoffset(c103.x);
  column_major float4x4 _invShadowViewProj[2] : packoffset(c111.x);
  float4 _currShadowFrustumPlanes[6] : packoffset(c119.x);
  column_major float4x4 _currShadowViewProjRelative : packoffset(c125.x);
  column_major float4x4 _currInvShadowViewProjRelative : packoffset(c129.x);
  float4 _currStaticShadowPosition : packoffset(c133.x);
  float4 _currTerrainShadowFrustumPlanes[6] : packoffset(c134.x);
  column_major float4x4 _terrainShadowProjTexScale : packoffset(c140.x);
  column_major float4x4 _terrainShadowProjRelativeTexScale : packoffset(c144.x);
  column_major float4x4 _terrainShadowViewProj : packoffset(c148.x);
  column_major float4x4 _nearFieldShadowViewProj : packoffset(c152.x);
  float4 _nearFieldShadowFlag : packoffset(c156.x);
  float4 _nearFieldShadowFrustumPlanes[6] : packoffset(c157.x);
};

cbuffer __3__35__0__0__TileConstantBuffer : register(b38, space35) {
  struct {
    uint4 g_tileIndex[4096];
  } __3__35__0__0__TileConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__TileConstantBuffer_raw[4096] : packoffset(c0);
  uint4 __3__35__0__0__TileConstantBuffer_raw_uint[4096] : packoffset(c0);
};

cbuffer __3__35__0__0__NearFieldShadowConstantBuffer : register(b49, space35) {
  float4 _nearFieldShadowBoundsMin : packoffset(c000.x);
  float4 _nearFieldShadowBoundsMax : packoffset(c001.x);
  column_major float4x4 _nearFieldShadowViewProjCompacted : packoffset(c002.x);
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

static const float _global_0[32] = { -7.0f, -8.0f, 0.0f, -7.0f, -4.0f, -6.0f, 3.0f, -5.0f, 7.0f, -4.0f, -1.0f, -3.0f, -5.0f, -2.0f, 4.0f, -1.0f, -8.0f, 0.0f, 1.0f, 1.0f, -3.0f, 2.0f, 5.0f, 3.0f, -6.0f, 4.0f, 2.0f, 5.0f, -2.0f, 6.0f, 6.0f, 7.0f };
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
  float _70;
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
  int _987;
  int _1159;
  float _1262;
  float _1263;
  half _1264;
  half _1265;
  half _1266;
  float _1349;
  float _1350;
  float _1351;
  int _1396;
  int _1432;
  float _1446;
  float _1459;
  int _1460;
  float _1551;
  float _1552;
  float _1553;
  float _1555;
  int _1556;
  float _1596;
  float _1597;
  float _1640;
  float _1641;
  float _1642;
  float _1742;
  float _1758;
  int _1930;
  float _1936;
  float _1948;
  float _1957;
  float _1958;
  float _1959;
  float _2107;
  float _2108;
  float _2109;
  float _2110;
  float _2111;
  int _2112;
  int _2113;
  float _2114;
  float _2115;
  bool _2182;
  int _2189;
  float _2214;
  int _2234;
  float _2235;
  float _2259;
  float _2260;
  float _2261;
  float _2262;
  float _2263;
  float _2267;
  float _2276;
  float _2277;
  float _2278;
  float _2279;
  int _2280;
  float _2361;
  float _2363;
  float _2387;
  float _2463;
  float _2466;
  float _2470;
  float _2488;
  float _2489;
  float _2490;
  float _2491;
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
  uint _844;
  uint _852;
  uint _860;
  uint _868;
  uint _876;
  uint _884;
  uint _892;
  uint _900;
  uint _908;
  uint _916;
  uint _924;
  uint _932;
  uint _940;
  uint _948;
  uint _956;
  uint _964;
  bool _966;
  float _968;
  float _969;
  float _970;
  float _971;
  float _972;
  float _974;
  float _988;
  float _989;
  float _990;
  float _997;
  float _999;
  float _1003;
  float _1004;
  float _1005;
  float _1012;
  half4 _1019;
  float _1033;
  float _1034;
  half4 _1043;
  float _1059;
  float _1060;
  half4 _1069;
  float _1085;
  float _1086;
  half4 _1095;
  float _1101;
  float _1102;
  half _1121;
  half _1122;
  half _1123;
  float _1126;
  float _1127;
  float _1128;
  float _1129;
  float _1144;
  float _1145;
  float _1146;
  float _1147;
  float _1148;
  float _1160;
  float _1161;
  float _1168;
  float _1170;
  float _1174;
  float _1175;
  float _1176;
  float _1183;
  float _1199;
  float _1200;
  float _1221;
  float _1222;
  float _1243;
  float _1244;
  float _1255;
  float _1256;
  bool _1267;
  float _1269;
  float _1273;
  float _1274;
  float _1278;
  float _1285;
  bool _1286;
  float _1287;
  float _1288;
  float _1289;
  float _1292;
  float _1293;
  float _1294;
  float _1296;
  float _1297;
  float _1298;
  float _1300;
  float _1301;
  float _1302;
  float _1304;
  float _1305;
  float _1306;
  float _1321;
  float _1322;
  float _1323;
  float _1325;
  float _1326;
  float _1327;
  float _1329;
  float _1330;
  float _1331;
  float _1333;
  float _1334;
  float _1335;
  float _1364;
  float _1375;
  float _1376;
  float _1381;
  uint _1401;
  float _1414;
  float _1415;
  float _1417;
  float _1418;
  float _1419;
  float _1420;
  uint _1437;
  float _1440;
  float _1452;
  float _1453;
  float _1454;
  float _1456;
  int _1463;
  float _1472;
  float _1473;
  float _1489;
  int _1490;
  float _1494;
  float _1495;
  float _1496;
  float _1498;
  float _1499;
  float _1500;
  float _1502;
  float _1503;
  float _1504;
  float _1506;
  float _1507;
  float _1508;
  float _1523;
  float _1524;
  float _1525;
  float _1527;
  float _1528;
  float _1529;
  float _1531;
  float _1532;
  float _1533;
  float _1535;
  float _1536;
  float _1537;
  int _1559;
  float _1568;
  float _1569;
  float _1586;
  int _1587;
  float _1607;
  float _1610;
  int _1620;
  bool _1621;
  bool _1622;
  bool _1623;
  float _1624;
  float _1627;
  float _1631;
  float _1634;
  float _1635;
  float _1637;
  float _1638;
  int _1643;
  int _1647;
  uint _1653;
  int _1658;
  int _1663;
  int _1665;
  float _1666;
  float _1677;
  float _1678;
  float _1683;
  float _1698;
  float _1699;
  float _1703;
  float _1706;
  float _1709;
  float _1710;
  float _1712;
  float _1715;
  float _1716;
  float _1717;
  float _1718;
  float _1727;
  float _1731;
  float _1735;
  int _1736;
  float _1748;
  float _1770;
  bool _1771;
  float _1775;
  float _1786;
  uint _1797;
  uint _1805;
  uint _1813;
  uint _1821;
  uint _1829;
  uint _1837;
  uint _1845;
  uint _1853;
  uint _1861;
  uint _1869;
  uint _1877;
  uint _1885;
  uint _1893;
  uint _1901;
  uint _1909;
  uint _1917;
  float _1952;
  float _1960;
  float _1961;
  float _1962;
  float _1964;
  float _1966;
  float _1968;
  float _1970;
  float _1974;
  float _1977;
  float _1981;
  float _1985;
  float _1987;
  float _1988;
  float _1989;
  float _1990;
  float _1992;
  float _1993;
  float _1994;
  float _1995;
  float _1997;
  float _1998;
  float _1999;
  float _2000;
  float _2002;
  float _2003;
  float _2004;
  float _2005;
  float _2017;
  float _2021;
  float _2025;
  float _2026;
  float _2027;
  float _2043;
  float _2044;
  float _2045;
  float _2046;
  float _2050;
  float _2051;
  float _2054;
  float _2065;
  float _2066;
  float _2072;
  float _2073;
  float _2085;
  float _2086;
  float _2088;
  float _2090;
  float _2091;
  float _2098;
  float _2105;
  uint _2124;
  int _2126;
  float _2129;
  int _2130;
  bool _2131;
  float _2132;
  float _2134;
  float _2136;
  float _2139;
  bool _2143;
  int _2144;
  float _2216;
  float _2219;
  int _2264;
  bool _2284;
  float _2298;
  float _2299;
  float _2301;
  float _2302;
  float _2303;
  float _2304;
  float _2306;
  float _2307;
  float _2308;
  float _2309;
  float _2311;
  float _2312;
  float _2313;
  float _2314;
  float _2316;
  float _2317;
  float _2318;
  float _2319;
  float _2335;
  bool _2352;
  float _2388;
  int _2389;
  float _2411;
  float _2412;
  uint4 _2418;
  float _2424;
  float _2427;
  float _2431;
  float _2432;
  float _2433;
  float _2434;
  float _2471;
  int __loop_jump_target = -1;
  int _18[4];
  float _27[2];
  float _28[2];
  float _29[2];
  _33 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _34 = _33.x;
  _35 = _33.y;
  _36 = _33.z;
  _37 = _33.w;
  _18[0] = _34;
  _18[1] = _35;
  _18[2] = _36;
  _18[3] = _37;
  _43 = _18[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _47 = select((((int)(SV_GroupID.x) & 16) == 0), _43, ((uint)((uint)(_43)) >> 16));
  _59 = (uint)((uint)((int)((int)(((int)((uint)((uint)(_47)) << 2)) & 1020) | (int)((int)(SV_GroupID.x) & 3)) << 3)) + (uint)(SV_GroupThreadID.x);
  _60 = (uint)((uint)((int)((int)(((uint)((uint)(_47)) >> 6) & 1020) | (int)(((uint)(SV_GroupID.x) >> 2) & 3)) << 3)) + (uint)(SV_GroupThreadID.y);
  _61 = (float)((uint)((uint)(_59)));
  _62 = (float)((uint)((uint)(_60)));
  _66 = _bufferSizeAndInvSize.z;
  _67 = _bufferSizeAndInvSize.w;
  _70 = ((_66 * 2.0f) * (_61 + 0.5f)) + -1.0f;
  _73 = 1.0f - ((_67 * 2.0f) * (_62 + 0.5f));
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
    _2488 = _111;
    _2489 = _111;
    _2490 = _111;
    _2491 = _111;  // [sem: expr_sat]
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
    _152 = mad(_131, _115, mad(_126, _73, (_121 * _70))) + _136;
    _153 = (mad(_128, _115, mad(_123, _73, (_118 * _70))) + _133) / _152;
    _154 = (mad(_129, _115, mad(_124, _73, (_119 * _70))) + _134) / _152;
    _155 = (mad(_130, _115, mad(_125, _73, (_120 * _70))) + _135) / _152;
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
    _173 = _terrainShadowProjRelativeTexScale[0].x;
    _174 = _terrainShadowProjRelativeTexScale[1].x;
    _175 = _terrainShadowProjRelativeTexScale[2].x;
    _177 = _terrainShadowProjRelativeTexScale[0].y;
    _178 = _terrainShadowProjRelativeTexScale[1].y;
    _179 = _terrainShadowProjRelativeTexScale[2].y;
    _181 = _terrainShadowProjRelativeTexScale[0].z;
    _182 = _terrainShadowProjRelativeTexScale[1].z;
    _183 = _terrainShadowProjRelativeTexScale[2].z;
    _185 = _terrainShadowProjRelativeTexScale[0].w;
    _186 = _terrainShadowProjRelativeTexScale[1].w;
    _187 = _terrainShadowProjRelativeTexScale[2].w;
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
        _400 = _jitterOffset[0].x;
        _401 = _jitterOffset[0].y;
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
        _443 = _jitterOffset[1].x;
        _444 = _jitterOffset[1].y;
        _447 = (_443 * _404) + _191;
        _448 = (_444 * _406) + _195;
        _453 = frac((_447 * 1024.0f) + -0.5f);
        _455 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_447, _448));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _464 = select((_455.w > _423), 1.0f, 0.0f);
        _466 = select((_455.x > _423), 1.0f, 0.0f);
        _473 = ((select((_455.z > _423), 1.0f, 0.0f) - _464) * _453) + _464;
        _480 = _jitterOffset[2].x;
        _481 = _jitterOffset[2].y;
        _484 = (_480 * _404) + _191;
        _485 = (_481 * _406) + _195;
        _490 = frac((_484 * 1024.0f) + -0.5f);
        _492 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_484, _485));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _501 = select((_492.w > _423), 1.0f, 0.0f);
        _503 = select((_492.x > _423), 1.0f, 0.0f);
        _510 = ((select((_492.z > _423), 1.0f, 0.0f) - _501) * _490) + _501;
        _517 = _jitterOffset[3].x;
        _518 = _jitterOffset[3].y;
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
    _572 = _dynmaicShadowSizeAndInvSize.y;
    _578 = sqrt(((_154 * _154) + (_153 * _153)) + (_155 * _155));
    _580 = _dynamicShadowProjRelativeTexScale[1][0].x;
    _581 = _dynamicShadowProjRelativeTexScale[1][1].x;
    _582 = _dynamicShadowProjRelativeTexScale[1][2].x;
    _584 = _dynamicShadowProjRelativeTexScale[1][0].y;
    _585 = _dynamicShadowProjRelativeTexScale[1][1].y;
    _586 = _dynamicShadowProjRelativeTexScale[1][2].y;
    _588 = _dynamicShadowProjRelativeTexScale[1][0].z;
    _589 = _dynamicShadowProjRelativeTexScale[1][1].z;
    _590 = _dynamicShadowProjRelativeTexScale[1][2].z;
    _592 = _dynamicShadowProjRelativeTexScale[1][0].w;
    _593 = _dynamicShadowProjRelativeTexScale[1][1].w;
    _594 = _dynamicShadowProjRelativeTexScale[1][2].w;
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
    _648 = _dynamicShadowProjRelativeTexScale[0][0].x;
    _649 = _dynamicShadowProjRelativeTexScale[0][1].x;
    _650 = _dynamicShadowProjRelativeTexScale[0][2].x;
    _652 = _dynamicShadowProjRelativeTexScale[0][0].y;
    _653 = _dynamicShadowProjRelativeTexScale[0][1].y;
    _654 = _dynamicShadowProjRelativeTexScale[0][2].y;
    _656 = _dynamicShadowProjRelativeTexScale[0][0].z;
    _657 = _dynamicShadowProjRelativeTexScale[0][1].z;
    _658 = _dynamicShadowProjRelativeTexScale[0][2].z;
    _660 = _dynamicShadowProjRelativeTexScale[0][0].w;
    _661 = _dynamicShadowProjRelativeTexScale[0][1].w;
    _662 = _dynamicShadowProjRelativeTexScale[0][2].w;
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
      _717 = _shadowSizeAndInvSize.y;
      _719 = _viewPos.x;
      _720 = _viewPos.y;
      _721 = _viewPos.z;
      _722 = _719 + _568;
      _723 = _720 + _569;
      _724 = _721 + _570;
      _726 = _staticShadowPosition[1].x;
      _727 = _staticShadowPosition[1].y;
      _728 = _staticShadowPosition[1].z;
      _729 = _722 - _726;
      _730 = _723 - _727;
      _731 = _724 - _728;
      _733 = _shadowProjRelativeTexScale[1][0].x;
      _734 = _shadowProjRelativeTexScale[1][1].x;
      _735 = _shadowProjRelativeTexScale[1][2].x;
      _737 = _shadowProjRelativeTexScale[1][0].y;
      _738 = _shadowProjRelativeTexScale[1][1].y;
      _739 = _shadowProjRelativeTexScale[1][2].y;
      _741 = _shadowProjRelativeTexScale[1][0].z;
      _742 = _shadowProjRelativeTexScale[1][1].z;
      _743 = _shadowProjRelativeTexScale[1][2].z;
      _745 = _shadowProjRelativeTexScale[1][0].w;
      _746 = _shadowProjRelativeTexScale[1][1].w;
      _747 = _shadowProjRelativeTexScale[1][2].w;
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
      _779 = _staticShadowPosition[0].x;
      _780 = _staticShadowPosition[0].y;
      _781 = _staticShadowPosition[0].z;
      _782 = _722 - _779;
      _783 = _723 - _780;
      _784 = _724 - _781;
      _786 = _shadowProjRelativeTexScale[0][0].x;
      _787 = _shadowProjRelativeTexScale[0][1].x;
      _788 = _shadowProjRelativeTexScale[0][2].x;
      _790 = _shadowProjRelativeTexScale[0][0].y;
      _791 = _shadowProjRelativeTexScale[0][1].y;
      _792 = _shadowProjRelativeTexScale[0][2].y;
      _794 = _shadowProjRelativeTexScale[0][0].z;
      _795 = _shadowProjRelativeTexScale[0][1].z;
      _796 = _shadowProjRelativeTexScale[0][2].z;
      _798 = _shadowProjRelativeTexScale[0][0].w;
      _799 = _shadowProjRelativeTexScale[0][1].w;
      _800 = _shadowProjRelativeTexScale[0][2].w;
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
    _844 = (uint)((uint)((((int)((uint)((uint)((uint)(_168)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_168)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_168)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_62 * _829) + _61));
    _852 = (uint)((uint)((((int)((uint)((uint)((uint)(_844)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_844)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_844)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_168));
    _860 = (uint)((uint)((((int)((uint)((uint)((uint)(_852)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_852)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_852)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_844));
    _868 = (uint)((uint)((((int)((uint)((uint)((uint)(_860)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_860)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_860)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_852));
    _876 = (uint)((uint)((((int)((uint)((uint)((uint)(_868)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_868)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_868)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_860));
    _884 = (uint)((uint)((((int)((uint)((uint)((uint)(_876)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_876)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_876)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_868));
    _892 = (uint)((uint)((((int)((uint)((uint)((uint)(_884)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_884)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_884)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_876));
    _900 = (uint)((uint)((((int)((uint)((uint)((uint)(_892)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_892)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_892)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_884));
    _908 = (uint)((uint)((((int)((uint)((uint)((uint)(_900)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_900)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_900)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_892));
    _916 = (uint)((uint)((((int)((uint)((uint)((uint)(_908)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_908)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_908)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_900));
    _924 = (uint)((uint)((((int)((uint)((uint)((uint)(_916)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_916)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_916)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_908));
    _932 = (uint)((uint)((((int)((uint)((uint)((uint)(_924)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_924)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_924)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_916));
    _940 = (uint)((uint)((((int)((uint)((uint)((uint)(_932)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_932)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_932)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_924));
    _948 = (uint)((uint)((((int)((uint)((uint)((uint)(_940)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_940)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_940)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_932));
    _956 = (uint)((uint)((((int)((uint)((uint)((uint)(_948)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_948)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_948)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_940));
    _964 = (uint)((uint)((((int)((uint)((uint)((uint)(_956)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_956)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_956)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_948));
    _966 = ((_956 & 16777215) == 0);
    [branch]
    if (_714) {
      _1144 = _shadowSizeAndInvSize.z;
      _1145 = _shadowSizeAndInvSize.w;
      _1146 = _27[min((uint)(_828), 1u)];
      _1147 = _28[min((uint)(_828), 1u)];
      _1148 = _29[min((uint)(_828), 1u)];
      if (_966) {
        _1159 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_964)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_964)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_964)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_956))));
      } else {
        _1159 = _956;
      }
      _1160 = _1144 * 2.0f;
      _1161 = _1145 * 2.0f;
      _1168 = _1144 * 2.3841858e-07f;
      _1170 = _1145 * 2.3841858e-07f;
      _1174 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1159)) * (uint)(48271))) & 16777215)))) * _1168) - _1160) + _1146;
      _1175 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1159)) * (uint)(-1964877855))) & 16777215)))) * _1170) - _1161) + _1147;
      _1176 = (float)((uint)((uint)(_828)));
      _1183 = _1148 - _826;
      _1199 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1159)) * (uint)(-856141137))) & 16777215)))) * _1168) - _1160) + _1146;
      _1200 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1159)) * (uint)(-613502015))) & 16777215)))) * _1170) - _1161) + _1147;
      _1221 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1159)) * (uint)(-556260145))) & 16777215)))) * _1168) - _1160) + _1146;
      _1222 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1159)) * (uint)(902075297))) & 16777215)))) * _1170) - _1161) + _1147;
      _1243 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1159)) * (uint)(1698214639))) & 16777215)))) * _1168) - _1160) + _1146;
      _1244 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1159)) * (uint)(773027713))) & 16777215)))) * _1170) - _1161) + _1147;
      _1255 = (((saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1199, _1200, _1176), _1183)).x)) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1174, _1175, _1176), _1183)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1221, _1222, _1176), _1183)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1243, _1244, _1176), _1183)).x))) * 0.25f;
      _1256 = (((max(0.0f, (_1148 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1199, _1200, _1176), 0.0f))).x))) + max(0.0f, (_1148 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1174, _1175, _1176), 0.0f))).x)))) + max(0.0f, (_1148 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1221, _1222, _1176), 0.0f))).x)))) + max(0.0f, (_1148 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1243, _1244, _1176), 0.0f))).x)))) * 0.25f;
      _1262 = saturate(_1255 * _1255);  // [sem: expr_sat]
      _1263 = saturate(_1256 * _1256);  // [sem: expr_sat]
      _1264 = 1.0h;
      _1265 = 1.0h;
      _1266 = 1.0h;
    } else {
      _968 = _dynmaicShadowSizeAndInvSize.z;
      _969 = _dynmaicShadowSizeAndInvSize.w;
      _970 = _27[min((uint)(_828), 1u)];
      _971 = _28[min((uint)(_828), 1u)];
      _972 = _29[min((uint)(_828), 1u)];
      _974 = select((_828 == 0), 2.5f, 1.0f);
      if (_966) {
        _987 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_964)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_964)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_964)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_956))));
      } else {
        _987 = _956;
      }
      _988 = select(_171, (_974 * 0.75f), _974) * 0.66f;
      _989 = _988 * _968;
      _990 = _988 * _969;
      _997 = _989 * 1.1920929e-07f;
      _999 = _990 * 1.1920929e-07f;
      _1003 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(48271))) & 16777215)))) * _997) - _989) + _970;
      _1004 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1964877855))) & 16777215)))) * _999) - _990) + _971;
      _1005 = (float)((uint)((uint)(_828)));
      _1012 = _972 - _826;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1019 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1003, _1004, _1005), 0.0f);
      _1033 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-856141137))) & 16777215)))) * _997) - _989) + _970;
      _1034 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-613502015))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1043 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1033, _1034, _1005), 0.0f);
      _1059 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-556260145))) & 16777215)))) * _997) - _989) + _970;
      _1060 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(902075297))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1069 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1059, _1060, _1005), 0.0f);
      _1085 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1698214639))) & 16777215)))) * _997) - _989) + _970;
      _1086 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(773027713))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1095 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1085, _1086, _1005), 0.0f);
      _1101 = (((saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1033, _1034, _1005), _1012)).x)) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1003, _1004, _1005), _1012)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1059, _1060, _1005), _1012)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1085, _1086, _1005), _1012)).x))) * 0.25f;
      _1102 = (((max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1033, _1034, _1005), 0.0f))).x))) + max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1003, _1004, _1005), 0.0f))).x)))) + max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1059, _1060, _1005), 0.0f))).x)))) + max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1085, _1086, _1005), 0.0f))).x)))) * 0.25f;
      _1121 = half(float(((half)(((half)((half)(_1043.x) + (half)(_1019.x))) + (half)(_1069.x))) + ((half)((half)(_1095.x) * 2.0h))) * 0.2f);
      _1122 = half(float(((half)(((half)((half)(_1043.y) + (half)(_1019.y))) + (half)(_1069.y))) + ((half)((half)(_1095.y) * 2.0h))) * 0.2f);
      _1123 = half(float(((half)(((half)((half)(_1043.z) + (half)(_1019.z))) + (half)(_1069.z))) + ((half)((half)(_1095.z) * 2.0h))) * 0.2f);
      if (_828 == 1) {
        _1126 = float(_1121);
        _1127 = float(_1122);
        _1128 = float(_1123);
        _1129 = -0.0f - _713;
        _1262 = _1101;  // [sem: expr_sat]
        _1263 = _1102;  // [sem: expr_sat]
        _1264 = (half)(half((_1126 + _713) + (_1126 * _1129)));
        _1265 = (half)(half((_1127 + _713) + (_1127 * _1129)));
        _1266 = (half)(half((_1128 + _713) + (_1128 * _1129)));
      } else {
        _1262 = _1101;  // [sem: expr_sat]
        _1263 = _1102;  // [sem: expr_sat]
        _1264 = _1121;
        _1265 = _1122;
        _1266 = _1123;
      }
    }
    _1267 = (_827 != 0);
    _1269 = min(_555, select(_1267, _1262, 1.0f));
    _1273 = select((_711 != 0), select(_1267, (_1263 * 400.0f), 4e+06f), 1.0f);
    _1274 = _1273 + 0.98f;
    if (_171) {
      _1278 = _nearFieldShadowFlag.x;
      [branch]
      if (_1278 > 0.0f) {
        _1285 = _shadowAOParams.w;
        _1286 = (_1285 > 0.0f);
        _1287 = _153 + (_104 * 0.001f);
        _1288 = _154 + (_105 * 0.001f);
        _1289 = _155 + (_106 * 0.001f);
        if (_1286) {
          _1292 = _nearFieldShadowViewProjCompacted[0].x;
          _1293 = _nearFieldShadowViewProjCompacted[1].x;
          _1294 = _nearFieldShadowViewProjCompacted[2].x;
          _1296 = _nearFieldShadowViewProjCompacted[0].y;
          _1297 = _nearFieldShadowViewProjCompacted[1].y;
          _1298 = _nearFieldShadowViewProjCompacted[2].y;
          _1300 = _nearFieldShadowViewProjCompacted[0].z;
          _1301 = _nearFieldShadowViewProjCompacted[1].z;
          _1302 = _nearFieldShadowViewProjCompacted[2].z;
          _1304 = _nearFieldShadowViewProjCompacted[0].w;
          _1305 = _nearFieldShadowViewProjCompacted[1].w;
          _1306 = _nearFieldShadowViewProjCompacted[2].w;
          _1349 = (mad(_1300, _1289, mad(_1296, _1288, (_1292 * _1287))) + _1304);
          _1350 = (mad(_1301, _1289, mad(_1297, _1288, (_1293 * _1287))) + _1305);
          _1351 = (mad(_1302, _1289, mad(_1298, _1288, (_1294 * _1287))) + _1306);
        } else {
          _1321 = _nearFieldShadowViewProj[0].x;
          _1322 = _nearFieldShadowViewProj[1].x;
          _1323 = _nearFieldShadowViewProj[2].x;
          _1325 = _nearFieldShadowViewProj[0].y;
          _1326 = _nearFieldShadowViewProj[1].y;
          _1327 = _nearFieldShadowViewProj[2].y;
          _1329 = _nearFieldShadowViewProj[0].z;
          _1330 = _nearFieldShadowViewProj[1].z;
          _1331 = _nearFieldShadowViewProj[2].z;
          _1333 = _nearFieldShadowViewProj[0].w;
          _1334 = _nearFieldShadowViewProj[1].w;
          _1335 = _nearFieldShadowViewProj[2].w;
          _1349 = (mad(_1329, _1289, mad(_1325, _1288, (_1321 * _1287))) + _1333);
          _1350 = (mad(_1330, _1289, mad(_1326, _1288, (_1322 * _1287))) + _1334);
          _1351 = (mad(_1331, _1289, mad(_1327, _1288, (_1323 * _1287))) + _1335);
        }
        if (!or(or(or((_1349 < -1.0f), (_1349 > 1.0f)), or((_1350 < -1.0f), (_1350 > 1.0f))), or((_1351 < 0.0f), (_1351 > 1.0f)))) {
          _1364 = (float)((uint)((uint)(_168)));
          _1375 = (frac(((_1364 * 92.0f) + _61) * 0.0078125f) * 128.0f) + -64.34062f;
          _1376 = (frac(((_1364 * 71.0f) + _62) * 0.0078125f) * 128.0f) + -72.46562f;
          _1381 = frac(dot(float3((_1375 * _1375), (_1376 * _1376), (_1376 * _1375)), float3(20.390625f, 60.703125f, 2.4281209f)));
          if (_966) {
            _1396 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_964)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_964)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_964)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_956))));
          } else {
            _1396 = _956;
          }
          _1401 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_1396)) * (uint)(48271))) & 16777215)))) * 3.8146377e-06f);
          _1414 = (frac((((float)((uint)((uint)(_1401)))) * 0.015625f) + (((float)((uint)((uint)(((int)((uint)(_1381 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f)) * 2.0f) + -1.0f;
          _1415 = (((float)((uint)((uint)(reversebits(_1401) ^ ((int)((uint)(_1381 * 2.8747837e+08f))))))) * 4.656613e-10f) + -1.0f;
          _1417 = rsqrt(dot(float2(_1414, _1415), float2(_1414, _1415)));  // [sem: invLength]
          _1418 = _1417 * _1414;
          _1419 = _1415 * _1417;
          _1420 = -0.0f - _1419;
          if (_966) {
            _1432 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_964)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_964)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_964)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_956))));
          } else {
            _1432 = _956;
          }
          _1437 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_1432)) * (uint)(48271))) & 16777215)))) * 9.5307826e-07f);
          if (_1286) {
            _1440 = _nearFieldShadowBoundsMax.w;
            _1446 = max(3.0517578e-05f, (min(0.0003f, (_1440 * 0.00048828125f)) / _1440));
          } else {
            _1446 = 0.00048828125f;
          }
          _1459 = 0.0f;
          _1460 = 0;
          while(true) {
            _1463 = ((int)((uint)((uint)((uint)(_1460)) << 2) + (uint)((uint)(_1437)))) & 15;
            _1472 = (_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1463)) * (uint)(2))))), 31u)]) * _1446;
            _1473 = (_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1463)) * (uint)(2))))), 31u)]) * _1446;
            _1489 = (1.0f - ((__3__36__0__0__g_nearFieldShadowDepth.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float2((((_1349 * 0.5f) + 0.5f) + mad(_1419, _1473, (_1472 * _1418))), ((0.5f - (_1350 * 0.5f)) + mad(_1418, _1473, (_1472 * _1420)))), (_1351 + -4e-05f))).x)) + _1459;
            _1490 = (int)(_1460) + (int)(1);
            if (!(_1490 == 4)) {
              _1459 = _1489;
              _1460 = _1490;
              continue;
            }
            break;
            break;
          }
          _1452 = _153 - (_104 * 0.012f);
          _1453 = _154 - (_105 * 0.012f);
          _1454 = _155 - (_106 * 0.012f);
          _1456 = _shadowAOParams.w;
          if (_1456 > 0.0f) {
            _1494 = _nearFieldShadowViewProjCompacted[0].x;
            _1495 = _nearFieldShadowViewProjCompacted[1].x;
            _1496 = _nearFieldShadowViewProjCompacted[2].x;
            _1498 = _nearFieldShadowViewProjCompacted[0].y;
            _1499 = _nearFieldShadowViewProjCompacted[1].y;
            _1500 = _nearFieldShadowViewProjCompacted[2].y;
            _1502 = _nearFieldShadowViewProjCompacted[0].z;
            _1503 = _nearFieldShadowViewProjCompacted[1].z;
            _1504 = _nearFieldShadowViewProjCompacted[2].z;
            _1506 = _nearFieldShadowViewProjCompacted[0].w;
            _1507 = _nearFieldShadowViewProjCompacted[1].w;
            _1508 = _nearFieldShadowViewProjCompacted[2].w;
            _1551 = (mad(_1502, _1454, mad(_1498, _1453, (_1494 * _1452))) + _1506);
            _1552 = (mad(_1503, _1454, mad(_1499, _1453, (_1495 * _1452))) + _1507);
            _1553 = (mad(_1504, _1454, mad(_1500, _1453, (_1496 * _1452))) + _1508);
          } else {
            _1523 = _nearFieldShadowViewProj[0].x;
            _1524 = _nearFieldShadowViewProj[1].x;
            _1525 = _nearFieldShadowViewProj[2].x;
            _1527 = _nearFieldShadowViewProj[0].y;
            _1528 = _nearFieldShadowViewProj[1].y;
            _1529 = _nearFieldShadowViewProj[2].y;
            _1531 = _nearFieldShadowViewProj[0].z;
            _1532 = _nearFieldShadowViewProj[1].z;
            _1533 = _nearFieldShadowViewProj[2].z;
            _1535 = _nearFieldShadowViewProj[0].w;
            _1536 = _nearFieldShadowViewProj[1].w;
            _1537 = _nearFieldShadowViewProj[2].w;
            _1551 = (mad(_1531, _1454, mad(_1527, _1453, (_1523 * _1452))) + _1535);
            _1552 = (mad(_1532, _1454, mad(_1528, _1453, (_1524 * _1452))) + _1536);
            _1553 = (mad(_1533, _1454, mad(_1529, _1453, (_1525 * _1452))) + _1537);
          }
          _1555 = 0.0f;
          _1556 = 0;
          while(true) {
            _1559 = ((int)((uint)((uint)((uint)(_1556)) << 2) + (uint)((uint)(_1437)))) & 15;
            _1568 = (_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1559)) * (uint)(2))))), 31u)]) * _1446;
            _1569 = (_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1559)) * (uint)(2))))), 31u)]) * _1446;
            _1586 = max(0.0f, (_1553 - ((__3__36__0__0__g_nearFieldShadowDepth.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_1551 * 0.5f) + 0.5f) + mad(_1419, _1569, (_1568 * _1418))), ((0.5f - (_1552 * 0.5f)) + mad(_1418, _1569, (_1568 * _1420)))), 0.0f)).x))) + _1555;
            _1587 = (int)(_1556) + (int)(1);
            if (!(_1587 == 4)) {
              _1555 = _1586;
              _1556 = _1587;
              continue;
            }
            break;
            break;
          }
          _1596 = min(_1269, (_1489 * 0.25f));
          _1597 = max((select(_171, _1274, _1273) + -0.98f), max(0.002f, (_1586 * 25.0f)));
        } else {
          _1596 = _1269;
          _1597 = _1274;
        }
      } else {
        _1596 = _1269;
        _1597 = _1274;
      }
    } else {
      _1596 = _1269;
      _1597 = _1273;
    }
    _1607 = _shadowAOParams.x;
    _1610 = (_1596 - (_1607 * _1596)) + _1607;
    [branch]
    if (_1610 > 0.0f) {
      _1620 = _77 & 126;
      _1621 = (_1620 == 64);
      _1622 = (_81 == 66);
      _1623 = or(_1621, _1622);
      _1624 = select(_1623, 2.0f, 4.0f);
      _1627 = _sunDirection.y;
      bool __branch_chain_1619;
      if (_1627 > 0.0f) {
        __branch_chain_1619 = true;
      } else {
        _1631 = _moonDirection.y;
        if (_1627 > _1631) {
          __branch_chain_1619 = true;
        } else {
          __branch_chain_1619 = false;
        }
      }
      if (__branch_chain_1619) {
        _1634 = _sunDirection.x;
        _1635 = _sunDirection.z;
        _1640 = _1634;
        _1641 = _1627;
        _1642 = _1635;
      } else {
        _1637 = _moonDirection.x;
        _1638 = _moonDirection.z;
        _1640 = _1637;
        _1641 = _1631;
        _1642 = _1638;
      }
      _1643 = _59 & 3;
      _1647 = _60 & 3;
      _1653 = (uint)((uint)((uint)(_168)) * (uint)(1551)) + (uint)((uint)((int)(((int)((int)((int)(_1647) << 1) | (int)(_1647)) << 1) & 10) | (int)(((int)((int)(_1643) << 1) | (int)(_1643)) & 5)));
      _1658 = (int)(((int)((uint)((uint)(_1653)) << 2)) & -858993460) | (int)(((uint)((uint)(_1653)) >> 2) & 858993459);
      _1663 = (int)(((int)((uint)((uint)(_1658)) << 1)) & 10) | (int)(((uint)((uint)(_1658)) >> 1) & 21);
      _1665 = _frameNumber.x;
      _1666 = (float)((uint)((uint)(_1665)));
      _1677 = (frac(((_1666 * 92.0f) + _61) * 0.0078125f) * 128.0f) + -64.34062f;
      _1678 = (frac(((_1666 * 71.0f) + _62) * 0.0078125f) * 128.0f) + -72.46562f;
      _1683 = frac(dot(float3((_1677 * _1677), (_1678 * _1678), (_1678 * _1677)), float3(20.390625f, 60.703125f, 2.4281209f)));
      _1698 = _shadowAOParams.z;
      _1699 = frac((((float)((uint)((uint)(((int)((uint)(_1683 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_1663)))) * 0.03125f)) * 6.2831855f;
      _1703 = (((1.0f - _1698) * 2.3283064e-10f) * ((float)((uint)((uint)(reversebits(_1663) ^ ((int)((uint)(_1683 * 2.8747837e+08f)))))))) + _1698;
      _1706 = sqrt(1.0f - (_1703 * _1703));
      _1709 = cos(_1699) * _1706;
      _1710 = sin(_1699) * _1706;
      _1712 = select((_1642 >= 0.0f), 1.0f, -1.0f);
      _1715 = -0.0f - (1.0f / (_1712 + _1642));
      _1716 = _1641 * _1715;
      _1717 = _1716 * _1640;
      _1718 = _1712 * _1640;
      _1727 = mad(_1703, _1640, mad(_1710, _1717, ((((_1718 * _1640) * _1715) + 1.0f) * _1709)));
      _1731 = mad(_1703, _1641, mad(_1710, (_1712 + (_1716 * _1641)), ((_1709 * _1712) * _1717)));
      _1735 = mad(_1703, _1642, mad(_1710, (-0.0f - _1641), (-0.0f - (_1718 * _1709))));
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla contact-shadow ray direction is the sun/moon direction rotated onto a
      //              randomly sampled cone that changes every frame, which the shadow denoiser is expected
      //              to resolve. Contact Micro Shadows adds extra sub-pixel occlusion on top of this march,
      //              and the per-frame cone wobble makes that added detail crawl and shimmer between frames.
      //              While any Contact Micro Shadows quality level is active this substitutes the unrotated
      //              light direction so the added detail is temporally stable; with the feature Off the
      //              vanilla jittered direction is left untouched.
      if (CONTACT_SHADOW_STABLE_DIRECTION == 1.f) {
        _1727 = _1640;
        _1731 = _1641;
        _1735 = _1642;
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _1736 = select(_1621, 10, 6);
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      // Description: The game's sample count is also its unit for the ray's shortest length (a step is never under
      //              one pixel), the first sample's distance and the hit fade. With the raised count those units
      //              shrank: rays shorter than the count were stretched to it and every pixel's first sample sat
      //              on its neighbouring texel, a one-pixel depth test that the per-frame jitter flips on stone
      //              relief. The raised count now only adds samples between the game's own, at most one per
      //              pixel of ray, and the start and fade stay in the game's steps. Off with Displaced Surface
      //              Flicker Fix off; with the tuning off the count is the game's and nothing changes.
      int _rndxMarchNativeCount = _1736;
      float _rndxMarchUnit = 1.0f;
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla screen-space contact-shadow ray takes only 6 or 10 march steps depending
      //              on the material class, which undersamples thin and small occluders and leaves gaps in
      //              the contact darkening. While a Contact Micro Shadows quality level is active this
      //              raises the step count toward 16 in proportion to the selected quality; with the
      //              feature Off the vanilla step count is used unchanged.
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f) {
        _1736 = (int)(lerp(float(_1736), 16.0f, CONTACT_SHADOW_MARCH_BLEND) + 0.5f);
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_171) {
        _1742 = min(0.5f, ((_116 * 0.0025f) + 0.25f));
      } else {
        _1742 = 1.0f;
      }
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Sets how far along the light direction the contact shadow is allowed to march.
      //              Vanilla caps this path at a 0.01 world-space reach, which is too short to pick up
      //              contact occlusion from anything larger than immediate sub-pixel detail. The lerp
      //              extends the reach toward 0.05 in proportion to the Contact Micro Shadows quality; at
      //              the Off value the lerp returns the vanilla 0.01 exactly, leaving the march unchanged.
      _1748 = ((abs(_1641) * (select(_1623, 12.0f, 2.0f) - _1624)) + _1624) * select(_171, lerp(0.01f, 0.05f, CONTACT_SHADOW_REACH_BLEND), 0.1f);
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_171) {
        _1758 = max((_116 * select(or((_81 == 40), ((uint)((int)(_81) + (int)(-11)) < (uint)9)), 0.008f, 0.03f)), _1748);
      } else {
        _1758 = _1748;
      }
      _1770 = _terrainNormalParams.z;
      _1771 = (_1770 > 0.0f);
      if (_1771) {
        _1775 = (float)((uint)((uint)(((int)((uint)((uint)(_1665)) * (uint)(73))) & 255)));
        _1936 = frac(frac(dot(float2(((_1775 * 32.665f) + _61), ((_1775 * 11.815f) + _62)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
      } else {
        _1786 = _bufferSizeAndInvSize.x;
        _1797 = (uint)((uint)((_1786 * _62) + _61)) + (uint)((uint)((((int)((uint)((uint)((uint)(_1665)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1665)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_1665)) >> 5) + (int)(-939442524))));
        _1805 = (uint)((uint)((((int)((uint)((uint)((uint)(_1797)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1797)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1797)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1665));
        _1813 = (uint)((uint)((((int)((uint)((uint)((uint)(_1805)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1805)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1805)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1797));
        _1821 = (uint)((uint)((((int)((uint)((uint)((uint)(_1813)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1813)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1813)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1805));
        _1829 = (uint)((uint)((((int)((uint)((uint)((uint)(_1821)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1821)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1821)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1813));
        _1837 = (uint)((uint)((((int)((uint)((uint)((uint)(_1829)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1829)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1829)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1821));
        _1845 = (uint)((uint)((((int)((uint)((uint)((uint)(_1837)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1837)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1837)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1829));
        _1853 = (uint)((uint)((((int)((uint)((uint)((uint)(_1845)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1845)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1845)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1837));
        _1861 = (uint)((uint)((((int)((uint)((uint)((uint)(_1853)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1853)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1853)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1845));
        _1869 = (uint)((uint)((((int)((uint)((uint)((uint)(_1861)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1861)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1861)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1853));
        _1877 = (uint)((uint)((((int)((uint)((uint)((uint)(_1869)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1869)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1869)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1861));
        _1885 = (uint)((uint)((((int)((uint)((uint)((uint)(_1877)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1877)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1877)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1869));
        _1893 = (uint)((uint)((((int)((uint)((uint)((uint)(_1885)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1885)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1885)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1877));
        _1901 = (uint)((uint)((((int)((uint)((uint)((uint)(_1893)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1893)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1893)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1885));
        _1909 = (uint)((uint)((((int)((uint)((uint)((uint)(_1901)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1901)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1901)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1893));
        _1917 = (uint)((uint)((((int)((uint)((uint)((uint)(_1909)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1909)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1909)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1901));
        if ((_1909 & 16777215) == 0) {
          _1930 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1917)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1917)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1917)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1909))));
        } else {
          _1930 = _1909;
        }
        _1936 = (((float)((uint)((uint)(((int)((uint)((uint)(_1930)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f);
      }
      if (and((_81 == 15), (!or(_1622, and((_81 != 15), ((uint)((int)(_81) + (int)(-12)) < (uint)7)))))) {
        // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
        // Description: The contact ray's first sample is offset by a per-pixel random value scaled by this
        //              factor, so neighbouring pixels start at different distances and the march dithers
        //              instead of banding. On this depth-faded material branch vanilla scales the random by
        //              up to 10 units, which pushes the first sample past small nearby occluders and loses
        //              their contact darkening entirely. The lerp pulls the start scale toward 2 as the
        //              Contact Micro Shadows quality rises; at the Off value it returns the vanilla scale
        //              exactly.
        _1948 = ((lerp((10.0f - (saturate(_116 * 0.001f) * 9.0f)), 2.0f, CONTACT_SHADOW_START_BLEND)) * _1936);
        // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      } else {
        _1948 = _1936;
      }
      if (!_1771) {
        _1952 = saturate(_116 * 0.0625f) * 0.05f;
        _1957 = (_1952 * _104);
        _1958 = (_1952 * _105);
        _1959 = (_1952 * _106);
      } else {
        _1957 = 0.0f;
        _1958 = 0.0f;
        _1959 = 0.0f;
      }
      _1960 = _1957 + _153;
      _1961 = _1958 + _154;
      _1962 = _1959 + _155;
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Seeds the contact-shadow ray carriers with the dominant light direction and the
      //              world-space march origin the native contact path just computed. Runs on the main
      //              path of the native shadow-evaluation gate, so the carriers hold the native values
      //              on every path that can reach the micro detail helper call (which is gated on the
      //              same condition). This block only copies values and changes no native result.
      _rndxMicroDirX = _1640;
      _rndxMicroDirY = _1641;
      _rndxMicroDirZ = _1642;
      _rndxMicroWorldPosX = _1960;
      _rndxMicroWorldPosY = _1961;
      _rndxMicroWorldPosZ = _1962;
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _1964 = _viewRelative[2].x;
      _1966 = _viewRelative[2].y;
      _1968 = _viewRelative[2].z;
      _1970 = _viewRelative[2].w;
      _1974 = mad(_1968, _1962, mad(_1966, _1961, (_1964 * _1960))) + _1970;
      _1977 = mad(_1968, _1735, mad(_1966, _1731, (_1964 * _1727)));
      _1981 = _nearFarProj.x;
      _1985 = select((((_1977 * _1758) + _1974) < _1981), ((_1981 - _1974) / _1977), _1758);
      _1987 = _viewProjRelative[0].x;
      _1988 = _viewProjRelative[1].x;
      _1989 = _viewProjRelative[2].x;
      _1990 = _viewProjRelative[3].x;
      _1992 = _viewProjRelative[0].y;
      _1993 = _viewProjRelative[1].y;
      _1994 = _viewProjRelative[2].y;
      _1995 = _viewProjRelative[3].y;
      _1997 = _viewProjRelative[0].z;
      _1998 = _viewProjRelative[1].z;
      _1999 = _viewProjRelative[2].z;
      _2000 = _viewProjRelative[3].z;
      _2002 = _viewProjRelative[0].w;
      _2003 = _viewProjRelative[1].w;
      _2004 = _viewProjRelative[2].w;
      _2005 = _viewProjRelative[3].w;
      _2017 = mad(_1999, _1962, mad(_1994, _1961, (_1989 * _1960))) + _2004;
      _2021 = mad(_2000, _1962, mad(_1995, _1961, (_1990 * _1960))) + _2005;
      _2025 = (_1985 * _1727) + _1960;
      _2026 = (_1985 * _1731) + _1961;
      _2027 = (_1985 * _1735) + _1962;
      _2043 = mad(_2000, _2027, mad(_1995, _2026, (_1990 * _2025))) + _2005;
      _2044 = (mad(_1997, _1962, mad(_1992, _1961, (_1987 * _1960))) + _2002) / _2021;
      _2045 = (mad(_1998, _1962, mad(_1993, _1961, (_1988 * _1960))) + _2003) / _2021;
      _2046 = _2017 / _2021;
      _2050 = ((mad(_1997, _2027, mad(_1992, _2026, (_1987 * _2025))) + _2002) / _2043) - _2044;
      _2051 = ((mad(_1998, _2027, mad(_1993, _2026, (_1988 * _2025))) + _2003) / _2043) - _2045;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      if (DISPLACED_DEPTH_FLICKER_FIX != 0.f && _1736 > _rndxMarchNativeCount) {
        float _rndxRayPx = max(((_829 * 0.5f) * abs(_2050)), ((_830 * 0.5f) * abs(_2051)));
        _1736 = (int)clamp(floor(_rndxRayPx), float(_rndxMarchNativeCount), float(_1736));
        _rndxMarchUnit = float(_rndxMarchNativeCount) / float(_1736);
      }
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _2054 = 1.0f / ((float)((uint)((uint)(_1736))));
      _2065 = max(_2054, (1.0f / min(1.0f, (max(((_829 * 0.5f) * abs(_2050)), ((_830 * 0.5f) * abs(_2051))) * _2054))));
      _2066 = _2065 * (((mad(_1999, _2027, mad(_1994, _2026, (_1989 * _2025))) + _2004) / _2043) - _2046);
      _2072 = _proj[2].z;
      _2073 = _proj[3].z;
      _2085 = ((_1742 * 0.5f) * max(abs(_2066), (_2046 - ((mad(_2072, _116, 0.0f) + _2017) / (mad(_2073, _116, 0.0f) + _2021))))) * max(0.0625f, _2054);
      _2086 = _2065 * _2054;
      _2088 = (_2050 * 0.5f) * _2086;
      _2090 = (_2051 * -0.5f) * _2086;
      _2091 = _2066 * _2054;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      _2098 = max(_1948 / _rndxMarchUnit, (1.0f / max((abs(_2088) * _829), (abs(_2090) * _830))));
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _2105 = 0.5f / _829;
      _2107 = (((_2044 * 0.5f) + 0.5f) + (_2098 * _2088));
      _2108 = ((0.5f - (_2045 * 0.5f)) + (_2098 * _2090));
      _2109 = ((_2098 * _2091) + _2046);
      _2110 = _1948;
      // [sem: expr_sat]
      _2111 = saturate(((_116 * 0.01f) * (1.0f - saturate(dot(float3(_104, _105, _106), float3((-0.0f - (_153 * _157)), (-0.0f - (_154 * _157)), (-0.0f - (_155 * _157))))))) + 0.01f);
      _2112 = 0;
      _2113 = 0;
      _2114 = 0.0f;
      _2115 = 0.0f;
      int __loop_exit_2106 = -1;
      while(true) {
        // [sem: _3__36__0__0__g_depthStencil_load]
        _2124 = __3__36__0__0__g_depthStencil.Load(int3(((int)(min(max(_2107, _2105), (1.0f - _2105)) * _829)), ((int)(_2108 * _830)), 0));
        _2126 = (uint)((uint)(_2124.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2129 = ((float)((uint)((uint)(_2124.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2130 = _2126 & 127;
        _2131 = (_2112 == 0);
        _2132 = select(_2131, 1.0f, _2111);
        _2134 = _nearFarProj.x;
        _2136 = _2134 / max(1e-07f, _2129);
        _2139 = _2136 - (_2134 / max(1e-07f, _2109));
        _2143 = (abs((_2109 + _2085) - _2129) < _2085);
        _2144 = (int)(uint)(_2143);
        if (_2143) {
          bool __defer_2145_2181 = false;
          if (or((_2130 == 7), or((_2130 == 52), or(((_2126 & 126) == 66), or(((uint)((int)(_2130) + (int)(-5)) < (uint)2), or((_2130 == 107), or((_2130 == 26), or(((uint)((int)(_2130) + (int)(-27)) < (uint)2), or((_2130 == 106), or(((_2126 & 125) == 105), or((_2130 == 18), or((_2130 == 40), ((uint)((int)(_2130) + (int)(-19)) < (uint)2))))))))))))) {
            _2182 = true;
            __defer_2145_2181 = true;
          } else {
            if (and((_2130 != 67), ((uint)((int)(_2130) + (int)(-51)) < (uint)17))) {
              _2182 = (_2136 < 32.0f);
              __defer_2145_2181 = true;
            } else {
              _2189 = _2144;
            }
          }
          if (__defer_2145_2181) {
            _2189 = ((int)(uint)((int)(and((_2139 < 0.0f), (_2139 > select(_2182, -0.08f, -1.0f))))));
          }
        } else {
          _2189 = _2144;
        }
        if (!(_2189 == 0)) {
          if ((uint)_2130 > (uint)11) {
            if (!((uint)_2130 < (uint)16)) {
              if (!(_2130 == 17)) {
                if (!(_2130 == 16)) {
                  if (!or((_2130 == 18), or((_2130 == 107), ((uint)((int)(_2130) + (int)(-19)) < (uint)2)))) {
                    if (!(_2130 == 66)) {
                      if (!(_2130 == 40)) {
                        _2214 = 0.0f;
                      } else {
                        _2214 = 0.15f;
                      }
                    } else {
                      _2214 = 0.1f;
                    }
                  } else {
                    _2214 = 0.15f;
                  }
                } else {
                  _2214 = 0.1f;
                }
              } else {
                _2214 = 0.7f;
              }
            } else {
              _2214 = 0.9f;
            }
          } else {
            if (!(_2130 == 11)) {
              _2214 = 0.0f;
            } else {
              _2214 = 0.1f;
            }
          }
          _2216 = saturate(_2136 * 0.015625f);  // [sem: expr_sat]
          _2219 = (1.0f - _2216) + (_2216 * _2214);
          _2234 = _2130;
          // [sem: expr_sat]
          // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
          // Description: Rewrites the contact-shadow accumulation so the occlusion term can be scaled
          //              without disturbing the base shadow it is added to. The vanilla expression is
          //              saturate(((saturate(1 - d*d*s) * (1 - base)) * fade) + base): d*d*s is the
          //              accumulated ray occlusion, (1 - base) limits the contribution to the light that is
          //              still unshadowed, and fade is an occluder thickness/penetration confidence ramp
          //              that discards hits whose depth delta is too large to be a real contact. The whole
          //              product is hoisted into a named value and multiplied by a quality-driven gain
          //              (1.0 -> 0.7), so higher Contact Micro Shadows settings reshape the coarse native
          //              contact result before the finer sub-pixel detail is composited on top of it. At the
          //              Off value the gain is exactly 1.0 and the expression reduces to the vanilla one bit
          //              for bit.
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
          if (MICRO_SHADOW_FLICKER_FIX != 0.f && !_2131) {
            float _rndxJitterPx = (length(_temporalAAJitter.xy - _temporalAAJitter.zw) > 0.0f) ? 1.0f : 0.0f;
            float _rndxStepPx = max(length(float2((_2111 * _2088) * _bufferSizeAndInvSize.x, (_2111 * _2090) * _bufferSizeAndInvSize.y)), 1.0f);
            float _rndxGradPerPx = abs(_2129 - _2114) / _rndxStepPx;
            float _rndxBand = _rndxGradPerPx * _rndxJitterPx;
            float _rndxMargin = _2085 - abs((_2109 + _2085) - _2129);
            _rndxEvidenceW = (_rndxBand > 0.0f) ? saturate(_rndxMargin / _rndxBand) : 1.0f;
          }
          float _rndxMicroFarAccum = (saturate(1.0f - ((_2219 * _2219) * _2214)) * (1.0f - _2115)) * saturate((-0.0f - _2139) / (_2110 * 0.0046548597f)) * _rndxEvidenceW;
          _2235 = saturate((_rndxMicroFarAccum * lerp(1.0f, 0.7f, CONTACT_SHADOW_BASE_TUNING)) + _2115);
          // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
        } else {
          _2234 = _2113;
          _2235 = _2115;  // [sem: expr_sat]
        }
        if (and((_2130 != 0), (_2235 > 0.95f))) {
          __loop_exit_2106 = 0;
          break;
        } else {
          if ((uint)_2112 < (uint)((int)(_1736) + (int)(-1))) {
            _2259 = ((_2132 * _2088) + _2107);
            _2260 = ((_2132 * _2090) + _2108);
            _2261 = ((_2132 * _2091) + _2109);
            // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
            _2262 = ((_2132 * _rndxMarchUnit) + _2110);
            // RenoDX: <<< [Patch: ContactMarchNativeUnits]
            _2263 = _2129;
          } else {
            _2259 = _2107;
            _2260 = _2108;
            _2261 = _2109;
            _2262 = _2110;
            _2263 = _2114;
          }
          _2264 = (int)(_2112) + (int)(1);
          if ((uint)_2264 < (uint)_1736) {
            _2107 = _2259;
            _2108 = _2260;
            _2109 = _2261;
            _2110 = _2262;
            _2111 = _2132;  // [sem: expr_sat]
            _2112 = _2264;
            _2113 = _2234;
            _2114 = _2263;
            _2115 = _2235;
            continue;
          } else {
            _2276 = 0.0f;
            _2277 = 0.0f;
            _2278 = -1.0f;
            _2279 = 0.0f;
            _2280 = _2234;
          }
        }
        __loop_exit_2106 = 1;
        break;
        break;
      }
      if (__loop_exit_2106 == 0) {
        if (!_2131) {
          // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
          _2267 = (saturate((_2114 - _2129) / (_2114 - _2109)) - min(_2110 / _rndxMarchUnit, _2132));
          // RenoDX: <<< [Patch: ContactMarchNativeUnits]
        } else {
          _2267 = 0.0f;
        }
        _2276 = ((_2267 * _2088) + _2107);
        _2277 = ((_2267 * _2090) + _2108);
        _2278 = ((_2267 * _2091) + _2109);
        _2279 = _2129;
        _2280 = _2130;
      }
      _2284 = (_2235 > 0.0f);
      bool __defer_2275_2295 = false;
      if (_2278 > 0.0f) {
        if (or(_2284, and(and((_2276 >= 0.0f), (_2276 <= 1.0f)), and((_2277 >= 0.0f), (_2277 <= 1.0f))))) {
          __defer_2275_2295 = true;
        } else {
          _2466 = 0.0f;
        }
      } else {
        if (_2284) {
          __defer_2275_2295 = true;
        } else {
          _2466 = 0.0f;
        }
      }
      if (__defer_2275_2295) {
        _2298 = (_2276 * 2.0f) + -1.0f;
        _2299 = 1.0f - (_2277 * 2.0f);
        _2301 = _invViewProjRelative[0].x;
        _2302 = _invViewProjRelative[1].x;
        _2303 = _invViewProjRelative[2].x;
        _2304 = _invViewProjRelative[3].x;
        _2306 = _invViewProjRelative[0].y;
        _2307 = _invViewProjRelative[1].y;
        _2308 = _invViewProjRelative[2].y;
        _2309 = _invViewProjRelative[3].y;
        _2311 = _invViewProjRelative[0].z;
        _2312 = _invViewProjRelative[1].z;
        _2313 = _invViewProjRelative[2].z;
        _2314 = _invViewProjRelative[3].z;
        _2316 = _invViewProjRelative[0].w;
        _2317 = _invViewProjRelative[1].w;
        _2318 = _invViewProjRelative[2].w;
        _2319 = _invViewProjRelative[3].w;
        _2335 = mad(_2314, _2278, mad(_2309, _2299, (_2304 * _2298))) + _2319;
        if (!(_2280 == 19)) {
          if (_2280 == 2) {
            if (!(_81 == 2)) {
              _2361 = 0.0f;
              _2363 = _2361;
            } else {
              _2363 = 20.0f;
            }
          } else {
            if (_2280 == 3) {
              _2361 = 0.0f;
              _2363 = _2361;
            } else {
              if (_2280 == 21) {
                if (!(_81 == 21)) {
                  _2361 = 0.0f;
                  _2363 = _2361;
                } else {
                  _2363 = 20.0f;
                }
              } else {
                _2352 = (_2280 == 22);
                if (!and((_81 == 22), _2352)) {
                  _2361 = select(_2352, 0.0f, 1.0f);
                  _2363 = _2361;
                } else {
                  _2363 = 20.0f;
                }
              }
            }
          }
        } else {
          _2361 = 1.0f;
          _2363 = _2361;
        }
        if (and(_559, (_2235 == 1.0f))) {
          // [sem: expr_sat]
          _2387 = saturate(((((_1758 * 0.9375f) - max(0.0f, dot(float3(_1727, _1731, _1735), float3((((mad(_2311, _2278, mad(_2306, _2299, (_2301 * _2298))) + _2316) / _2335) - _1960), (((mad(_2312, _2278, mad(_2307, _2299, (_2302 * _2298))) + _2317) / _2335) - _1961), (((mad(_2313, _2278, mad(_2308, _2299, (_2303 * _2298))) + _2318) / _2335) - _1962))))) * ((_116 * 0.015625f) + 1.5f)) / _1758) * 0.9375f);
        } else {
          _2387 = _2235;  // [sem: expr_sat]
        }
        _2388 = _2387 * saturate(exp2(min(0.0f, (((_116 * 0.018666666f) + 0.13333334f) + (_2363 * ((_2134 / max(1e-07f, _2279)) - (_2134 / max(1e-07f, _2278)))))) * 1.442695f));
        _2389 = _2280 & -2;
        bool __defer_2386_2399 = false;
        if (!(_2389 == 6)) {
          bool __defer_2391_2401 = false;
          if ((((_81 == 33) && (_2280 == 33)) || (!(_81 == 33) && (and((_81 == 53), (_2280 == 53)))))) {
            __defer_2386_2399 = true;
          } else {
            __defer_2391_2401 = true;
          }
          if (__defer_2391_2401) {
            bool __defer_2401_2455 = false;
            if (!(or((_2280 == 52), (_2389 == 66))) || ((or((_2280 == 52), (_2389 == 66))) && (!(or((_1620 == 66), (_81 == 52)))))) {
              __defer_2401_2455 = true;
            } else {
              _2411 = _bufferSizeAndInvSize.x;
              _2412 = _bufferSizeAndInvSize.y;
              _2418 = __3__36__0__0__g_baseColor.Load(int3(((int)(_2411 * _2276)), ((int)(_2412 * _2277)), 0));  // [sem: _3__36__0__0__g_baseColor_load]
              _2424 = ((float)((uint)((uint)(((uint)((uint)(_2418.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2427 = ((float)((uint)((uint)(_2418.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2431 = ((float)((uint)((uint)(((uint)((uint)(_2418.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2432 = _2424 * _2424;
              _2433 = _2427 * _2427;
              _2434 = _2431 * _2431;
              _2466 = (saturate(1.0f - (dot(float3((((_2432 * 0.61312f) + (_2433 * 0.33951f)) + (_2434 * 0.04737f)), (((_2432 * 0.0702f) + (_2433 * 0.91636f)) + (_2434 * 0.01345f)), (((_2432 * 0.02062f) + (_2433 * 0.10958f)) + (_2434 * 0.8698f))), float3(0.212671f, 0.71516f, 0.072169f)) * 0.875f)) * _2388);
            }
            if (__defer_2401_2455) {
              if (!_171) {
                if ((uint)((int)((uint)((uint)(_2280)) + (uint)(-51))) < (uint)17) {
                  _2463 = saturate(_116 * 0.03125f);  // [sem: expr_sat]
                } else {
                  _2463 = 1.0f;  // [sem: expr_sat]
                }
                _2466 = (_2463 * _2388);
              } else {
                _2466 = _2388;
              }
            }
          }
        } else {
          __defer_2386_2399 = true;
        }
        if (__defer_2386_2399) {
          _2466 = (_2388 * 0.01f);
        }
      }
      _2470 = saturate(1.0f - _2466);  // [sem: expr_sat]
    } else {
      _2470 = 1.0f;  // [sem: expr_sat]
    }
    // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
    // Description: The native contact-shadow march is a short ray with very few steps, so it misses
    //              sub-pixel and small-scale occluders and leaves surface detail such as ground litter,
    //              pebbles, cloth folds and foliage sitting on the ground without any contact darkening.
    //              This calls the shared depth-bias micro detail shadow helper, which re-marches the
    //              depth buffer with a continuous thickness window instead of a binary hit test and
    //              returns a darkened contact value. The helper returns its input unchanged when
    //              Contact Micro Shadows is Off, so the vanilla shadow value is preserved.
    //              The stencil argument is the masked material id (raw depth byte & 127), matching the
    //              other variants and the mask the helper applies to the ids it samples. The raw byte
    //              carries flag bits above the id, so passing it unmasked made the helper's
    //              excluded-material list silently miss any pixel with a flag bit set. The whole
    //              region is gated on the same native shadow-evaluation condition that seeds the ray
    //              carriers: when that gate is skipped the carriers were never given real values, and
    //              the native composite below takes min(gateValue, contactValue). On that edge the native
    //              else-branch sets contactValue to exactly 1.0 and gateValue is <= 0, so the min returns the
    //              gate value and the helper result could not affect the output there. The same holds if
    //              gateValue is NaN: the native if/else still yields 1.0 and the min resolves to the non-NaN
    //              operand, so gating actually restores vanilla for that pixel, where the un-gated form would
    //              have marched with unseeded carriers and could have returned less than 1.0.
    if (_1610 > 0.0f) {
      _2470 = ApplyContactMicroDetailShadowPrevious(
          _2470,
          float2(_61, _62),
          _116,
          _81,
          float3(_rndxMicroDirX, _rndxMicroDirY, _rndxMicroDirZ),
          float3(_rndxMicroWorldPosX, _rndxMicroWorldPosY, _rndxMicroWorldPosZ),
          (MICRO_SHADOW_LAB_PREVIOUS != 0.f ? CONTACT_MICRO_DETAIL_STRENGTH : 0.f),
          (CONTACT_SHADOW_IS_FULL ? -0.022f : -0.025f),
          (CONTACT_SHADOW_IS_FULL ? 3.10f : 3.0f),
          CONTACT_MICRO_RANGE_NEAR,
          CONTACT_MICRO_RANGE_FAR,
          CONTACT_MICRO_THICKNESS_MULTIPLIER,
          CONTACT_MICRO_OCCLUSION_SCALE,
          CONTACT_MICRO_SELF_REJECT_PIXELS,
          2.0f,
          1.0f,
          1.0f);
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The micro detail shadow helper marches in screen space, so close to the frame border
      //              its ray walks out of the depth buffer, loses the occluders that would have been found
      //              there and produces an abrupt brightness seam along the edges of the image. This
      //              attenuates the helper's extra darkening toward the border, falling back to a
      //              half-strength blend at the outermost pixels so the transition is smooth. It only runs
      //              when a Contact Micro Shadows quality level is active, so the vanilla value is
      //              untouched when the feature is Off.
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f && _2470 < 1.0f) {
        float2 _rndxMicroScreenUV = float2((_61 + 0.5f) * _bufferSizeAndInvSize.z,
                                           (_62 + 0.5f) * _bufferSizeAndInvSize.w);
        float2 _rndxMicroEdgeDist = min(_rndxMicroScreenUV, 1.0f - _rndxMicroScreenUV);
        float _rndxMicroEdgeFade = saturate(min(_rndxMicroEdgeDist.x, _rndxMicroEdgeDist.y) * 10.0f);
        _2470 = lerp(lerp(1.0f, _2470, 0.5f), _2470, _rndxMicroEdgeFade);
      }
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
    // RenoDX: >>> [Patch: ContactMicroShadowsLab]
    // Description: The previous code above runs when it is selected; otherwise its tuning is off
    //              and the rebuilt helper adds its shadow here, per colour channel.
    float3 _labMicro = _2470;
    if (MICRO_SHADOW_LAB_PREVIOUS == 0.f && _1610 > 0.0f) {
      float4 _labColor = ApplyContactMicroDetailShadowColor(_2470, _1610, float2(_61, _62), _116, _81);
      _labMicro = _labColor.rgb;
      _2470 = _labColor.a;
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsLab]
    _2471 = min(_1610, _2470);
    _2488 = float(saturate((half)(half(min(_1610, _labMicro.r) * float(_1264)))));
    _2489 = float(saturate((half)(half(min(_1610, _labMicro.g) * float(_1265)))));
    _2490 = float(saturate((half)(half(min(_1610, _labMicro.b) * float(_1266)))));
    _2491 = saturate((1.0f - _555) + (exp2(log2(saturate(_1597)) * 0.45454544f) * _555));  // [sem: expr_sat]
  }
  __3__38__0__1__g_shadowColorResultUAV[int2(_59, _60)] = float4((half)(half(_2488)), (half)(half(_2489)), (half)(half(_2490)), (half)(half(_2491)));
}
