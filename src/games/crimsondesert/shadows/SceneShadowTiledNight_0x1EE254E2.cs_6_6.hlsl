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
  int4 _30;
  int _31;
  int _32;
  int _33;
  int _34;
  int _40;
  int _44;
  uint _56;
  uint _57;
  float _58;
  float _59;
  float _63;
  float _64;
  float _67;
  float _70;
  uint _72;
  int _74;
  float _77;
  int _78;
  uint _80;
  float _96;
  float _97;
  float _98;
  float _100;
  float _101;
  float _102;
  float _103;
  bool _105;
  int _373;
  float _552;
  float _565;
  float _566;
  float _567;
  float _641;
  int _642;
  float _643;
  float _707;
  int _708;
  int _709;
  float _710;
  float _772;
  int _773;
  int _774;
  float _823;
  int _824;
  int _825;
  int _984;
  int _1504;
  float _1607;
  float _1608;
  half _1609;
  half _1610;
  half _1611;
  float _1663;
  float _1664;
  float _1665;
  float _1763;
  float _1779;
  int _1816;
  float _1822;
  float _1834;
  float _1843;
  float _1844;
  float _1845;
  float _1991;
  float _1992;
  float _1993;
  float _1994;
  float _1995;
  int _1996;
  int _1997;
  float _1998;
  float _1999;
  bool _2066;
  int _2073;
  float _2098;
  int _2118;
  float _2119;
  float _2143;
  float _2144;
  float _2145;
  float _2146;
  float _2147;
  float _2151;
  float _2160;
  float _2161;
  float _2162;
  float _2163;
  int _2164;
  float _2225;
  float _2227;
  float _2251;
  float _2324;
  float _2327;
  float _2331;
  float _2349;
  float _2350;
  float _2351;
  float _2352;
  float _108;
  float _111;
  float _112;
  float _113;
  float _115;
  float _116;
  float _117;
  float _118;
  float _120;
  float _121;
  float _122;
  float _123;
  float _125;
  float _126;
  float _127;
  float _128;
  float _130;
  float _131;
  float _132;
  float _133;
  float _149;
  float _150;
  float _151;
  float _152;
  float _154;
  int _165;
  int _167;
  bool _168;
  float _170;
  float _171;
  float _172;
  float _174;
  float _175;
  float _176;
  float _178;
  float _179;
  float _180;
  float _182;
  float _183;
  float _184;
  float _188;
  float _192;
  float _196;
  float _207;
  float _218;
  float _219;
  float _224;
  float _229;
  uint _240;
  uint _248;
  uint _256;
  uint _264;
  uint _272;
  uint _280;
  uint _288;
  uint _296;
  uint _304;
  uint _312;
  uint _320;
  uint _328;
  uint _336;
  uint _344;
  uint _352;
  uint _360;
  uint _378;
  float _385;
  float _391;
  float _392;
  float _394;
  float _397;
  float _398;
  float _401;
  float _403;
  float _405;
  float _406;
  float _411;
  float4 _415;
  float _420;
  float _425;
  float _427;
  float _434;
  float _440;
  float _441;
  float _444;
  float _445;
  float _450;
  float4 _452;
  float _461;
  float _463;
  float _470;
  float _477;
  float _478;
  float _481;
  float _482;
  float _487;
  float4 _489;
  float _498;
  float _500;
  float _507;
  float _514;
  float _515;
  float _518;
  float _519;
  float _524;
  float4 _526;
  float _535;
  float _537;
  float _544;
  float _555;
  bool _556;
  float _569;
  float _575;
  float _577;
  float _578;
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
  float _595;
  float _599;
  float _603;
  float _604;
  float _605;
  float _630;
  float _631;
  float _637;
  float _645;
  float _646;
  float _647;
  float _649;
  float _650;
  float _651;
  float _653;
  float _654;
  float _655;
  float _657;
  float _658;
  float _659;
  float _663;
  float _667;
  float _671;
  float _696;
  float _697;
  float _703;
  bool _711;
  float _714;
  float _716;
  float _717;
  float _718;
  float _719;
  float _720;
  float _721;
  float _723;
  float _724;
  float _725;
  float _726;
  float _727;
  float _728;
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
  float _748;
  float _752;
  float _756;
  float _757;
  float _758;
  float _776;
  float _777;
  float _778;
  float _779;
  float _780;
  float _781;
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
  float _801;
  float _805;
  float _809;
  float _826;
  float _827;
  uint _841;
  uint _849;
  uint _857;
  uint _865;
  uint _873;
  uint _881;
  uint _889;
  uint _897;
  uint _905;
  uint _913;
  uint _921;
  uint _929;
  uint _937;
  uint _945;
  uint _953;
  uint _961;
  bool _963;
  float _965;
  float _966;
  float _967;
  float _968;
  float _969;
  float _971;
  float _985;
  float _986;
  float _987;
  float _994;
  float _996;
  float _1000;
  float _1001;
  float _1002;
  float _1009;
  half4 _1016;
  float _1030;
  float _1031;
  half4 _1040;
  float _1056;
  float _1057;
  half4 _1066;
  float _1082;
  float _1083;
  half4 _1092;
  float _1108;
  float _1109;
  half4 _1118;
  float _1134;
  float _1135;
  half4 _1144;
  float _1160;
  float _1161;
  half4 _1170;
  float _1186;
  float _1187;
  half4 _1196;
  float _1212;
  float _1213;
  half4 _1222;
  float _1238;
  float _1239;
  half4 _1248;
  float _1264;
  float _1265;
  half4 _1274;
  float _1290;
  float _1291;
  half4 _1300;
  float _1316;
  float _1317;
  half4 _1326;
  float _1342;
  float _1343;
  half4 _1352;
  float _1368;
  float _1369;
  half4 _1378;
  float _1394;
  float _1395;
  half4 _1404;
  float _1410;
  float _1411;
  half _1466;
  half _1467;
  half _1468;
  float _1471;
  float _1472;
  float _1473;
  float _1474;
  float _1489;
  float _1490;
  float _1491;
  float _1492;
  float _1493;
  float _1505;
  float _1506;
  float _1513;
  float _1515;
  float _1519;
  float _1520;
  float _1521;
  float _1528;
  float _1544;
  float _1545;
  float _1566;
  float _1567;
  float _1588;
  float _1589;
  float _1600;
  float _1601;
  bool _1612;
  float _1614;
  float _1618;
  float _1630;
  float _1633;
  int _1643;
  bool _1644;
  bool _1645;
  bool _1646;
  float _1647;
  float _1650;
  float _1654;
  float _1657;
  float _1658;
  float _1660;
  float _1661;
  int _1666;
  int _1670;
  uint _1676;
  int _1681;
  int _1686;
  float _1687;
  float _1698;
  float _1699;
  float _1704;
  float _1719;
  float _1720;
  float _1724;
  float _1727;
  float _1730;
  float _1731;
  float _1733;
  float _1736;
  float _1737;
  float _1738;
  float _1739;
  float _1748;
  float _1752;
  float _1756;
  int _1757;
  float _1769;
  float _1791;
  bool _1792;
  float _1796;
  float _1838;
  float _1846;
  float _1847;
  float _1848;
  float _1850;
  float _1852;
  float _1854;
  float _1856;
  float _1860;
  float _1863;
  float _1869;
  float _1871;
  float _1872;
  float _1873;
  float _1874;
  float _1876;
  float _1877;
  float _1878;
  float _1879;
  float _1881;
  float _1882;
  float _1883;
  float _1884;
  float _1886;
  float _1887;
  float _1888;
  float _1889;
  float _1901;
  float _1905;
  float _1909;
  float _1910;
  float _1911;
  float _1927;
  float _1928;
  float _1929;
  float _1930;
  float _1934;
  float _1935;
  float _1938;
  float _1949;
  float _1950;
  float _1956;
  float _1957;
  float _1969;
  float _1970;
  float _1972;
  float _1974;
  float _1975;
  float _1982;
  float _1989;
  uint _2008;
  int _2010;
  float _2013;
  int _2014;
  bool _2015;
  float _2016;
  float _2018;
  float _2020;
  float _2023;
  bool _2027;
  int _2028;
  float _2100;
  float _2103;
  int _2148;
  bool _2168;
  float _2182;
  float _2183;
  float _2199;
  bool _2216;
  float _2252;
  int _2253;
  uint4 _2279;
  float _2285;
  float _2288;
  float _2292;
  float _2293;
  float _2294;
  float _2295;
  float _2332;
  int __loop_jump_target = -1;
  int _16[4];
  float _24[2];
  float _25[2];
  float _26[2];
  _30 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _31 = _30.x;
  _32 = _30.y;
  _33 = _30.z;
  _34 = _30.w;
  _16[0] = _31;
  _16[1] = _32;
  _16[2] = _33;
  _16[3] = _34;
  _40 = _16[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _44 = select((((int)(SV_GroupID.x) & 16) == 0), _40, ((uint)((uint)(_40)) >> 16));
  _56 = (uint)((uint)((int)((int)(((int)((uint)((uint)(_44)) << 2)) & 1020) | (int)((int)(SV_GroupID.x) & 3)) << 3)) + (uint)(SV_GroupThreadID.x);
  _57 = (uint)((uint)((int)((int)(((uint)((uint)(_44)) >> 6) & 1020) | (int)(((uint)(SV_GroupID.x) >> 2) & 3)) << 3)) + (uint)(SV_GroupThreadID.y);
  _58 = (float)((uint)((uint)(_56)));
  _59 = (float)((uint)((uint)(_57)));
  _63 = _bufferSizeAndInvSize.z;
  _64 = _bufferSizeAndInvSize.w;
  _67 = ((_63 * 2.0f) * (_58 + 0.5f)) + -1.0f;
  _70 = 1.0f - ((_64 * 2.0f) * (_59 + 0.5f));
  _72 = __3__36__0__0__g_depthStencil.Load(int3(_56, _57, 0));  // [sem: _3__36__0__0__g_depthStencil_load]
  _74 = (uint)((uint)(_72.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _77 = ((float)((uint)((uint)(_72.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _78 = _74 & 127;
  _80 = __3__36__0__0__g_sceneNormal.Load(int3(_56, _57, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
  _96 = min(1.0f, ((((float)((uint)((uint)(_80.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _97 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_80.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _98 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_80.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _100 = rsqrt(dot(float3(_96, _97, _98), float3(_96, _97, _98)));  // [sem: invLength]
  _101 = _100 * _96;
  _102 = _100 * _97;
  _103 = _100 * _98;
  _105 = (_77 == 1.0f);
  if (or((_77 < 1e-07f), _105)) {
    _108 = select(_105, 0.0f, 1.0f);
    _2349 = _108;
    _2350 = _108;
    _2351 = _108;
    _2352 = _108;  // [sem: expr_sat]
  } else {
    _111 = _nearFarProj.x;
    _112 = max(1e-07f, _77);
    _113 = _111 / _112;
    _115 = _invViewProjRelative[0].x;
    _116 = _invViewProjRelative[1].x;
    _117 = _invViewProjRelative[2].x;
    _118 = _invViewProjRelative[3].x;
    _120 = _invViewProjRelative[0].y;
    _121 = _invViewProjRelative[1].y;
    _122 = _invViewProjRelative[2].y;
    _123 = _invViewProjRelative[3].y;
    _125 = _invViewProjRelative[0].z;
    _126 = _invViewProjRelative[1].z;
    _127 = _invViewProjRelative[2].z;
    _128 = _invViewProjRelative[3].z;
    _130 = _invViewProjRelative[0].w;
    _131 = _invViewProjRelative[1].w;
    _132 = _invViewProjRelative[2].w;
    _133 = _invViewProjRelative[3].w;
    _149 = mad(_128, _112, mad(_123, _70, (_118 * _67))) + _133;
    _150 = (mad(_125, _112, mad(_120, _70, (_115 * _67))) + _130) / _149;
    _151 = (mad(_126, _112, mad(_121, _70, (_116 * _67))) + _131) / _149;
    _152 = (mad(_127, _112, mad(_122, _70, (_117 * _67))) + _132) / _149;
    _154 = rsqrt(dot(float3(_150, _151, _152), float3(_150, _151, _152)));  // [sem: invLength]
    _24[0] = 0.0f;
    _25[0] = 0.0f;
    _26[0] = 0.0f;
    _24[1] = 0.0f;
    _25[1] = 0.0f;
    _26[1] = 0.0f;
    _165 = _frameNumber.x;
    _167 = (int)(_78) + (int)(-51);
    _168 = ((uint)_167 < (uint)17);
    _170 = _terrainShadowProjRelativeTexScale[0].x;
    _171 = _terrainShadowProjRelativeTexScale[1].x;
    _172 = _terrainShadowProjRelativeTexScale[2].x;
    _174 = _terrainShadowProjRelativeTexScale[0].y;
    _175 = _terrainShadowProjRelativeTexScale[1].y;
    _176 = _terrainShadowProjRelativeTexScale[2].y;
    _178 = _terrainShadowProjRelativeTexScale[0].z;
    _179 = _terrainShadowProjRelativeTexScale[1].z;
    _180 = _terrainShadowProjRelativeTexScale[2].z;
    _182 = _terrainShadowProjRelativeTexScale[0].w;
    _183 = _terrainShadowProjRelativeTexScale[1].w;
    _184 = _terrainShadowProjRelativeTexScale[2].w;
    _188 = mad(_178, _152, mad(_174, _151, (_170 * _150))) + _182;
    _192 = mad(_179, _152, mad(_175, _151, (_171 * _150))) + _183;
    _196 = mad(_180, _152, mad(_176, _151, (_172 * _150))) + _184;
    if (saturate(_188) == _188) {
      if (and((_196 >= 0.0001f), and((_196 <= 1.0f), (saturate(_192) == _192)))) {
        _207 = (float)((uint)((uint)(_165)));
        _218 = (frac(((_207 * 92.0f) + _58) * 0.0078125f) * 128.0f) + -64.34062f;
        _219 = (frac(((_207 * 71.0f) + _59) * 0.0078125f) * 128.0f) + -72.46562f;
        _224 = frac(dot(float3((_218 * _218), (_219 * _219), (_219 * _218)), float3(20.390625f, 60.703125f, 2.4281209f)));
        _229 = _bufferSizeAndInvSize.x;
        _240 = (uint)((uint)((((int)((uint)((uint)((uint)(_165)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_165)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_165)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_59 * _229) + _58));
        _248 = (uint)((uint)((((int)((uint)((uint)((uint)(_240)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_240)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_240)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_165));
        _256 = (uint)((uint)((((int)((uint)((uint)((uint)(_248)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_248)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_248)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_240));
        _264 = (uint)((uint)((((int)((uint)((uint)((uint)(_256)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_256)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_256)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_248));
        _272 = (uint)((uint)((((int)((uint)((uint)((uint)(_264)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_264)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_264)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_256));
        _280 = (uint)((uint)((((int)((uint)((uint)((uint)(_272)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_272)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_272)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_264));
        _288 = (uint)((uint)((((int)((uint)((uint)((uint)(_280)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_280)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_280)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_272));
        _296 = (uint)((uint)((((int)((uint)((uint)((uint)(_288)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_288)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_288)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_280));
        _304 = (uint)((uint)((((int)((uint)((uint)((uint)(_296)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_296)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_296)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_288));
        _312 = (uint)((uint)((((int)((uint)((uint)((uint)(_304)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_304)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_304)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_296));
        _320 = (uint)((uint)((((int)((uint)((uint)((uint)(_312)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_312)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_312)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_304));
        _328 = (uint)((uint)((((int)((uint)((uint)((uint)(_320)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_320)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_320)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_312));
        _336 = (uint)((uint)((((int)((uint)((uint)((uint)(_328)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_328)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_328)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_320));
        _344 = (uint)((uint)((((int)((uint)((uint)((uint)(_336)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_336)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_336)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_328));
        _352 = (uint)((uint)((((int)((uint)((uint)((uint)(_344)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_344)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_344)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_336));
        _360 = (uint)((uint)((((int)((uint)((uint)((uint)(_352)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_352)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_352)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_344));
        if ((_352 & 16777215) == 0) {
          _373 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_360)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_360)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_360)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_352))));
        } else {
          _373 = _352;
        }
        _378 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_373)) * (uint)(48271))) & 16777215)))) * 3.8146377e-06f);
        _385 = frac((((float)((uint)((uint)(_378)))) * 0.015625f) + (((float)((uint)((uint)(((int)((uint)(_224 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f));
        _391 = (_385 * 2.0f) + -1.0f;
        _392 = (((float)((uint)((uint)(reversebits(_378) ^ ((int)((uint)(_224 * 2.8747837e+08f))))))) * 4.656613e-10f) + -1.0f;
        _394 = rsqrt(dot(float2(_391, _392), float2(_391, _392)));  // [sem: invLength]
        _397 = _jitterOffset[0].x;
        _398 = _jitterOffset[0].y;
        _401 = ((_385 * 0.0009765625f) + -0.00048828125f) * _394;
        _403 = (_392 * _394) * 0.00048828125f;
        _405 = (_401 * _397) + _188;
        _406 = (_403 * _398) + _192;
        _411 = frac((_405 * 1024.0f) + -0.5f);
        _415 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_405, _406));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _420 = _196 + -0.005f;
        _425 = select((_415.w > _420), 1.0f, 0.0f);
        _427 = select((_415.x > _420), 1.0f, 0.0f);
        _434 = ((select((_415.z > _420), 1.0f, 0.0f) - _425) * _411) + _425;
        _440 = _jitterOffset[1].x;
        _441 = _jitterOffset[1].y;
        _444 = (_440 * _401) + _188;
        _445 = (_441 * _403) + _192;
        _450 = frac((_444 * 1024.0f) + -0.5f);
        _452 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_444, _445));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _461 = select((_452.w > _420), 1.0f, 0.0f);
        _463 = select((_452.x > _420), 1.0f, 0.0f);
        _470 = ((select((_452.z > _420), 1.0f, 0.0f) - _461) * _450) + _461;
        _477 = _jitterOffset[2].x;
        _478 = _jitterOffset[2].y;
        _481 = (_477 * _401) + _188;
        _482 = (_478 * _403) + _192;
        _487 = frac((_481 * 1024.0f) + -0.5f);
        _489 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_481, _482));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _498 = select((_489.w > _420), 1.0f, 0.0f);
        _500 = select((_489.x > _420), 1.0f, 0.0f);
        _507 = ((select((_489.z > _420), 1.0f, 0.0f) - _498) * _487) + _498;
        _514 = _jitterOffset[3].x;
        _515 = _jitterOffset[3].y;
        _518 = (_514 * _401) + _188;
        _519 = (_515 * _403) + _192;
        _524 = frac((_518 * 1024.0f) + -0.5f);
        _526 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_518, _519));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _535 = select((_526.w > _420), 1.0f, 0.0f);
        _537 = select((_526.x > _420), 1.0f, 0.0f);
        _544 = ((select((_526.z > _420), 1.0f, 0.0f) - _535) * _524) + _535;
        _552 = ((((saturate((((((select((_452.y > _420), 1.0f, 0.0f) - _463) * _450) + _463) - _470) * frac((_445 * 1024.0f) + -0.5f)) + _470) + saturate((((((select((_415.y > _420), 1.0f, 0.0f) - _427) * _411) + _427) - _434) * frac((_406 * 1024.0f) + -0.5f)) + _434)) + saturate((((((select((_489.y > _420), 1.0f, 0.0f) - _500) * _487) + _500) - _507) * frac((_482 * 1024.0f) + -0.5f)) + _507)) + saturate((((((select((_526.y > _420), 1.0f, 0.0f) - _537) * _524) + _537) - _544) * frac((_519 * 1024.0f) + -0.5f)) + _544)) * 0.25f);
      } else {
        _552 = 1.0f;
      }
    } else {
      _552 = 1.0f;
    }
    _555 = min(max((_113 * 0.002f), 0.005f), 0.5f);
    _556 = ((uint)_167 > (uint)16);
    if (_556) {
      _565 = ((_555 * _101) + _150);
      _566 = ((_555 * _102) + _151);
      _567 = ((_555 * _103) + _152);
    } else {
      _565 = _150;
      _566 = _151;
      _567 = _152;
    }
    _569 = _dynmaicShadowSizeAndInvSize.y;
    _575 = sqrt(((_151 * _151) + (_150 * _150)) + (_152 * _152));
    _577 = _dynamicShadowProjRelativeTexScale[1][0].x;
    _578 = _dynamicShadowProjRelativeTexScale[1][1].x;
    _579 = _dynamicShadowProjRelativeTexScale[1][2].x;
    _581 = _dynamicShadowProjRelativeTexScale[1][0].y;
    _582 = _dynamicShadowProjRelativeTexScale[1][1].y;
    _583 = _dynamicShadowProjRelativeTexScale[1][2].y;
    _585 = _dynamicShadowProjRelativeTexScale[1][0].z;
    _586 = _dynamicShadowProjRelativeTexScale[1][1].z;
    _587 = _dynamicShadowProjRelativeTexScale[1][2].z;
    _589 = _dynamicShadowProjRelativeTexScale[1][0].w;
    _590 = _dynamicShadowProjRelativeTexScale[1][1].w;
    _591 = _dynamicShadowProjRelativeTexScale[1][2].w;
    _595 = mad(_585, _567, mad(_581, _566, (_577 * _565))) + _589;
    _599 = mad(_586, _567, mad(_582, _566, (_578 * _565))) + _590;
    _603 = mad(_587, _567, mad(_583, _566, (_579 * _565))) + _591;
    _604 = 4.0f / _569;
    _605 = 1.0f - _604;
    if (!or(or((!(_595 <= _605)), (!(_595 >= _604))), (!(_599 <= _605)))) {
      if (and((_575 < 128.0f), and((_603 >= -1.0f), and((_603 <= 1.0f), (_599 >= _604))))) {
        _630 = max(0.0f, ((abs((_595 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _631 = max(0.0f, ((abs((_599 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _24[1] = _595;
        _25[1] = _599;
        _26[1] = _603;
        _637 = _terrainNormalParams.y;
        _641 = select((_637 > 0.0f), 2e-05f, 8e-05f);
        _642 = 1;
        _643 = sqrt((_631 * _631) + (_630 * _630));
      } else {
        _641 = 0.0f;
        _642 = 0;
        _643 = 0.0f;
      }
    } else {
      _641 = 0.0f;
      _642 = 0;
      _643 = 0.0f;
    }
    _645 = _dynamicShadowProjRelativeTexScale[0][0].x;
    _646 = _dynamicShadowProjRelativeTexScale[0][1].x;
    _647 = _dynamicShadowProjRelativeTexScale[0][2].x;
    _649 = _dynamicShadowProjRelativeTexScale[0][0].y;
    _650 = _dynamicShadowProjRelativeTexScale[0][1].y;
    _651 = _dynamicShadowProjRelativeTexScale[0][2].y;
    _653 = _dynamicShadowProjRelativeTexScale[0][0].z;
    _654 = _dynamicShadowProjRelativeTexScale[0][1].z;
    _655 = _dynamicShadowProjRelativeTexScale[0][2].z;
    _657 = _dynamicShadowProjRelativeTexScale[0][0].w;
    _658 = _dynamicShadowProjRelativeTexScale[0][1].w;
    _659 = _dynamicShadowProjRelativeTexScale[0][2].w;
    _663 = mad(_653, _567, mad(_649, _566, (_645 * _565))) + _657;
    _667 = mad(_654, _567, mad(_650, _566, (_646 * _565))) + _658;
    _671 = mad(_655, _567, mad(_651, _566, (_647 * _565))) + _659;
    if (!or(or((!(_663 >= _604)), (!(_663 <= _605))), (!(_667 <= _605)))) {
      if (and((_575 < 128.0f), and((_671 >= -1.0f), and((_667 >= _604), (_671 <= 1.0f))))) {
        _696 = max(0.0f, ((abs((_663 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _697 = max(0.0f, ((abs((_667 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _24[0] = _663;
        _25[0] = _667;
        _26[0] = _671;
        _703 = _terrainNormalParams.y;
        _707 = select((_703 > 0.0f), 5e-06f, 2e-05f);
        _708 = 1;
        _709 = 0;
        _710 = sqrt((_697 * _697) + (_696 * _696));
      } else {
        _707 = _641;
        _708 = _642;
        _709 = _642;
        _710 = _643;
      }
    } else {
      _707 = _641;
      _708 = _642;
      _709 = _642;
      _710 = _643;
    }
    _711 = (_708 == 0);
    [branch]
    if (_711) {
      _714 = _shadowSizeAndInvSize.y;
      _716 = _viewPos.x;
      _717 = _viewPos.y;
      _718 = _viewPos.z;
      _719 = _716 + _565;
      _720 = _717 + _566;
      _721 = _718 + _567;
      _723 = _staticShadowPosition[1].x;
      _724 = _staticShadowPosition[1].y;
      _725 = _staticShadowPosition[1].z;
      _726 = _719 - _723;
      _727 = _720 - _724;
      _728 = _721 - _725;
      _730 = _shadowProjRelativeTexScale[1][0].x;
      _731 = _shadowProjRelativeTexScale[1][1].x;
      _732 = _shadowProjRelativeTexScale[1][2].x;
      _734 = _shadowProjRelativeTexScale[1][0].y;
      _735 = _shadowProjRelativeTexScale[1][1].y;
      _736 = _shadowProjRelativeTexScale[1][2].y;
      _738 = _shadowProjRelativeTexScale[1][0].z;
      _739 = _shadowProjRelativeTexScale[1][1].z;
      _740 = _shadowProjRelativeTexScale[1][2].z;
      _742 = _shadowProjRelativeTexScale[1][0].w;
      _743 = _shadowProjRelativeTexScale[1][1].w;
      _744 = _shadowProjRelativeTexScale[1][2].w;
      _748 = mad(_738, _728, mad(_734, _727, (_730 * _726))) + _742;
      _752 = mad(_739, _728, mad(_735, _727, (_731 * _726))) + _743;
      _756 = mad(_740, _728, mad(_736, _727, (_732 * _726))) + _744;
      _757 = 2.0f / _714;
      _758 = 1.0f - _757;
      if (!or(or((!(_748 <= _758)), (!(_748 >= _757))), (!(_752 <= _758)))) {
        if (and((_756 >= 0.0001f), and((_756 <= 1.0f), (_752 >= _757)))) {
          _24[1] = _748;
          _25[1] = _752;
          _26[1] = _756;
          _772 = 0.0002f;
          _773 = 1;
          _774 = 1;
        } else {
          _772 = _707;
          _773 = 0;
          _774 = _709;
        }
      } else {
        _772 = _707;
        _773 = 0;
        _774 = _709;
      }
      _776 = _staticShadowPosition[0].x;
      _777 = _staticShadowPosition[0].y;
      _778 = _staticShadowPosition[0].z;
      _779 = _719 - _776;
      _780 = _720 - _777;
      _781 = _721 - _778;
      _783 = _shadowProjRelativeTexScale[0][0].x;
      _784 = _shadowProjRelativeTexScale[0][1].x;
      _785 = _shadowProjRelativeTexScale[0][2].x;
      _787 = _shadowProjRelativeTexScale[0][0].y;
      _788 = _shadowProjRelativeTexScale[0][1].y;
      _789 = _shadowProjRelativeTexScale[0][2].y;
      _791 = _shadowProjRelativeTexScale[0][0].z;
      _792 = _shadowProjRelativeTexScale[0][1].z;
      _793 = _shadowProjRelativeTexScale[0][2].z;
      _795 = _shadowProjRelativeTexScale[0][0].w;
      _796 = _shadowProjRelativeTexScale[0][1].w;
      _797 = _shadowProjRelativeTexScale[0][2].w;
      _801 = mad(_791, _781, mad(_787, _780, (_783 * _779))) + _795;
      _805 = mad(_792, _781, mad(_788, _780, (_784 * _779))) + _796;
      _809 = mad(_793, _781, mad(_789, _780, (_785 * _779))) + _797;
      if (!or(or((!(_801 >= _757)), (!(_801 <= _758))), (!(_805 <= _758)))) {
        if (and((_809 >= 0.0001f), and((_805 >= _757), (_809 <= 1.0f)))) {
          _24[0] = _801;
          _25[0] = _805;
          _26[0] = _809;
          _823 = 0.0002f;
          _824 = 1;
          _825 = 0;
        } else {
          _823 = _772;
          _824 = _773;
          _825 = _774;
        }
      } else {
        _823 = _772;
        _824 = _773;
        _825 = _774;
      }
    } else {
      _823 = _707;
      _824 = 1;
      _825 = _709;
    }
    _826 = _bufferSizeAndInvSize.x;
    _827 = _bufferSizeAndInvSize.y;
    _841 = (uint)((uint)((((int)((uint)((uint)((uint)(_165)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_165)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_165)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_59 * _826) + _58));
    _849 = (uint)((uint)((((int)((uint)((uint)((uint)(_841)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_841)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_841)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_165));
    _857 = (uint)((uint)((((int)((uint)((uint)((uint)(_849)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_849)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_849)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_841));
    _865 = (uint)((uint)((((int)((uint)((uint)((uint)(_857)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_857)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_857)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_849));
    _873 = (uint)((uint)((((int)((uint)((uint)((uint)(_865)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_865)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_865)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_857));
    _881 = (uint)((uint)((((int)((uint)((uint)((uint)(_873)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_873)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_873)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_865));
    _889 = (uint)((uint)((((int)((uint)((uint)((uint)(_881)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_881)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_881)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_873));
    _897 = (uint)((uint)((((int)((uint)((uint)((uint)(_889)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_889)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_889)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_881));
    _905 = (uint)((uint)((((int)((uint)((uint)((uint)(_897)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_897)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_897)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_889));
    _913 = (uint)((uint)((((int)((uint)((uint)((uint)(_905)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_905)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_905)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_897));
    _921 = (uint)((uint)((((int)((uint)((uint)((uint)(_913)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_913)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_913)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_905));
    _929 = (uint)((uint)((((int)((uint)((uint)((uint)(_921)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_921)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_921)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_913));
    _937 = (uint)((uint)((((int)((uint)((uint)((uint)(_929)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_929)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_929)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_921));
    _945 = (uint)((uint)((((int)((uint)((uint)((uint)(_937)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_937)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_937)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_929));
    _953 = (uint)((uint)((((int)((uint)((uint)((uint)(_945)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_945)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_945)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_937));
    _961 = (uint)((uint)((((int)((uint)((uint)((uint)(_953)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_953)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_953)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_945));
    _963 = ((_953 & 16777215) == 0);
    [branch]
    if (_711) {
      _1489 = _shadowSizeAndInvSize.z;
      _1490 = _shadowSizeAndInvSize.w;
      _1491 = _24[min((uint)(_825), 1u)];
      _1492 = _25[min((uint)(_825), 1u)];
      _1493 = _26[min((uint)(_825), 1u)];
      if (_963) {
        _1504 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_961)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_961)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_961)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_953))));
      } else {
        _1504 = _953;
      }
      _1505 = _1489 * 2.0f;
      _1506 = _1490 * 2.0f;
      _1513 = _1489 * 2.3841858e-07f;
      _1515 = _1490 * 2.3841858e-07f;
      _1519 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1504)) * (uint)(48271))) & 16777215)))) * _1513) - _1505) + _1491;
      _1520 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1504)) * (uint)(-1964877855))) & 16777215)))) * _1515) - _1506) + _1492;
      _1521 = (float)((uint)((uint)(_825)));
      _1528 = _1493 - _823;
      _1544 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1504)) * (uint)(-856141137))) & 16777215)))) * _1513) - _1505) + _1491;
      _1545 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1504)) * (uint)(-613502015))) & 16777215)))) * _1515) - _1506) + _1492;
      _1566 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1504)) * (uint)(-556260145))) & 16777215)))) * _1513) - _1505) + _1491;
      _1567 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1504)) * (uint)(902075297))) & 16777215)))) * _1515) - _1506) + _1492;
      _1588 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1504)) * (uint)(1698214639))) & 16777215)))) * _1513) - _1505) + _1491;
      _1589 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1504)) * (uint)(773027713))) & 16777215)))) * _1515) - _1506) + _1492;
      _1600 = (((saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1544, _1545, _1521), _1528)).x)) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1519, _1520, _1521), _1528)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1566, _1567, _1521), _1528)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1588, _1589, _1521), _1528)).x))) * 0.25f;
      _1601 = (((max(0.0f, (_1493 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1544, _1545, _1521), 0.0f))).x))) + max(0.0f, (_1493 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1519, _1520, _1521), 0.0f))).x)))) + max(0.0f, (_1493 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1566, _1567, _1521), 0.0f))).x)))) + max(0.0f, (_1493 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1588, _1589, _1521), 0.0f))).x)))) * 0.25f;
      _1607 = saturate(_1600 * _1600);  // [sem: expr_sat]
      _1608 = saturate(_1601 * _1601);  // [sem: expr_sat]
      _1609 = 1.0h;
      _1610 = 1.0h;
      _1611 = 1.0h;
    } else {
      _965 = _dynmaicShadowSizeAndInvSize.z;
      _966 = _dynmaicShadowSizeAndInvSize.w;
      _967 = _24[min((uint)(_825), 1u)];
      _968 = _25[min((uint)(_825), 1u)];
      _969 = _26[min((uint)(_825), 1u)];
      _971 = select((_825 == 0), 2.5f, 1.0f);
      if (_963) {
        _984 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_961)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_961)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_961)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_953))));
      } else {
        _984 = _953;
      }
      _985 = select(_168, (_971 * 0.75f), _971) * 0.66f;
      _986 = _985 * _965;
      _987 = _985 * _966;
      _994 = _986 * 1.1920929e-07f;
      _996 = _987 * 1.1920929e-07f;
      _1000 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(48271))) & 16777215)))) * _994) - _986) + _967;
      _1001 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(-1964877855))) & 16777215)))) * _996) - _987) + _968;
      _1002 = (float)((uint)((uint)(_825)));
      _1009 = _969 - _823;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1016 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1000, _1001, _1002), 0.0f);
      _1030 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(-856141137))) & 16777215)))) * _994) - _986) + _967;
      _1031 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(-613502015))) & 16777215)))) * _996) - _987) + _968;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1040 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1030, _1031, _1002), 0.0f);
      _1056 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(-556260145))) & 16777215)))) * _994) - _986) + _967;
      _1057 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(902075297))) & 16777215)))) * _996) - _987) + _968;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1066 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1056, _1057, _1002), 0.0f);
      _1082 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(1698214639))) & 16777215)))) * _994) - _986) + _967;
      _1083 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(773027713))) & 16777215)))) * _996) - _987) + _968;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1092 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1082, _1083, _1002), 0.0f);
      _1108 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(144866575))) & 16777215)))) * _994) - _986) + _967;
      _1109 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(647683937))) & 16777215)))) * _996) - _987) + _968;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1118 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1108, _1109, _1002), 0.0f);
      _1134 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(1284375343))) & 16777215)))) * _994) - _986) + _967;
      _1135 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(229264193))) & 16777215)))) * _996) - _987) + _968;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1144 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1134, _1135, _1002), 0.0f);
      _1160 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(-1318861489))) & 16777215)))) * _994) - _986) + _967;
      _1161 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(1537293089))) & 16777215)))) * _996) - _987) + _968;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1170 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1160, _1161, _1002), 0.0f);
      _1186 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(-1770241169))) & 16777215)))) * _994) - _986) + _967;
      _1187 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(1357852417))) & 16777215)))) * _996) - _987) + _968;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1196 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1186, _1187, _1002), 0.0f);
      _1212 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(-601883249))) & 16777215)))) * _994) - _986) + _967;
      _1213 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(1947444961))) & 16777215)))) * _996) - _987) + _968;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1222 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1212, _1213, _1002), 0.0f);
      _1238 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(1166504879))) & 16777215)))) * _994) - _986) + _967;
      _1239 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(1335763649))) & 16777215)))) * _996) - _987) + _968;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1248 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1238, _1239, _1002), 0.0f);
      _1264 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(-1696913969))) & 16777215)))) * _994) - _986) + _967;
      _1265 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(1882071713))) & 16777215)))) * _996) - _987) + _968;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1274 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1264, _1265, _1002), 0.0f);
      _1290 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(-1959554065))) & 16777215)))) * _994) - _986) + _967;
      _1291 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(-1569511807))) & 16777215)))) * _996) - _987) + _968;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1300 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1290, _1291, _1002), 0.0f);
      _1316 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(1318665743))) & 16777215)))) * _994) - _986) + _967;
      _1317 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(1898753633))) & 16777215)))) * _996) - _987) + _968;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1326 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1316, _1317, _1002), 0.0f);
      _1342 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(134521903))) & 16777215)))) * _994) - _986) + _967;
      _1343 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(-483771839))) & 16777215)))) * _996) - _987) + _968;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1352 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1342, _1343, _1002), 0.0f);
      _1368 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(-413252017))) & 16777215)))) * _994) - _986) + _967;
      _1369 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(2034977313))) & 16777215)))) * _996) - _987) + _968;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1378 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1368, _1369, _1002), 0.0f);
      _1394 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(192849007))) & 16777215)))) * _994) - _986) + _967;
      _1395 = ((((float)((uint)((uint)(((int)((uint)((uint)(_984)) * (uint)(1820286465))) & 16777215)))) * _996) - _987) + _968;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1404 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1394, _1395, _1002), 0.0f);
      _1410 = (((((((((((((((saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1030, _1031, _1002), _1009)).x)) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1000, _1001, _1002), _1009)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1056, _1057, _1002), _1009)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1082, _1083, _1002), _1009)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1108, _1109, _1002), _1009)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1134, _1135, _1002), _1009)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1160, _1161, _1002), _1009)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1186, _1187, _1002), _1009)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1212, _1213, _1002), _1009)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1238, _1239, _1002), _1009)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1264, _1265, _1002), _1009)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1290, _1291, _1002), _1009)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1316, _1317, _1002), _1009)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1342, _1343, _1002), _1009)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1368, _1369, _1002), _1009)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1394, _1395, _1002), _1009)).x))) * 0.0625f;
      _1411 = (((((((((((((((max(0.0f, (_969 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1030, _1031, _1002), 0.0f))).x))) + max(0.0f, (_969 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1000, _1001, _1002), 0.0f))).x)))) + max(0.0f, (_969 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1056, _1057, _1002), 0.0f))).x)))) + max(0.0f, (_969 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1082, _1083, _1002), 0.0f))).x)))) + max(0.0f, (_969 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1108, _1109, _1002), 0.0f))).x)))) + max(0.0f, (_969 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1134, _1135, _1002), 0.0f))).x)))) + max(0.0f, (_969 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1160, _1161, _1002), 0.0f))).x)))) + max(0.0f, (_969 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1186, _1187, _1002), 0.0f))).x)))) + max(0.0f, (_969 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1212, _1213, _1002), 0.0f))).x)))) + max(0.0f, (_969 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1238, _1239, _1002), 0.0f))).x)))) + max(0.0f, (_969 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1264, _1265, _1002), 0.0f))).x)))) + max(0.0f, (_969 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1290, _1291, _1002), 0.0f))).x)))) + max(0.0f, (_969 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1316, _1317, _1002), 0.0f))).x)))) + max(0.0f, (_969 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1342, _1343, _1002), 0.0f))).x)))) + max(0.0f, (_969 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1368, _1369, _1002), 0.0f))).x)))) + max(0.0f, (_969 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1394, _1395, _1002), 0.0f))).x)))) * 0.0625f;
      _1466 = half(float(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)((half)(_1040.x) + (half)(_1016.x))) + (half)(_1066.x))) + (half)(_1092.x))) + (half)(_1118.x))) + (half)(_1144.x))) + (half)(_1170.x))) + (half)(_1196.x))) + (half)(_1222.x))) + (half)(_1248.x))) + (half)(_1274.x))) + (half)(_1300.x))) + (half)(_1326.x))) + (half)(_1352.x))) + (half)(_1378.x))) + ((half)((half)(_1404.x) * 2.0h))) * 0.05882353f);
      _1467 = half(float(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)((half)(_1040.y) + (half)(_1016.y))) + (half)(_1066.y))) + (half)(_1092.y))) + (half)(_1118.y))) + (half)(_1144.y))) + (half)(_1170.y))) + (half)(_1196.y))) + (half)(_1222.y))) + (half)(_1248.y))) + (half)(_1274.y))) + (half)(_1300.y))) + (half)(_1326.y))) + (half)(_1352.y))) + (half)(_1378.y))) + ((half)((half)(_1404.y) * 2.0h))) * 0.05882353f);
      _1468 = half(float(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)((half)(_1040.z) + (half)(_1016.z))) + (half)(_1066.z))) + (half)(_1092.z))) + (half)(_1118.z))) + (half)(_1144.z))) + (half)(_1170.z))) + (half)(_1196.z))) + (half)(_1222.z))) + (half)(_1248.z))) + (half)(_1274.z))) + (half)(_1300.z))) + (half)(_1326.z))) + (half)(_1352.z))) + (half)(_1378.z))) + ((half)((half)(_1404.z) * 2.0h))) * 0.05882353f);
      if (_825 == 1) {
        _1471 = float(_1466);
        _1472 = float(_1467);
        _1473 = float(_1468);
        _1474 = -0.0f - _710;
        _1607 = _1410;  // [sem: expr_sat]
        _1608 = _1411;  // [sem: expr_sat]
        _1609 = (half)(half((_1471 + _710) + (_1471 * _1474)));
        _1610 = (half)(half((_1472 + _710) + (_1472 * _1474)));
        _1611 = (half)(half((_1473 + _710) + (_1473 * _1474)));
      } else {
        _1607 = _1410;  // [sem: expr_sat]
        _1608 = _1411;  // [sem: expr_sat]
        _1609 = _1466;
        _1610 = _1467;
        _1611 = _1468;
      }
    }
    _1612 = (_824 != 0);
    _1614 = min(_552, select(_1612, _1607, 1.0f));
    _1618 = select((_708 != 0), select(_1612, (_1608 * 400.0f), 4e+06f), 1.0f);
    _1630 = _shadowAOParams.x;
    _1633 = (_1614 - (_1630 * _1614)) + _1630;
    [branch]
    if (_1633 > 0.0f) {
      _1643 = _74 & 126;
      _1644 = (_1643 == 64);
      _1645 = (_78 == 66);
      _1646 = or(_1644, _1645);
      _1647 = select(_1646, 2.0f, 4.0f);
      _1650 = _sunDirection.y;
      bool __branch_chain_1642;
      if (_1650 > 0.0f) {
        __branch_chain_1642 = true;
      } else {
        _1654 = _moonDirection.y;
        if (_1650 > _1654) {
          __branch_chain_1642 = true;
        } else {
          __branch_chain_1642 = false;
        }
      }
      if (__branch_chain_1642) {
        _1657 = _sunDirection.x;
        _1658 = _sunDirection.z;
        _1663 = _1657;
        _1664 = _1650;
        _1665 = _1658;
      } else {
        _1660 = _moonDirection.x;
        _1661 = _moonDirection.z;
        _1663 = _1660;
        _1664 = _1654;
        _1665 = _1661;
      }
      _1666 = _56 & 3;
      _1670 = _57 & 3;
      _1676 = (uint)((uint)((uint)(_165)) * (uint)(1551)) + (uint)((uint)((int)(((int)((int)((int)(_1670) << 1) | (int)(_1670)) << 1) & 10) | (int)(((int)((int)(_1666) << 1) | (int)(_1666)) & 5)));
      _1681 = (int)(((int)((uint)((uint)(_1676)) << 2)) & -858993460) | (int)(((uint)((uint)(_1676)) >> 2) & 858993459);
      _1686 = (int)(((int)((uint)((uint)(_1681)) << 1)) & 10) | (int)(((uint)((uint)(_1681)) >> 1) & 21);
      _1687 = (float)((uint)((uint)(_165)));
      _1698 = (frac(((_1687 * 92.0f) + _58) * 0.0078125f) * 128.0f) + -64.34062f;
      _1699 = (frac(((_1687 * 71.0f) + _59) * 0.0078125f) * 128.0f) + -72.46562f;
      _1704 = frac(dot(float3((_1698 * _1698), (_1699 * _1699), (_1699 * _1698)), float3(20.390625f, 60.703125f, 2.4281209f)));
      _1719 = _shadowAOParams.z;
      _1720 = frac((((float)((uint)((uint)(((int)((uint)(_1704 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_1686)))) * 0.03125f)) * 6.2831855f;
      _1724 = (((1.0f - _1719) * 2.3283064e-10f) * ((float)((uint)((uint)(reversebits(_1686) ^ ((int)((uint)(_1704 * 2.8747837e+08f)))))))) + _1719;
      _1727 = sqrt(1.0f - (_1724 * _1724));
      _1730 = cos(_1720) * _1727;
      _1731 = sin(_1720) * _1727;
      _1733 = select((_1665 >= 0.0f), 1.0f, -1.0f);
      _1736 = -0.0f - (1.0f / (_1733 + _1665));
      _1737 = _1664 * _1736;
      _1738 = _1737 * _1663;
      _1739 = _1733 * _1663;
      _1748 = mad(_1724, _1663, mad(_1731, _1738, ((((_1739 * _1663) * _1736) + 1.0f) * _1730)));
      _1752 = mad(_1724, _1664, mad(_1731, (_1733 + (_1737 * _1664)), ((_1730 * _1733) * _1738)));
      _1756 = mad(_1724, _1665, mad(_1731, (-0.0f - _1664), (-0.0f - (_1739 * _1730))));
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla contact-shadow ray direction is the sun/moon direction rotated onto a
      //              randomly sampled cone that changes every frame, which the shadow denoiser is expected
      //              to resolve. Contact Micro Shadows adds extra sub-pixel occlusion on top of this march,
      //              and the per-frame cone wobble makes that added detail crawl and shimmer between frames.
      //              While any Contact Micro Shadows quality level is active this substitutes the unrotated
      //              light direction so the added detail is temporally stable; with the feature Off the
      //              vanilla jittered direction is left untouched.
      if (CONTACT_SHADOW_STABLE_DIRECTION == 1.f) {
        _1748 = _1663;
        _1752 = _1664;
        _1756 = _1665;
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _1757 = select(_1644, 10, 8);
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      // Description: The game's sample count is also its unit for the ray's shortest length (a step is never under
      //              one pixel), the first sample's distance and the hit fade. With the raised count those units
      //              shrank: rays shorter than the count were stretched to it and every pixel's first sample sat
      //              on its neighbouring texel, a one-pixel depth test that the per-frame jitter flips on stone
      //              relief. The raised count now only adds samples between the game's own, at most one per
      //              pixel of ray, and the start and fade stay in the game's steps. Off with Displaced Surface
      //              Flicker Fix off; with the tuning off the count is the game's and nothing changes.
      int _rndxMarchNativeCount = _1757;
      float _rndxMarchUnit = 1.0f;
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla screen-space contact-shadow ray takes only 8 or 10 march steps depending
      //              on the material class, which undersamples thin and small occluders and leaves gaps in
      //              the contact darkening. While a Contact Micro Shadows quality level is active this
      //              raises the step count toward 16 in proportion to the selected quality; with the
      //              feature Off the vanilla step count is used unchanged.
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f) {
        _1757 = (int)(lerp(float(_1757), 16.0f, CONTACT_SHADOW_MARCH_BLEND) + 0.5f);
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_168) {
        _1763 = min(0.5f, ((_113 * 0.0025f) + 0.25f));
      } else {
        _1763 = 1.0f;
      }
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Sets how far along the light direction the non-ray-traced contact shadow is allowed to
      //              march. Vanilla caps this path at a 0.01 world-space reach, which is too short to pick
      //              up contact occlusion from anything larger than immediate sub-pixel detail. The lerp
      //              extends the reach toward 0.05 in proportion to the Contact Micro Shadows quality; at
      //              the Off value the lerp returns the vanilla 0.01 exactly, leaving the march unchanged.
      _1769 = ((abs(_1664) * (select(_1646, 12.0f, 2.0f) - _1647)) + _1647) * select(_168, lerp(0.01f, 0.05f, CONTACT_SHADOW_REACH_BLEND), 0.1f);
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_168) {
        _1779 = max((_113 * select(or((_78 == 40), ((uint)((int)(_78) + (int)(-11)) < (uint)9)), 0.008f, 0.03f)), _1769);
      } else {
        _1779 = _1769;
      }
      _1791 = _terrainNormalParams.z;
      _1792 = (_1791 > 0.0f);
      if (_1792) {
        _1796 = (float)((uint)((uint)(((int)((uint)((uint)(_165)) * (uint)(73))) & 255)));
        _1822 = frac(frac(dot(float2(((_1796 * 32.665f) + _58), ((_1796 * 11.815f) + _59)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
      } else {
        if (_963) {
          _1816 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_961)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_961)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_961)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_953))));
        } else {
          _1816 = _953;
        }
        _1822 = (((float)((uint)((uint)(((int)((uint)((uint)(_1816)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f);
      }
      if (and((_78 == 15), (!or(_1645, and((_78 != 15), ((uint)((int)(_78) + (int)(-12)) < (uint)7)))))) {
        // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
        // Description: The contact ray's first sample is offset by a per-pixel random value scaled by this
        //              factor, so neighbouring pixels start at different distances and the march dithers
        //              instead of banding. On this depth-faded material branch vanilla scales the random by
        //              up to 10 units, which pushes the first sample past small nearby occluders and loses
        //              their contact darkening entirely. The lerp pulls the start scale toward 2 as the
        //              Contact Micro Shadows quality rises; at the Off value it returns the vanilla scale
        //              exactly.
        _1834 = ((lerp((10.0f - (saturate(_113 * 0.001f) * 9.0f)), 2.0f, CONTACT_SHADOW_START_BLEND)) * _1822);
        // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      } else {
        _1834 = _1822;
      }
      if (!_1792) {
        _1838 = saturate(_113 * 0.0625f) * 0.05f;
        _1843 = (_1838 * _101);
        _1844 = (_1838 * _102);
        _1845 = (_1838 * _103);
      } else {
        _1843 = 0.0f;
        _1844 = 0.0f;
        _1845 = 0.0f;
      }
      _1846 = _1843 + _150;
      _1847 = _1844 + _151;
      _1848 = _1845 + _152;
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Seeds the contact-shadow ray carriers with the dominant light direction and the
      //              world-space march origin the native contact path just computed. Runs on the main
      //              path of the native shadow-evaluation gate, so the carriers hold the native values
      //              on every path that can reach the micro detail helper call (which is gated on the
      //              same condition). This block only copies values and changes no native result.
      _rndxMicroDirX = _1663;
      _rndxMicroDirY = _1664;
      _rndxMicroDirZ = _1665;
      _rndxMicroWorldPosX = _1846;
      _rndxMicroWorldPosY = _1847;
      _rndxMicroWorldPosZ = _1848;
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _1850 = _viewRelative[2].x;
      _1852 = _viewRelative[2].y;
      _1854 = _viewRelative[2].z;
      _1856 = _viewRelative[2].w;
      _1860 = mad(_1854, _1848, mad(_1852, _1847, (_1850 * _1846))) + _1856;
      _1863 = mad(_1854, _1756, mad(_1852, _1752, (_1850 * _1748)));
      _1869 = select((((_1863 * _1779) + _1860) < _111), ((_111 - _1860) / _1863), _1779);
      _1871 = _viewProjRelative[0].x;
      _1872 = _viewProjRelative[1].x;
      _1873 = _viewProjRelative[2].x;
      _1874 = _viewProjRelative[3].x;
      _1876 = _viewProjRelative[0].y;
      _1877 = _viewProjRelative[1].y;
      _1878 = _viewProjRelative[2].y;
      _1879 = _viewProjRelative[3].y;
      _1881 = _viewProjRelative[0].z;
      _1882 = _viewProjRelative[1].z;
      _1883 = _viewProjRelative[2].z;
      _1884 = _viewProjRelative[3].z;
      _1886 = _viewProjRelative[0].w;
      _1887 = _viewProjRelative[1].w;
      _1888 = _viewProjRelative[2].w;
      _1889 = _viewProjRelative[3].w;
      _1901 = mad(_1883, _1848, mad(_1878, _1847, (_1873 * _1846))) + _1888;
      _1905 = mad(_1884, _1848, mad(_1879, _1847, (_1874 * _1846))) + _1889;
      _1909 = (_1869 * _1748) + _1846;
      _1910 = (_1869 * _1752) + _1847;
      _1911 = (_1869 * _1756) + _1848;
      _1927 = mad(_1884, _1911, mad(_1879, _1910, (_1874 * _1909))) + _1889;
      _1928 = (mad(_1881, _1848, mad(_1876, _1847, (_1871 * _1846))) + _1886) / _1905;
      _1929 = (mad(_1882, _1848, mad(_1877, _1847, (_1872 * _1846))) + _1887) / _1905;
      _1930 = _1901 / _1905;
      _1934 = ((mad(_1881, _1911, mad(_1876, _1910, (_1871 * _1909))) + _1886) / _1927) - _1928;
      _1935 = ((mad(_1882, _1911, mad(_1877, _1910, (_1872 * _1909))) + _1887) / _1927) - _1929;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      if (DISPLACED_DEPTH_FLICKER_FIX != 0.f && _1757 > _rndxMarchNativeCount) {
        float _rndxRayPx = max(((_826 * 0.5f) * abs(_1934)), ((_827 * 0.5f) * abs(_1935)));
        _1757 = (int)clamp(floor(_rndxRayPx), float(_rndxMarchNativeCount), float(_1757));
        _rndxMarchUnit = float(_rndxMarchNativeCount) / float(_1757);
      }
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _1938 = 1.0f / ((float)((uint)((uint)(_1757))));
      _1949 = max(_1938, (1.0f / min(1.0f, (max(((_826 * 0.5f) * abs(_1934)), ((_827 * 0.5f) * abs(_1935))) * _1938))));
      _1950 = _1949 * (((mad(_1883, _1911, mad(_1878, _1910, (_1873 * _1909))) + _1888) / _1927) - _1930);
      _1956 = _proj[2].z;
      _1957 = _proj[3].z;
      _1969 = ((_1763 * 0.5f) * max(abs(_1950), (_1930 - ((mad(_1956, _113, 0.0f) + _1901) / (mad(_1957, _113, 0.0f) + _1905))))) * max(0.0625f, _1938);
      _1970 = _1949 * _1938;
      _1972 = (_1934 * 0.5f) * _1970;
      _1974 = (_1935 * -0.5f) * _1970;
      _1975 = _1950 * _1938;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      _1982 = max(_1834 / _rndxMarchUnit, (1.0f / max((abs(_1972) * _826), (abs(_1974) * _827))));
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _1989 = 0.5f / _826;
      _1991 = (((_1928 * 0.5f) + 0.5f) + (_1982 * _1972));
      _1992 = ((0.5f - (_1929 * 0.5f)) + (_1982 * _1974));
      _1993 = ((_1982 * _1975) + _1930);
      _1994 = _1834;
      // [sem: expr_sat]
      _1995 = saturate(((_113 * 0.01f) * (1.0f - saturate(dot(float3(_101, _102, _103), float3((-0.0f - (_150 * _154)), (-0.0f - (_151 * _154)), (-0.0f - (_152 * _154))))))) + 0.01f);
      _1996 = 0;
      _1997 = 0;
      _1998 = 0.0f;
      _1999 = 0.0f;
      int __loop_exit_1990 = -1;
      while(true) {
        // [sem: _3__36__0__0__g_depthStencil_load]
        // RenoDX: >>> [Patch: ShadowEdgeNoiseFix] [Version: 1.16.00]
        // Description: Replaces the vanilla X clamp at this contact-shadow depth load. Vanilla clamps the
        //              sampled X coordinate to the first/last half texel while leaving Y unclamped, so a
        //              ray that walks off the left or right edge of the screen keeps re-reading the same
        //              border column and smears or flickers the shadow it produces there. The macro keeps
        //              the vanilla clamp when the fix is off and passes X through unclamped when it is on,
        //              which lets the out-of-bounds sample fail instead of stretching the edge column.
        _2008 = __3__36__0__0__g_depthStencil.Load(int3(((int)(SHADOW_CONTACT_SAMPLE_X(_1991, _1989) * _bufferSizeAndInvSize.x)), ((int)(_1992 * _bufferSizeAndInvSize.y)), 0));
        // RenoDX: <<< [Patch: ShadowEdgeNoiseFix]
        _2010 = (uint)((uint)(_2008.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2013 = ((float)((uint)((uint)(_2008.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2014 = _2010 & 127;
        _2015 = (_1996 == 0);
        _2016 = select(_2015, 1.0f, _1995);
        _2018 = _nearFarProj.x;
        _2020 = _2018 / max(1e-07f, _2013);
        _2023 = _2020 - (_2018 / max(1e-07f, _1993));
        _2027 = (abs((_1993 + _1969) - _2013) < _1969);
        _2028 = (int)(uint)(_2027);
        if (_2027) {
          bool __defer_2029_2065 = false;
          if (or((_2014 == 7), or((_2014 == 52), or(((_2010 & 126) == 66), or(((uint)((int)(_2014) + (int)(-5)) < (uint)2), or((_2014 == 107), or((_2014 == 26), or(((uint)((int)(_2014) + (int)(-27)) < (uint)2), or((_2014 == 106), or(((_2010 & 125) == 105), or((_2014 == 18), or((_2014 == 40), ((uint)((int)(_2014) + (int)(-19)) < (uint)2))))))))))))) {
            _2066 = true;
            __defer_2029_2065 = true;
          } else {
            if (and((_2014 != 67), ((uint)((int)(_2014) + (int)(-51)) < (uint)17))) {
              _2066 = (_2020 < 32.0f);
              __defer_2029_2065 = true;
            } else {
              _2073 = _2028;
            }
          }
          if (__defer_2029_2065) {
            _2073 = ((int)(uint)((int)(and((_2023 < 0.0f), (_2023 > select(_2066, -0.08f, -1.0f))))));
          }
        } else {
          _2073 = _2028;
        }
        if (!(_2073 == 0)) {
          if ((uint)_2014 > (uint)11) {
            if (!((uint)_2014 < (uint)16)) {
              if (!(_2014 == 17)) {
                if (!(_2014 == 16)) {
                  if (!or((_2014 == 18), or((_2014 == 107), ((uint)((int)(_2014) + (int)(-19)) < (uint)2)))) {
                    if (!(_2014 == 66)) {
                      if (!(_2014 == 40)) {
                        _2098 = 0.0f;
                      } else {
                        _2098 = 0.15f;
                      }
                    } else {
                      _2098 = 0.1f;
                    }
                  } else {
                    _2098 = 0.15f;
                  }
                } else {
                  _2098 = 0.1f;
                }
              } else {
                _2098 = 0.7f;
              }
            } else {
              _2098 = 0.9f;
            }
          } else {
            if (!(_2014 == 11)) {
              _2098 = 0.0f;
            } else {
              _2098 = 0.1f;
            }
          }
          _2100 = saturate(_2020 * 0.015625f);  // [sem: expr_sat]
          _2103 = (1.0f - _2100) + (_2100 * _2098);
          _2118 = _2014;
          // [sem: expr_sat]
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
          if (MICRO_SHADOW_FLICKER_FIX != 0.f && !_2015) {
            float _rndxJitterPx = (length(_temporalAAJitter.xy - _temporalAAJitter.zw) > 0.0f) ? 1.0f : 0.0f;
            float _rndxStepPx = max(length(float2((_1995 * _1972) * _bufferSizeAndInvSize.x, (_1995 * _1974) * _bufferSizeAndInvSize.y)), 1.0f);
            float _rndxGradPerPx = abs(_2013 - _1998) / _rndxStepPx;
            float _rndxBand = _rndxGradPerPx * _rndxJitterPx;
            float _rndxMargin = _1969 - abs((_1993 + _1969) - _2013);
            _rndxEvidenceW = (_rndxBand > 0.0f) ? saturate(_rndxMargin / _rndxBand) : 1.0f;
          }
          float _rndx_microFarAccum = (saturate(1.0f - ((_2103 * _2103) * _2098)) * (1.0f - _1999)) * saturate((-0.0f - _2023) / (_1994 * 0.0046548597f)) * _rndxEvidenceW;
          _2119 = saturate((_rndx_microFarAccum * lerp(1.0f, 0.7f, CONTACT_SHADOW_BASE_TUNING)) + _1999);
          // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
        } else {
          _2118 = _1997;
          _2119 = _1999;  // [sem: expr_sat]
        }
        if (and((_2014 != 0), (_2119 > 0.95f))) {
          __loop_exit_1990 = 0;
          break;
        } else {
          if ((uint)_1996 < (uint)((int)(_1757) + (int)(-1))) {
            _2143 = ((_2016 * _1972) + _1991);
            _2144 = ((_2016 * _1974) + _1992);
            _2145 = ((_2016 * _1975) + _1993);
            // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
            _2146 = ((_2016 * _rndxMarchUnit) + _1994);
            // RenoDX: <<< [Patch: ContactMarchNativeUnits]
            _2147 = _2013;
          } else {
            _2143 = _1991;
            _2144 = _1992;
            _2145 = _1993;
            _2146 = _1994;
            _2147 = _1998;
          }
          _2148 = (int)(_1996) + (int)(1);
          if ((uint)_2148 < (uint)_1757) {
            _1991 = _2143;
            _1992 = _2144;
            _1993 = _2145;
            _1994 = _2146;
            _1995 = _2016;  // [sem: expr_sat]
            _1996 = _2148;
            _1997 = _2118;
            _1998 = _2147;
            _1999 = _2119;
            continue;
          } else {
            _2160 = 0.0f;
            _2161 = 0.0f;
            _2162 = -1.0f;
            _2163 = 0.0f;
            _2164 = _2118;
          }
        }
        __loop_exit_1990 = 1;
        break;
        break;
      }
      if (__loop_exit_1990 == 0) {
        if (!_2015) {
          // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
          _2151 = (saturate((_1998 - _2013) / (_1998 - _1993)) - min(_1994 / _rndxMarchUnit, _2016));
          // RenoDX: <<< [Patch: ContactMarchNativeUnits]
        } else {
          _2151 = 0.0f;
        }
        _2160 = ((_2151 * _1972) + _1991);
        _2161 = ((_2151 * _1974) + _1992);
        _2162 = ((_2151 * _1975) + _1993);
        _2163 = _2013;
        _2164 = _2014;
      }
      _2168 = (_2119 > 0.0f);
      bool __defer_2159_2179 = false;
      if (_2162 > 0.0f) {
        if (or(_2168, and(and((_2160 >= 0.0f), (_2160 <= 1.0f)), and((_2161 >= 0.0f), (_2161 <= 1.0f))))) {
          __defer_2159_2179 = true;
        } else {
          _2327 = 0.0f;
        }
      } else {
        if (_2168) {
          __defer_2159_2179 = true;
        } else {
          _2327 = 0.0f;
        }
      }
      if (__defer_2159_2179) {
        _2182 = (_2160 * 2.0f) + -1.0f;
        _2183 = 1.0f - (_2161 * 2.0f);
        _2199 = mad(_128, _2162, mad(_123, _2183, (_2182 * _118))) + _133;
        if (!(_2164 == 19)) {
          if (_2164 == 2) {
            if (!(_78 == 2)) {
              _2225 = 0.0f;
              _2227 = _2225;
            } else {
              _2227 = 20.0f;
            }
          } else {
            if (_2164 == 3) {
              _2225 = 0.0f;
              _2227 = _2225;
            } else {
              if (_2164 == 21) {
                if (!(_78 == 21)) {
                  _2225 = 0.0f;
                  _2227 = _2225;
                } else {
                  _2227 = 20.0f;
                }
              } else {
                _2216 = (_2164 == 22);
                if (!and((_78 == 22), _2216)) {
                  _2225 = select(_2216, 0.0f, 1.0f);
                  _2227 = _2225;
                } else {
                  _2227 = 20.0f;
                }
              }
            }
          }
        } else {
          _2225 = 1.0f;
          _2227 = _2225;
        }
        if (and(_556, (_2119 == 1.0f))) {
          // [sem: expr_sat]
          _2251 = saturate(((((_1779 * 0.9375f) - max(0.0f, dot(float3(_1748, _1752, _1756), float3((((mad(_125, _2162, mad(_120, _2183, (_2182 * _115))) + _130) / _2199) - _1846), (((mad(_126, _2162, mad(_121, _2183, (_2182 * _116))) + _131) / _2199) - _1847), (((mad(_127, _2162, mad(_122, _2183, (_2182 * _117))) + _132) / _2199) - _1848))))) * ((_113 * 0.015625f) + 1.5f)) / _1779) * 0.9375f);
        } else {
          _2251 = _2119;  // [sem: expr_sat]
        }
        _2252 = _2251 * saturate(exp2(min(0.0f, (((_113 * 0.019f) + 0.1f) + (_2227 * ((_2018 / max(1e-07f, _2163)) - (_2018 / max(1e-07f, _2162)))))) * 1.442695f));
        _2253 = _2164 & -2;
        bool __defer_2250_2263 = false;
        if (!(_2253 == 6)) {
          bool __defer_2255_2265 = false;
          if ((((_78 == 33) && (_2164 == 33)) || (!(_78 == 33) && (and((_78 == 53), (_2164 == 53)))))) {
            __defer_2250_2263 = true;
          } else {
            __defer_2255_2265 = true;
          }
          if (__defer_2255_2265) {
            bool __defer_2265_2316 = false;
            if (!(or((_2164 == 52), (_2253 == 66))) || ((or((_2164 == 52), (_2253 == 66))) && (!(or((_1643 == 66), (_78 == 52)))))) {
              __defer_2265_2316 = true;
            } else {
              _2279 = __3__36__0__0__g_baseColor.Load(int3(((int)(_2160 * _826)), ((int)(_2161 * _827)), 0));  // [sem: _3__36__0__0__g_baseColor_load]
              _2285 = ((float)((uint)((uint)(((uint)((uint)(_2279.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2288 = ((float)((uint)((uint)(_2279.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2292 = ((float)((uint)((uint)(((uint)((uint)(_2279.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2293 = _2285 * _2285;
              _2294 = _2288 * _2288;
              _2295 = _2292 * _2292;
              _2327 = (saturate(1.0f - (dot(float3((((_2293 * 0.61312f) + (_2294 * 0.33951f)) + (_2295 * 0.04737f)), (((_2293 * 0.0702f) + (_2294 * 0.91636f)) + (_2295 * 0.01345f)), (((_2293 * 0.02062f) + (_2294 * 0.10958f)) + (_2295 * 0.8698f))), float3(0.212671f, 0.71516f, 0.072169f)) * 0.875f)) * _2252);
            }
            if (__defer_2265_2316) {
              if (!_168) {
                if ((uint)((int)((uint)((uint)(_2164)) + (uint)(-51))) < (uint)17) {
                  _2324 = saturate(_113 * 0.03125f);  // [sem: expr_sat]
                } else {
                  _2324 = 1.0f;  // [sem: expr_sat]
                }
                _2327 = (_2324 * _2252);
              } else {
                _2327 = _2252;
              }
            }
          }
        } else {
          __defer_2250_2263 = true;
        }
        if (__defer_2250_2263) {
          _2327 = (_2252 * 0.01f);
        }
      }
      _2331 = saturate(1.0f - _2327);  // [sem: expr_sat]
    } else {
      _2331 = 1.0f;  // [sem: expr_sat]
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
    if (_1633 > 0.0f) {
      _2331 = ApplyContactMicroDetailShadowPrevious(
          _2331,
          float2(_58, _59),
          _113,
          _78,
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
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f && _2331 < 1.0f) {
        float2 _rndxMicroScreenUV = float2((_58 + 0.5f) * _bufferSizeAndInvSize.z,
                                           (_59 + 0.5f) * _bufferSizeAndInvSize.w);
        float2 _rndxMicroEdgeDist = min(_rndxMicroScreenUV, 1.0f - _rndxMicroScreenUV);
        float _rndxMicroEdgeFade = saturate(min(_rndxMicroEdgeDist.x, _rndxMicroEdgeDist.y) * 10.0f);
        _2331 = lerp(lerp(1.0f, _2331, 0.5f), _2331, _rndxMicroEdgeFade);
      }
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
    // RenoDX: >>> [Patch: ContactMicroShadowsLab]
    // Description: The previous code above runs when it is selected; otherwise its tuning is off
    //              and the rebuilt helper adds its shadow here, per colour channel.
    float3 _labMicro = _2331;
    if (MICRO_SHADOW_LAB_PREVIOUS == 0.f && _1633 > 0.0f) {
      float4 _labColor = ApplyContactMicroDetailShadowColor(_2331, _1633, float2(_58, _59), _113, _78);
      _labMicro = _labColor.rgb;
      _2331 = _labColor.a;
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsLab]
    _2332 = min(_1633, _2331);
    _2349 = float(saturate((half)(half(min(_1633, _labMicro.r) * float(_1609)))));
    _2350 = float(saturate((half)(half(min(_1633, _labMicro.g) * float(_1610)))));
    _2351 = float(saturate((half)(half(min(_1633, _labMicro.b) * float(_1611)))));
    _2352 = saturate((1.0f - _552) + (exp2(log2(saturate(select(_168, (_1618 + 0.98f), _1618))) * 0.45454544f) * _552));  // [sem: expr_sat]
  }
  __3__38__0__1__g_shadowColorResultUAV[int2(_56, _57)] = float4((half)(half(_2349)), (half)(half(_2350)), (half)(half(_2351)), (half)(half(_2352)));
}
