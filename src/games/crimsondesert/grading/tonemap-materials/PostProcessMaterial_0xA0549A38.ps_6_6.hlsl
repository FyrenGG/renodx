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
  float _43;
  float _44;
  float _45;
  float _70;
  float _71;
  float _72;
  float _78;
  float _79;
  float _80;
  float _81;
  float _83;
  float _85;
  float _87;
  float _89;
  float _93;
  int _94;
  float _101;
  float _102;
  int _103;
  float _110;
  float _111;
  float _114;
  float _160;
  float _161;
  float _162;
  float _163;
  int _164;
  float _169;
  float _170;
  float _171;
  float _172;
  int _173;
  float _178;
  float _179;
  float _180;
  float _181;
  int _182;
  float _259;
  float _345;
  float _346;
  float _520;
  float _571;
  float _776;
  float _777;
  float _778;
  float _871;
  float _872;
  float _873;
  float _927;
  float _928;
  float _929;
  float _945;
  float _946;
  float _947;
  float _977;
  float _978;
  float _979;
  float _992;
  float _993;
  float _994;
  float _117;
  float _118;
  float _119;
  float _120;
  float _126;
  float _127;
  float _128;
  float _129;
  float _135;
  float _136;
  float _137;
  float _138;
  int _144;
  float _151;
  float _152;
  float _153;
  float _154;
  float _155;
  float _156;
  float _157;
  float _158;
  int _166;
  int _175;
  float _183;
  float _184;
  float _185;
  float _189;
  float _190;
  float _191;
  float _205;
  float _206;
  float _213;
  float _214;
  float _215;
  float _226;
  bool _227;
  float _228;
  float _229;
  float _230;
  float _231;
  int _232;
  float _242;
  float _243;
  float _244;
  float _245;
  float _246;
  float _247;
  float _261;
  float _262;
  float _264;
  float _268;
  int _271;
  int _278;
  int _279;
  int _289;
  float _296;
  float _297;
  float _298;
  uint2 _304;
  uint _319;
  int _321;
  float _329;
  float _330;
  float _332;
  float _333;
  float _334;
  float _348;
  float _349;
  float _350;
  float _351;
  float _353;
  float _354;
  float _355;
  float _356;
  float _359;
  float _360;
  float _362;
  float _363;
  float _372;
  float _373;
  float _387;
  float _395;
  uint _404;
  uint _405;
  uint4 _407;
  float4 _410;
  float _428;
  float _429;
  float _430;
  float _432;
  float _433;
  float _434;
  float _435;
  float _438;
  float _439;
  float _442;
  float _443;
  float _447;
  float _449;
  float _450;
  float _451;
  float _452;
  float _454;
  float _457;
  float _458;
  float _459;
  float _460;
  float _469;
  float _473;
  float _477;
  float _479;
  int _493;
  int _496;
  float _503;
  float _504;
  int _507;
  int _510;
  float _517;
  float _518;
  int _521;
  float _528;
  float _529;
  float _535;
  float _536;
  float _537;
  float _544;
  float _548;
  float _555;
  float _556;
  float _557;
  uint _558;
  float _560;
  float _573;
  bool _574;
  float _577;
  float _579;
  float _580;
  float _603;
  float _604;
  float _605;
  float _607;
  float _608;
  float _609;
  float _611;
  float _612;
  float _613;
  float _629;
  float _630;
  float _631;
  float _632;
  float _633;
  float _640;
  float _641;
  float _642;
  float _661;
  float _662;
  float _663;
  float _664;
  float _665;
  float _666;
  float _667;
  float _668;
  float _669;
  float _715;
  float _716;
  float _717;
  float _718;
  float _719;
  float _720;
  float _721;
  float _723;
  int _725;
  float _729;
  float _738;
  float _739;
  float _740;
  float _741;
  float _747;
  float _750;
  float _757;
  float _758;
  float _759;
  float _788;
  float _813;
  float _814;
  float _815;
  float _834;
  float _835;
  float _836;
  float _837;
  float _840;
  float _842;
  float _846;
  float _847;
  float _848;
  float _849;
  float _851;
  float _854;
  float _874;
  float _875;
  float _879;
  float _883;
  float _884;
  float _885;
  float _886;
  float _888;
  float _889;
  float _890;
  float _892;
  float _893;
  float _894;
  float _896;
  float _897;
  float _898;
  float _911;
  float _916;
  float _935;
  float _936;
  float _940;
  float _948;
  float _982;
  float _983;
  float _987;
  float _1004;
  float _1005;
  float _1006;
  int __loop_jump_target = -1;
  _30 = _materialIndex;
  _33 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _43 = (pow(_33.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _44 = (pow(_33.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _45 = (pow(_33.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _70 = exp2(log2(max(0.0f, (_43 + -0.8359375f)) / (18.851562f - (_43 * 18.6875f))) * 6.277395f) * 10000.0f;
  _71 = exp2(log2(max(0.0f, (_44 + -0.8359375f)) / (18.851562f - (_44 * 18.6875f))) * 6.277395f) * 10000.0f;
  _72 = exp2(log2(max(0.0f, (_45 + -0.8359375f)) / (18.851562f - (_45 * 18.6875f))) * 6.277395f) * 10000.0f;
  _78 = (TEXCOORD.x * 2.0f) + -1.0f;
  _79 = TEXCOORD.y * 2.0f;
  _80 = 1.0f - _79;
  _81 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
  _83 = _invViewProj[3].x;
  _85 = _invViewProj[3].y;
  _87 = _invViewProj[3].z;
  _89 = _invViewProj[3].w;
  _93 = mad(_87, _81, mad(_85, _80, (_83 * _78))) + _89;
  _94 = WaveReadLaneFirst(_30);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _101 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_94 < (uint)170000), _94, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._radius;
  _102 = WaveReadLaneFirst(_101);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  _103 = WaveReadLaneFirst(_30);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _110 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_103 < (uint)170000), _103, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._memoryReadProgress;
  _111 = WaveReadLaneFirst(_110);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  _114 = saturate(1.0f - _111) * _102;
  if (!(!(_114 >= 0.001f))) {
    _117 = _invViewProj[2].w;
    _118 = _invViewProj[2].z;
    _119 = _invViewProj[2].y;
    _120 = _invViewProj[2].x;
    _126 = _invViewProj[1].w;
    _127 = _invViewProj[1].z;
    _128 = _invViewProj[1].y;
    _129 = _invViewProj[1].x;
    _135 = _invViewProj[0].w;
    _136 = _invViewProj[0].z;
    _137 = _invViewProj[0].y;
    _138 = _invViewProj[0].x;
    _144 = WaveReadLaneFirst(_30);
    // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
    _151 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_144 < (uint)170000), _144, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._squareSize;
    _152 = WaveReadLaneFirst(_151);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
    _153 = _152 * ((mad(_136, _81, mad(_137, _80, (_138 * _78))) + _135) / _93);
    _154 = _152 * ((mad(_127, _81, mad(_128, _80, (_129 * _78))) + _126) / _93);
    _155 = _152 * ((mad(_118, _81, mad(_119, _80, (_120 * _78))) + _117) / _93);
    _156 = floor(_153);
    _157 = floor(_154);
    _158 = floor(_155);
    _160 = 10.0f;
    _161 = 0.0f;
    _162 = 0.0f;
    _163 = 0.0f;
    _164 = -1;
    while(true) {
      _169 = _160;
      _170 = _161;
      _171 = _162;
      _172 = _163;
      _173 = -1;
      while(true) {
        _178 = _169;
        _179 = _170;
        _180 = _171;
        _181 = _172;
        _182 = -1;
        while(true) {
          _183 = (float)((int)(_182));
          _184 = (float)((int)(_173));
          _185 = (float)((int)(_164));
          _189 = sin(_183 + _156);
          _190 = sin(_184 + _157);
          _191 = sin(_185 + _158);
          _205 = _time.x;
          _206 = _205 * 0.2f;
          _213 = sin(_206 * frac(sin(dot(float3(_189, _190, _191), float3(12.989f, 78.233f, 37.719f))) * 143758.55f)) + _183;
          _214 = sin(_206 * frac(sin(dot(float3(_189, _190, _191), float3(39.346f, 11.135f, 83.155f))) * 143758.55f)) + _184;
          _215 = sin(_206 * frac(sin(dot(float3(_189, _190, _191), float3(73.156f, 52.235f, 9.151f))) * 143758.55f)) + _185;
          _226 = max(abs((_156 - _153) + _213), max(abs((_157 - _154) + _214), abs((_158 - _155) + _215)));
          _227 = (_226 < _178);
          _228 = select(_227, _226, _178);
          _229 = select(_227, _213, _179);
          _230 = select(_227, _214, _180);
          _231 = select(_227, _215, _181);
          _232 = (int)(_182) + (int)(1);
          if (!(_232 == 2)) {
            _178 = _228;
            _179 = _229;
            _180 = _230;
            _181 = _231;
            _182 = _232;
            continue;
          }
          break;
          break;
        }
        _175 = (int)(_173) + (int)(1);
        if (!(_175 == 2)) {
          _169 = _228;
          _170 = _229;
          _171 = _230;
          _172 = _231;
          _173 = _175;
          continue;
        }
        break;
        break;
      }
      _166 = (int)(_164) + (int)(1);
      if (!(_166 == 2)) {
        _160 = _228;
        _161 = _229;
        _162 = _230;
        _163 = _231;
        _164 = _166;
        continue;
      }
      break;
      break;
    }
    _242 = _mainPosition.x;
    _243 = _mainPosition.y;
    _244 = _mainPosition.z;
    _245 = ((_229 + _156) / _152) - _242;
    _246 = ((_230 + _157) / _152) - _243;
    _247 = ((_231 + _158) / _152) - _244;
    // [sem: expr_sat]
    _259 = saturate((_228 + 1.0f) - ((1.0f - ((1.0f / max(1e-05f, _114)) * sqrt(dot(float3(_245, _246, _247), float3(_245, _246, _247))))) * 1.4705882f));
  } else {
    _259 = 1.0f;  // [sem: expr_sat]
  }
  _261 = _srcTargetSizeAndInv.x;
  _262 = _srcTargetSizeAndInv.y;
  _264 = 4.0f / (_261 / _262);
  _268 = _time.x;
  _271 = WaveReadLaneFirst(_30);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _278 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_271 < (uint)170000), _271, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._noiseTex;
  _279 = WaveReadLaneFirst(_278);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  _289 = WaveReadLaneFirst(_30);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _296 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_289 < (uint)170000), _289, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._memoryReadProgress;
  _297 = WaveReadLaneFirst(_296);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  _298 = _297 * ((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_279 < (uint)65000), _279, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_264 * TEXCOORD.x), ((_268 * 0.15f) + (_264 * TEXCOORD.y)))))).y) + -0.3f);
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_304.x, _304.y);
  // [sem: _3__36__0__0__g_CustomRenderPassValue_load]
  _319 = __3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_304.x))))))) + 0.5f) * ((_298 * 0.001f) + TEXCOORD.x))), ((int)((((float)((int)((int)((float)((int)((int)(_304.y))))))) + 0.5f) * ((_298 * 0.01f) + TEXCOORD.y))), 0));
  _321 = _319.x & 255;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _329 = (((float)((uint)((uint)((uint)((uint)(_319.x)) >> 20)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _330 = (((float)((uint)((uint)(((uint)((uint)(_319.x)) >> 8) & 4095)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _332 = 1.0f - abs(_329);
  _333 = abs(_330);
  _334 = _332 - _333;
  if (!(_334 >= 0.0f)) {
    _345 = (select((_329 >= 0.0f), 1.0f, -1.0f) * (1.0f - _333));
    _346 = (select((_330 >= 0.0f), 1.0f, -1.0f) * _332);
  } else {
    _345 = _329;
    _346 = _330;
  }
  _348 = rsqrt(dot(float3(_345, _346, _334), float3(_345, _346, _334)));  // [sem: invLength]
  _349 = _348 * _345;
  _350 = _348 * _346;
  _351 = _348 * _334;
  _353 = rsqrt(dot(float3(_349, _350, _351), float3(_349, _350, _351)));  // [sem: invLength]
  _354 = _353 * _349;
  _355 = _353 * _350;
  _356 = _353 * _351;
  _359 = (_298 * 0.0005f) + TEXCOORD.x;
  _360 = (_298 * 0.005f) + TEXCOORD.y;
  _362 = _customRenderPassSizeInvSize.x;
  _363 = _customRenderPassSizeInvSize.y;
  _372 = _bufferSizeAndInvSize.x;
  _373 = _bufferSizeAndInvSize.y;
  _387 = _nearFarProj.x;
  // [sem: expr_sat]
  _395 = saturate(ceil(((_387 / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)((uint)((_372 * _359) + -0.5f))), ((int)((uint)((_373 * _360) + -0.5f))), 0)))).x) & 16777215)))) * 5.960465e-08f))) + 0.1f) - (_387 / max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_362 * _359)), ((int)(_363 * _360)), 0)))).x)))));
  _404 = (uint)((_372 * ((_298 * 0.00025f) + TEXCOORD.x)) + -0.5f);
  _405 = (uint)((_373 * ((_298 * 0.0025f) + TEXCOORD.y)) + -0.5f);
  _407 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_404, _405, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
  _410 = __3__36__0__0__g_gbufferNormal.Load(int3(_404, _405, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _428 = (saturate(_410.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _429 = (saturate(_410.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _430 = (saturate(_410.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _432 = rsqrt(dot(float3(_428, _429, _430), float3(_428, _429, _430)));  // [sem: invLength]
  _433 = _432 * _428;
  _434 = _432 * _429;
  _435 = _430 * _432;
  _438 = (((float)((uint)((uint)(((uint)((uint)(_407.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _439 = (((float)((uint)((uint)(_407.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _442 = (_438 + _439) * 0.5f;
  _443 = (_438 - _439) * 0.5f;
  _447 = (1.0f - abs(_442)) - abs(_443);
  _449 = rsqrt(dot(float3(_442, _443, _447), float3(_442, _443, _447)));  // [sem: invLength]
  _450 = _449 * _442;
  _451 = _449 * _443;
  _452 = _449 * _447;
  _454 = select((_435 >= 0.0f), 1.0f, -1.0f);
  _457 = -0.0f - (1.0f / (_454 + _435));
  _458 = _434 * _457;
  _459 = _458 * _433;
  _460 = _454 * _433;
  _469 = mad(_452, _433, mad(_451, _459, ((((_460 * _433) * _457) + 1.0f) * _450)));
  _473 = mad(_452, _434, mad(_451, (_454 + (_458 * _434)), ((_450 * _454) * _459)));
  _477 = mad(_452, _435, mad(_451, (-0.0f - _434), (-0.0f - (_460 * _450))));
  _479 = rsqrt(dot(float3(_469, _473, _477), float3(_469, _473, _477)));  // [sem: invLength]
  _493 = _renderPassMemory;
  [branch]
  if (_321 == _493) {
    _496 = WaveReadLaneFirst(_30);
    // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
    _503 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_496 < (uint)170000), _496, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._memoryOpacity;
    _504 = WaveReadLaneFirst(_503);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
    _520 = _504;
  } else {
    _507 = _renderPassEnemyBoss;
    if (_321 == _507) {
      _510 = WaveReadLaneFirst(_30);
      // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
      _517 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_510 < (uint)170000), _510, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._enemyBossOpacity;
      _518 = WaveReadLaneFirst(_517);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
      _520 = _518;
    } else {
      _520 = 1.0f;
    }
  }
  _521 = WaveReadLaneFirst(_30);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _528 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_521 < (uint)170000), _521, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._memoryReadProgress;
  _529 = WaveReadLaneFirst(_528);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  _535 = _viewDir.x;
  _536 = _viewDir.y;
  _537 = _viewDir.z;
  _544 = (saturate((_529 * 100.0f) + -99.0f) * _520) * exp2(log2(1.0f - abs(dot(float3(((((_479 * _469) - _354) * _395) + _354), ((((_479 * _473) - _355) * _395) + _355), ((((_479 * _477) - _356) * _395) + _356)), float3(_535, _536, _537)))) * 2.5f);
  _548 = select((!(_395 == 0.0f)), _544, ((_544 * 0.06f) + 0.007f));
  _555 = ((_548 - _70) * _259) + _70;
  _556 = ((_548 - _71) * _259) + _71;
  _557 = ((_548 - _72) * _259) + _72;
  _558 = (uint)(SV_Position.y);
  _560 = _etcParams.y;
  if (_560 == 1.0f) {
    _571 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _558, 0)))).x) & 127)))) + 0.5f);
  } else {
    _571 = _259;
  }
  _573 = _localToneMappingParams.w;
  _574 = (_573 > 0.0f);
  if (_574) {
    _577 = _exposure0.x;
    _579 = _userImageAdjust.z;
    _580 = _579 * _577;
    _603 = _slopeParams.x;
    _604 = _slopeParams.y;
    _605 = _slopeParams.z;
    _607 = _offsetParams.x;
    _608 = _offsetParams.y;
    _609 = _offsetParams.z;
    _611 = _powerParams.x;
    _612 = _powerParams.y;
    _613 = _powerParams.z;
    _629 = exp2(log2(max(0.0f, (((_580 * max(0.0f, (((_555 * 1.70505f) - (_556 * 0.62179f)) - (_557 * 0.08326f)))) * _603) + _607))) * _611);
    _630 = exp2(log2(max(0.0f, (((max(0.0f, (((_556 * 1.1408f) - (_555 * 0.13026f)) - (_557 * 0.01055f))) * _580) * _604) + _608))) * _612);
    _631 = exp2(log2(max(0.0f, (((max(0.0f, (((_555 * -0.024f) - (_556 * 0.12897f)) + (_557 * 1.15297f))) * _580) * _605) + _609))) * _613);
    _632 = _powerParams.w;
    _633 = dot(float3(_629, _630, _631), float3(0.212671f, 0.71516f, 0.072169f));
    _640 = ((_629 - _633) * _632) + _633;
    _641 = ((_630 - _633) * _632) + _633;
    _642 = ((_631 - _633) * _632) + _633;
    _661 = min(max(log2(mad(_642, 0.079223745f, mad(_641, 0.0784336f, (_640 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _662 = min(max(log2(mad(_642, 0.07916613f, mad(_641, 0.87846863f, (_640 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _663 = min(max(log2(mad(_642, 0.879143f, mad(_641, 0.0784336f, (_640 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _664 = _661 * 0.060606062f;
    _665 = _662 * 0.060606062f;
    _666 = _663 * 0.060606062f;
    _667 = _664 * _664;
    _668 = _665 * _665;
    _669 = _666 * _666;
    _715 = min(0.0f, (-0.0f - (((_661 * 0.0072181816f) + ((_667 * 0.4298f) + (((_667 * _667) * ((31.96f - (_661 * 2.4327273f)) + (_667 * 15.5f))) - ((_661 * 0.41624245f) * _667)))) + -0.00232f)));
    _716 = min(0.0f, (-0.0f - (((_662 * 0.0072181816f) + ((_668 * 0.4298f) + (((_668 * _668) * ((31.96f - (_662 * 2.4327273f)) + (_668 * 15.5f))) - ((_662 * 0.41624245f) * _668)))) + -0.00232f)));
    _717 = min(0.0f, (-0.0f - (((_663 * 0.0072181816f) + ((_669 * 0.4298f) + (((_669 * _669) * ((31.96f - (_663 * 2.4327273f)) + (_669 * 15.5f))) - ((_663 * 0.41624245f) * _669)))) + -0.00232f)));
    _718 = -0.0f - _715;
    _719 = -0.0f - _716;
    _720 = -0.0f - _717;
    _721 = dot(float3(_718, _719, _720), float3(0.2126f, 0.7152f, 0.0722f));
    _723 = _exposure2.x;
    _725 = _nightToneParm;
    if (_725 == 1) {
      _729 = _time.w;
      _738 = exp2(exp2(log2(abs((_729 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _739 = -0.79999995f / _738;
      _740 = -1.2f / _738;
      _741 = 0.20000005f / _738;
      _747 = saturate((_723 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _750 = saturate((_723 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _757 = (_739 + 1.4f) + (_750 * (-0.39999998f - _739));
      _758 = (_740 + 1.6f) + (_750 * (-0.6f - _740));
      _759 = (_741 + 0.9f) + (_750 * (0.5f - _741));
      _776 = (lerp(_758, 1.2f, _747));  // [sem: blended]
      _777 = (lerp(_757, 1.0f, _747));  // [sem: blended]
      _778 = (lerp(_759, 1.4f, _747));  // [sem: blended]
    } else {
      _776 = ((saturate((_723 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _777 = 1.0f;  // [sem: blended]
      _778 = 1.4f;  // [sem: blended]
    }
    _788 = 1.0f - _776;
    _813 = ((exp2(log2(((saturate((_715 * _715) * _718) * _788) + _776) * _718) * _777) - _721) * _778) + _721;
    _814 = ((exp2(log2(((saturate((_716 * _716) * _719) * _788) + _776) * _719) * _777) - _721) * _778) + _721;
    _815 = ((exp2(log2(((saturate((_717 * _717) * _720) * _788) + _776) * _720) * _777) - _721) * _778) + _721;
    _834 = saturate(exp2(log2(mad(_815, -0.09902974f, mad(_814, -0.09802088f, (_813 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _835 = saturate(exp2(log2(mad(_815, -0.098961174f, mad(_814, 1.1519032f, (_813 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _836 = saturate(exp2(log2(mad(_815, 1.1510737f, mad(_814, -0.09804345f, (_813 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _837 = _etcParams.z;
    if (_837 == 0.0f) {
      _840 = _etcParams.w;
      _842 = 1.0f - abs(_840);
      _846 = saturate(_840);  // [sem: _840_sat]
      _847 = (_842 * _834) + _846;
      _848 = (_842 * _835) + _846;
      _849 = (_842 * _836) + _846;
      _851 = _colorGradingParams.w;
      if (_851 > 0.0f) {
        _854 = saturate(_851);  // [sem: _851_sat]
        _871 = (((max(0.0f, (1.0f - _847)) - _847) * _854) + _847);
        _872 = (((max(0.0f, (1.0f - _848)) - _848) * _854) + _848);
        _873 = (((max(0.0f, (1.0f - _849)) - _849) * _854) + _849);
      } else {
        _871 = _847;
        _872 = _848;
        _873 = _849;
      }
      _874 = _userImageAdjust.x;
      _875 = _userImageAdjust.y;
      _879 = _875 + 1.0f;
      _883 = _874 + 0.5f;
      _884 = ((_871 + -0.5f) * _879) + _883;
      _885 = ((_872 + -0.5f) * _879) + _883;
      _886 = ((_873 + -0.5f) * _879) + _883;
      _888 = _colorBlind0.x;
      _889 = _colorBlind0.y;
      _890 = _colorBlind0.z;
      _892 = _colorBlind1.x;
      _893 = _colorBlind1.y;
      _894 = _colorBlind1.z;
      _896 = _colorBlind2.x;
      _897 = _colorBlind2.y;
      _898 = _colorBlind2.z;
      _911 = _userImageAdjust.w;
      _916 = 2.2f / ((min(max(_911, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _927 = exp2(log2(saturate(mad(_890, _886, mad(_889, _885, (_888 * _884))))) * _916);
      _928 = exp2(log2(saturate(mad(_894, _886, mad(_893, _885, (_892 * _884))))) * _916);
      _929 = exp2(log2(saturate(mad(_898, _886, mad(_897, _885, (_896 * _884))))) * _916);
    } else {
      _927 = _834;
      _928 = _835;
      _929 = _836;
    }
  } else {
    _927 = _555;
    _928 = _556;
    _929 = _557;
  }
  if (_560 > 1.0f) {
    _935 = abs(_78);
    _936 = abs(_79 + -1.0f);
    _940 = saturate(1.0f - (dot(float2(_935, _936), float2(_935, _936)) * saturate(_560 + -1.0f)));  // [sem: expr_sat]
    _945 = (_940 * _927);
    _946 = (_940 * _928);
    _947 = (_940 * _929);
  } else {
    _945 = _927;
    _946 = _928;
    _947 = _929;
  }
  _948 = _etcParams.z;
  if (and(_574, (_948 > 0.0f))) {
    _977 = select((_945 <= 0.0031308f), (_945 * 12.92f), (((pow(_945, 0.41666666f)) * 1.055f) + -0.055f));
    _978 = select((_946 <= 0.0031308f), (_946 * 12.92f), (((pow(_946, 0.41666666f)) * 1.055f) + -0.055f));
    _979 = select((_947 <= 0.0031308f), (_947 * 12.92f), (((pow(_947, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _977 = _945;
    _978 = _946;
    _979 = _947;
  }
  if (!(!(_560 >= 1.0f))) {
    _982 = _viewDir.w;
    _983 = (float)((uint)((uint)(_558)));
    if (!(_983 < _982)) {
      _987 = _screenSizeAndInvSize.y;
      if (!(_983 >= (_987 - _982))) {
        _992 = _977;
        _993 = _978;
        _994 = _979;
      } else {
        _992 = 0.0f;
        _993 = 0.0f;
        _994 = 0.0f;
      }
    } else {
      _992 = 0.0f;
      _993 = 0.0f;
      _994 = 0.0f;
    }
  } else {
    _992 = _977;
    _993 = _978;
    _994 = _979;
  }
  _1004 = exp2(log2(_992 * 0.0001f) * 0.15930176f);
  _1005 = exp2(log2(_993 * 0.0001f) * 0.15930176f);
  _1006 = exp2(log2(_994 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_1004 * 18.6875f) + 1.0f)) * ((_1004 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_1005 * 18.6875f) + 1.0f)) * ((_1005 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_1006 * 18.6875f) + 1.0f)) * ((_1006 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _571;
  return SV_Target;
}
