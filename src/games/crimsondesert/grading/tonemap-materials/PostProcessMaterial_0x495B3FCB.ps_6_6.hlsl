struct PostProcessScopeStruct {
  float _progress;
  float _lensRadius;
  float _lensDistance;
  float _lensYOffset;
  float _edgeSmoothness;
  float _distortionIntensity;
  float _chromaticRatio;
  float _opacity;
  uint _lensDirtTexture;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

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

struct BindlessParameters_PostProcessScope {
  PostProcessScopeStruct BindlessParameters_PostProcessScope;
};

typedef BindlessParameters_PostProcessScope BindlessParameters_PostProcessScope_t;
ConstantBuffer<BindlessParameters_PostProcessScope_t> BindlessParameters_PostProcessScope[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _24;
  float _26;
  float _27;
  float _28;
  int _29;
  float _36;
  float _37;
  float _38;
  int _39;
  float _46;
  float _47;
  float _48;
  int _49;
  float _56;
  float _57;
  int _59;
  int _61;
  float _68;
  float _69;
  int _70;
  float _77;
  float _78;
  int _79;
  float _86;
  float _87;
  float _90;
  float _91;
  float _92;
  int _94;
  float _101;
  float _102;
  float _103;
  float _104;
  float _105;
  float _106;
  float _107;
  float _108;
  float _155;
  float _156;
  float _421;
  float _624;
  float _625;
  float _626;
  float _719;
  float _720;
  float _721;
  float _775;
  float _776;
  float _777;
  float _792;
  float _793;
  float _794;
  float _824;
  float _825;
  float _826;
  float _840;
  float _841;
  float _842;
  float _110;
  float _111;
  float _114;
  float _118;
  float _122;
  float _127;
  float _137;
  float _149;
  float _157;
  float _158;
  float _161;
  float _162;
  bool _163;
  float _167;
  float _173;
  float _177;
  float _178;
  float _181;
  float _185;
  float _186;
  float _188;
  float _191;
  float _192;
  float _193;
  float _197;
  bool _198;
  float _205;
  float _206;
  float _207;
  float _221;
  float _224;
  float _227;
  float _228;
  float _230;
  float _235;
  float _236;
  float _237;
  float _239;
  float _240;
  float _241;
  float _242;
  float _244;
  float _251;
  float _252;
  float _253;
  float _255;
  float _261;
  float _263;
  float _264;
  float _265;
  float _266;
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
  float _297;
  float _298;
  float _299;
  float _300;
  float _302;
  float _309;
  float _318;
  float _322;
  float _330;
  float _339;
  float _343;
  float _347;
  float _349;
  float _355;
  float _356;
  int _362;
  int _369;
  int _370;
  float4 _377;
  float _381;
  float _392;
  float _395;
  float _405;
  float _406;
  float _407;
  uint _408;
  float _410;
  float _423;
  bool _424;
  float _427;
  float _428;
  float _451;
  float _452;
  float _453;
  float _455;
  float _456;
  float _457;
  float _459;
  float _460;
  float _461;
  float _477;
  float _478;
  float _479;
  float _480;
  float _481;
  float _488;
  float _489;
  float _490;
  float _509;
  float _510;
  float _511;
  float _512;
  float _513;
  float _514;
  float _515;
  float _516;
  float _517;
  float _563;
  float _564;
  float _565;
  float _566;
  float _567;
  float _568;
  float _569;
  float _571;
  int _573;
  float _577;
  float _586;
  float _587;
  float _588;
  float _589;
  float _595;
  float _598;
  float _605;
  float _606;
  float _607;
  float _636;
  float _661;
  float _662;
  float _663;
  float _682;
  float _683;
  float _684;
  float _685;
  float _688;
  float _690;
  float _694;
  float _695;
  float _696;
  float _697;
  float _699;
  float _702;
  float _722;
  float _723;
  float _727;
  float _731;
  float _732;
  float _733;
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
  float _759;
  float _764;
  float _782;
  float _783;
  float _787;
  float _795;
  float _830;
  float _831;
  float _835;
  _24 = _materialIndex;
  _26 = _srcTargetSizeAndInv.x;
  _27 = _srcTargetSizeAndInv.y;
  _28 = _26 / _27;
  _29 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessScope_load]
  _36 = BindlessParameters_PostProcessScope[((int)((uint)((uint)(select(((uint)_29 < (uint)170000), _29, 0))) + (uint)(0)))].BindlessParameters_PostProcessScope._lensRadius;
  _37 = WaveReadLaneFirst(_36);  // [sem: bindlessParameters_PostProcessScope_load_derived]
  _38 = max(_37, 0.0001f);
  _39 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessScope_load]
  _46 = BindlessParameters_PostProcessScope[((int)((uint)((uint)(select(((uint)_39 < (uint)170000), _39, 0))) + (uint)(0)))].BindlessParameters_PostProcessScope._edgeSmoothness;
  _47 = WaveReadLaneFirst(_46);  // [sem: bindlessParameters_PostProcessScope_load_derived]
  _48 = max(_47, 0.0001f);
  _49 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessScope_load]
  _56 = BindlessParameters_PostProcessScope[((int)((uint)((uint)(select(((uint)_49 < (uint)170000), _49, 0))) + (uint)(0)))].BindlessParameters_PostProcessScope._lensDistance;
  _57 = WaveReadLaneFirst(_56);  // [sem: bindlessParameters_PostProcessScope_load_derived]
  _59 = _enableChromaticAberration;
  _61 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessScope_load]
  _68 = BindlessParameters_PostProcessScope[((int)((uint)((uint)(select(((uint)_61 < (uint)170000), _61, 0))) + (uint)(0)))].BindlessParameters_PostProcessScope._chromaticRatio;
  _69 = WaveReadLaneFirst(_68);  // [sem: bindlessParameters_PostProcessScope_load_derived]
  _70 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessScope_load]
  _77 = BindlessParameters_PostProcessScope[((int)((uint)((uint)(select(((uint)_70 < (uint)170000), _70, 0))) + (uint)(0)))].BindlessParameters_PostProcessScope._distortionIntensity;
  _78 = WaveReadLaneFirst(_77);  // [sem: bindlessParameters_PostProcessScope_load_derived]
  _79 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessScope_load]
  _86 = BindlessParameters_PostProcessScope[((int)((uint)((uint)(select(((uint)_79 < (uint)170000), _79, 0))) + (uint)(0)))].BindlessParameters_PostProcessScope._opacity;
  _87 = WaveReadLaneFirst(_86);  // [sem: bindlessParameters_PostProcessScope_load_derived]
  _90 = (TEXCOORD.x * 2.0f) + -1.0f;
  _91 = (TEXCOORD.y * 2.0f) + -1.0f;
  _92 = _28 * _90;
  _94 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessScope_load]
  _101 = BindlessParameters_PostProcessScope[((int)((uint)((uint)(select(((uint)_94 < (uint)170000), _94, 0))) + (uint)(0)))].BindlessParameters_PostProcessScope._lensYOffset;
  _102 = WaveReadLaneFirst(_101);  // [sem: bindlessParameters_PostProcessScope_load_derived]
  _103 = _57 * -0.5f;
  _104 = _57 * 0.5f;
  _105 = _48 * _38;
  _106 = _105 - _38;
  _107 = _102 + _91;
  _108 = _107 * _107;
  if (_57 > 0.1f) {
    _110 = _92 - _103;
    _111 = _92 - _104;
    _114 = sqrt(_108 + (_110 * _110));
    _118 = sqrt(_108 + (_111 * _111));
    _122 = _38 * 0.6f;
    _127 = saturate((((_118 - _114) * 0.5f) / _122) + 0.5f);  // [sem: expr_sat]
    _137 = saturate((((_118 + _106) + (_127 * (_114 - _118))) - ((_127 * _122) * (1.0f - _127))) / _105);  // [sem: expr_sat]
    _155 = ((_137 * _137) * (3.0f - (_137 * 2.0f)));
    _156 = select(((_114 / _38) < (_118 / _38)), _103, _104);
  } else {
    _149 = saturate((sqrt((_92 * _92) + (_91 * _91)) + _106) / _105);  // [sem: expr_sat]
    _155 = ((_149 * _149) * (3.0f - (_149 * 2.0f)));
    _156 = 0.0f;
  }
  _157 = 1.0f - _155;
  _158 = _92 - _156;
  _161 = sqrt((_158 * _158) + _108);
  _162 = _161 / _38;
  _163 = (_161 > 1e-05f);
  _167 = select(_163, (_107 / _161), 1.0f);
  _173 = saturate(abs(TEXCOORD.x + -0.5f) / (saturate(_57) * 0.08f));  // [sem: expr_sat]
  _177 = (_173 * _173) * (3.0f - (_173 * 2.0f));
  _178 = 1.0f - _48;
  _181 = saturate((_162 - _178) / _48);  // [sem: expr_sat]
  _185 = (_181 * _181) * (3.0f - (_181 * 2.0f));
  _186 = select(_163, (_158 / _161), 0.0f) / _28;
  _188 = (_177 * _78) * _185;
  _191 = (_188 * _186) + TEXCOORD.x;
  _192 = (_188 * _167) + TEXCOORD.y;
  _193 = _186 * _177;
  _197 = sqrt((_193 * _193) + (_167 * _167));
  _198 = (_197 > 1e-05f);
  _205 = ((((float)((uint)((uint)(_59)))) * 0.015f) * _69) * _185;
  _206 = select(_198, (_193 / _197), 0.0f) * _205;
  _207 = select(_198, (_167 / _197), 1.0f) * _205;
  _221 = _sunDirection.y;
  _224 = saturate((_221 + 0.1f) * 5.0f);  // [sem: expr_sat]
  _227 = _sunDirection.x;
  _228 = _sunDirection.z;
  _230 = rsqrt(dot(float3(_227, _221, _228), float3(_227, _221, _228)));  // [sem: invLength]
  _235 = _moonDirection.x;
  _236 = _moonDirection.y;
  _237 = _moonDirection.z;
  _239 = rsqrt(dot(float3(_235, _236, _237), float3(_235, _236, _237)));  // [sem: invLength]
  _240 = _239 * _235;
  _241 = _239 * _236;
  _242 = _239 * _237;
  _244 = (3.0f - (_224 * 2.0f)) * (_224 * _224);
  _251 = (((_230 * _227) - _240) * _244) + _240;
  _252 = (((_230 * _221) - _241) * _244) + _241;
  _253 = (((_230 * _228) - _242) * _244) + _242;
  _255 = rsqrt(dot(float3(_251, _252, _253), float3(_251, _252, _253)));  // [sem: invLength]
  _261 = ((1.0f - TEXCOORD.y) * 2.0f) + -1.0f;
  _263 = _invViewProjRelative[0].x;
  _264 = _invViewProjRelative[1].x;
  _265 = _invViewProjRelative[2].x;
  _266 = _invViewProjRelative[3].x;
  _268 = _invViewProjRelative[0].y;
  _269 = _invViewProjRelative[1].y;
  _270 = _invViewProjRelative[2].y;
  _271 = _invViewProjRelative[3].y;
  _273 = _invViewProjRelative[0].z;
  _274 = _invViewProjRelative[1].z;
  _275 = _invViewProjRelative[2].z;
  _276 = _invViewProjRelative[3].z;
  _278 = _invViewProjRelative[0].w;
  _279 = _invViewProjRelative[1].w;
  _280 = _invViewProjRelative[2].w;
  _281 = _invViewProjRelative[3].w;
  _297 = (_281 + _276) + mad(_271, _261, (_266 * _90));
  _298 = ((mad(_268, _261, (_263 * _90)) + _273) + _278) / _297;
  _299 = ((_279 + _274) + mad(_269, _261, (_264 * _90))) / _297;
  _300 = ((_280 + _275) + mad(_270, _261, (_265 * _90))) / _297;
  _302 = rsqrt(dot(float3(_298, _299, _300), float3(_298, _299, _300)));  // [sem: invLength]
  // [sem: expr_sat]
  _309 = saturate((dot(float3((_302 * _298), (_302 * _299), (_302 * _300)), float3((_251 * _255), (_252 * _255), (_253 * _255))) + -0.5f) * 2.0f);
  _318 = max(0.5f, _178);
  _322 = saturate(((_162 + -0.4f) - _318) * 4.9999995f);  // [sem: expr_sat]
  _330 = saturate((0.5f - _155) * -2.0f);  // [sem: expr_sat]
  _339 = (_318 + 0.4f) * 2.0f;
  _343 = saturate((_162 - _339) / (((_318 + 0.6f) * 0.01f) - _339));  // [sem: expr_sat]
  _347 = (_343 * _343) * (3.0f - (_343 * 2.0f));
  _349 = (_347 * _347) * max((((_322 * _322) * _177) * (3.0f - (_322 * 2.0f))), ((_330 * _330) * (3.0f - (_330 * 2.0f))));
  _355 = (((_244 * 1.3999999f) + 5.6f) * saturate(exp2(log2((_309 * _309) * (3.0f - (_309 * 2.0f))) * 3.0f))) * saturate(1.4f - _155);
  _356 = _349 * _355;
  _362 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessScope_load]
  _369 = BindlessParameters_PostProcessScope[((int)((uint)((uint)(select(((uint)_362 < (uint)170000), _362, 0))) + (uint)(0)))].BindlessParameters_PostProcessScope._lensDirtTexture;
  _370 = WaveReadLaneFirst(_369);  // [sem: bindlessParameters_PostProcessScope_load_derived]
  _377 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_370 < (uint)65000), _370, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((TEXCOORD.x * 1.2f) * _28), (TEXCOORD.y * 1.2f)));
  _381 = dot(float3(0.3f, 0.59f, 0.11f), float3(_377.x, _377.y, _377.z));
  _392 = _exposure0.x;
  _395 = (1.0f / max(0.001f, _392)) * (_349 * (_355 + 3.0f));
  _405 = ((_395 * (lerp(_381, _377.x, _356))) + ((((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2((_191 - _206), (_192 - _207))))).x) * _157)) * _87;
  _406 = ((_395 * (lerp(_381, _377.y, _356))) + ((((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2(_191, _192)))).y) * _157)) * _87;
  _407 = ((_395 * (lerp(_381, _377.z, _356))) + ((((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2((_206 + _191), (_207 + _192))))).z) * _157)) * _87;
  _408 = (uint)(SV_Position.y);
  _410 = _etcParams.y;
  if (_410 == 1.0f) {
    _421 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _408, 0)))).x) & 127)))) + 0.5f);
  } else {
    _421 = 1.0f;
  }
  _423 = _localToneMappingParams.w;
  _424 = (_423 > 0.0f);
  if (_424) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_405, _406, _407));
    _682 = _rndx_tonemapped_color.x;
    _683 = _rndx_tonemapped_color.y;
    _684 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _685 = _etcParams.z;
    if (_685 == 0.0f) {
      _688 = _etcParams.w;
      _690 = 1.0f - abs(_688);
      _694 = saturate(_688);  // [sem: _688_sat]
      _695 = (_690 * _682) + _694;
      _696 = (_690 * _683) + _694;
      _697 = (_690 * _684) + _694;
      _699 = _colorGradingParams.w;
      if (_699 > 0.0f) {
        _702 = saturate(_699);  // [sem: _699_sat]
        _719 = (((max(0.0f, (1.0f - _695)) - _695) * _702) + _695);
        _720 = (((max(0.0f, (1.0f - _696)) - _696) * _702) + _696);
        _721 = (((max(0.0f, (1.0f - _697)) - _697) * _702) + _697);
      } else {
        _719 = _695;
        _720 = _696;
        _721 = _697;
      }
      _722 = _userImageAdjust.x;
      _723 = _userImageAdjust.y;
      _727 = _723 + 1.0f;
      _731 = _722 + 0.5f;
      _732 = ((_719 + -0.5f) * _727) + _731;
      _733 = ((_720 + -0.5f) * _727) + _731;
      _734 = ((_721 + -0.5f) * _727) + _731;
      _736 = _colorBlind0.x;
      _737 = _colorBlind0.y;
      _738 = _colorBlind0.z;
      _740 = _colorBlind1.x;
      _741 = _colorBlind1.y;
      _742 = _colorBlind1.z;
      _744 = _colorBlind2.x;
      _745 = _colorBlind2.y;
      _746 = _colorBlind2.z;
      _759 = _userImageAdjust.w;
      _764 = 2.2f / ((min(max(_759, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _775 = exp2(log2(saturate(mad(_738, _734, mad(_737, _733, (_736 * _732))))) * _764);
      _776 = exp2(log2(saturate(mad(_742, _734, mad(_741, _733, (_740 * _732))))) * _764);
      _777 = exp2(log2(saturate(mad(_746, _734, mad(_745, _733, (_744 * _732))))) * _764);
    } else {
      _775 = _682;
      _776 = _683;
      _777 = _684;
    }
  } else {
    _775 = _405;
    _776 = _406;
    _777 = _407;
  }
  if (_410 > 1.0f) {
    _782 = abs(_90);
    _783 = abs(_91);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_410 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _787 = saturate(1.0f - (dot(float2(_782, _783), float2(_782, _783)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _792 = (_787 * _775);
    _793 = (_787 * _776);
    _794 = (_787 * _777);
  } else {
    _792 = _775;
    _793 = _776;
    _794 = _777;
  }
  _795 = _etcParams.z;
  if (and(_424, (_795 > 0.0f))) {
    _824 = select((_792 <= 0.0031308f), (_792 * 12.92f), (((pow(_792, 0.41666666f)) * 1.055f) + -0.055f));
    _825 = select((_793 <= 0.0031308f), (_793 * 12.92f), (((pow(_793, 0.41666666f)) * 1.055f) + -0.055f));
    _826 = select((_794 <= 0.0031308f), (_794 * 12.92f), (((pow(_794, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _824 = _792;
    _825 = _793;
    _826 = _794;
  }
  if (!(!(_410 >= 1.0f))) {
    _830 = _viewDir.w;
    _831 = (float)((uint)((uint)(_408)));
    if (!(_831 < _830)) {
      _835 = _screenSizeAndInvSize.y;
      if (!(_831 >= (_835 - _830))) {
        _840 = _824;
        _841 = _825;
        _842 = _826;
      } else {
        _840 = 0.0f;
        _841 = 0.0f;
        _842 = 0.0f;
      }
    } else {
      _840 = 0.0f;
      _841 = 0.0f;
      _842 = 0.0f;
    }
  } else {
    _840 = _824;
    _841 = _825;
    _842 = _826;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_840, _841, _842), _sunDirection.y, _moonDirection.y);
    _840 = _rndx_final_color.x;
    _841 = _rndx_final_color.y;
    _842 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _840;
  SV_Target.y = _841;
  SV_Target.z = _842;
  SV_Target.w = _421;
  return SV_Target;
}
