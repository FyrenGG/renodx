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

Texture2D<float> __3__36__0__0__g_lightProfile : register(t58, space36);

Texture2D<float4> __3__36__0__0__g_blueNoise : register(t144, space36);

Texture2D<float4> __3__36__0__0__g_character : register(t60, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t155, space36);

Texture2D<float2> __3__36__0__0__g_hairBrdfLookup : register(t156, space36);

StructuredBuffer<ManyLightsData> __3__37__0__0__g_manyLightsDataBuffer : register(t6, space37);

Texture2D<uint2> __3__36__0__0__g_manyLightsHitData : register(t193, space36);

Texture2D<uint> __3__36__0__0__g_tiledManyLightsMasks : register(t19, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t23, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t24, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t25, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t62, space36);

Texture2D<uint> __3__36__0__0__g_depthStencilPrev : register(t94, space36);

RWTexture2D<float4> __3__38__0__1__g_sceneDiffuseUAV : register(u4, space38);

RWTexture2D<float4> __3__38__0__1__g_specularResultUAV : register(u7, space38);

RWTexture2D<float3> __3__38__0__1__g_glareManyLightsSpecularUAV : register(u8, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b18, space35) {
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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b29, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__TileConstantBuffer : register(b28, space35) {
  struct {
    uint4 g_tileIndex[4096];
  } __3__35__0__0__TileConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__TileConstantBuffer_raw[4096] : packoffset(c0);
  uint4 __3__35__0__0__TileConstantBuffer_raw_uint[4096] : packoffset(c0);
};

cbuffer __3__35__0__0__MaterialParameterPresetTableConstantBuffer : register(b35, space35) {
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
  int _38;
  int _39;
  int4 _47;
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
  float _653;
  float _654;
  float _658;
  half _659;
  float _661;
  half _662;
  float _721;
  int _722;
  half _723;
  float _724;
  float _725;
  float _726;
  float _727;
  half _741;
  float _794;
  float _795;
  float _796;
  float _917;
  float _918;
  float _919;
  float _1119;
  float _1442;
  float _1443;
  float _1444;
  float _1445;
  float _1596;
  float _1597;
  float _1598;
  float _1599;
  float _1600;
  float _1601;
  float _1602;
  half _1630;
  float _1631;
  float _1632;
  float _1633;
  float _1653;
  float _1684;
  float _1685;
  float _1686;
  float _1737;
  float _1738;
  float _1802;
  float _1803;
  float _1804;
  float _1873;
  float _1874;
  float _1875;
  float _1890;
  float _1891;
  float _1892;
  float _1974;
  float _1988;
  float _1989;
  float _1990;
  float _1991;
  float _2039;
  float _2050;
  float _2051;
  float _2052;
  uint _83;
  int _85;
  float _88;
  int _93;
  float _96;
  float _97;
  float _98;
  float _99;
  float _102;
  float _103;
  float _105;
  float _107;
  float _143;
  float _144;
  float _145;
  float _146;
  float _152;
  float _153;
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
  bool _580;
  uint _610;
  int _612;
  float4 _619;
  float _629;
  bool _631;
  bool _632;
  float _637;
  float _663;
  float _678;
  float _682;
  float4 _687;
  float _694;
  float _695;
  float _696;
  float _697;
  float _704;
  float _705;
  float _706;
  half _747;
  float _760;
  float _761;
  float _762;
  float _763;
  float _764;
  float _765;
  float _774;
  float _775;
  float _776;
  float _777;
  float _780;
  float _785;
  float _786;
  float _787;
  float _789;
  float _797;
  float _798;
  float _799;
  float _801;
  float _802;
  float _803;
  uint2 _805;
  int _815;
  float _818;
  float _819;
  float _820;
  float _822;
  float _823;
  float _824;
  float _825;
  int _827;
  int _828;
  int _830;
  int _831;
  float _833;
  float _834;
  float _835;
  float _836;
  float _842;
  float _843;
  float _844;
  float _845;
  float _846;
  float _851;
  float _852;
  float _853;
  float _854;
  float _856;
  float _860;
  float _861;
  float _862;
  float _864;
  float _865;
  float _866;
  float _867;
  float _877;
  float _880;
  float _888;
  bool _891;
  bool _892;
  bool _893;
  bool _894;
  float _911;
  float _937;
  float _938;
  float _941;
  float _943;
  float _948;
  float _954;
  float _955;
  float _956;
  float _957;
  float _958;
  float _959;
  float _960;
  float _961;
  float _962;
  float _963;
  float _964;
  float _965;
  float _969;
  float _970;
  float _971;
  float _972;
  float _976;
  float _977;
  float _978;
  float _986;
  float _990;
  float _991;
  float _992;
  float _994;
  float _995;
  float _996;
  float _997;
  float _998;
  float _999;
  float _1000;
  float _1002;
  float _1003;
  float _1004;
  float _1005;
  float _1006;
  float _1007;
  float _1009;
  float _1011;
  float _1012;
  int _1013;
  bool _1016;
  float _1018;
  float _1019;
  float _1020;
  float _1022;
  float _1023;
  float _1029;
  float _1033;
  float _1034;
  float _1035;
  float _1039;
  float _1040;
  float _1041;
  float _1048;
  float _1052;
  float _1069;
  float _1072;
  float _1073;
  float _1074;
  float _1075;
  float _1076;
  float _1080;
  float _1081;
  float _1082;
  float _1083;
  float _1085;
  float _1091;
  float _1097;
  float _1098;
  float _1104;
  float _1107;
  float _1123;
  float _1132;
  float _1137;
  float _1143;
  float _1144;
  float _1148;
  float _1149;
  float _1154;
  float _1166;
  float _1170;
  float _1180;
  float _1181;
  float _1185;
  float _1187;
  float _1188;
  float _1204;
  float _1211;
  float _1224;
  float _1235;
  float _1240;
  float _1241;
  float _1257;
  float _1272;
  float _1273;
  float _1274;
  float _1290;
  float _1294;
  float _1295;
  float _1296;
  float _1303;
  float _1316;
  float _1319;
  float _1320;
  float _1322;
  float _1325;
  float _1326;
  float _1327;
  float _1331;
  float _1332;
  float _1333;
  float _1334;
  float _1335;
  float _1336;
  float _1348;
  float _1352;
  float _1356;
  float _1357;
  float _1358;
  float _1359;
  float _1371;
  float _1375;
  float _1391;
  float _1399;
  float _1400;
  float _1402;
  float _1405;
  float _1406;
  float _1414;
  float _1415;
  float _1427;
  float _1431;
  float _1453;
  float _1454;
  float _1456;
  float _1459;
  float _1460;
  float _1468;
  float _1480;
  float _1484;
  float _1491;
  float _1503;
  float _1504;
  float _1505;
  float _1507;
  float _1511;
  float _1512;
  float _1513;
  float _1514;
  float _1518;
  float _1519;
  float _1520;
  float _1528;
  float _1532;
  float _1533;
  float _1534;
  float _1536;
  float _1537;
  float _1538;
  float _1539;
  float _1540;
  float _1541;
  float _1542;
  float _1544;
  float _1548;
  float _1550;
  float _1552;
  float _1553;
  float _1567;
  float _1570;
  float _1604;
  float _1605;
  float _1606;
  float _1607;
  half _1618;
  half _1619;
  half _1620;
  half _1622;
  float _1634;
  bool _1635;
  float _1656;
  float _1657;
  float _1658;
  float _1659;
  float _1660;
  float _1661;
  float _1666;
  float _1676;
  float _1677;
  float _1678;
  float _1688;
  float _1689;
  float _1690;
  bool _1692;
  float _1693;
  float _1694;
  float _1695;
  float2 _1707;
  float2 _1713;
  float _1723;
  float _1731;
  float _1733;
  float _1740;
  float _1743;
  float _1744;
  float _1746;
  float _1754;
  float _1755;
  float _1756;
  float4 _1761;
  float _1765;
  float _1766;
  float _1767;
  float _1769;
  float _1773;
  float _1774;
  float _1775;
  float _1777;
  float2 _1790;
  float _1797;
  float _1810;
  float2 _1815;
  float2 _1820;
  float _1824;
  float _1826;
  float _1843;
  float _1847;
  float _1848;
  float _1849;
  float _1856;
  float2 _1880;
  float _1893;
  float _1894;
  float _1895;
  float _1896;
  float _1897;
  float _1898;
  float _1899;
  float _1905;
  float _1906;
  float _1907;
  float _1908;
  float _1912;
  float _1913;
  int _1918;
  int _1919;
  float _1937;
  float _1950;
  float _1951;
  float _1952;
  float _1957;
  float _1965;
  float _1977;
  float2 _2026;
  float _2029;
  float _2030;
  float _2043;
  float _2044;
  float _2045;
  float _2059;
  float _2060;
  float _2061;
  float _2074;
  float _2075;
  float _2076;
  bool _2104;
  float _2121;
  float _2122;
  float _2123;
  float _2139;
  float _2140;
  float _2141;
  float _2142;
  int _25[4];
  _38 = (int)(SV_GroupID.x) & 3;
  _39 = (uint)((uint)(_38)) >> 1;
  _47 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 5))]);
  _25[0] = _47.x;
  _25[1] = _47.y;
  _25[2] = _47.z;
  _25[3] = _47.w;
  _57 = _25[(((uint)(SV_GroupID.x) >> 3) & 3)];
  _61 = select((((int)(SV_GroupID.x) & 4) == 0), _57, ((uint)((uint)(_57)) >> 16));
  _67 = (uint)((uint)((uint)((int)((int)(_38) - (int)((int)(_39) << 1)) << 4)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_61)) << 5)) & 8160));
  _69 = (uint)((uint)((uint)((int)(_39) << 4)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_61)) >> 3) & 8160));
  [branch]
  if (!(((((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((uint)((uint)(_67)) >> 5), ((uint)((uint)(_69)) >> 5), 0)))).x) & 1) == 0)) {
    if (_lightingParams.z > 0.0f) {
      _83 = __3__36__0__0__g_depthStencil.Load(int3(_67, _69, 0));  // [sem: _3__36__0__0__g_depthStencil_load]
      _85 = (uint)((uint)(_83.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
      _88 = ((float)((uint)((uint)(_83.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
      if (!((_88 < 1e-07f) || (_88 == 1.0f))) {
        _93 = _85 & 127;
        _96 = max(1e-07f, _88);
        _97 = _nearFarProj.x / _96;
        _98 = (float)((uint)((uint)(_67)));
        _99 = (float)((uint)((uint)(_69)));
        _102 = (_98 + 0.5f) * _bufferSizeAndInvSize.z;
        _103 = (_99 + 0.5f) * _bufferSizeAndInvSize.w;
        _105 = (_102 * 2.0f) + -1.0f;
        _107 = 1.0f - (_103 * 2.0f);
        _143 = mad((_invViewProjRelative[3].z), _96, mad((_invViewProjRelative[3].y), _107, ((_invViewProjRelative[3].x) * _105))) + (_invViewProjRelative[3].w);
        _144 = (mad((_invViewProjRelative[0].z), _96, mad((_invViewProjRelative[0].y), _107, ((_invViewProjRelative[0].x) * _105))) + (_invViewProjRelative[0].w)) / _143;
        _145 = (mad((_invViewProjRelative[1].z), _96, mad((_invViewProjRelative[1].y), _107, ((_invViewProjRelative[1].x) * _105))) + (_invViewProjRelative[1].w)) / _143;
        _146 = (mad((_invViewProjRelative[2].z), _96, mad((_invViewProjRelative[2].y), _107, ((_invViewProjRelative[2].x) * _105))) + (_invViewProjRelative[2].w)) / _143;
        _152 = sqrt(((_145 * _145) + (_144 * _144)) + (_146 * _146));
        _153 = 1.0f / _152;
        _166 = (uint)((uint)((((int)((uint)((uint)((uint)(_frameNumber.x)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_frameNumber.x)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_99 * _bufferSizeAndInvSize.x) + _98));
        _174 = (uint)((uint)((((int)((uint)((uint)((uint)(_166)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_166)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_166)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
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
        if (_463) {
          _469 = select((((uint)_93 < (uint)20) || (_93 == 107)), 0.0f, _462);
          _473 = (int)(_93) + (int)(-105);
          if (!((_464 == 96) || (_93 == 98))) {
            if ((uint)_473 < (uint)2) {
              if (_350 == 1) {
                _489 = 0.0h;
              } else {
                _489 = _469;
              }
              _490 = (_93 == 40);
              if (!((uint)_473 < (uint)2)) {
                _493 = _489;
                _494 = _490;
                if (!((_464 == 26) || (_93 == 28))) {
                  _499 = _494;
                  _500 = _493;
                  _503 = _499;
                  _504 = _500;
                  _505 = (_93 == 107);
                } else {
                  _503 = _494;
                  _504 = _493;
                  _505 = true;
                }
              } else {
                _503 = _490;
                _504 = _489;
                _505 = true;
              }
            } else {
              if (_93 == 65) {
                _489 = 0.0h;
                _490 = (_93 == 40);
                if (!((uint)_473 < (uint)2)) {
                  _493 = _489;
                  _494 = _490;
                  if (!((_464 == 26) || (_93 == 28))) {
                    _499 = _494;
                    _500 = _493;
                    _503 = _499;
                    _504 = _500;
                    _505 = (_93 == 107);
                  } else {
                    _503 = _494;
                    _504 = _493;
                    _505 = true;
                  }
                } else {
                  _503 = _490;
                  _504 = _489;
                  _505 = true;
                }
              } else {
                if ((_93 == 24) || (_93 == 29)) {
                  _493 = 0.0h;
                  _494 = (_93 == 40);
                  if (!((_464 == 26) || (_93 == 28))) {
                    _499 = _494;
                    _500 = _493;
                    _503 = _499;
                    _504 = _500;
                    _505 = (_93 == 107);
                  } else {
                    _503 = _494;
                    _504 = _493;
                    _505 = true;
                  }
                } else {
                  if (_93 == 19) {
                    _499 = true;
                    _500 = _469;
                    _503 = _499;
                    _504 = _500;
                    _505 = (_93 == 107);
                  } else {
                    _489 = _469;
                    _490 = (_93 == 40);
                    if (!((uint)_473 < (uint)2)) {
                      _493 = _489;
                      _494 = _490;
                      if (!((_464 == 26) || (_93 == 28))) {
                        _499 = _494;
                        _500 = _493;
                        _503 = _499;
                        _504 = _500;
                        _505 = (_93 == 107);
                      } else {
                        _503 = _494;
                        _504 = _493;
                        _505 = true;
                      }
                    } else {
                      _503 = _490;
                      _504 = _489;
                      _505 = true;
                    }
                  }
                }
              }
            }
          } else {
            _489 = 0.0h;
            _490 = (_93 == 40);
            if (!((uint)_473 < (uint)2)) {
              _493 = _489;
              _494 = _490;
              if (!((_464 == 26) || (_93 == 28))) {
                _499 = _494;
                _500 = _493;
                _503 = _499;
                _504 = _500;
                _505 = (_93 == 107);
              } else {
                _503 = _494;
                _504 = _493;
                _505 = true;
              }
            } else {
              _503 = _490;
              _504 = _489;
              _505 = true;
            }
          }
        } else {
          _499 = false;
          _500 = _462;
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
          _512 = select((_93 == 55), 0.0f, _504);
          if (!((_93 == 54) || ((_93 == 33) || ((_93 == 53) || (_464 == 66))))) {
            _521 = _512;
            __branch_chain_502 = true;
          } else {
            __branch_chain_502 = false;
          }
        }
        if (__branch_chain_502) {
          if ((_93 == 55) || _508) {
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
        _580 = (_lightingParams.x > 0.5f);
        if (_580) {
          _587 = (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_102, _103), 0.0f))).y);
        } else {
          _587 = 0.0f;
        }
        if (!(_93 == 33)) {
          if (_93 == 54) {
            if ((((int)((uint)((half)(((half)(_541 * 255.0h)) + 0.5h)))) & 112) == 0) {
              _625 = 52;
              _626 = 0.0f;
              _627 = 0.0f;
              _628 = 0.0f;
            } else {
              _610 = (uint)((float(_541) * 255.0f) + 0.5f);
              _612 = ((uint)((uint)(_610)) >> 4) & 7;
              if (!(_612 == 0)) {
                _619 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_612) + (int)(1)))];
                _625 = _93;
                _626 = min((1.0f - _619.y), _619.x);
                _627 = (((float)((uint)((uint)(_610 & 15)))) * 0.06666667f);
                _628 = _619.x;
              } else {
                _625 = _93;
                _626 = 0.0f;
                _627 = 0.0f;
                _628 = 0.0f;
              }
            }
          } else {
            [branch]
            if (_93 == 55) {
              if ((((int)((uint)((half)(((half)(_541 * 255.0h)) + 0.5h)))) & 127) == 0) {
                _625 = 52;
                _626 = 0.0f;
                _627 = 0.0f;
                _628 = 0.0f;
              } else {
                _625 = 55;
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
          _610 = (uint)((float(_541) * 255.0f) + 0.5f);
          _612 = ((uint)((uint)(_610)) >> 4) & 7;
          if (!(_612 == 0)) {
            _619 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_612) + (int)(1)))];
            _625 = _93;
            _626 = min((1.0f - _619.y), _619.x);
            _627 = (((float)((uint)((uint)(_610 & 15)))) * 0.06666667f);
            _628 = _619.x;
          } else {
            _625 = _93;
            _626 = 0.0f;
            _627 = 0.0f;
            _628 = 0.0f;
          }
        }
        _629 = float(_538);
        _631 = ((_625 & 126) == 66);
        _632 = (_625 == 53);
        if (_632 || _631) {
          _637 = (float)((uint)((uint)(((int)((uint)((uint)(_frameNumber.x)) * (uint)(73))) & 127)));
          if (_632 || (_625 == 67)) {
            if (!(_629 > (frac(frac(dot(float2(((_637 * 32.665f) + _98), ((_637 * 11.815f) + _99)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
              if (_632) {
                _653 = 1.0f;
                _654 = 0.0f;
                _658 = _653;
                _659 = (half)(half(_654));
                _661 = _658;
                _662 = _659;
                _663 = float(_461);
                _678 = (_152 * 2.0f) + 1.0f;
                _682 = (_661 * 7.0f) + 1.0f;
                // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                _687 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_144, _145, _146), float3(((_578 * _396) - (_577 * _397)), ((_576 * _397) - (_578 * _395)), ((_577 * _395) - (_576 * _396)))) * 2.0f) / _678) * _682), (((dot(float3(_144, _145, _146), float3(_576, _577, _578)) * 0.5f) / _678) * _682)), 0.0f);
                _694 = saturate((_661 * 0.5f) + (_663 * 2.0f));  // [sem: expr_sat]
                _695 = _687.x * 2.0f;
                _696 = _687.y * 2.0f;
                _697 = _687.z * 2.0f;
                _704 = ((1.0f - _695) * _694) + _695;
                _705 = ((1.0f - _696) * _694) + _696;
                _706 = ((1.0f - _697) * _694) + _697;
                _721 = _661;
                _722 = 53;
                _723 = _662;
                _724 = _704;
                _725 = _705;
                _726 = _706;
                _727 = (((asfloat(_globalLightParams.z) * _663) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(half(((float)((uint)((uint)(_301.z & 255)))) * 0.003921569f))));
              } else {
                bool __branch_chain_656;
                if (_631) {
                  _661 = _629;
                  _662 = 0.0h;
                  __branch_chain_656 = true;
                } else {
                  _658 = _629;
                  _659 = 0.0h;
                  if (_632) {
                    _661 = _658;
                    _662 = _659;
                    __branch_chain_656 = true;
                  } else {
                    _721 = _658;
                    _722 = _625;
                    _723 = _659;
                    _724 = 0.0f;
                    _725 = 0.0f;
                    _726 = 0.0f;
                    _727 = 0.0f;
                    __branch_chain_656 = false;
                  }
                }
                if (__branch_chain_656) {
                  _663 = float(_461);
                  _678 = (_152 * 2.0f) + 1.0f;
                  _682 = (_661 * 7.0f) + 1.0f;
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _687 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_144, _145, _146), float3(((_578 * _396) - (_577 * _397)), ((_576 * _397) - (_578 * _395)), ((_577 * _395) - (_576 * _396)))) * 2.0f) / _678) * _682), (((dot(float3(_144, _145, _146), float3(_576, _577, _578)) * 0.5f) / _678) * _682)), 0.0f);
                  _694 = saturate((_661 * 0.5f) + (_663 * 2.0f));  // [sem: expr_sat]
                  _695 = _687.x * 2.0f;
                  _696 = _687.y * 2.0f;
                  _697 = _687.z * 2.0f;
                  _704 = ((1.0f - _695) * _694) + _695;
                  _705 = ((1.0f - _696) * _694) + _696;
                  _706 = ((1.0f - _697) * _694) + _697;
                  _721 = _661;
                  _722 = _625;
                  _723 = _662;
                  _724 = _704;
                  _725 = _705;
                  _726 = _706;
                  _727 = _bevelParams.y;
                }
              }
            } else {
              _721 = _629;
              _722 = 52;
              _723 = 0.0h;
              _724 = 0.0f;
              _725 = 0.0f;
              _726 = 0.0f;
              _727 = 0.0f;
            }
          } else {
            bool __branch_chain_656;
            if (_631) {
              _661 = _629;
              _662 = 0.0h;
              __branch_chain_656 = true;
            } else {
              _658 = _629;
              _659 = 0.0h;
              if (_632) {
                _661 = _658;
                _662 = _659;
                __branch_chain_656 = true;
              } else {
                _721 = _658;
                _722 = _625;
                _723 = _659;
                _724 = 0.0f;
                _725 = 0.0f;
                _726 = 0.0f;
                _727 = 0.0f;
                __branch_chain_656 = false;
              }
            }
            if (__branch_chain_656) {
              _663 = float(_461);
              _678 = (_152 * 2.0f) + 1.0f;
              _682 = (_661 * 7.0f) + 1.0f;
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _687 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_144, _145, _146), float3(((_578 * _396) - (_577 * _397)), ((_576 * _397) - (_578 * _395)), ((_577 * _395) - (_576 * _396)))) * 2.0f) / _678) * _682), (((dot(float3(_144, _145, _146), float3(_576, _577, _578)) * 0.5f) / _678) * _682)), 0.0f);
              _694 = saturate((_661 * 0.5f) + (_663 * 2.0f));  // [sem: expr_sat]
              _695 = _687.x * 2.0f;
              _696 = _687.y * 2.0f;
              _697 = _687.z * 2.0f;
              _704 = ((1.0f - _695) * _694) + _695;
              _705 = ((1.0f - _696) * _694) + _696;
              _706 = ((1.0f - _697) * _694) + _697;
              if (_632) {
                _721 = _661;
                _722 = 53;
                _723 = _662;
                _724 = _704;
                _725 = _705;
                _726 = _706;
                _727 = (((asfloat(_globalLightParams.z) * _663) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(half(((float)((uint)((uint)(_301.z & 255)))) * 0.003921569f))));
              } else {
                _721 = _661;
                _722 = _625;
                _723 = _662;
                _724 = _704;
                _725 = _705;
                _726 = _706;
                _727 = _bevelParams.y;
              }
            }
          }
        } else {
          _653 = 0.0f;
          _654 = _629;
          _658 = _653;
          _659 = (half)(half(_654));
          if (_632) {
            _661 = _658;
            _662 = _659;
            _663 = float(_461);
            _678 = (_152 * 2.0f) + 1.0f;
            _682 = (_661 * 7.0f) + 1.0f;
            // [sem: _3__36__0__0__g_blueNoise_sampleLod]
            _687 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_144, _145, _146), float3(((_578 * _396) - (_577 * _397)), ((_576 * _397) - (_578 * _395)), ((_577 * _395) - (_576 * _396)))) * 2.0f) / _678) * _682), (((dot(float3(_144, _145, _146), float3(_576, _577, _578)) * 0.5f) / _678) * _682)), 0.0f);
            _694 = saturate((_661 * 0.5f) + (_663 * 2.0f));  // [sem: expr_sat]
            _695 = _687.x * 2.0f;
            _696 = _687.y * 2.0f;
            _697 = _687.z * 2.0f;
            _704 = ((1.0f - _695) * _694) + _695;
            _705 = ((1.0f - _696) * _694) + _696;
            _706 = ((1.0f - _697) * _694) + _697;
            _721 = _661;
            _722 = 53;
            _723 = _662;
            _724 = _704;
            _725 = _705;
            _726 = _706;
            _727 = (((asfloat(_globalLightParams.z) * _663) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(half(((float)((uint)((uint)(_301.z & 255)))) * 0.003921569f))));
          } else {
            _721 = _658;
            _722 = _625;
            _723 = _659;
            _724 = 0.0f;
            _725 = 0.0f;
            _726 = 0.0f;
            _727 = 0.0f;
          }
        }
        if (_722 == 52) {
          _741 = (half)(saturate((half)(((half)(((half)(_459 + _458)) + _460)) * 1.2001953h)));
        } else {
          _741 = 1.0h;
        }
        _747 = ((half)(0.7001953h / (half)(min((half)(max((half)(max((half)(max(_458, _459)), _460)), 0.010002136h)), 0.7001953h)))) * _741;
        _760 = float(((half)(((half)(((half)(_747 * _458)) + -0.040008545h)) * _723)) + 0.040008545h);
        _761 = float(((half)(((half)(((half)(_747 * _459)) + -0.040008545h)) * _723)) + 0.040008545h);
        _762 = float(((half)(((half)(((half)(_747 * _460)) + -0.040008545h)) * _723)) + 0.040008545h);
        _763 = float(_431);
        _764 = float(_432);
        _765 = float(_433);
        if (_580) {
          _774 = float(saturate((half)((half)(rsqrt((half)(dot(half3(_370, _371, _372), half3(_370, _371, _372))))) * _371)));
          _775 = _774 * _774;
          _776 = _775 * _775;
          _777 = _776 * _776;
          _780 = (_777 * _777) * (_587 * select(((_93 == 29) || (_503 || _505)), 0.0f, 1.0f));
          _785 = _763 - (_780 * _763);
          _786 = (_780 * (1.0f - _764)) + _764;
          _787 = _765 - (_780 * _765);
          _789 = rsqrt(dot(float3(_785, _786, _787), float3(_785, _786, _787)));  // [sem: invLength]
          _794 = (_785 * _789);
          _795 = (_786 * _789);
          _796 = (_787 * _789);
        } else {
          _794 = _763;
          _795 = _764;
          _796 = _765;
        }
        _797 = float(_461);
        _798 = _797 * _797;
        _799 = _798 * _798;
        _801 = float(_461 * 0.60009766h);
        _802 = _801 * _801;
        _803 = _802 * _802;
        _805 = __3__36__0__0__g_manyLightsHitData.Load(int3(_67, _69, 0));  // [sem: _3__36__0__0__g_manyLightsHitData_load]
        _815 = select((((int)(_805.x) | (int)(_805.y)) != 0), (((uint)((uint)(_805.x)) >> 16) & 32767), 32767);
        _818 = __3__37__0__0__g_manyLightsDataBuffer[_815]._position.x;
        _819 = __3__37__0__0__g_manyLightsDataBuffer[_815]._position.y;
        _820 = __3__37__0__0__g_manyLightsDataBuffer[_815]._position.z;
        _822 = __3__37__0__0__g_manyLightsDataBuffer[_815]._color.x;
        _823 = __3__37__0__0__g_manyLightsDataBuffer[_815]._color.y;
        _824 = __3__37__0__0__g_manyLightsDataBuffer[_815]._color.z;
        // RenoDX: >>> [Patch: LocalLightHueCorrection] [Version: 1.16.00]
        // Description: Corrects the resolved local-light RGB toward the configured warm-fire hue and saturation before
        //              the color reaches its alpha, geometry, or scene-composite consumers. Only the already-resolved
        //              X/Y/Z color channels are rewritten; the W channel and resource index remain untouched.
        //              The explicit neutral-settings gate performs no helper call or RGB write when hue is 0 and
        //              saturation is 1, so the disabled path is the exact successor-A dataflow.
        if (LOCAL_LIGHT_HUE_CORRECTION > 0.0f || abs(LOCAL_LIGHT_SATURATION - 1.0f) > 1e-6f) {
          float3 _rndx_local_light_corrected = ApplyLocalLightHueCorrection(
              float3(_822, _823, _824),
              LOCAL_LIGHT_HUE_CORRECTION,
              LOCAL_LIGHT_SATURATION);
          _822 = _rndx_local_light_corrected.x;
          _823 = _rndx_local_light_corrected.y;
          _824 = _rndx_local_light_corrected.z;
        }
        // RenoDX: <<< [Patch: LocalLightHueCorrection]
        _825 = __3__37__0__0__g_manyLightsDataBuffer[_815]._color.w;
        _827 = __3__37__0__0__g_manyLightsDataBuffer[_815]._up.x;
        _828 = __3__37__0__0__g_manyLightsDataBuffer[_815]._up.y;
        _830 = __3__37__0__0__g_manyLightsDataBuffer[_815]._look.x;
        _831 = __3__37__0__0__g_manyLightsDataBuffer[_815]._look.y;
        _833 = (float)((bool)((((float)((uint)((uint)(_805.x & 65535)))) * 0.01560998f) >= 1000.0f));  // [sem: _3__36__0__0__g_manyLightsHitData_load_derived]
        _834 = _818 - _144;
        _835 = _819 - _145;
        _836 = _820 - _146;
        _842 = sqrt(((_834 * _834) + (_835 * _835)) + (_836 * _836));
        _843 = 1.0f / _842;
        _844 = _843 * _834;
        _845 = _843 * _835;
        _846 = _843 * _836;
        _851 = f16tof32(((uint)(_827 & 65535)));
        _852 = f16tof32(((uint)((uint)((uint)(_827)) >> 16)));
        _853 = f16tof32(((uint)(_828 & 65535)));
        _854 = f16tof32(((uint)((uint)((uint)(_828)) >> 16)));
        _856 = rsqrt(dot(float3(_851, _852, _853), float3(_851, _852, _853)));  // [sem: invLength]
        _860 = f16tof32(((uint)(_830 & 65535)));
        _861 = f16tof32(((uint)((uint)((uint)(_830)) >> 16)));
        _862 = f16tof32(((uint)(_831 & 65535)));
        _864 = rsqrt(dot(float3(_860, _861, _862), float3(_860, _861, _862)));  // [sem: invLength]
        _865 = _864 * _860;
        _866 = _864 * _861;
        _867 = _864 * _862;
        if (!(!(_854 >= 0.0f))) {
          _877 = mad(_846, (_856 * _853), mad(_845, (_856 * _852), ((_844 * _851) * _856)));
          _880 = mad(_846, _867, mad(_845, _866, (_865 * _844)));
          _888 = atan((-0.0f - _880) / (-0.0f - _877));
          _891 = (_877 > -0.0f);
          _892 = (_877 == -0.0f);
          _893 = (_880 <= -0.0f);
          _894 = (_880 > -0.0f);
          // [sem: _3__36__0__0__g_lightProfile_sampleLod]
          _911 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_844, _845, _846), float3(_865, _866, _867))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_831)) >> 16)))) * saturate(abs(select((_892 && _893), 0.5f, select((_892 && _894), -0.5f, (select((_891 && _894), (_888 + -3.1415927f), select((_891 && _893), (_888 + 3.1415927f), _888)) * 0.31830987f)))))) + _854)), 0.0f);
          _917 = (_911.x * _822);
          _918 = (_911.x * _823);
          _919 = (_911.x * _824);
        } else {
          _917 = _822;
          _918 = _823;
          _919 = _824;
        }
        _937 = min(min(512.0f, ((_cavityParams.w * 192.0f) + 128.0f)), ((((min(0.6f, ((_cavityParams.w * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_exposure2.x * 8.0f))) * dot(float3(_822, _823, _824), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        _938 = abs(_825);
        _941 = max((_938 * _938), (_842 * _842));
        _943 = _937 * _937;
        _948 = saturate(1.0f - ((_941 * _941) / (_943 * _943)));  // [sem: expr_sat]
        _954 = select((_825 > 99999.0f), 0.0f, _938);
        _955 = _153 * _144;
        _956 = _153 * _145;
        _957 = _153 * _146;
        _958 = _844 * _842;
        _959 = _845 * _842;
        _960 = _846 * _842;
        _961 = -0.0f - _955;
        _962 = -0.0f - _956;
        _963 = -0.0f - _957;
        _964 = dot(float3(_961, _962, _963), float3(_794, _795, _796));
        _965 = _964 * 2.0f;
        _969 = _961 - (_965 * _794);
        _970 = _962 - (_965 * _795);
        _971 = _963 - (_965 * _796);
        _972 = dot(float3(_958, _959, _960), float3(_969, _970, _971));
        _976 = (_969 * _972) - _958;
        _977 = (_970 * _972) - _959;
        _978 = (_971 * _972) - _960;
        _986 = saturate(_954 / sqrt(((_976 * _976) + (_977 * _977)) + (_978 * _978)));  // [sem: expr_sat]
        _990 = (_976 * _986) + _958;
        _991 = (_977 * _986) + _959;
        _992 = (_978 * _986) + _960;
        _994 = rsqrt(dot(float3(_990, _991, _992), float3(_990, _991, _992)));  // [sem: invLength]
        _995 = _990 * _994;
        _996 = _991 * _994;
        _997 = _992 * _994;
        _998 = _995 - _955;
        _999 = _996 - _956;
        _1000 = _997 - _957;
        _1002 = rsqrt(dot(float3(_998, _999, _1000), float3(_998, _999, _1000)));  // [sem: invLength]
        _1003 = _998 * _1002;
        _1004 = _999 * _1002;
        _1005 = _1000 * _1002;
        _1006 = dot(float3(float(select(_507, _370, _431)), float(select(_507, _371, _432)), float(select(_507, _372, _433))), float3(_995, _996, _997));
        _1007 = dot(float3(_794, _795, _796), float3(_995, _996, _997));
        _1009 = saturate(dot(float3(_794, _795, _796), float3(_961, _962, _963)));  // [sem: expr_sat]
        _1011 = saturate(dot(float3(_794, _795, _796), float3(_1003, _1004, _1005)));  // [sem: expr_sat]
        _1012 = dot(float3(_961, _962, _963), float3(_1003, _1004, _1005));
        _1013 = _722 & -2;
        _1016 = (_722 == 53) || (_1013 == 66);
        if (_1016) {
          _1018 = float(_458);
          _1019 = float(_459);
          _1020 = float(_460);
          _1022 = dot(float3(_576, _577, _578), float3(_995, _996, _997));
          _1023 = dot(float3(_576, _577, _578), float3(_961, _962, _963));
          _1029 = cos(abs(asin(_1023) - asin(_1022)) * 0.5f);
          _1033 = _995 - (_1022 * _576);
          _1034 = _996 - (_1022 * _577);
          _1035 = _997 - (_1022 * _578);
          _1039 = _961 - (_1023 * _576);
          _1040 = _962 - (_1023 * _577);
          _1041 = _963 - (_1023 * _578);
          // [sem: invLength]
          _1048 = rsqrt((dot(float3(_1039, _1040, _1041), float3(_1039, _1040, _1041)) * dot(float3(_1033, _1034, _1035), float3(_1033, _1034, _1035))) + 0.0001f) * dot(float3(_1033, _1034, _1035), float3(_1039, _1040, _1041));
          _1052 = sqrt(saturate((_1048 * 0.5f) + 0.5f));
          _1069 = saturate(_variableRateShadingParams.z * _798);  // [sem: expr_sat]
          _1072 = saturate(_variableRateShadingParams.w * _798);  // [sem: expr_sat]
          _1073 = _797 * 0.4f;
          _1074 = log2(_1018);
          _1075 = log2(_1019);
          _1076 = log2(_1020);
          _1080 = _1023 + _1022;
          _1081 = _1080 - (_debugNormal.x * _727);
          _1082 = _1052 * 1.4142135f;
          _1083 = saturate(asfloat(_globalLightParams.y) * _798) * _1082;
          _1085 = (_1081 * _1081) * -0.5f;
          _1091 = exp2((_1085 / (_1083 * _1083)) * 1.442695f) / (_1083 * 2.5066283f);
          _1097 = 1.0f - sqrt(saturate((dot(float3(_961, _962, _963), float3(_995, _996, _997)) * 0.5f) + 0.5f));
          _1098 = _1097 * _1097;
          _1104 = (_1052 * 0.25f) * (((_1098 * _1098) * (_1097 * 0.9534794f)) + 0.046520565f);
          if (_722 == 66) {
            _1107 = (_1073 * _1073) * _1082;
            _1119 = (((exp2((_1085 / (_1107 * _1107)) * 1.442695f) / (_1107 * 2.5066283f)) + _1091) * _1104);
          } else {
            _1119 = (_1104 * _1091);
          }
          _1123 = _1080 - _727;
          _1132 = 1.0f / ((1.19f / _1029) + (_1029 * 0.36f));
          _1137 = ((_1132 * (0.6f - (_1048 * 0.8f))) + 1.0f) * _1052;
          _1143 = 1.0f - (sqrt(saturate(1.0f - (_1137 * _1137))) * _1029);
          _1144 = _1143 * _1143;
          _1148 = 0.9534794f - ((_1144 * _1144) * (_1143 * 0.9534794f));
          _1149 = _1132 * _1137;
          _1154 = (sqrt(1.0f - (_1149 * _1149)) * 0.5f) / _1029;
          _1166 = ((_1148 * _1148) * (exp2((((_1123 * _1123) * -0.5f) / (_1069 * _1069)) * 1.442695f) / (_1069 * 2.5066283f))) * exp2(-5.741926f - (_1048 * 5.265837f));
          _1170 = _1080 - (_debugNormal.y * _727);
          _1180 = 1.0f - (_1029 * 0.5f);
          _1181 = _1180 * _1180;
          _1185 = (_1181 * _1181) * (0.9534794f - (_1029 * 0.4767397f));
          _1187 = 0.9534794f - _1185;
          _1188 = 0.8f / _1029;
          _1204 = (((_1187 * _1187) * (_1185 + 0.046520565f)) * (exp2((((_1170 * _1170) * -0.5f) / (_1072 * _1072)) * 1.442695f) / (_1072 * 2.5066283f))) * exp2((_1048 * 24.525816f) + -24.208424f);
          _1211 = saturate(_1007);  // [sem: _1007_sat]
          _1224 = -0.0f - _1211;
          _1235 = saturate((_1007 + 1.0f) * 0.25f);  // [sem: expr_sat]
          _1240 = max(0.001f, dot(float3(_1018, _1019, _1020), float3(0.3f, 0.59f, 0.11f)));
          _1241 = 1.0f - _833;
          _1257 = ((((1.0f - abs(_1007)) - _1235) * 0.33f) + _1235) * 0.039788734f;
          _1596 = (((exp2(log2(_1018 / _1240) * _1241) * _1257) * sqrt(_1018)) - min(0.0f, (((_1204 * exp2(log2(exp2(_1074)) * _1188)) + (_1166 * exp2(_1154 * _1074))) * _1224)));
          _1597 = (((exp2(log2(_1019 / _1240) * _1241) * _1257) * sqrt(_1019)) - min(0.0f, (((_1204 * exp2(log2(exp2(_1075)) * _1188)) + (_1166 * exp2(_1154 * _1075))) * _1224)));
          _1598 = (((exp2(log2(_1020 / _1240) * _1241) * _1257) * sqrt(_1020)) - min(0.0f, (((_1204 * exp2(log2(exp2(_1076)) * _1188)) + (_1166 * exp2(_1154 * _1076))) * _1224)));
          _1599 = (min(0.0f, (-0.0f - ((_1119 * _724) * _1211))) * -0.31830987f);
          _1600 = (min(0.0f, (-0.0f - ((_1119 * _725) * _1211))) * -0.31830987f);
          _1601 = (min(0.0f, (-0.0f - ((_1119 * _726) * _1211))) * -0.31830987f);
          _1602 = 0.0f;
        } else {
          if ((_722 == 33) || (_722 == 54)) {
            _1272 = float(_458);
            _1273 = float(_459);
            _1274 = float(_460);
            _1290 = max(dot(float3(_1272, _1273, _1274), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
            _1294 = sqrt(_1272) - _1290;
            _1295 = sqrt(_1273) - _1290;
            _1296 = sqrt(_1274) - _1290;
            _1303 = saturate(1.0f - (pow(_1009, 4.0f)));  // [sem: expr_sat]
            _1316 = (((_1295 * _626) + _1290) + ((_1295 * (_628 - _626)) * _1303)) * _627;
            _1319 = saturate(1.0f - saturate(_1012));  // [sem: expr_sat]
            _1320 = _1319 * _1319;
            _1322 = (_1320 * _1320) * _1319;
            _1325 = _1322 * saturate(_1316 * 50.0f);
            _1326 = 1.0f - _1322;
            _1327 = _1326 * _627;
            _1331 = (_1327 * (((_1294 * _626) + _1290) + (_1303 * (_1294 * (_628 - _626))))) + _1325;
            _1332 = (_1326 * _1316) + _1325;
            _1333 = (_1327 * (((_1296 * _626) + _1290) + ((_1296 * (_628 - _626)) * _1303))) + _1325;
            _1334 = min(_1011, 0.9999f);
            _1335 = _1334 * _1334;
            _1336 = 1.0f - _1335;
            _1348 = (((exp2(((-0.0f - _1335) / (_1336 * _799)) * 1.442695f) * 4.0f) / (_1336 * _1336)) + 1.0f) / ((_799 * 12.566371f) + 3.1415927f);
            _1352 = ((_1009 + _1007) - (_1009 * _1007)) * 4.0f;
            _1356 = (_1331 * _1348) / _1352;
            _1357 = (_1332 * _1348) / _1352;
            _1358 = (_1333 * _1348) / _1352;
            _1359 = 1.0f - _798;
            _1371 = (((_1011 * _799) - _1011) * _1011) + 1.0f;
            _1375 = (_799 / ((_1371 * _1371) * 3.1415927f)) * (0.5f / ((((_1009 * _1359) + _798) * _1006) + (_1009 * ((_1006 * _1359) + _798))));
            _1391 = saturate(_1007);  // [sem: _1007_sat]
            _1596 = 0.0f;
            _1597 = 0.0f;
            _1598 = 0.0f;
            _1599 = ((((max((_1375 * _1331), 0.0f) - _1356) * _626) + _1356) * _1391);
            _1600 = ((((max((_1375 * _1332), 0.0f) - _1357) * _626) + _1357) * _1391);
            _1601 = ((((max((_1375 * _1333), 0.0f) - _1358) * _626) + _1358) * _1391);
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
            float _rndx_velvet_mod = (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _628) + 1.0f);
            if (DIFFUSE_BRDF_MODE >= 2.0f) {
              float _rndx_sNdotL2 = saturate(_1006);
              float _rndx_LdotV2 = dot(float3(_995, _996, _997), float3(_961, _962, _963));
              _1602 = (_rndx_sNdotL2 * EON_DiffuseScalar(_rndx_sNdotL2, _1009, _rndx_LdotV2, _797)) * _rndx_velvet_mod;
            } else if (DIFFUSE_BRDF_MODE >= 1.0f) {
              float _rndx_sNdotL2 = saturate(_1006);
              _1602 = (_rndx_sNdotL2 * HammonDiffuseScalar(_rndx_sNdotL2, _1009, _1011, _1012, _797)) * _rndx_velvet_mod;
            } else {
              _1602 = ((saturate(_1006) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _628) + 1.0f));
            }
            // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
          } else {
            if (!(_1006 <= 0.0f)) {
              _1399 = saturate(1.0f - _1012);  // [sem: expr_sat]
              _1400 = _1399 * _1399;
              _1402 = (_1400 * _1400) * _1399;
              _1405 = _1402 * saturate(_761 * 50.0f);
              _1406 = 1.0f - _1402;
              _1414 = saturate(_1007);  // [sem: _1007_sat]
              _1415 = 1.0f - _798;
              _1427 = (((_1011 * _799) - _1011) * _1011) + 1.0f;
              _1431 = (_799 / ((_1427 * _1427) * 3.1415927f)) * (0.5f / ((((_1009 * _1415) + _798) * _1007) + (_1009 * ((_1007 * _1415) + _798))));
              _1442 = (max((((_1406 * _760) + _1405) * _1431), 0.0f) * _1414);
              _1443 = (max((((_1406 * _761) + _1405) * _1431), 0.0f) * _1414);
              _1444 = (max((((_1406 * _762) + _1405) * _1431), 0.0f) * _1414);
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
                float _rndx_sNdotL = saturate(_1006);
                float _rndx_LdotV = dot(float3(_995, _996, _997), float3(_961, _962, _963));
                _1445 = _rndx_sNdotL * EON_DiffuseScalar(_rndx_sNdotL, _1009, _rndx_LdotV, _797);
              } else if (DIFFUSE_BRDF_MODE >= 1.0f) {
                float _rndx_sNdotL = saturate(_1006);
                _1445 = _rndx_sNdotL * HammonDiffuseScalar(_rndx_sNdotL, _1009, _1011, _1012, _797);
              } else {
                _1445 = (_1006 * 0.31830987f);
              }
              // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
            } else {
              _1442 = 0.0f;
              _1443 = 0.0f;
              _1444 = 0.0f;
              _1445 = 0.0f;
            }
            if (_508) {
              if (!(_722 == 65)) {
                _1453 = saturate(1.0f - _1012);  // [sem: expr_sat]
                _1454 = _1453 * _1453;
                _1456 = (_1454 * _1454) * _1453;
                _1459 = _1456 * saturate(_761 * 50.0f);
                _1460 = 1.0f - _1456;
                _1468 = 1.0f - _802;
                _1480 = (((_1011 * _803) - _1011) * _1011) + 1.0f;
                _1484 = (_803 / ((_1480 * _1480) * 3.1415927f)) * (0.5f / ((((_1009 * _1468) + _802) * _1007) + (_1009 * ((_1007 * _1468) + _802))));
                _1491 = saturate(_1007) * 0.39990234f;
                _1596 = 0.0f;
                _1597 = 0.0f;
                _1598 = 0.0f;
                _1599 = ((max((((_1460 * _760) + _1459) * _1484), 0.0f) * _1491) + (_1442 * 0.60009766f));
                _1600 = ((max((((_1460 * _761) + _1459) * _1484), 0.0f) * _1491) + (_1443 * 0.60009766f));
                _1601 = ((max((((_1460 * _762) + _1459) * _1484), 0.0f) * _1491) + (_1444 * 0.60009766f));
                _1602 = _1445;
              } else {
                _1596 = 0.0f;
                _1597 = 0.0f;
                _1598 = 0.0f;
                _1599 = _1442;
                _1600 = _1443;
                _1601 = _1444;
                _1602 = _1445;
              }
            } else {
              if ((_722 == 37) || (_722 == 55)) {
                _1503 = -0.0f - _969;
                _1504 = -0.0f - _970;
                _1505 = -0.0f - _971;
                _1507 = dot(float3(_1503, _1504, _1505), float3(_794, _795, _796)) * 2.0f;
                _1511 = _1503 - (_1507 * _794);
                _1512 = _1504 - (_1507 * _795);
                _1513 = _1505 - (_1507 * _796);
                _1514 = dot(float3(_958, _959, _960), float3(_1511, _1512, _1513));
                _1518 = (_1511 * _1514) - _958;
                _1519 = (_1512 * _1514) - _959;
                _1520 = (_1513 * _1514) - _960;
                _1528 = saturate(_954 / sqrt(((_1518 * _1518) + (_1519 * _1519)) + (_1520 * _1520)));  // [sem: expr_sat]
                _1532 = (_1518 * _1528) + _958;
                _1533 = (_1519 * _1528) + _959;
                _1534 = (_1520 * _1528) + _960;
                _1536 = rsqrt(dot(float3(_1532, _1533, _1534), float3(_1532, _1533, _1534)));  // [sem: invLength]
                _1537 = _1532 * _1536;
                _1538 = _1533 * _1536;
                _1539 = _1534 * _1536;
                _1540 = _1537 - _969;
                _1541 = _1538 - _970;
                _1542 = _1539 - _971;
                _1544 = rsqrt(dot(float3(_1540, _1541, _1542), float3(_1540, _1541, _1542)));  // [sem: invLength]
                _1548 = dot(float3(_794, _795, _796), float3(_1537, _1538, _1539));
                _1550 = saturate(dot(float3(_794, _795, _796), float3(_1503, _1504, _1505)));  // [sem: expr_sat]
                // [sem: expr_sat]
                _1552 = saturate(dot(float3(_794, _795, _796), float3((_1540 * _1544), (_1541 * _1544), (_1542 * _1544))));
                _1553 = saturate(_1548);  // [sem: _1548_sat]
                _1567 = 1.0f - ((_1552 * _1552) * 0.9f);
                _1570 = (0.03183099f / (_1567 * _1567)) * (0.5f / ((((_1550 * 0.9f) + 0.1f) * _1548) + (_1550 * ((_1548 * 0.9f) + 0.1f))));
                _1596 = 0.0f;
                _1597 = 0.0f;
                _1598 = 0.0f;
                _1599 = (((float(half(max((_1570 * float(_458)), 0.0f) * _1553)) - _1442) * 0.875f) + _1442);
                _1600 = (((float(half(max((_1570 * float(_459)), 0.0f) * _1553)) - _1443) * 0.875f) + _1443);
                _1601 = (((float(half(max((_1570 * float(_460)), 0.0f) * _1553)) - _1444) * 0.875f) + _1444);
                _1602 = _1445;
              } else {
                _1596 = 0.0f;
                _1597 = 0.0f;
                _1598 = 0.0f;
                _1599 = _1442;
                _1600 = _1443;
                _1601 = _1444;
                _1602 = _1445;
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
        if (DIFFRACTION > 0.0f && float(_723) > 0.0f) {
          float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
              _1011, _1009, _797,
              float2(_102, _103), (_nearFarProj.x / _96),
              float3(_1003, _1004, _1005),
              float3(_794, _795, _796),
              float3(_760, _761, _762));
          float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * float(_723));
          _1599 *= _rndx_dMod.x;
          _1600 *= _rndx_dMod.y;
          _1601 *= _rndx_dMod.z;
        }
        // RenoDX: <<< [Patch: MaterialDiffraction]
        // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
        // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
        //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
        //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
        //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
        if (SMOOTH_TERMINATOR > 0.0f) {
          float _rndx_st = CallistoSmoothTerminator(_1006, _1012, _1011, SMOOTH_TERMINATOR, 0.5f);
          _1602 *= _rndx_st;
          _1599 *= _rndx_st;
          _1600 *= _rndx_st;
          _1601 *= _rndx_st;
        }
        // RenoDX: <<< [Patch: MaterialSmoothTerminator]
        _1604 = saturate((_948 * _948) * (1.0f / _941)) * (_833 * asfloat(_805.y));  // [sem: expr_sat]
        _1605 = _1604 * _917;
        _1606 = _1604 * _918;
        _1607 = _1604 * _919;
        if (_1016) {
          _1618 = ((half)(_539 * 2.0h)) + -1.0h;
          _1619 = ((half)(_540 * 2.0h)) + -1.0h;
          _1620 = ((half)(_541 * 2.0h)) + -1.0h;
          _1622 = rsqrt((half)(dot(half3(_1618, _1619, _1620), half3(_1618, _1619, _1620))));  // [sem: invLength]
          _1630 = 0.0h;
          _1631 = float(_1622 * _1618);
          _1632 = float(_1622 * _1619);
          _1633 = float(_1622 * _1620);
        } else {
          _1630 = _723;
          _1631 = 0.0f;
          _1632 = 1.0f;
          _1633 = 0.0f;
        }
        _1634 = float(_334);
        _1635 = (_1013 == 64);
        if ((((int)(uint)(_1635)) & (((int)(uint)(_352)) ^ 1)) == 0) {
          _1653 = saturate(exp2((_1634 * _1634) * (_97 * -0.00577078f)));  // [sem: expr_sat]
        } else {
          _1653 = select((_cavityParams.z > 0.0f), select(_352, 0.0f, _543), 1.0f);  // [sem: expr_sat]
        }
        _1656 = select((_cavityParams.x == 0.0f), 1.0f, _1653);
        _1657 = float(_1630);
        _1658 = float(_458);
        _1659 = float(_459);
        _1660 = float(_460);
        _1661 = saturate(_964);  // [sem: _964_sat]
        _1666 = 0.7f / min(max(max(max(_1658, _1659), _1660), 0.01f), 0.7f);
        _1676 = (((_1666 * _1658) + -0.04f) * _1657) + 0.04f;
        _1677 = (((_1666 * _1659) + -0.04f) * _1657) + 0.04f;
        _1678 = (((_1666 * _1660) + -0.04f) * _1657) + 0.04f;
        if (_1635) {
          _1684 = (_1676 * _1656);
          _1685 = (_1677 * _1656);
          _1686 = (_1678 * _1656);
        } else {
          _1684 = _1676;
          _1685 = _1677;
          _1686 = _1678;
        }
        _1688 = _1658 * 0.875f;
        _1689 = _1659 * 0.875f;
        _1690 = _1660 * 0.875f;
        if (!(_722 == 37)) {
          _1692 = (_722 == 55);
          _1693 = select(_1692, _1688, _1684);
          _1694 = select(_1692, _1689, _1685);
          _1695 = select(_1692, _1690, _1686);
          if (_1016) {
            // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
            _1707 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1631, _1632, _1633), float3(_955, _956, _957)))))), (1.0f - max(0.75f, (_797 * 2.0f)))), 0.0f);
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _1713 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1661), (1.0f - _797)), 0.0f);
            _1723 = (lerp(_1707.y, _1713.y, _721)) + ((lerp(_1707.x, _1713.x, _721)) * 0.01f);  // [sem: blended]
            _1890 = _1723;
            _1891 = _1723;
            _1892 = _1723;
          } else {
            if ((uint)((int)(_722) + (int)(-97)) < (uint)2) {
              if (!(abs(_396) > 0.99f)) {
                _1731 = -0.0f - _397;
                _1733 = rsqrt(dot(float3(_1731, 0.0f, _395), float3(_1731, 0.0f, _395)));  // [sem: invLength]
                _1737 = (_1733 * _1731);
                _1738 = (_1733 * _395);
              } else {
                _1737 = 1.0f;
                _1738 = 0.0f;
              }
              _1740 = -0.0f - (_396 * _1738);
              _1743 = (_1738 * _395) - (_1737 * _397);
              _1744 = _1737 * _396;
              _1746 = rsqrt(dot(float3(_1740, _1743, _1744), float3(_1740, _1743, _1744)));  // [sem: invLength]
              _1754 = _viewPos.x + _144;
              _1755 = _viewPos.y + _145;
              _1756 = _viewPos.z + _146;
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _1761 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_1737, 0.0f, _1738), float3(_1754, _1755, _1756)), dot(float3((_1746 * _1740), (_1743 * _1746), (_1746 * _1744)), float3(_1754, _1755, _1756))), 0.0f);
              _1765 = _1761.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
              _1766 = _1761.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
              _1767 = _1761.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
              _1769 = rsqrt(dot(float3(_1765, _1766, _1767), float3(_1765, _1766, _1767)));  // [sem: invLength]
              _1773 = (_1765 * _1769) + _794;
              _1774 = (_1766 * _1769) + _795;
              _1775 = (_1767 * _1769) + _796;
              _1777 = rsqrt(dot(float3(_1773, _1774, _1775), float3(_1773, _1774, _1775)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _1790 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1661), (1.0f - _797)), 0.0f);
              _1797 = _1790.y + (exp2(log2(saturate(dot(float3(_961, _962, _963), float3((_1773 * _1777), (_1774 * _1777), (_1775 * _1777))))) * 32.0f) * 2.5f);
              _1890 = (_1797 + (_1790.x * _1693));
              _1891 = (_1797 + (_1790.x * _1694));
              _1892 = (_1797 + (_1790.x * _1695));
            } else {
              _1802 = _1693;
              _1803 = _1694;
              _1804 = _1695;
              if (_1635) {
                if (_722 == 65) {
                  _1873 = _1802;
                  _1874 = _1803;
                  _1875 = _1804;
                  // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
                  _1880 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1661), (1.0f - _797)), 0.0f);
                  _1890 = ((_1880.x * _1873) + _1880.y);
                  _1891 = ((_1880.x * _1874) + _1880.y);
                  _1892 = ((_1880.x * _1875) + _1880.y);
                } else {
                  _1810 = min(0.99f, _1661);
                  // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
                  _1815 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1810, saturate(1.0f - (_797 * 1.33f))), 0.0f);
                  // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
                  _1820 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1810, saturate(1.0f - (_797 * 0.47998047f))), 0.0f);
                  _1824 = (_1820.x + _1815.x) * 0.5f;
                  _1826 = (_1820.y + _1815.y) * 0.5f;
                  _1890 = ((_1824 * _1802) + _1826);
                  _1891 = ((_1824 * _1803) + _1826);
                  _1892 = ((_1824 * _1804) + _1826);
                }
              } else {
                if ((_722 == 33) || (_722 == 54)) {
                  _1843 = max(dot(float3(_1658, _1659, _1660), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
                  _1847 = sqrt(_1658) - _1843;
                  _1848 = sqrt(_1659) - _1843;
                  _1849 = sqrt(_1660) - _1843;
                  _1856 = saturate(1.0f - (pow(_1661, 4.0f)));  // [sem: expr_sat]
                  _1873 = ((((_1847 * _626) + _1843) + (_1856 * (_1847 * (_628 - _626)))) * _627);
                  _1874 = ((((_1848 * _626) + _1843) + ((_1848 * (_628 - _626)) * _1856)) * _627);
                  _1875 = ((((_1849 * _626) + _1843) + ((_1849 * (_628 - _626)) * _1856)) * _627);
                } else {
                  _1873 = _1802;
                  _1874 = _1803;
                  _1875 = _1804;
                }
                // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
                _1880 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1661), (1.0f - _797)), 0.0f);
                _1890 = ((_1880.x * _1873) + _1880.y);
                _1891 = ((_1880.x * _1874) + _1880.y);
                _1892 = ((_1880.x * _1875) + _1880.y);
              }
            }
          }
        } else {
          _1802 = _1688;
          _1803 = _1689;
          _1804 = _1690;
          if (_1635) {
            if (_722 == 65) {
              _1873 = _1802;
              _1874 = _1803;
              _1875 = _1804;
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _1880 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1661), (1.0f - _797)), 0.0f);
              _1890 = ((_1880.x * _1873) + _1880.y);
              _1891 = ((_1880.x * _1874) + _1880.y);
              _1892 = ((_1880.x * _1875) + _1880.y);
            } else {
              _1810 = min(0.99f, _1661);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _1815 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1810, saturate(1.0f - (_797 * 1.33f))), 0.0f);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _1820 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1810, saturate(1.0f - (_797 * 0.47998047f))), 0.0f);
              _1824 = (_1820.x + _1815.x) * 0.5f;
              _1826 = (_1820.y + _1815.y) * 0.5f;
              _1890 = ((_1824 * _1802) + _1826);
              _1891 = ((_1824 * _1803) + _1826);
              _1892 = ((_1824 * _1804) + _1826);
            }
          } else {
            if ((_722 == 33) || (_722 == 54)) {
              _1843 = max(dot(float3(_1658, _1659, _1660), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
              _1847 = sqrt(_1658) - _1843;
              _1848 = sqrt(_1659) - _1843;
              _1849 = sqrt(_1660) - _1843;
              _1856 = saturate(1.0f - (pow(_1661, 4.0f)));  // [sem: expr_sat]
              _1873 = ((((_1847 * _626) + _1843) + (_1856 * (_1847 * (_628 - _626)))) * _627);
              _1874 = ((((_1848 * _626) + _1843) + ((_1848 * (_628 - _626)) * _1856)) * _627);
              _1875 = ((((_1849 * _626) + _1843) + ((_1849 * (_628 - _626)) * _1856)) * _627);
            } else {
              _1873 = _1802;
              _1874 = _1803;
              _1875 = _1804;
            }
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _1880 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1661), (1.0f - _797)), 0.0f);
            _1890 = ((_1880.x * _1873) + _1880.y);
            _1891 = ((_1880.x * _1874) + _1880.y);
            _1892 = ((_1880.x * _1875) + _1880.y);
          }
        }
        _1893 = max(0.01f, _1890);
        _1894 = max(0.01f, _1891);
        _1895 = max(0.01f, _1892);
        _1896 = (_1599 * _1605) / _1893;
        _1897 = (_1600 * _1606) / _1894;
        _1898 = (_1601 * _1607) / _1895;
        _1899 = dot(float3(_1896, _1897, _1898), float3(0.212671f, 0.71516f, 0.072169f));
        _1905 = min((_exposure3.w * 8192.0f), _1899) / max(1e-06f, _1899);
        _1906 = _1905 * _1896;
        _1907 = _1905 * _1897;
        _1908 = _1905 * _1898;
        _1912 = (float)((uint)((uint)(_glareManyLightsSpecularSize.x)));
        _1913 = (float)((uint)((uint)(_glareManyLightsSpecularSize.y)));
        _1918 = (int)(floor(_1912 * _102));
        _1919 = (int)(floor(_1913 * _103));
        [branch]
        if ((_1918 != ((int)(floor(((_98 + -0.5f) * _bufferSizeAndInvSize.z) * _1912)))) && (_1919 != ((int)(floor(((_99 + -0.5f) * _bufferSizeAndInvSize.w) * _1913))))) {
          _1937 = select((_508 || ((uint)(_722 & 24) > (uint)23)), 1.0f, _1656);
          _1950 = exp2(log2((_1893 * _1937) * _1906) * 1.5f);
          _1951 = exp2(log2((_1894 * _1937) * _1907) * 1.5f);
          _1952 = exp2(log2((_1895 * _1937) * _1908) * 1.5f);
          _1957 = min(_exposure0.y, 20.0f) * dot(float3(_1950, _1951, _1952), float3(0.212671f, 0.71516f, 0.072169f));
          if (_glareManyLightsSpecularAccumulation.w > 0.0f) {
            _1965 = saturate((_1957 - _glareManyLightsSpecularAccumulation.z) / _glareManyLightsSpecularAccumulation.w);  // [sem: expr_sat]
            _1974 = ((_1965 * _1965) * (3.0f - (_1965 * 2.0f)));
          } else {
            _1974 = select((_1957 >= _glareManyLightsSpecularAccumulation.z), 1.0f, 0.0f);
          }
          if (!_508) {
            _1977 = _1974 * _glareManyLightsSpecularAccumulation.y;
            _1988 = min(60000.0f, (_1977 * _1950));
            _1989 = min(60000.0f, (_1977 * _1951));
            _1990 = min(60000.0f, (_1977 * _1952));
            _1991 = saturate(_glareManyLightsSpecularAccumulation.x * 3.0f);  // [sem: expr_sat]
          } else {
            _1988 = 0.0f;
            _1989 = 0.0f;
            _1990 = 0.0f;
            _1991 = 1.0f;  // [sem: expr_sat]
          }
          if ((_85 & 128) == 0) {
            if ((uint)_93 > (uint)51) {
              if ((_93 == 98) || (((_85 & 125) == 105) || ((uint)_93 < (uint)68))) {
                _2026 = __3__36__0__0__g_velocity.Load(int3(_67, _69, 0));  // [sem: _3__36__0__0__g_velocity_load]
                _2029 = _2026.x * _1912;
                _2030 = _2026.y * _1913;
                _2039 = saturate(1.0f - (sqrt((_2029 * _2029) + (_2030 * _2030)) * 2.0f));  // [sem: expr_sat]
              } else {
                _2039 = 1.0f;  // [sem: expr_sat]
              }
            } else {
              if (_463) {
                if ((uint)_93 < (uint)20) {
                  if (!(_464 == 14)) {
                    _2026 = __3__36__0__0__g_velocity.Load(int3(_67, _69, 0));  // [sem: _3__36__0__0__g_velocity_load]
                    _2029 = _2026.x * _1912;
                    _2030 = _2026.y * _1913;
                    _2039 = saturate(1.0f - (sqrt((_2029 * _2029) + (_2030 * _2030)) * 2.0f));  // [sem: expr_sat]
                  } else {
                    _2039 = 1.0f;  // [sem: expr_sat]
                  }
                } else {
                  if ((_85 & 125) == 105) {
                    _2026 = __3__36__0__0__g_velocity.Load(int3(_67, _69, 0));  // [sem: _3__36__0__0__g_velocity_load]
                    _2029 = _2026.x * _1912;
                    _2030 = _2026.y * _1913;
                    _2039 = saturate(1.0f - (sqrt((_2029 * _2029) + (_2030 * _2030)) * 2.0f));  // [sem: expr_sat]
                  } else {
                    _2039 = 1.0f;  // [sem: expr_sat]
                  }
                }
              } else {
                _2039 = 1.0f;  // [sem: expr_sat]
              }
            }
          } else {
            _2026 = __3__36__0__0__g_velocity.Load(int3(_67, _69, 0));  // [sem: _3__36__0__0__g_velocity_load]
            _2029 = _2026.x * _1912;
            _2030 = _2026.y * _1913;
            _2039 = saturate(1.0f - (sqrt((_2029 * _2029) + (_2030 * _2030)) * 2.0f));  // [sem: expr_sat]
          }
          if (!(abs(_97 - (_nearFarProj.x / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthStencilPrev.Load(int3(_67, _69, 0)))).x) & 16777215)))) * 5.960465e-08f)))) > max(0.125f, (_97 * 0.05f)))) {
            _2043 = __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_1918, _1919)].x;
            _2044 = __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_1918, _1919)].y;
            _2045 = __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_1918, _1919)].z;
            _2050 = (_2043 * _2039);
            _2051 = (_2044 * _2039);
            _2052 = (_2045 * _2039);
          } else {
            _2050 = 0.0f;
            _2051 = 0.0f;
            _2052 = 0.0f;
          }
          _2059 = ((_1988 - _2050) * _1991) + _2050;
          _2060 = ((_1989 - _2051) * _1991) + _2051;
          _2061 = ((_1990 - _2052) * _1991) + _2052;
          _2074 = exp2(floor(log2(max(_2059, 1e-06f))) + -6.0f);
          _2075 = exp2(floor(log2(max(_2060, 1e-06f))) + -6.0f);
          _2076 = exp2(floor(log2(max(_2061, 1e-06f))) + -5.0f);
          _2104 = (_1991 >= 1.0f);
          __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_1918, _1919)] = float3(select(_2104, _1988, min((floor((_2059 / _2074) + (((float)((uint)((uint)(((int)((uint)((uint)(_299)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f)) * _2074), 60000.0f)), select(_2104, _1989, min((floor((_2060 / _2075) + (((float)((uint)((uint)(((int)((uint)((uint)(_299)) * (uint)(-1964877855))) & 16777215)))) * 5.9604645e-08f)) * _2075), 60000.0f)), select(_2104, _1990, min((floor((_2061 / _2076) + (((float)((uint)((uint)(((int)((uint)((uint)(_299)) * (uint)(-856141137))) & 16777215)))) * 5.9604645e-08f)) * _2076), 60000.0f)));
        }
        _2121 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - _1906))));
        _2122 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - _1907))));
        _2123 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - _1908))));
        _2139 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - ((_1605 * (_1602 + _1596)) * _exposure4.x)))));
        _2140 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - ((_1606 * (_1602 + _1597)) * _exposure4.x)))));
        _2141 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - ((_1607 * (_1602 + _1598)) * _exposure4.x)))));
        _2142 = dot(float3(_2139, _2140, _2141), float3(0.212671f, 0.71516f, 0.072169f));
        __3__38__0__1__g_sceneDiffuseUAV[int2(_67, _69)] = float4(_2139, _2140, _2141, 0.0f);
        [branch]
        if ((((_2121 > 0.0f) || (_2122 > 0.0f)) || (_2123 > 0.0f)) || (_2142 > 0.0f)) {
          __3__38__0__1__g_specularResultUAV[int2(_67, _69)] = float4(_2121, _2122, _2123, _2142);
        }
      }
    }
  }
}
