Texture3D<float2> __3__36__0__0__g_FASTNoise3D : register(t231, space36);

Texture2D<float4> __3__36__0__0__g_terrainShadowDepth : register(t47, space36);

Texture2DArray<float4> __3__36__0__0__g_dynamicShadowDepthArray : register(t247, space36);

Texture2DArray<half4> __3__36__0__0__g_dynamicShadowColorArray : register(t249, space36);

Texture2DArray<float4> __3__36__0__0__g_shadowDepthArray : register(t250, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t25, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t63, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t64, space36);

Texture2D<float> __3__36__0__0__g_nearFieldShadowDepth : register(t131, space36);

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

cbuffer __3__35__0__0__NearFieldShadowConstantBuffer : register(b45, space35) {
  float4 _nearFieldShadowBoundsMin : packoffset(c000.x);
  float4 _nearFieldShadowBoundsMax : packoffset(c001.x);
  column_major float4x4 _nearFieldShadowViewProjCompacted : packoffset(c002.x);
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

static const float _global_0[32] = { -7.0f, -8.0f, 0.0f, -7.0f, -4.0f, -6.0f, 3.0f, -5.0f, 7.0f, -4.0f, -1.0f, -3.0f, -5.0f, -2.0f, 4.0f, -1.0f, -8.0f, 0.0f, 1.0f, 1.0f, -3.0f, 2.0f, 5.0f, 3.0f, -6.0f, 4.0f, 2.0f, 5.0f, -2.0f, 6.0f, 6.0f, 7.0f };

[numthreads(8, 8, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  int4 _34;
  int _35;
  int _36;
  int _37;
  int _38;
  int _44;
  int _48;
  uint _60;
  uint _61;
  float _62;
  float _63;
  float _67;
  float _68;
  float _71;
  float _74;
  uint _76;
  int _78;
  float _81;
  int _82;
  uint _84;
  float _100;
  float _101;
  float _102;
  float _104;
  float _105;
  float _106;
  float _107;
  bool _109;
  int _377;
  float _556;
  float _569;
  float _570;
  float _571;
  float _645;
  int _646;
  float _647;
  float _711;
  int _712;
  int _713;
  float _714;
  float _776;
  int _777;
  int _778;
  float _827;
  int _828;
  int _829;
  float _1635;
  float _1636;
  half _1637;
  half _1638;
  half _1639;
  float _1722;
  float _1723;
  float _1724;
  int _1904;
  int _1940;
  float _1954;
  float _1967;
  int _1968;
  float _2059;
  float _2060;
  float _2061;
  float _2063;
  int _2064;
  float _2104;
  float _2105;
  float _2148;
  float _2149;
  float _2150;
  float _2250;
  float _2266;
  int _2438;
  float _2444;
  float _2456;
  float _2465;
  float _2466;
  float _2467;
  float _2615;
  float _2616;
  float _2617;
  float _2618;
  float _2619;
  int _2620;
  int _2621;
  float _2622;
  float _2623;
  bool _2690;
  int _2697;
  float _2722;
  int _2742;
  float _2743;
  float _2767;
  float _2768;
  float _2769;
  float _2770;
  float _2771;
  float _2775;
  float _2784;
  float _2785;
  float _2786;
  float _2787;
  int _2788;
  float _2869;
  float _2871;
  float _2895;
  float _2971;
  float _2974;
  float _2978;
  float _2996;
  float _2997;
  float _2998;
  float _2999;
  float _112;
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
  float _129;
  float _130;
  float _131;
  float _132;
  float _134;
  float _135;
  float _136;
  float _137;
  float _153;
  float _154;
  float _155;
  float _156;
  float _158;
  int _169;
  int _171;
  bool _172;
  float _174;
  float _175;
  float _176;
  float _178;
  float _179;
  float _180;
  float _182;
  float _183;
  float _184;
  float _186;
  float _187;
  float _188;
  float _192;
  float _196;
  float _200;
  float _211;
  float _222;
  float _223;
  float _228;
  float _233;
  uint _244;
  uint _252;
  uint _260;
  uint _268;
  uint _276;
  uint _284;
  uint _292;
  uint _300;
  uint _308;
  uint _316;
  uint _324;
  uint _332;
  uint _340;
  uint _348;
  uint _356;
  uint _364;
  uint _382;
  float _389;
  float _395;
  float _396;
  float _398;
  float _401;
  float _402;
  float _405;
  float _407;
  float _409;
  float _410;
  float _415;
  float4 _419;
  float _424;
  float _429;
  float _431;
  float _438;
  float _444;
  float _445;
  float _448;
  float _449;
  float _454;
  float4 _456;
  float _465;
  float _467;
  float _474;
  float _481;
  float _482;
  float _485;
  float _486;
  float _491;
  float4 _493;
  float _502;
  float _504;
  float _511;
  float _518;
  float _519;
  float _522;
  float _523;
  float _528;
  float4 _530;
  float _539;
  float _541;
  float _548;
  float _559;
  bool _560;
  float _573;
  float _579;
  float _581;
  float _582;
  float _583;
  float _585;
  float _586;
  float _587;
  float _589;
  float _590;
  float _591;
  float _593;
  float _594;
  float _595;
  float _599;
  float _603;
  float _607;
  float _608;
  float _609;
  float _634;
  float _635;
  float _641;
  float _649;
  float _650;
  float _651;
  float _653;
  float _654;
  float _655;
  float _657;
  float _658;
  float _659;
  float _661;
  float _662;
  float _663;
  float _667;
  float _671;
  float _675;
  float _700;
  float _701;
  float _707;
  bool _715;
  float _718;
  float _720;
  float _721;
  float _722;
  float _723;
  float _724;
  float _725;
  float _727;
  float _728;
  float _729;
  float _730;
  float _731;
  float _732;
  float _734;
  float _735;
  float _736;
  float _738;
  float _739;
  float _740;
  float _742;
  float _743;
  float _744;
  float _746;
  float _747;
  float _748;
  float _752;
  float _756;
  float _760;
  float _761;
  float _762;
  float _780;
  float _781;
  float _782;
  float _783;
  float _784;
  float _785;
  float _787;
  float _788;
  float _789;
  float _791;
  float _792;
  float _793;
  float _795;
  float _796;
  float _797;
  float _799;
  float _800;
  float _801;
  float _805;
  float _809;
  float _813;
  float _830;
  float _831;
  float _836;
  float _840;
  float _841;
  float _842;
  float _843;
  float _844;
  float _846;
  float _849;
  float _850;
  float _851;
  uint _852;
  uint _853;
  int _855;
  float2 _864;
  float _867;
  float _869;
  float _873;
  float _874;
  float _880;
  half4 _886;
  uint _891;
  int _893;
  float2 _902;
  float _909;
  float _910;
  half4 _919;
  uint _926;
  int _928;
  float2 _937;
  float _944;
  float _945;
  half4 _954;
  uint _961;
  int _963;
  float2 _972;
  float _979;
  float _980;
  half4 _989;
  uint _996;
  int _998;
  float2 _1007;
  float _1014;
  float _1015;
  half4 _1024;
  uint _1031;
  int _1033;
  float2 _1042;
  float _1049;
  float _1050;
  half4 _1059;
  uint _1066;
  int _1068;
  float2 _1077;
  float _1084;
  float _1085;
  half4 _1094;
  uint _1101;
  int _1103;
  float2 _1112;
  float _1119;
  float _1120;
  half4 _1129;
  uint _1136;
  int _1138;
  float2 _1147;
  float _1154;
  float _1155;
  half4 _1164;
  uint _1171;
  int _1173;
  float2 _1182;
  float _1189;
  float _1190;
  half4 _1199;
  uint _1206;
  int _1208;
  float2 _1217;
  float _1224;
  float _1225;
  half4 _1234;
  uint _1241;
  int _1243;
  float2 _1252;
  float _1259;
  float _1260;
  half4 _1269;
  uint _1276;
  int _1278;
  float2 _1287;
  float _1294;
  float _1295;
  half4 _1304;
  uint _1311;
  int _1313;
  float2 _1322;
  float _1329;
  float _1330;
  half4 _1339;
  uint _1346;
  int _1348;
  float2 _1357;
  float _1364;
  float _1365;
  half4 _1374;
  uint _1381;
  int _1383;
  float2 _1392;
  float _1399;
  float _1400;
  half4 _1410;
  float _1416;
  float _1417;
  half _1472;
  half _1473;
  half _1474;
  float _1477;
  float _1478;
  float _1479;
  float _1480;
  float _1495;
  float _1496;
  float _1497;
  float _1498;
  float _1499;
  float _1500;
  float _1501;
  uint _1502;
  uint _1503;
  int _1505;
  float2 _1514;
  float _1517;
  float _1519;
  float _1523;
  float _1524;
  float _1530;
  uint _1536;
  int _1538;
  float2 _1547;
  float _1554;
  float _1555;
  uint _1567;
  int _1569;
  float2 _1578;
  float _1585;
  float _1586;
  uint _1598;
  int _1600;
  float2 _1609;
  float _1616;
  float _1617;
  float _1628;
  float _1629;
  bool _1640;
  float _1642;
  float _1646;
  float _1647;
  float _1651;
  float _1658;
  bool _1659;
  float _1660;
  float _1661;
  float _1662;
  float _1665;
  float _1666;
  float _1667;
  float _1669;
  float _1670;
  float _1671;
  float _1673;
  float _1674;
  float _1675;
  float _1677;
  float _1678;
  float _1679;
  float _1694;
  float _1695;
  float _1696;
  float _1698;
  float _1699;
  float _1700;
  float _1702;
  float _1703;
  float _1704;
  float _1706;
  float _1707;
  float _1708;
  float _1737;
  float _1748;
  float _1749;
  float _1754;
  float _1760;
  uint _1771;
  uint _1779;
  uint _1787;
  uint _1795;
  uint _1803;
  uint _1811;
  uint _1819;
  uint _1827;
  uint _1835;
  uint _1843;
  uint _1851;
  uint _1859;
  uint _1867;
  uint _1875;
  uint _1883;
  uint _1891;
  bool _1893;
  uint _1909;
  float _1922;
  float _1923;
  float _1925;
  float _1926;
  float _1927;
  float _1928;
  uint _1945;
  float _1948;
  float _1960;
  float _1961;
  float _1962;
  float _1964;
  int _1971;
  float _1980;
  float _1981;
  float _1997;
  int _1998;
  float _2002;
  float _2003;
  float _2004;
  float _2006;
  float _2007;
  float _2008;
  float _2010;
  float _2011;
  float _2012;
  float _2014;
  float _2015;
  float _2016;
  float _2031;
  float _2032;
  float _2033;
  float _2035;
  float _2036;
  float _2037;
  float _2039;
  float _2040;
  float _2041;
  float _2043;
  float _2044;
  float _2045;
  int _2067;
  float _2076;
  float _2077;
  float _2094;
  int _2095;
  float _2115;
  float _2118;
  int _2128;
  bool _2129;
  bool _2130;
  bool _2131;
  float _2132;
  float _2135;
  float _2139;
  float _2142;
  float _2143;
  float _2145;
  float _2146;
  int _2151;
  int _2155;
  uint _2161;
  int _2166;
  int _2171;
  int _2173;
  float _2174;
  float _2185;
  float _2186;
  float _2191;
  float _2206;
  float _2207;
  float _2211;
  float _2214;
  float _2217;
  float _2218;
  float _2220;
  float _2223;
  float _2224;
  float _2225;
  float _2226;
  float _2235;
  float _2239;
  float _2243;
  int _2244;
  float _2256;
  float _2278;
  bool _2279;
  float _2283;
  float _2294;
  uint _2305;
  uint _2313;
  uint _2321;
  uint _2329;
  uint _2337;
  uint _2345;
  uint _2353;
  uint _2361;
  uint _2369;
  uint _2377;
  uint _2385;
  uint _2393;
  uint _2401;
  uint _2409;
  uint _2417;
  uint _2425;
  float _2460;
  float _2468;
  float _2469;
  float _2470;
  float _2472;
  float _2474;
  float _2476;
  float _2478;
  float _2482;
  float _2485;
  float _2489;
  float _2493;
  float _2495;
  float _2496;
  float _2497;
  float _2498;
  float _2500;
  float _2501;
  float _2502;
  float _2503;
  float _2505;
  float _2506;
  float _2507;
  float _2508;
  float _2510;
  float _2511;
  float _2512;
  float _2513;
  float _2525;
  float _2529;
  float _2533;
  float _2534;
  float _2535;
  float _2551;
  float _2552;
  float _2553;
  float _2554;
  float _2558;
  float _2559;
  float _2562;
  float _2573;
  float _2574;
  float _2580;
  float _2581;
  float _2593;
  float _2594;
  float _2596;
  float _2598;
  float _2599;
  float _2606;
  float _2613;
  uint _2632;
  int _2634;
  float _2637;
  int _2638;
  bool _2639;
  float _2640;
  float _2642;
  float _2644;
  float _2647;
  bool _2651;
  int _2652;
  float _2724;
  float _2727;
  int _2772;
  bool _2792;
  float _2806;
  float _2807;
  float _2809;
  float _2810;
  float _2811;
  float _2812;
  float _2814;
  float _2815;
  float _2816;
  float _2817;
  float _2819;
  float _2820;
  float _2821;
  float _2822;
  float _2824;
  float _2825;
  float _2826;
  float _2827;
  float _2843;
  bool _2860;
  float _2896;
  int _2897;
  float _2919;
  float _2920;
  uint4 _2926;
  float _2932;
  float _2935;
  float _2939;
  float _2940;
  float _2941;
  float _2942;
  float _2979;
  int __loop_jump_target = -1;
  int _19[4];
  float _28[2];
  float _29[2];
  float _30[2];
  _34 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _35 = _34.x;
  _36 = _34.y;
  _37 = _34.z;
  _38 = _34.w;
  _19[0] = _35;
  _19[1] = _36;
  _19[2] = _37;
  _19[3] = _38;
  _44 = _19[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _48 = select((((int)(SV_GroupID.x) & 16) == 0), _44, ((uint)((uint)(_44)) >> 16));
  _60 = (uint)((uint)((int)((int)(((int)((uint)((uint)(_48)) << 2)) & 1020) | (int)((int)(SV_GroupID.x) & 3)) << 3)) + (uint)(SV_GroupThreadID.x);
  _61 = (uint)((uint)((int)((int)(((uint)((uint)(_48)) >> 6) & 1020) | (int)(((uint)(SV_GroupID.x) >> 2) & 3)) << 3)) + (uint)(SV_GroupThreadID.y);
  _62 = (float)((uint)((uint)(_60)));
  _63 = (float)((uint)((uint)(_61)));
  _67 = _bufferSizeAndInvSize.z;
  _68 = _bufferSizeAndInvSize.w;
  _71 = ((_67 * 2.0f) * (_62 + 0.5f)) + -1.0f;
  _74 = 1.0f - ((_68 * 2.0f) * (_63 + 0.5f));
  _76 = __3__36__0__0__g_depthStencil.Load(int3(_60, _61, 0));  // [sem: _3__36__0__0__g_depthStencil_load]
  _78 = (uint)((uint)(_76.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _81 = ((float)((uint)((uint)(_76.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _82 = _78 & 127;
  _84 = __3__36__0__0__g_sceneNormal.Load(int3(_60, _61, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
  _100 = min(1.0f, ((((float)((uint)((uint)(_84.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _101 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_84.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _102 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_84.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _104 = rsqrt(dot(float3(_100, _101, _102), float3(_100, _101, _102)));  // [sem: invLength]
  _105 = _104 * _100;
  _106 = _104 * _101;
  _107 = _104 * _102;
  _109 = (_81 == 1.0f);
  if (or((_81 < 1e-07f), _109)) {
    _112 = select(_109, 0.0f, 1.0f);
    _2996 = _112;
    _2997 = _112;
    _2998 = _112;
    _2999 = _112;  // [sem: expr_sat]
  } else {
    _115 = _nearFarProj.x;
    _116 = max(1e-07f, _81);
    _117 = _115 / _116;
    _119 = _invViewProjRelative[0].x;
    _120 = _invViewProjRelative[1].x;
    _121 = _invViewProjRelative[2].x;
    _122 = _invViewProjRelative[3].x;
    _124 = _invViewProjRelative[0].y;
    _125 = _invViewProjRelative[1].y;
    _126 = _invViewProjRelative[2].y;
    _127 = _invViewProjRelative[3].y;
    _129 = _invViewProjRelative[0].z;
    _130 = _invViewProjRelative[1].z;
    _131 = _invViewProjRelative[2].z;
    _132 = _invViewProjRelative[3].z;
    _134 = _invViewProjRelative[0].w;
    _135 = _invViewProjRelative[1].w;
    _136 = _invViewProjRelative[2].w;
    _137 = _invViewProjRelative[3].w;
    _153 = mad(_132, _116, mad(_127, _74, (_122 * _71))) + _137;
    _154 = (mad(_129, _116, mad(_124, _74, (_119 * _71))) + _134) / _153;
    _155 = (mad(_130, _116, mad(_125, _74, (_120 * _71))) + _135) / _153;
    _156 = (mad(_131, _116, mad(_126, _74, (_121 * _71))) + _136) / _153;
    _158 = rsqrt(dot(float3(_154, _155, _156), float3(_154, _155, _156)));  // [sem: invLength]
    _28[0] = 0.0f;
    _29[0] = 0.0f;
    _30[0] = 0.0f;
    _28[1] = 0.0f;
    _29[1] = 0.0f;
    _30[1] = 0.0f;
    _169 = _frameNumber.x;
    _171 = (int)(_82) + (int)(-51);
    _172 = ((uint)_171 < (uint)17);
    _174 = _terrainShadowProjRelativeTexScale[0].x;
    _175 = _terrainShadowProjRelativeTexScale[1].x;
    _176 = _terrainShadowProjRelativeTexScale[2].x;
    _178 = _terrainShadowProjRelativeTexScale[0].y;
    _179 = _terrainShadowProjRelativeTexScale[1].y;
    _180 = _terrainShadowProjRelativeTexScale[2].y;
    _182 = _terrainShadowProjRelativeTexScale[0].z;
    _183 = _terrainShadowProjRelativeTexScale[1].z;
    _184 = _terrainShadowProjRelativeTexScale[2].z;
    _186 = _terrainShadowProjRelativeTexScale[0].w;
    _187 = _terrainShadowProjRelativeTexScale[1].w;
    _188 = _terrainShadowProjRelativeTexScale[2].w;
    _192 = mad(_182, _156, mad(_178, _155, (_174 * _154))) + _186;
    _196 = mad(_183, _156, mad(_179, _155, (_175 * _154))) + _187;
    _200 = mad(_184, _156, mad(_180, _155, (_176 * _154))) + _188;
    if (saturate(_192) == _192) {
      if (and((_200 >= 0.0001f), and((_200 <= 1.0f), (saturate(_196) == _196)))) {
        _211 = (float)((uint)((uint)(_169)));
        _222 = (frac(((_211 * 92.0f) + _62) * 0.0078125f) * 128.0f) + -64.34062f;
        _223 = (frac(((_211 * 71.0f) + _63) * 0.0078125f) * 128.0f) + -72.46562f;
        _228 = frac(dot(float3((_222 * _222), (_223 * _223), (_223 * _222)), float3(20.390625f, 60.703125f, 2.4281209f)));
        _233 = _bufferSizeAndInvSize.x;
        _244 = (uint)((uint)((((int)((uint)((uint)((uint)(_169)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_169)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_169)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_63 * _233) + _62));
        _252 = (uint)((uint)((((int)((uint)((uint)((uint)(_244)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_244)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_244)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_169));
        _260 = (uint)((uint)((((int)((uint)((uint)((uint)(_252)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_252)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_252)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_244));
        _268 = (uint)((uint)((((int)((uint)((uint)((uint)(_260)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_260)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_260)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_252));
        _276 = (uint)((uint)((((int)((uint)((uint)((uint)(_268)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_268)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_268)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_260));
        _284 = (uint)((uint)((((int)((uint)((uint)((uint)(_276)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_276)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_276)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_268));
        _292 = (uint)((uint)((((int)((uint)((uint)((uint)(_284)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_284)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_284)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_276));
        _300 = (uint)((uint)((((int)((uint)((uint)((uint)(_292)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_292)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_292)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_284));
        _308 = (uint)((uint)((((int)((uint)((uint)((uint)(_300)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_300)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_300)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_292));
        _316 = (uint)((uint)((((int)((uint)((uint)((uint)(_308)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_308)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_308)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_300));
        _324 = (uint)((uint)((((int)((uint)((uint)((uint)(_316)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_316)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_316)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_308));
        _332 = (uint)((uint)((((int)((uint)((uint)((uint)(_324)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_324)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_324)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_316));
        _340 = (uint)((uint)((((int)((uint)((uint)((uint)(_332)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_332)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_332)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_324));
        _348 = (uint)((uint)((((int)((uint)((uint)((uint)(_340)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_340)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_340)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_332));
        _356 = (uint)((uint)((((int)((uint)((uint)((uint)(_348)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_348)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_348)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_340));
        _364 = (uint)((uint)((((int)((uint)((uint)((uint)(_356)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_356)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_356)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_348));
        if ((_356 & 16777215) == 0) {
          _377 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_364)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_364)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_364)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_356))));
        } else {
          _377 = _356;
        }
        _382 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_377)) * (uint)(48271))) & 16777215)))) * 3.8146377e-06f);
        _389 = frac((((float)((uint)((uint)(_382)))) * 0.015625f) + (((float)((uint)((uint)(((int)((uint)(_228 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f));
        _395 = (_389 * 2.0f) + -1.0f;
        _396 = (((float)((uint)((uint)(reversebits(_382) ^ ((int)((uint)(_228 * 2.8747837e+08f))))))) * 4.656613e-10f) + -1.0f;
        _398 = rsqrt(dot(float2(_395, _396), float2(_395, _396)));  // [sem: invLength]
        _401 = _jitterOffset[0].x;
        _402 = _jitterOffset[0].y;
        _405 = ((_389 * 0.0009765625f) + -0.00048828125f) * _398;
        _407 = (_396 * _398) * 0.00048828125f;
        _409 = (_405 * _401) + _192;
        _410 = (_407 * _402) + _196;
        _415 = frac((_409 * 1024.0f) + -0.5f);
        _419 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_409, _410));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _424 = _200 + -0.005f;
        _429 = select((_419.w > _424), 1.0f, 0.0f);
        _431 = select((_419.x > _424), 1.0f, 0.0f);
        _438 = ((select((_419.z > _424), 1.0f, 0.0f) - _429) * _415) + _429;
        _444 = _jitterOffset[1].x;
        _445 = _jitterOffset[1].y;
        _448 = (_444 * _405) + _192;
        _449 = (_445 * _407) + _196;
        _454 = frac((_448 * 1024.0f) + -0.5f);
        _456 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_448, _449));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _465 = select((_456.w > _424), 1.0f, 0.0f);
        _467 = select((_456.x > _424), 1.0f, 0.0f);
        _474 = ((select((_456.z > _424), 1.0f, 0.0f) - _465) * _454) + _465;
        _481 = _jitterOffset[2].x;
        _482 = _jitterOffset[2].y;
        _485 = (_481 * _405) + _192;
        _486 = (_482 * _407) + _196;
        _491 = frac((_485 * 1024.0f) + -0.5f);
        _493 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_485, _486));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _502 = select((_493.w > _424), 1.0f, 0.0f);
        _504 = select((_493.x > _424), 1.0f, 0.0f);
        _511 = ((select((_493.z > _424), 1.0f, 0.0f) - _502) * _491) + _502;
        _518 = _jitterOffset[3].x;
        _519 = _jitterOffset[3].y;
        _522 = (_518 * _405) + _192;
        _523 = (_519 * _407) + _196;
        _528 = frac((_522 * 1024.0f) + -0.5f);
        _530 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_522, _523));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _539 = select((_530.w > _424), 1.0f, 0.0f);
        _541 = select((_530.x > _424), 1.0f, 0.0f);
        _548 = ((select((_530.z > _424), 1.0f, 0.0f) - _539) * _528) + _539;
        _556 = ((((saturate((((((select((_456.y > _424), 1.0f, 0.0f) - _467) * _454) + _467) - _474) * frac((_449 * 1024.0f) + -0.5f)) + _474) + saturate((((((select((_419.y > _424), 1.0f, 0.0f) - _431) * _415) + _431) - _438) * frac((_410 * 1024.0f) + -0.5f)) + _438)) + saturate((((((select((_493.y > _424), 1.0f, 0.0f) - _504) * _491) + _504) - _511) * frac((_486 * 1024.0f) + -0.5f)) + _511)) + saturate((((((select((_530.y > _424), 1.0f, 0.0f) - _541) * _528) + _541) - _548) * frac((_523 * 1024.0f) + -0.5f)) + _548)) * 0.25f);
      } else {
        _556 = 1.0f;
      }
    } else {
      _556 = 1.0f;
    }
    _559 = min(max((_117 * 0.002f), 0.005f), 0.5f);
    _560 = ((uint)_171 > (uint)16);
    if (_560) {
      _569 = ((_559 * _105) + _154);
      _570 = ((_559 * _106) + _155);
      _571 = ((_559 * _107) + _156);
    } else {
      _569 = _154;
      _570 = _155;
      _571 = _156;
    }
    _573 = _dynmaicShadowSizeAndInvSize.y;
    _579 = sqrt(((_155 * _155) + (_154 * _154)) + (_156 * _156));
    _581 = _dynamicShadowProjRelativeTexScale[1][0].x;
    _582 = _dynamicShadowProjRelativeTexScale[1][1].x;
    _583 = _dynamicShadowProjRelativeTexScale[1][2].x;
    _585 = _dynamicShadowProjRelativeTexScale[1][0].y;
    _586 = _dynamicShadowProjRelativeTexScale[1][1].y;
    _587 = _dynamicShadowProjRelativeTexScale[1][2].y;
    _589 = _dynamicShadowProjRelativeTexScale[1][0].z;
    _590 = _dynamicShadowProjRelativeTexScale[1][1].z;
    _591 = _dynamicShadowProjRelativeTexScale[1][2].z;
    _593 = _dynamicShadowProjRelativeTexScale[1][0].w;
    _594 = _dynamicShadowProjRelativeTexScale[1][1].w;
    _595 = _dynamicShadowProjRelativeTexScale[1][2].w;
    _599 = mad(_589, _571, mad(_585, _570, (_581 * _569))) + _593;
    _603 = mad(_590, _571, mad(_586, _570, (_582 * _569))) + _594;
    _607 = mad(_591, _571, mad(_587, _570, (_583 * _569))) + _595;
    _608 = 4.0f / _573;
    _609 = 1.0f - _608;
    if (!or(or((!(_599 <= _609)), (!(_599 >= _608))), (!(_603 <= _609)))) {
      if (and((_579 < 128.0f), and((_607 >= -1.0f), and((_607 <= 1.0f), (_603 >= _608))))) {
        _634 = max(0.0f, ((abs((_599 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _635 = max(0.0f, ((abs((_603 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _28[1] = _599;
        _29[1] = _603;
        _30[1] = _607;
        _641 = _terrainNormalParams.y;
        _645 = select((_641 > 0.0f), 2e-05f, 8e-05f);
        _646 = 1;
        _647 = sqrt((_635 * _635) + (_634 * _634));
      } else {
        _645 = 0.0f;
        _646 = 0;
        _647 = 0.0f;
      }
    } else {
      _645 = 0.0f;
      _646 = 0;
      _647 = 0.0f;
    }
    _649 = _dynamicShadowProjRelativeTexScale[0][0].x;
    _650 = _dynamicShadowProjRelativeTexScale[0][1].x;
    _651 = _dynamicShadowProjRelativeTexScale[0][2].x;
    _653 = _dynamicShadowProjRelativeTexScale[0][0].y;
    _654 = _dynamicShadowProjRelativeTexScale[0][1].y;
    _655 = _dynamicShadowProjRelativeTexScale[0][2].y;
    _657 = _dynamicShadowProjRelativeTexScale[0][0].z;
    _658 = _dynamicShadowProjRelativeTexScale[0][1].z;
    _659 = _dynamicShadowProjRelativeTexScale[0][2].z;
    _661 = _dynamicShadowProjRelativeTexScale[0][0].w;
    _662 = _dynamicShadowProjRelativeTexScale[0][1].w;
    _663 = _dynamicShadowProjRelativeTexScale[0][2].w;
    _667 = mad(_657, _571, mad(_653, _570, (_649 * _569))) + _661;
    _671 = mad(_658, _571, mad(_654, _570, (_650 * _569))) + _662;
    _675 = mad(_659, _571, mad(_655, _570, (_651 * _569))) + _663;
    if (!or(or((!(_667 >= _608)), (!(_667 <= _609))), (!(_671 <= _609)))) {
      if (and((_579 < 128.0f), and((_675 >= -1.0f), and((_671 >= _608), (_675 <= 1.0f))))) {
        _700 = max(0.0f, ((abs((_667 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _701 = max(0.0f, ((abs((_671 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _28[0] = _667;
        _29[0] = _671;
        _30[0] = _675;
        _707 = _terrainNormalParams.y;
        _711 = select((_707 > 0.0f), 5e-06f, 2e-05f);
        _712 = 1;
        _713 = 0;
        _714 = sqrt((_701 * _701) + (_700 * _700));
      } else {
        _711 = _645;
        _712 = _646;
        _713 = _646;
        _714 = _647;
      }
    } else {
      _711 = _645;
      _712 = _646;
      _713 = _646;
      _714 = _647;
    }
    _715 = (_712 == 0);
    [branch]
    if (_715) {
      _718 = _shadowSizeAndInvSize.y;
      _720 = _viewPos.x;
      _721 = _viewPos.y;
      _722 = _viewPos.z;
      _723 = _720 + _569;
      _724 = _721 + _570;
      _725 = _722 + _571;
      _727 = _staticShadowPosition[1].x;
      _728 = _staticShadowPosition[1].y;
      _729 = _staticShadowPosition[1].z;
      _730 = _723 - _727;
      _731 = _724 - _728;
      _732 = _725 - _729;
      _734 = _shadowProjRelativeTexScale[1][0].x;
      _735 = _shadowProjRelativeTexScale[1][1].x;
      _736 = _shadowProjRelativeTexScale[1][2].x;
      _738 = _shadowProjRelativeTexScale[1][0].y;
      _739 = _shadowProjRelativeTexScale[1][1].y;
      _740 = _shadowProjRelativeTexScale[1][2].y;
      _742 = _shadowProjRelativeTexScale[1][0].z;
      _743 = _shadowProjRelativeTexScale[1][1].z;
      _744 = _shadowProjRelativeTexScale[1][2].z;
      _746 = _shadowProjRelativeTexScale[1][0].w;
      _747 = _shadowProjRelativeTexScale[1][1].w;
      _748 = _shadowProjRelativeTexScale[1][2].w;
      _752 = mad(_742, _732, mad(_738, _731, (_734 * _730))) + _746;
      _756 = mad(_743, _732, mad(_739, _731, (_735 * _730))) + _747;
      _760 = mad(_744, _732, mad(_740, _731, (_736 * _730))) + _748;
      _761 = 2.0f / _718;
      _762 = 1.0f - _761;
      if (!or(or((!(_752 <= _762)), (!(_752 >= _761))), (!(_756 <= _762)))) {
        if (and((_760 >= 0.0001f), and((_760 <= 1.0f), (_756 >= _761)))) {
          _28[1] = _752;
          _29[1] = _756;
          _30[1] = _760;
          _776 = 0.0002f;
          _777 = 1;
          _778 = 1;
        } else {
          _776 = _711;
          _777 = 0;
          _778 = _713;
        }
      } else {
        _776 = _711;
        _777 = 0;
        _778 = _713;
      }
      _780 = _staticShadowPosition[0].x;
      _781 = _staticShadowPosition[0].y;
      _782 = _staticShadowPosition[0].z;
      _783 = _723 - _780;
      _784 = _724 - _781;
      _785 = _725 - _782;
      _787 = _shadowProjRelativeTexScale[0][0].x;
      _788 = _shadowProjRelativeTexScale[0][1].x;
      _789 = _shadowProjRelativeTexScale[0][2].x;
      _791 = _shadowProjRelativeTexScale[0][0].y;
      _792 = _shadowProjRelativeTexScale[0][1].y;
      _793 = _shadowProjRelativeTexScale[0][2].y;
      _795 = _shadowProjRelativeTexScale[0][0].z;
      _796 = _shadowProjRelativeTexScale[0][1].z;
      _797 = _shadowProjRelativeTexScale[0][2].z;
      _799 = _shadowProjRelativeTexScale[0][0].w;
      _800 = _shadowProjRelativeTexScale[0][1].w;
      _801 = _shadowProjRelativeTexScale[0][2].w;
      _805 = mad(_795, _785, mad(_791, _784, (_787 * _783))) + _799;
      _809 = mad(_796, _785, mad(_792, _784, (_788 * _783))) + _800;
      _813 = mad(_797, _785, mad(_793, _784, (_789 * _783))) + _801;
      if (!or(or((!(_805 >= _761)), (!(_805 <= _762))), (!(_809 <= _762)))) {
        if (and((_813 >= 0.0001f), and((_809 >= _761), (_813 <= 1.0f)))) {
          _28[0] = _805;
          _29[0] = _809;
          _30[0] = _813;
          _827 = 0.0002f;
          _828 = 1;
          _829 = 0;
        } else {
          _827 = _776;
          _828 = _777;
          _829 = _778;
        }
      } else {
        _827 = _776;
        _828 = _777;
        _829 = _778;
      }
    } else {
      _827 = _711;
      _828 = 1;
      _829 = _713;
    }
    _830 = _bufferSizeAndInvSize.x;
    _831 = _bufferSizeAndInvSize.y;
    _836 = (float)((uint)((uint)(_829)));
    [branch]
    if (_715) {
      _1495 = _shadowSizeAndInvSize.z;
      _1496 = _shadowSizeAndInvSize.w;
      _1497 = _28[min((uint)(_829), 1u)];
      _1498 = _29[min((uint)(_829), 1u)];
      _1499 = _30[min((uint)(_829), 1u)];
      _1500 = _1495 * 2.0f;
      _1501 = _1496 * 2.0f;
      _1502 = (uint)((uint)(_169)) << 2;
      _1503 = (uint)((uint)(_1502)) + (uint)(51);
      _1505 = (uint)((uint)(_1503)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _1514 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1505)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1505)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_1503 & 31), 0));
      _1517 = _1495 * 4.0f;
      _1519 = _1496 * 4.0f;
      _1523 = ((_1514.x * _1517) - _1500) + _1497;
      _1524 = ((_1514.y * _1519) - _1501) + _1498;
      _1530 = _1499 - _827;
      _1536 = (uint)((uint)((int)(_1502) | (int)(1))) + (uint)(51);
      _1538 = (uint)((uint)(_1536)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _1547 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1538)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1538)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_1536 & 28), 0));
      _1554 = ((_1547.x * _1517) - _1500) + _1497;
      _1555 = ((_1547.y * _1519) - _1501) + _1498;
      _1567 = (uint)((uint)((int)(_1502) | (int)(2))) + (uint)(51);
      _1569 = (uint)((uint)(_1567)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _1578 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1569)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1569)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_1567 & 29), 0));
      _1585 = ((_1578.x * _1517) - _1500) + _1497;
      _1586 = ((_1578.y * _1519) - _1501) + _1498;
      _1598 = (uint)((uint)((int)(_1502) | (int)(3))) + (uint)(51);
      _1600 = (uint)((uint)(_1598)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _1609 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1600)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1600)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_1598 & 30), 0));
      _1616 = ((_1609.x * _1517) - _1500) + _1497;
      _1617 = ((_1609.y * _1519) - _1501) + _1498;
      _1628 = (((saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1554, _1555, _836), _1530)).x)) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1523, _1524, _836), _1530)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1585, _1586, _836), _1530)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1616, _1617, _836), _1530)).x))) * 0.25f;
      _1629 = (((max(0.0f, (_1499 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1554, _1555, _836), 0.0f))).x))) + max(0.0f, (_1499 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1523, _1524, _836), 0.0f))).x)))) + max(0.0f, (_1499 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1585, _1586, _836), 0.0f))).x)))) + max(0.0f, (_1499 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1616, _1617, _836), 0.0f))).x)))) * 0.25f;
      _1635 = saturate(_1628 * _1628);  // [sem: expr_sat]
      _1636 = saturate(_1629 * _1629);  // [sem: expr_sat]
      _1637 = 1.0h;
      _1638 = 1.0h;
      _1639 = 1.0h;
    } else {
      _840 = _dynmaicShadowSizeAndInvSize.z;
      _841 = _dynmaicShadowSizeAndInvSize.w;
      _842 = _28[min((uint)(_829), 1u)];
      _843 = _29[min((uint)(_829), 1u)];
      _844 = _30[min((uint)(_829), 1u)];
      _846 = select((_829 == 0), 2.5f, 1.0f);
      _849 = select(_172, (_846 * 0.75f), _846) * 0.66f;
      _850 = _849 * _840;
      _851 = _849 * _841;
      _852 = (uint)((uint)(_169)) << 4;
      _853 = (uint)((uint)(_852)) + (uint)(51);
      _855 = (uint)((uint)(_853)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _864 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_855)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_855)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_853 & 19), 0));
      _867 = _850 * 2.0f;
      _869 = _851 * 2.0f;
      _873 = ((_864.x * _867) - _850) + _842;
      _874 = ((_864.y * _869) - _851) + _843;
      _880 = _844 - _827;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _886 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_873, _874, _836), 0.0f);
      _891 = (uint)((uint)((int)(_852) | (int)(1))) + (uint)(51);
      _893 = (uint)((uint)(_891)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _902 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_893)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_893)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_891 & 20), 0));
      _909 = ((_902.x * _867) - _850) + _842;
      _910 = ((_902.y * _869) - _851) + _843;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _919 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_909, _910, _836), 0.0f);
      _926 = (uint)((uint)((int)(_852) | (int)(2))) + (uint)(51);
      _928 = (uint)((uint)(_926)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _937 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_928)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_928)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_926 & 21), 0));
      _944 = ((_937.x * _867) - _850) + _842;
      _945 = ((_937.y * _869) - _851) + _843;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _954 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_944, _945, _836), 0.0f);
      _961 = (uint)((uint)((int)(_852) | (int)(3))) + (uint)(51);
      _963 = (uint)((uint)(_961)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _972 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_963)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_963)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_961 & 22), 0));
      _979 = ((_972.x * _867) - _850) + _842;
      _980 = ((_972.y * _869) - _851) + _843;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _989 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_979, _980, _836), 0.0f);
      _996 = (uint)((uint)((int)(_852) | (int)(4))) + (uint)(51);
      _998 = (uint)((uint)(_996)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _1007 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_998)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_998)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_996 & 23), 0));
      _1014 = ((_1007.x * _867) - _850) + _842;
      _1015 = ((_1007.y * _869) - _851) + _843;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1024 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1014, _1015, _836), 0.0f);
      _1031 = (uint)((uint)((int)(_852) | (int)(5))) + (uint)(51);
      _1033 = (uint)((uint)(_1031)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _1042 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1033)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1033)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_1031 & 24), 0));
      _1049 = ((_1042.x * _867) - _850) + _842;
      _1050 = ((_1042.y * _869) - _851) + _843;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1059 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1049, _1050, _836), 0.0f);
      _1066 = (uint)((uint)((int)(_852) | (int)(6))) + (uint)(51);
      _1068 = (uint)((uint)(_1066)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _1077 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1068)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1068)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_1066 & 25), 0));
      _1084 = ((_1077.x * _867) - _850) + _842;
      _1085 = ((_1077.y * _869) - _851) + _843;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1094 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1084, _1085, _836), 0.0f);
      _1101 = (uint)((uint)((int)(_852) | (int)(7))) + (uint)(51);
      _1103 = (uint)((uint)(_1101)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _1112 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1103)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1103)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_1101 & 26), 0));
      _1119 = ((_1112.x * _867) - _850) + _842;
      _1120 = ((_1112.y * _869) - _851) + _843;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1129 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1119, _1120, _836), 0.0f);
      _1136 = (uint)((uint)((int)(_852) | (int)(8))) + (uint)(51);
      _1138 = (uint)((uint)(_1136)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _1147 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1138)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1138)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_1136 & 27), 0));
      _1154 = ((_1147.x * _867) - _850) + _842;
      _1155 = ((_1147.y * _869) - _851) + _843;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1164 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1154, _1155, _836), 0.0f);
      _1171 = (uint)((uint)((int)(_852) | (int)(9))) + (uint)(51);
      _1173 = (uint)((uint)(_1171)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _1182 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1173)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1173)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_1171 & 28), 0));
      _1189 = ((_1182.x * _867) - _850) + _842;
      _1190 = ((_1182.y * _869) - _851) + _843;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1199 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1189, _1190, _836), 0.0f);
      _1206 = (uint)((uint)((int)(_852) | (int)(10))) + (uint)(51);
      _1208 = (uint)((uint)(_1206)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _1217 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1208)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1208)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_1206 & 29), 0));
      _1224 = ((_1217.x * _867) - _850) + _842;
      _1225 = ((_1217.y * _869) - _851) + _843;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1234 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1224, _1225, _836), 0.0f);
      _1241 = (uint)((uint)((int)(_852) | (int)(11))) + (uint)(51);
      _1243 = (uint)((uint)(_1241)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _1252 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1243)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1243)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_1241 & 30), 0));
      _1259 = ((_1252.x * _867) - _850) + _842;
      _1260 = ((_1252.y * _869) - _851) + _843;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1269 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1259, _1260, _836), 0.0f);
      _1276 = (uint)((uint)((int)(_852) | (int)(12))) + (uint)(51);
      _1278 = (uint)((uint)(_1276)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _1287 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1278)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1278)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_1276 & 31), 0));
      _1294 = ((_1287.x * _867) - _850) + _842;
      _1295 = ((_1287.y * _869) - _851) + _843;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1304 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1294, _1295, _836), 0.0f);
      _1311 = (uint)((uint)((int)(_852) | (int)(13))) + (uint)(51);
      _1313 = (uint)((uint)(_1311)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _1322 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1313)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1313)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_1311 & 16), 0));
      _1329 = ((_1322.x * _867) - _850) + _842;
      _1330 = ((_1322.y * _869) - _851) + _843;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1339 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1329, _1330, _836), 0.0f);
      _1346 = (uint)((uint)((int)(_852) | (int)(14))) + (uint)(51);
      _1348 = (uint)((uint)(_1346)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _1357 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1348)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1348)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_1346 & 17), 0));
      _1364 = ((_1357.x * _867) - _850) + _842;
      _1365 = ((_1357.y * _869) - _851) + _843;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1374 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1364, _1365, _836), 0.0f);
      _1381 = (uint)((uint)((int)(_852) | (int)(15))) + (uint)(51);
      _1383 = (uint)((uint)(_1381)) >> 5;
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _1392 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1383)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_60)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1383)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_61)))) & 127), (_1381 & 18), 0));
      _1399 = ((_1392.x * _867) - _850) + _842;
      _1400 = ((_1392.y * _869) - _851) + _843;
      // [sem: _3__36__0__0__g_dynamicShadowColorArray_sampleLod]
      _1410 = __3__36__0__0__g_dynamicShadowColorArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1399, _1400, _836), 0.0f);
      _1416 = (((((((((((((((saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_909, _910, _836), _880)).x)) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_873, _874, _836), _880)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_944, _945, _836), _880)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_979, _980, _836), _880)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1014, _1015, _836), _880)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1049, _1050, _836), _880)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1084, _1085, _836), _880)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1119, _1120, _836), _880)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1154, _1155, _836), _880)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1189, _1190, _836), _880)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1224, _1225, _836), _880)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1259, _1260, _836), _880)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1294, _1295, _836), _880)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1329, _1330, _836), _880)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1364, _1365, _836), _880)).x))) + saturate(1.0f - ((__3__36__0__0__g_dynamicShadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_1399, _1400, _836), _880)).x))) * 0.0625f;
      _1417 = (((((((((((((((max(0.0f, (_844 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_909, _910, _836), 0.0f))).x))) + max(0.0f, (_844 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_873, _874, _836), 0.0f))).x)))) + max(0.0f, (_844 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_944, _945, _836), 0.0f))).x)))) + max(0.0f, (_844 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_979, _980, _836), 0.0f))).x)))) + max(0.0f, (_844 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1014, _1015, _836), 0.0f))).x)))) + max(0.0f, (_844 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1049, _1050, _836), 0.0f))).x)))) + max(0.0f, (_844 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1084, _1085, _836), 0.0f))).x)))) + max(0.0f, (_844 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1119, _1120, _836), 0.0f))).x)))) + max(0.0f, (_844 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1154, _1155, _836), 0.0f))).x)))) + max(0.0f, (_844 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1189, _1190, _836), 0.0f))).x)))) + max(0.0f, (_844 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1224, _1225, _836), 0.0f))).x)))) + max(0.0f, (_844 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1259, _1260, _836), 0.0f))).x)))) + max(0.0f, (_844 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1294, _1295, _836), 0.0f))).x)))) + max(0.0f, (_844 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1329, _1330, _836), 0.0f))).x)))) + max(0.0f, (_844 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1364, _1365, _836), 0.0f))).x)))) + max(0.0f, (_844 - (((float4)(__3__36__0__0__g_dynamicShadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_1399, _1400, _836), 0.0f))).x)))) * 0.0625f;
      _1472 = half(float(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)((half)(_919.x) + (half)(_886.x))) + (half)(_954.x))) + (half)(_989.x))) + (half)(_1024.x))) + (half)(_1059.x))) + (half)(_1094.x))) + (half)(_1129.x))) + (half)(_1164.x))) + (half)(_1199.x))) + (half)(_1234.x))) + (half)(_1269.x))) + (half)(_1304.x))) + (half)(_1339.x))) + (half)(_1374.x))) + ((half)((half)(_1410.x) * 2.0h))) * 0.05882353f);
      _1473 = half(float(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)((half)(_919.y) + (half)(_886.y))) + (half)(_954.y))) + (half)(_989.y))) + (half)(_1024.y))) + (half)(_1059.y))) + (half)(_1094.y))) + (half)(_1129.y))) + (half)(_1164.y))) + (half)(_1199.y))) + (half)(_1234.y))) + (half)(_1269.y))) + (half)(_1304.y))) + (half)(_1339.y))) + (half)(_1374.y))) + ((half)((half)(_1410.y) * 2.0h))) * 0.05882353f);
      _1474 = half(float(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)(((half)((half)(_919.z) + (half)(_886.z))) + (half)(_954.z))) + (half)(_989.z))) + (half)(_1024.z))) + (half)(_1059.z))) + (half)(_1094.z))) + (half)(_1129.z))) + (half)(_1164.z))) + (half)(_1199.z))) + (half)(_1234.z))) + (half)(_1269.z))) + (half)(_1304.z))) + (half)(_1339.z))) + (half)(_1374.z))) + ((half)((half)(_1410.z) * 2.0h))) * 0.05882353f);
      if (_829 == 1) {
        _1477 = float(_1472);
        _1478 = float(_1473);
        _1479 = float(_1474);
        _1480 = -0.0f - _714;
        _1635 = _1416;  // [sem: expr_sat]
        _1636 = _1417;  // [sem: expr_sat]
        _1637 = (half)(half((_1477 + _714) + (_1477 * _1480)));
        _1638 = (half)(half((_1478 + _714) + (_1478 * _1480)));
        _1639 = (half)(half((_1479 + _714) + (_1479 * _1480)));
      } else {
        _1635 = _1416;  // [sem: expr_sat]
        _1636 = _1417;  // [sem: expr_sat]
        _1637 = _1472;
        _1638 = _1473;
        _1639 = _1474;
      }
    }
    _1640 = (_828 != 0);
    _1642 = min(_556, select(_1640, _1635, 1.0f));
    _1646 = select((_712 != 0), select(_1640, (_1636 * 400.0f), 4e+06f), 1.0f);
    _1647 = _1646 + 0.98f;
    if (_172) {
      _1651 = _nearFieldShadowFlag.x;
      [branch]
      if (_1651 > 0.0f) {
        _1658 = _shadowAOParams.w;
        _1659 = (_1658 > 0.0f);
        _1660 = _154 + (_105 * 0.001f);
        _1661 = _155 + (_106 * 0.001f);
        _1662 = _156 + (_107 * 0.001f);
        if (_1659) {
          _1665 = _nearFieldShadowViewProjCompacted[0].x;
          _1666 = _nearFieldShadowViewProjCompacted[1].x;
          _1667 = _nearFieldShadowViewProjCompacted[2].x;
          _1669 = _nearFieldShadowViewProjCompacted[0].y;
          _1670 = _nearFieldShadowViewProjCompacted[1].y;
          _1671 = _nearFieldShadowViewProjCompacted[2].y;
          _1673 = _nearFieldShadowViewProjCompacted[0].z;
          _1674 = _nearFieldShadowViewProjCompacted[1].z;
          _1675 = _nearFieldShadowViewProjCompacted[2].z;
          _1677 = _nearFieldShadowViewProjCompacted[0].w;
          _1678 = _nearFieldShadowViewProjCompacted[1].w;
          _1679 = _nearFieldShadowViewProjCompacted[2].w;
          _1722 = (mad(_1673, _1662, mad(_1669, _1661, (_1665 * _1660))) + _1677);
          _1723 = (mad(_1674, _1662, mad(_1670, _1661, (_1666 * _1660))) + _1678);
          _1724 = (mad(_1675, _1662, mad(_1671, _1661, (_1667 * _1660))) + _1679);
        } else {
          _1694 = _nearFieldShadowViewProj[0].x;
          _1695 = _nearFieldShadowViewProj[1].x;
          _1696 = _nearFieldShadowViewProj[2].x;
          _1698 = _nearFieldShadowViewProj[0].y;
          _1699 = _nearFieldShadowViewProj[1].y;
          _1700 = _nearFieldShadowViewProj[2].y;
          _1702 = _nearFieldShadowViewProj[0].z;
          _1703 = _nearFieldShadowViewProj[1].z;
          _1704 = _nearFieldShadowViewProj[2].z;
          _1706 = _nearFieldShadowViewProj[0].w;
          _1707 = _nearFieldShadowViewProj[1].w;
          _1708 = _nearFieldShadowViewProj[2].w;
          _1722 = (mad(_1702, _1662, mad(_1698, _1661, (_1694 * _1660))) + _1706);
          _1723 = (mad(_1703, _1662, mad(_1699, _1661, (_1695 * _1660))) + _1707);
          _1724 = (mad(_1704, _1662, mad(_1700, _1661, (_1696 * _1660))) + _1708);
        }
        if (!or(or(or((_1722 < -1.0f), (_1722 > 1.0f)), or((_1723 < -1.0f), (_1723 > 1.0f))), or((_1724 < 0.0f), (_1724 > 1.0f)))) {
          _1737 = (float)((uint)((uint)(_169)));
          _1748 = (frac(((_1737 * 92.0f) + _62) * 0.0078125f) * 128.0f) + -64.34062f;
          _1749 = (frac(((_1737 * 71.0f) + _63) * 0.0078125f) * 128.0f) + -72.46562f;
          _1754 = frac(dot(float3((_1748 * _1748), (_1749 * _1749), (_1749 * _1748)), float3(20.390625f, 60.703125f, 2.4281209f)));
          _1760 = _bufferSizeAndInvSize.x;
          _1771 = (uint)((uint)((_1760 * _63) + _62)) + (uint)((uint)((((int)((uint)((uint)((uint)(_169)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_169)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_169)) >> 5) + (int)(-939442524))));
          _1779 = (uint)((uint)((((int)((uint)((uint)((uint)(_1771)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1771)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1771)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_169));
          _1787 = (uint)((uint)((((int)((uint)((uint)((uint)(_1779)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1779)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1779)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1771));
          _1795 = (uint)((uint)((((int)((uint)((uint)((uint)(_1787)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1787)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1787)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1779));
          _1803 = (uint)((uint)((((int)((uint)((uint)((uint)(_1795)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1795)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1795)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1787));
          _1811 = (uint)((uint)((((int)((uint)((uint)((uint)(_1803)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1803)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1803)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1795));
          _1819 = (uint)((uint)((((int)((uint)((uint)((uint)(_1811)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1811)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1811)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1803));
          _1827 = (uint)((uint)((((int)((uint)((uint)((uint)(_1819)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1819)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1819)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1811));
          _1835 = (uint)((uint)((((int)((uint)((uint)((uint)(_1827)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1827)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1827)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1819));
          _1843 = (uint)((uint)((((int)((uint)((uint)((uint)(_1835)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1835)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1835)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1827));
          _1851 = (uint)((uint)((((int)((uint)((uint)((uint)(_1843)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1843)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1843)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1835));
          _1859 = (uint)((uint)((((int)((uint)((uint)((uint)(_1851)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1851)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1851)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1843));
          _1867 = (uint)((uint)((((int)((uint)((uint)((uint)(_1859)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1859)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1859)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1851));
          _1875 = (uint)((uint)((((int)((uint)((uint)((uint)(_1867)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1867)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1867)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1859));
          _1883 = (uint)((uint)((((int)((uint)((uint)((uint)(_1875)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1875)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1875)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1867));
          _1891 = (uint)((uint)((((int)((uint)((uint)((uint)(_1883)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1883)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1883)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1875));
          _1893 = ((_1883 & 16777215) == 0);
          if (_1893) {
            _1904 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1891)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1891)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1891)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1883))));
          } else {
            _1904 = _1883;
          }
          _1909 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_1904)) * (uint)(48271))) & 16777215)))) * 3.8146377e-06f);
          _1922 = (frac((((float)((uint)((uint)(_1909)))) * 0.015625f) + (((float)((uint)((uint)(((int)((uint)(_1754 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f)) * 2.0f) + -1.0f;
          _1923 = (((float)((uint)((uint)(reversebits(_1909) ^ ((int)((uint)(_1754 * 2.8747837e+08f))))))) * 4.656613e-10f) + -1.0f;
          _1925 = rsqrt(dot(float2(_1922, _1923), float2(_1922, _1923)));  // [sem: invLength]
          _1926 = _1925 * _1922;
          _1927 = _1923 * _1925;
          _1928 = -0.0f - _1927;
          if (_1893) {
            _1940 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1891)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1891)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1891)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1883))));
          } else {
            _1940 = _1883;
          }
          _1945 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_1940)) * (uint)(48271))) & 16777215)))) * 9.5307826e-07f);
          if (_1659) {
            _1948 = _nearFieldShadowBoundsMax.w;
            _1954 = max(3.0517578e-05f, (min(0.0003f, (_1948 * 0.00048828125f)) / _1948));
          } else {
            _1954 = 0.00048828125f;
          }
          _1967 = 0.0f;
          _1968 = 0;
          while(true) {
            _1971 = ((int)((uint)((uint)((uint)(_1968)) << 2) + (uint)((uint)(_1945)))) & 15;
            _1980 = (_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1971)) * (uint)(2))))), 31u)]) * _1954;
            _1981 = (_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1971)) * (uint)(2))))), 31u)]) * _1954;
            _1997 = (1.0f - ((__3__36__0__0__g_nearFieldShadowDepth.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float2((((_1722 * 0.5f) + 0.5f) + mad(_1927, _1981, (_1980 * _1926))), ((0.5f - (_1723 * 0.5f)) + mad(_1926, _1981, (_1980 * _1928)))), (_1724 + -4e-05f))).x)) + _1967;
            _1998 = (int)(_1968) + (int)(1);
            if (!(_1998 == 4)) {
              _1967 = _1997;
              _1968 = _1998;
              continue;
            }
            break;
            break;
          }
          _1960 = _154 - (_105 * 0.012f);
          _1961 = _155 - (_106 * 0.012f);
          _1962 = _156 - (_107 * 0.012f);
          _1964 = _shadowAOParams.w;
          if (_1964 > 0.0f) {
            _2002 = _nearFieldShadowViewProjCompacted[0].x;
            _2003 = _nearFieldShadowViewProjCompacted[1].x;
            _2004 = _nearFieldShadowViewProjCompacted[2].x;
            _2006 = _nearFieldShadowViewProjCompacted[0].y;
            _2007 = _nearFieldShadowViewProjCompacted[1].y;
            _2008 = _nearFieldShadowViewProjCompacted[2].y;
            _2010 = _nearFieldShadowViewProjCompacted[0].z;
            _2011 = _nearFieldShadowViewProjCompacted[1].z;
            _2012 = _nearFieldShadowViewProjCompacted[2].z;
            _2014 = _nearFieldShadowViewProjCompacted[0].w;
            _2015 = _nearFieldShadowViewProjCompacted[1].w;
            _2016 = _nearFieldShadowViewProjCompacted[2].w;
            _2059 = (mad(_2010, _1962, mad(_2006, _1961, (_2002 * _1960))) + _2014);
            _2060 = (mad(_2011, _1962, mad(_2007, _1961, (_2003 * _1960))) + _2015);
            _2061 = (mad(_2012, _1962, mad(_2008, _1961, (_2004 * _1960))) + _2016);
          } else {
            _2031 = _nearFieldShadowViewProj[0].x;
            _2032 = _nearFieldShadowViewProj[1].x;
            _2033 = _nearFieldShadowViewProj[2].x;
            _2035 = _nearFieldShadowViewProj[0].y;
            _2036 = _nearFieldShadowViewProj[1].y;
            _2037 = _nearFieldShadowViewProj[2].y;
            _2039 = _nearFieldShadowViewProj[0].z;
            _2040 = _nearFieldShadowViewProj[1].z;
            _2041 = _nearFieldShadowViewProj[2].z;
            _2043 = _nearFieldShadowViewProj[0].w;
            _2044 = _nearFieldShadowViewProj[1].w;
            _2045 = _nearFieldShadowViewProj[2].w;
            _2059 = (mad(_2039, _1962, mad(_2035, _1961, (_2031 * _1960))) + _2043);
            _2060 = (mad(_2040, _1962, mad(_2036, _1961, (_2032 * _1960))) + _2044);
            _2061 = (mad(_2041, _1962, mad(_2037, _1961, (_2033 * _1960))) + _2045);
          }
          _2063 = 0.0f;
          _2064 = 0;
          while(true) {
            _2067 = ((int)((uint)((uint)((uint)(_2064)) << 2) + (uint)((uint)(_1945)))) & 15;
            _2076 = (_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_2067)) * (uint)(2))))), 31u)]) * _1954;
            _2077 = (_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_2067)) * (uint)(2))))), 31u)]) * _1954;
            _2094 = max(0.0f, (_2061 - ((__3__36__0__0__g_nearFieldShadowDepth.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((((_2059 * 0.5f) + 0.5f) + mad(_1927, _2077, (_2076 * _1926))), ((0.5f - (_2060 * 0.5f)) + mad(_1926, _2077, (_2076 * _1928)))), 0.0f)).x))) + _2063;
            _2095 = (int)(_2064) + (int)(1);
            if (!(_2095 == 4)) {
              _2063 = _2094;
              _2064 = _2095;
              continue;
            }
            break;
            break;
          }
          _2104 = min(_1642, (_1997 * 0.25f));
          _2105 = max((select(_172, _1647, _1646) + -0.98f), max(0.002f, (_2094 * 25.0f)));
        } else {
          _2104 = _1642;
          _2105 = _1647;
        }
      } else {
        _2104 = _1642;
        _2105 = _1647;
      }
    } else {
      _2104 = _1642;
      _2105 = _1646;
    }
    _2115 = _shadowAOParams.x;
    _2118 = (_2104 - (_2115 * _2104)) + _2115;
    [branch]
    if (_2118 > 0.0f) {
      _2128 = _78 & 126;
      _2129 = (_2128 == 64);
      _2130 = (_82 == 66);
      _2131 = or(_2129, _2130);
      _2132 = select(_2131, 2.0f, 4.0f);
      _2135 = _sunDirection.y;
      bool __branch_chain_2127;
      if (_2135 > 0.0f) {
        __branch_chain_2127 = true;
      } else {
        _2139 = _moonDirection.y;
        if (_2135 > _2139) {
          __branch_chain_2127 = true;
        } else {
          __branch_chain_2127 = false;
        }
      }
      if (__branch_chain_2127) {
        _2142 = _sunDirection.x;
        _2143 = _sunDirection.z;
        _2148 = _2142;
        _2149 = _2135;
        _2150 = _2143;
      } else {
        _2145 = _moonDirection.x;
        _2146 = _moonDirection.z;
        _2148 = _2145;
        _2149 = _2139;
        _2150 = _2146;
      }
      _2151 = _60 & 3;
      _2155 = _61 & 3;
      _2161 = (uint)((uint)((uint)(_169)) * (uint)(1551)) + (uint)((uint)((int)(((int)((int)((int)(_2155) << 1) | (int)(_2155)) << 1) & 10) | (int)(((int)((int)(_2151) << 1) | (int)(_2151)) & 5)));
      _2166 = (int)(((int)((uint)((uint)(_2161)) << 2)) & -858993460) | (int)(((uint)((uint)(_2161)) >> 2) & 858993459);
      _2171 = (int)(((int)((uint)((uint)(_2166)) << 1)) & 10) | (int)(((uint)((uint)(_2166)) >> 1) & 21);
      _2173 = _frameNumber.x;
      _2174 = (float)((uint)((uint)(_2173)));
      _2185 = (frac(((_2174 * 92.0f) + _62) * 0.0078125f) * 128.0f) + -64.34062f;
      _2186 = (frac(((_2174 * 71.0f) + _63) * 0.0078125f) * 128.0f) + -72.46562f;
      _2191 = frac(dot(float3((_2185 * _2185), (_2186 * _2186), (_2186 * _2185)), float3(20.390625f, 60.703125f, 2.4281209f)));
      _2206 = _shadowAOParams.z;
      _2207 = frac((((float)((uint)((uint)(((int)((uint)(_2191 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_2171)))) * 0.03125f)) * 6.2831855f;
      _2211 = (((1.0f - _2206) * 2.3283064e-10f) * ((float)((uint)((uint)(reversebits(_2171) ^ ((int)((uint)(_2191 * 2.8747837e+08f)))))))) + _2206;
      _2214 = sqrt(1.0f - (_2211 * _2211));
      _2217 = cos(_2207) * _2214;
      _2218 = sin(_2207) * _2214;
      _2220 = select((_2150 >= 0.0f), 1.0f, -1.0f);
      _2223 = -0.0f - (1.0f / (_2220 + _2150));
      _2224 = _2149 * _2223;
      _2225 = _2224 * _2148;
      _2226 = _2220 * _2148;
      _2235 = mad(_2211, _2148, mad(_2218, _2225, ((((_2226 * _2148) * _2223) + 1.0f) * _2217)));
      _2239 = mad(_2211, _2149, mad(_2218, (_2220 + (_2224 * _2149)), ((_2217 * _2220) * _2225)));
      _2243 = mad(_2211, _2150, mad(_2218, (-0.0f - _2149), (-0.0f - (_2226 * _2217))));
      _2244 = select(_2129, 10, 8);
      if (!_172) {
        _2250 = min(0.5f, ((_117 * 0.0025f) + 0.25f));
      } else {
        _2250 = 1.0f;
      }
      _2256 = ((abs(_2149) * (select(_2131, 12.0f, 2.0f) - _2132)) + _2132) * select(_172, 0.01f, 0.1f);
      if (!_172) {
        _2266 = max((_117 * select(or((_82 == 40), ((uint)((int)(_82) + (int)(-11)) < (uint)9)), 0.008f, 0.03f)), _2256);
      } else {
        _2266 = _2256;
      }
      _2278 = _terrainNormalParams.z;
      _2279 = (_2278 > 0.0f);
      if (_2279) {
        _2283 = (float)((uint)((uint)(((int)((uint)((uint)(_2173)) * (uint)(73))) & 255)));
        _2444 = frac(frac(dot(float2(((_2283 * 32.665f) + _62), ((_2283 * 11.815f) + _63)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
      } else {
        _2294 = _bufferSizeAndInvSize.x;
        _2305 = (uint)((uint)((_2294 * _63) + _62)) + (uint)((uint)((((int)((uint)((uint)((uint)(_2173)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2173)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_2173)) >> 5) + (int)(-939442524))));
        _2313 = (uint)((uint)((((int)((uint)((uint)((uint)(_2305)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2305)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_2305)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2173));
        _2321 = (uint)((uint)((((int)((uint)((uint)((uint)(_2313)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2313)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_2313)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2305));
        _2329 = (uint)((uint)((((int)((uint)((uint)((uint)(_2321)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2321)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_2321)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2313));
        _2337 = (uint)((uint)((((int)((uint)((uint)((uint)(_2329)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2329)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_2329)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2321));
        _2345 = (uint)((uint)((((int)((uint)((uint)((uint)(_2337)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2337)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_2337)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2329));
        _2353 = (uint)((uint)((((int)((uint)((uint)((uint)(_2345)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2345)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_2345)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2337));
        _2361 = (uint)((uint)((((int)((uint)((uint)((uint)(_2353)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2353)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_2353)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2345));
        _2369 = (uint)((uint)((((int)((uint)((uint)((uint)(_2361)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2361)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_2361)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2353));
        _2377 = (uint)((uint)((((int)((uint)((uint)((uint)(_2369)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2369)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_2369)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2361));
        _2385 = (uint)((uint)((((int)((uint)((uint)((uint)(_2377)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2377)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_2377)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2369));
        _2393 = (uint)((uint)((((int)((uint)((uint)((uint)(_2385)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2385)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_2385)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2377));
        _2401 = (uint)((uint)((((int)((uint)((uint)((uint)(_2393)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2393)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_2393)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2385));
        _2409 = (uint)((uint)((((int)((uint)((uint)((uint)(_2401)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2401)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_2401)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2393));
        _2417 = (uint)((uint)((((int)((uint)((uint)((uint)(_2409)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2409)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_2409)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2401));
        _2425 = (uint)((uint)((((int)((uint)((uint)((uint)(_2417)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2417)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_2417)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2409));
        if ((_2417 & 16777215) == 0) {
          _2438 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_2425)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2425)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_2425)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2417))));
        } else {
          _2438 = _2417;
        }
        _2444 = (((float)((uint)((uint)(((int)((uint)((uint)(_2438)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f);
      }
      if (and((_82 == 15), (!or(_2130, and((_82 != 15), ((uint)((int)(_82) + (int)(-12)) < (uint)7)))))) {
        _2456 = ((10.0f - (saturate(_117 * 0.001f) * 9.0f)) * _2444);
      } else {
        _2456 = _2444;
      }
      if (!_2279) {
        _2460 = saturate(_117 * 0.0625f) * 0.05f;
        _2465 = (_2460 * _105);
        _2466 = (_2460 * _106);
        _2467 = (_2460 * _107);
      } else {
        _2465 = 0.0f;
        _2466 = 0.0f;
        _2467 = 0.0f;
      }
      _2468 = _2465 + _154;
      _2469 = _2466 + _155;
      _2470 = _2467 + _156;
      _2472 = _viewRelative[2].x;
      _2474 = _viewRelative[2].y;
      _2476 = _viewRelative[2].z;
      _2478 = _viewRelative[2].w;
      _2482 = mad(_2476, _2470, mad(_2474, _2469, (_2472 * _2468))) + _2478;
      _2485 = mad(_2476, _2243, mad(_2474, _2239, (_2472 * _2235)));
      _2489 = _nearFarProj.x;
      _2493 = select((((_2485 * _2266) + _2482) < _2489), ((_2489 - _2482) / _2485), _2266);
      _2495 = _viewProjRelative[0].x;
      _2496 = _viewProjRelative[1].x;
      _2497 = _viewProjRelative[2].x;
      _2498 = _viewProjRelative[3].x;
      _2500 = _viewProjRelative[0].y;
      _2501 = _viewProjRelative[1].y;
      _2502 = _viewProjRelative[2].y;
      _2503 = _viewProjRelative[3].y;
      _2505 = _viewProjRelative[0].z;
      _2506 = _viewProjRelative[1].z;
      _2507 = _viewProjRelative[2].z;
      _2508 = _viewProjRelative[3].z;
      _2510 = _viewProjRelative[0].w;
      _2511 = _viewProjRelative[1].w;
      _2512 = _viewProjRelative[2].w;
      _2513 = _viewProjRelative[3].w;
      _2525 = mad(_2507, _2470, mad(_2502, _2469, (_2497 * _2468))) + _2512;
      _2529 = mad(_2508, _2470, mad(_2503, _2469, (_2498 * _2468))) + _2513;
      _2533 = (_2493 * _2235) + _2468;
      _2534 = (_2493 * _2239) + _2469;
      _2535 = (_2493 * _2243) + _2470;
      _2551 = mad(_2508, _2535, mad(_2503, _2534, (_2498 * _2533))) + _2513;
      _2552 = (mad(_2505, _2470, mad(_2500, _2469, (_2495 * _2468))) + _2510) / _2529;
      _2553 = (mad(_2506, _2470, mad(_2501, _2469, (_2496 * _2468))) + _2511) / _2529;
      _2554 = _2525 / _2529;
      _2558 = ((mad(_2505, _2535, mad(_2500, _2534, (_2495 * _2533))) + _2510) / _2551) - _2552;
      _2559 = ((mad(_2506, _2535, mad(_2501, _2534, (_2496 * _2533))) + _2511) / _2551) - _2553;
      _2562 = 1.0f / ((float)((uint)((uint)(_2244))));
      _2573 = max(_2562, (1.0f / min(1.0f, (max(((_830 * 0.5f) * abs(_2558)), ((_831 * 0.5f) * abs(_2559))) * _2562))));
      _2574 = _2573 * (((mad(_2507, _2535, mad(_2502, _2534, (_2497 * _2533))) + _2512) / _2551) - _2554);
      _2580 = _proj[2].z;
      _2581 = _proj[3].z;
      _2593 = ((_2250 * 0.5f) * max(abs(_2574), (_2554 - ((mad(_2580, _117, 0.0f) + _2525) / (mad(_2581, _117, 0.0f) + _2529))))) * max(0.0625f, _2562);
      _2594 = _2573 * _2562;
      _2596 = (_2558 * 0.5f) * _2594;
      _2598 = (_2559 * -0.5f) * _2594;
      _2599 = _2574 * _2562;
      _2606 = max(_2456, (1.0f / max((abs(_2596) * _830), (abs(_2598) * _831))));
      _2613 = 0.5f / _830;
      _2615 = (((_2552 * 0.5f) + 0.5f) + (_2606 * _2596));
      _2616 = ((0.5f - (_2553 * 0.5f)) + (_2606 * _2598));
      _2617 = ((_2606 * _2599) + _2554);
      _2618 = _2456;
      // [sem: expr_sat]
      _2619 = saturate(((_117 * 0.01f) * (1.0f - saturate(dot(float3(_105, _106, _107), float3((-0.0f - (_154 * _158)), (-0.0f - (_155 * _158)), (-0.0f - (_156 * _158))))))) + 0.01f);
      _2620 = 0;
      _2621 = 0;
      _2622 = 0.0f;
      _2623 = 0.0f;
      int __loop_exit_2614 = -1;
      while(true) {
        // [sem: _3__36__0__0__g_depthStencil_load]
        _2632 = __3__36__0__0__g_depthStencil.Load(int3(((int)(min(max(_2615, _2613), (1.0f - _2613)) * _830)), ((int)(_2616 * _831)), 0));
        _2634 = (uint)((uint)(_2632.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2637 = ((float)((uint)((uint)(_2632.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _2638 = _2634 & 127;
        _2639 = (_2620 == 0);
        _2640 = select(_2639, 1.0f, _2619);
        _2642 = _nearFarProj.x;
        _2644 = _2642 / max(1e-07f, _2637);
        _2647 = _2644 - (_2642 / max(1e-07f, _2617));
        _2651 = (abs((_2617 + _2593) - _2637) < _2593);
        _2652 = (int)(uint)(_2651);
        if (_2651) {
          bool __defer_2653_2689 = false;
          if (or((_2638 == 7), or((_2638 == 52), or(((_2634 & 126) == 66), or(((uint)((int)(_2638) + (int)(-5)) < (uint)2), or((_2638 == 107), or((_2638 == 26), or(((uint)((int)(_2638) + (int)(-27)) < (uint)2), or((_2638 == 106), or(((_2634 & 125) == 105), or((_2638 == 18), or((_2638 == 40), ((uint)((int)(_2638) + (int)(-19)) < (uint)2))))))))))))) {
            _2690 = true;
            __defer_2653_2689 = true;
          } else {
            if (and((_2638 != 67), ((uint)((int)(_2638) + (int)(-51)) < (uint)17))) {
              _2690 = (_2644 < 32.0f);
              __defer_2653_2689 = true;
            } else {
              _2697 = _2652;
            }
          }
          if (__defer_2653_2689) {
            _2697 = ((int)(uint)((int)(and((_2647 < 0.0f), (_2647 > select(_2690, -0.08f, -1.0f))))));
          }
        } else {
          _2697 = _2652;
        }
        if (!(_2697 == 0)) {
          if ((uint)_2638 > (uint)11) {
            if (!((uint)_2638 < (uint)16)) {
              if (!(_2638 == 17)) {
                if (!(_2638 == 16)) {
                  if (!or((_2638 == 18), or((_2638 == 107), ((uint)((int)(_2638) + (int)(-19)) < (uint)2)))) {
                    if (!(_2638 == 66)) {
                      if (!(_2638 == 40)) {
                        _2722 = 0.0f;
                      } else {
                        _2722 = 0.15f;
                      }
                    } else {
                      _2722 = 0.1f;
                    }
                  } else {
                    _2722 = 0.15f;
                  }
                } else {
                  _2722 = 0.1f;
                }
              } else {
                _2722 = 0.7f;
              }
            } else {
              _2722 = 0.9f;
            }
          } else {
            if (!(_2638 == 11)) {
              _2722 = 0.0f;
            } else {
              _2722 = 0.1f;
            }
          }
          _2724 = saturate(_2644 * 0.015625f);  // [sem: expr_sat]
          _2727 = (1.0f - _2724) + (_2724 * _2722);
          _2742 = _2638;
          // [sem: expr_sat]
          _2743 = saturate(((saturate(1.0f - ((_2727 * _2727) * _2722)) * (1.0f - _2623)) * saturate((-0.0f - _2647) / (_2618 * 0.0046548597f))) + _2623);
        } else {
          _2742 = _2621;
          _2743 = _2623;  // [sem: expr_sat]
        }
        if (and((_2638 != 0), (_2743 > 0.95f))) {
          __loop_exit_2614 = 0;
          break;
        } else {
          if ((uint)_2620 < (uint)((int)(_2244) + (int)(-1))) {
            _2767 = ((_2640 * _2596) + _2615);
            _2768 = ((_2640 * _2598) + _2616);
            _2769 = ((_2640 * _2599) + _2617);
            _2770 = (_2640 + _2618);
            _2771 = _2637;
          } else {
            _2767 = _2615;
            _2768 = _2616;
            _2769 = _2617;
            _2770 = _2618;
            _2771 = _2622;
          }
          _2772 = (int)(_2620) + (int)(1);
          if ((uint)_2772 < (uint)_2244) {
            _2615 = _2767;
            _2616 = _2768;
            _2617 = _2769;
            _2618 = _2770;
            _2619 = _2640;  // [sem: expr_sat]
            _2620 = _2772;
            _2621 = _2742;
            _2622 = _2771;
            _2623 = _2743;
            continue;
          } else {
            _2784 = 0.0f;
            _2785 = 0.0f;
            _2786 = -1.0f;
            _2787 = 0.0f;
            _2788 = _2742;
          }
        }
        __loop_exit_2614 = 1;
        break;
        break;
      }
      if (__loop_exit_2614 == 0) {
        if (!_2639) {
          _2775 = (saturate((_2622 - _2637) / (_2622 - _2617)) - min(_2618, _2640));
        } else {
          _2775 = 0.0f;
        }
        _2784 = ((_2775 * _2596) + _2615);
        _2785 = ((_2775 * _2598) + _2616);
        _2786 = ((_2775 * _2599) + _2617);
        _2787 = _2637;
        _2788 = _2638;
      }
      _2792 = (_2743 > 0.0f);
      bool __defer_2783_2803 = false;
      if (_2786 > 0.0f) {
        if (or(_2792, and(and((_2784 >= 0.0f), (_2784 <= 1.0f)), and((_2785 >= 0.0f), (_2785 <= 1.0f))))) {
          __defer_2783_2803 = true;
        } else {
          _2974 = 0.0f;
        }
      } else {
        if (_2792) {
          __defer_2783_2803 = true;
        } else {
          _2974 = 0.0f;
        }
      }
      if (__defer_2783_2803) {
        _2806 = (_2784 * 2.0f) + -1.0f;
        _2807 = 1.0f - (_2785 * 2.0f);
        _2809 = _invViewProjRelative[0].x;
        _2810 = _invViewProjRelative[1].x;
        _2811 = _invViewProjRelative[2].x;
        _2812 = _invViewProjRelative[3].x;
        _2814 = _invViewProjRelative[0].y;
        _2815 = _invViewProjRelative[1].y;
        _2816 = _invViewProjRelative[2].y;
        _2817 = _invViewProjRelative[3].y;
        _2819 = _invViewProjRelative[0].z;
        _2820 = _invViewProjRelative[1].z;
        _2821 = _invViewProjRelative[2].z;
        _2822 = _invViewProjRelative[3].z;
        _2824 = _invViewProjRelative[0].w;
        _2825 = _invViewProjRelative[1].w;
        _2826 = _invViewProjRelative[2].w;
        _2827 = _invViewProjRelative[3].w;
        _2843 = mad(_2822, _2786, mad(_2817, _2807, (_2812 * _2806))) + _2827;
        if (!(_2788 == 19)) {
          if (_2788 == 2) {
            if (!(_82 == 2)) {
              _2869 = 0.0f;
              _2871 = _2869;
            } else {
              _2871 = 20.0f;
            }
          } else {
            if (_2788 == 3) {
              _2869 = 0.0f;
              _2871 = _2869;
            } else {
              if (_2788 == 21) {
                if (!(_82 == 21)) {
                  _2869 = 0.0f;
                  _2871 = _2869;
                } else {
                  _2871 = 20.0f;
                }
              } else {
                _2860 = (_2788 == 22);
                if (!and((_82 == 22), _2860)) {
                  _2869 = select(_2860, 0.0f, 1.0f);
                  _2871 = _2869;
                } else {
                  _2871 = 20.0f;
                }
              }
            }
          }
        } else {
          _2869 = 1.0f;
          _2871 = _2869;
        }
        if (and(_560, (_2743 == 1.0f))) {
          // [sem: expr_sat]
          _2895 = saturate(((((_2266 * 0.9375f) - max(0.0f, dot(float3(_2235, _2239, _2243), float3((((mad(_2819, _2786, mad(_2814, _2807, (_2809 * _2806))) + _2824) / _2843) - _2468), (((mad(_2820, _2786, mad(_2815, _2807, (_2810 * _2806))) + _2825) / _2843) - _2469), (((mad(_2821, _2786, mad(_2816, _2807, (_2811 * _2806))) + _2826) / _2843) - _2470))))) * ((_117 * 0.015625f) + 1.5f)) / _2266) * 0.9375f);
        } else {
          _2895 = _2743;  // [sem: expr_sat]
        }
        _2896 = _2895 * saturate(exp2(min(0.0f, (((_117 * 0.019f) + 0.1f) + (_2871 * ((_2642 / max(1e-07f, _2787)) - (_2642 / max(1e-07f, _2786)))))) * 1.442695f));
        _2897 = _2788 & -2;
        bool __defer_2894_2907 = false;
        if (!(_2897 == 6)) {
          bool __defer_2899_2909 = false;
          if ((((_82 == 33) && (_2788 == 33)) || (!(_82 == 33) && (and((_82 == 53), (_2788 == 53)))))) {
            __defer_2894_2907 = true;
          } else {
            __defer_2899_2909 = true;
          }
          if (__defer_2899_2909) {
            bool __defer_2909_2963 = false;
            if (!(or((_2788 == 52), (_2897 == 66))) || ((or((_2788 == 52), (_2897 == 66))) && (!(or((_2128 == 66), (_82 == 52)))))) {
              __defer_2909_2963 = true;
            } else {
              _2919 = _bufferSizeAndInvSize.x;
              _2920 = _bufferSizeAndInvSize.y;
              _2926 = __3__36__0__0__g_baseColor.Load(int3(((int)(_2919 * _2784)), ((int)(_2920 * _2785)), 0));  // [sem: _3__36__0__0__g_baseColor_load]
              _2932 = ((float)((uint)((uint)(((uint)((uint)(_2926.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2935 = ((float)((uint)((uint)(_2926.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2939 = ((float)((uint)((uint)(((uint)((uint)(_2926.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _2940 = _2932 * _2932;
              _2941 = _2935 * _2935;
              _2942 = _2939 * _2939;
              _2974 = (saturate(1.0f - (dot(float3((((_2940 * 0.61312f) + (_2941 * 0.33951f)) + (_2942 * 0.04737f)), (((_2940 * 0.0702f) + (_2941 * 0.91636f)) + (_2942 * 0.01345f)), (((_2940 * 0.02062f) + (_2941 * 0.10958f)) + (_2942 * 0.8698f))), float3(0.212671f, 0.71516f, 0.072169f)) * 0.875f)) * _2896);
            }
            if (__defer_2909_2963) {
              if (!_172) {
                if ((uint)((int)((uint)((uint)(_2788)) + (uint)(-51))) < (uint)17) {
                  _2971 = saturate(_117 * 0.03125f);  // [sem: expr_sat]
                } else {
                  _2971 = 1.0f;  // [sem: expr_sat]
                }
                _2974 = (_2971 * _2896);
              } else {
                _2974 = _2896;
              }
            }
          }
        } else {
          __defer_2894_2907 = true;
        }
        if (__defer_2894_2907) {
          _2974 = (_2896 * 0.01f);
        }
      }
      _2978 = saturate(1.0f - _2974);  // [sem: expr_sat]
    } else {
      _2978 = 1.0f;  // [sem: expr_sat]
    }
    _2979 = min(_2118, _2978);
    _2996 = float(saturate((half)(half(_2979 * float(_1637)))));
    _2997 = float(saturate((half)(half(_2979 * float(_1638)))));
    _2998 = float(saturate((half)(half(_2979 * float(_1639)))));
    _2999 = saturate((1.0f - _556) + (exp2(log2(saturate(_2105)) * 0.45454544f) * _556));  // [sem: expr_sat]
  }
  __3__38__0__1__g_shadowColorResultUAV[int2(_60, _61)] = float4((half)(half(_2996)), (half)(half(_2997)), (half)(half(_2998)), (half)(half(_2999)));
}
