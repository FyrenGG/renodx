struct PostProcessSonar_CDStruct {
  float _sonarRatio;
  float _miniSonarRatio;
  float _sonarRadius;
  float _contourLineThickness;
  uint _pulseColor;
  uint _pulseDetectColor;
  float _pulseFreq;
  float _pulseSpeed;
  uint _pulseNoiseTex;
  float _statusVignetteRatio1;
  float _statusVignetteRadius1;
  float _statusVignettePower1;
  float _statusVignetteChromaticShift1;
  uint _statusVignetteColor1;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t36, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

Texture2D<uint4> __3__36__0__0__g_gbufferBaseColor : register(t53, space36);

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
  uint _renderPassHousingEdited : packoffset(c032.x);
  uint _characterMeshEffectType : packoffset(c032.y);
};

struct BindlessParameters_PostProcessSonar_CD {
  PostProcessSonar_CDStruct BindlessParameters_PostProcessSonar_CD;
};

typedef BindlessParameters_PostProcessSonar_CD BindlessParameters_PostProcessSonar_CD_t;
ConstantBuffer<BindlessParameters_PostProcessSonar_CD_t> BindlessParameters_PostProcessSonar_CD[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _26;
  int _27;
  float _34;
  float _35;
  int _36;
  float _43;
  float _44;
  bool _45;
  bool _46;
  float _261;
  float _262;
  float _494;
  float _495;
  float _496;
  float _546;
  float _547;
  float _548;
  float _559;
  float _560;
  float _561;
  float _562;
  float _563;
  float _723;
  float _724;
  float _725;
  float _739;
  float _944;
  float _945;
  float _946;
  float _1039;
  float _1040;
  float _1041;
  float _1095;
  float _1096;
  float _1097;
  float _1116;
  float _1117;
  float _1118;
  float _1148;
  float _1149;
  float _1150;
  float _1164;
  float _1165;
  float _1166;
  float _51;
  float _52;
  uint _57;
  uint _58;
  float _66;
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
  float _86;
  float _87;
  float _88;
  float _89;
  float _105;
  float _106;
  float _107;
  float _108;
  float _110;
  int _120;
  int _127;
  int _128;
  float _131;
  float _134;
  float _136;
  float _161;
  float _162;
  float _163;
  int _164;
  int _171;
  int _172;
  float _175;
  float _178;
  float _180;
  float _209;
  int _221;
  int _228;
  int _229;
  float4 _236;
  float _241;
  float _242;
  float _247;
  float _254;
  float _255;
  float _258;
  float _259;
  float _265;
  float _266;
  float _270;
  int _271;
  float _278;
  float _279;
  float _280;
  int _281;
  float _288;
  float _289;
  int _290;
  float _297;
  float _298;
  float _302;
  float _304;
  float _305;
  float _307;
  float _311;
  float _312;
  float _316;
  float _321;
  float _332;
  float _333;
  float _335;
  float _337;
  float _342;
  float _343;
  int _346;
  float _353;
  float _354;
  float _359;
  float _363;
  float _364;
  uint _369;
  uint _370;
  uint4 _372;
  float4 _375;
  float _393;
  float _394;
  float _395;
  float _397;
  float _398;
  float _399;
  float _400;
  float _403;
  float _404;
  float _407;
  float _408;
  float _412;
  float _414;
  float _415;
  float _416;
  float _417;
  float _419;
  float _422;
  float _423;
  float _424;
  float _425;
  float _434;
  float _438;
  float _442;
  float _444;
  float _449;
  float _450;
  float _451;
  float _466;
  float _478;
  float _501;
  float _510;
  float _511;
  float _520;
  float _531;
  float _553;
  float _554;
  float4 _566;
  float _570;
  float _571;
  float _572;
  int _573;
  float _580;
  float _581;
  int _582;
  float _589;
  float _590;
  int _592;
  float _597;
  float _598;
  float _602;
  int _603;
  float _610;
  float _611;
  int _616;
  float _623;
  float _624;
  float _629;
  float _634;
  float _635;
  float _637;
  float _651;
  float _658;
  float _659;
  float _660;
  int _661;
  int _668;
  int _669;
  float _672;
  float _675;
  float _677;
  float _707;
  float _708;
  float _715;
  uint _726;
  float _728;
  float _741;
  bool _742;
  float _745;
  float _747;
  float _748;
  float _771;
  float _772;
  float _773;
  float _775;
  float _776;
  float _777;
  float _779;
  float _780;
  float _781;
  float _797;
  float _798;
  float _799;
  float _800;
  float _801;
  float _808;
  float _809;
  float _810;
  float _829;
  float _830;
  float _831;
  float _832;
  float _833;
  float _834;
  float _835;
  float _836;
  float _837;
  float _883;
  float _884;
  float _885;
  float _886;
  float _887;
  float _888;
  float _889;
  float _891;
  int _893;
  float _897;
  float _906;
  float _907;
  float _908;
  float _909;
  float _915;
  float _918;
  float _925;
  float _926;
  float _927;
  float _956;
  float _981;
  float _982;
  float _983;
  float _1002;
  float _1003;
  float _1004;
  float _1005;
  float _1008;
  float _1010;
  float _1014;
  float _1015;
  float _1016;
  float _1017;
  float _1019;
  float _1022;
  float _1042;
  float _1043;
  float _1047;
  float _1051;
  float _1052;
  float _1053;
  float _1054;
  float _1056;
  float _1057;
  float _1058;
  float _1060;
  float _1061;
  float _1062;
  float _1064;
  float _1065;
  float _1066;
  float _1079;
  float _1084;
  float _1106;
  float _1107;
  float _1111;
  float _1119;
  float _1154;
  float _1155;
  float _1159;
  _26 = _materialIndex;
  _27 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessSonar_CD_load]
  _34 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_27 < (uint)170000), _27, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._sonarRatio;
  _35 = WaveReadLaneFirst(_34);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
  _36 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessSonar_CD_load]
  _43 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_36 < (uint)170000), _36, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._miniSonarRatio;
  _44 = WaveReadLaneFirst(_43);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
  _45 = (_35 > 0.001f);
  _46 = (_44 > 0.001f);
  if (or(_45, _46)) {
    _51 = _bufferSizeAndInvSize.x;
    _52 = _bufferSizeAndInvSize.y;
    _57 = (uint)((_51 * TEXCOORD.x) + -0.5f);
    _58 = (uint)((_52 * TEXCOORD.y) + -0.5f);
    _66 = (TEXCOORD.x * 2.0f) + -1.0f;
    _68 = 1.0f - (TEXCOORD.y * 2.0f);
    _69 = max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_57, _58, 0)))).x) & 16777215)))) * 5.960465e-08f));
    _71 = _invViewProj[0].x;
    _72 = _invViewProj[1].x;
    _73 = _invViewProj[2].x;
    _74 = _invViewProj[3].x;
    _76 = _invViewProj[0].y;
    _77 = _invViewProj[1].y;
    _78 = _invViewProj[2].y;
    _79 = _invViewProj[3].y;
    _81 = _invViewProj[0].z;
    _82 = _invViewProj[1].z;
    _83 = _invViewProj[2].z;
    _84 = _invViewProj[3].z;
    _86 = _invViewProj[0].w;
    _87 = _invViewProj[1].w;
    _88 = _invViewProj[2].w;
    _89 = _invViewProj[3].w;
    _105 = mad(_84, _69, mad(_79, _68, (_74 * _66))) + _89;
    _106 = (mad(_81, _69, mad(_76, _68, (_71 * _66))) + _86) / _105;
    _107 = (mad(_82, _69, mad(_77, _68, (_72 * _66))) + _87) / _105;
    _108 = (mad(_83, _69, mad(_78, _68, (_73 * _66))) + _88) / _105;
    _110 = _seaBaseline;
    if (_107 < _110) {
      if (!((uint)((int)((((uint2)(__3__36__0__0__g_stencil.Load(int3(_57, _58, 0)))).x) & 127) + (int)(-51)) < (uint)17)) {
        _120 = WaveReadLaneFirst(_26);
        // [sem: bindlessParameters_PostProcessSonar_CD_load]
        _127 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_120 < (uint)170000), _120, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._pulseColor;
        _128 = WaveReadLaneFirst(_127);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
        _131 = (float)((uint)((uint)(((uint)((uint)(_128)) >> 16) & 255)));
        _134 = (float)((uint)((uint)(((uint)((uint)(_128)) >> 8) & 255)));
        _136 = (float)((uint)((uint)(_128 & 255)));
        _161 = select(((_131 * 0.003921569f) < 0.04045f), (_131 * 0.000303527f), exp2(log2((_131 * 0.003717127f) + 0.052132703f) * 2.4f));
        _162 = select(((_134 * 0.003921569f) < 0.04045f), (_134 * 0.000303527f), exp2(log2((_134 * 0.003717127f) + 0.052132703f) * 2.4f));
        _163 = select(((_136 * 0.003921569f) < 0.04045f), (_136 * 0.000303527f), exp2(log2((_136 * 0.003717127f) + 0.052132703f) * 2.4f));
        _164 = WaveReadLaneFirst(_26);
        // [sem: bindlessParameters_PostProcessSonar_CD_load]
        _171 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_164 < (uint)170000), _164, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._pulseDetectColor;
        _172 = WaveReadLaneFirst(_171);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
        _175 = (float)((uint)((uint)(((uint)((uint)(_172)) >> 16) & 255)));
        _178 = (float)((uint)((uint)(((uint)((uint)(_172)) >> 8) & 255)));
        _180 = (float)((uint)((uint)(_172 & 255)));
        _209 = _sonarDetectRatio;
        _221 = WaveReadLaneFirst(_26);
        // [sem: bindlessParameters_PostProcessSonar_CD_load]
        _228 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_221 < (uint)170000), _221, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._pulseNoiseTex;
        _229 = WaveReadLaneFirst(_228);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
        _236 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_229 < (uint)65000), _229, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_106 * 0.05f), (_108 * 0.05f)));
        _241 = (_236.x * 2.0f) + -0.99607843f;
        _242 = (_236.y * 2.0f) + -0.99607843f;
        _247 = sqrt(saturate(1.0f - dot(float2(_241, _242), float2(_241, _242)))) + -0.5f;
        if (_44 > _35) {
          _254 = _mainPosition.x;
          _255 = _mainPosition.z;
          _261 = _254;
          _262 = _255;
        } else {
          _258 = _sonarPosition.x;
          _259 = _sonarPosition.z;
          _261 = _258;
          _262 = _259;
        }
        _265 = ((_106 + -0.49803922f) + _236.x) - _261;
        _266 = (_247 + _108) - _262;
        _270 = sqrt((_266 * _266) + (_265 * _265));
        _271 = WaveReadLaneFirst(_26);
        // [sem: bindlessParameters_PostProcessSonar_CD_load]
        _278 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_271 < (uint)170000), _271, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._sonarRadius;
        _279 = WaveReadLaneFirst(_278);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
        _280 = _279 * 0.5f;
        _281 = WaveReadLaneFirst(_26);
        // [sem: bindlessParameters_PostProcessSonar_CD_load]
        _288 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_281 < (uint)170000), _281, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._pulseSpeed;
        _289 = WaveReadLaneFirst(_288);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
        _290 = WaveReadLaneFirst(_26);
        // [sem: bindlessParameters_PostProcessSonar_CD_load]
        _297 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_290 < (uint)170000), _290, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._pulseFreq;
        _298 = WaveReadLaneFirst(_297);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
        _302 = _time.x;
        _304 = ((_270 * 0.5f) * _298) - (_302 * _289);
        _305 = frac(_304);
        _307 = frac(_304 + 0.01f);
        _311 = 1.0f - saturate((_270 - _280) / _280);
        _312 = _279 * 2.5f;
        _316 = 1.0f - saturate((_270 - _312) / _312);
        if (_45) {
          _321 = log2(_307);
          _332 = _106 - _261;
          _333 = _108 - _262;
          _335 = rsqrt(dot(float2(_332, _333), float2(_332, _333)));  // [sem: invLength]
          _337 = ((exp2(_321 * 25.0f) * 0.03f) * saturate((1.0f - _307) * 20.0f)) * (_311 * _35);
          _342 = ((_337 * _332) * _335) + TEXCOORD.x;
          _343 = ((_337 * _333) * _335) + TEXCOORD.y;
          _346 = WaveReadLaneFirst(_26);
          // [sem: bindlessParameters_PostProcessSonar_CD_load]
          _353 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_346 < (uint)170000), _346, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._contourLineThickness;
          _354 = WaveReadLaneFirst(_353);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
          _359 = exp2(_321 * 4.0f);
          _363 = _bufferSizeAndInvSize.x;
          _364 = _bufferSizeAndInvSize.y;
          _369 = (uint)((_363 * _342) + -0.5f);
          _370 = (uint)((_364 * _343) + -0.5f);
          _372 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_369, _370, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
          _375 = __3__36__0__0__g_gbufferNormal.Load(int3(_369, _370, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
          _393 = (saturate(_375.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
          _394 = (saturate(_375.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
          _395 = (saturate(_375.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
          _397 = rsqrt(dot(float3(_393, _394, _395), float3(_393, _394, _395)));  // [sem: invLength]
          _398 = _397 * _393;
          _399 = _397 * _394;
          _400 = _395 * _397;
          _403 = (((float)((uint)((uint)(((uint)((uint)(_372.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
          _404 = (((float)((uint)((uint)(_372.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
          _407 = (_403 + _404) * 0.5f;
          _408 = (_403 - _404) * 0.5f;
          _412 = (1.0f - abs(_407)) - abs(_408);
          _414 = rsqrt(dot(float3(_407, _408, _412), float3(_407, _408, _412)));  // [sem: invLength]
          _415 = _414 * _407;
          _416 = _414 * _408;
          _417 = _414 * _412;
          _419 = select((_400 >= 0.0f), 1.0f, -1.0f);
          _422 = -0.0f - (1.0f / (_419 + _400));
          _423 = _399 * _422;
          _424 = _423 * _398;
          _425 = _419 * _398;
          _434 = mad(_417, _398, mad(_416, _424, ((((_425 * _398) * _422) + 1.0f) * _415)));
          _438 = mad(_417, _399, mad(_416, (_419 + (_423 * _399)), ((_415 * _419) * _424)));
          _442 = mad(_417, _400, mad(_416, (-0.0f - _399), (-0.0f - (_425 * _415))));
          _444 = rsqrt(dot(float3(_434, _438, _442), float3(_434, _438, _442)));  // [sem: invLength]
          _449 = _viewDir.x;
          _450 = _viewDir.y;
          _451 = _viewDir.z;
          // [sem: expr_sat]
          _466 = saturate(1.0f - abs(dot(float3((((_236.x * 0.2f) + -0.09960785f) + (_444 * _434)), (((_236.y * 0.2f) + -0.09960785f) + (_444 * _438)), ((_444 * _442) + (_247 * 0.2f))), float3((-0.0f - _449), (-0.0f - _450), (-0.0f - _451)))));
          _478 = saturate(((0.025f - (_35 * 1.025f)) + saturate(_270 / _279)) * 40.0f);  // [sem: expr_sat]
          _494 = _342;
          _495 = _343;
          _496 = (saturate((((((exp2(_321 * 24.0f) * 0.3f) * _466) + ((_359 * 0.1f) * select((frac(((_107 + -0.49803922f) + _236.y) * 0.05f) < (1.0f - _354)), 0.0f, 1.0f))) + ((saturate((_478 * 4.0f) * (1.0f - _478)) + ((pow(_466, 4.0f)) * _359)) * 0.25f)) * _311) + ((_316 * 0.2f) * saturate((_305 * 100.0f) + -99.0f))) * _35);
        } else {
          _494 = TEXCOORD.x;
          _495 = TEXCOORD.y;
          _496 = 0.0f;
        }
        if (_46) {
          _501 = log2(_307);
          _510 = _106 - _261;
          _511 = _108 - _262;
          _520 = ((((_44 * 0.03f) * exp2(_501 * 20.0f)) * saturate((1.0f - _307) * 20.0f)) * rsqrt(dot(float2(_510, _511), float2(_510, _511)))) * saturate(_311 * 2.0f);
          _531 = saturate(((0.025f - (_44 * 1.025f)) + saturate(_270 / _279)) * 40.0f);  // [sem: expr_sat]
          _546 = ((_520 * _510) + _494);
          _547 = ((_520 * _511) + _495);
          _548 = ((saturate((((saturate((_531 * 4.0f) * (1.0f - _531)) * 0.05f) + (exp2(_501 * 60.0f) * 0.09f)) * _311) + ((_316 * 0.05f) * saturate((_305 * 100.0f) + -99.0f))) * _44) + _496);
        } else {
          _546 = _494;
          _547 = _495;
          _548 = _496;
        }
        _553 = _exposure0.x;
        _554 = max(0.001f, _553);
        _559 = _546;
        _560 = _547;
        _561 = ((_548 * ((_209 * (select(((_175 * 0.003921569f) < 0.04045f), (_175 * 0.000303527f), exp2(log2((_175 * 0.003717127f) + 0.052132703f) * 2.4f)) - _161)) + _161)) / _554);
        _562 = ((_548 * ((_209 * (select(((_178 * 0.003921569f) < 0.04045f), (_178 * 0.000303527f), exp2(log2((_178 * 0.003717127f) + 0.052132703f) * 2.4f)) - _162)) + _162)) / _554);
        _563 = ((_548 * ((_209 * (select(((_180 * 0.003921569f) < 0.04045f), (_180 * 0.000303527f), exp2(log2((_180 * 0.003717127f) + 0.052132703f) * 2.4f)) - _163)) + _163)) / _554);
      } else {
        _559 = TEXCOORD.x;
        _560 = TEXCOORD.y;
        _561 = 0.0f;
        _562 = 0.0f;
        _563 = 0.0f;
      }
    } else {
      _559 = TEXCOORD.x;
      _560 = TEXCOORD.y;
      _561 = 0.0f;
      _562 = 0.0f;
      _563 = 0.0f;
    }
  } else {
    _559 = TEXCOORD.x;
    _560 = TEXCOORD.y;
    _561 = 0.0f;
    _562 = 0.0f;
    _563 = 0.0f;
  }
  _566 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_559, _560));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _570 = _566.x + _561;
  _571 = _566.y + _562;
  _572 = _566.z + _563;
  _573 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessSonar_CD_load]
  _580 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_573 < (uint)170000), _573, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._statusVignetteRatio1;
  _581 = WaveReadLaneFirst(_580);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
  _582 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessSonar_CD_load]
  _589 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_582 < (uint)170000), _582, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._statusVignetteChromaticShift1;
  _590 = WaveReadLaneFirst(_589);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
  _592 = _enableChromaticAberration;
  if (!(!(_581 >= 0.001f))) {
    _597 = TEXCOORD.x + -0.5f;
    _598 = TEXCOORD.y + -0.5f;
    _602 = sqrt((_598 * _598) + (_597 * _597));
    _603 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessSonar_CD_load]
    _610 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_603 < (uint)170000), _603, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._statusVignetteRadius1;
    _611 = WaveReadLaneFirst(_610);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
    _616 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessSonar_CD_load]
    _623 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_616 < (uint)170000), _616, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._statusVignettePower1;
    _624 = WaveReadLaneFirst(_623);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
    _629 = saturate(exp2(log2(1.0f - TEXCOORD.y) * _624) * (_602 / max(0.001f, (1.0f - _611))));  // [sem: expr_sat]
    // [sem: invLength]
    _634 = rsqrt(dot(float2(_597, _598), float2(_597, _598))) * (((((float)((uint)((uint)(_592)))) * _590) * 0.01f) * _602);
    _635 = _634 * _597;
    _637 = _634 * _598;
    _651 = saturate(_581 * 10.0f) * _629;
    _658 = (_651 * ((((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _635), (TEXCOORD.y - _637))))).x) - _570)) + _570;
    _659 = (_651 * ((((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y)))).y) - _571)) + _571;
    _660 = (_651 * ((((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_635 + TEXCOORD.x), (_637 + TEXCOORD.y))))).z) - _572)) + _572;
    _661 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessSonar_CD_load]
    _668 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_661 < (uint)170000), _661, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._statusVignetteColor1;
    _669 = WaveReadLaneFirst(_668);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
    _672 = (float)((uint)((uint)(((uint)((uint)(_669)) >> 16) & 255)));
    _675 = (float)((uint)((uint)(((uint)((uint)(_669)) >> 8) & 255)));
    _677 = (float)((uint)((uint)(_669 & 255)));
    _707 = _exposure0.x;
    _708 = max(0.001f, _707);
    _715 = saturate(_629) * _581;
    _723 = ((((select(((_672 * 0.003921569f) < 0.04045f), (_672 * 0.000303527f), exp2(log2((_672 * 0.003717127f) + 0.052132703f) * 2.4f)) / _708) - _658) * _715) + _658);
    _724 = ((((select(((_675 * 0.003921569f) < 0.04045f), (_675 * 0.000303527f), exp2(log2((_675 * 0.003717127f) + 0.052132703f) * 2.4f)) / _708) - _659) * _715) + _659);
    _725 = ((((select(((_677 * 0.003921569f) < 0.04045f), (_677 * 0.000303527f), exp2(log2((_677 * 0.003717127f) + 0.052132703f) * 2.4f)) / _708) - _660) * _715) + _660);
  } else {
    _723 = _570;
    _724 = _571;
    _725 = _572;
  }
  _726 = (uint)(SV_Position.y);
  _728 = _etcParams.y;
  if (_728 == 1.0f) {
    _739 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _726, 0)))).x) & 127)))) + 0.5f);
  } else {
    _739 = 0.0f;
  }
  _741 = _localToneMappingParams.w;
  _742 = (_741 > 0.0f);
  if (_742) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_723, _724, _725));
    _1002 = _rndx_tonemapped_color.x;
    _1003 = _rndx_tonemapped_color.y;
    _1004 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _1005 = _etcParams.z;
    if (_1005 == 0.0f) {
      _1008 = _etcParams.w;
      _1010 = 1.0f - abs(_1008);
      _1014 = saturate(_1008);  // [sem: _1008_sat]
      _1015 = (_1010 * _1002) + _1014;
      _1016 = (_1010 * _1003) + _1014;
      _1017 = (_1010 * _1004) + _1014;
      _1019 = _colorGradingParams.w;
      if (_1019 > 0.0f) {
        _1022 = saturate(_1019);  // [sem: _1019_sat]
        _1039 = (((max(0.0f, (1.0f - _1015)) - _1015) * _1022) + _1015);
        _1040 = (((max(0.0f, (1.0f - _1016)) - _1016) * _1022) + _1016);
        _1041 = (((max(0.0f, (1.0f - _1017)) - _1017) * _1022) + _1017);
      } else {
        _1039 = _1015;
        _1040 = _1016;
        _1041 = _1017;
      }
      _1042 = _userImageAdjust.x;
      _1043 = _userImageAdjust.y;
      _1047 = _1043 + 1.0f;
      _1051 = _1042 + 0.5f;
      _1052 = ((_1039 + -0.5f) * _1047) + _1051;
      _1053 = ((_1040 + -0.5f) * _1047) + _1051;
      _1054 = ((_1041 + -0.5f) * _1047) + _1051;
      _1056 = _colorBlind0.x;
      _1057 = _colorBlind0.y;
      _1058 = _colorBlind0.z;
      _1060 = _colorBlind1.x;
      _1061 = _colorBlind1.y;
      _1062 = _colorBlind1.z;
      _1064 = _colorBlind2.x;
      _1065 = _colorBlind2.y;
      _1066 = _colorBlind2.z;
      _1079 = _userImageAdjust.w;
      _1084 = 2.2f / ((min(max(_1079, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1095 = exp2(log2(saturate(mad(_1058, _1054, mad(_1057, _1053, (_1056 * _1052))))) * _1084);
      _1096 = exp2(log2(saturate(mad(_1062, _1054, mad(_1061, _1053, (_1060 * _1052))))) * _1084);
      _1097 = exp2(log2(saturate(mad(_1066, _1054, mad(_1065, _1053, (_1064 * _1052))))) * _1084);
    } else {
      _1095 = _1002;
      _1096 = _1003;
      _1097 = _1004;
    }
  } else {
    _1095 = _723;
    _1096 = _724;
    _1097 = _725;
  }
  if (_728 > 1.0f) {
    _1106 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _1107 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_728 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _1111 = saturate(1.0f - (dot(float2(_1106, _1107), float2(_1106, _1107)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _1116 = (_1111 * _1095);
    _1117 = (_1111 * _1096);
    _1118 = (_1111 * _1097);
  } else {
    _1116 = _1095;
    _1117 = _1096;
    _1118 = _1097;
  }
  _1119 = _etcParams.z;
  if (and(_742, (_1119 > 0.0f))) {
    _1148 = select((_1116 <= 0.0031308f), (_1116 * 12.92f), (((pow(_1116, 0.41666666f)) * 1.055f) + -0.055f));
    _1149 = select((_1117 <= 0.0031308f), (_1117 * 12.92f), (((pow(_1117, 0.41666666f)) * 1.055f) + -0.055f));
    _1150 = select((_1118 <= 0.0031308f), (_1118 * 12.92f), (((pow(_1118, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1148 = _1116;
    _1149 = _1117;
    _1150 = _1118;
  }
  if (!(!(_728 >= 1.0f))) {
    _1154 = _viewDir.w;
    _1155 = (float)((uint)((uint)(_726)));
    if (!(_1155 < _1154)) {
      _1159 = _screenSizeAndInvSize.y;
      if (!(_1155 >= (_1159 - _1154))) {
        _1164 = _1148;
        _1165 = _1149;
        _1166 = _1150;
      } else {
        _1164 = 0.0f;
        _1165 = 0.0f;
        _1166 = 0.0f;
      }
    } else {
      _1164 = 0.0f;
      _1165 = 0.0f;
      _1166 = 0.0f;
    }
  } else {
    _1164 = _1148;
    _1165 = _1149;
    _1166 = _1150;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_1164, _1165, _1166), _sunDirection.y, _moonDirection.y);
    _1164 = _rndx_final_color.x;
    _1165 = _rndx_final_color.y;
    _1166 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _1164;
  SV_Target.y = _1165;
  SV_Target.z = _1166;
  SV_Target.w = _739;
  return SV_Target;
}
