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
  float _1118;
  float _1119;
  half _1120;
  half _1121;
  half _1122;
  float _1205;
  float _1206;
  float _1207;
  int _1385;
  int _1421;
  float _1435;
  float _1448;
  int _1449;
  float _1540;
  float _1541;
  float _1542;
  float _1544;
  int _1545;
  float _1585;
  float _1586;
  float _1629;
  float _1630;
  float _1631;
  float _1731;
  float _1747;
  int _1919;
  float _1925;
  float _1937;
  float _1946;
  float _1947;
  float _1948;
  float _2096;
  float _2097;
  float _2098;
  float _2099;
  float _2100;
  int _2101;
  int _2102;
  float _2103;
  float _2104;
  bool _2171;
  int _2178;
  float _2203;
  int _2223;
  float _2224;
  float _2248;
  float _2249;
  float _2250;
  float _2251;
  float _2252;
  float _2256;
  float _2265;
  float _2266;
  float _2267;
  float _2268;
  int _2269;
  float _2350;
  float _2352;
  float _2376;
  float _2452;
  float _2455;
  float _2459;
  float _2477;
  float _2478;
  float _2479;
  float _2480;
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
  uint _870;
  int _872;
  float2 _881;
  uint _885;
  int _887;
  float2 _896;
  float _900;
  float _901;
  float _902;
  float _903;
  float _904;
  float _906;
  float _909;
  float _910;
  float _911;
  float _912;
  float _914;
  float _918;
  float _919;
  float _925;
  half4 _931;
  float _939;
  float _940;
  half4 _949;
  float _959;
  float _960;
  half4 _969;
  float _979;
  float _980;
  half4 _989;
  float _995;
  float _996;
  half _1015;
  half _1016;
  half _1017;
  float _1020;
  float _1021;
  float _1022;
  float _1023;
  float _1038;
  float _1039;
  float _1040;
  float _1041;
  float _1042;
  float _1043;
  float _1044;
  float _1045;
  float _1047;
  float _1051;
  float _1052;
  float _1058;
  float _1067;
  float _1068;
  float _1083;
  float _1084;
  float _1099;
  float _1100;
  float _1111;
  float _1112;
  bool _1123;
  float _1125;
  float _1129;
  float _1130;
  float _1134;
  float _1141;
  bool _1142;
  float _1143;
  float _1144;
  float _1145;
  float _1148;
  float _1149;
  float _1150;
  float _1152;
  float _1153;
  float _1154;
  float _1156;
  float _1157;
  float _1158;
  float _1160;
  float _1161;
  float _1162;
  float _1177;
  float _1178;
  float _1179;
  float _1181;
  float _1182;
  float _1183;
  float _1185;
  float _1186;
  float _1187;
  float _1189;
  float _1190;
  float _1191;
  float _1220;
  float _1231;
  float _1232;
  float _1237;
  uint _1252;
  uint _1260;
  uint _1268;
  uint _1276;
  uint _1284;
  uint _1292;
  uint _1300;
  uint _1308;
  uint _1316;
  uint _1324;
  uint _1332;
  uint _1340;
  uint _1348;
  uint _1356;
  uint _1364;
  uint _1372;
  bool _1374;
  uint _1390;
  float _1403;
  float _1404;
  float _1406;
  float _1407;
  float _1408;
  float _1409;
  uint _1426;
  float _1429;
  float _1441;
  float _1442;
  float _1443;
  float _1445;
  int _1452;
  float _1461;
  float _1462;
  float _1478;
  int _1479;
  float _1483;
  float _1484;
  float _1485;
  float _1487;
  float _1488;
  float _1489;
  float _1491;
  float _1492;
  float _1493;
  float _1495;
  float _1496;
  float _1497;
  float _1512;
  float _1513;
  float _1514;
  float _1516;
  float _1517;
  float _1518;
  float _1520;
  float _1521;
  float _1522;
  float _1524;
  float _1525;
  float _1526;
  int _1548;
  float _1557;
  float _1558;
  float _1575;
  int _1576;
  float _1596;
  float _1599;
  int _1609;
  bool _1610;
  bool _1611;
  bool _1612;
  float _1613;
  float _1616;
  float _1620;
  float _1623;
  float _1624;
  float _1626;
  float _1627;
  int _1632;
  int _1636;
  uint _1642;
  int _1647;
  int _1652;
  int _1654;
  float _1655;
  float _1666;
  float _1667;
  float _1672;
  float _1687;
  float _1688;
  float _1692;
  float _1695;
  float _1698;
  float _1699;
  float _1701;
  float _1704;
  float _1705;
  float _1706;
  float _1707;
  float _1716;
  float _1720;
  float _1724;
  int _1725;
  float _1737;
  float _1759;
  bool _1760;
  float _1764;
  float _1775;
  uint _1786;
  uint _1794;
  uint _1802;
  uint _1810;
  uint _1818;
  uint _1826;
  uint _1834;
  uint _1842;
  uint _1850;
  uint _1858;
  uint _1866;
  uint _1874;
  uint _1882;
  uint _1890;
  uint _1898;
  uint _1906;
  float _1941;
  float _1949;
  float _1950;
  float _1951;
  float _1953;
  float _1955;
  float _1957;
  float _1959;
  float _1963;
  float _1966;
  float _1970;
  float _1974;
  float _1976;
  float _1977;
  float _1978;
  float _1979;
  float _1981;
  float _1982;
  float _1983;
  float _1984;
  float _1986;
  float _1987;
  float _1988;
  float _1989;
  float _1991;
  float _1992;
  float _1993;
  float _1994;
  float _2006;
  float _2010;
  float _2014;
  float _2015;
  float _2016;
  float _2032;
  float _2033;
  float _2034;
  float _2035;
  float _2039;
  float _2040;
  float _2043;
  float _2054;
  float _2055;
  float _2061;
  float _2062;
  float _2074;
  float _2075;
  float _2077;
  float _2079;
  float _2080;
  float _2087;
  float _2094;
  uint _2113;
  int _2115;
  float _2118;
  int _2119;
  bool _2120;
  float _2121;
  float _2123;
  float _2125;
  float _2128;
  bool _2132;
  int _2133;
  float _2205;
  float _2208;
  int _2253;
  bool _2273;
  float _2287;
  float _2288;
  float _2290;
  float _2291;
  float _2292;
  float _2293;
  float _2295;
  float _2296;
  float _2297;
  float _2298;
  float _2300;
  float _2301;
  float _2302;
  float _2303;
  float _2305;
  float _2306;
  float _2307;
  float _2308;
  float _2324;
  bool _2341;
  float _2377;
  int _2378;
  float _2400;
  float _2401;
  uint4 _2407;
  float _2413;
  float _2416;
  float _2420;
  float _2421;
  float _2422;
  float _2423;
  float _2460;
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
    _2477 = _112;
    _2478 = _112;
    _2479 = _112;
    _2480 = _112;  // [sem: expr_sat]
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
    _835 = (uint)((uint)(_169)) << 2;
    _836 = (uint)((uint)(_835)) + (uint)(51);
    _838 = (uint)((uint)(_836)) >> 5;
    _848 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_838)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_838)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_836 & 31), 0));
    _851 = (float)((uint)((uint)(_829)));
    _855 = (uint)((uint)((int)(_835) | (int)(1))) + (uint)(51);
    _857 = (uint)((uint)(_855)) >> 5;
    _866 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_857)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_857)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_855 & 28), 0));
    _870 = (uint)((uint)((int)(_835) | (int)(2))) + (uint)(51);
    _872 = (uint)((uint)(_870)) >> 5;
    _881 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_872)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_872)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_870 & 29), 0));
    _885 = (uint)((uint)((int)(_835) | (int)(3))) + (uint)(51);
    _887 = (uint)((uint)(_885)) >> 5;
    _896 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_887)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_887)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_885 & 30), 0));
    [branch]
    if (_715) {
      _1038 = _shadowSizeAndInvSize.z;
      _1039 = _shadowSizeAndInvSize.w;
      _1040 = _28[min((uint)(_829), 1u)];
      _1041 = _29[min((uint)(_829), 1u)];
      _1042 = _30[min((uint)(_829), 1u)];
      _1043 = _1038 * 2.0f;
      _1044 = _1039 * 2.0f;
      _1045 = _1038 * 4.0f;
      _1047 = _1039 * 4.0f;
      _1051 = ((_1045 * _848.x) - _1043) + _1040;
      _1052 = ((_1047 * _848.y) - _1044) + _1041;
      _1058 = _1042 - _827;
      _1067 = ((_1045 * _866.x) - _1043) + _1040;
      _1068 = ((_1047 * _866.y) - _1044) + _1041;
      _1083 = ((_1045 * _881.x) - _1043) + _1040;
      _1084 = ((_1047 * _881.y) - _1044) + _1041;
      _1099 = ((_1045 * _896.x) - _1043) + _1040;
      _1100 = ((_1047 * _896.y) - _1044) + _1041;
      _1111 = (((saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1067, _1068, _851), _1058)).x)) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1051, _1052, _851), _1058)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1083, _1084, _851), _1058)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1099, _1100, _851), _1058)).x))) * 0.25f;
      _1112 = (((max(0.0f, (_1042 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1067, _1068, _851), 0.0f))).x))) + max(0.0f, (_1042 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1051, _1052, _851), 0.0f))).x)))) + max(0.0f, (_1042 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1083, _1084, _851), 0.0f))).x)))) + max(0.0f, (_1042 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1099, _1100, _851), 0.0f))).x)))) * 0.25f;
      _1118 = saturate(_1111 * _1111);  // [sem: expr_sat]
      _1119 = saturate(_1112 * _1112);  // [sem: expr_sat]
      _1120 = 1.0h;
      _1121 = 1.0h;
      _1122 = 1.0h;
    } else {
      _900 = _dynmaicShadowSizeAndInvSize.z;
      _901 = _dynmaicShadowSizeAndInvSize.w;
      _902 = _28[min((uint)(_829), 1u)];
      _903 = _29[min((uint)(_829), 1u)];
      _904 = _30[min((uint)(_829), 1u)];
      _906 = select((_829 == 0), 2.5f, 1.0f);
      _909 = select(_172, (_906 * 0.75f), _906) * 0.66f;
      _910 = _909 * _900;
      _911 = _909 * _901;
      _912 = _910 * 2.0f;
      _914 = _911 * 2.0f;
      _918 = _902 + ((_912 * _848.x) - _910);
      _919 = _903 + ((_914 * _848.y) - _911);
      _925 = _904 - _827;
      _931 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_918, _919, _851), 0.0f);
      _939 = _902 + ((_866.x * _912) - _910);
      _940 = _903 + ((_866.y * _914) - _911);
      _949 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_939, _940, _851), 0.0f);
      _959 = _902 + ((_881.x * _912) - _910);
      _960 = _903 + ((_881.y * _914) - _911);
      _969 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_959, _960, _851), 0.0f);
      _979 = _902 + ((_896.x * _912) - _910);
      _980 = _903 + ((_896.y * _914) - _911);
      _989 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_979, _980, _851), 0.0f);
      _995 = (((saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_939, _940, _851), _925)).x)) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_918, _919, _851), _925)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_959, _960, _851), _925)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_979, _980, _851), _925)).x))) * 0.25f;
      _996 = (((max(0.0f, (_904 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_939, _940, _851), 0.0f))).x))) + max(0.0f, (_904 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_918, _919, _851), 0.0f))).x)))) + max(0.0f, (_904 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_959, _960, _851), 0.0f))).x)))) + max(0.0f, (_904 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_979, _980, _851), 0.0f))).x)))) * 0.25f;
      _1015 = half(float(((half)(((half)((half)(_949.x) + (half)(_931.x))) + (half)(_969.x))) + ((half)((half)(_989.x) * 2.0h))) * 0.2f);
      _1016 = half(float(((half)(((half)((half)(_949.y) + (half)(_931.y))) + (half)(_969.y))) + ((half)((half)(_989.y) * 2.0h))) * 0.2f);
      _1017 = half(float(((half)(((half)((half)(_949.z) + (half)(_931.z))) + (half)(_969.z))) + ((half)((half)(_989.z) * 2.0h))) * 0.2f);
      if (_829 == 1) {
        _1020 = float(_1015);
        _1021 = float(_1016);
        _1022 = float(_1017);
        _1023 = -0.0f - _714;
        _1118 = _995;  // [sem: expr_sat]
        _1119 = _996;  // [sem: expr_sat]
        _1120 = (half)(half((_1020 + _714) + (_1020 * _1023)));
        _1121 = (half)(half((_1021 + _714) + (_1021 * _1023)));
        _1122 = (half)(half((_1022 + _714) + (_1022 * _1023)));
      } else {
        _1118 = _995;  // [sem: expr_sat]
        _1119 = _996;  // [sem: expr_sat]
        _1120 = _1015;
        _1121 = _1016;
        _1122 = _1017;
      }
    }
    _1123 = (_828 != 0);
    _1125 = min(_556, select(_1123, _1118, 1.0f));
    _1129 = select((_712 != 0), select(_1123, (_1119 * 400.0f), 4e+06f), 1.0f);
    _1130 = _1129 + 0.98f;
    if (_172) {
      _1134 = _nearFieldShadowFlag.x;
      [branch]
      if (_1134 > 0.0f) {
        _1141 = _shadowAOParams.w;
        _1142 = (_1141 > 0.0f);
        _1143 = _154 + (_105 * 0.001f);
        _1144 = _155 + (_106 * 0.001f);
        _1145 = _156 + (_107 * 0.001f);
        if (_1142) {
          _1148 = _nearFieldShadowViewProjCompacted[0].x;
          _1149 = _nearFieldShadowViewProjCompacted[1].x;
          _1150 = _nearFieldShadowViewProjCompacted[2].x;
          _1152 = _nearFieldShadowViewProjCompacted[0].y;
          _1153 = _nearFieldShadowViewProjCompacted[1].y;
          _1154 = _nearFieldShadowViewProjCompacted[2].y;
          _1156 = _nearFieldShadowViewProjCompacted[0].z;
          _1157 = _nearFieldShadowViewProjCompacted[1].z;
          _1158 = _nearFieldShadowViewProjCompacted[2].z;
          _1160 = _nearFieldShadowViewProjCompacted[0].w;
          _1161 = _nearFieldShadowViewProjCompacted[1].w;
          _1162 = _nearFieldShadowViewProjCompacted[2].w;
          _1205 = (mad(_1156, _1145, mad(_1152, _1144, (_1148 * _1143))) + _1160);
          _1206 = (mad(_1157, _1145, mad(_1153, _1144, (_1149 * _1143))) + _1161);
          _1207 = (mad(_1158, _1145, mad(_1154, _1144, (_1150 * _1143))) + _1162);
        } else {
          _1177 = _nearFieldShadowViewProj[0].x;
          _1178 = _nearFieldShadowViewProj[1].x;
          _1179 = _nearFieldShadowViewProj[2].x;
          _1181 = _nearFieldShadowViewProj[0].y;
          _1182 = _nearFieldShadowViewProj[1].y;
          _1183 = _nearFieldShadowViewProj[2].y;
          _1185 = _nearFieldShadowViewProj[0].z;
          _1186 = _nearFieldShadowViewProj[1].z;
          _1187 = _nearFieldShadowViewProj[2].z;
          _1189 = _nearFieldShadowViewProj[0].w;
          _1190 = _nearFieldShadowViewProj[1].w;
          _1191 = _nearFieldShadowViewProj[2].w;
          _1205 = (mad(_1185, _1145, mad(_1181, _1144, (_1177 * _1143))) + _1189);
          _1206 = (mad(_1186, _1145, mad(_1182, _1144, (_1178 * _1143))) + _1190);
          _1207 = (mad(_1187, _1145, mad(_1183, _1144, (_1179 * _1143))) + _1191);
        }
        if (!or(or(or((_1205 < -1.0f), (_1205 > 1.0f)), or((_1206 < -1.0f), (_1206 > 1.0f))), or((_1207 < 0.0f), (_1207 > 1.0f)))) {
          _1220 = (float)((uint)((uint)(_169)));
          _1231 = (frac(((_1220 * 92.0f) + _62) * 0.0078125f) * 128.0f) + -64.34062f;
          _1232 = (frac(((_1220 * 71.0f) + _63) * 0.0078125f) * 128.0f) + -72.46562f;
          _1237 = frac(dot(float3((_1231 * _1231), (_1232 * _1232), (_1232 * _1231)), float3(20.390625f, 60.703125f, 2.4281209f)));
          _1252 = (uint)((uint)((((int)((uint)((uint)((uint)(_169)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_169)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_169)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_63 * _830) + _62));
          _1260 = (uint)((uint)((((int)((uint)((uint)((uint)(_1252)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1252)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1252)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_169));
          _1268 = (uint)((uint)((((int)((uint)((uint)((uint)(_1260)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1260)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1260)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1252));
          _1276 = (uint)((uint)((((int)((uint)((uint)((uint)(_1268)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1268)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1268)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1260));
          _1284 = (uint)((uint)((((int)((uint)((uint)((uint)(_1276)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1276)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1276)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1268));
          _1292 = (uint)((uint)((((int)((uint)((uint)((uint)(_1284)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1284)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1284)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1276));
          _1300 = (uint)((uint)((((int)((uint)((uint)((uint)(_1292)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1292)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1292)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1284));
          _1308 = (uint)((uint)((((int)((uint)((uint)((uint)(_1300)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1300)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1300)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1292));
          _1316 = (uint)((uint)((((int)((uint)((uint)((uint)(_1308)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1308)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1308)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1300));
          _1324 = (uint)((uint)((((int)((uint)((uint)((uint)(_1316)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1316)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1316)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1308));
          _1332 = (uint)((uint)((((int)((uint)((uint)((uint)(_1324)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1324)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1324)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1316));
          _1340 = (uint)((uint)((((int)((uint)((uint)((uint)(_1332)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1332)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1332)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1324));
          _1348 = (uint)((uint)((((int)((uint)((uint)((uint)(_1340)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1340)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1340)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1332));
          _1356 = (uint)((uint)((((int)((uint)((uint)((uint)(_1348)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1348)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1348)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1340));
          _1364 = (uint)((uint)((((int)((uint)((uint)((uint)(_1356)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1356)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1356)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1348));
          _1372 = (uint)((uint)((((int)((uint)((uint)((uint)(_1364)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1364)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1364)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1356));
          _1374 = ((_1364 & 16777215) == 0);
          if (_1374) {
            _1385 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1372)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1372)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1372)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1364))));
          } else {
            _1385 = _1364;
          }
          _1390 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_1385)) * (uint)(48271))) & 16777215)))) * 3.8146377e-06f);
          _1403 = (frac((((float)((uint)((uint)(_1390)))) * 0.015625f) + (((float)((uint)((uint)(((int)((uint)(_1237 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f)) * 2.0f) + -1.0f;
          _1404 = (((float)((uint)((uint)(reversebits(_1390) ^ ((int)((uint)(_1237 * 2.8747837e+08f))))))) * 4.656613e-10f) + -1.0f;
          _1406 = rsqrt(dot(float2(_1403, _1404), float2(_1403, _1404)));  // [sem: invLength]
          _1407 = _1406 * _1403;
          _1408 = _1404 * _1406;
          _1409 = -0.0f - _1408;
          if (_1374) {
            _1421 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1372)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1372)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1372)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1364))));
          } else {
            _1421 = _1364;
          }
          _1426 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_1421)) * (uint)(48271))) & 16777215)))) * 9.5307826e-07f);
          if (_1142) {
            _1429 = _nearFieldShadowBoundsMax.w;
            _1435 = max(3.0517578e-05f, (min(0.0003f, (_1429 * 0.00048828125f)) / _1429));
          } else {
            _1435 = 0.00048828125f;
          }
          _1448 = 0.0f;
          _1449 = 0;
          while(true) {
            _1452 = ((int)((uint)((uint)((uint)(_1449)) << 2) + (uint)((uint)(_1426)))) & 15;
            _1461 = (_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1452)) * (uint)(2))))), 31u)]) * _1435;
            _1462 = (_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1452)) * (uint)(2))))), 31u)]) * _1435;
            _1478 = (1.0f - ((__3__36__0__0__g_nearFieldShadowDepth.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float2((((_1205 * 0.5f) + 0.5f) + mad(_1408, _1462, (_1461 * _1407))), ((0.5f - (_1206 * 0.5f)) + mad(_1407, _1462, (_1461 * _1409)))), (_1207 + -4e-05f))).x)) + _1448;
            _1479 = (int)(_1449) + (int)(1);
            if (!(_1479 == 4)) {
              _1448 = _1478;
              _1449 = _1479;
              continue;
            }
            break;
            break;
          }
          _1441 = _154 - (_105 * 0.012f);
          _1442 = _155 - (_106 * 0.012f);
          _1443 = _156 - (_107 * 0.012f);
          _1445 = _shadowAOParams.w;
          if (_1445 > 0.0f) {
            _1483 = _nearFieldShadowViewProjCompacted[0].x;
            _1484 = _nearFieldShadowViewProjCompacted[1].x;
            _1485 = _nearFieldShadowViewProjCompacted[2].x;
            _1487 = _nearFieldShadowViewProjCompacted[0].y;
            _1488 = _nearFieldShadowViewProjCompacted[1].y;
            _1489 = _nearFieldShadowViewProjCompacted[2].y;
            _1491 = _nearFieldShadowViewProjCompacted[0].z;
            _1492 = _nearFieldShadowViewProjCompacted[1].z;
            _1493 = _nearFieldShadowViewProjCompacted[2].z;
            _1495 = _nearFieldShadowViewProjCompacted[0].w;
            _1496 = _nearFieldShadowViewProjCompacted[1].w;
            _1497 = _nearFieldShadowViewProjCompacted[2].w;
            _1540 = (mad(_1491, _1443, mad(_1487, _1442, (_1483 * _1441))) + _1495);
            _1541 = (mad(_1492, _1443, mad(_1488, _1442, (_1484 * _1441))) + _1496);
            _1542 = (mad(_1493, _1443, mad(_1489, _1442, (_1485 * _1441))) + _1497);
          } else {
            _1512 = _nearFieldShadowViewProj[0].x;
            _1513 = _nearFieldShadowViewProj[1].x;
            _1514 = _nearFieldShadowViewProj[2].x;
            _1516 = _nearFieldShadowViewProj[0].y;
            _1517 = _nearFieldShadowViewProj[1].y;
            _1518 = _nearFieldShadowViewProj[2].y;
            _1520 = _nearFieldShadowViewProj[0].z;
            _1521 = _nearFieldShadowViewProj[1].z;
            _1522 = _nearFieldShadowViewProj[2].z;
            _1524 = _nearFieldShadowViewProj[0].w;
            _1525 = _nearFieldShadowViewProj[1].w;
            _1526 = _nearFieldShadowViewProj[2].w;
            _1540 = (mad(_1520, _1443, mad(_1516, _1442, (_1512 * _1441))) + _1524);
            _1541 = (mad(_1521, _1443, mad(_1517, _1442, (_1513 * _1441))) + _1525);
            _1542 = (mad(_1522, _1443, mad(_1518, _1442, (_1514 * _1441))) + _1526);
          }
          _1544 = 0.0f;
          _1545 = 0;
          while(true) {
            _1548 = ((int)((uint)((uint)((uint)(_1545)) << 2) + (uint)((uint)(_1426)))) & 15;
            _1557 = (_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1548)) * (uint)(2))))), 31u)]) * _1435;
            _1558 = (_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1548)) * (uint)(2))))), 31u)]) * _1435;
            _1575 = max(0.0f, (_1542 - ((__3__36__0__0__g_nearFieldShadowDepth.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_1540 * 0.5f) + 0.5f) + mad(_1408, _1558, (_1557 * _1407))), ((0.5f - (_1541 * 0.5f)) + mad(_1407, _1558, (_1557 * _1409)))), 0.0f)).x))) + _1544;
            _1576 = (int)(_1545) + (int)(1);
            if (!(_1576 == 4)) {
              _1544 = _1575;
              _1545 = _1576;
              continue;
            }
            break;
            break;
          }
          _1585 = min(_1125, (_1478 * 0.25f));
          _1586 = max((select(_172, _1130, _1129) + -0.98f), max(0.002f, (_1575 * 25.0f)));
        } else {
          _1585 = _1125;
          _1586 = _1130;
        }
      } else {
        _1585 = _1125;
        _1586 = _1130;
      }
    } else {
      _1585 = _1125;
      _1586 = _1129;
    }
    _1596 = _shadowAOParams.x;
    _1599 = (_1585 - (_1596 * _1585)) + _1596;
    [branch]
    if (_1599 > 0.0f) {
      _1609 = _78 & 126;
      _1610 = (_1609 == 64);
      _1611 = (_82 == 66);
      _1612 = or(_1610, _1611);
      _1613 = select(_1612, 2.0f, 4.0f);
      _1616 = _sunDirection.y;
      bool __branch_chain_1608;
      if (_1616 > 0.0f) {
        __branch_chain_1608 = true;
      } else {
        _1620 = _moonDirection.y;
        if (_1616 > _1620) {
          __branch_chain_1608 = true;
        } else {
          __branch_chain_1608 = false;
        }
      }
      if (__branch_chain_1608) {
        _1623 = _sunDirection.x;
        _1624 = _sunDirection.z;
        _1629 = _1623;
        _1630 = _1616;
        _1631 = _1624;
      } else {
        _1626 = _moonDirection.x;
        _1627 = _moonDirection.z;
        _1629 = _1626;
        _1630 = _1620;
        _1631 = _1627;
      }
      _1632 = _60 & 3;
      _1636 = _61 & 3;
      _1642 = (uint)((uint)((uint)(_169)) * (uint)(1551)) + (uint)((uint)((int)(((int)((int)((int)(_1636) << 1) | (int)(_1636)) << 1) & 10) | (int)(((int)((int)(_1632) << 1) | (int)(_1632)) & 5)));
      _1647 = (int)(((int)((uint)((uint)(_1642)) << 2)) & -858993460) | (int)(((uint)((uint)(_1642)) >> 2) & 858993459);
      _1652 = (int)(((int)((uint)((uint)(_1647)) << 1)) & 10) | (int)(((uint)((uint)(_1647)) >> 1) & 21);
      _1654 = _frameNumber.x;
      _1655 = (float)((uint)((uint)(_1654)));
      _1666 = (frac(((_1655 * 92.0f) + _62) * 0.0078125f) * 128.0f) + -64.34062f;
      _1667 = (frac(((_1655 * 71.0f) + _63) * 0.0078125f) * 128.0f) + -72.46562f;
      _1672 = frac(dot(float3((_1666 * _1666), (_1667 * _1667), (_1667 * _1666)), float3(20.390625f, 60.703125f, 2.4281209f)));
      _1687 = _shadowAOParams.z;
      _1688 = frac((((float)((uint)((uint)(((int)((uint)(_1672 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_1652)))) * 0.03125f)) * 6.2831855f;
      _1692 = (((1.0f - _1687) * 2.3283064e-10f) * ((float)((uint)((uint)(reversebits(_1652) ^ ((int)((uint)(_1672 * 2.8747837e+08f)))))))) + _1687;
      _1695 = sqrt(1.0f - (_1692 * _1692));
      _1698 = cos(_1688) * _1695;
      _1699 = sin(_1688) * _1695;
      _1701 = select((_1631 >= 0.0f), 1.0f, -1.0f);
      _1704 = -0.0f - (1.0f / (_1701 + _1631));
      _1705 = _1630 * _1704;
      _1706 = _1705 * _1629;
      _1707 = _1701 * _1629;
      _1716 = mad(_1692, _1629, mad(_1699, _1706, ((((_1707 * _1629) * _1704) + 1.0f) * _1698)));
      _1720 = mad(_1692, _1630, mad(_1699, (_1701 + (_1705 * _1630)), ((_1698 * _1701) * _1706)));
      _1724 = mad(_1692, _1631, mad(_1699, (-0.0f - _1630), (-0.0f - (_1707 * _1698))));
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla contact-shadow ray direction is the sun/moon direction rotated onto a
      //              randomly sampled cone that changes every frame, which the shadow denoiser is expected
      //              to resolve. Contact Micro Shadows adds extra sub-pixel occlusion on top of this march,
      //              and the per-frame cone wobble makes that added detail crawl and shimmer between frames.
      //              While any Contact Micro Shadows quality level is active this substitutes the unrotated
      //              light direction so the added detail is temporally stable; with the feature Off the
      //              vanilla jittered direction is left untouched.
      if (CONTACT_SHADOW_STABLE_DIRECTION == 1.f) {
        _1716 = _1629;
        _1720 = _1630;
        _1724 = _1631;
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _1725 = select(_1610, 10, 6);
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      // Description: The game's sample count is also its unit for the ray's shortest length (a step is never under
      //              one pixel), the first sample's distance and the hit fade. With the raised count those units
      //              shrank: rays shorter than the count were stretched to it and every pixel's first sample sat
      //              on its neighbouring texel, a one-pixel depth test that the per-frame jitter flips on stone
      //              relief. The raised count now only adds samples between the game's own, at most one per
      //              pixel of ray, and the start and fade stay in the game's steps. Off with Displaced Surface
      //              Flicker Fix off; with the tuning off the count is the game's and nothing changes.
      int _rndxMarchNativeCount = _1725;
      float _rndxMarchUnit = 1.0f;
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla screen-space contact-shadow ray takes only 6 or 10 march steps depending
      //              on the material class, which undersamples thin and small occluders and leaves gaps in
      //              the contact darkening. While a Contact Micro Shadows quality level is active this
      //              raises the step count toward 16 in proportion to the selected quality; with the
      //              feature Off the vanilla step count is used unchanged.
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f) {
        _1725 = (int)(lerp(float(_1725), 16.0f, CONTACT_SHADOW_MARCH_BLEND) + 0.5f);
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_172) {
        _1731 = min(0.5f, ((_117 * 0.0025f) + 0.25f));
      } else {
        _1731 = 1.0f;
      }
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Sets how far along the light direction the contact shadow is allowed to march.
      //              Vanilla caps this path at a 0.01 world-space reach, which is too short to pick up
      //              contact occlusion from anything larger than immediate sub-pixel detail. The lerp
      //              extends the reach toward 0.05 in proportion to the Contact Micro Shadows quality; at
      //              the Off value the lerp returns the vanilla 0.01 exactly, leaving the march unchanged.
      _1737 = ((abs(_1630) * (select(_1612, 12.0f, 2.0f) - _1613)) + _1613) * select(_172, lerp(0.01f, 0.05f, CONTACT_SHADOW_REACH_BLEND), 0.1f);
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_172) {
        _1747 = max((_117 * select(or((_82 == 40), ((uint)((int)(_82) + (int)(-11)) < (uint)9)), 0.008f, 0.03f)), _1737);
      } else {
        _1747 = _1737;
      }
      _1759 = _terrainNormalParams.z;
      _1760 = (_1759 > 0.0f);
      if (_1760) {
        _1764 = (float)((uint)((uint)(((int)((uint)((uint)(_1654)) * (uint)(73))) & 255)));
        _1925 = frac(frac(dot(float2(((_1764 * 32.665f) + _62), ((_1764 * 11.815f) + _63)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
      } else {
        _1775 = _bufferSizeAndInvSize.x;
        _1786 = (uint)((uint)((_1775 * _63) + _62)) + (uint)((uint)((((int)((uint)((uint)((uint)(_1654)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1654)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_1654)) >> 5) + (int)(-939442524))));
        _1794 = (uint)((uint)((((int)((uint)((uint)((uint)(_1786)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1786)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1786)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1654));
        _1802 = (uint)((uint)((((int)((uint)((uint)((uint)(_1794)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1794)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1794)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1786));
        _1810 = (uint)((uint)((((int)((uint)((uint)((uint)(_1802)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1802)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1802)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1794));
        _1818 = (uint)((uint)((((int)((uint)((uint)((uint)(_1810)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1810)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1810)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1802));
        _1826 = (uint)((uint)((((int)((uint)((uint)((uint)(_1818)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1818)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1818)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1810));
        _1834 = (uint)((uint)((((int)((uint)((uint)((uint)(_1826)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1826)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1826)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1818));
        _1842 = (uint)((uint)((((int)((uint)((uint)((uint)(_1834)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1834)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1834)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1826));
        _1850 = (uint)((uint)((((int)((uint)((uint)((uint)(_1842)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1842)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1842)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1834));
        _1858 = (uint)((uint)((((int)((uint)((uint)((uint)(_1850)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1850)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1850)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1842));
        _1866 = (uint)((uint)((((int)((uint)((uint)((uint)(_1858)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1858)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1858)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1850));
        _1874 = (uint)((uint)((((int)((uint)((uint)((uint)(_1866)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1866)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1866)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1858));
        _1882 = (uint)((uint)((((int)((uint)((uint)((uint)(_1874)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1874)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1874)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1866));
        _1890 = (uint)((uint)((((int)((uint)((uint)((uint)(_1882)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1882)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1882)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1874));
        _1898 = (uint)((uint)((((int)((uint)((uint)((uint)(_1890)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1890)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1890)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1882));
        _1906 = (uint)((uint)((((int)((uint)((uint)((uint)(_1898)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1898)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1898)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1890));
        if ((_1898 & 16777215) == 0) {
          _1919 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1906)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1906)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1906)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1898))));
        } else {
          _1919 = _1898;
        }
        _1925 = (((float)((uint)((uint)(((int)((uint)((uint)(_1919)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f);
      }
      if (and((_82 == 15), (!or(_1611, and((_82 != 15), ((uint)((int)(_82) + (int)(-12)) < (uint)7)))))) {
        // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
        // Description: The contact ray's first sample is offset by a per-pixel random value scaled by this
        //              factor, so neighbouring pixels start at different distances and the march dithers
        //              instead of banding. On this depth-faded material branch vanilla scales the random by
        //              up to 10 units, which pushes the first sample past small nearby occluders and loses
        //              their contact darkening entirely. The lerp pulls the start scale toward 2 as the
        //              Contact Micro Shadows quality rises; at the Off value it returns the vanilla scale
        //              exactly.
        _1937 = ((lerp((10.0f - (saturate(_117 * 0.001f) * 9.0f)), 2.0f, CONTACT_SHADOW_START_BLEND)) * _1925);
        // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      } else {
        _1937 = _1925;
      }
      if (!_1760) {
        _1941 = saturate(_117 * 0.0625f) * 0.05f;
        _1946 = (_1941 * _105);
        _1947 = (_1941 * _106);
        _1948 = (_1941 * _107);
      } else {
        _1946 = 0.0f;
        _1947 = 0.0f;
        _1948 = 0.0f;
      }
      _1949 = _1946 + _154;
      _1950 = _1947 + _155;
      _1951 = _1948 + _156;
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Seeds the contact-shadow ray carriers with the dominant light direction and the
      //              world-space march origin the native contact path just computed. Runs on the main
      //              path of the native shadow-evaluation gate, so the carriers hold the native values
      //              on every path that can reach the micro detail helper call (which is gated on the
      //              same condition). This block only copies values and changes no native result.
      _rndxMicroDirX = _1629;
      _rndxMicroDirY = _1630;
      _rndxMicroDirZ = _1631;
      _rndxMicroWorldPosX = _1949;
      _rndxMicroWorldPosY = _1950;
      _rndxMicroWorldPosZ = _1951;
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _1953 = _viewRelative[2].x;
      _1955 = _viewRelative[2].y;
      _1957 = _viewRelative[2].z;
      _1959 = _viewRelative[2].w;
      _1963 = mad(_1957, _1951, mad(_1955, _1950, (_1953 * _1949))) + _1959;
      _1966 = mad(_1957, _1724, mad(_1955, _1720, (_1953 * _1716)));
      _1970 = _nearFarProj.x;
      _1974 = select((((_1966 * _1747) + _1963) < _1970), ((_1970 - _1963) / _1966), _1747);
      _1976 = _viewProjRelative[0].x;
      _1977 = _viewProjRelative[1].x;
      _1978 = _viewProjRelative[2].x;
      _1979 = _viewProjRelative[3].x;
      _1981 = _viewProjRelative[0].y;
      _1982 = _viewProjRelative[1].y;
      _1983 = _viewProjRelative[2].y;
      _1984 = _viewProjRelative[3].y;
      _1986 = _viewProjRelative[0].z;
      _1987 = _viewProjRelative[1].z;
      _1988 = _viewProjRelative[2].z;
      _1989 = _viewProjRelative[3].z;
      _1991 = _viewProjRelative[0].w;
      _1992 = _viewProjRelative[1].w;
      _1993 = _viewProjRelative[2].w;
      _1994 = _viewProjRelative[3].w;
      _2006 = mad(_1988, _1951, mad(_1983, _1950, (_1978 * _1949))) + _1993;
      _2010 = mad(_1989, _1951, mad(_1984, _1950, (_1979 * _1949))) + _1994;
      _2014 = (_1974 * _1716) + _1949;
      _2015 = (_1974 * _1720) + _1950;
      _2016 = (_1974 * _1724) + _1951;
      _2032 = mad(_1989, _2016, mad(_1984, _2015, (_1979 * _2014))) + _1994;
      _2033 = (mad(_1986, _1951, mad(_1981, _1950, (_1976 * _1949))) + _1991) / _2010;
      _2034 = (mad(_1987, _1951, mad(_1982, _1950, (_1977 * _1949))) + _1992) / _2010;
      _2035 = _2006 / _2010;
      _2039 = ((mad(_1986, _2016, mad(_1981, _2015, (_1976 * _2014))) + _1991) / _2032) - _2033;
      _2040 = ((mad(_1987, _2016, mad(_1982, _2015, (_1977 * _2014))) + _1992) / _2032) - _2034;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      if (DISPLACED_DEPTH_FLICKER_FIX != 0.f && _1725 > _rndxMarchNativeCount) {
        float _rndxRayPx = max(((_830 * 0.5f) * abs(_2039)), ((_831 * 0.5f) * abs(_2040)));
        _1725 = (int)clamp(floor(_rndxRayPx), float(_rndxMarchNativeCount), float(_1725));
        _rndxMarchUnit = float(_rndxMarchNativeCount) / float(_1725);
      }
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _2043 = 1.0f / ((float)((uint)((uint)(_1725))));
      _2054 = max(_2043, (1.0f / min(1.0f, (max(((_830 * 0.5f) * abs(_2039)), ((_831 * 0.5f) * abs(_2040))) * _2043))));
      _2055 = _2054 * (((mad(_1988, _2016, mad(_1983, _2015, (_1978 * _2014))) + _1993) / _2032) - _2035);
      _2061 = _proj[2].z;
      _2062 = _proj[3].z;
      _2074 = ((_1731 * 0.5f) * max(abs(_2055), (_2035 - ((mad(_2061, _117, 0.0f) + _2006) / (mad(_2062, _117, 0.0f) + _2010))))) * max(0.0625f, _2043);
      _2075 = _2054 * _2043;
      _2077 = (_2039 * 0.5f) * _2075;
      _2079 = (_2040 * -0.5f) * _2075;
      _2080 = _2055 * _2043;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      _2087 = max(_1937 / _rndxMarchUnit, (1.0f / max((abs(_2077) * _830), (abs(_2079) * _831))));
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _2094 = 0.5f / _830;
      _2096 = (((_2033 * 0.5f) + 0.5f) + (_2087 * _2077));
      _2097 = ((0.5f - (_2034 * 0.5f)) + (_2087 * _2079));
      _2098 = ((_2087 * _2080) + _2035);
      _2099 = _1937;
      _2100 = saturate(((_117 * 0.01f) * (1.0f - saturate(dot(float3(_105, _106, _107), float3((-0.0f - (_154 * _158)), (-0.0f - (_155 * _158)), (-0.0f - (_156 * _158))))))) + 0.01f);
      _2101 = 0;
      _2102 = 0;
      _2103 = 0.0f;
      _2104 = 0.0f;
      int __loop_exit_2095 = -1;
      while(true) {
        _2113 = __3__36__0__0__g_depthStencil.Load(int3(((int)(min(max(_2096, _2094), (1.0f - _2094)) * _830)), ((int)(_2097 * _831)), 0));
        _2115 = (uint)((uint)(_2113.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2118 = ((float)((uint)((uint)(_2113.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2119 = _2115 & 127;
        _2120 = (_2101 == 0);
        _2121 = select(_2120, 1.0f, _2100);
        _2123 = _nearFarProj.x;
        _2125 = _2123 / max(1e-07f, _2118);
        _2128 = _2125 - (_2123 / max(1e-07f, _2098));
        _2132 = (abs((_2098 + _2074) - _2118) < _2074);
        _2133 = (int)(uint)(_2132);
        if (_2132) {
          bool __defer_2134_2170 = false;
          if (or((_2119 == 7), or((_2119 == 52), or(((_2115 & 126) == 66), or(((uint)((int)(_2119) + (int)(-5)) < (uint)2), or((_2119 == 107), or((_2119 == 26), or(((uint)((int)(_2119) + (int)(-27)) < (uint)2), or((_2119 == 106), or(((_2115 & 125) == 105), or((_2119 == 18), or((_2119 == 40), ((uint)((int)(_2119) + (int)(-19)) < (uint)2))))))))))))) {
            _2171 = true;
            __defer_2134_2170 = true;
          } else {
            if (and((_2119 != 67), ((uint)((int)(_2119) + (int)(-51)) < (uint)17))) {
              _2171 = (_2125 < 32.0f);
              __defer_2134_2170 = true;
            } else {
              _2178 = _2133;
            }
          }
          if (__defer_2134_2170) {
            _2178 = ((int)(uint)((int)(and((_2128 < 0.0f), (_2128 > select(_2171, -0.08f, -1.0f))))));
          }
        } else {
          _2178 = _2133;
        }
        if (!(_2178 == 0)) {
          if ((uint)_2119 > (uint)11) {
            if (!((uint)_2119 < (uint)16)) {
              if (!(_2119 == 17)) {
                if (!(_2119 == 16)) {
                  if (!or((_2119 == 18), or((_2119 == 107), ((uint)((int)(_2119) + (int)(-19)) < (uint)2)))) {
                    if (!(_2119 == 66)) {
                      if (!(_2119 == 40)) {
                        _2203 = 0.0f;
                      } else {
                        _2203 = 0.15f;
                      }
                    } else {
                      _2203 = 0.1f;
                    }
                  } else {
                    _2203 = 0.15f;
                  }
                } else {
                  _2203 = 0.1f;
                }
              } else {
                _2203 = 0.7f;
              }
            } else {
              _2203 = 0.9f;
            }
          } else {
            if (!(_2119 == 11)) {
              _2203 = 0.0f;
            } else {
              _2203 = 0.1f;
            }
          }
          _2205 = saturate(_2125 * 0.015625f);  // [sem: expr_sat]
          _2208 = (1.0f - _2205) + (_2205 * _2203);
          _2223 = _2119;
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
          if (MICRO_SHADOW_FLICKER_FIX != 0.f && !_2120) {
            float _rndxJitterPx = (length(_temporalAAJitter.xy - _temporalAAJitter.zw) > 0.0f) ? 1.0f : 0.0f;
            float _rndxStepPx = max(length(float2((_2100 * _2077) * _bufferSizeAndInvSize.x, (_2100 * _2079) * _bufferSizeAndInvSize.y)), 1.0f);
            float _rndxGradPerPx = abs(_2118 - _2103) / _rndxStepPx;
            float _rndxBand = _rndxGradPerPx * _rndxJitterPx;
            float _rndxMargin = _2074 - abs((_2098 + _2074) - _2118);
            _rndxEvidenceW = (_rndxBand > 0.0f) ? saturate(_rndxMargin / _rndxBand) : 1.0f;
          }
          float _rndxMicroFarAccum = (saturate(1.0f - ((_2208 * _2208) * _2203)) * (1.0f - _2104)) * saturate((-0.0f - _2128) / (_2099 * 0.0046548597f)) * _rndxEvidenceW;
          _2224 = saturate((_rndxMicroFarAccum * lerp(1.0f, 0.7f, CONTACT_SHADOW_BASE_TUNING)) + _2104);
          // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
        } else {
          _2223 = _2102;
          _2224 = _2104;  // [sem: expr_sat]
        }
        if (and((_2119 != 0), (_2224 > 0.95f))) {
          __loop_exit_2095 = 0;
          break;
        } else {
          if ((uint)_2101 < (uint)((int)(_1725) + (int)(-1))) {
            _2248 = ((_2121 * _2077) + _2096);
            _2249 = ((_2121 * _2079) + _2097);
            _2250 = ((_2121 * _2080) + _2098);
            // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
            _2251 = ((_2121 * _rndxMarchUnit) + _2099);
            // RenoDX: <<< [Patch: ContactMarchNativeUnits]
            _2252 = _2118;
          } else {
            _2248 = _2096;
            _2249 = _2097;
            _2250 = _2098;
            _2251 = _2099;
            _2252 = _2103;
          }
          _2253 = (int)(_2101) + (int)(1);
          if ((uint)_2253 < (uint)_1725) {
            _2096 = _2248;
            _2097 = _2249;
            _2098 = _2250;
            _2099 = _2251;
            _2100 = _2121;  // [sem: expr_sat]
            _2101 = _2253;
            _2102 = _2223;
            _2103 = _2252;
            _2104 = _2224;
            continue;
          } else {
            _2265 = 0.0f;
            _2266 = 0.0f;
            _2267 = -1.0f;
            _2268 = 0.0f;
            _2269 = _2223;
          }
        }
        __loop_exit_2095 = 1;
        break;
        break;
      }
      if (__loop_exit_2095 == 0) {
        if (!_2120) {
          // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
          _2256 = (saturate((_2103 - _2118) / (_2103 - _2098)) - min(_2099 / _rndxMarchUnit, _2121));
          // RenoDX: <<< [Patch: ContactMarchNativeUnits]
        } else {
          _2256 = 0.0f;
        }
        _2265 = ((_2256 * _2077) + _2096);
        _2266 = ((_2256 * _2079) + _2097);
        _2267 = ((_2256 * _2080) + _2098);
        _2268 = _2118;
        _2269 = _2119;
      }
      _2273 = (_2224 > 0.0f);
      bool __defer_2264_2284 = false;
      if (_2267 > 0.0f) {
        if (or(_2273, and(and((_2265 >= 0.0f), (_2265 <= 1.0f)), and((_2266 >= 0.0f), (_2266 <= 1.0f))))) {
          __defer_2264_2284 = true;
        } else {
          _2455 = 0.0f;
        }
      } else {
        if (_2273) {
          __defer_2264_2284 = true;
        } else {
          _2455 = 0.0f;
        }
      }
      if (__defer_2264_2284) {
        _2287 = (_2265 * 2.0f) + -1.0f;
        _2288 = 1.0f - (_2266 * 2.0f);
        _2290 = _invViewProjRelative[0].x;
        _2291 = _invViewProjRelative[1].x;
        _2292 = _invViewProjRelative[2].x;
        _2293 = _invViewProjRelative[3].x;
        _2295 = _invViewProjRelative[0].y;
        _2296 = _invViewProjRelative[1].y;
        _2297 = _invViewProjRelative[2].y;
        _2298 = _invViewProjRelative[3].y;
        _2300 = _invViewProjRelative[0].z;
        _2301 = _invViewProjRelative[1].z;
        _2302 = _invViewProjRelative[2].z;
        _2303 = _invViewProjRelative[3].z;
        _2305 = _invViewProjRelative[0].w;
        _2306 = _invViewProjRelative[1].w;
        _2307 = _invViewProjRelative[2].w;
        _2308 = _invViewProjRelative[3].w;
        _2324 = mad(_2303, _2267, mad(_2298, _2288, (_2293 * _2287))) + _2308;
        if (!(_2269 == 19)) {
          if (_2269 == 2) {
            if (!(_82 == 2)) {
              _2350 = 0.0f;
              _2352 = _2350;
            } else {
              _2352 = 20.0f;
            }
          } else {
            if (_2269 == 3) {
              _2350 = 0.0f;
              _2352 = _2350;
            } else {
              if (_2269 == 21) {
                if (!(_82 == 21)) {
                  _2350 = 0.0f;
                  _2352 = _2350;
                } else {
                  _2352 = 20.0f;
                }
              } else {
                _2341 = (_2269 == 22);
                if (!and((_82 == 22), _2341)) {
                  _2350 = select(_2341, 0.0f, 1.0f);
                  _2352 = _2350;
                } else {
                  _2352 = 20.0f;
                }
              }
            }
          }
        } else {
          _2350 = 1.0f;
          _2352 = _2350;
        }
        if (and(_560, (_2224 == 1.0f))) {
          _2376 = saturate(((((_1747 * 0.9375f) - max(0.0f, dot(float3(_1716, _1720, _1724), float3((((mad(_2300, _2267, mad(_2295, _2288, (_2290 * _2287))) + _2305) / _2324) - _1949), (((mad(_2301, _2267, mad(_2296, _2288, (_2291 * _2287))) + _2306) / _2324) - _1950), (((mad(_2302, _2267, mad(_2297, _2288, (_2292 * _2287))) + _2307) / _2324) - _1951))))) * ((_117 * 0.015625f) + 1.5f)) / _1747) * 0.9375f);
        } else {
          _2376 = _2224;  // [sem: expr_sat]
        }
        _2377 = _2376 * saturate(exp2(min(0.0f, (((_117 * 0.018666666f) + 0.13333334f) + (_2352 * ((_2123 / max(1e-07f, _2268)) - (_2123 / max(1e-07f, _2267)))))) * 1.442695f));
        _2378 = _2269 & -2;
        bool __defer_2375_2388 = false;
        if (!(_2378 == 6)) {
          bool __defer_2380_2390 = false;
          if ((((_82 == 33) && (_2269 == 33)) || (!(_82 == 33) && (and((_82 == 53), (_2269 == 53)))))) {
            __defer_2375_2388 = true;
          } else {
            __defer_2380_2390 = true;
          }
          if (__defer_2380_2390) {
            bool __defer_2390_2444 = false;
            if (!(or((_2269 == 52), (_2378 == 66))) || ((or((_2269 == 52), (_2378 == 66))) && (!(or((_1609 == 66), (_82 == 52)))))) {
              __defer_2390_2444 = true;
            } else {
              _2400 = _bufferSizeAndInvSize.x;
              _2401 = _bufferSizeAndInvSize.y;
              _2407 = __3__36__0__0__g_baseColor.Load(int3(((int)(_2400 * _2265)), ((int)(_2401 * _2266)), 0));  // [sem: _3__36__0__0__g_baseColor_load]
              _2413 = ((float)((uint)((uint)(((uint)((uint)(_2407.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2416 = ((float)((uint)((uint)(_2407.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2420 = ((float)((uint)((uint)(((uint)((uint)(_2407.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2421 = _2413 * _2413;
              _2422 = _2416 * _2416;
              _2423 = _2420 * _2420;
              _2455 = (saturate(1.0f - (dot(float3((((_2421 * 0.61312f) + (_2422 * 0.33951f)) + (_2423 * 0.04737f)), (((_2421 * 0.0702f) + (_2422 * 0.91636f)) + (_2423 * 0.01345f)), (((_2421 * 0.02062f) + (_2422 * 0.10958f)) + (_2423 * 0.8698f))), float3(0.212671f, 0.71516f, 0.072169f)) * 0.875f)) * _2377);
            }
            if (__defer_2390_2444) {
              if (!_172) {
                if ((uint)((int)((uint)((uint)(_2269)) + (uint)(-51))) < (uint)17) {
                  _2452 = saturate(_117 * 0.03125f);  // [sem: expr_sat]
                } else {
                  _2452 = 1.0f;  // [sem: expr_sat]
                }
                _2455 = (_2452 * _2377);
              } else {
                _2455 = _2377;
              }
            }
          }
        } else {
          __defer_2375_2388 = true;
        }
        if (__defer_2375_2388) {
          _2455 = (_2377 * 0.01f);
        }
      }
      _2459 = saturate(1.0f - _2455);  // [sem: expr_sat]
    } else {
      _2459 = 1.0f;  // [sem: expr_sat]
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
    if (_1599 > 0.0f) {
      _2459 = ApplyContactMicroDetailShadowPrevious(
          _2459,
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
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f && _2459 < 1.0f) {
        float2 _rndxMicroScreenUV = float2((_62 + 0.5f) * _bufferSizeAndInvSize.z,
                                           (_63 + 0.5f) * _bufferSizeAndInvSize.w);
        float2 _rndxMicroEdgeDist = min(_rndxMicroScreenUV, 1.0f - _rndxMicroScreenUV);
        float _rndxMicroEdgeFade = saturate(min(_rndxMicroEdgeDist.x, _rndxMicroEdgeDist.y) * 10.0f);
        _2459 = lerp(lerp(1.0f, _2459, 0.5f), _2459, _rndxMicroEdgeFade);
      }
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
    // RenoDX: >>> [Patch: ContactMicroShadowsLab]
    // Description: The previous code above runs when it is selected; otherwise its tuning is off
    //              and the rebuilt helper adds its shadow here, per colour channel.
    float3 _labMicro = _2459;
    if (MICRO_SHADOW_LAB_PREVIOUS == 0.f && _1599 > 0.0f) {
      float4 _labColor = ApplyContactMicroDetailShadowColor(_2459, _1599, float2(_62, _63), _117, _82);
      _labMicro = _labColor.rgb;
      _2459 = _labColor.a;
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsLab]
    _2460 = min(_1599, _2459);
    _2477 = float(saturate((half)(half(min(_1599, _labMicro.r) * float(_1120)))));
    _2478 = float(saturate((half)(half(min(_1599, _labMicro.g) * float(_1121)))));
    _2479 = float(saturate((half)(half(min(_1599, _labMicro.b) * float(_1122)))));
    _2480 = saturate((1.0f - _556) + (exp2(log2(saturate(_1586)) * 0.45454544f) * _556));  // [sem: expr_sat]
  }
  __3__38__0__1__g_shadowColorResultUAV[int2(_60, _61)] = float4((half)(half(_2477)), (half)(half(_2478)), (half)(half(_2479)), (half)(half(_2480)));
}
