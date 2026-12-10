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

Texture2D<float> __3__36__0__0__g_waterDepthTop : register(t78, space36);

Texture2D<float> __3__36__0__0__g_waterDepthTopDetail : register(t87, space36);

Texture2D<float> __3__36__0__0__g_waterDepthBottom : register(t88, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthTop : register(t89, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthBottom : register(t90, space36);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_gbufferNormal : register(t54, space36);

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

cbuffer __3__35__0__0__WaterConstantBuffer : register(b1, space35) {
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

cbuffer __3__35__0__0__SeaConstantBuffer : register(b46, space35) {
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

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b45, space35) {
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
  int _35;
  float4 _38;
  float _48;
  float _49;
  float _50;
  float _79;
  float _80;
  float _83;
  int _84;
  float _91;
  float _92;
  float _93;
  float _94;
  float _95;
  float _97;
  int _98;
  float _105;
  float _106;
  float _107;
  int _144;
  float _151;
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
  float _681;
  float _682;
  float _683;
  float _1806;
  float _1807;
  float _1808;
  float _2000;
  float _2001;
  float _2002;
  float _2015;
  float _2016;
  float _2510;
  float _2553;
  float _2554;
  bool _2592;
  float _2593;
  float _2594;
  float _2600;
  float _3371;
  float _3372;
  float _3373;
  float _3387;
  float _3592;
  float _3593;
  float _3594;
  float _3687;
  float _3688;
  float _3689;
  float _3743;
  float _3744;
  float _3745;
  float _3764;
  float _3765;
  float _3766;
  float _3796;
  float _3797;
  float _3798;
  float _3812;
  float _3813;
  float _3814;
  int _156;
  float _163;
  float _164;
  float _165;
  float _167;
  int _168;
  float _175;
  float _176;
  float _177;
  float _180;
  float _181;
  int _194;
  int _201;
  int _202;
  float4 _209;
  int _213;
  int _220;
  int _221;
  float4 _228;
  float _250;
  float _255;
  float _256;
  int _265;
  float _272;
  float _273;
  float _282;
  float _283;
  float _289;
  float _290;
  float _291;
  float _292;
  float _294;
  float _295;
  float _296;
  float _297;
  float _299;
  float _300;
  float _301;
  float _302;
  float _304;
  float _305;
  float _306;
  float _307;
  float _309;
  float _310;
  float _311;
  float _312;
  float _314;
  float _318;
  float _322;
  float _326;
  float _328;
  float _329;
  float _330;
  float _331;
  float _339;
  float _344;
  float _345;
  float4 _353;
  float _366;
  float _367;
  float _368;
  float _370;
  float _375;
  float _379;
  float _382;
  float _383;
  float _385;
  float _386;
  float _392;
  float _393;
  float _394;
  float _395;
  float _398;
  float _402;
  float _404;
  int _406;
  float _409;
  float _412;
  float _414;
  float _442;
  float _444;
  float _445;
  float _446;
  float _447;
  float _449;
  float _451;
  float _453;
  float _455;
  float _456;
  float _458;
  float _469;
  float _470;
  float _472;
  float _473;
  float _474;
  float _483;
  float _485;
  float _488;
  float _489;
  float _495;
  float _496;
  float _497;
  float _499;
  float _501;
  float _502;
  float _521;
  float _523;
  int _525;
  float _529;
  float _530;
  float _533;
  float _534;
  float _537;
  float _540;
  float _543;
  float _544;
  float _545;
  float _546;
  float _549;
  float _572;
  float _585;
  float _597;
  float _611;
  float _612;
  float _613;
  float4 _619;
  float _629;
  float _630;
  float _631;
  float _656;
  float _657;
  float _658;
  float _660;
  int _661;
  float _668;
  float _669;
  float _670;
  float _687;
  float _688;
  float _689;
  float _693;
  float _697;
  float4 _700;
  float _710;
  float _711;
  float _712;
  float _737;
  float _738;
  float _739;
  float _740;
  int _741;
  float _748;
  float _749;
  float _750;
  float _757;
  float4 _761;
  float _771;
  float _772;
  float _773;
  float _798;
  float _799;
  float _800;
  float _801;
  int _802;
  float _809;
  float _810;
  float _811;
  float4 _821;
  float _831;
  float _832;
  float _833;
  float _858;
  float _859;
  float _860;
  float _861;
  int _862;
  float _869;
  float _870;
  float _871;
  float _878;
  float4 _882;
  float _892;
  float _893;
  float _894;
  float _919;
  float _920;
  float _921;
  float _922;
  int _923;
  float _930;
  float _931;
  float _932;
  float4 _942;
  float _952;
  float _953;
  float _954;
  float _979;
  float _980;
  float _981;
  float _982;
  int _983;
  float _990;
  float _991;
  float _992;
  float _1000;
  float _1001;
  float4 _1004;
  float _1014;
  float _1015;
  float _1016;
  float _1041;
  float _1042;
  float _1043;
  float _1044;
  int _1045;
  float _1052;
  float _1053;
  float _1054;
  float _1061;
  float _1062;
  float4 _1067;
  float _1077;
  float _1078;
  float _1079;
  float _1104;
  float _1105;
  float _1106;
  float _1107;
  int _1108;
  float _1115;
  float _1116;
  float _1117;
  float4 _1128;
  float _1138;
  float _1139;
  float _1140;
  float _1165;
  float _1166;
  float _1167;
  float _1168;
  int _1169;
  float _1176;
  float _1177;
  float _1178;
  float _1185;
  float _1186;
  float4 _1191;
  float _1201;
  float _1202;
  float _1203;
  float _1228;
  float _1229;
  float _1230;
  float _1231;
  int _1232;
  float _1239;
  float _1240;
  float _1241;
  float4 _1252;
  float _1262;
  float _1263;
  float _1264;
  float _1289;
  float _1290;
  float _1291;
  float _1292;
  int _1293;
  float _1300;
  float _1301;
  float _1302;
  float _1309;
  float _1317;
  float _1325;
  float _1370;
  float _1380;
  float _1382;
  int _1399;
  float _1406;
  float _1407;
  float _1408;
  float4 _1412;
  float _1422;
  float _1423;
  float _1424;
  float _1449;
  float _1450;
  float _1451;
  float _1452;
  int _1453;
  float _1460;
  float _1461;
  float _1462;
  float _1474;
  float _1475;
  float _1476;
  float _1477;
  float _1481;
  float _1482;
  float _1487;
  float _1491;
  bool _1492;
  int _1493;
  float _1500;
  float _1501;
  float _1503;
  float _1521;
  float _1526;
  float4 _1529;
  float _1539;
  float _1540;
  float _1541;
  float _1566;
  float _1567;
  float _1568;
  float _1569;
  int _1570;
  float _1577;
  float _1578;
  float _1579;
  float _1594;
  float _1596;
  float _1598;
  float _1599;
  float _1600;
  float _1601;
  float _1602;
  float4 _1617;
  float _1627;
  float _1628;
  float _1629;
  float _1654;
  float _1657;
  int _1658;
  float _1665;
  float _1666;
  float4 _1675;
  float _1685;
  float _1686;
  float _1687;
  float _1712;
  float _1713;
  float _1714;
  float _1715;
  int _1716;
  float _1723;
  float _1724;
  float _1725;
  float _1732;
  float _1733;
  float _1734;
  float4 _1735;
  float _1745;
  float _1746;
  float _1747;
  float _1774;
  float _1775;
  int _1776;
  float _1783;
  float _1784;
  float _1790;
  float _1794;
  float _1801;
  float _1812;
  int _1817;
  float _1824;
  float _1825;
  float _1830;
  float _1833;
  float _1834;
  float _1835;
  float4 _1850;
  float _1860;
  float _1861;
  float _1862;
  float _1887;
  float _1888;
  float _1889;
  float _1890;
  int _1891;
  float _1898;
  float _1899;
  float _1900;
  float _1907;
  float4 _1911;
  float _1921;
  float _1922;
  float _1923;
  float _1948;
  float _1949;
  float _1950;
  float _1951;
  int _1952;
  float _1959;
  float _1960;
  float _1961;
  float _1968;
  float _1971;
  float _1973;
  float _1986;
  float _1987;
  float _1988;
  float _1989;
  float _2006;
  float _2009;
  int _2017;
  float _2024;
  float _2025;
  int _2026;
  float _2033;
  float _2034;
  float _2035;
  float _2036;
  float _2038;
  float _2039;
  float _2042;
  float _2043;
  float _2044;
  float _2046;
  float _2047;
  float _2048;
  float _2049;
  float _2050;
  float _2051;
  float _2052;
  float _2053;
  float _2054;
  float _2055;
  int _2056;
  float _2063;
  float _2064;
  float _2065;
  float _2067;
  int _2069;
  int _2076;
  int _2077;
  int _2086;
  int _2093;
  int _2094;
  int _2103;
  int _2110;
  int _2111;
  int _2120;
  float _2127;
  float _2128;
  float _2129;
  float _2131;
  int _2133;
  int _2140;
  int _2141;
  int _2150;
  int _2157;
  int _2158;
  int _2167;
  int _2174;
  int _2175;
  int _2187;
  float _2194;
  float _2195;
  float _2196;
  float _2197;
  float _2199;
  float _2200;
  float _2205;
  float _2206;
  float _2207;
  float _2212;
  float _2213;
  float _2214;
  float _2215;
  float _2216;
  float _2217;
  float _2218;
  float _2219;
  float _2220;
  float _2221;
  int _2222;
  float _2229;
  float _2230;
  float _2231;
  float _2233;
  int _2235;
  int _2242;
  int _2243;
  int _2252;
  int _2259;
  int _2260;
  int _2269;
  int _2276;
  int _2277;
  int _2286;
  float _2293;
  float _2294;
  float _2295;
  float _2297;
  int _2299;
  int _2306;
  int _2307;
  int _2316;
  int _2323;
  int _2324;
  int _2333;
  int _2340;
  int _2341;
  int _2353;
  float _2360;
  float _2361;
  int _2368;
  int _2375;
  int _2376;
  float _2379;
  float _2382;
  float _2384;
  int _2412;
  float _2419;
  float _2420;
  int _2422;
  float _2429;
  float _2430;
  float _2435;
  float _2436;
  float _2438;
  float _2439;
  float _2440;
  float _2441;
  float _2443;
  float _2445;
  float _2447;
  float _2449;
  float _2450;
  float _2452;
  float _2463;
  float _2464;
  float _2466;
  float _2467;
  float _2468;
  float _2477;
  float _2480;
  float _2483;
  float _2484;
  float _2490;
  float _2491;
  float _2492;
  float _2494;
  float _2496;
  float _2497;
  float _2516;
  float _2518;
  int _2520;
  float _2524;
  float _2525;
  float _2528;
  float _2529;
  float _2532;
  float _2535;
  float _2538;
  float _2539;
  float _2540;
  float _2541;
  float _2544;
  float _2567;
  float _2580;
  float _2585;
  float _2595;
  float _2609;
  float _2614;
  float _2622;
  float _2624;
  float _2629;
  float _2634;
  float _2640;
  float _2657;
  float _2659;
  float _2661;
  float _2665;
  float _2669;
  float4 _2672;
  float _2682;
  float _2683;
  float _2684;
  float _2709;
  float _2710;
  float _2711;
  float _2712;
  int _2713;
  float _2720;
  float _2721;
  float _2722;
  float _2729;
  float4 _2733;
  float _2743;
  float _2744;
  float _2745;
  float _2770;
  float _2771;
  float _2772;
  float _2773;
  int _2774;
  float _2781;
  float _2782;
  float _2783;
  float4 _2793;
  float _2803;
  float _2804;
  float _2805;
  float _2830;
  float _2831;
  float _2832;
  float _2833;
  int _2834;
  float _2841;
  float _2842;
  float _2843;
  float _2850;
  float4 _2854;
  float _2864;
  float _2865;
  float _2866;
  float _2891;
  float _2892;
  float _2893;
  float _2894;
  int _2895;
  float _2902;
  float _2903;
  float _2904;
  float4 _2914;
  float _2924;
  float _2925;
  float _2926;
  float _2951;
  float _2952;
  float _2953;
  float _2954;
  int _2955;
  float _2962;
  float _2963;
  float _2964;
  float _2972;
  float _2973;
  float4 _2976;
  float _2986;
  float _2987;
  float _2988;
  float _3013;
  float _3014;
  float _3015;
  float _3016;
  int _3017;
  float _3024;
  float _3025;
  float _3026;
  float _3033;
  float _3034;
  float4 _3039;
  float _3049;
  float _3050;
  float _3051;
  float _3076;
  float _3077;
  float _3078;
  float _3079;
  int _3080;
  float _3087;
  float _3088;
  float _3089;
  float4 _3100;
  float _3110;
  float _3111;
  float _3112;
  float _3137;
  float _3138;
  float _3139;
  float _3140;
  int _3141;
  float _3148;
  float _3149;
  float _3150;
  float _3157;
  float _3158;
  float4 _3163;
  float _3173;
  float _3174;
  float _3175;
  float _3200;
  float _3201;
  float _3202;
  float _3203;
  int _3204;
  float _3211;
  float _3212;
  float _3213;
  float4 _3224;
  float _3234;
  float _3235;
  float _3236;
  float _3261;
  float _3262;
  float _3263;
  float _3264;
  int _3265;
  float _3272;
  float _3273;
  float _3274;
  float _3281;
  float _3289;
  float _3297;
  float _3342;
  float _3352;
  float _3354;
  uint _3374;
  float _3376;
  float _3389;
  bool _3390;
  float _3393;
  float _3395;
  float _3396;
  float _3419;
  float _3420;
  float _3421;
  float _3423;
  float _3424;
  float _3425;
  float _3427;
  float _3428;
  float _3429;
  float _3445;
  float _3446;
  float _3447;
  float _3448;
  float _3449;
  float _3456;
  float _3457;
  float _3458;
  float _3477;
  float _3478;
  float _3479;
  float _3480;
  float _3481;
  float _3482;
  float _3483;
  float _3484;
  float _3485;
  float _3531;
  float _3532;
  float _3533;
  float _3534;
  float _3535;
  float _3536;
  float _3537;
  float _3539;
  int _3541;
  float _3545;
  float _3554;
  float _3555;
  float _3556;
  float _3557;
  float _3563;
  float _3566;
  float _3573;
  float _3574;
  float _3575;
  float _3604;
  float _3629;
  float _3630;
  float _3631;
  float _3650;
  float _3651;
  float _3652;
  float _3653;
  float _3656;
  float _3658;
  float _3662;
  float _3663;
  float _3664;
  float _3665;
  float _3667;
  float _3670;
  float _3690;
  float _3691;
  float _3695;
  float _3699;
  float _3700;
  float _3701;
  float _3702;
  float _3704;
  float _3705;
  float _3706;
  float _3708;
  float _3709;
  float _3710;
  float _3712;
  float _3713;
  float _3714;
  float _3727;
  float _3732;
  float _3754;
  float _3755;
  float _3759;
  float _3767;
  float _3802;
  float _3803;
  float _3807;
  float _3824;
  float _3825;
  float _3826;
  _35 = _materialIndex;
  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
  _38 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
  _48 = (pow(_38.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  _49 = (pow(_38.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  _50 = (pow(_38.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  _79 = _srcTargetSizeAndInv.x;
  _80 = _srcTargetSizeAndInv.y;
  _83 = (_79 / max(_80, 1.0f)) * TEXCOORD.x;
  _84 = WaveReadLaneFirst(_35);
  // [sem: bindlessParameters_PostProcessUnderwater_load]
  _91 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_84 < (uint)170000), _84, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._wobbleScale;
  _92 = WaveReadLaneFirst(_91);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
  _93 = max(_92, 0.001f);
  _94 = _93 * _83;
  _95 = _93 * TEXCOORD.y;
  _97 = _time.x;
  _98 = WaveReadLaneFirst(_35);
  // [sem: bindlessParameters_PostProcessUnderwater_load]
  _105 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_98 < (uint)170000), _98, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._wobbleSpeed;
  _106 = WaveReadLaneFirst(_105);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
  _107 = _106 * _97;
  _144 = WaveReadLaneFirst(_35);
  // [sem: bindlessParameters_PostProcessUnderwater_load]
  _151 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_144 < (uint)170000), _144, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._hazeStrength;
  _152 = WaveReadLaneFirst(_151);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
  _153 = max(_152, 0.0f);
  if (!(_153 <= 0.0f)) {
    _156 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _163 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_156 < (uint)170000), _156, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._hazeScale;
    _164 = WaveReadLaneFirst(_163);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _165 = max(_164, 0.001f);
    _167 = _time.x;
    _168 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _175 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_168 < (uint)170000), _168, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._hazeSpeed;
    _176 = WaveReadLaneFirst(_175);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _177 = _176 * _167;
    _180 = (_83 * 1.65f) * _165;
    _181 = (TEXCOORD.y * 0.72f) * _165;
    _194 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _201 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_194 < (uint)170000), _194, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._heatHazeLookupTexture;
    _202 = WaveReadLaneFirst(_201);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _209 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_202 < (uint)65000), _202, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_177 * 0.035f) + _180), ((_177 * 0.22f) + _181)));
    _213 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _220 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_213 < (uint)170000), _213, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._heatHazeLookupTexture;
    _221 = WaveReadLaneFirst(_220);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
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
  _265 = WaveReadLaneFirst(_35);
  // [sem: bindlessParameters_PostProcessUnderwater_load]
  _272 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_265 < (uint)170000), _265, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._wobbleStrength;
  _273 = WaveReadLaneFirst(_272);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
  _282 = min(max(((_263 + TEXCOORD.x) + (_273 * (((sin((((TEXCOORD.y + _83) * 10.0f) * _93) - (_107 * 1.35f)) * 0.35f) + sin((_107 * 2.0f) + (_95 * 18.0f))) + (cos((_95 * 7.0f) - (_107 * 1.1f)) * 0.2f)))), 0.001f), 0.999f);
  _283 = min(max(((_264 + TEXCOORD.y) + (_273 * (((sin((_107 * 1.2f) + (((_83 - TEXCOORD.y) * 9.0f) * _93)) * 0.3f) + cos((_94 * 16.0f) - (_107 * 1.75f))) + (sin((_107 * 1.05f) + (_94 * 6.0f)) * 0.18f)))), 0.001f), 0.999f);
  _289 = (_282 * 2.0f) + -1.0f;
  _290 = _283 * 2.0f;
  _291 = 1.0f - _290;
  _292 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_282, _283))).x));
  _294 = _invViewProj[0].x;
  _295 = _invViewProj[1].x;
  _296 = _invViewProj[2].x;
  _297 = _invViewProj[3].x;
  _299 = _invViewProj[0].y;
  _300 = _invViewProj[1].y;
  _301 = _invViewProj[2].y;
  _302 = _invViewProj[3].y;
  _304 = _invViewProj[0].z;
  _305 = _invViewProj[1].z;
  _306 = _invViewProj[2].z;
  _307 = _invViewProj[3].z;
  _309 = _invViewProj[0].w;
  _310 = _invViewProj[1].w;
  _311 = _invViewProj[2].w;
  _312 = _invViewProj[3].w;
  _314 = mad(_299, _291, (_294 * _289));
  _318 = mad(_300, _291, (_295 * _289));
  _322 = mad(_301, _291, (_296 * _289));
  _326 = mad(_302, _291, (_297 * _289));
  _328 = mad(_307, _292, _326) + _312;
  _329 = (mad(_304, _292, _314) + _309) / _328;
  _330 = (mad(_305, _292, _318) + _310) / _328;
  _331 = (mad(_306, _292, _322) + _311) / _328;
  _339 = (_312 + _307) + _326;
  _344 = _bufferSizeAndInvSize.x;
  _345 = _bufferSizeAndInvSize.y;
  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _353 = __3__36__0__0__g_gbufferNormal.Load(int3(((int)((uint)((_344 * _282) + -0.5f))), ((int)((uint)((_345 * _283) + -0.5f))), 0));
  _366 = (saturate(_353.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _367 = (saturate(_353.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _368 = (saturate(_353.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _370 = rsqrt(dot(float3(_366, _367, _368), float3(_366, _367, _368)));  // [sem: invLength]
  _375 = _sunDirection.y;
  bool __branch_chain_261;
  if (_375 > 0.0f) {
    __branch_chain_261 = true;
  } else {
    _379 = _moonDirection.y;
    if (_375 > _379) {
      __branch_chain_261 = true;
    } else {
      __branch_chain_261 = false;
    }
  }
  if (__branch_chain_261) {
    _382 = _sunDirection.x;
    _383 = _sunDirection.z;
    _388 = _382;
    _389 = _375;
    _390 = _383;
  } else {
    _385 = _moonDirection.x;
    _386 = _moonDirection.z;
    _388 = _385;
    _389 = _379;
    _390 = _386;
  }
  _392 = rsqrt(dot(float3(_388, _389, _390), float3(_388, _389, _390)));  // [sem: invLength]
  _393 = _392 * _388;
  _394 = _392 * _389;
  _395 = _392 * _390;
  _398 = saturate((_394 + -0.15f) * 3.3333335f);  // [sem: expr_sat]
  _402 = (_398 * _398) * (3.0f - (_398 * 2.0f));
  _404 = saturate(dot(float3((_370 * _366), (_370 * _367), (_368 * _370)), float3(_393, _394, _395)));  // [sem: expr_sat]
  _406 = _underWaterTintColor;
  _409 = (float)((uint)((uint)(((uint)((uint)(_406)) >> 16) & 255)));
  _412 = (float)((uint)((uint)(((uint)((uint)(_406)) >> 8) & 255)));
  _414 = (float)((uint)((uint)(_406 & 255)));
  _442 = (((_310 + _305) + _318) / _339) + -0.006f;
  _444 = _viewPos.x;
  _445 = _viewPos.y;
  _446 = _viewPos.z;
  _447 = (((_314 + _304) + _309) / _339) - _444;
  _449 = (((_311 + _306) + _322) / _339) - _446;
  _451 = _waterDepthFieldSize.x;
  _453 = (_451 + -1.0f) * 0.5f;
  _455 = _waterDepthMinMax.z;
  _456 = abs(_447);
  _458 = abs(_449);
  if (and(and(((_456 - _453) < 0.0f), (((1.0f - _455) + abs(_442 - _445)) < 0.0f)), ((_458 - _453) < 0.0f))) {
    _469 = _waterDepthFieldSize.z;
    _470 = _waterDepthFieldSize.w;
    _472 = _470 * _449;
    _473 = (_469 * _447) + 0.5f;
    _474 = _472 + 0.5f;
    if (!or((_474 >= 1.0f), or((_474 <= 0.0f), or((_473 <= 0.0f), (_473 >= 1.0f))))) {
      _483 = 0.5f - _472;
      // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
      _485 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_473, _483), 0.0f);
      _488 = _waterDepthDetailFieldSize.x;
      _489 = _waterDepthDetailFieldSize.y;
      _495 = _waterDepthMinMax.y;
      _496 = _waterDepthMinMax.x;
      _497 = _495 - _496;
      _499 = (_445 + _455) - _496;
      if (and((_456 < (_488 * 0.5f)), (_458 < (_489 * 0.5f)))) {
        _501 = _waterDepthDetailFieldSize.z;
        _502 = _waterDepthDetailFieldSize.w;
        _515 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_501 * _447) + 0.5f), (0.5f - (_502 * _449))), 0.0f)).x);
      } else {
        _515 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_473, _483), 0.0f)).x);
      }
      _521 = select((_515 < 1.0f), (_499 - (_515 * _497)), -10000.0f);
      _523 = select((_485.x < 1.0f), (_499 - (_497 * _485.x)), -10000.0f);
      _525 = _isAirPocketRendered;
      if (!(_525 == 0)) {
        _529 = _airPocketDepthFieldSize.z;
        _530 = _airPocketDepthFieldSize.w;
        _533 = (_529 * _447) + 0.5f;
        _534 = 0.5f - (_530 * _449);
        // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
        _537 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_533, _534), 0.0f);
        // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
        _540 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_533, _534), 0.0f);
        _543 = _airPocketDepthMinMax.z;
        _544 = _airPocketDepthMinMax.y;
        _545 = _airPocketDepthMinMax.x;
        _546 = _544 - _545;
        _549 = (_543 + _445) - _545;
        _558 = select((_537.x < 1.0f), (_549 - (_546 * _537.x)), -10000.0f);
        _559 = select((_540.x < 1.0f), (_549 - (_546 * _540.x)), -10000.0f);
      } else {
        _558 = -10000.0f;
        _559 = -10000.0f;
      }
      if (and(and((_442 >= _523), (_442 < _521)), or((_442 > _558), (_442 < _559)))) {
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
  _611 = select(_593, (exp2(log2(max(0.0f, (_48 + -0.8359375f)) / (18.851562f - (_48 * 18.6875f))) * 6.277395f) * 10000.0f), 0.0f);
  _612 = select(_593, (exp2(log2(max(0.0f, (_49 + -0.8359375f)) / (18.851562f - (_49 * 18.6875f))) * 6.277395f) * 10000.0f), 0.0f);
  _613 = select(_593, (exp2(log2(max(0.0f, (_50 + -0.8359375f)) / (18.851562f - (_50 * 18.6875f))) * 6.277395f) * 10000.0f), 0.0f);
  if (or((_404 <= 0.0f), (!_593))) {
    _619 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _629 = (pow(_619.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _630 = (pow(_619.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _631 = (pow(_619.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _656 = exp2(log2(max(0.0f, (_629 + -0.8359375f)) / (18.851562f - (_629 * 18.6875f))) * 6.277395f) * 10000.0f;
    _657 = exp2(log2(max(0.0f, (_630 + -0.8359375f)) / (18.851562f - (_630 * 18.6875f))) * 6.277395f) * 10000.0f;
    _658 = exp2(log2(max(0.0f, (_631 + -0.8359375f)) / (18.851562f - (_631 * 18.6875f))) * 6.277395f) * 10000.0f;
    if (_593) {
      _660 = dot(float3(_656, _657, _658), float3(0.2126f, 0.7152f, 0.0722f));
      _661 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _668 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_661 < (uint)170000), _661, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
      _669 = WaveReadLaneFirst(_668);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _670 = max(_669, 0.0f);
      _681 = ((_670 * (_656 - _660)) + _660);
      _682 = ((_670 * (_657 - _660)) + _660);
      _683 = ((_670 * (_658 - _660)) + _660);
    } else {
      _681 = _656;
      _682 = _657;
      _683 = _658;
    }
    _687 = (_681 * _608) + _611;
    _688 = (_682 * _609) + _612;
    _689 = (_683 * _610) + _613;
    if (_593) {
      _693 = 1.0f - saturate(_594 * -25.0f);
      if (_693 > 0.0f) {
        _697 = _srcTargetSizeAndInv.w;
        _700 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _710 = (pow(_700.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _711 = (pow(_700.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _712 = (pow(_700.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _737 = exp2(log2(max(0.0f, (_710 + -0.8359375f)) / (18.851562f - (_710 * 18.6875f))) * 6.277395f) * 10000.0f;
        _738 = exp2(log2(max(0.0f, (_711 + -0.8359375f)) / (18.851562f - (_711 * 18.6875f))) * 6.277395f) * 10000.0f;
        _739 = exp2(log2(max(0.0f, (_712 + -0.8359375f)) / (18.851562f - (_712 * 18.6875f))) * 6.277395f) * 10000.0f;
        _740 = dot(float3(_737, _738, _739), float3(0.2126f, 0.7152f, 0.0722f));
        _741 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _748 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_741 < (uint)170000), _741, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _749 = WaveReadLaneFirst(_748);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _750 = max(_749, 0.0f);
        _757 = _697 * 1.3846154f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _761 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_757 + TEXCOORD.y)));
        _771 = (pow(_761.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _772 = (pow(_761.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _773 = (pow(_761.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _798 = exp2(log2(max(0.0f, (_771 + -0.8359375f)) / (18.851562f - (_771 * 18.6875f))) * 6.277395f) * 10000.0f;
        _799 = exp2(log2(max(0.0f, (_772 + -0.8359375f)) / (18.851562f - (_772 * 18.6875f))) * 6.277395f) * 10000.0f;
        _800 = exp2(log2(max(0.0f, (_773 + -0.8359375f)) / (18.851562f - (_773 * 18.6875f))) * 6.277395f) * 10000.0f;
        _801 = dot(float3(_798, _799, _800), float3(0.2126f, 0.7152f, 0.0722f));
        _802 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _809 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_802 < (uint)170000), _802, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _810 = WaveReadLaneFirst(_809);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _811 = max(_810, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _821 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _757)));
        _831 = (pow(_821.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _832 = (pow(_821.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _833 = (pow(_821.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _858 = exp2(log2(max(0.0f, (_831 + -0.8359375f)) / (18.851562f - (_831 * 18.6875f))) * 6.277395f) * 10000.0f;
        _859 = exp2(log2(max(0.0f, (_832 + -0.8359375f)) / (18.851562f - (_832 * 18.6875f))) * 6.277395f) * 10000.0f;
        _860 = exp2(log2(max(0.0f, (_833 + -0.8359375f)) / (18.851562f - (_833 * 18.6875f))) * 6.277395f) * 10000.0f;
        _861 = dot(float3(_858, _859, _860), float3(0.2126f, 0.7152f, 0.0722f));
        _862 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _869 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_862 < (uint)170000), _862, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _870 = WaveReadLaneFirst(_869);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _871 = max(_870, 0.0f);
        _878 = _697 * 3.2307692f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _882 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_878 + TEXCOORD.y)));
        _892 = (pow(_882.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _893 = (pow(_882.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _894 = (pow(_882.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _919 = exp2(log2(max(0.0f, (_892 + -0.8359375f)) / (18.851562f - (_892 * 18.6875f))) * 6.277395f) * 10000.0f;
        _920 = exp2(log2(max(0.0f, (_893 + -0.8359375f)) / (18.851562f - (_893 * 18.6875f))) * 6.277395f) * 10000.0f;
        _921 = exp2(log2(max(0.0f, (_894 + -0.8359375f)) / (18.851562f - (_894 * 18.6875f))) * 6.277395f) * 10000.0f;
        _922 = dot(float3(_919, _920, _921), float3(0.2126f, 0.7152f, 0.0722f));
        _923 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _930 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_923 < (uint)170000), _923, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _931 = WaveReadLaneFirst(_930);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _932 = max(_931, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _942 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _878)));
        _952 = (pow(_942.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _953 = (pow(_942.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _954 = (pow(_942.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _979 = exp2(log2(max(0.0f, (_952 + -0.8359375f)) / (18.851562f - (_952 * 18.6875f))) * 6.277395f) * 10000.0f;
        _980 = exp2(log2(max(0.0f, (_953 + -0.8359375f)) / (18.851562f - (_953 * 18.6875f))) * 6.277395f) * 10000.0f;
        _981 = exp2(log2(max(0.0f, (_954 + -0.8359375f)) / (18.851562f - (_954 * 18.6875f))) * 6.277395f) * 10000.0f;
        _982 = dot(float3(_979, _980, _981), float3(0.2126f, 0.7152f, 0.0722f));
        _983 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _990 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_983 < (uint)170000), _983, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _991 = WaveReadLaneFirst(_990);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _992 = max(_991, 0.0f);
        _1000 = _srcTargetSizeAndInv.z;
        _1001 = _srcTargetSizeAndInv.w;
        _1004 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _1014 = (pow(_1004.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1015 = (pow(_1004.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1016 = (pow(_1004.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1041 = exp2(log2(max(0.0f, (_1014 + -0.8359375f)) / (18.851562f - (_1014 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1042 = exp2(log2(max(0.0f, (_1015 + -0.8359375f)) / (18.851562f - (_1015 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1043 = exp2(log2(max(0.0f, (_1016 + -0.8359375f)) / (18.851562f - (_1016 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1044 = dot(float3(_1041, _1042, _1043), float3(0.2126f, 0.7152f, 0.0722f));
        _1045 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1052 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1045 < (uint)170000), _1045, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1053 = WaveReadLaneFirst(_1052);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _1054 = max(_1053, 0.0f);
        _1061 = _1000 * 0.8307693f;
        _1062 = _1001 * 2.7692308f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1067 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_1061 + TEXCOORD.x), (_1062 + TEXCOORD.y)));
        _1077 = (pow(_1067.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1078 = (pow(_1067.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1079 = (pow(_1067.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1104 = exp2(log2(max(0.0f, (_1077 + -0.8359375f)) / (18.851562f - (_1077 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1105 = exp2(log2(max(0.0f, (_1078 + -0.8359375f)) / (18.851562f - (_1078 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1106 = exp2(log2(max(0.0f, (_1079 + -0.8359375f)) / (18.851562f - (_1079 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1107 = dot(float3(_1104, _1105, _1106), float3(0.2126f, 0.7152f, 0.0722f));
        _1108 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1115 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1108 < (uint)170000), _1108, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1116 = WaveReadLaneFirst(_1115);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _1117 = max(_1116, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1128 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _1061), (TEXCOORD.y - _1062)));
        _1138 = (pow(_1128.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1139 = (pow(_1128.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1140 = (pow(_1128.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1165 = exp2(log2(max(0.0f, (_1138 + -0.8359375f)) / (18.851562f - (_1138 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1166 = exp2(log2(max(0.0f, (_1139 + -0.8359375f)) / (18.851562f - (_1139 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1167 = exp2(log2(max(0.0f, (_1140 + -0.8359375f)) / (18.851562f - (_1140 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1168 = dot(float3(_1165, _1166, _1167), float3(0.2126f, 0.7152f, 0.0722f));
        _1169 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1176 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1169 < (uint)170000), _1169, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1177 = WaveReadLaneFirst(_1176);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _1178 = max(_1177, 0.0f);
        _1185 = _1000 * 1.9384615f;
        _1186 = _1001 * 6.4615383f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1191 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_1185 + TEXCOORD.x), (_1186 + TEXCOORD.y)));
        _1201 = (pow(_1191.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1202 = (pow(_1191.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1203 = (pow(_1191.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1228 = exp2(log2(max(0.0f, (_1201 + -0.8359375f)) / (18.851562f - (_1201 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1229 = exp2(log2(max(0.0f, (_1202 + -0.8359375f)) / (18.851562f - (_1202 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1230 = exp2(log2(max(0.0f, (_1203 + -0.8359375f)) / (18.851562f - (_1203 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1231 = dot(float3(_1228, _1229, _1230), float3(0.2126f, 0.7152f, 0.0722f));
        _1232 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1239 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1232 < (uint)170000), _1232, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1240 = WaveReadLaneFirst(_1239);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _1241 = max(_1240, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1252 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _1185), (TEXCOORD.y - _1186)));
        _1262 = (pow(_1252.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1263 = (pow(_1252.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1264 = (pow(_1252.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1289 = exp2(log2(max(0.0f, (_1262 + -0.8359375f)) / (18.851562f - (_1262 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1290 = exp2(log2(max(0.0f, (_1263 + -0.8359375f)) / (18.851562f - (_1263 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1291 = exp2(log2(max(0.0f, (_1264 + -0.8359375f)) / (18.851562f - (_1264 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1292 = dot(float3(_1289, _1290, _1291), float3(0.2126f, 0.7152f, 0.0722f));
        _1293 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1300 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1293 < (uint)170000), _1293, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1301 = WaveReadLaneFirst(_1300);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _1302 = max(_1301, 0.0f);
        _1309 = _982 + _922;
        _1317 = _861 + _801;
        _1325 = _1044 + _740;
        _1370 = sin(_693 * 3.1415927f);
        _1380 = saturate(exp2(log2(_1370 * ((_693 * 3.0f) + 1.0f))));  // [sem: expr_sat]
        _1382 = 0.35f - (saturate(pow(_1370, 5.0f)) * 0.14999999f);
        _3371 = (((((_1382 * _608) * (((((((((_1317 + (_811 * (_798 - _801))) + (_871 * (_858 - _861))) + _1107) + (_1117 * (_1104 - _1107))) + _1168) + (_1178 * (_1165 - _1168))) * 0.31621623f) + (((_1325 + (_750 * (_737 - _740))) + (_1054 * (_1041 - _1044))) * 0.22702703f)) + (((((((_1309 + (_932 * (_919 - _922))) + (_992 * (_979 - _982))) + _1231) + (_1241 * (_1228 - _1231))) + _1292) + (_1302 * (_1289 - _1292))) * 0.07027027f))) - _687) * _1380) + _687);
        _3372 = (((((_1382 * _609) * (((((((((_1317 + (_811 * (_799 - _801))) + (_871 * (_859 - _861))) + _1107) + (_1117 * (_1105 - _1107))) + _1168) + (_1178 * (_1166 - _1168))) * 0.31621623f) + (((_1325 + (_750 * (_738 - _740))) + (_1054 * (_1042 - _1044))) * 0.22702703f)) + (((((((_1309 + (_932 * (_920 - _922))) + (_992 * (_980 - _982))) + _1231) + (_1241 * (_1229 - _1231))) + _1292) + (_1302 * (_1290 - _1292))) * 0.07027027f))) - _688) * _1380) + _688);
        _3373 = (((((_1382 * _610) * (((((((((_1317 + (_811 * (_800 - _801))) + (_871 * (_860 - _861))) + _1107) + (_1117 * (_1106 - _1107))) + _1168) + (_1178 * (_1167 - _1168))) * 0.31621623f) + (((_1325 + (_750 * (_739 - _740))) + (_1054 * (_1043 - _1044))) * 0.22702703f)) + (((((((_1309 + (_932 * (_921 - _922))) + (_992 * (_981 - _982))) + _1231) + (_1241 * (_1230 - _1231))) + _1292) + (_1302 * (_1291 - _1292))) * 0.07027027f))) - _689) * _1380) + _689);
      } else {
        _3371 = _687;
        _3372 = _688;
        _3373 = _689;
      }
    } else {
      _3371 = _687;
      _3372 = _688;
      _3373 = _689;
    }
  } else {
    _1399 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1406 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1399 < (uint)170000), _1399, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._chromaticAberrationStrength;
    _1407 = WaveReadLaneFirst(_1406);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1408 = max(_1407, 0.0f);
    if (!(_1408 <= 0.0f)) {
      _1474 = _bufferSizeAndInvSize.x;
      _1475 = _bufferSizeAndInvSize.y;
      _1476 = _bufferSizeAndInvSize.z;
      _1477 = _bufferSizeAndInvSize.w;
      _1481 = (_1408 * 0.00046296295f) * _1475;
      _1482 = _290 + -1.0f;
      _1487 = (_1474 / max(_1475, 1.0f)) * _289;
      _1491 = sqrt((_1487 * _1487) + (_1482 * _1482));
      _1492 = (_1491 > 0.0001f);
      _1493 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _1500 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1493 < (uint)170000), _1493, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._chromaticAberrationFalloff;
      _1501 = WaveReadLaneFirst(_1500);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _1503 = saturate(saturate(max(abs(_289), abs(_1482))));  // [sem: expr_sat]
      // [sem: expr_sat]
      _1521 = saturate((min((min(_282, (1.0f - _282)) * _1474), (min(_283, (1.0f - _283)) * _1475)) + -0.5f) / (_1481 + 0.5f));
      _1526 = ((_1521 * _1521) * exp2(log2((_1503 * _1503) * (3.0f - (_1503 * 2.0f))) * max(_1501, 0.001f))) * (3.0f - (_1521 * 2.0f));
      if (!(_1526 <= 0.0001f)) {
        _1594 = _1526 * _1481;
        _1596 = (_1594 * _1476) * select(_1492, (_1487 / _1491), 0.0f);
        _1598 = (_1594 * _1477) * select(_1492, (_1482 / _1491), 0.0f);
        _1599 = _1476 * 0.5f;
        _1600 = _1477 * 0.5f;
        _1601 = 1.0f - _1599;
        _1602 = 1.0f - _1600;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1617 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_282 - (_1596 * 2.0f)), _1599), _1601), min(max((_283 - (_1598 * 2.0f)), _1600), _1602)));
        _1627 = (pow(_1617.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1628 = (pow(_1617.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1629 = (pow(_1617.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1654 = exp2(log2(max(0.0f, (_1627 + -0.8359375f)) / (18.851562f - (_1627 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1657 = dot(float3(_1654, (exp2(log2(max(0.0f, (_1628 + -0.8359375f)) / (18.851562f - (_1628 * 18.6875f))) * 6.277395f) * 10000.0f), (exp2(log2(max(0.0f, (_1629 + -0.8359375f)) / (18.851562f - (_1629 * 18.6875f))) * 6.277395f) * 10000.0f)), float3(0.2126f, 0.7152f, 0.0722f));
        _1658 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1665 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1658 < (uint)170000), _1658, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1666 = WaveReadLaneFirst(_1665);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1675 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max(_282, _1599), _1601), min(max(_283, _1600), _1602)));
        _1685 = (pow(_1675.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1686 = (pow(_1675.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1687 = (pow(_1675.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1712 = exp2(log2(max(0.0f, (_1685 + -0.8359375f)) / (18.851562f - (_1685 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1713 = exp2(log2(max(0.0f, (_1686 + -0.8359375f)) / (18.851562f - (_1686 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1714 = exp2(log2(max(0.0f, (_1687 + -0.8359375f)) / (18.851562f - (_1687 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1715 = dot(float3(_1712, _1713, _1714), float3(0.2126f, 0.7152f, 0.0722f));
        _1716 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1723 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1716 < (uint)170000), _1716, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1724 = WaveReadLaneFirst(_1723);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _1725 = max(_1724, 0.0f);
        _1732 = (_1725 * (_1712 - _1715)) + _1715;
        _1733 = (_1725 * (_1713 - _1715)) + _1715;
        _1734 = (_1725 * (_1714 - _1715)) + _1715;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1735 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_282 - _1596), _1599), _1601), min(max((_283 - _1598), _1600), _1602)));
        _1745 = (pow(_1735.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1746 = (pow(_1735.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1747 = (pow(_1735.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1774 = exp2(log2(max(0.0f, (_1747 + -0.8359375f)) / (18.851562f - (_1747 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1775 = dot(float3((exp2(log2(max(0.0f, (_1745 + -0.8359375f)) / (18.851562f - (_1745 * 18.6875f))) * 6.277395f) * 10000.0f), (exp2(log2(max(0.0f, (_1746 + -0.8359375f)) / (18.851562f - (_1746 * 18.6875f))) * 6.277395f) * 10000.0f), _1774), float3(0.2126f, 0.7152f, 0.0722f));
        _1776 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1783 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1776 < (uint)170000), _1776, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1784 = WaveReadLaneFirst(_1783);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _1790 = ((((max(_1666, 0.0f) * (_1654 - _1657)) + _1657) - _1732) * 0.65f) + _1732;
        _1794 = (((_1775 - _1734) + (max(_1784, 0.0f) * (_1774 - _1775))) * 0.65f) + _1734;
        _1801 = min(max(((dot(float3(_1732, _1733, _1734), float3(0.2126f, 0.7152f, 0.0722f)) + 0.0001f) / (dot(float3(_1790, _1733, _1794), float3(0.2126f, 0.7152f, 0.0722f)) + 0.0001f)), 0.75f), 1.25f);
        _1806 = (_1801 * _1790);
        _1807 = (_1801 * _1733);
        _1808 = (_1801 * _1794);
      } else {
        _1529 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_282, _283));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _1539 = (pow(_1529.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1540 = (pow(_1529.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1541 = (pow(_1529.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1566 = exp2(log2(max(0.0f, (_1539 + -0.8359375f)) / (18.851562f - (_1539 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1567 = exp2(log2(max(0.0f, (_1540 + -0.8359375f)) / (18.851562f - (_1540 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1568 = exp2(log2(max(0.0f, (_1541 + -0.8359375f)) / (18.851562f - (_1541 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1569 = dot(float3(_1566, _1567, _1568), float3(0.2126f, 0.7152f, 0.0722f));
        _1570 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1577 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1570 < (uint)170000), _1570, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1578 = WaveReadLaneFirst(_1577);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _1579 = max(_1578, 0.0f);
        _1806 = ((_1579 * (_1566 - _1569)) + _1569);
        _1807 = ((_1579 * (_1567 - _1569)) + _1569);
        _1808 = ((_1579 * (_1568 - _1569)) + _1569);
      }
    } else {
      _1412 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_282, _283));  // [sem: _3__36__0__0__g_sceneColor_sample]
      _1422 = (pow(_1412.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1423 = (pow(_1412.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1424 = (pow(_1412.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1449 = exp2(log2(max(0.0f, (_1422 + -0.8359375f)) / (18.851562f - (_1422 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1450 = exp2(log2(max(0.0f, (_1423 + -0.8359375f)) / (18.851562f - (_1423 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1451 = exp2(log2(max(0.0f, (_1424 + -0.8359375f)) / (18.851562f - (_1424 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1452 = dot(float3(_1449, _1450, _1451), float3(0.2126f, 0.7152f, 0.0722f));
      _1453 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _1460 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1453 < (uint)170000), _1453, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
      _1461 = WaveReadLaneFirst(_1460);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _1462 = max(_1461, 0.0f);
      _1806 = ((_1462 * (_1449 - _1452)) + _1452);
      _1807 = ((_1462 * (_1450 - _1452)) + _1452);
      _1808 = ((_1462 * (_1451 - _1452)) + _1452);
    }
    _1812 = sqrt((_264 * _264) + (_263 * _263));
    if (!or((_262 <= 0.0001f), (_1812 <= 1e-06f))) {
      _1817 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _1824 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1817 < (uint)170000), _1817, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._hazeStrength;
      _1825 = WaveReadLaneFirst(_1824);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _1830 = max(_1825, 0.0f) * _262;
      _1833 = min(((_1830 * 0.04f) + (_1812 * 0.7f)), 0.0028f);
      _1834 = _1833 * (_263 / _1812);
      _1835 = _1833 * (_264 / _1812);
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _1850 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_1834 + _282), 0.001f), 0.999f), min(max((_1835 + _283), 0.001f), 0.999f)));
      _1860 = (pow(_1850.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1861 = (pow(_1850.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1862 = (pow(_1850.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1887 = exp2(log2(max(0.0f, (_1860 + -0.8359375f)) / (18.851562f - (_1860 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1888 = exp2(log2(max(0.0f, (_1861 + -0.8359375f)) / (18.851562f - (_1861 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1889 = exp2(log2(max(0.0f, (_1862 + -0.8359375f)) / (18.851562f - (_1862 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1890 = dot(float3(_1887, _1888, _1889), float3(0.2126f, 0.7152f, 0.0722f));
      _1891 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _1898 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1891 < (uint)170000), _1891, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
      _1899 = WaveReadLaneFirst(_1898);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _1900 = max(_1899, 0.0f);
      _1907 = (_1900 * (_1887 - _1890)) + _1890;
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _1911 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_282 - _1834), 0.001f), 0.999f), min(max((_283 - _1835), 0.001f), 0.999f)));
      _1921 = (pow(_1911.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1922 = (pow(_1911.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1923 = (pow(_1911.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1948 = exp2(log2(max(0.0f, (_1921 + -0.8359375f)) / (18.851562f - (_1921 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1949 = exp2(log2(max(0.0f, (_1922 + -0.8359375f)) / (18.851562f - (_1922 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1950 = exp2(log2(max(0.0f, (_1923 + -0.8359375f)) / (18.851562f - (_1923 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1951 = dot(float3(_1948, _1949, _1950), float3(0.2126f, 0.7152f, 0.0722f));
      _1952 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _1959 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1952 < (uint)170000), _1952, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
      _1960 = WaveReadLaneFirst(_1959);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _1961 = max(_1960, 0.0f);
      _1968 = (_1961 * (_1950 - _1951)) + _1951;
      _1971 = min(max((_1830 * 18.0f), 0.0f), 0.14f);
      _1973 = 1.0f - (_1971 * 2.0f);
      _1986 = (_1973 * _1806) + (((_1951 + _1907) + (_1961 * (_1948 - _1951))) * _1971);
      _1987 = (_1973 * _1807) + (((((_1900 * (_1888 - _1890)) + _1890) + _1951) + (_1961 * (_1949 - _1951))) * _1971);
      _1988 = (_1973 * _1808) + ((((_1900 * (_1889 - _1890)) + _1890) + _1968) * _1971);
      _1989 = _1971 * 0.45f;
      _2000 = (lerp(_1986, _1907, _1989));  // [sem: blended]
      _2001 = (lerp(_1987, _1807, _1989));  // [sem: blended]
      _2002 = (lerp(_1988, _1968, _1989));  // [sem: blended]
    } else {
      _2000 = _1806;  // [sem: blended]
      _2001 = _1807;  // [sem: blended]
      _2002 = _1808;  // [sem: blended]
    }
    if (!(_394 <= 0.0f)) {
      _2006 = _seaBaseline;
      _2009 = (_2006 - _330) / max(_394, 0.05f);
      _2015 = ((_2009 * _393) + _329);
      _2016 = ((_2009 * _395) + _331);
    } else {
      _2015 = _329;
      _2016 = _331;
    }
    _2017 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2024 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2017 < (uint)170000), _2017, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSpeed;
    _2025 = WaveReadLaneFirst(_2024);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2026 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2033 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2026 < (uint)170000), _2026, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsWorldScale;
    _2034 = WaveReadLaneFirst(_2033);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2035 = max(_2034, 0.001f);
    _2036 = 1.0f / _2035;
    _2038 = _time.x;
    _2039 = _2038 * _2025;
    _2042 = _2036 * _2016;
    _2043 = (_2036 * _2015) + (_2039 * 0.75f);
    _2044 = -1.0f / _2035;
    _2046 = _2044 * _2016;
    _2047 = _2039 + (_2044 * _2015);
    _2048 = ddx_coarse(_2043);
    _2049 = ddx_coarse(_2042);
    _2050 = ddy_coarse(_2043);
    _2051 = ddy_coarse(_2042);
    _2052 = ddx_coarse(_2047);
    _2053 = ddx_coarse(_2046);
    _2054 = ddy_coarse(_2047);
    _2055 = ddy_coarse(_2046);
    _2056 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2063 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2056 < (uint)170000), _2056, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit;
    _2064 = WaveReadLaneFirst(_2063);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2065 = _2064 + _2043;
    _2067 = _2042 - _2064;
    _2069 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2076 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2069 < (uint)170000), _2069, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2077 = WaveReadLaneFirst(_2076);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2086 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2093 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2086 < (uint)170000), _2086, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2094 = WaveReadLaneFirst(_2093);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2103 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2110 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2103 < (uint)170000), _2103, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2111 = WaveReadLaneFirst(_2110);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2120 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2127 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2120 < (uint)170000), _2120, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit;
    _2128 = WaveReadLaneFirst(_2127);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2129 = _2128 + _2047;
    _2131 = _2046 - _2128;
    _2133 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2140 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2133 < (uint)170000), _2133, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2141 = WaveReadLaneFirst(_2140);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2150 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2157 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2150 < (uint)170000), _2150, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2158 = WaveReadLaneFirst(_2157);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2167 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2174 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2167 < (uint)170000), _2167, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2175 = WaveReadLaneFirst(_2174);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2187 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2194 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2187 < (uint)170000), _2187, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSmallWorldScale;
    _2195 = WaveReadLaneFirst(_2194);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2196 = max(_2195, 0.001f);
    _2197 = 1.0f / _2196;
    _2199 = _time.x;
    _2200 = _2199 * _2025;
    _2205 = ((_2200 * 1.15f) + 0.37f) + (_2197 * _2015);
    _2206 = (_2197 * _2016) + 0.61f;
    _2207 = -1.0f / _2196;
    _2212 = ((_2200 * 1.35f) + -0.61f) + (_2207 * _2015);
    _2213 = (_2207 * _2016) + -0.37f;
    _2214 = ddx_coarse(_2205);
    _2215 = ddx_coarse(_2206);
    _2216 = ddy_coarse(_2205);
    _2217 = ddy_coarse(_2206);
    _2218 = ddx_coarse(_2212);
    _2219 = ddx_coarse(_2213);
    _2220 = ddy_coarse(_2212);
    _2221 = ddy_coarse(_2213);
    _2222 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2229 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2222 < (uint)170000), _2222, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit;
    _2230 = WaveReadLaneFirst(_2229);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2231 = _2230 + _2205;
    _2233 = _2206 - _2230;
    _2235 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2242 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2235 < (uint)170000), _2235, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2243 = WaveReadLaneFirst(_2242);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2252 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2259 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2252 < (uint)170000), _2252, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2260 = WaveReadLaneFirst(_2259);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2269 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2276 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2269 < (uint)170000), _2269, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2277 = WaveReadLaneFirst(_2276);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2286 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2293 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2286 < (uint)170000), _2286, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit;
    _2294 = WaveReadLaneFirst(_2293);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2295 = _2294 + _2212;
    _2297 = _2213 - _2294;
    _2299 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2306 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2299 < (uint)170000), _2299, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2307 = WaveReadLaneFirst(_2306);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2316 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2323 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2316 < (uint)170000), _2316, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2324 = WaveReadLaneFirst(_2323);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2333 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2340 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2333 < (uint)170000), _2333, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2341 = WaveReadLaneFirst(_2340);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2353 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2360 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2353 < (uint)170000), _2353, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSmallStrength;
    _2361 = WaveReadLaneFirst(_2360);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2368 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2375 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2368 < (uint)170000), _2368, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTint;
    _2376 = WaveReadLaneFirst(_2375);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2379 = (float)((uint)((uint)(((uint)((uint)(_2376)) >> 16) & 255)));
    _2382 = (float)((uint)((uint)(((uint)((uint)(_2376)) >> 8) & 255)));
    _2384 = (float)((uint)((uint)(_2376 & 255)));
    _2412 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2419 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2412 < (uint)170000), _2412, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsStrength;
    _2420 = WaveReadLaneFirst(_2419);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2422 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2429 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2422 < (uint)170000), _2422, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsLuminanceMaskStrength;
    _2430 = WaveReadLaneFirst(_2429);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2435 = (min(max(_2430, 0.0f), 1.0f) * (dot(float3(_2000, _2001, _2002), float3(0.2126f, 0.7152f, 0.0722f)) + -1.0f)) + 1.0f;
    _2436 = _330 + 0.1f;
    _2438 = _viewPos.x;
    _2439 = _viewPos.y;
    _2440 = _viewPos.z;
    _2441 = _329 - _2438;
    _2443 = _331 - _2440;
    _2445 = _waterDepthFieldSize.x;
    _2447 = (_2445 + -1.0f) * 0.5f;
    _2449 = _waterDepthMinMax.z;
    _2450 = abs(_2441);
    _2452 = abs(_2443);
    if (and(and(((_2450 - _2447) < 0.0f), (((1.0f - _2449) + abs(_2436 - _2439)) < 0.0f)), ((_2452 - _2447) < 0.0f))) {
      _2463 = _waterDepthFieldSize.z;
      _2464 = _waterDepthFieldSize.w;
      _2466 = _2464 * _2443;
      _2467 = (_2463 * _2441) + 0.5f;
      _2468 = _2466 + 0.5f;
      if (!or((_2468 >= 1.0f), or((_2468 <= 0.0f), or((_2467 <= 0.0f), (_2467 >= 1.0f))))) {
        _2477 = 0.5f - _2466;
        // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
        _2480 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2467, _2477), 0.0f);
        _2483 = _waterDepthDetailFieldSize.x;
        _2484 = _waterDepthDetailFieldSize.y;
        _2490 = _waterDepthMinMax.y;
        _2491 = _waterDepthMinMax.x;
        _2492 = _2490 - _2491;
        _2494 = (_2439 + _2449) - _2491;
        if (and((_2450 < (_2483 * 0.5f)), (_2452 < (_2484 * 0.5f)))) {
          _2496 = _waterDepthDetailFieldSize.z;
          _2497 = _waterDepthDetailFieldSize.w;
          _2510 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_2496 * _2441) + 0.5f), (0.5f - (_2497 * _2443))), 0.0f)).x);
        } else {
          _2510 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2467, _2477), 0.0f)).x);
        }
        _2516 = select((_2510 < 1.0f), (_2494 - (_2510 * _2492)), -10000.0f);
        _2518 = select((_2480.x < 1.0f), (_2494 - (_2492 * _2480.x)), -10000.0f);
        _2520 = _isAirPocketRendered;
        if (!(_2520 == 0)) {
          _2524 = _airPocketDepthFieldSize.z;
          _2525 = _airPocketDepthFieldSize.w;
          _2528 = (_2524 * _2441) + 0.5f;
          _2529 = 0.5f - (_2525 * _2443);
          // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
          _2532 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_2528, _2529), 0.0f);
          // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
          _2535 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_2528, _2529), 0.0f);
          _2538 = _airPocketDepthMinMax.z;
          _2539 = _airPocketDepthMinMax.y;
          _2540 = _airPocketDepthMinMax.x;
          _2541 = _2539 - _2540;
          _2544 = (_2538 + _2439) - _2540;
          _2553 = select((_2532.x < 1.0f), (_2544 - (_2541 * _2532.x)), -10000.0f);
          _2554 = select((_2535.x < 1.0f), (_2544 - (_2541 * _2535.x)), -10000.0f);
        } else {
          _2553 = -10000.0f;
          _2554 = -10000.0f;
        }
        if (and(and((_2436 >= _2518), (_2436 < _2516)), or((_2436 > _2553), (_2436 < _2554)))) {
          _2567 = select((_2554 < _2518), 0.0f, 1.0f) * select((_2516 < _2553), 0.0f, 1.0f);
          _2580 = (_2567 * ((_2554 - _2516) + (select((_2436 < _2553), 0.0f, 1.0f) * (_2516 - _2554)))) + _2516;
          _2585 = (((select((_2516 < _2554), 0.0f, 1.0f) * select((_2553 < _2516), 0.0f, 1.0f)) * (1.0f - _2567)) * (_2554 - _2580)) + _2580;
          _2592 = true;
          _2593 = select((abs(_2585 - _2516) < 0.0001f), 0.5f, 16.0f);
          _2594 = (_2436 - _2585);
        } else {
          _2592 = false;
          _2593 = 16.0f;
          _2594 = 0.0f;
        }
      } else {
        _2592 = false;
        _2593 = 16.0f;
        _2594 = 0.0f;
      }
    } else {
      _2592 = false;
      _2593 = 16.0f;
      _2594 = 0.0f;
    }
    _2595 = abs(_2594);
    if (_2592) {
      _2600 = saturate(_2595 * 2.0f);  // [sem: expr_sat]
    } else {
      _2600 = 0.0f;  // [sem: expr_sat]
    }
    _2609 = _seaBaseline;
    _2614 = saturate((abs((_2436 - _2594) - _2609) + -0.5f) * 2.0f);  // [sem: expr_sat]
    _2622 = ((_2600 * _404) * exp2(log2(1.0f - saturate(_2595 * 0.02f)) * _2593)) * (1.0f - ((_2614 * _2614) * (3.0f - (_2614 * 2.0f))));
    _2624 = _nearFarProj.x;
    _2629 = saturate((max((_2624 / _292), 0.0f) + -40.0f) * 0.025f);  // [sem: expr_sat]
    _2634 = 1.0f - ((_2629 * _2629) * (3.0f - (_2629 * 2.0f)));
    _2640 = _2420 * ((_402 * _402) * 10.0f);
    _2657 = ((_2000 * _608) + _611) + (((((_2640 * ((_2361 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2243 < (uint)65000), _2243, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2231, (_2230 + _2206)), float2(_2214, _2215), float2(_2216, _2217), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2307 < (uint)65000), _2307, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2295, (_2294 + _2213)), float2(_2218, _2219), float2(_2220, _2221), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2077 < (uint)65000), _2077, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2065, (_2064 + _2042)), float2(_2048, _2049), float2(_2050, _2051), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2141 < (uint)65000), _2141, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2129, (_2128 + _2046)), float2(_2052, _2053), float2(_2054, _2055), int2(0, 0)))).x)))) * select(((_2379 * 0.003921569f) < 0.04045f), (_2379 * 0.000303527f), exp2(log2((_2379 * 0.003717127f) + 0.052132703f) * 2.4f))) * _2435) * _2622) * _2634);
    _2659 = ((_2001 * _609) + _612) + (((((_2640 * ((_2361 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2260 < (uint)65000), _2260, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2231, _2233), float2(_2214, _2215), float2(_2216, _2217), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2324 < (uint)65000), _2324, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2295, _2297), float2(_2218, _2219), float2(_2220, _2221), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2094 < (uint)65000), _2094, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2065, _2067), float2(_2048, _2049), float2(_2050, _2051), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2158 < (uint)65000), _2158, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2129, _2131), float2(_2052, _2053), float2(_2054, _2055), int2(0, 0)))).x)))) * select(((_2382 * 0.003921569f) < 0.04045f), (_2382 * 0.000303527f), exp2(log2((_2382 * 0.003717127f) + 0.052132703f) * 2.4f))) * _2435) * _2622) * _2634);
    _2661 = ((_2002 * _610) + _613) + (((((_2640 * ((_2361 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2277 < (uint)65000), _2277, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_2205 - _2230), _2233), float2(_2214, _2215), float2(_2216, _2217), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2341 < (uint)65000), _2341, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_2212 - _2294), _2297), float2(_2218, _2219), float2(_2220, _2221), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2111 < (uint)65000), _2111, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_2043 - _2064), _2067), float2(_2048, _2049), float2(_2050, _2051), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2175 < (uint)65000), _2175, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_2047 - _2128), _2131), float2(_2052, _2053), float2(_2054, _2055), int2(0, 0)))).x)))) * select(((_2384 * 0.003921569f) < 0.04045f), (_2384 * 0.000303527f), exp2(log2((_2384 * 0.003717127f) + 0.052132703f) * 2.4f))) * _2435) * _2622) * _2634);
    if (_593) {
      _2665 = 1.0f - saturate(_594 * -25.0f);
      if (_2665 > 0.0f) {
        _2669 = _srcTargetSizeAndInv.w;
        _2672 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _2682 = (pow(_2672.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2683 = (pow(_2672.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2684 = (pow(_2672.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2709 = exp2(log2(max(0.0f, (_2682 + -0.8359375f)) / (18.851562f - (_2682 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2710 = exp2(log2(max(0.0f, (_2683 + -0.8359375f)) / (18.851562f - (_2683 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2711 = exp2(log2(max(0.0f, (_2684 + -0.8359375f)) / (18.851562f - (_2684 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2712 = dot(float3(_2709, _2710, _2711), float3(0.2126f, 0.7152f, 0.0722f));
        _2713 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2720 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2713 < (uint)170000), _2713, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2721 = WaveReadLaneFirst(_2720);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2722 = max(_2721, 0.0f);
        _2729 = _2669 * 1.3846154f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2733 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_2729 + TEXCOORD.y)));
        _2743 = (pow(_2733.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2744 = (pow(_2733.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2745 = (pow(_2733.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2770 = exp2(log2(max(0.0f, (_2743 + -0.8359375f)) / (18.851562f - (_2743 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2771 = exp2(log2(max(0.0f, (_2744 + -0.8359375f)) / (18.851562f - (_2744 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2772 = exp2(log2(max(0.0f, (_2745 + -0.8359375f)) / (18.851562f - (_2745 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2773 = dot(float3(_2770, _2771, _2772), float3(0.2126f, 0.7152f, 0.0722f));
        _2774 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2781 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2774 < (uint)170000), _2774, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2782 = WaveReadLaneFirst(_2781);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2783 = max(_2782, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2793 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _2729)));
        _2803 = (pow(_2793.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2804 = (pow(_2793.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2805 = (pow(_2793.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2830 = exp2(log2(max(0.0f, (_2803 + -0.8359375f)) / (18.851562f - (_2803 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2831 = exp2(log2(max(0.0f, (_2804 + -0.8359375f)) / (18.851562f - (_2804 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2832 = exp2(log2(max(0.0f, (_2805 + -0.8359375f)) / (18.851562f - (_2805 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2833 = dot(float3(_2830, _2831, _2832), float3(0.2126f, 0.7152f, 0.0722f));
        _2834 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2841 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2834 < (uint)170000), _2834, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2842 = WaveReadLaneFirst(_2841);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2843 = max(_2842, 0.0f);
        _2850 = _2669 * 3.2307692f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2854 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_2850 + TEXCOORD.y)));
        _2864 = (pow(_2854.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2865 = (pow(_2854.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2866 = (pow(_2854.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2891 = exp2(log2(max(0.0f, (_2864 + -0.8359375f)) / (18.851562f - (_2864 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2892 = exp2(log2(max(0.0f, (_2865 + -0.8359375f)) / (18.851562f - (_2865 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2893 = exp2(log2(max(0.0f, (_2866 + -0.8359375f)) / (18.851562f - (_2866 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2894 = dot(float3(_2891, _2892, _2893), float3(0.2126f, 0.7152f, 0.0722f));
        _2895 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2902 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2895 < (uint)170000), _2895, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2903 = WaveReadLaneFirst(_2902);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2904 = max(_2903, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2914 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _2850)));
        _2924 = (pow(_2914.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2925 = (pow(_2914.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2926 = (pow(_2914.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2951 = exp2(log2(max(0.0f, (_2924 + -0.8359375f)) / (18.851562f - (_2924 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2952 = exp2(log2(max(0.0f, (_2925 + -0.8359375f)) / (18.851562f - (_2925 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2953 = exp2(log2(max(0.0f, (_2926 + -0.8359375f)) / (18.851562f - (_2926 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2954 = dot(float3(_2951, _2952, _2953), float3(0.2126f, 0.7152f, 0.0722f));
        _2955 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2962 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2955 < (uint)170000), _2955, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2963 = WaveReadLaneFirst(_2962);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2964 = max(_2963, 0.0f);
        _2972 = _srcTargetSizeAndInv.z;
        _2973 = _srcTargetSizeAndInv.w;
        _2976 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _2986 = (pow(_2976.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2987 = (pow(_2976.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2988 = (pow(_2976.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3013 = exp2(log2(max(0.0f, (_2986 + -0.8359375f)) / (18.851562f - (_2986 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3014 = exp2(log2(max(0.0f, (_2987 + -0.8359375f)) / (18.851562f - (_2987 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3015 = exp2(log2(max(0.0f, (_2988 + -0.8359375f)) / (18.851562f - (_2988 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3016 = dot(float3(_3013, _3014, _3015), float3(0.2126f, 0.7152f, 0.0722f));
        _3017 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _3024 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_3017 < (uint)170000), _3017, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _3025 = WaveReadLaneFirst(_3024);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _3026 = max(_3025, 0.0f);
        _3033 = _2972 * 0.8307693f;
        _3034 = _2973 * 2.7692308f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _3039 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_3033 + TEXCOORD.x), (_3034 + TEXCOORD.y)));
        _3049 = (pow(_3039.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3050 = (pow(_3039.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3051 = (pow(_3039.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3076 = exp2(log2(max(0.0f, (_3049 + -0.8359375f)) / (18.851562f - (_3049 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3077 = exp2(log2(max(0.0f, (_3050 + -0.8359375f)) / (18.851562f - (_3050 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3078 = exp2(log2(max(0.0f, (_3051 + -0.8359375f)) / (18.851562f - (_3051 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3079 = dot(float3(_3076, _3077, _3078), float3(0.2126f, 0.7152f, 0.0722f));
        _3080 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _3087 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_3080 < (uint)170000), _3080, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _3088 = WaveReadLaneFirst(_3087);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _3089 = max(_3088, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _3100 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _3033), (TEXCOORD.y - _3034)));
        _3110 = (pow(_3100.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3111 = (pow(_3100.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3112 = (pow(_3100.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3137 = exp2(log2(max(0.0f, (_3110 + -0.8359375f)) / (18.851562f - (_3110 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3138 = exp2(log2(max(0.0f, (_3111 + -0.8359375f)) / (18.851562f - (_3111 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3139 = exp2(log2(max(0.0f, (_3112 + -0.8359375f)) / (18.851562f - (_3112 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3140 = dot(float3(_3137, _3138, _3139), float3(0.2126f, 0.7152f, 0.0722f));
        _3141 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _3148 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_3141 < (uint)170000), _3141, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _3149 = WaveReadLaneFirst(_3148);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _3150 = max(_3149, 0.0f);
        _3157 = _2972 * 1.9384615f;
        _3158 = _2973 * 6.4615383f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _3163 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_3157 + TEXCOORD.x), (_3158 + TEXCOORD.y)));
        _3173 = (pow(_3163.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3174 = (pow(_3163.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3175 = (pow(_3163.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3200 = exp2(log2(max(0.0f, (_3173 + -0.8359375f)) / (18.851562f - (_3173 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3201 = exp2(log2(max(0.0f, (_3174 + -0.8359375f)) / (18.851562f - (_3174 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3202 = exp2(log2(max(0.0f, (_3175 + -0.8359375f)) / (18.851562f - (_3175 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3203 = dot(float3(_3200, _3201, _3202), float3(0.2126f, 0.7152f, 0.0722f));
        _3204 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _3211 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_3204 < (uint)170000), _3204, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _3212 = WaveReadLaneFirst(_3211);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _3213 = max(_3212, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _3224 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _3157), (TEXCOORD.y - _3158)));
        _3234 = (pow(_3224.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3235 = (pow(_3224.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3236 = (pow(_3224.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3261 = exp2(log2(max(0.0f, (_3234 + -0.8359375f)) / (18.851562f - (_3234 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3262 = exp2(log2(max(0.0f, (_3235 + -0.8359375f)) / (18.851562f - (_3235 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3263 = exp2(log2(max(0.0f, (_3236 + -0.8359375f)) / (18.851562f - (_3236 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3264 = dot(float3(_3261, _3262, _3263), float3(0.2126f, 0.7152f, 0.0722f));
        _3265 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _3272 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_3265 < (uint)170000), _3265, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _3273 = WaveReadLaneFirst(_3272);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _3274 = max(_3273, 0.0f);
        _3281 = _2954 + _2894;
        _3289 = _2833 + _2773;
        _3297 = _3016 + _2712;
        _3342 = sin(_2665 * 3.1415927f);
        _3352 = saturate(exp2(log2(_3342 * ((_2665 * 3.0f) + 1.0f))));  // [sem: expr_sat]
        _3354 = 0.35f - (saturate(pow(_3342, 5.0f)) * 0.14999999f);
        _3371 = (((((_3354 * _608) * (((((((((_3289 + (_2783 * (_2770 - _2773))) + (_2843 * (_2830 - _2833))) + _3079) + (_3089 * (_3076 - _3079))) + _3140) + (_3150 * (_3137 - _3140))) * 0.31621623f) + (((_3297 + (_2722 * (_2709 - _2712))) + (_3026 * (_3013 - _3016))) * 0.22702703f)) + (((((((_3281 + (_2904 * (_2891 - _2894))) + (_2964 * (_2951 - _2954))) + _3203) + (_3213 * (_3200 - _3203))) + _3264) + (_3274 * (_3261 - _3264))) * 0.07027027f))) - _2657) * _3352) + _2657);
        _3372 = (((((_3354 * _609) * (((((((((_3289 + (_2783 * (_2771 - _2773))) + (_2843 * (_2831 - _2833))) + _3079) + (_3089 * (_3077 - _3079))) + _3140) + (_3150 * (_3138 - _3140))) * 0.31621623f) + (((_3297 + (_2722 * (_2710 - _2712))) + (_3026 * (_3014 - _3016))) * 0.22702703f)) + (((((((_3281 + (_2904 * (_2892 - _2894))) + (_2964 * (_2952 - _2954))) + _3203) + (_3213 * (_3201 - _3203))) + _3264) + (_3274 * (_3262 - _3264))) * 0.07027027f))) - _2659) * _3352) + _2659);
        _3373 = (((((_3354 * _610) * (((((((((_3289 + (_2783 * (_2772 - _2773))) + (_2843 * (_2832 - _2833))) + _3079) + (_3089 * (_3078 - _3079))) + _3140) + (_3150 * (_3139 - _3140))) * 0.31621623f) + (((_3297 + (_2722 * (_2711 - _2712))) + (_3026 * (_3015 - _3016))) * 0.22702703f)) + (((((((_3281 + (_2904 * (_2893 - _2894))) + (_2964 * (_2953 - _2954))) + _3203) + (_3213 * (_3202 - _3203))) + _3264) + (_3274 * (_3263 - _3264))) * 0.07027027f))) - _2661) * _3352) + _2661);
      } else {
        _3371 = _2657;
        _3372 = _2659;
        _3373 = _2661;
      }
    } else {
      _3371 = _2657;
      _3372 = _2659;
      _3373 = _2661;
    }
  }
  _3374 = (uint)(SV_Position.y);
  _3376 = _etcParams.y;
  if (_3376 == 1.0f) {
    _3387 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _3374, 0)))).x) & 127)))) + 0.5f);
  } else {
    _3387 = 1.0f;
  }
  _3389 = _localToneMappingParams.w;
  _3390 = (_3389 > 0.0f);
  if (_3390) {
    _3393 = _exposure0.x;
    _3395 = _userImageAdjust.z;
    _3396 = _3395 * _3393;
    _3419 = _slopeParams.x;
    _3420 = _slopeParams.y;
    _3421 = _slopeParams.z;
    _3423 = _offsetParams.x;
    _3424 = _offsetParams.y;
    _3425 = _offsetParams.z;
    _3427 = _powerParams.x;
    _3428 = _powerParams.y;
    _3429 = _powerParams.z;
    _3445 = exp2(log2(max(0.0f, (((_3396 * max(0.0f, (((_3371 * 1.70505f) - (_3372 * 0.62179f)) - (_3373 * 0.08326f)))) * _3419) + _3423))) * _3427);
    _3446 = exp2(log2(max(0.0f, (((max(0.0f, (((_3372 * 1.1408f) - (_3371 * 0.13026f)) - (_3373 * 0.01055f))) * _3396) * _3420) + _3424))) * _3428);
    _3447 = exp2(log2(max(0.0f, (((max(0.0f, (((_3371 * -0.024f) - (_3372 * 0.12897f)) + (_3373 * 1.15297f))) * _3396) * _3421) + _3425))) * _3429);
    _3448 = _powerParams.w;
    _3449 = dot(float3(_3445, _3446, _3447), float3(0.212671f, 0.71516f, 0.072169f));
    _3456 = ((_3445 - _3449) * _3448) + _3449;
    _3457 = ((_3446 - _3449) * _3448) + _3449;
    _3458 = ((_3447 - _3449) * _3448) + _3449;
    _3477 = min(max(log2(mad(_3458, 0.079223745f, mad(_3457, 0.0784336f, (_3456 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _3478 = min(max(log2(mad(_3458, 0.07916613f, mad(_3457, 0.87846863f, (_3456 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _3479 = min(max(log2(mad(_3458, 0.879143f, mad(_3457, 0.0784336f, (_3456 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _3480 = _3477 * 0.060606062f;
    _3481 = _3478 * 0.060606062f;
    _3482 = _3479 * 0.060606062f;
    _3483 = _3480 * _3480;
    _3484 = _3481 * _3481;
    _3485 = _3482 * _3482;
    _3531 = min(0.0f, (-0.0f - (((_3477 * 0.0072181816f) + ((_3483 * 0.4298f) + (((_3483 * _3483) * ((31.96f - (_3477 * 2.4327273f)) + (_3483 * 15.5f))) - ((_3477 * 0.41624245f) * _3483)))) + -0.00232f)));
    _3532 = min(0.0f, (-0.0f - (((_3478 * 0.0072181816f) + ((_3484 * 0.4298f) + (((_3484 * _3484) * ((31.96f - (_3478 * 2.4327273f)) + (_3484 * 15.5f))) - ((_3478 * 0.41624245f) * _3484)))) + -0.00232f)));
    _3533 = min(0.0f, (-0.0f - (((_3479 * 0.0072181816f) + ((_3485 * 0.4298f) + (((_3485 * _3485) * ((31.96f - (_3479 * 2.4327273f)) + (_3485 * 15.5f))) - ((_3479 * 0.41624245f) * _3485)))) + -0.00232f)));
    _3534 = -0.0f - _3531;
    _3535 = -0.0f - _3532;
    _3536 = -0.0f - _3533;
    _3537 = dot(float3(_3534, _3535, _3536), float3(0.2126f, 0.7152f, 0.0722f));
    _3539 = _exposure2.x;
    _3541 = _nightToneParm;
    if (_3541 == 1) {
      _3545 = _time.w;
      _3554 = exp2(exp2(log2(abs((_3545 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _3555 = -0.79999995f / _3554;
      _3556 = -1.2f / _3554;
      _3557 = 0.20000005f / _3554;
      _3563 = saturate((_3539 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _3566 = saturate((_3539 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _3573 = (_3555 + 1.4f) + (_3566 * (-0.39999998f - _3555));
      _3574 = (_3556 + 1.6f) + (_3566 * (-0.6f - _3556));
      _3575 = (_3557 + 0.9f) + (_3566 * (0.5f - _3557));
      _3592 = (lerp(_3574, 1.2f, _3563));  // [sem: blended]
      _3593 = (lerp(_3573, 1.0f, _3563));  // [sem: blended]
      _3594 = (lerp(_3575, 1.4f, _3563));  // [sem: blended]
    } else {
      _3592 = ((saturate((_3539 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _3593 = 1.0f;  // [sem: blended]
      _3594 = 1.4f;  // [sem: blended]
    }
    _3604 = 1.0f - _3592;
    _3629 = ((exp2(log2(((saturate((_3531 * _3531) * _3534) * _3604) + _3592) * _3534) * _3593) - _3537) * _3594) + _3537;
    _3630 = ((exp2(log2(((saturate((_3532 * _3532) * _3535) * _3604) + _3592) * _3535) * _3593) - _3537) * _3594) + _3537;
    _3631 = ((exp2(log2(((saturate((_3533 * _3533) * _3536) * _3604) + _3592) * _3536) * _3593) - _3537) * _3594) + _3537;
    _3650 = saturate(exp2(log2(mad(_3631, -0.09902974f, mad(_3630, -0.09802088f, (_3629 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _3651 = saturate(exp2(log2(mad(_3631, -0.098961174f, mad(_3630, 1.1519032f, (_3629 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _3652 = saturate(exp2(log2(mad(_3631, 1.1510737f, mad(_3630, -0.09804345f, (_3629 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _3653 = _etcParams.z;
    if (_3653 == 0.0f) {
      _3656 = _etcParams.w;
      _3658 = 1.0f - abs(_3656);
      _3662 = saturate(_3656);  // [sem: _3656_sat]
      _3663 = (_3658 * _3650) + _3662;
      _3664 = (_3658 * _3651) + _3662;
      _3665 = (_3658 * _3652) + _3662;
      _3667 = _colorGradingParams.w;
      if (_3667 > 0.0f) {
        _3670 = saturate(_3667);  // [sem: _3667_sat]
        _3687 = (((max(0.0f, (1.0f - _3663)) - _3663) * _3670) + _3663);
        _3688 = (((max(0.0f, (1.0f - _3664)) - _3664) * _3670) + _3664);
        _3689 = (((max(0.0f, (1.0f - _3665)) - _3665) * _3670) + _3665);
      } else {
        _3687 = _3663;
        _3688 = _3664;
        _3689 = _3665;
      }
      _3690 = _userImageAdjust.x;
      _3691 = _userImageAdjust.y;
      _3695 = _3691 + 1.0f;
      _3699 = _3690 + 0.5f;
      _3700 = ((_3687 + -0.5f) * _3695) + _3699;
      _3701 = ((_3688 + -0.5f) * _3695) + _3699;
      _3702 = ((_3689 + -0.5f) * _3695) + _3699;
      _3704 = _colorBlind0.x;
      _3705 = _colorBlind0.y;
      _3706 = _colorBlind0.z;
      _3708 = _colorBlind1.x;
      _3709 = _colorBlind1.y;
      _3710 = _colorBlind1.z;
      _3712 = _colorBlind2.x;
      _3713 = _colorBlind2.y;
      _3714 = _colorBlind2.z;
      _3727 = _userImageAdjust.w;
      _3732 = 2.2f / ((min(max(_3727, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _3743 = exp2(log2(saturate(mad(_3706, _3702, mad(_3705, _3701, (_3704 * _3700))))) * _3732);
      _3744 = exp2(log2(saturate(mad(_3710, _3702, mad(_3709, _3701, (_3708 * _3700))))) * _3732);
      _3745 = exp2(log2(saturate(mad(_3714, _3702, mad(_3713, _3701, (_3712 * _3700))))) * _3732);
    } else {
      _3743 = _3650;
      _3744 = _3651;
      _3745 = _3652;
    }
  } else {
    _3743 = _3371;
    _3744 = _3372;
    _3745 = _3373;
  }
  if (_3376 > 1.0f) {
    _3754 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _3755 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _3759 = saturate(1.0f - (dot(float2(_3754, _3755), float2(_3754, _3755)) * saturate(_3376 + -1.0f)));  // [sem: expr_sat]
    _3764 = (_3759 * _3743);
    _3765 = (_3759 * _3744);
    _3766 = (_3759 * _3745);
  } else {
    _3764 = _3743;
    _3765 = _3744;
    _3766 = _3745;
  }
  _3767 = _etcParams.z;
  if (and(_3390, (_3767 > 0.0f))) {
    _3796 = select((_3764 <= 0.0031308f), (_3764 * 12.92f), (((pow(_3764, 0.41666666f)) * 1.055f) + -0.055f));
    _3797 = select((_3765 <= 0.0031308f), (_3765 * 12.92f), (((pow(_3765, 0.41666666f)) * 1.055f) + -0.055f));
    _3798 = select((_3766 <= 0.0031308f), (_3766 * 12.92f), (((pow(_3766, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _3796 = _3764;
    _3797 = _3765;
    _3798 = _3766;
  }
  if (!(!(_3376 >= 1.0f))) {
    _3802 = _viewDir.w;
    _3803 = (float)((uint)((uint)(_3374)));
    if (!(_3803 < _3802)) {
      _3807 = _screenSizeAndInvSize.y;
      if (!(_3803 >= (_3807 - _3802))) {
        _3812 = _3796;
        _3813 = _3797;
        _3814 = _3798;
      } else {
        _3812 = 0.0f;
        _3813 = 0.0f;
        _3814 = 0.0f;
      }
    } else {
      _3812 = 0.0f;
      _3813 = 0.0f;
      _3814 = 0.0f;
    }
  } else {
    _3812 = _3796;
    _3813 = _3797;
    _3814 = _3798;
  }
  _3824 = exp2(log2(_3812 * 0.0001f) * 0.15930176f);
  _3825 = exp2(log2(_3813 * 0.0001f) * 0.15930176f);
  _3826 = exp2(log2(_3814 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_3824 * 18.6875f) + 1.0f)) * ((_3824 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_3825 * 18.6875f) + 1.0f)) * ((_3825 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_3826 * 18.6875f) + 1.0f)) * ((_3826 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _3387;
  return SV_Target;
}
