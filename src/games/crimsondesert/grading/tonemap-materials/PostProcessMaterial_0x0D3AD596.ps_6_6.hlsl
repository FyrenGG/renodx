struct PostProcessFocusStruct {
  float _focusRatio;
  float _focusSceneDepthFade;
  float _focusBackgroundSaturation;
  float _focus3DBlend;
  float _focusCharacterMaterialMask;
  float _focusColorBrightness;
  uint _focusColor;
  float _focusColorRemap;
  float _maskRatio;
  float _maskNoiseIntensity;
  float _maskBlurThickness;
  float _maskBlurPower;
  uint _maskNoiseTexture;
  float _playerFocusRadius;
  float _playerFocusCenterRadius;
  float _playerFocusPower;
  float3 _playerFocusPositionOffset;
  float _targetFocusRadius;
  float _targetFocusCenterRadius;
  float _targetFocusPower;
  float3 _targetFocusPositionOffset;
  float _connectPlayerTargetDistance;
  float _connectPlayerTargetPower;
  float _worldFocusRadius;
  float _worldFocusCenterRadius;
  float _worldFocusPower;
  float3 _worldFocusPosition;
};


Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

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

struct BindlessParameters_PostProcessFocus {
  PostProcessFocusStruct BindlessParameters_PostProcessFocus;
};

typedef BindlessParameters_PostProcessFocus BindlessParameters_PostProcessFocus_t;
ConstantBuffer<BindlessParameters_PostProcessFocus_t> BindlessParameters_PostProcessFocus[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _24;
  float _26;
  float _27;
  float _28;
  float4 _31;
  float _41;
  float _42;
  float _43;
  float _68;
  float _69;
  float _70;
  int _71;
  float _78;
  float _79;
  float _409;
  float _410;
  float _411;
  float _412;
  float _413;
  float _414;
  float _415;
  float _597;
  float _603;
  float _604;
  float _605;
  float _606;
  float _607;
  float _608;
  float _609;
  float _784;
  float _790;
  float _791;
  float _1016;
  float _1033;
  float _1034;
  float _1163;
  float _1231;
  float _1232;
  float _1233;
  float _1270;
  float _1271;
  float _1272;
  float _1286;
  float _1491;
  float _1492;
  float _1493;
  float _1586;
  float _1587;
  float _1588;
  float _1642;
  float _1643;
  float _1644;
  float _1663;
  float _1664;
  float _1665;
  float _1695;
  float _1696;
  float _1697;
  float _1711;
  float _1712;
  float _1713;
  float _84;
  float _87;
  float _89;
  float _90;
  float _92;
  float _93;
  float _94;
  float _95;
  float _97;
  float _98;
  float _99;
  float _100;
  float _102;
  float _103;
  float _104;
  float _105;
  float _107;
  float _108;
  float _109;
  float _110;
  float _126;
  float _127;
  float _128;
  float _129;
  int _130;
  int _137;
  int _138;
  float _141;
  float _144;
  float _146;
  float _175;
  float _176;
  int _180;
  float _187;
  float _188;
  float _189;
  float _190;
  float _191;
  int _192;
  float _199;
  float _200;
  int _201;
  float _208;
  float _209;
  int _210;
  float _217;
  float _218;
  int _219;
  float _226;
  float _227;
  int _230;
  float _237;
  float _238;
  float _240;
  float _241;
  float _242;
  int _243;
  float _250;
  float _251;
  float _252;
  float _253;
  float _254;
  float _255;
  float _256;
  float _257;
  float _258;
  int _259;
  float _266;
  float _267;
  float _269;
  float _270;
  float _271;
  float _273;
  float _274;
  float _275;
  float _276;
  float _277;
  float _278;
  float _279;
  float _280;
  float _281;
  float _282;
  float _292;
  float _296;
  float _297;
  float _298;
  float _300;
  float _301;
  float _302;
  float _304;
  float _305;
  float _306;
  float _308;
  float _309;
  float _310;
  float _322;
  float _323;
  float _327;
  float _329;
  float _331;
  float _333;
  float _337;
  float _338;
  float _339;
  float _351;
  float _357;
  float _358;
  float _359;
  float _367;
  float _368;
  float _369;
  float _381;
  float _387;
  float _388;
  float _395;
  float _396;
  float _404;
  int _418;
  float _425;
  float _426;
  float _428;
  float _429;
  float _430;
  int _431;
  float _438;
  float _439;
  float _440;
  float _441;
  float _442;
  float _443;
  float _444;
  float _445;
  float _446;
  int _447;
  float _454;
  float _455;
  float _457;
  float _458;
  float _459;
  float _461;
  float _462;
  float _463;
  float _464;
  float _465;
  float _466;
  float _467;
  float _468;
  float _469;
  float _470;
  float _480;
  float _484;
  float _485;
  float _486;
  float _488;
  float _489;
  float _490;
  float _492;
  float _493;
  float _494;
  float _496;
  float _497;
  float _498;
  float _510;
  float _511;
  float _515;
  float _517;
  float _519;
  float _521;
  float _525;
  float _526;
  float _527;
  float _539;
  float _545;
  float _546;
  float _547;
  float _555;
  float _556;
  float _557;
  float _569;
  float _575;
  float _576;
  float _583;
  float _584;
  float _592;
  int _612;
  float _619;
  float _620;
  int _621;
  float _628;
  float _629;
  float _630;
  float _631;
  float _632;
  float _633;
  int _634;
  float _641;
  float _642;
  float _644;
  float _645;
  float _646;
  float _648;
  float _649;
  float _650;
  float _651;
  float _652;
  float _653;
  float _655;
  float _656;
  float _657;
  float _667;
  float _671;
  float _672;
  float _673;
  float _675;
  float _676;
  float _677;
  float _679;
  float _680;
  float _681;
  float _683;
  float _684;
  float _685;
  float _697;
  float _698;
  float _702;
  float _704;
  float _706;
  float _708;
  float _712;
  float _713;
  float _714;
  float _726;
  float _732;
  float _733;
  float _734;
  float _742;
  float _743;
  float _744;
  float _756;
  float _762;
  float _763;
  float _770;
  float _771;
  float _779;
  int _792;
  float _799;
  float _800;
  int _807;
  float _814;
  float _815;
  float _816;
  float _817;
  float _818;
  float _819;
  float _820;
  float _821;
  float _822;
  float _823;
  float _827;
  float _834;
  float _835;
  float _836;
  float _845;
  float _849;
  float _850;
  float _851;
  float _852;
  float _853;
  float _854;
  float _856;
  float _857;
  float _858;
  float _860;
  float _861;
  float _862;
  float _864;
  float _865;
  float _866;
  float _868;
  float _869;
  float _870;
  float _882;
  float _883;
  float _888;
  float _890;
  float _892;
  float _894;
  float _898;
  float _899;
  float _900;
  float _912;
  float _918;
  float _919;
  float _920;
  float _924;
  float _925;
  float _926;
  float _927;
  float _939;
  float _940;
  float _943;
  float _947;
  float _948;
  float _949;
  float _961;
  float _967;
  float _968;
  float _988;
  float _989;
  float _990;
  float _991;
  float _992;
  float _996;
  float _1003;
  float _1004;
  float _1011;
  float _1017;
  float _1018;
  float _1019;
  float _1026;
  float4 _1037;
  float _1044;
  float _1045;
  int _1066;
  float _1073;
  float _1074;
  float _1080;
  float _1081;
  float _1094;
  float _1105;
  float _1106;
  bool _1118;
  int _1126;
  float _1133;
  float _1134;
  float _1137;
  int _1138;
  float _1145;
  float _1146;
  int _1150;
  float _1157;
  float _1158;
  float _1176;
  int _1182;
  float _1189;
  float _1190;
  int _1195;
  float _1202;
  float _1203;
  float _1205;
  float _1217;
  int _1234;
  float _1241;
  float _1242;
  float _1246;
  float _1248;
  float _1249;
  float _1256;
  float _1257;
  float _1258;
  float _1259;
  uint _1273;
  float _1275;
  float _1288;
  bool _1289;
  float _1292;
  float _1294;
  float _1295;
  float _1318;
  float _1319;
  float _1320;
  float _1322;
  float _1323;
  float _1324;
  float _1326;
  float _1327;
  float _1328;
  float _1344;
  float _1345;
  float _1346;
  float _1347;
  float _1348;
  float _1355;
  float _1356;
  float _1357;
  float _1376;
  float _1377;
  float _1378;
  float _1379;
  float _1380;
  float _1381;
  float _1382;
  float _1383;
  float _1384;
  float _1430;
  float _1431;
  float _1432;
  float _1433;
  float _1434;
  float _1435;
  float _1436;
  float _1438;
  int _1440;
  float _1444;
  float _1453;
  float _1454;
  float _1455;
  float _1456;
  float _1462;
  float _1465;
  float _1472;
  float _1473;
  float _1474;
  float _1503;
  float _1528;
  float _1529;
  float _1530;
  float _1549;
  float _1550;
  float _1551;
  float _1552;
  float _1555;
  float _1557;
  float _1561;
  float _1562;
  float _1563;
  float _1564;
  float _1566;
  float _1569;
  float _1589;
  float _1590;
  float _1594;
  float _1598;
  float _1599;
  float _1600;
  float _1601;
  float _1603;
  float _1604;
  float _1605;
  float _1607;
  float _1608;
  float _1609;
  float _1611;
  float _1612;
  float _1613;
  float _1626;
  float _1631;
  float _1653;
  float _1654;
  float _1658;
  float _1666;
  float _1701;
  float _1702;
  float _1706;
  float _1723;
  float _1724;
  float _1725;
  _24 = _materialIndex;
  _26 = _screenSizeAndInvSize.x;
  _27 = _screenSizeAndInvSize.y;
  _28 = _26 / _27;
  _31 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _41 = (pow(_31.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _42 = (pow(_31.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _43 = (pow(_31.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _68 = exp2(log2(max(0.0f, (_41 + -0.8359375f)) / (18.851562f - (_41 * 18.6875f))) * 6.277395f) * 10000.0f;
  _69 = exp2(log2(max(0.0f, (_42 + -0.8359375f)) / (18.851562f - (_42 * 18.6875f))) * 6.277395f) * 10000.0f;
  _70 = exp2(log2(max(0.0f, (_43 + -0.8359375f)) / (18.851562f - (_43 * 18.6875f))) * 6.277395f) * 10000.0f;
  _71 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessFocus_load]
  _78 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_71 < (uint)170000), _71, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._focusRatio;
  _79 = WaveReadLaneFirst(_78);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
  if (!(!(_79 >= 0.001f))) {
    _84 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_depth_sample]
    _87 = (TEXCOORD.x * 2.0f) + -1.0f;
    _89 = 1.0f - (TEXCOORD.y * 2.0f);
    _90 = max(1e-07f, _84.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
    _92 = _invViewProj[0].x;
    _93 = _invViewProj[1].x;
    _94 = _invViewProj[2].x;
    _95 = _invViewProj[3].x;
    _97 = _invViewProj[0].y;
    _98 = _invViewProj[1].y;
    _99 = _invViewProj[2].y;
    _100 = _invViewProj[3].y;
    _102 = _invViewProj[0].z;
    _103 = _invViewProj[1].z;
    _104 = _invViewProj[2].z;
    _105 = _invViewProj[3].z;
    _107 = _invViewProj[0].w;
    _108 = _invViewProj[1].w;
    _109 = _invViewProj[2].w;
    _110 = _invViewProj[3].w;
    _126 = mad(_105, _90, mad(_100, _89, (_95 * _87))) + _110;
    _127 = (mad(_102, _90, mad(_97, _89, (_92 * _87))) + _107) / _126;
    _128 = (mad(_103, _90, mad(_98, _89, (_93 * _87))) + _108) / _126;
    _129 = (mad(_104, _90, mad(_99, _89, (_94 * _87))) + _109) / _126;
    _130 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessFocus_load]
    _137 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_130 < (uint)170000), _130, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._focusColor;
    _138 = WaveReadLaneFirst(_137);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
    _141 = (float)((uint)((uint)(((uint)((uint)(_138)) >> 16) & 255)));
    _144 = (float)((uint)((uint)(((uint)((uint)(_138)) >> 8) & 255)));
    _146 = (float)((uint)((uint)(_138 & 255)));
    _175 = _exposure0.x;
    _176 = max(0.001f, _175);
    _180 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessFocus_load]
    _187 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_180 < (uint)170000), _180, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._focusColorBrightness;
    _188 = WaveReadLaneFirst(_187);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
    _189 = _188 * (select(((_141 * 0.003921569f) < 0.04045f), (_141 * 0.000303527f), exp2(log2((_141 * 0.003717127f) + 0.052132703f) * 2.4f)) / _176);
    _190 = _188 * (select(((_144 * 0.003921569f) < 0.04045f), (_144 * 0.000303527f), exp2(log2((_144 * 0.003717127f) + 0.052132703f) * 2.4f)) / _176);
    _191 = _188 * (select(((_146 * 0.003921569f) < 0.04045f), (_146 * 0.000303527f), exp2(log2((_146 * 0.003717127f) + 0.052132703f) * 2.4f)) / _176);
    _192 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessFocus_load]
    _199 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_192 < (uint)170000), _192, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._playerFocusRadius;
    _200 = WaveReadLaneFirst(_199);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
    _201 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessFocus_load]
    _208 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_201 < (uint)170000), _201, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._targetFocusRadius;
    _209 = WaveReadLaneFirst(_208);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
    _210 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessFocus_load]
    _217 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_210 < (uint)170000), _210, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._worldFocusRadius;
    _218 = WaveReadLaneFirst(_217);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
    _219 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessFocus_load]
    _226 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_219 < (uint)170000), _219, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._focus3DBlend;
    _227 = WaveReadLaneFirst(_226);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
    if (!(!(_200 >= 0.001f))) {
      _230 = WaveReadLaneFirst(_24);
      // [sem: bindlessParameters_PostProcessFocus_load]
      _237 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_230 < (uint)170000), _230, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._playerFocusCenterRadius;
      _238 = WaveReadLaneFirst(_237);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
      _240 = _mainPosition.x;
      _241 = _mainPosition.y;
      _242 = _mainPosition.z;
      _243 = WaveReadLaneFirst(_24);
      // [sem: bindlessParameters_PostProcessFocus_load]
      _250 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_243 < (uint)170000), _243, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._playerFocusPositionOffset.x;
      // [sem: bindlessParameters_PostProcessFocus_load]
      _251 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_243 < (uint)170000), _243, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._playerFocusPositionOffset.y;
      // [sem: bindlessParameters_PostProcessFocus_load]
      _252 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_243 < (uint)170000), _243, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._playerFocusPositionOffset.z;
      _253 = WaveReadLaneFirst(_250);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
      _254 = WaveReadLaneFirst(_251);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
      _255 = WaveReadLaneFirst(_252);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
      _256 = _253 + _240;
      _257 = _254 + _241;
      _258 = _255 + _242;
      _259 = WaveReadLaneFirst(_24);
      // [sem: bindlessParameters_PostProcessFocus_load]
      _266 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_259 < (uint)170000), _259, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._playerFocusPower;
      _267 = WaveReadLaneFirst(_266);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
      _269 = _viewDir.x;
      _270 = _viewDir.y;
      _271 = _viewDir.z;
      _273 = _viewPos.x;
      _274 = _viewPos.y;
      _275 = _viewPos.z;
      _276 = _256 - _273;
      _277 = _257 - _274;
      _278 = _258 - _275;
      _279 = dot(float3(_276, _277, _278), float3(_269, _270, _271));
      _280 = _127 - _256;
      _281 = _128 - _257;
      _282 = _129 - _258;
      _292 = saturate((sqrt(((_281 * _281) + (_280 * _280)) + (_282 * _282)) - _238) / max(0.001f, _200));  // [sem: expr_sat]
      if (_227 < 1.0f) {
        _296 = _viewProjRelative[0].x;
        _297 = _viewProjRelative[1].x;
        _298 = _viewProjRelative[3].x;
        _300 = _viewProjRelative[0].y;
        _301 = _viewProjRelative[1].y;
        _302 = _viewProjRelative[3].y;
        _304 = _viewProjRelative[0].z;
        _305 = _viewProjRelative[1].z;
        _306 = _viewProjRelative[3].z;
        _308 = _viewProjRelative[0].w;
        _309 = _viewProjRelative[1].w;
        _310 = _viewProjRelative[3].w;
        _322 = mad(_306, _278, mad(_302, _277, (_298 * _276))) + _310;
        _323 = (mad(_304, _278, mad(_300, _277, (_296 * _276))) + _308) / _322;
        _327 = 0.5f - (((mad(_305, _278, mad(_301, _277, (_297 * _276))) + _309) / _322) * 0.5f);
        _329 = _view[0].x;
        _331 = _view[0].y;
        _333 = _view[0].z;
        _337 = (_329 * _200) + _276;
        _338 = (_331 * _200) + _277;
        _339 = (_333 * _200) + _278;
        _351 = mad(_306, _339, mad(_302, _338, (_337 * _298))) + _310;
        _357 = (0.5f - (((mad(_305, _339, mad(_301, _338, (_337 * _297))) + _309) / _351) * 0.5f)) - _327;
        _358 = _28 * 0.5f;
        _359 = _358 * (((mad(_304, _339, mad(_300, _338, (_337 * _296))) + _308) / _351) - _323);
        _367 = (_329 * _238) + _276;
        _368 = (_331 * _238) + _277;
        _369 = (_333 * _238) + _278;
        _381 = mad(_306, _369, mad(_302, _368, (_367 * _298))) + _310;
        _387 = (0.5f - (((mad(_305, _369, mad(_301, _368, (_367 * _297))) + _309) / _381) * 0.5f)) - _327;
        _388 = _358 * (((mad(_304, _369, mad(_300, _368, (_367 * _296))) + _308) / _381) - _323);
        _395 = TEXCOORD.y - _327;
        _396 = ((TEXCOORD.x + -0.5f) - (_323 * 0.5f)) * _28;
        // [sem: expr_sat]
        _404 = saturate((sqrt((_395 * _395) + (_396 * _396)) - sqrt((_387 * _387) + (_388 * _388))) / max(0.001f, sqrt((_357 * _357) + (_359 * _359))));
        _409 = (lerp(_404, _292, _227));  // [sem: blended]
        _410 = _238;
        _411 = _267;
        _412 = _256;
        _413 = _257;
        _414 = _258;
        _415 = _279;
      } else {
        _409 = _292;  // [sem: blended]
        _410 = _238;
        _411 = _267;
        _412 = _256;
        _413 = _257;
        _414 = _258;
        _415 = _279;
      }
    } else {
      _409 = 1.0f;  // [sem: blended]
      _410 = 0.0f;
      _411 = 1.0f;
      _412 = 0.0f;
      _413 = 0.0f;
      _414 = 0.0f;
      _415 = 1.0f;
    }
    if (!(!(_209 >= 0.001f))) {
      _418 = WaveReadLaneFirst(_24);
      // [sem: bindlessParameters_PostProcessFocus_load]
      _425 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_418 < (uint)170000), _418, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._targetFocusCenterRadius;
      _426 = WaveReadLaneFirst(_425);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
      _428 = _targetFocusPosition.x;
      _429 = _targetFocusPosition.y;
      _430 = _targetFocusPosition.z;
      _431 = WaveReadLaneFirst(_24);
      // [sem: bindlessParameters_PostProcessFocus_load]
      _438 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_431 < (uint)170000), _431, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._targetFocusPositionOffset.x;
      // [sem: bindlessParameters_PostProcessFocus_load]
      _439 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_431 < (uint)170000), _431, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._targetFocusPositionOffset.y;
      // [sem: bindlessParameters_PostProcessFocus_load]
      _440 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_431 < (uint)170000), _431, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._targetFocusPositionOffset.z;
      _441 = WaveReadLaneFirst(_438);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
      _442 = WaveReadLaneFirst(_439);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
      _443 = WaveReadLaneFirst(_440);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
      _444 = _441 + _428;
      _445 = _442 + _429;
      _446 = _443 + _430;
      _447 = WaveReadLaneFirst(_24);
      // [sem: bindlessParameters_PostProcessFocus_load]
      _454 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_447 < (uint)170000), _447, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._targetFocusPower;
      _455 = WaveReadLaneFirst(_454);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
      _457 = _viewDir.x;
      _458 = _viewDir.y;
      _459 = _viewDir.z;
      _461 = _viewPos.x;
      _462 = _viewPos.y;
      _463 = _viewPos.z;
      _464 = _444 - _461;
      _465 = _445 - _462;
      _466 = _446 - _463;
      _467 = dot(float3(_464, _465, _466), float3(_457, _458, _459));
      _468 = _127 - _444;
      _469 = _128 - _445;
      _470 = _129 - _446;
      _480 = saturate((sqrt(((_469 * _469) + (_468 * _468)) + (_470 * _470)) - _426) / max(0.001f, _209));  // [sem: expr_sat]
      if (_227 < 1.0f) {
        _484 = _viewProjRelative[0].x;
        _485 = _viewProjRelative[1].x;
        _486 = _viewProjRelative[3].x;
        _488 = _viewProjRelative[0].y;
        _489 = _viewProjRelative[1].y;
        _490 = _viewProjRelative[3].y;
        _492 = _viewProjRelative[0].z;
        _493 = _viewProjRelative[1].z;
        _494 = _viewProjRelative[3].z;
        _496 = _viewProjRelative[0].w;
        _497 = _viewProjRelative[1].w;
        _498 = _viewProjRelative[3].w;
        _510 = mad(_494, _466, mad(_490, _465, (_486 * _464))) + _498;
        _511 = (mad(_492, _466, mad(_488, _465, (_484 * _464))) + _496) / _510;
        _515 = 0.5f - (((mad(_493, _466, mad(_489, _465, (_485 * _464))) + _497) / _510) * 0.5f);
        _517 = _view[0].x;
        _519 = _view[0].y;
        _521 = _view[0].z;
        _525 = (_517 * _209) + _464;
        _526 = (_519 * _209) + _465;
        _527 = (_521 * _209) + _466;
        _539 = mad(_494, _527, mad(_490, _526, (_525 * _486))) + _498;
        _545 = (0.5f - (((mad(_493, _527, mad(_489, _526, (_525 * _485))) + _497) / _539) * 0.5f)) - _515;
        _546 = _28 * 0.5f;
        _547 = _546 * (((mad(_492, _527, mad(_488, _526, (_525 * _484))) + _496) / _539) - _511);
        _555 = (_517 * _426) + _464;
        _556 = (_519 * _426) + _465;
        _557 = (_521 * _426) + _466;
        _569 = mad(_494, _557, mad(_490, _556, (_555 * _486))) + _498;
        _575 = (0.5f - (((mad(_493, _557, mad(_489, _556, (_555 * _485))) + _497) / _569) * 0.5f)) - _515;
        _576 = _546 * (((mad(_492, _557, mad(_488, _556, (_555 * _484))) + _496) / _569) - _511);
        _583 = TEXCOORD.y - _515;
        _584 = ((TEXCOORD.x + -0.5f) - (_511 * 0.5f)) * _28;
        // [sem: expr_sat]
        _592 = saturate((sqrt((_583 * _583) + (_584 * _584)) - sqrt((_575 * _575) + (_576 * _576))) / max(0.001f, sqrt((_545 * _545) + (_547 * _547))));
        _597 = (lerp(_592, _480, _227));  // [sem: blended]
      } else {
        _597 = _480;  // [sem: blended]
      }
      _603 = ((saturate(_467) * (_597 + -1.0f)) + 1.0f);
      _604 = _426;
      _605 = _455;
      _606 = _444;
      _607 = _445;
      _608 = _446;
      _609 = _467;
    } else {
      _603 = 1.0f;
      _604 = 0.0f;
      _605 = 1.0f;
      _606 = 0.0f;
      _607 = 0.0f;
      _608 = 0.0f;
      _609 = 1.0f;
    }
    if (!(!(_218 >= 0.001f))) {
      _612 = WaveReadLaneFirst(_24);
      // [sem: bindlessParameters_PostProcessFocus_load]
      _619 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_612 < (uint)170000), _612, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._worldFocusCenterRadius;
      _620 = WaveReadLaneFirst(_619);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
      _621 = WaveReadLaneFirst(_24);
      // [sem: bindlessParameters_PostProcessFocus_load]
      _628 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_621 < (uint)170000), _621, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._worldFocusPosition.x;
      // [sem: bindlessParameters_PostProcessFocus_load]
      _629 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_621 < (uint)170000), _621, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._worldFocusPosition.y;
      // [sem: bindlessParameters_PostProcessFocus_load]
      _630 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_621 < (uint)170000), _621, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._worldFocusPosition.z;
      _631 = WaveReadLaneFirst(_628);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
      _632 = WaveReadLaneFirst(_629);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
      _633 = WaveReadLaneFirst(_630);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
      _634 = WaveReadLaneFirst(_24);
      // [sem: bindlessParameters_PostProcessFocus_load]
      _641 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_634 < (uint)170000), _634, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._worldFocusPower;
      _642 = WaveReadLaneFirst(_641);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
      _644 = _viewDir.x;
      _645 = _viewDir.y;
      _646 = _viewDir.z;
      _648 = _viewPos.x;
      _649 = _viewPos.y;
      _650 = _viewPos.z;
      _651 = _631 - _648;
      _652 = _632 - _649;
      _653 = _633 - _650;
      _655 = _127 - _631;
      _656 = _128 - _632;
      _657 = _129 - _633;
      _667 = saturate((sqrt(((_656 * _656) + (_655 * _655)) + (_657 * _657)) - _620) / max(0.001f, _218));  // [sem: expr_sat]
      if (_227 < 1.0f) {
        _671 = _viewProjRelative[0].x;
        _672 = _viewProjRelative[1].x;
        _673 = _viewProjRelative[3].x;
        _675 = _viewProjRelative[0].y;
        _676 = _viewProjRelative[1].y;
        _677 = _viewProjRelative[3].y;
        _679 = _viewProjRelative[0].z;
        _680 = _viewProjRelative[1].z;
        _681 = _viewProjRelative[3].z;
        _683 = _viewProjRelative[0].w;
        _684 = _viewProjRelative[1].w;
        _685 = _viewProjRelative[3].w;
        _697 = mad(_681, _653, mad(_677, _652, (_673 * _651))) + _685;
        _698 = (mad(_679, _653, mad(_675, _652, (_671 * _651))) + _683) / _697;
        _702 = 0.5f - (((mad(_680, _653, mad(_676, _652, (_672 * _651))) + _684) / _697) * 0.5f);
        _704 = _view[0].x;
        _706 = _view[0].y;
        _708 = _view[0].z;
        _712 = (_704 * _218) + _651;
        _713 = (_706 * _218) + _652;
        _714 = (_708 * _218) + _653;
        _726 = mad(_681, _714, mad(_677, _713, (_712 * _673))) + _685;
        _732 = (0.5f - (((mad(_680, _714, mad(_676, _713, (_712 * _672))) + _684) / _726) * 0.5f)) - _702;
        _733 = _28 * 0.5f;
        _734 = _733 * (((mad(_679, _714, mad(_675, _713, (_712 * _671))) + _683) / _726) - _698);
        _742 = (_704 * _620) + _651;
        _743 = (_706 * _620) + _652;
        _744 = (_708 * _620) + _653;
        _756 = mad(_681, _744, mad(_677, _743, (_742 * _673))) + _685;
        _762 = (0.5f - (((mad(_680, _744, mad(_676, _743, (_742 * _672))) + _684) / _756) * 0.5f)) - _702;
        _763 = _733 * (((mad(_679, _744, mad(_675, _743, (_742 * _671))) + _683) / _756) - _698);
        _770 = TEXCOORD.y - _702;
        _771 = ((TEXCOORD.x + -0.5f) - (_698 * 0.5f)) * _28;
        // [sem: expr_sat]
        _779 = saturate((sqrt((_770 * _770) + (_771 * _771)) - sqrt((_762 * _762) + (_763 * _763))) / max(0.001f, sqrt((_732 * _732) + (_734 * _734))));
        _784 = (lerp(_779, _667, _227));  // [sem: blended]
      } else {
        _784 = _667;  // [sem: blended]
      }
      _790 = ((saturate(dot(float3(_651, _652, _653), float3(_644, _645, _646))) * (_784 + -1.0f)) + 1.0f);
      _791 = _642;
    } else {
      _790 = 1.0f;
      _791 = 1.0f;
    }
    _792 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessFocus_load]
    _799 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_792 < (uint)170000), _792, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._connectPlayerTargetDistance;
    _800 = WaveReadLaneFirst(_799);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
    if (and((_209 >= 0.001f), and((_200 >= 0.001f), (_800 >= 0.01f)))) {
      _807 = WaveReadLaneFirst(_24);
      // [sem: bindlessParameters_PostProcessFocus_load]
      _814 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_807 < (uint)170000), _807, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._connectPlayerTargetPower;
      _815 = WaveReadLaneFirst(_814);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
      _816 = _410 + _200;
      _817 = _604 + _209;
      _818 = _606 - _412;
      _819 = _607 - _413;
      _820 = _608 - _414;
      _821 = _127 - _412;
      _822 = _128 - _413;
      _823 = _129 - _414;
      // [sem: expr_sat]
      _827 = saturate(dot(float3(_818, _819, _820), float3(_821, _822, _823)) / dot(float3(_818, _819, _820), float3(_818, _819, _820)));
      _834 = _821 - (_827 * _818);
      _835 = _822 - (_827 * _819);
      _836 = _823 - (_827 * _820);
      // [sem: expr_sat]
      _845 = saturate(sqrt(((_834 * _834) + (_835 * _835)) + (_836 * _836)) / max(0.001f, ((_827 * (_817 - _816)) + _816)));
      if (_227 < 1.0f) {
        _849 = _viewPos.x;
        _850 = _viewPos.y;
        _851 = _viewPos.z;
        _852 = _412 - _849;
        _853 = _413 - _850;
        _854 = _414 - _851;
        _856 = _viewProjRelative[0].x;
        _857 = _viewProjRelative[1].x;
        _858 = _viewProjRelative[3].x;
        _860 = _viewProjRelative[0].y;
        _861 = _viewProjRelative[1].y;
        _862 = _viewProjRelative[3].y;
        _864 = _viewProjRelative[0].z;
        _865 = _viewProjRelative[1].z;
        _866 = _viewProjRelative[3].z;
        _868 = _viewProjRelative[0].w;
        _869 = _viewProjRelative[1].w;
        _870 = _viewProjRelative[3].w;
        _882 = mad(_866, _854, mad(_862, _853, (_858 * _852))) + _870;
        _883 = (mad(_864, _854, mad(_860, _853, (_856 * _852))) + _868) / _882;
        _888 = 0.5f - (((mad(_865, _854, mad(_861, _853, (_857 * _852))) + _869) / _882) * 0.5f);
        _890 = _view[0].x;
        _892 = _view[0].y;
        _894 = _view[0].z;
        _898 = (_890 * _816) + _852;
        _899 = (_892 * _816) + _853;
        _900 = (_894 * _816) + _854;
        _912 = mad(_866, _900, mad(_862, _899, (_898 * _858))) + _870;
        _918 = (0.5f - (((mad(_865, _900, mad(_861, _899, (_898 * _857))) + _869) / _912) * 0.5f)) - _888;
        _919 = _28 * 0.5f;
        _920 = _919 * (((mad(_864, _900, mad(_860, _899, (_898 * _856))) + _868) / _912) - _883);
        _924 = sqrt((_918 * _918) + (_920 * _920));
        _925 = _606 - _849;
        _926 = _607 - _850;
        _927 = _608 - _851;
        _939 = mad(_866, _927, mad(_862, _926, (_858 * _925))) + _870;
        _940 = (mad(_864, _927, mad(_860, _926, (_856 * _925))) + _868) / _939;
        _943 = 0.5f - (((mad(_865, _927, mad(_861, _926, (_857 * _925))) + _869) / _939) * 0.5f);
        _947 = (_890 * _817) + _925;
        _948 = (_892 * _817) + _926;
        _949 = (_894 * _817) + _927;
        _961 = mad(_866, _949, mad(_862, _948, (_947 * _858))) + _870;
        _967 = (0.5f - (((mad(_865, _949, mad(_861, _948, (_947 * _857))) + _869) / _961) * 0.5f)) - _943;
        _968 = _919 * (((mad(_864, _949, mad(_860, _948, (_947 * _856))) + _868) / _961) - _940);
        _988 = ((float)((int)((int)((int)(uint)((int)(_609 > 0.0f))) - (int)((int)(uint)((int)(_609 < 0.0f)))))) * ((float)((int)((int)((int)(uint)((int)(_415 > 0.0f))) - (int)((int)(uint)((int)(_415 < 0.0f))))));
        _989 = ((_940 - _883) * 0.5f) * _988;
        _990 = (_943 - _888) * _988;
        _991 = TEXCOORD.x - ((_883 * 0.5f) + 0.5f);
        _992 = TEXCOORD.y - _888;
        _996 = saturate(dot(float2(_991, _992), float2(_989, _990)) / dot(float2(_989, _990), float2(_989, _990)));  // [sem: expr_sat]
        _1003 = _992 - (_996 * _990);
        _1004 = (_991 - (_996 * _989)) * _28;
        // [sem: expr_sat]
        _1011 = saturate(sqrt((_1004 * _1004) + (_1003 * _1003)) / max(0.001f, ((_996 * (sqrt((_967 * _967) + (_968 * _968)) - _924)) + _924)));
        _1016 = (lerp(_1011, _845, _227));  // [sem: blended]
      } else {
        _1016 = _845;  // [sem: blended]
      }
      _1017 = _412 - _606;
      _1018 = _413 - _607;
      _1019 = _414 - _608;
      _1026 = _800 * 0.5f;
      _1033 = ((1.0f - saturate((sqrt(((_1018 * _1018) + (_1017 * _1017)) + (_1019 * _1019)) - _1026) / _1026)) * _1016);
      _1034 = _815;
    } else {
      _1033 = 1.0f;
      _1034 = 1.0f;
    }
    // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _1037 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
    _1044 = (pow(_1037.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _1045 = (pow(_1037.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _1066 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessFocus_load]
    _1073 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_1066 < (uint)170000), _1066, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._maskBlurPower;
    _1074 = WaveReadLaneFirst(_1073);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
    _1080 = _customRenderPassSizeInvSize.x;
    _1081 = _customRenderPassSizeInvSize.y;
    _1094 = _nearFarProj.x;
    _1105 = _bufferSizeAndInvSize.x;
    _1106 = _bufferSizeAndInvSize.y;
    _1118 = ((uint)((int)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_1105 * TEXCOORD.x) + -0.5f))), ((int)((uint)((_1106 * TEXCOORD.y) + -0.5f))), 0)))).x) & 127) + (int)(-51)) > (uint)16);
    _1126 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessFocus_load]
    _1133 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_1126 < (uint)170000), _1126, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._maskRatio;
    _1134 = WaveReadLaneFirst(_1133);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
    _1137 = (_1134 * (saturate(((1.0f - saturate(exp2(log2(max(0.0f, (_1045 + -0.8359375f)) / (18.851562f - (_1045 * 18.6875f))) * 6.277395f) * 10000.0f)) + exp2(log2(1.0f - saturate(exp2(log2(max(0.0f, (_1044 + -0.8359375f)) / (18.851562f - (_1044 * 18.6875f))) * 6.277395f) * 10000.0f)) * _1074)) + ((float)((bool)(and((!((1.0f - saturate(ceil(((_1094 / max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x))) + 0.05f) - (_1094 / max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_1080 * TEXCOORD.x)), ((int)(_1081 * TEXCOORD.y)), 0)))).x)))))) == 0.0f)), _1118))))) + -1.0f)) + 1.0f;
    _1138 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessFocus_load]
    _1145 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_1138 < (uint)170000), _1138, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._focusCharacterMaterialMask;
    _1146 = WaveReadLaneFirst(_1145);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
    if (!(!(_1146 >= 0.001f))) {
      _1150 = WaveReadLaneFirst(_24);
      // [sem: bindlessParameters_PostProcessFocus_load]
      _1157 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_1150 < (uint)170000), _1150, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._focusCharacterMaterialMask;
      _1158 = WaveReadLaneFirst(_1157);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
      _1163 = ((_1158 * (((float)((bool)(_1118))) - _1137)) + _1137);
    } else {
      _1163 = _1137;
    }
    _1176 = _1163 * _1163;
    _1182 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessFocus_load]
    _1189 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_1182 < (uint)170000), _1182, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._focusSceneDepthFade;
    _1190 = WaveReadLaneFirst(_1189);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
    _1195 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessFocus_load]
    _1202 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_1195 < (uint)170000), _1195, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._focusColorRemap;
    _1203 = WaveReadLaneFirst(_1202);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
    _1205 = min(max(_1203, -1.0f), 1.0f);
    if (!(_1205 == 0.0f)) {
      if (or((!(_191 == 0.0f)), or((!(_189 == 0.0f)), (!(_190 == 0.0f))))) {
        _1217 = dot(float3(_68, _69, _70), float3(0.299f, 0.587f, 0.114f)) * rsqrt(dot(float3(_189, _190, _191), float3(_189, _190, _191)));
        _1231 = ((((_1217 * _189) - _68) * _1205) + _68);
        _1232 = ((((_1217 * _190) - _69) * _1205) + _69);
        _1233 = ((((_1217 * _191) - _70) * _1205) + _70);
      } else {
        _1231 = _68;
        _1232 = _69;
        _1233 = _70;
      }
    } else {
      _1231 = _68;
      _1232 = _69;
      _1233 = _70;
    }
    _1234 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessFocus_load]
    _1241 = BindlessParameters_PostProcessFocus[((int)((uint)((uint)(select(((uint)_1234 < (uint)170000), _1234, 0))) + (uint)(0)))].BindlessParameters_PostProcessFocus._focusBackgroundSaturation;
    _1242 = WaveReadLaneFirst(_1241);  // [sem: bindlessParameters_PostProcessFocus_load_derived]
    _1246 = (((((_1176 * _1176) * (pow(_409, _411))) * (pow(_603, _605))) * (pow(_1033, _1034))) * (pow(_790, _791))) * exp2(log2(1.0f - _84.x) * _1190);
    _1248 = (_1246 * 0.5f) * (1.0f - min(max(_1242, -1.0f), 1.0f));
    _1249 = dot(float3(_1231, _1232, _1233), float3(0.2126f, 0.7152f, 0.0722f));
    _1256 = (_1248 * (_1249 - _1231)) + _1231;
    _1257 = (_1248 * (_1249 - _1232)) + _1232;
    _1258 = (_1248 * (_1249 - _1233)) + _1233;
    _1259 = _1246 * _79;
    _1270 = (lerp(_1256, _189, _1259));  // [sem: blended]
    _1271 = (lerp(_1257, _190, _1259));  // [sem: blended]
    _1272 = (lerp(_1258, _191, _1259));  // [sem: blended]
  } else {
    _1270 = _68;  // [sem: blended]
    _1271 = _69;  // [sem: blended]
    _1272 = _70;  // [sem: blended]
  }
  _1273 = (uint)(SV_Position.y);
  _1275 = _etcParams.y;
  if (_1275 == 1.0f) {
    _1286 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _1273, 0)))).x) & 127)))) + 0.5f);
  } else {
    _1286 = 1.0f;
  }
  _1288 = _localToneMappingParams.w;
  _1289 = (_1288 > 0.0f);
  if (_1289) {
    _1292 = _exposure0.x;
    _1294 = _userImageAdjust.z;
    _1295 = _1294 * _1292;
    _1318 = _slopeParams.x;
    _1319 = _slopeParams.y;
    _1320 = _slopeParams.z;
    _1322 = _offsetParams.x;
    _1323 = _offsetParams.y;
    _1324 = _offsetParams.z;
    _1326 = _powerParams.x;
    _1327 = _powerParams.y;
    _1328 = _powerParams.z;
    _1344 = exp2(log2(max(0.0f, (((_1295 * max(0.0f, (((_1270 * 1.70505f) - (_1271 * 0.62179f)) - (_1272 * 0.08326f)))) * _1318) + _1322))) * _1326);
    _1345 = exp2(log2(max(0.0f, (((max(0.0f, (((_1271 * 1.1408f) - (_1270 * 0.13026f)) - (_1272 * 0.01055f))) * _1295) * _1319) + _1323))) * _1327);
    _1346 = exp2(log2(max(0.0f, (((max(0.0f, (((_1270 * -0.024f) - (_1271 * 0.12897f)) + (_1272 * 1.15297f))) * _1295) * _1320) + _1324))) * _1328);
    _1347 = _powerParams.w;
    _1348 = dot(float3(_1344, _1345, _1346), float3(0.212671f, 0.71516f, 0.072169f));
    _1355 = ((_1344 - _1348) * _1347) + _1348;
    _1356 = ((_1345 - _1348) * _1347) + _1348;
    _1357 = ((_1346 - _1348) * _1347) + _1348;
    _1376 = min(max(log2(mad(_1357, 0.079223745f, mad(_1356, 0.0784336f, (_1355 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1377 = min(max(log2(mad(_1357, 0.07916613f, mad(_1356, 0.87846863f, (_1355 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1378 = min(max(log2(mad(_1357, 0.879143f, mad(_1356, 0.0784336f, (_1355 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1379 = _1376 * 0.060606062f;
    _1380 = _1377 * 0.060606062f;
    _1381 = _1378 * 0.060606062f;
    _1382 = _1379 * _1379;
    _1383 = _1380 * _1380;
    _1384 = _1381 * _1381;
    _1430 = min(0.0f, (-0.0f - (((_1376 * 0.0072181816f) + ((_1382 * 0.4298f) + (((_1382 * _1382) * ((31.96f - (_1376 * 2.4327273f)) + (_1382 * 15.5f))) - ((_1376 * 0.41624245f) * _1382)))) + -0.00232f)));
    _1431 = min(0.0f, (-0.0f - (((_1377 * 0.0072181816f) + ((_1383 * 0.4298f) + (((_1383 * _1383) * ((31.96f - (_1377 * 2.4327273f)) + (_1383 * 15.5f))) - ((_1377 * 0.41624245f) * _1383)))) + -0.00232f)));
    _1432 = min(0.0f, (-0.0f - (((_1378 * 0.0072181816f) + ((_1384 * 0.4298f) + (((_1384 * _1384) * ((31.96f - (_1378 * 2.4327273f)) + (_1384 * 15.5f))) - ((_1378 * 0.41624245f) * _1384)))) + -0.00232f)));
    _1433 = -0.0f - _1430;
    _1434 = -0.0f - _1431;
    _1435 = -0.0f - _1432;
    _1436 = dot(float3(_1433, _1434, _1435), float3(0.2126f, 0.7152f, 0.0722f));
    _1438 = _exposure2.x;
    _1440 = _nightToneParm;
    if (_1440 == 1) {
      _1444 = _time.w;
      _1453 = exp2(exp2(log2(abs((_1444 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _1454 = -0.79999995f / _1453;
      _1455 = -1.2f / _1453;
      _1456 = 0.20000005f / _1453;
      _1462 = saturate((_1438 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _1465 = saturate((_1438 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _1472 = (_1454 + 1.4f) + (_1465 * (-0.39999998f - _1454));
      _1473 = (_1455 + 1.6f) + (_1465 * (-0.6f - _1455));
      _1474 = (_1456 + 0.9f) + (_1465 * (0.5f - _1456));
      _1491 = (lerp(_1473, 1.2f, _1462));  // [sem: blended]
      _1492 = (lerp(_1472, 1.0f, _1462));  // [sem: blended]
      _1493 = (lerp(_1474, 1.4f, _1462));  // [sem: blended]
    } else {
      _1491 = ((saturate((_1438 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _1492 = 1.0f;  // [sem: blended]
      _1493 = 1.4f;  // [sem: blended]
    }
    _1503 = 1.0f - _1491;
    _1528 = ((exp2(log2(((saturate((_1430 * _1430) * _1433) * _1503) + _1491) * _1433) * _1492) - _1436) * _1493) + _1436;
    _1529 = ((exp2(log2(((saturate((_1431 * _1431) * _1434) * _1503) + _1491) * _1434) * _1492) - _1436) * _1493) + _1436;
    _1530 = ((exp2(log2(((saturate((_1432 * _1432) * _1435) * _1503) + _1491) * _1435) * _1492) - _1436) * _1493) + _1436;
    _1549 = saturate(exp2(log2(mad(_1530, -0.09902974f, mad(_1529, -0.09802088f, (_1528 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _1550 = saturate(exp2(log2(mad(_1530, -0.098961174f, mad(_1529, 1.1519032f, (_1528 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _1551 = saturate(exp2(log2(mad(_1530, 1.1510737f, mad(_1529, -0.09804345f, (_1528 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _1552 = _etcParams.z;
    if (_1552 == 0.0f) {
      _1555 = _etcParams.w;
      _1557 = 1.0f - abs(_1555);
      _1561 = saturate(_1555);  // [sem: _1555_sat]
      _1562 = (_1557 * _1549) + _1561;
      _1563 = (_1557 * _1550) + _1561;
      _1564 = (_1557 * _1551) + _1561;
      _1566 = _colorGradingParams.w;
      if (_1566 > 0.0f) {
        _1569 = saturate(_1566);  // [sem: _1566_sat]
        _1586 = (((max(0.0f, (1.0f - _1562)) - _1562) * _1569) + _1562);
        _1587 = (((max(0.0f, (1.0f - _1563)) - _1563) * _1569) + _1563);
        _1588 = (((max(0.0f, (1.0f - _1564)) - _1564) * _1569) + _1564);
      } else {
        _1586 = _1562;
        _1587 = _1563;
        _1588 = _1564;
      }
      _1589 = _userImageAdjust.x;
      _1590 = _userImageAdjust.y;
      _1594 = _1590 + 1.0f;
      _1598 = _1589 + 0.5f;
      _1599 = ((_1586 + -0.5f) * _1594) + _1598;
      _1600 = ((_1587 + -0.5f) * _1594) + _1598;
      _1601 = ((_1588 + -0.5f) * _1594) + _1598;
      _1603 = _colorBlind0.x;
      _1604 = _colorBlind0.y;
      _1605 = _colorBlind0.z;
      _1607 = _colorBlind1.x;
      _1608 = _colorBlind1.y;
      _1609 = _colorBlind1.z;
      _1611 = _colorBlind2.x;
      _1612 = _colorBlind2.y;
      _1613 = _colorBlind2.z;
      _1626 = _userImageAdjust.w;
      _1631 = 2.2f / ((min(max(_1626, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1642 = exp2(log2(saturate(mad(_1605, _1601, mad(_1604, _1600, (_1603 * _1599))))) * _1631);
      _1643 = exp2(log2(saturate(mad(_1609, _1601, mad(_1608, _1600, (_1607 * _1599))))) * _1631);
      _1644 = exp2(log2(saturate(mad(_1613, _1601, mad(_1612, _1600, (_1611 * _1599))))) * _1631);
    } else {
      _1642 = _1549;
      _1643 = _1550;
      _1644 = _1551;
    }
  } else {
    _1642 = _1270;
    _1643 = _1271;
    _1644 = _1272;
  }
  if (_1275 > 1.0f) {
    _1653 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _1654 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _1658 = saturate(1.0f - (dot(float2(_1653, _1654), float2(_1653, _1654)) * saturate(_1275 + -1.0f)));  // [sem: expr_sat]
    _1663 = (_1658 * _1642);
    _1664 = (_1658 * _1643);
    _1665 = (_1658 * _1644);
  } else {
    _1663 = _1642;
    _1664 = _1643;
    _1665 = _1644;
  }
  _1666 = _etcParams.z;
  if (and(_1289, (_1666 > 0.0f))) {
    _1695 = select((_1663 <= 0.0031308f), (_1663 * 12.92f), (((pow(_1663, 0.41666666f)) * 1.055f) + -0.055f));
    _1696 = select((_1664 <= 0.0031308f), (_1664 * 12.92f), (((pow(_1664, 0.41666666f)) * 1.055f) + -0.055f));
    _1697 = select((_1665 <= 0.0031308f), (_1665 * 12.92f), (((pow(_1665, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1695 = _1663;
    _1696 = _1664;
    _1697 = _1665;
  }
  if (!(!(_1275 >= 1.0f))) {
    _1701 = _viewDir.w;
    _1702 = (float)((uint)((uint)(_1273)));
    if (!(_1702 < _1701)) {
      _1706 = _screenSizeAndInvSize.y;
      if (!(_1702 >= (_1706 - _1701))) {
        _1711 = _1695;
        _1712 = _1696;
        _1713 = _1697;
      } else {
        _1711 = 0.0f;
        _1712 = 0.0f;
        _1713 = 0.0f;
      }
    } else {
      _1711 = 0.0f;
      _1712 = 0.0f;
      _1713 = 0.0f;
    }
  } else {
    _1711 = _1695;
    _1712 = _1696;
    _1713 = _1697;
  }
  _1723 = exp2(log2(_1711 * 0.0001f) * 0.15930176f);
  _1724 = exp2(log2(_1712 * 0.0001f) * 0.15930176f);
  _1725 = exp2(log2(_1713 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_1723 * 18.6875f) + 1.0f)) * ((_1723 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_1724 * 18.6875f) + 1.0f)) * ((_1724 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_1725 * 18.6875f) + 1.0f)) * ((_1725 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _1286;
  return SV_Target;
}
