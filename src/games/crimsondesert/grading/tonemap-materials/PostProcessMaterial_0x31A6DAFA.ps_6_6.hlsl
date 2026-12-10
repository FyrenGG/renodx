struct PostProcessKnowledgeGain_CDStruct {
  uint _noiseTex;
  uint _regionTex;
  float _knowledgeGainRegionRatio;
  float _knowledgeGainCharacterRatio;
  float _knowledgeGainGimmickRatio;
  uint _knowledgeGainColor;
  uint _knowledgeGainRegionNumberR;
  uint _knowledgeGainRegionNumberG;
  float3 _knowledgeGainBoundBoxMin;
  float3 _knowledgeGainBoundBoxMax;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_specularAO : register(t52, space36);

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

struct BindlessParameters_PostProcessKnowledgeGain_CD {
  PostProcessKnowledgeGain_CDStruct BindlessParameters_PostProcessKnowledgeGain_CD;
};

typedef BindlessParameters_PostProcessKnowledgeGain_CD BindlessParameters_PostProcessKnowledgeGain_CD_t;
ConstantBuffer<BindlessParameters_PostProcessKnowledgeGain_CD_t> BindlessParameters_PostProcessKnowledgeGain_CD[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _26;
  float4 _29;
  float _39;
  float _40;
  float _41;
  float _66;
  float _67;
  float _68;
  int _69;
  float _76;
  float _77;
  bool _307;
  float _308;
  float _431;
  float _432;
  float _433;
  float _496;
  float _497;
  float _498;
  float _576;
  float _577;
  float _578;
  float _592;
  float _797;
  float _798;
  float _799;
  float _892;
  float _893;
  float _894;
  float _948;
  float _949;
  float _950;
  float _969;
  float _970;
  float _971;
  float _1001;
  float _1002;
  float _1003;
  float _1017;
  float _1018;
  float _1019;
  int _80;
  int _87;
  int _88;
  int _89;
  int _96;
  int _97;
  int _98;
  float _105;
  float _106;
  float _107;
  float _108;
  float _109;
  float _110;
  int _111;
  float _118;
  float _119;
  float _120;
  float _121;
  float _122;
  float _123;
  float _144;
  float _146;
  float _147;
  float _149;
  float _150;
  float _151;
  float _152;
  float _154;
  float _155;
  float _156;
  float _157;
  float _159;
  float _160;
  float _161;
  float _162;
  float _164;
  float _165;
  float _166;
  float _167;
  float _183;
  float _184;
  float _185;
  float _186;
  int _189;
  int _196;
  int _197;
  float4 _204;
  float _209;
  float _210;
  float _211;
  float _221;
  float _222;
  float _223;
  float _224;
  float _225;
  float _226;
  float _233;
  float _234;
  float _235;
  float _242;
  int _257;
  int _264;
  int _265;
  float4 _272;
  float _292;
  float _293;
  float _294;
  float4 _312;
  int _314;
  int _321;
  int _322;
  float _325;
  float _328;
  float _330;
  float _359;
  float _360;
  float _361;
  float _362;
  float _363;
  float _365;
  float _367;
  float _368;
  float _369;
  float _379;
  float _380;
  float _381;
  float _383;
  float _389;
  float _402;
  float _410;
  float _413;
  float _416;
  float _420;
  float _435;
  float _436;
  float _449;
  float _462;
  float _469;
  float _470;
  float _471;
  float _474;
  float _475;
  float _482;
  float _483;
  float _484;
  float _485;
  int _499;
  float _506;
  float _507;
  int _508;
  float _515;
  float _516;
  float4 _523;
  float _534;
  float _535;
  float _536;
  uint _579;
  float _581;
  float _594;
  bool _595;
  float _598;
  float _600;
  float _601;
  float _624;
  float _625;
  float _626;
  float _628;
  float _629;
  float _630;
  float _632;
  float _633;
  float _634;
  float _650;
  float _651;
  float _652;
  float _653;
  float _654;
  float _661;
  float _662;
  float _663;
  float _682;
  float _683;
  float _684;
  float _685;
  float _686;
  float _687;
  float _688;
  float _689;
  float _690;
  float _736;
  float _737;
  float _738;
  float _739;
  float _740;
  float _741;
  float _742;
  float _744;
  int _746;
  float _750;
  float _759;
  float _760;
  float _761;
  float _762;
  float _768;
  float _771;
  float _778;
  float _779;
  float _780;
  float _809;
  float _834;
  float _835;
  float _836;
  float _855;
  float _856;
  float _857;
  float _858;
  float _861;
  float _863;
  float _867;
  float _868;
  float _869;
  float _870;
  float _872;
  float _875;
  float _895;
  float _896;
  float _900;
  float _904;
  float _905;
  float _906;
  float _907;
  float _909;
  float _910;
  float _911;
  float _913;
  float _914;
  float _915;
  float _917;
  float _918;
  float _919;
  float _932;
  float _937;
  float _959;
  float _960;
  float _964;
  float _972;
  float _1007;
  float _1008;
  float _1012;
  float _1029;
  float _1030;
  float _1031;
  _26 = _materialIndex;
  _29 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _39 = (pow(_29.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _40 = (pow(_29.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _41 = (pow(_29.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _66 = exp2(log2(max(0.0f, (_39 + -0.8359375f)) / (18.851562f - (_39 * 18.6875f))) * 6.277395f) * 10000.0f;
  _67 = exp2(log2(max(0.0f, (_40 + -0.8359375f)) / (18.851562f - (_40 * 18.6875f))) * 6.277395f) * 10000.0f;
  _68 = exp2(log2(max(0.0f, (_41 + -0.8359375f)) / (18.851562f - (_41 * 18.6875f))) * 6.277395f) * 10000.0f;
  _69 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
  _76 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_69 < (uint)170000), _69, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainRegionRatio;
  _77 = WaveReadLaneFirst(_76);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
  if (!(!(_77 >= 0.001f))) {
    _80 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
    _87 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_80 < (uint)170000), _80, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainRegionNumberR;
    _88 = WaveReadLaneFirst(_87);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
    _89 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
    _96 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_89 < (uint)170000), _89, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainRegionNumberG;
    _97 = WaveReadLaneFirst(_96);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
    _98 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
    _105 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_98 < (uint)170000), _98, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainBoundBoxMax.x;
    // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
    _106 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_98 < (uint)170000), _98, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainBoundBoxMax.y;
    // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
    _107 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_98 < (uint)170000), _98, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainBoundBoxMax.z;
    _108 = WaveReadLaneFirst(_105);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
    _109 = WaveReadLaneFirst(_106);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
    _110 = WaveReadLaneFirst(_107);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
    _111 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
    _118 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_111 < (uint)170000), _111, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainBoundBoxMin.x;
    // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
    _119 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_111 < (uint)170000), _111, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainBoundBoxMin.y;
    // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
    _120 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_111 < (uint)170000), _111, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainBoundBoxMin.z;
    _121 = WaveReadLaneFirst(_118);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
    _122 = WaveReadLaneFirst(_119);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
    _123 = WaveReadLaneFirst(_120);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
    bool __defer_79_138 = false;
    if (!(((int)(_97) | (int)(_88)) == 0) || (and(and((!(_108 == 0.0f)), (!(_109 == 0.0f))), (!(_110 == 0.0f)))) || (and(and((!(_121 == 0.0f)), (!(_122 == 0.0f))), (!(_123 == 0.0f))))) {
      __defer_79_138 = true;
    } else {
      _496 = _66;
      _497 = _67;
      _498 = _68;
    }
    if (__defer_79_138) {
      _144 = (TEXCOORD.x * 2.0f) + -1.0f;
      _146 = 1.0f - (TEXCOORD.y * 2.0f);
      _147 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
      _149 = _invViewProj[0].x;
      _150 = _invViewProj[1].x;
      _151 = _invViewProj[2].x;
      _152 = _invViewProj[3].x;
      _154 = _invViewProj[0].y;
      _155 = _invViewProj[1].y;
      _156 = _invViewProj[2].y;
      _157 = _invViewProj[3].y;
      _159 = _invViewProj[0].z;
      _160 = _invViewProj[1].z;
      _161 = _invViewProj[2].z;
      _162 = _invViewProj[3].z;
      _164 = _invViewProj[0].w;
      _165 = _invViewProj[1].w;
      _166 = _invViewProj[2].w;
      _167 = _invViewProj[3].w;
      _183 = mad(_162, _147, mad(_157, _146, (_152 * _144))) + _167;
      _184 = (mad(_159, _147, mad(_154, _146, (_149 * _144))) + _164) / _183;
      _185 = (mad(_160, _147, mad(_155, _146, (_150 * _144))) + _165) / _183;
      _186 = (mad(_161, _147, mad(_156, _146, (_151 * _144))) + _166) / _183;
      _189 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
      _196 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_189 < (uint)170000), _189, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._noiseTex;
      _197 = WaveReadLaneFirst(_196);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
      _204 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_197 < (uint)65000), _197, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_184 * 0.02f), (_186 * 0.02f)));
      _209 = _108 - _121;
      _210 = _109 - _122;
      _211 = _110 - _123;
      bool __branch_chain_138;
      if (sqrt(((_210 * _210) + (_209 * _209)) + (_211 * _211)) < 0.01f) {
        __branch_chain_138 = true;
      } else {
        _221 = _mainPosition.x;
        _222 = _mainPosition.y;
        _223 = _mainPosition.z;
        _224 = _121 - _221;
        _225 = _122 - _222;
        _226 = _123 - _223;
        _233 = _108 - _221;
        _234 = _109 - _222;
        _235 = _110 - _223;
        _242 = max(sqrt(((_233 * _233) + (_234 * _234)) + (_235 * _235)), sqrt(((_224 * _224) + (_225 * _225)) + (_226 * _226)));
        if (_242 < 0.01f) {
          __branch_chain_138 = true;
        } else {
          __branch_chain_138 = false;
        }
      }
      if (__branch_chain_138) {
        _257 = WaveReadLaneFirst(_26);
        // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
        _264 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_257 < (uint)170000), _257, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._regionTex;
        _265 = WaveReadLaneFirst(_264);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
        _272 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_265 < (uint)65000), _265, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticPointClamp, float2((((_204.x + -0.5f) * 0.0005f) + ((_184 + 16384.0f) * 4.8828126e-05f)), ((1.0f - ((_186 + 11264.0f) * 4.8828126e-05f)) + ((_204.y + -0.5f) * 0.0005f))));
        _307 = and((((int)((uint)(_272.x * 255.0f))) == _88), (((int)((uint)(_272.y * 255.0f))) == _97));
        _308 = (_77 * 300.0f);
      } else {
        _292 = ((_204.x + -0.5f) * 10.0f) + _184;
        _293 = ((_204.y + -0.5f) * 10.0f) + _185;
        _294 = ((_204.z + -0.5f) * 10.0f) + _186;
        _307 = and((_294 > _123), and((_294 < _110), and((_293 > _122), and((_293 < _109), and((_292 < _108), (_292 > _121))))));
        _308 = (min((_242 * 2.0f), 300.0f) * _77);
      }
      if (_307) {
        // [sem: _3__36__0__0__g_specularAO_sampleLod]
        _312 = __3__36__0__0__g_specularAO.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
        _314 = WaveReadLaneFirst(_26);
        // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
        _321 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_314 < (uint)170000), _314, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainColor;
        _322 = WaveReadLaneFirst(_321);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
        _325 = (float)((uint)((uint)(((uint)((uint)(_322)) >> 16) & 255)));
        _328 = (float)((uint)((uint)(((uint)((uint)(_322)) >> 8) & 255)));
        _330 = (float)((uint)((uint)(_322 & 255)));
        _359 = _exposure0.x;
        _360 = max(0.001f, _359);
        _361 = select(((_325 * 0.003921569f) < 0.04045f), (_325 * 0.000303527f), exp2(log2((_325 * 0.003717127f) + 0.052132703f) * 2.4f)) / _360;
        _362 = select(((_328 * 0.003921569f) < 0.04045f), (_328 * 0.000303527f), exp2(log2((_328 * 0.003717127f) + 0.052132703f) * 2.4f)) / _360;
        _363 = select(((_330 * 0.003921569f) < 0.04045f), (_330 * 0.000303527f), exp2(log2((_330 * 0.003717127f) + 0.052132703f) * 2.4f)) / _360;
        _365 = min(max(_308, 0.0f), 30.0f);
        _367 = _mainPosition.x;
        _368 = _mainPosition.y;
        _369 = _mainPosition.z;
        _379 = (_184 - _367) + (_365 * (_204.z + -0.5f));
        _380 = (_185 - _368) + (_365 * (_204.w + -0.5f));
        _381 = (_186 - _369) + (_365 * (_204.x + -0.5f));
        _383 = saturate(_308) * 30.0f;
        _389 = sqrt(((_379 * _379) + (_380 * _380)) + (_381 * _381));
        _402 = ((1.0f - saturate(floor(_389 / _308))) * saturate(((_383 - _308) + _389) / _383)) * saturate((1.0f - _77) * 10.0f);
        _410 = log2(_402) * min(max((100.0f - (saturate(_389 * 0.01f) * 100.0f)), 10.0f), 30.0f);
        _413 = exp2(_410 * 0.25f);
        _416 = ((8.0f - _413) * exp2(_410)) + _413;
        _420 = _402 * 0.5f;
        if (!(_312.w < 0.2f)) {
          if (!(_312.w < 0.3f)) {
            if (!(_312.w < 0.4f)) {
              _431 = (_361 * _312.w);
              _432 = (_362 * _312.w);
              _433 = (_363 * _312.w);
            } else {
              _431 = _66;
              _432 = _67;
              _433 = _363;
            }
          } else {
            _431 = _66;
            _432 = _362;
            _433 = _68;
          }
        } else {
          _431 = _361;
          _432 = _67;
          _433 = _68;
        }
        _435 = _bufferSizeAndInvSize.x;
        _436 = _bufferSizeAndInvSize.y;
        _449 = (float)((bool)((uint)((int)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_435 * TEXCOORD.x) + -0.5f))), ((int)((uint)((_436 * TEXCOORD.y) + -0.5f))), 0)))).x) & 127) + (int)(-51)) > (uint)16));
        _462 = _449 * _413;
        _469 = (_462 * (((((_431 + -1.0f) * 0.025f) + 1.0f) * _66) - _66)) + _66;
        _470 = (_462 * (((((_432 + -1.0f) * 0.025f) + 1.0f) * _67) - _67)) + _67;
        _471 = (_462 * (((((_433 + -1.0f) * 0.025f) + 1.0f) * _68) - _68)) + _68;
        _474 = ((_449 * 0.19999999f) + 0.6f) * _420;
        _475 = 0.001f / _360;
        _482 = ((_475 - _469) * _474) + _469;
        _483 = ((_475 - _470) * _474) + _470;
        _484 = ((_475 - _471) * _474) + _471;
        _485 = _449 * _420;
        _496 = ((((_416 * _361) - _482) * _485) + _482);
        _497 = ((((_416 * _362) - _483) * _485) + _483);
        _498 = ((((_416 * _363) - _484) * _485) + _484);
      } else {
        _496 = _66;
        _497 = _67;
        _498 = _68;
      }
    }
  } else {
    _496 = _66;
    _497 = _67;
    _498 = _68;
  }
  _499 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
  _506 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_499 < (uint)170000), _499, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainCharacterRatio;
  _507 = WaveReadLaneFirst(_506);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
  _508 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
  _515 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_508 < (uint)170000), _508, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainGimmickRatio;
  _516 = WaveReadLaneFirst(_515);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
  if (or((_507 >= 0.001f), (_516 >= 0.001f))) {
    // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _523 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(TEXCOORD.x, TEXCOORD.y));
    _534 = (pow(_523.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _535 = (pow(_523.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _536 = (pow(_523.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    if (!(_523.w == 0.0f)) {
      _576 = ((((exp2(log2(max(0.0f, (_534 + -0.8359375f)) / (18.851562f - (_534 * 18.6875f))) * 6.277395f) * 10000.0f) - _496) * _523.w) + _496);
      _577 = ((((exp2(log2(max(0.0f, (_535 + -0.8359375f)) / (18.851562f - (_535 * 18.6875f))) * 6.277395f) * 10000.0f) - _497) * _523.w) + _497);
      _578 = ((((exp2(log2(max(0.0f, (_536 + -0.8359375f)) / (18.851562f - (_536 * 18.6875f))) * 6.277395f) * 10000.0f) - _498) * _523.w) + _498);
    } else {
      _576 = _496;
      _577 = _497;
      _578 = _498;
    }
  } else {
    _576 = _496;
    _577 = _497;
    _578 = _498;
  }
  _579 = (uint)(SV_Position.y);
  _581 = _etcParams.y;
  if (_581 == 1.0f) {
    _592 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _579, 0)))).x) & 127)))) + 0.5f);
  } else {
    _592 = 1.0f;
  }
  _594 = _localToneMappingParams.w;
  _595 = (_594 > 0.0f);
  if (_595) {
    _598 = _exposure0.x;
    _600 = _userImageAdjust.z;
    _601 = _600 * _598;
    _624 = _slopeParams.x;
    _625 = _slopeParams.y;
    _626 = _slopeParams.z;
    _628 = _offsetParams.x;
    _629 = _offsetParams.y;
    _630 = _offsetParams.z;
    _632 = _powerParams.x;
    _633 = _powerParams.y;
    _634 = _powerParams.z;
    _650 = exp2(log2(max(0.0f, (((_601 * max(0.0f, (((_576 * 1.70505f) - (_577 * 0.62179f)) - (_578 * 0.08326f)))) * _624) + _628))) * _632);
    _651 = exp2(log2(max(0.0f, (((max(0.0f, (((_577 * 1.1408f) - (_576 * 0.13026f)) - (_578 * 0.01055f))) * _601) * _625) + _629))) * _633);
    _652 = exp2(log2(max(0.0f, (((max(0.0f, (((_576 * -0.024f) - (_577 * 0.12897f)) + (_578 * 1.15297f))) * _601) * _626) + _630))) * _634);
    _653 = _powerParams.w;
    _654 = dot(float3(_650, _651, _652), float3(0.212671f, 0.71516f, 0.072169f));
    _661 = ((_650 - _654) * _653) + _654;
    _662 = ((_651 - _654) * _653) + _654;
    _663 = ((_652 - _654) * _653) + _654;
    _682 = min(max(log2(mad(_663, 0.079223745f, mad(_662, 0.0784336f, (_661 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _683 = min(max(log2(mad(_663, 0.07916613f, mad(_662, 0.87846863f, (_661 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _684 = min(max(log2(mad(_663, 0.879143f, mad(_662, 0.0784336f, (_661 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _685 = _682 * 0.060606062f;
    _686 = _683 * 0.060606062f;
    _687 = _684 * 0.060606062f;
    _688 = _685 * _685;
    _689 = _686 * _686;
    _690 = _687 * _687;
    _736 = min(0.0f, (-0.0f - (((_682 * 0.0072181816f) + ((_688 * 0.4298f) + (((_688 * _688) * ((31.96f - (_682 * 2.4327273f)) + (_688 * 15.5f))) - ((_682 * 0.41624245f) * _688)))) + -0.00232f)));
    _737 = min(0.0f, (-0.0f - (((_683 * 0.0072181816f) + ((_689 * 0.4298f) + (((_689 * _689) * ((31.96f - (_683 * 2.4327273f)) + (_689 * 15.5f))) - ((_683 * 0.41624245f) * _689)))) + -0.00232f)));
    _738 = min(0.0f, (-0.0f - (((_684 * 0.0072181816f) + ((_690 * 0.4298f) + (((_690 * _690) * ((31.96f - (_684 * 2.4327273f)) + (_690 * 15.5f))) - ((_684 * 0.41624245f) * _690)))) + -0.00232f)));
    _739 = -0.0f - _736;
    _740 = -0.0f - _737;
    _741 = -0.0f - _738;
    _742 = dot(float3(_739, _740, _741), float3(0.2126f, 0.7152f, 0.0722f));
    _744 = _exposure2.x;
    _746 = _nightToneParm;
    if (_746 == 1) {
      _750 = _time.w;
      _759 = exp2(exp2(log2(abs((_750 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _760 = -0.79999995f / _759;
      _761 = -1.2f / _759;
      _762 = 0.20000005f / _759;
      _768 = saturate((_744 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _771 = saturate((_744 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _778 = (_760 + 1.4f) + (_771 * (-0.39999998f - _760));
      _779 = (_761 + 1.6f) + (_771 * (-0.6f - _761));
      _780 = (_762 + 0.9f) + (_771 * (0.5f - _762));
      _797 = (lerp(_779, 1.2f, _768));  // [sem: blended]
      _798 = (lerp(_778, 1.0f, _768));  // [sem: blended]
      _799 = (lerp(_780, 1.4f, _768));  // [sem: blended]
    } else {
      _797 = ((saturate((_744 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _798 = 1.0f;  // [sem: blended]
      _799 = 1.4f;  // [sem: blended]
    }
    _809 = 1.0f - _797;
    _834 = ((exp2(log2(((saturate((_736 * _736) * _739) * _809) + _797) * _739) * _798) - _742) * _799) + _742;
    _835 = ((exp2(log2(((saturate((_737 * _737) * _740) * _809) + _797) * _740) * _798) - _742) * _799) + _742;
    _836 = ((exp2(log2(((saturate((_738 * _738) * _741) * _809) + _797) * _741) * _798) - _742) * _799) + _742;
    _855 = saturate(exp2(log2(mad(_836, -0.09902974f, mad(_835, -0.09802088f, (_834 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _856 = saturate(exp2(log2(mad(_836, -0.098961174f, mad(_835, 1.1519032f, (_834 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _857 = saturate(exp2(log2(mad(_836, 1.1510737f, mad(_835, -0.09804345f, (_834 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _858 = _etcParams.z;
    if (_858 == 0.0f) {
      _861 = _etcParams.w;
      _863 = 1.0f - abs(_861);
      _867 = saturate(_861);  // [sem: _861_sat]
      _868 = (_863 * _855) + _867;
      _869 = (_863 * _856) + _867;
      _870 = (_863 * _857) + _867;
      _872 = _colorGradingParams.w;
      if (_872 > 0.0f) {
        _875 = saturate(_872);  // [sem: _872_sat]
        _892 = (((max(0.0f, (1.0f - _868)) - _868) * _875) + _868);
        _893 = (((max(0.0f, (1.0f - _869)) - _869) * _875) + _869);
        _894 = (((max(0.0f, (1.0f - _870)) - _870) * _875) + _870);
      } else {
        _892 = _868;
        _893 = _869;
        _894 = _870;
      }
      _895 = _userImageAdjust.x;
      _896 = _userImageAdjust.y;
      _900 = _896 + 1.0f;
      _904 = _895 + 0.5f;
      _905 = ((_892 + -0.5f) * _900) + _904;
      _906 = ((_893 + -0.5f) * _900) + _904;
      _907 = ((_894 + -0.5f) * _900) + _904;
      _909 = _colorBlind0.x;
      _910 = _colorBlind0.y;
      _911 = _colorBlind0.z;
      _913 = _colorBlind1.x;
      _914 = _colorBlind1.y;
      _915 = _colorBlind1.z;
      _917 = _colorBlind2.x;
      _918 = _colorBlind2.y;
      _919 = _colorBlind2.z;
      _932 = _userImageAdjust.w;
      _937 = 2.2f / ((min(max(_932, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _948 = exp2(log2(saturate(mad(_911, _907, mad(_910, _906, (_909 * _905))))) * _937);
      _949 = exp2(log2(saturate(mad(_915, _907, mad(_914, _906, (_913 * _905))))) * _937);
      _950 = exp2(log2(saturate(mad(_919, _907, mad(_918, _906, (_917 * _905))))) * _937);
    } else {
      _948 = _855;
      _949 = _856;
      _950 = _857;
    }
  } else {
    _948 = _576;
    _949 = _577;
    _950 = _578;
  }
  if (_581 > 1.0f) {
    _959 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _960 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _964 = saturate(1.0f - (dot(float2(_959, _960), float2(_959, _960)) * saturate(_581 + -1.0f)));  // [sem: expr_sat]
    _969 = (_964 * _948);
    _970 = (_964 * _949);
    _971 = (_964 * _950);
  } else {
    _969 = _948;
    _970 = _949;
    _971 = _950;
  }
  _972 = _etcParams.z;
  if (and(_595, (_972 > 0.0f))) {
    _1001 = select((_969 <= 0.0031308f), (_969 * 12.92f), (((pow(_969, 0.41666666f)) * 1.055f) + -0.055f));
    _1002 = select((_970 <= 0.0031308f), (_970 * 12.92f), (((pow(_970, 0.41666666f)) * 1.055f) + -0.055f));
    _1003 = select((_971 <= 0.0031308f), (_971 * 12.92f), (((pow(_971, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1001 = _969;
    _1002 = _970;
    _1003 = _971;
  }
  if (!(!(_581 >= 1.0f))) {
    _1007 = _viewDir.w;
    _1008 = (float)((uint)((uint)(_579)));
    if (!(_1008 < _1007)) {
      _1012 = _screenSizeAndInvSize.y;
      if (!(_1008 >= (_1012 - _1007))) {
        _1017 = _1001;
        _1018 = _1002;
        _1019 = _1003;
      } else {
        _1017 = 0.0f;
        _1018 = 0.0f;
        _1019 = 0.0f;
      }
    } else {
      _1017 = 0.0f;
      _1018 = 0.0f;
      _1019 = 0.0f;
    }
  } else {
    _1017 = _1001;
    _1018 = _1002;
    _1019 = _1003;
  }
  _1029 = exp2(log2(_1017 * 0.0001f) * 0.15930176f);
  _1030 = exp2(log2(_1018 * 0.0001f) * 0.15930176f);
  _1031 = exp2(log2(_1019 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_1029 * 18.6875f) + 1.0f)) * ((_1029 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_1030 * 18.6875f) + 1.0f)) * ((_1030 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_1031 * 18.6875f) + 1.0f)) * ((_1031 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _592;
  return SV_Target;
}
