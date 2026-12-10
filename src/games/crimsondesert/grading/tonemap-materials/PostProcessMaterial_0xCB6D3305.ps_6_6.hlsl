struct PostProcessAnamorphic_CDStruct {
  float _anamorphicProgress;
  uint _anamorphicPlayerColor;
  uint _anamorphicBackgroundColor;
  uint _noiseTex;
  uint _milkyWayTexture;
  float _milkyWayRatio;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_specularAO : register(t52, space36);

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

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b25, space35) {
  float _sunLightIntensity : packoffset(c000.x);
  float _sunLightPreset : packoffset(c000.y);
  float _sunSizeAngle : packoffset(c000.z);
  float _sunSizeAngleCosine : packoffset(c000.w);
  float _sunDirY : packoffset(c001.x);
  float _moonLightIntensity : packoffset(c001.y);
  float _moonLightPreset : packoffset(c001.z);
  float _moonSizeAngle : packoffset(c001.w);
  float _moonSizeAngleCosine : packoffset(c002.x);
  float _moonDirY : packoffset(c002.y);
  float _earthAxisTilt : packoffset(c002.z);
  float _latitude : packoffset(c002.w);
  float _atmosphereSeaBaseline : packoffset(c003.x);
  float _atmosphereThickness : packoffset(c003.y);
  float _rayleighScaledHeight : packoffset(c003.z);
  uint _rayleighScatteringColor : packoffset(c003.w);
  float _mieScaledHeight : packoffset(c004.x);
  float _mieAerosolDensity : packoffset(c004.y);
  float _mieAerosolAbsorption : packoffset(c004.z);
  float _miePhaseConst : packoffset(c004.w);
  float _ozoneRatio : packoffset(c005.x);
  float _directionalLightLuminanceScale : packoffset(c005.y);
  float _distanceScale : packoffset(c005.z);
  float _heightFogDensity : packoffset(c005.w);
  float _heightFogBaseline : packoffset(c006.x);
  float _heightFogFalloff : packoffset(c006.y);
  float _heightFogScale : packoffset(c006.z);
  float _cloudBaseDensity : packoffset(c006.w);
  float _cloudBaseContrast : packoffset(c007.x);
  float _cloudBaseScale : packoffset(c007.y);
  float _cloudAlpha : packoffset(c007.z);
  float _cloudScrollMultiplier : packoffset(c007.w);
  float _cloudScatteringCoefficient : packoffset(c008.x);
  float _cloudPhaseConstFront : packoffset(c008.y);
  float _cloudPhaseConstBack : packoffset(c008.z);
  float _cloudAltitude : packoffset(c008.w);
  float _cloudThickness : packoffset(c009.x);
  float _cloudVisibleRange : packoffset(c009.y);
  float _cloudNear : packoffset(c009.z);
  float _cloudFadeRange : packoffset(c009.w);
  float _cloudDetailRatio : packoffset(c010.x);
  float _cloudDetailScale : packoffset(c010.y);
  float _cloudMultiRatio : packoffset(c010.z);
  float _cloudBeerPowderRatio : packoffset(c010.w);
  float _cloudCirrusAltitude : packoffset(c011.x);
  float _cloudCirrusDensity : packoffset(c011.y);
  float _cloudCirrusScale : packoffset(c011.z);
  float _cloudCirrusWeightR : packoffset(c011.w);
  float _cloudCirrusWeightG : packoffset(c012.x);
  float _cloudCirrusWeightB : packoffset(c012.y);
  float _cloudFlow : packoffset(c012.z);
  float _cloudSeed : packoffset(c012.w);
  float4 _volumeFogScatterColor : packoffset(c013.x);
  float4 _mieScatterColor : packoffset(c014.x);
  float _underwaterExtinctionStartDepth : packoffset(c015.x);
  float _underwaterExtinctionEndDepth : packoffset(c015.y);
  float _underwaterLightExtinction : packoffset(c015.z);
  float _inverseExposureBoostMax : packoffset(c015.w);
  float4 _underwatertExtinctionScale : packoffset(c016.x);
  float4 _heightFogNoiseRange_reserved : packoffset(c017.x);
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

struct BindlessParameters_PostProcessAnamorphic_CD {
  PostProcessAnamorphic_CDStruct BindlessParameters_PostProcessAnamorphic_CD;
};

typedef BindlessParameters_PostProcessAnamorphic_CD BindlessParameters_PostProcessAnamorphic_CD_t;
ConstantBuffer<BindlessParameters_PostProcessAnamorphic_CD_t> BindlessParameters_PostProcessAnamorphic_CD[] : register(b0, space100);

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
  int _33;
  float _35;
  float _36;
  float _37;
  float4 _40;
  float _50;
  float _51;
  float _52;
  float _77;
  float _78;
  float _79;
  float _81;
  float _82;
  float _83;
  float _85;
  float _87;
  float _89;
  float _90;
  float _91;
  float _92;
  float _94;
  float _95;
  float _96;
  float _97;
  float _99;
  float _100;
  float _101;
  float _102;
  float _104;
  float _105;
  float _106;
  float _107;
  float _123;
  float _127;
  float _131;
  int _134;
  int _141;
  int _142;
  float4 _149;
  float _152;
  float _153;
  float _156;
  float _157;
  uint2 _159;
  uint _174;
  int _176;
  float _184;
  float _185;
  float _187;
  float _188;
  float _189;
  float _200;
  float _201;
  float _270;
  float _812;
  float _821;
  float _822;
  float _823;
  float _928;
  float _929;
  float _930;
  float _953;
  float _1156;
  float _1157;
  float _1158;
  float _1251;
  float _1252;
  float _1253;
  float _1307;
  float _1308;
  float _1309;
  float _1325;
  float _1326;
  float _1327;
  float _1357;
  float _1358;
  float _1359;
  float _1373;
  float _1374;
  float _1375;
  float _203;
  float _204;
  float _205;
  float _206;
  float _208;
  float _209;
  float _210;
  float _213;
  float _217;
  float _218;
  float _230;
  int _231;
  float _238;
  float _239;
  float _241;
  float _242;
  float _243;
  float _244;
  float _245;
  float _246;
  float _256;
  float _257;
  int _271;
  int _278;
  int _279;
  float _282;
  float _285;
  float _287;
  float _312;
  float _313;
  float _314;
  float _317;
  float _318;
  float4 _321;
  float _324;
  float _325;
  float _328;
  float _329;
  float _330;
  float _332;
  float _334;
  float _335;
  float _336;
  float _337;
  float _338;
  float _339;
  float _340;
  float _341;
  float _351;
  float _353;
  float _354;
  float _355;
  float _356;
  float _358;
  float _359;
  float _360;
  float _361;
  float _363;
  float _364;
  float _365;
  float _366;
  float _368;
  float _369;
  float _370;
  float _371;
  float _387;
  float _388;
  float _389;
  float _390;
  float _392;
  float _393;
  float _394;
  float _395;
  float _398;
  float _402;
  float _405;
  float _407;
  bool _410;
  bool _411;
  bool _412;
  bool _413;
  int _426;
  int _433;
  int _434;
  float4 _441;
  float _445;
  float _446;
  float _447;
  float _456;
  float _458;
  float _468;
  float _469;
  float _470;
  float _472;
  float _473;
  float _474;
  float _475;
  float _476;
  float _478;
  float _491;
  float _492;
  float _493;
  float _495;
  float _496;
  float _503;
  float _504;
  float _505;
  float _507;
  bool _522;
  float _527;
  float _528;
  float _538;
  float _539;
  float _540;
  float _553;
  float _565;
  float _572;
  float _573;
  float _574;
  float _587;
  float _599;
  float _603;
  float _607;
  float _608;
  float _609;
  float _613;
  int _620;
  float _627;
  float _628;
  float _641;
  float _642;
  float _643;
  float _644;
  float _646;
  float _653;
  float _654;
  float _655;
  float _656;
  float _662;
  int _671;
  int _678;
  int _679;
  float _689;
  float _690;
  float _691;
  float _697;
  float _701;
  int _702;
  int _709;
  int _710;
  float _713;
  float _716;
  float _718;
  float _750;
  float _751;
  float _752;
  float _753;
  float _754;
  int _756;
  int _760;
  int _774;
  float _788;
  float _789;
  int _799;
  bool _807;
  float _813;
  uint _831;
  uint _832;
  uint4 _834;
  float4 _837;
  float _855;
  float _856;
  float _857;
  float _859;
  float _860;
  float _861;
  float _862;
  float _865;
  float _866;
  float _869;
  float _870;
  float _874;
  float _876;
  float _877;
  float _878;
  float _879;
  float _881;
  float _884;
  float _885;
  float _886;
  float _887;
  float _896;
  float _900;
  float _904;
  float _906;
  float _911;
  float _912;
  float _913;
  float _920;
  float _937;
  float _938;
  float _939;
  uint _940;
  float _942;
  float _955;
  bool _956;
  float _959;
  float _960;
  float _983;
  float _984;
  float _985;
  float _987;
  float _988;
  float _989;
  float _991;
  float _992;
  float _993;
  float _1009;
  float _1010;
  float _1011;
  float _1012;
  float _1013;
  float _1020;
  float _1021;
  float _1022;
  float _1041;
  float _1042;
  float _1043;
  float _1044;
  float _1045;
  float _1046;
  float _1047;
  float _1048;
  float _1049;
  float _1095;
  float _1096;
  float _1097;
  float _1098;
  float _1099;
  float _1100;
  float _1101;
  float _1103;
  int _1105;
  float _1109;
  float _1118;
  float _1119;
  float _1120;
  float _1121;
  float _1127;
  float _1130;
  float _1137;
  float _1138;
  float _1139;
  float _1168;
  float _1193;
  float _1194;
  float _1195;
  float _1214;
  float _1215;
  float _1216;
  float _1217;
  float _1220;
  float _1222;
  float _1226;
  float _1227;
  float _1228;
  float _1229;
  float _1231;
  float _1234;
  float _1254;
  float _1255;
  float _1259;
  float _1263;
  float _1264;
  float _1265;
  float _1266;
  float _1268;
  float _1269;
  float _1270;
  float _1272;
  float _1273;
  float _1274;
  float _1276;
  float _1277;
  float _1278;
  float _1291;
  float _1296;
  float _1315;
  float _1316;
  float _1320;
  float _1328;
  float _1363;
  float _1364;
  float _1368;
  float _1385;
  float _1386;
  float _1387;
  _33 = _materialIndex;
  _35 = _srcTargetSizeAndInv.x;
  _36 = _srcTargetSizeAndInv.y;
  _37 = _35 / _36;
  _40 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _50 = (pow(_40.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _51 = (pow(_40.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _52 = (pow(_40.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _77 = exp2(log2(max(0.0f, (_50 + -0.8359375f)) / (18.851562f - (_50 * 18.6875f))) * 6.277395f) * 10000.0f;
  _78 = exp2(log2(max(0.0f, (_51 + -0.8359375f)) / (18.851562f - (_51 * 18.6875f))) * 6.277395f) * 10000.0f;
  _79 = exp2(log2(max(0.0f, (_52 + -0.8359375f)) / (18.851562f - (_52 * 18.6875f))) * 6.277395f) * 10000.0f;
  _81 = (TEXCOORD.x * 2.0f) + -1.0f;
  _82 = TEXCOORD.y * 2.0f;
  _83 = 1.0f - _82;
  _85 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_depth_sample]
  _87 = max(1e-07f, _85.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
  _89 = _invViewProj[0].x;
  _90 = _invViewProj[1].x;
  _91 = _invViewProj[2].x;
  _92 = _invViewProj[3].x;
  _94 = _invViewProj[0].y;
  _95 = _invViewProj[1].y;
  _96 = _invViewProj[2].y;
  _97 = _invViewProj[3].y;
  _99 = _invViewProj[0].z;
  _100 = _invViewProj[1].z;
  _101 = _invViewProj[2].z;
  _102 = _invViewProj[3].z;
  _104 = _invViewProj[0].w;
  _105 = _invViewProj[1].w;
  _106 = _invViewProj[2].w;
  _107 = _invViewProj[3].w;
  _123 = mad(_102, _87, mad(_97, _83, (_92 * _81))) + _107;
  _127 = 5.0f / _37;
  _131 = _time.x;
  _134 = WaveReadLaneFirst(_33);
  // [sem: bindlessParameters_PostProcessAnamorphic_CD_load]
  _141 = BindlessParameters_PostProcessAnamorphic_CD[((int)((uint)((uint)(select(((uint)_134 < (uint)170000), _134, 0))) + (uint)(0)))].BindlessParameters_PostProcessAnamorphic_CD._noiseTex;
  _142 = WaveReadLaneFirst(_141);  // [sem: bindlessParameters_PostProcessAnamorphic_CD_load_derived]
  _149 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_142 < (uint)65000), _142, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_127 * TEXCOORD.x), ((_131 * 0.1f) + (_127 * TEXCOORD.y))));
  _152 = _149.x + -0.2f;
  _153 = _149.y + -0.2f;
  _156 = (_152 * 0.002f) + TEXCOORD.x;
  _157 = (_153 * 0.005f) + TEXCOORD.y;
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_159.x, _159.y);
  // [sem: _3__36__0__0__g_CustomRenderPassValue_load]
  _174 = __3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_159.x))))))) + 0.5f) * _156)), ((int)((((float)((int)((int)((float)((int)((int)(_159.y))))))) + 0.5f) * _157)), 0));
  _176 = _174.x & 255;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _184 = (((float)((uint)((uint)((uint)((uint)(_174.x)) >> 20)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _185 = (((float)((uint)((uint)(((uint)((uint)(_174.x)) >> 8) & 4095)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _187 = 1.0f - abs(_184);
  _188 = abs(_185);
  _189 = _187 - _188;
  if (!(_189 >= 0.0f)) {
    _200 = (select((_184 >= 0.0f), 1.0f, -1.0f) * (1.0f - _188));
    _201 = (select((_185 >= 0.0f), 1.0f, -1.0f) * _187);
  } else {
    _200 = _184;
    _201 = _185;
  }
  _203 = rsqrt(dot(float3(_200, _201, _189), float3(_200, _201, _189)));  // [sem: invLength]
  _204 = _203 * _200;
  _205 = _203 * _201;
  _206 = _203 * _189;
  _208 = rsqrt(dot(float3(_204, _205, _206), float3(_204, _205, _206)));  // [sem: invLength]
  _209 = _208 * _204;
  _210 = _208 * _205;
  _213 = _nearFarProj.x;
  _217 = _customRenderPassSizeInvSize.x;
  _218 = _customRenderPassSizeInvSize.y;
  // [sem: expr_sat]
  _230 = saturate((((_213 / _87) + 0.05f) - (_213 / max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_217 * _156)), ((int)(_218 * _157)), 0)))).x)))) * 50.0f);
  _231 = WaveReadLaneFirst(_33);
  // [sem: bindlessParameters_PostProcessAnamorphic_CD_load]
  _238 = BindlessParameters_PostProcessAnamorphic_CD[((int)((uint)((uint)(select(((uint)_231 < (uint)170000), _231, 0))) + (uint)(0)))].BindlessParameters_PostProcessAnamorphic_CD._anamorphicProgress;
  _239 = WaveReadLaneFirst(_238);  // [sem: bindlessParameters_PostProcessAnamorphic_CD_load_derived]
  _241 = _mainPosition.x;
  _242 = _mainPosition.y;
  _243 = _mainPosition.z;
  _244 = ((mad(_99, _87, mad(_94, _83, (_89 * _81))) + _104) / _123) - _241;
  _245 = ((mad(_100, _87, mad(_95, _83, (_90 * _81))) + _105) / _123) - _242;
  _246 = ((mad(_101, _87, mad(_96, _83, (_91 * _81))) + _106) / _123) - _243;
  _256 = saturate(sqrt(((_244 * _244) + (_245 * _245)) + (_246 * _246)) / max(0.001f, (_239 * 300.0f)));  // [sem: expr_sat]
  _257 = 1.0f - _256;
  if (_257 > 0.0f) {
    _270 = ((saturate((_239 * 2.0f) + -1.0f) * _256) + _257);
  } else {
    _270 = (pow(_239, 0.25f));
  }
  _271 = WaveReadLaneFirst(_33);
  // [sem: bindlessParameters_PostProcessAnamorphic_CD_load]
  _278 = BindlessParameters_PostProcessAnamorphic_CD[((int)((uint)((uint)(select(((uint)_271 < (uint)170000), _271, 0))) + (uint)(0)))].BindlessParameters_PostProcessAnamorphic_CD._anamorphicBackgroundColor;
  _279 = WaveReadLaneFirst(_278);  // [sem: bindlessParameters_PostProcessAnamorphic_CD_load_derived]
  _282 = (float)((uint)((uint)(((uint)((uint)(_279)) >> 16) & 255)));
  _285 = (float)((uint)((uint)(((uint)((uint)(_279)) >> 8) & 255)));
  _287 = (float)((uint)((uint)(_279 & 255)));
  _312 = select(((_282 * 0.003921569f) < 0.04045f), (_282 * 0.000303527f), exp2(log2((_282 * 0.003717127f) + 0.052132703f) * 2.4f));
  _313 = select(((_285 * 0.003921569f) < 0.04045f), (_285 * 0.000303527f), exp2(log2((_285 * 0.003717127f) + 0.052132703f) * 2.4f));
  _314 = select(((_287 * 0.003921569f) < 0.04045f), (_287 * 0.000303527f), exp2(log2((_287 * 0.003717127f) + 0.052132703f) * 2.4f));
  _317 = TEXCOORD.x - (_152 * 0.001f);
  _318 = TEXCOORD.y - (_153 * 0.0025f);
  _321 = __3__36__0__0__g_specularAO.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_317, _318), 0.0f);  // [sem: _3__36__0__0__g_specularAO_sampleLod]
  _324 = _earthAxisTilt;
  _325 = _latitude;
  _328 = ((_324 + 90.0f) - _325) * 0.017453292f;
  _329 = sin(_328);
  _330 = cos(_328);
  _332 = _time.w;
  _334 = (_332 * 0.2617994f) + -3.1415927f;
  _335 = sin(_334);
  _336 = cos(_334);
  _337 = 1.0f - _336;
  _338 = _337 * _329;
  _339 = _337 * _330;
  _340 = _335 * _329;
  _341 = _335 * _330;
  _351 = ((1.0f - TEXCOORD.y) * 2.0f) + -1.0f;
  _353 = _invViewProjRelative[0].x;
  _354 = _invViewProjRelative[1].x;
  _355 = _invViewProjRelative[2].x;
  _356 = _invViewProjRelative[3].x;
  _358 = _invViewProjRelative[0].y;
  _359 = _invViewProjRelative[1].y;
  _360 = _invViewProjRelative[2].y;
  _361 = _invViewProjRelative[3].y;
  _363 = _invViewProjRelative[0].z;
  _364 = _invViewProjRelative[1].z;
  _365 = _invViewProjRelative[2].z;
  _366 = _invViewProjRelative[3].z;
  _368 = _invViewProjRelative[0].w;
  _369 = _invViewProjRelative[1].w;
  _370 = _invViewProjRelative[2].w;
  _371 = _invViewProjRelative[3].w;
  _387 = (_371 + _366) + mad(_361, _351, (_356 * _81));
  _388 = ((mad(_358, _351, (_353 * _81)) + _363) + _368) / _387;
  _389 = ((_369 + _364) + mad(_359, _351, (_354 * _81))) / _387;
  _390 = ((_370 + _365) + mad(_360, _351, (_355 * _81))) / _387;
  _392 = rsqrt(dot(float3(_388, _389, _390), float3(_388, _389, _390)));  // [sem: invLength]
  _393 = _392 * _388;
  _394 = _392 * _389;
  _395 = _392 * _390;
  _398 = mad((-0.0f - _340), _395, mad(_341, _394, (_393 * _336)));
  _402 = mad((_339 * _329), _395, mad(((_338 * _329) + _336), _394, (-0.0f - (_341 * _393))));
  _405 = mad(((_339 * _330) + _336), _395, mad((_338 * _330), _394, (_393 * _340)));
  _407 = atan(_405 / _398);
  _410 = (_398 < 0.0f);
  _411 = (_398 == 0.0f);
  _412 = (_405 >= 0.0f);
  _413 = (_405 < 0.0f);
  _426 = WaveReadLaneFirst(_33);
  // [sem: bindlessParameters_PostProcessAnamorphic_CD_load]
  _433 = BindlessParameters_PostProcessAnamorphic_CD[((int)((uint)((uint)(select(((uint)_426 < (uint)170000), _426, 0))) + (uint)(0)))].BindlessParameters_PostProcessAnamorphic_CD._milkyWayTexture;
  _434 = WaveReadLaneFirst(_433);  // [sem: bindlessParameters_PostProcessAnamorphic_CD_load_derived]
  _441 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_434 < (uint)65000), _434, 0))) + (uint)(0)))].SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(select(and(_411, _412), 0.75f, select(and(_411, _413), 0.25f, ((select(and(_410, _413), (_407 + -3.1415927f), select(and(_410, _412), (_407 + 3.1415927f), _407)) * 0.15915494f) + 0.5f))), (acos(_402) * 0.31830987f)), 0.0f);
  _445 = _441.x + -0.06124608f;
  _446 = _441.y + -0.08228271f;
  _447 = _441.z + -0.099898756f;
  _456 = saturate(1.0f - (sqrt(((_445 * _445) + (_446 * _446)) + (_447 * _447)) * 4.0f));  // [sem: expr_sat]
  _458 = dot(float3(_441.x, _441.y, _441.z), float3(0.2126f, 0.7152f, 0.0722f)) * 2.0f;
  _468 = (((_458 * _312) - _441.x) * _456) + _441.x;
  _469 = (((_458 * _313) - _441.y) * _456) + _441.y;
  _470 = (((_458 * _314) - _441.z) * _456) + _441.z;
  _472 = saturate(_321.w * 1.4285715f);  // [sem: expr_sat]
  _473 = _472 * _312;
  _474 = _472 * _313;
  _475 = _472 * _314;
  _476 = _321.w * 10.0f;  // [sem: _3__36__0__0__g_specularAO_sampleLod_derived]
  _478 = saturate(_476 + -7.0f);  // [sem: expr_sat]
  _491 = ((saturate(_312 * 2.0f) - _473) * _478) + _473;
  _492 = ((saturate(_313 * 2.0f) - _474) * _478) + _474;
  _493 = ((saturate(_314 * 2.0f) - _475) * _478) + _475;
  _495 = saturate(_476 + -8.0f);  // [sem: expr_sat]
  _496 = _495 * _495;
  _503 = (_496 * (1.0f - _491)) + _491;
  _504 = ((0.75f - _492) * _496) + _492;
  _505 = ((0.55f - _493) * _496) + _493;
  _507 = saturate(_476 + -9.0f);  // [sem: expr_sat]
  _522 = or((_85.x < 1e-07f), (_85.x == 1.0f));
  _527 = _exposure0.x;
  _528 = max(0.001f, _527);
  _538 = (float)((int)((int)(_398 * 2000.0f)));
  _539 = (float)((int)((int)(_402 * 2000.0f)));
  _540 = (float)((int)((int)(_405 * 2000.0f)));
  _553 = frac((sin((_539 * 5.0000002e-05f) + (_538 * 0.0085f)) * 10000.0f) * (abs(sin((_539 * 0.0065f) + (_538 * 0.0005f))) + 0.1f));
  _565 = frac((sin((_553 * 17.0f) + (_540 * 5.0000002e-05f)) * 10000.0f) * (abs(sin(_553 + (_540 * 0.0065f))) + 0.1f));
  _572 = (float)((int)((int)(_398 * 1500.0f)));
  _573 = (float)((int)((int)(_402 * 1500.0f)));
  _574 = (float)((int)((int)(_405 * 1500.0f)));
  _587 = frac((sin((_573 * 6.666667e-05f) + (_572 * 0.011333333f)) * 10000.0f) * (abs(sin((_573 * 0.008666666f) + (_572 * 0.00066666666f))) + 0.1f));
  _599 = frac((sin((_587 * 17.0f) + (_574 * 6.666667e-05f)) * 10000.0f) * (abs(sin(_587 + (_574 * 0.008666666f))) + 0.1f));
  _603 = saturate((_565 + -0.7f) * 3.3333333f) * 1.5f;
  _607 = (_603 * _468) + _468;
  _608 = (_603 * _469) + _469;
  _609 = (_603 * _470) + _470;
  _613 = saturate((_599 + -0.98f) * 50.00005f) * 9.0f;
  _620 = WaveReadLaneFirst(_33);
  // [sem: bindlessParameters_PostProcessAnamorphic_CD_load]
  _627 = BindlessParameters_PostProcessAnamorphic_CD[((int)((uint)((uint)(select(((uint)_620 < (uint)170000), _620, 0))) + (uint)(0)))].BindlessParameters_PostProcessAnamorphic_CD._milkyWayRatio;
  _628 = WaveReadLaneFirst(_627);  // [sem: bindlessParameters_PostProcessAnamorphic_CD_load_derived]
  _641 = ((saturate((_599 + -0.9995f) * 1999.9065f) * 3.0f) + (saturate((_565 + -0.999f) * 1000.0129f) * 0.1f)) * 0.5f;
  _642 = _641 + (_628 * ((_607 * _613) + _607));
  _643 = _641 + (_628 * ((_608 * _613) + _608));
  _644 = _641 + (_628 * ((_609 * _613) + _609));
  _646 = saturate(_85.x * 5.0f);  // [sem: expr_sat]
  _653 = (((select(_522, 0.0f, ((((_312 * 0.1f) - _503) * _507) + _503)) / _528) - _642) * _646) + _642;
  _654 = (((select(_522, 0.0f, ((((_313 * 0.1f) - _504) * _507) + _504)) / _528) - _643) * _646) + _643;
  _655 = (((select(_522, 0.0f, ((((_314 * 0.1f) - _505) * _507) + _505)) / _528) - _644) * _646) + _644;
  _656 = 2.0f / _37;
  _662 = _time.x;
  _671 = WaveReadLaneFirst(_33);
  // [sem: bindlessParameters_PostProcessAnamorphic_CD_load]
  _678 = BindlessParameters_PostProcessAnamorphic_CD[((int)((uint)((uint)(select(((uint)_671 < (uint)170000), _671, 0))) + (uint)(0)))].BindlessParameters_PostProcessAnamorphic_CD._noiseTex;
  _679 = WaveReadLaneFirst(_678);  // [sem: bindlessParameters_PostProcessAnamorphic_CD_load_derived]
  _689 = _viewDir.x;
  _690 = _viewDir.y;
  _691 = _viewDir.z;
  // [sem: expr_sat]
  _697 = saturate(1.0f - dot(float3(_209, _210, (_208 * _206)), float3((-0.0f - _689), (-0.0f - _690), (-0.0f - _691))));
  // [sem: expr_sat]
  _701 = saturate((_697 * _697) + ((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_679 < (uint)65000), _679, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((((_209 * -0.1f) - (_149.x * 0.2f)) + (_656 * TEXCOORD.x)) + (_662 * 0.01f)), (((_210 * -0.1f) - (_149.y * 0.2f)) + (_656 * TEXCOORD.y)))))).w) * 0.5f));
  _702 = WaveReadLaneFirst(_33);
  // [sem: bindlessParameters_PostProcessAnamorphic_CD_load]
  _709 = BindlessParameters_PostProcessAnamorphic_CD[((int)((uint)((uint)(select(((uint)_702 < (uint)170000), _702, 0))) + (uint)(0)))].BindlessParameters_PostProcessAnamorphic_CD._anamorphicPlayerColor;
  _710 = WaveReadLaneFirst(_709);  // [sem: bindlessParameters_PostProcessAnamorphic_CD_load_derived]
  _713 = (float)((uint)((uint)(((uint)((uint)(_710)) >> 16) & 255)));
  _716 = (float)((uint)((uint)(((uint)((uint)(_710)) >> 8) & 255)));
  _718 = (float)((uint)((uint)(_710 & 255)));
  _750 = _exposure0.x;
  _751 = max(0.001f, _750);
  _752 = (select(((_713 * 0.003921569f) < 0.04045f), (_713 * 0.000303527f), exp2(log2((_713 * 0.003717127f) + 0.052132703f) * 2.4f)) * _701) / _751;
  _753 = (select(((_716 * 0.003921569f) < 0.04045f), (_716 * 0.000303527f), exp2(log2((_716 * 0.003717127f) + 0.052132703f) * 2.4f)) * _701) / _751;
  _754 = (select(((_718 * 0.003921569f) < 0.04045f), (_718 * 0.000303527f), exp2(log2((_718 * 0.003717127f) + 0.052132703f) * 2.4f)) * _701) / _751;
  _756 = _renderPassSelfPlayer;
  if ((_176 == _756) || ((!(_176 == _756)) && (_176 == (_renderPassTest)))) {
    _928 = (lerp(_653, _752, _230));  // [sem: blended]
    _929 = (lerp(_654, _753, _230));  // [sem: blended]
    _930 = (lerp(_655, _754, _230));  // [sem: blended]
  } else {
    _774 = _renderPassAnamorphicMural;
    if (_176 == _774) {
      _928 = (lerp(_653, _77, _230));  // [sem: blended]
      _929 = (lerp(_654, _78, _230));  // [sem: blended]
      _930 = (lerp(_655, _79, _230));  // [sem: blended]
    } else {
      _788 = _bufferSizeAndInvSize.x;
      _789 = _bufferSizeAndInvSize.y;
      _799 = (((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_788 * TEXCOORD.x) + -0.5f))), ((int)((uint)((_789 * TEXCOORD.y) + -0.5f))), 0)))).x) & 127;
      bool __defer_786_811 = false;
      if ((uint)((int)(_799) + (int)(-105)) < (uint)2) {
        _812 = 0.1f;
        __defer_786_811 = true;
      } else {
        _807 = (_799 == 107);
        if (or(_807, or((_799 == 26), ((uint)((int)(_799) + (int)(-27)) < (uint)2)))) {
          _812 = select(_807, 0.1f, 0.015f);
          __defer_786_811 = true;
        } else {
          _821 = _653;
          _822 = _654;
          _823 = _655;
        }
      }
      if (__defer_786_811) {
        _813 = _812 * _230;
        _821 = ((_813 * _752) + _653);
        _822 = ((_813 * _753) + _654);
        _823 = ((_813 * _754) + _655);
      }
      if ((uint)((int)(_799) + (int)(-51)) < (uint)17) {
        _831 = (uint)((_788 * _317) + -0.5f);
        _832 = (uint)((_789 * _318) + -0.5f);
        _834 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_831, _832, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
        _837 = __3__36__0__0__g_gbufferNormal.Load(int3(_831, _832, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
        _855 = (saturate(_837.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
        _856 = (saturate(_837.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
        _857 = (saturate(_837.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
        _859 = rsqrt(dot(float3(_855, _856, _857), float3(_855, _856, _857)));  // [sem: invLength]
        _860 = _859 * _855;
        _861 = _859 * _856;
        _862 = _857 * _859;
        _865 = (((float)((uint)((uint)(((uint)((uint)(_834.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
        _866 = (((float)((uint)((uint)(_834.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
        _869 = (_865 + _866) * 0.5f;
        _870 = (_865 - _866) * 0.5f;
        _874 = (1.0f - abs(_869)) - abs(_870);
        _876 = rsqrt(dot(float3(_869, _870, _874), float3(_869, _870, _874)));  // [sem: invLength]
        _877 = _876 * _869;
        _878 = _876 * _870;
        _879 = _876 * _874;
        _881 = select((_862 >= 0.0f), 1.0f, -1.0f);
        _884 = -0.0f - (1.0f / (_881 + _862));
        _885 = _861 * _884;
        _886 = _885 * _860;
        _887 = _881 * _860;
        _896 = mad(_879, _860, mad(_878, _886, ((((_887 * _860) * _884) + 1.0f) * _877)));
        _900 = mad(_879, _861, mad(_878, (_881 + (_885 * _861)), ((_877 * _881) * _886)));
        _904 = mad(_879, _862, mad(_878, (-0.0f - _861), (-0.0f - (_887 * _877))));
        _906 = rsqrt(dot(float3(_896, _900, _904), float3(_896, _900, _904)));  // [sem: invLength]
        _911 = _viewDir.x;
        _912 = _viewDir.y;
        _913 = _viewDir.z;
        _920 = (1.0f - saturate(dot(float3((_906 * _896), (_906 * _900), (_906 * _904)), float3((-0.0f - _911), (-0.0f - _912), (-0.0f - _913))))) * _230;
        _928 = ((_920 * _752) + _821);  // [sem: blended]
        _929 = ((_920 * _753) + _822);  // [sem: blended]
        _930 = ((_920 * _754) + _823);  // [sem: blended]
      } else {
        _928 = _821;  // [sem: blended]
        _929 = _822;  // [sem: blended]
        _930 = _823;  // [sem: blended]
      }
    }
  }
  _937 = ((_928 - _77) * _270) + _77;
  _938 = ((_929 - _78) * _270) + _78;
  _939 = ((_930 - _79) * _270) + _79;
  _940 = (uint)(SV_Position.y);
  _942 = _etcParams.y;
  if (_942 == 1.0f) {
    _953 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _940, 0)))).x) & 127)))) + 0.5f);
  } else {
    _953 = 1.0f;
  }
  _955 = _localToneMappingParams.w;
  _956 = (_955 > 0.0f);
  if (_956) {
    _959 = _userImageAdjust.z;
    _960 = _959 * _750;
    _983 = _slopeParams.x;
    _984 = _slopeParams.y;
    _985 = _slopeParams.z;
    _987 = _offsetParams.x;
    _988 = _offsetParams.y;
    _989 = _offsetParams.z;
    _991 = _powerParams.x;
    _992 = _powerParams.y;
    _993 = _powerParams.z;
    _1009 = exp2(log2(max(0.0f, (((_960 * max(0.0f, (((_937 * 1.70505f) - (_938 * 0.62179f)) - (_939 * 0.08326f)))) * _983) + _987))) * _991);
    _1010 = exp2(log2(max(0.0f, (((max(0.0f, (((_938 * 1.1408f) - (_937 * 0.13026f)) - (_939 * 0.01055f))) * _960) * _984) + _988))) * _992);
    _1011 = exp2(log2(max(0.0f, (((max(0.0f, (((_937 * -0.024f) - (_938 * 0.12897f)) + (_939 * 1.15297f))) * _960) * _985) + _989))) * _993);
    _1012 = _powerParams.w;
    _1013 = dot(float3(_1009, _1010, _1011), float3(0.212671f, 0.71516f, 0.072169f));
    _1020 = ((_1009 - _1013) * _1012) + _1013;
    _1021 = ((_1010 - _1013) * _1012) + _1013;
    _1022 = ((_1011 - _1013) * _1012) + _1013;
    _1041 = min(max(log2(mad(_1022, 0.079223745f, mad(_1021, 0.0784336f, (_1020 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1042 = min(max(log2(mad(_1022, 0.07916613f, mad(_1021, 0.87846863f, (_1020 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1043 = min(max(log2(mad(_1022, 0.879143f, mad(_1021, 0.0784336f, (_1020 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1044 = _1041 * 0.060606062f;
    _1045 = _1042 * 0.060606062f;
    _1046 = _1043 * 0.060606062f;
    _1047 = _1044 * _1044;
    _1048 = _1045 * _1045;
    _1049 = _1046 * _1046;
    _1095 = min(0.0f, (-0.0f - (((_1041 * 0.0072181816f) + ((_1047 * 0.4298f) + (((_1047 * _1047) * ((31.96f - (_1041 * 2.4327273f)) + (_1047 * 15.5f))) - ((_1041 * 0.41624245f) * _1047)))) + -0.00232f)));
    _1096 = min(0.0f, (-0.0f - (((_1042 * 0.0072181816f) + ((_1048 * 0.4298f) + (((_1048 * _1048) * ((31.96f - (_1042 * 2.4327273f)) + (_1048 * 15.5f))) - ((_1042 * 0.41624245f) * _1048)))) + -0.00232f)));
    _1097 = min(0.0f, (-0.0f - (((_1043 * 0.0072181816f) + ((_1049 * 0.4298f) + (((_1049 * _1049) * ((31.96f - (_1043 * 2.4327273f)) + (_1049 * 15.5f))) - ((_1043 * 0.41624245f) * _1049)))) + -0.00232f)));
    _1098 = -0.0f - _1095;
    _1099 = -0.0f - _1096;
    _1100 = -0.0f - _1097;
    _1101 = dot(float3(_1098, _1099, _1100), float3(0.2126f, 0.7152f, 0.0722f));
    _1103 = _exposure2.x;
    _1105 = _nightToneParm;
    if (_1105 == 1) {
      _1109 = _time.w;
      _1118 = exp2(exp2(log2(abs((_1109 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _1119 = -0.79999995f / _1118;
      _1120 = -1.2f / _1118;
      _1121 = 0.20000005f / _1118;
      _1127 = saturate((_1103 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _1130 = saturate((_1103 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _1137 = (_1119 + 1.4f) + (_1130 * (-0.39999998f - _1119));
      _1138 = (_1120 + 1.6f) + (_1130 * (-0.6f - _1120));
      _1139 = (_1121 + 0.9f) + (_1130 * (0.5f - _1121));
      _1156 = (lerp(_1138, 1.2f, _1127));  // [sem: blended]
      _1157 = (lerp(_1137, 1.0f, _1127));  // [sem: blended]
      _1158 = (lerp(_1139, 1.4f, _1127));  // [sem: blended]
    } else {
      _1156 = ((saturate((_1103 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _1157 = 1.0f;  // [sem: blended]
      _1158 = 1.4f;  // [sem: blended]
    }
    _1168 = 1.0f - _1156;
    _1193 = ((exp2(log2(((saturate((_1095 * _1095) * _1098) * _1168) + _1156) * _1098) * _1157) - _1101) * _1158) + _1101;
    _1194 = ((exp2(log2(((saturate((_1096 * _1096) * _1099) * _1168) + _1156) * _1099) * _1157) - _1101) * _1158) + _1101;
    _1195 = ((exp2(log2(((saturate((_1097 * _1097) * _1100) * _1168) + _1156) * _1100) * _1157) - _1101) * _1158) + _1101;
    _1214 = saturate(exp2(log2(mad(_1195, -0.09902974f, mad(_1194, -0.09802088f, (_1193 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _1215 = saturate(exp2(log2(mad(_1195, -0.098961174f, mad(_1194, 1.1519032f, (_1193 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _1216 = saturate(exp2(log2(mad(_1195, 1.1510737f, mad(_1194, -0.09804345f, (_1193 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _1217 = _etcParams.z;
    if (_1217 == 0.0f) {
      _1220 = _etcParams.w;
      _1222 = 1.0f - abs(_1220);
      _1226 = saturate(_1220);  // [sem: _1220_sat]
      _1227 = (_1222 * _1214) + _1226;
      _1228 = (_1222 * _1215) + _1226;
      _1229 = (_1222 * _1216) + _1226;
      _1231 = _colorGradingParams.w;
      if (_1231 > 0.0f) {
        _1234 = saturate(_1231);  // [sem: _1231_sat]
        _1251 = (((max(0.0f, (1.0f - _1227)) - _1227) * _1234) + _1227);
        _1252 = (((max(0.0f, (1.0f - _1228)) - _1228) * _1234) + _1228);
        _1253 = (((max(0.0f, (1.0f - _1229)) - _1229) * _1234) + _1229);
      } else {
        _1251 = _1227;
        _1252 = _1228;
        _1253 = _1229;
      }
      _1254 = _userImageAdjust.x;
      _1255 = _userImageAdjust.y;
      _1259 = _1255 + 1.0f;
      _1263 = _1254 + 0.5f;
      _1264 = ((_1251 + -0.5f) * _1259) + _1263;
      _1265 = ((_1252 + -0.5f) * _1259) + _1263;
      _1266 = ((_1253 + -0.5f) * _1259) + _1263;
      _1268 = _colorBlind0.x;
      _1269 = _colorBlind0.y;
      _1270 = _colorBlind0.z;
      _1272 = _colorBlind1.x;
      _1273 = _colorBlind1.y;
      _1274 = _colorBlind1.z;
      _1276 = _colorBlind2.x;
      _1277 = _colorBlind2.y;
      _1278 = _colorBlind2.z;
      _1291 = _userImageAdjust.w;
      _1296 = 2.2f / ((min(max(_1291, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1307 = exp2(log2(saturate(mad(_1270, _1266, mad(_1269, _1265, (_1268 * _1264))))) * _1296);
      _1308 = exp2(log2(saturate(mad(_1274, _1266, mad(_1273, _1265, (_1272 * _1264))))) * _1296);
      _1309 = exp2(log2(saturate(mad(_1278, _1266, mad(_1277, _1265, (_1276 * _1264))))) * _1296);
    } else {
      _1307 = _1214;
      _1308 = _1215;
      _1309 = _1216;
    }
  } else {
    _1307 = _937;
    _1308 = _938;
    _1309 = _939;
  }
  if (_942 > 1.0f) {
    _1315 = abs(_81);
    _1316 = abs(_82 + -1.0f);
    _1320 = saturate(1.0f - (dot(float2(_1315, _1316), float2(_1315, _1316)) * saturate(_942 + -1.0f)));  // [sem: expr_sat]
    _1325 = (_1320 * _1307);
    _1326 = (_1320 * _1308);
    _1327 = (_1320 * _1309);
  } else {
    _1325 = _1307;
    _1326 = _1308;
    _1327 = _1309;
  }
  _1328 = _etcParams.z;
  if (and(_956, (_1328 > 0.0f))) {
    _1357 = select((_1325 <= 0.0031308f), (_1325 * 12.92f), (((pow(_1325, 0.41666666f)) * 1.055f) + -0.055f));
    _1358 = select((_1326 <= 0.0031308f), (_1326 * 12.92f), (((pow(_1326, 0.41666666f)) * 1.055f) + -0.055f));
    _1359 = select((_1327 <= 0.0031308f), (_1327 * 12.92f), (((pow(_1327, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1357 = _1325;
    _1358 = _1326;
    _1359 = _1327;
  }
  if (!(!(_942 >= 1.0f))) {
    _1363 = _viewDir.w;
    _1364 = (float)((uint)((uint)(_940)));
    if (!(_1364 < _1363)) {
      _1368 = _screenSizeAndInvSize.y;
      if (!(_1364 >= (_1368 - _1363))) {
        _1373 = _1357;
        _1374 = _1358;
        _1375 = _1359;
      } else {
        _1373 = 0.0f;
        _1374 = 0.0f;
        _1375 = 0.0f;
      }
    } else {
      _1373 = 0.0f;
      _1374 = 0.0f;
      _1375 = 0.0f;
    }
  } else {
    _1373 = _1357;
    _1374 = _1358;
    _1375 = _1359;
  }
  _1385 = exp2(log2(_1373 * 0.0001f) * 0.15930176f);
  _1386 = exp2(log2(_1374 * 0.0001f) * 0.15930176f);
  _1387 = exp2(log2(_1375 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_1385 * 18.6875f) + 1.0f)) * ((_1385 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_1386 * 18.6875f) + 1.0f)) * ((_1386 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_1387 * 18.6875f) + 1.0f)) * ((_1387 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _953;
  return SV_Target;
}
