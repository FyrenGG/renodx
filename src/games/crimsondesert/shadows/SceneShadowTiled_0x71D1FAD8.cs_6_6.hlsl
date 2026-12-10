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
  float _1115;
  float _1116;
  half _1117;
  half _1118;
  half _1119;
  float _1171;
  float _1172;
  float _1173;
  float _1271;
  float _1287;
  int _1457;
  float _1463;
  float _1475;
  float _1484;
  float _1485;
  float _1486;
  float _1632;
  float _1633;
  float _1634;
  float _1635;
  float _1636;
  int _1637;
  int _1638;
  float _1639;
  float _1640;
  bool _1707;
  int _1714;
  float _1739;
  int _1759;
  float _1760;
  float _1784;
  float _1785;
  float _1786;
  float _1787;
  float _1788;
  float _1792;
  float _1801;
  float _1802;
  float _1803;
  float _1804;
  int _1805;
  float _1866;
  float _1868;
  float _1892;
  float _1965;
  float _1968;
  float _1972;
  float _1990;
  float _1991;
  float _1992;
  float _1993;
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
  uint _832;
  uint _833;
  int _835;
  float2 _845;
  float _848;
  uint _852;
  int _854;
  float2 _863;
  uint _867;
  int _869;
  float2 _878;
  uint _882;
  int _884;
  float2 _893;
  float _897;
  float _898;
  float _899;
  float _900;
  float _901;
  float _903;
  float _906;
  float _907;
  float _908;
  float _909;
  float _911;
  float _915;
  float _916;
  float _922;
  half4 _928;
  float _936;
  float _937;
  half4 _946;
  float _956;
  float _957;
  half4 _966;
  float _976;
  float _977;
  half4 _986;
  float _992;
  float _993;
  half _1012;
  half _1013;
  half _1014;
  float _1017;
  float _1018;
  float _1019;
  float _1020;
  float _1035;
  float _1036;
  float _1037;
  float _1038;
  float _1039;
  float _1040;
  float _1041;
  float _1042;
  float _1044;
  float _1048;
  float _1049;
  float _1055;
  float _1064;
  float _1065;
  float _1080;
  float _1081;
  float _1096;
  float _1097;
  float _1108;
  float _1109;
  bool _1120;
  float _1122;
  float _1126;
  float _1138;
  float _1141;
  int _1151;
  bool _1152;
  bool _1153;
  bool _1154;
  float _1155;
  float _1158;
  float _1162;
  float _1165;
  float _1166;
  float _1168;
  float _1169;
  int _1174;
  int _1178;
  uint _1184;
  int _1189;
  int _1194;
  float _1195;
  float _1206;
  float _1207;
  float _1212;
  float _1227;
  float _1228;
  float _1232;
  float _1235;
  float _1238;
  float _1239;
  float _1241;
  float _1244;
  float _1245;
  float _1246;
  float _1247;
  float _1256;
  float _1260;
  float _1264;
  int _1265;
  float _1277;
  float _1299;
  bool _1300;
  float _1304;
  uint _1324;
  uint _1332;
  uint _1340;
  uint _1348;
  uint _1356;
  uint _1364;
  uint _1372;
  uint _1380;
  uint _1388;
  uint _1396;
  uint _1404;
  uint _1412;
  uint _1420;
  uint _1428;
  uint _1436;
  uint _1444;
  float _1479;
  float _1487;
  float _1488;
  float _1489;
  float _1491;
  float _1493;
  float _1495;
  float _1497;
  float _1501;
  float _1504;
  float _1510;
  float _1512;
  float _1513;
  float _1514;
  float _1515;
  float _1517;
  float _1518;
  float _1519;
  float _1520;
  float _1522;
  float _1523;
  float _1524;
  float _1525;
  float _1527;
  float _1528;
  float _1529;
  float _1530;
  float _1542;
  float _1546;
  float _1550;
  float _1551;
  float _1552;
  float _1568;
  float _1569;
  float _1570;
  float _1571;
  float _1575;
  float _1576;
  float _1579;
  float _1590;
  float _1591;
  float _1597;
  float _1598;
  float _1610;
  float _1611;
  float _1613;
  float _1615;
  float _1616;
  float _1623;
  float _1630;
  uint _1649;
  int _1651;
  float _1654;
  int _1655;
  bool _1656;
  float _1657;
  float _1659;
  float _1661;
  float _1664;
  bool _1668;
  int _1669;
  float _1741;
  float _1744;
  int _1789;
  bool _1809;
  float _1823;
  float _1824;
  float _1840;
  bool _1857;
  float _1893;
  int _1894;
  uint4 _1920;
  float _1926;
  float _1929;
  float _1933;
  float _1934;
  float _1935;
  float _1936;
  float _1973;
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
    _1990 = _109;
    _1991 = _109;
    _1992 = _109;
    _1993 = _109;  // [sem: expr_sat]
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
    _832 = (uint)((uint)(_166)) << 2;
    _833 = (uint)((uint)(_832)) + (uint)(51);
    _835 = (uint)((uint)(_833)) >> 5;
    _845 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_835)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_835)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_833 & 31), 0));
    _848 = (float)((uint)((uint)(_826)));
    _852 = (uint)((uint)((int)(_832) | (int)(1))) + (uint)(51);
    _854 = (uint)((uint)(_852)) >> 5;
    _863 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_854)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_854)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_852 & 28), 0));
    _867 = (uint)((uint)((int)(_832) | (int)(2))) + (uint)(51);
    _869 = (uint)((uint)(_867)) >> 5;
    _878 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_869)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_869)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_867 & 29), 0));
    _882 = (uint)((uint)((int)(_832) | (int)(3))) + (uint)(51);
    _884 = (uint)((uint)(_882)) >> 5;
    _893 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_884)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_57)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_884)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_58)))) & 127), (_882 & 30), 0));
    [branch]
    if (_712) {
      _1035 = _shadowSizeAndInvSize.z;
      _1036 = _shadowSizeAndInvSize.w;
      _1037 = _25[min((uint)(_826), 1u)];
      _1038 = _26[min((uint)(_826), 1u)];
      _1039 = _27[min((uint)(_826), 1u)];
      _1040 = _1035 * 2.0f;
      _1041 = _1036 * 2.0f;
      _1042 = _1035 * 4.0f;
      _1044 = _1036 * 4.0f;
      _1048 = ((_1042 * _845.x) - _1040) + _1037;
      _1049 = ((_1044 * _845.y) - _1041) + _1038;
      _1055 = _1039 - _824;
      _1064 = ((_1042 * _863.x) - _1040) + _1037;
      _1065 = ((_1044 * _863.y) - _1041) + _1038;
      _1080 = ((_1042 * _878.x) - _1040) + _1037;
      _1081 = ((_1044 * _878.y) - _1041) + _1038;
      _1096 = ((_1042 * _893.x) - _1040) + _1037;
      _1097 = ((_1044 * _893.y) - _1041) + _1038;
      _1108 = (((saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1064, _1065, _848), _1055)).x)) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1048, _1049, _848), _1055)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1080, _1081, _848), _1055)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1096, _1097, _848), _1055)).x))) * 0.25f;
      _1109 = (((max(0.0f, (_1039 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1064, _1065, _848), 0.0f))).x))) + max(0.0f, (_1039 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1048, _1049, _848), 0.0f))).x)))) + max(0.0f, (_1039 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1080, _1081, _848), 0.0f))).x)))) + max(0.0f, (_1039 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1096, _1097, _848), 0.0f))).x)))) * 0.25f;
      _1115 = saturate(_1108 * _1108);  // [sem: expr_sat]
      _1116 = saturate(_1109 * _1109);  // [sem: expr_sat]
      _1117 = 1.0h;
      _1118 = 1.0h;
      _1119 = 1.0h;
    } else {
      _897 = _dynmaicShadowSizeAndInvSize.z;
      _898 = _dynmaicShadowSizeAndInvSize.w;
      _899 = _25[min((uint)(_826), 1u)];
      _900 = _26[min((uint)(_826), 1u)];
      _901 = _27[min((uint)(_826), 1u)];
      _903 = select((_826 == 0), 2.5f, 1.0f);
      _906 = select(_169, (_903 * 0.75f), _903) * 0.66f;
      _907 = _906 * _897;
      _908 = _906 * _898;
      _909 = _907 * 2.0f;
      _911 = _908 * 2.0f;
      _915 = _899 + ((_909 * _845.x) - _907);
      _916 = _900 + ((_911 * _845.y) - _908);
      _922 = _901 - _824;
      _928 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_915, _916, _848), 0.0f);
      _936 = _899 + ((_863.x * _909) - _907);
      _937 = _900 + ((_863.y * _911) - _908);
      _946 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_936, _937, _848), 0.0f);
      _956 = _899 + ((_878.x * _909) - _907);
      _957 = _900 + ((_878.y * _911) - _908);
      _966 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_956, _957, _848), 0.0f);
      _976 = _899 + ((_893.x * _909) - _907);
      _977 = _900 + ((_893.y * _911) - _908);
      _986 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_976, _977, _848), 0.0f);
      _992 = (((saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_936, _937, _848), _922)).x)) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_915, _916, _848), _922)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_956, _957, _848), _922)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_976, _977, _848), _922)).x))) * 0.25f;
      _993 = (((max(0.0f, (_901 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_936, _937, _848), 0.0f))).x))) + max(0.0f, (_901 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_915, _916, _848), 0.0f))).x)))) + max(0.0f, (_901 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_956, _957, _848), 0.0f))).x)))) + max(0.0f, (_901 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_976, _977, _848), 0.0f))).x)))) * 0.25f;
      _1012 = half(float(((half)(((half)((half)(_946.x) + (half)(_928.x))) + (half)(_966.x))) + ((half)((half)(_986.x) * 2.0h))) * 0.2f);
      _1013 = half(float(((half)(((half)((half)(_946.y) + (half)(_928.y))) + (half)(_966.y))) + ((half)((half)(_986.y) * 2.0h))) * 0.2f);
      _1014 = half(float(((half)(((half)((half)(_946.z) + (half)(_928.z))) + (half)(_966.z))) + ((half)((half)(_986.z) * 2.0h))) * 0.2f);
      if (_826 == 1) {
        _1017 = float(_1012);
        _1018 = float(_1013);
        _1019 = float(_1014);
        _1020 = -0.0f - _711;
        _1115 = _992;  // [sem: expr_sat]
        _1116 = _993;  // [sem: expr_sat]
        _1117 = (half)(half((_1017 + _711) + (_1017 * _1020)));
        _1118 = (half)(half((_1018 + _711) + (_1018 * _1020)));
        _1119 = (half)(half((_1019 + _711) + (_1019 * _1020)));
      } else {
        _1115 = _992;  // [sem: expr_sat]
        _1116 = _993;  // [sem: expr_sat]
        _1117 = _1012;
        _1118 = _1013;
        _1119 = _1014;
      }
    }
    _1120 = (_825 != 0);
    _1122 = min(_553, select(_1120, _1115, 1.0f));
    _1126 = select((_709 != 0), select(_1120, (_1116 * 400.0f), 4e+06f), 1.0f);
    _1138 = _shadowAOParams.x;
    _1141 = (_1122 - (_1138 * _1122)) + _1138;
    [branch]
    if (_1141 > 0.0f) {
      _1151 = _75 & 126;
      _1152 = (_1151 == 64);
      _1153 = (_79 == 66);
      _1154 = or(_1152, _1153);
      _1155 = select(_1154, 2.0f, 4.0f);
      _1158 = _sunDirection.y;
      bool __branch_chain_1150;
      if (_1158 > 0.0f) {
        __branch_chain_1150 = true;
      } else {
        _1162 = _moonDirection.y;
        if (_1158 > _1162) {
          __branch_chain_1150 = true;
        } else {
          __branch_chain_1150 = false;
        }
      }
      if (__branch_chain_1150) {
        _1165 = _sunDirection.x;
        _1166 = _sunDirection.z;
        _1171 = _1165;
        _1172 = _1158;
        _1173 = _1166;
      } else {
        _1168 = _moonDirection.x;
        _1169 = _moonDirection.z;
        _1171 = _1168;
        _1172 = _1162;
        _1173 = _1169;
      }
      _1174 = _57 & 3;
      _1178 = _58 & 3;
      _1184 = (uint)((uint)((uint)(_166)) * (uint)(1551)) + (uint)((uint)((int)(((int)((int)((int)(_1178) << 1) | (int)(_1178)) << 1) & 10) | (int)(((int)((int)(_1174) << 1) | (int)(_1174)) & 5)));
      _1189 = (int)(((int)((uint)((uint)(_1184)) << 2)) & -858993460) | (int)(((uint)((uint)(_1184)) >> 2) & 858993459);
      _1194 = (int)(((int)((uint)((uint)(_1189)) << 1)) & 10) | (int)(((uint)((uint)(_1189)) >> 1) & 21);
      _1195 = (float)((uint)((uint)(_166)));
      _1206 = (frac(((_1195 * 92.0f) + _59) * 0.0078125f) * 128.0f) + -64.34062f;
      _1207 = (frac(((_1195 * 71.0f) + _60) * 0.0078125f) * 128.0f) + -72.46562f;
      _1212 = frac(dot(float3((_1206 * _1206), (_1207 * _1207), (_1207 * _1206)), float3(20.390625f, 60.703125f, 2.4281209f)));
      _1227 = _shadowAOParams.z;
      _1228 = frac((((float)((uint)((uint)(((int)((uint)(_1212 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_1194)))) * 0.03125f)) * 6.2831855f;
      _1232 = (((1.0f - _1227) * 2.3283064e-10f) * ((float)((uint)((uint)(reversebits(_1194) ^ ((int)((uint)(_1212 * 2.8747837e+08f)))))))) + _1227;
      _1235 = sqrt(1.0f - (_1232 * _1232));
      _1238 = cos(_1228) * _1235;
      _1239 = sin(_1228) * _1235;
      _1241 = select((_1173 >= 0.0f), 1.0f, -1.0f);
      _1244 = -0.0f - (1.0f / (_1241 + _1173));
      _1245 = _1172 * _1244;
      _1246 = _1245 * _1171;
      _1247 = _1241 * _1171;
      _1256 = mad(_1232, _1171, mad(_1239, _1246, ((((_1247 * _1171) * _1244) + 1.0f) * _1238)));
      _1260 = mad(_1232, _1172, mad(_1239, (_1241 + (_1245 * _1172)), ((_1238 * _1241) * _1246)));
      _1264 = mad(_1232, _1173, mad(_1239, (-0.0f - _1172), (-0.0f - (_1247 * _1238))));
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla contact-shadow ray direction is the sun/moon direction rotated onto a
      //              randomly sampled cone that changes every frame, which the shadow denoiser is expected
      //              to resolve. Contact Micro Shadows adds extra sub-pixel occlusion on top of this march,
      //              and the per-frame cone wobble makes that added detail crawl and shimmer between frames.
      //              While any Contact Micro Shadows quality level is active this substitutes the unrotated
      //              light direction so the added detail is temporally stable; with the feature Off the
      //              vanilla jittered direction is left untouched.
      if (CONTACT_SHADOW_STABLE_DIRECTION == 1.f) {
        _1256 = _1171;
        _1260 = _1172;
        _1264 = _1173;
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _1265 = select(_1152, 10, 6);
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      // Description: The game's sample count is also its unit for the ray's shortest length (a step is never under
      //              one pixel), the first sample's distance and the hit fade. With the raised count those units
      //              shrank: rays shorter than the count were stretched to it and every pixel's first sample sat
      //              on its neighbouring texel, a one-pixel depth test that the per-frame jitter flips on stone
      //              relief. The raised count now only adds samples between the game's own, at most one per
      //              pixel of ray, and the start and fade stay in the game's steps. Off with Displaced Surface
      //              Flicker Fix off; with the tuning off the count is the game's and nothing changes.
      int _rndxMarchNativeCount = _1265;
      float _rndxMarchUnit = 1.0f;
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla screen-space contact-shadow ray takes only 6 or 10 march steps depending
      //              on the material class, which undersamples thin and small occluders and leaves gaps in
      //              the contact darkening. While a Contact Micro Shadows quality level is active this
      //              raises the step count toward 16 in proportion to the selected quality; with the
      //              feature Off the vanilla step count is used unchanged.
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f) {
        _1265 = (int)(lerp(float(_1265), 16.0f, CONTACT_SHADOW_MARCH_BLEND) + 0.5f);
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_169) {
        _1271 = min(0.5f, ((_114 * 0.0025f) + 0.25f));
      } else {
        _1271 = 1.0f;
      }
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Sets how far along the light direction the non-ray-traced contact shadow is allowed to
      //              march. Vanilla caps this path at a 0.01 world-space reach, which is too short to pick
      //              up contact occlusion from anything larger than immediate sub-pixel detail. The lerp
      //              extends the reach toward 0.05 in proportion to the Contact Micro Shadows quality; at
      //              the Off value the lerp returns the vanilla 0.01 exactly, leaving the march unchanged.
      _1277 = ((abs(_1172) * (select(_1154, 12.0f, 2.0f) - _1155)) + _1155) * select(_169, lerp(0.01f, 0.05f, CONTACT_SHADOW_REACH_BLEND), 0.1f);
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_169) {
        _1287 = max((_114 * select(or((_79 == 40), ((uint)((int)(_79) + (int)(-11)) < (uint)9)), 0.008f, 0.03f)), _1277);
      } else {
        _1287 = _1277;
      }
      _1299 = _terrainNormalParams.z;
      _1300 = (_1299 > 0.0f);
      if (_1300) {
        _1304 = (float)((uint)((uint)(((int)((uint)((uint)(_166)) * (uint)(73))) & 255)));
        _1463 = frac(frac(dot(float2(((_1304 * 32.665f) + _59), ((_1304 * 11.815f) + _60)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
      } else {
        _1324 = (uint)((uint)((((int)((uint)((uint)((uint)(_166)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_166)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_166)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_60 * _827) + _59));
        _1332 = (uint)((uint)((((int)((uint)((uint)((uint)(_1324)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1324)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1324)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_166));
        _1340 = (uint)((uint)((((int)((uint)((uint)((uint)(_1332)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1332)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1332)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1324));
        _1348 = (uint)((uint)((((int)((uint)((uint)((uint)(_1340)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1340)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1340)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1332));
        _1356 = (uint)((uint)((((int)((uint)((uint)((uint)(_1348)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1348)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1348)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1340));
        _1364 = (uint)((uint)((((int)((uint)((uint)((uint)(_1356)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1356)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1356)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1348));
        _1372 = (uint)((uint)((((int)((uint)((uint)((uint)(_1364)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1364)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1364)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1356));
        _1380 = (uint)((uint)((((int)((uint)((uint)((uint)(_1372)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1372)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1372)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1364));
        _1388 = (uint)((uint)((((int)((uint)((uint)((uint)(_1380)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1380)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1380)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1372));
        _1396 = (uint)((uint)((((int)((uint)((uint)((uint)(_1388)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1388)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1388)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1380));
        _1404 = (uint)((uint)((((int)((uint)((uint)((uint)(_1396)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1396)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1396)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1388));
        _1412 = (uint)((uint)((((int)((uint)((uint)((uint)(_1404)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1404)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1404)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1396));
        _1420 = (uint)((uint)((((int)((uint)((uint)((uint)(_1412)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1412)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1412)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1404));
        _1428 = (uint)((uint)((((int)((uint)((uint)((uint)(_1420)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1420)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1420)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1412));
        _1436 = (uint)((uint)((((int)((uint)((uint)((uint)(_1428)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1428)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1428)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1420));
        _1444 = (uint)((uint)((((int)((uint)((uint)((uint)(_1436)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1436)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1436)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1428));
        if ((_1436 & 16777215) == 0) {
          _1457 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1444)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1444)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1444)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1436))));
        } else {
          _1457 = _1436;
        }
        _1463 = (((float)((uint)((uint)(((int)((uint)((uint)(_1457)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f);
      }
      if (and((_79 == 15), (!or(_1153, and((_79 != 15), ((uint)((int)(_79) + (int)(-12)) < (uint)7)))))) {
        // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
        // Description: The contact ray's first sample is offset by a per-pixel random value scaled by this
        //              factor, so neighbouring pixels start at different distances and the march dithers
        //              instead of banding. On this depth-faded material branch vanilla scales the random by
        //              up to 10 units, which pushes the first sample past small nearby occluders and loses
        //              their contact darkening entirely. The lerp pulls the start scale toward 2 as the
        //              Contact Micro Shadows quality rises; at the Off value it returns the vanilla scale
        //              exactly.
        _1475 = ((lerp((10.0f - (saturate(_114 * 0.001f) * 9.0f)), 2.0f, CONTACT_SHADOW_START_BLEND)) * _1463);
        // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      } else {
        _1475 = _1463;
      }
      if (!_1300) {
        _1479 = saturate(_114 * 0.0625f) * 0.05f;
        _1484 = (_1479 * _102);
        _1485 = (_1479 * _103);
        _1486 = (_1479 * _104);
      } else {
        _1484 = 0.0f;
        _1485 = 0.0f;
        _1486 = 0.0f;
      }
      _1487 = _1484 + _151;
      _1488 = _1485 + _152;
      _1489 = _1486 + _153;
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Seeds the contact-shadow ray carriers with the dominant light direction and the
      //              world-space march origin the native contact path just computed. Runs on the main
      //              path of the native shadow-evaluation gate, so the carriers hold the native values
      //              on every path that can reach the micro detail helper call (which is gated on the
      //              same condition). This block only copies values and changes no native result.
      _rndxMicroDirX = _1171;
      _rndxMicroDirY = _1172;
      _rndxMicroDirZ = _1173;
      _rndxMicroWorldPosX = _1487;
      _rndxMicroWorldPosY = _1488;
      _rndxMicroWorldPosZ = _1489;
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _1491 = _viewRelative[2].x;
      _1493 = _viewRelative[2].y;
      _1495 = _viewRelative[2].z;
      _1497 = _viewRelative[2].w;
      _1501 = mad(_1495, _1489, mad(_1493, _1488, (_1491 * _1487))) + _1497;
      _1504 = mad(_1495, _1264, mad(_1493, _1260, (_1491 * _1256)));
      _1510 = select((((_1504 * _1287) + _1501) < _112), ((_112 - _1501) / _1504), _1287);
      _1512 = _viewProjRelative[0].x;
      _1513 = _viewProjRelative[1].x;
      _1514 = _viewProjRelative[2].x;
      _1515 = _viewProjRelative[3].x;
      _1517 = _viewProjRelative[0].y;
      _1518 = _viewProjRelative[1].y;
      _1519 = _viewProjRelative[2].y;
      _1520 = _viewProjRelative[3].y;
      _1522 = _viewProjRelative[0].z;
      _1523 = _viewProjRelative[1].z;
      _1524 = _viewProjRelative[2].z;
      _1525 = _viewProjRelative[3].z;
      _1527 = _viewProjRelative[0].w;
      _1528 = _viewProjRelative[1].w;
      _1529 = _viewProjRelative[2].w;
      _1530 = _viewProjRelative[3].w;
      _1542 = mad(_1524, _1489, mad(_1519, _1488, (_1514 * _1487))) + _1529;
      _1546 = mad(_1525, _1489, mad(_1520, _1488, (_1515 * _1487))) + _1530;
      _1550 = (_1510 * _1256) + _1487;
      _1551 = (_1510 * _1260) + _1488;
      _1552 = (_1510 * _1264) + _1489;
      _1568 = mad(_1525, _1552, mad(_1520, _1551, (_1515 * _1550))) + _1530;
      _1569 = (mad(_1522, _1489, mad(_1517, _1488, (_1512 * _1487))) + _1527) / _1546;
      _1570 = (mad(_1523, _1489, mad(_1518, _1488, (_1513 * _1487))) + _1528) / _1546;
      _1571 = _1542 / _1546;
      _1575 = ((mad(_1522, _1552, mad(_1517, _1551, (_1512 * _1550))) + _1527) / _1568) - _1569;
      _1576 = ((mad(_1523, _1552, mad(_1518, _1551, (_1513 * _1550))) + _1528) / _1568) - _1570;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      if (DISPLACED_DEPTH_FLICKER_FIX != 0.f && _1265 > _rndxMarchNativeCount) {
        float _rndxRayPx = max(((_827 * 0.5f) * abs(_1575)), ((_828 * 0.5f) * abs(_1576)));
        _1265 = (int)clamp(floor(_rndxRayPx), float(_rndxMarchNativeCount), float(_1265));
        _rndxMarchUnit = float(_rndxMarchNativeCount) / float(_1265);
      }
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _1579 = 1.0f / ((float)((uint)((uint)(_1265))));
      _1590 = max(_1579, (1.0f / min(1.0f, (max(((_827 * 0.5f) * abs(_1575)), ((_828 * 0.5f) * abs(_1576))) * _1579))));
      _1591 = _1590 * (((mad(_1524, _1552, mad(_1519, _1551, (_1514 * _1550))) + _1529) / _1568) - _1571);
      _1597 = _proj[2].z;
      _1598 = _proj[3].z;
      _1610 = ((_1271 * 0.5f) * max(abs(_1591), (_1571 - ((mad(_1597, _114, 0.0f) + _1542) / (mad(_1598, _114, 0.0f) + _1546))))) * max(0.0625f, _1579);
      _1611 = _1590 * _1579;
      _1613 = (_1575 * 0.5f) * _1611;
      _1615 = (_1576 * -0.5f) * _1611;
      _1616 = _1591 * _1579;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      _1623 = max(_1475 / _rndxMarchUnit, (1.0f / max((abs(_1613) * _827), (abs(_1615) * _828))));
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _1630 = 0.5f / _827;
      _1632 = (((_1569 * 0.5f) + 0.5f) + (_1623 * _1613));
      _1633 = ((0.5f - (_1570 * 0.5f)) + (_1623 * _1615));
      _1634 = ((_1623 * _1616) + _1571);
      _1635 = _1475;
      _1636 = saturate(((_114 * 0.01f) * (1.0f - saturate(dot(float3(_102, _103, _104), float3((-0.0f - (_151 * _155)), (-0.0f - (_152 * _155)), (-0.0f - (_153 * _155))))))) + 0.01f);
      _1637 = 0;
      _1638 = 0;
      _1639 = 0.0f;
      _1640 = 0.0f;
      int __loop_exit_1631 = -1;
      while(true) {
        _1649 = __3__36__0__0__g_depthStencil.Load(int3(((int)(min(max(_1632, _1630), (1.0f - _1630)) * _827)), ((int)(_1633 * _828)), 0));
        _1651 = (uint)((uint)(_1649.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _1654 = ((float)((uint)((uint)(_1649.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _1655 = _1651 & 127;
        _1656 = (_1637 == 0);
        _1657 = select(_1656, 1.0f, _1636);
        _1659 = _nearFarProj.x;
        _1661 = _1659 / max(1e-07f, _1654);
        _1664 = _1661 - (_1659 / max(1e-07f, _1634));
        _1668 = (abs((_1634 + _1610) - _1654) < _1610);
        _1669 = (int)(uint)(_1668);
        if (_1668) {
          bool __defer_1670_1706 = false;
          if (or((_1655 == 7), or((_1655 == 52), or(((_1651 & 126) == 66), or(((uint)((int)(_1655) + (int)(-5)) < (uint)2), or((_1655 == 107), or((_1655 == 26), or(((uint)((int)(_1655) + (int)(-27)) < (uint)2), or((_1655 == 106), or(((_1651 & 125) == 105), or((_1655 == 18), or((_1655 == 40), ((uint)((int)(_1655) + (int)(-19)) < (uint)2))))))))))))) {
            _1707 = true;
            __defer_1670_1706 = true;
          } else {
            if (and((_1655 != 67), ((uint)((int)(_1655) + (int)(-51)) < (uint)17))) {
              _1707 = (_1661 < 32.0f);
              __defer_1670_1706 = true;
            } else {
              _1714 = _1669;
            }
          }
          if (__defer_1670_1706) {
            _1714 = ((int)(uint)((int)(and((_1664 < 0.0f), (_1664 > select(_1707, -0.08f, -1.0f))))));
          }
        } else {
          _1714 = _1669;
        }
        if (!(_1714 == 0)) {
          if ((uint)_1655 > (uint)11) {
            if (!((uint)_1655 < (uint)16)) {
              if (!(_1655 == 17)) {
                if (!(_1655 == 16)) {
                  if (!or((_1655 == 18), or((_1655 == 107), ((uint)((int)(_1655) + (int)(-19)) < (uint)2)))) {
                    if (!(_1655 == 66)) {
                      if (!(_1655 == 40)) {
                        _1739 = 0.0f;
                      } else {
                        _1739 = 0.15f;
                      }
                    } else {
                      _1739 = 0.1f;
                    }
                  } else {
                    _1739 = 0.15f;
                  }
                } else {
                  _1739 = 0.1f;
                }
              } else {
                _1739 = 0.7f;
              }
            } else {
              _1739 = 0.9f;
            }
          } else {
            if (!(_1655 == 11)) {
              _1739 = 0.0f;
            } else {
              _1739 = 0.1f;
            }
          }
          _1741 = saturate(_1661 * 0.015625f);  // [sem: expr_sat]
          _1744 = (1.0f - _1741) + (_1741 * _1739);
          _1759 = _1655;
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
          if (MICRO_SHADOW_FLICKER_FIX != 0.f && !_1656) {
            float _rndxJitterPx = (length(_temporalAAJitter.xy - _temporalAAJitter.zw) > 0.0f) ? 1.0f : 0.0f;
            float _rndxStepPx = max(length(float2((_1636 * _1613) * _bufferSizeAndInvSize.x, (_1636 * _1615) * _bufferSizeAndInvSize.y)), 1.0f);
            float _rndxGradPerPx = abs(_1654 - _1639) / _rndxStepPx;
            float _rndxBand = _rndxGradPerPx * _rndxJitterPx;
            float _rndxMargin = _1610 - abs((_1634 + _1610) - _1654);
            _rndxEvidenceW = (_rndxBand > 0.0f) ? saturate(_rndxMargin / _rndxBand) : 1.0f;
          }
          float _rndxMicroFarAccum = (saturate(1.0f - ((_1744 * _1744) * _1739)) * (1.0f - _1640)) * saturate((-0.0f - _1664) / (_1635 * 0.0046548597f)) * _rndxEvidenceW;
          _1760 = saturate((_rndxMicroFarAccum * lerp(1.0f, 0.7f, CONTACT_SHADOW_BASE_TUNING)) + _1640);
          // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
        } else {
          _1759 = _1638;
          _1760 = _1640;  // [sem: expr_sat]
        }
        if (and((_1655 != 0), (_1760 > 0.95f))) {
          __loop_exit_1631 = 0;
          break;
        } else {
          if ((uint)_1637 < (uint)((int)(_1265) + (int)(-1))) {
            _1784 = ((_1657 * _1613) + _1632);
            _1785 = ((_1657 * _1615) + _1633);
            _1786 = ((_1657 * _1616) + _1634);
            // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
            _1787 = ((_1657 * _rndxMarchUnit) + _1635);
            // RenoDX: <<< [Patch: ContactMarchNativeUnits]
            _1788 = _1654;
          } else {
            _1784 = _1632;
            _1785 = _1633;
            _1786 = _1634;
            _1787 = _1635;
            _1788 = _1639;
          }
          _1789 = (int)(_1637) + (int)(1);
          if ((uint)_1789 < (uint)_1265) {
            _1632 = _1784;
            _1633 = _1785;
            _1634 = _1786;
            _1635 = _1787;
            _1636 = _1657;  // [sem: expr_sat]
            _1637 = _1789;
            _1638 = _1759;
            _1639 = _1788;
            _1640 = _1760;
            continue;
          } else {
            _1801 = 0.0f;
            _1802 = 0.0f;
            _1803 = -1.0f;
            _1804 = 0.0f;
            _1805 = _1759;
          }
        }
        __loop_exit_1631 = 1;
        break;
        break;
      }
      if (__loop_exit_1631 == 0) {
        if (!_1656) {
          // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
          _1792 = (saturate((_1639 - _1654) / (_1639 - _1634)) - min(_1635 / _rndxMarchUnit, _1657));
          // RenoDX: <<< [Patch: ContactMarchNativeUnits]
        } else {
          _1792 = 0.0f;
        }
        _1801 = ((_1792 * _1613) + _1632);
        _1802 = ((_1792 * _1615) + _1633);
        _1803 = ((_1792 * _1616) + _1634);
        _1804 = _1654;
        _1805 = _1655;
      }
      _1809 = (_1760 > 0.0f);
      bool __defer_1800_1820 = false;
      if (_1803 > 0.0f) {
        if (or(_1809, and(and((_1801 >= 0.0f), (_1801 <= 1.0f)), and((_1802 >= 0.0f), (_1802 <= 1.0f))))) {
          __defer_1800_1820 = true;
        } else {
          _1968 = 0.0f;
        }
      } else {
        if (_1809) {
          __defer_1800_1820 = true;
        } else {
          _1968 = 0.0f;
        }
      }
      if (__defer_1800_1820) {
        _1823 = (_1801 * 2.0f) + -1.0f;
        _1824 = 1.0f - (_1802 * 2.0f);
        _1840 = mad(_129, _1803, mad(_124, _1824, (_1823 * _119))) + _134;
        if (!(_1805 == 19)) {
          if (_1805 == 2) {
            if (!(_79 == 2)) {
              _1866 = 0.0f;
              _1868 = _1866;
            } else {
              _1868 = 20.0f;
            }
          } else {
            if (_1805 == 3) {
              _1866 = 0.0f;
              _1868 = _1866;
            } else {
              if (_1805 == 21) {
                if (!(_79 == 21)) {
                  _1866 = 0.0f;
                  _1868 = _1866;
                } else {
                  _1868 = 20.0f;
                }
              } else {
                _1857 = (_1805 == 22);
                if (!and((_79 == 22), _1857)) {
                  _1866 = select(_1857, 0.0f, 1.0f);
                  _1868 = _1866;
                } else {
                  _1868 = 20.0f;
                }
              }
            }
          }
        } else {
          _1866 = 1.0f;
          _1868 = _1866;
        }
        if (and(_557, (_1760 == 1.0f))) {
          _1892 = saturate(((((_1287 * 0.9375f) - max(0.0f, dot(float3(_1256, _1260, _1264), float3((((mad(_126, _1803, mad(_121, _1824, (_1823 * _116))) + _131) / _1840) - _1487), (((mad(_127, _1803, mad(_122, _1824, (_1823 * _117))) + _132) / _1840) - _1488), (((mad(_128, _1803, mad(_123, _1824, (_1823 * _118))) + _133) / _1840) - _1489))))) * ((_114 * 0.015625f) + 1.5f)) / _1287) * 0.9375f);
        } else {
          _1892 = _1760;  // [sem: expr_sat]
        }
        _1893 = _1892 * saturate(exp2(min(0.0f, (((_114 * 0.018666666f) + 0.13333334f) + (_1868 * ((_1659 / max(1e-07f, _1804)) - (_1659 / max(1e-07f, _1803)))))) * 1.442695f));
        _1894 = _1805 & -2;
        bool __defer_1891_1904 = false;
        if (!(_1894 == 6)) {
          bool __defer_1896_1906 = false;
          if ((((_79 == 33) && (_1805 == 33)) || (!(_79 == 33) && (and((_79 == 53), (_1805 == 53)))))) {
            __defer_1891_1904 = true;
          } else {
            __defer_1896_1906 = true;
          }
          if (__defer_1896_1906) {
            bool __defer_1906_1957 = false;
            if (!(or((_1805 == 52), (_1894 == 66))) || ((or((_1805 == 52), (_1894 == 66))) && (!(or((_1151 == 66), (_79 == 52)))))) {
              __defer_1906_1957 = true;
            } else {
              _1920 = __3__36__0__0__g_baseColor.Load(int3(((int)(_1801 * _827)), ((int)(_1802 * _828)), 0));  // [sem: _3__36__0__0__g_baseColor_load]
              _1926 = ((float)((uint)((uint)(((uint)((uint)(_1920.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _1929 = ((float)((uint)((uint)(_1920.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _1933 = ((float)((uint)((uint)(((uint)((uint)(_1920.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _1934 = _1926 * _1926;
              _1935 = _1929 * _1929;
              _1936 = _1933 * _1933;
              _1968 = (saturate(1.0f - (dot(float3((((_1934 * 0.61312f) + (_1935 * 0.33951f)) + (_1936 * 0.04737f)), (((_1934 * 0.0702f) + (_1935 * 0.91636f)) + (_1936 * 0.01345f)), (((_1934 * 0.02062f) + (_1935 * 0.10958f)) + (_1936 * 0.8698f))), float3(0.212671f, 0.71516f, 0.072169f)) * 0.875f)) * _1893);
            }
            if (__defer_1906_1957) {
              if (!_169) {
                if ((uint)((int)((uint)((uint)(_1805)) + (uint)(-51))) < (uint)17) {
                  _1965 = saturate(_114 * 0.03125f);  // [sem: expr_sat]
                } else {
                  _1965 = 1.0f;  // [sem: expr_sat]
                }
                _1968 = (_1965 * _1893);
              } else {
                _1968 = _1893;
              }
            }
          }
        } else {
          __defer_1891_1904 = true;
        }
        if (__defer_1891_1904) {
          _1968 = (_1893 * 0.01f);
        }
      }
      _1972 = saturate(1.0f - _1968);  // [sem: expr_sat]
    } else {
      _1972 = 1.0f;  // [sem: expr_sat]
    }
    // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
    // Description: The native contact-shadow march is a short ray with very few steps, so it misses
    //              sub-pixel and small-scale occluders and leaves surface detail such as ground litter,
    //              pebbles, cloth folds and foliage sitting on the ground without any contact darkening.
    //              This calls the shared depth-bias micro detail shadow helper, which re-marches the depth
    //              buffer with a continuous thickness window instead of a binary hit test and returns a
    //              darkened contact value. The helper returns its input unchanged when Contact Micro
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
    if (_1141 > 0.0f) {
      _1972 = ApplyContactMicroDetailShadowPrevious(
          _1972,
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
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f && _1972 < 1.0f) {
        float2 _rndxMicroScreenUV = float2((_59 + 0.5f) * _bufferSizeAndInvSize.z,
                                           (_60 + 0.5f) * _bufferSizeAndInvSize.w);
        float2 _rndxMicroEdgeDist = min(_rndxMicroScreenUV, 1.0f - _rndxMicroScreenUV);
        float _rndxMicroEdgeFade = saturate(min(_rndxMicroEdgeDist.x, _rndxMicroEdgeDist.y) * 10.0f);
        _1972 = lerp(lerp(1.0f, _1972, 0.5f), _1972, _rndxMicroEdgeFade);
      }
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
    // RenoDX: >>> [Patch: ContactMicroShadowsLab]
    // Description: The previous code above runs when it is selected; otherwise its tuning is off
    //              and the rebuilt helper adds its shadow here, per colour channel.
    float3 _labMicro = _1972;
    if (MICRO_SHADOW_LAB_PREVIOUS == 0.f && _1141 > 0.0f) {
      float4 _labColor = ApplyContactMicroDetailShadowColor(_1972, _1141, float2(_59, _60), _114, _79);
      _labMicro = _labColor.rgb;
      _1972 = _labColor.a;
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsLab]
    _1973 = min(_1141, _1972);
    _1990 = float(saturate((half)(half(min(_1141, _labMicro.r) * float(_1117)))));
    _1991 = float(saturate((half)(half(min(_1141, _labMicro.g) * float(_1118)))));
    _1992 = float(saturate((half)(half(min(_1141, _labMicro.b) * float(_1119)))));
    _1993 = saturate((1.0f - _553) + (exp2(log2(saturate(select(_169, (_1126 + 0.98f), _1126))) * 0.45454544f) * _553));  // [sem: expr_sat]
  }
  __3__38__0__1__g_shadowColorResultUAV[int2(_57, _58)] = float4((half)(half(_1990)), (half)(half(_1991)), (half)(half(_1992)), (half)(half(_1993)));
}
