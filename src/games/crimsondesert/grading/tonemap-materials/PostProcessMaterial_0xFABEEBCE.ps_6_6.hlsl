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

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t36, space36);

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

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _28;
  int _29;
  float _36;
  float _37;
  int _38;
  float _45;
  float _46;
  bool _47;
  float _49;
  bool _51;
  float _53;
  int _55;
  float _62;
  float _63;
  float _146;
  float _147;
  float _150;
  float _151;
  float _227;
  float _228;
  float _346;
  float _347;
  float _348;
  float _349;
  float _350;
  float _351;
  float _1005;
  float _1006;
  float _1007;
  float _1008;
  float _1009;
  float _1036;
  float _1037;
  float _1038;
  float _1039;
  float _1361;
  float _1362;
  float _1363;
  float _1364;
  float _1365;
  float _1366;
  float _1367;
  float _1368;
  float _1785;
  float _1786;
  float _1787;
  float _1788;
  float _1806;
  float _1807;
  float _1808;
  float _1809;
  float _1901;
  float _1902;
  float _1903;
  float _1904;
  float _1919;
  float _2124;
  float _2125;
  float _2126;
  float _2219;
  float _2220;
  float _2221;
  float _2275;
  float _2276;
  float _2277;
  float _2293;
  float _2294;
  float _2295;
  float _2325;
  float _2326;
  float _2327;
  float _2341;
  float _2342;
  float _2343;
  float _71;
  float _72;
  float _73;
  float _75;
  float _76;
  float _77;
  int _78;
  float _85;
  float _86;
  float _94;
  float _96;
  float _98;
  float _100;
  float _105;
  float _106;
  float _107;
  float _108;
  float _112;
  float _117;
  float _121;
  float _130;
  float _132;
  float _136;
  float _140;
  float _153;
  float _154;
  int _164;
  int _165;
  int _172;
  int _173;
  float _175;
  float _177;
  float _182;
  uint2 _186;
  uint _201;
  int _203;
  float _211;
  float _212;
  float _214;
  float _215;
  float _216;
  float _230;
  float _231;
  float _232;
  float _233;
  float _235;
  float _236;
  float _237;
  float _238;
  float4 _241;
  int _246;
  int _250;
  int _252;
  int _255;
  int _260;
  int _264;
  int _266;
  float _271;
  float _272;
  float4 _278;
  float _280;
  float _282;
  float _283;
  float _284;
  float _285;
  float _287;
  float _288;
  float _289;
  float _290;
  float _292;
  float _293;
  float _294;
  float _295;
  float _297;
  float _298;
  float _299;
  float _300;
  float _316;
  float _321;
  float _322;
  float _336;
  float _337;
  float _338;
  int _353;
  int _356;
  float _363;
  float _364;
  float _368;
  float _370;
  float _375;
  float _376;
  float _377;
  float _378;
  float _379;
  float _380;
  float _395;
  float _398;
  float _400;
  float _401;
  float _402;
  float _404;
  float _405;
  float _406;
  float _408;
  float _409;
  float _410;
  float _411;
  float _412;
  float _413;
  float _414;
  float _415;
  float _421;
  float _422;
  float _423;
  int _451;
  float _455;
  float _457;
  float _462;
  float _472;
  float _473;
  float _474;
  float _475;
  float _476;
  float _477;
  float _487;
  float _489;
  float _490;
  float _491;
  float _498;
  float _499;
  float _500;
  float _502;
  float _505;
  float _509;
  float _510;
  float _511;
  float _513;
  float _516;
  float4 _528;
  float4 _540;
  float _554;
  float _555;
  uint _560;
  uint _561;
  uint4 _563;
  float4 _566;
  float _584;
  float _585;
  float _586;
  float _588;
  float _589;
  float _590;
  float _591;
  float _594;
  float _595;
  float _598;
  float _599;
  float _603;
  float _605;
  float _606;
  float _607;
  float _608;
  float _610;
  float _613;
  float _614;
  float _615;
  float _616;
  float _625;
  float _629;
  float _633;
  float _635;
  float _640;
  float _641;
  float _642;
  float _645;
  float _650;
  float _664;
  float _673;
  int _677;
  int _684;
  int _685;
  float _688;
  float _691;
  float _693;
  float _723;
  float _726;
  float _731;
  float _734;
  float _736;
  float _737;
  float _738;
  float _740;
  float _741;
  float _742;
  float _744;
  float _745;
  float _746;
  float _747;
  float _748;
  float _749;
  float _750;
  float _751;
  float _757;
  float _758;
  float _759;
  float _778;
  float _780;
  int _787;
  float _791;
  float _795;
  float _796;
  uint _801;
  uint _802;
  uint4 _804;
  float4 _807;
  float _825;
  float _826;
  float _827;
  float _829;
  float _830;
  float _831;
  float _832;
  float _835;
  float _836;
  float _839;
  float _840;
  float _844;
  float _846;
  float _847;
  float _848;
  float _849;
  float _851;
  float _854;
  float _855;
  float _856;
  float _857;
  float _866;
  float _870;
  float _874;
  float _876;
  float _881;
  float _882;
  float _883;
  float _891;
  float _893;
  float _896;
  float _897;
  float _901;
  float4 _908;
  float _910;
  float _916;
  float _927;
  float _929;
  float _932;
  int _943;
  bool _944;
  int _947;
  int _949;
  int _952;
  float _957;
  float _961;
  float _973;
  float _983;
  float4 _988;
  int _994;
  int _997;
  float _999;
  float _1014;
  float _1015;
  float _1016;
  float _1017;
  float _1018;
  float _1019;
  float _1032;
  float _1041;
  float _1043;
  float _1047;
  float _1050;
  float _1054;
  float4 _1063;
  float _1070;
  float4 _1075;
  float _1081;
  float _1082;
  float _1111;
  float _1114;
  float _1115;
  float _1118;
  float _1119;
  float _1126;
  float _1129;
  float _1130;
  float _1139;
  float _1142;
  float _1143;
  float _1151;
  float _1154;
  float _1155;
  float _1166;
  float _1182;
  float _1183;
  float _1191;
  float _1195;
  float4 _1203;
  float _1207;
  float _1214;
  float _1216;
  float _1217;
  float _1227;
  float _1228;
  float _1229;
  float _1239;
  float _1243;
  float _1244;
  float _1245;
  float _1247;
  float _1261;
  float4 _1270;
  int _1275;
  int _1282;
  int _1283;
  float4 _1290;
  float _1298;
  float _1300;
  float _1307;
  float _1308;
  float _1309;
  float _1310;
  float _1311;
  float _1321;
  float _1324;
  float _1325;
  float _1347;
  float _1370;
  float _1373;
  float _1375;
  float _1380;
  int _1384;
  int _1391;
  int _1392;
  float4 _1399;
  int _1405;
  int _1412;
  int _1413;
  float4 _1420;
  float _1434;
  float _1437;
  float _1440;
  float _1449;
  float _1450;
  float _1462;
  float _1464;
  float _1469;
  float _1470;
  float _1471;
  float _1476;
  float _1478;
  float _1482;
  int _1484;
  int _1491;
  int _1492;
  float4 _1499;
  float _1510;
  float _1524;
  float _1533;
  float _1543;
  float _1555;
  float _1556;
  float _1557;
  float _1560;
  float _1561;
  float _1562;
  float _1566;
  float _1571;
  float _1575;
  float _1576;
  float _1579;
  float _1590;
  float _1598;
  float _1602;
  float _1604;
  float _1608;
  float _1613;
  float _1614;
  float _1617;
  float _1623;
  float _1626;
  float _1633;
  float _1637;
  float _1640;
  float _1646;
  float _1654;
  float _1659;
  float _1674;
  float _1680;
  float _1695;
  float _1701;
  float _1706;
  float _1710;
  float _1715;
  float _1718;
  float _1719;
  float4 _1725;
  float4 _1733;
  float _1738;
  float _1740;
  float _1742;
  float _1744;
  float _1746;
  float _1751;
  float _1752;
  float _1760;
  float _1774;
  float _1789;
  float _1791;
  float _1811;
  float _1814;
  float4 _1823;
  float _1829;
  int _1836;
  int _1843;
  int _1844;
  float _1854;
  float _1855;
  float _1864;
  float _1867;
  float _1868;
  float _1876;
  float _1883;
  float _1886;
  float _1889;
  uint _1906;
  float _1908;
  float _1921;
  bool _1922;
  float _1925;
  float _1927;
  float _1928;
  float _1951;
  float _1952;
  float _1953;
  float _1955;
  float _1956;
  float _1957;
  float _1959;
  float _1960;
  float _1961;
  float _1977;
  float _1978;
  float _1979;
  float _1980;
  float _1981;
  float _1988;
  float _1989;
  float _1990;
  float _2009;
  float _2010;
  float _2011;
  float _2012;
  float _2013;
  float _2014;
  float _2015;
  float _2016;
  float _2017;
  float _2063;
  float _2064;
  float _2065;
  float _2066;
  float _2067;
  float _2068;
  float _2069;
  float _2071;
  int _2073;
  float _2077;
  float _2086;
  float _2087;
  float _2088;
  float _2089;
  float _2095;
  float _2098;
  float _2105;
  float _2106;
  float _2107;
  float _2136;
  float _2161;
  float _2162;
  float _2163;
  float _2182;
  float _2183;
  float _2184;
  float _2185;
  float _2188;
  float _2190;
  float _2194;
  float _2195;
  float _2196;
  float _2197;
  float _2199;
  float _2202;
  float _2222;
  float _2223;
  float _2227;
  float _2231;
  float _2232;
  float _2233;
  float _2234;
  float _2236;
  float _2237;
  float _2238;
  float _2240;
  float _2241;
  float _2242;
  float _2244;
  float _2245;
  float _2246;
  float _2259;
  float _2264;
  float _2283;
  float _2284;
  float _2288;
  float _2296;
  float _2331;
  float _2332;
  float _2336;
  _28 = _materialIndex;
  _29 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _36 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_29 < (uint)170000), _29, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._dropItemBlurIntensity;
  _37 = WaveReadLaneFirst(_36);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _38 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _45 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_38 < (uint)170000), _38, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._itemRatio;
  _46 = WaveReadLaneFirst(_45);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _47 = (_46 >= 0.01f);
  _49 = _temperatureWarning;
  _51 = (abs(_49) >= 0.01f);
  _53 = _suffocationRatio;
  _55 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _62 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_55 < (uint)170000), _55, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._isBloodEffect;
  _63 = WaveReadLaneFirst(_62);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  if (and((!(saturate(_53) >= 0.001f)), (!or(_47, _51)))) {
    if (true) discard;
  }
  _71 = _screenSizeAndInvSize.x;
  _72 = _screenSizeAndInvSize.y;
  _73 = _71 / _72;
  _75 = (TEXCOORD.x * 2.0f) + -1.0f;
  _76 = TEXCOORD.y * 2.0f;
  _77 = 1.0f - _76;
  _78 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _85 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_78 < (uint)170000), _78, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._fishEyeMaxPower;
  _86 = WaveReadLaneFirst(_85);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  if (and(or((_86 > 0.001f), (_86 < -0.001f)), (!_47))) {
    _94 = _destTargetSizAndInv.x;
    _96 = _destTargetSizAndInv.y;
    _98 = 0.5f / _73;
    _100 = _srcTargetSizeAndInv.x;
    _105 = (((_94 * TEXCOORD.x) / _100) * 4.0f) + -0.5f;
    _106 = (((_96 * TEXCOORD.y) / _100) * 4.0f) - _98;
    _107 = dot(float2(_105, _106), float2(_105, _106));
    _108 = sqrt(_107);
    if (_86 > 0.0f) {
      _112 = sqrt(dot(float2(0.5f, _98), float2(0.5f, _98)));
      _117 = tan(_108 * _86) * (rsqrt(_107) * _112);
      _121 = tan(_112 * _86);
      _146 = (((_117 * _105) / _121) + 0.5f);
      _147 = (((_117 * _106) / _121) + _98);
    } else {
      if (_86 < 0.0f) {
        _130 = select((_73 < 1.0f), 0.5f, _98);
        _132 = _86 * -10.0f;
        _136 = atan(_108 * _132) * (rsqrt(_107) * _130);
        _140 = atan(_130 * _132);
        _146 = (((_136 * _105) / _140) + 0.5f);
        _147 = (((_136 * _106) / _140) + _98);
      } else {
        _146 = 0.0f;
        _147 = 0.0f;
      }
    }
    _150 = _146;
    _151 = (_147 * _73);
  } else {
    _150 = TEXCOORD.x;
    _151 = TEXCOORD.y;
  }
  _153 = _bufferSizeAndInvSize.x;
  _154 = _bufferSizeAndInvSize.y;
  _164 = (((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_153 * _150) + -0.5f))), ((int)((uint)((_154 * _151) + -0.5f))), 0)))).x) & 127;
  _165 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _172 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_165 < (uint)170000), _165, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._noiseTex;
  _173 = WaveReadLaneFirst(_172);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _175 = _highLightForVisionRemoteCatch;
  _177 = _highLightForVision;
  bool __defer_149_184 = false;
  if ((or((_175 > 0.0f), (_177 > 0.0f))) || ((_characterHighlight) > 0.0f)) {
    __defer_149_184 = true;
  } else {
    _1036 = 0.0f;
    _1037 = 0.0f;
    _1038 = 0.0f;
    _1039 = 0.0f;
  }
  if (__defer_149_184) {
    __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_186.x, _186.y);
    // [sem: _3__36__0__0__g_CustomRenderPassValue_load]
    _201 = __3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_186.x))))))) + 0.5f) * _150)), ((int)((((float)((int)((int)((float)((int)((int)(_186.y))))))) + 0.5f) * _151)), 0));
    _203 = _201.x & 255;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _211 = (((float)((uint)((uint)((uint)((uint)(_201.x)) >> 20)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _212 = (((float)((uint)((uint)(((uint)((uint)(_201.x)) >> 8) & 4095)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _214 = 1.0f - abs(_211);
    _215 = abs(_212);
    _216 = _214 - _215;
    if (!(_216 >= 0.0f)) {
      _227 = (select((_211 >= 0.0f), 1.0f, -1.0f) * (1.0f - _215));
      _228 = (select((_212 >= 0.0f), 1.0f, -1.0f) * _214);
    } else {
      _227 = _211;
      _228 = _212;
    }
    _230 = rsqrt(dot(float3(_227, _228, _216), float3(_227, _228, _216)));  // [sem: invLength]
    _231 = _230 * _227;
    _232 = _230 * _228;
    _233 = _230 * _216;
    _235 = rsqrt(dot(float3(_231, _232, _233), float3(_231, _232, _233)));  // [sem: invLength]
    _236 = _235 * _231;
    _237 = _235 * _232;
    _238 = _235 * _233;
    _241 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(_150, _151));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _246 = _renderPassDetectObjective;
    if ((_203 == _246) || (or(or((_203 == (_renderPassDetectRemoteCatch)), (_203 == (_renderPassDetectPickedRemoteCatch))), (_203 == (_renderPassKnowledgeNPC)))) || (_203 == (_renderPassEnemy)) || (or((_203 == (_renderPassSelfPlayer)), (_203 == (_renderPassTest))))) {
      _271 = _customRenderPassSizeInvSize.x;
      _272 = _customRenderPassSizeInvSize.y;
      _278 = __3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_271 * _150)), ((int)(_272 * _151)), 0));  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load]
      _280 = max(1e-07f, _278.x);  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load_derived]
      _282 = _invViewProj[0].x;
      _283 = _invViewProj[1].x;
      _284 = _invViewProj[2].x;
      _285 = _invViewProj[3].x;
      _287 = _invViewProj[0].y;
      _288 = _invViewProj[1].y;
      _289 = _invViewProj[2].y;
      _290 = _invViewProj[3].y;
      _292 = _invViewProj[0].z;
      _293 = _invViewProj[1].z;
      _294 = _invViewProj[2].z;
      _295 = _invViewProj[3].z;
      _297 = _invViewProj[0].w;
      _298 = _invViewProj[1].w;
      _299 = _invViewProj[2].w;
      _300 = _invViewProj[3].w;
      _316 = mad(_295, _280, mad(_290, _77, (_285 * _75))) + _300;
      _321 = _bufferSizeAndInvSize.x;
      _322 = _bufferSizeAndInvSize.y;
      _336 = _viewDir.x;
      _337 = _viewDir.y;
      _338 = _viewDir.z;
      _346 = ((mad(_292, _280, mad(_287, _77, (_282 * _75))) + _297) / _316);
      _347 = ((mad(_293, _280, mad(_288, _77, (_283 * _75))) + _298) / _316);
      _348 = ((mad(_294, _280, mad(_289, _77, (_284 * _75))) + _299) / _316);
      _349 = _278.x;  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load_derived]
      _350 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)((uint)((_321 * _150) + -0.5f))), ((int)((uint)((_322 * _151) + -0.5f))), 0)))).x) & 16777215)))) * 5.960465e-08f);
      _351 = (1.0f - saturate(dot(float3(_236, _237, _238), float3((-0.0f - _336), (-0.0f - _337), (-0.0f - _338)))));
    } else {
      _346 = 0.0f;
      _347 = 0.0f;
      _348 = 0.0f;
      _349 = 0.0f;  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load_derived]
      _350 = 0.0f;
      _351 = 0.0f;
    }
    _353 = _renderPassDetectRemoteCatch;
    bool __branch_chain_345;
    if (!(_203 == _353)) {
      __branch_chain_345 = true;
    } else {
      _356 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessUber_CD_load]
      _363 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_356 < (uint)170000), _356, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._itemRatio;
      _364 = WaveReadLaneFirst(_363);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
      if (!(_364 > 0.001f)) {
        __branch_chain_345 = true;
      } else {
        _368 = _highLightForVision;
        _370 = _highLightForVisionRemoteCatch;
        if (and((!(_368 >= 0.001f)), (!(_370 >= 0.001f)))) {
          __branch_chain_345 = true;
        } else {
          __branch_chain_345 = false;
        }
      }
    }
    if (__branch_chain_345) {
      _451 = _renderPassDetectObjective;
      bool __defer_449_785 = false;
      if (!(_203 == _451) || ((_203 == _451) && (and((!((_highLightForVision) >= 0.001f)), (!((_highLightForVisionRemoteCatch) >= 0.001f)))))) {
        __defer_449_785 = true;
      } else {
        _462 = _nearFarProj.x;
        _472 = _mainPosition.x;
        _473 = _mainPosition.y;
        _474 = _mainPosition.z;
        _475 = _346 - _472;
        _476 = _347 - _473;
        _477 = _348 - _474;
        _487 = (1.0f - saturate(sqrt(((_475 * _475) + (_476 * _476)) + (_477 * _477)) * 0.125f)) * 0.2f;
        _489 = _viewPos.x;
        _490 = _viewPos.y;
        _491 = _viewPos.z;
        _498 = _475 - ((_489 - _472) * _487);
        _499 = _476 - ((_490 - _473) * _487);
        _500 = _477 - ((_491 - _474) * _487);
        _502 = rsqrt(dot(float3(_498, _499, _500), float3(_498, _499, _500)));  // [sem: invLength]
        _505 = _500 * _502;
        _509 = select((_505 < 0.0f), (-0.0f - _505), _505) + 1.0f;
        _510 = (_499 * _502) / _509;
        _511 = (_498 * _502) / _509;
        _513 = _time.x;
        _516 = _513 + sin(_513);
        _528 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_173 < (uint)65000), _173, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_513 * 0.1f) + (_511 * 2.0f)), ((_516 * 0.1f) + (_510 * 2.0f))));
        _540 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_173 < (uint)65000), _173, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_511 - (_513 * 0.060000002f)) - (_528.x * 0.05f)), ((_510 - (_516 * 0.060000002f)) - (_528.w * 0.05f))));
        _554 = _bufferSizeAndInvSize.x;
        _555 = _bufferSizeAndInvSize.y;
        _560 = (uint)((((((_528.w + -1.0f) + _540.y) * 0.02f) + _150) * _554) + -0.5f);
        _561 = (uint)((((((_528.y + -1.0f) + _540.w) * 0.02f) + _151) * _555) + -0.5f);
        _563 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_560, _561, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
        _566 = __3__36__0__0__g_gbufferNormal.Load(int3(_560, _561, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
        _584 = (saturate(_566.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
        _585 = (saturate(_566.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
        _586 = (saturate(_566.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
        _588 = rsqrt(dot(float3(_584, _585, _586), float3(_584, _585, _586)));  // [sem: invLength]
        _589 = _588 * _584;
        _590 = _588 * _585;
        _591 = _586 * _588;
        _594 = (((float)((uint)((uint)(((uint)((uint)(_563.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
        _595 = (((float)((uint)((uint)(_563.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
        _598 = (_594 + _595) * 0.5f;
        _599 = (_594 - _595) * 0.5f;
        _603 = (1.0f - abs(_598)) - abs(_599);
        _605 = rsqrt(dot(float3(_598, _599, _603), float3(_598, _599, _603)));  // [sem: invLength]
        _606 = _605 * _598;
        _607 = _605 * _599;
        _608 = _605 * _603;
        _610 = select((_591 >= 0.0f), 1.0f, -1.0f);
        _613 = -0.0f - (1.0f / (_610 + _591));
        _614 = _590 * _613;
        _615 = _614 * _589;
        _616 = _610 * _589;
        _625 = mad(_608, _589, mad(_607, _615, ((((_616 * _589) * _613) + 1.0f) * _606)));
        _629 = mad(_608, _590, mad(_607, (_610 + (_614 * _590)), ((_606 * _610) * _615)));
        _633 = mad(_608, _591, mad(_607, (-0.0f - _590), (-0.0f - (_616 * _606))));
        _635 = rsqrt(dot(float3(_625, _629, _633), float3(_625, _629, _633)));  // [sem: invLength]
        _640 = _viewDir.x;
        _641 = _viewDir.y;
        _642 = _viewDir.z;
        _645 = 1.0f - abs(dot(float3((_635 * _625), (_635 * _629), (_635 * _633)), float3(_640, _641, _642)));
        _650 = saturate((_645 * _645) + ((_540.y * _528.y) * _540.z));  // [sem: expr_sat]
        _664 = 1.0f - dot(float3((((_540.x + -0.5f) * _540.w) + _236), (((_540.y + -0.5f) * _540.w) + _237), (((_540.z + -0.5f) * _540.w) + _238)), float3((-0.0f - _640), (-0.0f - _641), (-0.0f - _642)));
        _673 = (saturate(_650 * 10.0f) * saturate((_664 * _664) * 3.0f)) + ((_540.x * _540.z) * _540.w);
        _677 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessUber_CD_load]
        _684 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_677 < (uint)170000), _677, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._objectiveMaskColor;
        _685 = WaveReadLaneFirst(_684);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
        _688 = (float)((uint)((uint)(((uint)((uint)(_685)) >> 16) & 255)));
        _691 = (float)((uint)((uint)(((uint)((uint)(_685)) >> 8) & 255)));
        _693 = (float)((uint)((uint)(_685 & 255)));
        _723 = _exposure0.x;
        _726 = (_540.y * _540.w) * (1.0f / max(0.001f, _723));
        _731 = _detectModeAngle;
        _734 = _detectModeRadius;
        _736 = _detectModePosition.x;
        _737 = _detectModePosition.y;
        _738 = _detectModePosition.z;
        _740 = _detectModeLook.x;
        _741 = _detectModeLook.y;
        _742 = _detectModeLook.z;
        _744 = rsqrt(dot(float3(_740, _741, _742), float3(_740, _741, _742)));  // [sem: invLength]
        _745 = _744 * _740;
        _746 = _744 * _741;
        _747 = _744 * _742;
        _748 = _346 - _736;
        _749 = _347 - _737;
        _750 = _348 - _738;
        _751 = dot(float3(_745, _746, _747), float3(_748, _749, _750));
        _757 = _748 - (_745 * _751);
        _758 = _749 - (_746 * _751);
        _759 = _750 - (_747 * _751);
        _778 = 1.0f - saturate(sqrt(((_748 * _748) + (_749 * _749)) + (_750 * _750)) / _734);
        _780 = _highLightForVision;
        _1036 = (((_778 * _778) * ((1.0f - saturate(sqrt(((_757 * _757) + (_758 * _758)) + (_759 * _759)) / max(0.001f, (tan(_731 * 0.017453292f) * _751)))) * (((_650 - _673) * saturate(ceil(((_462 / max(1e-07f, _350)) + 0.05f) - (_462 / max(1e-07f, _349))))) + _673))) * _780);
        _1037 = (_726 * select(((_688 * 0.011764707f) < 0.04045f), (_688 * 0.00091058103f), exp2(log2((_688 * 0.011151382f) + 0.052132703f) * 2.4f)));
        _1038 = (_726 * select(((_691 * 0.011764707f) < 0.04045f), (_691 * 0.00091058103f), exp2(log2((_691 * 0.011151382f) + 0.052132703f) * 2.4f)));
        _1039 = (_726 * select(((_693 * 0.011764707f) < 0.04045f), (_693 * 0.00091058103f), exp2(log2((_693 * 0.011151382f) + 0.052132703f) * 2.4f)));
      }
      if (__defer_449_785) {
        _787 = _renderPassKnowledgeNPC;
        bool __defer_785_941 = false;
        if (!(_203 == _787) || ((_203 == _787) && (!((_highLightForVision) >= 0.001f)))) {
          __defer_785_941 = true;
        } else {
          _795 = _bufferSizeAndInvSize.x;
          _796 = _bufferSizeAndInvSize.y;
          _801 = (uint)((_795 * _150) + -0.5f);
          _802 = (uint)((_796 * _151) + -0.5f);
          _804 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_801, _802, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
          _807 = __3__36__0__0__g_gbufferNormal.Load(int3(_801, _802, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
          _825 = (saturate(_807.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
          _826 = (saturate(_807.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
          _827 = (saturate(_807.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
          _829 = rsqrt(dot(float3(_825, _826, _827), float3(_825, _826, _827)));  // [sem: invLength]
          _830 = _829 * _825;
          _831 = _829 * _826;
          _832 = _827 * _829;
          _835 = (((float)((uint)((uint)(((uint)((uint)(_804.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
          _836 = (((float)((uint)((uint)(_804.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
          _839 = (_835 + _836) * 0.5f;
          _840 = (_835 - _836) * 0.5f;
          _844 = (1.0f - abs(_839)) - abs(_840);
          _846 = rsqrt(dot(float3(_839, _840, _844), float3(_839, _840, _844)));  // [sem: invLength]
          _847 = _846 * _839;
          _848 = _846 * _840;
          _849 = _846 * _844;
          _851 = select((_832 >= 0.0f), 1.0f, -1.0f);
          _854 = -0.0f - (1.0f / (_851 + _832));
          _855 = _831 * _854;
          _856 = _855 * _830;
          _857 = _851 * _830;
          _866 = mad(_849, _830, mad(_848, _856, ((((_857 * _830) * _854) + 1.0f) * _847)));
          _870 = mad(_849, _831, mad(_848, (_851 + (_855 * _831)), ((_847 * _851) * _856)));
          _874 = mad(_849, _832, mad(_848, (-0.0f - _831), (-0.0f - (_857 * _847))));
          _876 = rsqrt(dot(float3(_866, _870, _874), float3(_866, _870, _874)));  // [sem: invLength]
          _881 = _viewDir.x;
          _882 = _viewDir.y;
          _883 = _viewDir.z;
          _891 = 1.0f - dot(float3(((_876 * _866) + -0.1f), ((_876 * _870) + -0.1f), ((_876 * _874) + -0.1f)), float3((-0.0f - _881), (-0.0f - _882), (-0.0f - _883)));
          _893 = _time.x;
          _896 = frac((_893 * 2.0f) + _891);
          _897 = _896 * _896;
          _901 = _891 * 10.0f;
          _908 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_173 < (uint)65000), _173, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_901, _901));
          _910 = _908.x * _908.x;
          _916 = _nearFarProj.x;
          _927 = _exposure0.x;
          _929 = 6.0f / max(0.001f, _927);
          _932 = _highLightForVision;
          _1036 = ((saturate((_910 * _910) * 4.0f) * saturate((_897 * _897) * 5.0f)) * saturate(ceil(((_916 / max(1e-07f, _350)) + 0.05f) - (_916 / max(1e-07f, _349)))));
          _1037 = ((_932 * (_929 - _241.x)) + _241.x);
          _1038 = ((_932 * ((_929 * 0.6444798f) - _241.y)) + _241.y);
          _1039 = (_241.z - (_932 * _241.z));
        }
        if (__defer_785_941) {
          _943 = _renderPassSelfPlayer;
          _944 = (_203 == _943);
          bool __defer_941_955 = false;
          if ((_944) || (or(or((_203 == (_renderPassTest)), (_203 == (_renderPassEnemy))), (_203 == (_renderPassDetectPickedRemoteCatch))))) {
            __defer_941_955 = true;
          } else {
            _1036 = 0.0f;
            _1037 = _241.x;
            _1038 = _241.y;
            _1039 = _241.z;
          }
          if (__defer_941_955) {
            _957 = _characterHighlight;
            bool __defer_955_963 = false;
            if ((_957 > 0.001f) || ((_highLightForVisionRemoteCatch) > 0.001f)) {
              __defer_955_963 = true;
            } else {
              _1036 = 0.0f;
              _1037 = _241.x;
              _1038 = _241.y;
              _1039 = _241.z;
            }
            if (__defer_955_963) {
              bool __defer_963_971 = false;
              if ((uint)_164 > (uint)10) {
                if ((uint)_164 < (uint)20) {
                  if (_164 == 11) {
                    __defer_963_971 = true;
                  } else {
                    _1036 = 0.0f;
                    _1037 = _241.x;
                    _1038 = _241.y;
                    _1039 = _241.z;
                  }
                } else {
                  if (!(_164 == 107)) {
                    __defer_963_971 = true;
                  } else {
                    _1036 = 0.0f;
                    _1037 = _241.x;
                    _1038 = _241.y;
                    _1039 = _241.z;
                  }
                }
              } else {
                __defer_963_971 = true;
              }
              if (__defer_963_971) {
                _973 = _nearFarProj.x;
                _983 = _351 * 0.025f;
                // [sem: _3__36__0__0__g_sceneColor_sample]
                _988 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_983 + _150), (_983 + _151)));
                if (!_944) {
                  _994 = _renderPassTest;
                  if (!(_203 == _994)) {
                    _997 = _renderPassEnemy;
                    _999 = _988.y * 0.6f;  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
                    if (_203 == _997) {
                      _1005 = _988.x;
                      _1006 = _999;
                      _1007 = (_988.z * 0.6f);
                      _1008 = 10.0f;
                      _1009 = 1.0f;
                    } else {
                      _1005 = (_988.x * 0.5f);
                      _1006 = _999;
                      _1007 = _988.z;
                      _1008 = 50.0f;
                      _1009 = 30.0f;
                    }
                  } else {
                    _1005 = _988.x;
                    _1006 = _988.y;
                    _1007 = _988.z;
                    _1008 = 10.0f;
                    _1009 = 1.0f;
                  }
                } else {
                  _1005 = _988.x;
                  _1006 = _988.y;
                  _1007 = _988.z;
                  _1008 = 10.0f;
                  _1009 = 1.0f;
                }
                _1014 = _mainPosition.x;
                _1015 = _mainPosition.y;
                _1016 = _mainPosition.z;
                _1017 = _346 - _1014;
                _1018 = _347 - _1015;
                _1019 = _348 - _1016;
                _1032 = _highLightForVisionRemoteCatch;
                _1036 = (((1.0f - saturate((sqrt(((_1017 * _1017) + (_1018 * _1018)) + (_1019 * _1019)) - _1009) / _1008)) * (1.0f - saturate(ceil(((_973 / max(1e-07f, _350)) + 0.5f) - (_973 / max(1e-07f, _349)))))) * max(_1032, _957));
                _1037 = (_1005 * 1.5f);
                _1038 = (_1006 * 1.5f);
                _1039 = (_1007 * 1.5f);
              }
            }
          }
        }
      }
    } else {
      _375 = _mainPosition.x;
      _376 = _mainPosition.y;
      _377 = _mainPosition.z;
      _378 = _346 - _375;
      _379 = _347 - _376;
      _380 = _348 - _377;
      _395 = _detectModeAngle;
      _398 = _detectModeRadius;
      _400 = _detectModePosition.x;
      _401 = _detectModePosition.y;
      _402 = _detectModePosition.z;
      _404 = _detectModeLook.x;
      _405 = _detectModeLook.y;
      _406 = _detectModeLook.z;
      _408 = rsqrt(dot(float3(_404, _405, _406), float3(_404, _405, _406)));  // [sem: invLength]
      _409 = _408 * _404;
      _410 = _408 * _405;
      _411 = _408 * _406;
      _412 = _346 - _400;
      _413 = _347 - _401;
      _414 = _348 - _402;
      _415 = dot(float3(_409, _410, _411), float3(_412, _413, _414));
      _421 = _412 - (_409 * _415);
      _422 = _413 - (_410 * _415);
      _423 = _414 - (_411 * _415);
      _1036 = ((((1.0f - saturate((sqrt(((_378 * _378) + (_379 * _379)) + (_380 * _380)) + -30.0f) * 0.05f)) * saturate((_351 * _351) * 4.0f)) * (1.0f - saturate(sqrt(((_421 * _421) + (_422 * _422)) + (_423 * _423)) / max(0.001f, (tan(_395 * 0.017453292f) * _415))))) * exp2(log2(1.0f - saturate(sqrt(((_412 * _412) + (_413 * _413)) + (_414 * _414)) / _398)) * 10.0f));
      _1037 = _241.x;
      _1038 = _241.y;
      _1039 = _241.z;
    }
  }
  _1041 = _temperatureWarning;
  _1043 = abs(_1041 * 0.01f);
  if (_51) {
    _1047 = _temperatureWarning;
    if (_1047 > 0.0f) {
      _1050 = _73 * TEXCOORD.x;
      _1054 = _time.x;
      _1063 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_173 < (uint)65000), _173, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1050 * 4.25f), ((TEXCOORD.y * 3.0f) - (_1054 * 0.15f))));
      _1070 = _time.x;
      _1075 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_173 < (uint)65000), _173, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1050 * 2.3f), (((TEXCOORD.y * 2.1f) - (_1063.x * 0.1f)) + (_1070 * 0.2f))));
      _1081 = TEXCOORD.x + -0.5f;
      _1082 = abs(_1081);
      _1111 = TEXCOORD.y + -0.5f;
      _1114 = abs((_1081 + ((_1063.y + -0.5f) * 0.01f)) + ((_1075.z + -0.5f) * 0.03f));
      _1115 = abs((_1111 + ((_1063.x + -0.5f) * 0.02f)) + ((_1075.y + -0.5f) * 0.03f));
      _1118 = max((_1114 + -0.5f), 0.0f);
      _1119 = max((_1115 + -0.5f), 0.0f);
      _1126 = 0.5f - min(max((((1.0f - (saturate(_1082 * 2.0f) * 0.39999998f)) * ((_1043 * 0.050000004f) + 0.1f)) * (((((_1063.z * 0.3f) + -0.5f) + (_1075.x * 0.7f)) * 1.1f) + 1.0f)), ((_1043 * 0.017500002f) + 0.035f)), ((_1043 * 0.110000014f) + 0.22000001f));
      _1129 = max((_1114 - _1126), 0.0f);
      _1130 = max((_1115 - _1126), 0.0f);
      _1139 = abs(_1111);
      _1142 = max((_1082 + -0.5f), 0.0f);
      _1143 = max((_1139 + -0.5f), 0.0f);
      _1151 = (0.925f - _1043) * 0.5f;
      _1154 = max((_1082 - _1151), 0.0f);
      _1155 = max((_1139 - _1151), 0.0f);
      _1166 = saturate((TEXCOORD.y + -0.15f) * 1.2500001f);  // [sem: expr_sat]
      _1182 = saturate(_1075.x * _1063.x);  // [sem: expr_sat]
      _1183 = _1043 * 0.2f;
      _1191 = ((saturate(_1043 * 2.0f) * saturate(saturate(sqrt((_1130 * _1130) + (_1129 * _1129)) * 10.0f) - saturate(sqrt((_1119 * _1119) + (_1118 * _1118)) * 10.0f))) * ((_1182 * (1.0f - _1183)) + _1183)) * ((((_1166 * _1166) * (3.0f - (_1166 * 2.0f))) * ((saturate((((_1063.x * 0.25f) + -0.35f) + (_1075.y * 0.75f)) * 1.6f) * 0.5f) + -0.35000002f)) + 1.0f);
      _1195 = _1191 * (_1043 * 0.1f);
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _1203 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_1195 * (0.5f - TEXCOORD.x)) * _1075.x) + TEXCOORD.x), (((_1195 * (0.5f - TEXCOORD.y)) * _1075.y) + TEXCOORD.y)));
      _1207 = 1.0f - _1191;
      _1214 = ((_1207 * _1207) * _1207) * saturate(((_1182 * _1182) * 2.0f) * _1182);
      _1216 = _exposure0.x;
      _1217 = max(0.001f, _1216);
      _1227 = (((1.0f / _1217) - _1203.x) * _1214) + _1203.x;
      _1228 = (((0.6f / _1217) - _1203.y) * _1214) + _1203.y;
      _1229 = (((0.3f / _1217) - _1203.z) * _1214) + _1203.z;
      _1239 = ((_1043 * _1043) * _1043) * saturate(_1043 + -0.5f);
      _1243 = (((_1191 / _1217) - _1227) * _1239) + _1227;
      _1244 = ((((_1191 * 0.25f) / _1217) - _1228) * _1239) + _1228;
      _1245 = _1229 - (_1229 * _1239);
      _1247 = saturate(_1191 * 2.0f);  // [sem: expr_sat]
      _1361 = (_1247 + _1036);
      _1362 = (lerp(_1037, _1243, _1247));  // [sem: blended]
      _1363 = (lerp(_1038, _1244, _1247));  // [sem: blended]
      _1364 = (lerp(_1039, _1245, _1247));  // [sem: blended]
      // [sem: expr_sat]
      _1365 = saturate(saturate(sqrt((_1155 * _1155) + (_1154 * _1154)) * 10.0f) - saturate(sqrt((_1143 * _1143) + (_1142 * _1142)) * 10.0f));
      _1366 = _1243;
      _1367 = _1244;
      _1368 = _1245;
    } else {
      if (_1047 < 0.0f) {
        _1261 = _73 * TEXCOORD.x;
        _1270 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_173 < (uint)65000), _173, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1261 * 1.5f), (TEXCOORD.y * 1.5f)));
        _1275 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessUber_CD_load]
        _1282 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1275 < (uint)170000), _1275, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._temperatureWarningTex;
        _1283 = WaveReadLaneFirst(_1282);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
        _1290 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1283 < (uint)65000), _1283, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1261 * 2.0f), _76));
        _1298 = (select(((TEXCOORD.y / (1.0f - TEXCOORD.x)) < 1.0f), (1.0f - _1290.y), _1290.y) + -0.5f) * 0.3f;
        _1300 = (_1270.x + -0.4f) * 0.2f;
        _1307 = _exposure0.x;
        _1308 = max(0.001f, _1307);
        _1309 = ((_1270.w * 1.8809775f) + 0.11902248f) / _1308;
        _1310 = ((_1270.w * 1.3989123f) + 0.6010877f) / _1308;
        _1311 = 2.0f / _1308;
        _1321 = 0.5f - (_1043 * 0.25f);
        _1324 = max((abs(((TEXCOORD.x + -0.5f) + _1300) + _1298) - _1321), 0.0f);
        _1325 = max((abs(((_1298 + _1300) + -0.475f) + (TEXCOORD.y * 0.9f)) - _1321), 0.0f);
        _1347 = (_1043 * (1.0f - TEXCOORD.y)) * saturate((((_1290.y * 4.0f) * saturate(1.0f - ((1.0f - saturate(sqrt((_1325 * _1325) + (_1324 * _1324)) * 6.6666665f)) * 2.0f))) * saturate((_1290.y * _1290.y) * 2.0f)) * saturate(_1270.z * _1270.w));
        _1361 = (_1347 + _1036);
        _1362 = ((_1347 * (_1309 - _1037)) + _1037);  // [sem: blended]
        _1363 = ((_1347 * (_1310 - _1038)) + _1038);  // [sem: blended]
        _1364 = ((_1347 * (_1311 - _1039)) + _1039);  // [sem: blended]
        _1365 = saturate(_1347 * 8.0f);  // [sem: expr_sat]
        _1366 = _1309;
        _1367 = _1310;
        _1368 = _1311;
      } else {
        _1361 = _1036;
        _1362 = _1037;  // [sem: blended]
        _1363 = _1038;  // [sem: blended]
        _1364 = _1039;  // [sem: blended]
        _1365 = 1.0f;  // [sem: expr_sat]
        _1366 = 1.0f;
        _1367 = 1.0f;
        _1368 = 1.0f;
      }
    }
  } else {
    _1361 = _1036;
    _1362 = _1037;  // [sem: blended]
    _1363 = _1038;  // [sem: blended]
    _1364 = _1039;  // [sem: blended]
    _1365 = 1.0f;  // [sem: expr_sat]
    _1366 = 1.0f;
    _1367 = 1.0f;
    _1368 = 1.0f;
  }
  _1370 = _waterExitProgress;
  if (_1370 > 0.0001f) {
    _1373 = saturate(_1370);  // [sem: _1370_sat]
    _1375 = saturate(_1373 * 4.0f);  // [sem: expr_sat]
    _1380 = _73 * TEXCOORD.x;
    _1384 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1391 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1384 < (uint)170000), _1384, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._waterStreakTex;
    _1392 = WaveReadLaneFirst(_1391);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1399 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1392 < (uint)65000), _1392, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_1380, (((1.0f - _1375) * 0.05f) + (TEXCOORD.y * 0.5f))));
    _1405 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1412 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1405 < (uint)170000), _1405, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._waterStreakTex;
    _1413 = WaveReadLaneFirst(_1412);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1420 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1413 < (uint)65000), _1413, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((TEXCOORD.x * 1.25f) + 0.6f), (TEXCOORD.y * 0.8f)));
    // [sem: expr_sat]
    _1434 = saturate(((1.5f - _1375) + (_1399.x * 1.25f)) - (((abs(((TEXCOORD.y + -1.2f) - (_1375 * 1.0999999f)) + (_1420.y * 0.8f)) * 2.0f) + -1.0f) / (2.0f - (_1375 * 1.5f))));
    _1437 = saturate((_1434 + -0.8f) * 5.0f);  // [sem: expr_sat]
    _1440 = sqrt(_1437) * (1.0f - _1437);
    _1449 = saturate(_1399.y + 0.5f) * _1434;
    _1450 = _1449 * -0.015f;
    _1462 = ((saturate((TEXCOORD.y + -0.001f) * 10.0f) * _1434) * saturate((0.999f - TEXCOORD.y) * 10.0f)) * saturate((1.0f - abs((_1375 * 2.0f) + -1.0f)) * 10.0f);
    _1464 = _1449 * 0.02f;
    _1469 = TEXCOORD.x + -0.5f;
    _1470 = TEXCOORD.y + -0.5f;
    _1471 = _73 * _1469;
    _1476 = sqrt((_1471 * _1471) + (_1470 * _1470)) + -0.15f;
    _1478 = saturate(_1476 * 4.0f);  // [sem: expr_sat]
    _1482 = (_1478 * _1478) * (3.0f - (_1478 * 2.0f));
    _1484 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1491 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1484 < (uint)170000), _1484, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._waterDropTex;
    _1492 = WaveReadLaneFirst(_1491);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1499 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1492 < (uint)65000), _1492, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1380 * 2.0f), _76));
    _1510 = _73 * 0.5f;
    _1524 = saturate((_1373 + -0.9f) * 9.999998f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _1533 = saturate(((_1373 + 0.4f) - saturate(saturate(_1476 / max(0.001f, (sqrt((_1510 * _1510) + 0.25f) + -0.15f))) + ((_1499.w + -0.5f) * 0.5f))) * 2.5f);
    // [sem: expr_sat]
    _1543 = saturate(((_1499.z + -0.4f) - ((_1533 * _1533) * (3.0f - (_1533 * 2.0f)))) / (-0.4f - ((1.0f - ((_1524 * _1524) * (3.0f - (_1524 * 2.0f)))) * 0.4f)));
    _1555 = (((_1482 * (1.0f - _1434)) * select((_1499.z < 0.0001f), 0.0f, 1.0f)) * saturate(_1499.w + 0.1f)) * (1.0f - ((_1543 * _1543) * (3.0f - (_1543 * 2.0f))));
    _1556 = _1555 * ((_1499.x * 2.0f) + -0.99607843f);
    _1557 = _1555 * ((_1499.y * 2.0f) + -0.99607843f);
    _1560 = TEXCOORD.x * 10.0f;
    _1561 = floor(_1560);
    _1562 = frac(_1560);
    _1566 = frac(sin(_1561 * 12.9898f) * 43758.547f);
    _1571 = frac(sin((_1561 * 78.233f) + 17.0f) * 43758.547f);
    _1575 = _1571 * 0.1f;
    _1576 = _1566 * 0.19999999f;
    _1579 = _1373 - _1575;
    _1590 = ((1.0f - exp2(log2(1.0f - saturate(_1579 / max(0.001f, ((_1576 + 0.3f) - _1575)))) * 3.0f)) * ((_1566 * 0.14999998f) + 0.3f)) + (_1566 * 0.35f);
    _1598 = saturate(((_1373 + -0.5f) - _1576) / max(0.001f, ((0.45f - _1576) + (_1571 * 0.050000012f))));  // [sem: expr_sat]
    _1602 = (_1566 + 4.0f) * ((_1420.y * 0.2f) + -0.1f);
    _1604 = (_1571 * 0.035f) + 0.035f;
    _1608 = ((_1562 + -0.5f) - _1602) / max(0.001f, _1604);
    _1613 = (TEXCOORD.y - _1590) / max(0.001f, ((_1571 * 0.010000001f) + 0.010000001f));
    _1614 = _1608 * _1608;
    _1617 = sqrt((_1613 * _1613) + _1614);
    _1623 = (TEXCOORD.y - (_1590 * 0.993f)) / max(0.001f, ((_1571 * 0.00875f) + 0.00875f));
    _1626 = sqrt((_1623 * _1623) + _1614);
    _1633 = saturate(((_1626 * _1626) - _1598) / (saturate(_1598 * 1.8f) - _1598));  // [sem: expr_sat]
    _1637 = (_1633 * _1633) * (3.0f - (_1633 * 2.0f));
    _1640 = saturate((_1617 + -0.9f) * 9.999998f);  // [sem: expr_sat]
    _1646 = (1.0f - ((_1640 * _1640) * (3.0f - (_1640 * 2.0f)))) * _1637;
    _1654 = _1590 - TEXCOORD.y;
    _1659 = saturate(_1654 / max(0.001f, ((_1571 * 0.2f) + 0.2f)));  // [sem: expr_sat]
    // [sem: expr_sat]
    _1674 = saturate(((1.0f - saturate(((_1373 + 0.1f) - _1575) / max(0.001f, (((_1571 * 0.24000001f) + 0.85f) - _1575)))) - _1659) * 4.0f);
    // [sem: expr_sat]
    _1680 = saturate((abs((_1562 - _1602) / max(0.001f, ((0.65f - (_1659 * 0.39999998f)) * _1604))) + -0.7f) * 3.3333333f);
    _1695 = saturate(_1579 * 20.0f);  // [sem: expr_sat]
    _1701 = ((_1695 * _1695) * (max(_1646, (((((_1674 * _1674) * (_1637 * select((_1654 < 0.0f), 0.0f, 0.7f))) * (1.0f - (pow(_1659, 0.5f)))) * (3.0f - (_1674 * 2.0f))) * (1.0f - ((_1680 * _1680) * (3.0f - (_1680 * 2.0f)))))) * _1482)) * (3.0f - (_1695 * 2.0f));
    _1706 = max(0.001f, _1617);
    _1710 = (exp2(log2(saturate(_1617)) * 3.0f) * _1646) * _1701;
    _1715 = _1701 * -0.5f;
    _1718 = (((_1710 * (_1608 / _1706)) - _1556) * _1715) - (_1556 * 0.5f);
    _1719 = (((_1710 * (_1613 / _1706)) - _1557) * _1715) - (_1557 * 0.5f);
    // [sem: _3__36__0__0__g_sceneColor_sample]
    _1725 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(TEXCOORD.x, (TEXCOORD.y - (_1462 * (lerp(_1450, 0.15f, _1440))))));
    // [sem: _3__36__0__0__g_sceneColor_sample]
    _1733 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_1718 + TEXCOORD.x) - (_1718 * _1434)), ((_1719 + TEXCOORD.y) + (((_1462 * (((-0.15f - _1464) * _1440) + _1464)) - _1719) * _1434))));
    _1738 = (_1733.x + _1725.x) * 0.5f;
    _1740 = (_1733.y + _1725.y) * 0.5f;
    _1742 = (_1733.z + _1725.z) * 0.5f;
    _1744 = saturate(max(_1555, _1701));  // [sem: expr_sat]
    _1746 = _temperatureWarning;
    [branch]
    if (_1746 > 0.01f) {
      _1751 = saturate(saturate(_1746 * 0.01f));  // [sem: expr_sat]
      _1752 = TEXCOORD.y + -0.6f;
      _1760 = saturate((_1751 + -0.5f) + sqrt((_1752 * _1752) + (_1469 * _1469))) * _1751;
      _1785 = _1738;
      _1786 = ((1.0f - (_1760 * 0.3f)) * _1740);
      _1787 = ((1.0f - (_1760 * 0.7f)) * _1742);
      _1788 = (_1744 - _1365);
    } else {
      if (_1746 < -0.01f) {
        _1774 = (((1.0f - TEXCOORD.y) * 0.05f) * _1043) * _1365;
        _1785 = (_1738 + (_1774 * _1366));
        _1786 = (_1740 + (_1367 * _1774));
        _1787 = (_1742 + (_1368 * _1774));
        _1788 = (_1744 - saturate(_1365 * 4.0f));
      } else {
        _1785 = _1738;
        _1786 = _1740;
        _1787 = _1742;
        _1788 = _1744;
      }
    }
    _1789 = max(_1434, _1788);
    _1791 = saturate(_1789 * 8.0f);  // [sem: expr_sat]
    _1806 = (_1789 + _1361);
    _1807 = ((_1791 * ((_1785 * 0.85f) - _1362)) + _1362);
    _1808 = ((_1791 * ((_1786 * 0.85f) - _1363)) + _1363);
    _1809 = ((_1791 * ((_1787 * 0.85f) - _1364)) + _1364);
  } else {
    _1806 = _1361;
    _1807 = _1362;
    _1808 = _1363;
    _1809 = _1364;
  }
  _1811 = _electrocutionWarning;
  if (!(_1811 == 0.0f)) {
    _1814 = _73 * TEXCOORD.x;
    _1823 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_173 < (uint)65000), _173, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1814 * 1.5f), (TEXCOORD.y * 1.5f)));
    _1829 = _time.x;
    _1836 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1843 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1836 < (uint)170000), _1836, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._electrocutionTex;
    _1844 = WaveReadLaneFirst(_1843);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1854 = _exposure0.x;
    _1855 = max(0.001f, _1854);
    _1864 = 0.5f - (_1811 * 0.07f);
    _1867 = max((abs(TEXCOORD.x + -0.5f) - _1864), 0.0f);
    _1868 = max((abs(TEXCOORD.y + -0.5f) - _1864), 0.0f);
    _1876 = _time.x;
    _1883 = 1.0f - abs((frac((_1876 * 2.0f) + _1823.y) * 2.0f) + -1.0f);
    _1886 = (_1883 * _1883) * (saturate(sqrt((_1868 * _1868) + (_1867 * _1867)) / _1823.z) * (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1844 < (uint)65000), _1844, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_1823.x * 0.05f) + (_1814 * 2.0f)), (((_1823.y * 0.05f) + _76) + (_1829 * 0.1f)))))).x));
    _1889 = (pow(_1886, 1.6f));
    _1901 = (_1886 + _1806);
    _1902 = ((_1889 * ((340.0f / _1855) - _1807)) + _1807);
    _1903 = ((_1889 * ((660.0f / _1855) - _1808)) + _1808);
    _1904 = ((_1889 * ((2000.0f / _1855) - _1809)) + _1809);
  } else {
    _1901 = _1806;
    _1902 = _1807;
    _1903 = _1808;
    _1904 = _1809;
  }
  _1906 = (uint)(SV_Position.y);
  _1908 = _etcParams.y;
  if (_1908 == 1.0f) {
    // [sem: _1901_sat]
    _1919 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _1906, 0)))).x) & 127)))) + 0.5f);
  } else {
    _1919 = saturate(_1901);  // [sem: _1901_sat]
  }
  _1921 = _localToneMappingParams.w;
  _1922 = (_1921 > 0.0f);
  if (_1922) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_1902, _1903, _1904));
    _2182 = _rndx_tonemapped_color.x;
    _2183 = _rndx_tonemapped_color.y;
    _2184 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _2185 = _etcParams.z;
    if (_2185 == 0.0f) {
      _2188 = _etcParams.w;
      _2190 = 1.0f - abs(_2188);
      _2194 = saturate(_2188);  // [sem: _2188_sat]
      _2195 = (_2190 * _2182) + _2194;
      _2196 = (_2190 * _2183) + _2194;
      _2197 = (_2190 * _2184) + _2194;
      _2199 = _colorGradingParams.w;
      if (_2199 > 0.0f) {
        _2202 = saturate(_2199);  // [sem: _2199_sat]
        _2219 = (((max(0.0f, (1.0f - _2195)) - _2195) * _2202) + _2195);
        _2220 = (((max(0.0f, (1.0f - _2196)) - _2196) * _2202) + _2196);
        _2221 = (((max(0.0f, (1.0f - _2197)) - _2197) * _2202) + _2197);
      } else {
        _2219 = _2195;
        _2220 = _2196;
        _2221 = _2197;
      }
      _2222 = _userImageAdjust.x;
      _2223 = _userImageAdjust.y;
      _2227 = _2223 + 1.0f;
      _2231 = _2222 + 0.5f;
      _2232 = ((_2219 + -0.5f) * _2227) + _2231;
      _2233 = ((_2220 + -0.5f) * _2227) + _2231;
      _2234 = ((_2221 + -0.5f) * _2227) + _2231;
      _2236 = _colorBlind0.x;
      _2237 = _colorBlind0.y;
      _2238 = _colorBlind0.z;
      _2240 = _colorBlind1.x;
      _2241 = _colorBlind1.y;
      _2242 = _colorBlind1.z;
      _2244 = _colorBlind2.x;
      _2245 = _colorBlind2.y;
      _2246 = _colorBlind2.z;
      _2259 = _userImageAdjust.w;
      _2264 = 2.2f / ((min(max(_2259, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _2275 = exp2(log2(saturate(mad(_2238, _2234, mad(_2237, _2233, (_2236 * _2232))))) * _2264);
      _2276 = exp2(log2(saturate(mad(_2242, _2234, mad(_2241, _2233, (_2240 * _2232))))) * _2264);
      _2277 = exp2(log2(saturate(mad(_2246, _2234, mad(_2245, _2233, (_2244 * _2232))))) * _2264);
    } else {
      _2275 = _2182;
      _2276 = _2183;
      _2277 = _2184;
    }
  } else {
    _2275 = _1902;
    _2276 = _1903;
    _2277 = _1904;
  }
  if (_1908 > 1.0f) {
    _2283 = abs(_75);
    _2284 = abs(_76 + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_1908 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _2288 = saturate(1.0f - (dot(float2(_2283, _2284), float2(_2283, _2284)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _2293 = (_2288 * _2275);
    _2294 = (_2288 * _2276);
    _2295 = (_2288 * _2277);
  } else {
    _2293 = _2275;
    _2294 = _2276;
    _2295 = _2277;
  }
  _2296 = _etcParams.z;
  if (and(_1922, (_2296 > 0.0f))) {
    _2325 = select((_2293 <= 0.0031308f), (_2293 * 12.92f), (((pow(_2293, 0.41666666f)) * 1.055f) + -0.055f));
    _2326 = select((_2294 <= 0.0031308f), (_2294 * 12.92f), (((pow(_2294, 0.41666666f)) * 1.055f) + -0.055f));
    _2327 = select((_2295 <= 0.0031308f), (_2295 * 12.92f), (((pow(_2295, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _2325 = _2293;
    _2326 = _2294;
    _2327 = _2295;
  }
  if (!(!(_1908 >= 1.0f))) {
    _2331 = _viewDir.w;
    _2332 = (float)((uint)((uint)(_1906)));
    if (!(_2332 < _2331)) {
      _2336 = _screenSizeAndInvSize.y;
      if (!(_2332 >= (_2336 - _2331))) {
        _2341 = _2325;
        _2342 = _2326;
        _2343 = _2327;
      } else {
        _2341 = 0.0f;
        _2342 = 0.0f;
        _2343 = 0.0f;
      }
    } else {
      _2341 = 0.0f;
      _2342 = 0.0f;
      _2343 = 0.0f;
    }
  } else {
    _2341 = _2325;
    _2342 = _2326;
    _2343 = _2327;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_2341, _2342, _2343), _sunDirection.y, _moonDirection.y);
    _2341 = _rndx_final_color.x;
    _2342 = _rndx_final_color.y;
    _2343 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _2341;
  SV_Target.y = _2342;
  SV_Target.z = _2343;
  SV_Target.w = _1919;
  return SV_Target;
}
