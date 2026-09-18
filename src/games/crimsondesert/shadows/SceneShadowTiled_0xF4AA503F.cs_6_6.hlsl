// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared RenoDX option macros required by Contact Micro Shadows; this declaration changes no native output by itself.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_terrainShadowDepth : register(t41, space36);

Texture2DArray<float4> __3__36__0__0__g_dynamicShadowDepthArray : register(t239, space36);

Texture2DArray<half4> __3__36__0__0__g_dynamicShadowColorArray : register(t241, space36);

Texture2DArray<float4> __3__36__0__0__g_shadowDepthArray : register(t242, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t21, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t53, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t54, space36);

Texture2D<float> __3__36__0__0__g_nearFieldShadowDepth : register(t128, space36);

RWTexture2D<half4> __3__38__0__1__g_shadowColorResultUAV : register(u39, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b19, space35) {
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

cbuffer __3__35__0__0__ShadowConstantBuffer : register(b28, space35) {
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

cbuffer __3__35__0__0__TileConstantBuffer : register(b35, space35) {
  struct {
    uint4 g_tileIndex[4096];
  } __3__35__0__0__TileConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__TileConstantBuffer_raw[4096] : packoffset(c0);
  uint4 __3__35__0__0__TileConstantBuffer_raw_uint[4096] : packoffset(c0);
};

cbuffer __3__35__0__0__NearFieldShadowConstantBuffer : register(b44, space35) {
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
  int _43;
  int _47;
  uint _59;
  uint _60;
  float _61;
  float _62;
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
  float _2104;
  int _2276;
  float _2282;
  float _2294;
  float _2303;
  float _2304;
  float _2305;
  int _2454;
  float _2455;
  float _2456;
  float _2457;
  float _2458;
  float _2459;
  int _2460;
  float _2461;
  float _2462;
  bool _2527;
  int _2534;
  float _2557;
  int _2577;
  float _2578;
  float _2602;
  float _2603;
  float _2604;
  float _2605;
  float _2606;
  float _2610;
  int _2742;
  float _2743;
  float _2744;
  float _2745;
  float _2746;
  float _2747;
  int _2748;
  float _2749;
  float _2750;
  bool _2815;
  int _2822;
  float _2845;
  int _2865;
  float _2866;
  float _2890;
  float _2891;
  float _2892;
  float _2893;
  float _2894;
  float _2898;
  int _2908;
  float _2909;
  float _2910;
  float _2911;
  float _2912;
  float _2913;
  float _2994;
  float _2996;
  float _3020;
  float _3096;
  float _3099;
  float _3103;
  float _3118;
  float _3119;
  float _3120;
  float _3121;
  float _111;
  float _115;
  float _116;
  float _152;
  float _153;
  float _154;
  float _155;
  float _157;
  int _170;
  bool _171;
  float _191;
  float _195;
  float _199;
  float _210;
  float _221;
  float _222;
  float _227;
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
  float _447;
  float _448;
  float _453;
  float4 _455;
  float _464;
  float _466;
  float _473;
  float _484;
  float _485;
  float _490;
  float4 _492;
  float _501;
  float _503;
  float _510;
  float _521;
  float _522;
  float _527;
  float4 _529;
  float _538;
  float _540;
  float _547;
  float _558;
  bool _559;
  float _578;
  float _598;
  float _602;
  float _606;
  float _607;
  float _608;
  float _633;
  float _634;
  float _666;
  float _670;
  float _674;
  float _699;
  float _700;
  bool _714;
  float _722;
  float _723;
  float _724;
  float _729;
  float _730;
  float _731;
  float _751;
  float _755;
  float _759;
  float _760;
  float _761;
  float _782;
  float _783;
  float _784;
  float _804;
  float _808;
  float _812;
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
  bool _1634;
  float _1635;
  float _1636;
  float _1637;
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
  float _1800;
  float _1801;
  float _1802;
  int _1811;
  float _1820;
  float _1821;
  float _1837;
  int _1838;
  int _1907;
  float _1916;
  float _1917;
  float _1934;
  int _1935;
  float _1958;
  int _1968;
  bool _1969;
  bool _1970;
  bool _1971;
  float _1972;
  int _1991;
  int _1995;
  uint _2001;
  int _2006;
  int _2011;
  float _2014;
  float _2025;
  float _2026;
  float _2031;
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
  float _2110;
  bool _2117;
  float _2121;
  uint _2143;
  uint _2151;
  uint _2159;
  uint _2167;
  uint _2175;
  uint _2183;
  uint _2191;
  uint _2199;
  uint _2207;
  uint _2215;
  uint _2223;
  uint _2231;
  uint _2239;
  uint _2247;
  uint _2255;
  uint _2263;
  float _2298;
  float _2306;
  float _2307;
  float _2308;
  float _2321;
  float _2324;
  bool _2329;
  float _2333;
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
  float _2432;
  float _2433;
  float _2435;
  float _2437;
  float _2438;
  float _2445;
  float _2452;
  uint _2471;
  int _2473;
  float _2476;
  int _2477;
  bool _2478;
  float _2479;
  float _2483;
  float _2486;
  bool _2490;
  int _2491;
  float _2559;
  float _2562;
  int _2607;
  float _2620;
  float _2652;
  float _2656;
  float _2660;
  float _2661;
  float _2662;
  float _2678;
  float _2679;
  float _2680;
  float _2681;
  float _2685;
  float _2686;
  float _2689;
  float _2700;
  float _2701;
  float _2720;
  float _2721;
  float _2723;
  float _2725;
  float _2726;
  float _2733;
  float _2740;
  uint _2759;
  int _2761;
  float _2764;
  int _2765;
  bool _2766;
  float _2767;
  float _2771;
  float _2774;
  bool _2778;
  int _2779;
  float _2847;
  float _2850;
  int _2895;
  bool _2917;
  float _2931;
  float _2932;
  float _2968;
  bool _2987;
  float _3021;
  int _3022;
  uint4 _3051;
  float _3057;
  float _3060;
  float _3064;
  float _3065;
  float _3066;
  float _3067;
  float _3104;
  int __loop_jump_target = -1;
  int _18[4];
  float _27[2];
  float _28[2];
  float _29[2];
  _33 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _18[0] = _33.x;
  _18[1] = _33.y;
  _18[2] = _33.z;
  _18[3] = _33.w;
  _43 = _18[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _47 = select((((int)(SV_GroupID.x) & 16) == 0), _43, ((uint)((uint)(_43)) >> 16));
  _59 = (uint)((uint)((int)((int)(((int)((uint)((uint)(_47)) << 2)) & 1020) | (int)((int)(SV_GroupID.x) & 3)) << 3)) + (uint)(SV_GroupThreadID.x);
  _60 = (uint)((uint)((int)((int)(((uint)((uint)(_47)) >> 6) & 1020) | (int)(((uint)(SV_GroupID.x) >> 2) & 3)) << 3)) + (uint)(SV_GroupThreadID.y);
  _61 = (float)((uint)((uint)(_59)));
  _62 = (float)((uint)((uint)(_60)));
  _70 = ((_bufferSizeAndInvSize.z * 2.0f) * (_61 + 0.5f)) + -1.0f;
  _73 = 1.0f - ((_bufferSizeAndInvSize.w * 2.0f) * (_62 + 0.5f));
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
  if ((_80 < 1e-07f) || _108) {
    _111 = select(_108, 0.0f, 1.0f);
    _3118 = _111;
    _3119 = _111;
    _3120 = _111;
    _3121 = _111;  // [sem: expr_sat]
  } else {
    _115 = max(1e-07f, _80);
    _116 = _nearFarProj.x / _115;
    _152 = mad((_invViewProjRelative[3].z), _115, mad((_invViewProjRelative[3].y), _73, ((_invViewProjRelative[3].x) * _70))) + (_invViewProjRelative[3].w);
    _153 = (mad((_invViewProjRelative[0].z), _115, mad((_invViewProjRelative[0].y), _73, ((_invViewProjRelative[0].x) * _70))) + (_invViewProjRelative[0].w)) / _152;
    _154 = (mad((_invViewProjRelative[1].z), _115, mad((_invViewProjRelative[1].y), _73, ((_invViewProjRelative[1].x) * _70))) + (_invViewProjRelative[1].w)) / _152;
    _155 = (mad((_invViewProjRelative[2].z), _115, mad((_invViewProjRelative[2].y), _73, ((_invViewProjRelative[2].x) * _70))) + (_invViewProjRelative[2].w)) / _152;
    _157 = rsqrt(dot(float3(_153, _154, _155), float3(_153, _154, _155)));  // [sem: invLength]
    _27[0] = 0.0f;
    _28[0] = 0.0f;
    _29[0] = 0.0f;
    _27[1] = 0.0f;
    _28[1] = 0.0f;
    _29[1] = 0.0f;
    _170 = (int)(_81) + (int)(-52);
    _171 = ((uint)_170 < (uint)16);
    _191 = mad((_terrainShadowProjRelativeTexScale[0].z), _155, mad((_terrainShadowProjRelativeTexScale[0].y), _154, ((_terrainShadowProjRelativeTexScale[0].x) * _153))) + (_terrainShadowProjRelativeTexScale[0].w);
    _195 = mad((_terrainShadowProjRelativeTexScale[1].z), _155, mad((_terrainShadowProjRelativeTexScale[1].y), _154, ((_terrainShadowProjRelativeTexScale[1].x) * _153))) + (_terrainShadowProjRelativeTexScale[1].w);
    _199 = mad((_terrainShadowProjRelativeTexScale[2].z), _155, mad((_terrainShadowProjRelativeTexScale[2].y), _154, ((_terrainShadowProjRelativeTexScale[2].x) * _153))) + (_terrainShadowProjRelativeTexScale[2].w);
    if (saturate(_191) == _191) {
      if ((_199 >= 0.0001f) && ((_199 <= 1.0f) && (saturate(_195) == _195))) {
        _210 = (float)((uint)((uint)(_frameNumber.x)));
        _221 = (frac(((_210 * 92.0f) + _61) * 0.0078125f) * 128.0f) + -64.34062f;
        _222 = (frac(((_210 * 71.0f) + _62) * 0.0078125f) * 128.0f) + -72.46562f;
        _227 = frac(dot(float3((_221 * _221), (_222 * _222), (_222 * _221)), float3(20.390625f, 60.703125f, 2.4281209f)));
        _243 = (uint)((uint)((((int)((uint)((uint)((uint)(_frameNumber.x)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_frameNumber.x)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_62 * _bufferSizeAndInvSize.x) + _61));
        _251 = (uint)((uint)((((int)((uint)((uint)((uint)(_243)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_243)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_243)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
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
        _404 = ((_388 * 0.0009765625f) + -0.00048828125f) * _397;
        _406 = (_395 * _397) * 0.00048828125f;
        _408 = (_404 * (_jitterOffset[0].x)) + _191;
        _409 = (_406 * (_jitterOffset[0].y)) + _195;
        _414 = frac((_408 * 1024.0f) + -0.5f);
        _418 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_408, _409));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _423 = _199 + -0.005f;
        _428 = select((_418.w > _423), 1.0f, 0.0f);
        _430 = select((_418.x > _423), 1.0f, 0.0f);
        _437 = ((select((_418.z > _423), 1.0f, 0.0f) - _428) * _414) + _428;
        _447 = ((_jitterOffset[1].x) * _404) + _191;
        _448 = ((_jitterOffset[1].y) * _406) + _195;
        _453 = frac((_447 * 1024.0f) + -0.5f);
        _455 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_447, _448));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _464 = select((_455.w > _423), 1.0f, 0.0f);
        _466 = select((_455.x > _423), 1.0f, 0.0f);
        _473 = ((select((_455.z > _423), 1.0f, 0.0f) - _464) * _453) + _464;
        _484 = ((_jitterOffset[2].x) * _404) + _191;
        _485 = ((_jitterOffset[2].y) * _406) + _195;
        _490 = frac((_484 * 1024.0f) + -0.5f);
        _492 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_484, _485));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _501 = select((_492.w > _423), 1.0f, 0.0f);
        _503 = select((_492.x > _423), 1.0f, 0.0f);
        _510 = ((select((_492.z > _423), 1.0f, 0.0f) - _501) * _490) + _501;
        _521 = ((_jitterOffset[3].x) * _404) + _191;
        _522 = ((_jitterOffset[3].y) * _406) + _195;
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
    _559 = ((uint)_170 > (uint)15);
    if (_559) {
      _568 = ((_558 * _104) + _153);
      _569 = ((_558 * _105) + _154);
      _570 = ((_558 * _106) + _155);
    } else {
      _568 = _153;
      _569 = _154;
      _570 = _155;
    }
    _578 = sqrt(((_154 * _154) + (_153 * _153)) + (_155 * _155));
    _598 = mad((_dynamicShadowProjRelativeTexScale[1][0].z), _570, mad((_dynamicShadowProjRelativeTexScale[1][0].y), _569, ((_dynamicShadowProjRelativeTexScale[1][0].x) * _568))) + (_dynamicShadowProjRelativeTexScale[1][0].w);
    _602 = mad((_dynamicShadowProjRelativeTexScale[1][1].z), _570, mad((_dynamicShadowProjRelativeTexScale[1][1].y), _569, ((_dynamicShadowProjRelativeTexScale[1][1].x) * _568))) + (_dynamicShadowProjRelativeTexScale[1][1].w);
    _606 = mad((_dynamicShadowProjRelativeTexScale[1][2].z), _570, mad((_dynamicShadowProjRelativeTexScale[1][2].y), _569, ((_dynamicShadowProjRelativeTexScale[1][2].x) * _568))) + (_dynamicShadowProjRelativeTexScale[1][2].w);
    _607 = 4.0f / _dynmaicShadowSizeAndInvSize.y;
    _608 = 1.0f - _607;
    if (!(((!(_598 <= _608)) || (!(_598 >= _607))) || (!(_602 <= _608)))) {
      if ((_578 < 128.0f) && ((_606 >= -1.0f) && ((_606 <= 1.0f) && (_602 >= _607)))) {
        _633 = max(0.0f, ((abs((_598 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _634 = max(0.0f, ((abs((_602 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _27[1] = _598;
        _28[1] = _602;
        _29[1] = _606;
        _644 = select((_terrainNormalParams.y > 0.0f), 2e-05f, 8e-05f);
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
    _666 = mad((_dynamicShadowProjRelativeTexScale[0][0].z), _570, mad((_dynamicShadowProjRelativeTexScale[0][0].y), _569, ((_dynamicShadowProjRelativeTexScale[0][0].x) * _568))) + (_dynamicShadowProjRelativeTexScale[0][0].w);
    _670 = mad((_dynamicShadowProjRelativeTexScale[0][1].z), _570, mad((_dynamicShadowProjRelativeTexScale[0][1].y), _569, ((_dynamicShadowProjRelativeTexScale[0][1].x) * _568))) + (_dynamicShadowProjRelativeTexScale[0][1].w);
    _674 = mad((_dynamicShadowProjRelativeTexScale[0][2].z), _570, mad((_dynamicShadowProjRelativeTexScale[0][2].y), _569, ((_dynamicShadowProjRelativeTexScale[0][2].x) * _568))) + (_dynamicShadowProjRelativeTexScale[0][2].w);
    if (!(((!(_666 >= _607)) || (!(_666 <= _608))) || (!(_670 <= _608)))) {
      if ((_578 < 128.0f) && ((_674 >= -1.0f) && ((_670 >= _607) && (_674 <= 1.0f)))) {
        _699 = max(0.0f, ((abs((_666 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _700 = max(0.0f, ((abs((_670 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _27[0] = _666;
        _28[0] = _670;
        _29[0] = _674;
        _710 = select((_terrainNormalParams.y > 0.0f), 5e-06f, 2e-05f);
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
      _722 = _viewPos.x + _568;
      _723 = _viewPos.y + _569;
      _724 = _viewPos.z + _570;
      _729 = _722 - (_staticShadowPosition[1].x);
      _730 = _723 - (_staticShadowPosition[1].y);
      _731 = _724 - (_staticShadowPosition[1].z);
      _751 = mad((_shadowProjRelativeTexScale[1][0].z), _731, mad((_shadowProjRelativeTexScale[1][0].y), _730, ((_shadowProjRelativeTexScale[1][0].x) * _729))) + (_shadowProjRelativeTexScale[1][0].w);
      _755 = mad((_shadowProjRelativeTexScale[1][1].z), _731, mad((_shadowProjRelativeTexScale[1][1].y), _730, ((_shadowProjRelativeTexScale[1][1].x) * _729))) + (_shadowProjRelativeTexScale[1][1].w);
      _759 = mad((_shadowProjRelativeTexScale[1][2].z), _731, mad((_shadowProjRelativeTexScale[1][2].y), _730, ((_shadowProjRelativeTexScale[1][2].x) * _729))) + (_shadowProjRelativeTexScale[1][2].w);
      _760 = 2.0f / _shadowSizeAndInvSize.y;
      _761 = 1.0f - _760;
      if (!(((!(_751 <= _761)) || (!(_751 >= _760))) || (!(_755 <= _761)))) {
        if ((_759 >= 0.0001f) && ((_759 <= 1.0f) && (_755 >= _760))) {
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
      _782 = _722 - (_staticShadowPosition[0].x);
      _783 = _723 - (_staticShadowPosition[0].y);
      _784 = _724 - (_staticShadowPosition[0].z);
      _804 = mad((_shadowProjRelativeTexScale[0][0].z), _784, mad((_shadowProjRelativeTexScale[0][0].y), _783, ((_shadowProjRelativeTexScale[0][0].x) * _782))) + (_shadowProjRelativeTexScale[0][0].w);
      _808 = mad((_shadowProjRelativeTexScale[0][1].z), _784, mad((_shadowProjRelativeTexScale[0][1].y), _783, ((_shadowProjRelativeTexScale[0][1].x) * _782))) + (_shadowProjRelativeTexScale[0][1].w);
      _812 = mad((_shadowProjRelativeTexScale[0][2].z), _784, mad((_shadowProjRelativeTexScale[0][2].y), _783, ((_shadowProjRelativeTexScale[0][2].x) * _782))) + (_shadowProjRelativeTexScale[0][2].w);
      if (!(((!(_804 >= _760)) || (!(_804 <= _761))) || (!(_808 <= _761)))) {
        if ((_812 >= 0.0001f) && ((_808 >= _760) && (_812 <= 1.0f))) {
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
    _844 = (uint)((uint)((((int)((uint)((uint)((uint)(_frameNumber.x)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_frameNumber.x)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_62 * _bufferSizeAndInvSize.x) + _61));
    _852 = (uint)((uint)((((int)((uint)((uint)((uint)(_844)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_844)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_844)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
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
      _1494 = _27[min((uint)(_828), 1u)];
      _1495 = _28[min((uint)(_828), 1u)];
      _1496 = _29[min((uint)(_828), 1u)];
      if (_966) {
        _1507 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_964)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_964)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_964)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_956))));
      } else {
        _1507 = _956;
      }
      _1508 = _shadowSizeAndInvSize.z * 2.0f;
      _1509 = _shadowSizeAndInvSize.w * 2.0f;
      _1516 = _shadowSizeAndInvSize.z * 2.3841858e-07f;
      _1518 = _shadowSizeAndInvSize.w * 2.3841858e-07f;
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
      _989 = _988 * _dynmaicShadowSizeAndInvSize.z;
      _990 = _988 * _dynmaicShadowSizeAndInvSize.w;
      _997 = _989 * 1.1920929e-07f;
      _999 = _990 * 1.1920929e-07f;
      _1003 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(48271))) & 16777215)))) * _997) - _989) + _970;
      _1004 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1964877855))) & 16777215)))) * _999) - _990) + _971;
      _1005 = (float)((uint)((uint)(_828)));
      _1012 = _972 - _826;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      half4 _1019 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1003, _1004, _1005), 0.0f);
      _1033 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-856141137))) & 16777215)))) * _997) - _989) + _970;
      _1034 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-613502015))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      half4 _1043 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1033, _1034, _1005), 0.0f);
      _1059 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-556260145))) & 16777215)))) * _997) - _989) + _970;
      _1060 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(902075297))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      half4 _1069 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1059, _1060, _1005), 0.0f);
      _1085 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1698214639))) & 16777215)))) * _997) - _989) + _970;
      _1086 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(773027713))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      half4 _1095 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1085, _1086, _1005), 0.0f);
      _1111 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(144866575))) & 16777215)))) * _997) - _989) + _970;
      _1112 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(647683937))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      half4 _1121 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1111, _1112, _1005), 0.0f);
      _1137 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1284375343))) & 16777215)))) * _997) - _989) + _970;
      _1138 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(229264193))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      half4 _1147 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1137, _1138, _1005), 0.0f);
      _1163 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1318861489))) & 16777215)))) * _997) - _989) + _970;
      _1164 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1537293089))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      half4 _1173 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1163, _1164, _1005), 0.0f);
      _1189 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1770241169))) & 16777215)))) * _997) - _989) + _970;
      _1190 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1357852417))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      half4 _1199 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1189, _1190, _1005), 0.0f);
      _1215 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-601883249))) & 16777215)))) * _997) - _989) + _970;
      _1216 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1947444961))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      half4 _1225 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1215, _1216, _1005), 0.0f);
      _1241 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1166504879))) & 16777215)))) * _997) - _989) + _970;
      _1242 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1335763649))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      half4 _1251 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1241, _1242, _1005), 0.0f);
      _1267 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1696913969))) & 16777215)))) * _997) - _989) + _970;
      _1268 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1882071713))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      half4 _1277 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1267, _1268, _1005), 0.0f);
      _1293 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1959554065))) & 16777215)))) * _997) - _989) + _970;
      _1294 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1569511807))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      half4 _1303 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1293, _1294, _1005), 0.0f);
      _1319 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1318665743))) & 16777215)))) * _997) - _989) + _970;
      _1320 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1898753633))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      half4 _1329 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1319, _1320, _1005), 0.0f);
      _1345 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(134521903))) & 16777215)))) * _997) - _989) + _970;
      _1346 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-483771839))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      half4 _1355 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1345, _1346, _1005), 0.0f);
      _1371 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-413252017))) & 16777215)))) * _997) - _989) + _970;
      _1372 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(2034977313))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      half4 _1381 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1371, _1372, _1005), 0.0f);
      _1397 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(192849007))) & 16777215)))) * _997) - _989) + _970;
      _1398 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1820286465))) & 16777215)))) * _999) - _990) + _971;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      half4 _1407 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1397, _1398, _1005), 0.0f);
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
      [branch]
      if (_nearFieldShadowFlag.x > 0.0f) {
        _1634 = (_shadowAOParams.w > 0.0f);
        _1635 = _153 + (_104 * 0.001f);
        _1636 = _154 + (_105 * 0.001f);
        _1637 = _155 + (_106 * 0.001f);
        if (_1634) {
          _1697 = (mad((_nearFieldShadowViewProjCompacted[0].z), _1637, mad((_nearFieldShadowViewProjCompacted[0].y), _1636, ((_nearFieldShadowViewProjCompacted[0].x) * _1635))) + (_nearFieldShadowViewProjCompacted[0].w));
          _1698 = (mad((_nearFieldShadowViewProjCompacted[1].z), _1637, mad((_nearFieldShadowViewProjCompacted[1].y), _1636, ((_nearFieldShadowViewProjCompacted[1].x) * _1635))) + (_nearFieldShadowViewProjCompacted[1].w));
          _1699 = (mad((_nearFieldShadowViewProjCompacted[2].z), _1637, mad((_nearFieldShadowViewProjCompacted[2].y), _1636, ((_nearFieldShadowViewProjCompacted[2].x) * _1635))) + (_nearFieldShadowViewProjCompacted[2].w));
        } else {
          _1697 = (mad((_nearFieldShadowViewProj[0].z), _1637, mad((_nearFieldShadowViewProj[0].y), _1636, ((_nearFieldShadowViewProj[0].x) * _1635))) + (_nearFieldShadowViewProj[0].w));
          _1698 = (mad((_nearFieldShadowViewProj[1].z), _1637, mad((_nearFieldShadowViewProj[1].y), _1636, ((_nearFieldShadowViewProj[1].x) * _1635))) + (_nearFieldShadowViewProj[1].w));
          _1699 = (mad((_nearFieldShadowViewProj[2].z), _1637, mad((_nearFieldShadowViewProj[2].y), _1636, ((_nearFieldShadowViewProj[2].x) * _1635))) + (_nearFieldShadowViewProj[2].w));
        }
        if (!((((_1697 < -1.0f) || (_1697 > 1.0f)) || ((_1698 < -1.0f) || (_1698 > 1.0f))) || ((_1699 < 0.0f) || (_1699 > 1.0f)))) {
          _1712 = (float)((uint)((uint)(_frameNumber.x)));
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
            _1794 = max(3.0517578e-05f, (min(0.0003f, (_nearFieldShadowBoundsMax.w * 0.00048828125f)) / _nearFieldShadowBoundsMax.w));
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
            while(true) {
              _1800 = _153 - (_104 * 0.012f);
              _1801 = _154 - (_105 * 0.012f);
              _1802 = _155 - (_106 * 0.012f);
              if (_shadowAOParams.w > 0.0f) {
                _1899 = (mad((_nearFieldShadowViewProjCompacted[0].z), _1802, mad((_nearFieldShadowViewProjCompacted[0].y), _1801, ((_nearFieldShadowViewProjCompacted[0].x) * _1800))) + (_nearFieldShadowViewProjCompacted[0].w));
                _1900 = (mad((_nearFieldShadowViewProjCompacted[1].z), _1802, mad((_nearFieldShadowViewProjCompacted[1].y), _1801, ((_nearFieldShadowViewProjCompacted[1].x) * _1800))) + (_nearFieldShadowViewProjCompacted[1].w));
                _1901 = (mad((_nearFieldShadowViewProjCompacted[2].z), _1802, mad((_nearFieldShadowViewProjCompacted[2].y), _1801, ((_nearFieldShadowViewProjCompacted[2].x) * _1800))) + (_nearFieldShadowViewProjCompacted[2].w));
              } else {
                _1899 = (mad((_nearFieldShadowViewProj[0].z), _1802, mad((_nearFieldShadowViewProj[0].y), _1801, ((_nearFieldShadowViewProj[0].x) * _1800))) + (_nearFieldShadowViewProj[0].w));
                _1900 = (mad((_nearFieldShadowViewProj[1].z), _1802, mad((_nearFieldShadowViewProj[1].y), _1801, ((_nearFieldShadowViewProj[1].x) * _1800))) + (_nearFieldShadowViewProj[1].w));
                _1901 = (mad((_nearFieldShadowViewProj[2].z), _1802, mad((_nearFieldShadowViewProj[2].y), _1801, ((_nearFieldShadowViewProj[2].x) * _1800))) + (_nearFieldShadowViewProj[2].w));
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
                _1944 = min(_1617, (_1837 * 0.25f));
                _1945 = max((select(_171, _1622, _1621) + -0.98f), max(0.002f, (_1934 * 25.0f)));
                break;
              }
              break;
            }
            break;
          }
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
    _1958 = (_1944 - (_shadowAOParams.x * _1944)) + _shadowAOParams.x;
    [branch]
    if (_1958 > 0.0f) {
      _1968 = _77 & 126;
      _1969 = (_1968 == 64);
      _1970 = (_81 == 66);
      _1971 = _1969 || _1970;
      _1972 = select(_1971, 2.0f, 4.0f);
      if ((_sunDirection.y > 0.0f) || ((!(_sunDirection.y > 0.0f)) && (_sunDirection.y > _moonDirection.y))) {
        _1988 = _sunDirection.x;
        _1989 = _sunDirection.y;
        _1990 = _sunDirection.z;
      } else {
        _1988 = _moonDirection.x;
        _1989 = _moonDirection.y;
        _1990 = _moonDirection.z;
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
      _2001 = (uint)((uint)((uint)(_frameNumber.x)) * (uint)(1551)) + (uint)((uint)((int)(((int)((int)((int)(_1995) << 1) | (int)(_1995)) << 1) & 10) | (int)(((int)((int)(_1991) << 1) | (int)(_1991)) & 5)));
      _2006 = (int)(((int)((uint)((uint)(_2001)) << 2)) & -858993460) | (int)(((uint)((uint)(_2001)) >> 2) & 858993459);
      _2011 = (int)(((int)((uint)((uint)(_2006)) << 1)) & 10) | (int)(((uint)((uint)(_2006)) >> 1) & 21);
      _2014 = (float)((uint)((uint)(_frameNumber.x)));
      _2025 = (frac(((_2014 * 92.0f) + _61) * 0.0078125f) * 128.0f) + -64.34062f;
      _2026 = (frac(((_2014 * 71.0f) + _62) * 0.0078125f) * 128.0f) + -72.46562f;
      _2031 = frac(dot(float3((_2025 * _2025), (_2026 * _2026), (_2026 * _2025)), float3(20.390625f, 60.703125f, 2.4281209f)));
      _2047 = frac((((float)((uint)((uint)(((int)((uint)(_2031 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_2011)))) * 0.03125f)) * 6.2831855f;
      _2051 = (((1.0f - _shadowAOParams.z) * 2.3283064e-10f) * ((float)((uint)((uint)(reversebits(_2011) ^ ((int)((uint)(_2031 * 2.8747837e+08f)))))))) + _shadowAOParams.z;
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
        _2104 = max((_116 * select(((uint)((int)(_81) + (int)(-11)) < (uint)9), 0.008f, 0.03f)), _2096);
      } else {
        _2104 = _2096;
      }
      // [sem: expr_sat]
      _2110 = saturate(((_116 * 0.01f) * (1.0f - saturate(dot(float3(_104, _105, _106), float3((-0.0f - (_153 * _157)), (-0.0f - (_154 * _157)), (-0.0f - (_155 * _157))))))) + 0.01f);
      _2117 = (_terrainNormalParams.z > 0.0f);
      if (_2117) {
        _2121 = (float)((uint)((uint)(((int)((uint)((uint)(_frameNumber.x)) * (uint)(73))) & 255)));
        _2282 = frac(frac(dot(float2(((_2121 * 32.665f) + _61), ((_2121 * 11.815f) + _62)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
      } else {
        _2143 = (uint)((uint)((_bufferSizeAndInvSize.x * _62) + _61)) + (uint)((uint)((((int)((uint)((uint)((uint)(_frameNumber.x)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_frameNumber.x)) >> 5) + (int)(-939442524))));
        _2151 = (uint)((uint)((((int)((uint)((uint)((uint)(_2143)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2143)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_2143)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
        _2159 = (uint)((uint)((((int)((uint)((uint)((uint)(_2151)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2151)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_2151)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2143));
        _2167 = (uint)((uint)((((int)((uint)((uint)((uint)(_2159)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2159)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_2159)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2151));
        _2175 = (uint)((uint)((((int)((uint)((uint)((uint)(_2167)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2167)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_2167)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2159));
        _2183 = (uint)((uint)((((int)((uint)((uint)((uint)(_2175)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2175)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_2175)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2167));
        _2191 = (uint)((uint)((((int)((uint)((uint)((uint)(_2183)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2183)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_2183)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2175));
        _2199 = (uint)((uint)((((int)((uint)((uint)((uint)(_2191)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2191)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_2191)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2183));
        _2207 = (uint)((uint)((((int)((uint)((uint)((uint)(_2199)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2199)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_2199)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2191));
        _2215 = (uint)((uint)((((int)((uint)((uint)((uint)(_2207)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2207)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_2207)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2199));
        _2223 = (uint)((uint)((((int)((uint)((uint)((uint)(_2215)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2215)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_2215)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2207));
        _2231 = (uint)((uint)((((int)((uint)((uint)((uint)(_2223)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2223)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_2223)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2215));
        _2239 = (uint)((uint)((((int)((uint)((uint)((uint)(_2231)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2231)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_2231)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2223));
        _2247 = (uint)((uint)((((int)((uint)((uint)((uint)(_2239)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2239)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_2239)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2231));
        _2255 = (uint)((uint)((((int)((uint)((uint)((uint)(_2247)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2247)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_2247)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2239));
        _2263 = (uint)((uint)((((int)((uint)((uint)((uint)(_2255)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2255)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_2255)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2247));
        if ((_2255 & 16777215) == 0) {
          _2276 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_2263)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2263)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_2263)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2255))));
        } else {
          _2276 = _2255;
        }
        _2282 = (((float)((uint)((uint)(((int)((uint)((uint)(_2276)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f);
      }
      if ((_81 == 15) && (!(_1970 || ((_81 != 15) && ((uint)((int)(_81) + (int)(-12)) < (uint)7))))) {
        // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
        // Description: The contact ray's first sample is offset by a per-pixel random value scaled by this
        //              factor, so neighbouring pixels start at different distances and the march dithers
        //              instead of banding. On this depth-faded material branch vanilla scales the random by
        //              up to 10 units, which pushes the first sample past small nearby occluders and loses
        //              their contact darkening entirely. The lerp pulls the start scale toward 2 as the
        //              Contact Micro Shadows quality rises; at the Off value it returns the vanilla scale
        //              exactly.
        _2294 = ((lerp((10.0f - (saturate(_116 * 0.001f) * 9.0f)), 2.0f, CONTACT_SHADOW_START_BLEND)) * _2282);
        // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      } else {
        _2294 = _2282;
      }
      if (!_2117) {
        _2298 = saturate(_116 * 0.0625f) * 0.05f;
        _2303 = (_2298 * _104);
        _2304 = (_2298 * _105);
        _2305 = (_2298 * _106);
      } else {
        _2303 = 0.0f;
        _2304 = 0.0f;
        _2305 = 0.0f;
      }
      _2306 = _2303 + _153;
      _2307 = _2304 + _154;
      _2308 = _2305 + _155;
      _2321 = mad((_viewRelative[2].z), _2308, mad((_viewRelative[2].y), _2307, ((_viewRelative[2].x) * _2306))) + (_viewRelative[2].w);
      _2324 = mad((_viewRelative[2].z), _2083, mad((_viewRelative[2].y), _2079, ((_viewRelative[2].x) * _2075)));
      _2329 = (((_2324 * _2104) + _2321) < _nearFarProj.x);
      if (_116 < 8.0f) {
        _2333 = select(_2329, ((_nearFarProj.x - _2321) / _2324), _2104);
        _2365 = mad((_viewProjRelative[2].z), _2308, mad((_viewProjRelative[2].y), _2307, ((_viewProjRelative[2].x) * _2306))) + (_viewProjRelative[2].w);
        _2369 = mad((_viewProjRelative[3].z), _2308, mad((_viewProjRelative[3].y), _2307, ((_viewProjRelative[3].x) * _2306))) + (_viewProjRelative[3].w);
        _2373 = (_2333 * _2075) + _2306;
        _2374 = (_2333 * _2079) + _2307;
        _2375 = (_2333 * _2083) + _2308;
        _2391 = mad((_viewProjRelative[3].z), _2375, mad((_viewProjRelative[3].y), _2374, ((_viewProjRelative[3].x) * _2373))) + (_viewProjRelative[3].w);
        _2392 = (mad((_viewProjRelative[0].z), _2308, mad((_viewProjRelative[0].y), _2307, ((_viewProjRelative[0].x) * _2306))) + (_viewProjRelative[0].w)) / _2369;
        _2393 = (mad((_viewProjRelative[1].z), _2308, mad((_viewProjRelative[1].y), _2307, ((_viewProjRelative[1].x) * _2306))) + (_viewProjRelative[1].w)) / _2369;
        _2394 = _2365 / _2369;
        _2398 = ((mad((_viewProjRelative[0].z), _2375, mad((_viewProjRelative[0].y), _2374, ((_viewProjRelative[0].x) * _2373))) + (_viewProjRelative[0].w)) / _2391) - _2392;
        _2399 = ((mad((_viewProjRelative[1].z), _2375, mad((_viewProjRelative[1].y), _2374, ((_viewProjRelative[1].x) * _2373))) + (_viewProjRelative[1].w)) / _2391) - _2393;
        _2402 = 1.0f / ((float)((uint)((uint)(_2084))));
        _2413 = max(_2402, (1.0f / min(1.0f, (max(((_bufferSizeAndInvSize.x * 0.5f) * abs(_2398)), ((_bufferSizeAndInvSize.y * 0.5f) * abs(_2399))) * _2402))));
        _2414 = _2413 * (((mad((_viewProjRelative[2].z), _2375, mad((_viewProjRelative[2].y), _2374, ((_viewProjRelative[2].x) * _2373))) + (_viewProjRelative[2].w)) / _2391) - _2394);
        _2432 = (max(abs(_2414), (_2394 - ((mad((_proj[2].z), _116, 0.0f) + _2365) / (mad((_proj[3].z), _116, 0.0f) + _2369)))) * _2090) * max(0.0625f, _2402);
        _2433 = _2413 * _2402;
        _2435 = (_2398 * 0.5f) * _2433;
        _2437 = (_2399 * -0.5f) * _2433;
        _2438 = _2414 * _2402;
        _2445 = max(_2294, (1.0f / max((abs(_2435) * _bufferSizeAndInvSize.x), (abs(_2437) * _bufferSizeAndInvSize.y))));
        _2452 = 0.5f / _bufferSizeAndInvSize.x;
        _2454 = 0;
        _2455 = (((_2392 * 0.5f) + 0.5f) + (_2445 * _2435));
        _2456 = ((0.5f - (_2393 * 0.5f)) + (_2445 * _2437));
        _2457 = ((_2445 * _2438) + _2394);
        _2458 = _2294;
        _2459 = _2110;
        _2460 = 0;
        _2461 = 0.0f;
        _2462 = 0.0f;
        while(true) {
          // [sem: _3__36__0__0__g_depthStencil_load]
          // RenoDX: >>> [Patch: ShadowEdgeNoiseFix] [Version: 1.16.00]
          // Description: Replaces the vanilla X clamp at this contact-shadow depth load. Vanilla clamps the
          //              sampled X coordinate to the first/last half texel while leaving Y unclamped, so a ray
          //              that walks off the left or right edge of the screen keeps re-reading the same border
          //              column and smears or flickers the shadow it produces there. The macro keeps the
          //              vanilla clamp when the fix is off and passes X through unclamped when it is on, so the
          //              out-of-bounds sample fails instead of stretching the edge column.
          _2471 = __3__36__0__0__g_depthStencil.Load(int3(((int)(SHADOW_CONTACT_SAMPLE_X(_2455, _2452) * _bufferSizeAndInvSize.x)), ((int)(_2456 * _bufferSizeAndInvSize.y)), 0));
          // RenoDX: <<< [Patch: ShadowEdgeNoiseFix]
          _2473 = (uint)((uint)(_2471.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
          _2476 = ((float)((uint)((uint)(_2471.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
          _2477 = _2473 & 127;
          _2478 = (_2460 == 0);
          _2479 = select(_2478, 1.0f, _2459);
          _2483 = _nearFarProj.x / max(1e-07f, _2476);
          _2486 = _2483 - (_nearFarProj.x / max(1e-07f, _2457));
          _2490 = (abs((_2457 + _2432) - _2476) < _2432);
          _2491 = (int)(uint)(_2490);
          if (_2490) {
            if ((_2477 == 7) || ((_2477 == 53) || (((_2473 & 126) == 66) || (((uint)((int)(_2477) + (int)(-5)) < (uint)2) || ((_2477 == 107) || ((_2477 == 26) || (((uint)((int)(_2477) + (int)(-27)) < (uint)2) || ((_2477 == 106) || (((_2473 & 125) == 105) || ((_2477 == 18) || ((uint)((int)(_2477) + (int)(-19)) < (uint)2))))))))))) {
              _2527 = true;
              _2534 = ((int)(uint)((int)((_2486 < 0.0f) && (_2486 > select(_2527, -0.08f, -1.0f)))));
            } else {
              if ((_2477 != 67) && ((uint)((int)(_2477) + (int)(-52)) < (uint)16)) {
                _2527 = (_2483 < 32.0f);
                _2534 = ((int)(uint)((int)((_2486 < 0.0f) && (_2486 > select(_2527, -0.08f, -1.0f)))));
              } else {
                _2534 = _2491;
              }
            }
          } else {
            _2534 = _2491;
          }
          if (!(_2534 == 0)) {
            if ((uint)_2477 > (uint)11) {
              if (!((uint)_2477 < (uint)16)) {
                if (!(_2477 == 17)) {
                  if (!(_2477 == 16)) {
                    if (!((_2477 == 18) || ((_2477 == 107) || ((uint)((int)(_2477) + (int)(-19)) < (uint)2)))) {
                      if (!(_2477 == 66)) {
                        _2557 = 0.0f;
                      } else {
                        _2557 = 0.1f;
                      }
                    } else {
                      _2557 = 0.15f;
                    }
                  } else {
                    _2557 = 0.1f;
                  }
                } else {
                  _2557 = 0.7f;
                }
              } else {
                _2557 = 0.9f;
              }
            } else {
              if (!(_2477 == 11)) {
                _2557 = 0.0f;
              } else {
                _2557 = 0.1f;
              }
            }
            _2559 = saturate(_2483 * 0.015625f);  // [sem: expr_sat]
            _2562 = (1.0f - _2559) + (_2559 * _2557);
            _2577 = _2477;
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
            if (MICRO_SHADOW_FLICKER_FIX != 0.f && !_2478) {
              float _rndxJitterPx = (length(_temporalAAJitter.xy - _temporalAAJitter.zw) > 0.0f) ? 1.0f : 0.0f;
              float _rndxStepPx = max(length(float2((_2459 * _2435) * _bufferSizeAndInvSize.x, (_2459 * _2437) * _bufferSizeAndInvSize.y)), 1.0f);
              float _rndxGradPerPx = abs(_2476 - _2461) / _rndxStepPx;
              float _rndxBand = _rndxGradPerPx * _rndxJitterPx;
              float _rndxMargin = _2432 - abs((_2457 + _2432) - _2476);
              _rndxEvidenceW = (_rndxBand > 0.0f) ? saturate(_rndxMargin / _rndxBand) : 1.0f;
            }
            float _microNearAccum = (saturate(1.0f - ((_2562 * _2562) * _2557)) * (1.0f - _2462)) * saturate((-0.0f - _2486) / (_2458 * 0.0046548597f)) * _rndxEvidenceW;
            _2578 = saturate((_microNearAccum * lerp(1.0f, 0.7f, CONTACT_SHADOW_BASE_TUNING)) + _2462);
            // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
          } else {
            _2577 = _2454;
            _2578 = _2462;  // [sem: expr_sat]
          }
          if ((_2477 != 0) && (_2578 > 0.95f)) {
            if (!_2478) {
              _2610 = (saturate((_2461 - _2476) / (_2461 - _2457)) - min(_2458, _2479));
            } else {
              _2610 = 0.0f;
            }
            _2908 = _2477;
            _2909 = _2578;
            _2910 = ((_2610 * _2435) + _2455);
            _2911 = ((_2610 * _2437) + _2456);
            _2912 = ((_2610 * _2438) + _2457);
            _2913 = _2476;
          } else {
            if ((uint)_2460 < (uint)((int)(_2084) + (int)(-1))) {
              _2602 = ((_2479 * _2435) + _2455);
              _2603 = ((_2479 * _2437) + _2456);
              _2604 = ((_2479 * _2438) + _2457);
              _2605 = (_2479 + _2458);
              _2606 = _2476;
            } else {
              _2602 = _2455;
              _2603 = _2456;
              _2604 = _2457;
              _2605 = _2458;
              _2606 = _2461;
            }
            _2607 = (int)(_2460) + (int)(1);
            if ((uint)_2607 < (uint)_2084) {
              _2454 = _2577;
              _2455 = _2602;
              _2456 = _2603;
              _2457 = _2604;
              _2458 = _2605;
              _2459 = _2479;
              _2460 = _2607;
              _2461 = _2606;
              _2462 = _2578;
              continue;
            } else {
              _2908 = _2577;
              _2909 = _2578;
              _2910 = _2455;
              _2911 = _2456;
              _2912 = _2457;
              _2913 = _2476;
            }
          }
          break;
        }
      } else {
        _2620 = select(_2329, ((_nearFarProj.x - _2321) / _2324), _2104);
        _2652 = mad((_viewProjRelative[2].z), _2308, mad((_viewProjRelative[2].y), _2307, ((_viewProjRelative[2].x) * _2306))) + (_viewProjRelative[2].w);
        _2656 = mad((_viewProjRelative[3].z), _2308, mad((_viewProjRelative[3].y), _2307, ((_viewProjRelative[3].x) * _2306))) + (_viewProjRelative[3].w);
        _2660 = (_2620 * _2075) + _2306;
        _2661 = (_2620 * _2079) + _2307;
        _2662 = (_2620 * _2083) + _2308;
        _2678 = mad((_viewProjRelative[3].z), _2662, mad((_viewProjRelative[3].y), _2661, ((_viewProjRelative[3].x) * _2660))) + (_viewProjRelative[3].w);
        _2679 = (mad((_viewProjRelative[0].z), _2308, mad((_viewProjRelative[0].y), _2307, ((_viewProjRelative[0].x) * _2306))) + (_viewProjRelative[0].w)) / _2656;
        _2680 = (mad((_viewProjRelative[1].z), _2308, mad((_viewProjRelative[1].y), _2307, ((_viewProjRelative[1].x) * _2306))) + (_viewProjRelative[1].w)) / _2656;
        _2681 = _2652 / _2656;
        _2685 = ((mad((_viewProjRelative[0].z), _2662, mad((_viewProjRelative[0].y), _2661, ((_viewProjRelative[0].x) * _2660))) + (_viewProjRelative[0].w)) / _2678) - _2679;
        _2686 = ((mad((_viewProjRelative[1].z), _2662, mad((_viewProjRelative[1].y), _2661, ((_viewProjRelative[1].x) * _2660))) + (_viewProjRelative[1].w)) / _2678) - _2680;
        _2689 = 1.0f / ((float)((uint)((uint)(_2084))));
        _2700 = max(_2689, (1.0f / min(1.0f, (max(((_bufferSizeAndInvSize.x * 0.5f) * abs(_2685)), ((_bufferSizeAndInvSize.y * 0.5f) * abs(_2686))) * _2689))));
        _2701 = _2700 * (((mad((_viewProjRelative[2].z), _2662, mad((_viewProjRelative[2].y), _2661, ((_viewProjRelative[2].x) * _2660))) + (_viewProjRelative[2].w)) / _2678) - _2681);
        // RenoDX: >>> [Patch: ShadowDistanceSeamFix] [Version: 1.18.00]
        // Description: The far march halves the occluder acceptance window the vanilla near march uses,
        //              and the switch between the two is a hard per-pixel branch at 8 m, so shadows step
        //              in strength exactly at that distance. The half-width constant becomes a continuous
        //              scale: the near march's full width at the boundary, converging to the native half
        //              width by twice the split depth. Pixels beyond that span and the near march itself
        //              are untouched, and with the fix off the scale is the native constant.
        float _rndxFarWindowScale = (SHADOW_DISTANCE_SEAM_FIX != 0.f)
                                        ? lerp(1.0f, 0.5f, saturate((_116 - 8.0f) * 0.125f))
                                        : 0.5f;
        _2720 = ((_2090 * _rndxFarWindowScale) * max(abs(_2701), (_2681 - ((mad((_proj[2].z), _116, 0.0f) + _2652) / (mad((_proj[3].z), _116, 0.0f) + _2656))))) * max(0.0625f, _2689);
        // RenoDX: <<< [Patch: ShadowDistanceSeamFix]
        _2721 = _2700 * _2689;
        _2723 = (_2685 * 0.5f) * _2721;
        _2725 = (_2686 * -0.5f) * _2721;
        _2726 = _2701 * _2689;
        _2733 = max(_2294, (1.0f / max((abs(_2723) * _bufferSizeAndInvSize.x), (abs(_2725) * _bufferSizeAndInvSize.y))));
        _2740 = 0.5f / _bufferSizeAndInvSize.x;
        _2742 = 0;
        _2743 = _2110;
        _2744 = _2294;
        _2745 = (((_2679 * 0.5f) + 0.5f) + (_2733 * _2723));
        _2746 = ((0.5f - (_2680 * 0.5f)) + (_2733 * _2725));
        _2747 = ((_2733 * _2726) + _2681);
        _2748 = 0;
        _2749 = 0.0f;
        _2750 = 0.0f;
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
        float _rndxSiNdotL = mad(_106, _2083, mad(_105, _2079, (_104 * _2075)));
        bool _rndxSiPlaneValid = _rndxSiReceiverVulnerable && (_rndxSiNdotL > 0.0f) && (_rndxSiPlaneW > 0.0f) && (abs(_rndxSiPlaneC) >= 1.1754943508222875e-38f);
        float _rndxSiInvC = select(_rndxSiPlaneValid, rcp(_rndxSiPlaneC), 0.0f);
        float _rndxSiQx = -_rndxSiPlaneA * _rndxSiInvC;
        float _rndxSiQy = -_rndxSiPlaneB * _rndxSiInvC;
        float _rndxSiPlaneSide = select((_rndxSiPlaneC >= 0.0f), 1.0f, -1.0f);
        // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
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
          int2 _rndxSiSampleTexel = int2(((int)(SHADOW_CONTACT_SAMPLE_X(_2745, _2740) * _bufferSizeAndInvSize.x)), ((int)(_2746 * _bufferSizeAndInvSize.y)));
          // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
          _2759 = __3__36__0__0__g_depthStencil.Load(int3(_rndxSiSampleTexel, 0));
          // RenoDX: <<< [Patch: ShadowEdgeNoiseFix]
          _2761 = (uint)((uint)(_2759.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
          _2764 = ((float)((uint)((uint)(_2759.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
          _2765 = _2761 & 127;
          _2766 = (_2742 == 0);
          _2767 = select(_2766, 1.0f, _2743);
          _2771 = _nearFarProj.x / max(1e-07f, _2764);
          _2774 = _2771 - (_nearFarProj.x / max(1e-07f, _2747));
          _2778 = (abs((_2747 + _2720) - _2764) < _2720);
          _2779 = (int)(uint)(_2778);
          if (_2778) {
            if ((_2765 == 7) || ((_2765 == 53) || (((_2761 & 126) == 66) || (((uint)((int)(_2765) + (int)(-5)) < (uint)2) || ((_2765 == 107) || ((_2765 == 26) || (((uint)((int)(_2765) + (int)(-27)) < (uint)2) || ((_2765 == 106) || (((_2761 & 125) == 105) || ((_2765 == 18) || ((uint)((int)(_2765) + (int)(-19)) < (uint)2))))))))))) {
              _2815 = true;
              _2822 = ((int)(uint)((int)((_2774 < 0.0f) && (_2774 > select(_2815, -0.08f, -1.0f)))));
            } else {
              if ((_2765 != 67) && ((uint)((int)(_2765) + (int)(-52)) < (uint)16)) {
                _2815 = (_2771 < 32.0f);
                _2822 = ((int)(uint)((int)((_2774 < 0.0f) && (_2774 > select(_2815, -0.08f, -1.0f)))));
              } else {
                _2822 = _2779;
              }
            }
          } else {
            _2822 = _2779;
          }
          // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
          // Description: Only a natively accepted sample can be reclassified as a self-intersection miss.
          bool _rndxSiReject = false;
          // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
          if (!(_2822 == 0)) {
            if ((uint)_2765 > (uint)11) {
              if (!((uint)_2765 < (uint)16)) {
                if (!(_2765 == 17)) {
                  if (!(_2765 == 16)) {
                    if (!((_2765 == 18) || ((_2765 == 107) || ((uint)((int)(_2765) + (int)(-19)) < (uint)2)))) {
                      if (!(_2765 == 66)) {
                        _2845 = 0.0f;
                      } else {
                        _2845 = 0.1f;
                      }
                    } else {
                      _2845 = 0.15f;
                    }
                  } else {
                    _2845 = 0.1f;
                  }
                } else {
                  _2845 = 0.7f;
                }
              } else {
                _2845 = 0.9f;
              }
            } else {
              if (!(_2765 == 11)) {
                _2845 = 0.0f;
              } else {
                _2845 = 0.1f;
              }
            }
            _2847 = saturate(_2771 * 0.015625f);  // [sem: expr_sat]
            _2850 = (1.0f - _2847) + (_2847 * _2845);
            // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
            // Description: Reclassifies only strict same-class samples that are not provably in front of the
            // anchored receiver plane. The finite envelope is fixed by the D24 depth and 10-bit normal
            // representation; a rejected sample takes the native miss state and preserves the previous owner.
            if (_rndxSiPlaneValid && (_2765 == _81)) {
              float _rndxSiNdcX = mad(2.0f, (float(_rndxSiSampleTexel.x) + 0.5f) * _bufferSizeAndInvSize.z, -1.0f);
              float _rndxSiNdcY = mad(-2.0f, (float(_rndxSiSampleTexel.y) + 0.5f) * _bufferSizeAndInvSize.w, 1.0f);
              float _rndxSiPlaneZ = mad(_rndxSiQy, (_rndxSiNdcY - _73), mad(_rndxSiQx, (_rndxSiNdcX - _70), _115));
              float _rndxSiEps = 1.7881395564245394e-07f + (0.001956947147846222f * abs(_rndxSiPlaneZ - _115));
              float _rndxSiFront = _rndxSiPlaneSide * (_2764 - _rndxSiPlaneZ);
              _rndxSiReject = (SHADOW_BAND_FIX != 0.f) && isfinite(_rndxSiPlaneZ) && (_rndxSiPlaneZ >= 0.0f) && (_rndxSiPlaneZ <= 1.0f) && (_rndxSiFront <= _rndxSiEps);
            }
            // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
            // RenoDX: >>> [Patch: ShadowDistanceSeamFix] [Version: 1.18.00]
            // Description: The self-intersection guard exists only in the far march, so its
            //              reclassification engages as a hard step the instant a pixel crosses the
            //              8 m split. It is held inert across the same span the window scale
            //              converges over and becomes native beyond it: the banding it suppresses
            //              scales with distance and is negligible inside that span, and the near
            //              march it hands over from runs no guard at all.
            if ((SHADOW_DISTANCE_SEAM_FIX != 0.f) && (((_116 - 8.0f) * 0.125f) < 1.0f)) {
              _rndxSiReject = false;
            }
            // RenoDX: <<< [Patch: ShadowDistanceSeamFix]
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
              bool _rndxCpeListA = ((uint)((int)(_2765) + (int)(-19)) < (uint)2) || ((_2765 == 18) || (((_2761 & 125) == 105) || ((_2765 == 106) || (((uint)((int)(_2765) + (int)(-27)) < (uint)2) || ((_2765 == 26) || ((_2765 == 107) || (((uint)((int)(_2765) + (int)(-5)) < (uint)2) || (((_2761 & 126) == 66) || ((_2765 == 7) || (_2765 == 53))))))))));
              bool _rndxCpeTerrain = (_2765 != 67) && ((uint)((int)(_2765) + (int)(-52)) < (uint)16);
              // The connected relief model is not valid for layered, alpha-tested foliage. Class 15 is
              // both in the measured vulnerable set and in the project's foliage family, so distant leaf
              // cards can form a short depth-continuous run and be mistaken for receiver relief. Keep
              // foliage on the earlier receiver-plane path instead of attenuating real leaf-on-leaf shadow.
              bool _rndxCpeFoliage = (_81 == 15);
              if ((_rndxSiReceiverVulnerable) && ((!_rndxCpeFoliage) && ((_2765 == _81) && ((!_rndxCpeListA) && (!_rndxCpeTerrain))))) {
                if (!_rndxCpeReady) {
                  _rndxCpeReady = true;
                  float2 _rndxCpeDirPx = float2((_2723) * _bufferSizeAndInvSize.x, (_2725) * _bufferSizeAndInvSize.y);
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
                  float _rndxCpeCodeLin = ((_2771) * (_2771)) / (_nearFarProj.x * 16777216.0f);
                  float _rndxCpeSepCodes = abs(_2774) / max(_rndxCpeCodeLin, 9.999999960041972e-13f);
                  float _rndxCpeHalfW = _rndxCpeE + 1.0f;
                  float _rndxCpeT = saturate((_rndxCpeSepCodes - _rndxCpeHalfW) / _rndxCpeHalfW);
                  _rndxCpeFactor = ((_rndxCpeT * _rndxCpeT) * (3.0f - (2.0f * _rndxCpeT)));
                }
              }
            }
            // RenoDX: >>> [Patch: ShadowDistanceSeamFix] [Version: 1.18.00]
            // Description: The band-fix envelope exists only in the far march, so its attenuation
            //              engages at full strength the instant a pixel crosses the 8 m split and
            //              contributes a second step to the near/far seam. Its effect is feathered in
            //              across the same span the window scale converges over: no attenuation at the
            //              boundary, full native band-fix behaviour by twice the split depth. Applied
            //              before the full-suppression test so a feathered sample can never be rejected
            //              harder than an unfeathered one.
            if (SHADOW_DISTANCE_SEAM_FIX != 0.f) {
              _rndxCpeFactor = lerp(1.0f, _rndxCpeFactor, saturate((_116 - 8.0f) * 0.125f));
            }
            // RenoDX: <<< [Patch: ShadowDistanceSeamFix]
            if (_rndxCpeFactor <= 0.0f) {
              _rndxSiReject = true;
            }
            // RenoDX: <<< [Patch: ConnectedPatchEnvelope]
            // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
            // Description: A suppressed sample keeps the previous owner class instead of claiming ownership.
            _2865 = select(_rndxSiReject, _2748, _2765);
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
              if (MICRO_SHADOW_FLICKER_FIX != 0.f && !_2766) {
                float _rndxJitterPx = (length(_temporalAAJitter.xy - _temporalAAJitter.zw) > 0.0f) ? 1.0f : 0.0f;
                float _rndxStepPx = max(length(float2((_2743 * _2723) * _bufferSizeAndInvSize.x, (_2743 * _2725) * _bufferSizeAndInvSize.y)), 1.0f);
                float _rndxGradPerPx = abs(_2764 - _2749) / _rndxStepPx;
                float _rndxBand = _rndxGradPerPx * _rndxJitterPx;
                float _rndxMargin = _2720 - abs((_2747 + _2720) - _2764);
                _rndxEvidenceW = (_rndxBand > 0.0f) ? saturate(_rndxMargin / _rndxBand) : 1.0f;
              }
              float _microFarAccum = (saturate(1.0f - ((_2850 * _2850) * _2845)) * (1.0f - _2750)) * saturate((-0.0f - _2774) / (_2744 * 0.0046548597f)) * _rndxCpeFactor * _rndxEvidenceW;
              _2866 = saturate((_microFarAccum * lerp(1.0f, 0.7f, CONTACT_SHADOW_BASE_TUNING)) + _2750);
            } else {
              _2866 = _2750;
            }
            // RenoDX: <<< [Patch: ConnectedPatchEnvelope]
            // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
          } else {
            _2865 = _2748;
            _2866 = _2750;  // [sem: expr_sat]
          }
          // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
          // Description: Prevents a suppressed sample from terminalizing on carried accumulation.
          // Native-rejected, cross-class and genuine samples keep the original exit test.
          if ((!_rndxSiReject) && ((_2765 != 0) && (_2866 > 0.95f))) {
          // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
            if (!_2766) {
              _2898 = (saturate((_2749 - _2764) / (_2749 - _2747)) - min(_2744, _2767));
            } else {
              _2898 = 0.0f;
            }
            _2908 = _2765;
            _2909 = _2866;
            _2910 = ((_2898 * _2723) + _2745);
            _2911 = ((_2898 * _2725) + _2746);
            _2912 = ((_2898 * _2726) + _2747);
            _2913 = _2764;
          } else {
            if ((uint)_2742 < (uint)((int)(_2084) + (int)(-1))) {
              _2890 = (_2744 + _2767);
              _2891 = (_2745 + (_2767 * _2723));
              _2892 = (_2746 + (_2767 * _2725));
              _2893 = (_2747 + (_2767 * _2726));
              _2894 = _2764;
            } else {
              _2890 = _2744;
              _2891 = _2745;
              _2892 = _2746;
              _2893 = _2747;
              _2894 = _2749;
            }
            _2895 = (int)(_2742) + (int)(1);
            if ((uint)_2895 < (uint)_2084) {
              _2742 = _2895;
              _2743 = _2767;
              _2744 = _2890;
              _2745 = _2891;
              _2746 = _2892;
              _2747 = _2893;
              _2748 = _2865;
              _2749 = _2894;
              _2750 = _2866;
              continue;
            } else {
              _2908 = _2865;
              _2909 = _2866;
              _2910 = 0.0f;
              _2911 = 0.0f;
              _2912 = -1.0f;
              _2913 = 0.0f;
            }
          }
          break;
        }
      }
      _2917 = (_2909 > 0.0f);
      if (_2912 > 0.0f) {
        if (_2917 || (((_2910 >= 0.0f) && (_2910 <= 1.0f)) && ((_2911 >= 0.0f) && (_2911 <= 1.0f)))) {
          _2931 = (_2910 * 2.0f) + -1.0f;
          _2932 = 1.0f - (_2911 * 2.0f);
          _2968 = mad((_invViewProjRelative[3].z), _2912, mad((_invViewProjRelative[3].y), _2932, ((_invViewProjRelative[3].x) * _2931))) + (_invViewProjRelative[3].w);
          if (!(_2908 == 2)) {
            if (_2908 == 3) {
              _2994 = 0.0f;
              _2996 = _2994;
            } else {
              if (_2908 == 21) {
                if (!(_81 == 21)) {
                  _2994 = 0.0f;
                  _2996 = _2994;
                } else {
                  _2996 = 20.0f;
                }
              } else {
                _2987 = (_2908 == 22);
                if (!((_81 == 22) && _2987)) {
                  _2994 = select(_2987, 0.0f, 1.0f);
                  _2996 = _2994;
                } else {
                  _2996 = 20.0f;
                }
              }
            }
          } else {
            if (!(_81 == 2)) {
              _2994 = 0.0f;
              _2996 = _2994;
            } else {
              _2996 = 20.0f;
            }
          }
          if (_559 && (_2909 == 1.0f)) {
            // [sem: expr_sat]
            _3020 = saturate(((((_2104 * 0.9375f) - max(0.0f, dot(float3(_2075, _2079, _2083), float3((((mad((_invViewProjRelative[0].z), _2912, mad((_invViewProjRelative[0].y), _2932, ((_invViewProjRelative[0].x) * _2931))) + (_invViewProjRelative[0].w)) / _2968) - _2306), (((mad((_invViewProjRelative[1].z), _2912, mad((_invViewProjRelative[1].y), _2932, ((_invViewProjRelative[1].x) * _2931))) + (_invViewProjRelative[1].w)) / _2968) - _2307), (((mad((_invViewProjRelative[2].z), _2912, mad((_invViewProjRelative[2].y), _2932, ((_invViewProjRelative[2].x) * _2931))) + (_invViewProjRelative[2].w)) / _2968) - _2308))))) * ((_116 * 0.015625f) + 1.5f)) / _2104) * 0.9375f);
          } else {
            _3020 = _2909;  // [sem: expr_sat]
          }
          _3021 = _3020 * saturate(exp2(min(0.0f, (((_116 * 0.019f) + 0.1f) + (_2996 * ((_nearFarProj.x / max(1e-07f, _2913)) - (_nearFarProj.x / max(1e-07f, _2912)))))) * 1.442695f));
          _3022 = _2908 & -2;
          if (!(_3022 == 6)) {
            if ((((_81 == 33) && (_2908 == 33)) || (!(_81 == 33) && ((_81 == 54) && (_2908 == 54))))) {
              _3099 = (_3021 * 0.01f);
            } else {
              if (!((_2908 == 53) || (_3022 == 66)) || (((_2908 == 53) || (_3022 == 66)) && (!((_1968 == 66) || (_81 == 53))))) {
                if (!_171) {
                  if ((uint)((int)((uint)((uint)(_2908)) + (uint)(-52))) < (uint)16) {
                    _3096 = saturate(_116 * 0.03125f);  // [sem: expr_sat]
                  } else {
                    _3096 = 1.0f;  // [sem: expr_sat]
                  }
                  _3099 = (_3096 * _3021);
                } else {
                  _3099 = _3021;
                }
              } else {
                // [sem: _3__36__0__0__g_baseColor_load]
                _3051 = __3__36__0__0__g_baseColor.Load(int3(((int)(_bufferSizeAndInvSize.x * _2910)), ((int)(_bufferSizeAndInvSize.y * _2911)), 0));
                _3057 = ((float)((uint)((uint)(((uint)((uint)(_3051.x)) >> 8) & 255)))) * 0.003921569f;
                _3060 = ((float)((uint)((uint)(_3051.x & 255)))) * 0.003921569f;
                _3064 = ((float)((uint)((uint)(((uint)((uint)(_3051.y)) >> 8) & 255)))) * 0.003921569f;
                _3065 = _3057 * _3057;
                _3066 = _3060 * _3060;
                _3067 = _3064 * _3064;
                _3099 = (saturate(1.0f - (dot(float3((((_3065 * 0.61312f) + (_3066 * 0.33951f)) + (_3067 * 0.04737f)), (((_3065 * 0.0702f) + (_3066 * 0.91636f)) + (_3067 * 0.01345f)), (((_3065 * 0.02062f) + (_3066 * 0.10958f)) + (_3067 * 0.8698f))), float3(0.212671f, 0.71516f, 0.072169f)) * 0.875f)) * _3021);
              }
            }
          } else {
            _3099 = (_3021 * 0.01f);
          }
        } else {
          _3099 = 0.0f;
        }
      } else {
        if (_2917) {
          _2931 = (_2910 * 2.0f) + -1.0f;
          _2932 = 1.0f - (_2911 * 2.0f);
          _2968 = mad((_invViewProjRelative[3].z), _2912, mad((_invViewProjRelative[3].y), _2932, ((_invViewProjRelative[3].x) * _2931))) + (_invViewProjRelative[3].w);
          if (!(_2908 == 2)) {
            if (_2908 == 3) {
              _2994 = 0.0f;
              _2996 = _2994;
            } else {
              if (_2908 == 21) {
                if (!(_81 == 21)) {
                  _2994 = 0.0f;
                  _2996 = _2994;
                } else {
                  _2996 = 20.0f;
                }
              } else {
                _2987 = (_2908 == 22);
                if (!((_81 == 22) && _2987)) {
                  _2994 = select(_2987, 0.0f, 1.0f);
                  _2996 = _2994;
                } else {
                  _2996 = 20.0f;
                }
              }
            }
          } else {
            if (!(_81 == 2)) {
              _2994 = 0.0f;
              _2996 = _2994;
            } else {
              _2996 = 20.0f;
            }
          }
          if (_559 && (_2909 == 1.0f)) {
            // [sem: expr_sat]
            _3020 = saturate(((((_2104 * 0.9375f) - max(0.0f, dot(float3(_2075, _2079, _2083), float3((((mad((_invViewProjRelative[0].z), _2912, mad((_invViewProjRelative[0].y), _2932, ((_invViewProjRelative[0].x) * _2931))) + (_invViewProjRelative[0].w)) / _2968) - _2306), (((mad((_invViewProjRelative[1].z), _2912, mad((_invViewProjRelative[1].y), _2932, ((_invViewProjRelative[1].x) * _2931))) + (_invViewProjRelative[1].w)) / _2968) - _2307), (((mad((_invViewProjRelative[2].z), _2912, mad((_invViewProjRelative[2].y), _2932, ((_invViewProjRelative[2].x) * _2931))) + (_invViewProjRelative[2].w)) / _2968) - _2308))))) * ((_116 * 0.015625f) + 1.5f)) / _2104) * 0.9375f);
          } else {
            _3020 = _2909;  // [sem: expr_sat]
          }
          _3021 = _3020 * saturate(exp2(min(0.0f, (((_116 * 0.019f) + 0.1f) + (_2996 * ((_nearFarProj.x / max(1e-07f, _2913)) - (_nearFarProj.x / max(1e-07f, _2912)))))) * 1.442695f));
          _3022 = _2908 & -2;
          if (!(_3022 == 6)) {
            if ((((_81 == 33) && (_2908 == 33)) || (!(_81 == 33) && ((_81 == 54) && (_2908 == 54))))) {
              _3099 = (_3021 * 0.01f);
            } else {
              if (!((_2908 == 53) || (_3022 == 66)) || (((_2908 == 53) || (_3022 == 66)) && (!((_1968 == 66) || (_81 == 53))))) {
                if (!_171) {
                  if ((uint)((int)((uint)((uint)(_2908)) + (uint)(-52))) < (uint)16) {
                    _3096 = saturate(_116 * 0.03125f);  // [sem: expr_sat]
                  } else {
                    _3096 = 1.0f;  // [sem: expr_sat]
                  }
                  _3099 = (_3096 * _3021);
                } else {
                  _3099 = _3021;
                }
              } else {
                // [sem: _3__36__0__0__g_baseColor_load]
                _3051 = __3__36__0__0__g_baseColor.Load(int3(((int)(_bufferSizeAndInvSize.x * _2910)), ((int)(_bufferSizeAndInvSize.y * _2911)), 0));
                _3057 = ((float)((uint)((uint)(((uint)((uint)(_3051.x)) >> 8) & 255)))) * 0.003921569f;
                _3060 = ((float)((uint)((uint)(_3051.x & 255)))) * 0.003921569f;
                _3064 = ((float)((uint)((uint)(((uint)((uint)(_3051.y)) >> 8) & 255)))) * 0.003921569f;
                _3065 = _3057 * _3057;
                _3066 = _3060 * _3060;
                _3067 = _3064 * _3064;
                _3099 = (saturate(1.0f - (dot(float3((((_3065 * 0.61312f) + (_3066 * 0.33951f)) + (_3067 * 0.04737f)), (((_3065 * 0.0702f) + (_3066 * 0.91636f)) + (_3067 * 0.01345f)), (((_3065 * 0.02062f) + (_3066 * 0.10958f)) + (_3067 * 0.8698f))), float3(0.212671f, 0.71516f, 0.072169f)) * 0.875f)) * _3021);
              }
            }
          } else {
            _3099 = (_3021 * 0.01f);
          }
        } else {
          _3099 = 0.0f;
        }
      }
      _3103 = saturate(1.0f - _3099);  // [sem: expr_sat]
    } else {
      _3103 = 1.0f;  // [sem: expr_sat]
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
      _3103 = ApplyContactMicroDetailShadow(
          _3103,
          float2(_61, _62),
          _116,
          _81,
          float3(_rndxMicroDirX, _rndxMicroDirY, _rndxMicroDirZ),
          float3(_153, _154, _155),
          CONTACT_MICRO_DETAIL_STRENGTH,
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
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f && _3103 < 1.0f) {
        float2 _rndxMicroScreenUV = float2((_61 + 0.5f) * _bufferSizeAndInvSize.z,
                                           (_62 + 0.5f) * _bufferSizeAndInvSize.w);
        float2 _rndxMicroEdgeDist = min(_rndxMicroScreenUV, 1.0f - _rndxMicroScreenUV);
        float _rndxMicroEdgeFade = saturate(min(_rndxMicroEdgeDist.x, _rndxMicroEdgeDist.y) * 10.0f);
        _3103 = lerp(lerp(1.0f, _3103, 0.5f), _3103, _rndxMicroEdgeFade);
      }
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
    _3104 = min(_1958, _3103);
    _3118 = float(half(_3104 * float(_1612)));
    _3119 = float(half(_3104 * float(_1613)));
    _3120 = float(half(_3104 * float(_1614)));
    _3121 = saturate((1.0f - _555) + (exp2(log2(saturate(_1945)) * 0.45454544f) * _555));  // [sem: expr_sat]
  }
  __3__38__0__1__g_shadowColorResultUAV[int2(_59, _60)] = float4((half)(half(_3118)), (half)(half(_3119)), (half)(half(_3120)), (half)(half(_3121)));
}
