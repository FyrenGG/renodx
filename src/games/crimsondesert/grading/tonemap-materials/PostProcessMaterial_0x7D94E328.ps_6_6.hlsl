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
cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b45, space35) {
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
  float _43;
  float _44;
  float _47;
  int _48;
  float _55;
  float _56;
  float _57;
  float _58;
  float _59;
  float _61;
  int _62;
  float _69;
  float _70;
  float _71;
  int _108;
  float _115;
  float _116;
  float _117;
  float _226;
  float _227;
  float _228;
  float _352;
  float _353;
  float _354;
  float _479;
  float _522;
  float _523;
  bool _557;
  float _558;
  float _572;
  float _573;
  float _574;
  float _609;
  float _610;
  float _611;
  float _1194;
  float _1195;
  float _1196;
  float _1316;
  float _1317;
  float _1318;
  float _1331;
  float _1332;
  float _1826;
  float _1869;
  float _1870;
  bool _1908;
  float _1909;
  float _1910;
  float _1916;
  float _2327;
  float _2328;
  float _2329;
  float _2343;
  float _2548;
  float _2549;
  float _2550;
  float _2643;
  float _2644;
  float _2645;
  float _2699;
  float _2700;
  float _2701;
  float _2720;
  float _2721;
  float _2722;
  float _2752;
  float _2753;
  float _2754;
  float _2768;
  float _2769;
  float _2770;
  int _120;
  float _127;
  float _128;
  float _129;
  float _131;
  int _132;
  float _139;
  float _140;
  float _141;
  float _144;
  float _145;
  int _158;
  int _165;
  int _166;
  float4 _173;
  int _177;
  int _184;
  int _185;
  float4 _192;
  float _214;
  float _219;
  float _220;
  int _229;
  float _236;
  float _237;
  float _246;
  float _247;
  float _253;
  float _254;
  float _255;
  float _256;
  float _258;
  float _259;
  float _260;
  float _261;
  float _263;
  float _264;
  float _265;
  float _266;
  float _268;
  float _269;
  float _270;
  float _271;
  float _273;
  float _274;
  float _275;
  float _276;
  float _278;
  float _282;
  float _286;
  float _290;
  float _292;
  float _293;
  float _294;
  float _295;
  float _303;
  float _308;
  float _309;
  float4 _317;
  float _330;
  float _331;
  float _332;
  float _334;
  float _339;
  float _343;
  float _346;
  float _347;
  float _349;
  float _350;
  float _356;
  float _357;
  float _358;
  float _359;
  float _362;
  float _366;
  float _368;
  int _370;
  float _373;
  float _376;
  float _378;
  float _406;
  float _408;
  float _409;
  float _410;
  float _411;
  float _413;
  float _415;
  float _417;
  float _419;
  float _420;
  float _422;
  float _433;
  float _434;
  float _436;
  float _437;
  float _438;
  float _447;
  float _449;
  float _452;
  float _453;
  float _459;
  float _460;
  float _461;
  float _463;
  float _465;
  float _466;
  float _485;
  float _487;
  int _489;
  float _493;
  float _494;
  float _497;
  float _498;
  float _501;
  float _504;
  float _507;
  float _508;
  float _509;
  float _510;
  float _513;
  float _536;
  float _549;
  float _561;
  float _575;
  float _576;
  float _577;
  float4 _583;
  float _588;
  int _589;
  float _596;
  float _597;
  float _598;
  float _615;
  float _616;
  float _617;
  float _621;
  float _625;
  float4 _628;
  float _632;
  int _633;
  float _640;
  float _641;
  float _642;
  float _649;
  float4 _653;
  float _657;
  int _658;
  float _665;
  float _666;
  float _667;
  float4 _677;
  float _681;
  int _682;
  float _689;
  float _690;
  float _691;
  float _698;
  float4 _702;
  float _706;
  int _707;
  float _714;
  float _715;
  float _716;
  float4 _726;
  float _730;
  int _731;
  float _738;
  float _739;
  float _740;
  float _748;
  float _749;
  float4 _752;
  float _756;
  int _757;
  float _764;
  float _765;
  float _766;
  float _773;
  float _774;
  float4 _779;
  float _783;
  int _784;
  float _791;
  float _792;
  float _793;
  float4 _804;
  float _808;
  int _809;
  float _816;
  float _817;
  float _818;
  float _825;
  float _826;
  float4 _831;
  float _835;
  int _836;
  float _843;
  float _844;
  float _845;
  float4 _856;
  float _860;
  int _861;
  float _868;
  float _869;
  float _870;
  float _877;
  float _885;
  float _893;
  float _938;
  float _948;
  float _950;
  int _967;
  float _974;
  float _975;
  float _976;
  float4 _980;
  float _984;
  int _985;
  float _992;
  float _993;
  float _994;
  float _1006;
  float _1007;
  float _1008;
  float _1009;
  float _1013;
  float _1014;
  float _1019;
  float _1023;
  bool _1024;
  int _1025;
  float _1032;
  float _1033;
  float _1035;
  float _1053;
  float _1058;
  float4 _1061;
  float _1065;
  int _1066;
  float _1073;
  float _1074;
  float _1075;
  float _1090;
  float _1092;
  float _1094;
  float _1095;
  float _1096;
  float _1097;
  float _1098;
  float4 _1113;
  float _1117;
  int _1118;
  float _1125;
  float _1126;
  float4 _1135;
  float _1139;
  int _1140;
  float _1147;
  float _1148;
  float _1149;
  float _1156;
  float _1157;
  float _1158;
  float4 _1159;
  float _1163;
  int _1164;
  float _1171;
  float _1172;
  float _1178;
  float _1182;
  float _1189;
  float _1200;
  int _1205;
  float _1212;
  float _1213;
  float _1218;
  float _1221;
  float _1222;
  float _1223;
  float4 _1238;
  float _1242;
  int _1243;
  float _1250;
  float _1251;
  float _1252;
  float _1259;
  float4 _1263;
  float _1267;
  int _1268;
  float _1275;
  float _1276;
  float _1277;
  float _1284;
  float _1287;
  float _1289;
  float _1302;
  float _1303;
  float _1304;
  float _1305;
  float _1322;
  float _1325;
  int _1333;
  float _1340;
  float _1341;
  int _1342;
  float _1349;
  float _1350;
  float _1351;
  float _1352;
  float _1354;
  float _1355;
  float _1358;
  float _1359;
  float _1360;
  float _1362;
  float _1363;
  float _1364;
  float _1365;
  float _1366;
  float _1367;
  float _1368;
  float _1369;
  float _1370;
  float _1371;
  int _1372;
  float _1379;
  float _1380;
  float _1381;
  float _1383;
  int _1385;
  int _1392;
  int _1393;
  int _1402;
  int _1409;
  int _1410;
  int _1419;
  int _1426;
  int _1427;
  int _1436;
  float _1443;
  float _1444;
  float _1445;
  float _1447;
  int _1449;
  int _1456;
  int _1457;
  int _1466;
  int _1473;
  int _1474;
  int _1483;
  int _1490;
  int _1491;
  int _1503;
  float _1510;
  float _1511;
  float _1512;
  float _1513;
  float _1515;
  float _1516;
  float _1521;
  float _1522;
  float _1523;
  float _1528;
  float _1529;
  float _1530;
  float _1531;
  float _1532;
  float _1533;
  float _1534;
  float _1535;
  float _1536;
  float _1537;
  int _1538;
  float _1545;
  float _1546;
  float _1547;
  float _1549;
  int _1551;
  int _1558;
  int _1559;
  int _1568;
  int _1575;
  int _1576;
  int _1585;
  int _1592;
  int _1593;
  int _1602;
  float _1609;
  float _1610;
  float _1611;
  float _1613;
  int _1615;
  int _1622;
  int _1623;
  int _1632;
  int _1639;
  int _1640;
  int _1649;
  int _1656;
  int _1657;
  int _1669;
  float _1676;
  float _1677;
  int _1684;
  int _1691;
  int _1692;
  float _1695;
  float _1698;
  float _1700;
  int _1728;
  float _1735;
  float _1736;
  int _1738;
  float _1745;
  float _1746;
  float _1751;
  float _1752;
  float _1754;
  float _1755;
  float _1756;
  float _1757;
  float _1759;
  float _1761;
  float _1763;
  float _1765;
  float _1766;
  float _1768;
  float _1779;
  float _1780;
  float _1782;
  float _1783;
  float _1784;
  float _1793;
  float _1796;
  float _1799;
  float _1800;
  float _1806;
  float _1807;
  float _1808;
  float _1810;
  float _1812;
  float _1813;
  float _1832;
  float _1834;
  int _1836;
  float _1840;
  float _1841;
  float _1844;
  float _1845;
  float _1848;
  float _1851;
  float _1854;
  float _1855;
  float _1856;
  float _1857;
  float _1860;
  float _1883;
  float _1896;
  float _1901;
  float _1911;
  float _1925;
  float _1930;
  float _1938;
  float _1940;
  float _1945;
  float _1950;
  float _1956;
  float _1973;
  float _1975;
  float _1977;
  float _1981;
  float _1985;
  float4 _1988;
  float _1992;
  int _1993;
  float _2000;
  float _2001;
  float _2002;
  float _2009;
  float4 _2013;
  float _2017;
  int _2018;
  float _2025;
  float _2026;
  float _2027;
  float4 _2037;
  float _2041;
  int _2042;
  float _2049;
  float _2050;
  float _2051;
  float _2058;
  float4 _2062;
  float _2066;
  int _2067;
  float _2074;
  float _2075;
  float _2076;
  float4 _2086;
  float _2090;
  int _2091;
  float _2098;
  float _2099;
  float _2100;
  float _2108;
  float _2109;
  float4 _2112;
  float _2116;
  int _2117;
  float _2124;
  float _2125;
  float _2126;
  float _2133;
  float _2134;
  float4 _2139;
  float _2143;
  int _2144;
  float _2151;
  float _2152;
  float _2153;
  float4 _2164;
  float _2168;
  int _2169;
  float _2176;
  float _2177;
  float _2178;
  float _2185;
  float _2186;
  float4 _2191;
  float _2195;
  int _2196;
  float _2203;
  float _2204;
  float _2205;
  float4 _2216;
  float _2220;
  int _2221;
  float _2228;
  float _2229;
  float _2230;
  float _2237;
  float _2245;
  float _2253;
  float _2298;
  float _2308;
  float _2310;
  uint _2330;
  float _2332;
  float _2345;
  bool _2346;
  float _2349;
  float _2351;
  float _2352;
  float _2375;
  float _2376;
  float _2377;
  float _2379;
  float _2380;
  float _2381;
  float _2383;
  float _2384;
  float _2385;
  float _2401;
  float _2402;
  float _2403;
  float _2404;
  float _2405;
  float _2412;
  float _2413;
  float _2414;
  float _2433;
  float _2434;
  float _2435;
  float _2436;
  float _2437;
  float _2438;
  float _2439;
  float _2440;
  float _2441;
  float _2487;
  float _2488;
  float _2489;
  float _2490;
  float _2491;
  float _2492;
  float _2493;
  float _2495;
  int _2497;
  float _2501;
  float _2510;
  float _2511;
  float _2512;
  float _2513;
  float _2519;
  float _2522;
  float _2529;
  float _2530;
  float _2531;
  float _2560;
  float _2585;
  float _2586;
  float _2587;
  float _2606;
  float _2607;
  float _2608;
  float _2609;
  float _2612;
  float _2614;
  float _2618;
  float _2619;
  float _2620;
  float _2621;
  float _2623;
  float _2626;
  float _2646;
  float _2647;
  float _2651;
  float _2655;
  float _2656;
  float _2657;
  float _2658;
  float _2660;
  float _2661;
  float _2662;
  float _2664;
  float _2665;
  float _2666;
  float _2668;
  float _2669;
  float _2670;
  float _2683;
  float _2688;
  float _2710;
  float _2711;
  float _2715;
  float _2723;
  float _2758;
  float _2759;
  float _2763;
  _35 = _materialIndex;
  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
  _38 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
  _43 = _srcTargetSizeAndInv.x;
  _44 = _srcTargetSizeAndInv.y;
  _47 = (_43 / max(_44, 1.0f)) * TEXCOORD.x;
  _48 = WaveReadLaneFirst(_35);
  // [sem: bindlessParameters_PostProcessUnderwater_load]
  _55 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_48 < (uint)170000), _48, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._wobbleScale;
  _56 = WaveReadLaneFirst(_55);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
  _57 = max(_56, 0.001f);
  _58 = _57 * _47;
  _59 = _57 * TEXCOORD.y;
  _61 = _time.x;
  _62 = WaveReadLaneFirst(_35);
  // [sem: bindlessParameters_PostProcessUnderwater_load]
  _69 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_62 < (uint)170000), _62, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._wobbleSpeed;
  _70 = WaveReadLaneFirst(_69);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
  _71 = _70 * _61;
  _108 = WaveReadLaneFirst(_35);
  // [sem: bindlessParameters_PostProcessUnderwater_load]
  _115 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_108 < (uint)170000), _108, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._hazeStrength;
  _116 = WaveReadLaneFirst(_115);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
  _117 = max(_116, 0.0f);
  if (!(_117 <= 0.0f)) {
    _120 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _127 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_120 < (uint)170000), _120, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._hazeScale;
    _128 = WaveReadLaneFirst(_127);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _129 = max(_128, 0.001f);
    _131 = _time.x;
    _132 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _139 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_132 < (uint)170000), _132, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._hazeSpeed;
    _140 = WaveReadLaneFirst(_139);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _141 = _140 * _131;
    _144 = (_47 * 1.65f) * _129;
    _145 = (TEXCOORD.y * 0.72f) * _129;
    _158 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _165 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_158 < (uint)170000), _158, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._heatHazeLookupTexture;
    _166 = WaveReadLaneFirst(_165);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _173 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_166 < (uint)65000), _166, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_141 * 0.035f) + _144), ((_141 * 0.22f) + _145)));
    _177 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _184 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_177 < (uint)170000), _177, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._heatHazeLookupTexture;
    _185 = WaveReadLaneFirst(_184);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _192 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_185 < (uint)65000), _185, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_144 * 1.73f) + 0.37f) - (_141 * 0.027f)), (((_145 * 1.21f) + 0.61f) + (_141 * 0.16f))));
    // [sem: expr_sat]
    _214 = saturate((min(min(TEXCOORD.x, (1.0f - TEXCOORD.x)), min(TEXCOORD.y, (1.0f - TEXCOORD.y))) + -0.015f) * 15.384616f);
    _219 = ((_214 * _214) * ((_192.z * 0.32f) + (_173.z * 0.68f))) * (3.0f - (_214 * 2.0f));
    _220 = _219 * _117;
    _226 = _219;
    _227 = (((((_173.x * 1.36f) + -1.0f) + (_192.x * 0.64f)) * 1.3f) * _220);
    _228 = (((((_173.y * 1.36f) + -1.0f) + (_192.y * 0.64f)) * 0.78f) * _220);
  } else {
    _226 = 0.0f;
    _227 = 0.0f;
    _228 = 0.0f;
  }
  _229 = WaveReadLaneFirst(_35);
  // [sem: bindlessParameters_PostProcessUnderwater_load]
  _236 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_229 < (uint)170000), _229, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._wobbleStrength;
  _237 = WaveReadLaneFirst(_236);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
  _246 = min(max(((_227 + TEXCOORD.x) + (_237 * (((sin((((TEXCOORD.y + _47) * 10.0f) * _57) - (_71 * 1.35f)) * 0.35f) + sin((_71 * 2.0f) + (_59 * 18.0f))) + (cos((_59 * 7.0f) - (_71 * 1.1f)) * 0.2f)))), 0.001f), 0.999f);
  _247 = min(max(((_228 + TEXCOORD.y) + (_237 * (((sin((_71 * 1.2f) + (((_47 - TEXCOORD.y) * 9.0f) * _57)) * 0.3f) + cos((_58 * 16.0f) - (_71 * 1.75f))) + (sin((_71 * 1.05f) + (_58 * 6.0f)) * 0.18f)))), 0.001f), 0.999f);
  _253 = (_246 * 2.0f) + -1.0f;
  _254 = _247 * 2.0f;
  _255 = 1.0f - _254;
  _256 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_246, _247))).x));
  _258 = _invViewProj[0].x;
  _259 = _invViewProj[1].x;
  _260 = _invViewProj[2].x;
  _261 = _invViewProj[3].x;
  _263 = _invViewProj[0].y;
  _264 = _invViewProj[1].y;
  _265 = _invViewProj[2].y;
  _266 = _invViewProj[3].y;
  _268 = _invViewProj[0].z;
  _269 = _invViewProj[1].z;
  _270 = _invViewProj[2].z;
  _271 = _invViewProj[3].z;
  _273 = _invViewProj[0].w;
  _274 = _invViewProj[1].w;
  _275 = _invViewProj[2].w;
  _276 = _invViewProj[3].w;
  _278 = mad(_263, _255, (_258 * _253));
  _282 = mad(_264, _255, (_259 * _253));
  _286 = mad(_265, _255, (_260 * _253));
  _290 = mad(_266, _255, (_261 * _253));
  _292 = mad(_271, _256, _290) + _276;
  _293 = (mad(_268, _256, _278) + _273) / _292;
  _294 = (mad(_269, _256, _282) + _274) / _292;
  _295 = (mad(_270, _256, _286) + _275) / _292;
  _303 = (_276 + _271) + _290;
  _308 = _bufferSizeAndInvSize.x;
  _309 = _bufferSizeAndInvSize.y;
  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _317 = __3__36__0__0__g_gbufferNormal.Load(int3(((int)((uint)((_308 * _246) + -0.5f))), ((int)((uint)((_309 * _247) + -0.5f))), 0));
  _330 = (saturate(_317.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _331 = (saturate(_317.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _332 = (saturate(_317.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _334 = rsqrt(dot(float3(_330, _331, _332), float3(_330, _331, _332)));  // [sem: invLength]
  _339 = _sunDirection.y;
  bool __branch_chain_225;
  if (_339 > 0.0f) {
    __branch_chain_225 = true;
  } else {
    _343 = _moonDirection.y;
    if (_339 > _343) {
      __branch_chain_225 = true;
    } else {
      __branch_chain_225 = false;
    }
  }
  if (__branch_chain_225) {
    _346 = _sunDirection.x;
    _347 = _sunDirection.z;
    _352 = _346;
    _353 = _339;
    _354 = _347;
  } else {
    _349 = _moonDirection.x;
    _350 = _moonDirection.z;
    _352 = _349;
    _353 = _343;
    _354 = _350;
  }
  _356 = rsqrt(dot(float3(_352, _353, _354), float3(_352, _353, _354)));  // [sem: invLength]
  _357 = _356 * _352;
  _358 = _356 * _353;
  _359 = _356 * _354;
  _362 = saturate((_358 + -0.15f) * 3.3333335f);  // [sem: expr_sat]
  _366 = (_362 * _362) * (3.0f - (_362 * 2.0f));
  _368 = saturate(dot(float3((_334 * _330), (_334 * _331), (_332 * _334)), float3(_357, _358, _359)));  // [sem: expr_sat]
  _370 = _underWaterTintColor;
  _373 = (float)((uint)((uint)(((uint)((uint)(_370)) >> 16) & 255)));
  _376 = (float)((uint)((uint)(((uint)((uint)(_370)) >> 8) & 255)));
  _378 = (float)((uint)((uint)(_370 & 255)));
  _406 = (((_274 + _269) + _282) / _303) + -0.006f;
  _408 = _viewPos.x;
  _409 = _viewPos.y;
  _410 = _viewPos.z;
  _411 = (((_278 + _268) + _273) / _303) - _408;
  _413 = (((_275 + _270) + _286) / _303) - _410;
  _415 = _waterDepthFieldSize.x;
  _417 = (_415 + -1.0f) * 0.5f;
  _419 = _waterDepthMinMax.z;
  _420 = abs(_411);
  _422 = abs(_413);
  if (and(and(((_420 - _417) < 0.0f), (((1.0f - _419) + abs(_406 - _409)) < 0.0f)), ((_422 - _417) < 0.0f))) {
    _433 = _waterDepthFieldSize.z;
    _434 = _waterDepthFieldSize.w;
    _436 = _434 * _413;
    _437 = (_433 * _411) + 0.5f;
    _438 = _436 + 0.5f;
    if (!or((_438 >= 1.0f), or((_438 <= 0.0f), or((_437 <= 0.0f), (_437 >= 1.0f))))) {
      _447 = 0.5f - _436;
      // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
      _449 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_437, _447), 0.0f);
      _452 = _waterDepthDetailFieldSize.x;
      _453 = _waterDepthDetailFieldSize.y;
      _459 = _waterDepthMinMax.y;
      _460 = _waterDepthMinMax.x;
      _461 = _459 - _460;
      _463 = (_409 + _419) - _460;
      if (and((_420 < (_452 * 0.5f)), (_422 < (_453 * 0.5f)))) {
        _465 = _waterDepthDetailFieldSize.z;
        _466 = _waterDepthDetailFieldSize.w;
        _479 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_465 * _411) + 0.5f), (0.5f - (_466 * _413))), 0.0f)).x);
      } else {
        _479 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_437, _447), 0.0f)).x);
      }
      _485 = select((_479 < 1.0f), (_463 - (_479 * _461)), -10000.0f);
      _487 = select((_449.x < 1.0f), (_463 - (_461 * _449.x)), -10000.0f);
      _489 = _isAirPocketRendered;
      if (!(_489 == 0)) {
        _493 = _airPocketDepthFieldSize.z;
        _494 = _airPocketDepthFieldSize.w;
        _497 = (_493 * _411) + 0.5f;
        _498 = 0.5f - (_494 * _413);
        // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
        _501 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_497, _498), 0.0f);
        // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
        _504 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_497, _498), 0.0f);
        _507 = _airPocketDepthMinMax.z;
        _508 = _airPocketDepthMinMax.y;
        _509 = _airPocketDepthMinMax.x;
        _510 = _508 - _509;
        _513 = (_507 + _409) - _509;
        _522 = select((_501.x < 1.0f), (_513 - (_510 * _501.x)), -10000.0f);
        _523 = select((_504.x < 1.0f), (_513 - (_510 * _504.x)), -10000.0f);
      } else {
        _522 = -10000.0f;
        _523 = -10000.0f;
      }
      if (and(and((_406 >= _487), (_406 < _485)), or((_406 > _522), (_406 < _523)))) {
        _536 = select((_523 < _487), 0.0f, 1.0f) * select((_485 < _522), 0.0f, 1.0f);
        _549 = (_536 * ((_523 - _485) + (select((_406 < _522), 0.0f, 1.0f) * (_485 - _523)))) + _485;
        _557 = true;
        _558 = ((_406 - _549) - (((select((_485 < _523), 0.0f, 1.0f) * select((_522 < _485), 0.0f, 1.0f)) * (1.0f - _536)) * (_523 - _549)));
      } else {
        _557 = false;
        _558 = 0.0f;
      }
    } else {
      _557 = false;
      _558 = 0.0f;
    }
  } else {
    _557 = false;
    _558 = 0.0f;
  }
  if (_557) {
    _561 = saturate(_558 * -166.66667f);  // [sem: expr_sat]
    _572 = ((_561 * (select(((_373 * 0.003921569f) < 0.04045f), (_373 * 0.000303527f), exp2(log2((_373 * 0.003717127f) + 0.052132703f) * 2.4f)) + -1.0f)) + 1.0f);
    _573 = ((_561 * (select(((_376 * 0.003921569f) < 0.04045f), (_376 * 0.000303527f), exp2(log2((_376 * 0.003717127f) + 0.052132703f) * 2.4f)) + -1.0f)) + 1.0f);
    _574 = ((_561 * (select(((_378 * 0.003921569f) < 0.04045f), (_378 * 0.000303527f), exp2(log2((_378 * 0.003717127f) + 0.052132703f) * 2.4f)) + -1.0f)) + 1.0f);
  } else {
    _572 = 1.0f;
    _573 = 1.0f;
    _574 = 1.0f;
  }
  _575 = select(_557, _38.x, 0.0f);
  _576 = select(_557, _38.y, 0.0f);
  _577 = select(_557, _38.z, 0.0f);
  if (or((_368 <= 0.0f), (!_557))) {
    _583 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    if (_557) {
      _588 = dot(float3(_583.x, _583.y, _583.z), float3(0.2126f, 0.7152f, 0.0722f));
      _589 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _596 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_589 < (uint)170000), _589, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
      _597 = WaveReadLaneFirst(_596);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _598 = max(_597, 0.0f);
      _609 = ((_598 * (_583.x - _588)) + _588);
      _610 = ((_598 * (_583.y - _588)) + _588);
      _611 = ((_598 * (_583.z - _588)) + _588);
    } else {
      _609 = _583.x;
      _610 = _583.y;
      _611 = _583.z;
    }
    _615 = (_609 * _572) + _575;
    _616 = (_610 * _573) + _576;
    _617 = (_611 * _574) + _577;
    if (_557) {
      _621 = 1.0f - saturate(_558 * -25.0f);
      if (_621 > 0.0f) {
        _625 = _srcTargetSizeAndInv.w;
        _628 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _632 = dot(float3(_628.x, _628.y, _628.z), float3(0.2126f, 0.7152f, 0.0722f));
        _633 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _640 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_633 < (uint)170000), _633, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _641 = WaveReadLaneFirst(_640);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _642 = max(_641, 0.0f);
        _649 = _625 * 1.3846154f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _653 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_649 + TEXCOORD.y)));
        _657 = dot(float3(_653.x, _653.y, _653.z), float3(0.2126f, 0.7152f, 0.0722f));
        _658 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _665 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_658 < (uint)170000), _658, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _666 = WaveReadLaneFirst(_665);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _667 = max(_666, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _677 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _649)));
        _681 = dot(float3(_677.x, _677.y, _677.z), float3(0.2126f, 0.7152f, 0.0722f));
        _682 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _689 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_682 < (uint)170000), _682, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _690 = WaveReadLaneFirst(_689);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _691 = max(_690, 0.0f);
        _698 = _625 * 3.2307692f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _702 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_698 + TEXCOORD.y)));
        _706 = dot(float3(_702.x, _702.y, _702.z), float3(0.2126f, 0.7152f, 0.0722f));
        _707 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _714 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_707 < (uint)170000), _707, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _715 = WaveReadLaneFirst(_714);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _716 = max(_715, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _726 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _698)));
        _730 = dot(float3(_726.x, _726.y, _726.z), float3(0.2126f, 0.7152f, 0.0722f));
        _731 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _738 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_731 < (uint)170000), _731, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _739 = WaveReadLaneFirst(_738);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _740 = max(_739, 0.0f);
        _748 = _srcTargetSizeAndInv.z;
        _749 = _srcTargetSizeAndInv.w;
        _752 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _756 = dot(float3(_752.x, _752.y, _752.z), float3(0.2126f, 0.7152f, 0.0722f));
        _757 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _764 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_757 < (uint)170000), _757, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _765 = WaveReadLaneFirst(_764);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _766 = max(_765, 0.0f);
        _773 = _748 * 0.8307693f;
        _774 = _749 * 2.7692308f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _779 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_773 + TEXCOORD.x), (_774 + TEXCOORD.y)));
        _783 = dot(float3(_779.x, _779.y, _779.z), float3(0.2126f, 0.7152f, 0.0722f));
        _784 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _791 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_784 < (uint)170000), _784, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _792 = WaveReadLaneFirst(_791);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _793 = max(_792, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _804 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _773), (TEXCOORD.y - _774)));
        _808 = dot(float3(_804.x, _804.y, _804.z), float3(0.2126f, 0.7152f, 0.0722f));
        _809 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _816 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_809 < (uint)170000), _809, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _817 = WaveReadLaneFirst(_816);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _818 = max(_817, 0.0f);
        _825 = _748 * 1.9384615f;
        _826 = _749 * 6.4615383f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _831 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_825 + TEXCOORD.x), (_826 + TEXCOORD.y)));
        _835 = dot(float3(_831.x, _831.y, _831.z), float3(0.2126f, 0.7152f, 0.0722f));
        _836 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _843 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_836 < (uint)170000), _836, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _844 = WaveReadLaneFirst(_843);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _845 = max(_844, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _856 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _825), (TEXCOORD.y - _826)));
        _860 = dot(float3(_856.x, _856.y, _856.z), float3(0.2126f, 0.7152f, 0.0722f));
        _861 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _868 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_861 < (uint)170000), _861, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _869 = WaveReadLaneFirst(_868);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _870 = max(_869, 0.0f);
        _877 = _730 + _706;
        _885 = _681 + _657;
        _893 = _756 + _632;
        _938 = sin(_621 * 3.1415927f);
        _948 = saturate(exp2(log2(_938 * ((_621 * 3.0f) + 1.0f))));  // [sem: expr_sat]
        _950 = 0.35f - (saturate(pow(_938, 5.0f)) * 0.14999999f);
        _2327 = (((((_950 * _572) * (((((((((_885 + (_667 * (_653.x - _657))) + (_691 * (_677.x - _681))) + _783) + (_793 * (_779.x - _783))) + _808) + (_818 * (_804.x - _808))) * 0.31621623f) + (((_893 + (_642 * (_628.x - _632))) + (_766 * (_752.x - _756))) * 0.22702703f)) + (((((((_877 + (_716 * (_702.x - _706))) + (_740 * (_726.x - _730))) + _835) + (_845 * (_831.x - _835))) + _860) + (_870 * (_856.x - _860))) * 0.07027027f))) - _615) * _948) + _615);
        _2328 = (((((_950 * _573) * (((((((((_885 + (_667 * (_653.y - _657))) + (_691 * (_677.y - _681))) + _783) + (_793 * (_779.y - _783))) + _808) + (_818 * (_804.y - _808))) * 0.31621623f) + (((_893 + (_642 * (_628.y - _632))) + (_766 * (_752.y - _756))) * 0.22702703f)) + (((((((_877 + (_716 * (_702.y - _706))) + (_740 * (_726.y - _730))) + _835) + (_845 * (_831.y - _835))) + _860) + (_870 * (_856.y - _860))) * 0.07027027f))) - _616) * _948) + _616);
        _2329 = (((((_950 * _574) * (((((((((_885 + (_667 * (_653.z - _657))) + (_691 * (_677.z - _681))) + _783) + (_793 * (_779.z - _783))) + _808) + (_818 * (_804.z - _808))) * 0.31621623f) + (((_893 + (_642 * (_628.z - _632))) + (_766 * (_752.z - _756))) * 0.22702703f)) + (((((((_877 + (_716 * (_702.z - _706))) + (_740 * (_726.z - _730))) + _835) + (_845 * (_831.z - _835))) + _860) + (_870 * (_856.z - _860))) * 0.07027027f))) - _617) * _948) + _617);
      } else {
        _2327 = _615;
        _2328 = _616;
        _2329 = _617;
      }
    } else {
      _2327 = _615;
      _2328 = _616;
      _2329 = _617;
    }
  } else {
    _967 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _974 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_967 < (uint)170000), _967, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._chromaticAberrationStrength;
    _975 = WaveReadLaneFirst(_974);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _976 = max(_975, 0.0f);
    if (!(_976 <= 0.0f)) {
      _1006 = _bufferSizeAndInvSize.x;
      _1007 = _bufferSizeAndInvSize.y;
      _1008 = _bufferSizeAndInvSize.z;
      _1009 = _bufferSizeAndInvSize.w;
      _1013 = (_976 * 0.00046296295f) * _1007;
      _1014 = _254 + -1.0f;
      _1019 = (_1006 / max(_1007, 1.0f)) * _253;
      _1023 = sqrt((_1019 * _1019) + (_1014 * _1014));
      _1024 = (_1023 > 0.0001f);
      _1025 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _1032 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1025 < (uint)170000), _1025, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._chromaticAberrationFalloff;
      _1033 = WaveReadLaneFirst(_1032);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _1035 = saturate(saturate(max(abs(_253), abs(_1014))));  // [sem: expr_sat]
      // [sem: expr_sat]
      _1053 = saturate((min((min(_246, (1.0f - _246)) * _1006), (min(_247, (1.0f - _247)) * _1007)) + -0.5f) / (_1013 + 0.5f));
      _1058 = ((_1053 * _1053) * exp2(log2((_1035 * _1035) * (3.0f - (_1035 * 2.0f))) * max(_1033, 0.001f))) * (3.0f - (_1053 * 2.0f));
      if (!(_1058 <= 0.0001f)) {
        _1090 = _1058 * _1013;
        _1092 = (_1090 * _1008) * select(_1024, (_1019 / _1023), 0.0f);
        _1094 = (_1090 * _1009) * select(_1024, (_1014 / _1023), 0.0f);
        _1095 = _1008 * 0.5f;
        _1096 = _1009 * 0.5f;
        _1097 = 1.0f - _1095;
        _1098 = 1.0f - _1096;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1113 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_246 - (_1092 * 2.0f)), _1095), _1097), min(max((_247 - (_1094 * 2.0f)), _1096), _1098)));
        _1117 = dot(float3(_1113.x, _1113.y, _1113.z), float3(0.2126f, 0.7152f, 0.0722f));
        _1118 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1125 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1118 < (uint)170000), _1118, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1126 = WaveReadLaneFirst(_1125);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1135 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max(_246, _1095), _1097), min(max(_247, _1096), _1098)));
        _1139 = dot(float3(_1135.x, _1135.y, _1135.z), float3(0.2126f, 0.7152f, 0.0722f));
        _1140 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1147 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1140 < (uint)170000), _1140, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1148 = WaveReadLaneFirst(_1147);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _1149 = max(_1148, 0.0f);
        _1156 = (_1149 * (_1135.x - _1139)) + _1139;
        _1157 = (_1149 * (_1135.y - _1139)) + _1139;
        _1158 = (_1149 * (_1135.z - _1139)) + _1139;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1159 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_246 - _1092), _1095), _1097), min(max((_247 - _1094), _1096), _1098)));
        _1163 = dot(float3(_1159.x, _1159.y, _1159.z), float3(0.2126f, 0.7152f, 0.0722f));
        _1164 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1171 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1164 < (uint)170000), _1164, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1172 = WaveReadLaneFirst(_1171);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _1178 = ((((max(_1126, 0.0f) * (_1113.x - _1117)) + _1117) - _1156) * 0.65f) + _1156;
        _1182 = (((_1163 - _1158) + (max(_1172, 0.0f) * (_1159.z - _1163))) * 0.65f) + _1158;
        _1189 = min(max(((dot(float3(_1156, _1157, _1158), float3(0.2126f, 0.7152f, 0.0722f)) + 0.0001f) / (dot(float3(_1178, _1157, _1182), float3(0.2126f, 0.7152f, 0.0722f)) + 0.0001f)), 0.75f), 1.25f);
        _1194 = (_1189 * _1178);
        _1195 = (_1189 * _1157);
        _1196 = (_1189 * _1182);
      } else {
        _1061 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_246, _247));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _1065 = dot(float3(_1061.x, _1061.y, _1061.z), float3(0.2126f, 0.7152f, 0.0722f));
        _1066 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1073 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1066 < (uint)170000), _1066, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1074 = WaveReadLaneFirst(_1073);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _1075 = max(_1074, 0.0f);
        _1194 = ((_1075 * (_1061.x - _1065)) + _1065);
        _1195 = ((_1075 * (_1061.y - _1065)) + _1065);
        _1196 = ((_1075 * (_1061.z - _1065)) + _1065);
      }
    } else {
      _980 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_246, _247));  // [sem: _3__36__0__0__g_sceneColor_sample]
      _984 = dot(float3(_980.x, _980.y, _980.z), float3(0.2126f, 0.7152f, 0.0722f));
      _985 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _992 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_985 < (uint)170000), _985, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
      _993 = WaveReadLaneFirst(_992);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _994 = max(_993, 0.0f);
      _1194 = ((_994 * (_980.x - _984)) + _984);
      _1195 = ((_994 * (_980.y - _984)) + _984);
      _1196 = ((_994 * (_980.z - _984)) + _984);
    }
    _1200 = sqrt((_228 * _228) + (_227 * _227));
    if (!or((_226 <= 0.0001f), (_1200 <= 1e-06f))) {
      _1205 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _1212 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1205 < (uint)170000), _1205, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._hazeStrength;
      _1213 = WaveReadLaneFirst(_1212);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _1218 = max(_1213, 0.0f) * _226;
      _1221 = min(((_1218 * 0.04f) + (_1200 * 0.7f)), 0.0028f);
      _1222 = _1221 * (_227 / _1200);
      _1223 = _1221 * (_228 / _1200);
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _1238 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_1222 + _246), 0.001f), 0.999f), min(max((_1223 + _247), 0.001f), 0.999f)));
      _1242 = dot(float3(_1238.x, _1238.y, _1238.z), float3(0.2126f, 0.7152f, 0.0722f));
      _1243 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _1250 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1243 < (uint)170000), _1243, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
      _1251 = WaveReadLaneFirst(_1250);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _1252 = max(_1251, 0.0f);
      _1259 = (_1252 * (_1238.x - _1242)) + _1242;
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _1263 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_246 - _1222), 0.001f), 0.999f), min(max((_247 - _1223), 0.001f), 0.999f)));
      _1267 = dot(float3(_1263.x, _1263.y, _1263.z), float3(0.2126f, 0.7152f, 0.0722f));
      _1268 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _1275 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1268 < (uint)170000), _1268, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
      _1276 = WaveReadLaneFirst(_1275);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _1277 = max(_1276, 0.0f);
      _1284 = (_1277 * (_1263.z - _1267)) + _1267;
      _1287 = min(max((_1218 * 18.0f), 0.0f), 0.14f);
      _1289 = 1.0f - (_1287 * 2.0f);
      _1302 = (_1289 * _1194) + (((_1267 + _1259) + (_1277 * (_1263.x - _1267))) * _1287);
      _1303 = (_1289 * _1195) + (((((_1252 * (_1238.y - _1242)) + _1242) + _1267) + (_1277 * (_1263.y - _1267))) * _1287);
      _1304 = (_1289 * _1196) + ((((_1252 * (_1238.z - _1242)) + _1242) + _1284) * _1287);
      _1305 = _1287 * 0.45f;
      _1316 = (lerp(_1302, _1259, _1305));  // [sem: blended]
      _1317 = (lerp(_1303, _1195, _1305));  // [sem: blended]
      _1318 = (lerp(_1304, _1284, _1305));  // [sem: blended]
    } else {
      _1316 = _1194;  // [sem: blended]
      _1317 = _1195;  // [sem: blended]
      _1318 = _1196;  // [sem: blended]
    }
    if (!(_358 <= 0.0f)) {
      _1322 = _seaBaseline;
      _1325 = (_1322 - _294) / max(_358, 0.05f);
      _1331 = ((_1325 * _357) + _293);
      _1332 = ((_1325 * _359) + _295);
    } else {
      _1331 = _293;
      _1332 = _295;
    }
    _1333 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1340 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1333 < (uint)170000), _1333, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSpeed;
    _1341 = WaveReadLaneFirst(_1340);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1342 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1349 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1342 < (uint)170000), _1342, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsWorldScale;
    _1350 = WaveReadLaneFirst(_1349);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1351 = max(_1350, 0.001f);
    _1352 = 1.0f / _1351;
    _1354 = _time.x;
    _1355 = _1354 * _1341;
    _1358 = _1352 * _1332;
    _1359 = (_1352 * _1331) + (_1355 * 0.75f);
    _1360 = -1.0f / _1351;
    _1362 = _1360 * _1332;
    _1363 = _1355 + (_1360 * _1331);
    _1364 = ddx_coarse(_1359);
    _1365 = ddx_coarse(_1358);
    _1366 = ddy_coarse(_1359);
    _1367 = ddy_coarse(_1358);
    _1368 = ddx_coarse(_1363);
    _1369 = ddx_coarse(_1362);
    _1370 = ddy_coarse(_1363);
    _1371 = ddy_coarse(_1362);
    _1372 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1379 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1372 < (uint)170000), _1372, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit;
    _1380 = WaveReadLaneFirst(_1379);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1381 = _1380 + _1359;
    _1383 = _1358 - _1380;
    _1385 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1392 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1385 < (uint)170000), _1385, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1393 = WaveReadLaneFirst(_1392);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1402 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1409 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1402 < (uint)170000), _1402, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1410 = WaveReadLaneFirst(_1409);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1419 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1426 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1419 < (uint)170000), _1419, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1427 = WaveReadLaneFirst(_1426);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1436 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1443 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1436 < (uint)170000), _1436, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit;
    _1444 = WaveReadLaneFirst(_1443);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1445 = _1444 + _1363;
    _1447 = _1362 - _1444;
    _1449 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1456 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1449 < (uint)170000), _1449, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1457 = WaveReadLaneFirst(_1456);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1466 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1473 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1466 < (uint)170000), _1466, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1474 = WaveReadLaneFirst(_1473);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1483 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1490 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1483 < (uint)170000), _1483, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1491 = WaveReadLaneFirst(_1490);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1503 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1510 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1503 < (uint)170000), _1503, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSmallWorldScale;
    _1511 = WaveReadLaneFirst(_1510);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1512 = max(_1511, 0.001f);
    _1513 = 1.0f / _1512;
    _1515 = _time.x;
    _1516 = _1515 * _1341;
    _1521 = ((_1516 * 1.15f) + 0.37f) + (_1513 * _1331);
    _1522 = (_1513 * _1332) + 0.61f;
    _1523 = -1.0f / _1512;
    _1528 = ((_1516 * 1.35f) + -0.61f) + (_1523 * _1331);
    _1529 = (_1523 * _1332) + -0.37f;
    _1530 = ddx_coarse(_1521);
    _1531 = ddx_coarse(_1522);
    _1532 = ddy_coarse(_1521);
    _1533 = ddy_coarse(_1522);
    _1534 = ddx_coarse(_1528);
    _1535 = ddx_coarse(_1529);
    _1536 = ddy_coarse(_1528);
    _1537 = ddy_coarse(_1529);
    _1538 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1545 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1538 < (uint)170000), _1538, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit;
    _1546 = WaveReadLaneFirst(_1545);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1547 = _1546 + _1521;
    _1549 = _1522 - _1546;
    _1551 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1558 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1551 < (uint)170000), _1551, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1559 = WaveReadLaneFirst(_1558);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1568 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1575 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1568 < (uint)170000), _1568, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1576 = WaveReadLaneFirst(_1575);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1585 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1592 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1585 < (uint)170000), _1585, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1593 = WaveReadLaneFirst(_1592);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1602 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1609 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1602 < (uint)170000), _1602, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit;
    _1610 = WaveReadLaneFirst(_1609);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1611 = _1610 + _1528;
    _1613 = _1529 - _1610;
    _1615 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1622 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1615 < (uint)170000), _1615, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1623 = WaveReadLaneFirst(_1622);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1632 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1639 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1632 < (uint)170000), _1632, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1640 = WaveReadLaneFirst(_1639);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1649 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1656 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1649 < (uint)170000), _1649, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1657 = WaveReadLaneFirst(_1656);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1669 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1676 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1669 < (uint)170000), _1669, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSmallStrength;
    _1677 = WaveReadLaneFirst(_1676);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1684 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1691 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1684 < (uint)170000), _1684, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTint;
    _1692 = WaveReadLaneFirst(_1691);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1695 = (float)((uint)((uint)(((uint)((uint)(_1692)) >> 16) & 255)));
    _1698 = (float)((uint)((uint)(((uint)((uint)(_1692)) >> 8) & 255)));
    _1700 = (float)((uint)((uint)(_1692 & 255)));
    _1728 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1735 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1728 < (uint)170000), _1728, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsStrength;
    _1736 = WaveReadLaneFirst(_1735);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1738 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1745 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1738 < (uint)170000), _1738, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsLuminanceMaskStrength;
    _1746 = WaveReadLaneFirst(_1745);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1751 = (min(max(_1746, 0.0f), 1.0f) * (dot(float3(_1316, _1317, _1318), float3(0.2126f, 0.7152f, 0.0722f)) + -1.0f)) + 1.0f;
    _1752 = _294 + 0.1f;
    _1754 = _viewPos.x;
    _1755 = _viewPos.y;
    _1756 = _viewPos.z;
    _1757 = _293 - _1754;
    _1759 = _295 - _1756;
    _1761 = _waterDepthFieldSize.x;
    _1763 = (_1761 + -1.0f) * 0.5f;
    _1765 = _waterDepthMinMax.z;
    _1766 = abs(_1757);
    _1768 = abs(_1759);
    if (and(and(((_1766 - _1763) < 0.0f), (((1.0f - _1765) + abs(_1752 - _1755)) < 0.0f)), ((_1768 - _1763) < 0.0f))) {
      _1779 = _waterDepthFieldSize.z;
      _1780 = _waterDepthFieldSize.w;
      _1782 = _1780 * _1759;
      _1783 = (_1779 * _1757) + 0.5f;
      _1784 = _1782 + 0.5f;
      if (!or((_1784 >= 1.0f), or((_1784 <= 0.0f), or((_1783 <= 0.0f), (_1783 >= 1.0f))))) {
        _1793 = 0.5f - _1782;
        // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
        _1796 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1783, _1793), 0.0f);
        _1799 = _waterDepthDetailFieldSize.x;
        _1800 = _waterDepthDetailFieldSize.y;
        _1806 = _waterDepthMinMax.y;
        _1807 = _waterDepthMinMax.x;
        _1808 = _1806 - _1807;
        _1810 = (_1755 + _1765) - _1807;
        if (and((_1766 < (_1799 * 0.5f)), (_1768 < (_1800 * 0.5f)))) {
          _1812 = _waterDepthDetailFieldSize.z;
          _1813 = _waterDepthDetailFieldSize.w;
          _1826 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_1812 * _1757) + 0.5f), (0.5f - (_1813 * _1759))), 0.0f)).x);
        } else {
          _1826 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1783, _1793), 0.0f)).x);
        }
        _1832 = select((_1826 < 1.0f), (_1810 - (_1826 * _1808)), -10000.0f);
        _1834 = select((_1796.x < 1.0f), (_1810 - (_1808 * _1796.x)), -10000.0f);
        _1836 = _isAirPocketRendered;
        if (!(_1836 == 0)) {
          _1840 = _airPocketDepthFieldSize.z;
          _1841 = _airPocketDepthFieldSize.w;
          _1844 = (_1840 * _1757) + 0.5f;
          _1845 = 0.5f - (_1841 * _1759);
          // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
          _1848 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1844, _1845), 0.0f);
          // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
          _1851 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1844, _1845), 0.0f);
          _1854 = _airPocketDepthMinMax.z;
          _1855 = _airPocketDepthMinMax.y;
          _1856 = _airPocketDepthMinMax.x;
          _1857 = _1855 - _1856;
          _1860 = (_1854 + _1755) - _1856;
          _1869 = select((_1848.x < 1.0f), (_1860 - (_1857 * _1848.x)), -10000.0f);
          _1870 = select((_1851.x < 1.0f), (_1860 - (_1857 * _1851.x)), -10000.0f);
        } else {
          _1869 = -10000.0f;
          _1870 = -10000.0f;
        }
        if (and(and((_1752 >= _1834), (_1752 < _1832)), or((_1752 > _1869), (_1752 < _1870)))) {
          _1883 = select((_1870 < _1834), 0.0f, 1.0f) * select((_1832 < _1869), 0.0f, 1.0f);
          _1896 = (_1883 * ((_1870 - _1832) + (select((_1752 < _1869), 0.0f, 1.0f) * (_1832 - _1870)))) + _1832;
          _1901 = (((select((_1832 < _1870), 0.0f, 1.0f) * select((_1869 < _1832), 0.0f, 1.0f)) * (1.0f - _1883)) * (_1870 - _1896)) + _1896;
          _1908 = true;
          _1909 = select((abs(_1901 - _1832) < 0.0001f), 0.5f, 16.0f);
          _1910 = (_1752 - _1901);
        } else {
          _1908 = false;
          _1909 = 16.0f;
          _1910 = 0.0f;
        }
      } else {
        _1908 = false;
        _1909 = 16.0f;
        _1910 = 0.0f;
      }
    } else {
      _1908 = false;
      _1909 = 16.0f;
      _1910 = 0.0f;
    }
    _1911 = abs(_1910);
    if (_1908) {
      _1916 = saturate(_1911 * 2.0f);  // [sem: expr_sat]
    } else {
      _1916 = 0.0f;  // [sem: expr_sat]
    }
    _1925 = _seaBaseline;
    _1930 = saturate((abs((_1752 - _1910) - _1925) + -0.5f) * 2.0f);  // [sem: expr_sat]
    _1938 = ((_1916 * _368) * exp2(log2(1.0f - saturate(_1911 * 0.02f)) * _1909)) * (1.0f - ((_1930 * _1930) * (3.0f - (_1930 * 2.0f))));
    _1940 = _nearFarProj.x;
    _1945 = saturate((max((_1940 / _256), 0.0f) + -40.0f) * 0.025f);  // [sem: expr_sat]
    _1950 = 1.0f - ((_1945 * _1945) * (3.0f - (_1945 * 2.0f)));
    _1956 = _1736 * ((_366 * _366) * 10.0f);
    _1973 = ((_1316 * _572) + _575) + (((((_1956 * ((_1677 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1559 < (uint)65000), _1559, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1547, (_1546 + _1522)), float2(_1530, _1531), float2(_1532, _1533), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1623 < (uint)65000), _1623, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1611, (_1610 + _1529)), float2(_1534, _1535), float2(_1536, _1537), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1393 < (uint)65000), _1393, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1381, (_1380 + _1358)), float2(_1364, _1365), float2(_1366, _1367), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1457 < (uint)65000), _1457, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1445, (_1444 + _1362)), float2(_1368, _1369), float2(_1370, _1371), int2(0, 0)))).x)))) * select(((_1695 * 0.003921569f) < 0.04045f), (_1695 * 0.000303527f), exp2(log2((_1695 * 0.003717127f) + 0.052132703f) * 2.4f))) * _1751) * _1938) * _1950);
    _1975 = ((_1317 * _573) + _576) + (((((_1956 * ((_1677 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1576 < (uint)65000), _1576, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1547, _1549), float2(_1530, _1531), float2(_1532, _1533), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1640 < (uint)65000), _1640, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1611, _1613), float2(_1534, _1535), float2(_1536, _1537), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1410 < (uint)65000), _1410, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1381, _1383), float2(_1364, _1365), float2(_1366, _1367), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1474 < (uint)65000), _1474, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1445, _1447), float2(_1368, _1369), float2(_1370, _1371), int2(0, 0)))).x)))) * select(((_1698 * 0.003921569f) < 0.04045f), (_1698 * 0.000303527f), exp2(log2((_1698 * 0.003717127f) + 0.052132703f) * 2.4f))) * _1751) * _1938) * _1950);
    _1977 = ((_1318 * _574) + _577) + (((((_1956 * ((_1677 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1593 < (uint)65000), _1593, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_1521 - _1546), _1549), float2(_1530, _1531), float2(_1532, _1533), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1657 < (uint)65000), _1657, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_1528 - _1610), _1613), float2(_1534, _1535), float2(_1536, _1537), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1427 < (uint)65000), _1427, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_1359 - _1380), _1383), float2(_1364, _1365), float2(_1366, _1367), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1491 < (uint)65000), _1491, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_1363 - _1444), _1447), float2(_1368, _1369), float2(_1370, _1371), int2(0, 0)))).x)))) * select(((_1700 * 0.003921569f) < 0.04045f), (_1700 * 0.000303527f), exp2(log2((_1700 * 0.003717127f) + 0.052132703f) * 2.4f))) * _1751) * _1938) * _1950);
    if (_557) {
      _1981 = 1.0f - saturate(_558 * -25.0f);
      if (_1981 > 0.0f) {
        _1985 = _srcTargetSizeAndInv.w;
        _1988 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _1992 = dot(float3(_1988.x, _1988.y, _1988.z), float3(0.2126f, 0.7152f, 0.0722f));
        _1993 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2000 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1993 < (uint)170000), _1993, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2001 = WaveReadLaneFirst(_2000);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2002 = max(_2001, 0.0f);
        _2009 = _1985 * 1.3846154f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2013 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_2009 + TEXCOORD.y)));
        _2017 = dot(float3(_2013.x, _2013.y, _2013.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2018 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2025 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2018 < (uint)170000), _2018, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2026 = WaveReadLaneFirst(_2025);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2027 = max(_2026, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2037 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _2009)));
        _2041 = dot(float3(_2037.x, _2037.y, _2037.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2042 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2049 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2042 < (uint)170000), _2042, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2050 = WaveReadLaneFirst(_2049);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2051 = max(_2050, 0.0f);
        _2058 = _1985 * 3.2307692f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2062 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_2058 + TEXCOORD.y)));
        _2066 = dot(float3(_2062.x, _2062.y, _2062.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2067 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2074 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2067 < (uint)170000), _2067, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2075 = WaveReadLaneFirst(_2074);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2076 = max(_2075, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2086 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _2058)));
        _2090 = dot(float3(_2086.x, _2086.y, _2086.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2091 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2098 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2091 < (uint)170000), _2091, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2099 = WaveReadLaneFirst(_2098);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2100 = max(_2099, 0.0f);
        _2108 = _srcTargetSizeAndInv.z;
        _2109 = _srcTargetSizeAndInv.w;
        _2112 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _2116 = dot(float3(_2112.x, _2112.y, _2112.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2117 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2124 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2117 < (uint)170000), _2117, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2125 = WaveReadLaneFirst(_2124);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2126 = max(_2125, 0.0f);
        _2133 = _2108 * 0.8307693f;
        _2134 = _2109 * 2.7692308f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2139 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_2133 + TEXCOORD.x), (_2134 + TEXCOORD.y)));
        _2143 = dot(float3(_2139.x, _2139.y, _2139.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2144 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2151 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2144 < (uint)170000), _2144, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2152 = WaveReadLaneFirst(_2151);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2153 = max(_2152, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2164 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _2133), (TEXCOORD.y - _2134)));
        _2168 = dot(float3(_2164.x, _2164.y, _2164.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2169 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2176 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2169 < (uint)170000), _2169, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2177 = WaveReadLaneFirst(_2176);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2178 = max(_2177, 0.0f);
        _2185 = _2108 * 1.9384615f;
        _2186 = _2109 * 6.4615383f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2191 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_2185 + TEXCOORD.x), (_2186 + TEXCOORD.y)));
        _2195 = dot(float3(_2191.x, _2191.y, _2191.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2196 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2203 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2196 < (uint)170000), _2196, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2204 = WaveReadLaneFirst(_2203);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2205 = max(_2204, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2216 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _2185), (TEXCOORD.y - _2186)));
        _2220 = dot(float3(_2216.x, _2216.y, _2216.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2221 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2228 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2221 < (uint)170000), _2221, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2229 = WaveReadLaneFirst(_2228);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2230 = max(_2229, 0.0f);
        _2237 = _2090 + _2066;
        _2245 = _2041 + _2017;
        _2253 = _2116 + _1992;
        _2298 = sin(_1981 * 3.1415927f);
        _2308 = saturate(exp2(log2(_2298 * ((_1981 * 3.0f) + 1.0f))));  // [sem: expr_sat]
        _2310 = 0.35f - (saturate(pow(_2298, 5.0f)) * 0.14999999f);
        _2327 = (((((_2310 * _572) * (((((((((_2245 + (_2027 * (_2013.x - _2017))) + (_2051 * (_2037.x - _2041))) + _2143) + (_2153 * (_2139.x - _2143))) + _2168) + (_2178 * (_2164.x - _2168))) * 0.31621623f) + (((_2253 + (_2002 * (_1988.x - _1992))) + (_2126 * (_2112.x - _2116))) * 0.22702703f)) + (((((((_2237 + (_2076 * (_2062.x - _2066))) + (_2100 * (_2086.x - _2090))) + _2195) + (_2205 * (_2191.x - _2195))) + _2220) + (_2230 * (_2216.x - _2220))) * 0.07027027f))) - _1973) * _2308) + _1973);
        _2328 = (((((_2310 * _573) * (((((((((_2245 + (_2027 * (_2013.y - _2017))) + (_2051 * (_2037.y - _2041))) + _2143) + (_2153 * (_2139.y - _2143))) + _2168) + (_2178 * (_2164.y - _2168))) * 0.31621623f) + (((_2253 + (_2002 * (_1988.y - _1992))) + (_2126 * (_2112.y - _2116))) * 0.22702703f)) + (((((((_2237 + (_2076 * (_2062.y - _2066))) + (_2100 * (_2086.y - _2090))) + _2195) + (_2205 * (_2191.y - _2195))) + _2220) + (_2230 * (_2216.y - _2220))) * 0.07027027f))) - _1975) * _2308) + _1975);
        _2329 = (((((_2310 * _574) * (((((((((_2245 + (_2027 * (_2013.z - _2017))) + (_2051 * (_2037.z - _2041))) + _2143) + (_2153 * (_2139.z - _2143))) + _2168) + (_2178 * (_2164.z - _2168))) * 0.31621623f) + (((_2253 + (_2002 * (_1988.z - _1992))) + (_2126 * (_2112.z - _2116))) * 0.22702703f)) + (((((((_2237 + (_2076 * (_2062.z - _2066))) + (_2100 * (_2086.z - _2090))) + _2195) + (_2205 * (_2191.z - _2195))) + _2220) + (_2230 * (_2216.z - _2220))) * 0.07027027f))) - _1977) * _2308) + _1977);
      } else {
        _2327 = _1973;
        _2328 = _1975;
        _2329 = _1977;
      }
    } else {
      _2327 = _1973;
      _2328 = _1975;
      _2329 = _1977;
    }
  }
  _2330 = (uint)(SV_Position.y);
  _2332 = _etcParams.y;
  if (_2332 == 1.0f) {
    _2343 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _2330, 0)))).x) & 127)))) + 0.5f);
  } else {
    _2343 = 1.0f;
  }
  _2345 = _localToneMappingParams.w;
  _2346 = (_2345 > 0.0f);
  if (_2346) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_2327, _2328, _2329));
    _2606 = _rndx_tonemapped_color.x;
    _2607 = _rndx_tonemapped_color.y;
    _2608 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _2609 = _etcParams.z;
    if (_2609 == 0.0f) {
      _2612 = _etcParams.w;
      _2614 = 1.0f - abs(_2612);
      _2618 = saturate(_2612);  // [sem: _2612_sat]
      _2619 = (_2614 * _2606) + _2618;
      _2620 = (_2614 * _2607) + _2618;
      _2621 = (_2614 * _2608) + _2618;
      _2623 = _colorGradingParams.w;
      if (_2623 > 0.0f) {
        _2626 = saturate(_2623);  // [sem: _2623_sat]
        _2643 = (((max(0.0f, (1.0f - _2619)) - _2619) * _2626) + _2619);
        _2644 = (((max(0.0f, (1.0f - _2620)) - _2620) * _2626) + _2620);
        _2645 = (((max(0.0f, (1.0f - _2621)) - _2621) * _2626) + _2621);
      } else {
        _2643 = _2619;
        _2644 = _2620;
        _2645 = _2621;
      }
      _2646 = _userImageAdjust.x;
      _2647 = _userImageAdjust.y;
      _2651 = _2647 + 1.0f;
      _2655 = _2646 + 0.5f;
      _2656 = ((_2643 + -0.5f) * _2651) + _2655;
      _2657 = ((_2644 + -0.5f) * _2651) + _2655;
      _2658 = ((_2645 + -0.5f) * _2651) + _2655;
      _2660 = _colorBlind0.x;
      _2661 = _colorBlind0.y;
      _2662 = _colorBlind0.z;
      _2664 = _colorBlind1.x;
      _2665 = _colorBlind1.y;
      _2666 = _colorBlind1.z;
      _2668 = _colorBlind2.x;
      _2669 = _colorBlind2.y;
      _2670 = _colorBlind2.z;
      _2683 = _userImageAdjust.w;
      _2688 = 2.2f / ((min(max(_2683, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _2699 = exp2(log2(saturate(mad(_2662, _2658, mad(_2661, _2657, (_2660 * _2656))))) * _2688);
      _2700 = exp2(log2(saturate(mad(_2666, _2658, mad(_2665, _2657, (_2664 * _2656))))) * _2688);
      _2701 = exp2(log2(saturate(mad(_2670, _2658, mad(_2669, _2657, (_2668 * _2656))))) * _2688);
    } else {
      _2699 = _2606;
      _2700 = _2607;
      _2701 = _2608;
    }
  } else {
    _2699 = _2327;
    _2700 = _2328;
    _2701 = _2329;
  }
  if (_2332 > 1.0f) {
    _2710 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _2711 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_2332 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _2715 = saturate(1.0f - (dot(float2(_2710, _2711), float2(_2710, _2711)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _2720 = (_2715 * _2699);
    _2721 = (_2715 * _2700);
    _2722 = (_2715 * _2701);
  } else {
    _2720 = _2699;
    _2721 = _2700;
    _2722 = _2701;
  }
  _2723 = _etcParams.z;
  if (and(_2346, (_2723 > 0.0f))) {
    _2752 = select((_2720 <= 0.0031308f), (_2720 * 12.92f), (((pow(_2720, 0.41666666f)) * 1.055f) + -0.055f));
    _2753 = select((_2721 <= 0.0031308f), (_2721 * 12.92f), (((pow(_2721, 0.41666666f)) * 1.055f) + -0.055f));
    _2754 = select((_2722 <= 0.0031308f), (_2722 * 12.92f), (((pow(_2722, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _2752 = _2720;
    _2753 = _2721;
    _2754 = _2722;
  }
  if (!(!(_2332 >= 1.0f))) {
    _2758 = _viewDir.w;
    _2759 = (float)((uint)((uint)(_2330)));
    if (!(_2759 < _2758)) {
      _2763 = _screenSizeAndInvSize.y;
      if (!(_2759 >= (_2763 - _2758))) {
        _2768 = _2752;
        _2769 = _2753;
        _2770 = _2754;
      } else {
        _2768 = 0.0f;
        _2769 = 0.0f;
        _2770 = 0.0f;
      }
    } else {
      _2768 = 0.0f;
      _2769 = 0.0f;
      _2770 = 0.0f;
    }
  } else {
    _2768 = _2752;
    _2769 = _2753;
    _2770 = _2754;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_2768, _2769, _2770), _sunDirection.y, _moonDirection.y);
    _2768 = _rndx_final_color.x;
    _2769 = _rndx_final_color.y;
    _2770 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _2768;
  SV_Target.y = _2769;
  SV_Target.z = _2770;
  SV_Target.w = _2343;
  return SV_Target;
}
