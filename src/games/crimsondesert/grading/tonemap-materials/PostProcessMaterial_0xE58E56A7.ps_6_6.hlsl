struct PostProcessMemoryRead_CDStruct {
  float _memoryReadProgress;
  float _memoryReadBackgroundOpacity;
  float _memoryOpacity;
  float _enemyBossOpacity;
  uint _noiseTex;
  uint _auraTex;
  uint _glitchTex;
  float _radius;
  float _squareSize;
  float _maskThreshold;
  float3 _cubeSpaceSkyColor;
  float _cubeSpaceGradientRatio;
  float _cubeSpaceEffectRatio;
  float _cubeSpaceSpeedRatio;
  float _tempCubeSpaceRatio;
  float _fishEyeMaxPower;
  float _vignetteIntensity;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t36, space36);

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

struct BindlessParameters_PostProcessMemoryRead_CD {
  PostProcessMemoryRead_CDStruct BindlessParameters_PostProcessMemoryRead_CD;
};

typedef BindlessParameters_PostProcessMemoryRead_CD BindlessParameters_PostProcessMemoryRead_CD_t;
ConstantBuffer<BindlessParameters_PostProcessMemoryRead_CD_t> BindlessParameters_PostProcessMemoryRead_CD[] : register(b0, space100);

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
  int _30;
  float4 _33;
  float _42;
  float _43;
  float _44;
  float _45;
  float _47;
  float _49;
  float _51;
  float _53;
  float _57;
  int _58;
  float _65;
  float _66;
  int _67;
  float _74;
  float _75;
  float _78;
  float _124;
  float _125;
  float _126;
  float _127;
  int _128;
  float _133;
  float _134;
  float _135;
  float _136;
  int _137;
  float _142;
  float _143;
  float _144;
  float _145;
  int _146;
  float _223;
  float _309;
  float _310;
  float _484;
  float _535;
  float _740;
  float _741;
  float _742;
  float _835;
  float _836;
  float _837;
  float _891;
  float _892;
  float _893;
  float _909;
  float _910;
  float _911;
  float _941;
  float _942;
  float _943;
  float _956;
  float _957;
  float _958;
  float _81;
  float _82;
  float _83;
  float _84;
  float _90;
  float _91;
  float _92;
  float _93;
  float _99;
  float _100;
  float _101;
  float _102;
  int _108;
  float _115;
  float _116;
  float _117;
  float _118;
  float _119;
  float _120;
  float _121;
  float _122;
  int _130;
  int _139;
  float _147;
  float _148;
  float _149;
  float _153;
  float _154;
  float _155;
  float _169;
  float _170;
  float _177;
  float _178;
  float _179;
  float _190;
  bool _191;
  float _192;
  float _193;
  float _194;
  float _195;
  int _196;
  float _206;
  float _207;
  float _208;
  float _209;
  float _210;
  float _211;
  float _225;
  float _226;
  float _228;
  float _232;
  int _235;
  int _242;
  int _243;
  int _253;
  float _260;
  float _261;
  float _262;
  uint2 _268;
  uint _283;
  int _285;
  float _293;
  float _294;
  float _296;
  float _297;
  float _298;
  float _312;
  float _313;
  float _314;
  float _315;
  float _317;
  float _318;
  float _319;
  float _320;
  float _323;
  float _324;
  float _326;
  float _327;
  float _336;
  float _337;
  float _351;
  float _359;
  uint _368;
  uint _369;
  uint4 _371;
  float4 _374;
  float _392;
  float _393;
  float _394;
  float _396;
  float _397;
  float _398;
  float _399;
  float _402;
  float _403;
  float _406;
  float _407;
  float _411;
  float _413;
  float _414;
  float _415;
  float _416;
  float _418;
  float _421;
  float _422;
  float _423;
  float _424;
  float _433;
  float _437;
  float _441;
  float _443;
  int _457;
  int _460;
  float _467;
  float _468;
  int _471;
  int _474;
  float _481;
  float _482;
  int _485;
  float _492;
  float _493;
  float _499;
  float _500;
  float _501;
  float _508;
  float _512;
  float _519;
  float _520;
  float _521;
  uint _522;
  float _524;
  float _537;
  bool _538;
  float _541;
  float _543;
  float _544;
  float _567;
  float _568;
  float _569;
  float _571;
  float _572;
  float _573;
  float _575;
  float _576;
  float _577;
  float _593;
  float _594;
  float _595;
  float _596;
  float _597;
  float _604;
  float _605;
  float _606;
  float _625;
  float _626;
  float _627;
  float _628;
  float _629;
  float _630;
  float _631;
  float _632;
  float _633;
  float _679;
  float _680;
  float _681;
  float _682;
  float _683;
  float _684;
  float _685;
  float _687;
  int _689;
  float _693;
  float _702;
  float _703;
  float _704;
  float _705;
  float _711;
  float _714;
  float _721;
  float _722;
  float _723;
  float _752;
  float _777;
  float _778;
  float _779;
  float _798;
  float _799;
  float _800;
  float _801;
  float _804;
  float _806;
  float _810;
  float _811;
  float _812;
  float _813;
  float _815;
  float _818;
  float _838;
  float _839;
  float _843;
  float _847;
  float _848;
  float _849;
  float _850;
  float _852;
  float _853;
  float _854;
  float _856;
  float _857;
  float _858;
  float _860;
  float _861;
  float _862;
  float _875;
  float _880;
  float _899;
  float _900;
  float _904;
  float _912;
  float _946;
  float _947;
  float _951;
  int __loop_jump_target = -1;
  _30 = _materialIndex;
  _33 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _42 = (TEXCOORD.x * 2.0f) + -1.0f;
  _43 = TEXCOORD.y * 2.0f;
  _44 = 1.0f - _43;
  _45 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
  _47 = _invViewProj[3].x;
  _49 = _invViewProj[3].y;
  _51 = _invViewProj[3].z;
  _53 = _invViewProj[3].w;
  _57 = mad(_51, _45, mad(_49, _44, (_47 * _42))) + _53;
  _58 = WaveReadLaneFirst(_30);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _65 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_58 < (uint)170000), _58, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._radius;
  _66 = WaveReadLaneFirst(_65);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  _67 = WaveReadLaneFirst(_30);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _74 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_67 < (uint)170000), _67, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._memoryReadProgress;
  _75 = WaveReadLaneFirst(_74);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  _78 = saturate(1.0f - _75) * _66;
  if (!(!(_78 >= 0.001f))) {
    _81 = _invViewProj[2].w;
    _82 = _invViewProj[2].z;
    _83 = _invViewProj[2].y;
    _84 = _invViewProj[2].x;
    _90 = _invViewProj[1].w;
    _91 = _invViewProj[1].z;
    _92 = _invViewProj[1].y;
    _93 = _invViewProj[1].x;
    _99 = _invViewProj[0].w;
    _100 = _invViewProj[0].z;
    _101 = _invViewProj[0].y;
    _102 = _invViewProj[0].x;
    _108 = WaveReadLaneFirst(_30);
    // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
    _115 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_108 < (uint)170000), _108, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._squareSize;
    _116 = WaveReadLaneFirst(_115);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
    _117 = _116 * ((mad(_100, _45, mad(_101, _44, (_102 * _42))) + _99) / _57);
    _118 = _116 * ((mad(_91, _45, mad(_92, _44, (_93 * _42))) + _90) / _57);
    _119 = _116 * ((mad(_82, _45, mad(_83, _44, (_84 * _42))) + _81) / _57);
    _120 = floor(_117);
    _121 = floor(_118);
    _122 = floor(_119);
    _124 = 10.0f;
    _125 = 0.0f;
    _126 = 0.0f;
    _127 = 0.0f;
    _128 = -1;
    while(true) {
      _133 = _124;
      _134 = _125;
      _135 = _126;
      _136 = _127;
      _137 = -1;
      while(true) {
        _142 = _133;
        _143 = _134;
        _144 = _135;
        _145 = _136;
        _146 = -1;
        while(true) {
          _147 = (float)((int)(_146));
          _148 = (float)((int)(_137));
          _149 = (float)((int)(_128));
          _153 = sin(_147 + _120);
          _154 = sin(_148 + _121);
          _155 = sin(_149 + _122);
          _169 = _time.x;
          _170 = _169 * 0.2f;
          _177 = sin(_170 * frac(sin(dot(float3(_153, _154, _155), float3(12.989f, 78.233f, 37.719f))) * 143758.55f)) + _147;
          _178 = sin(_170 * frac(sin(dot(float3(_153, _154, _155), float3(39.346f, 11.135f, 83.155f))) * 143758.55f)) + _148;
          _179 = sin(_170 * frac(sin(dot(float3(_153, _154, _155), float3(73.156f, 52.235f, 9.151f))) * 143758.55f)) + _149;
          _190 = max(abs((_120 - _117) + _177), max(abs((_121 - _118) + _178), abs((_122 - _119) + _179)));
          _191 = (_190 < _142);
          _192 = select(_191, _190, _142);
          _193 = select(_191, _177, _143);
          _194 = select(_191, _178, _144);
          _195 = select(_191, _179, _145);
          _196 = (int)(_146) + (int)(1);
          if (!(_196 == 2)) {
            _142 = _192;
            _143 = _193;
            _144 = _194;
            _145 = _195;
            _146 = _196;
            continue;
          }
          break;
          break;
        }
        _139 = (int)(_137) + (int)(1);
        if (!(_139 == 2)) {
          _133 = _192;
          _134 = _193;
          _135 = _194;
          _136 = _195;
          _137 = _139;
          continue;
        }
        break;
        break;
      }
      _130 = (int)(_128) + (int)(1);
      if (!(_130 == 2)) {
        _124 = _192;
        _125 = _193;
        _126 = _194;
        _127 = _195;
        _128 = _130;
        continue;
      }
      break;
      break;
    }
    _206 = _mainPosition.x;
    _207 = _mainPosition.y;
    _208 = _mainPosition.z;
    _209 = ((_193 + _120) / _116) - _206;
    _210 = ((_194 + _121) / _116) - _207;
    _211 = ((_195 + _122) / _116) - _208;
    // [sem: expr_sat]
    _223 = saturate((_192 + 1.0f) - ((1.0f - ((1.0f / max(1e-05f, _78)) * sqrt(dot(float3(_209, _210, _211), float3(_209, _210, _211))))) * 1.4705882f));
  } else {
    _223 = 1.0f;  // [sem: expr_sat]
  }
  _225 = _srcTargetSizeAndInv.x;
  _226 = _srcTargetSizeAndInv.y;
  _228 = 4.0f / (_225 / _226);
  _232 = _time.x;
  _235 = WaveReadLaneFirst(_30);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _242 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_235 < (uint)170000), _235, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._noiseTex;
  _243 = WaveReadLaneFirst(_242);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  _253 = WaveReadLaneFirst(_30);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _260 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_253 < (uint)170000), _253, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._memoryReadProgress;
  _261 = WaveReadLaneFirst(_260);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  _262 = _261 * ((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_243 < (uint)65000), _243, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_228 * TEXCOORD.x), ((_232 * 0.15f) + (_228 * TEXCOORD.y)))))).y) + -0.3f);
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_268.x, _268.y);
  // [sem: _3__36__0__0__g_CustomRenderPassValue_load]
  _283 = __3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_268.x))))))) + 0.5f) * ((_262 * 0.001f) + TEXCOORD.x))), ((int)((((float)((int)((int)((float)((int)((int)(_268.y))))))) + 0.5f) * ((_262 * 0.01f) + TEXCOORD.y))), 0));
  _285 = _283.x & 255;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _293 = (((float)((uint)((uint)((uint)((uint)(_283.x)) >> 20)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _294 = (((float)((uint)((uint)(((uint)((uint)(_283.x)) >> 8) & 4095)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _296 = 1.0f - abs(_293);
  _297 = abs(_294);
  _298 = _296 - _297;
  if (!(_298 >= 0.0f)) {
    _309 = (select((_293 >= 0.0f), 1.0f, -1.0f) * (1.0f - _297));
    _310 = (select((_294 >= 0.0f), 1.0f, -1.0f) * _296);
  } else {
    _309 = _293;
    _310 = _294;
  }
  _312 = rsqrt(dot(float3(_309, _310, _298), float3(_309, _310, _298)));  // [sem: invLength]
  _313 = _312 * _309;
  _314 = _312 * _310;
  _315 = _312 * _298;
  _317 = rsqrt(dot(float3(_313, _314, _315), float3(_313, _314, _315)));  // [sem: invLength]
  _318 = _317 * _313;
  _319 = _317 * _314;
  _320 = _317 * _315;
  _323 = (_262 * 0.0005f) + TEXCOORD.x;
  _324 = (_262 * 0.005f) + TEXCOORD.y;
  _326 = _customRenderPassSizeInvSize.x;
  _327 = _customRenderPassSizeInvSize.y;
  _336 = _bufferSizeAndInvSize.x;
  _337 = _bufferSizeAndInvSize.y;
  _351 = _nearFarProj.x;
  // [sem: expr_sat]
  _359 = saturate(ceil(((_351 / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)((uint)((_336 * _323) + -0.5f))), ((int)((uint)((_337 * _324) + -0.5f))), 0)))).x) & 16777215)))) * 5.960465e-08f))) + 0.1f) - (_351 / max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_326 * _323)), ((int)(_327 * _324)), 0)))).x)))));
  _368 = (uint)((_336 * ((_262 * 0.00025f) + TEXCOORD.x)) + -0.5f);
  _369 = (uint)((_337 * ((_262 * 0.0025f) + TEXCOORD.y)) + -0.5f);
  _371 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_368, _369, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
  _374 = __3__36__0__0__g_gbufferNormal.Load(int3(_368, _369, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _392 = (saturate(_374.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _393 = (saturate(_374.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _394 = (saturate(_374.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _396 = rsqrt(dot(float3(_392, _393, _394), float3(_392, _393, _394)));  // [sem: invLength]
  _397 = _396 * _392;
  _398 = _396 * _393;
  _399 = _394 * _396;
  _402 = (((float)((uint)((uint)(((uint)((uint)(_371.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _403 = (((float)((uint)((uint)(_371.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _406 = (_402 + _403) * 0.5f;
  _407 = (_402 - _403) * 0.5f;
  _411 = (1.0f - abs(_406)) - abs(_407);
  _413 = rsqrt(dot(float3(_406, _407, _411), float3(_406, _407, _411)));  // [sem: invLength]
  _414 = _413 * _406;
  _415 = _413 * _407;
  _416 = _413 * _411;
  _418 = select((_399 >= 0.0f), 1.0f, -1.0f);
  _421 = -0.0f - (1.0f / (_418 + _399));
  _422 = _398 * _421;
  _423 = _422 * _397;
  _424 = _418 * _397;
  _433 = mad(_416, _397, mad(_415, _423, ((((_424 * _397) * _421) + 1.0f) * _414)));
  _437 = mad(_416, _398, mad(_415, (_418 + (_422 * _398)), ((_414 * _418) * _423)));
  _441 = mad(_416, _399, mad(_415, (-0.0f - _398), (-0.0f - (_424 * _414))));
  _443 = rsqrt(dot(float3(_433, _437, _441), float3(_433, _437, _441)));  // [sem: invLength]
  _457 = _renderPassMemory;
  [branch]
  if (_285 == _457) {
    _460 = WaveReadLaneFirst(_30);
    // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
    _467 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_460 < (uint)170000), _460, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._memoryOpacity;
    _468 = WaveReadLaneFirst(_467);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
    _484 = _468;
  } else {
    _471 = _renderPassEnemyBoss;
    if (_285 == _471) {
      _474 = WaveReadLaneFirst(_30);
      // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
      _481 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_474 < (uint)170000), _474, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._enemyBossOpacity;
      _482 = WaveReadLaneFirst(_481);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
      _484 = _482;
    } else {
      _484 = 1.0f;
    }
  }
  _485 = WaveReadLaneFirst(_30);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _492 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_485 < (uint)170000), _485, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._memoryReadProgress;
  _493 = WaveReadLaneFirst(_492);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  _499 = _viewDir.x;
  _500 = _viewDir.y;
  _501 = _viewDir.z;
  _508 = (saturate((_493 * 100.0f) + -99.0f) * _484) * exp2(log2(1.0f - abs(dot(float3(((((_443 * _433) - _318) * _359) + _318), ((((_443 * _437) - _319) * _359) + _319), ((((_443 * _441) - _320) * _359) + _320)), float3(_499, _500, _501)))) * 2.5f);
  _512 = select((!(_359 == 0.0f)), _508, ((_508 * 0.06f) + 0.007f));
  _519 = ((_512 - _33.x) * _223) + _33.x;
  _520 = ((_512 - _33.y) * _223) + _33.y;
  _521 = ((_512 - _33.z) * _223) + _33.z;
  _522 = (uint)(SV_Position.y);
  _524 = _etcParams.y;
  if (_524 == 1.0f) {
    _535 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _522, 0)))).x) & 127)))) + 0.5f);
  } else {
    _535 = _223;
  }
  _537 = _localToneMappingParams.w;
  _538 = (_537 > 0.0f);
  if (_538) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_519, _520, _521));
    _798 = _rndx_tonemapped_color.x;
    _799 = _rndx_tonemapped_color.y;
    _800 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _801 = _etcParams.z;
    if (_801 == 0.0f) {
      _804 = _etcParams.w;
      _806 = 1.0f - abs(_804);
      _810 = saturate(_804);  // [sem: _804_sat]
      _811 = (_806 * _798) + _810;
      _812 = (_806 * _799) + _810;
      _813 = (_806 * _800) + _810;
      _815 = _colorGradingParams.w;
      if (_815 > 0.0f) {
        _818 = saturate(_815);  // [sem: _815_sat]
        _835 = (((max(0.0f, (1.0f - _811)) - _811) * _818) + _811);
        _836 = (((max(0.0f, (1.0f - _812)) - _812) * _818) + _812);
        _837 = (((max(0.0f, (1.0f - _813)) - _813) * _818) + _813);
      } else {
        _835 = _811;
        _836 = _812;
        _837 = _813;
      }
      _838 = _userImageAdjust.x;
      _839 = _userImageAdjust.y;
      _843 = _839 + 1.0f;
      _847 = _838 + 0.5f;
      _848 = ((_835 + -0.5f) * _843) + _847;
      _849 = ((_836 + -0.5f) * _843) + _847;
      _850 = ((_837 + -0.5f) * _843) + _847;
      _852 = _colorBlind0.x;
      _853 = _colorBlind0.y;
      _854 = _colorBlind0.z;
      _856 = _colorBlind1.x;
      _857 = _colorBlind1.y;
      _858 = _colorBlind1.z;
      _860 = _colorBlind2.x;
      _861 = _colorBlind2.y;
      _862 = _colorBlind2.z;
      _875 = _userImageAdjust.w;
      _880 = 2.2f / ((min(max(_875, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _891 = exp2(log2(saturate(mad(_854, _850, mad(_853, _849, (_852 * _848))))) * _880);
      _892 = exp2(log2(saturate(mad(_858, _850, mad(_857, _849, (_856 * _848))))) * _880);
      _893 = exp2(log2(saturate(mad(_862, _850, mad(_861, _849, (_860 * _848))))) * _880);
    } else {
      _891 = _798;
      _892 = _799;
      _893 = _800;
    }
  } else {
    _891 = _519;
    _892 = _520;
    _893 = _521;
  }
  if (_524 > 1.0f) {
    _899 = abs(_42);
    _900 = abs(_43 + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_524 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _904 = saturate(1.0f - (dot(float2(_899, _900), float2(_899, _900)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _909 = (_904 * _891);
    _910 = (_904 * _892);
    _911 = (_904 * _893);
  } else {
    _909 = _891;
    _910 = _892;
    _911 = _893;
  }
  _912 = _etcParams.z;
  if (and(_538, (_912 > 0.0f))) {
    _941 = select((_909 <= 0.0031308f), (_909 * 12.92f), (((pow(_909, 0.41666666f)) * 1.055f) + -0.055f));
    _942 = select((_910 <= 0.0031308f), (_910 * 12.92f), (((pow(_910, 0.41666666f)) * 1.055f) + -0.055f));
    _943 = select((_911 <= 0.0031308f), (_911 * 12.92f), (((pow(_911, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _941 = _909;
    _942 = _910;
    _943 = _911;
  }
  if (!(!(_524 >= 1.0f))) {
    _946 = _viewDir.w;
    _947 = (float)((uint)((uint)(_522)));
    if (!(_947 < _946)) {
      _951 = _screenSizeAndInvSize.y;
      if (!(_947 >= (_951 - _946))) {
        _956 = _941;
        _957 = _942;
        _958 = _943;
      } else {
        _956 = 0.0f;
        _957 = 0.0f;
        _958 = 0.0f;
      }
    } else {
      _956 = 0.0f;
      _957 = 0.0f;
      _958 = 0.0f;
    }
  } else {
    _956 = _941;
    _957 = _942;
    _958 = _943;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_956, _957, _958), _sunDirection.y, _moonDirection.y);
    _956 = _rndx_final_color.x;
    _957 = _rndx_final_color.y;
    _958 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _956;
  SV_Target.y = _957;
  SV_Target.z = _958;
  SV_Target.w = _535;
  return SV_Target;
}
