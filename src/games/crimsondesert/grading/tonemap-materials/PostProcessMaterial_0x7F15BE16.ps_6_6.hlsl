struct PostProcessChromaticRadialBlurStruct {
  float _ratio;
  float _start;
  float _offsetR;
  float _offsetG;
  float _offsetB;
  float _rangeR;
  float _rangeG;
  float _rangeB;
  float _centerX;
  float _centerY;
};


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

struct BindlessParameters_PostProcessChromaticRadialBlur {
  PostProcessChromaticRadialBlurStruct BindlessParameters_PostProcessChromaticRadialBlur;
};

typedef BindlessParameters_PostProcessChromaticRadialBlur BindlessParameters_PostProcessChromaticRadialBlur_t;
ConstantBuffer<BindlessParameters_PostProcessChromaticRadialBlur_t> BindlessParameters_PostProcessChromaticRadialBlur[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _18;
  int _19;
  float _26;
  float _27;
  int _28;
  float _35;
  float _36;
  int _37;
  float _44;
  float _45;
  int _46;
  float _53;
  float _54;
  int _55;
  float _62;
  float _63;
  int _64;
  float _71;
  float _72;
  int _73;
  float _80;
  float _81;
  int _82;
  float _89;
  float _90;
  int _91;
  float _98;
  float _99;
  int _100;
  float _107;
  float _108;
  float _109;
  float _110;
  int _116;
  float _127;
  float _129;
  float _130;
  float _131;
  int _132;
  float _205;
  float _410;
  float _411;
  float _412;
  float _505;
  float _506;
  float _507;
  float _561;
  float _562;
  float _563;
  float _582;
  float _583;
  float _584;
  float _614;
  float _615;
  float _616;
  float _630;
  float _631;
  float _632;
  float _135;
  float _137;
  float _140;
  float _143;
  float _146;
  float _148;
  float _174;
  float _177;
  float _180;
  int _181;
  float _188;
  uint _192;
  float _194;
  float _207;
  bool _208;
  float _211;
  float _213;
  float _214;
  float _237;
  float _238;
  float _239;
  float _241;
  float _242;
  float _243;
  float _245;
  float _246;
  float _247;
  float _263;
  float _264;
  float _265;
  float _266;
  float _267;
  float _274;
  float _275;
  float _276;
  float _295;
  float _296;
  float _297;
  float _298;
  float _299;
  float _300;
  float _301;
  float _302;
  float _303;
  float _349;
  float _350;
  float _351;
  float _352;
  float _353;
  float _354;
  float _355;
  float _357;
  int _359;
  float _363;
  float _372;
  float _373;
  float _374;
  float _375;
  float _381;
  float _384;
  float _391;
  float _392;
  float _393;
  float _422;
  float _447;
  float _448;
  float _449;
  float _468;
  float _469;
  float _470;
  float _471;
  float _474;
  float _476;
  float _480;
  float _481;
  float _482;
  float _483;
  float _485;
  float _488;
  float _508;
  float _509;
  float _513;
  float _517;
  float _518;
  float _519;
  float _520;
  float _522;
  float _523;
  float _524;
  float _526;
  float _527;
  float _528;
  float _530;
  float _531;
  float _532;
  float _545;
  float _550;
  float _572;
  float _573;
  float _577;
  float _585;
  float _620;
  float _621;
  float _625;
  int __loop_jump_target = -1;
  _18 = _materialIndex;
  _19 = WaveReadLaneFirst(_18);
  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load]
  _26 = BindlessParameters_PostProcessChromaticRadialBlur[((int)((uint)((uint)(select(((uint)_19 < (uint)170000), _19, 0))) + (uint)(0)))].BindlessParameters_PostProcessChromaticRadialBlur._ratio;
  _27 = WaveReadLaneFirst(_26);  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load_derived]
  _28 = WaveReadLaneFirst(_18);
  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load]
  _35 = BindlessParameters_PostProcessChromaticRadialBlur[((int)((uint)((uint)(select(((uint)_28 < (uint)170000), _28, 0))) + (uint)(0)))].BindlessParameters_PostProcessChromaticRadialBlur._start;
  _36 = WaveReadLaneFirst(_35);  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load_derived]
  _37 = WaveReadLaneFirst(_18);
  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load]
  _44 = BindlessParameters_PostProcessChromaticRadialBlur[((int)((uint)((uint)(select(((uint)_37 < (uint)170000), _37, 0))) + (uint)(0)))].BindlessParameters_PostProcessChromaticRadialBlur._rangeR;
  _45 = WaveReadLaneFirst(_44);  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load_derived]
  _46 = WaveReadLaneFirst(_18);
  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load]
  _53 = BindlessParameters_PostProcessChromaticRadialBlur[((int)((uint)((uint)(select(((uint)_46 < (uint)170000), _46, 0))) + (uint)(0)))].BindlessParameters_PostProcessChromaticRadialBlur._rangeG;
  _54 = WaveReadLaneFirst(_53);  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load_derived]
  _55 = WaveReadLaneFirst(_18);
  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load]
  _62 = BindlessParameters_PostProcessChromaticRadialBlur[((int)((uint)((uint)(select(((uint)_55 < (uint)170000), _55, 0))) + (uint)(0)))].BindlessParameters_PostProcessChromaticRadialBlur._rangeB;
  _63 = WaveReadLaneFirst(_62);  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load_derived]
  _64 = WaveReadLaneFirst(_18);
  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load]
  _71 = BindlessParameters_PostProcessChromaticRadialBlur[((int)((uint)((uint)(select(((uint)_64 < (uint)170000), _64, 0))) + (uint)(0)))].BindlessParameters_PostProcessChromaticRadialBlur._offsetR;
  _72 = WaveReadLaneFirst(_71);  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load_derived]
  _73 = WaveReadLaneFirst(_18);
  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load]
  _80 = BindlessParameters_PostProcessChromaticRadialBlur[((int)((uint)((uint)(select(((uint)_73 < (uint)170000), _73, 0))) + (uint)(0)))].BindlessParameters_PostProcessChromaticRadialBlur._offsetG;
  _81 = WaveReadLaneFirst(_80);  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load_derived]
  _82 = WaveReadLaneFirst(_18);
  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load]
  _89 = BindlessParameters_PostProcessChromaticRadialBlur[((int)((uint)((uint)(select(((uint)_82 < (uint)170000), _82, 0))) + (uint)(0)))].BindlessParameters_PostProcessChromaticRadialBlur._offsetB;
  _90 = WaveReadLaneFirst(_89);  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load_derived]
  _91 = WaveReadLaneFirst(_18);
  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load]
  _98 = BindlessParameters_PostProcessChromaticRadialBlur[((int)((uint)((uint)(select(((uint)_91 < (uint)170000), _91, 0))) + (uint)(0)))].BindlessParameters_PostProcessChromaticRadialBlur._centerX;
  _99 = WaveReadLaneFirst(_98);  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load_derived]
  _100 = WaveReadLaneFirst(_18);
  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load]
  _107 = BindlessParameters_PostProcessChromaticRadialBlur[((int)((uint)((uint)(select(((uint)_100 < (uint)170000), _100, 0))) + (uint)(0)))].BindlessParameters_PostProcessChromaticRadialBlur._centerY;
  _108 = WaveReadLaneFirst(_107);  // [sem: bindlessParameters_PostProcessChromaticRadialBlur_load_derived]
  _109 = TEXCOORD.x - _99;
  _110 = TEXCOORD.y - _108;
  _116 = _enableChromaticAberration;
  _127 = (((float)((uint)((uint)(_116)))) * _27) * saturate(((sqrt((_110 * _110) + (_109 * _109)) * 2.0f) - (_36 * 1.4142135f)) / max(0.001f, ((1.0f - _36) * 1.4142135f)));
  _129 = 0.0f;
  _130 = 0.0f;
  _131 = 0.0f;
  _132 = 0;
  while(true) {
    _135 = ((float)((int)(_132))) * 0.25f;
    _137 = (1.0f - _72) + (_135 * _45);
    _140 = (1.0f - _81) + (_135 * _54);
    _143 = (1.0f - _90) + (_135 * _63);
    _146 = _99 - TEXCOORD.x;
    _148 = _108 - TEXCOORD.y;
    _174 = (((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(((_127 * ((_109 * _137) + _146)) + TEXCOORD.x), ((_127 * ((_110 * _137) + _148)) + TEXCOORD.y))))).x) + _129;
    _177 = (((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(((_127 * ((_109 * _140) + _146)) + TEXCOORD.x), ((_127 * ((_110 * _140) + _148)) + TEXCOORD.y))))).y) + _130;
    _180 = (((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(((_127 * ((_109 * _143) + _146)) + TEXCOORD.x), ((_127 * ((_110 * _143) + _148)) + TEXCOORD.y))))).z) + _131;
    _181 = (int)(_132) + (int)(1);
    if (!(_181 == 5)) {
      _129 = _174;
      _130 = _177;
      _131 = _180;
      _132 = _181;
      continue;
    }
    break;
    break;
  }
  _188 = _postProcessParams.x;
  _192 = (uint)(SV_Position.y);
  _194 = _etcParams.y;
  if (_194 == 1.0f) {
    _205 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _192, 0)))).x) & 127)))) + 0.5f);
  } else {
    _205 = _188;
  }
  _207 = _localToneMappingParams.w;
  _208 = (_207 > 0.0f);
  if (_208) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_174, _177, _180));
    _468 = _rndx_tonemapped_color.x;
    _469 = _rndx_tonemapped_color.y;
    _470 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _471 = _etcParams.z;
    if (_471 == 0.0f) {
      _474 = _etcParams.w;
      _476 = 1.0f - abs(_474);
      _480 = saturate(_474);  // [sem: _474_sat]
      _481 = (_476 * _468) + _480;
      _482 = (_476 * _469) + _480;
      _483 = (_476 * _470) + _480;
      _485 = _colorGradingParams.w;
      if (_485 > 0.0f) {
        _488 = saturate(_485);  // [sem: _485_sat]
        _505 = (((max(0.0f, (1.0f - _481)) - _481) * _488) + _481);
        _506 = (((max(0.0f, (1.0f - _482)) - _482) * _488) + _482);
        _507 = (((max(0.0f, (1.0f - _483)) - _483) * _488) + _483);
      } else {
        _505 = _481;
        _506 = _482;
        _507 = _483;
      }
      _508 = _userImageAdjust.x;
      _509 = _userImageAdjust.y;
      _513 = _509 + 1.0f;
      _517 = _508 + 0.5f;
      _518 = ((_505 + -0.5f) * _513) + _517;
      _519 = ((_506 + -0.5f) * _513) + _517;
      _520 = ((_507 + -0.5f) * _513) + _517;
      _522 = _colorBlind0.x;
      _523 = _colorBlind0.y;
      _524 = _colorBlind0.z;
      _526 = _colorBlind1.x;
      _527 = _colorBlind1.y;
      _528 = _colorBlind1.z;
      _530 = _colorBlind2.x;
      _531 = _colorBlind2.y;
      _532 = _colorBlind2.z;
      _545 = _userImageAdjust.w;
      _550 = 2.2f / ((min(max(_545, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _561 = exp2(log2(saturate(mad(_524, _520, mad(_523, _519, (_522 * _518))))) * _550);
      _562 = exp2(log2(saturate(mad(_528, _520, mad(_527, _519, (_526 * _518))))) * _550);
      _563 = exp2(log2(saturate(mad(_532, _520, mad(_531, _519, (_530 * _518))))) * _550);
    } else {
      _561 = _468;
      _562 = _469;
      _563 = _470;
    }
  } else {
    _561 = (_174 * 0.2f);
    _562 = (_177 * 0.2f);
    _563 = (_180 * 0.2f);
  }
  if (_194 > 1.0f) {
    _572 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _573 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_194 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _577 = saturate(1.0f - (dot(float2(_572, _573), float2(_572, _573)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _582 = (_577 * _561);
    _583 = (_577 * _562);
    _584 = (_577 * _563);
  } else {
    _582 = _561;
    _583 = _562;
    _584 = _563;
  }
  _585 = _etcParams.z;
  if (and(_208, (_585 > 0.0f))) {
    _614 = select((_582 <= 0.0031308f), (_582 * 12.92f), (((pow(_582, 0.41666666f)) * 1.055f) + -0.055f));
    _615 = select((_583 <= 0.0031308f), (_583 * 12.92f), (((pow(_583, 0.41666666f)) * 1.055f) + -0.055f));
    _616 = select((_584 <= 0.0031308f), (_584 * 12.92f), (((pow(_584, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _614 = _582;
    _615 = _583;
    _616 = _584;
  }
  if (!(!(_194 >= 1.0f))) {
    _620 = _viewDir.w;
    _621 = (float)((uint)((uint)(_192)));
    if (!(_621 < _620)) {
      _625 = _screenSizeAndInvSize.y;
      if (!(_621 >= (_625 - _620))) {
        _630 = _614;
        _631 = _615;
        _632 = _616;
      } else {
        _630 = 0.0f;
        _631 = 0.0f;
        _632 = 0.0f;
      }
    } else {
      _630 = 0.0f;
      _631 = 0.0f;
      _632 = 0.0f;
    }
  } else {
    _630 = _614;
    _631 = _615;
    _632 = _616;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_630, _631, _632), _sunDirection.y, _moonDirection.y);
    _630 = _rndx_final_color.x;
    _631 = _rndx_final_color.y;
    _632 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _630;
  SV_Target.y = _631;
  SV_Target.z = _632;
  SV_Target.w = _205;
  return SV_Target;
}
