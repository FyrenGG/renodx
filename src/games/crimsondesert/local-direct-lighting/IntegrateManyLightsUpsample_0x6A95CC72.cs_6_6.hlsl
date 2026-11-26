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

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t24, space36);

RWTexture2D<float4> __3__38__0__1__g_sceneDiffuseUAV : register(u4, space38);

RWTexture2D<float4> __3__38__0__1__g_specularResultUAV : register(u6, space38);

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
  int _30;
  int _31;
  int4 _39;
  int _40;
  int _41;
  int _42;
  int _43;
  int _49;
  int _53;
  uint _59;
  uint _61;
  half _339;
  half _343;
  bool _344;
  bool _349;
  half _350;
  bool _353;
  half _354;
  bool _355;
  half _371;
  half _375;
  half _388;
  half _389;
  half _390;
  half _391;
  float _418;
  float _419;
  float _426;
  float _427;
  float _428;
  float _437;
  int _475;
  float _476;
  float _477;
  float _478;
  float _512;
  float _513;
  float _517;
  half _518;
  float _520;
  half _521;
  float _580;
  float _596;
  float _597;
  float _598;
  float _599;
  float _600;
  float _601;
  float _602;
  half _603;
  float _604;
  float _607;
  int _608;
  half _609;
  float _610;
  float _611;
  float _612;
  float _613;
  float _614;
  float _615;
  float _616;
  float _622;
  int _623;
  half _624;
  float _625;
  float _626;
  float _627;
  float _628;
  float _629;
  float _630;
  float _631;
  half _632;
  float _685;
  float _686;
  float _687;
  float _808;
  float _809;
  float _810;
  float _1010;
  float _1333;
  float _1334;
  float _1335;
  float _1336;
  float _1487;
  float _1488;
  float _1489;
  float _1490;
  float _1491;
  float _1492;
  float _1493;
  half _1521;
  float _1522;
  float _1523;
  float _1524;
  float _1544;
  float _1575;
  float _1576;
  float _1577;
  float _1628;
  float _1629;
  float _1693;
  float _1694;
  float _1695;
  float _1764;
  float _1765;
  float _1766;
  float _1781;
  float _1782;
  float _1783;
  float _72;
  uint _76;
  float _80;
  int _85;
  int _86;
  float _88;
  float _89;
  float _91;
  float _92;
  float _96;
  float _97;
  float _98;
  float _99;
  float _101;
  float _103;
  float _105;
  float _106;
  float _107;
  float _108;
  float _110;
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
  float _139;
  float _140;
  float _141;
  float _142;
  float _148;
  float _149;
  uint4 _151;
  float4 _157;
  half _166;
  half _170;
  half _175;
  half _184;
  uint _200;
  bool _202;
  float _212;
  float _213;
  float _214;
  float _216;
  half _220;
  half _221;
  half _222;
  half _225;
  half _226;
  float _231;
  float _232;
  float _236;
  float _238;
  float _245;
  float _246;
  float _247;
  float _249;
  float _252;
  float _253;
  float _254;
  float _255;
  float _262;
  float _263;
  float _264;
  half _276;
  half _277;
  half _278;
  half _280;
  half _281;
  half _282;
  half _283;
  half _287;
  half _288;
  half _289;
  half _308;
  half _309;
  half _310;
  half _311;
  half _312;
  int _314;
  half _319;
  int _323;
  bool _340;
  bool _357;
  bool _358;
  half _362;
  float4 _377;
  float _393;
  float _397;
  float _398;
  float _405;
  float _406;
  float _407;
  float _421;
  float _429;
  bool _430;
  uint _460;
  int _462;
  float4 _469;
  float _470;
  float _471;
  float _479;
  bool _481;
  bool _482;
  int _486;
  float _489;
  float _522;
  float _537;
  float _541;
  float4 _546;
  float _553;
  float _554;
  float _555;
  float _556;
  float _567;
  int _571;
  int _575;
  float _591;
  float _592;
  float _593;
  half _638;
  float _651;
  float _652;
  float _653;
  float _654;
  float _655;
  float _656;
  float _665;
  float _666;
  float _667;
  float _668;
  float _671;
  float _676;
  float _677;
  float _678;
  float _680;
  float _688;
  float _689;
  float _690;
  float _692;
  float _693;
  float _694;
  uint2 _696;
  int _706;
  float _709;
  float _710;
  float _711;
  float _713;
  float _714;
  float _715;
  float _716;
  int _718;
  int _719;
  int _721;
  int _722;
  float _724;
  float _725;
  float _726;
  float _727;
  float _733;
  float _734;
  float _735;
  float _736;
  float _737;
  float _742;
  float _743;
  float _744;
  float _745;
  float _747;
  float _751;
  float _752;
  float _753;
  float _755;
  float _756;
  float _757;
  float _758;
  float _768;
  float _771;
  float _779;
  bool _782;
  bool _783;
  bool _784;
  bool _785;
  float _802;
  float _812;
  float _815;
  float _828;
  float _829;
  float _832;
  float _834;
  float _839;
  float _845;
  float _846;
  float _847;
  float _848;
  float _849;
  float _850;
  float _851;
  float _852;
  float _853;
  float _854;
  float _855;
  float _856;
  float _860;
  float _861;
  float _862;
  float _863;
  float _867;
  float _868;
  float _869;
  float _877;
  float _881;
  float _882;
  float _883;
  float _885;
  float _886;
  float _887;
  float _888;
  float _889;
  float _890;
  float _891;
  float _893;
  float _894;
  float _895;
  float _896;
  float _897;
  float _898;
  float _900;
  float _902;
  float _903;
  int _904;
  bool _907;
  float _909;
  float _910;
  float _911;
  float _913;
  float _914;
  float _920;
  float _924;
  float _925;
  float _926;
  float _930;
  float _931;
  float _932;
  float _939;
  float _943;
  float _948;
  float _950;
  int _953;
  float _958;
  float _960;
  float _961;
  float _963;
  float _964;
  float _965;
  float _966;
  float _967;
  float _971;
  float _972;
  float _973;
  float _974;
  float _976;
  float _982;
  float _988;
  float _989;
  float _995;
  float _998;
  float _1014;
  float _1023;
  float _1028;
  float _1034;
  float _1035;
  float _1039;
  float _1040;
  float _1045;
  float _1057;
  float _1061;
  float _1071;
  float _1072;
  float _1076;
  float _1078;
  float _1079;
  float _1095;
  float _1102;
  float _1115;
  float _1126;
  float _1131;
  float _1132;
  float _1148;
  float _1163;
  float _1164;
  float _1165;
  float _1167;
  float _1181;
  float _1185;
  float _1186;
  float _1187;
  float _1194;
  float _1207;
  float _1210;
  float _1211;
  float _1213;
  float _1216;
  float _1217;
  float _1218;
  float _1222;
  float _1223;
  float _1224;
  float _1225;
  float _1226;
  float _1227;
  float _1239;
  float _1243;
  float _1247;
  float _1248;
  float _1249;
  float _1250;
  float _1262;
  float _1266;
  float _1282;
  float _1290;
  float _1291;
  float _1293;
  float _1296;
  float _1297;
  float _1305;
  float _1306;
  float _1318;
  float _1322;
  float _1344;
  float _1345;
  float _1347;
  float _1350;
  float _1351;
  float _1359;
  float _1371;
  float _1375;
  float _1382;
  float _1394;
  float _1395;
  float _1396;
  float _1398;
  float _1402;
  float _1403;
  float _1404;
  float _1405;
  float _1409;
  float _1410;
  float _1411;
  float _1419;
  float _1423;
  float _1424;
  float _1425;
  float _1427;
  float _1428;
  float _1429;
  float _1430;
  float _1431;
  float _1432;
  float _1433;
  float _1435;
  float _1439;
  float _1441;
  float _1443;
  float _1444;
  float _1458;
  float _1461;
  float _1495;
  float _1496;
  float _1497;
  float _1498;
  half _1509;
  half _1510;
  half _1511;
  half _1513;
  float _1525;
  bool _1526;
  float _1534;
  float _1545;
  float _1547;
  float _1548;
  float _1549;
  float _1550;
  float _1551;
  float _1552;
  float _1557;
  float _1567;
  float _1568;
  float _1569;
  float _1579;
  float _1580;
  float _1581;
  bool _1583;
  float _1584;
  float _1585;
  float _1586;
  float2 _1598;
  float2 _1604;
  float _1614;
  float _1622;
  float _1624;
  float _1631;
  float _1634;
  float _1635;
  float _1637;
  float _1642;
  float _1643;
  float _1644;
  float _1645;
  float _1646;
  float _1647;
  float4 _1652;
  float _1656;
  float _1657;
  float _1658;
  float _1660;
  float _1664;
  float _1665;
  float _1666;
  float _1668;
  float2 _1681;
  float _1688;
  float _1701;
  float2 _1706;
  float2 _1711;
  float _1715;
  float _1717;
  float _1734;
  float _1738;
  float _1739;
  float _1740;
  float _1747;
  float2 _1771;
  float _1787;
  float _1788;
  float _1789;
  float _1790;
  float _1792;
  float _1796;
  float _1798;
  float _1811;
  float _1812;
  float _1813;
  float _1829;
  float _1830;
  float _1831;
  float _1832;
  int _22[4];
  _30 = (int)(SV_GroupID.x) & 3;
  _31 = (uint)((uint)(_30)) >> 1;
  _39 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 5))]);
  _40 = _39.x;
  _41 = _39.y;
  _42 = _39.z;
  _43 = _39.w;
  _22[0] = _40;
  _22[1] = _41;
  _22[2] = _42;
  _22[3] = _43;
  _49 = _22[(((uint)(SV_GroupID.x) >> 3) & 3)];
  _53 = select((((int)(SV_GroupID.x) & 4) == 0), _49, ((uint)((uint)(_49)) >> 16));
  _59 = (uint)((uint)((uint)((int)((int)(_30) - (int)((int)(_31) << 1)) << 4)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_53)) << 5)) & 8160));
  _61 = (uint)((uint)((uint)((int)(_31) << 4)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_53)) >> 3) & 8160));
  [branch]
  if (!(((((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((uint)((uint)(_59)) >> 5), ((uint)((uint)(_61)) >> 5), 0)))).x) & 1) == 0)) {
    _72 = _lightingParams.z;
    if (_72 > 0.0f) {
      _76 = __3__36__0__0__g_depthStencil.Load(int3(_59, _61, 0));  // [sem: _3__36__0__0__g_depthStencil_load]
      _80 = ((float)((uint)((uint)(_76.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
      if (!or((_80 < 1e-07f), (_80 == 1.0f))) {
        _85 = (uint)((uint)(_76.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _86 = _85 & 127;
        _88 = _nearFarProj.x;
        _89 = max(1e-07f, _80);
        _91 = (float)((uint)((uint)(_59)));
        _92 = (float)((uint)((uint)(_61)));
        _96 = _bufferSizeAndInvSize.z;
        _97 = _bufferSizeAndInvSize.w;
        _98 = _96 * (_91 + 0.5f);
        _99 = _97 * (_92 + 0.5f);
        _101 = (_98 * 2.0f) + -1.0f;
        _103 = 1.0f - (_99 * 2.0f);
        _105 = _invViewProjRelative[0].x;
        _106 = _invViewProjRelative[1].x;
        _107 = _invViewProjRelative[2].x;
        _108 = _invViewProjRelative[3].x;
        _110 = _invViewProjRelative[0].y;
        _111 = _invViewProjRelative[1].y;
        _112 = _invViewProjRelative[2].y;
        _113 = _invViewProjRelative[3].y;
        _115 = _invViewProjRelative[0].z;
        _116 = _invViewProjRelative[1].z;
        _117 = _invViewProjRelative[2].z;
        _118 = _invViewProjRelative[3].z;
        _120 = _invViewProjRelative[0].w;
        _121 = _invViewProjRelative[1].w;
        _122 = _invViewProjRelative[2].w;
        _123 = _invViewProjRelative[3].w;
        _139 = mad(_118, _89, mad(_113, _103, (_101 * _108))) + _123;
        _140 = (mad(_115, _89, mad(_110, _103, (_101 * _105))) + _120) / _139;
        _141 = (mad(_116, _89, mad(_111, _103, (_101 * _106))) + _121) / _139;
        _142 = (mad(_117, _89, mad(_112, _103, (_101 * _107))) + _122) / _139;
        _148 = sqrt(((_141 * _141) + (_140 * _140)) + (_142 * _142));
        _149 = 1.0f / _148;
        _151 = __3__36__0__0__g_baseColor.Load(int3(_59, _61, 0));  // [sem: _3__36__0__0__g_baseColor_load]
        _157 = __3__36__0__0__g_normal.Load(int3(_59, _61, 0));  // [sem: _3__36__0__0__g_normal_load]
        _166 = half(((float)((uint)((uint)(((uint)((uint)(_151.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _170 = half(((float)((uint)((uint)(_151.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _175 = half(((float)((uint)((uint)(((uint)((uint)(_151.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _184 = half(((float)((uint)((uint)(((uint)((uint)(_151.z)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _200 = (uint)((_157.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
        _202 = (_200 == 3);
        _212 = (saturate(_157.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
        _213 = (saturate(_157.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
        _214 = (saturate(_157.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
        _216 = rsqrt(dot(float3(_212, _213, _214), float3(_212, _213, _214)));  // [sem: invLength]
        _220 = half(_216 * _212);
        _221 = half(_216 * _213);
        _222 = half(_214 * _216);
        // [sem: _3__36__0__0__g_baseColor_load_derived]
        _225 = ((half)((half)(half(((float)((uint)((uint)(((uint)((uint)(_151.w)) >> 8) & 255)))) * 0.003921569f)) * 2.0h)) + -1.0h;
        _226 = ((half)((half)(half(((float)((uint)((uint)(_151.w & 255)))) * 0.003921569f)) * 2.0h)) + -1.0h;  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _231 = float(_225 + _226) * 0.5f;
        _232 = float(_225 - _226) * 0.5f;
        _236 = (1.0f - abs(_231)) - abs(_232);
        _238 = rsqrt(dot(float3(_231, _232, _236), float3(_231, _232, _236)));  // [sem: invLength]
        _245 = float(_220);
        _246 = float(_221);
        _247 = float(_222);
        _249 = select((_222 >= 0.0h), 1.0f, -1.0f);
        _252 = -0.0f - (1.0f / (_249 + _247));
        _253 = _246 * _252;
        _254 = _253 * _245;
        _255 = _249 * _245;
        _262 = float(half(_238 * _231));
        _263 = float(half(_238 * _232));
        _264 = float(half(_238 * _236));
        _276 = half(mad(_264, _245, mad(_263, _254, (_262 * (((_255 * _245) * _252) + 1.0f)))));
        _277 = half(mad(_264, _246, mad(_263, ((_253 * _246) + _249), ((_262 * _249) * _254))));
        _278 = half(mad(_264, _247, mad(_263, (-0.0f - _246), (-0.0f - (_255 * _262)))));
        _280 = rsqrt((half)(dot(half3(_276, _277, _278), half3(_276, _277, _278))));  // [sem: invLength]
        _281 = _280 * _276;
        _282 = _280 * _277;
        _283 = _280 * _278;
        _287 = saturate((half)(_166 * _166));  // [sem: expr_sat]
        _288 = saturate((half)(_170 * _170));  // [sem: expr_sat]
        _289 = saturate((half)(_175 * _175));  // [sem: expr_sat]
        // [sem: expr_sat]
        _308 = saturate((half)(saturate((half)(((half)(((half)(_288 * 0.3395996h)) + ((half)(_287 * 0.61328125h)))) + ((half)(_289 * 0.04736328h))))));
        // [sem: expr_sat]
        _309 = saturate((half)(saturate((half)(((half)(((half)(_288 * 0.9165039h)) + ((half)(_287 * 0.07019043h)))) + ((half)(_289 * 0.013450623h))))));
        // [sem: expr_sat]
        _310 = saturate((half)(saturate((half)(((half)(((half)(_288 * 0.109558105h)) + ((half)(_287 * 0.020614624h)))) + ((half)(_289 * 0.8696289h))))));
        _311 = max(0.020004272h, _184);
        _312 = saturate((half)(half(((float)((uint)((uint)(_151.y & 255)))) * 0.003921569f)));  // [sem: expr_sat]
        _314 = _85 & 126;
        bool __defer_84_348 = false;
        if ((uint)_86 > (uint)10) {
          _319 = select(or(((uint)_86 < (uint)20), (_86 == 107)), 0.0f, _312);
          _323 = (int)(_86) + (int)(-105);
          bool __defer_315_342 = false;
          bool __defer_315_338 = false;
          bool __defer_315_329 = false;
          if (!or((_314 == 96), (_86 == 98))) {
            if ((uint)_323 < (uint)2) {
              if (_200 == 1) {
                __defer_315_329 = true;
              } else {
                _339 = _319;
              }
              __defer_315_338 = true;
            } else {
              if (_86 == 65) {
                __defer_315_329 = true;
              } else {
                if (or((_86 == 24), (_86 == 29))) {
                  _343 = 0.0h;
                  _344 = (_86 == 40);
                  __defer_315_342 = true;
                } else {
                  if (_86 == 19) {
                    _349 = true;
                    _350 = _319;
                    __defer_84_348 = true;
                  } else {
                    _339 = _319;
                    __defer_315_338 = true;
                  }
                }
              }
            }
          } else {
            __defer_315_329 = true;
          }
          if (__defer_315_329) {
            _339 = 0.0h;
            __defer_315_338 = true;
          }
          if (__defer_315_338) {
            _340 = (_86 == 40);
            if (!((uint)_323 < (uint)2)) {
              _343 = _339;
              _344 = _340;
              __defer_315_342 = true;
            } else {
              _353 = _340;
              _354 = _339;
              _355 = true;
            }
          }
          if (__defer_315_342) {
            if (!or((_314 == 26), (_86 == 28))) {
              _349 = _344;
              _350 = _343;
              __defer_84_348 = true;
            } else {
              _353 = _344;
              _354 = _343;
              _355 = true;
            }
          }
        } else {
          _349 = false;
          _350 = _312;
          __defer_84_348 = true;
        }
        if (__defer_84_348) {
          _353 = _349;
          _354 = _350;
          _355 = (_86 == 107);
        }
        _357 = (_86 == 65);
        _358 = (_314 == 64);
        bool __branch_chain_352;
        if (_86 == 37) {
          _371 = 0.0h;
          __branch_chain_352 = true;
        } else {
          _362 = select((_86 == 54), 0.0f, _354);
          if (!or((_86 == 53), or((_86 == 33), or((_86 == 52), (_314 == 66))))) {
            _371 = _362;
            __branch_chain_352 = true;
          } else {
            __branch_chain_352 = false;
          }
        }
        if (__branch_chain_352) {
          if (or((_314 == 54), _358)) {
            _375 = _371;
            _377 = __3__36__0__0__g_character.Load(int3(_59, _61, 0));  // [sem: _3__36__0__0__g_character_load]
            _388 = _375;
            _389 = (half)(half(saturate(_377.x)));
            _390 = (half)(half(saturate(_377.y)));
            _391 = (half)(half(saturate(_377.z)));
          } else {
            _388 = _371;
            _389 = 0.0h;
            _390 = 0.0h;
            _391 = 0.0h;
          }
        } else {
          _375 = _362;
          _377 = __3__36__0__0__g_character.Load(int3(_59, _61, 0));  // [sem: _3__36__0__0__g_character_load]
          _388 = _375;
          _389 = (half)(half(saturate(_377.x)));
          _390 = (half)(half(saturate(_377.y)));
          _391 = (half)(half(saturate(_377.z)));
        }
        _393 = float(_390);
        _397 = (float(_389) * 2.0f) + -1.0f;
        _398 = (_393 * 2.0f) + -1.0f;
        if (_314 == 66) {
          _426 = _397;
          _427 = _398;
          _428 = ((float(_391) * 2.0f) + -1.0f);
        } else {
          _405 = 1.0f - abs(_397);
          _406 = abs(_398);
          _407 = _405 - _406;
          if (!(_407 >= 0.0f)) {
            _418 = ((1.0f - _406) * select((_397 >= 0.0f), 1.0f, -1.0f));
            _419 = (_405 * select((_398 >= 0.0f), 1.0f, -1.0f));
          } else {
            _418 = _397;
            _419 = _398;
          }
          _421 = rsqrt(dot(float3(_418, _419, _407), float3(_418, _419, _407)));  // [sem: invLength]
          _426 = (_421 * _418);
          _427 = (_421 * _419);
          _428 = (_421 * _407);
        }
        _429 = _lightingParams.x;
        _430 = (_429 > 0.5f);
        if (_430) {
          _437 = (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_98, _99), 0.0f))).y);
        } else {
          _437 = 0.0f;
        }
        bool __defer_436_456 = false;
        if (!(_86 == 33)) {
          if (_86 == 53) {
            if ((((int)((uint)((half)(((half)(_391 * 255.0h)) + 0.5h)))) & 224) == 0) {
              _475 = 51;
              _476 = 0.0f;
              _477 = 0.0f;
              _478 = 0.0f;
            } else {
              __defer_436_456 = true;
            }
          } else {
            [branch]
            if (_86 == 54) {
              if ((((int)((uint)((half)(((half)(_391 * 255.0h)) + 0.5h)))) & 127) == 0) {
                _475 = 51;
                _476 = 0.0f;
                _477 = 0.0f;
                _478 = 0.0f;
              } else {
                _475 = 54;
                _476 = 0.0f;
                _477 = 0.0f;
                _478 = 0.0f;
              }
            } else {
              _475 = _86;
              _476 = 0.0f;
              _477 = 0.0f;
              _478 = 0.0f;
            }
          }
        } else {
          __defer_436_456 = true;
        }
        if (__defer_436_456) {
          _460 = (uint)((float(_391) * 255.0f) + 0.5f);
          _462 = ((uint)((uint)(_460)) >> 5) & 7;
          if (!(_462 == 0)) {
            _469 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_462) + (int)(1)))];
            _470 = _469.x;
            _471 = _469.y;
            _475 = _86;
            _476 = min((1.0f - _471), _470);
            _477 = (((float)((uint)((uint)(_460 & 31)))) * 0.032258064f);
            _478 = _470;
          } else {
            _475 = _86;
            _476 = 0.0f;
            _477 = 0.0f;
            _478 = 0.0f;
          }
        }
        _479 = float(_388);
        _481 = ((_475 & 126) == 66);
        _482 = (_475 == 52);
        bool __defer_474_606 = false;
        bool __defer_474_595 = false;
        bool __defer_474_519 = false;
        bool __defer_474_516 = false;
        bool __defer_474_511 = false;
        if (or(_482, _481)) {
          _486 = _frameNumber.x;
          _489 = (float)((uint)((uint)(((int)((uint)((uint)(_486)) * (uint)(73))) & 127)));
          bool __defer_484_515 = false;
          if (or(_482, (_475 == 67))) {
            if (_479 > (frac(frac(dot(float2(((_489 * 32.665f) + _91), ((_489 * 11.815f) + _92)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f)) {
              _607 = _479;
              _608 = 51;
              _609 = 0.0h;
              _610 = 0.0f;
              _611 = 0.0f;
              _612 = 0.0f;
              _613 = 0.0f;
              _614 = float(select(_357, _220, _281));
              _615 = float(select(_357, _221, _282));
              _616 = float(select(_357, _222, _283));
              __defer_474_606 = true;
            } else {
              if (_482) {
                _512 = 1.0f;
                _513 = 0.0f;
                __defer_474_511 = true;
              } else {
                __defer_484_515 = true;
              }
            }
          } else {
            __defer_484_515 = true;
          }
          if (__defer_484_515) {
            if (_481) {
              _520 = _479;
              _521 = 0.0h;
              __defer_474_519 = true;
            } else {
              _517 = _479;
              _518 = 0.0h;
              __defer_474_516 = true;
            }
          }
        } else {
          _512 = 0.0f;
          _513 = _479;
          __defer_474_511 = true;
        }
        if (__defer_474_511) {
          _517 = _512;
          _518 = (half)(half(_513));
          __defer_474_516 = true;
        }
        if (__defer_474_516) {
          if (_482) {
            _520 = _517;
            _521 = _518;
            __defer_474_519 = true;
          } else {
            _591 = float(select(_357, _220, _281));
            _592 = float(select(_357, _221, _282));
            _593 = float(select(_357, _222, _283));
            if (_475 == 51) {
              _607 = _517;
              _608 = 51;
              _609 = _518;
              _610 = 0.0f;
              _611 = 0.0f;
              _612 = 0.0f;
              _613 = 0.0f;
              _614 = _591;
              _615 = _592;
              _616 = _593;
              _622 = _607;
              _623 = _608;
              _624 = _609;
              _625 = _610;
              _626 = _611;
              _627 = _612;
              _628 = _613;
              _629 = _614;
              _630 = _615;
              _631 = _616;
              _632 = (half)(saturate((half)(((half)(((half)(_309 + _308)) + _310)) * 1.2001953h)));
            } else {
              _596 = _591;
              _597 = _592;
              _598 = _593;
              _599 = 0.0f;
              _600 = 0.0f;  // [sem: blended]
              _601 = 0.0f;  // [sem: blended]
              _602 = 0.0f;  // [sem: blended]
              _603 = _518;
              _604 = _517;
              if (_475 == 55) {
                _607 = _604;
                _608 = 55;
                _609 = _603;
                _610 = _600;
                _611 = _601;
                _612 = _602;
                _613 = _599;
                _614 = _596;
                _615 = _597;
                _616 = _598;
                _622 = _607;
                _623 = _608;
                _624 = _609;
                _625 = _610;
                _626 = _611;
                _627 = _612;
                _628 = _613;
                _629 = _614;
                _630 = _615;
                _631 = _616;
                _632 = (half)(saturate((half)(((half)(((half)(_309 + _308)) + _310)) * 1.2001953h)));
              } else {
                _622 = _604;
                _623 = _475;
                _624 = _603;
                _625 = _600;
                _626 = _601;
                _627 = _602;
                _628 = _599;
                _629 = _596;
                _630 = _597;
                _631 = _598;
                _632 = 1.0h;
              }
            }
          }
        }
        if (__defer_474_519) {
          _522 = float(_311);
          _537 = (_148 * 2.0f) + 1.0f;
          _541 = (_520 * 7.0f) + 1.0f;
          // [sem: _3__36__0__0__g_blueNoise_sampleLod]
          _546 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_140, _141, _142), float3(((_428 * _246) - (_427 * _247)), ((_426 * _247) - (_428 * _245)), ((_427 * _245) - (_426 * _246)))) * 2.0f) / _537) * _541), (((dot(float3(_140, _141, _142), float3(_426, _427, _428)) * 0.5f) / _537) * _541)), 0.0f);
          _553 = saturate((_520 * 0.5f) + (_522 * 2.0f));  // [sem: expr_sat]
          _554 = _546.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _555 = _546.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _556 = _546.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _567 = _bevelParams.y;
          if (_482) {
            _571 = _globalLightParams.z;
            _575 = _globalLightParams.w;
            _580 = (((asfloat(_571) * _522) + _567) + (asfloat(_575) * float(half(((float)((uint)((uint)(_151.z & 255)))) * 0.003921569f))));
          } else {
            _580 = _567;
          }
          _596 = float(select(_357, _220, _281));
          _597 = float(select(_357, _221, _282));
          _598 = float(select(_357, _222, _283));
          _599 = _580;
          _600 = (lerp(_554, 1.0f, _553));  // [sem: blended]
          _601 = (lerp(_555, 1.0f, _553));  // [sem: blended]
          _602 = (lerp(_556, 1.0f, _553));  // [sem: blended]
          _603 = _521;
          _604 = _520;
          __defer_474_595 = true;
        }
        if (__defer_474_595) {
          if (_475 == 55) {
            _607 = _604;
            _608 = 55;
            _609 = _603;
            _610 = _600;
            _611 = _601;
            _612 = _602;
            _613 = _599;
            _614 = _596;
            _615 = _597;
            _616 = _598;
            __defer_474_606 = true;
          } else {
            _622 = _604;
            _623 = _475;
            _624 = _603;
            _625 = _600;
            _626 = _601;
            _627 = _602;
            _628 = _599;
            _629 = _596;
            _630 = _597;
            _631 = _598;
            _632 = 1.0h;
          }
        }
        if (__defer_474_606) {
          _622 = _607;
          _623 = _608;
          _624 = _609;
          _625 = _610;
          _626 = _611;
          _627 = _612;
          _628 = _613;
          _629 = _614;
          _630 = _615;
          _631 = _616;
          _632 = (half)(saturate((half)(((half)(((half)(_309 + _308)) + _310)) * 1.2001953h)));
        }
        _638 = ((half)(0.7001953h / (half)(min((half)(max((half)(max((half)(max(_308, _309)), _310)), 0.010002136h)), 0.7001953h)))) * _632;
        _651 = float(((half)(((half)(((half)(_638 * _308)) + -0.040008545h)) * _624)) + 0.040008545h);
        _652 = float(((half)(((half)(((half)(_638 * _309)) + -0.040008545h)) * _624)) + 0.040008545h);
        _653 = float(((half)(((half)(((half)(_638 * _310)) + -0.040008545h)) * _624)) + 0.040008545h);
        _654 = float(_281);
        _655 = float(_282);
        _656 = float(_283);
        if (_430) {
          _665 = float(saturate((half)((half)(rsqrt((half)(dot(half3(_220, _221, _222), half3(_220, _221, _222))))) * _221)));
          _666 = _665 * _665;
          _667 = _666 * _666;
          _668 = _667 * _667;
          _671 = (_668 * _668) * (_437 * select(or((_86 == 29), or(_353, _355)), 0.0f, 1.0f));
          _676 = _654 - (_671 * _654);
          _677 = (_671 * (1.0f - _655)) + _655;
          _678 = _656 - (_671 * _656);
          _680 = rsqrt(dot(float3(_676, _677, _678), float3(_676, _677, _678)));  // [sem: invLength]
          _685 = (_676 * _680);
          _686 = (_677 * _680);
          _687 = (_678 * _680);
        } else {
          _685 = _654;
          _686 = _655;
          _687 = _656;
        }
        _688 = float(_311);
        _689 = _688 * _688;
        _690 = _689 * _689;
        _692 = float(_311 * 0.60009766h);
        _693 = _692 * _692;
        _694 = _693 * _693;
        _696 = __3__36__0__0__g_manyLightsHitData.Load(int3(_59, _61, 0));  // [sem: _3__36__0__0__g_manyLightsHitData_load]
        _706 = select((((int)(_696.x) | (int)(_696.y)) != 0), (((uint)((uint)(_696.x)) >> 16) & 32767), 32767);
        _709 = __3__37__0__0__g_manyLightsDataBuffer[_706]._position.x;
        _710 = __3__37__0__0__g_manyLightsDataBuffer[_706]._position.y;
        _711 = __3__37__0__0__g_manyLightsDataBuffer[_706]._position.z;
        _713 = __3__37__0__0__g_manyLightsDataBuffer[_706]._color.x;
        _714 = __3__37__0__0__g_manyLightsDataBuffer[_706]._color.y;
        _715 = __3__37__0__0__g_manyLightsDataBuffer[_706]._color.z;
        // RenoDX: >>> [Patch: LocalLightHueCorrection] [Version: 1.16.00]
        // Description: Corrects the resolved local-light RGB toward the configured warm-fire hue and saturation before
        //              the color reaches its alpha, geometry, or scene-composite consumers. Only the already-resolved
        //              X/Y/Z color channels are rewritten; the W channel and resource index remain untouched.
        //              The explicit neutral-settings gate performs no helper call or RGB write when hue is 0 and
        //              saturation is 1, so the disabled path is the exact successor-A dataflow.
        if (LOCAL_LIGHT_HUE_CORRECTION > 0.0f || abs(LOCAL_LIGHT_SATURATION - 1.0f) > 1e-6f) {
          float3 _rndx_local_light_corrected = ApplyLocalLightHueCorrection(
              float3(_713, _714, _715),
              LOCAL_LIGHT_HUE_CORRECTION,
              LOCAL_LIGHT_SATURATION);
          _713 = _rndx_local_light_corrected.x;
          _714 = _rndx_local_light_corrected.y;
          _715 = _rndx_local_light_corrected.z;
        }
        // RenoDX: <<< [Patch: LocalLightHueCorrection]
        _716 = __3__37__0__0__g_manyLightsDataBuffer[_706]._color.w;
        _718 = __3__37__0__0__g_manyLightsDataBuffer[_706]._up.x;
        _719 = __3__37__0__0__g_manyLightsDataBuffer[_706]._up.y;
        _721 = __3__37__0__0__g_manyLightsDataBuffer[_706]._look.x;
        _722 = __3__37__0__0__g_manyLightsDataBuffer[_706]._look.y;
        _724 = (float)((bool)((((float)((uint)((uint)(_696.x & 65535)))) * 0.01560998f) >= 1000.0f));  // [sem: _3__36__0__0__g_manyLightsHitData_load_derived]
        _725 = _709 - _140;
        _726 = _710 - _141;
        _727 = _711 - _142;
        _733 = sqrt(((_725 * _725) + (_726 * _726)) + (_727 * _727));
        _734 = 1.0f / _733;
        _735 = _734 * _725;
        _736 = _734 * _726;
        _737 = _734 * _727;
        _742 = f16tof32(((uint)(_718 & 65535)));
        _743 = f16tof32(((uint)((uint)((uint)(_718)) >> 16)));
        _744 = f16tof32(((uint)(_719 & 65535)));
        _745 = f16tof32(((uint)((uint)((uint)(_719)) >> 16)));
        _747 = rsqrt(dot(float3(_742, _743, _744), float3(_742, _743, _744)));  // [sem: invLength]
        _751 = f16tof32(((uint)(_721 & 65535)));
        _752 = f16tof32(((uint)((uint)((uint)(_721)) >> 16)));
        _753 = f16tof32(((uint)(_722 & 65535)));
        _755 = rsqrt(dot(float3(_751, _752, _753), float3(_751, _752, _753)));  // [sem: invLength]
        _756 = _755 * _751;
        _757 = _755 * _752;
        _758 = _755 * _753;
        if (!(!(_745 >= 0.0f))) {
          _768 = mad(_737, (_747 * _744), mad(_736, (_747 * _743), ((_735 * _742) * _747)));
          _771 = mad(_737, _758, mad(_736, _757, (_756 * _735)));
          _779 = atan((-0.0f - _771) / (-0.0f - _768));
          _782 = (_768 > -0.0f);
          _783 = (_768 == -0.0f);
          _784 = (_771 <= -0.0f);
          _785 = (_771 > -0.0f);
          // [sem: _3__36__0__0__g_lightProfile_sampleLod]
          _802 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_735, _736, _737), float3(_756, _757, _758))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_722)) >> 16)))) * saturate(abs(select(and(_783, _784), 0.5f, select(and(_783, _785), -0.5f, (select(and(_782, _785), (_779 + -3.1415927f), select(and(_782, _784), (_779 + 3.1415927f), _779)) * 0.31830987f)))))) + _745)), 0.0f);
          _808 = (_802.x * _713);
          _809 = (_802.x * _714);
          _810 = (_802.x * _715);
        } else {
          _808 = _713;
          _809 = _714;
          _810 = _715;
        }
        _812 = _exposure2.x;
        _815 = _cavityParams.w;
        _828 = min(min(512.0f, ((_815 * 192.0f) + 128.0f)), ((((min(0.6f, ((_815 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_812 * 8.0f))) * dot(float3(_713, _714, _715), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        _829 = abs(_716);
        _832 = max((_829 * _829), (_733 * _733));
        _834 = _828 * _828;
        _839 = saturate(1.0f - ((_832 * _832) / (_834 * _834)));  // [sem: expr_sat]
        _845 = select((_716 > 99999.0f), 0.0f, _829);
        _846 = _149 * _140;
        _847 = _149 * _141;
        _848 = _149 * _142;
        _849 = _735 * _733;
        _850 = _736 * _733;
        _851 = _737 * _733;
        _852 = -0.0f - _846;
        _853 = -0.0f - _847;
        _854 = -0.0f - _848;
        _855 = dot(float3(_852, _853, _854), float3(_685, _686, _687));
        _856 = _855 * 2.0f;
        _860 = _852 - (_856 * _685);
        _861 = _853 - (_856 * _686);
        _862 = _854 - (_856 * _687);
        _863 = dot(float3(_849, _850, _851), float3(_860, _861, _862));
        _867 = (_860 * _863) - _849;
        _868 = (_861 * _863) - _850;
        _869 = (_862 * _863) - _851;
        _877 = saturate(_845 / sqrt(((_867 * _867) + (_868 * _868)) + (_869 * _869)));  // [sem: expr_sat]
        _881 = (_867 * _877) + _849;
        _882 = (_868 * _877) + _850;
        _883 = (_869 * _877) + _851;
        _885 = rsqrt(dot(float3(_881, _882, _883), float3(_881, _882, _883)));  // [sem: invLength]
        _886 = _881 * _885;
        _887 = _882 * _885;
        _888 = _883 * _885;
        _889 = _886 - _846;
        _890 = _887 - _847;
        _891 = _888 - _848;
        _893 = rsqrt(dot(float3(_889, _890, _891), float3(_889, _890, _891)));  // [sem: invLength]
        _894 = _889 * _893;
        _895 = _890 * _893;
        _896 = _891 * _893;
        _897 = dot(float3(_629, _630, _631), float3(_886, _887, _888));
        _898 = dot(float3(_685, _686, _687), float3(_886, _887, _888));
        _900 = saturate(dot(float3(_685, _686, _687), float3(_852, _853, _854)));  // [sem: expr_sat]
        _902 = saturate(dot(float3(_685, _686, _687), float3(_894, _895, _896)));  // [sem: expr_sat]
        _903 = dot(float3(_852, _853, _854), float3(_894, _895, _896));
        _904 = _623 & -2;
        _907 = or((_623 == 52), (_904 == 66));
        if (_907) {
          _909 = float(_308);
          _910 = float(_309);
          _911 = float(_310);
          _913 = dot(float3(_426, _427, _428), float3(_886, _887, _888));
          _914 = dot(float3(_426, _427, _428), float3(_852, _853, _854));
          _920 = cos(abs(asin(_914) - asin(_913)) * 0.5f);
          _924 = _886 - (_913 * _426);
          _925 = _887 - (_913 * _427);
          _926 = _888 - (_913 * _428);
          _930 = _852 - (_914 * _426);
          _931 = _853 - (_914 * _427);
          _932 = _854 - (_914 * _428);
          // [sem: invLength]
          _939 = rsqrt((dot(float3(_930, _931, _932), float3(_930, _931, _932)) * dot(float3(_924, _925, _926), float3(_924, _925, _926))) + 0.0001f) * dot(float3(_924, _925, _926), float3(_930, _931, _932));
          _943 = sqrt(saturate((_939 * 0.5f) + 0.5f));
          _948 = _debugNormal.x;
          _950 = _debugNormal.y;
          _953 = _globalLightParams.y;
          _958 = _variableRateShadingParams.z;
          _960 = saturate(_958 * _689);  // [sem: expr_sat]
          _961 = _variableRateShadingParams.w;
          _963 = saturate(_961 * _689);  // [sem: expr_sat]
          _964 = _688 * 0.4f;
          _965 = log2(_909);
          _966 = log2(_910);
          _967 = log2(_911);
          _971 = _914 + _913;
          _972 = _971 - (_948 * _628);
          _973 = _943 * 1.4142135f;
          _974 = saturate(asfloat(_953) * _689) * _973;
          _976 = (_972 * _972) * -0.5f;
          _982 = exp2((_976 / (_974 * _974)) * 1.442695f) / (_974 * 2.5066283f);
          _988 = 1.0f - sqrt(saturate((dot(float3(_852, _853, _854), float3(_886, _887, _888)) * 0.5f) + 0.5f));
          _989 = _988 * _988;
          _995 = (_943 * 0.25f) * (((_989 * _989) * (_988 * 0.9534794f)) + 0.046520565f);
          if (_623 == 66) {
            _998 = (_964 * _964) * _973;
            _1010 = (((exp2((_976 / (_998 * _998)) * 1.442695f) / (_998 * 2.5066283f)) + _982) * _995);
          } else {
            _1010 = (_995 * _982);
          }
          _1014 = _971 - _628;
          _1023 = 1.0f / ((1.19f / _920) + (_920 * 0.36f));
          _1028 = ((_1023 * (0.6f - (_939 * 0.8f))) + 1.0f) * _943;
          _1034 = 1.0f - (sqrt(saturate(1.0f - (_1028 * _1028))) * _920);
          _1035 = _1034 * _1034;
          _1039 = 0.9534794f - ((_1035 * _1035) * (_1034 * 0.9534794f));
          _1040 = _1023 * _1028;
          _1045 = (sqrt(1.0f - (_1040 * _1040)) * 0.5f) / _920;
          _1057 = ((_1039 * _1039) * (exp2((((_1014 * _1014) * -0.5f) / (_960 * _960)) * 1.442695f) / (_960 * 2.5066283f))) * exp2(-5.741926f - (_939 * 5.265837f));
          _1061 = _971 - (_950 * _628);
          _1071 = 1.0f - (_920 * 0.5f);
          _1072 = _1071 * _1071;
          _1076 = (_1072 * _1072) * (0.9534794f - (_920 * 0.4767397f));
          _1078 = 0.9534794f - _1076;
          _1079 = 0.8f / _920;
          _1095 = (((_1078 * _1078) * (_1076 + 0.046520565f)) * (exp2((((_1061 * _1061) * -0.5f) / (_963 * _963)) * 1.442695f) / (_963 * 2.5066283f))) * exp2((_939 * 24.525816f) + -24.208424f);
          _1102 = saturate(_898);  // [sem: _898_sat]
          _1115 = -0.0f - _1102;
          _1126 = saturate((_898 + 1.0f) * 0.25f);  // [sem: expr_sat]
          _1131 = max(0.001f, dot(float3(_909, _910, _911), float3(0.3f, 0.59f, 0.11f)));
          _1132 = 1.0f - _724;
          _1148 = ((((1.0f - abs(_898)) - _1126) * 0.33f) + _1126) * 0.039788734f;
          _1487 = (((exp2(log2(_909 / _1131) * _1132) * _1148) * sqrt(_909)) - min(0.0f, (((_1095 * exp2(log2(exp2(_965)) * _1079)) + (_1057 * exp2(_1045 * _965))) * _1115)));
          _1488 = (((exp2(log2(_910 / _1131) * _1132) * _1148) * sqrt(_910)) - min(0.0f, (((_1095 * exp2(log2(exp2(_966)) * _1079)) + (_1057 * exp2(_1045 * _966))) * _1115)));
          _1489 = (((exp2(log2(_911 / _1131) * _1132) * _1148) * sqrt(_911)) - min(0.0f, (((_1095 * exp2(log2(exp2(_967)) * _1079)) + (_1057 * exp2(_1045 * _967))) * _1115)));
          _1490 = (min(0.0f, (-0.0f - ((_1010 * _625) * _1102))) * -0.31830987f);
          _1491 = (min(0.0f, (-0.0f - ((_1010 * _626) * _1102))) * -0.31830987f);
          _1492 = (min(0.0f, (-0.0f - ((_1010 * _627) * _1102))) * -0.31830987f);
          _1493 = 0.0f;
        } else {
          if (or((_623 == 33), (_623 == 53))) {
            _1163 = float(_308);
            _1164 = float(_309);
            _1165 = float(_310);
            _1167 = _effectiveMetallicForVelvet;
            _1181 = max(dot(float3(_1163, _1164, _1165), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
            _1185 = sqrt(_1163) - _1181;
            _1186 = sqrt(_1164) - _1181;
            _1187 = sqrt(_1165) - _1181;
            _1194 = saturate(1.0f - (pow(_900, 4.0f)));  // [sem: expr_sat]
            _1207 = (((_1186 * _476) + _1181) + ((_1186 * (_478 - _476)) * _1194)) * _477;
            _1210 = saturate(1.0f - saturate(_903));  // [sem: expr_sat]
            _1211 = _1210 * _1210;
            _1213 = (_1211 * _1211) * _1210;
            _1216 = _1213 * saturate(_1207 * 50.0f);
            _1217 = 1.0f - _1213;
            _1218 = _1217 * _477;
            _1222 = (_1218 * (((_1185 * _476) + _1181) + (_1194 * (_1185 * (_478 - _476))))) + _1216;
            _1223 = (_1217 * _1207) + _1216;
            _1224 = (_1218 * (((_1187 * _476) + _1181) + ((_1187 * (_478 - _476)) * _1194))) + _1216;
            _1225 = min(_902, 0.9999f);
            _1226 = _1225 * _1225;
            _1227 = 1.0f - _1226;
            _1239 = (((exp2(((-0.0f - _1226) / (_1227 * _690)) * 1.442695f) * 4.0f) / (_1227 * _1227)) + 1.0f) / ((_690 * 12.566371f) + 3.1415927f);
            _1243 = ((_900 + _898) - (_900 * _898)) * 4.0f;
            _1247 = (_1222 * _1239) / _1243;
            _1248 = (_1223 * _1239) / _1243;
            _1249 = (_1224 * _1239) / _1243;
            _1250 = 1.0f - _689;
            _1262 = (((_902 * _690) - _902) * _902) + 1.0f;
            _1266 = (_690 / ((_1262 * _1262) * 3.1415927f)) * (0.5f / ((((_900 * _1250) + _689) * _897) + (_900 * ((_897 * _1250) + _689))));
            _1282 = saturate(_898);  // [sem: _898_sat]
            _1487 = 0.0f;
            _1488 = 0.0f;
            _1489 = 0.0f;
            _1490 = ((((max((_1266 * _1222), 0.0f) - _1247) * _476) + _1247) * _1282);
            _1491 = ((((max((_1266 * _1223), 0.0f) - _1248) * _476) + _1248) * _1282);
            _1492 = ((((max((_1266 * _1224), 0.0f) - _1249) * _476) + _1249) * _1282);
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
            float _rndx_velvet_mod = (((saturate(1.0f - _1167) + -1.0f) * _478) + 1.0f);
            if (DIFFUSE_BRDF_MODE >= 2.0f) {
              float _rndx_sNdotL2 = saturate(_897);
              float _rndx_LdotV2 = dot(float3(_886, _887, _888), float3(_852, _853, _854));
              _1493 = (_rndx_sNdotL2 * EON_DiffuseScalar(_rndx_sNdotL2, _900, _rndx_LdotV2, _688)) * _rndx_velvet_mod;
            } else if (DIFFUSE_BRDF_MODE >= 1.0f) {
              float _rndx_sNdotL2 = saturate(_897);
              _1493 = (_rndx_sNdotL2 * HammonDiffuseScalar(_rndx_sNdotL2, _900, _902, _903, _688)) * _rndx_velvet_mod;
            } else {
              _1493 = ((saturate(_897) * 0.31830987f) * (((saturate(1.0f - _1167) + -1.0f) * _478) + 1.0f));
            }
            // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
          } else {
            if (!(_897 <= 0.0f)) {
              _1290 = saturate(1.0f - _903);  // [sem: expr_sat]
              _1291 = _1290 * _1290;
              _1293 = (_1291 * _1291) * _1290;
              _1296 = _1293 * saturate(_652 * 50.0f);
              _1297 = 1.0f - _1293;
              _1305 = saturate(_898);  // [sem: _898_sat]
              _1306 = 1.0f - _689;
              _1318 = (((_902 * _690) - _902) * _902) + 1.0f;
              _1322 = (_690 / ((_1318 * _1318) * 3.1415927f)) * (0.5f / ((((_900 * _1306) + _689) * _898) + (_900 * ((_898 * _1306) + _689))));
              _1333 = (max((((_1297 * _651) + _1296) * _1322), 0.0f) * _1305);
              _1334 = (max((((_1297 * _652) + _1296) * _1322), 0.0f) * _1305);
              _1335 = (max((((_1297 * _653) + _1296) * _1322), 0.0f) * _1305);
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
                float _rndx_sNdotL = saturate(_897);
                float _rndx_LdotV = dot(float3(_886, _887, _888), float3(_852, _853, _854));
                _1336 = _rndx_sNdotL * EON_DiffuseScalar(_rndx_sNdotL, _900, _rndx_LdotV, _688);
              } else if (DIFFUSE_BRDF_MODE >= 1.0f) {
                float _rndx_sNdotL = saturate(_897);
                _1336 = _rndx_sNdotL * HammonDiffuseScalar(_rndx_sNdotL, _900, _902, _903, _688);
              } else {
                _1336 = (_897 * 0.31830987f);
              }
              // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
            } else {
              _1333 = 0.0f;
              _1334 = 0.0f;
              _1335 = 0.0f;
              _1336 = 0.0f;
            }
            if (_358) {
              if (!(_623 == 65)) {
                _1344 = saturate(1.0f - _903);  // [sem: expr_sat]
                _1345 = _1344 * _1344;
                _1347 = (_1345 * _1345) * _1344;
                _1350 = _1347 * saturate(_652 * 50.0f);
                _1351 = 1.0f - _1347;
                _1359 = 1.0f - _693;
                _1371 = (((_902 * _694) - _902) * _902) + 1.0f;
                _1375 = (_694 / ((_1371 * _1371) * 3.1415927f)) * (0.5f / ((((_900 * _1359) + _693) * _898) + (_900 * ((_898 * _1359) + _693))));
                _1382 = saturate(_898) * 0.39990234f;
                _1487 = 0.0f;
                _1488 = 0.0f;
                _1489 = 0.0f;
                _1490 = ((max((((_1351 * _651) + _1350) * _1375), 0.0f) * _1382) + (_1333 * 0.60009766f));
                _1491 = ((max((((_1351 * _652) + _1350) * _1375), 0.0f) * _1382) + (_1334 * 0.60009766f));
                _1492 = ((max((((_1351 * _653) + _1350) * _1375), 0.0f) * _1382) + (_1335 * 0.60009766f));
                _1493 = _1336;
              } else {
                _1487 = 0.0f;
                _1488 = 0.0f;
                _1489 = 0.0f;
                _1490 = _1333;
                _1491 = _1334;
                _1492 = _1335;
                _1493 = _1336;
              }
            } else {
              if (or((_623 == 37), (_623 == 54))) {
                _1394 = -0.0f - _860;
                _1395 = -0.0f - _861;
                _1396 = -0.0f - _862;
                _1398 = dot(float3(_1394, _1395, _1396), float3(_685, _686, _687)) * 2.0f;
                _1402 = _1394 - (_1398 * _685);
                _1403 = _1395 - (_1398 * _686);
                _1404 = _1396 - (_1398 * _687);
                _1405 = dot(float3(_849, _850, _851), float3(_1402, _1403, _1404));
                _1409 = (_1402 * _1405) - _849;
                _1410 = (_1403 * _1405) - _850;
                _1411 = (_1404 * _1405) - _851;
                _1419 = saturate(_845 / sqrt(((_1409 * _1409) + (_1410 * _1410)) + (_1411 * _1411)));  // [sem: expr_sat]
                _1423 = (_1409 * _1419) + _849;
                _1424 = (_1410 * _1419) + _850;
                _1425 = (_1411 * _1419) + _851;
                _1427 = rsqrt(dot(float3(_1423, _1424, _1425), float3(_1423, _1424, _1425)));  // [sem: invLength]
                _1428 = _1423 * _1427;
                _1429 = _1424 * _1427;
                _1430 = _1425 * _1427;
                _1431 = _1428 - _860;
                _1432 = _1429 - _861;
                _1433 = _1430 - _862;
                _1435 = rsqrt(dot(float3(_1431, _1432, _1433), float3(_1431, _1432, _1433)));  // [sem: invLength]
                _1439 = dot(float3(_685, _686, _687), float3(_1428, _1429, _1430));
                _1441 = saturate(dot(float3(_685, _686, _687), float3(_1394, _1395, _1396)));  // [sem: expr_sat]
                // [sem: expr_sat]
                _1443 = saturate(dot(float3(_685, _686, _687), float3((_1431 * _1435), (_1432 * _1435), (_1433 * _1435))));
                _1444 = saturate(_1439);  // [sem: _1439_sat]
                _1458 = 1.0f - ((_1443 * _1443) * 0.9f);
                _1461 = (0.03183099f / (_1458 * _1458)) * (0.5f / ((((_1441 * 0.9f) + 0.1f) * _1439) + (_1441 * ((_1439 * 0.9f) + 0.1f))));
                _1487 = 0.0f;
                _1488 = 0.0f;
                _1489 = 0.0f;
                _1490 = (((float(half(max((_1461 * float(_308)), 0.0f) * _1444)) - _1333) * 0.875f) + _1333);
                _1491 = (((float(half(max((_1461 * float(_309)), 0.0f) * _1444)) - _1334) * 0.875f) + _1334);
                _1492 = (((float(half(max((_1461 * float(_310)), 0.0f) * _1444)) - _1335) * 0.875f) + _1335);
                _1493 = _1336;
              } else {
                _1487 = 0.0f;
                _1488 = 0.0f;
                _1489 = 0.0f;
                _1490 = _1333;
                _1491 = _1334;
                _1492 = _1335;
                _1493 = _1336;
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
        if (DIFFRACTION > 0.0f && float(_624) > 0.0f) {
          float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
              _902, _900, _688,
              float2(_98, _99), (_nearFarProj.x / _89),
              float3(_894, _895, _896),
              float3(_685, _686, _687),
              float3(_651, _652, _653));
          float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * float(_624));
          _1490 *= _rndx_dMod.x;
          _1491 *= _rndx_dMod.y;
          _1492 *= _rndx_dMod.z;
        }
        // RenoDX: <<< [Patch: MaterialDiffraction]
        // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
        // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
        //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
        //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
        //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
        if (SMOOTH_TERMINATOR > 0.0f) {
          float _rndx_st = CallistoSmoothTerminator(_897, _903, _902, SMOOTH_TERMINATOR, 0.5f);
          _1493 *= _rndx_st;
          _1490 *= _rndx_st;
          _1491 *= _rndx_st;
          _1492 *= _rndx_st;
        }
        // RenoDX: <<< [Patch: MaterialSmoothTerminator]
        _1495 = saturate((_839 * _839) * (1.0f / _832)) * (_724 * asfloat(_696.y));  // [sem: expr_sat]
        _1496 = _1495 * _808;
        _1497 = _1495 * _809;
        _1498 = _1495 * _810;
        if (_907) {
          _1509 = ((half)(_389 * 2.0h)) + -1.0h;
          _1510 = ((half)(_390 * 2.0h)) + -1.0h;
          _1511 = ((half)(_391 * 2.0h)) + -1.0h;
          _1513 = rsqrt((half)(dot(half3(_1509, _1510, _1511), half3(_1509, _1510, _1511))));  // [sem: invLength]
          _1521 = 0.0h;
          _1522 = float(_1513 * _1509);
          _1523 = float(_1513 * _1510);
          _1524 = float(_1513 * _1511);
        } else {
          _1521 = _624;
          _1522 = 0.0f;
          _1523 = 1.0f;
          _1524 = 0.0f;
        }
        _1525 = float(_184);
        _1526 = (_904 == 64);
        if ((((int)(uint)(_1526)) & (((int)(uint)(_202)) ^ 1)) == 0) {
          _1544 = saturate(exp2((_1525 * _1525) * ((_88 / _89) * -0.00577078f)));  // [sem: expr_sat]
        } else {
          _1534 = _cavityParams.z;
          _1544 = select((_1534 > 0.0f), select(_202, 0.0f, _393), 1.0f);  // [sem: expr_sat]
        }
        _1545 = _cavityParams.x;
        _1547 = select((_1545 == 0.0f), 1.0f, _1544);
        _1548 = float(_1521);
        _1549 = float(_308);
        _1550 = float(_309);
        _1551 = float(_310);
        _1552 = saturate(_855);  // [sem: _855_sat]
        _1557 = 0.7f / min(max(max(max(_1549, _1550), _1551), 0.01f), 0.7f);
        _1567 = (((_1557 * _1549) + -0.04f) * _1548) + 0.04f;
        _1568 = (((_1557 * _1550) + -0.04f) * _1548) + 0.04f;
        _1569 = (((_1557 * _1551) + -0.04f) * _1548) + 0.04f;
        if (_1526) {
          _1575 = (_1567 * _1547);
          _1576 = (_1568 * _1547);
          _1577 = (_1569 * _1547);
        } else {
          _1575 = _1567;
          _1576 = _1568;
          _1577 = _1569;
        }
        _1579 = _1549 * 0.875f;
        _1580 = _1550 * 0.875f;
        _1581 = _1551 * 0.875f;
        bool __defer_1574_1692 = false;
        if (!(_623 == 37)) {
          _1583 = (_623 == 54);
          _1584 = select(_1583, _1579, _1575);
          _1585 = select(_1583, _1580, _1576);
          _1586 = select(_1583, _1581, _1577);
          if (_907) {
            // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
            _1598 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1522, _1523, _1524), float3(_846, _847, _848)))))), (1.0f - max(0.75f, (_688 * 2.0f)))), 0.0f);
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _1604 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1552), (1.0f - _688)), 0.0f);
            _1614 = (lerp(_1598.y, _1604.y, _622)) + ((lerp(_1598.x, _1604.x, _622)) * 0.01f);  // [sem: blended]
            _1781 = _1614;
            _1782 = _1614;
            _1783 = _1614;
          } else {
            if ((uint)((int)(_623) + (int)(-97)) < (uint)2) {
              if (!(abs(_246) > 0.99f)) {
                _1622 = -0.0f - _247;
                _1624 = rsqrt(dot(float3(_1622, 0.0f, _245), float3(_1622, 0.0f, _245)));  // [sem: invLength]
                _1628 = (_1624 * _1622);
                _1629 = (_1624 * _245);
              } else {
                _1628 = 1.0f;
                _1629 = 0.0f;
              }
              _1631 = -0.0f - (_246 * _1629);
              _1634 = (_1629 * _245) - (_1628 * _247);
              _1635 = _1628 * _246;
              _1637 = rsqrt(dot(float3(_1631, _1634, _1635), float3(_1631, _1634, _1635)));  // [sem: invLength]
              _1642 = _viewPos.x;
              _1643 = _viewPos.y;
              _1644 = _viewPos.z;
              _1645 = _1642 + _140;
              _1646 = _1643 + _141;
              _1647 = _1644 + _142;
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _1652 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_1628, 0.0f, _1629), float3(_1645, _1646, _1647)), dot(float3((_1637 * _1631), (_1634 * _1637), (_1637 * _1635)), float3(_1645, _1646, _1647))), 0.0f);
              _1656 = _1652.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
              _1657 = _1652.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
              _1658 = _1652.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
              _1660 = rsqrt(dot(float3(_1656, _1657, _1658), float3(_1656, _1657, _1658)));  // [sem: invLength]
              _1664 = (_1656 * _1660) + _685;
              _1665 = (_1657 * _1660) + _686;
              _1666 = (_1658 * _1660) + _687;
              _1668 = rsqrt(dot(float3(_1664, _1665, _1666), float3(_1664, _1665, _1666)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _1681 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1552), (1.0f - _688)), 0.0f);
              _1688 = _1681.y + (exp2(log2(saturate(dot(float3(_852, _853, _854), float3((_1664 * _1668), (_1665 * _1668), (_1666 * _1668))))) * 32.0f) * 2.5f);
              _1781 = (_1688 + (_1681.x * _1584));
              _1782 = (_1688 + (_1681.x * _1585));
              _1783 = (_1688 + (_1681.x * _1586));
            } else {
              _1693 = _1584;
              _1694 = _1585;
              _1695 = _1586;
              __defer_1574_1692 = true;
            }
          }
        } else {
          _1693 = _1579;
          _1694 = _1580;
          _1695 = _1581;
          __defer_1574_1692 = true;
        }
        if (__defer_1574_1692) {
          bool __defer_1692_1763 = false;
          if (_1526) {
            if (_623 == 65) {
              _1764 = _1693;
              _1765 = _1694;
              _1766 = _1695;
              __defer_1692_1763 = true;
            } else {
              _1701 = min(0.99f, _1552);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _1706 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1701, saturate(1.0f - (_688 * 1.33f))), 0.0f);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _1711 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1701, saturate(1.0f - (_688 * 0.47998047f))), 0.0f);
              _1715 = (_1711.x + _1706.x) * 0.5f;
              _1717 = (_1711.y + _1706.y) * 0.5f;
              _1781 = ((_1715 * _1693) + _1717);
              _1782 = ((_1715 * _1694) + _1717);
              _1783 = ((_1715 * _1695) + _1717);
            }
          } else {
            if (or((_623 == 33), (_623 == 53))) {
              _1734 = max(dot(float3(_1549, _1550, _1551), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
              _1738 = sqrt(_1549) - _1734;
              _1739 = sqrt(_1550) - _1734;
              _1740 = sqrt(_1551) - _1734;
              _1747 = saturate(1.0f - (pow(_1552, 4.0f)));  // [sem: expr_sat]
              _1764 = ((((_1738 * _476) + _1734) + (_1747 * (_1738 * (_478 - _476)))) * _477);
              _1765 = ((((_1739 * _476) + _1734) + ((_1739 * (_478 - _476)) * _1747)) * _477);
              _1766 = ((((_1740 * _476) + _1734) + ((_1740 * (_478 - _476)) * _1747)) * _477);
            } else {
              _1764 = _1693;
              _1765 = _1694;
              _1766 = _1695;
            }
            __defer_1692_1763 = true;
          }
          if (__defer_1692_1763) {
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _1771 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1552), (1.0f - _688)), 0.0f);
            _1781 = ((_1771.x * _1764) + _1771.y);
            _1782 = ((_1771.x * _1765) + _1771.y);
            _1783 = ((_1771.x * _1766) + _1771.y);
          }
        }
        _1787 = (_1490 * _1496) / max(0.01f, _1781);
        _1788 = (_1491 * _1497) / max(0.01f, _1782);
        _1789 = (_1492 * _1498) / max(0.01f, _1783);
        _1790 = dot(float3(_1787, _1788, _1789), float3(0.212671f, 0.71516f, 0.072169f));
        _1792 = _exposure3.w;
        _1796 = min((_1792 * 8192.0f), _1790) / max(1e-06f, _1790);
        _1798 = _exposure4.x;
        _1811 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_1787 * _1796)))));
        _1812 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_1788 * _1796)))));
        _1813 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_1789 * _1796)))));
        _1829 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - ((_1496 * (_1493 + _1487)) * _1798)))));
        _1830 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - ((_1497 * (_1493 + _1488)) * _1798)))));
        _1831 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - ((_1498 * (_1493 + _1489)) * _1798)))));
        _1832 = dot(float3(_1829, _1830, _1831), float3(0.212671f, 0.71516f, 0.072169f));
        __3__38__0__1__g_sceneDiffuseUAV[int2(_59, _61)] = float4(_1829, _1830, _1831, 0.0f);
        [branch]
        if (or(or(or((_1811 > 0.0f), (_1812 > 0.0f)), (_1813 > 0.0f)), (_1832 > 0.0f))) {
          __3__38__0__1__g_specularResultUAV[int2(_59, _61)] = float4(_1811, _1812, _1813, _1832);
        }
      }
    }
  }
}
