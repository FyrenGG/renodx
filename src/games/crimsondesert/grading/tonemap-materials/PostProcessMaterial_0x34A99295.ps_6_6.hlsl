struct PostProcessInteraction_CDStruct {
  uint _lineTex;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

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

struct BindlessParameters_PostProcessInteraction_CD {
  PostProcessInteraction_CDStruct BindlessParameters_PostProcessInteraction_CD;
};

typedef BindlessParameters_PostProcessInteraction_CD BindlessParameters_PostProcessInteraction_CD_t;
ConstantBuffer<BindlessParameters_PostProcessInteraction_CD_t> BindlessParameters_PostProcessInteraction_CD[] : register(b0, space100);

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
  uint2 _28;
  int _45;
  float4 _48;
  int _53;
  float _103;
  float _104;
  float _523;
  float _524;
  float _525;
  float _539;
  float _744;
  float _745;
  float _746;
  float _839;
  float _840;
  float _841;
  float _895;
  float _896;
  float _897;
  float _916;
  float _917;
  float _918;
  float _948;
  float _949;
  float _950;
  float _964;
  float _965;
  float _966;
  int _58;
  int _61;
  int _68;
  int _69;
  float _83;
  float _87;
  float _88;
  int _106;
  float _110;
  float _111;
  float _115;
  float _116;
  int _120;
  float4 _122;
  float _124;
  float _125;
  float _131;
  float _133;
  float _134;
  float _136;
  float _137;
  float _138;
  float _139;
  float _141;
  float _142;
  float _143;
  float _144;
  float _146;
  float _147;
  float _148;
  float _149;
  float _151;
  float _152;
  float _153;
  float _154;
  float _170;
  float _174;
  float _180;
  float _181;
  float _197;
  float _201;
  float _202;
  int _205;
  float _210;
  float _212;
  float _213;
  float _214;
  float _218;
  float _222;
  float _226;
  float _229;
  float _233;
  float _239;
  float _240;
  float _252;
  float _256;
  float _257;
  float _258;
  float _259;
  float _260;
  float _261;
  float _264;
  float _267;
  float _270;
  float _272;
  float _273;
  float _274;
  float _275;
  float _277;
  float _278;
  float _279;
  float _284;
  float _298;
  float _300;
  float _304;
  float _307;
  float _315;
  float _316;
  float _321;
  float _322;
  float _324;
  float _330;
  float _331;
  float _332;
  float _333;
  float _334;
  float _339;
  float _340;
  float _341;
  float _349;
  int _367;
  float _371;
  float _372;
  uint _377;
  uint _378;
  uint4 _380;
  float4 _383;
  float _401;
  float _402;
  float _403;
  float _405;
  float _406;
  float _407;
  float _408;
  float _411;
  float _412;
  float _415;
  float _416;
  float _420;
  float _422;
  float _423;
  float _424;
  float _425;
  float _427;
  float _430;
  float _431;
  float _432;
  float _433;
  float _442;
  float _446;
  float _450;
  float _452;
  float _453;
  float _454;
  float _455;
  float _457;
  float _458;
  float _459;
  float _464;
  float _478;
  float _480;
  float _481;
  float _488;
  float _491;
  float _502;
  float _507;
  float _508;
  float _515;
  uint _526;
  float _528;
  float _541;
  bool _542;
  float _545;
  float _547;
  float _548;
  float _571;
  float _572;
  float _573;
  float _575;
  float _576;
  float _577;
  float _579;
  float _580;
  float _581;
  float _597;
  float _598;
  float _599;
  float _600;
  float _601;
  float _608;
  float _609;
  float _610;
  float _629;
  float _630;
  float _631;
  float _632;
  float _633;
  float _634;
  float _635;
  float _636;
  float _637;
  float _683;
  float _684;
  float _685;
  float _686;
  float _687;
  float _688;
  float _689;
  float _691;
  int _693;
  float _697;
  float _706;
  float _707;
  float _708;
  float _709;
  float _715;
  float _718;
  float _725;
  float _726;
  float _727;
  float _756;
  float _781;
  float _782;
  float _783;
  float _802;
  float _803;
  float _804;
  float _805;
  float _808;
  float _810;
  float _814;
  float _815;
  float _816;
  float _817;
  float _819;
  float _822;
  float _842;
  float _843;
  float _847;
  float _851;
  float _852;
  float _853;
  float _854;
  float _856;
  float _857;
  float _858;
  float _860;
  float _861;
  float _862;
  float _864;
  float _865;
  float _866;
  float _879;
  float _884;
  float _906;
  float _907;
  float _911;
  float _919;
  float _954;
  float _955;
  float _959;
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_28.x, _28.y);
  _45 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_28.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_28.y))))))) + 0.5f) * TEXCOORD.y)), 0)))).x) & 255;
  _48 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _53 = _renderPassInteraction;
  if (_45 == _53) {
    _58 = _materialIndex;
    _61 = WaveReadLaneFirst(_58);
    // [sem: bindlessParameters_PostProcessInteraction_CD_load]
    _68 = BindlessParameters_PostProcessInteraction_CD[((int)((uint)((uint)(select(((uint)_61 < (uint)170000), _61, 0))) + (uint)(0)))].BindlessParameters_PostProcessInteraction_CD._lineTex;
    _69 = WaveReadLaneFirst(_68);  // [sem: bindlessParameters_PostProcessInteraction_CD_load_derived]
    _83 = _nearFarProj.x;
    _87 = _customRenderPassSizeInvSize.x;
    _88 = _customRenderPassSizeInvSize.y;
    _103 = (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_69 < (uint)65000), _69, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((TEXCOORD.x * 50.0f), (TEXCOORD.y * 50.0f))))).x);
    // [sem: expr_sat]
    _104 = saturate(ceil(((_83 / max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x))) + 0.05f) - (_83 / max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_87 * TEXCOORD.x)), ((int)(_88 * TEXCOORD.y)), 0)))).x)))));
  } else {
    _103 = 0.0f;
    _104 = 0.0f;  // [sem: expr_sat]
  }
  _106 = _renderPassInteraction;
  if (_45 == _106) {
    _110 = _srcTargetSizeAndInv.x;
    _111 = _srcTargetSizeAndInv.y;
    _115 = _customRenderPassSizeInvSize.x;
    _116 = _customRenderPassSizeInvSize.y;
    _120 = (int)(_116 * TEXCOORD.y);
    _122 = __3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_115 * (TEXCOORD.x - (0.1f / _110)))), _120, 0));  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load]
    _124 = 2.2f / _110;
    _125 = TEXCOORD.x - _124;
    _131 = (_125 * 2.0f) + -1.0f;
    _133 = 1.0f - (TEXCOORD.y * 2.0f);
    _134 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_125 * _115)), _120, 0)))).x));
    _136 = _invViewProj[0].x;
    _137 = _invViewProj[1].x;
    _138 = _invViewProj[2].x;
    _139 = _invViewProj[3].x;
    _141 = _invViewProj[0].y;
    _142 = _invViewProj[1].y;
    _143 = _invViewProj[2].y;
    _144 = _invViewProj[3].y;
    _146 = _invViewProj[0].z;
    _147 = _invViewProj[1].z;
    _148 = _invViewProj[2].z;
    _149 = _invViewProj[3].z;
    _151 = _invViewProj[0].w;
    _152 = _invViewProj[1].w;
    _153 = _invViewProj[2].w;
    _154 = _invViewProj[3].w;
    _170 = mad(_149, _134, mad(_144, _133, (_139 * _131))) + _154;
    _174 = _124 + TEXCOORD.x;
    _180 = (_174 * 2.0f) + -1.0f;
    _181 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_174 * _115)), _120, 0)))).x));
    _197 = mad(_149, _181, mad(_144, _133, (_139 * _180))) + _154;
    _201 = 2.2f / _111;
    _202 = TEXCOORD.y - _201;
    _205 = (int)(_115 * TEXCOORD.x);
    _210 = (TEXCOORD.x * 2.0f) + -1.0f;
    _212 = 1.0f - (_202 * 2.0f);
    _213 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(_205, ((int)(_202 * _116)), 0)))).x));
    _214 = _136 * _210;
    _218 = _137 * _210;
    _222 = _138 * _210;
    _226 = _139 * _210;
    _229 = mad(_149, _213, mad(_144, _212, _226)) + _154;
    _233 = _201 + TEXCOORD.y;
    _239 = 1.0f - (_233 * 2.0f);
    _240 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(_205, ((int)(_233 * _116)), 0)))).x));
    _252 = mad(_149, _240, mad(_144, _239, _226)) + _154;
    _256 = ((mad(_146, _240, mad(_141, _239, _214)) + _151) / _252) - ((mad(_146, _213, mad(_141, _212, _214)) + _151) / _229);
    _257 = ((mad(_147, _240, mad(_142, _239, _218)) + _152) / _252) - ((mad(_147, _213, mad(_142, _212, _218)) + _152) / _229);
    _258 = ((mad(_148, _240, mad(_143, _239, _222)) + _153) / _252) - ((mad(_148, _213, mad(_143, _212, _222)) + _153) / _229);
    _259 = ((mad(_146, _181, mad(_141, _133, (_136 * _180))) + _151) / _197) - ((mad(_146, _134, mad(_141, _133, (_136 * _131))) + _151) / _170);
    _260 = ((mad(_147, _181, mad(_142, _133, (_137 * _180))) + _152) / _197) - ((mad(_147, _134, mad(_142, _133, (_137 * _131))) + _152) / _170);
    _261 = ((mad(_148, _181, mad(_143, _133, (_138 * _180))) + _153) / _197) - ((mad(_148, _134, mad(_143, _133, (_138 * _131))) + _153) / _170);
    _264 = (_258 * _260) - (_257 * _261);
    _267 = (_256 * _261) - (_258 * _259);
    _270 = (_257 * _259) - (_256 * _260);
    _272 = rsqrt(dot(float3(_264, _267, _270), float3(_264, _267, _270)));  // [sem: invLength]
    _273 = _264 * _272;
    _274 = _267 * _272;
    _275 = _270 * _272;
    _277 = _viewDir.x;
    _278 = _viewDir.y;
    _279 = _viewDir.z;
    _284 = saturate(dot(float3(_273, _274, _275), float3((-0.0f - _277), (-0.0f - _278), (-0.0f - _279))));  // [sem: expr_sat]
    _298 = _time.x;
    _300 = frac(_298 * 0.4f);
    _304 = abs((1.999f - _284) - (_300 * 2.5f));
    _307 = saturate(1.0f - (_304 * 5.0f));  // [sem: expr_sat]
    // [sem: expr_sat]
    _315 = saturate((saturate(((2.0f - _284) * _103) + exp2(log2(1.0f - _284) * 4.0f)) * _122.x) * (_307 - (_307 * _300)));
    _316 = _315 * _104;
    _321 = _exposure2.x;
    _322 = _122.x * 50.0f;  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load_derived]
    _324 = saturate(_322 * _322);  // [sem: expr_sat]
    _330 = saturate(1.0f - (_304 * 1.25f)) * _324;
    _331 = _330 * 0.002f;
    _332 = _331 * _48.x;
    _333 = _331 * _48.y;
    _334 = _331 * _48.z;
    _339 = (_321 * 5000.0f) * (lerp(_316, _315, 2.0f));
    _340 = (_324 - (_324 * _104)) * _321;
    _341 = _340 * 2.0f;
    _349 = (_340 * 8.0f) * saturate(exp2(log2(1.0f - abs(dot(float3(_273, _274, _275), float3(_277, _278, _279)))) * 2.5f));
    _523 = (((((_339 + _48.x) - (_330 * _48.x)) + _332) + _349) + ((1.0f - _332) * _341));
    _524 = (((((_339 + _48.y) - (_330 * _48.y)) + _333) + _349) + ((1.0f - _333) * _341));
    _525 = (((((_48.z - (_330 * _48.z)) + _339) + _334) + _349) + ((1.0f - _334) * _341));
  } else {
    _367 = _renderPassDetectObjective;
    if (_45 == _367) {
      _371 = _bufferSizeAndInvSize.x;
      _372 = _bufferSizeAndInvSize.y;
      _377 = (uint)((_371 * TEXCOORD.x) + -0.5f);
      _378 = (uint)((_372 * TEXCOORD.y) + -0.5f);
      _380 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_377, _378, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
      _383 = __3__36__0__0__g_gbufferNormal.Load(int3(_377, _378, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
      _401 = (saturate(_383.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
      _402 = (saturate(_383.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
      _403 = (saturate(_383.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
      _405 = rsqrt(dot(float3(_401, _402, _403), float3(_401, _402, _403)));  // [sem: invLength]
      _406 = _405 * _401;
      _407 = _405 * _402;
      _408 = _403 * _405;
      _411 = (((float)((uint)((uint)(((uint)((uint)(_380.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
      _412 = (((float)((uint)((uint)(_380.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
      _415 = (_411 + _412) * 0.5f;
      _416 = (_411 - _412) * 0.5f;
      _420 = (1.0f - abs(_415)) - abs(_416);
      _422 = rsqrt(dot(float3(_415, _416, _420), float3(_415, _416, _420)));  // [sem: invLength]
      _423 = _422 * _415;
      _424 = _422 * _416;
      _425 = _422 * _420;
      _427 = select((_408 >= 0.0f), 1.0f, -1.0f);
      _430 = -0.0f - (1.0f / (_427 + _408));
      _431 = _407 * _430;
      _432 = _431 * _406;
      _433 = _427 * _406;
      _442 = mad(_425, _406, mad(_424, _432, ((((_433 * _406) * _430) + 1.0f) * _423)));
      _446 = mad(_425, _407, mad(_424, (_427 + (_431 * _407)), ((_423 * _427) * _432)));
      _450 = mad(_425, _408, mad(_424, (-0.0f - _407), (-0.0f - (_433 * _423))));
      _452 = rsqrt(dot(float3(_442, _446, _450), float3(_442, _446, _450)));  // [sem: invLength]
      _453 = _452 * _442;
      _454 = _452 * _446;
      _455 = _452 * _450;
      _457 = _viewDir.x;
      _458 = _viewDir.y;
      _459 = _viewDir.z;
      _464 = saturate(dot(float3(_453, _454, _455), float3((-0.0f - _457), (-0.0f - _458), (-0.0f - _459))));  // [sem: expr_sat]
      _478 = _time.x;
      _480 = _interactionTime;
      _481 = _478 - _480;
      _488 = abs((1.999f - _464) - ((pow(_481, 0.5f)) * 2.25f));
      _491 = saturate(1.0f - (_488 * 40.0f));  // [sem: expr_sat]
      _502 = _exposure2.x;
      _507 = (saturate(exp2(log2(1.0f - abs(dot(float3(_453, _454, _455), float3(_457, _458, _459)))) * 0.8f)) * _104) * saturate(1.0f - (_488 * 3.3333333f));
      _508 = _502 * 25.0f;
      _515 = _508 * saturate((saturate(((2.0f - _464) * _103) + exp2(log2(1.0f - _464) * 4.0f)) * _104) * (_491 - ((_481 * 0.9f) * _491)));
      _523 = ((_515 + _48.x) + ((_508 - _48.x) * _507));
      _524 = ((_515 + _48.y) + ((_508 - _48.y) * _507));
      _525 = ((_515 + _48.z) + ((_508 - _48.z) * _507));
    } else {
      _523 = _48.x;
      _524 = _48.y;
      _525 = _48.z;
    }
  }
  _526 = (uint)(SV_Position.y);
  _528 = _etcParams.y;
  if (_528 == 1.0f) {
    _539 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _526, 0)))).x) & 127)))) + 0.5f);
  } else {
    _539 = 1.0f;
  }
  _541 = _localToneMappingParams.w;
  _542 = (_541 > 0.0f);
  if (_542) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_523, _524, _525));
    _802 = _rndx_tonemapped_color.x;
    _803 = _rndx_tonemapped_color.y;
    _804 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _805 = _etcParams.z;
    if (_805 == 0.0f) {
      _808 = _etcParams.w;
      _810 = 1.0f - abs(_808);
      _814 = saturate(_808);  // [sem: _808_sat]
      _815 = (_810 * _802) + _814;
      _816 = (_810 * _803) + _814;
      _817 = (_810 * _804) + _814;
      _819 = _colorGradingParams.w;
      if (_819 > 0.0f) {
        _822 = saturate(_819);  // [sem: _819_sat]
        _839 = (((max(0.0f, (1.0f - _815)) - _815) * _822) + _815);
        _840 = (((max(0.0f, (1.0f - _816)) - _816) * _822) + _816);
        _841 = (((max(0.0f, (1.0f - _817)) - _817) * _822) + _817);
      } else {
        _839 = _815;
        _840 = _816;
        _841 = _817;
      }
      _842 = _userImageAdjust.x;
      _843 = _userImageAdjust.y;
      _847 = _843 + 1.0f;
      _851 = _842 + 0.5f;
      _852 = ((_839 + -0.5f) * _847) + _851;
      _853 = ((_840 + -0.5f) * _847) + _851;
      _854 = ((_841 + -0.5f) * _847) + _851;
      _856 = _colorBlind0.x;
      _857 = _colorBlind0.y;
      _858 = _colorBlind0.z;
      _860 = _colorBlind1.x;
      _861 = _colorBlind1.y;
      _862 = _colorBlind1.z;
      _864 = _colorBlind2.x;
      _865 = _colorBlind2.y;
      _866 = _colorBlind2.z;
      _879 = _userImageAdjust.w;
      _884 = 2.2f / ((min(max(_879, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _895 = exp2(log2(saturate(mad(_858, _854, mad(_857, _853, (_856 * _852))))) * _884);
      _896 = exp2(log2(saturate(mad(_862, _854, mad(_861, _853, (_860 * _852))))) * _884);
      _897 = exp2(log2(saturate(mad(_866, _854, mad(_865, _853, (_864 * _852))))) * _884);
    } else {
      _895 = _802;
      _896 = _803;
      _897 = _804;
    }
  } else {
    _895 = _523;
    _896 = _524;
    _897 = _525;
  }
  if (_528 > 1.0f) {
    _906 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _907 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_528 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _911 = saturate(1.0f - (dot(float2(_906, _907), float2(_906, _907)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _916 = (_911 * _895);
    _917 = (_911 * _896);
    _918 = (_911 * _897);
  } else {
    _916 = _895;
    _917 = _896;
    _918 = _897;
  }
  _919 = _etcParams.z;
  if (and(_542, (_919 > 0.0f))) {
    _948 = select((_916 <= 0.0031308f), (_916 * 12.92f), (((pow(_916, 0.41666666f)) * 1.055f) + -0.055f));
    _949 = select((_917 <= 0.0031308f), (_917 * 12.92f), (((pow(_917, 0.41666666f)) * 1.055f) + -0.055f));
    _950 = select((_918 <= 0.0031308f), (_918 * 12.92f), (((pow(_918, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _948 = _916;
    _949 = _917;
    _950 = _918;
  }
  if (!(!(_528 >= 1.0f))) {
    _954 = _viewDir.w;
    _955 = (float)((uint)((uint)(_526)));
    if (!(_955 < _954)) {
      _959 = _screenSizeAndInvSize.y;
      if (!(_955 >= (_959 - _954))) {
        _964 = _948;
        _965 = _949;
        _966 = _950;
      } else {
        _964 = 0.0f;
        _965 = 0.0f;
        _966 = 0.0f;
      }
    } else {
      _964 = 0.0f;
      _965 = 0.0f;
      _966 = 0.0f;
    }
  } else {
    _964 = _948;
    _965 = _949;
    _966 = _950;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_964, _965, _966), _sunDirection.y, _moonDirection.y);
    _964 = _rndx_final_color.x;
    _965 = _rndx_final_color.y;
    _966 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _964;
  SV_Target.y = _965;
  SV_Target.z = _966;
  SV_Target.w = _539;
  return SV_Target;
}
