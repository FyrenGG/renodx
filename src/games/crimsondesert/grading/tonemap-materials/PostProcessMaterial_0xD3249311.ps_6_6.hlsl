struct PostProcessBerserk_CDStruct {
  float _scanRadius;
  float _fishEyeIntensity;
  float _bloodLineIntensity;
  float _auraIntensity;
  float _centerMaskWidth;
  float _fireIntensity;
  float _sphereMaskRatio;
  float _fogIntensity;
  float _scanRadiusEnd;
  float _ringMaskRadius;
  float _ringMaskIntensity;
  float _radialBlurIntensity;
  uint _noiseTex;
  uint _noiseTex2;
  uint _distortionTex;
  uint _marbleCrackTex;
  float _sphereMaskEndRatio;
  float _sphereMaskEndNoiseIntensity;
  float _sceneColorDistortionIntensity;
  float _characterMaskIntensity;
  uint _enemyGradientTex;
  uint _enemyMaskColor;
  float _flashRatio;
  uint _paperTex;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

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

struct BindlessParameters_PostProcessBerserk_CD {
  PostProcessBerserk_CDStruct BindlessParameters_PostProcessBerserk_CD;
};

typedef BindlessParameters_PostProcessBerserk_CD BindlessParameters_PostProcessBerserk_CD_t;
ConstantBuffer<BindlessParameters_PostProcessBerserk_CD_t> BindlessParameters_PostProcessBerserk_CD[] : register(b0, space100);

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
  int _29;
  float _31;
  float _33;
  float _34;
  float _36;
  float _38;
  float _39;
  int _40;
  float _47;
  float _48;
  float _69;
  float _106;
  float _107;
  float _110;
  float _111;
  float _457;
  float _458;
  float _459;
  float _519;
  float _627;
  float _628;
  float _629;
  float _650;
  float _651;
  float _652;
  float _1159;
  float _1160;
  float _1161;
  float _1162;
  float _1163;
  float _1181;
  float _1182;
  float _1183;
  float _1184;
  float _1185;
  float _1186;
  float _1187;
  float _1188;
  float _1189;
  float _1254;
  float _1459;
  float _1460;
  float _1461;
  float _1554;
  float _1555;
  float _1556;
  float _1610;
  float _1611;
  float _1612;
  float _1631;
  float _1632;
  float _1633;
  float _1663;
  float _1664;
  float _1665;
  float _1679;
  float _1680;
  float _1681;
  float _54;
  float _55;
  float _56;
  float _57;
  float _58;
  float _59;
  float _60;
  bool _61;
  float _71;
  float _73;
  float _81;
  float _89;
  float _90;
  float _92;
  float _100;
  float _113;
  float _115;
  float _120;
  float _122;
  float _123;
  float _124;
  float _125;
  float _127;
  float _128;
  float _129;
  float _130;
  float _132;
  float _133;
  float _134;
  float _135;
  float _137;
  float _138;
  float _139;
  float _140;
  float _156;
  float _157;
  float _158;
  float _159;
  float _161;
  float _162;
  float _163;
  float _164;
  float _166;
  float _167;
  float _168;
  float _169;
  float _171;
  float _172;
  float _173;
  float _174;
  float _176;
  float _177;
  float _178;
  float _179;
  float _195;
  float _200;
  float _201;
  float _212;
  float _213;
  float _214;
  float _216;
  float _217;
  float _218;
  float _219;
  float4 _221;
  float _229;
  float _230;
  float _248;
  int _254;
  float _261;
  float _262;
  float _263;
  float _274;
  float _277;
  float _278;
  float _279;
  float _280;
  float _284;
  float _285;
  float _292;
  float _295;
  float _298;
  float _305;
  float _306;
  int _309;
  int _316;
  int _317;
  float4 _324;
  int _329;
  int _336;
  int _337;
  float4 _344;
  float _347;
  float _348;
  float _350;
  float _352;
  float _353;
  float _354;
  float _359;
  int _365;
  float _372;
  float _373;
  float4 _376;
  float _386;
  float _387;
  float _388;
  float4 _419;
  float _429;
  float _430;
  float _431;
  float _460;
  float _461;
  float _462;
  float _466;
  float _467;
  float _479;
  int _485;
  float _492;
  float _493;
  float _497;
  float _508;
  float _525;
  float _536;
  int _538;
  int _545;
  int _546;
  float4 _553;
  float _556;
  float _557;
  int _561;
  int _568;
  int _569;
  int _581;
  int _588;
  int _589;
  int _601;
  float _608;
  float _609;
  float _612;
  float _618;
  float _622;
  int _630;
  float _637;
  float _638;
  float _642;
  float _646;
  float _654;
  float _655;
  uint _660;
  uint _661;
  uint4 _663;
  float4 _666;
  float _684;
  float _685;
  float _686;
  float _688;
  float _689;
  float _690;
  float _691;
  float _694;
  float _695;
  float _698;
  float _699;
  float _703;
  float _705;
  float _706;
  float _707;
  float _708;
  float _710;
  float _713;
  float _714;
  float _715;
  float _716;
  float _725;
  float _729;
  float _733;
  float _735;
  int _738;
  int _745;
  int _746;
  float _752;
  float _753;
  float _754;
  float _761;
  float4 _764;
  float _770;
  float _771;
  float _774;
  int _779;
  int _786;
  int _787;
  float _795;
  float _796;
  float _797;
  float _804;
  float4 _807;
  float _815;
  float _819;
  float _820;
  float _826;
  float _827;
  float _828;
  float _829;
  float _830;
  float _831;
  float _840;
  float _843;
  int _846;
  float _853;
  float _854;
  float _856;
  float _857;
  float _858;
  float _859;
  float _860;
  float _861;
  int _870;
  float _877;
  float _878;
  int _883;
  float _890;
  float _891;
  float _893;
  float _894;
  float _895;
  float _896;
  float _897;
  float _898;
  int _906;
  float _913;
  float _914;
  int _917;
  float _924;
  float _925;
  float _929;
  float _938;
  int _941;
  int _948;
  int _949;
  float _958;
  uint2 _961;
  int _980;
  float _982;
  float _986;
  float _987;
  uint _992;
  uint _993;
  uint4 _995;
  float4 _998;
  float _1016;
  float _1017;
  float _1018;
  float _1020;
  float _1021;
  float _1022;
  float _1023;
  float _1026;
  float _1027;
  float _1030;
  float _1031;
  float _1035;
  float _1037;
  float _1038;
  float _1039;
  float _1040;
  float _1042;
  float _1045;
  float _1046;
  float _1047;
  float _1048;
  float _1057;
  float _1061;
  float _1065;
  float _1067;
  float _1068;
  float _1069;
  float _1070;
  float _1072;
  float _1073;
  float _1074;
  float _1075;
  float _1076;
  float _1077;
  float _1082;
  float _1085;
  float _1086;
  float _1087;
  int _1093;
  int _1100;
  int _1101;
  float _1104;
  float _1107;
  float _1109;
  float _1156;
  float _1165;
  float _1166;
  float _1167;
  float _1175;
  int _1190;
  float _1197;
  float _1198;
  float _1218;
  float _1238;
  float _1239;
  float _1240;
  uint _1241;
  float _1243;
  float _1256;
  bool _1257;
  float _1260;
  float _1262;
  float _1263;
  float _1286;
  float _1287;
  float _1288;
  float _1290;
  float _1291;
  float _1292;
  float _1294;
  float _1295;
  float _1296;
  float _1312;
  float _1313;
  float _1314;
  float _1315;
  float _1316;
  float _1323;
  float _1324;
  float _1325;
  float _1344;
  float _1345;
  float _1346;
  float _1347;
  float _1348;
  float _1349;
  float _1350;
  float _1351;
  float _1352;
  float _1398;
  float _1399;
  float _1400;
  float _1401;
  float _1402;
  float _1403;
  float _1404;
  float _1406;
  int _1408;
  float _1412;
  float _1421;
  float _1422;
  float _1423;
  float _1424;
  float _1430;
  float _1433;
  float _1440;
  float _1441;
  float _1442;
  float _1471;
  float _1496;
  float _1497;
  float _1498;
  float _1517;
  float _1518;
  float _1519;
  float _1520;
  float _1523;
  float _1525;
  float _1529;
  float _1530;
  float _1531;
  float _1532;
  float _1534;
  float _1537;
  float _1557;
  float _1558;
  float _1562;
  float _1566;
  float _1567;
  float _1568;
  float _1569;
  float _1571;
  float _1572;
  float _1573;
  float _1575;
  float _1576;
  float _1577;
  float _1579;
  float _1580;
  float _1581;
  float _1594;
  float _1599;
  float _1621;
  float _1622;
  float _1626;
  float _1634;
  float _1669;
  float _1670;
  float _1674;
  float _1691;
  float _1692;
  float _1693;
  _29 = _materialIndex;
  _31 = _time.x;
  _33 = _srcTargetSizeAndInv.x;
  _34 = _srcTargetSizeAndInv.y;
  _36 = _exposure0.x;
  _38 = 1.0f / max(0.0001f, _36);
  _39 = _33 / _34;
  _40 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _47 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_40 < (uint)170000), _40, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._fishEyeIntensity;
  _48 = WaveReadLaneFirst(_47);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  if (!(!(abs(_48) >= 0.001f))) {
    _54 = (_33 * TEXCOORD.x) / _33;
    _55 = (_34 * TEXCOORD.y) / _33;
    _56 = 0.5f / _39;
    _57 = _54 + -0.5f;
    _58 = _55 - _56;
    _59 = dot(float2(_57, _58), float2(_57, _58));
    _60 = sqrt(_59);
    _61 = (_48 > 0.0f);
    if (_61) {
      _69 = sqrt(dot(float2(0.5f, _56), float2(0.5f, _56)));
    } else {
      if (!(_39 < 1.0f)) {
        _69 = _56;
      } else {
        _69 = 0.5f;
      }
    }
    if (_61) {
      _71 = rsqrt(_59);  // [sem: rsqrt_val]
      _73 = tan(_60 * _48);
      _81 = tan(_69 * _48);
      _106 = (((((_69 * _57) * _71) * _73) / _81) + 0.5f);
      _107 = (((((_69 * _58) * _71) * _73) / _81) + _56);
    } else {
      if (_48 < 0.0f) {
        _89 = rsqrt(_59);  // [sem: rsqrt_val]
        _90 = _48 * -10.0f;
        _92 = atan(_60 * _90);
        _100 = atan(_69 * _90);
        _106 = (((((_69 * _57) * _89) * _92) / _100) + 0.5f);
        _107 = (((((_69 * _58) * _89) * _92) / _100) + _56);
      } else {
        _106 = _54;
        _107 = _55;
      }
    }
    _110 = _106;
    _111 = (_107 * _39);
  } else {
    _110 = TEXCOORD.x;
    _111 = TEXCOORD.y;
  }
  _113 = (_110 * 2.0f) + -1.0f;
  _115 = 1.0f - (_111 * 2.0f);
  _120 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111))).x));
  _122 = _invViewProj[0].x;
  _123 = _invViewProj[1].x;
  _124 = _invViewProj[2].x;
  _125 = _invViewProj[3].x;
  _127 = _invViewProj[0].y;
  _128 = _invViewProj[1].y;
  _129 = _invViewProj[2].y;
  _130 = _invViewProj[3].y;
  _132 = _invViewProj[0].z;
  _133 = _invViewProj[1].z;
  _134 = _invViewProj[2].z;
  _135 = _invViewProj[3].z;
  _137 = _invViewProj[0].w;
  _138 = _invViewProj[1].w;
  _139 = _invViewProj[2].w;
  _140 = _invViewProj[3].w;
  _156 = mad(_135, _120, mad(_130, _115, (_125 * _113))) + _140;
  _157 = (mad(_132, _120, mad(_127, _115, (_122 * _113))) + _137) / _156;
  _158 = (mad(_133, _120, mad(_128, _115, (_123 * _113))) + _138) / _156;
  _159 = (mad(_134, _120, mad(_129, _115, (_124 * _113))) + _139) / _156;
  _161 = _invViewProjRelative[0].x;
  _162 = _invViewProjRelative[1].x;
  _163 = _invViewProjRelative[2].x;
  _164 = _invViewProjRelative[3].x;
  _166 = _invViewProjRelative[0].y;
  _167 = _invViewProjRelative[1].y;
  _168 = _invViewProjRelative[2].y;
  _169 = _invViewProjRelative[3].y;
  _171 = _invViewProjRelative[0].z;
  _172 = _invViewProjRelative[1].z;
  _173 = _invViewProjRelative[2].z;
  _174 = _invViewProjRelative[3].z;
  _176 = _invViewProjRelative[0].w;
  _177 = _invViewProjRelative[1].w;
  _178 = _invViewProjRelative[2].w;
  _179 = _invViewProjRelative[3].w;
  _195 = mad(_174, _120, mad(_169, _115, (_164 * _113))) + _179;
  _200 = _bufferSizeAndInvSize.x;
  _201 = _bufferSizeAndInvSize.y;
  _212 = -0.0f - ((mad(_171, _120, mad(_166, _115, (_161 * _113))) + _176) / _195);
  _213 = -0.0f - ((mad(_172, _120, mad(_167, _115, (_162 * _113))) + _177) / _195);
  _214 = -0.0f - ((mad(_173, _120, mad(_168, _115, (_163 * _113))) + _178) / _195);
  _216 = rsqrt(dot(float3(_212, _213, _214), float3(_212, _213, _214)));  // [sem: invLength]
  _217 = _216 * _212;
  _218 = _216 * _213;
  _219 = _216 * _214;
  _221 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
  _229 = (pow(_221.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  _230 = (pow(_221.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  _248 = exp2(log2(max(0.0f, (_230 + -0.8359375f)) / (18.851562f - (_230 * 18.6875f))) * 6.277395f) * 10000.0f;
  _254 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _261 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_254 < (uint)170000), _254, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._centerMaskWidth;
  _262 = WaveReadLaneFirst(_261);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _263 = ((((1.0f - TEXCOORD.x) * TEXCOORD.x) * TEXCOORD.y) * (1.0f - TEXCOORD.y)) * _262;
  _274 = _263 * 25.0f;
  _277 = TEXCOORD.x + -0.5f;
  _278 = TEXCOORD.y + -0.5f;
  _279 = abs(_277);
  _280 = abs(_278);
  _284 = min(_279, _280) / max(max(_279, _280), 1e-08f);
  _285 = _284 * _284;
  _292 = ((_285 * _284) * (((0.15931422f - (_285 * 0.046496473f)) * _285) + -0.32762277f)) + _284;
  _295 = select((_280 > _279), (1.5707964f - _292), _292);
  _298 = select((_277 < 0.0f), (3.1415927f - _295), _295);
  _305 = sqrt((_278 * _278) + (_277 * _277));
  _306 = select((_278 < 0.0f), (-0.0f - _298), _298) * 0.9549296f;
  _309 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _316 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_309 < (uint)170000), _309, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._noiseTex;
  _317 = WaveReadLaneFirst(_316);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _324 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_317 < (uint)65000), _317, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_219, (_218 + (_31 * 0.05f))));
  _329 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _336 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_329 < (uint)170000), _329, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._noiseTex;
  _337 = WaveReadLaneFirst(_336);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _344 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_337 < (uint)65000), _337, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_218 + (_31 * 0.15f)), _217));
  _347 = _344.x + _324.x;
  _348 = _344.y + _324.y;
  _350 = abs(dot(float3(_217, _218, _219), float3(0.0f, 1.0f, 0.0f)));
  _352 = abs(dot(float3(_217, _218, _219), float3(0.0f, 0.0f, 1.0f)));
  _353 = _347 * _350;
  _354 = _348 * _350;
  _359 = (_353 * _352) + (_347 - _353);
  _365 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _372 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_365 < (uint)170000), _365, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._sceneColorDistortionIntensity;
  _373 = WaveReadLaneFirst(_372);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _376 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _386 = (pow(_376.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _387 = (pow(_376.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _388 = (pow(_376.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  if (_373 > 0.0001f) {
    // [sem: _3__36__0__0__g_sceneColor_sample]
    _419 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(((_373 * ((_359 * 2.0f) + -0.99607843f)) + _110), ((_373 * ((((_354 * _352) + (_348 - _354)) * 2.0f) + -0.99607843f)) + _111)));
    _429 = (pow(_419.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _430 = (pow(_419.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _431 = (pow(_419.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _457 = exp2(log2(max(0.0f, (_429 + -0.8359375f)) / (18.851562f - (_429 * 18.6875f))) * 6.277395f);
    _458 = exp2(log2(max(0.0f, (_430 + -0.8359375f)) / (18.851562f - (_430 * 18.6875f))) * 6.277395f);
    _459 = exp2(log2(max(0.0f, (_431 + -0.8359375f)) / (18.851562f - (_431 * 18.6875f))) * 6.277395f);
  } else {
    _457 = exp2(log2(max(0.0f, (_386 + -0.8359375f)) / (18.851562f - (_386 * 18.6875f))) * 6.277395f);
    _458 = exp2(log2(max(0.0f, (_387 + -0.8359375f)) / (18.851562f - (_387 * 18.6875f))) * 6.277395f);
    _459 = exp2(log2(max(0.0f, (_388 + -0.8359375f)) / (18.851562f - (_388 * 18.6875f))) * 6.277395f);
  }
  _460 = _459 * 10000.0f;
  _461 = _458 * 10000.0f;
  _462 = _457 * 10000.0f;
  _466 = _bufferSizeAndInvSize.x;
  _467 = _bufferSizeAndInvSize.y;
  _479 = frac(frac(dot(float2(((float)((int)((int)((_466 + -1.0f) * saturate(_110))))), ((float)((int)((int)((_467 + -1.0f) * saturate(_111)))))), float2(0.06711056f, 0.00583715f))) * 52.982918f);
  _485 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _492 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_485 < (uint)170000), _485, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._fireIntensity;
  _493 = WaveReadLaneFirst(_492);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  if (_493 > 0.0001f) {
    _497 = _493 * ((((_359 + -0.4f) * 6.666667f) + -1.0f) * 0.2f);
    _508 = exp2(log2(((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_497 * (_479 + -0.5f)) + _110), ((_497 * (0.5f - _479)) + _111))))).x) * 0.012683313f);
    _519 = (exp2(log2(max(0.0f, (_508 + -0.8359375f)) / (18.851562f - (_508 * 18.6875f))) * 6.277395f) * 10000.0f);
  } else {
    _519 = (exp2(log2(max(0.0f, (_229 + -0.8359375f)) / (18.851562f - (_229 * 18.6875f))) * 6.277395f) * 10000.0f);
  }
  _525 = ((dot(float3(_462, _461, _460), float3(0.2126f, 0.7152f, 0.0722f)) - _248) * saturate(_274 * _274)) + _248;
  _536 = _31 * 0.125f;
  _538 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _545 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_538 < (uint)170000), _538, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._distortionTex;
  _546 = WaveReadLaneFirst(_545);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _553 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_546 < (uint)65000), _546, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_306, (_305 + _536)));
  _556 = _553.x * 0.2f;
  _557 = _553.y * 0.2f;
  _561 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _568 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_561 < (uint)170000), _561, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._marbleCrackTex;
  _569 = WaveReadLaneFirst(_568);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _581 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _588 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_581 < (uint)170000), _581, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._marbleCrackTex;
  _589 = WaveReadLaneFirst(_588);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _601 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _608 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_601 < (uint)170000), _601, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._auraIntensity;
  _609 = WaveReadLaneFirst(_608);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _612 = saturate((_221.w + -0.1f) * 1.1111112f);  // [sem: expr_sat]
  _618 = ((_612 * _612) * (1.0f - saturate(exp2(log2(_263 * 15.0f) * 0.07f)))) * (3.0f - (_612 * 2.0f));
  if (_609 > 0.0001f) {
    _622 = _618 * (_609 * _38);
    _627 = (_622 * 0.3185468f);
    _628 = (_622 * 0.033104755f);
    _629 = (_622 * 0.0100228265f);
  } else {
    _627 = 0.0f;
    _628 = 0.0f;
    _629 = 0.0f;
  }
  _630 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _637 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_630 < (uint)170000), _630, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._bloodLineIntensity;
  _638 = WaveReadLaneFirst(_637);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _642 = saturate(saturate(((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_589 < (uint)65000), _589, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_557 + _306), ((_305 - _536) + _557))))).y) * 1.2f) + (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_569 < (uint)65000), _569, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_556 + _306), ((_305 - (_31 * 0.25f)) + _556))))).x)) - (_263 * 14.0f)) * _618;
  if (_638 > 0.0001f) {
    _646 = _642 * (_638 * _38);
    _650 = (_646 * 2.5371556f);
    _651 = (_646 * 0.44798842f);
    _652 = 0.0f;
  } else {
    _650 = _642;
    _651 = _642;
    _652 = _642;
  }
  _654 = _bufferSizeAndInvSize.x;
  _655 = _bufferSizeAndInvSize.y;
  _660 = (uint)((_654 * _110) + -0.5f);
  _661 = (uint)((_655 * _111) + -0.5f);
  _663 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_660, _661, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
  _666 = __3__36__0__0__g_gbufferNormal.Load(int3(_660, _661, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _684 = (saturate(_666.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _685 = (saturate(_666.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _686 = (saturate(_666.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _688 = rsqrt(dot(float3(_684, _685, _686), float3(_684, _685, _686)));  // [sem: invLength]
  _689 = _688 * _684;
  _690 = _688 * _685;
  _691 = _686 * _688;
  _694 = (((float)((uint)((uint)(((uint)((uint)(_663.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _695 = (((float)((uint)((uint)(_663.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _698 = (_694 + _695) * 0.5f;
  _699 = (_694 - _695) * 0.5f;
  _703 = (1.0f - abs(_698)) - abs(_699);
  _705 = rsqrt(dot(float3(_698, _699, _703), float3(_698, _699, _703)));  // [sem: invLength]
  _706 = _705 * _698;
  _707 = _705 * _699;
  _708 = _705 * _703;
  _710 = select((_691 >= 0.0f), 1.0f, -1.0f);
  _713 = -0.0f - (1.0f / (_710 + _691));
  _714 = _690 * _713;
  _715 = _714 * _689;
  _716 = _710 * _689;
  _725 = mad(_708, _689, mad(_707, _715, ((((_716 * _689) * _713) + 1.0f) * _706)));
  _729 = mad(_708, _690, mad(_707, (_710 + (_714 * _690)), ((_706 * _710) * _715)));
  _733 = mad(_708, _691, mad(_707, (-0.0f - _690), (-0.0f - (_716 * _706))));
  _735 = rsqrt(dot(float3(_725, _729, _733), float3(_725, _729, _733)));  // [sem: invLength]
  _738 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _745 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_738 < (uint)170000), _738, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._noiseTex;
  _746 = WaveReadLaneFirst(_745);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _752 = _31 * -0.01f;
  _753 = (_157 * 0.02f) + _752;
  _754 = (_159 * 0.02f) + _752;
  _761 = (_158 * 0.02f) + _752;
  _764 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_746 < (uint)65000), _746, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_754, _761));
  _770 = abs(_735 * _729);
  _771 = abs(_735 * _733);
  _774 = (_770 * ((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_746 < (uint)65000), _746, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_753, _754)))).x) - _764.x)) + _764.x;
  _779 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _786 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_779 < (uint)170000), _779, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._noiseTex2;
  _787 = WaveReadLaneFirst(_786);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _795 = (saturate((((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_746 < (uint)65000), _746, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_761, _753)))).x) - _774) * _771) + _774) * 0.3f) + (_31 * 0.1f);
  _796 = _795 + (_157 * 0.1f);
  _797 = _795 + (_159 * 0.1f);
  _804 = _795 + (_158 * 0.1f);
  _807 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_787 < (uint)65000), _787, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_797, _804));
  _815 = (((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_787 < (uint)65000), _787, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_796, _797)))).w) - _807.w) * _770) + _807.w;
  // [sem: expr_sat]
  _819 = saturate((((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_787 < (uint)65000), _787, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_804, _796)))).w) - _815) * _771) + _815);
  _820 = _819 * 3.0f;
  _826 = _mainPosition.x;
  _827 = _mainPosition.y;
  _828 = _mainPosition.z;
  _829 = _157 - _826;
  _830 = _158 - _827;
  _831 = _159 - _828;
  _840 = 1.0f - saturate(sqrt(((_829 * _829) + (_830 * _830)) + (_831 * _831)) * 0.002f);
  _843 = (_840 * _840) * (exp2(log2(saturate(_820)) * 5.4f) * _38);
  _846 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _853 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_846 < (uint)170000), _846, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._scanRadius;
  _854 = WaveReadLaneFirst(_853);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _856 = _mainPosition.x;
  _857 = _mainPosition.y;
  _858 = _mainPosition.z;
  _859 = _856 - _157;
  _860 = _857 - _158;
  _861 = _858 - _159;
  _870 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _877 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_870 < (uint)170000), _870, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._sphereMaskRatio;
  _878 = WaveReadLaneFirst(_877);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _883 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _890 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_883 < (uint)170000), _883, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._scanRadiusEnd;
  _891 = WaveReadLaneFirst(_890);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _893 = _mainPosition.x;
  _894 = _mainPosition.y;
  _895 = _mainPosition.z;
  _896 = _893 - _157;
  _897 = _894 - _158;
  _898 = _895 - _159;
  _906 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _913 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_906 < (uint)170000), _906, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._sphereMaskEndNoiseIntensity;
  _914 = WaveReadLaneFirst(_913);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _917 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _924 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_917 < (uint)170000), _917, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._sphereMaskEndRatio;
  _925 = WaveReadLaneFirst(_924);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  // [sem: expr_sat]
  _929 = saturate((_925 * (((saturate(((1.0f - ((1.0f / max(1e-05f, _854)) * sqrt(dot(float3(_859, _860, _861), float3(_859, _860, _861))))) * 2.5000002f) - _820) + -1.0f) * _878) + 1.0f)) * saturate((_914 * _819) - ((1.0f - ((1.0f / max(1e-05f, _891)) * sqrt(dot(float3(_896, _897, _898), float3(_896, _897, _898))))) * 1.4285715f)));
  if ((uint)((int)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_200 * _110) + -0.5f))), ((int)((uint)((_201 * _111) + -0.5f))), 0)))).x) & 127) + (int)(-51)) < (uint)17) {
    _938 = _221.w * 0.5f;  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _941 = WaveReadLaneFirst(_29);
    // [sem: bindlessParameters_PostProcessBerserk_CD_load]
    _948 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_941 < (uint)170000), _941, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._noiseTex;
    _949 = WaveReadLaneFirst(_948);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
    _958 = (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_949 < (uint)65000), _949, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_938 + ((TEXCOORD.x * 2.0f) * _39)), (_938 + (((_31 * 0.2f) + TEXCOORD.y) * 2.0f)))))).x) + -0.2f;
    __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_961.x, _961.y);
    _980 = _renderPassEnemy;
    _982 = _958 * 0.018749999f;
    _986 = _bufferSizeAndInvSize.x;
    _987 = _bufferSizeAndInvSize.y;
    _992 = (uint)((_986 * (_982 + _110)) + -0.5f);
    _993 = (uint)((_987 * (_982 + _111)) + -0.5f);
    _995 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_992, _993, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
    _998 = __3__36__0__0__g_gbufferNormal.Load(int3(_992, _993, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
    _1016 = (saturate(_998.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
    _1017 = (saturate(_998.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
    _1018 = (saturate(_998.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
    _1020 = rsqrt(dot(float3(_1016, _1017, _1018), float3(_1016, _1017, _1018)));  // [sem: invLength]
    _1021 = _1020 * _1016;
    _1022 = _1020 * _1017;
    _1023 = _1018 * _1020;
    _1026 = (((float)((uint)((uint)(((uint)((uint)(_995.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
    _1027 = (((float)((uint)((uint)(_995.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
    _1030 = (_1026 + _1027) * 0.5f;
    _1031 = (_1026 - _1027) * 0.5f;
    _1035 = (1.0f - abs(_1030)) - abs(_1031);
    _1037 = rsqrt(dot(float3(_1030, _1031, _1035), float3(_1030, _1031, _1035)));  // [sem: invLength]
    _1038 = _1037 * _1030;
    _1039 = _1037 * _1031;
    _1040 = _1037 * _1035;
    _1042 = select((_1023 >= 0.0f), 1.0f, -1.0f);
    _1045 = -0.0f - (1.0f / (_1042 + _1023));
    _1046 = _1022 * _1045;
    _1047 = _1046 * _1021;
    _1048 = _1042 * _1021;
    _1057 = mad(_1040, _1021, mad(_1039, _1047, ((((_1048 * _1021) * _1045) + 1.0f) * _1038)));
    _1061 = mad(_1040, _1022, mad(_1039, (_1042 + (_1046 * _1022)), ((_1038 * _1042) * _1047)));
    _1065 = mad(_1040, _1023, mad(_1039, (-0.0f - _1022), (-0.0f - (_1048 * _1038))));
    _1067 = rsqrt(dot(float3(_1057, _1061, _1065), float3(_1057, _1061, _1065)));  // [sem: invLength]
    _1068 = _1067 * _1057;
    _1069 = _1067 * _1061;
    _1070 = _1067 * _1065;
    _1072 = _mainPosition.x;
    _1073 = _mainPosition.y;
    _1074 = _mainPosition.z;
    _1075 = _1072 - _157;
    _1076 = _1073 - _158;
    _1077 = _1074 - _159;
    _1082 = saturate(5.0000005f - (sqrt(dot(float3(_1075, _1076, _1077), float3(_1075, _1076, _1077))) * 0.12500001f));  // [sem: expr_sat]
    if (((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_961.x))))))) + 0.5f) * _110)), ((int)((((float)((int)((int)((float)((int)((int)(_961.y))))))) + 0.5f) * _111)), 0)))).x) & 255) == _980) {
      _1085 = _viewDir.x;
      _1086 = _viewDir.y;
      _1087 = _viewDir.z;
      _1093 = WaveReadLaneFirst(_29);
      // [sem: bindlessParameters_PostProcessBerserk_CD_load]
      _1100 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_1093 < (uint)170000), _1093, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._enemyMaskColor;
      _1101 = WaveReadLaneFirst(_1100);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
      _1104 = (float)((uint)((uint)(((uint)((uint)(_1101)) >> 16) & 255)));
      _1107 = (float)((uint)((uint)(((uint)((uint)(_1101)) >> 8) & 255)));
      _1109 = (float)((uint)((uint)(_1101 & 255)));
      _1156 = exp2(log2(saturate(_359 * 0.5f)) * 2.4f) * (((((_958 * 3.25f) + 1.3f) * _38) * _1082) * exp2(log2(abs(dot(float3(_1068, _1069, _1070), float3(_1085, _1086, _1087)))) * 5.0f));
      _1159 = (((select(((_1104 * 0.003921569f) < 0.04045f), (_1104 * 0.000303527f), exp2(log2((_1104 * 0.003717127f) + 0.052132703f) * 2.4f)) + -1.0f) * _1082) + 1.0f);
      _1160 = (((select(((_1107 * 0.003921569f) < 0.04045f), (_1107 * 0.000303527f), exp2(log2((_1107 * 0.003717127f) + 0.052132703f) * 2.4f)) + -1.0f) * _1082) + 1.0f);
      _1161 = (((select(((_1109 * 0.003921569f) < 0.04045f), (_1109 * 0.000303527f), exp2(log2((_1109 * 0.003717127f) + 0.052132703f) * 2.4f)) + -1.0f) * _1082) + 1.0f);
      _1162 = _1156;
      _1163 = (_1156 * 0.15f);
    } else {
      _1159 = 1.0f;
      _1160 = 1.0f;
      _1161 = 1.0f;
      _1162 = 0.0f;
      _1163 = 0.0f;
    }
    _1165 = _viewDir.x;
    _1166 = _viewDir.y;
    _1167 = _viewDir.z;
    _1175 = ((_958 * 1.25f) * exp2(log2(1.0f - abs(dot(float3(_1068, _1069, _1070), float3(_1165, _1166, _1167)))) * 5.0f)) * _38;
    _1181 = 0.0f;
    _1182 = 0.0f;
    _1183 = 0.0f;
    _1184 = 0.0f;
    _1185 = _1159;
    _1186 = _1160;
    _1187 = _1161;
    _1188 = (_1162 + (_1175 * 0.3185468f));
    _1189 = (_1163 + (_1175 * 0.033104755f));
  } else {
    _1181 = (_519 * 0.26327342f);
    _1182 = (_519 * 0.050876092f);
    _1183 = (_843 * 0.07323897f);
    _1184 = (_843 * 0.0039359396f);
    _1185 = 1.0f;
    _1186 = 1.0f;
    _1187 = 1.0f;
    _1188 = 0.0f;
    _1189 = 0.0f;
  }
  _1190 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _1197 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_1190 < (uint)170000), _1190, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._fogIntensity;
  _1198 = WaveReadLaneFirst(_1197);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _1218 = saturate(saturate(exp2(log2(_263 * 20.0f) * 0.5f)));  // [sem: expr_sat]
  _1238 = ((((((_627 - _462) + _650) + _1183) + _1188) + ((((_1198 * (((lerp(_462, _525, 0.5f)) * 0.8f) - _1181)) + _1181) * saturate(_1185 + 0.2f)) * _1218)) * _929) + _462;
  _1239 = ((((((_628 - _461) + _651) + _1184) + _1189) + ((((_1198 * (((lerp(_461, _525, 0.5f)) * 0.8f) - _1182)) + _1182) * saturate(_1186 + 0.2f)) * _1218)) * _929) + _461;
  _1240 = ((((_629 - _460) + _652) + (((((lerp(_460, _525, 0.5f)) * 0.8f) * _1198) * saturate(_1187 + 0.2f)) * _1218)) * _929) + _460;
  _1241 = (uint)(SV_Position.y);
  _1243 = _etcParams.y;
  if (_1243 == 1.0f) {
    _1254 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _1241, 0)))).x) & 127)))) + 0.5f);
  } else {
    _1254 = 0.0f;
  }
  _1256 = _localToneMappingParams.w;
  _1257 = (_1256 > 0.0f);
  if (_1257) {
    _1260 = _exposure0.x;
    _1262 = _userImageAdjust.z;
    _1263 = _1262 * _1260;
    _1286 = _slopeParams.x;
    _1287 = _slopeParams.y;
    _1288 = _slopeParams.z;
    _1290 = _offsetParams.x;
    _1291 = _offsetParams.y;
    _1292 = _offsetParams.z;
    _1294 = _powerParams.x;
    _1295 = _powerParams.y;
    _1296 = _powerParams.z;
    _1312 = exp2(log2(max(0.0f, (((_1263 * max(0.0f, (((_1238 * 1.70505f) - (_1239 * 0.62179f)) - (_1240 * 0.08326f)))) * _1286) + _1290))) * _1294);
    _1313 = exp2(log2(max(0.0f, (((max(0.0f, (((_1239 * 1.1408f) - (_1238 * 0.13026f)) - (_1240 * 0.01055f))) * _1263) * _1287) + _1291))) * _1295);
    _1314 = exp2(log2(max(0.0f, (((max(0.0f, (((_1240 * 1.15297f) - (_1238 * 0.024f)) - (_1239 * 0.12897f))) * _1263) * _1288) + _1292))) * _1296);
    _1315 = _powerParams.w;
    _1316 = dot(float3(_1312, _1313, _1314), float3(0.212671f, 0.71516f, 0.072169f));
    _1323 = ((_1312 - _1316) * _1315) + _1316;
    _1324 = ((_1313 - _1316) * _1315) + _1316;
    _1325 = ((_1314 - _1316) * _1315) + _1316;
    _1344 = min(max(log2(mad(_1325, 0.079223745f, mad(_1324, 0.0784336f, (_1323 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1345 = min(max(log2(mad(_1325, 0.07916613f, mad(_1324, 0.87846863f, (_1323 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1346 = min(max(log2(mad(_1325, 0.879143f, mad(_1324, 0.0784336f, (_1323 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1347 = _1344 * 0.060606062f;
    _1348 = _1345 * 0.060606062f;
    _1349 = _1346 * 0.060606062f;
    _1350 = _1347 * _1347;
    _1351 = _1348 * _1348;
    _1352 = _1349 * _1349;
    _1398 = min(0.0f, (-0.0f - (((_1344 * 0.0072181816f) + ((_1350 * 0.4298f) + (((_1350 * _1350) * ((31.96f - (_1344 * 2.4327273f)) + (_1350 * 15.5f))) - ((_1344 * 0.41624245f) * _1350)))) + -0.00232f)));
    _1399 = min(0.0f, (-0.0f - (((_1345 * 0.0072181816f) + ((_1351 * 0.4298f) + (((_1351 * _1351) * ((31.96f - (_1345 * 2.4327273f)) + (_1351 * 15.5f))) - ((_1345 * 0.41624245f) * _1351)))) + -0.00232f)));
    _1400 = min(0.0f, (-0.0f - (((_1346 * 0.0072181816f) + ((_1352 * 0.4298f) + (((_1352 * _1352) * ((31.96f - (_1346 * 2.4327273f)) + (_1352 * 15.5f))) - ((_1346 * 0.41624245f) * _1352)))) + -0.00232f)));
    _1401 = -0.0f - _1398;
    _1402 = -0.0f - _1399;
    _1403 = -0.0f - _1400;
    _1404 = dot(float3(_1401, _1402, _1403), float3(0.2126f, 0.7152f, 0.0722f));
    _1406 = _exposure2.x;
    _1408 = _nightToneParm;
    if (_1408 == 1) {
      _1412 = _time.w;
      _1421 = exp2(exp2(log2(abs((_1412 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _1422 = -0.79999995f / _1421;
      _1423 = -1.2f / _1421;
      _1424 = 0.20000005f / _1421;
      _1430 = saturate((_1406 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _1433 = saturate((_1406 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _1440 = (_1422 + 1.4f) + (_1433 * (-0.39999998f - _1422));
      _1441 = (_1423 + 1.6f) + (_1433 * (-0.6f - _1423));
      _1442 = (_1424 + 0.9f) + (_1433 * (0.5f - _1424));
      _1459 = (lerp(_1441, 1.2f, _1430));  // [sem: blended]
      _1460 = (lerp(_1440, 1.0f, _1430));  // [sem: blended]
      _1461 = (lerp(_1442, 1.4f, _1430));  // [sem: blended]
    } else {
      _1459 = ((saturate((_1406 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _1460 = 1.0f;  // [sem: blended]
      _1461 = 1.4f;  // [sem: blended]
    }
    _1471 = 1.0f - _1459;
    _1496 = ((exp2(log2(((saturate((_1398 * _1398) * _1401) * _1471) + _1459) * _1401) * _1460) - _1404) * _1461) + _1404;
    _1497 = ((exp2(log2(((saturate((_1399 * _1399) * _1402) * _1471) + _1459) * _1402) * _1460) - _1404) * _1461) + _1404;
    _1498 = ((exp2(log2(((saturate((_1400 * _1400) * _1403) * _1471) + _1459) * _1403) * _1460) - _1404) * _1461) + _1404;
    _1517 = saturate(exp2(log2(mad(_1498, -0.09902974f, mad(_1497, -0.09802088f, (_1496 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _1518 = saturate(exp2(log2(mad(_1498, -0.098961174f, mad(_1497, 1.1519032f, (_1496 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _1519 = saturate(exp2(log2(mad(_1498, 1.1510737f, mad(_1497, -0.09804345f, (_1496 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _1520 = _etcParams.z;
    if (_1520 == 0.0f) {
      _1523 = _etcParams.w;
      _1525 = 1.0f - abs(_1523);
      _1529 = saturate(_1523);  // [sem: _1523_sat]
      _1530 = (_1525 * _1517) + _1529;
      _1531 = (_1525 * _1518) + _1529;
      _1532 = (_1525 * _1519) + _1529;
      _1534 = _colorGradingParams.w;
      if (_1534 > 0.0f) {
        _1537 = saturate(_1534);  // [sem: _1534_sat]
        _1554 = (((max(0.0f, (1.0f - _1530)) - _1530) * _1537) + _1530);
        _1555 = (((max(0.0f, (1.0f - _1531)) - _1531) * _1537) + _1531);
        _1556 = (((max(0.0f, (1.0f - _1532)) - _1532) * _1537) + _1532);
      } else {
        _1554 = _1530;
        _1555 = _1531;
        _1556 = _1532;
      }
      _1557 = _userImageAdjust.x;
      _1558 = _userImageAdjust.y;
      _1562 = _1558 + 1.0f;
      _1566 = _1557 + 0.5f;
      _1567 = ((_1554 + -0.5f) * _1562) + _1566;
      _1568 = ((_1555 + -0.5f) * _1562) + _1566;
      _1569 = ((_1556 + -0.5f) * _1562) + _1566;
      _1571 = _colorBlind0.x;
      _1572 = _colorBlind0.y;
      _1573 = _colorBlind0.z;
      _1575 = _colorBlind1.x;
      _1576 = _colorBlind1.y;
      _1577 = _colorBlind1.z;
      _1579 = _colorBlind2.x;
      _1580 = _colorBlind2.y;
      _1581 = _colorBlind2.z;
      _1594 = _userImageAdjust.w;
      _1599 = 2.2f / ((min(max(_1594, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1610 = exp2(log2(saturate(mad(_1573, _1569, mad(_1572, _1568, (_1571 * _1567))))) * _1599);
      _1611 = exp2(log2(saturate(mad(_1577, _1569, mad(_1576, _1568, (_1575 * _1567))))) * _1599);
      _1612 = exp2(log2(saturate(mad(_1581, _1569, mad(_1580, _1568, (_1579 * _1567))))) * _1599);
    } else {
      _1610 = _1517;
      _1611 = _1518;
      _1612 = _1519;
    }
  } else {
    _1610 = _1238;
    _1611 = _1239;
    _1612 = _1240;
  }
  if (_1243 > 1.0f) {
    _1621 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _1622 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _1626 = saturate(1.0f - (dot(float2(_1621, _1622), float2(_1621, _1622)) * saturate(_1243 + -1.0f)));  // [sem: expr_sat]
    _1631 = (_1626 * _1610);
    _1632 = (_1626 * _1611);
    _1633 = (_1626 * _1612);
  } else {
    _1631 = _1610;
    _1632 = _1611;
    _1633 = _1612;
  }
  _1634 = _etcParams.z;
  if (and(_1257, (_1634 > 0.0f))) {
    _1663 = select((_1631 <= 0.0031308f), (_1631 * 12.92f), (((pow(_1631, 0.41666666f)) * 1.055f) + -0.055f));
    _1664 = select((_1632 <= 0.0031308f), (_1632 * 12.92f), (((pow(_1632, 0.41666666f)) * 1.055f) + -0.055f));
    _1665 = select((_1633 <= 0.0031308f), (_1633 * 12.92f), (((pow(_1633, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1663 = _1631;
    _1664 = _1632;
    _1665 = _1633;
  }
  if (!(!(_1243 >= 1.0f))) {
    _1669 = _viewDir.w;
    _1670 = (float)((uint)((uint)(_1241)));
    if (!(_1670 < _1669)) {
      _1674 = _screenSizeAndInvSize.y;
      if (!(_1670 >= (_1674 - _1669))) {
        _1679 = _1663;
        _1680 = _1664;
        _1681 = _1665;
      } else {
        _1679 = 0.0f;
        _1680 = 0.0f;
        _1681 = 0.0f;
      }
    } else {
      _1679 = 0.0f;
      _1680 = 0.0f;
      _1681 = 0.0f;
    }
  } else {
    _1679 = _1663;
    _1680 = _1664;
    _1681 = _1665;
  }
  _1691 = exp2(log2(_1679 * 0.0001f) * 0.15930176f);
  _1692 = exp2(log2(_1680 * 0.0001f) * 0.15930176f);
  _1693 = exp2(log2(_1681 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_1691 * 18.6875f) + 1.0f)) * ((_1691 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_1692 * 18.6875f) + 1.0f)) * ((_1692 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_1693 * 18.6875f) + 1.0f)) * ((_1693 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _1254;
  return SV_Target;
}
