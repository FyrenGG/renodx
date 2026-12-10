struct PostProcessSonar_CDStruct {
  float _sonarRatio;
  float _miniSonarRatio;
  float _sonarRadius;
  float _contourLineThickness;
  uint _pulseColor;
  uint _pulseDetectColor;
  float _pulseFreq;
  float _pulseSpeed;
  uint _pulseNoiseTex;
  float _statusVignetteRatio1;
  float _statusVignetteRadius1;
  float _statusVignettePower1;
  float _statusVignetteChromaticShift1;
  uint _statusVignetteColor1;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t36, space36);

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

cbuffer __3__35__0__0__SeaConstantBuffer : register(b46, space35) {
  float _seaBaseline : packoffset(c000.x);
  float _seaBaselinePrev : packoffset(c000.y);
  float _seaBaselineLow : packoffset(c000.z);
  float _seaDryBaseLine : packoffset(c000.w);
  float _cascadeAmplitude1 : packoffset(c001.x);
  float _cascadeAmplitude2 : packoffset(c001.y);
  float _cascadeAmplitude3 : packoffset(c001.z);
  float _cascadeAmplitude4 : packoffset(c001.w);
  float _choppyScale : packoffset(c002.x);
  float _seaExtinctionCoefficient : packoffset(c002.y);
  float _underWaterMossRate : packoffset(c002.z);
  float _underWaterMossScale : packoffset(c002.w);
  uint _scatteringAlbedo : packoffset(c003.x);
  float _waterRatio : packoffset(c003.y);
  float _mossHeightDepth : packoffset(c003.z);
  float _mossFadeRange : packoffset(c003.w);
  float _dirDependency : packoffset(c004.x);
  float _underWaterFroxelExtinctionNearScale : packoffset(c004.y);
  float _underWaterFroxelExtinctionFarScale : packoffset(c004.z);
  float _underWaterFroxelExtinctionStartDistance : packoffset(c004.w);
  float4 _underWaterTintParams0 : packoffset(c005.x);
  float4 _underWaterTintParams1 : packoffset(c006.x);
  float2 _seaWaveDetailScroll0 : packoffset(c007.x);
  float2 _seaWaveDetailScroll1 : packoffset(c007.z);
  uint _underWaterTintColor : packoffset(c008.x);
  uint3 _seaShaderConstantReserved : packoffset(c008.y);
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

struct BindlessParameters_PostProcessSonar_CD {
  PostProcessSonar_CDStruct BindlessParameters_PostProcessSonar_CD;
};

typedef BindlessParameters_PostProcessSonar_CD BindlessParameters_PostProcessSonar_CD_t;
ConstantBuffer<BindlessParameters_PostProcessSonar_CD_t> BindlessParameters_PostProcessSonar_CD[] : register(b0, space100);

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
  int _26;
  int _27;
  float _34;
  float _35;
  int _36;
  float _43;
  float _44;
  bool _45;
  bool _46;
  float _261;
  float _262;
  float _494;
  float _495;
  float _496;
  float _546;
  float _547;
  float _548;
  float _559;
  float _560;
  float _561;
  float _562;
  float _563;
  float _795;
  float _796;
  float _797;
  float _811;
  float _1016;
  float _1017;
  float _1018;
  float _1111;
  float _1112;
  float _1113;
  float _1167;
  float _1168;
  float _1169;
  float _1188;
  float _1189;
  float _1190;
  float _1220;
  float _1221;
  float _1222;
  float _1236;
  float _1237;
  float _1238;
  float _51;
  float _52;
  uint _57;
  uint _58;
  float _66;
  float _68;
  float _69;
  float _71;
  float _72;
  float _73;
  float _74;
  float _76;
  float _77;
  float _78;
  float _79;
  float _81;
  float _82;
  float _83;
  float _84;
  float _86;
  float _87;
  float _88;
  float _89;
  float _105;
  float _106;
  float _107;
  float _108;
  float _110;
  int _120;
  int _127;
  int _128;
  float _131;
  float _134;
  float _136;
  float _161;
  float _162;
  float _163;
  int _164;
  int _171;
  int _172;
  float _175;
  float _178;
  float _180;
  float _209;
  int _221;
  int _228;
  int _229;
  float4 _236;
  float _241;
  float _242;
  float _247;
  float _254;
  float _255;
  float _258;
  float _259;
  float _265;
  float _266;
  float _270;
  int _271;
  float _278;
  float _279;
  float _280;
  int _281;
  float _288;
  float _289;
  int _290;
  float _297;
  float _298;
  float _302;
  float _304;
  float _305;
  float _307;
  float _311;
  float _312;
  float _316;
  float _321;
  float _332;
  float _333;
  float _335;
  float _337;
  float _342;
  float _343;
  int _346;
  float _353;
  float _354;
  float _359;
  float _363;
  float _364;
  uint _369;
  uint _370;
  uint4 _372;
  float4 _375;
  float _393;
  float _394;
  float _395;
  float _397;
  float _398;
  float _399;
  float _400;
  float _403;
  float _404;
  float _407;
  float _408;
  float _412;
  float _414;
  float _415;
  float _416;
  float _417;
  float _419;
  float _422;
  float _423;
  float _424;
  float _425;
  float _434;
  float _438;
  float _442;
  float _444;
  float _449;
  float _450;
  float _451;
  float _466;
  float _478;
  float _501;
  float _510;
  float _511;
  float _520;
  float _531;
  float _553;
  float _554;
  float4 _566;
  float _576;
  float _577;
  float _578;
  float _606;
  float _607;
  float _608;
  int _609;
  float _616;
  float _617;
  int _618;
  float _625;
  float _626;
  int _628;
  float _633;
  float _634;
  float _638;
  int _639;
  float _646;
  float _647;
  int _652;
  float _659;
  float _660;
  float _665;
  float _670;
  float _671;
  float _673;
  float _683;
  float _697;
  float _711;
  float _723;
  float _730;
  float _731;
  float _732;
  int _733;
  int _740;
  int _741;
  float _744;
  float _747;
  float _749;
  float _779;
  float _780;
  float _787;
  uint _798;
  float _800;
  float _813;
  bool _814;
  float _817;
  float _819;
  float _820;
  float _843;
  float _844;
  float _845;
  float _847;
  float _848;
  float _849;
  float _851;
  float _852;
  float _853;
  float _869;
  float _870;
  float _871;
  float _872;
  float _873;
  float _880;
  float _881;
  float _882;
  float _901;
  float _902;
  float _903;
  float _904;
  float _905;
  float _906;
  float _907;
  float _908;
  float _909;
  float _955;
  float _956;
  float _957;
  float _958;
  float _959;
  float _960;
  float _961;
  float _963;
  int _965;
  float _969;
  float _978;
  float _979;
  float _980;
  float _981;
  float _987;
  float _990;
  float _997;
  float _998;
  float _999;
  float _1028;
  float _1053;
  float _1054;
  float _1055;
  float _1074;
  float _1075;
  float _1076;
  float _1077;
  float _1080;
  float _1082;
  float _1086;
  float _1087;
  float _1088;
  float _1089;
  float _1091;
  float _1094;
  float _1114;
  float _1115;
  float _1119;
  float _1123;
  float _1124;
  float _1125;
  float _1126;
  float _1128;
  float _1129;
  float _1130;
  float _1132;
  float _1133;
  float _1134;
  float _1136;
  float _1137;
  float _1138;
  float _1151;
  float _1156;
  float _1178;
  float _1179;
  float _1183;
  float _1191;
  float _1226;
  float _1227;
  float _1231;
  float _1248;
  float _1249;
  float _1250;
  _26 = _materialIndex;
  _27 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessSonar_CD_load]
  _34 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_27 < (uint)170000), _27, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._sonarRatio;
  _35 = WaveReadLaneFirst(_34);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
  _36 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessSonar_CD_load]
  _43 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_36 < (uint)170000), _36, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._miniSonarRatio;
  _44 = WaveReadLaneFirst(_43);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
  _45 = (_35 > 0.001f);
  _46 = (_44 > 0.001f);
  if (or(_45, _46)) {
    _51 = _bufferSizeAndInvSize.x;
    _52 = _bufferSizeAndInvSize.y;
    _57 = (uint)((_51 * TEXCOORD.x) + -0.5f);
    _58 = (uint)((_52 * TEXCOORD.y) + -0.5f);
    _66 = (TEXCOORD.x * 2.0f) + -1.0f;
    _68 = 1.0f - (TEXCOORD.y * 2.0f);
    _69 = max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(_57, _58, 0)))).x) & 16777215)))) * 5.960465e-08f));
    _71 = _invViewProj[0].x;
    _72 = _invViewProj[1].x;
    _73 = _invViewProj[2].x;
    _74 = _invViewProj[3].x;
    _76 = _invViewProj[0].y;
    _77 = _invViewProj[1].y;
    _78 = _invViewProj[2].y;
    _79 = _invViewProj[3].y;
    _81 = _invViewProj[0].z;
    _82 = _invViewProj[1].z;
    _83 = _invViewProj[2].z;
    _84 = _invViewProj[3].z;
    _86 = _invViewProj[0].w;
    _87 = _invViewProj[1].w;
    _88 = _invViewProj[2].w;
    _89 = _invViewProj[3].w;
    _105 = mad(_84, _69, mad(_79, _68, (_74 * _66))) + _89;
    _106 = (mad(_81, _69, mad(_76, _68, (_71 * _66))) + _86) / _105;
    _107 = (mad(_82, _69, mad(_77, _68, (_72 * _66))) + _87) / _105;
    _108 = (mad(_83, _69, mad(_78, _68, (_73 * _66))) + _88) / _105;
    _110 = _seaBaseline;
    if (_107 < _110) {
      if (!((uint)((int)((((uint2)(__3__36__0__0__g_stencil.Load(int3(_57, _58, 0)))).x) & 127) + (int)(-51)) < (uint)17)) {
        _120 = WaveReadLaneFirst(_26);
        // [sem: bindlessParameters_PostProcessSonar_CD_load]
        _127 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_120 < (uint)170000), _120, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._pulseColor;
        _128 = WaveReadLaneFirst(_127);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
        _131 = (float)((uint)((uint)(((uint)((uint)(_128)) >> 16) & 255)));
        _134 = (float)((uint)((uint)(((uint)((uint)(_128)) >> 8) & 255)));
        _136 = (float)((uint)((uint)(_128 & 255)));
        _161 = select(((_131 * 0.003921569f) < 0.04045f), (_131 * 0.000303527f), exp2(log2((_131 * 0.003717127f) + 0.052132703f) * 2.4f));
        _162 = select(((_134 * 0.003921569f) < 0.04045f), (_134 * 0.000303527f), exp2(log2((_134 * 0.003717127f) + 0.052132703f) * 2.4f));
        _163 = select(((_136 * 0.003921569f) < 0.04045f), (_136 * 0.000303527f), exp2(log2((_136 * 0.003717127f) + 0.052132703f) * 2.4f));
        _164 = WaveReadLaneFirst(_26);
        // [sem: bindlessParameters_PostProcessSonar_CD_load]
        _171 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_164 < (uint)170000), _164, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._pulseDetectColor;
        _172 = WaveReadLaneFirst(_171);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
        _175 = (float)((uint)((uint)(((uint)((uint)(_172)) >> 16) & 255)));
        _178 = (float)((uint)((uint)(((uint)((uint)(_172)) >> 8) & 255)));
        _180 = (float)((uint)((uint)(_172 & 255)));
        _209 = _sonarDetectRatio;
        _221 = WaveReadLaneFirst(_26);
        // [sem: bindlessParameters_PostProcessSonar_CD_load]
        _228 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_221 < (uint)170000), _221, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._pulseNoiseTex;
        _229 = WaveReadLaneFirst(_228);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
        _236 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_229 < (uint)65000), _229, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_106 * 0.05f), (_108 * 0.05f)));
        _241 = (_236.x * 2.0f) + -0.99607843f;
        _242 = (_236.y * 2.0f) + -0.99607843f;
        _247 = sqrt(saturate(1.0f - dot(float2(_241, _242), float2(_241, _242)))) + -0.5f;
        if (_44 > _35) {
          _254 = _mainPosition.x;
          _255 = _mainPosition.z;
          _261 = _254;
          _262 = _255;
        } else {
          _258 = _sonarPosition.x;
          _259 = _sonarPosition.z;
          _261 = _258;
          _262 = _259;
        }
        _265 = ((_106 + -0.49803922f) + _236.x) - _261;
        _266 = (_247 + _108) - _262;
        _270 = sqrt((_266 * _266) + (_265 * _265));
        _271 = WaveReadLaneFirst(_26);
        // [sem: bindlessParameters_PostProcessSonar_CD_load]
        _278 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_271 < (uint)170000), _271, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._sonarRadius;
        _279 = WaveReadLaneFirst(_278);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
        _280 = _279 * 0.5f;
        _281 = WaveReadLaneFirst(_26);
        // [sem: bindlessParameters_PostProcessSonar_CD_load]
        _288 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_281 < (uint)170000), _281, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._pulseSpeed;
        _289 = WaveReadLaneFirst(_288);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
        _290 = WaveReadLaneFirst(_26);
        // [sem: bindlessParameters_PostProcessSonar_CD_load]
        _297 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_290 < (uint)170000), _290, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._pulseFreq;
        _298 = WaveReadLaneFirst(_297);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
        _302 = _time.x;
        _304 = ((_270 * 0.5f) * _298) - (_302 * _289);
        _305 = frac(_304);
        _307 = frac(_304 + 0.01f);
        _311 = 1.0f - saturate((_270 - _280) / _280);
        _312 = _279 * 2.5f;
        _316 = 1.0f - saturate((_270 - _312) / _312);
        if (_45) {
          _321 = log2(_307);
          _332 = _106 - _261;
          _333 = _108 - _262;
          _335 = rsqrt(dot(float2(_332, _333), float2(_332, _333)));  // [sem: invLength]
          _337 = ((exp2(_321 * 25.0f) * 0.03f) * saturate((1.0f - _307) * 20.0f)) * (_311 * _35);
          _342 = ((_337 * _332) * _335) + TEXCOORD.x;
          _343 = ((_337 * _333) * _335) + TEXCOORD.y;
          _346 = WaveReadLaneFirst(_26);
          // [sem: bindlessParameters_PostProcessSonar_CD_load]
          _353 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_346 < (uint)170000), _346, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._contourLineThickness;
          _354 = WaveReadLaneFirst(_353);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
          _359 = exp2(_321 * 4.0f);
          _363 = _bufferSizeAndInvSize.x;
          _364 = _bufferSizeAndInvSize.y;
          _369 = (uint)((_363 * _342) + -0.5f);
          _370 = (uint)((_364 * _343) + -0.5f);
          _372 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_369, _370, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
          _375 = __3__36__0__0__g_gbufferNormal.Load(int3(_369, _370, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
          _393 = (saturate(_375.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
          _394 = (saturate(_375.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
          _395 = (saturate(_375.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
          _397 = rsqrt(dot(float3(_393, _394, _395), float3(_393, _394, _395)));  // [sem: invLength]
          _398 = _397 * _393;
          _399 = _397 * _394;
          _400 = _395 * _397;
          _403 = (((float)((uint)((uint)(((uint)((uint)(_372.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
          _404 = (((float)((uint)((uint)(_372.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
          _407 = (_403 + _404) * 0.5f;
          _408 = (_403 - _404) * 0.5f;
          _412 = (1.0f - abs(_407)) - abs(_408);
          _414 = rsqrt(dot(float3(_407, _408, _412), float3(_407, _408, _412)));  // [sem: invLength]
          _415 = _414 * _407;
          _416 = _414 * _408;
          _417 = _414 * _412;
          _419 = select((_400 >= 0.0f), 1.0f, -1.0f);
          _422 = -0.0f - (1.0f / (_419 + _400));
          _423 = _399 * _422;
          _424 = _423 * _398;
          _425 = _419 * _398;
          _434 = mad(_417, _398, mad(_416, _424, ((((_425 * _398) * _422) + 1.0f) * _415)));
          _438 = mad(_417, _399, mad(_416, (_419 + (_423 * _399)), ((_415 * _419) * _424)));
          _442 = mad(_417, _400, mad(_416, (-0.0f - _399), (-0.0f - (_425 * _415))));
          _444 = rsqrt(dot(float3(_434, _438, _442), float3(_434, _438, _442)));  // [sem: invLength]
          _449 = _viewDir.x;
          _450 = _viewDir.y;
          _451 = _viewDir.z;
          // [sem: expr_sat]
          _466 = saturate(1.0f - abs(dot(float3((((_236.x * 0.2f) + -0.09960785f) + (_444 * _434)), (((_236.y * 0.2f) + -0.09960785f) + (_444 * _438)), ((_444 * _442) + (_247 * 0.2f))), float3((-0.0f - _449), (-0.0f - _450), (-0.0f - _451)))));
          _478 = saturate(((0.025f - (_35 * 1.025f)) + saturate(_270 / _279)) * 40.0f);  // [sem: expr_sat]
          _494 = _342;
          _495 = _343;
          _496 = (saturate((((((exp2(_321 * 24.0f) * 0.3f) * _466) + ((_359 * 0.1f) * select((frac(((_107 + -0.49803922f) + _236.y) * 0.05f) < (1.0f - _354)), 0.0f, 1.0f))) + ((saturate((_478 * 4.0f) * (1.0f - _478)) + ((pow(_466, 4.0f)) * _359)) * 0.25f)) * _311) + ((_316 * 0.2f) * saturate((_305 * 100.0f) + -99.0f))) * _35);
        } else {
          _494 = TEXCOORD.x;
          _495 = TEXCOORD.y;
          _496 = 0.0f;
        }
        if (_46) {
          _501 = log2(_307);
          _510 = _106 - _261;
          _511 = _108 - _262;
          _520 = ((((_44 * 0.03f) * exp2(_501 * 20.0f)) * saturate((1.0f - _307) * 20.0f)) * rsqrt(dot(float2(_510, _511), float2(_510, _511)))) * saturate(_311 * 2.0f);
          _531 = saturate(((0.025f - (_44 * 1.025f)) + saturate(_270 / _279)) * 40.0f);  // [sem: expr_sat]
          _546 = ((_520 * _510) + _494);
          _547 = ((_520 * _511) + _495);
          _548 = ((saturate((((saturate((_531 * 4.0f) * (1.0f - _531)) * 0.05f) + (exp2(_501 * 60.0f) * 0.09f)) * _311) + ((_316 * 0.05f) * saturate((_305 * 100.0f) + -99.0f))) * _44) + _496);
        } else {
          _546 = _494;
          _547 = _495;
          _548 = _496;
        }
        _553 = _exposure0.x;
        _554 = max(0.001f, _553);
        _559 = _546;
        _560 = _547;
        _561 = ((_548 * ((_209 * (select(((_175 * 0.003921569f) < 0.04045f), (_175 * 0.000303527f), exp2(log2((_175 * 0.003717127f) + 0.052132703f) * 2.4f)) - _161)) + _161)) / _554);
        _562 = ((_548 * ((_209 * (select(((_178 * 0.003921569f) < 0.04045f), (_178 * 0.000303527f), exp2(log2((_178 * 0.003717127f) + 0.052132703f) * 2.4f)) - _162)) + _162)) / _554);
        _563 = ((_548 * ((_209 * (select(((_180 * 0.003921569f) < 0.04045f), (_180 * 0.000303527f), exp2(log2((_180 * 0.003717127f) + 0.052132703f) * 2.4f)) - _163)) + _163)) / _554);
      } else {
        _559 = TEXCOORD.x;
        _560 = TEXCOORD.y;
        _561 = 0.0f;
        _562 = 0.0f;
        _563 = 0.0f;
      }
    } else {
      _559 = TEXCOORD.x;
      _560 = TEXCOORD.y;
      _561 = 0.0f;
      _562 = 0.0f;
      _563 = 0.0f;
    }
  } else {
    _559 = TEXCOORD.x;
    _560 = TEXCOORD.y;
    _561 = 0.0f;
    _562 = 0.0f;
    _563 = 0.0f;
  }
  _566 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_559, _560));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _576 = (pow(_566.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _577 = (pow(_566.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _578 = (pow(_566.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _606 = (exp2(log2(max(0.0f, (_576 + -0.8359375f)) / (18.851562f - (_576 * 18.6875f))) * 6.277395f) * 10000.0f) + _561;
  _607 = (exp2(log2(max(0.0f, (_577 + -0.8359375f)) / (18.851562f - (_577 * 18.6875f))) * 6.277395f) * 10000.0f) + _562;
  _608 = (exp2(log2(max(0.0f, (_578 + -0.8359375f)) / (18.851562f - (_578 * 18.6875f))) * 6.277395f) * 10000.0f) + _563;
  _609 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessSonar_CD_load]
  _616 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_609 < (uint)170000), _609, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._statusVignetteRatio1;
  _617 = WaveReadLaneFirst(_616);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
  _618 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessSonar_CD_load]
  _625 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_618 < (uint)170000), _618, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._statusVignetteChromaticShift1;
  _626 = WaveReadLaneFirst(_625);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
  _628 = _enableChromaticAberration;
  if (!(!(_617 >= 0.001f))) {
    _633 = TEXCOORD.x + -0.5f;
    _634 = TEXCOORD.y + -0.5f;
    _638 = sqrt((_634 * _634) + (_633 * _633));
    _639 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessSonar_CD_load]
    _646 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_639 < (uint)170000), _639, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._statusVignetteRadius1;
    _647 = WaveReadLaneFirst(_646);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
    _652 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessSonar_CD_load]
    _659 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_652 < (uint)170000), _652, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._statusVignettePower1;
    _660 = WaveReadLaneFirst(_659);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
    _665 = saturate(exp2(log2(1.0f - TEXCOORD.y) * _660) * (_638 / max(0.001f, (1.0f - _647))));  // [sem: expr_sat]
    // [sem: invLength]
    _670 = rsqrt(dot(float2(_633, _634), float2(_633, _634))) * (((((float)((uint)((uint)(_628)))) * _626) * 0.01f) * _638);
    _671 = _670 * _633;
    _673 = _670 * _634;
    _683 = exp2(log2(((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - _671), (TEXCOORD.y - _673))))).x) * 0.012683313f);
    _697 = exp2(log2(((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y)))).y) * 0.012683313f);
    _711 = exp2(log2(((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_671 + TEXCOORD.x), (_673 + TEXCOORD.y))))).z) * 0.012683313f);
    _723 = saturate(_617 * 10.0f) * _665;
    _730 = (_723 * ((exp2(log2(max(0.0f, (_683 + -0.8359375f)) / (18.851562f - (_683 * 18.6875f))) * 6.277395f) * 10000.0f) - _606)) + _606;
    _731 = (_723 * ((exp2(log2(max(0.0f, (_697 + -0.8359375f)) / (18.851562f - (_697 * 18.6875f))) * 6.277395f) * 10000.0f) - _607)) + _607;
    _732 = (_723 * ((exp2(log2(max(0.0f, (_711 + -0.8359375f)) / (18.851562f - (_711 * 18.6875f))) * 6.277395f) * 10000.0f) - _608)) + _608;
    _733 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessSonar_CD_load]
    _740 = BindlessParameters_PostProcessSonar_CD[((int)((uint)((uint)(select(((uint)_733 < (uint)170000), _733, 0))) + (uint)(0)))].BindlessParameters_PostProcessSonar_CD._statusVignetteColor1;
    _741 = WaveReadLaneFirst(_740);  // [sem: bindlessParameters_PostProcessSonar_CD_load_derived]
    _744 = (float)((uint)((uint)(((uint)((uint)(_741)) >> 16) & 255)));
    _747 = (float)((uint)((uint)(((uint)((uint)(_741)) >> 8) & 255)));
    _749 = (float)((uint)((uint)(_741 & 255)));
    _779 = _exposure0.x;
    _780 = max(0.001f, _779);
    _787 = saturate(_665) * _617;
    _795 = ((((select(((_744 * 0.003921569f) < 0.04045f), (_744 * 0.000303527f), exp2(log2((_744 * 0.003717127f) + 0.052132703f) * 2.4f)) / _780) - _730) * _787) + _730);
    _796 = ((((select(((_747 * 0.003921569f) < 0.04045f), (_747 * 0.000303527f), exp2(log2((_747 * 0.003717127f) + 0.052132703f) * 2.4f)) / _780) - _731) * _787) + _731);
    _797 = ((((select(((_749 * 0.003921569f) < 0.04045f), (_749 * 0.000303527f), exp2(log2((_749 * 0.003717127f) + 0.052132703f) * 2.4f)) / _780) - _732) * _787) + _732);
  } else {
    _795 = _606;
    _796 = _607;
    _797 = _608;
  }
  _798 = (uint)(SV_Position.y);
  _800 = _etcParams.y;
  if (_800 == 1.0f) {
    _811 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _798, 0)))).x) & 127)))) + 0.5f);
  } else {
    _811 = 0.0f;
  }
  _813 = _localToneMappingParams.w;
  _814 = (_813 > 0.0f);
  if (_814) {
    _817 = _exposure0.x;
    _819 = _userImageAdjust.z;
    _820 = _819 * _817;
    _843 = _slopeParams.x;
    _844 = _slopeParams.y;
    _845 = _slopeParams.z;
    _847 = _offsetParams.x;
    _848 = _offsetParams.y;
    _849 = _offsetParams.z;
    _851 = _powerParams.x;
    _852 = _powerParams.y;
    _853 = _powerParams.z;
    _869 = exp2(log2(max(0.0f, (((_820 * max(0.0f, (((_795 * 1.70505f) - (_796 * 0.62179f)) - (_797 * 0.08326f)))) * _843) + _847))) * _851);
    _870 = exp2(log2(max(0.0f, (((max(0.0f, (((_796 * 1.1408f) - (_795 * 0.13026f)) - (_797 * 0.01055f))) * _820) * _844) + _848))) * _852);
    _871 = exp2(log2(max(0.0f, (((max(0.0f, (((_795 * -0.024f) - (_796 * 0.12897f)) + (_797 * 1.15297f))) * _820) * _845) + _849))) * _853);
    _872 = _powerParams.w;
    _873 = dot(float3(_869, _870, _871), float3(0.212671f, 0.71516f, 0.072169f));
    _880 = ((_869 - _873) * _872) + _873;
    _881 = ((_870 - _873) * _872) + _873;
    _882 = ((_871 - _873) * _872) + _873;
    _901 = min(max(log2(mad(_882, 0.079223745f, mad(_881, 0.0784336f, (_880 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _902 = min(max(log2(mad(_882, 0.07916613f, mad(_881, 0.87846863f, (_880 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _903 = min(max(log2(mad(_882, 0.879143f, mad(_881, 0.0784336f, (_880 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _904 = _901 * 0.060606062f;
    _905 = _902 * 0.060606062f;
    _906 = _903 * 0.060606062f;
    _907 = _904 * _904;
    _908 = _905 * _905;
    _909 = _906 * _906;
    _955 = min(0.0f, (-0.0f - (((_901 * 0.0072181816f) + ((_907 * 0.4298f) + (((_907 * _907) * ((31.96f - (_901 * 2.4327273f)) + (_907 * 15.5f))) - ((_901 * 0.41624245f) * _907)))) + -0.00232f)));
    _956 = min(0.0f, (-0.0f - (((_902 * 0.0072181816f) + ((_908 * 0.4298f) + (((_908 * _908) * ((31.96f - (_902 * 2.4327273f)) + (_908 * 15.5f))) - ((_902 * 0.41624245f) * _908)))) + -0.00232f)));
    _957 = min(0.0f, (-0.0f - (((_903 * 0.0072181816f) + ((_909 * 0.4298f) + (((_909 * _909) * ((31.96f - (_903 * 2.4327273f)) + (_909 * 15.5f))) - ((_903 * 0.41624245f) * _909)))) + -0.00232f)));
    _958 = -0.0f - _955;
    _959 = -0.0f - _956;
    _960 = -0.0f - _957;
    _961 = dot(float3(_958, _959, _960), float3(0.2126f, 0.7152f, 0.0722f));
    _963 = _exposure2.x;
    _965 = _nightToneParm;
    if (_965 == 1) {
      _969 = _time.w;
      _978 = exp2(exp2(log2(abs((_969 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _979 = -0.79999995f / _978;
      _980 = -1.2f / _978;
      _981 = 0.20000005f / _978;
      _987 = saturate((_963 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _990 = saturate((_963 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _997 = (_979 + 1.4f) + (_990 * (-0.39999998f - _979));
      _998 = (_980 + 1.6f) + (_990 * (-0.6f - _980));
      _999 = (_981 + 0.9f) + (_990 * (0.5f - _981));
      _1016 = (lerp(_998, 1.2f, _987));  // [sem: blended]
      _1017 = (lerp(_997, 1.0f, _987));  // [sem: blended]
      _1018 = (lerp(_999, 1.4f, _987));  // [sem: blended]
    } else {
      _1016 = ((saturate((_963 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _1017 = 1.0f;  // [sem: blended]
      _1018 = 1.4f;  // [sem: blended]
    }
    _1028 = 1.0f - _1016;
    _1053 = ((exp2(log2(((saturate((_955 * _955) * _958) * _1028) + _1016) * _958) * _1017) - _961) * _1018) + _961;
    _1054 = ((exp2(log2(((saturate((_956 * _956) * _959) * _1028) + _1016) * _959) * _1017) - _961) * _1018) + _961;
    _1055 = ((exp2(log2(((saturate((_957 * _957) * _960) * _1028) + _1016) * _960) * _1017) - _961) * _1018) + _961;
    _1074 = saturate(exp2(log2(mad(_1055, -0.09902974f, mad(_1054, -0.09802088f, (_1053 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _1075 = saturate(exp2(log2(mad(_1055, -0.098961174f, mad(_1054, 1.1519032f, (_1053 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _1076 = saturate(exp2(log2(mad(_1055, 1.1510737f, mad(_1054, -0.09804345f, (_1053 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _1077 = _etcParams.z;
    if (_1077 == 0.0f) {
      _1080 = _etcParams.w;
      _1082 = 1.0f - abs(_1080);
      _1086 = saturate(_1080);  // [sem: _1080_sat]
      _1087 = (_1082 * _1074) + _1086;
      _1088 = (_1082 * _1075) + _1086;
      _1089 = (_1082 * _1076) + _1086;
      _1091 = _colorGradingParams.w;
      if (_1091 > 0.0f) {
        _1094 = saturate(_1091);  // [sem: _1091_sat]
        _1111 = (((max(0.0f, (1.0f - _1087)) - _1087) * _1094) + _1087);
        _1112 = (((max(0.0f, (1.0f - _1088)) - _1088) * _1094) + _1088);
        _1113 = (((max(0.0f, (1.0f - _1089)) - _1089) * _1094) + _1089);
      } else {
        _1111 = _1087;
        _1112 = _1088;
        _1113 = _1089;
      }
      _1114 = _userImageAdjust.x;
      _1115 = _userImageAdjust.y;
      _1119 = _1115 + 1.0f;
      _1123 = _1114 + 0.5f;
      _1124 = ((_1111 + -0.5f) * _1119) + _1123;
      _1125 = ((_1112 + -0.5f) * _1119) + _1123;
      _1126 = ((_1113 + -0.5f) * _1119) + _1123;
      _1128 = _colorBlind0.x;
      _1129 = _colorBlind0.y;
      _1130 = _colorBlind0.z;
      _1132 = _colorBlind1.x;
      _1133 = _colorBlind1.y;
      _1134 = _colorBlind1.z;
      _1136 = _colorBlind2.x;
      _1137 = _colorBlind2.y;
      _1138 = _colorBlind2.z;
      _1151 = _userImageAdjust.w;
      _1156 = 2.2f / ((min(max(_1151, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1167 = exp2(log2(saturate(mad(_1130, _1126, mad(_1129, _1125, (_1128 * _1124))))) * _1156);
      _1168 = exp2(log2(saturate(mad(_1134, _1126, mad(_1133, _1125, (_1132 * _1124))))) * _1156);
      _1169 = exp2(log2(saturate(mad(_1138, _1126, mad(_1137, _1125, (_1136 * _1124))))) * _1156);
    } else {
      _1167 = _1074;
      _1168 = _1075;
      _1169 = _1076;
    }
  } else {
    _1167 = _795;
    _1168 = _796;
    _1169 = _797;
  }
  if (_800 > 1.0f) {
    _1178 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _1179 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _1183 = saturate(1.0f - (dot(float2(_1178, _1179), float2(_1178, _1179)) * saturate(_800 + -1.0f)));  // [sem: expr_sat]
    _1188 = (_1183 * _1167);
    _1189 = (_1183 * _1168);
    _1190 = (_1183 * _1169);
  } else {
    _1188 = _1167;
    _1189 = _1168;
    _1190 = _1169;
  }
  _1191 = _etcParams.z;
  if (and(_814, (_1191 > 0.0f))) {
    _1220 = select((_1188 <= 0.0031308f), (_1188 * 12.92f), (((pow(_1188, 0.41666666f)) * 1.055f) + -0.055f));
    _1221 = select((_1189 <= 0.0031308f), (_1189 * 12.92f), (((pow(_1189, 0.41666666f)) * 1.055f) + -0.055f));
    _1222 = select((_1190 <= 0.0031308f), (_1190 * 12.92f), (((pow(_1190, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1220 = _1188;
    _1221 = _1189;
    _1222 = _1190;
  }
  if (!(!(_800 >= 1.0f))) {
    _1226 = _viewDir.w;
    _1227 = (float)((uint)((uint)(_798)));
    if (!(_1227 < _1226)) {
      _1231 = _screenSizeAndInvSize.y;
      if (!(_1227 >= (_1231 - _1226))) {
        _1236 = _1220;
        _1237 = _1221;
        _1238 = _1222;
      } else {
        _1236 = 0.0f;
        _1237 = 0.0f;
        _1238 = 0.0f;
      }
    } else {
      _1236 = 0.0f;
      _1237 = 0.0f;
      _1238 = 0.0f;
    }
  } else {
    _1236 = _1220;
    _1237 = _1221;
    _1238 = _1222;
  }
  _1248 = exp2(log2(_1236 * 0.0001f) * 0.15930176f);
  _1249 = exp2(log2(_1237 * 0.0001f) * 0.15930176f);
  _1250 = exp2(log2(_1238 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_1248 * 18.6875f) + 1.0f)) * ((_1248 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_1249 * 18.6875f) + 1.0f)) * ((_1249 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_1250 * 18.6875f) + 1.0f)) * ((_1250 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _811;
  return SV_Target;
}
