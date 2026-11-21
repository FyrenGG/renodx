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
  float _75;
  float _76;
  float _77;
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
  float _3368;
  float _3369;
  float _3370;
  float _3384;
  float _3589;
  float _3590;
  float _3591;
  float _3684;
  float _3685;
  float _3686;
  float _3740;
  float _3741;
  float _3742;
  float _3761;
  float _3762;
  float _3763;
  float _3793;
  float _3794;
  float _3795;
  float _3809;
  float _3810;
  float _3811;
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
  float4 _616;
  float _626;
  float _627;
  float _628;
  float _653;
  float _654;
  float _655;
  float _657;
  int _658;
  float _665;
  float _666;
  float _667;
  float _684;
  float _685;
  float _686;
  float _690;
  float _694;
  float4 _697;
  float _707;
  float _708;
  float _709;
  float _734;
  float _735;
  float _736;
  float _737;
  int _738;
  float _745;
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
  float _806;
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
  float _866;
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
  float _927;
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
  float _987;
  float _988;
  float _989;
  float _997;
  float _998;
  float4 _1001;
  float _1011;
  float _1012;
  float _1013;
  float _1038;
  float _1039;
  float _1040;
  float _1041;
  int _1042;
  float _1049;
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
  float _1112;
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
  float _1173;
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
  float _1236;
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
  float _1297;
  float _1298;
  float _1299;
  float _1306;
  float _1314;
  float _1322;
  float _1367;
  float _1377;
  float _1379;
  int _1396;
  float _1403;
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
  float _1457;
  float _1458;
  float _1459;
  float _1471;
  float _1472;
  float _1473;
  float _1474;
  float _1478;
  float _1479;
  float _1484;
  float _1488;
  bool _1489;
  int _1490;
  float _1497;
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
  float _1574;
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
  float _1662;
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
  float _1720;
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
  float _1780;
  float _1781;
  float _1787;
  float _1791;
  float _1798;
  float _1809;
  int _1814;
  float _1821;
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
  float _1895;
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
  float _1956;
  float _1957;
  float _1958;
  float _1965;
  float _1968;
  float _1970;
  float _1983;
  float _1984;
  float _1985;
  float _1986;
  float _2003;
  float _2006;
  int _2014;
  float _2021;
  float _2022;
  int _2023;
  float _2030;
  float _2031;
  float _2032;
  float _2033;
  float _2035;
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
  float _2060;
  float _2061;
  float _2062;
  float _2064;
  int _2066;
  int _2073;
  int _2074;
  int _2083;
  int _2090;
  int _2091;
  int _2100;
  int _2107;
  int _2108;
  int _2117;
  float _2124;
  float _2125;
  float _2126;
  float _2128;
  int _2130;
  int _2137;
  int _2138;
  int _2147;
  int _2154;
  int _2155;
  int _2164;
  int _2171;
  int _2172;
  int _2184;
  float _2191;
  float _2192;
  float _2193;
  float _2194;
  float _2196;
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
  float _2226;
  float _2227;
  float _2228;
  float _2230;
  int _2232;
  int _2239;
  int _2240;
  int _2249;
  int _2256;
  int _2257;
  int _2266;
  int _2273;
  int _2274;
  int _2283;
  float _2290;
  float _2291;
  float _2292;
  float _2294;
  int _2296;
  int _2303;
  int _2304;
  int _2313;
  int _2320;
  int _2321;
  int _2330;
  int _2337;
  int _2338;
  int _2350;
  float _2357;
  float _2358;
  int _2365;
  int _2372;
  int _2373;
  float _2376;
  float _2379;
  float _2381;
  int _2409;
  float _2416;
  float _2417;
  int _2419;
  float _2426;
  float _2427;
  float _2432;
  float _2433;
  float _2435;
  float _2436;
  float _2437;
  float _2438;
  float _2440;
  float _2442;
  float _2444;
  float _2446;
  float _2447;
  float _2449;
  float _2460;
  float _2461;
  float _2463;
  float _2464;
  float _2465;
  float _2474;
  float _2477;
  float _2480;
  float _2481;
  float _2487;
  float _2488;
  float _2489;
  float _2491;
  float _2493;
  float _2494;
  float _2513;
  float _2515;
  int _2517;
  float _2521;
  float _2522;
  float _2525;
  float _2526;
  float _2529;
  float _2532;
  float _2535;
  float _2536;
  float _2537;
  float _2538;
  float _2541;
  float _2564;
  float _2577;
  float _2582;
  float _2592;
  float _2606;
  float _2611;
  float _2619;
  float _2621;
  float _2626;
  float _2631;
  float _2637;
  float _2654;
  float _2656;
  float _2658;
  float _2662;
  float _2666;
  float4 _2669;
  float _2679;
  float _2680;
  float _2681;
  float _2706;
  float _2707;
  float _2708;
  float _2709;
  int _2710;
  float _2717;
  float _2718;
  float _2719;
  float _2726;
  float4 _2730;
  float _2740;
  float _2741;
  float _2742;
  float _2767;
  float _2768;
  float _2769;
  float _2770;
  int _2771;
  float _2778;
  float _2779;
  float _2780;
  float4 _2790;
  float _2800;
  float _2801;
  float _2802;
  float _2827;
  float _2828;
  float _2829;
  float _2830;
  int _2831;
  float _2838;
  float _2839;
  float _2840;
  float _2847;
  float4 _2851;
  float _2861;
  float _2862;
  float _2863;
  float _2888;
  float _2889;
  float _2890;
  float _2891;
  int _2892;
  float _2899;
  float _2900;
  float _2901;
  float4 _2911;
  float _2921;
  float _2922;
  float _2923;
  float _2948;
  float _2949;
  float _2950;
  float _2951;
  int _2952;
  float _2959;
  float _2960;
  float _2961;
  float _2969;
  float _2970;
  float4 _2973;
  float _2983;
  float _2984;
  float _2985;
  float _3010;
  float _3011;
  float _3012;
  float _3013;
  int _3014;
  float _3021;
  float _3022;
  float _3023;
  float _3030;
  float _3031;
  float4 _3036;
  float _3046;
  float _3047;
  float _3048;
  float _3073;
  float _3074;
  float _3075;
  float _3076;
  int _3077;
  float _3084;
  float _3085;
  float _3086;
  float4 _3097;
  float _3107;
  float _3108;
  float _3109;
  float _3134;
  float _3135;
  float _3136;
  float _3137;
  int _3138;
  float _3145;
  float _3146;
  float _3147;
  float _3154;
  float _3155;
  float4 _3160;
  float _3170;
  float _3171;
  float _3172;
  float _3197;
  float _3198;
  float _3199;
  float _3200;
  int _3201;
  float _3208;
  float _3209;
  float _3210;
  float4 _3221;
  float _3231;
  float _3232;
  float _3233;
  float _3258;
  float _3259;
  float _3260;
  float _3261;
  int _3262;
  float _3269;
  float _3270;
  float _3271;
  float _3278;
  float _3286;
  float _3294;
  float _3339;
  float _3349;
  float _3351;
  uint _3371;
  float _3373;
  float _3386;
  bool _3387;
  float _3390;
  float _3392;
  float _3393;
  float _3416;
  float _3417;
  float _3418;
  float _3420;
  float _3421;
  float _3422;
  float _3424;
  float _3425;
  float _3426;
  float _3442;
  float _3443;
  float _3444;
  float _3445;
  float _3446;
  float _3453;
  float _3454;
  float _3455;
  float _3474;
  float _3475;
  float _3476;
  float _3477;
  float _3478;
  float _3479;
  float _3480;
  float _3481;
  float _3482;
  float _3528;
  float _3529;
  float _3530;
  float _3531;
  float _3532;
  float _3533;
  float _3534;
  float _3536;
  int _3538;
  float _3542;
  float _3551;
  float _3552;
  float _3553;
  float _3554;
  float _3560;
  float _3563;
  float _3570;
  float _3571;
  float _3572;
  float _3601;
  float _3626;
  float _3627;
  float _3628;
  float _3647;
  float _3648;
  float _3649;
  float _3650;
  float _3653;
  float _3655;
  float _3659;
  float _3660;
  float _3661;
  float _3662;
  float _3664;
  float _3667;
  float _3687;
  float _3688;
  float _3692;
  float _3696;
  float _3697;
  float _3698;
  float _3699;
  float _3701;
  float _3702;
  float _3703;
  float _3705;
  float _3706;
  float _3707;
  float _3709;
  float _3710;
  float _3711;
  float _3724;
  float _3729;
  float _3751;
  float _3752;
  float _3756;
  float _3764;
  float _3799;
  float _3800;
  float _3804;
  float _3821;
  float _3822;
  float _3823;
  _35 = _materialIndex;
  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
  _38 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
  _48 = (pow(_38.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  _49 = (pow(_38.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  _50 = (pow(_38.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  _75 = exp2(log2(max(0.0f, (_48 + -0.8359375f)) / (18.851562f - (_48 * 18.6875f))) * 6.277395f) * 10000.0f;
  _76 = exp2(log2(max(0.0f, (_49 + -0.8359375f)) / (18.851562f - (_49 * 18.6875f))) * 6.277395f) * 10000.0f;
  _77 = exp2(log2(max(0.0f, (_50 + -0.8359375f)) / (18.851562f - (_50 * 18.6875f))) * 6.277395f) * 10000.0f;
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
  if (or((_404 <= 0.0f), (!_593))) {
    _616 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _626 = (pow(_616.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _627 = (pow(_616.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _628 = (pow(_616.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _653 = exp2(log2(max(0.0f, (_626 + -0.8359375f)) / (18.851562f - (_626 * 18.6875f))) * 6.277395f) * 10000.0f;
    _654 = exp2(log2(max(0.0f, (_627 + -0.8359375f)) / (18.851562f - (_627 * 18.6875f))) * 6.277395f) * 10000.0f;
    _655 = exp2(log2(max(0.0f, (_628 + -0.8359375f)) / (18.851562f - (_628 * 18.6875f))) * 6.277395f) * 10000.0f;
    if (_593) {
      _657 = dot(float3(_653, _654, _655), float3(0.2126f, 0.7152f, 0.0722f));
      _658 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _665 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_658 < (uint)170000), _658, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
      _666 = WaveReadLaneFirst(_665);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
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
        _694 = _srcTargetSizeAndInv.w;
        _697 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _707 = (pow(_697.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _708 = (pow(_697.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _709 = (pow(_697.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _734 = exp2(log2(max(0.0f, (_707 + -0.8359375f)) / (18.851562f - (_707 * 18.6875f))) * 6.277395f) * 10000.0f;
        _735 = exp2(log2(max(0.0f, (_708 + -0.8359375f)) / (18.851562f - (_708 * 18.6875f))) * 6.277395f) * 10000.0f;
        _736 = exp2(log2(max(0.0f, (_709 + -0.8359375f)) / (18.851562f - (_709 * 18.6875f))) * 6.277395f) * 10000.0f;
        _737 = dot(float3(_734, _735, _736), float3(0.2126f, 0.7152f, 0.0722f));
        _738 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _745 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_738 < (uint)170000), _738, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _746 = WaveReadLaneFirst(_745);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _747 = max(_746, 0.0f);
        _754 = _694 * 1.3846154f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _758 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_754 + TEXCOORD.y)));
        _768 = (pow(_758.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _769 = (pow(_758.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _770 = (pow(_758.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _795 = exp2(log2(max(0.0f, (_768 + -0.8359375f)) / (18.851562f - (_768 * 18.6875f))) * 6.277395f) * 10000.0f;
        _796 = exp2(log2(max(0.0f, (_769 + -0.8359375f)) / (18.851562f - (_769 * 18.6875f))) * 6.277395f) * 10000.0f;
        _797 = exp2(log2(max(0.0f, (_770 + -0.8359375f)) / (18.851562f - (_770 * 18.6875f))) * 6.277395f) * 10000.0f;
        _798 = dot(float3(_795, _796, _797), float3(0.2126f, 0.7152f, 0.0722f));
        _799 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _806 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_799 < (uint)170000), _799, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _807 = WaveReadLaneFirst(_806);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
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
        _859 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _866 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_859 < (uint)170000), _859, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _867 = WaveReadLaneFirst(_866);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _868 = max(_867, 0.0f);
        _875 = _694 * 3.2307692f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _879 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_875 + TEXCOORD.y)));
        _889 = (pow(_879.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _890 = (pow(_879.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _891 = (pow(_879.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _916 = exp2(log2(max(0.0f, (_889 + -0.8359375f)) / (18.851562f - (_889 * 18.6875f))) * 6.277395f) * 10000.0f;
        _917 = exp2(log2(max(0.0f, (_890 + -0.8359375f)) / (18.851562f - (_890 * 18.6875f))) * 6.277395f) * 10000.0f;
        _918 = exp2(log2(max(0.0f, (_891 + -0.8359375f)) / (18.851562f - (_891 * 18.6875f))) * 6.277395f) * 10000.0f;
        _919 = dot(float3(_916, _917, _918), float3(0.2126f, 0.7152f, 0.0722f));
        _920 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _927 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_920 < (uint)170000), _920, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _928 = WaveReadLaneFirst(_927);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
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
        _980 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _987 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_980 < (uint)170000), _980, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _988 = WaveReadLaneFirst(_987);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _989 = max(_988, 0.0f);
        _997 = _srcTargetSizeAndInv.z;
        _998 = _srcTargetSizeAndInv.w;
        _1001 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _1011 = (pow(_1001.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1012 = (pow(_1001.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1013 = (pow(_1001.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1038 = exp2(log2(max(0.0f, (_1011 + -0.8359375f)) / (18.851562f - (_1011 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1039 = exp2(log2(max(0.0f, (_1012 + -0.8359375f)) / (18.851562f - (_1012 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1040 = exp2(log2(max(0.0f, (_1013 + -0.8359375f)) / (18.851562f - (_1013 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1041 = dot(float3(_1038, _1039, _1040), float3(0.2126f, 0.7152f, 0.0722f));
        _1042 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1049 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1042 < (uint)170000), _1042, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1050 = WaveReadLaneFirst(_1049);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _1051 = max(_1050, 0.0f);
        _1058 = _997 * 0.8307693f;
        _1059 = _998 * 2.7692308f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1064 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_1058 + TEXCOORD.x), (_1059 + TEXCOORD.y)));
        _1074 = (pow(_1064.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1075 = (pow(_1064.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1076 = (pow(_1064.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1101 = exp2(log2(max(0.0f, (_1074 + -0.8359375f)) / (18.851562f - (_1074 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1102 = exp2(log2(max(0.0f, (_1075 + -0.8359375f)) / (18.851562f - (_1075 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1103 = exp2(log2(max(0.0f, (_1076 + -0.8359375f)) / (18.851562f - (_1076 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1104 = dot(float3(_1101, _1102, _1103), float3(0.2126f, 0.7152f, 0.0722f));
        _1105 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1112 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1105 < (uint)170000), _1105, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1113 = WaveReadLaneFirst(_1112);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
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
        _1166 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1173 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1166 < (uint)170000), _1166, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1174 = WaveReadLaneFirst(_1173);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _1175 = max(_1174, 0.0f);
        _1182 = _997 * 1.9384615f;
        _1183 = _998 * 6.4615383f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1188 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_1182 + TEXCOORD.x), (_1183 + TEXCOORD.y)));
        _1198 = (pow(_1188.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1199 = (pow(_1188.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1200 = (pow(_1188.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1225 = exp2(log2(max(0.0f, (_1198 + -0.8359375f)) / (18.851562f - (_1198 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1226 = exp2(log2(max(0.0f, (_1199 + -0.8359375f)) / (18.851562f - (_1199 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1227 = exp2(log2(max(0.0f, (_1200 + -0.8359375f)) / (18.851562f - (_1200 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1228 = dot(float3(_1225, _1226, _1227), float3(0.2126f, 0.7152f, 0.0722f));
        _1229 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1236 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1229 < (uint)170000), _1229, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1237 = WaveReadLaneFirst(_1236);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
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
        _1290 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1297 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1290 < (uint)170000), _1290, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1298 = WaveReadLaneFirst(_1297);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _1299 = max(_1298, 0.0f);
        _1306 = _979 + _919;
        _1314 = _858 + _798;
        _1322 = _1041 + _737;
        _1367 = sin(_690 * 3.1415927f);
        _1377 = saturate(exp2(log2(_1367 * ((_690 * 3.0f) + 1.0f))));  // [sem: expr_sat]
        _1379 = 0.35f - (saturate(pow(_1367, 5.0f)) * 0.14999999f);
        _3368 = (((((_1379 * _608) * (((((((((_1314 + (_808 * (_795 - _798))) + (_868 * (_855 - _858))) + _1104) + (_1114 * (_1101 - _1104))) + _1165) + (_1175 * (_1162 - _1165))) * 0.31621623f) + (((_1322 + (_747 * (_734 - _737))) + (_1051 * (_1038 - _1041))) * 0.22702703f)) + (((((((_1306 + (_929 * (_916 - _919))) + (_989 * (_976 - _979))) + _1228) + (_1238 * (_1225 - _1228))) + _1289) + (_1299 * (_1286 - _1289))) * 0.07027027f))) - _684) * _1377) + _684);
        _3369 = (((((_1379 * _609) * (((((((((_1314 + (_808 * (_796 - _798))) + (_868 * (_856 - _858))) + _1104) + (_1114 * (_1102 - _1104))) + _1165) + (_1175 * (_1163 - _1165))) * 0.31621623f) + (((_1322 + (_747 * (_735 - _737))) + (_1051 * (_1039 - _1041))) * 0.22702703f)) + (((((((_1306 + (_929 * (_917 - _919))) + (_989 * (_977 - _979))) + _1228) + (_1238 * (_1226 - _1228))) + _1289) + (_1299 * (_1287 - _1289))) * 0.07027027f))) - _685) * _1377) + _685);
        _3370 = (((((_1379 * _610) * (((((((((_1314 + (_808 * (_797 - _798))) + (_868 * (_857 - _858))) + _1104) + (_1114 * (_1103 - _1104))) + _1165) + (_1175 * (_1164 - _1165))) * 0.31621623f) + (((_1322 + (_747 * (_736 - _737))) + (_1051 * (_1040 - _1041))) * 0.22702703f)) + (((((((_1306 + (_929 * (_918 - _919))) + (_989 * (_978 - _979))) + _1228) + (_1238 * (_1227 - _1228))) + _1289) + (_1299 * (_1288 - _1289))) * 0.07027027f))) - _686) * _1377) + _686);
      } else {
        _3368 = _684;
        _3369 = _685;
        _3370 = _686;
      }
    } else {
      _3368 = _684;
      _3369 = _685;
      _3370 = _686;
    }
  } else {
    _1396 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1403 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1396 < (uint)170000), _1396, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._chromaticAberrationStrength;
    _1404 = WaveReadLaneFirst(_1403);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1405 = max(_1404, 0.0f);
    if (!(_1405 <= 0.0f)) {
      _1471 = _bufferSizeAndInvSize.x;
      _1472 = _bufferSizeAndInvSize.y;
      _1473 = _bufferSizeAndInvSize.z;
      _1474 = _bufferSizeAndInvSize.w;
      _1478 = (_1405 * 0.00046296295f) * _1472;
      _1479 = _290 + -1.0f;
      _1484 = (_1471 / max(_1472, 1.0f)) * _289;
      _1488 = sqrt((_1484 * _1484) + (_1479 * _1479));
      _1489 = (_1488 > 0.0001f);
      _1490 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _1497 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1490 < (uint)170000), _1490, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._chromaticAberrationFalloff;
      _1498 = WaveReadLaneFirst(_1497);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _1500 = saturate(saturate(max(abs(_289), abs(_1479))));  // [sem: expr_sat]
      // [sem: expr_sat]
      _1518 = saturate((min((min(_282, (1.0f - _282)) * _1471), (min(_283, (1.0f - _283)) * _1472)) + -0.5f) / (_1478 + 0.5f));
      _1523 = ((_1518 * _1518) * exp2(log2((_1500 * _1500) * (3.0f - (_1500 * 2.0f))) * max(_1498, 0.001f))) * (3.0f - (_1518 * 2.0f));
      if (!(_1523 <= 0.0001f)) {
        _1591 = _1523 * _1478;
        _1593 = (_1591 * _1473) * select(_1489, (_1484 / _1488), 0.0f);
        _1595 = (_1591 * _1474) * select(_1489, (_1479 / _1488), 0.0f);
        _1596 = _1473 * 0.5f;
        _1597 = _1474 * 0.5f;
        _1598 = 1.0f - _1596;
        _1599 = 1.0f - _1597;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1614 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_282 - (_1593 * 2.0f)), _1596), _1598), min(max((_283 - (_1595 * 2.0f)), _1597), _1599)));
        _1624 = (pow(_1614.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1625 = (pow(_1614.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1626 = (pow(_1614.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1651 = exp2(log2(max(0.0f, (_1624 + -0.8359375f)) / (18.851562f - (_1624 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1654 = dot(float3(_1651, (exp2(log2(max(0.0f, (_1625 + -0.8359375f)) / (18.851562f - (_1625 * 18.6875f))) * 6.277395f) * 10000.0f), (exp2(log2(max(0.0f, (_1626 + -0.8359375f)) / (18.851562f - (_1626 * 18.6875f))) * 6.277395f) * 10000.0f)), float3(0.2126f, 0.7152f, 0.0722f));
        _1655 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1662 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1655 < (uint)170000), _1655, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1663 = WaveReadLaneFirst(_1662);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1672 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max(_282, _1596), _1598), min(max(_283, _1597), _1599)));
        _1682 = (pow(_1672.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1683 = (pow(_1672.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1684 = (pow(_1672.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _1709 = exp2(log2(max(0.0f, (_1682 + -0.8359375f)) / (18.851562f - (_1682 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1710 = exp2(log2(max(0.0f, (_1683 + -0.8359375f)) / (18.851562f - (_1683 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1711 = exp2(log2(max(0.0f, (_1684 + -0.8359375f)) / (18.851562f - (_1684 * 18.6875f))) * 6.277395f) * 10000.0f;
        _1712 = dot(float3(_1709, _1710, _1711), float3(0.2126f, 0.7152f, 0.0722f));
        _1713 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1720 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1713 < (uint)170000), _1713, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1721 = WaveReadLaneFirst(_1720);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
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
        _1773 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1780 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1773 < (uint)170000), _1773, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1781 = WaveReadLaneFirst(_1780);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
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
        _1567 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1574 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1567 < (uint)170000), _1567, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1575 = WaveReadLaneFirst(_1574);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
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
      _1450 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _1457 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1450 < (uint)170000), _1450, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
      _1458 = WaveReadLaneFirst(_1457);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _1459 = max(_1458, 0.0f);
      _1803 = ((_1459 * (_1446 - _1449)) + _1449);
      _1804 = ((_1459 * (_1447 - _1449)) + _1449);
      _1805 = ((_1459 * (_1448 - _1449)) + _1449);
    }
    _1809 = sqrt((_264 * _264) + (_263 * _263));
    if (!or((_262 <= 0.0001f), (_1809 <= 1e-06f))) {
      _1814 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _1821 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1814 < (uint)170000), _1814, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._hazeStrength;
      _1822 = WaveReadLaneFirst(_1821);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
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
      _1888 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _1895 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1888 < (uint)170000), _1888, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
      _1896 = WaveReadLaneFirst(_1895);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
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
      _1949 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _1956 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1949 < (uint)170000), _1949, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
      _1957 = WaveReadLaneFirst(_1956);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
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
      _2003 = _seaBaseline;
      _2006 = (_2003 - _330) / max(_394, 0.05f);
      _2012 = ((_2006 * _393) + _329);
      _2013 = ((_2006 * _395) + _331);
    } else {
      _2012 = _329;
      _2013 = _331;
    }
    _2014 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2021 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2014 < (uint)170000), _2014, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSpeed;
    _2022 = WaveReadLaneFirst(_2021);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2023 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2030 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2023 < (uint)170000), _2023, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsWorldScale;
    _2031 = WaveReadLaneFirst(_2030);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2032 = max(_2031, 0.001f);
    _2033 = 1.0f / _2032;
    _2035 = _time.x;
    _2036 = _2035 * _2022;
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
    _2053 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2060 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2053 < (uint)170000), _2053, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit;
    _2061 = WaveReadLaneFirst(_2060);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2062 = _2061 + _2040;
    _2064 = _2039 - _2061;
    _2066 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2073 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2066 < (uint)170000), _2066, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2074 = WaveReadLaneFirst(_2073);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2083 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2090 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2083 < (uint)170000), _2083, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2091 = WaveReadLaneFirst(_2090);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2100 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2107 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2100 < (uint)170000), _2100, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2108 = WaveReadLaneFirst(_2107);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2117 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2124 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2117 < (uint)170000), _2117, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit;
    _2125 = WaveReadLaneFirst(_2124);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2126 = _2125 + _2044;
    _2128 = _2043 - _2125;
    _2130 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2137 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2130 < (uint)170000), _2130, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2138 = WaveReadLaneFirst(_2137);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2147 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2154 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2147 < (uint)170000), _2147, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2155 = WaveReadLaneFirst(_2154);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2164 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2171 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2164 < (uint)170000), _2164, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2172 = WaveReadLaneFirst(_2171);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2184 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2191 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2184 < (uint)170000), _2184, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSmallWorldScale;
    _2192 = WaveReadLaneFirst(_2191);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2193 = max(_2192, 0.001f);
    _2194 = 1.0f / _2193;
    _2196 = _time.x;
    _2197 = _2196 * _2022;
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
    _2219 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2226 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2219 < (uint)170000), _2219, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit;
    _2227 = WaveReadLaneFirst(_2226);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2228 = _2227 + _2202;
    _2230 = _2203 - _2227;
    _2232 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2239 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2232 < (uint)170000), _2232, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2240 = WaveReadLaneFirst(_2239);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2249 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2256 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2249 < (uint)170000), _2249, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2257 = WaveReadLaneFirst(_2256);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2266 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2273 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2266 < (uint)170000), _2266, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2274 = WaveReadLaneFirst(_2273);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2283 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2290 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2283 < (uint)170000), _2283, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit;
    _2291 = WaveReadLaneFirst(_2290);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2292 = _2291 + _2209;
    _2294 = _2210 - _2291;
    _2296 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2303 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2296 < (uint)170000), _2296, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2304 = WaveReadLaneFirst(_2303);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2313 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2320 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2313 < (uint)170000), _2313, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2321 = WaveReadLaneFirst(_2320);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2330 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2337 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2330 < (uint)170000), _2330, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _2338 = WaveReadLaneFirst(_2337);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2350 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2357 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2350 < (uint)170000), _2350, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSmallStrength;
    _2358 = WaveReadLaneFirst(_2357);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2365 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2372 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2365 < (uint)170000), _2365, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTint;
    _2373 = WaveReadLaneFirst(_2372);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2376 = (float)((uint)((uint)(((uint)((uint)(_2373)) >> 16) & 255)));
    _2379 = (float)((uint)((uint)(((uint)((uint)(_2373)) >> 8) & 255)));
    _2381 = (float)((uint)((uint)(_2373 & 255)));
    _2409 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2416 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2409 < (uint)170000), _2409, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsStrength;
    _2417 = WaveReadLaneFirst(_2416);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2419 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _2426 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2419 < (uint)170000), _2419, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsLuminanceMaskStrength;
    _2427 = WaveReadLaneFirst(_2426);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _2432 = (min(max(_2427, 0.0f), 1.0f) * (dot(float3(_1997, _1998, _1999), float3(0.2126f, 0.7152f, 0.0722f)) + -1.0f)) + 1.0f;
    _2433 = _330 + 0.1f;
    _2435 = _viewPos.x;
    _2436 = _viewPos.y;
    _2437 = _viewPos.z;
    _2438 = _329 - _2435;
    _2440 = _331 - _2437;
    _2442 = _waterDepthFieldSize.x;
    _2444 = (_2442 + -1.0f) * 0.5f;
    _2446 = _waterDepthMinMax.z;
    _2447 = abs(_2438);
    _2449 = abs(_2440);
    if (and(and(((_2447 - _2444) < 0.0f), (((1.0f - _2446) + abs(_2433 - _2436)) < 0.0f)), ((_2449 - _2444) < 0.0f))) {
      _2460 = _waterDepthFieldSize.z;
      _2461 = _waterDepthFieldSize.w;
      _2463 = _2461 * _2440;
      _2464 = (_2460 * _2438) + 0.5f;
      _2465 = _2463 + 0.5f;
      if (!or((_2465 >= 1.0f), or((_2465 <= 0.0f), or((_2464 <= 0.0f), (_2464 >= 1.0f))))) {
        _2474 = 0.5f - _2463;
        // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
        _2477 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2464, _2474), 0.0f);
        _2480 = _waterDepthDetailFieldSize.x;
        _2481 = _waterDepthDetailFieldSize.y;
        _2487 = _waterDepthMinMax.y;
        _2488 = _waterDepthMinMax.x;
        _2489 = _2487 - _2488;
        _2491 = (_2436 + _2446) - _2488;
        if (and((_2447 < (_2480 * 0.5f)), (_2449 < (_2481 * 0.5f)))) {
          _2493 = _waterDepthDetailFieldSize.z;
          _2494 = _waterDepthDetailFieldSize.w;
          _2507 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_2493 * _2438) + 0.5f), (0.5f - (_2494 * _2440))), 0.0f)).x);
        } else {
          _2507 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_2464, _2474), 0.0f)).x);
        }
        _2513 = select((_2507 < 1.0f), (_2491 - (_2507 * _2489)), -10000.0f);
        _2515 = select((_2477.x < 1.0f), (_2491 - (_2489 * _2477.x)), -10000.0f);
        _2517 = _isAirPocketRendered;
        if (!(_2517 == 0)) {
          _2521 = _airPocketDepthFieldSize.z;
          _2522 = _airPocketDepthFieldSize.w;
          _2525 = (_2521 * _2438) + 0.5f;
          _2526 = 0.5f - (_2522 * _2440);
          // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
          _2529 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_2525, _2526), 0.0f);
          // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
          _2532 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_2525, _2526), 0.0f);
          _2535 = _airPocketDepthMinMax.z;
          _2536 = _airPocketDepthMinMax.y;
          _2537 = _airPocketDepthMinMax.x;
          _2538 = _2536 - _2537;
          _2541 = (_2535 + _2436) - _2537;
          _2550 = select((_2529.x < 1.0f), (_2541 - (_2538 * _2529.x)), -10000.0f);
          _2551 = select((_2532.x < 1.0f), (_2541 - (_2538 * _2532.x)), -10000.0f);
        } else {
          _2550 = -10000.0f;
          _2551 = -10000.0f;
        }
        if (and(and((_2433 >= _2515), (_2433 < _2513)), or((_2433 > _2550), (_2433 < _2551)))) {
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
    _2606 = _seaBaseline;
    _2611 = saturate((abs((_2433 - _2591) - _2606) + -0.5f) * 2.0f);  // [sem: expr_sat]
    _2619 = ((_2597 * _404) * exp2(log2(1.0f - saturate(_2592 * 0.02f)) * _2590)) * (1.0f - ((_2611 * _2611) * (3.0f - (_2611 * 2.0f))));
    _2621 = _nearFarProj.x;
    _2626 = saturate((max((_2621 / _292), 0.0f) + -40.0f) * 0.025f);  // [sem: expr_sat]
    _2631 = 1.0f - ((_2626 * _2626) * (3.0f - (_2626 * 2.0f)));
    _2637 = _2417 * ((_402 * _402) * 10.0f);
    _2654 = ((_1997 * _608) + _75) + (((((_2637 * ((_2358 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2240 < (uint)65000), _2240, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2228, (_2227 + _2203)), float2(_2211, _2212), float2(_2213, _2214), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2304 < (uint)65000), _2304, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2292, (_2291 + _2210)), float2(_2215, _2216), float2(_2217, _2218), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2074 < (uint)65000), _2074, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2062, (_2061 + _2039)), float2(_2045, _2046), float2(_2047, _2048), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2138 < (uint)65000), _2138, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2126, (_2125 + _2043)), float2(_2049, _2050), float2(_2051, _2052), int2(0, 0)))).x)))) * select(((_2376 * 0.003921569f) < 0.04045f), (_2376 * 0.000303527f), exp2(log2((_2376 * 0.003717127f) + 0.052132703f) * 2.4f))) * _2432) * _2619) * _2631);
    _2656 = ((_1998 * _609) + _76) + (((((_2637 * ((_2358 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2257 < (uint)65000), _2257, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2228, _2230), float2(_2211, _2212), float2(_2213, _2214), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2321 < (uint)65000), _2321, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2292, _2294), float2(_2215, _2216), float2(_2217, _2218), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2091 < (uint)65000), _2091, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2062, _2064), float2(_2045, _2046), float2(_2047, _2048), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2155 < (uint)65000), _2155, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_2126, _2128), float2(_2049, _2050), float2(_2051, _2052), int2(0, 0)))).x)))) * select(((_2379 * 0.003921569f) < 0.04045f), (_2379 * 0.000303527f), exp2(log2((_2379 * 0.003717127f) + 0.052132703f) * 2.4f))) * _2432) * _2619) * _2631);
    _2658 = ((_1999 * _610) + _77) + (((((_2637 * ((_2358 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2274 < (uint)65000), _2274, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_2202 - _2227), _2230), float2(_2211, _2212), float2(_2213, _2214), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2338 < (uint)65000), _2338, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_2209 - _2291), _2294), float2(_2215, _2216), float2(_2217, _2218), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2108 < (uint)65000), _2108, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_2040 - _2061), _2064), float2(_2045, _2046), float2(_2047, _2048), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2172 < (uint)65000), _2172, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_2044 - _2125), _2128), float2(_2049, _2050), float2(_2051, _2052), int2(0, 0)))).x)))) * select(((_2381 * 0.003921569f) < 0.04045f), (_2381 * 0.000303527f), exp2(log2((_2381 * 0.003717127f) + 0.052132703f) * 2.4f))) * _2432) * _2619) * _2631);
    if (_593) {
      _2662 = 1.0f - saturate(_594 * -25.0f);
      if (_2662 > 0.0f) {
        _2666 = _srcTargetSizeAndInv.w;
        _2669 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _2679 = (pow(_2669.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2680 = (pow(_2669.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2681 = (pow(_2669.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2706 = exp2(log2(max(0.0f, (_2679 + -0.8359375f)) / (18.851562f - (_2679 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2707 = exp2(log2(max(0.0f, (_2680 + -0.8359375f)) / (18.851562f - (_2680 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2708 = exp2(log2(max(0.0f, (_2681 + -0.8359375f)) / (18.851562f - (_2681 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2709 = dot(float3(_2706, _2707, _2708), float3(0.2126f, 0.7152f, 0.0722f));
        _2710 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2717 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2710 < (uint)170000), _2710, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2718 = WaveReadLaneFirst(_2717);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2719 = max(_2718, 0.0f);
        _2726 = _2666 * 1.3846154f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2730 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_2726 + TEXCOORD.y)));
        _2740 = (pow(_2730.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2741 = (pow(_2730.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2742 = (pow(_2730.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2767 = exp2(log2(max(0.0f, (_2740 + -0.8359375f)) / (18.851562f - (_2740 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2768 = exp2(log2(max(0.0f, (_2741 + -0.8359375f)) / (18.851562f - (_2741 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2769 = exp2(log2(max(0.0f, (_2742 + -0.8359375f)) / (18.851562f - (_2742 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2770 = dot(float3(_2767, _2768, _2769), float3(0.2126f, 0.7152f, 0.0722f));
        _2771 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2778 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2771 < (uint)170000), _2771, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2779 = WaveReadLaneFirst(_2778);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2780 = max(_2779, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2790 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _2726)));
        _2800 = (pow(_2790.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2801 = (pow(_2790.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2802 = (pow(_2790.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2827 = exp2(log2(max(0.0f, (_2800 + -0.8359375f)) / (18.851562f - (_2800 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2828 = exp2(log2(max(0.0f, (_2801 + -0.8359375f)) / (18.851562f - (_2801 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2829 = exp2(log2(max(0.0f, (_2802 + -0.8359375f)) / (18.851562f - (_2802 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2830 = dot(float3(_2827, _2828, _2829), float3(0.2126f, 0.7152f, 0.0722f));
        _2831 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2838 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2831 < (uint)170000), _2831, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2839 = WaveReadLaneFirst(_2838);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2840 = max(_2839, 0.0f);
        _2847 = _2666 * 3.2307692f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2851 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_2847 + TEXCOORD.y)));
        _2861 = (pow(_2851.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2862 = (pow(_2851.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2863 = (pow(_2851.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2888 = exp2(log2(max(0.0f, (_2861 + -0.8359375f)) / (18.851562f - (_2861 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2889 = exp2(log2(max(0.0f, (_2862 + -0.8359375f)) / (18.851562f - (_2862 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2890 = exp2(log2(max(0.0f, (_2863 + -0.8359375f)) / (18.851562f - (_2863 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2891 = dot(float3(_2888, _2889, _2890), float3(0.2126f, 0.7152f, 0.0722f));
        _2892 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2899 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2892 < (uint)170000), _2892, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2900 = WaveReadLaneFirst(_2899);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2901 = max(_2900, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2911 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _2847)));
        _2921 = (pow(_2911.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2922 = (pow(_2911.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2923 = (pow(_2911.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2948 = exp2(log2(max(0.0f, (_2921 + -0.8359375f)) / (18.851562f - (_2921 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2949 = exp2(log2(max(0.0f, (_2922 + -0.8359375f)) / (18.851562f - (_2922 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2950 = exp2(log2(max(0.0f, (_2923 + -0.8359375f)) / (18.851562f - (_2923 * 18.6875f))) * 6.277395f) * 10000.0f;
        _2951 = dot(float3(_2948, _2949, _2950), float3(0.2126f, 0.7152f, 0.0722f));
        _2952 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2959 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2952 < (uint)170000), _2952, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2960 = WaveReadLaneFirst(_2959);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2961 = max(_2960, 0.0f);
        _2969 = _srcTargetSizeAndInv.z;
        _2970 = _srcTargetSizeAndInv.w;
        _2973 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _2983 = (pow(_2973.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2984 = (pow(_2973.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _2985 = (pow(_2973.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3010 = exp2(log2(max(0.0f, (_2983 + -0.8359375f)) / (18.851562f - (_2983 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3011 = exp2(log2(max(0.0f, (_2984 + -0.8359375f)) / (18.851562f - (_2984 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3012 = exp2(log2(max(0.0f, (_2985 + -0.8359375f)) / (18.851562f - (_2985 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3013 = dot(float3(_3010, _3011, _3012), float3(0.2126f, 0.7152f, 0.0722f));
        _3014 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _3021 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_3014 < (uint)170000), _3014, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _3022 = WaveReadLaneFirst(_3021);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _3023 = max(_3022, 0.0f);
        _3030 = _2969 * 0.8307693f;
        _3031 = _2970 * 2.7692308f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _3036 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_3030 + TEXCOORD.x), (_3031 + TEXCOORD.y)));
        _3046 = (pow(_3036.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3047 = (pow(_3036.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3048 = (pow(_3036.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3073 = exp2(log2(max(0.0f, (_3046 + -0.8359375f)) / (18.851562f - (_3046 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3074 = exp2(log2(max(0.0f, (_3047 + -0.8359375f)) / (18.851562f - (_3047 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3075 = exp2(log2(max(0.0f, (_3048 + -0.8359375f)) / (18.851562f - (_3048 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3076 = dot(float3(_3073, _3074, _3075), float3(0.2126f, 0.7152f, 0.0722f));
        _3077 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _3084 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_3077 < (uint)170000), _3077, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _3085 = WaveReadLaneFirst(_3084);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _3086 = max(_3085, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _3097 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _3030), (TEXCOORD.y - _3031)));
        _3107 = (pow(_3097.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3108 = (pow(_3097.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3109 = (pow(_3097.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3134 = exp2(log2(max(0.0f, (_3107 + -0.8359375f)) / (18.851562f - (_3107 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3135 = exp2(log2(max(0.0f, (_3108 + -0.8359375f)) / (18.851562f - (_3108 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3136 = exp2(log2(max(0.0f, (_3109 + -0.8359375f)) / (18.851562f - (_3109 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3137 = dot(float3(_3134, _3135, _3136), float3(0.2126f, 0.7152f, 0.0722f));
        _3138 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _3145 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_3138 < (uint)170000), _3138, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _3146 = WaveReadLaneFirst(_3145);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _3147 = max(_3146, 0.0f);
        _3154 = _2969 * 1.9384615f;
        _3155 = _2970 * 6.4615383f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _3160 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_3154 + TEXCOORD.x), (_3155 + TEXCOORD.y)));
        _3170 = (pow(_3160.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3171 = (pow(_3160.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3172 = (pow(_3160.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3197 = exp2(log2(max(0.0f, (_3170 + -0.8359375f)) / (18.851562f - (_3170 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3198 = exp2(log2(max(0.0f, (_3171 + -0.8359375f)) / (18.851562f - (_3171 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3199 = exp2(log2(max(0.0f, (_3172 + -0.8359375f)) / (18.851562f - (_3172 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3200 = dot(float3(_3197, _3198, _3199), float3(0.2126f, 0.7152f, 0.0722f));
        _3201 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _3208 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_3201 < (uint)170000), _3201, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _3209 = WaveReadLaneFirst(_3208);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _3210 = max(_3209, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _3221 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _3154), (TEXCOORD.y - _3155)));
        _3231 = (pow(_3221.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3232 = (pow(_3221.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3233 = (pow(_3221.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _3258 = exp2(log2(max(0.0f, (_3231 + -0.8359375f)) / (18.851562f - (_3231 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3259 = exp2(log2(max(0.0f, (_3232 + -0.8359375f)) / (18.851562f - (_3232 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3260 = exp2(log2(max(0.0f, (_3233 + -0.8359375f)) / (18.851562f - (_3233 * 18.6875f))) * 6.277395f) * 10000.0f;
        _3261 = dot(float3(_3258, _3259, _3260), float3(0.2126f, 0.7152f, 0.0722f));
        _3262 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _3269 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_3262 < (uint)170000), _3262, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _3270 = WaveReadLaneFirst(_3269);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _3271 = max(_3270, 0.0f);
        _3278 = _2951 + _2891;
        _3286 = _2830 + _2770;
        _3294 = _3013 + _2709;
        _3339 = sin(_2662 * 3.1415927f);
        _3349 = saturate(exp2(log2(_3339 * ((_2662 * 3.0f) + 1.0f))));  // [sem: expr_sat]
        _3351 = 0.35f - (saturate(pow(_3339, 5.0f)) * 0.14999999f);
        _3368 = (((((_3351 * _608) * (((((((((_3286 + (_2780 * (_2767 - _2770))) + (_2840 * (_2827 - _2830))) + _3076) + (_3086 * (_3073 - _3076))) + _3137) + (_3147 * (_3134 - _3137))) * 0.31621623f) + (((_3294 + (_2719 * (_2706 - _2709))) + (_3023 * (_3010 - _3013))) * 0.22702703f)) + (((((((_3278 + (_2901 * (_2888 - _2891))) + (_2961 * (_2948 - _2951))) + _3200) + (_3210 * (_3197 - _3200))) + _3261) + (_3271 * (_3258 - _3261))) * 0.07027027f))) - _2654) * _3349) + _2654);
        _3369 = (((((_3351 * _609) * (((((((((_3286 + (_2780 * (_2768 - _2770))) + (_2840 * (_2828 - _2830))) + _3076) + (_3086 * (_3074 - _3076))) + _3137) + (_3147 * (_3135 - _3137))) * 0.31621623f) + (((_3294 + (_2719 * (_2707 - _2709))) + (_3023 * (_3011 - _3013))) * 0.22702703f)) + (((((((_3278 + (_2901 * (_2889 - _2891))) + (_2961 * (_2949 - _2951))) + _3200) + (_3210 * (_3198 - _3200))) + _3261) + (_3271 * (_3259 - _3261))) * 0.07027027f))) - _2656) * _3349) + _2656);
        _3370 = (((((_3351 * _610) * (((((((((_3286 + (_2780 * (_2769 - _2770))) + (_2840 * (_2829 - _2830))) + _3076) + (_3086 * (_3075 - _3076))) + _3137) + (_3147 * (_3136 - _3137))) * 0.31621623f) + (((_3294 + (_2719 * (_2708 - _2709))) + (_3023 * (_3012 - _3013))) * 0.22702703f)) + (((((((_3278 + (_2901 * (_2890 - _2891))) + (_2961 * (_2950 - _2951))) + _3200) + (_3210 * (_3199 - _3200))) + _3261) + (_3271 * (_3260 - _3261))) * 0.07027027f))) - _2658) * _3349) + _2658);
      } else {
        _3368 = _2654;
        _3369 = _2656;
        _3370 = _2658;
      }
    } else {
      _3368 = _2654;
      _3369 = _2656;
      _3370 = _2658;
    }
  }
  _3371 = (uint)(SV_Position.y);
  _3373 = _etcParams.y;
  if (_3373 == 1.0f) {
    _3384 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _3371, 0)))).x) & 127)))) + 0.5f);
  } else {
    _3384 = 1.0f;
  }
  _3386 = _localToneMappingParams.w;
  _3387 = (_3386 > 0.0f);
  if (_3387) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_3368, _3369, _3370));
    _3647 = _rndx_tonemapped_color.x;
    _3648 = _rndx_tonemapped_color.y;
    _3649 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _3650 = _etcParams.z;
    if (_3650 == 0.0f) {
      _3653 = _etcParams.w;
      _3655 = 1.0f - abs(_3653);
      _3659 = saturate(_3653);  // [sem: _3653_sat]
      _3660 = (_3655 * _3647) + _3659;
      _3661 = (_3655 * _3648) + _3659;
      _3662 = (_3655 * _3649) + _3659;
      _3664 = _colorGradingParams.w;
      if (_3664 > 0.0f) {
        _3667 = saturate(_3664);  // [sem: _3664_sat]
        _3684 = (((max(0.0f, (1.0f - _3660)) - _3660) * _3667) + _3660);
        _3685 = (((max(0.0f, (1.0f - _3661)) - _3661) * _3667) + _3661);
        _3686 = (((max(0.0f, (1.0f - _3662)) - _3662) * _3667) + _3662);
      } else {
        _3684 = _3660;
        _3685 = _3661;
        _3686 = _3662;
      }
      _3687 = _userImageAdjust.x;
      _3688 = _userImageAdjust.y;
      _3692 = _3688 + 1.0f;
      _3696 = _3687 + 0.5f;
      _3697 = ((_3684 + -0.5f) * _3692) + _3696;
      _3698 = ((_3685 + -0.5f) * _3692) + _3696;
      _3699 = ((_3686 + -0.5f) * _3692) + _3696;
      _3701 = _colorBlind0.x;
      _3702 = _colorBlind0.y;
      _3703 = _colorBlind0.z;
      _3705 = _colorBlind1.x;
      _3706 = _colorBlind1.y;
      _3707 = _colorBlind1.z;
      _3709 = _colorBlind2.x;
      _3710 = _colorBlind2.y;
      _3711 = _colorBlind2.z;
      _3724 = _userImageAdjust.w;
      _3729 = 2.2f / ((min(max(_3724, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _3740 = exp2(log2(saturate(mad(_3703, _3699, mad(_3702, _3698, (_3701 * _3697))))) * _3729);
      _3741 = exp2(log2(saturate(mad(_3707, _3699, mad(_3706, _3698, (_3705 * _3697))))) * _3729);
      _3742 = exp2(log2(saturate(mad(_3711, _3699, mad(_3710, _3698, (_3709 * _3697))))) * _3729);
    } else {
      _3740 = _3647;
      _3741 = _3648;
      _3742 = _3649;
    }
  } else {
    _3740 = _3368;
    _3741 = _3369;
    _3742 = _3370;
  }
  if (_3373 > 1.0f) {
    _3751 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _3752 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _3756 = saturate(1.0f - (dot(float2(_3751, _3752), float2(_3751, _3752)) * saturate(_3373 + -1.0f)));  // [sem: expr_sat]
    _3761 = (_3756 * _3740);
    _3762 = (_3756 * _3741);
    _3763 = (_3756 * _3742);
  } else {
    _3761 = _3740;
    _3762 = _3741;
    _3763 = _3742;
  }
  _3764 = _etcParams.z;
  if (and(_3387, (_3764 > 0.0f))) {
    _3793 = select((_3761 <= 0.0031308f), (_3761 * 12.92f), (((pow(_3761, 0.41666666f)) * 1.055f) + -0.055f));
    _3794 = select((_3762 <= 0.0031308f), (_3762 * 12.92f), (((pow(_3762, 0.41666666f)) * 1.055f) + -0.055f));
    _3795 = select((_3763 <= 0.0031308f), (_3763 * 12.92f), (((pow(_3763, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _3793 = _3761;
    _3794 = _3762;
    _3795 = _3763;
  }
  if (!(!(_3373 >= 1.0f))) {
    _3799 = _viewDir.w;
    _3800 = (float)((uint)((uint)(_3371)));
    if (!(_3800 < _3799)) {
      _3804 = _screenSizeAndInvSize.y;
      if (!(_3800 >= (_3804 - _3799))) {
        _3809 = _3793;
        _3810 = _3794;
        _3811 = _3795;
      } else {
        _3809 = 0.0f;
        _3810 = 0.0f;
        _3811 = 0.0f;
      }
    } else {
      _3809 = 0.0f;
      _3810 = 0.0f;
      _3811 = 0.0f;
    }
  } else {
    _3809 = _3793;
    _3810 = _3794;
    _3811 = _3795;
  }
  _3821 = exp2(log2(_3809 * 0.0001f) * 0.15930176f);
  _3822 = exp2(log2(_3810 * 0.0001f) * 0.15930176f);
  _3823 = exp2(log2(_3811 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_3821 * 18.6875f) + 1.0f)) * ((_3821 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_3822 * 18.6875f) + 1.0f)) * ((_3822 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_3823 * 18.6875f) + 1.0f)) * ((_3823 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _3384;
  return SV_Target;
}
