// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared RenoDX option macros required by Contact Micro Shadows; this declaration changes no native output by itself.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_terrainShadowDepth : register(t43, space36);

Texture2DArray<float4> __3__36__0__0__g_dynamicShadowDepthArray : register(t246, space36);

Texture2DArray<uint2> __3__36__0__0__g_dynamicShadowStencilArray : register(t247, space36);

Texture2DArray<half4> __3__36__0__0__g_dynamicShadowColorArray : register(t248, space36);

Texture2DArray<float4> __3__36__0__0__g_shadowDepthArray : register(t249, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t20, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t24, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t23, space36);

Texture2D<float2> __3__36__0__0__g_raytracedShadow : register(t129, space36);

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
  int4 _32;
  int _33;
  int _34;
  int _35;
  int _36;
  int _42;
  int _46;
  uint _58;
  uint _59;
  float _60;
  float _61;
  float _65;
  float _66;
  float _67;
  float _68;
  float _70;
  float _72;
  uint _74;
  int _76;
  float _79;
  int _80;
  uint _82;
  float _98;
  float _99;
  float _100;
  float _102;
  float _103;
  float _104;
  float _105;
  bool _107;
  int _375;
  float _554;
  float _567;
  float _568;
  float _569;
  float _643;
  int _644;
  float _645;
  float _709;
  int _710;
  int _711;
  float _712;
  float _774;
  int _775;
  int _776;
  float _825;
  int _826;
  int _827;
  int _987;
  float _1227;
  float _1228;
  bool _1229;
  half _1230;
  half _1231;
  half _1232;
  float _1467;
  float _1468;
  bool _1469;
  half _1470;
  half _1471;
  half _1472;
  half _1481;
  half _1482;
  half _1483;
  float _1484;
  float _1485;
  float _1486;
  half _1524;
  half _1525;
  half _1526;
  float _1546;
  float _1547;
  int _1548;
  float _1649;
  int _1672;
  float _1731;
  float _1732;
  half _1733;
  half _1734;
  half _1735;
  float _1787;
  float _1788;
  float _1789;
  float _1889;
  float _1905;
  int _2077;
  float _2083;
  float _2095;
  float _2104;
  float _2105;
  float _2106;
  float _2254;
  float _2255;
  float _2256;
  float _2257;
  float _2258;
  int _2259;
  int _2260;
  float _2261;
  float _2262;
  bool _2329;
  int _2336;
  float _2361;
  int _2381;
  float _2382;
  float _2406;
  float _2407;
  float _2408;
  float _2409;
  float _2410;
  float _2414;
  float _2423;
  float _2424;
  float _2425;
  float _2426;
  int _2427;
  float _2508;
  float _2510;
  float _2534;
  float _2610;
  float _2613;
  float _2617;
  float _2635;
  float _2636;
  float _2637;
  float _2638;
  float _110;
  float _113;
  float _114;
  float _115;
  float _117;
  float _118;
  float _119;
  float _120;
  float _122;
  float _123;
  float _124;
  float _125;
  float _127;
  float _128;
  float _129;
  float _130;
  float _132;
  float _133;
  float _134;
  float _135;
  float _151;
  float _152;
  float _153;
  float _154;
  float _156;
  int _167;
  int _169;
  bool _170;
  float _172;
  float _173;
  float _174;
  float _176;
  float _177;
  float _178;
  float _180;
  float _181;
  float _182;
  float _184;
  float _185;
  float _186;
  float _190;
  float _194;
  float _198;
  float _209;
  float _220;
  float _221;
  float _226;
  float _231;
  uint _242;
  uint _250;
  uint _258;
  uint _266;
  uint _274;
  uint _282;
  uint _290;
  uint _298;
  uint _306;
  uint _314;
  uint _322;
  uint _330;
  uint _338;
  uint _346;
  uint _354;
  uint _362;
  uint _380;
  float _387;
  float _393;
  float _394;
  float _396;
  float _399;
  float _400;
  float _403;
  float _405;
  float _407;
  float _408;
  float _413;
  float4 _417;
  float _422;
  float _427;
  float _429;
  float _436;
  float _442;
  float _443;
  float _446;
  float _447;
  float _452;
  float4 _454;
  float _463;
  float _465;
  float _472;
  float _479;
  float _480;
  float _483;
  float _484;
  float _489;
  float4 _491;
  float _500;
  float _502;
  float _509;
  float _516;
  float _517;
  float _520;
  float _521;
  float _526;
  float4 _528;
  float _537;
  float _539;
  float _546;
  float _557;
  bool _558;
  float _571;
  float _577;
  float _579;
  float _580;
  float _581;
  float _583;
  float _584;
  float _585;
  float _587;
  float _588;
  float _589;
  float _591;
  float _592;
  float _593;
  float _597;
  float _601;
  float _605;
  float _606;
  float _607;
  float _632;
  float _633;
  float _639;
  float _647;
  float _648;
  float _649;
  float _651;
  float _652;
  float _653;
  float _655;
  float _656;
  float _657;
  float _659;
  float _660;
  float _661;
  float _665;
  float _669;
  float _673;
  float _698;
  float _699;
  float _705;
  bool _713;
  float _716;
  float _718;
  float _719;
  float _720;
  float _721;
  float _722;
  float _723;
  float _725;
  float _726;
  float _727;
  float _728;
  float _729;
  float _730;
  float _732;
  float _733;
  float _734;
  float _736;
  float _737;
  float _738;
  float _740;
  float _741;
  float _742;
  float _744;
  float _745;
  float _746;
  float _750;
  float _754;
  float _758;
  float _759;
  float _760;
  float _778;
  float _779;
  float _780;
  float _781;
  float _782;
  float _783;
  float _785;
  float _786;
  float _787;
  float _789;
  float _790;
  float _791;
  float _793;
  float _794;
  float _795;
  float _797;
  float _798;
  float _799;
  float _803;
  float _807;
  float _811;
  float _828;
  float _829;
  uint _843;
  uint _851;
  uint _859;
  uint _867;
  uint _875;
  uint _883;
  uint _891;
  uint _899;
  uint _907;
  uint _915;
  uint _923;
  uint _931;
  uint _939;
  uint _947;
  uint _955;
  uint _963;
  bool _965;
  float _967;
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
  float _1004;
  float _1006;
  float _1007;
  float _1008;
  float _1011;
  float _1012;
  float _1013;
  float _1014;
  int _1017;
  int _1018;
  uint _1019;
  uint _1020;
  uint _1021;
  uint _1022;
  float4 _1028;
  float4 _1030;
  float4 _1032;
  float4 _1034;
  half4 _1037;
  float _1045;
  float _1047;
  float _1061;
  float _1063;
  float _1073;
  float _1074;
  int _1103;
  float4 _1105;
  float _1106;
  float _1107;
  float _1108;
  float4 _1110;
  float _1111;
  float _1112;
  float _1113;
  float4 _1115;
  float _1116;
  float _1117;
  float _1118;
  float4 _1120;
  float _1121;
  float _1122;
  float _1123;
  float _1125;
  float _1127;
  float _1129;
  float _1131;
  float _1133;
  float _1135;
  float _1136;
  float _1154;
  float _1156;
  float _1158;
  float _1176;
  float _1178;
  float _1180;
  float _1198;
  float _1200;
  float _1202;
  half _1233;
  half _1234;
  half _1235;
  float _1236;
  float _1237;
  float _1238;
  float _1249;
  float _1250;
  float _1253;
  float _1254;
  float _1255;
  float _1256;
  int _1259;
  int _1260;
  uint _1261;
  uint _1262;
  float4 _1268;
  float4 _1270;
  float4 _1272;
  float4 _1274;
  half4 _1277;
  float _1285;
  float _1287;
  float _1301;
  float _1303;
  float _1313;
  float _1314;
  int _1343;
  float4 _1345;
  float _1346;
  float _1347;
  float _1348;
  float4 _1350;
  float _1351;
  float _1352;
  float _1353;
  float4 _1355;
  float _1356;
  float _1357;
  float _1358;
  float4 _1360;
  float _1361;
  float _1362;
  float _1363;
  float _1365;
  float _1367;
  float _1369;
  float _1371;
  float _1373;
  float _1375;
  float _1376;
  float _1394;
  float _1396;
  float _1398;
  float _1416;
  float _1418;
  float _1420;
  float _1438;
  float _1440;
  float _1442;
  float _1488;
  float _1498;
  half _1502;
  half _1503;
  half _1504;
  float _1507;
  float _1508;
  float _1509;
  float _1510;
  float2 _1529;
  float _1534;
  float _1536;
  float _1537;
  float _1557;
  float _1558;
  float _1559;
  float _1560;
  float _1573;
  float _1574;
  float _1576;
  float _1577;
  float _1580;
  float _1581;
  float _1582;
  float _1583;
  float _1585;
  float _1586;
  float _1587;
  float _1588;
  float _1590;
  float _1591;
  float _1592;
  float _1593;
  float _1595;
  float _1596;
  float _1597;
  float _1598;
  float _1614;
  float _1618;
  float _1619;
  float _1620;
  float _1626;
  float _1628;
  float _1629;
  float _1651;
  float _1652;
  int _1653;
  float _1657;
  float _1658;
  float _1659;
  float _1660;
  float _1661;
  float _1673;
  float _1674;
  float _1681;
  float _1683;
  float _1687;
  float _1688;
  float _1689;
  float _1696;
  float _1712;
  float _1713;
  float _1724;
  float _1725;
  bool _1736;
  float _1738;
  float _1742;
  float _1754;
  float _1757;
  int _1767;
  bool _1768;
  bool _1769;
  bool _1770;
  float _1771;
  float _1774;
  float _1778;
  float _1781;
  float _1782;
  float _1784;
  float _1785;
  int _1790;
  int _1794;
  uint _1800;
  int _1805;
  int _1810;
  int _1812;
  float _1813;
  float _1824;
  float _1825;
  float _1830;
  float _1845;
  float _1846;
  float _1850;
  float _1853;
  float _1856;
  float _1857;
  float _1859;
  float _1862;
  float _1863;
  float _1864;
  float _1865;
  float _1874;
  float _1878;
  float _1882;
  int _1883;
  float _1895;
  float _1917;
  bool _1918;
  float _1922;
  float _1933;
  uint _1944;
  uint _1952;
  uint _1960;
  uint _1968;
  uint _1976;
  uint _1984;
  uint _1992;
  uint _2000;
  uint _2008;
  uint _2016;
  uint _2024;
  uint _2032;
  uint _2040;
  uint _2048;
  uint _2056;
  uint _2064;
  float _2099;
  float _2107;
  float _2108;
  float _2109;
  float _2111;
  float _2113;
  float _2115;
  float _2117;
  float _2121;
  float _2124;
  float _2128;
  float _2132;
  float _2134;
  float _2135;
  float _2136;
  float _2137;
  float _2139;
  float _2140;
  float _2141;
  float _2142;
  float _2144;
  float _2145;
  float _2146;
  float _2147;
  float _2149;
  float _2150;
  float _2151;
  float _2152;
  float _2164;
  float _2168;
  float _2172;
  float _2173;
  float _2174;
  float _2190;
  float _2191;
  float _2192;
  float _2193;
  float _2197;
  float _2198;
  float _2201;
  float _2212;
  float _2213;
  float _2219;
  float _2220;
  float _2232;
  float _2233;
  float _2235;
  float _2237;
  float _2238;
  float _2245;
  float _2252;
  uint _2271;
  int _2273;
  float _2276;
  int _2277;
  bool _2278;
  float _2279;
  float _2281;
  float _2283;
  float _2286;
  bool _2290;
  int _2291;
  float _2363;
  float _2366;
  int _2411;
  bool _2431;
  float _2445;
  float _2446;
  float _2448;
  float _2449;
  float _2450;
  float _2451;
  float _2453;
  float _2454;
  float _2455;
  float _2456;
  float _2458;
  float _2459;
  float _2460;
  float _2461;
  float _2463;
  float _2464;
  float _2465;
  float _2466;
  float _2482;
  bool _2499;
  float _2535;
  int _2536;
  float _2558;
  float _2559;
  uint4 _2565;
  float _2571;
  float _2574;
  float _2578;
  float _2579;
  float _2580;
  float _2581;
  float _2618;
  int __loop_jump_target = -1;
  int _18[4];
  float _26[2];
  float _27[2];
  float _28[2];
  _32 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _33 = _32.x;
  _34 = _32.y;
  _35 = _32.z;
  _36 = _32.w;
  _18[0] = _33;
  _18[1] = _34;
  _18[2] = _35;
  _18[3] = _36;
  _42 = _18[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _46 = select((((int)(SV_GroupID.x) & 16) == 0), _42, ((uint)((uint)(_42)) >> 16));
  _58 = (uint)((uint)((int)((int)(((int)((uint)((uint)(_46)) << 2)) & 1020) | (int)((int)(SV_GroupID.x) & 3)) << 3)) + (uint)(SV_GroupThreadID.x);
  _59 = (uint)((uint)((int)((int)(((uint)((uint)(_46)) >> 6) & 1020) | (int)(((uint)(SV_GroupID.x) >> 2) & 3)) << 3)) + (uint)(SV_GroupThreadID.y);
  _60 = (float)((uint)((uint)(_58)));
  _61 = (float)((uint)((uint)(_59)));
  _65 = _bufferSizeAndInvSize.z;
  _66 = _bufferSizeAndInvSize.w;
  _67 = (_60 + 0.5f) * _65;
  _68 = (_61 + 0.5f) * _66;
  _70 = (_67 * 2.0f) + -1.0f;
  _72 = 1.0f - (_68 * 2.0f);
  _74 = __3__36__0__0__g_depthStencil.Load(int3(_58, _59, 0));  // [sem: _3__36__0__0__g_depthStencil_load]
  _76 = (uint)((uint)(_74.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _79 = ((float)((uint)((uint)(_74.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _80 = _76 & 127;
  _82 = __3__36__0__0__g_sceneNormal.Load(int3(_58, _59, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
  _98 = min(1.0f, ((((float)((uint)((uint)(_82.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _99 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_82.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _100 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_82.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _102 = rsqrt(dot(float3(_98, _99, _100), float3(_98, _99, _100)));  // [sem: invLength]
  _103 = _102 * _98;
  _104 = _102 * _99;
  _105 = _102 * _100;
  _107 = (_79 == 1.0f);
  if (or((_79 < 1e-07f), _107)) {
    _110 = select(_107, 0.0f, 1.0f);
    _2635 = _110;
    _2636 = _110;
    _2637 = _110;
    _2638 = _110;  // [sem: expr_sat]
  } else {
    _113 = _nearFarProj.x;
    _114 = max(1e-07f, _79);
    _115 = _113 / _114;
    _117 = _invViewProjRelative[0].x;
    _118 = _invViewProjRelative[1].x;
    _119 = _invViewProjRelative[2].x;
    _120 = _invViewProjRelative[3].x;
    _122 = _invViewProjRelative[0].y;
    _123 = _invViewProjRelative[1].y;
    _124 = _invViewProjRelative[2].y;
    _125 = _invViewProjRelative[3].y;
    _127 = _invViewProjRelative[0].z;
    _128 = _invViewProjRelative[1].z;
    _129 = _invViewProjRelative[2].z;
    _130 = _invViewProjRelative[3].z;
    _132 = _invViewProjRelative[0].w;
    _133 = _invViewProjRelative[1].w;
    _134 = _invViewProjRelative[2].w;
    _135 = _invViewProjRelative[3].w;
    _151 = mad(_130, _114, mad(_125, _72, (_120 * _70))) + _135;
    _152 = (mad(_127, _114, mad(_122, _72, (_117 * _70))) + _132) / _151;
    _153 = (mad(_128, _114, mad(_123, _72, (_118 * _70))) + _133) / _151;
    _154 = (mad(_129, _114, mad(_124, _72, (_119 * _70))) + _134) / _151;
    _156 = rsqrt(dot(float3(_152, _153, _154), float3(_152, _153, _154)));  // [sem: invLength]
    _26[0] = 0.0f;
    _27[0] = 0.0f;
    _28[0] = 0.0f;
    _26[1] = 0.0f;
    _27[1] = 0.0f;
    _28[1] = 0.0f;
    _167 = _frameNumber.x;
    _169 = (int)(_80) + (int)(-51);
    _170 = ((uint)_169 < (uint)17);
    _172 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x;
    _173 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x;
    _174 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x;
    _176 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y;
    _177 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y;
    _178 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y;
    _180 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z;
    _181 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z;
    _182 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z;
    _184 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w;
    _185 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w;
    _186 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w;
    _190 = mad(_180, _154, mad(_176, _153, (_172 * _152))) + _184;
    _194 = mad(_181, _154, mad(_177, _153, (_173 * _152))) + _185;
    _198 = mad(_182, _154, mad(_178, _153, (_174 * _152))) + _186;
    if (saturate(_190) == _190) {
      if (and((_198 >= 0.0001f), and((_198 <= 1.0f), (saturate(_194) == _194)))) {
        _209 = (float)((uint)((uint)(_167)));
        _220 = (frac(((_209 * 92.0f) + _60) * 0.0078125f) * 128.0f) + -64.34062f;
        _221 = (frac(((_209 * 71.0f) + _61) * 0.0078125f) * 128.0f) + -72.46562f;
        _226 = frac(dot(float3((_220 * _220), (_221 * _221), (_221 * _220)), float3(20.390625f, 60.703125f, 2.4281209f)));
        _231 = _bufferSizeAndInvSize.x;
        _242 = (uint)((uint)((((int)((uint)((uint)((uint)(_167)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_167)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_167)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_61 * _231) + _60));
        _250 = (uint)((uint)((((int)((uint)((uint)((uint)(_242)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_242)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_242)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_167));
        _258 = (uint)((uint)((((int)((uint)((uint)((uint)(_250)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_250)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_250)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_242));
        _266 = (uint)((uint)((((int)((uint)((uint)((uint)(_258)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_258)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_258)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_250));
        _274 = (uint)((uint)((((int)((uint)((uint)((uint)(_266)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_266)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_266)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_258));
        _282 = (uint)((uint)((((int)((uint)((uint)((uint)(_274)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_274)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_274)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_266));
        _290 = (uint)((uint)((((int)((uint)((uint)((uint)(_282)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_282)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_282)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_274));
        _298 = (uint)((uint)((((int)((uint)((uint)((uint)(_290)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_290)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_290)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_282));
        _306 = (uint)((uint)((((int)((uint)((uint)((uint)(_298)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_298)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_298)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_290));
        _314 = (uint)((uint)((((int)((uint)((uint)((uint)(_306)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_306)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_306)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_298));
        _322 = (uint)((uint)((((int)((uint)((uint)((uint)(_314)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_314)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_314)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_306));
        _330 = (uint)((uint)((((int)((uint)((uint)((uint)(_322)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_322)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_322)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_314));
        _338 = (uint)((uint)((((int)((uint)((uint)((uint)(_330)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_330)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_330)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_322));
        _346 = (uint)((uint)((((int)((uint)((uint)((uint)(_338)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_338)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_338)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_330));
        _354 = (uint)((uint)((((int)((uint)((uint)((uint)(_346)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_346)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_346)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_338));
        _362 = (uint)((uint)((((int)((uint)((uint)((uint)(_354)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_354)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_354)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_346));
        if ((_354 & 16777215) == 0) {
          _375 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_362)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_362)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_362)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_354))));
        } else {
          _375 = _354;
        }
        _380 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_375)) * (uint)(48271))) & 16777215)))) * 3.8146377e-06f);
        _387 = frac((((float)((uint)((uint)(_380)))) * 0.015625f) + (((float)((uint)((uint)(((int)((uint)(_226 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f));
        _393 = (_387 * 2.0f) + -1.0f;
        _394 = (((float)((uint)((uint)(reversebits(_380) ^ ((int)((uint)(_226 * 2.8747837e+08f))))))) * 4.656613e-10f) + -1.0f;
        _396 = rsqrt(dot(float2(_393, _394), float2(_393, _394)));  // [sem: invLength]
        _399 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[0].x;
        _400 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[0].y;
        _403 = ((_387 * 0.0009765625f) + -0.00048828125f) * _396;
        _405 = (_394 * _396) * 0.00048828125f;
        _407 = (_403 * _399) + _190;
        _408 = (_405 * _400) + _194;
        _413 = frac((_407 * 1024.0f) + -0.5f);
        _417 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_407, _408));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _422 = _198 + -0.005f;
        _427 = select((_417.w > _422), 1.0f, 0.0f);
        _429 = select((_417.x > _422), 1.0f, 0.0f);
        _436 = ((select((_417.z > _422), 1.0f, 0.0f) - _427) * _413) + _427;
        _442 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[1].x;
        _443 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[1].y;
        _446 = (_442 * _403) + _190;
        _447 = (_443 * _405) + _194;
        _452 = frac((_446 * 1024.0f) + -0.5f);
        _454 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_446, _447));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _463 = select((_454.w > _422), 1.0f, 0.0f);
        _465 = select((_454.x > _422), 1.0f, 0.0f);
        _472 = ((select((_454.z > _422), 1.0f, 0.0f) - _463) * _452) + _463;
        _479 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[2].x;
        _480 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[2].y;
        _483 = (_479 * _403) + _190;
        _484 = (_480 * _405) + _194;
        _489 = frac((_483 * 1024.0f) + -0.5f);
        _491 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_483, _484));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _500 = select((_491.w > _422), 1.0f, 0.0f);
        _502 = select((_491.x > _422), 1.0f, 0.0f);
        _509 = ((select((_491.z > _422), 1.0f, 0.0f) - _500) * _489) + _500;
        _516 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[3].x;
        _517 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[3].y;
        _520 = (_516 * _403) + _190;
        _521 = (_517 * _405) + _194;
        _526 = frac((_520 * 1024.0f) + -0.5f);
        _528 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_520, _521));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _537 = select((_528.w > _422), 1.0f, 0.0f);
        _539 = select((_528.x > _422), 1.0f, 0.0f);
        _546 = ((select((_528.z > _422), 1.0f, 0.0f) - _537) * _526) + _537;
        _554 = ((((saturate((((((select((_454.y > _422), 1.0f, 0.0f) - _465) * _452) + _465) - _472) * frac((_447 * 1024.0f) + -0.5f)) + _472) + saturate((((((select((_417.y > _422), 1.0f, 0.0f) - _429) * _413) + _429) - _436) * frac((_408 * 1024.0f) + -0.5f)) + _436)) + saturate((((((select((_491.y > _422), 1.0f, 0.0f) - _502) * _489) + _502) - _509) * frac((_484 * 1024.0f) + -0.5f)) + _509)) + saturate((((((select((_528.y > _422), 1.0f, 0.0f) - _539) * _526) + _539) - _546) * frac((_521 * 1024.0f) + -0.5f)) + _546)) * 0.25f);
      } else {
        _554 = 1.0f;
      }
    } else {
      _554 = 1.0f;
    }
    _557 = min(max((_115 * 0.002f), 0.005f), 0.5f);
    _558 = ((uint)_169 > (uint)16);
    if (_558) {
      _567 = ((_557 * _103) + _152);
      _568 = ((_557 * _104) + _153);
      _569 = ((_557 * _105) + _154);
    } else {
      _567 = _152;
      _568 = _153;
      _569 = _154;
    }
    _571 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
    _577 = sqrt(((_153 * _153) + (_152 * _152)) + (_154 * _154));
    _579 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x;
    _580 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x;
    _581 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x;
    _583 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y;
    _584 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y;
    _585 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y;
    _587 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z;
    _588 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z;
    _589 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z;
    _591 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w;
    _592 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w;
    _593 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w;
    _597 = mad(_587, _569, mad(_583, _568, (_579 * _567))) + _591;
    _601 = mad(_588, _569, mad(_584, _568, (_580 * _567))) + _592;
    _605 = mad(_589, _569, mad(_585, _568, (_581 * _567))) + _593;
    _606 = 4.0f / _571;
    _607 = 1.0f - _606;
    if (!or(or((!(_597 <= _607)), (!(_597 >= _606))), (!(_601 <= _607)))) {
      if (and((_577 < 128.0f), and((_605 >= -1.0f), and((_605 <= 1.0f), (_601 >= _606))))) {
        _632 = max(0.0f, ((abs((_597 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _633 = max(0.0f, ((abs((_601 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _26[1] = _597;
        _27[1] = _601;
        _28[1] = _605;
        _639 = _terrainNormalParams.y;
        _643 = select((_639 > 0.0f), 2e-05f, 8e-05f);
        _644 = 1;
        _645 = sqrt((_633 * _633) + (_632 * _632));
      } else {
        _643 = 0.0f;
        _644 = 0;
        _645 = 0.0f;
      }
    } else {
      _643 = 0.0f;
      _644 = 0;
      _645 = 0.0f;
    }
    _647 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x;
    _648 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x;
    _649 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x;
    _651 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y;
    _652 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y;
    _653 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y;
    _655 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z;
    _656 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z;
    _657 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z;
    _659 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w;
    _660 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w;
    _661 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w;
    _665 = mad(_655, _569, mad(_651, _568, (_647 * _567))) + _659;
    _669 = mad(_656, _569, mad(_652, _568, (_648 * _567))) + _660;
    _673 = mad(_657, _569, mad(_653, _568, (_649 * _567))) + _661;
    if (!or(or((!(_665 >= _606)), (!(_665 <= _607))), (!(_669 <= _607)))) {
      if (and((_577 < 128.0f), and((_673 >= -1.0f), and((_669 >= _606), (_673 <= 1.0f))))) {
        _698 = max(0.0f, ((abs((_665 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _699 = max(0.0f, ((abs((_669 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _26[0] = _665;
        _27[0] = _669;
        _28[0] = _673;
        _705 = _terrainNormalParams.y;
        _709 = select((_705 > 0.0f), 5e-06f, 2e-05f);
        _710 = 1;
        _711 = 0;
        _712 = sqrt((_699 * _699) + (_698 * _698));
      } else {
        _709 = _643;
        _710 = _644;
        _711 = _644;
        _712 = _645;
      }
    } else {
      _709 = _643;
      _710 = _644;
      _711 = _644;
      _712 = _645;
    }
    _713 = (_710 == 0);
    [branch]
    if (_713) {
      _716 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
      _718 = _viewPos.x;
      _719 = _viewPos.y;
      _720 = _viewPos.z;
      _721 = _718 + _567;
      _722 = _719 + _568;
      _723 = _720 + _569;
      _725 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x;
      _726 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y;
      _727 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z;
      _728 = _721 - _725;
      _729 = _722 - _726;
      _730 = _723 - _727;
      _732 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x;
      _733 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x;
      _734 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x;
      _736 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y;
      _737 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y;
      _738 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y;
      _740 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z;
      _741 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z;
      _742 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z;
      _744 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w;
      _745 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w;
      _746 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w;
      _750 = mad(_740, _730, mad(_736, _729, (_732 * _728))) + _744;
      _754 = mad(_741, _730, mad(_737, _729, (_733 * _728))) + _745;
      _758 = mad(_742, _730, mad(_738, _729, (_734 * _728))) + _746;
      _759 = 2.0f / _716;
      _760 = 1.0f - _759;
      if (!or(or((!(_750 <= _760)), (!(_750 >= _759))), (!(_754 <= _760)))) {
        if (and((_758 >= 0.0001f), and((_758 <= 1.0f), (_754 >= _759)))) {
          _26[1] = _750;
          _27[1] = _754;
          _28[1] = _758;
          _774 = 0.0002f;
          _775 = 1;
          _776 = 1;
        } else {
          _774 = _709;
          _775 = 0;
          _776 = _711;
        }
      } else {
        _774 = _709;
        _775 = 0;
        _776 = _711;
      }
      _778 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x;
      _779 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y;
      _780 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z;
      _781 = _721 - _778;
      _782 = _722 - _779;
      _783 = _723 - _780;
      _785 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x;
      _786 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x;
      _787 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x;
      _789 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y;
      _790 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y;
      _791 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y;
      _793 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z;
      _794 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z;
      _795 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z;
      _797 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w;
      _798 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w;
      _799 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w;
      _803 = mad(_793, _783, mad(_789, _782, (_785 * _781))) + _797;
      _807 = mad(_794, _783, mad(_790, _782, (_786 * _781))) + _798;
      _811 = mad(_795, _783, mad(_791, _782, (_787 * _781))) + _799;
      if (!or(or((!(_803 >= _759)), (!(_803 <= _760))), (!(_807 <= _760)))) {
        if (and((_811 >= 0.0001f), and((_807 >= _759), (_811 <= 1.0f)))) {
          _26[0] = _803;
          _27[0] = _807;
          _28[0] = _811;
          _825 = 0.0002f;
          _826 = 1;
          _827 = 0;
        } else {
          _825 = _774;
          _826 = _775;
          _827 = _776;
        }
      } else {
        _825 = _774;
        _826 = _775;
        _827 = _776;
      }
    } else {
      _825 = _709;
      _826 = 1;
      _827 = _711;
    }
    _828 = _bufferSizeAndInvSize.x;
    _829 = _bufferSizeAndInvSize.y;
    _843 = (uint)((uint)((((int)((uint)((uint)((uint)(_167)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_167)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_167)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_61 * _828) + _60));
    _851 = (uint)((uint)((((int)((uint)((uint)((uint)(_843)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_843)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_843)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_167));
    _859 = (uint)((uint)((((int)((uint)((uint)((uint)(_851)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_851)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_851)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_843));
    _867 = (uint)((uint)((((int)((uint)((uint)((uint)(_859)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_859)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_859)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_851));
    _875 = (uint)((uint)((((int)((uint)((uint)((uint)(_867)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_867)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_867)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_859));
    _883 = (uint)((uint)((((int)((uint)((uint)((uint)(_875)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_875)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_875)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_867));
    _891 = (uint)((uint)((((int)((uint)((uint)((uint)(_883)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_883)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_883)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_875));
    _899 = (uint)((uint)((((int)((uint)((uint)((uint)(_891)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_891)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_891)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_883));
    _907 = (uint)((uint)((((int)((uint)((uint)((uint)(_899)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_899)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_899)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_891));
    _915 = (uint)((uint)((((int)((uint)((uint)((uint)(_907)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_907)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_907)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_899));
    _923 = (uint)((uint)((((int)((uint)((uint)((uint)(_915)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_915)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_915)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_907));
    _931 = (uint)((uint)((((int)((uint)((uint)((uint)(_923)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_923)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_923)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_915));
    _939 = (uint)((uint)((((int)((uint)((uint)((uint)(_931)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_931)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_931)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_923));
    _947 = (uint)((uint)((((int)((uint)((uint)((uint)(_939)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_939)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_939)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_931));
    _955 = (uint)((uint)((((int)((uint)((uint)((uint)(_947)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_947)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_947)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_939));
    _963 = (uint)((uint)((((int)((uint)((uint)((uint)(_955)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_955)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_955)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_947));
    _965 = ((_955 & 16777215) == 0);
    [branch]
    if (_713) {
      _1657 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
      _1658 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
      _1659 = _26[min((uint)(_827), 1u)];
      _1660 = _27[min((uint)(_827), 1u)];
      _1661 = _28[min((uint)(_827), 1u)];
      if (_965) {
        _1672 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_963)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_963)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_963)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_955))));
      } else {
        _1672 = _955;
      }
      _1673 = _1657 * 2.0f;
      _1674 = _1658 * 2.0f;
      _1681 = _1657 * 2.3841858e-07f;
      _1683 = _1658 * 2.3841858e-07f;
      _1687 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1672)) * (uint)(48271))) & 16777215)))) * _1681) - _1673) + _1659;
      _1688 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1672)) * (uint)(-1964877855))) & 16777215)))) * _1683) - _1674) + _1660;
      _1689 = (float)((uint)((uint)(_827)));
      _1696 = _1661 - _825;
      _1712 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1672)) * (uint)(-856141137))) & 16777215)))) * _1681) - _1673) + _1659;
      _1713 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1672)) * (uint)(-613502015))) & 16777215)))) * _1683) - _1674) + _1660;
      _1724 = (saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1712, _1713, _1689), _1696)).x)) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1687, _1688, _1689), _1696)).x))) * 0.5f;
      _1725 = (max(0.0f, (_1661 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1712, _1713, _1689), 0.0f))).x))) + max(0.0f, (_1661 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1687, _1688, _1689), 0.0f))).x)))) * 0.5f;
      _1731 = saturate(_1724 * _1724);  // [sem: expr_sat]
      _1732 = saturate(_1725 * _1725);  // [sem: expr_sat]
      _1733 = 1.0h;
      _1734 = 1.0h;
      _1735 = 1.0h;
    } else {
      _967 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
      _968 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.z;
      _969 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.w;
      _970 = _26[min((uint)(_827), 1u)];
      _971 = _27[min((uint)(_827), 1u)];
      _972 = _28[min((uint)(_827), 1u)];
      _974 = select((_827 == 0), 2.5f, 1.0f);
      if (_965) {
        _987 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_963)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_963)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_963)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_955))));
      } else {
        _987 = _955;
      }
      _988 = select(_170, (_974 * 0.75f), _974) * 0.66f;
      _989 = _988 * _968;
      _990 = _988 * _969;
      _997 = _989 * 1.1920929e-07f;
      _999 = _990 * 1.1920929e-07f;
      _1004 = _shadowAOParams.y;
      _1006 = min(100.0f, _1004) * 0.85f;
      // RenoDX: >>> [Patch: ShadowMapStart] [Version: 2.05.01]
      // Description: Where the per-frame shadow maps take over from ray tracing. The game leaves every caster inside
      //              a box of this size to ray tracing alone, so bodies that are not ray traced cast nothing there.
      //              Past the row's distance from the camera (_115 is the pixel's view depth) the box closes to
      //              nothing and every caster in the maps counts; at Vanilla the game's own value is kept.
      if (SHADOW_MAP_START_STEP != 0.f) {
        _1006 = lerp(_1006, -12.0f, SHADOW_MAP_HAND_OVER(_115));
      }
      // RenoDX: <<< [Patch: ShadowMapStart]
      _1007 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(48271))) & 16777215)))) * _997) - _989) + _970;
      _1008 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1964877855))) & 16777215)))) * _999) - _990) + _971;
      _1011 = (_1007 * _967) + -0.5f;
      _1012 = (_1008 * _571) + -0.5f;
      _1013 = frac(_1011);
      _1014 = frac(_1012);
      _1017 = (int)(floor(_1011));
      _1018 = (int)(floor(_1012));
      _1019 = (uint)(_967);
      _1020 = (uint)(_571);
      _1021 = (uint)((uint)(_1017)) + (uint)(1);
      _1022 = (uint)((uint)(_1018)) + (uint)(1);
      if (!or(((uint)_1017 > (uint)_1019), ((uint)_1018 > (uint)_1020))) {
        _1028 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1017, _1018, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1030 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1021, _1018, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1032 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1017, _1022, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1034 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1021, _1022, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1037 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_1017, _1018, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _1045 = max(0.0f, (_972 - _1028.x));
        _1047 = max(0.0f, (_972 - _1032.x));
        _1061 = saturate(exp2((_1028.x - _972) * 432808.5f));  // [sem: expr_sat]
        _1063 = saturate(exp2((_1032.x - _972) * 432808.5f));  // [sem: expr_sat]
        _1073 = ((saturate(exp2((_1030.x - _972) * 432808.5f)) - _1061) * _1013) + _1061;
        _1074 = ((max(0.0f, (_972 - _1030.x)) - _1045) * _1013) + _1045;
        _1103 = (int)(_827) << 2;
        _1105 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1103) + (int)(58)))];
        _1106 = _1105.x;
        _1107 = _1105.y;
        _1108 = _1105.z;
        _1110 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1103) + (int)(59)))];
        _1111 = _1110.x;
        _1112 = _1110.y;
        _1113 = _1110.z;
        _1115 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1103) + (int)(60)))];
        _1116 = _1115.x;
        _1117 = _1115.y;
        _1118 = _1115.z;
        _1120 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1103) + (int)(61)))];
        _1121 = _1120.x;
        _1122 = _1120.y;
        _1123 = _1120.z;
        _1125 = mad(_1111, _1008, (_1106 * _1007));
        _1127 = mad(_1116, _1028.x, _1125) + _1121;
        _1129 = mad(_1112, _1008, (_1107 * _1007));
        _1131 = mad(_1117, _1028.x, _1129) + _1122;
        _1133 = mad(_1113, _1008, (_1108 * _1007));
        _1135 = mad(_1118, _1028.x, _1133) + _1123;
        _1136 = -4.0f - _1006;
        _1154 = mad(_1116, _1030.x, _1125) + _1121;
        _1156 = mad(_1117, _1030.x, _1129) + _1122;
        _1158 = mad(_1118, _1030.x, _1133) + _1123;
        _1176 = mad(_1116, _1032.x, _1125) + _1121;
        _1178 = mad(_1117, _1032.x, _1129) + _1122;
        _1180 = mad(_1118, _1032.x, _1133) + _1123;
        _1198 = mad(_1116, _1034.x, _1125) + _1121;
        _1200 = mad(_1117, _1034.x, _1129) + _1122;
        _1202 = mad(_1118, _1034.x, _1133) + _1123;
        _1227 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1017, _1018, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1127 + _1136), (_1136 - _1127)) * 0.25f), (max((_1131 + _1136), (_1136 - _1131)) * 0.25f)), (max((_1135 + _1136), (_1136 - _1135)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1021, _1018, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1154 + _1136), (_1136 - _1154)) * 0.25f), (max((_1156 + _1136), (_1136 - _1156)) * 0.25f)), (max((_1158 + _1136), (_1136 - _1158)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1017, _1022, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1176 + _1136), (_1136 - _1176)) * 0.25f), (max((_1178 + _1136), (_1136 - _1178)) * 0.25f)), (max((_1180 + _1136), (_1136 - _1180)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1021, _1022, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1198 + _1136), (_1136 - _1198)) * 0.25f), (max((_1200 + _1136), (_1136 - _1200)) * 0.25f)), (max((_1202 + _1136), (_1136 - _1202)) * 0.25f)))))) * ((_1073 + -1.0f) + (((_1063 - _1073) + ((saturate(exp2((_1034.x - _972) * 432808.5f)) - _1063) * _1013)) * _1014))) + 1.0f);
        _1228 = ((((_1047 - _1074) + ((max(0.0f, (_972 - _1034.x)) - _1047) * _1013)) * _1014) + _1074);
        _1229 = false;
        _1230 = (half)(_1037.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1231 = (half)(_1037.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1232 = (half)(_1037.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _1227 = 1.0f;
        _1228 = 0.0f;
        _1229 = true;
        _1230 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1231 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1232 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      _1233 = select(_1229, 0.0f, _1230);
      _1234 = select(_1229, 0.0f, _1231);
      _1235 = select(_1229, 0.0f, _1232);
      _1236 = select(_1229, 0.0f, _1227);
      _1237 = select(_1229, 0.0f, _1228);
      _1238 = select(_1229, 0.0f, 1.0f);
      _1249 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-856141137))) & 16777215)))) * _997) - _989) + _970;
      _1250 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-613502015))) & 16777215)))) * _999) - _990) + _971;
      _1253 = (_1249 * _967) + -0.5f;
      _1254 = (_1250 * _571) + -0.5f;
      _1255 = frac(_1253);
      _1256 = frac(_1254);
      _1259 = (int)(floor(_1253));
      _1260 = (int)(floor(_1254));
      _1261 = (uint)((uint)(_1259)) + (uint)(1);
      _1262 = (uint)((uint)(_1260)) + (uint)(1);
      if (!or(((uint)_1259 > (uint)_1019), ((uint)_1260 > (uint)_1020))) {
        _1268 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1259, _1260, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1270 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1261, _1260, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1272 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1259, _1262, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1274 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1261, _1262, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1277 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_1259, _1260, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _1285 = max(0.0f, (_972 - _1268.x));
        _1287 = max(0.0f, (_972 - _1272.x));
        _1301 = saturate(exp2((_1268.x - _972) * 432808.5f));  // [sem: expr_sat]
        _1303 = saturate(exp2((_1272.x - _972) * 432808.5f));  // [sem: expr_sat]
        _1313 = ((saturate(exp2((_1270.x - _972) * 432808.5f)) - _1301) * _1255) + _1301;
        _1314 = ((max(0.0f, (_972 - _1270.x)) - _1285) * _1255) + _1285;
        _1343 = (int)(_827) << 2;
        _1345 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1343) + (int)(58)))];
        _1346 = _1345.x;
        _1347 = _1345.y;
        _1348 = _1345.z;
        _1350 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1343) + (int)(59)))];
        _1351 = _1350.x;
        _1352 = _1350.y;
        _1353 = _1350.z;
        _1355 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1343) + (int)(60)))];
        _1356 = _1355.x;
        _1357 = _1355.y;
        _1358 = _1355.z;
        _1360 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1343) + (int)(61)))];
        _1361 = _1360.x;
        _1362 = _1360.y;
        _1363 = _1360.z;
        _1365 = mad(_1351, _1250, (_1346 * _1249));
        _1367 = mad(_1356, _1268.x, _1365) + _1361;
        _1369 = mad(_1352, _1250, (_1347 * _1249));
        _1371 = mad(_1357, _1268.x, _1369) + _1362;
        _1373 = mad(_1353, _1250, (_1348 * _1249));
        _1375 = mad(_1358, _1268.x, _1373) + _1363;
        _1376 = -4.0f - _1006;
        _1394 = mad(_1356, _1270.x, _1365) + _1361;
        _1396 = mad(_1357, _1270.x, _1369) + _1362;
        _1398 = mad(_1358, _1270.x, _1373) + _1363;
        _1416 = mad(_1356, _1272.x, _1365) + _1361;
        _1418 = mad(_1357, _1272.x, _1369) + _1362;
        _1420 = mad(_1358, _1272.x, _1373) + _1363;
        _1438 = mad(_1356, _1274.x, _1365) + _1361;
        _1440 = mad(_1357, _1274.x, _1369) + _1362;
        _1442 = mad(_1358, _1274.x, _1373) + _1363;
        _1467 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1259, _1260, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1367 + _1376), (_1376 - _1367)) * 0.25f), (max((_1371 + _1376), (_1376 - _1371)) * 0.25f)), (max((_1375 + _1376), (_1376 - _1375)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1261, _1260, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1394 + _1376), (_1376 - _1394)) * 0.25f), (max((_1396 + _1376), (_1376 - _1396)) * 0.25f)), (max((_1398 + _1376), (_1376 - _1398)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1259, _1262, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1416 + _1376), (_1376 - _1416)) * 0.25f), (max((_1418 + _1376), (_1376 - _1418)) * 0.25f)), (max((_1420 + _1376), (_1376 - _1420)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1261, _1262, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1438 + _1376), (_1376 - _1438)) * 0.25f), (max((_1440 + _1376), (_1376 - _1440)) * 0.25f)), (max((_1442 + _1376), (_1376 - _1442)) * 0.25f)))))) * ((_1313 + -1.0f) + (((_1303 - _1313) + ((saturate(exp2((_1274.x - _972) * 432808.5f)) - _1303) * _1255)) * _1256))) + 1.0f);
        _1468 = ((((_1287 - _1314) + ((max(0.0f, (_972 - _1274.x)) - _1287) * _1255)) * _1256) + _1314);
        _1469 = false;
        _1470 = (half)(_1277.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1471 = (half)(_1277.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1472 = (half)(_1277.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _1467 = 1.0f;
        _1468 = 0.0f;
        _1469 = true;
        _1470 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1471 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1472 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_1469) {
        _1481 = ((half)(_1470 + _1233));
        _1482 = ((half)(_1471 + _1234));
        _1483 = ((half)(_1472 + _1235));
        _1484 = (_1467 + _1236);
        _1485 = (_1468 + _1237);
        _1486 = (_1238 + 1.0f);
      } else {
        _1481 = _1233;
        _1482 = _1234;
        _1483 = _1235;
        _1484 = _1236;
        _1485 = _1237;
        _1486 = _1238;
      }
      _1488 = 1.0f / max(_1486, 1.0f);
      _1498 = max((_1486 + 1.0f), 1.0f);
      _1502 = half(float(_1481 + _1470) / _1498);
      _1503 = half(float(_1482 + _1471) / _1498);
      _1504 = half(float(_1483 + _1472) / _1498);
      if (_827 == 1) {
        _1507 = float(_1502);
        _1508 = float(_1503);
        _1509 = float(_1504);
        _1510 = -0.0f - _712;
        _1524 = (half)(half((_1507 + _712) + (_1507 * _1510)));
        _1525 = (half)(half((_1508 + _712) + (_1508 * _1510)));
        _1526 = (half)(half((_1509 + _712) + (_1509 * _1510)));
      } else {
        _1524 = _1502;
        _1525 = _1503;
        _1526 = _1504;
      }
      _1529 = __3__36__0__0__g_raytracedShadow.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_67, _68), 0.0f);  // [sem: _3__36__0__0__g_raytracedShadow_sampleLod]
      _1534 = _115 * 0.05f;
      _1536 = 1.0f / _828;
      _1537 = 1.0f / _829;
      _1546 = _1529.x;
      _1547 = 1.0f;
      _1548 = 0;
      while(true) {
        _1557 = (float)((int)(_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1548)) * (uint)(2))))), 15u)]));
        _1558 = (float)((int)(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1548)) * (uint)(2))))), 15u)]));
        _1559 = _1557 + _60;
        _1560 = _1558 + _61;
        _1573 = ((_1536 * 2.0f) * _1559) + -1.0f;
        _1574 = 1.0f - ((_1537 * 2.0f) * _1560);
        _1576 = _nearFarProj.x;
        _1577 = max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthStencil.Load(int3(((int)(_1559)), ((int)(_1560)), 0)))).x) & 16777215)))) * 5.960465e-08f));
        _1580 = _invViewProjRelative[0].x;
        _1581 = _invViewProjRelative[1].x;
        _1582 = _invViewProjRelative[2].x;
        _1583 = _invViewProjRelative[3].x;
        _1585 = _invViewProjRelative[0].y;
        _1586 = _invViewProjRelative[1].y;
        _1587 = _invViewProjRelative[2].y;
        _1588 = _invViewProjRelative[3].y;
        _1590 = _invViewProjRelative[0].z;
        _1591 = _invViewProjRelative[1].z;
        _1592 = _invViewProjRelative[2].z;
        _1593 = _invViewProjRelative[3].z;
        _1595 = _invViewProjRelative[0].w;
        _1596 = _invViewProjRelative[1].w;
        _1597 = _invViewProjRelative[2].w;
        _1598 = _invViewProjRelative[3].w;
        _1614 = mad(_1593, _1577, mad(_1588, _1574, (_1583 * _1573))) + _1598;
        _1618 = ((mad(_1590, _1577, mad(_1585, _1574, (_1580 * _1573))) + _1595) / _1614) - _152;
        _1619 = ((mad(_1591, _1577, mad(_1586, _1574, (_1581 * _1573))) + _1596) / _1614) - _153;
        _1620 = ((mad(_1592, _1577, mad(_1587, _1574, (_1582 * _1573))) + _1597) / _1614) - _154;
        _1626 = sqrt(((_1619 * _1619) + (_1618 * _1618)) + (_1620 * _1620));
        _1628 = abs((_1576 / _1577) - _115);
        _1629 = _1628 * _1628;
        if (!(_1629 > (_1534 * _1534))) {
          _1649 = (exp2((-1.442695f / ((_115 * 0.02f) + 0.25f)) * ((_1629 * 20.0f) + ((_1626 * _1626) * 0.02f))) * max(0.02f, _1529.y));
        } else {
          _1649 = 0.0f;
        }
        _1651 = (_1649 * (((float2)(__3__36__0__0__g_raytracedShadow.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((_1557 * _1536) + _67), ((_1558 * _1537) + _68)), 0.0f))).x)) + _1546;
        _1652 = _1649 + _1547;
        _1653 = (int)(_1548) + (int)(1);
        if (!(_1653 == 8)) {
          _1546 = _1651;
          _1547 = _1652;
          _1548 = _1653;
          continue;
        }
        break;
        break;
      }
      _1731 = min(_554, min((_1488 * _1484), ((1.0f / max(1e-06f, _1652)) * _1651)));  // [sem: expr_sat]
      _1732 = (_1488 * _1485);  // [sem: expr_sat]
      _1733 = _1524;
      _1734 = _1525;
      _1735 = _1526;
    }
    _1736 = (_826 != 0);
    _1738 = min(_554, select(_1736, _1731, 1.0f));
    _1742 = select((_710 != 0), select(_1736, (_1732 * 400.0f), 4e+06f), 1.0f);
    _1754 = _shadowAOParams.x;
    _1757 = (_1738 - (_1754 * _1738)) + _1754;
    [branch]
    if (_1757 > 0.0f) {
      _1767 = _76 & 126;
      _1768 = (_1767 == 64);
      _1769 = (_80 == 66);
      _1770 = or(_1768, _1769);
      _1771 = select(_1770, 2.0f, 4.0f);
      _1774 = _sunDirection.y;
      bool __branch_chain_1766;
      if (_1774 > 0.0f) {
        __branch_chain_1766 = true;
      } else {
        _1778 = _moonDirection.y;
        if (_1774 > _1778) {
          __branch_chain_1766 = true;
        } else {
          __branch_chain_1766 = false;
        }
      }
      if (__branch_chain_1766) {
        _1781 = _sunDirection.x;
        _1782 = _sunDirection.z;
        _1787 = _1781;
        _1788 = _1774;
        _1789 = _1782;
      } else {
        _1784 = _moonDirection.x;
        _1785 = _moonDirection.z;
        _1787 = _1784;
        _1788 = _1778;
        _1789 = _1785;
      }
      _1790 = _58 & 3;
      _1794 = _59 & 3;
      _1800 = (uint)((uint)((uint)(_167)) * (uint)(1551)) + (uint)((uint)((int)(((int)((int)((int)(_1794) << 1) | (int)(_1794)) << 1) & 10) | (int)(((int)((int)(_1790) << 1) | (int)(_1790)) & 5)));
      _1805 = (int)(((int)((uint)((uint)(_1800)) << 2)) & -858993460) | (int)(((uint)((uint)(_1800)) >> 2) & 858993459);
      _1810 = (int)(((int)((uint)((uint)(_1805)) << 1)) & 10) | (int)(((uint)((uint)(_1805)) >> 1) & 21);
      _1812 = _frameNumber.x;
      _1813 = (float)((uint)((uint)(_1812)));
      _1824 = (frac(((_1813 * 92.0f) + _60) * 0.0078125f) * 128.0f) + -64.34062f;
      _1825 = (frac(((_1813 * 71.0f) + _61) * 0.0078125f) * 128.0f) + -72.46562f;
      _1830 = frac(dot(float3((_1824 * _1824), (_1825 * _1825), (_1825 * _1824)), float3(20.390625f, 60.703125f, 2.4281209f)));
      _1845 = _shadowAOParams.z;
      _1846 = frac((((float)((uint)((uint)(((int)((uint)(_1830 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_1810)))) * 0.03125f)) * 6.2831855f;
      _1850 = (((1.0f - _1845) * 2.3283064e-10f) * ((float)((uint)((uint)(reversebits(_1810) ^ ((int)((uint)(_1830 * 2.8747837e+08f)))))))) + _1845;
      _1853 = sqrt(1.0f - (_1850 * _1850));
      _1856 = cos(_1846) * _1853;
      _1857 = sin(_1846) * _1853;
      _1859 = select((_1789 >= 0.0f), 1.0f, -1.0f);
      _1862 = -0.0f - (1.0f / (_1859 + _1789));
      _1863 = _1788 * _1862;
      _1864 = _1863 * _1787;
      _1865 = _1859 * _1787;
      _1874 = mad(_1850, _1787, mad(_1857, _1864, ((((_1865 * _1787) * _1862) + 1.0f) * _1856)));
      _1878 = mad(_1850, _1788, mad(_1857, (_1859 + (_1863 * _1788)), ((_1856 * _1859) * _1864)));
      _1882 = mad(_1850, _1789, mad(_1857, (-0.0f - _1788), (-0.0f - (_1865 * _1856))));
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla contact-shadow ray direction is the sun/moon direction rotated onto a
      //              randomly sampled cone that changes every frame, which the shadow denoiser is expected
      //              to resolve. Contact Micro Shadows adds extra sub-pixel occlusion on top of this march,
      //              and the per-frame cone wobble makes that added detail crawl and shimmer between frames.
      //              While any Contact Micro Shadows quality level is active this substitutes the unrotated
      //              light direction so the added detail is temporally stable; with the feature Off the
      //              vanilla jittered direction is left untouched.
      if (CONTACT_SHADOW_STABLE_DIRECTION == 1.f) {
        _1874 = _1787;
        _1878 = _1788;
        _1882 = _1789;
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _1883 = select(_1768, 10, 2);
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla screen-space contact-shadow ray takes only 2 or 10 march steps depending
      //              on the material class, which undersamples thin and small occluders and leaves gaps in
      //              the contact darkening. While a Contact Micro Shadows quality level is active this
      //              raises the step count toward the quality-dependent ray-traced-lane target; at the Off
      //              value the tuning weight is 0 and the vanilla step count is used unchanged.
      if (CONTACT_SHADOW_RT_TUNING > 0.f) {
        _1883 = (int)(lerp(float(_1883), CONTACT_SHADOW_RT_MARCH_SAMPLES, CONTACT_SHADOW_RT_TUNING) + 0.5f);
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_170) {
        _1889 = min(0.5f, ((_115 * 0.0025f) + 0.25f));
      } else {
        _1889 = 1.0f;
      }
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Sets how far along the light direction the contact shadow is allowed to march.
      //              Vanilla caps this path at a 0.01 world-space reach, which is too short to pick up
      //              contact occlusion from anything larger than immediate sub-pixel detail. The lerp
      //              extends the reach toward the quality-dependent ray-traced-lane target; at the Off
      //              value the tuning weight is 0 and the lerp returns the vanilla 0.01 exactly.
      _1895 = ((abs(_1788) * (select(_1770, 12.0f, 2.0f) - _1771)) + _1771) * select(_170, lerp(0.01f, CONTACT_SHADOW_RT_REACH_TARGET, CONTACT_SHADOW_RT_TUNING), 0.1f);
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_170) {
        _1905 = max((_115 * select(or((_80 == 40), ((uint)((int)(_80) + (int)(-11)) < (uint)9)), 0.008f, 0.03f)), _1895);
      } else {
        _1905 = _1895;
      }
      _1917 = _terrainNormalParams.z;
      _1918 = (_1917 > 0.0f);
      if (_1918) {
        _1922 = (float)((uint)((uint)(((int)((uint)((uint)(_1812)) * (uint)(73))) & 255)));
        _2083 = frac(frac(dot(float2(((_1922 * 32.665f) + _60), ((_1922 * 11.815f) + _61)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
      } else {
        _1933 = _bufferSizeAndInvSize.x;
        _1944 = (uint)((uint)((_1933 * _61) + _60)) + (uint)((uint)((((int)((uint)((uint)((uint)(_1812)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1812)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_1812)) >> 5) + (int)(-939442524))));
        _1952 = (uint)((uint)((((int)((uint)((uint)((uint)(_1944)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1944)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1944)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1812));
        _1960 = (uint)((uint)((((int)((uint)((uint)((uint)(_1952)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1952)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1952)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1944));
        _1968 = (uint)((uint)((((int)((uint)((uint)((uint)(_1960)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1960)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1960)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1952));
        _1976 = (uint)((uint)((((int)((uint)((uint)((uint)(_1968)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1968)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1968)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1960));
        _1984 = (uint)((uint)((((int)((uint)((uint)((uint)(_1976)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1976)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1976)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1968));
        _1992 = (uint)((uint)((((int)((uint)((uint)((uint)(_1984)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1984)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1984)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1976));
        _2000 = (uint)((uint)((((int)((uint)((uint)((uint)(_1992)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1992)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1992)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1984));
        _2008 = (uint)((uint)((((int)((uint)((uint)((uint)(_2000)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2000)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_2000)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1992));
        _2016 = (uint)((uint)((((int)((uint)((uint)((uint)(_2008)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2008)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_2008)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2000));
        _2024 = (uint)((uint)((((int)((uint)((uint)((uint)(_2016)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2016)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_2016)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2008));
        _2032 = (uint)((uint)((((int)((uint)((uint)((uint)(_2024)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2024)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_2024)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2016));
        _2040 = (uint)((uint)((((int)((uint)((uint)((uint)(_2032)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2032)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_2032)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2024));
        _2048 = (uint)((uint)((((int)((uint)((uint)((uint)(_2040)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2040)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_2040)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2032));
        _2056 = (uint)((uint)((((int)((uint)((uint)((uint)(_2048)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2048)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_2048)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2040));
        _2064 = (uint)((uint)((((int)((uint)((uint)((uint)(_2056)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2056)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_2056)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2048));
        if ((_2056 & 16777215) == 0) {
          _2077 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_2064)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2064)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_2064)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2056))));
        } else {
          _2077 = _2056;
        }
        _2083 = (((float)((uint)((uint)(((int)((uint)((uint)(_2077)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f);
      }
      if (and((_80 == 15), (!or(_1769, and((_80 != 15), ((uint)((int)(_80) + (int)(-12)) < (uint)7)))))) {
        // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
        // Description: The contact ray's first sample is offset by a per-pixel random value scaled by this
        //              factor, so neighbouring pixels start at different distances and the march dithers
        //              instead of banding. On this depth-faded material branch vanilla scales the random by
        //              up to 10 units, which pushes the first sample past small nearby occluders and loses
        //              their contact darkening entirely. The lerp pulls the start scale toward the
        //              quality-dependent ray-traced-lane target; at the Off value the tuning weight is 0 and
        //              the vanilla scale is returned exactly.
        _2095 = ((lerp((10.0f - (saturate(_115 * 0.001f) * 9.0f)), CONTACT_SHADOW_RT_START_TARGET, CONTACT_SHADOW_RT_TUNING)) * _2083);
        // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      } else {
        _2095 = _2083;
      }
      if (!_1918) {
        _2099 = saturate(_115 * 0.0625f) * 0.05f;
        _2104 = (_2099 * _103);
        _2105 = (_2099 * _104);
        _2106 = (_2099 * _105);
      } else {
        _2104 = 0.0f;
        _2105 = 0.0f;
        _2106 = 0.0f;
      }
      _2107 = _2104 + _152;
      _2108 = _2105 + _153;
      _2109 = _2106 + _154;
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Seeds the contact-shadow ray carriers with the dominant light direction and the
      //              world-space march origin the native contact path just computed. Runs on the main
      //              path of the native shadow-evaluation gate, so the carriers hold the native values
      //              on every path that can reach the micro detail helper call (which is gated on the
      //              same condition). This block only copies values and changes no native result.
      _rndxMicroDirX = _1787;
      _rndxMicroDirY = _1788;
      _rndxMicroDirZ = _1789;
      _rndxMicroWorldPosX = _2107;
      _rndxMicroWorldPosY = _2108;
      _rndxMicroWorldPosZ = _2109;
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _2111 = _viewRelative[2].x;
      _2113 = _viewRelative[2].y;
      _2115 = _viewRelative[2].z;
      _2117 = _viewRelative[2].w;
      _2121 = mad(_2115, _2109, mad(_2113, _2108, (_2111 * _2107))) + _2117;
      _2124 = mad(_2115, _1882, mad(_2113, _1878, (_2111 * _1874)));
      _2128 = _nearFarProj.x;
      _2132 = select((((_2124 * _1905) + _2121) < _2128), ((_2128 - _2121) / _2124), _1905);
      _2134 = _viewProjRelative[0].x;
      _2135 = _viewProjRelative[1].x;
      _2136 = _viewProjRelative[2].x;
      _2137 = _viewProjRelative[3].x;
      _2139 = _viewProjRelative[0].y;
      _2140 = _viewProjRelative[1].y;
      _2141 = _viewProjRelative[2].y;
      _2142 = _viewProjRelative[3].y;
      _2144 = _viewProjRelative[0].z;
      _2145 = _viewProjRelative[1].z;
      _2146 = _viewProjRelative[2].z;
      _2147 = _viewProjRelative[3].z;
      _2149 = _viewProjRelative[0].w;
      _2150 = _viewProjRelative[1].w;
      _2151 = _viewProjRelative[2].w;
      _2152 = _viewProjRelative[3].w;
      _2164 = mad(_2146, _2109, mad(_2141, _2108, (_2136 * _2107))) + _2151;
      _2168 = mad(_2147, _2109, mad(_2142, _2108, (_2137 * _2107))) + _2152;
      _2172 = (_2132 * _1874) + _2107;
      _2173 = (_2132 * _1878) + _2108;
      _2174 = (_2132 * _1882) + _2109;
      _2190 = mad(_2147, _2174, mad(_2142, _2173, (_2137 * _2172))) + _2152;
      _2191 = (mad(_2144, _2109, mad(_2139, _2108, (_2134 * _2107))) + _2149) / _2168;
      _2192 = (mad(_2145, _2109, mad(_2140, _2108, (_2135 * _2107))) + _2150) / _2168;
      _2193 = _2164 / _2168;
      _2197 = ((mad(_2144, _2174, mad(_2139, _2173, (_2134 * _2172))) + _2149) / _2190) - _2191;
      _2198 = ((mad(_2145, _2174, mad(_2140, _2173, (_2135 * _2172))) + _2150) / _2190) - _2192;
      _2201 = 1.0f / ((float)((uint)((uint)(_1883))));
      _2212 = max(_2201, (1.0f / min(1.0f, (max(((_828 * 0.5f) * abs(_2197)), ((_829 * 0.5f) * abs(_2198))) * _2201))));
      _2213 = _2212 * (((mad(_2146, _2174, mad(_2141, _2173, (_2136 * _2172))) + _2151) / _2190) - _2193);
      _2219 = _proj[2].z;
      _2220 = _proj[3].z;
      _2232 = ((_1889 * 0.5f) * max(abs(_2213), (_2193 - ((mad(_2219, _115, 0.0f) + _2164) / (mad(_2220, _115, 0.0f) + _2168))))) * max(0.0625f, _2201);
      _2233 = _2212 * _2201;
      _2235 = (_2197 * 0.5f) * _2233;
      _2237 = (_2198 * -0.5f) * _2233;
      _2238 = _2213 * _2201;
      _2245 = max(_2095, (1.0f / max((abs(_2235) * _828), (abs(_2237) * _829))));
      _2252 = 0.5f / _828;
      _2254 = (((_2191 * 0.5f) + 0.5f) + (_2245 * _2235));
      _2255 = ((0.5f - (_2192 * 0.5f)) + (_2245 * _2237));
      _2256 = ((_2245 * _2238) + _2193);
      _2257 = _2095;
      // [sem: expr_sat]
      _2258 = saturate(((_115 * 0.01f) * (1.0f - saturate(dot(float3(_103, _104, _105), float3((-0.0f - (_152 * _156)), (-0.0f - (_153 * _156)), (-0.0f - (_154 * _156))))))) + 0.01f);
      _2259 = 0;
      _2260 = 0;
      _2261 = 0.0f;
      _2262 = 0.0f;
      int __loop_exit_2253 = -1;
      while(true) {
        // [sem: _3__36__0__0__g_depthStencil_load]
        _2271 = __3__36__0__0__g_depthStencil.Load(int3(((int)(min(max(_2254, _2252), (1.0f - _2252)) * _828)), ((int)(_2255 * _829)), 0));
        _2273 = (uint)((uint)(_2271.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2276 = ((float)((uint)((uint)(_2271.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2277 = _2273 & 127;
        _2278 = (_2259 == 0);
        _2279 = select(_2278, 1.0f, _2258);
        _2281 = _nearFarProj.x;
        _2283 = _2281 / max(1e-07f, _2276);
        _2286 = _2283 - (_2281 / max(1e-07f, _2256));
        _2290 = (abs((_2256 + _2232) - _2276) < _2232);
        _2291 = (int)(uint)(_2290);
        if (_2290) {
          bool __defer_2292_2328 = false;
          if (or((_2277 == 7), or((_2277 == 52), or(((_2273 & 126) == 66), or(((uint)((int)(_2277) + (int)(-5)) < (uint)2), or((_2277 == 107), or((_2277 == 26), or(((uint)((int)(_2277) + (int)(-27)) < (uint)2), or((_2277 == 106), or(((_2273 & 125) == 105), or((_2277 == 18), or((_2277 == 40), ((uint)((int)(_2277) + (int)(-19)) < (uint)2))))))))))))) {
            _2329 = true;
            __defer_2292_2328 = true;
          } else {
            if (and((_2277 != 67), ((uint)((int)(_2277) + (int)(-51)) < (uint)17))) {
              _2329 = (_2283 < 32.0f);
              __defer_2292_2328 = true;
            } else {
              _2336 = _2291;
            }
          }
          if (__defer_2292_2328) {
            _2336 = ((int)(uint)((int)(and((_2286 < 0.0f), (_2286 > select(_2329, -0.08f, -1.0f))))));
          }
        } else {
          _2336 = _2291;
        }
        if (!(_2336 == 0)) {
          if ((uint)_2277 > (uint)11) {
            if (!((uint)_2277 < (uint)16)) {
              if (!(_2277 == 17)) {
                if (!(_2277 == 16)) {
                  if (!or((_2277 == 18), or((_2277 == 107), ((uint)((int)(_2277) + (int)(-19)) < (uint)2)))) {
                    if (!(_2277 == 66)) {
                      if (!(_2277 == 40)) {
                        _2361 = 0.0f;
                      } else {
                        _2361 = 0.15f;
                      }
                    } else {
                      _2361 = 0.1f;
                    }
                  } else {
                    _2361 = 0.15f;
                  }
                } else {
                  _2361 = 0.1f;
                }
              } else {
                _2361 = 0.7f;
              }
            } else {
              _2361 = 0.9f;
            }
          } else {
            if (!(_2277 == 11)) {
              _2361 = 0.0f;
            } else {
              _2361 = 0.1f;
            }
          }
          _2363 = saturate(_2283 * 0.015625f);  // [sem: expr_sat]
          _2366 = (1.0f - _2363) + (_2363 * _2361);
          _2381 = _2277;
          // [sem: expr_sat]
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
          if (MICRO_SHADOW_FLICKER_FIX != 0.f && !_2278) {
            float _rndxJitterPx = (length(_temporalAAJitter.xy - _temporalAAJitter.zw) > 0.0f) ? 1.0f : 0.0f;
            float _rndxStepPx = max(length(float2((_2258 * _2235) * _bufferSizeAndInvSize.x, (_2258 * _2237) * _bufferSizeAndInvSize.y)), 1.0f);
            float _rndxGradPerPx = abs(_2276 - _2261) / _rndxStepPx;
            float _rndxBand = _rndxGradPerPx * _rndxJitterPx;
            float _rndxMargin = _2232 - abs((_2256 + _2232) - _2276);
            _rndxEvidenceW = (_rndxBand > 0.0f) ? saturate(_rndxMargin / _rndxBand) : 1.0f;
          }
          float _rndxMicroFarAccum = (saturate(1.0f - ((_2366 * _2366) * _2361)) * (1.0f - _2262)) * saturate((-0.0f - _2286) / (_2257 * 0.0046548597f)) * _rndxEvidenceW;
          _2382 = saturate((_rndxMicroFarAccum * lerp(1.0f, CONTACT_SHADOW_RT_ACCUM_STRENGTH, CONTACT_SHADOW_RT_TUNING)) + _2262);
          // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
        } else {
          _2381 = _2260;
          _2382 = _2262;  // [sem: expr_sat]
        }
        if (and((_2277 != 0), (_2382 > 0.95f))) {
          __loop_exit_2253 = 0;
          break;
        } else {
          if ((uint)_2259 < (uint)((int)(_1883) + (int)(-1))) {
            _2406 = ((_2279 * _2235) + _2254);
            _2407 = ((_2279 * _2237) + _2255);
            _2408 = ((_2279 * _2238) + _2256);
            _2409 = (_2279 + _2257);
            _2410 = _2276;
          } else {
            _2406 = _2254;
            _2407 = _2255;
            _2408 = _2256;
            _2409 = _2257;
            _2410 = _2261;
          }
          _2411 = (int)(_2259) + (int)(1);
          if ((uint)_2411 < (uint)_1883) {
            _2254 = _2406;
            _2255 = _2407;
            _2256 = _2408;
            _2257 = _2409;
            _2258 = _2279;  // [sem: expr_sat]
            _2259 = _2411;
            _2260 = _2381;
            _2261 = _2410;
            _2262 = _2382;
            continue;
          } else {
            _2423 = 0.0f;
            _2424 = 0.0f;
            _2425 = -1.0f;
            _2426 = 0.0f;
            _2427 = _2381;
          }
        }
        __loop_exit_2253 = 1;
        break;
        break;
      }
      if (__loop_exit_2253 == 0) {
        if (!_2278) {
          _2414 = (saturate((_2261 - _2276) / (_2261 - _2256)) - min(_2257, _2279));
        } else {
          _2414 = 0.0f;
        }
        _2423 = ((_2414 * _2235) + _2254);
        _2424 = ((_2414 * _2237) + _2255);
        _2425 = ((_2414 * _2238) + _2256);
        _2426 = _2276;
        _2427 = _2277;
      }
      _2431 = (_2382 > 0.0f);
      bool __defer_2422_2442 = false;
      if (_2425 > 0.0f) {
        if (or(_2431, and(and((_2423 >= 0.0f), (_2423 <= 1.0f)), and((_2424 >= 0.0f), (_2424 <= 1.0f))))) {
          __defer_2422_2442 = true;
        } else {
          _2613 = 0.0f;
        }
      } else {
        if (_2431) {
          __defer_2422_2442 = true;
        } else {
          _2613 = 0.0f;
        }
      }
      if (__defer_2422_2442) {
        _2445 = (_2423 * 2.0f) + -1.0f;
        _2446 = 1.0f - (_2424 * 2.0f);
        _2448 = _invViewProjRelative[0].x;
        _2449 = _invViewProjRelative[1].x;
        _2450 = _invViewProjRelative[2].x;
        _2451 = _invViewProjRelative[3].x;
        _2453 = _invViewProjRelative[0].y;
        _2454 = _invViewProjRelative[1].y;
        _2455 = _invViewProjRelative[2].y;
        _2456 = _invViewProjRelative[3].y;
        _2458 = _invViewProjRelative[0].z;
        _2459 = _invViewProjRelative[1].z;
        _2460 = _invViewProjRelative[2].z;
        _2461 = _invViewProjRelative[3].z;
        _2463 = _invViewProjRelative[0].w;
        _2464 = _invViewProjRelative[1].w;
        _2465 = _invViewProjRelative[2].w;
        _2466 = _invViewProjRelative[3].w;
        _2482 = mad(_2461, _2425, mad(_2456, _2446, (_2451 * _2445))) + _2466;
        if (!(_2427 == 19)) {
          if (_2427 == 2) {
            if (!(_80 == 2)) {
              _2508 = 0.0f;
              _2510 = _2508;
            } else {
              _2510 = 20.0f;
            }
          } else {
            if (_2427 == 3) {
              _2508 = 0.0f;
              _2510 = _2508;
            } else {
              if (_2427 == 21) {
                if (!(_80 == 21)) {
                  _2508 = 0.0f;
                  _2510 = _2508;
                } else {
                  _2510 = 20.0f;
                }
              } else {
                _2499 = (_2427 == 22);
                if (!and((_80 == 22), _2499)) {
                  _2508 = select(_2499, 0.0f, 1.0f);
                  _2510 = _2508;
                } else {
                  _2510 = 20.0f;
                }
              }
            }
          }
        } else {
          _2508 = 1.0f;
          _2510 = _2508;
        }
        if (and(_558, (_2382 == 1.0f))) {
          // [sem: expr_sat]
          _2534 = saturate(((((_1905 * 0.9375f) - max(0.0f, dot(float3(_1874, _1878, _1882), float3((((mad(_2458, _2425, mad(_2453, _2446, (_2448 * _2445))) + _2463) / _2482) - _2107), (((mad(_2459, _2425, mad(_2454, _2446, (_2449 * _2445))) + _2464) / _2482) - _2108), (((mad(_2460, _2425, mad(_2455, _2446, (_2450 * _2445))) + _2465) / _2482) - _2109))))) * ((_115 * 0.015625f) + 1.5f)) / _1905) * 0.9375f);
        } else {
          _2534 = _2382;  // [sem: expr_sat]
        }
        _2535 = _2534 * saturate(exp2(min(0.0f, (((_115 * 0.016f) + 0.4f) + (_2510 * ((_2281 / max(1e-07f, _2426)) - (_2281 / max(1e-07f, _2425)))))) * 1.442695f));
        _2536 = _2427 & -2;
        bool __defer_2533_2546 = false;
        if (!(_2536 == 6)) {
          bool __defer_2538_2548 = false;
          if ((((_80 == 33) && (_2427 == 33)) || (!(_80 == 33) && (and((_80 == 53), (_2427 == 53)))))) {
            __defer_2533_2546 = true;
          } else {
            __defer_2538_2548 = true;
          }
          if (__defer_2538_2548) {
            bool __defer_2548_2602 = false;
            if (!(or((_2427 == 52), (_2536 == 66))) || ((or((_2427 == 52), (_2536 == 66))) && (!(or((_1767 == 66), (_80 == 52)))))) {
              __defer_2548_2602 = true;
            } else {
              _2558 = _bufferSizeAndInvSize.x;
              _2559 = _bufferSizeAndInvSize.y;
              _2565 = __3__36__0__0__g_baseColor.Load(int3(((int)(_2558 * _2423)), ((int)(_2559 * _2424)), 0));  // [sem: _3__36__0__0__g_baseColor_load]
              _2571 = ((float)((uint)((uint)(((uint)((uint)(_2565.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2574 = ((float)((uint)((uint)(_2565.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2578 = ((float)((uint)((uint)(((uint)((uint)(_2565.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2579 = _2571 * _2571;
              _2580 = _2574 * _2574;
              _2581 = _2578 * _2578;
              _2613 = (saturate(1.0f - (dot(float3((((_2579 * 0.61312f) + (_2580 * 0.33951f)) + (_2581 * 0.04737f)), (((_2579 * 0.0702f) + (_2580 * 0.91636f)) + (_2581 * 0.01345f)), (((_2579 * 0.02062f) + (_2580 * 0.10958f)) + (_2581 * 0.8698f))), float3(0.212671f, 0.71516f, 0.072169f)) * 0.875f)) * _2535);
            }
            if (__defer_2548_2602) {
              if (!_170) {
                if ((uint)((int)((uint)((uint)(_2427)) + (uint)(-51))) < (uint)17) {
                  _2610 = saturate(_115 * 0.03125f);  // [sem: expr_sat]
                } else {
                  _2610 = 1.0f;  // [sem: expr_sat]
                }
                _2613 = (_2610 * _2535);
              } else {
                _2613 = _2535;
              }
            }
          }
        } else {
          __defer_2533_2546 = true;
        }
        if (__defer_2533_2546) {
          _2613 = (_2535 * 0.01f);
        }
      }
      _2617 = saturate(1.0f - _2613);  // [sem: expr_sat]
    } else {
      _2617 = 1.0f;  // [sem: expr_sat]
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
    if (_1757 > 0.0f) {
      float _rndxMicroBaseContact = _2617;
      _2617 = ApplyContactMicroDetailShadowPrevious(
          _2617,
          float2(_60, _61),
          _115,
          _80,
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
        float _rndxMicroWithHelper = _2617;
        float _rndxMicroBaseBoosted = _rndxMicroBaseContact;
        float _rndxMicroHelperBoosted = _rndxMicroWithHelper;
        if (_rndxMicroBaseBoosted < 1.0f) {
          _rndxMicroBaseBoosted = saturate(1.0f - ((1.0f - _rndxMicroBaseBoosted) * lerp(1.0f, CONTACT_SHADOW_RT_FINAL_STRENGTH, CONTACT_SHADOW_RT_TUNING)));
        }
        if (_rndxMicroHelperBoosted < 1.0f) {
          _rndxMicroHelperBoosted = saturate(1.0f - ((1.0f - _rndxMicroHelperBoosted) * lerp(1.0f, CONTACT_SHADOW_RT_FINAL_STRENGTH, CONTACT_SHADOW_RT_TUNING)));
        }
        if (CONTACT_SHADOW_DETAIL_PATH == 1.f && _rndxMicroHelperBoosted < _rndxMicroBaseBoosted) {
          float2 _rndxMicroScreenUV = float2((_60 + 0.5f) * _bufferSizeAndInvSize.z,
                                             (_61 + 0.5f) * _bufferSizeAndInvSize.w);
          float2 _rndxMicroEdgeDist = min(_rndxMicroScreenUV, 1.0f - _rndxMicroScreenUV);
          float _rndxMicroEdgeFade = saturate(min(_rndxMicroEdgeDist.x, _rndxMicroEdgeDist.y) * 10.0f);
          _2617 = lerp(_rndxMicroBaseBoosted, _rndxMicroHelperBoosted, _rndxMicroEdgeFade);
        } else {
          _2617 = _rndxMicroHelperBoosted;
        }
      }
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
    // RenoDX: >>> [Patch: ContactMicroShadowsLab]
    // Description: The previous code above runs when it is selected; otherwise its tuning is off
    //              and the rebuilt helper adds its shadow here, per colour channel.
    float3 _labMicro = _2617;
    if (MICRO_SHADOW_LAB_PREVIOUS == 0.f && _1757 > 0.0f) {
      float4 _labColor = ApplyContactMicroDetailShadowColor(_2617, _1757, float2(_60, _61), _115, _80);
      _labMicro = _labColor.rgb;
      _2617 = _labColor.a;
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsLab]
    _2618 = min(_1757, _2617);
    _2635 = float(saturate((half)(half(min(_1757, _labMicro.r) * float(_1733)))));
    _2636 = float(saturate((half)(half(min(_1757, _labMicro.g) * float(_1734)))));
    _2637 = float(saturate((half)(half(min(_1757, _labMicro.b) * float(_1735)))));
    _2638 = saturate((1.0f - _554) + (exp2(log2(saturate(select(_170, (_1742 + 0.98f), _1742))) * 0.45454544f) * _554));  // [sem: expr_sat]
  }
  __3__38__0__1__g_shadowColorResultUAV[int2(_58, _59)] = float4((half)(half(_2635)), (half)(half(_2636)), (half)(half(_2637)), (half)(half(_2638)));
}
