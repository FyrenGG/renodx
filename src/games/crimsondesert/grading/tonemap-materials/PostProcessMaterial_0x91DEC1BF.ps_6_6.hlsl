struct PostProcessHousing_CDStruct {
  float _housingPreviewRatio;
  uint _housingValidColor;
  uint _housingInvalidColor;
  float3 _housingCollisionBBoxMin;
  float3 _housingCollisionBBoxMax;
  float3 _housingCollisionPivot;
  float _housingCollisionYaw;
};


Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t79, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t17, space36);

Texture2D<float4> __3__36__0__0__g_gbufferNormal : register(t56, space36);

Texture2D<uint> __3__36__0__0__g_CustomRenderPassValue : register(t50, space36);

Texture2D<float4> __3__36__0__0__g_CustomRenderPassDepth : register(t35, space36);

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

struct BindlessParameters_PostProcessHousing_CD {
  PostProcessHousing_CDStruct BindlessParameters_PostProcessHousing_CD;
};

typedef BindlessParameters_PostProcessHousing_CD BindlessParameters_PostProcessHousing_CD_t;
ConstantBuffer<BindlessParameters_PostProcessHousing_CD_t> BindlessParameters_PostProcessHousing_CD[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

static const float _global_0[4] = { 1.0f, -1.0f, 1.0f, -1.0f };
static const float _global_1[4] = { -1.0f, 1.0f, 1.0f, -1.0f };

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _26;
  float4 _32;
  int _36;
  float _43;
  float _44;
  float _45;
  float _46;
  float _47;
  float _48;
  int _49;
  float _56;
  float _57;
  float _58;
  float _59;
  float _60;
  float _61;
  int _62;
  float _69;
  float _70;
  float _71;
  float _72;
  float _73;
  float _74;
  uint2 _76;
  int _93;
  float _95;
  float _96;
  float4 _104;
  float _117;
  float _118;
  float _119;
  float _121;
  float _122;
  float _123;
  float _124;
  float _126;
  float _127;
  float _128;
  float _134;
  int _135;
  int _142;
  int _143;
  float _146;
  float _149;
  float _151;
  float _176;
  float _177;
  float _178;
  int _179;
  int _186;
  int _187;
  float _190;
  float _193;
  float _195;
  float _224;
  float _228;
  float _230;
  float _231;
  float _232;
  float _233;
  float _235;
  float _236;
  float _237;
  float _238;
  float _240;
  float _241;
  float _242;
  float _243;
  float _245;
  float _246;
  float _247;
  float _248;
  float _250;
  float _251;
  float _252;
  float _253;
  float _259;
  float _267;
  float _269;
  float _271;
  float _274;
  float _275;
  float _283;
  float _289;
  float _309;
  float _310;
  bool _345;
  float _411;
  float _448;
  float _449;
  int _450;
  float _540;
  float _716;
  float _717;
  float _718;
  float _719;
  float _720;
  float _721;
  float _763;
  float _968;
  float _969;
  float _970;
  float _1063;
  float _1064;
  float _1065;
  float _1119;
  float _1120;
  float _1121;
  float _1137;
  float _1138;
  float _1139;
  float _1169;
  float _1170;
  float _1171;
  float _1185;
  float _1186;
  float _1187;
  float _294;
  int _295;
  float _302;
  float _303;
  int _311;
  float _318;
  float _319;
  float _320;
  float _321;
  float _322;
  float _323;
  float _324;
  float _330;
  float _332;
  float _365;
  float _366;
  float _371;
  float _372;
  float _373;
  float _375;
  float _378;
  float _380;
  float _384;
  float _385;
  float _386;
  float _387;
  int _399;
  float _406;
  float _407;
  float _413;
  float _414;
  float _415;
  float _416;
  float _424;
  float _425;
  float _426;
  float _427;
  float _428;
  float _429;
  float _440;
  float _441;
  float _455;
  float _456;
  uint2 _458;
  int _477;
  int _480;
  float _487;
  float _488;
  float _489;
  float _490;
  float _491;
  float _492;
  float _494;
  float _495;
  float _504;
  float _506;
  float _507;
  float _509;
  float _510;
  float _512;
  float _513;
  float _515;
  float _516;
  float _518;
  float _519;
  int _532;
  float _536;
  float _538;
  int _541;
  float _548;
  float _549;
  float _550;
  float _551;
  float _552;
  float _553;
  float _555;
  float _556;
  float _564;
  float _566;
  float _567;
  float _569;
  float _570;
  float _572;
  float _573;
  float _575;
  float _576;
  uint2 _588;
  int _607;
  float _616;
  float _624;
  float _625;
  float _626;
  float _627;
  float _628;
  float _635;
  float _636;
  float _637;
  float _641;
  int _652;
  float _656;
  float _657;
  float _658;
  float _659;
  float _660;
  float _667;
  float _668;
  float _669;
  float _673;
  int _684;
  float _688;
  float _689;
  float _690;
  float _691;
  float _692;
  float _699;
  float _700;
  float _701;
  float _705;
  int _722;
  float _729;
  float _730;
  int _732;
  float _739;
  float _740;
  float _743;
  float _745;
  float _747;
  float _749;
  uint _750;
  float _752;
  float _765;
  bool _766;
  float _769;
  float _771;
  float _772;
  float _795;
  float _796;
  float _797;
  float _799;
  float _800;
  float _801;
  float _803;
  float _804;
  float _805;
  float _821;
  float _822;
  float _823;
  float _824;
  float _825;
  float _832;
  float _833;
  float _834;
  float _853;
  float _854;
  float _855;
  float _856;
  float _857;
  float _858;
  float _859;
  float _860;
  float _861;
  float _907;
  float _908;
  float _909;
  float _910;
  float _911;
  float _912;
  float _913;
  float _915;
  int _917;
  float _921;
  float _930;
  float _931;
  float _932;
  float _933;
  float _939;
  float _942;
  float _949;
  float _950;
  float _951;
  float _980;
  float _1005;
  float _1006;
  float _1007;
  float _1026;
  float _1027;
  float _1028;
  float _1029;
  float _1032;
  float _1034;
  float _1038;
  float _1039;
  float _1040;
  float _1041;
  float _1043;
  float _1046;
  float _1066;
  float _1067;
  float _1071;
  float _1075;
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
  float _1103;
  float _1108;
  float _1127;
  float _1128;
  float _1132;
  float _1140;
  float _1175;
  float _1176;
  float _1180;
  int __loop_jump_target = -1;
  _26 = _materialIndex;
  _32 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _36 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _43 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_36 < (uint)170000), _36, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMin.x;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _44 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_36 < (uint)170000), _36, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMin.y;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _45 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_36 < (uint)170000), _36, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMin.z;
  _46 = WaveReadLaneFirst(_43);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _47 = WaveReadLaneFirst(_44);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _48 = WaveReadLaneFirst(_45);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _49 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _56 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_49 < (uint)170000), _49, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMax.x;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _57 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_49 < (uint)170000), _49, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMax.y;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _58 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_49 < (uint)170000), _49, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMax.z;
  _59 = WaveReadLaneFirst(_56);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _60 = WaveReadLaneFirst(_57);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _61 = WaveReadLaneFirst(_58);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _62 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _69 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_62 < (uint)170000), _62, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _70 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_62 < (uint)170000), _62, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _71 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_62 < (uint)170000), _62, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z;
  _72 = WaveReadLaneFirst(_69);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _73 = WaveReadLaneFirst(_70);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _74 = WaveReadLaneFirst(_71);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_76.x, _76.y);
  _93 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_76.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_76.y))))))) + 0.5f) * TEXCOORD.y)), 0)))).x) & 255;
  _95 = _bufferSizeAndInvSize.x;
  _96 = _bufferSizeAndInvSize.y;
  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _104 = __3__36__0__0__g_gbufferNormal.Load(int3(((int)((uint)((_95 * TEXCOORD.x) + -0.5f))), ((int)((uint)((_96 * TEXCOORD.y) + -0.5f))), 0));
  _117 = (saturate(_104.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _118 = (saturate(_104.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _119 = (saturate(_104.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _121 = rsqrt(dot(float3(_117, _118, _119), float3(_117, _118, _119)));  // [sem: invLength]
  _122 = _121 * _117;
  _123 = _121 * _118;
  _124 = _119 * _121;
  _126 = _viewDir.x;
  _127 = _viewDir.y;
  _128 = _viewDir.z;
  _134 = 1.0f - abs(dot(float3(_122, _123, _124), float3((-0.0f - _126), (-0.0f - _127), (-0.0f - _128))));
  _135 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _142 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_135 < (uint)170000), _135, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingValidColor;
  _143 = WaveReadLaneFirst(_142);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _146 = (float)((uint)((uint)(((uint)((uint)(_143)) >> 16) & 255)));
  _149 = (float)((uint)((uint)(((uint)((uint)(_143)) >> 8) & 255)));
  _151 = (float)((uint)((uint)(_143 & 255)));
  _176 = select(((_146 * 0.003921569f) < 0.04045f), (_146 * 0.000303527f), exp2(log2((_146 * 0.003717127f) + 0.052132703f) * 2.4f));
  _177 = select(((_149 * 0.003921569f) < 0.04045f), (_149 * 0.000303527f), exp2(log2((_149 * 0.003717127f) + 0.052132703f) * 2.4f));
  _178 = select(((_151 * 0.003921569f) < 0.04045f), (_151 * 0.000303527f), exp2(log2((_151 * 0.003717127f) + 0.052132703f) * 2.4f));
  _179 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _186 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_179 < (uint)170000), _179, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingInvalidColor;
  _187 = WaveReadLaneFirst(_186);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _190 = (float)((uint)((uint)(((uint)((uint)(_187)) >> 16) & 255)));
  _193 = (float)((uint)((uint)(((uint)((uint)(_187)) >> 8) & 255)));
  _195 = (float)((uint)((uint)(_187 & 255)));
  _224 = _time.x;
  _228 = (sin(_224 * 3.1415927f) * 0.3f) + 0.70000005f;
  _230 = (TEXCOORD.x * 2.0f) + -1.0f;
  _231 = TEXCOORD.y * 2.0f;
  _232 = 1.0f - _231;
  _233 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
  _235 = _invViewProj[0].x;
  _236 = _invViewProj[1].x;
  _237 = _invViewProj[2].x;
  _238 = _invViewProj[3].x;
  _240 = _invViewProj[0].y;
  _241 = _invViewProj[1].y;
  _242 = _invViewProj[2].y;
  _243 = _invViewProj[3].y;
  _245 = _invViewProj[0].z;
  _246 = _invViewProj[1].z;
  _247 = _invViewProj[2].z;
  _248 = _invViewProj[3].z;
  _250 = _invViewProj[0].w;
  _251 = _invViewProj[1].w;
  _252 = _invViewProj[2].w;
  _253 = _invViewProj[3].w;
  _259 = mad(_241, _232, (_236 * _230));
  _267 = mad(_243, _232, (_238 * _230));
  _269 = mad(_248, _233, _267) + _253;
  _271 = (mad(_246, _233, _259) + _251) / _269;
  _274 = _customRenderPassSizeInvSize.x;
  _275 = _customRenderPassSizeInvSize.y;
  _283 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_274 * TEXCOORD.x)), ((int)(_275 * TEXCOORD.y)), 0)))).x));
  _289 = ((mad(_246, _283, _259) + _251) / (mad(_248, _283, _267) + _253)) - _73;
  if (_289 > -0.05f) {
    _294 = saturate((_289 + 0.05f) * 10.0f);  // [sem: expr_sat]
    _295 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessHousing_CD_load]
    _302 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_295 < (uint)170000), _295, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio;
    _303 = WaveReadLaneFirst(_302);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
    _309 = ((((_134 * 0.1f) * _228) * _294) * _303);
    _310 = _294;
  } else {
    _309 = 0.0f;
    _310 = _289;
  }
  _311 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _318 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_311 < (uint)170000), _311, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionYaw;
  _319 = WaveReadLaneFirst(_318);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _320 = _319 * 0.017453292f;
  _321 = sin(_320);
  _322 = cos(_320);
  _323 = ((mad(_245, _233, mad(_240, _232, (_235 * _230))) + _250) / _269) - _72;
  _324 = ((mad(_247, _233, mad(_242, _232, (_237 * _230))) + _252) / _269) - _74;
  _330 = ((_322 * _323) - (_321 * _324)) + _72;
  _332 = ((_321 * _323) + _74) + (_322 * _324);
  if (and((_271 < _60), and((_330 < _59), (_330 > _46)))) {
    _345 = and((_332 > _48), and((_271 > _47), (_332 < _61)));
  } else {
    _345 = false;
  }
  if (_345) {
    _365 = saturate((1.0f - abs(_59 - _46)) + (abs(_330 - ((_59 + _46) * 0.5f)) * 2.0f));  // [sem: expr_sat]
    _366 = saturate((1.0f - abs(_61 - _48)) + (abs(_332 - ((_61 + _48) * 0.5f)) * 2.0f));  // [sem: expr_sat]
    _371 = -0.0f - _320;
    _372 = sin(_371);
    _373 = cos(_371);
    _375 = rsqrt(dot(float3(_373, 0.0f, _372), float3(_373, 0.0f, _372)));  // [sem: invLength]
    _378 = -0.0f - _372;
    _380 = rsqrt(dot(float3(_378, 0.0f, _373), float3(_378, 0.0f, _373)));  // [sem: invLength]
    _384 = rsqrt(dot(float3(_122, _123, _124), float3(_122, _123, _124)));  // [sem: invLength]
    _385 = _384 * _122;
    _386 = _384 * _123;
    _387 = _384 * _124;
    _399 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessHousing_CD_load]
    _406 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_399 < (uint)170000), _399, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio;
    _407 = WaveReadLaneFirst(_406);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
    _411 = ((max((((_365 * _365) * _365) * select((abs(dot(float3(_385, _386, _387), float3((_375 * _373), 0.0f, (_375 * _372)))) < 0.97f), 1.0f, 0.0f)), (((_366 * _366) * _366) * select((abs(dot(float3(_385, _386, _387), float3((_380 * _378), 0.0f, (_380 * _373)))) < 0.97f), 1.0f, 0.0f))) * _134) * _407);
  } else {
    _411 = 0.0f;
  }
  _413 = _housingPreviewState;
  _414 = select(((_190 * 0.003921569f) < 0.04045f), (_190 * 0.000303527f), exp2(log2((_190 * 0.003717127f) + 0.052132703f) * 2.4f)) - _176;
  _415 = select(((_193 * 0.003921569f) < 0.04045f), (_193 * 0.000303527f), exp2(log2((_193 * 0.003717127f) + 0.052132703f) * 2.4f)) - _177;
  _416 = select(((_195 * 0.003921569f) < 0.04045f), (_195 * 0.000303527f), exp2(log2((_195 * 0.003717127f) + 0.052132703f) * 2.4f)) - _178;
  _424 = _exposure0.x;
  _425 = max(0.001f, _424);
  _426 = ((_413 * _414) + _176) / _425;
  _427 = ((_413 * _415) + _177) / _425;
  _428 = ((_413 * _416) + _178) / _425;
  _429 = saturate(_411);  // [sem: _411_sat]
  _440 = _screenSizeAndInvSize.z;
  _441 = _screenSizeAndInvSize.w;
  _448 = -1.0f;
  _449 = 1.0f;
  _450 = 0;
  while(true) {
    _455 = saturate((_449 * _440) + TEXCOORD.x);  // [sem: expr_sat]
    _456 = saturate((_448 * _441) + TEXCOORD.y);  // [sem: expr_sat]
    __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_458.x, _458.y);
    _477 = _renderPassHousing;
    bool __branch_chain_447;
    if (!(((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_458.x))))))) + 0.5f) * _455)), ((int)((((float)((int)((int)((float)((int)((int)(_458.y))))))) + 0.5f) * _456)), 0)))).x) & 255) == _477)) {
      __branch_chain_447 = true;
    } else {
      _480 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessHousing_CD_load]
      _487 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_480 < (uint)170000), _480, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x;
      // [sem: bindlessParameters_PostProcessHousing_CD_load]
      _488 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_480 < (uint)170000), _480, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y;
      // [sem: bindlessParameters_PostProcessHousing_CD_load]
      _489 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_480 < (uint)170000), _480, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z;
      _490 = WaveReadLaneFirst(_487);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
      _491 = WaveReadLaneFirst(_488);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
      _492 = WaveReadLaneFirst(_489);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
      _494 = _customRenderPassSizeInvSize.x;
      _495 = _customRenderPassSizeInvSize.y;
      _504 = (_455 * 2.0f) + -1.0f;
      _506 = 1.0f - (_456 * 2.0f);
      _507 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_494 * _455)), ((int)(_495 * _456)), 0)))).x));
      _509 = _invViewProj[1].x;
      _510 = _invViewProj[3].x;
      _512 = _invViewProj[1].y;
      _513 = _invViewProj[3].y;
      _515 = _invViewProj[1].z;
      _516 = _invViewProj[3].z;
      _518 = _invViewProj[1].w;
      _519 = _invViewProj[3].w;
      if (!((((mad(_515, _507, mad(_512, _506, (_509 * _504))) + _518) / (mad(_516, _507, mad(_513, _506, (_510 * _504))) + _519)) - _491) >= -0.05f)) {
        __branch_chain_447 = true;
      } else {
        _540 = 1.0f;
        __branch_chain_447 = false;
      }
    }
    if (__branch_chain_447) {
      _532 = (int)(_450) + (int)(1);
      if ((int)_532 < (int)4) {
        _536 = _global_0[min((uint)(_532), 3u)];
        _538 = _global_1[min((uint)(_532), 3u)];
        _448 = _538;
        _449 = _536;
        _450 = _532;
        continue;
      } else {
        _540 = 0.0f;
      }
    }
    break;
    break;
  }
  _541 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _548 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_541 < (uint)170000), _541, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _549 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_541 < (uint)170000), _541, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _550 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_541 < (uint)170000), _541, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z;
  _551 = WaveReadLaneFirst(_548);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _552 = WaveReadLaneFirst(_549);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _553 = WaveReadLaneFirst(_550);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _555 = _customRenderPassSizeInvSize.x;
  _556 = _customRenderPassSizeInvSize.y;
  _564 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_555 * TEXCOORD.x)), ((int)(_556 * TEXCOORD.y)), 0)))).x));
  _566 = _invViewProj[1].x;
  _567 = _invViewProj[3].x;
  _569 = _invViewProj[1].y;
  _570 = _invViewProj[3].y;
  _572 = _invViewProj[1].z;
  _573 = _invViewProj[3].z;
  _575 = _invViewProj[1].w;
  _576 = _invViewProj[3].w;
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_588.x, _588.y);
  _607 = _renderPassHousing;
  if (_93 == _607) {
    _616 = _housingPreviewState;
    _624 = _exposure0.x;
    _625 = max(0.001f, _624);
    _626 = ((_616 * _414) + _176) / _625;
    _627 = ((_616 * _415) + _177) / _625;
    _628 = ((_616 * _416) + _178) / _625;
    _635 = ((_626 - _32.x) * _309) + _32.x;
    _636 = ((_627 - _32.y) * _309) + _32.y;
    _637 = ((_628 - _32.z) * _309) + _32.z;
    _641 = _411 * select(((1.0f - _310) < 0.001f), 0.0f, 1.0f);
    _716 = _626;
    _717 = _627;
    _718 = _628;
    _719 = (lerp(_635, _626, _641));  // [sem: blended]
    _720 = (lerp(_636, _627, _641));  // [sem: blended]
    _721 = (lerp(_637, _628, _641));  // [sem: blended]
  } else {
    _652 = _renderPassHousingSelected;
    if (_93 == _652) {
      _656 = _exposure0.x;
      _657 = max(0.001f, _656);
      _658 = _176 / _657;
      _659 = _177 / _657;
      _660 = _178 / _657;
      _667 = ((_658 - _32.x) * _309) + _32.x;
      _668 = ((_659 - _32.y) * _309) + _32.y;
      _669 = ((_660 - _32.z) * _309) + _32.z;
      _673 = _411 * select(((1.0f - _310) < 0.001f), 0.0f, 1.0f);
      _716 = _658;
      _717 = _659;
      _718 = _660;
      _719 = (lerp(_667, _658, _673));  // [sem: blended]
      _720 = (lerp(_668, _659, _673));  // [sem: blended]
      _721 = (lerp(_669, _660, _673));  // [sem: blended]
    } else {
      _684 = _renderPassHousingHover;
      if (_93 == _684) {
        _688 = _exposure0.x;
        _689 = max(0.001f, _688);
        _690 = _176 / _689;
        _691 = _177 / _689;
        _692 = _178 / _689;
        _699 = ((_690 - _32.x) * _309) + _32.x;
        _700 = ((_691 - _32.y) * _309) + _32.y;
        _701 = ((_692 - _32.z) * _309) + _32.z;
        _705 = _411 * select(((1.0f - _310) < 0.001f), 0.0f, 1.0f);
        _716 = _690;
        _717 = _691;
        _718 = _692;
        _719 = (lerp(_699, _690, _705));  // [sem: blended]
        _720 = (lerp(_700, _691, _705));  // [sem: blended]
        _721 = (lerp(_701, _692, _705));  // [sem: blended]
      } else {
        _716 = _426;
        _717 = _427;
        _718 = _428;
        _719 = ((_429 * (_426 - _32.x)) + _32.x);  // [sem: blended]
        _720 = ((_429 * (_427 - _32.y)) + _32.y);  // [sem: blended]
        _721 = ((_429 * (_428 - _32.z)) + _32.z);  // [sem: blended]
      }
    }
  }
  _722 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _729 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_722 < (uint)170000), _722, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio;
  _730 = WaveReadLaneFirst(_729);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _732 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _739 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_732 < (uint)170000), _732, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio;
  _740 = WaveReadLaneFirst(_739);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _743 = ((((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y)))).w) * 0.4f) * _740) + (_730 * (_540 - select(and(((((mad(_572, _564, mad(_569, _232, (_566 * _230))) + _575) / (mad(_573, _564, mad(_570, _232, (_567 * _230))) + _576)) - _552) >= -0.05f), (((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_588.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_588.y))))))) + 0.5f) * TEXCOORD.y)), 0)))).x) & 255) == _607)), 1.0f, 0.0f)))) * _228;
  _745 = (_743 * _716) + _719;
  _747 = (_743 * _717) + _720;
  _749 = (_743 * _718) + _721;
  _750 = (uint)(SV_Position.y);
  _752 = _etcParams.y;
  if (_752 == 1.0f) {
    _763 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _750, 0)))).x) & 127)))) + 0.5f);
  } else {
    _763 = 1.0f;
  }
  _765 = _localToneMappingParams.w;
  _766 = (_765 > 0.0f);
  if (_766) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_745, _747, _749));
    _1026 = _rndx_tonemapped_color.x;
    _1027 = _rndx_tonemapped_color.y;
    _1028 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _1029 = _etcParams.z;
    if (_1029 == 0.0f) {
      _1032 = _etcParams.w;
      _1034 = 1.0f - abs(_1032);
      _1038 = saturate(_1032);  // [sem: _1032_sat]
      _1039 = (_1034 * _1026) + _1038;
      _1040 = (_1034 * _1027) + _1038;
      _1041 = (_1034 * _1028) + _1038;
      _1043 = _colorGradingParams.w;
      if (_1043 > 0.0f) {
        _1046 = saturate(_1043);  // [sem: _1043_sat]
        _1063 = (((max(0.0f, (1.0f - _1039)) - _1039) * _1046) + _1039);
        _1064 = (((max(0.0f, (1.0f - _1040)) - _1040) * _1046) + _1040);
        _1065 = (((max(0.0f, (1.0f - _1041)) - _1041) * _1046) + _1041);
      } else {
        _1063 = _1039;
        _1064 = _1040;
        _1065 = _1041;
      }
      _1066 = _userImageAdjust.x;
      _1067 = _userImageAdjust.y;
      _1071 = _1067 + 1.0f;
      _1075 = _1066 + 0.5f;
      _1076 = ((_1063 + -0.5f) * _1071) + _1075;
      _1077 = ((_1064 + -0.5f) * _1071) + _1075;
      _1078 = ((_1065 + -0.5f) * _1071) + _1075;
      _1080 = _colorBlind0.x;
      _1081 = _colorBlind0.y;
      _1082 = _colorBlind0.z;
      _1084 = _colorBlind1.x;
      _1085 = _colorBlind1.y;
      _1086 = _colorBlind1.z;
      _1088 = _colorBlind2.x;
      _1089 = _colorBlind2.y;
      _1090 = _colorBlind2.z;
      _1103 = _userImageAdjust.w;
      _1108 = 2.2f / ((min(max(_1103, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1119 = exp2(log2(saturate(mad(_1082, _1078, mad(_1081, _1077, (_1080 * _1076))))) * _1108);
      _1120 = exp2(log2(saturate(mad(_1086, _1078, mad(_1085, _1077, (_1084 * _1076))))) * _1108);
      _1121 = exp2(log2(saturate(mad(_1090, _1078, mad(_1089, _1077, (_1088 * _1076))))) * _1108);
    } else {
      _1119 = _1026;
      _1120 = _1027;
      _1121 = _1028;
    }
  } else {
    _1119 = _745;
    _1120 = _747;
    _1121 = _749;
  }
  if (_752 > 1.0f) {
    _1127 = abs(_230);
    _1128 = abs(_231 + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_752 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _1132 = saturate(1.0f - (dot(float2(_1127, _1128), float2(_1127, _1128)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _1137 = (_1132 * _1119);
    _1138 = (_1132 * _1120);
    _1139 = (_1132 * _1121);
  } else {
    _1137 = _1119;
    _1138 = _1120;
    _1139 = _1121;
  }
  _1140 = _etcParams.z;
  if (and(_766, (_1140 > 0.0f))) {
    _1169 = select((_1137 <= 0.0031308f), (_1137 * 12.92f), (((pow(_1137, 0.41666666f)) * 1.055f) + -0.055f));
    _1170 = select((_1138 <= 0.0031308f), (_1138 * 12.92f), (((pow(_1138, 0.41666666f)) * 1.055f) + -0.055f));
    _1171 = select((_1139 <= 0.0031308f), (_1139 * 12.92f), (((pow(_1139, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1169 = _1137;
    _1170 = _1138;
    _1171 = _1139;
  }
  if (!(!(_752 >= 1.0f))) {
    _1175 = _viewDir.w;
    _1176 = (float)((uint)((uint)(_750)));
    if (!(_1176 < _1175)) {
      _1180 = _screenSizeAndInvSize.y;
      if (!(_1176 >= (_1180 - _1175))) {
        _1185 = _1169;
        _1186 = _1170;
        _1187 = _1171;
      } else {
        _1185 = 0.0f;
        _1186 = 0.0f;
        _1187 = 0.0f;
      }
    } else {
      _1185 = 0.0f;
      _1186 = 0.0f;
      _1187 = 0.0f;
    }
  } else {
    _1185 = _1169;
    _1186 = _1170;
    _1187 = _1171;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_1185, _1186, _1187), _sunDirection.y, _moonDirection.y);
    _1185 = _rndx_final_color.x;
    _1186 = _rndx_final_color.y;
    _1187 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _1185;
  SV_Target.y = _1186;
  SV_Target.z = _1187;
  SV_Target.w = _763;
  return SV_Target;
}
