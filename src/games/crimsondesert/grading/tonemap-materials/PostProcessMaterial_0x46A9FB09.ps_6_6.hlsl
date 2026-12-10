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

Texture2D<float4> __3__36__0__0__g_noiseTex : register(t128, space36);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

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

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointWrap : register(s8, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _32;
  float _34;
  float _35;
  float _36;
  float _38;
  float _40;
  int _42;
  float _49;
  float _50;
  int _51;
  float _58;
  float _59;
  int _60;
  float _67;
  float _68;
  int _69;
  float _76;
  float _77;
  int _79;
  float _81;
  int _82;
  float _89;
  float _90;
  int _92;
  float _94;
  int _95;
  float _102;
  float _103;
  int _105;
  float _107;
  int _108;
  float _115;
  float _116;
  int _118;
  float _120;
  int _121;
  float _128;
  float _129;
  int _130;
  float _137;
  float _138;
  int _139;
  float _146;
  float _147;
  float _174;
  float _213;
  float _214;
  float _217;
  float _218;
  float _239;
  float _240;
  float _353;
  float _354;
  float _355;
  float _409;
  float _410;
  float _411;
  float _446;
  float _531;
  float _532;
  float _533;
  float _610;
  float _611;
  float _612;
  float _699;
  float _700;
  float _701;
  float _763;
  float _764;
  float _765;
  float _766;
  float _767;
  float _768;
  float _838;
  float _839;
  float _840;
  float _898;
  float _899;
  float _1137;
  float _1138;
  float _1139;
  float _1172;
  float _1173;
  float _1174;
  int _1175;
  float _1352;
  float _1353;
  float _1354;
  float _1453;
  float _1454;
  float _1455;
  float _1495;
  float _1496;
  float _1497;
  float _1706;
  float _1707;
  float _1708;
  float _1843;
  float _1844;
  float _1845;
  float _1907;
  float _1908;
  float _1909;
  float _1910;
  float _1911;
  float _1912;
  float _2111;
  float _2198;
  float _2199;
  float _2200;
  float _2322;
  float _2323;
  float _2324;
  float _2443;
  float _2444;
  float _2445;
  float _2563;
  float _2564;
  float _2565;
  float _2626;
  float _2627;
  float _2628;
  bool _2982;
  bool _2999;
  float _3082;
  float _3083;
  float _3084;
  float _3085;
  float _3218;
  float _3219;
  float _3220;
  float _3250;
  float _3251;
  float _3252;
  float _3395;
  float _3396;
  float _3397;
  float _3411;
  float _3616;
  float _3617;
  float _3618;
  float _3711;
  float _3712;
  float _3713;
  float _3767;
  float _3768;
  float _3769;
  float _3788;
  float _3789;
  float _3790;
  float _3820;
  float _3821;
  float _3822;
  float _3836;
  float _3837;
  float _3838;
  float _153;
  float _156;
  float _158;
  float _161;
  float _162;
  float _163;
  float _164;
  float _166;
  float _178;
  float _183;
  float _187;
  float _196;
  float _202;
  float _207;
  int _219;
  float _226;
  float _227;
  float4 _243;
  float _253;
  float _254;
  float _255;
  float _277;
  float _278;
  float _279;
  float _280;
  float _281;
  float _282;
  int _283;
  int _290;
  int _291;
  float _293;
  float4 _303;
  float _314;
  float _315;
  float _316;
  float _345;
  float _356;
  float _366;
  float4 _378;
  float _387;
  float _388;
  float _398;
  float _401;
  int _412;
  float _419;
  float _420;
  int _425;
  float _432;
  float _433;
  int _436;
  float _443;
  float _444;
  float _454;
  float4 _478;
  int _483;
  float _490;
  float _491;
  bool _493;
  bool _494;
  int _496;
  float _503;
  float _504;
  float _514;
  float _515;
  float _526;
  float _548;
  float _549;
  float _558;
  float _559;
  float _561;
  float _571;
  float _585;
  float _599;
  int _617;
  float _624;
  float _625;
  float _626;
  float _627;
  float _628;
  float _629;
  float _638;
  float _639;
  float _641;
  float _651;
  float _665;
  float _679;
  int _702;
  float _709;
  float _710;
  int _711;
  float _718;
  float _719;
  int _720;
  float _727;
  float _728;
  int _729;
  float _736;
  float _737;
  int _738;
  float _745;
  float _746;
  float _751;
  bool _769;
  float _773;
  float _774;
  float _775;
  float _777;
  float _782;
  float _784;
  float _786;
  float _788;
  float _789;
  float _790;
  float _794;
  float _799;
  float _809;
  float _810;
  float _818;
  float _825;
  float _826;
  float _827;
  float _842;
  float _844;
  float _849;
  float _853;
  uint2 _857;
  uint _872;
  int _874;
  float _882;
  float _883;
  float _885;
  float _886;
  float _887;
  float _901;
  float _902;
  float _903;
  float _904;
  float _906;
  float4 _912;
  float _923;
  float _924;
  float _925;
  float _950;
  float _951;
  float _952;
  int _954;
  float _958;
  int _961;
  float _968;
  float _969;
  float _970;
  int _975;
  int _979;
  float _983;
  float _984;
  float _996;
  int _1010;
  int _1013;
  float _1020;
  float _1021;
  float _1025;
  float _1027;
  int _1031;
  int _1038;
  int _1039;
  float _1042;
  float _1045;
  float _1047;
  float _1079;
  float _1080;
  int _1092;
  bool _1093;
  int _1096;
  int _1098;
  int _1103;
  float _1107;
  float _1111;
  float _1115;
  float _1116;
  float _1117;
  float _1123;
  float _1124;
  float _1125;
  int _1128;
  int _1131;
  bool _1132;
  float _1144;
  float _1146;
  float _1177;
  float _1181;
  int _1184;
  int _1191;
  int _1192;
  float _1195;
  float _1198;
  float _1200;
  float _1232;
  float _1233;
  float _1238;
  float _1240;
  float _1241;
  float _1243;
  float _1249;
  float _1251;
  float _1252;
  float _1254;
  float _1255;
  float _1256;
  float _1258;
  float _1259;
  float _1260;
  float _1262;
  float _1263;
  float _1264;
  float _1266;
  float _1267;
  float _1268;
  float _1280;
  float _1284;
  float _1285;
  float _1286;
  float _1287;
  float _1291;
  float _1298;
  float _1300;
  float _1307;
  float _1311;
  float _1314;
  float _1315;
  float _1318;
  float _1322;
  float _1324;
  float _1325;
  float _1341;
  float _1356;
  float _1360;
  float4 _1366;
  float _1377;
  float _1378;
  float _1379;
  float _1404;
  float _1405;
  float _1406;
  float _1408;
  float _1411;
  float _1412;
  float _1413;
  float _1421;
  float _1426;
  float _1427;
  float _1442;
  float _1456;
  float _1457;
  float _1461;
  float _1462;
  float _1466;
  float _1467;
  float _1475;
  float _1482;
  float _1483;
  float _1484;
  float _1499;
  float _1504;
  float _1505;
  float _1510;
  float _1514;
  float _1516;
  bool _1519;
  bool _1520;
  bool _1521;
  bool _1522;
  float _1534;
  float4 _1545;
  float _1550;
  float _1554;
  float _1556;
  float _1560;
  float _1563;
  float _1570;
  float _1572;
  float _1575;
  int _1576;
  int _1583;
  int _1584;
  int _1593;
  int _1600;
  int _1601;
  float _1604;
  float _1607;
  float _1609;
  float _1617;
  float _1620;
  float _1623;
  float _1626;
  float _1648;
  float _1649;
  float _1650;
  float _1652;
  float _1653;
  float _1658;
  float _1661;
  float _1662;
  float _1681;
  float _1682;
  float _1683;
  float _1690;
  float _1691;
  float _1692;
  float _1710;
  float _1714;
  float _1728;
  float _1729;
  float _1740;
  int _1743;
  int _1750;
  int _1751;
  float _1765;
  float _1768;
  float _1769;
  float _1777;
  float _1781;
  float _1793;
  float _1796;
  float _1797;
  int _1803;
  bool _1805;
  float _1807;
  float _1814;
  float _1816;
  float _1818;
  float _1822;
  float _1823;
  float _1830;
  float _1831;
  float _1832;
  int _1846;
  float _1853;
  float _1854;
  float _1855;
  float _1856;
  float _1857;
  float _1858;
  int _1859;
  float _1866;
  float _1867;
  float _1868;
  float _1869;
  float _1870;
  float _1871;
  int _1872;
  float _1879;
  float _1880;
  int _1882;
  bool _1885;
  bool _1892;
  float _1893;
  bool _1901;
  float _1902;
  float _1913;
  float _1914;
  float _1915;
  float _1919;
  float _1921;
  float _1923;
  float _1928;
  int _1933;
  float _1940;
  float _1941;
  float _1945;
  float _1952;
  float _1953;
  float _1954;
  int _1955;
  float _1962;
  float _1963;
  float _1965;
  float _1966;
  float _1976;
  float _1977;
  float _1978;
  int _1979;
  float _1986;
  float _1987;
  int _1990;
  float _1997;
  float _1998;
  float _1999;
  float _2000;
  int _2003;
  float _2010;
  float _2011;
  float _2012;
  float _2013;
  int _2016;
  int _2023;
  int _2024;
  int _2033;
  float _2040;
  float _2041;
  int _2042;
  float _2049;
  float _2050;
  float _2056;
  float _2059;
  float _2060;
  float _2069;
  int _2070;
  float _2077;
  float _2078;
  int _2081;
  float _2088;
  float _2089;
  float _2090;
  float _2091;
  float _2093;
  int _2099;
  float _2106;
  float _2107;
  int _2113;
  float _2120;
  float _2121;
  float _2127;
  int _2128;
  int _2135;
  int _2136;
  float _2139;
  float _2142;
  float _2144;
  float _2169;
  int _2173;
  bool _2176;
  float _2177;
  float _2182;
  float _2184;
  float _2203;
  float _2204;
  int _2209;
  float _2216;
  float _2217;
  int _2223;
  float _2230;
  float _2231;
  float _2236;
  float _2241;
  float _2248;
  float _2249;
  float _2250;
  int _2251;
  int _2258;
  int _2259;
  float _2262;
  float _2265;
  float _2267;
  float _2292;
  int _2296;
  bool _2299;
  float _2300;
  float _2306;
  float _2307;
  float _2314;
  float _2327;
  float _2328;
  int _2333;
  float _2340;
  float _2341;
  int _2346;
  float _2353;
  float _2354;
  float _2359;
  float _2362;
  float _2369;
  float _2370;
  float _2371;
  int _2372;
  int _2379;
  int _2380;
  float _2383;
  float _2386;
  float _2388;
  float _2413;
  int _2417;
  bool _2420;
  float _2421;
  float _2427;
  float _2428;
  float _2435;
  float _2448;
  float _2449;
  int _2454;
  float _2461;
  float _2462;
  int _2466;
  float _2473;
  float _2474;
  float _2479;
  float _2482;
  float _2489;
  float _2490;
  float _2491;
  int _2492;
  int _2499;
  int _2500;
  float _2503;
  float _2506;
  float _2508;
  float _2533;
  int _2537;
  bool _2540;
  float _2541;
  float _2547;
  float _2548;
  float _2555;
  float _2567;
  float _2570;
  float _2571;
  float _2572;
  float _2580;
  float _2588;
  float _2596;
  float _2599;
  float _2602;
  float _2609;
  float _2610;
  float _2611;
  float _2613;
  float _2615;
  float _2630;
  int _2633;
  int _2640;
  int _2641;
  float _2644;
  float _2647;
  float _2649;
  float _2678;
  float _2679;
  float _2680;
  float _2681;
  float _2682;
  int _2683;
  int _2690;
  int _2691;
  float _2693;
  float4 _2702;
  float _2709;
  float _2712;
  float _2714;
  float _2715;
  float _2717;
  float _2718;
  float _2719;
  float _2720;
  float _2722;
  float _2723;
  float _2724;
  float _2725;
  float _2727;
  float _2728;
  float _2729;
  float _2730;
  float _2732;
  float _2733;
  float _2734;
  float _2735;
  float _2751;
  float _2756;
  float _2757;
  uint _2762;
  uint _2763;
  uint4 _2765;
  float4 _2768;
  float _2786;
  float _2787;
  float _2788;
  float _2790;
  float _2791;
  float _2792;
  float _2793;
  float _2796;
  float _2797;
  float _2800;
  float _2801;
  float _2805;
  float _2807;
  float _2808;
  float _2809;
  float _2810;
  float _2812;
  float _2815;
  float _2816;
  float _2817;
  float _2818;
  float _2827;
  float _2831;
  float _2835;
  float _2837;
  float _2839;
  float _2840;
  float _2842;
  float _2843;
  float _2846;
  float _2847;
  float4 _2854;
  float _2857;
  float _2866;
  float _2869;
  float _2870;
  float _2875;
  float _2877;
  float _2882;
  float _2885;
  float _2886;
  float _2891;
  float _2893;
  float _2895;
  float _2901;
  float _2911;
  float _2914;
  float _2916;
  bool _2919;
  bool _2920;
  bool _2921;
  bool _2922;
  float _2930;
  float _2934;
  float4 _2947;
  float _2950;
  float _2951;
  float _2964;
  int _2975;
  int _2979;
  bool _2983;
  bool _2985;
  int _2987;
  int _2990;
  int _2996;
  float _3001;
  float _3008;
  float _3009;
  float _3010;
  bool _3011;
  float _3018;
  float4 _3022;
  float _3032;
  float _3033;
  float _3034;
  float _3072;
  float _3086;
  float _3093;
  float _3094;
  float _3095;
  float _3097;
  float _3103;
  float _3110;
  float _3111;
  float _3112;
  int _3113;
  int _3120;
  int _3121;
  float _3124;
  float _3127;
  float _3129;
  float _3154;
  float _3155;
  float _3156;
  float _3160;
  float _3162;
  float _3164;
  float _3169;
  float _3175;
  float _3182;
  float _3183;
  float _3184;
  float _3187;
  float _3188;
  float _3189;
  float _3198;
  float _3203;
  float _3207;
  float _3221;
  float _3223;
  float _3225;
  float _3232;
  float _3233;
  float _3234;
  float _3239;
  float _3254;
  float _3255;
  float _3256;
  float _3257;
  float _3262;
  float _3263;
  float _3264;
  float _3265;
  int _3270;
  bool _3272;
  float _3277;
  float _3278;
  float _3286;
  float4 _3295;
  float _3298;
  float _3299;
  float _3309;
  float _3312;
  float _3313;
  int _3324;
  int _3331;
  int _3332;
  float4 _3339;
  bool _3344;
  bool _3346;
  bool _3350;
  bool _3358;
  float _3369;
  float _3370;
  float _3371;
  float _3372;
  float _3375;
  float _3376;
  float _3377;
  float _3378;
  float _3382;
  float _3384;
  uint _3398;
  float _3400;
  float _3413;
  bool _3414;
  float _3417;
  float _3419;
  float _3420;
  float _3443;
  float _3444;
  float _3445;
  float _3447;
  float _3448;
  float _3449;
  float _3451;
  float _3452;
  float _3453;
  float _3469;
  float _3470;
  float _3471;
  float _3472;
  float _3473;
  float _3480;
  float _3481;
  float _3482;
  float _3501;
  float _3502;
  float _3503;
  float _3504;
  float _3505;
  float _3506;
  float _3507;
  float _3508;
  float _3509;
  float _3555;
  float _3556;
  float _3557;
  float _3558;
  float _3559;
  float _3560;
  float _3561;
  float _3563;
  int _3565;
  float _3569;
  float _3578;
  float _3579;
  float _3580;
  float _3581;
  float _3587;
  float _3590;
  float _3597;
  float _3598;
  float _3599;
  float _3628;
  float _3653;
  float _3654;
  float _3655;
  float _3674;
  float _3675;
  float _3676;
  float _3677;
  float _3680;
  float _3682;
  float _3686;
  float _3687;
  float _3688;
  float _3689;
  float _3691;
  float _3694;
  float _3714;
  float _3715;
  float _3719;
  float _3723;
  float _3724;
  float _3725;
  float _3726;
  float _3728;
  float _3729;
  float _3730;
  float _3732;
  float _3733;
  float _3734;
  float _3736;
  float _3737;
  float _3738;
  float _3751;
  float _3756;
  float _3778;
  float _3779;
  float _3783;
  float _3791;
  float _3826;
  float _3827;
  float _3831;
  float _3848;
  float _3849;
  float _3850;
  _32 = _materialIndex;
  _34 = _srcTargetSizeAndInv.x;
  _35 = _srcTargetSizeAndInv.y;
  _36 = _34 / _35;
  _38 = _srcTargetSizeAndInv.x;
  _40 = _srcTargetSizeAndInv.y;
  _42 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _49 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_42 < (uint)170000), _42, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteRatio1;
  _50 = WaveReadLaneFirst(_49);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _51 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _58 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_51 < (uint)170000), _51, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteRatio2;
  _59 = WaveReadLaneFirst(_58);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _60 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _67 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_60 < (uint)170000), _60, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteRatio3;
  _68 = WaveReadLaneFirst(_67);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _69 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _76 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_69 < (uint)170000), _69, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteChromaticShift1;
  _77 = WaveReadLaneFirst(_76);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _79 = _enableChromaticAberration;
  _81 = ((float)((uint)((uint)(_79)))) * _77;
  _82 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _89 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_82 < (uint)170000), _82, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteChromaticShift2;
  _90 = WaveReadLaneFirst(_89);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _92 = _enableChromaticAberration;
  _94 = ((float)((uint)((uint)(_92)))) * _90;
  _95 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _102 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_95 < (uint)170000), _95, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteChromaticShift3;
  _103 = WaveReadLaneFirst(_102);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _105 = _enableChromaticAberration;
  _107 = ((float)((uint)((uint)(_105)))) * _103;
  _108 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _115 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_108 < (uint)170000), _108, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._chromaticAberrationRatio;
  _116 = WaveReadLaneFirst(_115);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _118 = _enableChromaticAberration;
  _120 = ((float)((uint)((uint)(_118)))) * _116;
  _121 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _128 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_121 < (uint)170000), _121, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._chromaticAberrationShiftValue;
  _129 = WaveReadLaneFirst(_128);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _130 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _137 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_130 < (uint)170000), _130, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._isBloodEffect;
  _138 = WaveReadLaneFirst(_137);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _139 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _146 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_139 < (uint)170000), _139, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._fishEyeMaxPower;
  _147 = WaveReadLaneFirst(_146);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  bool __defer_0_155 = false;
  [branch]
  if ((or((_147 > 0.001f), (_147 < -0.001f))) || ((_followLearning) > 0.001f)) {
    __defer_0_155 = true;
  } else {
    _217 = TEXCOORD.x;
    _218 = TEXCOORD.y;
  }
  if (__defer_0_155) {
    _156 = 0.5f / _36;
    _158 = _srcTargetSizeAndInv.x;
    _161 = ((_38 * TEXCOORD.x) / _158) + -0.5f;
    _162 = ((_40 * TEXCOORD.y) / _158) - _156;
    _163 = dot(float2(_161, _162), float2(_161, _162));
    _164 = sqrt(_163);
    _166 = _followLearning;
    if (_166 > 0.001f) {
      _174 = ((pow(_166, 0.25f)) * 1.5f);
    } else {
      _174 = _147;
    }
    if (_174 > 0.0f) {
      _178 = sqrt(dot(float2(0.5f, _156), float2(0.5f, _156)));
      _183 = tan(_174 * _164) * (rsqrt(_163) * _178);
      _187 = tan(_178 * _174);
      _213 = (((_183 * _161) / _187) + 0.5f);
      _214 = (((_183 * _162) / _187) + _156);
    } else {
      if (_174 < 0.0f) {
        _196 = select((_36 < 1.0f), 0.5f, _156);
        _202 = atan((_174 * _164) * -10.0f) * (rsqrt(_163) * _196);
        _207 = atan((_174 * -10.0f) * _196);
        _213 = (((_202 * _161) / _207) + 0.5f);
        _214 = (((_202 * _162) / _207) + _156);
      } else {
        _213 = 0.0f;
        _214 = 0.0f;
      }
    }
    _217 = _213;
    _218 = (_214 * _36);
  }
  _219 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _226 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_219 < (uint)170000), _219, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._uiQuickSlotEffect;
  _227 = WaveReadLaneFirst(_226);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  if (!(!(_227 >= 0.001f))) {
    _239 = ((_227 * (0.03f - (_217 * 0.060000002f))) + _217);
    _240 = ((_227 * (0.03f - (_218 * 0.060000002f))) + _218);
  } else {
    _239 = _217;
    _240 = _218;
  }
  _243 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(_239, _240));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _253 = (pow(_243.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _254 = (pow(_243.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _255 = (pow(_243.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _277 = exp2(log2(max(0.0f, (_253 + -0.8359375f)) / (18.851562f - (_253 * 18.6875f))) * 6.277395f);
  _278 = exp2(log2(max(0.0f, (_254 + -0.8359375f)) / (18.851562f - (_254 * 18.6875f))) * 6.277395f);
  _279 = exp2(log2(max(0.0f, (_255 + -0.8359375f)) / (18.851562f - (_255 * 18.6875f))) * 6.277395f);
  _280 = _277 * 10000.0f;
  _281 = _278 * 10000.0f;
  _282 = _279 * 10000.0f;
  _283 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _290 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_283 < (uint)170000), _283, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._noiseTex;
  _291 = WaveReadLaneFirst(_290);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _293 = _waterExitProgress;
  [branch]
  if (_293 > 0.0001f) {
    _303 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_239, _240));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _314 = (pow(_303.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _315 = (pow(_303.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _316 = (pow(_303.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _345 = ((1.0f - saturate((saturate(_293) + -0.98f) * 50.0f)) * 10000.0f) * _303.w;
    _353 = (((exp2(log2(max(0.0f, (_314 + -0.8359375f)) / (18.851562f - (_314 * 18.6875f))) * 6.277395f) - _277) * _345) + _280);
    _354 = (((exp2(log2(max(0.0f, (_315 + -0.8359375f)) / (18.851562f - (_315 * 18.6875f))) * 6.277395f) - _278) * _345) + _281);
    _355 = (((exp2(log2(max(0.0f, (_316 + -0.8359375f)) / (18.851562f - (_316 * 18.6875f))) * 6.277395f) - _279) * _345) + _282);
  } else {
    _353 = _280;
    _354 = _281;
    _355 = _282;
  }
  _356 = _fleeCount;
  [branch]
  if (!(!(_356 >= 0.001f))) {
    _366 = _time.x;
    _378 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_291 < (uint)65000), _291, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((TEXCOORD.x * 4.0f), ((((_356 * 0.001f) + -0.1f) + ((TEXCOORD.y / _36) * 4.0f)) + (_366 * 0.02f))));
    _387 = (TEXCOORD.x + -0.5f) + ((_378.x + -0.5f) * 0.15f);
    _388 = (TEXCOORD.y + -0.5f) + ((_378.y + -0.5f) * 0.15f);
    _398 = _fleeCount;
    // [sem: expr_sat]
    _401 = saturate(_398 * 0.2f) * saturate((((_356 * 0.005f) + -0.6f) + sqrt((_387 * _387) + (_388 * _388))) / ((_356 * 0.004f) + 0.1f));
    _409 = (_353 - (_401 * _353));
    _410 = (_354 - (_401 * _354));
    _411 = (_355 - (_401 * _355));
  } else {
    _409 = _353;
    _410 = _354;
    _411 = _355;
  }
  _412 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _419 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_412 < (uint)170000), _412, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._uiMainMenuEffect;
  _420 = WaveReadLaneFirst(_419);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  if (or((_227 >= 0.001f), (_420 >= 0.001f))) {
    _425 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _432 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_425 < (uint)170000), _425, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._uiMainMenuEffect;
    _433 = WaveReadLaneFirst(_432);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    if (_433 > _227) {
      _436 = WaveReadLaneFirst(_32);
      // [sem: bindlessParameters_PostProcessUber_CD_load]
      _443 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_436 < (uint)170000), _436, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._uiMainMenuEffect;
      _444 = WaveReadLaneFirst(_443);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
      _446 = _444;
    } else {
      _446 = _227;
    }
    _454 = _446 * 0.5f;
    _478 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_291 < (uint)65000), _291, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((TEXCOORD.x * 2.0f) * _36), (TEXCOORD.y * 2.0f)));
    _483 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _490 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_483 < (uint)170000), _483, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._uiMainMenuEffect;
    _491 = WaveReadLaneFirst(_490);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _493 = (_227 < 0.001f);
    _494 = and(_493, (_491 >= 0.001f));
    _496 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _503 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_496 < (uint)170000), _496, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._uiMainMenuEffect;
    _504 = WaveReadLaneFirst(_503);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _514 = (TEXCOORD.y - select(_494, 0.55f, 0.5f)) - ((_478.y + -0.5f) * 0.05f);
    _515 = ((TEXCOORD.x - ((_478.x + -0.5f) * 0.05f)) + select(_494, -0.42f, -0.5f)) * _36;
    _526 = ((_446 * -0.9f) * (1.0f - saturate((select(and(_493, (_504 >= 0.001f)), 0.35f, 0.4f) - sqrt((_515 * _515) + (_514 * _514))) * 1.4285715f))) + 1.0f;
    _531 = (_526 * ((_454 * (((_410 * 0.75f) - (_409 * 0.607f)) + (_411 * 0.189f))) + _409));
    _532 = (_526 * ((_454 * (((_409 * 0.349f) - (_410 * 0.314f)) + (_411 * 0.168f))) + _410));
    _533 = (_526 * ((_454 * (((_409 * 0.272f) + (_410 * 0.534f)) - (_411 * 0.869f))) + _411));
  } else {
    _531 = _409;
    _532 = _410;
    _533 = _411;
  }
  if ((and((_50 >= 0.001f), (_81 >= 0.001f))) || (and((_59 >= 0.001f), (_94 >= 0.001f))) || (and((_68 >= 0.001f), (_107 >= 0.001f)))) {
    _548 = _239 + -0.5f;
    _549 = _240 + -0.5f;
    // [sem: invLength]
    _558 = rsqrt(dot(float2(_548, _549), float2(_548, _549))) * ((max(max(_81, _94), _107) * 0.01f) * sqrt((_549 * _549) + (_548 * _548)));
    _559 = _558 * _548;
    _561 = _558 * _549;
    _571 = exp2(log2(((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_239 - _559), (_240 - _561))))).x) * 0.012683313f);
    _585 = exp2(log2(((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_239, _240)))).y) * 0.012683313f);
    _599 = exp2(log2(((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_559 + _239), (_561 + _240))))).z) * 0.012683313f);
    _610 = (exp2(log2(max(0.0f, (_571 + -0.8359375f)) / (18.851562f - (_571 * 18.6875f))) * 6.277395f) * 10000.0f);
    _611 = (exp2(log2(max(0.0f, (_585 + -0.8359375f)) / (18.851562f - (_585 * 18.6875f))) * 6.277395f) * 10000.0f);
    _612 = (exp2(log2(max(0.0f, (_599 + -0.8359375f)) / (18.851562f - (_599 * 18.6875f))) * 6.277395f) * 10000.0f);
  } else {
    _610 = _531;
    _611 = _532;
    _612 = _533;
  }
  if (and((_120 >= 0.001f), (_129 >= 0.001f))) {
    _617 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _624 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_617 < (uint)170000), _617, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._chromaticAberrationShiftPosition.x;
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _625 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_617 < (uint)170000), _617, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._chromaticAberrationShiftPosition.y;
    _626 = WaveReadLaneFirst(_624);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _627 = WaveReadLaneFirst(_625);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _628 = _239 - _626;
    _629 = _240 - _627;
    _638 = rsqrt(dot(float2(_628, _629), float2(_628, _629))) * ((_129 * 0.01f) * sqrt((_629 * _629) + (_628 * _628)));  // [sem: invLength]
    _639 = _638 * _628;
    _641 = _638 * _629;
    _651 = exp2(log2(((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_239 - _639), (_240 - _641))))).x) * 0.012683313f);
    _665 = exp2(log2(((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_239, _240)))).y) * 0.012683313f);
    _679 = exp2(log2(((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_639 + _239), (_641 + _240))))).z) * 0.012683313f);
    _699 = ((((exp2(log2(max(0.0f, (_651 + -0.8359375f)) / (18.851562f - (_651 * 18.6875f))) * 6.277395f) * 10000.0f) - _610) * _120) + _610);
    _700 = ((((exp2(log2(max(0.0f, (_665 + -0.8359375f)) / (18.851562f - (_665 * 18.6875f))) * 6.277395f) * 10000.0f) - _611) * _120) + _611);
    _701 = ((((exp2(log2(max(0.0f, (_679 + -0.8359375f)) / (18.851562f - (_679 * 18.6875f))) * 6.277395f) * 10000.0f) - _612) * _120) + _612);
  } else {
    _699 = _531;
    _700 = _532;
    _701 = _533;
  }
  _702 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _709 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_702 < (uint)170000), _702, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._detectModeG;
  _710 = WaveReadLaneFirst(_709);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _711 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _718 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_711 < (uint)170000), _711, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._detectModeR;
  _719 = WaveReadLaneFirst(_718);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _720 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _727 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_720 < (uint)170000), _720, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._detectModeB;
  _728 = WaveReadLaneFirst(_727);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _729 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _736 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_729 < (uint)170000), _729, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._detectModeKnowledge;
  _737 = WaveReadLaneFirst(_736);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _738 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _745 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_738 < (uint)170000), _738, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._detectModeInterrupt;
  _746 = WaveReadLaneFirst(_745);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _751 = saturate((((_719 + _710) + _728) + _737) + _746);  // [sem: expr_sat]
  [branch]
  if (_751 > 0.0f) {
    if (!(_710 >= 0.001f)) {
      if (!(_719 >= 0.001f)) {
        if (!(_728 >= 0.001f)) {
          if (!(!(_737 >= 0.001f))) {
            _763 = 0.6f;
            _764 = 0.6f;
            _765 = 0.8f;
            _766 = 0.5f;
            _767 = 0.45f;
            _768 = 0.95f;
          } else {
            _763 = 0.0f;
            _764 = 0.0f;
            _765 = 0.0f;
            _766 = 0.0f;
            _767 = 0.0f;
            _768 = 0.0f;
          }
        } else {
          _763 = 0.6f;
          _764 = 0.7f;
          _765 = 0.7f;
          _766 = 0.6f;
          _767 = 0.7f;
          _768 = 0.8f;
        }
      } else {
        _763 = 0.7f;
        _764 = 0.6f;
        _765 = 0.6f;
        _766 = 0.8f;
        _767 = 0.7f;
        _768 = 0.6f;
      }
    } else {
      _763 = 0.6f;
      _764 = 0.7f;
      _765 = 0.6f;
      _766 = 0.6f;
      _767 = 0.8f;
      _768 = 0.7f;
    }
    _769 = (_746 >= 0.001f);
    _773 = select(_769, 0.8f, _766);
    _774 = select(_769, 0.6f, _767);
    _775 = select(_769, 0.2f, _768);
    _777 = _exposure0.x;
    _782 = (1.0f - _773) * 0.3086f;
    _784 = (1.0f - _774) * 0.6094f;
    _786 = (1.0f - _775) * 0.082f;
    _788 = select(_769, 2.0f, _763) * _699;
    _789 = select(_769, 2.0f, _764) * _700;
    _790 = select(_769, 2.0f, _765) * _701;
    _794 = _782 * _788;
    _799 = 0.01f / max(0.001f, _777);
    _809 = max((abs(TEXCOORD.x + -0.5f) + -0.075f), 0.0f);
    _810 = max((abs(TEXCOORD.y + -0.5f) + -0.075f), 0.0f);
    _818 = (_751 * 0.75f) * saturate(sqrt((_810 * _810) + (_809 * _809)) * 2.0f);
    _825 = ((mad(_790, _786, mad(_789, _784, ((_782 + _773) * _788))) - _699) * _751) + _699;
    _826 = ((mad(_790, _786, mad(_789, (_784 + _774), _794)) - _700) * _751) + _700;
    _827 = ((mad(_790, (_786 + _775), mad(_789, _784, _794)) - _701) * _751) + _701;
    _838 = ((_818 * ((_799 * _773) - _825)) + _825);
    _839 = ((_818 * ((_799 * _774) - _826)) + _826);
    _840 = ((_818 * ((_799 * _775) - _827)) + _827);
  } else {
    _838 = _699;
    _839 = _700;
    _840 = _701;
  }
  _842 = _highLightForVisionRemoteCatch;
  _844 = _highLightForVision;
  bool __defer_837_855 = false;
  if ((or((_842 > 0.0f), (_844 > 0.0f))) || ((_characterHighlight) > 0.0f) || ((_followLearning) > 0.001f)) {
    __defer_837_855 = true;
  } else {
    _1172 = _838;
    _1173 = _839;
    _1174 = _840;
    _1175 = 0;
  }
  if (__defer_837_855) {
    __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_857.x, _857.y);
    // [sem: _3__36__0__0__g_CustomRenderPassValue_load]
    _872 = __3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_857.x))))))) + 0.5f) * _239)), ((int)((((float)((int)((int)((float)((int)((int)(_857.y))))))) + 0.5f) * _240)), 0));
    _874 = _872.x & 255;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _882 = (((float)((uint)((uint)((uint)((uint)(_872.x)) >> 20)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _883 = (((float)((uint)((uint)(((uint)((uint)(_872.x)) >> 8) & 4095)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _885 = 1.0f - abs(_882);
    _886 = abs(_883);
    _887 = _885 - _886;
    if (!(_887 >= 0.0f)) {
      _898 = (select((_882 >= 0.0f), 1.0f, -1.0f) * (1.0f - _886));
      _899 = (select((_883 >= 0.0f), 1.0f, -1.0f) * _885);
    } else {
      _898 = _882;
      _899 = _883;
    }
    _901 = rsqrt(dot(float3(_898, _899, _887), float3(_898, _899, _887)));  // [sem: invLength]
    _902 = _901 * _898;
    _903 = _901 * _899;
    _904 = _901 * _887;
    _906 = rsqrt(dot(float3(_902, _903, _904), float3(_902, _903, _904)));  // [sem: invLength]
    _912 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_239, _240));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _923 = (pow(_912.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _924 = (pow(_912.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _925 = (pow(_912.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _950 = exp2(log2(max(0.0f, (_923 + -0.8359375f)) / (18.851562f - (_923 * 18.6875f))) * 6.277395f) * 10000.0f;
    _951 = exp2(log2(max(0.0f, (_924 + -0.8359375f)) / (18.851562f - (_924 * 18.6875f))) * 6.277395f) * 10000.0f;
    _952 = exp2(log2(max(0.0f, (_925 + -0.8359375f)) / (18.851562f - (_925 * 18.6875f))) * 6.277395f) * 10000.0f;
    _954 = _renderPassTest;
    [branch]
    if (_874 == _954) {
      _958 = _exposure0.x;
      _961 = WaveReadLaneFirst(_32);
      // [sem: bindlessParameters_PostProcessUber_CD_load]
      _968 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_961 < (uint)170000), _961, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._testEffectRatio;
      _969 = WaveReadLaneFirst(_968);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
      _970 = _969 * (1.0f / max(0.001f, _958));
      _1172 = (_970 + _838);
      _1173 = _839;
      _1174 = (_970 + _840);
      _1175 = _874;
    } else {
      _975 = _renderPassDetectObjective;
      if ((_874 == _975) || ((!(_874 == _975)) && (_874 == (_renderPassKnowledgeNPC)))) {
        _983 = _bufferSizeAndInvSize.x;
        _984 = _bufferSizeAndInvSize.y;
        _996 = ((((float4)(__3__36__0__0__g_noiseTex.SampleLevel(__0__4__0__0__g_staticPointWrap, float2(frac((TEXCOORD.x * 0.015625f) * _983), frac((TEXCOORD.y * 0.015625f) * _984)), 0.0f))).x) * 0.5f) + 0.5f;
        _1172 = ((((_996 * _950) - _838) * _912.w) + _838);
        _1173 = ((((_996 * _951) - _839) * _912.w) + _839);
        _1174 = ((((_996 * _952) - _840) * _912.w) + _840);
        _1175 = _874;
      } else {
        _1010 = _renderPassDetectRemoteCatch;
        bool __branch_chain_1009;
        if (!(_874 == _1010)) {
          __branch_chain_1009 = true;
        } else {
          _1013 = WaveReadLaneFirst(_32);
          // [sem: bindlessParameters_PostProcessUber_CD_load]
          _1020 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1013 < (uint)170000), _1013, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._itemRatio;
          _1021 = WaveReadLaneFirst(_1020);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
          if (!(_1021 > 0.001f)) {
            __branch_chain_1009 = true;
          } else {
            _1025 = _highLightForVision;
            _1027 = _highLightForVisionRemoteCatch;
            if (!or((_1025 > 0.0f), (_1027 > 0.0f))) {
              __branch_chain_1009 = true;
            } else {
              __branch_chain_1009 = false;
            }
          }
        }
        if (__branch_chain_1009) {
          _1092 = _renderPassSelfPlayer;
          _1093 = (_874 == _1092);
          bool __defer_1090_1105 = false;
          if ((_1093) || (or((_874 == (_renderPassTest)), (_874 == (_renderPassEnemy)))) || (_874 == (_renderPassDetectPickedRemoteCatch))) {
            __defer_1090_1105 = true;
          } else {
            _1172 = _838;
            _1173 = _839;
            _1174 = _840;
            _1175 = _874;
          }
          if (__defer_1090_1105) {
            _1107 = _characterHighlight;
            bool __defer_1105_1113 = false;
            if ((_1107 > 0.001f) || ((_highLightForVisionRemoteCatch) > 0.001f)) {
              __defer_1105_1113 = true;
            } else {
              _1172 = _838;
              _1173 = _839;
              _1174 = _840;
              _1175 = _874;
            }
            if (__defer_1105_1113) {
              _1115 = _viewDir.x;
              _1116 = _viewDir.y;
              _1117 = _viewDir.z;
              _1123 = 1.0f - saturate(dot(float3((_906 * _902), (_906 * _903), (_906 * _904)), float3((-0.0f - _1115), (-0.0f - _1116), (-0.0f - _1117))));
              _1124 = _1123 * _1123;
              _1125 = _1124 * _1124;
              if (!_1093) {
                _1128 = _renderPassTest;
                if (!(_874 == _1128)) {
                  _1131 = _renderPassEnemy;
                  _1132 = (_874 == _1131);
                  _1137 = select(_1132, 1.0f, 0.2f);
                  _1138 = select(_1132, 0.3f, 0.4f);
                  _1139 = select(_1132, 0.3f, 1.0f);
                } else {
                  _1137 = 1.0f;
                  _1138 = 1.0f;
                  _1139 = 1.0f;
                }
              } else {
                _1137 = 1.0f;
                _1138 = 1.0f;
                _1139 = 1.0f;
              }
              _1144 = _exposure0.x;
              _1146 = 1.0f / max(0.001f, _1144);
              _1172 = ((((_950 - _838) + ((((_1146 + (_838 * 10.0f)) * _1137) - _950) * _1125)) * _912.w) + _838);
              _1173 = ((((_951 - _839) + ((((_1146 + (_839 * 10.0f)) * _1138) - _951) * _1125)) * _912.w) + _839);
              _1174 = ((((_952 - _840) + ((((_1146 + (_840 * 10.0f)) * _1139) - _952) * _1125)) * _912.w) + _840);
              _1175 = _874;
            }
          }
        } else {
          _1031 = WaveReadLaneFirst(_32);
          // [sem: bindlessParameters_PostProcessUber_CD_load]
          _1038 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1031 < (uint)170000), _1031, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._detectColorBase;
          _1039 = WaveReadLaneFirst(_1038);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
          _1042 = (float)((uint)((uint)(((uint)((uint)(_1039)) >> 16) & 255)));
          _1045 = (float)((uint)((uint)(((uint)((uint)(_1039)) >> 8) & 255)));
          _1047 = (float)((uint)((uint)(_1039 & 255)));
          _1079 = _exposure0.x;
          _1080 = max(0.001f, _1079);
          _1172 = ((((select(((_1042 * 0.003921569f) < 0.04045f), (_1042 * 0.000303527f), exp2(log2((_1042 * 0.003717127f) + 0.052132703f) * 2.4f)) * 10.0f) / _1080) * _912.w) + _838);
          _1173 = ((((select(((_1045 * 0.003921569f) < 0.04045f), (_1045 * 0.000303527f), exp2(log2((_1045 * 0.003717127f) + 0.052132703f) * 2.4f)) * 10.0f) / _1080) * _912.w) + _839);
          _1174 = ((((select(((_1047 * 0.003921569f) < 0.04045f), (_1047 * 0.000303527f), exp2(log2((_1047 * 0.003717127f) + 0.052132703f) * 2.4f)) * 10.0f) / _1080) * _912.w) + _840);
          _1175 = _874;
        }
      }
    }
  }
  _1177 = _wantedRegionRatio;
  if (!(!(_1177 >= 0.001f))) {
    _1181 = _wantedRegionOpacity;
    [branch]
    if (!(!(_1181 >= 0.001f))) {
      _1184 = WaveReadLaneFirst(_32);
      // [sem: bindlessParameters_PostProcessUber_CD_load]
      _1191 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1184 < (uint)170000), _1184, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._wantedRegionColor;
      _1192 = WaveReadLaneFirst(_1191);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
      _1195 = (float)((uint)((uint)(((uint)((uint)(_1192)) >> 16) & 255)));
      _1198 = (float)((uint)((uint)(((uint)((uint)(_1192)) >> 8) & 255)));
      _1200 = (float)((uint)((uint)(_1192 & 255)));
      _1232 = _exposure0.x;
      _1233 = max(0.001f, _1232);
      _1238 = _wantedRegionRatio;
      _1240 = _wantedRegionRadius;
      _1241 = _1240 * _1238;
      _1243 = saturate(_1241) * 4.0f;
      _1249 = (_239 * 2.0f) + -1.0f;
      _1251 = 1.0f - (_240 * 2.0f);
      _1252 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_239, _240))).x));
      _1254 = _invViewProj[0].x;
      _1255 = _invViewProj[2].x;
      _1256 = _invViewProj[3].x;
      _1258 = _invViewProj[0].y;
      _1259 = _invViewProj[2].y;
      _1260 = _invViewProj[3].y;
      _1262 = _invViewProj[0].z;
      _1263 = _invViewProj[2].z;
      _1264 = _invViewProj[3].z;
      _1266 = _invViewProj[0].w;
      _1267 = _invViewProj[2].w;
      _1268 = _invViewProj[3].w;
      _1280 = mad(_1264, _1252, mad(_1260, _1251, (_1256 * _1249))) + _1268;
      _1284 = _wantedRegionPosition.x;
      _1285 = _wantedRegionPosition.z;
      _1286 = ((mad(_1262, _1252, mad(_1258, _1251, (_1254 * _1249))) + _1266) / _1280) - _1284;
      _1287 = ((mad(_1263, _1252, mad(_1259, _1251, (_1255 * _1249))) + _1267) / _1280) - _1285;
      _1291 = sqrt((_1286 * _1286) + (_1287 * _1287));
      _1298 = saturate(floor(_1291 / _1241));  // [sem: expr_sat]
      _1300 = (1.0f - _1298) * saturate(((_1243 - _1241) + _1291) / _1243);
      _1307 = (1.0f - saturate((_1291 - _1241) / _1243)) * _1298;
      _1311 = saturate(((_1307 * _1307) * _1307) + ((_1300 * _1300) * _1300));  // [sem: expr_sat]
      _1314 = saturate((_1311 * 5.0f) + -4.0f);  // [sem: expr_sat]
      _1315 = _1314 * _1314;
      _1318 = ((_1315 * _1315) * 9.0f) + 1.0f;
      _1322 = _wantedRegionOpacity;
      _1324 = _bufferSizeAndInvSize.x;
      _1325 = _bufferSizeAndInvSize.y;
      _1341 = (((((float)((uint)((uint)((uint)((uint)(_1192)) >> 24)))) * 0.003921569f) * _1322) * _1311) * ((float)((bool)((uint)((int)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_1324 * _239) + -0.5f))), ((int)((uint)((_1325 * _240) + -0.5f))), 0)))).x) & 127) + (int)(-51)) > (uint)16)));
      _1352 = ((_1341 * ((_1318 * (select(((_1195 * 0.003921569f) < 0.04045f), (_1195 * 0.000303527f), exp2(log2((_1195 * 0.003717127f) + 0.052132703f) * 2.4f)) / _1233)) - _1172)) + _1172);
      _1353 = ((_1341 * ((_1318 * (select(((_1198 * 0.003921569f) < 0.04045f), (_1198 * 0.000303527f), exp2(log2((_1198 * 0.003717127f) + 0.052132703f) * 2.4f)) / _1233)) - _1173)) + _1173);
      _1354 = ((_1341 * ((_1318 * (select(((_1200 * 0.003921569f) < 0.04045f), (_1200 * 0.000303527f), exp2(log2((_1200 * 0.003717127f) + 0.052132703f) * 2.4f)) / _1233)) - _1174)) + _1174);
    } else {
      _1352 = _1172;
      _1353 = _1173;
      _1354 = _1174;
    }
  } else {
    _1352 = _1172;
    _1353 = _1173;
    _1354 = _1174;
  }
  _1356 = _temperatureWarning;
  _1360 = _electrocutionWarning;
  if (or(or((_1356 <= -0.01f), (_1356 >= 0.01f)), (_1360 > 0.001f))) {
    _1366 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_239, _240));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _1377 = (pow(_1366.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _1378 = (pow(_1366.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _1379 = (pow(_1366.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _1404 = exp2(log2(max(0.0f, (_1377 + -0.8359375f)) / (18.851562f - (_1377 * 18.6875f))) * 6.277395f) * 10000.0f;
    _1405 = exp2(log2(max(0.0f, (_1378 + -0.8359375f)) / (18.851562f - (_1378 * 18.6875f))) * 6.277395f) * 10000.0f;
    _1406 = exp2(log2(max(0.0f, (_1379 + -0.8359375f)) / (18.851562f - (_1379 * 18.6875f))) * 6.277395f) * 10000.0f;
    _1408 = _1356 * 0.01f;
    if (_1356 > 0.0f) {
      _1411 = saturate(saturate(_1408));  // [sem: expr_sat]
      _1412 = TEXCOORD.x + -0.5f;
      _1413 = TEXCOORD.y + -0.6f;
      _1421 = saturate((_1411 + -0.5f) + sqrt((_1413 * _1413) + (_1412 * _1412))) * _1411;
      _1426 = (1.0f - (_1421 * 0.3f)) * _1353;
      _1427 = (1.0f - (_1421 * 0.7f)) * _1354;
      _1453 = ((_1404 - _1352) * _1366.w);
      _1454 = (lerp(_1426, _1405, _1366.w));  // [sem: blended]
      _1455 = (lerp(_1427, _1406, _1366.w));  // [sem: blended]
    } else {
      _1442 = (_1366.w * (1.0f - TEXCOORD.y)) * saturate(abs(_1408) * 2.0f);
      _1453 = (_1442 * (_1404 - (_1352 * 0.3f)));
      _1454 = ((_1442 * (_1405 - (_1353 * 0.100000024f))) + _1353);  // [sem: blended]
      _1455 = ((_1442 * _1406) + _1354);  // [sem: blended]
    }
    _1456 = _1352 + _1453;
    _1457 = _electrocutionWarning;
    if (!(_1457 == 0.0f)) {
      _1461 = _exposure0.x;
      _1462 = max(0.001f, _1461);
      _1466 = TEXCOORD.x + -0.5f;
      _1467 = TEXCOORD.y + -0.6f;
      _1475 = (_1457 * 0.5f) * saturate(sqrt((_1467 * _1467) + (_1466 * _1466)) + -0.3f);
      _1482 = (_1475 * ((0.05f / _1462) - _1456)) + _1456;
      _1483 = (_1475 * ((0.1f / _1462) - _1454)) + _1454;
      _1484 = (_1475 * ((0.5f / _1462) - _1455)) + _1455;
      _1495 = (lerp(_1482, _1404, _1366.w));  // [sem: blended]
      _1496 = (lerp(_1483, _1405, _1366.w));  // [sem: blended]
      _1497 = (lerp(_1484, _1406, _1366.w));  // [sem: blended]
    } else {
      _1495 = _1456;  // [sem: blended]
      _1496 = _1454;  // [sem: blended]
      _1497 = _1455;  // [sem: blended]
    }
  } else {
    _1495 = _1352;  // [sem: blended]
    _1496 = _1353;  // [sem: blended]
    _1497 = _1354;  // [sem: blended]
  }
  _1499 = _suffocationRatio;
  [branch]
  if (!(!(saturate(_1499) >= 0.001f))) {
    _1504 = TEXCOORD.y + -0.5f;
    _1505 = _36 * (TEXCOORD.x + -0.5f);
    _1510 = _36 * 0.5f;
    _1514 = sqrt((_1505 * _1505) + (_1504 * _1504)) / sqrt((_1510 * _1510) + 0.25f);
    _1516 = atan(_1504 / _1505);
    _1519 = (_1505 < 0.0f);
    _1520 = (_1505 == 0.0f);
    _1521 = (_1504 >= 0.0f);
    _1522 = (_1504 < 0.0f);
    _1534 = _time.x;
    _1545 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_291 < (uint)65000), _291, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(select(and(_1521, _1520), 1.0f, select(and(_1522, _1520), -1.0f, (select(and(_1522, _1519), (_1516 + -3.1415927f), select(and(_1521, _1519), (_1516 + 3.1415927f), _1516)) * 0.63661975f))), ((_1534 * 0.0275f) + (((_1514 * 0.15f) + 0.1f) * _1514))));
    _1550 = _suffocationRatio;
    _1554 = (((_1545.y + -0.5f) * 0.2f) + _1514) - (0.8f - (_1550 * 0.1825f));
    _1556 = saturate(_1554 * 3.3333333f);  // [sem: expr_sat]
    _1560 = (_1556 * _1556) * (3.0f - (_1556 * 2.0f));
    _1563 = saturate(_1554 * 3.0303032f);  // [sem: expr_sat]
    _1570 = exp2(log2((_1563 * _1563) * (3.0f - (_1563 * 2.0f))) * 0.8f);
    _1572 = _mainPosition.y;
    _1575 = 1.0f - saturate(_1572 * 0.0028571428f);
    _1576 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1583 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1576 < (uint)170000), _1576, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._suffocationColorDeep;
    _1584 = WaveReadLaneFirst(_1583);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1593 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1600 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1593 < (uint)170000), _1593, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._suffocationColorShallow;
    _1601 = WaveReadLaneFirst(_1600);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _1604 = (float)((uint)((uint)(((uint)((uint)(_1601)) >> 16) & 255)));
    _1607 = (float)((uint)((uint)(((uint)((uint)(_1601)) >> 8) & 255)));
    _1609 = (float)((uint)((uint)(_1601 & 255)));
    _1617 = (_1545.y * 0.01f) + -0.005f;
    _1620 = ((((((float)((uint)((uint)(((uint)((uint)(_1584)) >> 16) & 255)))) - _1604) * _1575) + _1604) * 0.003921569f) - _1617;
    _1623 = ((((((float)((uint)((uint)(((uint)((uint)(_1584)) >> 8) & 255)))) - _1607) * _1575) + _1607) * 0.003921569f) - _1617;
    _1626 = ((((((float)((uint)((uint)(_1584 & 255)))) - _1609) * _1575) + _1609) * 0.003921569f) - _1617;
    _1648 = select((_1620 < 0.04045f), (_1620 * 0.07739938f), exp2(log2((_1620 + 0.055f) * 0.94786733f) * 2.4f));
    _1649 = select((_1623 < 0.04045f), (_1623 * 0.07739938f), exp2(log2((_1623 + 0.055f) * 0.94786733f) * 2.4f));
    _1650 = select((_1626 < 0.04045f), (_1626 * 0.07739938f), exp2(log2((_1626 + 0.055f) * 0.94786733f) * 2.4f));
    _1652 = _exposure0.x;
    _1653 = max(0.001f, _1652);
    _1658 = _suffocationRatio;
    _1661 = (_1560 * _1560) * saturate(_1658 * 10.0f);
    _1662 = dot(float3(_1495, _1496, _1497), float3(0.212671f, 0.71516f, 0.072169f));
    _1681 = ((((lerp(_1495, _1662, 0.4f)) * 0.35f) - _1495) * _1658) + _1495;
    _1682 = ((((lerp(_1496, _1662, 0.4f)) * 0.35f) - _1496) * _1658) + _1496;
    _1683 = ((((lerp(_1497, _1662, 0.4f)) * 0.35f) - _1497) * _1658) + _1497;
    _1690 = (((_1648 / _1653) - _1681) * _1661) + _1681;
    _1691 = (((_1649 / _1653) - _1682) * _1661) + _1682;
    _1692 = (((_1650 / _1653) - _1683) * _1661) + _1683;
    _1706 = ((((_1690 * _1648) - _1690) * _1570) + _1690);
    _1707 = ((((_1691 * _1649) - _1691) * _1570) + _1691);
    _1708 = ((((_1692 * _1650) - _1692) * _1570) + _1692);
  } else {
    _1706 = _1495;
    _1707 = _1496;
    _1708 = _1497;
  }
  _1710 = _hpPercentage;
  [branch]
  if (!(!(_1710 <= 20.0f))) {
    _1714 = 1.0f - (_1710 * 0.01f);
    if (and((!(_1710 <= 0.0f)), (_1714 >= 0.001f))) {
      _1728 = _time.x;
      _1729 = _1728 * 0.3f;
      _1740 = (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_291 < (uint)65000), _291, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1729 + (TEXCOORD.x * 12.0f)), (_1729 + (TEXCOORD.y * 6.0f)))))).w) * 0.1f;
      _1743 = WaveReadLaneFirst(_32);
      // [sem: bindlessParameters_PostProcessUber_CD_load]
      _1750 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1743 < (uint)170000), _1743, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderEdgeNoiseTexture;
      _1751 = WaveReadLaneFirst(_1750);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
      _1765 = (_1710 * 0.002f) + 0.36f;
      _1768 = max((abs(TEXCOORD.x + -0.5f) - _1765), 0.0f);
      _1769 = max((abs(TEXCOORD.y + -0.5f) - _1765), 0.0f);
      _1777 = _time.x;
      _1781 = sin(frac(_1777 * (2.0f - (_1710 * 0.05f))) * 3.1415927f);
      _1793 = 1.0f - _240;
      _1796 = saturate((_1793 * _1793) * 2.0f);  // [sem: expr_sat]
      _1797 = saturate(_1781);  // [sem: _1781_sat]
      _1803 = _isPhotosensitiveMode_isAllolwBlood;
      _1805 = ((_1803 & 1) != 0);
      _1807 = (_1797 * 0.011267403f) + 0.02238649f;
      _1814 = _exposure0.x;
      _1816 = 1.0f / max(0.001f, _1814);
      _1818 = select(_1805, 0.00699541f, 0.043172102f) * _1816;
      _1822 = (min(max(_1714, 0.0f), 1.0f) * saturate((saturate(((_1781 * 0.19999999f) + 0.8f) * saturate(sqrt((_1769 * _1769) + (_1768 * _1768)) * 3.846154f)) * 2.0f) - ((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1751 < (uint)65000), _1751, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((TEXCOORD.x * 2.0f) + 0.3f) + _1740), (_1740 + TEXCOORD.y))))).x) * 1.44f))) * _1796;
      _1823 = _1796 * (0.13f - (_1710 * 0.006f));
      _1830 = (((select(_1805, 0.21586052f, 0.043172102f) * _1816) - _1706) * _1823) + _1706;
      _1831 = ((_1818 - _1707) * _1823) + _1707;
      _1832 = ((_1818 - _1708) * _1823) + _1708;
      _1843 = ((((select(_1805, ((_1797 * 0.056337014f) + 0.11193244f), _1807) * _1816) - _1830) * _1822) + _1830);
      _1844 = ((((select(_1805, ((_1797 * 0.0053743417f) + 0.002124689f), _1807) * _1816) - _1831) * _1822) + _1831);
      _1845 = ((((select(_1805, 0.002124689f, _1807) * _1816) - _1832) * _1822) + _1832);
    } else {
      _1843 = _1706;
      _1844 = _1707;
      _1845 = _1708;
    }
  } else {
    _1843 = _1706;
    _1844 = _1707;
    _1845 = _1708;
  }
  _1846 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1853 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1846 < (uint)170000), _1846, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._channelBrightness.x;
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1854 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1846 < (uint)170000), _1846, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._channelBrightness.y;
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1855 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1846 < (uint)170000), _1846, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._channelBrightness.z;
  _1856 = WaveReadLaneFirst(_1853);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _1857 = WaveReadLaneFirst(_1854);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _1858 = WaveReadLaneFirst(_1855);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _1859 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1866 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1859 < (uint)170000), _1859, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._saturation.x;
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1867 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1859 < (uint)170000), _1859, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._saturation.y;
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1868 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1859 < (uint)170000), _1859, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._saturation.z;
  _1869 = WaveReadLaneFirst(_1866);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _1870 = WaveReadLaneFirst(_1867);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _1871 = WaveReadLaneFirst(_1868);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _1872 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1879 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1872 < (uint)170000), _1872, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._contrast;
  _1880 = WaveReadLaneFirst(_1879);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _1882 = _isPhotosensitiveMode_isAllolwBlood;
  _1885 = (_138 > 0.001f);
  if (and(_1885, ((_1882 & 1) == 0))) {
    _1892 = and((_1856 > (_1857 + 0.05f)), (_1856 > (_1858 + 0.05f)));
    _1893 = _1856 * 0.4f;
    _1901 = and((_1869 > (_1870 + 0.05f)), (_1869 > (_1871 + 0.05f)));
    _1902 = _1869 * 0.4f;
    _1907 = select(_1892, _1893, _1856);
    _1908 = select(_1892, _1893, _1857);
    _1909 = select(_1892, _1893, _1858);
    _1910 = select(_1901, _1902, _1869);
    _1911 = select(_1901, _1902, _1870);
    _1912 = select(_1901, _1902, _1871);
  } else {
    _1907 = _1856;
    _1908 = _1857;
    _1909 = _1858;
    _1910 = _1869;
    _1911 = _1870;
    _1912 = _1871;
  }
  _1913 = _1907 * _1843;
  _1914 = _1908 * _1844;
  _1915 = _1909 * _1845;
  _1919 = (1.0f - _1910) * 0.3086f;
  _1921 = (1.0f - _1911) * 0.6094f;
  _1923 = (1.0f - _1912) * 0.082f;
  _1928 = _1919 * _1913;
  _1933 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1940 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1933 < (uint)170000), _1933, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._contrast;
  _1941 = WaveReadLaneFirst(_1940);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _1945 = max(_1880, 0.0f);
  _1952 = max(0.0f, ((_1945 * (mad(_1915, _1923, mad(_1914, _1921, ((_1919 + _1910) * _1913))) + -0.5f)) + 0.5f));
  _1953 = max(0.0f, ((_1945 * (mad(_1915, _1923, mad(_1914, (_1921 + _1911), _1928)) + -0.5f)) + 0.5f));
  _1954 = max(0.0f, ((_1945 * (mad(_1915, (_1923 + _1912), mad(_1914, _1921, _1928)) + -0.5f)) + 0.5f));
  _1955 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1962 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1955 < (uint)170000), _1955, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._invertColor;
  _1963 = WaveReadLaneFirst(_1962);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  _1965 = _exposure2.x;
  _1966 = _1965 * 4.0f;
  _1976 = ((_1966 - (_1952 * 2.0f)) * _1963) + _1952;
  _1977 = ((_1966 - (_1953 * 2.0f)) * _1963) + _1953;
  _1978 = ((_1966 - (_1954 * 2.0f)) * _1963) + _1954;
  _1979 = WaveReadLaneFirst(_32);
  // [sem: bindlessParameters_PostProcessUber_CD_load]
  _1986 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1979 < (uint)170000), _1979, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderRatio;
  _1987 = WaveReadLaneFirst(_1986);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
  [branch]
  if (!(!(_1987 >= 0.001f))) {
    _1990 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1997 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1990 < (uint)170000), _1990, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderEdgeNoiseTile.x;
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _1998 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_1990 < (uint)170000), _1990, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderEdgeNoiseTile.y;
    _1999 = WaveReadLaneFirst(_1997);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2000 = WaveReadLaneFirst(_1998);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2003 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2010 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2003 < (uint)170000), _2003, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderEdgeNoiseOffset.x;
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2011 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2003 < (uint)170000), _2003, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderEdgeNoiseOffset.y;
    _2012 = WaveReadLaneFirst(_2010);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2013 = WaveReadLaneFirst(_2011);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2016 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2023 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2016 < (uint)170000), _2016, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderEdgeNoiseTexture;
    _2024 = WaveReadLaneFirst(_2023);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2033 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2040 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2033 < (uint)170000), _2033, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderSmoothness;
    _2041 = WaveReadLaneFirst(_2040);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2042 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2049 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2042 < (uint)170000), _2042, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderWidth;
    _2050 = WaveReadLaneFirst(_2049);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2056 = (1.0f - _2050) * 0.5f;
    _2059 = max((abs(TEXCOORD.x + -0.5f) - _2056), 0.0f);
    _2060 = max((abs(TEXCOORD.y + -0.5f) - _2056), 0.0f);
    _2069 = 1.0f - ((1.0f - saturate(sqrt((_2060 * _2060) + (_2059 * _2059)) / _2041)) * 2.0f);
    _2070 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2077 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2070 < (uint)170000), _2070, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderFlickerSpeed;
    _2078 = WaveReadLaneFirst(_2077);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    if (_2078 > 0.001f) {
      _2081 = WaveReadLaneFirst(_32);
      // [sem: bindlessParameters_PostProcessUber_CD_load]
      _2088 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2081 < (uint)170000), _2081, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderFlickerOpacityMinMax.x;
      // [sem: bindlessParameters_PostProcessUber_CD_load]
      _2089 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2081 < (uint)170000), _2081, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderFlickerOpacityMinMax.y;
      _2090 = WaveReadLaneFirst(_2088);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
      _2091 = WaveReadLaneFirst(_2089);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
      _2093 = _time.x;
      _2099 = WaveReadLaneFirst(_32);
      // [sem: bindlessParameters_PostProcessUber_CD_load]
      _2106 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2099 < (uint)170000), _2099, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderFlickerIntensity;
      _2107 = WaveReadLaneFirst(_2106);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
      _2111 = ((min(max(sin((_2078 * 3.1415927f) * _2093), _2090), _2091) * _2069) * _2107);
    } else {
      _2111 = _2069;
    }
    _2113 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2120 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2113 < (uint)170000), _2113, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderEdgeNoiseRatio;
    _2121 = WaveReadLaneFirst(_2120);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2127 = min(max(_1987, 0.0f), 1.0f) * saturate(saturate(_2111) - (_2121 * (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2024 < (uint)65000), _2024, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_2012 + (_1999 * TEXCOORD.x)), (_2013 + (_2000 * TEXCOORD.y)))))).x)));
    _2128 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2135 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2128 < (uint)170000), _2128, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._borderColor;
    _2136 = WaveReadLaneFirst(_2135);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2139 = (float)((uint)((uint)(((uint)((uint)(_2136)) >> 16) & 255)));
    _2142 = (float)((uint)((uint)(((uint)((uint)(_2136)) >> 8) & 255)));
    _2144 = (float)((uint)((uint)(_2136 & 255)));
    _2169 = select(((_2139 * 0.003921569f) < 0.04045f), (_2139 * 0.000303527f), exp2(log2((_2139 * 0.003717127f) + 0.052132703f) * 2.4f));
    _2173 = _isPhotosensitiveMode_isAllolwBlood;
    _2176 = and(_1885, ((_2173 & 1) == 0));
    _2177 = _2169 * 0.4f;
    _2182 = _exposure0.x;
    _2184 = 1.0f / max(0.001f, _2182);
    _2198 = ((((select(_2176, _2177, _2169) * _2184) - _1976) * _2127) + _1976);
    _2199 = ((((select(_2176, _2177, select(((_2142 * 0.003921569f) < 0.04045f), (_2142 * 0.000303527f), exp2(log2((_2142 * 0.003717127f) + 0.052132703f) * 2.4f))) * _2184) - _1977) * _2127) + _1977);
    _2200 = ((((select(_2176, _2177, select(((_2144 * 0.003921569f) < 0.04045f), (_2144 * 0.000303527f), exp2(log2((_2144 * 0.003717127f) + 0.052132703f) * 2.4f))) * _2184) - _1978) * _2127) + _1978);
  } else {
    _2198 = _1976;
    _2199 = _1977;
    _2200 = _1978;
  }
  [branch]
  if (!(!(_59 >= 0.001f))) {
    _2203 = TEXCOORD.x + -0.5f;
    _2204 = TEXCOORD.y + -0.5f;
    _2209 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2216 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2209 < (uint)170000), _2209, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteRadius2;
    _2217 = WaveReadLaneFirst(_2216);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2223 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2230 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2223 < (uint)170000), _2223, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignettePower2;
    _2231 = WaveReadLaneFirst(_2230);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    // [sem: expr_sat]
    _2236 = saturate(exp2(log2(abs(0.5f - TEXCOORD.x)) * _2231) * (sqrt((_2204 * _2204) + (_2203 * _2203)) / max(0.001f, (1.0f - _2217))));
    _2241 = saturate(_59 * 10.0f) * saturate(_2236 * 2.0f);  // [sem: expr_sat]
    _2248 = (_2241 * (_610 - _2198)) + _2198;
    _2249 = (_2241 * (_611 - _2199)) + _2199;
    _2250 = (_2241 * (_612 - _2200)) + _2200;
    _2251 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2258 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2251 < (uint)170000), _2251, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteColor2;
    _2259 = WaveReadLaneFirst(_2258);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2262 = (float)((uint)((uint)(((uint)((uint)(_2259)) >> 16) & 255)));
    _2265 = (float)((uint)((uint)(((uint)((uint)(_2259)) >> 8) & 255)));
    _2267 = (float)((uint)((uint)(_2259 & 255)));
    _2292 = select(((_2262 * 0.003921569f) < 0.04045f), (_2262 * 0.000303527f), exp2(log2((_2262 * 0.003717127f) + 0.052132703f) * 2.4f));
    _2296 = _isPhotosensitiveMode_isAllolwBlood;
    _2299 = and(_1885, ((_2296 & 1) == 0));
    _2300 = _2292 * 0.2f;
    _2306 = _exposure0.x;
    _2307 = max(0.001f, _2306);
    _2314 = saturate(_2236) * _59;
    _2322 = ((((select(_2299, _2300, _2292) / _2307) - _2248) * _2314) + _2248);
    _2323 = ((((select(_2299, _2300, select(((_2265 * 0.003921569f) < 0.04045f), (_2265 * 0.000303527f), exp2(log2((_2265 * 0.003717127f) + 0.052132703f) * 2.4f))) / _2307) - _2249) * _2314) + _2249);
    _2324 = ((((select(_2299, _2300, select(((_2267 * 0.003921569f) < 0.04045f), (_2267 * 0.000303527f), exp2(log2((_2267 * 0.003717127f) + 0.052132703f) * 2.4f))) / _2307) - _2250) * _2314) + _2250);
  } else {
    _2322 = _2198;
    _2323 = _2199;
    _2324 = _2200;
  }
  [branch]
  if (!(!(_50 >= 0.001f))) {
    _2327 = TEXCOORD.x + -0.5f;
    _2328 = TEXCOORD.y + -0.5f;
    _2333 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2340 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2333 < (uint)170000), _2333, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteRadius1;
    _2341 = WaveReadLaneFirst(_2340);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2346 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2353 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2346 < (uint)170000), _2346, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignettePower1;
    _2354 = WaveReadLaneFirst(_2353);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    // [sem: expr_sat]
    _2359 = saturate(exp2(log2(1.0f - TEXCOORD.y) * _2354) * (sqrt((_2328 * _2328) + (_2327 * _2327)) / max(0.001f, (1.0f - _2341))));
    _2362 = saturate(_50 * 10.0f) * _2359;
    _2369 = (_2362 * (_610 - _2322)) + _2322;
    _2370 = (_2362 * (_611 - _2323)) + _2323;
    _2371 = (_2362 * (_612 - _2324)) + _2324;
    _2372 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2379 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2372 < (uint)170000), _2372, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteColor1;
    _2380 = WaveReadLaneFirst(_2379);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2383 = (float)((uint)((uint)(((uint)((uint)(_2380)) >> 16) & 255)));
    _2386 = (float)((uint)((uint)(((uint)((uint)(_2380)) >> 8) & 255)));
    _2388 = (float)((uint)((uint)(_2380 & 255)));
    _2413 = select(((_2383 * 0.003921569f) < 0.04045f), (_2383 * 0.000303527f), exp2(log2((_2383 * 0.003717127f) + 0.052132703f) * 2.4f));
    _2417 = _isPhotosensitiveMode_isAllolwBlood;
    _2420 = and(_1885, ((_2417 & 1) == 0));
    _2421 = _2413 * 0.2f;
    _2427 = _exposure0.x;
    _2428 = max(0.001f, _2427);
    _2435 = saturate(_2359) * _50;
    _2443 = ((((select(_2420, _2421, _2413) / _2428) - _2369) * _2435) + _2369);
    _2444 = ((((select(_2420, _2421, select(((_2386 * 0.003921569f) < 0.04045f), (_2386 * 0.000303527f), exp2(log2((_2386 * 0.003717127f) + 0.052132703f) * 2.4f))) / _2428) - _2370) * _2435) + _2370);
    _2445 = ((((select(_2420, _2421, select(((_2388 * 0.003921569f) < 0.04045f), (_2388 * 0.000303527f), exp2(log2((_2388 * 0.003717127f) + 0.052132703f) * 2.4f))) / _2428) - _2371) * _2435) + _2371);
  } else {
    _2443 = _2322;
    _2444 = _2323;
    _2445 = _2324;
  }
  [branch]
  if (!(!(_68 >= 0.001f))) {
    _2448 = TEXCOORD.x + -0.5f;
    _2449 = TEXCOORD.y + -0.5f;
    _2454 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2461 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2454 < (uint)170000), _2454, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteRadius3;
    _2462 = WaveReadLaneFirst(_2461);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2466 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2473 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2466 < (uint)170000), _2466, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignettePower3;
    _2474 = WaveReadLaneFirst(_2473);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    // [sem: expr_sat]
    _2479 = saturate((pow(TEXCOORD.y, _2474)) * (sqrt((_2449 * _2449) + (_2448 * _2448)) / max(0.001f, (1.0f - _2462))));
    _2482 = saturate(_68 * 10.0f) * _2479;
    _2489 = (_2482 * (_610 - _2443)) + _2443;
    _2490 = (_2482 * (_611 - _2444)) + _2444;
    _2491 = (_2482 * (_612 - _2445)) + _2445;
    _2492 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2499 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2492 < (uint)170000), _2492, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._statusVignetteColor3;
    _2500 = WaveReadLaneFirst(_2499);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2503 = (float)((uint)((uint)(((uint)((uint)(_2500)) >> 16) & 255)));
    _2506 = (float)((uint)((uint)(((uint)((uint)(_2500)) >> 8) & 255)));
    _2508 = (float)((uint)((uint)(_2500 & 255)));
    _2533 = select(((_2503 * 0.003921569f) < 0.04045f), (_2503 * 0.000303527f), exp2(log2((_2503 * 0.003717127f) + 0.052132703f) * 2.4f));
    _2537 = _isPhotosensitiveMode_isAllolwBlood;
    _2540 = and(_1885, ((_2537 & 1) == 0));
    _2541 = _2533 * 0.2f;
    _2547 = _exposure0.x;
    _2548 = max(0.001f, _2547);
    _2555 = saturate(_2479) * _68;
    _2563 = ((((select(_2540, _2541, _2533) / _2548) - _2489) * _2555) + _2489);
    _2564 = ((((select(_2540, _2541, select(((_2506 * 0.003921569f) < 0.04045f), (_2506 * 0.000303527f), exp2(log2((_2506 * 0.003717127f) + 0.052132703f) * 2.4f))) / _2548) - _2490) * _2555) + _2490);
    _2565 = ((((select(_2540, _2541, select(((_2508 * 0.003921569f) < 0.04045f), (_2508 * 0.000303527f), exp2(log2((_2508 * 0.003717127f) + 0.052132703f) * 2.4f))) / _2548) - _2491) * _2555) + _2491);
  } else {
    _2563 = _2443;
    _2564 = _2444;
    _2565 = _2445;
  }
  _2567 = _hideStateRatio;
  [branch]
  if (!(!(_2567 >= 0.001f))) {
    _2570 = _2567 * 0.5f;
    _2571 = TEXCOORD.x + -0.5f;
    _2572 = TEXCOORD.y + -0.5f;
    _2580 = saturate(((_2570 + -0.5f) + sqrt((_2572 * _2572) + (_2571 * _2571))) * 2.0f);  // [sem: expr_sat]
    _2588 = saturate(((saturate(abs(0.5f - TEXCOORD.y) * 2.0f) - _2580) * 0.5f) + _2580);  // [sem: expr_sat]
    _2596 = (((_2588 * _2588) * 0.9f) * saturate(_2567 * 4.0f)) * (3.0f - (_2588 * 2.0f));
    _2599 = dot(float3(_2563, _2564, _2565), float3(0.2126f, 0.7152f, 0.0722f)) * (1.0f - _2570);
    _2602 = (pow(_2596, 0.5f));
    _2609 = ((_2599 - _2563) * _2602) + _2563;
    _2610 = ((_2599 - _2564) * _2602) + _2564;
    _2611 = ((_2599 - _2565) * _2602) + _2565;
    _2613 = _exposure0.x;
    _2615 = 0.001f / max(0.001f, _2613);
    _2626 = (lerp(_2609, _2615, _2596));  // [sem: blended]
    _2627 = (lerp(_2610, _2615, _2596));  // [sem: blended]
    _2628 = (lerp(_2611, _2615, _2596));  // [sem: blended]
  } else {
    _2626 = _2563;  // [sem: blended]
    _2627 = _2564;  // [sem: blended]
    _2628 = _2565;  // [sem: blended]
  }
  _2630 = _followLearning;
  if (_2630 > 0.001f) {
    _2633 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2640 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2633 < (uint)170000), _2633, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._followLearningColor;
    _2641 = WaveReadLaneFirst(_2640);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2644 = (float)((uint)((uint)(((uint)((uint)(_2641)) >> 16) & 255)));
    _2647 = (float)((uint)((uint)(((uint)((uint)(_2641)) >> 8) & 255)));
    _2649 = (float)((uint)((uint)(_2641 & 255)));
    _2678 = _exposure0.x;
    _2679 = max(0.001f, _2678);
    _2680 = select(((_2644 * 0.003921569f) < 0.04045f), (_2644 * 0.000303527f), exp2(log2((_2644 * 0.003717127f) + 0.052132703f) * 2.4f)) / _2679;
    _2681 = select(((_2647 * 0.003921569f) < 0.04045f), (_2647 * 0.000303527f), exp2(log2((_2647 * 0.003717127f) + 0.052132703f) * 2.4f)) / _2679;
    _2682 = select(((_2649 * 0.003921569f) < 0.04045f), (_2649 * 0.000303527f), exp2(log2((_2649 * 0.003717127f) + 0.052132703f) * 2.4f)) / _2679;
    _2683 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _2690 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_2683 < (uint)170000), _2683, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._followLearningNoiseTex;
    _2691 = WaveReadLaneFirst(_2690);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _2693 = _time.x;
    _2702 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_291 < (uint)65000), _291, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_239, ((_2693 * 0.2f) + _240)));
    _2709 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_239, _240));  // [sem: _3__36__0__0__g_depth_sample]
    _2712 = (_239 * 2.0f) + -1.0f;
    _2714 = 1.0f - (_240 * 2.0f);
    _2715 = max(1e-07f, _2709.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
    _2717 = _invViewProj[0].x;
    _2718 = _invViewProj[1].x;
    _2719 = _invViewProj[2].x;
    _2720 = _invViewProj[3].x;
    _2722 = _invViewProj[0].y;
    _2723 = _invViewProj[1].y;
    _2724 = _invViewProj[2].y;
    _2725 = _invViewProj[3].y;
    _2727 = _invViewProj[0].z;
    _2728 = _invViewProj[1].z;
    _2729 = _invViewProj[2].z;
    _2730 = _invViewProj[3].z;
    _2732 = _invViewProj[0].w;
    _2733 = _invViewProj[1].w;
    _2734 = _invViewProj[2].w;
    _2735 = _invViewProj[3].w;
    _2751 = mad(_2730, _2715, mad(_2725, _2714, (_2720 * _2712))) + _2735;
    _2756 = _bufferSizeAndInvSize.x;
    _2757 = _bufferSizeAndInvSize.y;
    _2762 = (uint)((_2756 * _239) + -0.5f);
    _2763 = (uint)((_2757 * _240) + -0.5f);
    _2765 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_2762, _2763, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
    _2768 = __3__36__0__0__g_gbufferNormal.Load(int3(_2762, _2763, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
    _2786 = (saturate(_2768.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
    _2787 = (saturate(_2768.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
    _2788 = (saturate(_2768.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
    _2790 = rsqrt(dot(float3(_2786, _2787, _2788), float3(_2786, _2787, _2788)));  // [sem: invLength]
    _2791 = _2790 * _2786;
    _2792 = _2790 * _2787;
    _2793 = _2788 * _2790;
    _2796 = (((float)((uint)((uint)(((uint)((uint)(_2765.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
    _2797 = (((float)((uint)((uint)(_2765.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
    _2800 = (_2796 + _2797) * 0.5f;
    _2801 = (_2796 - _2797) * 0.5f;
    _2805 = (1.0f - abs(_2800)) - abs(_2801);
    _2807 = rsqrt(dot(float3(_2800, _2801, _2805), float3(_2800, _2801, _2805)));  // [sem: invLength]
    _2808 = _2807 * _2800;
    _2809 = _2807 * _2801;
    _2810 = _2807 * _2805;
    _2812 = select((_2793 >= 0.0f), 1.0f, -1.0f);
    _2815 = -0.0f - (1.0f / (_2812 + _2793));
    _2816 = _2792 * _2815;
    _2817 = _2816 * _2791;
    _2818 = _2812 * _2791;
    _2827 = mad(_2810, _2791, mad(_2809, _2817, ((((_2818 * _2791) * _2815) + 1.0f) * _2808)));
    _2831 = mad(_2810, _2792, mad(_2809, (_2812 + (_2816 * _2792)), ((_2808 * _2812) * _2817)));
    _2835 = mad(_2810, _2793, mad(_2809, (-0.0f - _2792), (-0.0f - (_2818 * _2808))));
    _2837 = rsqrt(dot(float3(_2827, _2831, _2835), float3(_2827, _2831, _2835)));  // [sem: invLength]
    _2839 = _2837 * _2831;
    _2840 = _2837 * _2835;
    _2842 = _time.x;
    _2843 = _2842 * 0.5f;
    _2846 = (((mad(_2729, _2715, mad(_2724, _2714, (_2719 * _2712))) + _2734) / _2751) - _2843) * 0.2f;
    _2847 = (((mad(_2728, _2715, mad(_2723, _2714, (_2718 * _2712))) + _2733) / _2751) - _2843) * 0.2f;
    _2854 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2691 < (uint)65000), _2691, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_2846, _2847));
    _2857 = (((mad(_2727, _2715, mad(_2722, _2714, (_2717 * _2712))) + _2732) / _2751) - _2843) * 0.2f;
    _2866 = (abs(_2839) * ((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2691 < (uint)65000), _2691, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_2857, _2846)))).w) - _2854.w)) + _2854.w;
    _2869 = (((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2691 < (uint)65000), _2691, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_2857, _2847)))).w) - _2866) * abs(_2840)) + _2866;
    _2870 = _2702.z + -0.5f;
    _2875 = _239 + -0.5f;
    _2877 = _240 + -0.5f;
    _2882 = 0.375f - (_2870 * 0.25f);
    _2885 = max((abs(((_2702.x + -0.5f) * 0.1f) + _2875) - _2882), 0.0f);
    _2886 = max((abs(((_2702.y + -0.5f) * 0.1f) + _2877) - _2882), 0.0f);
    _2891 = saturate(sqrt((_2886 * _2886) + (_2885 * _2885)));  // [sem: expr_sat]
    _2893 = _followLearning;
    _2895 = saturate(_2893 * 2.0f);  // [sem: expr_sat]
    _2901 = saturate(((((_2709.x * 100.0f) * _2895) - _2869) * 2.0f) + -0.5f);  // [sem: expr_sat]
    _2911 = sqrt((_2877 * _2877) + (_2875 * _2875));
    _2914 = ((saturate((_2895 * 2.0f) + -1.0f) * (1.0f - _2901)) + _2901) * saturate(_2911 + 0.5f);
    _2916 = atan(_2877 / _2875);
    _2919 = (_2875 < 0.0f);
    _2920 = (_2875 == 0.0f);
    _2921 = (_2877 >= 0.0f);
    _2922 = (_2877 < 0.0f);
    _2930 = _time.x;
    _2934 = _2869 * 0.5f;
    _2947 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_2691 < (uint)65000), _2691, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((((_2870 * -0.5f) - _2934) - (_2930 * 0.2f)) + select(and(_2920, _2921), 7.5f, select(and(_2920, _2922), -7.5f, (select(and(_2919, _2922), (_2916 + -3.1415927f), select(and(_2919, _2921), (_2916 + 3.1415927f), _2916)) * 4.774648f)))), (((((_2702.w + -0.5f) * -0.5f) - _2934) + (_2911 * 2.0f)) - (_2930 * 1.5f))));
    _2950 = _customRenderPassSizeInvSize.x;
    _2951 = _customRenderPassSizeInvSize.y;
    _2964 = _nearFarProj.x;
    _2975 = _renderPassSelfPlayer;
    if (!(_1175 == _2975)) {
      _2979 = _renderPassTest;
      _2982 = (_1175 == _2979);
    } else {
      _2982 = true;
    }
    _2983 = !((1.0f - saturate(ceil(((_2964 / max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_239, _240))).x))) + 0.5f) - (_2964 / max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_2950 * _239)), ((int)(_2951 * _240)), 0)))).x)))))) == 0.0f);
    _2985 = or(_2983, (!_2982));
    _2987 = _renderPassTargetFocus;
    bool __defer_2981_2994 = false;
    if (_1175 == _2987) {
      if (_2983) {
        __defer_2981_2994 = true;
      } else {
        _2999 = false;
      }
    } else {
      _2990 = _renderPassLearning;
      if (or(_2983, (_1175 != _2990))) {
        __defer_2981_2994 = true;
      } else {
        _2999 = false;
      }
    }
    if (__defer_2981_2994) {
      _2996 = _renderPassAimHighlight;
      _2999 = (_1175 != _2996);
    }
    _3001 = saturate(_2893 * 4.0f);  // [sem: expr_sat]
    _3008 = (_3001 * (_280 - _2626)) + _2626;
    _3009 = (_3001 * (_281 - _2627)) + _2627;
    _3010 = (_3001 * (_282 - _2628)) + _2628;
    _3011 = and(_2985, _2999);
    if (_3011) {
      _3018 = ((_2893 * 0.25f) * _2947.w) * saturate(_2911 - (_3001 * 0.2f));
      // [sem: _3__36__0__0__g_sceneColor_sample]
      _3022 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_3018 + _239), (_3018 + _240)));
      _3032 = (pow(_3022.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _3033 = (pow(_3022.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _3034 = (pow(_3022.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _3072 = 1.0f - (_2893 * 0.75f);
      _3082 = (((((exp2(log2(max(0.0f, (_3032 + -0.8359375f)) / (18.851562f - (_3032 * 18.6875f))) * 6.277395f) * 10000.0f) - _3008) * _3001) + _3008) * _3072);
      _3083 = (((((exp2(log2(max(0.0f, (_3033 + -0.8359375f)) / (18.851562f - (_3033 * 18.6875f))) * 6.277395f) * 10000.0f) - _3009) * _3001) + _3009) * _3072);
      _3084 = (((((exp2(log2(max(0.0f, (_3034 + -0.8359375f)) / (18.851562f - (_3034 * 18.6875f))) * 6.277395f) * 10000.0f) - _3010) * _3001) + _3010) * _3072);
      _3085 = _2914;
    } else {
      if (_2985) {
        _3082 = _3008;
        _3083 = _3009;
        _3084 = _3010;
        _3085 = select(_2999, _2914, 0.0f);
      } else {
        _3082 = _3008;
        _3083 = _3009;
        _3084 = _3010;
        _3085 = (_2914 * 0.4f);
      }
    }
    _3086 = dot(float3(_3082, _3083, _3084), float3(0.2126f, 0.7152f, 0.0722f));
    _3093 = ((_3086 - _3082) * _3085) + _3082;
    _3094 = ((_3086 - _3083) * _3085) + _3083;
    _3095 = ((_3086 - _3084) * _3085) + _3084;
    _3097 = _2869 * (_2702.z * 0.3f);
    _3103 = saturate(_3085 * 5.0f) * 0.9f;
    _3110 = (((_3097 * _2680) - _3093) * _3103) + _3093;
    _3111 = (((_3097 * _2681) - _3094) * _3103) + _3094;
    _3112 = (((_3097 * _2682) - _3095) * _3103) + _3095;
    _3113 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _3120 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_3113 < (uint)170000), _3113, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._followLearningSaturationTone;
    _3121 = WaveReadLaneFirst(_3120);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _3124 = (float)((uint)((uint)(((uint)((uint)(_3121)) >> 16) & 255)));
    _3127 = (float)((uint)((uint)(((uint)((uint)(_3121)) >> 8) & 255)));
    _3129 = (float)((uint)((uint)(_3121 & 255)));
    _3154 = select(((_3124 * 0.003921569f) < 0.04045f), (_3124 * 0.000303527f), exp2(log2((_3124 * 0.003717127f) + 0.052132703f) * 2.4f));
    _3155 = select(((_3127 * 0.003921569f) < 0.04045f), (_3127 * 0.000303527f), exp2(log2((_3127 * 0.003717127f) + 0.052132703f) * 2.4f));
    _3156 = select(((_3129 * 0.003921569f) < 0.04045f), (_3129 * 0.000303527f), exp2(log2((_3129 * 0.003717127f) + 0.052132703f) * 2.4f));
    _3160 = (1.0f - _3154) * 0.3086f;
    _3162 = (1.0f - _3155) * 0.6094f;
    _3164 = (1.0f - _3156) * 0.082f;
    _3169 = _3160 * _3110;
    _3175 = _followLearning;
    _3182 = (_3175 * (mad(_3112, _3164, mad(_3111, _3162, ((_3160 + _3154) * _3110))) - _3110)) + _3110;
    _3183 = (_3175 * (mad(_3112, _3164, mad(_3111, (_3162 + _3155), _3169)) - _3111)) + _3111;
    _3184 = (_3175 * (mad(_3112, (_3164 + _3156), mad(_3111, _3162, _3169)) - _3112)) + _3112;
    if (!_3011) {
      _3187 = _viewDir.x;
      _3188 = _viewDir.y;
      _3189 = _viewDir.z;
      // [sem: expr_sat]
      _3198 = saturate(1.0f - dot(float3((_2934 + (_2837 * _2827)), (_2934 + _2839), (_2934 + _2840)), float3((-0.0f - _3187), (-0.0f - _3188), (-0.0f - _3189))));
      _3203 = select(_2985, ((_3198 * _3198) * 6.0f), (_3198 * 0.25f)) * _3198;
      _3207 = (_3175 * _3175) * saturate(_2869 * 10.0f);
      _3218 = (((_3207 * _2680) * _3203) + _3182);
      _3219 = (((_3207 * _2681) * _3203) + _3183);
      _3220 = (((_3207 * _2682) * _3203) + _3184);
    } else {
      _3218 = _3182;
      _3219 = _3183;
      _3220 = _3184;
    }
    _3221 = _3175 * _2891;
    _3223 = _exposure0.x;
    _3225 = 0.001f / max(0.001f, _3223);
    _3232 = ((_3225 - _3218) * _3221) + _3218;
    _3233 = ((_3225 - _3219) * _3221) + _3219;
    _3234 = ((_3225 - _3220) * _3221) + _3220;
    _3239 = saturate(((_2947.w * _2947.w) * 20.0f) * _3175) * _2891;
    _3250 = (lerp(_3232, _2680, _3239));  // [sem: blended]
    _3251 = (lerp(_3233, _2681, _3239));  // [sem: blended]
    _3252 = (lerp(_3234, _2682, _3239));  // [sem: blended]
  } else {
    _3250 = _2626;  // [sem: blended]
    _3251 = _2627;  // [sem: blended]
    _3252 = _2628;  // [sem: blended]
  }
  _3254 = _enemyAlert1.x;
  _3255 = _enemyAlert1.y;
  _3256 = _enemyAlert1.z;
  _3257 = _enemyAlert1.w;
  [branch]
  if ((dot(float4(_3254, _3255, _3256, _3257), float4(1.0f, 1.0f, 1.0f, 1.0f)) > 0.0f) || (dot(float4((_enemyAlert2.x), (_enemyAlert2.y), (_enemyAlert2.z), (_enemyAlert2.w)), float4(1.0f, 1.0f, 1.0f, 1.0f)) > 0.0f)) {
    _3270 = _isPhotosensitiveMode_isAllolwBlood;
    _3272 = ((_3270 & 1) != 0);
    _3277 = _exposure0.x;
    _3278 = max(0.001f, _3277);
    _3286 = _time.x;
    _3295 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_291 < (uint)65000), _291, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((TEXCOORD.x * 2.0f) * _36), ((_3286 * 0.1f) + (TEXCOORD.y * 2.0f))));
    _3298 = _3295.x + -0.5f;
    _3299 = _3295.y + -0.5f;
    _3309 = 0.45f - (_3298 * 0.005f);
    _3312 = max((abs((TEXCOORD.x + -0.5f) + (_3298 * 0.02f)) - _3309), 0.0f);
    _3313 = max((abs((TEXCOORD.y + -0.5f) + (_3299 * 0.02f)) - _3309), 0.0f);
    _3324 = WaveReadLaneFirst(_32);
    // [sem: bindlessParameters_PostProcessUber_CD_load]
    _3331 = BindlessParameters_PostProcessUber_CD[((int)((uint)((uint)(select(((uint)_3324 < (uint)170000), _3324, 0))) + (uint)(0)))].BindlessParameters_PostProcessUber_CD._enemyAlertTex;
    _3332 = WaveReadLaneFirst(_3331);  // [sem: bindlessParameters_PostProcessUber_CD_load_derived]
    _3339 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_3332 < (uint)65000), _3332, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - (_3299 * 0.03f)), (TEXCOORD.y - (_3298 * 0.03f))));
    _3344 = (TEXCOORD.y > 0.5f);
    _3346 = (TEXCOORD.x < 0.5f);
    _3350 = (TEXCOORD.y < 0.5f);
    _3358 = (TEXCOORD.x > 0.5f);
    _3369 = _enemyAlert1.x;
    _3370 = _enemyAlert1.y;
    _3371 = _enemyAlert1.z;
    _3372 = _enemyAlert1.w;
    _3375 = _enemyAlert2.x;
    _3376 = _enemyAlert2.y;
    _3377 = _enemyAlert2.z;
    _3378 = _enemyAlert2.w;
    // [sem: expr_sat]
    _3382 = saturate(dot(float4((_3339.x * ((float)((bool)(_3350)))), (_3339.y * ((float)((bool)(and(_3358, _3350))))), (_3339.z * ((float)((bool)(_3358)))), (_3339.w * ((float)((bool)(and(_3358, _3344)))))), float4(_3375, _3376, _3377, _3378)) + dot(float4((_3339.x * ((float)((bool)(_3344)))), (_3339.y * ((float)((bool)(and(_3346, _3344))))), (_3339.z * ((float)((bool)(_3346)))), (_3339.w * ((float)((bool)(and(_3346, _3350)))))), float4(_3369, _3370, _3371, _3372))) * saturate(sqrt((_3313 * _3313) + (_3312 * _3312)) * 20.0f);
    _3384 = (_3382 * _3382) * _3382;
    _3395 = ((_3384 * ((select(_3272, 0.099898756f, 0.08437622f) / _3278) - _3250)) + _3250);
    _3396 = ((_3384 * ((select(_3272, 0.027320895f, 0.030713456f) / _3278) - _3251)) + _3251);
    _3397 = ((_3384 * ((select(_3272, 0.048171826f, 0.07036011f) / _3278) - _3252)) + _3252);
  } else {
    _3395 = _3250;
    _3396 = _3251;
    _3397 = _3252;
  }
  _3398 = (uint)(SV_Position.y);
  _3400 = _etcParams.y;
  if (_3400 == 1.0f) {
    _3411 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _3398, 0)))).x) & 127)))) + 0.5f);
  } else {
    _3411 = 1.0f;
  }
  _3413 = _localToneMappingParams.w;
  _3414 = (_3413 > 0.0f);
  if (_3414) {
    _3417 = _exposure0.x;
    _3419 = _userImageAdjust.z;
    _3420 = _3419 * _3417;
    _3443 = _slopeParams.x;
    _3444 = _slopeParams.y;
    _3445 = _slopeParams.z;
    _3447 = _offsetParams.x;
    _3448 = _offsetParams.y;
    _3449 = _offsetParams.z;
    _3451 = _powerParams.x;
    _3452 = _powerParams.y;
    _3453 = _powerParams.z;
    _3469 = exp2(log2(max(0.0f, (((_3420 * max(0.0f, (((_3395 * 1.70505f) - (_3396 * 0.62179f)) - (_3397 * 0.08326f)))) * _3443) + _3447))) * _3451);
    _3470 = exp2(log2(max(0.0f, (((max(0.0f, (((_3396 * 1.1408f) - (_3395 * 0.13026f)) - (_3397 * 0.01055f))) * _3420) * _3444) + _3448))) * _3452);
    _3471 = exp2(log2(max(0.0f, (((max(0.0f, (((_3395 * -0.024f) - (_3396 * 0.12897f)) + (_3397 * 1.15297f))) * _3420) * _3445) + _3449))) * _3453);
    _3472 = _powerParams.w;
    _3473 = dot(float3(_3469, _3470, _3471), float3(0.212671f, 0.71516f, 0.072169f));
    _3480 = ((_3469 - _3473) * _3472) + _3473;
    _3481 = ((_3470 - _3473) * _3472) + _3473;
    _3482 = ((_3471 - _3473) * _3472) + _3473;
    _3501 = min(max(log2(mad(_3482, 0.079223745f, mad(_3481, 0.0784336f, (_3480 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _3502 = min(max(log2(mad(_3482, 0.07916613f, mad(_3481, 0.87846863f, (_3480 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _3503 = min(max(log2(mad(_3482, 0.879143f, mad(_3481, 0.0784336f, (_3480 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _3504 = _3501 * 0.060606062f;
    _3505 = _3502 * 0.060606062f;
    _3506 = _3503 * 0.060606062f;
    _3507 = _3504 * _3504;
    _3508 = _3505 * _3505;
    _3509 = _3506 * _3506;
    _3555 = min(0.0f, (-0.0f - (((_3501 * 0.0072181816f) + ((_3507 * 0.4298f) + (((_3507 * _3507) * ((31.96f - (_3501 * 2.4327273f)) + (_3507 * 15.5f))) - ((_3501 * 0.41624245f) * _3507)))) + -0.00232f)));
    _3556 = min(0.0f, (-0.0f - (((_3502 * 0.0072181816f) + ((_3508 * 0.4298f) + (((_3508 * _3508) * ((31.96f - (_3502 * 2.4327273f)) + (_3508 * 15.5f))) - ((_3502 * 0.41624245f) * _3508)))) + -0.00232f)));
    _3557 = min(0.0f, (-0.0f - (((_3503 * 0.0072181816f) + ((_3509 * 0.4298f) + (((_3509 * _3509) * ((31.96f - (_3503 * 2.4327273f)) + (_3509 * 15.5f))) - ((_3503 * 0.41624245f) * _3509)))) + -0.00232f)));
    _3558 = -0.0f - _3555;
    _3559 = -0.0f - _3556;
    _3560 = -0.0f - _3557;
    _3561 = dot(float3(_3558, _3559, _3560), float3(0.2126f, 0.7152f, 0.0722f));
    _3563 = _exposure2.x;
    _3565 = _nightToneParm;
    if (_3565 == 1) {
      _3569 = _time.w;
      _3578 = exp2(exp2(log2(abs((_3569 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _3579 = -0.79999995f / _3578;
      _3580 = -1.2f / _3578;
      _3581 = 0.20000005f / _3578;
      _3587 = saturate((_3563 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _3590 = saturate((_3563 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _3597 = (_3579 + 1.4f) + (_3590 * (-0.39999998f - _3579));
      _3598 = (_3580 + 1.6f) + (_3590 * (-0.6f - _3580));
      _3599 = (_3581 + 0.9f) + (_3590 * (0.5f - _3581));
      _3616 = (lerp(_3598, 1.2f, _3587));  // [sem: blended]
      _3617 = (lerp(_3597, 1.0f, _3587));  // [sem: blended]
      _3618 = (lerp(_3599, 1.4f, _3587));  // [sem: blended]
    } else {
      _3616 = ((saturate((_3563 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _3617 = 1.0f;  // [sem: blended]
      _3618 = 1.4f;  // [sem: blended]
    }
    _3628 = 1.0f - _3616;
    _3653 = ((exp2(log2(((saturate((_3555 * _3555) * _3558) * _3628) + _3616) * _3558) * _3617) - _3561) * _3618) + _3561;
    _3654 = ((exp2(log2(((saturate((_3556 * _3556) * _3559) * _3628) + _3616) * _3559) * _3617) - _3561) * _3618) + _3561;
    _3655 = ((exp2(log2(((saturate((_3557 * _3557) * _3560) * _3628) + _3616) * _3560) * _3617) - _3561) * _3618) + _3561;
    _3674 = saturate(exp2(log2(mad(_3655, -0.09902974f, mad(_3654, -0.09802088f, (_3653 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _3675 = saturate(exp2(log2(mad(_3655, -0.098961174f, mad(_3654, 1.1519032f, (_3653 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _3676 = saturate(exp2(log2(mad(_3655, 1.1510737f, mad(_3654, -0.09804345f, (_3653 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _3677 = _etcParams.z;
    if (_3677 == 0.0f) {
      _3680 = _etcParams.w;
      _3682 = 1.0f - abs(_3680);
      _3686 = saturate(_3680);  // [sem: _3680_sat]
      _3687 = (_3682 * _3674) + _3686;
      _3688 = (_3682 * _3675) + _3686;
      _3689 = (_3682 * _3676) + _3686;
      _3691 = _colorGradingParams.w;
      if (_3691 > 0.0f) {
        _3694 = saturate(_3691);  // [sem: _3691_sat]
        _3711 = (((max(0.0f, (1.0f - _3687)) - _3687) * _3694) + _3687);
        _3712 = (((max(0.0f, (1.0f - _3688)) - _3688) * _3694) + _3688);
        _3713 = (((max(0.0f, (1.0f - _3689)) - _3689) * _3694) + _3689);
      } else {
        _3711 = _3687;
        _3712 = _3688;
        _3713 = _3689;
      }
      _3714 = _userImageAdjust.x;
      _3715 = _userImageAdjust.y;
      _3719 = _3715 + 1.0f;
      _3723 = _3714 + 0.5f;
      _3724 = ((_3711 + -0.5f) * _3719) + _3723;
      _3725 = ((_3712 + -0.5f) * _3719) + _3723;
      _3726 = ((_3713 + -0.5f) * _3719) + _3723;
      _3728 = _colorBlind0.x;
      _3729 = _colorBlind0.y;
      _3730 = _colorBlind0.z;
      _3732 = _colorBlind1.x;
      _3733 = _colorBlind1.y;
      _3734 = _colorBlind1.z;
      _3736 = _colorBlind2.x;
      _3737 = _colorBlind2.y;
      _3738 = _colorBlind2.z;
      _3751 = _userImageAdjust.w;
      _3756 = 2.2f / ((min(max(_3751, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _3767 = exp2(log2(saturate(mad(_3730, _3726, mad(_3729, _3725, (_3728 * _3724))))) * _3756);
      _3768 = exp2(log2(saturate(mad(_3734, _3726, mad(_3733, _3725, (_3732 * _3724))))) * _3756);
      _3769 = exp2(log2(saturate(mad(_3738, _3726, mad(_3737, _3725, (_3736 * _3724))))) * _3756);
    } else {
      _3767 = _3674;
      _3768 = _3675;
      _3769 = _3676;
    }
  } else {
    _3767 = _3395;
    _3768 = _3396;
    _3769 = _3397;
  }
  if (_3400 > 1.0f) {
    _3778 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _3779 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _3783 = saturate(1.0f - (dot(float2(_3778, _3779), float2(_3778, _3779)) * saturate(_3400 + -1.0f)));  // [sem: expr_sat]
    _3788 = (_3783 * _3767);
    _3789 = (_3783 * _3768);
    _3790 = (_3783 * _3769);
  } else {
    _3788 = _3767;
    _3789 = _3768;
    _3790 = _3769;
  }
  _3791 = _etcParams.z;
  if (and(_3414, (_3791 > 0.0f))) {
    _3820 = select((_3788 <= 0.0031308f), (_3788 * 12.92f), (((pow(_3788, 0.41666666f)) * 1.055f) + -0.055f));
    _3821 = select((_3789 <= 0.0031308f), (_3789 * 12.92f), (((pow(_3789, 0.41666666f)) * 1.055f) + -0.055f));
    _3822 = select((_3790 <= 0.0031308f), (_3790 * 12.92f), (((pow(_3790, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _3820 = _3788;
    _3821 = _3789;
    _3822 = _3790;
  }
  if (!(!(_3400 >= 1.0f))) {
    _3826 = _viewDir.w;
    _3827 = (float)((uint)((uint)(_3398)));
    if (!(_3827 < _3826)) {
      _3831 = _screenSizeAndInvSize.y;
      if (!(_3827 >= (_3831 - _3826))) {
        _3836 = _3820;
        _3837 = _3821;
        _3838 = _3822;
      } else {
        _3836 = 0.0f;
        _3837 = 0.0f;
        _3838 = 0.0f;
      }
    } else {
      _3836 = 0.0f;
      _3837 = 0.0f;
      _3838 = 0.0f;
    }
  } else {
    _3836 = _3820;
    _3837 = _3821;
    _3838 = _3822;
  }
  _3848 = exp2(log2(_3836 * 0.0001f) * 0.15930176f);
  _3849 = exp2(log2(_3837 * 0.0001f) * 0.15930176f);
  _3850 = exp2(log2(_3838 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_3848 * 18.6875f) + 1.0f)) * ((_3848 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_3849 * 18.6875f) + 1.0f)) * ((_3849 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_3850 * 18.6875f) + 1.0f)) * ((_3850 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _3411;
  return SV_Target;
}
