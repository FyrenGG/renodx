struct PostProcessUnderwaterStruct {
  uint _causticsTexture;
  uint _heatHazeLookupTexture;
  float _lightThreshHold;
  float _shaftStretchLength;
  float _shaftIntensity;
  float _shaftDecay;
  float _blurStrength;
  float _blurDecay;
  float _surfaceEdgeWidth;
  float _wobbleScale;
  float _wobbleSpeed;
  float _wobbleStrength;
  float _hazeStrength;
  float _hazeScale;
  float _hazeSpeed;
  float _chromaticAberrationStrength;
  float _chromaticAberrationFalloff;
  float _underWaterSaturation;
  float _causticsSplit;
  float _causticsStrength;
  uint _causticsTint;
  float _causticsSpeed;
  float _causticsLuminanceMaskStrength;
  float _causticsWorldScale;
  float _causticsSmallWorldScale;
  float _causticsSmallStrength;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float> __3__36__0__0__g_waterDepthTop : register(t105, space36);

Texture2D<float> __3__36__0__0__g_waterDepthTopDetail : register(t106, space36);

Texture2D<float> __3__36__0__0__g_waterDepthBottom : register(t107, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthTop : register(t108, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthBottom : register(t124, space36);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t63, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t12, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t22, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t18, space36);

Texture2D<float4> __3__36__0__0__g_gbufferNormal : register(t69, space36);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b16, space35) {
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
  float2 _sceneConstantDummy : packoffset(c172.z);
};

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b31, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__WaterConstantBuffer : register(b2, space35) {
  float4 _waterDepthFieldSize : packoffset(c000.x);
  float4 _waterDepthFieldTextureSize : packoffset(c001.x);
  float4 _waterDepthMinMax : packoffset(c002.x);
  column_major float4x4 _waterDepthViewProjRelative : packoffset(c003.x);
  column_major float4x4 _waterDepthViewProjRelativeInv : packoffset(c007.x);
  float4 _waterDepthFrustumPlanes[6] : packoffset(c011.x);
  float4 _waterReadbackTextureSize : packoffset(c017.x);
  column_major float4x4 _waterReadbackViewProjRelative : packoffset(c018.x);
  column_major float4x4 _waterReadbackViewProjRelativeInv : packoffset(c022.x);
  float4 _waterDepthDetailFieldSize : packoffset(c026.x);
  float4 _waterDepthDetailFieldTextureSize : packoffset(c027.x);
  column_major float4x4 _waterDepthDetailViewProjRelative : packoffset(c028.x);
  column_major float4x4 _waterDepthDetailViewProjRelativeInv : packoffset(c032.x);
  float4 _waterDepthDetailFrustumPlanes[6] : packoffset(c036.x);
  float4 _ripplePivot : packoffset(c042.x);
  float4 _rippleFieldSize : packoffset(c043.x);
  float4 _rippleFieldTextureSize : packoffset(c044.x);
  float4 _shallowWaterPivot : packoffset(c045.x);
  float4 _shallowWaterFieldSize : packoffset(c046.x);
  float4 _shallowWaterFieldTextureSize : packoffset(c047.x);
};

cbuffer __3__35__0__0__SeaConstantBuffer : register(b0, space35) {
  float _seaBaseline : packoffset(c000.x);
  float _seaBaselinePrev : packoffset(c000.y);
  float _seaBaselineLow : packoffset(c000.z);
  float _seaDryBaseLine : packoffset(c000.w);
  float _cascadeSize1 : packoffset(c001.x);
  float _cascadeSize2 : packoffset(c001.y);
  float _cascadeSize3 : packoffset(c001.z);
  float _cascadeSize4 : packoffset(c001.w);
  float _cascadeAmplitude1 : packoffset(c002.x);
  float _cascadeAmplitude2 : packoffset(c002.y);
  float _cascadeAmplitude3 : packoffset(c002.z);
  float _cascadeAmplitude4 : packoffset(c002.w);
  float _choppyScale : packoffset(c003.x);
  float _seaExtinctionCoefficient : packoffset(c003.y);
  float _underWaterMossRate : packoffset(c003.z);
  float _underWaterMossScale : packoffset(c003.w);
  uint _scatteringAlbedo : packoffset(c004.x);
  float _waterRatio : packoffset(c004.y);
  float _mossHeightDepth : packoffset(c004.z);
  float _mossFadeRange : packoffset(c004.w);
  float _dirDependency : packoffset(c005.x);
  float _underWaterFroxelExtinctionNearScale : packoffset(c005.y);
  float _underWaterFroxelExtinctionFarScale : packoffset(c005.z);
  float _underWaterFroxelExtinctionStartDistance : packoffset(c005.w);
  float4 _underWaterTintParams0 : packoffset(c006.x);
  float4 _underWaterTintParams1 : packoffset(c007.x);
  uint _applyOceanWave : packoffset(c008.x);
  float _seaWaveTime : packoffset(c008.y);
  float _seaWaveSpeed : packoffset(c008.z);
  float _seaWaveAmp : packoffset(c008.w);
  float _fftDisplacementScale : packoffset(c009.x);
  uint _underWaterTintColor : packoffset(c009.y);
  float3 _dummyParams : packoffset(c010.x);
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

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b47, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};

struct BindlessParameters_PostProcessUnderwater {
  PostProcessUnderwaterStruct BindlessParameters_PostProcessUnderwater;
};

typedef BindlessParameters_PostProcessUnderwater BindlessParameters_PostProcessUnderwater_t;
ConstantBuffer<BindlessParameters_PostProcessUnderwater_t> BindlessParameters_PostProcessUnderwater[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticBilinearBlackBorder : register(s4, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  float4 _38;
  float _48;
  float _49;
  float _50;
  float _75;
  float _76;
  float _77;
  float _83;
  int _84;
  float _92;
  float _93;
  float _94;
  float _95;
  int _98;
  float _106;
  float _107;
  int _144;
  float _152;
  float _153;
  float _262;
  float _263;
  float _264;
  float _388;
  float _389;
  float _390;
  float _514;
  bool _571;
  float _572;
  float _586;
  float _587;
  float _588;
  float _656;
  float _657;
  float _658;
  float _1781;
  float _1782;
  float _1783;
  float _1975;
  float _1976;
  float _1977;
  float _1990;
  float _1991;
  float _2484;
  bool _2545;
  float _2546;
  float _2547;
  float _2553;
  float _3310;
  float _3311;
  float _3312;
  float _3326;
  float _3531;
  float _3532;
  float _3533;
  float _3626;
  float _3627;
  float _3628;
  float _3682;
  float _3683;
  float _3684;
  float _3703;
  float _3704;
  float _3705;
  float _3735;
  float _3736;
  float _3737;
  float _3751;
  float _3752;
  float _3753;
  int _156;
  float _164;
  float _165;
  int _168;
  float _176;
  float _177;
  float _180;
  float _181;
  int _194;
  int _202;
  float4 _209;
  int _213;
  int _221;
  float4 _228;
  float _250;
  float _255;
  float _256;
  int _265;
  float _273;
  float _282;
  float _283;
  float _289;
  float _290;
  float _291;
  float _292;
  float _314;
  float _318;
  float _322;
  float _326;
  float _328;
  float _329;
  float _330;
  float _331;
  float _339;
  float4 _353;
  float _366;
  float _367;
  float _368;
  float _370;
  float _392;
  float _393;
  float _394;
  float _395;
  float _398;
  float _402;
  float _404;
  float _409;
  float _412;
  float _414;
  float _442;
  float _447;
  float _449;
  float _453;
  float _456;
  float _458;
  float _472;
  float _473;
  float _474;
  float _483;
  float _485;
  float _497;
  float _499;
  float _520;
  float _522;
  float _525;
  float _528;
  float _535;
  float _537;
  float _550;
  float _563;
  float _575;
  float4 _594;
  float _604;
  float _605;
  float _606;
  float _631;
  float _632;
  float _633;
  float _635;
  int _636;
  float _644;
  float _645;
  float _662;
  float _663;
  float _664;
  float _668;
  float4 _675;
  float _685;
  float _686;
  float _687;
  float _712;
  float _713;
  float _714;
  float _715;
  int _716;
  float _724;
  float _725;
  float _732;
  float4 _736;
  float _746;
  float _747;
  float _748;
  float _773;
  float _774;
  float _775;
  float _776;
  int _777;
  float _785;
  float _786;
  float4 _796;
  float _806;
  float _807;
  float _808;
  float _833;
  float _834;
  float _835;
  float _836;
  int _837;
  float _845;
  float _846;
  float _853;
  float4 _857;
  float _867;
  float _868;
  float _869;
  float _894;
  float _895;
  float _896;
  float _897;
  int _898;
  float _906;
  float _907;
  float4 _917;
  float _927;
  float _928;
  float _929;
  float _954;
  float _955;
  float _956;
  float _957;
  int _958;
  float _966;
  float _967;
  float4 _979;
  float _989;
  float _990;
  float _991;
  float _1016;
  float _1017;
  float _1018;
  float _1019;
  int _1020;
  float _1028;
  float _1029;
  float _1036;
  float _1037;
  float4 _1042;
  float _1052;
  float _1053;
  float _1054;
  float _1079;
  float _1080;
  float _1081;
  float _1082;
  int _1083;
  float _1091;
  float _1092;
  float4 _1103;
  float _1113;
  float _1114;
  float _1115;
  float _1140;
  float _1141;
  float _1142;
  float _1143;
  int _1144;
  float _1152;
  float _1153;
  float _1160;
  float _1161;
  float4 _1166;
  float _1176;
  float _1177;
  float _1178;
  float _1203;
  float _1204;
  float _1205;
  float _1206;
  int _1207;
  float _1215;
  float _1216;
  float4 _1227;
  float _1237;
  float _1238;
  float _1239;
  float _1264;
  float _1265;
  float _1266;
  float _1267;
  int _1268;
  float _1276;
  float _1277;
  float _1284;
  float _1292;
  float _1300;
  float _1345;
  float _1355;
  float _1357;
  int _1374;
  float _1382;
  float _1383;
  float4 _1387;
  float _1397;
  float _1398;
  float _1399;
  float _1424;
  float _1425;
  float _1426;
  float _1427;
  int _1428;
  float _1436;
  float _1437;
  float _1456;
  float _1457;
  float _1462;
  float _1466;
  bool _1467;
  int _1468;
  float _1476;
  float _1478;
  float _1496;
  float _1501;
  float4 _1504;
  float _1514;
  float _1515;
  float _1516;
  float _1541;
  float _1542;
  float _1543;
  float _1544;
  int _1545;
  float _1553;
  float _1554;
  float _1569;
  float _1571;
  float _1573;
  float _1574;
  float _1575;
  float _1576;
  float _1577;
  float4 _1592;
  float _1602;
  float _1603;
  float _1604;
  float _1629;
  float _1632;
  int _1633;
  float _1641;
  float4 _1650;
  float _1660;
  float _1661;
  float _1662;
  float _1687;
  float _1688;
  float _1689;
  float _1690;
  int _1691;
  float _1699;
  float _1700;
  float _1707;
  float _1708;
  float _1709;
  float4 _1710;
  float _1720;
  float _1721;
  float _1722;
  float _1749;
  float _1750;
  int _1751;
  float _1759;
  float _1765;
  float _1769;
  float _1776;
  float _1787;
  int _1792;
  float _1800;
  float _1805;
  float _1808;
  float _1809;
  float _1810;
  float4 _1825;
  float _1835;
  float _1836;
  float _1837;
  float _1862;
  float _1863;
  float _1864;
  float _1865;
  int _1866;
  float _1874;
  float _1875;
  float _1882;
  float4 _1886;
  float _1896;
  float _1897;
  float _1898;
  float _1923;
  float _1924;
  float _1925;
  float _1926;
  int _1927;
  float _1935;
  float _1936;
  float _1943;
  float _1946;
  float _1948;
  float _1961;
  float _1962;
  float _1963;
  float _1964;
  float _1984;
  int _1992;
  float _2000;
  int _2001;
  float _2009;
  float _2010;
  float _2011;
  float _2014;
  float _2017;
  float _2018;
  float _2019;
  float _2021;
  float _2022;
  float _2023;
  float _2024;
  float _2025;
  float _2026;
  float _2027;
  float _2028;
  float _2029;
  float _2030;
  int _2031;
  float _2039;
  float _2040;
  float _2042;
  int _2044;
  int _2052;
  int _2061;
  int _2069;
  int _2078;
  int _2086;
  int _2095;
  float _2103;
  float _2104;
  float _2106;
  int _2108;
  int _2116;
  int _2125;
  int _2133;
  int _2142;
  int _2150;
  int _2162;
  float _2170;
  float _2171;
  float _2172;
  float _2175;
  float _2180;
  float _2181;
  float _2182;
  float _2187;
  float _2188;
  float _2189;
  float _2190;
  float _2191;
  float _2192;
  float _2193;
  float _2194;
  float _2195;
  float _2196;
  int _2197;
  float _2205;
  float _2206;
  float _2208;
  int _2210;
  int _2218;
  int _2227;
  int _2235;
  int _2244;
  int _2252;
  int _2261;
  float _2269;
  float _2270;
  float _2272;
  int _2274;
  int _2282;
  int _2291;
  int _2299;
  int _2308;
  int _2316;
  int _2328;
  float _2336;
  int _2343;
  int _2351;
  float _2354;
  float _2357;
  float _2359;
  int _2387;
  float _2395;
  int _2397;
  float _2405;
  float _2410;
  float _2411;
  float _2416;
  float _2418;
  float _2422;
  float _2425;
  float _2427;
  float _2441;
  float _2442;
  float _2443;
  float _2452;
  float _2455;
  float _2467;
  float _2469;
  float _2490;
  float _2492;
  float _2495;
  float _2498;
  float _2505;
  float _2507;
  float _2520;
  float _2533;
  float _2538;
  float _2548;
  float _2561;
  float _2568;
  float _2573;
  float _2579;
  float _2596;
  float _2598;
  float _2600;
  float _2604;
  float4 _2611;
  float _2621;
  float _2622;
  float _2623;
  float _2648;
  float _2649;
  float _2650;
  float _2651;
  int _2652;
  float _2660;
  float _2661;
  float _2668;
  float4 _2672;
  float _2682;
  float _2683;
  float _2684;
  float _2709;
  float _2710;
  float _2711;
  float _2712;
  int _2713;
  float _2721;
  float _2722;
  float4 _2732;
  float _2742;
  float _2743;
  float _2744;
  float _2769;
  float _2770;
  float _2771;
  float _2772;
  int _2773;
  float _2781;
  float _2782;
  float _2789;
  float4 _2793;
  float _2803;
  float _2804;
  float _2805;
  float _2830;
  float _2831;
  float _2832;
  float _2833;
  int _2834;
  float _2842;
  float _2843;
  float4 _2853;
  float _2863;
  float _2864;
  float _2865;
  float _2890;
  float _2891;
  float _2892;
  float _2893;
  int _2894;
  float _2902;
  float _2903;
  float4 _2915;
  float _2925;
  float _2926;
  float _2927;
  float _2952;
  float _2953;
  float _2954;
  float _2955;
  int _2956;
  float _2964;
  float _2965;
  float _2972;
  float _2973;
  float4 _2978;
  float _2988;
  float _2989;
  float _2990;
  float _3015;
  float _3016;
  float _3017;
  float _3018;
  int _3019;
  float _3027;
  float _3028;
  float4 _3039;
  float _3049;
  float _3050;
  float _3051;
  float _3076;
  float _3077;
  float _3078;
  float _3079;
  int _3080;
  float _3088;
  float _3089;
  float _3096;
  float _3097;
  float4 _3102;
  float _3112;
  float _3113;
  float _3114;
  float _3139;
  float _3140;
  float _3141;
  float _3142;
  int _3143;
  float _3151;
  float _3152;
  float4 _3163;
  float _3173;
  float _3174;
  float _3175;
  float _3200;
  float _3201;
  float _3202;
  float _3203;
  int _3204;
  float _3212;
  float _3213;
  float _3220;
  float _3228;
  float _3236;
  float _3281;
  float _3291;
  float _3293;
  uint _3313;
  bool _3329;
  float _3335;
  float _3384;
  float _3385;
  float _3386;
  float _3388;
  float _3395;
  float _3396;
  float _3397;
  float _3416;
  float _3417;
  float _3418;
  float _3419;
  float _3420;
  float _3421;
  float _3422;
  float _3423;
  float _3424;
  float _3470;
  float _3471;
  float _3472;
  float _3473;
  float _3474;
  float _3475;
  float _3476;
  float _3493;
  float _3494;
  float _3495;
  float _3496;
  float _3502;
  float _3505;
  float _3512;
  float _3513;
  float _3514;
  float _3543;
  float _3568;
  float _3569;
  float _3570;
  float _3589;
  float _3590;
  float _3591;
  float _3597;
  float _3601;
  float _3602;
  float _3603;
  float _3604;
  float _3609;
  float _3634;
  float _3638;
  float _3639;
  float _3640;
  float _3641;
  float _3671;
  float _3693;
  float _3694;
  float _3698;
  float _3742;
  float _3763;
  float _3764;
  float _3765;
  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
  _38 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
  _48 = (pow(_38.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  _49 = (pow(_38.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  _50 = (pow(_38.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  _75 = exp2(log2(max(0.0f, (_48 + -0.8359375f)) / (18.851562f - (_48 * 18.6875f))) * 6.277395f) * 10000.0f;
  _76 = exp2(log2(max(0.0f, (_49 + -0.8359375f)) / (18.851562f - (_49 * 18.6875f))) * 6.277395f) * 10000.0f;
  _77 = exp2(log2(max(0.0f, (_50 + -0.8359375f)) / (18.851562f - (_50 * 18.6875f))) * 6.277395f) * 10000.0f;
  _83 = (_srcTargetSizeAndInv.x / max(_srcTargetSizeAndInv.y, 1.0f)) * TEXCOORD.x;
  _84 = WaveReadLaneFirst(_materialIndex);
  _92 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_84 < (uint)170000), _84, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._wobbleScale);
  _93 = max(_92, 0.001f);
  _94 = _93 * _83;
  _95 = _93 * TEXCOORD.y;
  _98 = WaveReadLaneFirst(_materialIndex);
  _106 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_98 < (uint)170000), _98, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._wobbleSpeed);
  _107 = _106 * _time.x;
  _144 = WaveReadLaneFirst(_materialIndex);
  _152 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_144 < (uint)170000), _144, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._hazeStrength);
  _153 = max(_152, 0.0f);
  if (!(_153 <= 0.0f)) {
    _156 = WaveReadLaneFirst(_materialIndex);
    _164 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_156 < (uint)170000), _156, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._hazeScale);
    _165 = max(_164, 0.001f);
    _168 = WaveReadLaneFirst(_materialIndex);
    _176 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_168 < (uint)170000), _168, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._hazeSpeed);
    _177 = _176 * _time.x;
    _180 = (_83 * 1.65f) * _165;
    _181 = (TEXCOORD.y * 0.72f) * _165;
    _194 = WaveReadLaneFirst(_materialIndex);
    _202 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_194 < (uint)170000), _194, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._heatHazeLookupTexture);
    _209 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_202 < (uint)65000), _202, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_177 * 0.035f) + _180), ((_177 * 0.22f) + _181)));
    _213 = WaveReadLaneFirst(_materialIndex);
    _221 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_213 < (uint)170000), _213, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._heatHazeLookupTexture);
    _228 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_221 < (uint)65000), _221, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_180 * 1.73f) + 0.37f) - (_177 * 0.027f)), (((_181 * 1.21f) + 0.61f) + (_177 * 0.16f))));
    // [sem: expr_sat]
    _250 = saturate((min(min(TEXCOORD.x, (1.0f - TEXCOORD.x)), min(TEXCOORD.y, (1.0f - TEXCOORD.y))) + -0.015f) * 15.384616f);
    _255 = ((_250 * _250) * ((_228.z * 0.32f) + (_209.z * 0.68f))) * (3.0f - (_250 * 2.0f));
    _256 = _255 * _153;
    _262 = _255;
    _263 = (((((_209.x * 1.36f) + -1.0f) + (_228.x * 0.64f)) * 1.3f) * _256);
    _264 = (((((_209.y * 1.36f) + -1.0f) + (_228.y * 0.64f)) * 0.78f) * _256);
  } else {
    _262 = 0.0f;
    _263 = 0.0f;
    _264 = 0.0f;
  }
  _265 = WaveReadLaneFirst(_materialIndex);
  _273 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_265 < (uint)170000), _265, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._wobbleStrength);
  _282 = min(max(((_263 + TEXCOORD.x) + (_273 * (((sin((((TEXCOORD.y + _83) * 10.0f) * _93) - (_107 * 1.35f)) * 0.35f) + sin((_107 * 2.0f) + (_95 * 18.0f))) + (cos((_95 * 7.0f) - (_107 * 1.1f)) * 0.2f)))), 0.001f), 0.999f);
  _283 = min(max(((_264 + TEXCOORD.y) + (_273 * (((sin((_107 * 1.2f) + (((_83 - TEXCOORD.y) * 9.0f) * _93)) * 0.3f) + cos((_94 * 16.0f) - (_107 * 1.75f))) + (sin((_107 * 1.05f) + (_94 * 6.0f)) * 0.18f)))), 0.001f), 0.999f);
  _289 = (_282 * 2.0f) + -1.0f;
  _290 = _283 * 2.0f;
  _291 = 1.0f - _290;
  _292 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_282, _283))).x));
  _314 = mad((_invViewProj[0].y), _291, ((_invViewProj[0].x) * _289));
  _318 = mad((_invViewProj[1].y), _291, ((_invViewProj[1].x) * _289));
  _322 = mad((_invViewProj[2].y), _291, ((_invViewProj[2].x) * _289));
  _326 = mad((_invViewProj[3].y), _291, ((_invViewProj[3].x) * _289));
  _328 = mad((_invViewProj[3].z), _292, _326) + (_invViewProj[3].w);
  _329 = (mad((_invViewProj[0].z), _292, _314) + (_invViewProj[0].w)) / _328;
  _330 = (mad((_invViewProj[1].z), _292, _318) + (_invViewProj[1].w)) / _328;
  _331 = (mad((_invViewProj[2].z), _292, _322) + (_invViewProj[2].w)) / _328;
  _339 = ((_invViewProj[3].w) + (_invViewProj[3].z)) + _326;
  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _353 = __3__36__0__0__g_gbufferNormal.Load(int3(((int)((uint)((_bufferSizeAndInvSize.x * _282) + -0.5f))), ((int)((uint)((_bufferSizeAndInvSize.y * _283) + -0.5f))), 0));
  _366 = (saturate(_353.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _367 = (saturate(_353.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _368 = (saturate(_353.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _370 = rsqrt(dot(float3(_366, _367, _368), float3(_366, _367, _368)));  // [sem: invLength]
  if ((_sunDirection.y > 0.0f) || ((!(_sunDirection.y > 0.0f)) && (_sunDirection.y > _moonDirection.y))) {
    _388 = _sunDirection.x;
    _389 = _sunDirection.y;
    _390 = _sunDirection.z;
  } else {
    _388 = _moonDirection.x;
    _389 = _moonDirection.y;
    _390 = _moonDirection.z;
  }
  _392 = rsqrt(dot(float3(_388, _389, _390), float3(_388, _389, _390)));  // [sem: invLength]
  _393 = _392 * _388;
  _394 = _392 * _389;
  _395 = _392 * _390;
  _398 = saturate((_394 + -0.15f) * 3.3333335f);  // [sem: expr_sat]
  _402 = (_398 * _398) * (3.0f - (_398 * 2.0f));
  _404 = saturate(dot(float3((_370 * _366), (_370 * _367), (_368 * _370)), float3(_393, _394, _395)));  // [sem: expr_sat]
  _409 = (float)((uint)((uint)(((uint)((uint)(_underWaterTintColor)) >> 16) & 255)));
  _412 = (float)((uint)((uint)(((uint)((uint)(_underWaterTintColor)) >> 8) & 255)));
  _414 = (float)((uint)((uint)(_underWaterTintColor & 255)));
  _442 = ((((_invViewProj[1].w) + (_invViewProj[1].z)) + _318) / _339) + -0.006f;
  _447 = (((_314 + (_invViewProj[0].z)) + (_invViewProj[0].w)) / _339) - _viewPos.x;
  _449 = ((((_invViewProj[2].w) + (_invViewProj[2].z)) + _322) / _339) - _viewPos.z;
  _453 = (_waterDepthFieldSize.x + -1.0f) * 0.5f;
  _456 = abs(_447);
  _458 = abs(_449);
  if ((((_456 - _453) < 0.0f) && (((1.0f - _waterDepthMinMax.z) + abs(_442 - _viewPos.y)) < 0.0f)) && ((_458 - _453) < 0.0f)) {
    _472 = _waterDepthFieldSize.w * _449;
    _473 = (_waterDepthFieldSize.z * _447) + 0.5f;
    _474 = _472 + 0.5f;
    if (!((_474 >= 1.0f) || ((_474 <= 0.0f) || ((_473 <= 0.0f) || (_473 >= 1.0f))))) {
      _483 = 0.5f - _472;
      // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
      _485 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_473, _483), 0.0f);
      _497 = _waterDepthMinMax.y - _waterDepthMinMax.x;
      _499 = (_viewPos.y + _waterDepthMinMax.z) - _waterDepthMinMax.x;
      if ((_456 < (_waterDepthDetailFieldSize.x * 0.5f)) && (_458 < (_waterDepthDetailFieldSize.z * 0.5f))) {
        _514 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_waterDepthDetailFieldSize.z * _447) + 0.5f), (0.5f - (_waterDepthDetailFieldSize.w * _449))), 0.0f)).x);
      } else {
        _514 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_473, _483), 0.0f)).x);
      }
      _520 = select((_514 < 1.0f), (_499 - (_514 * _497)), -10000.0f);
      _522 = select((_485.x < 1.0f), (_499 - (_497 * _485.x)), -10000.0f);
      // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
      _525 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_473, _483), 0.0f);
      // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
      _528 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_473, _483), 0.0f);
      _535 = select((_525.x < 1.0f), (_499 - (_525.x * _497)), -10000.0f);
      _537 = select((_528.x < 1.0f), (_499 - (_528.x * _497)), -10000.0f);
      if (((_442 >= _522) && (_442 < _520)) && ((_442 > _535) || (_442 < _537))) {
        _550 = select((_537 < _522), 0.0f, 1.0f) * select((_520 < _535), 0.0f, 1.0f);
        _563 = (_550 * ((_537 - _520) + ((_520 - _537) * select((_442 < _535), 0.0f, 1.0f)))) + _520;
        _571 = true;
        _572 = ((_442 - _563) - (((select((_520 < _537), 0.0f, 1.0f) * select((_535 < _520), 0.0f, 1.0f)) * (1.0f - _550)) * (_537 - _563)));
      } else {
        _571 = false;
        _572 = 0.0f;
      }
    } else {
      _571 = false;
      _572 = 0.0f;
    }
  } else {
    _571 = false;
    _572 = 0.0f;
  }
  if (_571) {
    _575 = saturate(_572 * -166.66667f);  // [sem: expr_sat]
    _586 = ((_575 * (select(((_409 * 0.003921569f) < 0.04045f), (_409 * 0.000303527f), exp2(log2((_409 * 0.003717127f) + 0.052132703f) * 2.4f)) + -1.0f)) + 1.0f);
    _587 = ((_575 * (select(((_412 * 0.003921569f) < 0.04045f), (_412 * 0.000303527f), exp2(log2((_412 * 0.003717127f) + 0.052132703f) * 2.4f)) + -1.0f)) + 1.0f);
    _588 = ((_575 * (select(((_414 * 0.003921569f) < 0.04045f), (_414 * 0.000303527f), exp2(log2((_414 * 0.003717127f) + 0.052132703f) * 2.4f)) + -1.0f)) + 1.0f);
  } else {
    _586 = 1.0f;
    _587 = 1.0f;
    _588 = 1.0f;
  }
  if ((_404 <= 0.0f) || (!_571)) {
    _594 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _604 = (pow(_594.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _605 = (pow(_594.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _606 = (pow(_594.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _631 = exp2(log2(max(0.0f, (_604 + -0.8359375f)) / (18.851562f - (_604 * 18.6875f))) * 6.277395f) * 10000.0f;
    _632 = exp2(log2(max(0.0f, (_605 + -0.8359375f)) / (18.851562f - (_605 * 18.6875f))) * 6.277395f) * 10000.0f;
    _633 = exp2(log2(max(0.0f, (_606 + -0.8359375f)) / (18.851562f - (_606 * 18.6875f))) * 6.277395f) * 10000.0f;
    if (_571) {
      _635 = dot(float3(_631, _632, _633), float3(0.2126f, 0.7152f, 0.0722f));
      _636 = WaveReadLaneFirst(_materialIndex);
      _644 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_636 < (uint)170000), _636, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
      _645 = max(_644, 0.0f);
      _656 = ((_645 * (_631 - _635)) + _635);
      _657 = ((_645 * (_632 - _635)) + _635);
      _658 = ((_645 * (_633 - _635)) + _635);
    } else {
      _656 = _631;
      _657 = _632;
      _658 = _633;
    }
    _662 = (_656 * _586) + _75;
    _663 = (_657 * _587) + _76;
    _664 = (_658 * _588) + _77;
    if (_571) {
      _668 = 1.0f - saturate(_572 * -25.0f);
      if (_668 > 0.0f) {
        _675 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _685 = (pow(_675.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _686 = (pow(_675.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _687 = (pow(_675.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _712 = exp2(log2(max(0.0f, (_685 + -0.8359375f)) / (18.851562f - (_685 * 18.6875f))) * 6.277395f) * 10000.0f;
        _713 = exp2(log2(max(0.0f, (_686 + -0.8359375f)) / (18.851562f - (_686 * 18.6875f))) * 6.277395f) * 10000.0f;
        _714 = exp2(log2(max(0.0f, (_687 + -0.8359375f)) / (18.851562f - (_687 * 18.6875f))) * 6.277395f) * 10000.0f;
        _715 = dot(float3(_712, _713, _714), float3(0.2126f, 0.7152f, 0.0722f));
        _716 = WaveReadLaneFirst(_materialIndex);
        _724 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_716 < (uint)170000), _716, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _725 = max(_724, 0.0f);
        _732 = _srcTargetSizeAndInv.w * 1.3846154f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _736 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_732 + TEXCOORD.y)));
        _746 = (pow(_736.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _747 = (pow(_736.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _748 = (pow(_736.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _773 = exp2(log2(max(0.0f, (_746 + -0.8359375f)) / (18.851562f - (_746 * 18.6875f))) * 6.277395f) * 10000.0f;
        _774 = exp2(log2(max(0.0f, (_747 + -0.8359375f)) / (18.851562f - (_747 * 18.6875f))) * 6.277395f) * 10000.0f;
        _775 = exp2(log2(max(0.0f, (_748 + -0.8359375f)) / (18.851562f - (_748 * 18.6875f))) * 6.277395f) * 10000.0f;
        _776 = dot(float3(_773, _774, _775), float3(0.2126f, 0.7152f, 0.0722f));
        _777 = WaveReadLaneFirst(_materialIndex);
        _785 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_777 < (uint)170000), _777, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _786 = max(_785, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _796 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _732)));
        _806 = (pow(_796.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _807 = (pow(_796.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _808 = (pow(_796.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _833 = exp2(log2(max(0.0f, (_806 + -0.8359375f)) / (18.851562f - (_806 * 18.6875f))) * 6.277395f) * 10000.0f;
        _834 = exp2(log2(max(0.0f, (_807 + -0.8359375f)) / (18.851562f - (_807 * 18.6875f))) * 6.277395f) * 10000.0f;
        _835 = exp2(log2(max(0.0f, (_808 + -0.8359375f)) / (18.851562f - (_808 * 18.6875f))) * 6.277395f) * 10000.0f;
        _836 = dot(float3(_833, _834, _835), float3(0.2126f, 0.7152f, 0.0722f));
        _837 = WaveReadLaneFirst(_materialIndex);
        _845 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_837 < (uint)170000), _837, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _846 = max(_845, 0.0f);
        _853 = _srcTargetSizeAndInv.w * 3.2307692f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _857 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_853 + TEXCOORD.y)));
        _867 = (pow(_857.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _868 = (pow(_857.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _869 = (pow(_857.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _894 = exp2(log2(max(0.0f, (_867 + -0.8359375f)) / (18.851562f - (_867 * 18.6875f))) * 6.277395f) * 10000.0f;
        _895 = exp2(log2(max(0.0f, (_868 + -0.8359375f)) / (18.851562f - (_868 * 18.6875f))) * 6.277395f) * 10000.0f;
        _896 = exp2(log2(max(0.0f, (_869 + -0.8359375f)) / (18.851562f - (_869 * 18.6875f))) * 6.277395f) * 10000.0f;
        _897 = dot(float3(_894, _895, _896), float3(0.2126f, 0.7152f, 0.0722f));
        _898 = WaveReadLaneFirst(_materialIndex);
        _906 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_898 < (uint)170000), _898, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _907 = max(_906, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _917 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _853)));
        _927 = (pow(_917.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _928 = (pow(_917.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _929 = (pow(_917.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _954 = exp2(log2(max(0.0f, (_927 + -0.8359375f)) / (18.851562f - (_927 * 18.6875f))) * 6.277395f) * 10000.0f;
        _955 = exp2(log2(max(0.0f, (_928 + -0.8359375f)) / (18.851562f - (_928 * 18.6875f))) * 6.277395f) * 10000.0f;
        _956 = exp2(log2(max(0.0f, (_929 + -0.8359375f)) / (18.851562f - (_929 * 18.6875f))) * 6.277395f) * 10000.0f;
        _957 = dot(float3(_954, _955, _956), float3(0.2126f, 0.7152f, 0.0722f));
        _958 = WaveReadLaneFirst(_materialIndex);
        _966 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_958 < (uint)170000), _958, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _967 = max(_966, 0.0f);
        _979 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _989 = (pow(_979.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _990 = (pow(_979.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _991 = (pow(_979.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1016 = exp2(log2(max(0.0f, (_989 + -0.8359375f)) / (18.851562f - (_989 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1017 = exp2(log2(max(0.0f, (_990 + -0.8359375f)) / (18.851562f - (_990 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1018 = exp2(log2(max(0.0f, (_991 + -0.8359375f)) / (18.851562f - (_991 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1019 = dot(float3(_1016, _1017, _1018), float3(0.2126f, 0.7152f, 0.0722f));
        _1020 = WaveReadLaneFirst(_materialIndex);
        _1028 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1020 < (uint)170000), _1020, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1029 = max(_1028, 0.0f);
        _1036 = _srcTargetSizeAndInv.z * 0.8307693f;
        _1037 = _srcTargetSizeAndInv.w * 2.7692308f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1042 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_1036 + TEXCOORD.x), (_1037 + TEXCOORD.y)));
        _1052 = (pow(_1042.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1053 = (pow(_1042.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1054 = (pow(_1042.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1079 = exp2(log2(max(0.0f, (_1052 + -0.8359375f)) / (18.851562f - (_1052 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1080 = exp2(log2(max(0.0f, (_1053 + -0.8359375f)) / (18.851562f - (_1053 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1081 = exp2(log2(max(0.0f, (_1054 + -0.8359375f)) / (18.851562f - (_1054 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1082 = dot(float3(_1079, _1080, _1081), float3(0.2126f, 0.7152f, 0.0722f));
        _1083 = WaveReadLaneFirst(_materialIndex);
        _1091 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1083 < (uint)170000), _1083, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1092 = max(_1091, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1103 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _1036), (TEXCOORD.y - _1037)));
        _1113 = (pow(_1103.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1114 = (pow(_1103.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1115 = (pow(_1103.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1140 = exp2(log2(max(0.0f, (_1113 + -0.8359375f)) / (18.851562f - (_1113 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1141 = exp2(log2(max(0.0f, (_1114 + -0.8359375f)) / (18.851562f - (_1114 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1142 = exp2(log2(max(0.0f, (_1115 + -0.8359375f)) / (18.851562f - (_1115 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1143 = dot(float3(_1140, _1141, _1142), float3(0.2126f, 0.7152f, 0.0722f));
        _1144 = WaveReadLaneFirst(_materialIndex);
        _1152 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1144 < (uint)170000), _1144, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1153 = max(_1152, 0.0f);
        _1160 = _srcTargetSizeAndInv.z * 1.9384615f;
        _1161 = _srcTargetSizeAndInv.w * 6.4615383f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1166 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_1160 + TEXCOORD.x), (_1161 + TEXCOORD.y)));
        _1176 = (pow(_1166.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1177 = (pow(_1166.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1178 = (pow(_1166.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1203 = exp2(log2(max(0.0f, (_1176 + -0.8359375f)) / (18.851562f - (_1176 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1204 = exp2(log2(max(0.0f, (_1177 + -0.8359375f)) / (18.851562f - (_1177 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1205 = exp2(log2(max(0.0f, (_1178 + -0.8359375f)) / (18.851562f - (_1178 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1206 = dot(float3(_1203, _1204, _1205), float3(0.2126f, 0.7152f, 0.0722f));
        _1207 = WaveReadLaneFirst(_materialIndex);
        _1215 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1207 < (uint)170000), _1207, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1216 = max(_1215, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1227 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _1160), (TEXCOORD.y - _1161)));
        _1237 = (pow(_1227.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1238 = (pow(_1227.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1239 = (pow(_1227.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1264 = exp2(log2(max(0.0f, (_1237 + -0.8359375f)) / (18.851562f - (_1237 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1265 = exp2(log2(max(0.0f, (_1238 + -0.8359375f)) / (18.851562f - (_1238 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1266 = exp2(log2(max(0.0f, (_1239 + -0.8359375f)) / (18.851562f - (_1239 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1267 = dot(float3(_1264, _1265, _1266), float3(0.2126f, 0.7152f, 0.0722f));
        _1268 = WaveReadLaneFirst(_materialIndex);
        _1276 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1268 < (uint)170000), _1268, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1277 = max(_1276, 0.0f);
        _1284 = _957 + _897;
        _1292 = _836 + _776;
        _1300 = _1019 + _715;
        _1345 = sin(_668 * 3.1415927f);
        _1355 = saturate(exp2(log2(_1345 * ((_668 * 3.0f) + 1.0f))));  // [sem: expr_sat]
        _1357 = 0.35f - (saturate(pow(_1345, 5.0f)) * 0.14999999f);
        _3310 = (((((_1357 * _586) * (((((((((_1292 + (_786 * (_773 - _776))) + (_846 * (_833 - _836))) + _1082) + (_1092 * (_1079 - _1082))) + _1143) + (_1153 * (_1140 - _1143))) * 0.31621623f) + (((_1300 + (_725 * (_712 - _715))) + (_1029 * (_1016 - _1019))) * 0.22702703f)) + (((((((_1284 + (_907 * (_894 - _897))) + (_967 * (_954 - _957))) + _1206) + (_1216 * (_1203 - _1206))) + _1267) + (_1277 * (_1264 - _1267))) * 0.07027027f))) - _662) * _1355) + _662);
        _3311 = (((((_1357 * _587) * (((((((((_1292 + (_786 * (_774 - _776))) + (_846 * (_834 - _836))) + _1082) + (_1092 * (_1080 - _1082))) + _1143) + (_1153 * (_1141 - _1143))) * 0.31621623f) + (((_1300 + (_725 * (_713 - _715))) + (_1029 * (_1017 - _1019))) * 0.22702703f)) + (((((((_1284 + (_907 * (_895 - _897))) + (_967 * (_955 - _957))) + _1206) + (_1216 * (_1204 - _1206))) + _1267) + (_1277 * (_1265 - _1267))) * 0.07027027f))) - _663) * _1355) + _663);
        _3312 = (((((_1357 * _588) * (((((((((_1292 + (_786 * (_775 - _776))) + (_846 * (_835 - _836))) + _1082) + (_1092 * (_1081 - _1082))) + _1143) + (_1153 * (_1142 - _1143))) * 0.31621623f) + (((_1300 + (_725 * (_714 - _715))) + (_1029 * (_1018 - _1019))) * 0.22702703f)) + (((((((_1284 + (_907 * (_896 - _897))) + (_967 * (_956 - _957))) + _1206) + (_1216 * (_1205 - _1206))) + _1267) + (_1277 * (_1266 - _1267))) * 0.07027027f))) - _664) * _1355) + _664);
      } else {
        _3310 = _662;
        _3311 = _663;
        _3312 = _664;
      }
    } else {
      _3310 = _662;
      _3311 = _663;
      _3312 = _664;
    }
  } else {
    _1374 = WaveReadLaneFirst(_materialIndex);
    _1382 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1374 < (uint)170000), _1374, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._chromaticAberrationStrength);
    _1383 = max(_1382, 0.0f);
    if (!(_1383 <= 0.0f)) {
      _1456 = (_1383 * 0.00046296295f) * _bufferSizeAndInvSize.y;
      _1457 = _290 + -1.0f;
      _1462 = (_bufferSizeAndInvSize.x / max(_bufferSizeAndInvSize.y, 1.0f)) * _289;
      _1466 = sqrt((_1462 * _1462) + (_1457 * _1457));
      _1467 = (_1466 > 0.0001f);
      _1468 = WaveReadLaneFirst(_materialIndex);
      _1476 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1468 < (uint)170000), _1468, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._chromaticAberrationFalloff);
      _1478 = saturate(saturate(max(abs(_289), abs(_1457))));  // [sem: expr_sat]
      // [sem: expr_sat]
      _1496 = saturate((min((min(_282, (1.0f - _282)) * _bufferSizeAndInvSize.x), (min(_283, (1.0f - _283)) * _bufferSizeAndInvSize.y)) + -0.5f) / (_1456 + 0.5f));
      _1501 = ((_1496 * _1496) * exp2(log2((_1478 * _1478) * (3.0f - (_1478 * 2.0f))) * max(_1476, 0.001f))) * (3.0f - (_1496 * 2.0f));
      if (!(_1501 <= 0.0001f)) {
        _1569 = _1501 * _1456;
        _1571 = (_1569 * _bufferSizeAndInvSize.z) * select(_1467, (_1462 / _1466), 0.0f);
        _1573 = (_1569 * _bufferSizeAndInvSize.w) * select(_1467, (_1457 / _1466), 0.0f);
        _1574 = _bufferSizeAndInvSize.z * 0.5f;
        _1575 = _bufferSizeAndInvSize.w * 0.5f;
        _1576 = 1.0f - _1574;
        _1577 = 1.0f - _1575;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1592 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_282 - (_1571 * 2.0f)), _1574), _1576), min(max((_283 - (_1573 * 2.0f)), _1575), _1577)));
        _1602 = (pow(_1592.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1603 = (pow(_1592.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1604 = (pow(_1592.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1629 = exp2(log2(max(0.0f, (_1602 + -0.8359375f)) / (18.851562f - (_1602 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1632 = dot(float3(_1629, (exp2(log2(max(0.0f, (_1603 + -0.8359375f)) / (18.851562f - (_1603 * 18.6875f))) * 6.277395f) * 10000.0f), (exp2(log2(max(0.0f, (_1604 + -0.8359375f)) / (18.851562f - (_1604 * 18.6875f))) * 6.277395f) * 10000.0f)), float3(0.2126f, 0.7152f, 0.0722f));
        _1633 = WaveReadLaneFirst(_materialIndex);
        _1641 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1633 < (uint)170000), _1633, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1650 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max(_282, _1574), _1576), min(max(_283, _1575), _1577)));
        _1660 = (pow(_1650.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1661 = (pow(_1650.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1662 = (pow(_1650.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1687 = exp2(log2(max(0.0f, (_1660 + -0.8359375f)) / (18.851562f - (_1660 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1688 = exp2(log2(max(0.0f, (_1661 + -0.8359375f)) / (18.851562f - (_1661 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1689 = exp2(log2(max(0.0f, (_1662 + -0.8359375f)) / (18.851562f - (_1662 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1690 = dot(float3(_1687, _1688, _1689), float3(0.2126f, 0.7152f, 0.0722f));
        _1691 = WaveReadLaneFirst(_materialIndex);
        _1699 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1691 < (uint)170000), _1691, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1700 = max(_1699, 0.0f);
        _1707 = (_1700 * (_1687 - _1690)) + _1690;
        _1708 = (_1700 * (_1688 - _1690)) + _1690;
        _1709 = (_1700 * (_1689 - _1690)) + _1690;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1710 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_282 - _1571), _1574), _1576), min(max((_283 - _1573), _1575), _1577)));
        _1720 = (pow(_1710.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1721 = (pow(_1710.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1722 = (pow(_1710.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1749 = exp2(log2(max(0.0f, (_1722 + -0.8359375f)) / (18.851562f - (_1722 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1750 = dot(float3((exp2(log2(max(0.0f, (_1720 + -0.8359375f)) / (18.851562f - (_1720 * 18.6875f))) * 6.277395f) * 10000.0f), (exp2(log2(max(0.0f, (_1721 + -0.8359375f)) / (18.851562f - (_1721 * 18.6875f))) * 6.277395f) * 10000.0f), _1749), float3(0.2126f, 0.7152f, 0.0722f));
        _1751 = WaveReadLaneFirst(_materialIndex);
        _1759 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1751 < (uint)170000), _1751, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1765 = ((((max(_1641, 0.0f) * (_1629 - _1632)) + _1632) - _1707) * 0.65f) + _1707;
        _1769 = (((_1750 - _1709) + (max(_1759, 0.0f) * (_1749 - _1750))) * 0.65f) + _1709;
        _1776 = min(max(((dot(float3(_1707, _1708, _1709), float3(0.2126f, 0.7152f, 0.0722f)) + 0.0001f) / (dot(float3(_1765, _1708, _1769), float3(0.2126f, 0.7152f, 0.0722f)) + 0.0001f)), 0.75f), 1.25f);
        _1781 = (_1776 * _1765);
        _1782 = (_1776 * _1708);
        _1783 = (_1776 * _1769);
      } else {
        _1504 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_282, _283));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _1514 = (pow(_1504.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1515 = (pow(_1504.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1516 = (pow(_1504.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1541 = exp2(log2(max(0.0f, (_1514 + -0.8359375f)) / (18.851562f - (_1514 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1542 = exp2(log2(max(0.0f, (_1515 + -0.8359375f)) / (18.851562f - (_1515 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1543 = exp2(log2(max(0.0f, (_1516 + -0.8359375f)) / (18.851562f - (_1516 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1544 = dot(float3(_1541, _1542, _1543), float3(0.2126f, 0.7152f, 0.0722f));
        _1545 = WaveReadLaneFirst(_materialIndex);
        _1553 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1545 < (uint)170000), _1545, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1554 = max(_1553, 0.0f);
        _1781 = ((_1554 * (_1541 - _1544)) + _1544);
        _1782 = ((_1554 * (_1542 - _1544)) + _1544);
        _1783 = ((_1554 * (_1543 - _1544)) + _1544);
      }
    } else {
      _1387 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_282, _283));  // [sem: _3__36__0__0__g_sceneColor_sample]
      _1397 = (pow(_1387.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1398 = (pow(_1387.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1399 = (pow(_1387.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1424 = exp2(log2(max(0.0f, (_1397 + -0.8359375f)) / (18.851562f - (_1397 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1425 = exp2(log2(max(0.0f, (_1398 + -0.8359375f)) / (18.851562f - (_1398 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1426 = exp2(log2(max(0.0f, (_1399 + -0.8359375f)) / (18.851562f - (_1399 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1427 = dot(float3(_1424, _1425, _1426), float3(0.2126f, 0.7152f, 0.0722f));
      _1428 = WaveReadLaneFirst(_materialIndex);
      _1436 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1428 < (uint)170000), _1428, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
      _1437 = max(_1436, 0.0f);
      _1781 = ((_1437 * (_1424 - _1427)) + _1427);
      _1782 = ((_1437 * (_1425 - _1427)) + _1427);
      _1783 = ((_1437 * (_1426 - _1427)) + _1427);
    }
    _1787 = sqrt((_264 * _264) + (_263 * _263));
    if (!((_262 <= 0.0001f) || (_1787 <= 1e-06f))) {
      _1792 = WaveReadLaneFirst(_materialIndex);
      _1800 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1792 < (uint)170000), _1792, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._hazeStrength);
      _1805 = max(_1800, 0.0f) * _262;
      _1808 = min(((_1805 * 0.04f) + (_1787 * 0.7f)), 0.0028f);
      _1809 = _1808 * (_263 / _1787);
      _1810 = _1808 * (_264 / _1787);
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _1825 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_1809 + _282), 0.001f), 0.999f), min(max((_1810 + _283), 0.001f), 0.999f)));
      _1835 = (pow(_1825.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1836 = (pow(_1825.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1837 = (pow(_1825.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1862 = exp2(log2(max(0.0f, (_1835 + -0.8359375f)) / (18.851562f - (_1835 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1863 = exp2(log2(max(0.0f, (_1836 + -0.8359375f)) / (18.851562f - (_1836 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1864 = exp2(log2(max(0.0f, (_1837 + -0.8359375f)) / (18.851562f - (_1837 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1865 = dot(float3(_1862, _1863, _1864), float3(0.2126f, 0.7152f, 0.0722f));
      _1866 = WaveReadLaneFirst(_materialIndex);
      _1874 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1866 < (uint)170000), _1866, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
      _1875 = max(_1874, 0.0f);
      _1882 = (_1875 * (_1862 - _1865)) + _1865;
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _1886 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_282 - _1809), 0.001f), 0.999f), min(max((_283 - _1810), 0.001f), 0.999f)));
      _1896 = (pow(_1886.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1897 = (pow(_1886.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1898 = (pow(_1886.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1923 = exp2(log2(max(0.0f, (_1896 + -0.8359375f)) / (18.851562f - (_1896 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1924 = exp2(log2(max(0.0f, (_1897 + -0.8359375f)) / (18.851562f - (_1897 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1925 = exp2(log2(max(0.0f, (_1898 + -0.8359375f)) / (18.851562f - (_1898 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1926 = dot(float3(_1923, _1924, _1925), float3(0.2126f, 0.7152f, 0.0722f));
      _1927 = WaveReadLaneFirst(_materialIndex);
      _1935 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1927 < (uint)170000), _1927, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
      _1936 = max(_1935, 0.0f);
      _1943 = (_1936 * (_1925 - _1926)) + _1926;
      _1946 = min(max((_1805 * 18.0f), 0.0f), 0.14f);
      _1948 = 1.0f - (_1946 * 2.0f);
      _1961 = (_1948 * _1781) + (((_1926 + _1882) + (_1936 * (_1923 - _1926))) * _1946);
      _1962 = (_1948 * _1782) + (((((_1875 * (_1863 - _1865)) + _1865) + _1926) + (_1936 * (_1924 - _1926))) * _1946);
      _1963 = (_1948 * _1783) + ((((_1875 * (_1864 - _1865)) + _1865) + _1943) * _1946);
      _1964 = _1946 * 0.45f;
      _1975 = (lerp(_1961, _1882, _1964));  // [sem: blended]
      _1976 = (lerp(_1962, _1782, _1964));  // [sem: blended]
      _1977 = (lerp(_1963, _1943, _1964));  // [sem: blended]
    } else {
      _1975 = _1781;  // [sem: blended]
      _1976 = _1782;  // [sem: blended]
      _1977 = _1783;  // [sem: blended]
    }
    if (!(_394 <= 0.0f)) {
      _1984 = (_seaBaseline - _330) / max(_394, 0.05f);
      _1990 = ((_1984 * _393) + _329);
      _1991 = ((_1984 * _395) + _331);
    } else {
      _1990 = _329;
      _1991 = _331;
    }
    _1992 = WaveReadLaneFirst(_materialIndex);
    _2000 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1992 < (uint)170000), _1992, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSpeed);
    _2001 = WaveReadLaneFirst(_materialIndex);
    _2009 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2001 < (uint)170000), _2001, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsWorldScale);
    _2010 = max(_2009, 0.001f);
    _2011 = 1.0f / _2010;
    _2014 = _time.x * _2000;
    _2017 = _2011 * _1991;
    _2018 = (_2011 * _1990) + (_2014 * 0.75f);
    _2019 = -1.0f / _2010;
    _2021 = _2019 * _1991;
    _2022 = _2014 + (_2019 * _1990);
    _2023 = ddx_coarse(_2018);
    _2024 = ddx_coarse(_2017);
    _2025 = ddy_coarse(_2018);
    _2026 = ddy_coarse(_2017);
    _2027 = ddx_coarse(_2022);
    _2028 = ddx_coarse(_2021);
    _2029 = ddy_coarse(_2022);
    _2030 = ddy_coarse(_2021);
    _2031 = WaveReadLaneFirst(_materialIndex);
    _2039 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2031 < (uint)170000), _2031, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit);
    _2040 = _2039 + _2018;
    _2042 = _2017 - _2039;
    _2044 = WaveReadLaneFirst(_materialIndex);
    _2052 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2044 < (uint)170000), _2044, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2061 = WaveReadLaneFirst(_materialIndex);
    _2069 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2061 < (uint)170000), _2061, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2078 = WaveReadLaneFirst(_materialIndex);
    _2086 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2078 < (uint)170000), _2078, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2095 = WaveReadLaneFirst(_materialIndex);
    _2103 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2095 < (uint)170000), _2095, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit);
    _2104 = _2103 + _2022;
    _2106 = _2021 - _2103;
    _2108 = WaveReadLaneFirst(_materialIndex);
    _2116 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2108 < (uint)170000), _2108, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2125 = WaveReadLaneFirst(_materialIndex);
    _2133 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2125 < (uint)170000), _2125, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2142 = WaveReadLaneFirst(_materialIndex);
    _2150 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2142 < (uint)170000), _2142, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2162 = WaveReadLaneFirst(_materialIndex);
    _2170 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2162 < (uint)170000), _2162, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSmallWorldScale);
    _2171 = max(_2170, 0.001f);
    _2172 = 1.0f / _2171;
    _2175 = _time.x * _2000;
    _2180 = ((_2175 * 1.15f) + 0.37f) + (_2172 * _1990);
    _2181 = (_2172 * _1991) + 0.61f;
    _2182 = -1.0f / _2171;
    _2187 = ((_2175 * 1.35f) + -0.61f) + (_2182 * _1990);
    _2188 = (_2182 * _1991) + -0.37f;
    _2189 = ddx_coarse(_2180);
    _2190 = ddx_coarse(_2181);
    _2191 = ddy_coarse(_2180);
    _2192 = ddy_coarse(_2181);
    _2193 = ddx_coarse(_2187);
    _2194 = ddx_coarse(_2188);
    _2195 = ddy_coarse(_2187);
    _2196 = ddy_coarse(_2188);
    _2197 = WaveReadLaneFirst(_materialIndex);
    _2205 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2197 < (uint)170000), _2197, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit);
    _2206 = _2205 + _2180;
    _2208 = _2181 - _2205;
    _2210 = WaveReadLaneFirst(_materialIndex);
    _2218 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2210 < (uint)170000), _2210, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2227 = WaveReadLaneFirst(_materialIndex);
    _2235 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2227 < (uint)170000), _2227, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2244 = WaveReadLaneFirst(_materialIndex);
    _2252 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2244 < (uint)170000), _2244, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2261 = WaveReadLaneFirst(_materialIndex);
    _2269 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2261 < (uint)170000), _2261, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit);
    _2270 = _2269 + _2187;
    _2272 = _2188 - _2269;
    _2274 = WaveReadLaneFirst(_materialIndex);
    _2282 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2274 < (uint)170000), _2274, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2291 = WaveReadLaneFirst(_materialIndex);
    _2299 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2291 < (uint)170000), _2291, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2308 = WaveReadLaneFirst(_materialIndex);
    _2316 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2308 < (uint)170000), _2308, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2328 = WaveReadLaneFirst(_materialIndex);
    _2336 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2328 < (uint)170000), _2328, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSmallStrength);
    _2343 = WaveReadLaneFirst(_materialIndex);
    _2351 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2343 < (uint)170000), _2343, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTint);
    _2354 = (float)((uint)((uint)(((uint)((uint)(_2351)) >> 16) & 255)));
    _2357 = (float)((uint)((uint)(((uint)((uint)(_2351)) >> 8) & 255)));
    _2359 = (float)((uint)((uint)(_2351 & 255)));
    _2387 = WaveReadLaneFirst(_materialIndex);
    _2395 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2387 < (uint)170000), _2387, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsStrength);
    _2397 = WaveReadLaneFirst(_materialIndex);
    _2405 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2397 < (uint)170000), _2397, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsLuminanceMaskStrength);
    _2410 = (min(max(_2405, 0.0f), 1.0f) * (dot(float3(_1975, _1976, _1977), float3(0.2126f, 0.7152f, 0.0722f)) + -1.0f)) + 1.0f;
    _2411 = _330 + 0.1f;
    _2416 = _329 - _viewPos.x;
    _2418 = _331 - _viewPos.z;
    _2422 = (_waterDepthFieldSize.x + -1.0f) * 0.5f;
    _2425 = abs(_2416);
    _2427 = abs(_2418);
    if ((((_2425 - _2422) < 0.0f) && (((1.0f - _waterDepthMinMax.z) + abs(_2411 - _viewPos.y)) < 0.0f)) && ((_2427 - _2422) < 0.0f)) {
      _2441 = _waterDepthFieldSize.w * _2418;
      _2442 = (_waterDepthFieldSize.z * _2416) + 0.5f;
      _2443 = _2441 + 0.5f;
      if (!((_2443 >= 1.0f) || ((_2443 <= 0.0f) || ((_2442 <= 0.0f) || (_2442 >= 1.0f))))) {
        _2452 = 0.5f - _2441;
        // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
        _2455 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2442, _2452), 0.0f);
        _2467 = _waterDepthMinMax.y - _waterDepthMinMax.x;
        _2469 = (_viewPos.y + _waterDepthMinMax.z) - _waterDepthMinMax.x;
        if ((_2425 < (_waterDepthDetailFieldSize.x * 0.5f)) && (_2427 < (_waterDepthDetailFieldSize.z * 0.5f))) {
          _2484 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_waterDepthDetailFieldSize.z * _2416) + 0.5f), (0.5f - (_waterDepthDetailFieldSize.w * _2418))), 0.0f)).x);
        } else {
          _2484 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2442, _2452), 0.0f)).x);
        }
        _2490 = select((_2484 < 1.0f), (_2469 - (_2484 * _2467)), -10000.0f);
        _2492 = select((_2455.x < 1.0f), (_2469 - (_2467 * _2455.x)), -10000.0f);
        // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
        _2495 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_2442, _2452), 0.0f);
        // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
        _2498 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_2442, _2452), 0.0f);
        _2505 = select((_2495.x < 1.0f), (_2469 - (_2495.x * _2467)), -10000.0f);
        _2507 = select((_2498.x < 1.0f), (_2469 - (_2498.x * _2467)), -10000.0f);
        if (((_2411 >= _2492) && (_2411 < _2490)) && ((_2411 > _2505) || (_2411 < _2507))) {
          _2520 = select((_2507 < _2492), 0.0f, 1.0f) * select((_2490 < _2505), 0.0f, 1.0f);
          _2533 = (_2520 * ((_2507 - _2490) + ((_2490 - _2507) * select((_2411 < _2505), 0.0f, 1.0f)))) + _2490;
          _2538 = (((select((_2490 < _2507), 0.0f, 1.0f) * select((_2505 < _2490), 0.0f, 1.0f)) * (1.0f - _2520)) * (_2507 - _2533)) + _2533;
          _2545 = true;
          _2546 = select((abs(_2538 - _2490) < 0.0001f), 0.5f, 16.0f);
          _2547 = (_2411 - _2538);
        } else {
          _2545 = false;
          _2546 = 16.0f;
          _2547 = 0.0f;
        }
      } else {
        _2545 = false;
        _2546 = 16.0f;
        _2547 = 0.0f;
      }
    } else {
      _2545 = false;
      _2546 = 16.0f;
      _2547 = 0.0f;
    }
    _2548 = abs(_2547);
    if (_2545) {
      _2553 = saturate(_2548 * 2.0f);  // [sem: expr_sat]
    } else {
      _2553 = 0.0f;  // [sem: expr_sat]
    }
    _2561 = (_2553 * _404) * exp2(log2(1.0f - saturate(_2548 * 0.02f)) * _2546);
    _2568 = saturate((max((_nearFarProj.x / _292), 0.0f) + -40.0f) * 0.025f);  // [sem: expr_sat]
    _2573 = 1.0f - ((_2568 * _2568) * (3.0f - (_2568 * 2.0f)));
    _2579 = _2395 * ((_402 * _402) * 10.0f);
    _2596 = ((_1975 * _586) + _75) + (((((_2579 * ((_2336 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2218 < (uint)65000), _2218, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2206, (_2205 + _2181)), float2(_2189, _2190), float2(_2191, _2192), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2282 < (uint)65000), _2282, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2270, (_2269 + _2188)), float2(_2193, _2194), float2(_2195, _2196), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2052 < (uint)65000), _2052, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2040, (_2039 + _2017)), float2(_2023, _2024), float2(_2025, _2026), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2116 < (uint)65000), _2116, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2104, (_2103 + _2021)), float2(_2027, _2028), float2(_2029, _2030), int2(0, 0)))).x)))) * select(((_2354 * 0.003921569f) < 0.04045f), (_2354 * 0.000303527f), exp2(log2((_2354 * 0.003717127f) + 0.052132703f) * 2.4f))) * _2410) * _2561) * _2573);
    _2598 = ((_1976 * _587) + _76) + (((((_2579 * ((_2336 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2235 < (uint)65000), _2235, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2206, _2208), float2(_2189, _2190), float2(_2191, _2192), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2299 < (uint)65000), _2299, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2270, _2272), float2(_2193, _2194), float2(_2195, _2196), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2069 < (uint)65000), _2069, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2040, _2042), float2(_2023, _2024), float2(_2025, _2026), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2133 < (uint)65000), _2133, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2104, _2106), float2(_2027, _2028), float2(_2029, _2030), int2(0, 0)))).x)))) * select(((_2357 * 0.003921569f) < 0.04045f), (_2357 * 0.000303527f), exp2(log2((_2357 * 0.003717127f) + 0.052132703f) * 2.4f))) * _2410) * _2561) * _2573);
    _2600 = ((_1977 * _588) + _77) + (((((_2579 * ((_2336 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2252 < (uint)65000), _2252, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_2180 - _2205), _2208), float2(_2189, _2190), float2(_2191, _2192), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2316 < (uint)65000), _2316, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_2187 - _2269), _2272), float2(_2193, _2194), float2(_2195, _2196), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2086 < (uint)65000), _2086, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_2018 - _2039), _2042), float2(_2023, _2024), float2(_2025, _2026), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2150 < (uint)65000), _2150, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_2022 - _2103), _2106), float2(_2027, _2028), float2(_2029, _2030), int2(0, 0)))).x)))) * select(((_2359 * 0.003921569f) < 0.04045f), (_2359 * 0.000303527f), exp2(log2((_2359 * 0.003717127f) + 0.052132703f) * 2.4f))) * _2410) * _2561) * _2573);
    if (_571) {
      _2604 = 1.0f - saturate(_572 * -25.0f);
      if (_2604 > 0.0f) {
        _2611 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _2621 = (pow(_2611.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2622 = (pow(_2611.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2623 = (pow(_2611.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2648 = exp2(log2(max(0.0f, (_2621 + -0.8359375f)) / (18.851562f - (_2621 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2649 = exp2(log2(max(0.0f, (_2622 + -0.8359375f)) / (18.851562f - (_2622 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2650 = exp2(log2(max(0.0f, (_2623 + -0.8359375f)) / (18.851562f - (_2623 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2651 = dot(float3(_2648, _2649, _2650), float3(0.2126f, 0.7152f, 0.0722f));
        _2652 = WaveReadLaneFirst(_materialIndex);
        _2660 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2652 < (uint)170000), _2652, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _2661 = max(_2660, 0.0f);
        _2668 = _srcTargetSizeAndInv.w * 1.3846154f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2672 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_2668 + TEXCOORD.y)));
        _2682 = (pow(_2672.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2683 = (pow(_2672.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2684 = (pow(_2672.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2709 = exp2(log2(max(0.0f, (_2682 + -0.8359375f)) / (18.851562f - (_2682 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2710 = exp2(log2(max(0.0f, (_2683 + -0.8359375f)) / (18.851562f - (_2683 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2711 = exp2(log2(max(0.0f, (_2684 + -0.8359375f)) / (18.851562f - (_2684 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2712 = dot(float3(_2709, _2710, _2711), float3(0.2126f, 0.7152f, 0.0722f));
        _2713 = WaveReadLaneFirst(_materialIndex);
        _2721 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2713 < (uint)170000), _2713, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _2722 = max(_2721, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2732 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _2668)));
        _2742 = (pow(_2732.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2743 = (pow(_2732.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2744 = (pow(_2732.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2769 = exp2(log2(max(0.0f, (_2742 + -0.8359375f)) / (18.851562f - (_2742 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2770 = exp2(log2(max(0.0f, (_2743 + -0.8359375f)) / (18.851562f - (_2743 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2771 = exp2(log2(max(0.0f, (_2744 + -0.8359375f)) / (18.851562f - (_2744 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2772 = dot(float3(_2769, _2770, _2771), float3(0.2126f, 0.7152f, 0.0722f));
        _2773 = WaveReadLaneFirst(_materialIndex);
        _2781 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2773 < (uint)170000), _2773, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _2782 = max(_2781, 0.0f);
        _2789 = _srcTargetSizeAndInv.w * 3.2307692f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2793 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_2789 + TEXCOORD.y)));
        _2803 = (pow(_2793.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2804 = (pow(_2793.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2805 = (pow(_2793.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2830 = exp2(log2(max(0.0f, (_2803 + -0.8359375f)) / (18.851562f - (_2803 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2831 = exp2(log2(max(0.0f, (_2804 + -0.8359375f)) / (18.851562f - (_2804 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2832 = exp2(log2(max(0.0f, (_2805 + -0.8359375f)) / (18.851562f - (_2805 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2833 = dot(float3(_2830, _2831, _2832), float3(0.2126f, 0.7152f, 0.0722f));
        _2834 = WaveReadLaneFirst(_materialIndex);
        _2842 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2834 < (uint)170000), _2834, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _2843 = max(_2842, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2853 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _2789)));
        _2863 = (pow(_2853.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2864 = (pow(_2853.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2865 = (pow(_2853.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2890 = exp2(log2(max(0.0f, (_2863 + -0.8359375f)) / (18.851562f - (_2863 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2891 = exp2(log2(max(0.0f, (_2864 + -0.8359375f)) / (18.851562f - (_2864 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2892 = exp2(log2(max(0.0f, (_2865 + -0.8359375f)) / (18.851562f - (_2865 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2893 = dot(float3(_2890, _2891, _2892), float3(0.2126f, 0.7152f, 0.0722f));
        _2894 = WaveReadLaneFirst(_materialIndex);
        _2902 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2894 < (uint)170000), _2894, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _2903 = max(_2902, 0.0f);
        _2915 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _2925 = (pow(_2915.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2926 = (pow(_2915.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2927 = (pow(_2915.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2952 = exp2(log2(max(0.0f, (_2925 + -0.8359375f)) / (18.851562f - (_2925 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2953 = exp2(log2(max(0.0f, (_2926 + -0.8359375f)) / (18.851562f - (_2926 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2954 = exp2(log2(max(0.0f, (_2927 + -0.8359375f)) / (18.851562f - (_2927 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2955 = dot(float3(_2952, _2953, _2954), float3(0.2126f, 0.7152f, 0.0722f));
        _2956 = WaveReadLaneFirst(_materialIndex);
        _2964 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2956 < (uint)170000), _2956, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _2965 = max(_2964, 0.0f);
        _2972 = _srcTargetSizeAndInv.z * 0.8307693f;
        _2973 = _srcTargetSizeAndInv.w * 2.7692308f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2978 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_2972 + TEXCOORD.x), (_2973 + TEXCOORD.y)));
        _2988 = (pow(_2978.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2989 = (pow(_2978.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2990 = (pow(_2978.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3015 = exp2(log2(max(0.0f, (_2988 + -0.8359375f)) / (18.851562f - (_2988 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3016 = exp2(log2(max(0.0f, (_2989 + -0.8359375f)) / (18.851562f - (_2989 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3017 = exp2(log2(max(0.0f, (_2990 + -0.8359375f)) / (18.851562f - (_2990 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3018 = dot(float3(_3015, _3016, _3017), float3(0.2126f, 0.7152f, 0.0722f));
        _3019 = WaveReadLaneFirst(_materialIndex);
        _3027 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_3019 < (uint)170000), _3019, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _3028 = max(_3027, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _3039 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _2972), (TEXCOORD.y - _2973)));
        _3049 = (pow(_3039.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3050 = (pow(_3039.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3051 = (pow(_3039.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3076 = exp2(log2(max(0.0f, (_3049 + -0.8359375f)) / (18.851562f - (_3049 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3077 = exp2(log2(max(0.0f, (_3050 + -0.8359375f)) / (18.851562f - (_3050 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3078 = exp2(log2(max(0.0f, (_3051 + -0.8359375f)) / (18.851562f - (_3051 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3079 = dot(float3(_3076, _3077, _3078), float3(0.2126f, 0.7152f, 0.0722f));
        _3080 = WaveReadLaneFirst(_materialIndex);
        _3088 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_3080 < (uint)170000), _3080, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _3089 = max(_3088, 0.0f);
        _3096 = _srcTargetSizeAndInv.z * 1.9384615f;
        _3097 = _srcTargetSizeAndInv.w * 6.4615383f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _3102 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_3096 + TEXCOORD.x), (_3097 + TEXCOORD.y)));
        _3112 = (pow(_3102.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3113 = (pow(_3102.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3114 = (pow(_3102.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3139 = exp2(log2(max(0.0f, (_3112 + -0.8359375f)) / (18.851562f - (_3112 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3140 = exp2(log2(max(0.0f, (_3113 + -0.8359375f)) / (18.851562f - (_3113 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3141 = exp2(log2(max(0.0f, (_3114 + -0.8359375f)) / (18.851562f - (_3114 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3142 = dot(float3(_3139, _3140, _3141), float3(0.2126f, 0.7152f, 0.0722f));
        _3143 = WaveReadLaneFirst(_materialIndex);
        _3151 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_3143 < (uint)170000), _3143, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _3152 = max(_3151, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _3163 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _3096), (TEXCOORD.y - _3097)));
        _3173 = (pow(_3163.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3174 = (pow(_3163.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3175 = (pow(_3163.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3200 = exp2(log2(max(0.0f, (_3173 + -0.8359375f)) / (18.851562f - (_3173 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3201 = exp2(log2(max(0.0f, (_3174 + -0.8359375f)) / (18.851562f - (_3174 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3202 = exp2(log2(max(0.0f, (_3175 + -0.8359375f)) / (18.851562f - (_3175 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3203 = dot(float3(_3200, _3201, _3202), float3(0.2126f, 0.7152f, 0.0722f));
        _3204 = WaveReadLaneFirst(_materialIndex);
        _3212 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_3204 < (uint)170000), _3204, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _3213 = max(_3212, 0.0f);
        _3220 = _2893 + _2833;
        _3228 = _2772 + _2712;
        _3236 = _2955 + _2651;
        _3281 = sin(_2604 * 3.1415927f);
        _3291 = saturate(exp2(log2(_3281 * ((_2604 * 3.0f) + 1.0f))));  // [sem: expr_sat]
        _3293 = 0.35f - (saturate(pow(_3281, 5.0f)) * 0.14999999f);
        _3310 = (((((_3293 * _586) * (((((((((_3228 + (_2722 * (_2709 - _2712))) + (_2782 * (_2769 - _2772))) + _3018) + (_3028 * (_3015 - _3018))) + _3079) + (_3089 * (_3076 - _3079))) * 0.31621623f) + (((_3236 + (_2661 * (_2648 - _2651))) + (_2965 * (_2952 - _2955))) * 0.22702703f)) + (((((((_3220 + (_2843 * (_2830 - _2833))) + (_2903 * (_2890 - _2893))) + _3142) + (_3152 * (_3139 - _3142))) + _3203) + (_3213 * (_3200 - _3203))) * 0.07027027f))) - _2596) * _3291) + _2596);
        _3311 = (((((_3293 * _587) * (((((((((_3228 + (_2722 * (_2710 - _2712))) + (_2782 * (_2770 - _2772))) + _3018) + (_3028 * (_3016 - _3018))) + _3079) + (_3089 * (_3077 - _3079))) * 0.31621623f) + (((_3236 + (_2661 * (_2649 - _2651))) + (_2965 * (_2953 - _2955))) * 0.22702703f)) + (((((((_3220 + (_2843 * (_2831 - _2833))) + (_2903 * (_2891 - _2893))) + _3142) + (_3152 * (_3140 - _3142))) + _3203) + (_3213 * (_3201 - _3203))) * 0.07027027f))) - _2598) * _3291) + _2598);
        _3312 = (((((_3293 * _588) * (((((((((_3228 + (_2722 * (_2711 - _2712))) + (_2782 * (_2771 - _2772))) + _3018) + (_3028 * (_3017 - _3018))) + _3079) + (_3089 * (_3078 - _3079))) * 0.31621623f) + (((_3236 + (_2661 * (_2650 - _2651))) + (_2965 * (_2954 - _2955))) * 0.22702703f)) + (((((((_3220 + (_2843 * (_2832 - _2833))) + (_2903 * (_2892 - _2893))) + _3142) + (_3152 * (_3141 - _3142))) + _3203) + (_3213 * (_3202 - _3203))) * 0.07027027f))) - _2600) * _3291) + _2600);
      } else {
        _3310 = _2596;
        _3311 = _2598;
        _3312 = _2600;
      }
    } else {
      _3310 = _2596;
      _3311 = _2598;
      _3312 = _2600;
    }
  }
  _3313 = (uint)(SV_Position.y);
  if (_etcParams.y == 1.0f) {
    _3326 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _3313, 0)))).x) & 127)))) + 0.5f);
  } else {
    _3326 = 1.0f;
  }
  _3329 = (_localToneMappingParams.w > 0.0f);
  if (_3329) {
    _3335 = _userImageAdjust.z * _exposure0.x;
    _3384 = exp2(log2(max(0.0f, (((_3335 * max(0.0f, (((_3310 * 1.70505f) - (_3311 * 0.62179f)) - (_3312 * 0.08326f)))) * _slopeParams.x) + _offsetParams.x))) * _powerParams.x);
    _3385 = exp2(log2(max(0.0f, (((max(0.0f, (((_3311 * 1.1408f) - (_3310 * 0.13026f)) - (_3312 * 0.01055f))) * _3335) * _slopeParams.y) + _offsetParams.y))) * _powerParams.y);
    _3386 = exp2(log2(max(0.0f, (((max(0.0f, (((_3310 * -0.024f) - (_3311 * 0.12897f)) + (_3312 * 1.15297f))) * _3335) * _slopeParams.z) + _offsetParams.z))) * _powerParams.z);
    _3388 = dot(float3(_3384, _3385, _3386), float3(0.212671f, 0.71516f, 0.072169f));
    _3395 = ((_3384 - _3388) * _powerParams.w) + _3388;
    _3396 = ((_3385 - _3388) * _powerParams.w) + _3388;
    _3397 = ((_3386 - _3388) * _powerParams.w) + _3388;
    _3416 = min(max(log2(mad(_3397, 0.079223745f, mad(_3396, 0.0784336f, (_3395 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _3417 = min(max(log2(mad(_3397, 0.07916613f, mad(_3396, 0.87846863f, (_3395 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _3418 = min(max(log2(mad(_3397, 0.879143f, mad(_3396, 0.0784336f, (_3395 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _3419 = _3416 * 0.060606062f;
    _3420 = _3417 * 0.060606062f;
    _3421 = _3418 * 0.060606062f;
    _3422 = _3419 * _3419;
    _3423 = _3420 * _3420;
    _3424 = _3421 * _3421;
    _3470 = min(0.0f, (-0.0f - (((_3416 * 0.0072181816f) + ((_3422 * 0.4298f) + (((_3422 * _3422) * ((31.96f - (_3416 * 2.4327273f)) + (_3422 * 15.5f))) - ((_3416 * 0.41624245f) * _3422)))) + -0.00232f)));
    _3471 = min(0.0f, (-0.0f - (((_3417 * 0.0072181816f) + ((_3423 * 0.4298f) + (((_3423 * _3423) * ((31.96f - (_3417 * 2.4327273f)) + (_3423 * 15.5f))) - ((_3417 * 0.41624245f) * _3423)))) + -0.00232f)));
    _3472 = min(0.0f, (-0.0f - (((_3418 * 0.0072181816f) + ((_3424 * 0.4298f) + (((_3424 * _3424) * ((31.96f - (_3418 * 2.4327273f)) + (_3424 * 15.5f))) - ((_3418 * 0.41624245f) * _3424)))) + -0.00232f)));
    _3473 = -0.0f - _3470;
    _3474 = -0.0f - _3471;
    _3475 = -0.0f - _3472;
    _3476 = dot(float3(_3473, _3474, _3475), float3(0.2126f, 0.7152f, 0.0722f));
    if (_nightToneParm == 1) {
      _3493 = exp2(exp2(log2(abs((_time.w * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _3494 = -0.79999995f / _3493;
      _3495 = -1.2f / _3493;
      _3496 = 0.20000005f / _3493;
      _3502 = saturate((_exposure2.x + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _3505 = saturate((_exposure2.x + -0.1f) * 2.0f);  // [sem: expr_sat]
      _3512 = (_3494 + 1.4f) + (_3505 * (-0.39999998f - _3494));
      _3513 = (_3495 + 1.6f) + (_3505 * (-0.6f - _3495));
      _3514 = (_3496 + 0.9f) + (_3505 * (0.5f - _3496));
      _3531 = (lerp(_3513, 1.2f, _3502));  // [sem: blended]
      _3532 = (lerp(_3512, 1.0f, _3502));  // [sem: blended]
      _3533 = (lerp(_3514, 1.4f, _3502));  // [sem: blended]
    } else {
      _3531 = ((saturate((_exposure2.x + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _3532 = 1.0f;  // [sem: blended]
      _3533 = 1.4f;  // [sem: blended]
    }
    _3543 = 1.0f - _3531;
    _3568 = ((exp2(log2(((saturate((_3470 * _3470) * _3473) * _3543) + _3531) * _3473) * _3532) - _3476) * _3533) + _3476;
    _3569 = ((exp2(log2(((saturate((_3471 * _3471) * _3474) * _3543) + _3531) * _3474) * _3532) - _3476) * _3533) + _3476;
    _3570 = ((exp2(log2(((saturate((_3472 * _3472) * _3475) * _3543) + _3531) * _3475) * _3532) - _3476) * _3533) + _3476;
    _3589 = saturate(exp2(log2(mad(_3570, -0.09902974f, mad(_3569, -0.09802088f, (_3568 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _3590 = saturate(exp2(log2(mad(_3570, -0.098961174f, mad(_3569, 1.1519032f, (_3568 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _3591 = saturate(exp2(log2(mad(_3570, 1.1510737f, mad(_3569, -0.09804345f, (_3568 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    if (_etcParams.z == 0.0f) {
      _3597 = 1.0f - abs(_etcParams.w);
      _3601 = saturate(_etcParams.w);  // [sem: expr_sat]
      _3602 = (_3597 * _3589) + _3601;
      _3603 = (_3597 * _3590) + _3601;
      _3604 = (_3597 * _3591) + _3601;
      if (_colorGradingParams.w > 0.0f) {
        _3609 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
        _3626 = (((max(0.0f, (1.0f - _3602)) - _3602) * _3609) + _3602);
        _3627 = (((max(0.0f, (1.0f - _3603)) - _3603) * _3609) + _3603);
        _3628 = (((max(0.0f, (1.0f - _3604)) - _3604) * _3609) + _3604);
      } else {
        _3626 = _3602;
        _3627 = _3603;
        _3628 = _3604;
      }
      _3634 = _userImageAdjust.y + 1.0f;
      _3638 = _userImageAdjust.x + 0.5f;
      _3639 = ((_3626 + -0.5f) * _3634) + _3638;
      _3640 = ((_3627 + -0.5f) * _3634) + _3638;
      _3641 = ((_3628 + -0.5f) * _3634) + _3638;
      _3671 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _3682 = exp2(log2(saturate(mad(_colorBlind0.z, _3641, mad(_colorBlind0.y, _3640, (_colorBlind0.x * _3639))))) * _3671);
      _3683 = exp2(log2(saturate(mad(_colorBlind1.z, _3641, mad(_colorBlind1.y, _3640, (_colorBlind1.x * _3639))))) * _3671);
      _3684 = exp2(log2(saturate(mad(_colorBlind2.z, _3641, mad(_colorBlind2.y, _3640, (_colorBlind2.x * _3639))))) * _3671);
    } else {
      _3682 = _3589;
      _3683 = _3590;
      _3684 = _3591;
    }
  } else {
    _3682 = _3310;
    _3683 = _3311;
    _3684 = _3312;
  }
  if (_etcParams.y > 1.0f) {
    _3693 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _3694 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _3698 = saturate(1.0f - (dot(float2(_3693, _3694), float2(_3693, _3694)) * saturate(_etcParams.y + -1.0f)));  // [sem: expr_sat]
    _3703 = (_3698 * _3682);
    _3704 = (_3698 * _3683);
    _3705 = (_3698 * _3684);
  } else {
    _3703 = _3682;
    _3704 = _3683;
    _3705 = _3684;
  }
  if (_3329 && (_etcParams.z > 0.0f)) {
    _3735 = select((_3703 <= 0.0031308f), (_3703 * 12.92f), (((pow(_3703, 0.41666666f)) * 1.055f) + -0.055f));
    _3736 = select((_3704 <= 0.0031308f), (_3704 * 12.92f), (((pow(_3704, 0.41666666f)) * 1.055f) + -0.055f));
    _3737 = select((_3705 <= 0.0031308f), (_3705 * 12.92f), (((pow(_3705, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _3735 = _3703;
    _3736 = _3704;
    _3737 = _3705;
  }
  if (!(!(_etcParams.y >= 1.0f))) {
    _3742 = (float)((uint)((uint)(_3313)));
    if (!(_3742 < _viewDir.w)) {
      if (!(_3742 >= (_screenSizeAndInvSize.y - _viewDir.w))) {
        _3751 = _3735;
        _3752 = _3736;
        _3753 = _3737;
      } else {
        _3751 = 0.0f;
        _3752 = 0.0f;
        _3753 = 0.0f;
      }
    } else {
      _3751 = 0.0f;
      _3752 = 0.0f;
      _3753 = 0.0f;
    }
  } else {
    _3751 = _3735;
    _3752 = _3736;
    _3753 = _3737;
  }
  _3763 = exp2(log2(_3751 * 0.0001f) * 0.15930176f);
  _3764 = exp2(log2(_3752 * 0.0001f) * 0.15930176f);
  _3765 = exp2(log2(_3753 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_3763 * 18.6875f) + 1.0f)) * ((_3763 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_3764 * 18.6875f) + 1.0f)) * ((_3764 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_3765 * 18.6875f) + 1.0f)) * ((_3765 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _3326;
  return SV_Target;
}
