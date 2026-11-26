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


Texture2D<float> __3__36__0__0__g_waterDepthTop : register(t96, space36);

Texture2D<float> __3__36__0__0__g_waterDepthTopDetail : register(t39, space36);

Texture2D<float> __3__36__0__0__g_waterDepthBottom : register(t52, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthTop : register(t97, space36);

Texture2D<float> __3__36__0__0__g_airPocketDepthBottom : register(t60, space36);

Texture2D<float> __3__36__0__0__g_waterReadbackHeight : register(t104, space36);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t79, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t17, space36);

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

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticBilinearBlackBorder : register(s4, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

SamplerState __0__4__0__0__g_staticPointBlackBorder : register(s11, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _36;
  int _38;
  float _623;
  float _666;
  float _667;
  bool _701;
  float _702;
  float _712;
  float _743;
  float _744;
  float _745;
  float _838;
  float _850;
  float _851;
  float _852;
  float _2411;
  float _2412;
  float _2413;
  float _2461;
  float _2462;
  float _2463;
  float _2464;
  int _2465;
  float _2550;
  float _2551;
  float _2552;
  float _2553;
  float _2567;
  float _2772;
  float _2773;
  float _2774;
  float _2867;
  float _2868;
  float _2869;
  float _2923;
  float _2924;
  float _2925;
  float _2944;
  float _2945;
  float _2946;
  float _2976;
  float _2977;
  float _2978;
  float _2992;
  float _2993;
  float _2994;
  float _42;
  float _43;
  float _61;
  float _63;
  float _64;
  float _66;
  float _67;
  float _68;
  float _69;
  float _71;
  float _72;
  float _73;
  float _74;
  float _76;
  float _77;
  float _78;
  float _79;
  float _81;
  float _82;
  float _83;
  float _84;
  float _100;
  float _102;
  float _105;
  float _106;
  float _107;
  float _108;
  float _109;
  float _110;
  float _112;
  float _113;
  float _114;
  float _116;
  float _117;
  float _118;
  float _120;
  float _121;
  float _122;
  float _124;
  float _125;
  float _126;
  float _138;
  int _152;
  float _159;
  float _160;
  float4 _171;
  float _181;
  float _182;
  float _183;
  float _208;
  float _209;
  float _210;
  int _211;
  float _218;
  float _219;
  float _220;
  float _222;
  float _223;
  float _228;
  int _235;
  float _238;
  float _241;
  float _243;
  float _271;
  float _282;
  float4 _285;
  float _295;
  float _296;
  float _297;
  float _325;
  float4 _327;
  float _337;
  float _338;
  float _339;
  float4 _365;
  float _375;
  float _376;
  float _377;
  float _402;
  float4 _404;
  float _414;
  float _415;
  float _416;
  float4 _442;
  float _452;
  float _453;
  float _454;
  float _484;
  float _490;
  float _496;
  float _507;
  float _509;
  float _510;
  float _512;
  float _513;
  float _514;
  float _515;
  float _517;
  float _518;
  float _519;
  float _520;
  float _522;
  float _523;
  float _524;
  float _525;
  float _527;
  float _528;
  float _529;
  float _530;
  float _546;
  float _548;
  float _550;
  float _552;
  float _553;
  float _554;
  float _555;
  float _557;
  float _559;
  float _561;
  float _563;
  float _564;
  float _566;
  float _577;
  float _578;
  float _580;
  float _581;
  float _582;
  float _591;
  float _593;
  float _596;
  float _597;
  float _603;
  float _604;
  float _605;
  float _607;
  float _609;
  float _610;
  float _629;
  float _631;
  int _633;
  float _637;
  float _638;
  float _641;
  float _642;
  float _645;
  float _648;
  float _651;
  float _652;
  float _653;
  float _654;
  float _657;
  float _680;
  float _693;
  float _706;
  float _714;
  float _718;
  float _730;
  bool _731;
  float _734;
  float _737;
  float _738;
  float _740;
  float _741;
  float _747;
  float _749;
  float _753;
  float _757;
  float4 _760;
  float _775;
  float _777;
  float _778;
  float _780;
  float _781;
  float _782;
  float _783;
  float _785;
  float _786;
  float _787;
  float _788;
  float _790;
  float _791;
  float _792;
  float _793;
  float _795;
  float _796;
  float _797;
  float _798;
  float _814;
  float _819;
  float _820;
  float _821;
  float _822;
  float _823;
  float _824;
  float _826;
  float _833;
  float _841;
  float _844;
  float _845;
  float _847;
  float _848;
  float _853;
  float _854;
  float _855;
  float _857;
  float _858;
  float _859;
  float _861;
  float _862;
  float _863;
  float _865;
  float _866;
  float _867;
  float _869;
  float _870;
  float _871;
  float _883;
  float _888;
  float _889;
  bool _890;
  float _895;
  float _896;
  float _898;
  float _899;
  float _900;
  int _904;
  float _911;
  float _912;
  float _913;
  int _918;
  float _925;
  float _926;
  float4 _929;
  float _940;
  float _941;
  float _942;
  float _969;
  int _973;
  float _980;
  float _981;
  float _982;
  int _987;
  float _994;
  float _995;
  float _998;
  float4 _1001;
  float _1012;
  float _1013;
  float _1014;
  float _1042;
  int _1047;
  float _1054;
  float _1055;
  float _1056;
  int _1061;
  float _1068;
  float _1069;
  float _1072;
  float4 _1075;
  float _1086;
  float _1087;
  float _1088;
  float _1116;
  int _1121;
  float _1128;
  float _1129;
  float _1130;
  int _1135;
  float _1142;
  float _1143;
  float _1146;
  float4 _1149;
  float _1160;
  float _1161;
  float _1162;
  float _1190;
  int _1195;
  float _1202;
  float _1203;
  float _1204;
  int _1209;
  float _1216;
  float _1217;
  float _1220;
  float4 _1223;
  float _1234;
  float _1235;
  float _1236;
  float _1264;
  int _1269;
  float _1276;
  float _1277;
  float _1278;
  int _1283;
  float _1290;
  float _1291;
  float _1294;
  float4 _1297;
  float _1308;
  float _1309;
  float _1310;
  float _1338;
  int _1343;
  float _1350;
  float _1351;
  float _1352;
  int _1357;
  float _1364;
  float _1365;
  float _1368;
  float4 _1371;
  float _1382;
  float _1383;
  float _1384;
  float _1412;
  int _1417;
  float _1424;
  float _1425;
  float _1426;
  int _1431;
  float _1438;
  float _1439;
  float _1442;
  float4 _1445;
  float _1456;
  float _1457;
  float _1458;
  float _1486;
  int _1491;
  float _1498;
  float _1499;
  float _1500;
  int _1505;
  float _1512;
  float _1513;
  float _1516;
  float4 _1519;
  float _1530;
  float _1531;
  float _1532;
  float _1560;
  int _1565;
  float _1572;
  float _1573;
  float _1574;
  int _1579;
  float _1586;
  float _1587;
  float _1590;
  float4 _1593;
  float _1604;
  float _1605;
  float _1606;
  float _1634;
  int _1639;
  float _1646;
  float _1647;
  float _1648;
  int _1653;
  float _1660;
  float _1661;
  float _1664;
  float4 _1667;
  float _1678;
  float _1679;
  float _1680;
  float _1708;
  int _1713;
  float _1720;
  float _1721;
  float _1722;
  int _1727;
  float _1734;
  float _1735;
  float _1738;
  float4 _1741;
  float _1752;
  float _1753;
  float _1754;
  float _1782;
  int _1787;
  float _1794;
  float _1795;
  float _1796;
  int _1801;
  float _1808;
  float _1809;
  float _1812;
  float4 _1815;
  float _1826;
  float _1827;
  float _1828;
  float _1856;
  int _1861;
  float _1868;
  float _1869;
  float _1870;
  int _1875;
  float _1882;
  float _1883;
  float _1886;
  float4 _1889;
  float _1900;
  float _1901;
  float _1902;
  float _1930;
  int _1935;
  float _1942;
  float _1943;
  float _1944;
  int _1949;
  float _1956;
  float _1957;
  float _1960;
  float4 _1963;
  float _1974;
  float _1975;
  float _1976;
  float _2004;
  int _2009;
  float _2016;
  float _2017;
  int _2022;
  float _2029;
  float _2030;
  float _2033;
  float4 _2036;
  float _2047;
  float _2048;
  float _2049;
  float _2077;
  float _2130;
  float _2131;
  float _2132;
  float _2133;
  float _2137;
  float _2141;
  int _2157;
  float _2164;
  float _2165;
  float _2170;
  float _2178;
  float4 _2181;
  float _2191;
  float _2192;
  float _2193;
  float _2221;
  float4 _2223;
  float _2233;
  float _2234;
  float _2235;
  float4 _2261;
  float _2271;
  float _2272;
  float _2273;
  float _2298;
  float4 _2300;
  float _2310;
  float _2311;
  float _2312;
  float4 _2338;
  float _2348;
  float _2349;
  float _2350;
  float _2398;
  float _2402;
  float _2405;
  float _2406;
  float _2408;
  float _2409;
  float _2414;
  float _2415;
  float _2416;
  float _2418;
  float _2419;
  float _2420;
  float _2422;
  float _2423;
  float _2424;
  float _2426;
  float _2427;
  float _2428;
  float _2430;
  float _2431;
  float _2432;
  float _2444;
  float _2449;
  float _2450;
  bool _2451;
  float _2456;
  float _2457;
  float _2466;
  int _2467;
  float _2474;
  float _2475;
  float _2478;
  int _2483;
  float _2490;
  float _2491;
  float _2494;
  float4 _2497;
  float _2507;
  float _2508;
  float _2509;
  float _2534;
  float _2538;
  float _2539;
  float _2540;
  float _2541;
  int _2542;
  float _2545;
  uint _2554;
  float _2556;
  float _2569;
  bool _2570;
  float _2573;
  float _2575;
  float _2576;
  float _2599;
  float _2600;
  float _2601;
  float _2603;
  float _2604;
  float _2605;
  float _2607;
  float _2608;
  float _2609;
  float _2625;
  float _2626;
  float _2627;
  float _2628;
  float _2629;
  float _2636;
  float _2637;
  float _2638;
  float _2657;
  float _2658;
  float _2659;
  float _2660;
  float _2661;
  float _2662;
  float _2663;
  float _2664;
  float _2665;
  float _2711;
  float _2712;
  float _2713;
  float _2714;
  float _2715;
  float _2716;
  float _2717;
  float _2719;
  int _2721;
  float _2725;
  float _2734;
  float _2735;
  float _2736;
  float _2737;
  float _2743;
  float _2746;
  float _2753;
  float _2754;
  float _2755;
  float _2784;
  float _2809;
  float _2810;
  float _2811;
  float _2830;
  float _2831;
  float _2832;
  float _2833;
  float _2836;
  float _2838;
  float _2842;
  float _2843;
  float _2844;
  float _2845;
  float _2847;
  float _2850;
  float _2870;
  float _2871;
  float _2875;
  float _2879;
  float _2880;
  float _2881;
  float _2882;
  float _2884;
  float _2885;
  float _2886;
  float _2888;
  float _2889;
  float _2890;
  float _2892;
  float _2893;
  float _2894;
  float _2907;
  float _2912;
  float _2934;
  float _2935;
  float _2939;
  float _2947;
  float _2982;
  float _2983;
  float _2987;
  float _3004;
  float _3005;
  float _3006;
  int __loop_jump_target = -1;
  _36 = _materialIndex;
  _38 = _passIndex;
  if (_38 == 0) {
    _42 = _bufferSizeAndInvSize.x;
    _43 = _bufferSizeAndInvSize.y;
    if (((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_42 * TEXCOORD.x) + -0.5f))), ((int)((uint)((_43 * TEXCOORD.y) + -0.5f))), 0)))).x) & 127) == 29) {
      _61 = (TEXCOORD.x * 2.0f) + -1.0f;
      _63 = 1.0f - (TEXCOORD.y * 2.0f);
      _64 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
      _66 = _invViewProj[0].x;
      _67 = _invViewProj[1].x;
      _68 = _invViewProj[2].x;
      _69 = _invViewProj[3].x;
      _71 = _invViewProj[0].y;
      _72 = _invViewProj[1].y;
      _73 = _invViewProj[2].y;
      _74 = _invViewProj[3].y;
      _76 = _invViewProj[0].z;
      _77 = _invViewProj[1].z;
      _78 = _invViewProj[2].z;
      _79 = _invViewProj[3].z;
      _81 = _invViewProj[0].w;
      _82 = _invViewProj[1].w;
      _83 = _invViewProj[2].w;
      _84 = _invViewProj[3].w;
      _100 = mad(_79, _64, mad(_74, _63, (_69 * _61))) + _84;
      _102 = (mad(_77, _64, mad(_72, _63, (_67 * _61))) + _82) / _100;
      _105 = _viewPos.x;
      _106 = _viewPos.y;
      _107 = _viewPos.z;
      _108 = ((mad(_76, _64, mad(_71, _63, (_66 * _61))) + _81) / _100) - _105;
      _109 = _102 - _106;
      _110 = ((mad(_78, _64, mad(_73, _63, (_68 * _61))) + _83) / _100) - _107;
      _112 = _waterReadbackViewProjRelative[0].x;
      _113 = _waterReadbackViewProjRelative[1].x;
      _114 = _waterReadbackViewProjRelative[3].x;
      _116 = _waterReadbackViewProjRelative[0].y;
      _117 = _waterReadbackViewProjRelative[1].y;
      _118 = _waterReadbackViewProjRelative[3].y;
      _120 = _waterReadbackViewProjRelative[0].z;
      _121 = _waterReadbackViewProjRelative[1].z;
      _122 = _waterReadbackViewProjRelative[3].z;
      _124 = _waterReadbackViewProjRelative[0].w;
      _125 = _waterReadbackViewProjRelative[1].w;
      _126 = _waterReadbackViewProjRelative[3].w;
      _138 = mad(_122, _110, mad(_118, _109, (_114 * _108))) + _126;
      if (abs(_102 - ((__3__36__0__0__g_waterReadbackHeight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((mad(_120, _110, mad(_116, _109, (_112 * _108))) + _124) / _138) * 0.5f) + 0.5f), (0.5f - (((mad(_121, _110, mad(_117, _109, (_113 * _108))) + _125) / _138) * 0.5f))), 0.0f)).x)) < 2.0f) {
        _152 = WaveReadLaneFirst(_36);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _159 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_152 < (uint)170000), _152, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._surfaceEdgeWidth;
        _160 = WaveReadLaneFirst(_159);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _171 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _181 = (pow(_171.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _182 = (pow(_171.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _183 = (pow(_171.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _208 = exp2(log2(max(0.0f, (_181 + -0.8359375f)) / (18.851562f - (_181 * 18.6875f))) * 6.277395f) * 10000.0f;
        _209 = exp2(log2(max(0.0f, (_182 + -0.8359375f)) / (18.851562f - (_182 * 18.6875f))) * 6.277395f) * 10000.0f;
        _210 = exp2(log2(max(0.0f, (_183 + -0.8359375f)) / (18.851562f - (_183 * 18.6875f))) * 6.277395f) * 10000.0f;
        _211 = WaveReadLaneFirst(_36);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _218 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_211 < (uint)170000), _211, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._lightThreshHold;
        _219 = WaveReadLaneFirst(_218);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _220 = dot(float3(_208, _209, _210), float3(0.2126f, 0.7152f, 0.0722f));
        _222 = (_219 * 0.75f) + 1e-05f;
        _223 = _220 - _219;
        _228 = saturate((_223 + _222) / ((_219 * 1.5f) + 2e-05f));  // [sem: expr_sat]
        _235 = _scatteringAlbedo;
        _238 = (float)((uint)((uint)(((uint)((uint)(_235)) >> 16) & 255)));
        _241 = (float)((uint)((uint)(((uint)((uint)(_235)) >> 8) & 255)));
        _243 = (float)((uint)((uint)(_235 & 255)));
        _271 = (max(_223, ((_228 * _228) * _222)) / max(_220, 1e-05f)) * saturate(min(min(TEXCOORD.x, (1.0f - TEXCOORD.x)), min(TEXCOORD.y, (1.0f - TEXCOORD.y))) / max(_160, 0.001f));
        _2550 = ((_271 * _208) * select(((_238 * 0.003921569f) < 0.04045f), (_238 * 0.000303527f), exp2(log2((_238 * 0.003717127f) + 0.052132703f) * 2.4f)));
        _2551 = ((_271 * _209) * select(((_241 * 0.003921569f) < 0.04045f), (_241 * 0.000303527f), exp2(log2((_241 * 0.003717127f) + 0.052132703f) * 2.4f)));
        _2552 = ((_271 * _210) * select(((_243 * 0.003921569f) < 0.04045f), (_243 * 0.000303527f), exp2(log2((_243 * 0.003717127f) + 0.052132703f) * 2.4f)));
        _2553 = 1.0f;  // [sem: expr_sat]
      } else {
        _2550 = 0.0f;
        _2551 = 0.0f;
        _2552 = 0.0f;
        _2553 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _2550 = 0.0f;
      _2551 = 0.0f;
      _2552 = 0.0f;
      _2553 = 1.0f;  // [sem: expr_sat]
    }
  } else {
    if (_38 == 1) {
      _282 = _srcTargetSizeAndInv.z;
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _285 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
      _295 = (pow(_285.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _296 = (pow(_285.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _297 = (pow(_285.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _325 = _282 * 1.3846154f;
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _327 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_325 + TEXCOORD.x), TEXCOORD.y));
      _337 = (pow(_327.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _338 = (pow(_327.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _339 = (pow(_327.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _365 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _325), TEXCOORD.y));
      _375 = (pow(_365.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _376 = (pow(_365.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _377 = (pow(_365.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _402 = _282 * 3.2307692f;
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _404 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_402 + TEXCOORD.x), TEXCOORD.y));
      _414 = (pow(_404.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _415 = (pow(_404.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _416 = (pow(_404.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _442 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _402), TEXCOORD.y));
      _452 = (pow(_442.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _453 = (pow(_442.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _454 = (pow(_442.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _484 = (((exp2(log2(max(0.0f, (_375 + -0.8359375f)) / (18.851562f - (_375 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_337 + -0.8359375f)) / (18.851562f - (_337 * 18.6875f))) * 6.277395f)) * 3162.1624f) + (exp2(log2(max(0.0f, (_295 + -0.8359375f)) / (18.851562f - (_295 * 18.6875f))) * 6.277395f) * 2270.2703f)) + ((exp2(log2(max(0.0f, (_452 + -0.8359375f)) / (18.851562f - (_452 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_414 + -0.8359375f)) / (18.851562f - (_414 * 18.6875f))) * 6.277395f)) * 702.7027f);
      _490 = (((exp2(log2(max(0.0f, (_376 + -0.8359375f)) / (18.851562f - (_376 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_338 + -0.8359375f)) / (18.851562f - (_338 * 18.6875f))) * 6.277395f)) * 3162.1624f) + (exp2(log2(max(0.0f, (_296 + -0.8359375f)) / (18.851562f - (_296 * 18.6875f))) * 6.277395f) * 2270.2703f)) + ((exp2(log2(max(0.0f, (_453 + -0.8359375f)) / (18.851562f - (_453 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_415 + -0.8359375f)) / (18.851562f - (_415 * 18.6875f))) * 6.277395f)) * 702.7027f);
      _496 = (((exp2(log2(max(0.0f, (_377 + -0.8359375f)) / (18.851562f - (_377 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_339 + -0.8359375f)) / (18.851562f - (_339 * 18.6875f))) * 6.277395f)) * 3162.1624f) + (exp2(log2(max(0.0f, (_297 + -0.8359375f)) / (18.851562f - (_297 * 18.6875f))) * 6.277395f) * 2270.2703f)) + ((exp2(log2(max(0.0f, (_454 + -0.8359375f)) / (18.851562f - (_454 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_416 + -0.8359375f)) / (18.851562f - (_416 * 18.6875f))) * 6.277395f)) * 702.7027f);
      if (and((TEXCOORD.x == saturate(TEXCOORD.x)), (TEXCOORD.y == saturate(TEXCOORD.y)))) {
        _507 = (TEXCOORD.x * 2.0f) + -1.0f;
        _509 = 1.0f - (TEXCOORD.y * 2.0f);
        _510 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
        _512 = _invViewProj[0].x;
        _513 = _invViewProj[1].x;
        _514 = _invViewProj[2].x;
        _515 = _invViewProj[3].x;
        _517 = _invViewProj[0].y;
        _518 = _invViewProj[1].y;
        _519 = _invViewProj[2].y;
        _520 = _invViewProj[3].y;
        _522 = _invViewProj[0].z;
        _523 = _invViewProj[1].z;
        _524 = _invViewProj[2].z;
        _525 = _invViewProj[3].z;
        _527 = _invViewProj[0].w;
        _528 = _invViewProj[1].w;
        _529 = _invViewProj[2].w;
        _530 = _invViewProj[3].w;
        _546 = mad(_525, _510, mad(_520, _509, (_515 * _507))) + _530;
        _548 = (mad(_523, _510, mad(_518, _509, (_513 * _507))) + _528) / _546;
        _550 = _548 + 0.1f;
        _552 = _viewPos.x;
        _553 = _viewPos.y;
        _554 = _viewPos.z;
        _555 = ((mad(_522, _510, mad(_517, _509, (_512 * _507))) + _527) / _546) - _552;
        _557 = ((mad(_524, _510, mad(_519, _509, (_514 * _507))) + _529) / _546) - _554;
        _559 = _waterDepthFieldSize.x;
        _561 = (_559 + -1.0f) * 0.5f;
        _563 = _waterDepthMinMax.z;
        _564 = abs(_555);
        _566 = abs(_557);
        if (and(and(((_564 - _561) < 0.0f), (((1.0f - _563) + abs(_550 - _553)) < 0.0f)), ((_566 - _561) < 0.0f))) {
          _577 = _waterDepthFieldSize.z;
          _578 = _waterDepthFieldSize.w;
          _580 = _578 * _557;
          _581 = (_577 * _555) + 0.5f;
          _582 = _580 + 0.5f;
          if (!or((_582 >= 1.0f), or((_582 <= 0.0f), or((_581 <= 0.0f), (_581 >= 1.0f))))) {
            _591 = 0.5f - _580;
            // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
            _593 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_581, _591), 0.0f);
            _596 = _waterDepthDetailFieldSize.x;
            _597 = _waterDepthDetailFieldSize.y;
            _603 = _waterDepthMinMax.y;
            _604 = _waterDepthMinMax.x;
            _605 = _603 - _604;
            _607 = (_553 + _563) - _604;
            if (and((_564 < (_596 * 0.5f)), (_566 < (_597 * 0.5f)))) {
              _609 = _waterDepthDetailFieldSize.z;
              _610 = _waterDepthDetailFieldSize.w;
              _623 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_609 * _555) + 0.5f), (0.5f - (_610 * _557))), 0.0f)).x);
            } else {
              _623 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_581, _591), 0.0f)).x);
            }
            _629 = select((_623 < 1.0f), (_607 - (_623 * _605)), -10000.0f);
            _631 = select((_593.x < 1.0f), (_607 - (_605 * _593.x)), -10000.0f);
            _633 = _isAirPocketRendered;
            if (!(_633 == 0)) {
              _637 = _airPocketDepthFieldSize.z;
              _638 = _airPocketDepthFieldSize.w;
              _641 = (_637 * _555) + 0.5f;
              _642 = 0.5f - (_638 * _557);
              // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
              _645 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_641, _642), 0.0f);
              // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
              _648 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_641, _642), 0.0f);
              _651 = _airPocketDepthMinMax.z;
              _652 = _airPocketDepthMinMax.y;
              _653 = _airPocketDepthMinMax.x;
              _654 = _652 - _653;
              _657 = (_651 + _553) - _653;
              _666 = select((_645.x < 1.0f), (_657 - (_654 * _645.x)), -10000.0f);
              _667 = select((_648.x < 1.0f), (_657 - (_654 * _648.x)), -10000.0f);
            } else {
              _666 = -10000.0f;
              _667 = -10000.0f;
            }
            if (and(and((_550 >= _631), (_550 < _629)), or((_550 > _666), (_550 < _667)))) {
              _680 = select((_667 < _631), 0.0f, 1.0f) * select((_629 < _666), 0.0f, 1.0f);
              _693 = (_680 * ((_667 - _629) + (select((_550 < _666), 0.0f, 1.0f) * (_629 - _667)))) + _629;
              _701 = true;
              _702 = ((_550 - _693) - (((select((_629 < _667), 0.0f, 1.0f) * select((_666 < _629), 0.0f, 1.0f)) * (1.0f - _680)) * (_667 - _693)));
            } else {
              _701 = false;
              _702 = 0.0f;
            }
          } else {
            _701 = false;
            _702 = 0.0f;
          }
        } else {
          _701 = false;
          _702 = 0.0f;
        }
        if (_701) {
          _706 = saturate(abs(_702) * 1.3333334f);  // [sem: expr_sat]
          _712 = ((_706 * _706) * (3.0f - (_706 * 2.0f)));
        } else {
          _712 = 0.0f;
        }
        _714 = _seaBaseline;
        _718 = saturate(abs(_548 - _714) * 0.6666667f);  // [sem: expr_sat]
        _2550 = _484;
        _2551 = _490;
        _2552 = _496;
        _2553 = saturate(max(_712, (1.0f - ((_718 * _718) * (3.0f - (_718 * 2.0f))))));  // [sem: expr_sat]
      } else {
        _2550 = _484;
        _2551 = _490;
        _2552 = _496;
        _2553 = 0.0f;  // [sem: expr_sat]
      }
    } else {
      if (_38 == 2) {
        _730 = _sunDirection.y;
        _731 = (_730 > 0.0f);
        bool __branch_chain_728;
        if (_731) {
          __branch_chain_728 = true;
        } else {
          _734 = _moonDirection.y;
          if (_730 > _734) {
            __branch_chain_728 = true;
          } else {
            __branch_chain_728 = false;
          }
        }
        if (__branch_chain_728) {
          _737 = _sunDirection.x;
          _738 = _sunDirection.z;
          _743 = _737;
          _744 = _730;
          _745 = _738;
        } else {
          _740 = _moonDirection.x;
          _741 = _moonDirection.z;
          _743 = _740;
          _744 = _734;
          _745 = _741;
        }
        _747 = rsqrt(dot(float3(_743, _744, _745), float3(_743, _744, _745)));  // [sem: invLength]
        _749 = _747 * _744;
        _753 = saturate((_749 + -0.08f) * 3.7037039f);  // [sem: expr_sat]
        _757 = (_753 * _753) * (3.0f - (_753 * 2.0f));
        // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
        _760 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));
        if (!(_760.w <= 0.0f)) {
          if (and((TEXCOORD.x == saturate(TEXCOORD.x)), (TEXCOORD.y == saturate(TEXCOORD.y)))) {
            _775 = (TEXCOORD.x * 2.0f) + -1.0f;
            _777 = 1.0f - (TEXCOORD.y * 2.0f);
            _778 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
            _780 = _invViewProj[0].x;
            _781 = _invViewProj[1].x;
            _782 = _invViewProj[2].x;
            _783 = _invViewProj[3].x;
            _785 = _invViewProj[0].y;
            _786 = _invViewProj[1].y;
            _787 = _invViewProj[2].y;
            _788 = _invViewProj[3].y;
            _790 = _invViewProj[0].z;
            _791 = _invViewProj[1].z;
            _792 = _invViewProj[2].z;
            _793 = _invViewProj[3].z;
            _795 = _invViewProj[0].w;
            _796 = _invViewProj[1].w;
            _797 = _invViewProj[2].w;
            _798 = _invViewProj[3].w;
            _814 = mad(_793, _778, mad(_788, _777, (_783 * _775))) + _798;
            _819 = _viewPos.x;
            _820 = _viewPos.y;
            _821 = _viewPos.z;
            _822 = ((mad(_790, _778, mad(_785, _777, (_780 * _775))) + _795) / _814) - _819;
            _823 = ((mad(_791, _778, mad(_786, _777, (_781 * _775))) + _796) / _814) - _820;
            _824 = ((mad(_792, _778, mad(_787, _777, (_782 * _775))) + _797) / _814) - _821;
            _826 = rsqrt(dot(float3(_822, _823, _824), float3(_822, _823, _824)));  // [sem: invLength]
            // [sem: expr_sat]
            _833 = saturate((dot(float3((_822 * _826), (_823 * _826), (_824 * _826)), float3((_747 * _743), _749, (_747 * _745))) * 0.5f) + 0.5f);
            _838 = (((_833 * _833) * 0.75f) + 0.5f);
          } else {
            _838 = 0.0f;
          }
          bool __branch_chain_837;
          if (_731) {
            __branch_chain_837 = true;
          } else {
            _841 = _moonDirection.y;
            if (_730 > _841) {
              __branch_chain_837 = true;
            } else {
              __branch_chain_837 = false;
            }
          }
          if (__branch_chain_837) {
            _844 = _sunDirection.x;
            _845 = _sunDirection.z;
            _850 = _844;
            _851 = _730;
            _852 = _845;
          } else {
            _847 = _moonDirection.x;
            _848 = _moonDirection.z;
            _850 = _847;
            _851 = _841;
            _852 = _848;
          }
          _853 = _850 * 10000.0f;
          _854 = _851 * 10000.0f;
          _855 = _852 * 10000.0f;
          _857 = _viewProjRelative[0].x;
          _858 = _viewProjRelative[1].x;
          _859 = _viewProjRelative[3].x;
          _861 = _viewProjRelative[0].y;
          _862 = _viewProjRelative[1].y;
          _863 = _viewProjRelative[3].y;
          _865 = _viewProjRelative[0].z;
          _866 = _viewProjRelative[1].z;
          _867 = _viewProjRelative[3].z;
          _869 = _viewProjRelative[0].w;
          _870 = _viewProjRelative[1].w;
          _871 = _viewProjRelative[3].w;
          _883 = mad(_867, _855, mad(_863, _854, (_859 * _853))) + _871;
          _888 = (((mad(_865, _855, mad(_861, _854, (_857 * _853))) + _869) / _883) * 0.5f) + 0.5f;
          _889 = 0.5f - (((mad(_866, _855, mad(_862, _854, (_858 * _853))) + _870) / _883) * 0.5f);
          _890 = (_883 <= 0.0f);
          _895 = TEXCOORD.x - select(_890, (-0.0f - _888), _888);
          _896 = TEXCOORD.y - select(_890, (-0.0f - _889), _889);
          _898 = rsqrt(dot(float2(_895, _896), float2(_895, _896)));  // [sem: invLength]
          _899 = _895 * _898;
          _900 = _896 * _898;
          _904 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _911 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_904 < (uint)170000), _904, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _912 = WaveReadLaneFirst(_911);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _913 = _912 * (pow(0.0f, 1.1f));
          _918 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _925 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_918 < (uint)170000), _918, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _926 = WaveReadLaneFirst(_925);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _929 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_913 * _899)), (TEXCOORD.y - (_913 * _900))));
          _940 = (pow(_929.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _941 = (pow(_929.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _942 = (pow(_929.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _969 = ((_929.w - _760.w) * 0.35f) + _760.w;
          _973 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _980 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_973 < (uint)170000), _973, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _981 = WaveReadLaneFirst(_980);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _982 = _981 * 0.05085101f;
          _987 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _994 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_987 < (uint)170000), _987, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _995 = WaveReadLaneFirst(_994);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _998 = (pow(_995, 0.9f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1001 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_982 * _899)), (TEXCOORD.y - (_982 * _900))));
          _1012 = (pow(_1001.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1013 = (pow(_1001.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1014 = (pow(_1001.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1042 = (lerp(_760.w, _1001.w, 0.35f)) * _998;  // [sem: blended]
          _1047 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1054 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1047 < (uint)170000), _1047, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1055 = WaveReadLaneFirst(_1054);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1056 = _1055 * 0.10900152f;
          _1061 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1068 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1061 < (uint)170000), _1061, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1069 = WaveReadLaneFirst(_1068);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1072 = (pow(_1069, 1.8f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1075 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1056 * _899)), (TEXCOORD.y - (_1056 * _900))));
          _1086 = (pow(_1075.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1087 = (pow(_1075.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1088 = (pow(_1075.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1116 = (lerp(_760.w, _1075.w, 0.35f)) * _1072;  // [sem: blended]
          _1121 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1128 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1121 < (uint)170000), _1121, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1129 = WaveReadLaneFirst(_1128);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1130 = _1129 * 0.170268f;
          _1135 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1142 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1135 < (uint)170000), _1135, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1143 = WaveReadLaneFirst(_1142);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1146 = (pow(_1143, 2.6999998f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1149 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1130 * _899)), (TEXCOORD.y - (_1130 * _900))));
          _1160 = (pow(_1149.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1161 = (pow(_1149.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1162 = (pow(_1149.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1190 = (lerp(_760.w, _1149.w, 0.35f)) * _1146;  // [sem: blended]
          _1195 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1202 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1195 < (uint)170000), _1195, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1203 = WaveReadLaneFirst(_1202);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1204 = _1203 * 0.2336499f;
          _1209 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1216 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1209 < (uint)170000), _1209, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1217 = WaveReadLaneFirst(_1216);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1220 = (pow(_1217, 3.6f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1223 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1204 * _899)), (TEXCOORD.y - (_1204 * _900))));
          _1234 = (pow(_1223.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1235 = (pow(_1223.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1236 = (pow(_1223.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1264 = (lerp(_760.w, _1223.w, 0.35f)) * _1220;  // [sem: blended]
          _1269 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1276 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1269 < (uint)170000), _1269, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1277 = WaveReadLaneFirst(_1276);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1278 = _1277 * 0.29865283f;
          _1283 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1290 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1283 < (uint)170000), _1283, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1291 = WaveReadLaneFirst(_1290);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1294 = (pow(_1291, 4.5f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1297 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1278 * _899)), (TEXCOORD.y - (_1278 * _900))));
          _1308 = (pow(_1297.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1309 = (pow(_1297.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1310 = (pow(_1297.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1338 = (lerp(_760.w, _1297.w, 0.35f)) * _1294;  // [sem: blended]
          _1343 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1350 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1343 < (uint)170000), _1343, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1351 = WaveReadLaneFirst(_1350);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1352 = _1351 * 0.36497742f;
          _1357 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1364 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1357 < (uint)170000), _1357, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1365 = WaveReadLaneFirst(_1364);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1368 = (pow(_1365, 5.3999996f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1371 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1352 * _899)), (TEXCOORD.y - (_1352 * _900))));
          _1382 = (pow(_1371.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1383 = (pow(_1371.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1384 = (pow(_1371.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1412 = (lerp(_760.w, _1371.w, 0.35f)) * _1368;  // [sem: blended]
          _1417 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1424 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1417 < (uint)170000), _1417, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1425 = WaveReadLaneFirst(_1424);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1426 = _1425 * 0.43242165f;
          _1431 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1438 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1431 < (uint)170000), _1431, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1439 = WaveReadLaneFirst(_1438);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1442 = (pow(_1439, 6.2999997f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1445 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1426 * _899)), (TEXCOORD.y - (_1426 * _900))));
          _1456 = (pow(_1445.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1457 = (pow(_1445.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1458 = (pow(_1445.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1486 = (lerp(_760.w, _1445.w, 0.35f)) * _1442;  // [sem: blended]
          _1491 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1498 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1491 < (uint)170000), _1491, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1499 = WaveReadLaneFirst(_1498);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1500 = _1499 * 0.50083953f;
          _1505 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1512 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1505 < (uint)170000), _1505, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1513 = WaveReadLaneFirst(_1512);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1516 = (pow(_1513, 7.2f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1519 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1500 * _899)), (TEXCOORD.y - (_1500 * _900))));
          _1530 = (pow(_1519.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1531 = (pow(_1519.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1532 = (pow(_1519.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1560 = (lerp(_760.w, _1519.w, 0.35f)) * _1516;  // [sem: blended]
          _1565 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1572 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1565 < (uint)170000), _1565, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1573 = WaveReadLaneFirst(_1572);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1574 = _1573 * 0.57012016f;
          _1579 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1586 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1579 < (uint)170000), _1579, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1587 = WaveReadLaneFirst(_1586);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1590 = (pow(_1587, 8.099999f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1593 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1574 * _899)), (TEXCOORD.y - (_1574 * _900))));
          _1604 = (pow(_1593.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1605 = (pow(_1593.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1606 = (pow(_1593.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1634 = (lerp(_760.w, _1593.w, 0.35f)) * _1590;  // [sem: blended]
          _1639 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1646 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1639 < (uint)170000), _1639, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1647 = WaveReadLaneFirst(_1646);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1648 = _1647 * 0.64017636f;
          _1653 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1660 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1653 < (uint)170000), _1653, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1661 = WaveReadLaneFirst(_1660);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1664 = (pow(_1661, 9.0f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1667 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1648 * _899)), (TEXCOORD.y - (_1648 * _900))));
          _1678 = (pow(_1667.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1679 = (pow(_1667.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1680 = (pow(_1667.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1708 = (lerp(_760.w, _1667.w, 0.35f)) * _1664;  // [sem: blended]
          _1713 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1720 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1713 < (uint)170000), _1713, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1721 = WaveReadLaneFirst(_1720);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1722 = _1721 * 0.71093774f;
          _1727 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1734 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1727 < (uint)170000), _1727, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1735 = WaveReadLaneFirst(_1734);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1738 = (pow(_1735, 9.9f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1741 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1722 * _899)), (TEXCOORD.y - (_1722 * _900))));
          _1752 = (pow(_1741.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1753 = (pow(_1741.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1754 = (pow(_1741.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1782 = (lerp(_760.w, _1741.w, 0.35f)) * _1738;  // [sem: blended]
          _1787 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1794 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1787 < (uint)170000), _1787, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1795 = WaveReadLaneFirst(_1794);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1796 = _1795 * 0.7823462f;
          _1801 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1808 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1801 < (uint)170000), _1801, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1809 = WaveReadLaneFirst(_1808);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1812 = (pow(_1809, 10.799999f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1815 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1796 * _899)), (TEXCOORD.y - (_1796 * _900))));
          _1826 = (pow(_1815.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1827 = (pow(_1815.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1828 = (pow(_1815.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1856 = (lerp(_760.w, _1815.w, 0.35f)) * _1812;  // [sem: blended]
          _1861 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1868 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1861 < (uint)170000), _1861, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1869 = WaveReadLaneFirst(_1868);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1870 = _1869 * 0.8543529f;
          _1875 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1882 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1875 < (uint)170000), _1875, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1883 = WaveReadLaneFirst(_1882);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1886 = (pow(_1883, 11.7f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1889 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1870 * _899)), (TEXCOORD.y - (_1870 * _900))));
          _1900 = (pow(_1889.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1901 = (pow(_1889.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1902 = (pow(_1889.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1930 = (lerp(_760.w, _1889.w, 0.35f)) * _1886;  // [sem: blended]
          _1935 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1942 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1935 < (uint)170000), _1935, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1943 = WaveReadLaneFirst(_1942);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1944 = _1943 * 0.9269162f;
          _1949 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1956 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1949 < (uint)170000), _1949, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1957 = WaveReadLaneFirst(_1956);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1960 = (pow(_1957, 12.599999f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1963 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1944 * _899)), (TEXCOORD.y - (_1944 * _900))));
          _1974 = (pow(_1963.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1975 = (pow(_1963.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1976 = (pow(_1963.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2004 = (lerp(_760.w, _1963.w, 0.35f)) * _1960;  // [sem: blended]
          _2009 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _2016 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2009 < (uint)170000), _2009, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _2017 = WaveReadLaneFirst(_2016);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _2022 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _2029 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2022 < (uint)170000), _2022, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _2030 = WaveReadLaneFirst(_2029);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _2033 = (pow(_2030, 13.5f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _2036 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_2017 * _899)), (TEXCOORD.y - (_2017 * _900))));
          _2047 = (pow(_2036.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2048 = (pow(_2036.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2049 = (pow(_2036.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2077 = (lerp(_760.w, _2036.w, 0.35f)) * _2033;  // [sem: blended]
          _2130 = max((((((((((((((((_998 + 1.0f) + _1072) + _1146) + _1220) + _1294) + _1368) + _1442) + _1516) + _1590) + _1664) + _1738) + _1812) + _1886) + _1960) + _2033), 0.0001f);
          _2131 = (((((((((((((((((exp2(log2(max(0.0f, (_1012 + -0.8359375f)) / (18.851562f - (_1012 * 18.6875f))) * 6.277395f) * _1042) + (exp2(log2(max(0.0f, (_940 + -0.8359375f)) / (18.851562f - (_940 * 18.6875f))) * 6.277395f) * _969)) + (exp2(log2(max(0.0f, (_1086 + -0.8359375f)) / (18.851562f - (_1086 * 18.6875f))) * 6.277395f) * _1116)) + (exp2(log2(max(0.0f, (_1160 + -0.8359375f)) / (18.851562f - (_1160 * 18.6875f))) * 6.277395f) * _1190)) + (exp2(log2(max(0.0f, (_1234 + -0.8359375f)) / (18.851562f - (_1234 * 18.6875f))) * 6.277395f) * _1264)) + (exp2(log2(max(0.0f, (_1308 + -0.8359375f)) / (18.851562f - (_1308 * 18.6875f))) * 6.277395f) * _1338)) + (exp2(log2(max(0.0f, (_1382 + -0.8359375f)) / (18.851562f - (_1382 * 18.6875f))) * 6.277395f) * _1412)) + (exp2(log2(max(0.0f, (_1456 + -0.8359375f)) / (18.851562f - (_1456 * 18.6875f))) * 6.277395f) * _1486)) + (exp2(log2(max(0.0f, (_1530 + -0.8359375f)) / (18.851562f - (_1530 * 18.6875f))) * 6.277395f) * _1560)) + (exp2(log2(max(0.0f, (_1604 + -0.8359375f)) / (18.851562f - (_1604 * 18.6875f))) * 6.277395f) * _1634)) + (exp2(log2(max(0.0f, (_1678 + -0.8359375f)) / (18.851562f - (_1678 * 18.6875f))) * 6.277395f) * _1708)) + (exp2(log2(max(0.0f, (_1752 + -0.8359375f)) / (18.851562f - (_1752 * 18.6875f))) * 6.277395f) * _1782)) + (exp2(log2(max(0.0f, (_1826 + -0.8359375f)) / (18.851562f - (_1826 * 18.6875f))) * 6.277395f) * _1856)) + (exp2(log2(max(0.0f, (_1900 + -0.8359375f)) / (18.851562f - (_1900 * 18.6875f))) * 6.277395f) * _1930)) + (exp2(log2(max(0.0f, (_1974 + -0.8359375f)) / (18.851562f - (_1974 * 18.6875f))) * 6.277395f) * _2004)) + (exp2(log2(max(0.0f, (_2047 + -0.8359375f)) / (18.851562f - (_2047 * 18.6875f))) * 6.277395f) * _2077)) * 10000.0f) / _2130;
          _2132 = (((((((((((((((((exp2(log2(max(0.0f, (_1013 + -0.8359375f)) / (18.851562f - (_1013 * 18.6875f))) * 6.277395f) * _1042) + (exp2(log2(max(0.0f, (_941 + -0.8359375f)) / (18.851562f - (_941 * 18.6875f))) * 6.277395f) * _969)) + (exp2(log2(max(0.0f, (_1087 + -0.8359375f)) / (18.851562f - (_1087 * 18.6875f))) * 6.277395f) * _1116)) + (exp2(log2(max(0.0f, (_1161 + -0.8359375f)) / (18.851562f - (_1161 * 18.6875f))) * 6.277395f) * _1190)) + (exp2(log2(max(0.0f, (_1235 + -0.8359375f)) / (18.851562f - (_1235 * 18.6875f))) * 6.277395f) * _1264)) + (exp2(log2(max(0.0f, (_1309 + -0.8359375f)) / (18.851562f - (_1309 * 18.6875f))) * 6.277395f) * _1338)) + (exp2(log2(max(0.0f, (_1383 + -0.8359375f)) / (18.851562f - (_1383 * 18.6875f))) * 6.277395f) * _1412)) + (exp2(log2(max(0.0f, (_1457 + -0.8359375f)) / (18.851562f - (_1457 * 18.6875f))) * 6.277395f) * _1486)) + (exp2(log2(max(0.0f, (_1531 + -0.8359375f)) / (18.851562f - (_1531 * 18.6875f))) * 6.277395f) * _1560)) + (exp2(log2(max(0.0f, (_1605 + -0.8359375f)) / (18.851562f - (_1605 * 18.6875f))) * 6.277395f) * _1634)) + (exp2(log2(max(0.0f, (_1679 + -0.8359375f)) / (18.851562f - (_1679 * 18.6875f))) * 6.277395f) * _1708)) + (exp2(log2(max(0.0f, (_1753 + -0.8359375f)) / (18.851562f - (_1753 * 18.6875f))) * 6.277395f) * _1782)) + (exp2(log2(max(0.0f, (_1827 + -0.8359375f)) / (18.851562f - (_1827 * 18.6875f))) * 6.277395f) * _1856)) + (exp2(log2(max(0.0f, (_1901 + -0.8359375f)) / (18.851562f - (_1901 * 18.6875f))) * 6.277395f) * _1930)) + (exp2(log2(max(0.0f, (_1975 + -0.8359375f)) / (18.851562f - (_1975 * 18.6875f))) * 6.277395f) * _2004)) + (exp2(log2(max(0.0f, (_2048 + -0.8359375f)) / (18.851562f - (_2048 * 18.6875f))) * 6.277395f) * _2077)) * 10000.0f) / _2130;
          _2133 = (((((((((((((((((exp2(log2(max(0.0f, (_1014 + -0.8359375f)) / (18.851562f - (_1014 * 18.6875f))) * 6.277395f) * _1042) + (exp2(log2(max(0.0f, (_942 + -0.8359375f)) / (18.851562f - (_942 * 18.6875f))) * 6.277395f) * _969)) + (exp2(log2(max(0.0f, (_1088 + -0.8359375f)) / (18.851562f - (_1088 * 18.6875f))) * 6.277395f) * _1116)) + (exp2(log2(max(0.0f, (_1162 + -0.8359375f)) / (18.851562f - (_1162 * 18.6875f))) * 6.277395f) * _1190)) + (exp2(log2(max(0.0f, (_1236 + -0.8359375f)) / (18.851562f - (_1236 * 18.6875f))) * 6.277395f) * _1264)) + (exp2(log2(max(0.0f, (_1310 + -0.8359375f)) / (18.851562f - (_1310 * 18.6875f))) * 6.277395f) * _1338)) + (exp2(log2(max(0.0f, (_1384 + -0.8359375f)) / (18.851562f - (_1384 * 18.6875f))) * 6.277395f) * _1412)) + (exp2(log2(max(0.0f, (_1458 + -0.8359375f)) / (18.851562f - (_1458 * 18.6875f))) * 6.277395f) * _1486)) + (exp2(log2(max(0.0f, (_1532 + -0.8359375f)) / (18.851562f - (_1532 * 18.6875f))) * 6.277395f) * _1560)) + (exp2(log2(max(0.0f, (_1606 + -0.8359375f)) / (18.851562f - (_1606 * 18.6875f))) * 6.277395f) * _1634)) + (exp2(log2(max(0.0f, (_1680 + -0.8359375f)) / (18.851562f - (_1680 * 18.6875f))) * 6.277395f) * _1708)) + (exp2(log2(max(0.0f, (_1754 + -0.8359375f)) / (18.851562f - (_1754 * 18.6875f))) * 6.277395f) * _1782)) + (exp2(log2(max(0.0f, (_1828 + -0.8359375f)) / (18.851562f - (_1828 * 18.6875f))) * 6.277395f) * _1856)) + (exp2(log2(max(0.0f, (_1902 + -0.8359375f)) / (18.851562f - (_1902 * 18.6875f))) * 6.277395f) * _1930)) + (exp2(log2(max(0.0f, (_1976 + -0.8359375f)) / (18.851562f - (_1976 * 18.6875f))) * 6.277395f) * _2004)) + (exp2(log2(max(0.0f, (_2049 + -0.8359375f)) / (18.851562f - (_2049 * 18.6875f))) * 6.277395f) * _2077)) * 10000.0f) / _2130;
          _2137 = saturate((dot(float3(_2131, _2132, _2133), float3(0.2126f, 0.7152f, 0.0722f)) + -0.02f) * 10.000001f);  // [sem: expr_sat]
          _2141 = (_2137 * _2137) * (3.0f - (_2137 * 2.0f));
          _2157 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _2164 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2157 < (uint)170000), _2157, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftIntensity;
          _2165 = WaveReadLaneFirst(_2164);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _2170 = ((((_757 * _757) * 1.25f) * _760.w) * _838) * _2165;
          _2550 = (_2170 * exp2(log2(max((_2141 * _2131), 0.0f)) * 1.05f));
          _2551 = (_2170 * exp2(log2(max((_2141 * _2132), 0.0f)) * 1.05f));
          _2552 = (_2170 * exp2(log2(max((_2141 * _2133), 0.0f)) * 1.05f));
          _2553 = 1.0f;  // [sem: expr_sat]
        } else {
          _2550 = 0.0f;
          _2551 = 0.0f;
          _2552 = 0.0f;
          _2553 = 1.0f;  // [sem: expr_sat]
        }
      } else {
        if (_38 == 3) {
          _2178 = _srcTargetSizeAndInv.z;
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _2181 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
          _2191 = (pow(_2181.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2192 = (pow(_2181.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2193 = (pow(_2181.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2221 = _2178 * 1.0384616f;
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _2223 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_2221 + TEXCOORD.x), TEXCOORD.y));
          _2233 = (pow(_2223.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2234 = (pow(_2223.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2235 = (pow(_2223.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _2261 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _2221), TEXCOORD.y));
          _2271 = (pow(_2261.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2272 = (pow(_2261.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2273 = (pow(_2261.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2298 = _2178 * 2.4230769f;
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _2300 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_2298 + TEXCOORD.x), TEXCOORD.y));
          _2310 = (pow(_2300.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2311 = (pow(_2300.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2312 = (pow(_2300.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _2338 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _2298), TEXCOORD.y));
          _2348 = (pow(_2338.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2349 = (pow(_2338.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2350 = (pow(_2338.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2550 = ((((exp2(log2(max(0.0f, (_2271 + -0.8359375f)) / (18.851562f - (_2271 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_2233 + -0.8359375f)) / (18.851562f - (_2233 * 18.6875f))) * 6.277395f)) * 3162.1624f) + (exp2(log2(max(0.0f, (_2191 + -0.8359375f)) / (18.851562f - (_2191 * 18.6875f))) * 6.277395f) * 2270.2703f)) + ((exp2(log2(max(0.0f, (_2348 + -0.8359375f)) / (18.851562f - (_2348 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_2310 + -0.8359375f)) / (18.851562f - (_2310 * 18.6875f))) * 6.277395f)) * 702.7027f));
          _2551 = ((((exp2(log2(max(0.0f, (_2272 + -0.8359375f)) / (18.851562f - (_2272 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_2234 + -0.8359375f)) / (18.851562f - (_2234 * 18.6875f))) * 6.277395f)) * 3162.1624f) + (exp2(log2(max(0.0f, (_2192 + -0.8359375f)) / (18.851562f - (_2192 * 18.6875f))) * 6.277395f) * 2270.2703f)) + ((exp2(log2(max(0.0f, (_2349 + -0.8359375f)) / (18.851562f - (_2349 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_2311 + -0.8359375f)) / (18.851562f - (_2311 * 18.6875f))) * 6.277395f)) * 702.7027f));
          _2552 = ((((exp2(log2(max(0.0f, (_2273 + -0.8359375f)) / (18.851562f - (_2273 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_2235 + -0.8359375f)) / (18.851562f - (_2235 * 18.6875f))) * 6.277395f)) * 3162.1624f) + (exp2(log2(max(0.0f, (_2193 + -0.8359375f)) / (18.851562f - (_2193 * 18.6875f))) * 6.277395f) * 2270.2703f)) + ((exp2(log2(max(0.0f, (_2350 + -0.8359375f)) / (18.851562f - (_2350 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_2312 + -0.8359375f)) / (18.851562f - (_2312 * 18.6875f))) * 6.277395f)) * 702.7027f));
          _2553 = 1.0f;  // [sem: expr_sat]
        } else {
          if ((_38 & -2) == 4) {
            _2398 = _sunDirection.y;
            bool __branch_chain_2396;
            if (_2398 > 0.0f) {
              __branch_chain_2396 = true;
            } else {
              _2402 = _moonDirection.y;
              if (_2398 > _2402) {
                __branch_chain_2396 = true;
              } else {
                __branch_chain_2396 = false;
              }
            }
            if (__branch_chain_2396) {
              _2405 = _sunDirection.x;
              _2406 = _sunDirection.z;
              _2411 = _2405;
              _2412 = _2398;
              _2413 = _2406;
            } else {
              _2408 = _moonDirection.x;
              _2409 = _moonDirection.z;
              _2411 = _2408;
              _2412 = _2402;
              _2413 = _2409;
            }
            _2414 = _2411 * 10000.0f;
            _2415 = _2412 * 10000.0f;
            _2416 = _2413 * 10000.0f;
            _2418 = _viewProjRelative[0].x;
            _2419 = _viewProjRelative[1].x;
            _2420 = _viewProjRelative[3].x;
            _2422 = _viewProjRelative[0].y;
            _2423 = _viewProjRelative[1].y;
            _2424 = _viewProjRelative[3].y;
            _2426 = _viewProjRelative[0].z;
            _2427 = _viewProjRelative[1].z;
            _2428 = _viewProjRelative[3].z;
            _2430 = _viewProjRelative[0].w;
            _2431 = _viewProjRelative[1].w;
            _2432 = _viewProjRelative[3].w;
            _2444 = mad(_2428, _2416, mad(_2424, _2415, (_2420 * _2414))) + _2432;
            _2449 = (((mad(_2426, _2416, mad(_2422, _2415, (_2418 * _2414))) + _2430) / _2444) * 0.5f) + 0.5f;
            _2450 = 0.5f - (((mad(_2427, _2416, mad(_2423, _2415, (_2419 * _2414))) + _2431) / _2444) * 0.5f);
            _2451 = (_2444 <= 0.0f);
            _2456 = TEXCOORD.x - select(_2451, (-0.0f - _2449), _2449);
            _2457 = TEXCOORD.y - select(_2451, (-0.0f - _2450), _2450);
            _2461 = 0.0f;
            _2462 = 0.0f;
            _2463 = 0.0f;
            _2464 = 0.0f;
            _2465 = 0;
            [loop]
            do {
              _2466 = (float)((int)(_2465));
              _2467 = WaveReadLaneFirst(_36);
              // [sem: bindlessParameters_PostProcessUnderwater_load]
              _2474 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2467 < (uint)170000), _2467, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._blurStrength;
              _2475 = WaveReadLaneFirst(_2474);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
              _2478 = _2475 * ((rsqrt(dot(float2(_2456, _2457), float2(_2456, _2457))) * 0.06666667f) * _2466);
              _2483 = WaveReadLaneFirst(_36);
              // [sem: bindlessParameters_PostProcessUnderwater_load]
              _2490 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2483 < (uint)170000), _2483, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._blurDecay;
              _2491 = WaveReadLaneFirst(_2490);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
              _2494 = (pow(_2491, _2466));
              // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
              _2497 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_2478 * _2456)), (TEXCOORD.y - (_2478 * _2457))));
              _2507 = (pow(_2497.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
              _2508 = (pow(_2497.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
              _2509 = (pow(_2497.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
              _2534 = _2494 * 10000.0f;
              _2538 = (exp2(log2(max(0.0f, (_2507 + -0.8359375f)) / (18.851562f - (_2507 * 18.6875f))) * 6.277395f) * _2534) + _2461;
              _2539 = (exp2(log2(max(0.0f, (_2508 + -0.8359375f)) / (18.851562f - (_2508 * 18.6875f))) * 6.277395f) * _2534) + _2462;
              _2540 = (exp2(log2(max(0.0f, (_2509 + -0.8359375f)) / (18.851562f - (_2509 * 18.6875f))) * 6.277395f) * _2534) + _2463;
              _2541 = _2494 + _2464;
              _2542 = (int)(_2465) + (int)(1);
              if (!(_2542 == 16)) {
                _2461 = _2538;
                _2462 = _2539;
                _2463 = _2540;
                _2464 = _2541;
                _2465 = _2542;
                continue;
              }
              break;
              break;
            } while (true);
            _2545 = max(_2541, 0.0001f);
            _2550 = (_2538 / _2545);
            _2551 = (_2539 / _2545);
            _2552 = (_2540 / _2545);
            _2553 = 1.0f;  // [sem: expr_sat]
          } else {
            _2550 = 0.0f;
            _2551 = 0.0f;
            _2552 = 0.0f;
            _2553 = 1.0f;  // [sem: expr_sat]
          }
        }
      }
    }
  }
  _2554 = (uint)(SV_Position.y);
  _2556 = _etcParams.y;
  if (_2556 == 1.0f) {
    _2567 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _2554, 0)))).x) & 127)))) + 0.5f);
  } else {
    _2567 = _2553;
  }
  _2569 = _localToneMappingParams.w;
  _2570 = (_2569 > 0.0f);
  if (_2570) {
    _2573 = _exposure0.x;
    _2575 = _userImageAdjust.z;
    _2576 = _2575 * _2573;
    _2599 = _slopeParams.x;
    _2600 = _slopeParams.y;
    _2601 = _slopeParams.z;
    _2603 = _offsetParams.x;
    _2604 = _offsetParams.y;
    _2605 = _offsetParams.z;
    _2607 = _powerParams.x;
    _2608 = _powerParams.y;
    _2609 = _powerParams.z;
    _2625 = exp2(log2(max(0.0f, (((_2576 * max(0.0f, (((_2550 * 1.70505f) - (_2551 * 0.62179f)) - (_2552 * 0.08326f)))) * _2599) + _2603))) * _2607);
    _2626 = exp2(log2(max(0.0f, (((max(0.0f, (((_2551 * 1.1408f) - (_2550 * 0.13026f)) - (_2552 * 0.01055f))) * _2576) * _2600) + _2604))) * _2608);
    _2627 = exp2(log2(max(0.0f, (((max(0.0f, (((_2550 * -0.024f) - (_2551 * 0.12897f)) + (_2552 * 1.15297f))) * _2576) * _2601) + _2605))) * _2609);
    _2628 = _powerParams.w;
    _2629 = dot(float3(_2625, _2626, _2627), float3(0.212671f, 0.71516f, 0.072169f));
    _2636 = ((_2625 - _2629) * _2628) + _2629;
    _2637 = ((_2626 - _2629) * _2628) + _2629;
    _2638 = ((_2627 - _2629) * _2628) + _2629;
    _2657 = min(max(log2(mad(_2638, 0.079223745f, mad(_2637, 0.0784336f, (_2636 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _2658 = min(max(log2(mad(_2638, 0.07916613f, mad(_2637, 0.87846863f, (_2636 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _2659 = min(max(log2(mad(_2638, 0.879143f, mad(_2637, 0.0784336f, (_2636 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _2660 = _2657 * 0.060606062f;
    _2661 = _2658 * 0.060606062f;
    _2662 = _2659 * 0.060606062f;
    _2663 = _2660 * _2660;
    _2664 = _2661 * _2661;
    _2665 = _2662 * _2662;
    _2711 = min(0.0f, (-0.0f - (((_2657 * 0.0072181816f) + ((_2663 * 0.4298f) + (((_2663 * _2663) * ((31.96f - (_2657 * 2.4327273f)) + (_2663 * 15.5f))) - ((_2657 * 0.41624245f) * _2663)))) + -0.00232f)));
    _2712 = min(0.0f, (-0.0f - (((_2658 * 0.0072181816f) + ((_2664 * 0.4298f) + (((_2664 * _2664) * ((31.96f - (_2658 * 2.4327273f)) + (_2664 * 15.5f))) - ((_2658 * 0.41624245f) * _2664)))) + -0.00232f)));
    _2713 = min(0.0f, (-0.0f - (((_2659 * 0.0072181816f) + ((_2665 * 0.4298f) + (((_2665 * _2665) * ((31.96f - (_2659 * 2.4327273f)) + (_2665 * 15.5f))) - ((_2659 * 0.41624245f) * _2665)))) + -0.00232f)));
    _2714 = -0.0f - _2711;
    _2715 = -0.0f - _2712;
    _2716 = -0.0f - _2713;
    _2717 = dot(float3(_2714, _2715, _2716), float3(0.2126f, 0.7152f, 0.0722f));
    _2719 = _exposure2.x;
    _2721 = _nightToneParm;
    if (_2721 == 1) {
      _2725 = _time.w;
      _2734 = exp2(exp2(log2(abs((_2725 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _2735 = -0.79999995f / _2734;
      _2736 = -1.2f / _2734;
      _2737 = 0.20000005f / _2734;
      _2743 = saturate((_2719 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _2746 = saturate((_2719 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _2753 = (_2735 + 1.4f) + (_2746 * (-0.39999998f - _2735));
      _2754 = (_2736 + 1.6f) + (_2746 * (-0.6f - _2736));
      _2755 = (_2737 + 0.9f) + (_2746 * (0.5f - _2737));
      _2772 = (lerp(_2754, 1.2f, _2743));  // [sem: blended]
      _2773 = (lerp(_2753, 1.0f, _2743));  // [sem: blended]
      _2774 = (lerp(_2755, 1.4f, _2743));  // [sem: blended]
    } else {
      _2772 = ((saturate((_2719 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _2773 = 1.0f;  // [sem: blended]
      _2774 = 1.4f;  // [sem: blended]
    }
    _2784 = 1.0f - _2772;
    _2809 = ((exp2(log2(((saturate((_2711 * _2711) * _2714) * _2784) + _2772) * _2714) * _2773) - _2717) * _2774) + _2717;
    _2810 = ((exp2(log2(((saturate((_2712 * _2712) * _2715) * _2784) + _2772) * _2715) * _2773) - _2717) * _2774) + _2717;
    _2811 = ((exp2(log2(((saturate((_2713 * _2713) * _2716) * _2784) + _2772) * _2716) * _2773) - _2717) * _2774) + _2717;
    _2830 = saturate(exp2(log2(mad(_2811, -0.09902974f, mad(_2810, -0.09802088f, (_2809 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _2831 = saturate(exp2(log2(mad(_2811, -0.098961174f, mad(_2810, 1.1519032f, (_2809 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _2832 = saturate(exp2(log2(mad(_2811, 1.1510737f, mad(_2810, -0.09804345f, (_2809 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _2833 = _etcParams.z;
    if (_2833 == 0.0f) {
      _2836 = _etcParams.w;
      _2838 = 1.0f - abs(_2836);
      _2842 = saturate(_2836);  // [sem: _2836_sat]
      _2843 = (_2838 * _2830) + _2842;
      _2844 = (_2838 * _2831) + _2842;
      _2845 = (_2838 * _2832) + _2842;
      _2847 = _colorGradingParams.w;
      if (_2847 > 0.0f) {
        _2850 = saturate(_2847);  // [sem: _2847_sat]
        _2867 = (((max(0.0f, (1.0f - _2843)) - _2843) * _2850) + _2843);
        _2868 = (((max(0.0f, (1.0f - _2844)) - _2844) * _2850) + _2844);
        _2869 = (((max(0.0f, (1.0f - _2845)) - _2845) * _2850) + _2845);
      } else {
        _2867 = _2843;
        _2868 = _2844;
        _2869 = _2845;
      }
      _2870 = _userImageAdjust.x;
      _2871 = _userImageAdjust.y;
      _2875 = _2871 + 1.0f;
      _2879 = _2870 + 0.5f;
      _2880 = ((_2867 + -0.5f) * _2875) + _2879;
      _2881 = ((_2868 + -0.5f) * _2875) + _2879;
      _2882 = ((_2869 + -0.5f) * _2875) + _2879;
      _2884 = _colorBlind0.x;
      _2885 = _colorBlind0.y;
      _2886 = _colorBlind0.z;
      _2888 = _colorBlind1.x;
      _2889 = _colorBlind1.y;
      _2890 = _colorBlind1.z;
      _2892 = _colorBlind2.x;
      _2893 = _colorBlind2.y;
      _2894 = _colorBlind2.z;
      _2907 = _userImageAdjust.w;
      _2912 = 2.2f / ((min(max(_2907, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _2923 = exp2(log2(saturate(mad(_2886, _2882, mad(_2885, _2881, (_2884 * _2880))))) * _2912);
      _2924 = exp2(log2(saturate(mad(_2890, _2882, mad(_2889, _2881, (_2888 * _2880))))) * _2912);
      _2925 = exp2(log2(saturate(mad(_2894, _2882, mad(_2893, _2881, (_2892 * _2880))))) * _2912);
    } else {
      _2923 = _2830;
      _2924 = _2831;
      _2925 = _2832;
    }
  } else {
    _2923 = _2550;
    _2924 = _2551;
    _2925 = _2552;
  }
  if (_2556 > 1.0f) {
    _2934 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _2935 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _2939 = saturate(1.0f - (dot(float2(_2934, _2935), float2(_2934, _2935)) * saturate(_2556 + -1.0f)));  // [sem: expr_sat]
    _2944 = (_2939 * _2923);
    _2945 = (_2939 * _2924);
    _2946 = (_2939 * _2925);
  } else {
    _2944 = _2923;
    _2945 = _2924;
    _2946 = _2925;
  }
  _2947 = _etcParams.z;
  if (and(_2570, (_2947 > 0.0f))) {
    _2976 = select((_2944 <= 0.0031308f), (_2944 * 12.92f), (((pow(_2944, 0.41666666f)) * 1.055f) + -0.055f));
    _2977 = select((_2945 <= 0.0031308f), (_2945 * 12.92f), (((pow(_2945, 0.41666666f)) * 1.055f) + -0.055f));
    _2978 = select((_2946 <= 0.0031308f), (_2946 * 12.92f), (((pow(_2946, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _2976 = _2944;
    _2977 = _2945;
    _2978 = _2946;
  }
  if (!(!(_2556 >= 1.0f))) {
    _2982 = _viewDir.w;
    _2983 = (float)((uint)((uint)(_2554)));
    if (!(_2983 < _2982)) {
      _2987 = _screenSizeAndInvSize.y;
      if (!(_2983 >= (_2987 - _2982))) {
        _2992 = _2976;
        _2993 = _2977;
        _2994 = _2978;
      } else {
        _2992 = 0.0f;
        _2993 = 0.0f;
        _2994 = 0.0f;
      }
    } else {
      _2992 = 0.0f;
      _2993 = 0.0f;
      _2994 = 0.0f;
    }
  } else {
    _2992 = _2976;
    _2993 = _2977;
    _2994 = _2978;
  }
  _3004 = exp2(log2(_2992 * 0.0001f) * 0.15930176f);
  _3005 = exp2(log2(_2993 * 0.0001f) * 0.15930176f);
  _3006 = exp2(log2(_2994 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_3004 * 18.6875f) + 1.0f)) * ((_3004 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_3005 * 18.6875f) + 1.0f)) * ((_3005 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_3006 * 18.6875f) + 1.0f)) * ((_3006 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _2567;
  return SV_Target;
}
