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
    // Description: Zero-initialized carrier variables for the contact-shadow ray direction used by
    //              the micro detail shadow helper later in this shader. The native direction
    //              temporaries they copy are only assigned inside the shadow-evaluation gate that
    //              follows; reading those raw temporaries at the helper call site outside the gate
    //              compiles to undefined values on the gate's skip edge (phi-undef in DXIL). The
    //              helper call is gated on the same condition, so the zero fallbacks are never
    //              actually marched; they exist so every control path carries defined values. The
    //              march origin needs no carrier in this variant because it comes from the shaded
    //              world position, which is computed before this gate. These are storage only and do
    //              not affect any native computation.
    float _rndxMicroDirX = 0.0f;
    float _rndxMicroDirY = 0.0f;
    float _rndxMicroDirZ = 0.0f;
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
  int _1507;
  float _1610;
  float _1611;
  half _1612;
  half _1613;
  half _1614;
  float _1697;
  float _1698;
  float _1699;
  int _1744;
  int _1780;
  float _1794;
  float _1807;
  int _1808;
  float _1899;
  float _1900;
  float _1901;
  float _1903;
  int _1904;
  float _1944;
  float _1945;
  float _1988;
  float _1989;
  float _1990;
  float _2090;
  float _2106;
  int _2278;
  float _2284;
  float _2296;
  float _2305;
  float _2306;
  float _2307;
  float _2455;
  float _2456;
  float _2457;
  float _2458;
  float _2459;
  int _2460;
  int _2461;
  float _2462;
  float _2463;
  bool _2530;
  int _2537;
  float _2562;
  int _2582;
  float _2583;
  float _2607;
  float _2608;
  float _2609;
  float _2610;
  float _2611;
  float _2615;
  float _2624;
  float _2625;
  float _2626;
  float _2627;
  int _2628;
  float _2709;
  float _2711;
  float _2735;
  float _2811;
  float _2814;
  float _2818;
  float _2836;
  float _2837;
  float _2838;
  float _2839;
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
  float _1111;
  float _1112;
  half4 _1121;
  float _1137;
  float _1138;
  half4 _1147;
  float _1163;
  float _1164;
  half4 _1173;
  float _1189;
  float _1190;
  half4 _1199;
  float _1215;
  float _1216;
  half4 _1225;
  float _1241;
  float _1242;
  half4 _1251;
  float _1267;
  float _1268;
  half4 _1277;
  float _1293;
  float _1294;
  half4 _1303;
  float _1319;
  float _1320;
  half4 _1329;
  float _1345;
  float _1346;
  half4 _1355;
  float _1371;
  float _1372;
  half4 _1381;
  float _1397;
  float _1398;
  half4 _1407;
  float _1413;
  float _1414;
  half _1469;
  half _1470;
  half _1471;
  float _1474;
  float _1475;
  float _1476;
  float _1477;
  float _1492;
  float _1493;
  float _1494;
  float _1495;
  float _1496;
  float _1508;
  float _1509;
  float _1516;
  float _1518;
  float _1522;
  float _1523;
  float _1524;
  float _1531;
  float _1547;
  float _1548;
  float _1569;
  float _1570;
  float _1591;
  float _1592;
  float _1603;
  float _1604;
  bool _1615;
  float _1617;
  float _1621;
  float _1622;
  float _1626;
  float _1633;
  bool _1634;
  float _1635;
  float _1636;
  float _1637;
  float _1640;
  float _1641;
  float _1642;
  float _1644;
  float _1645;
  float _1646;
  float _1648;
  float _1649;
  float _1650;
  float _1652;
  float _1653;
  float _1654;
  float _1669;
  float _1670;
  float _1671;
  float _1673;
  float _1674;
  float _1675;
  float _1677;
  float _1678;
  float _1679;
  float _1681;
  float _1682;
  float _1683;
  float _1712;
  float _1723;
  float _1724;
  float _1729;
  uint _1749;
  float _1762;
  float _1763;
  float _1765;
  float _1766;
  float _1767;
  float _1768;
  uint _1785;
  float _1788;
  float _1800;
  float _1801;
  float _1802;
  float _1804;
  int _1811;
  float _1820;
  float _1821;
  float _1837;
  int _1838;
  float _1842;
  float _1843;
  float _1844;
  float _1846;
  float _1847;
  float _1848;
  float _1850;
  float _1851;
  float _1852;
  float _1854;
  float _1855;
  float _1856;
  float _1871;
  float _1872;
  float _1873;
  float _1875;
  float _1876;
  float _1877;
  float _1879;
  float _1880;
  float _1881;
  float _1883;
  float _1884;
  float _1885;
  int _1907;
  float _1916;
  float _1917;
  float _1934;
  int _1935;
  float _1955;
  float _1958;
  int _1968;
  bool _1969;
  bool _1970;
  bool _1971;
  float _1972;
  float _1975;
  float _1979;
  float _1982;
  float _1983;
  float _1985;
  float _1986;
  int _1991;
  int _1995;
  uint _2001;
  int _2006;
  int _2011;
  int _2013;
  float _2014;
  float _2025;
  float _2026;
  float _2031;
  float _2046;
  float _2047;
  float _2051;
  float _2054;
  float _2057;
  float _2058;
  float _2060;
  float _2063;
  float _2064;
  float _2065;
  float _2066;
  float _2075;
  float _2079;
  float _2083;
  int _2084;
  float _2096;
  float _2118;
  bool _2119;
  float _2123;
  float _2134;
  uint _2145;
  uint _2153;
  uint _2161;
  uint _2169;
  uint _2177;
  uint _2185;
  uint _2193;
  uint _2201;
  uint _2209;
  uint _2217;
  uint _2225;
  uint _2233;
  uint _2241;
  uint _2249;
  uint _2257;
  uint _2265;
  float _2300;
  float _2308;
  float _2309;
  float _2310;
  float _2312;
  float _2314;
  float _2316;
  float _2318;
  float _2322;
  float _2325;
  float _2329;
  float _2333;
  float _2335;
  float _2336;
  float _2337;
  float _2338;
  float _2340;
  float _2341;
  float _2342;
  float _2343;
  float _2345;
  float _2346;
  float _2347;
  float _2348;
  float _2350;
  float _2351;
  float _2352;
  float _2353;
  float _2365;
  float _2369;
  float _2373;
  float _2374;
  float _2375;
  float _2391;
  float _2392;
  float _2393;
  float _2394;
  float _2398;
  float _2399;
  float _2402;
  float _2413;
  float _2414;
  float _2420;
  float _2421;
  float _2433;
  float _2434;
  float _2436;
  float _2438;
  float _2439;
  float _2446;
  float _2453;
  uint _2472;
  int _2474;
  float _2477;
  int _2478;
  bool _2479;
  float _2480;
  float _2482;
  float _2484;
  float _2487;
  bool _2491;
  int _2492;
  float _2564;
  float _2567;
  int _2612;
  bool _2632;
  float _2646;
  float _2647;
  float _2649;
  float _2650;
  float _2651;
  float _2652;
  float _2654;
  float _2655;
  float _2656;
  float _2657;
  float _2659;
  float _2660;
  float _2661;
  float _2662;
  float _2664;
  float _2665;
  float _2666;
  float _2667;
  float _2683;
  bool _2700;
  float _2736;
  int _2737;
  float _2759;
  float _2760;
  uint4 _2766;
  float _2772;
  float _2775;
  float _2779;
  float _2780;
  float _2781;
  float _2782;
  float _2819;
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
  // RenoDX: >>> [Patch: ConnectedPatchEnvelope] [Version: 1.16.00]
  // Description: Per-pixel connected-patch relief state. Evaluated lazily at most once, and only
  // if the far march produces a suppression candidate, so pixels without one pay nothing.
  bool _rndxCpeReady = false;
  bool _rndxCpeEst = false;
  float _rndxCpeE = 0.0f;
  // RenoDX: <<< [Patch: ConnectedPatchEnvelope]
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
    _2836 = _111;
    _2837 = _111;
    _2838 = _111;
    _2839 = _111;  // [sem: expr_sat]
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
      _1492 = _shadowSizeAndInvSize.z;
      _1493 = _shadowSizeAndInvSize.w;
      _1494 = _27[min((uint)(_828), 1u)];
      _1495 = _28[min((uint)(_828), 1u)];
      _1496 = _29[min((uint)(_828), 1u)];
      if (_966) {
        _1507 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_964)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_964)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_964)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_956))));
      } else {
        _1507 = _956;
      }
      _1508 = _1492 * 2.0f;
      _1509 = _1493 * 2.0f;
      _1516 = _1492 * 2.3841858e-07f;
      _1518 = _1493 * 2.3841858e-07f;
      _1522 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1507)) * (uint)(48271))) & 16777215)))) * _1516) - _1508) + _1494;
      _1523 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1507)) * (uint)(-1964877855))) & 16777215)))) * _1518) - _1509) + _1495;
      _1524 = (float)((uint)((uint)(_828)));
      _1531 = _1496 - _826;
      _1547 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1507)) * (uint)(-856141137))) & 16777215)))) * _1516) - _1508) + _1494;
      _1548 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1507)) * (uint)(-613502015))) & 16777215)))) * _1518) - _1509) + _1495;
      _1569 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1507)) * (uint)(-556260145))) & 16777215)))) * _1516) - _1508) + _1494;
      _1570 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1507)) * (uint)(902075297))) & 16777215)))) * _1518) - _1509) + _1495;
      _1591 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1507)) * (uint)(1698214639))) & 16777215)))) * _1516) - _1508) + _1494;
      _1592 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1507)) * (uint)(773027713))) & 16777215)))) * _1518) - _1509) + _1495;
      _1603 = (((saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1547, _1548, _1524), _1531)).x)) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1522, _1523, _1524), _1531)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1569, _1570, _1524), _1531)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1591, _1592, _1524), _1531)).x))) * 0.25f;
      _1604 = (((max(0.0f, (_1496 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1547, _1548, _1524), 0.0f))).x))) + max(0.0f, (_1496 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1522, _1523, _1524), 0.0f))).x)))) + max(0.0f, (_1496 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1569, _1570, _1524), 0.0f))).x)))) + max(0.0f, (_1496 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1591, _1592, _1524), 0.0f))).x)))) * 0.25f;
      _1610 = saturate(_1603 * _1603);  // [sem: expr_sat]
      _1611 = saturate(_1604 * _1604);  // [sem: expr_sat]
      _1612 = 1.0h;
      _1613 = 1.0h;
      _1614 = 1.0h;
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
      _1111 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(144866575))) & 16777215)))) * _997) - _989) + _970;
      _1112 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(647683937))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1121 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1111, _1112, _1005), 0.0f);
      _1137 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1284375343))) & 16777215)))) * _997) - _989) + _970;
      _1138 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(229264193))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1147 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1137, _1138, _1005), 0.0f);
      _1163 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1318861489))) & 16777215)))) * _997) - _989) + _970;
      _1164 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1537293089))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1173 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1163, _1164, _1005), 0.0f);
      _1189 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1770241169))) & 16777215)))) * _997) - _989) + _970;
      _1190 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1357852417))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1199 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1189, _1190, _1005), 0.0f);
      _1215 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-601883249))) & 16777215)))) * _997) - _989) + _970;
      _1216 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1947444961))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1225 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1215, _1216, _1005), 0.0f);
      _1241 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1166504879))) & 16777215)))) * _997) - _989) + _970;
      _1242 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1335763649))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1251 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1241, _1242, _1005), 0.0f);
      _1267 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1696913969))) & 16777215)))) * _997) - _989) + _970;
      _1268 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1882071713))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1277 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1267, _1268, _1005), 0.0f);
      _1293 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1959554065))) & 16777215)))) * _997) - _989) + _970;
      _1294 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1569511807))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1303 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1293, _1294, _1005), 0.0f);
      _1319 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1318665743))) & 16777215)))) * _997) - _989) + _970;
      _1320 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1898753633))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1329 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1319, _1320, _1005), 0.0f);
      _1345 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(134521903))) & 16777215)))) * _997) - _989) + _970;
      _1346 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-483771839))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1355 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1345, _1346, _1005), 0.0f);
      _1371 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-413252017))) & 16777215)))) * _997) - _989) + _970;
      _1372 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(2034977313))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1381 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1371, _1372, _1005), 0.0f);
      _1397 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(192849007))) & 16777215)))) * _997) - _989) + _970;
      _1398 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1820286465))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1407 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1397, _1398, _1005), 0.0f);
      _1413 = (((((((((((((((saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1033, _1034, _1005), _1012)).x)) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1003, _1004, _1005), _1012)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1059, _1060, _1005), _1012)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1085, _1086, _1005), _1012)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1111, _1112, _1005), _1012)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1137, _1138, _1005), _1012)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1163, _1164, _1005), _1012)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1189, _1190, _1005), _1012)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1215, _1216, _1005), _1012)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1241, _1242, _1005), _1012)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1267, _1268, _1005), _1012)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1293, _1294, _1005), _1012)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1319, _1320, _1005), _1012)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1345, _1346, _1005), _1012)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1371, _1372, _1005), _1012)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1397, _1398, _1005), _1012)).x))) * 0.0625f;
      _1414 = (((((((((((((((max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1033, _1034, _1005), 0.0f))).x))) + max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1003, _1004, _1005), 0.0f))).x)))) + max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1059, _1060, _1005), 0.0f))).x)))) + max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1085, _1086, _1005), 0.0f))).x)))) + max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1111, _1112, _1005), 0.0f))).x)))) + max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1137, _1138, _1005), 0.0f))).x)))) + max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1163, _1164, _1005), 0.0f))).x)))) + max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1189, _1190, _1005), 0.0f))).x)))) + max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1215, _1216, _1005), 0.0f))).x)))) + max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1241, _1242, _1005), 0.0f))).x)))) + max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1267, _1268, _1005), 0.0f))).x)))) + max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1293, _1294, _1005), 0.0f))).x)))) + max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1319, _1320, _1005), 0.0f))).x)))) + max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1345, _1346, _1005), 0.0f))).x)))) + max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1371, _1372, _1005), 0.0f))).x)))) + max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1397, _1398, _1005), 0.0f))).x)))) * 0.0625f;
      _1469 = half(float(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)((half)(_1043.x) + (half)(_1019.x))) + (half)(_1069.x))) + (half)(_1095.x))) + (half)(_1121.x))) + (half)(_1147.x))) + (half)(_1173.x))) + (half)(_1199.x))) + (half)(_1225.x))) + (half)(_1251.x))) + (half)(_1277.x))) + (half)(_1303.x))) + (half)(_1329.x))) + (half)(_1355.x))) + (half)(_1381.x))) + ((half)((half)(_1407.x) * 2.0h))) * 0.05882353f);
      _1470 = half(float(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)((half)(_1043.y) + (half)(_1019.y))) + (half)(_1069.y))) + (half)(_1095.y))) + (half)(_1121.y))) + (half)(_1147.y))) + (half)(_1173.y))) + (half)(_1199.y))) + (half)(_1225.y))) + (half)(_1251.y))) + (half)(_1277.y))) + (half)(_1303.y))) + (half)(_1329.y))) + (half)(_1355.y))) + (half)(_1381.y))) + ((half)((half)(_1407.y) * 2.0h))) * 0.05882353f);
      _1471 = half(float(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)((half)(_1043.z) + (half)(_1019.z))) + (half)(_1069.z))) + (half)(_1095.z))) + (half)(_1121.z))) + (half)(_1147.z))) + (half)(_1173.z))) + (half)(_1199.z))) + (half)(_1225.z))) + (half)(_1251.z))) + (half)(_1277.z))) + (half)(_1303.z))) + (half)(_1329.z))) + (half)(_1355.z))) + (half)(_1381.z))) + ((half)((half)(_1407.z) * 2.0h))) * 0.05882353f);
      if (_828 == 1) {
        _1474 = float(_1469);
        _1475 = float(_1470);
        _1476 = float(_1471);
        _1477 = -0.0f - _713;
        _1610 = _1413;  // [sem: expr_sat]
        _1611 = _1414;  // [sem: expr_sat]
        _1612 = (half)(half((_1474 + _713) + (_1474 * _1477)));
        _1613 = (half)(half((_1475 + _713) + (_1475 * _1477)));
        _1614 = (half)(half((_1476 + _713) + (_1476 * _1477)));
      } else {
        _1610 = _1413;  // [sem: expr_sat]
        _1611 = _1414;  // [sem: expr_sat]
        _1612 = _1469;
        _1613 = _1470;
        _1614 = _1471;
      }
    }
    _1615 = (_827 != 0);
    _1617 = min(_555, select(_1615, _1610, 1.0f));
    _1621 = select((_711 != 0), select(_1615, (_1611 * 400.0f), 4e+06f), 1.0f);
    _1622 = _1621 + 0.98f;
    if (_171) {
      _1626 = _nearFieldShadowFlag.x;
      [branch]
      if (_1626 > 0.0f) {
        _1633 = _shadowAOParams.w;
        _1634 = (_1633 > 0.0f);
        _1635 = _153 + (_104 * 0.001f);
        _1636 = _154 + (_105 * 0.001f);
        _1637 = _155 + (_106 * 0.001f);
        if (_1634) {
          _1640 = _nearFieldShadowViewProjCompacted[0].x;
          _1641 = _nearFieldShadowViewProjCompacted[1].x;
          _1642 = _nearFieldShadowViewProjCompacted[2].x;
          _1644 = _nearFieldShadowViewProjCompacted[0].y;
          _1645 = _nearFieldShadowViewProjCompacted[1].y;
          _1646 = _nearFieldShadowViewProjCompacted[2].y;
          _1648 = _nearFieldShadowViewProjCompacted[0].z;
          _1649 = _nearFieldShadowViewProjCompacted[1].z;
          _1650 = _nearFieldShadowViewProjCompacted[2].z;
          _1652 = _nearFieldShadowViewProjCompacted[0].w;
          _1653 = _nearFieldShadowViewProjCompacted[1].w;
          _1654 = _nearFieldShadowViewProjCompacted[2].w;
          _1697 = (mad(_1648, _1637, mad(_1644, _1636, (_1640 * _1635))) + _1652);
          _1698 = (mad(_1649, _1637, mad(_1645, _1636, (_1641 * _1635))) + _1653);
          _1699 = (mad(_1650, _1637, mad(_1646, _1636, (_1642 * _1635))) + _1654);
        } else {
          _1669 = _nearFieldShadowViewProj[0].x;
          _1670 = _nearFieldShadowViewProj[1].x;
          _1671 = _nearFieldShadowViewProj[2].x;
          _1673 = _nearFieldShadowViewProj[0].y;
          _1674 = _nearFieldShadowViewProj[1].y;
          _1675 = _nearFieldShadowViewProj[2].y;
          _1677 = _nearFieldShadowViewProj[0].z;
          _1678 = _nearFieldShadowViewProj[1].z;
          _1679 = _nearFieldShadowViewProj[2].z;
          _1681 = _nearFieldShadowViewProj[0].w;
          _1682 = _nearFieldShadowViewProj[1].w;
          _1683 = _nearFieldShadowViewProj[2].w;
          _1697 = (mad(_1677, _1637, mad(_1673, _1636, (_1669 * _1635))) + _1681);
          _1698 = (mad(_1678, _1637, mad(_1674, _1636, (_1670 * _1635))) + _1682);
          _1699 = (mad(_1679, _1637, mad(_1675, _1636, (_1671 * _1635))) + _1683);
        }
        if (!or(or(or((_1697 < -1.0f), (_1697 > 1.0f)), or((_1698 < -1.0f), (_1698 > 1.0f))), or((_1699 < 0.0f), (_1699 > 1.0f)))) {
          _1712 = (float)((uint)((uint)(_168)));
          _1723 = (frac(((_1712 * 92.0f) + _61) * 0.0078125f) * 128.0f) + -64.34062f;
          _1724 = (frac(((_1712 * 71.0f) + _62) * 0.0078125f) * 128.0f) + -72.46562f;
          _1729 = frac(dot(float3((_1723 * _1723), (_1724 * _1724), (_1724 * _1723)), float3(20.390625f, 60.703125f, 2.4281209f)));
          if (_966) {
            _1744 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_964)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_964)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_964)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_956))));
          } else {
            _1744 = _956;
          }
          _1749 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_1744)) * (uint)(48271))) & 16777215)))) * 3.8146377e-06f);
          _1762 = (frac((((float)((uint)((uint)(_1749)))) * 0.015625f) + (((float)((uint)((uint)(((int)((uint)(_1729 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f)) * 2.0f) + -1.0f;
          _1763 = (((float)((uint)((uint)(reversebits(_1749) ^ ((int)((uint)(_1729 * 2.8747837e+08f))))))) * 4.656613e-10f) + -1.0f;
          _1765 = rsqrt(dot(float2(_1762, _1763), float2(_1762, _1763)));  // [sem: invLength]
          _1766 = _1765 * _1762;
          _1767 = _1763 * _1765;
          _1768 = -0.0f - _1767;
          if (_966) {
            _1780 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_964)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_964)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_964)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_956))));
          } else {
            _1780 = _956;
          }
          _1785 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_1780)) * (uint)(48271))) & 16777215)))) * 9.5307826e-07f);
          if (_1634) {
            _1788 = _nearFieldShadowBoundsMax.w;
            _1794 = max(3.0517578e-05f, (min(0.0003f, (_1788 * 0.00048828125f)) / _1788));
          } else {
            _1794 = 0.00048828125f;
          }
          _1807 = 0.0f;
          _1808 = 0;
          while(true) {
            _1811 = ((int)((uint)((uint)((uint)(_1808)) << 2) + (uint)((uint)(_1785)))) & 15;
            _1820 = (_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1811)) * (uint)(2))))), 31u)]) * _1794;
            _1821 = (_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1811)) * (uint)(2))))), 31u)]) * _1794;
            _1837 = (1.0f - ((__3__36__0__0__g_nearFieldShadowDepth.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float2((((_1697 * 0.5f) + 0.5f) + mad(_1767, _1821, (_1820 * _1766))), ((0.5f - (_1698 * 0.5f)) + mad(_1766, _1821, (_1820 * _1768)))), (_1699 + -4e-05f))).x)) + _1807;
            _1838 = (int)(_1808) + (int)(1);
            if (!(_1838 == 4)) {
              _1807 = _1837;
              _1808 = _1838;
              continue;
            }
            break;
            break;
          }
          _1800 = _153 - (_104 * 0.012f);
          _1801 = _154 - (_105 * 0.012f);
          _1802 = _155 - (_106 * 0.012f);
          _1804 = _shadowAOParams.w;
          if (_1804 > 0.0f) {
            _1842 = _nearFieldShadowViewProjCompacted[0].x;
            _1843 = _nearFieldShadowViewProjCompacted[1].x;
            _1844 = _nearFieldShadowViewProjCompacted[2].x;
            _1846 = _nearFieldShadowViewProjCompacted[0].y;
            _1847 = _nearFieldShadowViewProjCompacted[1].y;
            _1848 = _nearFieldShadowViewProjCompacted[2].y;
            _1850 = _nearFieldShadowViewProjCompacted[0].z;
            _1851 = _nearFieldShadowViewProjCompacted[1].z;
            _1852 = _nearFieldShadowViewProjCompacted[2].z;
            _1854 = _nearFieldShadowViewProjCompacted[0].w;
            _1855 = _nearFieldShadowViewProjCompacted[1].w;
            _1856 = _nearFieldShadowViewProjCompacted[2].w;
            _1899 = (mad(_1850, _1802, mad(_1846, _1801, (_1842 * _1800))) + _1854);
            _1900 = (mad(_1851, _1802, mad(_1847, _1801, (_1843 * _1800))) + _1855);
            _1901 = (mad(_1852, _1802, mad(_1848, _1801, (_1844 * _1800))) + _1856);
          } else {
            _1871 = _nearFieldShadowViewProj[0].x;
            _1872 = _nearFieldShadowViewProj[1].x;
            _1873 = _nearFieldShadowViewProj[2].x;
            _1875 = _nearFieldShadowViewProj[0].y;
            _1876 = _nearFieldShadowViewProj[1].y;
            _1877 = _nearFieldShadowViewProj[2].y;
            _1879 = _nearFieldShadowViewProj[0].z;
            _1880 = _nearFieldShadowViewProj[1].z;
            _1881 = _nearFieldShadowViewProj[2].z;
            _1883 = _nearFieldShadowViewProj[0].w;
            _1884 = _nearFieldShadowViewProj[1].w;
            _1885 = _nearFieldShadowViewProj[2].w;
            _1899 = (mad(_1879, _1802, mad(_1875, _1801, (_1871 * _1800))) + _1883);
            _1900 = (mad(_1880, _1802, mad(_1876, _1801, (_1872 * _1800))) + _1884);
            _1901 = (mad(_1881, _1802, mad(_1877, _1801, (_1873 * _1800))) + _1885);
          }
          _1903 = 0.0f;
          _1904 = 0;
          while(true) {
            _1907 = ((int)((uint)((uint)((uint)(_1904)) << 2) + (uint)((uint)(_1785)))) & 15;
            _1916 = (_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1907)) * (uint)(2))))), 31u)]) * _1794;
            _1917 = (_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1907)) * (uint)(2))))), 31u)]) * _1794;
            _1934 = max(0.0f, (_1901 - ((__3__36__0__0__g_nearFieldShadowDepth.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_1899 * 0.5f) + 0.5f) + mad(_1767, _1917, (_1916 * _1766))), ((0.5f - (_1900 * 0.5f)) + mad(_1766, _1917, (_1916 * _1768)))), 0.0f)).x))) + _1903;
            _1935 = (int)(_1904) + (int)(1);
            if (!(_1935 == 4)) {
              _1903 = _1934;
              _1904 = _1935;
              continue;
            }
            break;
            break;
          }
          _1944 = min(_1617, (_1837 * 0.25f));
          _1945 = max((select(_171, _1622, _1621) + -0.98f), max(0.002f, (_1934 * 25.0f)));
        } else {
          _1944 = _1617;
          _1945 = _1622;
        }
      } else {
        _1944 = _1617;
        _1945 = _1622;
      }
    } else {
      _1944 = _1617;
      _1945 = _1621;
    }
    _1955 = _shadowAOParams.x;
    _1958 = (_1944 - (_1955 * _1944)) + _1955;
    [branch]
    if (_1958 > 0.0f) {
      _1968 = _77 & 126;
      _1969 = (_1968 == 64);
      _1970 = (_81 == 66);
      _1971 = or(_1969, _1970);
      _1972 = select(_1971, 2.0f, 4.0f);
      _1975 = _sunDirection.y;
      bool __branch_chain_1967;
      if (_1975 > 0.0f) {
        __branch_chain_1967 = true;
      } else {
        _1979 = _moonDirection.y;
        if (_1975 > _1979) {
          __branch_chain_1967 = true;
        } else {
          __branch_chain_1967 = false;
        }
      }
      if (__branch_chain_1967) {
        _1982 = _sunDirection.x;
        _1983 = _sunDirection.z;
        _1988 = _1982;
        _1989 = _1975;
        _1990 = _1983;
      } else {
        _1985 = _moonDirection.x;
        _1986 = _moonDirection.z;
        _1988 = _1985;
        _1989 = _1979;
        _1990 = _1986;
      }
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Seeds the contact-shadow ray direction carriers with the dominant light direction
      //              the native path just selected. Runs on the main path of the native
      //              shadow-evaluation gate, so the carriers hold the native values on every path that
      //              can reach the micro detail helper call (which is gated on the same condition).
      //              This block only copies values and changes no native result.
      _rndxMicroDirX = _1988;
      _rndxMicroDirY = _1989;
      _rndxMicroDirZ = _1990;
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _1991 = _59 & 3;
      _1995 = _60 & 3;
      _2001 = (uint)((uint)((uint)(_168)) * (uint)(1551)) + (uint)((uint)((int)(((int)((int)((int)(_1995) << 1) | (int)(_1995)) << 1) & 10) | (int)(((int)((int)(_1991) << 1) | (int)(_1991)) & 5)));
      _2006 = (int)(((int)((uint)((uint)(_2001)) << 2)) & -858993460) | (int)(((uint)((uint)(_2001)) >> 2) & 858993459);
      _2011 = (int)(((int)((uint)((uint)(_2006)) << 1)) & 10) | (int)(((uint)((uint)(_2006)) >> 1) & 21);
      _2013 = _frameNumber.x;
      _2014 = (float)((uint)((uint)(_2013)));
      _2025 = (frac(((_2014 * 92.0f) + _61) * 0.0078125f) * 128.0f) + -64.34062f;
      _2026 = (frac(((_2014 * 71.0f) + _62) * 0.0078125f) * 128.0f) + -72.46562f;
      _2031 = frac(dot(float3((_2025 * _2025), (_2026 * _2026), (_2026 * _2025)), float3(20.390625f, 60.703125f, 2.4281209f)));
      _2046 = _shadowAOParams.z;
      _2047 = frac((((float)((uint)((uint)(((int)((uint)(_2031 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_2011)))) * 0.03125f)) * 6.2831855f;
      _2051 = (((1.0f - _2046) * 2.3283064e-10f) * ((float)((uint)((uint)(reversebits(_2011) ^ ((int)((uint)(_2031 * 2.8747837e+08f)))))))) + _2046;
      _2054 = sqrt(1.0f - (_2051 * _2051));
      _2057 = cos(_2047) * _2054;
      _2058 = sin(_2047) * _2054;
      _2060 = select((_1990 >= 0.0f), 1.0f, -1.0f);
      _2063 = -0.0f - (1.0f / (_2060 + _1990));
      _2064 = _1989 * _2063;
      _2065 = _2064 * _1988;
      _2066 = _2060 * _1988;
      _2075 = mad(_2051, _1988, mad(_2058, _2065, ((((_2066 * _1988) * _2063) + 1.0f) * _2057)));
      _2079 = mad(_2051, _1989, mad(_2058, (_2060 + (_2064 * _1989)), ((_2057 * _2060) * _2065)));
      _2083 = mad(_2051, _1990, mad(_2058, (-0.0f - _1989), (-0.0f - (_2066 * _2057))));
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla contact-shadow ray direction is the sun/moon direction rotated onto a
      //              randomly sampled cone that changes every frame, which the shadow denoiser is expected
      //              to resolve. Contact Micro Shadows adds extra sub-pixel occlusion on top of this march,
      //              and the per-frame cone wobble makes that added detail crawl and shimmer between frames.
      //              While any Contact Micro Shadows quality level is active this substitutes the unrotated
      //              light direction so the added detail is temporally stable; with the feature Off the
      //              vanilla jittered direction is left untouched.
      if (CONTACT_SHADOW_STABLE_DIRECTION == 1.f) {
        _2075 = _1988;
        _2079 = _1989;
        _2083 = _1990;
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _2084 = select(_1969, 10, 8);
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      // Description: The game's sample count is also its unit for the ray's shortest length (a step is never under
      //              one pixel), the first sample's distance and the hit fade. With the raised count those units
      //              shrank: rays shorter than the count were stretched to it and every pixel's first sample sat
      //              on its neighbouring texel, a one-pixel depth test that the per-frame jitter flips on stone
      //              relief. The raised count now only adds samples between the game's own, at most one per
      //              pixel of ray, and the start and fade stay in the game's steps. Off with Displaced Surface
      //              Flicker Fix off; with the tuning off the count is the game's and nothing changes.
      int _rndxMarchNativeCount = _2084;
      float _rndxMarchUnit = 1.0f;
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla screen-space contact-shadow ray takes only 8 or 10 march steps depending
      //              on the material class, which undersamples thin and small occluders and leaves gaps in
      //              the contact darkening. While a Contact Micro Shadows quality level is active this
      //              raises the step count toward 16 in proportion to the selected quality; with the
      //              feature Off the vanilla step count is used unchanged.
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f) {
        _2084 = (int)(lerp(float(_2084), 16.0f, CONTACT_SHADOW_MARCH_BLEND) + 0.5f);
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_171) {
        _2090 = min(0.5f, ((_116 * 0.0025f) + 0.25f));
      } else {
        _2090 = 1.0f;
      }
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Sets how far along the light direction the contact shadow is allowed to march.
      //              Vanilla caps this path at a 0.01 world-space reach, which is too short to pick up
      //              contact occlusion from anything larger than immediate sub-pixel detail. The lerp
      //              extends the reach toward 0.05 in proportion to the Contact Micro Shadows quality; at
      //              the Off value the lerp returns the vanilla 0.01 exactly, leaving the march unchanged.
      _2096 = ((abs(_1989) * (select(_1971, 12.0f, 2.0f) - _1972)) + _1972) * select(_171, lerp(0.01f, 0.05f, CONTACT_SHADOW_REACH_BLEND), 0.1f);
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_171) {
        _2106 = max((_116 * select(or((_81 == 40), ((uint)((int)(_81) + (int)(-11)) < (uint)9)), 0.008f, 0.03f)), _2096);
      } else {
        _2106 = _2096;
      }
      _2118 = _terrainNormalParams.z;
      _2119 = (_2118 > 0.0f);
      if (_2119) {
        _2123 = (float)((uint)((uint)(((int)((uint)((uint)(_2013)) * (uint)(73))) & 255)));
        _2284 = frac(frac(dot(float2(((_2123 * 32.665f) + _61), ((_2123 * 11.815f) + _62)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
      } else {
        _2134 = _bufferSizeAndInvSize.x;
        _2145 = (uint)((uint)((_2134 * _62) + _61)) + (uint)((uint)((((int)((uint)((uint)((uint)(_2013)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2013)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_2013)) >> 5) + (int)(-939442524))));
        _2153 = (uint)((uint)((((int)((uint)((uint)((uint)(_2145)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2145)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_2145)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2013));
        _2161 = (uint)((uint)((((int)((uint)((uint)((uint)(_2153)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2153)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_2153)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2145));
        _2169 = (uint)((uint)((((int)((uint)((uint)((uint)(_2161)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2161)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_2161)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2153));
        _2177 = (uint)((uint)((((int)((uint)((uint)((uint)(_2169)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2169)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_2169)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2161));
        _2185 = (uint)((uint)((((int)((uint)((uint)((uint)(_2177)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2177)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_2177)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2169));
        _2193 = (uint)((uint)((((int)((uint)((uint)((uint)(_2185)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2185)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_2185)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2177));
        _2201 = (uint)((uint)((((int)((uint)((uint)((uint)(_2193)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2193)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_2193)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2185));
        _2209 = (uint)((uint)((((int)((uint)((uint)((uint)(_2201)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2201)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_2201)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2193));
        _2217 = (uint)((uint)((((int)((uint)((uint)((uint)(_2209)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2209)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_2209)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2201));
        _2225 = (uint)((uint)((((int)((uint)((uint)((uint)(_2217)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2217)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_2217)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2209));
        _2233 = (uint)((uint)((((int)((uint)((uint)((uint)(_2225)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2225)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_2225)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2217));
        _2241 = (uint)((uint)((((int)((uint)((uint)((uint)(_2233)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2233)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_2233)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2225));
        _2249 = (uint)((uint)((((int)((uint)((uint)((uint)(_2241)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2241)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_2241)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2233));
        _2257 = (uint)((uint)((((int)((uint)((uint)((uint)(_2249)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2249)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_2249)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2241));
        _2265 = (uint)((uint)((((int)((uint)((uint)((uint)(_2257)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2257)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_2257)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2249));
        if ((_2257 & 16777215) == 0) {
          _2278 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_2265)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2265)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_2265)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2257))));
        } else {
          _2278 = _2257;
        }
        _2284 = (((float)((uint)((uint)(((int)((uint)((uint)(_2278)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f);
      }
      if (and((_81 == 15), (!or(_1970, and((_81 != 15), ((uint)((int)(_81) + (int)(-12)) < (uint)7)))))) {
        // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
        // Description: The contact ray's first sample is offset by a per-pixel random value scaled by this
        //              factor, so neighbouring pixels start at different distances and the march dithers
        //              instead of banding. On this depth-faded material branch vanilla scales the random by
        //              up to 10 units, which pushes the first sample past small nearby occluders and loses
        //              their contact darkening entirely. The lerp pulls the start scale toward 2 as the
        //              Contact Micro Shadows quality rises; at the Off value it returns the vanilla scale
        //              exactly.
        _2296 = ((lerp((10.0f - (saturate(_116 * 0.001f) * 9.0f)), 2.0f, CONTACT_SHADOW_START_BLEND)) * _2284);
        // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      } else {
        _2296 = _2284;
      }
      if (!_2119) {
        _2300 = saturate(_116 * 0.0625f) * 0.05f;
        _2305 = (_2300 * _104);
        _2306 = (_2300 * _105);
        _2307 = (_2300 * _106);
      } else {
        _2305 = 0.0f;
        _2306 = 0.0f;
        _2307 = 0.0f;
      }
      _2308 = _2305 + _153;
      _2309 = _2306 + _154;
      _2310 = _2307 + _155;
      _2312 = _viewRelative[2].x;
      _2314 = _viewRelative[2].y;
      _2316 = _viewRelative[2].z;
      _2318 = _viewRelative[2].w;
      _2322 = mad(_2316, _2310, mad(_2314, _2309, (_2312 * _2308))) + _2318;
      _2325 = mad(_2316, _2083, mad(_2314, _2079, (_2312 * _2075)));
      _2329 = _nearFarProj.x;
      _2333 = select((((_2325 * _2106) + _2322) < _2329), ((_2329 - _2322) / _2325), _2106);
      _2335 = _viewProjRelative[0].x;
      _2336 = _viewProjRelative[1].x;
      _2337 = _viewProjRelative[2].x;
      _2338 = _viewProjRelative[3].x;
      _2340 = _viewProjRelative[0].y;
      _2341 = _viewProjRelative[1].y;
      _2342 = _viewProjRelative[2].y;
      _2343 = _viewProjRelative[3].y;
      _2345 = _viewProjRelative[0].z;
      _2346 = _viewProjRelative[1].z;
      _2347 = _viewProjRelative[2].z;
      _2348 = _viewProjRelative[3].z;
      _2350 = _viewProjRelative[0].w;
      _2351 = _viewProjRelative[1].w;
      _2352 = _viewProjRelative[2].w;
      _2353 = _viewProjRelative[3].w;
      _2365 = mad(_2347, _2310, mad(_2342, _2309, (_2337 * _2308))) + _2352;
      _2369 = mad(_2348, _2310, mad(_2343, _2309, (_2338 * _2308))) + _2353;
      _2373 = (_2333 * _2075) + _2308;
      _2374 = (_2333 * _2079) + _2309;
      _2375 = (_2333 * _2083) + _2310;
      _2391 = mad(_2348, _2375, mad(_2343, _2374, (_2338 * _2373))) + _2353;
      _2392 = (mad(_2345, _2310, mad(_2340, _2309, (_2335 * _2308))) + _2350) / _2369;
      _2393 = (mad(_2346, _2310, mad(_2341, _2309, (_2336 * _2308))) + _2351) / _2369;
      _2394 = _2365 / _2369;
      _2398 = ((mad(_2345, _2375, mad(_2340, _2374, (_2335 * _2373))) + _2350) / _2391) - _2392;
      _2399 = ((mad(_2346, _2375, mad(_2341, _2374, (_2336 * _2373))) + _2351) / _2391) - _2393;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      if (DISPLACED_DEPTH_FLICKER_FIX != 0.f && _2084 > _rndxMarchNativeCount) {
        float _rndxRayPx = max(((_829 * 0.5f) * abs(_2398)), ((_830 * 0.5f) * abs(_2399)));
        _2084 = (int)clamp(floor(_rndxRayPx), float(_rndxMarchNativeCount), float(_2084));
        _rndxMarchUnit = float(_rndxMarchNativeCount) / float(_2084);
      }
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _2402 = 1.0f / ((float)((uint)((uint)(_2084))));
      _2413 = max(_2402, (1.0f / min(1.0f, (max(((_829 * 0.5f) * abs(_2398)), ((_830 * 0.5f) * abs(_2399))) * _2402))));
      _2414 = _2413 * (((mad(_2347, _2375, mad(_2342, _2374, (_2337 * _2373))) + _2352) / _2391) - _2394);
      _2420 = _proj[2].z;
      _2421 = _proj[3].z;
      _2433 = ((_2090 * 0.5f) * max(abs(_2414), (_2394 - ((mad(_2420, _116, 0.0f) + _2365) / (mad(_2421, _116, 0.0f) + _2369))))) * max(0.0625f, _2402);
      _2434 = _2413 * _2402;
      _2436 = (_2398 * 0.5f) * _2434;
      _2438 = (_2399 * -0.5f) * _2434;
      _2439 = _2414 * _2402;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      _2446 = max(_2296 / _rndxMarchUnit, (1.0f / max((abs(_2436) * _829), (abs(_2438) * _830))));
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _2453 = 0.5f / _829;
      _2455 = (((_2392 * 0.5f) + 0.5f) + (_2446 * _2436));
      _2456 = ((0.5f - (_2393 * 0.5f)) + (_2446 * _2438));
      _2457 = ((_2446 * _2439) + _2394);
      _2458 = _2296;
      // [sem: expr_sat]
      _2459 = saturate(((_116 * 0.01f) * (1.0f - saturate(dot(float3(_104, _105, _106), float3((-0.0f - (_153 * _157)), (-0.0f - (_154 * _157)), (-0.0f - (_155 * _157))))))) + 0.01f);
      _2460 = 0;
      _2461 = 0;
      _2462 = 0.0f;
      _2463 = 0.0f;
      // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
      // Description: Builds camera- and light-facing receiver tangent-plane slopes once for the far contact
      // march. The plane is anchored to the receiver's stored device depth, making receiver identity exact
      // while leaving cross-class and degenerate-plane samples on the native path.
      // This body reconstructs position as M . v (row dots), so the plane is transformed with the
      // transpose - column dots. Verify this against the native position reconstruction after any
      // decompiler change; the two conventions are silent mirror images of each other.
      float _rndxSiPlaneW = -mad(_106, _155, mad(_105, _154, (_104 * _153)));
      float _rndxSiPlaneA = mad(_rndxSiPlaneW, (_invViewProjRelative[3].x), mad(_106, (_invViewProjRelative[2].x), mad(_105, (_invViewProjRelative[1].x), (_104 * (_invViewProjRelative[0].x)))));
      float _rndxSiPlaneB = mad(_rndxSiPlaneW, (_invViewProjRelative[3].y), mad(_106, (_invViewProjRelative[2].y), mad(_105, (_invViewProjRelative[1].y), (_104 * (_invViewProjRelative[0].y)))));
      float _rndxSiPlaneC = mad(_rndxSiPlaneW, (_invViewProjRelative[3].z), mad(_106, (_invViewProjRelative[2].z), mad(_105, (_invViewProjRelative[1].z), (_104 * (_invViewProjRelative[0].z)))));
      bool _rndxSiReceiverVulnerable = (((uint)(_81 - 1) < 3u) || (_81 == 15) || (_81 == 97));
      // 2.04.00 port: the game folded the near (< 8 m) and far contact marches into one loop. This
      // guard and the connected-patch envelope below only ever ran in the far march, so the old
      // branch condition is carried here explicitly to keep their coverage unchanged (depth >= 8 m).
      bool _rndxFarMarch = !(_116 < 8.0f);
      float _rndxSiNdotL = mad(_106, _2083, mad(_105, _2079, (_104 * _2075)));
      bool _rndxSiPlaneValid = _rndxSiReceiverVulnerable && _rndxFarMarch && (_rndxSiNdotL > 0.0f) && (_rndxSiPlaneW > 0.0f) && (abs(_rndxSiPlaneC) >= 1.1754943508222875e-38f);
      float _rndxSiInvC = select(_rndxSiPlaneValid, rcp(_rndxSiPlaneC), 0.0f);
      float _rndxSiQx = -_rndxSiPlaneA * _rndxSiInvC;
      float _rndxSiQy = -_rndxSiPlaneB * _rndxSiInvC;
      float _rndxSiPlaneSide = select((_rndxSiPlaneC >= 0.0f), 1.0f, -1.0f);
      // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
      int __loop_exit_2454 = -1;
      while(true) {
        // [sem: _3__36__0__0__g_depthStencil_load]
        // RenoDX: >>> [Patch: ShadowEdgeNoiseFix] [Version: 1.16.00]
        // Description: Replaces the vanilla X clamp at this contact-shadow depth load. Vanilla clamps the
        //              sampled X coordinate to the first/last half texel while leaving Y unclamped, so a ray
        //              that walks off the left or right edge of the screen keeps re-reading the same border
        //              column and smears or flickers the shadow it produces there. The macro keeps the
        //              vanilla clamp when the fix is off and passes X through unclamped when it is on, so the
        //              out-of-bounds sample fails instead of stretching the edge column.
        // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
        // Description: Materializes the exact integer texel used by the far depth load so the
        // receiver-plane test evaluates that raster sample rather than the continuous march coordinate.
        int2 _rndxSiSampleTexel = int2(((int)(SHADOW_CONTACT_SAMPLE_X(_2455, _2453) * _bufferSizeAndInvSize.x)), ((int)(_2456 * _bufferSizeAndInvSize.y)));
        // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
        _2472 = __3__36__0__0__g_depthStencil.Load(int3(_rndxSiSampleTexel, 0));
        // RenoDX: <<< [Patch: ShadowEdgeNoiseFix]
        _2474 = (uint)((uint)(_2472.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2477 = ((float)((uint)((uint)(_2472.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2478 = _2474 & 127;
        _2479 = (_2460 == 0);
        _2480 = select(_2479, 1.0f, _2459);
        _2482 = _nearFarProj.x;
        _2484 = _2482 / max(1e-07f, _2477);
        _2487 = _2484 - (_2482 / max(1e-07f, _2457));
        _2491 = (abs((_2457 + _2433) - _2477) < _2433);
        _2492 = (int)(uint)(_2491);
        if (_2491) {
          bool __defer_2493_2529 = false;
          if (or((_2478 == 7), or((_2478 == 52), or(((_2474 & 126) == 66), or(((uint)((int)(_2478) + (int)(-5)) < (uint)2), or((_2478 == 107), or((_2478 == 26), or(((uint)((int)(_2478) + (int)(-27)) < (uint)2), or((_2478 == 106), or(((_2474 & 125) == 105), or((_2478 == 18), or((_2478 == 40), ((uint)((int)(_2478) + (int)(-19)) < (uint)2))))))))))))) {
            _2530 = true;
            __defer_2493_2529 = true;
          } else {
            if (and((_2478 != 67), ((uint)((int)(_2478) + (int)(-51)) < (uint)17))) {
              _2530 = (_2484 < 32.0f);
              __defer_2493_2529 = true;
            } else {
              _2537 = _2492;
            }
          }
          if (__defer_2493_2529) {
            _2537 = ((int)(uint)((int)(and((_2487 < 0.0f), (_2487 > select(_2530, -0.08f, -1.0f))))));
          }
        } else {
          _2537 = _2492;
        }
        // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
        // Description: Only a natively accepted sample can be reclassified as a self-intersection miss.
        bool _rndxSiReject = false;
        // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
        if (!(_2537 == 0)) {
          if ((uint)_2478 > (uint)11) {
            if (!((uint)_2478 < (uint)16)) {
              if (!(_2478 == 17)) {
                if (!(_2478 == 16)) {
                  if (!or((_2478 == 18), or((_2478 == 107), ((uint)((int)(_2478) + (int)(-19)) < (uint)2)))) {
                    if (!(_2478 == 66)) {
                      if (!(_2478 == 40)) {
                        _2562 = 0.0f;
                      } else {
                        _2562 = 0.15f;
                      }
                    } else {
                      _2562 = 0.1f;
                    }
                  } else {
                    _2562 = 0.15f;
                  }
                } else {
                  _2562 = 0.1f;
                }
              } else {
                _2562 = 0.7f;
              }
            } else {
              _2562 = 0.9f;
            }
          } else {
            if (!(_2478 == 11)) {
              _2562 = 0.0f;
            } else {
              _2562 = 0.1f;
            }
          }
          _2564 = saturate(_2484 * 0.015625f);  // [sem: expr_sat]
          _2567 = (1.0f - _2564) + (_2564 * _2562);
          // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
          // Description: Reclassifies only strict same-class samples that are not provably in front of the
          // anchored receiver plane. The finite envelope is fixed by the D24 depth and 10-bit normal
          // representation; a rejected sample takes the native miss state and preserves the previous owner.
          if (_rndxSiPlaneValid && (_2478 == _81)) {
            float _rndxSiNdcX = mad(2.0f, (float(_rndxSiSampleTexel.x) + 0.5f) * _bufferSizeAndInvSize.z, -1.0f);
            float _rndxSiNdcY = mad(-2.0f, (float(_rndxSiSampleTexel.y) + 0.5f) * _bufferSizeAndInvSize.w, 1.0f);
            float _rndxSiPlaneZ = mad(_rndxSiQy, (_rndxSiNdcY - _73), mad(_rndxSiQx, (_rndxSiNdcX - _70), _115));
            float _rndxSiEps = 1.7881395564245394e-07f + (0.001956947147846222f * abs(_rndxSiPlaneZ - _115));
            float _rndxSiFront = _rndxSiPlaneSide * (_2477 - _rndxSiPlaneZ);
            _rndxSiReject = (SHADOW_BAND_FIX != 0.f) && isfinite(_rndxSiPlaneZ) && (_rndxSiPlaneZ >= 0.0f) && (_rndxSiPlaneZ <= 1.0f) && (_rndxSiFront <= _rndxSiEps);
          }
          // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
          // RenoDX: >>> [Patch: BandFixSoftStart] [Version: 2.05.01]
          // Description: The guard above acts from 8 m of view depth on, the range the band fix was
          //              written for. So that it does not come in as a step there, it stays off up
          //              to 16 m: the banding it removes grows with distance and is negligible
          //              that close.
          if (((_116 - 8.0f) * 0.125f) < 1.0f) {
            _rndxSiReject = false;
          }
          // RenoDX: <<< [Patch: BandFixSoftStart]
          // RenoDX: >>> [Patch: ConnectedPatchEnvelope] [Version: 1.16.00]
          // Description: Suppresses far contact hits finer than the receiver surface's own measured relief.
          // E is the maximum nearer-side deviation, in unorm24 depth codes, of the depth-continuous
          // same-class pixel run along the march direction from that run's fitted slope; a per-step code
          // jump above the window-span bound is a real discontinuity and ends the run, so crests and
          // silhouettes bound E instead of inflating it. A surface cannot cast contact shadows finer than
          // its own representable relief, so hits within E plus one quantization code are LOD/quantization
          // self-structure while genuine occluders sit far outside it. Scope is deliberately narrow: only
          // vulnerable receivers, only same-class samples the native march accepts with no linear
          // separation bound, and only when the run establishes a connected surface - depth-chaotic
          // geometry such as foliage yields no surface evidence and stays fully native. A fully suppressed
          // sample takes the native miss path, preserving the previous owner and accumulator and never
          // terminalizing.
          float _rndxCpeFactor = 1.0f;
          if ((SHADOW_BAND_FIX != 0.f) && (!_rndxSiReject)) {
            bool _rndxCpeListA = ((uint)((int)(_2478) + (int)(-19)) < (uint)2) || ((_2478 == 18) || (((_2474 & 125) == 105) || ((_2478 == 106) || (((uint)((int)(_2478) + (int)(-27)) < (uint)2) || ((_2478 == 26) || ((_2478 == 107) || (((uint)((int)(_2478) + (int)(-5)) < (uint)2) || (((_2474 & 126) == 66) || ((_2478 == 7) || (_2478 == 52))))))))));
            bool _rndxCpeTerrain = (_2478 != 67) && ((uint)((int)(_2478) + (int)(-51)) < (uint)17);
            // The connected relief model is not valid for layered, alpha-tested foliage. Class 15 is
            // both in the measured vulnerable set and in the project's foliage family, so distant leaf
            // cards can form a short depth-continuous run and be mistaken for receiver relief. Keep
            // foliage on the earlier receiver-plane path instead of attenuating real leaf-on-leaf shadow.
            bool _rndxCpeFoliage = (_81 == 15);
            if ((_rndxSiReceiverVulnerable && _rndxFarMarch) && ((!_rndxCpeFoliage) && ((_2478 == _81) && ((!_rndxCpeListA) && (!_rndxCpeTerrain))))) {
              if (!_rndxCpeReady) {
                _rndxCpeReady = true;
                float2 _rndxCpeDirPx = float2((_2436) * _bufferSizeAndInvSize.x, (_2438) * _bufferSizeAndInvSize.y);
                float _rndxCpeLen = max(abs(_rndxCpeDirPx.x), abs(_rndxCpeDirPx.y));
                float2 _rndxCpeStep = select((_rndxCpeLen > 9.999999974752427e-07f), (_rndxCpeDirPx / _rndxCpeLen), float2(1.0f, 0.0f));
                float _rndxCpeC0 = (float)((uint)(_75.x & 16777215));
                int _rndxCpeW = ((int)(_bufferSizeAndInvSize.x)) - 1;
                int _rndxCpeH = ((int)(_bufferSizeAndInvSize.y)) - 1;
                float _rndxCpePlaneStep = (mad(((_rndxSiQy * -2.0f) * _bufferSizeAndInvSize.w), _rndxCpeStep.y, (((_rndxSiQx * 2.0f) * _bufferSizeAndInvSize.z) * _rndxCpeStep.x))) * 16777216.0f;
                float _rndxCpePlaneMag = select((_rndxSiPlaneValid && isfinite(_rndxCpePlaneStep)), abs(_rndxCpePlaneStep), 0.0f);
                float _rndxCpeCm2 = _rndxCpeC0;
                float _rndxCpeCp2 = _rndxCpeC0;
                bool _rndxCpeVm2 = false;
                bool _rndxCpeVp2 = false;
                {
                  int _rndxCpeRx = ((int)(_59)) - ((int)(round(_rndxCpeStep.x * 2.0f)));
                  int _rndxCpeRy = ((int)(_60)) - ((int)(round(_rndxCpeStep.y * 2.0f)));
                  bool _rndxCpeOn = ((_rndxCpeRx >= 0) && ((_rndxCpeRx <= _rndxCpeW) && ((_rndxCpeRy >= 0) && (_rndxCpeRy <= _rndxCpeH))));
                  uint _rndxCpeWd = __3__36__0__0__g_depthStencil.Load(int3(min(max(_rndxCpeRx, 0), _rndxCpeW), min(max(_rndxCpeRy, 0), _rndxCpeH), 0)).x;
                  if ((_rndxCpeOn) && ((((int)((_rndxCpeWd >> 24) & 127)) == _81))) {
                    _rndxCpeCm2 = (float)((uint)(_rndxCpeWd & 16777215));
                    _rndxCpeVm2 = true;
                  }
                }
                {
                  int _rndxCpeRx = ((int)(_59)) + ((int)(round(_rndxCpeStep.x * 2.0f)));
                  int _rndxCpeRy = ((int)(_60)) + ((int)(round(_rndxCpeStep.y * 2.0f)));
                  bool _rndxCpeOn = ((_rndxCpeRx >= 0) && ((_rndxCpeRx <= _rndxCpeW) && ((_rndxCpeRy >= 0) && (_rndxCpeRy <= _rndxCpeH))));
                  uint _rndxCpeWd = __3__36__0__0__g_depthStencil.Load(int3(min(max(_rndxCpeRx, 0), _rndxCpeW), min(max(_rndxCpeRy, 0), _rndxCpeH), 0)).x;
                  if ((_rndxCpeOn) && ((((int)((_rndxCpeWd >> 24) & 127)) == _81))) {
                    _rndxCpeCp2 = (float)((uint)(_rndxCpeWd & 16777215));
                    _rndxCpeVp2 = true;
                  }
                }
                float _rndxCpeSp = (_rndxCpeCp2 - _rndxCpeC0) * 0.5f;
                float _rndxCpeSm = (_rndxCpeC0 - _rndxCpeCm2) * 0.5f;
                float _rndxCpeSaneCap = mad(4.0f, _rndxCpePlaneMag, 2.0f);
                bool _rndxCpeVp2s = (_rndxCpeVp2) && (abs(_rndxCpeSp) <= _rndxCpeSaneCap);
                bool _rndxCpeVm2s = (_rndxCpeVm2) && (abs(_rndxCpeSm) <= _rndxCpeSaneCap);
                float _rndxCpeSmag;
                float _rndxCpeSfit;
                if ((_rndxCpeVp2s) && (_rndxCpeVm2s)) {
                  _rndxCpeSmag = min(abs(_rndxCpeSp), abs(_rndxCpeSm));
                  _rndxCpeSfit = (_rndxCpeCp2 - _rndxCpeCm2) * 0.25f;
                } else {
                  if (_rndxCpeVp2s) {
                    _rndxCpeSmag = abs(_rndxCpeSp);
                    _rndxCpeSfit = _rndxCpeSp;
                  } else {
                    if (_rndxCpeVm2s) {
                      _rndxCpeSmag = abs(_rndxCpeSm);
                      _rndxCpeSfit = _rndxCpeSm;
                    } else {
                      _rndxCpeSmag = _rndxCpePlaneMag;
                      _rndxCpeSfit = select(_rndxSiPlaneValid, _rndxCpePlaneStep, 0.0f);
                    }
                  }
                }
                float _rndxCpeSref = max(_rndxCpeSmag, _rndxCpePlaneMag);
                float _rndxCpeSlim = _rndxCpeSref + 2.0f;
                _rndxCpeSfit = min(max(_rndxCpeSfit, (-0.0f - _rndxCpeSlim)), _rndxCpeSlim);
                float _rndxCpeB = mad(8.0f, _rndxCpeSref, 2.0f);
                float _rndxCpePrev = _rndxCpeC0;
                bool _rndxCpeRun = true;
                {
                  int _rndxCpeRx = ((int)(_59)) + ((int)(round(_rndxCpeStep.x * 1.0f)));
                  int _rndxCpeRy = ((int)(_60)) + ((int)(round(_rndxCpeStep.y * 1.0f)));
                  bool _rndxCpeOn = ((_rndxCpeRx >= 0) && ((_rndxCpeRx <= _rndxCpeW) && ((_rndxCpeRy >= 0) && (_rndxCpeRy <= _rndxCpeH))));
                  uint _rndxCpeWd = __3__36__0__0__g_depthStencil.Load(int3(min(max(_rndxCpeRx, 0), _rndxCpeW), min(max(_rndxCpeRy, 0), _rndxCpeH), 0)).x;
                  float _rndxCpeC = (float)((uint)(_rndxCpeWd & 16777215));
                  if ((_rndxCpeOn) && ((((int)((_rndxCpeWd >> 24) & 127)) == _81) && (abs(_rndxCpeC - _rndxCpePrev) <= _rndxCpeB))) {
                    _rndxCpeE = max(_rndxCpeE, (_rndxCpeC - (_rndxCpeC0 + (_rndxCpeSfit * 1.0f))));
                    _rndxCpePrev = _rndxCpeC;
                  } else {
                    _rndxCpeRun = false;
                  }
                }
                if (_rndxCpeRun) {
                  if ((_rndxCpeVp2) && (abs(_rndxCpeCp2 - _rndxCpePrev) <= _rndxCpeB)) {
                    _rndxCpeE = max(_rndxCpeE, (_rndxCpeCp2 - (_rndxCpeC0 + (_rndxCpeSfit * 2.0f))));
                    _rndxCpePrev = _rndxCpeCp2;
                    _rndxCpeEst = true;
                  } else {
                    _rndxCpeRun = false;
                  }
                }
                [unroll] for (int _rndxCpeK = 0; _rndxCpeK < 4; _rndxCpeK++) {
                  if (!_rndxCpeRun) { break; }
                  float _rndxCpeD = ((_rndxCpeK == 0) ? 3.0f : ((_rndxCpeK == 1) ? 4.0f : ((_rndxCpeK == 2) ? 6.0f : 8.0f)));
                  int _rndxCpeRx = ((int)(_59)) + ((int)(round(_rndxCpeStep.x * _rndxCpeD)));
                  int _rndxCpeRy = ((int)(_60)) + ((int)(round(_rndxCpeStep.y * _rndxCpeD)));
                  bool _rndxCpeOn = ((_rndxCpeRx >= 0) && ((_rndxCpeRx <= _rndxCpeW) && ((_rndxCpeRy >= 0) && (_rndxCpeRy <= _rndxCpeH))));
                  uint _rndxCpeWd = __3__36__0__0__g_depthStencil.Load(int3(min(max(_rndxCpeRx, 0), _rndxCpeW), min(max(_rndxCpeRy, 0), _rndxCpeH), 0)).x;
                  float _rndxCpeC = (float)((uint)(_rndxCpeWd & 16777215));
                  if ((_rndxCpeOn) && ((((int)((_rndxCpeWd >> 24) & 127)) == _81) && (abs(_rndxCpeC - _rndxCpePrev) <= _rndxCpeB))) {
                    _rndxCpeE = max(_rndxCpeE, (_rndxCpeC - (_rndxCpeC0 + (_rndxCpeSfit * _rndxCpeD))));
                    _rndxCpePrev = _rndxCpeC;
                  } else {
                    _rndxCpeRun = false;
                  }
                }
              }
              if (_rndxCpeEst) {
                float _rndxCpeCodeLin = ((_2484) * (_2484)) / (_nearFarProj.x * 16777216.0f);
                float _rndxCpeSepCodes = abs(_2487) / max(_rndxCpeCodeLin, 9.999999960041972e-13f);
                float _rndxCpeHalfW = _rndxCpeE + 1.0f;
                float _rndxCpeT = saturate((_rndxCpeSepCodes - _rndxCpeHalfW) / _rndxCpeHalfW);
                _rndxCpeFactor = ((_rndxCpeT * _rndxCpeT) * (3.0f - (2.0f * _rndxCpeT)));
              }
            }
          }
          // RenoDX: >>> [Patch: BandFixSoftStart] [Version: 2.05.01]
          // Description: The envelope acts from 8 m of view depth on. Its effect comes in evenly
          //              between 8 and 16 m instead of at full strength at 8 m. Applied before the
          //              full-suppression test, so a faded sample is never rejected harder than an
          //              unfaded one.
          _rndxCpeFactor = lerp(1.0f, _rndxCpeFactor, saturate((_116 - 8.0f) * 0.125f));
          // RenoDX: <<< [Patch: BandFixSoftStart]
          if (_rndxCpeFactor <= 0.0f) {
            _rndxSiReject = true;
          }
          // RenoDX: <<< [Patch: ConnectedPatchEnvelope]
          // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
          // Description: A suppressed sample keeps the previous owner class instead of claiming ownership.
          _2582 = select(_rndxSiReject, _2461, _2478);
          // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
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
          // RenoDX: >>> [Patch: ConnectedPatchEnvelope] [Version: 1.16.00]
          // Description: Scales this accepted sample's occlusion by the connected-patch envelope factor.
          // Every native factor already in the product is carried through unchanged and the envelope
          // factor is appended, never substituted. A suppressed sample carries the prior accumulation.
          if (!_rndxSiReject) {
            float _rndxEvidenceW = 1.0f;
            if (MICRO_SHADOW_FLICKER_FIX != 0.f && !_2479) {
              float _rndxJitterPx = (length(_temporalAAJitter.xy - _temporalAAJitter.zw) > 0.0f) ? 1.0f : 0.0f;
              float _rndxStepPx = max(length(float2((_2459 * _2436) * _bufferSizeAndInvSize.x, (_2459 * _2438) * _bufferSizeAndInvSize.y)), 1.0f);
              float _rndxGradPerPx = abs(_2477 - _2462) / _rndxStepPx;
              float _rndxBand = _rndxGradPerPx * _rndxJitterPx;
              float _rndxMargin = _2433 - abs((_2457 + _2433) - _2477);
              _rndxEvidenceW = (_rndxBand > 0.0f) ? saturate(_rndxMargin / _rndxBand) : 1.0f;
            }
            float _microFarAccum = (saturate(1.0f - ((_2567 * _2567) * _2562)) * (1.0f - _2463)) * saturate((-0.0f - _2487) / (_2458 * 0.0046548597f)) * _rndxCpeFactor * _rndxEvidenceW;
            _2583 = saturate((_microFarAccum * lerp(1.0f, 0.7f, CONTACT_SHADOW_BASE_TUNING)) + _2463);
          } else {
            _2583 = _2463;
          }
          // RenoDX: <<< [Patch: ConnectedPatchEnvelope]
          // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
        } else {
          _2582 = _2461;
          _2583 = _2463;  // [sem: expr_sat]
        }
        // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
        // Description: Prevents a suppressed sample from terminalizing on carried accumulation.
        // Native-rejected, cross-class and genuine samples keep the original exit test.
        if ((!_rndxSiReject) && ((_2478 != 0) && (_2583 > 0.95f))) {
        // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
          __loop_exit_2454 = 0;
          break;
        } else {
          if ((uint)_2460 < (uint)((int)(_2084) + (int)(-1))) {
            _2607 = ((_2480 * _2436) + _2455);
            _2608 = ((_2480 * _2438) + _2456);
            _2609 = ((_2480 * _2439) + _2457);
            // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
            _2610 = ((_2480 * _rndxMarchUnit) + _2458);
            // RenoDX: <<< [Patch: ContactMarchNativeUnits]
            _2611 = _2477;
          } else {
            _2607 = _2455;
            _2608 = _2456;
            _2609 = _2457;
            _2610 = _2458;
            _2611 = _2462;
          }
          _2612 = (int)(_2460) + (int)(1);
          if ((uint)_2612 < (uint)_2084) {
            _2455 = _2607;
            _2456 = _2608;
            _2457 = _2609;
            _2458 = _2610;
            _2459 = _2480;  // [sem: expr_sat]
            _2460 = _2612;
            _2461 = _2582;
            _2462 = _2611;
            _2463 = _2583;
            continue;
          } else {
            _2624 = 0.0f;
            _2625 = 0.0f;
            _2626 = -1.0f;
            _2627 = 0.0f;
            _2628 = _2582;
          }
        }
        __loop_exit_2454 = 1;
        break;
        break;
      }
      if (__loop_exit_2454 == 0) {
        if (!_2479) {
          // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
          _2615 = (saturate((_2462 - _2477) / (_2462 - _2457)) - min(_2458 / _rndxMarchUnit, _2480));
          // RenoDX: <<< [Patch: ContactMarchNativeUnits]
        } else {
          _2615 = 0.0f;
        }
        _2624 = ((_2615 * _2436) + _2455);
        _2625 = ((_2615 * _2438) + _2456);
        _2626 = ((_2615 * _2439) + _2457);
        _2627 = _2477;
        _2628 = _2478;
      }
      _2632 = (_2583 > 0.0f);
      bool __defer_2623_2643 = false;
      if (_2626 > 0.0f) {
        if (or(_2632, and(and((_2624 >= 0.0f), (_2624 <= 1.0f)), and((_2625 >= 0.0f), (_2625 <= 1.0f))))) {
          __defer_2623_2643 = true;
        } else {
          _2814 = 0.0f;
        }
      } else {
        if (_2632) {
          __defer_2623_2643 = true;
        } else {
          _2814 = 0.0f;
        }
      }
      if (__defer_2623_2643) {
        _2646 = (_2624 * 2.0f) + -1.0f;
        _2647 = 1.0f - (_2625 * 2.0f);
        _2649 = _invViewProjRelative[0].x;
        _2650 = _invViewProjRelative[1].x;
        _2651 = _invViewProjRelative[2].x;
        _2652 = _invViewProjRelative[3].x;
        _2654 = _invViewProjRelative[0].y;
        _2655 = _invViewProjRelative[1].y;
        _2656 = _invViewProjRelative[2].y;
        _2657 = _invViewProjRelative[3].y;
        _2659 = _invViewProjRelative[0].z;
        _2660 = _invViewProjRelative[1].z;
        _2661 = _invViewProjRelative[2].z;
        _2662 = _invViewProjRelative[3].z;
        _2664 = _invViewProjRelative[0].w;
        _2665 = _invViewProjRelative[1].w;
        _2666 = _invViewProjRelative[2].w;
        _2667 = _invViewProjRelative[3].w;
        _2683 = mad(_2662, _2626, mad(_2657, _2647, (_2652 * _2646))) + _2667;
        if (!(_2628 == 19)) {
          if (_2628 == 2) {
            if (!(_81 == 2)) {
              _2709 = 0.0f;
              _2711 = _2709;
            } else {
              _2711 = 20.0f;
            }
          } else {
            if (_2628 == 3) {
              _2709 = 0.0f;
              _2711 = _2709;
            } else {
              if (_2628 == 21) {
                if (!(_81 == 21)) {
                  _2709 = 0.0f;
                  _2711 = _2709;
                } else {
                  _2711 = 20.0f;
                }
              } else {
                _2700 = (_2628 == 22);
                if (!and((_81 == 22), _2700)) {
                  _2709 = select(_2700, 0.0f, 1.0f);
                  _2711 = _2709;
                } else {
                  _2711 = 20.0f;
                }
              }
            }
          }
        } else {
          _2709 = 1.0f;
          _2711 = _2709;
        }
        if (and(_559, (_2583 == 1.0f))) {
          // [sem: expr_sat]
          _2735 = saturate(((((_2106 * 0.9375f) - max(0.0f, dot(float3(_2075, _2079, _2083), float3((((mad(_2659, _2626, mad(_2654, _2647, (_2649 * _2646))) + _2664) / _2683) - _2308), (((mad(_2660, _2626, mad(_2655, _2647, (_2650 * _2646))) + _2665) / _2683) - _2309), (((mad(_2661, _2626, mad(_2656, _2647, (_2651 * _2646))) + _2666) / _2683) - _2310))))) * ((_116 * 0.015625f) + 1.5f)) / _2106) * 0.9375f);
        } else {
          _2735 = _2583;  // [sem: expr_sat]
        }
        _2736 = _2735 * saturate(exp2(min(0.0f, (((_116 * 0.019f) + 0.1f) + (_2711 * ((_2482 / max(1e-07f, _2627)) - (_2482 / max(1e-07f, _2626)))))) * 1.442695f));
        _2737 = _2628 & -2;
        bool __defer_2734_2747 = false;
        if (!(_2737 == 6)) {
          bool __defer_2739_2749 = false;
          if ((((_81 == 33) && (_2628 == 33)) || (!(_81 == 33) && (and((_81 == 53), (_2628 == 53)))))) {
            __defer_2734_2747 = true;
          } else {
            __defer_2739_2749 = true;
          }
          if (__defer_2739_2749) {
            bool __defer_2749_2803 = false;
            if (!(or((_2628 == 52), (_2737 == 66))) || ((or((_2628 == 52), (_2737 == 66))) && (!(or((_1968 == 66), (_81 == 52)))))) {
              __defer_2749_2803 = true;
            } else {
              _2759 = _bufferSizeAndInvSize.x;
              _2760 = _bufferSizeAndInvSize.y;
              _2766 = __3__36__0__0__g_baseColor.Load(int3(((int)(_2759 * _2624)), ((int)(_2760 * _2625)), 0));  // [sem: _3__36__0__0__g_baseColor_load]
              _2772 = ((float)((uint)((uint)(((uint)((uint)(_2766.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2775 = ((float)((uint)((uint)(_2766.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2779 = ((float)((uint)((uint)(((uint)((uint)(_2766.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2780 = _2772 * _2772;
              _2781 = _2775 * _2775;
              _2782 = _2779 * _2779;
              _2814 = (saturate(1.0f - (dot(float3((((_2780 * 0.61312f) + (_2781 * 0.33951f)) + (_2782 * 0.04737f)), (((_2780 * 0.0702f) + (_2781 * 0.91636f)) + (_2782 * 0.01345f)), (((_2780 * 0.02062f) + (_2781 * 0.10958f)) + (_2782 * 0.8698f))), float3(0.212671f, 0.71516f, 0.072169f)) * 0.875f)) * _2736);
            }
            if (__defer_2749_2803) {
              if (!_171) {
                if ((uint)((int)((uint)((uint)(_2628)) + (uint)(-51))) < (uint)17) {
                  _2811 = saturate(_116 * 0.03125f);  // [sem: expr_sat]
                } else {
                  _2811 = 1.0f;  // [sem: expr_sat]
                }
                _2814 = (_2811 * _2736);
              } else {
                _2814 = _2736;
              }
            }
          }
        } else {
          __defer_2734_2747 = true;
        }
        if (__defer_2734_2747) {
          _2814 = (_2736 * 0.01f);
        }
      }
      _2818 = saturate(1.0f - _2814);  // [sem: expr_sat]
    } else {
      _2818 = 1.0f;  // [sem: expr_sat]
    }
    // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
    // Description: The native contact-shadow march is a short ray with very few steps, so it misses
    //              sub-pixel and small-scale occluders and leaves surface detail such as ground litter,
    //              pebbles, cloth folds and foliage sitting on the ground without any contact darkening.
    //              This calls the shared depth-bias micro detail shadow helper, which re-marches the
    //              depth buffer with a continuous thickness window instead of a binary hit test and
    //              returns a darkened contact value. The helper returns its input unchanged when
    //              Contact Micro Shadows is Off, so the vanilla shadow value is preserved. The whole
    //              region is gated on the same native shadow-evaluation condition that seeds the ray
    //              carriers: when that gate is skipped the carriers were never given real values, and
    //              the native composite below takes min(gateValue, contactValue). On that edge the native
    //              else-branch sets contactValue to exactly 1.0 and gateValue is <= 0, so the min returns the
    //              gate value and the helper result could not affect the output there. The same holds if
    //              gateValue is NaN: the native if/else still yields 1.0 and the min resolves to the non-NaN
    //              operand, so gating actually restores vanilla for that pixel, where the un-gated form would
    //              have marched with unseeded carriers and could have returned less than 1.0.
    if (_1958 > 0.0f) {
      _2818 = ApplyContactMicroDetailShadowPrevious(
          _2818,
          float2(_61, _62),
          _116,
          _81,
          float3(_rndxMicroDirX, _rndxMicroDirY, _rndxMicroDirZ),
          float3(_153, _154, _155),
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
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f && _2818 < 1.0f) {
        float2 _rndxMicroScreenUV = float2((_61 + 0.5f) * _bufferSizeAndInvSize.z,
                                           (_62 + 0.5f) * _bufferSizeAndInvSize.w);
        float2 _rndxMicroEdgeDist = min(_rndxMicroScreenUV, 1.0f - _rndxMicroScreenUV);
        float _rndxMicroEdgeFade = saturate(min(_rndxMicroEdgeDist.x, _rndxMicroEdgeDist.y) * 10.0f);
        _2818 = lerp(lerp(1.0f, _2818, 0.5f), _2818, _rndxMicroEdgeFade);
      }
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
    // RenoDX: >>> [Patch: ContactMicroShadowsLab]
    // Description: The previous code above runs when it is selected; otherwise its tuning is off
    //              and the rebuilt helper adds its shadow here, per colour channel.
    float3 _labMicro = _2818;
    if (MICRO_SHADOW_LAB_PREVIOUS == 0.f && _1958 > 0.0f) {
      float4 _labColor = ApplyContactMicroDetailShadowColor(_2818, _1958, float2(_61, _62), _116, _81);
      _labMicro = _labColor.rgb;
      _2818 = _labColor.a;
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsLab]
    _2819 = min(_1958, _2818);
    _2836 = float(saturate((half)(half(min(_1958, _labMicro.r) * float(_1612)))));
    _2837 = float(saturate((half)(half(min(_1958, _labMicro.g) * float(_1613)))));
    _2838 = float(saturate((half)(half(min(_1958, _labMicro.b) * float(_1614)))));
    _2839 = saturate((1.0f - _555) + (exp2(log2(saturate(_1945)) * 0.45454544f) * _555));  // [sem: expr_sat]
  }
  __3__38__0__1__g_shadowColorResultUAV[int2(_59, _60)] = float4((half)(half(_2836)), (half)(half(_2837)), (half)(half(_2838)), (half)(half(_2839)));
}
