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
  int _1101;
  float _1160;
  float _1161;
  half _1162;
  half _1163;
  half _1164;
  float _1247;
  float _1248;
  float _1249;
  int _1294;
  int _1330;
  float _1344;
  float _1357;
  int _1358;
  float _1449;
  float _1450;
  float _1451;
  float _1453;
  int _1454;
  float _1494;
  float _1495;
  float _1538;
  float _1539;
  float _1540;
  float _1640;
  float _1656;
  int _1828;
  float _1834;
  float _1846;
  float _1855;
  float _1856;
  float _1857;
  float _2005;
  float _2006;
  float _2007;
  float _2008;
  float _2009;
  int _2010;
  int _2011;
  float _2012;
  float _2013;
  bool _2080;
  int _2087;
  float _2112;
  int _2132;
  float _2133;
  float _2157;
  float _2158;
  float _2159;
  float _2160;
  float _2161;
  float _2165;
  float _2174;
  float _2175;
  float _2176;
  float _2177;
  int _2178;
  float _2259;
  float _2261;
  float _2285;
  float _2361;
  float _2364;
  float _2368;
  float _2386;
  float _2387;
  float _2388;
  float _2389;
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
  float _1049;
  float _1050;
  half _1063;
  half _1064;
  half _1065;
  float _1068;
  float _1069;
  float _1070;
  float _1071;
  float _1086;
  float _1087;
  float _1088;
  float _1089;
  float _1090;
  float _1102;
  float _1103;
  float _1110;
  float _1112;
  float _1116;
  float _1117;
  float _1118;
  float _1125;
  float _1141;
  float _1142;
  float _1153;
  float _1154;
  bool _1165;
  float _1167;
  float _1171;
  float _1172;
  float _1176;
  float _1183;
  bool _1184;
  float _1185;
  float _1186;
  float _1187;
  float _1190;
  float _1191;
  float _1192;
  float _1194;
  float _1195;
  float _1196;
  float _1198;
  float _1199;
  float _1200;
  float _1202;
  float _1203;
  float _1204;
  float _1219;
  float _1220;
  float _1221;
  float _1223;
  float _1224;
  float _1225;
  float _1227;
  float _1228;
  float _1229;
  float _1231;
  float _1232;
  float _1233;
  float _1262;
  float _1273;
  float _1274;
  float _1279;
  uint _1299;
  float _1312;
  float _1313;
  float _1315;
  float _1316;
  float _1317;
  float _1318;
  uint _1335;
  float _1338;
  float _1350;
  float _1351;
  float _1352;
  float _1354;
  int _1361;
  float _1370;
  float _1371;
  float _1387;
  int _1388;
  float _1392;
  float _1393;
  float _1394;
  float _1396;
  float _1397;
  float _1398;
  float _1400;
  float _1401;
  float _1402;
  float _1404;
  float _1405;
  float _1406;
  float _1421;
  float _1422;
  float _1423;
  float _1425;
  float _1426;
  float _1427;
  float _1429;
  float _1430;
  float _1431;
  float _1433;
  float _1434;
  float _1435;
  int _1457;
  float _1466;
  float _1467;
  float _1484;
  int _1485;
  float _1505;
  float _1508;
  int _1518;
  bool _1519;
  bool _1520;
  bool _1521;
  float _1522;
  float _1525;
  float _1529;
  float _1532;
  float _1533;
  float _1535;
  float _1536;
  int _1541;
  int _1545;
  uint _1551;
  int _1556;
  int _1561;
  int _1563;
  float _1564;
  float _1575;
  float _1576;
  float _1581;
  float _1596;
  float _1597;
  float _1601;
  float _1604;
  float _1607;
  float _1608;
  float _1610;
  float _1613;
  float _1614;
  float _1615;
  float _1616;
  float _1625;
  float _1629;
  float _1633;
  int _1634;
  float _1646;
  float _1668;
  bool _1669;
  float _1673;
  float _1684;
  uint _1695;
  uint _1703;
  uint _1711;
  uint _1719;
  uint _1727;
  uint _1735;
  uint _1743;
  uint _1751;
  uint _1759;
  uint _1767;
  uint _1775;
  uint _1783;
  uint _1791;
  uint _1799;
  uint _1807;
  uint _1815;
  float _1850;
  float _1858;
  float _1859;
  float _1860;
  float _1862;
  float _1864;
  float _1866;
  float _1868;
  float _1872;
  float _1875;
  float _1879;
  float _1883;
  float _1885;
  float _1886;
  float _1887;
  float _1888;
  float _1890;
  float _1891;
  float _1892;
  float _1893;
  float _1895;
  float _1896;
  float _1897;
  float _1898;
  float _1900;
  float _1901;
  float _1902;
  float _1903;
  float _1915;
  float _1919;
  float _1923;
  float _1924;
  float _1925;
  float _1941;
  float _1942;
  float _1943;
  float _1944;
  float _1948;
  float _1949;
  float _1952;
  float _1963;
  float _1964;
  float _1970;
  float _1971;
  float _1983;
  float _1984;
  float _1986;
  float _1988;
  float _1989;
  float _1996;
  float _2003;
  uint _2022;
  int _2024;
  float _2027;
  int _2028;
  bool _2029;
  float _2030;
  float _2032;
  float _2034;
  float _2037;
  bool _2041;
  int _2042;
  float _2114;
  float _2117;
  int _2162;
  bool _2182;
  float _2196;
  float _2197;
  float _2199;
  float _2200;
  float _2201;
  float _2202;
  float _2204;
  float _2205;
  float _2206;
  float _2207;
  float _2209;
  float _2210;
  float _2211;
  float _2212;
  float _2214;
  float _2215;
  float _2216;
  float _2217;
  float _2233;
  bool _2250;
  float _2286;
  int _2287;
  float _2309;
  float _2310;
  uint4 _2316;
  float _2322;
  float _2325;
  float _2329;
  float _2330;
  float _2331;
  float _2332;
  float _2369;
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
    _2386 = _111;
    _2387 = _111;
    _2388 = _111;
    _2389 = _111;  // [sem: expr_sat]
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
      _1086 = _shadowSizeAndInvSize.z;
      _1087 = _shadowSizeAndInvSize.w;
      _1088 = _27[min((uint)(_828), 1u)];
      _1089 = _28[min((uint)(_828), 1u)];
      _1090 = _29[min((uint)(_828), 1u)];
      if (_966) {
        _1101 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_964)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_964)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_964)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_956))));
      } else {
        _1101 = _956;
      }
      _1102 = _1086 * 2.0f;
      _1103 = _1087 * 2.0f;
      _1110 = _1086 * 2.3841858e-07f;
      _1112 = _1087 * 2.3841858e-07f;
      _1116 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1101)) * (uint)(48271))) & 16777215)))) * _1110) - _1102) + _1088;
      _1117 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1101)) * (uint)(-1964877855))) & 16777215)))) * _1112) - _1103) + _1089;
      _1118 = (float)((uint)((uint)(_828)));
      _1125 = _1090 - _826;
      _1141 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1101)) * (uint)(-856141137))) & 16777215)))) * _1110) - _1102) + _1088;
      _1142 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1101)) * (uint)(-613502015))) & 16777215)))) * _1112) - _1103) + _1089;
      _1153 = (saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1141, _1142, _1118), _1125)).x)) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1116, _1117, _1118), _1125)).x))) * 0.5f;
      _1154 = (max(0.0f, (_1090 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1141, _1142, _1118), 0.0f))).x))) + max(0.0f, (_1090 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1116, _1117, _1118), 0.0f))).x)))) * 0.5f;
      _1160 = saturate(_1153 * _1153);  // [sem: expr_sat]
      _1161 = saturate(_1154 * _1154);  // [sem: expr_sat]
      _1162 = 1.0h;
      _1163 = 1.0h;
      _1164 = 1.0h;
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
      _1049 = (saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1033, _1034, _1005), _1012)).x)) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1003, _1004, _1005), _1012)).x))) * 0.5f;
      _1050 = (max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1033, _1034, _1005), 0.0f))).x))) + max(0.0f, (_972 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1003, _1004, _1005), 0.0f))).x)))) * 0.5f;
      _1063 = half(float(((half)((half)(_1043.x) * 2.0h)) + (half)(_1019.x)) * 0.33333334f);
      _1064 = half(float(((half)((half)(_1043.y) * 2.0h)) + (half)(_1019.y)) * 0.33333334f);
      _1065 = half(float(((half)((half)(_1043.z) * 2.0h)) + (half)(_1019.z)) * 0.33333334f);
      if (_828 == 1) {
        _1068 = float(_1063);
        _1069 = float(_1064);
        _1070 = float(_1065);
        _1071 = -0.0f - _713;
        _1160 = _1049;  // [sem: expr_sat]
        _1161 = _1050;  // [sem: expr_sat]
        _1162 = (half)(half((_1068 + _713) + (_1068 * _1071)));
        _1163 = (half)(half((_1069 + _713) + (_1069 * _1071)));
        _1164 = (half)(half((_1070 + _713) + (_1070 * _1071)));
      } else {
        _1160 = _1049;  // [sem: expr_sat]
        _1161 = _1050;  // [sem: expr_sat]
        _1162 = _1063;
        _1163 = _1064;
        _1164 = _1065;
      }
    }
    _1165 = (_827 != 0);
    _1167 = min(_555, select(_1165, _1160, 1.0f));
    _1171 = select((_711 != 0), select(_1165, (_1161 * 400.0f), 4e+06f), 1.0f);
    _1172 = _1171 + 0.98f;
    if (_171) {
      _1176 = _nearFieldShadowFlag.x;
      [branch]
      if (_1176 > 0.0f) {
        _1183 = _shadowAOParams.w;
        _1184 = (_1183 > 0.0f);
        _1185 = _153 + (_104 * 0.001f);
        _1186 = _154 + (_105 * 0.001f);
        _1187 = _155 + (_106 * 0.001f);
        if (_1184) {
          _1190 = _nearFieldShadowViewProjCompacted[0].x;
          _1191 = _nearFieldShadowViewProjCompacted[1].x;
          _1192 = _nearFieldShadowViewProjCompacted[2].x;
          _1194 = _nearFieldShadowViewProjCompacted[0].y;
          _1195 = _nearFieldShadowViewProjCompacted[1].y;
          _1196 = _nearFieldShadowViewProjCompacted[2].y;
          _1198 = _nearFieldShadowViewProjCompacted[0].z;
          _1199 = _nearFieldShadowViewProjCompacted[1].z;
          _1200 = _nearFieldShadowViewProjCompacted[2].z;
          _1202 = _nearFieldShadowViewProjCompacted[0].w;
          _1203 = _nearFieldShadowViewProjCompacted[1].w;
          _1204 = _nearFieldShadowViewProjCompacted[2].w;
          _1247 = (mad(_1198, _1187, mad(_1194, _1186, (_1190 * _1185))) + _1202);
          _1248 = (mad(_1199, _1187, mad(_1195, _1186, (_1191 * _1185))) + _1203);
          _1249 = (mad(_1200, _1187, mad(_1196, _1186, (_1192 * _1185))) + _1204);
        } else {
          _1219 = _nearFieldShadowViewProj[0].x;
          _1220 = _nearFieldShadowViewProj[1].x;
          _1221 = _nearFieldShadowViewProj[2].x;
          _1223 = _nearFieldShadowViewProj[0].y;
          _1224 = _nearFieldShadowViewProj[1].y;
          _1225 = _nearFieldShadowViewProj[2].y;
          _1227 = _nearFieldShadowViewProj[0].z;
          _1228 = _nearFieldShadowViewProj[1].z;
          _1229 = _nearFieldShadowViewProj[2].z;
          _1231 = _nearFieldShadowViewProj[0].w;
          _1232 = _nearFieldShadowViewProj[1].w;
          _1233 = _nearFieldShadowViewProj[2].w;
          _1247 = (mad(_1227, _1187, mad(_1223, _1186, (_1219 * _1185))) + _1231);
          _1248 = (mad(_1228, _1187, mad(_1224, _1186, (_1220 * _1185))) + _1232);
          _1249 = (mad(_1229, _1187, mad(_1225, _1186, (_1221 * _1185))) + _1233);
        }
        if (!or(or(or((_1247 < -1.0f), (_1247 > 1.0f)), or((_1248 < -1.0f), (_1248 > 1.0f))), or((_1249 < 0.0f), (_1249 > 1.0f)))) {
          _1262 = (float)((uint)((uint)(_168)));
          _1273 = (frac(((_1262 * 92.0f) + _61) * 0.0078125f) * 128.0f) + -64.34062f;
          _1274 = (frac(((_1262 * 71.0f) + _62) * 0.0078125f) * 128.0f) + -72.46562f;
          _1279 = frac(dot(float3((_1273 * _1273), (_1274 * _1274), (_1274 * _1273)), float3(20.390625f, 60.703125f, 2.4281209f)));
          if (_966) {
            _1294 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_964)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_964)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_964)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_956))));
          } else {
            _1294 = _956;
          }
          _1299 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_1294)) * (uint)(48271))) & 16777215)))) * 3.8146377e-06f);
          _1312 = (frac((((float)((uint)((uint)(_1299)))) * 0.015625f) + (((float)((uint)((uint)(((int)((uint)(_1279 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f)) * 2.0f) + -1.0f;
          _1313 = (((float)((uint)((uint)(reversebits(_1299) ^ ((int)((uint)(_1279 * 2.8747837e+08f))))))) * 4.656613e-10f) + -1.0f;
          _1315 = rsqrt(dot(float2(_1312, _1313), float2(_1312, _1313)));  // [sem: invLength]
          _1316 = _1315 * _1312;
          _1317 = _1313 * _1315;
          _1318 = -0.0f - _1317;
          if (_966) {
            _1330 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_964)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_964)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_964)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_956))));
          } else {
            _1330 = _956;
          }
          _1335 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_1330)) * (uint)(48271))) & 16777215)))) * 9.5307826e-07f);
          if (_1184) {
            _1338 = _nearFieldShadowBoundsMax.w;
            _1344 = max(3.0517578e-05f, (min(0.0003f, (_1338 * 0.00048828125f)) / _1338));
          } else {
            _1344 = 0.00048828125f;
          }
          _1357 = 0.0f;
          _1358 = 0;
          while(true) {
            _1361 = ((int)((uint)((uint)((uint)(_1358)) << 2) + (uint)((uint)(_1335)))) & 15;
            _1370 = (_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1361)) * (uint)(2))))), 31u)]) * _1344;
            _1371 = (_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1361)) * (uint)(2))))), 31u)]) * _1344;
            _1387 = (1.0f - ((__3__36__0__0__g_nearFieldShadowDepth.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float2((((_1247 * 0.5f) + 0.5f) + mad(_1317, _1371, (_1370 * _1316))), ((0.5f - (_1248 * 0.5f)) + mad(_1316, _1371, (_1370 * _1318)))), (_1249 + -4e-05f))).x)) + _1357;
            _1388 = (int)(_1358) + (int)(1);
            if (!(_1388 == 4)) {
              _1357 = _1387;
              _1358 = _1388;
              continue;
            }
            break;
            break;
          }
          _1350 = _153 - (_104 * 0.012f);
          _1351 = _154 - (_105 * 0.012f);
          _1352 = _155 - (_106 * 0.012f);
          _1354 = _shadowAOParams.w;
          if (_1354 > 0.0f) {
            _1392 = _nearFieldShadowViewProjCompacted[0].x;
            _1393 = _nearFieldShadowViewProjCompacted[1].x;
            _1394 = _nearFieldShadowViewProjCompacted[2].x;
            _1396 = _nearFieldShadowViewProjCompacted[0].y;
            _1397 = _nearFieldShadowViewProjCompacted[1].y;
            _1398 = _nearFieldShadowViewProjCompacted[2].y;
            _1400 = _nearFieldShadowViewProjCompacted[0].z;
            _1401 = _nearFieldShadowViewProjCompacted[1].z;
            _1402 = _nearFieldShadowViewProjCompacted[2].z;
            _1404 = _nearFieldShadowViewProjCompacted[0].w;
            _1405 = _nearFieldShadowViewProjCompacted[1].w;
            _1406 = _nearFieldShadowViewProjCompacted[2].w;
            _1449 = (mad(_1400, _1352, mad(_1396, _1351, (_1392 * _1350))) + _1404);
            _1450 = (mad(_1401, _1352, mad(_1397, _1351, (_1393 * _1350))) + _1405);
            _1451 = (mad(_1402, _1352, mad(_1398, _1351, (_1394 * _1350))) + _1406);
          } else {
            _1421 = _nearFieldShadowViewProj[0].x;
            _1422 = _nearFieldShadowViewProj[1].x;
            _1423 = _nearFieldShadowViewProj[2].x;
            _1425 = _nearFieldShadowViewProj[0].y;
            _1426 = _nearFieldShadowViewProj[1].y;
            _1427 = _nearFieldShadowViewProj[2].y;
            _1429 = _nearFieldShadowViewProj[0].z;
            _1430 = _nearFieldShadowViewProj[1].z;
            _1431 = _nearFieldShadowViewProj[2].z;
            _1433 = _nearFieldShadowViewProj[0].w;
            _1434 = _nearFieldShadowViewProj[1].w;
            _1435 = _nearFieldShadowViewProj[2].w;
            _1449 = (mad(_1429, _1352, mad(_1425, _1351, (_1421 * _1350))) + _1433);
            _1450 = (mad(_1430, _1352, mad(_1426, _1351, (_1422 * _1350))) + _1434);
            _1451 = (mad(_1431, _1352, mad(_1427, _1351, (_1423 * _1350))) + _1435);
          }
          _1453 = 0.0f;
          _1454 = 0;
          while(true) {
            _1457 = ((int)((uint)((uint)((uint)(_1454)) << 2) + (uint)((uint)(_1335)))) & 15;
            _1466 = (_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1457)) * (uint)(2))))), 31u)]) * _1344;
            _1467 = (_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1457)) * (uint)(2))))), 31u)]) * _1344;
            _1484 = max(0.0f, (_1451 - ((__3__36__0__0__g_nearFieldShadowDepth.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_1449 * 0.5f) + 0.5f) + mad(_1317, _1467, (_1466 * _1316))), ((0.5f - (_1450 * 0.5f)) + mad(_1316, _1467, (_1466 * _1318)))), 0.0f)).x))) + _1453;
            _1485 = (int)(_1454) + (int)(1);
            if (!(_1485 == 4)) {
              _1453 = _1484;
              _1454 = _1485;
              continue;
            }
            break;
            break;
          }
          _1494 = min(_1167, (_1387 * 0.25f));
          _1495 = max((select(_171, _1172, _1171) + -0.98f), max(0.002f, (_1484 * 25.0f)));
        } else {
          _1494 = _1167;
          _1495 = _1172;
        }
      } else {
        _1494 = _1167;
        _1495 = _1172;
      }
    } else {
      _1494 = _1167;
      _1495 = _1171;
    }
    _1505 = _shadowAOParams.x;
    _1508 = (_1494 - (_1505 * _1494)) + _1505;
    [branch]
    if (_1508 > 0.0f) {
      _1518 = _77 & 126;
      _1519 = (_1518 == 64);
      _1520 = (_81 == 66);
      _1521 = or(_1519, _1520);
      _1522 = select(_1521, 2.0f, 4.0f);
      _1525 = _sunDirection.y;
      bool __branch_chain_1517;
      if (_1525 > 0.0f) {
        __branch_chain_1517 = true;
      } else {
        _1529 = _moonDirection.y;
        if (_1525 > _1529) {
          __branch_chain_1517 = true;
        } else {
          __branch_chain_1517 = false;
        }
      }
      if (__branch_chain_1517) {
        _1532 = _sunDirection.x;
        _1533 = _sunDirection.z;
        _1538 = _1532;
        _1539 = _1525;
        _1540 = _1533;
      } else {
        _1535 = _moonDirection.x;
        _1536 = _moonDirection.z;
        _1538 = _1535;
        _1539 = _1529;
        _1540 = _1536;
      }
      _1541 = _59 & 3;
      _1545 = _60 & 3;
      _1551 = (uint)((uint)((uint)(_168)) * (uint)(1551)) + (uint)((uint)((int)(((int)((int)((int)(_1545) << 1) | (int)(_1545)) << 1) & 10) | (int)(((int)((int)(_1541) << 1) | (int)(_1541)) & 5)));
      _1556 = (int)(((int)((uint)((uint)(_1551)) << 2)) & -858993460) | (int)(((uint)((uint)(_1551)) >> 2) & 858993459);
      _1561 = (int)(((int)((uint)((uint)(_1556)) << 1)) & 10) | (int)(((uint)((uint)(_1556)) >> 1) & 21);
      _1563 = _frameNumber.x;
      _1564 = (float)((uint)((uint)(_1563)));
      _1575 = (frac(((_1564 * 92.0f) + _61) * 0.0078125f) * 128.0f) + -64.34062f;
      _1576 = (frac(((_1564 * 71.0f) + _62) * 0.0078125f) * 128.0f) + -72.46562f;
      _1581 = frac(dot(float3((_1575 * _1575), (_1576 * _1576), (_1576 * _1575)), float3(20.390625f, 60.703125f, 2.4281209f)));
      _1596 = _shadowAOParams.z;
      _1597 = frac((((float)((uint)((uint)(((int)((uint)(_1581 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_1561)))) * 0.03125f)) * 6.2831855f;
      _1601 = (((1.0f - _1596) * 2.3283064e-10f) * ((float)((uint)((uint)(reversebits(_1561) ^ ((int)((uint)(_1581 * 2.8747837e+08f)))))))) + _1596;
      _1604 = sqrt(1.0f - (_1601 * _1601));
      _1607 = cos(_1597) * _1604;
      _1608 = sin(_1597) * _1604;
      _1610 = select((_1540 >= 0.0f), 1.0f, -1.0f);
      _1613 = -0.0f - (1.0f / (_1610 + _1540));
      _1614 = _1539 * _1613;
      _1615 = _1614 * _1538;
      _1616 = _1610 * _1538;
      _1625 = mad(_1601, _1538, mad(_1608, _1615, ((((_1616 * _1538) * _1613) + 1.0f) * _1607)));
      _1629 = mad(_1601, _1539, mad(_1608, (_1610 + (_1614 * _1539)), ((_1607 * _1610) * _1615)));
      _1633 = mad(_1601, _1540, mad(_1608, (-0.0f - _1539), (-0.0f - (_1616 * _1607))));
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla contact-shadow ray direction is the sun/moon direction rotated onto a
      //              randomly sampled cone that changes every frame, which the shadow denoiser is expected
      //              to resolve. Contact Micro Shadows adds extra sub-pixel occlusion on top of this march,
      //              and the per-frame cone wobble makes that added detail crawl and shimmer between frames.
      //              While any Contact Micro Shadows quality level is active this substitutes the unrotated
      //              light direction so the added detail is temporally stable; with the feature Off the
      //              vanilla jittered direction is left untouched.
      if (CONTACT_SHADOW_STABLE_DIRECTION == 1.f) {
        _1625 = _1538;
        _1629 = _1539;
        _1633 = _1540;
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _1634 = select(_1519, 10, 2);
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      // Description: The game's sample count is also its unit for the ray's shortest length (a step is never under
      //              one pixel), the first sample's distance and the hit fade. With the raised count those units
      //              shrank: rays shorter than the count were stretched to it and every pixel's first sample sat
      //              on its neighbouring texel, a one-pixel depth test that the per-frame jitter flips on stone
      //              relief. The raised count now only adds samples between the game's own, at most one per
      //              pixel of ray, and the start and fade stay in the game's steps. Off with Displaced Surface
      //              Flicker Fix off; with the tuning off the count is the game's and nothing changes.
      int _rndxMarchNativeCount = _1634;
      float _rndxMarchUnit = 1.0f;
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla screen-space contact-shadow ray takes only 2 or 10 march steps depending
      //              on the material class, which undersamples thin and small occluders and leaves gaps in
      //              the contact darkening. While a Contact Micro Shadows quality level is active this
      //              raises the step count toward 16 in proportion to the selected quality; with the
      //              feature Off the vanilla step count is used unchanged.
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f) {
        _1634 = (int)(lerp(float(_1634), 16.0f, CONTACT_SHADOW_MARCH_BLEND) + 0.5f);
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_171) {
        _1640 = min(0.5f, ((_116 * 0.0025f) + 0.25f));
      } else {
        _1640 = 1.0f;
      }
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Sets how far along the light direction the contact shadow is allowed to march.
      //              Vanilla caps this path at a 0.01 world-space reach, which is too short to pick up
      //              contact occlusion from anything larger than immediate sub-pixel detail. The lerp
      //              extends the reach toward 0.05 in proportion to the Contact Micro Shadows quality; at
      //              the Off value the lerp returns the vanilla 0.01 exactly, leaving the march unchanged.
      _1646 = ((abs(_1539) * (select(_1521, 12.0f, 2.0f) - _1522)) + _1522) * select(_171, lerp(0.01f, 0.05f, CONTACT_SHADOW_REACH_BLEND), 0.1f);
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_171) {
        _1656 = max((_116 * select(or((_81 == 40), ((uint)((int)(_81) + (int)(-11)) < (uint)9)), 0.008f, 0.03f)), _1646);
      } else {
        _1656 = _1646;
      }
      _1668 = _terrainNormalParams.z;
      _1669 = (_1668 > 0.0f);
      if (_1669) {
        _1673 = (float)((uint)((uint)(((int)((uint)((uint)(_1563)) * (uint)(73))) & 255)));
        _1834 = frac(frac(dot(float2(((_1673 * 32.665f) + _61), ((_1673 * 11.815f) + _62)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
      } else {
        _1684 = _bufferSizeAndInvSize.x;
        _1695 = (uint)((uint)((_1684 * _62) + _61)) + (uint)((uint)((((int)((uint)((uint)((uint)(_1563)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1563)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_1563)) >> 5) + (int)(-939442524))));
        _1703 = (uint)((uint)((((int)((uint)((uint)((uint)(_1695)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1695)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1695)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1563));
        _1711 = (uint)((uint)((((int)((uint)((uint)((uint)(_1703)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1703)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1703)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1695));
        _1719 = (uint)((uint)((((int)((uint)((uint)((uint)(_1711)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1711)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1711)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1703));
        _1727 = (uint)((uint)((((int)((uint)((uint)((uint)(_1719)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1719)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1719)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1711));
        _1735 = (uint)((uint)((((int)((uint)((uint)((uint)(_1727)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1727)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1727)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1719));
        _1743 = (uint)((uint)((((int)((uint)((uint)((uint)(_1735)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1735)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1735)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1727));
        _1751 = (uint)((uint)((((int)((uint)((uint)((uint)(_1743)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1743)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1743)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1735));
        _1759 = (uint)((uint)((((int)((uint)((uint)((uint)(_1751)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1751)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1751)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1743));
        _1767 = (uint)((uint)((((int)((uint)((uint)((uint)(_1759)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1759)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1759)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1751));
        _1775 = (uint)((uint)((((int)((uint)((uint)((uint)(_1767)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1767)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1767)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1759));
        _1783 = (uint)((uint)((((int)((uint)((uint)((uint)(_1775)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1775)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1775)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1767));
        _1791 = (uint)((uint)((((int)((uint)((uint)((uint)(_1783)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1783)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1783)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1775));
        _1799 = (uint)((uint)((((int)((uint)((uint)((uint)(_1791)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1791)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1791)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1783));
        _1807 = (uint)((uint)((((int)((uint)((uint)((uint)(_1799)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1799)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1799)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1791));
        _1815 = (uint)((uint)((((int)((uint)((uint)((uint)(_1807)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1807)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1807)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1799));
        if ((_1807 & 16777215) == 0) {
          _1828 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1815)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1815)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1815)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1807))));
        } else {
          _1828 = _1807;
        }
        _1834 = (((float)((uint)((uint)(((int)((uint)((uint)(_1828)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f);
      }
      if (and((_81 == 15), (!or(_1520, and((_81 != 15), ((uint)((int)(_81) + (int)(-12)) < (uint)7)))))) {
        // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
        // Description: The contact ray's first sample is offset by a per-pixel random value scaled by this
        //              factor, so neighbouring pixels start at different distances and the march dithers
        //              instead of banding. On this depth-faded material branch vanilla scales the random by
        //              up to 10 units, which pushes the first sample past small nearby occluders and loses
        //              their contact darkening entirely. The lerp pulls the start scale toward 2 as the
        //              Contact Micro Shadows quality rises; at the Off value it returns the vanilla scale
        //              exactly.
        _1846 = ((lerp((10.0f - (saturate(_116 * 0.001f) * 9.0f)), 2.0f, CONTACT_SHADOW_START_BLEND)) * _1834);
        // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      } else {
        _1846 = _1834;
      }
      if (!_1669) {
        _1850 = saturate(_116 * 0.0625f) * 0.05f;
        _1855 = (_1850 * _104);
        _1856 = (_1850 * _105);
        _1857 = (_1850 * _106);
      } else {
        _1855 = 0.0f;
        _1856 = 0.0f;
        _1857 = 0.0f;
      }
      _1858 = _1855 + _153;
      _1859 = _1856 + _154;
      _1860 = _1857 + _155;
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Seeds the contact-shadow ray carriers with the dominant light direction and the
      //              world-space march origin the native contact path just computed. Runs on the main
      //              path of the native shadow-evaluation gate, so the carriers hold the native values
      //              on every path that can reach the micro detail helper call (which is gated on the
      //              same condition). This block only copies values and changes no native result.
      _rndxMicroDirX = _1538;
      _rndxMicroDirY = _1539;
      _rndxMicroDirZ = _1540;
      _rndxMicroWorldPosX = _1858;
      _rndxMicroWorldPosY = _1859;
      _rndxMicroWorldPosZ = _1860;
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _1862 = _viewRelative[2].x;
      _1864 = _viewRelative[2].y;
      _1866 = _viewRelative[2].z;
      _1868 = _viewRelative[2].w;
      _1872 = mad(_1866, _1860, mad(_1864, _1859, (_1862 * _1858))) + _1868;
      _1875 = mad(_1866, _1633, mad(_1864, _1629, (_1862 * _1625)));
      _1879 = _nearFarProj.x;
      _1883 = select((((_1875 * _1656) + _1872) < _1879), ((_1879 - _1872) / _1875), _1656);
      _1885 = _viewProjRelative[0].x;
      _1886 = _viewProjRelative[1].x;
      _1887 = _viewProjRelative[2].x;
      _1888 = _viewProjRelative[3].x;
      _1890 = _viewProjRelative[0].y;
      _1891 = _viewProjRelative[1].y;
      _1892 = _viewProjRelative[2].y;
      _1893 = _viewProjRelative[3].y;
      _1895 = _viewProjRelative[0].z;
      _1896 = _viewProjRelative[1].z;
      _1897 = _viewProjRelative[2].z;
      _1898 = _viewProjRelative[3].z;
      _1900 = _viewProjRelative[0].w;
      _1901 = _viewProjRelative[1].w;
      _1902 = _viewProjRelative[2].w;
      _1903 = _viewProjRelative[3].w;
      _1915 = mad(_1897, _1860, mad(_1892, _1859, (_1887 * _1858))) + _1902;
      _1919 = mad(_1898, _1860, mad(_1893, _1859, (_1888 * _1858))) + _1903;
      _1923 = (_1883 * _1625) + _1858;
      _1924 = (_1883 * _1629) + _1859;
      _1925 = (_1883 * _1633) + _1860;
      _1941 = mad(_1898, _1925, mad(_1893, _1924, (_1888 * _1923))) + _1903;
      _1942 = (mad(_1895, _1860, mad(_1890, _1859, (_1885 * _1858))) + _1900) / _1919;
      _1943 = (mad(_1896, _1860, mad(_1891, _1859, (_1886 * _1858))) + _1901) / _1919;
      _1944 = _1915 / _1919;
      _1948 = ((mad(_1895, _1925, mad(_1890, _1924, (_1885 * _1923))) + _1900) / _1941) - _1942;
      _1949 = ((mad(_1896, _1925, mad(_1891, _1924, (_1886 * _1923))) + _1901) / _1941) - _1943;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      if (DISPLACED_DEPTH_FLICKER_FIX != 0.f && _1634 > _rndxMarchNativeCount) {
        float _rndxRayPx = max(((_829 * 0.5f) * abs(_1948)), ((_830 * 0.5f) * abs(_1949)));
        _1634 = (int)clamp(floor(_rndxRayPx), float(_rndxMarchNativeCount), float(_1634));
        _rndxMarchUnit = float(_rndxMarchNativeCount) / float(_1634);
      }
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _1952 = 1.0f / ((float)((uint)((uint)(_1634))));
      _1963 = max(_1952, (1.0f / min(1.0f, (max(((_829 * 0.5f) * abs(_1948)), ((_830 * 0.5f) * abs(_1949))) * _1952))));
      _1964 = _1963 * (((mad(_1897, _1925, mad(_1892, _1924, (_1887 * _1923))) + _1902) / _1941) - _1944);
      _1970 = _proj[2].z;
      _1971 = _proj[3].z;
      _1983 = ((_1640 * 0.5f) * max(abs(_1964), (_1944 - ((mad(_1970, _116, 0.0f) + _1915) / (mad(_1971, _116, 0.0f) + _1919))))) * max(0.0625f, _1952);
      _1984 = _1963 * _1952;
      _1986 = (_1948 * 0.5f) * _1984;
      _1988 = (_1949 * -0.5f) * _1984;
      _1989 = _1964 * _1952;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      _1996 = max(_1846 / _rndxMarchUnit, (1.0f / max((abs(_1986) * _829), (abs(_1988) * _830))));
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _2003 = 0.5f / _829;
      _2005 = (((_1942 * 0.5f) + 0.5f) + (_1996 * _1986));
      _2006 = ((0.5f - (_1943 * 0.5f)) + (_1996 * _1988));
      _2007 = ((_1996 * _1989) + _1944);
      _2008 = _1846;
      // [sem: expr_sat]
      _2009 = saturate(((_116 * 0.01f) * (1.0f - saturate(dot(float3(_104, _105, _106), float3((-0.0f - (_153 * _157)), (-0.0f - (_154 * _157)), (-0.0f - (_155 * _157))))))) + 0.01f);
      _2010 = 0;
      _2011 = 0;
      _2012 = 0.0f;
      _2013 = 0.0f;
      int __loop_exit_2004 = -1;
      while(true) {
        // [sem: _3__36__0__0__g_depthStencil_load]
        _2022 = __3__36__0__0__g_depthStencil.Load(int3(((int)(min(max(_2005, _2003), (1.0f - _2003)) * _829)), ((int)(_2006 * _830)), 0));
        _2024 = (uint)((uint)(_2022.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2027 = ((float)((uint)((uint)(_2022.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2028 = _2024 & 127;
        _2029 = (_2010 == 0);
        _2030 = select(_2029, 1.0f, _2009);
        _2032 = _nearFarProj.x;
        _2034 = _2032 / max(1e-07f, _2027);
        _2037 = _2034 - (_2032 / max(1e-07f, _2007));
        _2041 = (abs((_2007 + _1983) - _2027) < _1983);
        _2042 = (int)(uint)(_2041);
        if (_2041) {
          bool __defer_2043_2079 = false;
          if (or((_2028 == 7), or((_2028 == 52), or(((_2024 & 126) == 66), or(((uint)((int)(_2028) + (int)(-5)) < (uint)2), or((_2028 == 107), or((_2028 == 26), or(((uint)((int)(_2028) + (int)(-27)) < (uint)2), or((_2028 == 106), or(((_2024 & 125) == 105), or((_2028 == 18), or((_2028 == 40), ((uint)((int)(_2028) + (int)(-19)) < (uint)2))))))))))))) {
            _2080 = true;
            __defer_2043_2079 = true;
          } else {
            if (and((_2028 != 67), ((uint)((int)(_2028) + (int)(-51)) < (uint)17))) {
              _2080 = (_2034 < 32.0f);
              __defer_2043_2079 = true;
            } else {
              _2087 = _2042;
            }
          }
          if (__defer_2043_2079) {
            _2087 = ((int)(uint)((int)(and((_2037 < 0.0f), (_2037 > select(_2080, -0.08f, -1.0f))))));
          }
        } else {
          _2087 = _2042;
        }
        if (!(_2087 == 0)) {
          if ((uint)_2028 > (uint)11) {
            if (!((uint)_2028 < (uint)16)) {
              if (!(_2028 == 17)) {
                if (!(_2028 == 16)) {
                  if (!or((_2028 == 18), or((_2028 == 107), ((uint)((int)(_2028) + (int)(-19)) < (uint)2)))) {
                    if (!(_2028 == 66)) {
                      if (!(_2028 == 40)) {
                        _2112 = 0.0f;
                      } else {
                        _2112 = 0.15f;
                      }
                    } else {
                      _2112 = 0.1f;
                    }
                  } else {
                    _2112 = 0.15f;
                  }
                } else {
                  _2112 = 0.1f;
                }
              } else {
                _2112 = 0.7f;
              }
            } else {
              _2112 = 0.9f;
            }
          } else {
            if (!(_2028 == 11)) {
              _2112 = 0.0f;
            } else {
              _2112 = 0.1f;
            }
          }
          _2114 = saturate(_2034 * 0.015625f);  // [sem: expr_sat]
          _2117 = (1.0f - _2114) + (_2114 * _2112);
          _2132 = _2028;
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
          if (MICRO_SHADOW_FLICKER_FIX != 0.f && !_2029) {
            float _rndxJitterPx = (length(_temporalAAJitter.xy - _temporalAAJitter.zw) > 0.0f) ? 1.0f : 0.0f;
            float _rndxStepPx = max(length(float2((_2009 * _1986) * _bufferSizeAndInvSize.x, (_2009 * _1988) * _bufferSizeAndInvSize.y)), 1.0f);
            float _rndxGradPerPx = abs(_2027 - _2012) / _rndxStepPx;
            float _rndxBand = _rndxGradPerPx * _rndxJitterPx;
            float _rndxMargin = _1983 - abs((_2007 + _1983) - _2027);
            _rndxEvidenceW = (_rndxBand > 0.0f) ? saturate(_rndxMargin / _rndxBand) : 1.0f;
          }
          float _rndxMicroFarAccum = (saturate(1.0f - ((_2117 * _2117) * _2112)) * (1.0f - _2013)) * saturate((-0.0f - _2037) / (_2008 * 0.0046548597f)) * _rndxEvidenceW;
          _2133 = saturate((_rndxMicroFarAccum * lerp(1.0f, 0.7f, CONTACT_SHADOW_BASE_TUNING)) + _2013);
          // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
        } else {
          _2132 = _2011;
          _2133 = _2013;  // [sem: expr_sat]
        }
        if (and((_2028 != 0), (_2133 > 0.95f))) {
          __loop_exit_2004 = 0;
          break;
        } else {
          if ((uint)_2010 < (uint)((int)(_1634) + (int)(-1))) {
            _2157 = ((_2030 * _1986) + _2005);
            _2158 = ((_2030 * _1988) + _2006);
            _2159 = ((_2030 * _1989) + _2007);
            // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
            _2160 = ((_2030 * _rndxMarchUnit) + _2008);
            // RenoDX: <<< [Patch: ContactMarchNativeUnits]
            _2161 = _2027;
          } else {
            _2157 = _2005;
            _2158 = _2006;
            _2159 = _2007;
            _2160 = _2008;
            _2161 = _2012;
          }
          _2162 = (int)(_2010) + (int)(1);
          if ((uint)_2162 < (uint)_1634) {
            _2005 = _2157;
            _2006 = _2158;
            _2007 = _2159;
            _2008 = _2160;
            _2009 = _2030;  // [sem: expr_sat]
            _2010 = _2162;
            _2011 = _2132;
            _2012 = _2161;
            _2013 = _2133;
            continue;
          } else {
            _2174 = 0.0f;
            _2175 = 0.0f;
            _2176 = -1.0f;
            _2177 = 0.0f;
            _2178 = _2132;
          }
        }
        __loop_exit_2004 = 1;
        break;
        break;
      }
      if (__loop_exit_2004 == 0) {
        if (!_2029) {
          // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
          _2165 = (saturate((_2012 - _2027) / (_2012 - _2007)) - min(_2008 / _rndxMarchUnit, _2030));
          // RenoDX: <<< [Patch: ContactMarchNativeUnits]
        } else {
          _2165 = 0.0f;
        }
        _2174 = ((_2165 * _1986) + _2005);
        _2175 = ((_2165 * _1988) + _2006);
        _2176 = ((_2165 * _1989) + _2007);
        _2177 = _2027;
        _2178 = _2028;
      }
      _2182 = (_2133 > 0.0f);
      bool __defer_2173_2193 = false;
      if (_2176 > 0.0f) {
        if (or(_2182, and(and((_2174 >= 0.0f), (_2174 <= 1.0f)), and((_2175 >= 0.0f), (_2175 <= 1.0f))))) {
          __defer_2173_2193 = true;
        } else {
          _2364 = 0.0f;
        }
      } else {
        if (_2182) {
          __defer_2173_2193 = true;
        } else {
          _2364 = 0.0f;
        }
      }
      if (__defer_2173_2193) {
        _2196 = (_2174 * 2.0f) + -1.0f;
        _2197 = 1.0f - (_2175 * 2.0f);
        _2199 = _invViewProjRelative[0].x;
        _2200 = _invViewProjRelative[1].x;
        _2201 = _invViewProjRelative[2].x;
        _2202 = _invViewProjRelative[3].x;
        _2204 = _invViewProjRelative[0].y;
        _2205 = _invViewProjRelative[1].y;
        _2206 = _invViewProjRelative[2].y;
        _2207 = _invViewProjRelative[3].y;
        _2209 = _invViewProjRelative[0].z;
        _2210 = _invViewProjRelative[1].z;
        _2211 = _invViewProjRelative[2].z;
        _2212 = _invViewProjRelative[3].z;
        _2214 = _invViewProjRelative[0].w;
        _2215 = _invViewProjRelative[1].w;
        _2216 = _invViewProjRelative[2].w;
        _2217 = _invViewProjRelative[3].w;
        _2233 = mad(_2212, _2176, mad(_2207, _2197, (_2202 * _2196))) + _2217;
        if (!(_2178 == 19)) {
          if (_2178 == 2) {
            if (!(_81 == 2)) {
              _2259 = 0.0f;
              _2261 = _2259;
            } else {
              _2261 = 20.0f;
            }
          } else {
            if (_2178 == 3) {
              _2259 = 0.0f;
              _2261 = _2259;
            } else {
              if (_2178 == 21) {
                if (!(_81 == 21)) {
                  _2259 = 0.0f;
                  _2261 = _2259;
                } else {
                  _2261 = 20.0f;
                }
              } else {
                _2250 = (_2178 == 22);
                if (!and((_81 == 22), _2250)) {
                  _2259 = select(_2250, 0.0f, 1.0f);
                  _2261 = _2259;
                } else {
                  _2261 = 20.0f;
                }
              }
            }
          }
        } else {
          _2259 = 1.0f;
          _2261 = _2259;
        }
        if (and(_559, (_2133 == 1.0f))) {
          // [sem: expr_sat]
          _2285 = saturate(((((_1656 * 0.9375f) - max(0.0f, dot(float3(_1625, _1629, _1633), float3((((mad(_2209, _2176, mad(_2204, _2197, (_2199 * _2196))) + _2214) / _2233) - _1858), (((mad(_2210, _2176, mad(_2205, _2197, (_2200 * _2196))) + _2215) / _2233) - _1859), (((mad(_2211, _2176, mad(_2206, _2197, (_2201 * _2196))) + _2216) / _2233) - _1860))))) * ((_116 * 0.015625f) + 1.5f)) / _1656) * 0.9375f);
        } else {
          _2285 = _2133;  // [sem: expr_sat]
        }
        _2286 = _2285 * saturate(exp2(min(0.0f, (((_116 * 0.016f) + 0.4f) + (_2261 * ((_2032 / max(1e-07f, _2177)) - (_2032 / max(1e-07f, _2176)))))) * 1.442695f));
        _2287 = _2178 & -2;
        bool __defer_2284_2297 = false;
        if (!(_2287 == 6)) {
          bool __defer_2289_2299 = false;
          if ((((_81 == 33) && (_2178 == 33)) || (!(_81 == 33) && (and((_81 == 53), (_2178 == 53)))))) {
            __defer_2284_2297 = true;
          } else {
            __defer_2289_2299 = true;
          }
          if (__defer_2289_2299) {
            bool __defer_2299_2353 = false;
            if (!(or((_2178 == 52), (_2287 == 66))) || ((or((_2178 == 52), (_2287 == 66))) && (!(or((_1518 == 66), (_81 == 52)))))) {
              __defer_2299_2353 = true;
            } else {
              _2309 = _bufferSizeAndInvSize.x;
              _2310 = _bufferSizeAndInvSize.y;
              _2316 = __3__36__0__0__g_baseColor.Load(int3(((int)(_2309 * _2174)), ((int)(_2310 * _2175)), 0));  // [sem: _3__36__0__0__g_baseColor_load]
              _2322 = ((float)((uint)((uint)(((uint)((uint)(_2316.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2325 = ((float)((uint)((uint)(_2316.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2329 = ((float)((uint)((uint)(((uint)((uint)(_2316.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2330 = _2322 * _2322;
              _2331 = _2325 * _2325;
              _2332 = _2329 * _2329;
              _2364 = (saturate(1.0f - (dot(float3((((_2330 * 0.61312f) + (_2331 * 0.33951f)) + (_2332 * 0.04737f)), (((_2330 * 0.0702f) + (_2331 * 0.91636f)) + (_2332 * 0.01345f)), (((_2330 * 0.02062f) + (_2331 * 0.10958f)) + (_2332 * 0.8698f))), float3(0.212671f, 0.71516f, 0.072169f)) * 0.875f)) * _2286);
            }
            if (__defer_2299_2353) {
              if (!_171) {
                if ((uint)((int)((uint)((uint)(_2178)) + (uint)(-51))) < (uint)17) {
                  _2361 = saturate(_116 * 0.03125f);  // [sem: expr_sat]
                } else {
                  _2361 = 1.0f;  // [sem: expr_sat]
                }
                _2364 = (_2361 * _2286);
              } else {
                _2364 = _2286;
              }
            }
          }
        } else {
          __defer_2284_2297 = true;
        }
        if (__defer_2284_2297) {
          _2364 = (_2286 * 0.01f);
        }
      }
      _2368 = saturate(1.0f - _2364);  // [sem: expr_sat]
    } else {
      _2368 = 1.0f;  // [sem: expr_sat]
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
    if (_1508 > 0.0f) {
      _2368 = ApplyContactMicroDetailShadowPrevious(
          _2368,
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
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f && _2368 < 1.0f) {
        float2 _rndxMicroScreenUV = float2((_61 + 0.5f) * _bufferSizeAndInvSize.z,
                                           (_62 + 0.5f) * _bufferSizeAndInvSize.w);
        float2 _rndxMicroEdgeDist = min(_rndxMicroScreenUV, 1.0f - _rndxMicroScreenUV);
        float _rndxMicroEdgeFade = saturate(min(_rndxMicroEdgeDist.x, _rndxMicroEdgeDist.y) * 10.0f);
        _2368 = lerp(lerp(1.0f, _2368, 0.5f), _2368, _rndxMicroEdgeFade);
      }
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
    // RenoDX: >>> [Patch: ContactMicroShadowsLab]
    // Description: The previous code above runs when it is selected; otherwise its tuning is off
    //              and the rebuilt helper adds its shadow here, per colour channel.
    float3 _labMicro = _2368;
    if (MICRO_SHADOW_LAB_PREVIOUS == 0.f && _1508 > 0.0f) {
      float4 _labColor = ApplyContactMicroDetailShadowColor(_2368, _1508, float2(_61, _62), _116, _81);
      _labMicro = _labColor.rgb;
      _2368 = _labColor.a;
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsLab]
    _2369 = min(_1508, _2368);
    _2386 = float(saturate((half)(half(min(_1508, _labMicro.r) * float(_1162)))));
    _2387 = float(saturate((half)(half(min(_1508, _labMicro.g) * float(_1163)))));
    _2388 = float(saturate((half)(half(min(_1508, _labMicro.b) * float(_1164)))));
    _2389 = saturate((1.0f - _555) + (exp2(log2(saturate(_1495)) * 0.45454544f) * _555));  // [sem: expr_sat]
  }
  __3__38__0__1__g_shadowColorResultUAV[int2(_59, _60)] = float4((half)(half(_2386)), (half)(half(_2387)), (half)(half(_2388)), (half)(half(_2389)));
}
