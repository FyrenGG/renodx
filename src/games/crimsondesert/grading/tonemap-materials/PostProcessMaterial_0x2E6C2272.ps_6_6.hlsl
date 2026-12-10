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
  float _44;
  float _45;
  float _46;
  float _71;
  float _72;
  float _73;
  int _74;
  float _81;
  float _82;
  float _178;
  float _179;
  float _422;
  float _423;
  float _424;
  float _425;
  float _426;
  float _427;
  float _428;
  float _449;
  float _450;
  float _451;
  float _465;
  float _670;
  float _671;
  float _672;
  float _765;
  float _766;
  float _767;
  float _821;
  float _822;
  float _823;
  float _842;
  float _843;
  float _844;
  float _874;
  float _875;
  float _876;
  float _890;
  float _891;
  float _892;
  float _86;
  float _90;
  int _93;
  int _100;
  int _101;
  float4 _108;
  int _112;
  float _119;
  float _120;
  int _121;
  float _128;
  float _129;
  float _131;
  float _134;
  float _135;
  uint2 _137;
  uint _152;
  float _162;
  float _163;
  float _165;
  float _166;
  float _167;
  float _181;
  float _182;
  float _183;
  float _184;
  float _186;
  float _187;
  float _188;
  float _189;
  int _191;
  float _195;
  float _196;
  uint _201;
  uint _202;
  uint4 _204;
  float4 _207;
  float _225;
  float _226;
  float _227;
  float _229;
  float _230;
  float _231;
  float _232;
  float _235;
  float _236;
  float _239;
  float _240;
  float _244;
  float _246;
  float _247;
  float _248;
  float _249;
  float _251;
  float _254;
  float _255;
  float _256;
  float _257;
  float _266;
  float _270;
  float _274;
  float _276;
  float _281;
  float _282;
  float _283;
  float _298;
  float _299;
  float _302;
  int _303;
  float _310;
  float _311;
  float _312;
  int _313;
  float _320;
  float _321;
  float _331;
  float _332;
  float _333;
  float _335;
  float _341;
  int _342;
  int _349;
  int _350;
  float _359;
  float _360;
  float _361;
  float _372;
  float _373;
  int _377;
  int _384;
  int _385;
  float _398;
  float _399;
  float _400;
  float _401;
  float _402;
  float _409;
  float _410;
  float _411;
  int _429;
  float _436;
  float _437;
  float _438;
  uint _452;
  float _454;
  float _467;
  bool _468;
  float _471;
  float _473;
  float _474;
  float _497;
  float _498;
  float _499;
  float _501;
  float _502;
  float _503;
  float _505;
  float _506;
  float _507;
  float _523;
  float _524;
  float _525;
  float _526;
  float _527;
  float _534;
  float _535;
  float _536;
  float _555;
  float _556;
  float _557;
  float _558;
  float _559;
  float _560;
  float _561;
  float _562;
  float _563;
  float _609;
  float _610;
  float _611;
  float _612;
  float _613;
  float _614;
  float _615;
  float _617;
  int _619;
  float _623;
  float _632;
  float _633;
  float _634;
  float _635;
  float _641;
  float _644;
  float _651;
  float _652;
  float _653;
  float _682;
  float _707;
  float _708;
  float _709;
  float _728;
  float _729;
  float _730;
  float _731;
  float _734;
  float _736;
  float _740;
  float _741;
  float _742;
  float _743;
  float _745;
  float _748;
  float _768;
  float _769;
  float _773;
  float _777;
  float _778;
  float _779;
  float _780;
  float _782;
  float _783;
  float _784;
  float _786;
  float _787;
  float _788;
  float _790;
  float _791;
  float _792;
  float _805;
  float _810;
  float _832;
  float _833;
  float _837;
  float _845;
  float _880;
  float _881;
  float _885;
  float _902;
  float _903;
  float _904;
  _27 = _materialIndex;
  _29 = _srcTargetSizeAndInv.x;
  _30 = _srcTargetSizeAndInv.y;
  _34 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _44 = (pow(_34.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _45 = (pow(_34.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _46 = (pow(_34.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _71 = exp2(log2(max(0.0f, (_44 + -0.8359375f)) / (18.851562f - (_44 * 18.6875f))) * 6.277395f) * 10000.0f;
  _72 = exp2(log2(max(0.0f, (_45 + -0.8359375f)) / (18.851562f - (_45 * 18.6875f))) * 6.277395f) * 10000.0f;
  _73 = exp2(log2(max(0.0f, (_46 + -0.8359375f)) / (18.851562f - (_46 * 18.6875f))) * 6.277395f) * 10000.0f;
  _74 = WaveReadLaneFirst(_27);
  // [sem: bindlessParameters_PostProcessGhost_CD_load]
  _81 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_74 < (uint)170000), _74, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostFXRatio;
  _82 = WaveReadLaneFirst(_81);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
  if (!(!(_82 >= 0.001f))) {
    _86 = 4.0f / (_29 / _30);
    _90 = _time.x;
    _93 = WaveReadLaneFirst(_27);
    // [sem: bindlessParameters_PostProcessGhost_CD_load]
    _100 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_93 < (uint)170000), _93, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostNoiseTex;
    _101 = WaveReadLaneFirst(_100);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
    _108 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_101 < (uint)65000), _101, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((TEXCOORD.x * 3.0f) * _86), ((_90 * 0.3f) + (_86 * TEXCOORD.y))));
    _112 = WaveReadLaneFirst(_27);
    // [sem: bindlessParameters_PostProcessGhost_CD_load]
    _119 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_112 < (uint)170000), _112, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostFXRatio;
    _120 = WaveReadLaneFirst(_119);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
    _121 = WaveReadLaneFirst(_27);
    // [sem: bindlessParameters_PostProcessGhost_CD_load]
    _128 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_121 < (uint)170000), _121, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostNoiseIntensity;
    _129 = WaveReadLaneFirst(_128);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
    _131 = _129 * (_120 * _108.y);
    _134 = (_131 * 0.01f) + TEXCOORD.x;
    _135 = (_131 * 0.05f) + TEXCOORD.y;
    __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_137.x, _137.y);
    // [sem: _3__36__0__0__g_CustomRenderPassValue_load]
    _152 = __3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_137.x))))))) + 0.5f) * _134)), ((int)((((float)((int)((int)((float)((int)((int)(_137.y))))))) + 0.5f) * _135)), 0));
    _162 = (((float)((uint)((uint)((uint)((uint)(_152.x)) >> 20)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _163 = (((float)((uint)((uint)(((uint)((uint)(_152.x)) >> 8) & 4095)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _165 = 1.0f - abs(_162);
    _166 = abs(_163);
    _167 = _165 - _166;
    if (!(_167 >= 0.0f)) {
      _178 = (select((_162 >= 0.0f), 1.0f, -1.0f) * (1.0f - _166));
      _179 = (select((_163 >= 0.0f), 1.0f, -1.0f) * _165);
    } else {
      _178 = _162;
      _179 = _163;
    }
    _181 = rsqrt(dot(float3(_178, _179, _167), float3(_178, _179, _167)));  // [sem: invLength]
    _182 = _181 * _178;
    _183 = _181 * _179;
    _184 = _181 * _167;
    _186 = rsqrt(dot(float3(_182, _183, _184), float3(_182, _183, _184)));  // [sem: invLength]
    _187 = _186 * _182;
    _188 = _186 * _183;
    _189 = _186 * _184;
    _191 = _renderPassNPCGhost;
    if ((_152.x & 255) == _191) {
      _195 = _bufferSizeAndInvSize.x;
      _196 = _bufferSizeAndInvSize.y;
      _201 = (uint)((_195 * _134) + -0.5f);
      _202 = (uint)((_196 * _135) + -0.5f);
      _204 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_201, _202, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
      _207 = __3__36__0__0__g_gbufferNormal.Load(int3(_201, _202, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
      _225 = (saturate(_207.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
      _226 = (saturate(_207.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
      _227 = (saturate(_207.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
      _229 = rsqrt(dot(float3(_225, _226, _227), float3(_225, _226, _227)));  // [sem: invLength]
      _230 = _229 * _225;
      _231 = _229 * _226;
      _232 = _227 * _229;
      _235 = (((float)((uint)((uint)(((uint)((uint)(_204.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
      _236 = (((float)((uint)((uint)(_204.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
      _239 = (_235 + _236) * 0.5f;
      _240 = (_235 - _236) * 0.5f;
      _244 = (1.0f - abs(_239)) - abs(_240);
      _246 = rsqrt(dot(float3(_239, _240, _244), float3(_239, _240, _244)));  // [sem: invLength]
      _247 = _246 * _239;
      _248 = _246 * _240;
      _249 = _246 * _244;
      _251 = select((_232 >= 0.0f), 1.0f, -1.0f);
      _254 = -0.0f - (1.0f / (_251 + _232));
      _255 = _231 * _254;
      _256 = _255 * _230;
      _257 = _251 * _230;
      _266 = mad(_249, _230, mad(_248, _256, ((((_257 * _230) * _254) + 1.0f) * _247)));
      _270 = mad(_249, _231, mad(_248, (_251 + (_255 * _231)), ((_247 * _251) * _256)));
      _274 = mad(_249, _232, mad(_248, (-0.0f - _231), (-0.0f - (_257 * _247))));
      _276 = rsqrt(dot(float3(_266, _270, _274), float3(_266, _270, _274)));  // [sem: invLength]
      _281 = _viewDir.x;
      _282 = _viewDir.y;
      _283 = _viewDir.z;
      // [sem: expr_sat]
      _298 = saturate(1.0f - dot(float3(((((_276 * _266) - _187) * 0.2f) + _187), ((((_276 * _270) - _188) * 0.2f) + _188), ((((_276 * _274) - _189) * 0.2f) + _189)), float3((-0.0f - _281), (-0.0f - _282), (-0.0f - _283))));
      _299 = _298 * 2.0f;
      _302 = 1.0f - saturate(_299 * _298);
      _303 = WaveReadLaneFirst(_27);
      // [sem: bindlessParameters_PostProcessGhost_CD_load]
      _310 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_303 < (uint)170000), _303, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostFXRatio;
      _311 = WaveReadLaneFirst(_310);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
      _312 = _311 * _302;
      _313 = WaveReadLaneFirst(_27);
      // [sem: bindlessParameters_PostProcessGhost_CD_load]
      _320 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_313 < (uint)170000), _313, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostFXColorInnerBrightness;
      _321 = WaveReadLaneFirst(_320);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
      _331 = (((_321 * _71) - _71) * _312) + _71;
      _332 = (((_321 * _72) - _72) * _312) + _72;
      _333 = (((_321 * _73) - _73) * _312) + _73;
      _335 = _298 * _302;
      _341 = saturate(_108.x * 40.0f) * saturate((_335 * _335) * 30.0f);  // [sem: expr_sat]
      _342 = WaveReadLaneFirst(_27);
      // [sem: bindlessParameters_PostProcessGhost_CD_load]
      _349 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_342 < (uint)170000), _342, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostFXColor1;
      _350 = WaveReadLaneFirst(_349);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
      _359 = ((float)((uint)((uint)(((uint)((uint)(_350)) >> 16) & 255)))) * 0.003921569f;
      _360 = ((float)((uint)((uint)(((uint)((uint)(_350)) >> 8) & 255)))) * 0.003921569f;
      _361 = ((float)((uint)((uint)(_350 & 255)))) * 0.003921569f;
      _372 = _exposure0.x;
      _373 = max(0.001f, _372);
      _377 = WaveReadLaneFirst(_27);
      // [sem: bindlessParameters_PostProcessGhost_CD_load]
      _384 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_377 < (uint)170000), _377, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostFXColor2;
      _385 = WaveReadLaneFirst(_384);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
      _398 = _exposure0.x;
      _399 = max(0.001f, _398);
      _400 = (((float)((uint)((uint)(((uint)((uint)(_385)) >> 16) & 255)))) * 0.003921569f) / _399;
      _401 = (((float)((uint)((uint)(((uint)((uint)(_385)) >> 8) & 255)))) * 0.003921569f) / _399;
      _402 = (((float)((uint)((uint)(_385 & 255)))) * 0.003921569f) / _399;
      _409 = ((_331 - _400) * 0.1f) + _400;
      _410 = ((_332 - _401) * 0.1f) + _401;
      _411 = ((_333 - _402) * 0.1f) + _402;
      _422 = _331;
      _423 = _332;
      _424 = _333;
      _425 = saturate(_299);  // [sem: _299_sat]
      _426 = (((((lerp(_359, _108.x, 0.1f)) / _373) - _409) * _341) + _409);
      _427 = (((((lerp(_360, _108.y, 0.1f)) / _373) - _410) * _341) + _410);
      _428 = (((((lerp(_361, _108.z, 0.1f)) / _373) - _411) * _341) + _411);
    } else {
      _422 = _71;
      _423 = _72;
      _424 = _73;
      _425 = 0.0f;  // [sem: _299_sat]
      _426 = _71;
      _427 = _72;
      _428 = _73;
    }
    _429 = WaveReadLaneFirst(_27);
    // [sem: bindlessParameters_PostProcessGhost_CD_load]
    _436 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_429 < (uint)170000), _429, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostFXRatio;
    _437 = WaveReadLaneFirst(_436);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
    _438 = _437 * _425;
    _449 = ((_438 * (_426 - _422)) + _422);
    _450 = ((_438 * (_427 - _423)) + _423);
    _451 = ((_438 * (_428 - _424)) + _424);
  } else {
    _449 = _71;
    _450 = _72;
    _451 = _73;
  }
  _452 = (uint)(SV_Position.y);
  _454 = _etcParams.y;
  if (_454 == 1.0f) {
    _465 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _452, 0)))).x) & 127)))) + 0.5f);
  } else {
    _465 = 0.0f;
  }
  _467 = _localToneMappingParams.w;
  _468 = (_467 > 0.0f);
  if (_468) {
    _471 = _exposure0.x;
    _473 = _userImageAdjust.z;
    _474 = _473 * _471;
    _497 = _slopeParams.x;
    _498 = _slopeParams.y;
    _499 = _slopeParams.z;
    _501 = _offsetParams.x;
    _502 = _offsetParams.y;
    _503 = _offsetParams.z;
    _505 = _powerParams.x;
    _506 = _powerParams.y;
    _507 = _powerParams.z;
    _523 = exp2(log2(max(0.0f, (((_474 * max(0.0f, (((_449 * 1.70505f) - (_450 * 0.62179f)) - (_451 * 0.08326f)))) * _497) + _501))) * _505);
    _524 = exp2(log2(max(0.0f, (((max(0.0f, (((_450 * 1.1408f) - (_449 * 0.13026f)) - (_451 * 0.01055f))) * _474) * _498) + _502))) * _506);
    _525 = exp2(log2(max(0.0f, (((max(0.0f, (((_449 * -0.024f) - (_450 * 0.12897f)) + (_451 * 1.15297f))) * _474) * _499) + _503))) * _507);
    _526 = _powerParams.w;
    _527 = dot(float3(_523, _524, _525), float3(0.212671f, 0.71516f, 0.072169f));
    _534 = ((_523 - _527) * _526) + _527;
    _535 = ((_524 - _527) * _526) + _527;
    _536 = ((_525 - _527) * _526) + _527;
    _555 = min(max(log2(mad(_536, 0.079223745f, mad(_535, 0.0784336f, (_534 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _556 = min(max(log2(mad(_536, 0.07916613f, mad(_535, 0.87846863f, (_534 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _557 = min(max(log2(mad(_536, 0.879143f, mad(_535, 0.0784336f, (_534 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _558 = _555 * 0.060606062f;
    _559 = _556 * 0.060606062f;
    _560 = _557 * 0.060606062f;
    _561 = _558 * _558;
    _562 = _559 * _559;
    _563 = _560 * _560;
    _609 = min(0.0f, (-0.0f - (((_555 * 0.0072181816f) + ((_561 * 0.4298f) + (((_561 * _561) * ((31.96f - (_555 * 2.4327273f)) + (_561 * 15.5f))) - ((_555 * 0.41624245f) * _561)))) + -0.00232f)));
    _610 = min(0.0f, (-0.0f - (((_556 * 0.0072181816f) + ((_562 * 0.4298f) + (((_562 * _562) * ((31.96f - (_556 * 2.4327273f)) + (_562 * 15.5f))) - ((_556 * 0.41624245f) * _562)))) + -0.00232f)));
    _611 = min(0.0f, (-0.0f - (((_557 * 0.0072181816f) + ((_563 * 0.4298f) + (((_563 * _563) * ((31.96f - (_557 * 2.4327273f)) + (_563 * 15.5f))) - ((_557 * 0.41624245f) * _563)))) + -0.00232f)));
    _612 = -0.0f - _609;
    _613 = -0.0f - _610;
    _614 = -0.0f - _611;
    _615 = dot(float3(_612, _613, _614), float3(0.2126f, 0.7152f, 0.0722f));
    _617 = _exposure2.x;
    _619 = _nightToneParm;
    if (_619 == 1) {
      _623 = _time.w;
      _632 = exp2(exp2(log2(abs((_623 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _633 = -0.79999995f / _632;
      _634 = -1.2f / _632;
      _635 = 0.20000005f / _632;
      _641 = saturate((_617 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _644 = saturate((_617 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _651 = (_633 + 1.4f) + (_644 * (-0.39999998f - _633));
      _652 = (_634 + 1.6f) + (_644 * (-0.6f - _634));
      _653 = (_635 + 0.9f) + (_644 * (0.5f - _635));
      _670 = (lerp(_652, 1.2f, _641));  // [sem: blended]
      _671 = (lerp(_651, 1.0f, _641));  // [sem: blended]
      _672 = (lerp(_653, 1.4f, _641));  // [sem: blended]
    } else {
      _670 = ((saturate((_617 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _671 = 1.0f;  // [sem: blended]
      _672 = 1.4f;  // [sem: blended]
    }
    _682 = 1.0f - _670;
    _707 = ((exp2(log2(((saturate((_609 * _609) * _612) * _682) + _670) * _612) * _671) - _615) * _672) + _615;
    _708 = ((exp2(log2(((saturate((_610 * _610) * _613) * _682) + _670) * _613) * _671) - _615) * _672) + _615;
    _709 = ((exp2(log2(((saturate((_611 * _611) * _614) * _682) + _670) * _614) * _671) - _615) * _672) + _615;
    _728 = saturate(exp2(log2(mad(_709, -0.09902974f, mad(_708, -0.09802088f, (_707 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _729 = saturate(exp2(log2(mad(_709, -0.098961174f, mad(_708, 1.1519032f, (_707 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _730 = saturate(exp2(log2(mad(_709, 1.1510737f, mad(_708, -0.09804345f, (_707 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _731 = _etcParams.z;
    if (_731 == 0.0f) {
      _734 = _etcParams.w;
      _736 = 1.0f - abs(_734);
      _740 = saturate(_734);  // [sem: _734_sat]
      _741 = (_736 * _728) + _740;
      _742 = (_736 * _729) + _740;
      _743 = (_736 * _730) + _740;
      _745 = _colorGradingParams.w;
      if (_745 > 0.0f) {
        _748 = saturate(_745);  // [sem: _745_sat]
        _765 = (((max(0.0f, (1.0f - _741)) - _741) * _748) + _741);
        _766 = (((max(0.0f, (1.0f - _742)) - _742) * _748) + _742);
        _767 = (((max(0.0f, (1.0f - _743)) - _743) * _748) + _743);
      } else {
        _765 = _741;
        _766 = _742;
        _767 = _743;
      }
      _768 = _userImageAdjust.x;
      _769 = _userImageAdjust.y;
      _773 = _769 + 1.0f;
      _777 = _768 + 0.5f;
      _778 = ((_765 + -0.5f) * _773) + _777;
      _779 = ((_766 + -0.5f) * _773) + _777;
      _780 = ((_767 + -0.5f) * _773) + _777;
      _782 = _colorBlind0.x;
      _783 = _colorBlind0.y;
      _784 = _colorBlind0.z;
      _786 = _colorBlind1.x;
      _787 = _colorBlind1.y;
      _788 = _colorBlind1.z;
      _790 = _colorBlind2.x;
      _791 = _colorBlind2.y;
      _792 = _colorBlind2.z;
      _805 = _userImageAdjust.w;
      _810 = 2.2f / ((min(max(_805, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _821 = exp2(log2(saturate(mad(_784, _780, mad(_783, _779, (_782 * _778))))) * _810);
      _822 = exp2(log2(saturate(mad(_788, _780, mad(_787, _779, (_786 * _778))))) * _810);
      _823 = exp2(log2(saturate(mad(_792, _780, mad(_791, _779, (_790 * _778))))) * _810);
    } else {
      _821 = _728;
      _822 = _729;
      _823 = _730;
    }
  } else {
    _821 = _449;
    _822 = _450;
    _823 = _451;
  }
  if (_454 > 1.0f) {
    _832 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _833 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _837 = saturate(1.0f - (dot(float2(_832, _833), float2(_832, _833)) * saturate(_454 + -1.0f)));  // [sem: expr_sat]
    _842 = (_837 * _821);
    _843 = (_837 * _822);
    _844 = (_837 * _823);
  } else {
    _842 = _821;
    _843 = _822;
    _844 = _823;
  }
  _845 = _etcParams.z;
  if (and(_468, (_845 > 0.0f))) {
    _874 = select((_842 <= 0.0031308f), (_842 * 12.92f), (((pow(_842, 0.41666666f)) * 1.055f) + -0.055f));
    _875 = select((_843 <= 0.0031308f), (_843 * 12.92f), (((pow(_843, 0.41666666f)) * 1.055f) + -0.055f));
    _876 = select((_844 <= 0.0031308f), (_844 * 12.92f), (((pow(_844, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _874 = _842;
    _875 = _843;
    _876 = _844;
  }
  if (!(!(_454 >= 1.0f))) {
    _880 = _viewDir.w;
    _881 = (float)((uint)((uint)(_452)));
    if (!(_881 < _880)) {
      _885 = _screenSizeAndInvSize.y;
      if (!(_881 >= (_885 - _880))) {
        _890 = _874;
        _891 = _875;
        _892 = _876;
      } else {
        _890 = 0.0f;
        _891 = 0.0f;
        _892 = 0.0f;
      }
    } else {
      _890 = 0.0f;
      _891 = 0.0f;
      _892 = 0.0f;
    }
  } else {
    _890 = _874;
    _891 = _875;
    _892 = _876;
  }
  _902 = exp2(log2(_890 * 0.0001f) * 0.15930176f);
  _903 = exp2(log2(_891 * 0.0001f) * 0.15930176f);
  _904 = exp2(log2(_892 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_902 * 18.6875f) + 1.0f)) * ((_902 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_903 * 18.6875f) + 1.0f)) * ((_903 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_904 * 18.6875f) + 1.0f)) * ((_904 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _465;
  return SV_Target;
}
