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
  float _1756;
  int _1928;
  float _1934;
  float _1946;
  float _1955;
  float _1956;
  float _1957;
  float _2105;
  float _2106;
  float _2107;
  float _2108;
  float _2109;
  int _2110;
  int _2111;
  float _2112;
  float _2113;
  bool _2178;
  int _2185;
  float _2208;
  int _2228;
  float _2229;
  float _2253;
  float _2254;
  float _2255;
  float _2256;
  float _2257;
  float _2261;
  float _2270;
  float _2271;
  float _2272;
  float _2273;
  int _2274;
  float _2353;
  float _2355;
  float _2379;
  float _2455;
  float _2458;
  float _2462;
  float _2477;
  float _2478;
  float _2479;
  float _2480;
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
  float _1101;
  float _1102;
  half _1121;
  half _1122;
  half _1123;
  float _1126;
  float _1127;
  float _1128;
  float _1129;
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
  bool _1286;
  float _1287;
  float _1288;
  float _1289;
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
  float _1452;
  float _1453;
  float _1454;
  int _1463;
  float _1472;
  float _1473;
  float _1489;
  int _1490;
  int _1559;
  float _1568;
  float _1569;
  float _1586;
  int _1587;
  float _1610;
  int _1620;
  bool _1621;
  bool _1622;
  bool _1623;
  float _1624;
  int _1643;
  int _1647;
  uint _1653;
  int _1658;
  int _1663;
  float _1666;
  float _1677;
  float _1678;
  float _1683;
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
  bool _1769;
  float _1773;
  uint _1795;
  uint _1803;
  uint _1811;
  uint _1819;
  uint _1827;
  uint _1835;
  uint _1843;
  uint _1851;
  uint _1859;
  uint _1867;
  uint _1875;
  uint _1883;
  uint _1891;
  uint _1899;
  uint _1907;
  uint _1915;
  float _1950;
  float _1958;
  float _1959;
  float _1960;
  float _1972;
  float _1975;
  float _1983;
  float _2015;
  float _2019;
  float _2023;
  float _2024;
  float _2025;
  float _2041;
  float _2042;
  float _2043;
  float _2044;
  float _2048;
  float _2049;
  float _2052;
  float _2063;
  float _2064;
  float _2083;
  float _2084;
  float _2086;
  float _2088;
  float _2089;
  float _2096;
  float _2103;
  uint _2122;
  int _2124;
  float _2127;
  int _2128;
  bool _2129;
  float _2130;
  float _2134;
  float _2137;
  bool _2141;
  int _2142;
  float _2210;
  float _2213;
  int _2258;
  bool _2278;
  float _2292;
  float _2293;
  float _2329;
  bool _2346;
  float _2380;
  int _2381;
  uint4 _2410;
  float _2416;
  float _2419;
  float _2423;
  float _2424;
  float _2425;
  float _2426;
  float _2463;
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
    _2477 = _111;
    _2478 = _111;
    _2479 = _111;
    _2480 = _111;  // [sem: expr_sat]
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
      _1146 = _27[min((uint)(_828), 1u)];
      _1147 = _28[min((uint)(_828), 1u)];
      _1148 = _29[min((uint)(_828), 1u)];
      if (_966) {
        _1159 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_964)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_964)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_964)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_956))));
      } else {
        _1159 = _956;
      }
      _1160 = _shadowSizeAndInvSize.z * 2.0f;
      _1161 = _shadowSizeAndInvSize.w * 2.0f;
      _1168 = _shadowSizeAndInvSize.z * 2.3841858e-07f;
      _1170 = _shadowSizeAndInvSize.w * 2.3841858e-07f;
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
      [branch]
      if (_nearFieldShadowFlag.x > 0.0f) {
        _1286 = (_shadowAOParams.w > 0.0f);
        _1287 = _153 + (_104 * 0.001f);
        _1288 = _154 + (_105 * 0.001f);
        _1289 = _155 + (_106 * 0.001f);
        if (_1286) {
          _1349 = (mad((_nearFieldShadowViewProjCompacted[0].z), _1289, mad((_nearFieldShadowViewProjCompacted[0].y), _1288, ((_nearFieldShadowViewProjCompacted[0].x) * _1287))) + (_nearFieldShadowViewProjCompacted[0].w));
          _1350 = (mad((_nearFieldShadowViewProjCompacted[1].z), _1289, mad((_nearFieldShadowViewProjCompacted[1].y), _1288, ((_nearFieldShadowViewProjCompacted[1].x) * _1287))) + (_nearFieldShadowViewProjCompacted[1].w));
          _1351 = (mad((_nearFieldShadowViewProjCompacted[2].z), _1289, mad((_nearFieldShadowViewProjCompacted[2].y), _1288, ((_nearFieldShadowViewProjCompacted[2].x) * _1287))) + (_nearFieldShadowViewProjCompacted[2].w));
        } else {
          _1349 = (mad((_nearFieldShadowViewProj[0].z), _1289, mad((_nearFieldShadowViewProj[0].y), _1288, ((_nearFieldShadowViewProj[0].x) * _1287))) + (_nearFieldShadowViewProj[0].w));
          _1350 = (mad((_nearFieldShadowViewProj[1].z), _1289, mad((_nearFieldShadowViewProj[1].y), _1288, ((_nearFieldShadowViewProj[1].x) * _1287))) + (_nearFieldShadowViewProj[1].w));
          _1351 = (mad((_nearFieldShadowViewProj[2].z), _1289, mad((_nearFieldShadowViewProj[2].y), _1288, ((_nearFieldShadowViewProj[2].x) * _1287))) + (_nearFieldShadowViewProj[2].w));
        }
        if (!((((_1349 < -1.0f) || (_1349 > 1.0f)) || ((_1350 < -1.0f) || (_1350 > 1.0f))) || ((_1351 < 0.0f) || (_1351 > 1.0f)))) {
          _1364 = (float)((uint)((uint)(_frameNumber.x)));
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
            _1446 = max(3.0517578e-05f, (min(0.0003f, (_nearFieldShadowBoundsMax.w * 0.00048828125f)) / _nearFieldShadowBoundsMax.w));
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
            while(true) {
              _1452 = _153 - (_104 * 0.012f);
              _1453 = _154 - (_105 * 0.012f);
              _1454 = _155 - (_106 * 0.012f);
              if (_shadowAOParams.w > 0.0f) {
                _1551 = (mad((_nearFieldShadowViewProjCompacted[0].z), _1454, mad((_nearFieldShadowViewProjCompacted[0].y), _1453, ((_nearFieldShadowViewProjCompacted[0].x) * _1452))) + (_nearFieldShadowViewProjCompacted[0].w));
                _1552 = (mad((_nearFieldShadowViewProjCompacted[1].z), _1454, mad((_nearFieldShadowViewProjCompacted[1].y), _1453, ((_nearFieldShadowViewProjCompacted[1].x) * _1452))) + (_nearFieldShadowViewProjCompacted[1].w));
                _1553 = (mad((_nearFieldShadowViewProjCompacted[2].z), _1454, mad((_nearFieldShadowViewProjCompacted[2].y), _1453, ((_nearFieldShadowViewProjCompacted[2].x) * _1452))) + (_nearFieldShadowViewProjCompacted[2].w));
              } else {
                _1551 = (mad((_nearFieldShadowViewProj[0].z), _1454, mad((_nearFieldShadowViewProj[0].y), _1453, ((_nearFieldShadowViewProj[0].x) * _1452))) + (_nearFieldShadowViewProj[0].w));
                _1552 = (mad((_nearFieldShadowViewProj[1].z), _1454, mad((_nearFieldShadowViewProj[1].y), _1453, ((_nearFieldShadowViewProj[1].x) * _1452))) + (_nearFieldShadowViewProj[1].w));
                _1553 = (mad((_nearFieldShadowViewProj[2].z), _1454, mad((_nearFieldShadowViewProj[2].y), _1453, ((_nearFieldShadowViewProj[2].x) * _1452))) + (_nearFieldShadowViewProj[2].w));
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
                _1596 = min(_1269, (_1489 * 0.25f));
                _1597 = max((select(_171, _1274, _1273) + -0.98f), max(0.002f, (_1586 * 25.0f)));
                break;
              }
              break;
            }
            break;
          }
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
    _1610 = (_1596 - (_shadowAOParams.x * _1596)) + _shadowAOParams.x;
    [branch]
    if (_1610 > 0.0f) {
      _1620 = _77 & 126;
      _1621 = (_1620 == 64);
      _1622 = (_81 == 66);
      _1623 = _1621 || _1622;
      _1624 = select(_1623, 2.0f, 4.0f);
      if ((_sunDirection.y > 0.0f) || ((!(_sunDirection.y > 0.0f)) && (_sunDirection.y > _moonDirection.y))) {
        _1640 = _sunDirection.x;
        _1641 = _sunDirection.y;
        _1642 = _sunDirection.z;
      } else {
        _1640 = _moonDirection.x;
        _1641 = _moonDirection.y;
        _1642 = _moonDirection.z;
      }
      _1643 = _59 & 3;
      _1647 = _60 & 3;
      _1653 = (uint)((uint)((uint)(_frameNumber.x)) * (uint)(1551)) + (uint)((uint)((int)(((int)((int)((int)(_1647) << 1) | (int)(_1647)) << 1) & 10) | (int)(((int)((int)(_1643) << 1) | (int)(_1643)) & 5)));
      _1658 = (int)(((int)((uint)((uint)(_1653)) << 2)) & -858993460) | (int)(((uint)((uint)(_1653)) >> 2) & 858993459);
      _1663 = (int)(((int)((uint)((uint)(_1658)) << 1)) & 10) | (int)(((uint)((uint)(_1658)) >> 1) & 21);
      _1666 = (float)((uint)((uint)(_frameNumber.x)));
      _1677 = (frac(((_1666 * 92.0f) + _61) * 0.0078125f) * 128.0f) + -64.34062f;
      _1678 = (frac(((_1666 * 71.0f) + _62) * 0.0078125f) * 128.0f) + -72.46562f;
      _1683 = frac(dot(float3((_1677 * _1677), (_1678 * _1678), (_1678 * _1677)), float3(20.390625f, 60.703125f, 2.4281209f)));
      _1699 = frac((((float)((uint)((uint)(((int)((uint)(_1683 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_1663)))) * 0.03125f)) * 6.2831855f;
      _1703 = (((1.0f - _shadowAOParams.z) * 2.3283064e-10f) * ((float)((uint)((uint)(reversebits(_1663) ^ ((int)((uint)(_1683 * 2.8747837e+08f)))))))) + _shadowAOParams.z;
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
        _1756 = max((_116 * select(((uint)((int)(_81) + (int)(-11)) < (uint)9), 0.008f, 0.03f)), _1748);
      } else {
        _1756 = _1748;
      }
      _1769 = (_terrainNormalParams.z > 0.0f);
      if (_1769) {
        _1773 = (float)((uint)((uint)(((int)((uint)((uint)(_frameNumber.x)) * (uint)(73))) & 255)));
        _1934 = frac(frac(dot(float2(((_1773 * 32.665f) + _61), ((_1773 * 11.815f) + _62)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
      } else {
        _1795 = (uint)((uint)((_bufferSizeAndInvSize.x * _62) + _61)) + (uint)((uint)((((int)((uint)((uint)((uint)(_frameNumber.x)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_frameNumber.x)) >> 5) + (int)(-939442524))));
        _1803 = (uint)((uint)((((int)((uint)((uint)((uint)(_1795)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1795)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1795)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
        _1811 = (uint)((uint)((((int)((uint)((uint)((uint)(_1803)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1803)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1803)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1795));
        _1819 = (uint)((uint)((((int)((uint)((uint)((uint)(_1811)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1811)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1811)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1803));
        _1827 = (uint)((uint)((((int)((uint)((uint)((uint)(_1819)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1819)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1819)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1811));
        _1835 = (uint)((uint)((((int)((uint)((uint)((uint)(_1827)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1827)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1827)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1819));
        _1843 = (uint)((uint)((((int)((uint)((uint)((uint)(_1835)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1835)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1835)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1827));
        _1851 = (uint)((uint)((((int)((uint)((uint)((uint)(_1843)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1843)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1843)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1835));
        _1859 = (uint)((uint)((((int)((uint)((uint)((uint)(_1851)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1851)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1851)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1843));
        _1867 = (uint)((uint)((((int)((uint)((uint)((uint)(_1859)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1859)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1859)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1851));
        _1875 = (uint)((uint)((((int)((uint)((uint)((uint)(_1867)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1867)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1867)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1859));
        _1883 = (uint)((uint)((((int)((uint)((uint)((uint)(_1875)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1875)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1875)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1867));
        _1891 = (uint)((uint)((((int)((uint)((uint)((uint)(_1883)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1883)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1883)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1875));
        _1899 = (uint)((uint)((((int)((uint)((uint)((uint)(_1891)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1891)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1891)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1883));
        _1907 = (uint)((uint)((((int)((uint)((uint)((uint)(_1899)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1899)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1899)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1891));
        _1915 = (uint)((uint)((((int)((uint)((uint)((uint)(_1907)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1907)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1907)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1899));
        if ((_1907 & 16777215) == 0) {
          _1928 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1915)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1915)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1915)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1907))));
        } else {
          _1928 = _1907;
        }
        _1934 = (((float)((uint)((uint)(((int)((uint)((uint)(_1928)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f);
      }
      if ((_81 == 15) && (!(_1622 || ((_81 != 15) && ((uint)((int)(_81) + (int)(-12)) < (uint)7))))) {
        // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
        // Description: The contact ray's first sample is offset by a per-pixel random value scaled by this
        //              factor, so neighbouring pixels start at different distances and the march dithers
        //              instead of banding. On this depth-faded material branch vanilla scales the random by
        //              up to 10 units, which pushes the first sample past small nearby occluders and loses
        //              their contact darkening entirely. The lerp pulls the start scale toward 2 as the
        //              Contact Micro Shadows quality rises; at the Off value it returns the vanilla scale
        //              exactly.
        _1946 = ((lerp((10.0f - (saturate(_116 * 0.001f) * 9.0f)), 2.0f, CONTACT_SHADOW_START_BLEND)) * _1934);
        // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      } else {
        _1946 = _1934;
      }
      if (!_1769) {
        _1950 = saturate(_116 * 0.0625f) * 0.05f;
        _1955 = (_1950 * _104);
        _1956 = (_1950 * _105);
        _1957 = (_1950 * _106);
      } else {
        _1955 = 0.0f;
        _1956 = 0.0f;
        _1957 = 0.0f;
      }
      _1958 = _1955 + _153;
      _1959 = _1956 + _154;
      _1960 = _1957 + _155;
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Seeds the contact-shadow ray carriers with the dominant light direction and the
      //              world-space march origin the native contact path just computed. Runs on the main
      //              path of the native shadow-evaluation gate, so the carriers hold the native values
      //              on every path that can reach the micro detail helper call (which is gated on the
      //              same condition). This block only copies values and changes no native result.
      _rndxMicroDirX = _1640;
      _rndxMicroDirY = _1641;
      _rndxMicroDirZ = _1642;
      _rndxMicroWorldPosX = _1958;
      _rndxMicroWorldPosY = _1959;
      _rndxMicroWorldPosZ = _1960;
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _1972 = mad((_viewRelative[2].z), _1960, mad((_viewRelative[2].y), _1959, ((_viewRelative[2].x) * _1958))) + (_viewRelative[2].w);
      _1975 = mad((_viewRelative[2].z), _1735, mad((_viewRelative[2].y), _1731, ((_viewRelative[2].x) * _1727)));
      _1983 = select((((_1975 * _1756) + _1972) < _nearFarProj.x), ((_nearFarProj.x - _1972) / _1975), _1756);
      _2015 = mad((_viewProjRelative[2].z), _1960, mad((_viewProjRelative[2].y), _1959, ((_viewProjRelative[2].x) * _1958))) + (_viewProjRelative[2].w);
      _2019 = mad((_viewProjRelative[3].z), _1960, mad((_viewProjRelative[3].y), _1959, ((_viewProjRelative[3].x) * _1958))) + (_viewProjRelative[3].w);
      _2023 = (_1983 * _1727) + _1958;
      _2024 = (_1983 * _1731) + _1959;
      _2025 = (_1983 * _1735) + _1960;
      _2041 = mad((_viewProjRelative[3].z), _2025, mad((_viewProjRelative[3].y), _2024, ((_viewProjRelative[3].x) * _2023))) + (_viewProjRelative[3].w);
      _2042 = (mad((_viewProjRelative[0].z), _1960, mad((_viewProjRelative[0].y), _1959, ((_viewProjRelative[0].x) * _1958))) + (_viewProjRelative[0].w)) / _2019;
      _2043 = (mad((_viewProjRelative[1].z), _1960, mad((_viewProjRelative[1].y), _1959, ((_viewProjRelative[1].x) * _1958))) + (_viewProjRelative[1].w)) / _2019;
      _2044 = _2015 / _2019;
      _2048 = ((mad((_viewProjRelative[0].z), _2025, mad((_viewProjRelative[0].y), _2024, ((_viewProjRelative[0].x) * _2023))) + (_viewProjRelative[0].w)) / _2041) - _2042;
      _2049 = ((mad((_viewProjRelative[1].z), _2025, mad((_viewProjRelative[1].y), _2024, ((_viewProjRelative[1].x) * _2023))) + (_viewProjRelative[1].w)) / _2041) - _2043;
      _2052 = 1.0f / ((float)((uint)((uint)(_1736))));
      _2063 = max(_2052, (1.0f / min(1.0f, (max(((_bufferSizeAndInvSize.x * 0.5f) * abs(_2048)), ((_bufferSizeAndInvSize.y * 0.5f) * abs(_2049))) * _2052))));
      _2064 = _2063 * (((mad((_viewProjRelative[2].z), _2025, mad((_viewProjRelative[2].y), _2024, ((_viewProjRelative[2].x) * _2023))) + (_viewProjRelative[2].w)) / _2041) - _2044);
      _2083 = ((_1742 * 0.5f) * max(abs(_2064), (_2044 - ((mad((_proj[2].z), _116, 0.0f) + _2015) / (mad((_proj[3].z), _116, 0.0f) + _2019))))) * max(0.0625f, _2052);
      _2084 = _2063 * _2052;
      _2086 = (_2048 * 0.5f) * _2084;
      _2088 = (_2049 * -0.5f) * _2084;
      _2089 = _2064 * _2052;
      _2096 = max(_1946, (1.0f / max((abs(_2086) * _bufferSizeAndInvSize.x), (abs(_2088) * _bufferSizeAndInvSize.y))));
      _2103 = 0.5f / _bufferSizeAndInvSize.x;
      _2105 = (((_2042 * 0.5f) + 0.5f) + (_2096 * _2086));
      _2106 = ((0.5f - (_2043 * 0.5f)) + (_2096 * _2088));
      _2107 = ((_2096 * _2089) + _2044);
      _2108 = _1946;
      // [sem: expr_sat]
      _2109 = saturate(((_116 * 0.01f) * (1.0f - saturate(dot(float3(_104, _105, _106), float3((-0.0f - (_153 * _157)), (-0.0f - (_154 * _157)), (-0.0f - (_155 * _157))))))) + 0.01f);
      _2110 = 0;
      _2111 = 0;
      _2112 = 0.0f;
      _2113 = 0.0f;
      while(true) {
        // [sem: _3__36__0__0__g_depthStencil_load]
        _2122 = __3__36__0__0__g_depthStencil.Load(int3(((int)(min(max(_2105, _2103), (1.0f - _2103)) * _bufferSizeAndInvSize.x)), ((int)(_2106 * _bufferSizeAndInvSize.y)), 0));
        _2124 = (uint)((uint)(_2122.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2127 = ((float)((uint)((uint)(_2122.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2128 = _2124 & 127;
        _2129 = (_2110 == 0);
        _2130 = select(_2129, 1.0f, _2109);
        _2134 = _nearFarProj.x / max(1e-07f, _2127);
        _2137 = _2134 - (_nearFarProj.x / max(1e-07f, _2107));
        _2141 = (abs((_2107 + _2083) - _2127) < _2083);
        _2142 = (int)(uint)(_2141);
        if (_2141) {
          if ((_2128 == 7) || ((_2128 == 53) || (((_2124 & 126) == 66) || (((uint)((int)(_2128) + (int)(-5)) < (uint)2) || ((_2128 == 107) || ((_2128 == 26) || (((uint)((int)(_2128) + (int)(-27)) < (uint)2) || ((_2128 == 106) || (((_2124 & 125) == 105) || ((_2128 == 18) || ((uint)((int)(_2128) + (int)(-19)) < (uint)2))))))))))) {
            _2178 = true;
            _2185 = ((int)(uint)((int)((_2137 < 0.0f) && (_2137 > select(_2178, -0.08f, -1.0f)))));
          } else {
            if ((_2128 != 67) && ((uint)((int)(_2128) + (int)(-52)) < (uint)16)) {
              _2178 = (_2134 < 32.0f);
              _2185 = ((int)(uint)((int)((_2137 < 0.0f) && (_2137 > select(_2178, -0.08f, -1.0f)))));
            } else {
              _2185 = _2142;
            }
          }
        } else {
          _2185 = _2142;
        }
        if (!(_2185 == 0)) {
          if ((uint)_2128 > (uint)11) {
            if (!((uint)_2128 < (uint)16)) {
              if (!(_2128 == 17)) {
                if (!(_2128 == 16)) {
                  if (!((_2128 == 18) || ((_2128 == 107) || ((uint)((int)(_2128) + (int)(-19)) < (uint)2)))) {
                    if (!(_2128 == 66)) {
                      _2208 = 0.0f;
                    } else {
                      _2208 = 0.1f;
                    }
                  } else {
                    _2208 = 0.15f;
                  }
                } else {
                  _2208 = 0.1f;
                }
              } else {
                _2208 = 0.7f;
              }
            } else {
              _2208 = 0.9f;
            }
          } else {
            if (!(_2128 == 11)) {
              _2208 = 0.0f;
            } else {
              _2208 = 0.1f;
            }
          }
          _2210 = saturate(_2134 * 0.015625f);  // [sem: expr_sat]
          _2213 = (1.0f - _2210) + (_2210 * _2208);
          _2228 = _2128;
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
          if (MICRO_SHADOW_FLICKER_FIX != 0.f && !_2129) {
            float _rndxJitterPx = (length(_temporalAAJitter.xy - _temporalAAJitter.zw) > 0.0f) ? 1.0f : 0.0f;
            float _rndxStepPx = max(length(float2((_2109 * _2086) * _bufferSizeAndInvSize.x, (_2109 * _2088) * _bufferSizeAndInvSize.y)), 1.0f);
            float _rndxGradPerPx = abs(_2127 - _2112) / _rndxStepPx;
            float _rndxBand = _rndxGradPerPx * _rndxJitterPx;
            float _rndxMargin = _2083 - abs((_2107 + _2083) - _2127);
            _rndxEvidenceW = (_rndxBand > 0.0f) ? saturate(_rndxMargin / _rndxBand) : 1.0f;
          }
          float _rndxMicroFarAccum = (saturate(1.0f - ((_2213 * _2213) * _2208)) * (1.0f - _2113)) * saturate((-0.0f - _2137) / (_2108 * 0.0046548597f)) * _rndxEvidenceW;
          _2229 = saturate((_rndxMicroFarAccum * lerp(1.0f, 0.7f, CONTACT_SHADOW_BASE_TUNING)) + _2113);
          // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
        } else {
          _2228 = _2111;
          _2229 = _2113;  // [sem: expr_sat]
        }
        if ((_2128 != 0) && (_2229 > 0.95f)) {
          if (!_2129) {
            _2261 = (saturate((_2112 - _2127) / (_2112 - _2107)) - min(_2108, _2130));
          } else {
            _2261 = 0.0f;
          }
          _2270 = ((_2261 * _2086) + _2105);
          _2271 = ((_2261 * _2088) + _2106);
          _2272 = ((_2261 * _2089) + _2107);
          _2273 = _2127;
          _2274 = _2128;
        } else {
          if ((uint)_2110 < (uint)((int)(_1736) + (int)(-1))) {
            _2253 = ((_2130 * _2086) + _2105);
            _2254 = ((_2130 * _2088) + _2106);
            _2255 = ((_2130 * _2089) + _2107);
            _2256 = (_2130 + _2108);
            _2257 = _2127;
          } else {
            _2253 = _2105;
            _2254 = _2106;
            _2255 = _2107;
            _2256 = _2108;
            _2257 = _2112;
          }
          _2258 = (int)(_2110) + (int)(1);
          if ((uint)_2258 < (uint)_1736) {
            _2105 = _2253;
            _2106 = _2254;
            _2107 = _2255;
            _2108 = _2256;
            _2109 = _2130;  // [sem: expr_sat]
            _2110 = _2258;
            _2111 = _2228;
            _2112 = _2257;
            _2113 = _2229;
            continue;
          } else {
            _2270 = 0.0f;
            _2271 = 0.0f;
            _2272 = -1.0f;
            _2273 = 0.0f;
            _2274 = _2228;
          }
        }
        _2278 = (_2229 > 0.0f);
        if (_2272 > 0.0f) {
          if (_2278 || (((_2270 >= 0.0f) && (_2270 <= 1.0f)) && ((_2271 >= 0.0f) && (_2271 <= 1.0f)))) {
            _2292 = (_2270 * 2.0f) + -1.0f;
            _2293 = 1.0f - (_2271 * 2.0f);
            _2329 = mad((_invViewProjRelative[3].z), _2272, mad((_invViewProjRelative[3].y), _2293, ((_invViewProjRelative[3].x) * _2292))) + (_invViewProjRelative[3].w);
            if (!(_2274 == 2)) {
              if (_2274 == 3) {
                _2353 = 0.0f;
                _2355 = _2353;
              } else {
                if (_2274 == 21) {
                  if (!(_81 == 21)) {
                    _2353 = 0.0f;
                    _2355 = _2353;
                  } else {
                    _2355 = 20.0f;
                  }
                } else {
                  _2346 = (_2274 == 22);
                  if (!((_81 == 22) && _2346)) {
                    _2353 = select(_2346, 0.0f, 1.0f);
                    _2355 = _2353;
                  } else {
                    _2355 = 20.0f;
                  }
                }
              }
            } else {
              if (!(_81 == 2)) {
                _2353 = 0.0f;
                _2355 = _2353;
              } else {
                _2355 = 20.0f;
              }
            }
            if (_559 && (_2229 == 1.0f)) {
              // [sem: expr_sat]
              _2379 = saturate(((((_1756 * 0.9375f) - max(0.0f, dot(float3(_1727, _1731, _1735), float3((((mad((_invViewProjRelative[0].z), _2272, mad((_invViewProjRelative[0].y), _2293, ((_invViewProjRelative[0].x) * _2292))) + (_invViewProjRelative[0].w)) / _2329) - _1958), (((mad((_invViewProjRelative[1].z), _2272, mad((_invViewProjRelative[1].y), _2293, ((_invViewProjRelative[1].x) * _2292))) + (_invViewProjRelative[1].w)) / _2329) - _1959), (((mad((_invViewProjRelative[2].z), _2272, mad((_invViewProjRelative[2].y), _2293, ((_invViewProjRelative[2].x) * _2292))) + (_invViewProjRelative[2].w)) / _2329) - _1960))))) * ((_116 * 0.015625f) + 1.5f)) / _1756) * 0.9375f);
            } else {
              _2379 = _2229;  // [sem: expr_sat]
            }
            _2380 = _2379 * saturate(exp2(min(0.0f, (((_116 * 0.018666666f) + 0.13333334f) + (_2355 * ((_nearFarProj.x / max(1e-07f, _2273)) - (_nearFarProj.x / max(1e-07f, _2272)))))) * 1.442695f));
            _2381 = _2274 & -2;
            if (!(_2381 == 6)) {
              if ((((_81 == 33) && (_2274 == 33)) || (!(_81 == 33) && ((_81 == 54) && (_2274 == 54))))) {
                _2458 = (_2380 * 0.01f);
              } else {
                if (!((_2274 == 53) || (_2381 == 66)) || (((_2274 == 53) || (_2381 == 66)) && (!((_1620 == 66) || (_81 == 53))))) {
                  if (!_171) {
                    if ((uint)((int)((uint)((uint)(_2274)) + (uint)(-52))) < (uint)16) {
                      _2455 = saturate(_116 * 0.03125f);  // [sem: expr_sat]
                    } else {
                      _2455 = 1.0f;  // [sem: expr_sat]
                    }
                    _2458 = (_2455 * _2380);
                  } else {
                    _2458 = _2380;
                  }
                } else {
                  // [sem: _3__36__0__0__g_baseColor_load]
                  _2410 = __3__36__0__0__g_baseColor.Load(int3(((int)(_bufferSizeAndInvSize.x * _2270)), ((int)(_bufferSizeAndInvSize.y * _2271)), 0));
                  _2416 = ((float)((uint)((uint)(((uint)((uint)(_2410.x)) >> 8) & 255)))) * 0.003921569f;
                  _2419 = ((float)((uint)((uint)(_2410.x & 255)))) * 0.003921569f;
                  _2423 = ((float)((uint)((uint)(((uint)((uint)(_2410.y)) >> 8) & 255)))) * 0.003921569f;
                  _2424 = _2416 * _2416;
                  _2425 = _2419 * _2419;
                  _2426 = _2423 * _2423;
                  _2458 = (saturate(1.0f - (dot(float3((((_2424 * 0.61312f) + (_2425 * 0.33951f)) + (_2426 * 0.04737f)), (((_2424 * 0.0702f) + (_2425 * 0.91636f)) + (_2426 * 0.01345f)), (((_2424 * 0.02062f) + (_2425 * 0.10958f)) + (_2426 * 0.8698f))), float3(0.212671f, 0.71516f, 0.072169f)) * 0.875f)) * _2380);
                }
              }
            } else {
              _2458 = (_2380 * 0.01f);
            }
          } else {
            _2458 = 0.0f;
          }
        } else {
          if (_2278) {
            _2292 = (_2270 * 2.0f) + -1.0f;
            _2293 = 1.0f - (_2271 * 2.0f);
            _2329 = mad((_invViewProjRelative[3].z), _2272, mad((_invViewProjRelative[3].y), _2293, ((_invViewProjRelative[3].x) * _2292))) + (_invViewProjRelative[3].w);
            if (!(_2274 == 2)) {
              if (_2274 == 3) {
                _2353 = 0.0f;
                _2355 = _2353;
              } else {
                if (_2274 == 21) {
                  if (!(_81 == 21)) {
                    _2353 = 0.0f;
                    _2355 = _2353;
                  } else {
                    _2355 = 20.0f;
                  }
                } else {
                  _2346 = (_2274 == 22);
                  if (!((_81 == 22) && _2346)) {
                    _2353 = select(_2346, 0.0f, 1.0f);
                    _2355 = _2353;
                  } else {
                    _2355 = 20.0f;
                  }
                }
              }
            } else {
              if (!(_81 == 2)) {
                _2353 = 0.0f;
                _2355 = _2353;
              } else {
                _2355 = 20.0f;
              }
            }
            if (_559 && (_2229 == 1.0f)) {
              // [sem: expr_sat]
              _2379 = saturate(((((_1756 * 0.9375f) - max(0.0f, dot(float3(_1727, _1731, _1735), float3((((mad((_invViewProjRelative[0].z), _2272, mad((_invViewProjRelative[0].y), _2293, ((_invViewProjRelative[0].x) * _2292))) + (_invViewProjRelative[0].w)) / _2329) - _1958), (((mad((_invViewProjRelative[1].z), _2272, mad((_invViewProjRelative[1].y), _2293, ((_invViewProjRelative[1].x) * _2292))) + (_invViewProjRelative[1].w)) / _2329) - _1959), (((mad((_invViewProjRelative[2].z), _2272, mad((_invViewProjRelative[2].y), _2293, ((_invViewProjRelative[2].x) * _2292))) + (_invViewProjRelative[2].w)) / _2329) - _1960))))) * ((_116 * 0.015625f) + 1.5f)) / _1756) * 0.9375f);
            } else {
              _2379 = _2229;  // [sem: expr_sat]
            }
            _2380 = _2379 * saturate(exp2(min(0.0f, (((_116 * 0.018666666f) + 0.13333334f) + (_2355 * ((_nearFarProj.x / max(1e-07f, _2273)) - (_nearFarProj.x / max(1e-07f, _2272)))))) * 1.442695f));
            _2381 = _2274 & -2;
            if (!(_2381 == 6)) {
              if ((((_81 == 33) && (_2274 == 33)) || (!(_81 == 33) && ((_81 == 54) && (_2274 == 54))))) {
                _2458 = (_2380 * 0.01f);
              } else {
                if (!((_2274 == 53) || (_2381 == 66)) || (((_2274 == 53) || (_2381 == 66)) && (!((_1620 == 66) || (_81 == 53))))) {
                  if (!_171) {
                    if ((uint)((int)((uint)((uint)(_2274)) + (uint)(-52))) < (uint)16) {
                      _2455 = saturate(_116 * 0.03125f);  // [sem: expr_sat]
                    } else {
                      _2455 = 1.0f;  // [sem: expr_sat]
                    }
                    _2458 = (_2455 * _2380);
                  } else {
                    _2458 = _2380;
                  }
                } else {
                  // [sem: _3__36__0__0__g_baseColor_load]
                  _2410 = __3__36__0__0__g_baseColor.Load(int3(((int)(_bufferSizeAndInvSize.x * _2270)), ((int)(_bufferSizeAndInvSize.y * _2271)), 0));
                  _2416 = ((float)((uint)((uint)(((uint)((uint)(_2410.x)) >> 8) & 255)))) * 0.003921569f;
                  _2419 = ((float)((uint)((uint)(_2410.x & 255)))) * 0.003921569f;
                  _2423 = ((float)((uint)((uint)(((uint)((uint)(_2410.y)) >> 8) & 255)))) * 0.003921569f;
                  _2424 = _2416 * _2416;
                  _2425 = _2419 * _2419;
                  _2426 = _2423 * _2423;
                  _2458 = (saturate(1.0f - (dot(float3((((_2424 * 0.61312f) + (_2425 * 0.33951f)) + (_2426 * 0.04737f)), (((_2424 * 0.0702f) + (_2425 * 0.91636f)) + (_2426 * 0.01345f)), (((_2424 * 0.02062f) + (_2425 * 0.10958f)) + (_2426 * 0.8698f))), float3(0.212671f, 0.71516f, 0.072169f)) * 0.875f)) * _2380);
                }
              }
            } else {
              _2458 = (_2380 * 0.01f);
            }
          } else {
            _2458 = 0.0f;
          }
        }
        _2462 = saturate(1.0f - _2458);  // [sem: expr_sat]
        break;
      }
    } else {
      _2462 = 1.0f;  // [sem: expr_sat]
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
      _2462 = ApplyContactMicroDetailShadow(
          _2462,
          float2(_61, _62),
          _116,
          _81,
          float3(_rndxMicroDirX, _rndxMicroDirY, _rndxMicroDirZ),
          float3(_rndxMicroWorldPosX, _rndxMicroWorldPosY, _rndxMicroWorldPosZ),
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
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f && _2462 < 1.0f) {
        float2 _rndxMicroScreenUV = float2((_61 + 0.5f) * _bufferSizeAndInvSize.z,
                                           (_62 + 0.5f) * _bufferSizeAndInvSize.w);
        float2 _rndxMicroEdgeDist = min(_rndxMicroScreenUV, 1.0f - _rndxMicroScreenUV);
        float _rndxMicroEdgeFade = saturate(min(_rndxMicroEdgeDist.x, _rndxMicroEdgeDist.y) * 10.0f);
        _2462 = lerp(lerp(1.0f, _2462, 0.5f), _2462, _rndxMicroEdgeFade);
      }
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
    _2463 = min(_1610, _2462);
    _2477 = float(half(_2463 * float(_1264)));
    _2478 = float(half(_2463 * float(_1265)));
    _2479 = float(half(_2463 * float(_1266)));
    _2480 = saturate((1.0f - _555) + (exp2(log2(saturate(_1597)) * 0.45454544f) * _555));  // [sem: expr_sat]
  }
  __3__38__0__1__g_shadowColorResultUAV[int2(_59, _60)] = float4((half)(half(_2477)), (half)(half(_2478)), (half)(half(_2479)), (half)(half(_2480)));
}
