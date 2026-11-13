struct PostProcessTransitionStruct {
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

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t79, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t17, space36);

Texture2D<uint4> __3__36__0__0__g_gbufferBaseColor : register(t49, space36);

Texture2D<float4> __3__36__0__0__g_gbufferNormal : register(t56, space36);

Texture2D<uint> __3__36__0__0__g_CustomRenderPassValue : register(t50, space36);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b16, space35) {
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

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b47, space35) {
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
  uint _characterMeshEffectType : packoffset(c032.x);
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
  float _32;
  int _37;
  float _47;
  float _48;
  float _49;
  float _50;
  float _51;
  float _52;
  float _57;
  float _58;
  float _59;
  float _87;
  float _92;
  float _93;
  int _94;
  float _102;
  float _315;
  float _330;
  float _389;
  float _390;
  float _416;
  float _458;
  float _459;
  float _962;
  float _963;
  float _964;
  float _983;
  float _984;
  float _985;
  float _986;
  float _987;
  float _988;
  int _989;
  float _1090;
  float _1091;
  float _1092;
  float _1096;
  float _1097;
  float _1098;
  float _1100;
  float _1101;
  float _1102;
  float _1221;
  float _1222;
  float _1223;
  float _1243;
  float _1244;
  float _1245;
  float _1246;
  float _1247;
  float _1329;
  float _1330;
  float _1331;
  float _1375;
  float _1421;
  float _1444;
  float _1445;
  float _1446;
  float _1472;
  float _1634;
  float _1635;
  float _1636;
  float _1650;
  float _1855;
  float _1856;
  float _1857;
  float _1950;
  float _1951;
  float _1952;
  float _2006;
  float _2007;
  float _2008;
  float _2027;
  float _2028;
  float _2029;
  float _2059;
  float _2060;
  float _2061;
  float _2075;
  float _2076;
  float _2077;
  int _109;
  float _119;
  float _120;
  float _121;
  float _122;
  float _123;
  float _124;
  float _129;
  float _130;
  float _131;
  float _159;
  int _165;
  float _173;
  int _176;
  float _184;
  float _192;
  float _194;
  float _195;
  float _231;
  int _235;
  float _243;
  int _244;
  float _252;
  int _254;
  float _262;
  int _263;
  float _271;
  int _274;
  float _284;
  float _285;
  float _286;
  float _288;
  float _290;
  float _292;
  int _304;
  float _312;
  float _317;
  float _318;
  float _323;
  float _335;
  int _336;
  float _345;
  float _346;
  int _349;
  int _357;
  float4 _364;
  int _372;
  float _380;
  float _383;
  int _391;
  float _399;
  float _403;
  float _404;
  float _409;
  float _421;
  int _422;
  int _430;
  float4 _437;
  int _443;
  float _451;
  float _452;
  float4 _462;
  float _472;
  float _473;
  float _474;
  float _499;
  float _500;
  float _501;
  float _503;
  uint _512;
  uint _513;
  uint4 _515;
  float4 _518;
  float _536;
  float _537;
  float _538;
  float _540;
  float _541;
  float _542;
  float _543;
  float _546;
  float _547;
  float _550;
  float _551;
  float _555;
  float _557;
  float _558;
  float _559;
  float _560;
  float _562;
  float _565;
  float _566;
  float _567;
  float _568;
  float _577;
  float _581;
  float _585;
  float _587;
  uint2 _592;
  int _609;
  bool _612;
  int _613;
  float _621;
  int _624;
  float _633;
  float _634;
  int _635;
  float _643;
  int _644;
  float _652;
  float _653;
  int _654;
  float _662;
  int _663;
  int _671;
  float _674;
  float _677;
  float _679;
  float _704;
  float _705;
  float _706;
  float _714;
  float _715;
  float _716;
  float _717;
  float _718;
  float _721;
  float _723;
  float _726;
  float _727;
  int _730;
  int _738;
  float4 _745;
  float _749;
  float _751;
  float _752;
  float _753;
  int _754;
  int _762;
  float4 _769;
  int _773;
  int _781;
  float4 _788;
  float _793;
  float _796;
  float _798;
  float _802;
  float _803;
  float _809;
  float _810;
  float _811;
  float _813;
  float _814;
  float _815;
  float _818;
  float4 _825;
  float _835;
  float _836;
  float _837;
  float _874;
  float _875;
  float _876;
  float _877;
  int _878;
  float _886;
  float _890;
  float _892;
  float _893;
  float _929;
  float _930;
  float _931;
  float _932;
  float _942;
  float _947;
  float _949;
  float _950;
  float _955;
  float _968;
  int _974;
  int _975;
  float _990;
  float _991;
  float _992;
  float _995;
  float _996;
  float _1002;
  float _1003;
  float _1005;
  float _1012;
  float _1013;
  int _1024;
  int _1032;
  float _1044;
  float _1050;
  float _1059;
  int _1064;
  int _1072;
  int _1093;
  float _1103;
  float4 _1110;
  float _1120;
  float _1121;
  float _1122;
  int _1150;
  int _1158;
  float _1161;
  float _1164;
  float _1166;
  float _1195;
  float _1196;
  float _1197;
  float _1198;
  int _1201;
  float _1209;
  float _1210;
  int _1248;
  float _1256;
  float _1258;
  float _1263;
  float _1271;
  float _1272;
  float _1273;
  int _1274;
  float _1282;
  float _1284;
  float _1286;
  float _1287;
  float _1288;
  float _1290;
  float _1291;
  float _1293;
  float _1300;
  float _1301;
  float _1302;
  float _1304;
  float _1324;
  int _1332;
  float _1340;
  int _1341;
  int _1349;
  float _1358;
  float _1359;
  float _1360;
  float _1376;
  int _1377;
  float _1385;
  float _1386;
  float _1401;
  int _1407;
  float _1415;
  int _1422;
  float _1430;
  float _1433;
  float _1439;
  int _1447;
  float _1455;
  float _1459;
  float _1460;
  float _1465;
  int _1475;
  float _1483;
  int _1489;
  float _1497;
  float _1501;
  float _1502;
  float _1516;
  int _1517;
  float _1525;
  int _1536;
  float _1544;
  float _1546;
  int _1552;
  float _1560;
  int _1565;
  float _1573;
  int _1576;
  float _1584;
  int _1588;
  float _1596;
  float _1598;
  float _1601;
  float _1623;
  uint _1637;
  bool _1653;
  float _1659;
  float _1708;
  float _1709;
  float _1710;
  float _1712;
  float _1719;
  float _1720;
  float _1721;
  float _1740;
  float _1741;
  float _1742;
  float _1743;
  float _1744;
  float _1745;
  float _1746;
  float _1747;
  float _1748;
  float _1794;
  float _1795;
  float _1796;
  float _1797;
  float _1798;
  float _1799;
  float _1800;
  float _1817;
  float _1818;
  float _1819;
  float _1820;
  float _1826;
  float _1829;
  float _1836;
  float _1837;
  float _1838;
  float _1867;
  float _1892;
  float _1893;
  float _1894;
  float _1913;
  float _1914;
  float _1915;
  float _1921;
  float _1925;
  float _1926;
  float _1927;
  float _1928;
  float _1933;
  float _1958;
  float _1962;
  float _1963;
  float _1964;
  float _1965;
  float _1995;
  float _2017;
  float _2018;
  float _2022;
  float _2066;
  float _2087;
  float _2088;
  float _2089;
  int __loop_jump_target = -1;
  _32 = _screenSizeAndInvSize.x / _screenSizeAndInvSize.y;
  _37 = WaveReadLaneFirst(_materialIndex);
  _47 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_37 < (uint)170000), _37, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.x);
  _48 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_37 < (uint)170000), _37, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.y);
  _49 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_37 < (uint)170000), _37, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePositionOffset.z);
  _50 = _47 + _targetFocusPosition.x;
  _51 = _48 + _targetFocusPosition.y;
  _52 = _49 + _targetFocusPosition.z;
  _57 = _50 - _viewPos.x;
  _58 = _51 - _viewPos.y;
  _59 = _52 - _viewPos.z;
  _87 = mad((_viewProjRelative[3].z), _59, mad((_viewProjRelative[3].y), _58, ((_viewProjRelative[3].x) * _57))) + (_viewProjRelative[3].w);
  _92 = (((mad((_viewProjRelative[0].z), _59, mad((_viewProjRelative[0].y), _58, ((_viewProjRelative[0].x) * _57))) + (_viewProjRelative[0].w)) / _87) * 0.5f) + 0.5f;
  _93 = 0.5f - (((mad((_viewProjRelative[1].z), _59, mad((_viewProjRelative[1].y), _58, ((_viewProjRelative[1].x) * _57))) + (_viewProjRelative[1].w)) / _87) * 0.5f);
  _94 = WaveReadLaneFirst(_materialIndex);
  _102 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_94 < (uint)170000), _94, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistort);
  [branch]
  if (!(!(_102 >= 0.001f))) {
    _109 = WaveReadLaneFirst(_materialIndex);
    _119 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_109 < (uint)170000), _109, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.x);
    _120 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_109 < (uint)170000), _109, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.y);
    _121 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_109 < (uint)170000), _109, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistortPositionOffset.z);
    _122 = _119 + _targetFocusPosition.x;
    _123 = _120 + _targetFocusPosition.y;
    _124 = _121 + _targetFocusPosition.z;
    _129 = _122 - _viewPos.x;
    _130 = _123 - _viewPos.y;
    _131 = _124 - _viewPos.z;
    _159 = mad((_viewProjRelative[3].z), _131, mad((_viewProjRelative[3].y), _130, ((_viewProjRelative[3].x) * _129))) + (_viewProjRelative[3].w);
    _165 = WaveReadLaneFirst(_materialIndex);
    _173 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_165 < (uint)170000), _165, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRatio);
    if (!(!(_173 >= 0.001f))) {
      _176 = WaveReadLaneFirst(_materialIndex);
      _184 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_176 < (uint)170000), _176, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRadius);
      [branch]
      if (!(!(_184 >= 0.001f))) {
        _192 = (TEXCOORD.x * 2.0f) + -1.0f;
        _194 = 1.0f - (TEXCOORD.y * 2.0f);
        _195 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
        _231 = mad((_invViewProj[3].z), _195, mad((_invViewProj[3].y), _194, ((_invViewProj[3].x) * _192))) + (_invViewProj[3].w);
        _235 = WaveReadLaneFirst(_materialIndex);
        _243 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_235 < (uint)170000), _235, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRadius);
        _244 = WaveReadLaneFirst(_materialIndex);
        _252 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_244 < (uint)170000), _244, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskHardness);
        _254 = WaveReadLaneFirst(_materialIndex);
        _262 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_254 < (uint)170000), _254, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRadius);
        _263 = WaveReadLaneFirst(_materialIndex);
        _271 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_263 < (uint)170000), _263, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskHardness);
        _274 = WaveReadLaneFirst(_materialIndex);
        _284 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_274 < (uint)170000), _274, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.x);
        _285 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_274 < (uint)170000), _274, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.y);
        _286 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_274 < (uint)170000), _274, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskPositionOffset.z);
        _288 = (((mad((_invViewProj[0].z), _195, mad((_invViewProj[0].y), _194, ((_invViewProj[0].x) * _192))) + (_invViewProj[0].w)) / _231) - _122) - _284;
        _290 = (((mad((_invViewProj[1].z), _195, mad((_invViewProj[1].y), _194, ((_invViewProj[1].x) * _192))) + (_invViewProj[1].w)) / _231) - _123) - _285;
        _292 = (((mad((_invViewProj[2].z), _195, mad((_invViewProj[2].y), _194, ((_invViewProj[2].x) * _192))) + (_invViewProj[2].w)) / _231) - _124) - _286;
        _304 = WaveReadLaneFirst(_materialIndex);
        _312 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_304 < (uint)170000), _304, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sphereMaskRatio);
        _315 = (_312 * (1.0f - saturate((sqrt(((_290 * _290) + (_288 * _288)) + (_292 * _292)) - (_252 * _243)) / max(0.001f, ((1.0f - _271) * _262)))));
      } else {
        _315 = 0.0f;
      }
    } else {
      _315 = 0.0f;
    }
    _317 = (TEXCOORD.x + -0.5f) - (((mad((_viewProjRelative[0].z), _131, mad((_viewProjRelative[0].y), _130, ((_viewProjRelative[0].x) * _129))) + (_viewProjRelative[0].w)) / _159) * 0.5f);
    _318 = TEXCOORD.y - (0.5f - (((mad((_viewProjRelative[1].z), _131, mad((_viewProjRelative[1].y), _130, ((_viewProjRelative[1].x) * _129))) + (_viewProjRelative[1].w)) / _159) * 0.5f));
    _323 = _318 / ((abs(_317) + 1e-05f) + abs(_318));
    if (_317 < 0.0f) {
      _330 = (select((_318 >= 0.0f), 2.0f, -2.0f) - _323);
    } else {
      _330 = _323;
    }
    _335 = sqrt((_318 * _318) + (_317 * _317));
    _336 = WaveReadLaneFirst(_materialIndex);
    _345 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_336 < (uint)170000), _336, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sceneDistortTexScale.x);
    _346 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_336 < (uint)170000), _336, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sceneDistortTexScale.y);
    _349 = WaveReadLaneFirst(_materialIndex);
    _357 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_349 < (uint)170000), _349, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._sceneDistortTex);
    _364 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_357 < (uint)65000), _357, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_330 * 0.5f) * _345), (_346 * _335)));
    _372 = WaveReadLaneFirst(_materialIndex);
    _380 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_372 < (uint)170000), _372, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._scenePolarDistort);
    _383 = _380 * (saturate(_335) * (1.0f - _315));
    _389 = (TEXCOORD.x - (_383 * ((_364.x * 2.0f) + -1.0f)));
    _390 = (TEXCOORD.y - (_383 * ((_364.y * 2.0f) + -1.0f)));
  } else {
    _389 = TEXCOORD.x;
    _390 = TEXCOORD.y;
  }
  _391 = WaveReadLaneFirst(_materialIndex);
  _399 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_391 < (uint)170000), _391, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePolarDistortion);
  [branch]
  if (!(!(_399 >= 0.001f))) {
    _403 = TEXCOORD.y - _93;
    _404 = (TEXCOORD.x - _92) * _32;
    _409 = _403 / ((abs(_404) + 1e-05f) + abs(_403));
    if (_404 < 0.0f) {
      _416 = (select((_403 >= 0.0f), 2.0f, -2.0f) - _409);
    } else {
      _416 = _409;
    }
    _421 = sqrt((_404 * _404) + (_403 * _403));
    _422 = WaveReadLaneFirst(_materialIndex);
    _430 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_422 < (uint)170000), _422, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._polarDistortionTex);
    _437 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_430 < (uint)65000), _430, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_416 * 0.5f), _421));
    _443 = WaveReadLaneFirst(_materialIndex);
    _451 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_443 < (uint)170000), _443, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePolarDistortion);
    _452 = _451 * saturate(_421);
    _458 = (TEXCOORD.x - (_452 * (_437.x + -0.5f)));
    _459 = (TEXCOORD.y - (_452 * (_437.y + -0.5f)));
  } else {
    _458 = TEXCOORD.x;
    _459 = TEXCOORD.y;
  }
  _462 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _472 = (pow(_462.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _473 = (pow(_462.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _474 = (pow(_462.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _499 = exp2(log2(max(0.0f, (_472 + -0.8359375f)) / (18.851562f - (_472 * 18.6875f))) * 6.277395f) * 10000.0f;
  _500 = exp2(log2(max(0.0f, (_473 + -0.8359375f)) / (18.851562f - (_473 * 18.6875f))) * 6.277395f) * 10000.0f;
  _501 = exp2(log2(max(0.0f, (_474 + -0.8359375f)) / (18.851562f - (_474 * 18.6875f))) * 6.277395f) * 10000.0f;
  _503 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearWrap, float2(_389, _390));  // [sem: _3__36__0__0__g_depth_sample]
  _512 = (uint)((_bufferSizeAndInvSize.x * _389) + -0.5f);
  _513 = (uint)((_bufferSizeAndInvSize.y * _390) + -0.5f);
  _515 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_512, _513, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
  _518 = __3__36__0__0__g_gbufferNormal.Load(int3(_512, _513, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _536 = (saturate(_518.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _537 = (saturate(_518.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _538 = (saturate(_518.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _540 = rsqrt(dot(float3(_536, _537, _538), float3(_536, _537, _538)));  // [sem: invLength]
  _541 = _540 * _536;
  _542 = _540 * _537;
  _543 = _538 * _540;
  _546 = (((float)((uint)((uint)(((uint)((uint)(_515.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _547 = (((float)((uint)((uint)(_515.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _550 = (_546 + _547) * 0.5f;
  _551 = (_546 - _547) * 0.5f;
  _555 = (1.0f - abs(_550)) - abs(_551);
  _557 = rsqrt(dot(float3(_550, _551, _555), float3(_550, _551, _555)));  // [sem: invLength]
  _558 = _557 * _550;
  _559 = _557 * _551;
  _560 = _557 * _555;
  _562 = select((_543 >= 0.0f), 1.0f, -1.0f);
  _565 = -0.0f - (1.0f / (_562 + _543));
  _566 = _542 * _565;
  _567 = _566 * _541;
  _568 = _562 * _541;
  _577 = mad(_560, _541, mad(_559, _567, ((((_568 * _541) * _565) + 1.0f) * _558)));
  _581 = mad(_560, _542, mad(_559, (_562 + (_566 * _542)), ((_558 * _562) * _567)));
  _585 = mad(_560, _543, mad(_559, (-0.0f - _542), (-0.0f - (_568 * _558))));
  _587 = rsqrt(dot(float3(_577, _581, _585), float3(_577, _581, _585)));  // [sem: invLength]
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_592.x, _592.y);
  _609 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_592.x))))))) + 0.5f) * _389)), ((int)((((float)((int)((int)((float)((int)((int)(_592.y))))))) + 0.5f) * _390)), 0)))).x) & 255;
  _612 = (_503.x < 1e-07f) || (_503.x == 1.0f);
  _613 = WaveReadLaneFirst(_materialIndex);
  _621 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_613 < (uint)170000), _613, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackRatio);
  if (!(!(_621 >= 0.001f))) {
    _624 = WaveReadLaneFirst(_materialIndex);
    _633 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_624 < (uint)170000), _624, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackCenter.x);
    _634 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_624 < (uint)170000), _624, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackCenter.y);
    _635 = WaveReadLaneFirst(_materialIndex);
    _643 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_635 < (uint)170000), _635, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassAngle);
    _644 = WaveReadLaneFirst(_materialIndex);
    _652 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_644 < (uint)170000), _644, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassSize);
    _653 = max(_652, 0.01f);
    _654 = WaveReadLaneFirst(_materialIndex);
    _662 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_654 < (uint)170000), _654, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassOffsetIntensity);
    _663 = WaveReadLaneFirst(_materialIndex);
    _671 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_663 < (uint)170000), _663, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassColor);
    _674 = (float)((uint)((uint)(((uint)((uint)(_671)) >> 16) & 255)));
    _677 = (float)((uint)((uint)(((uint)((uint)(_671)) >> 8) & 255)));
    _679 = (float)((uint)((uint)(_671 & 255)));
    _704 = select(((_674 * 0.003921569f) < 0.04045f), (_674 * 0.000303527f), exp2(log2((_674 * 0.003717127f) + 0.052132703f) * 2.4f));
    _705 = select(((_677 * 0.003921569f) < 0.04045f), (_677 * 0.000303527f), exp2(log2((_677 * 0.003717127f) + 0.052132703f) * 2.4f));
    _706 = select(((_679 * 0.003921569f) < 0.04045f), (_679 * 0.000303527f), exp2(log2((_679 * 0.003717127f) + 0.052132703f) * 2.4f));
    _714 = ((TEXCOORD.x - min(max(_633, 0.2f), 0.8f)) * _32) / _653;
    _715 = (TEXCOORD.y - min(max(_634, 0.2f), 0.8f)) / _653;
    _716 = _643 * 6.2831855f;
    _717 = sin(_716);
    _718 = cos(_716);
    _721 = mad((-0.0f - _717), _715, (_718 * _714));
    _723 = mad(_718, _715, (_717 * _714));
    _726 = (_721 * 0.5f) + 0.5f;
    _727 = (_723 * 0.5f) + 0.5f;
    _730 = WaveReadLaneFirst(_materialIndex);
    _738 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_730 < (uint)170000), _730, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassLineNoiseTex);
    _745 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_738 < (uint)65000), _738, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((TEXCOORD.x * 50.0f), (TEXCOORD.y * 50.0f)));
    _749 = (_745.x * 0.002f) + -0.0009960785f;
    _751 = (_745.y * 0.002f) + -0.0009960785f;
    _752 = _749 + _726;
    _753 = _751 + _727;
    _754 = WaveReadLaneFirst(_materialIndex);
    _762 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_754 < (uint)170000), _754, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex);
    _769 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_762 < (uint)65000), _762, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2(_752, _753));
    _773 = WaveReadLaneFirst(_materialIndex);
    _781 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_773 < (uint)170000), _773, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex);
    _788 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_781 < (uint)65000), _781, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticPointClamp, float2(_752, _753));
    _793 = select((((_788.w * 0.5f) + 0.5f) < _621), 0.0f, 1.0f);
    _796 = select((_621 < (_769.z * 0.5f)), 0.0f, 1.0f);
    _798 = select((_621 < 0.5f), 1.0f, 0.0f);
    _802 = frac(sin(_788.w * 12.9898f) * 43758.547f);
    _803 = _802 * 2.0f;
    _809 = (1.0f - saturate(_788.w)) * 0.1f;
    _810 = _809 * ((_803 * _802) + -1.0f);
    _811 = _809 * (_803 + -1.0f);
    _813 = rsqrt(dot(float3(_810, _811, 1.0f), float3(_810, _811, 1.0f)));  // [sem: invLength]
    _814 = _810 * _813;
    _815 = _811 * _813;
    _818 = ((_662 * 0.1f) * _796) * _802;
    // [sem: _3__36__0__0__g_sceneColor_sample]
    _825 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - (_814 * _818)), (TEXCOORD.y - (_815 * _818))));
    _835 = (pow(_825.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _836 = (pow(_825.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _837 = (pow(_825.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _874 = ((((_704 * 10000.0f) * exp2(log2(max(0.0f, (_835 + -0.8359375f)) / (18.851562f - (_835 * 18.6875f))) * 6.277395f)) - _499) * _793) + _499;
    _875 = ((((_705 * 10000.0f) * exp2(log2(max(0.0f, (_836 + -0.8359375f)) / (18.851562f - (_836 * 18.6875f))) * 6.277395f)) - _500) * _793) + _500;
    _876 = ((((_706 * 10000.0f) * exp2(log2(max(0.0f, (_837 + -0.8359375f)) / (18.851562f - (_837 * 18.6875f))) * 6.277395f)) - _501) * _793) + _501;
    _877 = _793 * _796;
    _878 = WaveReadLaneFirst(_materialIndex);
    _886 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_878 < (uint)170000), _878, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassParallaxIntensity);
    if (!(!(_886 >= 1e-05f))) {
      _890 = (TEXCOORD.x * 2.0f) + -1.0f;
      _892 = 1.0f - (TEXCOORD.y * 2.0f);
      _893 = max(1e-07f, _503.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
      _929 = mad((_invViewProjRelative[3].z), _893, mad((_invViewProjRelative[3].y), _892, ((_invViewProjRelative[3].x) * _890))) + (_invViewProjRelative[3].w);
      _930 = (mad((_invViewProjRelative[0].z), _893, mad((_invViewProjRelative[0].y), _892, ((_invViewProjRelative[0].x) * _890))) + (_invViewProjRelative[0].w)) / _929;
      _931 = (mad((_invViewProjRelative[1].z), _893, mad((_invViewProjRelative[1].y), _892, ((_invViewProjRelative[1].x) * _890))) + (_invViewProjRelative[1].w)) / _929;
      _932 = (mad((_invViewProjRelative[2].z), _893, mad((_invViewProjRelative[2].y), _892, ((_invViewProjRelative[2].x) * _890))) + (_invViewProjRelative[2].w)) / _929;
      _942 = 1.0f / (((sqrt((_723 * _723) + (_721 * _721)) + -1.0f) * 0.9f) + 1.0f);
      _947 = _886 * 0.005f;
      _949 = (_947 * _721) * _942;
      _950 = _947 * ((_942 * _723) + ((_931 * _788.w) * rsqrt(dot(float3(_930, _931, _932), float3(_930, _931, _932)))));
      _955 = sqrt(((_949 * _949) + 1.0f) + (_950 * _950));
      if (!(_955 == 0.0f)) {
        _962 = (_949 / _955);
        _963 = (_950 / _955);
        _964 = (-1.0f / _955);
      } else {
        _962 = _949;
        _963 = _950;
        _964 = -1.0f;
      }
      _968 = frac(sin(dot(float2(_726, _727), float2(41.97f, 289.13f))) * 43758.547f);
      _974 = min((int)(3), (int)(((int)(floor(sqrt(_886) * 4.0f)))));
      _975 = (int)(_974) + (int)(2);
      if ((int)_974 > (int)-2) {
        _983 = 0.0f;
        _984 = 0.0f;
        _985 = _726;
        _986 = _727;
        _987 = (1.0f - saturate(select((_769.x < 0.8f), 0.0f, 1.0f)));
        _988 = 0.0f;
        _989 = 1;
        while(true) {
          _990 = (float)((int)(_989));
          _991 = (float)((int)(_975));
          _992 = _990 / _991;
          _995 = (_992 * _962) + _726;
          _996 = (_992 * _963) + _727;
          _1002 = ((-0.0f - abs(_990 - (_991 * 0.5f))) / _991) + 1.0f;
          _1003 = _1002 * _1002;
          _1005 = (_968 + -0.5f) * (_886 * _809);
          _1012 = (_995 + _749) + ((_1005 * _962) * _1003);
          _1013 = (_996 + _751) + ((_1005 * _963) * _1003);
          if (!((_1013 > 1.0f) || ((_1013 < 0.0f) || ((_1012 < 0.0f) || (_1012 > 1.0f))))) {
            _1024 = WaveReadLaneFirst(_materialIndex);
            _1032 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1024 < (uint)170000), _1024, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex);
            _1044 = ((_992 * _964) + 1.0f) - saturate(select(((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1032 < (uint)65000), _1032, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticPointClamp, float2(_1012, _1013)))).x) < 0.8f), 0.0f, 1.0f));
            if (_1044 < 0.0f) {
              _1050 = saturate(_987 / max((_987 - _1044), 0.0001f));  // [sem: expr_sat]
              _1059 = _1003 * ((_968 * 0.25f) + 0.25f);
              _1064 = WaveReadLaneFirst(_materialIndex);
              _1072 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1064 < (uint)170000), _1064, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex);
              _1090 = ((_1050 * (_995 - _985)) + _985);
              _1091 = ((_1050 * (_996 - _986)) + _986);
              _1092 = (select(((((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1072 < (uint)65000), _1072, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticPointClamp, float2((_1012 + (_1059 * _962)), (_1013 + (_1059 * _963)))))).w) * 0.5f) + 0.5f) < _621), 0.0f, 1.0f) * (((_877 + -1.0f) * _798) + 1.0f));
            } else {
              _1090 = _983;
              _1091 = _984;
              _1092 = _988;
            }
            _1093 = (int)(_989) + (int)(1);
            if ((int)_989 < (int)_975) {
              _983 = _1090;
              _984 = _1091;
              _985 = _995;
              _986 = _996;
              _987 = _1044;
              _988 = _1092;
              _989 = _1093;
              continue;
            } else {
              _1096 = _1090;
              _1097 = _1091;
              _1098 = _1092;
            }
          } else {
            _1096 = _983;
            _1097 = _984;
            _1098 = _988;
          }
          _1100 = _1096;
          _1101 = _1097;
          _1102 = _1098;
          break;
        }
      } else {
        _1100 = 0.0f;
        _1101 = 0.0f;
        _1102 = 0.0f;
      }
      _1103 = _886 * _802;
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _1110 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - (_1103 * _814)), (TEXCOORD.y - (_1103 * _815))));
      _1120 = (pow(_1110.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1121 = (pow(_1110.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1122 = (pow(_1110.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1150 = WaveReadLaneFirst(_materialIndex);
      _1158 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1150 < (uint)170000), _1150, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassSideColor);
      _1161 = (float)((uint)((uint)(((uint)((uint)(_1158)) >> 16) & 255)));
      _1164 = (float)((uint)((uint)(((uint)((uint)(_1158)) >> 8) & 255)));
      _1166 = (float)((uint)((uint)(_1158 & 255)));
      _1195 = saturate(_802 + 0.5f);  // [sem: expr_sat]
      _1196 = _1195 * select(((_1161 * 0.003921569f) < 0.04045f), (_1161 * 0.000303527f), exp2(log2((_1161 * 0.003717127f) + 0.052132703f) * 2.4f));
      _1197 = _1195 * select(((_1164 * 0.003921569f) < 0.04045f), (_1164 * 0.000303527f), exp2(log2((_1164 * 0.003717127f) + 0.052132703f) * 2.4f));
      _1198 = select(((_1166 * 0.003921569f) < 0.04045f), (_1166 * 0.000303527f), exp2(log2((_1166 * 0.003717127f) + 0.052132703f) * 2.4f)) * _1195;
      if (!(!(_886 <= 0.1f))) {
        _1201 = WaveReadLaneFirst(_materialIndex);
        _1209 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1201 < (uint)170000), _1201, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassParallaxIntensity);
        _1210 = _1209 * 10.0f;
        _1221 = ((_1210 * (_1196 - _704)) + _704);
        _1222 = ((_1210 * (_1197 - _705)) + _705);
        _1223 = ((_1210 * (_1198 - _706)) + _706);
      } else {
        _1221 = _1196;
        _1222 = _1197;
        _1223 = _1198;
      }
      _1243 = (((((exp2(log2(max(0.0f, (_1120 + -0.8359375f)) / (18.851562f - (_1120 * 18.6875f))) * 6.277395f) * 10000.0f) * _1221) - _874) * _1102) + _874);
      _1244 = (((((exp2(log2(max(0.0f, (_1121 + -0.8359375f)) / (18.851562f - (_1121 * 18.6875f))) * 6.277395f) * 10000.0f) * _1222) - _875) * _1102) + _875);
      _1245 = (((((exp2(log2(max(0.0f, (_1122 + -0.8359375f)) / (18.851562f - (_1122 * 18.6875f))) * 6.277395f) * 10000.0f) * _1223) - _876) * _1102) + _876);
      _1246 = (((_1100 * 2.0f) + -1.0f) * _1102);
      _1247 = (((_1101 * 2.0f) + -1.0f) * _1102);
    } else {
      _1243 = _874;
      _1244 = _875;
      _1245 = _876;
      _1246 = 0.0f;
      _1247 = 0.0f;
    }
    _1248 = WaveReadLaneFirst(_materialIndex);
    _1256 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1248 < (uint)170000), _1248, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackIntensity);
    _1258 = _1256 * (_877 * _769.y);
    _1263 = max(0.001f, _exposure0.x);
    _1271 = rsqrt(dot(float3(_714, _715, 1.0f), float3(_714, _715, 1.0f)));  // [sem: invLength]
    _1272 = _1271 * _714;
    _1273 = _1271 * _715;
    _1274 = WaveReadLaneFirst(_materialIndex);
    _1282 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1274 < (uint)170000), _1274, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassLightDir);
    _1284 = (_1282 * 2.0f) + -1.0f;
    _1286 = rsqrt(dot(float3(_1284, _1284, 1.0f), float3(_1284, _1284, 1.0f)));  // [sem: invLength]
    _1287 = _1284 * _1286;
    _1288 = _877 * _798;
    _1290 = _814 * _1288;
    _1291 = _1288 * _815;
    _1293 = (_1288 * (_813 + -1.0f)) + 1.0f;
    _1300 = _1287 + _1272;
    _1301 = _1287 + _1273;
    _1302 = _1286 + _1271;
    _1304 = rsqrt(dot(float3(_1300, _1301, _1302), float3(_1300, _1301, _1302)));  // [sem: invLength]
    _1324 = ((((lerp(_877, 1.0f, _798)) * 0.6f) * exp2(log2(1.0f - saturate(dot(float3(_1290, _1291, _1293), float3(_1272, _1273, _1271)))) * 1.2f)) * exp2(log2(saturate(dot(float3((_1290 - _1246), (_1291 - _1247), _1293), float3((_1304 * _1300), (_1304 * _1301), (_1304 * _1302))))) * 60.0f)) / max(0.001f, _exposure0.x);
    _1329 = ((((_1258 * 0.8f) / _1263) + _1243) + _1324);
    _1330 = (((_1258 / _1263) + _1244) + _1324);
    _1331 = ((((_1258 * 0.9f) / _1263) + _1245) + _1324);
  } else {
    _1329 = _499;
    _1330 = _500;
    _1331 = _501;
  }
  _1332 = WaveReadLaneFirst(_materialIndex);
  _1340 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1332 < (uint)170000), _1332, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameRatio);
  _1341 = WaveReadLaneFirst(_materialIndex);
  _1349 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1341 < (uint)170000), _1341, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameColor);
  _1358 = ((float)((uint)((uint)(((uint)((uint)(_1349)) >> 16) & 255)))) * 0.003921569f;
  _1359 = ((float)((uint)((uint)(((uint)((uint)(_1349)) >> 8) & 255)))) * 0.003921569f;
  _1360 = ((float)((uint)((uint)(_1349 & 255)))) * 0.003921569f;
  [branch]
  if (!(!(_1340 >= 0.001f))) {
    if (!(_609 == _renderPassSelfPlayer)) {
      if (!(_609 == _renderPassTest)) {
        _1375 = select((_609 == _renderPassTargetFocus), 0.0f, 1.0f);
      } else {
        _1375 = 0.0f;
      }
    } else {
      _1375 = 0.0f;
    }
    _1376 = select(_612, 1.0f, _1375);
    _1377 = WaveReadLaneFirst(_materialIndex);
    _1385 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1377 < (uint)170000), _1377, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameFresnelPow);
    _1386 = abs(_1385);
    if (!(_612 || (!(_1386 > 0.0f)))) {
      _1401 = abs(1.0f - saturate(dot(float3((_587 * _577), (_587 * _581), (_587 * _585)), float3((-0.0f - _viewDir.x), (-0.0f - _viewDir.y), (-0.0f - _viewDir.z)))));
      _1407 = WaveReadLaneFirst(_materialIndex);
      _1415 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1407 < (uint)170000), _1407, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameFresnelIntensity);
      _1421 = ((saturate(_1415 * exp2(log2(select((_1385 < 0.0f), (1.0f - _1401), _1401)) * _1386)) + 0.002f) * _1376);
    } else {
      _1421 = _1376;
    }
    _1422 = WaveReadLaneFirst(_materialIndex);
    _1430 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1422 < (uint)170000), _1422, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameInverse);
    _1433 = select((_1430 > 0.001f), (1.0f - _1421), _1421);
    _1439 = max(0.001f, _exposure0.x);
    _1444 = ((_1433 * _1358) / _1439);
    _1445 = ((_1433 * _1359) / _1439);
    _1446 = ((_1433 * _1360) / _1439);
  } else {
    _1444 = _1329;
    _1445 = _1330;
    _1446 = _1331;
  }
  _1447 = WaveReadLaneFirst(_materialIndex);
  _1455 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1447 < (uint)170000), _1447, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineRatio);
  [branch]
  if (!(!(_1455 >= 0.001f))) {
    _1459 = _459 - _93;
    _1460 = (_458 - _92) * _32;
    _1465 = _1459 / ((abs(_1460) + 1e-05f) + abs(_1459));
    if (_1460 < 0.0f) {
      _1472 = (select((_1459 >= 0.0f), 2.0f, -2.0f) - _1465);
    } else {
      _1472 = _1465;
    }
    _1475 = WaveReadLaneFirst(_materialIndex);
    _1483 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1475 < (uint)170000), _1475, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineRotation);
    _1489 = WaveReadLaneFirst(_materialIndex);
    _1497 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1489 < (uint)170000), _1489, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineDensity);
    _1501 = floor(max(1.0f, (_1497 * 100.0f))) * (((_1472 * 0.25f) + 0.5f) + _1483);
    _1502 = floor(_1501);
    _1516 = 0.6f - (frac(sin(_1502 * 12.9898f) * 43758.547f) * 0.6f);
    _1517 = WaveReadLaneFirst(_materialIndex);
    _1525 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1517 < (uint)170000), _1517, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineDensityRandom);
    _1536 = WaveReadLaneFirst(_materialIndex);
    _1544 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1536 < (uint)170000), _1536, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineCenterRadius);
    _1546 = saturate(_1516 - _1544);  // [sem: expr_sat]
    _1552 = WaveReadLaneFirst(_materialIndex);
    _1560 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1552 < (uint)170000), _1552, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineLengthRandom);
    _1565 = WaveReadLaneFirst(_materialIndex);
    _1573 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1565 < (uint)170000), _1565, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineCenterRadius);
    _1576 = WaveReadLaneFirst(_materialIndex);
    _1584 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1576 < (uint)170000), _1576, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePolarDistortion);
    _1588 = WaveReadLaneFirst(_materialIndex);
    _1596 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1588 < (uint)170000), _1588, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameInverse);
    _1598 = select((_1596 > 0.001f), 1.0f, 0.0f);
    _1601 = max(0.001f, _exposure0.x);
    _1623 = (saturate(saturate(((((saturate(saturate(((1.0f - abs(((((((frac(sin(_1502 * 37.719f) * 43758.547f) * 2.0f) + -1.0f) * _1516) * _1525) + frac(_1501)) * 2.0f) + -1.0f)) - _1546) / max(0.0001f, (1.0f - _1546))) - (_1560 * frac(sin(_1502 * 78.233f) * 43758.547f))) * sqrt((_1460 * _1460) + (_1459 * _1459))) - _1573) * 100.0f) + 0.5f) + _1584)) * _1455) * saturate(dot(float3((_50 - _viewPos.x), (_51 - _viewPos.y), (_52 - _viewPos.z)), float3(_viewDir.x, _viewDir.y, _viewDir.z)));
    _1634 = ((_1623 * (((_1358 / _1601) * _1598) - _1444)) + _1444);
    _1635 = ((_1623 * (((_1359 / _1601) * _1598) - _1445)) + _1445);
    _1636 = ((_1623 * (((_1360 / _1601) * _1598) - _1446)) + _1446);
  } else {
    _1634 = _1444;
    _1635 = _1445;
    _1636 = _1446;
  }
  _1637 = (uint)(SV_Position.y);
  if (_etcParams.y == 1.0f) {
    _1650 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _1637, 0)))).x) & 127)))) + 0.5f);
  } else {
    _1650 = 1.0f;
  }
  _1653 = (_localToneMappingParams.w > 0.0f);
  if (_1653) {
    _1659 = _userImageAdjust.z * _exposure0.x;
    _1708 = exp2(log2(max(0.0f, (((_1659 * max(0.0f, (((_1634 * 1.70505f) - (_1635 * 0.62179f)) - (_1636 * 0.08326f)))) * _slopeParams.x) + _offsetParams.x))) * _powerParams.x);
    _1709 = exp2(log2(max(0.0f, (((max(0.0f, (((_1635 * 1.1408f) - (_1634 * 0.13026f)) - (_1636 * 0.01055f))) * _1659) * _slopeParams.y) + _offsetParams.y))) * _powerParams.y);
    _1710 = exp2(log2(max(0.0f, (((max(0.0f, (((_1634 * -0.024f) - (_1635 * 0.12897f)) + (_1636 * 1.15297f))) * _1659) * _slopeParams.z) + _offsetParams.z))) * _powerParams.z);
    _1712 = dot(float3(_1708, _1709, _1710), float3(0.212671f, 0.71516f, 0.072169f));
    _1719 = ((_1708 - _1712) * _powerParams.w) + _1712;
    _1720 = ((_1709 - _1712) * _powerParams.w) + _1712;
    _1721 = ((_1710 - _1712) * _powerParams.w) + _1712;
    _1740 = min(max(log2(mad(_1721, 0.079223745f, mad(_1720, 0.0784336f, (_1719 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1741 = min(max(log2(mad(_1721, 0.07916613f, mad(_1720, 0.87846863f, (_1719 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1742 = min(max(log2(mad(_1721, 0.879143f, mad(_1720, 0.0784336f, (_1719 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1743 = _1740 * 0.060606062f;
    _1744 = _1741 * 0.060606062f;
    _1745 = _1742 * 0.060606062f;
    _1746 = _1743 * _1743;
    _1747 = _1744 * _1744;
    _1748 = _1745 * _1745;
    _1794 = min(0.0f, (-0.0f - (((_1740 * 0.0072181816f) + ((_1746 * 0.4298f) + (((_1746 * _1746) * ((31.96f - (_1740 * 2.4327273f)) + (_1746 * 15.5f))) - ((_1740 * 0.41624245f) * _1746)))) + -0.00232f)));
    _1795 = min(0.0f, (-0.0f - (((_1741 * 0.0072181816f) + ((_1747 * 0.4298f) + (((_1747 * _1747) * ((31.96f - (_1741 * 2.4327273f)) + (_1747 * 15.5f))) - ((_1741 * 0.41624245f) * _1747)))) + -0.00232f)));
    _1796 = min(0.0f, (-0.0f - (((_1742 * 0.0072181816f) + ((_1748 * 0.4298f) + (((_1748 * _1748) * ((31.96f - (_1742 * 2.4327273f)) + (_1748 * 15.5f))) - ((_1742 * 0.41624245f) * _1748)))) + -0.00232f)));
    _1797 = -0.0f - _1794;
    _1798 = -0.0f - _1795;
    _1799 = -0.0f - _1796;
    _1800 = dot(float3(_1797, _1798, _1799), float3(0.2126f, 0.7152f, 0.0722f));
    if (_nightToneParm == 1) {
      _1817 = exp2(exp2(log2(abs((_time.w * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _1818 = -0.79999995f / _1817;
      _1819 = -1.2f / _1817;
      _1820 = 0.20000005f / _1817;
      _1826 = saturate((_exposure2.x + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _1829 = saturate((_exposure2.x + -0.1f) * 2.0f);  // [sem: expr_sat]
      _1836 = (_1818 + 1.4f) + (_1829 * (-0.39999998f - _1818));
      _1837 = (_1819 + 1.6f) + (_1829 * (-0.6f - _1819));
      _1838 = (_1820 + 0.9f) + (_1829 * (0.5f - _1820));
      _1855 = (lerp(_1837, 1.2f, _1826));  // [sem: blended]
      _1856 = (lerp(_1836, 1.0f, _1826));  // [sem: blended]
      _1857 = (lerp(_1838, 1.4f, _1826));  // [sem: blended]
    } else {
      _1855 = ((saturate((_exposure2.x + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _1856 = 1.0f;  // [sem: blended]
      _1857 = 1.4f;  // [sem: blended]
    }
    _1867 = 1.0f - _1855;
    _1892 = ((exp2(log2(((saturate((_1794 * _1794) * _1797) * _1867) + _1855) * _1797) * _1856) - _1800) * _1857) + _1800;
    _1893 = ((exp2(log2(((saturate((_1795 * _1795) * _1798) * _1867) + _1855) * _1798) * _1856) - _1800) * _1857) + _1800;
    _1894 = ((exp2(log2(((saturate((_1796 * _1796) * _1799) * _1867) + _1855) * _1799) * _1856) - _1800) * _1857) + _1800;
    _1913 = saturate(exp2(log2(mad(_1894, -0.09902974f, mad(_1893, -0.09802088f, (_1892 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _1914 = saturate(exp2(log2(mad(_1894, -0.098961174f, mad(_1893, 1.1519032f, (_1892 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _1915 = saturate(exp2(log2(mad(_1894, 1.1510737f, mad(_1893, -0.09804345f, (_1892 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    if (_etcParams.z == 0.0f) {
      _1921 = 1.0f - abs(_etcParams.w);
      _1925 = saturate(_etcParams.w);  // [sem: expr_sat]
      _1926 = (_1921 * _1913) + _1925;
      _1927 = (_1921 * _1914) + _1925;
      _1928 = (_1921 * _1915) + _1925;
      if (_colorGradingParams.w > 0.0f) {
        _1933 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
        _1950 = (((max(0.0f, (1.0f - _1926)) - _1926) * _1933) + _1926);
        _1951 = (((max(0.0f, (1.0f - _1927)) - _1927) * _1933) + _1927);
        _1952 = (((max(0.0f, (1.0f - _1928)) - _1928) * _1933) + _1928);
      } else {
        _1950 = _1926;
        _1951 = _1927;
        _1952 = _1928;
      }
      _1958 = _userImageAdjust.y + 1.0f;
      _1962 = _userImageAdjust.x + 0.5f;
      _1963 = ((_1950 + -0.5f) * _1958) + _1962;
      _1964 = ((_1951 + -0.5f) * _1958) + _1962;
      _1965 = ((_1952 + -0.5f) * _1958) + _1962;
      _1995 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _2006 = exp2(log2(saturate(mad(_colorBlind0.z, _1965, mad(_colorBlind0.y, _1964, (_colorBlind0.x * _1963))))) * _1995);
      _2007 = exp2(log2(saturate(mad(_colorBlind1.z, _1965, mad(_colorBlind1.y, _1964, (_colorBlind1.x * _1963))))) * _1995);
      _2008 = exp2(log2(saturate(mad(_colorBlind2.z, _1965, mad(_colorBlind2.y, _1964, (_colorBlind2.x * _1963))))) * _1995);
    } else {
      _2006 = _1913;
      _2007 = _1914;
      _2008 = _1915;
    }
  } else {
    _2006 = _1634;
    _2007 = _1635;
    _2008 = _1636;
  }
  if (_etcParams.y > 1.0f) {
    _2017 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _2018 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _2022 = saturate(1.0f - (dot(float2(_2017, _2018), float2(_2017, _2018)) * saturate(_etcParams.y + -1.0f)));  // [sem: expr_sat]
    _2027 = (_2022 * _2006);
    _2028 = (_2022 * _2007);
    _2029 = (_2022 * _2008);
  } else {
    _2027 = _2006;
    _2028 = _2007;
    _2029 = _2008;
  }
  if (_1653 && (_etcParams.z > 0.0f)) {
    _2059 = select((_2027 <= 0.0031308f), (_2027 * 12.92f), (((pow(_2027, 0.41666666f)) * 1.055f) + -0.055f));
    _2060 = select((_2028 <= 0.0031308f), (_2028 * 12.92f), (((pow(_2028, 0.41666666f)) * 1.055f) + -0.055f));
    _2061 = select((_2029 <= 0.0031308f), (_2029 * 12.92f), (((pow(_2029, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _2059 = _2027;
    _2060 = _2028;
    _2061 = _2029;
  }
  if (!(!(_etcParams.y >= 1.0f))) {
    _2066 = (float)((uint)((uint)(_1637)));
    if (!(_2066 < _viewDir.w)) {
      if (!(_2066 >= (_screenSizeAndInvSize.y - _viewDir.w))) {
        _2075 = _2059;
        _2076 = _2060;
        _2077 = _2061;
      } else {
        _2075 = 0.0f;
        _2076 = 0.0f;
        _2077 = 0.0f;
      }
    } else {
      _2075 = 0.0f;
      _2076 = 0.0f;
      _2077 = 0.0f;
    }
  } else {
    _2075 = _2059;
    _2076 = _2060;
    _2077 = _2061;
  }
  _2087 = exp2(log2(_2075 * 0.0001f) * 0.15930176f);
  _2088 = exp2(log2(_2076 * 0.0001f) * 0.15930176f);
  _2089 = exp2(log2(_2077 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_2087 * 18.6875f) + 1.0f)) * ((_2087 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_2088 * 18.6875f) + 1.0f)) * ((_2088 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_2089 * 18.6875f) + 1.0f)) * ((_2089 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _1650;
  return SV_Target;
}
