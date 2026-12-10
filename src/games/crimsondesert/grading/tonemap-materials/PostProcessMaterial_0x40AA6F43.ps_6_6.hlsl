struct PostProcessRematchLoading_CDStruct {
  float _loadingRatio;
  float _loadingRadius;
  uint _loadingEdgeColor;
  uint _loadingInnerColor;
  uint _noiseTex;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

Texture2D<uint4> __3__36__0__0__g_gbufferBaseColor : register(t53, space36);

Texture2D<float4> __3__36__0__0__g_gbufferNormal : register(t54, space36);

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

struct BindlessParameters_PostProcessRematchLoading_CD {
  PostProcessRematchLoading_CDStruct BindlessParameters_PostProcessRematchLoading_CD;
};

typedef BindlessParameters_PostProcessRematchLoading_CD BindlessParameters_PostProcessRematchLoading_CD_t;
ConstantBuffer<BindlessParameters_PostProcessRematchLoading_CD_t> BindlessParameters_PostProcessRematchLoading_CD[] : register(b0, space100);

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
  float4 _30;
  float _35;
  float _36;
  float _37;
  float _39;
  float _41;
  float _43;
  float _44;
  float _45;
  float _46;
  float _48;
  float _49;
  float _50;
  float _51;
  float _53;
  float _54;
  float _55;
  float _56;
  float _58;
  float _59;
  float _60;
  float _61;
  float _77;
  int _81;
  float _88;
  float _89;
  int _90;
  float _97;
  float _98;
  float _100;
  float _101;
  float _102;
  float _103;
  float _105;
  float _106;
  float _107;
  float _111;
  float _114;
  float _122;
  float _123;
  float _130;
  float _135;
  float _137;
  float _138;
  float _139;
  float _141;
  float _142;
  uint _147;
  uint _148;
  uint4 _150;
  float4 _153;
  float _171;
  float _172;
  float _173;
  float _175;
  float _176;
  float _177;
  float _178;
  float _181;
  float _182;
  float _185;
  float _186;
  float _190;
  float _192;
  float _193;
  float _194;
  float _195;
  float _197;
  float _200;
  float _201;
  float _202;
  float _203;
  float _212;
  float _216;
  float _220;
  float _222;
  float _237;
  float _239;
  float _243;
  float _245;
  float _246;
  float _247;
  float _248;
  float _250;
  float _251;
  float _252;
  float _253;
  float _255;
  float _256;
  float _257;
  float _258;
  float _260;
  float _261;
  float _262;
  float _263;
  float _279;
  float _280;
  float _281;
  float _282;
  float _284;
  float _285;
  float _287;
  float _289;
  bool _292;
  bool _293;
  bool _294;
  bool _295;
  int _309;
  int _316;
  int _317;
  float4 _324;
  float _330;
  float _331;
  float _340;
  float _341;
  float _342;
  float _343;
  float _344;
  float _345;
  float _354;
  float _358;
  float _359;
  float _360;
  float _366;
  float _373;
  float _379;
  float _382;
  float _385;
  float _388;
  int _397;
  int _404;
  int _405;
  float _408;
  float _411;
  float _413;
  float _438;
  float _439;
  float _440;
  float _443;
  float _447;
  float _448;
  float _449;
  float _460;
  float _461;
  float _560;
  float _561;
  float _562;
  float _601;
  float _806;
  float _807;
  float _808;
  float _901;
  float _902;
  float _903;
  float _957;
  float _958;
  float _959;
  float _975;
  float _976;
  float _977;
  float _1007;
  float _1008;
  float _1009;
  float _1023;
  float _1024;
  float _1025;
  int _476;
  int _483;
  int _484;
  float _487;
  float _490;
  float _492;
  float _517;
  float _518;
  float _519;
  float _526;
  float _527;
  float _528;
  float _539;
  float _544;
  float _545;
  float _555;
  float _565;
  float _566;
  float _585;
  float _586;
  float _587;
  uint _588;
  float _590;
  float _603;
  bool _604;
  float _607;
  float _609;
  float _610;
  float _633;
  float _634;
  float _635;
  float _637;
  float _638;
  float _639;
  float _641;
  float _642;
  float _643;
  float _659;
  float _660;
  float _661;
  float _662;
  float _663;
  float _670;
  float _671;
  float _672;
  float _691;
  float _692;
  float _693;
  float _694;
  float _695;
  float _696;
  float _697;
  float _698;
  float _699;
  float _745;
  float _746;
  float _747;
  float _748;
  float _749;
  float _750;
  float _751;
  float _753;
  int _755;
  float _759;
  float _768;
  float _769;
  float _770;
  float _771;
  float _777;
  float _780;
  float _787;
  float _788;
  float _789;
  float _818;
  float _843;
  float _844;
  float _845;
  float _864;
  float _865;
  float _866;
  float _867;
  float _870;
  float _872;
  float _876;
  float _877;
  float _878;
  float _879;
  float _881;
  float _884;
  float _904;
  float _905;
  float _909;
  float _913;
  float _914;
  float _915;
  float _916;
  float _918;
  float _919;
  float _920;
  float _922;
  float _923;
  float _924;
  float _926;
  float _927;
  float _928;
  float _941;
  float _946;
  float _965;
  float _966;
  float _970;
  float _978;
  float _1013;
  float _1014;
  float _1018;
  _27 = _materialIndex;
  _30 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _35 = (TEXCOORD.x * 2.0f) + -1.0f;
  _36 = TEXCOORD.y * 2.0f;
  _37 = 1.0f - _36;
  _39 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_depth_sample]
  _41 = max(1e-07f, _39.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
  _43 = _invViewProj[0].x;
  _44 = _invViewProj[1].x;
  _45 = _invViewProj[2].x;
  _46 = _invViewProj[3].x;
  _48 = _invViewProj[0].y;
  _49 = _invViewProj[1].y;
  _50 = _invViewProj[2].y;
  _51 = _invViewProj[3].y;
  _53 = _invViewProj[0].z;
  _54 = _invViewProj[1].z;
  _55 = _invViewProj[2].z;
  _56 = _invViewProj[3].z;
  _58 = _invViewProj[0].w;
  _59 = _invViewProj[1].w;
  _60 = _invViewProj[2].w;
  _61 = _invViewProj[3].w;
  _77 = mad(_56, _41, mad(_51, _37, (_46 * _35))) + _61;
  _81 = WaveReadLaneFirst(_27);
  // [sem: bindlessParameters_PostProcessRematchLoading_CD_load]
  _88 = BindlessParameters_PostProcessRematchLoading_CD[((int)((uint)((uint)(select(((uint)_81 < (uint)170000), _81, 0))) + (uint)(0)))].BindlessParameters_PostProcessRematchLoading_CD._loadingRatio;
  _89 = WaveReadLaneFirst(_88);  // [sem: bindlessParameters_PostProcessRematchLoading_CD_load_derived]
  _90 = WaveReadLaneFirst(_27);
  // [sem: bindlessParameters_PostProcessRematchLoading_CD_load]
  _97 = BindlessParameters_PostProcessRematchLoading_CD[((int)((uint)((uint)(select(((uint)_90 < (uint)170000), _90, 0))) + (uint)(0)))].BindlessParameters_PostProcessRematchLoading_CD._loadingRadius;
  _98 = WaveReadLaneFirst(_97);  // [sem: bindlessParameters_PostProcessRematchLoading_CD_load_derived]
  _100 = _destTargetSizAndInv.z;
  _101 = _destTargetSizAndInv.w;
  _102 = 0.2f / _100;
  _103 = 0.2f / _101;
  _105 = _103 * TEXCOORD.y;
  _106 = floor(_105);
  _107 = _106 * 0.5f;
  _111 = frac(abs(_107));
  _114 = select((_107 >= (-0.0f - _107)), _111, (-0.0f - _111)) + (_102 * TEXCOORD.x);
  _122 = frac(_114) + -0.5f;
  _123 = frac(_105) + -0.5f;
  _130 = saturate((sqrt((_123 * _123) + (_122 * _122)) + -0.3f) * 49.999973f);  // [sem: expr_sat]
  _135 = 1.0f - ((_130 * _130) * (3.0f - (_130 * 2.0f)));
  _137 = _viewDir.x;
  _138 = _viewDir.y;
  _139 = _viewDir.z;
  _141 = _bufferSizeAndInvSize.x;
  _142 = _bufferSizeAndInvSize.y;
  _147 = (uint)((_141 * ((floor(_114) + 0.5f) / _102)) + -0.5f);
  _148 = (uint)((_142 * ((_106 + 0.5f) / _103)) + -0.5f);
  _150 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_147, _148, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
  _153 = __3__36__0__0__g_gbufferNormal.Load(int3(_147, _148, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _171 = (saturate(_153.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _172 = (saturate(_153.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _173 = (saturate(_153.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _175 = rsqrt(dot(float3(_171, _172, _173), float3(_171, _172, _173)));  // [sem: invLength]
  _176 = _175 * _171;
  _177 = _175 * _172;
  _178 = _173 * _175;
  _181 = (((float)((uint)((uint)(((uint)((uint)(_150.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _182 = (((float)((uint)((uint)(_150.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _185 = (_181 + _182) * 0.5f;
  _186 = (_181 - _182) * 0.5f;
  _190 = (1.0f - abs(_185)) - abs(_186);
  _192 = rsqrt(dot(float3(_185, _186, _190), float3(_185, _186, _190)));  // [sem: invLength]
  _193 = _192 * _185;
  _194 = _192 * _186;
  _195 = _192 * _190;
  _197 = select((_178 >= 0.0f), 1.0f, -1.0f);
  _200 = -0.0f - (1.0f / (_197 + _178));
  _201 = _177 * _200;
  _202 = _201 * _176;
  _203 = _197 * _176;
  _212 = mad(_195, _176, mad(_194, _202, ((((_203 * _176) * _200) + 1.0f) * _193)));
  _216 = mad(_195, _177, mad(_194, (_197 + (_201 * _177)), ((_193 * _197) * _202)));
  _220 = mad(_195, _178, mad(_194, (-0.0f - _177), (-0.0f - (_203 * _193))));
  _222 = rsqrt(dot(float3(_212, _216, _220), float3(_212, _216, _220)));  // [sem: invLength]
  // [sem: expr_sat]
  _237 = saturate(exp2(log2(select(or((_39.x < 1e-07f), (_39.x == 1.0f)), 1.0f, (1.0f - abs(dot(float3((_222 * _212), (_222 * _216), (_222 * _220)), float3(_137, _138, _139)))))) * 4.0f) * 2.0f);
  _239 = _time.x;
  _243 = ((1.0f - TEXCOORD.y) * 2.0f) + -1.0f;
  _245 = _invViewProjRelative[0].x;
  _246 = _invViewProjRelative[1].x;
  _247 = _invViewProjRelative[2].x;
  _248 = _invViewProjRelative[3].x;
  _250 = _invViewProjRelative[0].y;
  _251 = _invViewProjRelative[1].y;
  _252 = _invViewProjRelative[2].y;
  _253 = _invViewProjRelative[3].y;
  _255 = _invViewProjRelative[0].z;
  _256 = _invViewProjRelative[1].z;
  _257 = _invViewProjRelative[2].z;
  _258 = _invViewProjRelative[3].z;
  _260 = _invViewProjRelative[0].w;
  _261 = _invViewProjRelative[1].w;
  _262 = _invViewProjRelative[2].w;
  _263 = _invViewProjRelative[3].w;
  _279 = (_263 + _258) + mad(_253, _243, (_248 * _35));
  _280 = ((mad(_250, _243, (_245 * _35)) + _255) + _260) / _279;
  _281 = ((_261 + _256) + mad(_251, _243, (_246 * _35))) / _279;
  _282 = ((_262 + _257) + mad(_252, _243, (_247 * _35))) / _279;
  _284 = rsqrt(dot(float3(_280, _281, _282), float3(_280, _281, _282)));  // [sem: invLength]
  _285 = _284 * _280;
  _287 = _284 * _282;
  _289 = atan(_287 / _285);
  _292 = (_285 < 0.0f);
  _293 = (_285 == 0.0f);
  _294 = (_287 >= 0.0f);
  _295 = (_287 < 0.0f);
  _309 = WaveReadLaneFirst(_27);
  // [sem: bindlessParameters_PostProcessRematchLoading_CD_load]
  _316 = BindlessParameters_PostProcessRematchLoading_CD[((int)((uint)((uint)(select(((uint)_309 < (uint)170000), _309, 0))) + (uint)(0)))].BindlessParameters_PostProcessRematchLoading_CD._noiseTex;
  _317 = WaveReadLaneFirst(_316);  // [sem: bindlessParameters_PostProcessRematchLoading_CD_load_derived]
  _324 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_317 < (uint)65000), _317, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(select(and(_293, _294), 7.5f, select(and(_293, _295), 2.5f, ((select(and(_292, _295), (_289 + -3.1415927f), select(and(_292, _294), (_289 + 3.1415927f), _289)) * 1.5915494f) + 5.0f))), ((acos(_284 * _281) * 0.9549296f) - (_239 * 0.05f))));
  _330 = (_324.x * 2.0f) + -0.99607843f;
  _331 = (_324.y * 2.0f) + -0.99607843f;
  _340 = _mainPosition.x;
  _341 = _mainPosition.y;
  _342 = _mainPosition.z;
  _343 = ((mad(_53, _41, mad(_48, _37, (_43 * _35))) + _58) / _77) - _340;
  _344 = ((mad(_54, _41, mad(_49, _37, (_44 * _35))) + _59) / _77) - _341;
  _345 = ((mad(_55, _41, mad(_50, _37, (_45 * _35))) + _60) / _77) - _342;
  _354 = min(max(sqrt(((_343 * _343) + (_344 * _344)) + (_345 * _345)), 1.0f), 10.0f) * saturate(_89 * 5.0f);
  _358 = (_354 * _330) + _343;
  _359 = (_354 * _331) + _344;
  _360 = (_354 * (sqrt(saturate(1.0f - dot(float2(_330, _331), float2(_330, _331)))) + -0.5f)) + _345;
  _366 = sqrt(((_358 * _358) + (_359 * _359)) + (_360 * _360));
  _373 = saturate((1.0f - saturate(_366 / max(0.001f, (_98 * _89)))) * 2.0f);  // [sem: expr_sat]
  _379 = (saturate((_89 * 10.0f) + -9.0f) * (1.0f - _373)) + _373;
  _382 = _time.x;
  _385 = frac((_366 * 0.03f) - (_382 * 0.8f));
  _388 = saturate((1.0f - _385) * 5.0f);  // [sem: expr_sat]
  _397 = WaveReadLaneFirst(_27);
  // [sem: bindlessParameters_PostProcessRematchLoading_CD_load]
  _404 = BindlessParameters_PostProcessRematchLoading_CD[((int)((uint)((uint)(select(((uint)_397 < (uint)170000), _397, 0))) + (uint)(0)))].BindlessParameters_PostProcessRematchLoading_CD._loadingInnerColor;
  _405 = WaveReadLaneFirst(_404);  // [sem: bindlessParameters_PostProcessRematchLoading_CD_load_derived]
  _408 = (float)((uint)((uint)(((uint)((uint)(_405)) >> 16) & 255)));
  _411 = (float)((uint)((uint)(((uint)((uint)(_405)) >> 8) & 255)));
  _413 = (float)((uint)((uint)(_405 & 255)));
  _438 = select(((_408 * 0.003921569f) < 0.04045f), (_408 * 0.000303527f), exp2(log2((_408 * 0.003717127f) + 0.052132703f) * 2.4f));
  _439 = select(((_411 * 0.003921569f) < 0.04045f), (_411 * 0.000303527f), exp2(log2((_411 * 0.003717127f) + 0.052132703f) * 2.4f));
  _440 = select(((_413 * 0.003921569f) < 0.04045f), (_413 * 0.000303527f), exp2(log2((_413 * 0.003717127f) + 0.052132703f) * 2.4f));
  _443 = (pow(_388, 4.0f));
  _447 = (1.0f - _438) * _324.x;
  _448 = (1.0f - _439) * _324.y;
  _449 = (1.0f - _440) * _324.z;
  _460 = _exposure0.x;
  _461 = max(0.001f, _460);
  if (and((_379 > 0.0f), (_379 < 1.0f))) {
    _476 = WaveReadLaneFirst(_27);
    // [sem: bindlessParameters_PostProcessRematchLoading_CD_load]
    _483 = BindlessParameters_PostProcessRematchLoading_CD[((int)((uint)((uint)(select(((uint)_476 < (uint)170000), _476, 0))) + (uint)(0)))].BindlessParameters_PostProcessRematchLoading_CD._loadingEdgeColor;
    _484 = WaveReadLaneFirst(_483);  // [sem: bindlessParameters_PostProcessRematchLoading_CD_load_derived]
    _487 = (float)((uint)((uint)(((uint)((uint)(_484)) >> 16) & 255)));
    _490 = (float)((uint)((uint)(((uint)((uint)(_484)) >> 8) & 255)));
    _492 = (float)((uint)((uint)(_484 & 255)));
    _517 = select(((_487 * 0.003921569f) < 0.04045f), (_487 * 0.000303527f), exp2(log2((_487 * 0.003717127f) + 0.052132703f) * 2.4f));
    _518 = select(((_490 * 0.003921569f) < 0.04045f), (_490 * 0.000303527f), exp2(log2((_490 * 0.003717127f) + 0.052132703f) * 2.4f));
    _519 = select(((_492 * 0.003921569f) < 0.04045f), (_492 * 0.000303527f), exp2(log2((_492 * 0.003717127f) + 0.052132703f) * 2.4f));
    _526 = _517 * 10.0f;
    _527 = _518 * 10.0f;
    _528 = _519 * 10.0f;
    _539 = (_324.x * _324.y) * _324.z;
    _544 = _exposure0.x;
    _545 = max(0.001f, _544);
    _555 = saturate((1.0f - abs((_379 * 2.0f) + -1.0f)) * 4.0f) * _135;
    _560 = (_555 * (((((((1.0f - _517) * _324.x) - _526) * _237) + _526) * _539) / _545));
    _561 = (_555 * (((((((1.0f - _518) * _324.y) - _527) * _237) + _527) * _539) / _545));
    _562 = (_555 * (((((((1.0f - _519) * _324.z) - _528) * _237) + _528) * _539) / _545));
  } else {
    _560 = _30.x;
    _561 = _30.y;
    _562 = _30.z;
  }
  _565 = ((1.0f - _379) * _89) + _379;
  _566 = (((((((_89 * _89) * _89) * _135) * _237) * _379) * exp2(log2((_385 * 1.25f) * _388) * 9.0f)) * (1.0f - saturate(_366 * 0.001f))) + 0.001f;
  _585 = (((_560 - _30.x) + (((((lerp(_447, _438, _443)) / _461) * _566) - _560) * _565)) * _379) + _30.x;
  _586 = (((_561 - _30.y) + (((((lerp(_448, _439, _443)) / _461) * _566) - _561) * _565)) * _379) + _30.y;
  _587 = (((_562 - _30.z) + (((((lerp(_449, _440, _443)) / _461) * _566) - _562) * _565)) * _379) + _30.z;
  _588 = (uint)(SV_Position.y);
  _590 = _etcParams.y;
  if (_590 == 1.0f) {
    _601 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _588, 0)))).x) & 127)))) + 0.5f);
  } else {
    _601 = 1.0f;
  }
  _603 = _localToneMappingParams.w;
  _604 = (_603 > 0.0f);
  if (_604) {
    _607 = _exposure0.x;
    _609 = _userImageAdjust.z;
    _610 = _609 * _607;
    _633 = _slopeParams.x;
    _634 = _slopeParams.y;
    _635 = _slopeParams.z;
    _637 = _offsetParams.x;
    _638 = _offsetParams.y;
    _639 = _offsetParams.z;
    _641 = _powerParams.x;
    _642 = _powerParams.y;
    _643 = _powerParams.z;
    _659 = exp2(log2(max(0.0f, (((_610 * max(0.0f, (((_585 * 1.70505f) - (_586 * 0.62179f)) - (_587 * 0.08326f)))) * _633) + _637))) * _641);
    _660 = exp2(log2(max(0.0f, (((max(0.0f, (((_586 * 1.1408f) - (_585 * 0.13026f)) - (_587 * 0.01055f))) * _610) * _634) + _638))) * _642);
    _661 = exp2(log2(max(0.0f, (((max(0.0f, (((_585 * -0.024f) - (_586 * 0.12897f)) + (_587 * 1.15297f))) * _610) * _635) + _639))) * _643);
    _662 = _powerParams.w;
    _663 = dot(float3(_659, _660, _661), float3(0.212671f, 0.71516f, 0.072169f));
    _670 = ((_659 - _663) * _662) + _663;
    _671 = ((_660 - _663) * _662) + _663;
    _672 = ((_661 - _663) * _662) + _663;
    _691 = min(max(log2(mad(_672, 0.079223745f, mad(_671, 0.0784336f, (_670 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _692 = min(max(log2(mad(_672, 0.07916613f, mad(_671, 0.87846863f, (_670 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _693 = min(max(log2(mad(_672, 0.879143f, mad(_671, 0.0784336f, (_670 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _694 = _691 * 0.060606062f;
    _695 = _692 * 0.060606062f;
    _696 = _693 * 0.060606062f;
    _697 = _694 * _694;
    _698 = _695 * _695;
    _699 = _696 * _696;
    _745 = min(0.0f, (-0.0f - (((_691 * 0.0072181816f) + ((_697 * 0.4298f) + (((_697 * _697) * ((31.96f - (_691 * 2.4327273f)) + (_697 * 15.5f))) - ((_691 * 0.41624245f) * _697)))) + -0.00232f)));
    _746 = min(0.0f, (-0.0f - (((_692 * 0.0072181816f) + ((_698 * 0.4298f) + (((_698 * _698) * ((31.96f - (_692 * 2.4327273f)) + (_698 * 15.5f))) - ((_692 * 0.41624245f) * _698)))) + -0.00232f)));
    _747 = min(0.0f, (-0.0f - (((_693 * 0.0072181816f) + ((_699 * 0.4298f) + (((_699 * _699) * ((31.96f - (_693 * 2.4327273f)) + (_699 * 15.5f))) - ((_693 * 0.41624245f) * _699)))) + -0.00232f)));
    _748 = -0.0f - _745;
    _749 = -0.0f - _746;
    _750 = -0.0f - _747;
    _751 = dot(float3(_748, _749, _750), float3(0.2126f, 0.7152f, 0.0722f));
    _753 = _exposure2.x;
    _755 = _nightToneParm;
    if (_755 == 1) {
      _759 = _time.w;
      _768 = exp2(exp2(log2(abs((_759 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _769 = -0.79999995f / _768;
      _770 = -1.2f / _768;
      _771 = 0.20000005f / _768;
      _777 = saturate((_753 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _780 = saturate((_753 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _787 = (_769 + 1.4f) + (_780 * (-0.39999998f - _769));
      _788 = (_770 + 1.6f) + (_780 * (-0.6f - _770));
      _789 = (_771 + 0.9f) + (_780 * (0.5f - _771));
      _806 = (lerp(_788, 1.2f, _777));  // [sem: blended]
      _807 = (lerp(_787, 1.0f, _777));  // [sem: blended]
      _808 = (lerp(_789, 1.4f, _777));  // [sem: blended]
    } else {
      _806 = ((saturate((_753 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _807 = 1.0f;  // [sem: blended]
      _808 = 1.4f;  // [sem: blended]
    }
    _818 = 1.0f - _806;
    _843 = ((exp2(log2(((saturate((_745 * _745) * _748) * _818) + _806) * _748) * _807) - _751) * _808) + _751;
    _844 = ((exp2(log2(((saturate((_746 * _746) * _749) * _818) + _806) * _749) * _807) - _751) * _808) + _751;
    _845 = ((exp2(log2(((saturate((_747 * _747) * _750) * _818) + _806) * _750) * _807) - _751) * _808) + _751;
    _864 = saturate(exp2(log2(mad(_845, -0.09902974f, mad(_844, -0.09802088f, (_843 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _865 = saturate(exp2(log2(mad(_845, -0.098961174f, mad(_844, 1.1519032f, (_843 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _866 = saturate(exp2(log2(mad(_845, 1.1510737f, mad(_844, -0.09804345f, (_843 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _867 = _etcParams.z;
    if (_867 == 0.0f) {
      _870 = _etcParams.w;
      _872 = 1.0f - abs(_870);
      _876 = saturate(_870);  // [sem: _870_sat]
      _877 = (_872 * _864) + _876;
      _878 = (_872 * _865) + _876;
      _879 = (_872 * _866) + _876;
      _881 = _colorGradingParams.w;
      if (_881 > 0.0f) {
        _884 = saturate(_881);  // [sem: _881_sat]
        _901 = (((max(0.0f, (1.0f - _877)) - _877) * _884) + _877);
        _902 = (((max(0.0f, (1.0f - _878)) - _878) * _884) + _878);
        _903 = (((max(0.0f, (1.0f - _879)) - _879) * _884) + _879);
      } else {
        _901 = _877;
        _902 = _878;
        _903 = _879;
      }
      _904 = _userImageAdjust.x;
      _905 = _userImageAdjust.y;
      _909 = _905 + 1.0f;
      _913 = _904 + 0.5f;
      _914 = ((_901 + -0.5f) * _909) + _913;
      _915 = ((_902 + -0.5f) * _909) + _913;
      _916 = ((_903 + -0.5f) * _909) + _913;
      _918 = _colorBlind0.x;
      _919 = _colorBlind0.y;
      _920 = _colorBlind0.z;
      _922 = _colorBlind1.x;
      _923 = _colorBlind1.y;
      _924 = _colorBlind1.z;
      _926 = _colorBlind2.x;
      _927 = _colorBlind2.y;
      _928 = _colorBlind2.z;
      _941 = _userImageAdjust.w;
      _946 = 2.2f / ((min(max(_941, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _957 = exp2(log2(saturate(mad(_920, _916, mad(_919, _915, (_918 * _914))))) * _946);
      _958 = exp2(log2(saturate(mad(_924, _916, mad(_923, _915, (_922 * _914))))) * _946);
      _959 = exp2(log2(saturate(mad(_928, _916, mad(_927, _915, (_926 * _914))))) * _946);
    } else {
      _957 = _864;
      _958 = _865;
      _959 = _866;
    }
  } else {
    _957 = _585;
    _958 = _586;
    _959 = _587;
  }
  if (_590 > 1.0f) {
    _965 = abs(_35);
    _966 = abs(_36 + -1.0f);
    _970 = saturate(1.0f - (dot(float2(_965, _966), float2(_965, _966)) * saturate(_590 + -1.0f)));  // [sem: expr_sat]
    _975 = (_970 * _957);
    _976 = (_970 * _958);
    _977 = (_970 * _959);
  } else {
    _975 = _957;
    _976 = _958;
    _977 = _959;
  }
  _978 = _etcParams.z;
  if (and(_604, (_978 > 0.0f))) {
    _1007 = select((_975 <= 0.0031308f), (_975 * 12.92f), (((pow(_975, 0.41666666f)) * 1.055f) + -0.055f));
    _1008 = select((_976 <= 0.0031308f), (_976 * 12.92f), (((pow(_976, 0.41666666f)) * 1.055f) + -0.055f));
    _1009 = select((_977 <= 0.0031308f), (_977 * 12.92f), (((pow(_977, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1007 = _975;
    _1008 = _976;
    _1009 = _977;
  }
  if (!(!(_590 >= 1.0f))) {
    _1013 = _viewDir.w;
    _1014 = (float)((uint)((uint)(_588)));
    if (!(_1014 < _1013)) {
      _1018 = _screenSizeAndInvSize.y;
      if (!(_1014 >= (_1018 - _1013))) {
        _1023 = _1007;
        _1024 = _1008;
        _1025 = _1009;
      } else {
        _1023 = 0.0f;
        _1024 = 0.0f;
        _1025 = 0.0f;
      }
    } else {
      _1023 = 0.0f;
      _1024 = 0.0f;
      _1025 = 0.0f;
    }
  } else {
    _1023 = _1007;
    _1024 = _1008;
    _1025 = _1009;
  }
  SV_Target.x = _1023;
  SV_Target.y = _1024;
  SV_Target.z = _1025;
  SV_Target.w = _601;
  return SV_Target;
}
