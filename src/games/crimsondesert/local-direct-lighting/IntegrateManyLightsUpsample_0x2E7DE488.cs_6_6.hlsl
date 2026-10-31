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

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t62, space36);

RWTexture2D<float4> __3__38__0__1__g_sceneDiffuseUAV : register(u4, space38);

RWTexture2D<float4> __3__38__0__1__g_specularResultUAV : register(u7, space38);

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
  float _505;
  float _506;
  float _510;
  half _511;
  float _513;
  half _514;
  float _573;
  int _574;
  half _575;
  float _576;
  float _577;
  float _578;
  float _579;
  half _593;
  float _646;
  float _647;
  float _648;
  float _769;
  float _770;
  float _771;
  float _971;
  float _1294;
  float _1295;
  float _1296;
  float _1297;
  float _1448;
  float _1449;
  float _1450;
  float _1451;
  float _1452;
  float _1453;
  float _1454;
  half _1482;
  float _1483;
  float _1484;
  float _1485;
  float _1505;
  float _1536;
  float _1537;
  float _1538;
  float _1589;
  float _1590;
  float _1654;
  float _1655;
  float _1656;
  float _1725;
  float _1726;
  float _1727;
  float _1742;
  float _1743;
  float _1744;
  uint _76;
  float _80;
  int _85;
  int _86;
  float _89;
  float _91;
  float _92;
  float _98;
  float _99;
  float _101;
  float _103;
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
  bool _430;
  uint _460;
  int _462;
  float4 _469;
  float _479;
  bool _481;
  bool _482;
  float _489;
  float _515;
  float _530;
  float _534;
  float4 _539;
  float _546;
  float _547;
  float _548;
  float _549;
  float _556;
  float _557;
  float _558;
  half _599;
  float _612;
  float _613;
  float _614;
  float _615;
  float _616;
  float _617;
  float _626;
  float _627;
  float _628;
  float _629;
  float _632;
  float _637;
  float _638;
  float _639;
  float _641;
  float _649;
  float _650;
  float _651;
  float _653;
  float _654;
  float _655;
  uint2 _657;
  int _667;
  float _670;
  float _671;
  float _672;
  float _674;
  float _675;
  float _676;
  float _677;
  int _679;
  int _680;
  int _682;
  int _683;
  float _685;
  float _686;
  float _687;
  float _688;
  float _694;
  float _695;
  float _696;
  float _697;
  float _698;
  float _703;
  float _704;
  float _705;
  float _706;
  float _708;
  float _712;
  float _713;
  float _714;
  float _716;
  float _717;
  float _718;
  float _719;
  float _729;
  float _732;
  float _740;
  bool _743;
  bool _744;
  bool _745;
  bool _746;
  float _763;
  float _789;
  float _790;
  float _793;
  float _795;
  float _800;
  float _806;
  float _807;
  float _808;
  float _809;
  float _810;
  float _811;
  float _812;
  float _813;
  float _814;
  float _815;
  float _816;
  float _817;
  float _821;
  float _822;
  float _823;
  float _824;
  float _828;
  float _829;
  float _830;
  float _838;
  float _842;
  float _843;
  float _844;
  float _846;
  float _847;
  float _848;
  float _849;
  float _850;
  float _851;
  float _852;
  float _854;
  float _855;
  float _856;
  float _857;
  float _858;
  float _859;
  float _861;
  float _863;
  float _864;
  int _865;
  bool _868;
  float _870;
  float _871;
  float _872;
  float _874;
  float _875;
  float _881;
  float _885;
  float _886;
  float _887;
  float _891;
  float _892;
  float _893;
  float _900;
  float _904;
  float _921;
  float _924;
  float _925;
  float _926;
  float _927;
  float _928;
  float _932;
  float _933;
  float _934;
  float _935;
  float _937;
  float _943;
  float _949;
  float _950;
  float _956;
  float _959;
  float _975;
  float _984;
  float _989;
  float _995;
  float _996;
  float _1000;
  float _1001;
  float _1006;
  float _1018;
  float _1022;
  float _1032;
  float _1033;
  float _1037;
  float _1039;
  float _1040;
  float _1056;
  float _1063;
  float _1076;
  float _1087;
  float _1092;
  float _1093;
  float _1109;
  float _1124;
  float _1125;
  float _1126;
  float _1142;
  float _1146;
  float _1147;
  float _1148;
  float _1155;
  float _1168;
  float _1171;
  float _1172;
  float _1174;
  float _1177;
  float _1178;
  float _1179;
  float _1183;
  float _1184;
  float _1185;
  float _1186;
  float _1187;
  float _1188;
  float _1200;
  float _1204;
  float _1208;
  float _1209;
  float _1210;
  float _1211;
  float _1223;
  float _1227;
  float _1243;
  float _1251;
  float _1252;
  float _1254;
  float _1257;
  float _1258;
  float _1266;
  float _1267;
  float _1279;
  float _1283;
  float _1305;
  float _1306;
  float _1308;
  float _1311;
  float _1312;
  float _1320;
  float _1332;
  float _1336;
  float _1343;
  float _1355;
  float _1356;
  float _1357;
  float _1359;
  float _1363;
  float _1364;
  float _1365;
  float _1366;
  float _1370;
  float _1371;
  float _1372;
  float _1380;
  float _1384;
  float _1385;
  float _1386;
  float _1388;
  float _1389;
  float _1390;
  float _1391;
  float _1392;
  float _1393;
  float _1394;
  float _1396;
  float _1400;
  float _1402;
  float _1404;
  float _1405;
  float _1419;
  float _1422;
  float _1456;
  float _1457;
  float _1458;
  float _1459;
  half _1470;
  half _1471;
  half _1472;
  half _1474;
  float _1486;
  bool _1487;
  float _1508;
  float _1509;
  float _1510;
  float _1511;
  float _1512;
  float _1513;
  float _1518;
  float _1528;
  float _1529;
  float _1530;
  float _1540;
  float _1541;
  float _1542;
  bool _1544;
  float _1545;
  float _1546;
  float _1547;
  float2 _1559;
  float2 _1565;
  float _1575;
  float _1583;
  float _1585;
  float _1592;
  float _1595;
  float _1596;
  float _1598;
  float _1606;
  float _1607;
  float _1608;
  float4 _1613;
  float _1617;
  float _1618;
  float _1619;
  float _1621;
  float _1625;
  float _1626;
  float _1627;
  float _1629;
  float2 _1642;
  float _1649;
  float _1662;
  float2 _1667;
  float2 _1672;
  float _1676;
  float _1678;
  float _1695;
  float _1699;
  float _1700;
  float _1701;
  float _1708;
  float2 _1732;
  float _1748;
  float _1749;
  float _1750;
  float _1751;
  float _1757;
  float _1772;
  float _1773;
  float _1774;
  float _1790;
  float _1791;
  float _1792;
  float _1793;
  int _22[4];
  _30 = (int)(SV_GroupID.x) & 3;
  _31 = (uint)((uint)(_30)) >> 1;
  _39 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 5))]);
  _22[0] = _39.x;
  _22[1] = _39.y;
  _22[2] = _39.z;
  _22[3] = _39.w;
  _49 = _22[(((uint)(SV_GroupID.x) >> 3) & 3)];
  _53 = select((((int)(SV_GroupID.x) & 4) == 0), _49, ((uint)((uint)(_49)) >> 16));
  _59 = (uint)((uint)((uint)((int)((int)(_30) - (int)((int)(_31) << 1)) << 4)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_53)) << 5)) & 8160));
  _61 = (uint)((uint)((uint)((int)(_31) << 4)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_53)) >> 3) & 8160));
  [branch]
  if (!(((((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((uint)((uint)(_59)) >> 5), ((uint)((uint)(_61)) >> 5), 0)))).x) & 1) == 0)) {
    if (_lightingParams.z > 0.0f) {
      _76 = __3__36__0__0__g_depthStencil.Load(int3(_59, _61, 0));  // [sem: _3__36__0__0__g_depthStencil_load]
      _80 = ((float)((uint)((uint)(_76.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
      if (!((_80 < 1e-07f) || (_80 == 1.0f))) {
        _85 = (uint)((uint)(_76.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _86 = _85 & 127;
        _89 = max(1e-07f, _80);
        _91 = (float)((uint)((uint)(_59)));
        _92 = (float)((uint)((uint)(_61)));
        _98 = _bufferSizeAndInvSize.z * (_91 + 0.5f);
        _99 = _bufferSizeAndInvSize.w * (_92 + 0.5f);
        _101 = (_98 * 2.0f) + -1.0f;
        _103 = 1.0f - (_99 * 2.0f);
        _139 = mad((_invViewProjRelative[3].z), _89, mad((_invViewProjRelative[3].y), _103, (_101 * (_invViewProjRelative[3].x)))) + (_invViewProjRelative[3].w);
        _140 = (mad((_invViewProjRelative[0].z), _89, mad((_invViewProjRelative[0].y), _103, (_101 * (_invViewProjRelative[0].x)))) + (_invViewProjRelative[0].w)) / _139;
        _141 = (mad((_invViewProjRelative[1].z), _89, mad((_invViewProjRelative[1].y), _103, (_101 * (_invViewProjRelative[1].x)))) + (_invViewProjRelative[1].w)) / _139;
        _142 = (mad((_invViewProjRelative[2].z), _89, mad((_invViewProjRelative[2].y), _103, (_101 * (_invViewProjRelative[2].x)))) + (_invViewProjRelative[2].w)) / _139;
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
        if ((uint)_86 > (uint)10) {
          _319 = select((((uint)_86 < (uint)20) || (_86 == 107)), 0.0f, _312);
          _323 = (int)(_86) + (int)(-105);
          if (!((_314 == 96) || (_86 == 98))) {
            if ((uint)_323 < (uint)2) {
              if (_200 == 1) {
                _339 = 0.0h;
              } else {
                _339 = _319;
              }
              _340 = (_86 == 40);
              if (!((uint)_323 < (uint)2)) {
                _343 = _339;
                _344 = _340;
                if (!((_314 == 26) || (_86 == 28))) {
                  _349 = _344;
                  _350 = _343;
                  _353 = _349;
                  _354 = _350;
                  _355 = (_86 == 107);
                } else {
                  _353 = _344;
                  _354 = _343;
                  _355 = true;
                }
              } else {
                _353 = _340;
                _354 = _339;
                _355 = true;
              }
            } else {
              if (_86 == 65) {
                _339 = 0.0h;
                _340 = (_86 == 40);
                if (!((uint)_323 < (uint)2)) {
                  _343 = _339;
                  _344 = _340;
                  if (!((_314 == 26) || (_86 == 28))) {
                    _349 = _344;
                    _350 = _343;
                    _353 = _349;
                    _354 = _350;
                    _355 = (_86 == 107);
                  } else {
                    _353 = _344;
                    _354 = _343;
                    _355 = true;
                  }
                } else {
                  _353 = _340;
                  _354 = _339;
                  _355 = true;
                }
              } else {
                if ((_86 == 24) || (_86 == 29)) {
                  _343 = 0.0h;
                  _344 = (_86 == 40);
                  if (!((_314 == 26) || (_86 == 28))) {
                    _349 = _344;
                    _350 = _343;
                    _353 = _349;
                    _354 = _350;
                    _355 = (_86 == 107);
                  } else {
                    _353 = _344;
                    _354 = _343;
                    _355 = true;
                  }
                } else {
                  if (_86 == 19) {
                    _349 = true;
                    _350 = _319;
                    _353 = _349;
                    _354 = _350;
                    _355 = (_86 == 107);
                  } else {
                    _339 = _319;
                    _340 = (_86 == 40);
                    if (!((uint)_323 < (uint)2)) {
                      _343 = _339;
                      _344 = _340;
                      if (!((_314 == 26) || (_86 == 28))) {
                        _349 = _344;
                        _350 = _343;
                        _353 = _349;
                        _354 = _350;
                        _355 = (_86 == 107);
                      } else {
                        _353 = _344;
                        _354 = _343;
                        _355 = true;
                      }
                    } else {
                      _353 = _340;
                      _354 = _339;
                      _355 = true;
                    }
                  }
                }
              }
            }
          } else {
            _339 = 0.0h;
            _340 = (_86 == 40);
            if (!((uint)_323 < (uint)2)) {
              _343 = _339;
              _344 = _340;
              if (!((_314 == 26) || (_86 == 28))) {
                _349 = _344;
                _350 = _343;
                _353 = _349;
                _354 = _350;
                _355 = (_86 == 107);
              } else {
                _353 = _344;
                _354 = _343;
                _355 = true;
              }
            } else {
              _353 = _340;
              _354 = _339;
              _355 = true;
            }
          }
        } else {
          _349 = false;
          _350 = _312;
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
          _362 = select((_86 == 55), 0.0f, _354);
          if (!((_86 == 54) || ((_86 == 33) || ((_86 == 53) || (_314 == 66))))) {
            _371 = _362;
            __branch_chain_352 = true;
          } else {
            __branch_chain_352 = false;
          }
        }
        if (__branch_chain_352) {
          if ((_86 == 55) || _358) {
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
        _430 = (_lightingParams.x > 0.5f);
        if (_430) {
          _437 = (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_98, _99), 0.0f))).y);
        } else {
          _437 = 0.0f;
        }
        if (!(_86 == 33)) {
          if (_86 == 54) {
            if ((((int)((uint)((half)(((half)(_391 * 255.0h)) + 0.5h)))) & 112) == 0) {
              _475 = 52;
              _476 = 0.0f;
              _477 = 0.0f;
              _478 = 0.0f;
            } else {
              _460 = (uint)((float(_391) * 255.0f) + 0.5f);
              _462 = ((uint)((uint)(_460)) >> 4) & 7;
              if (!(_462 == 0)) {
                _469 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_462) + (int)(1)))];
                _475 = _86;
                _476 = min((1.0f - _469.y), _469.x);
                _477 = (((float)((uint)((uint)(_460 & 15)))) * 0.06666667f);
                _478 = _469.x;
              } else {
                _475 = _86;
                _476 = 0.0f;
                _477 = 0.0f;
                _478 = 0.0f;
              }
            }
          } else {
            [branch]
            if (_86 == 55) {
              if ((((int)((uint)((half)(((half)(_391 * 255.0h)) + 0.5h)))) & 127) == 0) {
                _475 = 52;
                _476 = 0.0f;
                _477 = 0.0f;
                _478 = 0.0f;
              } else {
                _475 = 55;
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
          _460 = (uint)((float(_391) * 255.0f) + 0.5f);
          _462 = ((uint)((uint)(_460)) >> 4) & 7;
          if (!(_462 == 0)) {
            _469 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_462) + (int)(1)))];
            _475 = _86;
            _476 = min((1.0f - _469.y), _469.x);
            _477 = (((float)((uint)((uint)(_460 & 15)))) * 0.06666667f);
            _478 = _469.x;
          } else {
            _475 = _86;
            _476 = 0.0f;
            _477 = 0.0f;
            _478 = 0.0f;
          }
        }
        _479 = float(_388);
        _481 = ((_475 & 126) == 66);
        _482 = (_475 == 53);
        if (_482 || _481) {
          _489 = (float)((uint)((uint)(((int)((uint)((uint)(_frameNumber.x)) * (uint)(73))) & 127)));
          if (_482 || (_475 == 67)) {
            if (!(_479 > (frac(frac(dot(float2(((_489 * 32.665f) + _91), ((_489 * 11.815f) + _92)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f))) {
              if (_482) {
                _505 = 1.0f;
                _506 = 0.0f;
                _510 = _505;
                _511 = (half)(half(_506));
                _513 = _510;
                _514 = _511;
                _515 = float(_311);
                _530 = (_148 * 2.0f) + 1.0f;
                _534 = (_513 * 7.0f) + 1.0f;
                // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                _539 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_140, _141, _142), float3(((_428 * _246) - (_427 * _247)), ((_426 * _247) - (_428 * _245)), ((_427 * _245) - (_426 * _246)))) * 2.0f) / _530) * _534), (((dot(float3(_140, _141, _142), float3(_426, _427, _428)) * 0.5f) / _530) * _534)), 0.0f);
                _546 = saturate((_513 * 0.5f) + (_515 * 2.0f));  // [sem: expr_sat]
                _547 = _539.x * 2.0f;
                _548 = _539.y * 2.0f;
                _549 = _539.z * 2.0f;
                _556 = ((1.0f - _547) * _546) + _547;
                _557 = ((1.0f - _548) * _546) + _548;
                _558 = ((1.0f - _549) * _546) + _549;
                _573 = _513;
                _574 = 53;
                _575 = _514;
                _576 = _556;
                _577 = _557;
                _578 = _558;
                _579 = (((asfloat(_globalLightParams.z) * _515) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(half(((float)((uint)((uint)(_151.z & 255)))) * 0.003921569f))));
              } else {
                bool __branch_chain_508;
                if (_481) {
                  _513 = _479;
                  _514 = 0.0h;
                  __branch_chain_508 = true;
                } else {
                  _510 = _479;
                  _511 = 0.0h;
                  if (_482) {
                    _513 = _510;
                    _514 = _511;
                    __branch_chain_508 = true;
                  } else {
                    _573 = _510;
                    _574 = _475;
                    _575 = _511;
                    _576 = 0.0f;
                    _577 = 0.0f;
                    _578 = 0.0f;
                    _579 = 0.0f;
                    __branch_chain_508 = false;
                  }
                }
                if (__branch_chain_508) {
                  _515 = float(_311);
                  _530 = (_148 * 2.0f) + 1.0f;
                  _534 = (_513 * 7.0f) + 1.0f;
                  // [sem: _3__36__0__0__g_blueNoise_sampleLod]
                  _539 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_140, _141, _142), float3(((_428 * _246) - (_427 * _247)), ((_426 * _247) - (_428 * _245)), ((_427 * _245) - (_426 * _246)))) * 2.0f) / _530) * _534), (((dot(float3(_140, _141, _142), float3(_426, _427, _428)) * 0.5f) / _530) * _534)), 0.0f);
                  _546 = saturate((_513 * 0.5f) + (_515 * 2.0f));  // [sem: expr_sat]
                  _547 = _539.x * 2.0f;
                  _548 = _539.y * 2.0f;
                  _549 = _539.z * 2.0f;
                  _556 = ((1.0f - _547) * _546) + _547;
                  _557 = ((1.0f - _548) * _546) + _548;
                  _558 = ((1.0f - _549) * _546) + _549;
                  _573 = _513;
                  _574 = _475;
                  _575 = _514;
                  _576 = _556;
                  _577 = _557;
                  _578 = _558;
                  _579 = _bevelParams.y;
                }
              }
            } else {
              _573 = _479;
              _574 = 52;
              _575 = 0.0h;
              _576 = 0.0f;
              _577 = 0.0f;
              _578 = 0.0f;
              _579 = 0.0f;
            }
          } else {
            bool __branch_chain_508;
            if (_481) {
              _513 = _479;
              _514 = 0.0h;
              __branch_chain_508 = true;
            } else {
              _510 = _479;
              _511 = 0.0h;
              if (_482) {
                _513 = _510;
                _514 = _511;
                __branch_chain_508 = true;
              } else {
                _573 = _510;
                _574 = _475;
                _575 = _511;
                _576 = 0.0f;
                _577 = 0.0f;
                _578 = 0.0f;
                _579 = 0.0f;
                __branch_chain_508 = false;
              }
            }
            if (__branch_chain_508) {
              _515 = float(_311);
              _530 = (_148 * 2.0f) + 1.0f;
              _534 = (_513 * 7.0f) + 1.0f;
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _539 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_140, _141, _142), float3(((_428 * _246) - (_427 * _247)), ((_426 * _247) - (_428 * _245)), ((_427 * _245) - (_426 * _246)))) * 2.0f) / _530) * _534), (((dot(float3(_140, _141, _142), float3(_426, _427, _428)) * 0.5f) / _530) * _534)), 0.0f);
              _546 = saturate((_513 * 0.5f) + (_515 * 2.0f));  // [sem: expr_sat]
              _547 = _539.x * 2.0f;
              _548 = _539.y * 2.0f;
              _549 = _539.z * 2.0f;
              _556 = ((1.0f - _547) * _546) + _547;
              _557 = ((1.0f - _548) * _546) + _548;
              _558 = ((1.0f - _549) * _546) + _549;
              if (_482) {
                _573 = _513;
                _574 = 53;
                _575 = _514;
                _576 = _556;
                _577 = _557;
                _578 = _558;
                _579 = (((asfloat(_globalLightParams.z) * _515) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(half(((float)((uint)((uint)(_151.z & 255)))) * 0.003921569f))));
              } else {
                _573 = _513;
                _574 = _475;
                _575 = _514;
                _576 = _556;
                _577 = _557;
                _578 = _558;
                _579 = _bevelParams.y;
              }
            }
          }
        } else {
          _505 = 0.0f;
          _506 = _479;
          _510 = _505;
          _511 = (half)(half(_506));
          if (_482) {
            _513 = _510;
            _514 = _511;
            _515 = float(_311);
            _530 = (_148 * 2.0f) + 1.0f;
            _534 = (_513 * 7.0f) + 1.0f;
            // [sem: _3__36__0__0__g_blueNoise_sampleLod]
            _539 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_140, _141, _142), float3(((_428 * _246) - (_427 * _247)), ((_426 * _247) - (_428 * _245)), ((_427 * _245) - (_426 * _246)))) * 2.0f) / _530) * _534), (((dot(float3(_140, _141, _142), float3(_426, _427, _428)) * 0.5f) / _530) * _534)), 0.0f);
            _546 = saturate((_513 * 0.5f) + (_515 * 2.0f));  // [sem: expr_sat]
            _547 = _539.x * 2.0f;
            _548 = _539.y * 2.0f;
            _549 = _539.z * 2.0f;
            _556 = ((1.0f - _547) * _546) + _547;
            _557 = ((1.0f - _548) * _546) + _548;
            _558 = ((1.0f - _549) * _546) + _549;
            _573 = _513;
            _574 = 53;
            _575 = _514;
            _576 = _556;
            _577 = _557;
            _578 = _558;
            _579 = (((asfloat(_globalLightParams.z) * _515) + _bevelParams.y) + (asfloat(_globalLightParams.w) * float(half(((float)((uint)((uint)(_151.z & 255)))) * 0.003921569f))));
          } else {
            _573 = _510;
            _574 = _475;
            _575 = _511;
            _576 = 0.0f;
            _577 = 0.0f;
            _578 = 0.0f;
            _579 = 0.0f;
          }
        }
        if (_574 == 52) {
          _593 = (half)(saturate((half)(((half)(((half)(_309 + _308)) + _310)) * 1.2001953h)));
        } else {
          _593 = 1.0h;
        }
        _599 = ((half)(0.7001953h / (half)(min((half)(max((half)(max((half)(max(_308, _309)), _310)), 0.010002136h)), 0.7001953h)))) * _593;
        _612 = float(((half)(((half)(((half)(_599 * _308)) + -0.040008545h)) * _575)) + 0.040008545h);
        _613 = float(((half)(((half)(((half)(_599 * _309)) + -0.040008545h)) * _575)) + 0.040008545h);
        _614 = float(((half)(((half)(((half)(_599 * _310)) + -0.040008545h)) * _575)) + 0.040008545h);
        _615 = float(_281);
        _616 = float(_282);
        _617 = float(_283);
        if (_430) {
          _626 = float(saturate((half)((half)(rsqrt((half)(dot(half3(_220, _221, _222), half3(_220, _221, _222))))) * _221)));
          _627 = _626 * _626;
          _628 = _627 * _627;
          _629 = _628 * _628;
          _632 = (_629 * _629) * (_437 * select(((_86 == 29) || (_353 || _355)), 0.0f, 1.0f));
          _637 = _615 - (_632 * _615);
          _638 = (_632 * (1.0f - _616)) + _616;
          _639 = _617 - (_632 * _617);
          _641 = rsqrt(dot(float3(_637, _638, _639), float3(_637, _638, _639)));  // [sem: invLength]
          _646 = (_637 * _641);
          _647 = (_638 * _641);
          _648 = (_639 * _641);
        } else {
          _646 = _615;
          _647 = _616;
          _648 = _617;
        }
        _649 = float(_311);
        _650 = _649 * _649;
        _651 = _650 * _650;
        _653 = float(_311 * 0.60009766h);
        _654 = _653 * _653;
        _655 = _654 * _654;
        _657 = __3__36__0__0__g_manyLightsHitData.Load(int3(_59, _61, 0));  // [sem: _3__36__0__0__g_manyLightsHitData_load]
        _667 = select((((int)(_657.x) | (int)(_657.y)) != 0), (((uint)((uint)(_657.x)) >> 16) & 32767), 32767);
        _670 = __3__37__0__0__g_manyLightsDataBuffer[_667]._position.x;
        _671 = __3__37__0__0__g_manyLightsDataBuffer[_667]._position.y;
        _672 = __3__37__0__0__g_manyLightsDataBuffer[_667]._position.z;
        _674 = __3__37__0__0__g_manyLightsDataBuffer[_667]._color.x;
        _675 = __3__37__0__0__g_manyLightsDataBuffer[_667]._color.y;
        _676 = __3__37__0__0__g_manyLightsDataBuffer[_667]._color.z;
        // RenoDX: >>> [Patch: LocalLightHueCorrection] [Version: 1.16.00]
        // Description: Corrects the resolved local-light RGB toward the configured warm-fire hue and saturation before
        //              the color reaches its alpha, geometry, or scene-composite consumers. Only the already-resolved
        //              X/Y/Z color channels are rewritten; the W channel and resource index remain untouched.
        //              The explicit neutral-settings gate performs no helper call or RGB write when hue is 0 and
        //              saturation is 1, so the disabled path is the exact successor-A dataflow.
        if (LOCAL_LIGHT_HUE_CORRECTION > 0.0f || abs(LOCAL_LIGHT_SATURATION - 1.0f) > 1e-6f) {
          float3 _rndx_local_light_corrected = ApplyLocalLightHueCorrection(
              float3(_674, _675, _676),
              LOCAL_LIGHT_HUE_CORRECTION,
              LOCAL_LIGHT_SATURATION);
          _674 = _rndx_local_light_corrected.x;
          _675 = _rndx_local_light_corrected.y;
          _676 = _rndx_local_light_corrected.z;
        }
        // RenoDX: <<< [Patch: LocalLightHueCorrection]
        _677 = __3__37__0__0__g_manyLightsDataBuffer[_667]._color.w;
        _679 = __3__37__0__0__g_manyLightsDataBuffer[_667]._up.x;
        _680 = __3__37__0__0__g_manyLightsDataBuffer[_667]._up.y;
        _682 = __3__37__0__0__g_manyLightsDataBuffer[_667]._look.x;
        _683 = __3__37__0__0__g_manyLightsDataBuffer[_667]._look.y;
        _685 = (float)((bool)((((float)((uint)((uint)(_657.x & 65535)))) * 0.01560998f) >= 1000.0f));  // [sem: _3__36__0__0__g_manyLightsHitData_load_derived]
        _686 = _670 - _140;
        _687 = _671 - _141;
        _688 = _672 - _142;
        _694 = sqrt(((_686 * _686) + (_687 * _687)) + (_688 * _688));
        _695 = 1.0f / _694;
        _696 = _695 * _686;
        _697 = _695 * _687;
        _698 = _695 * _688;
        _703 = f16tof32(((uint)(_679 & 65535)));
        _704 = f16tof32(((uint)((uint)((uint)(_679)) >> 16)));
        _705 = f16tof32(((uint)(_680 & 65535)));
        _706 = f16tof32(((uint)((uint)((uint)(_680)) >> 16)));
        _708 = rsqrt(dot(float3(_703, _704, _705), float3(_703, _704, _705)));  // [sem: invLength]
        _712 = f16tof32(((uint)(_682 & 65535)));
        _713 = f16tof32(((uint)((uint)((uint)(_682)) >> 16)));
        _714 = f16tof32(((uint)(_683 & 65535)));
        _716 = rsqrt(dot(float3(_712, _713, _714), float3(_712, _713, _714)));  // [sem: invLength]
        _717 = _716 * _712;
        _718 = _716 * _713;
        _719 = _716 * _714;
        if (!(!(_706 >= 0.0f))) {
          _729 = mad(_698, (_708 * _705), mad(_697, (_708 * _704), ((_696 * _703) * _708)));
          _732 = mad(_698, _719, mad(_697, _718, (_717 * _696)));
          _740 = atan((-0.0f - _732) / (-0.0f - _729));
          _743 = (_729 > -0.0f);
          _744 = (_729 == -0.0f);
          _745 = (_732 <= -0.0f);
          _746 = (_732 > -0.0f);
          // [sem: _3__36__0__0__g_lightProfile_sampleLod]
          _763 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_696, _697, _698), float3(_717, _718, _719))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_683)) >> 16)))) * saturate(abs(select((_744 && _745), 0.5f, select((_744 && _746), -0.5f, (select((_743 && _746), (_740 + -3.1415927f), select((_743 && _745), (_740 + 3.1415927f), _740)) * 0.31830987f)))))) + _706)), 0.0f);
          _769 = (_763.x * _674);
          _770 = (_763.x * _675);
          _771 = (_763.x * _676);
        } else {
          _769 = _674;
          _770 = _675;
          _771 = _676;
        }
        _789 = min(min(512.0f, ((_cavityParams.w * 192.0f) + 128.0f)), ((((min(0.6f, ((_cavityParams.w * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_exposure2.x * 8.0f))) * dot(float3(_674, _675, _676), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        _790 = abs(_677);
        _793 = max((_790 * _790), (_694 * _694));
        _795 = _789 * _789;
        _800 = saturate(1.0f - ((_793 * _793) / (_795 * _795)));  // [sem: expr_sat]
        _806 = select((_677 > 99999.0f), 0.0f, _790);
        _807 = _149 * _140;
        _808 = _149 * _141;
        _809 = _149 * _142;
        _810 = _696 * _694;
        _811 = _697 * _694;
        _812 = _698 * _694;
        _813 = -0.0f - _807;
        _814 = -0.0f - _808;
        _815 = -0.0f - _809;
        _816 = dot(float3(_813, _814, _815), float3(_646, _647, _648));
        _817 = _816 * 2.0f;
        _821 = _813 - (_817 * _646);
        _822 = _814 - (_817 * _647);
        _823 = _815 - (_817 * _648);
        _824 = dot(float3(_810, _811, _812), float3(_821, _822, _823));
        _828 = (_821 * _824) - _810;
        _829 = (_822 * _824) - _811;
        _830 = (_823 * _824) - _812;
        _838 = saturate(_806 / sqrt(((_828 * _828) + (_829 * _829)) + (_830 * _830)));  // [sem: expr_sat]
        _842 = (_828 * _838) + _810;
        _843 = (_829 * _838) + _811;
        _844 = (_830 * _838) + _812;
        _846 = rsqrt(dot(float3(_842, _843, _844), float3(_842, _843, _844)));  // [sem: invLength]
        _847 = _842 * _846;
        _848 = _843 * _846;
        _849 = _844 * _846;
        _850 = _847 - _807;
        _851 = _848 - _808;
        _852 = _849 - _809;
        _854 = rsqrt(dot(float3(_850, _851, _852), float3(_850, _851, _852)));  // [sem: invLength]
        _855 = _850 * _854;
        _856 = _851 * _854;
        _857 = _852 * _854;
        _858 = dot(float3(float(select(_357, _220, _281)), float(select(_357, _221, _282)), float(select(_357, _222, _283))), float3(_847, _848, _849));
        _859 = dot(float3(_646, _647, _648), float3(_847, _848, _849));
        _861 = saturate(dot(float3(_646, _647, _648), float3(_813, _814, _815)));  // [sem: expr_sat]
        _863 = saturate(dot(float3(_646, _647, _648), float3(_855, _856, _857)));  // [sem: expr_sat]
        _864 = dot(float3(_813, _814, _815), float3(_855, _856, _857));
        _865 = _574 & -2;
        _868 = (_574 == 53) || (_865 == 66);
        if (_868) {
          _870 = float(_308);
          _871 = float(_309);
          _872 = float(_310);
          _874 = dot(float3(_426, _427, _428), float3(_847, _848, _849));
          _875 = dot(float3(_426, _427, _428), float3(_813, _814, _815));
          _881 = cos(abs(asin(_875) - asin(_874)) * 0.5f);
          _885 = _847 - (_874 * _426);
          _886 = _848 - (_874 * _427);
          _887 = _849 - (_874 * _428);
          _891 = _813 - (_875 * _426);
          _892 = _814 - (_875 * _427);
          _893 = _815 - (_875 * _428);
          // [sem: invLength]
          _900 = rsqrt((dot(float3(_891, _892, _893), float3(_891, _892, _893)) * dot(float3(_885, _886, _887), float3(_885, _886, _887))) + 0.0001f) * dot(float3(_885, _886, _887), float3(_891, _892, _893));
          _904 = sqrt(saturate((_900 * 0.5f) + 0.5f));
          _921 = saturate(_variableRateShadingParams.z * _650);  // [sem: expr_sat]
          _924 = saturate(_variableRateShadingParams.w * _650);  // [sem: expr_sat]
          _925 = _649 * 0.4f;
          _926 = log2(_870);
          _927 = log2(_871);
          _928 = log2(_872);
          _932 = _875 + _874;
          _933 = _932 - (_debugNormal.x * _579);
          _934 = _904 * 1.4142135f;
          _935 = saturate(asfloat(_globalLightParams.y) * _650) * _934;
          _937 = (_933 * _933) * -0.5f;
          _943 = exp2((_937 / (_935 * _935)) * 1.442695f) / (_935 * 2.5066283f);
          _949 = 1.0f - sqrt(saturate((dot(float3(_813, _814, _815), float3(_847, _848, _849)) * 0.5f) + 0.5f));
          _950 = _949 * _949;
          _956 = (_904 * 0.25f) * (((_950 * _950) * (_949 * 0.9534794f)) + 0.046520565f);
          if (_574 == 66) {
            _959 = (_925 * _925) * _934;
            _971 = (((exp2((_937 / (_959 * _959)) * 1.442695f) / (_959 * 2.5066283f)) + _943) * _956);
          } else {
            _971 = (_956 * _943);
          }
          _975 = _932 - _579;
          _984 = 1.0f / ((1.19f / _881) + (_881 * 0.36f));
          _989 = ((_984 * (0.6f - (_900 * 0.8f))) + 1.0f) * _904;
          _995 = 1.0f - (sqrt(saturate(1.0f - (_989 * _989))) * _881);
          _996 = _995 * _995;
          _1000 = 0.9534794f - ((_996 * _996) * (_995 * 0.9534794f));
          _1001 = _984 * _989;
          _1006 = (sqrt(1.0f - (_1001 * _1001)) * 0.5f) / _881;
          _1018 = ((_1000 * _1000) * (exp2((((_975 * _975) * -0.5f) / (_921 * _921)) * 1.442695f) / (_921 * 2.5066283f))) * exp2(-5.741926f - (_900 * 5.265837f));
          _1022 = _932 - (_debugNormal.y * _579);
          _1032 = 1.0f - (_881 * 0.5f);
          _1033 = _1032 * _1032;
          _1037 = (_1033 * _1033) * (0.9534794f - (_881 * 0.4767397f));
          _1039 = 0.9534794f - _1037;
          _1040 = 0.8f / _881;
          _1056 = (((_1039 * _1039) * (_1037 + 0.046520565f)) * (exp2((((_1022 * _1022) * -0.5f) / (_924 * _924)) * 1.442695f) / (_924 * 2.5066283f))) * exp2((_900 * 24.525816f) + -24.208424f);
          _1063 = saturate(_859);  // [sem: _859_sat]
          _1076 = -0.0f - _1063;
          _1087 = saturate((_859 + 1.0f) * 0.25f);  // [sem: expr_sat]
          _1092 = max(0.001f, dot(float3(_870, _871, _872), float3(0.3f, 0.59f, 0.11f)));
          _1093 = 1.0f - _685;
          _1109 = ((((1.0f - abs(_859)) - _1087) * 0.33f) + _1087) * 0.039788734f;
          _1448 = (((exp2(log2(_870 / _1092) * _1093) * _1109) * sqrt(_870)) - min(0.0f, (((_1056 * exp2(log2(exp2(_926)) * _1040)) + (_1018 * exp2(_1006 * _926))) * _1076)));
          _1449 = (((exp2(log2(_871 / _1092) * _1093) * _1109) * sqrt(_871)) - min(0.0f, (((_1056 * exp2(log2(exp2(_927)) * _1040)) + (_1018 * exp2(_1006 * _927))) * _1076)));
          _1450 = (((exp2(log2(_872 / _1092) * _1093) * _1109) * sqrt(_872)) - min(0.0f, (((_1056 * exp2(log2(exp2(_928)) * _1040)) + (_1018 * exp2(_1006 * _928))) * _1076)));
          _1451 = (min(0.0f, (-0.0f - ((_971 * _576) * _1063))) * -0.31830987f);
          _1452 = (min(0.0f, (-0.0f - ((_971 * _577) * _1063))) * -0.31830987f);
          _1453 = (min(0.0f, (-0.0f - ((_971 * _578) * _1063))) * -0.31830987f);
          _1454 = 0.0f;
        } else {
          if ((_574 == 33) || (_574 == 54)) {
            _1124 = float(_308);
            _1125 = float(_309);
            _1126 = float(_310);
            _1142 = max(dot(float3(_1124, _1125, _1126), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
            _1146 = sqrt(_1124) - _1142;
            _1147 = sqrt(_1125) - _1142;
            _1148 = sqrt(_1126) - _1142;
            _1155 = saturate(1.0f - (pow(_861, 4.0f)));  // [sem: expr_sat]
            _1168 = (((_1147 * _476) + _1142) + ((_1147 * (_478 - _476)) * _1155)) * _477;
            _1171 = saturate(1.0f - saturate(_864));  // [sem: expr_sat]
            _1172 = _1171 * _1171;
            _1174 = (_1172 * _1172) * _1171;
            _1177 = _1174 * saturate(_1168 * 50.0f);
            _1178 = 1.0f - _1174;
            _1179 = _1178 * _477;
            _1183 = (_1179 * (((_1146 * _476) + _1142) + (_1155 * (_1146 * (_478 - _476))))) + _1177;
            _1184 = (_1178 * _1168) + _1177;
            _1185 = (_1179 * (((_1148 * _476) + _1142) + ((_1148 * (_478 - _476)) * _1155))) + _1177;
            _1186 = min(_863, 0.9999f);
            _1187 = _1186 * _1186;
            _1188 = 1.0f - _1187;
            _1200 = (((exp2(((-0.0f - _1187) / (_1188 * _651)) * 1.442695f) * 4.0f) / (_1188 * _1188)) + 1.0f) / ((_651 * 12.566371f) + 3.1415927f);
            _1204 = ((_861 + _859) - (_861 * _859)) * 4.0f;
            _1208 = (_1183 * _1200) / _1204;
            _1209 = (_1184 * _1200) / _1204;
            _1210 = (_1185 * _1200) / _1204;
            _1211 = 1.0f - _650;
            _1223 = (((_863 * _651) - _863) * _863) + 1.0f;
            _1227 = (_651 / ((_1223 * _1223) * 3.1415927f)) * (0.5f / ((((_861 * _1211) + _650) * _858) + (_861 * ((_858 * _1211) + _650))));
            _1243 = saturate(_859);  // [sem: _859_sat]
            _1448 = 0.0f;
            _1449 = 0.0f;
            _1450 = 0.0f;
            _1451 = ((((max((_1227 * _1183), 0.0f) - _1208) * _476) + _1208) * _1243);
            _1452 = ((((max((_1227 * _1184), 0.0f) - _1209) * _476) + _1209) * _1243);
            _1453 = ((((max((_1227 * _1185), 0.0f) - _1210) * _476) + _1210) * _1243);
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
            float _rndx_velvet_mod = (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _478) + 1.0f);
            if (DIFFUSE_BRDF_MODE >= 2.0f) {
              float _rndx_sNdotL2 = saturate(_858);
              float _rndx_LdotV2 = dot(float3(_847, _848, _849), float3(_813, _814, _815));
              _1454 = (_rndx_sNdotL2 * EON_DiffuseScalar(_rndx_sNdotL2, _861, _rndx_LdotV2, _649)) * _rndx_velvet_mod;
            } else if (DIFFUSE_BRDF_MODE >= 1.0f) {
              float _rndx_sNdotL2 = saturate(_858);
              _1454 = (_rndx_sNdotL2 * HammonDiffuseScalar(_rndx_sNdotL2, _861, _863, _864, _649)) * _rndx_velvet_mod;
            } else {
              _1454 = ((saturate(_858) * 0.31830987f) * (((saturate(1.0f - _effectiveMetallicForVelvet) + -1.0f) * _478) + 1.0f));
            }
            // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
          } else {
            if (!(_858 <= 0.0f)) {
              _1251 = saturate(1.0f - _864);  // [sem: expr_sat]
              _1252 = _1251 * _1251;
              _1254 = (_1252 * _1252) * _1251;
              _1257 = _1254 * saturate(_613 * 50.0f);
              _1258 = 1.0f - _1254;
              _1266 = saturate(_859);  // [sem: _859_sat]
              _1267 = 1.0f - _650;
              _1279 = (((_863 * _651) - _863) * _863) + 1.0f;
              _1283 = (_651 / ((_1279 * _1279) * 3.1415927f)) * (0.5f / ((((_861 * _1267) + _650) * _859) + (_861 * ((_859 * _1267) + _650))));
              _1294 = (max((((_1258 * _612) + _1257) * _1283), 0.0f) * _1266);
              _1295 = (max((((_1258 * _613) + _1257) * _1283), 0.0f) * _1266);
              _1296 = (max((((_1258 * _614) + _1257) * _1283), 0.0f) * _1266);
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
                float _rndx_sNdotL = saturate(_858);
                float _rndx_LdotV = dot(float3(_847, _848, _849), float3(_813, _814, _815));
                _1297 = _rndx_sNdotL * EON_DiffuseScalar(_rndx_sNdotL, _861, _rndx_LdotV, _649);
              } else if (DIFFUSE_BRDF_MODE >= 1.0f) {
                float _rndx_sNdotL = saturate(_858);
                _1297 = _rndx_sNdotL * HammonDiffuseScalar(_rndx_sNdotL, _861, _863, _864, _649);
              } else {
                _1297 = (_858 * 0.31830987f);
              }
              // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
            } else {
              _1294 = 0.0f;
              _1295 = 0.0f;
              _1296 = 0.0f;
              _1297 = 0.0f;
            }
            if (_358) {
              if (!(_574 == 65)) {
                _1305 = saturate(1.0f - _864);  // [sem: expr_sat]
                _1306 = _1305 * _1305;
                _1308 = (_1306 * _1306) * _1305;
                _1311 = _1308 * saturate(_613 * 50.0f);
                _1312 = 1.0f - _1308;
                _1320 = 1.0f - _654;
                _1332 = (((_863 * _655) - _863) * _863) + 1.0f;
                _1336 = (_655 / ((_1332 * _1332) * 3.1415927f)) * (0.5f / ((((_861 * _1320) + _654) * _859) + (_861 * ((_859 * _1320) + _654))));
                _1343 = saturate(_859) * 0.39990234f;
                _1448 = 0.0f;
                _1449 = 0.0f;
                _1450 = 0.0f;
                _1451 = ((max((((_1312 * _612) + _1311) * _1336), 0.0f) * _1343) + (_1294 * 0.60009766f));
                _1452 = ((max((((_1312 * _613) + _1311) * _1336), 0.0f) * _1343) + (_1295 * 0.60009766f));
                _1453 = ((max((((_1312 * _614) + _1311) * _1336), 0.0f) * _1343) + (_1296 * 0.60009766f));
                _1454 = _1297;
              } else {
                _1448 = 0.0f;
                _1449 = 0.0f;
                _1450 = 0.0f;
                _1451 = _1294;
                _1452 = _1295;
                _1453 = _1296;
                _1454 = _1297;
              }
            } else {
              if ((_574 == 37) || (_574 == 55)) {
                _1355 = -0.0f - _821;
                _1356 = -0.0f - _822;
                _1357 = -0.0f - _823;
                _1359 = dot(float3(_1355, _1356, _1357), float3(_646, _647, _648)) * 2.0f;
                _1363 = _1355 - (_1359 * _646);
                _1364 = _1356 - (_1359 * _647);
                _1365 = _1357 - (_1359 * _648);
                _1366 = dot(float3(_810, _811, _812), float3(_1363, _1364, _1365));
                _1370 = (_1363 * _1366) - _810;
                _1371 = (_1364 * _1366) - _811;
                _1372 = (_1365 * _1366) - _812;
                _1380 = saturate(_806 / sqrt(((_1370 * _1370) + (_1371 * _1371)) + (_1372 * _1372)));  // [sem: expr_sat]
                _1384 = (_1370 * _1380) + _810;
                _1385 = (_1371 * _1380) + _811;
                _1386 = (_1372 * _1380) + _812;
                _1388 = rsqrt(dot(float3(_1384, _1385, _1386), float3(_1384, _1385, _1386)));  // [sem: invLength]
                _1389 = _1384 * _1388;
                _1390 = _1385 * _1388;
                _1391 = _1386 * _1388;
                _1392 = _1389 - _821;
                _1393 = _1390 - _822;
                _1394 = _1391 - _823;
                _1396 = rsqrt(dot(float3(_1392, _1393, _1394), float3(_1392, _1393, _1394)));  // [sem: invLength]
                _1400 = dot(float3(_646, _647, _648), float3(_1389, _1390, _1391));
                _1402 = saturate(dot(float3(_646, _647, _648), float3(_1355, _1356, _1357)));  // [sem: expr_sat]
                // [sem: expr_sat]
                _1404 = saturate(dot(float3(_646, _647, _648), float3((_1392 * _1396), (_1393 * _1396), (_1394 * _1396))));
                _1405 = saturate(_1400);  // [sem: _1400_sat]
                _1419 = 1.0f - ((_1404 * _1404) * 0.9f);
                _1422 = (0.03183099f / (_1419 * _1419)) * (0.5f / ((((_1402 * 0.9f) + 0.1f) * _1400) + (_1402 * ((_1400 * 0.9f) + 0.1f))));
                _1448 = 0.0f;
                _1449 = 0.0f;
                _1450 = 0.0f;
                _1451 = (((float(half(max((_1422 * float(_308)), 0.0f) * _1405)) - _1294) * 0.875f) + _1294);
                _1452 = (((float(half(max((_1422 * float(_309)), 0.0f) * _1405)) - _1295) * 0.875f) + _1295);
                _1453 = (((float(half(max((_1422 * float(_310)), 0.0f) * _1405)) - _1296) * 0.875f) + _1296);
                _1454 = _1297;
              } else {
                _1448 = 0.0f;
                _1449 = 0.0f;
                _1450 = 0.0f;
                _1451 = _1294;
                _1452 = _1295;
                _1453 = _1296;
                _1454 = _1297;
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
        if (DIFFRACTION > 0.0f && float(_575) > 0.0f) {
          float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
              _863, _861, _649,
              float2(_98, _99), (_nearFarProj.x / _89),
              float3(_855, _856, _857),
              float3(_646, _647, _648),
              float3(_612, _613, _614));
          float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * float(_575));
          _1451 *= _rndx_dMod.x;
          _1452 *= _rndx_dMod.y;
          _1453 *= _rndx_dMod.z;
        }
        // RenoDX: <<< [Patch: MaterialDiffraction]
        // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
        // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
        //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
        //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
        //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
        if (SMOOTH_TERMINATOR > 0.0f) {
          float _rndx_st = CallistoSmoothTerminator(_858, _864, _863, SMOOTH_TERMINATOR, 0.5f);
          _1454 *= _rndx_st;
          _1451 *= _rndx_st;
          _1452 *= _rndx_st;
          _1453 *= _rndx_st;
        }
        // RenoDX: <<< [Patch: MaterialSmoothTerminator]
        _1456 = saturate((_800 * _800) * (1.0f / _793)) * (_685 * asfloat(_657.y));  // [sem: expr_sat]
        _1457 = _1456 * _769;
        _1458 = _1456 * _770;
        _1459 = _1456 * _771;
        if (_868) {
          _1470 = ((half)(_389 * 2.0h)) + -1.0h;
          _1471 = ((half)(_390 * 2.0h)) + -1.0h;
          _1472 = ((half)(_391 * 2.0h)) + -1.0h;
          _1474 = rsqrt((half)(dot(half3(_1470, _1471, _1472), half3(_1470, _1471, _1472))));  // [sem: invLength]
          _1482 = 0.0h;
          _1483 = float(_1474 * _1470);
          _1484 = float(_1474 * _1471);
          _1485 = float(_1474 * _1472);
        } else {
          _1482 = _575;
          _1483 = 0.0f;
          _1484 = 1.0f;
          _1485 = 0.0f;
        }
        _1486 = float(_184);
        _1487 = (_865 == 64);
        if ((((int)(uint)(_1487)) & (((int)(uint)(_202)) ^ 1)) == 0) {
          _1505 = saturate(exp2((_1486 * _1486) * ((_nearFarProj.x / _89) * -0.00577078f)));  // [sem: expr_sat]
        } else {
          _1505 = select((_cavityParams.z > 0.0f), select(_202, 0.0f, _393), 1.0f);  // [sem: expr_sat]
        }
        _1508 = select((_cavityParams.x == 0.0f), 1.0f, _1505);
        _1509 = float(_1482);
        _1510 = float(_308);
        _1511 = float(_309);
        _1512 = float(_310);
        _1513 = saturate(_816);  // [sem: _816_sat]
        _1518 = 0.7f / min(max(max(max(_1510, _1511), _1512), 0.01f), 0.7f);
        _1528 = (((_1518 * _1510) + -0.04f) * _1509) + 0.04f;
        _1529 = (((_1518 * _1511) + -0.04f) * _1509) + 0.04f;
        _1530 = (((_1518 * _1512) + -0.04f) * _1509) + 0.04f;
        if (_1487) {
          _1536 = (_1528 * _1508);
          _1537 = (_1529 * _1508);
          _1538 = (_1530 * _1508);
        } else {
          _1536 = _1528;
          _1537 = _1529;
          _1538 = _1530;
        }
        _1540 = _1510 * 0.875f;
        _1541 = _1511 * 0.875f;
        _1542 = _1512 * 0.875f;
        if (!(_574 == 37)) {
          _1544 = (_574 == 55);
          _1545 = select(_1544, _1540, _1536);
          _1546 = select(_1544, _1541, _1537);
          _1547 = select(_1544, _1542, _1538);
          if (_868) {
            // [sem: _3__36__0__0__g_hairBrdfLookup_sampleLod]
            _1559 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1483, _1484, _1485), float3(_807, _808, _809)))))), (1.0f - max(0.75f, (_649 * 2.0f)))), 0.0f);
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _1565 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1513), (1.0f - _649)), 0.0f);
            _1575 = (lerp(_1559.y, _1565.y, _573)) + ((lerp(_1559.x, _1565.x, _573)) * 0.01f);  // [sem: blended]
            _1742 = _1575;
            _1743 = _1575;
            _1744 = _1575;
          } else {
            if ((uint)((int)(_574) + (int)(-97)) < (uint)2) {
              if (!(abs(_246) > 0.99f)) {
                _1583 = -0.0f - _247;
                _1585 = rsqrt(dot(float3(_1583, 0.0f, _245), float3(_1583, 0.0f, _245)));  // [sem: invLength]
                _1589 = (_1585 * _1583);
                _1590 = (_1585 * _245);
              } else {
                _1589 = 1.0f;
                _1590 = 0.0f;
              }
              _1592 = -0.0f - (_246 * _1590);
              _1595 = (_1590 * _245) - (_1589 * _247);
              _1596 = _1589 * _246;
              _1598 = rsqrt(dot(float3(_1592, _1595, _1596), float3(_1592, _1595, _1596)));  // [sem: invLength]
              _1606 = _viewPos.x + _140;
              _1607 = _viewPos.y + _141;
              _1608 = _viewPos.z + _142;
              // [sem: _3__36__0__0__g_blueNoise_sampleLod]
              _1613 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_1589, 0.0f, _1590), float3(_1606, _1607, _1608)), dot(float3((_1598 * _1592), (_1595 * _1598), (_1598 * _1596)), float3(_1606, _1607, _1608))), 0.0f);
              _1617 = _1613.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
              _1618 = _1613.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
              _1619 = _1613.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
              _1621 = rsqrt(dot(float3(_1617, _1618, _1619), float3(_1617, _1618, _1619)));  // [sem: invLength]
              _1625 = (_1617 * _1621) + _646;
              _1626 = (_1618 * _1621) + _647;
              _1627 = (_1619 * _1621) + _648;
              _1629 = rsqrt(dot(float3(_1625, _1626, _1627), float3(_1625, _1626, _1627)));  // [sem: invLength]
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _1642 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1513), (1.0f - _649)), 0.0f);
              _1649 = _1642.y + (exp2(log2(saturate(dot(float3(_813, _814, _815), float3((_1625 * _1629), (_1626 * _1629), (_1627 * _1629))))) * 32.0f) * 2.5f);
              _1742 = (_1649 + (_1642.x * _1545));
              _1743 = (_1649 + (_1642.x * _1546));
              _1744 = (_1649 + (_1642.x * _1547));
            } else {
              _1654 = _1545;
              _1655 = _1546;
              _1656 = _1547;
              if (_1487) {
                if (_574 == 65) {
                  _1725 = _1654;
                  _1726 = _1655;
                  _1727 = _1656;
                  // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
                  _1732 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1513), (1.0f - _649)), 0.0f);
                  _1742 = ((_1732.x * _1725) + _1732.y);
                  _1743 = ((_1732.x * _1726) + _1732.y);
                  _1744 = ((_1732.x * _1727) + _1732.y);
                } else {
                  _1662 = min(0.99f, _1513);
                  // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
                  _1667 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1662, saturate(1.0f - (_649 * 1.33f))), 0.0f);
                  // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
                  _1672 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1662, saturate(1.0f - (_649 * 0.47998047f))), 0.0f);
                  _1676 = (_1672.x + _1667.x) * 0.5f;
                  _1678 = (_1672.y + _1667.y) * 0.5f;
                  _1742 = ((_1676 * _1654) + _1678);
                  _1743 = ((_1676 * _1655) + _1678);
                  _1744 = ((_1676 * _1656) + _1678);
                }
              } else {
                if ((_574 == 33) || (_574 == 54)) {
                  _1695 = max(dot(float3(_1510, _1511, _1512), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
                  _1699 = sqrt(_1510) - _1695;
                  _1700 = sqrt(_1511) - _1695;
                  _1701 = sqrt(_1512) - _1695;
                  _1708 = saturate(1.0f - (pow(_1513, 4.0f)));  // [sem: expr_sat]
                  _1725 = ((((_1699 * _476) + _1695) + (_1708 * (_1699 * (_478 - _476)))) * _477);
                  _1726 = ((((_1700 * _476) + _1695) + ((_1700 * (_478 - _476)) * _1708)) * _477);
                  _1727 = ((((_1701 * _476) + _1695) + ((_1701 * (_478 - _476)) * _1708)) * _477);
                } else {
                  _1725 = _1654;
                  _1726 = _1655;
                  _1727 = _1656;
                }
                // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
                _1732 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1513), (1.0f - _649)), 0.0f);
                _1742 = ((_1732.x * _1725) + _1732.y);
                _1743 = ((_1732.x * _1726) + _1732.y);
                _1744 = ((_1732.x * _1727) + _1732.y);
              }
            }
          }
        } else {
          _1654 = _1540;
          _1655 = _1541;
          _1656 = _1542;
          if (_1487) {
            if (_574 == 65) {
              _1725 = _1654;
              _1726 = _1655;
              _1727 = _1656;
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _1732 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1513), (1.0f - _649)), 0.0f);
              _1742 = ((_1732.x * _1725) + _1732.y);
              _1743 = ((_1732.x * _1726) + _1732.y);
              _1744 = ((_1732.x * _1727) + _1732.y);
            } else {
              _1662 = min(0.99f, _1513);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _1667 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1662, saturate(1.0f - (_649 * 1.33f))), 0.0f);
              // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
              _1672 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1662, saturate(1.0f - (_649 * 0.47998047f))), 0.0f);
              _1676 = (_1672.x + _1667.x) * 0.5f;
              _1678 = (_1672.y + _1667.y) * 0.5f;
              _1742 = ((_1676 * _1654) + _1678);
              _1743 = ((_1676 * _1655) + _1678);
              _1744 = ((_1676 * _1656) + _1678);
            }
          } else {
            if ((_574 == 33) || (_574 == 54)) {
              _1695 = max(dot(float3(_1510, _1511, _1512), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
              _1699 = sqrt(_1510) - _1695;
              _1700 = sqrt(_1511) - _1695;
              _1701 = sqrt(_1512) - _1695;
              _1708 = saturate(1.0f - (pow(_1513, 4.0f)));  // [sem: expr_sat]
              _1725 = ((((_1699 * _476) + _1695) + (_1708 * (_1699 * (_478 - _476)))) * _477);
              _1726 = ((((_1700 * _476) + _1695) + ((_1700 * (_478 - _476)) * _1708)) * _477);
              _1727 = ((((_1701 * _476) + _1695) + ((_1701 * (_478 - _476)) * _1708)) * _477);
            } else {
              _1725 = _1654;
              _1726 = _1655;
              _1727 = _1656;
            }
            // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
            _1732 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1513), (1.0f - _649)), 0.0f);
            _1742 = ((_1732.x * _1725) + _1732.y);
            _1743 = ((_1732.x * _1726) + _1732.y);
            _1744 = ((_1732.x * _1727) + _1732.y);
          }
        }
        _1748 = (_1451 * _1457) / max(0.01f, _1742);
        _1749 = (_1452 * _1458) / max(0.01f, _1743);
        _1750 = (_1453 * _1459) / max(0.01f, _1744);
        _1751 = dot(float3(_1748, _1749, _1750), float3(0.212671f, 0.71516f, 0.072169f));
        _1757 = min((_exposure3.w * 8192.0f), _1751) / max(1e-06f, _1751);
        _1772 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_1748 * _1757)))));
        _1773 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_1749 * _1757)))));
        _1774 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_1750 * _1757)))));
        _1790 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - ((_1457 * (_1454 + _1448)) * _exposure4.x)))));
        _1791 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - ((_1458 * (_1454 + _1449)) * _exposure4.x)))));
        _1792 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - ((_1459 * (_1454 + _1450)) * _exposure4.x)))));
        _1793 = dot(float3(_1790, _1791, _1792), float3(0.212671f, 0.71516f, 0.072169f));
        __3__38__0__1__g_sceneDiffuseUAV[int2(_59, _61)] = float4(_1790, _1791, _1792, 0.0f);
        [branch]
        if ((((_1772 > 0.0f) || (_1773 > 0.0f)) || (_1774 > 0.0f)) || (_1793 > 0.0f)) {
          __3__38__0__1__g_specularResultUAV[int2(_59, _61)] = float4(_1772, _1773, _1774, _1793);
        }
      }
    }
  }
}
