Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b15, space35) {
  float4 _time : packoffset(c000.x);
  float4 _timeNoScale : packoffset(c001.x);
  uint4 _frameNumber : packoffset(c002.x);
  float4 _screenSizeAndInvSize : packoffset(c003.x);
  float4 _bufferSizeAndInvSize : packoffset(c004.x);
  float4 _hiZUVScaleAndInvScale : packoffset(c005.x);
  float4 _resolutionScale : packoffset(c006.x);
  float4 _temporalReprojectionParams : packoffset(c007.x);
  float4 _viewPos : packoffset(c008.x);
  float4 _viewDir : packoffset(c009.x);
  column_major float4x4 _viewProj : packoffset(c010.x);
  column_major float4x4 _viewProjNoJitter : packoffset(c014.x);
  column_major float4x4 _viewProjRelative : packoffset(c018.x);
  column_major float4x4 _viewProjRelativeNoJitter : packoffset(c022.x);
  column_major float4x4 _invViewProj : packoffset(c026.x);
  column_major float4x4 _invViewProjRelative : packoffset(c030.x);
  column_major float4x4 _invViewProjRelativeNoJitter : packoffset(c034.x);
  column_major float4x4 _viewProjRelativeOrtho : packoffset(c038.x);
  float4 _sunDirection : packoffset(c042.x);
  float4 _moonDirection : packoffset(c043.x);
  float4 _moonRight : packoffset(c044.x);
  float4 _moonUp : packoffset(c045.x);
  float4 _ssaoRandomDirection[16] : packoffset(c046.x);
  column_major float4x4 _view : packoffset(c062.x);
  column_major float4x4 _viewRelative : packoffset(c066.x);
  column_major float4x4 _viewRelativePrev : packoffset(c070.x);
  column_major float4x4 _proj : packoffset(c074.x);
  column_major float4x4 _projNoJitter : packoffset(c078.x);
  float4 _viewPosPrev : packoffset(c082.x);
  column_major float4x4 _viewProjNoJitterPrev : packoffset(c083.x);
  column_major float4x4 _viewProjRelativePrev : packoffset(c087.x);
  column_major float4x4 _viewProjRelativeNoJitterPrev : packoffset(c091.x);
  column_major float4x4 _invViewProjPrev : packoffset(c095.x);
  column_major float4x4 _invViewProjRelativePrev : packoffset(c099.x);
  column_major float4x4 _projToPrevProj : packoffset(c103.x);
  column_major float4x4 _projToPrevProjNoTranslation : packoffset(c107.x);
  column_major float4x4 _viewProjectionTexScale : packoffset(c111.x);
  float4 _temporalAAJitter : packoffset(c115.x);
  float4 _temporalAAJitterParams : packoffset(c116.x);
  float4 _frustumPlanes[6] : packoffset(c117.x);
  float4 _frustumPlanesPrev[6] : packoffset(c123.x);
  float4 _frustumCornerDirs[4] : packoffset(c129.x);
  float4 _screenPercentage : packoffset(c133.x);
  float4 _nearFarProj : packoffset(c134.x);
  float4 _renderingOriginPos : packoffset(c135.x);
  float4 _renderingOriginPosPrev : packoffset(c136.x);
  float4 _lodMaskRenderRate : packoffset(c137.x);
  float4 _terrainNormalParams : packoffset(c138.x);
  int4 _hiZMapInfo : packoffset(c139.x);
  int4 _hiZMapInfoCurrent : packoffset(c140.x);
  float4 _treeParams : packoffset(c141.x);
  uint4 _clusterSize : packoffset(c142.x);
  uint4 _globalLightParams : packoffset(c143.x);
  float4 _bevelParams : packoffset(c144.x);
  float4 _variableRateShadingParams : packoffset(c145.x);
  float4 _cavityParams : packoffset(c146.x);
  float4 _customRenderPassSizeInvSize : packoffset(c147.x);
  uint4 _impostorParams : packoffset(c148.x);
  float4 _clusterDecalSizeAndInvSize : packoffset(c149.x);
  uint4 _globalWindParams : packoffset(c150.x);
  float4 _windFluidVolumeParams : packoffset(c151.x);
  float4 _windFluidTextureParams : packoffset(c152.x);
  float4 _raytracingAccelerationStructureOrigin : packoffset(c153.x);
  float4 _debugBaseColor : packoffset(c154.x);
  float4 _debugNormal : packoffset(c155.x);
  float4 _debugMaterial : packoffset(c156.x);
  float4 _debugMultiplier : packoffset(c157.x);
  uint2 _debugBaseColor16 : packoffset(c158.x);
  uint2 _debugNormal16 : packoffset(c158.z);
  uint2 _debugMaterial16 : packoffset(c159.x);
  uint2 _debugMultiplier16 : packoffset(c159.z);
  float4 _debugCursorWorldPos : packoffset(c160.x);
  uint4 _debugRenderToggle01 : packoffset(c161.x);
  uint4 _debugTreeShapeVariation : packoffset(c162.x);
  float4 _positionBasedDynamicsParameter : packoffset(c163.x);
  float _effectiveMetallicForVelvet : packoffset(c164.x);
  float _debugCharacterSnowRate : packoffset(c164.y);
  uint _systemRandomSeed : packoffset(c164.z);
  uint _skinnedMeshDebugFlag : packoffset(c164.w);
  float4 _viewPosShifted : packoffset(c165.x);
  float4 _viewPosShiftedPrev : packoffset(c166.x);
  float4 _viewTileRelativePos : packoffset(c167.x);
  float4 _viewTileRelativePosPrev : packoffset(c168.x);
  int2 _viewTileIndex : packoffset(c169.x);
  int2 _viewTileIndexPrev : packoffset(c169.z);
  float4 _worldVolume : packoffset(c170.x);
  float3 _diffViewPosAccurate : packoffset(c171.x);
  uint _isPhotosensitiveMode_isAllolwBlood : packoffset(c171.w);
  float _earthRadius : packoffset(c172.x);
  float _scaleInTransition : packoffset(c172.y);
  uint _sceneVisibilityLayerMask : packoffset(c172.z);
  float _sceneConstantDummy : packoffset(c172.w);
};

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Reuses this shader's native SceneConstantBuffer time field, imports the shared tonemap declarations consumed by the fused final grading path, and begins suppressing the duplicate native exposure declaration.
#define RENODX_TONEMAP_EXTERNAL_SCENE_CONSTANT_BUFFER 1
#define RENODX_TONEMAP_SCENE_TIME_W _time.w
#include "../tonemap.hlsli"
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b30, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of the native ExposureConstantBuffer so any intervening unrelated native declarations remain live.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Begins suppressing native GlobalPushConstants because tonemap.hlsli provides the ABI-compatible live declaration consumed by the fused final grading path.
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
cbuffer __3__1__0__0__GlobalPushConstants : register(b0, space1) {
  float4 _postProcessParams : packoffset(c000.x);
  float4 _postProcessParams1 : packoffset(c001.x);
  float4 _toneMapParams0 : packoffset(c002.x);
  float4 _toneMapParams1 : packoffset(c003.x);
  float4 _colorGradingParams : packoffset(c004.x);
  float4 _colorCorrectionParams : packoffset(c005.x);
  float4 _localToneMappingParams : packoffset(c006.x);
  float4 _etcParams : packoffset(c007.x);
  float4 _userImageAdjust : packoffset(c008.x);
  float4 _slopeParams : packoffset(c009.x);
  float4 _offsetParams : packoffset(c010.x);
  float4 _powerParams : packoffset(c011.x);
  int _nightToneParm : packoffset(c012.x);
  int3 _padding : packoffset(c012.y);
};
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of native GlobalPushConstants so the following unrelated native declarations remain live.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Begins suppressing the native ColorBlindConstantBuffer because tonemap.hlsli provides the ABI-compatible live declaration used by the fused final grading path.
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b45, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of the native ColorBlindConstantBuffer so all following native declarations compile normally.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointBlackBorder : register(s11, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  float _17;
  float _83;
  float _84;
  float _101;
  float _102;
  float _103;
  float _104;
  float _105;
  float _106;
  float _126;
  float _127;
  float _171;
  float _172;
  float _173;
  float _376;
  float _412;
  float _423;
  float _786;
  float _822;
  float _833;
  float _1159;
  float _1195;
  float _1206;
  float _1532;
  float _1568;
  float _1579;
  float _1905;
  float _1941;
  float _1952;
  float _2145;
  float _2146;
  float _2147;
  float _2183;
  float _2184;
  float _2185;
  float _2287;
  float _21;
  float _22;
  float _23;
  float _26;
  float _27;
  float _28;
  float _29;
  float _30;
  float _44;
  float _62;
  float _63;
  float4 _87;
  float4 _95;
  float _108;
  float _129;
  float _136;
  float _137;
  float _138;
  float _142;
  float _147;
  float _151;
  float _156;
  float _160;
  float _166;
  float _177;
  float _178;
  uint _181;
  uint _182;
  float _184;
  float _186;
  float _187;
  float _206;
  float _207;
  float _208;
  float _210;
  float _211;
  float _212;
  float _214;
  float _215;
  float _216;
  float _217;
  float _219;
  float _221;
  float _235;
  float _236;
  float _237;
  float _238;
  float _239;
  float _246;
  float _249;
  float _250;
  float _253;
  float _256;
  float _259;
  float _262;
  float _265;
  float _268;
  float _269;
  float _273;
  float _274;
  float _275;
  float _284;
  float _300;
  float _301;
  float _302;
  float _316;
  float _317;
  float _318;
  float _321;
  float _324;
  float _327;
  float _331;
  float _336;
  float _349;
  float _350;
  float _351;
  float _352;
  float _356;
  float _367;
  float _377;
  float _378;
  float _379;
  float _380;
  float _387;
  float _390;
  float _392;
  bool _395;
  bool _396;
  bool _397;
  bool _398;
  float _407;
  float _414;
  float _427;
  float _431;
  float _437;
  float _450;
  float _451;
  float _452;
  float _453;
  float _454;
  float _455;
  float _457;
  float _459;
  float _461;
  float _498;
  float _499;
  float _500;
  float _516;
  float _517;
  float _518;
  float _540;
  float _541;
  float _542;
  float _558;
  float _559;
  float _560;
  float _573;
  float _574;
  float _575;
  float _578;
  float _584;
  float _586;
  float4 _594;
  float4 _599;
  float4 _604;
  float4 _609;
  float _646;
  float _647;
  float _648;
  float _649;
  float _656;
  float _659;
  float _660;
  float _663;
  float _666;
  float _669;
  float _672;
  float _675;
  float _678;
  float _679;
  float _683;
  float _684;
  float _685;
  float _694;
  float _710;
  float _711;
  float _712;
  float _726;
  float _727;
  float _728;
  float _731;
  float _734;
  float _737;
  float _741;
  float _746;
  float _759;
  float _760;
  float _761;
  float _762;
  float _766;
  float _777;
  float _787;
  float _788;
  float _789;
  float _790;
  float _797;
  float _800;
  float _802;
  bool _805;
  bool _806;
  bool _807;
  bool _808;
  float _817;
  float _824;
  float _837;
  float _841;
  float _847;
  float _860;
  float _861;
  float _862;
  float _863;
  float _864;
  float _865;
  float _867;
  float _869;
  float _871;
  float _908;
  float _909;
  float _910;
  float _926;
  float _927;
  float _928;
  float _950;
  float _951;
  float _952;
  float _968;
  float _969;
  float _970;
  float _984;
  float _1019;
  float _1020;
  float _1021;
  float _1022;
  float _1029;
  float _1032;
  float _1033;
  float _1036;
  float _1039;
  float _1042;
  float _1045;
  float _1048;
  float _1051;
  float _1052;
  float _1056;
  float _1057;
  float _1058;
  float _1067;
  float _1083;
  float _1084;
  float _1085;
  float _1099;
  float _1100;
  float _1101;
  float _1104;
  float _1107;
  float _1110;
  float _1114;
  float _1119;
  float _1132;
  float _1133;
  float _1134;
  float _1135;
  float _1139;
  float _1150;
  float _1160;
  float _1161;
  float _1162;
  float _1163;
  float _1170;
  float _1173;
  float _1175;
  bool _1178;
  bool _1179;
  bool _1180;
  bool _1181;
  float _1190;
  float _1197;
  float _1210;
  float _1214;
  float _1220;
  float _1233;
  float _1234;
  float _1235;
  float _1236;
  float _1237;
  float _1238;
  float _1240;
  float _1242;
  float _1244;
  float _1281;
  float _1282;
  float _1283;
  float _1299;
  float _1300;
  float _1301;
  float _1323;
  float _1324;
  float _1325;
  float _1341;
  float _1342;
  float _1343;
  float _1357;
  float _1392;
  float _1393;
  float _1394;
  float _1395;
  float _1402;
  float _1405;
  float _1406;
  float _1409;
  float _1412;
  float _1415;
  float _1418;
  float _1421;
  float _1424;
  float _1425;
  float _1429;
  float _1430;
  float _1431;
  float _1440;
  float _1456;
  float _1457;
  float _1458;
  float _1472;
  float _1473;
  float _1474;
  float _1477;
  float _1480;
  float _1483;
  float _1487;
  float _1492;
  float _1505;
  float _1506;
  float _1507;
  float _1508;
  float _1512;
  float _1523;
  float _1533;
  float _1534;
  float _1535;
  float _1536;
  float _1543;
  float _1546;
  float _1548;
  bool _1551;
  bool _1552;
  bool _1553;
  bool _1554;
  float _1563;
  float _1570;
  float _1583;
  float _1587;
  float _1593;
  float _1606;
  float _1607;
  float _1608;
  float _1609;
  float _1610;
  float _1611;
  float _1613;
  float _1615;
  float _1617;
  float _1654;
  float _1655;
  float _1656;
  float _1672;
  float _1673;
  float _1674;
  float _1696;
  float _1697;
  float _1698;
  float _1714;
  float _1715;
  float _1716;
  float _1730;
  float _1765;
  float _1766;
  float _1767;
  float _1768;
  float _1775;
  float _1778;
  float _1779;
  float _1782;
  float _1785;
  float _1788;
  float _1791;
  float _1794;
  float _1797;
  float _1798;
  float _1802;
  float _1803;
  float _1804;
  float _1813;
  float _1829;
  float _1830;
  float _1831;
  float _1845;
  float _1846;
  float _1847;
  float _1850;
  float _1853;
  float _1856;
  float _1860;
  float _1865;
  float _1878;
  float _1879;
  float _1880;
  float _1881;
  float _1885;
  float _1896;
  float _1906;
  float _1907;
  float _1908;
  float _1909;
  float _1916;
  float _1919;
  float _1921;
  bool _1924;
  bool _1925;
  bool _1926;
  bool _1927;
  float _1936;
  float _1943;
  float _1956;
  float _1960;
  float _1966;
  float _1979;
  float _1980;
  float _1981;
  float _1982;
  float _1983;
  float _1984;
  float _1986;
  float _1988;
  float _1990;
  float _2027;
  float _2028;
  float _2029;
  float _2045;
  float _2046;
  float _2047;
  float _2069;
  float _2070;
  float _2071;
  float _2087;
  float _2088;
  float _2089;
  float _2103;
  float _2112;
  float _2119;
  float _2122;
  float _2152;
  float _2154;
  float _2158;
  float _2159;
  float _2160;
  float _2161;
  float _2163;
  float _2166;
  float _2186;
  float _2187;
  float _2191;
  float _2195;
  float _2196;
  float _2197;
  float _2198;
  float _2200;
  float _2201;
  float _2202;
  float _2204;
  float _2205;
  float _2206;
  float _2208;
  float _2209;
  float _2210;
  float _2223;
  float _2228;
  float _2239;
  float _2240;
  float _2241;
  float _2243;
  float _2244;
  float _2245;
  float _2247;
  float _2248;
  float _2249;
  float _2251;
  float _2252;
  float _2253;
  float _2255;
  float _2256;
  float _2257;
  float _2269;
  float _2272;
  float _2273;
  float _2274;
  float _2276;
  float _2290;
  float _2291;
  float _2295;
  float _2300;
  bool _2304;
  _17 = _postProcessParams1.z;
  if (_17 > 0.0f) {
    _21 = _screenSizeAndInvSize.y;
    _22 = _screenSizeAndInvSize.z;
    _23 = _postProcessParams1.x;
    _26 = ((_23 * 0.5f) * _21) * _22;
    _27 = _postProcessParams1.y;
    _28 = _27 * -0.5f;
    _29 = _screenSizeAndInvSize.w;
    _30 = _postProcessParams1.w;
    [branch]
    if (_30 > 0.5f) {
      _44 = 1.0f - (max(max(max((abs(_26) - (_22 * 4.0f)), 0.0f), max((abs(_28) - (_29 * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _83 = min(max(((0.5f - _26) + (_44 * (TEXCOORD.x + -0.5f))), _22), (1.0f - _22));
      _84 = min(max(((0.5f - _28) + (_44 * (TEXCOORD.y + -0.5f))), _29), (1.0f - _29));
    } else {
      _62 = 1.0f - (_22 * 2.0f);
      _63 = 1.0f - (_29 * 2.0f);
      _83 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _22) - _26) / _62))) * _62) + _22);
      _84 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _28) - _29) / _63))) * _63) + _29);
    }
    _87 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_83, _84), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _101 = _83;
    _102 = _84;
    _103 = _87.x;
    _104 = _87.y;
    _105 = _87.z;
    _106 = _87.w;
  } else {
    _95 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _101 = TEXCOORD.x;
    _102 = TEXCOORD.y;
    _103 = _95.x;
    _104 = _95.y;
    _105 = _95.z;
    _106 = _95.w;
  }
  _108 = _postProcessParams.w;
  if (_108 > 0.0f) {
    _126 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_108 * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _101), _102), 0.0f))).x);
    _127 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, ((_108 * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _102)), 0.0f))).z);
  } else {
    _126 = _103;
    _127 = _105;
  }
  // RenoDX: >>> [Patch: FinalChromaticAberration] [Version: 1.16.00]
  // Description: Scales only the native red/blue chromatic-aberration offsets between the unchanged center sample and native shifted samples. The effective scalar is 1 when RenoDX is Off, preserving the native offsets.
  _126 = lerp(_103, _126, CUSTOM_CHROMATIC_ABERRATION);
  _127 = lerp(_105, _127, CUSTOM_CHROMATIC_ABERRATION);
  // RenoDX: <<< [Patch: FinalChromaticAberration]

  _129 = _slopeParams.w;
  // RenoDX: >>> [Patch: CustomFilmGrainGate] [Version: 1.16.00]
  // Description: Keeps the native film-grain branch enabled only when its native strength is positive and RenoDX custom film grain is not selected. RenoDX Off clears the custom type flag, restoring the native condition.
  bool vanilla_film_grain = (_slopeParams.w > 0.0f) && CUSTOM_FILM_GRAIN_TYPE == 0;
  if (vanilla_film_grain) {
  // RenoDX: <<< [Patch: CustomFilmGrainGate]
    _136 = _time.x;
    _137 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _136;
    _138 = _137 * 0.7692308f;
    _142 = frac(abs(_138));
    _147 = _137 * 0.08130081f;
    _151 = frac(abs(_147));
    _156 = ((select((_147 >= (-0.0f - _147)), _151, (-0.0f - _151)) * 1230.0f) + 10.0f) * ((select((_138 >= (-0.0f - _138)), _142, (-0.0f - _142)) * 13.0f) + 1.0f);
    _160 = frac(abs(_156));
    _166 = ((0.0075000525f - (select((_156 >= (-0.0f - _156)), _160, (-0.0f - _160)) * 0.15f)) * _129) + 1.0f;
    _171 = (_166 * _126);
    _172 = (_166 * _104);
    _173 = (_166 * _127);
  } else {
    _171 = _126;
    _172 = _104;
    _173 = _127;
  }
  _177 = _screenSizeAndInvSize.x;
  _178 = _screenSizeAndInvSize.y;
  _181 = (uint)(_177 * saturate(_101));
  _182 = (uint)(_178 * saturate(_102));
  _184 = _exposure0.x;
  _186 = _userImageAdjust.z;
  _187 = _186 * _184;
  _206 = _slopeParams.x;
  _207 = _slopeParams.y;
  _208 = _slopeParams.z;
  _210 = _offsetParams.x;
  _211 = _offsetParams.y;
  _212 = _offsetParams.z;
  _214 = _powerParams.x;
  _215 = _powerParams.y;
  _216 = _powerParams.z;
  _217 = _187 * _206;
  _219 = _187 * _207;
  _221 = _187 * _208;
  // RenoDX: >>> [Patch: FusedFinalTonemapReplace] [Version: 1.13.00]
  // Description: This standalone-final permutation inlines the vanilla tonemap pipeline directly in the final pass and runs it unconditionally on the raw scene color, so an unreplaced permutation renders the whole screen with the vanilla look whenever the game selects it. This block replaces everything from the color-matrix grade through the per-permutation tone curve and output transform with the shared TonemapReplacer. The vanilla screen fade that was fused with the curve output is re-emitted below so the untouched downstream suite - wash, user brightness and contrast, user gamma, color-blind matrix where present, vignette, letterbox, and the alpha passthrough - keeps running unchanged on the replaced color.
  float3 _rndx_tonemapped_color = TonemapReplacer(float3(_171, _172, _173));
  // RenoDX: <<< [Patch: FusedFinalTonemapReplace]
  // RenoDX: >>> [Patch: FusedFinalSharpening] [Version: 1.13.00]
  // Description: The standalone final pass is where RenoDX RCAS sharpening runs, but this fused permutation tonemaps inside the final pass itself, so no completed final-color texture exists to sample neighbor pixels from. Reconstruct the four RCAS neighbor taps by sampling the raw scene color one texel away in each direction and pass each tap through the same TonemapReplacer applied to the center pixel, then run the shared RCAS resolve. The fused vanilla sharpener, where this permutation carried one, was removed together with the replaced tonemap segment above. The neighbor taps are centered on the native screen-shift UV float2(_101, _102), the UV the center color was sampled at, so the taps stay aligned with the center while the shift is active (the UV equals TEXCOORD when it is not).
  if (CUSTOM_SHARPENING_TYPE == 1 && CUSTOM_SHARPENING > 0.f) {
    uint _rndx_scene_w, _rndx_scene_h;
    __3__36__0__0__g_sceneColor.GetDimensions(_rndx_scene_w, _rndx_scene_h);
    float2 _rndx_texel = 1.0f / float2(_rndx_scene_w, _rndx_scene_h);
    float3 _rndx_tap_b = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, _102) + float2(0.0f, -_rndx_texel.y), 0).rgb);
    float3 _rndx_tap_d = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, _102) + float2(-_rndx_texel.x, 0.0f), 0).rgb);
    float3 _rndx_tap_f = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, _102) + float2(_rndx_texel.x, 0.0f), 0).rgb);
    float3 _rndx_tap_h = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, _102) + float2(0.0f, _rndx_texel.y), 0).rgb);
    _rndx_tonemapped_color = ApplyRCASTaps(_rndx_tonemapped_color, _rndx_tap_b, _rndx_tap_d, _rndx_tap_f, _rndx_tap_h);
  }
  // RenoDX: <<< [Patch: FusedFinalSharpening]
  // RenoDX: >>> [Patch: FusedFinalFilmGrain] [Version: 1.13.00]
  // Description: The standalone final pass is where RenoDX custom film grain runs. This fused permutation is the visible final output whenever it draws, so apply the custom film grain to the tonemapped color here, in the same pipeline position the slim standalone finals apply it. The vanilla film grain earlier in this shader stays under the CustomFilmGrainGate patch and only runs when custom grain is off.
  if (CUSTOM_FILM_GRAIN_TYPE != 0) {
    _rndx_tonemapped_color = renodx::effects::ApplyFilmGrain(_rndx_tonemapped_color, TEXCOORD, CUSTOM_RANDOM, CUSTOM_FILM_GRAIN_STRENGTH * 0.03f);
  }
  // RenoDX: <<< [Patch: FusedFinalFilmGrain]
  // RenoDX: >>> [Patch: FusedFinalFadeRestore] [Version: 1.13.00]
  // Description: Re-emits the vanilla screen-fade lines that were fused with the replaced tone curve so the downstream final-output suite consumes the replaced color through the original variables.
  _2154 = 1.0f - abs(_etcParams.w);
  _2158 = saturate(_etcParams.w);
  _2159 = (_2154 * saturate(_rndx_tonemapped_color.x)) + _2158;
  _2160 = (_2154 * saturate(_rndx_tonemapped_color.y)) + _2158;
  _2161 = (_2154 * saturate(_rndx_tonemapped_color.z)) + _2158;
  // RenoDX: <<< [Patch: FusedFinalFadeRestore]
  _2163 = _colorGradingParams.w;
  if (_2163 > 0.0f) {
    _2166 = saturate(_2163);  // [sem: _2163_sat]
    _2183 = (((max(0.0f, (1.0f - _2159)) - _2159) * _2166) + _2159);
    _2184 = (((max(0.0f, (1.0f - _2160)) - _2160) * _2166) + _2160);
    _2185 = (((max(0.0f, (1.0f - _2161)) - _2161) * _2166) + _2161);
  } else {
    _2183 = _2159;
    _2184 = _2160;
    _2185 = _2161;
  }
  _2186 = _userImageAdjust.x;
  _2187 = _userImageAdjust.y;
  _2191 = _2187 + 1.0f;
  _2195 = _2186 + 0.5f;
  _2196 = ((_2183 + -0.5f) * _2191) + _2195;
  _2197 = ((_2184 + -0.5f) * _2191) + _2195;
  _2198 = ((_2185 + -0.5f) * _2191) + _2195;
  _2200 = _colorBlind0.x;
  _2201 = _colorBlind0.y;
  _2202 = _colorBlind0.z;
  _2204 = _colorBlind1.x;
  _2205 = _colorBlind1.y;
  _2206 = _colorBlind1.z;
  _2208 = _colorBlind2.x;
  _2209 = _colorBlind2.y;
  _2210 = _colorBlind2.z;
  _2223 = _userImageAdjust.w;
  _2228 = 2.2f / ((min(max(_2223, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _2239 = (TEXCOORD.x * 2.0f) + -1.0f;
  _2240 = TEXCOORD.y * 2.0f;
  _2241 = 1.0f - _2240;
  _2243 = _projToPrevProj[0].x;
  _2244 = _projToPrevProj[1].x;
  _2245 = _projToPrevProj[3].x;
  _2247 = _projToPrevProj[0].y;
  _2248 = _projToPrevProj[1].y;
  _2249 = _projToPrevProj[3].y;
  _2251 = _projToPrevProj[0].z;
  _2252 = _projToPrevProj[1].z;
  _2253 = _projToPrevProj[3].z;
  _2255 = _projToPrevProj[0].w;
  _2256 = _projToPrevProj[1].w;
  _2257 = _projToPrevProj[3].w;
  _2269 = mad(_2253, 1e-07f, mad(_2249, _2241, (_2245 * _2239))) + _2257;
  _2272 = ((mad(_2251, 1e-07f, mad(_2247, _2241, (_2243 * _2239))) + _2255) / _2269) - _2239;
  _2273 = ((mad(_2252, 1e-07f, mad(_2248, _2241, (_2244 * _2239))) + _2256) / _2269) - _2241;
  _2274 = _postProcessParams.x;
  _2276 = _localToneMappingParams.w;
  if (_2276 > 0.0f) {
    _2287 = saturate(1.0f - (sqrt((_2273 * _2273) + (_2272 * _2272)) * 2.0f));  // [sem: expr_sat]
  } else {
    _2287 = 1.0f;  // [sem: expr_sat]
  }
  _2290 = abs(_2239);
  _2291 = abs(_2240 + -1.0f);
  // RenoDX: >>> [Patch: FinalVignetteStrength] [Version: 1.16.00]
  // Description: The native final pass derives its vignette attenuation from _postProcessParams.x and the squared screen-space radius. This block multiplies only that native coefficient by CUSTOM_VIGNETTE so the control scales the existing vignette without changing its center, falloff equation, saturation, or output routing. CUSTOM_VIGNETTE resolves to 1 when RenoDX is Off, restoring the native expression.
  _2295 = saturate(1.0f - ((_2287 * _2274 * CUSTOM_VIGNETTE) * dot(float2(_2290, _2291), float2(_2290, _2291))));  // [sem: expr_sat]
  // RenoDX: <<< [Patch: FinalVignetteStrength]
  _2300 = _viewDir.w;
  _2304 = and((!(SV_Position.y < _2300)), (!(SV_Position.y >= (_178 - _2300))));
  SV_Target.x = select(_2304, (_2295 * exp2(log2(saturate(mad(_2202, _2198, mad(_2201, _2197, (_2200 * _2196))))) * _2228)), 0.0f);
  SV_Target.y = select(_2304, (_2295 * exp2(log2(saturate(mad(_2206, _2198, mad(_2205, _2197, (_2204 * _2196))))) * _2228)), 0.0f);
  SV_Target.z = select(_2304, (_2295 * exp2(log2(saturate(mad(_2210, _2198, mad(_2209, _2197, (_2208 * _2196))))) * _2228)), 0.0f);
  SV_Target.w = _106;

  // RenoDX: >>> [Patch: FinalizePostProcessSDR] [Version: 1.13.00]
  // Description: Runs the shared SDR finalizer after the native output has been assembled so enabled RenoDX display adjustments are applied once. Its effective controls are neutral when RenoDX is Off.
  SV_Target.xyz = FinalizeSDR(SV_Target.xyz, _sunDirection.y, _moonDirection.y);
  // RenoDX: <<< [Patch: FinalizePostProcessSDR]
  return SV_Target;
}
