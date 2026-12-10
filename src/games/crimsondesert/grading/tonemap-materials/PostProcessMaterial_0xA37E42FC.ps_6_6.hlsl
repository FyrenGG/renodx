struct PostProcessAbyssEnter_CDStruct {
  float _scanRadius;
  float _startFade;
  uint _noiseTex;
  uint _noiseTex2;
  uint _effectType;
  float _ppAbyssEnterRatio;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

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

struct BindlessParameters_PostProcessAbyssEnter_CD {
  PostProcessAbyssEnter_CDStruct BindlessParameters_PostProcessAbyssEnter_CD;
};

typedef BindlessParameters_PostProcessAbyssEnter_CD BindlessParameters_PostProcessAbyssEnter_CD_t;
ConstantBuffer<BindlessParameters_PostProcessAbyssEnter_CD_t> BindlessParameters_PostProcessAbyssEnter_CD[] : register(b0, space100);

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
  float _28;
  float _30;
  float _36;
  float _37;
  float _38;
  uint2 _40;
  int _57;
  int _59;
  float _69;
  float _234;
  float _235;
  float _236;
  float _283;
  float _284;
  float _285;
  float _478;
  float _479;
  float _480;
  float _481;
  float _495;
  float _700;
  float _701;
  float _702;
  float _795;
  float _796;
  float _797;
  float _851;
  float _852;
  float _853;
  float _869;
  float _870;
  float _871;
  float _901;
  float _902;
  float _903;
  float _917;
  float _918;
  float _919;
  int _63;
  int _70;
  int _77;
  int _78;
  float _82;
  float _83;
  float _84;
  float _85;
  float4 _88;
  float _90;
  float4 _92;
  float _94;
  float4 _95;
  float _97;
  float4 _98;
  float4 _101;
  float _103;
  float4 _105;
  float _107;
  float4 _108;
  float _110;
  float4 _111;
  float4 _114;
  float _140;
  float _142;
  float _143;
  float _144;
  float _145;
  float _147;
  float _148;
  float _149;
  float _150;
  float _152;
  float _153;
  float _154;
  float _155;
  float _157;
  float _158;
  float _159;
  float _160;
  float _161;
  float _165;
  float _169;
  float _173;
  float _176;
  float _177;
  float _178;
  float _179;
  float _183;
  float _184;
  float _200;
  float _209;
  float _210;
  float _226;
  float _240;
  float _241;
  float _253;
  float _262;
  float _263;
  float _275;
  float _288;
  float _291;
  float _294;
  float _296;
  int _300;
  int _307;
  int _308;
  float _310;
  float _311;
  float _312;
  float _318;
  int _322;
  float _329;
  float _330;
  float _331;
  int _339;
  int _346;
  int _347;
  float _350;
  float _352;
  float _353;
  float _354;
  float _355;
  float _357;
  float _358;
  float _359;
  float _360;
  float _362;
  float _363;
  float _364;
  float _365;
  float _367;
  float _368;
  float _369;
  float _370;
  float _386;
  float _387;
  float _390;
  float _391;
  float _392;
  float _394;
  float _395;
  float _396;
  int _397;
  int _404;
  int _405;
  float _407;
  float _409;
  float _413;
  float _414;
  float4 _421;
  float _427;
  float _428;
  float _430;
  float4 _431;
  float4 _437;
  float _442;
  float _443;
  float _452;
  float _453;
  float _454;
  float _455;
  float _472;
  uint _482;
  float _484;
  float _497;
  bool _498;
  float _501;
  float _503;
  float _504;
  float _527;
  float _528;
  float _529;
  float _531;
  float _532;
  float _533;
  float _535;
  float _536;
  float _537;
  float _553;
  float _554;
  float _555;
  float _556;
  float _557;
  float _564;
  float _565;
  float _566;
  float _585;
  float _586;
  float _587;
  float _588;
  float _589;
  float _590;
  float _591;
  float _592;
  float _593;
  float _639;
  float _640;
  float _641;
  float _642;
  float _643;
  float _644;
  float _645;
  float _647;
  int _649;
  float _653;
  float _662;
  float _663;
  float _664;
  float _665;
  float _671;
  float _674;
  float _681;
  float _682;
  float _683;
  float _712;
  float _737;
  float _738;
  float _739;
  float _758;
  float _759;
  float _760;
  float _761;
  float _764;
  float _766;
  float _770;
  float _771;
  float _772;
  float _773;
  float _775;
  float _778;
  float _798;
  float _799;
  float _803;
  float _807;
  float _808;
  float _809;
  float _810;
  float _812;
  float _813;
  float _814;
  float _816;
  float _817;
  float _818;
  float _820;
  float _821;
  float _822;
  float _835;
  float _840;
  float _859;
  float _860;
  float _864;
  float _872;
  float _907;
  float _908;
  float _912;
  _26 = _materialIndex;
  _28 = _exposure0.x;
  _30 = 1.0f / max(0.001f, _28);
  _36 = (TEXCOORD.x * 2.0f) + -1.0f;
  _37 = TEXCOORD.y * 2.0f;
  _38 = 1.0f - _37;
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_40.x, _40.y);
  _57 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_40.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_40.y))))))) + 0.5f) * TEXCOORD.y)), 0)))).x) & 255;
  _59 = _renderPassSelfPlayer;
  if ((_57 == _59) || (or((_57 == 70), (_57 == (_renderPassTest))))) {
    _69 = 1.0f;
  } else {
    _69 = 0.0f;
  }
  _70 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessAbyssEnter_CD_load]
  _77 = BindlessParameters_PostProcessAbyssEnter_CD[((int)((uint)((uint)(select(((uint)_70 < (uint)170000), _70, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnter_CD._effectType;
  _78 = WaveReadLaneFirst(_77);  // [sem: bindlessParameters_PostProcessAbyssEnter_CD_load_derived]
  if (_78 == 0) {
    _82 = _srcTargetSizeAndInv.x;
    _83 = _srcTargetSizeAndInv.y;
    _84 = 1.0f / _82;
    _85 = 1.0f / _83;
    // [sem: _3__36__0__0__g_CustomRenderPassDepth_sample]
    _88 = __3__36__0__0__g_CustomRenderPassDepth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
    _90 = _84 * 2.0f;
    // [sem: _3__36__0__0__g_CustomRenderPassDepth_sample]
    _92 = __3__36__0__0__g_CustomRenderPassDepth.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _90), TEXCOORD.y));
    _94 = TEXCOORD.x - _84;
    _95 = __3__36__0__0__g_CustomRenderPassDepth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_94, TEXCOORD.y));  // [sem: _3__36__0__0__g_CustomRenderPassDepth_sample]
    _97 = _84 + TEXCOORD.x;
    _98 = __3__36__0__0__g_CustomRenderPassDepth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_97, TEXCOORD.y));  // [sem: _3__36__0__0__g_CustomRenderPassDepth_sample]
    // [sem: _3__36__0__0__g_CustomRenderPassDepth_sample]
    _101 = __3__36__0__0__g_CustomRenderPassDepth.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_90 + TEXCOORD.x), TEXCOORD.y));
    _103 = _85 * 2.0f;
    // [sem: _3__36__0__0__g_CustomRenderPassDepth_sample]
    _105 = __3__36__0__0__g_CustomRenderPassDepth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _103)));
    _107 = TEXCOORD.y - _85;
    _108 = __3__36__0__0__g_CustomRenderPassDepth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, _107));  // [sem: _3__36__0__0__g_CustomRenderPassDepth_sample]
    _110 = _85 + TEXCOORD.y;
    _111 = __3__36__0__0__g_CustomRenderPassDepth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, _110));  // [sem: _3__36__0__0__g_CustomRenderPassDepth_sample]
    // [sem: _3__36__0__0__g_CustomRenderPassDepth_sample]
    _114 = __3__36__0__0__g_CustomRenderPassDepth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_103 + TEXCOORD.y)));
    _140 = max(1e-07f, _88.x);  // [sem: _3__36__0__0__g_CustomRenderPassDepth_sample_derived]
    _142 = _invViewProjRelative[0].x;
    _143 = _invViewProjRelative[1].x;
    _144 = _invViewProjRelative[2].x;
    _145 = _invViewProjRelative[3].x;
    _147 = _invViewProjRelative[0].y;
    _148 = _invViewProjRelative[1].y;
    _149 = _invViewProjRelative[2].y;
    _150 = _invViewProjRelative[3].y;
    _152 = _invViewProjRelative[0].z;
    _153 = _invViewProjRelative[1].z;
    _154 = _invViewProjRelative[2].z;
    _155 = _invViewProjRelative[3].z;
    _157 = _invViewProjRelative[0].w;
    _158 = _invViewProjRelative[1].w;
    _159 = _invViewProjRelative[2].w;
    _160 = _invViewProjRelative[3].w;
    _161 = _142 * _36;
    _165 = _143 * _36;
    _169 = _144 * _36;
    _173 = _145 * _36;
    _176 = mad(_155, _140, mad(_150, _38, _173)) + _160;
    _177 = (mad(_152, _140, mad(_147, _38, _161)) + _157) / _176;
    _178 = (mad(_153, _140, mad(_148, _38, _165)) + _158) / _176;
    _179 = (mad(_154, _140, mad(_149, _38, _169)) + _159) / _176;
    if (abs(((_95.x * _92.x) / ((_92.x * 2.0f) - _95.x)) - _88.x) < abs(((_101.x * _98.x) / ((_101.x * 2.0f) - _98.x)) - _88.x)) {
      _183 = (_94 * 2.0f) + -1.0f;
      _184 = max(1e-07f, _95.x);  // [sem: _3__36__0__0__g_CustomRenderPassDepth_sample_derived]
      _200 = mad(_155, _184, mad(_150, _38, (_145 * _183))) + _160;
      _234 = (_177 - ((mad(_152, _184, mad(_147, _38, (_142 * _183))) + _157) / _200));
      _235 = (_178 - ((mad(_153, _184, mad(_148, _38, (_143 * _183))) + _158) / _200));
      _236 = (_179 - ((mad(_154, _184, mad(_149, _38, (_144 * _183))) + _159) / _200));
    } else {
      _209 = (_97 * 2.0f) + -1.0f;
      _210 = max(1e-07f, _98.x);  // [sem: _3__36__0__0__g_CustomRenderPassDepth_sample_derived]
      _226 = mad(_155, _210, mad(_150, _38, (_145 * _209))) + _160;
      _234 = (((mad(_152, _210, mad(_147, _38, (_142 * _209))) + _157) / _226) - _177);
      _235 = (((mad(_153, _210, mad(_148, _38, (_143 * _209))) + _158) / _226) - _178);
      _236 = (((mad(_154, _210, mad(_149, _38, (_144 * _209))) + _159) / _226) - _179);
    }
    if (abs(((_108.x * _105.x) / ((_105.x * 2.0f) - _108.x)) - _88.x) < abs(((_114.x * _111.x) / ((_114.x * 2.0f) - _111.x)) - _88.x)) {
      _240 = 1.0f - (_107 * 2.0f);
      _241 = max(1e-07f, _108.x);  // [sem: _3__36__0__0__g_CustomRenderPassDepth_sample_derived]
      _253 = mad(_155, _241, mad(_150, _240, _173)) + _160;
      _283 = (_177 - ((mad(_152, _241, mad(_147, _240, _161)) + _157) / _253));
      _284 = (_178 - ((mad(_153, _241, mad(_148, _240, _165)) + _158) / _253));
      _285 = (_179 - ((mad(_154, _241, mad(_149, _240, _169)) + _159) / _253));
    } else {
      _262 = 1.0f - (_110 * 2.0f);
      _263 = max(1e-07f, _111.x);  // [sem: _3__36__0__0__g_CustomRenderPassDepth_sample_derived]
      _275 = mad(_155, _263, mad(_150, _262, _173)) + _160;
      _283 = (((mad(_152, _263, mad(_147, _262, _161)) + _157) / _275) - _177);
      _284 = (((mad(_153, _263, mad(_148, _262, _165)) + _158) / _275) - _178);
      _285 = (((mad(_154, _263, mad(_149, _262, _169)) + _159) / _275) - _179);
    }
    _288 = (_285 * _235) - (_284 * _236);
    _291 = (_283 * _236) - (_285 * _234);
    _294 = (_284 * _234) - (_283 * _235);
    _296 = rsqrt(dot(float3(_288, _291, _294), float3(_288, _291, _294)));  // [sem: invLength]
    _300 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessAbyssEnter_CD_load]
    _307 = BindlessParameters_PostProcessAbyssEnter_CD[((int)((uint)((uint)(select(((uint)_300 < (uint)170000), _300, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnter_CD._noiseTex;
    _308 = WaveReadLaneFirst(_307);  // [sem: bindlessParameters_PostProcessAbyssEnter_CD_load_derived]
    _310 = _viewDir.x;
    _311 = _viewDir.y;
    _312 = _viewDir.z;
    _318 = exp2(log2(1.0f - abs(dot(float3((_288 * _296), (_291 * _296), (_296 * _294)), float3(_310, _311, _312)))) * 2.5f);
    _322 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessAbyssEnter_CD_load]
    _329 = BindlessParameters_PostProcessAbyssEnter_CD[((int)((uint)((uint)(select(((uint)_322 < (uint)170000), _322, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnter_CD._startFade;
    _330 = WaveReadLaneFirst(_329);  // [sem: bindlessParameters_PostProcessAbyssEnter_CD_load_derived]
    _331 = _330 * _69;
    _478 = (saturate(_318 * 0.45f) + _331);
    _479 = (saturate(_318 * 0.65f) + _331);
    _480 = (saturate(_318 * 0.95f) + _331);
    _481 = _69;
  } else {
    _339 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessAbyssEnter_CD_load]
    _346 = BindlessParameters_PostProcessAbyssEnter_CD[((int)((uint)((uint)(select(((uint)_339 < (uint)170000), _339, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnter_CD._effectType;
    _347 = WaveReadLaneFirst(_346);  // [sem: bindlessParameters_PostProcessAbyssEnter_CD_load_derived]
    if (_347 == 1) {
      _350 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
      _352 = _invViewProjRelative[0].x;
      _353 = _invViewProjRelative[1].x;
      _354 = _invViewProjRelative[2].x;
      _355 = _invViewProjRelative[3].x;
      _357 = _invViewProjRelative[0].y;
      _358 = _invViewProjRelative[1].y;
      _359 = _invViewProjRelative[2].y;
      _360 = _invViewProjRelative[3].y;
      _362 = _invViewProjRelative[0].z;
      _363 = _invViewProjRelative[1].z;
      _364 = _invViewProjRelative[2].z;
      _365 = _invViewProjRelative[3].z;
      _367 = _invViewProjRelative[0].w;
      _368 = _invViewProjRelative[1].w;
      _369 = _invViewProjRelative[2].w;
      _370 = _invViewProjRelative[3].w;
      _386 = mad(_365, _350, mad(_360, _38, (_355 * _36))) + _370;
      _387 = (mad(_362, _350, mad(_357, _38, (_352 * _36))) + _367) / _386;
      _390 = -0.0f - _387;
      _391 = -0.0f - ((mad(_363, _350, mad(_358, _38, (_353 * _36))) + _368) / _386);
      _392 = -0.0f - ((mad(_364, _350, mad(_359, _38, (_354 * _36))) + _369) / _386);
      _394 = rsqrt(dot(float3(_390, _391, _392), float3(_390, _391, _392)));  // [sem: invLength]
      _395 = _394 * _391;
      _396 = _394 * _392;
      _397 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessAbyssEnter_CD_load]
      _404 = BindlessParameters_PostProcessAbyssEnter_CD[((int)((uint)((uint)(select(((uint)_397 < (uint)170000), _397, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssEnter_CD._noiseTex;
      _405 = WaveReadLaneFirst(_404);  // [sem: bindlessParameters_PostProcessAbyssEnter_CD_load_derived]
      _407 = (_387 * -2.0f) * _394;
      _409 = _396 * 2.0f;
      _413 = _time.x;
      _414 = _413 * 0.1f;
      _421 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_405 < (uint)65000), _405, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_414 + _407), (_414 + _409)));
      _427 = _time.x;
      _428 = _427 * 0.1f;
      _430 = _428 + (_395 * 2.0f);
      _431 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_405 < (uint)65000), _405, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_428 + _409), _430));
      _437 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_405 < (uint)65000), _405, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_430, (_428 + _407)));
      _442 = abs(_395);
      _443 = abs(_396);
      _452 = (_442 * (_421.x - _431.x)) + _431.x;
      _453 = (_442 * (_421.y - _431.y)) + _431.y;
      _454 = (_442 * (_421.z - _431.z)) + _431.z;
      _455 = (_442 * (_421.w - _431.w)) + _431.w;
      _472 = _69 * _30;
      _478 = (saturate(lerp(_452, _437.x, _443)) * _472);
      _479 = (saturate(lerp(_453, _437.y, _443)) * _472);
      _480 = (saturate(lerp(_454, _437.z, _443)) * _472);
      _481 = (saturate(lerp(_455, _437.w, _443)) * _30);
    } else {
      _478 = 0.0f;
      _479 = 0.0f;
      _480 = 0.0f;
      _481 = 0.0f;
    }
  }
  _482 = (uint)(SV_Position.y);
  _484 = _etcParams.y;
  if (_484 == 1.0f) {
    _495 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _482, 0)))).x) & 127)))) + 0.5f);
  } else {
    _495 = _481;
  }
  _497 = _localToneMappingParams.w;
  _498 = (_497 > 0.0f);
  if (_498) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_478, _479, _480));
    _758 = _rndx_tonemapped_color.x;
    _759 = _rndx_tonemapped_color.y;
    _760 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _761 = _etcParams.z;
    if (_761 == 0.0f) {
      _764 = _etcParams.w;
      _766 = 1.0f - abs(_764);
      _770 = saturate(_764);  // [sem: _764_sat]
      _771 = (_766 * _758) + _770;
      _772 = (_766 * _759) + _770;
      _773 = (_766 * _760) + _770;
      _775 = _colorGradingParams.w;
      if (_775 > 0.0f) {
        _778 = saturate(_775);  // [sem: _775_sat]
        _795 = (((max(0.0f, (1.0f - _771)) - _771) * _778) + _771);
        _796 = (((max(0.0f, (1.0f - _772)) - _772) * _778) + _772);
        _797 = (((max(0.0f, (1.0f - _773)) - _773) * _778) + _773);
      } else {
        _795 = _771;
        _796 = _772;
        _797 = _773;
      }
      _798 = _userImageAdjust.x;
      _799 = _userImageAdjust.y;
      _803 = _799 + 1.0f;
      _807 = _798 + 0.5f;
      _808 = ((_795 + -0.5f) * _803) + _807;
      _809 = ((_796 + -0.5f) * _803) + _807;
      _810 = ((_797 + -0.5f) * _803) + _807;
      _812 = _colorBlind0.x;
      _813 = _colorBlind0.y;
      _814 = _colorBlind0.z;
      _816 = _colorBlind1.x;
      _817 = _colorBlind1.y;
      _818 = _colorBlind1.z;
      _820 = _colorBlind2.x;
      _821 = _colorBlind2.y;
      _822 = _colorBlind2.z;
      _835 = _userImageAdjust.w;
      _840 = 2.2f / ((min(max(_835, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _851 = exp2(log2(saturate(mad(_814, _810, mad(_813, _809, (_812 * _808))))) * _840);
      _852 = exp2(log2(saturate(mad(_818, _810, mad(_817, _809, (_816 * _808))))) * _840);
      _853 = exp2(log2(saturate(mad(_822, _810, mad(_821, _809, (_820 * _808))))) * _840);
    } else {
      _851 = _758;
      _852 = _759;
      _853 = _760;
    }
  } else {
    _851 = _478;
    _852 = _479;
    _853 = _480;
  }
  if (_484 > 1.0f) {
    _859 = abs(_36);
    _860 = abs(_37 + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_484 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _864 = saturate(1.0f - (dot(float2(_859, _860), float2(_859, _860)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _869 = (_864 * _851);
    _870 = (_864 * _852);
    _871 = (_864 * _853);
  } else {
    _869 = _851;
    _870 = _852;
    _871 = _853;
  }
  _872 = _etcParams.z;
  if (and(_498, (_872 > 0.0f))) {
    _901 = select((_869 <= 0.0031308f), (_869 * 12.92f), (((pow(_869, 0.41666666f)) * 1.055f) + -0.055f));
    _902 = select((_870 <= 0.0031308f), (_870 * 12.92f), (((pow(_870, 0.41666666f)) * 1.055f) + -0.055f));
    _903 = select((_871 <= 0.0031308f), (_871 * 12.92f), (((pow(_871, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _901 = _869;
    _902 = _870;
    _903 = _871;
  }
  if (!(!(_484 >= 1.0f))) {
    _907 = _viewDir.w;
    _908 = (float)((uint)((uint)(_482)));
    if (!(_908 < _907)) {
      _912 = _screenSizeAndInvSize.y;
      if (!(_908 >= (_912 - _907))) {
        _917 = _901;
        _918 = _902;
        _919 = _903;
      } else {
        _917 = 0.0f;
        _918 = 0.0f;
        _919 = 0.0f;
      }
    } else {
      _917 = 0.0f;
      _918 = 0.0f;
      _919 = 0.0f;
    }
  } else {
    _917 = _901;
    _918 = _902;
    _919 = _903;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_917, _918, _919), _sunDirection.y, _moonDirection.y);
    _917 = _rndx_final_color.x;
    _918 = _rndx_final_color.y;
    _919 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _917;
  SV_Target.y = _918;
  SV_Target.z = _919;
  SV_Target.w = _495;
  return SV_Target;
}
