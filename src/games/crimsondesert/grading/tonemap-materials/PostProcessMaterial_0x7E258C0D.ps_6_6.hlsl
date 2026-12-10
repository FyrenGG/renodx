struct PostProcessTransitionStruct {
  float _ignoreTargetPosition;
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

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

Texture2D<uint4> __3__36__0__0__g_gbufferBaseColor : register(t53, space36);

Texture2D<float4> __3__36__0__0__g_gbufferNormal : register(t54, space36);

Texture2D<uint> __3__36__0__0__g_CustomRenderPassValue : register(t55, space36);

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
  int _33;
  float _40;
  float _41;
  bool _42;
  int _43;
  float _50;
  float _51;
  float _129;
  float _130;
  float _291;
  float _308;
  float _322;
  float _381;
  float _382;
  float _813;
  float _814;
  float _815;
  float _834;
  float _835;
  float _836;
  float _837;
  float _838;
  float _839;
  int _840;
  float _941;
  float _942;
  float _943;
  float _947;
  float _948;
  float _949;
  float _951;
  float _952;
  float _953;
  float _1036;
  float _1037;
  float _1038;
  float _1058;
  float _1059;
  float _1060;
  float _1061;
  float _1062;
  float _1144;
  float _1145;
  float _1146;
  bool _1189;
  float _1236;
  float _1259;
  float _1260;
  float _1261;
  float _1348;
  float _1349;
  float _1377;
  float _1419;
  float _1420;
  float _1435;
  float _1585;
  float _1600;
  float _1601;
  float _1602;
  float _1616;
  float _1821;
  float _1822;
  float _1823;
  float _1916;
  float _1917;
  float _1918;
  float _1972;
  float _1973;
  float _1974;
  float _1993;
  float _1994;
  float _1995;
  float _2025;
  float _2026;
  float _2027;
  float _2041;
  float _2042;
  float _2043;
  float _55;
  float _56;
  float _57;
  int _58;
  float _65;
  float _66;
  float _67;
  float _68;
  float _69;
  float _70;
  float _71;
  float _72;
  float _73;
  int _75;
  float _82;
  float _83;
  float _84;
  float _85;
  float _86;
  float _87;
  float _90;
  float _91;
  float _92;
  float _93;
  float _94;
  float _95;
  float _97;
  float _98;
  float _99;
  float _101;
  float _102;
  float _103;
  float _105;
  float _106;
  float _107;
  float _109;
  float _110;
  float _111;
  float _123;
  float _131;
  float _132;
  int _133;
  float _140;
  float _141;
  int _144;
  float _151;
  float _152;
  int _155;
  float _162;
  float _163;
  int _164;
  float _171;
  float _172;
  int _174;
  float _181;
  float _182;
  int _183;
  float _190;
  float _191;
  int _196;
  float _203;
  float _204;
  float _205;
  float _206;
  float _207;
  float _208;
  float _212;
  float _213;
  float _223;
  float _225;
  float _226;
  float _228;
  float _229;
  float _230;
  float _231;
  float _233;
  float _234;
  float _235;
  float _236;
  float _238;
  float _239;
  float _240;
  float _241;
  float _243;
  float _244;
  float _245;
  float _246;
  float _262;
  int _266;
  float _273;
  float _274;
  float _275;
  float _276;
  float _277;
  float _278;
  float _280;
  float _282;
  float _284;
  int _297;
  float _304;
  float _305;
  float _309;
  float _310;
  float _315;
  float _327;
  int _328;
  float _335;
  float _336;
  float _337;
  float _338;
  int _341;
  int _348;
  int _349;
  float4 _356;
  int _364;
  float _371;
  float _372;
  float _375;
  float4 _385;
  float _390;
  float _393;
  float _394;
  uint _399;
  uint _400;
  uint4 _402;
  float4 _405;
  float _423;
  float _424;
  float _425;
  float _427;
  float _428;
  float _429;
  float _430;
  float _433;
  float _434;
  float _437;
  float _438;
  float _442;
  float _444;
  float _445;
  float _446;
  float _447;
  float _449;
  float _452;
  float _453;
  float _454;
  float _455;
  float _464;
  float _468;
  float _472;
  float _474;
  uint2 _479;
  int _496;
  bool _499;
  int _500;
  float _507;
  float _508;
  int _511;
  float _518;
  float _519;
  float _520;
  float _521;
  int _522;
  float _529;
  float _530;
  int _531;
  float _538;
  float _539;
  float _540;
  int _541;
  float _548;
  float _549;
  int _550;
  int _557;
  int _558;
  float _561;
  float _564;
  float _566;
  float _591;
  float _592;
  float _593;
  float _601;
  float _602;
  float _603;
  float _604;
  float _605;
  float _608;
  float _610;
  float _613;
  float _614;
  int _617;
  int _624;
  int _625;
  float4 _632;
  float _636;
  float _638;
  float _639;
  float _640;
  int _641;
  int _648;
  int _649;
  float4 _656;
  int _660;
  int _667;
  int _668;
  float4 _675;
  float _680;
  float _683;
  float _685;
  float _689;
  float _690;
  float _696;
  float _697;
  float _698;
  float _700;
  float _701;
  float _702;
  float _705;
  float4 _712;
  float _725;
  float _726;
  float _727;
  float _728;
  int _729;
  float _736;
  float _737;
  float _741;
  float _743;
  float _744;
  float _746;
  float _747;
  float _748;
  float _749;
  float _751;
  float _752;
  float _753;
  float _754;
  float _756;
  float _757;
  float _758;
  float _759;
  float _761;
  float _762;
  float _763;
  float _764;
  float _780;
  float _781;
  float _782;
  float _783;
  float _793;
  float _798;
  float _800;
  float _801;
  float _806;
  float _819;
  int _825;
  int _826;
  float _841;
  float _842;
  float _843;
  float _846;
  float _847;
  float _853;
  float _854;
  float _856;
  float _863;
  float _864;
  int _875;
  int _882;
  int _883;
  float _895;
  float _901;
  float _910;
  int _915;
  int _922;
  int _923;
  int _944;
  float _954;
  float4 _961;
  int _965;
  int _972;
  int _973;
  float _976;
  float _979;
  float _981;
  float _1010;
  float _1011;
  float _1012;
  float _1013;
  int _1016;
  float _1023;
  float _1024;
  float _1025;
  int _1063;
  float _1070;
  float _1071;
  float _1073;
  float _1077;
  float _1078;
  float _1086;
  float _1087;
  float _1088;
  int _1089;
  float _1096;
  float _1097;
  float _1099;
  float _1101;
  float _1102;
  float _1103;
  float _1105;
  float _1106;
  float _1108;
  float _1115;
  float _1116;
  float _1117;
  float _1119;
  float _1137;
  float _1139;
  int _1147;
  float _1154;
  float _1155;
  int _1156;
  int _1163;
  int _1164;
  float _1173;
  float _1174;
  float _1175;
  int _1179;
  int _1183;
  int _1186;
  float _1191;
  int _1192;
  float _1199;
  float _1200;
  float _1201;
  float _1206;
  float _1207;
  float _1208;
  float _1216;
  int _1222;
  float _1229;
  float _1230;
  int _1237;
  float _1244;
  float _1245;
  float _1248;
  float _1253;
  float _1254;
  int _1262;
  float _1269;
  float _1270;
  float _1274;
  float _1275;
  float _1276;
  int _1277;
  float _1284;
  float _1285;
  float _1286;
  float _1287;
  float _1288;
  float _1289;
  float _1290;
  float _1291;
  float _1292;
  int _1294;
  float _1301;
  float _1302;
  float _1303;
  float _1304;
  float _1305;
  float _1306;
  float _1309;
  float _1310;
  float _1311;
  float _1312;
  float _1313;
  float _1314;
  float _1316;
  float _1317;
  float _1318;
  float _1320;
  float _1321;
  float _1322;
  float _1324;
  float _1325;
  float _1326;
  float _1328;
  float _1329;
  float _1330;
  float _1342;
  float _1350;
  float _1351;
  int _1352;
  float _1359;
  float _1360;
  float _1364;
  float _1365;
  float _1370;
  float _1382;
  int _1383;
  int _1390;
  int _1391;
  float4 _1398;
  int _1404;
  float _1411;
  float _1412;
  float _1413;
  float _1422;
  float _1423;
  float _1428;
  int _1438;
  float _1445;
  float _1446;
  int _1452;
  float _1459;
  float _1460;
  float _1464;
  float _1465;
  float _1479;
  int _1480;
  float _1487;
  float _1488;
  int _1499;
  float _1506;
  float _1507;
  float _1509;
  int _1515;
  float _1522;
  float _1523;
  int _1528;
  float _1535;
  float _1536;
  int _1539;
  float _1546;
  float _1547;
  int _1551;
  float _1558;
  float _1559;
  float _1561;
  float _1563;
  float _1564;
  float _1573;
  float _1574;
  float _1575;
  float _1577;
  float _1578;
  float _1579;
  float _1589;
  uint _1603;
  float _1605;
  float _1618;
  bool _1619;
  float _1622;
  float _1624;
  float _1625;
  float _1648;
  float _1649;
  float _1650;
  float _1652;
  float _1653;
  float _1654;
  float _1656;
  float _1657;
  float _1658;
  float _1674;
  float _1675;
  float _1676;
  float _1677;
  float _1678;
  float _1685;
  float _1686;
  float _1687;
  float _1706;
  float _1707;
  float _1708;
  float _1709;
  float _1710;
  float _1711;
  float _1712;
  float _1713;
  float _1714;
  float _1760;
  float _1761;
  float _1762;
  float _1763;
  float _1764;
  float _1765;
  float _1766;
  float _1768;
  int _1770;
  float _1774;
  float _1783;
  float _1784;
  float _1785;
  float _1786;
  float _1792;
  float _1795;
  float _1802;
  float _1803;
  float _1804;
  float _1833;
  float _1858;
  float _1859;
  float _1860;
  float _1879;
  float _1880;
  float _1881;
  float _1882;
  float _1885;
  float _1887;
  float _1891;
  float _1892;
  float _1893;
  float _1894;
  float _1896;
  float _1899;
  float _1919;
  float _1920;
  float _1924;
  float _1928;
  float _1929;
  float _1930;
  float _1931;
  float _1933;
  float _1934;
  float _1935;
  float _1937;
  float _1938;
  float _1939;
  float _1941;
  float _1942;
  float _1943;
  float _1956;
  float _1961;
  float _1983;
  float _1984;
  float _1988;
  float _1996;
  float _2031;
  float _2032;
  float _2036;
  int __loop_jump_target = -1;
  _28 = _materialIndex;
  _30 = _screenSizeAndInvSize.x;
  _31 = _screenSizeAndInvSize.y;
  _32 = _30 / _31;
  _33 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessTransition_load]
  _40 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_33 < (uint)170000), _33, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._ignoreTargetPosition;
  _41 = WaveReadLaneFirst(_40);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  _42 = !(_41 == 0.0f);
  _43 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessTransition_load]
  _50 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_43 < (uint)170000), _43, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistort;
  _51 = WaveReadLaneFirst(_50);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  [branch]
  if (!(!(_51 >= 0.001f))) {
    _55 = _targetFocusPosition.x;
    _56 = _targetFocusPosition.y;
    _57 = _targetFocusPosition.z;
    _58 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _65 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_58 < (uint)170000), _58, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.x;
    // [sem: bindlessParameters_PostProcessTransition_load]
    _66 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_58 < (uint)170000), _58, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.y;
    // [sem: bindlessParameters_PostProcessTransition_load]
    _67 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_58 < (uint)170000), _58, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.z;
    _68 = WaveReadLaneFirst(_65);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _69 = WaveReadLaneFirst(_66);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _70 = WaveReadLaneFirst(_67);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _71 = _68 + _55;
    _72 = _69 + _56;
    _73 = _70 + _57;
    if (_42) {
      _75 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessTransition_load]
      _82 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_75 < (uint)170000), _75, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.x;
      // [sem: bindlessParameters_PostProcessTransition_load]
      _83 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_75 < (uint)170000), _75, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.y;
      // [sem: bindlessParameters_PostProcessTransition_load]
      _84 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_75 < (uint)170000), _75, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.z;
      _85 = WaveReadLaneFirst(_82);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _86 = WaveReadLaneFirst(_83);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _87 = WaveReadLaneFirst(_84);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _129 = _85;
      _130 = _86;
    } else {
      _90 = _viewPos.x;
      _91 = _viewPos.y;
      _92 = _viewPos.z;
      _93 = _71 - _90;
      _94 = _72 - _91;
      _95 = _73 - _92;
      _97 = _viewProjRelative[0].x;
      _98 = _viewProjRelative[1].x;
      _99 = _viewProjRelative[3].x;
      _101 = _viewProjRelative[0].y;
      _102 = _viewProjRelative[1].y;
      _103 = _viewProjRelative[3].y;
      _105 = _viewProjRelative[0].z;
      _106 = _viewProjRelative[1].z;
      _107 = _viewProjRelative[3].z;
      _109 = _viewProjRelative[0].w;
      _110 = _viewProjRelative[1].w;
      _111 = _viewProjRelative[3].w;
      _123 = mad(_107, _95, mad(_103, _94, (_99 * _93))) + _111;
      _129 = (((mad(_105, _95, mad(_101, _94, (_97 * _93))) + _109) / _123) * 0.5f);
      _130 = (((mad(_106, _95, mad(_102, _94, (_98 * _93))) + _110) / _123) * -0.5f);
    }
    _131 = _130 + 0.5f;
    _132 = _129 + 0.5f;
    _133 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _140 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_133 < (uint)170000), _133, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRatio;
    _141 = WaveReadLaneFirst(_140);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    if (!(!(_141 >= 0.001f))) {
      _144 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessTransition_load]
      _151 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_144 < (uint)170000), _144, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRadius;
      _152 = WaveReadLaneFirst(_151);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      [branch]
      if (!(!(_152 >= 0.001f))) {
        _155 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessTransition_load]
        _162 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_155 < (uint)170000), _155, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRadius;
        _163 = WaveReadLaneFirst(_162);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        _164 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessTransition_load]
        _171 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_164 < (uint)170000), _164, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskHardness;
        _172 = WaveReadLaneFirst(_171);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        _174 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessTransition_load]
        _181 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_174 < (uint)170000), _174, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRadius;
        _182 = WaveReadLaneFirst(_181);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        _183 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessTransition_load]
        _190 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_183 < (uint)170000), _183, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskHardness;
        _191 = WaveReadLaneFirst(_190);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        [branch]
        if (_42) {
          _196 = WaveReadLaneFirst(_28);
          // [sem: bindlessParameters_PostProcessTransition_load]
          _203 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_196 < (uint)170000), _196, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.x;
          // [sem: bindlessParameters_PostProcessTransition_load]
          _204 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_196 < (uint)170000), _196, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.y;
          // [sem: bindlessParameters_PostProcessTransition_load]
          _205 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_196 < (uint)170000), _196, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.z;
          _206 = WaveReadLaneFirst(_203);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
          _207 = WaveReadLaneFirst(_204);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
          _208 = WaveReadLaneFirst(_205);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
          _212 = (TEXCOORD.y - _131) - _207;
          _213 = ((TEXCOORD.x - _132) - _206) * _32;
          _291 = ((_213 * _213) + (_212 * _212));
        } else {
          _223 = (TEXCOORD.x * 2.0f) + -1.0f;
          _225 = 1.0f - (TEXCOORD.y * 2.0f);
          _226 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
          _228 = _invViewProj[0].x;
          _229 = _invViewProj[1].x;
          _230 = _invViewProj[2].x;
          _231 = _invViewProj[3].x;
          _233 = _invViewProj[0].y;
          _234 = _invViewProj[1].y;
          _235 = _invViewProj[2].y;
          _236 = _invViewProj[3].y;
          _238 = _invViewProj[0].z;
          _239 = _invViewProj[1].z;
          _240 = _invViewProj[2].z;
          _241 = _invViewProj[3].z;
          _243 = _invViewProj[0].w;
          _244 = _invViewProj[1].w;
          _245 = _invViewProj[2].w;
          _246 = _invViewProj[3].w;
          _262 = mad(_241, _226, mad(_236, _225, (_231 * _223))) + _246;
          _266 = WaveReadLaneFirst(_28);
          // [sem: bindlessParameters_PostProcessTransition_load]
          _273 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_266 < (uint)170000), _266, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.x;
          // [sem: bindlessParameters_PostProcessTransition_load]
          _274 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_266 < (uint)170000), _266, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.y;
          // [sem: bindlessParameters_PostProcessTransition_load]
          _275 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_266 < (uint)170000), _266, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.z;
          _276 = WaveReadLaneFirst(_273);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
          _277 = WaveReadLaneFirst(_274);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
          _278 = WaveReadLaneFirst(_275);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
          _280 = (((mad(_238, _226, mad(_233, _225, (_228 * _223))) + _243) / _262) - _71) - _276;
          _282 = (((mad(_239, _226, mad(_234, _225, (_229 * _223))) + _244) / _262) - _72) - _277;
          _284 = (((mad(_240, _226, mad(_235, _225, (_230 * _223))) + _245) / _262) - _73) - _278;
          _291 = (((_282 * _282) + (_280 * _280)) + (_284 * _284));
        }
        _297 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessTransition_load]
        _304 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_297 < (uint)170000), _297, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRatio;
        _305 = WaveReadLaneFirst(_304);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        _308 = (_305 * (1.0f - saturate((sqrt(_291) - (_172 * _163)) / max(0.001f, ((1.0f - _191) * _182)))));
      } else {
        _308 = 0.0f;
      }
    } else {
      _308 = 0.0f;
    }
    _309 = TEXCOORD.x - _132;
    _310 = TEXCOORD.y - _131;
    _315 = _310 / ((abs(_309) + 1e-05f) + abs(_310));
    if (_309 < 0.0f) {
      _322 = (select((_310 >= 0.0f), 2.0f, -2.0f) - _315);
    } else {
      _322 = _315;
    }
    _327 = sqrt((_310 * _310) + (_309 * _309));
    _328 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _335 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_328 < (uint)170000), _328, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sceneDistortTexScale.x;
    // [sem: bindlessParameters_PostProcessTransition_load]
    _336 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_328 < (uint)170000), _328, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sceneDistortTexScale.y;
    _337 = WaveReadLaneFirst(_335);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _338 = WaveReadLaneFirst(_336);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _341 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _348 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_341 < (uint)170000), _341, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sceneDistortTex;
    _349 = WaveReadLaneFirst(_348);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _356 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_349 < (uint)65000), _349, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_322 * 0.5f) * _337), (_338 * _327)));
    _364 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _371 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_364 < (uint)170000), _364, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistort;
    _372 = WaveReadLaneFirst(_371);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _375 = _372 * (saturate(_327) * (1.0f - _308));
    _381 = (TEXCOORD.x - (_375 * ((_356.x * 2.0f) + -1.0f)));
    _382 = (TEXCOORD.y - (_375 * ((_356.y * 2.0f) + -1.0f)));
  } else {
    _381 = TEXCOORD.x;
    _382 = TEXCOORD.y;
  }
  _385 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _390 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearWrap, float2(_381, _382));  // [sem: _3__36__0__0__g_depth_sample]
  _393 = _bufferSizeAndInvSize.x;
  _394 = _bufferSizeAndInvSize.y;
  _399 = (uint)((_393 * _381) + -0.5f);
  _400 = (uint)((_394 * _382) + -0.5f);
  _402 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_399, _400, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
  _405 = __3__36__0__0__g_gbufferNormal.Load(int3(_399, _400, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _423 = (saturate(_405.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _424 = (saturate(_405.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _425 = (saturate(_405.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _427 = rsqrt(dot(float3(_423, _424, _425), float3(_423, _424, _425)));  // [sem: invLength]
  _428 = _427 * _423;
  _429 = _427 * _424;
  _430 = _425 * _427;
  _433 = (((float)((uint)((uint)(((uint)((uint)(_402.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _434 = (((float)((uint)((uint)(_402.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _437 = (_433 + _434) * 0.5f;
  _438 = (_433 - _434) * 0.5f;
  _442 = (1.0f - abs(_437)) - abs(_438);
  _444 = rsqrt(dot(float3(_437, _438, _442), float3(_437, _438, _442)));  // [sem: invLength]
  _445 = _444 * _437;
  _446 = _444 * _438;
  _447 = _444 * _442;
  _449 = select((_430 >= 0.0f), 1.0f, -1.0f);
  _452 = -0.0f - (1.0f / (_449 + _430));
  _453 = _429 * _452;
  _454 = _453 * _428;
  _455 = _449 * _428;
  _464 = mad(_447, _428, mad(_446, _454, ((((_455 * _428) * _452) + 1.0f) * _445)));
  _468 = mad(_447, _429, mad(_446, (_449 + (_453 * _429)), ((_445 * _449) * _454)));
  _472 = mad(_447, _430, mad(_446, (-0.0f - _429), (-0.0f - (_455 * _445))));
  _474 = rsqrt(dot(float3(_464, _468, _472), float3(_464, _468, _472)));  // [sem: invLength]
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_479.x, _479.y);
  _496 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_479.x))))))) + 0.5f) * _381)), ((int)((((float)((int)((int)((float)((int)((int)(_479.y))))))) + 0.5f) * _382)), 0)))).x) & 255;
  _499 = or((_390.x < 1e-07f), (_390.x == 1.0f));
  _500 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessTransition_load]
  _507 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_500 < (uint)170000), _500, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackRatio;
  _508 = WaveReadLaneFirst(_507);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  if (!(!(_508 >= 0.001f))) {
    _511 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _518 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_511 < (uint)170000), _511, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackCenter.x;
    // [sem: bindlessParameters_PostProcessTransition_load]
    _519 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_511 < (uint)170000), _511, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackCenter.y;
    _520 = WaveReadLaneFirst(_518);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _521 = WaveReadLaneFirst(_519);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _522 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _529 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_522 < (uint)170000), _522, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassAngle;
    _530 = WaveReadLaneFirst(_529);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _531 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _538 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_531 < (uint)170000), _531, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassSize;
    _539 = WaveReadLaneFirst(_538);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _540 = max(_539, 0.01f);
    _541 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _548 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_541 < (uint)170000), _541, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassOffsetIntensity;
    _549 = WaveReadLaneFirst(_548);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _550 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _557 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_550 < (uint)170000), _550, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassColor;
    _558 = WaveReadLaneFirst(_557);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _561 = (float)((uint)((uint)(((uint)((uint)(_558)) >> 16) & 255)));
    _564 = (float)((uint)((uint)(((uint)((uint)(_558)) >> 8) & 255)));
    _566 = (float)((uint)((uint)(_558 & 255)));
    _591 = select(((_561 * 0.003921569f) < 0.04045f), (_561 * 0.000303527f), exp2(log2((_561 * 0.003717127f) + 0.052132703f) * 2.4f));
    _592 = select(((_564 * 0.003921569f) < 0.04045f), (_564 * 0.000303527f), exp2(log2((_564 * 0.003717127f) + 0.052132703f) * 2.4f));
    _593 = select(((_566 * 0.003921569f) < 0.04045f), (_566 * 0.000303527f), exp2(log2((_566 * 0.003717127f) + 0.052132703f) * 2.4f));
    _601 = ((TEXCOORD.x - min(max(_520, 0.2f), 0.8f)) * _32) / _540;
    _602 = (TEXCOORD.y - min(max(_521, 0.2f), 0.8f)) / _540;
    _603 = _530 * 6.2831855f;
    _604 = sin(_603);
    _605 = cos(_603);
    _608 = mad((-0.0f - _604), _602, (_605 * _601));
    _610 = mad(_605, _602, (_604 * _601));
    _613 = (_608 * 0.5f) + 0.5f;
    _614 = (_610 * 0.5f) + 0.5f;
    _617 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _624 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_617 < (uint)170000), _617, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassLineNoiseTex;
    _625 = WaveReadLaneFirst(_624);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _632 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_625 < (uint)65000), _625, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((TEXCOORD.x * 50.0f), (TEXCOORD.y * 50.0f)));
    _636 = (_632.x * 0.002f) + -0.0009960785f;
    _638 = (_632.y * 0.002f) + -0.0009960785f;
    _639 = _636 + _613;
    _640 = _638 + _614;
    _641 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _648 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_641 < (uint)170000), _641, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex;
    _649 = WaveReadLaneFirst(_648);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _656 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_649 < (uint)65000), _649, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2(_639, _640));
    _660 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _667 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_660 < (uint)170000), _660, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex;
    _668 = WaveReadLaneFirst(_667);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _675 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_668 < (uint)65000), _668, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticPointClamp, float2(_639, _640));
    _680 = select((((_675.w * 0.5f) + 0.5f) < _508), 0.0f, 1.0f);
    _683 = select((_508 < (_656.z * 0.5f)), 0.0f, 1.0f);
    _685 = select((_508 < 0.5f), 1.0f, 0.0f);
    _689 = frac(sin(_675.w * 12.9898f) * 43758.547f);
    _690 = _689 * 2.0f;
    _696 = (1.0f - saturate(_675.w)) * 0.1f;
    _697 = _696 * ((_690 * _689) + -1.0f);
    _698 = _696 * (_690 + -1.0f);
    _700 = rsqrt(dot(float3(_697, _698, 1.0f), float3(_697, _698, 1.0f)));  // [sem: invLength]
    _701 = _697 * _700;
    _702 = _698 * _700;
    _705 = ((_549 * 0.1f) * _683) * _689;
    // [sem: _3__36__0__0__g_sceneColor_sample]
    _712 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - (_701 * _705)), (TEXCOORD.y - (_702 * _705))));
    _725 = (((_712.x * _591) - _385.x) * _680) + _385.x;
    _726 = (((_712.y * _592) - _385.y) * _680) + _385.y;
    _727 = (((_712.z * _593) - _385.z) * _680) + _385.z;
    _728 = _680 * _683;
    _729 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _736 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_729 < (uint)170000), _729, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassParallaxIntensity;
    _737 = WaveReadLaneFirst(_736);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    if (!(!(_737 >= 1e-05f))) {
      _741 = (TEXCOORD.x * 2.0f) + -1.0f;
      _743 = 1.0f - (TEXCOORD.y * 2.0f);
      _744 = max(1e-07f, _390.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
      _746 = _invViewProjRelative[0].x;
      _747 = _invViewProjRelative[1].x;
      _748 = _invViewProjRelative[2].x;
      _749 = _invViewProjRelative[3].x;
      _751 = _invViewProjRelative[0].y;
      _752 = _invViewProjRelative[1].y;
      _753 = _invViewProjRelative[2].y;
      _754 = _invViewProjRelative[3].y;
      _756 = _invViewProjRelative[0].z;
      _757 = _invViewProjRelative[1].z;
      _758 = _invViewProjRelative[2].z;
      _759 = _invViewProjRelative[3].z;
      _761 = _invViewProjRelative[0].w;
      _762 = _invViewProjRelative[1].w;
      _763 = _invViewProjRelative[2].w;
      _764 = _invViewProjRelative[3].w;
      _780 = mad(_759, _744, mad(_754, _743, (_749 * _741))) + _764;
      _781 = (mad(_756, _744, mad(_751, _743, (_746 * _741))) + _761) / _780;
      _782 = (mad(_757, _744, mad(_752, _743, (_747 * _741))) + _762) / _780;
      _783 = (mad(_758, _744, mad(_753, _743, (_748 * _741))) + _763) / _780;
      _793 = 1.0f / (((sqrt((_610 * _610) + (_608 * _608)) + -1.0f) * 0.9f) + 1.0f);
      _798 = _737 * 0.005f;
      _800 = (_798 * _608) * _793;
      _801 = _798 * ((_793 * _610) + ((_782 * _675.w) * rsqrt(dot(float3(_781, _782, _783), float3(_781, _782, _783)))));
      _806 = sqrt(((_800 * _800) + 1.0f) + (_801 * _801));
      if (!(_806 == 0.0f)) {
        _813 = (_800 / _806);
        _814 = (_801 / _806);
        _815 = (-1.0f / _806);
      } else {
        _813 = _800;
        _814 = _801;
        _815 = -1.0f;
      }
      _819 = frac(sin(dot(float2(_613, _614), float2(41.97f, 289.13f))) * 43758.547f);
      _825 = min((int)(3), (int)(((int)(floor(sqrt(_737) * 4.0f)))));
      _826 = (int)(_825) + (int)(2);
      if ((int)_825 > (int)-2) {
        _834 = 0.0f;
        _835 = 0.0f;
        _836 = _613;
        _837 = _614;
        _838 = (1.0f - saturate(select((_656.x < 0.8f), 0.0f, 1.0f)));
        _839 = 0.0f;
        _840 = 1;
        while(true) {
          _841 = (float)((int)(_840));
          _842 = (float)((int)(_826));
          _843 = _841 / _842;
          _846 = (_843 * _813) + _613;
          _847 = (_843 * _814) + _614;
          _853 = ((-0.0f - abs(_841 - (_842 * 0.5f))) / _842) + 1.0f;
          _854 = _853 * _853;
          _856 = (_819 + -0.5f) * (_737 * _696);
          _863 = (_846 + _636) + ((_856 * _813) * _854);
          _864 = (_847 + _638) + ((_856 * _814) * _854);
          if (!or((_864 > 1.0f), or((_864 < 0.0f), or((_863 < 0.0f), (_863 > 1.0f))))) {
            _875 = WaveReadLaneFirst(_28);
            // [sem: bindlessParameters_PostProcessTransition_load]
            _882 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_875 < (uint)170000), _875, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex;
            _883 = WaveReadLaneFirst(_882);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
            _895 = ((_843 * _815) + 1.0f) - saturate(select(((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_883 < (uint)65000), _883, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticPointClamp, float2(_863, _864)))).x) < 0.8f), 0.0f, 1.0f));
            if (_895 < 0.0f) {
              _901 = saturate(_838 / max((_838 - _895), 0.0001f));  // [sem: expr_sat]
              _910 = _854 * ((_819 * 0.25f) + 0.25f);
              _915 = WaveReadLaneFirst(_28);
              // [sem: bindlessParameters_PostProcessTransition_load]
              _922 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_915 < (uint)170000), _915, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex;
              _923 = WaveReadLaneFirst(_922);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
              _941 = ((_901 * (_846 - _836)) + _836);
              _942 = ((_901 * (_847 - _837)) + _837);
              _943 = (select(((((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_923 < (uint)65000), _923, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticPointClamp, float2((_863 + (_910 * _813)), (_864 + (_910 * _814)))))).w) * 0.5f) + 0.5f) < _508), 0.0f, 1.0f) * (((_728 + -1.0f) * _685) + 1.0f));
            } else {
              _941 = _834;
              _942 = _835;
              _943 = _839;
            }
            _944 = (int)(_840) + (int)(1);
            if ((int)_840 < (int)_826) {
              _834 = _941;
              _835 = _942;
              _836 = _846;
              _837 = _847;
              _838 = _895;
              _839 = _943;
              _840 = _944;
              continue;
            } else {
              _947 = _941;
              _948 = _942;
              _949 = _943;
            }
          } else {
            _947 = _834;
            _948 = _835;
            _949 = _839;
          }
          _951 = _947;
          _952 = _948;
          _953 = _949;
          break;
        }
      } else {
        _951 = 0.0f;
        _952 = 0.0f;
        _953 = 0.0f;
      }
      _954 = _737 * _689;
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _961 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - (_954 * _701)), (TEXCOORD.y - (_954 * _702))));
      _965 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessTransition_load]
      _972 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_965 < (uint)170000), _965, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassSideColor;
      _973 = WaveReadLaneFirst(_972);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _976 = (float)((uint)((uint)(((uint)((uint)(_973)) >> 16) & 255)));
      _979 = (float)((uint)((uint)(((uint)((uint)(_973)) >> 8) & 255)));
      _981 = (float)((uint)((uint)(_973 & 255)));
      _1010 = saturate(_689 + 0.5f);  // [sem: expr_sat]
      _1011 = _1010 * select(((_976 * 0.003921569f) < 0.04045f), (_976 * 0.000303527f), exp2(log2((_976 * 0.003717127f) + 0.052132703f) * 2.4f));
      _1012 = _1010 * select(((_979 * 0.003921569f) < 0.04045f), (_979 * 0.000303527f), exp2(log2((_979 * 0.003717127f) + 0.052132703f) * 2.4f));
      _1013 = select(((_981 * 0.003921569f) < 0.04045f), (_981 * 0.000303527f), exp2(log2((_981 * 0.003717127f) + 0.052132703f) * 2.4f)) * _1010;
      if (!(!(_737 <= 0.1f))) {
        _1016 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessTransition_load]
        _1023 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1016 < (uint)170000), _1016, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassParallaxIntensity;
        _1024 = WaveReadLaneFirst(_1023);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        _1025 = _1024 * 10.0f;
        _1036 = ((_1025 * (_1011 - _591)) + _591);
        _1037 = ((_1025 * (_1012 - _592)) + _592);
        _1038 = ((_1025 * (_1013 - _593)) + _593);
      } else {
        _1036 = _1011;
        _1037 = _1012;
        _1038 = _1013;
      }
      _1058 = ((((_1036 * _961.x) - _725) * _953) + _725);
      _1059 = ((((_1037 * _961.y) - _726) * _953) + _726);
      _1060 = ((((_1038 * _961.z) - _727) * _953) + _727);
      _1061 = (((_951 * 2.0f) + -1.0f) * _953);
      _1062 = (((_952 * 2.0f) + -1.0f) * _953);
    } else {
      _1058 = _725;
      _1059 = _726;
      _1060 = _727;
      _1061 = 0.0f;
      _1062 = 0.0f;
    }
    _1063 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1070 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1063 < (uint)170000), _1063, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackIntensity;
    _1071 = WaveReadLaneFirst(_1070);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1073 = _1071 * (_728 * _656.y);
    _1077 = _exposure0.x;
    _1078 = max(0.001f, _1077);
    _1086 = rsqrt(dot(float3(_601, _602, 1.0f), float3(_601, _602, 1.0f)));  // [sem: invLength]
    _1087 = _1086 * _601;
    _1088 = _1086 * _602;
    _1089 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1096 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1089 < (uint)170000), _1089, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassLightDir;
    _1097 = WaveReadLaneFirst(_1096);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1099 = (_1097 * 2.0f) + -1.0f;
    _1101 = rsqrt(dot(float3(_1099, _1099, 1.0f), float3(_1099, _1099, 1.0f)));  // [sem: invLength]
    _1102 = _1099 * _1101;
    _1103 = _728 * _685;
    _1105 = _701 * _1103;
    _1106 = _1103 * _702;
    _1108 = (_1103 * (_700 + -1.0f)) + 1.0f;
    _1115 = _1102 + _1087;
    _1116 = _1102 + _1088;
    _1117 = _1101 + _1086;
    _1119 = rsqrt(dot(float3(_1115, _1116, _1117), float3(_1115, _1116, _1117)));  // [sem: invLength]
    _1137 = _exposure0.x;
    _1139 = ((((lerp(_728, 1.0f, _685)) * 0.6f) * exp2(log2(1.0f - saturate(dot(float3(_1105, _1106, _1108), float3(_1087, _1088, _1086)))) * 1.2f)) * exp2(log2(saturate(dot(float3((_1105 - _1061), (_1106 - _1062), _1108), float3((_1119 * _1115), (_1119 * _1116), (_1119 * _1117))))) * 60.0f)) / max(0.001f, _1137);
    _1144 = ((((_1073 * 0.8f) / _1078) + _1058) + _1139);
    _1145 = (((_1073 / _1078) + _1059) + _1139);
    _1146 = ((((_1073 * 0.9f) / _1078) + _1060) + _1139);
  } else {
    _1144 = _385.x;
    _1145 = _385.y;
    _1146 = _385.z;
  }
  _1147 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessTransition_load]
  _1154 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1147 < (uint)170000), _1147, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameRatio;
  _1155 = WaveReadLaneFirst(_1154);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  _1156 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessTransition_load]
  _1163 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1156 < (uint)170000), _1156, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameColor;
  _1164 = WaveReadLaneFirst(_1163);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  _1173 = ((float)((uint)((uint)(((uint)((uint)(_1164)) >> 16) & 255)))) * 0.003921569f;
  _1174 = ((float)((uint)((uint)(((uint)((uint)(_1164)) >> 8) & 255)))) * 0.003921569f;
  _1175 = ((float)((uint)((uint)(_1164 & 255)))) * 0.003921569f;
  [branch]
  if (!(!(_1155 >= 0.001f))) {
    _1179 = _renderPassSelfPlayer;
    if (!(_496 == _1179)) {
      _1183 = _renderPassTest;
      if (!(_496 == _1183)) {
        _1186 = _renderPassTargetFocus;
        _1189 = (_496 == _1186);
      } else {
        _1189 = true;
      }
    } else {
      _1189 = true;
    }
    _1191 = select(_499, 1.0f, select(_1189, 0.0f, 1.0f));
    _1192 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1199 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1192 < (uint)170000), _1192, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameFresnelPow;
    _1200 = WaveReadLaneFirst(_1199);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1201 = abs(_1200);
    if (!or(_499, (!(_1201 > 0.0f)))) {
      _1206 = _viewDir.x;
      _1207 = _viewDir.y;
      _1208 = _viewDir.z;
      _1216 = abs(1.0f - saturate(dot(float3((_474 * _464), (_474 * _468), (_474 * _472)), float3((-0.0f - _1206), (-0.0f - _1207), (-0.0f - _1208)))));
      _1222 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessTransition_load]
      _1229 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1222 < (uint)170000), _1222, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameFresnelIntensity;
      _1230 = WaveReadLaneFirst(_1229);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _1236 = ((saturate(_1230 * exp2(log2(select((_1200 < 0.0f), (1.0f - _1216), _1216)) * _1201)) + 0.002f) * _1191);
    } else {
      _1236 = _1191;
    }
    _1237 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1244 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1237 < (uint)170000), _1237, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameInverse;
    _1245 = WaveReadLaneFirst(_1244);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1248 = select((_1245 > 0.001f), (1.0f - _1236), _1236);
    _1253 = _exposure0.x;
    _1254 = max(0.001f, _1253);
    _1259 = ((_1248 * _1173) / _1254);
    _1260 = ((_1248 * _1174) / _1254);
    _1261 = ((_1248 * _1175) / _1254);
  } else {
    _1259 = _1144;
    _1260 = _1145;
    _1261 = _1146;
  }
  _1262 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessTransition_load]
  _1269 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1262 < (uint)170000), _1262, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineRatio;
  _1270 = WaveReadLaneFirst(_1269);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  [branch]
  if (!(!(_1270 >= 0.001f))) {
    _1274 = _targetFocusPosition.x;
    _1275 = _targetFocusPosition.y;
    _1276 = _targetFocusPosition.z;
    _1277 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1284 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1277 < (uint)170000), _1277, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.x;
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1285 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1277 < (uint)170000), _1277, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.y;
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1286 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1277 < (uint)170000), _1277, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.z;
    _1287 = WaveReadLaneFirst(_1284);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1288 = WaveReadLaneFirst(_1285);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1289 = WaveReadLaneFirst(_1286);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1290 = _1287 + _1274;
    _1291 = _1288 + _1275;
    _1292 = _1289 + _1276;
    if (_42) {
      _1294 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessTransition_load]
      _1301 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1294 < (uint)170000), _1294, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.x;
      // [sem: bindlessParameters_PostProcessTransition_load]
      _1302 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1294 < (uint)170000), _1294, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.y;
      // [sem: bindlessParameters_PostProcessTransition_load]
      _1303 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1294 < (uint)170000), _1294, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.z;
      _1304 = WaveReadLaneFirst(_1301);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _1305 = WaveReadLaneFirst(_1302);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _1306 = WaveReadLaneFirst(_1303);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _1348 = _1304;
      _1349 = _1305;
    } else {
      _1309 = _viewPos.x;
      _1310 = _viewPos.y;
      _1311 = _viewPos.z;
      _1312 = _1290 - _1309;
      _1313 = _1291 - _1310;
      _1314 = _1292 - _1311;
      _1316 = _viewProjRelative[0].x;
      _1317 = _viewProjRelative[1].x;
      _1318 = _viewProjRelative[3].x;
      _1320 = _viewProjRelative[0].y;
      _1321 = _viewProjRelative[1].y;
      _1322 = _viewProjRelative[3].y;
      _1324 = _viewProjRelative[0].z;
      _1325 = _viewProjRelative[1].z;
      _1326 = _viewProjRelative[3].z;
      _1328 = _viewProjRelative[0].w;
      _1329 = _viewProjRelative[1].w;
      _1330 = _viewProjRelative[3].w;
      _1342 = mad(_1326, _1314, mad(_1322, _1313, (_1318 * _1312))) + _1330;
      _1348 = (((mad(_1324, _1314, mad(_1320, _1313, (_1316 * _1312))) + _1328) / _1342) * 0.5f);
      _1349 = (((mad(_1325, _1314, mad(_1321, _1313, (_1317 * _1312))) + _1329) / _1342) * -0.5f);
    }
    _1350 = _1349 + 0.5f;
    _1351 = _1348 + 0.5f;
    _1352 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1359 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1352 < (uint)170000), _1352, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePolarDistortion;
    _1360 = WaveReadLaneFirst(_1359);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    [branch]
    if (!(!(_1360 >= 0.001f))) {
      _1364 = TEXCOORD.y - _1350;
      _1365 = (TEXCOORD.x - _1351) * _32;
      _1370 = _1364 / ((abs(_1365) + 1e-05f) + abs(_1364));
      if (_1365 < 0.0f) {
        _1377 = (select((_1364 >= 0.0f), 2.0f, -2.0f) - _1370);
      } else {
        _1377 = _1370;
      }
      _1382 = sqrt((_1365 * _1365) + (_1364 * _1364));
      _1383 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessTransition_load]
      _1390 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1383 < (uint)170000), _1383, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._polarDistortionTex;
      _1391 = WaveReadLaneFirst(_1390);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _1398 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1391 < (uint)65000), _1391, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1377 * 0.5f), _1382));
      _1404 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessTransition_load]
      _1411 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1404 < (uint)170000), _1404, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePolarDistortion;
      _1412 = WaveReadLaneFirst(_1411);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _1413 = _1412 * saturate(_1382);
      _1419 = (TEXCOORD.x - (_1413 * (_1398.x + -0.5f)));
      _1420 = (TEXCOORD.y - (_1413 * (_1398.y + -0.5f)));
    } else {
      _1419 = TEXCOORD.x;
      _1420 = TEXCOORD.y;
    }
    _1422 = _1420 - _1350;
    _1423 = (_1419 - _1351) * _32;
    _1428 = _1422 / ((abs(_1423) + 1e-05f) + abs(_1422));
    if (_1423 < 0.0f) {
      _1435 = (select((_1422 >= 0.0f), 2.0f, -2.0f) - _1428);
    } else {
      _1435 = _1428;
    }
    _1438 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1445 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1438 < (uint)170000), _1438, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineRotation;
    _1446 = WaveReadLaneFirst(_1445);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1452 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1459 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1452 < (uint)170000), _1452, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineDensity;
    _1460 = WaveReadLaneFirst(_1459);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1464 = floor(max(1.0f, (_1460 * 100.0f))) * (((_1435 * 0.25f) + 0.5f) + _1446);
    _1465 = floor(_1464);
    _1479 = 0.6f - (frac(sin(_1465 * 12.9898f) * 43758.547f) * 0.6f);
    _1480 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1487 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1480 < (uint)170000), _1480, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineDensityRandom;
    _1488 = WaveReadLaneFirst(_1487);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1499 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1506 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1499 < (uint)170000), _1499, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineCenterRadius;
    _1507 = WaveReadLaneFirst(_1506);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1509 = saturate(_1479 - _1507);  // [sem: expr_sat]
    _1515 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1522 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1515 < (uint)170000), _1515, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineLengthRandom;
    _1523 = WaveReadLaneFirst(_1522);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1528 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1535 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1528 < (uint)170000), _1528, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineCenterRadius;
    _1536 = WaveReadLaneFirst(_1535);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1539 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1546 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1539 < (uint)170000), _1539, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePolarDistortion;
    _1547 = WaveReadLaneFirst(_1546);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1551 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1558 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1551 < (uint)170000), _1551, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameInverse;
    _1559 = WaveReadLaneFirst(_1558);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1561 = select((_1559 > 0.001f), 1.0f, 0.0f);
    _1563 = _exposure0.x;
    _1564 = max(0.001f, _1563);
    if (!_42) {
      _1573 = _viewDir.x;
      _1574 = _viewDir.y;
      _1575 = _viewDir.z;
      _1577 = _viewPos.x;
      _1578 = _viewPos.y;
      _1579 = _viewPos.z;
      _1585 = dot(float3((_1290 - _1577), (_1291 - _1578), (_1292 - _1579)), float3(_1573, _1574, _1575));
    } else {
      _1585 = 1.0f;
    }
    _1589 = (saturate(saturate(((((saturate(saturate(((1.0f - abs(((((((frac(sin(_1465 * 37.719f) * 43758.547f) * 2.0f) + -1.0f) * _1479) * _1488) + frac(_1464)) * 2.0f) + -1.0f)) - _1509) / max(0.0001f, (1.0f - _1509))) - (_1523 * frac(sin(_1465 * 78.233f) * 43758.547f))) * sqrt((_1423 * _1423) + (_1422 * _1422))) - _1536) * 100.0f) + 0.5f) + _1547)) * _1270) * saturate(_1585);
    _1600 = ((_1589 * (((_1173 / _1564) * _1561) - _1259)) + _1259);
    _1601 = ((_1589 * (((_1174 / _1564) * _1561) - _1260)) + _1260);
    _1602 = ((_1589 * (((_1175 / _1564) * _1561) - _1261)) + _1261);
  } else {
    _1600 = _1259;
    _1601 = _1260;
    _1602 = _1261;
  }
  _1603 = (uint)(SV_Position.y);
  _1605 = _etcParams.y;
  if (_1605 == 1.0f) {
    _1616 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _1603, 0)))).x) & 127)))) + 0.5f);
  } else {
    _1616 = 1.0f;
  }
  _1618 = _localToneMappingParams.w;
  _1619 = (_1618 > 0.0f);
  if (_1619) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_1600, _1601, _1602));
    _1879 = _rndx_tonemapped_color.x;
    _1880 = _rndx_tonemapped_color.y;
    _1881 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _1882 = _etcParams.z;
    if (_1882 == 0.0f) {
      _1885 = _etcParams.w;
      _1887 = 1.0f - abs(_1885);
      _1891 = saturate(_1885);  // [sem: _1885_sat]
      _1892 = (_1887 * _1879) + _1891;
      _1893 = (_1887 * _1880) + _1891;
      _1894 = (_1887 * _1881) + _1891;
      _1896 = _colorGradingParams.w;
      if (_1896 > 0.0f) {
        _1899 = saturate(_1896);  // [sem: _1896_sat]
        _1916 = (((max(0.0f, (1.0f - _1892)) - _1892) * _1899) + _1892);
        _1917 = (((max(0.0f, (1.0f - _1893)) - _1893) * _1899) + _1893);
        _1918 = (((max(0.0f, (1.0f - _1894)) - _1894) * _1899) + _1894);
      } else {
        _1916 = _1892;
        _1917 = _1893;
        _1918 = _1894;
      }
      _1919 = _userImageAdjust.x;
      _1920 = _userImageAdjust.y;
      _1924 = _1920 + 1.0f;
      _1928 = _1919 + 0.5f;
      _1929 = ((_1916 + -0.5f) * _1924) + _1928;
      _1930 = ((_1917 + -0.5f) * _1924) + _1928;
      _1931 = ((_1918 + -0.5f) * _1924) + _1928;
      _1933 = _colorBlind0.x;
      _1934 = _colorBlind0.y;
      _1935 = _colorBlind0.z;
      _1937 = _colorBlind1.x;
      _1938 = _colorBlind1.y;
      _1939 = _colorBlind1.z;
      _1941 = _colorBlind2.x;
      _1942 = _colorBlind2.y;
      _1943 = _colorBlind2.z;
      _1956 = _userImageAdjust.w;
      _1961 = 2.2f / ((min(max(_1956, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1972 = exp2(log2(saturate(mad(_1935, _1931, mad(_1934, _1930, (_1933 * _1929))))) * _1961);
      _1973 = exp2(log2(saturate(mad(_1939, _1931, mad(_1938, _1930, (_1937 * _1929))))) * _1961);
      _1974 = exp2(log2(saturate(mad(_1943, _1931, mad(_1942, _1930, (_1941 * _1929))))) * _1961);
    } else {
      _1972 = _1879;
      _1973 = _1880;
      _1974 = _1881;
    }
  } else {
    _1972 = _1600;
    _1973 = _1601;
    _1974 = _1602;
  }
  if (_1605 > 1.0f) {
    _1983 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _1984 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_1605 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _1988 = saturate(1.0f - (dot(float2(_1983, _1984), float2(_1983, _1984)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _1993 = (_1988 * _1972);
    _1994 = (_1988 * _1973);
    _1995 = (_1988 * _1974);
  } else {
    _1993 = _1972;
    _1994 = _1973;
    _1995 = _1974;
  }
  _1996 = _etcParams.z;
  if (and(_1619, (_1996 > 0.0f))) {
    _2025 = select((_1993 <= 0.0031308f), (_1993 * 12.92f), (((pow(_1993, 0.41666666f)) * 1.055f) + -0.055f));
    _2026 = select((_1994 <= 0.0031308f), (_1994 * 12.92f), (((pow(_1994, 0.41666666f)) * 1.055f) + -0.055f));
    _2027 = select((_1995 <= 0.0031308f), (_1995 * 12.92f), (((pow(_1995, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _2025 = _1993;
    _2026 = _1994;
    _2027 = _1995;
  }
  if (!(!(_1605 >= 1.0f))) {
    _2031 = _viewDir.w;
    _2032 = (float)((uint)((uint)(_1603)));
    if (!(_2032 < _2031)) {
      _2036 = _screenSizeAndInvSize.y;
      if (!(_2032 >= (_2036 - _2031))) {
        _2041 = _2025;
        _2042 = _2026;
        _2043 = _2027;
      } else {
        _2041 = 0.0f;
        _2042 = 0.0f;
        _2043 = 0.0f;
      }
    } else {
      _2041 = 0.0f;
      _2042 = 0.0f;
      _2043 = 0.0f;
    }
  } else {
    _2041 = _2025;
    _2042 = _2026;
    _2043 = _2027;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_2041, _2042, _2043), _sunDirection.y, _moonDirection.y);
    _2041 = _rndx_final_color.x;
    _2042 = _rndx_final_color.y;
    _2043 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _2041;
  SV_Target.y = _2042;
  SV_Target.z = _2043;
  SV_Target.w = _1616;
  return SV_Target;
}
