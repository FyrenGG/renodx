struct PostProcessAbyssEnterIntro_CDStruct {
  float _cubeScale;
  float _cameraSpeed;
  float _cameraSinIntensity;
  float3 _screenFadeColor;
  float _screenFadeRatio;
  float3 _fogColor;
  float3 _ambientColor;
  float3 _mainTintColor;
  float3 _waveColor;
  float3 _globalColor;
  float3 _lightColor;
  float3 _centerGlowColor;
  float _centerGlowRadius;
  float _stardustIntensity;
  float _stardustDensity;
  float _particleIntensity;
  float _particleEmissionWidth;
  float _anamorphicIntensity;
  float _anamorphicWidth;
  float _largeHalo;
  float _largeHaloIntensity;
  float _middleHaloIntensity;
  float _blubIntensity;
  float _streakGlowIntensity;
  float _centerpoint;
  float _tunnelTotal;
  float _cameraFov;
  float _cubeDistance;
  uint _screenWarpTex;
  float _screenWarpRatio;
  float _edgeFlowSpeed;
  float _cubeMinScale;
  float _borderRatio;
  float _borderWidth;
  float _borderSmoothness;
  uint _borderColor;
  float _fadeRatio;
};


Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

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

cbuffer __3__1__0__0__PostProcessSizeConstant : register(b1, space1) {
  float4 _srcTargetSizeAndInv : packoffset(c000.x);
  float4 _destTargetSizAndInv : packoffset(c001.x);
};

cbuffer __3__1__0__0__PostProcessMaterialIndex : register(b2, space1) {
  int _materialIndex : packoffset(c000.x);
  int _passIndex : packoffset(c000.y);
};

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b45, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};

struct BindlessParameters_PostProcessAbyssEnterIntro_CD {
  PostProcessAbyssEnterIntro_CDStruct BindlessParameters_PostProcessAbyssEnterIntro_CD;
};

typedef BindlessParameters_PostProcessAbyssEnterIntro_CD BindlessParameters_PostProcessAbyssEnterIntro_CD_t;
ConstantBuffer<BindlessParameters_PostProcessAbyssEnterIntro_CD_t> BindlessParameters_PostProcessAbyssEnterIntro_CD[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _21;
  float _23;
  float _24;
  float _25;
  float _26;
  float4 _29;
  float _39;
  float _40;
  float _41;
  int _69;
  float _76;
  float _77;
  int _78;
  float _85;
  float _86;
  int _87;
  float _94;
  float _95;
  float _97;
  float _98;
  float _106;
  float _107;
  float _108;
  float _110;
  float _112;
  float _113;
  float _115;
  float _120;
  float _122;
  float _123;
  float _126;
  float _127;
  float _128;
  float _131;
  float _137;
  float _139;
  float _140;
  float _143;
  float _144;
  float _146;
  float _147;
  float _148;
  float _149;
  float _151;
  float _152;
  float _153;
  float _157;
  float _162;
  float _163;
  float _167;
  float _168;
  float _169;
  float _171;
  float _172;
  float _173;
  float _174;
  float _177;
  float _178;
  float _179;
  float _181;
  float _184;
  int _185;
  float _192;
  float _193;
  float _194;
  float _195;
  float _196;
  float _197;
  float _198;
  float _199;
  float _200;
  float _201;
  float _202;
  float _218;
  float _219;
  float _220;
  float _221;
  float _223;
  float _224;
  float _225;
  float _240;
  float _241;
  float _242;
  float _243;
  float _244;
  float _245;
  float _246;
  float _247;
  float _248;
  float _249;
  float _250;
  float _251;
  float _252;
  int _253;
  float _350;
  float _351;
  float _352;
  float _353;
  float _354;
  float _355;
  float _356;
  float _388;
  float _389;
  float _390;
  float _392;
  float _393;
  float _394;
  float _454;
  float _455;
  float _456;
  float _457;
  float _458;
  float _459;
  float _460;
  int _461;
  float _538;
  float _864;
  float _865;
  float _866;
  float _867;
  float _868;
  float _869;
  float _870;
  int _871;
  float _948;
  float _1052;
  float _1261;
  float _1262;
  float _1263;
  float _1264;
  float _1387;
  float _1448;
  float _1449;
  float _1450;
  float _2069;
  float _2274;
  float _2275;
  float _2276;
  float _2369;
  float _2370;
  float _2371;
  float _2425;
  float _2426;
  float _2427;
  float _2446;
  float _2447;
  float _2448;
  float _2478;
  float _2479;
  float _2480;
  float _2494;
  float _2495;
  float _2496;
  float _263;
  float _264;
  float _265;
  float _267;
  float _268;
  float _288;
  float _290;
  float _292;
  float _293;
  float _297;
  float _298;
  float _299;
  float _319;
  float _324;
  float _328;
  float _333;
  float _335;
  float _336;
  float _337;
  float _338;
  float _339;
  float _344;
  float _345;
  float _346;
  float _347;
  float _370;
  float _372;
  float _374;
  float _378;
  float _379;
  float _380;
  float _381;
  float _382;
  float _383;
  int _384;
  int _395;
  float _402;
  float _403;
  int _404;
  float _411;
  float _412;
  int _413;
  float _420;
  float _421;
  int _422;
  float _429;
  float _430;
  float _431;
  float _432;
  float _433;
  float _446;
  float _451;
  float _464;
  float _465;
  float _466;
  float _480;
  float _482;
  float _484;
  float _485;
  float _488;
  float _493;
  float _494;
  float _504;
  float _505;
  float _506;
  float _510;
  float _516;
  bool _531;
  float _534;
  float _541;
  float _544;
  float _546;
  float _548;
  float _550;
  float _551;
  float _552;
  float _554;
  float _559;
  float _562;
  float _563;
  float _564;
  float _571;
  float _574;
  float _575;
  float _576;
  float _577;
  float _578;
  float _579;
  float _580;
  float _584;
  float _585;
  float _586;
  float _590;
  float _591;
  float _592;
  float _597;
  float _599;
  float _619;
  float _621;
  float _623;
  float _625;
  float _629;
  float _630;
  float _631;
  float _632;
  float _633;
  float _634;
  int _635;
  float _670;
  float _672;
  float _673;
  float _674;
  float _675;
  float _676;
  float _678;
  float _681;
  float _683;
  float _686;
  float _687;
  float _688;
  float _689;
  float _691;
  float _694;
  float _696;
  float _699;
  float _703;
  float _704;
  float _705;
  int _706;
  float _713;
  float _714;
  float _715;
  float _716;
  float _717;
  float _718;
  float _720;
  float _726;
  int _727;
  float _734;
  float _735;
  float _736;
  float _737;
  float _738;
  float _739;
  float _764;
  float _768;
  float _769;
  float _770;
  float _772;
  float _773;
  float _774;
  float _775;
  float _781;
  float _782;
  float _789;
  float _790;
  float _791;
  float _793;
  float _806;
  float _809;
  float _813;
  float _820;
  float _821;
  float _822;
  float _823;
  float _824;
  float _825;
  float _826;
  float _827;
  float _828;
  float _844;
  float _845;
  float _846;
  float _874;
  float _875;
  float _876;
  float _890;
  float _892;
  float _894;
  float _895;
  float _898;
  float _903;
  float _904;
  float _914;
  float _915;
  float _916;
  float _920;
  float _926;
  bool _941;
  float _944;
  float _951;
  float _954;
  float _956;
  float _958;
  float _960;
  float _961;
  float _962;
  float _964;
  float _969;
  float _973;
  float _974;
  float _985;
  float _986;
  float _987;
  float _988;
  float _989;
  float _990;
  float _994;
  float _995;
  float _996;
  float _1007;
  float _1009;
  float _1029;
  float _1031;
  float _1033;
  float _1035;
  float _1039;
  float _1040;
  float _1041;
  float _1042;
  float _1043;
  float _1044;
  int _1045;
  int _1053;
  float _1060;
  float _1061;
  float _1062;
  float _1063;
  float _1064;
  float _1065;
  float _1090;
  float _1092;
  float _1098;
  int _1099;
  float _1106;
  float _1107;
  float _1108;
  float _1109;
  float _1110;
  float _1111;
  float _1136;
  float _1137;
  int _1147;
  float _1154;
  float _1155;
  float _1156;
  float _1157;
  float _1158;
  float _1159;
  float _1184;
  int _1188;
  float _1195;
  float _1196;
  float _1197;
  float _1198;
  float _1199;
  float _1200;
  float _1226;
  float _1233;
  float _1238;
  float _1243;
  int _1265;
  float _1272;
  float _1273;
  float _1274;
  float _1275;
  float _1276;
  float _1277;
  float _1305;
  float _1315;
  float _1316;
  float _1317;
  int _1318;
  float _1325;
  float _1326;
  float _1327;
  float _1328;
  float _1329;
  float _1330;
  float _1356;
  int _1361;
  float _1368;
  float _1369;
  float _1370;
  float _1372;
  float _1373;
  float _1374;
  float _1375;
  float _1380;
  float _1392;
  float _1393;
  float _1394;
  float _1395;
  float _1396;
  float _1398;
  float _1400;
  float _1403;
  float _1405;
  float _1406;
  float _1411;
  float _1412;
  float _1425;
  float _1426;
  float _1429;
  float _1431;
  float _1432;
  float _1434;
  float _1438;
  float _1440;
  int _1454;
  float _1461;
  float _1462;
  float _1466;
  float _1477;
  float _1478;
  float _1483;
  float _1484;
  float _1485;
  float _1486;
  float _1490;
  float _1502;
  float _1506;
  float _1507;
  float _1508;
  float _1509;
  float _1510;
  float _1511;
  float _1512;
  float _1513;
  float _1514;
  float _1515;
  float _1519;
  float _1525;
  float _1526;
  float _1527;
  float _1536;
  float _1537;
  float _1538;
  float _1542;
  float _1564;
  float _1576;
  int _1577;
  float _1584;
  float _1585;
  float _1587;
  float _1591;
  float _1597;
  float _1601;
  float _1609;
  float _1612;
  float _1615;
  float _1617;
  float _1618;
  float _1619;
  float _1627;
  float _1633;
  float _1637;
  float _1645;
  float _1648;
  float _1651;
  float _1653;
  float _1654;
  float _1655;
  float _1663;
  float _1669;
  float _1673;
  float _1681;
  float _1684;
  float _1688;
  float _1689;
  float _1692;
  float _1696;
  float _1700;
  float _1703;
  float _1707;
  float _1719;
  float _1724;
  float _1735;
  float _1739;
  float _1745;
  float _1749;
  float _1750;
  float _1751;
  float _1755;
  float _1758;
  float _1766;
  float _1769;
  float _1771;
  bool _1774;
  bool _1775;
  bool _1776;
  bool _1777;
  float _1785;
  float _1796;
  int _1801;
  float _1808;
  float _1809;
  int _1822;
  float _1829;
  float _1830;
  float _1833;
  int _1837;
  float _1844;
  float _1845;
  int _1846;
  float _1853;
  float _1854;
  float _1855;
  float _1858;
  float _1864;
  float _1869;
  float _1879;
  float _1881;
  float _1887;
  int _1909;
  float _1916;
  float _1917;
  float _1925;
  float _1927;
  float _1931;
  float _1932;
  float _1933;
  int _1934;
  float _1941;
  float _1942;
  int _1943;
  float _1950;
  float _1951;
  float _1957;
  float _1960;
  float _1961;
  int _1968;
  int _1975;
  int _1976;
  float _1979;
  float _1982;
  float _1984;
  float _2013;
  float _2014;
  int _2018;
  float _2025;
  float _2026;
  float _2027;
  float _2034;
  float _2035;
  float _2036;
  int _2037;
  float _2044;
  float _2045;
  float _2046;
  float _2053;
  float _2054;
  float _2055;
  uint _2056;
  float _2058;
  float _2071;
  bool _2072;
  float _2075;
  float _2077;
  float _2078;
  float _2101;
  float _2102;
  float _2103;
  float _2105;
  float _2106;
  float _2107;
  float _2109;
  float _2110;
  float _2111;
  float _2127;
  float _2128;
  float _2129;
  float _2130;
  float _2131;
  float _2138;
  float _2139;
  float _2140;
  float _2159;
  float _2160;
  float _2161;
  float _2162;
  float _2163;
  float _2164;
  float _2165;
  float _2166;
  float _2167;
  float _2213;
  float _2214;
  float _2215;
  float _2216;
  float _2217;
  float _2218;
  float _2219;
  float _2221;
  int _2223;
  float _2227;
  float _2236;
  float _2237;
  float _2238;
  float _2239;
  float _2245;
  float _2248;
  float _2255;
  float _2256;
  float _2257;
  float _2286;
  float _2311;
  float _2312;
  float _2313;
  float _2332;
  float _2333;
  float _2334;
  float _2335;
  float _2338;
  float _2340;
  float _2344;
  float _2345;
  float _2346;
  float _2347;
  float _2349;
  float _2352;
  float _2372;
  float _2373;
  float _2377;
  float _2381;
  float _2382;
  float _2383;
  float _2384;
  float _2386;
  float _2387;
  float _2388;
  float _2390;
  float _2391;
  float _2392;
  float _2394;
  float _2395;
  float _2396;
  float _2409;
  float _2414;
  float _2436;
  float _2437;
  float _2441;
  float _2449;
  float _2484;
  float _2485;
  float _2489;
  float _2506;
  float _2507;
  float _2508;
  int __loop_jump_target = -1;
  _21 = _materialIndex;
  _23 = _srcTargetSizeAndInv.x;
  _24 = _23 * TEXCOORD.x;
  _25 = _srcTargetSizeAndInv.y;
  _26 = _25 * TEXCOORD.y;
  _29 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _39 = (pow(_29.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _40 = (pow(_29.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _41 = (pow(_29.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _69 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _76 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_69 < (uint)170000), _69, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._cameraSpeed;
  _77 = WaveReadLaneFirst(_76);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _78 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _85 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_78 < (uint)170000), _78, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._cameraSinIntensity;
  _86 = WaveReadLaneFirst(_85);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _87 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _94 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_87 < (uint)170000), _87, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._cameraFov;
  _95 = WaveReadLaneFirst(_94);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _97 = _srcTargetSizeAndInv.x;
  _98 = _srcTargetSizeAndInv.y;
  _106 = _time.x;
  _107 = _106 * _77;
  _108 = _107 + -1.0f;
  _110 = sin(_106 * 0.1f);
  _112 = (_110 + 3.0f) + _107;
  _113 = _107 * 0.1308997f;
  _115 = sin(_113 + 1.7f);
  _120 = _108 * 0.1308997f;
  _122 = sin(_120 + 1.7f);
  _123 = _122 * _86;
  _126 = _123 * 2.0f;
  _127 = (cos(_120) * _86) * _123;
  _128 = _112 * 0.1308997f;
  _131 = sin(_128 + 1.7f) * _86;
  _137 = _131 - sin(_106 * 0.001f);
  _139 = ((cos(_128) * _86) * _131) + -1.0f;
  _140 = 3.1415927f / _95;
  _143 = (_86 * 2.0f) * (_115 - _122);
  _144 = (((_86 * _86) * _115) * cos(_113)) - _127;
  _146 = rsqrt(dot(float3(_143, _144, 1.0f), float3(_143, _144, 1.0f)));  // [sem: invLength]
  _147 = _146 * _143;
  _148 = _146 * _144;
  _149 = -0.0f - _147;
  _151 = rsqrt(dot(float3(_146, 0.0f, _149), float3(_146, 0.0f, _149)));  // [sem: invLength]
  _152 = _151 * _146;
  _153 = _151 * _149;
  _157 = _140 * ((_24 - (_97 * 0.5f)) / _98);
  _162 = _140 * ((_26 - (_98 * 0.5f)) / _98);
  _163 = _148 * _162;
  _167 = ((_152 * _157) + _147) + (_153 * _163);
  _168 = (((_152 * _146) - (_153 * _147)) * _162) + _148;
  _169 = ((_153 * _157) + _146) - (_152 * _163);
  _171 = rsqrt(dot(float3(_167, _168, _169), float3(_167, _168, _169)));  // [sem: invLength]
  _172 = _167 * _171;
  _173 = _168 * _171;
  _174 = _169 * _171;
  _177 = sin(-0.0f - _123) * 0.4f;
  _178 = cos(_177);
  _179 = sin(_177);
  _181 = mad(_179, _173, (_172 * _178));
  _184 = mad(_178, _173, (-0.0f - (_179 * _172)));
  _185 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _192 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_185 < (uint)170000), _185, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._stardustDensity;
  _193 = WaveReadLaneFirst(_192);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _194 = _123 * 2.6666667f;
  _195 = _127 * 1.3333334f;
  _196 = _108 * 1.3333334f;
  _197 = floor(_194);
  _198 = floor(_195);
  _199 = floor(_196);
  _200 = 1.0f / _181;
  _201 = 1.0f / _184;
  _202 = 1.0f / _174;
  _218 = (float)((int)((int)((int)(uint)((int)(_181 > 0.0f))) - (int)((int)(uint)((int)(_181 < 0.0f)))));
  _219 = (float)((int)((int)((int)(uint)((int)(_184 > 0.0f))) - (int)((int)(uint)((int)(_184 < 0.0f)))));
  _220 = (float)((int)((int)((int)(uint)((int)(_174 > 0.0f))) - (int)((int)(uint)((int)(_174 < 0.0f)))));
  _221 = _193 * 30.0f;
  _223 = _218 * 0.5f;
  _224 = _219 * 0.5f;
  _225 = _220 * 0.5f;
  if (_221 > 0.0f) {
    _240 = _197;
    _241 = _198;
    _242 = _199;
    _243 = (_200 * (((0.5f - _194) + _223) + _197));
    _244 = (_201 * (((0.5f - _195) + _224) + _198));
    _245 = (_202 * (((0.5f - _196) + _225) + _199));
    _246 = 0.0f;
    _247 = 0.0f;
    _248 = 0.0f;
    _249 = 0.0f;
    _250 = 0.0f;
    _251 = 0.0f;
    _252 = 0.0f;
    _253 = 0;
    while(true) {
      _350 = _246;
      _351 = _247;
      _352 = _248;
      _353 = _249;
      _354 = _250;
      _355 = _251;
      _356 = _252;
      _263 = frac(sin(dot(float3(_240, _241, _242), float3(127.1f, 311.7f, 74.7f))) * 43758.547f);
      _264 = frac(sin(dot(float3(_240, _241, _242), float3(269.5f, 183.3f, 246.1f))) * 43758.547f);
      _265 = frac(sin(dot(float3(_240, _241, _242), float3(113.5f, 271.9f, 124.6f))) * 43758.547f);
      _267 = _time.x;
      _268 = _267 * _263;
      _288 = (_240 - _194) + min(max(((cos(_268 + _263) * 0.1f) + _263), 0.015f), 0.985f);
      _290 = (_241 - _195) + min(max(((cos(_268 + _264) * 0.1f) + _264), 0.015f), 0.985f);
      _292 = (_242 - _196) + min(max(((cos(_268 + _265) * 0.1f) + _265), 0.015f), 0.985f);
      _293 = dot(float3(_288, _290, _292), float3(_181, _184, _174));
      _297 = _288 - (_293 * _181);
      _298 = _290 - (_293 * _184);
      _299 = _292 - (_293 * _174);
      bool __branch_chain_239;
      if (!and((_293 > 0.0f), ((_293 * 0.75f) < 50.0f))) {
        _350 = _246;
        _351 = _247;
        _352 = _248;
        _353 = _249;
        _354 = _250;
        _355 = _251;
        _356 = _252;
        __branch_chain_239 = true;
      } else {
        _319 = saturate((sqrt(((_297 * _297) + (_298 * _298)) + (_299 * _299)) + -0.0075f) * 133.33334f);  // [sem: expr_sat]
        _324 = 1.0f - ((_319 * _319) * (3.0f - (_319 * 2.0f)));
        _328 = saturate((_293 - _221) / (-0.0f - _221));  // [sem: expr_sat]
        _333 = ((_328 * _328) * (3.0f - (_328 * 2.0f))) * _324;
        _335 = _324 * (_333 / _293);
        _336 = _335 * ((_246 * 0.4f) + 0.6f);
        _337 = _335 * ((_247 * 0.4f) + 0.6f);
        _338 = _335 * ((_248 * 0.4f) + 0.6f);
        _339 = 1.0f - _252;
        _344 = (_336 * _339) + _249;
        _345 = (_337 * _339) + _250;
        _346 = (_338 * _339) + _251;
        _347 = (_333 * _339) + _252;
        if (!(_347 > 0.99f)) {
          _350 = _336;
          _351 = _337;
          _352 = _338;
          _353 = _344;
          _354 = _345;
          _355 = _346;
          _356 = _347;
          __branch_chain_239 = true;
        } else {
          _388 = _344;
          _389 = _345;
          _390 = _346;
          __branch_chain_239 = false;
        }
      }
      if (__branch_chain_239) {
        _370 = (select((_244 < _243), 0.0f, 1.0f) * _218) * select((_245 < _243), 0.0f, 1.0f);
        _372 = (select((_243 < _244), 0.0f, 1.0f) * _219) * select((_245 < _244), 0.0f, 1.0f);
        _374 = (select((_243 < _245), 0.0f, 1.0f) * _220) * select((_244 < _245), 0.0f, 1.0f);
        _378 = (_370 * _200) + _243;
        _379 = (_372 * _201) + _244;
        _380 = (_374 * _202) + _245;
        _381 = _370 + _240;
        _382 = _372 + _241;
        _383 = _374 + _242;
        _384 = (int)(_253) + (int)(1);
        if (((float)((int)(_384))) < _221) {
          _240 = _381;
          _241 = _382;
          _242 = _383;
          _243 = _378;
          _244 = _379;
          _245 = _380;
          _246 = _350;
          _247 = _351;
          _248 = _352;
          _249 = _353;
          _250 = _354;
          _251 = _355;
          _252 = _356;
          _253 = _384;
          continue;
        } else {
          _388 = _353;
          _389 = _354;
          _390 = _355;
        }
      }
      _392 = _388;
      _393 = _389;
      _394 = _390;
      break;
    }
  } else {
    _392 = 0.0f;
    _393 = 0.0f;
    _394 = 0.0f;
  }
  _395 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _402 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_395 < (uint)170000), _395, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._stardustIntensity;
  _403 = WaveReadLaneFirst(_402);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _404 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _411 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_404 < (uint)170000), _404, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._cubeScale;
  _412 = WaveReadLaneFirst(_411);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _413 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _420 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_413 < (uint)170000), _413, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._cubeDistance;
  _421 = WaveReadLaneFirst(_420);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _422 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _429 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_422 < (uint)170000), _422, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._cubeMinScale;
  _430 = WaveReadLaneFirst(_429);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _431 = floor(_126);
  _432 = floor(_127);
  _433 = floor(_108);
  _446 = _430 * 0.25f;
  _451 = (max(abs(_412), abs(_446)) + 1.0f) * 1.75f;
  _454 = _431;
  _455 = _432;
  _456 = _433;
  _457 = ((((0.5f - _126) + _223) + _431) * _200);
  _458 = ((((0.5f - _127) + _224) + _432) * _201);
  _459 = ((((1.5f - _107) + _225) + _433) * _202);
  _460 = 0.0f;
  _461 = 0;
  int __loop_exit_453 = -1;
  while(true) {
    if (_460 > (_451 + 1e+30f)) {
      _1261 = 0.0f;
      _1262 = 0.0f;
      _1263 = 0.0f;
      _1264 = 50.0f;
    } else {
      _464 = _454 * 0.35f;
      _465 = _455 * 0.35f;
      _466 = _456 * 0.35f;
      _480 = (_454 + -0.5f) + frac(sin(dot(float3(_464, _465, _466), float3(127.1f, 311.7f, 74.7f))) * 43758.547f);
      _482 = (_455 + -0.5f) + frac(sin(dot(float3(_464, _465, _466), float3(269.5f, 183.3f, 246.1f))) * 43758.547f);
      _484 = (_456 + -0.5f) + frac(sin(dot(float3(_464, _465, _466), float3(113.5f, 271.9f, 124.6f))) * 43758.547f);
      _485 = _484 * 0.1308997f;
      _488 = sin(_485 + 1.7f) * _86;
      _493 = _480 - (_488 * 2.0f);
      _494 = _482 - ((cos(_485) * _86) * _488);
      bool __defer_463_605 = false;
      if (abs(select((_494 < 0.0f), 0.5f, 0.0f) + _494) > 0.35f) {
        _504 = frac(_480 * 0.1031f);
        _505 = frac(_482 * 0.1031f);
        _506 = frac(_484 * 0.1031f);
        _510 = dot(float3(_504, _505, _506), float3((_505 + 19.19f), (_506 + 19.19f), (_504 + 19.19f)));
        _516 = frac(((_505 + _504) + (_510 * 2.0f)) * (_510 + _506));
        if (sqrt((_494 * _494) + (_493 * _493)) > (_421 - ((_516 * 6.0f) * exp2(log2(saturate(_459 * 0.015625f)) * 2.2f)))) {
          _531 = (_516 < 0.35f);
          if (!_531) {
            _534 = _time.x;
            _538 = ((_516 + _456) + _534);
          } else {
            _538 = 0.0f;
          }
          _541 = select(_531, 0.0f, ((_538 * 2.0f) + _455));
          _544 = min(max((_516 * 0.4f), _446), _412);
          _546 = (_126 + -0.5f) - _480;
          _548 = (_127 + -0.5f) - _482;
          _550 = (_107 + -1.5f) - _484;
          _551 = cos(_538);
          _552 = sin(_538);
          _554 = mad(_552, _548, (_551 * _550));
          _559 = mad(_552, _184, (_551 * _174));
          _562 = mad(_551, _184, (-0.0f - (_174 * _552)));
          _563 = cos(_541);
          _564 = sin(_541);
          _571 = mad(_564, _559, (_563 * _181));
          _574 = mad(_563, _559, (-0.0f - (_181 * _564)));
          _575 = 1.0f / _571;
          _576 = 1.0f / _562;
          _577 = 1.0f / _574;
          _578 = _575 * mad(_564, _554, (_563 * _546));
          _579 = _576 * mad(_551, _548, (-0.0f - (_550 * _552)));
          _580 = _577 * mad(_563, _554, (-0.0f - (_546 * _564)));
          _584 = abs(_575) * _544;
          _585 = abs(_576) * _544;
          _586 = abs(_577) * _544;
          _590 = (-0.0f - _578) - _584;
          _591 = (-0.0f - _579) - _585;
          _592 = (-0.0f - _580) - _586;
          _597 = max(max(_590, _591), _592);
          _599 = min(min((_584 - _578), (_585 - _579)), (_586 - _580));
          if (and((_597 > 0.0f), and((!(_599 < 0.0f)), (!(_597 > _599))))) {
            __loop_exit_453 = 0;
            break;
          } else {
            __defer_463_605 = true;
          }
        } else {
          __defer_463_605 = true;
        }
      } else {
        __defer_463_605 = true;
      }
      if (__defer_463_605) {
        _619 = min(min(_457, _458), _459);
        _621 = (select((_458 < _457), 0.0f, 1.0f) * _218) * select((_459 < _457), 0.0f, 1.0f);
        _623 = (select((_457 < _458), 0.0f, 1.0f) * _219) * select((_459 < _458), 0.0f, 1.0f);
        _625 = (select((_457 < _459), 0.0f, 1.0f) * _220) * select((_458 < _459), 0.0f, 1.0f);
        _629 = (_621 * _200) + _457;
        _630 = (_623 * _201) + _458;
        _631 = (_625 * _202) + _459;
        _632 = _621 + _454;
        _633 = _623 + _455;
        _634 = _625 + _456;
        _635 = (int)(_461) + (int)(1);
        if ((int)_635 < (int)64) {
          _454 = _632;
          _455 = _633;
          _456 = _634;
          _457 = _629;
          _458 = _630;
          _459 = _631;
          _460 = _619;
          _461 = _635;
          continue;
        } else {
          _1261 = 0.0f;
          _1262 = 0.0f;
          _1263 = 0.0f;
          _1264 = 50.0f;
        }
      }
    }
    __loop_exit_453 = 1;
    break;
    break;
  }
  if (__loop_exit_453 == 0) {
    _670 = (select((_590 < _591), 0.0f, 1.0f) * ((float)((int)((int)((int)(uint)((int)(_571 < 0.0f))) - (int)((int)(uint)((int)(_571 > 0.0f))))))) * select((_590 < _592), 0.0f, 1.0f);
    _672 = (select((_591 < _590), 0.0f, 1.0f) * ((float)((int)((int)((int)(uint)((int)(_562 < 0.0f))) - (int)((int)(uint)((int)(_562 > 0.0f))))))) * select((_591 < _592), 0.0f, 1.0f);
    _673 = (select((_592 < _590), 0.0f, 1.0f) * ((float)((int)((int)((int)(uint)((int)(_574 < 0.0f))) - (int)((int)(uint)((int)(_574 > 0.0f))))))) * select((_592 < _591), 0.0f, 1.0f);
    _674 = -0.0f - _538;
    _675 = cos(_674);
    _676 = sin(_674);
    _678 = mad(_676, _672, (_675 * _673));
    _681 = mad(_675, _672, (-0.0f - (_673 * _676)));
    _683 = mad(_676, _681, (_678 * _675));
    _686 = mad(_675, _681, (-0.0f - (_676 * _678)));
    _687 = -0.0f - _541;
    _688 = cos(_687);
    _689 = sin(_687);
    _691 = mad(_689, _683, (_688 * _670));
    _694 = mad(_688, _683, (-0.0f - (_670 * _689)));
    _696 = mad(_689, _694, (_691 * _688));
    _699 = mad(_688, _694, (-0.0f - (_689 * _691)));
    _703 = (_597 * _181) + _126;
    _704 = (_597 * _184) + _127;
    _705 = (_597 * _174) + _108;
    _706 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _713 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_706 < (uint)170000), _706, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._lightColor.x;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _714 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_706 < (uint)170000), _706, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._lightColor.y;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _715 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_706 < (uint)170000), _706, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._lightColor.z;
    _716 = WaveReadLaneFirst(_713);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _717 = WaveReadLaneFirst(_714);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _718 = WaveReadLaneFirst(_715);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _720 = rsqrt(dot(float3(_716, _717, _718), float3(_716, _717, _718)));  // [sem: invLength]
    _726 = max(dot(float3((_720 * _716), (_720 * _717), (_720 * _718)), float3(_696, _686, _699)), 0.05f) * 0.01f;
    _727 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _734 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_727 < (uint)170000), _727, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._ambientColor.x;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _735 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_727 < (uint)170000), _727, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._ambientColor.y;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _736 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_727 < (uint)170000), _727, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._ambientColor.z;
    _737 = WaveReadLaneFirst(_734);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _738 = WaveReadLaneFirst(_735);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _739 = WaveReadLaneFirst(_736);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _764 = max(0.0f, _686);
    _768 = (_137 * 2.0f) - _703;
    _769 = _139 - _704;
    _770 = _112 - _705;
    _772 = rsqrt(dot(float3(_768, _769, _770), float3(_768, _769, _770)));  // [sem: invLength]
    _773 = _772 * _768;
    _774 = _772 * _769;
    _775 = _772 * _770;
    _781 = sqrt(((_768 * _768) + (_769 * _769)) + (_770 * _770));
    _782 = _781 * _781;
    _789 = -0.0f - _773;
    _790 = -0.0f - _774;
    _791 = -0.0f - _775;
    _793 = dot(float3(_789, _790, _791), float3(_696, _686, _699)) * 2.0f;
    _806 = _time.x;
    _809 = ((_806 * 8.0f) + _705) * 0.025f;
    _813 = frac(abs(_809));
    _820 = _703 - (_181 * 0.01f);
    _821 = _704 - (_184 * 0.01f);
    _822 = _705 - (_174 * 0.01f);
    _823 = floor(_820);
    _824 = floor(_821);
    _825 = floor(_822);
    _826 = 1.0f / _773;
    _827 = 1.0f / _774;
    _828 = 1.0f / _775;
    _844 = (float)((int)((int)((int)(uint)((int)(_773 > 0.0f))) - (int)((int)(uint)((int)(_773 < 0.0f)))));
    _845 = (float)((int)((int)((int)(uint)((int)(_774 > 0.0f))) - (int)((int)(uint)((int)(_774 < 0.0f)))));
    _846 = (float)((int)((int)((int)(uint)((int)(_775 > 0.0f))) - (int)((int)(uint)((int)(_775 < 0.0f)))));
    _864 = _823;
    _865 = _824;
    _866 = _825;
    _867 = (_826 * (((0.5f - _820) + (_844 * 0.5f)) + _823));
    _868 = (_827 * (((0.5f - _821) + (_845 * 0.5f)) + _824));
    _869 = (_828 * (((0.5f - _822) + (_846 * 0.5f)) + _825));
    _870 = 0.0f;
    _871 = 0;
    int __loop_exit_863 = -1;
    while(true) {
      if (_870 > (_781 + _451)) {
        _1052 = 1.0f;
      } else {
        _874 = _864 * 0.35f;
        _875 = _865 * 0.35f;
        _876 = _866 * 0.35f;
        _890 = (_864 + -0.5f) + frac(sin(dot(float3(_874, _875, _876), float3(127.1f, 311.7f, 74.7f))) * 43758.547f);
        _892 = (_865 + -0.5f) + frac(sin(dot(float3(_874, _875, _876), float3(269.5f, 183.3f, 246.1f))) * 43758.547f);
        _894 = (_866 + -0.5f) + frac(sin(dot(float3(_874, _875, _876), float3(113.5f, 271.9f, 124.6f))) * 43758.547f);
        _895 = _894 * 0.1308997f;
        _898 = sin(_895 + 1.7f) * _86;
        _903 = _890 - (_898 * 2.0f);
        _904 = _892 - ((cos(_895) * _86) * _898);
        bool __defer_873_1015 = false;
        if (abs(select((_904 < 0.0f), 0.5f, 0.0f) + _904) > 0.35f) {
          _914 = frac(_890 * 0.1031f);
          _915 = frac(_892 * 0.1031f);
          _916 = frac(_894 * 0.1031f);
          _920 = dot(float3(_914, _915, _916), float3((_915 + 19.19f), (_916 + 19.19f), (_914 + 19.19f)));
          _926 = frac(((_915 + _914) + (_920 * 2.0f)) * (_920 + _916));
          if (sqrt((_904 * _904) + (_903 * _903)) > (_421 - ((_926 * 6.0f) * exp2(log2(saturate(_869 * 0.015625f)) * 2.2f)))) {
            _941 = (_926 < 0.35f);
            if (!_941) {
              _944 = _time.x;
              _948 = ((_926 + _866) + _944);
            } else {
              _948 = 0.0f;
            }
            _951 = select(_941, 0.0f, ((_948 * 2.0f) + _865));
            _954 = min(max((_926 * 0.4f), _446), _412);
            _956 = (_820 + -0.5f) - _890;
            _958 = (_821 + -0.5f) - _892;
            _960 = (_822 + -0.5f) - _894;
            _961 = cos(_948);
            _962 = sin(_948);
            _964 = mad(_962, _958, (_961 * _960));
            _969 = mad(_962, _774, (_961 * _775));
            _973 = cos(_951);
            _974 = sin(_951);
            _985 = 1.0f / mad(_974, _969, (_973 * _773));
            _986 = 1.0f / mad(_961, _774, (-0.0f - (_775 * _962)));
            _987 = 1.0f / mad(_973, _969, (-0.0f - (_773 * _974)));
            _988 = _985 * mad(_974, _964, (_973 * _956));
            _989 = _986 * mad(_961, _958, (-0.0f - (_960 * _962)));
            _990 = _987 * mad(_973, _964, (-0.0f - (_956 * _974)));
            _994 = abs(_985) * _954;
            _995 = abs(_986) * _954;
            _996 = abs(_987) * _954;
            _1007 = max(max(((-0.0f - _988) - _994), ((-0.0f - _989) - _995)), ((-0.0f - _990) - _996));
            _1009 = min(min((_994 - _988), (_995 - _989)), (_996 - _990));
            if (and((_1007 > 0.0f), and((!(_1009 < 0.0f)), (!(_1007 > _1009))))) {
              __loop_exit_863 = 0;
              break;
            } else {
              __defer_873_1015 = true;
            }
          } else {
            __defer_873_1015 = true;
          }
        } else {
          __defer_873_1015 = true;
        }
        if (__defer_873_1015) {
          _1029 = min(min(_867, _868), _869);
          _1031 = (select((_868 < _867), 0.0f, 1.0f) * _844) * select((_869 < _867), 0.0f, 1.0f);
          _1033 = (select((_867 < _868), 0.0f, 1.0f) * _845) * select((_869 < _868), 0.0f, 1.0f);
          _1035 = (select((_867 < _869), 0.0f, 1.0f) * _846) * select((_868 < _869), 0.0f, 1.0f);
          _1039 = (_1031 * _826) + _867;
          _1040 = (_1033 * _827) + _868;
          _1041 = (_1035 * _828) + _869;
          _1042 = _1031 + _864;
          _1043 = _1033 + _865;
          _1044 = _1035 + _866;
          _1045 = (int)(_871) + (int)(1);
          if ((int)_1045 < (int)64) {
            _864 = _1042;
            _865 = _1043;
            _866 = _1044;
            _867 = _1039;
            _868 = _1040;
            _869 = _1041;
            _870 = _1029;
            _871 = _1045;
            continue;
          } else {
            _1052 = 1.0f;
          }
        }
      }
      __loop_exit_863 = 1;
      break;
      break;
    }
    if (__loop_exit_863 == 0) {
      _1052 = select((_1007 < _781), 0.0f, 1.0f);
    }
    _1053 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1060 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1053 < (uint)170000), _1053, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._globalColor.x;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1061 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1053 < (uint)170000), _1053, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._globalColor.y;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1062 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1053 < (uint)170000), _1053, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._globalColor.z;
    _1063 = WaveReadLaneFirst(_1060);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1064 = WaveReadLaneFirst(_1061);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1065 = WaveReadLaneFirst(_1062);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1090 = dot(float3(_773, _774, _775), float3(_696, _686, _699));
    _1092 = max(_1090, 0.05f) * (1.0f / ((_782 * 0.05f) + 1.0f));
    _1098 = 1.0f / ((_782 * 0.1f) + 1.0f);
    _1099 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1106 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1099 < (uint)170000), _1099, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._mainTintColor.x;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1107 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1099 < (uint)170000), _1099, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._mainTintColor.y;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1108 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1099 < (uint)170000), _1099, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._mainTintColor.z;
    _1109 = WaveReadLaneFirst(_1106);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1110 = WaveReadLaneFirst(_1107);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1111 = WaveReadLaneFirst(_1108);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1136 = max(_1090, 0.01f);
    _1137 = _1136 * _1098;
    _1147 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1154 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1147 < (uint)170000), _1147, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._mainTintColor.x;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1155 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1147 < (uint)170000), _1147, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._mainTintColor.y;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1156 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1147 < (uint)170000), _1147, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._mainTintColor.z;
    _1157 = WaveReadLaneFirst(_1154);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1158 = WaveReadLaneFirst(_1155);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1159 = WaveReadLaneFirst(_1156);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1184 = _1098 * exp2(log2(max(dot(float3((_789 - (_793 * _696)), (_790 - (_793 * _686)), (_791 - (_793 * _699))), float3((-0.0f - _181), (-0.0f - _184), (-0.0f - _174))), 0.0f)) * 100.0f);
    _1188 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1195 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1188 < (uint)170000), _1188, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._waveColor.x;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1196 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1188 < (uint)170000), _1188, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._waveColor.y;
    // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
    _1197 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1188 < (uint)170000), _1188, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._waveColor.z;
    _1198 = WaveReadLaneFirst(_1195);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1199 = WaveReadLaneFirst(_1196);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1200 = WaveReadLaneFirst(_1197);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
    _1226 = _1136 * (_1098 * 2.0f);
    _1233 = exp2(log2(_1184 * 0.3185468f) * 0.8333333f);
    _1238 = select(((select((_809 >= (-0.0f - _809)), _813, (-0.0f - _813)) * 40.0f) > 4.0f), 0.0f, 1.0f);
    _1243 = (_597 * 0.1f) + 1.0f;
    _1261 = (((((_764 * select((_737 < 0.04045f), (_737 * 0.07739938f), exp2(log2((_737 + 0.055f) * 0.94786733f) * 2.4f))) + _726) + (((_1137 * select((_1109 < 0.04045f), (_1109 * 0.07739938f), exp2(log2((_1109 + 0.055f) * 0.94786733f) * 2.4f))) + (_1092 * select((_1063 < 0.04045f), (_1063 * 0.07739938f), exp2(log2((_1063 + 0.055f) * 0.94786733f) * 2.4f)))) * _1052)) + (select((_1157 < 0.04045f), (_1157 * 0.07739938f), exp2(log2((_1157 + 0.055f) * 0.94786733f) * 2.4f)) * _1184)) + (((_1233 + (_1226 * select((_1198 < 0.04045f), (_1198 * 0.07739938f), exp2(log2((_1198 + 0.055f) * 0.94786733f) * 2.4f)))) * _1238) / _1243));
    _1262 = (((((_764 * select((_738 < 0.04045f), (_738 * 0.07739938f), exp2(log2((_738 + 0.055f) * 0.94786733f) * 2.4f))) + _726) + (((_1137 * select((_1110 < 0.04045f), (_1110 * 0.07739938f), exp2(log2((_1110 + 0.055f) * 0.94786733f) * 2.4f))) + (_1092 * select((_1064 < 0.04045f), (_1064 * 0.07739938f), exp2(log2((_1064 + 0.055f) * 0.94786733f) * 2.4f)))) * _1052)) + (select((_1158 < 0.04045f), (_1158 * 0.07739938f), exp2(log2((_1158 + 0.055f) * 0.94786733f) * 2.4f)) * _1184)) + (((_1233 + (_1226 * select((_1199 < 0.04045f), (_1199 * 0.07739938f), exp2(log2((_1199 + 0.055f) * 0.94786733f) * 2.4f)))) * _1238) / _1243));
    _1263 = (((((select((_739 < 0.04045f), (_739 * 0.07739938f), exp2(log2((_739 + 0.055f) * 0.94786733f) * 2.4f)) * _764) + _726) + (((_1137 * select((_1111 < 0.04045f), (_1111 * 0.07739938f), exp2(log2((_1111 + 0.055f) * 0.94786733f) * 2.4f))) + (_1092 * select((_1065 < 0.04045f), (_1065 * 0.07739938f), exp2(log2((_1065 + 0.055f) * 0.94786733f) * 2.4f)))) * _1052)) + (select((_1159 < 0.04045f), (_1159 * 0.07739938f), exp2(log2((_1159 + 0.055f) * 0.94786733f) * 2.4f)) * _1184)) + ((((_1226 * select((_1200 < 0.04045f), (_1200 * 0.07739938f), exp2(log2((_1200 + 0.055f) * 0.94786733f) * 2.4f))) + _1233) * _1238) / _1243));
    _1264 = _597;
  }
  _1265 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1272 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1265 < (uint)170000), _1265, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._fogColor.x;
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1273 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1265 < (uint)170000), _1265, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._fogColor.y;
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1274 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1265 < (uint)170000), _1265, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._fogColor.z;
  _1275 = WaveReadLaneFirst(_1272);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1276 = WaveReadLaneFirst(_1273);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1277 = WaveReadLaneFirst(_1274);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1305 = exp2(log2(_1264 * 0.02f) * 6.0f);
  _1315 = ((_1305 * (select((_1275 < 0.04045f), (_1275 * 0.07739938f), exp2(log2((_1275 + 0.055f) * 0.94786733f) * 2.4f)) - _1261)) + _1261) * 1.2f;
  _1316 = ((_1305 * (select((_1276 < 0.04045f), (_1276 * 0.07739938f), exp2(log2((_1276 + 0.055f) * 0.94786733f) * 2.4f)) - _1262)) + _1262) * 1.2f;
  _1317 = ((_1305 * (select((_1277 < 0.04045f), (_1277 * 0.07739938f), exp2(log2((_1277 + 0.055f) * 0.94786733f) * 2.4f)) - _1263)) + _1263) * 1.2f;
  _1318 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1325 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1318 < (uint)170000), _1318, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._centerGlowColor.x;
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1326 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1318 < (uint)170000), _1318, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._centerGlowColor.y;
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1327 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1318 < (uint)170000), _1318, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._centerGlowColor.z;
  _1328 = WaveReadLaneFirst(_1325);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1329 = WaveReadLaneFirst(_1326);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1330 = WaveReadLaneFirst(_1327);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1356 = _time.x;
  _1361 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1368 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1361 < (uint)170000), _1361, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._centerGlowRadius;
  _1369 = WaveReadLaneFirst(_1368);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1370 = _1369 * ((sin(_1356 * 5.0f) * 0.050000012f) + 0.95f);
  _1372 = (_123 - _137) * 2.0f;
  _1373 = _127 - _139;
  _1374 = -4.0f - _110;
  _1375 = dot(float3(_1372, _1373, _1374), float3(_181, _184, _174));
  _1380 = (_1375 * _1375) - (dot(float3(_1372, _1373, _1374), float3(_1372, _1373, _1374)) - (_1370 * _1370));
  if (!(_1380 < 0.0f)) {
    _1387 = ((-0.0f - _1375) - sqrt(_1380));
  } else {
    _1387 = 0.0f;
  }
  if (and((_1387 > 0.0f), (_1387 < _1264))) {
    _1392 = 50.0f / _1370;
    _1393 = _1372 / _1370;
    _1394 = _1373 / _1370;
    _1395 = _1374 / _1370;
    _1396 = dot(float3(_181, _184, _174), float3(_1393, _1394, _1395));
    _1398 = dot(float3(_1393, _1394, _1395), float3(_1393, _1394, _1395)) + -1.0f;
    _1400 = (_1396 * _1396) - _1398;
    if (!(_1400 < 0.0f)) {
      _1403 = sqrt(_1400);
      _1405 = (-0.0f - _1396) - _1403;
      _1406 = _1403 - _1396;
      if (!or((_1406 < 0.0f), (_1405 > _1392))) {
        _1411 = max(_1405, 0.0f);
        _1412 = min(_1406, _1392);
        _1425 = ((((-0.0f - _1398) - (_1412 * _1396)) + ((_1412 * _1412) * -0.33333334f)) * _1412) + (((((_1411 * 0.33333334f) + _1396) * _1411) + _1398) * _1411);
        _1426 = _1425 * 0.75f;
        if (_1426 > 0.0f) {
          _1429 = _1426 * _1426;
          _1431 = _1426 * (_1429 * _1429);
          _1432 = _1431 * _1431;
          _1434 = (_1432 * _1432) * 5.0f;
          _1438 = _1426 * _1425;
          _1440 = _1438 * 0.22500001f;
          _1448 = (((_1434 * select((_1328 < 0.04045f), (_1328 * 0.07739938f), exp2(log2((_1328 + 0.055f) * 0.94786733f) * 2.4f))) + _1315) + (_1438 * 0.075f));
          _1449 = (((_1434 * select((_1329 < 0.04045f), (_1329 * 0.07739938f), exp2(log2((_1329 + 0.055f) * 0.94786733f) * 2.4f))) + _1316) + _1440);
          _1450 = (((_1434 * select((_1330 < 0.04045f), (_1330 * 0.07739938f), exp2(log2((_1330 + 0.055f) * 0.94786733f) * 2.4f))) + _1317) + _1440);
        } else {
          _1448 = _1315;
          _1449 = _1316;
          _1450 = _1317;
        }
      } else {
        _1448 = _1315;
        _1449 = _1316;
        _1450 = _1317;
      }
    } else {
      _1448 = _1315;
      _1449 = _1316;
      _1450 = _1317;
    }
  } else {
    _1448 = _1315;
    _1449 = _1316;
    _1450 = _1317;
  }
  _1454 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1461 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1454 < (uint)170000), _1454, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._tunnelTotal;
  _1462 = WaveReadLaneFirst(_1461);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1466 = _403 * _193;
  _1477 = _srcTargetSizeAndInv.x;
  _1478 = _srcTargetSizeAndInv.y;
  _1483 = (_24 - (_1477 * 0.5f)) / _1478;
  _1484 = (_26 - (_1478 * 0.5f)) / _1478;
  _1485 = _1483 * 1.5f;
  _1486 = _1484 * 1.5f;
  _1490 = sqrt((_1486 * _1486) + (_1485 * _1485));
  _1502 = frac((sin((_1484 * 0.15f) + (_1483 * 25.5f)) * 10000.0f) * (abs(sin((_1484 * 19.5f) + _1485)) + 0.1f));
  _1506 = _time.x;
  _1507 = _1506 * 0.5f;
  _1508 = _1507 + (_1483 * 22.5f);
  _1509 = _1507 + (_1484 * 22.5f);
  _1510 = floor(_1508);
  _1511 = floor(_1509);
  _1512 = frac(_1508);
  _1513 = frac(_1509);
  _1514 = _1510 * 17.0f;
  _1515 = _1511 * 0.1f;
  _1519 = _1511 * 13.0f;
  _1525 = frac((sin(_1515 + _1514) * 10000.0f) * (abs(sin(_1519 + _1510)) + 0.1f));
  _1526 = _1510 + 1.0f;
  _1527 = _1526 * 17.0f;
  _1536 = frac((sin(_1527 + _1515) * 10000.0f) * (abs(sin(_1519 + _1526)) + 0.1f));
  _1537 = _1511 + 1.0f;
  _1538 = _1537 * 0.1f;
  _1542 = _1537 * 13.0f;
  _1564 = (_1512 * _1512) * (3.0f - (_1512 * 2.0f));
  // [sem: blended]
  _1576 = (lerp(_1525, _1536, _1564)) + (((_1513 * _1513) * (3.0f - (_1513 * 2.0f))) * (((frac((sin(_1538 + _1527) * 10000.0f) * (abs(sin(_1542 + _1526)) + 0.1f)) - _1536) * _1564) + ((frac((sin(_1538 + _1514) * 10000.0f) * (abs(sin(_1542 + _1510)) + 0.1f)) - _1525) * (1.0f - _1564))));
  _1577 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1584 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1577 < (uint)170000), _1577, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._anamorphicWidth;
  _1585 = WaveReadLaneFirst(_1584);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1587 = (_1585 * 0.9f) + 0.11f;
  _1591 = saturate((_1490 - _1587) / (-0.0f - _1587));  // [sem: expr_sat]
  _1597 = saturate((cos(_1485) * 0.4f) + -1.0f);  // [sem: expr_sat]
  _1601 = (_1597 * _1597) * (3.0f - (_1597 * 2.0f));
  _1609 = saturate(((abs(_1601 + _1486) + -0.04f) + abs(_1486 - _1601)) * -25.0f);  // [sem: expr_sat]
  _1612 = _1591 * _1609;
  _1615 = ((3.0f - (_1609 * 2.0f)) * (3.0f - (_1591 * 2.0f))) * (_1612 * _1612);
  _1617 = (_1585 * 0.5f) + 0.12f;
  _1618 = _1485 + -0.08f;
  _1619 = _1486 + 0.005f;
  _1627 = saturate((sqrt((_1619 * _1619) + (_1618 * _1618)) - _1617) / (-0.0f - _1617));  // [sem: expr_sat]
  _1633 = saturate((cos(_1618) * 0.4f) + -1.0f);  // [sem: expr_sat]
  _1637 = (_1633 * _1633) * (3.0f - (_1633 * 2.0f));
  _1645 = saturate(((abs(_1637 + _1619) + -0.018f) + abs(_1619 - _1637)) * -55.555557f);  // [sem: expr_sat]
  _1648 = _1627 * _1645;
  _1651 = ((3.0f - (_1645 * 2.0f)) * (3.0f - (_1627 * 2.0f))) * (_1648 * _1648);
  _1653 = (_1585 * 0.7f) + 0.13f;
  _1654 = _1485 + 0.09f;
  _1655 = _1486 + -0.005f;
  _1663 = saturate((sqrt((_1655 * _1655) + (_1654 * _1654)) - _1653) / (-0.0f - _1653));  // [sem: expr_sat]
  _1669 = saturate((cos(_1654) * 0.4f) + -1.0f);  // [sem: expr_sat]
  _1673 = (_1669 * _1669) * (3.0f - (_1669 * 2.0f));
  _1681 = saturate(((abs(_1673 + _1655) + -0.0143f) + abs(_1655 - _1673)) * -69.93007f);  // [sem: expr_sat]
  _1684 = _1663 * _1681;
  _1688 = _1483 * 2.25f;
  _1689 = _1484 * 2.25f;
  _1692 = (_1576 * 0.08f) + 0.15f;
  _1696 = saturate((abs(_1689) - _1692) / (-0.0f - _1692));  // [sem: expr_sat]
  _1700 = sqrt((_1689 * _1689) + (_1688 * _1688));
  _1703 = saturate((_1700 + -0.8f) * -0.7692308f);  // [sem: expr_sat]
  _1707 = _time.x;
  _1719 = max(0.9f, frac(frac((sin(_1707 * 8.55f) * 10000.0f) * (abs(sin(_1707 * 7.0f)) + 0.1f)))) * 0.08f;
  _1724 = saturate(((_1700 + -0.1f) - _1719) / (-0.120000005f - _1719));  // [sem: expr_sat]
  _1735 = saturate(((abs(_1688) * abs(_1484 * 1.6875f)) + -0.07f) * -5.882353f);  // [sem: expr_sat]
  _1739 = (_1696 * _1703) * _1735;
  _1745 = (((3.0f - (_1703 * 2.0f)) * (15.0f - (_1696 * 10.0f))) * (3.0f - (_1735 * 2.0f))) * (_1739 * _1739);
  _1749 = _1576 * -0.015f;
  _1750 = _1749 + (_1483 * 2.85f);
  _1751 = _1749 + (_1484 * 2.85f);
  _1755 = sqrt((_1750 * _1750) + (_1751 * _1751));
  _1758 = saturate((_1755 + -1.0f) * -1.4285715f);  // [sem: expr_sat]
  _1766 = saturate(((((_1758 * _1758) * _1755) * (3.0f - (_1758 * 2.0f))) + -0.1f) * 2.5f);  // [sem: expr_sat]
  _1769 = abs(_1485);
  _1771 = atan(_1486 / _1769);
  _1774 = (_1769 < 0.0f);
  _1775 = (_1769 == 0.0f);
  _1776 = (_1486 >= 0.0f);
  _1777 = (_1486 < 0.0f);
  _1785 = select(and(_1776, _1775), 1.5707964f, select(and(_1777, _1775), -1.5707964f, select(and(_1777, _1774), (_1771 + -3.1415927f), select(and(_1776, _1774), (_1771 + 3.1415927f), _1771))));
  _1796 = saturate(-0.0f - (_1490 + -1.0f));  // [sem: expr_sat]
  _1801 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1808 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1801 < (uint)170000), _1801, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._blubIntensity;
  _1809 = WaveReadLaneFirst(_1808);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1822 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1829 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1822 < (uint)170000), _1822, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._middleHaloIntensity;
  _1830 = WaveReadLaneFirst(_1829);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1833 = (((lerp(_1502, 1.0f, 0.97f)) * 0.9f) * exp2(log2(((abs(sin(_1785 * 0.8f)) + abs(sin(_1785 * 0.7f))) * 0.5f) * (((_1796 * _1796) * (3.0f - (_1796 * 2.0f))) - ((((_1766 * _1766) * 0.4f) * (3.0f - (_1766 * 2.0f))) * _1809))) * 2.5f)) * _1830;
  _1837 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1844 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1837 < (uint)170000), _1837, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._centerpoint;
  _1845 = WaveReadLaneFirst(_1844);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1846 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1853 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1846 < (uint)170000), _1846, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._streakGlowIntensity;
  _1854 = WaveReadLaneFirst(_1853);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1855 = (_1745 * _1745) * _1854;
  _1858 = ((_1724 * _1724) * (3.0f - (_1724 * 2.0f))) * _1845;
  _1864 = exp2(log2(_1858 * 1.2f) * 5.0f);
  _1869 = exp2(log2(_1858 * 1.1f) * 24.0f);
  _1879 = _1864 + (_1858 * 0.2f);
  _1881 = (_1855 * 0.049657132f) + (_1615 * 0.0100228265f);
  _1887 = (((3.0f - (_1681 * 2.0f)) * (3.0f - (_1663 * 2.0f))) * (_1684 * _1684)) + _1651;
  _1909 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1916 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1909 < (uint)170000), _1909, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._anamorphicIntensity;
  _1917 = WaveReadLaneFirst(_1916);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1925 = _exposure0.x;
  _1927 = 1.0f / max(0.001f, _1925);
  _1931 = max(0.0f, (_1927 * (((_1462 * saturate(_1448)) + ((_392 * 5.0f) * _1466)) + (_1917 * exp2(log2(((((_1881 + (_1651 * 0.033104755f)) + (((_1833 * 0.16689524f) + 0.033104755f) * _1833)) + _1869) + (_1879 * 0.07323897f)) * 2.0f))))));
  _1932 = max(0.0f, (_1927 * (((_1462 * saturate(_1449)) + ((_393 * 7.0f) * _1466)) + (_1917 * exp2(log2(((((_1881 + (_1887 * 0.033104755f)) + ((0.07323897f - (_1833 * 0.023238968f)) * _1833)) + _1869) + (_1879 * 0.21404113f)) * 2.0f))))));
  _1933 = max(0.0f, (_1927 * (((_1462 * saturate(_1450)) + ((_394 * 9.0f) * _1466)) + (_1917 * exp2(log2((((((((_1887 * 0.07323897f) + (_1615 * 0.033104755f)) + ((0.13286835f - (_1833 * 0.08286835f)) * _1833)) + (_1858 * 0.06370936f)) + (_1855 * 0.10985845f)) + (_1864 * 0.6038274f)) + _1869) * 2.0f))))));
  _1934 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1941 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1934 < (uint)170000), _1934, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._borderSmoothness;
  _1942 = WaveReadLaneFirst(_1941);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1943 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1950 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1943 < (uint)170000), _1943, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._borderWidth;
  _1951 = WaveReadLaneFirst(_1950);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1957 = (1.0f - _1951) * 0.5f;
  _1960 = max((abs(TEXCOORD.x + -0.5f) - _1957), 0.0f);
  _1961 = max((abs(TEXCOORD.y + -0.5f) - _1957), 0.0f);
  _1968 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _1975 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_1968 < (uint)170000), _1968, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._borderColor;
  _1976 = WaveReadLaneFirst(_1975);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _1979 = (float)((uint)((uint)(((uint)((uint)(_1976)) >> 16) & 255)));
  _1982 = (float)((uint)((uint)(((uint)((uint)(_1976)) >> 8) & 255)));
  _1984 = (float)((uint)((uint)(_1976 & 255)));
  _2013 = _exposure0.x;
  _2014 = max(0.001f, _2013);
  _2018 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _2025 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_2018 < (uint)170000), _2018, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._borderRatio;
  _2026 = WaveReadLaneFirst(_2025);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _2027 = _2026 * saturate(sqrt((_1961 * _1961) + (_1960 * _1960)) / _1942);
  _2034 = (_2027 * ((select(((_1979 * 0.003921569f) < 0.04045f), (_1979 * 0.000303527f), exp2(log2((_1979 * 0.003717127f) + 0.052132703f) * 2.4f)) / _2014) - _1931)) + _1931;
  _2035 = (_2027 * ((select(((_1982 * 0.003921569f) < 0.04045f), (_1982 * 0.000303527f), exp2(log2((_1982 * 0.003717127f) + 0.052132703f) * 2.4f)) / _2014) - _1932)) + _1932;
  _2036 = (_2027 * ((select(((_1984 * 0.003921569f) < 0.04045f), (_1984 * 0.000303527f), exp2(log2((_1984 * 0.003717127f) + 0.052132703f) * 2.4f)) / _2014) - _1933)) + _1933;
  _2037 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load]
  _2044 = BindlessParameters_PostProcessAbyssEnterIntro_CD[((int)((uint)((uint)(select(((uint)_2037 < (uint)170000), _2037, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnterIntro_CD._fadeRatio;
  _2045 = WaveReadLaneFirst(_2044);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived]
  _2046 = saturate(_2045);  // [sem: bindlessParameters_PostProcessAbyssEnterIntro_CD_load_derived_sat]
  _2053 = (_2046 * ((exp2(log2(max(0.0f, (_39 + -0.8359375f)) / (18.851562f - (_39 * 18.6875f))) * 6.277395f) * 10000.0f) - _2034)) + _2034;
  _2054 = (_2046 * ((exp2(log2(max(0.0f, (_40 + -0.8359375f)) / (18.851562f - (_40 * 18.6875f))) * 6.277395f) * 10000.0f) - _2035)) + _2035;
  _2055 = (_2046 * ((exp2(log2(max(0.0f, (_41 + -0.8359375f)) / (18.851562f - (_41 * 18.6875f))) * 6.277395f) * 10000.0f) - _2036)) + _2036;
  _2056 = (uint)(SV_Position.y);
  _2058 = _etcParams.y;
  if (_2058 == 1.0f) {
    _2069 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _2056, 0)))).x) & 127)))) + 0.5f);
  } else {
    _2069 = 1.0f;
  }
  _2071 = _localToneMappingParams.w;
  _2072 = (_2071 > 0.0f);
  if (_2072) {
    _2075 = _exposure0.x;
    _2077 = _userImageAdjust.z;
    _2078 = _2077 * _2075;
    _2101 = _slopeParams.x;
    _2102 = _slopeParams.y;
    _2103 = _slopeParams.z;
    _2105 = _offsetParams.x;
    _2106 = _offsetParams.y;
    _2107 = _offsetParams.z;
    _2109 = _powerParams.x;
    _2110 = _powerParams.y;
    _2111 = _powerParams.z;
    _2127 = exp2(log2(max(0.0f, (((_2078 * max(0.0f, (((_2053 * 1.70505f) - (_2054 * 0.62179f)) - (_2055 * 0.08326f)))) * _2101) + _2105))) * _2109);
    _2128 = exp2(log2(max(0.0f, (((max(0.0f, (((_2054 * 1.1408f) - (_2053 * 0.13026f)) - (_2055 * 0.01055f))) * _2078) * _2102) + _2106))) * _2110);
    _2129 = exp2(log2(max(0.0f, (((max(0.0f, (((_2053 * -0.024f) - (_2054 * 0.12897f)) + (_2055 * 1.15297f))) * _2078) * _2103) + _2107))) * _2111);
    _2130 = _powerParams.w;
    _2131 = dot(float3(_2127, _2128, _2129), float3(0.212671f, 0.71516f, 0.072169f));
    _2138 = ((_2127 - _2131) * _2130) + _2131;
    _2139 = ((_2128 - _2131) * _2130) + _2131;
    _2140 = ((_2129 - _2131) * _2130) + _2131;
    _2159 = min(max(log2(mad(_2140, 0.079223745f, mad(_2139, 0.0784336f, (_2138 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _2160 = min(max(log2(mad(_2140, 0.07916613f, mad(_2139, 0.87846863f, (_2138 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _2161 = min(max(log2(mad(_2140, 0.879143f, mad(_2139, 0.0784336f, (_2138 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _2162 = _2159 * 0.060606062f;
    _2163 = _2160 * 0.060606062f;
    _2164 = _2161 * 0.060606062f;
    _2165 = _2162 * _2162;
    _2166 = _2163 * _2163;
    _2167 = _2164 * _2164;
    _2213 = min(0.0f, (-0.0f - (((_2159 * 0.0072181816f) + ((_2165 * 0.4298f) + (((_2165 * _2165) * ((31.96f - (_2159 * 2.4327273f)) + (_2165 * 15.5f))) - ((_2159 * 0.41624245f) * _2165)))) + -0.00232f)));
    _2214 = min(0.0f, (-0.0f - (((_2160 * 0.0072181816f) + ((_2166 * 0.4298f) + (((_2166 * _2166) * ((31.96f - (_2160 * 2.4327273f)) + (_2166 * 15.5f))) - ((_2160 * 0.41624245f) * _2166)))) + -0.00232f)));
    _2215 = min(0.0f, (-0.0f - (((_2161 * 0.0072181816f) + ((_2167 * 0.4298f) + (((_2167 * _2167) * ((31.96f - (_2161 * 2.4327273f)) + (_2167 * 15.5f))) - ((_2161 * 0.41624245f) * _2167)))) + -0.00232f)));
    _2216 = -0.0f - _2213;
    _2217 = -0.0f - _2214;
    _2218 = -0.0f - _2215;
    _2219 = dot(float3(_2216, _2217, _2218), float3(0.2126f, 0.7152f, 0.0722f));
    _2221 = _exposure2.x;
    _2223 = _nightToneParm;
    if (_2223 == 1) {
      _2227 = _time.w;
      _2236 = exp2(exp2(log2(abs((_2227 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _2237 = -0.79999995f / _2236;
      _2238 = -1.2f / _2236;
      _2239 = 0.20000005f / _2236;
      _2245 = saturate((_2221 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _2248 = saturate((_2221 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _2255 = (_2237 + 1.4f) + (_2248 * (-0.39999998f - _2237));
      _2256 = (_2238 + 1.6f) + (_2248 * (-0.6f - _2238));
      _2257 = (_2239 + 0.9f) + (_2248 * (0.5f - _2239));
      _2274 = (lerp(_2256, 1.2f, _2245));  // [sem: blended]
      _2275 = (lerp(_2255, 1.0f, _2245));  // [sem: blended]
      _2276 = (lerp(_2257, 1.4f, _2245));  // [sem: blended]
    } else {
      _2274 = ((saturate((_2221 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _2275 = 1.0f;  // [sem: blended]
      _2276 = 1.4f;  // [sem: blended]
    }
    _2286 = 1.0f - _2274;
    _2311 = ((exp2(log2(((saturate((_2213 * _2213) * _2216) * _2286) + _2274) * _2216) * _2275) - _2219) * _2276) + _2219;
    _2312 = ((exp2(log2(((saturate((_2214 * _2214) * _2217) * _2286) + _2274) * _2217) * _2275) - _2219) * _2276) + _2219;
    _2313 = ((exp2(log2(((saturate((_2215 * _2215) * _2218) * _2286) + _2274) * _2218) * _2275) - _2219) * _2276) + _2219;
    _2332 = saturate(exp2(log2(mad(_2313, -0.09902974f, mad(_2312, -0.09802088f, (_2311 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _2333 = saturate(exp2(log2(mad(_2313, -0.098961174f, mad(_2312, 1.1519032f, (_2311 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _2334 = saturate(exp2(log2(mad(_2313, 1.1510737f, mad(_2312, -0.09804345f, (_2311 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _2335 = _etcParams.z;
    if (_2335 == 0.0f) {
      _2338 = _etcParams.w;
      _2340 = 1.0f - abs(_2338);
      _2344 = saturate(_2338);  // [sem: _2338_sat]
      _2345 = (_2340 * _2332) + _2344;
      _2346 = (_2340 * _2333) + _2344;
      _2347 = (_2340 * _2334) + _2344;
      _2349 = _colorGradingParams.w;
      if (_2349 > 0.0f) {
        _2352 = saturate(_2349);  // [sem: _2349_sat]
        _2369 = (((max(0.0f, (1.0f - _2345)) - _2345) * _2352) + _2345);
        _2370 = (((max(0.0f, (1.0f - _2346)) - _2346) * _2352) + _2346);
        _2371 = (((max(0.0f, (1.0f - _2347)) - _2347) * _2352) + _2347);
      } else {
        _2369 = _2345;
        _2370 = _2346;
        _2371 = _2347;
      }
      _2372 = _userImageAdjust.x;
      _2373 = _userImageAdjust.y;
      _2377 = _2373 + 1.0f;
      _2381 = _2372 + 0.5f;
      _2382 = ((_2369 + -0.5f) * _2377) + _2381;
      _2383 = ((_2370 + -0.5f) * _2377) + _2381;
      _2384 = ((_2371 + -0.5f) * _2377) + _2381;
      _2386 = _colorBlind0.x;
      _2387 = _colorBlind0.y;
      _2388 = _colorBlind0.z;
      _2390 = _colorBlind1.x;
      _2391 = _colorBlind1.y;
      _2392 = _colorBlind1.z;
      _2394 = _colorBlind2.x;
      _2395 = _colorBlind2.y;
      _2396 = _colorBlind2.z;
      _2409 = _userImageAdjust.w;
      _2414 = 2.2f / ((min(max(_2409, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _2425 = exp2(log2(saturate(mad(_2388, _2384, mad(_2387, _2383, (_2386 * _2382))))) * _2414);
      _2426 = exp2(log2(saturate(mad(_2392, _2384, mad(_2391, _2383, (_2390 * _2382))))) * _2414);
      _2427 = exp2(log2(saturate(mad(_2396, _2384, mad(_2395, _2383, (_2394 * _2382))))) * _2414);
    } else {
      _2425 = _2332;
      _2426 = _2333;
      _2427 = _2334;
    }
  } else {
    _2425 = _2053;
    _2426 = _2054;
    _2427 = _2055;
  }
  if (_2058 > 1.0f) {
    _2436 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _2437 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _2441 = saturate(1.0f - (dot(float2(_2436, _2437), float2(_2436, _2437)) * saturate(_2058 + -1.0f)));  // [sem: expr_sat]
    _2446 = (_2441 * _2425);
    _2447 = (_2441 * _2426);
    _2448 = (_2441 * _2427);
  } else {
    _2446 = _2425;
    _2447 = _2426;
    _2448 = _2427;
  }
  _2449 = _etcParams.z;
  if (and(_2072, (_2449 > 0.0f))) {
    _2478 = select((_2446 <= 0.0031308f), (_2446 * 12.92f), (((pow(_2446, 0.41666666f)) * 1.055f) + -0.055f));
    _2479 = select((_2447 <= 0.0031308f), (_2447 * 12.92f), (((pow(_2447, 0.41666666f)) * 1.055f) + -0.055f));
    _2480 = select((_2448 <= 0.0031308f), (_2448 * 12.92f), (((pow(_2448, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _2478 = _2446;
    _2479 = _2447;
    _2480 = _2448;
  }
  if (!(!(_2058 >= 1.0f))) {
    _2484 = _viewDir.w;
    _2485 = (float)((uint)((uint)(_2056)));
    if (!(_2485 < _2484)) {
      _2489 = _screenSizeAndInvSize.y;
      if (!(_2485 >= (_2489 - _2484))) {
        _2494 = _2478;
        _2495 = _2479;
        _2496 = _2480;
      } else {
        _2494 = 0.0f;
        _2495 = 0.0f;
        _2496 = 0.0f;
      }
    } else {
      _2494 = 0.0f;
      _2495 = 0.0f;
      _2496 = 0.0f;
    }
  } else {
    _2494 = _2478;
    _2495 = _2479;
    _2496 = _2480;
  }
  _2506 = exp2(log2(_2494 * 0.0001f) * 0.15930176f);
  _2507 = exp2(log2(_2495 * 0.0001f) * 0.15930176f);
  _2508 = exp2(log2(_2496 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_2506 * 18.6875f) + 1.0f)) * ((_2506 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_2507 * 18.6875f) + 1.0f)) * ((_2507 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_2508 * 18.6875f) + 1.0f)) * ((_2508 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _2069;
  return SV_Target;
}
