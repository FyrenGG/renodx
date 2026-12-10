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
  float _241;
  float _446;
  float _447;
  float _448;
  float _541;
  float _542;
  float _543;
  float _597;
  float _598;
  float _599;
  float _618;
  float _619;
  float _620;
  float _650;
  float _651;
  float _652;
  float _666;
  float _667;
  float _668;
  float _135;
  float _137;
  float _140;
  float _143;
  float _146;
  float _148;
  float _176;
  float _186;
  float _191;
  float _201;
  float _206;
  float _216;
  int _217;
  float _224;
  uint _228;
  float _230;
  float _243;
  bool _244;
  float _247;
  float _249;
  float _250;
  float _273;
  float _274;
  float _275;
  float _277;
  float _278;
  float _279;
  float _281;
  float _282;
  float _283;
  float _299;
  float _300;
  float _301;
  float _302;
  float _303;
  float _310;
  float _311;
  float _312;
  float _331;
  float _332;
  float _333;
  float _334;
  float _335;
  float _336;
  float _337;
  float _338;
  float _339;
  float _385;
  float _386;
  float _387;
  float _388;
  float _389;
  float _390;
  float _391;
  float _393;
  int _395;
  float _399;
  float _408;
  float _409;
  float _410;
  float _411;
  float _417;
  float _420;
  float _427;
  float _428;
  float _429;
  float _458;
  float _483;
  float _484;
  float _485;
  float _504;
  float _505;
  float _506;
  float _507;
  float _510;
  float _512;
  float _516;
  float _517;
  float _518;
  float _519;
  float _521;
  float _524;
  float _544;
  float _545;
  float _549;
  float _553;
  float _554;
  float _555;
  float _556;
  float _558;
  float _559;
  float _560;
  float _562;
  float _563;
  float _564;
  float _566;
  float _567;
  float _568;
  float _581;
  float _586;
  float _608;
  float _609;
  float _613;
  float _621;
  float _656;
  float _657;
  float _661;
  float _678;
  float _679;
  float _680;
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
    _176 = exp2(log2(((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(((_127 * ((_109 * _137) + _146)) + TEXCOORD.x), ((_127 * ((_110 * _137) + _148)) + TEXCOORD.y))))).x) * 0.012683313f);
    _186 = (exp2(log2(max(0.0f, (_176 + -0.8359375f)) / (18.851562f - (_176 * 18.6875f))) * 6.277395f) * 10000.0f) + _129;
    _191 = exp2(log2(((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(((_127 * ((_109 * _140) + _146)) + TEXCOORD.x), ((_127 * ((_110 * _140) + _148)) + TEXCOORD.y))))).y) * 0.012683313f);
    _201 = (exp2(log2(max(0.0f, (_191 + -0.8359375f)) / (18.851562f - (_191 * 18.6875f))) * 6.277395f) * 10000.0f) + _130;
    _206 = exp2(log2(((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(((_127 * ((_109 * _143) + _146)) + TEXCOORD.x), ((_127 * ((_110 * _143) + _148)) + TEXCOORD.y))))).z) * 0.012683313f);
    _216 = (exp2(log2(max(0.0f, (_206 + -0.8359375f)) / (18.851562f - (_206 * 18.6875f))) * 6.277395f) * 10000.0f) + _131;
    _217 = (int)(_132) + (int)(1);
    if (!(_217 == 5)) {
      _129 = _186;
      _130 = _201;
      _131 = _216;
      _132 = _217;
      continue;
    }
    break;
    break;
  }
  _224 = _postProcessParams.x;
  _228 = (uint)(SV_Position.y);
  _230 = _etcParams.y;
  if (_230 == 1.0f) {
    _241 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _228, 0)))).x) & 127)))) + 0.5f);
  } else {
    _241 = _224;
  }
  _243 = _localToneMappingParams.w;
  _244 = (_243 > 0.0f);
  if (_244) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_186, _201, _216));
    _504 = _rndx_tonemapped_color.x;
    _505 = _rndx_tonemapped_color.y;
    _506 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _507 = _etcParams.z;
    if (_507 == 0.0f) {
      _510 = _etcParams.w;
      _512 = 1.0f - abs(_510);
      _516 = saturate(_510);  // [sem: _510_sat]
      _517 = (_512 * _504) + _516;
      _518 = (_512 * _505) + _516;
      _519 = (_512 * _506) + _516;
      _521 = _colorGradingParams.w;
      if (_521 > 0.0f) {
        _524 = saturate(_521);  // [sem: _521_sat]
        _541 = (((max(0.0f, (1.0f - _517)) - _517) * _524) + _517);
        _542 = (((max(0.0f, (1.0f - _518)) - _518) * _524) + _518);
        _543 = (((max(0.0f, (1.0f - _519)) - _519) * _524) + _519);
      } else {
        _541 = _517;
        _542 = _518;
        _543 = _519;
      }
      _544 = _userImageAdjust.x;
      _545 = _userImageAdjust.y;
      _549 = _545 + 1.0f;
      _553 = _544 + 0.5f;
      _554 = ((_541 + -0.5f) * _549) + _553;
      _555 = ((_542 + -0.5f) * _549) + _553;
      _556 = ((_543 + -0.5f) * _549) + _553;
      _558 = _colorBlind0.x;
      _559 = _colorBlind0.y;
      _560 = _colorBlind0.z;
      _562 = _colorBlind1.x;
      _563 = _colorBlind1.y;
      _564 = _colorBlind1.z;
      _566 = _colorBlind2.x;
      _567 = _colorBlind2.y;
      _568 = _colorBlind2.z;
      _581 = _userImageAdjust.w;
      _586 = 2.2f / ((min(max(_581, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _597 = exp2(log2(saturate(mad(_560, _556, mad(_559, _555, (_558 * _554))))) * _586);
      _598 = exp2(log2(saturate(mad(_564, _556, mad(_563, _555, (_562 * _554))))) * _586);
      _599 = exp2(log2(saturate(mad(_568, _556, mad(_567, _555, (_566 * _554))))) * _586);
    } else {
      _597 = _504;
      _598 = _505;
      _599 = _506;
    }
  } else {
    _597 = (_186 * 0.2f);
    _598 = (_201 * 0.2f);
    _599 = (_216 * 0.2f);
  }
  if (_230 > 1.0f) {
    _608 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _609 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _613 = saturate(1.0f - (dot(float2(_608, _609), float2(_608, _609)) * saturate(_230 + -1.0f)));  // [sem: expr_sat]
    _618 = (_613 * _597);
    _619 = (_613 * _598);
    _620 = (_613 * _599);
  } else {
    _618 = _597;
    _619 = _598;
    _620 = _599;
  }
  _621 = _etcParams.z;
  if (and(_244, (_621 > 0.0f))) {
    _650 = select((_618 <= 0.0031308f), (_618 * 12.92f), (((pow(_618, 0.41666666f)) * 1.055f) + -0.055f));
    _651 = select((_619 <= 0.0031308f), (_619 * 12.92f), (((pow(_619, 0.41666666f)) * 1.055f) + -0.055f));
    _652 = select((_620 <= 0.0031308f), (_620 * 12.92f), (((pow(_620, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _650 = _618;
    _651 = _619;
    _652 = _620;
  }
  if (!(!(_230 >= 1.0f))) {
    _656 = _viewDir.w;
    _657 = (float)((uint)((uint)(_228)));
    if (!(_657 < _656)) {
      _661 = _screenSizeAndInvSize.y;
      if (!(_657 >= (_661 - _656))) {
        _666 = _650;
        _667 = _651;
        _668 = _652;
      } else {
        _666 = 0.0f;
        _667 = 0.0f;
        _668 = 0.0f;
      }
    } else {
      _666 = 0.0f;
      _667 = 0.0f;
      _668 = 0.0f;
    }
  } else {
    _666 = _650;
    _667 = _651;
    _668 = _652;
  }
  _678 = exp2(log2(_666 * 0.0001f) * 0.15930176f);
  _679 = exp2(log2(_667 * 0.0001f) * 0.15930176f);
  _680 = exp2(log2(_668 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_678 * 18.6875f) + 1.0f)) * ((_678 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_679 * 18.6875f) + 1.0f)) * ((_679 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_680 * 18.6875f) + 1.0f)) * ((_680 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _241;
  return SV_Target;
}
