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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b30, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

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

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b45, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};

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
  _129 = _slopeParams.w;
  if (_129 > 0.0f) {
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
  _235 = exp2(log2(max(0.0f, (_210 + (_217 * max(0.0f, (((_171 * 1.70505f) - (_172 * 0.62179f)) - (_173 * 0.08326f))))))) * _214);
  _236 = exp2(log2(max(0.0f, (_211 + (_219 * max(0.0f, (((_172 * 1.1408f) - (_171 * 0.13026f)) - (_173 * 0.01055f))))))) * _215);
  _237 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_171 * -0.024f) - (_172 * 0.12897f)) + (_173 * 1.15297f)))) + _212))) * _216);
  _238 = _powerParams.w;
  _239 = dot(float3(_235, _236, _237), float3(0.212671f, 0.71516f, 0.072169f));
  _246 = ((_235 - _239) * _238) + _239;
  _249 = (lerp(_239, _236, _238)) * 3.0f;  // [sem: blended]
  _250 = (lerp(_239, _237, _238)) * 3.0f;  // [sem: blended]
  _253 = mad(-1.7106533e-05f, _250, mad(0.00040110573f, _249, (_246 * 3.0009599f)));
  _256 = mad(-2.34209e-05f, _250, mad(0.9997657f, _249, (_246 * -6.0908147e-05f)));
  _259 = mad(1.0005832f, _250, mad(8.34018e-05f, _249, (_246 * 4.855916e-05f)));
  _262 = mad(0.04736635f, _259, mad(0.33951214f, _256, (_253 * 0.61319155f)));
  _265 = mad(0.013450007f, _259, mad(0.91633576f, _256, (_253 * 0.07020692f)));
  _268 = mad(0.8696068f, _259, mad(0.1095673f, _256, (_253 * 0.020618873f)));
  _269 = dot(float3(_262, _265, _268), float3(0.27222872f, 0.67408174f, 0.053689517f));
  _273 = (_262 / _269) + -1.0f;
  _274 = (_265 / _269) + -1.0f;
  _275 = (_268 / _269) + -1.0f;
  _284 = (1.0f - exp2((_269 * _269) * -4.0f)) * (1.0f - exp2(dot(float3(_273, _274, _275), float3(_273, _274, _275)) * -4.0f));
  _300 = ((mad(-0.06368284f, _268, mad(-0.3292913f, _265, (_262 * 1.3704128f))) - _262) * _284) + _262;
  _301 = ((mad(-0.010861567f, _268, mad(1.0970908f, _265, (_262 * -0.08343426f))) - _265) * _284) + _265;
  _302 = ((mad(1.2036945f, _268, mad(-0.098625645f, _265, (_262 * -0.02579326f))) - _268) * _284) + _268;
  _316 = ((mad(0.061360642f, _302, mad(-4.5401976e-09f, _301, (_300 * 0.9386394f))) - _300) * 0.6f) + _300;
  _317 = ((mad(0.1692059f, _302, mad(0.8307942f, _301, (_300 * 6.775372e-08f))) - _301) * 0.6f) + _301;
  _318 = (mad(-2.3283064e-10f, _301, (_300 * -9.313226e-10f)) * 0.6f) + _302;
  _321 = mad(0.16386905f, _318, mad(0.14067869f, _317, (_316 * 0.6954522f)));
  _324 = mad(0.095534325f, _318, mad(0.8596711f, _317, (_316 * 0.04479458f)));
  _327 = mad(1.0015007f, _318, mad(0.00402521f, _317, (_316 * -0.005525883f)));
  _331 = max(max(_321, _324), _327);
  _336 = (max(_331, 1e-10f) - max(min(min(_321, _324), _327), 1e-10f)) / max(_331, 0.01f);
  _349 = ((_324 + _321) + _327) + (sqrt((((_327 - _324) * _327) + ((_324 - _321) * _324)) + ((_321 - _327) * _321)) * 1.75f);
  _350 = _349 * 0.33333334f;
  _351 = _336 + -0.4f;
  _352 = _351 * 5.0f;
  _356 = max((1.0f - abs(_351 * 2.5f)), 0.0f);
  _367 = ((((float)((int)((int)((int)(uint)((int)(_352 > 0.0f))) - (int)((int)(uint)((int)(_352 < 0.0f)))))) * (1.0f - (_356 * _356))) + 1.0f) * 0.025f;
  if (!(_350 <= 0.053333335f)) {
    if (!(_350 >= 0.16f)) {
      _376 = (((0.24f / _349) + -0.5f) * _367);
    } else {
      _376 = 0.0f;
    }
  } else {
    _376 = _367;
  }
  _377 = _376 + 1.0f;
  _378 = _377 * _321;
  _379 = _377 * _324;
  _380 = _377 * _327;
  if (!and((_378 == _379), (_379 == _380))) {
    _387 = ((_378 * 2.0f) - _379) - _380;
    _390 = ((_324 - _327) * 1.7320508f) * _377;
    _392 = atan(_390 / _387);
    _395 = (_387 < 0.0f);
    _396 = (_387 == 0.0f);
    _397 = (_390 >= 0.0f);
    _398 = (_390 < 0.0f);
    _407 = select(and(_397, _396), 90.0f, select(and(_398, _396), -90.0f, (select(and(_398, _395), (_392 + -3.1415927f), select(and(_397, _395), (_392 + 3.1415927f), _392)) * 57.295776f)));
    if (_407 < 0.0f) {
      _412 = (_407 + 360.0f);
    } else {
      _412 = _407;
    }
  } else {
    _412 = 0.0f;
  }
  _414 = min(max(_412, 0.0f), 360.0f);
  if (_414 < -180.0f) {
    _423 = (_414 + 360.0f);
  } else {
    if (_414 > 180.0f) {
      _423 = (_414 + -360.0f);
    } else {
      _423 = _414;
    }
  }
  _427 = saturate(1.0f - abs(_423 * 0.014814815f));  // [sem: expr_sat]
  _431 = (_427 * _427) * (3.0f - (_427 * 2.0f));
  _437 = ((_431 * _431) * ((_336 * 0.18f) * (0.03f - _378))) + _378;
  _450 = log2(max(0.0f, mad(-0.21492857f, _380, mad(-0.23651075f, _379, (_437 * 1.4514393f)))));
  _451 = log2(max(0.0f, mad(-0.09967592f, _380, mad(1.1762297f, _379, (_437 * -0.07655378f)))));
  _452 = log2(max(0.0f, mad(0.9977163f, _380, mad(-0.0060324497f, _379, (_437 * 0.008316148f)))));
  _453 = _450 * 0.30103f;
  _454 = _451 * 0.30103f;
  _455 = _452 * 0.30103f;
  _457 = (_450 * 0.2739373f) + 0.7790625f;
  _459 = (_451 * 0.2739373f) + 0.7790625f;
  _461 = (_452 * 0.2739373f) + 0.7790625f;
  _498 = select((_453 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_450 * 1.43712f)) + 1.0f)), _457);
  _499 = select((_454 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_451 * 1.43712f)) + 1.0f)), _459);
  _500 = select((_455 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_452 * 1.43712f)) + 1.0f)), _461);
  _516 = 1.0f - saturate(-0.78987026f - (_450 * 0.9446112f));
  _517 = 1.0f - saturate(-0.78987026f - (_451 * 0.9446112f));
  _518 = 1.0f - saturate(-0.78987026f - (_452 * 0.9446112f));
  _540 = max(0.0f, ((((_516 * _516) * (select((_453 > -0.57039833f), (1.04f - (1.56f / (exp2((_450 * 1.013354f) + 1.9201254f) + 1.0f))), _457) - _498)) * (3.0f - (_516 * 2.0f))) + _498));
  _541 = max(0.0f, ((((_517 * _517) * (select((_454 > -0.57039833f), (1.04f - (1.56f / (exp2((_451 * 1.013354f) + 1.9201254f) + 1.0f))), _459) - _499)) * (3.0f - (_517 * 2.0f))) + _499));
  _542 = max(0.0f, ((((_518 * _518) * (select((_455 > -0.57039833f), (1.04f - (1.56f / (exp2((_452 * 1.013354f) + 1.9201254f) + 1.0f))), _461) - _500)) * (3.0f - (_518 * 2.0f))) + _500));
  _558 = ((mad(-0.06537104f, _542, mad(1.4518155e-06f, _541, (_540 * 1.0653747f))) - _540) * 0.6f) + _540;
  _559 = ((mad(-0.2036677f, _542, mad(1.2036635f, _541, (_540 * -2.5716145e-07f))) - _541) * 0.6f) + _541;
  _560 = ((mad(0.99999964f, _542, mad(2.0954758e-08f, _541, (_540 * 1.8626451e-08f))) - _542) * 0.6f) + _542;
  _573 = saturate(max(0.0f, mad(-0.08325848f, _560, mad(-0.6217906f, _559, (_558 * 1.7050515f)))));  // [sem: expr_sat]
  _574 = saturate(max(0.0f, mad(-0.010548528f, _560, mad(1.1408027f, _559, (_558 * -0.13025719f)))));  // [sem: expr_sat]
  _575 = saturate(max(0.0f, mad(1.1529719f, _560, mad(-0.12896876f, _559, (_558 * -0.024003278f)))));  // [sem: expr_sat]
  _578 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_101, _102));  // [sem: _3__36__0__0__g_depth_sample]
  if (!or((_578.x < 1e-07f), (_578.x == 1.0f))) {
    _584 = _postProcessParams.z;
    _586 = select((_584 >= 1.0f), 1.0f, 0.25f);
    _594 = __3__36__0__0__g_sceneColor.Load(int3(_181, ((int)((uint)((uint)(_182)) + (uint)(-1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _599 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_181)) + (uint)(-1))), _182, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _604 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_181)) + (uint)(1))), _182, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _609 = __3__36__0__0__g_sceneColor.Load(int3(_181, ((int)((uint)((uint)(_182)) + (uint)(1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _646 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_594.x * 1.70505f) - (_594.y * 0.62179f)) - (_594.z * 0.08326f)))) + _210))) * _214);
    _647 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_594.y * 1.1408f) - (_594.x * 0.13026f)) - (_594.z * 0.01055f)))) + _211))) * _215);
    _648 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_594.x * -0.024f) - (_594.y * 0.12897f)) + (_594.z * 1.15297f)))) + _212))) * _216);
    _649 = dot(float3(_646, _647, _648), float3(0.212671f, 0.71516f, 0.072169f));
    _656 = ((_646 - _649) * _238) + _649;
    _659 = (lerp(_649, _647, _238)) * 3.0f;  // [sem: blended]
    _660 = (lerp(_649, _648, _238)) * 3.0f;  // [sem: blended]
    _663 = mad(-1.7106533e-05f, _660, mad(0.00040110573f, _659, (_656 * 3.0009599f)));
    _666 = mad(-2.34209e-05f, _660, mad(0.9997657f, _659, (_656 * -6.0908147e-05f)));
    _669 = mad(1.0005832f, _660, mad(8.34018e-05f, _659, (_656 * 4.855916e-05f)));
    _672 = mad(0.04736635f, _669, mad(0.33951214f, _666, (_663 * 0.61319155f)));
    _675 = mad(0.013450007f, _669, mad(0.91633576f, _666, (_663 * 0.07020692f)));
    _678 = mad(0.8696068f, _669, mad(0.1095673f, _666, (_663 * 0.020618873f)));
    _679 = dot(float3(_672, _675, _678), float3(0.27222872f, 0.67408174f, 0.053689517f));
    _683 = (_672 / _679) + -1.0f;
    _684 = (_675 / _679) + -1.0f;
    _685 = (_678 / _679) + -1.0f;
    _694 = (1.0f - exp2((_679 * _679) * -4.0f)) * (1.0f - exp2(dot(float3(_683, _684, _685), float3(_683, _684, _685)) * -4.0f));
    _710 = ((mad(-0.06368284f, _678, mad(-0.3292913f, _675, (_672 * 1.3704128f))) - _672) * _694) + _672;
    _711 = ((mad(-0.010861567f, _678, mad(1.0970908f, _675, (_672 * -0.08343426f))) - _675) * _694) + _675;
    _712 = ((mad(1.2036945f, _678, mad(-0.098625645f, _675, (_672 * -0.02579326f))) - _678) * _694) + _678;
    _726 = ((mad(0.061360642f, _712, mad(-4.5401976e-09f, _711, (_710 * 0.9386394f))) - _710) * 0.6f) + _710;
    _727 = ((mad(0.1692059f, _712, mad(0.8307942f, _711, (_710 * 6.775372e-08f))) - _711) * 0.6f) + _711;
    _728 = (mad(-2.3283064e-10f, _711, (_710 * -9.313226e-10f)) * 0.6f) + _712;
    _731 = mad(0.16386905f, _728, mad(0.14067869f, _727, (_726 * 0.6954522f)));
    _734 = mad(0.095534325f, _728, mad(0.8596711f, _727, (_726 * 0.04479458f)));
    _737 = mad(1.0015007f, _728, mad(0.00402521f, _727, (_726 * -0.005525883f)));
    _741 = max(max(_731, _734), _737);
    _746 = (max(_741, 1e-10f) - max(min(min(_731, _734), _737), 1e-10f)) / max(_741, 0.01f);
    _759 = ((_734 + _731) + _737) + (sqrt((((_737 - _734) * _737) + ((_734 - _731) * _734)) + ((_731 - _737) * _731)) * 1.75f);
    _760 = _759 * 0.33333334f;
    _761 = _746 + -0.4f;
    _762 = _761 * 5.0f;
    _766 = max((1.0f - abs(_761 * 2.5f)), 0.0f);
    _777 = ((((float)((int)((int)((int)(uint)((int)(_762 > 0.0f))) - (int)((int)(uint)((int)(_762 < 0.0f)))))) * (1.0f - (_766 * _766))) + 1.0f) * 0.025f;
    if (!(_760 <= 0.053333335f)) {
      if (!(_760 >= 0.16f)) {
        _786 = (((0.24f / _759) + -0.5f) * _777);
      } else {
        _786 = 0.0f;
      }
    } else {
      _786 = _777;
    }
    _787 = _786 + 1.0f;
    _788 = _787 * _731;
    _789 = _787 * _734;
    _790 = _787 * _737;
    if (!and((_788 == _789), (_789 == _790))) {
      _797 = ((_788 * 2.0f) - _789) - _790;
      _800 = ((_734 - _737) * 1.7320508f) * _787;
      _802 = atan(_800 / _797);
      _805 = (_797 < 0.0f);
      _806 = (_797 == 0.0f);
      _807 = (_800 >= 0.0f);
      _808 = (_800 < 0.0f);
      _817 = select(and(_807, _806), 90.0f, select(and(_808, _806), -90.0f, (select(and(_808, _805), (_802 + -3.1415927f), select(and(_807, _805), (_802 + 3.1415927f), _802)) * 57.295776f)));
      if (_817 < 0.0f) {
        _822 = (_817 + 360.0f);
      } else {
        _822 = _817;
      }
    } else {
      _822 = 0.0f;
    }
    _824 = min(max(_822, 0.0f), 360.0f);
    if (_824 < -180.0f) {
      _833 = (_824 + 360.0f);
    } else {
      if (_824 > 180.0f) {
        _833 = (_824 + -360.0f);
      } else {
        _833 = _824;
      }
    }
    _837 = saturate(1.0f - abs(_833 * 0.014814815f));  // [sem: expr_sat]
    _841 = (_837 * _837) * (3.0f - (_837 * 2.0f));
    _847 = ((_841 * _841) * ((_746 * 0.18f) * (0.03f - _788))) + _788;
    _860 = log2(max(0.0f, mad(-0.21492857f, _790, mad(-0.23651075f, _789, (_847 * 1.4514393f)))));
    _861 = log2(max(0.0f, mad(-0.09967592f, _790, mad(1.1762297f, _789, (_847 * -0.07655378f)))));
    _862 = log2(max(0.0f, mad(0.9977163f, _790, mad(-0.0060324497f, _789, (_847 * 0.008316148f)))));
    _863 = _860 * 0.30103f;
    _864 = _861 * 0.30103f;
    _865 = _862 * 0.30103f;
    _867 = (_860 * 0.2739373f) + 0.7790625f;
    _869 = (_861 * 0.2739373f) + 0.7790625f;
    _871 = (_862 * 0.2739373f) + 0.7790625f;
    _908 = select((_863 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_860 * 1.43712f)) + 1.0f)), _867);
    _909 = select((_864 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_861 * 1.43712f)) + 1.0f)), _869);
    _910 = select((_865 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_862 * 1.43712f)) + 1.0f)), _871);
    _926 = 1.0f - saturate(-0.78987026f - (_860 * 0.9446112f));
    _927 = 1.0f - saturate(-0.78987026f - (_861 * 0.9446112f));
    _928 = 1.0f - saturate(-0.78987026f - (_862 * 0.9446112f));
    _950 = max(0.0f, ((((_926 * _926) * (select((_863 > -0.57039833f), (1.04f - (1.56f / (exp2((_860 * 1.013354f) + 1.9201254f) + 1.0f))), _867) - _908)) * (3.0f - (_926 * 2.0f))) + _908));
    _951 = max(0.0f, ((((_927 * _927) * (select((_864 > -0.57039833f), (1.04f - (1.56f / (exp2((_861 * 1.013354f) + 1.9201254f) + 1.0f))), _869) - _909)) * (3.0f - (_927 * 2.0f))) + _909));
    _952 = max(0.0f, ((((_928 * _928) * (select((_865 > -0.57039833f), (1.04f - (1.56f / (exp2((_862 * 1.013354f) + 1.9201254f) + 1.0f))), _871) - _910)) * (3.0f - (_928 * 2.0f))) + _910));
    _968 = ((mad(-0.06537104f, _952, mad(1.4518155e-06f, _951, (_950 * 1.0653747f))) - _950) * 0.6f) + _950;
    _969 = ((mad(-0.2036677f, _952, mad(1.2036635f, _951, (_950 * -2.5716145e-07f))) - _951) * 0.6f) + _951;
    _970 = ((mad(0.99999964f, _952, mad(2.0954758e-08f, _951, (_950 * 1.8626451e-08f))) - _952) * 0.6f) + _952;
    _984 = saturate(max(0.0f, mad(-0.010548528f, _970, mad(1.1408027f, _969, (_968 * -0.13025719f)))));  // [sem: expr_sat]
    _1019 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_599.x * 1.70505f) - (_599.y * 0.62179f)) - (_599.z * 0.08326f)))) + _210))) * _214);
    _1020 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_599.y * 1.1408f) - (_599.x * 0.13026f)) - (_599.z * 0.01055f)))) + _211))) * _215);
    _1021 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_599.x * -0.024f) - (_599.y * 0.12897f)) + (_599.z * 1.15297f)))) + _212))) * _216);
    _1022 = dot(float3(_1019, _1020, _1021), float3(0.212671f, 0.71516f, 0.072169f));
    _1029 = ((_1019 - _1022) * _238) + _1022;
    _1032 = (lerp(_1022, _1020, _238)) * 3.0f;  // [sem: blended]
    _1033 = (lerp(_1022, _1021, _238)) * 3.0f;  // [sem: blended]
    _1036 = mad(-1.7106533e-05f, _1033, mad(0.00040110573f, _1032, (_1029 * 3.0009599f)));
    _1039 = mad(-2.34209e-05f, _1033, mad(0.9997657f, _1032, (_1029 * -6.0908147e-05f)));
    _1042 = mad(1.0005832f, _1033, mad(8.34018e-05f, _1032, (_1029 * 4.855916e-05f)));
    _1045 = mad(0.04736635f, _1042, mad(0.33951214f, _1039, (_1036 * 0.61319155f)));
    _1048 = mad(0.013450007f, _1042, mad(0.91633576f, _1039, (_1036 * 0.07020692f)));
    _1051 = mad(0.8696068f, _1042, mad(0.1095673f, _1039, (_1036 * 0.020618873f)));
    _1052 = dot(float3(_1045, _1048, _1051), float3(0.27222872f, 0.67408174f, 0.053689517f));
    _1056 = (_1045 / _1052) + -1.0f;
    _1057 = (_1048 / _1052) + -1.0f;
    _1058 = (_1051 / _1052) + -1.0f;
    _1067 = (1.0f - exp2((_1052 * _1052) * -4.0f)) * (1.0f - exp2(dot(float3(_1056, _1057, _1058), float3(_1056, _1057, _1058)) * -4.0f));
    _1083 = ((mad(-0.06368284f, _1051, mad(-0.3292913f, _1048, (_1045 * 1.3704128f))) - _1045) * _1067) + _1045;
    _1084 = ((mad(-0.010861567f, _1051, mad(1.0970908f, _1048, (_1045 * -0.08343426f))) - _1048) * _1067) + _1048;
    _1085 = ((mad(1.2036945f, _1051, mad(-0.098625645f, _1048, (_1045 * -0.02579326f))) - _1051) * _1067) + _1051;
    _1099 = ((mad(0.061360642f, _1085, mad(-4.5401976e-09f, _1084, (_1083 * 0.9386394f))) - _1083) * 0.6f) + _1083;
    _1100 = ((mad(0.1692059f, _1085, mad(0.8307942f, _1084, (_1083 * 6.775372e-08f))) - _1084) * 0.6f) + _1084;
    _1101 = (mad(-2.3283064e-10f, _1084, (_1083 * -9.313226e-10f)) * 0.6f) + _1085;
    _1104 = mad(0.16386905f, _1101, mad(0.14067869f, _1100, (_1099 * 0.6954522f)));
    _1107 = mad(0.095534325f, _1101, mad(0.8596711f, _1100, (_1099 * 0.04479458f)));
    _1110 = mad(1.0015007f, _1101, mad(0.00402521f, _1100, (_1099 * -0.005525883f)));
    _1114 = max(max(_1104, _1107), _1110);
    _1119 = (max(_1114, 1e-10f) - max(min(min(_1104, _1107), _1110), 1e-10f)) / max(_1114, 0.01f);
    _1132 = ((_1107 + _1104) + _1110) + (sqrt((((_1110 - _1107) * _1110) + ((_1107 - _1104) * _1107)) + ((_1104 - _1110) * _1104)) * 1.75f);
    _1133 = _1132 * 0.33333334f;
    _1134 = _1119 + -0.4f;
    _1135 = _1134 * 5.0f;
    _1139 = max((1.0f - abs(_1134 * 2.5f)), 0.0f);
    _1150 = ((((float)((int)((int)((int)(uint)((int)(_1135 > 0.0f))) - (int)((int)(uint)((int)(_1135 < 0.0f)))))) * (1.0f - (_1139 * _1139))) + 1.0f) * 0.025f;
    if (!(_1133 <= 0.053333335f)) {
      if (!(_1133 >= 0.16f)) {
        _1159 = (((0.24f / _1132) + -0.5f) * _1150);
      } else {
        _1159 = 0.0f;
      }
    } else {
      _1159 = _1150;
    }
    _1160 = _1159 + 1.0f;
    _1161 = _1160 * _1104;
    _1162 = _1160 * _1107;
    _1163 = _1160 * _1110;
    if (!and((_1161 == _1162), (_1162 == _1163))) {
      _1170 = ((_1161 * 2.0f) - _1162) - _1163;
      _1173 = ((_1107 - _1110) * 1.7320508f) * _1160;
      _1175 = atan(_1173 / _1170);
      _1178 = (_1170 < 0.0f);
      _1179 = (_1170 == 0.0f);
      _1180 = (_1173 >= 0.0f);
      _1181 = (_1173 < 0.0f);
      _1190 = select(and(_1180, _1179), 90.0f, select(and(_1181, _1179), -90.0f, (select(and(_1181, _1178), (_1175 + -3.1415927f), select(and(_1180, _1178), (_1175 + 3.1415927f), _1175)) * 57.295776f)));
      if (_1190 < 0.0f) {
        _1195 = (_1190 + 360.0f);
      } else {
        _1195 = _1190;
      }
    } else {
      _1195 = 0.0f;
    }
    _1197 = min(max(_1195, 0.0f), 360.0f);
    if (_1197 < -180.0f) {
      _1206 = (_1197 + 360.0f);
    } else {
      if (_1197 > 180.0f) {
        _1206 = (_1197 + -360.0f);
      } else {
        _1206 = _1197;
      }
    }
    _1210 = saturate(1.0f - abs(_1206 * 0.014814815f));  // [sem: expr_sat]
    _1214 = (_1210 * _1210) * (3.0f - (_1210 * 2.0f));
    _1220 = ((_1214 * _1214) * ((_1119 * 0.18f) * (0.03f - _1161))) + _1161;
    _1233 = log2(max(0.0f, mad(-0.21492857f, _1163, mad(-0.23651075f, _1162, (_1220 * 1.4514393f)))));
    _1234 = log2(max(0.0f, mad(-0.09967592f, _1163, mad(1.1762297f, _1162, (_1220 * -0.07655378f)))));
    _1235 = log2(max(0.0f, mad(0.9977163f, _1163, mad(-0.0060324497f, _1162, (_1220 * 0.008316148f)))));
    _1236 = _1233 * 0.30103f;
    _1237 = _1234 * 0.30103f;
    _1238 = _1235 * 0.30103f;
    _1240 = (_1233 * 0.2739373f) + 0.7790625f;
    _1242 = (_1234 * 0.2739373f) + 0.7790625f;
    _1244 = (_1235 * 0.2739373f) + 0.7790625f;
    _1281 = select((_1236 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1233 * 1.43712f)) + 1.0f)), _1240);
    _1282 = select((_1237 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1234 * 1.43712f)) + 1.0f)), _1242);
    _1283 = select((_1238 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1235 * 1.43712f)) + 1.0f)), _1244);
    _1299 = 1.0f - saturate(-0.78987026f - (_1233 * 0.9446112f));
    _1300 = 1.0f - saturate(-0.78987026f - (_1234 * 0.9446112f));
    _1301 = 1.0f - saturate(-0.78987026f - (_1235 * 0.9446112f));
    _1323 = max(0.0f, ((((_1299 * _1299) * (select((_1236 > -0.57039833f), (1.04f - (1.56f / (exp2((_1233 * 1.013354f) + 1.9201254f) + 1.0f))), _1240) - _1281)) * (3.0f - (_1299 * 2.0f))) + _1281));
    _1324 = max(0.0f, ((((_1300 * _1300) * (select((_1237 > -0.57039833f), (1.04f - (1.56f / (exp2((_1234 * 1.013354f) + 1.9201254f) + 1.0f))), _1242) - _1282)) * (3.0f - (_1300 * 2.0f))) + _1282));
    _1325 = max(0.0f, ((((_1301 * _1301) * (select((_1238 > -0.57039833f), (1.04f - (1.56f / (exp2((_1235 * 1.013354f) + 1.9201254f) + 1.0f))), _1244) - _1283)) * (3.0f - (_1301 * 2.0f))) + _1283));
    _1341 = ((mad(-0.06537104f, _1325, mad(1.4518155e-06f, _1324, (_1323 * 1.0653747f))) - _1323) * 0.6f) + _1323;
    _1342 = ((mad(-0.2036677f, _1325, mad(1.2036635f, _1324, (_1323 * -2.5716145e-07f))) - _1324) * 0.6f) + _1324;
    _1343 = ((mad(0.99999964f, _1325, mad(2.0954758e-08f, _1324, (_1323 * 1.8626451e-08f))) - _1325) * 0.6f) + _1325;
    _1357 = saturate(max(0.0f, mad(-0.010548528f, _1343, mad(1.1408027f, _1342, (_1341 * -0.13025719f)))));  // [sem: expr_sat]
    _1392 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_604.x * 1.70505f) - (_604.y * 0.62179f)) - (_604.z * 0.08326f)))) + _210))) * _214);
    _1393 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_604.y * 1.1408f) - (_604.x * 0.13026f)) - (_604.z * 0.01055f)))) + _211))) * _215);
    _1394 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_604.x * -0.024f) - (_604.y * 0.12897f)) + (_604.z * 1.15297f)))) + _212))) * _216);
    _1395 = dot(float3(_1392, _1393, _1394), float3(0.212671f, 0.71516f, 0.072169f));
    _1402 = ((_1392 - _1395) * _238) + _1395;
    _1405 = (lerp(_1395, _1393, _238)) * 3.0f;  // [sem: blended]
    _1406 = (lerp(_1395, _1394, _238)) * 3.0f;  // [sem: blended]
    _1409 = mad(-1.7106533e-05f, _1406, mad(0.00040110573f, _1405, (_1402 * 3.0009599f)));
    _1412 = mad(-2.34209e-05f, _1406, mad(0.9997657f, _1405, (_1402 * -6.0908147e-05f)));
    _1415 = mad(1.0005832f, _1406, mad(8.34018e-05f, _1405, (_1402 * 4.855916e-05f)));
    _1418 = mad(0.04736635f, _1415, mad(0.33951214f, _1412, (_1409 * 0.61319155f)));
    _1421 = mad(0.013450007f, _1415, mad(0.91633576f, _1412, (_1409 * 0.07020692f)));
    _1424 = mad(0.8696068f, _1415, mad(0.1095673f, _1412, (_1409 * 0.020618873f)));
    _1425 = dot(float3(_1418, _1421, _1424), float3(0.27222872f, 0.67408174f, 0.053689517f));
    _1429 = (_1418 / _1425) + -1.0f;
    _1430 = (_1421 / _1425) + -1.0f;
    _1431 = (_1424 / _1425) + -1.0f;
    _1440 = (1.0f - exp2((_1425 * _1425) * -4.0f)) * (1.0f - exp2(dot(float3(_1429, _1430, _1431), float3(_1429, _1430, _1431)) * -4.0f));
    _1456 = ((mad(-0.06368284f, _1424, mad(-0.3292913f, _1421, (_1418 * 1.3704128f))) - _1418) * _1440) + _1418;
    _1457 = ((mad(-0.010861567f, _1424, mad(1.0970908f, _1421, (_1418 * -0.08343426f))) - _1421) * _1440) + _1421;
    _1458 = ((mad(1.2036945f, _1424, mad(-0.098625645f, _1421, (_1418 * -0.02579326f))) - _1424) * _1440) + _1424;
    _1472 = ((mad(0.061360642f, _1458, mad(-4.5401976e-09f, _1457, (_1456 * 0.9386394f))) - _1456) * 0.6f) + _1456;
    _1473 = ((mad(0.1692059f, _1458, mad(0.8307942f, _1457, (_1456 * 6.775372e-08f))) - _1457) * 0.6f) + _1457;
    _1474 = (mad(-2.3283064e-10f, _1457, (_1456 * -9.313226e-10f)) * 0.6f) + _1458;
    _1477 = mad(0.16386905f, _1474, mad(0.14067869f, _1473, (_1472 * 0.6954522f)));
    _1480 = mad(0.095534325f, _1474, mad(0.8596711f, _1473, (_1472 * 0.04479458f)));
    _1483 = mad(1.0015007f, _1474, mad(0.00402521f, _1473, (_1472 * -0.005525883f)));
    _1487 = max(max(_1477, _1480), _1483);
    _1492 = (max(_1487, 1e-10f) - max(min(min(_1477, _1480), _1483), 1e-10f)) / max(_1487, 0.01f);
    _1505 = ((_1480 + _1477) + _1483) + (sqrt((((_1483 - _1480) * _1483) + ((_1480 - _1477) * _1480)) + ((_1477 - _1483) * _1477)) * 1.75f);
    _1506 = _1505 * 0.33333334f;
    _1507 = _1492 + -0.4f;
    _1508 = _1507 * 5.0f;
    _1512 = max((1.0f - abs(_1507 * 2.5f)), 0.0f);
    _1523 = ((((float)((int)((int)((int)(uint)((int)(_1508 > 0.0f))) - (int)((int)(uint)((int)(_1508 < 0.0f)))))) * (1.0f - (_1512 * _1512))) + 1.0f) * 0.025f;
    if (!(_1506 <= 0.053333335f)) {
      if (!(_1506 >= 0.16f)) {
        _1532 = (((0.24f / _1505) + -0.5f) * _1523);
      } else {
        _1532 = 0.0f;
      }
    } else {
      _1532 = _1523;
    }
    _1533 = _1532 + 1.0f;
    _1534 = _1533 * _1477;
    _1535 = _1533 * _1480;
    _1536 = _1533 * _1483;
    if (!and((_1534 == _1535), (_1535 == _1536))) {
      _1543 = ((_1534 * 2.0f) - _1535) - _1536;
      _1546 = ((_1480 - _1483) * 1.7320508f) * _1533;
      _1548 = atan(_1546 / _1543);
      _1551 = (_1543 < 0.0f);
      _1552 = (_1543 == 0.0f);
      _1553 = (_1546 >= 0.0f);
      _1554 = (_1546 < 0.0f);
      _1563 = select(and(_1553, _1552), 90.0f, select(and(_1554, _1552), -90.0f, (select(and(_1554, _1551), (_1548 + -3.1415927f), select(and(_1553, _1551), (_1548 + 3.1415927f), _1548)) * 57.295776f)));
      if (_1563 < 0.0f) {
        _1568 = (_1563 + 360.0f);
      } else {
        _1568 = _1563;
      }
    } else {
      _1568 = 0.0f;
    }
    _1570 = min(max(_1568, 0.0f), 360.0f);
    if (_1570 < -180.0f) {
      _1579 = (_1570 + 360.0f);
    } else {
      if (_1570 > 180.0f) {
        _1579 = (_1570 + -360.0f);
      } else {
        _1579 = _1570;
      }
    }
    _1583 = saturate(1.0f - abs(_1579 * 0.014814815f));  // [sem: expr_sat]
    _1587 = (_1583 * _1583) * (3.0f - (_1583 * 2.0f));
    _1593 = ((_1587 * _1587) * ((_1492 * 0.18f) * (0.03f - _1534))) + _1534;
    _1606 = log2(max(0.0f, mad(-0.21492857f, _1536, mad(-0.23651075f, _1535, (_1593 * 1.4514393f)))));
    _1607 = log2(max(0.0f, mad(-0.09967592f, _1536, mad(1.1762297f, _1535, (_1593 * -0.07655378f)))));
    _1608 = log2(max(0.0f, mad(0.9977163f, _1536, mad(-0.0060324497f, _1535, (_1593 * 0.008316148f)))));
    _1609 = _1606 * 0.30103f;
    _1610 = _1607 * 0.30103f;
    _1611 = _1608 * 0.30103f;
    _1613 = (_1606 * 0.2739373f) + 0.7790625f;
    _1615 = (_1607 * 0.2739373f) + 0.7790625f;
    _1617 = (_1608 * 0.2739373f) + 0.7790625f;
    _1654 = select((_1609 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1606 * 1.43712f)) + 1.0f)), _1613);
    _1655 = select((_1610 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1607 * 1.43712f)) + 1.0f)), _1615);
    _1656 = select((_1611 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1608 * 1.43712f)) + 1.0f)), _1617);
    _1672 = 1.0f - saturate(-0.78987026f - (_1606 * 0.9446112f));
    _1673 = 1.0f - saturate(-0.78987026f - (_1607 * 0.9446112f));
    _1674 = 1.0f - saturate(-0.78987026f - (_1608 * 0.9446112f));
    _1696 = max(0.0f, ((((_1672 * _1672) * (select((_1609 > -0.57039833f), (1.04f - (1.56f / (exp2((_1606 * 1.013354f) + 1.9201254f) + 1.0f))), _1613) - _1654)) * (3.0f - (_1672 * 2.0f))) + _1654));
    _1697 = max(0.0f, ((((_1673 * _1673) * (select((_1610 > -0.57039833f), (1.04f - (1.56f / (exp2((_1607 * 1.013354f) + 1.9201254f) + 1.0f))), _1615) - _1655)) * (3.0f - (_1673 * 2.0f))) + _1655));
    _1698 = max(0.0f, ((((_1674 * _1674) * (select((_1611 > -0.57039833f), (1.04f - (1.56f / (exp2((_1608 * 1.013354f) + 1.9201254f) + 1.0f))), _1617) - _1656)) * (3.0f - (_1674 * 2.0f))) + _1656));
    _1714 = ((mad(-0.06537104f, _1698, mad(1.4518155e-06f, _1697, (_1696 * 1.0653747f))) - _1696) * 0.6f) + _1696;
    _1715 = ((mad(-0.2036677f, _1698, mad(1.2036635f, _1697, (_1696 * -2.5716145e-07f))) - _1697) * 0.6f) + _1697;
    _1716 = ((mad(0.99999964f, _1698, mad(2.0954758e-08f, _1697, (_1696 * 1.8626451e-08f))) - _1698) * 0.6f) + _1698;
    _1730 = saturate(max(0.0f, mad(-0.010548528f, _1716, mad(1.1408027f, _1715, (_1714 * -0.13025719f)))));  // [sem: expr_sat]
    _1765 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_609.x * 1.70505f) - (_609.y * 0.62179f)) - (_609.z * 0.08326f)))) + _210))) * _214);
    _1766 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_609.y * 1.1408f) - (_609.x * 0.13026f)) - (_609.z * 0.01055f)))) + _211))) * _215);
    _1767 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_609.x * -0.024f) - (_609.y * 0.12897f)) + (_609.z * 1.15297f)))) + _212))) * _216);
    _1768 = dot(float3(_1765, _1766, _1767), float3(0.212671f, 0.71516f, 0.072169f));
    _1775 = ((_1765 - _1768) * _238) + _1768;
    _1778 = (lerp(_1768, _1766, _238)) * 3.0f;  // [sem: blended]
    _1779 = (lerp(_1768, _1767, _238)) * 3.0f;  // [sem: blended]
    _1782 = mad(-1.7106533e-05f, _1779, mad(0.00040110573f, _1778, (_1775 * 3.0009599f)));
    _1785 = mad(-2.34209e-05f, _1779, mad(0.9997657f, _1778, (_1775 * -6.0908147e-05f)));
    _1788 = mad(1.0005832f, _1779, mad(8.34018e-05f, _1778, (_1775 * 4.855916e-05f)));
    _1791 = mad(0.04736635f, _1788, mad(0.33951214f, _1785, (_1782 * 0.61319155f)));
    _1794 = mad(0.013450007f, _1788, mad(0.91633576f, _1785, (_1782 * 0.07020692f)));
    _1797 = mad(0.8696068f, _1788, mad(0.1095673f, _1785, (_1782 * 0.020618873f)));
    _1798 = dot(float3(_1791, _1794, _1797), float3(0.27222872f, 0.67408174f, 0.053689517f));
    _1802 = (_1791 / _1798) + -1.0f;
    _1803 = (_1794 / _1798) + -1.0f;
    _1804 = (_1797 / _1798) + -1.0f;
    _1813 = (1.0f - exp2((_1798 * _1798) * -4.0f)) * (1.0f - exp2(dot(float3(_1802, _1803, _1804), float3(_1802, _1803, _1804)) * -4.0f));
    _1829 = ((mad(-0.06368284f, _1797, mad(-0.3292913f, _1794, (_1791 * 1.3704128f))) - _1791) * _1813) + _1791;
    _1830 = ((mad(-0.010861567f, _1797, mad(1.0970908f, _1794, (_1791 * -0.08343426f))) - _1794) * _1813) + _1794;
    _1831 = ((mad(1.2036945f, _1797, mad(-0.098625645f, _1794, (_1791 * -0.02579326f))) - _1797) * _1813) + _1797;
    _1845 = ((mad(0.061360642f, _1831, mad(-4.5401976e-09f, _1830, (_1829 * 0.9386394f))) - _1829) * 0.6f) + _1829;
    _1846 = ((mad(0.1692059f, _1831, mad(0.8307942f, _1830, (_1829 * 6.775372e-08f))) - _1830) * 0.6f) + _1830;
    _1847 = (mad(-2.3283064e-10f, _1830, (_1829 * -9.313226e-10f)) * 0.6f) + _1831;
    _1850 = mad(0.16386905f, _1847, mad(0.14067869f, _1846, (_1845 * 0.6954522f)));
    _1853 = mad(0.095534325f, _1847, mad(0.8596711f, _1846, (_1845 * 0.04479458f)));
    _1856 = mad(1.0015007f, _1847, mad(0.00402521f, _1846, (_1845 * -0.005525883f)));
    _1860 = max(max(_1850, _1853), _1856);
    _1865 = (max(_1860, 1e-10f) - max(min(min(_1850, _1853), _1856), 1e-10f)) / max(_1860, 0.01f);
    _1878 = ((_1853 + _1850) + _1856) + (sqrt((((_1856 - _1853) * _1856) + ((_1853 - _1850) * _1853)) + ((_1850 - _1856) * _1850)) * 1.75f);
    _1879 = _1878 * 0.33333334f;
    _1880 = _1865 + -0.4f;
    _1881 = _1880 * 5.0f;
    _1885 = max((1.0f - abs(_1880 * 2.5f)), 0.0f);
    _1896 = ((((float)((int)((int)((int)(uint)((int)(_1881 > 0.0f))) - (int)((int)(uint)((int)(_1881 < 0.0f)))))) * (1.0f - (_1885 * _1885))) + 1.0f) * 0.025f;
    if (!(_1879 <= 0.053333335f)) {
      if (!(_1879 >= 0.16f)) {
        _1905 = (((0.24f / _1878) + -0.5f) * _1896);
      } else {
        _1905 = 0.0f;
      }
    } else {
      _1905 = _1896;
    }
    _1906 = _1905 + 1.0f;
    _1907 = _1906 * _1850;
    _1908 = _1906 * _1853;
    _1909 = _1906 * _1856;
    if (!and((_1907 == _1908), (_1908 == _1909))) {
      _1916 = ((_1907 * 2.0f) - _1908) - _1909;
      _1919 = ((_1853 - _1856) * 1.7320508f) * _1906;
      _1921 = atan(_1919 / _1916);
      _1924 = (_1916 < 0.0f);
      _1925 = (_1916 == 0.0f);
      _1926 = (_1919 >= 0.0f);
      _1927 = (_1919 < 0.0f);
      _1936 = select(and(_1926, _1925), 90.0f, select(and(_1927, _1925), -90.0f, (select(and(_1927, _1924), (_1921 + -3.1415927f), select(and(_1926, _1924), (_1921 + 3.1415927f), _1921)) * 57.295776f)));
      if (_1936 < 0.0f) {
        _1941 = (_1936 + 360.0f);
      } else {
        _1941 = _1936;
      }
    } else {
      _1941 = 0.0f;
    }
    _1943 = min(max(_1941, 0.0f), 360.0f);
    if (_1943 < -180.0f) {
      _1952 = (_1943 + 360.0f);
    } else {
      if (_1943 > 180.0f) {
        _1952 = (_1943 + -360.0f);
      } else {
        _1952 = _1943;
      }
    }
    _1956 = saturate(1.0f - abs(_1952 * 0.014814815f));  // [sem: expr_sat]
    _1960 = (_1956 * _1956) * (3.0f - (_1956 * 2.0f));
    _1966 = ((_1960 * _1960) * ((_1865 * 0.18f) * (0.03f - _1907))) + _1907;
    _1979 = log2(max(0.0f, mad(-0.21492857f, _1909, mad(-0.23651075f, _1908, (_1966 * 1.4514393f)))));
    _1980 = log2(max(0.0f, mad(-0.09967592f, _1909, mad(1.1762297f, _1908, (_1966 * -0.07655378f)))));
    _1981 = log2(max(0.0f, mad(0.9977163f, _1909, mad(-0.0060324497f, _1908, (_1966 * 0.008316148f)))));
    _1982 = _1979 * 0.30103f;
    _1983 = _1980 * 0.30103f;
    _1984 = _1981 * 0.30103f;
    _1986 = (_1979 * 0.2739373f) + 0.7790625f;
    _1988 = (_1980 * 0.2739373f) + 0.7790625f;
    _1990 = (_1981 * 0.2739373f) + 0.7790625f;
    _2027 = select((_1982 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1979 * 1.43712f)) + 1.0f)), _1986);
    _2028 = select((_1983 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1980 * 1.43712f)) + 1.0f)), _1988);
    _2029 = select((_1984 < -0.25171694f), (1.1f / (exp2(-1.2016989f - (_1981 * 1.43712f)) + 1.0f)), _1990);
    _2045 = 1.0f - saturate(-0.78987026f - (_1979 * 0.9446112f));
    _2046 = 1.0f - saturate(-0.78987026f - (_1980 * 0.9446112f));
    _2047 = 1.0f - saturate(-0.78987026f - (_1981 * 0.9446112f));
    _2069 = max(0.0f, ((((_2045 * _2045) * (select((_1982 > -0.57039833f), (1.04f - (1.56f / (exp2((_1979 * 1.013354f) + 1.9201254f) + 1.0f))), _1986) - _2027)) * (3.0f - (_2045 * 2.0f))) + _2027));
    _2070 = max(0.0f, ((((_2046 * _2046) * (select((_1983 > -0.57039833f), (1.04f - (1.56f / (exp2((_1980 * 1.013354f) + 1.9201254f) + 1.0f))), _1988) - _2028)) * (3.0f - (_2046 * 2.0f))) + _2028));
    _2071 = max(0.0f, ((((_2047 * _2047) * (select((_1984 > -0.57039833f), (1.04f - (1.56f / (exp2((_1981 * 1.013354f) + 1.9201254f) + 1.0f))), _1990) - _2029)) * (3.0f - (_2047 * 2.0f))) + _2029));
    _2087 = ((mad(-0.06537104f, _2071, mad(1.4518155e-06f, _2070, (_2069 * 1.0653747f))) - _2069) * 0.6f) + _2069;
    _2088 = ((mad(-0.2036677f, _2071, mad(1.2036635f, _2070, (_2069 * -2.5716145e-07f))) - _2070) * 0.6f) + _2070;
    _2089 = ((mad(0.99999964f, _2071, mad(2.0954758e-08f, _2070, (_2069 * 1.8626451e-08f))) - _2071) * 0.6f) + _2071;
    _2103 = saturate(max(0.0f, mad(-0.010548528f, _2089, mad(1.1408027f, _2088, (_2087 * -0.13025719f)))));  // [sem: expr_sat]
    _2112 = max(max(_574, _984), max(max(_1357, _1730), _2103));
    _2119 = sqrt(saturate(min(min(min(_574, _984), min(min(_1357, _1730), _2103)), (1.0f - _2112)) * (1.0f / _2112))) * (-1.0f / (((1.0f - _586) * 8.0f) + (_586 * 5.0f)));
    _2122 = 1.0f / ((_2119 * 4.0f) + 1.0f);
    // [sem: expr_sat]
    _2145 = saturate(((_2119 * (((saturate(max(0.0f, mad(-0.08325848f, _1343, mad(-0.6217906f, _1342, (_1341 * 1.7050515f))))) + saturate(max(0.0f, mad(-0.08325848f, _970, mad(-0.6217906f, _969, (_968 * 1.7050515f)))))) + saturate(max(0.0f, mad(-0.08325848f, _1716, mad(-0.6217906f, _1715, (_1714 * 1.7050515f)))))) + saturate(max(0.0f, mad(-0.08325848f, _2089, mad(-0.6217906f, _2088, (_2087 * 1.7050515f))))))) + _573) * _2122);
    _2146 = saturate(((_2119 * (((_1357 + _984) + _1730) + _2103)) + _574) * _2122);  // [sem: expr_sat]
    // [sem: expr_sat]
    _2147 = saturate(((_2119 * (((saturate(max(0.0f, mad(1.1529719f, _1343, mad(-0.12896876f, _1342, (_1341 * -0.024003278f))))) + saturate(max(0.0f, mad(1.1529719f, _970, mad(-0.12896876f, _969, (_968 * -0.024003278f)))))) + saturate(max(0.0f, mad(1.1529719f, _1716, mad(-0.12896876f, _1715, (_1714 * -0.024003278f)))))) + saturate(max(0.0f, mad(1.1529719f, _2089, mad(-0.12896876f, _2088, (_2087 * -0.024003278f))))))) + _575) * _2122);
  } else {
    _2145 = _573;  // [sem: expr_sat]
    _2146 = _574;  // [sem: expr_sat]
    _2147 = _575;  // [sem: expr_sat]
  }
  _2152 = _etcParams.w;
  _2154 = 1.0f - abs(_2152);
  _2158 = saturate(_2152);  // [sem: _2152_sat]
  _2159 = (_2154 * saturate(_2145)) + _2158;
  _2160 = (_2154 * saturate(_2146)) + _2158;
  _2161 = (_2154 * saturate(_2147)) + _2158;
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
  _2295 = saturate(1.0f - ((_2287 * _2274) * dot(float2(_2290, _2291), float2(_2290, _2291))));  // [sem: expr_sat]
  _2300 = _viewDir.w;
  _2304 = and((!(SV_Position.y < _2300)), (!(SV_Position.y >= (_178 - _2300))));
  SV_Target.x = select(_2304, (_2295 * exp2(log2(saturate(mad(_2202, _2198, mad(_2201, _2197, (_2200 * _2196))))) * _2228)), 0.0f);
  SV_Target.y = select(_2304, (_2295 * exp2(log2(saturate(mad(_2206, _2198, mad(_2205, _2197, (_2204 * _2196))))) * _2228)), 0.0f);
  SV_Target.z = select(_2304, (_2295 * exp2(log2(saturate(mad(_2210, _2198, mad(_2209, _2197, (_2208 * _2196))))) * _2228)), 0.0f);
  SV_Target.w = _106;
  return SV_Target;
}
