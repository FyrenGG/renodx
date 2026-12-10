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
  float _40;
  float _41;
  float _42;
  float _67;
  float _68;
  float _69;
  float _71;
  float _72;
  float _73;
  float _75;
  float _77;
  float _79;
  float _80;
  float _81;
  float _82;
  float _84;
  float _85;
  float _86;
  float _87;
  float _89;
  float _90;
  float _91;
  float _92;
  float _94;
  float _95;
  float _96;
  float _97;
  float _113;
  int _117;
  float _124;
  float _125;
  int _126;
  float _133;
  float _134;
  float _136;
  float _137;
  float _138;
  float _139;
  float _141;
  float _142;
  float _143;
  float _147;
  float _150;
  float _158;
  float _159;
  float _166;
  float _171;
  float _173;
  float _174;
  float _175;
  float _177;
  float _178;
  uint _183;
  uint _184;
  uint4 _186;
  float4 _189;
  float _207;
  float _208;
  float _209;
  float _211;
  float _212;
  float _213;
  float _214;
  float _217;
  float _218;
  float _221;
  float _222;
  float _226;
  float _228;
  float _229;
  float _230;
  float _231;
  float _233;
  float _236;
  float _237;
  float _238;
  float _239;
  float _248;
  float _252;
  float _256;
  float _258;
  float _273;
  float _275;
  float _279;
  float _281;
  float _282;
  float _283;
  float _284;
  float _286;
  float _287;
  float _288;
  float _289;
  float _291;
  float _292;
  float _293;
  float _294;
  float _296;
  float _297;
  float _298;
  float _299;
  float _315;
  float _316;
  float _317;
  float _318;
  float _320;
  float _321;
  float _323;
  float _325;
  bool _328;
  bool _329;
  bool _330;
  bool _331;
  int _345;
  int _352;
  int _353;
  float4 _360;
  float _366;
  float _367;
  float _376;
  float _377;
  float _378;
  float _379;
  float _380;
  float _381;
  float _390;
  float _394;
  float _395;
  float _396;
  float _402;
  float _409;
  float _415;
  float _418;
  float _421;
  float _424;
  int _433;
  int _440;
  int _441;
  float _444;
  float _447;
  float _449;
  float _474;
  float _475;
  float _476;
  float _479;
  float _483;
  float _484;
  float _485;
  float _496;
  float _497;
  float _596;
  float _597;
  float _598;
  float _637;
  float _842;
  float _843;
  float _844;
  float _937;
  float _938;
  float _939;
  float _993;
  float _994;
  float _995;
  float _1011;
  float _1012;
  float _1013;
  float _1043;
  float _1044;
  float _1045;
  float _1059;
  float _1060;
  float _1061;
  int _512;
  int _519;
  int _520;
  float _523;
  float _526;
  float _528;
  float _553;
  float _554;
  float _555;
  float _562;
  float _563;
  float _564;
  float _575;
  float _580;
  float _581;
  float _591;
  float _601;
  float _602;
  float _621;
  float _622;
  float _623;
  uint _624;
  float _626;
  float _639;
  bool _640;
  float _643;
  float _645;
  float _646;
  float _669;
  float _670;
  float _671;
  float _673;
  float _674;
  float _675;
  float _677;
  float _678;
  float _679;
  float _695;
  float _696;
  float _697;
  float _698;
  float _699;
  float _706;
  float _707;
  float _708;
  float _727;
  float _728;
  float _729;
  float _730;
  float _731;
  float _732;
  float _733;
  float _734;
  float _735;
  float _781;
  float _782;
  float _783;
  float _784;
  float _785;
  float _786;
  float _787;
  float _789;
  int _791;
  float _795;
  float _804;
  float _805;
  float _806;
  float _807;
  float _813;
  float _816;
  float _823;
  float _824;
  float _825;
  float _854;
  float _879;
  float _880;
  float _881;
  float _900;
  float _901;
  float _902;
  float _903;
  float _906;
  float _908;
  float _912;
  float _913;
  float _914;
  float _915;
  float _917;
  float _920;
  float _940;
  float _941;
  float _945;
  float _949;
  float _950;
  float _951;
  float _952;
  float _954;
  float _955;
  float _956;
  float _958;
  float _959;
  float _960;
  float _962;
  float _963;
  float _964;
  float _977;
  float _982;
  float _1001;
  float _1002;
  float _1006;
  float _1014;
  float _1049;
  float _1050;
  float _1054;
  float _1071;
  float _1072;
  float _1073;
  _27 = _materialIndex;
  _30 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _40 = (pow(_30.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _41 = (pow(_30.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _42 = (pow(_30.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _67 = exp2(log2(max(0.0f, (_40 + -0.8359375f)) / (18.851562f - (_40 * 18.6875f))) * 6.277395f) * 10000.0f;
  _68 = exp2(log2(max(0.0f, (_41 + -0.8359375f)) / (18.851562f - (_41 * 18.6875f))) * 6.277395f) * 10000.0f;
  _69 = exp2(log2(max(0.0f, (_42 + -0.8359375f)) / (18.851562f - (_42 * 18.6875f))) * 6.277395f) * 10000.0f;
  _71 = (TEXCOORD.x * 2.0f) + -1.0f;
  _72 = TEXCOORD.y * 2.0f;
  _73 = 1.0f - _72;
  _75 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_depth_sample]
  _77 = max(1e-07f, _75.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
  _79 = _invViewProj[0].x;
  _80 = _invViewProj[1].x;
  _81 = _invViewProj[2].x;
  _82 = _invViewProj[3].x;
  _84 = _invViewProj[0].y;
  _85 = _invViewProj[1].y;
  _86 = _invViewProj[2].y;
  _87 = _invViewProj[3].y;
  _89 = _invViewProj[0].z;
  _90 = _invViewProj[1].z;
  _91 = _invViewProj[2].z;
  _92 = _invViewProj[3].z;
  _94 = _invViewProj[0].w;
  _95 = _invViewProj[1].w;
  _96 = _invViewProj[2].w;
  _97 = _invViewProj[3].w;
  _113 = mad(_92, _77, mad(_87, _73, (_82 * _71))) + _97;
  _117 = WaveReadLaneFirst(_27);
  // [sem: bindlessParameters_PostProcessRematchLoading_CD_load]
  _124 = BindlessParameters_PostProcessRematchLoading_CD[((int)((uint)((uint)(select(((uint)_117 < (uint)170000), _117, 0))) + (uint)(0)))].BindlessParameters_PostProcessRematchLoading_CD._loadingRatio;
  _125 = WaveReadLaneFirst(_124);  // [sem: bindlessParameters_PostProcessRematchLoading_CD_load_derived]
  _126 = WaveReadLaneFirst(_27);
  // [sem: bindlessParameters_PostProcessRematchLoading_CD_load]
  _133 = BindlessParameters_PostProcessRematchLoading_CD[((int)((uint)((uint)(select(((uint)_126 < (uint)170000), _126, 0))) + (uint)(0)))].BindlessParameters_PostProcessRematchLoading_CD._loadingRadius;
  _134 = WaveReadLaneFirst(_133);  // [sem: bindlessParameters_PostProcessRematchLoading_CD_load_derived]
  _136 = _destTargetSizAndInv.z;
  _137 = _destTargetSizAndInv.w;
  _138 = 0.2f / _136;
  _139 = 0.2f / _137;
  _141 = _139 * TEXCOORD.y;
  _142 = floor(_141);
  _143 = _142 * 0.5f;
  _147 = frac(abs(_143));
  _150 = select((_143 >= (-0.0f - _143)), _147, (-0.0f - _147)) + (_138 * TEXCOORD.x);
  _158 = frac(_150) + -0.5f;
  _159 = frac(_141) + -0.5f;
  _166 = saturate((sqrt((_159 * _159) + (_158 * _158)) + -0.3f) * 49.999973f);  // [sem: expr_sat]
  _171 = 1.0f - ((_166 * _166) * (3.0f - (_166 * 2.0f)));
  _173 = _viewDir.x;
  _174 = _viewDir.y;
  _175 = _viewDir.z;
  _177 = _bufferSizeAndInvSize.x;
  _178 = _bufferSizeAndInvSize.y;
  _183 = (uint)((_177 * ((floor(_150) + 0.5f) / _138)) + -0.5f);
  _184 = (uint)((_178 * ((_142 + 0.5f) / _139)) + -0.5f);
  _186 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_183, _184, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
  _189 = __3__36__0__0__g_gbufferNormal.Load(int3(_183, _184, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _207 = (saturate(_189.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _208 = (saturate(_189.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _209 = (saturate(_189.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _211 = rsqrt(dot(float3(_207, _208, _209), float3(_207, _208, _209)));  // [sem: invLength]
  _212 = _211 * _207;
  _213 = _211 * _208;
  _214 = _209 * _211;
  _217 = (((float)((uint)((uint)(((uint)((uint)(_186.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _218 = (((float)((uint)((uint)(_186.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _221 = (_217 + _218) * 0.5f;
  _222 = (_217 - _218) * 0.5f;
  _226 = (1.0f - abs(_221)) - abs(_222);
  _228 = rsqrt(dot(float3(_221, _222, _226), float3(_221, _222, _226)));  // [sem: invLength]
  _229 = _228 * _221;
  _230 = _228 * _222;
  _231 = _228 * _226;
  _233 = select((_214 >= 0.0f), 1.0f, -1.0f);
  _236 = -0.0f - (1.0f / (_233 + _214));
  _237 = _213 * _236;
  _238 = _237 * _212;
  _239 = _233 * _212;
  _248 = mad(_231, _212, mad(_230, _238, ((((_239 * _212) * _236) + 1.0f) * _229)));
  _252 = mad(_231, _213, mad(_230, (_233 + (_237 * _213)), ((_229 * _233) * _238)));
  _256 = mad(_231, _214, mad(_230, (-0.0f - _213), (-0.0f - (_239 * _229))));
  _258 = rsqrt(dot(float3(_248, _252, _256), float3(_248, _252, _256)));  // [sem: invLength]
  // [sem: expr_sat]
  _273 = saturate(exp2(log2(select(or((_75.x < 1e-07f), (_75.x == 1.0f)), 1.0f, (1.0f - abs(dot(float3((_258 * _248), (_258 * _252), (_258 * _256)), float3(_173, _174, _175)))))) * 4.0f) * 2.0f);
  _275 = _time.x;
  _279 = ((1.0f - TEXCOORD.y) * 2.0f) + -1.0f;
  _281 = _invViewProjRelative[0].x;
  _282 = _invViewProjRelative[1].x;
  _283 = _invViewProjRelative[2].x;
  _284 = _invViewProjRelative[3].x;
  _286 = _invViewProjRelative[0].y;
  _287 = _invViewProjRelative[1].y;
  _288 = _invViewProjRelative[2].y;
  _289 = _invViewProjRelative[3].y;
  _291 = _invViewProjRelative[0].z;
  _292 = _invViewProjRelative[1].z;
  _293 = _invViewProjRelative[2].z;
  _294 = _invViewProjRelative[3].z;
  _296 = _invViewProjRelative[0].w;
  _297 = _invViewProjRelative[1].w;
  _298 = _invViewProjRelative[2].w;
  _299 = _invViewProjRelative[3].w;
  _315 = (_299 + _294) + mad(_289, _279, (_284 * _71));
  _316 = ((mad(_286, _279, (_281 * _71)) + _291) + _296) / _315;
  _317 = ((_297 + _292) + mad(_287, _279, (_282 * _71))) / _315;
  _318 = ((_298 + _293) + mad(_288, _279, (_283 * _71))) / _315;
  _320 = rsqrt(dot(float3(_316, _317, _318), float3(_316, _317, _318)));  // [sem: invLength]
  _321 = _320 * _316;
  _323 = _320 * _318;
  _325 = atan(_323 / _321);
  _328 = (_321 < 0.0f);
  _329 = (_321 == 0.0f);
  _330 = (_323 >= 0.0f);
  _331 = (_323 < 0.0f);
  _345 = WaveReadLaneFirst(_27);
  // [sem: bindlessParameters_PostProcessRematchLoading_CD_load]
  _352 = BindlessParameters_PostProcessRematchLoading_CD[((int)((uint)((uint)(select(((uint)_345 < (uint)170000), _345, 0))) + (uint)(0)))].BindlessParameters_PostProcessRematchLoading_CD._noiseTex;
  _353 = WaveReadLaneFirst(_352);  // [sem: bindlessParameters_PostProcessRematchLoading_CD_load_derived]
  _360 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_353 < (uint)65000), _353, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(select(and(_329, _330), 7.5f, select(and(_329, _331), 2.5f, ((select(and(_328, _331), (_325 + -3.1415927f), select(and(_328, _330), (_325 + 3.1415927f), _325)) * 1.5915494f) + 5.0f))), ((acos(_320 * _317) * 0.9549296f) - (_275 * 0.05f))));
  _366 = (_360.x * 2.0f) + -0.99607843f;
  _367 = (_360.y * 2.0f) + -0.99607843f;
  _376 = _mainPosition.x;
  _377 = _mainPosition.y;
  _378 = _mainPosition.z;
  _379 = ((mad(_89, _77, mad(_84, _73, (_79 * _71))) + _94) / _113) - _376;
  _380 = ((mad(_90, _77, mad(_85, _73, (_80 * _71))) + _95) / _113) - _377;
  _381 = ((mad(_91, _77, mad(_86, _73, (_81 * _71))) + _96) / _113) - _378;
  _390 = min(max(sqrt(((_379 * _379) + (_380 * _380)) + (_381 * _381)), 1.0f), 10.0f) * saturate(_125 * 5.0f);
  _394 = (_390 * _366) + _379;
  _395 = (_390 * _367) + _380;
  _396 = (_390 * (sqrt(saturate(1.0f - dot(float2(_366, _367), float2(_366, _367)))) + -0.5f)) + _381;
  _402 = sqrt(((_394 * _394) + (_395 * _395)) + (_396 * _396));
  _409 = saturate((1.0f - saturate(_402 / max(0.001f, (_134 * _125)))) * 2.0f);  // [sem: expr_sat]
  _415 = (saturate((_125 * 10.0f) + -9.0f) * (1.0f - _409)) + _409;
  _418 = _time.x;
  _421 = frac((_402 * 0.03f) - (_418 * 0.8f));
  _424 = saturate((1.0f - _421) * 5.0f);  // [sem: expr_sat]
  _433 = WaveReadLaneFirst(_27);
  // [sem: bindlessParameters_PostProcessRematchLoading_CD_load]
  _440 = BindlessParameters_PostProcessRematchLoading_CD[((int)((uint)((uint)(select(((uint)_433 < (uint)170000), _433, 0))) + (uint)(0)))].BindlessParameters_PostProcessRematchLoading_CD._loadingInnerColor;
  _441 = WaveReadLaneFirst(_440);  // [sem: bindlessParameters_PostProcessRematchLoading_CD_load_derived]
  _444 = (float)((uint)((uint)(((uint)((uint)(_441)) >> 16) & 255)));
  _447 = (float)((uint)((uint)(((uint)((uint)(_441)) >> 8) & 255)));
  _449 = (float)((uint)((uint)(_441 & 255)));
  _474 = select(((_444 * 0.003921569f) < 0.04045f), (_444 * 0.000303527f), exp2(log2((_444 * 0.003717127f) + 0.052132703f) * 2.4f));
  _475 = select(((_447 * 0.003921569f) < 0.04045f), (_447 * 0.000303527f), exp2(log2((_447 * 0.003717127f) + 0.052132703f) * 2.4f));
  _476 = select(((_449 * 0.003921569f) < 0.04045f), (_449 * 0.000303527f), exp2(log2((_449 * 0.003717127f) + 0.052132703f) * 2.4f));
  _479 = (pow(_424, 4.0f));
  _483 = (1.0f - _474) * _360.x;
  _484 = (1.0f - _475) * _360.y;
  _485 = (1.0f - _476) * _360.z;
  _496 = _exposure0.x;
  _497 = max(0.001f, _496);
  if (and((_415 > 0.0f), (_415 < 1.0f))) {
    _512 = WaveReadLaneFirst(_27);
    // [sem: bindlessParameters_PostProcessRematchLoading_CD_load]
    _519 = BindlessParameters_PostProcessRematchLoading_CD[((int)((uint)((uint)(select(((uint)_512 < (uint)170000), _512, 0))) + (uint)(0)))].BindlessParameters_PostProcessRematchLoading_CD._loadingEdgeColor;
    _520 = WaveReadLaneFirst(_519);  // [sem: bindlessParameters_PostProcessRematchLoading_CD_load_derived]
    _523 = (float)((uint)((uint)(((uint)((uint)(_520)) >> 16) & 255)));
    _526 = (float)((uint)((uint)(((uint)((uint)(_520)) >> 8) & 255)));
    _528 = (float)((uint)((uint)(_520 & 255)));
    _553 = select(((_523 * 0.003921569f) < 0.04045f), (_523 * 0.000303527f), exp2(log2((_523 * 0.003717127f) + 0.052132703f) * 2.4f));
    _554 = select(((_526 * 0.003921569f) < 0.04045f), (_526 * 0.000303527f), exp2(log2((_526 * 0.003717127f) + 0.052132703f) * 2.4f));
    _555 = select(((_528 * 0.003921569f) < 0.04045f), (_528 * 0.000303527f), exp2(log2((_528 * 0.003717127f) + 0.052132703f) * 2.4f));
    _562 = _553 * 10.0f;
    _563 = _554 * 10.0f;
    _564 = _555 * 10.0f;
    _575 = (_360.x * _360.y) * _360.z;
    _580 = _exposure0.x;
    _581 = max(0.001f, _580);
    _591 = saturate((1.0f - abs((_415 * 2.0f) + -1.0f)) * 4.0f) * _171;
    _596 = (_591 * (((((((1.0f - _553) * _360.x) - _562) * _273) + _562) * _575) / _581));
    _597 = (_591 * (((((((1.0f - _554) * _360.y) - _563) * _273) + _563) * _575) / _581));
    _598 = (_591 * (((((((1.0f - _555) * _360.z) - _564) * _273) + _564) * _575) / _581));
  } else {
    _596 = _67;
    _597 = _68;
    _598 = _69;
  }
  _601 = ((1.0f - _415) * _125) + _415;
  _602 = (((((((_125 * _125) * _125) * _171) * _273) * _415) * exp2(log2((_421 * 1.25f) * _424) * 9.0f)) * (1.0f - saturate(_402 * 0.001f))) + 0.001f;
  _621 = (((_596 - _67) + (((((lerp(_483, _474, _479)) / _497) * _602) - _596) * _601)) * _415) + _67;
  _622 = (((_597 - _68) + (((((lerp(_484, _475, _479)) / _497) * _602) - _597) * _601)) * _415) + _68;
  _623 = (((_598 - _69) + (((((lerp(_485, _476, _479)) / _497) * _602) - _598) * _601)) * _415) + _69;
  _624 = (uint)(SV_Position.y);
  _626 = _etcParams.y;
  if (_626 == 1.0f) {
    _637 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _624, 0)))).x) & 127)))) + 0.5f);
  } else {
    _637 = 1.0f;
  }
  _639 = _localToneMappingParams.w;
  _640 = (_639 > 0.0f);
  if (_640) {
    _643 = _exposure0.x;
    _645 = _userImageAdjust.z;
    _646 = _645 * _643;
    _669 = _slopeParams.x;
    _670 = _slopeParams.y;
    _671 = _slopeParams.z;
    _673 = _offsetParams.x;
    _674 = _offsetParams.y;
    _675 = _offsetParams.z;
    _677 = _powerParams.x;
    _678 = _powerParams.y;
    _679 = _powerParams.z;
    _695 = exp2(log2(max(0.0f, (((_646 * max(0.0f, (((_621 * 1.70505f) - (_622 * 0.62179f)) - (_623 * 0.08326f)))) * _669) + _673))) * _677);
    _696 = exp2(log2(max(0.0f, (((max(0.0f, (((_622 * 1.1408f) - (_621 * 0.13026f)) - (_623 * 0.01055f))) * _646) * _670) + _674))) * _678);
    _697 = exp2(log2(max(0.0f, (((max(0.0f, (((_621 * -0.024f) - (_622 * 0.12897f)) + (_623 * 1.15297f))) * _646) * _671) + _675))) * _679);
    _698 = _powerParams.w;
    _699 = dot(float3(_695, _696, _697), float3(0.212671f, 0.71516f, 0.072169f));
    _706 = ((_695 - _699) * _698) + _699;
    _707 = ((_696 - _699) * _698) + _699;
    _708 = ((_697 - _699) * _698) + _699;
    _727 = min(max(log2(mad(_708, 0.079223745f, mad(_707, 0.0784336f, (_706 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _728 = min(max(log2(mad(_708, 0.07916613f, mad(_707, 0.87846863f, (_706 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _729 = min(max(log2(mad(_708, 0.879143f, mad(_707, 0.0784336f, (_706 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _730 = _727 * 0.060606062f;
    _731 = _728 * 0.060606062f;
    _732 = _729 * 0.060606062f;
    _733 = _730 * _730;
    _734 = _731 * _731;
    _735 = _732 * _732;
    _781 = min(0.0f, (-0.0f - (((_727 * 0.0072181816f) + ((_733 * 0.4298f) + (((_733 * _733) * ((31.96f - (_727 * 2.4327273f)) + (_733 * 15.5f))) - ((_727 * 0.41624245f) * _733)))) + -0.00232f)));
    _782 = min(0.0f, (-0.0f - (((_728 * 0.0072181816f) + ((_734 * 0.4298f) + (((_734 * _734) * ((31.96f - (_728 * 2.4327273f)) + (_734 * 15.5f))) - ((_728 * 0.41624245f) * _734)))) + -0.00232f)));
    _783 = min(0.0f, (-0.0f - (((_729 * 0.0072181816f) + ((_735 * 0.4298f) + (((_735 * _735) * ((31.96f - (_729 * 2.4327273f)) + (_735 * 15.5f))) - ((_729 * 0.41624245f) * _735)))) + -0.00232f)));
    _784 = -0.0f - _781;
    _785 = -0.0f - _782;
    _786 = -0.0f - _783;
    _787 = dot(float3(_784, _785, _786), float3(0.2126f, 0.7152f, 0.0722f));
    _789 = _exposure2.x;
    _791 = _nightToneParm;
    if (_791 == 1) {
      _795 = _time.w;
      _804 = exp2(exp2(log2(abs((_795 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _805 = -0.79999995f / _804;
      _806 = -1.2f / _804;
      _807 = 0.20000005f / _804;
      _813 = saturate((_789 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _816 = saturate((_789 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _823 = (_805 + 1.4f) + (_816 * (-0.39999998f - _805));
      _824 = (_806 + 1.6f) + (_816 * (-0.6f - _806));
      _825 = (_807 + 0.9f) + (_816 * (0.5f - _807));
      _842 = (lerp(_824, 1.2f, _813));  // [sem: blended]
      _843 = (lerp(_823, 1.0f, _813));  // [sem: blended]
      _844 = (lerp(_825, 1.4f, _813));  // [sem: blended]
    } else {
      _842 = ((saturate((_789 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _843 = 1.0f;  // [sem: blended]
      _844 = 1.4f;  // [sem: blended]
    }
    _854 = 1.0f - _842;
    _879 = ((exp2(log2(((saturate((_781 * _781) * _784) * _854) + _842) * _784) * _843) - _787) * _844) + _787;
    _880 = ((exp2(log2(((saturate((_782 * _782) * _785) * _854) + _842) * _785) * _843) - _787) * _844) + _787;
    _881 = ((exp2(log2(((saturate((_783 * _783) * _786) * _854) + _842) * _786) * _843) - _787) * _844) + _787;
    _900 = saturate(exp2(log2(mad(_881, -0.09902974f, mad(_880, -0.09802088f, (_879 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _901 = saturate(exp2(log2(mad(_881, -0.098961174f, mad(_880, 1.1519032f, (_879 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _902 = saturate(exp2(log2(mad(_881, 1.1510737f, mad(_880, -0.09804345f, (_879 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _903 = _etcParams.z;
    if (_903 == 0.0f) {
      _906 = _etcParams.w;
      _908 = 1.0f - abs(_906);
      _912 = saturate(_906);  // [sem: _906_sat]
      _913 = (_908 * _900) + _912;
      _914 = (_908 * _901) + _912;
      _915 = (_908 * _902) + _912;
      _917 = _colorGradingParams.w;
      if (_917 > 0.0f) {
        _920 = saturate(_917);  // [sem: _917_sat]
        _937 = (((max(0.0f, (1.0f - _913)) - _913) * _920) + _913);
        _938 = (((max(0.0f, (1.0f - _914)) - _914) * _920) + _914);
        _939 = (((max(0.0f, (1.0f - _915)) - _915) * _920) + _915);
      } else {
        _937 = _913;
        _938 = _914;
        _939 = _915;
      }
      _940 = _userImageAdjust.x;
      _941 = _userImageAdjust.y;
      _945 = _941 + 1.0f;
      _949 = _940 + 0.5f;
      _950 = ((_937 + -0.5f) * _945) + _949;
      _951 = ((_938 + -0.5f) * _945) + _949;
      _952 = ((_939 + -0.5f) * _945) + _949;
      _954 = _colorBlind0.x;
      _955 = _colorBlind0.y;
      _956 = _colorBlind0.z;
      _958 = _colorBlind1.x;
      _959 = _colorBlind1.y;
      _960 = _colorBlind1.z;
      _962 = _colorBlind2.x;
      _963 = _colorBlind2.y;
      _964 = _colorBlind2.z;
      _977 = _userImageAdjust.w;
      _982 = 2.2f / ((min(max(_977, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _993 = exp2(log2(saturate(mad(_956, _952, mad(_955, _951, (_954 * _950))))) * _982);
      _994 = exp2(log2(saturate(mad(_960, _952, mad(_959, _951, (_958 * _950))))) * _982);
      _995 = exp2(log2(saturate(mad(_964, _952, mad(_963, _951, (_962 * _950))))) * _982);
    } else {
      _993 = _900;
      _994 = _901;
      _995 = _902;
    }
  } else {
    _993 = _621;
    _994 = _622;
    _995 = _623;
  }
  if (_626 > 1.0f) {
    _1001 = abs(_71);
    _1002 = abs(_72 + -1.0f);
    _1006 = saturate(1.0f - (dot(float2(_1001, _1002), float2(_1001, _1002)) * saturate(_626 + -1.0f)));  // [sem: expr_sat]
    _1011 = (_1006 * _993);
    _1012 = (_1006 * _994);
    _1013 = (_1006 * _995);
  } else {
    _1011 = _993;
    _1012 = _994;
    _1013 = _995;
  }
  _1014 = _etcParams.z;
  if (and(_640, (_1014 > 0.0f))) {
    _1043 = select((_1011 <= 0.0031308f), (_1011 * 12.92f), (((pow(_1011, 0.41666666f)) * 1.055f) + -0.055f));
    _1044 = select((_1012 <= 0.0031308f), (_1012 * 12.92f), (((pow(_1012, 0.41666666f)) * 1.055f) + -0.055f));
    _1045 = select((_1013 <= 0.0031308f), (_1013 * 12.92f), (((pow(_1013, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1043 = _1011;
    _1044 = _1012;
    _1045 = _1013;
  }
  if (!(!(_626 >= 1.0f))) {
    _1049 = _viewDir.w;
    _1050 = (float)((uint)((uint)(_624)));
    if (!(_1050 < _1049)) {
      _1054 = _screenSizeAndInvSize.y;
      if (!(_1050 >= (_1054 - _1049))) {
        _1059 = _1043;
        _1060 = _1044;
        _1061 = _1045;
      } else {
        _1059 = 0.0f;
        _1060 = 0.0f;
        _1061 = 0.0f;
      }
    } else {
      _1059 = 0.0f;
      _1060 = 0.0f;
      _1061 = 0.0f;
    }
  } else {
    _1059 = _1043;
    _1060 = _1044;
    _1061 = _1045;
  }
  _1071 = exp2(log2(_1059 * 0.0001f) * 0.15930176f);
  _1072 = exp2(log2(_1060 * 0.0001f) * 0.15930176f);
  _1073 = exp2(log2(_1061 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_1071 * 18.6875f) + 1.0f)) * ((_1071 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_1072 * 18.6875f) + 1.0f)) * ((_1072 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_1073 * 18.6875f) + 1.0f)) * ((_1073 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _637;
  return SV_Target;
}
