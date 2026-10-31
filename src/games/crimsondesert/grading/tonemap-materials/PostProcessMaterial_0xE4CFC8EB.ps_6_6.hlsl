struct PostProcessAreaRestriction_CDStruct {
  float _areaLockRatio;
  float _cubeSpaceEffectRatio;
  float _cubeSpaceSpeedRatio;
  uint _glitchTex;
  float3 _sdfSphereCenterPos;
  float _sdfSphereRadius;
  float3 _sdfBoxMinPos;
  float3 _sdfBoxMaxPos;
  float _sdfBoxYaw;
  float _sdfMarginWidth;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t79, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t17, space36);

Texture2D<float4> __3__36__0__0__g_specularAO : register(t81, space36);

Texture2D<uint4> __3__36__0__0__g_gbufferBaseColor : register(t49, space36);

Texture2D<float4> __3__36__0__0__g_gbufferNormal : register(t56, space36);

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

cbuffer __3__1__0__0__PostProcessSizeConstant : register(b1, space1) {
  float4 _srcTargetSizeAndInv : packoffset(c000.x);
  float4 _destTargetSizAndInv : packoffset(c001.x);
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

struct BindlessParameters_PostProcessAreaRestriction_CD {
  PostProcessAreaRestriction_CDStruct BindlessParameters_PostProcessAreaRestriction_CD;
};

typedef BindlessParameters_PostProcessAreaRestriction_CD BindlessParameters_PostProcessAreaRestriction_CD_t;
ConstantBuffer<BindlessParameters_PostProcessAreaRestriction_CD_t> BindlessParameters_PostProcessAreaRestriction_CD[] : register(b0, space100);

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
  float _32;
  float4 _35;
  float _45;
  float _46;
  float _47;
  float _72;
  float _73;
  float _74;
  int _75;
  float _83;
  int _491;
  int _492;
  int _493;
  float _494;
  float _495;
  float _496;
  float _497;
  int _498;
  float _595;
  float _596;
  float _597;
  float _598;
  float _1029;
  float _1030;
  float _1031;
  float _1058;
  float _1059;
  float _1060;
  float _1061;
  float _1075;
  float _1280;
  float _1281;
  float _1282;
  float _1375;
  float _1376;
  float _1377;
  float _1431;
  float _1432;
  float _1433;
  float _1452;
  float _1453;
  float _1454;
  float _1484;
  float _1485;
  float _1486;
  float _1500;
  float _1501;
  float _1502;
  float _88;
  float _91;
  float _93;
  float _94;
  float _130;
  float _131;
  float _132;
  float _133;
  int _134;
  float _142;
  int _143;
  float _153;
  float _154;
  float _155;
  float _156;
  float _157;
  float _158;
  int _165;
  float _173;
  float _175;
  int _178;
  float _188;
  float _189;
  float _190;
  int _191;
  float _201;
  float _202;
  float _203;
  int _216;
  float _224;
  float _225;
  float _226;
  float _227;
  float _228;
  float _229;
  float _240;
  float _241;
  float _242;
  float _243;
  float _244;
  float _245;
  float _262;
  float _266;
  int _273;
  float _281;
  float _319;
  float _320;
  float _321;
  float _322;
  float _324;
  float _325;
  float _326;
  float _327;
  float _343;
  float _344;
  float _345;
  float _346;
  int _353;
  float _361;
  float _367;
  float _377;
  float _378;
  float _379;
  bool _380;
  bool _381;
  bool _382;
  bool _383;
  bool _384;
  bool _385;
  int _392;
  int _393;
  int _394;
  float _395;
  float _396;
  float _397;
  float _401;
  float _402;
  float _403;
  float _407;
  float _408;
  float _409;
  float _410;
  float _411;
  float _412;
  float _413;
  float _414;
  float _415;
  float _419;
  float _420;
  float _421;
  float _429;
  float _431;
  float _435;
  float _438;
  int _460;
  int _461;
  int _462;
  float _510;
  float _514;
  float _516;
  float _518;
  float _525;
  float _526;
  float _527;
  float _534;
  float _535;
  float _536;
  float _544;
  float _546;
  float _554;
  float _558;
  float _559;
  float _560;
  uint _567;
  uint _568;
  uint _569;
  float _573;
  float _574;
  float _575;
  int _576;
  float _582;
  float _586;
  float _602;
  float _603;
  float _604;
  float _605;
  int _615;
  float _623;
  int _640;
  int _643;
  int _651;
  float4 _658;
  float _663;
  float _664;
  float _679;
  float _680;
  float _681;
  float _687;
  float _690;
  float _691;
  float _692;
  float _693;
  uint _704;
  uint _705;
  uint4 _707;
  float4 _710;
  float _728;
  float _729;
  float _730;
  float _732;
  float _733;
  float _734;
  float _735;
  float _738;
  float _739;
  float _742;
  float _743;
  float _747;
  float _749;
  float _750;
  float _751;
  float _752;
  float _754;
  float _757;
  float _758;
  float _759;
  float _760;
  float _769;
  float _773;
  float _777;
  float _779;
  float _792;
  float _793;
  float _824;
  float _831;
  float _832;
  float _833;
  float _844;
  float4 _851;
  float _853;
  float _854;
  float _855;
  float _861;
  float _867;
  float _868;
  float _869;
  float _877;
  float _886;
  float _895;
  float _898;
  float _905;
  float _909;
  float _910;
  float _911;
  bool _917;
  int _921;
  float _935;
  float _936;
  float _937;
  float _965;
  float _966;
  float _970;
  float _980;
  float _981;
  float _982;
  float _994;
  float _1000;
  float _1002;
  float _1009;
  float _1010;
  float _1018;
  float _1022;
  float _1034;
  int _1038;
  float _1046;
  float _1047;
  uint _1062;
  bool _1078;
  float _1084;
  float _1133;
  float _1134;
  float _1135;
  float _1137;
  float _1144;
  float _1145;
  float _1146;
  float _1165;
  float _1166;
  float _1167;
  float _1168;
  float _1169;
  float _1170;
  float _1171;
  float _1172;
  float _1173;
  float _1219;
  float _1220;
  float _1221;
  float _1222;
  float _1223;
  float _1224;
  float _1225;
  float _1242;
  float _1243;
  float _1244;
  float _1245;
  float _1251;
  float _1254;
  float _1261;
  float _1262;
  float _1263;
  float _1292;
  float _1317;
  float _1318;
  float _1319;
  float _1338;
  float _1339;
  float _1340;
  float _1346;
  float _1350;
  float _1351;
  float _1352;
  float _1353;
  float _1358;
  float _1383;
  float _1387;
  float _1388;
  float _1389;
  float _1390;
  float _1420;
  float _1442;
  float _1443;
  float _1447;
  float _1491;
  float _1512;
  float _1513;
  float _1514;
  int __loop_jump_target = -1;
  _32 = _srcTargetSizeAndInv.x / _srcTargetSizeAndInv.y;
  _35 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _45 = (pow(_35.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _46 = (pow(_35.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _47 = (pow(_35.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _72 = exp2(log2(max(0.0f, (_45 + -0.8359375f)) / (18.851562f - (_45 * 18.6875f))) * 6.277395f) * 10000.0f;
  _73 = exp2(log2(max(0.0f, (_46 + -0.8359375f)) / (18.851562f - (_46 * 18.6875f))) * 6.277395f) * 10000.0f;
  _74 = exp2(log2(max(0.0f, (_47 + -0.8359375f)) / (18.851562f - (_47 * 18.6875f))) * 6.277395f) * 10000.0f;
  _75 = WaveReadLaneFirst(_materialIndex);
  _83 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_75 < (uint)170000), _75, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._areaLockRatio);
  if (!(_83 < 0.001f)) {
    _88 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_depth_sample]
    _91 = (TEXCOORD.x * 2.0f) + -1.0f;
    _93 = 1.0f - (TEXCOORD.y * 2.0f);
    _94 = max(1e-07f, _88.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
    _130 = mad((_invViewProj[3].z), _94, mad((_invViewProj[3].y), _93, ((_invViewProj[3].x) * _91))) + (_invViewProj[3].w);
    _131 = (mad((_invViewProj[0].z), _94, mad((_invViewProj[0].y), _93, ((_invViewProj[0].x) * _91))) + (_invViewProj[0].w)) / _130;
    _132 = (mad((_invViewProj[1].z), _94, mad((_invViewProj[1].y), _93, ((_invViewProj[1].x) * _91))) + (_invViewProj[1].w)) / _130;
    _133 = (mad((_invViewProj[2].z), _94, mad((_invViewProj[2].y), _93, ((_invViewProj[2].x) * _91))) + (_invViewProj[2].w)) / _130;
    _134 = WaveReadLaneFirst(_materialIndex);
    _142 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_134 < (uint)170000), _134, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfMarginWidth);
    _143 = WaveReadLaneFirst(_materialIndex);
    _153 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_143 < (uint)170000), _143, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfSphereCenterPos.x);
    _154 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_143 < (uint)170000), _143, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfSphereCenterPos.y);
    _155 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_143 < (uint)170000), _143, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfSphereCenterPos.z);
    _156 = _131 - _153;
    _157 = _132 - _154;
    _158 = _133 - _155;
    _165 = WaveReadLaneFirst(_materialIndex);
    _173 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_165 < (uint)170000), _165, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfSphereRadius);
    _175 = max(0.001f, _142);
    _178 = WaveReadLaneFirst(_materialIndex);
    _188 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_178 < (uint)170000), _178, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfBoxMinPos.x);
    _189 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_178 < (uint)170000), _178, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfBoxMinPos.y);
    _190 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_178 < (uint)170000), _178, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfBoxMinPos.z);
    _191 = WaveReadLaneFirst(_materialIndex);
    _201 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_191 < (uint)170000), _191, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfBoxMaxPos.x);
    _202 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_191 < (uint)170000), _191, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfBoxMaxPos.y);
    _203 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_191 < (uint)170000), _191, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfBoxMaxPos.z);
    _216 = WaveReadLaneFirst(_materialIndex);
    _224 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_216 < (uint)170000), _216, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfBoxYaw);
    _225 = _224 * 0.017453292f;
    _226 = sin(_225);
    _227 = cos(_225);
    _228 = _131 - ((_201 + _188) * 0.5f);
    _229 = _133 - ((_203 + _190) * 0.5f);
    _240 = abs((_227 * _228) - (_226 * _229)) - ((_201 - _188) * 0.5f);
    _241 = abs(_132 - ((_202 + _189) * 0.5f)) - ((_202 - _189) * 0.5f);
    _242 = abs((_227 * _229) + (_226 * _228)) - ((_203 - _190) * 0.5f);
    _243 = max(_240, 0.0f);
    _244 = max(_241, 0.0f);
    _245 = max(_242, 0.0f);
    // [sem: expr_sat]
    _262 = saturate(exp2(log2(min(saturate((sqrt(((_157 * _157) + (_156 * _156)) + (_158 * _158)) - _173) / _175), saturate((min(max(_240, max(_241, _242)), 0.0f) + sqrt(((_244 * _244) + (_243 * _243)) + (_245 * _245))) / _175))) * 0.2f));
    _266 = (_262 * _262) * (3.0f - (_262 * 2.0f));
    if (!(_266 < 0.001f)) {
      if ((_88.x < 1e-07f) || (_88.x == 1.0f)) {
        _273 = WaveReadLaneFirst(_materialIndex);
        _281 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_273 < (uint)170000), _273, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._cubeSpaceEffectRatio);
        if (_281 > 0.0f) {
          _319 = mad((_invViewProjRelative[3].z), _94, mad((_invViewProjRelative[3].y), _93, ((_invViewProjRelative[3].x) * _91))) + (_invViewProjRelative[3].w);
          _320 = (mad((_invViewProjRelative[0].z), _94, mad((_invViewProjRelative[0].y), _93, ((_invViewProjRelative[0].x) * _91))) + (_invViewProjRelative[0].w)) / _319;
          _321 = (mad((_invViewProjRelative[1].z), _94, mad((_invViewProjRelative[1].y), _93, ((_invViewProjRelative[1].x) * _91))) + (_invViewProjRelative[1].w)) / _319;
          _322 = (mad((_invViewProjRelative[2].z), _94, mad((_invViewProjRelative[2].y), _93, ((_invViewProjRelative[2].x) * _91))) + (_invViewProjRelative[2].w)) / _319;
          _324 = rsqrt(dot(float3(_320, _321, _322), float3(_320, _321, _322)));  // [sem: invLength]
          _325 = _324 * _320;
          _326 = _324 * _321;
          _327 = _324 * _322;
          _343 = rsqrt(dot(float3(_325, _326, _327), float3(_325, _326, _327)));  // [sem: invLength]
          _344 = _343 * _325;
          _345 = _343 * _326;
          _346 = _343 * _327;
          _353 = WaveReadLaneFirst(_materialIndex);
          _361 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_353 < (uint)170000), _353, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._cubeSpaceSpeedRatio);
          _367 = frac(_time.x * _361) * (rsqrt(dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_viewDir.x, _viewDir.y, _viewDir.z))) * 200.0f);
          _377 = ((_367 * _viewDir.x) - (_viewPos.x * 0.01f)) - ((_viewPos.x - _viewPosPrev.x) * 0.01f);
          _378 = ((_367 * _viewDir.y) - (_viewPos.y * 0.01f)) - ((_viewPos.y - _viewPosPrev.y) * 0.01f);
          _379 = ((_367 * _viewDir.z) - (_viewPos.z * 0.01f)) - ((_viewPos.z - _viewPosPrev.z) * 0.01f);
          _380 = (_344 > 0.0f);
          _381 = (_345 > 0.0f);
          _382 = (_346 > 0.0f);
          _383 = (_344 < 0.0f);
          _384 = (_345 < 0.0f);
          _385 = (_346 < 0.0f);
          _392 = (int)((int)(uint)(_380)) - (int)((int)(uint)(_383));
          _393 = (int)((int)(uint)(_381)) - (int)((int)(uint)(_384));
          _394 = (int)((int)(uint)(_382)) - (int)((int)(uint)(_385));
          _395 = (float)((int)(_392));
          _396 = (float)((int)(_393));
          _397 = (float)((int)(_394));
          _401 = max(abs(_344), 1e-06f);
          _402 = max(abs(_345), 1e-06f);
          _403 = max(abs(_346), 1e-06f);
          _407 = 1.0f / (_401 * _395);
          _408 = 1.0f / (_402 * _396);
          _409 = 1.0f / (_403 * _397);
          _410 = -5000.0f - _377;
          _411 = -5000.0f - _378;
          _412 = -5000.0f - _379;
          _413 = _407 * _410;
          _414 = _408 * _411;
          _415 = _409 * _412;
          _419 = _407 * (5000.0f - _377);
          _420 = _408 * (5000.0f - _378);
          _421 = _409 * (5000.0f - _379);
          _429 = max(min(_413, _419), max(min(_414, _420), min(_415, _421)));
          _431 = min(max(_413, _419), min(max(_414, _420), max(_415, _421)));
          if (!(!(_431 >= max(_429, 0.0f)))) {
            _435 = max(_429, 200.0f);
            if (!(_431 <= _435)) {
              _438 = _435 + 0.0001f;
              _460 = min((int)(max((int)(((int)(floor(((_377 + 5000.0f) + (_438 * _344)) * 0.005f)))), (int)(0))), (int)(49));
              _461 = min((int)(max((int)(((int)(floor(((_378 + 5000.0f) + (_438 * _345)) * 0.005f)))), (int)(0))), (int)(49));
              _462 = min((int)(max((int)(((int)(floor(((_379 + 5000.0f) + (_438 * _346)) * 0.005f)))), (int)(0))), (int)(49));
              _491 = _460;
              _492 = _461;
              _493 = _462;
              _494 = select((_380 ^ _383), ((((max(_395, 0.0f) + ((float)((int)(_460)))) * 200.0f) + _410) / _344), 1e+20f);
              _495 = select((_381 ^ _384), ((((max(_396, 0.0f) + ((float)((int)(_461)))) * 200.0f) + _411) / _345), 1e+20f);
              _496 = select((_382 ^ _385), ((((max(_397, 0.0f) + ((float)((int)(_462)))) * 200.0f) + _412) / _346), 1e+20f);
              _497 = _435;
              _498 = 0;
              while(true) {
                if (!((int)((int)((int)(_492) | (int)(_491)) | (int)(_493)) < (int)0)) {
                  if ((((int)_491 > (int)49) || ((int)_492 > (int)49)) || ((int)_493 > (int)49)) {
                    _595 = 0.0f;
                    _596 = 0.0f;
                    _597 = 0.0f;
                    _598 = 0.0f;
                  } else {
                    _510 = min(_494, min(_495, _496));
                    if (!(_510 >= _431)) {
                      _514 = ((float)((int)(_493))) * 200.0f;
                      _516 = ((float)((int)(_492))) * 200.0f;
                      _518 = ((float)((int)(_491))) * 200.0f;
                      _525 = ((-4900.5f - _377) + _518) * _407;
                      _526 = ((-4900.5f - _378) + _516) * _408;
                      _527 = ((-4900.5f - _379) + _514) * _409;
                      _534 = ((-4899.5f - _377) + _518) * _407;
                      _535 = ((-4899.5f - _378) + _516) * _408;
                      _536 = ((-4899.5f - _379) + _514) * _409;
                      _544 = max(min(_525, _534), max(min(_526, _535), min(_527, _536)));
                      _546 = min(max(_525, _534), min(max(_526, _535), max(_527, _536)));
                      if ((_544 <= _510) && ((_546 >= _497) && (_546 >= max(_544, 0.0f)))) {
                        _582 = saturate((max(_544, _497) + -400.0f) * 0.00041666668f);  // [sem: expr_sat]
                        _586 = (_582 * _582) * (3.0f - (_582 * 2.0f));
                        _595 = (0.7f - (_586 * 0.7f));
                        _596 = (0.4f - (_586 * 0.4f));
                        _597 = (0.1f - (_586 * 0.1f));
                        _598 = 1.0f;
                      } else {
                        _554 = _510 + 0.0001f;
                        _558 = select((_554 < _494), 0.0f, 1.0f);
                        _559 = select((_554 < _495), 0.0f, 1.0f);
                        _560 = select((_554 < _496), 0.0f, 1.0f);
                        _567 = (uint)((uint)((uint)((int)(_558))) * (uint)((uint)(_392))) + (uint)((uint)(_491));
                        _568 = (uint)((uint)((uint)((int)(_559))) * (uint)((uint)(_393))) + (uint)((uint)(_492));
                        _569 = (uint)((uint)((uint)((int)(_560))) * (uint)((uint)(_394))) + (uint)((uint)(_493));
                        _573 = (_558 * (200.0f / _401)) + _494;
                        _574 = (_559 * (200.0f / _402)) + _495;
                        _575 = (_560 * (200.0f / _403)) + _496;
                        _576 = (int)(_498) + (int)(1);
                        if ((int)_576 < (int)14) {
                          _491 = _567;
                          _492 = _568;
                          _493 = _569;
                          _494 = _573;
                          _495 = _574;
                          _496 = _575;
                          _497 = _554;
                          _498 = _576;
                          continue;
                        } else {
                          _595 = 0.0f;
                          _596 = 0.0f;
                          _597 = 0.0f;
                          _598 = 0.0f;
                        }
                      }
                    } else {
                      _595 = 0.0f;
                      _596 = 0.0f;
                      _597 = 0.0f;
                      _598 = 0.0f;
                    }
                  }
                } else {
                  _595 = 0.0f;
                  _596 = 0.0f;
                  _597 = 0.0f;
                  _598 = 0.0f;
                }
                break;
              }
            } else {
              _595 = 0.0f;
              _596 = 0.0f;
              _597 = 0.0f;
              _598 = 0.0f;
            }
          } else {
            _595 = 0.0f;
            _596 = 0.0f;
            _597 = 0.0f;
            _598 = 0.0f;
          }
          _602 = exp2(log2(abs(_326)) * 0.5f);
          _603 = _598 * _595;
          _604 = _598 * _596;
          _605 = _598 * _597;
          _615 = WaveReadLaneFirst(_materialIndex);
          _623 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_615 < (uint)170000), _615, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._cubeSpaceEffectRatio);
          _1029 = (_623 * ((_602 * (0.003f - _603)) + _603));
          _1030 = (_623 * ((_602 * (0.005f - _604)) + _604));
          _1031 = (_623 * ((_602 * (0.008f - _605)) + _605));
        } else {
          _640 = (((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_bufferSizeAndInvSize.x * TEXCOORD.x) + -0.5f))), ((int)((uint)((_bufferSizeAndInvSize.y * TEXCOORD.y) + -0.5f))), 0)))).x) & 127;
          _643 = WaveReadLaneFirst(_materialIndex);
          _651 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_643 < (uint)170000), _643, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._glitchTex);
          _658 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_651 < (uint)65000), _651, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_131 * 0.1f), (_133 * 0.1f)));
          _663 = (_658.x * 2.0f) + -0.99607843f;
          _664 = (_658.y * 2.0f) + -0.99607843f;
          _679 = ((_663 + _131) - _viewPos.x) * 0.06f;
          _680 = ((_664 + _132) - _viewPos.y) * 0.06f;
          _681 = ((sqrt(saturate(1.0f - dot(float2(_663, _664), float2(_663, _664)))) + _133) - _viewPos.z) * 0.06f;
          _687 = sqrt(((_679 * _679) + (_680 * _680)) + (_681 * _681));
          _690 = _time.x * 0.3f;
          _691 = _131 - _viewPos.x;
          _692 = _132 - _viewPos.y;
          _693 = _133 - _viewPos.z;
          if ((uint)((int)(_640) + (int)(-52)) < (uint)16) {
            _704 = (uint)((_bufferSizeAndInvSize.x * TEXCOORD.x) + -0.5f);
            _705 = (uint)((_bufferSizeAndInvSize.y * TEXCOORD.y) + -0.5f);
            _707 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_704, _705, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
            _710 = __3__36__0__0__g_gbufferNormal.Load(int3(_704, _705, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
            _728 = (saturate(_710.x * 1.0009785f) * 2.0f) + -1.0f;
            _729 = (saturate(_710.y * 1.0009785f) * 2.0f) + -1.0f;
            _730 = (saturate(_710.z * 1.0009785f) * 2.0f) + -1.0f;
            _732 = rsqrt(dot(float3(_728, _729, _730), float3(_728, _729, _730)));  // [sem: invLength]
            _733 = _732 * _728;
            _734 = _732 * _729;
            _735 = _730 * _732;
            _738 = (((float)((uint)((uint)(((uint)((uint)(_707.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;
            _739 = (((float)((uint)((uint)(_707.w & 255)))) * 0.007843138f) + -1.0f;
            _742 = (_738 + _739) * 0.5f;
            _743 = (_738 - _739) * 0.5f;
            _747 = (1.0f - abs(_742)) - abs(_743);
            _749 = rsqrt(dot(float3(_742, _743, _747), float3(_742, _743, _747)));  // [sem: invLength]
            _750 = _749 * _742;
            _751 = _749 * _743;
            _752 = _749 * _747;
            _754 = select((_735 >= 0.0f), 1.0f, -1.0f);
            _757 = -0.0f - (1.0f / (_754 + _735));
            _758 = _734 * _757;
            _759 = _758 * _733;
            _760 = _754 * _733;
            _769 = mad(_752, _733, mad(_751, _759, ((((_760 * _733) * _757) + 1.0f) * _750)));
            _773 = mad(_752, _734, mad(_751, (_754 + (_758 * _734)), ((_750 * _754) * _759)));
            _777 = mad(_752, _735, mad(_751, (-0.0f - _734), (-0.0f - (_760 * _750))));
            _779 = rsqrt(dot(float3(_769, _773, _777), float3(_769, _773, _777)));  // [sem: invLength]
            _792 = 1.0f - saturate(dot(float3((_779 * _769), (_779 * _773), (_779 * _777)), float3((-0.0f - _viewDir.x), (-0.0f - _viewDir.y), (-0.0f - _viewDir.z))));
            _793 = _792 * _792;
            _1029 = (_793 * 0.55f);
            _1030 = (_793 * 0.84999996f);
            _1031 = _793;
          } else {
            _824 = exp2(log2(saturate(1.0f - abs((frac((_687 + 0.5f) - _690) * 2.0f) + -1.0f))) * 30.0f) * 0.015f;
            _831 = _131 - _aimHighlightPosition.x;
            _832 = _132 - _aimHighlightPosition.y;
            _833 = _133 - _aimHighlightPosition.z;
            _844 = 1.0f - saturate(sqrt(((_831 * _831) + (_832 * _832)) + (_833 * _833)) / (_aimHighlightPosition.w * 5.0f));
            // [sem: _3__36__0__0__g_specularAO_sampleLod]
            _851 = __3__36__0__0__g_specularAO.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_824 * _663) + TEXCOORD.x), ((_824 * _664) + TEXCOORD.y)), 0.0f);
            _853 = ((_844 * _844) * _844) * _851.w;
            _854 = _853 * 5.0f;
            _855 = _851.w * _851.w;
            _861 = (((_855 * _855) * 49.96f) + 0.04f) * ((1.0f - saturate((sqrt(((_691 * _691) + (_692 * _692)) + (_693 * _693)) + -100.0f) * 0.01f)) * exp2(log2(frac(_687 - _690)) * 15.0f));
            _867 = _853 * 1.75f;
            _868 = _853 * 3.25f;
            _869 = _853 * 120.0f;
            _877 = ((1.0f - saturate(_869 + -3.0f)) * saturate(_869 + -2.0f)) * (0.35f - _867);
            _886 = ((0.65f - _868) * saturate(_869 + -2.5f)) * (1.0f - saturate(_869 + -4.0f));
            _895 = (saturate(_869 + -3.5f) * (1.0f - _854)) * (1.0f - saturate(_869 + -5.0f));
            _898 = saturate(_869 + -8.0f);  // [sem: expr_sat]
            _905 = 1.0f - _855;
            _909 = ((_855 * 0.35f) + (_861 * 0.2f)) + (((_877 + _867) - (_877 * _898)) * _905);
            _910 = ((_855 * 0.65f) + (_861 * 0.5f)) + (((_886 + _868) - (_886 * _898)) * _905);
            _911 = (_861 + _855) + (((_895 + _854) - (_895 * _898)) * _905);
            if (_640 == 7) {
              _917 = ((_isPhotosensitiveMode_isAllolwBlood & 1) != 0);
              _1029 = select(_917, 0.015f, 0.007f);
              _1030 = 0.0f;
              _1031 = select(_917, 0.0f, 0.015f);
            } else {
              _921 = (int)(_640) + (int)(-105);
              if ((_640 == 107) || ((_640 == 26) || (((uint)((int)(_640) + (int)(-27)) < (uint)2) || ((uint)_921 < (uint)2)))) {
                _935 = _mainPosition.x - _viewPos.x;
                _936 = _mainPosition.y - _viewPos.y;
                _937 = _mainPosition.z - _viewPos.z;
                _965 = mad((_viewProjRelative[3].z), _937, mad((_viewProjRelative[3].y), _936, ((_viewProjRelative[3].x) * _935))) + (_viewProjRelative[3].w);
                _966 = (mad((_viewProjRelative[0].z), _937, mad((_viewProjRelative[0].y), _936, ((_viewProjRelative[0].x) * _935))) + (_viewProjRelative[0].w)) / _965;
                _970 = 0.5f - (((mad((_viewProjRelative[1].z), _937, mad((_viewProjRelative[1].y), _936, ((_viewProjRelative[1].x) * _935))) + (_viewProjRelative[1].w)) / _965) * 0.5f);
                _980 = ((_view[0].x) * 5.0f) + _935;
                _981 = ((_view[0].y) * 5.0f) + _936;
                _982 = ((_view[0].z) * 5.0f) + _937;
                _994 = mad((_viewProjRelative[3].z), _982, mad((_viewProjRelative[3].y), _981, (_980 * (_viewProjRelative[3].x)))) + (_viewProjRelative[3].w);
                _1000 = (0.5f - (((mad((_viewProjRelative[1].z), _982, mad((_viewProjRelative[1].y), _981, (_980 * (_viewProjRelative[1].x)))) + (_viewProjRelative[1].w)) / _994) * 0.5f)) - _970;
                _1002 = (_32 * 0.5f) * (((mad((_viewProjRelative[0].z), _982, mad((_viewProjRelative[0].y), _981, (_980 * (_viewProjRelative[0].x)))) + (_viewProjRelative[0].w)) / _994) - _966);
                _1009 = TEXCOORD.y - _970;
                _1010 = ((TEXCOORD.x + -0.5f) - (_966 * 0.5f)) * _32;
                _1018 = 1.0f - saturate(sqrt((_1009 * _1009) + (_1010 * _1010)) / max(0.001f, sqrt((_1000 * _1000) + (_1002 * _1002))));
                _1022 = (_1018 * _1018) * select(((uint)_921 < (uint)3), 0.1f, 0.015f);
                _1029 = ((_1022 * 0.35f) + _909);
                _1030 = ((_1022 * 0.65f) + _910);
                _1031 = (_1022 + _911);
              } else {
                _1029 = _909;
                _1030 = _910;
                _1031 = _911;
              }
            }
          }
        }
      } else {
        _640 = (((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_bufferSizeAndInvSize.x * TEXCOORD.x) + -0.5f))), ((int)((uint)((_bufferSizeAndInvSize.y * TEXCOORD.y) + -0.5f))), 0)))).x) & 127;
        _643 = WaveReadLaneFirst(_materialIndex);
        _651 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_643 < (uint)170000), _643, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._glitchTex);
        _658 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_651 < (uint)65000), _651, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_131 * 0.1f), (_133 * 0.1f)));
        _663 = (_658.x * 2.0f) + -0.99607843f;
        _664 = (_658.y * 2.0f) + -0.99607843f;
        _679 = ((_663 + _131) - _viewPos.x) * 0.06f;
        _680 = ((_664 + _132) - _viewPos.y) * 0.06f;
        _681 = ((sqrt(saturate(1.0f - dot(float2(_663, _664), float2(_663, _664)))) + _133) - _viewPos.z) * 0.06f;
        _687 = sqrt(((_679 * _679) + (_680 * _680)) + (_681 * _681));
        _690 = _time.x * 0.3f;
        _691 = _131 - _viewPos.x;
        _692 = _132 - _viewPos.y;
        _693 = _133 - _viewPos.z;
        if ((uint)((int)(_640) + (int)(-52)) < (uint)16) {
          _704 = (uint)((_bufferSizeAndInvSize.x * TEXCOORD.x) + -0.5f);
          _705 = (uint)((_bufferSizeAndInvSize.y * TEXCOORD.y) + -0.5f);
          _707 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_704, _705, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
          _710 = __3__36__0__0__g_gbufferNormal.Load(int3(_704, _705, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
          _728 = (saturate(_710.x * 1.0009785f) * 2.0f) + -1.0f;
          _729 = (saturate(_710.y * 1.0009785f) * 2.0f) + -1.0f;
          _730 = (saturate(_710.z * 1.0009785f) * 2.0f) + -1.0f;
          _732 = rsqrt(dot(float3(_728, _729, _730), float3(_728, _729, _730)));  // [sem: invLength]
          _733 = _732 * _728;
          _734 = _732 * _729;
          _735 = _730 * _732;
          _738 = (((float)((uint)((uint)(((uint)((uint)(_707.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;
          _739 = (((float)((uint)((uint)(_707.w & 255)))) * 0.007843138f) + -1.0f;
          _742 = (_738 + _739) * 0.5f;
          _743 = (_738 - _739) * 0.5f;
          _747 = (1.0f - abs(_742)) - abs(_743);
          _749 = rsqrt(dot(float3(_742, _743, _747), float3(_742, _743, _747)));  // [sem: invLength]
          _750 = _749 * _742;
          _751 = _749 * _743;
          _752 = _749 * _747;
          _754 = select((_735 >= 0.0f), 1.0f, -1.0f);
          _757 = -0.0f - (1.0f / (_754 + _735));
          _758 = _734 * _757;
          _759 = _758 * _733;
          _760 = _754 * _733;
          _769 = mad(_752, _733, mad(_751, _759, ((((_760 * _733) * _757) + 1.0f) * _750)));
          _773 = mad(_752, _734, mad(_751, (_754 + (_758 * _734)), ((_750 * _754) * _759)));
          _777 = mad(_752, _735, mad(_751, (-0.0f - _734), (-0.0f - (_760 * _750))));
          _779 = rsqrt(dot(float3(_769, _773, _777), float3(_769, _773, _777)));  // [sem: invLength]
          _792 = 1.0f - saturate(dot(float3((_779 * _769), (_779 * _773), (_779 * _777)), float3((-0.0f - _viewDir.x), (-0.0f - _viewDir.y), (-0.0f - _viewDir.z))));
          _793 = _792 * _792;
          _1029 = (_793 * 0.55f);
          _1030 = (_793 * 0.84999996f);
          _1031 = _793;
        } else {
          _824 = exp2(log2(saturate(1.0f - abs((frac((_687 + 0.5f) - _690) * 2.0f) + -1.0f))) * 30.0f) * 0.015f;
          _831 = _131 - _aimHighlightPosition.x;
          _832 = _132 - _aimHighlightPosition.y;
          _833 = _133 - _aimHighlightPosition.z;
          _844 = 1.0f - saturate(sqrt(((_831 * _831) + (_832 * _832)) + (_833 * _833)) / (_aimHighlightPosition.w * 5.0f));
          // [sem: _3__36__0__0__g_specularAO_sampleLod]
          _851 = __3__36__0__0__g_specularAO.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_824 * _663) + TEXCOORD.x), ((_824 * _664) + TEXCOORD.y)), 0.0f);
          _853 = ((_844 * _844) * _844) * _851.w;
          _854 = _853 * 5.0f;
          _855 = _851.w * _851.w;
          _861 = (((_855 * _855) * 49.96f) + 0.04f) * ((1.0f - saturate((sqrt(((_691 * _691) + (_692 * _692)) + (_693 * _693)) + -100.0f) * 0.01f)) * exp2(log2(frac(_687 - _690)) * 15.0f));
          _867 = _853 * 1.75f;
          _868 = _853 * 3.25f;
          _869 = _853 * 120.0f;
          _877 = ((1.0f - saturate(_869 + -3.0f)) * saturate(_869 + -2.0f)) * (0.35f - _867);
          _886 = ((0.65f - _868) * saturate(_869 + -2.5f)) * (1.0f - saturate(_869 + -4.0f));
          _895 = (saturate(_869 + -3.5f) * (1.0f - _854)) * (1.0f - saturate(_869 + -5.0f));
          _898 = saturate(_869 + -8.0f);  // [sem: expr_sat]
          _905 = 1.0f - _855;
          _909 = ((_855 * 0.35f) + (_861 * 0.2f)) + (((_877 + _867) - (_877 * _898)) * _905);
          _910 = ((_855 * 0.65f) + (_861 * 0.5f)) + (((_886 + _868) - (_886 * _898)) * _905);
          _911 = (_861 + _855) + (((_895 + _854) - (_895 * _898)) * _905);
          if (_640 == 7) {
            _917 = ((_isPhotosensitiveMode_isAllolwBlood & 1) != 0);
            _1029 = select(_917, 0.015f, 0.007f);
            _1030 = 0.0f;
            _1031 = select(_917, 0.0f, 0.015f);
          } else {
            _921 = (int)(_640) + (int)(-105);
            if ((_640 == 107) || ((_640 == 26) || (((uint)((int)(_640) + (int)(-27)) < (uint)2) || ((uint)_921 < (uint)2)))) {
              _935 = _mainPosition.x - _viewPos.x;
              _936 = _mainPosition.y - _viewPos.y;
              _937 = _mainPosition.z - _viewPos.z;
              _965 = mad((_viewProjRelative[3].z), _937, mad((_viewProjRelative[3].y), _936, ((_viewProjRelative[3].x) * _935))) + (_viewProjRelative[3].w);
              _966 = (mad((_viewProjRelative[0].z), _937, mad((_viewProjRelative[0].y), _936, ((_viewProjRelative[0].x) * _935))) + (_viewProjRelative[0].w)) / _965;
              _970 = 0.5f - (((mad((_viewProjRelative[1].z), _937, mad((_viewProjRelative[1].y), _936, ((_viewProjRelative[1].x) * _935))) + (_viewProjRelative[1].w)) / _965) * 0.5f);
              _980 = ((_view[0].x) * 5.0f) + _935;
              _981 = ((_view[0].y) * 5.0f) + _936;
              _982 = ((_view[0].z) * 5.0f) + _937;
              _994 = mad((_viewProjRelative[3].z), _982, mad((_viewProjRelative[3].y), _981, (_980 * (_viewProjRelative[3].x)))) + (_viewProjRelative[3].w);
              _1000 = (0.5f - (((mad((_viewProjRelative[1].z), _982, mad((_viewProjRelative[1].y), _981, (_980 * (_viewProjRelative[1].x)))) + (_viewProjRelative[1].w)) / _994) * 0.5f)) - _970;
              _1002 = (_32 * 0.5f) * (((mad((_viewProjRelative[0].z), _982, mad((_viewProjRelative[0].y), _981, (_980 * (_viewProjRelative[0].x)))) + (_viewProjRelative[0].w)) / _994) - _966);
              _1009 = TEXCOORD.y - _970;
              _1010 = ((TEXCOORD.x + -0.5f) - (_966 * 0.5f)) * _32;
              _1018 = 1.0f - saturate(sqrt((_1009 * _1009) + (_1010 * _1010)) / max(0.001f, sqrt((_1000 * _1000) + (_1002 * _1002))));
              _1022 = (_1018 * _1018) * select(((uint)_921 < (uint)3), 0.1f, 0.015f);
              _1029 = ((_1022 * 0.35f) + _909);
              _1030 = ((_1022 * 0.65f) + _910);
              _1031 = (_1022 + _911);
            } else {
              _1029 = _909;
              _1030 = _910;
              _1031 = _911;
            }
          }
        }
      }
      _1034 = max(0.001f, _exposure0.x);
      _1038 = WaveReadLaneFirst(_materialIndex);
      _1046 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_1038 < (uint)170000), _1038, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._areaLockRatio);
      _1047 = _1046 * _266;
      _1058 = ((_1047 * ((_1029 / _1034) - _72)) + _72);
      _1059 = ((_1047 * ((_1030 / _1034) - _73)) + _73);
      _1060 = ((_1047 * ((_1031 / _1034) - _74)) + _74);
      _1061 = 1.0f;
    } else {
      _1058 = _72;
      _1059 = _73;
      _1060 = _74;
      _1061 = 0.0f;
    }
  } else {
    _1058 = _72;
    _1059 = _73;
    _1060 = _74;
    _1061 = 0.0f;
  }
  _1062 = (uint)(SV_Position.y);
  if (_etcParams.y == 1.0f) {
    _1075 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _1062, 0)))).x) & 127)))) + 0.5f);
  } else {
    _1075 = _1061;
  }
  _1078 = (_localToneMappingParams.w > 0.0f);
  if (_1078) {
    _1084 = _userImageAdjust.z * _exposure0.x;
    _1133 = exp2(log2(max(0.0f, (((_1084 * max(0.0f, (((_1058 * 1.70505f) - (_1059 * 0.62179f)) - (_1060 * 0.08326f)))) * _slopeParams.x) + _offsetParams.x))) * _powerParams.x);
    _1134 = exp2(log2(max(0.0f, (((max(0.0f, (((_1059 * 1.1408f) - (_1058 * 0.13026f)) - (_1060 * 0.01055f))) * _1084) * _slopeParams.y) + _offsetParams.y))) * _powerParams.y);
    _1135 = exp2(log2(max(0.0f, (((max(0.0f, (((_1058 * -0.024f) - (_1059 * 0.12897f)) + (_1060 * 1.15297f))) * _1084) * _slopeParams.z) + _offsetParams.z))) * _powerParams.z);
    _1137 = dot(float3(_1133, _1134, _1135), float3(0.212671f, 0.71516f, 0.072169f));
    _1144 = ((_1133 - _1137) * _powerParams.w) + _1137;
    _1145 = ((_1134 - _1137) * _powerParams.w) + _1137;
    _1146 = ((_1135 - _1137) * _powerParams.w) + _1137;
    _1165 = min(max(log2(mad(_1146, 0.079223745f, mad(_1145, 0.0784336f, (_1144 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1166 = min(max(log2(mad(_1146, 0.07916613f, mad(_1145, 0.87846863f, (_1144 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1167 = min(max(log2(mad(_1146, 0.879143f, mad(_1145, 0.0784336f, (_1144 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1168 = _1165 * 0.060606062f;
    _1169 = _1166 * 0.060606062f;
    _1170 = _1167 * 0.060606062f;
    _1171 = _1168 * _1168;
    _1172 = _1169 * _1169;
    _1173 = _1170 * _1170;
    _1219 = min(0.0f, (-0.0f - (((_1165 * 0.0072181816f) + ((_1171 * 0.4298f) + (((_1171 * _1171) * ((31.96f - (_1165 * 2.4327273f)) + (_1171 * 15.5f))) - ((_1165 * 0.41624245f) * _1171)))) + -0.00232f)));
    _1220 = min(0.0f, (-0.0f - (((_1166 * 0.0072181816f) + ((_1172 * 0.4298f) + (((_1172 * _1172) * ((31.96f - (_1166 * 2.4327273f)) + (_1172 * 15.5f))) - ((_1166 * 0.41624245f) * _1172)))) + -0.00232f)));
    _1221 = min(0.0f, (-0.0f - (((_1167 * 0.0072181816f) + ((_1173 * 0.4298f) + (((_1173 * _1173) * ((31.96f - (_1167 * 2.4327273f)) + (_1173 * 15.5f))) - ((_1167 * 0.41624245f) * _1173)))) + -0.00232f)));
    _1222 = -0.0f - _1219;
    _1223 = -0.0f - _1220;
    _1224 = -0.0f - _1221;
    _1225 = dot(float3(_1222, _1223, _1224), float3(0.2126f, 0.7152f, 0.0722f));
    if (_nightToneParm == 1) {
      _1242 = exp2(exp2(log2(abs((_time.w * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _1243 = -0.79999995f / _1242;
      _1244 = -1.2f / _1242;
      _1245 = 0.20000005f / _1242;
      _1251 = saturate((_exposure2.x + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _1254 = saturate((_exposure2.x + -0.1f) * 2.0f);  // [sem: expr_sat]
      _1261 = (_1243 + 1.4f) + (_1254 * (-0.39999998f - _1243));
      _1262 = (_1244 + 1.6f) + (_1254 * (-0.6f - _1244));
      _1263 = (_1245 + 0.9f) + (_1254 * (0.5f - _1245));
      _1280 = (lerp(_1262, 1.2f, _1251));  // [sem: blended]
      _1281 = (lerp(_1261, 1.0f, _1251));  // [sem: blended]
      _1282 = (lerp(_1263, 1.4f, _1251));  // [sem: blended]
    } else {
      _1280 = ((saturate((_exposure2.x + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _1281 = 1.0f;  // [sem: blended]
      _1282 = 1.4f;  // [sem: blended]
    }
    _1292 = 1.0f - _1280;
    _1317 = ((exp2(log2(((saturate((_1219 * _1219) * _1222) * _1292) + _1280) * _1222) * _1281) - _1225) * _1282) + _1225;
    _1318 = ((exp2(log2(((saturate((_1220 * _1220) * _1223) * _1292) + _1280) * _1223) * _1281) - _1225) * _1282) + _1225;
    _1319 = ((exp2(log2(((saturate((_1221 * _1221) * _1224) * _1292) + _1280) * _1224) * _1281) - _1225) * _1282) + _1225;
    _1338 = saturate(exp2(log2(mad(_1319, -0.09902974f, mad(_1318, -0.09802088f, (_1317 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _1339 = saturate(exp2(log2(mad(_1319, -0.098961174f, mad(_1318, 1.1519032f, (_1317 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _1340 = saturate(exp2(log2(mad(_1319, 1.1510737f, mad(_1318, -0.09804345f, (_1317 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    if (_etcParams.z == 0.0f) {
      _1346 = 1.0f - abs(_etcParams.w);
      _1350 = saturate(_etcParams.w);  // [sem: expr_sat]
      _1351 = (_1346 * _1338) + _1350;
      _1352 = (_1346 * _1339) + _1350;
      _1353 = (_1346 * _1340) + _1350;
      if (_colorGradingParams.w > 0.0f) {
        _1358 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
        _1375 = (((max(0.0f, (1.0f - _1351)) - _1351) * _1358) + _1351);
        _1376 = (((max(0.0f, (1.0f - _1352)) - _1352) * _1358) + _1352);
        _1377 = (((max(0.0f, (1.0f - _1353)) - _1353) * _1358) + _1353);
      } else {
        _1375 = _1351;
        _1376 = _1352;
        _1377 = _1353;
      }
      _1383 = _userImageAdjust.y + 1.0f;
      _1387 = _userImageAdjust.x + 0.5f;
      _1388 = ((_1375 + -0.5f) * _1383) + _1387;
      _1389 = ((_1376 + -0.5f) * _1383) + _1387;
      _1390 = ((_1377 + -0.5f) * _1383) + _1387;
      _1420 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1431 = exp2(log2(saturate(mad(_colorBlind0.z, _1390, mad(_colorBlind0.y, _1389, (_colorBlind0.x * _1388))))) * _1420);
      _1432 = exp2(log2(saturate(mad(_colorBlind1.z, _1390, mad(_colorBlind1.y, _1389, (_colorBlind1.x * _1388))))) * _1420);
      _1433 = exp2(log2(saturate(mad(_colorBlind2.z, _1390, mad(_colorBlind2.y, _1389, (_colorBlind2.x * _1388))))) * _1420);
    } else {
      _1431 = _1338;
      _1432 = _1339;
      _1433 = _1340;
    }
  } else {
    _1431 = _1058;
    _1432 = _1059;
    _1433 = _1060;
  }
  if (_etcParams.y > 1.0f) {
    _1442 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _1443 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _1447 = saturate(1.0f - (dot(float2(_1442, _1443), float2(_1442, _1443)) * saturate(_etcParams.y + -1.0f)));  // [sem: expr_sat]
    _1452 = (_1447 * _1431);
    _1453 = (_1447 * _1432);
    _1454 = (_1447 * _1433);
  } else {
    _1452 = _1431;
    _1453 = _1432;
    _1454 = _1433;
  }
  if (_1078 && (_etcParams.z > 0.0f)) {
    _1484 = select((_1452 <= 0.0031308f), (_1452 * 12.92f), (((pow(_1452, 0.41666666f)) * 1.055f) + -0.055f));
    _1485 = select((_1453 <= 0.0031308f), (_1453 * 12.92f), (((pow(_1453, 0.41666666f)) * 1.055f) + -0.055f));
    _1486 = select((_1454 <= 0.0031308f), (_1454 * 12.92f), (((pow(_1454, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1484 = _1452;
    _1485 = _1453;
    _1486 = _1454;
  }
  if (!(!(_etcParams.y >= 1.0f))) {
    _1491 = (float)((uint)((uint)(_1062)));
    if (!(_1491 < _viewDir.w)) {
      if (!(_1491 >= (_screenSizeAndInvSize.y - _viewDir.w))) {
        _1500 = _1484;
        _1501 = _1485;
        _1502 = _1486;
      } else {
        _1500 = 0.0f;
        _1501 = 0.0f;
        _1502 = 0.0f;
      }
    } else {
      _1500 = 0.0f;
      _1501 = 0.0f;
      _1502 = 0.0f;
    }
  } else {
    _1500 = _1484;
    _1501 = _1485;
    _1502 = _1486;
  }
  _1512 = exp2(log2(_1500 * 0.0001f) * 0.15930176f);
  _1513 = exp2(log2(_1501 * 0.0001f) * 0.15930176f);
  _1514 = exp2(log2(_1502 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_1512 * 18.6875f) + 1.0f)) * ((_1512 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_1513 * 18.6875f) + 1.0f)) * ((_1513 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_1514 * 18.6875f) + 1.0f)) * ((_1514 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _1075;
  return SV_Target;
}
