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
  int _28;
  float _30;
  float _31;
  float _32;
  float _34;
  float _35;
  float _36;
  int _37;
  float _44;
  float _45;
  float _46;
  float _47;
  float _48;
  float _49;
  float _50;
  float _51;
  float _52;
  float _54;
  float _55;
  float _56;
  float _57;
  float _58;
  float _59;
  float _61;
  float _62;
  float _63;
  float _65;
  float _66;
  float _67;
  float _69;
  float _70;
  float _71;
  float _73;
  float _74;
  float _75;
  float _87;
  float _92;
  float _93;
  int _94;
  float _101;
  float _102;
  float _315;
  float _330;
  float _389;
  float _390;
  float _416;
  float _458;
  float _459;
  float _890;
  float _891;
  float _892;
  float _911;
  float _912;
  float _913;
  float _914;
  float _915;
  float _916;
  int _917;
  float _1018;
  float _1019;
  float _1020;
  float _1024;
  float _1025;
  float _1026;
  float _1028;
  float _1029;
  float _1030;
  float _1113;
  float _1114;
  float _1115;
  float _1135;
  float _1136;
  float _1137;
  float _1138;
  float _1139;
  float _1221;
  float _1222;
  float _1223;
  float _1267;
  float _1313;
  float _1336;
  float _1337;
  float _1338;
  float _1364;
  float _1526;
  float _1527;
  float _1528;
  float _1542;
  float _1747;
  float _1748;
  float _1749;
  float _1842;
  float _1843;
  float _1844;
  float _1898;
  float _1899;
  float _1900;
  float _1919;
  float _1920;
  float _1921;
  float _1951;
  float _1952;
  float _1953;
  float _1967;
  float _1968;
  float _1969;
  float _106;
  float _107;
  float _108;
  int _109;
  float _116;
  float _117;
  float _118;
  float _119;
  float _120;
  float _121;
  float _122;
  float _123;
  float _124;
  float _126;
  float _127;
  float _128;
  float _129;
  float _130;
  float _131;
  float _133;
  float _134;
  float _135;
  float _137;
  float _138;
  float _139;
  float _141;
  float _142;
  float _143;
  float _145;
  float _146;
  float _147;
  float _159;
  int _165;
  float _172;
  float _173;
  int _176;
  float _183;
  float _184;
  float _192;
  float _194;
  float _195;
  float _197;
  float _198;
  float _199;
  float _200;
  float _202;
  float _203;
  float _204;
  float _205;
  float _207;
  float _208;
  float _209;
  float _210;
  float _212;
  float _213;
  float _214;
  float _215;
  float _231;
  int _235;
  float _242;
  float _243;
  int _244;
  float _251;
  float _252;
  int _254;
  float _261;
  float _262;
  int _263;
  float _270;
  float _271;
  int _274;
  float _281;
  float _282;
  float _283;
  float _284;
  float _285;
  float _286;
  float _288;
  float _290;
  float _292;
  int _304;
  float _311;
  float _312;
  float _317;
  float _318;
  float _323;
  float _335;
  int _336;
  float _343;
  float _344;
  float _345;
  float _346;
  int _349;
  int _356;
  int _357;
  float4 _364;
  int _372;
  float _379;
  float _380;
  float _383;
  int _391;
  float _398;
  float _399;
  float _403;
  float _404;
  float _409;
  float _421;
  int _422;
  int _429;
  int _430;
  float4 _437;
  int _443;
  float _450;
  float _451;
  float _452;
  float4 _462;
  float _467;
  float _470;
  float _471;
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
  float _584;
  float _585;
  int _588;
  float _595;
  float _596;
  float _597;
  float _598;
  int _599;
  float _606;
  float _607;
  int _608;
  float _615;
  float _616;
  float _617;
  int _618;
  float _625;
  float _626;
  int _627;
  int _634;
  int _635;
  float _638;
  float _641;
  float _643;
  float _668;
  float _669;
  float _670;
  float _678;
  float _679;
  float _680;
  float _681;
  float _682;
  float _685;
  float _687;
  float _690;
  float _691;
  int _694;
  int _701;
  int _702;
  float4 _709;
  float _713;
  float _715;
  float _716;
  float _717;
  int _718;
  int _725;
  int _726;
  float4 _733;
  int _737;
  int _744;
  int _745;
  float4 _752;
  float _757;
  float _760;
  float _762;
  float _766;
  float _767;
  float _773;
  float _774;
  float _775;
  float _777;
  float _778;
  float _779;
  float _782;
  float4 _789;
  float _802;
  float _803;
  float _804;
  float _805;
  int _806;
  float _813;
  float _814;
  float _818;
  float _820;
  float _821;
  float _823;
  float _824;
  float _825;
  float _826;
  float _828;
  float _829;
  float _830;
  float _831;
  float _833;
  float _834;
  float _835;
  float _836;
  float _838;
  float _839;
  float _840;
  float _841;
  float _857;
  float _858;
  float _859;
  float _860;
  float _870;
  float _875;
  float _877;
  float _878;
  float _883;
  float _896;
  int _902;
  int _903;
  float _918;
  float _919;
  float _920;
  float _923;
  float _924;
  float _930;
  float _931;
  float _933;
  float _940;
  float _941;
  int _952;
  int _959;
  int _960;
  float _972;
  float _978;
  float _987;
  int _992;
  int _999;
  int _1000;
  int _1021;
  float _1031;
  float4 _1038;
  int _1042;
  int _1049;
  int _1050;
  float _1053;
  float _1056;
  float _1058;
  float _1087;
  float _1088;
  float _1089;
  float _1090;
  int _1093;
  float _1100;
  float _1101;
  float _1102;
  int _1140;
  float _1147;
  float _1148;
  float _1150;
  float _1154;
  float _1155;
  float _1163;
  float _1164;
  float _1165;
  int _1166;
  float _1173;
  float _1174;
  float _1176;
  float _1178;
  float _1179;
  float _1180;
  float _1182;
  float _1183;
  float _1185;
  float _1192;
  float _1193;
  float _1194;
  float _1196;
  float _1214;
  float _1216;
  int _1224;
  float _1231;
  float _1232;
  int _1233;
  int _1240;
  int _1241;
  float _1250;
  float _1251;
  float _1252;
  int _1256;
  int _1260;
  int _1263;
  float _1268;
  int _1269;
  float _1276;
  float _1277;
  float _1278;
  float _1283;
  float _1284;
  float _1285;
  float _1293;
  int _1299;
  float _1306;
  float _1307;
  int _1314;
  float _1321;
  float _1322;
  float _1325;
  float _1330;
  float _1331;
  int _1339;
  float _1346;
  float _1347;
  float _1351;
  float _1352;
  float _1357;
  int _1367;
  float _1374;
  float _1375;
  int _1381;
  float _1388;
  float _1389;
  float _1393;
  float _1394;
  float _1408;
  int _1409;
  float _1416;
  float _1417;
  int _1428;
  float _1435;
  float _1436;
  float _1438;
  int _1444;
  float _1451;
  float _1452;
  int _1457;
  float _1464;
  float _1465;
  int _1468;
  float _1475;
  float _1476;
  int _1480;
  float _1487;
  float _1488;
  float _1490;
  float _1492;
  float _1493;
  float _1501;
  float _1502;
  float _1503;
  float _1505;
  float _1506;
  float _1507;
  float _1515;
  uint _1529;
  float _1531;
  float _1544;
  bool _1545;
  float _1548;
  float _1550;
  float _1551;
  float _1574;
  float _1575;
  float _1576;
  float _1578;
  float _1579;
  float _1580;
  float _1582;
  float _1583;
  float _1584;
  float _1600;
  float _1601;
  float _1602;
  float _1603;
  float _1604;
  float _1611;
  float _1612;
  float _1613;
  float _1632;
  float _1633;
  float _1634;
  float _1635;
  float _1636;
  float _1637;
  float _1638;
  float _1639;
  float _1640;
  float _1686;
  float _1687;
  float _1688;
  float _1689;
  float _1690;
  float _1691;
  float _1692;
  float _1694;
  int _1696;
  float _1700;
  float _1709;
  float _1710;
  float _1711;
  float _1712;
  float _1718;
  float _1721;
  float _1728;
  float _1729;
  float _1730;
  float _1759;
  float _1784;
  float _1785;
  float _1786;
  float _1805;
  float _1806;
  float _1807;
  float _1808;
  float _1811;
  float _1813;
  float _1817;
  float _1818;
  float _1819;
  float _1820;
  float _1822;
  float _1825;
  float _1845;
  float _1846;
  float _1850;
  float _1854;
  float _1855;
  float _1856;
  float _1857;
  float _1859;
  float _1860;
  float _1861;
  float _1863;
  float _1864;
  float _1865;
  float _1867;
  float _1868;
  float _1869;
  float _1882;
  float _1887;
  float _1909;
  float _1910;
  float _1914;
  float _1922;
  float _1957;
  float _1958;
  float _1962;
  int __loop_jump_target = -1;
  _28 = _materialIndex;
  _30 = _screenSizeAndInvSize.x;
  _31 = _screenSizeAndInvSize.y;
  _32 = _30 / _31;
  _34 = _targetFocusPosition.x;
  _35 = _targetFocusPosition.y;
  _36 = _targetFocusPosition.z;
  _37 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessTransition_load]
  _44 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_37 < (uint)170000), _37, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.x;
  // [sem: bindlessParameters_PostProcessTransition_load]
  _45 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_37 < (uint)170000), _37, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.y;
  // [sem: bindlessParameters_PostProcessTransition_load]
  _46 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_37 < (uint)170000), _37, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.z;
  _47 = WaveReadLaneFirst(_44);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  _48 = WaveReadLaneFirst(_45);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  _49 = WaveReadLaneFirst(_46);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  _50 = _47 + _34;
  _51 = _48 + _35;
  _52 = _49 + _36;
  _54 = _viewPos.x;
  _55 = _viewPos.y;
  _56 = _viewPos.z;
  _57 = _50 - _54;
  _58 = _51 - _55;
  _59 = _52 - _56;
  _61 = _viewProjRelative[0].x;
  _62 = _viewProjRelative[1].x;
  _63 = _viewProjRelative[3].x;
  _65 = _viewProjRelative[0].y;
  _66 = _viewProjRelative[1].y;
  _67 = _viewProjRelative[3].y;
  _69 = _viewProjRelative[0].z;
  _70 = _viewProjRelative[1].z;
  _71 = _viewProjRelative[3].z;
  _73 = _viewProjRelative[0].w;
  _74 = _viewProjRelative[1].w;
  _75 = _viewProjRelative[3].w;
  _87 = mad(_71, _59, mad(_67, _58, (_63 * _57))) + _75;
  _92 = (((mad(_69, _59, mad(_65, _58, (_61 * _57))) + _73) / _87) * 0.5f) + 0.5f;
  _93 = 0.5f - (((mad(_70, _59, mad(_66, _58, (_62 * _57))) + _74) / _87) * 0.5f);
  _94 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessTransition_load]
  _101 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_94 < (uint)170000), _94, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistort;
  _102 = WaveReadLaneFirst(_101);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  [branch]
  if (!(!(_102 >= 0.001f))) {
    _106 = _targetFocusPosition.x;
    _107 = _targetFocusPosition.y;
    _108 = _targetFocusPosition.z;
    _109 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _116 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_109 < (uint)170000), _109, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.x;
    // [sem: bindlessParameters_PostProcessTransition_load]
    _117 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_109 < (uint)170000), _109, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.y;
    // [sem: bindlessParameters_PostProcessTransition_load]
    _118 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_109 < (uint)170000), _109, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.z;
    _119 = WaveReadLaneFirst(_116);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _120 = WaveReadLaneFirst(_117);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _121 = WaveReadLaneFirst(_118);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _122 = _119 + _106;
    _123 = _120 + _107;
    _124 = _121 + _108;
    _126 = _viewPos.x;
    _127 = _viewPos.y;
    _128 = _viewPos.z;
    _129 = _122 - _126;
    _130 = _123 - _127;
    _131 = _124 - _128;
    _133 = _viewProjRelative[0].x;
    _134 = _viewProjRelative[1].x;
    _135 = _viewProjRelative[3].x;
    _137 = _viewProjRelative[0].y;
    _138 = _viewProjRelative[1].y;
    _139 = _viewProjRelative[3].y;
    _141 = _viewProjRelative[0].z;
    _142 = _viewProjRelative[1].z;
    _143 = _viewProjRelative[3].z;
    _145 = _viewProjRelative[0].w;
    _146 = _viewProjRelative[1].w;
    _147 = _viewProjRelative[3].w;
    _159 = mad(_143, _131, mad(_139, _130, (_135 * _129))) + _147;
    _165 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _172 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_165 < (uint)170000), _165, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRatio;
    _173 = WaveReadLaneFirst(_172);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    if (!(!(_173 >= 0.001f))) {
      _176 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessTransition_load]
      _183 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_176 < (uint)170000), _176, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRadius;
      _184 = WaveReadLaneFirst(_183);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      [branch]
      if (!(!(_184 >= 0.001f))) {
        _192 = (TEXCOORD.x * 2.0f) + -1.0f;
        _194 = 1.0f - (TEXCOORD.y * 2.0f);
        _195 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
        _197 = _invViewProj[0].x;
        _198 = _invViewProj[1].x;
        _199 = _invViewProj[2].x;
        _200 = _invViewProj[3].x;
        _202 = _invViewProj[0].y;
        _203 = _invViewProj[1].y;
        _204 = _invViewProj[2].y;
        _205 = _invViewProj[3].y;
        _207 = _invViewProj[0].z;
        _208 = _invViewProj[1].z;
        _209 = _invViewProj[2].z;
        _210 = _invViewProj[3].z;
        _212 = _invViewProj[0].w;
        _213 = _invViewProj[1].w;
        _214 = _invViewProj[2].w;
        _215 = _invViewProj[3].w;
        _231 = mad(_210, _195, mad(_205, _194, (_200 * _192))) + _215;
        _235 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessTransition_load]
        _242 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_235 < (uint)170000), _235, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRadius;
        _243 = WaveReadLaneFirst(_242);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        _244 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessTransition_load]
        _251 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_244 < (uint)170000), _244, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskHardness;
        _252 = WaveReadLaneFirst(_251);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        _254 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessTransition_load]
        _261 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_254 < (uint)170000), _254, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRadius;
        _262 = WaveReadLaneFirst(_261);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        _263 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessTransition_load]
        _270 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_263 < (uint)170000), _263, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskHardness;
        _271 = WaveReadLaneFirst(_270);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        _274 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessTransition_load]
        _281 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_274 < (uint)170000), _274, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.x;
        // [sem: bindlessParameters_PostProcessTransition_load]
        _282 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_274 < (uint)170000), _274, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.y;
        // [sem: bindlessParameters_PostProcessTransition_load]
        _283 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_274 < (uint)170000), _274, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.z;
        _284 = WaveReadLaneFirst(_281);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        _285 = WaveReadLaneFirst(_282);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        _286 = WaveReadLaneFirst(_283);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        _288 = (((mad(_207, _195, mad(_202, _194, (_197 * _192))) + _212) / _231) - _122) - _284;
        _290 = (((mad(_208, _195, mad(_203, _194, (_198 * _192))) + _213) / _231) - _123) - _285;
        _292 = (((mad(_209, _195, mad(_204, _194, (_199 * _192))) + _214) / _231) - _124) - _286;
        _304 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessTransition_load]
        _311 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_304 < (uint)170000), _304, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRatio;
        _312 = WaveReadLaneFirst(_311);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        _315 = (_312 * (1.0f - saturate((sqrt(((_290 * _290) + (_288 * _288)) + (_292 * _292)) - (_252 * _243)) / max(0.001f, ((1.0f - _271) * _262)))));
      } else {
        _315 = 0.0f;
      }
    } else {
      _315 = 0.0f;
    }
    _317 = (TEXCOORD.x + -0.5f) - (((mad(_141, _131, mad(_137, _130, (_133 * _129))) + _145) / _159) * 0.5f);
    _318 = TEXCOORD.y - (0.5f - (((mad(_142, _131, mad(_138, _130, (_134 * _129))) + _146) / _159) * 0.5f));
    _323 = _318 / ((abs(_317) + 1e-05f) + abs(_318));
    if (_317 < 0.0f) {
      _330 = (select((_318 >= 0.0f), 2.0f, -2.0f) - _323);
    } else {
      _330 = _323;
    }
    _335 = sqrt((_318 * _318) + (_317 * _317));
    _336 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _343 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_336 < (uint)170000), _336, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sceneDistortTexScale.x;
    // [sem: bindlessParameters_PostProcessTransition_load]
    _344 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_336 < (uint)170000), _336, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sceneDistortTexScale.y;
    _345 = WaveReadLaneFirst(_343);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _346 = WaveReadLaneFirst(_344);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _349 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _356 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_349 < (uint)170000), _349, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sceneDistortTex;
    _357 = WaveReadLaneFirst(_356);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _364 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_357 < (uint)65000), _357, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_330 * 0.5f) * _345), (_346 * _335)));
    _372 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _379 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_372 < (uint)170000), _372, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistort;
    _380 = WaveReadLaneFirst(_379);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _383 = _380 * (saturate(_335) * (1.0f - _315));
    _389 = (TEXCOORD.x - (_383 * ((_364.x * 2.0f) + -1.0f)));
    _390 = (TEXCOORD.y - (_383 * ((_364.y * 2.0f) + -1.0f)));
  } else {
    _389 = TEXCOORD.x;
    _390 = TEXCOORD.y;
  }
  _391 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessTransition_load]
  _398 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_391 < (uint)170000), _391, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePolarDistortion;
  _399 = WaveReadLaneFirst(_398);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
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
    _422 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _429 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_422 < (uint)170000), _422, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._polarDistortionTex;
    _430 = WaveReadLaneFirst(_429);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _437 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_430 < (uint)65000), _430, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_416 * 0.5f), _421));
    _443 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _450 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_443 < (uint)170000), _443, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePolarDistortion;
    _451 = WaveReadLaneFirst(_450);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _452 = _451 * saturate(_421);
    _458 = (TEXCOORD.x - (_452 * (_437.x + -0.5f)));
    _459 = (TEXCOORD.y - (_452 * (_437.y + -0.5f)));
  } else {
    _458 = TEXCOORD.x;
    _459 = TEXCOORD.y;
  }
  _462 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _467 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearWrap, float2(_389, _390));  // [sem: _3__36__0__0__g_depth_sample]
  _470 = _bufferSizeAndInvSize.x;
  _471 = _bufferSizeAndInvSize.y;
  _476 = (uint)((_470 * _389) + -0.5f);
  _477 = (uint)((_471 * _390) + -0.5f);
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
  _576 = or((_467.x < 1e-07f), (_467.x == 1.0f));
  _577 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessTransition_load]
  _584 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_577 < (uint)170000), _577, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackRatio;
  _585 = WaveReadLaneFirst(_584);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  if (!(!(_585 >= 0.001f))) {
    _588 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _595 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_588 < (uint)170000), _588, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackCenter.x;
    // [sem: bindlessParameters_PostProcessTransition_load]
    _596 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_588 < (uint)170000), _588, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackCenter.y;
    _597 = WaveReadLaneFirst(_595);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _598 = WaveReadLaneFirst(_596);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _599 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _606 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_599 < (uint)170000), _599, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassAngle;
    _607 = WaveReadLaneFirst(_606);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _608 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _615 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_608 < (uint)170000), _608, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassSize;
    _616 = WaveReadLaneFirst(_615);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _617 = max(_616, 0.01f);
    _618 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _625 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_618 < (uint)170000), _618, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassOffsetIntensity;
    _626 = WaveReadLaneFirst(_625);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _627 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _634 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_627 < (uint)170000), _627, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassColor;
    _635 = WaveReadLaneFirst(_634);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _638 = (float)((uint)((uint)(((uint)((uint)(_635)) >> 16) & 255)));
    _641 = (float)((uint)((uint)(((uint)((uint)(_635)) >> 8) & 255)));
    _643 = (float)((uint)((uint)(_635 & 255)));
    _668 = select(((_638 * 0.003921569f) < 0.04045f), (_638 * 0.000303527f), exp2(log2((_638 * 0.003717127f) + 0.052132703f) * 2.4f));
    _669 = select(((_641 * 0.003921569f) < 0.04045f), (_641 * 0.000303527f), exp2(log2((_641 * 0.003717127f) + 0.052132703f) * 2.4f));
    _670 = select(((_643 * 0.003921569f) < 0.04045f), (_643 * 0.000303527f), exp2(log2((_643 * 0.003717127f) + 0.052132703f) * 2.4f));
    _678 = ((TEXCOORD.x - min(max(_597, 0.2f), 0.8f)) * _32) / _617;
    _679 = (TEXCOORD.y - min(max(_598, 0.2f), 0.8f)) / _617;
    _680 = _607 * 6.2831855f;
    _681 = sin(_680);
    _682 = cos(_680);
    _685 = mad((-0.0f - _681), _679, (_682 * _678));
    _687 = mad(_682, _679, (_681 * _678));
    _690 = (_685 * 0.5f) + 0.5f;
    _691 = (_687 * 0.5f) + 0.5f;
    _694 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _701 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_694 < (uint)170000), _694, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassLineNoiseTex;
    _702 = WaveReadLaneFirst(_701);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _709 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_702 < (uint)65000), _702, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((TEXCOORD.x * 50.0f), (TEXCOORD.y * 50.0f)));
    _713 = (_709.x * 0.002f) + -0.0009960785f;
    _715 = (_709.y * 0.002f) + -0.0009960785f;
    _716 = _713 + _690;
    _717 = _715 + _691;
    _718 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _725 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_718 < (uint)170000), _718, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex;
    _726 = WaveReadLaneFirst(_725);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _733 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_726 < (uint)65000), _726, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2(_716, _717));
    _737 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _744 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_737 < (uint)170000), _737, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex;
    _745 = WaveReadLaneFirst(_744);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _752 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_745 < (uint)65000), _745, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticPointClamp, float2(_716, _717));
    _757 = select((((_752.w * 0.5f) + 0.5f) < _585), 0.0f, 1.0f);
    _760 = select((_585 < (_733.z * 0.5f)), 0.0f, 1.0f);
    _762 = select((_585 < 0.5f), 1.0f, 0.0f);
    _766 = frac(sin(_752.w * 12.9898f) * 43758.547f);
    _767 = _766 * 2.0f;
    _773 = (1.0f - saturate(_752.w)) * 0.1f;
    _774 = _773 * ((_767 * _766) + -1.0f);
    _775 = _773 * (_767 + -1.0f);
    _777 = rsqrt(dot(float3(_774, _775, 1.0f), float3(_774, _775, 1.0f)));  // [sem: invLength]
    _778 = _774 * _777;
    _779 = _775 * _777;
    _782 = ((_626 * 0.1f) * _760) * _766;
    // [sem: _3__36__0__0__g_sceneColor_sample]
    _789 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - (_778 * _782)), (TEXCOORD.y - (_779 * _782))));
    _802 = (((_789.x * _668) - _462.x) * _757) + _462.x;
    _803 = (((_789.y * _669) - _462.y) * _757) + _462.y;
    _804 = (((_789.z * _670) - _462.z) * _757) + _462.z;
    _805 = _757 * _760;
    _806 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _813 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_806 < (uint)170000), _806, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassParallaxIntensity;
    _814 = WaveReadLaneFirst(_813);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    if (!(!(_814 >= 1e-05f))) {
      _818 = (TEXCOORD.x * 2.0f) + -1.0f;
      _820 = 1.0f - (TEXCOORD.y * 2.0f);
      _821 = max(1e-07f, _467.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
      _823 = _invViewProjRelative[0].x;
      _824 = _invViewProjRelative[1].x;
      _825 = _invViewProjRelative[2].x;
      _826 = _invViewProjRelative[3].x;
      _828 = _invViewProjRelative[0].y;
      _829 = _invViewProjRelative[1].y;
      _830 = _invViewProjRelative[2].y;
      _831 = _invViewProjRelative[3].y;
      _833 = _invViewProjRelative[0].z;
      _834 = _invViewProjRelative[1].z;
      _835 = _invViewProjRelative[2].z;
      _836 = _invViewProjRelative[3].z;
      _838 = _invViewProjRelative[0].w;
      _839 = _invViewProjRelative[1].w;
      _840 = _invViewProjRelative[2].w;
      _841 = _invViewProjRelative[3].w;
      _857 = mad(_836, _821, mad(_831, _820, (_826 * _818))) + _841;
      _858 = (mad(_833, _821, mad(_828, _820, (_823 * _818))) + _838) / _857;
      _859 = (mad(_834, _821, mad(_829, _820, (_824 * _818))) + _839) / _857;
      _860 = (mad(_835, _821, mad(_830, _820, (_825 * _818))) + _840) / _857;
      _870 = 1.0f / (((sqrt((_687 * _687) + (_685 * _685)) + -1.0f) * 0.9f) + 1.0f);
      _875 = _814 * 0.005f;
      _877 = (_875 * _685) * _870;
      _878 = _875 * ((_870 * _687) + ((_859 * _752.w) * rsqrt(dot(float3(_858, _859, _860), float3(_858, _859, _860)))));
      _883 = sqrt(((_877 * _877) + 1.0f) + (_878 * _878));
      if (!(_883 == 0.0f)) {
        _890 = (_877 / _883);
        _891 = (_878 / _883);
        _892 = (-1.0f / _883);
      } else {
        _890 = _877;
        _891 = _878;
        _892 = -1.0f;
      }
      _896 = frac(sin(dot(float2(_690, _691), float2(41.97f, 289.13f))) * 43758.547f);
      _902 = min((int)(3), (int)(((int)(floor(sqrt(_814) * 4.0f)))));
      _903 = (int)(_902) + (int)(2);
      if ((int)_902 > (int)-2) {
        _911 = 0.0f;
        _912 = 0.0f;
        _913 = _690;
        _914 = _691;
        _915 = (1.0f - saturate(select((_733.x < 0.8f), 0.0f, 1.0f)));
        _916 = 0.0f;
        _917 = 1;
        while(true) {
          _918 = (float)((int)(_917));
          _919 = (float)((int)(_903));
          _920 = _918 / _919;
          _923 = (_920 * _890) + _690;
          _924 = (_920 * _891) + _691;
          _930 = ((-0.0f - abs(_918 - (_919 * 0.5f))) / _919) + 1.0f;
          _931 = _930 * _930;
          _933 = (_896 + -0.5f) * (_814 * _773);
          _940 = (_923 + _713) + ((_933 * _890) * _931);
          _941 = (_924 + _715) + ((_933 * _891) * _931);
          if (!or((_941 > 1.0f), or((_941 < 0.0f), or((_940 < 0.0f), (_940 > 1.0f))))) {
            _952 = WaveReadLaneFirst(_28);
            // [sem: bindlessParameters_PostProcessTransition_load]
            _959 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_952 < (uint)170000), _952, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex;
            _960 = WaveReadLaneFirst(_959);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
            _972 = ((_920 * _892) + 1.0f) - saturate(select(((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_960 < (uint)65000), _960, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticPointClamp, float2(_940, _941)))).x) < 0.8f), 0.0f, 1.0f));
            if (_972 < 0.0f) {
              _978 = saturate(_915 / max((_915 - _972), 0.0001f));  // [sem: expr_sat]
              _987 = _931 * ((_896 * 0.25f) + 0.25f);
              _992 = WaveReadLaneFirst(_28);
              // [sem: bindlessParameters_PostProcessTransition_load]
              _999 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_992 < (uint)170000), _992, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex;
              _1000 = WaveReadLaneFirst(_999);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
              _1018 = ((_978 * (_923 - _913)) + _913);
              _1019 = ((_978 * (_924 - _914)) + _914);
              _1020 = (select(((((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1000 < (uint)65000), _1000, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticPointClamp, float2((_940 + (_987 * _890)), (_941 + (_987 * _891)))))).w) * 0.5f) + 0.5f) < _585), 0.0f, 1.0f) * (((_805 + -1.0f) * _762) + 1.0f));
            } else {
              _1018 = _911;
              _1019 = _912;
              _1020 = _916;
            }
            _1021 = (int)(_917) + (int)(1);
            if ((int)_917 < (int)_903) {
              _911 = _1018;
              _912 = _1019;
              _913 = _923;
              _914 = _924;
              _915 = _972;
              _916 = _1020;
              _917 = _1021;
              continue;
            } else {
              _1024 = _1018;
              _1025 = _1019;
              _1026 = _1020;
            }
          } else {
            _1024 = _911;
            _1025 = _912;
            _1026 = _916;
          }
          _1028 = _1024;
          _1029 = _1025;
          _1030 = _1026;
          break;
        }
      } else {
        _1028 = 0.0f;
        _1029 = 0.0f;
        _1030 = 0.0f;
      }
      _1031 = _814 * _766;
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _1038 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - (_1031 * _778)), (TEXCOORD.y - (_1031 * _779))));
      _1042 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessTransition_load]
      _1049 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1042 < (uint)170000), _1042, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassSideColor;
      _1050 = WaveReadLaneFirst(_1049);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _1053 = (float)((uint)((uint)(((uint)((uint)(_1050)) >> 16) & 255)));
      _1056 = (float)((uint)((uint)(((uint)((uint)(_1050)) >> 8) & 255)));
      _1058 = (float)((uint)((uint)(_1050 & 255)));
      _1087 = saturate(_766 + 0.5f);  // [sem: expr_sat]
      _1088 = _1087 * select(((_1053 * 0.003921569f) < 0.04045f), (_1053 * 0.000303527f), exp2(log2((_1053 * 0.003717127f) + 0.052132703f) * 2.4f));
      _1089 = _1087 * select(((_1056 * 0.003921569f) < 0.04045f), (_1056 * 0.000303527f), exp2(log2((_1056 * 0.003717127f) + 0.052132703f) * 2.4f));
      _1090 = select(((_1058 * 0.003921569f) < 0.04045f), (_1058 * 0.000303527f), exp2(log2((_1058 * 0.003717127f) + 0.052132703f) * 2.4f)) * _1087;
      if (!(!(_814 <= 0.1f))) {
        _1093 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessTransition_load]
        _1100 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1093 < (uint)170000), _1093, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassParallaxIntensity;
        _1101 = WaveReadLaneFirst(_1100);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        _1102 = _1101 * 10.0f;
        _1113 = ((_1102 * (_1088 - _668)) + _668);
        _1114 = ((_1102 * (_1089 - _669)) + _669);
        _1115 = ((_1102 * (_1090 - _670)) + _670);
      } else {
        _1113 = _1088;
        _1114 = _1089;
        _1115 = _1090;
      }
      _1135 = ((((_1113 * _1038.x) - _802) * _1030) + _802);
      _1136 = ((((_1114 * _1038.y) - _803) * _1030) + _803);
      _1137 = ((((_1115 * _1038.z) - _804) * _1030) + _804);
      _1138 = (((_1028 * 2.0f) + -1.0f) * _1030);
      _1139 = (((_1029 * 2.0f) + -1.0f) * _1030);
    } else {
      _1135 = _802;
      _1136 = _803;
      _1137 = _804;
      _1138 = 0.0f;
      _1139 = 0.0f;
    }
    _1140 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1147 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1140 < (uint)170000), _1140, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackIntensity;
    _1148 = WaveReadLaneFirst(_1147);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1150 = _1148 * (_805 * _733.y);
    _1154 = _exposure0.x;
    _1155 = max(0.001f, _1154);
    _1163 = rsqrt(dot(float3(_678, _679, 1.0f), float3(_678, _679, 1.0f)));  // [sem: invLength]
    _1164 = _1163 * _678;
    _1165 = _1163 * _679;
    _1166 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1173 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1166 < (uint)170000), _1166, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassLightDir;
    _1174 = WaveReadLaneFirst(_1173);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1176 = (_1174 * 2.0f) + -1.0f;
    _1178 = rsqrt(dot(float3(_1176, _1176, 1.0f), float3(_1176, _1176, 1.0f)));  // [sem: invLength]
    _1179 = _1176 * _1178;
    _1180 = _805 * _762;
    _1182 = _778 * _1180;
    _1183 = _1180 * _779;
    _1185 = (_1180 * (_777 + -1.0f)) + 1.0f;
    _1192 = _1179 + _1164;
    _1193 = _1179 + _1165;
    _1194 = _1178 + _1163;
    _1196 = rsqrt(dot(float3(_1192, _1193, _1194), float3(_1192, _1193, _1194)));  // [sem: invLength]
    _1214 = _exposure0.x;
    _1216 = ((((lerp(_805, 1.0f, _762)) * 0.6f) * exp2(log2(1.0f - saturate(dot(float3(_1182, _1183, _1185), float3(_1164, _1165, _1163)))) * 1.2f)) * exp2(log2(saturate(dot(float3((_1182 - _1138), (_1183 - _1139), _1185), float3((_1196 * _1192), (_1196 * _1193), (_1196 * _1194))))) * 60.0f)) / max(0.001f, _1214);
    _1221 = ((((_1150 * 0.8f) / _1155) + _1135) + _1216);
    _1222 = (((_1150 / _1155) + _1136) + _1216);
    _1223 = ((((_1150 * 0.9f) / _1155) + _1137) + _1216);
  } else {
    _1221 = _462.x;
    _1222 = _462.y;
    _1223 = _462.z;
  }
  _1224 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessTransition_load]
  _1231 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1224 < (uint)170000), _1224, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameRatio;
  _1232 = WaveReadLaneFirst(_1231);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  _1233 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessTransition_load]
  _1240 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1233 < (uint)170000), _1233, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameColor;
  _1241 = WaveReadLaneFirst(_1240);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  _1250 = ((float)((uint)((uint)(((uint)((uint)(_1241)) >> 16) & 255)))) * 0.003921569f;
  _1251 = ((float)((uint)((uint)(((uint)((uint)(_1241)) >> 8) & 255)))) * 0.003921569f;
  _1252 = ((float)((uint)((uint)(_1241 & 255)))) * 0.003921569f;
  [branch]
  if (!(!(_1232 >= 0.001f))) {
    _1256 = _renderPassSelfPlayer;
    if (!(_573 == _1256)) {
      _1260 = _renderPassTest;
      if (!(_573 == _1260)) {
        _1263 = _renderPassTargetFocus;
        _1267 = select((_573 == _1263), 0.0f, 1.0f);
      } else {
        _1267 = 0.0f;
      }
    } else {
      _1267 = 0.0f;
    }
    _1268 = select(_576, 1.0f, _1267);
    _1269 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1276 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1269 < (uint)170000), _1269, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameFresnelPow;
    _1277 = WaveReadLaneFirst(_1276);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1278 = abs(_1277);
    if (!or(_576, (!(_1278 > 0.0f)))) {
      _1283 = _viewDir.x;
      _1284 = _viewDir.y;
      _1285 = _viewDir.z;
      _1293 = abs(1.0f - saturate(dot(float3((_551 * _541), (_551 * _545), (_551 * _549)), float3((-0.0f - _1283), (-0.0f - _1284), (-0.0f - _1285)))));
      _1299 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessTransition_load]
      _1306 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1299 < (uint)170000), _1299, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameFresnelIntensity;
      _1307 = WaveReadLaneFirst(_1306);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _1313 = ((saturate(_1307 * exp2(log2(select((_1277 < 0.0f), (1.0f - _1293), _1293)) * _1278)) + 0.002f) * _1268);
    } else {
      _1313 = _1268;
    }
    _1314 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1321 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1314 < (uint)170000), _1314, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameInverse;
    _1322 = WaveReadLaneFirst(_1321);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1325 = select((_1322 > 0.001f), (1.0f - _1313), _1313);
    _1330 = _exposure0.x;
    _1331 = max(0.001f, _1330);
    _1336 = ((_1325 * _1250) / _1331);
    _1337 = ((_1325 * _1251) / _1331);
    _1338 = ((_1325 * _1252) / _1331);
  } else {
    _1336 = _1221;
    _1337 = _1222;
    _1338 = _1223;
  }
  _1339 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessTransition_load]
  _1346 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1339 < (uint)170000), _1339, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineRatio;
  _1347 = WaveReadLaneFirst(_1346);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  [branch]
  if (!(!(_1347 >= 0.001f))) {
    _1351 = _459 - _93;
    _1352 = (_458 - _92) * _32;
    _1357 = _1351 / ((abs(_1352) + 1e-05f) + abs(_1351));
    if (_1352 < 0.0f) {
      _1364 = (select((_1351 >= 0.0f), 2.0f, -2.0f) - _1357);
    } else {
      _1364 = _1357;
    }
    _1367 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1374 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1367 < (uint)170000), _1367, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineRotation;
    _1375 = WaveReadLaneFirst(_1374);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1381 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1388 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1381 < (uint)170000), _1381, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineDensity;
    _1389 = WaveReadLaneFirst(_1388);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1393 = floor(max(1.0f, (_1389 * 100.0f))) * (((_1364 * 0.25f) + 0.5f) + _1375);
    _1394 = floor(_1393);
    _1408 = 0.6f - (frac(sin(_1394 * 12.9898f) * 43758.547f) * 0.6f);
    _1409 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1416 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1409 < (uint)170000), _1409, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineDensityRandom;
    _1417 = WaveReadLaneFirst(_1416);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1428 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1435 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1428 < (uint)170000), _1428, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineCenterRadius;
    _1436 = WaveReadLaneFirst(_1435);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1438 = saturate(_1408 - _1436);  // [sem: expr_sat]
    _1444 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1451 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1444 < (uint)170000), _1444, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineLengthRandom;
    _1452 = WaveReadLaneFirst(_1451);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1457 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1464 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1457 < (uint)170000), _1457, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineCenterRadius;
    _1465 = WaveReadLaneFirst(_1464);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1468 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1475 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1468 < (uint)170000), _1468, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePolarDistortion;
    _1476 = WaveReadLaneFirst(_1475);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1480 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1487 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1480 < (uint)170000), _1480, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameInverse;
    _1488 = WaveReadLaneFirst(_1487);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1490 = select((_1488 > 0.001f), 1.0f, 0.0f);
    _1492 = _exposure0.x;
    _1493 = max(0.001f, _1492);
    _1501 = _viewDir.x;
    _1502 = _viewDir.y;
    _1503 = _viewDir.z;
    _1505 = _viewPos.x;
    _1506 = _viewPos.y;
    _1507 = _viewPos.z;
    _1515 = (saturate(saturate(((((saturate(saturate(((1.0f - abs(((((((frac(sin(_1394 * 37.719f) * 43758.547f) * 2.0f) + -1.0f) * _1408) * _1417) + frac(_1393)) * 2.0f) + -1.0f)) - _1438) / max(0.0001f, (1.0f - _1438))) - (_1452 * frac(sin(_1394 * 78.233f) * 43758.547f))) * sqrt((_1352 * _1352) + (_1351 * _1351))) - _1465) * 100.0f) + 0.5f) + _1476)) * _1347) * saturate(dot(float3((_50 - _1505), (_51 - _1506), (_52 - _1507)), float3(_1501, _1502, _1503)));
    _1526 = ((_1515 * (((_1250 / _1493) * _1490) - _1336)) + _1336);
    _1527 = ((_1515 * (((_1251 / _1493) * _1490) - _1337)) + _1337);
    _1528 = ((_1515 * (((_1252 / _1493) * _1490) - _1338)) + _1338);
  } else {
    _1526 = _1336;
    _1527 = _1337;
    _1528 = _1338;
  }
  _1529 = (uint)(SV_Position.y);
  _1531 = _etcParams.y;
  if (_1531 == 1.0f) {
    _1542 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _1529, 0)))).x) & 127)))) + 0.5f);
  } else {
    _1542 = 1.0f;
  }
  _1544 = _localToneMappingParams.w;
  _1545 = (_1544 > 0.0f);
  if (_1545) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_1526, _1527, _1528));
    _1805 = _rndx_tonemapped_color.x;
    _1806 = _rndx_tonemapped_color.y;
    _1807 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _1808 = _etcParams.z;
    if (_1808 == 0.0f) {
      _1811 = _etcParams.w;
      _1813 = 1.0f - abs(_1811);
      _1817 = saturate(_1811);  // [sem: _1811_sat]
      _1818 = (_1813 * _1805) + _1817;
      _1819 = (_1813 * _1806) + _1817;
      _1820 = (_1813 * _1807) + _1817;
      _1822 = _colorGradingParams.w;
      if (_1822 > 0.0f) {
        _1825 = saturate(_1822);  // [sem: _1822_sat]
        _1842 = (((max(0.0f, (1.0f - _1818)) - _1818) * _1825) + _1818);
        _1843 = (((max(0.0f, (1.0f - _1819)) - _1819) * _1825) + _1819);
        _1844 = (((max(0.0f, (1.0f - _1820)) - _1820) * _1825) + _1820);
      } else {
        _1842 = _1818;
        _1843 = _1819;
        _1844 = _1820;
      }
      _1845 = _userImageAdjust.x;
      _1846 = _userImageAdjust.y;
      _1850 = _1846 + 1.0f;
      _1854 = _1845 + 0.5f;
      _1855 = ((_1842 + -0.5f) * _1850) + _1854;
      _1856 = ((_1843 + -0.5f) * _1850) + _1854;
      _1857 = ((_1844 + -0.5f) * _1850) + _1854;
      _1859 = _colorBlind0.x;
      _1860 = _colorBlind0.y;
      _1861 = _colorBlind0.z;
      _1863 = _colorBlind1.x;
      _1864 = _colorBlind1.y;
      _1865 = _colorBlind1.z;
      _1867 = _colorBlind2.x;
      _1868 = _colorBlind2.y;
      _1869 = _colorBlind2.z;
      _1882 = _userImageAdjust.w;
      _1887 = 2.2f / ((min(max(_1882, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1898 = exp2(log2(saturate(mad(_1861, _1857, mad(_1860, _1856, (_1859 * _1855))))) * _1887);
      _1899 = exp2(log2(saturate(mad(_1865, _1857, mad(_1864, _1856, (_1863 * _1855))))) * _1887);
      _1900 = exp2(log2(saturate(mad(_1869, _1857, mad(_1868, _1856, (_1867 * _1855))))) * _1887);
    } else {
      _1898 = _1805;
      _1899 = _1806;
      _1900 = _1807;
    }
  } else {
    _1898 = _1526;
    _1899 = _1527;
    _1900 = _1528;
  }
  if (_1531 > 1.0f) {
    _1909 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _1910 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_1531 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _1914 = saturate(1.0f - (dot(float2(_1909, _1910), float2(_1909, _1910)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _1919 = (_1914 * _1898);
    _1920 = (_1914 * _1899);
    _1921 = (_1914 * _1900);
  } else {
    _1919 = _1898;
    _1920 = _1899;
    _1921 = _1900;
  }
  _1922 = _etcParams.z;
  if (and(_1545, (_1922 > 0.0f))) {
    _1951 = select((_1919 <= 0.0031308f), (_1919 * 12.92f), (((pow(_1919, 0.41666666f)) * 1.055f) + -0.055f));
    _1952 = select((_1920 <= 0.0031308f), (_1920 * 12.92f), (((pow(_1920, 0.41666666f)) * 1.055f) + -0.055f));
    _1953 = select((_1921 <= 0.0031308f), (_1921 * 12.92f), (((pow(_1921, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1951 = _1919;
    _1952 = _1920;
    _1953 = _1921;
  }
  if (!(!(_1531 >= 1.0f))) {
    _1957 = _viewDir.w;
    _1958 = (float)((uint)((uint)(_1529)));
    if (!(_1958 < _1957)) {
      _1962 = _screenSizeAndInvSize.y;
      if (!(_1958 >= (_1962 - _1957))) {
        _1967 = _1951;
        _1968 = _1952;
        _1969 = _1953;
      } else {
        _1967 = 0.0f;
        _1968 = 0.0f;
        _1969 = 0.0f;
      }
    } else {
      _1967 = 0.0f;
      _1968 = 0.0f;
      _1969 = 0.0f;
    }
  } else {
    _1967 = _1951;
    _1968 = _1952;
    _1969 = _1953;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_1967, _1968, _1969), _sunDirection.y, _moonDirection.y);
    _1967 = _rndx_final_color.x;
    _1968 = _rndx_final_color.y;
    _1969 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _1967;
  SV_Target.y = _1968;
  SV_Target.z = _1969;
  SV_Target.w = _1542;
  return SV_Target;
}
