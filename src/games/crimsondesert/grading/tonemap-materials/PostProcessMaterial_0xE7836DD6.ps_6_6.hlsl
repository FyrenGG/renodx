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

Texture2D<float> __3__36__0__0__g_waterDepthTop : register(t96, space36);

Texture2D<float> __3__36__0__0__g_waterDepthTopDetail : register(t39, space36);

Texture2D<float> __3__36__0__0__g_waterDepthBottom : register(t52, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthTop : register(t97, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthBottom : register(t60, space36);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t79, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t17, space36);

Texture2D<float4> __3__36__0__0__g_gbufferNormal : register(t56, space36);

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
  float4 _airPocketDepthFieldSize : packoffset(c042.x);
  float4 _airPocketDepthMinMax : packoffset(c043.x);
  column_major float4x4 _airPocketDepthViewProjRelative : packoffset(c044.x);
  column_major float4x4 _airPocketDepthViewProjRelativeInv : packoffset(c048.x);
  float4 _airPocketDepthFrustumPlanes[6] : packoffset(c052.x);
  float4 _ripplePivot : packoffset(c058.x);
  float4 _rippleFieldSize : packoffset(c059.x);
  float4 _rippleFieldTextureSize : packoffset(c060.x);
  float4 _shallowWaterPivot : packoffset(c061.x);
  float4 _shallowWaterFieldSize : packoffset(c062.x);
  float4 _shallowWaterFieldTextureSize : packoffset(c063.x);
  uint _isAirPocketRendered : packoffset(c064.x);
  float3 _waterPadding : packoffset(c064.y);
};

cbuffer __3__35__0__0__SeaConstantBuffer : register(b0, space35) {
  float _seaBaseline : packoffset(c000.x);
  float _seaBaselinePrev : packoffset(c000.y);
  float _seaBaselineLow : packoffset(c000.z);
  float _seaDryBaseLine : packoffset(c000.w);
  float _cascadeAmplitude1 : packoffset(c001.x);
  float _cascadeAmplitude2 : packoffset(c001.y);
  float _cascadeAmplitude3 : packoffset(c001.z);
  float _cascadeAmplitude4 : packoffset(c001.w);
  float _choppyScale : packoffset(c002.x);
  float _seaExtinctionCoefficient : packoffset(c002.y);
  float _underWaterMossRate : packoffset(c002.z);
  float _underWaterMossScale : packoffset(c002.w);
  uint _scatteringAlbedo : packoffset(c003.x);
  float _waterRatio : packoffset(c003.y);
  float _mossHeightDepth : packoffset(c003.z);
  float _mossFadeRange : packoffset(c003.w);
  float _dirDependency : packoffset(c004.x);
  float _underWaterFroxelExtinctionNearScale : packoffset(c004.y);
  float _underWaterFroxelExtinctionFarScale : packoffset(c004.z);
  float _underWaterFroxelExtinctionStartDistance : packoffset(c004.w);
  float4 _underWaterTintParams0 : packoffset(c005.x);
  float4 _underWaterTintParams1 : packoffset(c006.x);
  float2 _seaWaveDetailScroll0 : packoffset(c007.x);
  float2 _seaWaveDetailScroll1 : packoffset(c007.z);
  uint _underWaterTintColor : packoffset(c008.x);
  uint3 _seaShaderConstantReserved : packoffset(c008.y);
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

SamplerState __0__4__0__0__g_staticPointBlackBorder : register(s11, space4);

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
  float _515;
  float _558;
  float _559;
  bool _593;
  float _594;
  float _608;
  float _609;
  float _610;
  float _678;
  float _679;
  float _680;
  float _1803;
  float _1804;
  float _1805;
  float _1997;
  float _1998;
  float _1999;
  float _2012;
  float _2013;
  float _2507;
  float _2550;
  float _2551;
  bool _2589;
  float _2590;
  float _2591;
  float _2597;
  float _3354;
  float _3355;
  float _3356;
  float _3370;
  float _3575;
  float _3576;
  float _3577;
  float _3670;
  float _3671;
  float _3672;
  float _3726;
  float _3727;
  float _3728;
  float _3747;
  float _3748;
  float _3749;
  float _3779;
  float _3780;
  float _3781;
  float _3795;
  float _3796;
  float _3797;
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
  float _521;
  float _523;
  float _533;
  float _534;
  float _537;
  float _540;
  float _546;
  float _549;
  float _572;
  float _585;
  float _597;
  float4 _616;
  float _626;
  float _627;
  float _628;
  float _653;
  float _654;
  float _655;
  float _657;
  int _658;
  float _666;
  float _667;
  float _684;
  float _685;
  float _686;
  float _690;
  float4 _697;
  float _707;
  float _708;
  float _709;
  float _734;
  float _735;
  float _736;
  float _737;
  int _738;
  float _746;
  float _747;
  float _754;
  float4 _758;
  float _768;
  float _769;
  float _770;
  float _795;
  float _796;
  float _797;
  float _798;
  int _799;
  float _807;
  float _808;
  float4 _818;
  float _828;
  float _829;
  float _830;
  float _855;
  float _856;
  float _857;
  float _858;
  int _859;
  float _867;
  float _868;
  float _875;
  float4 _879;
  float _889;
  float _890;
  float _891;
  float _916;
  float _917;
  float _918;
  float _919;
  int _920;
  float _928;
  float _929;
  float4 _939;
  float _949;
  float _950;
  float _951;
  float _976;
  float _977;
  float _978;
  float _979;
  int _980;
  float _988;
  float _989;
  float4 _1001;
  float _1011;
  float _1012;
  float _1013;
  float _1038;
  float _1039;
  float _1040;
  float _1041;
  int _1042;
  float _1050;
  float _1051;
  float _1058;
  float _1059;
  float4 _1064;
  float _1074;
  float _1075;
  float _1076;
  float _1101;
  float _1102;
  float _1103;
  float _1104;
  int _1105;
  float _1113;
  float _1114;
  float4 _1125;
  float _1135;
  float _1136;
  float _1137;
  float _1162;
  float _1163;
  float _1164;
  float _1165;
  int _1166;
  float _1174;
  float _1175;
  float _1182;
  float _1183;
  float4 _1188;
  float _1198;
  float _1199;
  float _1200;
  float _1225;
  float _1226;
  float _1227;
  float _1228;
  int _1229;
  float _1237;
  float _1238;
  float4 _1249;
  float _1259;
  float _1260;
  float _1261;
  float _1286;
  float _1287;
  float _1288;
  float _1289;
  int _1290;
  float _1298;
  float _1299;
  float _1306;
  float _1314;
  float _1322;
  float _1367;
  float _1377;
  float _1379;
  int _1396;
  float _1404;
  float _1405;
  float4 _1409;
  float _1419;
  float _1420;
  float _1421;
  float _1446;
  float _1447;
  float _1448;
  float _1449;
  int _1450;
  float _1458;
  float _1459;
  float _1478;
  float _1479;
  float _1484;
  float _1488;
  bool _1489;
  int _1490;
  float _1498;
  float _1500;
  float _1518;
  float _1523;
  float4 _1526;
  float _1536;
  float _1537;
  float _1538;
  float _1563;
  float _1564;
  float _1565;
  float _1566;
  int _1567;
  float _1575;
  float _1576;
  float _1591;
  float _1593;
  float _1595;
  float _1596;
  float _1597;
  float _1598;
  float _1599;
  float4 _1614;
  float _1624;
  float _1625;
  float _1626;
  float _1651;
  float _1654;
  int _1655;
  float _1663;
  float4 _1672;
  float _1682;
  float _1683;
  float _1684;
  float _1709;
  float _1710;
  float _1711;
  float _1712;
  int _1713;
  float _1721;
  float _1722;
  float _1729;
  float _1730;
  float _1731;
  float4 _1732;
  float _1742;
  float _1743;
  float _1744;
  float _1771;
  float _1772;
  int _1773;
  float _1781;
  float _1787;
  float _1791;
  float _1798;
  float _1809;
  int _1814;
  float _1822;
  float _1827;
  float _1830;
  float _1831;
  float _1832;
  float4 _1847;
  float _1857;
  float _1858;
  float _1859;
  float _1884;
  float _1885;
  float _1886;
  float _1887;
  int _1888;
  float _1896;
  float _1897;
  float _1904;
  float4 _1908;
  float _1918;
  float _1919;
  float _1920;
  float _1945;
  float _1946;
  float _1947;
  float _1948;
  int _1949;
  float _1957;
  float _1958;
  float _1965;
  float _1968;
  float _1970;
  float _1983;
  float _1984;
  float _1985;
  float _1986;
  float _2006;
  int _2014;
  float _2022;
  int _2023;
  float _2031;
  float _2032;
  float _2033;
  float _2036;
  float _2039;
  float _2040;
  float _2041;
  float _2043;
  float _2044;
  float _2045;
  float _2046;
  float _2047;
  float _2048;
  float _2049;
  float _2050;
  float _2051;
  float _2052;
  int _2053;
  float _2061;
  float _2062;
  float _2064;
  int _2066;
  int _2074;
  int _2083;
  int _2091;
  int _2100;
  int _2108;
  int _2117;
  float _2125;
  float _2126;
  float _2128;
  int _2130;
  int _2138;
  int _2147;
  int _2155;
  int _2164;
  int _2172;
  int _2184;
  float _2192;
  float _2193;
  float _2194;
  float _2197;
  float _2202;
  float _2203;
  float _2204;
  float _2209;
  float _2210;
  float _2211;
  float _2212;
  float _2213;
  float _2214;
  float _2215;
  float _2216;
  float _2217;
  float _2218;
  int _2219;
  float _2227;
  float _2228;
  float _2230;
  int _2232;
  int _2240;
  int _2249;
  int _2257;
  int _2266;
  int _2274;
  int _2283;
  float _2291;
  float _2292;
  float _2294;
  int _2296;
  int _2304;
  int _2313;
  int _2321;
  int _2330;
  int _2338;
  int _2350;
  float _2358;
  int _2365;
  int _2373;
  float _2376;
  float _2379;
  float _2381;
  int _2409;
  float _2417;
  int _2419;
  float _2427;
  float _2432;
  float _2433;
  float _2438;
  float _2440;
  float _2444;
  float _2447;
  float _2449;
  float _2463;
  float _2464;
  float _2465;
  float _2474;
  float _2477;
  float _2489;
  float _2491;
  float _2513;
  float _2515;
  float _2525;
  float _2526;
  float _2529;
  float _2532;
  float _2538;
  float _2541;
  float _2564;
  float _2577;
  float _2582;
  float _2592;
  float _2605;
  float _2612;
  float _2617;
  float _2623;
  float _2640;
  float _2642;
  float _2644;
  float _2648;
  float4 _2655;
  float _2665;
  float _2666;
  float _2667;
  float _2692;
  float _2693;
  float _2694;
  float _2695;
  int _2696;
  float _2704;
  float _2705;
  float _2712;
  float4 _2716;
  float _2726;
  float _2727;
  float _2728;
  float _2753;
  float _2754;
  float _2755;
  float _2756;
  int _2757;
  float _2765;
  float _2766;
  float4 _2776;
  float _2786;
  float _2787;
  float _2788;
  float _2813;
  float _2814;
  float _2815;
  float _2816;
  int _2817;
  float _2825;
  float _2826;
  float _2833;
  float4 _2837;
  float _2847;
  float _2848;
  float _2849;
  float _2874;
  float _2875;
  float _2876;
  float _2877;
  int _2878;
  float _2886;
  float _2887;
  float4 _2897;
  float _2907;
  float _2908;
  float _2909;
  float _2934;
  float _2935;
  float _2936;
  float _2937;
  int _2938;
  float _2946;
  float _2947;
  float4 _2959;
  float _2969;
  float _2970;
  float _2971;
  float _2996;
  float _2997;
  float _2998;
  float _2999;
  int _3000;
  float _3008;
  float _3009;
  float _3016;
  float _3017;
  float4 _3022;
  float _3032;
  float _3033;
  float _3034;
  float _3059;
  float _3060;
  float _3061;
  float _3062;
  int _3063;
  float _3071;
  float _3072;
  float4 _3083;
  float _3093;
  float _3094;
  float _3095;
  float _3120;
  float _3121;
  float _3122;
  float _3123;
  int _3124;
  float _3132;
  float _3133;
  float _3140;
  float _3141;
  float4 _3146;
  float _3156;
  float _3157;
  float _3158;
  float _3183;
  float _3184;
  float _3185;
  float _3186;
  int _3187;
  float _3195;
  float _3196;
  float4 _3207;
  float _3217;
  float _3218;
  float _3219;
  float _3244;
  float _3245;
  float _3246;
  float _3247;
  int _3248;
  float _3256;
  float _3257;
  float _3264;
  float _3272;
  float _3280;
  float _3325;
  float _3335;
  float _3337;
  uint _3357;
  bool _3373;
  float _3379;
  float _3428;
  float _3429;
  float _3430;
  float _3432;
  float _3439;
  float _3440;
  float _3441;
  float _3460;
  float _3461;
  float _3462;
  float _3463;
  float _3464;
  float _3465;
  float _3466;
  float _3467;
  float _3468;
  float _3514;
  float _3515;
  float _3516;
  float _3517;
  float _3518;
  float _3519;
  float _3520;
  float _3537;
  float _3538;
  float _3539;
  float _3540;
  float _3546;
  float _3549;
  float _3556;
  float _3557;
  float _3558;
  float _3587;
  float _3612;
  float _3613;
  float _3614;
  float _3633;
  float _3634;
  float _3635;
  float _3641;
  float _3645;
  float _3646;
  float _3647;
  float _3648;
  float _3653;
  float _3678;
  float _3682;
  float _3683;
  float _3684;
  float _3685;
  float _3715;
  float _3737;
  float _3738;
  float _3742;
  float _3786;
  float _3807;
  float _3808;
  float _3809;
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
      if ((_456 < (_waterDepthDetailFieldSize.x * 0.5f)) && (_458 < (_waterDepthDetailFieldSize.y * 0.5f))) {
        _515 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_waterDepthDetailFieldSize.z * _447) + 0.5f), (0.5f - (_waterDepthDetailFieldSize.w * _449))), 0.0f)).x);
      } else {
        _515 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_473, _483), 0.0f)).x);
      }
      _521 = select((_515 < 1.0f), (_499 - (_515 * _497)), -10000.0f);
      _523 = select((_485.x < 1.0f), (_499 - (_497 * _485.x)), -10000.0f);
      if (!(_isAirPocketRendered == 0)) {
        _533 = (_airPocketDepthFieldSize.z * _447) + 0.5f;
        _534 = 0.5f - (_airPocketDepthFieldSize.w * _449);
        // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
        _537 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_533, _534), 0.0f);
        // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
        _540 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_533, _534), 0.0f);
        _546 = _airPocketDepthMinMax.y - _airPocketDepthMinMax.x;
        _549 = (_airPocketDepthMinMax.z + _viewPos.y) - _airPocketDepthMinMax.x;
        _558 = select((_537.x < 1.0f), (_549 - (_546 * _537.x)), -10000.0f);
        _559 = select((_540.x < 1.0f), (_549 - (_546 * _540.x)), -10000.0f);
      } else {
        _558 = -10000.0f;
        _559 = -10000.0f;
      }
      if (((_442 >= _523) && (_442 < _521)) && ((_442 > _558) || (_442 < _559))) {
        _572 = select((_559 < _523), 0.0f, 1.0f) * select((_521 < _558), 0.0f, 1.0f);
        _585 = (_572 * ((_559 - _521) + (select((_442 < _558), 0.0f, 1.0f) * (_521 - _559)))) + _521;
        _593 = true;
        _594 = ((_442 - _585) - (((select((_521 < _559), 0.0f, 1.0f) * select((_558 < _521), 0.0f, 1.0f)) * (1.0f - _572)) * (_559 - _585)));
      } else {
        _593 = false;
        _594 = 0.0f;
      }
    } else {
      _593 = false;
      _594 = 0.0f;
    }
  } else {
    _593 = false;
    _594 = 0.0f;
  }
  if (_593) {
    _597 = saturate(_594 * -166.66667f);  // [sem: expr_sat]
    _608 = ((_597 * (select(((_409 * 0.003921569f) < 0.04045f), (_409 * 0.000303527f), exp2(log2((_409 * 0.003717127f) + 0.052132703f) * 2.4f)) + -1.0f)) + 1.0f);
    _609 = ((_597 * (select(((_412 * 0.003921569f) < 0.04045f), (_412 * 0.000303527f), exp2(log2((_412 * 0.003717127f) + 0.052132703f) * 2.4f)) + -1.0f)) + 1.0f);
    _610 = ((_597 * (select(((_414 * 0.003921569f) < 0.04045f), (_414 * 0.000303527f), exp2(log2((_414 * 0.003717127f) + 0.052132703f) * 2.4f)) + -1.0f)) + 1.0f);
  } else {
    _608 = 1.0f;
    _609 = 1.0f;
    _610 = 1.0f;
  }
  if ((_404 <= 0.0f) || (!_593)) {
    _616 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _626 = (pow(_616.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _627 = (pow(_616.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _628 = (pow(_616.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _653 = exp2(log2(max(0.0f, (_626 + -0.8359375f)) / (18.851562f - (_626 * 18.6875f))) * 6.277395f) * 10000.0f;
    _654 = exp2(log2(max(0.0f, (_627 + -0.8359375f)) / (18.851562f - (_627 * 18.6875f))) * 6.277395f) * 10000.0f;
    _655 = exp2(log2(max(0.0f, (_628 + -0.8359375f)) / (18.851562f - (_628 * 18.6875f))) * 6.277395f) * 10000.0f;
    if (_593) {
      _657 = dot(float3(_653, _654, _655), float3(0.2126f, 0.7152f, 0.0722f));
      _658 = WaveReadLaneFirst(_materialIndex);
      _666 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_658 < (uint)170000), _658, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
      _667 = max(_666, 0.0f);
      _678 = ((_667 * (_653 - _657)) + _657);
      _679 = ((_667 * (_654 - _657)) + _657);
      _680 = ((_667 * (_655 - _657)) + _657);
    } else {
      _678 = _653;
      _679 = _654;
      _680 = _655;
    }
    _684 = (_678 * _608) + _75;
    _685 = (_679 * _609) + _76;
    _686 = (_680 * _610) + _77;
    if (_593) {
      _690 = 1.0f - saturate(_594 * -25.0f);
      if (_690 > 0.0f) {
        _697 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _707 = (pow(_697.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _708 = (pow(_697.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _709 = (pow(_697.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _734 = exp2(log2(max(0.0f, (_707 + -0.8359375f)) / (18.851562f - (_707 * 18.6875f))) * 6.277395f) * 10000.0f;
        _735 = exp2(log2(max(0.0f, (_708 + -0.8359375f)) / (18.851562f - (_708 * 18.6875f))) * 6.277395f) * 10000.0f;
        _736 = exp2(log2(max(0.0f, (_709 + -0.8359375f)) / (18.851562f - (_709 * 18.6875f))) * 6.277395f) * 10000.0f;
        _737 = dot(float3(_734, _735, _736), float3(0.2126f, 0.7152f, 0.0722f));
        _738 = WaveReadLaneFirst(_materialIndex);
        _746 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_738 < (uint)170000), _738, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _747 = max(_746, 0.0f);
        _754 = _srcTargetSizeAndInv.w * 1.3846154f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _758 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_754 + TEXCOORD.y)));
        _768 = (pow(_758.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _769 = (pow(_758.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _770 = (pow(_758.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _795 = exp2(log2(max(0.0f, (_768 + -0.8359375f)) / (18.851562f - (_768 * 18.6875f))) * 6.277395f) * 10000.0f;
        _796 = exp2(log2(max(0.0f, (_769 + -0.8359375f)) / (18.851562f - (_769 * 18.6875f))) * 6.277395f) * 10000.0f;
        _797 = exp2(log2(max(0.0f, (_770 + -0.8359375f)) / (18.851562f - (_770 * 18.6875f))) * 6.277395f) * 10000.0f;
        _798 = dot(float3(_795, _796, _797), float3(0.2126f, 0.7152f, 0.0722f));
        _799 = WaveReadLaneFirst(_materialIndex);
        _807 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_799 < (uint)170000), _799, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _808 = max(_807, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _818 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _754)));
        _828 = (pow(_818.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _829 = (pow(_818.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _830 = (pow(_818.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _855 = exp2(log2(max(0.0f, (_828 + -0.8359375f)) / (18.851562f - (_828 * 18.6875f))) * 6.277395f) * 10000.0f;
        _856 = exp2(log2(max(0.0f, (_829 + -0.8359375f)) / (18.851562f - (_829 * 18.6875f))) * 6.277395f) * 10000.0f;
        _857 = exp2(log2(max(0.0f, (_830 + -0.8359375f)) / (18.851562f - (_830 * 18.6875f))) * 6.277395f) * 10000.0f;
        _858 = dot(float3(_855, _856, _857), float3(0.2126f, 0.7152f, 0.0722f));
        _859 = WaveReadLaneFirst(_materialIndex);
        _867 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_859 < (uint)170000), _859, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _868 = max(_867, 0.0f);
        _875 = _srcTargetSizeAndInv.w * 3.2307692f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _879 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_875 + TEXCOORD.y)));
        _889 = (pow(_879.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _890 = (pow(_879.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _891 = (pow(_879.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _916 = exp2(log2(max(0.0f, (_889 + -0.8359375f)) / (18.851562f - (_889 * 18.6875f))) * 6.277395f) * 10000.0f;
        _917 = exp2(log2(max(0.0f, (_890 + -0.8359375f)) / (18.851562f - (_890 * 18.6875f))) * 6.277395f) * 10000.0f;
        _918 = exp2(log2(max(0.0f, (_891 + -0.8359375f)) / (18.851562f - (_891 * 18.6875f))) * 6.277395f) * 10000.0f;
        _919 = dot(float3(_916, _917, _918), float3(0.2126f, 0.7152f, 0.0722f));
        _920 = WaveReadLaneFirst(_materialIndex);
        _928 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_920 < (uint)170000), _920, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _929 = max(_928, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _939 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _875)));
        _949 = (pow(_939.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _950 = (pow(_939.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _951 = (pow(_939.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _976 = exp2(log2(max(0.0f, (_949 + -0.8359375f)) / (18.851562f - (_949 * 18.6875f))) * 6.277395f) * 10000.0f;
        _977 = exp2(log2(max(0.0f, (_950 + -0.8359375f)) / (18.851562f - (_950 * 18.6875f))) * 6.277395f) * 10000.0f;
        _978 = exp2(log2(max(0.0f, (_951 + -0.8359375f)) / (18.851562f - (_951 * 18.6875f))) * 6.277395f) * 10000.0f;
        _979 = dot(float3(_976, _977, _978), float3(0.2126f, 0.7152f, 0.0722f));
        _980 = WaveReadLaneFirst(_materialIndex);
        _988 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_980 < (uint)170000), _980, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _989 = max(_988, 0.0f);
        _1001 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _1011 = (pow(_1001.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1012 = (pow(_1001.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1013 = (pow(_1001.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1038 = exp2(log2(max(0.0f, (_1011 + -0.8359375f)) / (18.851562f - (_1011 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1039 = exp2(log2(max(0.0f, (_1012 + -0.8359375f)) / (18.851562f - (_1012 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1040 = exp2(log2(max(0.0f, (_1013 + -0.8359375f)) / (18.851562f - (_1013 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1041 = dot(float3(_1038, _1039, _1040), float3(0.2126f, 0.7152f, 0.0722f));
        _1042 = WaveReadLaneFirst(_materialIndex);
        _1050 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1042 < (uint)170000), _1042, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1051 = max(_1050, 0.0f);
        _1058 = _srcTargetSizeAndInv.z * 0.8307693f;
        _1059 = _srcTargetSizeAndInv.w * 2.7692308f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1064 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_1058 + TEXCOORD.x), (_1059 + TEXCOORD.y)));
        _1074 = (pow(_1064.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1075 = (pow(_1064.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1076 = (pow(_1064.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1101 = exp2(log2(max(0.0f, (_1074 + -0.8359375f)) / (18.851562f - (_1074 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1102 = exp2(log2(max(0.0f, (_1075 + -0.8359375f)) / (18.851562f - (_1075 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1103 = exp2(log2(max(0.0f, (_1076 + -0.8359375f)) / (18.851562f - (_1076 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1104 = dot(float3(_1101, _1102, _1103), float3(0.2126f, 0.7152f, 0.0722f));
        _1105 = WaveReadLaneFirst(_materialIndex);
        _1113 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1105 < (uint)170000), _1105, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1114 = max(_1113, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1125 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _1058), (TEXCOORD.y - _1059)));
        _1135 = (pow(_1125.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1136 = (pow(_1125.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1137 = (pow(_1125.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1162 = exp2(log2(max(0.0f, (_1135 + -0.8359375f)) / (18.851562f - (_1135 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1163 = exp2(log2(max(0.0f, (_1136 + -0.8359375f)) / (18.851562f - (_1136 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1164 = exp2(log2(max(0.0f, (_1137 + -0.8359375f)) / (18.851562f - (_1137 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1165 = dot(float3(_1162, _1163, _1164), float3(0.2126f, 0.7152f, 0.0722f));
        _1166 = WaveReadLaneFirst(_materialIndex);
        _1174 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1166 < (uint)170000), _1166, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1175 = max(_1174, 0.0f);
        _1182 = _srcTargetSizeAndInv.z * 1.9384615f;
        _1183 = _srcTargetSizeAndInv.w * 6.4615383f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1188 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_1182 + TEXCOORD.x), (_1183 + TEXCOORD.y)));
        _1198 = (pow(_1188.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1199 = (pow(_1188.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1200 = (pow(_1188.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1225 = exp2(log2(max(0.0f, (_1198 + -0.8359375f)) / (18.851562f - (_1198 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1226 = exp2(log2(max(0.0f, (_1199 + -0.8359375f)) / (18.851562f - (_1199 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1227 = exp2(log2(max(0.0f, (_1200 + -0.8359375f)) / (18.851562f - (_1200 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1228 = dot(float3(_1225, _1226, _1227), float3(0.2126f, 0.7152f, 0.0722f));
        _1229 = WaveReadLaneFirst(_materialIndex);
        _1237 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1229 < (uint)170000), _1229, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1238 = max(_1237, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1249 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _1182), (TEXCOORD.y - _1183)));
        _1259 = (pow(_1249.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1260 = (pow(_1249.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1261 = (pow(_1249.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1286 = exp2(log2(max(0.0f, (_1259 + -0.8359375f)) / (18.851562f - (_1259 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1287 = exp2(log2(max(0.0f, (_1260 + -0.8359375f)) / (18.851562f - (_1260 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1288 = exp2(log2(max(0.0f, (_1261 + -0.8359375f)) / (18.851562f - (_1261 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1289 = dot(float3(_1286, _1287, _1288), float3(0.2126f, 0.7152f, 0.0722f));
        _1290 = WaveReadLaneFirst(_materialIndex);
        _1298 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1290 < (uint)170000), _1290, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1299 = max(_1298, 0.0f);
        _1306 = _979 + _919;
        _1314 = _858 + _798;
        _1322 = _1041 + _737;
        _1367 = sin(_690 * 3.1415927f);
        _1377 = saturate(exp2(log2(_1367 * ((_690 * 3.0f) + 1.0f))));  // [sem: expr_sat]
        _1379 = 0.35f - (saturate(pow(_1367, 5.0f)) * 0.14999999f);
        _3354 = (((((_1379 * _608) * (((((((((_1314 + (_808 * (_795 - _798))) + (_868 * (_855 - _858))) + _1104) + (_1114 * (_1101 - _1104))) + _1165) + (_1175 * (_1162 - _1165))) * 0.31621623f) + (((_1322 + (_747 * (_734 - _737))) + (_1051 * (_1038 - _1041))) * 0.22702703f)) + (((((((_1306 + (_929 * (_916 - _919))) + (_989 * (_976 - _979))) + _1228) + (_1238 * (_1225 - _1228))) + _1289) + (_1299 * (_1286 - _1289))) * 0.07027027f))) - _684) * _1377) + _684);
        _3355 = (((((_1379 * _609) * (((((((((_1314 + (_808 * (_796 - _798))) + (_868 * (_856 - _858))) + _1104) + (_1114 * (_1102 - _1104))) + _1165) + (_1175 * (_1163 - _1165))) * 0.31621623f) + (((_1322 + (_747 * (_735 - _737))) + (_1051 * (_1039 - _1041))) * 0.22702703f)) + (((((((_1306 + (_929 * (_917 - _919))) + (_989 * (_977 - _979))) + _1228) + (_1238 * (_1226 - _1228))) + _1289) + (_1299 * (_1287 - _1289))) * 0.07027027f))) - _685) * _1377) + _685);
        _3356 = (((((_1379 * _610) * (((((((((_1314 + (_808 * (_797 - _798))) + (_868 * (_857 - _858))) + _1104) + (_1114 * (_1103 - _1104))) + _1165) + (_1175 * (_1164 - _1165))) * 0.31621623f) + (((_1322 + (_747 * (_736 - _737))) + (_1051 * (_1040 - _1041))) * 0.22702703f)) + (((((((_1306 + (_929 * (_918 - _919))) + (_989 * (_978 - _979))) + _1228) + (_1238 * (_1227 - _1228))) + _1289) + (_1299 * (_1288 - _1289))) * 0.07027027f))) - _686) * _1377) + _686);
      } else {
        _3354 = _684;
        _3355 = _685;
        _3356 = _686;
      }
    } else {
      _3354 = _684;
      _3355 = _685;
      _3356 = _686;
    }
  } else {
    _1396 = WaveReadLaneFirst(_materialIndex);
    _1404 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1396 < (uint)170000), _1396, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._chromaticAberrationStrength);
    _1405 = max(_1404, 0.0f);
    if (!(_1405 <= 0.0f)) {
      _1478 = (_1405 * 0.00046296295f) * _bufferSizeAndInvSize.y;
      _1479 = _290 + -1.0f;
      _1484 = (_bufferSizeAndInvSize.x / max(_bufferSizeAndInvSize.y, 1.0f)) * _289;
      _1488 = sqrt((_1484 * _1484) + (_1479 * _1479));
      _1489 = (_1488 > 0.0001f);
      _1490 = WaveReadLaneFirst(_materialIndex);
      _1498 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1490 < (uint)170000), _1490, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._chromaticAberrationFalloff);
      _1500 = saturate(saturate(max(abs(_289), abs(_1479))));  // [sem: expr_sat]
      // [sem: expr_sat]
      _1518 = saturate((min((min(_282, (1.0f - _282)) * _bufferSizeAndInvSize.x), (min(_283, (1.0f - _283)) * _bufferSizeAndInvSize.y)) + -0.5f) / (_1478 + 0.5f));
      _1523 = ((_1518 * _1518) * exp2(log2((_1500 * _1500) * (3.0f - (_1500 * 2.0f))) * max(_1498, 0.001f))) * (3.0f - (_1518 * 2.0f));
      if (!(_1523 <= 0.0001f)) {
        _1591 = _1523 * _1478;
        _1593 = (_1591 * _bufferSizeAndInvSize.z) * select(_1489, (_1484 / _1488), 0.0f);
        _1595 = (_1591 * _bufferSizeAndInvSize.w) * select(_1489, (_1479 / _1488), 0.0f);
        _1596 = _bufferSizeAndInvSize.z * 0.5f;
        _1597 = _bufferSizeAndInvSize.w * 0.5f;
        _1598 = 1.0f - _1596;
        _1599 = 1.0f - _1597;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1614 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_282 - (_1593 * 2.0f)), _1596), _1598), min(max((_283 - (_1595 * 2.0f)), _1597), _1599)));
        _1624 = (pow(_1614.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1625 = (pow(_1614.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1626 = (pow(_1614.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1651 = exp2(log2(max(0.0f, (_1624 + -0.8359375f)) / (18.851562f - (_1624 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1654 = dot(float3(_1651, (exp2(log2(max(0.0f, (_1625 + -0.8359375f)) / (18.851562f - (_1625 * 18.6875f))) * 6.277395f) * 10000.0f), (exp2(log2(max(0.0f, (_1626 + -0.8359375f)) / (18.851562f - (_1626 * 18.6875f))) * 6.277395f) * 10000.0f)), float3(0.2126f, 0.7152f, 0.0722f));
        _1655 = WaveReadLaneFirst(_materialIndex);
        _1663 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1655 < (uint)170000), _1655, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1672 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max(_282, _1596), _1598), min(max(_283, _1597), _1599)));
        _1682 = (pow(_1672.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1683 = (pow(_1672.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1684 = (pow(_1672.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1709 = exp2(log2(max(0.0f, (_1682 + -0.8359375f)) / (18.851562f - (_1682 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1710 = exp2(log2(max(0.0f, (_1683 + -0.8359375f)) / (18.851562f - (_1683 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1711 = exp2(log2(max(0.0f, (_1684 + -0.8359375f)) / (18.851562f - (_1684 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1712 = dot(float3(_1709, _1710, _1711), float3(0.2126f, 0.7152f, 0.0722f));
        _1713 = WaveReadLaneFirst(_materialIndex);
        _1721 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1713 < (uint)170000), _1713, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1722 = max(_1721, 0.0f);
        _1729 = (_1722 * (_1709 - _1712)) + _1712;
        _1730 = (_1722 * (_1710 - _1712)) + _1712;
        _1731 = (_1722 * (_1711 - _1712)) + _1712;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1732 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_282 - _1593), _1596), _1598), min(max((_283 - _1595), _1597), _1599)));
        _1742 = (pow(_1732.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1743 = (pow(_1732.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1744 = (pow(_1732.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1771 = exp2(log2(max(0.0f, (_1744 + -0.8359375f)) / (18.851562f - (_1744 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1772 = dot(float3((exp2(log2(max(0.0f, (_1742 + -0.8359375f)) / (18.851562f - (_1742 * 18.6875f))) * 6.277395f) * 10000.0f), (exp2(log2(max(0.0f, (_1743 + -0.8359375f)) / (18.851562f - (_1743 * 18.6875f))) * 6.277395f) * 10000.0f), _1771), float3(0.2126f, 0.7152f, 0.0722f));
        _1773 = WaveReadLaneFirst(_materialIndex);
        _1781 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1773 < (uint)170000), _1773, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1787 = ((((max(_1663, 0.0f) * (_1651 - _1654)) + _1654) - _1729) * 0.65f) + _1729;
        _1791 = (((_1772 - _1731) + (max(_1781, 0.0f) * (_1771 - _1772))) * 0.65f) + _1731;
        _1798 = min(max(((dot(float3(_1729, _1730, _1731), float3(0.2126f, 0.7152f, 0.0722f)) + 0.0001f) / (dot(float3(_1787, _1730, _1791), float3(0.2126f, 0.7152f, 0.0722f)) + 0.0001f)), 0.75f), 1.25f);
        _1803 = (_1798 * _1787);
        _1804 = (_1798 * _1730);
        _1805 = (_1798 * _1791);
      } else {
        _1526 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_282, _283));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _1536 = (pow(_1526.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1537 = (pow(_1526.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1538 = (pow(_1526.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1563 = exp2(log2(max(0.0f, (_1536 + -0.8359375f)) / (18.851562f - (_1536 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1564 = exp2(log2(max(0.0f, (_1537 + -0.8359375f)) / (18.851562f - (_1537 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1565 = exp2(log2(max(0.0f, (_1538 + -0.8359375f)) / (18.851562f - (_1538 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1566 = dot(float3(_1563, _1564, _1565), float3(0.2126f, 0.7152f, 0.0722f));
        _1567 = WaveReadLaneFirst(_materialIndex);
        _1575 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1567 < (uint)170000), _1567, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _1576 = max(_1575, 0.0f);
        _1803 = ((_1576 * (_1563 - _1566)) + _1566);
        _1804 = ((_1576 * (_1564 - _1566)) + _1566);
        _1805 = ((_1576 * (_1565 - _1566)) + _1566);
      }
    } else {
      _1409 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_282, _283));  // [sem: _3__36__0__0__g_sceneColor_sample]
      _1419 = (pow(_1409.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1420 = (pow(_1409.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1421 = (pow(_1409.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1446 = exp2(log2(max(0.0f, (_1419 + -0.8359375f)) / (18.851562f - (_1419 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1447 = exp2(log2(max(0.0f, (_1420 + -0.8359375f)) / (18.851562f - (_1420 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1448 = exp2(log2(max(0.0f, (_1421 + -0.8359375f)) / (18.851562f - (_1421 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1449 = dot(float3(_1446, _1447, _1448), float3(0.2126f, 0.7152f, 0.0722f));
      _1450 = WaveReadLaneFirst(_materialIndex);
      _1458 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1450 < (uint)170000), _1450, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
      _1459 = max(_1458, 0.0f);
      _1803 = ((_1459 * (_1446 - _1449)) + _1449);
      _1804 = ((_1459 * (_1447 - _1449)) + _1449);
      _1805 = ((_1459 * (_1448 - _1449)) + _1449);
    }
    _1809 = sqrt((_264 * _264) + (_263 * _263));
    if (!((_262 <= 0.0001f) || (_1809 <= 1e-06f))) {
      _1814 = WaveReadLaneFirst(_materialIndex);
      _1822 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1814 < (uint)170000), _1814, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._hazeStrength);
      _1827 = max(_1822, 0.0f) * _262;
      _1830 = min(((_1827 * 0.04f) + (_1809 * 0.7f)), 0.0028f);
      _1831 = _1830 * (_263 / _1809);
      _1832 = _1830 * (_264 / _1809);
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _1847 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_1831 + _282), 0.001f), 0.999f), min(max((_1832 + _283), 0.001f), 0.999f)));
      _1857 = (pow(_1847.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1858 = (pow(_1847.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1859 = (pow(_1847.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1884 = exp2(log2(max(0.0f, (_1857 + -0.8359375f)) / (18.851562f - (_1857 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1885 = exp2(log2(max(0.0f, (_1858 + -0.8359375f)) / (18.851562f - (_1858 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1886 = exp2(log2(max(0.0f, (_1859 + -0.8359375f)) / (18.851562f - (_1859 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1887 = dot(float3(_1884, _1885, _1886), float3(0.2126f, 0.7152f, 0.0722f));
      _1888 = WaveReadLaneFirst(_materialIndex);
      _1896 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1888 < (uint)170000), _1888, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
      _1897 = max(_1896, 0.0f);
      _1904 = (_1897 * (_1884 - _1887)) + _1887;
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _1908 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_282 - _1831), 0.001f), 0.999f), min(max((_283 - _1832), 0.001f), 0.999f)));
      _1918 = (pow(_1908.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1919 = (pow(_1908.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1920 = (pow(_1908.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1945 = exp2(log2(max(0.0f, (_1918 + -0.8359375f)) / (18.851562f - (_1918 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1946 = exp2(log2(max(0.0f, (_1919 + -0.8359375f)) / (18.851562f - (_1919 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1947 = exp2(log2(max(0.0f, (_1920 + -0.8359375f)) / (18.851562f - (_1920 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1948 = dot(float3(_1945, _1946, _1947), float3(0.2126f, 0.7152f, 0.0722f));
      _1949 = WaveReadLaneFirst(_materialIndex);
      _1957 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1949 < (uint)170000), _1949, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
      _1958 = max(_1957, 0.0f);
      _1965 = (_1958 * (_1947 - _1948)) + _1948;
      _1968 = min(max((_1827 * 18.0f), 0.0f), 0.14f);
      _1970 = 1.0f - (_1968 * 2.0f);
      _1983 = (_1970 * _1803) + (((_1948 + _1904) + (_1958 * (_1945 - _1948))) * _1968);
      _1984 = (_1970 * _1804) + (((((_1897 * (_1885 - _1887)) + _1887) + _1948) + (_1958 * (_1946 - _1948))) * _1968);
      _1985 = (_1970 * _1805) + ((((_1897 * (_1886 - _1887)) + _1887) + _1965) * _1968);
      _1986 = _1968 * 0.45f;
      _1997 = (lerp(_1983, _1904, _1986));  // [sem: blended]
      _1998 = (lerp(_1984, _1804, _1986));  // [sem: blended]
      _1999 = (lerp(_1985, _1965, _1986));  // [sem: blended]
    } else {
      _1997 = _1803;  // [sem: blended]
      _1998 = _1804;  // [sem: blended]
      _1999 = _1805;  // [sem: blended]
    }
    if (!(_394 <= 0.0f)) {
      _2006 = (_seaBaseline - _330) / max(_394, 0.05f);
      _2012 = ((_2006 * _393) + _329);
      _2013 = ((_2006 * _395) + _331);
    } else {
      _2012 = _329;
      _2013 = _331;
    }
    _2014 = WaveReadLaneFirst(_materialIndex);
    _2022 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2014 < (uint)170000), _2014, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSpeed);
    _2023 = WaveReadLaneFirst(_materialIndex);
    _2031 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2023 < (uint)170000), _2023, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsWorldScale);
    _2032 = max(_2031, 0.001f);
    _2033 = 1.0f / _2032;
    _2036 = _time.x * _2022;
    _2039 = _2033 * _2013;
    _2040 = (_2033 * _2012) + (_2036 * 0.75f);
    _2041 = -1.0f / _2032;
    _2043 = _2041 * _2013;
    _2044 = _2036 + (_2041 * _2012);
    _2045 = ddx_coarse(_2040);
    _2046 = ddx_coarse(_2039);
    _2047 = ddy_coarse(_2040);
    _2048 = ddy_coarse(_2039);
    _2049 = ddx_coarse(_2044);
    _2050 = ddx_coarse(_2043);
    _2051 = ddy_coarse(_2044);
    _2052 = ddy_coarse(_2043);
    _2053 = WaveReadLaneFirst(_materialIndex);
    _2061 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2053 < (uint)170000), _2053, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit);
    _2062 = _2061 + _2040;
    _2064 = _2039 - _2061;
    _2066 = WaveReadLaneFirst(_materialIndex);
    _2074 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2066 < (uint)170000), _2066, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2083 = WaveReadLaneFirst(_materialIndex);
    _2091 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2083 < (uint)170000), _2083, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2100 = WaveReadLaneFirst(_materialIndex);
    _2108 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2100 < (uint)170000), _2100, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2117 = WaveReadLaneFirst(_materialIndex);
    _2125 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2117 < (uint)170000), _2117, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit);
    _2126 = _2125 + _2044;
    _2128 = _2043 - _2125;
    _2130 = WaveReadLaneFirst(_materialIndex);
    _2138 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2130 < (uint)170000), _2130, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2147 = WaveReadLaneFirst(_materialIndex);
    _2155 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2147 < (uint)170000), _2147, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2164 = WaveReadLaneFirst(_materialIndex);
    _2172 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2164 < (uint)170000), _2164, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2184 = WaveReadLaneFirst(_materialIndex);
    _2192 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2184 < (uint)170000), _2184, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSmallWorldScale);
    _2193 = max(_2192, 0.001f);
    _2194 = 1.0f / _2193;
    _2197 = _time.x * _2022;
    _2202 = ((_2197 * 1.15f) + 0.37f) + (_2194 * _2012);
    _2203 = (_2194 * _2013) + 0.61f;
    _2204 = -1.0f / _2193;
    _2209 = ((_2197 * 1.35f) + -0.61f) + (_2204 * _2012);
    _2210 = (_2204 * _2013) + -0.37f;
    _2211 = ddx_coarse(_2202);
    _2212 = ddx_coarse(_2203);
    _2213 = ddy_coarse(_2202);
    _2214 = ddy_coarse(_2203);
    _2215 = ddx_coarse(_2209);
    _2216 = ddx_coarse(_2210);
    _2217 = ddy_coarse(_2209);
    _2218 = ddy_coarse(_2210);
    _2219 = WaveReadLaneFirst(_materialIndex);
    _2227 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2219 < (uint)170000), _2219, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit);
    _2228 = _2227 + _2202;
    _2230 = _2203 - _2227;
    _2232 = WaveReadLaneFirst(_materialIndex);
    _2240 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2232 < (uint)170000), _2232, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2249 = WaveReadLaneFirst(_materialIndex);
    _2257 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2249 < (uint)170000), _2249, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2266 = WaveReadLaneFirst(_materialIndex);
    _2274 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2266 < (uint)170000), _2266, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2283 = WaveReadLaneFirst(_materialIndex);
    _2291 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2283 < (uint)170000), _2283, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit);
    _2292 = _2291 + _2209;
    _2294 = _2210 - _2291;
    _2296 = WaveReadLaneFirst(_materialIndex);
    _2304 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2296 < (uint)170000), _2296, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2313 = WaveReadLaneFirst(_materialIndex);
    _2321 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2313 < (uint)170000), _2313, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2330 = WaveReadLaneFirst(_materialIndex);
    _2338 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2330 < (uint)170000), _2330, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture);
    _2350 = WaveReadLaneFirst(_materialIndex);
    _2358 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2350 < (uint)170000), _2350, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSmallStrength);
    _2365 = WaveReadLaneFirst(_materialIndex);
    _2373 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2365 < (uint)170000), _2365, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTint);
    _2376 = (float)((uint)((uint)(((uint)((uint)(_2373)) >> 16) & 255)));
    _2379 = (float)((uint)((uint)(((uint)((uint)(_2373)) >> 8) & 255)));
    _2381 = (float)((uint)((uint)(_2373 & 255)));
    _2409 = WaveReadLaneFirst(_materialIndex);
    _2417 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2409 < (uint)170000), _2409, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsStrength);
    _2419 = WaveReadLaneFirst(_materialIndex);
    _2427 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2419 < (uint)170000), _2419, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsLuminanceMaskStrength);
    _2432 = (min(max(_2427, 0.0f), 1.0f) * (dot(float3(_1997, _1998, _1999), float3(0.2126f, 0.7152f, 0.0722f)) + -1.0f)) + 1.0f;
    _2433 = _330 + 0.1f;
    _2438 = _329 - _viewPos.x;
    _2440 = _331 - _viewPos.z;
    _2444 = (_waterDepthFieldSize.x + -1.0f) * 0.5f;
    _2447 = abs(_2438);
    _2449 = abs(_2440);
    if ((((_2447 - _2444) < 0.0f) && (((1.0f - _waterDepthMinMax.z) + abs(_2433 - _viewPos.y)) < 0.0f)) && ((_2449 - _2444) < 0.0f)) {
      _2463 = _waterDepthFieldSize.w * _2440;
      _2464 = (_waterDepthFieldSize.z * _2438) + 0.5f;
      _2465 = _2463 + 0.5f;
      if (!((_2465 >= 1.0f) || ((_2465 <= 0.0f) || ((_2464 <= 0.0f) || (_2464 >= 1.0f))))) {
        _2474 = 0.5f - _2463;
        // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
        _2477 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2464, _2474), 0.0f);
        _2489 = _waterDepthMinMax.y - _waterDepthMinMax.x;
        _2491 = (_viewPos.y + _waterDepthMinMax.z) - _waterDepthMinMax.x;
        if ((_2447 < (_waterDepthDetailFieldSize.x * 0.5f)) && (_2449 < (_waterDepthDetailFieldSize.y * 0.5f))) {
          _2507 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_waterDepthDetailFieldSize.z * _2438) + 0.5f), (0.5f - (_waterDepthDetailFieldSize.w * _2440))), 0.0f)).x);
        } else {
          _2507 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2464, _2474), 0.0f)).x);
        }
        _2513 = select((_2507 < 1.0f), (_2491 - (_2507 * _2489)), -10000.0f);
        _2515 = select((_2477.x < 1.0f), (_2491 - (_2489 * _2477.x)), -10000.0f);
        if (!(_isAirPocketRendered == 0)) {
          _2525 = (_airPocketDepthFieldSize.z * _2438) + 0.5f;
          _2526 = 0.5f - (_airPocketDepthFieldSize.w * _2440);
          // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
          _2529 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_2525, _2526), 0.0f);
          // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
          _2532 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_2525, _2526), 0.0f);
          _2538 = _airPocketDepthMinMax.y - _airPocketDepthMinMax.x;
          _2541 = (_airPocketDepthMinMax.z + _viewPos.y) - _airPocketDepthMinMax.x;
          _2550 = select((_2529.x < 1.0f), (_2541 - (_2538 * _2529.x)), -10000.0f);
          _2551 = select((_2532.x < 1.0f), (_2541 - (_2538 * _2532.x)), -10000.0f);
        } else {
          _2550 = -10000.0f;
          _2551 = -10000.0f;
        }
        if (((_2433 >= _2515) && (_2433 < _2513)) && ((_2433 > _2550) || (_2433 < _2551))) {
          _2564 = select((_2551 < _2515), 0.0f, 1.0f) * select((_2513 < _2550), 0.0f, 1.0f);
          _2577 = (_2564 * ((_2551 - _2513) + (select((_2433 < _2550), 0.0f, 1.0f) * (_2513 - _2551)))) + _2513;
          _2582 = (((select((_2513 < _2551), 0.0f, 1.0f) * select((_2550 < _2513), 0.0f, 1.0f)) * (1.0f - _2564)) * (_2551 - _2577)) + _2577;
          _2589 = true;
          _2590 = select((abs(_2582 - _2513) < 0.0001f), 0.5f, 16.0f);
          _2591 = (_2433 - _2582);
        } else {
          _2589 = false;
          _2590 = 16.0f;
          _2591 = 0.0f;
        }
      } else {
        _2589 = false;
        _2590 = 16.0f;
        _2591 = 0.0f;
      }
    } else {
      _2589 = false;
      _2590 = 16.0f;
      _2591 = 0.0f;
    }
    _2592 = abs(_2591);
    if (_2589) {
      _2597 = saturate(_2592 * 2.0f);  // [sem: expr_sat]
    } else {
      _2597 = 0.0f;  // [sem: expr_sat]
    }
    _2605 = (_2597 * _404) * exp2(log2(1.0f - saturate(_2592 * 0.02f)) * _2590);
    _2612 = saturate((max((_nearFarProj.x / _292), 0.0f) + -40.0f) * 0.025f);  // [sem: expr_sat]
    _2617 = 1.0f - ((_2612 * _2612) * (3.0f - (_2612 * 2.0f)));
    _2623 = _2417 * ((_402 * _402) * 10.0f);
    _2640 = ((_1997 * _608) + _75) + (((((_2623 * ((_2358 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2240 < (uint)65000), _2240, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2228, (_2227 + _2203)), float2(_2211, _2212), float2(_2213, _2214), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2304 < (uint)65000), _2304, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2292, (_2291 + _2210)), float2(_2215, _2216), float2(_2217, _2218), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2074 < (uint)65000), _2074, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2062, (_2061 + _2039)), float2(_2045, _2046), float2(_2047, _2048), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2138 < (uint)65000), _2138, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2126, (_2125 + _2043)), float2(_2049, _2050), float2(_2051, _2052), int2(0, 0)))).x)))) * select(((_2376 * 0.003921569f) < 0.04045f), (_2376 * 0.000303527f), exp2(log2((_2376 * 0.003717127f) + 0.052132703f) * 2.4f))) * _2432) * _2605) * _2617);
    _2642 = ((_1998 * _609) + _76) + (((((_2623 * ((_2358 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2257 < (uint)65000), _2257, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2228, _2230), float2(_2211, _2212), float2(_2213, _2214), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2321 < (uint)65000), _2321, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2292, _2294), float2(_2215, _2216), float2(_2217, _2218), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2091 < (uint)65000), _2091, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2062, _2064), float2(_2045, _2046), float2(_2047, _2048), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2155 < (uint)65000), _2155, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2126, _2128), float2(_2049, _2050), float2(_2051, _2052), int2(0, 0)))).x)))) * select(((_2379 * 0.003921569f) < 0.04045f), (_2379 * 0.000303527f), exp2(log2((_2379 * 0.003717127f) + 0.052132703f) * 2.4f))) * _2432) * _2605) * _2617);
    _2644 = ((_1999 * _610) + _77) + (((((_2623 * ((_2358 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2274 < (uint)65000), _2274, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_2202 - _2227), _2230), float2(_2211, _2212), float2(_2213, _2214), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2338 < (uint)65000), _2338, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_2209 - _2291), _2294), float2(_2215, _2216), float2(_2217, _2218), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2108 < (uint)65000), _2108, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_2040 - _2061), _2064), float2(_2045, _2046), float2(_2047, _2048), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2172 < (uint)65000), _2172, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_2044 - _2125), _2128), float2(_2049, _2050), float2(_2051, _2052), int2(0, 0)))).x)))) * select(((_2381 * 0.003921569f) < 0.04045f), (_2381 * 0.000303527f), exp2(log2((_2381 * 0.003717127f) + 0.052132703f) * 2.4f))) * _2432) * _2605) * _2617);
    if (_593) {
      _2648 = 1.0f - saturate(_594 * -25.0f);
      if (_2648 > 0.0f) {
        _2655 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _2665 = (pow(_2655.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2666 = (pow(_2655.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2667 = (pow(_2655.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2692 = exp2(log2(max(0.0f, (_2665 + -0.8359375f)) / (18.851562f - (_2665 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2693 = exp2(log2(max(0.0f, (_2666 + -0.8359375f)) / (18.851562f - (_2666 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2694 = exp2(log2(max(0.0f, (_2667 + -0.8359375f)) / (18.851562f - (_2667 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2695 = dot(float3(_2692, _2693, _2694), float3(0.2126f, 0.7152f, 0.0722f));
        _2696 = WaveReadLaneFirst(_materialIndex);
        _2704 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2696 < (uint)170000), _2696, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _2705 = max(_2704, 0.0f);
        _2712 = _srcTargetSizeAndInv.w * 1.3846154f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2716 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_2712 + TEXCOORD.y)));
        _2726 = (pow(_2716.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2727 = (pow(_2716.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2728 = (pow(_2716.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2753 = exp2(log2(max(0.0f, (_2726 + -0.8359375f)) / (18.851562f - (_2726 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2754 = exp2(log2(max(0.0f, (_2727 + -0.8359375f)) / (18.851562f - (_2727 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2755 = exp2(log2(max(0.0f, (_2728 + -0.8359375f)) / (18.851562f - (_2728 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2756 = dot(float3(_2753, _2754, _2755), float3(0.2126f, 0.7152f, 0.0722f));
        _2757 = WaveReadLaneFirst(_materialIndex);
        _2765 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2757 < (uint)170000), _2757, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _2766 = max(_2765, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2776 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _2712)));
        _2786 = (pow(_2776.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2787 = (pow(_2776.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2788 = (pow(_2776.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2813 = exp2(log2(max(0.0f, (_2786 + -0.8359375f)) / (18.851562f - (_2786 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2814 = exp2(log2(max(0.0f, (_2787 + -0.8359375f)) / (18.851562f - (_2787 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2815 = exp2(log2(max(0.0f, (_2788 + -0.8359375f)) / (18.851562f - (_2788 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2816 = dot(float3(_2813, _2814, _2815), float3(0.2126f, 0.7152f, 0.0722f));
        _2817 = WaveReadLaneFirst(_materialIndex);
        _2825 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2817 < (uint)170000), _2817, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _2826 = max(_2825, 0.0f);
        _2833 = _srcTargetSizeAndInv.w * 3.2307692f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2837 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_2833 + TEXCOORD.y)));
        _2847 = (pow(_2837.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2848 = (pow(_2837.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2849 = (pow(_2837.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2874 = exp2(log2(max(0.0f, (_2847 + -0.8359375f)) / (18.851562f - (_2847 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2875 = exp2(log2(max(0.0f, (_2848 + -0.8359375f)) / (18.851562f - (_2848 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2876 = exp2(log2(max(0.0f, (_2849 + -0.8359375f)) / (18.851562f - (_2849 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2877 = dot(float3(_2874, _2875, _2876), float3(0.2126f, 0.7152f, 0.0722f));
        _2878 = WaveReadLaneFirst(_materialIndex);
        _2886 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2878 < (uint)170000), _2878, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _2887 = max(_2886, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2897 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _2833)));
        _2907 = (pow(_2897.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2908 = (pow(_2897.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2909 = (pow(_2897.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2934 = exp2(log2(max(0.0f, (_2907 + -0.8359375f)) / (18.851562f - (_2907 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2935 = exp2(log2(max(0.0f, (_2908 + -0.8359375f)) / (18.851562f - (_2908 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2936 = exp2(log2(max(0.0f, (_2909 + -0.8359375f)) / (18.851562f - (_2909 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2937 = dot(float3(_2934, _2935, _2936), float3(0.2126f, 0.7152f, 0.0722f));
        _2938 = WaveReadLaneFirst(_materialIndex);
        _2946 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2938 < (uint)170000), _2938, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _2947 = max(_2946, 0.0f);
        _2959 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _2969 = (pow(_2959.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2970 = (pow(_2959.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2971 = (pow(_2959.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2996 = exp2(log2(max(0.0f, (_2969 + -0.8359375f)) / (18.851562f - (_2969 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2997 = exp2(log2(max(0.0f, (_2970 + -0.8359375f)) / (18.851562f - (_2970 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2998 = exp2(log2(max(0.0f, (_2971 + -0.8359375f)) / (18.851562f - (_2971 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2999 = dot(float3(_2996, _2997, _2998), float3(0.2126f, 0.7152f, 0.0722f));
        _3000 = WaveReadLaneFirst(_materialIndex);
        _3008 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_3000 < (uint)170000), _3000, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _3009 = max(_3008, 0.0f);
        _3016 = _srcTargetSizeAndInv.z * 0.8307693f;
        _3017 = _srcTargetSizeAndInv.w * 2.7692308f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _3022 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_3016 + TEXCOORD.x), (_3017 + TEXCOORD.y)));
        _3032 = (pow(_3022.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3033 = (pow(_3022.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3034 = (pow(_3022.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3059 = exp2(log2(max(0.0f, (_3032 + -0.8359375f)) / (18.851562f - (_3032 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3060 = exp2(log2(max(0.0f, (_3033 + -0.8359375f)) / (18.851562f - (_3033 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3061 = exp2(log2(max(0.0f, (_3034 + -0.8359375f)) / (18.851562f - (_3034 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3062 = dot(float3(_3059, _3060, _3061), float3(0.2126f, 0.7152f, 0.0722f));
        _3063 = WaveReadLaneFirst(_materialIndex);
        _3071 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_3063 < (uint)170000), _3063, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _3072 = max(_3071, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _3083 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _3016), (TEXCOORD.y - _3017)));
        _3093 = (pow(_3083.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3094 = (pow(_3083.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3095 = (pow(_3083.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3120 = exp2(log2(max(0.0f, (_3093 + -0.8359375f)) / (18.851562f - (_3093 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3121 = exp2(log2(max(0.0f, (_3094 + -0.8359375f)) / (18.851562f - (_3094 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3122 = exp2(log2(max(0.0f, (_3095 + -0.8359375f)) / (18.851562f - (_3095 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3123 = dot(float3(_3120, _3121, _3122), float3(0.2126f, 0.7152f, 0.0722f));
        _3124 = WaveReadLaneFirst(_materialIndex);
        _3132 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_3124 < (uint)170000), _3124, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _3133 = max(_3132, 0.0f);
        _3140 = _srcTargetSizeAndInv.z * 1.9384615f;
        _3141 = _srcTargetSizeAndInv.w * 6.4615383f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _3146 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_3140 + TEXCOORD.x), (_3141 + TEXCOORD.y)));
        _3156 = (pow(_3146.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3157 = (pow(_3146.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3158 = (pow(_3146.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3183 = exp2(log2(max(0.0f, (_3156 + -0.8359375f)) / (18.851562f - (_3156 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3184 = exp2(log2(max(0.0f, (_3157 + -0.8359375f)) / (18.851562f - (_3157 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3185 = exp2(log2(max(0.0f, (_3158 + -0.8359375f)) / (18.851562f - (_3158 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3186 = dot(float3(_3183, _3184, _3185), float3(0.2126f, 0.7152f, 0.0722f));
        _3187 = WaveReadLaneFirst(_materialIndex);
        _3195 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_3187 < (uint)170000), _3187, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _3196 = max(_3195, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _3207 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _3140), (TEXCOORD.y - _3141)));
        _3217 = (pow(_3207.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3218 = (pow(_3207.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3219 = (pow(_3207.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3244 = exp2(log2(max(0.0f, (_3217 + -0.8359375f)) / (18.851562f - (_3217 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3245 = exp2(log2(max(0.0f, (_3218 + -0.8359375f)) / (18.851562f - (_3218 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3246 = exp2(log2(max(0.0f, (_3219 + -0.8359375f)) / (18.851562f - (_3219 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3247 = dot(float3(_3244, _3245, _3246), float3(0.2126f, 0.7152f, 0.0722f));
        _3248 = WaveReadLaneFirst(_materialIndex);
        _3256 = WaveReadLaneFirst(BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_3248 < (uint)170000), _3248, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation);
        _3257 = max(_3256, 0.0f);
        _3264 = _2937 + _2877;
        _3272 = _2816 + _2756;
        _3280 = _2999 + _2695;
        _3325 = sin(_2648 * 3.1415927f);
        _3335 = saturate(exp2(log2(_3325 * ((_2648 * 3.0f) + 1.0f))));  // [sem: expr_sat]
        _3337 = 0.35f - (saturate(pow(_3325, 5.0f)) * 0.14999999f);
        _3354 = (((((_3337 * _608) * (((((((((_3272 + (_2766 * (_2753 - _2756))) + (_2826 * (_2813 - _2816))) + _3062) + (_3072 * (_3059 - _3062))) + _3123) + (_3133 * (_3120 - _3123))) * 0.31621623f) + (((_3280 + (_2705 * (_2692 - _2695))) + (_3009 * (_2996 - _2999))) * 0.22702703f)) + (((((((_3264 + (_2887 * (_2874 - _2877))) + (_2947 * (_2934 - _2937))) + _3186) + (_3196 * (_3183 - _3186))) + _3247) + (_3257 * (_3244 - _3247))) * 0.07027027f))) - _2640) * _3335) + _2640);
        _3355 = (((((_3337 * _609) * (((((((((_3272 + (_2766 * (_2754 - _2756))) + (_2826 * (_2814 - _2816))) + _3062) + (_3072 * (_3060 - _3062))) + _3123) + (_3133 * (_3121 - _3123))) * 0.31621623f) + (((_3280 + (_2705 * (_2693 - _2695))) + (_3009 * (_2997 - _2999))) * 0.22702703f)) + (((((((_3264 + (_2887 * (_2875 - _2877))) + (_2947 * (_2935 - _2937))) + _3186) + (_3196 * (_3184 - _3186))) + _3247) + (_3257 * (_3245 - _3247))) * 0.07027027f))) - _2642) * _3335) + _2642);
        _3356 = (((((_3337 * _610) * (((((((((_3272 + (_2766 * (_2755 - _2756))) + (_2826 * (_2815 - _2816))) + _3062) + (_3072 * (_3061 - _3062))) + _3123) + (_3133 * (_3122 - _3123))) * 0.31621623f) + (((_3280 + (_2705 * (_2694 - _2695))) + (_3009 * (_2998 - _2999))) * 0.22702703f)) + (((((((_3264 + (_2887 * (_2876 - _2877))) + (_2947 * (_2936 - _2937))) + _3186) + (_3196 * (_3185 - _3186))) + _3247) + (_3257 * (_3246 - _3247))) * 0.07027027f))) - _2644) * _3335) + _2644);
      } else {
        _3354 = _2640;
        _3355 = _2642;
        _3356 = _2644;
      }
    } else {
      _3354 = _2640;
      _3355 = _2642;
      _3356 = _2644;
    }
  }
  _3357 = (uint)(SV_Position.y);
  if (_etcParams.y == 1.0f) {
    _3370 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _3357, 0)))).x) & 127)))) + 0.5f);
  } else {
    _3370 = 1.0f;
  }
  _3373 = (_localToneMappingParams.w > 0.0f);
  if (_3373) {
    _3379 = _userImageAdjust.z * _exposure0.x;
    _3428 = exp2(log2(max(0.0f, (((_3379 * max(0.0f, (((_3354 * 1.70505f) - (_3355 * 0.62179f)) - (_3356 * 0.08326f)))) * _slopeParams.x) + _offsetParams.x))) * _powerParams.x);
    _3429 = exp2(log2(max(0.0f, (((max(0.0f, (((_3355 * 1.1408f) - (_3354 * 0.13026f)) - (_3356 * 0.01055f))) * _3379) * _slopeParams.y) + _offsetParams.y))) * _powerParams.y);
    _3430 = exp2(log2(max(0.0f, (((max(0.0f, (((_3354 * -0.024f) - (_3355 * 0.12897f)) + (_3356 * 1.15297f))) * _3379) * _slopeParams.z) + _offsetParams.z))) * _powerParams.z);
    _3432 = dot(float3(_3428, _3429, _3430), float3(0.212671f, 0.71516f, 0.072169f));
    _3439 = ((_3428 - _3432) * _powerParams.w) + _3432;
    _3440 = ((_3429 - _3432) * _powerParams.w) + _3432;
    _3441 = ((_3430 - _3432) * _powerParams.w) + _3432;
    _3460 = min(max(log2(mad(_3441, 0.079223745f, mad(_3440, 0.0784336f, (_3439 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _3461 = min(max(log2(mad(_3441, 0.07916613f, mad(_3440, 0.87846863f, (_3439 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _3462 = min(max(log2(mad(_3441, 0.879143f, mad(_3440, 0.0784336f, (_3439 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _3463 = _3460 * 0.060606062f;
    _3464 = _3461 * 0.060606062f;
    _3465 = _3462 * 0.060606062f;
    _3466 = _3463 * _3463;
    _3467 = _3464 * _3464;
    _3468 = _3465 * _3465;
    _3514 = min(0.0f, (-0.0f - (((_3460 * 0.0072181816f) + ((_3466 * 0.4298f) + (((_3466 * _3466) * ((31.96f - (_3460 * 2.4327273f)) + (_3466 * 15.5f))) - ((_3460 * 0.41624245f) * _3466)))) + -0.00232f)));
    _3515 = min(0.0f, (-0.0f - (((_3461 * 0.0072181816f) + ((_3467 * 0.4298f) + (((_3467 * _3467) * ((31.96f - (_3461 * 2.4327273f)) + (_3467 * 15.5f))) - ((_3461 * 0.41624245f) * _3467)))) + -0.00232f)));
    _3516 = min(0.0f, (-0.0f - (((_3462 * 0.0072181816f) + ((_3468 * 0.4298f) + (((_3468 * _3468) * ((31.96f - (_3462 * 2.4327273f)) + (_3468 * 15.5f))) - ((_3462 * 0.41624245f) * _3468)))) + -0.00232f)));
    _3517 = -0.0f - _3514;
    _3518 = -0.0f - _3515;
    _3519 = -0.0f - _3516;
    _3520 = dot(float3(_3517, _3518, _3519), float3(0.2126f, 0.7152f, 0.0722f));
    if (_nightToneParm == 1) {
      _3537 = exp2(exp2(log2(abs((_time.w * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _3538 = -0.79999995f / _3537;
      _3539 = -1.2f / _3537;
      _3540 = 0.20000005f / _3537;
      _3546 = saturate((_exposure2.x + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _3549 = saturate((_exposure2.x + -0.1f) * 2.0f);  // [sem: expr_sat]
      _3556 = (_3538 + 1.4f) + (_3549 * (-0.39999998f - _3538));
      _3557 = (_3539 + 1.6f) + (_3549 * (-0.6f - _3539));
      _3558 = (_3540 + 0.9f) + (_3549 * (0.5f - _3540));
      _3575 = (lerp(_3557, 1.2f, _3546));  // [sem: blended]
      _3576 = (lerp(_3556, 1.0f, _3546));  // [sem: blended]
      _3577 = (lerp(_3558, 1.4f, _3546));  // [sem: blended]
    } else {
      _3575 = ((saturate((_exposure2.x + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _3576 = 1.0f;  // [sem: blended]
      _3577 = 1.4f;  // [sem: blended]
    }
    _3587 = 1.0f - _3575;
    _3612 = ((exp2(log2(((saturate((_3514 * _3514) * _3517) * _3587) + _3575) * _3517) * _3576) - _3520) * _3577) + _3520;
    _3613 = ((exp2(log2(((saturate((_3515 * _3515) * _3518) * _3587) + _3575) * _3518) * _3576) - _3520) * _3577) + _3520;
    _3614 = ((exp2(log2(((saturate((_3516 * _3516) * _3519) * _3587) + _3575) * _3519) * _3576) - _3520) * _3577) + _3520;
    _3633 = saturate(exp2(log2(mad(_3614, -0.09902974f, mad(_3613, -0.09802088f, (_3612 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _3634 = saturate(exp2(log2(mad(_3614, -0.098961174f, mad(_3613, 1.1519032f, (_3612 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _3635 = saturate(exp2(log2(mad(_3614, 1.1510737f, mad(_3613, -0.09804345f, (_3612 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    if (_etcParams.z == 0.0f) {
      _3641 = 1.0f - abs(_etcParams.w);
      _3645 = saturate(_etcParams.w);  // [sem: expr_sat]
      _3646 = (_3641 * _3633) + _3645;
      _3647 = (_3641 * _3634) + _3645;
      _3648 = (_3641 * _3635) + _3645;
      if (_colorGradingParams.w > 0.0f) {
        _3653 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
        _3670 = (((max(0.0f, (1.0f - _3646)) - _3646) * _3653) + _3646);
        _3671 = (((max(0.0f, (1.0f - _3647)) - _3647) * _3653) + _3647);
        _3672 = (((max(0.0f, (1.0f - _3648)) - _3648) * _3653) + _3648);
      } else {
        _3670 = _3646;
        _3671 = _3647;
        _3672 = _3648;
      }
      _3678 = _userImageAdjust.y + 1.0f;
      _3682 = _userImageAdjust.x + 0.5f;
      _3683 = ((_3670 + -0.5f) * _3678) + _3682;
      _3684 = ((_3671 + -0.5f) * _3678) + _3682;
      _3685 = ((_3672 + -0.5f) * _3678) + _3682;
      _3715 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _3726 = exp2(log2(saturate(mad(_colorBlind0.z, _3685, mad(_colorBlind0.y, _3684, (_colorBlind0.x * _3683))))) * _3715);
      _3727 = exp2(log2(saturate(mad(_colorBlind1.z, _3685, mad(_colorBlind1.y, _3684, (_colorBlind1.x * _3683))))) * _3715);
      _3728 = exp2(log2(saturate(mad(_colorBlind2.z, _3685, mad(_colorBlind2.y, _3684, (_colorBlind2.x * _3683))))) * _3715);
    } else {
      _3726 = _3633;
      _3727 = _3634;
      _3728 = _3635;
    }
  } else {
    _3726 = _3354;
    _3727 = _3355;
    _3728 = _3356;
  }
  if (_etcParams.y > 1.0f) {
    _3737 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _3738 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _3742 = saturate(1.0f - (dot(float2(_3737, _3738), float2(_3737, _3738)) * saturate(_etcParams.y + -1.0f)));  // [sem: expr_sat]
    _3747 = (_3742 * _3726);
    _3748 = (_3742 * _3727);
    _3749 = (_3742 * _3728);
  } else {
    _3747 = _3726;
    _3748 = _3727;
    _3749 = _3728;
  }
  if (_3373 && (_etcParams.z > 0.0f)) {
    _3779 = select((_3747 <= 0.0031308f), (_3747 * 12.92f), (((pow(_3747, 0.41666666f)) * 1.055f) + -0.055f));
    _3780 = select((_3748 <= 0.0031308f), (_3748 * 12.92f), (((pow(_3748, 0.41666666f)) * 1.055f) + -0.055f));
    _3781 = select((_3749 <= 0.0031308f), (_3749 * 12.92f), (((pow(_3749, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _3779 = _3747;
    _3780 = _3748;
    _3781 = _3749;
  }
  if (!(!(_etcParams.y >= 1.0f))) {
    _3786 = (float)((uint)((uint)(_3357)));
    if (!(_3786 < _viewDir.w)) {
      if (!(_3786 >= (_screenSizeAndInvSize.y - _viewDir.w))) {
        _3795 = _3779;
        _3796 = _3780;
        _3797 = _3781;
      } else {
        _3795 = 0.0f;
        _3796 = 0.0f;
        _3797 = 0.0f;
      }
    } else {
      _3795 = 0.0f;
      _3796 = 0.0f;
      _3797 = 0.0f;
    }
  } else {
    _3795 = _3779;
    _3796 = _3780;
    _3797 = _3781;
  }
  _3807 = exp2(log2(_3795 * 0.0001f) * 0.15930176f);
  _3808 = exp2(log2(_3796 * 0.0001f) * 0.15930176f);
  _3809 = exp2(log2(_3797 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_3807 * 18.6875f) + 1.0f)) * ((_3807 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_3808 * 18.6875f) + 1.0f)) * ((_3808 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_3809 * 18.6875f) + 1.0f)) * ((_3809 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _3370;
  return SV_Target;
}
