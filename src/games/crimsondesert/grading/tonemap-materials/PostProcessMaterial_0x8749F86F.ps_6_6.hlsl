struct PostProcessUber_CDStruct {
  uint _noiseTex;
  float _itemRatio;
  float _borderRatio;
  float _borderWidth;
  float _borderSmoothness;
  float _borderEdgeNoiseRatio;
  float2 _borderEdgeNoiseOffset;
  float2 _borderEdgeNoiseTile;
  uint _borderColor;
  uint _borderEdgeNoiseTexture;
  float _borderFlickerSpeed;
  float _borderFlickerIntensity;
  float2 _borderFlickerOpacityMinMax;
  float _dropItemFakeLightIntensity;
  float _dropItemBlurWidth;
  float _dropItemBlurIntensity;
  float3 _channelBrightness;
  float _contrast;
  float3 _saturation;
  float _fishEyeMaxPower;
  uint _enemyMaskColor;
  uint _objectiveMaskColor;
  uint _suffocationColorShallow;
  uint _suffocationColorDeep;
  float _uiMainMenuEffect;
  float _uiQuickSlotEffect;
  uint _detectColorBase;
  float _detectModeG;
  float _detectModeR;
  float _detectModeB;
  float _detectModeKnowledge;
  float _detectModeInterrupt;
  uint _detectLiftColor;
  float _statusVignetteRatio1;
  float _statusVignetteRadius1;
  float _statusVignettePower1;
  float _statusVignetteChromaticShift1;
  uint _statusVignetteColor1;
  float _statusVignetteRatio2;
  float _statusVignetteRadius2;
  float _statusVignettePower2;
  float _statusVignetteChromaticShift2;
  uint _statusVignetteColor2;
  float _statusVignetteRatio3;
  float _statusVignetteRadius3;
  float _statusVignettePower3;
  float _statusVignetteChromaticShift3;
  uint _statusVignetteColor3;
  uint _temperatureWarningTex;
  uint _electrocutionTex;
  uint _waterDropTex;
  uint _waterStreakTex;
  uint _enemyAlertTex;
  uint _wantedRegionColor;
  float _chromaticAberrationRatio;
  float _chromaticAberrationShiftValue;
  float2 _chromaticAberrationShiftPosition;
  float _invertColor;
  uint _followLearningColor;
  uint _followLearningSaturationTone;
  uint _followLearningNoiseTex;
  float _isBloodEffect;
  float _testEffectRatio;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_noiseTex : register(t128, space36);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

Texture2D<uint4> __3__36__0__0__g_gbufferBaseColor : register(t53, space36);

Texture2D<float4> __3__36__0__0__g_gbufferNormal : register(t54, space36);

Texture2D<uint> __3__36__0__0__g_CustomRenderPassValue : register(t55, space36);

Texture2D<float4> __3__36__0__0__g_CustomRenderPassDepth : register(t56, space36);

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

struct BindlessParameters_PostProcessUber_CD {
  PostProcessUber_CDStruct BindlessParameters_PostProcessUber_CD;
};

typedef BindlessParameters_PostProcessUber_CD BindlessParameters_PostProcessUber_CD_t;
ConstantBuffer<BindlessParameters_PostProcessUber_CD_t> BindlessParameters_PostProcessUber_CD[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointWrap : register(s8, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _32;
  float _34;
  float _35;
  float _36;
  float _38;
  float _40;
  int _42;
  float _49;
  float _50;
  int _51;
  float _58;
  float _59;
  int _60;
  float _67;
  float _68;
  int _69;
  float _76;
  float _77;
  int _79;
  float _81;
  int _82;
  float _89;
  float _90;
  int _92;
  float _94;
  int _95;
  float _102;
  float _103;
  int _105;
  float _107;
  int _108;
  float _115;
  float _116;
  int _118;
  float _120;
  int _121;
  float _128;
  float _129;
  int _130;
  float _137;
  float _138;
  int _139;
  float _146;
  float _147;
  float _174;
  float _213;
  float _214;
  float _217;
  float _218;
  float _239;
  float _240;
  float _283;
  float _284;
  float _285;
  float _339;
  float _340;
  float _341;
  float _376;
  float _461;
  float _462;
  float _463;
  float _504;
  float _505;
  float _506;
  float _557;
  float _558;
  float _559;
  float _621;
  float _622;
  float _623;
  float _624;
  float _625;
  float _626;
  float _696;
  float _697;
  float _698;
  float _756;
  float _757;
  float _959;
  float _960;
  float _961;
  float _994;
  float _995;
  float _996;
  int _997;
  float _1174;
  float _1175;
  float _1176;
  float _1239;
  float _1240;
  float _1241;
  float _1281;
  float _1282;
  float _1283;
  float _1492;
  float _1493;
  float _1494;
  float _1629;
  float _1630;
  float _1631;
  float _1693;
  float _1694;
  float _1695;
  float _1696;
  float _1697;
  float _1698;
  float _1897;
  float _1984;
  float _1985;
  float _1986;
  float _2108;
  float _2109;
  float _2110;
  float _2229;
  float _2230;
  float _2231;
  float _2349;
  float _2350;
  float _2351;
  float _2412;
  float _2413;
  float _2414;
  bool _2768;
  bool _2785;
  float _2832;
  float _2833;
  float _2834;
  float _2835;
  float _2968;
  float _2969;
  float _2970;
  float _3000;
  float _3001;
  float _3002;
  float _3145;
  float _3146;
  float _3147;
  float _3161;
  float _3366;
  float _3367;
  float _3368;
  float _3461;
  float _3462;
  float _3463;
  float _3517;
  float _3518;
  float _3519;
  float _3538;
  float _3539;
  float _3540;
  float _3570;
  float _3571;
  float _3572;
  float _3586;
  float _3587;
  float _3588;
  float _153;
  float _156;
  float _158;
  float _161;
  float _162;
  float _163;
  float _164;
  float _166;
  float _178;
  float _183;
  float _187;
  float _196;
  float _202;
  float _207;
  int _219;
  float _226;
  float _227;
  float4 _243;
  int _247;
  int _254;
  int _255;
  float _257;
  float4 _267;
  float _272;
  float _286;
  float _296;
  float4 _308;
  float _317;
  float _318;
  float _328;
  float _331;
  int _342;
  float _349;
  float _350;
  int _355;
  float _362;
  float _363;
  int _366;
  float _373;
  float _374;
  float _384;
  float4 _408;
  int _413;
  float _420;
  float _421;
  bool _423;
  bool _424;
  int _426;
  float _433;
  float _434;
  float _444;
  float _445;
  float _456;
  float _478;
  float _479;
  float _488;
  float _489;
  float _491;
  int _511;
  float _518;
  float _519;
  float _520;
  float _521;
  float _522;
  float _523;
  float _532;
  float _533;
  float _535;
  int _560;
  float _567;
  float _568;
  int _569;
  float _576;
  float _577;
  int _578;
  float _585;
  float _586;
  int _587;
  float _594;
  float _595;
  int _596;
  float _603;
  float _604;
  float _609;
  bool _627;
  float _631;
  float _632;
  float _633;
  float _635;
  float _640;
  float _642;
  float _644;
  float _646;
  float _647;
  float _648;
  float _652;
  float _657;
  float _667;
  float _668;
  float _676;
  float _683;
  float _684;
  float _685;
  float _700;
  float _702;
  float _707;
  float _711;
  uint2 _715;
  uint _730;
  int _732;
  float _740;
  float _741;
  float _743;
  float _744;
  float _745;
  float _759;
  float _760;
  float _761;
  float _762;
  float _764;
  float4 _770;
  int _776;
  float _780;
  int _783;
  float _790;
  float _791;
  float _792;
  int _797;
  int _801;
  float _805;
  float _806;
  float _818;
  int _832;
  int _835;
  float _842;
  float _843;
  float _847;
  float _849;
  int _853;
  int _860;
  int _861;
  float _864;
  float _867;
  float _869;
  float _901;
  float _902;
  int _914;
  bool _915;
  int _918;
  int _920;
  int _925;
  float _929;
  float _933;
  float _937;
  float _938;
  float _939;
  float _945;
  float _946;
  float _947;
  int _950;
  int _953;
  bool _954;
  float _966;
  float _968;
  float _999;
  float _1003;
  int _1006;
  int _1013;
  int _1014;
  float _1017;
  float _1020;
  float _1022;
  float _1054;
  float _1055;
  float _1060;
  float _1062;
  float _1063;
  float _1065;
  float _1071;
  float _1073;
  float _1074;
  float _1076;
  float _1077;
  float _1078;
  float _1080;
  float _1081;
  float _1082;
  float _1084;
  float _1085;
  float _1086;
  float _1088;
  float _1089;
  float _1090;
  float _1102;
  float _1106;
  float _1107;
  float _1108;
  float _1109;
  float _1113;
  float _1120;
  float _1122;
  float _1129;
  float _1133;
  float _1136;
  float _1137;
  float _1140;
  float _1144;
  float _1146;
  float _1147;
  float _1163;
  float _1178;
  float _1182;
  float4 _1188;
  float _1194;
  float _1197;
  float _1198;
  float _1199;
  float _1207;
  float _1212;
  float _1213;
  float _1228;
  float _1242;
  float _1243;
  float _1247;
  float _1248;
  float _1252;
  float _1253;
  float _1261;
  float _1268;
  float _1269;
  float _1270;
  float _1285;
  float _1290;
  float _1291;
  float _1296;
  float _1300;
  float _1302;
  bool _1305;
  bool _1306;
  bool _1307;
  bool _1308;
  float _1320;
  float4 _1331;
  float _1336;
  float _1340;
  float _1342;
  float _1346;
  float _1349;
  float _1356;
  float _1358;
  float _1361;
  int _1362;
  int _1369;
  int _1370;
  int _1379;
  int _1386;
  int _1387;
  float _1390;
  float _1393;
  float _1395;
  float _1403;
  float _1406;
  float _1409;
  float _1412;
  float _1434;
  float _1435;
  float _1436;
  float _1438;
  float _1439;
  float _1444;
  float _1447;
  float _1448;
  float _1467;
  float _1468;
  float _1469;
  float _1476;
  float _1477;
  float _1478;
  float _1496;
  float _1500;
  float _1514;
  float _1515;
  float _1526;
  int _1529;
  int _1536;
  int _1537;
  float _1551;
  float _1554;
  float _1555;
  float _1563;
  float _1567;
  float _1579;
  float _1582;
  float _1583;
  int _1589;
  bool _1591;
  float _1593;
  float _1600;
  float _1602;
  float _1604;
  float _1608;
  float _1609;
  float _1616;
  float _1617;
  float _1618;
  int _1632;
  float _1639;
  float _1640;
  float _1641;
  float _1642;
  float _1643;
  float _1644;
  int _1645;
  float _1652;
  float _1653;
  float _1654;
  float _1655;
  float _1656;
  float _1657;
  int _1658;
  float _1665;
  float _1666;
  int _1668;
  bool _1671;
  bool _1678;
  float _1679;
  bool _1687;
  float _1688;
  float _1699;
  float _1700;
  float _1701;
  float _1705;
  float _1707;
  float _1709;
  float _1714;
  int _1719;
  float _1726;
  float _1727;
  float _1731;
  float _1738;
  float _1739;
  float _1740;
  int _1741;
  float _1748;
  float _1749;
  float _1751;
  float _1752;
  float _1762;
  float _1763;
  float _1764;
  int _1765;
  float _1772;
  float _1773;
  int _1776;
  float _1783;
  float _1784;
  float _1785;
  float _1786;
  int _1789;
  float _1796;
  float _1797;
  float _1798;
  float _1799;
  int _1802;
  int _1809;
  int _1810;
  int _1819;
  float _1826;
  float _1827;
  int _1828;
  float _1835;
  float _1836;
  float _1842;
  float _1845;
  float _1846;
  float _1855;
  int _1856;
  float _1863;
  float _1864;
  int _1867;
  float _1874;
  float _1875;
  float _1876;
  float _1877;
  float _1879;
  int _1885;
  float _1892;
  float _1893;
  int _1899;
  float _1906;
  float _1907;
  float _1913;
  int _1914;
  int _1921;
  int _1922;
  float _1925;
  float _1928;
  float _1930;
  float _1955;
  int _1959;
  bool _1962;
  float _1963;
  float _1968;
  float _1970;
  float _1989;
  float _1990;
  int _1995;
  float _2002;
  float _2003;
  int _2009;
  float _2016;
  float _2017;
  float _2022;
  float _2027;
  float _2034;
  float _2035;
  float _2036;
  int _2037;
  int _2044;
  int _2045;
  float _2048;
  float _2051;
  float _2053;
  float _2078;
  int _2082;
  bool _2085;
  float _2086;
  float _2092;
  float _2093;
  float _2100;
  float _2113;
  float _2114;
  int _2119;
  float _2126;
  float _2127;
  int _2132;
  float _2139;
  float _2140;
  float _2145;
  float _2148;
  float _2155;
  float _2156;
  float _2157;
  int _2158;
  int _2165;
  int _2166;
  float _2169;
  float _2172;
  float _2174;
  float _2199;
  int _2203;
  bool _2206;
  float _2207;
  float _2213;
  float _2214;
  float _2221;
  float _2234;
  float _2235;
  int _2240;
  float _2247;
  float _2248;
  int _2252;
  float _2259;
  float _2260;
  float _2265;
  float _2268;
  float _2275;
  float _2276;
  float _2277;
  int _2278;
  int _2285;
  int _2286;
  float _2289;
  float _2292;
  float _2294;
  float _2319;
  int _2323;
  bool _2326;
  float _2327;
  float _2333;
  float _2334;
  float _2341;
  float _2353;
  float _2356;
  float _2357;
  float _2358;
  float _2366;
  float _2374;
  float _2382;
  float _2385;
  float _2388;
  float _2395;
  float _2396;
  float _2397;
  float _2399;
  float _2401;
  float _2416;
  int _2419;
  int _2426;
  int _2427;
  float _2430;
  float _2433;
  float _2435;
  float _2464;
  float _2465;
  float _2466;
  float _2467;
  float _2468;
  int _2469;
  int _2476;
  int _2477;
  float _2479;
  float4 _2488;
  float _2495;
  float _2498;
  float _2500;
  float _2501;
  float _2503;
  float _2504;
  float _2505;
  float _2506;
  float _2508;
  float _2509;
  float _2510;
  float _2511;
  float _2513;
  float _2514;
  float _2515;
  float _2516;
  float _2518;
  float _2519;
  float _2520;
  float _2521;
  float _2537;
  float _2542;
  float _2543;
  uint _2548;
  uint _2549;
  uint4 _2551;
  float4 _2554;
  float _2572;
  float _2573;
  float _2574;
  float _2576;
  float _2577;
  float _2578;
  float _2579;
  float _2582;
  float _2583;
  float _2586;
  float _2587;
  float _2591;
  float _2593;
  float _2594;
  float _2595;
  float _2596;
  float _2598;
  float _2601;
  float _2602;
  float _2603;
  float _2604;
  float _2613;
  float _2617;
  float _2621;
  float _2623;
  float _2625;
  float _2626;
  float _2628;
  float _2629;
  float _2632;
  float _2633;
  float4 _2640;
  float _2643;
  float _2652;
  float _2655;
  float _2656;
  float _2661;
  float _2663;
  float _2668;
  float _2671;
  float _2672;
  float _2677;
  float _2679;
  float _2681;
  float _2687;
  float _2697;
  float _2700;
  float _2702;
  bool _2705;
  bool _2706;
  bool _2707;
  bool _2708;
  float _2716;
  float _2720;
  float4 _2733;
  float _2736;
  float _2737;
  float _2750;
  int _2761;
  int _2765;
  bool _2769;
  bool _2771;
  int _2773;
  int _2776;
  int _2782;
  float _2787;
  float _2794;
  float _2795;
  float _2796;
  bool _2797;
  float _2804;
  float4 _2808;
  float _2822;
  float _2836;
  float _2843;
  float _2844;
  float _2845;
  float _2847;
  float _2853;
  float _2860;
  float _2861;
  float _2862;
  int _2863;
  int _2870;
  int _2871;
  float _2874;
  float _2877;
  float _2879;
  float _2904;
  float _2905;
  float _2906;
  float _2910;
  float _2912;
  float _2914;
  float _2919;
  float _2925;
  float _2932;
  float _2933;
  float _2934;
  float _2937;
  float _2938;
  float _2939;
  float _2948;
  float _2953;
  float _2957;
  float _2971;
  float _2973;
  float _2975;
  float _2982;
  float _2983;
  float _2984;
  float _2989;
  float _3004;
  float _3005;
  float _3006;
  float _3007;
  float _3012;
  float _3013;
  float _3014;
  float _3015;
  int _3020;
  bool _3022;
  float _3027;
  float _3028;
  float _3036;
  float4 _3045;
  float _3048;
  float _3049;
  float _3059;
  float _3062;
  float _3063;
  int _3074;
  int _3081;
  int _3082;
  float4 _3089;
  bool _3094;
  bool _3096;
  bool _3100;
  bool _3108;
  float _3119;
  float _3120;
  float _3121;
  float _3122;
  float _3125;
  float _3126;
  float _3127;
  float _3128;
  float _3132;
  float _3134;
  uint _3148;
  float _3150;
  float _3163;
  bool _3164;
  float _3167;
  float _3169;
  float _3170;
  float _3193;
  float _3194;
  float _3195;
  float _3197;
  float _3198;
  float _3199;
  float _3201;
  float _3202;
  float _3203;
  float _3219;
  float _3220;
  float _3221;
  float _3222;
  float _3223;
  float _3230;
  float _3231;
  float _3232;
  float _3251;
  float _3252;
  float _3253;
  float _3254;
  float _3255;
  float _3256;
  float _3257;
  float _3258;
  float _3259;
  float _3305;
  float _3306;
  float _3307;
  float _3308;
  float _3309;
  float _3310;
  float _3311;
  float _3313;
  int _3315;
  float _3319;
  float _3328;
  float _3329;
  float _3330;
  float _3331;
  float _3337;
  float _3340;
  float _3347;
  float _3348;
  float _3349;
  float _3378;
  float _3403;
  float _3404;
  float _3405;
  float _3424;
  float _3425;
  float _3426;
  float _3427;
  float _3430;
  float _3432;
  float _3436;
  float _3437;
  float _3438;
  float _3439;
  float _3441;
  float _3444;
  float _3464;
  float _3465;
  float _3469;
  float _3473;
  float _3474;
  float _3475;
  float _3476;
  float _3478;
  float _3479;
  float _3480;
  float _3482;
  float _3483;
  float _3484;
  float _3486;
  float _3487;
  float _3488;
  float _3501;
  float _3506;
  float _3528;
  float _3529;
  float _3533;
  float _3541;
  float _3576;
  float _3577;
  float _3581;
  _32 = _materialIndex;
  _34 = _srcTargetSizeAndInv.x;
  _35 = _srcTargetSizeAndInv.y;
  _36 = _34 / _35;
  _38 = _srcTargetSizeAndInv.x;
  _40 = _srcTargetSizeAndInv.y;
  _42 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _49 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_42 < (uint)170000), _42, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteRatio1;
  _50 = WaveReadLaneFirst(_49);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _51 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _58 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_51 < (uint)170000), _51, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteRatio2;
  _59 = WaveReadLaneFirst(_58);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _60 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _67 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_60 < (uint)170000), _60, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteRatio3;
  _68 = WaveReadLaneFirst(_67);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _69 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _76 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_69 < (uint)170000), _69, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteChromaticShift1;
  _77 = WaveReadLaneFirst(_76);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _79 = _enableChromaticAberration;
  _81 = ((float)((uint)((uint)(_79)))) * _77;
  _82 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _89 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_82 < (uint)170000), _82, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteChromaticShift2;
  _90 = WaveReadLaneFirst(_89);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _92 = _enableChromaticAberration;
  _94 = ((float)((uint)((uint)(_92)))) * _90;
  _95 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _102 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_95 < (uint)170000), _95, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteChromaticShift3;
  _103 = WaveReadLaneFirst(_102);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _105 = _enableChromaticAberration;
  _107 = ((float)((uint)((uint)(_105)))) * _103;
  _108 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _115 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_108 < (uint)170000), _108, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._chromaticAberrationRatio;
  _116 = WaveReadLaneFirst(_115);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _118 = _enableChromaticAberration;
  _120 = ((float)((uint)((uint)(_118)))) * _116;
  // RenoDX: >>> [Patch: BasicPostProcessChromaticAberration] [Version: 1.13.00]
  // Description: SDR gameplay on the material-final arrangement can use this composite material shader as the final visible output and skip the standalone SDR final shader where RenoDX normally scales chromatic aberration. Apply the RenoDX Chromatic Aberration setting to this shader's generic material chromatic aberration ratio while leaving separate status/vignette chromatic effects under the game's native controls.
  _120 *= CUSTOM_CHROMATIC_ABERRATION;
  // RenoDX: <<< [Patch: BasicPostProcessChromaticAberration]
  _121 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _128 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_121 < (uint)170000), _121, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._chromaticAberrationShiftValue;
  _129 = WaveReadLaneFirst(_128);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _130 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _137 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_130 < (uint)170000), _130, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._isBloodEffect;
  _138 = WaveReadLaneFirst(_137);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _139 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _146 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_139 < (uint)170000), _139, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._fishEyeMaxPower;
  _147 = WaveReadLaneFirst(_146);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  bool __defer_0_155 = false;
  [branch]
  if ((or((_147 > 0.001f), (_147 < -0.001f))) || ((_followLearning) > 0.001f)) {
    __defer_0_155 = true;
  } else {
    _217 = TEXCOORD.x;
    _218 = TEXCOORD.y;
  }
  if (__defer_0_155) {
    _156 = 0.5f / _36;
    _158 = _srcTargetSizeAndInv.x;
    _161 = ((_38 * TEXCOORD.x) / _158) + -0.5f;
    _162 = ((_40 * TEXCOORD.y) / _158) - _156;
    _163 = dot(float2(_161, _162), float2(_161, _162));
    _164 = sqrt(_163);
    _166 = _followLearning;
    if (_166 > 0.001f) {
      _174 = ((pow(_166, 0.25f)) * 1.5f);
    } else {
      _174 = _147;
    }
    if (_174 > 0.0f) {
      _178 = sqrt(dot(float2(0.5f, _156), float2(0.5f, _156)));
      _183 = tan(_174 * _164) * (rsqrt(_163) * _178);
      _187 = tan(_178 * _174);
      _213 = (((_183 * _161) / _187) + 0.5f);
      _214 = (((_183 * _162) / _187) + _156);
    } else {
      if (_174 < 0.0f) {
        _196 = select((_36 < 1.0f), 0.5f, _156);
        _202 = atan((_174 * _164) * -10.0f) * (rsqrt(_163) * _196);
        _207 = atan((_174 * -10.0f) * _196);
        _213 = (((_202 * _161) / _207) + 0.5f);
        _214 = (((_202 * _162) / _207) + _156);
      } else {
        _213 = 0.0f;
        _214 = 0.0f;
      }
    }
    _217 = _213;
    _218 = (_214 * _36);
  }
  _219 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _226 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_219 < (uint)170000), _219, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._uiQuickSlotEffect;
  _227 = WaveReadLaneFirst(_226);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  if (!(!(_227 >= 0.001f))) {
    _239 = ((_227 * (0.03f - (_217 * 0.060000002f))) + _217);
    _240 = ((_227 * (0.03f - (_218 * 0.060000002f))) + _218);
  } else {
    _239 = _217;
    _240 = _218;
  }
  _243 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(_239, _240));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _247 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _254 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_247 < (uint)170000), _247, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._noiseTex;
  _255 = WaveReadLaneFirst(_254);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _257 = _waterExitProgress;
  [branch]
  if (_257 > 0.0001f) {
    _267 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_239, _240));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _272 = _267.w * (1.0f - saturate((saturate(_257) + -0.98f) * 50.0f));
    _283 = ((_272 * (_267.x - _243.x)) + _243.x);
    _284 = ((_272 * (_267.y - _243.y)) + _243.y);
    _285 = ((_272 * (_267.z - _243.z)) + _243.z);
  } else {
    _283 = _243.x;
    _284 = _243.y;
    _285 = _243.z;
  }
  _286 = _fleeCount;
  [branch]
  if (!(!(_286 >= 0.001f))) {
    _296 = _time.x;
    _308 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_255 < (uint)65000), _255, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((TEXCOORD.x * 4.0f), ((((_286 * 0.001f) + -0.1f) + ((TEXCOORD.y / _36) * 4.0f)) + (_296 * 0.02f))));
    _317 = (TEXCOORD.x + -0.5f) + ((_308.x + -0.5f) * 0.15f);
    _318 = (TEXCOORD.y + -0.5f) + ((_308.y + -0.5f) * 0.15f);
    _328 = _fleeCount;
    // [sem: expr_sat]
    _331 = saturate(_328 * 0.2f) * saturate((((_286 * 0.005f) + -0.6f) + sqrt((_317 * _317) + (_318 * _318))) / ((_286 * 0.004f) + 0.1f));
    _339 = (_283 - (_331 * _283));
    _340 = (_284 - (_331 * _284));
    _341 = (_285 - (_331 * _285));
  } else {
    _339 = _283;
    _340 = _284;
    _341 = _285;
  }
  _342 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _349 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_342 < (uint)170000), _342, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._uiMainMenuEffect;
  _350 = WaveReadLaneFirst(_349);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  if (or((_227 >= 0.001f), (_350 >= 0.001f))) {
    _355 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _362 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_355 < (uint)170000), _355, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._uiMainMenuEffect;
    _363 = WaveReadLaneFirst(_362);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    if (_363 > _227) {
      _366 = WaveReadLaneFirst(_32);
      // [sem: bindlessParameters_PostProcessUber_CD_load]
      _373 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_366 < (uint)170000), _366, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._uiMainMenuEffect;
      _374 = WaveReadLaneFirst(_373);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
      _376 = _374;
    } else {
      _376 = _227;
    }
    _384 = _376 * 0.5f;
    _408 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_255 < (uint)65000), _255, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((TEXCOORD.x * 2.0f) * _36), (TEXCOORD.y * 2.0f)));
    _413 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _420 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_413 < (uint)170000), _413, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._uiMainMenuEffect;
    _421 = WaveReadLaneFirst(_420);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _423 = (_227 < 0.001f);
    _424 = and(_423, (_421 >= 0.001f));
    _426 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _433 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_426 < (uint)170000), _426, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._uiMainMenuEffect;
    _434 = WaveReadLaneFirst(_433);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _444 = (TEXCOORD.y - select(_424, 0.55f, 0.5f)) - ((_408.y + -0.5f) * 0.05f);
    _445 = ((TEXCOORD.x - ((_408.x + -0.5f) * 0.05f)) + select(_424, -0.42f, -0.5f)) * _36;
    _456 = ((_376 * -0.9f) * (1.0f - saturate((select(and(_423, (_434 >= 0.001f)), 0.35f, 0.4f) - sqrt((_445 * _445) + (_444 * _444))) * 1.4285715f))) + 1.0f;
    _461 = (_456 * ((_384 * (((_340 * 0.75f) - (_339 * 0.607f)) + (_341 * 0.189f))) + _339));
    _462 = (_456 * ((_384 * (((_339 * 0.349f) - (_340 * 0.314f)) + (_341 * 0.168f))) + _340));
    _463 = (_456 * ((_384 * (((_339 * 0.272f) + (_340 * 0.534f)) - (_341 * 0.869f))) + _341));
  } else {
    _461 = _339;
    _462 = _340;
    _463 = _341;
  }
  if ((and((_50 >= 0.001f), (_81 >= 0.001f))) || (and((_59 >= 0.001f), (_94 >= 0.001f))) || (and((_68 >= 0.001f), (_107 >= 0.001f)))) {
    _478 = _239 + -0.5f;
    _479 = _240 + -0.5f;
    // [sem: invLength]
    _488 = rsqrt(dot(float2(_478, _479), float2(_478, _479))) * ((max(max(_81, _94), _107) * 0.01f) * sqrt((_479 * _479) + (_478 * _478)));
    _489 = _488 * _478;
    _491 = _488 * _479;
    _504 = (((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_239 - _489), (_240 - _491))))).x);
    _505 = (((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_239, _240)))).y);
    _506 = (((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_489 + _239), (_491 + _240))))).z);
  } else {
    _504 = _461;
    _505 = _462;
    _506 = _463;
  }
  if (and((_120 >= 0.001f), (_129 >= 0.001f))) {
    _511 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _518 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_511 < (uint)170000), _511, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._chromaticAberrationShiftPosition.x;
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _519 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_511 < (uint)170000), _511, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._chromaticAberrationShiftPosition.y;
    _520 = WaveReadLaneFirst(_518);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _521 = WaveReadLaneFirst(_519);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _522 = _239 - _520;
    _523 = _240 - _521;
    _532 = rsqrt(dot(float2(_522, _523), float2(_522, _523))) * ((_129 * 0.01f) * sqrt((_523 * _523) + (_522 * _522)));  // [sem: invLength]
    _533 = _532 * _522;
    _535 = _532 * _523;
    _557 = ((((((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_239 - _533), (_240 - _535))))).x) - _504) * _120) + _504);
    _558 = ((((((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_239, _240)))).y) - _505) * _120) + _505);
    _559 = ((((((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_533 + _239), (_535 + _240))))).z) - _506) * _120) + _506);
  } else {
    _557 = _461;
    _558 = _462;
    _559 = _463;
  }
  _560 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _567 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_560 < (uint)170000), _560, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._detectModeG;
  _568 = WaveReadLaneFirst(_567);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _569 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _576 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_569 < (uint)170000), _569, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._detectModeR;
  _577 = WaveReadLaneFirst(_576);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _578 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _585 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_578 < (uint)170000), _578, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._detectModeB;
  _586 = WaveReadLaneFirst(_585);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _587 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _594 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_587 < (uint)170000), _587, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._detectModeKnowledge;
  _595 = WaveReadLaneFirst(_594);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _596 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _603 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_596 < (uint)170000), _596, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._detectModeInterrupt;
  _604 = WaveReadLaneFirst(_603);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _609 = saturate((((_577 + _568) + _586) + _595) + _604);  // [sem: expr_sat]
  [branch]
  if (_609 > 0.0f) {
    if (!(_568 >= 0.001f)) {
      if (!(_577 >= 0.001f)) {
        if (!(_586 >= 0.001f)) {
          if (!(!(_595 >= 0.001f))) {
            _621 = 0.6f;
            _622 = 0.6f;
            _623 = 0.8f;
            _624 = 0.5f;
            _625 = 0.45f;
            _626 = 0.95f;
          } else {
            _621 = 0.0f;
            _622 = 0.0f;
            _623 = 0.0f;
            _624 = 0.0f;
            _625 = 0.0f;
            _626 = 0.0f;
          }
        } else {
          _621 = 0.6f;
          _622 = 0.7f;
          _623 = 0.7f;
          _624 = 0.6f;
          _625 = 0.7f;
          _626 = 0.8f;
        }
      } else {
        _621 = 0.7f;
        _622 = 0.6f;
        _623 = 0.6f;
        _624 = 0.8f;
        _625 = 0.7f;
        _626 = 0.6f;
      }
    } else {
      _621 = 0.6f;
      _622 = 0.7f;
      _623 = 0.6f;
      _624 = 0.6f;
      _625 = 0.8f;
      _626 = 0.7f;
    }
    _627 = (_604 >= 0.001f);
    _631 = select(_627, 0.8f, _624);
    _632 = select(_627, 0.6f, _625);
    _633 = select(_627, 0.2f, _626);
    _635 = _exposure0.x;
    _640 = (1.0f - _631) * 0.3086f;
    _642 = (1.0f - _632) * 0.6094f;
    _644 = (1.0f - _633) * 0.082f;
    _646 = select(_627, 2.0f, _621) * _557;
    _647 = select(_627, 2.0f, _622) * _558;
    _648 = select(_627, 2.0f, _623) * _559;
    _652 = _640 * _646;
    _657 = 0.01f / max(0.001f, _635);
    _667 = max((abs(TEXCOORD.x + -0.5f) + -0.075f), 0.0f);
    _668 = max((abs(TEXCOORD.y + -0.5f) + -0.075f), 0.0f);
    _676 = (_609 * 0.75f) * saturate(sqrt((_668 * _668) + (_667 * _667)) * 2.0f);
    _683 = ((mad(_648, _644, mad(_647, _642, ((_640 + _631) * _646))) - _557) * _609) + _557;
    _684 = ((mad(_648, _644, mad(_647, (_642 + _632), _652)) - _558) * _609) + _558;
    _685 = ((mad(_648, (_644 + _633), mad(_647, _642, _652)) - _559) * _609) + _559;
    _696 = ((_676 * ((_657 * _631) - _683)) + _683);
    _697 = ((_676 * ((_657 * _632) - _684)) + _684);
    _698 = ((_676 * ((_657 * _633) - _685)) + _685);
  } else {
    _696 = _557;
    _697 = _558;
    _698 = _559;
  }
  _700 = _highLightForVisionRemoteCatch;
  _702 = _highLightForVision;
  bool __defer_695_713 = false;
  if ((or((_700 > 0.0f), (_702 > 0.0f))) || ((_characterHighlight) > 0.0f) || ((_followLearning) > 0.001f)) {
    __defer_695_713 = true;
  } else {
    _994 = _696;
    _995 = _697;
    _996 = _698;
    _997 = 0;
  }
  if (__defer_695_713) {
    __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_715.x, _715.y);
    // [sem: _3__36__0__0__g_CustomRenderPassValue_load]
    _730 = __3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_715.x))))))) + 0.5f) * _239)), ((int)((((float)((int)((int)((float)((int)((int)(_715.y))))))) + 0.5f) * _240)), 0));
    _732 = _730.x & 255;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _740 = (((float)((uint)((uint)((uint)((uint)(_730.x)) >> 20)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _741 = (((float)((uint)((uint)(((uint)((uint)(_730.x)) >> 8) & 4095)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _743 = 1.0f - abs(_740);
    _744 = abs(_741);
    _745 = _743 - _744;
    if (!(_745 >= 0.0f)) {
      _756 = (select((_740 >= 0.0f), 1.0f, -1.0f) * (1.0f - _744));
      _757 = (select((_741 >= 0.0f), 1.0f, -1.0f) * _743);
    } else {
      _756 = _740;
      _757 = _741;
    }
    _759 = rsqrt(dot(float3(_756, _757, _745), float3(_756, _757, _745)));  // [sem: invLength]
    _760 = _759 * _756;
    _761 = _759 * _757;
    _762 = _759 * _745;
    _764 = rsqrt(dot(float3(_760, _761, _762), float3(_760, _761, _762)));  // [sem: invLength]
    _770 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_239, _240));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _776 = _renderPassTest;
    [branch]
    if (_732 == _776) {
      _780 = _exposure0.x;
      _783 = WaveReadLaneFirst(_32);
      // [sem: bindlessParameters_PostProcessUber_CD_load]
      _790 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_783 < (uint)170000), _783, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._testEffectRatio;
      _791 = WaveReadLaneFirst(_790);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
      _792 = _791 * (1.0f / max(0.001f, _780));
      _994 = (_792 + _696);
      _995 = _697;
      _996 = (_792 + _698);
      _997 = _732;
    } else {
      _797 = _renderPassDetectObjective;
      if ((_732 == _797) || ((!(_732 == _797)) && (_732 == (_renderPassKnowledgeNPC)))) {
        _805 = _bufferSizeAndInvSize.x;
        _806 = _bufferSizeAndInvSize.y;
        _818 = ((((float4)(__3__36__0__0__g_noiseTex.SampleLevel(__0__4__0__0__g_staticPointWrap, float2(frac((TEXCOORD.x * 0.015625f) * _805), frac((TEXCOORD.y * 0.015625f) * _806)), 0.0f))).x) * 0.5f) + 0.5f;
        _994 = ((((_818 * _770.x) - _696) * _770.w) + _696);
        _995 = ((((_818 * _770.y) - _697) * _770.w) + _697);
        _996 = ((((_818 * _770.z) - _698) * _770.w) + _698);
        _997 = _732;
      } else {
        _832 = _renderPassDetectRemoteCatch;
        bool __branch_chain_831;
        if (!(_732 == _832)) {
          __branch_chain_831 = true;
        } else {
          _835 = WaveReadLaneFirst(_32);
          // [sem: bindlessParameters_PostProcessUber_CD_load]
          _842 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_835 < (uint)170000), _835, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._itemRatio;
          _843 = WaveReadLaneFirst(_842);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
          if (!(_843 > 0.001f)) {
            __branch_chain_831 = true;
          } else {
            _847 = _highLightForVision;
            _849 = _highLightForVisionRemoteCatch;
            if (!or((_847 > 0.0f), (_849 > 0.0f))) {
              __branch_chain_831 = true;
            } else {
              __branch_chain_831 = false;
            }
          }
        }
        if (__branch_chain_831) {
          _914 = _renderPassSelfPlayer;
          _915 = (_732 == _914);
          bool __defer_912_927 = false;
          if ((_915) || (or((_732 == (_renderPassTest)), (_732 == (_renderPassEnemy)))) || (_732 == (_renderPassDetectPickedRemoteCatch))) {
            __defer_912_927 = true;
          } else {
            _994 = _696;
            _995 = _697;
            _996 = _698;
            _997 = _732;
          }
          if (__defer_912_927) {
            _929 = _characterHighlight;
            bool __defer_927_935 = false;
            if ((_929 > 0.001f) || ((_highLightForVisionRemoteCatch) > 0.001f)) {
              __defer_927_935 = true;
            } else {
              _994 = _696;
              _995 = _697;
              _996 = _698;
              _997 = _732;
            }
            if (__defer_927_935) {
              _937 = _viewDir.x;
              _938 = _viewDir.y;
              _939 = _viewDir.z;
              _945 = 1.0f - saturate(dot(float3((_764 * _760), (_764 * _761), (_764 * _762)), float3((-0.0f - _937), (-0.0f - _938), (-0.0f - _939))));
              _946 = _945 * _945;
              _947 = _946 * _946;
              if (!_915) {
                _950 = _renderPassTest;
                if (!(_732 == _950)) {
                  _953 = _renderPassEnemy;
                  _954 = (_732 == _953);
                  _959 = select(_954, 1.0f, 0.2f);
                  _960 = select(_954, 0.3f, 0.4f);
                  _961 = select(_954, 0.3f, 1.0f);
                } else {
                  _959 = 1.0f;
                  _960 = 1.0f;
                  _961 = 1.0f;
                }
              } else {
                _959 = 1.0f;
                _960 = 1.0f;
                _961 = 1.0f;
              }
              _966 = _exposure0.x;
              _968 = 1.0f / max(0.001f, _966);
              _994 = ((((_770.x - _696) + ((((_968 + (_696 * 10.0f)) * _959) - _770.x) * _947)) * _770.w) + _696);
              _995 = ((((_770.y - _697) + ((((_968 + (_697 * 10.0f)) * _960) - _770.y) * _947)) * _770.w) + _697);
              _996 = ((((_770.z - _698) + ((((_968 + (_698 * 10.0f)) * _961) - _770.z) * _947)) * _770.w) + _698);
              _997 = _732;
            }
          }
        } else {
          _853 = WaveReadLaneFirst(_32);
          // [sem: bindlessParameters_PostProcessUber_CD_load]
          _860 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_853 < (uint)170000), _853, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._detectColorBase;
          _861 = WaveReadLaneFirst(_860);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
          _864 = (float)((uint)((uint)(((uint)((uint)(_861)) >> 16) & 255)));
          _867 = (float)((uint)((uint)(((uint)((uint)(_861)) >> 8) & 255)));
          _869 = (float)((uint)((uint)(_861 & 255)));
          _901 = _exposure0.x;
          _902 = max(0.001f, _901);
          _994 = ((((select(((_864 * 0.003921569f) < 0.04045f), (_864 * 0.000303527f), exp2(log2((_864 * 0.003717127f) + 0.052132703f) * 2.4f)) * 10.0f) / _902) * _770.w) + _696);
          _995 = ((((select(((_867 * 0.003921569f) < 0.04045f), (_867 * 0.000303527f), exp2(log2((_867 * 0.003717127f) + 0.052132703f) * 2.4f)) * 10.0f) / _902) * _770.w) + _697);
          _996 = ((((select(((_869 * 0.003921569f) < 0.04045f), (_869 * 0.000303527f), exp2(log2((_869 * 0.003717127f) + 0.052132703f) * 2.4f)) * 10.0f) / _902) * _770.w) + _698);
          _997 = _732;
        }
      }
    }
  }
  _999 = _wantedRegionRatio;
  if (!(!(_999 >= 0.001f))) {
    _1003 = _wantedRegionOpacity;
    [branch]
    if (!(!(_1003 >= 0.001f))) {
      _1006 = WaveReadLaneFirst(_32);
      // [sem: bindlessParameters_PostProcessUber_CD_load]
      _1013 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1006 < (uint)170000), _1006, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._wantedRegionColor;
      _1014 = WaveReadLaneFirst(_1013);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
      _1017 = (float)((uint)((uint)(((uint)((uint)(_1014)) >> 16) & 255)));
      _1020 = (float)((uint)((uint)(((uint)((uint)(_1014)) >> 8) & 255)));
      _1022 = (float)((uint)((uint)(_1014 & 255)));
      _1054 = _exposure0.x;
      _1055 = max(0.001f, _1054);
      _1060 = _wantedRegionRatio;
      _1062 = _wantedRegionRadius;
      _1063 = _1062 * _1060;
      _1065 = saturate(_1063) * 4.0f;
      _1071 = (_239 * 2.0f) + -1.0f;
      _1073 = 1.0f - (_240 * 2.0f);
      _1074 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_239, _240))).x));
      _1076 = _invViewProj[0].x;
      _1077 = _invViewProj[2].x;
      _1078 = _invViewProj[3].x;
      _1080 = _invViewProj[0].y;
      _1081 = _invViewProj[2].y;
      _1082 = _invViewProj[3].y;
      _1084 = _invViewProj[0].z;
      _1085 = _invViewProj[2].z;
      _1086 = _invViewProj[3].z;
      _1088 = _invViewProj[0].w;
      _1089 = _invViewProj[2].w;
      _1090 = _invViewProj[3].w;
      _1102 = mad(_1086, _1074, mad(_1082, _1073, (_1078 * _1071))) + _1090;
      _1106 = _wantedRegionPosition.x;
      _1107 = _wantedRegionPosition.z;
      _1108 = ((mad(_1084, _1074, mad(_1080, _1073, (_1076 * _1071))) + _1088) / _1102) - _1106;
      _1109 = ((mad(_1085, _1074, mad(_1081, _1073, (_1077 * _1071))) + _1089) / _1102) - _1107;
      _1113 = sqrt((_1108 * _1108) + (_1109 * _1109));
      _1120 = saturate(floor(_1113 / _1063));  // [sem: expr_sat]
      _1122 = (1.0f - _1120) * saturate(((_1065 - _1063) + _1113) / _1065);
      _1129 = (1.0f - saturate((_1113 - _1063) / _1065)) * _1120;
      _1133 = saturate(((_1129 * _1129) * _1129) + ((_1122 * _1122) * _1122));  // [sem: expr_sat]
      _1136 = saturate((_1133 * 5.0f) + -4.0f);  // [sem: expr_sat]
      _1137 = _1136 * _1136;
      _1140 = ((_1137 * _1137) * 9.0f) + 1.0f;
      _1144 = _wantedRegionOpacity;
      _1146 = _bufferSizeAndInvSize.x;
      _1147 = _bufferSizeAndInvSize.y;
      _1163 = (((((float)((uint)((uint)((uint)((uint)(_1014)) >> 24)))) * 0.003921569f) * _1144) * _1133) * ((float)((bool)((uint)((int)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_1146 * _239) + -0.5f))), ((int)((uint)((_1147 * _240) + -0.5f))), 0)))).x) & 127) + (int)(-51)) > (uint)16)));
      _1174 = ((_1163 * ((_1140 * (select(((_1017 * 0.003921569f) < 0.04045f), (_1017 * 0.000303527f), exp2(log2((_1017 * 0.003717127f) + 0.052132703f) * 2.4f)) / _1055)) - _994)) + _994);
      _1175 = ((_1163 * ((_1140 * (select(((_1020 * 0.003921569f) < 0.04045f), (_1020 * 0.000303527f), exp2(log2((_1020 * 0.003717127f) + 0.052132703f) * 2.4f)) / _1055)) - _995)) + _995);
      _1176 = ((_1163 * ((_1140 * (select(((_1022 * 0.003921569f) < 0.04045f), (_1022 * 0.000303527f), exp2(log2((_1022 * 0.003717127f) + 0.052132703f) * 2.4f)) / _1055)) - _996)) + _996);
    } else {
      _1174 = _994;
      _1175 = _995;
      _1176 = _996;
    }
  } else {
    _1174 = _994;
    _1175 = _995;
    _1176 = _996;
  }
  _1178 = _temperatureWarning;
  _1182 = _electrocutionWarning;
  if (or(or((_1178 <= -0.01f), (_1178 >= 0.01f)), (_1182 > 0.001f))) {
    _1188 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_239, _240));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _1194 = _1178 * 0.01f;
    if (_1178 > 0.0f) {
      _1197 = saturate(saturate(_1194));  // [sem: expr_sat]
      _1198 = TEXCOORD.x + -0.5f;
      _1199 = TEXCOORD.y + -0.6f;
      _1207 = saturate((_1197 + -0.5f) + sqrt((_1199 * _1199) + (_1198 * _1198))) * _1197;
      _1212 = (1.0f - (_1207 * 0.3f)) * _1175;
      _1213 = (1.0f - (_1207 * 0.7f)) * _1176;
      _1239 = ((_1188.x - _1174) * _1188.w);
      _1240 = (lerp(_1212, _1188.y, _1188.w));  // [sem: blended]
      _1241 = (lerp(_1213, _1188.z, _1188.w));  // [sem: blended]
    } else {
      _1228 = (_1188.w * (1.0f - TEXCOORD.y)) * saturate(abs(_1194) * 2.0f);
      _1239 = (_1228 * (_1188.x - (_1174 * 0.3f)));
      _1240 = ((_1228 * (_1188.y - (_1175 * 0.100000024f))) + _1175);  // [sem: blended]
      _1241 = ((_1228 * _1188.z) + _1176);  // [sem: blended]
    }
    _1242 = _1174 + _1239;
    _1243 = _electrocutionWarning;
    if (!(_1243 == 0.0f)) {
      _1247 = _exposure0.x;
      _1248 = max(0.001f, _1247);
      _1252 = TEXCOORD.x + -0.5f;
      _1253 = TEXCOORD.y + -0.6f;
      _1261 = (_1243 * 0.5f) * saturate(sqrt((_1253 * _1253) + (_1252 * _1252)) + -0.3f);
      _1268 = (_1261 * ((0.05f / _1248) - _1242)) + _1242;
      _1269 = (_1261 * ((0.1f / _1248) - _1240)) + _1240;
      _1270 = (_1261 * ((0.5f / _1248) - _1241)) + _1241;
      _1281 = (lerp(_1268, _1188.x, _1188.w));  // [sem: blended]
      _1282 = (lerp(_1269, _1188.y, _1188.w));  // [sem: blended]
      _1283 = (lerp(_1270, _1188.z, _1188.w));  // [sem: blended]
    } else {
      _1281 = _1242;  // [sem: blended]
      _1282 = _1240;  // [sem: blended]
      _1283 = _1241;  // [sem: blended]
    }
  } else {
    _1281 = _1174;  // [sem: blended]
    _1282 = _1175;  // [sem: blended]
    _1283 = _1176;  // [sem: blended]
  }
  _1285 = _suffocationRatio;
  [branch]
  if (!(!(saturate(_1285) >= 0.001f))) {
    _1290 = TEXCOORD.y + -0.5f;
    _1291 = _36 * (TEXCOORD.x + -0.5f);
    _1296 = _36 * 0.5f;
    _1300 = sqrt((_1291 * _1291) + (_1290 * _1290)) / sqrt((_1296 * _1296) + 0.25f);
    _1302 = atan(_1290 / _1291);
    _1305 = (_1291 < 0.0f);
    _1306 = (_1291 == 0.0f);
    _1307 = (_1290 >= 0.0f);
    _1308 = (_1290 < 0.0f);
    _1320 = _time.x;
    _1331 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_255 < (uint)65000), _255, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(select(and(_1307, _1306), 1.0f, select(and(_1308, _1306), -1.0f, (select(and(_1308, _1305), (_1302 + -3.1415927f), select(and(_1307, _1305), (_1302 + 3.1415927f), _1302)) * 0.63661975f))), ((_1320 * 0.0275f) + (((_1300 * 0.15f) + 0.1f) * _1300))));
    _1336 = _suffocationRatio;
    _1340 = (((_1331.y + -0.5f) * 0.2f) + _1300) - (0.8f - (_1336 * 0.1825f));
    _1342 = saturate(_1340 * 3.3333333f);  // [sem: expr_sat]
    _1346 = (_1342 * _1342) * (3.0f - (_1342 * 2.0f));
    _1349 = saturate(_1340 * 3.0303032f);  // [sem: expr_sat]
    _1356 = exp2(log2((_1349 * _1349) * (3.0f - (_1349 * 2.0f))) * 0.8f);
    _1358 = _mainPosition.y;
    _1361 = 1.0f - saturate(_1358 * 0.0028571428f);
    _1362 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1369 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1362 < (uint)170000), _1362, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._suffocationColorDeep;
    _1370 = WaveReadLaneFirst(_1369);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1379 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1386 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1379 < (uint)170000), _1379, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._suffocationColorShallow;
    _1387 = WaveReadLaneFirst(_1386);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1390 = (float)((uint)((uint)(((uint)((uint)(_1387)) >> 16) & 255)));
    _1393 = (float)((uint)((uint)(((uint)((uint)(_1387)) >> 8) & 255)));
    _1395 = (float)((uint)((uint)(_1387 & 255)));
    _1403 = (_1331.y * 0.01f) + -0.005f;
    _1406 = ((((((float)((uint)((uint)(((uint)((uint)(_1370)) >> 16) & 255)))) - _1390) * _1361) + _1390) * 0.003921569f) - _1403;
    _1409 = ((((((float)((uint)((uint)(((uint)((uint)(_1370)) >> 8) & 255)))) - _1393) * _1361) + _1393) * 0.003921569f) - _1403;
    _1412 = ((((((float)((uint)((uint)(_1370 & 255)))) - _1395) * _1361) + _1395) * 0.003921569f) - _1403;
    _1434 = select((_1406 < 0.04045f), (_1406 * 0.07739938f), exp2(log2((_1406 + 0.055f) * 0.94786733f) * 2.4f));
    _1435 = select((_1409 < 0.04045f), (_1409 * 0.07739938f), exp2(log2((_1409 + 0.055f) * 0.94786733f) * 2.4f));
    _1436 = select((_1412 < 0.04045f), (_1412 * 0.07739938f), exp2(log2((_1412 + 0.055f) * 0.94786733f) * 2.4f));
    _1438 = _exposure0.x;
    _1439 = max(0.001f, _1438);
    _1444 = _suffocationRatio;
    _1447 = (_1346 * _1346) * saturate(_1444 * 10.0f);
    _1448 = dot(float3(_1281, _1282, _1283), float3(0.212671f, 0.71516f, 0.072169f));
    _1467 = ((((lerp(_1281, _1448, 0.4f)) * 0.35f) - _1281) * _1444) + _1281;
    _1468 = ((((lerp(_1282, _1448, 0.4f)) * 0.35f) - _1282) * _1444) + _1282;
    _1469 = ((((lerp(_1283, _1448, 0.4f)) * 0.35f) - _1283) * _1444) + _1283;
    _1476 = (((_1434 / _1439) - _1467) * _1447) + _1467;
    _1477 = (((_1435 / _1439) - _1468) * _1447) + _1468;
    _1478 = (((_1436 / _1439) - _1469) * _1447) + _1469;
    _1492 = ((((_1476 * _1434) - _1476) * _1356) + _1476);
    _1493 = ((((_1477 * _1435) - _1477) * _1356) + _1477);
    _1494 = ((((_1478 * _1436) - _1478) * _1356) + _1478);
  } else {
    _1492 = _1281;
    _1493 = _1282;
    _1494 = _1283;
  }
  _1496 = _hpPercentage;
  [branch]
  if (!(!(_1496 <= 20.0f))) {
    _1500 = 1.0f - (_1496 * 0.01f);
    if (and((!(_1496 <= 0.0f)), (_1500 >= 0.001f))) {
      _1514 = _time.x;
      _1515 = _1514 * 0.3f;
      _1526 = (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_255 < (uint)65000), _255, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1515 + (TEXCOORD.x * 12.0f)), (_1515 + (TEXCOORD.y * 6.0f)))))).w) * 0.1f;
      _1529 = WaveReadLaneFirst(_32);
      // [sem: bindlessParameters_PostProcessUber_CD_load]
      _1536 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1529 < (uint)170000), _1529, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderEdgeNoiseTexture;
      _1537 = WaveReadLaneFirst(_1536);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
      _1551 = (_1496 * 0.002f) + 0.36f;
      _1554 = max((abs(TEXCOORD.x + -0.5f) - _1551), 0.0f);
      _1555 = max((abs(TEXCOORD.y + -0.5f) - _1551), 0.0f);
      _1563 = _time.x;
      _1567 = sin(frac(_1563 * (2.0f - (_1496 * 0.05f))) * 3.1415927f);
      _1579 = 1.0f - _240;
      _1582 = saturate((_1579 * _1579) * 2.0f);  // [sem: expr_sat]
      _1583 = saturate(_1567);  // [sem: _1567_sat]
      _1589 = _isPhotosensitiveMode_isAllolwBlood;
      _1591 = ((_1589 & 1) != 0);
      _1593 = (_1583 * 0.011267403f) + 0.02238649f;
      _1600 = _exposure0.x;
      _1602 = 1.0f / max(0.001f, _1600);
      _1604 = select(_1591, 0.00699541f, 0.043172102f) * _1602;
      _1608 = (min(max(_1500, 0.0f), 1.0f) * saturate((saturate(((_1567 * 0.19999999f) + 0.8f) * saturate(sqrt((_1555 * _1555) + (_1554 * _1554)) * 3.846154f)) * 2.0f) - ((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1537 < (uint)65000), _1537, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((TEXCOORD.x * 2.0f) + 0.3f) + _1526), (_1526 + TEXCOORD.y))))).x) * 1.44f))) * _1582;
      _1609 = _1582 * (0.13f - (_1496 * 0.006f));
      _1616 = (((select(_1591, 0.21586052f, 0.043172102f) * _1602) - _1492) * _1609) + _1492;
      _1617 = ((_1604 - _1493) * _1609) + _1493;
      _1618 = ((_1604 - _1494) * _1609) + _1494;
      _1629 = ((((select(_1591, ((_1583 * 0.056337014f) + 0.11193244f), _1593) * _1602) - _1616) * _1608) + _1616);
      _1630 = ((((select(_1591, ((_1583 * 0.0053743417f) + 0.002124689f), _1593) * _1602) - _1617) * _1608) + _1617);
      _1631 = ((((select(_1591, 0.002124689f, _1593) * _1602) - _1618) * _1608) + _1618);
    } else {
      _1629 = _1492;
      _1630 = _1493;
      _1631 = _1494;
    }
  } else {
    _1629 = _1492;
    _1630 = _1493;
    _1631 = _1494;
  }
  _1632 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1639 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1632 < (uint)170000), _1632, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._channelBrightness.x;
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1640 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1632 < (uint)170000), _1632, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._channelBrightness.y;
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1641 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1632 < (uint)170000), _1632, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._channelBrightness.z;
  _1642 = WaveReadLaneFirst(_1639);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _1643 = WaveReadLaneFirst(_1640);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _1644 = WaveReadLaneFirst(_1641);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _1645 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1652 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1645 < (uint)170000), _1645, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._saturation.x;
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1653 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1645 < (uint)170000), _1645, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._saturation.y;
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1654 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1645 < (uint)170000), _1645, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._saturation.z;
  _1655 = WaveReadLaneFirst(_1652);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _1656 = WaveReadLaneFirst(_1653);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _1657 = WaveReadLaneFirst(_1654);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _1658 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1665 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1658 < (uint)170000), _1658, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._contrast;
  _1666 = WaveReadLaneFirst(_1665);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _1668 = _isPhotosensitiveMode_isAllolwBlood;
  _1671 = (_138 > 0.001f);
  if (and(_1671, ((_1668 & 1) == 0))) {
    _1678 = and((_1642 > (_1643 + 0.05f)), (_1642 > (_1644 + 0.05f)));
    _1679 = _1642 * 0.4f;
    _1687 = and((_1655 > (_1656 + 0.05f)), (_1655 > (_1657 + 0.05f)));
    _1688 = _1655 * 0.4f;
    _1693 = select(_1678, _1679, _1642);
    _1694 = select(_1678, _1679, _1643);
    _1695 = select(_1678, _1679, _1644);
    _1696 = select(_1687, _1688, _1655);
    _1697 = select(_1687, _1688, _1656);
    _1698 = select(_1687, _1688, _1657);
  } else {
    _1693 = _1642;
    _1694 = _1643;
    _1695 = _1644;
    _1696 = _1655;
    _1697 = _1656;
    _1698 = _1657;
  }
  _1699 = _1693 * _1629;
  _1700 = _1694 * _1630;
  _1701 = _1695 * _1631;
  _1705 = (1.0f - _1696) * 0.3086f;
  _1707 = (1.0f - _1697) * 0.6094f;
  _1709 = (1.0f - _1698) * 0.082f;
  _1714 = _1705 * _1699;
  _1719 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1726 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1719 < (uint)170000), _1719, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._contrast;
  _1727 = WaveReadLaneFirst(_1726);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _1731 = max(_1666, 0.0f);
  _1738 = max(0.0f, ((_1731 * (mad(_1701, _1709, mad(_1700, _1707, ((_1705 + _1696) * _1699))) + -0.5f)) + 0.5f));
  _1739 = max(0.0f, ((_1731 * (mad(_1701, _1709, mad(_1700, (_1707 + _1697), _1714)) + -0.5f)) + 0.5f));
  _1740 = max(0.0f, ((_1731 * (mad(_1701, (_1709 + _1698), mad(_1700, _1707, _1714)) + -0.5f)) + 0.5f));
  _1741 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1748 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1741 < (uint)170000), _1741, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._invertColor;
  _1749 = WaveReadLaneFirst(_1748);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _1751 = _exposure2.x;
  _1752 = _1751 * 4.0f;
  _1762 = ((_1752 - (_1738 * 2.0f)) * _1749) + _1738;
  _1763 = ((_1752 - (_1739 * 2.0f)) * _1749) + _1739;
  _1764 = ((_1752 - (_1740 * 2.0f)) * _1749) + _1740;
  _1765 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1772 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1765 < (uint)170000), _1765, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderRatio;
  _1773 = WaveReadLaneFirst(_1772);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  [branch]
  if (!(!(_1773 >= 0.001f))) {
    _1776 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1783 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1776 < (uint)170000), _1776, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderEdgeNoiseTile.x;
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1784 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1776 < (uint)170000), _1776, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderEdgeNoiseTile.y;
    _1785 = WaveReadLaneFirst(_1783);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1786 = WaveReadLaneFirst(_1784);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1789 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1796 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1789 < (uint)170000), _1789, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderEdgeNoiseOffset.x;
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1797 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1789 < (uint)170000), _1789, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderEdgeNoiseOffset.y;
    _1798 = WaveReadLaneFirst(_1796);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1799 = WaveReadLaneFirst(_1797);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1802 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1809 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1802 < (uint)170000), _1802, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderEdgeNoiseTexture;
    _1810 = WaveReadLaneFirst(_1809);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1819 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1826 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1819 < (uint)170000), _1819, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderSmoothness;
    _1827 = WaveReadLaneFirst(_1826);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1828 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1835 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1828 < (uint)170000), _1828, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderWidth;
    _1836 = WaveReadLaneFirst(_1835);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1842 = (1.0f - _1836) * 0.5f;
    _1845 = max((abs(TEXCOORD.x + -0.5f) - _1842), 0.0f);
    _1846 = max((abs(TEXCOORD.y + -0.5f) - _1842), 0.0f);
    _1855 = 1.0f - ((1.0f - saturate(sqrt((_1846 * _1846) + (_1845 * _1845)) / _1827)) * 2.0f);
    _1856 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1863 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1856 < (uint)170000), _1856, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderFlickerSpeed;
    _1864 = WaveReadLaneFirst(_1863);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    if (_1864 > 0.001f) {
      _1867 = WaveReadLaneFirst(_32);
      // [sem: bindlessParameters_PostProcessUber_CD_load]
      _1874 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1867 < (uint)170000), _1867, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderFlickerOpacityMinMax.x;
      // [sem: bindlessParameters_PostProcessUber_CD_load]
      _1875 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1867 < (uint)170000), _1867, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderFlickerOpacityMinMax.y;
      _1876 = WaveReadLaneFirst(_1874);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
      _1877 = WaveReadLaneFirst(_1875);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
      _1879 = _time.x;
      _1885 = WaveReadLaneFirst(_32);
      // [sem: bindlessParameters_PostProcessUber_CD_load]
      _1892 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1885 < (uint)170000), _1885, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderFlickerIntensity;
      _1893 = WaveReadLaneFirst(_1892);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
      _1897 = ((min(max(sin((_1864 * 3.1415927f) * _1879), _1876), _1877) * _1855) * _1893);
    } else {
      _1897 = _1855;
    }
    _1899 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1906 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1899 < (uint)170000), _1899, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderEdgeNoiseRatio;
    _1907 = WaveReadLaneFirst(_1906);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1913 = min(max(_1773, 0.0f), 1.0f) * saturate(saturate(_1897) - (_1907 * (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1810 < (uint)65000), _1810, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1798 + (_1785 * TEXCOORD.x)), (_1799 + (_1786 * TEXCOORD.y)))))).x)));
    _1914 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1921 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1914 < (uint)170000), _1914, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderColor;
    _1922 = WaveReadLaneFirst(_1921);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1925 = (float)((uint)((uint)(((uint)((uint)(_1922)) >> 16) & 255)));
    _1928 = (float)((uint)((uint)(((uint)((uint)(_1922)) >> 8) & 255)));
    _1930 = (float)((uint)((uint)(_1922 & 255)));
    _1955 = select(((_1925 * 0.003921569f) < 0.04045f), (_1925 * 0.000303527f), exp2(log2((_1925 * 0.003717127f) + 0.052132703f) * 2.4f));
    _1959 = _isPhotosensitiveMode_isAllolwBlood;
    _1962 = and(_1671, ((_1959 & 1) == 0));
    _1963 = _1955 * 0.4f;
    _1968 = _exposure0.x;
    _1970 = 1.0f / max(0.001f, _1968);
    _1984 = ((((select(_1962, _1963, _1955) * _1970) - _1762) * _1913) + _1762);
    _1985 = ((((select(_1962, _1963, select(((_1928 * 0.003921569f) < 0.04045f), (_1928 * 0.000303527f), exp2(log2((_1928 * 0.003717127f) + 0.052132703f) * 2.4f))) * _1970) - _1763) * _1913) + _1763);
    _1986 = ((((select(_1962, _1963, select(((_1930 * 0.003921569f) < 0.04045f), (_1930 * 0.000303527f), exp2(log2((_1930 * 0.003717127f) + 0.052132703f) * 2.4f))) * _1970) - _1764) * _1913) + _1764);
  } else {
    _1984 = _1762;
    _1985 = _1763;
    _1986 = _1764;
  }
  [branch]
  if (!(!(_59 >= 0.001f))) {
    _1989 = TEXCOORD.x + -0.5f;
    _1990 = TEXCOORD.y + -0.5f;
    _1995 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2002 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1995 < (uint)170000), _1995, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteRadius2;
    _2003 = WaveReadLaneFirst(_2002);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2009 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2016 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2009 < (uint)170000), _2009, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignettePower2;
    _2017 = WaveReadLaneFirst(_2016);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    // [sem: expr_sat]
    _2022 = saturate(exp2(log2(abs(0.5f - TEXCOORD.x)) * _2017) * (sqrt((_1990 * _1990) + (_1989 * _1989)) / max(0.001f, (1.0f - _2003))));
    _2027 = saturate(_59 * 10.0f) * saturate(_2022 * 2.0f);  // [sem: expr_sat]
    _2034 = (_2027 * (_504 - _1984)) + _1984;
    _2035 = (_2027 * (_505 - _1985)) + _1985;
    _2036 = (_2027 * (_506 - _1986)) + _1986;
    _2037 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2044 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2037 < (uint)170000), _2037, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteColor2;
    _2045 = WaveReadLaneFirst(_2044);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2048 = (float)((uint)((uint)(((uint)((uint)(_2045)) >> 16) & 255)));
    _2051 = (float)((uint)((uint)(((uint)((uint)(_2045)) >> 8) & 255)));
    _2053 = (float)((uint)((uint)(_2045 & 255)));
    _2078 = select(((_2048 * 0.003921569f) < 0.04045f), (_2048 * 0.000303527f), exp2(log2((_2048 * 0.003717127f) + 0.052132703f) * 2.4f));
    _2082 = _isPhotosensitiveMode_isAllolwBlood;
    _2085 = and(_1671, ((_2082 & 1) == 0));
    _2086 = _2078 * 0.2f;
    _2092 = _exposure0.x;
    _2093 = max(0.001f, _2092);
    _2100 = saturate(_2022) * _59;
    _2108 = ((((select(_2085, _2086, _2078) / _2093) - _2034) * _2100) + _2034);
    _2109 = ((((select(_2085, _2086, select(((_2051 * 0.003921569f) < 0.04045f), (_2051 * 0.000303527f), exp2(log2((_2051 * 0.003717127f) + 0.052132703f) * 2.4f))) / _2093) - _2035) * _2100) + _2035);
    _2110 = ((((select(_2085, _2086, select(((_2053 * 0.003921569f) < 0.04045f), (_2053 * 0.000303527f), exp2(log2((_2053 * 0.003717127f) + 0.052132703f) * 2.4f))) / _2093) - _2036) * _2100) + _2036);
  } else {
    _2108 = _1984;
    _2109 = _1985;
    _2110 = _1986;
  }
  [branch]
  if (!(!(_50 >= 0.001f))) {
    _2113 = TEXCOORD.x + -0.5f;
    _2114 = TEXCOORD.y + -0.5f;
    _2119 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2126 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2119 < (uint)170000), _2119, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteRadius1;
    _2127 = WaveReadLaneFirst(_2126);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2132 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2139 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2132 < (uint)170000), _2132, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignettePower1;
    _2140 = WaveReadLaneFirst(_2139);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    // [sem: expr_sat]
    _2145 = saturate(exp2(log2(1.0f - TEXCOORD.y) * _2140) * (sqrt((_2114 * _2114) + (_2113 * _2113)) / max(0.001f, (1.0f - _2127))));
    _2148 = saturate(_50 * 10.0f) * _2145;
    _2155 = (_2148 * (_504 - _2108)) + _2108;
    _2156 = (_2148 * (_505 - _2109)) + _2109;
    _2157 = (_2148 * (_506 - _2110)) + _2110;
    _2158 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2165 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2158 < (uint)170000), _2158, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteColor1;
    _2166 = WaveReadLaneFirst(_2165);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2169 = (float)((uint)((uint)(((uint)((uint)(_2166)) >> 16) & 255)));
    _2172 = (float)((uint)((uint)(((uint)((uint)(_2166)) >> 8) & 255)));
    _2174 = (float)((uint)((uint)(_2166 & 255)));
    _2199 = select(((_2169 * 0.003921569f) < 0.04045f), (_2169 * 0.000303527f), exp2(log2((_2169 * 0.003717127f) + 0.052132703f) * 2.4f));
    _2203 = _isPhotosensitiveMode_isAllolwBlood;
    _2206 = and(_1671, ((_2203 & 1) == 0));
    _2207 = _2199 * 0.2f;
    _2213 = _exposure0.x;
    _2214 = max(0.001f, _2213);
    _2221 = saturate(_2145) * _50;
    _2229 = ((((select(_2206, _2207, _2199) / _2214) - _2155) * _2221) + _2155);
    _2230 = ((((select(_2206, _2207, select(((_2172 * 0.003921569f) < 0.04045f), (_2172 * 0.000303527f), exp2(log2((_2172 * 0.003717127f) + 0.052132703f) * 2.4f))) / _2214) - _2156) * _2221) + _2156);
    _2231 = ((((select(_2206, _2207, select(((_2174 * 0.003921569f) < 0.04045f), (_2174 * 0.000303527f), exp2(log2((_2174 * 0.003717127f) + 0.052132703f) * 2.4f))) / _2214) - _2157) * _2221) + _2157);
  } else {
    _2229 = _2108;
    _2230 = _2109;
    _2231 = _2110;
  }
  [branch]
  if (!(!(_68 >= 0.001f))) {
    _2234 = TEXCOORD.x + -0.5f;
    _2235 = TEXCOORD.y + -0.5f;
    _2240 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2247 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2240 < (uint)170000), _2240, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteRadius3;
    _2248 = WaveReadLaneFirst(_2247);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2252 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2259 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2252 < (uint)170000), _2252, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignettePower3;
    _2260 = WaveReadLaneFirst(_2259);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    // [sem: expr_sat]
    _2265 = saturate((pow(TEXCOORD.y, _2260)) * (sqrt((_2235 * _2235) + (_2234 * _2234)) / max(0.001f, (1.0f - _2248))));
    _2268 = saturate(_68 * 10.0f) * _2265;
    _2275 = (_2268 * (_504 - _2229)) + _2229;
    _2276 = (_2268 * (_505 - _2230)) + _2230;
    _2277 = (_2268 * (_506 - _2231)) + _2231;
    _2278 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2285 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2278 < (uint)170000), _2278, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteColor3;
    _2286 = WaveReadLaneFirst(_2285);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2289 = (float)((uint)((uint)(((uint)((uint)(_2286)) >> 16) & 255)));
    _2292 = (float)((uint)((uint)(((uint)((uint)(_2286)) >> 8) & 255)));
    _2294 = (float)((uint)((uint)(_2286 & 255)));
    _2319 = select(((_2289 * 0.003921569f) < 0.04045f), (_2289 * 0.000303527f), exp2(log2((_2289 * 0.003717127f) + 0.052132703f) * 2.4f));
    _2323 = _isPhotosensitiveMode_isAllolwBlood;
    _2326 = and(_1671, ((_2323 & 1) == 0));
    _2327 = _2319 * 0.2f;
    _2333 = _exposure0.x;
    _2334 = max(0.001f, _2333);
    _2341 = saturate(_2265) * _68;
    _2349 = ((((select(_2326, _2327, _2319) / _2334) - _2275) * _2341) + _2275);
    _2350 = ((((select(_2326, _2327, select(((_2292 * 0.003921569f) < 0.04045f), (_2292 * 0.000303527f), exp2(log2((_2292 * 0.003717127f) + 0.052132703f) * 2.4f))) / _2334) - _2276) * _2341) + _2276);
    _2351 = ((((select(_2326, _2327, select(((_2294 * 0.003921569f) < 0.04045f), (_2294 * 0.000303527f), exp2(log2((_2294 * 0.003717127f) + 0.052132703f) * 2.4f))) / _2334) - _2277) * _2341) + _2277);
  } else {
    _2349 = _2229;
    _2350 = _2230;
    _2351 = _2231;
  }
  _2353 = _hideStateRatio;
  [branch]
  if (!(!(_2353 >= 0.001f))) {
    _2356 = _2353 * 0.5f;
    _2357 = TEXCOORD.x + -0.5f;
    _2358 = TEXCOORD.y + -0.5f;
    _2366 = saturate(((_2356 + -0.5f) + sqrt((_2358 * _2358) + (_2357 * _2357))) * 2.0f);  // [sem: expr_sat]
    _2374 = saturate(((saturate(abs(0.5f - TEXCOORD.y) * 2.0f) - _2366) * 0.5f) + _2366);  // [sem: expr_sat]
    _2382 = (((_2374 * _2374) * 0.9f) * saturate(_2353 * 4.0f)) * (3.0f - (_2374 * 2.0f));
    _2385 = dot(float3(_2349, _2350, _2351), float3(0.2126f, 0.7152f, 0.0722f)) * (1.0f - _2356);
    _2388 = (pow(_2382, 0.5f));
    _2395 = ((_2385 - _2349) * _2388) + _2349;
    _2396 = ((_2385 - _2350) * _2388) + _2350;
    _2397 = ((_2385 - _2351) * _2388) + _2351;
    _2399 = _exposure0.x;
    _2401 = 0.001f / max(0.001f, _2399);
    _2412 = (lerp(_2395, _2401, _2382));  // [sem: blended]
    _2413 = (lerp(_2396, _2401, _2382));  // [sem: blended]
    _2414 = (lerp(_2397, _2401, _2382));  // [sem: blended]
  } else {
    _2412 = _2349;  // [sem: blended]
    _2413 = _2350;  // [sem: blended]
    _2414 = _2351;  // [sem: blended]
  }
  _2416 = _followLearning;
  if (_2416 > 0.001f) {
    _2419 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2426 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2419 < (uint)170000), _2419, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._followLearningColor;
    _2427 = WaveReadLaneFirst(_2426);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2430 = (float)((uint)((uint)(((uint)((uint)(_2427)) >> 16) & 255)));
    _2433 = (float)((uint)((uint)(((uint)((uint)(_2427)) >> 8) & 255)));
    _2435 = (float)((uint)((uint)(_2427 & 255)));
    _2464 = _exposure0.x;
    _2465 = max(0.001f, _2464);
    _2466 = select(((_2430 * 0.003921569f) < 0.04045f), (_2430 * 0.000303527f), exp2(log2((_2430 * 0.003717127f) + 0.052132703f) * 2.4f)) / _2465;
    _2467 = select(((_2433 * 0.003921569f) < 0.04045f), (_2433 * 0.000303527f), exp2(log2((_2433 * 0.003717127f) + 0.052132703f) * 2.4f)) / _2465;
    _2468 = select(((_2435 * 0.003921569f) < 0.04045f), (_2435 * 0.000303527f), exp2(log2((_2435 * 0.003717127f) + 0.052132703f) * 2.4f)) / _2465;
    _2469 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2476 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2469 < (uint)170000), _2469, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._followLearningNoiseTex;
    _2477 = WaveReadLaneFirst(_2476);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2479 = _time.x;
    _2488 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_255 < (uint)65000), _255, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_239, ((_2479 * 0.2f) + _240)));
    _2495 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_239, _240));  // [sem: _3__36__0__0__g_depth_sample]
    _2498 = (_239 * 2.0f) + -1.0f;
    _2500 = 1.0f - (_240 * 2.0f);
    _2501 = max(1e-07f, _2495.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
    _2503 = _invViewProj[0].x;
    _2504 = _invViewProj[1].x;
    _2505 = _invViewProj[2].x;
    _2506 = _invViewProj[3].x;
    _2508 = _invViewProj[0].y;
    _2509 = _invViewProj[1].y;
    _2510 = _invViewProj[2].y;
    _2511 = _invViewProj[3].y;
    _2513 = _invViewProj[0].z;
    _2514 = _invViewProj[1].z;
    _2515 = _invViewProj[2].z;
    _2516 = _invViewProj[3].z;
    _2518 = _invViewProj[0].w;
    _2519 = _invViewProj[1].w;
    _2520 = _invViewProj[2].w;
    _2521 = _invViewProj[3].w;
    _2537 = mad(_2516, _2501, mad(_2511, _2500, (_2506 * _2498))) + _2521;
    _2542 = _bufferSizeAndInvSize.x;
    _2543 = _bufferSizeAndInvSize.y;
    _2548 = (uint)((_2542 * _239) + -0.5f);
    _2549 = (uint)((_2543 * _240) + -0.5f);
    _2551 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_2548, _2549, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
    _2554 = __3__36__0__0__g_gbufferNormal.Load(int3(_2548, _2549, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
    _2572 = (saturate(_2554.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
    _2573 = (saturate(_2554.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
    _2574 = (saturate(_2554.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
    _2576 = rsqrt(dot(float3(_2572, _2573, _2574), float3(_2572, _2573, _2574)));  // [sem: invLength]
    _2577 = _2576 * _2572;
    _2578 = _2576 * _2573;
    _2579 = _2574 * _2576;
    _2582 = (((float)((uint)((uint)(((uint)((uint)(_2551.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
    _2583 = (((float)((uint)((uint)(_2551.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
    _2586 = (_2582 + _2583) * 0.5f;
    _2587 = (_2582 - _2583) * 0.5f;
    _2591 = (1.0f - abs(_2586)) - abs(_2587);
    _2593 = rsqrt(dot(float3(_2586, _2587, _2591), float3(_2586, _2587, _2591)));  // [sem: invLength]
    _2594 = _2593 * _2586;
    _2595 = _2593 * _2587;
    _2596 = _2593 * _2591;
    _2598 = select((_2579 >= 0.0f), 1.0f, -1.0f);
    _2601 = -0.0f - (1.0f / (_2598 + _2579));
    _2602 = _2578 * _2601;
    _2603 = _2602 * _2577;
    _2604 = _2598 * _2577;
    _2613 = mad(_2596, _2577, mad(_2595, _2603, ((((_2604 * _2577) * _2601) + 1.0f) * _2594)));
    _2617 = mad(_2596, _2578, mad(_2595, (_2598 + (_2602 * _2578)), ((_2594 * _2598) * _2603)));
    _2621 = mad(_2596, _2579, mad(_2595, (-0.0f - _2578), (-0.0f - (_2604 * _2594))));
    _2623 = rsqrt(dot(float3(_2613, _2617, _2621), float3(_2613, _2617, _2621)));  // [sem: invLength]
    _2625 = _2623 * _2617;
    _2626 = _2623 * _2621;
    _2628 = _time.x;
    _2629 = _2628 * 0.5f;
    _2632 = (((mad(_2515, _2501, mad(_2510, _2500, (_2505 * _2498))) + _2520) / _2537) - _2629) * 0.2f;
    _2633 = (((mad(_2514, _2501, mad(_2509, _2500, (_2504 * _2498))) + _2519) / _2537) - _2629) * 0.2f;
    _2640 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2477 < (uint)65000), _2477, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_2632, _2633));
    _2643 = (((mad(_2513, _2501, mad(_2508, _2500, (_2503 * _2498))) + _2518) / _2537) - _2629) * 0.2f;
    _2652 = (abs(_2625) * ((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2477 < (uint)65000), _2477, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_2643, _2632)))).w) - _2640.w)) + _2640.w;
    _2655 = (((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2477 < (uint)65000), _2477, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_2643, _2633)))).w) - _2652) * abs(_2626)) + _2652;
    _2656 = _2488.z + -0.5f;
    _2661 = _239 + -0.5f;
    _2663 = _240 + -0.5f;
    _2668 = 0.375f - (_2656 * 0.25f);
    _2671 = max((abs(((_2488.x + -0.5f) * 0.1f) + _2661) - _2668), 0.0f);
    _2672 = max((abs(((_2488.y + -0.5f) * 0.1f) + _2663) - _2668), 0.0f);
    _2677 = saturate(sqrt((_2672 * _2672) + (_2671 * _2671)));  // [sem: expr_sat]
    _2679 = _followLearning;
    _2681 = saturate(_2679 * 2.0f);  // [sem: expr_sat]
    _2687 = saturate(((((_2495.x * 100.0f) * _2681) - _2655) * 2.0f) + -0.5f);  // [sem: expr_sat]
    _2697 = sqrt((_2663 * _2663) + (_2661 * _2661));
    _2700 = ((saturate((_2681 * 2.0f) + -1.0f) * (1.0f - _2687)) + _2687) * saturate(_2697 + 0.5f);
    _2702 = atan(_2663 / _2661);
    _2705 = (_2661 < 0.0f);
    _2706 = (_2661 == 0.0f);
    _2707 = (_2663 >= 0.0f);
    _2708 = (_2663 < 0.0f);
    _2716 = _time.x;
    _2720 = _2655 * 0.5f;
    _2733 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2477 < (uint)65000), _2477, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((((_2656 * -0.5f) - _2720) - (_2716 * 0.2f)) + select(and(_2706, _2707), 7.5f, select(and(_2706, _2708), -7.5f, (select(and(_2705, _2708), (_2702 + -3.1415927f), select(and(_2705, _2707), (_2702 + 3.1415927f), _2702)) * 4.774648f)))), (((((_2488.w + -0.5f) * -0.5f) - _2720) + (_2697 * 2.0f)) - (_2716 * 1.5f))));
    _2736 = _customRenderPassSizeInvSize.x;
    _2737 = _customRenderPassSizeInvSize.y;
    _2750 = _nearFarProj.x;
    _2761 = _renderPassSelfPlayer;
    if (!(_997 == _2761)) {
      _2765 = _renderPassTest;
      _2768 = (_997 == _2765);
    } else {
      _2768 = true;
    }
    _2769 = !((1.0f - saturate(ceil(((_2750 / max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_239, _240))).x))) + 0.5f) - (_2750 / max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_2736 * _239)), ((int)(_2737 * _240)), 0)))).x)))))) == 0.0f);
    _2771 = or(_2769, (!_2768));
    _2773 = _renderPassTargetFocus;
    bool __defer_2767_2780 = false;
    if (_997 == _2773) {
      if (_2769) {
        __defer_2767_2780 = true;
      } else {
        _2785 = false;
      }
    } else {
      _2776 = _renderPassLearning;
      if (or(_2769, (_997 != _2776))) {
        __defer_2767_2780 = true;
      } else {
        _2785 = false;
      }
    }
    if (__defer_2767_2780) {
      _2782 = _renderPassAimHighlight;
      _2785 = (_997 != _2782);
    }
    _2787 = saturate(_2679 * 4.0f);  // [sem: expr_sat]
    _2794 = (_2787 * (_243.x - _2412)) + _2412;
    _2795 = (_2787 * (_243.y - _2413)) + _2413;
    _2796 = (_2787 * (_243.z - _2414)) + _2414;
    _2797 = and(_2771, _2785);
    if (_2797) {
      _2804 = ((_2679 * 0.25f) * _2733.w) * saturate(_2697 - (_2787 * 0.2f));
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _2808 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_2804 + _239), (_2804 + _240)));
      _2822 = 1.0f - (_2679 * 0.75f);
      _2832 = ((lerp(_2794, _2808.x, _2787)) * _2822);
      _2833 = ((lerp(_2795, _2808.y, _2787)) * _2822);
      _2834 = ((lerp(_2796, _2808.z, _2787)) * _2822);
      _2835 = _2700;
    } else {
      if (_2771) {
        _2832 = _2794;
        _2833 = _2795;
        _2834 = _2796;
        _2835 = select(_2785, _2700, 0.0f);
      } else {
        _2832 = _2794;
        _2833 = _2795;
        _2834 = _2796;
        _2835 = (_2700 * 0.4f);
      }
    }
    _2836 = dot(float3(_2832, _2833, _2834), float3(0.2126f, 0.7152f, 0.0722f));
    _2843 = ((_2836 - _2832) * _2835) + _2832;
    _2844 = ((_2836 - _2833) * _2835) + _2833;
    _2845 = ((_2836 - _2834) * _2835) + _2834;
    _2847 = _2655 * (_2488.z * 0.3f);
    _2853 = saturate(_2835 * 5.0f) * 0.9f;
    _2860 = (((_2847 * _2466) - _2843) * _2853) + _2843;
    _2861 = (((_2847 * _2467) - _2844) * _2853) + _2844;
    _2862 = (((_2847 * _2468) - _2845) * _2853) + _2845;
    _2863 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2870 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2863 < (uint)170000), _2863, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._followLearningSaturationTone;
    _2871 = WaveReadLaneFirst(_2870);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2874 = (float)((uint)((uint)(((uint)((uint)(_2871)) >> 16) & 255)));
    _2877 = (float)((uint)((uint)(((uint)((uint)(_2871)) >> 8) & 255)));
    _2879 = (float)((uint)((uint)(_2871 & 255)));
    _2904 = select(((_2874 * 0.003921569f) < 0.04045f), (_2874 * 0.000303527f), exp2(log2((_2874 * 0.003717127f) + 0.052132703f) * 2.4f));
    _2905 = select(((_2877 * 0.003921569f) < 0.04045f), (_2877 * 0.000303527f), exp2(log2((_2877 * 0.003717127f) + 0.052132703f) * 2.4f));
    _2906 = select(((_2879 * 0.003921569f) < 0.04045f), (_2879 * 0.000303527f), exp2(log2((_2879 * 0.003717127f) + 0.052132703f) * 2.4f));
    _2910 = (1.0f - _2904) * 0.3086f;
    _2912 = (1.0f - _2905) * 0.6094f;
    _2914 = (1.0f - _2906) * 0.082f;
    _2919 = _2910 * _2860;
    _2925 = _followLearning;
    _2932 = (_2925 * (mad(_2862, _2914, mad(_2861, _2912, ((_2910 + _2904) * _2860))) - _2860)) + _2860;
    _2933 = (_2925 * (mad(_2862, _2914, mad(_2861, (_2912 + _2905), _2919)) - _2861)) + _2861;
    _2934 = (_2925 * (mad(_2862, (_2914 + _2906), mad(_2861, _2912, _2919)) - _2862)) + _2862;
    if (!_2797) {
      _2937 = _viewDir.x;
      _2938 = _viewDir.y;
      _2939 = _viewDir.z;
      // [sem: expr_sat]
      _2948 = saturate(1.0f - dot(float3((_2720 + (_2623 * _2613)), (_2720 + _2625), (_2720 + _2626)), float3((-0.0f - _2937), (-0.0f - _2938), (-0.0f - _2939))));
      _2953 = select(_2771, ((_2948 * _2948) * 6.0f), (_2948 * 0.25f)) * _2948;
      _2957 = (_2925 * _2925) * saturate(_2655 * 10.0f);
      _2968 = (((_2957 * _2466) * _2953) + _2932);
      _2969 = (((_2957 * _2467) * _2953) + _2933);
      _2970 = (((_2957 * _2468) * _2953) + _2934);
    } else {
      _2968 = _2932;
      _2969 = _2933;
      _2970 = _2934;
    }
    _2971 = _2925 * _2677;
    _2973 = _exposure0.x;
    _2975 = 0.001f / max(0.001f, _2973);
    _2982 = ((_2975 - _2968) * _2971) + _2968;
    _2983 = ((_2975 - _2969) * _2971) + _2969;
    _2984 = ((_2975 - _2970) * _2971) + _2970;
    _2989 = saturate(((_2733.w * _2733.w) * 20.0f) * _2925) * _2677;
    _3000 = (lerp(_2982, _2466, _2989));  // [sem: blended]
    _3001 = (lerp(_2983, _2467, _2989));  // [sem: blended]
    _3002 = (lerp(_2984, _2468, _2989));  // [sem: blended]
  } else {
    _3000 = _2412;  // [sem: blended]
    _3001 = _2413;  // [sem: blended]
    _3002 = _2414;  // [sem: blended]
  }
  _3004 = _enemyAlert1.x;
  _3005 = _enemyAlert1.y;
  _3006 = _enemyAlert1.z;
  _3007 = _enemyAlert1.w;
  [branch]
  if ((dot(float4(_3004, _3005, _3006, _3007), float4(1.0f, 1.0f, 1.0f, 1.0f)) > 0.0f) || (dot(float4((_enemyAlert2.x), (_enemyAlert2.y), (_enemyAlert2.z), (_enemyAlert2.w)), float4(1.0f, 1.0f, 1.0f, 1.0f)) > 0.0f)) {
    _3020 = _isPhotosensitiveMode_isAllolwBlood;
    _3022 = ((_3020 & 1) != 0);
    _3027 = _exposure0.x;
    _3028 = max(0.001f, _3027);
    _3036 = _time.x;
    _3045 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_255 < (uint)65000), _255, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((TEXCOORD.x * 2.0f) * _36), ((_3036 * 0.1f) + (TEXCOORD.y * 2.0f))));
    _3048 = _3045.x + -0.5f;
    _3049 = _3045.y + -0.5f;
    _3059 = 0.45f - (_3048 * 0.005f);
    _3062 = max((abs((TEXCOORD.x + -0.5f) + (_3048 * 0.02f)) - _3059), 0.0f);
    _3063 = max((abs((TEXCOORD.y + -0.5f) + (_3049 * 0.02f)) - _3059), 0.0f);
    _3074 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _3081 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_3074 < (uint)170000), _3074, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._enemyAlertTex;
    _3082 = WaveReadLaneFirst(_3081);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _3089 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_3082 < (uint)65000), _3082, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - (_3049 * 0.03f)), (TEXCOORD.y - (_3048 * 0.03f))));
    _3094 = (TEXCOORD.y > 0.5f);
    _3096 = (TEXCOORD.x < 0.5f);
    _3100 = (TEXCOORD.y < 0.5f);
    _3108 = (TEXCOORD.x > 0.5f);
    _3119 = _enemyAlert1.x;
    _3120 = _enemyAlert1.y;
    _3121 = _enemyAlert1.z;
    _3122 = _enemyAlert1.w;
    _3125 = _enemyAlert2.x;
    _3126 = _enemyAlert2.y;
    _3127 = _enemyAlert2.z;
    _3128 = _enemyAlert2.w;
    // [sem: expr_sat]
    _3132 = saturate(dot(float4((_3089.x * ((float)((bool)(_3100)))), (_3089.y * ((float)((bool)(and(_3108, _3100))))), (_3089.z * ((float)((bool)(_3108)))), (_3089.w * ((float)((bool)(and(_3108, _3094)))))), float4(_3125, _3126, _3127, _3128)) + dot(float4((_3089.x * ((float)((bool)(_3094)))), (_3089.y * ((float)((bool)(and(_3096, _3094))))), (_3089.z * ((float)((bool)(_3096)))), (_3089.w * ((float)((bool)(and(_3096, _3100)))))), float4(_3119, _3120, _3121, _3122))) * saturate(sqrt((_3063 * _3063) + (_3062 * _3062)) * 20.0f);
    _3134 = (_3132 * _3132) * _3132;
    _3145 = ((_3134 * ((select(_3022, 0.099898756f, 0.08437622f) / _3028) - _3000)) + _3000);
    _3146 = ((_3134 * ((select(_3022, 0.027320895f, 0.030713456f) / _3028) - _3001)) + _3001);
    _3147 = ((_3134 * ((select(_3022, 0.048171826f, 0.07036011f) / _3028) - _3002)) + _3002);
  } else {
    _3145 = _3000;
    _3146 = _3001;
    _3147 = _3002;
  }
  _3148 = (uint)(SV_Position.y);
  _3150 = _etcParams.y;
  if (_3150 == 1.0f) {
    _3161 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _3148, 0)))).x) & 127)))) + 0.5f);
  } else {
    _3161 = 1.0f;
  }
  _3163 = _localToneMappingParams.w;
  _3164 = (_3163 > 0.0f);
  if (_3164) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_3145, _3146, _3147));
    _3424 = _rndx_tonemapped_color.x;
    _3425 = _rndx_tonemapped_color.y;
    _3426 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    // RenoDX: >>> [Patch: BasicPostProcessSharpening] [Version: 1.13.00]
    // Description: SDR gameplay on the material-final arrangement can use this composite material shader as the final visible output and skip the standalone SDR final shader, which is where RenoDX RCAS sharpening normally runs. This fused composite never exposes a completed final-color texture, so neighbor pixels cannot be sampled directly for sharpening. When the addon marks this shader as the basic postprocess final path, reconstruct the four RCAS neighbor taps by sampling g_sceneColor one texel away in each direction and pass each tap through the same TonemapReplacer applied to the center pixel, then run the shared RCAS resolve on the tonemapped center. This runs after tonemapping and before the vanilla final-output suite, film grain, vignette, sRGB encode, and SDR finalization, the same pipeline position where the standalone final path applies RCAS. The taps intentionally skip the material effect chain, which is an identity passthrough of g_sceneColor during plain gameplay; sharpening is skipped entirely while UV-warping or color-restructuring screen effects are active (fisheye/follow-learning warp, quickslot or main-menu effects, status/generic chromatic aberration, flee darkening, detect mode) because reconstructed taps would not match the transformed center there.
    // The material composite is the visible final only when the game skips its manual
    // sRGB encode (_etcParams.z == 0): the display target's sRGB view encodes in hardware.
    // When feeding the standalone final pass it encodes manually (_etcParams.z > 0), so
    // that constant is a per-draw final-vs-intermediate signal with no addon-side latency.
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f) && CUSTOM_SHARPENING_TYPE == 1 && CUSTOM_SHARPENING > 0.f) {
      int _rndx_mi = WaveReadLaneFirst(_materialIndex);
      float _rndx_menu_effect = WaveReadLaneFirst(BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_rndx_mi < (uint)170000), _rndx_mi, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._uiMainMenuEffect);
      bool _rndx_uv_warped = (_239 != TEXCOORD.x) || (_240 != TEXCOORD.y);
      bool _rndx_status_ca = ((_50 >= 0.0010000000474974513f) && (_81 >= 0.0010000000474974513f)) || ((_59 >= 0.0010000000474974513f) && (_94 >= 0.0010000000474974513f)) || ((_68 >= 0.0010000000474974513f) && (_107 >= 0.0010000000474974513f));
      bool _rndx_generic_ca = (_120 >= 0.0010000000474974513f) && (_129 >= 0.0010000000474974513f);
      bool _rndx_detect_mode = (_568 >= 0.0010000000474974513f) || (_577 >= 0.0010000000474974513f) || (_586 >= 0.0010000000474974513f) || (_595 >= 0.0010000000474974513f) || (_604 >= 0.0010000000474974513f);
      bool _rndx_effect_active = _rndx_uv_warped
                                 || (_227 >= 0.0010000000474974513f)
                                 || (_rndx_menu_effect >= 0.0010000000474974513f)
                                 || (_fleeCount >= 0.0010000000474974513f)
                                 || _rndx_status_ca
                                 || _rndx_generic_ca
                                 || _rndx_detect_mode;
      if (!_rndx_effect_active) {
        uint _rndx_scene_w, _rndx_scene_h;
        __3__36__0__0__g_sceneColor.GetDimensions(_rndx_scene_w, _rndx_scene_h);
        float2 _rndx_texel = 1.0f / float2(_rndx_scene_w, _rndx_scene_h);
        float3 _rndx_tap_b = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, TEXCOORD + float2(0.0f, -_rndx_texel.y), 0).rgb;
        float3 _rndx_tap_d = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, TEXCOORD + float2(-_rndx_texel.x, 0.0f), 0).rgb;
        float3 _rndx_tap_f = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, TEXCOORD + float2(_rndx_texel.x, 0.0f), 0).rgb;
        float3 _rndx_tap_h = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, TEXCOORD + float2(0.0f, _rndx_texel.y), 0).rgb;
        _rndx_tap_b = TonemapReplacer(_rndx_tap_b);
        _rndx_tap_d = TonemapReplacer(_rndx_tap_d);
        _rndx_tap_f = TonemapReplacer(_rndx_tap_f);
        _rndx_tap_h = TonemapReplacer(_rndx_tap_h);
        float3 _rndx_sharpened_color = ApplyRCASTaps(float3(_3424, _3425, _3426), _rndx_tap_b, _rndx_tap_d, _rndx_tap_f, _rndx_tap_h);
        _3424 = _rndx_sharpened_color.x;
        _3425 = _rndx_sharpened_color.y;
        _3426 = _rndx_sharpened_color.z;
      }
    }
    // RenoDX: <<< [Patch: BasicPostProcessSharpening]
    _3427 = _etcParams.z;
    if (_3427 == 0.0f) {
      _3430 = _etcParams.w;
      _3432 = 1.0f - abs(_3430);
      _3436 = saturate(_3430);  // [sem: _3430_sat]
      _3437 = (_3432 * _3424) + _3436;
      _3438 = (_3432 * _3425) + _3436;
      _3439 = (_3432 * _3426) + _3436;
      _3441 = _colorGradingParams.w;
      if (_3441 > 0.0f) {
        _3444 = saturate(_3441);  // [sem: _3441_sat]
        _3461 = (((max(0.0f, (1.0f - _3437)) - _3437) * _3444) + _3437);
        _3462 = (((max(0.0f, (1.0f - _3438)) - _3438) * _3444) + _3438);
        _3463 = (((max(0.0f, (1.0f - _3439)) - _3439) * _3444) + _3439);
      } else {
        _3461 = _3437;
        _3462 = _3438;
        _3463 = _3439;
      }
      _3464 = _userImageAdjust.x;
      _3465 = _userImageAdjust.y;
      _3469 = _3465 + 1.0f;
      _3473 = _3464 + 0.5f;
      _3474 = ((_3461 + -0.5f) * _3469) + _3473;
      _3475 = ((_3462 + -0.5f) * _3469) + _3473;
      _3476 = ((_3463 + -0.5f) * _3469) + _3473;
      _3478 = _colorBlind0.x;
      _3479 = _colorBlind0.y;
      _3480 = _colorBlind0.z;
      _3482 = _colorBlind1.x;
      _3483 = _colorBlind1.y;
      _3484 = _colorBlind1.z;
      _3486 = _colorBlind2.x;
      _3487 = _colorBlind2.y;
      _3488 = _colorBlind2.z;
      _3501 = _userImageAdjust.w;
      _3506 = 2.2f / ((min(max(_3501, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _3517 = exp2(log2(saturate(mad(_3480, _3476, mad(_3479, _3475, (_3478 * _3474))))) * _3506);
      _3518 = exp2(log2(saturate(mad(_3484, _3476, mad(_3483, _3475, (_3482 * _3474))))) * _3506);
      _3519 = exp2(log2(saturate(mad(_3488, _3476, mad(_3487, _3475, (_3486 * _3474))))) * _3506);
    } else {
      _3517 = _3424;
      _3518 = _3425;
      _3519 = _3426;
    }
  } else {
    _3517 = _3145;
    _3518 = _3146;
    _3519 = _3147;
  }
  // RenoDX: >>> [Patch: BasicPostProcessFilmGrain] [Version: 1.13.00]
  // Description: SDR gameplay on the material-final arrangement can use this composite material shader as the final visible output and skip the standalone SDR final shader. When the runtime marks this draw as the basic postprocess final path, apply RenoDX custom film grain directly to the local output color. This preserves the older direct-output material fallback without sampling neighboring final-pass textures from a different source stage.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f) && CUSTOM_FILM_GRAIN_TYPE != 0) {
    float3 _rndx_postprocess_color = renodx::effects::ApplyFilmGrain(float3(_3517, _3518, _3519), TEXCOORD, CUSTOM_RANDOM, CUSTOM_FILM_GRAIN_STRENGTH * 0.03f);
    _3517 = _rndx_postprocess_color.x;
    _3518 = _rndx_postprocess_color.y;
    _3519 = _rndx_postprocess_color.z;
  }
  // RenoDX: <<< [Patch: BasicPostProcessFilmGrain]
  if (_3150 > 1.0f) {
    _3528 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _3529 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_3150 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _3533 = saturate(1.0f - (dot(float2(_3528, _3529), float2(_3528, _3529)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _3538 = (_3533 * _3517);
    _3539 = (_3533 * _3518);
    _3540 = (_3533 * _3519);
  } else {
    _3538 = _3517;
    _3539 = _3518;
    _3540 = _3519;
  }
  _3541 = _etcParams.z;
  if (and(_3164, (_3541 > 0.0f))) {
    _3570 = select((_3538 <= 0.0031308f), (_3538 * 12.92f), (((pow(_3538, 0.41666666f)) * 1.055f) + -0.055f));
    _3571 = select((_3539 <= 0.0031308f), (_3539 * 12.92f), (((pow(_3539, 0.41666666f)) * 1.055f) + -0.055f));
    _3572 = select((_3540 <= 0.0031308f), (_3540 * 12.92f), (((pow(_3540, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _3570 = _3538;
    _3571 = _3539;
    _3572 = _3540;
  }
  if (!(!(_3150 >= 1.0f))) {
    _3576 = _viewDir.w;
    _3577 = (float)((uint)((uint)(_3148)));
    if (!(_3577 < _3576)) {
      _3581 = _screenSizeAndInvSize.y;
      if (!(_3577 >= (_3581 - _3576))) {
        _3586 = _3570;
        _3587 = _3571;
        _3588 = _3572;
      } else {
        _3586 = 0.0f;
        _3587 = 0.0f;
        _3588 = 0.0f;
      }
    } else {
      _3586 = 0.0f;
      _3587 = 0.0f;
      _3588 = 0.0f;
    }
  } else {
    _3586 = _3570;
    _3587 = _3571;
    _3588 = _3572;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_3586, _3587, _3588), _sunDirection.y, _moonDirection.y);
    _3586 = _rndx_final_color.x;
    _3587 = _rndx_final_color.y;
    _3588 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _3586;
  SV_Target.y = _3587;
  SV_Target.z = _3588;
  SV_Target.w = _3161;
  return SV_Target;
}
