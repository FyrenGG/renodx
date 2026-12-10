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
  int _33;
  float _40;
  float _41;
  bool _271;
  float _272;
  float _395;
  float _396;
  float _397;
  float _460;
  float _461;
  float _462;
  float _504;
  float _505;
  float _506;
  float _520;
  float _725;
  float _726;
  float _727;
  float _820;
  float _821;
  float _822;
  float _876;
  float _877;
  float _878;
  float _897;
  float _898;
  float _899;
  float _929;
  float _930;
  float _931;
  float _945;
  float _946;
  float _947;
  int _44;
  int _51;
  int _52;
  int _53;
  int _60;
  int _61;
  int _62;
  float _69;
  float _70;
  float _71;
  float _72;
  float _73;
  float _74;
  int _75;
  float _82;
  float _83;
  float _84;
  float _85;
  float _86;
  float _87;
  float _108;
  float _110;
  float _111;
  float _113;
  float _114;
  float _115;
  float _116;
  float _118;
  float _119;
  float _120;
  float _121;
  float _123;
  float _124;
  float _125;
  float _126;
  float _128;
  float _129;
  float _130;
  float _131;
  float _147;
  float _148;
  float _149;
  float _150;
  int _153;
  int _160;
  int _161;
  float4 _168;
  float _173;
  float _174;
  float _175;
  float _185;
  float _186;
  float _187;
  float _188;
  float _189;
  float _190;
  float _197;
  float _198;
  float _199;
  float _206;
  int _221;
  int _228;
  int _229;
  float4 _236;
  float _256;
  float _257;
  float _258;
  float4 _276;
  int _278;
  int _285;
  int _286;
  float _289;
  float _292;
  float _294;
  float _323;
  float _324;
  float _325;
  float _326;
  float _327;
  float _329;
  float _331;
  float _332;
  float _333;
  float _343;
  float _344;
  float _345;
  float _347;
  float _353;
  float _366;
  float _374;
  float _377;
  float _380;
  float _384;
  float _399;
  float _400;
  float _413;
  float _426;
  float _433;
  float _434;
  float _435;
  float _438;
  float _439;
  float _446;
  float _447;
  float _448;
  float _449;
  int _463;
  float _470;
  float _471;
  int _472;
  float _479;
  float _480;
  float4 _487;
  uint _507;
  float _509;
  float _522;
  bool _523;
  float _526;
  float _528;
  float _529;
  float _552;
  float _553;
  float _554;
  float _556;
  float _557;
  float _558;
  float _560;
  float _561;
  float _562;
  float _578;
  float _579;
  float _580;
  float _581;
  float _582;
  float _589;
  float _590;
  float _591;
  float _610;
  float _611;
  float _612;
  float _613;
  float _614;
  float _615;
  float _616;
  float _617;
  float _618;
  float _664;
  float _665;
  float _666;
  float _667;
  float _668;
  float _669;
  float _670;
  float _672;
  int _674;
  float _678;
  float _687;
  float _688;
  float _689;
  float _690;
  float _696;
  float _699;
  float _706;
  float _707;
  float _708;
  float _737;
  float _762;
  float _763;
  float _764;
  float _783;
  float _784;
  float _785;
  float _786;
  float _789;
  float _791;
  float _795;
  float _796;
  float _797;
  float _798;
  float _800;
  float _803;
  float _823;
  float _824;
  float _828;
  float _832;
  float _833;
  float _834;
  float _835;
  float _837;
  float _838;
  float _839;
  float _841;
  float _842;
  float _843;
  float _845;
  float _846;
  float _847;
  float _860;
  float _865;
  float _887;
  float _888;
  float _892;
  float _900;
  float _935;
  float _936;
  float _940;
  _26 = _materialIndex;
  _29 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _33 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
  _40 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_33 < (uint)170000), _33, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainRegionRatio;
  _41 = WaveReadLaneFirst(_40);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
  if (!(!(_41 >= 0.001f))) {
    _44 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
    _51 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_44 < (uint)170000), _44, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainRegionNumberR;
    _52 = WaveReadLaneFirst(_51);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
    _53 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
    _60 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_53 < (uint)170000), _53, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainRegionNumberG;
    _61 = WaveReadLaneFirst(_60);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
    _62 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
    _69 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_62 < (uint)170000), _62, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainBoundBoxMax.x;
    // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
    _70 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_62 < (uint)170000), _62, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainBoundBoxMax.y;
    // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
    _71 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_62 < (uint)170000), _62, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainBoundBoxMax.z;
    _72 = WaveReadLaneFirst(_69);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
    _73 = WaveReadLaneFirst(_70);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
    _74 = WaveReadLaneFirst(_71);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
    _75 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
    _82 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_75 < (uint)170000), _75, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainBoundBoxMin.x;
    // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
    _83 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_75 < (uint)170000), _75, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainBoundBoxMin.y;
    // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
    _84 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_75 < (uint)170000), _75, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainBoundBoxMin.z;
    _85 = WaveReadLaneFirst(_82);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
    _86 = WaveReadLaneFirst(_83);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
    _87 = WaveReadLaneFirst(_84);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
    bool __defer_43_102 = false;
    if (!(((int)(_61) | (int)(_52)) == 0) || (and(and((!(_72 == 0.0f)), (!(_73 == 0.0f))), (!(_74 == 0.0f)))) || (and(and((!(_85 == 0.0f)), (!(_86 == 0.0f))), (!(_87 == 0.0f))))) {
      __defer_43_102 = true;
    } else {
      _460 = _29.x;
      _461 = _29.y;
      _462 = _29.z;
    }
    if (__defer_43_102) {
      _108 = (TEXCOORD.x * 2.0f) + -1.0f;
      _110 = 1.0f - (TEXCOORD.y * 2.0f);
      _111 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
      _113 = _invViewProj[0].x;
      _114 = _invViewProj[1].x;
      _115 = _invViewProj[2].x;
      _116 = _invViewProj[3].x;
      _118 = _invViewProj[0].y;
      _119 = _invViewProj[1].y;
      _120 = _invViewProj[2].y;
      _121 = _invViewProj[3].y;
      _123 = _invViewProj[0].z;
      _124 = _invViewProj[1].z;
      _125 = _invViewProj[2].z;
      _126 = _invViewProj[3].z;
      _128 = _invViewProj[0].w;
      _129 = _invViewProj[1].w;
      _130 = _invViewProj[2].w;
      _131 = _invViewProj[3].w;
      _147 = mad(_126, _111, mad(_121, _110, (_116 * _108))) + _131;
      _148 = (mad(_123, _111, mad(_118, _110, (_113 * _108))) + _128) / _147;
      _149 = (mad(_124, _111, mad(_119, _110, (_114 * _108))) + _129) / _147;
      _150 = (mad(_125, _111, mad(_120, _110, (_115 * _108))) + _130) / _147;
      _153 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
      _160 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_153 < (uint)170000), _153, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._noiseTex;
      _161 = WaveReadLaneFirst(_160);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
      _168 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_161 < (uint)65000), _161, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_148 * 0.02f), (_150 * 0.02f)));
      _173 = _72 - _85;
      _174 = _73 - _86;
      _175 = _74 - _87;
      bool __branch_chain_102;
      if (sqrt(((_174 * _174) + (_173 * _173)) + (_175 * _175)) < 0.01f) {
        __branch_chain_102 = true;
      } else {
        _185 = _mainPosition.x;
        _186 = _mainPosition.y;
        _187 = _mainPosition.z;
        _188 = _85 - _185;
        _189 = _86 - _186;
        _190 = _87 - _187;
        _197 = _72 - _185;
        _198 = _73 - _186;
        _199 = _74 - _187;
        _206 = max(sqrt(((_197 * _197) + (_198 * _198)) + (_199 * _199)), sqrt(((_188 * _188) + (_189 * _189)) + (_190 * _190)));
        if (_206 < 0.01f) {
          __branch_chain_102 = true;
        } else {
          __branch_chain_102 = false;
        }
      }
      if (__branch_chain_102) {
        _221 = WaveReadLaneFirst(_26);
        // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
        _228 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_221 < (uint)170000), _221, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._regionTex;
        _229 = WaveReadLaneFirst(_228);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
        _236 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_229 < (uint)65000), _229, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticPointClamp, float2((((_168.x + -0.5f) * 0.0005f) + ((_148 + 16384.0f) * 4.8828126e-05f)), ((1.0f - ((_150 + 11264.0f) * 4.8828126e-05f)) + ((_168.y + -0.5f) * 0.0005f))));
        _271 = and((((int)((uint)(_236.x * 255.0f))) == _52), (((int)((uint)(_236.y * 255.0f))) == _61));
        _272 = (_41 * 300.0f);
      } else {
        _256 = ((_168.x + -0.5f) * 10.0f) + _148;
        _257 = ((_168.y + -0.5f) * 10.0f) + _149;
        _258 = ((_168.z + -0.5f) * 10.0f) + _150;
        _271 = and((_258 > _87), and((_258 < _74), and((_257 > _86), and((_257 < _73), and((_256 < _72), (_256 > _85))))));
        _272 = (min((_206 * 2.0f), 300.0f) * _41);
      }
      if (_271) {
        // [sem: _3__36__0__0__g_specularAO_sampleLod]
        _276 = __3__36__0__0__g_specularAO.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y), 0.0f);
        _278 = WaveReadLaneFirst(_26);
        // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
        _285 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_278 < (uint)170000), _278, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainColor;
        _286 = WaveReadLaneFirst(_285);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
        _289 = (float)((uint)((uint)(((uint)((uint)(_286)) >> 16) & 255)));
        _292 = (float)((uint)((uint)(((uint)((uint)(_286)) >> 8) & 255)));
        _294 = (float)((uint)((uint)(_286 & 255)));
        _323 = _exposure0.x;
        _324 = max(0.001f, _323);
        _325 = select(((_289 * 0.003921569f) < 0.04045f), (_289 * 0.000303527f), exp2(log2((_289 * 0.003717127f) + 0.052132703f) * 2.4f)) / _324;
        _326 = select(((_292 * 0.003921569f) < 0.04045f), (_292 * 0.000303527f), exp2(log2((_292 * 0.003717127f) + 0.052132703f) * 2.4f)) / _324;
        _327 = select(((_294 * 0.003921569f) < 0.04045f), (_294 * 0.000303527f), exp2(log2((_294 * 0.003717127f) + 0.052132703f) * 2.4f)) / _324;
        _329 = min(max(_272, 0.0f), 30.0f);
        _331 = _mainPosition.x;
        _332 = _mainPosition.y;
        _333 = _mainPosition.z;
        _343 = (_148 - _331) + (_329 * (_168.z + -0.5f));
        _344 = (_149 - _332) + (_329 * (_168.w + -0.5f));
        _345 = (_150 - _333) + (_329 * (_168.x + -0.5f));
        _347 = saturate(_272) * 30.0f;
        _353 = sqrt(((_343 * _343) + (_344 * _344)) + (_345 * _345));
        _366 = ((1.0f - saturate(floor(_353 / _272))) * saturate(((_347 - _272) + _353) / _347)) * saturate((1.0f - _41) * 10.0f);
        _374 = log2(_366) * min(max((100.0f - (saturate(_353 * 0.01f) * 100.0f)), 10.0f), 30.0f);
        _377 = exp2(_374 * 0.25f);
        _380 = ((8.0f - _377) * exp2(_374)) + _377;
        _384 = _366 * 0.5f;
        if (!(_276.w < 0.2f)) {
          if (!(_276.w < 0.3f)) {
            if (!(_276.w < 0.4f)) {
              _395 = (_325 * _276.w);
              _396 = (_326 * _276.w);
              _397 = (_327 * _276.w);
            } else {
              _395 = _29.x;
              _396 = _29.y;
              _397 = _327;
            }
          } else {
            _395 = _29.x;
            _396 = _326;
            _397 = _29.z;
          }
        } else {
          _395 = _325;
          _396 = _29.y;
          _397 = _29.z;
        }
        _399 = _bufferSizeAndInvSize.x;
        _400 = _bufferSizeAndInvSize.y;
        _413 = (float)((bool)((uint)((int)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_399 * TEXCOORD.x) + -0.5f))), ((int)((uint)((_400 * TEXCOORD.y) + -0.5f))), 0)))).x) & 127) + (int)(-51)) > (uint)16));
        _426 = _413 * _377;
        _433 = (_426 * (((((_395 + -1.0f) * 0.025f) + 1.0f) * _29.x) - _29.x)) + _29.x;
        _434 = (_426 * (((((_396 + -1.0f) * 0.025f) + 1.0f) * _29.y) - _29.y)) + _29.y;
        _435 = (_426 * (((((_397 + -1.0f) * 0.025f) + 1.0f) * _29.z) - _29.z)) + _29.z;
        _438 = ((_413 * 0.19999999f) + 0.6f) * _384;
        _439 = 0.001f / _324;
        _446 = ((_439 - _433) * _438) + _433;
        _447 = ((_439 - _434) * _438) + _434;
        _448 = ((_439 - _435) * _438) + _435;
        _449 = _413 * _384;
        _460 = ((((_380 * _325) - _446) * _449) + _446);
        _461 = ((((_380 * _326) - _447) * _449) + _447);
        _462 = ((((_380 * _327) - _448) * _449) + _448);
      } else {
        _460 = _29.x;
        _461 = _29.y;
        _462 = _29.z;
      }
    }
  } else {
    _460 = _29.x;
    _461 = _29.y;
    _462 = _29.z;
  }
  _463 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
  _470 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_463 < (uint)170000), _463, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainCharacterRatio;
  _471 = WaveReadLaneFirst(_470);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
  _472 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load]
  _479 = BindlessParameters_PostProcessKnowledgeGain_CD[((int)((uint)((uint)(select(((uint)_472 < (uint)170000), _472, 0))) + (uint)(0)))].BindlessParameters_PostProcessKnowledgeGain_CD._knowledgeGainGimmickRatio;
  _480 = WaveReadLaneFirst(_479);  // [sem: bindlessParameters_PostProcessKnowledgeGain_CD_load_derived]
  if (or((_471 >= 0.001f), (_480 >= 0.001f))) {
    // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _487 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(TEXCOORD.x, TEXCOORD.y));
    if (!(_487.w == 0.0f)) {
      _504 = (lerp(_460, _487.x, _487.w));  // [sem: blended]
      _505 = (lerp(_461, _487.y, _487.w));  // [sem: blended]
      _506 = (lerp(_462, _487.z, _487.w));  // [sem: blended]
    } else {
      _504 = _460;  // [sem: blended]
      _505 = _461;  // [sem: blended]
      _506 = _462;  // [sem: blended]
    }
  } else {
    _504 = _460;  // [sem: blended]
    _505 = _461;  // [sem: blended]
    _506 = _462;  // [sem: blended]
  }
  _507 = (uint)(SV_Position.y);
  _509 = _etcParams.y;
  if (_509 == 1.0f) {
    _520 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _507, 0)))).x) & 127)))) + 0.5f);
  } else {
    _520 = 1.0f;
  }
  _522 = _localToneMappingParams.w;
  _523 = (_522 > 0.0f);
  if (_523) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_504, _505, _506));
    _783 = _rndx_tonemapped_color.x;
    _784 = _rndx_tonemapped_color.y;
    _785 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _786 = _etcParams.z;
    if (_786 == 0.0f) {
      _789 = _etcParams.w;
      _791 = 1.0f - abs(_789);
      _795 = saturate(_789);  // [sem: _789_sat]
      _796 = (_791 * _783) + _795;
      _797 = (_791 * _784) + _795;
      _798 = (_791 * _785) + _795;
      _800 = _colorGradingParams.w;
      if (_800 > 0.0f) {
        _803 = saturate(_800);  // [sem: _800_sat]
        _820 = (((max(0.0f, (1.0f - _796)) - _796) * _803) + _796);
        _821 = (((max(0.0f, (1.0f - _797)) - _797) * _803) + _797);
        _822 = (((max(0.0f, (1.0f - _798)) - _798) * _803) + _798);
      } else {
        _820 = _796;
        _821 = _797;
        _822 = _798;
      }
      _823 = _userImageAdjust.x;
      _824 = _userImageAdjust.y;
      _828 = _824 + 1.0f;
      _832 = _823 + 0.5f;
      _833 = ((_820 + -0.5f) * _828) + _832;
      _834 = ((_821 + -0.5f) * _828) + _832;
      _835 = ((_822 + -0.5f) * _828) + _832;
      _837 = _colorBlind0.x;
      _838 = _colorBlind0.y;
      _839 = _colorBlind0.z;
      _841 = _colorBlind1.x;
      _842 = _colorBlind1.y;
      _843 = _colorBlind1.z;
      _845 = _colorBlind2.x;
      _846 = _colorBlind2.y;
      _847 = _colorBlind2.z;
      _860 = _userImageAdjust.w;
      _865 = 2.2f / ((min(max(_860, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _876 = exp2(log2(saturate(mad(_839, _835, mad(_838, _834, (_837 * _833))))) * _865);
      _877 = exp2(log2(saturate(mad(_843, _835, mad(_842, _834, (_841 * _833))))) * _865);
      _878 = exp2(log2(saturate(mad(_847, _835, mad(_846, _834, (_845 * _833))))) * _865);
    } else {
      _876 = _783;
      _877 = _784;
      _878 = _785;
    }
  } else {
    _876 = _504;
    _877 = _505;
    _878 = _506;
  }
  if (_509 > 1.0f) {
    _887 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _888 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_509 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _892 = saturate(1.0f - (dot(float2(_887, _888), float2(_887, _888)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _897 = (_892 * _876);
    _898 = (_892 * _877);
    _899 = (_892 * _878);
  } else {
    _897 = _876;
    _898 = _877;
    _899 = _878;
  }
  _900 = _etcParams.z;
  if (and(_523, (_900 > 0.0f))) {
    _929 = select((_897 <= 0.0031308f), (_897 * 12.92f), (((pow(_897, 0.41666666f)) * 1.055f) + -0.055f));
    _930 = select((_898 <= 0.0031308f), (_898 * 12.92f), (((pow(_898, 0.41666666f)) * 1.055f) + -0.055f));
    _931 = select((_899 <= 0.0031308f), (_899 * 12.92f), (((pow(_899, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _929 = _897;
    _930 = _898;
    _931 = _899;
  }
  if (!(!(_509 >= 1.0f))) {
    _935 = _viewDir.w;
    _936 = (float)((uint)((uint)(_507)));
    if (!(_936 < _935)) {
      _940 = _screenSizeAndInvSize.y;
      if (!(_936 >= (_940 - _935))) {
        _945 = _929;
        _946 = _930;
        _947 = _931;
      } else {
        _945 = 0.0f;
        _946 = 0.0f;
        _947 = 0.0f;
      }
    } else {
      _945 = 0.0f;
      _946 = 0.0f;
      _947 = 0.0f;
    }
  } else {
    _945 = _929;
    _946 = _930;
    _947 = _931;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_945, _946, _947), _sunDirection.y, _moonDirection.y);
    _945 = _rndx_final_color.x;
    _946 = _rndx_final_color.y;
    _947 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _945;
  SV_Target.y = _946;
  SV_Target.z = _947;
  SV_Target.w = _520;
  return SV_Target;
}
