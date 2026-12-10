// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared RenoDX option macros required by Contact Micro Shadows; this declaration changes no native output by itself.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture3D<float2> __3__36__0__0__g_FASTNoise3D : register(t231, space36);

Texture2D<float4> __3__36__0__0__g_terrainShadowDepth : register(t47, space36);

Texture2DArray<float4> __3__36__0__0__g_dynamicShadowDepthArray : register(t247, space36);

Texture2DArray<half4> __3__36__0__0__g_dynamicShadowColorArray : register(t249, space36);

Texture2DArray<float4> __3__36__0__0__g_shadowDepthArray : register(t250, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t25, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t63, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t64, space36);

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
  int4 _31;
  int _32;
  int _33;
  int _34;
  int _35;
  int _41;
  int _45;
  uint _57;
  uint _58;
  float _59;
  float _60;
  float _64;
  float _65;
  float _68;
  float _71;
  uint _73;
  int _75;
  float _78;
  int _79;
  uint _81;
  float _97;
  float _98;
  float _99;
  float _101;
  float _102;
  float _103;
  float _104;
  bool _106;
  int _374;
  float _553;
  float _566;
  float _567;
  float _568;
  float _642;
  int _643;
  float _644;
  float _708;
  int _709;
  int _710;
  float _711;
  float _773;
  int _774;
  int _775;
  float _824;
  int _825;
  int _826;
  float _1632;
  float _1633;
  half _1634;
  half _1635;
  half _1636;
  float _1688;
  float _1689;
  float _1690;
  float _1790;
  float _1806;
  int _1978;
  float _1984;
  float _1996;
  float _2005;
  float _2006;
  float _2007;
  float _2155;
  float _2156;
  float _2157;
  float _2158;
  float _2159;
  int _2160;
  int _2161;
  float _2162;
  float _2163;
  bool _2230;
  int _2237;
  float _2262;
  int _2282;
  float _2283;
  float _2307;
  float _2308;
  float _2309;
  float _2310;
  float _2311;
  float _2315;
  float _2324;
  float _2325;
  float _2326;
  float _2327;
  int _2328;
  float _2409;
  float _2411;
  float _2435;
  float _2511;
  float _2514;
  float _2518;
  float _2536;
  float _2537;
  float _2538;
  float _2539;
  float _109;
  float _112;
  float _113;
  float _114;
  float _116;
  float _117;
  float _118;
  float _119;
  float _121;
  float _122;
  float _123;
  float _124;
  float _126;
  float _127;
  float _128;
  float _129;
  float _131;
  float _132;
  float _133;
  float _134;
  float _150;
  float _151;
  float _152;
  float _153;
  float _155;
  int _166;
  int _168;
  bool _169;
  float _171;
  float _172;
  float _173;
  float _175;
  float _176;
  float _177;
  float _179;
  float _180;
  float _181;
  float _183;
  float _184;
  float _185;
  float _189;
  float _193;
  float _197;
  float _208;
  float _219;
  float _220;
  float _225;
  float _230;
  uint _241;
  uint _249;
  uint _257;
  uint _265;
  uint _273;
  uint _281;
  uint _289;
  uint _297;
  uint _305;
  uint _313;
  uint _321;
  uint _329;
  uint _337;
  uint _345;
  uint _353;
  uint _361;
  uint _379;
  float _386;
  float _392;
  float _393;
  float _395;
  float _398;
  float _399;
  float _402;
  float _404;
  float _406;
  float _407;
  float _412;
  float4 _416;
  float _421;
  float _426;
  float _428;
  float _435;
  float _441;
  float _442;
  float _445;
  float _446;
  float _451;
  float4 _453;
  float _462;
  float _464;
  float _471;
  float _478;
  float _479;
  float _482;
  float _483;
  float _488;
  float4 _490;
  float _499;
  float _501;
  float _508;
  float _515;
  float _516;
  float _519;
  float _520;
  float _525;
  float4 _527;
  float _536;
  float _538;
  float _545;
  float _556;
  bool _557;
  float _570;
  float _576;
  float _578;
  float _579;
  float _580;
  float _582;
  float _583;
  float _584;
  float _586;
  float _587;
  float _588;
  float _590;
  float _591;
  float _592;
  float _596;
  float _600;
  float _604;
  float _605;
  float _606;
  float _631;
  float _632;
  float _638;
  float _646;
  float _647;
  float _648;
  float _650;
  float _651;
  float _652;
  float _654;
  float _655;
  float _656;
  float _658;
  float _659;
  float _660;
  float _664;
  float _668;
  float _672;
  float _697;
  float _698;
  float _704;
  bool _712;
  float _715;
  float _717;
  float _718;
  float _719;
  float _720;
  float _721;
  float _722;
  float _724;
  float _725;
  float _726;
  float _727;
  float _728;
  float _729;
  float _731;
  float _732;
  float _733;
  float _735;
  float _736;
  float _737;
  float _739;
  float _740;
  float _741;
  float _743;
  float _744;
  float _745;
  float _749;
  float _753;
  float _757;
  float _758;
  float _759;
  float _777;
  float _778;
  float _779;
  float _780;
  float _781;
  float _782;
  float _784;
  float _785;
  float _786;
  float _788;
  float _789;
  float _790;
  float _792;
  float _793;
  float _794;
  float _796;
  float _797;
  float _798;
  float _802;
  float _806;
  float _810;
  float _827;
  float _828;
  float _833;
  float _837;
  float _838;
  float _839;
  float _840;
  float _841;
  float _843;
  float _846;
  float _847;
  float _848;
  uint _849;
  uint _850;
  int _852;
  float2 _861;
  float _864;
  float _866;
  float _870;
  float _871;
  float _877;
  half4 _883;
  uint _888;
  int _890;
  float2 _899;
  float _906;
  float _907;
  half4 _916;
  uint _923;
  int _925;
  float2 _934;
  float _941;
  float _942;
  half4 _951;
  uint _958;
  int _960;
  float2 _969;
  float _976;
  float _977;
  half4 _986;
  uint _993;
  int _995;
  float2 _1004;
  float _1011;
  float _1012;
  half4 _1021;
  uint _1028;
  int _1030;
  float2 _1039;
  float _1046;
  float _1047;
  half4 _1056;
  uint _1063;
  int _1065;
  float2 _1074;
  float _1081;
  float _1082;
  half4 _1091;
  uint _1098;
  int _1100;
  float2 _1109;
  float _1116;
  float _1117;
  half4 _1126;
  uint _1133;
  int _1135;
  float2 _1144;
  float _1151;
  float _1152;
  half4 _1161;
  uint _1168;
  int _1170;
  float2 _1179;
  float _1186;
  float _1187;
  half4 _1196;
  uint _1203;
  int _1205;
  float2 _1214;
  float _1221;
  float _1222;
  half4 _1231;
  uint _1238;
  int _1240;
  float2 _1249;
  float _1256;
  float _1257;
  half4 _1266;
  uint _1273;
  int _1275;
  float2 _1284;
  float _1291;
  float _1292;
  half4 _1301;
  uint _1308;
  int _1310;
  float2 _1319;
  float _1326;
  float _1327;
  half4 _1336;
  uint _1343;
  int _1345;
  float2 _1354;
  float _1361;
  float _1362;
  half4 _1371;
  uint _1378;
  int _1380;
  float2 _1389;
  float _1396;
  float _1397;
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
  float _1497;
  float _1498;
  uint _1499;
  uint _1500;
  int _1502;
  float2 _1511;
  float _1514;
  float _1516;
  float _1520;
  float _1521;
  float _1527;
  uint _1533;
  int _1535;
  float2 _1544;
  float _1551;
  float _1552;
  uint _1564;
  int _1566;
  float2 _1575;
  float _1582;
  float _1583;
  uint _1595;
  int _1597;
  float2 _1606;
  float _1613;
  float _1614;
  float _1625;
  float _1626;
  bool _1637;
  float _1639;
  float _1643;
  float _1655;
  float _1658;
  int _1668;
  bool _1669;
  bool _1670;
  bool _1671;
  float _1672;
  float _1675;
  float _1679;
  float _1682;
  float _1683;
  float _1685;
  float _1686;
  int _1691;
  int _1695;
  uint _1701;
  int _1706;
  int _1711;
  int _1713;
  float _1714;
  float _1725;
  float _1726;
  float _1731;
  float _1746;
  float _1747;
  float _1751;
  float _1754;
  float _1757;
  float _1758;
  float _1760;
  float _1763;
  float _1764;
  float _1765;
  float _1766;
  float _1775;
  float _1779;
  float _1783;
  int _1784;
  float _1796;
  float _1818;
  bool _1819;
  float _1823;
  float _1834;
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
  uint _1925;
  uint _1933;
  uint _1941;
  uint _1949;
  uint _1957;
  uint _1965;
  float _2000;
  float _2008;
  float _2009;
  float _2010;
  float _2012;
  float _2014;
  float _2016;
  float _2018;
  float _2022;
  float _2025;
  float _2029;
  float _2033;
  float _2035;
  float _2036;
  float _2037;
  float _2038;
  float _2040;
  float _2041;
  float _2042;
  float _2043;
  float _2045;
  float _2046;
  float _2047;
  float _2048;
  float _2050;
  float _2051;
  float _2052;
  float _2053;
  float _2065;
  float _2069;
  float _2073;
  float _2074;
  float _2075;
  float _2091;
  float _2092;
  float _2093;
  float _2094;
  float _2098;
  float _2099;
  float _2102;
  float _2113;
  float _2114;
  float _2120;
  float _2121;
  float _2133;
  float _2134;
  float _2136;
  float _2138;
  float _2139;
  float _2146;
  float _2153;
  uint _2172;
  int _2174;
  float _2177;
  int _2178;
  bool _2179;
  float _2180;
  float _2182;
  float _2184;
  float _2187;
  bool _2191;
  int _2192;
  float _2264;
  float _2267;
  int _2312;
  bool _2332;
  float _2346;
  float _2347;
  float _2349;
  float _2350;
  float _2351;
  float _2352;
  float _2354;
  float _2355;
  float _2356;
  float _2357;
  float _2359;
  float _2360;
  float _2361;
  float _2362;
  float _2364;
  float _2365;
  float _2366;
  float _2367;
  float _2383;
  bool _2400;
  float _2436;
  int _2437;
  float _2459;
  float _2460;
  uint4 _2466;
  float _2472;
  float _2475;
  float _2479;
  float _2480;
  float _2481;
  float _2482;
  float _2519;
  int __loop_jump_target = -1;
  int _17[4];
  float _25[2];
  float _26[2];
  float _27[2];
  _31 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _32 = _31.x;
  _33 = _31.y;
  _34 = _31.z;
  _35 = _31.w;
  _17[0] = _32;
  _17[1] = _33;
  _17[2] = _34;
  _17[3] = _35;
  _41 = _17[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _45 = select((((int)(SV_GroupID.x) & 16) == 0), _41, ((uint)((uint)(_41)) >> 16));
  _57 = (uint)((uint)((int)((int)(((int)((uint)((uint)(_45)) << 2)) & 1020) | (int)((int)(SV_GroupID.x) & 3)) << 3)) + (uint)(SV_GroupThreadID.x);
  _58 = (uint)((uint)((int)((int)(((uint)((uint)(_45)) >> 6) & 1020) | (int)(((uint)(SV_GroupID.x) >> 2) & 3)) << 3)) + (uint)(SV_GroupThreadID.y);
  _59 = (float)((uint)((uint)(_57)));
  _60 = (float)((uint)((uint)(_58)));
  _64 = _bufferSizeAndInvSize.z;
  _65 = _bufferSizeAndInvSize.w;
  _68 = ((_64 * 2.0f) * (_59 + 0.5f)) + -1.0f;
  _71 = 1.0f - ((_65 * 2.0f) * (_60 + 0.5f));
  _73 = __3__36__0__0__g_depthStencil.Load(int3(_57, _58, 0));  // [sem: _3__36__0__0__g_depthStencil_load]
  _75 = (uint)((uint)(_73.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _78 = ((float)((uint)((uint)(_73.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _79 = _75 & 127;
  _81 = __3__36__0__0__g_sceneNormal.Load(int3(_57, _58, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
  _97 = min(1.0f, ((((float)((uint)((uint)(_81.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _98 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_81.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _99 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_81.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _101 = rsqrt(dot(float3(_97, _98, _99), float3(_97, _98, _99)));  // [sem: invLength]
  _102 = _101 * _97;
  _103 = _101 * _98;
  _104 = _101 * _99;
  _106 = (_78 == 1.0f);
  if (or((_78 < 1e-07f), _106)) {
    _109 = select(_106, 0.0f, 1.0f);
    _2536 = _109;
    _2537 = _109;
    _2538 = _109;
    _2539 = _109;  // [sem: expr_sat]
  } else {
    _112 = _nearFarProj.x;
    _113 = max(1e-07f, _78);
    _114 = _112 / _113;
    _116 = _invViewProjRelative[0].x;
    _117 = _invViewProjRelative[1].x;
    _118 = _invViewProjRelative[2].x;
    _119 = _invViewProjRelative[3].x;
    _121 = _invViewProjRelative[0].y;
    _122 = _invViewProjRelative[1].y;
    _123 = _invViewProjRelative[2].y;
    _124 = _invViewProjRelative[3].y;
    _126 = _invViewProjRelative[0].z;
    _127 = _invViewProjRelative[1].z;
    _128 = _invViewProjRelative[2].z;
    _129 = _invViewProjRelative[3].z;
    _131 = _invViewProjRelative[0].w;
    _132 = _invViewProjRelative[1].w;
    _133 = _invViewProjRelative[2].w;
    _134 = _invViewProjRelative[3].w;
    _150 = mad(_129, _113, mad(_124, _71, (_119 * _68))) + _134;
    _151 = (mad(_126, _113, mad(_121, _71, (_116 * _68))) + _131) / _150;
    _152 = (mad(_127, _113, mad(_122, _71, (_117 * _68))) + _132) / _150;
    _153 = (mad(_128, _113, mad(_123, _71, (_118 * _68))) + _133) / _150;
    _155 = rsqrt(dot(float3(_151, _152, _153), float3(_151, _152, _153)));  // [sem: invLength]
    _25[0] = 0.0f;
    _26[0] = 0.0f;
    _27[0] = 0.0f;
    _25[1] = 0.0f;
    _26[1] = 0.0f;
    _27[1] = 0.0f;
    _166 = _frameNumber.x;
    _168 = (int)(_79) + (int)(-51);
    _169 = ((uint)_168 < (uint)17);
    _171 = _terrainShadowProjRelativeTexScale[0].x;
    _172 = _terrainShadowProjRelativeTexScale[1].x;
    _173 = _terrainShadowProjRelativeTexScale[2].x;
    _175 = _terrainShadowProjRelativeTexScale[0].y;
    _176 = _terrainShadowProjRelativeTexScale[1].y;
    _177 = _terrainShadowProjRelativeTexScale[2].y;
    _179 = _terrainShadowProjRelativeTexScale[0].z;
    _180 = _terrainShadowProjRelativeTexScale[1].z;
    _181 = _terrainShadowProjRelativeTexScale[2].z;
    _183 = _terrainShadowProjRelativeTexScale[0].w;
    _184 = _terrainShadowProjRelativeTexScale[1].w;
    _185 = _terrainShadowProjRelativeTexScale[2].w;
    _189 = mad(_179, _153, mad(_175, _152, (_171 * _151))) + _183;
    _193 = mad(_180, _153, mad(_176, _152, (_172 * _151))) + _184;
    _197 = mad(_181, _153, mad(_177, _152, (_173 * _151))) + _185;
    if (saturate(_189) == _189) {
      if (and((_197 >= 0.0001f), and((_197 <= 1.0f), (saturate(_193) == _193)))) {
        _208 = (float)((uint)((uint)(_166)));
        _219 = (frac(((_208 * 92.0f) + _59) * 0.0078125f) * 128.0f) + -64.34062f;
        _220 = (frac(((_208 * 71.0f) + _60) * 0.0078125f) * 128.0f) + -72.46562f;
        _225 = frac(dot(float3((_219 * _219), (_220 * _220), (_220 * _219)), float3(20.390625f, 60.703125f, 2.4281209f)));
        _230 = _bufferSizeAndInvSize.x;
        _241 = (uint)((uint)((((int)((uint)((uint)((uint)(_166)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_166)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_166)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_60 * _230) + _59));
        _249 = (uint)((uint)((((int)((uint)((uint)((uint)(_241)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_241)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_241)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_166));
        _257 = (uint)((uint)((((int)((uint)((uint)((uint)(_249)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_249)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_249)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_241));
        _265 = (uint)((uint)((((int)((uint)((uint)((uint)(_257)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_257)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_257)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_249));
        _273 = (uint)((uint)((((int)((uint)((uint)((uint)(_265)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_265)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_265)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_257));
        _281 = (uint)((uint)((((int)((uint)((uint)((uint)(_273)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_273)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_273)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_265));
        _289 = (uint)((uint)((((int)((uint)((uint)((uint)(_281)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_281)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_281)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_273));
        _297 = (uint)((uint)((((int)((uint)((uint)((uint)(_289)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_289)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_289)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_281));
        _305 = (uint)((uint)((((int)((uint)((uint)((uint)(_297)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_297)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_297)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_289));
        _313 = (uint)((uint)((((int)((uint)((uint)((uint)(_305)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_305)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_305)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_297));
        _321 = (uint)((uint)((((int)((uint)((uint)((uint)(_313)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_313)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_313)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_305));
        _329 = (uint)((uint)((((int)((uint)((uint)((uint)(_321)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_321)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_321)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_313));
        _337 = (uint)((uint)((((int)((uint)((uint)((uint)(_329)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_329)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_329)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_321));
        _345 = (uint)((uint)((((int)((uint)((uint)((uint)(_337)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_337)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_337)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_329));
        _353 = (uint)((uint)((((int)((uint)((uint)((uint)(_345)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_345)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_345)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_337));
        _361 = (uint)((uint)((((int)((uint)((uint)((uint)(_353)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_353)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_353)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_345));
        if ((_353 & 16777215) == 0) {
          _374 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_361)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_361)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_361)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_353))));
        } else {
          _374 = _353;
        }
        _379 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_374)) * (uint)(48271))) & 16777215)))) * 3.8146377e-06f);
        _386 = frac((((float)((uint)((uint)(_379)))) * 0.015625f) + (((float)((uint)((uint)(((int)((uint)(_225 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f));
        _392 = (_386 * 2.0f) + -1.0f;
        _393 = (((float)((uint)((uint)(reversebits(_379) ^ ((int)((uint)(_225 * 2.8747837e+08f))))))) * 4.656613e-10f) + -1.0f;
        _395 = rsqrt(dot(float2(_392, _393), float2(_392, _393)));  // [sem: invLength]
        _398 = _jitterOffset[0].x;
        _399 = _jitterOffset[0].y;
        _402 = ((_386 * 0.0009765625f) + -0.00048828125f) * _395;
        _404 = (_393 * _395) * 0.00048828125f;
        _406 = (_402 * _398) + _189;
        _407 = (_404 * _399) + _193;
        _412 = frac((_406 * 1024.0f) + -0.5f);
        _416 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_406, _407));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _421 = _197 + -0.005f;
        _426 = select((_416.w > _421), 1.0f, 0.0f);
        _428 = select((_416.x > _421), 1.0f, 0.0f);
        _435 = ((select((_416.z > _421), 1.0f, 0.0f) - _426) * _412) + _426;
        _441 = _jitterOffset[1].x;
        _442 = _jitterOffset[1].y;
        _445 = (_441 * _402) + _189;
        _446 = (_442 * _404) + _193;
        _451 = frac((_445 * 1024.0f) + -0.5f);
        _453 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_445, _446));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _462 = select((_453.w > _421), 1.0f, 0.0f);
        _464 = select((_453.x > _421), 1.0f, 0.0f);
        _471 = ((select((_453.z > _421), 1.0f, 0.0f) - _462) * _451) + _462;
        _478 = _jitterOffset[2].x;
        _479 = _jitterOffset[2].y;
        _482 = (_478 * _402) + _189;
        _483 = (_479 * _404) + _193;
        _488 = frac((_482 * 1024.0f) + -0.5f);
        _490 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_482, _483));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _499 = select((_490.w > _421), 1.0f, 0.0f);
        _501 = select((_490.x > _421), 1.0f, 0.0f);
        _508 = ((select((_490.z > _421), 1.0f, 0.0f) - _499) * _488) + _499;
        _515 = _jitterOffset[3].x;
        _516 = _jitterOffset[3].y;
        _519 = (_515 * _402) + _189;
        _520 = (_516 * _404) + _193;
        _525 = frac((_519 * 1024.0f) + -0.5f);
        _527 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_519, _520));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _536 = select((_527.w > _421), 1.0f, 0.0f);
        _538 = select((_527.x > _421), 1.0f, 0.0f);
        _545 = ((select((_527.z > _421), 1.0f, 0.0f) - _536) * _525) + _536;
        _553 = ((((saturate((((((select((_453.y > _421), 1.0f, 0.0f) - _464) * _451) + _464) - _471) * frac((_446 * 1024.0f) + -0.5f)) + _471) + saturate((((((select((_416.y > _421), 1.0f, 0.0f) - _428) * _412) + _428) - _435) * frac((_407 * 1024.0f) + -0.5f)) + _435)) + saturate((((((select((_490.y > _421), 1.0f, 0.0f) - _501) * _488) + _501) - _508) * frac((_483 * 1024.0f) + -0.5f)) + _508)) + saturate((((((select((_527.y > _421), 1.0f, 0.0f) - _538) * _525) + _538) - _545) * frac((_520 * 1024.0f) + -0.5f)) + _545)) * 0.25f);
      } else {
        _553 = 1.0f;
      }
    } else {
      _553 = 1.0f;
    }
    _556 = min(max((_114 * 0.002f), 0.005f), 0.5f);
    _557 = ((uint)_168 > (uint)16);
    if (_557) {
      _566 = ((_556 * _102) + _151);
      _567 = ((_556 * _103) + _152);
      _568 = ((_556 * _104) + _153);
    } else {
      _566 = _151;
      _567 = _152;
      _568 = _153;
    }
    _570 = _dynmaicShadowSizeAndInvSize.y;
    _576 = sqrt(((_152 * _152) + (_151 * _151)) + (_153 * _153));
    _578 = _dynamicShadowProjRelativeTexScale[1][0].x;
    _579 = _dynamicShadowProjRelativeTexScale[1][1].x;
    _580 = _dynamicShadowProjRelativeTexScale[1][2].x;
    _582 = _dynamicShadowProjRelativeTexScale[1][0].y;
    _583 = _dynamicShadowProjRelativeTexScale[1][1].y;
    _584 = _dynamicShadowProjRelativeTexScale[1][2].y;
    _586 = _dynamicShadowProjRelativeTexScale[1][0].z;
    _587 = _dynamicShadowProjRelativeTexScale[1][1].z;
    _588 = _dynamicShadowProjRelativeTexScale[1][2].z;
    _590 = _dynamicShadowProjRelativeTexScale[1][0].w;
    _591 = _dynamicShadowProjRelativeTexScale[1][1].w;
    _592 = _dynamicShadowProjRelativeTexScale[1][2].w;
    _596 = mad(_586, _568, mad(_582, _567, (_578 * _566))) + _590;
    _600 = mad(_587, _568, mad(_583, _567, (_579 * _566))) + _591;
    _604 = mad(_588, _568, mad(_584, _567, (_580 * _566))) + _592;
    _605 = 4.0f / _570;
    _606 = 1.0f - _605;
    if (!or(or((!(_596 <= _606)), (!(_596 >= _605))), (!(_600 <= _606)))) {
      if (and((_576 < 128.0f), and((_604 >= -1.0f), and((_604 <= 1.0f), (_600 >= _605))))) {
        _631 = max(0.0f, ((abs((_596 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _632 = max(0.0f, ((abs((_600 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _25[1] = _596;
        _26[1] = _600;
        _27[1] = _604;
        _638 = _terrainNormalParams.y;
        _642 = select((_638 > 0.0f), 2e-05f, 8e-05f);
        _643 = 1;
        _644 = sqrt((_632 * _632) + (_631 * _631));
      } else {
        _642 = 0.0f;
        _643 = 0;
        _644 = 0.0f;
      }
    } else {
      _642 = 0.0f;
      _643 = 0;
      _644 = 0.0f;
    }
    _646 = _dynamicShadowProjRelativeTexScale[0][0].x;
    _647 = _dynamicShadowProjRelativeTexScale[0][1].x;
    _648 = _dynamicShadowProjRelativeTexScale[0][2].x;
    _650 = _dynamicShadowProjRelativeTexScale[0][0].y;
    _651 = _dynamicShadowProjRelativeTexScale[0][1].y;
    _652 = _dynamicShadowProjRelativeTexScale[0][2].y;
    _654 = _dynamicShadowProjRelativeTexScale[0][0].z;
    _655 = _dynamicShadowProjRelativeTexScale[0][1].z;
    _656 = _dynamicShadowProjRelativeTexScale[0][2].z;
    _658 = _dynamicShadowProjRelativeTexScale[0][0].w;
    _659 = _dynamicShadowProjRelativeTexScale[0][1].w;
    _660 = _dynamicShadowProjRelativeTexScale[0][2].w;
    _664 = mad(_654, _568, mad(_650, _567, (_646 * _566))) + _658;
    _668 = mad(_655, _568, mad(_651, _567, (_647 * _566))) + _659;
    _672 = mad(_656, _568, mad(_652, _567, (_648 * _566))) + _660;
    if (!or(or((!(_664 >= _605)), (!(_664 <= _606))), (!(_668 <= _606)))) {
      if (and((_576 < 128.0f), and((_672 >= -1.0f), and((_668 >= _605), (_672 <= 1.0f))))) {
        _697 = max(0.0f, ((abs((_664 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _698 = max(0.0f, ((abs((_668 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _25[0] = _664;
        _26[0] = _668;
        _27[0] = _672;
        _704 = _terrainNormalParams.y;
        _708 = select((_704 > 0.0f), 5e-06f, 2e-05f);
        _709 = 1;
        _710 = 0;
        _711 = sqrt((_698 * _698) + (_697 * _697));
      } else {
        _708 = _642;
        _709 = _643;
        _710 = _643;
        _711 = _644;
      }
    } else {
      _708 = _642;
      _709 = _643;
      _710 = _643;
      _711 = _644;
    }
    _712 = (_709 == 0);
    [branch]
    if (_712) {
      _715 = _shadowSizeAndInvSize.y;
      _717 = _viewPos.x;
      _718 = _viewPos.y;
      _719 = _viewPos.z;
      _720 = _717 + _566;
      _721 = _718 + _567;
      _722 = _719 + _568;
      _724 = _staticShadowPosition[1].x;
      _725 = _staticShadowPosition[1].y;
      _726 = _staticShadowPosition[1].z;
      _727 = _720 - _724;
      _728 = _721 - _725;
      _729 = _722 - _726;
      _731 = _shadowProjRelativeTexScale[1][0].x;
      _732 = _shadowProjRelativeTexScale[1][1].x;
      _733 = _shadowProjRelativeTexScale[1][2].x;
      _735 = _shadowProjRelativeTexScale[1][0].y;
      _736 = _shadowProjRelativeTexScale[1][1].y;
      _737 = _shadowProjRelativeTexScale[1][2].y;
      _739 = _shadowProjRelativeTexScale[1][0].z;
      _740 = _shadowProjRelativeTexScale[1][1].z;
      _741 = _shadowProjRelativeTexScale[1][2].z;
      _743 = _shadowProjRelativeTexScale[1][0].w;
      _744 = _shadowProjRelativeTexScale[1][1].w;
      _745 = _shadowProjRelativeTexScale[1][2].w;
      _749 = mad(_739, _729, mad(_735, _728, (_731 * _727))) + _743;
      _753 = mad(_740, _729, mad(_736, _728, (_732 * _727))) + _744;
      _757 = mad(_741, _729, mad(_737, _728, (_733 * _727))) + _745;
      _758 = 2.0f / _715;
      _759 = 1.0f - _758;
      if (!or(or((!(_749 <= _759)), (!(_749 >= _758))), (!(_753 <= _759)))) {
        if (and((_757 >= 0.0001f), and((_757 <= 1.0f), (_753 >= _758)))) {
          _25[1] = _749;
          _26[1] = _753;
          _27[1] = _757;
          _773 = 0.0002f;
          _774 = 1;
          _775 = 1;
        } else {
          _773 = _708;
          _774 = 0;
          _775 = _710;
        }
      } else {
        _773 = _708;
        _774 = 0;
        _775 = _710;
      }
      _777 = _staticShadowPosition[0].x;
      _778 = _staticShadowPosition[0].y;
      _779 = _staticShadowPosition[0].z;
      _780 = _720 - _777;
      _781 = _721 - _778;
      _782 = _722 - _779;
      _784 = _shadowProjRelativeTexScale[0][0].x;
      _785 = _shadowProjRelativeTexScale[0][1].x;
      _786 = _shadowProjRelativeTexScale[0][2].x;
      _788 = _shadowProjRelativeTexScale[0][0].y;
      _789 = _shadowProjRelativeTexScale[0][1].y;
      _790 = _shadowProjRelativeTexScale[0][2].y;
      _792 = _shadowProjRelativeTexScale[0][0].z;
      _793 = _shadowProjRelativeTexScale[0][1].z;
      _794 = _shadowProjRelativeTexScale[0][2].z;
      _796 = _shadowProjRelativeTexScale[0][0].w;
      _797 = _shadowProjRelativeTexScale[0][1].w;
      _798 = _shadowProjRelativeTexScale[0][2].w;
      _802 = mad(_792, _782, mad(_788, _781, (_784 * _780))) + _796;
      _806 = mad(_793, _782, mad(_789, _781, (_785 * _780))) + _797;
      _810 = mad(_794, _782, mad(_790, _781, (_786 * _780))) + _798;
      if (!or(or((!(_802 >= _758)), (!(_802 <= _759))), (!(_806 <= _759)))) {
        if (and((_810 >= 0.0001f), and((_806 >= _758), (_810 <= 1.0f)))) {
          _25[0] = _802;
          _26[0] = _806;
          _27[0] = _810;
          _824 = 0.0002f;
          _825 = 1;
          _826 = 0;
        } else {
          _824 = _773;
          _825 = _774;
          _826 = _775;
        }
      } else {
        _824 = _773;
        _825 = _774;
        _826 = _775;
      }
    } else {
      _824 = _708;
      _825 = 1;
      _826 = _710;
    }
    _827 = _bufferSizeAndInvSize.x;
    _828 = _bufferSizeAndInvSize.y;
    _833 = (float)((uint)((uint)(_826)));
    [branch]
    if (_712) {
      _1492 = _shadowSizeAndInvSize.z;
      _1493 = _shadowSizeAndInvSize.w;
      _1494 = _25[min((uint)(_826), 1u)];
      _1495 = _26[min((uint)(_826), 1u)];
      _1496 = _27[min((uint)(_826), 1u)];
      _1497 = _1492 * 2.0f;
      _1498 = _1493 * 2.0f;
      _1499 = (uint)((uint)(_166)) << 2;
      _1500 = (uint)((uint)(_1499)) + (uint)(51);
      _1502 = (uint)((uint)(_1500)) >> 5;
      _1511 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1502)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1502)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_1500 & 31), 0));
      _1514 = _1492 * 4.0f;
      _1516 = _1493 * 4.0f;
      _1520 = ((_1511.x * _1514) - _1497) + _1494;
      _1521 = ((_1511.y * _1516) - _1498) + _1495;
      _1527 = _1496 - _824;
      _1533 = (uint)((uint)((int)(_1499) | (int)(1))) + (uint)(51);
      _1535 = (uint)((uint)(_1533)) >> 5;
      _1544 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1535)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1535)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_1533 & 28), 0));
      _1551 = ((_1544.x * _1514) - _1497) + _1494;
      _1552 = ((_1544.y * _1516) - _1498) + _1495;
      _1564 = (uint)((uint)((int)(_1499) | (int)(2))) + (uint)(51);
      _1566 = (uint)((uint)(_1564)) >> 5;
      _1575 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1566)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1566)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_1564 & 29), 0));
      _1582 = ((_1575.x * _1514) - _1497) + _1494;
      _1583 = ((_1575.y * _1516) - _1498) + _1495;
      _1595 = (uint)((uint)((int)(_1499) | (int)(3))) + (uint)(51);
      _1597 = (uint)((uint)(_1595)) >> 5;
      _1606 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1597)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1597)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_1595 & 30), 0));
      _1613 = ((_1606.x * _1514) - _1497) + _1494;
      _1614 = ((_1606.y * _1516) - _1498) + _1495;
      _1625 = (((saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1551, _1552, _833), _1527)).x)) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1520, _1521, _833), _1527)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1582, _1583, _833), _1527)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1613, _1614, _833), _1527)).x))) * 0.25f;
      _1626 = (((max(0.0f, (_1496 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1551, _1552, _833), 0.0f))).x))) + max(0.0f, (_1496 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1520, _1521, _833), 0.0f))).x)))) + max(0.0f, (_1496 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1582, _1583, _833), 0.0f))).x)))) + max(0.0f, (_1496 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1613, _1614, _833), 0.0f))).x)))) * 0.25f;
      _1632 = saturate(_1625 * _1625);  // [sem: expr_sat]
      _1633 = saturate(_1626 * _1626);  // [sem: expr_sat]
      _1634 = 1.0h;
      _1635 = 1.0h;
      _1636 = 1.0h;
    } else {
      _837 = _dynmaicShadowSizeAndInvSize.z;
      _838 = _dynmaicShadowSizeAndInvSize.w;
      _839 = _25[min((uint)(_826), 1u)];
      _840 = _26[min((uint)(_826), 1u)];
      _841 = _27[min((uint)(_826), 1u)];
      _843 = select((_826 == 0), 2.5f, 1.0f);
      _846 = select(_169, (_843 * 0.75f), _843) * 0.66f;
      _847 = _846 * _837;
      _848 = _846 * _838;
      _849 = (uint)((uint)(_166)) << 4;
      _850 = (uint)((uint)(_849)) + (uint)(51);
      _852 = (uint)((uint)(_850)) >> 5;
      _861 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_852)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_852)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_850 & 19), 0));
      _864 = _847 * 2.0f;
      _866 = _848 * 2.0f;
      _870 = ((_861.x * _864) - _847) + _839;
      _871 = ((_861.y * _866) - _848) + _840;
      _877 = _841 - _824;
      _883 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_870, _871, _833), 0.0f);
      _888 = (uint)((uint)((int)(_849) | (int)(1))) + (uint)(51);
      _890 = (uint)((uint)(_888)) >> 5;
      _899 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_890)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_890)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_888 & 20), 0));
      _906 = ((_899.x * _864) - _847) + _839;
      _907 = ((_899.y * _866) - _848) + _840;
      _916 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_906, _907, _833), 0.0f);
      _923 = (uint)((uint)((int)(_849) | (int)(2))) + (uint)(51);
      _925 = (uint)((uint)(_923)) >> 5;
      _934 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_925)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_925)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_923 & 21), 0));
      _941 = ((_934.x * _864) - _847) + _839;
      _942 = ((_934.y * _866) - _848) + _840;
      _951 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_941, _942, _833), 0.0f);
      _958 = (uint)((uint)((int)(_849) | (int)(3))) + (uint)(51);
      _960 = (uint)((uint)(_958)) >> 5;
      _969 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_960)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_960)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_958 & 22), 0));
      _976 = ((_969.x * _864) - _847) + _839;
      _977 = ((_969.y * _866) - _848) + _840;
      _986 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_976, _977, _833), 0.0f);
      _993 = (uint)((uint)((int)(_849) | (int)(4))) + (uint)(51);
      _995 = (uint)((uint)(_993)) >> 5;
      _1004 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_995)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_995)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_993 & 23), 0));
      _1011 = ((_1004.x * _864) - _847) + _839;
      _1012 = ((_1004.y * _866) - _848) + _840;
      _1021 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1011, _1012, _833), 0.0f);
      _1028 = (uint)((uint)((int)(_849) | (int)(5))) + (uint)(51);
      _1030 = (uint)((uint)(_1028)) >> 5;
      _1039 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1030)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1030)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_1028 & 24), 0));
      _1046 = ((_1039.x * _864) - _847) + _839;
      _1047 = ((_1039.y * _866) - _848) + _840;
      _1056 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1046, _1047, _833), 0.0f);
      _1063 = (uint)((uint)((int)(_849) | (int)(6))) + (uint)(51);
      _1065 = (uint)((uint)(_1063)) >> 5;
      _1074 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1065)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1065)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_1063 & 25), 0));
      _1081 = ((_1074.x * _864) - _847) + _839;
      _1082 = ((_1074.y * _866) - _848) + _840;
      _1091 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1081, _1082, _833), 0.0f);
      _1098 = (uint)((uint)((int)(_849) | (int)(7))) + (uint)(51);
      _1100 = (uint)((uint)(_1098)) >> 5;
      _1109 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1100)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1100)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_1098 & 26), 0));
      _1116 = ((_1109.x * _864) - _847) + _839;
      _1117 = ((_1109.y * _866) - _848) + _840;
      _1126 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1116, _1117, _833), 0.0f);
      _1133 = (uint)((uint)((int)(_849) | (int)(8))) + (uint)(51);
      _1135 = (uint)((uint)(_1133)) >> 5;
      _1144 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1135)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1135)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_1133 & 27), 0));
      _1151 = ((_1144.x * _864) - _847) + _839;
      _1152 = ((_1144.y * _866) - _848) + _840;
      _1161 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1151, _1152, _833), 0.0f);
      _1168 = (uint)((uint)((int)(_849) | (int)(9))) + (uint)(51);
      _1170 = (uint)((uint)(_1168)) >> 5;
      _1179 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1170)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1170)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_1168 & 28), 0));
      _1186 = ((_1179.x * _864) - _847) + _839;
      _1187 = ((_1179.y * _866) - _848) + _840;
      _1196 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1186, _1187, _833), 0.0f);
      _1203 = (uint)((uint)((int)(_849) | (int)(10))) + (uint)(51);
      _1205 = (uint)((uint)(_1203)) >> 5;
      _1214 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1205)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1205)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_1203 & 29), 0));
      _1221 = ((_1214.x * _864) - _847) + _839;
      _1222 = ((_1214.y * _866) - _848) + _840;
      _1231 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1221, _1222, _833), 0.0f);
      _1238 = (uint)((uint)((int)(_849) | (int)(11))) + (uint)(51);
      _1240 = (uint)((uint)(_1238)) >> 5;
      _1249 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1240)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1240)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_1238 & 30), 0));
      _1256 = ((_1249.x * _864) - _847) + _839;
      _1257 = ((_1249.y * _866) - _848) + _840;
      _1266 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1256, _1257, _833), 0.0f);
      _1273 = (uint)((uint)((int)(_849) | (int)(12))) + (uint)(51);
      _1275 = (uint)((uint)(_1273)) >> 5;
      _1284 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1275)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1275)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_1273 & 31), 0));
      _1291 = ((_1284.x * _864) - _847) + _839;
      _1292 = ((_1284.y * _866) - _848) + _840;
      _1301 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1291, _1292, _833), 0.0f);
      _1308 = (uint)((uint)((int)(_849) | (int)(13))) + (uint)(51);
      _1310 = (uint)((uint)(_1308)) >> 5;
      _1319 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1310)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1310)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_1308 & 16), 0));
      _1326 = ((_1319.x * _864) - _847) + _839;
      _1327 = ((_1319.y * _866) - _848) + _840;
      _1336 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1326, _1327, _833), 0.0f);
      _1343 = (uint)((uint)((int)(_849) | (int)(14))) + (uint)(51);
      _1345 = (uint)((uint)(_1343)) >> 5;
      _1354 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1345)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1345)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_1343 & 17), 0));
      _1361 = ((_1354.x * _864) - _847) + _839;
      _1362 = ((_1354.y * _866) - _848) + _840;
      _1371 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1361, _1362, _833), 0.0f);
      _1378 = (uint)((uint)((int)(_849) | (int)(15))) + (uint)(51);
      _1380 = (uint)((uint)(_1378)) >> 5;
      _1389 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1380)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1380)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_1378 & 18), 0));
      _1396 = ((_1389.x * _864) - _847) + _839;
      _1397 = ((_1389.y * _866) - _848) + _840;
      _1407 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1396, _1397, _833), 0.0f);
      _1413 = (((((((((((((((saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_906, _907, _833), _877)).x)) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_870, _871, _833), _877)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_941, _942, _833), _877)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_976, _977, _833), _877)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1011, _1012, _833), _877)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1046, _1047, _833), _877)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1081, _1082, _833), _877)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1116, _1117, _833), _877)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1151, _1152, _833), _877)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1186, _1187, _833), _877)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1221, _1222, _833), _877)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1256, _1257, _833), _877)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1291, _1292, _833), _877)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1326, _1327, _833), _877)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1361, _1362, _833), _877)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1396, _1397, _833), _877)).x))) * 0.0625f;
      _1414 = (((((((((((((((max(0.0f, (_841 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_906, _907, _833), 0.0f))).x))) + max(0.0f, (_841 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_870, _871, _833), 0.0f))).x)))) + max(0.0f, (_841 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_941, _942, _833), 0.0f))).x)))) + max(0.0f, (_841 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_976, _977, _833), 0.0f))).x)))) + max(0.0f, (_841 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1011, _1012, _833), 0.0f))).x)))) + max(0.0f, (_841 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1046, _1047, _833), 0.0f))).x)))) + max(0.0f, (_841 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1081, _1082, _833), 0.0f))).x)))) + max(0.0f, (_841 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1116, _1117, _833), 0.0f))).x)))) + max(0.0f, (_841 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1151, _1152, _833), 0.0f))).x)))) + max(0.0f, (_841 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1186, _1187, _833), 0.0f))).x)))) + max(0.0f, (_841 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1221, _1222, _833), 0.0f))).x)))) + max(0.0f, (_841 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1256, _1257, _833), 0.0f))).x)))) + max(0.0f, (_841 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1291, _1292, _833), 0.0f))).x)))) + max(0.0f, (_841 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1326, _1327, _833), 0.0f))).x)))) + max(0.0f, (_841 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1361, _1362, _833), 0.0f))).x)))) + max(0.0f, (_841 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1396, _1397, _833), 0.0f))).x)))) * 0.0625f;
      _1469 = half(float(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)((half)(_916.x) + (half)(_883.x))) + (half)(_951.x))) + (half)(_986.x))) + (half)(_1021.x))) + (half)(_1056.x))) + (half)(_1091.x))) + (half)(_1126.x))) + (half)(_1161.x))) + (half)(_1196.x))) + (half)(_1231.x))) + (half)(_1266.x))) + (half)(_1301.x))) + (half)(_1336.x))) + (half)(_1371.x))) + ((half)((half)(_1407.x) * 2.0h))) * 0.05882353f);
      _1470 = half(float(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)((half)(_916.y) + (half)(_883.y))) + (half)(_951.y))) + (half)(_986.y))) + (half)(_1021.y))) + (half)(_1056.y))) + (half)(_1091.y))) + (half)(_1126.y))) + (half)(_1161.y))) + (half)(_1196.y))) + (half)(_1231.y))) + (half)(_1266.y))) + (half)(_1301.y))) + (half)(_1336.y))) + (half)(_1371.y))) + ((half)((half)(_1407.y) * 2.0h))) * 0.05882353f);
      _1471 = half(float(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)((half)(_916.z) + (half)(_883.z))) + (half)(_951.z))) + (half)(_986.z))) + (half)(_1021.z))) + (half)(_1056.z))) + (half)(_1091.z))) + (half)(_1126.z))) + (half)(_1161.z))) + (half)(_1196.z))) + (half)(_1231.z))) + (half)(_1266.z))) + (half)(_1301.z))) + (half)(_1336.z))) + (half)(_1371.z))) + ((half)((half)(_1407.z) * 2.0h))) * 0.05882353f);
      if (_826 == 1) {
        _1474 = float(_1469);
        _1475 = float(_1470);
        _1476 = float(_1471);
        _1477 = -0.0f - _711;
        _1632 = _1413;  // [sem: expr_sat]
        _1633 = _1414;  // [sem: expr_sat]
        _1634 = (half)(half((_1474 + _711) + (_1474 * _1477)));
        _1635 = (half)(half((_1475 + _711) + (_1475 * _1477)));
        _1636 = (half)(half((_1476 + _711) + (_1476 * _1477)));
      } else {
        _1632 = _1413;  // [sem: expr_sat]
        _1633 = _1414;  // [sem: expr_sat]
        _1634 = _1469;
        _1635 = _1470;
        _1636 = _1471;
      }
    }
    _1637 = (_825 != 0);
    _1639 = min(_553, select(_1637, _1632, 1.0f));
    _1643 = select((_709 != 0), select(_1637, (_1633 * 400.0f), 4e+06f), 1.0f);
    _1655 = _shadowAOParams.x;
    _1658 = (_1639 - (_1655 * _1639)) + _1655;
    [branch]
    if (_1658 > 0.0f) {
      _1668 = _75 & 126;
      _1669 = (_1668 == 64);
      _1670 = (_79 == 66);
      _1671 = or(_1669, _1670);
      _1672 = select(_1671, 2.0f, 4.0f);
      _1675 = _sunDirection.y;
      bool __branch_chain_1667;
      if (_1675 > 0.0f) {
        __branch_chain_1667 = true;
      } else {
        _1679 = _moonDirection.y;
        if (_1675 > _1679) {
          __branch_chain_1667 = true;
        } else {
          __branch_chain_1667 = false;
        }
      }
      if (__branch_chain_1667) {
        _1682 = _sunDirection.x;
        _1683 = _sunDirection.z;
        _1688 = _1682;
        _1689 = _1675;
        _1690 = _1683;
      } else {
        _1685 = _moonDirection.x;
        _1686 = _moonDirection.z;
        _1688 = _1685;
        _1689 = _1679;
        _1690 = _1686;
      }
      _1691 = _57 & 3;
      _1695 = _58 & 3;
      _1701 = (uint)((uint)((uint)(_166)) * (uint)(1551)) + (uint)((uint)((int)(((int)((int)((int)(_1695) << 1) | (int)(_1695)) << 1) & 10) | (int)(((int)((int)(_1691) << 1) | (int)(_1691)) & 5)));
      _1706 = (int)(((int)((uint)((uint)(_1701)) << 2)) & -858993460) | (int)(((uint)((uint)(_1701)) >> 2) & 858993459);
      _1711 = (int)(((int)((uint)((uint)(_1706)) << 1)) & 10) | (int)(((uint)((uint)(_1706)) >> 1) & 21);
      _1713 = _frameNumber.x;
      _1714 = (float)((uint)((uint)(_1713)));
      _1725 = (frac(((_1714 * 92.0f) + _59) * 0.0078125f) * 128.0f) + -64.34062f;
      _1726 = (frac(((_1714 * 71.0f) + _60) * 0.0078125f) * 128.0f) + -72.46562f;
      _1731 = frac(dot(float3((_1725 * _1725), (_1726 * _1726), (_1726 * _1725)), float3(20.390625f, 60.703125f, 2.4281209f)));
      _1746 = _shadowAOParams.z;
      _1747 = frac((((float)((uint)((uint)(((int)((uint)(_1731 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_1711)))) * 0.03125f)) * 6.2831855f;
      _1751 = (((1.0f - _1746) * 2.3283064e-10f) * ((float)((uint)((uint)(reversebits(_1711) ^ ((int)((uint)(_1731 * 2.8747837e+08f)))))))) + _1746;
      _1754 = sqrt(1.0f - (_1751 * _1751));
      _1757 = cos(_1747) * _1754;
      _1758 = sin(_1747) * _1754;
      _1760 = select((_1690 >= 0.0f), 1.0f, -1.0f);
      _1763 = -0.0f - (1.0f / (_1760 + _1690));
      _1764 = _1689 * _1763;
      _1765 = _1764 * _1688;
      _1766 = _1760 * _1688;
      _1775 = mad(_1751, _1688, mad(_1758, _1765, ((((_1766 * _1688) * _1763) + 1.0f) * _1757)));
      _1779 = mad(_1751, _1689, mad(_1758, (_1760 + (_1764 * _1689)), ((_1757 * _1760) * _1765)));
      _1783 = mad(_1751, _1690, mad(_1758, (-0.0f - _1689), (-0.0f - (_1766 * _1757))));
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla contact-shadow ray direction is the sun/moon direction rotated onto a
      //              randomly sampled cone that changes every frame, which the shadow denoiser is expected
      //              to resolve. Contact Micro Shadows adds extra sub-pixel occlusion on top of this march,
      //              and the per-frame cone wobble makes that added detail crawl and shimmer between frames.
      //              While any Contact Micro Shadows quality level is active this substitutes the unrotated
      //              light direction so the added detail is temporally stable; with the feature Off the
      //              vanilla jittered direction is left untouched.
      if (CONTACT_SHADOW_STABLE_DIRECTION == 1.f) {
        _1775 = _1688;
        _1779 = _1689;
        _1783 = _1690;
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _1784 = select(_1669, 10, 8);
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      // Description: The game's sample count is also its unit for the ray's shortest length (a step is never under
      //              one pixel), the first sample's distance and the hit fade. With the raised count those units
      //              shrank: rays shorter than the count were stretched to it and every pixel's first sample sat
      //              on its neighbouring texel, a one-pixel depth test that the per-frame jitter flips on stone
      //              relief. The raised count now only adds samples between the game's own, at most one per
      //              pixel of ray, and the start and fade stay in the game's steps. Off with Displaced Surface
      //              Flicker Fix off; with the tuning off the count is the game's and nothing changes.
      int _rndxMarchNativeCount = _1784;
      float _rndxMarchUnit = 1.0f;
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla screen-space contact-shadow ray takes only 8 or 10 march steps depending
      //              on the material class, which undersamples thin and small occluders and leaves gaps in
      //              the contact darkening. While a Contact Micro Shadows quality level is active this
      //              raises the step count toward 16 in proportion to the selected quality; with the
      //              feature Off the vanilla step count is used unchanged.
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f) {
        _1784 = (int)(lerp(float(_1784), 16.0f, CONTACT_SHADOW_MARCH_BLEND) + 0.5f);
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_169) {
        _1790 = min(0.5f, ((_114 * 0.0025f) + 0.25f));
      } else {
        _1790 = 1.0f;
      }
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Sets how far along the light direction the non-ray-traced contact shadow is allowed to
      //              march. Vanilla caps this path at a 0.01 world-space reach, which is too short to pick
      //              up contact occlusion from anything larger than immediate sub-pixel detail. The lerp
      //              extends the reach toward 0.05 in proportion to the Contact Micro Shadows quality; at
      //              the Off value the lerp returns the vanilla 0.01 exactly, leaving the march unchanged.
      _1796 = ((abs(_1689) * (select(_1671, 12.0f, 2.0f) - _1672)) + _1672) * select(_169, lerp(0.01f, 0.05f, CONTACT_SHADOW_REACH_BLEND), 0.1f);
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_169) {
        _1806 = max((_114 * select(or((_79 == 40), ((uint)((int)(_79) + (int)(-11)) < (uint)9)), 0.008f, 0.03f)), _1796);
      } else {
        _1806 = _1796;
      }
      _1818 = _terrainNormalParams.z;
      _1819 = (_1818 > 0.0f);
      if (_1819) {
        _1823 = (float)((uint)((uint)(((int)((uint)((uint)(_1713)) * (uint)(73))) & 255)));
        _1984 = frac(frac(dot(float2(((_1823 * 32.665f) + _59), ((_1823 * 11.815f) + _60)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
      } else {
        _1834 = _bufferSizeAndInvSize.x;
        _1845 = (uint)((uint)((_1834 * _60) + _59)) + (uint)((uint)((((int)((uint)((uint)((uint)(_1713)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1713)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_1713)) >> 5) + (int)(-939442524))));
        _1853 = (uint)((uint)((((int)((uint)((uint)((uint)(_1845)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1845)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1845)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1713));
        _1861 = (uint)((uint)((((int)((uint)((uint)((uint)(_1853)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1853)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1853)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1845));
        _1869 = (uint)((uint)((((int)((uint)((uint)((uint)(_1861)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1861)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1861)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1853));
        _1877 = (uint)((uint)((((int)((uint)((uint)((uint)(_1869)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1869)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1869)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1861));
        _1885 = (uint)((uint)((((int)((uint)((uint)((uint)(_1877)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1877)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1877)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1869));
        _1893 = (uint)((uint)((((int)((uint)((uint)((uint)(_1885)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1885)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1885)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1877));
        _1901 = (uint)((uint)((((int)((uint)((uint)((uint)(_1893)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1893)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1893)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1885));
        _1909 = (uint)((uint)((((int)((uint)((uint)((uint)(_1901)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1901)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1901)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1893));
        _1917 = (uint)((uint)((((int)((uint)((uint)((uint)(_1909)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1909)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1909)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1901));
        _1925 = (uint)((uint)((((int)((uint)((uint)((uint)(_1917)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1917)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1917)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1909));
        _1933 = (uint)((uint)((((int)((uint)((uint)((uint)(_1925)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1925)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1925)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1917));
        _1941 = (uint)((uint)((((int)((uint)((uint)((uint)(_1933)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1933)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1933)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1925));
        _1949 = (uint)((uint)((((int)((uint)((uint)((uint)(_1941)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1941)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1941)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1933));
        _1957 = (uint)((uint)((((int)((uint)((uint)((uint)(_1949)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1949)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1949)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1941));
        _1965 = (uint)((uint)((((int)((uint)((uint)((uint)(_1957)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1957)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1957)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1949));
        if ((_1957 & 16777215) == 0) {
          _1978 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1965)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1965)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1965)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1957))));
        } else {
          _1978 = _1957;
        }
        _1984 = (((float)((uint)((uint)(((int)((uint)((uint)(_1978)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f);
      }
      if (and((_79 == 15), (!or(_1670, and((_79 != 15), ((uint)((int)(_79) + (int)(-12)) < (uint)7)))))) {
        // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
        // Description: The contact ray's first sample is offset by a per-pixel random value scaled by this
        //              factor, so neighbouring pixels start at different distances and the march dithers
        //              instead of banding. On this depth-faded material branch vanilla scales the random by
        //              up to 10 units, which pushes the first sample past small nearby occluders and loses
        //              their contact darkening entirely. The lerp pulls the start scale toward 2 as the
        //              Contact Micro Shadows quality rises; at the Off value it returns the vanilla scale
        //              exactly.
        _1996 = ((lerp((10.0f - (saturate(_114 * 0.001f) * 9.0f)), 2.0f, CONTACT_SHADOW_START_BLEND)) * _1984);
        // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      } else {
        _1996 = _1984;
      }
      if (!_1819) {
        _2000 = saturate(_114 * 0.0625f) * 0.05f;
        _2005 = (_2000 * _102);
        _2006 = (_2000 * _103);
        _2007 = (_2000 * _104);
      } else {
        _2005 = 0.0f;
        _2006 = 0.0f;
        _2007 = 0.0f;
      }
      _2008 = _2005 + _151;
      _2009 = _2006 + _152;
      _2010 = _2007 + _153;
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Seeds the contact-shadow ray carriers with the dominant light direction and the
      //              world-space march origin the native contact path just computed. Runs on the main
      //              path of the native shadow-evaluation gate, so the carriers hold the native values
      //              on every path that can reach the micro detail helper call (which is gated on the
      //              same condition). This block only copies values and changes no native result.
      _rndxMicroDirX = _1688;
      _rndxMicroDirY = _1689;
      _rndxMicroDirZ = _1690;
      _rndxMicroWorldPosX = _2008;
      _rndxMicroWorldPosY = _2009;
      _rndxMicroWorldPosZ = _2010;
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _2012 = _viewRelative[2].x;
      _2014 = _viewRelative[2].y;
      _2016 = _viewRelative[2].z;
      _2018 = _viewRelative[2].w;
      _2022 = mad(_2016, _2010, mad(_2014, _2009, (_2012 * _2008))) + _2018;
      _2025 = mad(_2016, _1783, mad(_2014, _1779, (_2012 * _1775)));
      _2029 = _nearFarProj.x;
      _2033 = select((((_2025 * _1806) + _2022) < _2029), ((_2029 - _2022) / _2025), _1806);
      _2035 = _viewProjRelative[0].x;
      _2036 = _viewProjRelative[1].x;
      _2037 = _viewProjRelative[2].x;
      _2038 = _viewProjRelative[3].x;
      _2040 = _viewProjRelative[0].y;
      _2041 = _viewProjRelative[1].y;
      _2042 = _viewProjRelative[2].y;
      _2043 = _viewProjRelative[3].y;
      _2045 = _viewProjRelative[0].z;
      _2046 = _viewProjRelative[1].z;
      _2047 = _viewProjRelative[2].z;
      _2048 = _viewProjRelative[3].z;
      _2050 = _viewProjRelative[0].w;
      _2051 = _viewProjRelative[1].w;
      _2052 = _viewProjRelative[2].w;
      _2053 = _viewProjRelative[3].w;
      _2065 = mad(_2047, _2010, mad(_2042, _2009, (_2037 * _2008))) + _2052;
      _2069 = mad(_2048, _2010, mad(_2043, _2009, (_2038 * _2008))) + _2053;
      _2073 = (_2033 * _1775) + _2008;
      _2074 = (_2033 * _1779) + _2009;
      _2075 = (_2033 * _1783) + _2010;
      _2091 = mad(_2048, _2075, mad(_2043, _2074, (_2038 * _2073))) + _2053;
      _2092 = (mad(_2045, _2010, mad(_2040, _2009, (_2035 * _2008))) + _2050) / _2069;
      _2093 = (mad(_2046, _2010, mad(_2041, _2009, (_2036 * _2008))) + _2051) / _2069;
      _2094 = _2065 / _2069;
      _2098 = ((mad(_2045, _2075, mad(_2040, _2074, (_2035 * _2073))) + _2050) / _2091) - _2092;
      _2099 = ((mad(_2046, _2075, mad(_2041, _2074, (_2036 * _2073))) + _2051) / _2091) - _2093;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      if (DISPLACED_DEPTH_FLICKER_FIX != 0.f && _1784 > _rndxMarchNativeCount) {
        float _rndxRayPx = max(((_827 * 0.5f) * abs(_2098)), ((_828 * 0.5f) * abs(_2099)));
        _1784 = (int)clamp(floor(_rndxRayPx), float(_rndxMarchNativeCount), float(_1784));
        _rndxMarchUnit = float(_rndxMarchNativeCount) / float(_1784);
      }
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _2102 = 1.0f / ((float)((uint)((uint)(_1784))));
      _2113 = max(_2102, (1.0f / min(1.0f, (max(((_827 * 0.5f) * abs(_2098)), ((_828 * 0.5f) * abs(_2099))) * _2102))));
      _2114 = _2113 * (((mad(_2047, _2075, mad(_2042, _2074, (_2037 * _2073))) + _2052) / _2091) - _2094);
      _2120 = _proj[2].z;
      _2121 = _proj[3].z;
      _2133 = ((_1790 * 0.5f) * max(abs(_2114), (_2094 - ((mad(_2120, _114, 0.0f) + _2065) / (mad(_2121, _114, 0.0f) + _2069))))) * max(0.0625f, _2102);
      _2134 = _2113 * _2102;
      _2136 = (_2098 * 0.5f) * _2134;
      _2138 = (_2099 * -0.5f) * _2134;
      _2139 = _2114 * _2102;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      _2146 = max(_1996 / _rndxMarchUnit, (1.0f / max((abs(_2136) * _827), (abs(_2138) * _828))));
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _2153 = 0.5f / _827;
      _2155 = (((_2092 * 0.5f) + 0.5f) + (_2146 * _2136));
      _2156 = ((0.5f - (_2093 * 0.5f)) + (_2146 * _2138));
      _2157 = ((_2146 * _2139) + _2094);
      _2158 = _1996;
      _2159 = saturate(((_114 * 0.01f) * (1.0f - saturate(dot(float3(_102, _103, _104), float3((-0.0f - (_151 * _155)), (-0.0f - (_152 * _155)), (-0.0f - (_153 * _155))))))) + 0.01f);
      _2160 = 0;
      _2161 = 0;
      _2162 = 0.0f;
      _2163 = 0.0f;
      int __loop_exit_2154 = -1;
      while(true) {
        // RenoDX: >>> [Patch: ShadowEdgeNoiseFix] [Version: 1.16.00]
        // Description: Replaces the vanilla X clamp at this contact-shadow depth load. Vanilla clamps the
        //              sampled X coordinate to the first/last half texel while leaving Y unclamped, so a
        //              ray that walks off the left or right edge of the screen keeps re-reading the same
        //              border column and smears or flickers the shadow it produces there. The macro keeps
        //              the vanilla clamp when the fix is off and passes X through unclamped when it is on,
        //              which lets the out-of-bounds sample fail instead of stretching the edge column.
        _2172 = __3__36__0__0__g_depthStencil.Load(int3(((int)(SHADOW_CONTACT_SAMPLE_X(_2155, _2153) * _bufferSizeAndInvSize.x)), ((int)(_2156 * _bufferSizeAndInvSize.y)), 0));
        // RenoDX: <<< [Patch: ShadowEdgeNoiseFix]
        _2174 = (uint)((uint)(_2172.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2177 = ((float)((uint)((uint)(_2172.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2178 = _2174 & 127;
        _2179 = (_2160 == 0);
        _2180 = select(_2179, 1.0f, _2159);
        _2182 = _nearFarProj.x;
        _2184 = _2182 / max(1e-07f, _2177);
        _2187 = _2184 - (_2182 / max(1e-07f, _2157));
        _2191 = (abs((_2157 + _2133) - _2177) < _2133);
        _2192 = (int)(uint)(_2191);
        if (_2191) {
          bool __defer_2193_2229 = false;
          if (or((_2178 == 7), or((_2178 == 52), or(((_2174 & 126) == 66), or(((uint)((int)(_2178) + (int)(-5)) < (uint)2), or((_2178 == 107), or((_2178 == 26), or(((uint)((int)(_2178) + (int)(-27)) < (uint)2), or((_2178 == 106), or(((_2174 & 125) == 105), or((_2178 == 18), or((_2178 == 40), ((uint)((int)(_2178) + (int)(-19)) < (uint)2))))))))))))) {
            _2230 = true;
            __defer_2193_2229 = true;
          } else {
            if (and((_2178 != 67), ((uint)((int)(_2178) + (int)(-51)) < (uint)17))) {
              _2230 = (_2184 < 32.0f);
              __defer_2193_2229 = true;
            } else {
              _2237 = _2192;
            }
          }
          if (__defer_2193_2229) {
            _2237 = ((int)(uint)((int)(and((_2187 < 0.0f), (_2187 > select(_2230, -0.08f, -1.0f))))));
          }
        } else {
          _2237 = _2192;
        }
        if (!(_2237 == 0)) {
          if ((uint)_2178 > (uint)11) {
            if (!((uint)_2178 < (uint)16)) {
              if (!(_2178 == 17)) {
                if (!(_2178 == 16)) {
                  if (!or((_2178 == 18), or((_2178 == 107), ((uint)((int)(_2178) + (int)(-19)) < (uint)2)))) {
                    if (!(_2178 == 66)) {
                      if (!(_2178 == 40)) {
                        _2262 = 0.0f;
                      } else {
                        _2262 = 0.15f;
                      }
                    } else {
                      _2262 = 0.1f;
                    }
                  } else {
                    _2262 = 0.15f;
                  }
                } else {
                  _2262 = 0.1f;
                }
              } else {
                _2262 = 0.7f;
              }
            } else {
              _2262 = 0.9f;
            }
          } else {
            if (!(_2178 == 11)) {
              _2262 = 0.0f;
            } else {
              _2262 = 0.1f;
            }
          }
          _2264 = saturate(_2184 * 0.015625f);  // [sem: expr_sat]
          _2267 = (1.0f - _2264) + (_2264 * _2262);
          _2282 = _2178;
          // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
          // Description: Rewrites the contact-shadow accumulation so the occlusion term can be scaled
          //              without disturbing the base shadow it is added to. The vanilla expression is
          //              saturate(((saturate(1 - d*d*s) * (1 - base)) * fade) + base): d*d*s is the
          //              accumulated ray occlusion, (1 - base) limits the contribution to the light that is
          //              still unshadowed, and fade is an occluder thickness/penetration confidence ramp
          //              that discards hits whose depth delta is too large to be a real contact. The whole
          //              product is hoisted into a named value and multiplied by a quality-driven gain that
          //              runs 1.0 -> 0.7, so higher Contact Micro Shadows settings soften the coarse native
          //              contact result before the finer sub-pixel detail is composited on top of it and
          //              the two do not stack into crushed black contacts. At the Off value the gain is
          //              exactly 1.0 and the expression reduces to the vanilla one bit for bit.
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
          if (MICRO_SHADOW_FLICKER_FIX != 0.f && !_2179) {
            float _rndxJitterPx = (length(_temporalAAJitter.xy - _temporalAAJitter.zw) > 0.0f) ? 1.0f : 0.0f;
            float _rndxStepPx = max(length(float2((_2159 * _2136) * _bufferSizeAndInvSize.x, (_2159 * _2138) * _bufferSizeAndInvSize.y)), 1.0f);
            float _rndxGradPerPx = abs(_2177 - _2162) / _rndxStepPx;
            float _rndxBand = _rndxGradPerPx * _rndxJitterPx;
            float _rndxMargin = _2133 - abs((_2157 + _2133) - _2177);
            _rndxEvidenceW = (_rndxBand > 0.0f) ? saturate(_rndxMargin / _rndxBand) : 1.0f;
          }
          float _rndx_microFarAccum = (saturate(1.0f - ((_2267 * _2267) * _2262)) * (1.0f - _2163)) * saturate((-0.0f - _2187) / (_2158 * 0.0046548597f)) * _rndxEvidenceW;
          _2283 = saturate((_rndx_microFarAccum * lerp(1.0f, 0.7f, CONTACT_SHADOW_BASE_TUNING)) + _2163);
          // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
        } else {
          _2282 = _2161;
          _2283 = _2163;  // [sem: expr_sat]
        }
        if (and((_2178 != 0), (_2283 > 0.95f))) {
          __loop_exit_2154 = 0;
          break;
        } else {
          if ((uint)_2160 < (uint)((int)(_1784) + (int)(-1))) {
            _2307 = ((_2180 * _2136) + _2155);
            _2308 = ((_2180 * _2138) + _2156);
            _2309 = ((_2180 * _2139) + _2157);
            // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
            _2310 = ((_2180 * _rndxMarchUnit) + _2158);
            // RenoDX: <<< [Patch: ContactMarchNativeUnits]
            _2311 = _2177;
          } else {
            _2307 = _2155;
            _2308 = _2156;
            _2309 = _2157;
            _2310 = _2158;
            _2311 = _2162;
          }
          _2312 = (int)(_2160) + (int)(1);
          if ((uint)_2312 < (uint)_1784) {
            _2155 = _2307;
            _2156 = _2308;
            _2157 = _2309;
            _2158 = _2310;
            _2159 = _2180;  // [sem: expr_sat]
            _2160 = _2312;
            _2161 = _2282;
            _2162 = _2311;
            _2163 = _2283;
            continue;
          } else {
            _2324 = 0.0f;
            _2325 = 0.0f;
            _2326 = -1.0f;
            _2327 = 0.0f;
            _2328 = _2282;
          }
        }
        __loop_exit_2154 = 1;
        break;
        break;
      }
      if (__loop_exit_2154 == 0) {
        if (!_2179) {
          // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
          _2315 = (saturate((_2162 - _2177) / (_2162 - _2157)) - min(_2158 / _rndxMarchUnit, _2180));
          // RenoDX: <<< [Patch: ContactMarchNativeUnits]
        } else {
          _2315 = 0.0f;
        }
        _2324 = ((_2315 * _2136) + _2155);
        _2325 = ((_2315 * _2138) + _2156);
        _2326 = ((_2315 * _2139) + _2157);
        _2327 = _2177;
        _2328 = _2178;
      }
      _2332 = (_2283 > 0.0f);
      bool __defer_2323_2343 = false;
      if (_2326 > 0.0f) {
        if (or(_2332, and(and((_2324 >= 0.0f), (_2324 <= 1.0f)), and((_2325 >= 0.0f), (_2325 <= 1.0f))))) {
          __defer_2323_2343 = true;
        } else {
          _2514 = 0.0f;
        }
      } else {
        if (_2332) {
          __defer_2323_2343 = true;
        } else {
          _2514 = 0.0f;
        }
      }
      if (__defer_2323_2343) {
        _2346 = (_2324 * 2.0f) + -1.0f;
        _2347 = 1.0f - (_2325 * 2.0f);
        _2349 = _invViewProjRelative[0].x;
        _2350 = _invViewProjRelative[1].x;
        _2351 = _invViewProjRelative[2].x;
        _2352 = _invViewProjRelative[3].x;
        _2354 = _invViewProjRelative[0].y;
        _2355 = _invViewProjRelative[1].y;
        _2356 = _invViewProjRelative[2].y;
        _2357 = _invViewProjRelative[3].y;
        _2359 = _invViewProjRelative[0].z;
        _2360 = _invViewProjRelative[1].z;
        _2361 = _invViewProjRelative[2].z;
        _2362 = _invViewProjRelative[3].z;
        _2364 = _invViewProjRelative[0].w;
        _2365 = _invViewProjRelative[1].w;
        _2366 = _invViewProjRelative[2].w;
        _2367 = _invViewProjRelative[3].w;
        _2383 = mad(_2362, _2326, mad(_2357, _2347, (_2352 * _2346))) + _2367;
        if (!(_2328 == 19)) {
          if (_2328 == 2) {
            if (!(_79 == 2)) {
              _2409 = 0.0f;
              _2411 = _2409;
            } else {
              _2411 = 20.0f;
            }
          } else {
            if (_2328 == 3) {
              _2409 = 0.0f;
              _2411 = _2409;
            } else {
              if (_2328 == 21) {
                if (!(_79 == 21)) {
                  _2409 = 0.0f;
                  _2411 = _2409;
                } else {
                  _2411 = 20.0f;
                }
              } else {
                _2400 = (_2328 == 22);
                if (!and((_79 == 22), _2400)) {
                  _2409 = select(_2400, 0.0f, 1.0f);
                  _2411 = _2409;
                } else {
                  _2411 = 20.0f;
                }
              }
            }
          }
        } else {
          _2409 = 1.0f;
          _2411 = _2409;
        }
        if (and(_557, (_2283 == 1.0f))) {
          _2435 = saturate(((((_1806 * 0.9375f) - max(0.0f, dot(float3(_1775, _1779, _1783), float3((((mad(_2359, _2326, mad(_2354, _2347, (_2349 * _2346))) + _2364) / _2383) - _2008), (((mad(_2360, _2326, mad(_2355, _2347, (_2350 * _2346))) + _2365) / _2383) - _2009), (((mad(_2361, _2326, mad(_2356, _2347, (_2351 * _2346))) + _2366) / _2383) - _2010))))) * ((_114 * 0.015625f) + 1.5f)) / _1806) * 0.9375f);
        } else {
          _2435 = _2283;  // [sem: expr_sat]
        }
        _2436 = _2435 * saturate(exp2(min(0.0f, (((_114 * 0.019f) + 0.1f) + (_2411 * ((_2182 / max(1e-07f, _2327)) - (_2182 / max(1e-07f, _2326)))))) * 1.442695f));
        _2437 = _2328 & -2;
        bool __defer_2434_2447 = false;
        if (!(_2437 == 6)) {
          bool __defer_2439_2449 = false;
          if ((((_79 == 33) && (_2328 == 33)) || (!(_79 == 33) && (and((_79 == 53), (_2328 == 53)))))) {
            __defer_2434_2447 = true;
          } else {
            __defer_2439_2449 = true;
          }
          if (__defer_2439_2449) {
            bool __defer_2449_2503 = false;
            if (!(or((_2328 == 52), (_2437 == 66))) || ((or((_2328 == 52), (_2437 == 66))) && (!(or((_1668 == 66), (_79 == 52)))))) {
              __defer_2449_2503 = true;
            } else {
              _2459 = _bufferSizeAndInvSize.x;
              _2460 = _bufferSizeAndInvSize.y;
              _2466 = __3__36__0__0__g_baseColor.Load(int3(((int)(_2459 * _2324)), ((int)(_2460 * _2325)), 0));  // [sem: _3__36__0__0__g_baseColor_load]
              _2472 = ((float)((uint)((uint)(((uint)((uint)(_2466.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2475 = ((float)((uint)((uint)(_2466.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2479 = ((float)((uint)((uint)(((uint)((uint)(_2466.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2480 = _2472 * _2472;
              _2481 = _2475 * _2475;
              _2482 = _2479 * _2479;
              _2514 = (saturate(1.0f - (dot(float3((((_2480 * 0.61312f) + (_2481 * 0.33951f)) + (_2482 * 0.04737f)), (((_2480 * 0.0702f) + (_2481 * 0.91636f)) + (_2482 * 0.01345f)), (((_2480 * 0.02062f) + (_2481 * 0.10958f)) + (_2482 * 0.8698f))), float3(0.212671f, 0.71516f, 0.072169f)) * 0.875f)) * _2436);
            }
            if (__defer_2449_2503) {
              if (!_169) {
                if ((uint)((int)((uint)((uint)(_2328)) + (uint)(-51))) < (uint)17) {
                  _2511 = saturate(_114 * 0.03125f);  // [sem: expr_sat]
                } else {
                  _2511 = 1.0f;  // [sem: expr_sat]
                }
                _2514 = (_2511 * _2436);
              } else {
                _2514 = _2436;
              }
            }
          }
        } else {
          __defer_2434_2447 = true;
        }
        if (__defer_2434_2447) {
          _2514 = (_2436 * 0.01f);
        }
      }
      _2518 = saturate(1.0f - _2514);  // [sem: expr_sat]
    } else {
      _2518 = 1.0f;  // [sem: expr_sat]
    }
    // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
    // Description: The native contact-shadow march is a short ray with very few steps, so it misses
    //              sub-pixel and small-scale occluders and leaves surface detail such as ground litter,
    //              pebbles, cloth folds and foliage sitting on the ground without any contact darkening.
    //              This calls the shared depth-bias micro detail shadow helper, which re-marches the depth
    //              buffer with a continuous thickness window instead of a binary hit test and returns a
    //              darkened contact value. The helper returns its input unchanged when Contact Micro
    //              Shadows is Off, so the vanilla shadow value is preserved. The whole region is gated
    //              on the same native shadow-evaluation condition that seeds the ray carriers: when
    //              that gate is skipped the carriers were never given real values, and the native
    //              composite below takes min(gateValue, contactValue). On that edge the native else-branch
    //              sets contactValue to exactly 1.0 and gateValue is <= 0, so the min returns the gate value
    //              and the helper result could not affect the output there. The same holds if gateValue is
    //              NaN: the native if/else still yields 1.0 and the min resolves to the non-NaN operand, so
    //              gating actually restores vanilla for that pixel, where the un-gated form would have
    //              marched with unseeded carriers and could have returned less than 1.0. The gate makes the
    //              skip explicit instead of marching with unseeded carriers.
    if (_1658 > 0.0f) {
      _2518 = ApplyContactMicroDetailShadowPrevious(
          _2518,
          float2(_59, _60),
          _114,
          _79,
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
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f && _2518 < 1.0f) {
        float2 _rndxMicroScreenUV = float2((_59 + 0.5f) * _bufferSizeAndInvSize.z,
                                           (_60 + 0.5f) * _bufferSizeAndInvSize.w);
        float2 _rndxMicroEdgeDist = min(_rndxMicroScreenUV, 1.0f - _rndxMicroScreenUV);
        float _rndxMicroEdgeFade = saturate(min(_rndxMicroEdgeDist.x, _rndxMicroEdgeDist.y) * 10.0f);
        _2518 = lerp(lerp(1.0f, _2518, 0.5f), _2518, _rndxMicroEdgeFade);
      }
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
    // RenoDX: >>> [Patch: ContactMicroShadowsLab]
    // Description: The previous code above runs when it is selected; otherwise its tuning is off
    //              and the rebuilt helper adds its shadow here, per colour channel.
    float3 _labMicro = _2518;
    if (MICRO_SHADOW_LAB_PREVIOUS == 0.f && _1658 > 0.0f) {
      float4 _labColor = ApplyContactMicroDetailShadowColor(_2518, _1658, float2(_59, _60), _114, _79);
      _labMicro = _labColor.rgb;
      _2518 = _labColor.a;
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsLab]
    _2519 = min(_1658, _2518);
    _2536 = float(saturate((half)(half(min(_1658, _labMicro.r) * float(_1634)))));
    _2537 = float(saturate((half)(half(min(_1658, _labMicro.g) * float(_1635)))));
    _2538 = float(saturate((half)(half(min(_1658, _labMicro.b) * float(_1636)))));
    _2539 = saturate((1.0f - _553) + (exp2(log2(saturate(select(_169, (_1643 + 0.98f), _1643))) * 0.45454544f) * _553));  // [sem: expr_sat]
  }
  __3__38__0__1__g_shadowColorResultUAV[int2(_57, _58)] = float4((half)(half(_2536)), (half)(half(_2537)), (half)(half(_2538)), (half)(half(_2539)));
}
