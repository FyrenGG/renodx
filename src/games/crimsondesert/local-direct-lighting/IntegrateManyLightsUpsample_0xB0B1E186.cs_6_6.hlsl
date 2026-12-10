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


Texture2D<float4> __3__36__0__0__g_puddleMask : register(t140, space36);

Texture2D<float> __3__36__0__0__g_lightProfile : register(t58, space36);

Texture2D<float4> __3__36__0__0__g_blueNoise : register(t197, space36);

Texture2D<float4> __3__36__0__0__g_character : register(t61, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t155, space36);

Texture2D<float2> __3__36__0__0__g_hairBrdfLookup : register(t162, space36);

StructuredBuffer<ManyLightsData> __3__37__0__0__g_manyLightsDataBuffer : register(t11, space37);

Texture2D<uint2> __3__36__0__0__g_manyLightsHitData : register(t17, space36);

Texture2D<uint> __3__36__0__0__g_tiledManyLightsMasks : register(t21, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t59, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t63, space36);

RWTexture2D<float4> __3__38__0__1__g_sceneDiffuseUAV : register(u6, space38);

RWTexture2D<float4> __3__38__0__1__g_specularResultUAV : register(u9, space38);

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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b39, space35) {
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

cbuffer __3__35__0__0__MaterialParameterPresetTableConstantBuffer : register(b32, space35) {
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
  half _341;
  half _345;
  bool _346;
  bool _351;
  half _352;
  bool _355;
  half _356;
  bool _357;
  half _373;
  half _377;
  half _390;
  half _391;
  half _392;
  half _393;
  float _420;
  float _421;
  float _428;
  float _429;
  float _430;
  float _439;
  int _477;
  float _478;
  float _479;
  float _480;
  float _514;
  float _515;
  float _519;
  half _520;
  float _522;
  half _523;
  float _582;
  float _598;
  float _599;
  float _600;
  float _601;
  float _602;
  float _603;
  float _604;
  half _605;
  float _606;
  float _609;
  int _610;
  half _611;
  float _612;
  float _613;
  float _614;
  float _615;
  float _616;
  float _617;
  float _618;
  float _624;
  int _625;
  half _626;
  float _627;
  float _628;
  float _629;
  float _630;
  float _631;
  float _632;
  float _633;
  half _634;
  float _687;
  float _688;
  float _689;
  float _825;
  float _826;
  float _827;
  float _1056;
  float _1057;
  float _1058;
  float _1059;
  float _1060;
  float _1061;
  float _1062;
  float _1192;
  float _1516;
  float _1517;
  float _1518;
  float _1519;
  float _1678;
  float _1679;
  float _1680;
  float _1681;
  float _1744;
  float _1745;
  float _1746;
  float _1747;
  float _1748;
  float _1749;
  float _1750;
  half _1778;
  float _1779;
  float _1780;
  float _1781;
  float _1801;
  float _1832;
  float _1833;
  float _1834;
  float _1885;
  float _1886;
  float _1950;
  float _1951;
  float _1952;
  float _2021;
  float _2022;
  float _2023;
  float _2038;
  float _2039;
  float _2040;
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
  int _325;
  bool _342;
  bool _359;
  bool _360;
  half _364;
  float4 _379;
  float _395;
  float _399;
  float _400;
  float _407;
  float _408;
  float _409;
  float _423;
  float _431;
  bool _432;
  uint _462;
  int _464;
  float4 _471;
  float _472;
  float _473;
  float _481;
  bool _483;
  bool _484;
  int _488;
  float _491;
  float _524;
  float _539;
  float _543;
  float4 _548;
  float _555;
  float _556;
  float _557;
  float _558;
  float _569;
  int _573;
  int _577;
  float _593;
  float _594;
  float _595;
  half _640;
  float _653;
  float _654;
  float _655;
  float _656;
  float _657;
  float _658;
  float _667;
  float _668;
  float _669;
  float _670;
  float _673;
  float _678;
  float _679;
  float _680;
  float _682;
  float _690;
  float _691;
  float _692;
  float _694;
  float _695;
  float _696;
  uint2 _698;
  int _708;
  float _711;
  float _712;
  float _713;
  float _714;
  float _716;
  float _717;
  float _718;
  float _719;
  int _721;
  int _722;
  int _724;
  int _725;
  float _727;
  float _728;
  float _729;
  float _730;
  float _736;
  float _737;
  float _738;
  float _739;
  float _740;
  float _745;
  float _746;
  float _747;
  float _748;
  float _750;
  float _751;
  float _752;
  float _753;
  float _757;
  float _758;
  float _759;
  float _761;
  float _762;
  float _763;
  float _764;
  float _767;
  float _770;
  float _773;
  float _775;
  float _776;
  float _777;
  float _778;
  float _785;
  float _788;
  float _796;
  bool _799;
  bool _800;
  bool _801;
  bool _802;
  float _819;
  float _829;
  float _832;
  float _845;
  float _846;
  float _849;
  float _851;
  float _856;
  float _862;
  float _863;
  float _864;
  float _865;
  float _866;
  float _867;
  float _868;
  float _869;
  float _870;
  float _871;
  float _872;
  float _873;
  float _877;
  float _878;
  float _879;
  float _881;
  float _882;
  float _884;
  float _891;
  float _901;
  float _902;
  float _903;
  float _908;
  float _912;
  float _913;
  float _914;
  bool _915;
  float _918;
  float _919;
  float _925;
  float _929;
  float _930;
  float _931;
  float _933;
  float _939;
  float _954;
  float _958;
  float _962;
  float _963;
  float _964;
  float _966;
  float _975;
  float _979;
  float _989;
  float _990;
  float _993;
  float _1000;
  float _1003;
  float _1007;
  float _1008;
  float _1009;
  float _1011;
  float _1017;
  float _1026;
  float _1034;
  float _1038;
  float _1039;
  float _1040;
  float _1048;
  float _1064;
  float _1065;
  float _1066;
  float _1067;
  float _1068;
  float _1069;
  float _1070;
  float _1072;
  float _1073;
  float _1074;
  float _1075;
  float _1078;
  float _1080;
  float _1082;
  float _1084;
  float _1085;
  int _1086;
  bool _1089;
  float _1091;
  float _1092;
  float _1093;
  float _1095;
  float _1096;
  float _1102;
  float _1106;
  float _1107;
  float _1108;
  float _1112;
  float _1113;
  float _1114;
  float _1121;
  float _1125;
  float _1130;
  float _1132;
  int _1135;
  float _1140;
  float _1142;
  float _1143;
  float _1145;
  float _1146;
  float _1147;
  float _1148;
  float _1149;
  float _1153;
  float _1154;
  float _1155;
  float _1156;
  float _1158;
  float _1164;
  float _1170;
  float _1171;
  float _1177;
  float _1180;
  float _1196;
  float _1205;
  float _1210;
  float _1216;
  float _1217;
  float _1221;
  float _1222;
  float _1227;
  float _1239;
  float _1243;
  float _1253;
  float _1254;
  float _1258;
  float _1260;
  float _1261;
  float _1277;
  float _1284;
  float _1285;
  float _1298;
  float _1309;
  float _1314;
  float _1315;
  float _1331;
  float _1346;
  float _1347;
  float _1348;
  float _1350;
  float _1364;
  float _1368;
  float _1369;
  float _1370;
  float _1377;
  float _1390;
  float _1393;
  float _1394;
  float _1396;
  float _1399;
  float _1400;
  float _1401;
  float _1405;
  float _1406;
  float _1407;
  float _1408;
  float _1409;
  float _1410;
  float _1422;
  float _1426;
  float _1430;
  float _1431;
  float _1432;
  float _1433;
  float _1445;
  float _1449;
  float _1465;
  float _1473;
  float _1474;
  float _1476;
  float _1479;
  float _1480;
  float _1488;
  float _1489;
  float _1501;
  float _1505;
  float _1527;
  float _1528;
  float _1530;
  float _1533;
  float _1534;
  float _1542;
  float _1554;
  float _1558;
  float _1565;
  float _1577;
  float _1578;
  float _1579;
  float _1581;
  float _1585;
  float _1586;
  float _1587;
  float _1592;
  float _1596;
  float _1597;
  float _1598;
  float _1601;
  float _1605;
  float _1620;
  float _1624;
  float _1634;
  float _1638;
  float _1648;
  float _1656;
  float _1660;
  float _1661;
  float _1662;
  float _1670;
  float _1683;
  float _1684;
  float _1685;
  float _1686;
  float _1687;
  float _1688;
  float _1689;
  float _1691;
  float _1696;
  float _1698;
  float _1700;
  float _1701;
  float _1715;
  float _1718;
  float _1752;
  float _1753;
  float _1754;
  float _1755;
  half _1766;
  half _1767;
  half _1768;
  half _1770;
  float _1782;
  bool _1783;
  float _1791;
  float _1802;
  float _1804;
  float _1805;
  float _1806;
  float _1807;
  float _1808;
  float _1809;
  float _1814;
  float _1824;
  float _1825;
  float _1826;
  float _1836;
  float _1837;
  float _1838;
  bool _1840;
  float _1841;
  float _1842;
  float _1843;
  float2 _1855;
  float2 _1861;
  float _1871;
  float _1879;
  float _1881;
  float _1888;
  float _1891;
  float _1892;
  float _1894;
  float _1899;
  float _1900;
  float _1901;
  float _1902;
  float _1903;
  float _1904;
  float4 _1909;
  float _1913;
  float _1914;
  float _1915;
  float _1917;
  float _1921;
  float _1922;
  float _1923;
  float _1925;
  float2 _1938;
  float _1945;
  float _1958;
  float2 _1963;
  float2 _1968;
  float _1972;
  float _1974;
  float _1991;
  float _1995;
  float _1996;
  float _1997;
  float _2004;
  float2 _2028;
  float _2044;
  float _2045;
  float _2046;
  float _2047;
  float _2049;
  float _2053;
  float _2055;
  float _2068;
  float _2069;
  float _2070;
  float _2086;
  float _2087;
  float _2088;
  float _2089;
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
        _308 = saturate((half)(saturate((half)(((half)(((half)(_288 * 0.3395996h)) + ((half)(_287 * 0.61328125h)))) + ((half)(_289 * 0.04736328h))))));
        _309 = saturate((half)(saturate((half)(((half)(((half)(_288 * 0.9165039h)) + ((half)(_287 * 0.07019043h)))) + ((half)(_289 * 0.013450623h))))));
        _310 = saturate((half)(saturate((half)(((half)(((half)(_288 * 0.109558105h)) + ((half)(_287 * 0.020614624h)))) + ((half)(_289 * 0.8696289h))))));
        _311 = max(0.020004272h, _184);
        _312 = saturate((half)(half(((float)((uint)((uint)(_151.y & 255)))) * 0.003921569f)));  // [sem: expr_sat]
        _314 = _85 & 126;
        bool __defer_84_350 = false;
        if ((uint)_86 > (uint)10) {
          _319 = select(or(((uint)_86 < (uint)20), (_86 == 107)), 0.0f, _312);
          _325 = (int)(_86) + (int)(-105);
          bool __defer_315_344 = false;
          bool __defer_315_340 = false;
          bool __defer_315_331 = false;
          if (!or((_86 == 98), or((_314 == 96), (_86 == 108)))) {
            if ((uint)_325 < (uint)2) {
              if (_200 == 1) {
                __defer_315_331 = true;
              } else {
                _341 = _319;
              }
              __defer_315_340 = true;
            } else {
              if (_86 == 65) {
                __defer_315_331 = true;
              } else {
                if (or((_86 == 24), (_86 == 29))) {
                  _345 = 0.0h;
                  _346 = (_86 == 40);
                  __defer_315_344 = true;
                } else {
                  if (_86 == 19) {
                    _351 = true;
                    _352 = _319;
                    __defer_84_350 = true;
                  } else {
                    _341 = _319;
                    __defer_315_340 = true;
                  }
                }
              }
            }
          } else {
            __defer_315_331 = true;
          }
          if (__defer_315_331) {
            _341 = 0.0h;
            __defer_315_340 = true;
          }
          if (__defer_315_340) {
            _342 = (_86 == 40);
            if (!((uint)_325 < (uint)2)) {
              _345 = _341;
              _346 = _342;
              __defer_315_344 = true;
            } else {
              _355 = _342;
              _356 = _341;
              _357 = true;
            }
          }
          if (__defer_315_344) {
            if (!or((_314 == 26), (_86 == 28))) {
              _351 = _346;
              _352 = _345;
              __defer_84_350 = true;
            } else {
              _355 = _346;
              _356 = _345;
              _357 = true;
            }
          }
        } else {
          _351 = false;
          _352 = _312;
          __defer_84_350 = true;
        }
        if (__defer_84_350) {
          _355 = _351;
          _356 = _352;
          _357 = (_86 == 107);
        }
        _359 = (_86 == 65);
        _360 = (_314 == 64);
        bool __branch_chain_354;
        if (_86 == 37) {
          _373 = 0.0h;
          __branch_chain_354 = true;
        } else {
          _364 = select((_86 == 54), 0.0f, _356);
          if (!or((_86 == 53), or((_86 == 33), or((_86 == 52), (_314 == 66))))) {
            _373 = _364;
            __branch_chain_354 = true;
          } else {
            __branch_chain_354 = false;
          }
        }
        if (__branch_chain_354) {
          if (or((_314 == 54), _360)) {
            _377 = _373;
            _379 = __3__36__0__0__g_character.Load(int3(_59, _61, 0));  // [sem: _3__36__0__0__g_character_load]
            _390 = _377;
            _391 = (half)(half(saturate(_379.x)));
            _392 = (half)(half(saturate(_379.y)));
            _393 = (half)(half(saturate(_379.z)));
          } else {
            _390 = _373;
            _391 = 0.0h;
            _392 = 0.0h;
            _393 = 0.0h;
          }
        } else {
          _377 = _364;
          _379 = __3__36__0__0__g_character.Load(int3(_59, _61, 0));  // [sem: _3__36__0__0__g_character_load]
          _390 = _377;
          _391 = (half)(half(saturate(_379.x)));
          _392 = (half)(half(saturate(_379.y)));
          _393 = (half)(half(saturate(_379.z)));
        }
        _395 = float(_392);
        _399 = (float(_391) * 2.0f) + -1.0f;
        _400 = (_395 * 2.0f) + -1.0f;
        if (_314 == 66) {
          _428 = _399;
          _429 = _400;
          _430 = ((float(_393) * 2.0f) + -1.0f);
        } else {
          _407 = 1.0f - abs(_399);
          _408 = abs(_400);
          _409 = _407 - _408;
          if (!(_409 >= 0.0f)) {
            _420 = ((1.0f - _408) * select((_399 >= 0.0f), 1.0f, -1.0f));
            _421 = (_407 * select((_400 >= 0.0f), 1.0f, -1.0f));
          } else {
            _420 = _399;
            _421 = _400;
          }
          _423 = rsqrt(dot(float3(_420, _421, _409), float3(_420, _421, _409)));  // [sem: invLength]
          _428 = (_423 * _420);
          _429 = (_423 * _421);
          _430 = (_423 * _409);
        }
        _431 = _lightingParams.x;
        _432 = (_431 > 0.5f);
        if (_432) {
          _439 = (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_98, _99), 0.0f))).y);
        } else {
          _439 = 0.0f;
        }
        bool __defer_438_458 = false;
        if (!(_86 == 33)) {
          if (_86 == 53) {
            if ((((int)((uint)((half)(((half)(_393 * 255.0h)) + 0.5h)))) & 224) == 0) {
              _477 = 51;
              _478 = 0.0f;
              _479 = 0.0f;
              _480 = 0.0f;
            } else {
              __defer_438_458 = true;
            }
          } else {
            [branch]
            if (_86 == 54) {
              if ((((int)((uint)((half)(((half)(_393 * 255.0h)) + 0.5h)))) & 127) == 0) {
                _477 = 51;
                _478 = 0.0f;
                _479 = 0.0f;
                _480 = 0.0f;
              } else {
                _477 = 54;
                _478 = 0.0f;
                _479 = 0.0f;
                _480 = 0.0f;
              }
            } else {
              _477 = _86;
              _478 = 0.0f;
              _479 = 0.0f;
              _480 = 0.0f;
            }
          }
        } else {
          __defer_438_458 = true;
        }
        if (__defer_438_458) {
          _462 = (uint)((float(_393) * 255.0f) + 0.5f);
          _464 = ((uint)((uint)(_462)) >> 5) & 7;
          if (!(_464 == 0)) {
            _471 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_464) + (int)(1)))];
            _472 = _471.x;
            _473 = _471.y;
            _477 = _86;
            _478 = min((1.0f - _473), _472);
            _479 = (((float)((uint)((uint)(_462 & 31)))) * 0.032258064f);
            _480 = _472;
          } else {
            _477 = _86;
            _478 = 0.0f;
            _479 = 0.0f;
            _480 = 0.0f;
          }
        }
        _481 = float(_390);
        _483 = ((_477 & 126) == 66);
        _484 = (_477 == 52);
        bool __defer_476_608 = false;
        bool __defer_476_597 = false;
        bool __defer_476_521 = false;
        bool __defer_476_518 = false;
        bool __defer_476_513 = false;
        if (or(_484, _483)) {
          _488 = _frameNumber.x;
          _491 = (float)((uint)((uint)(((int)((uint)((uint)(_488)) * (uint)(73))) & 127)));
          bool __defer_486_517 = false;
          if (or(_484, (_477 == 67))) {
            if (_481 > (frac(frac(dot(float2(((_491 * 32.665f) + _91), ((_491 * 11.815f) + _92)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f)) {
              _609 = _481;
              _610 = 51;
              _611 = 0.0h;
              _612 = 0.0f;
              _613 = 0.0f;
              _614 = 0.0f;
              _615 = 0.0f;
              _616 = float(select(_359, _220, _281));
              _617 = float(select(_359, _221, _282));
              _618 = float(select(_359, _222, _283));
              __defer_476_608 = true;
            } else {
              if (_484) {
                _514 = 1.0f;
                _515 = 0.0f;
                __defer_476_513 = true;
              } else {
                __defer_486_517 = true;
              }
            }
          } else {
            __defer_486_517 = true;
          }
          if (__defer_486_517) {
            if (_483) {
              _522 = _481;
              _523 = 0.0h;
              __defer_476_521 = true;
            } else {
              _519 = _481;
              _520 = 0.0h;
              __defer_476_518 = true;
            }
          }
        } else {
          _514 = 0.0f;
          _515 = _481;
          __defer_476_513 = true;
        }
        if (__defer_476_513) {
          _519 = _514;
          _520 = (half)(half(_515));
          __defer_476_518 = true;
        }
        if (__defer_476_518) {
          if (_484) {
            _522 = _519;
            _523 = _520;
            __defer_476_521 = true;
          } else {
            _593 = float(select(_359, _220, _281));
            _594 = float(select(_359, _221, _282));
            _595 = float(select(_359, _222, _283));
            if (_477 == 51) {
              _609 = _519;
              _610 = 51;
              _611 = _520;
              _612 = 0.0f;
              _613 = 0.0f;
              _614 = 0.0f;
              _615 = 0.0f;
              _616 = _593;
              _617 = _594;
              _618 = _595;
              _624 = _609;
              _625 = _610;
              _626 = _611;
              _627 = _612;
              _628 = _613;
              _629 = _614;
              _630 = _615;
              _631 = _616;
              _632 = _617;
              _633 = _618;
              _634 = (half)(saturate((half)(((half)(((half)(_309 + _308)) + _310)) * 1.2001953h)));
            } else {
              _598 = _593;
              _599 = _594;
              _600 = _595;
              _601 = 0.0f;
              _602 = 0.0f;  // [sem: blended]
              _603 = 0.0f;  // [sem: blended]
              _604 = 0.0f;  // [sem: blended]
              _605 = _520;
              _606 = _519;
              if (_477 == 55) {
                _609 = _606;
                _610 = 55;
                _611 = _605;
                _612 = _602;
                _613 = _603;
                _614 = _604;
                _615 = _601;
                _616 = _598;
                _617 = _599;
                _618 = _600;
                _624 = _609;
                _625 = _610;
                _626 = _611;
                _627 = _612;
                _628 = _613;
                _629 = _614;
                _630 = _615;
                _631 = _616;
                _632 = _617;
                _633 = _618;
                _634 = (half)(saturate((half)(((half)(((half)(_309 + _308)) + _310)) * 1.2001953h)));
              } else {
                _624 = _606;
                _625 = _477;
                _626 = _605;
                _627 = _602;
                _628 = _603;
                _629 = _604;
                _630 = _601;
                _631 = _598;
                _632 = _599;
                _633 = _600;
                _634 = 1.0h;
              }
            }
          }
        }
        if (__defer_476_521) {
          _524 = float(_311);
          _539 = (_148 * 2.0f) + 1.0f;
          _543 = (_522 * 7.0f) + 1.0f;
          _548 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_140, _141, _142), float3(((_430 * _246) - (_429 * _247)), ((_428 * _247) - (_430 * _245)), ((_429 * _245) - (_428 * _246)))) * 2.0f) / _539) * _543), (((dot(float3(_140, _141, _142), float3(_428, _429, _430)) * 0.5f) / _539) * _543)), 0.0f);
          _555 = saturate((_522 * 0.5f) + (_524 * 2.0f));  // [sem: expr_sat]
          _556 = _548.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _557 = _548.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _558 = _548.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _569 = _bevelParams.y;
          if (_484) {
            _573 = _globalLightParams.z;
            _577 = _globalLightParams.w;
            _582 = (((asfloat(_573) * _524) + _569) + (asfloat(_577) * float(half(((float)((uint)((uint)(_151.z & 255)))) * 0.003921569f))));
          } else {
            _582 = _569;
          }
          _598 = float(select(_359, _220, _281));
          _599 = float(select(_359, _221, _282));
          _600 = float(select(_359, _222, _283));
          _601 = _582;
          _602 = (lerp(_556, 1.0f, _555));  // [sem: blended]
          _603 = (lerp(_557, 1.0f, _555));  // [sem: blended]
          _604 = (lerp(_558, 1.0f, _555));  // [sem: blended]
          _605 = _523;
          _606 = _522;
          __defer_476_597 = true;
        }
        if (__defer_476_597) {
          if (_477 == 55) {
            _609 = _606;
            _610 = 55;
            _611 = _605;
            _612 = _602;
            _613 = _603;
            _614 = _604;
            _615 = _601;
            _616 = _598;
            _617 = _599;
            _618 = _600;
            __defer_476_608 = true;
          } else {
            _624 = _606;
            _625 = _477;
            _626 = _605;
            _627 = _602;
            _628 = _603;
            _629 = _604;
            _630 = _601;
            _631 = _598;
            _632 = _599;
            _633 = _600;
            _634 = 1.0h;
          }
        }
        if (__defer_476_608) {
          _624 = _609;
          _625 = _610;
          _626 = _611;
          _627 = _612;
          _628 = _613;
          _629 = _614;
          _630 = _615;
          _631 = _616;
          _632 = _617;
          _633 = _618;
          _634 = (half)(saturate((half)(((half)(((half)(_309 + _308)) + _310)) * 1.2001953h)));
        }
        _640 = ((half)(0.7001953h / (half)(min((half)(max((half)(max((half)(max(_308, _309)), _310)), 0.010002136h)), 0.7001953h)))) * _634;
        _653 = float(((half)(((half)(((half)(_640 * _308)) + -0.040008545h)) * _626)) + 0.040008545h);
        _654 = float(((half)(((half)(((half)(_640 * _309)) + -0.040008545h)) * _626)) + 0.040008545h);
        _655 = float(((half)(((half)(((half)(_640 * _310)) + -0.040008545h)) * _626)) + 0.040008545h);
        _656 = float(_281);
        _657 = float(_282);
        _658 = float(_283);
        if (_432) {
          _667 = float(saturate((half)((half)(rsqrt((half)(dot(half3(_220, _221, _222), half3(_220, _221, _222))))) * _221)));
          _668 = _667 * _667;
          _669 = _668 * _668;
          _670 = _669 * _669;
          _673 = (_670 * _670) * (_439 * select(or((_86 == 29), or(_355, _357)), 0.0f, 1.0f));
          _678 = _656 - (_673 * _656);
          _679 = (_673 * (1.0f - _657)) + _657;
          _680 = _658 - (_673 * _658);
          _682 = rsqrt(dot(float3(_678, _679, _680), float3(_678, _679, _680)));  // [sem: invLength]
          _687 = (_678 * _682);
          _688 = (_679 * _682);
          _689 = (_680 * _682);
        } else {
          _687 = _656;
          _688 = _657;
          _689 = _658;
        }
        _690 = float(_311);
        _691 = _690 * _690;
        _692 = _691 * _691;
        _694 = float(_311 * 0.60009766h);
        _695 = _694 * _694;
        _696 = _695 * _695;
        _698 = __3__36__0__0__g_manyLightsHitData.Load(int3(_59, _61, 0));  // [sem: _3__36__0__0__g_manyLightsHitData_load]
        _708 = select((((int)(_698.x) | (int)(_698.y)) != 0), (((uint)((uint)(_698.x)) >> 16) & 32767), 32767);
        _711 = __3__37__0__0__g_manyLightsDataBuffer[_708]._position.x;
        _712 = __3__37__0__0__g_manyLightsDataBuffer[_708]._position.y;
        _713 = __3__37__0__0__g_manyLightsDataBuffer[_708]._position.z;
        _714 = __3__37__0__0__g_manyLightsDataBuffer[_708]._position.w;
        _716 = __3__37__0__0__g_manyLightsDataBuffer[_708]._color.x;
        _717 = __3__37__0__0__g_manyLightsDataBuffer[_708]._color.y;
        _718 = __3__37__0__0__g_manyLightsDataBuffer[_708]._color.z;
        // RenoDX: >>> [Patch: LocalLightHueCorrection] [Version: 1.16.00]
        // Description: Corrects the resolved local-light RGB toward the configured warm-fire hue and saturation before
        //              the color reaches its alpha, geometry, or scene-composite consumers. Only the already-resolved
        //              X/Y/Z color channels are rewritten; the W channel and resource index remain untouched.
        //              The explicit neutral-settings gate performs no helper call or RGB write when hue is 0 and
        //              saturation is 1, so the disabled path is the exact successor-A dataflow.
        if (LOCAL_LIGHT_HUE_CORRECTION > 0.0f || abs(LOCAL_LIGHT_SATURATION - 1.0f) > 1e-6f) {
          float3 _rndx_local_light_corrected = ApplyLocalLightHueCorrection(
              float3(_716, _717, _718),
              LOCAL_LIGHT_HUE_CORRECTION,
              LOCAL_LIGHT_SATURATION);
          _716 = _rndx_local_light_corrected.x;
          _717 = _rndx_local_light_corrected.y;
          _718 = _rndx_local_light_corrected.z;
        }
        // RenoDX: <<< [Patch: LocalLightHueCorrection]
        _719 = __3__37__0__0__g_manyLightsDataBuffer[_708]._color.w;
        _721 = __3__37__0__0__g_manyLightsDataBuffer[_708]._up.x;
        _722 = __3__37__0__0__g_manyLightsDataBuffer[_708]._up.y;
        _724 = __3__37__0__0__g_manyLightsDataBuffer[_708]._look.x;
        _725 = __3__37__0__0__g_manyLightsDataBuffer[_708]._look.y;
        _727 = (float)((bool)((((float)((uint)((uint)(_698.x & 65535)))) * 0.01560998f) >= 1000.0f));  // [sem: _3__36__0__0__g_manyLightsHitData_load_derived]
        _728 = _711 - _140;
        _729 = _712 - _141;
        _730 = _713 - _142;
        _736 = sqrt(((_728 * _728) + (_729 * _729)) + (_730 * _730));
        _737 = 1.0f / _736;
        _738 = _737 * _728;
        _739 = _737 * _729;
        _740 = _737 * _730;
        _745 = f16tof32(((uint)(_721 & 65535)));
        _746 = f16tof32(((uint)((uint)((uint)(_721)) >> 16)));
        _747 = f16tof32(((uint)(_722 & 65535)));
        _748 = f16tof32(((uint)((uint)((uint)(_722)) >> 16)));
        _750 = rsqrt(dot(float3(_745, _746, _747), float3(_745, _746, _747)));  // [sem: invLength]
        _751 = _750 * _745;
        _752 = _750 * _746;
        _753 = _750 * _747;
        _757 = f16tof32(((uint)(_724 & 65535)));
        _758 = f16tof32(((uint)((uint)((uint)(_724)) >> 16)));
        _759 = f16tof32(((uint)(_725 & 65535)));
        _761 = rsqrt(dot(float3(_757, _758, _759), float3(_757, _758, _759)));  // [sem: invLength]
        _762 = _761 * _757;
        _763 = _761 * _758;
        _764 = _761 * _759;
        _767 = (_763 * _753) - (_764 * _752);
        _770 = (_764 * _751) - (_762 * _753);
        _773 = (_762 * _752) - (_763 * _751);
        _775 = rsqrt(dot(float3(_767, _770, _773), float3(_767, _770, _773)));  // [sem: invLength]
        _776 = _767 * _775;
        _777 = _770 * _775;
        _778 = _773 * _775;
        if (!(!(_748 >= 0.0f))) {
          _785 = mad(_740, _753, mad(_739, _752, (_751 * _738)));
          _788 = mad(_740, _764, mad(_739, _763, (_762 * _738)));
          _796 = atan((-0.0f - _788) / (-0.0f - _785));
          _799 = (_785 > -0.0f);
          _800 = (_785 == -0.0f);
          _801 = (_788 <= -0.0f);
          _802 = (_788 > -0.0f);
          _819 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_738, _739, _740), float3(_762, _763, _764))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_725)) >> 16)))) * saturate(abs(select(and(_800, _801), 0.5f, select(and(_800, _802), -0.5f, (select(and(_799, _802), (_796 + -3.1415927f), select(and(_799, _801), (_796 + 3.1415927f), _796)) * 0.31830987f)))))) + _748)), 0.0f);
          _825 = (_819.x * _716);
          _826 = (_819.x * _717);
          _827 = (_819.x * _718);
        } else {
          _825 = _716;
          _826 = _717;
          _827 = _718;
        }
        _829 = _exposure2.x;
        _832 = _cavityParams.w;
        _845 = min(min(512.0f, ((_832 * 192.0f) + 128.0f)), ((((min(0.6f, ((_832 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_829 * 8.0f))) * dot(float3(_716, _717, _718), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        _846 = abs(_719);
        _849 = max((_846 * _846), (_736 * _736));
        _851 = _845 * _845;
        _856 = saturate(1.0f - ((_849 * _849) / (_851 * _851)));  // [sem: expr_sat]
        _862 = select((_719 > 99999.0f), 0.0f, _846);
        _863 = _149 * _140;
        _864 = _149 * _141;
        _865 = _149 * _142;
        _866 = _738 * _736;
        _867 = _739 * _736;
        _868 = _740 * _736;
        _869 = -0.0f - _863;
        _870 = -0.0f - _864;
        _871 = -0.0f - _865;
        _872 = dot(float3(_869, _870, _871), float3(_687, _688, _689));
        _873 = _872 * 2.0f;
        _877 = _869 - (_873 * _687);
        _878 = _870 - (_873 * _688);
        _879 = _871 - (_873 * _689);
        _881 = dot(float3(_762, _763, _764), float3(_866, _867, _868));
        _882 = -0.0f - _881;
        _884 = (float)((bool)(_881 < -0.0f));
        _891 = dot(float3(_631, _632, _633), float3(_762, _763, _764));
        _901 = ((_631 - (_891 * _762)) * _882) + ((_881 * _762) - _866);
        _902 = ((_632 - (_891 * _763)) * _882) + ((_881 * _763) - _867);
        _903 = ((_633 - (_891 * _764)) * _882) + ((_881 * _764) - _868);
        _908 = max(1e-09f, dot(float3(_762, _763, _764), float3(_877, _878, _879)));
        _912 = ((_877 * _881) / _908) - _866;
        _913 = ((_878 * _881) / _908) - _867;
        _914 = ((_879 * _881) / _908) - _868;
        _915 = (_714 < -200.0f);
        if (_915) {
          _918 = max(0.0f, (-200.0f - _714));
          _919 = -0.0f - _918;
          _925 = min(max(dot(float3(_751, _752, _753), float3((-0.0f - _866), (-0.0f - _867), (-0.0f - _868))), _919), _918);
          _929 = (_925 * _751) + _866;
          _930 = (_925 * _752) + _867;
          _931 = (_925 * _753) + _868;
          _933 = rsqrt(dot(float3(_929, _930, _931), float3(_929, _930, _931)));  // [sem: invLength]
          _939 = min(max(dot(float3(_751, _752, _753), float3(_912, _913, _914)), _919), _918);
          _1056 = (_929 * _933);
          _1057 = (_930 * _933);
          _1058 = (_931 * _933);
          _1059 = 1.0f;
          _1060 = ((_939 * _751) + _866);
          _1061 = ((_939 * _752) + _867);
          _1062 = ((_939 * _753) + _868);
        } else {
          if (_714 < -100.0f) {
            _954 = sqrt(((_901 * _901) + (_902 * _902)) + (_903 * _903));
            _958 = min(_862, _954);
            _962 = (_958 * (_901 / _954)) + _866;
            _963 = (_958 * (_902 / _954)) + _867;
            _964 = (_958 * (_903 / _954)) + _868;
            _966 = rsqrt(dot(float3(_962, _963, _964), float3(_962, _963, _964)));  // [sem: invLength]
            _975 = sqrt(((_913 * _913) + (_912 * _912)) + (_914 * _914));
            _979 = min(_862, _975);
            _1056 = (_962 * _966);
            _1057 = (_963 * _966);
            _1058 = (_964 * _966);
            _1059 = _884;
            _1060 = ((_979 * (_912 / _975)) + _866);
            _1061 = ((_979 * (_913 / _975)) + _867);
            _1062 = ((_979 * (_914 / _975)) + _868);
          } else {
            if (_714 < -0.0f) {
              _989 = abs(_714);
              _990 = -0.0f - _862;
              _993 = min(max(dot(float3(_776, _777, _778), float3(_901, _902, _903)), _990), _862);
              _1000 = -0.0f - _989;
              _1003 = min(max(dot(float3(_751, _752, _753), float3(_901, _902, _903)), _1000), _989);
              _1007 = ((_993 * _776) + _866) + (_1003 * _751);
              _1008 = ((_993 * _777) + _867) + (_1003 * _752);
              _1009 = ((_993 * _778) + _868) + (_1003 * _753);
              _1011 = rsqrt(dot(float3(_1007, _1008, _1009), float3(_1007, _1008, _1009)));  // [sem: invLength]
              _1017 = min(max(dot(float3(_776, _777, _778), float3(_912, _913, _914)), _990), _862);
              _1026 = min(max(dot(float3(_751, _752, _753), float3(_912, _913, _914)), _1000), _989);
              _1056 = (_1007 * _1011);
              _1057 = (_1008 * _1011);
              _1058 = (_1009 * _1011);
              _1059 = _884;
              _1060 = (((_1017 * _776) + _866) + (_1026 * _751));
              _1061 = (((_1017 * _777) + _867) + (_1026 * _752));
              _1062 = (((_1017 * _778) + _868) + (_1026 * _753));
            } else {
              _1034 = dot(float3(_866, _867, _868), float3(_877, _878, _879));
              _1038 = (_1034 * _877) - _866;
              _1039 = (_1034 * _878) - _867;
              _1040 = (_1034 * _879) - _868;
              _1048 = saturate(_862 / sqrt(((_1038 * _1038) + (_1039 * _1039)) + (_1040 * _1040)));  // [sem: expr_sat]
              _1056 = _738;
              _1057 = _739;
              _1058 = _740;
              _1059 = 1.0f;
              _1060 = ((_1048 * _1038) + _866);
              _1061 = ((_1048 * _1039) + _867);
              _1062 = ((_1048 * _1040) + _868);
            }
          }
        }
        _1064 = rsqrt(dot(float3(_1060, _1061, _1062), float3(_1060, _1061, _1062)));  // [sem: invLength]
        _1065 = _1064 * _1060;
        _1066 = _1064 * _1061;
        _1067 = _1064 * _1062;
        _1068 = _1065 - _863;
        _1069 = _1066 - _864;
        _1070 = _1067 - _865;
        _1072 = rsqrt(dot(float3(_1068, _1069, _1070), float3(_1068, _1069, _1070)));  // [sem: invLength]
        _1073 = _1068 * _1072;
        _1074 = _1069 * _1072;
        _1075 = _1070 * _1072;
        _1078 = max(dot(float3(_631, _632, _633), float3(_738, _739, _740)), dot(float3(_631, _632, _633), float3(_1056, _1057, _1058))) * _1059;
        _1080 = dot(float3(_687, _688, _689), float3(_1065, _1066, _1067)) * _1059;
        _1082 = saturate(dot(float3(_687, _688, _689), float3(_869, _870, _871)));  // [sem: expr_sat]
        _1084 = saturate(dot(float3(_687, _688, _689), float3(_1073, _1074, _1075)));  // [sem: expr_sat]
        _1085 = dot(float3(_869, _870, _871), float3(_1073, _1074, _1075));
        _1086 = _625 & -2;
        _1089 = or((_625 == 52), (_1086 == 66));
        if (_1089) {
          _1091 = float(_308);
          _1092 = float(_309);
          _1093 = float(_310);
          _1095 = dot(float3(_428, _429, _430), float3(_1056, _1057, _1058));
          _1096 = dot(float3(_428, _429, _430), float3(_869, _870, _871));
          _1102 = cos(abs(asin(_1096) - asin(_1095)) * 0.5f);
          _1106 = _1056 - (_1095 * _428);
          _1107 = _1057 - (_1095 * _429);
          _1108 = _1058 - (_1095 * _430);
          _1112 = _869 - (_1096 * _428);
          _1113 = _870 - (_1096 * _429);
          _1114 = _871 - (_1096 * _430);
          _1121 = rsqrt((dot(float3(_1112, _1113, _1114), float3(_1112, _1113, _1114)) * dot(float3(_1106, _1107, _1108), float3(_1106, _1107, _1108))) + 0.0001f) * dot(float3(_1106, _1107, _1108), float3(_1112, _1113, _1114));
          _1125 = sqrt(saturate((_1121 * 0.5f) + 0.5f));
          _1130 = _debugNormal.x;
          _1132 = _debugNormal.y;
          _1135 = _globalLightParams.y;
          _1140 = _variableRateShadingParams.z;
          _1142 = saturate(_1140 * _691);  // [sem: expr_sat]
          _1143 = _variableRateShadingParams.w;
          _1145 = saturate(_1143 * _691);  // [sem: expr_sat]
          _1146 = _690 * 0.4f;
          _1147 = log2(_1091);
          _1148 = log2(_1092);
          _1149 = log2(_1093);
          _1153 = _1096 + _1095;
          _1154 = _1153 - (_1130 * _630);
          _1155 = _1125 * 1.4142135f;
          _1156 = saturate(asfloat(_1135) * _691) * _1155;
          _1158 = (_1154 * _1154) * -0.5f;
          _1164 = exp2((_1158 / (_1156 * _1156)) * 1.442695f) / (_1156 * 2.5066283f);
          _1170 = 1.0f - sqrt(saturate((dot(float3(_869, _870, _871), float3(_1056, _1057, _1058)) * 0.5f) + 0.5f));
          _1171 = _1170 * _1170;
          _1177 = (_1125 * 0.25f) * (((_1171 * _1171) * (_1170 * 0.9534794f)) + 0.046520565f);
          if (_625 == 66) {
            _1180 = (_1146 * _1146) * _1155;
            _1192 = (((exp2((_1158 / (_1180 * _1180)) * 1.442695f) / (_1180 * 2.5066283f)) + _1164) * _1177);
          } else {
            _1192 = (_1177 * _1164);
          }
          _1196 = _1153 - _630;
          _1205 = 1.0f / ((1.19f / _1102) + (_1102 * 0.36f));
          _1210 = ((_1205 * (0.6f - (_1121 * 0.8f))) + 1.0f) * _1125;
          _1216 = 1.0f - (sqrt(saturate(1.0f - (_1210 * _1210))) * _1102);
          _1217 = _1216 * _1216;
          _1221 = 0.9534794f - ((_1217 * _1217) * (_1216 * 0.9534794f));
          _1222 = _1205 * _1210;
          _1227 = (sqrt(1.0f - (_1222 * _1222)) * 0.5f) / _1102;
          _1239 = ((_1221 * _1221) * (exp2((((_1196 * _1196) * -0.5f) / (_1142 * _1142)) * 1.442695f) / (_1142 * 2.5066283f))) * exp2(-5.741926f - (_1121 * 5.265837f));
          _1243 = _1153 - (_1132 * _630);
          _1253 = 1.0f - (_1102 * 0.5f);
          _1254 = _1253 * _1253;
          _1258 = (_1254 * _1254) * (0.9534794f - (_1102 * 0.4767397f));
          _1260 = 0.9534794f - _1258;
          _1261 = 0.8f / _1102;
          _1277 = (((_1260 * _1260) * (_1258 + 0.046520565f)) * (exp2((((_1243 * _1243) * -0.5f) / (_1145 * _1145)) * 1.442695f) / (_1145 * 2.5066283f))) * exp2((_1121 * 24.525816f) + -24.208424f);
          _1284 = dot(float3(_687, _688, _689), float3(_1056, _1057, _1058));
          _1285 = saturate(_1284);  // [sem: _1284_sat]
          _1298 = -0.0f - _1285;
          _1309 = saturate((_1284 + 1.0f) * 0.25f);  // [sem: expr_sat]
          _1314 = max(0.001f, dot(float3(_1091, _1092, _1093), float3(0.3f, 0.59f, 0.11f)));
          _1315 = 1.0f - _727;
          _1331 = ((((1.0f - abs(_1284)) - _1309) * 0.33f) + _1309) * 0.039788734f;
          _1744 = (((exp2(log2(_1091 / _1314) * _1315) * _1331) * sqrt(_1091)) - min(0.0f, (((_1277 * exp2(log2(exp2(_1147)) * _1261)) + (_1239 * exp2(_1227 * _1147))) * _1298)));
          _1745 = (((exp2(log2(_1092 / _1314) * _1315) * _1331) * sqrt(_1092)) - min(0.0f, (((_1277 * exp2(log2(exp2(_1148)) * _1261)) + (_1239 * exp2(_1227 * _1148))) * _1298)));
          _1746 = (((exp2(log2(_1093 / _1314) * _1315) * _1331) * sqrt(_1093)) - min(0.0f, (((_1277 * exp2(log2(exp2(_1149)) * _1261)) + (_1239 * exp2(_1227 * _1149))) * _1298)));
          _1747 = (min(0.0f, (-0.0f - ((_1192 * _627) * _1285))) * -0.31830987f);
          _1748 = (min(0.0f, (-0.0f - ((_1192 * _628) * _1285))) * -0.31830987f);
          _1749 = (min(0.0f, (-0.0f - ((_1192 * _629) * _1285))) * -0.31830987f);
          _1750 = 0.0f;
        } else {
          if (or((_625 == 33), (_625 == 53))) {
            _1346 = float(_308);
            _1347 = float(_309);
            _1348 = float(_310);
            _1350 = _effectiveMetallicForVelvet;
            _1364 = max(dot(float3(_1346, _1347, _1348), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
            _1368 = sqrt(_1346) - _1364;
            _1369 = sqrt(_1347) - _1364;
            _1370 = sqrt(_1348) - _1364;
            _1377 = saturate(1.0f - (pow(_1082, 4.0f)));  // [sem: expr_sat]
            _1390 = (((_1369 * _478) + _1364) + ((_1369 * (_480 - _478)) * _1377)) * _479;
            _1393 = saturate(1.0f - saturate(_1085));  // [sem: expr_sat]
            _1394 = _1393 * _1393;
            _1396 = (_1394 * _1394) * _1393;
            _1399 = _1396 * saturate(_1390 * 50.0f);
            _1400 = 1.0f - _1396;
            _1401 = _1400 * _479;
            _1405 = (_1401 * (((_1368 * _478) + _1364) + (_1377 * (_1368 * (_480 - _478))))) + _1399;
            _1406 = (_1400 * _1390) + _1399;
            _1407 = (_1401 * (((_1370 * _478) + _1364) + ((_1370 * (_480 - _478)) * _1377))) + _1399;
            _1408 = min(_1084, 0.9999f);
            _1409 = _1408 * _1408;
            _1410 = 1.0f - _1409;
            _1422 = (((exp2(((-0.0f - _1409) / (_1410 * _692)) * 1.442695f) * 4.0f) / (_1410 * _1410)) + 1.0f) / ((_692 * 12.566371f) + 3.1415927f);
            _1426 = ((_1082 + _1080) - (_1082 * _1080)) * 4.0f;
            _1430 = (_1405 * _1422) / _1426;
            _1431 = (_1406 * _1422) / _1426;
            _1432 = (_1407 * _1422) / _1426;
            _1433 = 1.0f - _691;
            _1445 = (((_1084 * _692) - _1084) * _1084) + 1.0f;
            _1449 = (_692 / ((_1445 * _1445) * 3.1415927f)) * (0.5f / ((((_1082 * _1433) + _691) * _1078) + (_1082 * ((_1078 * _1433) + _691))));
            _1465 = saturate(_1080);  // [sem: _1080_sat]
            _1744 = 0.0f;
            _1745 = 0.0f;
            _1746 = 0.0f;
            _1747 = ((((max((_1449 * _1405), 0.0f) - _1430) * _478) + _1430) * _1465);
            _1748 = ((((max((_1449 * _1406), 0.0f) - _1431) * _478) + _1431) * _1465);
            _1749 = ((((max((_1449 * _1407), 0.0f) - _1432) * _478) + _1432) * _1465);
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
            float _rndx_velvet_mod = (((saturate(1.0f - _1350) + -1.0f) * _480) + 1.0f);
            if (DIFFUSE_BRDF_MODE >= 2.0f) {
              float _rndx_sNdotL2 = saturate(_1078);
              float _rndx_LdotV2 = dot(float3(_1056, _1057, _1058), float3(_869, _870, _871));
              _1750 = (_rndx_sNdotL2 * EON_DiffuseScalar(_rndx_sNdotL2, _1082, _rndx_LdotV2, _690)) * _rndx_velvet_mod;
            } else if (DIFFUSE_BRDF_MODE >= 1.0f) {
              float _rndx_sNdotL2 = saturate(_1078);
              _1750 = (_rndx_sNdotL2 * HammonDiffuseScalar(_rndx_sNdotL2, _1082, _1084, _1085, _690)) * _rndx_velvet_mod;
            } else {
              _1750 = ((saturate(_1078) * 0.31830987f) * (((saturate(1.0f - _1350) + -1.0f) * _480) + 1.0f));
            }
            // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
          } else {
            if (!(_1078 <= 0.0f)) {
              _1473 = saturate(1.0f - _1085);  // [sem: expr_sat]
              _1474 = _1473 * _1473;
              _1476 = (_1474 * _1474) * _1473;
              _1479 = _1476 * saturate(_654 * 50.0f);
              _1480 = 1.0f - _1476;
              _1488 = saturate(_1080);  // [sem: _1080_sat]
              _1489 = 1.0f - _691;
              _1501 = (((_1084 * _692) - _1084) * _1084) + 1.0f;
              _1505 = (_692 / ((_1501 * _1501) * 3.1415927f)) * (0.5f / ((((_1082 * _1489) + _691) * _1080) + (((_1080 * _1489) + _691) * _1082)));
              _1516 = (max((((_1480 * _653) + _1479) * _1505), 0.0f) * _1488);
              _1517 = (max((((_1480 * _654) + _1479) * _1505), 0.0f) * _1488);
              _1518 = (max((((_1480 * _655) + _1479) * _1505), 0.0f) * _1488);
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
                float _rndx_sNdotL = saturate(_1078);
                float _rndx_LdotV = dot(float3(_1056, _1057, _1058), float3(_869, _870, _871));
                _1519 = _rndx_sNdotL * EON_DiffuseScalar(_rndx_sNdotL, _1082, _rndx_LdotV, _690);
              } else if (DIFFUSE_BRDF_MODE >= 1.0f) {
                float _rndx_sNdotL = saturate(_1078);
                _1519 = _rndx_sNdotL * HammonDiffuseScalar(_rndx_sNdotL, _1082, _1084, _1085, _690);
              } else {
                _1519 = (_1078 * 0.31830987f);
              }
              // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
            } else {
              _1516 = 0.0f;
              _1517 = 0.0f;
              _1518 = 0.0f;
              _1519 = 0.0f;
            }
            if (_360) {
              if (!(_625 == 65)) {
                _1527 = saturate(1.0f - _1085);  // [sem: expr_sat]
                _1528 = _1527 * _1527;
                _1530 = (_1528 * _1528) * _1527;
                _1533 = _1530 * saturate(_654 * 50.0f);
                _1534 = 1.0f - _1530;
                _1542 = 1.0f - _695;
                _1554 = (((_1084 * _696) - _1084) * _1084) + 1.0f;
                _1558 = (_696 / ((_1554 * _1554) * 3.1415927f)) * (0.5f / ((((_1082 * _1542) + _695) * _1080) + (((_1080 * _1542) + _695) * _1082)));
                _1565 = saturate(_1080) * 0.39990234f;
                _1744 = 0.0f;
                _1745 = 0.0f;
                _1746 = 0.0f;
                _1747 = ((max((((_1534 * _653) + _1533) * _1558), 0.0f) * _1565) + (_1516 * 0.60009766f));
                _1748 = ((max((((_1534 * _654) + _1533) * _1558), 0.0f) * _1565) + (_1517 * 0.60009766f));
                _1749 = ((max((((_1534 * _655) + _1533) * _1558), 0.0f) * _1565) + (_1518 * 0.60009766f));
                _1750 = _1519;
              } else {
                _1744 = 0.0f;
                _1745 = 0.0f;
                _1746 = 0.0f;
                _1747 = _1516;
                _1748 = _1517;
                _1749 = _1518;
                _1750 = _1519;
              }
            } else {
              if (or((_625 == 37), (_625 == 54))) {
                _1577 = -0.0f - _877;
                _1578 = -0.0f - _878;
                _1579 = -0.0f - _879;
                _1581 = dot(float3(_1577, _1578, _1579), float3(_687, _688, _689)) * 2.0f;
                _1585 = _1577 - (_1581 * _687);
                _1586 = _1578 - (_1581 * _688);
                _1587 = _1579 - (_1581 * _689);
                _1592 = max(1e-09f, dot(float3(_762, _763, _764), float3(_1585, _1586, _1587)));
                _1596 = ((_1585 * _881) / _1592) - _866;
                _1597 = ((_1586 * _881) / _1592) - _867;
                _1598 = ((_1587 * _881) / _1592) - _868;
                if (_915) {
                  _1601 = max(0.0f, (-200.0f - _714));
                  _1605 = min(max(dot(float3(_751, _752, _753), float3(_1596, _1597, _1598)), (-0.0f - _1601)), _1601);
                  _1678 = 1.0f;
                  _1679 = ((_1605 * _751) + _866);
                  _1680 = ((_1605 * _752) + _867);
                  _1681 = ((_1605 * _753) + _868);
                } else {
                  if (_714 < -100.0f) {
                    _1620 = sqrt(((_1597 * _1597) + (_1596 * _1596)) + (_1598 * _1598));
                    _1624 = min(_862, _1620);
                    _1678 = _884;
                    _1679 = ((_1624 * (_1596 / _1620)) + _866);
                    _1680 = ((_1624 * (_1597 / _1620)) + _867);
                    _1681 = ((_1624 * (_1598 / _1620)) + _868);
                  } else {
                    if (_714 < -0.0f) {
                      _1634 = abs(_714);
                      _1638 = min(max(dot(float3(_776, _777, _778), float3(_1596, _1597, _1598)), (-0.0f - _862)), _862);
                      _1648 = min(max(dot(float3(_751, _752, _753), float3(_1596, _1597, _1598)), (-0.0f - _1634)), _1634);
                      _1678 = _884;
                      _1679 = (((_1638 * _776) + _866) + (_1648 * _751));
                      _1680 = (((_1638 * _777) + _867) + (_1648 * _752));
                      _1681 = (((_1638 * _778) + _868) + (_1648 * _753));
                    } else {
                      _1656 = dot(float3(_866, _867, _868), float3(_1585, _1586, _1587));
                      _1660 = (_1656 * _1585) - _866;
                      _1661 = (_1656 * _1586) - _867;
                      _1662 = (_1656 * _1587) - _868;
                      _1670 = saturate(_862 / sqrt(((_1660 * _1660) + (_1661 * _1661)) + (_1662 * _1662)));  // [sem: expr_sat]
                      _1678 = 1.0f;
                      _1679 = ((_1670 * _1660) + _866);
                      _1680 = ((_1670 * _1661) + _867);
                      _1681 = ((_1670 * _1662) + _868);
                    }
                  }
                }
                _1683 = rsqrt(dot(float3(_1679, _1680, _1681), float3(_1679, _1680, _1681)));  // [sem: invLength]
                _1684 = _1683 * _1679;
                _1685 = _1683 * _1680;
                _1686 = _1683 * _1681;
                _1687 = _1684 - _877;
                _1688 = _1685 - _878;
                _1689 = _1686 - _879;
                _1691 = rsqrt(dot(float3(_1687, _1688, _1689), float3(_1687, _1688, _1689)));  // [sem: invLength]
                _1696 = dot(float3(_687, _688, _689), float3(_1684, _1685, _1686)) * _1678;
                _1698 = saturate(dot(float3(_687, _688, _689), float3(_1577, _1578, _1579)));  // [sem: expr_sat]
                _1700 = saturate(dot(float3(_687, _688, _689), float3((_1687 * _1691), (_1688 * _1691), (_1689 * _1691))));
                _1701 = saturate(_1696);  // [sem: _1696_sat]
                _1715 = 1.0f - ((_1700 * _1700) * 0.9f);
                _1718 = (0.03183099f / (_1715 * _1715)) * (0.5f / ((((_1698 * 0.9f) + 0.1f) * _1696) + (((_1696 * 0.9f) + 0.1f) * _1698)));
                _1744 = 0.0f;
                _1745 = 0.0f;
                _1746 = 0.0f;
                _1747 = (((float(half(max((_1718 * float(_308)), 0.0f) * _1701)) - _1516) * 0.875f) + _1516);
                _1748 = (((float(half(max((_1718 * float(_309)), 0.0f) * _1701)) - _1517) * 0.875f) + _1517);
                _1749 = (((float(half(max((_1718 * float(_310)), 0.0f) * _1701)) - _1518) * 0.875f) + _1518);
                _1750 = _1519;
              } else {
                _1744 = 0.0f;
                _1745 = 0.0f;
                _1746 = 0.0f;
                _1747 = _1516;
                _1748 = _1517;
                _1749 = _1518;
                _1750 = _1519;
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
        if (DIFFRACTION > 0.0f && float(_626) > 0.0f) {
          float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
              _1084, _1082, _690,
              float2(_98, _99), (_nearFarProj.x / _89),
              float3(_1073, _1074, _1075),
              float3(_687, _688, _689),
              float3(_653, _654, _655));
          float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * float(_626));
          _1747 *= _rndx_dMod.x;
          _1748 *= _rndx_dMod.y;
          _1749 *= _rndx_dMod.z;
        }
        // RenoDX: <<< [Patch: MaterialDiffraction]
        // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
        // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
        //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
        //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
        //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
        if (SMOOTH_TERMINATOR > 0.0f) {
          float _rndx_st = CallistoSmoothTerminator(_1078, _1085, _1084, SMOOTH_TERMINATOR, 0.5f);
          _1750 *= _rndx_st;
          _1747 *= _rndx_st;
          _1748 *= _rndx_st;
          _1749 *= _rndx_st;
        }
        // RenoDX: <<< [Patch: MaterialSmoothTerminator]
        _1752 = saturate((_856 * _856) * (1.0f / _849)) * (_727 * asfloat(_698.y));  // [sem: expr_sat]
        _1753 = _1752 * _825;
        _1754 = _1752 * _826;
        _1755 = _1752 * _827;
        if (_1089) {
          _1766 = ((half)(_391 * 2.0h)) + -1.0h;
          _1767 = ((half)(_392 * 2.0h)) + -1.0h;
          _1768 = ((half)(_393 * 2.0h)) + -1.0h;
          _1770 = rsqrt((half)(dot(half3(_1766, _1767, _1768), half3(_1766, _1767, _1768))));  // [sem: invLength]
          _1778 = 0.0h;
          _1779 = float(_1770 * _1766);
          _1780 = float(_1770 * _1767);
          _1781 = float(_1770 * _1768);
        } else {
          _1778 = _626;
          _1779 = 0.0f;
          _1780 = 1.0f;
          _1781 = 0.0f;
        }
        _1782 = float(_184);
        _1783 = (_1086 == 64);
        if ((((int)(uint)(_1783)) & (((int)(uint)(_202)) ^ 1)) == 0) {
          _1801 = saturate(exp2((_1782 * _1782) * ((_88 / _89) * -0.00577078f)));  // [sem: expr_sat]
        } else {
          _1791 = _cavityParams.z;
          _1801 = select((_1791 > 0.0f), select(_202, 0.0f, _395), 1.0f);  // [sem: expr_sat]
        }
        _1802 = _cavityParams.x;
        _1804 = select((_1802 == 0.0f), 1.0f, _1801);
        _1805 = float(_1778);
        _1806 = float(_308);
        _1807 = float(_309);
        _1808 = float(_310);
        _1809 = saturate(_872);  // [sem: _872_sat]
        _1814 = 0.7f / min(max(max(max(_1806, _1807), _1808), 0.01f), 0.7f);
        _1824 = (((_1814 * _1806) + -0.04f) * _1805) + 0.04f;
        _1825 = (((_1814 * _1807) + -0.04f) * _1805) + 0.04f;
        _1826 = (((_1814 * _1808) + -0.04f) * _1805) + 0.04f;
        if (_1783) {
          _1832 = (_1824 * _1804);
          _1833 = (_1825 * _1804);
          _1834 = (_1826 * _1804);
        } else {
          _1832 = _1824;
          _1833 = _1825;
          _1834 = _1826;
        }
        _1836 = _1806 * 0.875f;
        _1837 = _1807 * 0.875f;
        _1838 = _1808 * 0.875f;
        bool __defer_1831_1949 = false;
        if (!(_625 == 37)) {
          _1840 = (_625 == 54);
          _1841 = select(_1840, _1836, _1832);
          _1842 = select(_1840, _1837, _1833);
          _1843 = select(_1840, _1838, _1834);
          if (_1089) {
            _1855 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1779, _1780, _1781), float3(_863, _864, _865)))))), (1.0f - max(0.75f, (_690 * 2.0f)))), 0.0f);
            _1861 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1809), (1.0f - _690)), 0.0f);
            _1871 = (lerp(_1855.y, _1861.y, _624)) + ((lerp(_1855.x, _1861.x, _624)) * 0.01f);  // [sem: blended]
            _2038 = _1871;
            _2039 = _1871;
            _2040 = _1871;
          } else {
            if ((uint)((int)(_625) + (int)(-97)) < (uint)2) {
              if (!(abs(_246) > 0.99f)) {
                _1879 = -0.0f - _247;
                _1881 = rsqrt(dot(float3(_1879, 0.0f, _245), float3(_1879, 0.0f, _245)));  // [sem: invLength]
                _1885 = (_1881 * _1879);
                _1886 = (_1881 * _245);
              } else {
                _1885 = 1.0f;
                _1886 = 0.0f;
              }
              _1888 = -0.0f - (_246 * _1886);
              _1891 = (_1886 * _245) - (_1885 * _247);
              _1892 = _1885 * _246;
              _1894 = rsqrt(dot(float3(_1888, _1891, _1892), float3(_1888, _1891, _1892)));  // [sem: invLength]
              _1899 = _viewPos.x;
              _1900 = _viewPos.y;
              _1901 = _viewPos.z;
              _1902 = _1899 + _140;
              _1903 = _1900 + _141;
              _1904 = _1901 + _142;
              _1909 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_1885, 0.0f, _1886), float3(_1902, _1903, _1904)), dot(float3((_1894 * _1888), (_1891 * _1894), (_1894 * _1892)), float3(_1902, _1903, _1904))), 0.0f);
              _1913 = _1909.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
              _1914 = _1909.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
              _1915 = _1909.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
              _1917 = rsqrt(dot(float3(_1913, _1914, _1915), float3(_1913, _1914, _1915)));  // [sem: invLength]
              _1921 = (_1913 * _1917) + _687;
              _1922 = (_1914 * _1917) + _688;
              _1923 = (_1915 * _1917) + _689;
              _1925 = rsqrt(dot(float3(_1921, _1922, _1923), float3(_1921, _1922, _1923)));  // [sem: invLength]
              _1938 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1809), (1.0f - _690)), 0.0f);
              _1945 = _1938.y + (exp2(log2(saturate(dot(float3(_869, _870, _871), float3((_1921 * _1925), (_1922 * _1925), (_1923 * _1925))))) * 32.0f) * 2.5f);
              _2038 = (_1945 + (_1938.x * _1841));
              _2039 = (_1945 + (_1938.x * _1842));
              _2040 = (_1945 + (_1938.x * _1843));
            } else {
              _1950 = _1841;
              _1951 = _1842;
              _1952 = _1843;
              __defer_1831_1949 = true;
            }
          }
        } else {
          _1950 = _1836;
          _1951 = _1837;
          _1952 = _1838;
          __defer_1831_1949 = true;
        }
        if (__defer_1831_1949) {
          bool __defer_1949_2020 = false;
          if (_1783) {
            if (_625 == 65) {
              _2021 = _1950;
              _2022 = _1951;
              _2023 = _1952;
              __defer_1949_2020 = true;
            } else {
              _1958 = min(0.99f, _1809);
              _1963 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1958, saturate(1.0f - (_690 * 1.33f))), 0.0f);
              _1968 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1958, saturate(1.0f - (_690 * 0.47998047f))), 0.0f);
              _1972 = (_1968.x + _1963.x) * 0.5f;
              _1974 = (_1968.y + _1963.y) * 0.5f;
              _2038 = ((_1972 * _1950) + _1974);
              _2039 = ((_1972 * _1951) + _1974);
              _2040 = ((_1972 * _1952) + _1974);
            }
          } else {
            if (or((_625 == 33), (_625 == 53))) {
              _1991 = max(dot(float3(_1806, _1807, _1808), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
              _1995 = sqrt(_1806) - _1991;
              _1996 = sqrt(_1807) - _1991;
              _1997 = sqrt(_1808) - _1991;
              _2004 = saturate(1.0f - (pow(_1809, 4.0f)));  // [sem: expr_sat]
              _2021 = ((((_1995 * _478) + _1991) + (_2004 * (_1995 * (_480 - _478)))) * _479);
              _2022 = ((((_1996 * _478) + _1991) + ((_1996 * (_480 - _478)) * _2004)) * _479);
              _2023 = ((((_1997 * _478) + _1991) + ((_1997 * (_480 - _478)) * _2004)) * _479);
            } else {
              _2021 = _1950;
              _2022 = _1951;
              _2023 = _1952;
            }
            __defer_1949_2020 = true;
          }
          if (__defer_1949_2020) {
            _2028 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1809), (1.0f - _690)), 0.0f);
            _2038 = ((_2028.x * _2021) + _2028.y);
            _2039 = ((_2028.x * _2022) + _2028.y);
            _2040 = ((_2028.x * _2023) + _2028.y);
          }
        }
        _2044 = (_1747 * _1753) / max(0.01f, _2038);
        _2045 = (_1748 * _1754) / max(0.01f, _2039);
        _2046 = (_1749 * _1755) / max(0.01f, _2040);
        _2047 = dot(float3(_2044, _2045, _2046), float3(0.212671f, 0.71516f, 0.072169f));
        _2049 = _exposure3.w;
        _2053 = min((_2049 * 8192.0f), _2047) / max(1e-06f, _2047);
        _2055 = _exposure4.x;
        _2068 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_2044 * _2053)))));
        _2069 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_2045 * _2053)))));
        _2070 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_2046 * _2053)))));
        _2086 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - ((_1753 * (_1750 + _1744)) * _2055)))));
        _2087 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - ((_1754 * (_1750 + _1745)) * _2055)))));
        _2088 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - ((_1755 * (_1750 + _1746)) * _2055)))));
        _2089 = dot(float3(_2086, _2087, _2088), float3(0.212671f, 0.71516f, 0.072169f));
        __3__38__0__1__g_sceneDiffuseUAV[int2(_59, _61)] = float4(_2086, _2087, _2088, 0.0f);
        [branch]
        if (or(or(or((_2068 > 0.0f), (_2069 > 0.0f)), (_2070 > 0.0f)), (_2089 > 0.0f))) {
          __3__38__0__1__g_specularResultUAV[int2(_59, _61)] = float4(_2068, _2069, _2070, _2089);
        }
      }
    }
  }
}
