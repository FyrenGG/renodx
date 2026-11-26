// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports "../shared.h" for the effective RenoDX option gates and injected constants used below; Imports "../local-direct-lighting/local_light_common.hlsl" for the local-light color and attenuation helpers used below; Imports "../lighting/diffuse_brdf.hlsli" for the shared diffuse-BRDF helpers used below.
#include "../shared.h"
#include "../local-direct-lighting/local_light_common.hlsl"
#include "../lighting/diffuse_brdf.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
struct ManyLightsData {
  float4 _position;
  float4 _color;
  uint2 _up;
  uint2 _look;
};


Texture2D<float4> __3__36__0__0__g_puddleMask : register(t136, space36);

Texture2D<float> __3__36__0__0__g_lightProfile : register(t54, space36);

Texture2D<float4> __3__36__0__0__g_blueNoise : register(t154, space36);

Texture2D<float4> __3__36__0__0__g_character : register(t56, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t151, space36);

Texture2D<float2> __3__36__0__0__g_hairBrdfLookup : register(t158, space36);

StructuredBuffer<ManyLightsData> __3__37__0__0__g_manyLightsDataBuffer : register(t2, space37);

Texture2D<uint2> __3__36__0__0__g_manyLightsHitData : register(t14, space36);

Texture2D<uint> __3__36__0__0__g_tiledManyLightsMasks : register(t16, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t20, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t21, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t22, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t24, space36);

Texture2D<uint> __3__36__0__0__g_depthStencilPrev : register(t88, space36);

RWTexture2D<float4> __3__38__0__1__g_sceneDiffuseUAV : register(u4, space38);

RWTexture2D<float4> __3__38__0__1__g_specularResultUAV : register(u6, space38);

RWTexture2D<float3> __3__38__0__1__g_glareManyLightsSpecularUAV : register(u11, space38);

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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b46, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__TileConstantBuffer : register(b38, space35) {
  struct {
    uint4 g_tileIndex[4096];
  } __3__35__0__0__TileConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__TileConstantBuffer_raw[4096] : packoffset(c0);
  uint4 __3__35__0__0__TileConstantBuffer_raw_uint[4096] : packoffset(c0);
};

cbuffer __3__35__0__0__MaterialParameterPresetTableConstantBuffer : register(b29, space35) {
  struct {
    float4 _clothLightingCategory;
    float4 _clothLightingParameter[8];
    float4 _colorPresetInfo;
    uint4 _colorPresetParameter[16];
    float4 _debugOption;
  } __3__35__0__0__MaterialParameterPresetTableConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[27] : packoffset(c0);
  uint4 __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw_uint[27] : packoffset(c0);
};

cbuffer __3__1__0__0__RenderVoxelConstants : register(b0, space1) {
  float4 _lightingParams : packoffset(c000.x);
  float4 _tiledRadianceCacheParams : packoffset(c001.x);
  uint2 _glareManyLightsSpecularSize : packoffset(c002.x);
  float4 _glareManyLightsSpecularAccumulation : packoffset(c003.x);
};

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

[numthreads(16, 16, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  float _35;
  float _36;
  float _37;
  int _38;
  int _39;
  int4 _47;
  int _48;
  int _49;
  int _50;
  int _51;
  int _57;
  int _61;
  uint _67;
  uint _69;
  int _299;
  half _489;
  half _493;
  bool _494;
  bool _499;
  half _500;
  bool _503;
  half _504;
  bool _505;
  half _521;
  half _525;
  half _538;
  half _539;
  half _540;
  half _541;
  float _568;
  float _569;
  float _576;
  float _577;
  float _578;
  float _587;
  int _625;
  float _626;
  float _627;
  float _628;
  float _660;
  float _661;
  float _665;
  half _666;
  float _668;
  half _669;
  float _728;
  float _744;
  float _745;
  float _746;
  float _747;
  float _748;
  float _749;
  float _750;
  half _751;
  float _752;
  float _755;
  int _756;
  half _757;
  float _758;
  float _759;
  float _760;
  float _761;
  float _762;
  float _763;
  float _764;
  float _770;
  int _771;
  half _772;
  float _773;
  float _774;
  float _775;
  float _776;
  float _777;
  float _778;
  float _779;
  half _780;
  float _833;
  float _834;
  float _835;
  float _956;
  float _957;
  float _958;
  float _1158;
  float _1481;
  float _1482;
  float _1483;
  float _1484;
  float _1635;
  float _1636;
  float _1637;
  float _1638;
  float _1639;
  float _1640;
  float _1641;
  half _1669;
  float _1670;
  float _1671;
  float _1672;
  float _1692;
  float _1723;
  float _1724;
  float _1725;
  float _1776;
  float _1777;
  float _1841;
  float _1842;
  float _1843;
  float _1912;
  float _1913;
  float _1914;
  float _1929;
  float _1930;
  float _1931;
  float _2013;
  float _2032;
  float _2033;
  float _2034;
  float _2035;
  float _2083;
  float _2094;
  float _2095;
  float _2096;
  float _79;
  uint _83;
  int _85;
  float _88;
  int _93;
  float _95;
  float _96;
  float _97;
  float _98;
  float _99;
  float _102;
  float _103;
  float _105;
  float _107;
  float _109;
  float _110;
  float _111;
  float _112;
  float _114;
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
  float _143;
  float _144;
  float _145;
  float _146;
  float _152;
  float _153;
  int _155;
  uint _166;
  uint _174;
  uint _182;
  uint _190;
  uint _198;
  uint _206;
  uint _214;
  uint _222;
  uint _230;
  uint _238;
  uint _246;
  uint _254;
  uint _262;
  uint _270;
  uint _278;
  uint _286;
  uint4 _301;
  float4 _307;
  half _316;
  half _320;
  half _325;
  half _334;
  uint _350;
  bool _352;
  float _362;
  float _363;
  float _364;
  float _366;
  half _370;
  half _371;
  half _372;
  half _375;
  half _376;
  float _381;
  float _382;
  float _386;
  float _388;
  float _395;
  float _396;
  float _397;
  float _399;
  float _402;
  float _403;
  float _404;
  float _405;
  float _412;
  float _413;
  float _414;
  half _426;
  half _427;
  half _428;
  half _430;
  half _431;
  half _432;
  half _433;
  half _437;
  half _438;
  half _439;
  half _458;
  half _459;
  half _460;
  half _461;
  half _462;
  bool _463;
  int _464;
  half _469;
  int _473;
  bool _490;
  bool _507;
  bool _508;
  half _512;
  float4 _527;
  float _543;
  float _547;
  float _548;
  float _555;
  float _556;
  float _557;
  float _571;
  float _579;
  bool _580;
  uint _610;
  int _612;
  float4 _619;
  float _620;
  float _621;
  float _629;
  bool _631;
  bool _632;
  float _637;
  float _670;
  float _685;
  float _689;
  float4 _694;
  float _701;
  float _702;
  float _703;
  float _704;
  float _715;
  int _719;
  int _723;
  float _739;
  float _740;
  float _741;
  half _786;
  float _799;
  float _800;
  float _801;
  float _802;
  float _803;
  float _804;
  float _813;
  float _814;
  float _815;
  float _816;
  float _819;
  float _824;
  float _825;
  float _826;
  float _828;
  float _836;
  float _837;
  float _838;
  float _840;
  float _841;
  float _842;
  uint2 _844;
  int _854;
  float _857;
  float _858;
  float _859;
  float _861;
  float _862;
  float _863;
  float _864;
  int _866;
  int _867;
  int _869;
  int _870;
  float _872;
  float _873;
  float _874;
  float _875;
  float _881;
  float _882;
  float _883;
  float _884;
  float _885;
  float _890;
  float _891;
  float _892;
  float _893;
  float _895;
  float _899;
  float _900;
  float _901;
  float _903;
  float _904;
  float _905;
  float _906;
  float _916;
  float _919;
  float _927;
  bool _930;
  bool _931;
  bool _932;
  bool _933;
  float _950;
  float _960;
  float _963;
  float _976;
  float _977;
  float _980;
  float _982;
  float _987;
  float _993;
  float _994;
  float _995;
  float _996;
  float _997;
  float _998;
  float _999;
  float _1000;
  float _1001;
  float _1002;
  float _1003;
  float _1004;
  float _1008;
  float _1009;
  float _1010;
  float _1011;
  float _1015;
  float _1016;
  float _1017;
  float _1025;
  float _1029;
  float _1030;
  float _1031;
  float _1033;
  float _1034;
  float _1035;
  float _1036;
  float _1037;
  float _1038;
  float _1039;
  float _1041;
  float _1042;
  float _1043;
  float _1044;
  float _1045;
  float _1046;
  float _1048;
  float _1050;
  float _1051;
  int _1052;
  bool _1055;
  float _1057;
  float _1058;
  float _1059;
  float _1061;
  float _1062;
  float _1068;
  float _1072;
  float _1073;
  float _1074;
  float _1078;
  float _1079;
  float _1080;
  float _1087;
  float _1091;
  float _1096;
  float _1098;
  int _1101;
  float _1106;
  float _1108;
  float _1109;
  float _1111;
  float _1112;
  float _1113;
  float _1114;
  float _1115;
  float _1119;
  float _1120;
  float _1121;
  float _1122;
  float _1124;
  float _1130;
  float _1136;
  float _1137;
  float _1143;
  float _1146;
  float _1162;
  float _1171;
  float _1176;
  float _1182;
  float _1183;
  float _1187;
  float _1188;
  float _1193;
  float _1205;
  float _1209;
  float _1219;
  float _1220;
  float _1224;
  float _1226;
  float _1227;
  float _1243;
  float _1250;
  float _1263;
  float _1274;
  float _1279;
  float _1280;
  float _1296;
  float _1311;
  float _1312;
  float _1313;
  float _1315;
  float _1329;
  float _1333;
  float _1334;
  float _1335;
  float _1342;
  float _1355;
  float _1358;
  float _1359;
  float _1361;
  float _1364;
  float _1365;
  float _1366;
  float _1370;
  float _1371;
  float _1372;
  float _1373;
  float _1374;
  float _1375;
  float _1387;
  float _1391;
  float _1395;
  float _1396;
  float _1397;
  float _1398;
  float _1410;
  float _1414;
  float _1430;
  float _1438;
  float _1439;
  float _1441;
  float _1444;
  float _1445;
  float _1453;
  float _1454;
  float _1466;
  float _1470;
  float _1492;
  float _1493;
  float _1495;
  float _1498;
  float _1499;
  float _1507;
  float _1519;
  float _1523;
  float _1530;
  float _1542;
  float _1543;
  float _1544;
  float _1546;
  float _1550;
  float _1551;
  float _1552;
  float _1553;
  float _1557;
  float _1558;
  float _1559;
  float _1567;
  float _1571;
  float _1572;
  float _1573;
  float _1575;
  float _1576;
  float _1577;
  float _1578;
  float _1579;
  float _1580;
  float _1581;
  float _1583;
  float _1587;
  float _1589;
  float _1591;
  float _1592;
  float _1606;
  float _1609;
  float _1643;
  float _1644;
  float _1645;
  float _1646;
  half _1657;
  half _1658;
  half _1659;
  half _1661;
  float _1673;
  bool _1674;
  float _1682;
  float _1693;
  float _1695;
  float _1696;
  float _1697;
  float _1698;
  float _1699;
  float _1700;
  float _1705;
  float _1715;
  float _1716;
  float _1717;
  float _1727;
  float _1728;
  float _1729;
  bool _1731;
  float _1732;
  float _1733;
  float _1734;
  float2 _1746;
  float2 _1752;
  float _1762;
  float _1770;
  float _1772;
  float _1779;
  float _1782;
  float _1783;
  float _1785;
  float _1790;
  float _1791;
  float _1792;
  float _1793;
  float _1794;
  float _1795;
  float4 _1800;
  float _1804;
  float _1805;
  float _1806;
  float _1808;
  float _1812;
  float _1813;
  float _1814;
  float _1816;
  float2 _1829;
  float _1836;
  float _1849;
  float2 _1854;
  float2 _1859;
  float _1863;
  float _1865;
  float _1882;
  float _1886;
  float _1887;
  float _1888;
  float _1895;
  float2 _1919;
  float _1932;
  float _1933;
  float _1934;
  float _1935;
  float _1936;
  float _1937;
  float _1938;
  float _1940;
  float _1944;
  float _1945;
  float _1946;
  float _1947;
  int _1949;
  int _1950;
  float _1951;
  float _1952;
  int _1957;
  int _1958;
  float _1976;
  float _1989;
  float _1990;
  float _1991;
  float _1994;
  float _1996;
  float _1998;
  float _2000;
  float _2004;
  float _2014;
  float _2015;
  float _2024;
  float _2028;
  float2 _2070;
  float _2073;
  float _2074;
  float _2087;
  float _2088;
  float _2089;
  float _2103;
  float _2104;
  float _2105;
  float _2118;
  float _2119;
  float _2120;
  bool _2148;
  float _2155;
  float _2165;
  float _2166;
  float _2167;
  float _2183;
  float _2184;
  float _2185;
  float _2186;
  int _25[4];
  _35 = _bufferSizeAndInvSize.x;
  _36 = _bufferSizeAndInvSize.z;
  _37 = _bufferSizeAndInvSize.w;
  _38 = (int)(SV_GroupID.x) & 3;
  _39 = (uint)((uint)(_38)) >> 1;
  _47 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 5))]);
  _48 = _47.x;
  _49 = _47.y;
  _50 = _47.z;
  _51 = _47.w;
  _25[0] = _48;
  _25[1] = _49;
  _25[2] = _50;
  _25[3] = _51;
  _57 = _25[(((uint)(SV_GroupID.x) >> 3) & 3)];
  _61 = select((((int)(SV_GroupID.x) & 4) == 0), _57, ((uint)((uint)(_57)) >> 16));
  _67 = (uint)((uint)((uint)((int)((int)(_38) - (int)((int)(_39) << 1)) << 4)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_61)) << 5)) & 8160));
  _69 = (uint)((uint)((uint)((int)(_39) << 4)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_61)) >> 3) & 8160));
  [branch]
  if (!(((((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((uint)((uint)(_67)) >> 5), ((uint)((uint)(_69)) >> 5), 0)))).x) & 1) == 0)) {
    _79 = _lightingParams.z;
    if (_79 > 0.0f) {
      _83 = __3__36__0__0__g_depthStencil.Load(int3(_67, _69, 0));  // [sem: _3__36__0__0__g_depthStencil_load]
      _85 = (uint)((uint)(_83.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
      _88 = ((float)((uint)((uint)(_83.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
      if (!or((_88 < 1e-07f), (_88 == 1.0f))) {
        _93 = _85 & 127;
        _95 = _nearFarProj.x;
        _96 = max(1e-07f, _88);
        _97 = _95 / _96;
        _98 = (float)((uint)((uint)(_67)));
        _99 = (float)((uint)((uint)(_69)));
        _102 = (_98 + 0.5f) * _36;
        _103 = (_99 + 0.5f) * _37;
        _105 = (_102 * 2.0f) + -1.0f;
        _107 = 1.0f - (_103 * 2.0f);
        _109 = _invViewProjRelative[0].x;
        _110 = _invViewProjRelative[1].x;
        _111 = _invViewProjRelative[2].x;
        _112 = _invViewProjRelative[3].x;
        _114 = _invViewProjRelative[0].y;
        _115 = _invViewProjRelative[1].y;
        _116 = _invViewProjRelative[2].y;
        _117 = _invViewProjRelative[3].y;
        _119 = _invViewProjRelative[0].z;
        _120 = _invViewProjRelative[1].z;
        _121 = _invViewProjRelative[2].z;
        _122 = _invViewProjRelative[3].z;
        _124 = _invViewProjRelative[0].w;
        _125 = _invViewProjRelative[1].w;
        _126 = _invViewProjRelative[2].w;
        _127 = _invViewProjRelative[3].w;
        _143 = mad(_122, _96, mad(_117, _107, (_112 * _105))) + _127;
        _144 = (mad(_119, _96, mad(_114, _107, (_109 * _105))) + _124) / _143;
        _145 = (mad(_120, _96, mad(_115, _107, (_110 * _105))) + _125) / _143;
        _146 = (mad(_121, _96, mad(_116, _107, (_111 * _105))) + _126) / _143;
        _152 = sqrt(((_145 * _145) + (_144 * _144)) + (_146 * _146));
        _153 = 1.0f / _152;
        _155 = _frameNumber.x;
        _166 = (uint)((uint)((((int)((uint)((uint)((uint)(_155)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_155)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_155)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_99 * _35) + _98));
        _174 = (uint)((uint)((((int)((uint)((uint)((uint)(_166)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_166)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_166)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_155));
        _182 = (uint)((uint)((((int)((uint)((uint)((uint)(_174)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_174)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_174)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_166));
        _190 = (uint)((uint)((((int)((uint)((uint)((uint)(_182)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_182)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_182)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_174));
        _198 = (uint)((uint)((((int)((uint)((uint)((uint)(_190)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_190)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_190)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_182));
        _206 = (uint)((uint)((((int)((uint)((uint)((uint)(_198)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_198)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_198)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_190));
        _214 = (uint)((uint)((((int)((uint)((uint)((uint)(_206)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_206)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_206)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_198));
        _222 = (uint)((uint)((((int)((uint)((uint)((uint)(_214)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_214)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_214)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_206));
        _230 = (uint)((uint)((((int)((uint)((uint)((uint)(_222)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_222)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_222)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_214));
        _238 = (uint)((uint)((((int)((uint)((uint)((uint)(_230)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_230)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_230)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_222));
        _246 = (uint)((uint)((((int)((uint)((uint)((uint)(_238)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_238)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_238)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_230));
        _254 = (uint)((uint)((((int)((uint)((uint)((uint)(_246)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_246)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_246)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_238));
        _262 = (uint)((uint)((((int)((uint)((uint)((uint)(_254)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_254)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_254)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_246));
        _270 = (uint)((uint)((((int)((uint)((uint)((uint)(_262)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_262)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_262)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_254));
        _278 = (uint)((uint)((((int)((uint)((uint)((uint)(_270)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_270)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_270)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_262));
        _286 = (uint)((uint)((((int)((uint)((uint)((uint)(_278)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_278)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_278)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_270));
        if ((_278 & 16777215) == 0) {
          _299 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_286)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_286)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_286)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_278))));
        } else {
          _299 = _278;
        }
        _301 = __3__36__0__0__g_baseColor.Load(int3(_67, _69, 0));  // [sem: _3__36__0__0__g_baseColor_load]
        _307 = __3__36__0__0__g_normal.Load(int3(_67, _69, 0));  // [sem: _3__36__0__0__g_normal_load]
        _316 = half(((float)((uint)((uint)(((uint)((uint)(_301.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _320 = half(((float)((uint)((uint)(_301.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _325 = half(((float)((uint)((uint)(((uint)((uint)(_301.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _334 = half(((float)((uint)((uint)(((uint)((uint)(_301.z)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _350 = (uint)((_307.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
        _352 = (_350 == 3);
        _362 = (saturate(_307.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
        _363 = (saturate(_307.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
        _364 = (saturate(_307.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
        _366 = rsqrt(dot(float3(_362, _363, _364), float3(_362, _363, _364)));  // [sem: invLength]
        _370 = half(_366 * _362);
        _371 = half(_366 * _363);
        _372 = half(_364 * _366);
        // [sem: _3__36__0__0__g_baseColor_load_derived]
        _375 = ((half)((half)(half(((float)((uint)((uint)(((uint)((uint)(_301.w)) >> 8) & 255)))) * 0.003921569f)) * 2.0h)) + -1.0h;
        _376 = ((half)((half)(half(((float)((uint)((uint)(_301.w & 255)))) * 0.003921569f)) * 2.0h)) + -1.0h;  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _381 = float(_375 + _376) * 0.5f;
        _382 = float(_375 - _376) * 0.5f;
        _386 = (1.0f - abs(_381)) - abs(_382);
        _388 = rsqrt(dot(float3(_381, _382, _386), float3(_381, _382, _386)));  // [sem: invLength]
        _395 = float(_370);
        _396 = float(_371);
        _397 = float(_372);
        _399 = select((_372 >= 0.0h), 1.0f, -1.0f);
        _402 = -0.0f - (1.0f / (_399 + _397));
        _403 = _396 * _402;
        _404 = _403 * _395;
        _405 = _399 * _395;
        _412 = float(half(_388 * _381));
        _413 = float(half(_388 * _382));
        _414 = float(half(_388 * _386));
        _426 = half(mad(_414, _395, mad(_413, _404, (_412 * (((_405 * _395) * _402) + 1.0f)))));
        _427 = half(mad(_414, _396, mad(_413, ((_403 * _396) + _399), ((_412 * _399) * _404))));
        _428 = half(mad(_414, _397, mad(_413, (-0.0f - _396), (-0.0f - (_405 * _412)))));
        _430 = rsqrt((half)(dot(half3(_426, _427, _428), half3(_426, _427, _428))));  // [sem: invLength]
        _431 = _430 * _426;
        _432 = _430 * _427;
        _433 = _430 * _428;
        _437 = saturate((half)(_316 * _316));  // [sem: expr_sat]
        _438 = saturate((half)(_320 * _320));  // [sem: expr_sat]
        _439 = saturate((half)(_325 * _325));  // [sem: expr_sat]
        // [sem: expr_sat]
        _458 = saturate((half)(saturate((half)(((half)(((half)(_438 * 0.3395996h)) + ((half)(_437 * 0.61328125h)))) + ((half)(_439 * 0.04736328h))))));
        // [sem: expr_sat]
        _459 = saturate((half)(saturate((half)(((half)(((half)(_438 * 0.9165039h)) + ((half)(_437 * 0.07019043h)))) + ((half)(_439 * 0.013450623h))))));
        // [sem: expr_sat]
        _460 = saturate((half)(saturate((half)(((half)(((half)(_438 * 0.109558105h)) + ((half)(_437 * 0.020614624h)))) + ((half)(_439 * 0.8696289h))))));
        _461 = max(0.020004272h, _334);
        _462 = saturate((half)(half(((float)((uint)((uint)(_301.y & 255)))) * 0.003921569f)));  // [sem: expr_sat]
        _463 = ((uint)_93 > (uint)10);
        _464 = _85 & 126;
        bool __defer_298_498 = false;
        if (_463) {
          _469 = select(or(((uint)_93 < (uint)20), (_93 == 107)), 0.0f, _462);
          _473 = (int)(_93) + (int)(-105);
          bool __defer_465_492 = false;
          bool __defer_465_488 = false;
          bool __defer_465_479 = false;
          if (!or((_464 == 96), (_93 == 98))) {
            if ((uint)_473 < (uint)2) {
              if (_350 == 1) {
                __defer_465_479 = true;
              } else {
                _489 = _469;
              }
              __defer_465_488 = true;
            } else {
              if (_93 == 65) {
                __defer_465_479 = true;
              } else {
                if (or((_93 == 24), (_93 == 29))) {
                  _493 = 0.0h;
                  _494 = (_93 == 40);
                  __defer_465_492 = true;
                } else {
                  if (_93 == 19) {
                    _499 = true;
                    _500 = _469;
                    __defer_298_498 = true;
                  } else {
                    _489 = _469;
                    __defer_465_488 = true;
                  }
                }
              }
            }
          } else {
            __defer_465_479 = true;
          }
          if (__defer_465_479) {
            _489 = 0.0h;
            __defer_465_488 = true;
          }
          if (__defer_465_488) {
            _490 = (_93 == 40);
            if (!((uint)_473 < (uint)2)) {
              _493 = _489;
              _494 = _490;
              __defer_465_492 = true;
            } else {
              _503 = _490;
              _504 = _489;
              _505 = true;
            }
          }
          if (__defer_465_492) {
            if (!or((_464 == 26), (_93 == 28))) {
              _499 = _494;
              _500 = _493;
              __defer_298_498 = true;
            } else {
              _503 = _494;
              _504 = _493;
              _505 = true;
            }
          }
        } else {
          _499 = false;
          _500 = _462;
          __defer_298_498 = true;
        }
        if (__defer_298_498) {
          _503 = _499;
          _504 = _500;
          _505 = (_93 == 107);
        }
        _507 = (_93 == 65);
        _508 = (_464 == 64);
        bool __branch_chain_502;
        if (_93 == 37) {
          _521 = 0.0h;
          __branch_chain_502 = true;
        } else {
          _512 = select((_93 == 54), 0.0f, _504);
          if (!or((_93 == 53), or((_93 == 33), or((_93 == 52), (_464 == 66))))) {
            _521 = _512;
            __branch_chain_502 = true;
          } else {
            __branch_chain_502 = false;
          }
        }
        if (__branch_chain_502) {
          if (or((_464 == 54), _508)) {
            _525 = _521;
            _527 = __3__36__0__0__g_character.Load(int3(_67, _69, 0));  // [sem: _3__36__0__0__g_character_load]
            _538 = _525;
            _539 = (half)(half(saturate(_527.x)));
            _540 = (half)(half(saturate(_527.y)));
            _541 = (half)(half(saturate(_527.z)));
          } else {
            _538 = _521;
            _539 = 0.0h;
            _540 = 0.0h;
            _541 = 0.0h;
          }
        } else {
          _525 = _512;
          _527 = __3__36__0__0__g_character.Load(int3(_67, _69, 0));  // [sem: _3__36__0__0__g_character_load]
          _538 = _525;
          _539 = (half)(half(saturate(_527.x)));
          _540 = (half)(half(saturate(_527.y)));
          _541 = (half)(half(saturate(_527.z)));
        }
        _543 = float(_540);
        _547 = (float(_539) * 2.0f) + -1.0f;
        _548 = (_543 * 2.0f) + -1.0f;
        if (_464 == 66) {
          _576 = _547;
          _577 = _548;
          _578 = ((float(_541) * 2.0f) + -1.0f);
        } else {
          _555 = 1.0f - abs(_547);
          _556 = abs(_548);
          _557 = _555 - _556;
          if (!(_557 >= 0.0f)) {
            _568 = ((1.0f - _556) * select((_547 >= 0.0f), 1.0f, -1.0f));
            _569 = (_555 * select((_548 >= 0.0f), 1.0f, -1.0f));
          } else {
            _568 = _547;
            _569 = _548;
          }
          _571 = rsqrt(dot(float3(_568, _569, _557), float3(_568, _569, _557)));  // [sem: invLength]
          _576 = (_571 * _568);
          _577 = (_571 * _569);
          _578 = (_571 * _557);
        }
        _579 = _lightingParams.x;
        _580 = (_579 > 0.5f);
        if (_580) {
          _587 = (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_102, _103), 0.0f))).y);
        } else {
          _587 = 0.0f;
        }
        bool __defer_586_606 = false;
        if (!(_93 == 33)) {
          if (_93 == 53) {
            if ((((int)((uint)((half)(((half)(_541 * 255.0h)) + 0.5h)))) & 224) == 0) {
              _625 = 51;
              _626 = 0.0f;
              _627 = 0.0f;
              _628 = 0.0f;
            } else {
              __defer_586_606 = true;
            }
          } else {
            [branch]
            if (_93 == 54) {
              if ((((int)((uint)((half)(((half)(_541 * 255.0h)) + 0.5h)))) & 127) == 0) {
                _625 = 51;
                _626 = 0.0f;
                _627 = 0.0f;
                _628 = 0.0f;
              } else {
                _625 = 54;
                _626 = 0.0f;
                _627 = 0.0f;
                _628 = 0.0f;
              }
            } else {
              _625 = _93;
              _626 = 0.0f;
              _627 = 0.0f;
              _628 = 0.0f;
            }
          }
        } else {
          __defer_586_606 = true;
        }
        if (__defer_586_606) {
          _610 = (uint)((float(_541) * 255.0f) + 0.5f);
          _612 = ((uint)((uint)(_610)) >> 5) & 7;
          if (!(_612 == 0)) {
            _619 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_612) + (int)(1)))];
            _620 = _619.x;
            _621 = _619.y;
            _625 = _93;
            _626 = min((1.0f - _621), _620);
            _627 = (((float)((uint)((uint)(_610 & 31)))) * 0.032258064f);
            _628 = _620;
          } else {
            _625 = _93;
            _626 = 0.0f;
            _627 = 0.0f;
            _628 = 0.0f;
          }
        }
        _629 = float(_538);
        _631 = ((_625 & 126) == 66);
        _632 = (_625 == 52);
        bool __defer_624_754 = false;
        bool __defer_624_743 = false;
        bool __defer_624_667 = false;
        bool __defer_624_664 = false;
        bool __defer_624_659 = false;
        if (or(_632, _631)) {
          _637 = (float)((uint)((uint)(((int)((uint)((uint)(_155)) * (uint)(73))) & 127)));
          bool __defer_634_663 = false;
          if (or(_632, (_625 == 67))) {
            if (_629 > (frac(frac(dot(float2(((_637 * 32.665f) + _98), ((_637 * 11.815f) + _99)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f)) {
              _755 = _629;
              _756 = 51;
              _757 = 0.0h;
              _758 = 0.0f;
              _759 = 0.0f;
              _760 = 0.0f;
              _761 = 0.0f;
              _762 = float(select(_507, _370, _431));
              _763 = float(select(_507, _371, _432));
              _764 = float(select(_507, _372, _433));
              __defer_624_754 = true;
            } else {
              if (_632) {
                _660 = 1.0f;
                _661 = 0.0f;
                __defer_624_659 = true;
              } else {
                __defer_634_663 = true;
              }
            }
          } else {
            __defer_634_663 = true;
          }
          if (__defer_634_663) {
            if (_631) {
              _668 = _629;
              _669 = 0.0h;
              __defer_624_667 = true;
            } else {
              _665 = _629;
              _666 = 0.0h;
              __defer_624_664 = true;
            }
          }
        } else {
          _660 = 0.0f;
          _661 = _629;
          __defer_624_659 = true;
        }
        if (__defer_624_659) {
          _665 = _660;
          _666 = (half)(half(_661));
          __defer_624_664 = true;
        }
        if (__defer_624_664) {
          if (_632) {
            _668 = _665;
            _669 = _666;
            __defer_624_667 = true;
          } else {
            _739 = float(select(_507, _370, _431));
            _740 = float(select(_507, _371, _432));
            _741 = float(select(_507, _372, _433));
            if (_625 == 51) {
              _755 = _665;
              _756 = 51;
              _757 = _666;
              _758 = 0.0f;
              _759 = 0.0f;
              _760 = 0.0f;
              _761 = 0.0f;
              _762 = _739;
              _763 = _740;
              _764 = _741;
              _770 = _755;
              _771 = _756;
              _772 = _757;
              _773 = _758;
              _774 = _759;
              _775 = _760;
              _776 = _761;
              _777 = _762;
              _778 = _763;
              _779 = _764;
              _780 = (half)(saturate((half)(((half)(((half)(_459 + _458)) + _460)) * 1.2001953h)));
            } else {
              _744 = _739;
              _745 = _740;
              _746 = _741;
              _747 = 0.0f;
              _748 = 0.0f;  // [sem: blended]
              _749 = 0.0f;  // [sem: blended]
              _750 = 0.0f;  // [sem: blended]
              _751 = _666;
              _752 = _665;
              if (_625 == 55) {
                _755 = _752;
                _756 = 55;
                _757 = _751;
                _758 = _748;
                _759 = _749;
                _760 = _750;
                _761 = _747;
                _762 = _744;
                _763 = _745;
                _764 = _746;
                _770 = _755;
                _771 = _756;
                _772 = _757;
                _773 = _758;
                _774 = _759;
                _775 = _760;
                _776 = _761;
                _777 = _762;
                _778 = _763;
                _779 = _764;
                _780 = (half)(saturate((half)(((half)(((half)(_459 + _458)) + _460)) * 1.2001953h)));
              } else {
                _770 = _752;
                _771 = _625;
                _772 = _751;
                _773 = _748;
                _774 = _749;
                _775 = _750;
                _776 = _747;
                _777 = _744;
                _778 = _745;
                _779 = _746;
                _780 = 1.0h;
              }
            }
          }
        }
        if (__defer_624_667) {
          _670 = float(_461);
          _685 = (_152 * 2.0f) + 1.0f;
          _689 = (_668 * 7.0f) + 1.0f;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _694 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_144, _145, _146), float3(((_578 * _396) - (_577 * _397)), ((_576 * _397) - (_578 * _395)), ((_577 * _395) - (_576 * _396)))) * 2.0f) / _685) * _689), (((dot(float3(_144, _145, _146), float3(_576, _577, _578)) * 0.5f) / _685) * _689)), 0.0f);
          _701 = saturate((_668 * 0.5f) + (_670 * 2.0f));  // [sem: expr_sat]
          _702 = _694.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _703 = _694.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _704 = _694.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _715 = _bevelParams.y;
          if (_632) {
            _719 = _globalLightParams.z;
            _723 = _globalLightParams.w;
            _728 = (((asfloat(_719) * _670) + _715) + (asfloat(_723) * float(half(((float)((uint)((uint)(_301.z & 255)))) * 0.003921569f))));
          } else {
            _728 = _715;
          }
          _744 = float(select(_507, _370, _431));
          _745 = float(select(_507, _371, _432));
          _746 = float(select(_507, _372, _433));
          _747 = _728;
          _748 = (lerp(_702, 1.0f, _701));  // [sem: blended]
          _749 = (lerp(_703, 1.0f, _701));  // [sem: blended]
          _750 = (lerp(_704, 1.0f, _701));  // [sem: blended]
          _751 = _669;
          _752 = _668;
          __defer_624_743 = true;
        }
        if (__defer_624_743) {
          if (_625 == 55) {
            _755 = _752;
            _756 = 55;
            _757 = _751;
            _758 = _748;
            _759 = _749;
            _760 = _750;
            _761 = _747;
            _762 = _744;
            _763 = _745;
            _764 = _746;
            __defer_624_754 = true;
          } else {
            _770 = _752;
            _771 = _625;
            _772 = _751;
            _773 = _748;
            _774 = _749;
            _775 = _750;
            _776 = _747;
            _777 = _744;
            _778 = _745;
            _779 = _746;
            _780 = 1.0h;
          }
        }
        if (__defer_624_754) {
          _770 = _755;
          _771 = _756;
          _772 = _757;
          _773 = _758;
          _774 = _759;
          _775 = _760;
          _776 = _761;
          _777 = _762;
          _778 = _763;
          _779 = _764;
          _780 = (half)(saturate((half)(((half)(((half)(_459 + _458)) + _460)) * 1.2001953h)));
        }
        _786 = ((half)(0.7001953h / (half)(min((half)(max((half)(max((half)(max(_458, _459)), _460)), 0.010002136h)), 0.7001953h)))) * _780;
        _799 = float(((half)(((half)(((half)(_786 * _458)) + -0.040008545h)) * _772)) + 0.040008545h);
        _800 = float(((half)(((half)(((half)(_786 * _459)) + -0.040008545h)) * _772)) + 0.040008545h);
        _801 = float(((half)(((half)(((half)(_786 * _460)) + -0.040008545h)) * _772)) + 0.040008545h);
        _802 = float(_431);
        _803 = float(_432);
        _804 = float(_433);
        if (_580) {
          _813 = float(saturate((half)((half)(rsqrt((half)(dot(half3(_370, _371, _372), half3(_370, _371, _372))))) * _371)));
          _814 = _813 * _813;
          _815 = _814 * _814;
          _816 = _815 * _815;
          _819 = (_816 * _816) * (_587 * select(or((_93 == 29), or(_503, _505)), 0.0f, 1.0f));
          _824 = _802 - (_819 * _802);
          _825 = (_819 * (1.0f - _803)) + _803;
          _826 = _804 - (_819 * _804);
          _828 = rsqrt(dot(float3(_824, _825, _826), float3(_824, _825, _826)));  // [sem: invLength]
          _833 = (_824 * _828);
          _834 = (_825 * _828);
          _835 = (_826 * _828);
        } else {
          _833 = _802;
          _834 = _803;
          _835 = _804;
        }
        _836 = float(_461);
        _837 = _836 * _836;
        _838 = _837 * _837;
        _840 = float(_461 * 0.60009766h);
        _841 = _840 * _840;
        _842 = _841 * _841;
        _844 = __3__36__0__0__g_manyLightsHitData.Load(int3(_67, _69, 0));  // [sem: _3__36__0__0__g_manyLightsHitData_load]
        _854 = select((((int)(_844.x) | (int)(_844.y)) != 0), (((uint)((uint)(_844.x)) >> 16) & 32767), 32767);
        _857 = __3__37__0__0__g_manyLightsDataBuffer[_854]._position.x;
        _858 = __3__37__0__0__g_manyLightsDataBuffer[_854]._position.y;
        _859 = __3__37__0__0__g_manyLightsDataBuffer[_854]._position.z;
        _861 = __3__37__0__0__g_manyLightsDataBuffer[_854]._color.x;
        _862 = __3__37__0__0__g_manyLightsDataBuffer[_854]._color.y;
        _863 = __3__37__0__0__g_manyLightsDataBuffer[_854]._color.z;
        // RenoDX: >>> [Patch: LocalLightHueCorrection] [Version: 1.16.00]
        // Description: Corrects the resolved local-light RGB toward the configured warm-fire hue and saturation before
        //              the color reaches its alpha, geometry, or scene-composite consumers. Only the already-resolved
        //              X/Y/Z color channels are rewritten; the W channel and resource index remain untouched.
        //              The explicit neutral-settings gate performs no helper call or RGB write when hue is 0 and
        //              saturation is 1, so the disabled path is the exact successor-A dataflow.
        if (LOCAL_LIGHT_HUE_CORRECTION > 0.0f || abs(LOCAL_LIGHT_SATURATION - 1.0f) > 1e-6f) {
          float3 _rndx_local_light_corrected = ApplyLocalLightHueCorrection(
              float3(_861, _862, _863),
              LOCAL_LIGHT_HUE_CORRECTION,
              LOCAL_LIGHT_SATURATION);
          _861 = _rndx_local_light_corrected.x;
          _862 = _rndx_local_light_corrected.y;
          _863 = _rndx_local_light_corrected.z;
        }
        // RenoDX: <<< [Patch: LocalLightHueCorrection]
        _864 = __3__37__0__0__g_manyLightsDataBuffer[_854]._color.w;
        _866 = __3__37__0__0__g_manyLightsDataBuffer[_854]._up.x;
        _867 = __3__37__0__0__g_manyLightsDataBuffer[_854]._up.y;
        _869 = __3__37__0__0__g_manyLightsDataBuffer[_854]._look.x;
        _870 = __3__37__0__0__g_manyLightsDataBuffer[_854]._look.y;
        _872 = (float)((bool)((((float)((uint)((uint)(_844.x & 65535)))) * 0.01560998f) >= 1000.0f));  // [sem: _3__36__0__0__g_manyLightsHitData_load_derived]
        _873 = _857 - _144;
        _874 = _858 - _145;
        _875 = _859 - _146;
        _881 = sqrt(((_873 * _873) + (_874 * _874)) + (_875 * _875));
        _882 = 1.0f / _881;
        _883 = _882 * _873;
        _884 = _882 * _874;
        _885 = _882 * _875;
        _890 = f16tof32(((uint)(_866 & 65535)));
        _891 = f16tof32(((uint)((uint)((uint)(_866)) >> 16)));
        _892 = f16tof32(((uint)(_867 & 65535)));
        _893 = f16tof32(((uint)((uint)((uint)(_867)) >> 16)));
        _895 = rsqrt(dot(float3(_890, _891, _892), float3(_890, _891, _892)));  // [sem: invLength]
        _899 = f16tof32(((uint)(_869 & 65535)));
        _900 = f16tof32(((uint)((uint)((uint)(_869)) >> 16)));
        _901 = f16tof32(((uint)(_870 & 65535)));
        _903 = rsqrt(dot(float3(_899, _900, _901), float3(_899, _900, _901)));  // [sem: invLength]
        _904 = _903 * _899;
        _905 = _903 * _900;
        _906 = _903 * _901;
        if (!(!(_893 >= 0.0f))) {
          _916 = mad(_885, (_895 * _892), mad(_884, (_895 * _891), ((_883 * _890) * _895)));
          _919 = mad(_885, _906, mad(_884, _905, (_904 * _883)));
          _927 = atan((-0.0f - _919) / (-0.0f - _916));
          _930 = (_916 > -0.0f);
          _931 = (_916 == -0.0f);
          _932 = (_919 <= -0.0f);
          _933 = (_919 > -0.0f);
          // [sem: _3__36__0__0__g_lightProfile_sampleLod]
          _950 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_883, _884, _885), float3(_904, _905, _906))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_870)) >> 16)))) * saturate(abs(select(and(_931, _932), 0.5f, select(and(_931, _933), -0.5f, (select(and(_930, _933), (_927 + -3.1415927f), select(and(_930, _932), (_927 + 3.1415927f), _927)) * 0.31830987f)))))) + _893)), 0.0f);
          _956 = (_950.x * _861);
          _957 = (_950.x * _862);
          _958 = (_950.x * _863);
        } else {
          _956 = _861;
          _957 = _862;
          _958 = _863;
        }
        _960 = _exposure2.x;
        _963 = _cavityParams.w;
        _976 = min(min(512.0f, ((_963 * 192.0f) + 128.0f)), ((((min(0.6f, ((_963 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_960 * 8.0f))) * dot(float3(_861, _862, _863), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        _977 = abs(_864);
        _980 = max((_977 * _977), (_881 * _881));
        _982 = _976 * _976;
        _987 = saturate(1.0f - ((_980 * _980) / (_982 * _982)));  // [sem: expr_sat]
        _993 = select((_864 > 99999.0f), 0.0f, _977);
        _994 = _153 * _144;
        _995 = _153 * _145;
        _996 = _153 * _146;
        _997 = _883 * _881;
        _998 = _884 * _881;
        _999 = _885 * _881;
        _1000 = -0.0f - _994;
        _1001 = -0.0f - _995;
        _1002 = -0.0f - _996;
        _1003 = dot(float3(_1000, _1001, _1002), float3(_833, _834, _835));
        _1004 = _1003 * 2.0f;
        _1008 = _1000 - (_1004 * _833);
        _1009 = _1001 - (_1004 * _834);
        _1010 = _1002 - (_1004 * _835);
        _1011 = dot(float3(_997, _998, _999), float3(_1008, _1009, _1010));
        _1015 = (_1008 * _1011) - _997;
        _1016 = (_1009 * _1011) - _998;
        _1017 = (_1010 * _1011) - _999;
        _1025 = saturate(_993 / sqrt(((_1015 * _1015) + (_1016 * _1016)) + (_1017 * _1017)));  // [sem: expr_sat]
        _1029 = (_1015 * _1025) + _997;
        _1030 = (_1016 * _1025) + _998;
        _1031 = (_1017 * _1025) + _999;
        _1033 = rsqrt(dot(float3(_1029, _1030, _1031), float3(_1029, _1030, _1031)));  // [sem: invLength]
        _1034 = _1029 * _1033;
        _1035 = _1030 * _1033;
        _1036 = _1031 * _1033;
        _1037 = _1034 - _994;
        _1038 = _1035 - _995;
        _1039 = _1036 - _996;
        _1041 = rsqrt(dot(float3(_1037, _1038, _1039), float3(_1037, _1038, _1039)));  // [sem: invLength]
        _1042 = _1037 * _1041;
        _1043 = _1038 * _1041;
        _1044 = _1039 * _1041;
        _1045 = dot(float3(_777, _778, _779), float3(_1034, _1035, _1036));
        _1046 = dot(float3(_833, _834, _835), float3(_1034, _1035, _1036));
        _1048 = saturate(dot(float3(_833, _834, _835), float3(_1000, _1001, _1002)));  // [sem: expr_sat]
        _1050 = saturate(dot(float3(_833, _834, _835), float3(_1042, _1043, _1044)));  // [sem: expr_sat]
        _1051 = dot(float3(_1000, _1001, _1002), float3(_1042, _1043, _1044));
        _1052 = _771 & -2;
        _1055 = or((_771 == 52), (_1052 == 66));
        if (_1055) {
          _1057 = float(_458);
          _1058 = float(_459);
          _1059 = float(_460);
          _1061 = dot(float3(_576, _577, _578), float3(_1034, _1035, _1036));
          _1062 = dot(float3(_576, _577, _578), float3(_1000, _1001, _1002));
          _1068 = cos(abs(asin(_1062) - asin(_1061)) * 0.5f);
          _1072 = _1034 - (_1061 * _576);
          _1073 = _1035 - (_1061 * _577);
          _1074 = _1036 - (_1061 * _578);
          _1078 = _1000 - (_1062 * _576);
          _1079 = _1001 - (_1062 * _577);
          _1080 = _1002 - (_1062 * _578);
          // [sem: invLength]
          _1087 = rsqrt((dot(float3(_1078, _1079, _1080), float3(_1078, _1079, _1080)) * dot(float3(_1072, _1073, _1074), float3(_1072, _1073, _1074))) + 0.0001f) * dot(float3(_1072, _1073, _1074), float3(_1078, _1079, _1080));
          _1091 = sqrt(saturate((_1087 * 0.5f) + 0.5f));
          _1096 = _debugNormal.x;
          _1098 = _debugNormal.y;
          _1101 = _globalLightParams.y;
          _1106 = _variableRateShadingParams.z;
          _1108 = saturate(_1106 * _837);  // [sem: expr_sat]
          _1109 = _variableRateShadingParams.w;
          _1111 = saturate(_1109 * _837);  // [sem: expr_sat]
          _1112 = _836 * 0.4f;
          _1113 = log2(_1057);
          _1114 = log2(_1058);
          _1115 = log2(_1059);
          _1119 = _1062 + _1061;
          _1120 = _1119 - (_1096 * _776);
          _1121 = _1091 * 1.4142135f;
          _1122 = saturate(asfloat(_1101) * _837) * _1121;
          _1124 = (_1120 * _1120) * -0.5f;
          _1130 = exp2((_1124 / (_1122 * _1122)) * 1.442695f) / (_1122 * 2.5066283f);
          _1136 = 1.0f - sqrt(saturate((dot(float3(_1000, _1001, _1002), float3(_1034, _1035, _1036)) * 0.5f) + 0.5f));
          _1137 = _1136 * _1136;
          _1143 = (_1091 * 0.25f) * (((_1137 * _1137) * (_1136 * 0.9534794f)) + 0.046520565f);
          if (_771 == 66) {
            _1146 = (_1112 * _1112) * _1121;
            _1158 = (((exp2((_1124 / (_1146 * _1146)) * 1.442695f) / (_1146 * 2.5066283f)) + _1130) * _1143);
          } else {
            _1158 = (_1143 * _1130);
          }
          _1162 = _1119 - _776;
          _1171 = 1.0f / ((1.19f / _1068) + (_1068 * 0.36f));
          _1176 = ((_1171 * (0.6f - (_1087 * 0.8f))) + 1.0f) * _1091;
          _1182 = 1.0f - (sqrt(saturate(1.0f - (_1176 * _1176))) * _1068);
          _1183 = _1182 * _1182;
          _1187 = 0.9534794f - ((_1183 * _1183) * (_1182 * 0.9534794f));
          _1188 = _1171 * _1176;
          _1193 = (sqrt(1.0f - (_1188 * _1188)) * 0.5f) / _1068;
          _1205 = ((_1187 * _1187) * (exp2((((_1162 * _1162) * -0.5f) / (_1108 * _1108)) * 1.442695f) / (_1108 * 2.5066283f))) * exp2(-5.741926f - (_1087 * 5.265837f));
          _1209 = _1119 - (_1098 * _776);
          _1219 = 1.0f - (_1068 * 0.5f);
          _1220 = _1219 * _1219;
          _1224 = (_1220 * _1220) * (0.9534794f - (_1068 * 0.4767397f));
          _1226 = 0.9534794f - _1224;
          _1227 = 0.8f / _1068;
          _1243 = (((_1226 * _1226) * (_1224 + 0.046520565f)) * (exp2((((_1209 * _1209) * -0.5f) / (_1111 * _1111)) * 1.442695f) / (_1111 * 2.5066283f))) * exp2((_1087 * 24.525816f) + -24.208424f);
          _1250 = saturate(_1046);  // [sem: _1046_sat]
          _1263 = -0.0f - _1250;
          _1274 = saturate((_1046 + 1.0f) * 0.25f);  // [sem: expr_sat]
          _1279 = max(0.001f, dot(float3(_1057, _1058, _1059), float3(0.3f, 0.59f, 0.11f)));
          _1280 = 1.0f - _872;
          _1296 = ((((1.0f - abs(_1046)) - _1274) * 0.33f) + _1274) * 0.039788734f;
          _1635 = (((exp2(log2(_1057 / _1279) * _1280) * _1296) * sqrt(_1057)) - min(0.0f, (((_1243 * exp2(log2(exp2(_1113)) * _1227)) + (_1205 * exp2(_1193 * _1113))) * _1263)));
          _1636 = (((exp2(log2(_1058 / _1279) * _1280) * _1296) * sqrt(_1058)) - min(0.0f, (((_1243 * exp2(log2(exp2(_1114)) * _1227)) + (_1205 * exp2(_1193 * _1114))) * _1263)));
          _1637 = (((exp2(log2(_1059 / _1279) * _1280) * _1296) * sqrt(_1059)) - min(0.0f, (((_1243 * exp2(log2(exp2(_1115)) * _1227)) + (_1205 * exp2(_1193 * _1115))) * _1263)));
          _1638 = (min(0.0f, (-0.0f - ((_1158 * _773) * _1250))) * -0.31830987f);
          _1639 = (min(0.0f, (-0.0f - ((_1158 * _774) * _1250))) * -0.31830987f);
          _1640 = (min(0.0f, (-0.0f - ((_1158 * _775) * _1250))) * -0.31830987f);
          _1641 = 0.0f;
        } else {
          if (or((_771 == 33), (_771 == 53))) {
            _1311 = float(_458);
            _1312 = float(_459);
            _1313 = float(_460);
            _1315 = _effectiveMetallicForVelvet;
            _1329 = max(dot(float3(_1311, _1312, _1313), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
            _1333 = sqrt(_1311) - _1329;
            _1334 = sqrt(_1312) - _1329;
            _1335 = sqrt(_1313) - _1329;
            _1342 = saturate(1.0f - (pow(_1048, 4.0f)));  // [sem: expr_sat]
            _1355 = (((_1334 * _626) + _1329) + ((_1334 * (_628 - _626)) * _1342)) * _627;
            _1358 = saturate(1.0f - saturate(_1051));  // [sem: expr_sat]
            _1359 = _1358 * _1358;
            _1361 = (_1359 * _1359) * _1358;
            _1364 = _1361 * saturate(_1355 * 50.0f);
            _1365 = 1.0f - _1361;
            _1366 = _1365 * _627;
            _1370 = (_1366 * (((_1333 * _626) + _1329) + (_1342 * (_1333 * (_628 - _626))))) + _1364;
            _1371 = (_1365 * _1355) + _1364;
            _1372 = (_1366 * (((_1335 * _626) + _1329) + ((_1335 * (_628 - _626)) * _1342))) + _1364;
            _1373 = min(_1050, 0.9999f);
            _1374 = _1373 * _1373;
            _1375 = 1.0f - _1374;
            _1387 = (((exp2(((-0.0f - _1374) / (_1375 * _838)) * 1.442695f) * 4.0f) / (_1375 * _1375)) + 1.0f) / ((_838 * 12.566371f) + 3.1415927f);
            _1391 = ((_1048 + _1046) - (_1048 * _1046)) * 4.0f;
            _1395 = (_1370 * _1387) / _1391;
            _1396 = (_1371 * _1387) / _1391;
            _1397 = (_1372 * _1387) / _1391;
            _1398 = 1.0f - _837;
            _1410 = (((_1050 * _838) - _1050) * _1050) + 1.0f;
            _1414 = (_838 / ((_1410 * _1410) * 3.1415927f)) * (0.5f / ((((_1048 * _1398) + _837) * _1045) + (_1048 * ((_1045 * _1398) + _837))));
            _1430 = saturate(_1046);  // [sem: _1046_sat]
            _1635 = 0.0f;
            _1636 = 0.0f;
            _1637 = 0.0f;
            _1638 = ((((max((_1414 * _1370), 0.0f) - _1395) * _626) + _1395) * _1430);
            _1639 = ((((max((_1414 * _1371), 0.0f) - _1396) * _626) + _1396) * _1430);
            _1640 = ((((max((_1414 * _1372), 0.0f) - _1397) * _626) + _1397) * _1430);
            // RenoDX: >>> [Patch: MaterialDiffuseBRDF] [Version: 1.16.00]
            // Description: This is the cloth/velvet branch of the punctual-light shading. Its diffuse term is a plain
            //              Lambert lobe (NdotL / pi) scaled by a metallic-derived velvet weight, so rough fabric lit by
            //              a local light loses the retro-reflection a microfacet diffuse model would give it. This block
            //              optionally substitutes a physically based diffuse scalar (EON at mode 2, Hammon at mode 1)
            //              while keeping the velvet weight as a separate multiplier. Mode 0 is the default and reproduces
            //              the native expression exactly.
            //              The roughness argument is the linear roughness the native GGX lobe uses (the clamped
            //              G-buffer roughness channel), NOT any component of the shading normal. Passing a normal
            //              component here makes the diffuse response vary with surface orientation instead of with
            //              material roughness, which reads as blocky mismatches between neighbouring lighting tiles.
            float _rndx_velvet_mod = (((saturate(1.0f - _1315) + -1.0f) * _628) + 1.0f);
            if (DIFFUSE_BRDF_MODE >= 2.0f) {
              float _rndx_sNdotL2 = saturate(_1045);
              float _rndx_LdotV2 = dot(float3(_1034, _1035, _1036), float3(_1000, _1001, _1002));
              _1641 = (_rndx_sNdotL2 * EON_DiffuseScalar(_rndx_sNdotL2, _1048, _rndx_LdotV2, _836)) * _rndx_velvet_mod;
            } else if (DIFFUSE_BRDF_MODE >= 1.0f) {
              float _rndx_sNdotL2 = saturate(_1045);
              _1641 = (_rndx_sNdotL2 * HammonDiffuseScalar(_rndx_sNdotL2, _1048, _1050, _1051, _836)) * _rndx_velvet_mod;
            } else {
              _1641 = ((saturate(_1045) * 0.31830987f) * (((saturate(1.0f - _1315) + -1.0f) * _628) + 1.0f));
            }
            // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
          } else {
            if (!(_1045 <= 0.0f)) {
              _1438 = saturate(1.0f - _1051);  // [sem: expr_sat]
              _1439 = _1438 * _1438;
              _1441 = (_1439 * _1439) * _1438;
              _1444 = _1441 * saturate(_800 * 50.0f);
              _1445 = 1.0f - _1441;
              _1453 = saturate(_1046);  // [sem: _1046_sat]
              _1454 = 1.0f - _837;
              _1466 = (((_1050 * _838) - _1050) * _1050) + 1.0f;
              _1470 = (_838 / ((_1466 * _1466) * 3.1415927f)) * (0.5f / ((((_1048 * _1454) + _837) * _1046) + (_1048 * ((_1046 * _1454) + _837))));
              _1481 = (max((((_1445 * _799) + _1444) * _1470), 0.0f) * _1453);
              _1482 = (max((((_1445 * _800) + _1444) * _1470), 0.0f) * _1453);
              _1483 = (max((((_1445 * _801) + _1444) * _1470), 0.0f) * _1453);
              // RenoDX: >>> [Patch: MaterialDiffuseBRDF] [Version: 1.16.00]
              // Description: The native punctual-light diffuse term is a plain Lambert lobe (NdotL / pi), which loses the
              //              retro-reflection and rough-surface energy that microfacet diffuse models reproduce, so rough
              //              dielectrics lit by local lights look flat. This block optionally substitutes a physically
              //              based diffuse scalar (EON at mode 2, Hammon at mode 1) evaluated from the same NdotL, NdotV,
              //              LdotV/VdotH geometry the native lobe uses. Mode 0 is the default and keeps the exact native
              //              Lambert expression.
              //              The roughness argument is the linear roughness the native GGX lobe uses (the clamped
              //              G-buffer roughness channel), NOT any component of the shading normal. Passing a normal
              //              component here makes the diffuse response vary with surface orientation instead of with
              //              material roughness, which reads as blocky mismatches between neighbouring lighting tiles.
              if (DIFFUSE_BRDF_MODE >= 2.0f) {
                float _rndx_sNdotL = saturate(_1045);
                float _rndx_LdotV = dot(float3(_1034, _1035, _1036), float3(_1000, _1001, _1002));
                _1484 = _rndx_sNdotL * EON_DiffuseScalar(_rndx_sNdotL, _1048, _rndx_LdotV, _836);
              } else if (DIFFUSE_BRDF_MODE >= 1.0f) {
                float _rndx_sNdotL = saturate(_1045);
                _1484 = _rndx_sNdotL * HammonDiffuseScalar(_rndx_sNdotL, _1048, _1050, _1051, _836);
              } else {
                _1484 = (_1045 * 0.31830987f);
              }
              // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
            } else {
              _1481 = 0.0f;
              _1482 = 0.0f;
              _1483 = 0.0f;
              _1484 = 0.0f;
            }
            if (_508) {
              if (!(_771 == 65)) {
                _1492 = saturate(1.0f - _1051);  // [sem: expr_sat]
                _1493 = _1492 * _1492;
                _1495 = (_1493 * _1493) * _1492;
                _1498 = _1495 * saturate(_800 * 50.0f);
                _1499 = 1.0f - _1495;
                _1507 = 1.0f - _841;
                _1519 = (((_1050 * _842) - _1050) * _1050) + 1.0f;
                _1523 = (_842 / ((_1519 * _1519) * 3.1415927f)) * (0.5f / ((((_1048 * _1507) + _841) * _1046) + (_1048 * ((_1046 * _1507) + _841))));
                _1530 = saturate(_1046) * 0.39990234f;
                _1635 = 0.0f;
                _1636 = 0.0f;
                _1637 = 0.0f;
                _1638 = ((max((((_1499 * _799) + _1498) * _1523), 0.0f) * _1530) + (_1481 * 0.60009766f));
                _1639 = ((max((((_1499 * _800) + _1498) * _1523), 0.0f) * _1530) + (_1482 * 0.60009766f));
                _1640 = ((max((((_1499 * _801) + _1498) * _1523), 0.0f) * _1530) + (_1483 * 0.60009766f));
                _1641 = _1484;
              } else {
                _1635 = 0.0f;
                _1636 = 0.0f;
                _1637 = 0.0f;
                _1638 = _1481;
                _1639 = _1482;
                _1640 = _1483;
                _1641 = _1484;
              }
            } else {
              if (or((_771 == 37), (_771 == 54))) {
                _1542 = -0.0f - _1008;
                _1543 = -0.0f - _1009;
                _1544 = -0.0f - _1010;
                _1546 = dot(float3(_1542, _1543, _1544), float3(_833, _834, _835)) * 2.0f;
                _1550 = _1542 - (_1546 * _833);
                _1551 = _1543 - (_1546 * _834);
                _1552 = _1544 - (_1546 * _835);
                _1553 = dot(float3(_997, _998, _999), float3(_1550, _1551, _1552));
                _1557 = (_1550 * _1553) - _997;
                _1558 = (_1551 * _1553) - _998;
                _1559 = (_1552 * _1553) - _999;
                _1567 = saturate(_993 / sqrt(((_1557 * _1557) + (_1558 * _1558)) + (_1559 * _1559)));  // [sem: expr_sat]
                _1571 = (_1557 * _1567) + _997;
                _1572 = (_1558 * _1567) + _998;
                _1573 = (_1559 * _1567) + _999;
                _1575 = rsqrt(dot(float3(_1571, _1572, _1573), float3(_1571, _1572, _1573)));  // [sem: invLength]
                _1576 = _1571 * _1575;
                _1577 = _1572 * _1575;
                _1578 = _1573 * _1575;
                _1579 = _1576 - _1008;
                _1580 = _1577 - _1009;
                _1581 = _1578 - _1010;
                _1583 = rsqrt(dot(float3(_1579, _1580, _1581), float3(_1579, _1580, _1581)));  // [sem: invLength]
                _1587 = dot(float3(_833, _834, _835), float3(_1576, _1577, _1578));
                _1589 = saturate(dot(float3(_833, _834, _835), float3(_1542, _1543, _1544)));  // [sem: expr_sat]
                // [sem: expr_sat]
                _1591 = saturate(dot(float3(_833, _834, _835), float3((_1579 * _1583), (_1580 * _1583), (_1581 * _1583))));
                _1592 = saturate(_1587);  // [sem: _1587_sat]
                _1606 = 1.0f - ((_1591 * _1591) * 0.9f);
                _1609 = (0.03183099f / (_1606 * _1606)) * (0.5f / ((((_1589 * 0.9f) + 0.1f) * _1587) + (_1589 * ((_1587 * 0.9f) + 0.1f))));
                _1635 = 0.0f;
                _1636 = 0.0f;
                _1637 = 0.0f;
                _1638 = (((float(half(max((_1609 * float(_458)), 0.0f) * _1592)) - _1481) * 0.875f) + _1481);
                _1639 = (((float(half(max((_1609 * float(_459)), 0.0f) * _1592)) - _1482) * 0.875f) + _1482);
                _1640 = (((float(half(max((_1609 * float(_460)), 0.0f) * _1592)) - _1483) * 0.875f) + _1483);
                _1641 = _1484;
              } else {
                _1635 = 0.0f;
                _1636 = 0.0f;
                _1637 = 0.0f;
                _1638 = _1481;
                _1639 = _1482;
                _1640 = _1483;
                _1641 = _1484;
              }
            }
          }
        }
        // RenoDX: >>> [Patch: MaterialDiffraction] [Version: 1.16.00]
        // Description: Smooth conductive and coated surfaces show a wavelength-dependent colour shift and fine
        //              speckle when lit by a small bright source; the native specular lobe is achromatic and cannot
        //              produce it. This block multiplies the accumulated local-light specular RGB by a per-channel
        //              diffraction tint derived from the half-vector geometry, the surface normal, the specular F0
        //              and screen position, weighted by the material gate so only materials flagged for it are
        //              affected. The multiplier is lerp(1, shift, DIFFRACTION * gate), so at strength 0 the specular
        //              is left exactly as native.
        //              The third argument is the material roughness - the G-buffer roughness channel that feeds this
        //              shader's own alpha/alpha-squared chain - NOT any component of the shading normal. Passing a
        //              normal component there makes the diffraction blend vary with surface orientation instead of
        //              with material roughness, the same defect the MaterialDiffuseBRDF blocks in this file warn about.
        if (DIFFRACTION > 0.0f && float(_772) > 0.0f) {
          float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
              _1050, _1048, _836,
              float2(_102, _103), (_nearFarProj.x / _96),
              float3(_1042, _1043, _1044),
              float3(_833, _834, _835),
              float3(_799, _800, _801));
          float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * float(_772));
          _1638 *= _rndx_dMod.x;
          _1639 *= _rndx_dMod.y;
          _1640 *= _rndx_dMod.z;
        }
        // RenoDX: <<< [Patch: MaterialDiffraction]
        // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
        // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
        //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
        //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
        //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
        if (SMOOTH_TERMINATOR > 0.0f) {
          float _rndx_st = CallistoSmoothTerminator(_1045, _1051, _1050, SMOOTH_TERMINATOR, 0.5f);
          _1641 *= _rndx_st;
          _1638 *= _rndx_st;
          _1639 *= _rndx_st;
          _1640 *= _rndx_st;
        }
        // RenoDX: <<< [Patch: MaterialSmoothTerminator]
        _1643 = saturate((_987 * _987) * (1.0f / _980)) * (_872 * asfloat(_844.y));  // [sem: expr_sat]
        _1644 = _1643 * _956;
        _1645 = _1643 * _957;
        _1646 = _1643 * _958;
        if (_1055) {
          _1657 = ((half)(_539 * 2.0h)) + -1.0h;
          _1658 = ((half)(_540 * 2.0h)) + -1.0h;
          _1659 = ((half)(_541 * 2.0h)) + -1.0h;
          _1661 = rsqrt((half)(dot(half3(_1657, _1658, _1659), half3(_1657, _1658, _1659))));  // [sem: invLength]
          _1669 = 0.0h;
          _1670 = float(_1661 * _1657);
          _1671 = float(_1661 * _1658);
          _1672 = float(_1661 * _1659);
        } else {
          _1669 = _772;
          _1670 = 0.0f;
          _1671 = 1.0f;
          _1672 = 0.0f;
        }
        _1673 = float(_334);
        _1674 = (_1052 == 64);
        if ((((int)(uint)(_1674)) & (((int)(uint)(_352)) ^ 1)) == 0) {
          _1692 = saturate(exp2((_1673 * _1673) * (_97 * -0.00577078f)));  // [sem: expr_sat]
        } else {
          _1682 = _cavityParams.z;
          _1692 = select((_1682 > 0.0f), select(_352, 0.0f, _543), 1.0f);  // [sem: expr_sat]
        }
        _1693 = _cavityParams.x;
        _1695 = select((_1693 == 0.0f), 1.0f, _1692);
        _1696 = float(_1669);
        _1697 = float(_458);
        _1698 = float(_459);
        _1699 = float(_460);
        _1700 = saturate(_1003);  // [sem: _1003_sat]
        _1705 = 0.7f / min(max(max(max(_1697, _1698), _1699), 0.01f), 0.7f);
        _1715 = (((_1705 * _1697) + -0.04f) * _1696) + 0.04f;
        _1716 = (((_1705 * _1698) + -0.04f) * _1696) + 0.04f;
        _1717 = (((_1705 * _1699) + -0.04f) * _1696) + 0.04f;
        if (_1674) {
          _1723 = (_1715 * _1695);
          _1724 = (_1716 * _1695);
          _1725 = (_1717 * _1695);
        } else {
          _1723 = _1715;
          _1724 = _1716;
          _1725 = _1717;
        }
        _1727 = _1697 * 0.875f;
        _1728 = _1698 * 0.875f;
        _1729 = _1699 * 0.875f;
        bool __defer_1722_1840 = false;
        if (!(_771 == 37)) {
          _1731 = (_771 == 54);
          _1732 = select(_1731, _1727, _1723);
          _1733 = select(_1731, _1728, _1724);
          _1734 = select(_1731, _1729, _1725);
          if (_1055) {
            // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
            _1746 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1670, _1671, _1672), float3(_994, _995, _996)))))), (1.0f - max(0.75f, (_836 * 2.0f)))), 0.0f);
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _1752 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1700), (1.0f - _836)), 0.0f);
            _1762 = (lerp(_1746.y, _1752.y, _770)) + ((lerp(_1746.x, _1752.x, _770)) * 0.01f);  // [sem: blended]
            _1929 = _1762;
            _1930 = _1762;
            _1931 = _1762;
          } else {
            if ((uint)((int)(_771) + (int)(-97)) < (uint)2) {
              if (!(abs(_396) > 0.99f)) {
                _1770 = -0.0f - _397;
                _1772 = rsqrt(dot(float3(_1770, 0.0f, _395), float3(_1770, 0.0f, _395)));  // [sem: invLength]
                _1776 = (_1772 * _1770);
                _1777 = (_1772 * _395);
              } else {
                _1776 = 1.0f;
                _1777 = 0.0f;
              }
              _1779 = -0.0f - (_396 * _1777);
              _1782 = (_1777 * _395) - (_1776 * _397);
              _1783 = _1776 * _396;
              _1785 = rsqrt(dot(float3(_1779, _1782, _1783), float3(_1779, _1782, _1783)));  // [sem: invLength]
              _1790 = _viewPos.x;
              _1791 = _viewPos.y;
              _1792 = _viewPos.z;
              _1793 = _1790 + _144;
              _1794 = _1791 + _145;
              _1795 = _1792 + _146;
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _1800 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_1776, 0.0f, _1777), float3(_1793, _1794, _1795)), dot(float3((_1785 * _1779), (_1782 * _1785), (_1785 * _1783)), float3(_1793, _1794, _1795))), 0.0f);
              _1804 = _1800.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
              _1805 = _1800.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
              _1806 = _1800.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
              _1808 = rsqrt(dot(float3(_1804, _1805, _1806), float3(_1804, _1805, _1806)));  // [sem: invLength]
              _1812 = (_1804 * _1808) + _833;
              _1813 = (_1805 * _1808) + _834;
              _1814 = (_1806 * _1808) + _835;
              _1816 = rsqrt(dot(float3(_1812, _1813, _1814), float3(_1812, _1813, _1814)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _1829 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1700), (1.0f - _836)), 0.0f);
              _1836 = _1829.y + (exp2(log2(saturate(dot(float3(_1000, _1001, _1002), float3((_1812 * _1816), (_1813 * _1816), (_1814 * _1816))))) * 32.0f) * 2.5f);
              _1929 = (_1836 + (_1829.x * _1732));
              _1930 = (_1836 + (_1829.x * _1733));
              _1931 = (_1836 + (_1829.x * _1734));
            } else {
              _1841 = _1732;
              _1842 = _1733;
              _1843 = _1734;
              __defer_1722_1840 = true;
            }
          }
        } else {
          _1841 = _1727;
          _1842 = _1728;
          _1843 = _1729;
          __defer_1722_1840 = true;
        }
        if (__defer_1722_1840) {
          bool __defer_1840_1911 = false;
          if (_1674) {
            if (_771 == 65) {
              _1912 = _1841;
              _1913 = _1842;
              _1914 = _1843;
              __defer_1840_1911 = true;
            } else {
              _1849 = min(0.99f, _1700);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _1854 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1849, saturate(1.0f - (_836 * 1.33f))), 0.0f);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _1859 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1849, saturate(1.0f - (_836 * 0.47998047f))), 0.0f);
              _1863 = (_1859.x + _1854.x) * 0.5f;
              _1865 = (_1859.y + _1854.y) * 0.5f;
              _1929 = ((_1863 * _1841) + _1865);
              _1930 = ((_1863 * _1842) + _1865);
              _1931 = ((_1863 * _1843) + _1865);
            }
          } else {
            if (or((_771 == 33), (_771 == 53))) {
              _1882 = max(dot(float3(_1697, _1698, _1699), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
              _1886 = sqrt(_1697) - _1882;
              _1887 = sqrt(_1698) - _1882;
              _1888 = sqrt(_1699) - _1882;
              _1895 = saturate(1.0f - (pow(_1700, 4.0f)));  // [sem: expr_sat]
              _1912 = ((((_1886 * _626) + _1882) + (_1895 * (_1886 * (_628 - _626)))) * _627);
              _1913 = ((((_1887 * _626) + _1882) + ((_1887 * (_628 - _626)) * _1895)) * _627);
              _1914 = ((((_1888 * _626) + _1882) + ((_1888 * (_628 - _626)) * _1895)) * _627);
            } else {
              _1912 = _1841;
              _1913 = _1842;
              _1914 = _1843;
            }
            __defer_1840_1911 = true;
          }
          if (__defer_1840_1911) {
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _1919 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1700), (1.0f - _836)), 0.0f);
            _1929 = ((_1919.x * _1912) + _1919.y);
            _1930 = ((_1919.x * _1913) + _1919.y);
            _1931 = ((_1919.x * _1914) + _1919.y);
          }
        }
        _1932 = max(0.01f, _1929);
        _1933 = max(0.01f, _1930);
        _1934 = max(0.01f, _1931);
        _1935 = (_1638 * _1644) / _1932;
        _1936 = (_1639 * _1645) / _1933;
        _1937 = (_1640 * _1646) / _1934;
        _1938 = dot(float3(_1935, _1936, _1937), float3(0.212671f, 0.71516f, 0.072169f));
        _1940 = _exposure3.w;
        _1944 = min((_1940 * 8192.0f), _1938) / max(1e-06f, _1938);
        _1945 = _1944 * _1935;
        _1946 = _1944 * _1936;
        _1947 = _1944 * _1937;
        _1949 = _glareManyLightsSpecularSize.x;
        _1950 = _glareManyLightsSpecularSize.y;
        _1951 = (float)((uint)((uint)(_1949)));
        _1952 = (float)((uint)((uint)(_1950)));
        _1957 = (int)(floor(_1951 * _102));
        _1958 = (int)(floor(_1952 * _103));
        [branch]
        if (and((_1957 != ((int)(floor(((_98 + -0.5f) * _36) * _1951)))), (_1958 != ((int)(floor(((_99 + -0.5f) * _37) * _1952)))))) {
          _1976 = select(or(_508, ((uint)(_771 & 24) > (uint)23)), 1.0f, _1695);
          _1989 = exp2(log2((_1932 * _1976) * _1945) * 1.5f);
          _1990 = exp2(log2((_1933 * _1976) * _1946) * 1.5f);
          _1991 = exp2(log2((_1934 * _1976) * _1947) * 1.5f);
          _1994 = _exposure0.y;
          _1996 = min(_1994, 20.0f) * dot(float3(_1989, _1990, _1991), float3(0.212671f, 0.71516f, 0.072169f));
          _1998 = _glareManyLightsSpecularAccumulation.w;
          _2000 = _glareManyLightsSpecularAccumulation.z;
          if (_1998 > 0.0f) {
            _2004 = saturate((_1996 - _2000) / _1998);  // [sem: expr_sat]
            _2013 = ((_2004 * _2004) * (3.0f - (_2004 * 2.0f)));
          } else {
            _2013 = select((_1996 >= _2000), 1.0f, 0.0f);
          }
          _2014 = _glareManyLightsSpecularAccumulation.y;
          _2015 = _2013 * _2014;
          if (!_508) {
            _2024 = max(0.125f, (_97 * 0.125f));
            _2028 = _glareManyLightsSpecularAccumulation.x;
            _2032 = (_2024 * min(60000.0f, (_2015 * _1989)));
            _2033 = (_2024 * min(60000.0f, (_2015 * _1990)));
            _2034 = (_2024 * min(60000.0f, (_2015 * _1991)));
            _2035 = saturate(_2028 * 3.0f);  // [sem: expr_sat]
          } else {
            _2032 = 0.0f;
            _2033 = 0.0f;
            _2034 = 0.0f;
            _2035 = 1.0f;  // [sem: expr_sat]
          }
          bool __defer_2031_2068 = false;
          if ((_85 & 128) == 0) {
            if ((uint)_93 > (uint)50) {
              if (or((_93 == 98), or(((_85 & 125) == 105), ((uint)_93 < (uint)68)))) {
                __defer_2031_2068 = true;
              } else {
                _2083 = 1.0f;  // [sem: expr_sat]
              }
            } else {
              if (_463) {
                if ((uint)_93 < (uint)20) {
                  if (!(_464 == 14)) {
                    __defer_2031_2068 = true;
                  } else {
                    _2083 = 1.0f;  // [sem: expr_sat]
                  }
                } else {
                  if ((_85 & 125) == 105) {
                    __defer_2031_2068 = true;
                  } else {
                    _2083 = 1.0f;  // [sem: expr_sat]
                  }
                }
              } else {
                _2083 = 1.0f;  // [sem: expr_sat]
              }
            }
          } else {
            __defer_2031_2068 = true;
          }
          if (__defer_2031_2068) {
            _2070 = __3__36__0__0__g_velocity.Load(int3(_67, _69, 0));  // [sem: _3__36__0__0__g_velocity_load]
            _2073 = _2070.x * _1951;
            _2074 = _2070.y * _1952;
            _2083 = saturate(1.0f - (sqrt((_2073 * _2073) + (_2074 * _2074)) * 2.0f));  // [sem: expr_sat]
          }
          if (!(abs(_97 - (_95 / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthStencilPrev.Load(int3(_67, _69, 0)))).x) & 16777215)))) * 5.960465e-08f)))) > max(0.125f, (_97 * 0.05f)))) {
            _2087 = __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_1957, _1958)].x;
            _2088 = __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_1957, _1958)].y;
            _2089 = __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_1957, _1958)].z;
            _2094 = (_2087 * _2083);
            _2095 = (_2088 * _2083);
            _2096 = (_2089 * _2083);
          } else {
            _2094 = 0.0f;
            _2095 = 0.0f;
            _2096 = 0.0f;
          }
          _2103 = ((_2032 - _2094) * _2035) + _2094;
          _2104 = ((_2033 - _2095) * _2035) + _2095;
          _2105 = ((_2034 - _2096) * _2035) + _2096;
          _2118 = exp2(floor(log2(max(_2103, 1e-06f))) + -6.0f);
          _2119 = exp2(floor(log2(max(_2104, 1e-06f))) + -6.0f);
          _2120 = exp2(floor(log2(max(_2105, 1e-06f))) + -5.0f);
          _2148 = (_2035 >= 1.0f);
          __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_1957, _1958)] = float3(select(_2148, _2032, min((floor((_2103 / _2118) + (((float)((uint)((uint)(((int)((uint)((uint)(_299)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f)) * _2118), 60000.0f)), select(_2148, _2033, min((floor((_2104 / _2119) + (((float)((uint)((uint)(((int)((uint)((uint)(_299)) * (uint)(-1964877855))) & 16777215)))) * 5.9604645e-08f)) * _2119), 60000.0f)), select(_2148, _2034, min((floor((_2105 / _2120) + (((float)((uint)((uint)(((int)((uint)((uint)(_299)) * (uint)(-856141137))) & 16777215)))) * 5.9604645e-08f)) * _2120), 60000.0f)));
        }
        _2155 = _exposure4.x;
        _2165 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - _1945))));
        _2166 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - _1946))));
        _2167 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - _1947))));
        _2183 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - ((_1644 * (_1641 + _1635)) * _2155)))));
        _2184 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - ((_1645 * (_1641 + _1636)) * _2155)))));
        _2185 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - ((_1646 * (_1641 + _1637)) * _2155)))));
        _2186 = dot(float3(_2183, _2184, _2185), float3(0.212671f, 0.71516f, 0.072169f));
        __3__38__0__1__g_sceneDiffuseUAV[int2(_67, _69)] = float4(_2183, _2184, _2185, 0.0f);
        [branch]
        if (or(or(or((_2165 > 0.0f), (_2166 > 0.0f)), (_2167 > 0.0f)), (_2186 > 0.0f))) {
          __3__38__0__1__g_specularResultUAV[int2(_67, _69)] = float4(_2165, _2166, _2167, _2186);
        }
      }
    }
  }
}
