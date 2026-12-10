struct PostProcessTransitionStruct {
  float _ignoreTargetPosition;
  uint _sceneDistortTex;
  float2 _sceneDistortTexScale;
  float _scenePolarDistort;
  float3 _scenePolarDistortPositionOffset;
  float _sphereMaskRatio;
  float3 _sphereMaskPositionOffset;
  float _sphereMaskRadius;
  float _sphereMaskHardness;
  uint _polarDistortionTex;
  float _speedLineRatio;
  float3 _speedLinePositionOffset;
  float _speedLineRotation;
  float _speedLineCenterRadius;
  float _speedLineDensity;
  float _speedLineDensityRandom;
  float _speedLineLengthRandom;
  float _speedLinePolarDistortion;
  float _impactFrameRatio;
  uint _impactFrameColor;
  float _impactFrameFresnelPow;
  float _impactFrameFresnelIntensity;
  float _impactFrameInverse;
  uint _glassTex;
  uint _glassLineNoiseTex;
  uint _glassColor;
  uint _glassSideColor;
  float _glassCrackRatio;
  float _glassCrackIntensity;
  float2 _glassCrackCenter;
  float _glassAngle;
  float _glassSize;
  float _glassOffsetIntensity;
  float _glassLightDir;
  float _glassParallaxIntensity;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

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

struct BindlessParameters_PostProcessTransition {
  PostProcessTransitionStruct BindlessParameters_PostProcessTransition;
};

typedef BindlessParameters_PostProcessTransition BindlessParameters_PostProcessTransition_t;
ConstantBuffer<BindlessParameters_PostProcessTransition_t> BindlessParameters_PostProcessTransition[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticBilinearBlackBorder : register(s4, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _28;
  float _30;
  float _31;
  float _32;
  int _33;
  float _40;
  float _41;
  bool _42;
  int _43;
  float _50;
  float _51;
  float _129;
  float _130;
  float _291;
  float _308;
  float _322;
  float _381;
  float _382;
  float _885;
  float _886;
  float _887;
  float _906;
  float _907;
  float _908;
  float _909;
  float _910;
  float _911;
  int _912;
  float _1013;
  float _1014;
  float _1015;
  float _1019;
  float _1020;
  float _1021;
  float _1023;
  float _1024;
  float _1025;
  float _1144;
  float _1145;
  float _1146;
  float _1166;
  float _1167;
  float _1168;
  float _1169;
  float _1170;
  float _1252;
  float _1253;
  float _1254;
  bool _1297;
  float _1344;
  float _1367;
  float _1368;
  float _1369;
  float _1456;
  float _1457;
  float _1485;
  float _1527;
  float _1528;
  float _1543;
  float _1693;
  float _1708;
  float _1709;
  float _1710;
  float _1724;
  float _1929;
  float _1930;
  float _1931;
  float _2024;
  float _2025;
  float _2026;
  float _2080;
  float _2081;
  float _2082;
  float _2101;
  float _2102;
  float _2103;
  float _2133;
  float _2134;
  float _2135;
  float _2149;
  float _2150;
  float _2151;
  float _55;
  float _56;
  float _57;
  int _58;
  float _65;
  float _66;
  float _67;
  float _68;
  float _69;
  float _70;
  float _71;
  float _72;
  float _73;
  int _75;
  float _82;
  float _83;
  float _84;
  float _85;
  float _86;
  float _87;
  float _90;
  float _91;
  float _92;
  float _93;
  float _94;
  float _95;
  float _97;
  float _98;
  float _99;
  float _101;
  float _102;
  float _103;
  float _105;
  float _106;
  float _107;
  float _109;
  float _110;
  float _111;
  float _123;
  float _131;
  float _132;
  int _133;
  float _140;
  float _141;
  int _144;
  float _151;
  float _152;
  int _155;
  float _162;
  float _163;
  int _164;
  float _171;
  float _172;
  int _174;
  float _181;
  float _182;
  int _183;
  float _190;
  float _191;
  int _196;
  float _203;
  float _204;
  float _205;
  float _206;
  float _207;
  float _208;
  float _212;
  float _213;
  float _223;
  float _225;
  float _226;
  float _228;
  float _229;
  float _230;
  float _231;
  float _233;
  float _234;
  float _235;
  float _236;
  float _238;
  float _239;
  float _240;
  float _241;
  float _243;
  float _244;
  float _245;
  float _246;
  float _262;
  int _266;
  float _273;
  float _274;
  float _275;
  float _276;
  float _277;
  float _278;
  float _280;
  float _282;
  float _284;
  int _297;
  float _304;
  float _305;
  float _309;
  float _310;
  float _315;
  float _327;
  int _328;
  float _335;
  float _336;
  float _337;
  float _338;
  int _341;
  int _348;
  int _349;
  float4 _356;
  int _364;
  float _371;
  float _372;
  float _375;
  float4 _385;
  float _395;
  float _396;
  float _397;
  float _422;
  float _423;
  float _424;
  float _426;
  float _429;
  float _430;
  uint _435;
  uint _436;
  uint4 _438;
  float4 _441;
  float _459;
  float _460;
  float _461;
  float _463;
  float _464;
  float _465;
  float _466;
  float _469;
  float _470;
  float _473;
  float _474;
  float _478;
  float _480;
  float _481;
  float _482;
  float _483;
  float _485;
  float _488;
  float _489;
  float _490;
  float _491;
  float _500;
  float _504;
  float _508;
  float _510;
  uint2 _515;
  int _532;
  bool _535;
  int _536;
  float _543;
  float _544;
  int _547;
  float _554;
  float _555;
  float _556;
  float _557;
  int _558;
  float _565;
  float _566;
  int _567;
  float _574;
  float _575;
  float _576;
  int _577;
  float _584;
  float _585;
  int _586;
  int _593;
  int _594;
  float _597;
  float _600;
  float _602;
  float _627;
  float _628;
  float _629;
  float _637;
  float _638;
  float _639;
  float _640;
  float _641;
  float _644;
  float _646;
  float _649;
  float _650;
  int _653;
  int _660;
  int _661;
  float4 _668;
  float _672;
  float _674;
  float _675;
  float _676;
  int _677;
  int _684;
  int _685;
  float4 _692;
  int _696;
  int _703;
  int _704;
  float4 _711;
  float _716;
  float _719;
  float _721;
  float _725;
  float _726;
  float _732;
  float _733;
  float _734;
  float _736;
  float _737;
  float _738;
  float _741;
  float4 _748;
  float _758;
  float _759;
  float _760;
  float _797;
  float _798;
  float _799;
  float _800;
  int _801;
  float _808;
  float _809;
  float _813;
  float _815;
  float _816;
  float _818;
  float _819;
  float _820;
  float _821;
  float _823;
  float _824;
  float _825;
  float _826;
  float _828;
  float _829;
  float _830;
  float _831;
  float _833;
  float _834;
  float _835;
  float _836;
  float _852;
  float _853;
  float _854;
  float _855;
  float _865;
  float _870;
  float _872;
  float _873;
  float _878;
  float _891;
  int _897;
  int _898;
  float _913;
  float _914;
  float _915;
  float _918;
  float _919;
  float _925;
  float _926;
  float _928;
  float _935;
  float _936;
  int _947;
  int _954;
  int _955;
  float _967;
  float _973;
  float _982;
  int _987;
  int _994;
  int _995;
  int _1016;
  float _1026;
  float4 _1033;
  float _1043;
  float _1044;
  float _1045;
  int _1073;
  int _1080;
  int _1081;
  float _1084;
  float _1087;
  float _1089;
  float _1118;
  float _1119;
  float _1120;
  float _1121;
  int _1124;
  float _1131;
  float _1132;
  float _1133;
  int _1171;
  float _1178;
  float _1179;
  float _1181;
  float _1185;
  float _1186;
  float _1194;
  float _1195;
  float _1196;
  int _1197;
  float _1204;
  float _1205;
  float _1207;
  float _1209;
  float _1210;
  float _1211;
  float _1213;
  float _1214;
  float _1216;
  float _1223;
  float _1224;
  float _1225;
  float _1227;
  float _1245;
  float _1247;
  int _1255;
  float _1262;
  float _1263;
  int _1264;
  int _1271;
  int _1272;
  float _1281;
  float _1282;
  float _1283;
  int _1287;
  int _1291;
  int _1294;
  float _1299;
  int _1300;
  float _1307;
  float _1308;
  float _1309;
  float _1314;
  float _1315;
  float _1316;
  float _1324;
  int _1330;
  float _1337;
  float _1338;
  int _1345;
  float _1352;
  float _1353;
  float _1356;
  float _1361;
  float _1362;
  int _1370;
  float _1377;
  float _1378;
  float _1382;
  float _1383;
  float _1384;
  int _1385;
  float _1392;
  float _1393;
  float _1394;
  float _1395;
  float _1396;
  float _1397;
  float _1398;
  float _1399;
  float _1400;
  int _1402;
  float _1409;
  float _1410;
  float _1411;
  float _1412;
  float _1413;
  float _1414;
  float _1417;
  float _1418;
  float _1419;
  float _1420;
  float _1421;
  float _1422;
  float _1424;
  float _1425;
  float _1426;
  float _1428;
  float _1429;
  float _1430;
  float _1432;
  float _1433;
  float _1434;
  float _1436;
  float _1437;
  float _1438;
  float _1450;
  float _1458;
  float _1459;
  int _1460;
  float _1467;
  float _1468;
  float _1472;
  float _1473;
  float _1478;
  float _1490;
  int _1491;
  int _1498;
  int _1499;
  float4 _1506;
  int _1512;
  float _1519;
  float _1520;
  float _1521;
  float _1530;
  float _1531;
  float _1536;
  int _1546;
  float _1553;
  float _1554;
  int _1560;
  float _1567;
  float _1568;
  float _1572;
  float _1573;
  float _1587;
  int _1588;
  float _1595;
  float _1596;
  int _1607;
  float _1614;
  float _1615;
  float _1617;
  int _1623;
  float _1630;
  float _1631;
  int _1636;
  float _1643;
  float _1644;
  int _1647;
  float _1654;
  float _1655;
  int _1659;
  float _1666;
  float _1667;
  float _1669;
  float _1671;
  float _1672;
  float _1681;
  float _1682;
  float _1683;
  float _1685;
  float _1686;
  float _1687;
  float _1697;
  uint _1711;
  float _1713;
  float _1726;
  bool _1727;
  float _1730;
  float _1732;
  float _1733;
  float _1756;
  float _1757;
  float _1758;
  float _1760;
  float _1761;
  float _1762;
  float _1764;
  float _1765;
  float _1766;
  float _1782;
  float _1783;
  float _1784;
  float _1785;
  float _1786;
  float _1793;
  float _1794;
  float _1795;
  float _1814;
  float _1815;
  float _1816;
  float _1817;
  float _1818;
  float _1819;
  float _1820;
  float _1821;
  float _1822;
  float _1868;
  float _1869;
  float _1870;
  float _1871;
  float _1872;
  float _1873;
  float _1874;
  float _1876;
  int _1878;
  float _1882;
  float _1891;
  float _1892;
  float _1893;
  float _1894;
  float _1900;
  float _1903;
  float _1910;
  float _1911;
  float _1912;
  float _1941;
  float _1966;
  float _1967;
  float _1968;
  float _1987;
  float _1988;
  float _1989;
  float _1990;
  float _1993;
  float _1995;
  float _1999;
  float _2000;
  float _2001;
  float _2002;
  float _2004;
  float _2007;
  float _2027;
  float _2028;
  float _2032;
  float _2036;
  float _2037;
  float _2038;
  float _2039;
  float _2041;
  float _2042;
  float _2043;
  float _2045;
  float _2046;
  float _2047;
  float _2049;
  float _2050;
  float _2051;
  float _2064;
  float _2069;
  float _2091;
  float _2092;
  float _2096;
  float _2104;
  float _2139;
  float _2140;
  float _2144;
  float _2161;
  float _2162;
  float _2163;
  int __loop_jump_target = -1;
  _28 = _materialIndex;
  _30 = _screenSizeAndInvSize.x;
  _31 = _screenSizeAndInvSize.y;
  _32 = _30 / _31;
  _33 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessTransition_load]
  _40 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_33 < (uint)170000), _33, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._ignoreTargetPosition;
  _41 = WaveReadLaneFirst(_40);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  _42 = !(_41 == 0.0f);
  _43 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessTransition_load]
  _50 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_43 < (uint)170000), _43, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistort;
  _51 = WaveReadLaneFirst(_50);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  [branch]
  if (!(!(_51 >= 0.001f))) {
    _55 = _targetFocusPosition.x;
    _56 = _targetFocusPosition.y;
    _57 = _targetFocusPosition.z;
    _58 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _65 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_58 < (uint)170000), _58, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.x;
    // [sem: bindlessParameters_PostProcessTransition_load]
    _66 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_58 < (uint)170000), _58, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.y;
    // [sem: bindlessParameters_PostProcessTransition_load]
    _67 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_58 < (uint)170000), _58, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.z;
    _68 = WaveReadLaneFirst(_65);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _69 = WaveReadLaneFirst(_66);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _70 = WaveReadLaneFirst(_67);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _71 = _68 + _55;
    _72 = _69 + _56;
    _73 = _70 + _57;
    if (_42) {
      _75 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessTransition_load]
      _82 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_75 < (uint)170000), _75, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.x;
      // [sem: bindlessParameters_PostProcessTransition_load]
      _83 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_75 < (uint)170000), _75, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.y;
      // [sem: bindlessParameters_PostProcessTransition_load]
      _84 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_75 < (uint)170000), _75, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.z;
      _85 = WaveReadLaneFirst(_82);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _86 = WaveReadLaneFirst(_83);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _87 = WaveReadLaneFirst(_84);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _129 = _85;
      _130 = _86;
    } else {
      _90 = _viewPos.x;
      _91 = _viewPos.y;
      _92 = _viewPos.z;
      _93 = _71 - _90;
      _94 = _72 - _91;
      _95 = _73 - _92;
      _97 = _viewProjRelative[0].x;
      _98 = _viewProjRelative[1].x;
      _99 = _viewProjRelative[3].x;
      _101 = _viewProjRelative[0].y;
      _102 = _viewProjRelative[1].y;
      _103 = _viewProjRelative[3].y;
      _105 = _viewProjRelative[0].z;
      _106 = _viewProjRelative[1].z;
      _107 = _viewProjRelative[3].z;
      _109 = _viewProjRelative[0].w;
      _110 = _viewProjRelative[1].w;
      _111 = _viewProjRelative[3].w;
      _123 = mad(_107, _95, mad(_103, _94, (_99 * _93))) + _111;
      _129 = (((mad(_105, _95, mad(_101, _94, (_97 * _93))) + _109) / _123) * 0.5f);
      _130 = (((mad(_106, _95, mad(_102, _94, (_98 * _93))) + _110) / _123) * -0.5f);
    }
    _131 = _130 + 0.5f;
    _132 = _129 + 0.5f;
    _133 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _140 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_133 < (uint)170000), _133, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRatio;
    _141 = WaveReadLaneFirst(_140);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    if (!(!(_141 >= 0.001f))) {
      _144 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessTransition_load]
      _151 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_144 < (uint)170000), _144, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRadius;
      _152 = WaveReadLaneFirst(_151);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      [branch]
      if (!(!(_152 >= 0.001f))) {
        _155 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessTransition_load]
        _162 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_155 < (uint)170000), _155, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRadius;
        _163 = WaveReadLaneFirst(_162);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        _164 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessTransition_load]
        _171 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_164 < (uint)170000), _164, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskHardness;
        _172 = WaveReadLaneFirst(_171);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        _174 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessTransition_load]
        _181 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_174 < (uint)170000), _174, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRadius;
        _182 = WaveReadLaneFirst(_181);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        _183 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessTransition_load]
        _190 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_183 < (uint)170000), _183, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskHardness;
        _191 = WaveReadLaneFirst(_190);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        [branch]
        if (_42) {
          _196 = WaveReadLaneFirst(_28);
          // [sem: bindlessParameters_PostProcessTransition_load]
          _203 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_196 < (uint)170000), _196, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.x;
          // [sem: bindlessParameters_PostProcessTransition_load]
          _204 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_196 < (uint)170000), _196, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.y;
          // [sem: bindlessParameters_PostProcessTransition_load]
          _205 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_196 < (uint)170000), _196, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.z;
          _206 = WaveReadLaneFirst(_203);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
          _207 = WaveReadLaneFirst(_204);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
          _208 = WaveReadLaneFirst(_205);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
          _212 = (TEXCOORD.y - _131) - _207;
          _213 = ((TEXCOORD.x - _132) - _206) * _32;
          _291 = ((_213 * _213) + (_212 * _212));
        } else {
          _223 = (TEXCOORD.x * 2.0f) + -1.0f;
          _225 = 1.0f - (TEXCOORD.y * 2.0f);
          _226 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
          _228 = _invViewProj[0].x;
          _229 = _invViewProj[1].x;
          _230 = _invViewProj[2].x;
          _231 = _invViewProj[3].x;
          _233 = _invViewProj[0].y;
          _234 = _invViewProj[1].y;
          _235 = _invViewProj[2].y;
          _236 = _invViewProj[3].y;
          _238 = _invViewProj[0].z;
          _239 = _invViewProj[1].z;
          _240 = _invViewProj[2].z;
          _241 = _invViewProj[3].z;
          _243 = _invViewProj[0].w;
          _244 = _invViewProj[1].w;
          _245 = _invViewProj[2].w;
          _246 = _invViewProj[3].w;
          _262 = mad(_241, _226, mad(_236, _225, (_231 * _223))) + _246;
          _266 = WaveReadLaneFirst(_28);
          // [sem: bindlessParameters_PostProcessTransition_load]
          _273 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_266 < (uint)170000), _266, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.x;
          // [sem: bindlessParameters_PostProcessTransition_load]
          _274 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_266 < (uint)170000), _266, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.y;
          // [sem: bindlessParameters_PostProcessTransition_load]
          _275 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_266 < (uint)170000), _266, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.z;
          _276 = WaveReadLaneFirst(_273);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
          _277 = WaveReadLaneFirst(_274);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
          _278 = WaveReadLaneFirst(_275);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
          _280 = (((mad(_238, _226, mad(_233, _225, (_228 * _223))) + _243) / _262) - _71) - _276;
          _282 = (((mad(_239, _226, mad(_234, _225, (_229 * _223))) + _244) / _262) - _72) - _277;
          _284 = (((mad(_240, _226, mad(_235, _225, (_230 * _223))) + _245) / _262) - _73) - _278;
          _291 = (((_282 * _282) + (_280 * _280)) + (_284 * _284));
        }
        _297 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessTransition_load]
        _304 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_297 < (uint)170000), _297, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRatio;
        _305 = WaveReadLaneFirst(_304);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        _308 = (_305 * (1.0f - saturate((sqrt(_291) - (_172 * _163)) / max(0.001f, ((1.0f - _191) * _182)))));
      } else {
        _308 = 0.0f;
      }
    } else {
      _308 = 0.0f;
    }
    _309 = TEXCOORD.x - _132;
    _310 = TEXCOORD.y - _131;
    _315 = _310 / ((abs(_309) + 1e-05f) + abs(_310));
    if (_309 < 0.0f) {
      _322 = (select((_310 >= 0.0f), 2.0f, -2.0f) - _315);
    } else {
      _322 = _315;
    }
    _327 = sqrt((_310 * _310) + (_309 * _309));
    _328 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _335 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_328 < (uint)170000), _328, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sceneDistortTexScale.x;
    // [sem: bindlessParameters_PostProcessTransition_load]
    _336 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_328 < (uint)170000), _328, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sceneDistortTexScale.y;
    _337 = WaveReadLaneFirst(_335);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _338 = WaveReadLaneFirst(_336);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _341 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _348 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_341 < (uint)170000), _341, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sceneDistortTex;
    _349 = WaveReadLaneFirst(_348);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _356 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_349 < (uint)65000), _349, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_322 * 0.5f) * _337), (_338 * _327)));
    _364 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _371 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_364 < (uint)170000), _364, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistort;
    _372 = WaveReadLaneFirst(_371);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _375 = _372 * (saturate(_327) * (1.0f - _308));
    _381 = (TEXCOORD.x - (_375 * ((_356.x * 2.0f) + -1.0f)));
    _382 = (TEXCOORD.y - (_375 * ((_356.y * 2.0f) + -1.0f)));
  } else {
    _381 = TEXCOORD.x;
    _382 = TEXCOORD.y;
  }
  _385 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _395 = (pow(_385.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _396 = (pow(_385.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _397 = (pow(_385.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _422 = exp2(log2(max(0.0f, (_395 + -0.8359375f)) / (18.851562f - (_395 * 18.6875f))) * 6.277395f) * 10000.0f;
  _423 = exp2(log2(max(0.0f, (_396 + -0.8359375f)) / (18.851562f - (_396 * 18.6875f))) * 6.277395f) * 10000.0f;
  _424 = exp2(log2(max(0.0f, (_397 + -0.8359375f)) / (18.851562f - (_397 * 18.6875f))) * 6.277395f) * 10000.0f;
  _426 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearWrap, float2(_381, _382));  // [sem: _3__36__0__0__g_depth_sample]
  _429 = _bufferSizeAndInvSize.x;
  _430 = _bufferSizeAndInvSize.y;
  _435 = (uint)((_429 * _381) + -0.5f);
  _436 = (uint)((_430 * _382) + -0.5f);
  _438 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_435, _436, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
  _441 = __3__36__0__0__g_gbufferNormal.Load(int3(_435, _436, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _459 = (saturate(_441.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _460 = (saturate(_441.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _461 = (saturate(_441.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _463 = rsqrt(dot(float3(_459, _460, _461), float3(_459, _460, _461)));  // [sem: invLength]
  _464 = _463 * _459;
  _465 = _463 * _460;
  _466 = _461 * _463;
  _469 = (((float)((uint)((uint)(((uint)((uint)(_438.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _470 = (((float)((uint)((uint)(_438.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _473 = (_469 + _470) * 0.5f;
  _474 = (_469 - _470) * 0.5f;
  _478 = (1.0f - abs(_473)) - abs(_474);
  _480 = rsqrt(dot(float3(_473, _474, _478), float3(_473, _474, _478)));  // [sem: invLength]
  _481 = _480 * _473;
  _482 = _480 * _474;
  _483 = _480 * _478;
  _485 = select((_466 >= 0.0f), 1.0f, -1.0f);
  _488 = -0.0f - (1.0f / (_485 + _466));
  _489 = _465 * _488;
  _490 = _489 * _464;
  _491 = _485 * _464;
  _500 = mad(_483, _464, mad(_482, _490, ((((_491 * _464) * _488) + 1.0f) * _481)));
  _504 = mad(_483, _465, mad(_482, (_485 + (_489 * _465)), ((_481 * _485) * _490)));
  _508 = mad(_483, _466, mad(_482, (-0.0f - _465), (-0.0f - (_491 * _481))));
  _510 = rsqrt(dot(float3(_500, _504, _508), float3(_500, _504, _508)));  // [sem: invLength]
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_515.x, _515.y);
  _532 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_515.x))))))) + 0.5f) * _381)), ((int)((((float)((int)((int)((float)((int)((int)(_515.y))))))) + 0.5f) * _382)), 0)))).x) & 255;
  _535 = or((_426.x < 1e-07f), (_426.x == 1.0f));
  _536 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessTransition_load]
  _543 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_536 < (uint)170000), _536, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackRatio;
  _544 = WaveReadLaneFirst(_543);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  if (!(!(_544 >= 0.001f))) {
    _547 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _554 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_547 < (uint)170000), _547, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackCenter.x;
    // [sem: bindlessParameters_PostProcessTransition_load]
    _555 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_547 < (uint)170000), _547, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackCenter.y;
    _556 = WaveReadLaneFirst(_554);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _557 = WaveReadLaneFirst(_555);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _558 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _565 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_558 < (uint)170000), _558, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassAngle;
    _566 = WaveReadLaneFirst(_565);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _567 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _574 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_567 < (uint)170000), _567, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassSize;
    _575 = WaveReadLaneFirst(_574);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _576 = max(_575, 0.01f);
    _577 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _584 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_577 < (uint)170000), _577, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassOffsetIntensity;
    _585 = WaveReadLaneFirst(_584);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _586 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _593 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_586 < (uint)170000), _586, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassColor;
    _594 = WaveReadLaneFirst(_593);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _597 = (float)((uint)((uint)(((uint)((uint)(_594)) >> 16) & 255)));
    _600 = (float)((uint)((uint)(((uint)((uint)(_594)) >> 8) & 255)));
    _602 = (float)((uint)((uint)(_594 & 255)));
    _627 = select(((_597 * 0.003921569f) < 0.04045f), (_597 * 0.000303527f), exp2(log2((_597 * 0.003717127f) + 0.052132703f) * 2.4f));
    _628 = select(((_600 * 0.003921569f) < 0.04045f), (_600 * 0.000303527f), exp2(log2((_600 * 0.003717127f) + 0.052132703f) * 2.4f));
    _629 = select(((_602 * 0.003921569f) < 0.04045f), (_602 * 0.000303527f), exp2(log2((_602 * 0.003717127f) + 0.052132703f) * 2.4f));
    _637 = ((TEXCOORD.x - min(max(_556, 0.2f), 0.8f)) * _32) / _576;
    _638 = (TEXCOORD.y - min(max(_557, 0.2f), 0.8f)) / _576;
    _639 = _566 * 6.2831855f;
    _640 = sin(_639);
    _641 = cos(_639);
    _644 = mad((-0.0f - _640), _638, (_641 * _637));
    _646 = mad(_641, _638, (_640 * _637));
    _649 = (_644 * 0.5f) + 0.5f;
    _650 = (_646 * 0.5f) + 0.5f;
    _653 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _660 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_653 < (uint)170000), _653, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassLineNoiseTex;
    _661 = WaveReadLaneFirst(_660);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _668 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_661 < (uint)65000), _661, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((TEXCOORD.x * 50.0f), (TEXCOORD.y * 50.0f)));
    _672 = (_668.x * 0.002f) + -0.0009960785f;
    _674 = (_668.y * 0.002f) + -0.0009960785f;
    _675 = _672 + _649;
    _676 = _674 + _650;
    _677 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _684 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_677 < (uint)170000), _677, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex;
    _685 = WaveReadLaneFirst(_684);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _692 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_685 < (uint)65000), _685, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2(_675, _676));
    _696 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _703 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_696 < (uint)170000), _696, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex;
    _704 = WaveReadLaneFirst(_703);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _711 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_704 < (uint)65000), _704, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticPointClamp, float2(_675, _676));
    _716 = select((((_711.w * 0.5f) + 0.5f) < _544), 0.0f, 1.0f);
    _719 = select((_544 < (_692.z * 0.5f)), 0.0f, 1.0f);
    _721 = select((_544 < 0.5f), 1.0f, 0.0f);
    _725 = frac(sin(_711.w * 12.9898f) * 43758.547f);
    _726 = _725 * 2.0f;
    _732 = (1.0f - saturate(_711.w)) * 0.1f;
    _733 = _732 * ((_726 * _725) + -1.0f);
    _734 = _732 * (_726 + -1.0f);
    _736 = rsqrt(dot(float3(_733, _734, 1.0f), float3(_733, _734, 1.0f)));  // [sem: invLength]
    _737 = _733 * _736;
    _738 = _734 * _736;
    _741 = ((_585 * 0.1f) * _719) * _725;
    // [sem: _3__36__0__0__g_sceneColor_sample]
    _748 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - (_737 * _741)), (TEXCOORD.y - (_738 * _741))));
    _758 = (pow(_748.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _759 = (pow(_748.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _760 = (pow(_748.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _797 = ((((_627 * 10000.0f) * exp2(log2(max(0.0f, (_758 + -0.8359375f)) / (18.851562f - (_758 * 18.6875f))) * 6.277395f)) - _422) * _716) + _422;
    _798 = ((((_628 * 10000.0f) * exp2(log2(max(0.0f, (_759 + -0.8359375f)) / (18.851562f - (_759 * 18.6875f))) * 6.277395f)) - _423) * _716) + _423;
    _799 = ((((_629 * 10000.0f) * exp2(log2(max(0.0f, (_760 + -0.8359375f)) / (18.851562f - (_760 * 18.6875f))) * 6.277395f)) - _424) * _716) + _424;
    _800 = _716 * _719;
    _801 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _808 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_801 < (uint)170000), _801, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassParallaxIntensity;
    _809 = WaveReadLaneFirst(_808);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    if (!(!(_809 >= 1e-05f))) {
      _813 = (TEXCOORD.x * 2.0f) + -1.0f;
      _815 = 1.0f - (TEXCOORD.y * 2.0f);
      _816 = max(1e-07f, _426.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
      _818 = _invViewProjRelative[0].x;
      _819 = _invViewProjRelative[1].x;
      _820 = _invViewProjRelative[2].x;
      _821 = _invViewProjRelative[3].x;
      _823 = _invViewProjRelative[0].y;
      _824 = _invViewProjRelative[1].y;
      _825 = _invViewProjRelative[2].y;
      _826 = _invViewProjRelative[3].y;
      _828 = _invViewProjRelative[0].z;
      _829 = _invViewProjRelative[1].z;
      _830 = _invViewProjRelative[2].z;
      _831 = _invViewProjRelative[3].z;
      _833 = _invViewProjRelative[0].w;
      _834 = _invViewProjRelative[1].w;
      _835 = _invViewProjRelative[2].w;
      _836 = _invViewProjRelative[3].w;
      _852 = mad(_831, _816, mad(_826, _815, (_821 * _813))) + _836;
      _853 = (mad(_828, _816, mad(_823, _815, (_818 * _813))) + _833) / _852;
      _854 = (mad(_829, _816, mad(_824, _815, (_819 * _813))) + _834) / _852;
      _855 = (mad(_830, _816, mad(_825, _815, (_820 * _813))) + _835) / _852;
      _865 = 1.0f / (((sqrt((_646 * _646) + (_644 * _644)) + -1.0f) * 0.9f) + 1.0f);
      _870 = _809 * 0.005f;
      _872 = (_870 * _644) * _865;
      _873 = _870 * ((_865 * _646) + ((_854 * _711.w) * rsqrt(dot(float3(_853, _854, _855), float3(_853, _854, _855)))));
      _878 = sqrt(((_872 * _872) + 1.0f) + (_873 * _873));
      if (!(_878 == 0.0f)) {
        _885 = (_872 / _878);
        _886 = (_873 / _878);
        _887 = (-1.0f / _878);
      } else {
        _885 = _872;
        _886 = _873;
        _887 = -1.0f;
      }
      _891 = frac(sin(dot(float2(_649, _650), float2(41.97f, 289.13f))) * 43758.547f);
      _897 = min((int)(3), (int)(((int)(floor(sqrt(_809) * 4.0f)))));
      _898 = (int)(_897) + (int)(2);
      if ((int)_897 > (int)-2) {
        _906 = 0.0f;
        _907 = 0.0f;
        _908 = _649;
        _909 = _650;
        _910 = (1.0f - saturate(select((_692.x < 0.8f), 0.0f, 1.0f)));
        _911 = 0.0f;
        _912 = 1;
        while(true) {
          _913 = (float)((int)(_912));
          _914 = (float)((int)(_898));
          _915 = _913 / _914;
          _918 = (_915 * _885) + _649;
          _919 = (_915 * _886) + _650;
          _925 = ((-0.0f - abs(_913 - (_914 * 0.5f))) / _914) + 1.0f;
          _926 = _925 * _925;
          _928 = (_891 + -0.5f) * (_809 * _732);
          _935 = (_918 + _672) + ((_928 * _885) * _926);
          _936 = (_919 + _674) + ((_928 * _886) * _926);
          if (!or((_936 > 1.0f), or((_936 < 0.0f), or((_935 < 0.0f), (_935 > 1.0f))))) {
            _947 = WaveReadLaneFirst(_28);
            // [sem: bindlessParameters_PostProcessTransition_load]
            _954 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_947 < (uint)170000), _947, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex;
            _955 = WaveReadLaneFirst(_954);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
            _967 = ((_915 * _887) + 1.0f) - saturate(select(((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_955 < (uint)65000), _955, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticPointClamp, float2(_935, _936)))).x) < 0.8f), 0.0f, 1.0f));
            if (_967 < 0.0f) {
              _973 = saturate(_910 / max((_910 - _967), 0.0001f));  // [sem: expr_sat]
              _982 = _926 * ((_891 * 0.25f) + 0.25f);
              _987 = WaveReadLaneFirst(_28);
              // [sem: bindlessParameters_PostProcessTransition_load]
              _994 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_987 < (uint)170000), _987, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex;
              _995 = WaveReadLaneFirst(_994);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
              _1013 = ((_973 * (_918 - _908)) + _908);
              _1014 = ((_973 * (_919 - _909)) + _909);
              _1015 = (select(((((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_995 < (uint)65000), _995, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticPointClamp, float2((_935 + (_982 * _885)), (_936 + (_982 * _886)))))).w) * 0.5f) + 0.5f) < _544), 0.0f, 1.0f) * (((_800 + -1.0f) * _721) + 1.0f));
            } else {
              _1013 = _906;
              _1014 = _907;
              _1015 = _911;
            }
            _1016 = (int)(_912) + (int)(1);
            if ((int)_912 < (int)_898) {
              _906 = _1013;
              _907 = _1014;
              _908 = _918;
              _909 = _919;
              _910 = _967;
              _911 = _1015;
              _912 = _1016;
              continue;
            } else {
              _1019 = _1013;
              _1020 = _1014;
              _1021 = _1015;
            }
          } else {
            _1019 = _906;
            _1020 = _907;
            _1021 = _911;
          }
          _1023 = _1019;
          _1024 = _1020;
          _1025 = _1021;
          break;
        }
      } else {
        _1023 = 0.0f;
        _1024 = 0.0f;
        _1025 = 0.0f;
      }
      _1026 = _809 * _725;
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _1033 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - (_1026 * _737)), (TEXCOORD.y - (_1026 * _738))));
      _1043 = (pow(_1033.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1044 = (pow(_1033.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1045 = (pow(_1033.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1073 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessTransition_load]
      _1080 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1073 < (uint)170000), _1073, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassSideColor;
      _1081 = WaveReadLaneFirst(_1080);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _1084 = (float)((uint)((uint)(((uint)((uint)(_1081)) >> 16) & 255)));
      _1087 = (float)((uint)((uint)(((uint)((uint)(_1081)) >> 8) & 255)));
      _1089 = (float)((uint)((uint)(_1081 & 255)));
      _1118 = saturate(_725 + 0.5f);  // [sem: expr_sat]
      _1119 = _1118 * select(((_1084 * 0.003921569f) < 0.04045f), (_1084 * 0.000303527f), exp2(log2((_1084 * 0.003717127f) + 0.052132703f) * 2.4f));
      _1120 = _1118 * select(((_1087 * 0.003921569f) < 0.04045f), (_1087 * 0.000303527f), exp2(log2((_1087 * 0.003717127f) + 0.052132703f) * 2.4f));
      _1121 = select(((_1089 * 0.003921569f) < 0.04045f), (_1089 * 0.000303527f), exp2(log2((_1089 * 0.003717127f) + 0.052132703f) * 2.4f)) * _1118;
      if (!(!(_809 <= 0.1f))) {
        _1124 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessTransition_load]
        _1131 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1124 < (uint)170000), _1124, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassParallaxIntensity;
        _1132 = WaveReadLaneFirst(_1131);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
        _1133 = _1132 * 10.0f;
        _1144 = ((_1133 * (_1119 - _627)) + _627);
        _1145 = ((_1133 * (_1120 - _628)) + _628);
        _1146 = ((_1133 * (_1121 - _629)) + _629);
      } else {
        _1144 = _1119;
        _1145 = _1120;
        _1146 = _1121;
      }
      _1166 = (((((exp2(log2(max(0.0f, (_1043 + -0.8359375f)) / (18.851562f - (_1043 * 18.6875f))) * 6.277395f) * 10000.0f) * _1144) - _797) * _1025) + _797);
      _1167 = (((((exp2(log2(max(0.0f, (_1044 + -0.8359375f)) / (18.851562f - (_1044 * 18.6875f))) * 6.277395f) * 10000.0f) * _1145) - _798) * _1025) + _798);
      _1168 = (((((exp2(log2(max(0.0f, (_1045 + -0.8359375f)) / (18.851562f - (_1045 * 18.6875f))) * 6.277395f) * 10000.0f) * _1146) - _799) * _1025) + _799);
      _1169 = (((_1023 * 2.0f) + -1.0f) * _1025);
      _1170 = (((_1024 * 2.0f) + -1.0f) * _1025);
    } else {
      _1166 = _797;
      _1167 = _798;
      _1168 = _799;
      _1169 = 0.0f;
      _1170 = 0.0f;
    }
    _1171 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1178 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1171 < (uint)170000), _1171, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackIntensity;
    _1179 = WaveReadLaneFirst(_1178);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1181 = _1179 * (_800 * _692.y);
    _1185 = _exposure0.x;
    _1186 = max(0.001f, _1185);
    _1194 = rsqrt(dot(float3(_637, _638, 1.0f), float3(_637, _638, 1.0f)));  // [sem: invLength]
    _1195 = _1194 * _637;
    _1196 = _1194 * _638;
    _1197 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1204 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1197 < (uint)170000), _1197, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassLightDir;
    _1205 = WaveReadLaneFirst(_1204);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1207 = (_1205 * 2.0f) + -1.0f;
    _1209 = rsqrt(dot(float3(_1207, _1207, 1.0f), float3(_1207, _1207, 1.0f)));  // [sem: invLength]
    _1210 = _1207 * _1209;
    _1211 = _800 * _721;
    _1213 = _737 * _1211;
    _1214 = _1211 * _738;
    _1216 = (_1211 * (_736 + -1.0f)) + 1.0f;
    _1223 = _1210 + _1195;
    _1224 = _1210 + _1196;
    _1225 = _1209 + _1194;
    _1227 = rsqrt(dot(float3(_1223, _1224, _1225), float3(_1223, _1224, _1225)));  // [sem: invLength]
    _1245 = _exposure0.x;
    _1247 = ((((lerp(_800, 1.0f, _721)) * 0.6f) * exp2(log2(1.0f - saturate(dot(float3(_1213, _1214, _1216), float3(_1195, _1196, _1194)))) * 1.2f)) * exp2(log2(saturate(dot(float3((_1213 - _1169), (_1214 - _1170), _1216), float3((_1227 * _1223), (_1227 * _1224), (_1227 * _1225))))) * 60.0f)) / max(0.001f, _1245);
    _1252 = ((((_1181 * 0.8f) / _1186) + _1166) + _1247);
    _1253 = (((_1181 / _1186) + _1167) + _1247);
    _1254 = ((((_1181 * 0.9f) / _1186) + _1168) + _1247);
  } else {
    _1252 = _422;
    _1253 = _423;
    _1254 = _424;
  }
  _1255 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessTransition_load]
  _1262 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1255 < (uint)170000), _1255, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameRatio;
  _1263 = WaveReadLaneFirst(_1262);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  _1264 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessTransition_load]
  _1271 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1264 < (uint)170000), _1264, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameColor;
  _1272 = WaveReadLaneFirst(_1271);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  _1281 = ((float)((uint)((uint)(((uint)((uint)(_1272)) >> 16) & 255)))) * 0.003921569f;
  _1282 = ((float)((uint)((uint)(((uint)((uint)(_1272)) >> 8) & 255)))) * 0.003921569f;
  _1283 = ((float)((uint)((uint)(_1272 & 255)))) * 0.003921569f;
  [branch]
  if (!(!(_1263 >= 0.001f))) {
    _1287 = _renderPassSelfPlayer;
    if (!(_532 == _1287)) {
      _1291 = _renderPassTest;
      if (!(_532 == _1291)) {
        _1294 = _renderPassTargetFocus;
        _1297 = (_532 == _1294);
      } else {
        _1297 = true;
      }
    } else {
      _1297 = true;
    }
    _1299 = select(_535, 1.0f, select(_1297, 0.0f, 1.0f));
    _1300 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1307 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1300 < (uint)170000), _1300, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameFresnelPow;
    _1308 = WaveReadLaneFirst(_1307);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1309 = abs(_1308);
    if (!or(_535, (!(_1309 > 0.0f)))) {
      _1314 = _viewDir.x;
      _1315 = _viewDir.y;
      _1316 = _viewDir.z;
      _1324 = abs(1.0f - saturate(dot(float3((_510 * _500), (_510 * _504), (_510 * _508)), float3((-0.0f - _1314), (-0.0f - _1315), (-0.0f - _1316)))));
      _1330 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessTransition_load]
      _1337 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1330 < (uint)170000), _1330, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameFresnelIntensity;
      _1338 = WaveReadLaneFirst(_1337);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _1344 = ((saturate(_1338 * exp2(log2(select((_1308 < 0.0f), (1.0f - _1324), _1324)) * _1309)) + 0.002f) * _1299);
    } else {
      _1344 = _1299;
    }
    _1345 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1352 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1345 < (uint)170000), _1345, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameInverse;
    _1353 = WaveReadLaneFirst(_1352);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1356 = select((_1353 > 0.001f), (1.0f - _1344), _1344);
    _1361 = _exposure0.x;
    _1362 = max(0.001f, _1361);
    _1367 = ((_1356 * _1281) / _1362);
    _1368 = ((_1356 * _1282) / _1362);
    _1369 = ((_1356 * _1283) / _1362);
  } else {
    _1367 = _1252;
    _1368 = _1253;
    _1369 = _1254;
  }
  _1370 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessTransition_load]
  _1377 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1370 < (uint)170000), _1370, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineRatio;
  _1378 = WaveReadLaneFirst(_1377);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
  [branch]
  if (!(!(_1378 >= 0.001f))) {
    _1382 = _targetFocusPosition.x;
    _1383 = _targetFocusPosition.y;
    _1384 = _targetFocusPosition.z;
    _1385 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1392 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1385 < (uint)170000), _1385, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.x;
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1393 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1385 < (uint)170000), _1385, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.y;
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1394 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1385 < (uint)170000), _1385, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.z;
    _1395 = WaveReadLaneFirst(_1392);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1396 = WaveReadLaneFirst(_1393);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1397 = WaveReadLaneFirst(_1394);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1398 = _1395 + _1382;
    _1399 = _1396 + _1383;
    _1400 = _1397 + _1384;
    if (_42) {
      _1402 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessTransition_load]
      _1409 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1402 < (uint)170000), _1402, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.x;
      // [sem: bindlessParameters_PostProcessTransition_load]
      _1410 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1402 < (uint)170000), _1402, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.y;
      // [sem: bindlessParameters_PostProcessTransition_load]
      _1411 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1402 < (uint)170000), _1402, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.z;
      _1412 = WaveReadLaneFirst(_1409);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _1413 = WaveReadLaneFirst(_1410);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _1414 = WaveReadLaneFirst(_1411);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _1456 = _1412;
      _1457 = _1413;
    } else {
      _1417 = _viewPos.x;
      _1418 = _viewPos.y;
      _1419 = _viewPos.z;
      _1420 = _1398 - _1417;
      _1421 = _1399 - _1418;
      _1422 = _1400 - _1419;
      _1424 = _viewProjRelative[0].x;
      _1425 = _viewProjRelative[1].x;
      _1426 = _viewProjRelative[3].x;
      _1428 = _viewProjRelative[0].y;
      _1429 = _viewProjRelative[1].y;
      _1430 = _viewProjRelative[3].y;
      _1432 = _viewProjRelative[0].z;
      _1433 = _viewProjRelative[1].z;
      _1434 = _viewProjRelative[3].z;
      _1436 = _viewProjRelative[0].w;
      _1437 = _viewProjRelative[1].w;
      _1438 = _viewProjRelative[3].w;
      _1450 = mad(_1434, _1422, mad(_1430, _1421, (_1426 * _1420))) + _1438;
      _1456 = (((mad(_1432, _1422, mad(_1428, _1421, (_1424 * _1420))) + _1436) / _1450) * 0.5f);
      _1457 = (((mad(_1433, _1422, mad(_1429, _1421, (_1425 * _1420))) + _1437) / _1450) * -0.5f);
    }
    _1458 = _1457 + 0.5f;
    _1459 = _1456 + 0.5f;
    _1460 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1467 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1460 < (uint)170000), _1460, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePolarDistortion;
    _1468 = WaveReadLaneFirst(_1467);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    [branch]
    if (!(!(_1468 >= 0.001f))) {
      _1472 = TEXCOORD.y - _1458;
      _1473 = (TEXCOORD.x - _1459) * _32;
      _1478 = _1472 / ((abs(_1473) + 1e-05f) + abs(_1472));
      if (_1473 < 0.0f) {
        _1485 = (select((_1472 >= 0.0f), 2.0f, -2.0f) - _1478);
      } else {
        _1485 = _1478;
      }
      _1490 = sqrt((_1473 * _1473) + (_1472 * _1472));
      _1491 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessTransition_load]
      _1498 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1491 < (uint)170000), _1491, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._polarDistortionTex;
      _1499 = WaveReadLaneFirst(_1498);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _1506 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1499 < (uint)65000), _1499, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1485 * 0.5f), _1490));
      _1512 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessTransition_load]
      _1519 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1512 < (uint)170000), _1512, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePolarDistortion;
      _1520 = WaveReadLaneFirst(_1519);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
      _1521 = _1520 * saturate(_1490);
      _1527 = (TEXCOORD.x - (_1521 * (_1506.x + -0.5f)));
      _1528 = (TEXCOORD.y - (_1521 * (_1506.y + -0.5f)));
    } else {
      _1527 = TEXCOORD.x;
      _1528 = TEXCOORD.y;
    }
    _1530 = _1528 - _1458;
    _1531 = (_1527 - _1459) * _32;
    _1536 = _1530 / ((abs(_1531) + 1e-05f) + abs(_1530));
    if (_1531 < 0.0f) {
      _1543 = (select((_1530 >= 0.0f), 2.0f, -2.0f) - _1536);
    } else {
      _1543 = _1536;
    }
    _1546 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1553 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1546 < (uint)170000), _1546, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineRotation;
    _1554 = WaveReadLaneFirst(_1553);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1560 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1567 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1560 < (uint)170000), _1560, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineDensity;
    _1568 = WaveReadLaneFirst(_1567);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1572 = floor(max(1.0f, (_1568 * 100.0f))) * (((_1543 * 0.25f) + 0.5f) + _1554);
    _1573 = floor(_1572);
    _1587 = 0.6f - (frac(sin(_1573 * 12.9898f) * 43758.547f) * 0.6f);
    _1588 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1595 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1588 < (uint)170000), _1588, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineDensityRandom;
    _1596 = WaveReadLaneFirst(_1595);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1607 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1614 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1607 < (uint)170000), _1607, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineCenterRadius;
    _1615 = WaveReadLaneFirst(_1614);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1617 = saturate(_1587 - _1615);  // [sem: expr_sat]
    _1623 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1630 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1623 < (uint)170000), _1623, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineLengthRandom;
    _1631 = WaveReadLaneFirst(_1630);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1636 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1643 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1636 < (uint)170000), _1636, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineCenterRadius;
    _1644 = WaveReadLaneFirst(_1643);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1647 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1654 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1647 < (uint)170000), _1647, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePolarDistortion;
    _1655 = WaveReadLaneFirst(_1654);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1659 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessTransition_load]
    _1666 = BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1659 < (uint)170000), _1659, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameInverse;
    _1667 = WaveReadLaneFirst(_1666);  // [sem: bindlessParameters_PostProcessTransition_load_derived]
    _1669 = select((_1667 > 0.001f), 1.0f, 0.0f);
    _1671 = _exposure0.x;
    _1672 = max(0.001f, _1671);
    if (!_42) {
      _1681 = _viewDir.x;
      _1682 = _viewDir.y;
      _1683 = _viewDir.z;
      _1685 = _viewPos.x;
      _1686 = _viewPos.y;
      _1687 = _viewPos.z;
      _1693 = dot(float3((_1398 - _1685), (_1399 - _1686), (_1400 - _1687)), float3(_1681, _1682, _1683));
    } else {
      _1693 = 1.0f;
    }
    _1697 = (saturate(saturate(((((saturate(saturate(((1.0f - abs(((((((frac(sin(_1573 * 37.719f) * 43758.547f) * 2.0f) + -1.0f) * _1587) * _1596) + frac(_1572)) * 2.0f) + -1.0f)) - _1617) / max(0.0001f, (1.0f - _1617))) - (_1631 * frac(sin(_1573 * 78.233f) * 43758.547f))) * sqrt((_1531 * _1531) + (_1530 * _1530))) - _1644) * 100.0f) + 0.5f) + _1655)) * _1378) * saturate(_1693);
    _1708 = ((_1697 * (((_1281 / _1672) * _1669) - _1367)) + _1367);
    _1709 = ((_1697 * (((_1282 / _1672) * _1669) - _1368)) + _1368);
    _1710 = ((_1697 * (((_1283 / _1672) * _1669) - _1369)) + _1369);
  } else {
    _1708 = _1367;
    _1709 = _1368;
    _1710 = _1369;
  }
  _1711 = (uint)(SV_Position.y);
  _1713 = _etcParams.y;
  if (_1713 == 1.0f) {
    _1724 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _1711, 0)))).x) & 127)))) + 0.5f);
  } else {
    _1724 = 1.0f;
  }
  _1726 = _localToneMappingParams.w;
  _1727 = (_1726 > 0.0f);
  if (_1727) {
    _1730 = _exposure0.x;
    _1732 = _userImageAdjust.z;
    _1733 = _1732 * _1730;
    _1756 = _slopeParams.x;
    _1757 = _slopeParams.y;
    _1758 = _slopeParams.z;
    _1760 = _offsetParams.x;
    _1761 = _offsetParams.y;
    _1762 = _offsetParams.z;
    _1764 = _powerParams.x;
    _1765 = _powerParams.y;
    _1766 = _powerParams.z;
    _1782 = exp2(log2(max(0.0f, (((_1733 * max(0.0f, (((_1708 * 1.70505f) - (_1709 * 0.62179f)) - (_1710 * 0.08326f)))) * _1756) + _1760))) * _1764);
    _1783 = exp2(log2(max(0.0f, (((max(0.0f, (((_1709 * 1.1408f) - (_1708 * 0.13026f)) - (_1710 * 0.01055f))) * _1733) * _1757) + _1761))) * _1765);
    _1784 = exp2(log2(max(0.0f, (((max(0.0f, (((_1708 * -0.024f) - (_1709 * 0.12897f)) + (_1710 * 1.15297f))) * _1733) * _1758) + _1762))) * _1766);
    _1785 = _powerParams.w;
    _1786 = dot(float3(_1782, _1783, _1784), float3(0.212671f, 0.71516f, 0.072169f));
    _1793 = ((_1782 - _1786) * _1785) + _1786;
    _1794 = ((_1783 - _1786) * _1785) + _1786;
    _1795 = ((_1784 - _1786) * _1785) + _1786;
    _1814 = min(max(log2(mad(_1795, 0.079223745f, mad(_1794, 0.0784336f, (_1793 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1815 = min(max(log2(mad(_1795, 0.07916613f, mad(_1794, 0.87846863f, (_1793 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1816 = min(max(log2(mad(_1795, 0.879143f, mad(_1794, 0.0784336f, (_1793 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1817 = _1814 * 0.060606062f;
    _1818 = _1815 * 0.060606062f;
    _1819 = _1816 * 0.060606062f;
    _1820 = _1817 * _1817;
    _1821 = _1818 * _1818;
    _1822 = _1819 * _1819;
    _1868 = min(0.0f, (-0.0f - (((_1814 * 0.0072181816f) + ((_1820 * 0.4298f) + (((_1820 * _1820) * ((31.96f - (_1814 * 2.4327273f)) + (_1820 * 15.5f))) - ((_1814 * 0.41624245f) * _1820)))) + -0.00232f)));
    _1869 = min(0.0f, (-0.0f - (((_1815 * 0.0072181816f) + ((_1821 * 0.4298f) + (((_1821 * _1821) * ((31.96f - (_1815 * 2.4327273f)) + (_1821 * 15.5f))) - ((_1815 * 0.41624245f) * _1821)))) + -0.00232f)));
    _1870 = min(0.0f, (-0.0f - (((_1816 * 0.0072181816f) + ((_1822 * 0.4298f) + (((_1822 * _1822) * ((31.96f - (_1816 * 2.4327273f)) + (_1822 * 15.5f))) - ((_1816 * 0.41624245f) * _1822)))) + -0.00232f)));
    _1871 = -0.0f - _1868;
    _1872 = -0.0f - _1869;
    _1873 = -0.0f - _1870;
    _1874 = dot(float3(_1871, _1872, _1873), float3(0.2126f, 0.7152f, 0.0722f));
    _1876 = _exposure2.x;
    _1878 = _nightToneParm;
    if (_1878 == 1) {
      _1882 = _time.w;
      _1891 = exp2(exp2(log2(abs((_1882 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _1892 = -0.79999995f / _1891;
      _1893 = -1.2f / _1891;
      _1894 = 0.20000005f / _1891;
      _1900 = saturate((_1876 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _1903 = saturate((_1876 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _1910 = (_1892 + 1.4f) + (_1903 * (-0.39999998f - _1892));
      _1911 = (_1893 + 1.6f) + (_1903 * (-0.6f - _1893));
      _1912 = (_1894 + 0.9f) + (_1903 * (0.5f - _1894));
      _1929 = (lerp(_1911, 1.2f, _1900));  // [sem: blended]
      _1930 = (lerp(_1910, 1.0f, _1900));  // [sem: blended]
      _1931 = (lerp(_1912, 1.4f, _1900));  // [sem: blended]
    } else {
      _1929 = ((saturate((_1876 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _1930 = 1.0f;  // [sem: blended]
      _1931 = 1.4f;  // [sem: blended]
    }
    _1941 = 1.0f - _1929;
    _1966 = ((exp2(log2(((saturate((_1868 * _1868) * _1871) * _1941) + _1929) * _1871) * _1930) - _1874) * _1931) + _1874;
    _1967 = ((exp2(log2(((saturate((_1869 * _1869) * _1872) * _1941) + _1929) * _1872) * _1930) - _1874) * _1931) + _1874;
    _1968 = ((exp2(log2(((saturate((_1870 * _1870) * _1873) * _1941) + _1929) * _1873) * _1930) - _1874) * _1931) + _1874;
    _1987 = saturate(exp2(log2(mad(_1968, -0.09902974f, mad(_1967, -0.09802088f, (_1966 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _1988 = saturate(exp2(log2(mad(_1968, -0.098961174f, mad(_1967, 1.1519032f, (_1966 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _1989 = saturate(exp2(log2(mad(_1968, 1.1510737f, mad(_1967, -0.09804345f, (_1966 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _1990 = _etcParams.z;
    if (_1990 == 0.0f) {
      _1993 = _etcParams.w;
      _1995 = 1.0f - abs(_1993);
      _1999 = saturate(_1993);  // [sem: _1993_sat]
      _2000 = (_1995 * _1987) + _1999;
      _2001 = (_1995 * _1988) + _1999;
      _2002 = (_1995 * _1989) + _1999;
      _2004 = _colorGradingParams.w;
      if (_2004 > 0.0f) {
        _2007 = saturate(_2004);  // [sem: _2004_sat]
        _2024 = (((max(0.0f, (1.0f - _2000)) - _2000) * _2007) + _2000);
        _2025 = (((max(0.0f, (1.0f - _2001)) - _2001) * _2007) + _2001);
        _2026 = (((max(0.0f, (1.0f - _2002)) - _2002) * _2007) + _2002);
      } else {
        _2024 = _2000;
        _2025 = _2001;
        _2026 = _2002;
      }
      _2027 = _userImageAdjust.x;
      _2028 = _userImageAdjust.y;
      _2032 = _2028 + 1.0f;
      _2036 = _2027 + 0.5f;
      _2037 = ((_2024 + -0.5f) * _2032) + _2036;
      _2038 = ((_2025 + -0.5f) * _2032) + _2036;
      _2039 = ((_2026 + -0.5f) * _2032) + _2036;
      _2041 = _colorBlind0.x;
      _2042 = _colorBlind0.y;
      _2043 = _colorBlind0.z;
      _2045 = _colorBlind1.x;
      _2046 = _colorBlind1.y;
      _2047 = _colorBlind1.z;
      _2049 = _colorBlind2.x;
      _2050 = _colorBlind2.y;
      _2051 = _colorBlind2.z;
      _2064 = _userImageAdjust.w;
      _2069 = 2.2f / ((min(max(_2064, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _2080 = exp2(log2(saturate(mad(_2043, _2039, mad(_2042, _2038, (_2041 * _2037))))) * _2069);
      _2081 = exp2(log2(saturate(mad(_2047, _2039, mad(_2046, _2038, (_2045 * _2037))))) * _2069);
      _2082 = exp2(log2(saturate(mad(_2051, _2039, mad(_2050, _2038, (_2049 * _2037))))) * _2069);
    } else {
      _2080 = _1987;
      _2081 = _1988;
      _2082 = _1989;
    }
  } else {
    _2080 = _1708;
    _2081 = _1709;
    _2082 = _1710;
  }
  if (_1713 > 1.0f) {
    _2091 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _2092 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _2096 = saturate(1.0f - (dot(float2(_2091, _2092), float2(_2091, _2092)) * saturate(_1713 + -1.0f)));  // [sem: expr_sat]
    _2101 = (_2096 * _2080);
    _2102 = (_2096 * _2081);
    _2103 = (_2096 * _2082);
  } else {
    _2101 = _2080;
    _2102 = _2081;
    _2103 = _2082;
  }
  _2104 = _etcParams.z;
  if (and(_1727, (_2104 > 0.0f))) {
    _2133 = select((_2101 <= 0.0031308f), (_2101 * 12.92f), (((pow(_2101, 0.41666666f)) * 1.055f) + -0.055f));
    _2134 = select((_2102 <= 0.0031308f), (_2102 * 12.92f), (((pow(_2102, 0.41666666f)) * 1.055f) + -0.055f));
    _2135 = select((_2103 <= 0.0031308f), (_2103 * 12.92f), (((pow(_2103, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _2133 = _2101;
    _2134 = _2102;
    _2135 = _2103;
  }
  if (!(!(_1713 >= 1.0f))) {
    _2139 = _viewDir.w;
    _2140 = (float)((uint)((uint)(_1711)));
    if (!(_2140 < _2139)) {
      _2144 = _screenSizeAndInvSize.y;
      if (!(_2140 >= (_2144 - _2139))) {
        _2149 = _2133;
        _2150 = _2134;
        _2151 = _2135;
      } else {
        _2149 = 0.0f;
        _2150 = 0.0f;
        _2151 = 0.0f;
      }
    } else {
      _2149 = 0.0f;
      _2150 = 0.0f;
      _2151 = 0.0f;
    }
  } else {
    _2149 = _2133;
    _2150 = _2134;
    _2151 = _2135;
  }
  _2161 = exp2(log2(_2149 * 0.0001f) * 0.15930176f);
  _2162 = exp2(log2(_2150 * 0.0001f) * 0.15930176f);
  _2163 = exp2(log2(_2151 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_2161 * 18.6875f) + 1.0f)) * ((_2161 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_2162 * 18.6875f) + 1.0f)) * ((_2162 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_2163 * 18.6875f) + 1.0f)) * ((_2163 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _1724;
  return SV_Target;
}
