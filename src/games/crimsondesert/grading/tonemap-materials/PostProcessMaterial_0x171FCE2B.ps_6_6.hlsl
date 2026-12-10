struct PostProcessAimHighlight_CDStruct {
  float _aimHighlightProgress;
  float _aimHighlightBackground;
  uint _noiseTex;
  uint _auraTex;
  float _radius;
  float _squareSize;
  float _maskThreshold;
  uint _aimGimmickColor;
  uint _aimHighlightColor;
  float _fishEyeMaxPower;
  float _vignetteIntensity;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_specularAO : register(t52, space36);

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

struct BindlessParameters_PostProcessAimHighlight_CD {
  PostProcessAimHighlight_CDStruct BindlessParameters_PostProcessAimHighlight_CD;
};

typedef BindlessParameters_PostProcessAimHighlight_CD BindlessParameters_PostProcessAimHighlight_CD_t;
ConstantBuffer<BindlessParameters_PostProcessAimHighlight_CD_t> BindlessParameters_PostProcessAimHighlight_CD[] : register(b0, space100);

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
  int _31;
  float _33;
  float _34;
  float _35;
  float _37;
  float _39;
  int _41;
  float _48;
  float _49;
  float _139;
  float _140;
  float _143;
  float _144;
  float _368;
  float _369;
  float _478;
  float _479;
  float _480;
  float _481;
  int _482;
  float _487;
  float _488;
  float _489;
  float _490;
  int _491;
  float _496;
  float _497;
  float _498;
  float _499;
  int _500;
  float _642;
  float _643;
  float _644;
  int _645;
  float _719;
  float _720;
  float _721;
  float _796;
  float _797;
  float _798;
  float _799;
  float _800;
  float _801;
  float _802;
  bool _863;
  float _880;
  float _881;
  float _882;
  float _892;
  float _1261;
  float _1262;
  float _1263;
  float _1264;
  float _1363;
  float _1364;
  float _1665;
  float _1666;
  float _1667;
  float _1708;
  float _1709;
  float _1710;
  float _1711;
  float _1762;
  float _1967;
  float _1968;
  float _1969;
  float _2062;
  float _2063;
  float _2064;
  float _2118;
  float _2119;
  float _2120;
  float _2139;
  float _2140;
  float _2141;
  float _2171;
  float _2172;
  float _2173;
  float _2187;
  float _2188;
  float _2189;
  int _52;
  float _59;
  float _60;
  int _63;
  float _70;
  float _71;
  int _74;
  float _81;
  float _82;
  int _83;
  float _90;
  float _91;
  float _92;
  float _94;
  float _97;
  float _98;
  float _99;
  float _100;
  float _101;
  float _105;
  float _110;
  float _114;
  float _123;
  float _125;
  float _129;
  float _133;
  float _148;
  float _149;
  float _158;
  float _161;
  float _162;
  float4 _170;
  float _183;
  float _184;
  float _185;
  float _187;
  float _188;
  float _189;
  float _190;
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
  float _232;
  float _233;
  float _234;
  float _236;
  float _237;
  float _238;
  float _239;
  float _241;
  float _242;
  float _243;
  float _244;
  float _246;
  float _247;
  float _248;
  float _249;
  float _251;
  float _252;
  float _253;
  float _254;
  float _270;
  float _271;
  float _272;
  float _273;
  float _275;
  float _276;
  float _277;
  float _278;
  float4 _281;
  float _285;
  float _286;
  float _287;
  float _289;
  int _292;
  int _299;
  int _300;
  float4 _307;
  int _312;
  float _319;
  float _320;
  float _321;
  float _324;
  float _325;
  uint2 _327;
  uint _342;
  int _344;
  float _352;
  float _353;
  float _355;
  float _356;
  float _357;
  float _371;
  float _372;
  float _373;
  float _374;
  float _376;
  int _380;
  float _387;
  float _388;
  int _389;
  float _396;
  float _397;
  float _400;
  float _403;
  float _404;
  float _405;
  float _406;
  float _407;
  float _408;
  float _409;
  float _410;
  float _411;
  float _412;
  float _415;
  float _418;
  float _421;
  float _424;
  float _427;
  float _430;
  float _437;
  float _438;
  float _439;
  float _446;
  float _447;
  float _448;
  float _451;
  float _454;
  float _457;
  int _462;
  float _469;
  float _470;
  float _471;
  float _472;
  float _473;
  float _474;
  float _475;
  float _476;
  int _484;
  int _493;
  float _501;
  float _502;
  float _503;
  float _507;
  float _508;
  float _509;
  float _523;
  float _524;
  float _531;
  float _532;
  float _533;
  float _544;
  bool _545;
  float _546;
  float _547;
  float _548;
  float _549;
  int _550;
  float _560;
  float _561;
  float _562;
  float _564;
  float _565;
  float _566;
  float _568;
  float _569;
  float _570;
  float _572;
  float _573;
  float _574;
  float _576;
  float _577;
  float _578;
  float _590;
  float _595;
  float _596;
  float _598;
  float _599;
  float _600;
  float _601;
  float _602;
  float _603;
  float _612;
  float _614;
  float _615;
  float _617;
  float _619;
  float _620;
  float _621;
  float _627;
  float _628;
  float _649;
  float _650;
  float _651;
  float4 _656;
  float4 _660;
  int _667;
  float _674;
  float _675;
  float _677;
  float _684;
  float _685;
  float _686;
  int _689;
  float4 _694;
  int _698;
  float _705;
  float _706;
  float _708;
  int _722;
  float _729;
  float _730;
  int _736;
  float _743;
  float _744;
  float _747;
  int _751;
  int _755;
  int _759;
  int _761;
  float _766;
  int _771;
  int _778;
  int _779;
  float4 _786;
  float _789;
  float _791;
  float _794;
  float _807;
  float _808;
  float _809;
  float _810;
  float _819;
  float _820;
  float _822;
  float4 _830;
  float _839;
  float _840;
  float _841;
  float _842;
  float _849;
  int _856;
  int _860;
  float _869;
  float _871;
  float _872;
  int _884;
  int _888;
  float _896;
  float _897;
  float _898;
  float4 _901;
  int _903;
  float _910;
  float _911;
  int _915;
  int _919;
  float _923;
  float _924;
  float _925;
  float _926;
  float _927;
  float _928;
  float _934;
  float _937;
  float _939;
  float _940;
  int _950;
  uint _958;
  uint _959;
  uint4 _961;
  float4 _964;
  float _982;
  float _983;
  float _984;
  float _986;
  float _987;
  float _988;
  float _989;
  float _992;
  float _993;
  float _996;
  float _997;
  float _1001;
  float _1003;
  float _1004;
  float _1005;
  float _1006;
  float _1008;
  float _1011;
  float _1012;
  float _1013;
  float _1014;
  float _1023;
  float _1027;
  float _1031;
  float _1033;
  float _1038;
  float _1039;
  float _1040;
  float _1046;
  float _1048;
  float _1049;
  float _1055;
  float _1067;
  float _1068;
  float _1069;
  float _1070;
  float _1071;
  float _1072;
  float _1079;
  float _1083;
  float _1089;
  float _1092;
  float _1095;
  float _1096;
  float _1097;
  float _1098;
  float _1107;
  float _1116;
  float _1125;
  float _1127;
  float _1139;
  float _1145;
  float _1148;
  float _1151;
  int _1152;
  float _1163;
  float _1164;
  float _1165;
  float _1166;
  float _1167;
  float _1168;
  float _1170;
  float _1171;
  float _1172;
  float _1174;
  float _1175;
  float _1176;
  float _1178;
  float _1179;
  float _1180;
  float _1182;
  float _1183;
  float _1184;
  float _1196;
  float _1197;
  float _1201;
  float _1203;
  float _1205;
  float _1207;
  float _1211;
  float _1212;
  float _1213;
  float _1225;
  float _1231;
  float _1233;
  float _1240;
  float _1241;
  float _1249;
  float _1254;
  float _1267;
  float _1268;
  float _1283;
  float _1284;
  float _1285;
  float _1301;
  float _1302;
  float _1303;
  float _1314;
  float _1319;
  float _1320;
  uint2 _1322;
  uint _1337;
  float _1347;
  float _1348;
  float _1350;
  float _1351;
  float _1352;
  float _1366;
  float _1367;
  float _1368;
  float _1369;
  float _1371;
  float _1372;
  float _1373;
  float _1374;
  int _1375;
  int _1382;
  int _1383;
  float _1386;
  float _1389;
  float _1391;
  float _1416;
  float _1417;
  float _1418;
  int _1419;
  int _1426;
  int _1427;
  float _1430;
  float _1433;
  float _1435;
  float _1436;
  float _1437;
  float _1441;
  int _1448;
  float _1483;
  int _1492;
  int _1499;
  int _1500;
  float4 _1507;
  float _1512;
  float _1513;
  float _1521;
  float _1523;
  float _1524;
  float _1525;
  float _1526;
  float _1528;
  float _1529;
  float _1530;
  float _1531;
  float _1533;
  float _1534;
  float _1535;
  float _1536;
  float _1538;
  float _1539;
  float _1540;
  float _1541;
  float _1557;
  float _1562;
  float _1563;
  float _1564;
  float _1574;
  float _1575;
  float _1576;
  float _1583;
  float _1586;
  float _1589;
  float _1595;
  float _1596;
  float _1606;
  float _1609;
  float _1614;
  float _1630;
  float _1631;
  float _1632;
  float _1638;
  float _1639;
  float _1641;
  float _1686;
  float _1687;
  float _1696;
  float _1703;
  float _1714;
  int _1719;
  float _1726;
  float _1727;
  int _1729;
  float _1736;
  float _1737;
  float _1739;
  float _1746;
  float _1747;
  float _1748;
  uint _1749;
  float _1751;
  float _1764;
  bool _1765;
  float _1768;
  float _1770;
  float _1771;
  float _1794;
  float _1795;
  float _1796;
  float _1798;
  float _1799;
  float _1800;
  float _1802;
  float _1803;
  float _1804;
  float _1820;
  float _1821;
  float _1822;
  float _1823;
  float _1824;
  float _1831;
  float _1832;
  float _1833;
  float _1852;
  float _1853;
  float _1854;
  float _1855;
  float _1856;
  float _1857;
  float _1858;
  float _1859;
  float _1860;
  float _1906;
  float _1907;
  float _1908;
  float _1909;
  float _1910;
  float _1911;
  float _1912;
  float _1914;
  int _1916;
  float _1920;
  float _1929;
  float _1930;
  float _1931;
  float _1932;
  float _1938;
  float _1941;
  float _1948;
  float _1949;
  float _1950;
  float _1979;
  float _2004;
  float _2005;
  float _2006;
  float _2025;
  float _2026;
  float _2027;
  float _2028;
  float _2031;
  float _2033;
  float _2037;
  float _2038;
  float _2039;
  float _2040;
  float _2042;
  float _2045;
  float _2065;
  float _2066;
  float _2070;
  float _2074;
  float _2075;
  float _2076;
  float _2077;
  float _2079;
  float _2080;
  float _2081;
  float _2083;
  float _2084;
  float _2085;
  float _2087;
  float _2088;
  float _2089;
  float _2102;
  float _2107;
  float _2129;
  float _2130;
  float _2134;
  float _2142;
  float _2177;
  float _2178;
  float _2182;
  int __loop_jump_target = -1;
  _31 = _materialIndex;
  _33 = _srcTargetSizeAndInv.x;
  _34 = _srcTargetSizeAndInv.y;
  _35 = _33 / _34;
  _37 = _srcTargetSizeAndInv.x;
  _39 = _srcTargetSizeAndInv.y;
  _41 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _48 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_41 < (uint)170000), _41, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._fishEyeMaxPower;
  _49 = WaveReadLaneFirst(_48);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  bool __branch_chain_0;
  if (_49 > 0.001f) {
    __branch_chain_0 = true;
  } else {
    _52 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
    _59 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_52 < (uint)170000), _52, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._fishEyeMaxPower;
    _60 = WaveReadLaneFirst(_59);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
    if (_60 < -0.001f) {
      __branch_chain_0 = true;
    } else {
      _143 = TEXCOORD.x;
      _144 = TEXCOORD.y;
      __branch_chain_0 = false;
    }
  }
  if (__branch_chain_0) {
    _63 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
    _70 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_63 < (uint)170000), _63, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimHighlightProgress;
    _71 = WaveReadLaneFirst(_70);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
    if (!(!(_71 >= 0.001f))) {
      _74 = WaveReadLaneFirst(_31);
      // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
      _81 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_74 < (uint)170000), _74, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._fishEyeMaxPower;
      _82 = WaveReadLaneFirst(_81);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
      _83 = WaveReadLaneFirst(_31);
      // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
      _90 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_83 < (uint)170000), _83, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimHighlightProgress;
      _91 = WaveReadLaneFirst(_90);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
      _92 = _91 * _82;
      _94 = _srcTargetSizeAndInv.x;
      _97 = 0.5f / _35;
      _98 = ((_37 * TEXCOORD.x) / _94) + -0.5f;
      _99 = ((_39 * TEXCOORD.y) / _94) - _97;
      _100 = dot(float2(_98, _99), float2(_98, _99));
      _101 = sqrt(_100);
      if (_92 > 0.0f) {
        _105 = sqrt(dot(float2(0.5f, _97), float2(0.5f, _97)));
        _110 = tan(_101 * _92) * (rsqrt(_100) * _105);
        _114 = tan(_105 * _92);
        _139 = (((_110 * _98) / _114) + 0.5f);
        _140 = (((_110 * _99) / _114) + _97);
      } else {
        if (_92 < 0.0f) {
          _123 = select((_35 < 1.0f), 0.5f, _97);
          _125 = _92 * -10.0f;
          _129 = atan(_101 * _125) * (rsqrt(_100) * _123);
          _133 = atan(_123 * _125);
          _139 = (((_129 * _98) / _133) + 0.5f);
          _140 = (((_129 * _99) / _133) + _97);
        } else {
          _139 = 0.0f;
          _140 = 0.0f;
        }
      }
      _143 = _139;
      _144 = (_140 * _35);
    } else {
      _143 = TEXCOORD.x;
      _144 = TEXCOORD.y;
    }
  }
  _148 = _bufferSizeAndInvSize.x;
  _149 = _bufferSizeAndInvSize.y;
  _158 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_143, _144));  // [sem: _3__36__0__0__g_depth_sample]
  _161 = _bufferSizeAndInvSize.x;
  _162 = _bufferSizeAndInvSize.y;
  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _170 = __3__36__0__0__g_gbufferNormal.Load(int3(((int)((uint)((_161 * _143) + -0.5f))), ((int)((uint)((_162 * _144) + -0.5f))), 0));
  _183 = (saturate(_170.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _184 = (saturate(_170.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _185 = (saturate(_170.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _187 = rsqrt(dot(float3(_183, _184, _185), float3(_183, _184, _185)));  // [sem: invLength]
  _188 = _187 * _183;
  _189 = _187 * _184;
  _190 = _185 * _187;
  _192 = (_143 * 2.0f) + -1.0f;
  _194 = 1.0f - (_144 * 2.0f);
  _195 = max(1e-07f, _158.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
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
  _232 = (mad(_207, _195, mad(_202, _194, (_197 * _192))) + _212) / _231;
  _233 = (mad(_208, _195, mad(_203, _194, (_198 * _192))) + _213) / _231;
  _234 = (mad(_209, _195, mad(_204, _194, (_199 * _192))) + _214) / _231;
  _236 = _invViewProjRelative[0].x;
  _237 = _invViewProjRelative[1].x;
  _238 = _invViewProjRelative[2].x;
  _239 = _invViewProjRelative[3].x;
  _241 = _invViewProjRelative[0].y;
  _242 = _invViewProjRelative[1].y;
  _243 = _invViewProjRelative[2].y;
  _244 = _invViewProjRelative[3].y;
  _246 = _invViewProjRelative[0].z;
  _247 = _invViewProjRelative[1].z;
  _248 = _invViewProjRelative[2].z;
  _249 = _invViewProjRelative[3].z;
  _251 = _invViewProjRelative[0].w;
  _252 = _invViewProjRelative[1].w;
  _253 = _invViewProjRelative[2].w;
  _254 = _invViewProjRelative[3].w;
  _270 = mad(_249, _195, mad(_244, _194, (_239 * _192))) + _254;
  _271 = (mad(_246, _195, mad(_241, _194, (_236 * _192))) + _251) / _270;
  _272 = (mad(_247, _195, mad(_242, _194, (_237 * _192))) + _252) / _270;
  _273 = (mad(_248, _195, mad(_243, _194, (_238 * _192))) + _253) / _270;
  _275 = rsqrt(dot(float3(_271, _272, _273), float3(_271, _272, _273)));  // [sem: invLength]
  _276 = _275 * _271;
  _277 = _275 * _272;
  _278 = _275 * _273;
  _281 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_143, _144));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _285 = 4.0f / _35;
  _286 = _285 * _143;
  _287 = _285 * _144;
  _289 = _time.x;
  _292 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _299 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_292 < (uint)170000), _292, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._noiseTex;
  _300 = WaveReadLaneFirst(_299);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  _307 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_300 < (uint)65000), _300, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_286, ((_289 * 0.1f) + _287)));
  _312 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _319 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_312 < (uint)170000), _312, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimHighlightProgress;
  _320 = WaveReadLaneFirst(_319);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  _321 = _320 * (_307.y + -0.3f);
  _324 = (_321 * 0.001f) + _143;
  _325 = (_321 * 0.02f) + _144;
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_327.x, _327.y);
  // [sem: _3__36__0__0__g_CustomRenderPassValue_load]
  _342 = __3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_327.x))))))) + 0.5f) * _324)), ((int)((((float)((int)((int)((float)((int)((int)(_327.y))))))) + 0.5f) * _325)), 0));
  _344 = _342.x & 255;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _352 = (((float)((uint)((uint)((uint)((uint)(_342.x)) >> 20)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _353 = (((float)((uint)((uint)(((uint)((uint)(_342.x)) >> 8) & 4095)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _355 = 1.0f - abs(_352);
  _356 = abs(_353);
  _357 = _355 - _356;
  if (!(_357 >= 0.0f)) {
    _368 = (select((_352 >= 0.0f), 1.0f, -1.0f) * (1.0f - _356));
    _369 = (select((_353 >= 0.0f), 1.0f, -1.0f) * _355);
  } else {
    _368 = _352;
    _369 = _353;
  }
  _371 = rsqrt(dot(float3(_368, _369, _357), float3(_368, _369, _357)));  // [sem: invLength]
  _372 = _371 * _368;
  _373 = _371 * _369;
  _374 = _371 * _357;
  _376 = rsqrt(dot(float3(_372, _373, _374), float3(_372, _373, _374)));  // [sem: invLength]
  _380 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _387 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_380 < (uint)170000), _380, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._radius;
  _388 = WaveReadLaneFirst(_387);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  _389 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _396 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_389 < (uint)170000), _389, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimHighlightProgress;
  _397 = WaveReadLaneFirst(_396);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  _400 = saturate(1.0f - _397) * _388;
  if (!(!(_400 >= 0.001f))) {
    _403 = ddx_coarse(_276);
    _404 = ddx_coarse(_277);
    _405 = ddx_coarse(_278);
    _406 = ddy_coarse(_276);
    _407 = ddy_coarse(_277);
    _408 = ddy_coarse(_278);
    _409 = ddx_coarse(_143);
    _410 = ddx_coarse(_144);
    _411 = ddy_coarse(_143);
    _412 = ddy_coarse(_144);
    _415 = (_407 * _190) - (_408 * _189);
    _418 = (_408 * _188) - (_406 * _190);
    _421 = (_406 * _189) - (_407 * _188);
    _424 = (_405 * _189) - (_404 * _190);
    _427 = (_403 * _190) - (_405 * _188);
    _430 = (_404 * _188) - (_403 * _189);
    _437 = (_411 * _424) + (_415 * _409);
    _438 = (_411 * _427) + (_418 * _409);
    _439 = (_411 * _430) + (_421 * _409);
    _446 = (_412 * _424) + (_415 * _410);
    _447 = (_412 * _427) + (_418 * _410);
    _448 = (_412 * _430) + (_410 * _421);
    _451 = max(dot(float3(_437, _438, _439), float3(_437, _438, _439)), dot(float3(_446, _447, _448), float3(_446, _447, _448)));
    _454 = rsqrt(select((!(_451 == 0.0f)), _451, 0.1f));  // [sem: rsqrt_val]
    _457 = _454 * _276;
    _462 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
    _469 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_462 < (uint)170000), _462, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._squareSize;
    _470 = WaveReadLaneFirst(_469);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
    _471 = _470 * _232;
    _472 = _470 * _233;
    _473 = _470 * _234;
    _474 = floor(_471);
    _475 = floor(_472);
    _476 = floor(_473);
    _478 = 10.0f;
    _479 = 0.0f;
    _480 = 0.0f;
    _481 = 0.0f;
    _482 = -1;
    while(true) {
      _487 = _478;
      _488 = _479;
      _489 = _480;
      _490 = _481;
      _491 = -1;
      while(true) {
        _496 = _487;
        _497 = _488;
        _498 = _489;
        _499 = _490;
        _500 = -1;
        while(true) {
          _501 = (float)((int)(_500));
          _502 = (float)((int)(_491));
          _503 = (float)((int)(_482));
          _507 = sin(_501 + _474);
          _508 = sin(_502 + _475);
          _509 = sin(_503 + _476);
          _523 = _time.x;
          _524 = _523 * 0.2f;
          _531 = sin(_524 * frac(sin(dot(float3(_507, _508, _509), float3(12.989f, 78.233f, 37.719f))) * 143758.55f)) + _501;
          _532 = sin(_524 * frac(sin(dot(float3(_507, _508, _509), float3(39.346f, 11.135f, 83.155f))) * 143758.55f)) + _502;
          _533 = sin(_524 * frac(sin(dot(float3(_507, _508, _509), float3(73.156f, 52.235f, 9.151f))) * 143758.55f)) + _503;
          _544 = max(abs((_474 - _471) + _531), max(abs((_475 - _472) + _532), abs((_476 - _473) + _533)));
          _545 = (_544 < _496);
          _546 = select(_545, _544, _496);
          _547 = select(_545, _531, _497);
          _548 = select(_545, _532, _498);
          _549 = select(_545, _533, _499);
          _550 = (int)(_500) + (int)(1);
          if (!(_550 == 2)) {
            _496 = _546;
            _497 = _547;
            _498 = _548;
            _499 = _549;
            _500 = _550;
            continue;
          }
          break;
          break;
        }
        _493 = (int)(_491) + (int)(1);
        if (!(_493 == 2)) {
          _487 = _546;
          _488 = _547;
          _489 = _548;
          _490 = _549;
          _491 = _493;
          continue;
        }
        break;
        break;
      }
      _484 = (int)(_482) + (int)(1);
      if (!(_484 == 2)) {
        _478 = _546;
        _479 = _547;
        _480 = _548;
        _481 = _549;
        _482 = _484;
        continue;
      }
      break;
      break;
    }
    _560 = (_547 + _474) / _470;
    _561 = (_548 + _475) / _470;
    _562 = (_549 + _476) / _470;
    _564 = _viewProj[0].x;
    _565 = _viewProj[1].x;
    _566 = _viewProj[3].x;
    _568 = _viewProj[0].y;
    _569 = _viewProj[1].y;
    _570 = _viewProj[3].y;
    _572 = _viewProj[0].z;
    _573 = _viewProj[1].z;
    _574 = _viewProj[3].z;
    _576 = _viewProj[0].w;
    _577 = _viewProj[1].w;
    _578 = _viewProj[3].w;
    _590 = mad(_574, _562, mad(_570, _561, (_566 * _560))) + _578;
    _595 = (((mad(_572, _562, mad(_568, _561, (_564 * _560))) + _576) / _590) * 0.5f) + 0.5f;
    _596 = 0.5f - (((mad(_573, _562, mad(_569, _561, (_565 * _560))) + _577) / _590) * 0.5f);
    _598 = _mainPosition.x;
    _599 = _mainPosition.y;
    _600 = _mainPosition.z;
    _601 = _560 - _598;
    _602 = _561 - _599;
    _603 = _562 - _600;
    // [sem: expr_sat]
    _612 = saturate(1.0f - ((1.0f - ((1.0f / max(1e-05f, _400)) * sqrt(dot(float3(_601, _602, _603), float3(_601, _602, _603))))) * 1.0152284f));
    _614 = 1.0f - saturate(_612);
    _615 = _612 * 0.5f;
    _617 = (_143 - _595) / _614;
    _619 = (_144 - _596) / _614;
    _620 = sin(_615);
    _621 = cos(_615);
    _627 = mad((-0.0f - _620), _619, (_621 * _617)) + _595;
    _628 = mad(_621, _619, (_620 * _617)) + _596;
    _642 = 0.0f;
    _643 = 0.0f;
    _644 = 0.0f;
    _645 = 1;
    while(true) {
      _649 = (((float)((int)((int)(6) - (int)(_645)))) * 0.16666667f) * ((saturate(_158.x * 1.5f) * 0.5f) * saturate(frac(sin(dot(float2(((float)((int)((int)((_148 + -1.0f) * saturate(_143))))), ((float)((int)((int)((_149 + -1.0f) * saturate(_144)))))), float2(12.9898f, 78.233f))) * 43758.547f) + 0.5f));
      _650 = _649 * mad((_454 * _439), _278, mad((_454 * _438), _277, (_457 * _437)));
      _651 = _649 * mad((_454 * _448), _278, mad((_454 * _447), _277, (_457 * _446)));
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _656 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_650 + _143), (_651 + _144)));
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _660 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_650 + _627), (_651 + _628)));
      _667 = WaveReadLaneFirst(_31);
      // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
      _674 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_667 < (uint)170000), _667, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._maskThreshold;
      _675 = WaveReadLaneFirst(_674);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
      _677 = (float)((bool)(_656.w < _675));
      _684 = (_677 * ((_660.x * 0.4f) - _642)) + _642;
      _685 = (_677 * ((_660.y * 0.4f) - _643)) + _643;
      _686 = (_677 * ((_660.z * 0.4f) - _644)) + _644;
      if (!(_656.w > 0.9f)) {
        _689 = (int)(_645) + (int)(1);
        if ((int)_689 < (int)6) {
          _642 = _684;
          _643 = _685;
          _644 = _686;
          _645 = _689;
          continue;
        }
      }
      break;
      break;
    }
    _694 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(_627, _628));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _698 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
    _705 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_698 < (uint)170000), _698, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._maskThreshold;
    _706 = WaveReadLaneFirst(_705);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
    _708 = (float)((bool)(_656.w < _706));
    _719 = ((_708 * (_694.x - _684)) + _684);
    _720 = ((_708 * (_694.y - _685)) + _685);
    _721 = ((_708 * (_694.z - _686)) + _686);
  } else {
    _719 = 0.0f;
    _720 = 0.0f;
    _721 = 0.0f;
  }
  _722 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _729 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_722 < (uint)170000), _722, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimHighlightProgress;
  _730 = WaveReadLaneFirst(_729);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  _736 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _743 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_736 < (uint)170000), _736, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimHighlightProgress;
  _744 = WaveReadLaneFirst(_743);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  _747 = saturate((_744 * 100.0f) + -99.0f);  // [sem: expr_sat]
  if (!(!(_747 >= 0.001f))) {
    _751 = _renderPassSelfPlayer;
    bool __defer_749_764 = false;
    if ((_344 == _751) || (_344 == (_renderPassTest)) || (or((_344 == (_renderPassDetectRemoteCatch)), (_344 == (_renderPassDetectPickedRemoteCatch))))) {
      __defer_749_764 = true;
    } else {
      _880 = 0.0f;
      _881 = 0.0f;
      _882 = 0.0f;
    }
    if (__defer_749_764) {
      _766 = _time.x;
      _771 = WaveReadLaneFirst(_31);
      // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
      _778 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_771 < (uint)170000), _771, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._noiseTex;
      _779 = WaveReadLaneFirst(_778);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
      _786 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_779 < (uint)65000), _779, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_286 - (_766 * 0.22f)), (_287 - (_766 * 0.18f))));
      _789 = _786.x + -0.3f;
      _791 = ((_786.x + -0.4f) * 10.471975f) + -1.5707964f;
      _794 = _789 * 0.006f;
      _796 = _794;
      _797 = _794;
      _798 = 0.0f;
      _799 = 0.0f;
      _800 = 0.0f;
      _801 = 0.0f;
      _802 = -1.0f;
      while(true) {
        _807 = _143 - ((_796 * sin(_791)) * _802);
        _808 = _144 - ((_797 * cos(_791)) * _802);
        _809 = _807 + -0.5f;
        _810 = _808 + -0.5f;
        // [sem: invLength]
        _819 = rsqrt(dot(float2(_809, _810), float2(_809, _810))) * ((_789 * 0.06f) * sqrt((_809 * _809) + (_810 * _810)));
        _820 = _819 * _809;
        _822 = _819 * _810;
        _830 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_807, _808));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
        _839 = ((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_807 - _820), (_808 - _822))))).x) * 0.2f) + _798;
        _840 = (_830.y * 0.2f) + _799;
        _841 = ((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_820 + _807), (_822 + _808))))).z) * 0.2f) + _800;
        _842 = (_830.w * 0.2f) + _801;
        _849 = _802 + 0.2f;
        if (!(!(_849 <= 1.0f))) {
          _796 = (_796 * 1.01f);
          _797 = (_797 * 1.01f);
          _798 = (_839 * 0.9f);
          _799 = (_840 * 0.9f);
          _800 = (_841 * 0.9f);
          _801 = (_842 * 0.9f);
          _802 = _849;
          continue;
        }
        break;
        break;
      }
      _856 = _renderPassSelfPlayer;
      if (!(_344 == _856)) {
        _860 = _renderPassTest;
        _863 = (_344 == _860);
      } else {
        _863 = true;
      }
      _869 = saturate(_842 * 1.08f);  // [sem: expr_sat]
      _871 = _exposure0.x;
      _872 = max(0.001f, _871);
      _880 = ((((_839 * 0.54f) * select(_863, 0.55f, 0.5f)) / _872) * _869);
      _881 = ((((_840 * 0.54f) * select(_863, 0.7f, 0.8f)) / _872) * _869);
      _882 = (((_841 * 0.54f) / _872) * _869);
    }
  } else {
    _880 = 0.0f;
    _881 = 0.0f;
    _882 = 0.0f;
  }
  _884 = _renderPassSelfPlayer;
  if ((_344 == _884) || (_344 == (_renderPassTest))) {
    _892 = _747;  // [sem: expr_sat]
  } else {
    _892 = saturate(_730 * 2.0f);  // [sem: expr_sat]
  }
  _896 = _281.z + (_892 * (_721 - _281.z));
  _897 = _281.y + (_892 * (_720 - _281.y));
  _898 = _281.x + (_892 * (_719 - _281.x));
  _901 = __3__36__0__0__g_specularAO.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_143, _144), 0.0f);  // [sem: _3__36__0__0__g_specularAO_sampleLod]
  _903 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _910 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_903 < (uint)170000), _903, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimHighlightBackground;
  _911 = WaveReadLaneFirst(_910);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  if (!(!(_911 >= 0.001f))) {
    _915 = _renderPassSelfPlayer;
    if (!(_344 == _915)) {
      _919 = _renderPassTest;
      if (!(_344 == _919)) {
        _923 = _mainPosition.x;
        _924 = _mainPosition.y;
        _925 = _mainPosition.z;
        _926 = _232 - _923;
        _927 = _233 - _924;
        _928 = _234 - _925;
        _934 = sqrt(((_926 * _926) + (_927 * _927)) + (_928 * _928));
        _937 = 1.0f - saturate(_934 * 0.033333335f);
        _939 = _bufferSizeAndInvSize.x;
        _940 = _bufferSizeAndInvSize.y;
        _950 = (((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_939 * _143) + -0.5f))), ((int)((uint)((_940 * _144) + -0.5f))), 0)))).x) & 127;
        if ((uint)((int)(_950) + (int)(-51)) < (uint)17) {
          _958 = (uint)((_939 * _324) + -0.5f);
          _959 = (uint)((_940 * _325) + -0.5f);
          _961 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_958, _959, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
          _964 = __3__36__0__0__g_gbufferNormal.Load(int3(_958, _959, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
          _982 = (saturate(_964.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
          _983 = (saturate(_964.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
          _984 = (saturate(_964.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
          _986 = rsqrt(dot(float3(_982, _983, _984), float3(_982, _983, _984)));  // [sem: invLength]
          _987 = _986 * _982;
          _988 = _986 * _983;
          _989 = _984 * _986;
          _992 = (((float)((uint)((uint)(((uint)((uint)(_961.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
          _993 = (((float)((uint)((uint)(_961.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
          _996 = (_992 + _993) * 0.5f;
          _997 = (_992 - _993) * 0.5f;
          _1001 = (1.0f - abs(_996)) - abs(_997);
          _1003 = rsqrt(dot(float3(_996, _997, _1001), float3(_996, _997, _1001)));  // [sem: invLength]
          _1004 = _1003 * _996;
          _1005 = _1003 * _997;
          _1006 = _1003 * _1001;
          _1008 = select((_989 >= 0.0f), 1.0f, -1.0f);
          _1011 = -0.0f - (1.0f / (_1008 + _989));
          _1012 = _988 * _1011;
          _1013 = _1012 * _987;
          _1014 = _1008 * _987;
          _1023 = mad(_1006, _987, mad(_1005, _1013, ((((_1014 * _987) * _1011) + 1.0f) * _1004)));
          _1027 = mad(_1006, _988, mad(_1005, (_1008 + (_1012 * _988)), ((_1004 * _1008) * _1013)));
          _1031 = mad(_1006, _989, mad(_1005, (-0.0f - _988), (-0.0f - (_1014 * _1004))));
          _1033 = rsqrt(dot(float3(_1023, _1027, _1031), float3(_1023, _1027, _1031)));  // [sem: invLength]
          _1038 = _viewDir.x;
          _1039 = _viewDir.y;
          _1040 = _viewDir.z;
          _1046 = 1.0f - saturate(dot(float3((_1033 * _1023), (_1033 * _1027), (_1033 * _1031)), float3((-0.0f - _1038), (-0.0f - _1039), (-0.0f - _1040))));
          _1048 = _exposure0.x;
          _1049 = max(0.001f, _1048);
          _1055 = (_1046 * _1046) * (_937 * _911);
          _1261 = (((0.05f / _1049) * _1055) + _898);
          _1262 = (((0.08f / _1049) * _1055) + _897);
          _1263 = (((0.1f / _1049) * _1055) + _896);
          _1264 = _901.w;
        } else {
          _1067 = _aimHighlightPosition.x;
          _1068 = _aimHighlightPosition.y;
          _1069 = _aimHighlightPosition.z;
          _1070 = _232 - _1067;
          _1071 = _233 - _1068;
          _1072 = _234 - _1069;
          _1079 = _aimHighlightPosition.w;
          _1083 = 1.0f - saturate(sqrt(((_1070 * _1070) + (_1071 * _1071)) + (_1072 * _1072)) / (_1079 * 5.0f));
          _1089 = saturate(((_1083 * _1083) * _1083) + ((1.0f - saturate(_934 * 0.5f)) * 0.1f)) * _901.w;
          _1092 = (_901.w * _901.w) * _937;
          _1095 = _1089 * 0.875f;
          _1096 = _1089 * 1.625f;
          _1097 = _1089 * 2.5f;
          _1098 = _1089 * 60.0f;
          _1107 = (((1.0f - saturate(_1098 + -2.0f)) * saturate(_1098 + -1.5f)) * (0.35f - _1095)) + _1095;
          _1116 = (((0.65f - _1096) * saturate(_1098 + -1.7f)) * (1.0f - saturate(_1098 + -3.0f))) + _1096;
          _1125 = ((saturate(_1098 + -2.2f) * (1.0f - _1097)) * (1.0f - saturate(_1098 + -6.0f))) + _1097;
          _1127 = saturate(_1098 + -7.0f);  // [sem: expr_sat]
          _1139 = 1.0f - _1092;
          _1145 = (((((_1127 * ((_1089 * 1.75f) - _1107)) + _1107) * _1139) + (_1092 * 0.35f)) * _911) + _898;
          _1148 = (((((((_1089 * 3.25f) - _1116) * _1127) + _1116) * _1139) + (_1092 * 0.65f)) * _911) + _897;
          _1151 = (((((((_1089 * 5.0f) - _1125) * _1127) + _1125) * _1139) + _1092) * _911) + _896;
          _1152 = (int)(_950) + (int)(-105);
          if (or((_950 == 107), or((_950 == 26), or(((uint)((int)(_950) + (int)(-27)) < (uint)2), ((uint)_1152 < (uint)2))))) {
            _1163 = _viewPos.x;
            _1164 = _viewPos.y;
            _1165 = _viewPos.z;
            _1166 = _923 - _1163;
            _1167 = _924 - _1164;
            _1168 = _925 - _1165;
            _1170 = _viewProjRelative[0].x;
            _1171 = _viewProjRelative[1].x;
            _1172 = _viewProjRelative[3].x;
            _1174 = _viewProjRelative[0].y;
            _1175 = _viewProjRelative[1].y;
            _1176 = _viewProjRelative[3].y;
            _1178 = _viewProjRelative[0].z;
            _1179 = _viewProjRelative[1].z;
            _1180 = _viewProjRelative[3].z;
            _1182 = _viewProjRelative[0].w;
            _1183 = _viewProjRelative[1].w;
            _1184 = _viewProjRelative[3].w;
            _1196 = mad(_1180, _1168, mad(_1176, _1167, (_1172 * _1166))) + _1184;
            _1197 = (mad(_1178, _1168, mad(_1174, _1167, (_1170 * _1166))) + _1182) / _1196;
            _1201 = 0.5f - (((mad(_1179, _1168, mad(_1175, _1167, (_1171 * _1166))) + _1183) / _1196) * 0.5f);
            _1203 = _view[0].x;
            _1205 = _view[0].y;
            _1207 = _view[0].z;
            _1211 = (_1203 * 5.0f) + _1166;
            _1212 = (_1205 * 5.0f) + _1167;
            _1213 = (_1207 * 5.0f) + _1168;
            _1225 = mad(_1180, _1213, mad(_1176, _1212, (_1211 * _1172))) + _1184;
            _1231 = (0.5f - (((mad(_1179, _1213, mad(_1175, _1212, (_1211 * _1171))) + _1183) / _1225) * 0.5f)) - _1201;
            _1233 = (_35 * 0.5f) * (((mad(_1178, _1213, mad(_1174, _1212, (_1211 * _1170))) + _1182) / _1225) - _1197);
            _1240 = _144 - _1201;
            _1241 = ((_143 + -0.5f) - (_1197 * 0.5f)) * _35;
            _1249 = 1.0f - saturate(sqrt((_1240 * _1240) + (_1241 * _1241)) / max(0.001f, sqrt((_1231 * _1231) + (_1233 * _1233))));
            _1254 = (_1249 * _1249) * (select(((uint)_1152 < (uint)3), 0.05f, 0.005f) * _911);
            _1261 = ((_1254 * 0.35f) + _1145);
            _1262 = ((_1254 * 0.65f) + _1148);
            _1263 = (_1254 + _1151);
            _1264 = _1092;
          } else {
            _1261 = _1145;
            _1262 = _1148;
            _1263 = _1151;
            _1264 = _1092;
          }
        }
      } else {
        _1261 = _898;
        _1262 = _897;
        _1263 = _896;
        _1264 = _901.w;
      }
    } else {
      _1261 = _898;
      _1262 = _897;
      _1263 = _896;
      _1264 = _901.w;
    }
  } else {
    _1261 = _898;
    _1262 = _897;
    _1263 = _896;
    _1264 = _901.w;
  }
  if (_747 > 0.0f) {
    _1283 = ((float)((int)((int)(_232 * 2000.0f)))) * 0.0005f;
    _1284 = ((float)((int)((int)(_233 * 2000.0f)))) * 0.0005f;
    _1285 = ((float)((int)((int)(_234 * 2000.0f)))) * 0.0005f;
    _1301 = saturate(frac(sin(dot(float3(_1283, _1284, _1285), float3(127.1f, 311.7f, 74.7f))) * 43758.547f) + -0.5f);  // [sem: expr_sat]
    _1302 = saturate(frac(sin(dot(float3(_1283, _1284, _1285), float3(269.5f, 183.3f, 246.1f))) * 43758.547f) + -0.5f);  // [sem: expr_sat]
    _1303 = saturate(frac(sin(dot(float3(_1283, _1284, _1285), float3(113.5f, 271.9f, 124.6f))) * 43758.547f) + -0.5f);  // [sem: expr_sat]
    _1314 = frac(sin(dot(float2(_143, _144), float2(127.1f, 311.7f))) * 437.545f) * 0.5f;
    _1319 = ((frac((_1302 + _1301) - _1303) - _1314) * 0.025f) + _143;
    _1320 = ((frac((_1302 - _1301) + _1303) - _1314) * 0.025f) + _144;
    __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_1322.x, _1322.y);
    // [sem: _3__36__0__0__g_CustomRenderPassValue_load]
    _1337 = __3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_1322.x))))))) + 0.5f) * _1319)), ((int)((((float)((int)((int)((float)((int)((int)(_1322.y))))))) + 0.5f) * _1320)), 0));
    _1347 = (((float)((uint)((uint)((uint)((uint)(_1337.x)) >> 20)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _1348 = (((float)((uint)((uint)(((uint)((uint)(_1337.x)) >> 8) & 4095)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _1350 = 1.0f - abs(_1347);
    _1351 = abs(_1348);
    _1352 = _1350 - _1351;
    if (!(_1352 >= 0.0f)) {
      _1363 = (select((_1347 >= 0.0f), 1.0f, -1.0f) * (1.0f - _1351));
      _1364 = (select((_1348 >= 0.0f), 1.0f, -1.0f) * _1350);
    } else {
      _1363 = _1347;
      _1364 = _1348;
    }
    _1366 = rsqrt(dot(float3(_1363, _1364, _1352), float3(_1363, _1364, _1352)));  // [sem: invLength]
    _1367 = _1366 * _1363;
    _1368 = _1366 * _1364;
    _1369 = _1366 * _1352;
    _1371 = rsqrt(dot(float3(_1367, _1368, _1369), float3(_1367, _1368, _1369)));  // [sem: invLength]
    _1372 = _1371 * _1367;
    _1373 = _1371 * _1368;
    _1374 = _1371 * _1369;
    _1375 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
    _1382 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_1375 < (uint)170000), _1375, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimGimmickColor;
    _1383 = WaveReadLaneFirst(_1382);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
    _1386 = (float)((uint)((uint)(((uint)((uint)(_1383)) >> 16) & 255)));
    _1389 = (float)((uint)((uint)(((uint)((uint)(_1383)) >> 8) & 255)));
    _1391 = (float)((uint)((uint)(_1383 & 255)));
    _1416 = select(((_1386 * 0.003921569f) < 0.04045f), (_1386 * 0.000303527f), exp2(log2((_1386 * 0.003717127f) + 0.052132703f) * 2.4f));
    _1417 = select(((_1389 * 0.003921569f) < 0.04045f), (_1389 * 0.000303527f), exp2(log2((_1389 * 0.003717127f) + 0.052132703f) * 2.4f));
    _1418 = select(((_1391 * 0.003921569f) < 0.04045f), (_1391 * 0.000303527f), exp2(log2((_1391 * 0.003717127f) + 0.052132703f) * 2.4f));
    _1419 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
    _1426 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_1419 < (uint)170000), _1419, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimHighlightColor;
    _1427 = WaveReadLaneFirst(_1426);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
    _1430 = (float)((uint)((uint)(((uint)((uint)(_1427)) >> 16) & 255)));
    _1433 = (float)((uint)((uint)(((uint)((uint)(_1427)) >> 8) & 255)));
    _1435 = (float)((uint)((uint)(_1427 & 255)));
    _1436 = _143 + -0.5f;
    _1437 = _144 + -0.5f;
    _1441 = sqrt((_1437 * _1437) + (_1436 * _1436));
    _1448 = _renderPassAimHighlight;
    if (_344 == _1448) {
      _1483 = _time.x;
      _1492 = WaveReadLaneFirst(_31);
      // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
      _1499 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_1492 < (uint)170000), _1492, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._auraTex;
      _1500 = WaveReadLaneFirst(_1499);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
      _1507 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1500 < (uint)65000), _1500, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((8.0f / _35) * _143) + ((_307.w + -0.5f) * 0.1f)), ((((5.0f / _35) * _144) + ((_307.z + -0.5f) * 0.1f)) - (_1483 * 0.02f))));
      _1512 = _customRenderPassSizeInvSize.x;
      _1513 = _customRenderPassSizeInvSize.y;
      _1521 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_1512 * _143)), ((int)(_1513 * _144)), 0)))).x));
      _1523 = _invViewProj[0].x;
      _1524 = _invViewProj[1].x;
      _1525 = _invViewProj[2].x;
      _1526 = _invViewProj[3].x;
      _1528 = _invViewProj[0].y;
      _1529 = _invViewProj[1].y;
      _1530 = _invViewProj[2].y;
      _1531 = _invViewProj[3].y;
      _1533 = _invViewProj[0].z;
      _1534 = _invViewProj[1].z;
      _1535 = _invViewProj[2].z;
      _1536 = _invViewProj[3].z;
      _1538 = _invViewProj[0].w;
      _1539 = _invViewProj[1].w;
      _1540 = _invViewProj[2].w;
      _1541 = _invViewProj[3].w;
      _1557 = mad(_1536, _1521, mad(_1531, _194, (_1526 * _192))) + _1541;
      _1562 = _aimHighlightPosition.x;
      _1563 = _aimHighlightPosition.y;
      _1564 = _aimHighlightPosition.z;
      _1574 = (((mad(_1533, _1521, mad(_1528, _194, (_1523 * _192))) + _1538) / _1557) - _1562) - ((_1507.x + -0.5f) * 0.4f);
      _1575 = (((mad(_1534, _1521, mad(_1529, _194, (_1524 * _192))) + _1539) / _1557) - _1563) - ((_1507.y + -0.5f) * 0.4f);
      _1576 = (((mad(_1535, _1521, mad(_1530, _194, (_1525 * _192))) + _1540) / _1557) - _1564) - ((_1507.z + -0.5f) * 0.4f);
      _1583 = _aimHighlightPosition.w;
      _1586 = 1.0f - saturate(sqrt(((_1574 * _1574) + (_1575 * _1575)) + (_1576 * _1576)) / _1583);
      _1589 = _time.x;
      _1595 = _1586 * ((sin((_1589 * 10.0f) + (_1586 * 20.0f)) + 1.5f) * 0.3333f);
      _1596 = _1595 * _1595;
      _1606 = _exposure0.x;
      _1609 = (((((_1596 * _1596) * ((pow(_1586, 5.0f)) * 7.999999e+06f)) * _1596) + 1.0f) / max(0.001f, _1606)) * _1596;
      _1614 = _nearFarProj.x;
      if (((_1614 / _195) + 0.05f) < (_1614 / _1521)) {
        _1630 = _viewDir.x;
        _1631 = _viewDir.y;
        _1632 = _viewDir.z;
        _1638 = 1.0f - saturate(dot(float3(((((_376 * _372) - _1372) * 0.75f) + _1372), ((((_376 * _373) - _1373) * 0.75f) + _1373), ((((_376 * _374) - _1374) * 0.75f) + _1374)), float3((-0.0f - _1630), (-0.0f - _1631), (-0.0f - _1632))));
        _1639 = _1638 * _1638;
        _1641 = (_1639 * _1639) * _1638;
        _1665 = ((_1641 * (lerp(_1416, 0.35f, 0.3f))) + (_1261 * 4.0f));
        _1666 = ((_1641 * (lerp(_1417, 0.65f, 0.3f))) + (_1262 * 4.0f));
        _1667 = ((_1641 * (lerp(_1418, 1.0f, 0.3f))) + (_1263 * 4.0f));
      } else {
        _1665 = (_1416 * _1264);
        _1666 = (_1417 * _1264);
        _1667 = (_1418 * _1264);
      }
      _1708 = _1441;
      _1709 = (((((_1609 * select(((_1430 * 0.003921569f) < 0.04045f), (_1430 * 0.000303527f), exp2(log2((_1430 * 0.003717127f) + 0.052132703f) * 2.4f))) - _1261) + _1665) * _747) + _1261);
      _1710 = (((((_1609 * select(((_1433 * 0.003921569f) < 0.04045f), (_1433 * 0.000303527f), exp2(log2((_1433 * 0.003717127f) + 0.052132703f) * 2.4f))) - _1262) + _1666) * _747) + _1262);
      _1711 = (((((_1609 * select(((_1435 * 0.003921569f) < 0.04045f), (_1435 * 0.000303527f), exp2(log2((_1435 * 0.003717127f) + 0.052132703f) * 2.4f))) - _1263) + _1667) * _747) + _1263);
    } else {
      if (((float)((uint)((uint)(_1337.x & 255)))) == ((float)((uint)((uint)(_1448))))) {
        _1686 = _customRenderPassSizeInvSize.x;
        _1687 = _customRenderPassSizeInvSize.y;
        _1696 = _nearFarProj.x;
        if (((_1696 / _195) + 0.05f) < (_1696 / max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_1686 * _1319)), ((int)(_1687 * _1320)), 0)))).x)))) {
          _1703 = min(max(saturate(1.0f - (_1441 * 2.0f)), 0.1f), 1.0f) * 0.05f;
          _1708 = _1441;
          _1709 = (_1703 * _1416);
          _1710 = (_1703 * _1417);
          _1711 = (_1703 * _1418);
        } else {
          _1708 = _1441;
          _1709 = _1261;
          _1710 = _1262;
          _1711 = _1263;
        }
      } else {
        _1708 = _1441;
        _1709 = _1261;
        _1710 = _1262;
        _1711 = _1263;
      }
    }
  } else {
    _1267 = _143 + -0.5f;
    _1268 = _144 + -0.5f;
    _1708 = sqrt((_1268 * _1268) + (_1267 * _1267));
    _1709 = _1261;
    _1710 = _1262;
    _1711 = _1263;
  }
  _1714 = saturate((_1708 + -0.01f) * 1.010101f);  // [sem: expr_sat]
  _1719 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _1726 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_1719 < (uint)170000), _1719, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._vignetteIntensity;
  _1727 = WaveReadLaneFirst(_1726);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  _1729 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _1736 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_1729 < (uint)170000), _1729, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimHighlightProgress;
  _1737 = WaveReadLaneFirst(_1736);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  _1739 = 1.0f - ((((_1714 * _1714) * (3.0f - (_1714 * 2.0f))) * _1727) * _1737);
  _1746 = max(0.0f, (_1739 * (_1709 + _880)));
  _1747 = max(0.0f, (_1739 * (_1710 + _881)));
  _1748 = max(0.0f, (_1739 * (_1711 + _882)));
  _1749 = (uint)(SV_Position.y);
  _1751 = _etcParams.y;
  if (_1751 == 1.0f) {
    _1762 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _1749, 0)))).x) & 127)))) + 0.5f);
  } else {
    _1762 = 1.0f;
  }
  _1764 = _localToneMappingParams.w;
  _1765 = (_1764 > 0.0f);
  if (_1765) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_1746, _1747, _1748));
    _2025 = _rndx_tonemapped_color.x;
    _2026 = _rndx_tonemapped_color.y;
    _2027 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _2028 = _etcParams.z;
    if (_2028 == 0.0f) {
      _2031 = _etcParams.w;
      _2033 = 1.0f - abs(_2031);
      _2037 = saturate(_2031);  // [sem: _2031_sat]
      _2038 = (_2033 * _2025) + _2037;
      _2039 = (_2033 * _2026) + _2037;
      _2040 = (_2033 * _2027) + _2037;
      _2042 = _colorGradingParams.w;
      if (_2042 > 0.0f) {
        _2045 = saturate(_2042);  // [sem: _2042_sat]
        _2062 = (((max(0.0f, (1.0f - _2038)) - _2038) * _2045) + _2038);
        _2063 = (((max(0.0f, (1.0f - _2039)) - _2039) * _2045) + _2039);
        _2064 = (((max(0.0f, (1.0f - _2040)) - _2040) * _2045) + _2040);
      } else {
        _2062 = _2038;
        _2063 = _2039;
        _2064 = _2040;
      }
      _2065 = _userImageAdjust.x;
      _2066 = _userImageAdjust.y;
      _2070 = _2066 + 1.0f;
      _2074 = _2065 + 0.5f;
      _2075 = ((_2062 + -0.5f) * _2070) + _2074;
      _2076 = ((_2063 + -0.5f) * _2070) + _2074;
      _2077 = ((_2064 + -0.5f) * _2070) + _2074;
      _2079 = _colorBlind0.x;
      _2080 = _colorBlind0.y;
      _2081 = _colorBlind0.z;
      _2083 = _colorBlind1.x;
      _2084 = _colorBlind1.y;
      _2085 = _colorBlind1.z;
      _2087 = _colorBlind2.x;
      _2088 = _colorBlind2.y;
      _2089 = _colorBlind2.z;
      _2102 = _userImageAdjust.w;
      _2107 = 2.2f / ((min(max(_2102, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _2118 = exp2(log2(saturate(mad(_2081, _2077, mad(_2080, _2076, (_2079 * _2075))))) * _2107);
      _2119 = exp2(log2(saturate(mad(_2085, _2077, mad(_2084, _2076, (_2083 * _2075))))) * _2107);
      _2120 = exp2(log2(saturate(mad(_2089, _2077, mad(_2088, _2076, (_2087 * _2075))))) * _2107);
    } else {
      _2118 = _2025;
      _2119 = _2026;
      _2120 = _2027;
    }
  } else {
    _2118 = _1746;
    _2119 = _1747;
    _2120 = _1748;
  }
  if (_1751 > 1.0f) {
    _2129 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _2130 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_1751 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _2134 = saturate(1.0f - (dot(float2(_2129, _2130), float2(_2129, _2130)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _2139 = (_2134 * _2118);
    _2140 = (_2134 * _2119);
    _2141 = (_2134 * _2120);
  } else {
    _2139 = _2118;
    _2140 = _2119;
    _2141 = _2120;
  }
  _2142 = _etcParams.z;
  if (and(_1765, (_2142 > 0.0f))) {
    _2171 = select((_2139 <= 0.0031308f), (_2139 * 12.92f), (((pow(_2139, 0.41666666f)) * 1.055f) + -0.055f));
    _2172 = select((_2140 <= 0.0031308f), (_2140 * 12.92f), (((pow(_2140, 0.41666666f)) * 1.055f) + -0.055f));
    _2173 = select((_2141 <= 0.0031308f), (_2141 * 12.92f), (((pow(_2141, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _2171 = _2139;
    _2172 = _2140;
    _2173 = _2141;
  }
  if (!(!(_1751 >= 1.0f))) {
    _2177 = _viewDir.w;
    _2178 = (float)((uint)((uint)(_1749)));
    if (!(_2178 < _2177)) {
      _2182 = _screenSizeAndInvSize.y;
      if (!(_2178 >= (_2182 - _2177))) {
        _2187 = _2171;
        _2188 = _2172;
        _2189 = _2173;
      } else {
        _2187 = 0.0f;
        _2188 = 0.0f;
        _2189 = 0.0f;
      }
    } else {
      _2187 = 0.0f;
      _2188 = 0.0f;
      _2189 = 0.0f;
    }
  } else {
    _2187 = _2171;
    _2188 = _2172;
    _2189 = _2173;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_2187, _2188, _2189), _sunDirection.y, _moonDirection.y);
    _2187 = _rndx_final_color.x;
    _2188 = _rndx_final_color.y;
    _2189 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _2187;
  SV_Target.y = _2188;
  SV_Target.z = _2189;
  SV_Target.w = _1762;
  return SV_Target;
}
