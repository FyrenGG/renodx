struct PostProcessScreenDamage_CDStruct {
  float _borderRatio;
  float _borderWidth;
  float _borderSmoothness;
  float _borderEdgeNoiseRatio;
  float2 _borderEdgeNoiseOffset;
  float2 _borderEdgeNoiseTile;
  uint _borderColor1;
  uint _borderColor2;
  uint _sceneColorTint;
  uint _borderEdgeNoiseTexture;
  uint _borderInsideDistortionTexture;
  float _borderFlickerSpeed;
  float _borderFlickerIntensity;
  float2 _borderFlickerOpacityMinMax;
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

struct BindlessParameters_PostProcessScreenDamage_CD {
  PostProcessScreenDamage_CDStruct BindlessParameters_PostProcessScreenDamage_CD;
};

typedef BindlessParameters_PostProcessScreenDamage_CD BindlessParameters_PostProcessScreenDamage_CD_t;
ConstantBuffer<BindlessParameters_PostProcessScreenDamage_CD_t> BindlessParameters_PostProcessScreenDamage_CD[] : register(b0, space100);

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
  int _22;
  float4 _25;
  float _36;
  float _37;
  float _38;
  float _63;
  float _64;
  float _65;
  float _67;
  float _404;
  float _405;
  float _406;
  float _420;
  float _625;
  float _626;
  float _627;
  float _720;
  float _721;
  float _722;
  float _776;
  float _777;
  float _778;
  float _797;
  float _798;
  float _799;
  float _829;
  float _830;
  float _831;
  float _845;
  float _846;
  float _847;
  float _71;
  float _77;
  float _79;
  int _80;
  float _87;
  float _88;
  float _89;
  float _90;
  int _93;
  float _100;
  float _101;
  float _102;
  float _103;
  float _109;
  float _110;
  int _113;
  int _120;
  int _121;
  float _130;
  int _133;
  int _140;
  int _141;
  int _150;
  float _157;
  float _158;
  float _164;
  float _167;
  float _168;
  float _176;
  int _181;
  float _188;
  float _189;
  float _190;
  float _191;
  int _195;
  float _202;
  float _203;
  int _208;
  float _215;
  float _216;
  float _222;
  int _223;
  int _230;
  int _231;
  float _234;
  float _237;
  float _239;
  float _268;
  float _270;
  int _274;
  int _281;
  int _282;
  float _285;
  float _288;
  float _290;
  float _315;
  float _316;
  float _317;
  int _318;
  int _325;
  int _326;
  float _329;
  float _332;
  float _334;
  float _363;
  float _368;
  float _379;
  float _381;
  float _391;
  float _392;
  float _393;
  uint _407;
  float _409;
  float _422;
  bool _423;
  float _426;
  float _428;
  float _429;
  float _452;
  float _453;
  float _454;
  float _456;
  float _457;
  float _458;
  float _460;
  float _461;
  float _462;
  float _478;
  float _479;
  float _480;
  float _481;
  float _482;
  float _489;
  float _490;
  float _491;
  float _510;
  float _511;
  float _512;
  float _513;
  float _514;
  float _515;
  float _516;
  float _517;
  float _518;
  float _564;
  float _565;
  float _566;
  float _567;
  float _568;
  float _569;
  float _570;
  float _572;
  int _574;
  float _578;
  float _587;
  float _588;
  float _589;
  float _590;
  float _596;
  float _599;
  float _606;
  float _607;
  float _608;
  float _637;
  float _662;
  float _663;
  float _664;
  float _683;
  float _684;
  float _685;
  float _686;
  float _689;
  float _691;
  float _695;
  float _696;
  float _697;
  float _698;
  float _700;
  float _703;
  float _723;
  float _724;
  float _728;
  float _732;
  float _733;
  float _734;
  float _735;
  float _737;
  float _738;
  float _739;
  float _741;
  float _742;
  float _743;
  float _745;
  float _746;
  float _747;
  float _760;
  float _765;
  float _787;
  float _788;
  float _792;
  float _800;
  float _835;
  float _836;
  float _840;
  float _857;
  float _858;
  float _859;
  _22 = _materialIndex;
  _25 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _36 = (pow(_25.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _37 = (pow(_25.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _38 = (pow(_25.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _63 = exp2(log2(max(0.0f, (_36 + -0.8359375f)) / (18.851562f - (_36 * 18.6875f))) * 6.277395f) * 10000.0f;
  _64 = exp2(log2(max(0.0f, (_37 + -0.8359375f)) / (18.851562f - (_37 * 18.6875f))) * 6.277395f) * 10000.0f;
  _65 = exp2(log2(max(0.0f, (_38 + -0.8359375f)) / (18.851562f - (_38 * 18.6875f))) * 6.277395f) * 10000.0f;
  _67 = _hpPercentage;
  if (!(!(_67 <= 20.0f))) {
    _71 = 1.0f - (_67 * 0.01f);
    if (and((!(_67 <= 0.0f)), (_71 > 0.0f))) {
      _77 = 0.13f - (_67 * 0.006f);
      _79 = 2.0f - (_67 * 0.05f);
      _80 = WaveReadLaneFirst(_22);
      // [sem: bindlessParameters_PostProcessScreenDamage_CD_load]
      _87 = BindlessParameters_PostProcessScreenDamage_CD[((int)((uint)((uint)(select(((uint)_80 < (uint)170000), _80, 0))) + (uint)(0)))].BindlessParameters_PostProcessScreenDamage_CD._borderEdgeNoiseTile.x;
      // [sem: bindlessParameters_PostProcessScreenDamage_CD_load]
      _88 = BindlessParameters_PostProcessScreenDamage_CD[((int)((uint)((uint)(select(((uint)_80 < (uint)170000), _80, 0))) + (uint)(0)))].BindlessParameters_PostProcessScreenDamage_CD._borderEdgeNoiseTile.y;
      _89 = WaveReadLaneFirst(_87);  // [sem: bindlessParameters_PostProcessScreenDamage_CD_load_derived]
      _90 = WaveReadLaneFirst(_88);  // [sem: bindlessParameters_PostProcessScreenDamage_CD_load_derived]
      _93 = WaveReadLaneFirst(_22);
      // [sem: bindlessParameters_PostProcessScreenDamage_CD_load]
      _100 = BindlessParameters_PostProcessScreenDamage_CD[((int)((uint)((uint)(select(((uint)_93 < (uint)170000), _93, 0))) + (uint)(0)))].BindlessParameters_PostProcessScreenDamage_CD._borderEdgeNoiseOffset.x;
      // [sem: bindlessParameters_PostProcessScreenDamage_CD_load]
      _101 = BindlessParameters_PostProcessScreenDamage_CD[((int)((uint)((uint)(select(((uint)_93 < (uint)170000), _93, 0))) + (uint)(0)))].BindlessParameters_PostProcessScreenDamage_CD._borderEdgeNoiseOffset.y;
      _102 = WaveReadLaneFirst(_100);  // [sem: bindlessParameters_PostProcessScreenDamage_CD_load_derived]
      _103 = WaveReadLaneFirst(_101);  // [sem: bindlessParameters_PostProcessScreenDamage_CD_load_derived]
      _109 = _time.x;
      _110 = _109 * 0.3f;
      _113 = WaveReadLaneFirst(_22);
      // [sem: bindlessParameters_PostProcessScreenDamage_CD_load]
      _120 = BindlessParameters_PostProcessScreenDamage_CD[((int)((uint)((uint)(select(((uint)_113 < (uint)170000), _113, 0))) + (uint)(0)))].BindlessParameters_PostProcessScreenDamage_CD._borderInsideDistortionTexture;
      _121 = WaveReadLaneFirst(_120);  // [sem: bindlessParameters_PostProcessScreenDamage_CD_load_derived]
      _130 = (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_121 < (uint)65000), _121, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_110 + (TEXCOORD.x * 12.0f)), (_110 + (TEXCOORD.y * 6.0f)))))).x) * 0.1f;
      _133 = WaveReadLaneFirst(_22);
      // [sem: bindlessParameters_PostProcessScreenDamage_CD_load]
      _140 = BindlessParameters_PostProcessScreenDamage_CD[((int)((uint)((uint)(select(((uint)_133 < (uint)170000), _133, 0))) + (uint)(0)))].BindlessParameters_PostProcessScreenDamage_CD._borderEdgeNoiseTexture;
      _141 = WaveReadLaneFirst(_140);  // [sem: bindlessParameters_PostProcessScreenDamage_CD_load_derived]
      _150 = WaveReadLaneFirst(_22);
      // [sem: bindlessParameters_PostProcessScreenDamage_CD_load]
      _157 = BindlessParameters_PostProcessScreenDamage_CD[((int)((uint)((uint)(select(((uint)_150 < (uint)170000), _150, 0))) + (uint)(0)))].BindlessParameters_PostProcessScreenDamage_CD._borderSmoothness;
      _158 = WaveReadLaneFirst(_157);  // [sem: bindlessParameters_PostProcessScreenDamage_CD_load_derived]
      _164 = (_67 * 0.002f) + 0.36f;
      _167 = max((abs(TEXCOORD.x + -0.5f) - _164), 0.0f);
      _168 = max((abs(TEXCOORD.y + -0.5f) - _164), 0.0f);
      _176 = _time.x;
      _181 = WaveReadLaneFirst(_22);
      // [sem: bindlessParameters_PostProcessScreenDamage_CD_load]
      _188 = BindlessParameters_PostProcessScreenDamage_CD[((int)((uint)((uint)(select(((uint)_181 < (uint)170000), _181, 0))) + (uint)(0)))].BindlessParameters_PostProcessScreenDamage_CD._borderFlickerOpacityMinMax.x;
      // [sem: bindlessParameters_PostProcessScreenDamage_CD_load]
      _189 = BindlessParameters_PostProcessScreenDamage_CD[((int)((uint)((uint)(select(((uint)_181 < (uint)170000), _181, 0))) + (uint)(0)))].BindlessParameters_PostProcessScreenDamage_CD._borderFlickerOpacityMinMax.y;
      _190 = WaveReadLaneFirst(_188);  // [sem: bindlessParameters_PostProcessScreenDamage_CD_load_derived]
      _191 = WaveReadLaneFirst(_189);  // [sem: bindlessParameters_PostProcessScreenDamage_CD_load_derived]
      _195 = WaveReadLaneFirst(_22);
      // [sem: bindlessParameters_PostProcessScreenDamage_CD_load]
      _202 = BindlessParameters_PostProcessScreenDamage_CD[((int)((uint)((uint)(select(((uint)_195 < (uint)170000), _195, 0))) + (uint)(0)))].BindlessParameters_PostProcessScreenDamage_CD._borderFlickerIntensity;
      _203 = WaveReadLaneFirst(_202);  // [sem: bindlessParameters_PostProcessScreenDamage_CD_load_derived]
      _208 = WaveReadLaneFirst(_22);
      // [sem: bindlessParameters_PostProcessScreenDamage_CD_load]
      _215 = BindlessParameters_PostProcessScreenDamage_CD[((int)((uint)((uint)(select(((uint)_208 < (uint)170000), _208, 0))) + (uint)(0)))].BindlessParameters_PostProcessScreenDamage_CD._borderEdgeNoiseRatio;
      _216 = WaveReadLaneFirst(_215);  // [sem: bindlessParameters_PostProcessScreenDamage_CD_load_derived]
      _222 = min(max(_71, 0.0f), 1.0f) * saturate((saturate(((((_191 - _190) * sin(frac(_176 * _79) * 3.1415927f)) + _190) * saturate(sqrt((_168 * _168) + (_167 * _167)) / _158)) * _203) * 2.0f) - (_216 * (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_141 < (uint)65000), _141, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_102 + (_89 * TEXCOORD.x)) + _130), ((_103 + (_90 * TEXCOORD.y)) + _130))))).x)));
      _223 = WaveReadLaneFirst(_22);
      // [sem: bindlessParameters_PostProcessScreenDamage_CD_load]
      _230 = BindlessParameters_PostProcessScreenDamage_CD[((int)((uint)((uint)(select(((uint)_223 < (uint)170000), _223, 0))) + (uint)(0)))].BindlessParameters_PostProcessScreenDamage_CD._sceneColorTint;
      _231 = WaveReadLaneFirst(_230);  // [sem: bindlessParameters_PostProcessScreenDamage_CD_load_derived]
      _234 = (float)((uint)((uint)(((uint)((uint)(_231)) >> 16) & 255)));
      _237 = (float)((uint)((uint)(((uint)((uint)(_231)) >> 8) & 255)));
      _239 = (float)((uint)((uint)(_231 & 255)));
      _268 = _exposure0.x;
      _270 = 1.0f / max(0.001f, _268);
      _274 = WaveReadLaneFirst(_22);
      // [sem: bindlessParameters_PostProcessScreenDamage_CD_load]
      _281 = BindlessParameters_PostProcessScreenDamage_CD[((int)((uint)((uint)(select(((uint)_274 < (uint)170000), _274, 0))) + (uint)(0)))].BindlessParameters_PostProcessScreenDamage_CD._borderColor1;
      _282 = WaveReadLaneFirst(_281);  // [sem: bindlessParameters_PostProcessScreenDamage_CD_load_derived]
      _285 = (float)((uint)((uint)(((uint)((uint)(_282)) >> 16) & 255)));
      _288 = (float)((uint)((uint)(((uint)((uint)(_282)) >> 8) & 255)));
      _290 = (float)((uint)((uint)(_282 & 255)));
      _315 = select(((_285 * 0.003921569f) < 0.04045f), (_285 * 0.000303527f), exp2(log2((_285 * 0.003717127f) + 0.052132703f) * 2.4f));
      _316 = select(((_288 * 0.003921569f) < 0.04045f), (_288 * 0.000303527f), exp2(log2((_288 * 0.003717127f) + 0.052132703f) * 2.4f));
      _317 = select(((_290 * 0.003921569f) < 0.04045f), (_290 * 0.000303527f), exp2(log2((_290 * 0.003717127f) + 0.052132703f) * 2.4f));
      _318 = WaveReadLaneFirst(_22);
      // [sem: bindlessParameters_PostProcessScreenDamage_CD_load]
      _325 = BindlessParameters_PostProcessScreenDamage_CD[((int)((uint)((uint)(select(((uint)_318 < (uint)170000), _318, 0))) + (uint)(0)))].BindlessParameters_PostProcessScreenDamage_CD._borderColor2;
      _326 = WaveReadLaneFirst(_325);  // [sem: bindlessParameters_PostProcessScreenDamage_CD_load_derived]
      _329 = (float)((uint)((uint)(((uint)((uint)(_326)) >> 16) & 255)));
      _332 = (float)((uint)((uint)(((uint)((uint)(_326)) >> 8) & 255)));
      _334 = (float)((uint)((uint)(_326 & 255)));
      _363 = _time.x;
      _368 = saturate(sin(frac(_363 * _79) * 3.1415927f));  // [sem: expr_sat]
      _379 = _exposure0.x;
      _381 = 1.0f / max(0.001f, _379);
      _391 = (((_270 * select(((_234 * 0.003921569f) < 0.04045f), (_234 * 0.000303527f), exp2(log2((_234 * 0.003717127f) + 0.052132703f) * 2.4f))) - _63) * _77) + _63;
      _392 = (((_270 * select(((_237 * 0.003921569f) < 0.04045f), (_237 * 0.000303527f), exp2(log2((_237 * 0.003717127f) + 0.052132703f) * 2.4f))) - _64) * _77) + _64;
      _393 = (((_270 * select(((_239 * 0.003921569f) < 0.04045f), (_239 * 0.000303527f), exp2(log2((_239 * 0.003717127f) + 0.052132703f) * 2.4f))) - _65) * _77) + _65;
      _404 = ((((_381 * ((_368 * (select(((_329 * 0.003921569f) < 0.04045f), (_329 * 0.000303527f), exp2(log2((_329 * 0.003717127f) + 0.052132703f) * 2.4f)) - _315)) + _315)) - _391) * _222) + _391);
      _405 = ((((_381 * ((_368 * (select(((_332 * 0.003921569f) < 0.04045f), (_332 * 0.000303527f), exp2(log2((_332 * 0.003717127f) + 0.052132703f) * 2.4f)) - _316)) + _316)) - _392) * _222) + _392);
      _406 = ((((_381 * ((_368 * (select(((_334 * 0.003921569f) < 0.04045f), (_334 * 0.000303527f), exp2(log2((_334 * 0.003717127f) + 0.052132703f) * 2.4f)) - _317)) + _317)) - _393) * _222) + _393);
    } else {
      _404 = _63;
      _405 = _64;
      _406 = _65;
    }
  } else {
    _404 = _63;
    _405 = _64;
    _406 = _65;
  }
  _407 = (uint)(SV_Position.y);
  _409 = _etcParams.y;
  if (_409 == 1.0f) {
    _420 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _407, 0)))).x) & 127)))) + 0.5f);
  } else {
    _420 = _25.w;
  }
  _422 = _localToneMappingParams.w;
  _423 = (_422 > 0.0f);
  if (_423) {
    _426 = _exposure0.x;
    _428 = _userImageAdjust.z;
    _429 = _428 * _426;
    _452 = _slopeParams.x;
    _453 = _slopeParams.y;
    _454 = _slopeParams.z;
    _456 = _offsetParams.x;
    _457 = _offsetParams.y;
    _458 = _offsetParams.z;
    _460 = _powerParams.x;
    _461 = _powerParams.y;
    _462 = _powerParams.z;
    _478 = exp2(log2(max(0.0f, (((_429 * max(0.0f, (((_404 * 1.70505f) - (_405 * 0.62179f)) - (_406 * 0.08326f)))) * _452) + _456))) * _460);
    _479 = exp2(log2(max(0.0f, (((max(0.0f, (((_405 * 1.1408f) - (_404 * 0.13026f)) - (_406 * 0.01055f))) * _429) * _453) + _457))) * _461);
    _480 = exp2(log2(max(0.0f, (((max(0.0f, (((_404 * -0.024f) - (_405 * 0.12897f)) + (_406 * 1.15297f))) * _429) * _454) + _458))) * _462);
    _481 = _powerParams.w;
    _482 = dot(float3(_478, _479, _480), float3(0.212671f, 0.71516f, 0.072169f));
    _489 = ((_478 - _482) * _481) + _482;
    _490 = ((_479 - _482) * _481) + _482;
    _491 = ((_480 - _482) * _481) + _482;
    _510 = min(max(log2(mad(_491, 0.079223745f, mad(_490, 0.0784336f, (_489 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _511 = min(max(log2(mad(_491, 0.07916613f, mad(_490, 0.87846863f, (_489 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _512 = min(max(log2(mad(_491, 0.879143f, mad(_490, 0.0784336f, (_489 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _513 = _510 * 0.060606062f;
    _514 = _511 * 0.060606062f;
    _515 = _512 * 0.060606062f;
    _516 = _513 * _513;
    _517 = _514 * _514;
    _518 = _515 * _515;
    _564 = min(0.0f, (-0.0f - (((_510 * 0.0072181816f) + ((_516 * 0.4298f) + (((_516 * _516) * ((31.96f - (_510 * 2.4327273f)) + (_516 * 15.5f))) - ((_510 * 0.41624245f) * _516)))) + -0.00232f)));
    _565 = min(0.0f, (-0.0f - (((_511 * 0.0072181816f) + ((_517 * 0.4298f) + (((_517 * _517) * ((31.96f - (_511 * 2.4327273f)) + (_517 * 15.5f))) - ((_511 * 0.41624245f) * _517)))) + -0.00232f)));
    _566 = min(0.0f, (-0.0f - (((_512 * 0.0072181816f) + ((_518 * 0.4298f) + (((_518 * _518) * ((31.96f - (_512 * 2.4327273f)) + (_518 * 15.5f))) - ((_512 * 0.41624245f) * _518)))) + -0.00232f)));
    _567 = -0.0f - _564;
    _568 = -0.0f - _565;
    _569 = -0.0f - _566;
    _570 = dot(float3(_567, _568, _569), float3(0.2126f, 0.7152f, 0.0722f));
    _572 = _exposure2.x;
    _574 = _nightToneParm;
    if (_574 == 1) {
      _578 = _time.w;
      _587 = exp2(exp2(log2(abs((_578 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _588 = -0.79999995f / _587;
      _589 = -1.2f / _587;
      _590 = 0.20000005f / _587;
      _596 = saturate((_572 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _599 = saturate((_572 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _606 = (_588 + 1.4f) + (_599 * (-0.39999998f - _588));
      _607 = (_589 + 1.6f) + (_599 * (-0.6f - _589));
      _608 = (_590 + 0.9f) + (_599 * (0.5f - _590));
      _625 = (lerp(_607, 1.2f, _596));  // [sem: blended]
      _626 = (lerp(_606, 1.0f, _596));  // [sem: blended]
      _627 = (lerp(_608, 1.4f, _596));  // [sem: blended]
    } else {
      _625 = ((saturate((_572 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _626 = 1.0f;  // [sem: blended]
      _627 = 1.4f;  // [sem: blended]
    }
    _637 = 1.0f - _625;
    _662 = ((exp2(log2(((saturate((_564 * _564) * _567) * _637) + _625) * _567) * _626) - _570) * _627) + _570;
    _663 = ((exp2(log2(((saturate((_565 * _565) * _568) * _637) + _625) * _568) * _626) - _570) * _627) + _570;
    _664 = ((exp2(log2(((saturate((_566 * _566) * _569) * _637) + _625) * _569) * _626) - _570) * _627) + _570;
    _683 = saturate(exp2(log2(mad(_664, -0.09902974f, mad(_663, -0.09802088f, (_662 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _684 = saturate(exp2(log2(mad(_664, -0.098961174f, mad(_663, 1.1519032f, (_662 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _685 = saturate(exp2(log2(mad(_664, 1.1510737f, mad(_663, -0.09804345f, (_662 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _686 = _etcParams.z;
    if (_686 == 0.0f) {
      _689 = _etcParams.w;
      _691 = 1.0f - abs(_689);
      _695 = saturate(_689);  // [sem: _689_sat]
      _696 = (_691 * _683) + _695;
      _697 = (_691 * _684) + _695;
      _698 = (_691 * _685) + _695;
      _700 = _colorGradingParams.w;
      if (_700 > 0.0f) {
        _703 = saturate(_700);  // [sem: _700_sat]
        _720 = (((max(0.0f, (1.0f - _696)) - _696) * _703) + _696);
        _721 = (((max(0.0f, (1.0f - _697)) - _697) * _703) + _697);
        _722 = (((max(0.0f, (1.0f - _698)) - _698) * _703) + _698);
      } else {
        _720 = _696;
        _721 = _697;
        _722 = _698;
      }
      _723 = _userImageAdjust.x;
      _724 = _userImageAdjust.y;
      _728 = _724 + 1.0f;
      _732 = _723 + 0.5f;
      _733 = ((_720 + -0.5f) * _728) + _732;
      _734 = ((_721 + -0.5f) * _728) + _732;
      _735 = ((_722 + -0.5f) * _728) + _732;
      _737 = _colorBlind0.x;
      _738 = _colorBlind0.y;
      _739 = _colorBlind0.z;
      _741 = _colorBlind1.x;
      _742 = _colorBlind1.y;
      _743 = _colorBlind1.z;
      _745 = _colorBlind2.x;
      _746 = _colorBlind2.y;
      _747 = _colorBlind2.z;
      _760 = _userImageAdjust.w;
      _765 = 2.2f / ((min(max(_760, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _776 = exp2(log2(saturate(mad(_739, _735, mad(_738, _734, (_737 * _733))))) * _765);
      _777 = exp2(log2(saturate(mad(_743, _735, mad(_742, _734, (_741 * _733))))) * _765);
      _778 = exp2(log2(saturate(mad(_747, _735, mad(_746, _734, (_745 * _733))))) * _765);
    } else {
      _776 = _683;
      _777 = _684;
      _778 = _685;
    }
  } else {
    _776 = _404;
    _777 = _405;
    _778 = _406;
  }
  if (_409 > 1.0f) {
    _787 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _788 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _792 = saturate(1.0f - (dot(float2(_787, _788), float2(_787, _788)) * saturate(_409 + -1.0f)));  // [sem: expr_sat]
    _797 = (_792 * _776);
    _798 = (_792 * _777);
    _799 = (_792 * _778);
  } else {
    _797 = _776;
    _798 = _777;
    _799 = _778;
  }
  _800 = _etcParams.z;
  if (and(_423, (_800 > 0.0f))) {
    _829 = select((_797 <= 0.0031308f), (_797 * 12.92f), (((pow(_797, 0.41666666f)) * 1.055f) + -0.055f));
    _830 = select((_798 <= 0.0031308f), (_798 * 12.92f), (((pow(_798, 0.41666666f)) * 1.055f) + -0.055f));
    _831 = select((_799 <= 0.0031308f), (_799 * 12.92f), (((pow(_799, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _829 = _797;
    _830 = _798;
    _831 = _799;
  }
  if (!(!(_409 >= 1.0f))) {
    _835 = _viewDir.w;
    _836 = (float)((uint)((uint)(_407)));
    if (!(_836 < _835)) {
      _840 = _screenSizeAndInvSize.y;
      if (!(_836 >= (_840 - _835))) {
        _845 = _829;
        _846 = _830;
        _847 = _831;
      } else {
        _845 = 0.0f;
        _846 = 0.0f;
        _847 = 0.0f;
      }
    } else {
      _845 = 0.0f;
      _846 = 0.0f;
      _847 = 0.0f;
    }
  } else {
    _845 = _829;
    _846 = _830;
    _847 = _831;
  }
  _857 = exp2(log2(_845 * 0.0001f) * 0.15930176f);
  _858 = exp2(log2(_846 * 0.0001f) * 0.15930176f);
  _859 = exp2(log2(_847 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_857 * 18.6875f) + 1.0f)) * ((_857 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_858 * 18.6875f) + 1.0f)) * ((_858 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_859 * 18.6875f) + 1.0f)) * ((_859 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _420;
  return SV_Target;
}
