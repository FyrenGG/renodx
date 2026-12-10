struct PostProcessUber_CDStruct {
  uint _noiseTex;
  float _itemRatio;
  float _borderRatio;
  float _borderWidth;
  float _borderSmoothness;
  float _borderEdgeNoiseRatio;
  float2 _borderEdgeNoiseOffset;
  float2 _borderEdgeNoiseTile;
  uint _borderColor;
  uint _borderEdgeNoiseTexture;
  float _borderFlickerSpeed;
  float _borderFlickerIntensity;
  float2 _borderFlickerOpacityMinMax;
  float _dropItemFakeLightIntensity;
  float _dropItemBlurWidth;
  float _dropItemBlurIntensity;
  float3 _channelBrightness;
  float _contrast;
  float3 _saturation;
  float _fishEyeMaxPower;
  uint _enemyMaskColor;
  uint _objectiveMaskColor;
  uint _suffocationColorShallow;
  uint _suffocationColorDeep;
  float _uiMainMenuEffect;
  float _uiQuickSlotEffect;
  uint _detectColorBase;
  float _detectModeG;
  float _detectModeR;
  float _detectModeB;
  float _detectModeKnowledge;
  float _detectModeInterrupt;
  uint _detectLiftColor;
  float _statusVignetteRatio1;
  float _statusVignetteRadius1;
  float _statusVignettePower1;
  float _statusVignetteChromaticShift1;
  uint _statusVignetteColor1;
  float _statusVignetteRatio2;
  float _statusVignetteRadius2;
  float _statusVignettePower2;
  float _statusVignetteChromaticShift2;
  uint _statusVignetteColor2;
  float _statusVignetteRatio3;
  float _statusVignetteRadius3;
  float _statusVignettePower3;
  float _statusVignetteChromaticShift3;
  uint _statusVignetteColor3;
  uint _temperatureWarningTex;
  uint _electrocutionTex;
  uint _waterDropTex;
  uint _waterStreakTex;
  uint _enemyAlertTex;
  uint _wantedRegionColor;
  float _chromaticAberrationRatio;
  float _chromaticAberrationShiftValue;
  float2 _chromaticAberrationShiftPosition;
  float _invertColor;
  uint _followLearningColor;
  uint _followLearningSaturationTone;
  uint _followLearningNoiseTex;
  float _isBloodEffect;
  float _testEffectRatio;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t36, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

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

struct BindlessParameters_PostProcessUber_CD {
  PostProcessUber_CDStruct BindlessParameters_PostProcessUber_CD;
};

typedef BindlessParameters_PostProcessUber_CD BindlessParameters_PostProcessUber_CD_t;
ConstantBuffer<BindlessParameters_PostProcessUber_CD_t> BindlessParameters_PostProcessUber_CD[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _28;
  int _29;
  float _36;
  float _37;
  int _38;
  float _45;
  float _46;
  bool _47;
  float _49;
  bool _51;
  float _53;
  int _55;
  float _62;
  float _63;
  float _146;
  float _147;
  float _150;
  float _151;
  float _227;
  float _228;
  float _382;
  float _383;
  float _384;
  float _385;
  float _386;
  float _387;
  float _1077;
  float _1078;
  float _1079;
  float _1080;
  float _1081;
  float _1108;
  float _1109;
  float _1110;
  float _1111;
  float _1469;
  float _1470;
  float _1471;
  float _1472;
  float _1473;
  float _1474;
  float _1475;
  float _1476;
  float _1959;
  float _1960;
  float _1961;
  float _1962;
  float _1980;
  float _1981;
  float _1982;
  float _1983;
  float _2075;
  float _2076;
  float _2077;
  float _2078;
  float _2093;
  float _2298;
  float _2299;
  float _2300;
  float _2393;
  float _2394;
  float _2395;
  float _2449;
  float _2450;
  float _2451;
  float _2467;
  float _2468;
  float _2469;
  float _2499;
  float _2500;
  float _2501;
  float _2515;
  float _2516;
  float _2517;
  float _71;
  float _72;
  float _73;
  float _75;
  float _76;
  float _77;
  int _78;
  float _85;
  float _86;
  float _94;
  float _96;
  float _98;
  float _100;
  float _105;
  float _106;
  float _107;
  float _108;
  float _112;
  float _117;
  float _121;
  float _130;
  float _132;
  float _136;
  float _140;
  float _153;
  float _154;
  int _164;
  int _165;
  int _172;
  int _173;
  float _175;
  float _177;
  float _182;
  uint2 _186;
  uint _201;
  int _203;
  float _211;
  float _212;
  float _214;
  float _215;
  float _216;
  float _230;
  float _231;
  float _232;
  float _233;
  float _235;
  float _236;
  float _237;
  float _238;
  float4 _241;
  float _251;
  float _252;
  float _253;
  float _278;
  float _279;
  float _280;
  int _282;
  int _286;
  int _288;
  int _291;
  int _296;
  int _300;
  int _302;
  float _307;
  float _308;
  float4 _314;
  float _316;
  float _318;
  float _319;
  float _320;
  float _321;
  float _323;
  float _324;
  float _325;
  float _326;
  float _328;
  float _329;
  float _330;
  float _331;
  float _333;
  float _334;
  float _335;
  float _336;
  float _352;
  float _357;
  float _358;
  float _372;
  float _373;
  float _374;
  int _389;
  int _392;
  float _399;
  float _400;
  float _404;
  float _406;
  float _411;
  float _412;
  float _413;
  float _414;
  float _415;
  float _416;
  float _431;
  float _434;
  float _436;
  float _437;
  float _438;
  float _440;
  float _441;
  float _442;
  float _444;
  float _445;
  float _446;
  float _447;
  float _448;
  float _449;
  float _450;
  float _451;
  float _457;
  float _458;
  float _459;
  int _487;
  float _491;
  float _493;
  float _498;
  float _508;
  float _509;
  float _510;
  float _511;
  float _512;
  float _513;
  float _523;
  float _525;
  float _526;
  float _527;
  float _534;
  float _535;
  float _536;
  float _538;
  float _541;
  float _545;
  float _546;
  float _547;
  float _549;
  float _552;
  float4 _564;
  float4 _576;
  float _590;
  float _591;
  uint _596;
  uint _597;
  uint4 _599;
  float4 _602;
  float _620;
  float _621;
  float _622;
  float _624;
  float _625;
  float _626;
  float _627;
  float _630;
  float _631;
  float _634;
  float _635;
  float _639;
  float _641;
  float _642;
  float _643;
  float _644;
  float _646;
  float _649;
  float _650;
  float _651;
  float _652;
  float _661;
  float _665;
  float _669;
  float _671;
  float _676;
  float _677;
  float _678;
  float _681;
  float _686;
  float _700;
  float _709;
  int _713;
  int _720;
  int _721;
  float _724;
  float _727;
  float _729;
  float _759;
  float _762;
  float _767;
  float _770;
  float _772;
  float _773;
  float _774;
  float _776;
  float _777;
  float _778;
  float _780;
  float _781;
  float _782;
  float _783;
  float _784;
  float _785;
  float _786;
  float _787;
  float _793;
  float _794;
  float _795;
  float _814;
  float _816;
  int _823;
  float _827;
  float _831;
  float _832;
  uint _837;
  uint _838;
  uint4 _840;
  float4 _843;
  float _861;
  float _862;
  float _863;
  float _865;
  float _866;
  float _867;
  float _868;
  float _871;
  float _872;
  float _875;
  float _876;
  float _880;
  float _882;
  float _883;
  float _884;
  float _885;
  float _887;
  float _890;
  float _891;
  float _892;
  float _893;
  float _902;
  float _906;
  float _910;
  float _912;
  float _917;
  float _918;
  float _919;
  float _927;
  float _929;
  float _932;
  float _933;
  float _937;
  float4 _944;
  float _946;
  float _952;
  float _963;
  float _965;
  float _968;
  int _979;
  bool _980;
  int _983;
  int _985;
  int _988;
  float _993;
  float _997;
  float _1009;
  float _1019;
  float4 _1024;
  float _1034;
  float _1035;
  float _1036;
  float _1058;
  float _1059;
  float _1060;
  float _1061;
  float _1062;
  float _1063;
  int _1066;
  int _1069;
  float _1071;
  float _1086;
  float _1087;
  float _1088;
  float _1089;
  float _1090;
  float _1091;
  float _1104;
  float _1113;
  float _1115;
  float _1119;
  float _1122;
  float _1126;
  float4 _1135;
  float _1142;
  float4 _1147;
  float _1153;
  float _1154;
  float _1183;
  float _1186;
  float _1187;
  float _1190;
  float _1191;
  float _1198;
  float _1201;
  float _1202;
  float _1211;
  float _1214;
  float _1215;
  float _1223;
  float _1226;
  float _1227;
  float _1238;
  float _1254;
  float _1255;
  float _1263;
  float _1267;
  float4 _1275;
  float _1285;
  float _1286;
  float _1287;
  float _1312;
  float _1313;
  float _1314;
  float _1315;
  float _1322;
  float _1324;
  float _1325;
  float _1335;
  float _1336;
  float _1337;
  float _1347;
  float _1351;
  float _1352;
  float _1353;
  float _1355;
  float _1369;
  float4 _1378;
  int _1383;
  int _1390;
  int _1391;
  float4 _1398;
  float _1406;
  float _1408;
  float _1415;
  float _1416;
  float _1417;
  float _1418;
  float _1419;
  float _1429;
  float _1432;
  float _1433;
  float _1455;
  float _1478;
  float _1481;
  float _1483;
  float _1488;
  int _1492;
  int _1499;
  int _1500;
  float4 _1507;
  int _1513;
  int _1520;
  int _1521;
  float4 _1528;
  float _1542;
  float _1545;
  float _1548;
  float _1557;
  float _1558;
  float _1570;
  float _1572;
  float _1577;
  float _1578;
  float _1579;
  float _1584;
  float _1586;
  float _1590;
  int _1592;
  int _1599;
  int _1600;
  float4 _1607;
  float _1618;
  float _1632;
  float _1641;
  float _1651;
  float _1663;
  float _1664;
  float _1665;
  float _1668;
  float _1669;
  float _1670;
  float _1674;
  float _1679;
  float _1683;
  float _1684;
  float _1687;
  float _1698;
  float _1706;
  float _1710;
  float _1712;
  float _1716;
  float _1721;
  float _1722;
  float _1725;
  float _1731;
  float _1734;
  float _1741;
  float _1745;
  float _1748;
  float _1754;
  float _1762;
  float _1767;
  float _1782;
  float _1788;
  float _1803;
  float _1809;
  float _1814;
  float _1818;
  float _1823;
  float _1826;
  float _1827;
  float4 _1833;
  float _1843;
  float _1844;
  float _1845;
  float4 _1874;
  float _1884;
  float _1885;
  float _1886;
  float _1912;
  float _1914;
  float _1916;
  float _1918;
  float _1920;
  float _1925;
  float _1926;
  float _1934;
  float _1948;
  float _1963;
  float _1965;
  float _1985;
  float _1988;
  float4 _1997;
  float _2003;
  int _2010;
  int _2017;
  int _2018;
  float _2028;
  float _2029;
  float _2038;
  float _2041;
  float _2042;
  float _2050;
  float _2057;
  float _2060;
  float _2063;
  uint _2080;
  float _2082;
  float _2095;
  bool _2096;
  float _2099;
  float _2101;
  float _2102;
  float _2125;
  float _2126;
  float _2127;
  float _2129;
  float _2130;
  float _2131;
  float _2133;
  float _2134;
  float _2135;
  float _2151;
  float _2152;
  float _2153;
  float _2154;
  float _2155;
  float _2162;
  float _2163;
  float _2164;
  float _2183;
  float _2184;
  float _2185;
  float _2186;
  float _2187;
  float _2188;
  float _2189;
  float _2190;
  float _2191;
  float _2237;
  float _2238;
  float _2239;
  float _2240;
  float _2241;
  float _2242;
  float _2243;
  float _2245;
  int _2247;
  float _2251;
  float _2260;
  float _2261;
  float _2262;
  float _2263;
  float _2269;
  float _2272;
  float _2279;
  float _2280;
  float _2281;
  float _2310;
  float _2335;
  float _2336;
  float _2337;
  float _2356;
  float _2357;
  float _2358;
  float _2359;
  float _2362;
  float _2364;
  float _2368;
  float _2369;
  float _2370;
  float _2371;
  float _2373;
  float _2376;
  float _2396;
  float _2397;
  float _2401;
  float _2405;
  float _2406;
  float _2407;
  float _2408;
  float _2410;
  float _2411;
  float _2412;
  float _2414;
  float _2415;
  float _2416;
  float _2418;
  float _2419;
  float _2420;
  float _2433;
  float _2438;
  float _2457;
  float _2458;
  float _2462;
  float _2470;
  float _2505;
  float _2506;
  float _2510;
  float _2527;
  float _2528;
  float _2529;
  _28 = _materialIndex;
  _29 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _36 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_29 < (uint)170000), _29, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._dropItemBlurIntensity;
  _37 = WaveReadLaneFirst(_36);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _38 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _45 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_38 < (uint)170000), _38, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._itemRatio;
  _46 = WaveReadLaneFirst(_45);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _47 = (_46 >= 0.01f);
  _49 = _temperatureWarning;
  _51 = (abs(_49) >= 0.01f);
  _53 = _suffocationRatio;
  _55 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _62 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_55 < (uint)170000), _55, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._isBloodEffect;
  _63 = WaveReadLaneFirst(_62);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  if (and((!(saturate(_53) >= 0.001f)), (!or(_47, _51)))) {
    if (true) discard;
  }
  _71 = _screenSizeAndInvSize.x;
  _72 = _screenSizeAndInvSize.y;
  _73 = _71 / _72;
  _75 = (TEXCOORD.x * 2.0f) + -1.0f;
  _76 = TEXCOORD.y * 2.0f;
  _77 = 1.0f - _76;
  _78 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _85 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_78 < (uint)170000), _78, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._fishEyeMaxPower;
  _86 = WaveReadLaneFirst(_85);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  if (and(or((_86 > 0.001f), (_86 < -0.001f)), (!_47))) {
    _94 = _destTargetSizAndInv.x;
    _96 = _destTargetSizAndInv.y;
    _98 = 0.5f / _73;
    _100 = _srcTargetSizeAndInv.x;
    _105 = (((_94 * TEXCOORD.x) / _100) * 4.0f) + -0.5f;
    _106 = (((_96 * TEXCOORD.y) / _100) * 4.0f) - _98;
    _107 = dot(float2(_105, _106), float2(_105, _106));
    _108 = sqrt(_107);
    if (_86 > 0.0f) {
      _112 = sqrt(dot(float2(0.5f, _98), float2(0.5f, _98)));
      _117 = tan(_108 * _86) * (rsqrt(_107) * _112);
      _121 = tan(_112 * _86);
      _146 = (((_117 * _105) / _121) + 0.5f);
      _147 = (((_117 * _106) / _121) + _98);
    } else {
      if (_86 < 0.0f) {
        _130 = select((_73 < 1.0f), 0.5f, _98);
        _132 = _86 * -10.0f;
        _136 = atan(_108 * _132) * (rsqrt(_107) * _130);
        _140 = atan(_130 * _132);
        _146 = (((_136 * _105) / _140) + 0.5f);
        _147 = (((_136 * _106) / _140) + _98);
      } else {
        _146 = 0.0f;
        _147 = 0.0f;
      }
    }
    _150 = _146;
    _151 = (_147 * _73);
  } else {
    _150 = TEXCOORD.x;
    _151 = TEXCOORD.y;
  }
  _153 = _bufferSizeAndInvSize.x;
  _154 = _bufferSizeAndInvSize.y;
  _164 = (((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_153 * _150) + -0.5f))), ((int)((uint)((_154 * _151) + -0.5f))), 0)))).x) & 127;
  _165 = WaveReadLaneFirst(_28);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _172 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_165 < (uint)170000), _165, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._noiseTex;
  _173 = WaveReadLaneFirst(_172);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _175 = _highLightForVisionRemoteCatch;
  _177 = _highLightForVision;
  bool __defer_149_184 = false;
  if ((or((_175 > 0.0f), (_177 > 0.0f))) || ((_characterHighlight) > 0.0f)) {
    __defer_149_184 = true;
  } else {
    _1108 = 0.0f;
    _1109 = 0.0f;
    _1110 = 0.0f;
    _1111 = 0.0f;
  }
  if (__defer_149_184) {
    __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_186.x, _186.y);
    // [sem: _3__36__0__0__g_CustomRenderPassValue_load]
    _201 = __3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_186.x))))))) + 0.5f) * _150)), ((int)((((float)((int)((int)((float)((int)((int)(_186.y))))))) + 0.5f) * _151)), 0));
    _203 = _201.x & 255;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _211 = (((float)((uint)((uint)((uint)((uint)(_201.x)) >> 20)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _212 = (((float)((uint)((uint)(((uint)((uint)(_201.x)) >> 8) & 4095)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _214 = 1.0f - abs(_211);
    _215 = abs(_212);
    _216 = _214 - _215;
    if (!(_216 >= 0.0f)) {
      _227 = (select((_211 >= 0.0f), 1.0f, -1.0f) * (1.0f - _215));
      _228 = (select((_212 >= 0.0f), 1.0f, -1.0f) * _214);
    } else {
      _227 = _211;
      _228 = _212;
    }
    _230 = rsqrt(dot(float3(_227, _228, _216), float3(_227, _228, _216)));  // [sem: invLength]
    _231 = _230 * _227;
    _232 = _230 * _228;
    _233 = _230 * _216;
    _235 = rsqrt(dot(float3(_231, _232, _233), float3(_231, _232, _233)));  // [sem: invLength]
    _236 = _235 * _231;
    _237 = _235 * _232;
    _238 = _235 * _233;
    _241 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(_150, _151));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _251 = (pow(_241.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _252 = (pow(_241.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _253 = (pow(_241.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _278 = exp2(log2(max(0.0f, (_251 + -0.8359375f)) / (18.851562f - (_251 * 18.6875f))) * 6.277395f) * 10000.0f;
    _279 = exp2(log2(max(0.0f, (_252 + -0.8359375f)) / (18.851562f - (_252 * 18.6875f))) * 6.277395f) * 10000.0f;
    _280 = exp2(log2(max(0.0f, (_253 + -0.8359375f)) / (18.851562f - (_253 * 18.6875f))) * 6.277395f) * 10000.0f;
    _282 = _renderPassDetectObjective;
    if ((_203 == _282) || (or(or((_203 == (_renderPassDetectRemoteCatch)), (_203 == (_renderPassDetectPickedRemoteCatch))), (_203 == (_renderPassKnowledgeNPC)))) || (_203 == (_renderPassEnemy)) || (or((_203 == (_renderPassSelfPlayer)), (_203 == (_renderPassTest))))) {
      _307 = _customRenderPassSizeInvSize.x;
      _308 = _customRenderPassSizeInvSize.y;
      _314 = __3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_307 * _150)), ((int)(_308 * _151)), 0));  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load]
      _316 = max(1e-07f, _314.x);  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load_derived]
      _318 = _invViewProj[0].x;
      _319 = _invViewProj[1].x;
      _320 = _invViewProj[2].x;
      _321 = _invViewProj[3].x;
      _323 = _invViewProj[0].y;
      _324 = _invViewProj[1].y;
      _325 = _invViewProj[2].y;
      _326 = _invViewProj[3].y;
      _328 = _invViewProj[0].z;
      _329 = _invViewProj[1].z;
      _330 = _invViewProj[2].z;
      _331 = _invViewProj[3].z;
      _333 = _invViewProj[0].w;
      _334 = _invViewProj[1].w;
      _335 = _invViewProj[2].w;
      _336 = _invViewProj[3].w;
      _352 = mad(_331, _316, mad(_326, _77, (_321 * _75))) + _336;
      _357 = _bufferSizeAndInvSize.x;
      _358 = _bufferSizeAndInvSize.y;
      _372 = _viewDir.x;
      _373 = _viewDir.y;
      _374 = _viewDir.z;
      _382 = ((mad(_328, _316, mad(_323, _77, (_318 * _75))) + _333) / _352);
      _383 = ((mad(_329, _316, mad(_324, _77, (_319 * _75))) + _334) / _352);
      _384 = ((mad(_330, _316, mad(_325, _77, (_320 * _75))) + _335) / _352);
      _385 = _314.x;  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load_derived]
      _386 = (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)((uint)((_357 * _150) + -0.5f))), ((int)((uint)((_358 * _151) + -0.5f))), 0)))).x) & 16777215)))) * 5.960465e-08f);
      _387 = (1.0f - saturate(dot(float3(_236, _237, _238), float3((-0.0f - _372), (-0.0f - _373), (-0.0f - _374)))));
    } else {
      _382 = 0.0f;
      _383 = 0.0f;
      _384 = 0.0f;
      _385 = 0.0f;  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load_derived]
      _386 = 0.0f;
      _387 = 0.0f;
    }
    _389 = _renderPassDetectRemoteCatch;
    bool __branch_chain_381;
    if (!(_203 == _389)) {
      __branch_chain_381 = true;
    } else {
      _392 = WaveReadLaneFirst(_28);
      // [sem: bindlessParameters_PostProcessUber_CD_load]
      _399 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_392 < (uint)170000), _392, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._itemRatio;
      _400 = WaveReadLaneFirst(_399);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
      if (!(_400 > 0.001f)) {
        __branch_chain_381 = true;
      } else {
        _404 = _highLightForVision;
        _406 = _highLightForVisionRemoteCatch;
        if (and((!(_404 >= 0.001f)), (!(_406 >= 0.001f)))) {
          __branch_chain_381 = true;
        } else {
          __branch_chain_381 = false;
        }
      }
    }
    if (__branch_chain_381) {
      _487 = _renderPassDetectObjective;
      bool __defer_485_821 = false;
      if (!(_203 == _487) || ((_203 == _487) && (and((!((_highLightForVision) >= 0.001f)), (!((_highLightForVisionRemoteCatch) >= 0.001f)))))) {
        __defer_485_821 = true;
      } else {
        _498 = _nearFarProj.x;
        _508 = _mainPosition.x;
        _509 = _mainPosition.y;
        _510 = _mainPosition.z;
        _511 = _382 - _508;
        _512 = _383 - _509;
        _513 = _384 - _510;
        _523 = (1.0f - saturate(sqrt(((_511 * _511) + (_512 * _512)) + (_513 * _513)) * 0.125f)) * 0.2f;
        _525 = _viewPos.x;
        _526 = _viewPos.y;
        _527 = _viewPos.z;
        _534 = _511 - ((_525 - _508) * _523);
        _535 = _512 - ((_526 - _509) * _523);
        _536 = _513 - ((_527 - _510) * _523);
        _538 = rsqrt(dot(float3(_534, _535, _536), float3(_534, _535, _536)));  // [sem: invLength]
        _541 = _536 * _538;
        _545 = select((_541 < 0.0f), (-0.0f - _541), _541) + 1.0f;
        _546 = (_535 * _538) / _545;
        _547 = (_534 * _538) / _545;
        _549 = _time.x;
        _552 = _549 + sin(_549);
        _564 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_173 < (uint)65000), _173, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_549 * 0.1f) + (_547 * 2.0f)), ((_552 * 0.1f) + (_546 * 2.0f))));
        _576 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_173 < (uint)65000), _173, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_547 - (_549 * 0.060000002f)) - (_564.x * 0.05f)), ((_546 - (_552 * 0.060000002f)) - (_564.w * 0.05f))));
        _590 = _bufferSizeAndInvSize.x;
        _591 = _bufferSizeAndInvSize.y;
        _596 = (uint)((((((_564.w + -1.0f) + _576.y) * 0.02f) + _150) * _590) + -0.5f);
        _597 = (uint)((((((_564.y + -1.0f) + _576.w) * 0.02f) + _151) * _591) + -0.5f);
        _599 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_596, _597, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
        _602 = __3__36__0__0__g_gbufferNormal.Load(int3(_596, _597, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
        _620 = (saturate(_602.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
        _621 = (saturate(_602.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
        _622 = (saturate(_602.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
        _624 = rsqrt(dot(float3(_620, _621, _622), float3(_620, _621, _622)));  // [sem: invLength]
        _625 = _624 * _620;
        _626 = _624 * _621;
        _627 = _622 * _624;
        _630 = (((float)((uint)((uint)(((uint)((uint)(_599.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
        _631 = (((float)((uint)((uint)(_599.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
        _634 = (_630 + _631) * 0.5f;
        _635 = (_630 - _631) * 0.5f;
        _639 = (1.0f - abs(_634)) - abs(_635);
        _641 = rsqrt(dot(float3(_634, _635, _639), float3(_634, _635, _639)));  // [sem: invLength]
        _642 = _641 * _634;
        _643 = _641 * _635;
        _644 = _641 * _639;
        _646 = select((_627 >= 0.0f), 1.0f, -1.0f);
        _649 = -0.0f - (1.0f / (_646 + _627));
        _650 = _626 * _649;
        _651 = _650 * _625;
        _652 = _646 * _625;
        _661 = mad(_644, _625, mad(_643, _651, ((((_652 * _625) * _649) + 1.0f) * _642)));
        _665 = mad(_644, _626, mad(_643, (_646 + (_650 * _626)), ((_642 * _646) * _651)));
        _669 = mad(_644, _627, mad(_643, (-0.0f - _626), (-0.0f - (_652 * _642))));
        _671 = rsqrt(dot(float3(_661, _665, _669), float3(_661, _665, _669)));  // [sem: invLength]
        _676 = _viewDir.x;
        _677 = _viewDir.y;
        _678 = _viewDir.z;
        _681 = 1.0f - abs(dot(float3((_671 * _661), (_671 * _665), (_671 * _669)), float3(_676, _677, _678)));
        _686 = saturate((_681 * _681) + ((_576.y * _564.y) * _576.z));  // [sem: expr_sat]
        _700 = 1.0f - dot(float3((((_576.x + -0.5f) * _576.w) + _236), (((_576.y + -0.5f) * _576.w) + _237), (((_576.z + -0.5f) * _576.w) + _238)), float3((-0.0f - _676), (-0.0f - _677), (-0.0f - _678)));
        _709 = (saturate(_686 * 10.0f) * saturate((_700 * _700) * 3.0f)) + ((_576.x * _576.z) * _576.w);
        _713 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessUber_CD_load]
        _720 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_713 < (uint)170000), _713, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._objectiveMaskColor;
        _721 = WaveReadLaneFirst(_720);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
        _724 = (float)((uint)((uint)(((uint)((uint)(_721)) >> 16) & 255)));
        _727 = (float)((uint)((uint)(((uint)((uint)(_721)) >> 8) & 255)));
        _729 = (float)((uint)((uint)(_721 & 255)));
        _759 = _exposure0.x;
        _762 = (_576.y * _576.w) * (1.0f / max(0.001f, _759));
        _767 = _detectModeAngle;
        _770 = _detectModeRadius;
        _772 = _detectModePosition.x;
        _773 = _detectModePosition.y;
        _774 = _detectModePosition.z;
        _776 = _detectModeLook.x;
        _777 = _detectModeLook.y;
        _778 = _detectModeLook.z;
        _780 = rsqrt(dot(float3(_776, _777, _778), float3(_776, _777, _778)));  // [sem: invLength]
        _781 = _780 * _776;
        _782 = _780 * _777;
        _783 = _780 * _778;
        _784 = _382 - _772;
        _785 = _383 - _773;
        _786 = _384 - _774;
        _787 = dot(float3(_781, _782, _783), float3(_784, _785, _786));
        _793 = _784 - (_781 * _787);
        _794 = _785 - (_782 * _787);
        _795 = _786 - (_783 * _787);
        _814 = 1.0f - saturate(sqrt(((_784 * _784) + (_785 * _785)) + (_786 * _786)) / _770);
        _816 = _highLightForVision;
        _1108 = (((_814 * _814) * ((1.0f - saturate(sqrt(((_793 * _793) + (_794 * _794)) + (_795 * _795)) / max(0.001f, (tan(_767 * 0.017453292f) * _787)))) * (((_686 - _709) * saturate(ceil(((_498 / max(1e-07f, _386)) + 0.05f) - (_498 / max(1e-07f, _385))))) + _709))) * _816);
        _1109 = (_762 * select(((_724 * 0.011764707f) < 0.04045f), (_724 * 0.00091058103f), exp2(log2((_724 * 0.011151382f) + 0.052132703f) * 2.4f)));
        _1110 = (_762 * select(((_727 * 0.011764707f) < 0.04045f), (_727 * 0.00091058103f), exp2(log2((_727 * 0.011151382f) + 0.052132703f) * 2.4f)));
        _1111 = (_762 * select(((_729 * 0.011764707f) < 0.04045f), (_729 * 0.00091058103f), exp2(log2((_729 * 0.011151382f) + 0.052132703f) * 2.4f)));
      }
      if (__defer_485_821) {
        _823 = _renderPassKnowledgeNPC;
        bool __defer_821_977 = false;
        if (!(_203 == _823) || ((_203 == _823) && (!((_highLightForVision) >= 0.001f)))) {
          __defer_821_977 = true;
        } else {
          _831 = _bufferSizeAndInvSize.x;
          _832 = _bufferSizeAndInvSize.y;
          _837 = (uint)((_831 * _150) + -0.5f);
          _838 = (uint)((_832 * _151) + -0.5f);
          _840 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_837, _838, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
          _843 = __3__36__0__0__g_gbufferNormal.Load(int3(_837, _838, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
          _861 = (saturate(_843.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
          _862 = (saturate(_843.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
          _863 = (saturate(_843.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
          _865 = rsqrt(dot(float3(_861, _862, _863), float3(_861, _862, _863)));  // [sem: invLength]
          _866 = _865 * _861;
          _867 = _865 * _862;
          _868 = _863 * _865;
          _871 = (((float)((uint)((uint)(((uint)((uint)(_840.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
          _872 = (((float)((uint)((uint)(_840.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
          _875 = (_871 + _872) * 0.5f;
          _876 = (_871 - _872) * 0.5f;
          _880 = (1.0f - abs(_875)) - abs(_876);
          _882 = rsqrt(dot(float3(_875, _876, _880), float3(_875, _876, _880)));  // [sem: invLength]
          _883 = _882 * _875;
          _884 = _882 * _876;
          _885 = _882 * _880;
          _887 = select((_868 >= 0.0f), 1.0f, -1.0f);
          _890 = -0.0f - (1.0f / (_887 + _868));
          _891 = _867 * _890;
          _892 = _891 * _866;
          _893 = _887 * _866;
          _902 = mad(_885, _866, mad(_884, _892, ((((_893 * _866) * _890) + 1.0f) * _883)));
          _906 = mad(_885, _867, mad(_884, (_887 + (_891 * _867)), ((_883 * _887) * _892)));
          _910 = mad(_885, _868, mad(_884, (-0.0f - _867), (-0.0f - (_893 * _883))));
          _912 = rsqrt(dot(float3(_902, _906, _910), float3(_902, _906, _910)));  // [sem: invLength]
          _917 = _viewDir.x;
          _918 = _viewDir.y;
          _919 = _viewDir.z;
          _927 = 1.0f - dot(float3(((_912 * _902) + -0.1f), ((_912 * _906) + -0.1f), ((_912 * _910) + -0.1f)), float3((-0.0f - _917), (-0.0f - _918), (-0.0f - _919)));
          _929 = _time.x;
          _932 = frac((_929 * 2.0f) + _927);
          _933 = _932 * _932;
          _937 = _927 * 10.0f;
          _944 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_173 < (uint)65000), _173, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_937, _937));
          _946 = _944.x * _944.x;
          _952 = _nearFarProj.x;
          _963 = _exposure0.x;
          _965 = 6.0f / max(0.001f, _963);
          _968 = _highLightForVision;
          _1108 = ((saturate((_946 * _946) * 4.0f) * saturate((_933 * _933) * 5.0f)) * saturate(ceil(((_952 / max(1e-07f, _386)) + 0.05f) - (_952 / max(1e-07f, _385)))));
          _1109 = ((_968 * (_965 - _278)) + _278);
          _1110 = ((_968 * ((_965 * 0.6444798f) - _279)) + _279);
          _1111 = (_280 - (_968 * _280));
        }
        if (__defer_821_977) {
          _979 = _renderPassSelfPlayer;
          _980 = (_203 == _979);
          bool __defer_977_991 = false;
          if ((_980) || (or(or((_203 == (_renderPassTest)), (_203 == (_renderPassEnemy))), (_203 == (_renderPassDetectPickedRemoteCatch))))) {
            __defer_977_991 = true;
          } else {
            _1108 = 0.0f;
            _1109 = _278;
            _1110 = _279;
            _1111 = _280;
          }
          if (__defer_977_991) {
            _993 = _characterHighlight;
            bool __defer_991_999 = false;
            if ((_993 > 0.001f) || ((_highLightForVisionRemoteCatch) > 0.001f)) {
              __defer_991_999 = true;
            } else {
              _1108 = 0.0f;
              _1109 = _278;
              _1110 = _279;
              _1111 = _280;
            }
            if (__defer_991_999) {
              bool __defer_999_1007 = false;
              if ((uint)_164 > (uint)10) {
                if ((uint)_164 < (uint)20) {
                  if (_164 == 11) {
                    __defer_999_1007 = true;
                  } else {
                    _1108 = 0.0f;
                    _1109 = _278;
                    _1110 = _279;
                    _1111 = _280;
                  }
                } else {
                  if (!(_164 == 107)) {
                    __defer_999_1007 = true;
                  } else {
                    _1108 = 0.0f;
                    _1109 = _278;
                    _1110 = _279;
                    _1111 = _280;
                  }
                }
              } else {
                __defer_999_1007 = true;
              }
              if (__defer_999_1007) {
                _1009 = _nearFarProj.x;
                _1019 = _387 * 0.025f;
                // [sem: _3__36__0__0__g_sceneColor_sample]
                _1024 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1019 + _150), (_1019 + _151)));
                _1034 = (pow(_1024.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
                _1035 = (pow(_1024.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
                _1036 = (pow(_1024.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
                _1058 = exp2(log2(max(0.0f, (_1034 + -0.8359375f)) / (18.851562f - (_1034 * 18.6875f))) * 6.277395f);
                _1059 = exp2(log2(max(0.0f, (_1035 + -0.8359375f)) / (18.851562f - (_1035 * 18.6875f))) * 6.277395f);
                _1060 = exp2(log2(max(0.0f, (_1036 + -0.8359375f)) / (18.851562f - (_1036 * 18.6875f))) * 6.277395f);
                _1061 = _1058 * 10000.0f;
                _1062 = _1059 * 10000.0f;
                _1063 = _1060 * 10000.0f;
                if (!_980) {
                  _1066 = _renderPassTest;
                  if (!(_203 == _1066)) {
                    _1069 = _renderPassEnemy;
                    _1071 = _1059 * 6000.0f;
                    if (_203 == _1069) {
                      _1077 = _1061;
                      _1078 = _1071;
                      _1079 = (_1060 * 6000.0f);
                      _1080 = 10.0f;
                      _1081 = 1.0f;
                    } else {
                      _1077 = (_1058 * 5000.0f);
                      _1078 = _1071;
                      _1079 = _1063;
                      _1080 = 50.0f;
                      _1081 = 30.0f;
                    }
                  } else {
                    _1077 = _1061;
                    _1078 = _1062;
                    _1079 = _1063;
                    _1080 = 10.0f;
                    _1081 = 1.0f;
                  }
                } else {
                  _1077 = _1061;
                  _1078 = _1062;
                  _1079 = _1063;
                  _1080 = 10.0f;
                  _1081 = 1.0f;
                }
                _1086 = _mainPosition.x;
                _1087 = _mainPosition.y;
                _1088 = _mainPosition.z;
                _1089 = _382 - _1086;
                _1090 = _383 - _1087;
                _1091 = _384 - _1088;
                _1104 = _highLightForVisionRemoteCatch;
                _1108 = (((1.0f - saturate((sqrt(((_1089 * _1089) + (_1090 * _1090)) + (_1091 * _1091)) - _1081) / _1080)) * (1.0f - saturate(ceil(((_1009 / max(1e-07f, _386)) + 0.5f) - (_1009 / max(1e-07f, _385)))))) * max(_1104, _993));
                _1109 = (_1077 * 1.5f);
                _1110 = (_1078 * 1.5f);
                _1111 = (_1079 * 1.5f);
              }
            }
          }
        }
      }
    } else {
      _411 = _mainPosition.x;
      _412 = _mainPosition.y;
      _413 = _mainPosition.z;
      _414 = _382 - _411;
      _415 = _383 - _412;
      _416 = _384 - _413;
      _431 = _detectModeAngle;
      _434 = _detectModeRadius;
      _436 = _detectModePosition.x;
      _437 = _detectModePosition.y;
      _438 = _detectModePosition.z;
      _440 = _detectModeLook.x;
      _441 = _detectModeLook.y;
      _442 = _detectModeLook.z;
      _444 = rsqrt(dot(float3(_440, _441, _442), float3(_440, _441, _442)));  // [sem: invLength]
      _445 = _444 * _440;
      _446 = _444 * _441;
      _447 = _444 * _442;
      _448 = _382 - _436;
      _449 = _383 - _437;
      _450 = _384 - _438;
      _451 = dot(float3(_445, _446, _447), float3(_448, _449, _450));
      _457 = _448 - (_445 * _451);
      _458 = _449 - (_446 * _451);
      _459 = _450 - (_447 * _451);
      _1108 = ((((1.0f - saturate((sqrt(((_414 * _414) + (_415 * _415)) + (_416 * _416)) + -30.0f) * 0.05f)) * saturate((_387 * _387) * 4.0f)) * (1.0f - saturate(sqrt(((_457 * _457) + (_458 * _458)) + (_459 * _459)) / max(0.001f, (tan(_431 * 0.017453292f) * _451))))) * exp2(log2(1.0f - saturate(sqrt(((_448 * _448) + (_449 * _449)) + (_450 * _450)) / _434)) * 10.0f));
      _1109 = _278;
      _1110 = _279;
      _1111 = _280;
    }
  }
  _1113 = _temperatureWarning;
  _1115 = abs(_1113 * 0.01f);
  if (_51) {
    _1119 = _temperatureWarning;
    if (_1119 > 0.0f) {
      _1122 = _73 * TEXCOORD.x;
      _1126 = _time.x;
      _1135 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_173 < (uint)65000), _173, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1122 * 4.25f), ((TEXCOORD.y * 3.0f) - (_1126 * 0.15f))));
      _1142 = _time.x;
      _1147 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_173 < (uint)65000), _173, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1122 * 2.3f), (((TEXCOORD.y * 2.1f) - (_1135.x * 0.1f)) + (_1142 * 0.2f))));
      _1153 = TEXCOORD.x + -0.5f;
      _1154 = abs(_1153);
      _1183 = TEXCOORD.y + -0.5f;
      _1186 = abs((_1153 + ((_1135.y + -0.5f) * 0.01f)) + ((_1147.z + -0.5f) * 0.03f));
      _1187 = abs((_1183 + ((_1135.x + -0.5f) * 0.02f)) + ((_1147.y + -0.5f) * 0.03f));
      _1190 = max((_1186 + -0.5f), 0.0f);
      _1191 = max((_1187 + -0.5f), 0.0f);
      _1198 = 0.5f - min(max((((1.0f - (saturate(_1154 * 2.0f) * 0.39999998f)) * ((_1115 * 0.050000004f) + 0.1f)) * (((((_1135.z * 0.3f) + -0.5f) + (_1147.x * 0.7f)) * 1.1f) + 1.0f)), ((_1115 * 0.017500002f) + 0.035f)), ((_1115 * 0.110000014f) + 0.22000001f));
      _1201 = max((_1186 - _1198), 0.0f);
      _1202 = max((_1187 - _1198), 0.0f);
      _1211 = abs(_1183);
      _1214 = max((_1154 + -0.5f), 0.0f);
      _1215 = max((_1211 + -0.5f), 0.0f);
      _1223 = (0.925f - _1115) * 0.5f;
      _1226 = max((_1154 - _1223), 0.0f);
      _1227 = max((_1211 - _1223), 0.0f);
      _1238 = saturate((TEXCOORD.y + -0.15f) * 1.2500001f);  // [sem: expr_sat]
      _1254 = saturate(_1147.x * _1135.x);  // [sem: expr_sat]
      _1255 = _1115 * 0.2f;
      _1263 = ((saturate(_1115 * 2.0f) * saturate(saturate(sqrt((_1202 * _1202) + (_1201 * _1201)) * 10.0f) - saturate(sqrt((_1191 * _1191) + (_1190 * _1190)) * 10.0f))) * ((_1254 * (1.0f - _1255)) + _1255)) * ((((_1238 * _1238) * (3.0f - (_1238 * 2.0f))) * ((saturate((((_1135.x * 0.25f) + -0.35f) + (_1147.y * 0.75f)) * 1.6f) * 0.5f) + -0.35000002f)) + 1.0f);
      _1267 = _1263 * (_1115 * 0.1f);
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _1275 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_1267 * (0.5f - TEXCOORD.x)) * _1147.x) + TEXCOORD.x), (((_1267 * (0.5f - TEXCOORD.y)) * _1147.y) + TEXCOORD.y)));
      _1285 = (pow(_1275.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1286 = (pow(_1275.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1287 = (pow(_1275.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _1312 = exp2(log2(max(0.0f, (_1285 + -0.8359375f)) / (18.851562f - (_1285 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1313 = exp2(log2(max(0.0f, (_1286 + -0.8359375f)) / (18.851562f - (_1286 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1314 = exp2(log2(max(0.0f, (_1287 + -0.8359375f)) / (18.851562f - (_1287 * 18.6875f))) * 6.277395f) * 10000.0f;
      _1315 = 1.0f - _1263;
      _1322 = ((_1315 * _1315) * _1315) * saturate(((_1254 * _1254) * 2.0f) * _1254);
      _1324 = _exposure0.x;
      _1325 = max(0.001f, _1324);
      _1335 = (((1.0f / _1325) - _1312) * _1322) + _1312;
      _1336 = (((0.6f / _1325) - _1313) * _1322) + _1313;
      _1337 = (((0.3f / _1325) - _1314) * _1322) + _1314;
      _1347 = ((_1115 * _1115) * _1115) * saturate(_1115 + -0.5f);
      _1351 = (((_1263 / _1325) - _1335) * _1347) + _1335;
      _1352 = ((((_1263 * 0.25f) / _1325) - _1336) * _1347) + _1336;
      _1353 = _1337 - (_1337 * _1347);
      _1355 = saturate(_1263 * 2.0f);  // [sem: expr_sat]
      _1469 = (_1355 + _1108);
      _1470 = (lerp(_1109, _1351, _1355));  // [sem: blended]
      _1471 = (lerp(_1110, _1352, _1355));  // [sem: blended]
      _1472 = (lerp(_1111, _1353, _1355));  // [sem: blended]
      // [sem: expr_sat]
      _1473 = saturate(saturate(sqrt((_1227 * _1227) + (_1226 * _1226)) * 10.0f) - saturate(sqrt((_1215 * _1215) + (_1214 * _1214)) * 10.0f));
      _1474 = _1351;
      _1475 = _1352;
      _1476 = _1353;
    } else {
      if (_1119 < 0.0f) {
        _1369 = _73 * TEXCOORD.x;
        _1378 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_173 < (uint)65000), _173, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1369 * 1.5f), (TEXCOORD.y * 1.5f)));
        _1383 = WaveReadLaneFirst(_28);
        // [sem: bindlessParameters_PostProcessUber_CD_load]
        _1390 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1383 < (uint)170000), _1383, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._temperatureWarningTex;
        _1391 = WaveReadLaneFirst(_1390);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
        _1398 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1391 < (uint)65000), _1391, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1369 * 2.0f), _76));
        _1406 = (select(((TEXCOORD.y / (1.0f - TEXCOORD.x)) < 1.0f), (1.0f - _1398.y), _1398.y) + -0.5f) * 0.3f;
        _1408 = (_1378.x + -0.4f) * 0.2f;
        _1415 = _exposure0.x;
        _1416 = max(0.001f, _1415);
        _1417 = ((_1378.w * 1.8809775f) + 0.11902248f) / _1416;
        _1418 = ((_1378.w * 1.3989123f) + 0.6010877f) / _1416;
        _1419 = 2.0f / _1416;
        _1429 = 0.5f - (_1115 * 0.25f);
        _1432 = max((abs(((TEXCOORD.x + -0.5f) + _1408) + _1406) - _1429), 0.0f);
        _1433 = max((abs(((_1406 + _1408) + -0.475f) + (TEXCOORD.y * 0.9f)) - _1429), 0.0f);
        _1455 = (_1115 * (1.0f - TEXCOORD.y)) * saturate((((_1398.y * 4.0f) * saturate(1.0f - ((1.0f - saturate(sqrt((_1433 * _1433) + (_1432 * _1432)) * 6.6666665f)) * 2.0f))) * saturate((_1398.y * _1398.y) * 2.0f)) * saturate(_1378.z * _1378.w));
        _1469 = (_1455 + _1108);
        _1470 = ((_1455 * (_1417 - _1109)) + _1109);  // [sem: blended]
        _1471 = ((_1455 * (_1418 - _1110)) + _1110);  // [sem: blended]
        _1472 = ((_1455 * (_1419 - _1111)) + _1111);  // [sem: blended]
        _1473 = saturate(_1455 * 8.0f);  // [sem: expr_sat]
        _1474 = _1417;
        _1475 = _1418;
        _1476 = _1419;
      } else {
        _1469 = _1108;
        _1470 = _1109;  // [sem: blended]
        _1471 = _1110;  // [sem: blended]
        _1472 = _1111;  // [sem: blended]
        _1473 = 1.0f;  // [sem: expr_sat]
        _1474 = 1.0f;
        _1475 = 1.0f;
        _1476 = 1.0f;
      }
    }
  } else {
    _1469 = _1108;
    _1470 = _1109;  // [sem: blended]
    _1471 = _1110;  // [sem: blended]
    _1472 = _1111;  // [sem: blended]
    _1473 = 1.0f;  // [sem: expr_sat]
    _1474 = 1.0f;
    _1475 = 1.0f;
    _1476 = 1.0f;
  }
  _1478 = _waterExitProgress;
  if (_1478 > 0.0001f) {
    _1481 = saturate(_1478);  // [sem: _1478_sat]
    _1483 = saturate(_1481 * 4.0f);  // [sem: expr_sat]
    _1488 = _73 * TEXCOORD.x;
    _1492 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1499 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1492 < (uint)170000), _1492, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._waterStreakTex;
    _1500 = WaveReadLaneFirst(_1499);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1507 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1500 < (uint)65000), _1500, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_1488, (((1.0f - _1483) * 0.05f) + (TEXCOORD.y * 0.5f))));
    _1513 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1520 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1513 < (uint)170000), _1513, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._waterStreakTex;
    _1521 = WaveReadLaneFirst(_1520);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1528 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1521 < (uint)65000), _1521, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((TEXCOORD.x * 1.25f) + 0.6f), (TEXCOORD.y * 0.8f)));
    // [sem: expr_sat]
    _1542 = saturate(((1.5f - _1483) + (_1507.x * 1.25f)) - (((abs(((TEXCOORD.y + -1.2f) - (_1483 * 1.0999999f)) + (_1528.y * 0.8f)) * 2.0f) + -1.0f) / (2.0f - (_1483 * 1.5f))));
    _1545 = saturate((_1542 + -0.8f) * 5.0f);  // [sem: expr_sat]
    _1548 = sqrt(_1545) * (1.0f - _1545);
    _1557 = saturate(_1507.y + 0.5f) * _1542;
    _1558 = _1557 * -0.015f;
    _1570 = ((saturate((TEXCOORD.y + -0.001f) * 10.0f) * _1542) * saturate((0.999f - TEXCOORD.y) * 10.0f)) * saturate((1.0f - abs((_1483 * 2.0f) + -1.0f)) * 10.0f);
    _1572 = _1557 * 0.02f;
    _1577 = TEXCOORD.x + -0.5f;
    _1578 = TEXCOORD.y + -0.5f;
    _1579 = _73 * _1577;
    _1584 = sqrt((_1579 * _1579) + (_1578 * _1578)) + -0.15f;
    _1586 = saturate(_1584 * 4.0f);  // [sem: expr_sat]
    _1590 = (_1586 * _1586) * (3.0f - (_1586 * 2.0f));
    _1592 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1599 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1592 < (uint)170000), _1592, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._waterDropTex;
    _1600 = WaveReadLaneFirst(_1599);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1607 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1600 < (uint)65000), _1600, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1488 * 2.0f), _76));
    _1618 = _73 * 0.5f;
    _1632 = saturate((_1481 + -0.9f) * 9.999998f);  // [sem: expr_sat]
    // [sem: expr_sat]
    _1641 = saturate(((_1481 + 0.4f) - saturate(saturate(_1584 / max(0.001f, (sqrt((_1618 * _1618) + 0.25f) + -0.15f))) + ((_1607.w + -0.5f) * 0.5f))) * 2.5f);
    // [sem: expr_sat]
    _1651 = saturate(((_1607.z + -0.4f) - ((_1641 * _1641) * (3.0f - (_1641 * 2.0f)))) / (-0.4f - ((1.0f - ((_1632 * _1632) * (3.0f - (_1632 * 2.0f)))) * 0.4f)));
    _1663 = (((_1590 * (1.0f - _1542)) * select((_1607.z < 0.0001f), 0.0f, 1.0f)) * saturate(_1607.w + 0.1f)) * (1.0f - ((_1651 * _1651) * (3.0f - (_1651 * 2.0f))));
    _1664 = _1663 * ((_1607.x * 2.0f) + -0.99607843f);
    _1665 = _1663 * ((_1607.y * 2.0f) + -0.99607843f);
    _1668 = TEXCOORD.x * 10.0f;
    _1669 = floor(_1668);
    _1670 = frac(_1668);
    _1674 = frac(sin(_1669 * 12.9898f) * 43758.547f);
    _1679 = frac(sin((_1669 * 78.233f) + 17.0f) * 43758.547f);
    _1683 = _1679 * 0.1f;
    _1684 = _1674 * 0.19999999f;
    _1687 = _1481 - _1683;
    _1698 = ((1.0f - exp2(log2(1.0f - saturate(_1687 / max(0.001f, ((_1684 + 0.3f) - _1683)))) * 3.0f)) * ((_1674 * 0.14999998f) + 0.3f)) + (_1674 * 0.35f);
    _1706 = saturate(((_1481 + -0.5f) - _1684) / max(0.001f, ((0.45f - _1684) + (_1679 * 0.050000012f))));  // [sem: expr_sat]
    _1710 = (_1674 + 4.0f) * ((_1528.y * 0.2f) + -0.1f);
    _1712 = (_1679 * 0.035f) + 0.035f;
    _1716 = ((_1670 + -0.5f) - _1710) / max(0.001f, _1712);
    _1721 = (TEXCOORD.y - _1698) / max(0.001f, ((_1679 * 0.010000001f) + 0.010000001f));
    _1722 = _1716 * _1716;
    _1725 = sqrt((_1721 * _1721) + _1722);
    _1731 = (TEXCOORD.y - (_1698 * 0.993f)) / max(0.001f, ((_1679 * 0.00875f) + 0.00875f));
    _1734 = sqrt((_1731 * _1731) + _1722);
    _1741 = saturate(((_1734 * _1734) - _1706) / (saturate(_1706 * 1.8f) - _1706));  // [sem: expr_sat]
    _1745 = (_1741 * _1741) * (3.0f - (_1741 * 2.0f));
    _1748 = saturate((_1725 + -0.9f) * 9.999998f);  // [sem: expr_sat]
    _1754 = (1.0f - ((_1748 * _1748) * (3.0f - (_1748 * 2.0f)))) * _1745;
    _1762 = _1698 - TEXCOORD.y;
    _1767 = saturate(_1762 / max(0.001f, ((_1679 * 0.2f) + 0.2f)));  // [sem: expr_sat]
    // [sem: expr_sat]
    _1782 = saturate(((1.0f - saturate(((_1481 + 0.1f) - _1683) / max(0.001f, (((_1679 * 0.24000001f) + 0.85f) - _1683)))) - _1767) * 4.0f);
    // [sem: expr_sat]
    _1788 = saturate((abs((_1670 - _1710) / max(0.001f, ((0.65f - (_1767 * 0.39999998f)) * _1712))) + -0.7f) * 3.3333333f);
    _1803 = saturate(_1687 * 20.0f);  // [sem: expr_sat]
    _1809 = ((_1803 * _1803) * (max(_1754, (((((_1782 * _1782) * (_1745 * select((_1762 < 0.0f), 0.0f, 0.7f))) * (1.0f - (pow(_1767, 0.5f)))) * (3.0f - (_1782 * 2.0f))) * (1.0f - ((_1788 * _1788) * (3.0f - (_1788 * 2.0f)))))) * _1590)) * (3.0f - (_1803 * 2.0f));
    _1814 = max(0.001f, _1725);
    _1818 = (exp2(log2(saturate(_1725)) * 3.0f) * _1754) * _1809;
    _1823 = _1809 * -0.5f;
    _1826 = (((_1818 * (_1716 / _1814)) - _1664) * _1823) - (_1664 * 0.5f);
    _1827 = (((_1818 * (_1721 / _1814)) - _1665) * _1823) - (_1665 * 0.5f);
    // [sem: _3__36__0__0__g_sceneColor_sample]
    _1833 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(TEXCOORD.x, (TEXCOORD.y - (_1570 * (lerp(_1558, 0.15f, _1548))))));
    _1843 = (pow(_1833.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _1844 = (pow(_1833.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _1845 = (pow(_1833.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    // [sem: _3__36__0__0__g_sceneColor_sample]
    _1874 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_1826 + TEXCOORD.x) - (_1826 * _1542)), ((_1827 + TEXCOORD.y) + (((_1570 * (((-0.15f - _1572) * _1548) + _1572)) - _1827) * _1542))));
    _1884 = (pow(_1874.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _1885 = (pow(_1874.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _1886 = (pow(_1874.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _1912 = (exp2(log2(max(0.0f, (_1884 + -0.8359375f)) / (18.851562f - (_1884 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_1843 + -0.8359375f)) / (18.851562f - (_1843 * 18.6875f))) * 6.277395f)) * 5000.0f;
    _1914 = (exp2(log2(max(0.0f, (_1885 + -0.8359375f)) / (18.851562f - (_1885 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_1844 + -0.8359375f)) / (18.851562f - (_1844 * 18.6875f))) * 6.277395f)) * 5000.0f;
    _1916 = (exp2(log2(max(0.0f, (_1886 + -0.8359375f)) / (18.851562f - (_1886 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_1845 + -0.8359375f)) / (18.851562f - (_1845 * 18.6875f))) * 6.277395f)) * 5000.0f;
    _1918 = saturate(max(_1663, _1809));  // [sem: expr_sat]
    _1920 = _temperatureWarning;
    [branch]
    if (_1920 > 0.01f) {
      _1925 = saturate(saturate(_1920 * 0.01f));  // [sem: expr_sat]
      _1926 = TEXCOORD.y + -0.6f;
      _1934 = saturate((_1925 + -0.5f) + sqrt((_1926 * _1926) + (_1577 * _1577))) * _1925;
      _1959 = _1912;
      _1960 = ((1.0f - (_1934 * 0.3f)) * _1914);
      _1961 = ((1.0f - (_1934 * 0.7f)) * _1916);
      _1962 = (_1918 - _1473);
    } else {
      if (_1920 < -0.01f) {
        _1948 = (((1.0f - TEXCOORD.y) * 0.05f) * _1115) * _1473;
        _1959 = (_1912 + (_1948 * _1474));
        _1960 = (_1914 + (_1475 * _1948));
        _1961 = (_1916 + (_1476 * _1948));
        _1962 = (_1918 - saturate(_1473 * 4.0f));
      } else {
        _1959 = _1912;
        _1960 = _1914;
        _1961 = _1916;
        _1962 = _1918;
      }
    }
    _1963 = max(_1542, _1962);
    _1965 = saturate(_1963 * 8.0f);  // [sem: expr_sat]
    _1980 = (_1963 + _1469);
    _1981 = ((_1965 * ((_1959 * 0.85f) - _1470)) + _1470);
    _1982 = ((_1965 * ((_1960 * 0.85f) - _1471)) + _1471);
    _1983 = ((_1965 * ((_1961 * 0.85f) - _1472)) + _1472);
  } else {
    _1980 = _1469;
    _1981 = _1470;
    _1982 = _1471;
    _1983 = _1472;
  }
  _1985 = _electrocutionWarning;
  if (!(_1985 == 0.0f)) {
    _1988 = _73 * TEXCOORD.x;
    _1997 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_173 < (uint)65000), _173, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1988 * 1.5f), (TEXCOORD.y * 1.5f)));
    _2003 = _time.x;
    _2010 = WaveReadLaneFirst(_28);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2017 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2010 < (uint)170000), _2010, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._electrocutionTex;
    _2018 = WaveReadLaneFirst(_2017);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2028 = _exposure0.x;
    _2029 = max(0.001f, _2028);
    _2038 = 0.5f - (_1985 * 0.07f);
    _2041 = max((abs(TEXCOORD.x + -0.5f) - _2038), 0.0f);
    _2042 = max((abs(TEXCOORD.y + -0.5f) - _2038), 0.0f);
    _2050 = _time.x;
    _2057 = 1.0f - abs((frac((_2050 * 2.0f) + _1997.y) * 2.0f) + -1.0f);
    _2060 = (_2057 * _2057) * (saturate(sqrt((_2042 * _2042) + (_2041 * _2041)) / _1997.z) * (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2018 < (uint)65000), _2018, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_1997.x * 0.05f) + (_1988 * 2.0f)), (((_1997.y * 0.05f) + _76) + (_2003 * 0.1f)))))).x));
    _2063 = (pow(_2060, 1.6f));
    _2075 = (_2060 + _1980);
    _2076 = ((_2063 * ((340.0f / _2029) - _1981)) + _1981);
    _2077 = ((_2063 * ((660.0f / _2029) - _1982)) + _1982);
    _2078 = ((_2063 * ((2000.0f / _2029) - _1983)) + _1983);
  } else {
    _2075 = _1980;
    _2076 = _1981;
    _2077 = _1982;
    _2078 = _1983;
  }
  _2080 = (uint)(SV_Position.y);
  _2082 = _etcParams.y;
  if (_2082 == 1.0f) {
    // [sem: _2075_sat]
    _2093 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _2080, 0)))).x) & 127)))) + 0.5f);
  } else {
    _2093 = saturate(_2075);  // [sem: _2075_sat]
  }
  _2095 = _localToneMappingParams.w;
  _2096 = (_2095 > 0.0f);
  if (_2096) {
    _2099 = _exposure0.x;
    _2101 = _userImageAdjust.z;
    _2102 = _2101 * _2099;
    _2125 = _slopeParams.x;
    _2126 = _slopeParams.y;
    _2127 = _slopeParams.z;
    _2129 = _offsetParams.x;
    _2130 = _offsetParams.y;
    _2131 = _offsetParams.z;
    _2133 = _powerParams.x;
    _2134 = _powerParams.y;
    _2135 = _powerParams.z;
    _2151 = exp2(log2(max(0.0f, (((_2102 * max(0.0f, (((_2076 * 1.70505f) - (_2077 * 0.62179f)) - (_2078 * 0.08326f)))) * _2125) + _2129))) * _2133);
    _2152 = exp2(log2(max(0.0f, (((max(0.0f, (((_2077 * 1.1408f) - (_2076 * 0.13026f)) - (_2078 * 0.01055f))) * _2102) * _2126) + _2130))) * _2134);
    _2153 = exp2(log2(max(0.0f, (((max(0.0f, (((_2076 * -0.024f) - (_2077 * 0.12897f)) + (_2078 * 1.15297f))) * _2102) * _2127) + _2131))) * _2135);
    _2154 = _powerParams.w;
    _2155 = dot(float3(_2151, _2152, _2153), float3(0.212671f, 0.71516f, 0.072169f));
    _2162 = ((_2151 - _2155) * _2154) + _2155;
    _2163 = ((_2152 - _2155) * _2154) + _2155;
    _2164 = ((_2153 - _2155) * _2154) + _2155;
    _2183 = min(max(log2(mad(_2164, 0.079223745f, mad(_2163, 0.0784336f, (_2162 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _2184 = min(max(log2(mad(_2164, 0.07916613f, mad(_2163, 0.87846863f, (_2162 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _2185 = min(max(log2(mad(_2164, 0.879143f, mad(_2163, 0.0784336f, (_2162 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _2186 = _2183 * 0.060606062f;
    _2187 = _2184 * 0.060606062f;
    _2188 = _2185 * 0.060606062f;
    _2189 = _2186 * _2186;
    _2190 = _2187 * _2187;
    _2191 = _2188 * _2188;
    _2237 = min(0.0f, (-0.0f - (((_2183 * 0.0072181816f) + ((_2189 * 0.4298f) + (((_2189 * _2189) * ((31.96f - (_2183 * 2.4327273f)) + (_2189 * 15.5f))) - ((_2183 * 0.41624245f) * _2189)))) + -0.00232f)));
    _2238 = min(0.0f, (-0.0f - (((_2184 * 0.0072181816f) + ((_2190 * 0.4298f) + (((_2190 * _2190) * ((31.96f - (_2184 * 2.4327273f)) + (_2190 * 15.5f))) - ((_2184 * 0.41624245f) * _2190)))) + -0.00232f)));
    _2239 = min(0.0f, (-0.0f - (((_2185 * 0.0072181816f) + ((_2191 * 0.4298f) + (((_2191 * _2191) * ((31.96f - (_2185 * 2.4327273f)) + (_2191 * 15.5f))) - ((_2185 * 0.41624245f) * _2191)))) + -0.00232f)));
    _2240 = -0.0f - _2237;
    _2241 = -0.0f - _2238;
    _2242 = -0.0f - _2239;
    _2243 = dot(float3(_2240, _2241, _2242), float3(0.2126f, 0.7152f, 0.0722f));
    _2245 = _exposure2.x;
    _2247 = _nightToneParm;
    if (_2247 == 1) {
      _2251 = _time.w;
      _2260 = exp2(exp2(log2(abs((_2251 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _2261 = -0.79999995f / _2260;
      _2262 = -1.2f / _2260;
      _2263 = 0.20000005f / _2260;
      _2269 = saturate((_2245 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _2272 = saturate((_2245 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _2279 = (_2261 + 1.4f) + (_2272 * (-0.39999998f - _2261));
      _2280 = (_2262 + 1.6f) + (_2272 * (-0.6f - _2262));
      _2281 = (_2263 + 0.9f) + (_2272 * (0.5f - _2263));
      _2298 = (lerp(_2280, 1.2f, _2269));  // [sem: blended]
      _2299 = (lerp(_2279, 1.0f, _2269));  // [sem: blended]
      _2300 = (lerp(_2281, 1.4f, _2269));  // [sem: blended]
    } else {
      _2298 = ((saturate((_2245 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _2299 = 1.0f;  // [sem: blended]
      _2300 = 1.4f;  // [sem: blended]
    }
    _2310 = 1.0f - _2298;
    _2335 = ((exp2(log2(((saturate((_2237 * _2237) * _2240) * _2310) + _2298) * _2240) * _2299) - _2243) * _2300) + _2243;
    _2336 = ((exp2(log2(((saturate((_2238 * _2238) * _2241) * _2310) + _2298) * _2241) * _2299) - _2243) * _2300) + _2243;
    _2337 = ((exp2(log2(((saturate((_2239 * _2239) * _2242) * _2310) + _2298) * _2242) * _2299) - _2243) * _2300) + _2243;
    _2356 = saturate(exp2(log2(mad(_2337, -0.09902974f, mad(_2336, -0.09802088f, (_2335 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _2357 = saturate(exp2(log2(mad(_2337, -0.098961174f, mad(_2336, 1.1519032f, (_2335 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _2358 = saturate(exp2(log2(mad(_2337, 1.1510737f, mad(_2336, -0.09804345f, (_2335 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _2359 = _etcParams.z;
    if (_2359 == 0.0f) {
      _2362 = _etcParams.w;
      _2364 = 1.0f - abs(_2362);
      _2368 = saturate(_2362);  // [sem: _2362_sat]
      _2369 = (_2364 * _2356) + _2368;
      _2370 = (_2364 * _2357) + _2368;
      _2371 = (_2364 * _2358) + _2368;
      _2373 = _colorGradingParams.w;
      if (_2373 > 0.0f) {
        _2376 = saturate(_2373);  // [sem: _2373_sat]
        _2393 = (((max(0.0f, (1.0f - _2369)) - _2369) * _2376) + _2369);
        _2394 = (((max(0.0f, (1.0f - _2370)) - _2370) * _2376) + _2370);
        _2395 = (((max(0.0f, (1.0f - _2371)) - _2371) * _2376) + _2371);
      } else {
        _2393 = _2369;
        _2394 = _2370;
        _2395 = _2371;
      }
      _2396 = _userImageAdjust.x;
      _2397 = _userImageAdjust.y;
      _2401 = _2397 + 1.0f;
      _2405 = _2396 + 0.5f;
      _2406 = ((_2393 + -0.5f) * _2401) + _2405;
      _2407 = ((_2394 + -0.5f) * _2401) + _2405;
      _2408 = ((_2395 + -0.5f) * _2401) + _2405;
      _2410 = _colorBlind0.x;
      _2411 = _colorBlind0.y;
      _2412 = _colorBlind0.z;
      _2414 = _colorBlind1.x;
      _2415 = _colorBlind1.y;
      _2416 = _colorBlind1.z;
      _2418 = _colorBlind2.x;
      _2419 = _colorBlind2.y;
      _2420 = _colorBlind2.z;
      _2433 = _userImageAdjust.w;
      _2438 = 2.2f / ((min(max(_2433, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _2449 = exp2(log2(saturate(mad(_2412, _2408, mad(_2411, _2407, (_2410 * _2406))))) * _2438);
      _2450 = exp2(log2(saturate(mad(_2416, _2408, mad(_2415, _2407, (_2414 * _2406))))) * _2438);
      _2451 = exp2(log2(saturate(mad(_2420, _2408, mad(_2419, _2407, (_2418 * _2406))))) * _2438);
    } else {
      _2449 = _2356;
      _2450 = _2357;
      _2451 = _2358;
    }
  } else {
    _2449 = _2076;
    _2450 = _2077;
    _2451 = _2078;
  }
  if (_2082 > 1.0f) {
    _2457 = abs(_75);
    _2458 = abs(_76 + -1.0f);
    _2462 = saturate(1.0f - (dot(float2(_2457, _2458), float2(_2457, _2458)) * saturate(_2082 + -1.0f)));  // [sem: expr_sat]
    _2467 = (_2462 * _2449);
    _2468 = (_2462 * _2450);
    _2469 = (_2462 * _2451);
  } else {
    _2467 = _2449;
    _2468 = _2450;
    _2469 = _2451;
  }
  _2470 = _etcParams.z;
  if (and(_2096, (_2470 > 0.0f))) {
    _2499 = select((_2467 <= 0.0031308f), (_2467 * 12.92f), (((pow(_2467, 0.41666666f)) * 1.055f) + -0.055f));
    _2500 = select((_2468 <= 0.0031308f), (_2468 * 12.92f), (((pow(_2468, 0.41666666f)) * 1.055f) + -0.055f));
    _2501 = select((_2469 <= 0.0031308f), (_2469 * 12.92f), (((pow(_2469, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _2499 = _2467;
    _2500 = _2468;
    _2501 = _2469;
  }
  if (!(!(_2082 >= 1.0f))) {
    _2505 = _viewDir.w;
    _2506 = (float)((uint)((uint)(_2080)));
    if (!(_2506 < _2505)) {
      _2510 = _screenSizeAndInvSize.y;
      if (!(_2506 >= (_2510 - _2505))) {
        _2515 = _2499;
        _2516 = _2500;
        _2517 = _2501;
      } else {
        _2515 = 0.0f;
        _2516 = 0.0f;
        _2517 = 0.0f;
      }
    } else {
      _2515 = 0.0f;
      _2516 = 0.0f;
      _2517 = 0.0f;
    }
  } else {
    _2515 = _2499;
    _2516 = _2500;
    _2517 = _2501;
  }
  _2527 = exp2(log2(_2515 * 0.0001f) * 0.15930176f);
  _2528 = exp2(log2(_2516 * 0.0001f) * 0.15930176f);
  _2529 = exp2(log2(_2517 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_2527 * 18.6875f) + 1.0f)) * ((_2527 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_2528 * 18.6875f) + 1.0f)) * ((_2528 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_2529 * 18.6875f) + 1.0f)) * ((_2529 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _2093;
  return SV_Target;
}
