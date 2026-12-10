struct PostProcessInteraction_CDStruct {
  uint _lineTex;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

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

struct BindlessParameters_PostProcessInteraction_CD {
  PostProcessInteraction_CDStruct BindlessParameters_PostProcessInteraction_CD;
};

typedef BindlessParameters_PostProcessInteraction_CD BindlessParameters_PostProcessInteraction_CD_t;
ConstantBuffer<BindlessParameters_PostProcessInteraction_CD_t> BindlessParameters_PostProcessInteraction_CD[] : register(b0, space100);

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
  uint2 _28;
  int _45;
  float4 _48;
  float _58;
  float _59;
  float _60;
  float _82;
  float _83;
  float _84;
  float _85;
  float _86;
  float _87;
  int _89;
  float _139;
  float _140;
  float _560;
  float _561;
  float _562;
  float _576;
  float _781;
  float _782;
  float _783;
  float _876;
  float _877;
  float _878;
  float _932;
  float _933;
  float _934;
  float _953;
  float _954;
  float _955;
  float _985;
  float _986;
  float _987;
  float _1001;
  float _1002;
  float _1003;
  int _94;
  int _97;
  int _104;
  int _105;
  float _119;
  float _123;
  float _124;
  int _142;
  float _146;
  float _147;
  float _151;
  float _152;
  int _156;
  float4 _158;
  float _160;
  float _161;
  float _167;
  float _169;
  float _170;
  float _172;
  float _173;
  float _174;
  float _175;
  float _177;
  float _178;
  float _179;
  float _180;
  float _182;
  float _183;
  float _184;
  float _185;
  float _187;
  float _188;
  float _189;
  float _190;
  float _206;
  float _210;
  float _216;
  float _217;
  float _233;
  float _237;
  float _238;
  int _241;
  float _246;
  float _248;
  float _249;
  float _250;
  float _254;
  float _258;
  float _262;
  float _265;
  float _269;
  float _275;
  float _276;
  float _288;
  float _292;
  float _293;
  float _294;
  float _295;
  float _296;
  float _297;
  float _300;
  float _303;
  float _306;
  float _308;
  float _309;
  float _310;
  float _311;
  float _313;
  float _314;
  float _315;
  float _320;
  float _334;
  float _336;
  float _340;
  float _343;
  float _351;
  float _352;
  float _357;
  float _358;
  float _360;
  float _366;
  float _367;
  float _375;
  float _376;
  float _377;
  float _385;
  float _386;
  int _404;
  float _408;
  float _409;
  uint _414;
  uint _415;
  uint4 _417;
  float4 _420;
  float _438;
  float _439;
  float _440;
  float _442;
  float _443;
  float _444;
  float _445;
  float _448;
  float _449;
  float _452;
  float _453;
  float _457;
  float _459;
  float _460;
  float _461;
  float _462;
  float _464;
  float _467;
  float _468;
  float _469;
  float _470;
  float _479;
  float _483;
  float _487;
  float _489;
  float _490;
  float _491;
  float _492;
  float _494;
  float _495;
  float _496;
  float _501;
  float _515;
  float _517;
  float _518;
  float _525;
  float _528;
  float _539;
  float _544;
  float _545;
  float _552;
  uint _563;
  float _565;
  float _578;
  bool _579;
  float _582;
  float _584;
  float _585;
  float _608;
  float _609;
  float _610;
  float _612;
  float _613;
  float _614;
  float _616;
  float _617;
  float _618;
  float _634;
  float _635;
  float _636;
  float _637;
  float _638;
  float _645;
  float _646;
  float _647;
  float _666;
  float _667;
  float _668;
  float _669;
  float _670;
  float _671;
  float _672;
  float _673;
  float _674;
  float _720;
  float _721;
  float _722;
  float _723;
  float _724;
  float _725;
  float _726;
  float _728;
  int _730;
  float _734;
  float _743;
  float _744;
  float _745;
  float _746;
  float _752;
  float _755;
  float _762;
  float _763;
  float _764;
  float _793;
  float _818;
  float _819;
  float _820;
  float _839;
  float _840;
  float _841;
  float _842;
  float _845;
  float _847;
  float _851;
  float _852;
  float _853;
  float _854;
  float _856;
  float _859;
  float _879;
  float _880;
  float _884;
  float _888;
  float _889;
  float _890;
  float _891;
  float _893;
  float _894;
  float _895;
  float _897;
  float _898;
  float _899;
  float _901;
  float _902;
  float _903;
  float _916;
  float _921;
  float _943;
  float _944;
  float _948;
  float _956;
  float _991;
  float _992;
  float _996;
  float _1013;
  float _1014;
  float _1015;
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_28.x, _28.y);
  _45 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_28.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_28.y))))))) + 0.5f) * TEXCOORD.y)), 0)))).x) & 255;
  _48 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _58 = (pow(_48.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _59 = (pow(_48.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _60 = (pow(_48.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _82 = exp2(log2(max(0.0f, (_58 + -0.8359375f)) / (18.851562f - (_58 * 18.6875f))) * 6.277395f);
  _83 = exp2(log2(max(0.0f, (_59 + -0.8359375f)) / (18.851562f - (_59 * 18.6875f))) * 6.277395f);
  _84 = exp2(log2(max(0.0f, (_60 + -0.8359375f)) / (18.851562f - (_60 * 18.6875f))) * 6.277395f);
  _85 = _82 * 10000.0f;
  _86 = _83 * 10000.0f;
  _87 = _84 * 10000.0f;
  _89 = _renderPassInteraction;
  if (_45 == _89) {
    _94 = _materialIndex;
    _97 = WaveReadLaneFirst(_94);
    // [sem: bindlessParameters_PostProcessInteraction_CD_load]
    _104 = BindlessParameters_PostProcessInteraction_CD[((int)((uint)((uint)(select(((uint)_97 < (uint)170000), _97, 0))) + (uint)(0)))].BindlessParameters_PostProcessInteraction_CD._lineTex;
    _105 = WaveReadLaneFirst(_104);  // [sem: bindlessParameters_PostProcessInteraction_CD_load_derived]
    _119 = _nearFarProj.x;
    _123 = _customRenderPassSizeInvSize.x;
    _124 = _customRenderPassSizeInvSize.y;
    _139 = (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_105 < (uint)65000), _105, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((TEXCOORD.x * 50.0f), (TEXCOORD.y * 50.0f))))).x);
    // [sem: expr_sat]
    _140 = saturate(ceil(((_119 / max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x))) + 0.05f) - (_119 / max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_123 * TEXCOORD.x)), ((int)(_124 * TEXCOORD.y)), 0)))).x)))));
  } else {
    _139 = 0.0f;
    _140 = 0.0f;  // [sem: expr_sat]
  }
  _142 = _renderPassInteraction;
  if (_45 == _142) {
    _146 = _srcTargetSizeAndInv.x;
    _147 = _srcTargetSizeAndInv.y;
    _151 = _customRenderPassSizeInvSize.x;
    _152 = _customRenderPassSizeInvSize.y;
    _156 = (int)(_152 * TEXCOORD.y);
    _158 = __3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_151 * (TEXCOORD.x - (0.1f / _146)))), _156, 0));  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load]
    _160 = 2.2f / _146;
    _161 = TEXCOORD.x - _160;
    _167 = (_161 * 2.0f) + -1.0f;
    _169 = 1.0f - (TEXCOORD.y * 2.0f);
    _170 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_161 * _151)), _156, 0)))).x));
    _172 = _invViewProj[0].x;
    _173 = _invViewProj[1].x;
    _174 = _invViewProj[2].x;
    _175 = _invViewProj[3].x;
    _177 = _invViewProj[0].y;
    _178 = _invViewProj[1].y;
    _179 = _invViewProj[2].y;
    _180 = _invViewProj[3].y;
    _182 = _invViewProj[0].z;
    _183 = _invViewProj[1].z;
    _184 = _invViewProj[2].z;
    _185 = _invViewProj[3].z;
    _187 = _invViewProj[0].w;
    _188 = _invViewProj[1].w;
    _189 = _invViewProj[2].w;
    _190 = _invViewProj[3].w;
    _206 = mad(_185, _170, mad(_180, _169, (_175 * _167))) + _190;
    _210 = _160 + TEXCOORD.x;
    _216 = (_210 * 2.0f) + -1.0f;
    _217 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_210 * _151)), _156, 0)))).x));
    _233 = mad(_185, _217, mad(_180, _169, (_175 * _216))) + _190;
    _237 = 2.2f / _147;
    _238 = TEXCOORD.y - _237;
    _241 = (int)(_151 * TEXCOORD.x);
    _246 = (TEXCOORD.x * 2.0f) + -1.0f;
    _248 = 1.0f - (_238 * 2.0f);
    _249 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(_241, ((int)(_238 * _152)), 0)))).x));
    _250 = _172 * _246;
    _254 = _173 * _246;
    _258 = _174 * _246;
    _262 = _175 * _246;
    _265 = mad(_185, _249, mad(_180, _248, _262)) + _190;
    _269 = _237 + TEXCOORD.y;
    _275 = 1.0f - (_269 * 2.0f);
    _276 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(_241, ((int)(_269 * _152)), 0)))).x));
    _288 = mad(_185, _276, mad(_180, _275, _262)) + _190;
    _292 = ((mad(_182, _276, mad(_177, _275, _250)) + _187) / _288) - ((mad(_182, _249, mad(_177, _248, _250)) + _187) / _265);
    _293 = ((mad(_183, _276, mad(_178, _275, _254)) + _188) / _288) - ((mad(_183, _249, mad(_178, _248, _254)) + _188) / _265);
    _294 = ((mad(_184, _276, mad(_179, _275, _258)) + _189) / _288) - ((mad(_184, _249, mad(_179, _248, _258)) + _189) / _265);
    _295 = ((mad(_182, _217, mad(_177, _169, (_172 * _216))) + _187) / _233) - ((mad(_182, _170, mad(_177, _169, (_172 * _167))) + _187) / _206);
    _296 = ((mad(_183, _217, mad(_178, _169, (_173 * _216))) + _188) / _233) - ((mad(_183, _170, mad(_178, _169, (_173 * _167))) + _188) / _206);
    _297 = ((mad(_184, _217, mad(_179, _169, (_174 * _216))) + _189) / _233) - ((mad(_184, _170, mad(_179, _169, (_174 * _167))) + _189) / _206);
    _300 = (_294 * _296) - (_293 * _297);
    _303 = (_292 * _297) - (_294 * _295);
    _306 = (_293 * _295) - (_292 * _296);
    _308 = rsqrt(dot(float3(_300, _303, _306), float3(_300, _303, _306)));  // [sem: invLength]
    _309 = _300 * _308;
    _310 = _303 * _308;
    _311 = _306 * _308;
    _313 = _viewDir.x;
    _314 = _viewDir.y;
    _315 = _viewDir.z;
    _320 = saturate(dot(float3(_309, _310, _311), float3((-0.0f - _313), (-0.0f - _314), (-0.0f - _315))));  // [sem: expr_sat]
    _334 = _time.x;
    _336 = frac(_334 * 0.4f);
    _340 = abs((1.999f - _320) - (_336 * 2.5f));
    _343 = saturate(1.0f - (_340 * 5.0f));  // [sem: expr_sat]
    // [sem: expr_sat]
    _351 = saturate((saturate(((2.0f - _320) * _139) + exp2(log2(1.0f - _320) * 4.0f)) * _158.x) * (_343 - (_343 * _336)));
    _352 = _351 * _140;
    _357 = _exposure2.x;
    _358 = _158.x * 50.0f;  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load_derived]
    _360 = saturate(_358 * _358);  // [sem: expr_sat]
    _366 = saturate(1.0f - (_340 * 1.25f)) * _360;
    _367 = _366 * 20.0f;
    _375 = (_357 * 5000.0f) * (lerp(_352, _351, 2.0f));
    _376 = (_360 - (_360 * _140)) * _357;
    _377 = _376 * 2.0f;
    _385 = (_376 * 8.0f) * saturate(exp2(log2(1.0f - abs(dot(float3(_309, _310, _311), float3(_313, _314, _315)))) * 2.5f));
    _386 = _367 + 10000.0f;
    _560 = ((((_375 - (_366 * _85)) + _385) + (_386 * _82)) + ((1.0f - (_367 * _82)) * _377));
    _561 = ((((_375 - (_366 * _86)) + _385) + (_386 * _83)) + ((1.0f - (_367 * _83)) * _377));
    _562 = ((((_375 - (_366 * _87)) + _385) + (_386 * _84)) + ((1.0f - (_367 * _84)) * _377));
  } else {
    _404 = _renderPassDetectObjective;
    if (_45 == _404) {
      _408 = _bufferSizeAndInvSize.x;
      _409 = _bufferSizeAndInvSize.y;
      _414 = (uint)((_408 * TEXCOORD.x) + -0.5f);
      _415 = (uint)((_409 * TEXCOORD.y) + -0.5f);
      _417 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_414, _415, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
      _420 = __3__36__0__0__g_gbufferNormal.Load(int3(_414, _415, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
      _438 = (saturate(_420.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
      _439 = (saturate(_420.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
      _440 = (saturate(_420.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
      _442 = rsqrt(dot(float3(_438, _439, _440), float3(_438, _439, _440)));  // [sem: invLength]
      _443 = _442 * _438;
      _444 = _442 * _439;
      _445 = _440 * _442;
      _448 = (((float)((uint)((uint)(((uint)((uint)(_417.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
      _449 = (((float)((uint)((uint)(_417.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
      _452 = (_448 + _449) * 0.5f;
      _453 = (_448 - _449) * 0.5f;
      _457 = (1.0f - abs(_452)) - abs(_453);
      _459 = rsqrt(dot(float3(_452, _453, _457), float3(_452, _453, _457)));  // [sem: invLength]
      _460 = _459 * _452;
      _461 = _459 * _453;
      _462 = _459 * _457;
      _464 = select((_445 >= 0.0f), 1.0f, -1.0f);
      _467 = -0.0f - (1.0f / (_464 + _445));
      _468 = _444 * _467;
      _469 = _468 * _443;
      _470 = _464 * _443;
      _479 = mad(_462, _443, mad(_461, _469, ((((_470 * _443) * _467) + 1.0f) * _460)));
      _483 = mad(_462, _444, mad(_461, (_464 + (_468 * _444)), ((_460 * _464) * _469)));
      _487 = mad(_462, _445, mad(_461, (-0.0f - _444), (-0.0f - (_470 * _460))));
      _489 = rsqrt(dot(float3(_479, _483, _487), float3(_479, _483, _487)));  // [sem: invLength]
      _490 = _489 * _479;
      _491 = _489 * _483;
      _492 = _489 * _487;
      _494 = _viewDir.x;
      _495 = _viewDir.y;
      _496 = _viewDir.z;
      _501 = saturate(dot(float3(_490, _491, _492), float3((-0.0f - _494), (-0.0f - _495), (-0.0f - _496))));  // [sem: expr_sat]
      _515 = _time.x;
      _517 = _interactionTime;
      _518 = _515 - _517;
      _525 = abs((1.999f - _501) - ((pow(_518, 0.5f)) * 2.25f));
      _528 = saturate(1.0f - (_525 * 40.0f));  // [sem: expr_sat]
      _539 = _exposure2.x;
      _544 = (saturate(exp2(log2(1.0f - abs(dot(float3(_490, _491, _492), float3(_494, _495, _496)))) * 0.8f)) * _140) * saturate(1.0f - (_525 * 3.3333333f));
      _545 = _539 * 25.0f;
      _552 = _545 * saturate((saturate(((2.0f - _501) * _139) + exp2(log2(1.0f - _501) * 4.0f)) * _140) * (_528 - ((_518 * 0.9f) * _528)));
      _560 = ((_552 + _85) + ((_545 - _85) * _544));
      _561 = ((_552 + _86) + ((_545 - _86) * _544));
      _562 = ((_552 + _87) + ((_545 - _87) * _544));
    } else {
      _560 = _85;
      _561 = _86;
      _562 = _87;
    }
  }
  _563 = (uint)(SV_Position.y);
  _565 = _etcParams.y;
  if (_565 == 1.0f) {
    _576 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _563, 0)))).x) & 127)))) + 0.5f);
  } else {
    _576 = 1.0f;
  }
  _578 = _localToneMappingParams.w;
  _579 = (_578 > 0.0f);
  if (_579) {
    _582 = _exposure0.x;
    _584 = _userImageAdjust.z;
    _585 = _584 * _582;
    _608 = _slopeParams.x;
    _609 = _slopeParams.y;
    _610 = _slopeParams.z;
    _612 = _offsetParams.x;
    _613 = _offsetParams.y;
    _614 = _offsetParams.z;
    _616 = _powerParams.x;
    _617 = _powerParams.y;
    _618 = _powerParams.z;
    _634 = exp2(log2(max(0.0f, (((_585 * max(0.0f, (((_560 * 1.70505f) - (_561 * 0.62179f)) - (_562 * 0.08326f)))) * _608) + _612))) * _616);
    _635 = exp2(log2(max(0.0f, (((max(0.0f, (((_561 * 1.1408f) - (_560 * 0.13026f)) - (_562 * 0.01055f))) * _585) * _609) + _613))) * _617);
    _636 = exp2(log2(max(0.0f, (((max(0.0f, (((_560 * -0.024f) - (_561 * 0.12897f)) + (_562 * 1.15297f))) * _585) * _610) + _614))) * _618);
    _637 = _powerParams.w;
    _638 = dot(float3(_634, _635, _636), float3(0.212671f, 0.71516f, 0.072169f));
    _645 = ((_634 - _638) * _637) + _638;
    _646 = ((_635 - _638) * _637) + _638;
    _647 = ((_636 - _638) * _637) + _638;
    _666 = min(max(log2(mad(_647, 0.079223745f, mad(_646, 0.0784336f, (_645 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _667 = min(max(log2(mad(_647, 0.07916613f, mad(_646, 0.87846863f, (_645 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _668 = min(max(log2(mad(_647, 0.879143f, mad(_646, 0.0784336f, (_645 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _669 = _666 * 0.060606062f;
    _670 = _667 * 0.060606062f;
    _671 = _668 * 0.060606062f;
    _672 = _669 * _669;
    _673 = _670 * _670;
    _674 = _671 * _671;
    _720 = min(0.0f, (-0.0f - (((_666 * 0.0072181816f) + ((_672 * 0.4298f) + (((_672 * _672) * ((31.96f - (_666 * 2.4327273f)) + (_672 * 15.5f))) - ((_666 * 0.41624245f) * _672)))) + -0.00232f)));
    _721 = min(0.0f, (-0.0f - (((_667 * 0.0072181816f) + ((_673 * 0.4298f) + (((_673 * _673) * ((31.96f - (_667 * 2.4327273f)) + (_673 * 15.5f))) - ((_667 * 0.41624245f) * _673)))) + -0.00232f)));
    _722 = min(0.0f, (-0.0f - (((_668 * 0.0072181816f) + ((_674 * 0.4298f) + (((_674 * _674) * ((31.96f - (_668 * 2.4327273f)) + (_674 * 15.5f))) - ((_668 * 0.41624245f) * _674)))) + -0.00232f)));
    _723 = -0.0f - _720;
    _724 = -0.0f - _721;
    _725 = -0.0f - _722;
    _726 = dot(float3(_723, _724, _725), float3(0.2126f, 0.7152f, 0.0722f));
    _728 = _exposure2.x;
    _730 = _nightToneParm;
    if (_730 == 1) {
      _734 = _time.w;
      _743 = exp2(exp2(log2(abs((_734 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _744 = -0.79999995f / _743;
      _745 = -1.2f / _743;
      _746 = 0.20000005f / _743;
      _752 = saturate((_728 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _755 = saturate((_728 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _762 = (_744 + 1.4f) + (_755 * (-0.39999998f - _744));
      _763 = (_745 + 1.6f) + (_755 * (-0.6f - _745));
      _764 = (_746 + 0.9f) + (_755 * (0.5f - _746));
      _781 = (lerp(_763, 1.2f, _752));  // [sem: blended]
      _782 = (lerp(_762, 1.0f, _752));  // [sem: blended]
      _783 = (lerp(_764, 1.4f, _752));  // [sem: blended]
    } else {
      _781 = ((saturate((_728 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _782 = 1.0f;  // [sem: blended]
      _783 = 1.4f;  // [sem: blended]
    }
    _793 = 1.0f - _781;
    _818 = ((exp2(log2(((saturate((_720 * _720) * _723) * _793) + _781) * _723) * _782) - _726) * _783) + _726;
    _819 = ((exp2(log2(((saturate((_721 * _721) * _724) * _793) + _781) * _724) * _782) - _726) * _783) + _726;
    _820 = ((exp2(log2(((saturate((_722 * _722) * _725) * _793) + _781) * _725) * _782) - _726) * _783) + _726;
    _839 = saturate(exp2(log2(mad(_820, -0.09902974f, mad(_819, -0.09802088f, (_818 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _840 = saturate(exp2(log2(mad(_820, -0.098961174f, mad(_819, 1.1519032f, (_818 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _841 = saturate(exp2(log2(mad(_820, 1.1510737f, mad(_819, -0.09804345f, (_818 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _842 = _etcParams.z;
    if (_842 == 0.0f) {
      _845 = _etcParams.w;
      _847 = 1.0f - abs(_845);
      _851 = saturate(_845);  // [sem: _845_sat]
      _852 = (_847 * _839) + _851;
      _853 = (_847 * _840) + _851;
      _854 = (_847 * _841) + _851;
      _856 = _colorGradingParams.w;
      if (_856 > 0.0f) {
        _859 = saturate(_856);  // [sem: _856_sat]
        _876 = (((max(0.0f, (1.0f - _852)) - _852) * _859) + _852);
        _877 = (((max(0.0f, (1.0f - _853)) - _853) * _859) + _853);
        _878 = (((max(0.0f, (1.0f - _854)) - _854) * _859) + _854);
      } else {
        _876 = _852;
        _877 = _853;
        _878 = _854;
      }
      _879 = _userImageAdjust.x;
      _880 = _userImageAdjust.y;
      _884 = _880 + 1.0f;
      _888 = _879 + 0.5f;
      _889 = ((_876 + -0.5f) * _884) + _888;
      _890 = ((_877 + -0.5f) * _884) + _888;
      _891 = ((_878 + -0.5f) * _884) + _888;
      _893 = _colorBlind0.x;
      _894 = _colorBlind0.y;
      _895 = _colorBlind0.z;
      _897 = _colorBlind1.x;
      _898 = _colorBlind1.y;
      _899 = _colorBlind1.z;
      _901 = _colorBlind2.x;
      _902 = _colorBlind2.y;
      _903 = _colorBlind2.z;
      _916 = _userImageAdjust.w;
      _921 = 2.2f / ((min(max(_916, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _932 = exp2(log2(saturate(mad(_895, _891, mad(_894, _890, (_893 * _889))))) * _921);
      _933 = exp2(log2(saturate(mad(_899, _891, mad(_898, _890, (_897 * _889))))) * _921);
      _934 = exp2(log2(saturate(mad(_903, _891, mad(_902, _890, (_901 * _889))))) * _921);
    } else {
      _932 = _839;
      _933 = _840;
      _934 = _841;
    }
  } else {
    _932 = _560;
    _933 = _561;
    _934 = _562;
  }
  if (_565 > 1.0f) {
    _943 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _944 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _948 = saturate(1.0f - (dot(float2(_943, _944), float2(_943, _944)) * saturate(_565 + -1.0f)));  // [sem: expr_sat]
    _953 = (_948 * _932);
    _954 = (_948 * _933);
    _955 = (_948 * _934);
  } else {
    _953 = _932;
    _954 = _933;
    _955 = _934;
  }
  _956 = _etcParams.z;
  if (and(_579, (_956 > 0.0f))) {
    _985 = select((_953 <= 0.0031308f), (_953 * 12.92f), (((pow(_953, 0.41666666f)) * 1.055f) + -0.055f));
    _986 = select((_954 <= 0.0031308f), (_954 * 12.92f), (((pow(_954, 0.41666666f)) * 1.055f) + -0.055f));
    _987 = select((_955 <= 0.0031308f), (_955 * 12.92f), (((pow(_955, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _985 = _953;
    _986 = _954;
    _987 = _955;
  }
  if (!(!(_565 >= 1.0f))) {
    _991 = _viewDir.w;
    _992 = (float)((uint)((uint)(_563)));
    if (!(_992 < _991)) {
      _996 = _screenSizeAndInvSize.y;
      if (!(_992 >= (_996 - _991))) {
        _1001 = _985;
        _1002 = _986;
        _1003 = _987;
      } else {
        _1001 = 0.0f;
        _1002 = 0.0f;
        _1003 = 0.0f;
      }
    } else {
      _1001 = 0.0f;
      _1002 = 0.0f;
      _1003 = 0.0f;
    }
  } else {
    _1001 = _985;
    _1002 = _986;
    _1003 = _987;
  }
  _1013 = exp2(log2(_1001 * 0.0001f) * 0.15930176f);
  _1014 = exp2(log2(_1002 * 0.0001f) * 0.15930176f);
  _1015 = exp2(log2(_1003 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_1013 * 18.6875f) + 1.0f)) * ((_1013 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_1014 * 18.6875f) + 1.0f)) * ((_1014 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_1015 * 18.6875f) + 1.0f)) * ((_1015 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _576;
  return SV_Target;
}
