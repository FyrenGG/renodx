struct PostProcessAxiom_CDStruct {
  float _axiomEyeProgress;
  float _axiomEyeRadius;
  uint _axiomEyeTargetColor;
  uint _axiomPlayerColor;
  uint _axiomBackgroundColor;
  uint _noiseTex;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_specularAO : register(t52, space36);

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

struct BindlessParameters_PostProcessAxiom_CD {
  PostProcessAxiom_CDStruct BindlessParameters_PostProcessAxiom_CD;
};

typedef BindlessParameters_PostProcessAxiom_CD BindlessParameters_PostProcessAxiom_CD_t;
ConstantBuffer<BindlessParameters_PostProcessAxiom_CD_t> BindlessParameters_PostProcessAxiom_CD[] : register(b0, space100);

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
  int _28;
  float _30;
  float _31;
  float _32;
  float4 _35;
  float _40;
  float _41;
  float _42;
  float _46;
  float _48;
  float _49;
  float _50;
  float _51;
  float _53;
  float _54;
  float _55;
  float _56;
  float _58;
  float _59;
  float _60;
  float _61;
  float _63;
  float _64;
  float _65;
  float _66;
  float _82;
  float _86;
  float _90;
  int _93;
  int _100;
  int _101;
  float4 _108;
  float _111;
  float _112;
  float _113;
  float _114;
  float _115;
  float _116;
  uint2 _118;
  uint _133;
  int _135;
  float _143;
  float _144;
  float _146;
  float _147;
  float _148;
  float _159;
  float _160;
  float _548;
  float _549;
  float _550;
  float _576;
  float _577;
  float _578;
  float _604;
  float _809;
  float _810;
  float _811;
  float _904;
  float _905;
  float _906;
  float _960;
  float _961;
  float _962;
  float _978;
  float _979;
  float _980;
  float _1010;
  float _1011;
  float _1012;
  float _1026;
  float _1027;
  float _1028;
  float _162;
  float _163;
  float _164;
  float _165;
  float _167;
  float _168;
  float _169;
  float _170;
  float _172;
  float _173;
  int _180;
  float _187;
  float _188;
  float _190;
  float _191;
  float _192;
  float _193;
  float _194;
  float _195;
  float _208;
  float _214;
  int _218;
  int _225;
  int _226;
  float _229;
  float _232;
  float _234;
  float4 _266;
  float _268;
  float _269;
  float _270;
  float _271;
  float _273;
  float _274;
  float _275;
  float _276;
  float _278;
  float _279;
  float _280;
  float _281;
  float _283;
  float _284;
  float _285;
  float _286;
  float _288;
  float _289;
  float _290;
  float _291;
  float _307;
  float _312;
  float _313;
  float _314;
  float _315;
  float _316;
  float _317;
  int _324;
  float _331;
  float _332;
  float _337;
  int _339;
  int _343;
  int _347;
  float _354;
  float _362;
  int _365;
  int _372;
  int _373;
  float4 _380;
  float _385;
  float _386;
  float _387;
  float _393;
  float _396;
  float _398;
  int _400;
  int _404;
  int _407;
  int _414;
  int _415;
  float _418;
  float _421;
  float _423;
  int _456;
  int _459;
  int _466;
  int _467;
  float _470;
  float _473;
  float _475;
  float _500;
  float _501;
  float _502;
  float _504;
  float _505;
  float _506;
  float _520;
  float _522;
  float _525;
  float4 _532;
  float _554;
  float _555;
  float _556;
  float _588;
  float _589;
  float _590;
  uint _591;
  float _593;
  float _606;
  bool _607;
  float _610;
  float _612;
  float _613;
  float _636;
  float _637;
  float _638;
  float _640;
  float _641;
  float _642;
  float _644;
  float _645;
  float _646;
  float _662;
  float _663;
  float _664;
  float _665;
  float _666;
  float _673;
  float _674;
  float _675;
  float _694;
  float _695;
  float _696;
  float _697;
  float _698;
  float _699;
  float _700;
  float _701;
  float _702;
  float _748;
  float _749;
  float _750;
  float _751;
  float _752;
  float _753;
  float _754;
  float _756;
  int _758;
  float _762;
  float _771;
  float _772;
  float _773;
  float _774;
  float _780;
  float _783;
  float _790;
  float _791;
  float _792;
  float _821;
  float _846;
  float _847;
  float _848;
  float _867;
  float _868;
  float _869;
  float _870;
  float _873;
  float _875;
  float _879;
  float _880;
  float _881;
  float _882;
  float _884;
  float _887;
  float _907;
  float _908;
  float _912;
  float _916;
  float _917;
  float _918;
  float _919;
  float _921;
  float _922;
  float _923;
  float _925;
  float _926;
  float _927;
  float _929;
  float _930;
  float _931;
  float _944;
  float _949;
  float _968;
  float _969;
  float _973;
  float _981;
  float _1016;
  float _1017;
  float _1021;
  _28 = _materialIndex;
  _30 = _srcTargetSizeAndInv.x;
  _31 = _srcTargetSizeAndInv.y;
  _32 = _30 / _31;
  _35 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _40 = (TEXCOORD.x * 2.0f) + -1.0f;
  _41 = TEXCOORD.y * 2.0f;
  _42 = 1.0f - _41;
  _46 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
  _48 = _invViewProj[0].x;
  _49 = _invViewProj[1].x;
  _50 = _invViewProj[2].x;
  _51 = _invViewProj[3].x;
  _53 = _invViewProj[0].y;
  _54 = _invViewProj[1].y;
  _55 = _invViewProj[2].y;
  _56 = _invViewProj[3].y;
  _58 = _invViewProj[0].z;
  _59 = _invViewProj[1].z;
  _60 = _invViewProj[2].z;
  _61 = _invViewProj[3].z;
  _63 = _invViewProj[0].w;
  _64 = _invViewProj[1].w;
  _65 = _invViewProj[2].w;
  _66 = _invViewProj[3].w;
  _82 = mad(_61, _46, mad(_56, _42, (_51 * _40))) + _66;
  _86 = 6.0f / _32;
  _90 = _time.x;
  _93 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessAxiom_CD_load]
  _100 = BindlessParameters_PostProcessAxiom_CD[((int)((uint)((uint)(select(((uint)_93 < (uint)170000), _93, 0))) + (uint)(0)))].BindlessParameters_PostProcessAxiom_CD._noiseTex;
  _101 = WaveReadLaneFirst(_100);  // [sem: bindlessParameters_PostProcessAxiom_CD_load_derived]
  _108 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_101 < (uint)65000), _101, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_86 * TEXCOORD.x), ((_90 * 0.01f) + (_86 * TEXCOORD.y))));
  _111 = _108.x + -0.5f;
  _112 = _108.y + -0.5f;
  _113 = _111 * 0.005f;
  _114 = _112 * 0.005f;
  _115 = _113 + TEXCOORD.x;
  _116 = _114 + TEXCOORD.y;
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_118.x, _118.y);
  // [sem: _3__36__0__0__g_CustomRenderPassValue_load]
  _133 = __3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_118.x))))))) + 0.5f) * _115)), ((int)((((float)((int)((int)((float)((int)((int)(_118.y))))))) + 0.5f) * _116)), 0));
  _135 = _133.x & 255;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _143 = (((float)((uint)((uint)((uint)((uint)(_133.x)) >> 20)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _144 = (((float)((uint)((uint)(((uint)((uint)(_133.x)) >> 8) & 4095)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _146 = 1.0f - abs(_143);
  _147 = abs(_144);
  _148 = _146 - _147;
  if (!(_148 >= 0.0f)) {
    _159 = (select((_143 >= 0.0f), 1.0f, -1.0f) * (1.0f - _147));
    _160 = (select((_144 >= 0.0f), 1.0f, -1.0f) * _146);
  } else {
    _159 = _143;
    _160 = _144;
  }
  _162 = rsqrt(dot(float3(_159, _160, _148), float3(_159, _160, _148)));  // [sem: invLength]
  _163 = _162 * _159;
  _164 = _162 * _160;
  _165 = _162 * _148;
  _167 = rsqrt(dot(float3(_163, _164, _165), float3(_163, _164, _165)));  // [sem: invLength]
  _168 = _167 * _163;
  _169 = _167 * _164;
  _170 = _167 * _165;
  _172 = _customRenderPassSizeInvSize.x;
  _173 = _customRenderPassSizeInvSize.y;
  _180 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessAxiom_CD_load]
  _187 = BindlessParameters_PostProcessAxiom_CD[((int)((uint)((uint)(select(((uint)_180 < (uint)170000), _180, 0))) + (uint)(0)))].BindlessParameters_PostProcessAxiom_CD._axiomEyeProgress;
  _188 = WaveReadLaneFirst(_187);  // [sem: bindlessParameters_PostProcessAxiom_CD_load_derived]
  _190 = _mainPosition.x;
  _191 = _mainPosition.y;
  _192 = _mainPosition.z;
  _193 = ((mad(_58, _46, mad(_53, _42, (_48 * _40))) + _63) / _82) - _190;
  _194 = ((mad(_59, _46, mad(_54, _42, (_49 * _40))) + _64) / _82) - _191;
  _195 = ((mad(_60, _46, mad(_55, _42, (_50 * _40))) + _65) / _82) - _192;
  // [sem: expr_sat]
  _208 = saturate((1.0f - saturate(sqrt(((_193 * _193) + (_194 * _194)) + (_195 * _195)) / max(0.001f, (_188 * 50.0f)))) * 1.25f);
  _214 = (saturate((_188 * 4.0f) + -3.0f) * (1.0f - _208)) + _208;
  if (_208 > 0.0f) {
    _218 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessAxiom_CD_load]
    _225 = BindlessParameters_PostProcessAxiom_CD[((int)((uint)((uint)(select(((uint)_218 < (uint)170000), _218, 0))) + (uint)(0)))].BindlessParameters_PostProcessAxiom_CD._axiomBackgroundColor;
    _226 = WaveReadLaneFirst(_225);  // [sem: bindlessParameters_PostProcessAxiom_CD_load_derived]
    _229 = (float)((uint)((uint)(((uint)((uint)(_226)) >> 16) & 255)));
    _232 = (float)((uint)((uint)(((uint)((uint)(_226)) >> 8) & 255)));
    _234 = (float)((uint)((uint)(_226 & 255)));
    // [sem: _3__36__0__0__g_specularAO_sampleLod]
    _266 = __3__36__0__0__g_specularAO.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _113), (TEXCOORD.y - _114)), 0.0f);
    _268 = _266.w * select(((_229 * 0.003921569f) < 0.04045f), (_229 * 0.000303527f), exp2(log2((_229 * 0.003717127f) + 0.052132703f) * 2.4f));
    _269 = _266.w * select(((_232 * 0.003921569f) < 0.04045f), (_232 * 0.000303527f), exp2(log2((_232 * 0.003717127f) + 0.052132703f) * 2.4f));
    _270 = _266.w * select(((_234 * 0.003921569f) < 0.04045f), (_234 * 0.000303527f), exp2(log2((_234 * 0.003717127f) + 0.052132703f) * 2.4f));
    _271 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_172 * _115)), ((int)(_173 * _116)), 0)))).x));
    _273 = _invViewProj[0].x;
    _274 = _invViewProj[1].x;
    _275 = _invViewProj[2].x;
    _276 = _invViewProj[3].x;
    _278 = _invViewProj[0].y;
    _279 = _invViewProj[1].y;
    _280 = _invViewProj[2].y;
    _281 = _invViewProj[3].y;
    _283 = _invViewProj[0].z;
    _284 = _invViewProj[1].z;
    _285 = _invViewProj[2].z;
    _286 = _invViewProj[3].z;
    _288 = _invViewProj[0].w;
    _289 = _invViewProj[1].w;
    _290 = _invViewProj[2].w;
    _291 = _invViewProj[3].w;
    _307 = mad(_286, _271, mad(_281, _42, (_276 * _40))) + _291;
    _312 = _mainPosition.x;
    _313 = _mainPosition.y;
    _314 = _mainPosition.z;
    _315 = ((mad(_283, _271, mad(_278, _42, (_273 * _40))) + _288) / _307) - _312;
    _316 = ((mad(_284, _271, mad(_279, _42, (_274 * _40))) + _289) / _307) - _313;
    _317 = ((mad(_285, _271, mad(_280, _42, (_275 * _40))) + _290) / _307) - _314;
    _324 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessAxiom_CD_load]
    _331 = BindlessParameters_PostProcessAxiom_CD[((int)((uint)((uint)(select(((uint)_324 < (uint)170000), _324, 0))) + (uint)(0)))].BindlessParameters_PostProcessAxiom_CD._axiomEyeRadius;
    _332 = WaveReadLaneFirst(_331);  // [sem: bindlessParameters_PostProcessAxiom_CD_load_derived]
    _337 = 1.0f - saturate(sqrt(((_315 * _315) + (_316 * _316)) + (_317 * _317)) / max(0.001f, (_332 * _214)));
    _339 = _renderPassSelfPlayer;
    bool __defer_216_353 = false;
    bool __defer_216_351 = false;
    if ((_135 == _339) || ((!(_135 == _339)) && (_135 == (_renderPassTest)))) {
      __defer_216_351 = true;
    } else {
      _347 = _renderPassDetectItem;
      if (and((_337 > 0.0f), (_135 == _347))) {
        __defer_216_353 = true;
      } else {
        _576 = _268;
        _577 = _269;
        _578 = _270;
      }
    }
    if (__defer_216_351) {
      if (_337 > 0.0f) {
        __defer_216_353 = true;
      } else {
        _576 = _268;
        _577 = _269;
        _578 = _270;
      }
    }
    if (__defer_216_353) {
      _354 = 2.0f / _32;
      _362 = _time.x;
      _365 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessAxiom_CD_load]
      _372 = BindlessParameters_PostProcessAxiom_CD[((int)((uint)((uint)(select(((uint)_365 < (uint)170000), _365, 0))) + (uint)(0)))].BindlessParameters_PostProcessAxiom_CD._noiseTex;
      _373 = WaveReadLaneFirst(_372);  // [sem: bindlessParameters_PostProcessAxiom_CD_load_derived]
      _380 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_373 < (uint)65000), _373, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_354 * TEXCOORD.x) - (_108.x * 0.25f)) + (_362 * 0.1f)), ((_354 * TEXCOORD.y) - (_108.y * 0.25f))));
      _385 = _viewDir.x;
      _386 = _viewDir.y;
      _387 = _viewDir.z;
      _393 = saturate(1.0f - dot(float3(_168, _169, _170), float3((-0.0f - _385), (-0.0f - _386), (-0.0f - _387))));  // [sem: expr_sat]
      _396 = _380.z + -0.5f;
      _398 = saturate(((_393 * _393) * _393) + _396);  // [sem: expr_sat]
      _400 = _renderPassSelfPlayer;
      if ((_135 == _400) || ((!(_135 == _400)) && (_135 == (_renderPassTest)))) {
        _407 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessAxiom_CD_load]
        _414 = BindlessParameters_PostProcessAxiom_CD[((int)((uint)((uint)(select(((uint)_407 < (uint)170000), _407, 0))) + (uint)(0)))].BindlessParameters_PostProcessAxiom_CD._axiomPlayerColor;
        _415 = WaveReadLaneFirst(_414);  // [sem: bindlessParameters_PostProcessAxiom_CD_load_derived]
        _418 = (float)((uint)((uint)(((uint)((uint)(_415)) >> 16) & 255)));
        _421 = (float)((uint)((uint)(((uint)((uint)(_415)) >> 8) & 255)));
        _423 = (float)((uint)((uint)(_415 & 255)));
        _576 = (select(((_418 * 0.003921569f) < 0.04045f), (_418 * 0.000303527f), exp2(log2((_418 * 0.003717127f) + 0.052132703f) * 2.4f)) * _398);
        _577 = (select(((_421 * 0.003921569f) < 0.04045f), (_421 * 0.000303527f), exp2(log2((_421 * 0.003717127f) + 0.052132703f) * 2.4f)) * _398);
        _578 = (select(((_423 * 0.003921569f) < 0.04045f), (_423 * 0.000303527f), exp2(log2((_423 * 0.003717127f) + 0.052132703f) * 2.4f)) * _398);
      } else {
        _456 = _renderPassDetectItem;
        if (_135 == _456) {
          _459 = WaveReadLaneFirst(_28);
          // [sem: bindlessParameters_PostProcessAxiom_CD_load]
          _466 = BindlessParameters_PostProcessAxiom_CD[((int)((uint)((uint)(select(((uint)_459 < (uint)170000), _459, 0))) + (uint)(0)))].BindlessParameters_PostProcessAxiom_CD._axiomEyeTargetColor;
          _467 = WaveReadLaneFirst(_466);  // [sem: bindlessParameters_PostProcessAxiom_CD_load_derived]
          _470 = (float)((uint)((uint)(((uint)((uint)(_467)) >> 16) & 255)));
          _473 = (float)((uint)((uint)(((uint)((uint)(_467)) >> 8) & 255)));
          _475 = (float)((uint)((uint)(_467 & 255)));
          _500 = select(((_470 * 0.003921569f) < 0.04045f), (_470 * 0.000303527f), exp2(log2((_470 * 0.003717127f) + 0.052132703f) * 2.4f));
          _501 = select(((_473 * 0.003921569f) < 0.04045f), (_473 * 0.000303527f), exp2(log2((_473 * 0.003717127f) + 0.052132703f) * 2.4f));
          _502 = select(((_475 * 0.003921569f) < 0.04045f), (_475 * 0.000303527f), exp2(log2((_475 * 0.003717127f) + 0.052132703f) * 2.4f));
          _504 = _viewDir.x;
          _505 = _viewDir.y;
          _506 = _viewDir.z;
          // [sem: expr_sat]
          _520 = saturate(1.0f - dot(float3((((_380.x + -0.5f) * 4.0f) + _168), (((_380.y + -0.5f) * 4.0f) + _169), ((_396 * 4.0f) + _170)), float3((-0.0f - _504), (-0.0f - _505), (-0.0f - _506))));
          _522 = saturate(_520 * _520);  // [sem: expr_sat]
          _525 = saturate((_337 * 2.0f) + -1.0f);  // [sem: expr_sat]
          // [sem: _3__36__0__0__g_specularAO_sampleLod]
          _532 = __3__36__0__0__g_specularAO.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - (_111 * 0.049999997f)), (TEXCOORD.y - (_112 * 0.049999997f))), 0.0f);
          if (!(_532.w < 0.1f)) {
            if (_532.w < 0.14f) {
              _548 = (_500 + 1.0f);
              _549 = _501;
              _550 = _502;
            } else {
              if (_532.w < 0.17f) {
                _548 = _500;
                _549 = (_501 + 1.0f);
                _550 = _502;
              } else {
                if (_532.w < 0.3f) {
                  _548 = _500;
                  _549 = _501;
                  _550 = (_502 + 1.0f);
                } else {
                  _548 = _500;
                  _549 = _501;
                  _550 = _502;
                }
              }
            }
          } else {
            _548 = _500;
            _549 = _501;
            _550 = _502;
          }
          _554 = _500 * _398;
          _555 = _501 * _398;
          _556 = _502 * _398;
          _576 = ((((_554 - _268) + (((_548 * _522) - _554) * _525)) * _337) + _268);
          _577 = ((((_555 - _269) + (((_549 * _522) - _555) * _525)) * _337) + _269);
          _578 = ((((_556 - _270) + (((_550 * _522) - _556) * _525)) * _337) + _270);
        } else {
          _576 = _268;
          _577 = _269;
          _578 = _270;
        }
      }
    }
  } else {
    _576 = _35.x;
    _577 = _35.y;
    _578 = _35.z;
  }
  _588 = (((_576 * _208) - _35.x) * _214) + _35.x;
  _589 = (((_577 * _208) - _35.y) * _214) + _35.y;
  _590 = (((_578 * _208) - _35.z) * _214) + _35.z;
  _591 = (uint)(SV_Position.y);
  _593 = _etcParams.y;
  if (_593 == 1.0f) {
    _604 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _591, 0)))).x) & 127)))) + 0.5f);
  } else {
    _604 = 1.0f;
  }
  _606 = _localToneMappingParams.w;
  _607 = (_606 > 0.0f);
  if (_607) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_588, _589, _590));
    _867 = _rndx_tonemapped_color.x;
    _868 = _rndx_tonemapped_color.y;
    _869 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _870 = _etcParams.z;
    if (_870 == 0.0f) {
      _873 = _etcParams.w;
      _875 = 1.0f - abs(_873);
      _879 = saturate(_873);  // [sem: _873_sat]
      _880 = (_875 * _867) + _879;
      _881 = (_875 * _868) + _879;
      _882 = (_875 * _869) + _879;
      _884 = _colorGradingParams.w;
      if (_884 > 0.0f) {
        _887 = saturate(_884);  // [sem: _884_sat]
        _904 = (((max(0.0f, (1.0f - _880)) - _880) * _887) + _880);
        _905 = (((max(0.0f, (1.0f - _881)) - _881) * _887) + _881);
        _906 = (((max(0.0f, (1.0f - _882)) - _882) * _887) + _882);
      } else {
        _904 = _880;
        _905 = _881;
        _906 = _882;
      }
      _907 = _userImageAdjust.x;
      _908 = _userImageAdjust.y;
      _912 = _908 + 1.0f;
      _916 = _907 + 0.5f;
      _917 = ((_904 + -0.5f) * _912) + _916;
      _918 = ((_905 + -0.5f) * _912) + _916;
      _919 = ((_906 + -0.5f) * _912) + _916;
      _921 = _colorBlind0.x;
      _922 = _colorBlind0.y;
      _923 = _colorBlind0.z;
      _925 = _colorBlind1.x;
      _926 = _colorBlind1.y;
      _927 = _colorBlind1.z;
      _929 = _colorBlind2.x;
      _930 = _colorBlind2.y;
      _931 = _colorBlind2.z;
      _944 = _userImageAdjust.w;
      _949 = 2.2f / ((min(max(_944, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _960 = exp2(log2(saturate(mad(_923, _919, mad(_922, _918, (_921 * _917))))) * _949);
      _961 = exp2(log2(saturate(mad(_927, _919, mad(_926, _918, (_925 * _917))))) * _949);
      _962 = exp2(log2(saturate(mad(_931, _919, mad(_930, _918, (_929 * _917))))) * _949);
    } else {
      _960 = _867;
      _961 = _868;
      _962 = _869;
    }
  } else {
    _960 = _588;
    _961 = _589;
    _962 = _590;
  }
  if (_593 > 1.0f) {
    _968 = abs(_40);
    _969 = abs(_41 + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_593 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _973 = saturate(1.0f - (dot(float2(_968, _969), float2(_968, _969)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _978 = (_973 * _960);
    _979 = (_973 * _961);
    _980 = (_973 * _962);
  } else {
    _978 = _960;
    _979 = _961;
    _980 = _962;
  }
  _981 = _etcParams.z;
  if (and(_607, (_981 > 0.0f))) {
    _1010 = select((_978 <= 0.0031308f), (_978 * 12.92f), (((pow(_978, 0.41666666f)) * 1.055f) + -0.055f));
    _1011 = select((_979 <= 0.0031308f), (_979 * 12.92f), (((pow(_979, 0.41666666f)) * 1.055f) + -0.055f));
    _1012 = select((_980 <= 0.0031308f), (_980 * 12.92f), (((pow(_980, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1010 = _978;
    _1011 = _979;
    _1012 = _980;
  }
  if (!(!(_593 >= 1.0f))) {
    _1016 = _viewDir.w;
    _1017 = (float)((uint)((uint)(_591)));
    if (!(_1017 < _1016)) {
      _1021 = _screenSizeAndInvSize.y;
      if (!(_1017 >= (_1021 - _1016))) {
        _1026 = _1010;
        _1027 = _1011;
        _1028 = _1012;
      } else {
        _1026 = 0.0f;
        _1027 = 0.0f;
        _1028 = 0.0f;
      }
    } else {
      _1026 = 0.0f;
      _1027 = 0.0f;
      _1028 = 0.0f;
    }
  } else {
    _1026 = _1010;
    _1027 = _1011;
    _1028 = _1012;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_1026, _1027, _1028), _sunDirection.y, _moonDirection.y);
    _1026 = _rndx_final_color.x;
    _1027 = _rndx_final_color.y;
    _1028 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _1026;
  SV_Target.y = _1027;
  SV_Target.z = _1028;
  SV_Target.w = _604;
  return SV_Target;
}
