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
  float _606;
  float _607;
  float _608;
  float _1191;
  float _1192;
  float _1193;
  float _1313;
  float _1314;
  float _1315;
  float _1328;
  float _1329;
  float _1823;
  float _1866;
  float _1867;
  bool _1905;
  float _1906;
  float _1907;
  float _1913;
  float _2324;
  float _2325;
  float _2326;
  float _2340;
  float _2545;
  float _2546;
  float _2547;
  float _2640;
  float _2641;
  float _2642;
  float _2696;
  float _2697;
  float _2698;
  float _2717;
  float _2718;
  float _2719;
  float _2749;
  float _2750;
  float _2751;
  float _2765;
  float _2766;
  float _2767;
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
  float4 _580;
  float _585;
  int _586;
  float _593;
  float _594;
  float _595;
  float _612;
  float _613;
  float _614;
  float _618;
  float _622;
  float4 _625;
  float _629;
  int _630;
  float _637;
  float _638;
  float _639;
  float _646;
  float4 _650;
  float _654;
  int _655;
  float _662;
  float _663;
  float _664;
  float4 _674;
  float _678;
  int _679;
  float _686;
  float _687;
  float _688;
  float _695;
  float4 _699;
  float _703;
  int _704;
  float _711;
  float _712;
  float _713;
  float4 _723;
  float _727;
  int _728;
  float _735;
  float _736;
  float _737;
  float _745;
  float _746;
  float4 _749;
  float _753;
  int _754;
  float _761;
  float _762;
  float _763;
  float _770;
  float _771;
  float4 _776;
  float _780;
  int _781;
  float _788;
  float _789;
  float _790;
  float4 _801;
  float _805;
  int _806;
  float _813;
  float _814;
  float _815;
  float _822;
  float _823;
  float4 _828;
  float _832;
  int _833;
  float _840;
  float _841;
  float _842;
  float4 _853;
  float _857;
  int _858;
  float _865;
  float _866;
  float _867;
  float _874;
  float _882;
  float _890;
  float _935;
  float _945;
  float _947;
  int _964;
  float _971;
  float _972;
  float _973;
  float4 _977;
  float _981;
  int _982;
  float _989;
  float _990;
  float _991;
  float _1003;
  float _1004;
  float _1005;
  float _1006;
  float _1010;
  float _1011;
  float _1016;
  float _1020;
  bool _1021;
  int _1022;
  float _1029;
  float _1030;
  float _1032;
  float _1050;
  float _1055;
  float4 _1058;
  float _1062;
  int _1063;
  float _1070;
  float _1071;
  float _1072;
  float _1087;
  float _1089;
  float _1091;
  float _1092;
  float _1093;
  float _1094;
  float _1095;
  float4 _1110;
  float _1114;
  int _1115;
  float _1122;
  float _1123;
  float4 _1132;
  float _1136;
  int _1137;
  float _1144;
  float _1145;
  float _1146;
  float _1153;
  float _1154;
  float _1155;
  float4 _1156;
  float _1160;
  int _1161;
  float _1168;
  float _1169;
  float _1175;
  float _1179;
  float _1186;
  float _1197;
  int _1202;
  float _1209;
  float _1210;
  float _1215;
  float _1218;
  float _1219;
  float _1220;
  float4 _1235;
  float _1239;
  int _1240;
  float _1247;
  float _1248;
  float _1249;
  float _1256;
  float4 _1260;
  float _1264;
  int _1265;
  float _1272;
  float _1273;
  float _1274;
  float _1281;
  float _1284;
  float _1286;
  float _1299;
  float _1300;
  float _1301;
  float _1302;
  float _1319;
  float _1322;
  int _1330;
  float _1337;
  float _1338;
  int _1339;
  float _1346;
  float _1347;
  float _1348;
  float _1349;
  float _1351;
  float _1352;
  float _1355;
  float _1356;
  float _1357;
  float _1359;
  float _1360;
  float _1361;
  float _1362;
  float _1363;
  float _1364;
  float _1365;
  float _1366;
  float _1367;
  float _1368;
  int _1369;
  float _1376;
  float _1377;
  float _1378;
  float _1380;
  int _1382;
  int _1389;
  int _1390;
  int _1399;
  int _1406;
  int _1407;
  int _1416;
  int _1423;
  int _1424;
  int _1433;
  float _1440;
  float _1441;
  float _1442;
  float _1444;
  int _1446;
  int _1453;
  int _1454;
  int _1463;
  int _1470;
  int _1471;
  int _1480;
  int _1487;
  int _1488;
  int _1500;
  float _1507;
  float _1508;
  float _1509;
  float _1510;
  float _1512;
  float _1513;
  float _1518;
  float _1519;
  float _1520;
  float _1525;
  float _1526;
  float _1527;
  float _1528;
  float _1529;
  float _1530;
  float _1531;
  float _1532;
  float _1533;
  float _1534;
  int _1535;
  float _1542;
  float _1543;
  float _1544;
  float _1546;
  int _1548;
  int _1555;
  int _1556;
  int _1565;
  int _1572;
  int _1573;
  int _1582;
  int _1589;
  int _1590;
  int _1599;
  float _1606;
  float _1607;
  float _1608;
  float _1610;
  int _1612;
  int _1619;
  int _1620;
  int _1629;
  int _1636;
  int _1637;
  int _1646;
  int _1653;
  int _1654;
  int _1666;
  float _1673;
  float _1674;
  int _1681;
  int _1688;
  int _1689;
  float _1692;
  float _1695;
  float _1697;
  int _1725;
  float _1732;
  float _1733;
  int _1735;
  float _1742;
  float _1743;
  float _1748;
  float _1749;
  float _1751;
  float _1752;
  float _1753;
  float _1754;
  float _1756;
  float _1758;
  float _1760;
  float _1762;
  float _1763;
  float _1765;
  float _1776;
  float _1777;
  float _1779;
  float _1780;
  float _1781;
  float _1790;
  float _1793;
  float _1796;
  float _1797;
  float _1803;
  float _1804;
  float _1805;
  float _1807;
  float _1809;
  float _1810;
  float _1829;
  float _1831;
  int _1833;
  float _1837;
  float _1838;
  float _1841;
  float _1842;
  float _1845;
  float _1848;
  float _1851;
  float _1852;
  float _1853;
  float _1854;
  float _1857;
  float _1880;
  float _1893;
  float _1898;
  float _1908;
  float _1922;
  float _1927;
  float _1935;
  float _1937;
  float _1942;
  float _1947;
  float _1953;
  float _1970;
  float _1972;
  float _1974;
  float _1978;
  float _1982;
  float4 _1985;
  float _1989;
  int _1990;
  float _1997;
  float _1998;
  float _1999;
  float _2006;
  float4 _2010;
  float _2014;
  int _2015;
  float _2022;
  float _2023;
  float _2024;
  float4 _2034;
  float _2038;
  int _2039;
  float _2046;
  float _2047;
  float _2048;
  float _2055;
  float4 _2059;
  float _2063;
  int _2064;
  float _2071;
  float _2072;
  float _2073;
  float4 _2083;
  float _2087;
  int _2088;
  float _2095;
  float _2096;
  float _2097;
  float _2105;
  float _2106;
  float4 _2109;
  float _2113;
  int _2114;
  float _2121;
  float _2122;
  float _2123;
  float _2130;
  float _2131;
  float4 _2136;
  float _2140;
  int _2141;
  float _2148;
  float _2149;
  float _2150;
  float4 _2161;
  float _2165;
  int _2166;
  float _2173;
  float _2174;
  float _2175;
  float _2182;
  float _2183;
  float4 _2188;
  float _2192;
  int _2193;
  float _2200;
  float _2201;
  float _2202;
  float4 _2213;
  float _2217;
  int _2218;
  float _2225;
  float _2226;
  float _2227;
  float _2234;
  float _2242;
  float _2250;
  float _2295;
  float _2305;
  float _2307;
  uint _2327;
  float _2329;
  float _2342;
  bool _2343;
  float _2346;
  float _2348;
  float _2349;
  float _2372;
  float _2373;
  float _2374;
  float _2376;
  float _2377;
  float _2378;
  float _2380;
  float _2381;
  float _2382;
  float _2398;
  float _2399;
  float _2400;
  float _2401;
  float _2402;
  float _2409;
  float _2410;
  float _2411;
  float _2430;
  float _2431;
  float _2432;
  float _2433;
  float _2434;
  float _2435;
  float _2436;
  float _2437;
  float _2438;
  float _2484;
  float _2485;
  float _2486;
  float _2487;
  float _2488;
  float _2489;
  float _2490;
  float _2492;
  int _2494;
  float _2498;
  float _2507;
  float _2508;
  float _2509;
  float _2510;
  float _2516;
  float _2519;
  float _2526;
  float _2527;
  float _2528;
  float _2557;
  float _2582;
  float _2583;
  float _2584;
  float _2603;
  float _2604;
  float _2605;
  float _2606;
  float _2609;
  float _2611;
  float _2615;
  float _2616;
  float _2617;
  float _2618;
  float _2620;
  float _2623;
  float _2643;
  float _2644;
  float _2648;
  float _2652;
  float _2653;
  float _2654;
  float _2655;
  float _2657;
  float _2658;
  float _2659;
  float _2661;
  float _2662;
  float _2663;
  float _2665;
  float _2666;
  float _2667;
  float _2680;
  float _2685;
  float _2707;
  float _2708;
  float _2712;
  float _2720;
  float _2755;
  float _2756;
  float _2760;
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
  if (or((_368 <= 0.0f), (!_557))) {
    _580 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    if (_557) {
      _585 = dot(float3(_580.x, _580.y, _580.z), float3(0.2126f, 0.7152f, 0.0722f));
      _586 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _593 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_586 < (uint)170000), _586, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
      _594 = WaveReadLaneFirst(_593);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _595 = max(_594, 0.0f);
      _606 = ((_595 * (_580.x - _585)) + _585);
      _607 = ((_595 * (_580.y - _585)) + _585);
      _608 = ((_595 * (_580.z - _585)) + _585);
    } else {
      _606 = _580.x;
      _607 = _580.y;
      _608 = _580.z;
    }
    _612 = (_606 * _572) + _38.x;
    _613 = (_607 * _573) + _38.y;
    _614 = (_608 * _574) + _38.z;
    if (_557) {
      _618 = 1.0f - saturate(_558 * -25.0f);
      if (_618 > 0.0f) {
        _622 = _srcTargetSizeAndInv.w;
        _625 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _629 = dot(float3(_625.x, _625.y, _625.z), float3(0.2126f, 0.7152f, 0.0722f));
        _630 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _637 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_630 < (uint)170000), _630, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _638 = WaveReadLaneFirst(_637);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _639 = max(_638, 0.0f);
        _646 = _622 * 1.3846154f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _650 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_646 + TEXCOORD.y)));
        _654 = dot(float3(_650.x, _650.y, _650.z), float3(0.2126f, 0.7152f, 0.0722f));
        _655 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _662 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_655 < (uint)170000), _655, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _663 = WaveReadLaneFirst(_662);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _664 = max(_663, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _674 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _646)));
        _678 = dot(float3(_674.x, _674.y, _674.z), float3(0.2126f, 0.7152f, 0.0722f));
        _679 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _686 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_679 < (uint)170000), _679, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _687 = WaveReadLaneFirst(_686);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _688 = max(_687, 0.0f);
        _695 = _622 * 3.2307692f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _699 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_695 + TEXCOORD.y)));
        _703 = dot(float3(_699.x, _699.y, _699.z), float3(0.2126f, 0.7152f, 0.0722f));
        _704 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _711 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_704 < (uint)170000), _704, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _712 = WaveReadLaneFirst(_711);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _713 = max(_712, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _723 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _695)));
        _727 = dot(float3(_723.x, _723.y, _723.z), float3(0.2126f, 0.7152f, 0.0722f));
        _728 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _735 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_728 < (uint)170000), _728, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _736 = WaveReadLaneFirst(_735);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _737 = max(_736, 0.0f);
        _745 = _srcTargetSizeAndInv.z;
        _746 = _srcTargetSizeAndInv.w;
        _749 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _753 = dot(float3(_749.x, _749.y, _749.z), float3(0.2126f, 0.7152f, 0.0722f));
        _754 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _761 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_754 < (uint)170000), _754, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _762 = WaveReadLaneFirst(_761);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _763 = max(_762, 0.0f);
        _770 = _745 * 0.8307693f;
        _771 = _746 * 2.7692308f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _776 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_770 + TEXCOORD.x), (_771 + TEXCOORD.y)));
        _780 = dot(float3(_776.x, _776.y, _776.z), float3(0.2126f, 0.7152f, 0.0722f));
        _781 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _788 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_781 < (uint)170000), _781, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _789 = WaveReadLaneFirst(_788);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _790 = max(_789, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _801 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _770), (TEXCOORD.y - _771)));
        _805 = dot(float3(_801.x, _801.y, _801.z), float3(0.2126f, 0.7152f, 0.0722f));
        _806 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _813 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_806 < (uint)170000), _806, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _814 = WaveReadLaneFirst(_813);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _815 = max(_814, 0.0f);
        _822 = _745 * 1.9384615f;
        _823 = _746 * 6.4615383f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _828 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_822 + TEXCOORD.x), (_823 + TEXCOORD.y)));
        _832 = dot(float3(_828.x, _828.y, _828.z), float3(0.2126f, 0.7152f, 0.0722f));
        _833 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _840 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_833 < (uint)170000), _833, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _841 = WaveReadLaneFirst(_840);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _842 = max(_841, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _853 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _822), (TEXCOORD.y - _823)));
        _857 = dot(float3(_853.x, _853.y, _853.z), float3(0.2126f, 0.7152f, 0.0722f));
        _858 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _865 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_858 < (uint)170000), _858, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _866 = WaveReadLaneFirst(_865);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _867 = max(_866, 0.0f);
        _874 = _727 + _703;
        _882 = _678 + _654;
        _890 = _753 + _629;
        _935 = sin(_618 * 3.1415927f);
        _945 = saturate(exp2(log2(_935 * ((_618 * 3.0f) + 1.0f))));  // [sem: expr_sat]
        _947 = 0.35f - (saturate(pow(_935, 5.0f)) * 0.14999999f);
        _2324 = (((((_947 * _572) * (((((((((_882 + (_664 * (_650.x - _654))) + (_688 * (_674.x - _678))) + _780) + (_790 * (_776.x - _780))) + _805) + (_815 * (_801.x - _805))) * 0.31621623f) + (((_890 + (_639 * (_625.x - _629))) + (_763 * (_749.x - _753))) * 0.22702703f)) + (((((((_874 + (_713 * (_699.x - _703))) + (_737 * (_723.x - _727))) + _832) + (_842 * (_828.x - _832))) + _857) + (_867 * (_853.x - _857))) * 0.07027027f))) - _612) * _945) + _612);
        _2325 = (((((_947 * _573) * (((((((((_882 + (_664 * (_650.y - _654))) + (_688 * (_674.y - _678))) + _780) + (_790 * (_776.y - _780))) + _805) + (_815 * (_801.y - _805))) * 0.31621623f) + (((_890 + (_639 * (_625.y - _629))) + (_763 * (_749.y - _753))) * 0.22702703f)) + (((((((_874 + (_713 * (_699.y - _703))) + (_737 * (_723.y - _727))) + _832) + (_842 * (_828.y - _832))) + _857) + (_867 * (_853.y - _857))) * 0.07027027f))) - _613) * _945) + _613);
        _2326 = (((((_947 * _574) * (((((((((_882 + (_664 * (_650.z - _654))) + (_688 * (_674.z - _678))) + _780) + (_790 * (_776.z - _780))) + _805) + (_815 * (_801.z - _805))) * 0.31621623f) + (((_890 + (_639 * (_625.z - _629))) + (_763 * (_749.z - _753))) * 0.22702703f)) + (((((((_874 + (_713 * (_699.z - _703))) + (_737 * (_723.z - _727))) + _832) + (_842 * (_828.z - _832))) + _857) + (_867 * (_853.z - _857))) * 0.07027027f))) - _614) * _945) + _614);
      } else {
        _2324 = _612;
        _2325 = _613;
        _2326 = _614;
      }
    } else {
      _2324 = _612;
      _2325 = _613;
      _2326 = _614;
    }
  } else {
    _964 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _971 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_964 < (uint)170000), _964, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._chromaticAberrationStrength;
    _972 = WaveReadLaneFirst(_971);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _973 = max(_972, 0.0f);
    if (!(_973 <= 0.0f)) {
      _1003 = _bufferSizeAndInvSize.x;
      _1004 = _bufferSizeAndInvSize.y;
      _1005 = _bufferSizeAndInvSize.z;
      _1006 = _bufferSizeAndInvSize.w;
      _1010 = (_973 * 0.00046296295f) * _1004;
      _1011 = _254 + -1.0f;
      _1016 = (_1003 / max(_1004, 1.0f)) * _253;
      _1020 = sqrt((_1016 * _1016) + (_1011 * _1011));
      _1021 = (_1020 > 0.0001f);
      _1022 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _1029 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1022 < (uint)170000), _1022, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._chromaticAberrationFalloff;
      _1030 = WaveReadLaneFirst(_1029);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _1032 = saturate(saturate(max(abs(_253), abs(_1011))));  // [sem: expr_sat]
      // [sem: expr_sat]
      _1050 = saturate((min((min(_246, (1.0f - _246)) * _1003), (min(_247, (1.0f - _247)) * _1004)) + -0.5f) / (_1010 + 0.5f));
      _1055 = ((_1050 * _1050) * exp2(log2((_1032 * _1032) * (3.0f - (_1032 * 2.0f))) * max(_1030, 0.001f))) * (3.0f - (_1050 * 2.0f));
      if (!(_1055 <= 0.0001f)) {
        _1087 = _1055 * _1010;
        _1089 = (_1087 * _1005) * select(_1021, (_1016 / _1020), 0.0f);
        _1091 = (_1087 * _1006) * select(_1021, (_1011 / _1020), 0.0f);
        _1092 = _1005 * 0.5f;
        _1093 = _1006 * 0.5f;
        _1094 = 1.0f - _1092;
        _1095 = 1.0f - _1093;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1110 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_246 - (_1089 * 2.0f)), _1092), _1094), min(max((_247 - (_1091 * 2.0f)), _1093), _1095)));
        _1114 = dot(float3(_1110.x, _1110.y, _1110.z), float3(0.2126f, 0.7152f, 0.0722f));
        _1115 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1122 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1115 < (uint)170000), _1115, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1123 = WaveReadLaneFirst(_1122);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1132 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max(_246, _1092), _1094), min(max(_247, _1093), _1095)));
        _1136 = dot(float3(_1132.x, _1132.y, _1132.z), float3(0.2126f, 0.7152f, 0.0722f));
        _1137 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1144 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1137 < (uint)170000), _1137, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1145 = WaveReadLaneFirst(_1144);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _1146 = max(_1145, 0.0f);
        _1153 = (_1146 * (_1132.x - _1136)) + _1136;
        _1154 = (_1146 * (_1132.y - _1136)) + _1136;
        _1155 = (_1146 * (_1132.z - _1136)) + _1136;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _1156 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_246 - _1089), _1092), _1094), min(max((_247 - _1091), _1093), _1095)));
        _1160 = dot(float3(_1156.x, _1156.y, _1156.z), float3(0.2126f, 0.7152f, 0.0722f));
        _1161 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1168 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1161 < (uint)170000), _1161, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1169 = WaveReadLaneFirst(_1168);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _1175 = ((((max(_1123, 0.0f) * (_1110.x - _1114)) + _1114) - _1153) * 0.65f) + _1153;
        _1179 = (((_1160 - _1155) + (max(_1169, 0.0f) * (_1156.z - _1160))) * 0.65f) + _1155;
        _1186 = min(max(((dot(float3(_1153, _1154, _1155), float3(0.2126f, 0.7152f, 0.0722f)) + 0.0001f) / (dot(float3(_1175, _1154, _1179), float3(0.2126f, 0.7152f, 0.0722f)) + 0.0001f)), 0.75f), 1.25f);
        _1191 = (_1186 * _1175);
        _1192 = (_1186 * _1154);
        _1193 = (_1186 * _1179);
      } else {
        _1058 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_246, _247));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _1062 = dot(float3(_1058.x, _1058.y, _1058.z), float3(0.2126f, 0.7152f, 0.0722f));
        _1063 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1070 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1063 < (uint)170000), _1063, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1071 = WaveReadLaneFirst(_1070);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _1072 = max(_1071, 0.0f);
        _1191 = ((_1072 * (_1058.x - _1062)) + _1062);
        _1192 = ((_1072 * (_1058.y - _1062)) + _1062);
        _1193 = ((_1072 * (_1058.z - _1062)) + _1062);
      }
    } else {
      _977 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_246, _247));  // [sem: _3__36__0__0__g_sceneColor_sample]
      _981 = dot(float3(_977.x, _977.y, _977.z), float3(0.2126f, 0.7152f, 0.0722f));
      _982 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _989 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_982 < (uint)170000), _982, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
      _990 = WaveReadLaneFirst(_989);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _991 = max(_990, 0.0f);
      _1191 = ((_991 * (_977.x - _981)) + _981);
      _1192 = ((_991 * (_977.y - _981)) + _981);
      _1193 = ((_991 * (_977.z - _981)) + _981);
    }
    _1197 = sqrt((_228 * _228) + (_227 * _227));
    if (!or((_226 <= 0.0001f), (_1197 <= 1e-06f))) {
      _1202 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _1209 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1202 < (uint)170000), _1202, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._hazeStrength;
      _1210 = WaveReadLaneFirst(_1209);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _1215 = max(_1210, 0.0f) * _226;
      _1218 = min(((_1215 * 0.04f) + (_1197 * 0.7f)), 0.0028f);
      _1219 = _1218 * (_227 / _1197);
      _1220 = _1218 * (_228 / _1197);
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _1235 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_1219 + _246), 0.001f), 0.999f), min(max((_1220 + _247), 0.001f), 0.999f)));
      _1239 = dot(float3(_1235.x, _1235.y, _1235.z), float3(0.2126f, 0.7152f, 0.0722f));
      _1240 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _1247 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1240 < (uint)170000), _1240, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
      _1248 = WaveReadLaneFirst(_1247);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _1249 = max(_1248, 0.0f);
      _1256 = (_1249 * (_1235.x - _1239)) + _1239;
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _1260 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(min(max((_246 - _1219), 0.001f), 0.999f), min(max((_247 - _1220), 0.001f), 0.999f)));
      _1264 = dot(float3(_1260.x, _1260.y, _1260.z), float3(0.2126f, 0.7152f, 0.0722f));
      _1265 = WaveReadLaneFirst(_35);
      // [sem: bindlessParameters_PostProcessUnderwater_load]
      _1272 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1265 < (uint)170000), _1265, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
      _1273 = WaveReadLaneFirst(_1272);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
      _1274 = max(_1273, 0.0f);
      _1281 = (_1274 * (_1260.z - _1264)) + _1264;
      _1284 = min(max((_1215 * 18.0f), 0.0f), 0.14f);
      _1286 = 1.0f - (_1284 * 2.0f);
      _1299 = (_1286 * _1191) + (((_1264 + _1256) + (_1274 * (_1260.x - _1264))) * _1284);
      _1300 = (_1286 * _1192) + (((((_1249 * (_1235.y - _1239)) + _1239) + _1264) + (_1274 * (_1260.y - _1264))) * _1284);
      _1301 = (_1286 * _1193) + ((((_1249 * (_1235.z - _1239)) + _1239) + _1281) * _1284);
      _1302 = _1284 * 0.45f;
      _1313 = (lerp(_1299, _1256, _1302));  // [sem: blended]
      _1314 = (lerp(_1300, _1192, _1302));  // [sem: blended]
      _1315 = (lerp(_1301, _1281, _1302));  // [sem: blended]
    } else {
      _1313 = _1191;  // [sem: blended]
      _1314 = _1192;  // [sem: blended]
      _1315 = _1193;  // [sem: blended]
    }
    if (!(_358 <= 0.0f)) {
      _1319 = _seaBaseline;
      _1322 = (_1319 - _294) / max(_358, 0.05f);
      _1328 = ((_1322 * _357) + _293);
      _1329 = ((_1322 * _359) + _295);
    } else {
      _1328 = _293;
      _1329 = _295;
    }
    _1330 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1337 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1330 < (uint)170000), _1330, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSpeed;
    _1338 = WaveReadLaneFirst(_1337);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1339 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1346 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1339 < (uint)170000), _1339, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsWorldScale;
    _1347 = WaveReadLaneFirst(_1346);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1348 = max(_1347, 0.001f);
    _1349 = 1.0f / _1348;
    _1351 = _time.x;
    _1352 = _1351 * _1338;
    _1355 = _1349 * _1329;
    _1356 = (_1349 * _1328) + (_1352 * 0.75f);
    _1357 = -1.0f / _1348;
    _1359 = _1357 * _1329;
    _1360 = _1352 + (_1357 * _1328);
    _1361 = ddx_coarse(_1356);
    _1362 = ddx_coarse(_1355);
    _1363 = ddy_coarse(_1356);
    _1364 = ddy_coarse(_1355);
    _1365 = ddx_coarse(_1360);
    _1366 = ddx_coarse(_1359);
    _1367 = ddy_coarse(_1360);
    _1368 = ddy_coarse(_1359);
    _1369 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1376 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1369 < (uint)170000), _1369, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit;
    _1377 = WaveReadLaneFirst(_1376);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1378 = _1377 + _1356;
    _1380 = _1355 - _1377;
    _1382 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1389 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1382 < (uint)170000), _1382, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1390 = WaveReadLaneFirst(_1389);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1399 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1406 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1399 < (uint)170000), _1399, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1407 = WaveReadLaneFirst(_1406);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1416 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1423 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1416 < (uint)170000), _1416, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1424 = WaveReadLaneFirst(_1423);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1433 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1440 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1433 < (uint)170000), _1433, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit;
    _1441 = WaveReadLaneFirst(_1440);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1442 = _1441 + _1360;
    _1444 = _1359 - _1441;
    _1446 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1453 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1446 < (uint)170000), _1446, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1454 = WaveReadLaneFirst(_1453);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1463 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1470 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1463 < (uint)170000), _1463, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1471 = WaveReadLaneFirst(_1470);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1480 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1487 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1480 < (uint)170000), _1480, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1488 = WaveReadLaneFirst(_1487);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1500 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1507 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1500 < (uint)170000), _1500, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSmallWorldScale;
    _1508 = WaveReadLaneFirst(_1507);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1509 = max(_1508, 0.001f);
    _1510 = 1.0f / _1509;
    _1512 = _time.x;
    _1513 = _1512 * _1338;
    _1518 = ((_1513 * 1.15f) + 0.37f) + (_1510 * _1328);
    _1519 = (_1510 * _1329) + 0.61f;
    _1520 = -1.0f / _1509;
    _1525 = ((_1513 * 1.35f) + -0.61f) + (_1520 * _1328);
    _1526 = (_1520 * _1329) + -0.37f;
    _1527 = ddx_coarse(_1518);
    _1528 = ddx_coarse(_1519);
    _1529 = ddy_coarse(_1518);
    _1530 = ddy_coarse(_1519);
    _1531 = ddx_coarse(_1525);
    _1532 = ddx_coarse(_1526);
    _1533 = ddy_coarse(_1525);
    _1534 = ddy_coarse(_1526);
    _1535 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1542 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1535 < (uint)170000), _1535, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit;
    _1543 = WaveReadLaneFirst(_1542);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1544 = _1543 + _1518;
    _1546 = _1519 - _1543;
    _1548 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1555 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1548 < (uint)170000), _1548, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1556 = WaveReadLaneFirst(_1555);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1565 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1572 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1565 < (uint)170000), _1565, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1573 = WaveReadLaneFirst(_1572);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1582 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1589 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1582 < (uint)170000), _1582, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1590 = WaveReadLaneFirst(_1589);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1599 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1606 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1599 < (uint)170000), _1599, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSplit;
    _1607 = WaveReadLaneFirst(_1606);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1608 = _1607 + _1525;
    _1610 = _1526 - _1607;
    _1612 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1619 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1612 < (uint)170000), _1612, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1620 = WaveReadLaneFirst(_1619);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1629 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1636 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1629 < (uint)170000), _1629, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1637 = WaveReadLaneFirst(_1636);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1646 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1653 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1646 < (uint)170000), _1646, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTexture;
    _1654 = WaveReadLaneFirst(_1653);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1666 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1673 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1666 < (uint)170000), _1666, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsSmallStrength;
    _1674 = WaveReadLaneFirst(_1673);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1681 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1688 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1681 < (uint)170000), _1681, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsTint;
    _1689 = WaveReadLaneFirst(_1688);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1692 = (float)((uint)((uint)(((uint)((uint)(_1689)) >> 16) & 255)));
    _1695 = (float)((uint)((uint)(((uint)((uint)(_1689)) >> 8) & 255)));
    _1697 = (float)((uint)((uint)(_1689 & 255)));
    _1725 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1732 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1725 < (uint)170000), _1725, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsStrength;
    _1733 = WaveReadLaneFirst(_1732);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1735 = WaveReadLaneFirst(_35);
    // [sem: bindlessParameters_PostProcessUnderwater_load]
    _1742 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1735 < (uint)170000), _1735, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._causticsLuminanceMaskStrength;
    _1743 = WaveReadLaneFirst(_1742);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
    _1748 = (min(max(_1743, 0.0f), 1.0f) * (dot(float3(_1313, _1314, _1315), float3(0.2126f, 0.7152f, 0.0722f)) + -1.0f)) + 1.0f;
    _1749 = _294 + 0.1f;
    _1751 = _viewPos.x;
    _1752 = _viewPos.y;
    _1753 = _viewPos.z;
    _1754 = _293 - _1751;
    _1756 = _295 - _1753;
    _1758 = _waterDepthFieldSize.x;
    _1760 = (_1758 + -1.0f) * 0.5f;
    _1762 = _waterDepthMinMax.z;
    _1763 = abs(_1754);
    _1765 = abs(_1756);
    if (and(and(((_1763 - _1760) < 0.0f), (((1.0f - _1762) + abs(_1749 - _1752)) < 0.0f)), ((_1765 - _1760) < 0.0f))) {
      _1776 = _waterDepthFieldSize.z;
      _1777 = _waterDepthFieldSize.w;
      _1779 = _1777 * _1756;
      _1780 = (_1776 * _1754) + 0.5f;
      _1781 = _1779 + 0.5f;
      if (!or((_1781 >= 1.0f), or((_1781 <= 0.0f), or((_1780 <= 0.0f), (_1780 >= 1.0f))))) {
        _1790 = 0.5f - _1779;
        // [sem: _3__36__0__0__g_waterDepthBottom_sampleLod]
        _1793 = __3__36__0__0__g_waterDepthBottom.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1780, _1790), 0.0f);
        _1796 = _waterDepthDetailFieldSize.x;
        _1797 = _waterDepthDetailFieldSize.y;
        _1803 = _waterDepthMinMax.y;
        _1804 = _waterDepthMinMax.x;
        _1805 = _1803 - _1804;
        _1807 = (_1752 + _1762) - _1804;
        if (and((_1763 < (_1796 * 0.5f)), (_1765 < (_1797 * 0.5f)))) {
          _1809 = _waterDepthDetailFieldSize.z;
          _1810 = _waterDepthDetailFieldSize.w;
          _1823 = ((__3__36__0__0__g_waterDepthTopDetail.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_1809 * _1754) + 0.5f), (0.5f - (_1810 * _1756))), 0.0f)).x);
        } else {
          _1823 = ((__3__36__0__0__g_waterDepthTop.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_1780, _1790), 0.0f)).x);
        }
        _1829 = select((_1823 < 1.0f), (_1807 - (_1823 * _1805)), -10000.0f);
        _1831 = select((_1793.x < 1.0f), (_1807 - (_1805 * _1793.x)), -10000.0f);
        _1833 = _isAirPocketRendered;
        if (!(_1833 == 0)) {
          _1837 = _airPocketDepthFieldSize.z;
          _1838 = _airPocketDepthFieldSize.w;
          _1841 = (_1837 * _1754) + 0.5f;
          _1842 = 0.5f - (_1838 * _1756);
          // [sem: _3__36__0__0__g_airPocketDepthTop_sampleLod]
          _1845 = __3__36__0__0__g_airPocketDepthTop.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1841, _1842), 0.0f);
          // [sem: _3__36__0__0__g_airPocketDepthBottom_sampleLod]
          _1848 = __3__36__0__0__g_airPocketDepthBottom.SampleLevel(__0__4__0__0__g_staticPointBlackBorder, float2(_1841, _1842), 0.0f);
          _1851 = _airPocketDepthMinMax.z;
          _1852 = _airPocketDepthMinMax.y;
          _1853 = _airPocketDepthMinMax.x;
          _1854 = _1852 - _1853;
          _1857 = (_1851 + _1752) - _1853;
          _1866 = select((_1845.x < 1.0f), (_1857 - (_1854 * _1845.x)), -10000.0f);
          _1867 = select((_1848.x < 1.0f), (_1857 - (_1854 * _1848.x)), -10000.0f);
        } else {
          _1866 = -10000.0f;
          _1867 = -10000.0f;
        }
        if (and(and((_1749 >= _1831), (_1749 < _1829)), or((_1749 > _1866), (_1749 < _1867)))) {
          _1880 = select((_1867 < _1831), 0.0f, 1.0f) * select((_1829 < _1866), 0.0f, 1.0f);
          _1893 = (_1880 * ((_1867 - _1829) + (select((_1749 < _1866), 0.0f, 1.0f) * (_1829 - _1867)))) + _1829;
          _1898 = (((select((_1829 < _1867), 0.0f, 1.0f) * select((_1866 < _1829), 0.0f, 1.0f)) * (1.0f - _1880)) * (_1867 - _1893)) + _1893;
          _1905 = true;
          _1906 = select((abs(_1898 - _1829) < 0.0001f), 0.5f, 16.0f);
          _1907 = (_1749 - _1898);
        } else {
          _1905 = false;
          _1906 = 16.0f;
          _1907 = 0.0f;
        }
      } else {
        _1905 = false;
        _1906 = 16.0f;
        _1907 = 0.0f;
      }
    } else {
      _1905 = false;
      _1906 = 16.0f;
      _1907 = 0.0f;
    }
    _1908 = abs(_1907);
    if (_1905) {
      _1913 = saturate(_1908 * 2.0f);  // [sem: expr_sat]
    } else {
      _1913 = 0.0f;  // [sem: expr_sat]
    }
    _1922 = _seaBaseline;
    _1927 = saturate((abs((_1749 - _1907) - _1922) + -0.5f) * 2.0f);  // [sem: expr_sat]
    _1935 = ((_1913 * _368) * exp2(log2(1.0f - saturate(_1908 * 0.02f)) * _1906)) * (1.0f - ((_1927 * _1927) * (3.0f - (_1927 * 2.0f))));
    _1937 = _nearFarProj.x;
    _1942 = saturate((max((_1937 / _256), 0.0f) + -40.0f) * 0.025f);  // [sem: expr_sat]
    _1947 = 1.0f - ((_1942 * _1942) * (3.0f - (_1942 * 2.0f)));
    _1953 = _1733 * ((_366 * _366) * 10.0f);
    _1970 = ((_1313 * _572) + _38.x) + (((((_1953 * ((_1674 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1556 < (uint)65000), _1556, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1544, (_1543 + _1519)), float2(_1527, _1528), float2(_1529, _1530), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1620 < (uint)65000), _1620, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1608, (_1607 + _1526)), float2(_1531, _1532), float2(_1533, _1534), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1390 < (uint)65000), _1390, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1378, (_1377 + _1355)), float2(_1361, _1362), float2(_1363, _1364), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1454 < (uint)65000), _1454, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1442, (_1441 + _1359)), float2(_1365, _1366), float2(_1367, _1368), int2(0, 0)))).x)))) * select(((_1692 * 0.003921569f) < 0.04045f), (_1692 * 0.000303527f), exp2(log2((_1692 * 0.003717127f) + 0.052132703f) * 2.4f))) * _1748) * _1935) * _1947);
    _1972 = ((_1314 * _573) + _38.y) + (((((_1953 * ((_1674 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1573 < (uint)65000), _1573, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1544, _1546), float2(_1527, _1528), float2(_1529, _1530), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1637 < (uint)65000), _1637, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1608, _1610), float2(_1531, _1532), float2(_1533, _1534), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1407 < (uint)65000), _1407, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1378, _1380), float2(_1361, _1362), float2(_1363, _1364), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1471 < (uint)65000), _1471, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2(_1442, _1444), float2(_1365, _1366), float2(_1367, _1368), int2(0, 0)))).x)))) * select(((_1695 * 0.003921569f) < 0.04045f), (_1695 * 0.000303527f), exp2(log2((_1695 * 0.003717127f) + 0.052132703f) * 2.4f))) * _1748) * _1935) * _1947);
    _1974 = ((_1315 * _574) + _38.z) + (((((_1953 * ((_1674 * min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1590 < (uint)65000), _1590, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_1518 - _1543), _1546), float2(_1527, _1528), float2(_1529, _1530), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1654 < (uint)65000), _1654, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_1525 - _1607), _1610), float2(_1531, _1532), float2(_1533, _1534), int2(0, 0)))).x))) + min((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1424 < (uint)65000), _1424, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_1356 - _1377), _1380), float2(_1361, _1362), float2(_1363, _1364), int2(0, 0)))).x), (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1488 < (uint)65000), _1488, 0))) + (uint)(0)))].SampleGrad(__0__4__0__0__g_staticBilinearWrap, float2((_1360 - _1441), _1444), float2(_1365, _1366), float2(_1367, _1368), int2(0, 0)))).x)))) * select(((_1697 * 0.003921569f) < 0.04045f), (_1697 * 0.000303527f), exp2(log2((_1697 * 0.003717127f) + 0.052132703f) * 2.4f))) * _1748) * _1935) * _1947);
    if (_557) {
      _1978 = 1.0f - saturate(_558 * -25.0f);
      if (_1978 > 0.0f) {
        _1982 = _srcTargetSizeAndInv.w;
        _1985 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _1989 = dot(float3(_1985.x, _1985.y, _1985.z), float3(0.2126f, 0.7152f, 0.0722f));
        _1990 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _1997 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_1990 < (uint)170000), _1990, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _1998 = WaveReadLaneFirst(_1997);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _1999 = max(_1998, 0.0f);
        _2006 = _1982 * 1.3846154f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2010 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_2006 + TEXCOORD.y)));
        _2014 = dot(float3(_2010.x, _2010.y, _2010.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2015 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2022 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2015 < (uint)170000), _2015, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2023 = WaveReadLaneFirst(_2022);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2024 = max(_2023, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2034 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _2006)));
        _2038 = dot(float3(_2034.x, _2034.y, _2034.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2039 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2046 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2039 < (uint)170000), _2039, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2047 = WaveReadLaneFirst(_2046);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2048 = max(_2047, 0.0f);
        _2055 = _1982 * 3.2307692f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2059 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_2055 + TEXCOORD.y)));
        _2063 = dot(float3(_2059.x, _2059.y, _2059.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2064 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2071 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2064 < (uint)170000), _2064, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2072 = WaveReadLaneFirst(_2071);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2073 = max(_2072, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2083 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _2055)));
        _2087 = dot(float3(_2083.x, _2083.y, _2083.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2088 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2095 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2088 < (uint)170000), _2088, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2096 = WaveReadLaneFirst(_2095);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2097 = max(_2096, 0.0f);
        _2105 = _srcTargetSizeAndInv.z;
        _2106 = _srcTargetSizeAndInv.w;
        _2109 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
        _2113 = dot(float3(_2109.x, _2109.y, _2109.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2114 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2121 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2114 < (uint)170000), _2114, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2122 = WaveReadLaneFirst(_2121);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2123 = max(_2122, 0.0f);
        _2130 = _2105 * 0.8307693f;
        _2131 = _2106 * 2.7692308f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2136 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_2130 + TEXCOORD.x), (_2131 + TEXCOORD.y)));
        _2140 = dot(float3(_2136.x, _2136.y, _2136.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2141 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2148 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2141 < (uint)170000), _2141, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2149 = WaveReadLaneFirst(_2148);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2150 = max(_2149, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2161 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _2130), (TEXCOORD.y - _2131)));
        _2165 = dot(float3(_2161.x, _2161.y, _2161.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2166 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2173 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2166 < (uint)170000), _2166, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2174 = WaveReadLaneFirst(_2173);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2175 = max(_2174, 0.0f);
        _2182 = _2105 * 1.9384615f;
        _2183 = _2106 * 6.4615383f;
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2188 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_2182 + TEXCOORD.x), (_2183 + TEXCOORD.y)));
        _2192 = dot(float3(_2188.x, _2188.y, _2188.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2193 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2200 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2193 < (uint)170000), _2193, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2201 = WaveReadLaneFirst(_2200);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2202 = max(_2201, 0.0f);
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _2213 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _2182), (TEXCOORD.y - _2183)));
        _2217 = dot(float3(_2213.x, _2213.y, _2213.z), float3(0.2126f, 0.7152f, 0.0722f));
        _2218 = WaveReadLaneFirst(_35);
        // [sem: bindlessParameters_PostProcessUnderwater_load]
        _2225 = BindlessParameters_PostProcessUnderwater[((int)((uint)((uint)(select(((uint)_2218 < (uint)170000), _2218, 0))) + (uint)(0)))].BindlessParameters_PostProcessUnderwater._underWaterSaturation;
        _2226 = WaveReadLaneFirst(_2225);  // [sem: bindlessParameters_PostProcessUnderwater_load_derived]
        _2227 = max(_2226, 0.0f);
        _2234 = _2087 + _2063;
        _2242 = _2038 + _2014;
        _2250 = _2113 + _1989;
        _2295 = sin(_1978 * 3.1415927f);
        _2305 = saturate(exp2(log2(_2295 * ((_1978 * 3.0f) + 1.0f))));  // [sem: expr_sat]
        _2307 = 0.35f - (saturate(pow(_2295, 5.0f)) * 0.14999999f);
        _2324 = (((((_2307 * _572) * (((((((((_2242 + (_2024 * (_2010.x - _2014))) + (_2048 * (_2034.x - _2038))) + _2140) + (_2150 * (_2136.x - _2140))) + _2165) + (_2175 * (_2161.x - _2165))) * 0.31621623f) + (((_2250 + (_1999 * (_1985.x - _1989))) + (_2123 * (_2109.x - _2113))) * 0.22702703f)) + (((((((_2234 + (_2073 * (_2059.x - _2063))) + (_2097 * (_2083.x - _2087))) + _2192) + (_2202 * (_2188.x - _2192))) + _2217) + (_2227 * (_2213.x - _2217))) * 0.07027027f))) - _1970) * _2305) + _1970);
        _2325 = (((((_2307 * _573) * (((((((((_2242 + (_2024 * (_2010.y - _2014))) + (_2048 * (_2034.y - _2038))) + _2140) + (_2150 * (_2136.y - _2140))) + _2165) + (_2175 * (_2161.y - _2165))) * 0.31621623f) + (((_2250 + (_1999 * (_1985.y - _1989))) + (_2123 * (_2109.y - _2113))) * 0.22702703f)) + (((((((_2234 + (_2073 * (_2059.y - _2063))) + (_2097 * (_2083.y - _2087))) + _2192) + (_2202 * (_2188.y - _2192))) + _2217) + (_2227 * (_2213.y - _2217))) * 0.07027027f))) - _1972) * _2305) + _1972);
        _2326 = (((((_2307 * _574) * (((((((((_2242 + (_2024 * (_2010.z - _2014))) + (_2048 * (_2034.z - _2038))) + _2140) + (_2150 * (_2136.z - _2140))) + _2165) + (_2175 * (_2161.z - _2165))) * 0.31621623f) + (((_2250 + (_1999 * (_1985.z - _1989))) + (_2123 * (_2109.z - _2113))) * 0.22702703f)) + (((((((_2234 + (_2073 * (_2059.z - _2063))) + (_2097 * (_2083.z - _2087))) + _2192) + (_2202 * (_2188.z - _2192))) + _2217) + (_2227 * (_2213.z - _2217))) * 0.07027027f))) - _1974) * _2305) + _1974);
      } else {
        _2324 = _1970;
        _2325 = _1972;
        _2326 = _1974;
      }
    } else {
      _2324 = _1970;
      _2325 = _1972;
      _2326 = _1974;
    }
  }
  _2327 = (uint)(SV_Position.y);
  _2329 = _etcParams.y;
  if (_2329 == 1.0f) {
    _2340 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _2327, 0)))).x) & 127)))) + 0.5f);
  } else {
    _2340 = 1.0f;
  }
  _2342 = _localToneMappingParams.w;
  _2343 = (_2342 > 0.0f);
  if (_2343) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_2324, _2325, _2326));
    _2603 = _rndx_tonemapped_color.x;
    _2604 = _rndx_tonemapped_color.y;
    _2605 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _2606 = _etcParams.z;
    if (_2606 == 0.0f) {
      _2609 = _etcParams.w;
      _2611 = 1.0f - abs(_2609);
      _2615 = saturate(_2609);  // [sem: _2609_sat]
      _2616 = (_2611 * _2603) + _2615;
      _2617 = (_2611 * _2604) + _2615;
      _2618 = (_2611 * _2605) + _2615;
      _2620 = _colorGradingParams.w;
      if (_2620 > 0.0f) {
        _2623 = saturate(_2620);  // [sem: _2620_sat]
        _2640 = (((max(0.0f, (1.0f - _2616)) - _2616) * _2623) + _2616);
        _2641 = (((max(0.0f, (1.0f - _2617)) - _2617) * _2623) + _2617);
        _2642 = (((max(0.0f, (1.0f - _2618)) - _2618) * _2623) + _2618);
      } else {
        _2640 = _2616;
        _2641 = _2617;
        _2642 = _2618;
      }
      _2643 = _userImageAdjust.x;
      _2644 = _userImageAdjust.y;
      _2648 = _2644 + 1.0f;
      _2652 = _2643 + 0.5f;
      _2653 = ((_2640 + -0.5f) * _2648) + _2652;
      _2654 = ((_2641 + -0.5f) * _2648) + _2652;
      _2655 = ((_2642 + -0.5f) * _2648) + _2652;
      _2657 = _colorBlind0.x;
      _2658 = _colorBlind0.y;
      _2659 = _colorBlind0.z;
      _2661 = _colorBlind1.x;
      _2662 = _colorBlind1.y;
      _2663 = _colorBlind1.z;
      _2665 = _colorBlind2.x;
      _2666 = _colorBlind2.y;
      _2667 = _colorBlind2.z;
      _2680 = _userImageAdjust.w;
      _2685 = 2.2f / ((min(max(_2680, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _2696 = exp2(log2(saturate(mad(_2659, _2655, mad(_2658, _2654, (_2657 * _2653))))) * _2685);
      _2697 = exp2(log2(saturate(mad(_2663, _2655, mad(_2662, _2654, (_2661 * _2653))))) * _2685);
      _2698 = exp2(log2(saturate(mad(_2667, _2655, mad(_2666, _2654, (_2665 * _2653))))) * _2685);
    } else {
      _2696 = _2603;
      _2697 = _2604;
      _2698 = _2605;
    }
  } else {
    _2696 = _2324;
    _2697 = _2325;
    _2698 = _2326;
  }
  if (_2329 > 1.0f) {
    _2707 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _2708 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_2329 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _2712 = saturate(1.0f - (dot(float2(_2707, _2708), float2(_2707, _2708)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _2717 = (_2712 * _2696);
    _2718 = (_2712 * _2697);
    _2719 = (_2712 * _2698);
  } else {
    _2717 = _2696;
    _2718 = _2697;
    _2719 = _2698;
  }
  _2720 = _etcParams.z;
  if (and(_2343, (_2720 > 0.0f))) {
    _2749 = select((_2717 <= 0.0031308f), (_2717 * 12.92f), (((pow(_2717, 0.41666666f)) * 1.055f) + -0.055f));
    _2750 = select((_2718 <= 0.0031308f), (_2718 * 12.92f), (((pow(_2718, 0.41666666f)) * 1.055f) + -0.055f));
    _2751 = select((_2719 <= 0.0031308f), (_2719 * 12.92f), (((pow(_2719, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _2749 = _2717;
    _2750 = _2718;
    _2751 = _2719;
  }
  if (!(!(_2329 >= 1.0f))) {
    _2755 = _viewDir.w;
    _2756 = (float)((uint)((uint)(_2327)));
    if (!(_2756 < _2755)) {
      _2760 = _screenSizeAndInvSize.y;
      if (!(_2756 >= (_2760 - _2755))) {
        _2765 = _2749;
        _2766 = _2750;
        _2767 = _2751;
      } else {
        _2765 = 0.0f;
        _2766 = 0.0f;
        _2767 = 0.0f;
      }
    } else {
      _2765 = 0.0f;
      _2766 = 0.0f;
      _2767 = 0.0f;
    }
  } else {
    _2765 = _2749;
    _2766 = _2750;
    _2767 = _2751;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_2765, _2766, _2767), _sunDirection.y, _moonDirection.y);
    _2765 = _rndx_final_color.x;
    _2766 = _rndx_final_color.y;
    _2767 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _2765;
  SV_Target.y = _2766;
  SV_Target.z = _2767;
  SV_Target.w = _2340;
  return SV_Target;
}
