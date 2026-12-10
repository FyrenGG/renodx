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

Texture2D<float> __3__36__0__0__g_nearFieldShadowDepth : register(t131, space36);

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

cbuffer __3__35__0__0__NearFieldShadowConstantBuffer : register(b45, space35) {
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
  int4 _34;
  int _35;
  int _36;
  int _37;
  int _38;
  int _44;
  int _48;
  uint _60;
  uint _61;
  float _62;
  float _63;
  float _67;
  float _68;
  float _71;
  float _74;
  uint _76;
  int _78;
  float _81;
  int _82;
  uint _84;
  float _100;
  float _101;
  float _102;
  float _104;
  float _105;
  float _106;
  float _107;
  bool _109;
  int _377;
  float _556;
  float _569;
  float _570;
  float _571;
  float _645;
  int _646;
  float _647;
  float _711;
  int _712;
  int _713;
  float _714;
  float _776;
  int _777;
  int _778;
  float _827;
  int _828;
  int _829;
  float _1010;
  float _1011;
  half _1012;
  half _1013;
  half _1014;
  float _1097;
  float _1098;
  float _1099;
  int _1277;
  int _1313;
  float _1327;
  float _1340;
  int _1341;
  float _1432;
  float _1433;
  float _1434;
  float _1436;
  int _1437;
  float _1477;
  float _1478;
  float _1521;
  float _1522;
  float _1523;
  float _1623;
  float _1639;
  int _1811;
  float _1817;
  float _1829;
  float _1838;
  float _1839;
  float _1840;
  float _1988;
  float _1989;
  float _1990;
  float _1991;
  float _1992;
  int _1993;
  int _1994;
  float _1995;
  float _1996;
  bool _2063;
  int _2070;
  float _2095;
  int _2115;
  float _2116;
  float _2140;
  float _2141;
  float _2142;
  float _2143;
  float _2144;
  float _2148;
  float _2157;
  float _2158;
  float _2159;
  float _2160;
  int _2161;
  float _2242;
  float _2244;
  float _2268;
  float _2344;
  float _2347;
  float _2351;
  float _2369;
  float _2370;
  float _2371;
  float _2372;
  float _112;
  float _115;
  float _116;
  float _117;
  float _119;
  float _120;
  float _121;
  float _122;
  float _124;
  float _125;
  float _126;
  float _127;
  float _129;
  float _130;
  float _131;
  float _132;
  float _134;
  float _135;
  float _136;
  float _137;
  float _153;
  float _154;
  float _155;
  float _156;
  float _158;
  int _169;
  int _171;
  bool _172;
  float _174;
  float _175;
  float _176;
  float _178;
  float _179;
  float _180;
  float _182;
  float _183;
  float _184;
  float _186;
  float _187;
  float _188;
  float _192;
  float _196;
  float _200;
  float _211;
  float _222;
  float _223;
  float _228;
  float _233;
  uint _244;
  uint _252;
  uint _260;
  uint _268;
  uint _276;
  uint _284;
  uint _292;
  uint _300;
  uint _308;
  uint _316;
  uint _324;
  uint _332;
  uint _340;
  uint _348;
  uint _356;
  uint _364;
  uint _382;
  float _389;
  float _395;
  float _396;
  float _398;
  float _401;
  float _402;
  float _405;
  float _407;
  float _409;
  float _410;
  float _415;
  float4 _419;
  float _424;
  float _429;
  float _431;
  float _438;
  float _444;
  float _445;
  float _448;
  float _449;
  float _454;
  float4 _456;
  float _465;
  float _467;
  float _474;
  float _481;
  float _482;
  float _485;
  float _486;
  float _491;
  float4 _493;
  float _502;
  float _504;
  float _511;
  float _518;
  float _519;
  float _522;
  float _523;
  float _528;
  float4 _530;
  float _539;
  float _541;
  float _548;
  float _559;
  bool _560;
  float _573;
  float _579;
  float _581;
  float _582;
  float _583;
  float _585;
  float _586;
  float _587;
  float _589;
  float _590;
  float _591;
  float _593;
  float _594;
  float _595;
  float _599;
  float _603;
  float _607;
  float _608;
  float _609;
  float _634;
  float _635;
  float _641;
  float _649;
  float _650;
  float _651;
  float _653;
  float _654;
  float _655;
  float _657;
  float _658;
  float _659;
  float _661;
  float _662;
  float _663;
  float _667;
  float _671;
  float _675;
  float _700;
  float _701;
  float _707;
  bool _715;
  float _718;
  float _720;
  float _721;
  float _722;
  float _723;
  float _724;
  float _725;
  float _727;
  float _728;
  float _729;
  float _730;
  float _731;
  float _732;
  float _734;
  float _735;
  float _736;
  float _738;
  float _739;
  float _740;
  float _742;
  float _743;
  float _744;
  float _746;
  float _747;
  float _748;
  float _752;
  float _756;
  float _760;
  float _761;
  float _762;
  float _780;
  float _781;
  float _782;
  float _783;
  float _784;
  float _785;
  float _787;
  float _788;
  float _789;
  float _791;
  float _792;
  float _793;
  float _795;
  float _796;
  float _797;
  float _799;
  float _800;
  float _801;
  float _805;
  float _809;
  float _813;
  float _830;
  float _831;
  uint _835;
  uint _836;
  int _838;
  float2 _848;
  float _851;
  uint _855;
  int _857;
  float2 _866;
  float _870;
  float _871;
  float _872;
  float _873;
  float _874;
  float _876;
  float _879;
  float _880;
  float _881;
  float _882;
  float _884;
  float _888;
  float _889;
  float _895;
  half4 _901;
  float _909;
  float _910;
  half4 _919;
  float _925;
  float _926;
  half _939;
  half _940;
  half _941;
  float _944;
  float _945;
  float _946;
  float _947;
  float _962;
  float _963;
  float _964;
  float _965;
  float _966;
  float _967;
  float _968;
  float _969;
  float _971;
  float _975;
  float _976;
  float _982;
  float _991;
  float _992;
  float _1003;
  float _1004;
  bool _1015;
  float _1017;
  float _1021;
  float _1022;
  float _1026;
  float _1033;
  bool _1034;
  float _1035;
  float _1036;
  float _1037;
  float _1040;
  float _1041;
  float _1042;
  float _1044;
  float _1045;
  float _1046;
  float _1048;
  float _1049;
  float _1050;
  float _1052;
  float _1053;
  float _1054;
  float _1069;
  float _1070;
  float _1071;
  float _1073;
  float _1074;
  float _1075;
  float _1077;
  float _1078;
  float _1079;
  float _1081;
  float _1082;
  float _1083;
  float _1112;
  float _1123;
  float _1124;
  float _1129;
  uint _1144;
  uint _1152;
  uint _1160;
  uint _1168;
  uint _1176;
  uint _1184;
  uint _1192;
  uint _1200;
  uint _1208;
  uint _1216;
  uint _1224;
  uint _1232;
  uint _1240;
  uint _1248;
  uint _1256;
  uint _1264;
  bool _1266;
  uint _1282;
  float _1295;
  float _1296;
  float _1298;
  float _1299;
  float _1300;
  float _1301;
  uint _1318;
  float _1321;
  float _1333;
  float _1334;
  float _1335;
  float _1337;
  int _1344;
  float _1353;
  float _1354;
  float _1370;
  int _1371;
  float _1375;
  float _1376;
  float _1377;
  float _1379;
  float _1380;
  float _1381;
  float _1383;
  float _1384;
  float _1385;
  float _1387;
  float _1388;
  float _1389;
  float _1404;
  float _1405;
  float _1406;
  float _1408;
  float _1409;
  float _1410;
  float _1412;
  float _1413;
  float _1414;
  float _1416;
  float _1417;
  float _1418;
  int _1440;
  float _1449;
  float _1450;
  float _1467;
  int _1468;
  float _1488;
  float _1491;
  int _1501;
  bool _1502;
  bool _1503;
  bool _1504;
  float _1505;
  float _1508;
  float _1512;
  float _1515;
  float _1516;
  float _1518;
  float _1519;
  int _1524;
  int _1528;
  uint _1534;
  int _1539;
  int _1544;
  int _1546;
  float _1547;
  float _1558;
  float _1559;
  float _1564;
  float _1579;
  float _1580;
  float _1584;
  float _1587;
  float _1590;
  float _1591;
  float _1593;
  float _1596;
  float _1597;
  float _1598;
  float _1599;
  float _1608;
  float _1612;
  float _1616;
  int _1617;
  float _1629;
  float _1651;
  bool _1652;
  float _1656;
  float _1667;
  uint _1678;
  uint _1686;
  uint _1694;
  uint _1702;
  uint _1710;
  uint _1718;
  uint _1726;
  uint _1734;
  uint _1742;
  uint _1750;
  uint _1758;
  uint _1766;
  uint _1774;
  uint _1782;
  uint _1790;
  uint _1798;
  float _1833;
  float _1841;
  float _1842;
  float _1843;
  float _1845;
  float _1847;
  float _1849;
  float _1851;
  float _1855;
  float _1858;
  float _1862;
  float _1866;
  float _1868;
  float _1869;
  float _1870;
  float _1871;
  float _1873;
  float _1874;
  float _1875;
  float _1876;
  float _1878;
  float _1879;
  float _1880;
  float _1881;
  float _1883;
  float _1884;
  float _1885;
  float _1886;
  float _1898;
  float _1902;
  float _1906;
  float _1907;
  float _1908;
  float _1924;
  float _1925;
  float _1926;
  float _1927;
  float _1931;
  float _1932;
  float _1935;
  float _1946;
  float _1947;
  float _1953;
  float _1954;
  float _1966;
  float _1967;
  float _1969;
  float _1971;
  float _1972;
  float _1979;
  float _1986;
  uint _2005;
  int _2007;
  float _2010;
  int _2011;
  bool _2012;
  float _2013;
  float _2015;
  float _2017;
  float _2020;
  bool _2024;
  int _2025;
  float _2097;
  float _2100;
  int _2145;
  bool _2165;
  float _2179;
  float _2180;
  float _2182;
  float _2183;
  float _2184;
  float _2185;
  float _2187;
  float _2188;
  float _2189;
  float _2190;
  float _2192;
  float _2193;
  float _2194;
  float _2195;
  float _2197;
  float _2198;
  float _2199;
  float _2200;
  float _2216;
  bool _2233;
  float _2269;
  int _2270;
  float _2292;
  float _2293;
  uint4 _2299;
  float _2305;
  float _2308;
  float _2312;
  float _2313;
  float _2314;
  float _2315;
  float _2352;
  int __loop_jump_target = -1;
  int _19[4];
  float _28[2];
  float _29[2];
  float _30[2];
  _34 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _35 = _34.x;
  _36 = _34.y;
  _37 = _34.z;
  _38 = _34.w;
  _19[0] = _35;
  _19[1] = _36;
  _19[2] = _37;
  _19[3] = _38;
  _44 = _19[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _48 = select((((int)(SV_GroupID.x) & 16) == 0), _44, ((uint)((uint)(_44)) >> 16));
  _60 = (uint)((uint)((int)((int)(((int)((uint)((uint)(_48)) << 2)) & 1020) | (int)((int)(SV_GroupID.x) & 3)) << 3)) + (uint)(SV_GroupThreadID.x);
  _61 = (uint)((uint)((int)((int)(((uint)((uint)(_48)) >> 6) & 1020) | (int)(((uint)(SV_GroupID.x) >> 2) & 3)) << 3)) + (uint)(SV_GroupThreadID.y);
  _62 = (float)((uint)((uint)(_60)));
  _63 = (float)((uint)((uint)(_61)));
  _67 = _bufferSizeAndInvSize.z;
  _68 = _bufferSizeAndInvSize.w;
  _71 = ((_67 * 2.0f) * (_62 + 0.5f)) + -1.0f;
  _74 = 1.0f - ((_68 * 2.0f) * (_63 + 0.5f));
  _76 = __3__36__0__0__g_depthStencil.Load(int3(_60, _61, 0));  // [sem: _3__36__0__0__g_depthStencil_load]
  _78 = (uint)((uint)(_76.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _81 = ((float)((uint)((uint)(_76.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _82 = _78 & 127;
  _84 = __3__36__0__0__g_sceneNormal.Load(int3(_60, _61, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
  _100 = min(1.0f, ((((float)((uint)((uint)(_84.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _101 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_84.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _102 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_84.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _104 = rsqrt(dot(float3(_100, _101, _102), float3(_100, _101, _102)));  // [sem: invLength]
  _105 = _104 * _100;
  _106 = _104 * _101;
  _107 = _104 * _102;
  _109 = (_81 == 1.0f);
  if (or((_81 < 1e-07f), _109)) {
    _112 = select(_109, 0.0f, 1.0f);
    _2369 = _112;
    _2370 = _112;
    _2371 = _112;
    _2372 = _112;  // [sem: expr_sat]
  } else {
    _115 = _nearFarProj.x;
    _116 = max(1e-07f, _81);
    _117 = _115 / _116;
    _119 = _invViewProjRelative[0].x;
    _120 = _invViewProjRelative[1].x;
    _121 = _invViewProjRelative[2].x;
    _122 = _invViewProjRelative[3].x;
    _124 = _invViewProjRelative[0].y;
    _125 = _invViewProjRelative[1].y;
    _126 = _invViewProjRelative[2].y;
    _127 = _invViewProjRelative[3].y;
    _129 = _invViewProjRelative[0].z;
    _130 = _invViewProjRelative[1].z;
    _131 = _invViewProjRelative[2].z;
    _132 = _invViewProjRelative[3].z;
    _134 = _invViewProjRelative[0].w;
    _135 = _invViewProjRelative[1].w;
    _136 = _invViewProjRelative[2].w;
    _137 = _invViewProjRelative[3].w;
    _153 = mad(_132, _116, mad(_127, _74, (_122 * _71))) + _137;
    _154 = (mad(_129, _116, mad(_124, _74, (_119 * _71))) + _134) / _153;
    _155 = (mad(_130, _116, mad(_125, _74, (_120 * _71))) + _135) / _153;
    _156 = (mad(_131, _116, mad(_126, _74, (_121 * _71))) + _136) / _153;
    _158 = rsqrt(dot(float3(_154, _155, _156), float3(_154, _155, _156)));  // [sem: invLength]
    _28[0] = 0.0f;
    _29[0] = 0.0f;
    _30[0] = 0.0f;
    _28[1] = 0.0f;
    _29[1] = 0.0f;
    _30[1] = 0.0f;
    _169 = _frameNumber.x;
    _171 = (int)(_82) + (int)(-51);
    _172 = ((uint)_171 < (uint)17);
    _174 = _terrainShadowProjRelativeTexScale[0].x;
    _175 = _terrainShadowProjRelativeTexScale[1].x;
    _176 = _terrainShadowProjRelativeTexScale[2].x;
    _178 = _terrainShadowProjRelativeTexScale[0].y;
    _179 = _terrainShadowProjRelativeTexScale[1].y;
    _180 = _terrainShadowProjRelativeTexScale[2].y;
    _182 = _terrainShadowProjRelativeTexScale[0].z;
    _183 = _terrainShadowProjRelativeTexScale[1].z;
    _184 = _terrainShadowProjRelativeTexScale[2].z;
    _186 = _terrainShadowProjRelativeTexScale[0].w;
    _187 = _terrainShadowProjRelativeTexScale[1].w;
    _188 = _terrainShadowProjRelativeTexScale[2].w;
    _192 = mad(_182, _156, mad(_178, _155, (_174 * _154))) + _186;
    _196 = mad(_183, _156, mad(_179, _155, (_175 * _154))) + _187;
    _200 = mad(_184, _156, mad(_180, _155, (_176 * _154))) + _188;
    if (saturate(_192) == _192) {
      if (and((_200 >= 0.0001f), and((_200 <= 1.0f), (saturate(_196) == _196)))) {
        _211 = (float)((uint)((uint)(_169)));
        _222 = (frac(((_211 * 92.0f) + _62) * 0.0078125f) * 128.0f) + -64.34062f;
        _223 = (frac(((_211 * 71.0f) + _63) * 0.0078125f) * 128.0f) + -72.46562f;
        _228 = frac(dot(float3((_222 * _222), (_223 * _223), (_223 * _222)), float3(20.390625f, 60.703125f, 2.4281209f)));
        _233 = _bufferSizeAndInvSize.x;
        _244 = (uint)((uint)((((int)((uint)((uint)((uint)(_169)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_169)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_169)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_63 * _233) + _62));
        _252 = (uint)((uint)((((int)((uint)((uint)((uint)(_244)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_244)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_244)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_169));
        _260 = (uint)((uint)((((int)((uint)((uint)((uint)(_252)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_252)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_252)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_244));
        _268 = (uint)((uint)((((int)((uint)((uint)((uint)(_260)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_260)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_260)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_252));
        _276 = (uint)((uint)((((int)((uint)((uint)((uint)(_268)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_268)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_268)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_260));
        _284 = (uint)((uint)((((int)((uint)((uint)((uint)(_276)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_276)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_276)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_268));
        _292 = (uint)((uint)((((int)((uint)((uint)((uint)(_284)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_284)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_284)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_276));
        _300 = (uint)((uint)((((int)((uint)((uint)((uint)(_292)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_292)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_292)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_284));
        _308 = (uint)((uint)((((int)((uint)((uint)((uint)(_300)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_300)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_300)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_292));
        _316 = (uint)((uint)((((int)((uint)((uint)((uint)(_308)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_308)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_308)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_300));
        _324 = (uint)((uint)((((int)((uint)((uint)((uint)(_316)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_316)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_316)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_308));
        _332 = (uint)((uint)((((int)((uint)((uint)((uint)(_324)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_324)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_324)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_316));
        _340 = (uint)((uint)((((int)((uint)((uint)((uint)(_332)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_332)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_332)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_324));
        _348 = (uint)((uint)((((int)((uint)((uint)((uint)(_340)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_340)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_340)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_332));
        _356 = (uint)((uint)((((int)((uint)((uint)((uint)(_348)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_348)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_348)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_340));
        _364 = (uint)((uint)((((int)((uint)((uint)((uint)(_356)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_356)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_356)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_348));
        if ((_356 & 16777215) == 0) {
          _377 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_364)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_364)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_364)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_356))));
        } else {
          _377 = _356;
        }
        _382 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_377)) * (uint)(48271))) & 16777215)))) * 3.8146377e-06f);
        _389 = frac((((float)((uint)((uint)(_382)))) * 0.015625f) + (((float)((uint)((uint)(((int)((uint)(_228 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f));
        _395 = (_389 * 2.0f) + -1.0f;
        _396 = (((float)((uint)((uint)(reversebits(_382) ^ ((int)((uint)(_228 * 2.8747837e+08f))))))) * 4.656613e-10f) + -1.0f;
        _398 = rsqrt(dot(float2(_395, _396), float2(_395, _396)));  // [sem: invLength]
        _401 = _jitterOffset[0].x;
        _402 = _jitterOffset[0].y;
        _405 = ((_389 * 0.0009765625f) + -0.00048828125f) * _398;
        _407 = (_396 * _398) * 0.00048828125f;
        _409 = (_405 * _401) + _192;
        _410 = (_407 * _402) + _196;
        _415 = frac((_409 * 1024.0f) + -0.5f);
        _419 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_409, _410));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _424 = _200 + -0.005f;
        _429 = select((_419.w > _424), 1.0f, 0.0f);
        _431 = select((_419.x > _424), 1.0f, 0.0f);
        _438 = ((select((_419.z > _424), 1.0f, 0.0f) - _429) * _415) + _429;
        _444 = _jitterOffset[1].x;
        _445 = _jitterOffset[1].y;
        _448 = (_444 * _405) + _192;
        _449 = (_445 * _407) + _196;
        _454 = frac((_448 * 1024.0f) + -0.5f);
        _456 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_448, _449));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _465 = select((_456.w > _424), 1.0f, 0.0f);
        _467 = select((_456.x > _424), 1.0f, 0.0f);
        _474 = ((select((_456.z > _424), 1.0f, 0.0f) - _465) * _454) + _465;
        _481 = _jitterOffset[2].x;
        _482 = _jitterOffset[2].y;
        _485 = (_481 * _405) + _192;
        _486 = (_482 * _407) + _196;
        _491 = frac((_485 * 1024.0f) + -0.5f);
        _493 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_485, _486));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _502 = select((_493.w > _424), 1.0f, 0.0f);
        _504 = select((_493.x > _424), 1.0f, 0.0f);
        _511 = ((select((_493.z > _424), 1.0f, 0.0f) - _502) * _491) + _502;
        _518 = _jitterOffset[3].x;
        _519 = _jitterOffset[3].y;
        _522 = (_518 * _405) + _192;
        _523 = (_519 * _407) + _196;
        _528 = frac((_522 * 1024.0f) + -0.5f);
        _530 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_522, _523));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _539 = select((_530.w > _424), 1.0f, 0.0f);
        _541 = select((_530.x > _424), 1.0f, 0.0f);
        _548 = ((select((_530.z > _424), 1.0f, 0.0f) - _539) * _528) + _539;
        _556 = ((((saturate((((((select((_456.y > _424), 1.0f, 0.0f) - _467) * _454) + _467) - _474) * frac((_449 * 1024.0f) + -0.5f)) + _474) + saturate((((((select((_419.y > _424), 1.0f, 0.0f) - _431) * _415) + _431) - _438) * frac((_410 * 1024.0f) + -0.5f)) + _438)) + saturate((((((select((_493.y > _424), 1.0f, 0.0f) - _504) * _491) + _504) - _511) * frac((_486 * 1024.0f) + -0.5f)) + _511)) + saturate((((((select((_530.y > _424), 1.0f, 0.0f) - _541) * _528) + _541) - _548) * frac((_523 * 1024.0f) + -0.5f)) + _548)) * 0.25f);
      } else {
        _556 = 1.0f;
      }
    } else {
      _556 = 1.0f;
    }
    _559 = min(max((_117 * 0.002f), 0.005f), 0.5f);
    _560 = ((uint)_171 > (uint)16);
    if (_560) {
      _569 = ((_559 * _105) + _154);
      _570 = ((_559 * _106) + _155);
      _571 = ((_559 * _107) + _156);
    } else {
      _569 = _154;
      _570 = _155;
      _571 = _156;
    }
    _573 = _dynmaicShadowSizeAndInvSize.y;
    _579 = sqrt(((_155 * _155) + (_154 * _154)) + (_156 * _156));
    _581 = _dynamicShadowProjRelativeTexScale[1][0].x;
    _582 = _dynamicShadowProjRelativeTexScale[1][1].x;
    _583 = _dynamicShadowProjRelativeTexScale[1][2].x;
    _585 = _dynamicShadowProjRelativeTexScale[1][0].y;
    _586 = _dynamicShadowProjRelativeTexScale[1][1].y;
    _587 = _dynamicShadowProjRelativeTexScale[1][2].y;
    _589 = _dynamicShadowProjRelativeTexScale[1][0].z;
    _590 = _dynamicShadowProjRelativeTexScale[1][1].z;
    _591 = _dynamicShadowProjRelativeTexScale[1][2].z;
    _593 = _dynamicShadowProjRelativeTexScale[1][0].w;
    _594 = _dynamicShadowProjRelativeTexScale[1][1].w;
    _595 = _dynamicShadowProjRelativeTexScale[1][2].w;
    _599 = mad(_589, _571, mad(_585, _570, (_581 * _569))) + _593;
    _603 = mad(_590, _571, mad(_586, _570, (_582 * _569))) + _594;
    _607 = mad(_591, _571, mad(_587, _570, (_583 * _569))) + _595;
    _608 = 4.0f / _573;
    _609 = 1.0f - _608;
    if (!or(or((!(_599 <= _609)), (!(_599 >= _608))), (!(_603 <= _609)))) {
      if (and((_579 < 128.0f), and((_607 >= -1.0f), and((_607 <= 1.0f), (_603 >= _608))))) {
        _634 = max(0.0f, ((abs((_599 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _635 = max(0.0f, ((abs((_603 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _28[1] = _599;
        _29[1] = _603;
        _30[1] = _607;
        _641 = _terrainNormalParams.y;
        _645 = select((_641 > 0.0f), 2e-05f, 8e-05f);
        _646 = 1;
        _647 = sqrt((_635 * _635) + (_634 * _634));
      } else {
        _645 = 0.0f;
        _646 = 0;
        _647 = 0.0f;
      }
    } else {
      _645 = 0.0f;
      _646 = 0;
      _647 = 0.0f;
    }
    _649 = _dynamicShadowProjRelativeTexScale[0][0].x;
    _650 = _dynamicShadowProjRelativeTexScale[0][1].x;
    _651 = _dynamicShadowProjRelativeTexScale[0][2].x;
    _653 = _dynamicShadowProjRelativeTexScale[0][0].y;
    _654 = _dynamicShadowProjRelativeTexScale[0][1].y;
    _655 = _dynamicShadowProjRelativeTexScale[0][2].y;
    _657 = _dynamicShadowProjRelativeTexScale[0][0].z;
    _658 = _dynamicShadowProjRelativeTexScale[0][1].z;
    _659 = _dynamicShadowProjRelativeTexScale[0][2].z;
    _661 = _dynamicShadowProjRelativeTexScale[0][0].w;
    _662 = _dynamicShadowProjRelativeTexScale[0][1].w;
    _663 = _dynamicShadowProjRelativeTexScale[0][2].w;
    _667 = mad(_657, _571, mad(_653, _570, (_649 * _569))) + _661;
    _671 = mad(_658, _571, mad(_654, _570, (_650 * _569))) + _662;
    _675 = mad(_659, _571, mad(_655, _570, (_651 * _569))) + _663;
    if (!or(or((!(_667 >= _608)), (!(_667 <= _609))), (!(_671 <= _609)))) {
      if (and((_579 < 128.0f), and((_675 >= -1.0f), and((_671 >= _608), (_675 <= 1.0f))))) {
        _700 = max(0.0f, ((abs((_667 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _701 = max(0.0f, ((abs((_671 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _28[0] = _667;
        _29[0] = _671;
        _30[0] = _675;
        _707 = _terrainNormalParams.y;
        _711 = select((_707 > 0.0f), 5e-06f, 2e-05f);
        _712 = 1;
        _713 = 0;
        _714 = sqrt((_701 * _701) + (_700 * _700));
      } else {
        _711 = _645;
        _712 = _646;
        _713 = _646;
        _714 = _647;
      }
    } else {
      _711 = _645;
      _712 = _646;
      _713 = _646;
      _714 = _647;
    }
    _715 = (_712 == 0);
    [branch]
    if (_715) {
      _718 = _shadowSizeAndInvSize.y;
      _720 = _viewPos.x;
      _721 = _viewPos.y;
      _722 = _viewPos.z;
      _723 = _720 + _569;
      _724 = _721 + _570;
      _725 = _722 + _571;
      _727 = _staticShadowPosition[1].x;
      _728 = _staticShadowPosition[1].y;
      _729 = _staticShadowPosition[1].z;
      _730 = _723 - _727;
      _731 = _724 - _728;
      _732 = _725 - _729;
      _734 = _shadowProjRelativeTexScale[1][0].x;
      _735 = _shadowProjRelativeTexScale[1][1].x;
      _736 = _shadowProjRelativeTexScale[1][2].x;
      _738 = _shadowProjRelativeTexScale[1][0].y;
      _739 = _shadowProjRelativeTexScale[1][1].y;
      _740 = _shadowProjRelativeTexScale[1][2].y;
      _742 = _shadowProjRelativeTexScale[1][0].z;
      _743 = _shadowProjRelativeTexScale[1][1].z;
      _744 = _shadowProjRelativeTexScale[1][2].z;
      _746 = _shadowProjRelativeTexScale[1][0].w;
      _747 = _shadowProjRelativeTexScale[1][1].w;
      _748 = _shadowProjRelativeTexScale[1][2].w;
      _752 = mad(_742, _732, mad(_738, _731, (_734 * _730))) + _746;
      _756 = mad(_743, _732, mad(_739, _731, (_735 * _730))) + _747;
      _760 = mad(_744, _732, mad(_740, _731, (_736 * _730))) + _748;
      _761 = 2.0f / _718;
      _762 = 1.0f - _761;
      if (!or(or((!(_752 <= _762)), (!(_752 >= _761))), (!(_756 <= _762)))) {
        if (and((_760 >= 0.0001f), and((_760 <= 1.0f), (_756 >= _761)))) {
          _28[1] = _752;
          _29[1] = _756;
          _30[1] = _760;
          _776 = 0.0002f;
          _777 = 1;
          _778 = 1;
        } else {
          _776 = _711;
          _777 = 0;
          _778 = _713;
        }
      } else {
        _776 = _711;
        _777 = 0;
        _778 = _713;
      }
      _780 = _staticShadowPosition[0].x;
      _781 = _staticShadowPosition[0].y;
      _782 = _staticShadowPosition[0].z;
      _783 = _723 - _780;
      _784 = _724 - _781;
      _785 = _725 - _782;
      _787 = _shadowProjRelativeTexScale[0][0].x;
      _788 = _shadowProjRelativeTexScale[0][1].x;
      _789 = _shadowProjRelativeTexScale[0][2].x;
      _791 = _shadowProjRelativeTexScale[0][0].y;
      _792 = _shadowProjRelativeTexScale[0][1].y;
      _793 = _shadowProjRelativeTexScale[0][2].y;
      _795 = _shadowProjRelativeTexScale[0][0].z;
      _796 = _shadowProjRelativeTexScale[0][1].z;
      _797 = _shadowProjRelativeTexScale[0][2].z;
      _799 = _shadowProjRelativeTexScale[0][0].w;
      _800 = _shadowProjRelativeTexScale[0][1].w;
      _801 = _shadowProjRelativeTexScale[0][2].w;
      _805 = mad(_795, _785, mad(_791, _784, (_787 * _783))) + _799;
      _809 = mad(_796, _785, mad(_792, _784, (_788 * _783))) + _800;
      _813 = mad(_797, _785, mad(_793, _784, (_789 * _783))) + _801;
      if (!or(or((!(_805 >= _761)), (!(_805 <= _762))), (!(_809 <= _762)))) {
        if (and((_813 >= 0.0001f), and((_809 >= _761), (_813 <= 1.0f)))) {
          _28[0] = _805;
          _29[0] = _809;
          _30[0] = _813;
          _827 = 0.0002f;
          _828 = 1;
          _829 = 0;
        } else {
          _827 = _776;
          _828 = _777;
          _829 = _778;
        }
      } else {
        _827 = _776;
        _828 = _777;
        _829 = _778;
      }
    } else {
      _827 = _711;
      _828 = 1;
      _829 = _713;
    }
    _830 = _bufferSizeAndInvSize.x;
    _831 = _bufferSizeAndInvSize.y;
    _835 = (uint)((uint)(_169)) << 1;
    _836 = (uint)((uint)(_835)) + (uint)(51);
    _838 = (uint)((uint)(_836)) >> 5;
    _848 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_838)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_838)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_836 & 31), 0));
    _851 = (float)((uint)((uint)(_829)));
    _855 = (uint)((uint)((int)(_835) | (int)(1))) + (uint)(51);
    _857 = (uint)((uint)(_855)) >> 5;
    _866 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_857)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_857)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_855 & 30), 0));
    [branch]
    if (_715) {
      _962 = _shadowSizeAndInvSize.z;
      _963 = _shadowSizeAndInvSize.w;
      _964 = _28[min((uint)(_829), 1u)];
      _965 = _29[min((uint)(_829), 1u)];
      _966 = _30[min((uint)(_829), 1u)];
      _967 = _962 * 2.0f;
      _968 = _963 * 2.0f;
      _969 = _962 * 4.0f;
      _971 = _963 * 4.0f;
      _975 = ((_969 * _848.x) - _967) + _964;
      _976 = ((_971 * _848.y) - _968) + _965;
      _982 = _966 - _827;
      _991 = ((_969 * _866.x) - _967) + _964;
      _992 = ((_971 * _866.y) - _968) + _965;
      _1003 = (saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_991, _992, _851), _982)).x)) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_975, _976, _851), _982)).x))) * 0.5f;
      _1004 = (max(0.0f, (_966 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_991, _992, _851), 0.0f))).x))) + max(0.0f, (_966 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_975, _976, _851), 0.0f))).x)))) * 0.5f;
      _1010 = saturate(_1003 * _1003);  // [sem: expr_sat]
      _1011 = saturate(_1004 * _1004);  // [sem: expr_sat]
      _1012 = 1.0h;
      _1013 = 1.0h;
      _1014 = 1.0h;
    } else {
      _870 = _dynmaicShadowSizeAndInvSize.z;
      _871 = _dynmaicShadowSizeAndInvSize.w;
      _872 = _28[min((uint)(_829), 1u)];
      _873 = _29[min((uint)(_829), 1u)];
      _874 = _30[min((uint)(_829), 1u)];
      _876 = select((_829 == 0), 2.5f, 1.0f);
      _879 = select(_172, (_876 * 0.75f), _876) * 0.66f;
      _880 = _879 * _870;
      _881 = _879 * _871;
      _882 = _880 * 2.0f;
      _884 = _881 * 2.0f;
      _888 = _872 + ((_882 * _848.x) - _880);
      _889 = _873 + ((_884 * _848.y) - _881);
      _895 = _874 - _827;
      _901 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_888, _889, _851), 0.0f);
      _909 = _872 + ((_866.x * _882) - _880);
      _910 = _873 + ((_866.y * _884) - _881);
      _919 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_909, _910, _851), 0.0f);
      _925 = (saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_909, _910, _851), _895)).x)) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_888, _889, _851), _895)).x))) * 0.5f;
      _926 = (max(0.0f, (_874 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_909, _910, _851), 0.0f))).x))) + max(0.0f, (_874 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_888, _889, _851), 0.0f))).x)))) * 0.5f;
      _939 = half(float(((half)((half)(_919.x) * 2.0h)) + (half)(_901.x)) * 0.33333334f);
      _940 = half(float(((half)((half)(_919.y) * 2.0h)) + (half)(_901.y)) * 0.33333334f);
      _941 = half(float(((half)((half)(_919.z) * 2.0h)) + (half)(_901.z)) * 0.33333334f);
      if (_829 == 1) {
        _944 = float(_939);
        _945 = float(_940);
        _946 = float(_941);
        _947 = -0.0f - _714;
        _1010 = _925;  // [sem: expr_sat]
        _1011 = _926;  // [sem: expr_sat]
        _1012 = (half)(half((_944 + _714) + (_944 * _947)));
        _1013 = (half)(half((_945 + _714) + (_945 * _947)));
        _1014 = (half)(half((_946 + _714) + (_946 * _947)));
      } else {
        _1010 = _925;  // [sem: expr_sat]
        _1011 = _926;  // [sem: expr_sat]
        _1012 = _939;
        _1013 = _940;
        _1014 = _941;
      }
    }
    _1015 = (_828 != 0);
    _1017 = min(_556, select(_1015, _1010, 1.0f));
    _1021 = select((_712 != 0), select(_1015, (_1011 * 400.0f), 4e+06f), 1.0f);
    _1022 = _1021 + 0.98f;
    if (_172) {
      _1026 = _nearFieldShadowFlag.x;
      [branch]
      if (_1026 > 0.0f) {
        _1033 = _shadowAOParams.w;
        _1034 = (_1033 > 0.0f);
        _1035 = _154 + (_105 * 0.001f);
        _1036 = _155 + (_106 * 0.001f);
        _1037 = _156 + (_107 * 0.001f);
        if (_1034) {
          _1040 = _nearFieldShadowViewProjCompacted[0].x;
          _1041 = _nearFieldShadowViewProjCompacted[1].x;
          _1042 = _nearFieldShadowViewProjCompacted[2].x;
          _1044 = _nearFieldShadowViewProjCompacted[0].y;
          _1045 = _nearFieldShadowViewProjCompacted[1].y;
          _1046 = _nearFieldShadowViewProjCompacted[2].y;
          _1048 = _nearFieldShadowViewProjCompacted[0].z;
          _1049 = _nearFieldShadowViewProjCompacted[1].z;
          _1050 = _nearFieldShadowViewProjCompacted[2].z;
          _1052 = _nearFieldShadowViewProjCompacted[0].w;
          _1053 = _nearFieldShadowViewProjCompacted[1].w;
          _1054 = _nearFieldShadowViewProjCompacted[2].w;
          _1097 = (mad(_1048, _1037, mad(_1044, _1036, (_1040 * _1035))) + _1052);
          _1098 = (mad(_1049, _1037, mad(_1045, _1036, (_1041 * _1035))) + _1053);
          _1099 = (mad(_1050, _1037, mad(_1046, _1036, (_1042 * _1035))) + _1054);
        } else {
          _1069 = _nearFieldShadowViewProj[0].x;
          _1070 = _nearFieldShadowViewProj[1].x;
          _1071 = _nearFieldShadowViewProj[2].x;
          _1073 = _nearFieldShadowViewProj[0].y;
          _1074 = _nearFieldShadowViewProj[1].y;
          _1075 = _nearFieldShadowViewProj[2].y;
          _1077 = _nearFieldShadowViewProj[0].z;
          _1078 = _nearFieldShadowViewProj[1].z;
          _1079 = _nearFieldShadowViewProj[2].z;
          _1081 = _nearFieldShadowViewProj[0].w;
          _1082 = _nearFieldShadowViewProj[1].w;
          _1083 = _nearFieldShadowViewProj[2].w;
          _1097 = (mad(_1077, _1037, mad(_1073, _1036, (_1069 * _1035))) + _1081);
          _1098 = (mad(_1078, _1037, mad(_1074, _1036, (_1070 * _1035))) + _1082);
          _1099 = (mad(_1079, _1037, mad(_1075, _1036, (_1071 * _1035))) + _1083);
        }
        if (!or(or(or((_1097 < -1.0f), (_1097 > 1.0f)), or((_1098 < -1.0f), (_1098 > 1.0f))), or((_1099 < 0.0f), (_1099 > 1.0f)))) {
          _1112 = (float)((uint)((uint)(_169)));
          _1123 = (frac(((_1112 * 92.0f) + _62) * 0.0078125f) * 128.0f) + -64.34062f;
          _1124 = (frac(((_1112 * 71.0f) + _63) * 0.0078125f) * 128.0f) + -72.46562f;
          _1129 = frac(dot(float3((_1123 * _1123), (_1124 * _1124), (_1124 * _1123)), float3(20.390625f, 60.703125f, 2.4281209f)));
          _1144 = (uint)((uint)((((int)((uint)((uint)((uint)(_169)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_169)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_169)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_63 * _830) + _62));
          _1152 = (uint)((uint)((((int)((uint)((uint)((uint)(_1144)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1144)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1144)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_169));
          _1160 = (uint)((uint)((((int)((uint)((uint)((uint)(_1152)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1152)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1152)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1144));
          _1168 = (uint)((uint)((((int)((uint)((uint)((uint)(_1160)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1160)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1160)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1152));
          _1176 = (uint)((uint)((((int)((uint)((uint)((uint)(_1168)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1168)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1168)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1160));
          _1184 = (uint)((uint)((((int)((uint)((uint)((uint)(_1176)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1176)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1176)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1168));
          _1192 = (uint)((uint)((((int)((uint)((uint)((uint)(_1184)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1184)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1184)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1176));
          _1200 = (uint)((uint)((((int)((uint)((uint)((uint)(_1192)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1192)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1192)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1184));
          _1208 = (uint)((uint)((((int)((uint)((uint)((uint)(_1200)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1200)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1200)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1192));
          _1216 = (uint)((uint)((((int)((uint)((uint)((uint)(_1208)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1208)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1208)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1200));
          _1224 = (uint)((uint)((((int)((uint)((uint)((uint)(_1216)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1216)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1216)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1208));
          _1232 = (uint)((uint)((((int)((uint)((uint)((uint)(_1224)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1224)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1224)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1216));
          _1240 = (uint)((uint)((((int)((uint)((uint)((uint)(_1232)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1232)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1232)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1224));
          _1248 = (uint)((uint)((((int)((uint)((uint)((uint)(_1240)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1240)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1240)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1232));
          _1256 = (uint)((uint)((((int)((uint)((uint)((uint)(_1248)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1248)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1248)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1240));
          _1264 = (uint)((uint)((((int)((uint)((uint)((uint)(_1256)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1256)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1256)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1248));
          _1266 = ((_1256 & 16777215) == 0);
          if (_1266) {
            _1277 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1264)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1264)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1264)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1256))));
          } else {
            _1277 = _1256;
          }
          _1282 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_1277)) * (uint)(48271))) & 16777215)))) * 3.8146377e-06f);
          _1295 = (frac((((float)((uint)((uint)(_1282)))) * 0.015625f) + (((float)((uint)((uint)(((int)((uint)(_1129 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f)) * 2.0f) + -1.0f;
          _1296 = (((float)((uint)((uint)(reversebits(_1282) ^ ((int)((uint)(_1129 * 2.8747837e+08f))))))) * 4.656613e-10f) + -1.0f;
          _1298 = rsqrt(dot(float2(_1295, _1296), float2(_1295, _1296)));  // [sem: invLength]
          _1299 = _1298 * _1295;
          _1300 = _1296 * _1298;
          _1301 = -0.0f - _1300;
          if (_1266) {
            _1313 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1264)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1264)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1264)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1256))));
          } else {
            _1313 = _1256;
          }
          _1318 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_1313)) * (uint)(48271))) & 16777215)))) * 9.5307826e-07f);
          if (_1034) {
            _1321 = _nearFieldShadowBoundsMax.w;
            _1327 = max(3.0517578e-05f, (min(0.0003f, (_1321 * 0.00048828125f)) / _1321));
          } else {
            _1327 = 0.00048828125f;
          }
          _1340 = 0.0f;
          _1341 = 0;
          while(true) {
            _1344 = ((int)((uint)((uint)((uint)(_1341)) << 2) + (uint)((uint)(_1318)))) & 15;
            _1353 = (_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1344)) * (uint)(2))))), 31u)]) * _1327;
            _1354 = (_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1344)) * (uint)(2))))), 31u)]) * _1327;
            _1370 = (1.0f - ((__3__36__0__0__g_nearFieldShadowDepth.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float2((((_1097 * 0.5f) + 0.5f) + mad(_1300, _1354, (_1353 * _1299))), ((0.5f - (_1098 * 0.5f)) + mad(_1299, _1354, (_1353 * _1301)))), (_1099 + -4e-05f))).x)) + _1340;
            _1371 = (int)(_1341) + (int)(1);
            if (!(_1371 == 4)) {
              _1340 = _1370;
              _1341 = _1371;
              continue;
            }
            break;
            break;
          }
          _1333 = _154 - (_105 * 0.012f);
          _1334 = _155 - (_106 * 0.012f);
          _1335 = _156 - (_107 * 0.012f);
          _1337 = _shadowAOParams.w;
          if (_1337 > 0.0f) {
            _1375 = _nearFieldShadowViewProjCompacted[0].x;
            _1376 = _nearFieldShadowViewProjCompacted[1].x;
            _1377 = _nearFieldShadowViewProjCompacted[2].x;
            _1379 = _nearFieldShadowViewProjCompacted[0].y;
            _1380 = _nearFieldShadowViewProjCompacted[1].y;
            _1381 = _nearFieldShadowViewProjCompacted[2].y;
            _1383 = _nearFieldShadowViewProjCompacted[0].z;
            _1384 = _nearFieldShadowViewProjCompacted[1].z;
            _1385 = _nearFieldShadowViewProjCompacted[2].z;
            _1387 = _nearFieldShadowViewProjCompacted[0].w;
            _1388 = _nearFieldShadowViewProjCompacted[1].w;
            _1389 = _nearFieldShadowViewProjCompacted[2].w;
            _1432 = (mad(_1383, _1335, mad(_1379, _1334, (_1375 * _1333))) + _1387);
            _1433 = (mad(_1384, _1335, mad(_1380, _1334, (_1376 * _1333))) + _1388);
            _1434 = (mad(_1385, _1335, mad(_1381, _1334, (_1377 * _1333))) + _1389);
          } else {
            _1404 = _nearFieldShadowViewProj[0].x;
            _1405 = _nearFieldShadowViewProj[1].x;
            _1406 = _nearFieldShadowViewProj[2].x;
            _1408 = _nearFieldShadowViewProj[0].y;
            _1409 = _nearFieldShadowViewProj[1].y;
            _1410 = _nearFieldShadowViewProj[2].y;
            _1412 = _nearFieldShadowViewProj[0].z;
            _1413 = _nearFieldShadowViewProj[1].z;
            _1414 = _nearFieldShadowViewProj[2].z;
            _1416 = _nearFieldShadowViewProj[0].w;
            _1417 = _nearFieldShadowViewProj[1].w;
            _1418 = _nearFieldShadowViewProj[2].w;
            _1432 = (mad(_1412, _1335, mad(_1408, _1334, (_1404 * _1333))) + _1416);
            _1433 = (mad(_1413, _1335, mad(_1409, _1334, (_1405 * _1333))) + _1417);
            _1434 = (mad(_1414, _1335, mad(_1410, _1334, (_1406 * _1333))) + _1418);
          }
          _1436 = 0.0f;
          _1437 = 0;
          while(true) {
            _1440 = ((int)((uint)((uint)((uint)(_1437)) << 2) + (uint)((uint)(_1318)))) & 15;
            _1449 = (_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1440)) * (uint)(2))))), 31u)]) * _1327;
            _1450 = (_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1440)) * (uint)(2))))), 31u)]) * _1327;
            _1467 = max(0.0f, (_1434 - ((__3__36__0__0__g_nearFieldShadowDepth.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_1432 * 0.5f) + 0.5f) + mad(_1300, _1450, (_1449 * _1299))), ((0.5f - (_1433 * 0.5f)) + mad(_1299, _1450, (_1449 * _1301)))), 0.0f)).x))) + _1436;
            _1468 = (int)(_1437) + (int)(1);
            if (!(_1468 == 4)) {
              _1436 = _1467;
              _1437 = _1468;
              continue;
            }
            break;
            break;
          }
          _1477 = min(_1017, (_1370 * 0.25f));
          _1478 = max((select(_172, _1022, _1021) + -0.98f), max(0.002f, (_1467 * 25.0f)));
        } else {
          _1477 = _1017;
          _1478 = _1022;
        }
      } else {
        _1477 = _1017;
        _1478 = _1022;
      }
    } else {
      _1477 = _1017;
      _1478 = _1021;
    }
    _1488 = _shadowAOParams.x;
    _1491 = (_1477 - (_1488 * _1477)) + _1488;
    [branch]
    if (_1491 > 0.0f) {
      _1501 = _78 & 126;
      _1502 = (_1501 == 64);
      _1503 = (_82 == 66);
      _1504 = or(_1502, _1503);
      _1505 = select(_1504, 2.0f, 4.0f);
      _1508 = _sunDirection.y;
      bool __branch_chain_1500;
      if (_1508 > 0.0f) {
        __branch_chain_1500 = true;
      } else {
        _1512 = _moonDirection.y;
        if (_1508 > _1512) {
          __branch_chain_1500 = true;
        } else {
          __branch_chain_1500 = false;
        }
      }
      if (__branch_chain_1500) {
        _1515 = _sunDirection.x;
        _1516 = _sunDirection.z;
        _1521 = _1515;
        _1522 = _1508;
        _1523 = _1516;
      } else {
        _1518 = _moonDirection.x;
        _1519 = _moonDirection.z;
        _1521 = _1518;
        _1522 = _1512;
        _1523 = _1519;
      }
      _1524 = _60 & 3;
      _1528 = _61 & 3;
      _1534 = (uint)((uint)((uint)(_169)) * (uint)(1551)) + (uint)((uint)((int)(((int)((int)((int)(_1528) << 1) | (int)(_1528)) << 1) & 10) | (int)(((int)((int)(_1524) << 1) | (int)(_1524)) & 5)));
      _1539 = (int)(((int)((uint)((uint)(_1534)) << 2)) & -858993460) | (int)(((uint)((uint)(_1534)) >> 2) & 858993459);
      _1544 = (int)(((int)((uint)((uint)(_1539)) << 1)) & 10) | (int)(((uint)((uint)(_1539)) >> 1) & 21);
      _1546 = _frameNumber.x;
      _1547 = (float)((uint)((uint)(_1546)));
      _1558 = (frac(((_1547 * 92.0f) + _62) * 0.0078125f) * 128.0f) + -64.34062f;
      _1559 = (frac(((_1547 * 71.0f) + _63) * 0.0078125f) * 128.0f) + -72.46562f;
      _1564 = frac(dot(float3((_1558 * _1558), (_1559 * _1559), (_1559 * _1558)), float3(20.390625f, 60.703125f, 2.4281209f)));
      _1579 = _shadowAOParams.z;
      _1580 = frac((((float)((uint)((uint)(((int)((uint)(_1564 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_1544)))) * 0.03125f)) * 6.2831855f;
      _1584 = (((1.0f - _1579) * 2.3283064e-10f) * ((float)((uint)((uint)(reversebits(_1544) ^ ((int)((uint)(_1564 * 2.8747837e+08f)))))))) + _1579;
      _1587 = sqrt(1.0f - (_1584 * _1584));
      _1590 = cos(_1580) * _1587;
      _1591 = sin(_1580) * _1587;
      _1593 = select((_1523 >= 0.0f), 1.0f, -1.0f);
      _1596 = -0.0f - (1.0f / (_1593 + _1523));
      _1597 = _1522 * _1596;
      _1598 = _1597 * _1521;
      _1599 = _1593 * _1521;
      _1608 = mad(_1584, _1521, mad(_1591, _1598, ((((_1599 * _1521) * _1596) + 1.0f) * _1590)));
      _1612 = mad(_1584, _1522, mad(_1591, (_1593 + (_1597 * _1522)), ((_1590 * _1593) * _1598)));
      _1616 = mad(_1584, _1523, mad(_1591, (-0.0f - _1522), (-0.0f - (_1599 * _1590))));
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla contact-shadow ray direction is the sun/moon direction rotated onto a
      //              randomly sampled cone that changes every frame, which the shadow denoiser is expected
      //              to resolve. Contact Micro Shadows adds extra sub-pixel occlusion on top of this march,
      //              and the per-frame cone wobble makes that added detail crawl and shimmer between frames.
      //              While any Contact Micro Shadows quality level is active this substitutes the unrotated
      //              light direction so the added detail is temporally stable; with the feature Off the
      //              vanilla jittered direction is left untouched.
      if (CONTACT_SHADOW_STABLE_DIRECTION == 1.f) {
        _1608 = _1521;
        _1612 = _1522;
        _1616 = _1523;
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _1617 = select(_1502, 10, 2);
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      // Description: The game's sample count is also its unit for the ray's shortest length (a step is never under
      //              one pixel), the first sample's distance and the hit fade. With the raised count those units
      //              shrank: rays shorter than the count were stretched to it and every pixel's first sample sat
      //              on its neighbouring texel, a one-pixel depth test that the per-frame jitter flips on stone
      //              relief. The raised count now only adds samples between the game's own, at most one per
      //              pixel of ray, and the start and fade stay in the game's steps. Off with Displaced Surface
      //              Flicker Fix off; with the tuning off the count is the game's and nothing changes.
      int _rndxMarchNativeCount = _1617;
      float _rndxMarchUnit = 1.0f;
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla screen-space contact-shadow ray takes only 2 or 10 march steps depending
      //              on the material class, which undersamples thin and small occluders and leaves gaps in
      //              the contact darkening. While a Contact Micro Shadows quality level is active this
      //              raises the step count toward 16 in proportion to the selected quality; with the
      //              feature Off the vanilla step count is used unchanged.
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f) {
        _1617 = (int)(lerp(float(_1617), 16.0f, CONTACT_SHADOW_MARCH_BLEND) + 0.5f);
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_172) {
        _1623 = min(0.5f, ((_117 * 0.0025f) + 0.25f));
      } else {
        _1623 = 1.0f;
      }
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Sets how far along the light direction the contact shadow is allowed to march.
      //              Vanilla caps this path at a 0.01 world-space reach, which is too short to pick up
      //              contact occlusion from anything larger than immediate sub-pixel detail. The lerp
      //              extends the reach toward 0.05 in proportion to the Contact Micro Shadows quality; at
      //              the Off value the lerp returns the vanilla 0.01 exactly, leaving the march unchanged.
      _1629 = ((abs(_1522) * (select(_1504, 12.0f, 2.0f) - _1505)) + _1505) * select(_172, lerp(0.01f, 0.05f, CONTACT_SHADOW_REACH_BLEND), 0.1f);
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_172) {
        _1639 = max((_117 * select(or((_82 == 40), ((uint)((int)(_82) + (int)(-11)) < (uint)9)), 0.008f, 0.03f)), _1629);
      } else {
        _1639 = _1629;
      }
      _1651 = _terrainNormalParams.z;
      _1652 = (_1651 > 0.0f);
      if (_1652) {
        _1656 = (float)((uint)((uint)(((int)((uint)((uint)(_1546)) * (uint)(73))) & 255)));
        _1817 = frac(frac(dot(float2(((_1656 * 32.665f) + _62), ((_1656 * 11.815f) + _63)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
      } else {
        _1667 = _bufferSizeAndInvSize.x;
        _1678 = (uint)((uint)((_1667 * _63) + _62)) + (uint)((uint)((((int)((uint)((uint)((uint)(_1546)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1546)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_1546)) >> 5) + (int)(-939442524))));
        _1686 = (uint)((uint)((((int)((uint)((uint)((uint)(_1678)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1678)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1678)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1546));
        _1694 = (uint)((uint)((((int)((uint)((uint)((uint)(_1686)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1686)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1686)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1678));
        _1702 = (uint)((uint)((((int)((uint)((uint)((uint)(_1694)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1694)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1694)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1686));
        _1710 = (uint)((uint)((((int)((uint)((uint)((uint)(_1702)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1702)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1702)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1694));
        _1718 = (uint)((uint)((((int)((uint)((uint)((uint)(_1710)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1710)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1710)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1702));
        _1726 = (uint)((uint)((((int)((uint)((uint)((uint)(_1718)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1718)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1718)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1710));
        _1734 = (uint)((uint)((((int)((uint)((uint)((uint)(_1726)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1726)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1726)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1718));
        _1742 = (uint)((uint)((((int)((uint)((uint)((uint)(_1734)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1734)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1734)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1726));
        _1750 = (uint)((uint)((((int)((uint)((uint)((uint)(_1742)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1742)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1742)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1734));
        _1758 = (uint)((uint)((((int)((uint)((uint)((uint)(_1750)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1750)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1750)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1742));
        _1766 = (uint)((uint)((((int)((uint)((uint)((uint)(_1758)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1758)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1758)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1750));
        _1774 = (uint)((uint)((((int)((uint)((uint)((uint)(_1766)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1766)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1766)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1758));
        _1782 = (uint)((uint)((((int)((uint)((uint)((uint)(_1774)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1774)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1774)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1766));
        _1790 = (uint)((uint)((((int)((uint)((uint)((uint)(_1782)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1782)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1782)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1774));
        _1798 = (uint)((uint)((((int)((uint)((uint)((uint)(_1790)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1790)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1790)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1782));
        if ((_1790 & 16777215) == 0) {
          _1811 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1798)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1798)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1798)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1790))));
        } else {
          _1811 = _1790;
        }
        _1817 = (((float)((uint)((uint)(((int)((uint)((uint)(_1811)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f);
      }
      if (and((_82 == 15), (!or(_1503, and((_82 != 15), ((uint)((int)(_82) + (int)(-12)) < (uint)7)))))) {
        // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
        // Description: The contact ray's first sample is offset by a per-pixel random value scaled by this
        //              factor, so neighbouring pixels start at different distances and the march dithers
        //              instead of banding. On this depth-faded material branch vanilla scales the random by
        //              up to 10 units, which pushes the first sample past small nearby occluders and loses
        //              their contact darkening entirely. The lerp pulls the start scale toward 2 as the
        //              Contact Micro Shadows quality rises; at the Off value it returns the vanilla scale
        //              exactly.
        _1829 = ((lerp((10.0f - (saturate(_117 * 0.001f) * 9.0f)), 2.0f, CONTACT_SHADOW_START_BLEND)) * _1817);
        // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      } else {
        _1829 = _1817;
      }
      if (!_1652) {
        _1833 = saturate(_117 * 0.0625f) * 0.05f;
        _1838 = (_1833 * _105);
        _1839 = (_1833 * _106);
        _1840 = (_1833 * _107);
      } else {
        _1838 = 0.0f;
        _1839 = 0.0f;
        _1840 = 0.0f;
      }
      _1841 = _1838 + _154;
      _1842 = _1839 + _155;
      _1843 = _1840 + _156;
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Seeds the contact-shadow ray carriers with the dominant light direction and the
      //              world-space march origin the native contact path just computed. Runs on the main
      //              path of the native shadow-evaluation gate, so the carriers hold the native values
      //              on every path that can reach the micro detail helper call (which is gated on the
      //              same condition). This block only copies values and changes no native result.
      _rndxMicroDirX = _1521;
      _rndxMicroDirY = _1522;
      _rndxMicroDirZ = _1523;
      _rndxMicroWorldPosX = _1841;
      _rndxMicroWorldPosY = _1842;
      _rndxMicroWorldPosZ = _1843;
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _1845 = _viewRelative[2].x;
      _1847 = _viewRelative[2].y;
      _1849 = _viewRelative[2].z;
      _1851 = _viewRelative[2].w;
      _1855 = mad(_1849, _1843, mad(_1847, _1842, (_1845 * _1841))) + _1851;
      _1858 = mad(_1849, _1616, mad(_1847, _1612, (_1845 * _1608)));
      _1862 = _nearFarProj.x;
      _1866 = select((((_1858 * _1639) + _1855) < _1862), ((_1862 - _1855) / _1858), _1639);
      _1868 = _viewProjRelative[0].x;
      _1869 = _viewProjRelative[1].x;
      _1870 = _viewProjRelative[2].x;
      _1871 = _viewProjRelative[3].x;
      _1873 = _viewProjRelative[0].y;
      _1874 = _viewProjRelative[1].y;
      _1875 = _viewProjRelative[2].y;
      _1876 = _viewProjRelative[3].y;
      _1878 = _viewProjRelative[0].z;
      _1879 = _viewProjRelative[1].z;
      _1880 = _viewProjRelative[2].z;
      _1881 = _viewProjRelative[3].z;
      _1883 = _viewProjRelative[0].w;
      _1884 = _viewProjRelative[1].w;
      _1885 = _viewProjRelative[2].w;
      _1886 = _viewProjRelative[3].w;
      _1898 = mad(_1880, _1843, mad(_1875, _1842, (_1870 * _1841))) + _1885;
      _1902 = mad(_1881, _1843, mad(_1876, _1842, (_1871 * _1841))) + _1886;
      _1906 = (_1866 * _1608) + _1841;
      _1907 = (_1866 * _1612) + _1842;
      _1908 = (_1866 * _1616) + _1843;
      _1924 = mad(_1881, _1908, mad(_1876, _1907, (_1871 * _1906))) + _1886;
      _1925 = (mad(_1878, _1843, mad(_1873, _1842, (_1868 * _1841))) + _1883) / _1902;
      _1926 = (mad(_1879, _1843, mad(_1874, _1842, (_1869 * _1841))) + _1884) / _1902;
      _1927 = _1898 / _1902;
      _1931 = ((mad(_1878, _1908, mad(_1873, _1907, (_1868 * _1906))) + _1883) / _1924) - _1925;
      _1932 = ((mad(_1879, _1908, mad(_1874, _1907, (_1869 * _1906))) + _1884) / _1924) - _1926;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      if (DISPLACED_DEPTH_FLICKER_FIX != 0.f && _1617 > _rndxMarchNativeCount) {
        float _rndxRayPx = max(((_830 * 0.5f) * abs(_1931)), ((_831 * 0.5f) * abs(_1932)));
        _1617 = (int)clamp(floor(_rndxRayPx), float(_rndxMarchNativeCount), float(_1617));
        _rndxMarchUnit = float(_rndxMarchNativeCount) / float(_1617);
      }
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _1935 = 1.0f / ((float)((uint)((uint)(_1617))));
      _1946 = max(_1935, (1.0f / min(1.0f, (max(((_830 * 0.5f) * abs(_1931)), ((_831 * 0.5f) * abs(_1932))) * _1935))));
      _1947 = _1946 * (((mad(_1880, _1908, mad(_1875, _1907, (_1870 * _1906))) + _1885) / _1924) - _1927);
      _1953 = _proj[2].z;
      _1954 = _proj[3].z;
      _1966 = ((_1623 * 0.5f) * max(abs(_1947), (_1927 - ((mad(_1953, _117, 0.0f) + _1898) / (mad(_1954, _117, 0.0f) + _1902))))) * max(0.0625f, _1935);
      _1967 = _1946 * _1935;
      _1969 = (_1931 * 0.5f) * _1967;
      _1971 = (_1932 * -0.5f) * _1967;
      _1972 = _1947 * _1935;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      _1979 = max(_1829 / _rndxMarchUnit, (1.0f / max((abs(_1969) * _830), (abs(_1971) * _831))));
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _1986 = 0.5f / _830;
      _1988 = (((_1925 * 0.5f) + 0.5f) + (_1979 * _1969));
      _1989 = ((0.5f - (_1926 * 0.5f)) + (_1979 * _1971));
      _1990 = ((_1979 * _1972) + _1927);
      _1991 = _1829;
      _1992 = saturate(((_117 * 0.01f) * (1.0f - saturate(dot(float3(_105, _106, _107), float3((-0.0f - (_154 * _158)), (-0.0f - (_155 * _158)), (-0.0f - (_156 * _158))))))) + 0.01f);
      _1993 = 0;
      _1994 = 0;
      _1995 = 0.0f;
      _1996 = 0.0f;
      int __loop_exit_1987 = -1;
      while(true) {
        _2005 = __3__36__0__0__g_depthStencil.Load(int3(((int)(min(max(_1988, _1986), (1.0f - _1986)) * _830)), ((int)(_1989 * _831)), 0));
        _2007 = (uint)((uint)(_2005.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2010 = ((float)((uint)((uint)(_2005.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2011 = _2007 & 127;
        _2012 = (_1993 == 0);
        _2013 = select(_2012, 1.0f, _1992);
        _2015 = _nearFarProj.x;
        _2017 = _2015 / max(1e-07f, _2010);
        _2020 = _2017 - (_2015 / max(1e-07f, _1990));
        _2024 = (abs((_1990 + _1966) - _2010) < _1966);
        _2025 = (int)(uint)(_2024);
        if (_2024) {
          bool __defer_2026_2062 = false;
          if (or((_2011 == 7), or((_2011 == 52), or(((_2007 & 126) == 66), or(((uint)((int)(_2011) + (int)(-5)) < (uint)2), or((_2011 == 107), or((_2011 == 26), or(((uint)((int)(_2011) + (int)(-27)) < (uint)2), or((_2011 == 106), or(((_2007 & 125) == 105), or((_2011 == 18), or((_2011 == 40), ((uint)((int)(_2011) + (int)(-19)) < (uint)2))))))))))))) {
            _2063 = true;
            __defer_2026_2062 = true;
          } else {
            if (and((_2011 != 67), ((uint)((int)(_2011) + (int)(-51)) < (uint)17))) {
              _2063 = (_2017 < 32.0f);
              __defer_2026_2062 = true;
            } else {
              _2070 = _2025;
            }
          }
          if (__defer_2026_2062) {
            _2070 = ((int)(uint)((int)(and((_2020 < 0.0f), (_2020 > select(_2063, -0.08f, -1.0f))))));
          }
        } else {
          _2070 = _2025;
        }
        if (!(_2070 == 0)) {
          if ((uint)_2011 > (uint)11) {
            if (!((uint)_2011 < (uint)16)) {
              if (!(_2011 == 17)) {
                if (!(_2011 == 16)) {
                  if (!or((_2011 == 18), or((_2011 == 107), ((uint)((int)(_2011) + (int)(-19)) < (uint)2)))) {
                    if (!(_2011 == 66)) {
                      if (!(_2011 == 40)) {
                        _2095 = 0.0f;
                      } else {
                        _2095 = 0.15f;
                      }
                    } else {
                      _2095 = 0.1f;
                    }
                  } else {
                    _2095 = 0.15f;
                  }
                } else {
                  _2095 = 0.1f;
                }
              } else {
                _2095 = 0.7f;
              }
            } else {
              _2095 = 0.9f;
            }
          } else {
            if (!(_2011 == 11)) {
              _2095 = 0.0f;
            } else {
              _2095 = 0.1f;
            }
          }
          _2097 = saturate(_2017 * 0.015625f);  // [sem: expr_sat]
          _2100 = (1.0f - _2097) + (_2097 * _2095);
          _2115 = _2011;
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
          if (MICRO_SHADOW_FLICKER_FIX != 0.f && !_2012) {
            float _rndxJitterPx = (length(_temporalAAJitter.xy - _temporalAAJitter.zw) > 0.0f) ? 1.0f : 0.0f;
            float _rndxStepPx = max(length(float2((_1992 * _1969) * _bufferSizeAndInvSize.x, (_1992 * _1971) * _bufferSizeAndInvSize.y)), 1.0f);
            float _rndxGradPerPx = abs(_2010 - _1995) / _rndxStepPx;
            float _rndxBand = _rndxGradPerPx * _rndxJitterPx;
            float _rndxMargin = _1966 - abs((_1990 + _1966) - _2010);
            _rndxEvidenceW = (_rndxBand > 0.0f) ? saturate(_rndxMargin / _rndxBand) : 1.0f;
          }
          float _rndxMicroFarAccum = (saturate(1.0f - ((_2100 * _2100) * _2095)) * (1.0f - _1996)) * saturate((-0.0f - _2020) / (_1991 * 0.0046548597f)) * _rndxEvidenceW;
          _2116 = saturate((_rndxMicroFarAccum * lerp(1.0f, 0.7f, CONTACT_SHADOW_BASE_TUNING)) + _1996);
          // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
        } else {
          _2115 = _1994;
          _2116 = _1996;  // [sem: expr_sat]
        }
        if (and((_2011 != 0), (_2116 > 0.95f))) {
          __loop_exit_1987 = 0;
          break;
        } else {
          if ((uint)_1993 < (uint)((int)(_1617) + (int)(-1))) {
            _2140 = ((_2013 * _1969) + _1988);
            _2141 = ((_2013 * _1971) + _1989);
            _2142 = ((_2013 * _1972) + _1990);
            // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
            _2143 = ((_2013 * _rndxMarchUnit) + _1991);
            // RenoDX: <<< [Patch: ContactMarchNativeUnits]
            _2144 = _2010;
          } else {
            _2140 = _1988;
            _2141 = _1989;
            _2142 = _1990;
            _2143 = _1991;
            _2144 = _1995;
          }
          _2145 = (int)(_1993) + (int)(1);
          if ((uint)_2145 < (uint)_1617) {
            _1988 = _2140;
            _1989 = _2141;
            _1990 = _2142;
            _1991 = _2143;
            _1992 = _2013;  // [sem: expr_sat]
            _1993 = _2145;
            _1994 = _2115;
            _1995 = _2144;
            _1996 = _2116;
            continue;
          } else {
            _2157 = 0.0f;
            _2158 = 0.0f;
            _2159 = -1.0f;
            _2160 = 0.0f;
            _2161 = _2115;
          }
        }
        __loop_exit_1987 = 1;
        break;
        break;
      }
      if (__loop_exit_1987 == 0) {
        if (!_2012) {
          // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
          _2148 = (saturate((_1995 - _2010) / (_1995 - _1990)) - min(_1991 / _rndxMarchUnit, _2013));
          // RenoDX: <<< [Patch: ContactMarchNativeUnits]
        } else {
          _2148 = 0.0f;
        }
        _2157 = ((_2148 * _1969) + _1988);
        _2158 = ((_2148 * _1971) + _1989);
        _2159 = ((_2148 * _1972) + _1990);
        _2160 = _2010;
        _2161 = _2011;
      }
      _2165 = (_2116 > 0.0f);
      bool __defer_2156_2176 = false;
      if (_2159 > 0.0f) {
        if (or(_2165, and(and((_2157 >= 0.0f), (_2157 <= 1.0f)), and((_2158 >= 0.0f), (_2158 <= 1.0f))))) {
          __defer_2156_2176 = true;
        } else {
          _2347 = 0.0f;
        }
      } else {
        if (_2165) {
          __defer_2156_2176 = true;
        } else {
          _2347 = 0.0f;
        }
      }
      if (__defer_2156_2176) {
        _2179 = (_2157 * 2.0f) + -1.0f;
        _2180 = 1.0f - (_2158 * 2.0f);
        _2182 = _invViewProjRelative[0].x;
        _2183 = _invViewProjRelative[1].x;
        _2184 = _invViewProjRelative[2].x;
        _2185 = _invViewProjRelative[3].x;
        _2187 = _invViewProjRelative[0].y;
        _2188 = _invViewProjRelative[1].y;
        _2189 = _invViewProjRelative[2].y;
        _2190 = _invViewProjRelative[3].y;
        _2192 = _invViewProjRelative[0].z;
        _2193 = _invViewProjRelative[1].z;
        _2194 = _invViewProjRelative[2].z;
        _2195 = _invViewProjRelative[3].z;
        _2197 = _invViewProjRelative[0].w;
        _2198 = _invViewProjRelative[1].w;
        _2199 = _invViewProjRelative[2].w;
        _2200 = _invViewProjRelative[3].w;
        _2216 = mad(_2195, _2159, mad(_2190, _2180, (_2185 * _2179))) + _2200;
        if (!(_2161 == 19)) {
          if (_2161 == 2) {
            if (!(_82 == 2)) {
              _2242 = 0.0f;
              _2244 = _2242;
            } else {
              _2244 = 20.0f;
            }
          } else {
            if (_2161 == 3) {
              _2242 = 0.0f;
              _2244 = _2242;
            } else {
              if (_2161 == 21) {
                if (!(_82 == 21)) {
                  _2242 = 0.0f;
                  _2244 = _2242;
                } else {
                  _2244 = 20.0f;
                }
              } else {
                _2233 = (_2161 == 22);
                if (!and((_82 == 22), _2233)) {
                  _2242 = select(_2233, 0.0f, 1.0f);
                  _2244 = _2242;
                } else {
                  _2244 = 20.0f;
                }
              }
            }
          }
        } else {
          _2242 = 1.0f;
          _2244 = _2242;
        }
        if (and(_560, (_2116 == 1.0f))) {
          _2268 = saturate(((((_1639 * 0.9375f) - max(0.0f, dot(float3(_1608, _1612, _1616), float3((((mad(_2192, _2159, mad(_2187, _2180, (_2182 * _2179))) + _2197) / _2216) - _1841), (((mad(_2193, _2159, mad(_2188, _2180, (_2183 * _2179))) + _2198) / _2216) - _1842), (((mad(_2194, _2159, mad(_2189, _2180, (_2184 * _2179))) + _2199) / _2216) - _1843))))) * ((_117 * 0.015625f) + 1.5f)) / _1639) * 0.9375f);
        } else {
          _2268 = _2116;  // [sem: expr_sat]
        }
        _2269 = _2268 * saturate(exp2(min(0.0f, (((_117 * 0.016f) + 0.4f) + (_2244 * ((_2015 / max(1e-07f, _2160)) - (_2015 / max(1e-07f, _2159)))))) * 1.442695f));
        _2270 = _2161 & -2;
        bool __defer_2267_2280 = false;
        if (!(_2270 == 6)) {
          bool __defer_2272_2282 = false;
          if ((((_82 == 33) && (_2161 == 33)) || (!(_82 == 33) && (and((_82 == 53), (_2161 == 53)))))) {
            __defer_2267_2280 = true;
          } else {
            __defer_2272_2282 = true;
          }
          if (__defer_2272_2282) {
            bool __defer_2282_2336 = false;
            if (!(or((_2161 == 52), (_2270 == 66))) || ((or((_2161 == 52), (_2270 == 66))) && (!(or((_1501 == 66), (_82 == 52)))))) {
              __defer_2282_2336 = true;
            } else {
              _2292 = _bufferSizeAndInvSize.x;
              _2293 = _bufferSizeAndInvSize.y;
              _2299 = __3__36__0__0__g_baseColor.Load(int3(((int)(_2292 * _2157)), ((int)(_2293 * _2158)), 0));  // [sem: _3__36__0__0__g_baseColor_load]
              _2305 = ((float)((uint)((uint)(((uint)((uint)(_2299.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2308 = ((float)((uint)((uint)(_2299.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2312 = ((float)((uint)((uint)(((uint)((uint)(_2299.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2313 = _2305 * _2305;
              _2314 = _2308 * _2308;
              _2315 = _2312 * _2312;
              _2347 = (saturate(1.0f - (dot(float3((((_2313 * 0.61312f) + (_2314 * 0.33951f)) + (_2315 * 0.04737f)), (((_2313 * 0.0702f) + (_2314 * 0.91636f)) + (_2315 * 0.01345f)), (((_2313 * 0.02062f) + (_2314 * 0.10958f)) + (_2315 * 0.8698f))), float3(0.212671f, 0.71516f, 0.072169f)) * 0.875f)) * _2269);
            }
            if (__defer_2282_2336) {
              if (!_172) {
                if ((uint)((int)((uint)((uint)(_2161)) + (uint)(-51))) < (uint)17) {
                  _2344 = saturate(_117 * 0.03125f);  // [sem: expr_sat]
                } else {
                  _2344 = 1.0f;  // [sem: expr_sat]
                }
                _2347 = (_2344 * _2269);
              } else {
                _2347 = _2269;
              }
            }
          }
        } else {
          __defer_2267_2280 = true;
        }
        if (__defer_2267_2280) {
          _2347 = (_2269 * 0.01f);
        }
      }
      _2351 = saturate(1.0f - _2347);  // [sem: expr_sat]
    } else {
      _2351 = 1.0f;  // [sem: expr_sat]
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
    if (_1491 > 0.0f) {
      _2351 = ApplyContactMicroDetailShadowPrevious(
          _2351,
          float2(_62, _63),
          _117,
          _82,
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
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f && _2351 < 1.0f) {
        float2 _rndxMicroScreenUV = float2((_62 + 0.5f) * _bufferSizeAndInvSize.z,
                                           (_63 + 0.5f) * _bufferSizeAndInvSize.w);
        float2 _rndxMicroEdgeDist = min(_rndxMicroScreenUV, 1.0f - _rndxMicroScreenUV);
        float _rndxMicroEdgeFade = saturate(min(_rndxMicroEdgeDist.x, _rndxMicroEdgeDist.y) * 10.0f);
        _2351 = lerp(lerp(1.0f, _2351, 0.5f), _2351, _rndxMicroEdgeFade);
      }
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
    // RenoDX: >>> [Patch: ContactMicroShadowsLab]
    // Description: The previous code above runs when it is selected; otherwise its tuning is off
    //              and the rebuilt helper adds its shadow here, per colour channel.
    float3 _labMicro = _2351;
    if (MICRO_SHADOW_LAB_PREVIOUS == 0.f && _1491 > 0.0f) {
      float4 _labColor = ApplyContactMicroDetailShadowColor(_2351, _1491, float2(_62, _63), _117, _82);
      _labMicro = _labColor.rgb;
      _2351 = _labColor.a;
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsLab]
    _2352 = min(_1491, _2351);
    _2369 = float(saturate((half)(half(min(_1491, _labMicro.r) * float(_1012)))));
    _2370 = float(saturate((half)(half(min(_1491, _labMicro.g) * float(_1013)))));
    _2371 = float(saturate((half)(half(min(_1491, _labMicro.b) * float(_1014)))));
    _2372 = saturate((1.0f - _556) + (exp2(log2(saturate(_1478)) * 0.45454544f) * _556));  // [sem: expr_sat]
  }
  __3__38__0__1__g_shadowColorResultUAV[int2(_60, _61)] = float4((half)(half(_2369)), (half)(half(_2370)), (half)(half(_2371)), (half)(half(_2372)));
}
