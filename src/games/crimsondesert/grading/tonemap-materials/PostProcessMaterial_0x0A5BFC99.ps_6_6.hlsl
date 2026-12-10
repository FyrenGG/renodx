struct PostProcessGhost_CDStruct {
  float _ghostFXRatio;
  uint _ghostNoiseTex;
  float _ghostNoiseIntensity;
  float _ghostFXColorInnerBrightness;
  uint _ghostFXColor1;
  uint _ghostFXColor2;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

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

struct BindlessParameters_PostProcessGhost_CD {
  PostProcessGhost_CDStruct BindlessParameters_PostProcessGhost_CD;
};

typedef BindlessParameters_PostProcessGhost_CD BindlessParameters_PostProcessGhost_CD_t;
ConstantBuffer<BindlessParameters_PostProcessGhost_CD_t> BindlessParameters_PostProcessGhost_CD[] : register(b0, space100);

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
  int _27;
  float _29;
  float _30;
  float4 _34;
  int _38;
  float _45;
  float _46;
  float _142;
  float _143;
  float _386;
  float _387;
  float _388;
  float _389;
  float _390;
  float _391;
  float _392;
  float _413;
  float _414;
  float _415;
  float _429;
  float _634;
  float _635;
  float _636;
  float _729;
  float _730;
  float _731;
  float _785;
  float _786;
  float _787;
  float _806;
  float _807;
  float _808;
  float _838;
  float _839;
  float _840;
  float _854;
  float _855;
  float _856;
  float _50;
  float _54;
  int _57;
  int _64;
  int _65;
  float4 _72;
  int _76;
  float _83;
  float _84;
  int _85;
  float _92;
  float _93;
  float _95;
  float _98;
  float _99;
  uint2 _101;
  uint _116;
  float _126;
  float _127;
  float _129;
  float _130;
  float _131;
  float _145;
  float _146;
  float _147;
  float _148;
  float _150;
  float _151;
  float _152;
  float _153;
  int _155;
  float _159;
  float _160;
  uint _165;
  uint _166;
  uint4 _168;
  float4 _171;
  float _189;
  float _190;
  float _191;
  float _193;
  float _194;
  float _195;
  float _196;
  float _199;
  float _200;
  float _203;
  float _204;
  float _208;
  float _210;
  float _211;
  float _212;
  float _213;
  float _215;
  float _218;
  float _219;
  float _220;
  float _221;
  float _230;
  float _234;
  float _238;
  float _240;
  float _245;
  float _246;
  float _247;
  float _262;
  float _263;
  float _266;
  int _267;
  float _274;
  float _275;
  float _276;
  int _277;
  float _284;
  float _285;
  float _295;
  float _296;
  float _297;
  float _299;
  float _305;
  int _306;
  int _313;
  int _314;
  float _323;
  float _324;
  float _325;
  float _336;
  float _337;
  int _341;
  int _348;
  int _349;
  float _362;
  float _363;
  float _364;
  float _365;
  float _366;
  float _373;
  float _374;
  float _375;
  int _393;
  float _400;
  float _401;
  float _402;
  uint _416;
  float _418;
  float _431;
  bool _432;
  float _435;
  float _437;
  float _438;
  float _461;
  float _462;
  float _463;
  float _465;
  float _466;
  float _467;
  float _469;
  float _470;
  float _471;
  float _487;
  float _488;
  float _489;
  float _490;
  float _491;
  float _498;
  float _499;
  float _500;
  float _519;
  float _520;
  float _521;
  float _522;
  float _523;
  float _524;
  float _525;
  float _526;
  float _527;
  float _573;
  float _574;
  float _575;
  float _576;
  float _577;
  float _578;
  float _579;
  float _581;
  int _583;
  float _587;
  float _596;
  float _597;
  float _598;
  float _599;
  float _605;
  float _608;
  float _615;
  float _616;
  float _617;
  float _646;
  float _671;
  float _672;
  float _673;
  float _692;
  float _693;
  float _694;
  float _695;
  float _698;
  float _700;
  float _704;
  float _705;
  float _706;
  float _707;
  float _709;
  float _712;
  float _732;
  float _733;
  float _737;
  float _741;
  float _742;
  float _743;
  float _744;
  float _746;
  float _747;
  float _748;
  float _750;
  float _751;
  float _752;
  float _754;
  float _755;
  float _756;
  float _769;
  float _774;
  float _796;
  float _797;
  float _801;
  float _809;
  float _844;
  float _845;
  float _849;
  _27 = _materialIndex;
  _29 = _srcTargetSizeAndInv.x;
  _30 = _srcTargetSizeAndInv.y;
  _34 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _38 = WaveReadLaneFirst(_27);
  // [sem: bindlessParameters_PostProcessGhost_CD_load]
  _45 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_38 < (uint)170000), _38, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostFXRatio;
  _46 = WaveReadLaneFirst(_45);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
  if (!(!(_46 >= 0.001f))) {
    _50 = 4.0f / (_29 / _30);
    _54 = _time.x;
    _57 = WaveReadLaneFirst(_27);
    // [sem: bindlessParameters_PostProcessGhost_CD_load]
    _64 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_57 < (uint)170000), _57, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostNoiseTex;
    _65 = WaveReadLaneFirst(_64);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
    _72 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_65 < (uint)65000), _65, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((TEXCOORD.x * 3.0f) * _50), ((_54 * 0.3f) + (_50 * TEXCOORD.y))));
    _76 = WaveReadLaneFirst(_27);
    // [sem: bindlessParameters_PostProcessGhost_CD_load]
    _83 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_76 < (uint)170000), _76, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostFXRatio;
    _84 = WaveReadLaneFirst(_83);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
    _85 = WaveReadLaneFirst(_27);
    // [sem: bindlessParameters_PostProcessGhost_CD_load]
    _92 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_85 < (uint)170000), _85, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostNoiseIntensity;
    _93 = WaveReadLaneFirst(_92);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
    _95 = _93 * (_84 * _72.y);
    _98 = (_95 * 0.01f) + TEXCOORD.x;
    _99 = (_95 * 0.05f) + TEXCOORD.y;
    __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_101.x, _101.y);
    // [sem: _3__36__0__0__g_CustomRenderPassValue_load]
    _116 = __3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_101.x))))))) + 0.5f) * _98)), ((int)((((float)((int)((int)((float)((int)((int)(_101.y))))))) + 0.5f) * _99)), 0));
    _126 = (((float)((uint)((uint)((uint)((uint)(_116.x)) >> 20)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _127 = (((float)((uint)((uint)(((uint)((uint)(_116.x)) >> 8) & 4095)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _129 = 1.0f - abs(_126);
    _130 = abs(_127);
    _131 = _129 - _130;
    if (!(_131 >= 0.0f)) {
      _142 = (select((_126 >= 0.0f), 1.0f, -1.0f) * (1.0f - _130));
      _143 = (select((_127 >= 0.0f), 1.0f, -1.0f) * _129);
    } else {
      _142 = _126;
      _143 = _127;
    }
    _145 = rsqrt(dot(float3(_142, _143, _131), float3(_142, _143, _131)));  // [sem: invLength]
    _146 = _145 * _142;
    _147 = _145 * _143;
    _148 = _145 * _131;
    _150 = rsqrt(dot(float3(_146, _147, _148), float3(_146, _147, _148)));  // [sem: invLength]
    _151 = _150 * _146;
    _152 = _150 * _147;
    _153 = _150 * _148;
    _155 = _renderPassNPCGhost;
    if ((_116.x & 255) == _155) {
      _159 = _bufferSizeAndInvSize.x;
      _160 = _bufferSizeAndInvSize.y;
      _165 = (uint)((_159 * _98) + -0.5f);
      _166 = (uint)((_160 * _99) + -0.5f);
      _168 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_165, _166, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
      _171 = __3__36__0__0__g_gbufferNormal.Load(int3(_165, _166, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
      _189 = (saturate(_171.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
      _190 = (saturate(_171.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
      _191 = (saturate(_171.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
      _193 = rsqrt(dot(float3(_189, _190, _191), float3(_189, _190, _191)));  // [sem: invLength]
      _194 = _193 * _189;
      _195 = _193 * _190;
      _196 = _191 * _193;
      _199 = (((float)((uint)((uint)(((uint)((uint)(_168.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
      _200 = (((float)((uint)((uint)(_168.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
      _203 = (_199 + _200) * 0.5f;
      _204 = (_199 - _200) * 0.5f;
      _208 = (1.0f - abs(_203)) - abs(_204);
      _210 = rsqrt(dot(float3(_203, _204, _208), float3(_203, _204, _208)));  // [sem: invLength]
      _211 = _210 * _203;
      _212 = _210 * _204;
      _213 = _210 * _208;
      _215 = select((_196 >= 0.0f), 1.0f, -1.0f);
      _218 = -0.0f - (1.0f / (_215 + _196));
      _219 = _195 * _218;
      _220 = _219 * _194;
      _221 = _215 * _194;
      _230 = mad(_213, _194, mad(_212, _220, ((((_221 * _194) * _218) + 1.0f) * _211)));
      _234 = mad(_213, _195, mad(_212, (_215 + (_219 * _195)), ((_211 * _215) * _220)));
      _238 = mad(_213, _196, mad(_212, (-0.0f - _195), (-0.0f - (_221 * _211))));
      _240 = rsqrt(dot(float3(_230, _234, _238), float3(_230, _234, _238)));  // [sem: invLength]
      _245 = _viewDir.x;
      _246 = _viewDir.y;
      _247 = _viewDir.z;
      // [sem: expr_sat]
      _262 = saturate(1.0f - dot(float3(((((_240 * _230) - _151) * 0.2f) + _151), ((((_240 * _234) - _152) * 0.2f) + _152), ((((_240 * _238) - _153) * 0.2f) + _153)), float3((-0.0f - _245), (-0.0f - _246), (-0.0f - _247))));
      _263 = _262 * 2.0f;
      _266 = 1.0f - saturate(_263 * _262);
      _267 = WaveReadLaneFirst(_27);
      // [sem: bindlessParameters_PostProcessGhost_CD_load]
      _274 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_267 < (uint)170000), _267, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostFXRatio;
      _275 = WaveReadLaneFirst(_274);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
      _276 = _275 * _266;
      _277 = WaveReadLaneFirst(_27);
      // [sem: bindlessParameters_PostProcessGhost_CD_load]
      _284 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_277 < (uint)170000), _277, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostFXColorInnerBrightness;
      _285 = WaveReadLaneFirst(_284);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
      _295 = (((_285 * _34.x) - _34.x) * _276) + _34.x;
      _296 = (((_285 * _34.y) - _34.y) * _276) + _34.y;
      _297 = (((_285 * _34.z) - _34.z) * _276) + _34.z;
      _299 = _262 * _266;
      _305 = saturate(_72.x * 40.0f) * saturate((_299 * _299) * 30.0f);  // [sem: expr_sat]
      _306 = WaveReadLaneFirst(_27);
      // [sem: bindlessParameters_PostProcessGhost_CD_load]
      _313 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_306 < (uint)170000), _306, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostFXColor1;
      _314 = WaveReadLaneFirst(_313);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
      _323 = ((float)((uint)((uint)(((uint)((uint)(_314)) >> 16) & 255)))) * 0.003921569f;
      _324 = ((float)((uint)((uint)(((uint)((uint)(_314)) >> 8) & 255)))) * 0.003921569f;
      _325 = ((float)((uint)((uint)(_314 & 255)))) * 0.003921569f;
      _336 = _exposure0.x;
      _337 = max(0.001f, _336);
      _341 = WaveReadLaneFirst(_27);
      // [sem: bindlessParameters_PostProcessGhost_CD_load]
      _348 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_341 < (uint)170000), _341, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostFXColor2;
      _349 = WaveReadLaneFirst(_348);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
      _362 = _exposure0.x;
      _363 = max(0.001f, _362);
      _364 = (((float)((uint)((uint)(((uint)((uint)(_349)) >> 16) & 255)))) * 0.003921569f) / _363;
      _365 = (((float)((uint)((uint)(((uint)((uint)(_349)) >> 8) & 255)))) * 0.003921569f) / _363;
      _366 = (((float)((uint)((uint)(_349 & 255)))) * 0.003921569f) / _363;
      _373 = ((_295 - _364) * 0.1f) + _364;
      _374 = ((_296 - _365) * 0.1f) + _365;
      _375 = ((_297 - _366) * 0.1f) + _366;
      _386 = _295;
      _387 = _296;
      _388 = _297;
      _389 = saturate(_263);  // [sem: _263_sat]
      _390 = (((((lerp(_323, _72.x, 0.1f)) / _337) - _373) * _305) + _373);
      _391 = (((((lerp(_324, _72.y, 0.1f)) / _337) - _374) * _305) + _374);
      _392 = (((((lerp(_325, _72.z, 0.1f)) / _337) - _375) * _305) + _375);
    } else {
      _386 = _34.x;
      _387 = _34.y;
      _388 = _34.z;
      _389 = 0.0f;  // [sem: _263_sat]
      _390 = _34.x;
      _391 = _34.y;
      _392 = _34.z;
    }
    _393 = WaveReadLaneFirst(_27);
    // [sem: bindlessParameters_PostProcessGhost_CD_load]
    _400 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_393 < (uint)170000), _393, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostFXRatio;
    _401 = WaveReadLaneFirst(_400);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
    _402 = _401 * _389;
    _413 = ((_402 * (_390 - _386)) + _386);
    _414 = ((_402 * (_391 - _387)) + _387);
    _415 = ((_402 * (_392 - _388)) + _388);
  } else {
    _413 = _34.x;
    _414 = _34.y;
    _415 = _34.z;
  }
  _416 = (uint)(SV_Position.y);
  _418 = _etcParams.y;
  if (_418 == 1.0f) {
    _429 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _416, 0)))).x) & 127)))) + 0.5f);
  } else {
    _429 = 0.0f;
  }
  _431 = _localToneMappingParams.w;
  _432 = (_431 > 0.0f);
  if (_432) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_413, _414, _415));
    _692 = _rndx_tonemapped_color.x;
    _693 = _rndx_tonemapped_color.y;
    _694 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _695 = _etcParams.z;
    if (_695 == 0.0f) {
      _698 = _etcParams.w;
      _700 = 1.0f - abs(_698);
      _704 = saturate(_698);  // [sem: _698_sat]
      _705 = (_700 * _692) + _704;
      _706 = (_700 * _693) + _704;
      _707 = (_700 * _694) + _704;
      _709 = _colorGradingParams.w;
      if (_709 > 0.0f) {
        _712 = saturate(_709);  // [sem: _709_sat]
        _729 = (((max(0.0f, (1.0f - _705)) - _705) * _712) + _705);
        _730 = (((max(0.0f, (1.0f - _706)) - _706) * _712) + _706);
        _731 = (((max(0.0f, (1.0f - _707)) - _707) * _712) + _707);
      } else {
        _729 = _705;
        _730 = _706;
        _731 = _707;
      }
      _732 = _userImageAdjust.x;
      _733 = _userImageAdjust.y;
      _737 = _733 + 1.0f;
      _741 = _732 + 0.5f;
      _742 = ((_729 + -0.5f) * _737) + _741;
      _743 = ((_730 + -0.5f) * _737) + _741;
      _744 = ((_731 + -0.5f) * _737) + _741;
      _746 = _colorBlind0.x;
      _747 = _colorBlind0.y;
      _748 = _colorBlind0.z;
      _750 = _colorBlind1.x;
      _751 = _colorBlind1.y;
      _752 = _colorBlind1.z;
      _754 = _colorBlind2.x;
      _755 = _colorBlind2.y;
      _756 = _colorBlind2.z;
      _769 = _userImageAdjust.w;
      _774 = 2.2f / ((min(max(_769, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _785 = exp2(log2(saturate(mad(_748, _744, mad(_747, _743, (_746 * _742))))) * _774);
      _786 = exp2(log2(saturate(mad(_752, _744, mad(_751, _743, (_750 * _742))))) * _774);
      _787 = exp2(log2(saturate(mad(_756, _744, mad(_755, _743, (_754 * _742))))) * _774);
    } else {
      _785 = _692;
      _786 = _693;
      _787 = _694;
    }
  } else {
    _785 = _413;
    _786 = _414;
    _787 = _415;
  }
  if (_418 > 1.0f) {
    _796 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _797 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_418 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _801 = saturate(1.0f - (dot(float2(_796, _797), float2(_796, _797)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _806 = (_801 * _785);
    _807 = (_801 * _786);
    _808 = (_801 * _787);
  } else {
    _806 = _785;
    _807 = _786;
    _808 = _787;
  }
  _809 = _etcParams.z;
  if (and(_432, (_809 > 0.0f))) {
    _838 = select((_806 <= 0.0031308f), (_806 * 12.92f), (((pow(_806, 0.41666666f)) * 1.055f) + -0.055f));
    _839 = select((_807 <= 0.0031308f), (_807 * 12.92f), (((pow(_807, 0.41666666f)) * 1.055f) + -0.055f));
    _840 = select((_808 <= 0.0031308f), (_808 * 12.92f), (((pow(_808, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _838 = _806;
    _839 = _807;
    _840 = _808;
  }
  if (!(!(_418 >= 1.0f))) {
    _844 = _viewDir.w;
    _845 = (float)((uint)((uint)(_416)));
    if (!(_845 < _844)) {
      _849 = _screenSizeAndInvSize.y;
      if (!(_845 >= (_849 - _844))) {
        _854 = _838;
        _855 = _839;
        _856 = _840;
      } else {
        _854 = 0.0f;
        _855 = 0.0f;
        _856 = 0.0f;
      }
    } else {
      _854 = 0.0f;
      _855 = 0.0f;
      _856 = 0.0f;
    }
  } else {
    _854 = _838;
    _855 = _839;
    _856 = _840;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_854, _855, _856), _sunDirection.y, _moonDirection.y);
    _854 = _rndx_final_color.x;
    _855 = _rndx_final_color.y;
    _856 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _854;
  SV_Target.y = _855;
  SV_Target.z = _856;
  SV_Target.w = _429;
  return SV_Target;
}
