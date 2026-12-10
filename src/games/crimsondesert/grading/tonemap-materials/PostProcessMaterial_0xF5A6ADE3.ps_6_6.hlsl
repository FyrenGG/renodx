struct PostProcessFocusStruct {
  float _focusRatio;
  float _focusSceneDepthFade;
  float _focusBackgroundSaturation;
  float _focus3DBlend;
  float _focusCharacterMaterialMask;
  float _focusColorBrightness;
  uint _focusColor;
  float _focusColorRemap;
  float _maskRatio;
  float _maskNoiseIntensity;
  float _maskBlurThickness;
  float _maskBlurPower;
  uint _maskNoiseTexture;
  float _playerFocusRadius;
  float _playerFocusCenterRadius;
  float _playerFocusPower;
  float3 _playerFocusPositionOffset;
  float _targetFocusRadius;
  float _targetFocusCenterRadius;
  float _targetFocusPower;
  float3 _targetFocusPositionOffset;
  float _connectPlayerTargetDistance;
  float _connectPlayerTargetPower;
  float _worldFocusRadius;
  float _worldFocusCenterRadius;
  float _worldFocusPower;
  float3 _worldFocusPosition;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b30, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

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

cbuffer __3__1__0__0__PostProcessSizeConstant : register(b1, space1) {
  float4 _srcTargetSizeAndInv : packoffset(c000.x);
  float4 _destTargetSizAndInv : packoffset(c001.x);
};

cbuffer __3__1__0__0__PostProcessMaterialIndex : register(b2, space1) {
  int _materialIndex : packoffset(c000.x);
  int _passIndex : packoffset(c000.y);
};

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b45, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};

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

struct BindlessParameters_PostProcessFocus {
  PostProcessFocusStruct BindlessParameters_PostProcessFocus;
};

typedef BindlessParameters_PostProcessFocus BindlessParameters_PostProcessFocus_t;
ConstantBuffer<BindlessParameters_PostProcessFocus_t> BindlessParameters_PostProcessFocus[] : register(b0, space100);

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
  int _28;
  float _30;
  float _31;
  float _39;
  float _40;
  int _43;
  int _50;
  int _51;
  int _61;
  float _68;
  float _69;
  int _75;
  float _82;
  float _83;
  float _87;
  float _193;
  float _194;
  float _195;
  float _209;
  float _414;
  float _415;
  float _416;
  float _509;
  float _510;
  float _511;
  float _565;
  float _566;
  float _567;
  float _586;
  float _587;
  float _588;
  float _618;
  float _619;
  float _620;
  float _634;
  float _635;
  float _636;
  uint2 _91;
  int _108;
  float _110;
  float _111;
  float4 _117;
  int _120;
  int _124;
  int _126;
  float4 _135;
  float _138;
  float _139;
  float _146;
  float4 _166;
  float _169;
  float _170;
  float _177;
  uint _196;
  float _198;
  float _211;
  bool _212;
  float _215;
  float _217;
  float _218;
  float _241;
  float _242;
  float _243;
  float _245;
  float _246;
  float _247;
  float _249;
  float _250;
  float _251;
  float _267;
  float _268;
  float _269;
  float _270;
  float _271;
  float _278;
  float _279;
  float _280;
  float _299;
  float _300;
  float _301;
  float _302;
  float _303;
  float _304;
  float _305;
  float _306;
  float _307;
  float _353;
  float _354;
  float _355;
  float _356;
  float _357;
  float _358;
  float _359;
  float _361;
  int _363;
  float _367;
  float _376;
  float _377;
  float _378;
  float _379;
  float _385;
  float _388;
  float _395;
  float _396;
  float _397;
  float _426;
  float _451;
  float _452;
  float _453;
  float _472;
  float _473;
  float _474;
  float _475;
  float _478;
  float _480;
  float _484;
  float _485;
  float _486;
  float _487;
  float _489;
  float _492;
  float _512;
  float _513;
  float _517;
  float _521;
  float _522;
  float _523;
  float _524;
  float _526;
  float _527;
  float _528;
  float _530;
  float _531;
  float _532;
  float _534;
  float _535;
  float _536;
  float _549;
  float _554;
  float _576;
  float _577;
  float _581;
  float _589;
  float _624;
  float _625;
  float _629;
  _27 = _materialIndex;
  _28 = _passIndex;
  _30 = _destTargetSizAndInv.x;
  _31 = _destTargetSizAndInv.y;
  _39 = _time.x;
  _40 = _39 * 0.05f;
  _43 = WaveReadLaneFirst(_27);
  // [sem: bindlessParameters_PostProcessFocus_load]
  _50 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_43 < (uint)170000), _43, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._maskNoiseTexture;
  _51 = WaveReadLaneFirst(_50);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
  _61 = WaveReadLaneFirst(_27);
  // [sem: bindlessParameters_PostProcessFocus_load]
  _68 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_61 < (uint)170000), _61, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._maskNoiseIntensity;
  _69 = WaveReadLaneFirst(_68);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
  _75 = WaveReadLaneFirst(_27);
  // [sem: bindlessParameters_PostProcessFocus_load]
  _82 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_75 < (uint)170000), _75, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._maskBlurThickness;
  _83 = WaveReadLaneFirst(_82);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
  _87 = ((((_69 * ((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_51 < (uint)65000), _51, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_40 + (TEXCOORD.x * 16.0f)), (_40 + (TEXCOORD.y * 16.0f)))))).z) + -0.5f)) + 1.0f) * 50.0f) * ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x)) * _83;
  if (_28 == 0) {
    __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_91.x, _91.y);
    _108 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_91.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_91.y))))))) + 0.5f) * TEXCOORD.y)), 0)))).x) & 255;
    _110 = _customRenderPassSizeInvSize.x;
    _111 = _customRenderPassSizeInvSize.y;
    _117 = __3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_110 * TEXCOORD.x)), ((int)(_111 * TEXCOORD.y)), 0));  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load]
    _120 = _renderPassTargetFocus;
    if ((_108 == _120) || (or((_108 == (_renderPassSelfPlayer)), (_108 == (_renderPassTest))))) {
      _193 = 1.0f;
      _194 = _117.x;
      _195 = _117.x;  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load_derived]
    } else {
      _193 = 0.0f;
      _194 = 0.0f;
      _195 = 0.0f;  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load_derived]
    }
  } else {
    if (_28 == 1) {
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _135 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
      _138 = _87 * (1.0f / max(0.001f, _30));
      _139 = _138 * 1.3846154f;
      _146 = _138 * 3.2307692f;
      _193 = (((((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _139), TEXCOORD.y)))).x) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_139 + TEXCOORD.x), TEXCOORD.y)))).x)) * 0.31621623f) + (_135.x * 0.22702703f)) + (((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _146), TEXCOORD.y)))).x) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_146 + TEXCOORD.x), TEXCOORD.y)))).x)) * 0.07027027f));
      _194 = (_135.y * 25.0f);
      _195 = 0.0f;  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load_derived]
    } else {
      if (_28 == 2) {
        // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
        _166 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
        _169 = _87 * (1.0f / max(0.001f, _31));
        _170 = _169 * 1.3846154f;
        _177 = _169 * 3.2307692f;
        _193 = (((((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _170))))).x) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_170 + TEXCOORD.y))))).x)) * 0.31621623f) + (_166.x * 0.22702703f)) + (((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (TEXCOORD.y - _177))))).x) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (_177 + TEXCOORD.y))))).x)) * 0.07027027f));
        _194 = (_166.y * 25.0f);
        _195 = 0.0f;  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load_derived]
      } else {
        _193 = 0.0f;
        _194 = 0.0f;
        _195 = 0.0f;  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load_derived]
      }
    }
  }
  _196 = (uint)(SV_Position.y);
  _198 = _etcParams.y;
  if (_198 == 1.0f) {
    _209 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _196, 0)))).x) & 127)))) + 0.5f);
  } else {
    _209 = 1.0f;
  }
  _211 = _localToneMappingParams.w;
  _212 = (_211 > 0.0f);
  if (_212) {
    _215 = _exposure0.x;
    _217 = _userImageAdjust.z;
    _218 = _217 * _215;
    _241 = _slopeParams.x;
    _242 = _slopeParams.y;
    _243 = _slopeParams.z;
    _245 = _offsetParams.x;
    _246 = _offsetParams.y;
    _247 = _offsetParams.z;
    _249 = _powerParams.x;
    _250 = _powerParams.y;
    _251 = _powerParams.z;
    _267 = exp2(log2(max(0.0f, (((_218 * max(0.0f, (((_193 * 1.70505f) - (_194 * 0.62179f)) - (_195 * 0.08326f)))) * _241) + _245))) * _249);
    _268 = exp2(log2(max(0.0f, (((max(0.0f, (((_194 * 1.1408f) - (_193 * 0.13026f)) - (_195 * 0.01055f))) * _218) * _242) + _246))) * _250);
    _269 = exp2(log2(max(0.0f, (((max(0.0f, (((_193 * -0.024f) - (_194 * 0.12897f)) + (_195 * 1.15297f))) * _218) * _243) + _247))) * _251);
    _270 = _powerParams.w;
    _271 = dot(float3(_267, _268, _269), float3(0.212671f, 0.71516f, 0.072169f));
    _278 = ((_267 - _271) * _270) + _271;
    _279 = ((_268 - _271) * _270) + _271;
    _280 = ((_269 - _271) * _270) + _271;
    _299 = min(max(log2(mad(_280, 0.079223745f, mad(_279, 0.0784336f, (_278 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _300 = min(max(log2(mad(_280, 0.07916613f, mad(_279, 0.87846863f, (_278 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _301 = min(max(log2(mad(_280, 0.879143f, mad(_279, 0.0784336f, (_278 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _302 = _299 * 0.060606062f;
    _303 = _300 * 0.060606062f;
    _304 = _301 * 0.060606062f;
    _305 = _302 * _302;
    _306 = _303 * _303;
    _307 = _304 * _304;
    _353 = min(0.0f, (-0.0f - (((_299 * 0.0072181816f) + ((_305 * 0.4298f) + (((_305 * _305) * ((31.96f - (_299 * 2.4327273f)) + (_305 * 15.5f))) - ((_299 * 0.41624245f) * _305)))) + -0.00232f)));
    _354 = min(0.0f, (-0.0f - (((_300 * 0.0072181816f) + ((_306 * 0.4298f) + (((_306 * _306) * ((31.96f - (_300 * 2.4327273f)) + (_306 * 15.5f))) - ((_300 * 0.41624245f) * _306)))) + -0.00232f)));
    _355 = min(0.0f, (-0.0f - (((_301 * 0.0072181816f) + ((_307 * 0.4298f) + (((_307 * _307) * ((31.96f - (_301 * 2.4327273f)) + (_307 * 15.5f))) - ((_301 * 0.41624245f) * _307)))) + -0.00232f)));
    _356 = -0.0f - _353;
    _357 = -0.0f - _354;
    _358 = -0.0f - _355;
    _359 = dot(float3(_356, _357, _358), float3(0.2126f, 0.7152f, 0.0722f));
    _361 = _exposure2.x;
    _363 = _nightToneParm;
    if (_363 == 1) {
      _367 = _time.w;
      _376 = exp2(exp2(log2(abs((_367 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _377 = -0.79999995f / _376;
      _378 = -1.2f / _376;
      _379 = 0.20000005f / _376;
      _385 = saturate((_361 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _388 = saturate((_361 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _395 = (_377 + 1.4f) + (_388 * (-0.39999998f - _377));
      _396 = (_378 + 1.6f) + (_388 * (-0.6f - _378));
      _397 = (_379 + 0.9f) + (_388 * (0.5f - _379));
      _414 = (lerp(_396, 1.2f, _385));  // [sem: blended]
      _415 = (lerp(_395, 1.0f, _385));  // [sem: blended]
      _416 = (lerp(_397, 1.4f, _385));  // [sem: blended]
    } else {
      _414 = ((saturate((_361 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _415 = 1.0f;  // [sem: blended]
      _416 = 1.4f;  // [sem: blended]
    }
    _426 = 1.0f - _414;
    _451 = ((exp2(log2(((saturate((_353 * _353) * _356) * _426) + _414) * _356) * _415) - _359) * _416) + _359;
    _452 = ((exp2(log2(((saturate((_354 * _354) * _357) * _426) + _414) * _357) * _415) - _359) * _416) + _359;
    _453 = ((exp2(log2(((saturate((_355 * _355) * _358) * _426) + _414) * _358) * _415) - _359) * _416) + _359;
    _472 = saturate(exp2(log2(mad(_453, -0.09902974f, mad(_452, -0.09802088f, (_451 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _473 = saturate(exp2(log2(mad(_453, -0.098961174f, mad(_452, 1.1519032f, (_451 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _474 = saturate(exp2(log2(mad(_453, 1.1510737f, mad(_452, -0.09804345f, (_451 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _475 = _etcParams.z;
    if (_475 == 0.0f) {
      _478 = _etcParams.w;
      _480 = 1.0f - abs(_478);
      _484 = saturate(_478);  // [sem: _478_sat]
      _485 = (_480 * _472) + _484;
      _486 = (_480 * _473) + _484;
      _487 = (_480 * _474) + _484;
      _489 = _colorGradingParams.w;
      if (_489 > 0.0f) {
        _492 = saturate(_489);  // [sem: _489_sat]
        _509 = (((max(0.0f, (1.0f - _485)) - _485) * _492) + _485);
        _510 = (((max(0.0f, (1.0f - _486)) - _486) * _492) + _486);
        _511 = (((max(0.0f, (1.0f - _487)) - _487) * _492) + _487);
      } else {
        _509 = _485;
        _510 = _486;
        _511 = _487;
      }
      _512 = _userImageAdjust.x;
      _513 = _userImageAdjust.y;
      _517 = _513 + 1.0f;
      _521 = _512 + 0.5f;
      _522 = ((_509 + -0.5f) * _517) + _521;
      _523 = ((_510 + -0.5f) * _517) + _521;
      _524 = ((_511 + -0.5f) * _517) + _521;
      _526 = _colorBlind0.x;
      _527 = _colorBlind0.y;
      _528 = _colorBlind0.z;
      _530 = _colorBlind1.x;
      _531 = _colorBlind1.y;
      _532 = _colorBlind1.z;
      _534 = _colorBlind2.x;
      _535 = _colorBlind2.y;
      _536 = _colorBlind2.z;
      _549 = _userImageAdjust.w;
      _554 = 2.2f / ((min(max(_549, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _565 = exp2(log2(saturate(mad(_528, _524, mad(_527, _523, (_526 * _522))))) * _554);
      _566 = exp2(log2(saturate(mad(_532, _524, mad(_531, _523, (_530 * _522))))) * _554);
      _567 = exp2(log2(saturate(mad(_536, _524, mad(_535, _523, (_534 * _522))))) * _554);
    } else {
      _565 = _472;
      _566 = _473;
      _567 = _474;
    }
  } else {
    _565 = _193;
    _566 = _194;
    _567 = _195;
  }
  if (_198 > 1.0f) {
    _576 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _577 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _581 = saturate(1.0f - (dot(float2(_576, _577), float2(_576, _577)) * saturate(_198 + -1.0f)));  // [sem: expr_sat]
    _586 = (_581 * _565);
    _587 = (_581 * _566);
    _588 = (_581 * _567);
  } else {
    _586 = _565;
    _587 = _566;
    _588 = _567;
  }
  _589 = _etcParams.z;
  if (and(_212, (_589 > 0.0f))) {
    _618 = select((_586 <= 0.0031308f), (_586 * 12.92f), (((pow(_586, 0.41666666f)) * 1.055f) + -0.055f));
    _619 = select((_587 <= 0.0031308f), (_587 * 12.92f), (((pow(_587, 0.41666666f)) * 1.055f) + -0.055f));
    _620 = select((_588 <= 0.0031308f), (_588 * 12.92f), (((pow(_588, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _618 = _586;
    _619 = _587;
    _620 = _588;
  }
  if (!(!(_198 >= 1.0f))) {
    _624 = _viewDir.w;
    _625 = (float)((uint)((uint)(_196)));
    if (!(_625 < _624)) {
      _629 = _screenSizeAndInvSize.y;
      if (!(_625 >= (_629 - _624))) {
        _634 = _618;
        _635 = _619;
        _636 = _620;
      } else {
        _634 = 0.0f;
        _635 = 0.0f;
        _636 = 0.0f;
      }
    } else {
      _634 = 0.0f;
      _635 = 0.0f;
      _636 = 0.0f;
    }
  } else {
    _634 = _618;
    _635 = _619;
    _636 = _620;
  }
  SV_Target.x = _634;
  SV_Target.y = _635;
  SV_Target.z = _636;
  SV_Target.w = _209;
  return SV_Target;
}
