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

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Reuses this shader's native SceneConstantBuffer time field, imports the shared tonemap declarations consumed by the material grading path, and begins suppressing the duplicate native exposure declaration.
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

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Begins suppressing native GlobalPushConstants because tonemap.hlsli provides the ABI-compatible live declaration consumed by the material grading path.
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

cbuffer __3__1__0__0__PostProcessSizeConstant : register(b1, space1) {
  float4 _srcTargetSizeAndInv : packoffset(c000.x);
  float4 _destTargetSizAndInv : packoffset(c001.x);
};

cbuffer __3__1__0__0__PostProcessMaterialIndex : register(b2, space1) {
  int _materialIndex : packoffset(c000.x);
  int _passIndex : packoffset(c000.y);
};

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Begins suppressing the native ColorBlindConstantBuffer because tonemap.hlsli provides the ABI-compatible live declaration used by the material grading path.
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b47, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of the native ColorBlindConstantBuffer so all following native declarations compile normally.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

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
  float _632;
  float _675;
  float _676;
  bool _710;
  float _711;
  float _721;
  float _752;
  float _753;
  float _754;
  float _847;
  float _859;
  float _860;
  float _861;
  float _2420;
  float _2421;
  float _2422;
  float _2470;
  float _2471;
  float _2472;
  float _2473;
  int _2474;
  float _2559;
  float _2560;
  float _2561;
  float _2562;
  float _2576;
  float _2781;
  float _2782;
  float _2783;
  float _2876;
  float _2877;
  float _2878;
  float _2932;
  float _2933;
  float _2934;
  float _2953;
  float _2954;
  float _2955;
  float _2985;
  float _2986;
  float _2987;
  float _3001;
  float _3002;
  float _3003;
  float _42;
  float _43;
  int _53;
  float _70;
  float _72;
  float _73;
  float _75;
  float _76;
  float _77;
  float _78;
  float _80;
  float _81;
  float _82;
  float _83;
  float _85;
  float _86;
  float _87;
  float _88;
  float _90;
  float _91;
  float _92;
  float _93;
  float _109;
  float _111;
  float _114;
  float _115;
  float _116;
  float _117;
  float _118;
  float _119;
  float _121;
  float _122;
  float _123;
  float _125;
  float _126;
  float _127;
  float _129;
  float _130;
  float _131;
  float _133;
  float _134;
  float _135;
  float _147;
  int _161;
  float _168;
  float _169;
  float4 _180;
  float _190;
  float _191;
  float _192;
  float _217;
  float _218;
  float _219;
  int _220;
  float _227;
  float _228;
  float _229;
  float _231;
  float _232;
  float _237;
  int _244;
  float _247;
  float _250;
  float _252;
  float _280;
  float _291;
  float4 _294;
  float _304;
  float _305;
  float _306;
  float _334;
  float4 _336;
  float _346;
  float _347;
  float _348;
  float4 _374;
  float _384;
  float _385;
  float _386;
  float _411;
  float4 _413;
  float _423;
  float _424;
  float _425;
  float4 _451;
  float _461;
  float _462;
  float _463;
  float _493;
  float _499;
  float _505;
  float _516;
  float _518;
  float _519;
  float _521;
  float _522;
  float _523;
  float _524;
  float _526;
  float _527;
  float _528;
  float _529;
  float _531;
  float _532;
  float _533;
  float _534;
  float _536;
  float _537;
  float _538;
  float _539;
  float _555;
  float _557;
  float _559;
  float _561;
  float _562;
  float _563;
  float _564;
  float _566;
  float _568;
  float _570;
  float _572;
  float _573;
  float _575;
  float _586;
  float _587;
  float _589;
  float _590;
  float _591;
  float _600;
  float _602;
  float _605;
  float _606;
  float _612;
  float _613;
  float _614;
  float _616;
  float _618;
  float _619;
  float _638;
  float _640;
  int _642;
  float _646;
  float _647;
  float _650;
  float _651;
  float _654;
  float _657;
  float _660;
  float _661;
  float _662;
  float _663;
  float _666;
  float _689;
  float _702;
  float _715;
  float _723;
  float _727;
  float _739;
  bool _740;
  float _743;
  float _746;
  float _747;
  float _749;
  float _750;
  float _756;
  float _758;
  float _762;
  float _766;
  float4 _769;
  float _784;
  float _786;
  float _787;
  float _789;
  float _790;
  float _791;
  float _792;
  float _794;
  float _795;
  float _796;
  float _797;
  float _799;
  float _800;
  float _801;
  float _802;
  float _804;
  float _805;
  float _806;
  float _807;
  float _823;
  float _828;
  float _829;
  float _830;
  float _831;
  float _832;
  float _833;
  float _835;
  float _842;
  float _850;
  float _853;
  float _854;
  float _856;
  float _857;
  float _862;
  float _863;
  float _864;
  float _866;
  float _867;
  float _868;
  float _870;
  float _871;
  float _872;
  float _874;
  float _875;
  float _876;
  float _878;
  float _879;
  float _880;
  float _892;
  float _897;
  float _898;
  bool _899;
  float _904;
  float _905;
  float _907;
  float _908;
  float _909;
  int _913;
  float _920;
  float _921;
  float _922;
  int _927;
  float _934;
  float _935;
  float4 _938;
  float _949;
  float _950;
  float _951;
  float _978;
  int _982;
  float _989;
  float _990;
  float _991;
  int _996;
  float _1003;
  float _1004;
  float _1007;
  float4 _1010;
  float _1021;
  float _1022;
  float _1023;
  float _1051;
  int _1056;
  float _1063;
  float _1064;
  float _1065;
  int _1070;
  float _1077;
  float _1078;
  float _1081;
  float4 _1084;
  float _1095;
  float _1096;
  float _1097;
  float _1125;
  int _1130;
  float _1137;
  float _1138;
  float _1139;
  int _1144;
  float _1151;
  float _1152;
  float _1155;
  float4 _1158;
  float _1169;
  float _1170;
  float _1171;
  float _1199;
  int _1204;
  float _1211;
  float _1212;
  float _1213;
  int _1218;
  float _1225;
  float _1226;
  float _1229;
  float4 _1232;
  float _1243;
  float _1244;
  float _1245;
  float _1273;
  int _1278;
  float _1285;
  float _1286;
  float _1287;
  int _1292;
  float _1299;
  float _1300;
  float _1303;
  float4 _1306;
  float _1317;
  float _1318;
  float _1319;
  float _1347;
  int _1352;
  float _1359;
  float _1360;
  float _1361;
  int _1366;
  float _1373;
  float _1374;
  float _1377;
  float4 _1380;
  float _1391;
  float _1392;
  float _1393;
  float _1421;
  int _1426;
  float _1433;
  float _1434;
  float _1435;
  int _1440;
  float _1447;
  float _1448;
  float _1451;
  float4 _1454;
  float _1465;
  float _1466;
  float _1467;
  float _1495;
  int _1500;
  float _1507;
  float _1508;
  float _1509;
  int _1514;
  float _1521;
  float _1522;
  float _1525;
  float4 _1528;
  float _1539;
  float _1540;
  float _1541;
  float _1569;
  int _1574;
  float _1581;
  float _1582;
  float _1583;
  int _1588;
  float _1595;
  float _1596;
  float _1599;
  float4 _1602;
  float _1613;
  float _1614;
  float _1615;
  float _1643;
  int _1648;
  float _1655;
  float _1656;
  float _1657;
  int _1662;
  float _1669;
  float _1670;
  float _1673;
  float4 _1676;
  float _1687;
  float _1688;
  float _1689;
  float _1717;
  int _1722;
  float _1729;
  float _1730;
  float _1731;
  int _1736;
  float _1743;
  float _1744;
  float _1747;
  float4 _1750;
  float _1761;
  float _1762;
  float _1763;
  float _1791;
  int _1796;
  float _1803;
  float _1804;
  float _1805;
  int _1810;
  float _1817;
  float _1818;
  float _1821;
  float4 _1824;
  float _1835;
  float _1836;
  float _1837;
  float _1865;
  int _1870;
  float _1877;
  float _1878;
  float _1879;
  int _1884;
  float _1891;
  float _1892;
  float _1895;
  float4 _1898;
  float _1909;
  float _1910;
  float _1911;
  float _1939;
  int _1944;
  float _1951;
  float _1952;
  float _1953;
  int _1958;
  float _1965;
  float _1966;
  float _1969;
  float4 _1972;
  float _1983;
  float _1984;
  float _1985;
  float _2013;
  int _2018;
  float _2025;
  float _2026;
  int _2031;
  float _2038;
  float _2039;
  float _2042;
  float4 _2045;
  float _2056;
  float _2057;
  float _2058;
  float _2086;
  float _2139;
  float _2140;
  float _2141;
  float _2142;
  float _2146;
  float _2150;
  int _2166;
  float _2173;
  float _2174;
  float _2179;
  float _2187;
  float4 _2190;
  float _2200;
  float _2201;
  float _2202;
  float _2230;
  float4 _2232;
  float _2242;
  float _2243;
  float _2244;
  float4 _2270;
  float _2280;
  float _2281;
  float _2282;
  float _2307;
  float4 _2309;
  float _2319;
  float _2320;
  float _2321;
  float4 _2347;
  float _2357;
  float _2358;
  float _2359;
  float _2407;
  float _2411;
  float _2414;
  float _2415;
  float _2417;
  float _2418;
  float _2423;
  float _2424;
  float _2425;
  float _2427;
  float _2428;
  float _2429;
  float _2431;
  float _2432;
  float _2433;
  float _2435;
  float _2436;
  float _2437;
  float _2439;
  float _2440;
  float _2441;
  float _2453;
  float _2458;
  float _2459;
  bool _2460;
  float _2465;
  float _2466;
  float _2475;
  int _2476;
  float _2483;
  float _2484;
  float _2487;
  int _2492;
  float _2499;
  float _2500;
  float _2503;
  float4 _2506;
  float _2516;
  float _2517;
  float _2518;
  float _2543;
  float _2547;
  float _2548;
  float _2549;
  float _2550;
  int _2551;
  float _2554;
  uint _2563;
  float _2565;
  float _2578;
  bool _2579;
  float _2582;
  float _2584;
  float _2585;
  float _2608;
  float _2609;
  float _2610;
  float _2612;
  float _2613;
  float _2614;
  float _2616;
  float _2617;
  float _2618;
  float _2634;
  float _2635;
  float _2636;
  float _2637;
  float _2638;
  float _2645;
  float _2646;
  float _2647;
  float _2666;
  float _2667;
  float _2668;
  float _2669;
  float _2670;
  float _2671;
  float _2672;
  float _2673;
  float _2674;
  float _2720;
  float _2721;
  float _2722;
  float _2723;
  float _2724;
  float _2725;
  float _2726;
  float _2728;
  int _2730;
  float _2734;
  float _2743;
  float _2744;
  float _2745;
  float _2746;
  float _2752;
  float _2755;
  float _2762;
  float _2763;
  float _2764;
  float _2793;
  float _2818;
  float _2819;
  float _2820;
  float _2839;
  float _2840;
  float _2841;
  float _2842;
  float _2845;
  float _2847;
  float _2851;
  float _2852;
  float _2853;
  float _2854;
  float _2856;
  float _2859;
  float _2879;
  float _2880;
  float _2884;
  float _2888;
  float _2889;
  float _2890;
  float _2891;
  float _2893;
  float _2894;
  float _2895;
  float _2897;
  float _2898;
  float _2899;
  float _2901;
  float _2902;
  float _2903;
  float _2916;
  float _2921;
  float _2943;
  float _2944;
  float _2948;
  float _2956;
  float _2991;
  float _2992;
  float _2996;
  float _3013;
  float _3014;
  float _3015;
  int __loop_jump_target = -1;
  _36 = _materialIndex;
  _38 = _passIndex;
  if (_38 == 0) {
    _42 = _bufferSizeAndInvSize.x;
    _43 = _bufferSizeAndInvSize.y;
    _53 = (((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_42 * TEXCOORD.x) + -0.5f))), ((int)((uint)((_43 * TEXCOORD.y) + -0.5f))), 0)))).x) & 127;
    if (and((_53 != 107), (!or(((uint)((int)(_53) + (int)(-27)) < (uint)2), or((_53 == 26), ((uint)((int)(_53) + (int)(-105)) < (uint)2)))))) {
      _70 = (TEXCOORD.x * 2.0f) + -1.0f;
      _72 = 1.0f - (TEXCOORD.y * 2.0f);
      _73 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
      _75 = _invViewProj[0].x;
      _76 = _invViewProj[1].x;
      _77 = _invViewProj[2].x;
      _78 = _invViewProj[3].x;
      _80 = _invViewProj[0].y;
      _81 = _invViewProj[1].y;
      _82 = _invViewProj[2].y;
      _83 = _invViewProj[3].y;
      _85 = _invViewProj[0].z;
      _86 = _invViewProj[1].z;
      _87 = _invViewProj[2].z;
      _88 = _invViewProj[3].z;
      _90 = _invViewProj[0].w;
      _91 = _invViewProj[1].w;
      _92 = _invViewProj[2].w;
      _93 = _invViewProj[3].w;
      _109 = mad(_88, _73, mad(_83, _72, (_78 * _70))) + _93;
      _111 = (mad(_86, _73, mad(_81, _72, (_76 * _70))) + _91) / _109;
      _114 = _viewPos.x;
      _115 = _viewPos.y;
      _116 = _viewPos.z;
      _117 = ((mad(_85, _73, mad(_80, _72, (_75 * _70))) + _90) / _109) - _114;
      _118 = _111 - _115;
      _119 = ((mad(_87, _73, mad(_82, _72, (_77 * _70))) + _92) / _109) - _116;
      _121 = _waterReadbackViewProjRelative[0].x;
      _122 = _waterReadbackViewProjRelative[1].x;
      _123 = _waterReadbackViewProjRelative[3].x;
      _125 = _waterReadbackViewProjRelative[0].y;
      _126 = _waterReadbackViewProjRelative[1].y;
      _127 = _waterReadbackViewProjRelative[3].y;
      _129 = _waterReadbackViewProjRelative[0].z;
      _130 = _waterReadbackViewProjRelative[1].z;
      _131 = _waterReadbackViewProjRelative[3].z;
      _133 = _waterReadbackViewProjRelative[0].w;
      _134 = _waterReadbackViewProjRelative[1].w;
      _135 = _waterReadbackViewProjRelative[3].w;
      _147 = mad(_131, _119, mad(_127, _118, (_123 * _117))) + _135;
      if (abs(_111 - ((__3__36__0__0__g_waterReadbackHeight.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((((mad(_129, _119, mad(_125, _118, (_121 * _117))) + _133) / _147) * 0.5f) + 0.5f), (0.5f - (((mad(_130, _119, mad(_126, _118, (_122 * _117))) + _134) / _147) * 0.5f))), 0.0f)).x)) < 2.0f) {
        _161 = WaveReadLaneFirst(_36);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _168 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_161 < (uint)170000), _161, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._surfaceEdgeWidth;
        _169 = WaveReadLaneFirst(_168);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _180 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _190 = (pow(_180.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _191 = (pow(_180.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _192 = (pow(_180.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _217 = exp2(log2(max(0.0f, (_190 + -0.8359375f)) / (18.851562f - (_190 * 18.6875f))) * 6.277395f) * 10000.0f;
        _218 = exp2(log2(max(0.0f, (_191 + -0.8359375f)) / (18.851562f - (_191 * 18.6875f))) * 6.277395f) * 10000.0f;
        _219 = exp2(log2(max(0.0f, (_192 + -0.8359375f)) / (18.851562f - (_192 * 18.6875f))) * 6.277395f) * 10000.0f;
        _220 = WaveReadLaneFirst(_36);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _227 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_220 < (uint)170000), _220, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._lightThreshHold;
        _228 = WaveReadLaneFirst(_227);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _229 = dot(float3(_217, _218, _219), float3(0.2126f, 0.7152f, 0.0722f));
        _231 = (_228 * 0.75f) + 1e-05f;
        _232 = _229 - _228;
        _237 = saturate((_232 + _231) / ((_228 * 1.5f) + 2e-05f));  // [sem: expr_sat]
        _244 = _scatteringAlbedo;
        _247 = (float)((uint)((uint)(((uint)((uint)(_244)) >> 16) & 255)));
        _250 = (float)((uint)((uint)(((uint)((uint)(_244)) >> 8) & 255)));
        _252 = (float)((uint)((uint)(_244 & 255)));
        _280 = (max(_232, ((_237 * _237) * _231)) / max(_229, 1e-05f)) * saturate(min(min(TEXCOORD.x, (1.0f - TEXCOORD.x)), min(TEXCOORD.y, (1.0f - TEXCOORD.y))) / max(_169, 0.001f));
        _2559 = ((_280 * _217) * select(((_247 * 0.003921569f) < 0.04045f), (_247 * 0.000303527f), exp2(log2((_247 * 0.003717127f) + 0.052132703f) * 2.4f)));
        _2560 = ((_280 * _218) * select(((_250 * 0.003921569f) < 0.04045f), (_250 * 0.000303527f), exp2(log2((_250 * 0.003717127f) + 0.052132703f) * 2.4f)));
        _2561 = ((_280 * _219) * select(((_252 * 0.003921569f) < 0.04045f), (_252 * 0.000303527f), exp2(log2((_252 * 0.003717127f) + 0.052132703f) * 2.4f)));
        _2562 = 1.0f;  // [sem: expr_sat]
      } else {
        _2559 = 0.0f;
        _2560 = 0.0f;
        _2561 = 0.0f;
        _2562 = 1.0f;  // [sem: expr_sat]
      }
    } else {
      _2559 = 0.0f;
      _2560 = 0.0f;
      _2561 = 0.0f;
      _2562 = 1.0f;  // [sem: expr_sat]
    }
  } else {
    if (_38 == 1) {
      _291 = _srcTargetSizeAndInv.z;
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _294 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
      _304 = (pow(_294.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _305 = (pow(_294.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _306 = (pow(_294.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _334 = _291 * 1.3846154f;
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _336 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_334 + TEXCOORD.x), TEXCOORD.y));
      _346 = (pow(_336.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _347 = (pow(_336.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _348 = (pow(_336.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _374 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _334), TEXCOORD.y));
      _384 = (pow(_374.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _385 = (pow(_374.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _386 = (pow(_374.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _411 = _291 * 3.2307692f;
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _413 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_411 + TEXCOORD.x), TEXCOORD.y));
      _423 = (pow(_413.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _424 = (pow(_413.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _425 = (pow(_413.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _451 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _411), TEXCOORD.y));
      _461 = (pow(_451.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _462 = (pow(_451.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _463 = (pow(_451.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _493 = (((exp2(log2(max(0.0f, (_384 + -0.8359375f)) / (18.851562f - (_384 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_346 + -0.8359375f)) / (18.851562f - (_346 * 18.6875f))) * 6.277395f)) * 3162.1624f) + (exp2(log2(max(0.0f, (_304 + -0.8359375f)) / (18.851562f - (_304 * 18.6875f))) * 6.277395f) * 2270.2703f)) + ((exp2(log2(max(0.0f, (_461 + -0.8359375f)) / (18.851562f - (_461 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_423 + -0.8359375f)) / (18.851562f - (_423 * 18.6875f))) * 6.277395f)) * 702.7027f);
      _499 = (((exp2(log2(max(0.0f, (_385 + -0.8359375f)) / (18.851562f - (_385 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_347 + -0.8359375f)) / (18.851562f - (_347 * 18.6875f))) * 6.277395f)) * 3162.1624f) + (exp2(log2(max(0.0f, (_305 + -0.8359375f)) / (18.851562f - (_305 * 18.6875f))) * 6.277395f) * 2270.2703f)) + ((exp2(log2(max(0.0f, (_462 + -0.8359375f)) / (18.851562f - (_462 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_424 + -0.8359375f)) / (18.851562f - (_424 * 18.6875f))) * 6.277395f)) * 702.7027f);
      _505 = (((exp2(log2(max(0.0f, (_386 + -0.8359375f)) / (18.851562f - (_386 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_348 + -0.8359375f)) / (18.851562f - (_348 * 18.6875f))) * 6.277395f)) * 3162.1624f) + (exp2(log2(max(0.0f, (_306 + -0.8359375f)) / (18.851562f - (_306 * 18.6875f))) * 6.277395f) * 2270.2703f)) + ((exp2(log2(max(0.0f, (_463 + -0.8359375f)) / (18.851562f - (_463 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_425 + -0.8359375f)) / (18.851562f - (_425 * 18.6875f))) * 6.277395f)) * 702.7027f);
      if (and((TEXCOORD.x == saturate(TEXCOORD.x)), (TEXCOORD.y == saturate(TEXCOORD.y)))) {
        _516 = (TEXCOORD.x * 2.0f) + -1.0f;
        _518 = 1.0f - (TEXCOORD.y * 2.0f);
        _519 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
        _521 = _invViewProj[0].x;
        _522 = _invViewProj[1].x;
        _523 = _invViewProj[2].x;
        _524 = _invViewProj[3].x;
        _526 = _invViewProj[0].y;
        _527 = _invViewProj[1].y;
        _528 = _invViewProj[2].y;
        _529 = _invViewProj[3].y;
        _531 = _invViewProj[0].z;
        _532 = _invViewProj[1].z;
        _533 = _invViewProj[2].z;
        _534 = _invViewProj[3].z;
        _536 = _invViewProj[0].w;
        _537 = _invViewProj[1].w;
        _538 = _invViewProj[2].w;
        _539 = _invViewProj[3].w;
        _555 = mad(_534, _519, mad(_529, _518, (_524 * _516))) + _539;
        _557 = (mad(_532, _519, mad(_527, _518, (_522 * _516))) + _537) / _555;
        _559 = _557 + 0.1f;
        _561 = _viewPos.x;
        _562 = _viewPos.y;
        _563 = _viewPos.z;
        _564 = ((mad(_531, _519, mad(_526, _518, (_521 * _516))) + _536) / _555) - _561;
        _566 = ((mad(_533, _519, mad(_528, _518, (_523 * _516))) + _538) / _555) - _563;
        _568 = _waterDepthFieldSize.x;
        _570 = (_568 + -1.0f) * 0.5f;
        _572 = _waterDepthMinMax.z;
        _573 = abs(_564);
        _575 = abs(_566);
        if (and(and(((_573 - _570) < 0.0f), (((1.0f - _572) + abs(_559 - _562)) < 0.0f)), ((_575 - _570) < 0.0f))) {
          _586 = _waterDepthFieldSize.z;
          _587 = _waterDepthFieldSize.w;
          _589 = _587 * _566;
          _590 = (_586 * _564) + 0.5f;
          _591 = _589 + 0.5f;
          if (!or((_591 >= 1.0f), or((_591 <= 0.0f), or((_590 <= 0.0f), (_590 >= 1.0f))))) {
            _600 = 0.5f - _589;
            // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
            _602 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_590, _600), 0.0f);
            _605 = _waterDepthDetailFieldSize.x;
            _606 = _waterDepthDetailFieldSize.y;
            _612 = _waterDepthMinMax.y;
            _613 = _waterDepthMinMax.x;
            _614 = _612 - _613;
            _616 = (_562 + _572) - _613;
            if (and((_573 < (_605 * 0.5f)), (_575 < (_606 * 0.5f)))) {
              _618 = _waterDepthDetailFieldSize.z;
              _619 = _waterDepthDetailFieldSize.w;
              _632 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_618 * _564) + 0.5f), (0.5f - (_619 * _566))), 0.0f)).x);
            } else {
              _632 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_590, _600), 0.0f)).x);
            }
            _638 = select((_632 < 1.0f), (_616 - (_632 * _614)), -10000.0f);
            _640 = select((_602.x < 1.0f), (_616 - (_614 * _602.x)), -10000.0f);
            _642 = _isAirPocketRendered;
            if (!(_642 == 0)) {
              _646 = _airPocketDepthFieldSize.z;
              _647 = _airPocketDepthFieldSize.w;
              _650 = (_646 * _564) + 0.5f;
              _651 = 0.5f - (_647 * _566);
              // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
              _654 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_650, _651), 0.0f);
              // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
              _657 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_650, _651), 0.0f);
              _660 = _airPocketDepthMinMax.z;
              _661 = _airPocketDepthMinMax.y;
              _662 = _airPocketDepthMinMax.x;
              _663 = _661 - _662;
              _666 = (_660 + _562) - _662;
              _675 = select((_654.x < 1.0f), (_666 - (_663 * _654.x)), -10000.0f);
              _676 = select((_657.x < 1.0f), (_666 - (_663 * _657.x)), -10000.0f);
            } else {
              _675 = -10000.0f;
              _676 = -10000.0f;
            }
            if (and(and((_559 >= _640), (_559 < _638)), or((_559 > _675), (_559 < _676)))) {
              _689 = select((_676 < _640), 0.0f, 1.0f) * select((_638 < _675), 0.0f, 1.0f);
              _702 = (_689 * ((_676 - _638) + (select((_559 < _675), 0.0f, 1.0f) * (_638 - _676)))) + _638;
              _710 = true;
              _711 = ((_559 - _702) - (((select((_638 < _676), 0.0f, 1.0f) * select((_675 < _638), 0.0f, 1.0f)) * (1.0f - _689)) * (_676 - _702)));
            } else {
              _710 = false;
              _711 = 0.0f;
            }
          } else {
            _710 = false;
            _711 = 0.0f;
          }
        } else {
          _710 = false;
          _711 = 0.0f;
        }
        if (_710) {
          _715 = saturate(abs(_711) * 1.3333334f);  // [sem: expr_sat]
          _721 = ((_715 * _715) * (3.0f - (_715 * 2.0f)));
        } else {
          _721 = 0.0f;
        }
        _723 = _seaBaseline;
        _727 = saturate(abs(_557 - _723) * 0.6666667f);  // [sem: expr_sat]
        _2559 = _493;
        _2560 = _499;
        _2561 = _505;
        _2562 = saturate(max(_721, (1.0f - ((_727 * _727) * (3.0f - (_727 * 2.0f))))));  // [sem: expr_sat]
      } else {
        _2559 = _493;
        _2560 = _499;
        _2561 = _505;
        _2562 = 0.0f;  // [sem: expr_sat]
      }
    } else {
      if (_38 == 2) {
        _739 = _sunDirection.y;
        _740 = (_739 > 0.0f);
        bool __branch_chain_737;
        if (_740) {
          __branch_chain_737 = true;
        } else {
          _743 = _moonDirection.y;
          if (_739 > _743) {
            __branch_chain_737 = true;
          } else {
            __branch_chain_737 = false;
          }
        }
        if (__branch_chain_737) {
          _746 = _sunDirection.x;
          _747 = _sunDirection.z;
          _752 = _746;
          _753 = _739;
          _754 = _747;
        } else {
          _749 = _moonDirection.x;
          _750 = _moonDirection.z;
          _752 = _749;
          _753 = _743;
          _754 = _750;
        }
        _756 = rsqrt(dot(float3(_752, _753, _754), float3(_752, _753, _754)));  // [sem: invLength]
        _758 = _756 * _753;
        _762 = saturate((_758 + -0.08f) * 3.7037039f);  // [sem: expr_sat]
        _766 = (_762 * _762) * (3.0f - (_762 * 2.0f));
        // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
        _769 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));
        if (!(_769.w <= 0.0f)) {
          if (and((TEXCOORD.x == saturate(TEXCOORD.x)), (TEXCOORD.y == saturate(TEXCOORD.y)))) {
            _784 = (TEXCOORD.x * 2.0f) + -1.0f;
            _786 = 1.0f - (TEXCOORD.y * 2.0f);
            _787 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
            _789 = _invViewProj[0].x;
            _790 = _invViewProj[1].x;
            _791 = _invViewProj[2].x;
            _792 = _invViewProj[3].x;
            _794 = _invViewProj[0].y;
            _795 = _invViewProj[1].y;
            _796 = _invViewProj[2].y;
            _797 = _invViewProj[3].y;
            _799 = _invViewProj[0].z;
            _800 = _invViewProj[1].z;
            _801 = _invViewProj[2].z;
            _802 = _invViewProj[3].z;
            _804 = _invViewProj[0].w;
            _805 = _invViewProj[1].w;
            _806 = _invViewProj[2].w;
            _807 = _invViewProj[3].w;
            _823 = mad(_802, _787, mad(_797, _786, (_792 * _784))) + _807;
            _828 = _viewPos.x;
            _829 = _viewPos.y;
            _830 = _viewPos.z;
            _831 = ((mad(_799, _787, mad(_794, _786, (_789 * _784))) + _804) / _823) - _828;
            _832 = ((mad(_800, _787, mad(_795, _786, (_790 * _784))) + _805) / _823) - _829;
            _833 = ((mad(_801, _787, mad(_796, _786, (_791 * _784))) + _806) / _823) - _830;
            _835 = rsqrt(dot(float3(_831, _832, _833), float3(_831, _832, _833)));  // [sem: invLength]
            // [sem: expr_sat]
            _842 = saturate((dot(float3((_831 * _835), (_832 * _835), (_833 * _835)), float3((_756 * _752), _758, (_756 * _754))) * 0.5f) + 0.5f);
            _847 = (((_842 * _842) * 0.75f) + 0.5f);
          } else {
            _847 = 0.0f;
          }
          bool __branch_chain_846;
          if (_740) {
            __branch_chain_846 = true;
          } else {
            _850 = _moonDirection.y;
            if (_739 > _850) {
              __branch_chain_846 = true;
            } else {
              __branch_chain_846 = false;
            }
          }
          if (__branch_chain_846) {
            _853 = _sunDirection.x;
            _854 = _sunDirection.z;
            _859 = _853;
            _860 = _739;
            _861 = _854;
          } else {
            _856 = _moonDirection.x;
            _857 = _moonDirection.z;
            _859 = _856;
            _860 = _850;
            _861 = _857;
          }
          _862 = _859 * 10000.0f;
          _863 = _860 * 10000.0f;
          _864 = _861 * 10000.0f;
          _866 = _viewProjRelative[0].x;
          _867 = _viewProjRelative[1].x;
          _868 = _viewProjRelative[3].x;
          _870 = _viewProjRelative[0].y;
          _871 = _viewProjRelative[1].y;
          _872 = _viewProjRelative[3].y;
          _874 = _viewProjRelative[0].z;
          _875 = _viewProjRelative[1].z;
          _876 = _viewProjRelative[3].z;
          _878 = _viewProjRelative[0].w;
          _879 = _viewProjRelative[1].w;
          _880 = _viewProjRelative[3].w;
          _892 = mad(_876, _864, mad(_872, _863, (_868 * _862))) + _880;
          _897 = (((mad(_874, _864, mad(_870, _863, (_866 * _862))) + _878) / _892) * 0.5f) + 0.5f;
          _898 = 0.5f - (((mad(_875, _864, mad(_871, _863, (_867 * _862))) + _879) / _892) * 0.5f);
          _899 = (_892 <= 0.0f);
          _904 = TEXCOORD.x - select(_899, (-0.0f - _897), _897);
          _905 = TEXCOORD.y - select(_899, (-0.0f - _898), _898);
          _907 = rsqrt(dot(float2(_904, _905), float2(_904, _905)));  // [sem: invLength]
          _908 = _904 * _907;
          _909 = _905 * _907;
          _913 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _920 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_913 < (uint)170000), _913, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _921 = WaveReadLaneFirst(_920);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _922 = _921 * (pow(0.0f, 1.1f));
          _927 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _934 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_927 < (uint)170000), _927, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _935 = WaveReadLaneFirst(_934);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _938 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_922 * _908)), (TEXCOORD.y - (_922 * _909))));
          _949 = (pow(_938.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _950 = (pow(_938.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _951 = (pow(_938.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _978 = ((_938.w - _769.w) * 0.35f) + _769.w;
          _982 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _989 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_982 < (uint)170000), _982, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _990 = WaveReadLaneFirst(_989);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _991 = _990 * 0.05085101f;
          _996 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1003 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_996 < (uint)170000), _996, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1004 = WaveReadLaneFirst(_1003);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1007 = (pow(_1004, 0.9f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1010 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_991 * _908)), (TEXCOORD.y - (_991 * _909))));
          _1021 = (pow(_1010.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1022 = (pow(_1010.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1023 = (pow(_1010.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1051 = (lerp(_769.w, _1010.w, 0.35f)) * _1007;  // [sem: blended]
          _1056 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1063 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1056 < (uint)170000), _1056, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1064 = WaveReadLaneFirst(_1063);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1065 = _1064 * 0.10900152f;
          _1070 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1077 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1070 < (uint)170000), _1070, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1078 = WaveReadLaneFirst(_1077);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1081 = (pow(_1078, 1.8f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1084 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1065 * _908)), (TEXCOORD.y - (_1065 * _909))));
          _1095 = (pow(_1084.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1096 = (pow(_1084.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1097 = (pow(_1084.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1125 = (lerp(_769.w, _1084.w, 0.35f)) * _1081;  // [sem: blended]
          _1130 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1137 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1130 < (uint)170000), _1130, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1138 = WaveReadLaneFirst(_1137);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1139 = _1138 * 0.170268f;
          _1144 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1151 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1144 < (uint)170000), _1144, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1152 = WaveReadLaneFirst(_1151);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1155 = (pow(_1152, 2.6999998f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1158 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1139 * _908)), (TEXCOORD.y - (_1139 * _909))));
          _1169 = (pow(_1158.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1170 = (pow(_1158.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1171 = (pow(_1158.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1199 = (lerp(_769.w, _1158.w, 0.35f)) * _1155;  // [sem: blended]
          _1204 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1211 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1204 < (uint)170000), _1204, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1212 = WaveReadLaneFirst(_1211);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1213 = _1212 * 0.2336499f;
          _1218 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1225 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1218 < (uint)170000), _1218, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1226 = WaveReadLaneFirst(_1225);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1229 = (pow(_1226, 3.6f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1232 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1213 * _908)), (TEXCOORD.y - (_1213 * _909))));
          _1243 = (pow(_1232.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1244 = (pow(_1232.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1245 = (pow(_1232.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1273 = (lerp(_769.w, _1232.w, 0.35f)) * _1229;  // [sem: blended]
          _1278 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1285 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1278 < (uint)170000), _1278, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1286 = WaveReadLaneFirst(_1285);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1287 = _1286 * 0.29865283f;
          _1292 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1299 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1292 < (uint)170000), _1292, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1300 = WaveReadLaneFirst(_1299);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1303 = (pow(_1300, 4.5f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1306 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1287 * _908)), (TEXCOORD.y - (_1287 * _909))));
          _1317 = (pow(_1306.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1318 = (pow(_1306.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1319 = (pow(_1306.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1347 = (lerp(_769.w, _1306.w, 0.35f)) * _1303;  // [sem: blended]
          _1352 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1359 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1352 < (uint)170000), _1352, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1360 = WaveReadLaneFirst(_1359);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1361 = _1360 * 0.36497742f;
          _1366 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1373 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1366 < (uint)170000), _1366, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1374 = WaveReadLaneFirst(_1373);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1377 = (pow(_1374, 5.3999996f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1380 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1361 * _908)), (TEXCOORD.y - (_1361 * _909))));
          _1391 = (pow(_1380.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1392 = (pow(_1380.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1393 = (pow(_1380.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1421 = (lerp(_769.w, _1380.w, 0.35f)) * _1377;  // [sem: blended]
          _1426 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1433 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1426 < (uint)170000), _1426, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1434 = WaveReadLaneFirst(_1433);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1435 = _1434 * 0.43242165f;
          _1440 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1447 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1440 < (uint)170000), _1440, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1448 = WaveReadLaneFirst(_1447);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1451 = (pow(_1448, 6.2999997f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1454 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1435 * _908)), (TEXCOORD.y - (_1435 * _909))));
          _1465 = (pow(_1454.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1466 = (pow(_1454.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1467 = (pow(_1454.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1495 = (lerp(_769.w, _1454.w, 0.35f)) * _1451;  // [sem: blended]
          _1500 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1507 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1500 < (uint)170000), _1500, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1508 = WaveReadLaneFirst(_1507);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1509 = _1508 * 0.50083953f;
          _1514 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1521 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1514 < (uint)170000), _1514, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1522 = WaveReadLaneFirst(_1521);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1525 = (pow(_1522, 7.2f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1528 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1509 * _908)), (TEXCOORD.y - (_1509 * _909))));
          _1539 = (pow(_1528.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1540 = (pow(_1528.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1541 = (pow(_1528.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1569 = (lerp(_769.w, _1528.w, 0.35f)) * _1525;  // [sem: blended]
          _1574 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1581 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1574 < (uint)170000), _1574, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1582 = WaveReadLaneFirst(_1581);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1583 = _1582 * 0.57012016f;
          _1588 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1595 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1588 < (uint)170000), _1588, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1596 = WaveReadLaneFirst(_1595);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1599 = (pow(_1596, 8.099999f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1602 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1583 * _908)), (TEXCOORD.y - (_1583 * _909))));
          _1613 = (pow(_1602.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1614 = (pow(_1602.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1615 = (pow(_1602.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1643 = (lerp(_769.w, _1602.w, 0.35f)) * _1599;  // [sem: blended]
          _1648 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1655 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1648 < (uint)170000), _1648, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1656 = WaveReadLaneFirst(_1655);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1657 = _1656 * 0.64017636f;
          _1662 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1669 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1662 < (uint)170000), _1662, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1670 = WaveReadLaneFirst(_1669);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1673 = (pow(_1670, 9.0f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1676 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1657 * _908)), (TEXCOORD.y - (_1657 * _909))));
          _1687 = (pow(_1676.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1688 = (pow(_1676.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1689 = (pow(_1676.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1717 = (lerp(_769.w, _1676.w, 0.35f)) * _1673;  // [sem: blended]
          _1722 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1729 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1722 < (uint)170000), _1722, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1730 = WaveReadLaneFirst(_1729);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1731 = _1730 * 0.71093774f;
          _1736 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1743 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1736 < (uint)170000), _1736, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1744 = WaveReadLaneFirst(_1743);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1747 = (pow(_1744, 9.9f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1750 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1731 * _908)), (TEXCOORD.y - (_1731 * _909))));
          _1761 = (pow(_1750.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1762 = (pow(_1750.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1763 = (pow(_1750.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1791 = (lerp(_769.w, _1750.w, 0.35f)) * _1747;  // [sem: blended]
          _1796 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1803 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1796 < (uint)170000), _1796, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1804 = WaveReadLaneFirst(_1803);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1805 = _1804 * 0.7823462f;
          _1810 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1817 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1810 < (uint)170000), _1810, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1818 = WaveReadLaneFirst(_1817);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1821 = (pow(_1818, 10.799999f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1824 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1805 * _908)), (TEXCOORD.y - (_1805 * _909))));
          _1835 = (pow(_1824.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1836 = (pow(_1824.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1837 = (pow(_1824.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1865 = (lerp(_769.w, _1824.w, 0.35f)) * _1821;  // [sem: blended]
          _1870 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1877 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1870 < (uint)170000), _1870, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1878 = WaveReadLaneFirst(_1877);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1879 = _1878 * 0.8543529f;
          _1884 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1891 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1884 < (uint)170000), _1884, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1892 = WaveReadLaneFirst(_1891);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1895 = (pow(_1892, 11.7f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1898 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1879 * _908)), (TEXCOORD.y - (_1879 * _909))));
          _1909 = (pow(_1898.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1910 = (pow(_1898.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1911 = (pow(_1898.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1939 = (lerp(_769.w, _1898.w, 0.35f)) * _1895;  // [sem: blended]
          _1944 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1951 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1944 < (uint)170000), _1944, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _1952 = WaveReadLaneFirst(_1951);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1953 = _1952 * 0.9269162f;
          _1958 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _1965 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1958 < (uint)170000), _1958, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _1966 = WaveReadLaneFirst(_1965);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _1969 = (pow(_1966, 12.599999f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1972 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_1953 * _908)), (TEXCOORD.y - (_1953 * _909))));
          _1983 = (pow(_1972.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1984 = (pow(_1972.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1985 = (pow(_1972.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2013 = (lerp(_769.w, _1972.w, 0.35f)) * _1969;  // [sem: blended]
          _2018 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _2025 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2018 < (uint)170000), _2018, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftStretchLength;
          _2026 = WaveReadLaneFirst(_2025);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _2031 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _2038 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2031 < (uint)170000), _2031, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftDecay;
          _2039 = WaveReadLaneFirst(_2038);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _2042 = (pow(_2039, 13.5f));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _2045 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_2026 * _908)), (TEXCOORD.y - (_2026 * _909))));
          _2056 = (pow(_2045.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2057 = (pow(_2045.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2058 = (pow(_2045.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2086 = (lerp(_769.w, _2045.w, 0.35f)) * _2042;  // [sem: blended]
          _2139 = max((((((((((((((((_1007 + 1.0f) + _1081) + _1155) + _1229) + _1303) + _1377) + _1451) + _1525) + _1599) + _1673) + _1747) + _1821) + _1895) + _1969) + _2042), 0.0001f);
          _2140 = (((((((((((((((((exp2(log2(max(0.0f, (_1021 + -0.8359375f)) / (18.851562f - (_1021 * 18.6875f))) * 6.277395f) * _1051) + (exp2(log2(max(0.0f, (_949 + -0.8359375f)) / (18.851562f - (_949 * 18.6875f))) * 6.277395f) * _978)) + (exp2(log2(max(0.0f, (_1095 + -0.8359375f)) / (18.851562f - (_1095 * 18.6875f))) * 6.277395f) * _1125)) + (exp2(log2(max(0.0f, (_1169 + -0.8359375f)) / (18.851562f - (_1169 * 18.6875f))) * 6.277395f) * _1199)) + (exp2(log2(max(0.0f, (_1243 + -0.8359375f)) / (18.851562f - (_1243 * 18.6875f))) * 6.277395f) * _1273)) + (exp2(log2(max(0.0f, (_1317 + -0.8359375f)) / (18.851562f - (_1317 * 18.6875f))) * 6.277395f) * _1347)) + (exp2(log2(max(0.0f, (_1391 + -0.8359375f)) / (18.851562f - (_1391 * 18.6875f))) * 6.277395f) * _1421)) + (exp2(log2(max(0.0f, (_1465 + -0.8359375f)) / (18.851562f - (_1465 * 18.6875f))) * 6.277395f) * _1495)) + (exp2(log2(max(0.0f, (_1539 + -0.8359375f)) / (18.851562f - (_1539 * 18.6875f))) * 6.277395f) * _1569)) + (exp2(log2(max(0.0f, (_1613 + -0.8359375f)) / (18.851562f - (_1613 * 18.6875f))) * 6.277395f) * _1643)) + (exp2(log2(max(0.0f, (_1687 + -0.8359375f)) / (18.851562f - (_1687 * 18.6875f))) * 6.277395f) * _1717)) + (exp2(log2(max(0.0f, (_1761 + -0.8359375f)) / (18.851562f - (_1761 * 18.6875f))) * 6.277395f) * _1791)) + (exp2(log2(max(0.0f, (_1835 + -0.8359375f)) / (18.851562f - (_1835 * 18.6875f))) * 6.277395f) * _1865)) + (exp2(log2(max(0.0f, (_1909 + -0.8359375f)) / (18.851562f - (_1909 * 18.6875f))) * 6.277395f) * _1939)) + (exp2(log2(max(0.0f, (_1983 + -0.8359375f)) / (18.851562f - (_1983 * 18.6875f))) * 6.277395f) * _2013)) + (exp2(log2(max(0.0f, (_2056 + -0.8359375f)) / (18.851562f - (_2056 * 18.6875f))) * 6.277395f) * _2086)) * 10000.0f) / _2139;
          _2141 = (((((((((((((((((exp2(log2(max(0.0f, (_1022 + -0.8359375f)) / (18.851562f - (_1022 * 18.6875f))) * 6.277395f) * _1051) + (exp2(log2(max(0.0f, (_950 + -0.8359375f)) / (18.851562f - (_950 * 18.6875f))) * 6.277395f) * _978)) + (exp2(log2(max(0.0f, (_1096 + -0.8359375f)) / (18.851562f - (_1096 * 18.6875f))) * 6.277395f) * _1125)) + (exp2(log2(max(0.0f, (_1170 + -0.8359375f)) / (18.851562f - (_1170 * 18.6875f))) * 6.277395f) * _1199)) + (exp2(log2(max(0.0f, (_1244 + -0.8359375f)) / (18.851562f - (_1244 * 18.6875f))) * 6.277395f) * _1273)) + (exp2(log2(max(0.0f, (_1318 + -0.8359375f)) / (18.851562f - (_1318 * 18.6875f))) * 6.277395f) * _1347)) + (exp2(log2(max(0.0f, (_1392 + -0.8359375f)) / (18.851562f - (_1392 * 18.6875f))) * 6.277395f) * _1421)) + (exp2(log2(max(0.0f, (_1466 + -0.8359375f)) / (18.851562f - (_1466 * 18.6875f))) * 6.277395f) * _1495)) + (exp2(log2(max(0.0f, (_1540 + -0.8359375f)) / (18.851562f - (_1540 * 18.6875f))) * 6.277395f) * _1569)) + (exp2(log2(max(0.0f, (_1614 + -0.8359375f)) / (18.851562f - (_1614 * 18.6875f))) * 6.277395f) * _1643)) + (exp2(log2(max(0.0f, (_1688 + -0.8359375f)) / (18.851562f - (_1688 * 18.6875f))) * 6.277395f) * _1717)) + (exp2(log2(max(0.0f, (_1762 + -0.8359375f)) / (18.851562f - (_1762 * 18.6875f))) * 6.277395f) * _1791)) + (exp2(log2(max(0.0f, (_1836 + -0.8359375f)) / (18.851562f - (_1836 * 18.6875f))) * 6.277395f) * _1865)) + (exp2(log2(max(0.0f, (_1910 + -0.8359375f)) / (18.851562f - (_1910 * 18.6875f))) * 6.277395f) * _1939)) + (exp2(log2(max(0.0f, (_1984 + -0.8359375f)) / (18.851562f - (_1984 * 18.6875f))) * 6.277395f) * _2013)) + (exp2(log2(max(0.0f, (_2057 + -0.8359375f)) / (18.851562f - (_2057 * 18.6875f))) * 6.277395f) * _2086)) * 10000.0f) / _2139;
          _2142 = (((((((((((((((((exp2(log2(max(0.0f, (_1023 + -0.8359375f)) / (18.851562f - (_1023 * 18.6875f))) * 6.277395f) * _1051) + (exp2(log2(max(0.0f, (_951 + -0.8359375f)) / (18.851562f - (_951 * 18.6875f))) * 6.277395f) * _978)) + (exp2(log2(max(0.0f, (_1097 + -0.8359375f)) / (18.851562f - (_1097 * 18.6875f))) * 6.277395f) * _1125)) + (exp2(log2(max(0.0f, (_1171 + -0.8359375f)) / (18.851562f - (_1171 * 18.6875f))) * 6.277395f) * _1199)) + (exp2(log2(max(0.0f, (_1245 + -0.8359375f)) / (18.851562f - (_1245 * 18.6875f))) * 6.277395f) * _1273)) + (exp2(log2(max(0.0f, (_1319 + -0.8359375f)) / (18.851562f - (_1319 * 18.6875f))) * 6.277395f) * _1347)) + (exp2(log2(max(0.0f, (_1393 + -0.8359375f)) / (18.851562f - (_1393 * 18.6875f))) * 6.277395f) * _1421)) + (exp2(log2(max(0.0f, (_1467 + -0.8359375f)) / (18.851562f - (_1467 * 18.6875f))) * 6.277395f) * _1495)) + (exp2(log2(max(0.0f, (_1541 + -0.8359375f)) / (18.851562f - (_1541 * 18.6875f))) * 6.277395f) * _1569)) + (exp2(log2(max(0.0f, (_1615 + -0.8359375f)) / (18.851562f - (_1615 * 18.6875f))) * 6.277395f) * _1643)) + (exp2(log2(max(0.0f, (_1689 + -0.8359375f)) / (18.851562f - (_1689 * 18.6875f))) * 6.277395f) * _1717)) + (exp2(log2(max(0.0f, (_1763 + -0.8359375f)) / (18.851562f - (_1763 * 18.6875f))) * 6.277395f) * _1791)) + (exp2(log2(max(0.0f, (_1837 + -0.8359375f)) / (18.851562f - (_1837 * 18.6875f))) * 6.277395f) * _1865)) + (exp2(log2(max(0.0f, (_1911 + -0.8359375f)) / (18.851562f - (_1911 * 18.6875f))) * 6.277395f) * _1939)) + (exp2(log2(max(0.0f, (_1985 + -0.8359375f)) / (18.851562f - (_1985 * 18.6875f))) * 6.277395f) * _2013)) + (exp2(log2(max(0.0f, (_2058 + -0.8359375f)) / (18.851562f - (_2058 * 18.6875f))) * 6.277395f) * _2086)) * 10000.0f) / _2139;
          _2146 = saturate((dot(float3(_2140, _2141, _2142), float3(0.2126f, 0.7152f, 0.0722f)) + -0.02f) * 10.000001f);  // [sem: expr_sat]
          _2150 = (_2146 * _2146) * (3.0f - (_2146 * 2.0f));
          _2166 = WaveReadLaneFirst(_36);
          // [sem: bindlessParameters_PostProcessUnderwater_load]
          _2173 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2166 < (uint)170000), _2166, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._shaftIntensity;
          _2174 = WaveReadLaneFirst(_2173);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
          _2179 = ((((_766 * _766) * 1.25f) * _769.w) * _847) * _2174;
          _2559 = (_2179 * exp2(log2(max((_2150 * _2140), 0.0f)) * 1.05f));
          _2560 = (_2179 * exp2(log2(max((_2150 * _2141), 0.0f)) * 1.05f));
          _2561 = (_2179 * exp2(log2(max((_2150 * _2142), 0.0f)) * 1.05f));
          _2562 = 1.0f;  // [sem: expr_sat]
        } else {
          _2559 = 0.0f;
          _2560 = 0.0f;
          _2561 = 0.0f;
          _2562 = 1.0f;  // [sem: expr_sat]
        }
      } else {
        if (_38 == 3) {
          _2187 = _srcTargetSizeAndInv.z;
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _2190 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
          _2200 = (pow(_2190.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2201 = (pow(_2190.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2202 = (pow(_2190.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2230 = _2187 * 1.0384616f;
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _2232 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_2230 + TEXCOORD.x), TEXCOORD.y));
          _2242 = (pow(_2232.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2243 = (pow(_2232.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2244 = (pow(_2232.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _2270 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _2230), TEXCOORD.y));
          _2280 = (pow(_2270.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2281 = (pow(_2270.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2282 = (pow(_2270.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2307 = _2187 * 2.4230769f;
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _2309 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_2307 + TEXCOORD.x), TEXCOORD.y));
          _2319 = (pow(_2309.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2320 = (pow(_2309.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2321 = (pow(_2309.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _2347 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _2307), TEXCOORD.y));
          _2357 = (pow(_2347.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2358 = (pow(_2347.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2359 = (pow(_2347.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _2559 = ((((exp2(log2(max(0.0f, (_2280 + -0.8359375f)) / (18.851562f - (_2280 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_2242 + -0.8359375f)) / (18.851562f - (_2242 * 18.6875f))) * 6.277395f)) * 3162.1624f) + (exp2(log2(max(0.0f, (_2200 + -0.8359375f)) / (18.851562f - (_2200 * 18.6875f))) * 6.277395f) * 2270.2703f)) + ((exp2(log2(max(0.0f, (_2357 + -0.8359375f)) / (18.851562f - (_2357 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_2319 + -0.8359375f)) / (18.851562f - (_2319 * 18.6875f))) * 6.277395f)) * 702.7027f));
          _2560 = ((((exp2(log2(max(0.0f, (_2281 + -0.8359375f)) / (18.851562f - (_2281 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_2243 + -0.8359375f)) / (18.851562f - (_2243 * 18.6875f))) * 6.277395f)) * 3162.1624f) + (exp2(log2(max(0.0f, (_2201 + -0.8359375f)) / (18.851562f - (_2201 * 18.6875f))) * 6.277395f) * 2270.2703f)) + ((exp2(log2(max(0.0f, (_2358 + -0.8359375f)) / (18.851562f - (_2358 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_2320 + -0.8359375f)) / (18.851562f - (_2320 * 18.6875f))) * 6.277395f)) * 702.7027f));
          _2561 = ((((exp2(log2(max(0.0f, (_2282 + -0.8359375f)) / (18.851562f - (_2282 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_2244 + -0.8359375f)) / (18.851562f - (_2244 * 18.6875f))) * 6.277395f)) * 3162.1624f) + (exp2(log2(max(0.0f, (_2202 + -0.8359375f)) / (18.851562f - (_2202 * 18.6875f))) * 6.277395f) * 2270.2703f)) + ((exp2(log2(max(0.0f, (_2359 + -0.8359375f)) / (18.851562f - (_2359 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_2321 + -0.8359375f)) / (18.851562f - (_2321 * 18.6875f))) * 6.277395f)) * 702.7027f));
          _2562 = 1.0f;  // [sem: expr_sat]
        } else {
          if ((_38 & -2) == 4) {
            _2407 = _sunDirection.y;
            bool __branch_chain_2405;
            if (_2407 > 0.0f) {
              __branch_chain_2405 = true;
            } else {
              _2411 = _moonDirection.y;
              if (_2407 > _2411) {
                __branch_chain_2405 = true;
              } else {
                __branch_chain_2405 = false;
              }
            }
            if (__branch_chain_2405) {
              _2414 = _sunDirection.x;
              _2415 = _sunDirection.z;
              _2420 = _2414;
              _2421 = _2407;
              _2422 = _2415;
            } else {
              _2417 = _moonDirection.x;
              _2418 = _moonDirection.z;
              _2420 = _2417;
              _2421 = _2411;
              _2422 = _2418;
            }
            _2423 = _2420 * 10000.0f;
            _2424 = _2421 * 10000.0f;
            _2425 = _2422 * 10000.0f;
            _2427 = _viewProjRelative[0].x;
            _2428 = _viewProjRelative[1].x;
            _2429 = _viewProjRelative[3].x;
            _2431 = _viewProjRelative[0].y;
            _2432 = _viewProjRelative[1].y;
            _2433 = _viewProjRelative[3].y;
            _2435 = _viewProjRelative[0].z;
            _2436 = _viewProjRelative[1].z;
            _2437 = _viewProjRelative[3].z;
            _2439 = _viewProjRelative[0].w;
            _2440 = _viewProjRelative[1].w;
            _2441 = _viewProjRelative[3].w;
            _2453 = mad(_2437, _2425, mad(_2433, _2424, (_2429 * _2423))) + _2441;
            _2458 = (((mad(_2435, _2425, mad(_2431, _2424, (_2427 * _2423))) + _2439) / _2453) * 0.5f) + 0.5f;
            _2459 = 0.5f - (((mad(_2436, _2425, mad(_2432, _2424, (_2428 * _2423))) + _2440) / _2453) * 0.5f);
            _2460 = (_2453 <= 0.0f);
            _2465 = TEXCOORD.x - select(_2460, (-0.0f - _2458), _2458);
            _2466 = TEXCOORD.y - select(_2460, (-0.0f - _2459), _2459);
            _2470 = 0.0f;
            _2471 = 0.0f;
            _2472 = 0.0f;
            _2473 = 0.0f;
            _2474 = 0;
            [loop]
            do {
              _2475 = (float)((int)(_2474));
              _2476 = WaveReadLaneFirst(_36);
              // [sem: bindlessParameters_PostProcessUnderwater_load]
              _2483 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2476 < (uint)170000), _2476, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._blurStrength;
              _2484 = WaveReadLaneFirst(_2483);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
              _2487 = _2484 * ((rsqrt(dot(float2(_2465, _2466), float2(_2465, _2466))) * 0.06666667f) * _2475);
              _2492 = WaveReadLaneFirst(_36);
              // [sem: bindlessParameters_PostProcessUnderwater_load]
              _2499 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2492 < (uint)170000), _2492, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._blurDecay;
              _2500 = WaveReadLaneFirst(_2499);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
              _2503 = (pow(_2500, _2475));
              // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
              _2506 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2((TEXCOORD.x - (_2487 * _2465)), (TEXCOORD.y - (_2487 * _2466))));
              _2516 = (pow(_2506.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
              _2517 = (pow(_2506.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
              _2518 = (pow(_2506.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
              _2543 = _2503 * 10000.0f;
              _2547 = (exp2(log2(max(0.0f, (_2516 + -0.8359375f)) / (18.851562f - (_2516 * 18.6875f))) * 6.277395f) * _2543) + _2470;
              _2548 = (exp2(log2(max(0.0f, (_2517 + -0.8359375f)) / (18.851562f - (_2517 * 18.6875f))) * 6.277395f) * _2543) + _2471;
              _2549 = (exp2(log2(max(0.0f, (_2518 + -0.8359375f)) / (18.851562f - (_2518 * 18.6875f))) * 6.277395f) * _2543) + _2472;
              _2550 = _2503 + _2473;
              _2551 = (int)(_2474) + (int)(1);
              if (!(_2551 == 16)) {
                _2470 = _2547;
                _2471 = _2548;
                _2472 = _2549;
                _2473 = _2550;
                _2474 = _2551;
                continue;
              }
              break;
              break;
            } while (true);
            _2554 = max(_2550, 0.0001f);
            _2559 = (_2547 / _2554);
            _2560 = (_2548 / _2554);
            _2561 = (_2549 / _2554);
            _2562 = 1.0f;  // [sem: expr_sat]
          } else {
            _2559 = 0.0f;
            _2560 = 0.0f;
            _2561 = 0.0f;
            _2562 = 1.0f;  // [sem: expr_sat]
          }
        }
      }
    }
  }
  _2563 = (uint)(SV_Position.y);
  _2565 = _etcParams.y;
  if (_2565 == 1.0f) {
    _2576 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _2563, 0)))).x) & 127)))) + 0.5f);
  } else {
    _2576 = _2562;
  }
  _2578 = _localToneMappingParams.w;
  _2579 = (_2578 > 0.0f);
  if (_2579) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_2559, _2560, _2561));
    _2839 = _rndx_tonemapped_color.x;
    _2840 = _rndx_tonemapped_color.y;
    _2841 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _2842 = _etcParams.z;
    if (_2842 == 0.0f) {
      _2845 = _etcParams.w;
      _2847 = 1.0f - abs(_2845);
      _2851 = saturate(_2845);  // [sem: _2845_sat]
      _2852 = (_2847 * _2839) + _2851;
      _2853 = (_2847 * _2840) + _2851;
      _2854 = (_2847 * _2841) + _2851;
      _2856 = _colorGradingParams.w;
      if (_2856 > 0.0f) {
        _2859 = saturate(_2856);  // [sem: _2856_sat]
        _2876 = (((max(0.0f, (1.0f - _2852)) - _2852) * _2859) + _2852);
        _2877 = (((max(0.0f, (1.0f - _2853)) - _2853) * _2859) + _2853);
        _2878 = (((max(0.0f, (1.0f - _2854)) - _2854) * _2859) + _2854);
      } else {
        _2876 = _2852;
        _2877 = _2853;
        _2878 = _2854;
      }
      _2879 = _userImageAdjust.x;
      _2880 = _userImageAdjust.y;
      _2884 = _2880 + 1.0f;
      _2888 = _2879 + 0.5f;
      _2889 = ((_2876 + -0.5f) * _2884) + _2888;
      _2890 = ((_2877 + -0.5f) * _2884) + _2888;
      _2891 = ((_2878 + -0.5f) * _2884) + _2888;
      _2893 = _colorBlind0.x;
      _2894 = _colorBlind0.y;
      _2895 = _colorBlind0.z;
      _2897 = _colorBlind1.x;
      _2898 = _colorBlind1.y;
      _2899 = _colorBlind1.z;
      _2901 = _colorBlind2.x;
      _2902 = _colorBlind2.y;
      _2903 = _colorBlind2.z;
      _2916 = _userImageAdjust.w;
      _2921 = 2.2f / ((min(max(_2916, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _2932 = exp2(log2(saturate(mad(_2895, _2891, mad(_2894, _2890, (_2893 * _2889))))) * _2921);
      _2933 = exp2(log2(saturate(mad(_2899, _2891, mad(_2898, _2890, (_2897 * _2889))))) * _2921);
      _2934 = exp2(log2(saturate(mad(_2903, _2891, mad(_2902, _2890, (_2901 * _2889))))) * _2921);
    } else {
      _2932 = _2839;
      _2933 = _2840;
      _2934 = _2841;
    }
  } else {
    _2932 = _2559;
    _2933 = _2560;
    _2934 = _2561;
  }
  if (_2565 > 1.0f) {
    _2943 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _2944 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _2948 = saturate(1.0f - (dot(float2(_2943, _2944), float2(_2943, _2944)) * saturate(_2565 + -1.0f)));  // [sem: expr_sat]
    _2953 = (_2948 * _2932);
    _2954 = (_2948 * _2933);
    _2955 = (_2948 * _2934);
  } else {
    _2953 = _2932;
    _2954 = _2933;
    _2955 = _2934;
  }
  _2956 = _etcParams.z;
  if (and(_2579, (_2956 > 0.0f))) {
    _2985 = select((_2953 <= 0.0031308f), (_2953 * 12.92f), (((pow(_2953, 0.41666666f)) * 1.055f) + -0.055f));
    _2986 = select((_2954 <= 0.0031308f), (_2954 * 12.92f), (((pow(_2954, 0.41666666f)) * 1.055f) + -0.055f));
    _2987 = select((_2955 <= 0.0031308f), (_2955 * 12.92f), (((pow(_2955, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _2985 = _2953;
    _2986 = _2954;
    _2987 = _2955;
  }
  if (!(!(_2565 >= 1.0f))) {
    _2991 = _viewDir.w;
    _2992 = (float)((uint)((uint)(_2563)));
    if (!(_2992 < _2991)) {
      _2996 = _screenSizeAndInvSize.y;
      if (!(_2992 >= (_2996 - _2991))) {
        _3001 = _2985;
        _3002 = _2986;
        _3003 = _2987;
      } else {
        _3001 = 0.0f;
        _3002 = 0.0f;
        _3003 = 0.0f;
      }
    } else {
      _3001 = 0.0f;
      _3002 = 0.0f;
      _3003 = 0.0f;
    }
  } else {
    _3001 = _2985;
    _3002 = _2986;
    _3003 = _2987;
  }
  _3013 = exp2(log2(_3001 * 0.0001f) * 0.15930176f);
  _3014 = exp2(log2(_3002 * 0.0001f) * 0.15930176f);
  _3015 = exp2(log2(_3003 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_3013 * 18.6875f) + 1.0f)) * ((_3013 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_3014 * 18.6875f) + 1.0f)) * ((_3014 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_3015 * 18.6875f) + 1.0f)) * ((_3015 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _2576;
  return SV_Target;
}
