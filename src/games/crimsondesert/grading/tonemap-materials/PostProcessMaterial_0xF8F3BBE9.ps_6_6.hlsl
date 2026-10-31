struct PostProcessTransitionStruct {
  uint _sceneDistortTex;
  float2 _sceneDistortTexScale;
  float _scenePolarDistort;
  float3 _scenePolarDistortPositionOffset;
  float _sphereMaskRatio;
  float3 _sphereMaskPositionOffset;
  float _sphereMaskRadius;
  float _sphereMaskHardness;
  uint _polarDistortionTex;
  float _speedLineRatio;
  float3 _speedLinePositionOffset;
  float _speedLineRotation;
  float _speedLineCenterRadius;
  float _speedLineDensity;
  float _speedLineDensityRandom;
  float _speedLineLengthRandom;
  float _speedLinePolarDistortion;
  float _impactFrameRatio;
  uint _impactFrameColor;
  float _impactFrameFresnelPow;
  float _impactFrameFresnelIntensity;
  float _impactFrameInverse;
  uint _glassTex;
  uint _glassLineNoiseTex;
  uint _glassColor;
  uint _glassSideColor;
  float _glassCrackRatio;
  float _glassCrackIntensity;
  float2 _glassCrackCenter;
  float _glassAngle;
  float _glassSize;
  float _glassOffsetIntensity;
  float _glassLightDir;
  float _glassParallaxIntensity;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t79, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t17, space36);

Texture2D<uint4> __3__36__0__0__g_gbufferBaseColor : register(t49, space36);

Texture2D<float4> __3__36__0__0__g_gbufferNormal : register(t56, space36);

Texture2D<uint> __3__36__0__0__g_CustomRenderPassValue : register(t50, space36);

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

cbuffer GlobalMaterialGlobalParameter_Common : register(b50, space98) {
  float3 _mainPosition : packoffset(c000.x);
  float3 _mainPositionPrev : packoffset(c001.x);
  float3 _headPosition : packoffset(c002.x);
  float3 _targetFocusPosition : packoffset(c003.x);
  float3 _sonarPosition : packoffset(c004.x);
  float _hpPercentage : packoffset(c004.w);
  float _suffocationRatio : packoffset(c005.x);
  uint _skinnedMeshNoiseTexture : packoffset(c005.y);
  float _highLightForVision : packoffset(c005.z);
  float _highLightForVisionRemoteCatch : packoffset(c005.w);
  float _characterHighlight : packoffset(c006.x);
  uint _specialModeType : packoffset(c006.y);
  float _visionRadius : packoffset(c006.z);
  float _interactionTime : packoffset(c006.w);
  float3 _questGuideWorldPosition : packoffset(c007.x);
  float3 _detectModeUp : packoffset(c008.x);
  float3 _detectModeLook : packoffset(c009.x);
  float3 _detectModePosition : packoffset(c010.x);
  float2 _detectModeLightProfileOffset : packoffset(c011.x);
  uint _detectModeLightProfileIndex : packoffset(c011.z);
  float _detectModeAngle : packoffset(c011.w);
  float _detectModeRadius : packoffset(c012.x);
  uint _useHatMode : packoffset(c012.y);
  uint4 _oreVeinBitMask : packoffset(c013.x);
  uint _oreVeinDissolveIndex : packoffset(c014.x);
  float _oreVeinDissolveRatio : packoffset(c014.y);
  float _hideStateRatio : packoffset(c014.z);
  float3 _hazardAlertPosition : packoffset(c015.x);
  float _wantedRegionRatio : packoffset(c015.w);
  float _wantedRegionOpacity : packoffset(c016.x);
  float _wantedRegionRadius : packoffset(c016.y);
  float3 _wantedRegionPosition : packoffset(c017.x);
  float _elementActivateDuration : packoffset(c017.w);
  float _temperatureWarning : packoffset(c018.x);
  float _electrocutionWarning : packoffset(c018.y);
  float _fleeCount : packoffset(c018.z);
  float _waterExitProgress : packoffset(c018.w);
  float _followLearning : packoffset(c019.x);
  float4 _enemyAlert1 : packoffset(c020.x);
  float4 _enemyAlert2 : packoffset(c021.x);
  float _pullingEffectAttractionOffRadius : packoffset(c022.x);
  float _pullingEffectPushFromCharacter : packoffset(c022.y);
  float _pullingEffectPushScale : packoffset(c022.z);
  float _pullingEffectAttractionScale : packoffset(c022.w);
  float _pullingEffectExternalScale : packoffset(c023.x);
  float _pullingEffectVectorFieldScale : packoffset(c023.y);
  float _pullingEffectHeightOffset : packoffset(c023.z);
  float _housingPreviewState : packoffset(c023.w);
  float _sonarDetectRatio : packoffset(c024.x);
  float _customEffectOpacity : packoffset(c024.y);
  uint _renderPassInteraction : packoffset(c024.z);
  uint _renderPassSelfPlayer : packoffset(c024.w);
  uint _renderPassEnemy : packoffset(c025.x);
  uint _renderPassTargetFocus : packoffset(c025.y);
  uint _renderPassLearning : packoffset(c025.z);
  uint _renderPassTest : packoffset(c025.w);
  uint _enableChromaticAberration : packoffset(c026.x);
  uint _renderPassDetectObjective : packoffset(c026.y);
  uint _renderPassDetectItem : packoffset(c026.z);
  uint _renderPassDetectGimmick : packoffset(c026.w);
  uint _renderPassDetectRemoteCatch : packoffset(c027.x);
  uint _renderPassDetectPickedRemoteCatch : packoffset(c027.y);
  uint _renderPassDetectLift : packoffset(c027.z);
  uint _renderPassKnowledgeNPC : packoffset(c027.w);
  uint _renderPassKnowledgeGain : packoffset(c028.x);
  uint _renderPassAnamorphicMural : packoffset(c028.y);
  uint _renderPassMemoryBackground : packoffset(c028.z);
  uint _renderPassMemory : packoffset(c028.w);
  uint _renderPassEnemyBoss : packoffset(c029.x);
  uint _renderPassAimHighlight : packoffset(c029.y);
  float4 _aimHighlightPosition : packoffset(c030.x);
  uint _renderPassNPCGhost : packoffset(c031.x);
  uint _renderPassHousing : packoffset(c031.y);
  uint _renderPassHousingHover : packoffset(c031.z);
  uint _renderPassHousingSelected : packoffset(c031.w);
  uint _characterMeshEffectType : packoffset(c032.x);
};

struct BindlessParameters_PostProcessTransition {
  PostProcessTransitionStruct BindlessParameters_PostProcessTransition;
};

typedef BindlessParameters_PostProcessTransition BindlessParameters_PostProcessTransition_t;
ConstantBuffer<BindlessParameters_PostProcessTransition_t> BindlessParameters_PostProcessTransition[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticBilinearBlackBorder : register(s4, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  float _32;
  int _37;
  float _47;
  float _48;
  float _49;
  float _50;
  float _51;
  float _52;
  float _57;
  float _58;
  float _59;
  float _87;
  float _92;
  float _93;
  int _94;
  float _102;
  float _315;
  float _330;
  float _389;
  float _390;
  float _416;
  float _458;
  float _459;
  float _887;
  float _888;
  float _889;
  int _904;
  float _964;
  float _966;
  float _1049;
  float _1050;
  float _1051;
  float _1065;
  float _1066;
  float _1067;
  float _1137;
  float _1138;
  float _1139;
  float _1183;
  float _1229;
  float _1252;
  float _1253;
  float _1254;
  float _1280;
  float _1442;
  float _1443;
  float _1444;
  float _1458;
  float _1663;
  float _1664;
  float _1665;
  float _1758;
  float _1759;
  float _1760;
  float _1814;
  float _1815;
  float _1816;
  float _1835;
  float _1836;
  float _1837;
  float _1867;
  float _1868;
  float _1869;
  float _1883;
  float _1884;
  float _1885;
  int _109;
  float _119;
  float _120;
  float _121;
  float _122;
  float _123;
  float _124;
  float _129;
  float _130;
  float _131;
  float _159;
  int _165;
  float _173;
  int _176;
  float _184;
  float _192;
  float _194;
  float _195;
  float _231;
  int _235;
  float _243;
  int _244;
  float _252;
  int _254;
  float _262;
  int _263;
  float _271;
  int _274;
  float _284;
  float _285;
  float _286;
  float _288;
  float _290;
  float _292;
  int _304;
  float _312;
  float _317;
  float _318;
  float _323;
  float _335;
  int _336;
  float _345;
  float _346;
  int _349;
  int _357;
  float4 _364;
  int _372;
  float _380;
  float _383;
  int _391;
  float _399;
  float _403;
  float _404;
  float _409;
  float _421;
  int _422;
  int _430;
  float4 _437;
  int _443;
  float _451;
  float _452;
  float4 _462;
  float _467;
  uint _476;
  uint _477;
  uint4 _479;
  float4 _482;
  float _500;
  float _501;
  float _502;
  float _504;
  float _505;
  float _506;
  float _507;
  float _510;
  float _511;
  float _514;
  float _515;
  float _519;
  float _521;
  float _522;
  float _523;
  float _524;
  float _526;
  float _529;
  float _530;
  float _531;
  float _532;
  float _541;
  float _545;
  float _549;
  float _551;
  uint2 _556;
  int _573;
  bool _576;
  int _577;
  float _585;
  int _588;
  float _597;
  float _598;
  int _599;
  float _607;
  int _608;
  float _616;
  float _617;
  int _618;
  float _626;
  int _627;
  int _635;
  float _638;
  float _641;
  float _643;
  float _668;
  float _669;
  float _670;
  float _676;
  float _677;
  float _680;
  float _681;
  float _682;
  float _683;
  float _684;
  float _685;
  float _687;
  float _689;
  int _694;
  int _702;
  float4 _709;
  float _715;
  float _717;
  int _718;
  int _726;
  int _735;
  int _743;
  float4 _750;
  float _754;
  float _758;
  float _759;
  float _770;
  float _771;
  float _772;
  float _774;
  float _775;
  float _776;
  float _778;
  float4 _785;
  float _798;
  float _799;
  float _800;
  int _801;
  float _809;
  float _813;
  float _815;
  float _816;
  float _852;
  float _853;
  float _854;
  float _855;
  float _874;
  float _875;
  float _880;
  int _899;
  int _900;
  float _905;
  float _906;
  float _907;
  float _915;
  float _916;
  float _918;
  float _924;
  float _926;
  int _937;
  int _945;
  int _961;
  float _967;
  float4 _974;
  int _978;
  int _986;
  float _989;
  float _992;
  float _994;
  float _1023;
  float _1024;
  float _1025;
  float _1026;
  int _1029;
  float _1037;
  float _1038;
  int _1068;
  float _1076;
  float _1078;
  float _1083;
  float _1091;
  float _1092;
  float _1093;
  int _1094;
  float _1102;
  float _1104;
  float _1106;
  float _1107;
  float _1114;
  float _1115;
  float _1116;
  float _1118;
  float _1132;
  int _1140;
  float _1148;
  int _1149;
  int _1157;
  float _1166;
  float _1167;
  float _1168;
  float _1184;
  int _1185;
  float _1193;
  float _1194;
  float _1209;
  int _1215;
  float _1223;
  int _1230;
  float _1238;
  float _1241;
  float _1247;
  int _1255;
  float _1263;
  float _1267;
  float _1268;
  float _1273;
  int _1283;
  float _1291;
  int _1297;
  float _1305;
  float _1309;
  float _1310;
  float _1324;
  int _1325;
  float _1333;
  int _1344;
  float _1352;
  float _1354;
  int _1360;
  float _1368;
  int _1373;
  float _1381;
  int _1384;
  float _1392;
  int _1396;
  float _1404;
  float _1406;
  float _1409;
  float _1431;
  uint _1445;
  bool _1461;
  float _1467;
  float _1516;
  float _1517;
  float _1518;
  float _1520;
  float _1527;
  float _1528;
  float _1529;
  float _1548;
  float _1549;
  float _1550;
  float _1551;
  float _1552;
  float _1553;
  float _1554;
  float _1555;
  float _1556;
  float _1602;
  float _1603;
  float _1604;
  float _1605;
  float _1606;
  float _1607;
  float _1608;
  float _1625;
  float _1626;
  float _1627;
  float _1628;
  float _1634;
  float _1637;
  float _1644;
  float _1645;
  float _1646;
  float _1675;
  float _1700;
  float _1701;
  float _1702;
  float _1721;
  float _1722;
  float _1723;
  float _1729;
  float _1733;
  float _1734;
  float _1735;
  float _1736;
  float _1741;
  float _1766;
  float _1770;
  float _1771;
  float _1772;
  float _1773;
  float _1803;
  float _1825;
  float _1826;
  float _1830;
  float _1874;
  int __loop_jump_target = -1;
  _32 = _screenSizeAndInvSize.x / _screenSizeAndInvSize.y;
  _37 = WaveReadLaneFirst(_materialIndex);
  _47 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_37 < (uint)170000), _37, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.x);
  _48 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_37 < (uint)170000), _37, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.y);
  _49 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_37 < (uint)170000), _37, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.z);
  _50 = _47 + _targetFocusPosition.x;
  _51 = _48 + _targetFocusPosition.y;
  _52 = _49 + _targetFocusPosition.z;
  _57 = _50 - _viewPos.x;
  _58 = _51 - _viewPos.y;
  _59 = _52 - _viewPos.z;
  _87 = mad((_viewProjRelative[3].z), _59, mad((_viewProjRelative[3].y), _58, ((_viewProjRelative[3].x) * _57))) + (_viewProjRelative[3].w);
  _92 = (((mad((_viewProjRelative[0].z), _59, mad((_viewProjRelative[0].y), _58, ((_viewProjRelative[0].x) * _57))) + (_viewProjRelative[0].w)) / _87) * 0.5f) + 0.5f;
  _93 = 0.5f - (((mad((_viewProjRelative[1].z), _59, mad((_viewProjRelative[1].y), _58, ((_viewProjRelative[1].x) * _57))) + (_viewProjRelative[1].w)) / _87) * 0.5f);
  _94 = WaveReadLaneFirst(_materialIndex);
  _102 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_94 < (uint)170000), _94, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistort);
  [branch]
  if (!(!(_102 >= 0.001f))) {
    _109 = WaveReadLaneFirst(_materialIndex);
    _119 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_109 < (uint)170000), _109, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.x);
    _120 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_109 < (uint)170000), _109, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.y);
    _121 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_109 < (uint)170000), _109, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.z);
    _122 = _119 + _targetFocusPosition.x;
    _123 = _120 + _targetFocusPosition.y;
    _124 = _121 + _targetFocusPosition.z;
    _129 = _122 - _viewPos.x;
    _130 = _123 - _viewPos.y;
    _131 = _124 - _viewPos.z;
    _159 = mad((_viewProjRelative[3].z), _131, mad((_viewProjRelative[3].y), _130, ((_viewProjRelative[3].x) * _129))) + (_viewProjRelative[3].w);
    _165 = WaveReadLaneFirst(_materialIndex);
    _173 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_165 < (uint)170000), _165, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRatio);
    if (!(!(_173 >= 0.001f))) {
      _176 = WaveReadLaneFirst(_materialIndex);
      _184 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_176 < (uint)170000), _176, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRadius);
      [branch]
      if (!(!(_184 >= 0.001f))) {
        _192 = (TEXCOORD.x * 2.0f) + -1.0f;
        _194 = 1.0f - (TEXCOORD.y * 2.0f);
        _195 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
        _231 = mad((_invViewProj[3].z), _195, mad((_invViewProj[3].y), _194, ((_invViewProj[3].x) * _192))) + (_invViewProj[3].w);
        _235 = WaveReadLaneFirst(_materialIndex);
        _243 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_235 < (uint)170000), _235, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRadius);
        _244 = WaveReadLaneFirst(_materialIndex);
        _252 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_244 < (uint)170000), _244, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskHardness);
        _254 = WaveReadLaneFirst(_materialIndex);
        _262 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_254 < (uint)170000), _254, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRadius);
        _263 = WaveReadLaneFirst(_materialIndex);
        _271 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_263 < (uint)170000), _263, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskHardness);
        _274 = WaveReadLaneFirst(_materialIndex);
        _284 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_274 < (uint)170000), _274, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.x);
        _285 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_274 < (uint)170000), _274, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.y);
        _286 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_274 < (uint)170000), _274, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.z);
        _288 = (((mad((_invViewProj[0].z), _195, mad((_invViewProj[0].y), _194, ((_invViewProj[0].x) * _192))) + (_invViewProj[0].w)) / _231) - _122) - _284;
        _290 = (((mad((_invViewProj[1].z), _195, mad((_invViewProj[1].y), _194, ((_invViewProj[1].x) * _192))) + (_invViewProj[1].w)) / _231) - _123) - _285;
        _292 = (((mad((_invViewProj[2].z), _195, mad((_invViewProj[2].y), _194, ((_invViewProj[2].x) * _192))) + (_invViewProj[2].w)) / _231) - _124) - _286;
        _304 = WaveReadLaneFirst(_materialIndex);
        _312 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_304 < (uint)170000), _304, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRatio);
        _315 = (_312 * (1.0f - saturate((sqrt(((_290 * _290) + (_288 * _288)) + (_292 * _292)) - (_252 * _243)) / max(0.001f, ((1.0f - _271) * _262)))));
      } else {
        _315 = 0.0f;
      }
    } else {
      _315 = 0.0f;
    }
    _317 = (TEXCOORD.x + -0.5f) - (((mad((_viewProjRelative[0].z), _131, mad((_viewProjRelative[0].y), _130, ((_viewProjRelative[0].x) * _129))) + (_viewProjRelative[0].w)) / _159) * 0.5f);
    _318 = TEXCOORD.y - (0.5f - (((mad((_viewProjRelative[1].z), _131, mad((_viewProjRelative[1].y), _130, ((_viewProjRelative[1].x) * _129))) + (_viewProjRelative[1].w)) / _159) * 0.5f));
    _323 = _318 / ((abs(_317) + 1e-05f) + abs(_318));
    if (_317 < 0.0f) {
      _330 = (select((_318 >= 0.0f), 2.0f, -2.0f) - _323);
    } else {
      _330 = _323;
    }
    _335 = sqrt((_318 * _318) + (_317 * _317));
    _336 = WaveReadLaneFirst(_materialIndex);
    _345 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_336 < (uint)170000), _336, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sceneDistortTexScale.x);
    _346 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_336 < (uint)170000), _336, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sceneDistortTexScale.y);
    _349 = WaveReadLaneFirst(_materialIndex);
    _357 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_349 < (uint)170000), _349, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sceneDistortTex);
    _364 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_357 < (uint)65000), _357, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_330 * 0.5f) * _345), (_346 * _335)));
    _372 = WaveReadLaneFirst(_materialIndex);
    _380 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_372 < (uint)170000), _372, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistort);
    _383 = _380 * (saturate(_335) * (1.0f - _315));
    _389 = (TEXCOORD.x - (_383 * ((_364.x * 2.0f) + -1.0f)));
    _390 = (TEXCOORD.y - (_383 * ((_364.y * 2.0f) + -1.0f)));
  } else {
    _389 = TEXCOORD.x;
    _390 = TEXCOORD.y;
  }
  _391 = WaveReadLaneFirst(_materialIndex);
  _399 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_391 < (uint)170000), _391, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePolarDistortion);
  [branch]
  if (!(!(_399 >= 0.001f))) {
    _403 = TEXCOORD.y - _93;
    _404 = (TEXCOORD.x - _92) * _32;
    _409 = _403 / ((abs(_404) + 1e-05f) + abs(_403));
    if (_404 < 0.0f) {
      _416 = (select((_403 >= 0.0f), 2.0f, -2.0f) - _409);
    } else {
      _416 = _409;
    }
    _421 = sqrt((_404 * _404) + (_403 * _403));
    _422 = WaveReadLaneFirst(_materialIndex);
    _430 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_422 < (uint)170000), _422, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._polarDistortionTex);
    _437 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_430 < (uint)65000), _430, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_416 * 0.5f), _421));
    _443 = WaveReadLaneFirst(_materialIndex);
    _451 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_443 < (uint)170000), _443, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePolarDistortion);
    _452 = _451 * saturate(_421);
    _458 = (TEXCOORD.x - (_452 * (_437.x + -0.5f)));
    _459 = (TEXCOORD.y - (_452 * (_437.y + -0.5f)));
  } else {
    _458 = TEXCOORD.x;
    _459 = TEXCOORD.y;
  }
  _462 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _467 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearWrap, float2(_389, _390));  // [sem: _3__36__0__0__g_depth_sample]
  _476 = (uint)((_bufferSizeAndInvSize.x * _389) + -0.5f);
  _477 = (uint)((_bufferSizeAndInvSize.y * _390) + -0.5f);
  _479 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_476, _477, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
  _482 = __3__36__0__0__g_gbufferNormal.Load(int3(_476, _477, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _500 = (saturate(_482.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _501 = (saturate(_482.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _502 = (saturate(_482.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _504 = rsqrt(dot(float3(_500, _501, _502), float3(_500, _501, _502)));  // [sem: invLength]
  _505 = _504 * _500;
  _506 = _504 * _501;
  _507 = _502 * _504;
  _510 = (((float)((uint)((uint)(((uint)((uint)(_479.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _511 = (((float)((uint)((uint)(_479.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _514 = (_510 + _511) * 0.5f;
  _515 = (_510 - _511) * 0.5f;
  _519 = (1.0f - abs(_514)) - abs(_515);
  _521 = rsqrt(dot(float3(_514, _515, _519), float3(_514, _515, _519)));  // [sem: invLength]
  _522 = _521 * _514;
  _523 = _521 * _515;
  _524 = _521 * _519;
  _526 = select((_507 >= 0.0f), 1.0f, -1.0f);
  _529 = -0.0f - (1.0f / (_526 + _507));
  _530 = _506 * _529;
  _531 = _530 * _505;
  _532 = _526 * _505;
  _541 = mad(_524, _505, mad(_523, _531, ((((_532 * _505) * _529) + 1.0f) * _522)));
  _545 = mad(_524, _506, mad(_523, (_526 + (_530 * _506)), ((_522 * _526) * _531)));
  _549 = mad(_524, _507, mad(_523, (-0.0f - _506), (-0.0f - (_532 * _522))));
  _551 = rsqrt(dot(float3(_541, _545, _549), float3(_541, _545, _549)));  // [sem: invLength]
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_556.x, _556.y);
  _573 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_556.x))))))) + 0.5f) * _389)), ((int)((((float)((int)((int)((float)((int)((int)(_556.y))))))) + 0.5f) * _390)), 0)))).x) & 255;
  _576 = (_467.x < 1e-07f) || (_467.x == 1.0f);
  _577 = WaveReadLaneFirst(_materialIndex);
  _585 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_577 < (uint)170000), _577, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackRatio);
  if (!(!(_585 >= 0.001f))) {
    _588 = WaveReadLaneFirst(_materialIndex);
    _597 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_588 < (uint)170000), _588, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackCenter.x);
    _598 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_588 < (uint)170000), _588, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackCenter.y);
    _599 = WaveReadLaneFirst(_materialIndex);
    _607 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_599 < (uint)170000), _599, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassAngle);
    _608 = WaveReadLaneFirst(_materialIndex);
    _616 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_608 < (uint)170000), _608, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassSize);
    _617 = max(_616, 0.01f);
    _618 = WaveReadLaneFirst(_materialIndex);
    _626 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_618 < (uint)170000), _618, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassOffsetIntensity);
    _627 = WaveReadLaneFirst(_materialIndex);
    _635 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_627 < (uint)170000), _627, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassColor);
    _638 = (float)((uint)((uint)(((uint)((uint)(_635)) >> 16) & 255)));
    _641 = (float)((uint)((uint)(((uint)((uint)(_635)) >> 8) & 255)));
    _643 = (float)((uint)((uint)(_635 & 255)));
    _668 = select(((_638 * 0.003921569f) < 0.04045f), (_638 * 0.000303527f), exp2(log2((_638 * 0.003717127f) + 0.052132703f) * 2.4f));
    _669 = select(((_641 * 0.003921569f) < 0.04045f), (_641 * 0.000303527f), exp2(log2((_641 * 0.003717127f) + 0.052132703f) * 2.4f));
    _670 = select(((_643 * 0.003921569f) < 0.04045f), (_643 * 0.000303527f), exp2(log2((_643 * 0.003717127f) + 0.052132703f) * 2.4f));
    _676 = TEXCOORD.y - min(max(_598, 0.2f), 0.8f);
    _677 = (TEXCOORD.x - min(max(_597, 0.2f), 0.8f)) * _32;
    _680 = (_677 / _617) * 0.5f;
    _681 = (_676 / _617) * 0.5f;
    _682 = _607 * 6.2831855f;
    _683 = sin(_682);
    _684 = cos(_682);
    _685 = -0.0f - _683;
    _687 = mad(_685, _681, (_684 * _680));
    _689 = mad(_684, _681, (_683 * _680));
    _694 = WaveReadLaneFirst(_materialIndex);
    _702 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_694 < (uint)170000), _694, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassLineNoiseTex);
    _709 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_702 < (uint)65000), _702, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((TEXCOORD.x * 50.0f), (TEXCOORD.y * 50.0f)));
    _715 = (_687 + 0.49900392f) + (_709.x * 0.002f);
    _717 = (_689 + 0.49900392f) + (_709.y * 0.002f);
    _718 = WaveReadLaneFirst(_materialIndex);
    _726 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_718 < (uint)170000), _718, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex);
    _735 = WaveReadLaneFirst(_materialIndex);
    _743 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_735 < (uint)170000), _735, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex);
    _750 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_743 < (uint)65000), _743, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticPointClamp, float2(_715, _717));
    _754 = select((_750.w < (_585 + -0.1f)), 0.0f, 1.0f);
    _758 = frac(sin(_750.w * 12.9898f) * 43758.547f);
    _759 = _758 * _758;
    _770 = (1.0f - saturate(_750.w)) * 0.1f;
    _771 = _770 * ((_759 * 2.0f) + -1.0f);
    _772 = _770 * ((frac(sin(_750.w * 78.233f) * 43758.547f) * 2.0f) + -1.0f);
    _774 = rsqrt(dot(float3(_771, _772, 1.0f), float3(_771, _772, 1.0f)));  // [sem: invLength]
    _775 = _771 * _774;
    _776 = _772 * _774;
    _778 = (_626 * 0.1f) * _759;
    // [sem: _3__36__0__0__g_sceneColor_sample]
    _785 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - (_775 * _778)), (TEXCOORD.y - (_776 * _778))));
    _798 = (((_785.x * _668) - _462.x) * _754) + _462.x;
    _799 = (((_785.y * _669) - _462.y) * _754) + _462.y;
    _800 = (((_785.z * _670) - _462.z) * _754) + _462.z;
    _801 = WaveReadLaneFirst(_materialIndex);
    _809 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_801 < (uint)170000), _801, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassParallaxIntensity);
    if (!(!(_809 >= 1e-05f))) {
      _813 = (TEXCOORD.x * 2.0f) + -1.0f;
      _815 = 1.0f - (TEXCOORD.y * 2.0f);
      _816 = max(1e-07f, _467.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
      _852 = mad((_invViewProjRelative[3].z), _816, mad((_invViewProjRelative[3].y), _815, ((_invViewProjRelative[3].x) * _813))) + (_invViewProjRelative[3].w);
      _853 = (mad((_invViewProjRelative[0].z), _816, mad((_invViewProjRelative[0].y), _815, ((_invViewProjRelative[0].x) * _813))) + (_invViewProjRelative[0].w)) / _852;
      _854 = (mad((_invViewProjRelative[1].z), _816, mad((_invViewProjRelative[1].y), _815, ((_invViewProjRelative[1].x) * _813))) + (_invViewProjRelative[1].w)) / _852;
      _855 = (mad((_invViewProjRelative[2].z), _816, mad((_invViewProjRelative[2].y), _815, ((_invViewProjRelative[2].x) * _813))) + (_invViewProjRelative[2].w)) / _852;
      _874 = ((mad(_685, _676, (_684 * _677)) * 0.016f) + (min(max(((_759 * 10.0f) * (_677 - _775)), -1.0f), 1.0f) * 0.0025f)) * _809;
      _875 = ((mad(_684, _676, (_683 * _677)) * 0.016f) + ((_854 * 0.005f) * rsqrt(dot(float3(_853, _854, _855), float3(_853, _854, _855))))) * _809;
      _880 = sqrt(((_874 * _874) + 1.0f) + (_875 * _875));
      if (!(_880 == 0.0f)) {
        _887 = (_874 / _880);
        _888 = (_875 / _880);
        _889 = (-1.0f / _880);
      } else {
        _887 = _874;
        _888 = _875;
        _889 = -1.0f;
      }
      _899 = min((int)(4), (int)(((int)(floor(sqrt(_809) * 3.0f)))));
      _900 = (int)(_899) + (int)(2);
      if ((int)_899 > (int)-2) {
        _904 = 1;
        while(true) {
          _905 = (float)((int)(_904));
          _906 = (float)((int)(_900));
          _907 = _905 / _906;
          _915 = ((-0.0f - abs(_905 - (_906 * 0.5f))) / _906) + 1.0f;
          _916 = _915 * _915;
          _918 = (frac(sin(dot(float2((_687 + 0.5f), (_689 + 0.5f)), float2(41.97f, 289.13f))) * 43758.547f) + -0.5f) * (_809 * 0.1f);
          _924 = ((_907 * _887) + _715) - ((_918 * _887) * _916);
          _926 = ((_907 * _888) + _717) - ((_918 * _888) * _916);
          if (!((_926 > 1.0f) || ((_926 < 0.0f) || ((_924 < 0.0f) || (_924 > 1.0f))))) {
            _937 = WaveReadLaneFirst(_materialIndex);
            _945 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_937 < (uint)170000), _937, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex);
            if (!((((_907 * _889) + 1.0f) - saturate(select(((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_945 < (uint)65000), _945, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearClamp, float2(_924, _926)))).x) < 0.8f), 0.0f, 1.0f) * _754)) < 0.0f)) {
              _961 = (int)(_904) + (int)(1);
              if ((int)_904 < (int)_900) {
                _904 = _961;
                continue;
              } else {
                _964 = 0.0f;
              }
            } else {
              _964 = 1.0f;
            }
          } else {
            _964 = 0.0f;
          }
          _966 = _964;
          break;
        }
      } else {
        _966 = 0.0f;
      }
      _967 = _809 * _759;
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _974 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - (_967 * _775)), (TEXCOORD.y - (_967 * _776))));
      _978 = WaveReadLaneFirst(_materialIndex);
      _986 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_978 < (uint)170000), _978, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassSideColor);
      _989 = (float)((uint)((uint)(((uint)((uint)(_986)) >> 16) & 255)));
      _992 = (float)((uint)((uint)(((uint)((uint)(_986)) >> 8) & 255)));
      _994 = (float)((uint)((uint)(_986 & 255)));
      _1023 = saturate(_759 + 0.3f);  // [sem: expr_sat]
      _1024 = _1023 * select(((_989 * 0.003921569f) < 0.04045f), (_989 * 0.000303527f), exp2(log2((_989 * 0.003717127f) + 0.052132703f) * 2.4f));
      _1025 = _1023 * select(((_992 * 0.003921569f) < 0.04045f), (_992 * 0.000303527f), exp2(log2((_992 * 0.003717127f) + 0.052132703f) * 2.4f));
      _1026 = select(((_994 * 0.003921569f) < 0.04045f), (_994 * 0.000303527f), exp2(log2((_994 * 0.003717127f) + 0.052132703f) * 2.4f)) * _1023;
      if (!(!(_809 <= 0.1f))) {
        _1029 = WaveReadLaneFirst(_materialIndex);
        _1037 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1029 < (uint)170000), _1029, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassParallaxIntensity);
        _1038 = _1037 * 10.0f;
        _1049 = ((_1038 * (_1024 - _668)) + _668);
        _1050 = ((_1038 * (_1025 - _669)) + _669);
        _1051 = ((_1038 * (_1026 - _670)) + _670);
      } else {
        _1049 = _1024;
        _1050 = _1025;
        _1051 = _1026;
      }
      _1065 = ((((_1049 * _974.x) - _798) * _966) + _798);
      _1066 = ((((_1050 * _974.y) - _799) * _966) + _799);
      _1067 = ((((_1051 * _974.z) - _800) * _966) + _800);
    } else {
      _1065 = _798;
      _1066 = _799;
      _1067 = _800;
    }
    _1068 = WaveReadLaneFirst(_materialIndex);
    _1076 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1068 < (uint)170000), _1068, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackIntensity);
    _1078 = _1076 * (_754 * (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_726 < (uint)65000), _726, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2(_715, _717)))).y));
    _1083 = max(0.001f, _exposure0.x);
    _1091 = rsqrt(dot(float3(_677, _676, 1.0f), float3(_677, _676, 1.0f)));  // [sem: invLength]
    _1092 = _1091 * _677;
    _1093 = _1091 * _676;
    _1094 = WaveReadLaneFirst(_materialIndex);
    _1102 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1094 < (uint)170000), _1094, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassLightDir);
    _1104 = (_1102 * 2.0f) + -1.0f;
    _1106 = rsqrt(dot(float3(_1104, _1104, 1.0f), float3(_1104, _1104, 1.0f)));  // [sem: invLength]
    _1107 = _1104 * _1106;
    _1114 = _1107 + _1092;
    _1115 = _1107 + _1093;
    _1116 = _1106 + _1091;
    _1118 = rsqrt(dot(float3(_1114, _1115, _1116), float3(_1114, _1115, _1116)));  // [sem: invLength]
    _1132 = ((exp2(log2(1.0f - saturate(dot(float3(_775, _776, _774), float3(_1092, _1093, _1091)))) * 1.2f) * _754) * exp2(log2(saturate(dot(float3(_775, _776, _774), float3((_1118 * _1114), (_1118 * _1115), (_1118 * _1116))))) * 60.0f)) / max(0.001f, _exposure0.x);
    _1137 = ((((_1078 * 0.8f) / _1083) + _1065) + _1132);
    _1138 = (((_1078 / _1083) + _1066) + _1132);
    _1139 = ((((_1078 * 0.9f) / _1083) + _1067) + _1132);
  } else {
    _1137 = _462.x;
    _1138 = _462.y;
    _1139 = _462.z;
  }
  _1140 = WaveReadLaneFirst(_materialIndex);
  _1148 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1140 < (uint)170000), _1140, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameRatio);
  _1149 = WaveReadLaneFirst(_materialIndex);
  _1157 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1149 < (uint)170000), _1149, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameColor);
  _1166 = ((float)((uint)((uint)(((uint)((uint)(_1157)) >> 16) & 255)))) * 0.003921569f;
  _1167 = ((float)((uint)((uint)(((uint)((uint)(_1157)) >> 8) & 255)))) * 0.003921569f;
  _1168 = ((float)((uint)((uint)(_1157 & 255)))) * 0.003921569f;
  [branch]
  if (!(!(_1148 >= 0.001f))) {
    if (!(_573 == _renderPassSelfPlayer)) {
      if (!(_573 == _renderPassTest)) {
        _1183 = select((_573 == _renderPassTargetFocus), 0.0f, 1.0f);
      } else {
        _1183 = 0.0f;
      }
    } else {
      _1183 = 0.0f;
    }
    _1184 = select(_576, 1.0f, _1183);
    _1185 = WaveReadLaneFirst(_materialIndex);
    _1193 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1185 < (uint)170000), _1185, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameFresnelPow);
    _1194 = abs(_1193);
    if (!(_576 || (!(_1194 > 0.0f)))) {
      _1209 = abs(1.0f - saturate(dot(float3((_551 * _541), (_551 * _545), (_551 * _549)), float3((-0.0f - _viewDir.x), (-0.0f - _viewDir.y), (-0.0f - _viewDir.z)))));
      _1215 = WaveReadLaneFirst(_materialIndex);
      _1223 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1215 < (uint)170000), _1215, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameFresnelIntensity);
      _1229 = ((saturate(_1223 * exp2(log2(select((_1193 < 0.0f), (1.0f - _1209), _1209)) * _1194)) + 0.002f) * _1184);
    } else {
      _1229 = _1184;
    }
    _1230 = WaveReadLaneFirst(_materialIndex);
    _1238 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1230 < (uint)170000), _1230, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameInverse);
    _1241 = select((_1238 > 0.001f), (1.0f - _1229), _1229);
    _1247 = max(0.001f, _exposure0.x);
    _1252 = ((_1241 * _1166) / _1247);
    _1253 = ((_1241 * _1167) / _1247);
    _1254 = ((_1241 * _1168) / _1247);
  } else {
    _1252 = _1137;
    _1253 = _1138;
    _1254 = _1139;
  }
  _1255 = WaveReadLaneFirst(_materialIndex);
  _1263 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1255 < (uint)170000), _1255, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineRatio);
  [branch]
  if (!(!(_1263 >= 0.001f))) {
    _1267 = _459 - _93;
    _1268 = (_458 - _92) * _32;
    _1273 = _1267 / ((abs(_1268) + 1e-05f) + abs(_1267));
    if (_1268 < 0.0f) {
      _1280 = (select((_1267 >= 0.0f), 2.0f, -2.0f) - _1273);
    } else {
      _1280 = _1273;
    }
    _1283 = WaveReadLaneFirst(_materialIndex);
    _1291 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1283 < (uint)170000), _1283, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineRotation);
    _1297 = WaveReadLaneFirst(_materialIndex);
    _1305 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1297 < (uint)170000), _1297, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineDensity);
    _1309 = floor(max(1.0f, (_1305 * 100.0f))) * (((_1280 * 0.25f) + 0.5f) + _1291);
    _1310 = floor(_1309);
    _1324 = 0.6f - (frac(sin(_1310 * 12.9898f) * 43758.547f) * 0.6f);
    _1325 = WaveReadLaneFirst(_materialIndex);
    _1333 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1325 < (uint)170000), _1325, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineDensityRandom);
    _1344 = WaveReadLaneFirst(_materialIndex);
    _1352 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1344 < (uint)170000), _1344, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineCenterRadius);
    _1354 = saturate(_1324 - _1352);  // [sem: expr_sat]
    _1360 = WaveReadLaneFirst(_materialIndex);
    _1368 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1360 < (uint)170000), _1360, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineLengthRandom);
    _1373 = WaveReadLaneFirst(_materialIndex);
    _1381 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1373 < (uint)170000), _1373, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineCenterRadius);
    _1384 = WaveReadLaneFirst(_materialIndex);
    _1392 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1384 < (uint)170000), _1384, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePolarDistortion);
    _1396 = WaveReadLaneFirst(_materialIndex);
    _1404 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1396 < (uint)170000), _1396, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameInverse);
    _1406 = select((_1404 > 0.001f), 1.0f, 0.0f);
    _1409 = max(0.001f, _exposure0.x);
    _1431 = (saturate(saturate(((((saturate(saturate(((1.0f - abs(((((((frac(sin(_1310 * 37.719f) * 43758.547f) * 2.0f) + -1.0f) * _1324) * _1333) + frac(_1309)) * 2.0f) + -1.0f)) - _1354) / max(0.0001f, (1.0f - _1354))) - (_1368 * frac(sin(_1310 * 78.233f) * 43758.547f))) * sqrt((_1268 * _1268) + (_1267 * _1267))) - _1381) * 100.0f) + 0.5f) + _1392)) * _1263) * saturate(dot(float3((_50 - _viewPos.x), (_51 - _viewPos.y), (_52 - _viewPos.z)), float3(_viewDir.x, _viewDir.y, _viewDir.z)));
    _1442 = ((_1431 * (((_1166 / _1409) * _1406) - _1252)) + _1252);
    _1443 = ((_1431 * (((_1167 / _1409) * _1406) - _1253)) + _1253);
    _1444 = ((_1431 * (((_1168 / _1409) * _1406) - _1254)) + _1254);
  } else {
    _1442 = _1252;
    _1443 = _1253;
    _1444 = _1254;
  }
  _1445 = (uint)(SV_Position.y);
  if (_etcParams.y == 1.0f) {
    _1458 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _1445, 0)))).x) & 127)))) + 0.5f);
  } else {
    _1458 = 1.0f;
  }
  _1461 = (_localToneMappingParams.w > 0.0f);
  if (_1461) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_1442, _1443, _1444));
    _1721 = _rndx_tonemapped_color.x;
    _1722 = _rndx_tonemapped_color.y;
    _1723 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    if (_etcParams.z == 0.0f) {
      _1729 = 1.0f - abs(_etcParams.w);
      _1733 = saturate(_etcParams.w);  // [sem: expr_sat]
      _1734 = (_1729 * _1721) + _1733;
      _1735 = (_1729 * _1722) + _1733;
      _1736 = (_1729 * _1723) + _1733;
      if (_colorGradingParams.w > 0.0f) {
        _1741 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
        _1758 = (((max(0.0f, (1.0f - _1734)) - _1734) * _1741) + _1734);
        _1759 = (((max(0.0f, (1.0f - _1735)) - _1735) * _1741) + _1735);
        _1760 = (((max(0.0f, (1.0f - _1736)) - _1736) * _1741) + _1736);
      } else {
        _1758 = _1734;
        _1759 = _1735;
        _1760 = _1736;
      }
      _1766 = _userImageAdjust.y + 1.0f;
      _1770 = _userImageAdjust.x + 0.5f;
      _1771 = ((_1758 + -0.5f) * _1766) + _1770;
      _1772 = ((_1759 + -0.5f) * _1766) + _1770;
      _1773 = ((_1760 + -0.5f) * _1766) + _1770;
      _1803 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1814 = exp2(log2(saturate(mad(_colorBlind0.z, _1773, mad(_colorBlind0.y, _1772, (_colorBlind0.x * _1771))))) * _1803);
      _1815 = exp2(log2(saturate(mad(_colorBlind1.z, _1773, mad(_colorBlind1.y, _1772, (_colorBlind1.x * _1771))))) * _1803);
      _1816 = exp2(log2(saturate(mad(_colorBlind2.z, _1773, mad(_colorBlind2.y, _1772, (_colorBlind2.x * _1771))))) * _1803);
    } else {
      _1814 = _1721;
      _1815 = _1722;
      _1816 = _1723;
    }
  } else {
    _1814 = _1442;
    _1815 = _1443;
    _1816 = _1444;
  }
  if (_etcParams.y > 1.0f) {
    _1825 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _1826 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_etcParams.y + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _1830 = saturate(1.0f - (dot(float2(_1825, _1826), float2(_1825, _1826)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _1835 = (_1830 * _1814);
    _1836 = (_1830 * _1815);
    _1837 = (_1830 * _1816);
  } else {
    _1835 = _1814;
    _1836 = _1815;
    _1837 = _1816;
  }
  if (_1461 && (_etcParams.z > 0.0f)) {
    _1867 = select((_1835 <= 0.0031308f), (_1835 * 12.92f), (((pow(_1835, 0.41666666f)) * 1.055f) + -0.055f));
    _1868 = select((_1836 <= 0.0031308f), (_1836 * 12.92f), (((pow(_1836, 0.41666666f)) * 1.055f) + -0.055f));
    _1869 = select((_1837 <= 0.0031308f), (_1837 * 12.92f), (((pow(_1837, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1867 = _1835;
    _1868 = _1836;
    _1869 = _1837;
  }
  if (!(!(_etcParams.y >= 1.0f))) {
    _1874 = (float)((uint)((uint)(_1445)));
    if (!(_1874 < _viewDir.w)) {
      if (!(_1874 >= (_screenSizeAndInvSize.y - _viewDir.w))) {
        _1883 = _1867;
        _1884 = _1868;
        _1885 = _1869;
      } else {
        _1883 = 0.0f;
        _1884 = 0.0f;
        _1885 = 0.0f;
      }
    } else {
      _1883 = 0.0f;
      _1884 = 0.0f;
      _1885 = 0.0f;
    }
  } else {
    _1883 = _1867;
    _1884 = _1868;
    _1885 = _1869;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 1.13.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when _etcParams.z == 0 and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_1883, _1884, _1885), _sunDirection.y, _moonDirection.y);
    _1883 = _rndx_final_color.x;
    _1884 = _rndx_final_color.y;
    _1885 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _1883;
  SV_Target.y = _1884;
  SV_Target.z = _1885;
  SV_Target.w = _1458;
  return SV_Target;
}
