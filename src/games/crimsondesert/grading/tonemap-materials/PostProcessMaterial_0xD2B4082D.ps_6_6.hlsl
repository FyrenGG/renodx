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
  float _959;
  float _960;
  float _961;
  int _976;
  float _1036;
  float _1038;
  float _1157;
  float _1158;
  float _1159;
  float _1173;
  float _1174;
  float _1175;
  float _1245;
  float _1246;
  float _1247;
  float _1291;
  float _1337;
  float _1360;
  float _1361;
  float _1362;
  float _1388;
  float _1550;
  float _1551;
  float _1552;
  float _1566;
  float _1771;
  float _1772;
  float _1773;
  float _1866;
  float _1867;
  float _1868;
  float _1922;
  float _1923;
  float _1924;
  float _1943;
  float _1944;
  float _1945;
  float _1975;
  float _1976;
  float _1977;
  float _1991;
  float _1992;
  float _1993;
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
  float _712;
  float _713;
  float _716;
  float _717;
  float _718;
  float _719;
  float _720;
  float _721;
  float _723;
  float _725;
  int _730;
  int _738;
  float4 _745;
  float _751;
  float _753;
  int _754;
  int _762;
  int _771;
  int _779;
  float4 _786;
  float _790;
  float _794;
  float _795;
  float _806;
  float _807;
  float _808;
  float _810;
  float _811;
  float _812;
  float _814;
  float4 _821;
  float _831;
  float _832;
  float _833;
  float _870;
  float _871;
  float _872;
  int _873;
  float _881;
  float _885;
  float _887;
  float _888;
  float _924;
  float _925;
  float _926;
  float _927;
  float _946;
  float _947;
  float _952;
  int _971;
  int _972;
  float _977;
  float _978;
  float _979;
  float _987;
  float _988;
  float _990;
  float _996;
  float _998;
  int _1009;
  int _1017;
  int _1033;
  float _1039;
  float4 _1046;
  float _1056;
  float _1057;
  float _1058;
  int _1086;
  int _1094;
  float _1097;
  float _1100;
  float _1102;
  float _1131;
  float _1132;
  float _1133;
  float _1134;
  int _1137;
  float _1145;
  float _1146;
  int _1176;
  float _1184;
  float _1186;
  float _1191;
  float _1199;
  float _1200;
  float _1201;
  int _1202;
  float _1210;
  float _1212;
  float _1214;
  float _1215;
  float _1222;
  float _1223;
  float _1224;
  float _1226;
  float _1240;
  int _1248;
  float _1256;
  int _1257;
  int _1265;
  float _1274;
  float _1275;
  float _1276;
  float _1292;
  int _1293;
  float _1301;
  float _1302;
  float _1317;
  int _1323;
  float _1331;
  int _1338;
  float _1346;
  float _1349;
  float _1355;
  int _1363;
  float _1371;
  float _1375;
  float _1376;
  float _1381;
  int _1391;
  float _1399;
  int _1405;
  float _1413;
  float _1417;
  float _1418;
  float _1432;
  int _1433;
  float _1441;
  int _1452;
  float _1460;
  float _1462;
  int _1468;
  float _1476;
  int _1481;
  float _1489;
  int _1492;
  float _1500;
  int _1504;
  float _1512;
  float _1514;
  float _1517;
  float _1539;
  uint _1553;
  bool _1569;
  float _1575;
  float _1624;
  float _1625;
  float _1626;
  float _1628;
  float _1635;
  float _1636;
  float _1637;
  float _1656;
  float _1657;
  float _1658;
  float _1659;
  float _1660;
  float _1661;
  float _1662;
  float _1663;
  float _1664;
  float _1710;
  float _1711;
  float _1712;
  float _1713;
  float _1714;
  float _1715;
  float _1716;
  float _1733;
  float _1734;
  float _1735;
  float _1736;
  float _1742;
  float _1745;
  float _1752;
  float _1753;
  float _1754;
  float _1783;
  float _1808;
  float _1809;
  float _1810;
  float _1829;
  float _1830;
  float _1831;
  float _1837;
  float _1841;
  float _1842;
  float _1843;
  float _1844;
  float _1849;
  float _1874;
  float _1878;
  float _1879;
  float _1880;
  float _1881;
  float _1911;
  float _1933;
  float _1934;
  float _1938;
  float _1982;
  float _2003;
  float _2004;
  float _2005;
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
    _712 = TEXCOORD.y - min(max(_634, 0.2f), 0.8f);
    _713 = (TEXCOORD.x - min(max(_633, 0.2f), 0.8f)) * _32;
    _716 = (_713 / _653) * 0.5f;
    _717 = (_712 / _653) * 0.5f;
    _718 = _643 * 6.2831855f;
    _719 = sin(_718);
    _720 = cos(_718);
    _721 = -0.0f - _719;
    _723 = mad(_721, _717, (_720 * _716));
    _725 = mad(_720, _717, (_719 * _716));
    _730 = WaveReadLaneFirst(_materialIndex);
    _738 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_730 < (uint)170000), _730, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassLineNoiseTex);
    _745 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_738 < (uint)65000), _738, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((TEXCOORD.x * 50.0f), (TEXCOORD.y * 50.0f)));
    _751 = (_723 + 0.49900392f) + (_745.x * 0.002f);
    _753 = (_725 + 0.49900392f) + (_745.y * 0.002f);
    _754 = WaveReadLaneFirst(_materialIndex);
    _762 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_754 < (uint)170000), _754, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex);
    _771 = WaveReadLaneFirst(_materialIndex);
    _779 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_771 < (uint)170000), _771, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex);
    _786 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_779 < (uint)65000), _779, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticPointClamp, float2(_751, _753));
    _790 = select((_786.w < (_621 + -0.1f)), 0.0f, 1.0f);
    _794 = frac(sin(_786.w * 12.9898f) * 43758.547f);
    _795 = _794 * _794;
    _806 = (1.0f - saturate(_786.w)) * 0.1f;
    _807 = _806 * ((_795 * 2.0f) + -1.0f);
    _808 = _806 * ((frac(sin(_786.w * 78.233f) * 43758.547f) * 2.0f) + -1.0f);
    _810 = rsqrt(dot(float3(_807, _808, 1.0f), float3(_807, _808, 1.0f)));  // [sem: invLength]
    _811 = _807 * _810;
    _812 = _808 * _810;
    _814 = (_662 * 0.1f) * _795;
    // [sem: _3__36__0__0__g_sceneColor_sample]
    _821 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - (_811 * _814)), (TEXCOORD.y - (_812 * _814))));
    _831 = (pow(_821.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _832 = (pow(_821.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _833 = (pow(_821.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _870 = ((((_704 * 10000.0f) * exp2(log2(max(0.0f, (_831 + -0.8359375f)) / (18.851562f - (_831 * 18.6875f))) * 6.277395f)) - _499) * _790) + _499;
    _871 = ((((_705 * 10000.0f) * exp2(log2(max(0.0f, (_832 + -0.8359375f)) / (18.851562f - (_832 * 18.6875f))) * 6.277395f)) - _500) * _790) + _500;
    _872 = ((((_706 * 10000.0f) * exp2(log2(max(0.0f, (_833 + -0.8359375f)) / (18.851562f - (_833 * 18.6875f))) * 6.277395f)) - _501) * _790) + _501;
    _873 = WaveReadLaneFirst(_materialIndex);
    _881 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_873 < (uint)170000), _873, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassParallaxIntensity);
    if (!(!(_881 >= 1e-05f))) {
      _885 = (TEXCOORD.x * 2.0f) + -1.0f;
      _887 = 1.0f - (TEXCOORD.y * 2.0f);
      _888 = max(1e-07f, _503.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
      _924 = mad((_invViewProjRelative[3].z), _888, mad((_invViewProjRelative[3].y), _887, ((_invViewProjRelative[3].x) * _885))) + (_invViewProjRelative[3].w);
      _925 = (mad((_invViewProjRelative[0].z), _888, mad((_invViewProjRelative[0].y), _887, ((_invViewProjRelative[0].x) * _885))) + (_invViewProjRelative[0].w)) / _924;
      _926 = (mad((_invViewProjRelative[1].z), _888, mad((_invViewProjRelative[1].y), _887, ((_invViewProjRelative[1].x) * _885))) + (_invViewProjRelative[1].w)) / _924;
      _927 = (mad((_invViewProjRelative[2].z), _888, mad((_invViewProjRelative[2].y), _887, ((_invViewProjRelative[2].x) * _885))) + (_invViewProjRelative[2].w)) / _924;
      _946 = ((mad(_721, _712, (_720 * _713)) * 0.016f) + (min(max(((_795 * 10.0f) * (_713 - _811)), -1.0f), 1.0f) * 0.0025f)) * _881;
      _947 = ((mad(_720, _712, (_719 * _713)) * 0.016f) + ((_926 * 0.005f) * rsqrt(dot(float3(_925, _926, _927), float3(_925, _926, _927))))) * _881;
      _952 = sqrt(((_946 * _946) + 1.0f) + (_947 * _947));
      if (!(_952 == 0.0f)) {
        _959 = (_946 / _952);
        _960 = (_947 / _952);
        _961 = (-1.0f / _952);
      } else {
        _959 = _946;
        _960 = _947;
        _961 = -1.0f;
      }
      _971 = min((int)(4), (int)(((int)(floor(sqrt(_881) * 3.0f)))));
      _972 = (int)(_971) + (int)(2);
      if ((int)_971 > (int)-2) {
        _976 = 1;
        while(true) {
          _977 = (float)((int)(_976));
          _978 = (float)((int)(_972));
          _979 = _977 / _978;
          _987 = ((-0.0f - abs(_977 - (_978 * 0.5f))) / _978) + 1.0f;
          _988 = _987 * _987;
          _990 = (frac(sin(dot(float2((_723 + 0.5f), (_725 + 0.5f)), float2(41.97f, 289.13f))) * 43758.547f) + -0.5f) * (_881 * 0.1f);
          _996 = ((_979 * _959) + _751) - ((_990 * _959) * _988);
          _998 = ((_979 * _960) + _753) - ((_990 * _960) * _988);
          if (!((_998 > 1.0f) || ((_998 < 0.0f) || ((_996 < 0.0f) || (_996 > 1.0f))))) {
            _1009 = WaveReadLaneFirst(_materialIndex);
            _1017 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1009 < (uint)170000), _1009, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassTex);
            if (!((((_979 * _961) + 1.0f) - saturate(select(((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1017 < (uint)65000), _1017, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearClamp, float2(_996, _998)))).x) < 0.8f), 0.0f, 1.0f) * _790)) < 0.0f)) {
              _1033 = (int)(_976) + (int)(1);
              if ((int)_976 < (int)_972) {
                _976 = _1033;
                continue;
              } else {
                _1036 = 0.0f;
              }
            } else {
              _1036 = 1.0f;
            }
          } else {
            _1036 = 0.0f;
          }
          _1038 = _1036;
          break;
        }
      } else {
        _1038 = 0.0f;
      }
      _1039 = _881 * _795;
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _1046 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - (_1039 * _811)), (TEXCOORD.y - (_1039 * _812))));
      _1056 = (pow(_1046.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1057 = (pow(_1046.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1058 = (pow(_1046.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1086 = WaveReadLaneFirst(_materialIndex);
      _1094 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1086 < (uint)170000), _1086, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassSideColor);
      _1097 = (float)((uint)((uint)(((uint)((uint)(_1094)) >> 16) & 255)));
      _1100 = (float)((uint)((uint)(((uint)((uint)(_1094)) >> 8) & 255)));
      _1102 = (float)((uint)((uint)(_1094 & 255)));
      _1131 = saturate(_795 + 0.3f);  // [sem: expr_sat]
      _1132 = _1131 * select(((_1097 * 0.003921569f) < 0.04045f), (_1097 * 0.000303527f), exp2(log2((_1097 * 0.003717127f) + 0.052132703f) * 2.4f));
      _1133 = _1131 * select(((_1100 * 0.003921569f) < 0.04045f), (_1100 * 0.000303527f), exp2(log2((_1100 * 0.003717127f) + 0.052132703f) * 2.4f));
      _1134 = select(((_1102 * 0.003921569f) < 0.04045f), (_1102 * 0.000303527f), exp2(log2((_1102 * 0.003717127f) + 0.052132703f) * 2.4f)) * _1131;
      if (!(!(_881 <= 0.1f))) {
        _1137 = WaveReadLaneFirst(_materialIndex);
        _1145 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1137 < (uint)170000), _1137, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassParallaxIntensity);
        _1146 = _1145 * 10.0f;
        _1157 = ((_1146 * (_1132 - _704)) + _704);
        _1158 = ((_1146 * (_1133 - _705)) + _705);
        _1159 = ((_1146 * (_1134 - _706)) + _706);
      } else {
        _1157 = _1132;
        _1158 = _1133;
        _1159 = _1134;
      }
      _1173 = (((((exp2(log2(max(0.0f, (_1056 + -0.8359375f)) / (18.851562f - (_1056 * 18.6875f))) * 6.277395f) * 10000.0f) * _1157) - _870) * _1038) + _870);
      _1174 = (((((exp2(log2(max(0.0f, (_1057 + -0.8359375f)) / (18.851562f - (_1057 * 18.6875f))) * 6.277395f) * 10000.0f) * _1158) - _871) * _1038) + _871);
      _1175 = (((((exp2(log2(max(0.0f, (_1058 + -0.8359375f)) / (18.851562f - (_1058 * 18.6875f))) * 6.277395f) * 10000.0f) * _1159) - _872) * _1038) + _872);
    } else {
      _1173 = _870;
      _1174 = _871;
      _1175 = _872;
    }
    _1176 = WaveReadLaneFirst(_materialIndex);
    _1184 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1176 < (uint)170000), _1176, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassCrackIntensity);
    _1186 = _1184 * (_790 * (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_762 < (uint)65000), _762, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearBlackBorder, float2(_751, _753)))).y));
    _1191 = max(0.001f, _exposure0.x);
    _1199 = rsqrt(dot(float3(_713, _712, 1.0f), float3(_713, _712, 1.0f)));  // [sem: invLength]
    _1200 = _1199 * _713;
    _1201 = _1199 * _712;
    _1202 = WaveReadLaneFirst(_materialIndex);
    _1210 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1202 < (uint)170000), _1202, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._glassLightDir);
    _1212 = (_1210 * 2.0f) + -1.0f;
    _1214 = rsqrt(dot(float3(_1212, _1212, 1.0f), float3(_1212, _1212, 1.0f)));  // [sem: invLength]
    _1215 = _1212 * _1214;
    _1222 = _1215 + _1200;
    _1223 = _1215 + _1201;
    _1224 = _1214 + _1199;
    _1226 = rsqrt(dot(float3(_1222, _1223, _1224), float3(_1222, _1223, _1224)));  // [sem: invLength]
    _1240 = ((exp2(log2(1.0f - saturate(dot(float3(_811, _812, _810), float3(_1200, _1201, _1199)))) * 1.2f) * _790) * exp2(log2(saturate(dot(float3(_811, _812, _810), float3((_1226 * _1222), (_1226 * _1223), (_1226 * _1224))))) * 60.0f)) / max(0.001f, _exposure0.x);
    _1245 = ((((_1186 * 0.8f) / _1191) + _1173) + _1240);
    _1246 = (((_1186 / _1191) + _1174) + _1240);
    _1247 = ((((_1186 * 0.9f) / _1191) + _1175) + _1240);
  } else {
    _1245 = _499;
    _1246 = _500;
    _1247 = _501;
  }
  _1248 = WaveReadLaneFirst(_materialIndex);
  _1256 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1248 < (uint)170000), _1248, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameRatio);
  _1257 = WaveReadLaneFirst(_materialIndex);
  _1265 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1257 < (uint)170000), _1257, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameColor);
  _1274 = ((float)((uint)((uint)(((uint)((uint)(_1265)) >> 16) & 255)))) * 0.003921569f;
  _1275 = ((float)((uint)((uint)(((uint)((uint)(_1265)) >> 8) & 255)))) * 0.003921569f;
  _1276 = ((float)((uint)((uint)(_1265 & 255)))) * 0.003921569f;
  [branch]
  if (!(!(_1256 >= 0.001f))) {
    if (!(_609 == _renderPassSelfPlayer)) {
      if (!(_609 == _renderPassTest)) {
        _1291 = select((_609 == _renderPassTargetFocus), 0.0f, 1.0f);
      } else {
        _1291 = 0.0f;
      }
    } else {
      _1291 = 0.0f;
    }
    _1292 = select(_612, 1.0f, _1291);
    _1293 = WaveReadLaneFirst(_materialIndex);
    _1301 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1293 < (uint)170000), _1293, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameFresnelPow);
    _1302 = abs(_1301);
    if (!(_612 || (!(_1302 > 0.0f)))) {
      _1317 = abs(1.0f - saturate(dot(float3((_587 * _577), (_587 * _581), (_587 * _585)), float3((-0.0f - _viewDir.x), (-0.0f - _viewDir.y), (-0.0f - _viewDir.z)))));
      _1323 = WaveReadLaneFirst(_materialIndex);
      _1331 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1323 < (uint)170000), _1323, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameFresnelIntensity);
      _1337 = ((saturate(_1331 * exp2(log2(select((_1301 < 0.0f), (1.0f - _1317), _1317)) * _1302)) + 0.002f) * _1292);
    } else {
      _1337 = _1292;
    }
    _1338 = WaveReadLaneFirst(_materialIndex);
    _1346 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1338 < (uint)170000), _1338, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameInverse);
    _1349 = select((_1346 > 0.001f), (1.0f - _1337), _1337);
    _1355 = max(0.001f, _exposure0.x);
    _1360 = ((_1349 * _1274) / _1355);
    _1361 = ((_1349 * _1275) / _1355);
    _1362 = ((_1349 * _1276) / _1355);
  } else {
    _1360 = _1245;
    _1361 = _1246;
    _1362 = _1247;
  }
  _1363 = WaveReadLaneFirst(_materialIndex);
  _1371 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1363 < (uint)170000), _1363, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineRatio);
  [branch]
  if (!(!(_1371 >= 0.001f))) {
    _1375 = _459 - _93;
    _1376 = (_458 - _92) * _32;
    _1381 = _1375 / ((abs(_1376) + 1e-05f) + abs(_1375));
    if (_1376 < 0.0f) {
      _1388 = (select((_1375 >= 0.0f), 2.0f, -2.0f) - _1381);
    } else {
      _1388 = _1381;
    }
    _1391 = WaveReadLaneFirst(_materialIndex);
    _1399 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1391 < (uint)170000), _1391, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineRotation);
    _1405 = WaveReadLaneFirst(_materialIndex);
    _1413 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1405 < (uint)170000), _1405, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineDensity);
    _1417 = floor(max(1.0f, (_1413 * 100.0f))) * (((_1388 * 0.25f) + 0.5f) + _1399);
    _1418 = floor(_1417);
    _1432 = 0.6f - (frac(sin(_1418 * 12.9898f) * 43758.547f) * 0.6f);
    _1433 = WaveReadLaneFirst(_materialIndex);
    _1441 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1433 < (uint)170000), _1433, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineDensityRandom);
    _1452 = WaveReadLaneFirst(_materialIndex);
    _1460 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1452 < (uint)170000), _1452, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineCenterRadius);
    _1462 = saturate(_1432 - _1460);  // [sem: expr_sat]
    _1468 = WaveReadLaneFirst(_materialIndex);
    _1476 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1468 < (uint)170000), _1468, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineLengthRandom);
    _1481 = WaveReadLaneFirst(_materialIndex);
    _1489 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1481 < (uint)170000), _1481, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLineCenterRadius);
    _1492 = WaveReadLaneFirst(_materialIndex);
    _1500 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1492 < (uint)170000), _1492, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._speedLinePolarDistortion);
    _1504 = WaveReadLaneFirst(_materialIndex);
    _1512 = WaveReadLaneFirst(BindlessParameters_PostProcessTransition[((int)((uint)((uint)(select(((uint)_1504 < (uint)170000), _1504, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition._impactFrameInverse);
    _1514 = select((_1512 > 0.001f), 1.0f, 0.0f);
    _1517 = max(0.001f, _exposure0.x);
    _1539 = (saturate(saturate(((((saturate(saturate(((1.0f - abs(((((((frac(sin(_1418 * 37.719f) * 43758.547f) * 2.0f) + -1.0f) * _1432) * _1441) + frac(_1417)) * 2.0f) + -1.0f)) - _1462) / max(0.0001f, (1.0f - _1462))) - (_1476 * frac(sin(_1418 * 78.233f) * 43758.547f))) * sqrt((_1376 * _1376) + (_1375 * _1375))) - _1489) * 100.0f) + 0.5f) + _1500)) * _1371) * saturate(dot(float3((_50 - _viewPos.x), (_51 - _viewPos.y), (_52 - _viewPos.z)), float3(_viewDir.x, _viewDir.y, _viewDir.z)));
    _1550 = ((_1539 * (((_1274 / _1517) * _1514) - _1360)) + _1360);
    _1551 = ((_1539 * (((_1275 / _1517) * _1514) - _1361)) + _1361);
    _1552 = ((_1539 * (((_1276 / _1517) * _1514) - _1362)) + _1362);
  } else {
    _1550 = _1360;
    _1551 = _1361;
    _1552 = _1362;
  }
  _1553 = (uint)(SV_Position.y);
  if (_etcParams.y == 1.0f) {
    _1566 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _1553, 0)))).x) & 127)))) + 0.5f);
  } else {
    _1566 = 1.0f;
  }
  _1569 = (_localToneMappingParams.w > 0.0f);
  if (_1569) {
    _1575 = _userImageAdjust.z * _exposure0.x;
    _1624 = exp2(log2(max(0.0f, (((_1575 * max(0.0f, (((_1550 * 1.70505f) - (_1551 * 0.62179f)) - (_1552 * 0.08326f)))) * _slopeParams.x) + _offsetParams.x))) * _powerParams.x);
    _1625 = exp2(log2(max(0.0f, (((max(0.0f, (((_1551 * 1.1408f) - (_1550 * 0.13026f)) - (_1552 * 0.01055f))) * _1575) * _slopeParams.y) + _offsetParams.y))) * _powerParams.y);
    _1626 = exp2(log2(max(0.0f, (((max(0.0f, (((_1550 * -0.024f) - (_1551 * 0.12897f)) + (_1552 * 1.15297f))) * _1575) * _slopeParams.z) + _offsetParams.z))) * _powerParams.z);
    _1628 = dot(float3(_1624, _1625, _1626), float3(0.212671f, 0.71516f, 0.072169f));
    _1635 = ((_1624 - _1628) * _powerParams.w) + _1628;
    _1636 = ((_1625 - _1628) * _powerParams.w) + _1628;
    _1637 = ((_1626 - _1628) * _powerParams.w) + _1628;
    _1656 = min(max(log2(mad(_1637, 0.079223745f, mad(_1636, 0.0784336f, (_1635 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1657 = min(max(log2(mad(_1637, 0.07916613f, mad(_1636, 0.87846863f, (_1635 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1658 = min(max(log2(mad(_1637, 0.879143f, mad(_1636, 0.0784336f, (_1635 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1659 = _1656 * 0.060606062f;
    _1660 = _1657 * 0.060606062f;
    _1661 = _1658 * 0.060606062f;
    _1662 = _1659 * _1659;
    _1663 = _1660 * _1660;
    _1664 = _1661 * _1661;
    _1710 = min(0.0f, (-0.0f - (((_1656 * 0.0072181816f) + ((_1662 * 0.4298f) + (((_1662 * _1662) * ((31.96f - (_1656 * 2.4327273f)) + (_1662 * 15.5f))) - ((_1656 * 0.41624245f) * _1662)))) + -0.00232f)));
    _1711 = min(0.0f, (-0.0f - (((_1657 * 0.0072181816f) + ((_1663 * 0.4298f) + (((_1663 * _1663) * ((31.96f - (_1657 * 2.4327273f)) + (_1663 * 15.5f))) - ((_1657 * 0.41624245f) * _1663)))) + -0.00232f)));
    _1712 = min(0.0f, (-0.0f - (((_1658 * 0.0072181816f) + ((_1664 * 0.4298f) + (((_1664 * _1664) * ((31.96f - (_1658 * 2.4327273f)) + (_1664 * 15.5f))) - ((_1658 * 0.41624245f) * _1664)))) + -0.00232f)));
    _1713 = -0.0f - _1710;
    _1714 = -0.0f - _1711;
    _1715 = -0.0f - _1712;
    _1716 = dot(float3(_1713, _1714, _1715), float3(0.2126f, 0.7152f, 0.0722f));
    if (_nightToneParm == 1) {
      _1733 = exp2(exp2(log2(abs((_time.w * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _1734 = -0.79999995f / _1733;
      _1735 = -1.2f / _1733;
      _1736 = 0.20000005f / _1733;
      _1742 = saturate((_exposure2.x + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _1745 = saturate((_exposure2.x + -0.1f) * 2.0f);  // [sem: expr_sat]
      _1752 = (_1734 + 1.4f) + (_1745 * (-0.39999998f - _1734));
      _1753 = (_1735 + 1.6f) + (_1745 * (-0.6f - _1735));
      _1754 = (_1736 + 0.9f) + (_1745 * (0.5f - _1736));
      _1771 = (lerp(_1753, 1.2f, _1742));  // [sem: blended]
      _1772 = (lerp(_1752, 1.0f, _1742));  // [sem: blended]
      _1773 = (lerp(_1754, 1.4f, _1742));  // [sem: blended]
    } else {
      _1771 = ((saturate((_exposure2.x + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _1772 = 1.0f;  // [sem: blended]
      _1773 = 1.4f;  // [sem: blended]
    }
    _1783 = 1.0f - _1771;
    _1808 = ((exp2(log2(((saturate((_1710 * _1710) * _1713) * _1783) + _1771) * _1713) * _1772) - _1716) * _1773) + _1716;
    _1809 = ((exp2(log2(((saturate((_1711 * _1711) * _1714) * _1783) + _1771) * _1714) * _1772) - _1716) * _1773) + _1716;
    _1810 = ((exp2(log2(((saturate((_1712 * _1712) * _1715) * _1783) + _1771) * _1715) * _1772) - _1716) * _1773) + _1716;
    _1829 = saturate(exp2(log2(mad(_1810, -0.09902974f, mad(_1809, -0.09802088f, (_1808 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _1830 = saturate(exp2(log2(mad(_1810, -0.098961174f, mad(_1809, 1.1519032f, (_1808 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _1831 = saturate(exp2(log2(mad(_1810, 1.1510737f, mad(_1809, -0.09804345f, (_1808 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    if (_etcParams.z == 0.0f) {
      _1837 = 1.0f - abs(_etcParams.w);
      _1841 = saturate(_etcParams.w);  // [sem: expr_sat]
      _1842 = (_1837 * _1829) + _1841;
      _1843 = (_1837 * _1830) + _1841;
      _1844 = (_1837 * _1831) + _1841;
      if (_colorGradingParams.w > 0.0f) {
        _1849 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
        _1866 = (((max(0.0f, (1.0f - _1842)) - _1842) * _1849) + _1842);
        _1867 = (((max(0.0f, (1.0f - _1843)) - _1843) * _1849) + _1843);
        _1868 = (((max(0.0f, (1.0f - _1844)) - _1844) * _1849) + _1844);
      } else {
        _1866 = _1842;
        _1867 = _1843;
        _1868 = _1844;
      }
      _1874 = _userImageAdjust.y + 1.0f;
      _1878 = _userImageAdjust.x + 0.5f;
      _1879 = ((_1866 + -0.5f) * _1874) + _1878;
      _1880 = ((_1867 + -0.5f) * _1874) + _1878;
      _1881 = ((_1868 + -0.5f) * _1874) + _1878;
      _1911 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1922 = exp2(log2(saturate(mad(_colorBlind0.z, _1881, mad(_colorBlind0.y, _1880, (_colorBlind0.x * _1879))))) * _1911);
      _1923 = exp2(log2(saturate(mad(_colorBlind1.z, _1881, mad(_colorBlind1.y, _1880, (_colorBlind1.x * _1879))))) * _1911);
      _1924 = exp2(log2(saturate(mad(_colorBlind2.z, _1881, mad(_colorBlind2.y, _1880, (_colorBlind2.x * _1879))))) * _1911);
    } else {
      _1922 = _1829;
      _1923 = _1830;
      _1924 = _1831;
    }
  } else {
    _1922 = _1550;
    _1923 = _1551;
    _1924 = _1552;
  }
  if (_etcParams.y > 1.0f) {
    _1933 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _1934 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _1938 = saturate(1.0f - (dot(float2(_1933, _1934), float2(_1933, _1934)) * saturate(_etcParams.y + -1.0f)));  // [sem: expr_sat]
    _1943 = (_1938 * _1922);
    _1944 = (_1938 * _1923);
    _1945 = (_1938 * _1924);
  } else {
    _1943 = _1922;
    _1944 = _1923;
    _1945 = _1924;
  }
  if (_1569 && (_etcParams.z > 0.0f)) {
    _1975 = select((_1943 <= 0.0031308f), (_1943 * 12.92f), (((pow(_1943, 0.41666666f)) * 1.055f) + -0.055f));
    _1976 = select((_1944 <= 0.0031308f), (_1944 * 12.92f), (((pow(_1944, 0.41666666f)) * 1.055f) + -0.055f));
    _1977 = select((_1945 <= 0.0031308f), (_1945 * 12.92f), (((pow(_1945, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1975 = _1943;
    _1976 = _1944;
    _1977 = _1945;
  }
  if (!(!(_etcParams.y >= 1.0f))) {
    _1982 = (float)((uint)((uint)(_1553)));
    if (!(_1982 < _viewDir.w)) {
      if (!(_1982 >= (_screenSizeAndInvSize.y - _viewDir.w))) {
        _1991 = _1975;
        _1992 = _1976;
        _1993 = _1977;
      } else {
        _1991 = 0.0f;
        _1992 = 0.0f;
        _1993 = 0.0f;
      }
    } else {
      _1991 = 0.0f;
      _1992 = 0.0f;
      _1993 = 0.0f;
    }
  } else {
    _1991 = _1975;
    _1992 = _1976;
    _1993 = _1977;
  }
  _2003 = exp2(log2(_1991 * 0.0001f) * 0.15930176f);
  _2004 = exp2(log2(_1992 * 0.0001f) * 0.15930176f);
  _2005 = exp2(log2(_1993 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_2003 * 18.6875f) + 1.0f)) * ((_2003 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_2004 * 18.6875f) + 1.0f)) * ((_2004 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_2005 * 18.6875f) + 1.0f)) * ((_2005 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _1566;
  return SV_Target;
}
