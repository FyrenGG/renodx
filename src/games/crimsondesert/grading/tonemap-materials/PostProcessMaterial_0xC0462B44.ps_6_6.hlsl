struct PostProcessAfterImageStruct {
  float _afterImageRatio;
  float _afterImageVerticalBlur;
  uint _afterImageColor;
  uint _afterImageNoiseTex;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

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

struct BindlessParameters_PostProcessAfterImage {
  PostProcessAfterImageStruct BindlessParameters_PostProcessAfterImage;
};

typedef BindlessParameters_PostProcessAfterImage BindlessParameters_PostProcessAfterImage_t;
ConstantBuffer<BindlessParameters_PostProcessAfterImage_t> BindlessParameters_PostProcessAfterImage[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointWrap : register(s8, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _26;
  int _27;
  int _28;
  float _35;
  float _36;
  bool _37;
  int _38;
  float _45;
  float _46;
  float _47;
  float _49;
  float _50;
  float _51;
  float _53;
  float _54;
  float _55;
  float _56;
  float _57;
  float _58;
  float _73;
  float _74;
  float _75;
  float _179;
  float _180;
  float _297;
  float _298;
  float _299;
  float _300;
  float _301;
  float _302;
  float _357;
  float _358;
  float _359;
  float _360;
  float _374;
  float _579;
  float _580;
  float _581;
  float _674;
  float _675;
  float _676;
  float _730;
  float _731;
  float _732;
  float _751;
  float _752;
  float _753;
  float _783;
  float _784;
  float _785;
  float _799;
  float _800;
  float _801;
  float4 _80;
  float _90;
  float _91;
  float _92;
  float _117;
  float _118;
  float _119;
  uint2 _121;
  int _138;
  float _140;
  float _141;
  float _153;
  float _161;
  int _163;
  int _167;
  bool _171;
  int _183;
  int _190;
  int _191;
  float _202;
  float _205;
  float _206;
  float4 _211;
  float _222;
  float _223;
  float _224;
  float4 _251;
  float _262;
  float _263;
  float _264;
  float4 _305;
  float _316;
  float _317;
  float _318;
  float _346;
  float _347;
  float _348;
  uint _361;
  float _363;
  float _376;
  bool _377;
  float _380;
  float _382;
  float _383;
  float _406;
  float _407;
  float _408;
  float _410;
  float _411;
  float _412;
  float _414;
  float _415;
  float _416;
  float _432;
  float _433;
  float _434;
  float _435;
  float _436;
  float _443;
  float _444;
  float _445;
  float _464;
  float _465;
  float _466;
  float _467;
  float _468;
  float _469;
  float _470;
  float _471;
  float _472;
  float _518;
  float _519;
  float _520;
  float _521;
  float _522;
  float _523;
  float _524;
  float _526;
  int _528;
  float _532;
  float _541;
  float _542;
  float _543;
  float _544;
  float _550;
  float _553;
  float _560;
  float _561;
  float _562;
  float _591;
  float _616;
  float _617;
  float _618;
  float _637;
  float _638;
  float _639;
  float _640;
  float _643;
  float _645;
  float _649;
  float _650;
  float _651;
  float _652;
  float _654;
  float _657;
  float _677;
  float _678;
  float _682;
  float _686;
  float _687;
  float _688;
  float _689;
  float _691;
  float _692;
  float _693;
  float _695;
  float _696;
  float _697;
  float _699;
  float _700;
  float _701;
  float _714;
  float _719;
  float _741;
  float _742;
  float _746;
  float _754;
  float _789;
  float _790;
  float _794;
  float _811;
  float _812;
  float _813;
  _26 = _materialIndex;
  _27 = _passIndex;
  _28 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessAfterImage_load]
  _35 = BindlessParameters_PostProcessAfterImage[((int)((uint)((uint)(select(((uint)_28 < (uint)170000), _28, 0))) + (uint)(0)))].BindlessParameters_PostProcessAfterImage._afterImageVerticalBlur;
  _36 = WaveReadLaneFirst(_35);  // [sem: bindlessParameters_PostProcessAfterImage_load_derived]
  _37 = (_36 > 0.5f);
  _38 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessAfterImage_load]
  _45 = BindlessParameters_PostProcessAfterImage[((int)((uint)((uint)(select(((uint)_38 < (uint)170000), _38, 0))) + (uint)(0)))].BindlessParameters_PostProcessAfterImage._afterImageRatio;
  _46 = WaveReadLaneFirst(_45);  // [sem: bindlessParameters_PostProcessAfterImage_load_derived]
  _47 = saturate(_46);  // [sem: bindlessParameters_PostProcessAfterImage_load_derived_sat]
  _49 = _viewPos.x;
  _50 = _viewPos.y;
  _51 = _viewPos.z;
  _53 = _mainPosition.x;
  _54 = _mainPosition.y;
  _55 = _mainPosition.z;
  _56 = _53 - _49;
  _57 = _54 - _50;
  _58 = _55 - _51;
  _73 = (_47 * 0.00052083336f) * (((1.0f - saturate((sqrt(((_56 * _56) + (_57 * _57)) + (_58 * _58)) + -0.5f) * 0.08f)) * select(_37, 89.0f, 59.0f)) + 1.0f);
  _74 = select(_37, 0.0f, _73);
  _75 = select(_37, _73, 0.0f);
  if (_27 == 0) {
    _80 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _90 = (pow(_80.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _91 = (pow(_80.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _92 = (pow(_80.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _117 = exp2(log2(max(0.0f, (_90 + -0.8359375f)) / (18.851562f - (_90 * 18.6875f))) * 6.277395f) * 10000.0f;
    _118 = exp2(log2(max(0.0f, (_91 + -0.8359375f)) / (18.851562f - (_91 * 18.6875f))) * 6.277395f) * 10000.0f;
    _119 = exp2(log2(max(0.0f, (_92 + -0.8359375f)) / (18.851562f - (_92 * 18.6875f))) * 6.277395f) * 10000.0f;
    __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_121.x, _121.y);
    _138 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_121.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_121.y))))))) + 0.5f) * TEXCOORD.y)), 0)))).x) & 255;
    _140 = _customRenderPassSizeInvSize.x;
    _141 = _customRenderPassSizeInvSize.y;
    _153 = _nearFarProj.x;
    // [sem: expr_sat]
    _161 = saturate(ceil(((_153 / max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x))) + 0.05f) - (_153 / max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_140 * TEXCOORD.x)), ((int)(_141 * TEXCOORD.y)), 0)))).x)))));
    _163 = _renderPassSelfPlayer;
    if (!(_138 == _163)) {
      _167 = _renderPassTest;
      _357 = _117;
      _358 = _118;
      _359 = _119;
      _360 = select((_138 == _167), _161, 0.0f);
    } else {
      _357 = _117;
      _358 = _118;
      _359 = _119;
      _360 = _161;
    }
  } else {
    _171 = (_27 == 1);
    if (_171) {
      if (_37) {
        _179 = ((TEXCOORD.x * 3.1391647e-07f) + TEXCOORD.y);
        _180 = ((TEXCOORD.y * 3.1391647e-07f) - TEXCOORD.x);
      } else {
        _179 = TEXCOORD.x;
        _180 = TEXCOORD.y;
      }
      _183 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessAfterImage_load]
      _190 = BindlessParameters_PostProcessAfterImage[((int)((uint)((uint)(select(((uint)_183 < (uint)170000), _183, 0))) + (uint)(0)))].BindlessParameters_PostProcessAfterImage._afterImageNoiseTex;
      _191 = WaveReadLaneFirst(_190);  // [sem: bindlessParameters_PostProcessAfterImage_load_derived]
      _202 = (((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_191 < (uint)65000), _191, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticPointWrap, float2((_179 * 0.5f), (_180 * 4.0f))))).x) * 0.04f) + -0.02f) * _47;
      _205 = select(_37, 0.0f, _202) + TEXCOORD.x;
      _206 = select(_37, _202, 0.0f) + TEXCOORD.y;
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _211 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_205 + _74), (_206 + _75)));
      _222 = (pow(_211.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _223 = (pow(_211.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _224 = (pow(_211.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _251 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_205 - _74), (_206 - _75)));
      _262 = (pow(_251.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _263 = (pow(_251.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _264 = (pow(_251.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _297 = max(_211.w, _251.w);
      _298 = _205;
      _299 = _206;
      _300 = ((exp2(log2(max(0.0f, (_262 + -0.8359375f)) / (18.851562f - (_262 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_222 + -0.8359375f)) / (18.851562f - (_222 * 18.6875f))) * 6.277395f)) * 10000.0f);
      _301 = ((exp2(log2(max(0.0f, (_263 + -0.8359375f)) / (18.851562f - (_263 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_223 + -0.8359375f)) / (18.851562f - (_223 * 18.6875f))) * 6.277395f)) * 10000.0f);
      _302 = ((exp2(log2(max(0.0f, (_264 + -0.8359375f)) / (18.851562f - (_264 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_224 + -0.8359375f)) / (18.851562f - (_224 * 18.6875f))) * 6.277395f)) * 10000.0f);
    } else {
      _297 = 0.0f;
      _298 = TEXCOORD.x;
      _299 = TEXCOORD.y;
      _300 = 0.0f;
      _301 = 0.0f;
      _302 = 0.0f;
    }
    _305 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_298, _299));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _316 = (pow(_305.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _317 = (pow(_305.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _318 = (pow(_305.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _346 = (exp2(log2(max(0.0f, (_316 + -0.8359375f)) / (18.851562f - (_316 * 18.6875f))) * 6.277395f) * 10000.0f) + _300;
    _347 = (exp2(log2(max(0.0f, (_317 + -0.8359375f)) / (18.851562f - (_317 * 18.6875f))) * 6.277395f) * 10000.0f) + _301;
    _348 = (exp2(log2(max(0.0f, (_318 + -0.8359375f)) / (18.851562f - (_318 * 18.6875f))) * 6.277395f) * 10000.0f) + _302;
    _357 = select(_171, (_346 * 0.33333334f), _346);
    _358 = select(_171, (_347 * 0.33333334f), _347);
    _359 = select(_171, (_348 * 0.33333334f), _348);
    _360 = max(_305.w, _297);
  }
  _361 = (uint)(SV_Position.y);
  _363 = _etcParams.y;
  if (_363 == 1.0f) {
    _374 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _361, 0)))).x) & 127)))) + 0.5f);
  } else {
    _374 = _360;
  }
  _376 = _localToneMappingParams.w;
  _377 = (_376 > 0.0f);
  if (_377) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_357, _358, _359));
    _637 = _rndx_tonemapped_color.x;
    _638 = _rndx_tonemapped_color.y;
    _639 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _640 = _etcParams.z;
    if (_640 == 0.0f) {
      _643 = _etcParams.w;
      _645 = 1.0f - abs(_643);
      _649 = saturate(_643);  // [sem: _643_sat]
      _650 = (_645 * _637) + _649;
      _651 = (_645 * _638) + _649;
      _652 = (_645 * _639) + _649;
      _654 = _colorGradingParams.w;
      if (_654 > 0.0f) {
        _657 = saturate(_654);  // [sem: _654_sat]
        _674 = (((max(0.0f, (1.0f - _650)) - _650) * _657) + _650);
        _675 = (((max(0.0f, (1.0f - _651)) - _651) * _657) + _651);
        _676 = (((max(0.0f, (1.0f - _652)) - _652) * _657) + _652);
      } else {
        _674 = _650;
        _675 = _651;
        _676 = _652;
      }
      _677 = _userImageAdjust.x;
      _678 = _userImageAdjust.y;
      _682 = _678 + 1.0f;
      _686 = _677 + 0.5f;
      _687 = ((_674 + -0.5f) * _682) + _686;
      _688 = ((_675 + -0.5f) * _682) + _686;
      _689 = ((_676 + -0.5f) * _682) + _686;
      _691 = _colorBlind0.x;
      _692 = _colorBlind0.y;
      _693 = _colorBlind0.z;
      _695 = _colorBlind1.x;
      _696 = _colorBlind1.y;
      _697 = _colorBlind1.z;
      _699 = _colorBlind2.x;
      _700 = _colorBlind2.y;
      _701 = _colorBlind2.z;
      _714 = _userImageAdjust.w;
      _719 = 2.2f / ((min(max(_714, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _730 = exp2(log2(saturate(mad(_693, _689, mad(_692, _688, (_691 * _687))))) * _719);
      _731 = exp2(log2(saturate(mad(_697, _689, mad(_696, _688, (_695 * _687))))) * _719);
      _732 = exp2(log2(saturate(mad(_701, _689, mad(_700, _688, (_699 * _687))))) * _719);
    } else {
      _730 = _637;
      _731 = _638;
      _732 = _639;
    }
  } else {
    _730 = _357;
    _731 = _358;
    _732 = _359;
  }
  if (_363 > 1.0f) {
    _741 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _742 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _746 = saturate(1.0f - (dot(float2(_741, _742), float2(_741, _742)) * saturate(_363 + -1.0f)));  // [sem: expr_sat]
    _751 = (_746 * _730);
    _752 = (_746 * _731);
    _753 = (_746 * _732);
  } else {
    _751 = _730;
    _752 = _731;
    _753 = _732;
  }
  _754 = _etcParams.z;
  if (and(_377, (_754 > 0.0f))) {
    _783 = select((_751 <= 0.0031308f), (_751 * 12.92f), (((pow(_751, 0.41666666f)) * 1.055f) + -0.055f));
    _784 = select((_752 <= 0.0031308f), (_752 * 12.92f), (((pow(_752, 0.41666666f)) * 1.055f) + -0.055f));
    _785 = select((_753 <= 0.0031308f), (_753 * 12.92f), (((pow(_753, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _783 = _751;
    _784 = _752;
    _785 = _753;
  }
  if (!(!(_363 >= 1.0f))) {
    _789 = _viewDir.w;
    _790 = (float)((uint)((uint)(_361)));
    if (!(_790 < _789)) {
      _794 = _screenSizeAndInvSize.y;
      if (!(_790 >= (_794 - _789))) {
        _799 = _783;
        _800 = _784;
        _801 = _785;
      } else {
        _799 = 0.0f;
        _800 = 0.0f;
        _801 = 0.0f;
      }
    } else {
      _799 = 0.0f;
      _800 = 0.0f;
      _801 = 0.0f;
    }
  } else {
    _799 = _783;
    _800 = _784;
    _801 = _785;
  }
  _811 = exp2(log2(_799 * 0.0001f) * 0.15930176f);
  _812 = exp2(log2(_800 * 0.0001f) * 0.15930176f);
  _813 = exp2(log2(_801 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_811 * 18.6875f) + 1.0f)) * ((_811 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_812 * 18.6875f) + 1.0f)) * ((_812 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_813 * 18.6875f) + 1.0f)) * ((_813 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _374;
  return SV_Target;
}
