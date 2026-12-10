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

Texture2D<float2> __3__36__0__0__g_velocity : register(t79, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t63, space36);

Texture2D<uint> __3__36__0__0__g_depthStencilPrev : register(t26, space36);

RWTexture2D<float4> __3__38__0__1__g_sceneDiffuseUAV : register(u6, space38);

RWTexture2D<float4> __3__38__0__1__g_specularResultUAV : register(u9, space38);

RWTexture2D<float3> __3__38__0__1__g_glareManyLightsSpecularUAV : register(u12, space38);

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
  half _491;
  half _495;
  bool _496;
  bool _501;
  half _502;
  bool _505;
  half _506;
  bool _507;
  half _523;
  half _527;
  half _540;
  half _541;
  half _542;
  half _543;
  float _570;
  float _571;
  float _578;
  float _579;
  float _580;
  float _589;
  int _627;
  float _628;
  float _629;
  float _630;
  float _662;
  float _663;
  float _667;
  half _668;
  float _670;
  half _671;
  float _730;
  float _746;
  float _747;
  float _748;
  float _749;
  float _750;
  float _751;
  float _752;
  half _753;
  float _754;
  float _757;
  int _758;
  half _759;
  float _760;
  float _761;
  float _762;
  float _763;
  float _764;
  float _765;
  float _766;
  float _772;
  int _773;
  half _774;
  float _775;
  float _776;
  float _777;
  float _778;
  float _779;
  float _780;
  float _781;
  half _782;
  float _835;
  float _836;
  float _837;
  float _973;
  float _974;
  float _975;
  float _1204;
  float _1205;
  float _1206;
  float _1207;
  float _1208;
  float _1209;
  float _1210;
  float _1340;
  float _1664;
  float _1665;
  float _1666;
  float _1667;
  float _1826;
  float _1827;
  float _1828;
  float _1829;
  float _1892;
  float _1893;
  float _1894;
  float _1895;
  float _1896;
  float _1897;
  float _1898;
  half _1926;
  float _1927;
  float _1928;
  float _1929;
  float _1949;
  float _1980;
  float _1981;
  float _1982;
  float _2033;
  float _2034;
  float _2098;
  float _2099;
  float _2100;
  float _2169;
  float _2170;
  float _2171;
  float _2186;
  float _2187;
  float _2188;
  float _2270;
  float _2288;
  float _2336;
  float _2347;
  float _2348;
  float _2349;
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
  int _475;
  bool _492;
  bool _509;
  bool _510;
  half _514;
  float4 _529;
  float _545;
  float _549;
  float _550;
  float _557;
  float _558;
  float _559;
  float _573;
  float _581;
  bool _582;
  uint _612;
  int _614;
  float4 _621;
  float _622;
  float _623;
  float _631;
  bool _633;
  bool _634;
  float _639;
  float _672;
  float _687;
  float _691;
  float4 _696;
  float _703;
  float _704;
  float _705;
  float _706;
  float _717;
  int _721;
  int _725;
  float _741;
  float _742;
  float _743;
  half _788;
  float _801;
  float _802;
  float _803;
  float _804;
  float _805;
  float _806;
  float _815;
  float _816;
  float _817;
  float _818;
  float _821;
  float _826;
  float _827;
  float _828;
  float _830;
  float _838;
  float _839;
  float _840;
  float _842;
  float _843;
  float _844;
  uint2 _846;
  int _856;
  float _859;
  float _860;
  float _861;
  float _862;
  float _864;
  float _865;
  float _866;
  float _867;
  int _869;
  int _870;
  int _872;
  int _873;
  float _875;
  float _876;
  float _877;
  float _878;
  float _884;
  float _885;
  float _886;
  float _887;
  float _888;
  float _893;
  float _894;
  float _895;
  float _896;
  float _898;
  float _899;
  float _900;
  float _901;
  float _905;
  float _906;
  float _907;
  float _909;
  float _910;
  float _911;
  float _912;
  float _915;
  float _918;
  float _921;
  float _923;
  float _924;
  float _925;
  float _926;
  float _933;
  float _936;
  float _944;
  bool _947;
  bool _948;
  bool _949;
  bool _950;
  float _967;
  float _977;
  float _980;
  float _993;
  float _994;
  float _997;
  float _999;
  float _1004;
  float _1010;
  float _1011;
  float _1012;
  float _1013;
  float _1014;
  float _1015;
  float _1016;
  float _1017;
  float _1018;
  float _1019;
  float _1020;
  float _1021;
  float _1025;
  float _1026;
  float _1027;
  float _1029;
  float _1030;
  float _1032;
  float _1039;
  float _1049;
  float _1050;
  float _1051;
  float _1056;
  float _1060;
  float _1061;
  float _1062;
  bool _1063;
  float _1066;
  float _1067;
  float _1073;
  float _1077;
  float _1078;
  float _1079;
  float _1081;
  float _1087;
  float _1102;
  float _1106;
  float _1110;
  float _1111;
  float _1112;
  float _1114;
  float _1123;
  float _1127;
  float _1137;
  float _1138;
  float _1141;
  float _1148;
  float _1151;
  float _1155;
  float _1156;
  float _1157;
  float _1159;
  float _1165;
  float _1174;
  float _1182;
  float _1186;
  float _1187;
  float _1188;
  float _1196;
  float _1212;
  float _1213;
  float _1214;
  float _1215;
  float _1216;
  float _1217;
  float _1218;
  float _1220;
  float _1221;
  float _1222;
  float _1223;
  float _1226;
  float _1228;
  float _1230;
  float _1232;
  float _1233;
  int _1234;
  bool _1237;
  float _1239;
  float _1240;
  float _1241;
  float _1243;
  float _1244;
  float _1250;
  float _1254;
  float _1255;
  float _1256;
  float _1260;
  float _1261;
  float _1262;
  float _1269;
  float _1273;
  float _1278;
  float _1280;
  int _1283;
  float _1288;
  float _1290;
  float _1291;
  float _1293;
  float _1294;
  float _1295;
  float _1296;
  float _1297;
  float _1301;
  float _1302;
  float _1303;
  float _1304;
  float _1306;
  float _1312;
  float _1318;
  float _1319;
  float _1325;
  float _1328;
  float _1344;
  float _1353;
  float _1358;
  float _1364;
  float _1365;
  float _1369;
  float _1370;
  float _1375;
  float _1387;
  float _1391;
  float _1401;
  float _1402;
  float _1406;
  float _1408;
  float _1409;
  float _1425;
  float _1432;
  float _1433;
  float _1446;
  float _1457;
  float _1462;
  float _1463;
  float _1479;
  float _1494;
  float _1495;
  float _1496;
  float _1498;
  float _1512;
  float _1516;
  float _1517;
  float _1518;
  float _1525;
  float _1538;
  float _1541;
  float _1542;
  float _1544;
  float _1547;
  float _1548;
  float _1549;
  float _1553;
  float _1554;
  float _1555;
  float _1556;
  float _1557;
  float _1558;
  float _1570;
  float _1574;
  float _1578;
  float _1579;
  float _1580;
  float _1581;
  float _1593;
  float _1597;
  float _1613;
  float _1621;
  float _1622;
  float _1624;
  float _1627;
  float _1628;
  float _1636;
  float _1637;
  float _1649;
  float _1653;
  float _1675;
  float _1676;
  float _1678;
  float _1681;
  float _1682;
  float _1690;
  float _1702;
  float _1706;
  float _1713;
  float _1725;
  float _1726;
  float _1727;
  float _1729;
  float _1733;
  float _1734;
  float _1735;
  float _1740;
  float _1744;
  float _1745;
  float _1746;
  float _1749;
  float _1753;
  float _1768;
  float _1772;
  float _1782;
  float _1786;
  float _1796;
  float _1804;
  float _1808;
  float _1809;
  float _1810;
  float _1818;
  float _1831;
  float _1832;
  float _1833;
  float _1834;
  float _1835;
  float _1836;
  float _1837;
  float _1839;
  float _1844;
  float _1846;
  float _1848;
  float _1849;
  float _1863;
  float _1866;
  float _1900;
  float _1901;
  float _1902;
  float _1903;
  half _1914;
  half _1915;
  half _1916;
  half _1918;
  float _1930;
  bool _1931;
  float _1939;
  float _1950;
  float _1952;
  float _1953;
  float _1954;
  float _1955;
  float _1956;
  float _1957;
  float _1962;
  float _1972;
  float _1973;
  float _1974;
  float _1984;
  float _1985;
  float _1986;
  bool _1988;
  float _1989;
  float _1990;
  float _1991;
  float2 _2003;
  float2 _2009;
  float _2019;
  float _2027;
  float _2029;
  float _2036;
  float _2039;
  float _2040;
  float _2042;
  float _2047;
  float _2048;
  float _2049;
  float _2050;
  float _2051;
  float _2052;
  float4 _2057;
  float _2061;
  float _2062;
  float _2063;
  float _2065;
  float _2069;
  float _2070;
  float _2071;
  float _2073;
  float2 _2086;
  float _2093;
  float _2106;
  float2 _2111;
  float2 _2116;
  float _2120;
  float _2122;
  float _2139;
  float _2143;
  float _2144;
  float _2145;
  float _2152;
  float2 _2176;
  float _2189;
  float _2190;
  float _2191;
  float _2192;
  float _2193;
  float _2194;
  float _2195;
  float _2197;
  float _2201;
  float _2202;
  float _2203;
  float _2204;
  int _2206;
  int _2207;
  float _2208;
  float _2209;
  int _2214;
  int _2215;
  float _2233;
  float _2246;
  float _2247;
  float _2248;
  float _2251;
  float _2253;
  float _2255;
  float _2257;
  float _2261;
  float _2271;
  float _2272;
  float _2279;
  float _2280;
  float _2281;
  float _2282;
  float _2284;
  float2 _2323;
  float _2326;
  float _2327;
  float _2340;
  float _2341;
  float _2342;
  float _2356;
  float _2357;
  float _2358;
  float _2371;
  float _2372;
  float _2373;
  bool _2401;
  float _2408;
  float _2418;
  float _2419;
  float _2420;
  float _2436;
  float _2437;
  float _2438;
  float _2439;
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
        _458 = saturate((half)(saturate((half)(((half)(((half)(_438 * 0.3395996h)) + ((half)(_437 * 0.61328125h)))) + ((half)(_439 * 0.04736328h))))));
        _459 = saturate((half)(saturate((half)(((half)(((half)(_438 * 0.9165039h)) + ((half)(_437 * 0.07019043h)))) + ((half)(_439 * 0.013450623h))))));
        _460 = saturate((half)(saturate((half)(((half)(((half)(_438 * 0.109558105h)) + ((half)(_437 * 0.020614624h)))) + ((half)(_439 * 0.8696289h))))));
        _461 = max(0.020004272h, _334);
        _462 = saturate((half)(half(((float)((uint)((uint)(_301.y & 255)))) * 0.003921569f)));  // [sem: expr_sat]
        _463 = ((uint)_93 > (uint)10);
        _464 = _85 & 126;
        bool __defer_298_500 = false;
        if (_463) {
          _469 = select(or(((uint)_93 < (uint)20), (_93 == 107)), 0.0f, _462);
          _475 = (int)(_93) + (int)(-105);
          bool __defer_465_494 = false;
          bool __defer_465_490 = false;
          bool __defer_465_481 = false;
          if (!or((_93 == 98), or((_464 == 96), (_93 == 108)))) {
            if ((uint)_475 < (uint)2) {
              if (_350 == 1) {
                __defer_465_481 = true;
              } else {
                _491 = _469;
              }
              __defer_465_490 = true;
            } else {
              if (_93 == 65) {
                __defer_465_481 = true;
              } else {
                if (or((_93 == 24), (_93 == 29))) {
                  _495 = 0.0h;
                  _496 = (_93 == 40);
                  __defer_465_494 = true;
                } else {
                  if (_93 == 19) {
                    _501 = true;
                    _502 = _469;
                    __defer_298_500 = true;
                  } else {
                    _491 = _469;
                    __defer_465_490 = true;
                  }
                }
              }
            }
          } else {
            __defer_465_481 = true;
          }
          if (__defer_465_481) {
            _491 = 0.0h;
            __defer_465_490 = true;
          }
          if (__defer_465_490) {
            _492 = (_93 == 40);
            if (!((uint)_475 < (uint)2)) {
              _495 = _491;
              _496 = _492;
              __defer_465_494 = true;
            } else {
              _505 = _492;
              _506 = _491;
              _507 = true;
            }
          }
          if (__defer_465_494) {
            if (!or((_464 == 26), (_93 == 28))) {
              _501 = _496;
              _502 = _495;
              __defer_298_500 = true;
            } else {
              _505 = _496;
              _506 = _495;
              _507 = true;
            }
          }
        } else {
          _501 = false;
          _502 = _462;
          __defer_298_500 = true;
        }
        if (__defer_298_500) {
          _505 = _501;
          _506 = _502;
          _507 = (_93 == 107);
        }
        _509 = (_93 == 65);
        _510 = (_464 == 64);
        bool __branch_chain_504;
        if (_93 == 37) {
          _523 = 0.0h;
          __branch_chain_504 = true;
        } else {
          _514 = select((_93 == 54), 0.0f, _506);
          if (!or((_93 == 53), or((_93 == 33), or((_93 == 52), (_464 == 66))))) {
            _523 = _514;
            __branch_chain_504 = true;
          } else {
            __branch_chain_504 = false;
          }
        }
        if (__branch_chain_504) {
          if (or((_464 == 54), _510)) {
            _527 = _523;
            _529 = __3__36__0__0__g_character.Load(int3(_67, _69, 0));  // [sem: _3__36__0__0__g_character_load]
            _540 = _527;
            _541 = (half)(half(saturate(_529.x)));
            _542 = (half)(half(saturate(_529.y)));
            _543 = (half)(half(saturate(_529.z)));
          } else {
            _540 = _523;
            _541 = 0.0h;
            _542 = 0.0h;
            _543 = 0.0h;
          }
        } else {
          _527 = _514;
          _529 = __3__36__0__0__g_character.Load(int3(_67, _69, 0));  // [sem: _3__36__0__0__g_character_load]
          _540 = _527;
          _541 = (half)(half(saturate(_529.x)));
          _542 = (half)(half(saturate(_529.y)));
          _543 = (half)(half(saturate(_529.z)));
        }
        _545 = float(_542);
        _549 = (float(_541) * 2.0f) + -1.0f;
        _550 = (_545 * 2.0f) + -1.0f;
        if (_464 == 66) {
          _578 = _549;
          _579 = _550;
          _580 = ((float(_543) * 2.0f) + -1.0f);
        } else {
          _557 = 1.0f - abs(_549);
          _558 = abs(_550);
          _559 = _557 - _558;
          if (!(_559 >= 0.0f)) {
            _570 = ((1.0f - _558) * select((_549 >= 0.0f), 1.0f, -1.0f));
            _571 = (_557 * select((_550 >= 0.0f), 1.0f, -1.0f));
          } else {
            _570 = _549;
            _571 = _550;
          }
          _573 = rsqrt(dot(float3(_570, _571, _559), float3(_570, _571, _559)));  // [sem: invLength]
          _578 = (_573 * _570);
          _579 = (_573 * _571);
          _580 = (_573 * _559);
        }
        _581 = _lightingParams.x;
        _582 = (_581 > 0.5f);
        if (_582) {
          _589 = (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_102, _103), 0.0f))).y);
        } else {
          _589 = 0.0f;
        }
        bool __defer_588_608 = false;
        if (!(_93 == 33)) {
          if (_93 == 53) {
            if ((((int)((uint)((half)(((half)(_543 * 255.0h)) + 0.5h)))) & 224) == 0) {
              _627 = 51;
              _628 = 0.0f;
              _629 = 0.0f;
              _630 = 0.0f;
            } else {
              __defer_588_608 = true;
            }
          } else {
            [branch]
            if (_93 == 54) {
              if ((((int)((uint)((half)(((half)(_543 * 255.0h)) + 0.5h)))) & 127) == 0) {
                _627 = 51;
                _628 = 0.0f;
                _629 = 0.0f;
                _630 = 0.0f;
              } else {
                _627 = 54;
                _628 = 0.0f;
                _629 = 0.0f;
                _630 = 0.0f;
              }
            } else {
              _627 = _93;
              _628 = 0.0f;
              _629 = 0.0f;
              _630 = 0.0f;
            }
          }
        } else {
          __defer_588_608 = true;
        }
        if (__defer_588_608) {
          _612 = (uint)((float(_543) * 255.0f) + 0.5f);
          _614 = ((uint)((uint)(_612)) >> 5) & 7;
          if (!(_614 == 0)) {
            _621 = __3__35__0__0__MaterialParameterPresetTableConstantBuffer_raw[((int)((int)(_614) + (int)(1)))];
            _622 = _621.x;
            _623 = _621.y;
            _627 = _93;
            _628 = min((1.0f - _623), _622);
            _629 = (((float)((uint)((uint)(_612 & 31)))) * 0.032258064f);
            _630 = _622;
          } else {
            _627 = _93;
            _628 = 0.0f;
            _629 = 0.0f;
            _630 = 0.0f;
          }
        }
        _631 = float(_540);
        _633 = ((_627 & 126) == 66);
        _634 = (_627 == 52);
        bool __defer_626_756 = false;
        bool __defer_626_745 = false;
        bool __defer_626_669 = false;
        bool __defer_626_666 = false;
        bool __defer_626_661 = false;
        if (or(_634, _633)) {
          _639 = (float)((uint)((uint)(((int)((uint)((uint)(_155)) * (uint)(73))) & 127)));
          bool __defer_636_665 = false;
          if (or(_634, (_627 == 67))) {
            if (_631 > (frac(frac(dot(float2(((_639 * 32.665f) + _98), ((_639 * 11.815f) + _99)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.2f)) {
              _757 = _631;
              _758 = 51;
              _759 = 0.0h;
              _760 = 0.0f;
              _761 = 0.0f;
              _762 = 0.0f;
              _763 = 0.0f;
              _764 = float(select(_509, _370, _431));
              _765 = float(select(_509, _371, _432));
              _766 = float(select(_509, _372, _433));
              __defer_626_756 = true;
            } else {
              if (_634) {
                _662 = 1.0f;
                _663 = 0.0f;
                __defer_626_661 = true;
              } else {
                __defer_636_665 = true;
              }
            }
          } else {
            __defer_636_665 = true;
          }
          if (__defer_636_665) {
            if (_633) {
              _670 = _631;
              _671 = 0.0h;
              __defer_626_669 = true;
            } else {
              _667 = _631;
              _668 = 0.0h;
              __defer_626_666 = true;
            }
          }
        } else {
          _662 = 0.0f;
          _663 = _631;
          __defer_626_661 = true;
        }
        if (__defer_626_661) {
          _667 = _662;
          _668 = (half)(half(_663));
          __defer_626_666 = true;
        }
        if (__defer_626_666) {
          if (_634) {
            _670 = _667;
            _671 = _668;
            __defer_626_669 = true;
          } else {
            _741 = float(select(_509, _370, _431));
            _742 = float(select(_509, _371, _432));
            _743 = float(select(_509, _372, _433));
            if (_627 == 51) {
              _757 = _667;
              _758 = 51;
              _759 = _668;
              _760 = 0.0f;
              _761 = 0.0f;
              _762 = 0.0f;
              _763 = 0.0f;
              _764 = _741;
              _765 = _742;
              _766 = _743;
              _772 = _757;
              _773 = _758;
              _774 = _759;
              _775 = _760;
              _776 = _761;
              _777 = _762;
              _778 = _763;
              _779 = _764;
              _780 = _765;
              _781 = _766;
              _782 = (half)(saturate((half)(((half)(((half)(_459 + _458)) + _460)) * 1.2001953h)));
            } else {
              _746 = _741;
              _747 = _742;
              _748 = _743;
              _749 = 0.0f;
              _750 = 0.0f;  // [sem: blended]
              _751 = 0.0f;  // [sem: blended]
              _752 = 0.0f;  // [sem: blended]
              _753 = _668;
              _754 = _667;
              if (_627 == 55) {
                _757 = _754;
                _758 = 55;
                _759 = _753;
                _760 = _750;
                _761 = _751;
                _762 = _752;
                _763 = _749;
                _764 = _746;
                _765 = _747;
                _766 = _748;
                _772 = _757;
                _773 = _758;
                _774 = _759;
                _775 = _760;
                _776 = _761;
                _777 = _762;
                _778 = _763;
                _779 = _764;
                _780 = _765;
                _781 = _766;
                _782 = (half)(saturate((half)(((half)(((half)(_459 + _458)) + _460)) * 1.2001953h)));
              } else {
                _772 = _754;
                _773 = _627;
                _774 = _753;
                _775 = _750;
                _776 = _751;
                _777 = _752;
                _778 = _749;
                _779 = _746;
                _780 = _747;
                _781 = _748;
                _782 = 1.0h;
              }
            }
          }
        }
        if (__defer_626_669) {
          _672 = float(_461);
          _687 = (_152 * 2.0f) + 1.0f;
          _691 = (_670 * 7.0f) + 1.0f;
          _696 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2((((dot(float3(_144, _145, _146), float3(((_580 * _396) - (_579 * _397)), ((_578 * _397) - (_580 * _395)), ((_579 * _395) - (_578 * _396)))) * 2.0f) / _687) * _691), (((dot(float3(_144, _145, _146), float3(_578, _579, _580)) * 0.5f) / _687) * _691)), 0.0f);
          _703 = saturate((_670 * 0.5f) + (_672 * 2.0f));  // [sem: expr_sat]
          _704 = _696.x * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _705 = _696.y * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _706 = _696.z * 2.0f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
          _717 = _bevelParams.y;
          if (_634) {
            _721 = _globalLightParams.z;
            _725 = _globalLightParams.w;
            _730 = (((asfloat(_721) * _672) + _717) + (asfloat(_725) * float(half(((float)((uint)((uint)(_301.z & 255)))) * 0.003921569f))));
          } else {
            _730 = _717;
          }
          _746 = float(select(_509, _370, _431));
          _747 = float(select(_509, _371, _432));
          _748 = float(select(_509, _372, _433));
          _749 = _730;
          _750 = (lerp(_704, 1.0f, _703));  // [sem: blended]
          _751 = (lerp(_705, 1.0f, _703));  // [sem: blended]
          _752 = (lerp(_706, 1.0f, _703));  // [sem: blended]
          _753 = _671;
          _754 = _670;
          __defer_626_745 = true;
        }
        if (__defer_626_745) {
          if (_627 == 55) {
            _757 = _754;
            _758 = 55;
            _759 = _753;
            _760 = _750;
            _761 = _751;
            _762 = _752;
            _763 = _749;
            _764 = _746;
            _765 = _747;
            _766 = _748;
            __defer_626_756 = true;
          } else {
            _772 = _754;
            _773 = _627;
            _774 = _753;
            _775 = _750;
            _776 = _751;
            _777 = _752;
            _778 = _749;
            _779 = _746;
            _780 = _747;
            _781 = _748;
            _782 = 1.0h;
          }
        }
        if (__defer_626_756) {
          _772 = _757;
          _773 = _758;
          _774 = _759;
          _775 = _760;
          _776 = _761;
          _777 = _762;
          _778 = _763;
          _779 = _764;
          _780 = _765;
          _781 = _766;
          _782 = (half)(saturate((half)(((half)(((half)(_459 + _458)) + _460)) * 1.2001953h)));
        }
        _788 = ((half)(0.7001953h / (half)(min((half)(max((half)(max((half)(max(_458, _459)), _460)), 0.010002136h)), 0.7001953h)))) * _782;
        _801 = float(((half)(((half)(((half)(_788 * _458)) + -0.040008545h)) * _774)) + 0.040008545h);
        _802 = float(((half)(((half)(((half)(_788 * _459)) + -0.040008545h)) * _774)) + 0.040008545h);
        _803 = float(((half)(((half)(((half)(_788 * _460)) + -0.040008545h)) * _774)) + 0.040008545h);
        _804 = float(_431);
        _805 = float(_432);
        _806 = float(_433);
        if (_582) {
          _815 = float(saturate((half)((half)(rsqrt((half)(dot(half3(_370, _371, _372), half3(_370, _371, _372))))) * _371)));
          _816 = _815 * _815;
          _817 = _816 * _816;
          _818 = _817 * _817;
          _821 = (_818 * _818) * (_589 * select(or((_93 == 29), or(_505, _507)), 0.0f, 1.0f));
          _826 = _804 - (_821 * _804);
          _827 = (_821 * (1.0f - _805)) + _805;
          _828 = _806 - (_821 * _806);
          _830 = rsqrt(dot(float3(_826, _827, _828), float3(_826, _827, _828)));  // [sem: invLength]
          _835 = (_826 * _830);
          _836 = (_827 * _830);
          _837 = (_828 * _830);
        } else {
          _835 = _804;
          _836 = _805;
          _837 = _806;
        }
        _838 = float(_461);
        _839 = _838 * _838;
        _840 = _839 * _839;
        _842 = float(_461 * 0.60009766h);
        _843 = _842 * _842;
        _844 = _843 * _843;
        _846 = __3__36__0__0__g_manyLightsHitData.Load(int3(_67, _69, 0));  // [sem: _3__36__0__0__g_manyLightsHitData_load]
        _856 = select((((int)(_846.x) | (int)(_846.y)) != 0), (((uint)((uint)(_846.x)) >> 16) & 32767), 32767);
        _859 = __3__37__0__0__g_manyLightsDataBuffer[_856]._position.x;
        _860 = __3__37__0__0__g_manyLightsDataBuffer[_856]._position.y;
        _861 = __3__37__0__0__g_manyLightsDataBuffer[_856]._position.z;
        _862 = __3__37__0__0__g_manyLightsDataBuffer[_856]._position.w;
        _864 = __3__37__0__0__g_manyLightsDataBuffer[_856]._color.x;
        _865 = __3__37__0__0__g_manyLightsDataBuffer[_856]._color.y;
        _866 = __3__37__0__0__g_manyLightsDataBuffer[_856]._color.z;
        // RenoDX: >>> [Patch: LocalLightHueCorrection] [Version: 1.16.00]
        // Description: Corrects the resolved local-light RGB toward the configured warm-fire hue and saturation before
        //              the color reaches its alpha, geometry, or scene-composite consumers. Only the already-resolved
        //              X/Y/Z color channels are rewritten; the W channel and resource index remain untouched.
        //              The explicit neutral-settings gate performs no helper call or RGB write when hue is 0 and
        //              saturation is 1, so the disabled path is the exact successor-A dataflow.
        if (LOCAL_LIGHT_HUE_CORRECTION > 0.0f || abs(LOCAL_LIGHT_SATURATION - 1.0f) > 1e-6f) {
          float3 _rndx_local_light_corrected = ApplyLocalLightHueCorrection(
              float3(_864, _865, _866),
              LOCAL_LIGHT_HUE_CORRECTION,
              LOCAL_LIGHT_SATURATION);
          _864 = _rndx_local_light_corrected.x;
          _865 = _rndx_local_light_corrected.y;
          _866 = _rndx_local_light_corrected.z;
        }
        // RenoDX: <<< [Patch: LocalLightHueCorrection]
        _867 = __3__37__0__0__g_manyLightsDataBuffer[_856]._color.w;
        _869 = __3__37__0__0__g_manyLightsDataBuffer[_856]._up.x;
        _870 = __3__37__0__0__g_manyLightsDataBuffer[_856]._up.y;
        _872 = __3__37__0__0__g_manyLightsDataBuffer[_856]._look.x;
        _873 = __3__37__0__0__g_manyLightsDataBuffer[_856]._look.y;
        _875 = (float)((bool)((((float)((uint)((uint)(_846.x & 65535)))) * 0.01560998f) >= 1000.0f));  // [sem: _3__36__0__0__g_manyLightsHitData_load_derived]
        _876 = _859 - _144;
        _877 = _860 - _145;
        _878 = _861 - _146;
        _884 = sqrt(((_876 * _876) + (_877 * _877)) + (_878 * _878));
        _885 = 1.0f / _884;
        _886 = _885 * _876;
        _887 = _885 * _877;
        _888 = _885 * _878;
        _893 = f16tof32(((uint)(_869 & 65535)));
        _894 = f16tof32(((uint)((uint)((uint)(_869)) >> 16)));
        _895 = f16tof32(((uint)(_870 & 65535)));
        _896 = f16tof32(((uint)((uint)((uint)(_870)) >> 16)));
        _898 = rsqrt(dot(float3(_893, _894, _895), float3(_893, _894, _895)));  // [sem: invLength]
        _899 = _898 * _893;
        _900 = _898 * _894;
        _901 = _898 * _895;
        _905 = f16tof32(((uint)(_872 & 65535)));
        _906 = f16tof32(((uint)((uint)((uint)(_872)) >> 16)));
        _907 = f16tof32(((uint)(_873 & 65535)));
        _909 = rsqrt(dot(float3(_905, _906, _907), float3(_905, _906, _907)));  // [sem: invLength]
        _910 = _909 * _905;
        _911 = _909 * _906;
        _912 = _909 * _907;
        _915 = (_911 * _901) - (_912 * _900);
        _918 = (_912 * _899) - (_910 * _901);
        _921 = (_910 * _900) - (_911 * _899);
        _923 = rsqrt(dot(float3(_915, _918, _921), float3(_915, _918, _921)));  // [sem: invLength]
        _924 = _915 * _923;
        _925 = _918 * _923;
        _926 = _921 * _923;
        if (!(!(_896 >= 0.0f))) {
          _933 = mad(_888, _901, mad(_887, _900, (_899 * _886)));
          _936 = mad(_888, _912, mad(_887, _911, (_910 * _886)));
          _944 = atan((-0.0f - _936) / (-0.0f - _933));
          _947 = (_933 > -0.0f);
          _948 = (_933 == -0.0f);
          _949 = (_936 <= -0.0f);
          _950 = (_936 > -0.0f);
          _967 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_886, _887, _888), float3(_910, _911, _912))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_873)) >> 16)))) * saturate(abs(select(and(_948, _949), 0.5f, select(and(_948, _950), -0.5f, (select(and(_947, _950), (_944 + -3.1415927f), select(and(_947, _949), (_944 + 3.1415927f), _944)) * 0.31830987f)))))) + _896)), 0.0f);
          _973 = (_967.x * _864);
          _974 = (_967.x * _865);
          _975 = (_967.x * _866);
        } else {
          _973 = _864;
          _974 = _865;
          _975 = _866;
        }
        _977 = _exposure2.x;
        _980 = _cavityParams.w;
        _993 = min(min(512.0f, ((_980 * 192.0f) + 128.0f)), ((((min(0.6f, ((_980 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_977 * 8.0f))) * dot(float3(_864, _865, _866), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        _994 = abs(_867);
        _997 = max((_994 * _994), (_884 * _884));
        _999 = _993 * _993;
        _1004 = saturate(1.0f - ((_997 * _997) / (_999 * _999)));  // [sem: expr_sat]
        _1010 = select((_867 > 99999.0f), 0.0f, _994);
        _1011 = _153 * _144;
        _1012 = _153 * _145;
        _1013 = _153 * _146;
        _1014 = _886 * _884;
        _1015 = _887 * _884;
        _1016 = _888 * _884;
        _1017 = -0.0f - _1011;
        _1018 = -0.0f - _1012;
        _1019 = -0.0f - _1013;
        _1020 = dot(float3(_1017, _1018, _1019), float3(_835, _836, _837));
        _1021 = _1020 * 2.0f;
        _1025 = _1017 - (_1021 * _835);
        _1026 = _1018 - (_1021 * _836);
        _1027 = _1019 - (_1021 * _837);
        _1029 = dot(float3(_910, _911, _912), float3(_1014, _1015, _1016));
        _1030 = -0.0f - _1029;
        _1032 = (float)((bool)(_1029 < -0.0f));
        _1039 = dot(float3(_779, _780, _781), float3(_910, _911, _912));
        _1049 = ((_779 - (_1039 * _910)) * _1030) + ((_1029 * _910) - _1014);
        _1050 = ((_780 - (_1039 * _911)) * _1030) + ((_1029 * _911) - _1015);
        _1051 = ((_781 - (_1039 * _912)) * _1030) + ((_1029 * _912) - _1016);
        _1056 = max(1e-09f, dot(float3(_910, _911, _912), float3(_1025, _1026, _1027)));
        _1060 = ((_1025 * _1029) / _1056) - _1014;
        _1061 = ((_1026 * _1029) / _1056) - _1015;
        _1062 = ((_1027 * _1029) / _1056) - _1016;
        _1063 = (_862 < -200.0f);
        if (_1063) {
          _1066 = max(0.0f, (-200.0f - _862));
          _1067 = -0.0f - _1066;
          _1073 = min(max(dot(float3(_899, _900, _901), float3((-0.0f - _1014), (-0.0f - _1015), (-0.0f - _1016))), _1067), _1066);
          _1077 = (_1073 * _899) + _1014;
          _1078 = (_1073 * _900) + _1015;
          _1079 = (_1073 * _901) + _1016;
          _1081 = rsqrt(dot(float3(_1077, _1078, _1079), float3(_1077, _1078, _1079)));  // [sem: invLength]
          _1087 = min(max(dot(float3(_899, _900, _901), float3(_1060, _1061, _1062)), _1067), _1066);
          _1204 = (_1077 * _1081);
          _1205 = (_1078 * _1081);
          _1206 = (_1079 * _1081);
          _1207 = 1.0f;
          _1208 = ((_1087 * _899) + _1014);
          _1209 = ((_1087 * _900) + _1015);
          _1210 = ((_1087 * _901) + _1016);
        } else {
          if (_862 < -100.0f) {
            _1102 = sqrt(((_1049 * _1049) + (_1050 * _1050)) + (_1051 * _1051));
            _1106 = min(_1010, _1102);
            _1110 = (_1106 * (_1049 / _1102)) + _1014;
            _1111 = (_1106 * (_1050 / _1102)) + _1015;
            _1112 = (_1106 * (_1051 / _1102)) + _1016;
            _1114 = rsqrt(dot(float3(_1110, _1111, _1112), float3(_1110, _1111, _1112)));  // [sem: invLength]
            _1123 = sqrt(((_1061 * _1061) + (_1060 * _1060)) + (_1062 * _1062));
            _1127 = min(_1010, _1123);
            _1204 = (_1110 * _1114);
            _1205 = (_1111 * _1114);
            _1206 = (_1112 * _1114);
            _1207 = _1032;
            _1208 = ((_1127 * (_1060 / _1123)) + _1014);
            _1209 = ((_1127 * (_1061 / _1123)) + _1015);
            _1210 = ((_1127 * (_1062 / _1123)) + _1016);
          } else {
            if (_862 < -0.0f) {
              _1137 = abs(_862);
              _1138 = -0.0f - _1010;
              _1141 = min(max(dot(float3(_924, _925, _926), float3(_1049, _1050, _1051)), _1138), _1010);
              _1148 = -0.0f - _1137;
              _1151 = min(max(dot(float3(_899, _900, _901), float3(_1049, _1050, _1051)), _1148), _1137);
              _1155 = ((_1141 * _924) + _1014) + (_1151 * _899);
              _1156 = ((_1141 * _925) + _1015) + (_1151 * _900);
              _1157 = ((_1141 * _926) + _1016) + (_1151 * _901);
              _1159 = rsqrt(dot(float3(_1155, _1156, _1157), float3(_1155, _1156, _1157)));  // [sem: invLength]
              _1165 = min(max(dot(float3(_924, _925, _926), float3(_1060, _1061, _1062)), _1138), _1010);
              _1174 = min(max(dot(float3(_899, _900, _901), float3(_1060, _1061, _1062)), _1148), _1137);
              _1204 = (_1155 * _1159);
              _1205 = (_1156 * _1159);
              _1206 = (_1157 * _1159);
              _1207 = _1032;
              _1208 = (((_1165 * _924) + _1014) + (_1174 * _899));
              _1209 = (((_1165 * _925) + _1015) + (_1174 * _900));
              _1210 = (((_1165 * _926) + _1016) + (_1174 * _901));
            } else {
              _1182 = dot(float3(_1014, _1015, _1016), float3(_1025, _1026, _1027));
              _1186 = (_1182 * _1025) - _1014;
              _1187 = (_1182 * _1026) - _1015;
              _1188 = (_1182 * _1027) - _1016;
              _1196 = saturate(_1010 / sqrt(((_1186 * _1186) + (_1187 * _1187)) + (_1188 * _1188)));  // [sem: expr_sat]
              _1204 = _886;
              _1205 = _887;
              _1206 = _888;
              _1207 = 1.0f;
              _1208 = ((_1196 * _1186) + _1014);
              _1209 = ((_1196 * _1187) + _1015);
              _1210 = ((_1196 * _1188) + _1016);
            }
          }
        }
        _1212 = rsqrt(dot(float3(_1208, _1209, _1210), float3(_1208, _1209, _1210)));  // [sem: invLength]
        _1213 = _1212 * _1208;
        _1214 = _1212 * _1209;
        _1215 = _1212 * _1210;
        _1216 = _1213 - _1011;
        _1217 = _1214 - _1012;
        _1218 = _1215 - _1013;
        _1220 = rsqrt(dot(float3(_1216, _1217, _1218), float3(_1216, _1217, _1218)));  // [sem: invLength]
        _1221 = _1216 * _1220;
        _1222 = _1217 * _1220;
        _1223 = _1218 * _1220;
        _1226 = max(dot(float3(_779, _780, _781), float3(_886, _887, _888)), dot(float3(_779, _780, _781), float3(_1204, _1205, _1206))) * _1207;
        _1228 = dot(float3(_835, _836, _837), float3(_1213, _1214, _1215)) * _1207;
        _1230 = saturate(dot(float3(_835, _836, _837), float3(_1017, _1018, _1019)));  // [sem: expr_sat]
        _1232 = saturate(dot(float3(_835, _836, _837), float3(_1221, _1222, _1223)));  // [sem: expr_sat]
        _1233 = dot(float3(_1017, _1018, _1019), float3(_1221, _1222, _1223));
        _1234 = _773 & -2;
        _1237 = or((_773 == 52), (_1234 == 66));
        if (_1237) {
          _1239 = float(_458);
          _1240 = float(_459);
          _1241 = float(_460);
          _1243 = dot(float3(_578, _579, _580), float3(_1204, _1205, _1206));
          _1244 = dot(float3(_578, _579, _580), float3(_1017, _1018, _1019));
          _1250 = cos(abs(asin(_1244) - asin(_1243)) * 0.5f);
          _1254 = _1204 - (_1243 * _578);
          _1255 = _1205 - (_1243 * _579);
          _1256 = _1206 - (_1243 * _580);
          _1260 = _1017 - (_1244 * _578);
          _1261 = _1018 - (_1244 * _579);
          _1262 = _1019 - (_1244 * _580);
          _1269 = rsqrt((dot(float3(_1260, _1261, _1262), float3(_1260, _1261, _1262)) * dot(float3(_1254, _1255, _1256), float3(_1254, _1255, _1256))) + 0.0001f) * dot(float3(_1254, _1255, _1256), float3(_1260, _1261, _1262));
          _1273 = sqrt(saturate((_1269 * 0.5f) + 0.5f));
          _1278 = _debugNormal.x;
          _1280 = _debugNormal.y;
          _1283 = _globalLightParams.y;
          _1288 = _variableRateShadingParams.z;
          _1290 = saturate(_1288 * _839);  // [sem: expr_sat]
          _1291 = _variableRateShadingParams.w;
          _1293 = saturate(_1291 * _839);  // [sem: expr_sat]
          _1294 = _838 * 0.4f;
          _1295 = log2(_1239);
          _1296 = log2(_1240);
          _1297 = log2(_1241);
          _1301 = _1244 + _1243;
          _1302 = _1301 - (_1278 * _778);
          _1303 = _1273 * 1.4142135f;
          _1304 = saturate(asfloat(_1283) * _839) * _1303;
          _1306 = (_1302 * _1302) * -0.5f;
          _1312 = exp2((_1306 / (_1304 * _1304)) * 1.442695f) / (_1304 * 2.5066283f);
          _1318 = 1.0f - sqrt(saturate((dot(float3(_1017, _1018, _1019), float3(_1204, _1205, _1206)) * 0.5f) + 0.5f));
          _1319 = _1318 * _1318;
          _1325 = (_1273 * 0.25f) * (((_1319 * _1319) * (_1318 * 0.9534794f)) + 0.046520565f);
          if (_773 == 66) {
            _1328 = (_1294 * _1294) * _1303;
            _1340 = (((exp2((_1306 / (_1328 * _1328)) * 1.442695f) / (_1328 * 2.5066283f)) + _1312) * _1325);
          } else {
            _1340 = (_1325 * _1312);
          }
          _1344 = _1301 - _778;
          _1353 = 1.0f / ((1.19f / _1250) + (_1250 * 0.36f));
          _1358 = ((_1353 * (0.6f - (_1269 * 0.8f))) + 1.0f) * _1273;
          _1364 = 1.0f - (sqrt(saturate(1.0f - (_1358 * _1358))) * _1250);
          _1365 = _1364 * _1364;
          _1369 = 0.9534794f - ((_1365 * _1365) * (_1364 * 0.9534794f));
          _1370 = _1353 * _1358;
          _1375 = (sqrt(1.0f - (_1370 * _1370)) * 0.5f) / _1250;
          _1387 = ((_1369 * _1369) * (exp2((((_1344 * _1344) * -0.5f) / (_1290 * _1290)) * 1.442695f) / (_1290 * 2.5066283f))) * exp2(-5.741926f - (_1269 * 5.265837f));
          _1391 = _1301 - (_1280 * _778);
          _1401 = 1.0f - (_1250 * 0.5f);
          _1402 = _1401 * _1401;
          _1406 = (_1402 * _1402) * (0.9534794f - (_1250 * 0.4767397f));
          _1408 = 0.9534794f - _1406;
          _1409 = 0.8f / _1250;
          _1425 = (((_1408 * _1408) * (_1406 + 0.046520565f)) * (exp2((((_1391 * _1391) * -0.5f) / (_1293 * _1293)) * 1.442695f) / (_1293 * 2.5066283f))) * exp2((_1269 * 24.525816f) + -24.208424f);
          _1432 = dot(float3(_835, _836, _837), float3(_1204, _1205, _1206));
          _1433 = saturate(_1432);  // [sem: _1432_sat]
          _1446 = -0.0f - _1433;
          _1457 = saturate((_1432 + 1.0f) * 0.25f);  // [sem: expr_sat]
          _1462 = max(0.001f, dot(float3(_1239, _1240, _1241), float3(0.3f, 0.59f, 0.11f)));
          _1463 = 1.0f - _875;
          _1479 = ((((1.0f - abs(_1432)) - _1457) * 0.33f) + _1457) * 0.039788734f;
          _1892 = (((exp2(log2(_1239 / _1462) * _1463) * _1479) * sqrt(_1239)) - min(0.0f, (((_1425 * exp2(log2(exp2(_1295)) * _1409)) + (_1387 * exp2(_1375 * _1295))) * _1446)));
          _1893 = (((exp2(log2(_1240 / _1462) * _1463) * _1479) * sqrt(_1240)) - min(0.0f, (((_1425 * exp2(log2(exp2(_1296)) * _1409)) + (_1387 * exp2(_1375 * _1296))) * _1446)));
          _1894 = (((exp2(log2(_1241 / _1462) * _1463) * _1479) * sqrt(_1241)) - min(0.0f, (((_1425 * exp2(log2(exp2(_1297)) * _1409)) + (_1387 * exp2(_1375 * _1297))) * _1446)));
          _1895 = (min(0.0f, (-0.0f - ((_1340 * _775) * _1433))) * -0.31830987f);
          _1896 = (min(0.0f, (-0.0f - ((_1340 * _776) * _1433))) * -0.31830987f);
          _1897 = (min(0.0f, (-0.0f - ((_1340 * _777) * _1433))) * -0.31830987f);
          _1898 = 0.0f;
        } else {
          if (or((_773 == 33), (_773 == 53))) {
            _1494 = float(_458);
            _1495 = float(_459);
            _1496 = float(_460);
            _1498 = _effectiveMetallicForVelvet;
            _1512 = max(dot(float3(_1494, _1495, _1496), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
            _1516 = sqrt(_1494) - _1512;
            _1517 = sqrt(_1495) - _1512;
            _1518 = sqrt(_1496) - _1512;
            _1525 = saturate(1.0f - (pow(_1230, 4.0f)));  // [sem: expr_sat]
            _1538 = (((_1517 * _628) + _1512) + ((_1517 * (_630 - _628)) * _1525)) * _629;
            _1541 = saturate(1.0f - saturate(_1233));  // [sem: expr_sat]
            _1542 = _1541 * _1541;
            _1544 = (_1542 * _1542) * _1541;
            _1547 = _1544 * saturate(_1538 * 50.0f);
            _1548 = 1.0f - _1544;
            _1549 = _1548 * _629;
            _1553 = (_1549 * (((_1516 * _628) + _1512) + (_1525 * (_1516 * (_630 - _628))))) + _1547;
            _1554 = (_1548 * _1538) + _1547;
            _1555 = (_1549 * (((_1518 * _628) + _1512) + ((_1518 * (_630 - _628)) * _1525))) + _1547;
            _1556 = min(_1232, 0.9999f);
            _1557 = _1556 * _1556;
            _1558 = 1.0f - _1557;
            _1570 = (((exp2(((-0.0f - _1557) / (_1558 * _840)) * 1.442695f) * 4.0f) / (_1558 * _1558)) + 1.0f) / ((_840 * 12.566371f) + 3.1415927f);
            _1574 = ((_1230 + _1228) - (_1230 * _1228)) * 4.0f;
            _1578 = (_1553 * _1570) / _1574;
            _1579 = (_1554 * _1570) / _1574;
            _1580 = (_1555 * _1570) / _1574;
            _1581 = 1.0f - _839;
            _1593 = (((_1232 * _840) - _1232) * _1232) + 1.0f;
            _1597 = (_840 / ((_1593 * _1593) * 3.1415927f)) * (0.5f / ((((_1230 * _1581) + _839) * _1226) + (_1230 * ((_1226 * _1581) + _839))));
            _1613 = saturate(_1228);  // [sem: _1228_sat]
            _1892 = 0.0f;
            _1893 = 0.0f;
            _1894 = 0.0f;
            _1895 = ((((max((_1597 * _1553), 0.0f) - _1578) * _628) + _1578) * _1613);
            _1896 = ((((max((_1597 * _1554), 0.0f) - _1579) * _628) + _1579) * _1613);
            _1897 = ((((max((_1597 * _1555), 0.0f) - _1580) * _628) + _1580) * _1613);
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
            float _rndx_velvet_mod = (((saturate(1.0f - _1498) + -1.0f) * _630) + 1.0f);
            if (DIFFUSE_BRDF_MODE >= 2.0f) {
              float _rndx_sNdotL2 = saturate(_1226);
              float _rndx_LdotV2 = dot(float3(_1204, _1205, _1206), float3(_1017, _1018, _1019));
              _1898 = (_rndx_sNdotL2 * EON_DiffuseScalar(_rndx_sNdotL2, _1230, _rndx_LdotV2, _838)) * _rndx_velvet_mod;
            } else if (DIFFUSE_BRDF_MODE >= 1.0f) {
              float _rndx_sNdotL2 = saturate(_1226);
              _1898 = (_rndx_sNdotL2 * HammonDiffuseScalar(_rndx_sNdotL2, _1230, _1232, _1233, _838)) * _rndx_velvet_mod;
            } else {
              _1898 = ((saturate(_1226) * 0.31830987f) * (((saturate(1.0f - _1498) + -1.0f) * _630) + 1.0f));
            }
            // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
          } else {
            if (!(_1226 <= 0.0f)) {
              _1621 = saturate(1.0f - _1233);  // [sem: expr_sat]
              _1622 = _1621 * _1621;
              _1624 = (_1622 * _1622) * _1621;
              _1627 = _1624 * saturate(_802 * 50.0f);
              _1628 = 1.0f - _1624;
              _1636 = saturate(_1228);  // [sem: _1228_sat]
              _1637 = 1.0f - _839;
              _1649 = (((_1232 * _840) - _1232) * _1232) + 1.0f;
              _1653 = (_840 / ((_1649 * _1649) * 3.1415927f)) * (0.5f / ((((_1230 * _1637) + _839) * _1228) + (((_1228 * _1637) + _839) * _1230)));
              _1664 = (max((((_1628 * _801) + _1627) * _1653), 0.0f) * _1636);
              _1665 = (max((((_1628 * _802) + _1627) * _1653), 0.0f) * _1636);
              _1666 = (max((((_1628 * _803) + _1627) * _1653), 0.0f) * _1636);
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
                float _rndx_sNdotL = saturate(_1226);
                float _rndx_LdotV = dot(float3(_1204, _1205, _1206), float3(_1017, _1018, _1019));
                _1667 = _rndx_sNdotL * EON_DiffuseScalar(_rndx_sNdotL, _1230, _rndx_LdotV, _838);
              } else if (DIFFUSE_BRDF_MODE >= 1.0f) {
                float _rndx_sNdotL = saturate(_1226);
                _1667 = _rndx_sNdotL * HammonDiffuseScalar(_rndx_sNdotL, _1230, _1232, _1233, _838);
              } else {
                _1667 = (_1226 * 0.31830987f);
              }
              // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
            } else {
              _1664 = 0.0f;
              _1665 = 0.0f;
              _1666 = 0.0f;
              _1667 = 0.0f;
            }
            if (_510) {
              if (!(_773 == 65)) {
                _1675 = saturate(1.0f - _1233);  // [sem: expr_sat]
                _1676 = _1675 * _1675;
                _1678 = (_1676 * _1676) * _1675;
                _1681 = _1678 * saturate(_802 * 50.0f);
                _1682 = 1.0f - _1678;
                _1690 = 1.0f - _843;
                _1702 = (((_1232 * _844) - _1232) * _1232) + 1.0f;
                _1706 = (_844 / ((_1702 * _1702) * 3.1415927f)) * (0.5f / ((((_1230 * _1690) + _843) * _1228) + (((_1228 * _1690) + _843) * _1230)));
                _1713 = saturate(_1228) * 0.39990234f;
                _1892 = 0.0f;
                _1893 = 0.0f;
                _1894 = 0.0f;
                _1895 = ((max((((_1682 * _801) + _1681) * _1706), 0.0f) * _1713) + (_1664 * 0.60009766f));
                _1896 = ((max((((_1682 * _802) + _1681) * _1706), 0.0f) * _1713) + (_1665 * 0.60009766f));
                _1897 = ((max((((_1682 * _803) + _1681) * _1706), 0.0f) * _1713) + (_1666 * 0.60009766f));
                _1898 = _1667;
              } else {
                _1892 = 0.0f;
                _1893 = 0.0f;
                _1894 = 0.0f;
                _1895 = _1664;
                _1896 = _1665;
                _1897 = _1666;
                _1898 = _1667;
              }
            } else {
              if (or((_773 == 37), (_773 == 54))) {
                _1725 = -0.0f - _1025;
                _1726 = -0.0f - _1026;
                _1727 = -0.0f - _1027;
                _1729 = dot(float3(_1725, _1726, _1727), float3(_835, _836, _837)) * 2.0f;
                _1733 = _1725 - (_1729 * _835);
                _1734 = _1726 - (_1729 * _836);
                _1735 = _1727 - (_1729 * _837);
                _1740 = max(1e-09f, dot(float3(_910, _911, _912), float3(_1733, _1734, _1735)));
                _1744 = ((_1733 * _1029) / _1740) - _1014;
                _1745 = ((_1734 * _1029) / _1740) - _1015;
                _1746 = ((_1735 * _1029) / _1740) - _1016;
                if (_1063) {
                  _1749 = max(0.0f, (-200.0f - _862));
                  _1753 = min(max(dot(float3(_899, _900, _901), float3(_1744, _1745, _1746)), (-0.0f - _1749)), _1749);
                  _1826 = 1.0f;
                  _1827 = ((_1753 * _899) + _1014);
                  _1828 = ((_1753 * _900) + _1015);
                  _1829 = ((_1753 * _901) + _1016);
                } else {
                  if (_862 < -100.0f) {
                    _1768 = sqrt(((_1745 * _1745) + (_1744 * _1744)) + (_1746 * _1746));
                    _1772 = min(_1010, _1768);
                    _1826 = _1032;
                    _1827 = ((_1772 * (_1744 / _1768)) + _1014);
                    _1828 = ((_1772 * (_1745 / _1768)) + _1015);
                    _1829 = ((_1772 * (_1746 / _1768)) + _1016);
                  } else {
                    if (_862 < -0.0f) {
                      _1782 = abs(_862);
                      _1786 = min(max(dot(float3(_924, _925, _926), float3(_1744, _1745, _1746)), (-0.0f - _1010)), _1010);
                      _1796 = min(max(dot(float3(_899, _900, _901), float3(_1744, _1745, _1746)), (-0.0f - _1782)), _1782);
                      _1826 = _1032;
                      _1827 = (((_1786 * _924) + _1014) + (_1796 * _899));
                      _1828 = (((_1786 * _925) + _1015) + (_1796 * _900));
                      _1829 = (((_1786 * _926) + _1016) + (_1796 * _901));
                    } else {
                      _1804 = dot(float3(_1014, _1015, _1016), float3(_1733, _1734, _1735));
                      _1808 = (_1804 * _1733) - _1014;
                      _1809 = (_1804 * _1734) - _1015;
                      _1810 = (_1804 * _1735) - _1016;
                      _1818 = saturate(_1010 / sqrt(((_1808 * _1808) + (_1809 * _1809)) + (_1810 * _1810)));  // [sem: expr_sat]
                      _1826 = 1.0f;
                      _1827 = ((_1818 * _1808) + _1014);
                      _1828 = ((_1818 * _1809) + _1015);
                      _1829 = ((_1818 * _1810) + _1016);
                    }
                  }
                }
                _1831 = rsqrt(dot(float3(_1827, _1828, _1829), float3(_1827, _1828, _1829)));  // [sem: invLength]
                _1832 = _1831 * _1827;
                _1833 = _1831 * _1828;
                _1834 = _1831 * _1829;
                _1835 = _1832 - _1025;
                _1836 = _1833 - _1026;
                _1837 = _1834 - _1027;
                _1839 = rsqrt(dot(float3(_1835, _1836, _1837), float3(_1835, _1836, _1837)));  // [sem: invLength]
                _1844 = dot(float3(_835, _836, _837), float3(_1832, _1833, _1834)) * _1826;
                _1846 = saturate(dot(float3(_835, _836, _837), float3(_1725, _1726, _1727)));  // [sem: expr_sat]
                _1848 = saturate(dot(float3(_835, _836, _837), float3((_1835 * _1839), (_1836 * _1839), (_1837 * _1839))));
                _1849 = saturate(_1844);  // [sem: _1844_sat]
                _1863 = 1.0f - ((_1848 * _1848) * 0.9f);
                _1866 = (0.03183099f / (_1863 * _1863)) * (0.5f / ((((_1846 * 0.9f) + 0.1f) * _1844) + (((_1844 * 0.9f) + 0.1f) * _1846)));
                _1892 = 0.0f;
                _1893 = 0.0f;
                _1894 = 0.0f;
                _1895 = (((float(half(max((_1866 * float(_458)), 0.0f) * _1849)) - _1664) * 0.875f) + _1664);
                _1896 = (((float(half(max((_1866 * float(_459)), 0.0f) * _1849)) - _1665) * 0.875f) + _1665);
                _1897 = (((float(half(max((_1866 * float(_460)), 0.0f) * _1849)) - _1666) * 0.875f) + _1666);
                _1898 = _1667;
              } else {
                _1892 = 0.0f;
                _1893 = 0.0f;
                _1894 = 0.0f;
                _1895 = _1664;
                _1896 = _1665;
                _1897 = _1666;
                _1898 = _1667;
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
        if (DIFFRACTION > 0.0f && float(_774) > 0.0f) {
          float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
              _1232, _1230, _838,
              float2(_102, _103), (_nearFarProj.x / _96),
              float3(_1221, _1222, _1223),
              float3(_835, _836, _837),
              float3(_801, _802, _803));
          float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * float(_774));
          _1895 *= _rndx_dMod.x;
          _1896 *= _rndx_dMod.y;
          _1897 *= _rndx_dMod.z;
        }
        // RenoDX: <<< [Patch: MaterialDiffraction]
        // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
        // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
        //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
        //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
        //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
        if (SMOOTH_TERMINATOR > 0.0f) {
          float _rndx_st = CallistoSmoothTerminator(_1226, _1233, _1232, SMOOTH_TERMINATOR, 0.5f);
          _1898 *= _rndx_st;
          _1895 *= _rndx_st;
          _1896 *= _rndx_st;
          _1897 *= _rndx_st;
        }
        // RenoDX: <<< [Patch: MaterialSmoothTerminator]
        _1900 = saturate((_1004 * _1004) * (1.0f / _997)) * (_875 * asfloat(_846.y));  // [sem: expr_sat]
        _1901 = _1900 * _973;
        _1902 = _1900 * _974;
        _1903 = _1900 * _975;
        if (_1237) {
          _1914 = ((half)(_541 * 2.0h)) + -1.0h;
          _1915 = ((half)(_542 * 2.0h)) + -1.0h;
          _1916 = ((half)(_543 * 2.0h)) + -1.0h;
          _1918 = rsqrt((half)(dot(half3(_1914, _1915, _1916), half3(_1914, _1915, _1916))));  // [sem: invLength]
          _1926 = 0.0h;
          _1927 = float(_1918 * _1914);
          _1928 = float(_1918 * _1915);
          _1929 = float(_1918 * _1916);
        } else {
          _1926 = _774;
          _1927 = 0.0f;
          _1928 = 1.0f;
          _1929 = 0.0f;
        }
        _1930 = float(_334);
        _1931 = (_1234 == 64);
        if ((((int)(uint)(_1931)) & (((int)(uint)(_352)) ^ 1)) == 0) {
          _1949 = saturate(exp2((_1930 * _1930) * (_97 * -0.00577078f)));  // [sem: expr_sat]
        } else {
          _1939 = _cavityParams.z;
          _1949 = select((_1939 > 0.0f), select(_352, 0.0f, _545), 1.0f);  // [sem: expr_sat]
        }
        _1950 = _cavityParams.x;
        _1952 = select((_1950 == 0.0f), 1.0f, _1949);
        _1953 = float(_1926);
        _1954 = float(_458);
        _1955 = float(_459);
        _1956 = float(_460);
        _1957 = saturate(_1020);  // [sem: _1020_sat]
        _1962 = 0.7f / min(max(max(max(_1954, _1955), _1956), 0.01f), 0.7f);
        _1972 = (((_1962 * _1954) + -0.04f) * _1953) + 0.04f;
        _1973 = (((_1962 * _1955) + -0.04f) * _1953) + 0.04f;
        _1974 = (((_1962 * _1956) + -0.04f) * _1953) + 0.04f;
        if (_1931) {
          _1980 = (_1972 * _1952);
          _1981 = (_1973 * _1952);
          _1982 = (_1974 * _1952);
        } else {
          _1980 = _1972;
          _1981 = _1973;
          _1982 = _1974;
        }
        _1984 = _1954 * 0.875f;
        _1985 = _1955 * 0.875f;
        _1986 = _1956 * 0.875f;
        bool __defer_1979_2097 = false;
        if (!(_773 == 37)) {
          _1988 = (_773 == 54);
          _1989 = select(_1988, _1984, _1980);
          _1990 = select(_1988, _1985, _1981);
          _1991 = select(_1988, _1986, _1982);
          if (_1237) {
            _2003 = __3__36__0__0__g_hairBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, (1.0f - saturate(abs(dot(float3(_1927, _1928, _1929), float3(_1011, _1012, _1013)))))), (1.0f - max(0.75f, (_838 * 2.0f)))), 0.0f);
            _2009 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1957), (1.0f - _838)), 0.0f);
            _2019 = (lerp(_2003.y, _2009.y, _772)) + ((lerp(_2003.x, _2009.x, _772)) * 0.01f);  // [sem: blended]
            _2186 = _2019;
            _2187 = _2019;
            _2188 = _2019;
          } else {
            if ((uint)((int)(_773) + (int)(-97)) < (uint)2) {
              if (!(abs(_396) > 0.99f)) {
                _2027 = -0.0f - _397;
                _2029 = rsqrt(dot(float3(_2027, 0.0f, _395), float3(_2027, 0.0f, _395)));  // [sem: invLength]
                _2033 = (_2029 * _2027);
                _2034 = (_2029 * _395);
              } else {
                _2033 = 1.0f;
                _2034 = 0.0f;
              }
              _2036 = -0.0f - (_396 * _2034);
              _2039 = (_2034 * _395) - (_2033 * _397);
              _2040 = _2033 * _396;
              _2042 = rsqrt(dot(float3(_2036, _2039, _2040), float3(_2036, _2039, _2040)));  // [sem: invLength]
              _2047 = _viewPos.x;
              _2048 = _viewPos.y;
              _2049 = _viewPos.z;
              _2050 = _2047 + _144;
              _2051 = _2048 + _145;
              _2052 = _2049 + _146;
              _2057 = __3__36__0__0__g_blueNoise.SampleLevel(__0__4__0__0__g_staticBilinearWrap, float2(dot(float3(_2033, 0.0f, _2034), float3(_2050, _2051, _2052)), dot(float3((_2042 * _2036), (_2039 * _2042), (_2042 * _2040)), float3(_2050, _2051, _2052))), 0.0f);
              _2061 = _2057.x + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
              _2062 = _2057.y + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
              _2063 = _2057.z + -0.5f;  // [sem: _3__36__0__0__g_blueNoise_sampleLod_derived]
              _2065 = rsqrt(dot(float3(_2061, _2062, _2063), float3(_2061, _2062, _2063)));  // [sem: invLength]
              _2069 = (_2061 * _2065) + _835;
              _2070 = (_2062 * _2065) + _836;
              _2071 = (_2063 * _2065) + _837;
              _2073 = rsqrt(dot(float3(_2069, _2070, _2071), float3(_2069, _2070, _2071)));  // [sem: invLength]
              _2086 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1957), (1.0f - _838)), 0.0f);
              _2093 = _2086.y + (exp2(log2(saturate(dot(float3(_1017, _1018, _1019), float3((_2069 * _2073), (_2070 * _2073), (_2071 * _2073))))) * 32.0f) * 2.5f);
              _2186 = (_2093 + (_2086.x * _1989));
              _2187 = (_2093 + (_2086.x * _1990));
              _2188 = (_2093 + (_2086.x * _1991));
            } else {
              _2098 = _1989;
              _2099 = _1990;
              _2100 = _1991;
              __defer_1979_2097 = true;
            }
          }
        } else {
          _2098 = _1984;
          _2099 = _1985;
          _2100 = _1986;
          __defer_1979_2097 = true;
        }
        if (__defer_1979_2097) {
          bool __defer_2097_2168 = false;
          if (_1931) {
            if (_773 == 65) {
              _2169 = _2098;
              _2170 = _2099;
              _2171 = _2100;
              __defer_2097_2168 = true;
            } else {
              _2106 = min(0.99f, _1957);
              _2111 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2106, saturate(1.0f - (_838 * 1.33f))), 0.0f);
              _2116 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2106, saturate(1.0f - (_838 * 0.47998047f))), 0.0f);
              _2120 = (_2116.x + _2111.x) * 0.5f;
              _2122 = (_2116.y + _2111.y) * 0.5f;
              _2186 = ((_2120 * _2098) + _2122);
              _2187 = ((_2120 * _2099) + _2122);
              _2188 = ((_2120 * _2100) + _2122);
            }
          } else {
            if (or((_773 == 33), (_773 == 53))) {
              _2139 = max(dot(float3(_1954, _1955, _1956), float3(0.212671f, 0.71516f, 0.072169f)), 0.04f);
              _2143 = sqrt(_1954) - _2139;
              _2144 = sqrt(_1955) - _2139;
              _2145 = sqrt(_1956) - _2139;
              _2152 = saturate(1.0f - (pow(_1957, 4.0f)));  // [sem: expr_sat]
              _2169 = ((((_2143 * _628) + _2139) + (_2152 * (_2143 * (_630 - _628)))) * _629);
              _2170 = ((((_2144 * _628) + _2139) + ((_2144 * (_630 - _628)) * _2152)) * _629);
              _2171 = ((((_2145 * _628) + _2139) + ((_2145 * (_630 - _628)) * _2152)) * _629);
            } else {
              _2169 = _2098;
              _2170 = _2099;
              _2171 = _2100;
            }
            __defer_2097_2168 = true;
          }
          if (__defer_2097_2168) {
            _2176 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, _1957), (1.0f - _838)), 0.0f);
            _2186 = ((_2176.x * _2169) + _2176.y);
            _2187 = ((_2176.x * _2170) + _2176.y);
            _2188 = ((_2176.x * _2171) + _2176.y);
          }
        }
        _2189 = max(0.01f, _2186);
        _2190 = max(0.01f, _2187);
        _2191 = max(0.01f, _2188);
        _2192 = (_1895 * _1901) / _2189;
        _2193 = (_1896 * _1902) / _2190;
        _2194 = (_1897 * _1903) / _2191;
        _2195 = dot(float3(_2192, _2193, _2194), float3(0.212671f, 0.71516f, 0.072169f));
        _2197 = _exposure3.w;
        _2201 = min((_2197 * 8192.0f), _2195) / max(1e-06f, _2195);
        _2202 = _2201 * _2192;
        _2203 = _2201 * _2193;
        _2204 = _2201 * _2194;
        _2206 = _glareManyLightsSpecularSize.x;
        _2207 = _glareManyLightsSpecularSize.y;
        _2208 = (float)((uint)((uint)(_2206)));
        _2209 = (float)((uint)((uint)(_2207)));
        _2214 = (int)(floor(_2208 * _102));
        _2215 = (int)(floor(_2209 * _103));
        [branch]
        if (and((_2214 != ((int)(floor(((_98 + -0.5f) * _36) * _2208)))), (_2215 != ((int)(floor(((_99 + -0.5f) * _37) * _2209)))))) {
          _2233 = select(or(_510, ((uint)(_773 & 24) > (uint)23)), 1.0f, _1952);
          _2246 = exp2(log2((_2189 * _2233) * _2202) * 1.5f);
          _2247 = exp2(log2((_2190 * _2233) * _2203) * 1.5f);
          _2248 = exp2(log2((_2191 * _2233) * _2204) * 1.5f);
          _2251 = _exposure0.y;
          _2253 = min(_2251, 20.0f) * dot(float3(_2246, _2247, _2248), float3(0.212671f, 0.71516f, 0.072169f));
          _2255 = _glareManyLightsSpecularAccumulation.w;
          _2257 = _glareManyLightsSpecularAccumulation.z;
          if (_2255 > 0.0f) {
            _2261 = saturate((_2253 - _2257) / _2255);  // [sem: expr_sat]
            _2270 = ((_2261 * _2261) * (3.0f - (_2261 * 2.0f)));
          } else {
            _2270 = select((_2253 >= _2257), 1.0f, 0.0f);
          }
          _2271 = _glareManyLightsSpecularAccumulation.y;
          _2272 = _2270 * _2271;
          _2279 = select(_510, 0.0f, 0.2f);
          _2280 = min(60000.0f, (_2272 * _2246)) * _2279;
          _2281 = min(60000.0f, (_2272 * _2247)) * _2279;
          _2282 = min(60000.0f, (_2272 * _2248)) * _2279;
          if (!_510) {
            _2284 = _glareManyLightsSpecularAccumulation.x;
            _2288 = saturate(_2284 * 3.0f);  // [sem: expr_sat]
          } else {
            _2288 = 1.0f;  // [sem: expr_sat]
          }
          bool __defer_2287_2321 = false;
          if ((_85 & 128) == 0) {
            if ((uint)_93 > (uint)50) {
              if (or((_93 == 98), or(((_85 & 125) == 105), ((uint)_93 < (uint)68)))) {
                __defer_2287_2321 = true;
              } else {
                _2336 = 1.0f;  // [sem: expr_sat]
              }
            } else {
              if (_463) {
                if ((uint)_93 < (uint)20) {
                  if (!(_464 == 14)) {
                    __defer_2287_2321 = true;
                  } else {
                    _2336 = 1.0f;  // [sem: expr_sat]
                  }
                } else {
                  if ((_85 & 125) == 105) {
                    __defer_2287_2321 = true;
                  } else {
                    _2336 = 1.0f;  // [sem: expr_sat]
                  }
                }
              } else {
                _2336 = 1.0f;  // [sem: expr_sat]
              }
            }
          } else {
            __defer_2287_2321 = true;
          }
          if (__defer_2287_2321) {
            _2323 = __3__36__0__0__g_velocity.Load(int3(_67, _69, 0));  // [sem: _3__36__0__0__g_velocity_load]
            _2326 = _2323.x * _2208;
            _2327 = _2323.y * _2209;
            _2336 = saturate(1.0f - (sqrt((_2326 * _2326) + (_2327 * _2327)) * 2.0f));  // [sem: expr_sat]
          }
          if (!(abs(_97 - (_95 / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthStencilPrev.Load(int3(_67, _69, 0)))).x) & 16777215)))) * 5.960465e-08f)))) > max(0.125f, (_97 * 0.05f)))) {
            _2340 = __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_2214, _2215)].x;
            _2341 = __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_2214, _2215)].y;
            _2342 = __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_2214, _2215)].z;
            _2347 = (_2340 * _2336);
            _2348 = (_2341 * _2336);
            _2349 = (_2342 * _2336);
          } else {
            _2347 = 0.0f;
            _2348 = 0.0f;
            _2349 = 0.0f;
          }
          _2356 = ((_2280 - _2347) * _2288) + _2347;
          _2357 = ((_2281 - _2348) * _2288) + _2348;
          _2358 = ((_2282 - _2349) * _2288) + _2349;
          _2371 = exp2(floor(log2(max(_2356, 1e-06f))) + -6.0f);
          _2372 = exp2(floor(log2(max(_2357, 1e-06f))) + -6.0f);
          _2373 = exp2(floor(log2(max(_2358, 1e-06f))) + -5.0f);
          _2401 = (_2288 >= 1.0f);
          __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_2214, _2215)] = float3(select(_2401, _2280, min((floor((_2356 / _2371) + (((float)((uint)((uint)(((int)((uint)((uint)(_299)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f)) * _2371), 60000.0f)), select(_2401, _2281, min((floor((_2357 / _2372) + (((float)((uint)((uint)(((int)((uint)((uint)(_299)) * (uint)(-1964877855))) & 16777215)))) * 5.9604645e-08f)) * _2372), 60000.0f)), select(_2401, _2282, min((floor((_2358 / _2373) + (((float)((uint)((uint)(((int)((uint)((uint)(_299)) * (uint)(-856141137))) & 16777215)))) * 5.9604645e-08f)) * _2373), 60000.0f)));
        }
        _2408 = _exposure4.x;
        _2418 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - _2202))));
        _2419 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - _2203))));
        _2420 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - _2204))));
        _2436 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - ((_1901 * (_1898 + _1892)) * _2408)))));
        _2437 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - ((_1902 * (_1898 + _1893)) * _2408)))));
        _2438 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - ((_1903 * (_1898 + _1894)) * _2408)))));
        _2439 = dot(float3(_2436, _2437, _2438), float3(0.212671f, 0.71516f, 0.072169f));
        __3__38__0__1__g_sceneDiffuseUAV[int2(_67, _69)] = float4(_2436, _2437, _2438, 0.0f);
        [branch]
        if (or(or(or((_2418 > 0.0f), (_2419 > 0.0f)), (_2420 > 0.0f)), (_2439 > 0.0f))) {
          __3__38__0__1__g_specularResultUAV[int2(_67, _69)] = float4(_2418, _2419, _2420, _2439);
        }
      }
    }
  }
}
