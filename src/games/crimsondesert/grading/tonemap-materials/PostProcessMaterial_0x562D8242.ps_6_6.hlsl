struct PostProcessMemoryRead_CDStruct {
  float _memoryReadProgress;
  float _memoryReadBackgroundOpacity;
  float _memoryOpacity;
  float _enemyBossOpacity;
  uint _noiseTex;
  uint _auraTex;
  uint _glitchTex;
  float _radius;
  float _squareSize;
  float _maskThreshold;
  float3 _cubeSpaceSkyColor;
  float _cubeSpaceGradientRatio;
  float _cubeSpaceEffectRatio;
  float _cubeSpaceSpeedRatio;
  float _tempCubeSpaceRatio;
  float _fishEyeMaxPower;
  float _vignetteIntensity;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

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

struct BindlessParameters_PostProcessMemoryRead_CD {
  PostProcessMemoryRead_CDStruct BindlessParameters_PostProcessMemoryRead_CD;
};

typedef BindlessParameters_PostProcessMemoryRead_CD BindlessParameters_PostProcessMemoryRead_CD_t;
ConstantBuffer<BindlessParameters_PostProcessMemoryRead_CD_t> BindlessParameters_PostProcessMemoryRead_CD[] : register(b0, space100);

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
  int _31;
  float _33;
  float _34;
  float _35;
  float _37;
  float _39;
  int _41;
  float _48;
  float _49;
  float _140;
  float _141;
  float _144;
  float _145;
  float _383;
  int _384;
  float _444;
  float _619;
  float _620;
  float _621;
  bool _653;
  float _654;
  float _655;
  float _656;
  float _822;
  float _823;
  float _824;
  float _825;
  int _826;
  float _831;
  float _832;
  float _833;
  float _834;
  int _835;
  float _840;
  float _841;
  float _842;
  float _843;
  int _844;
  float _1346;
  float _1347;
  float _1348;
  float _1349;
  float _1413;
  float _1414;
  float _1415;
  float _1476;
  float _1538;
  float _1539;
  float _1540;
  float _1541;
  float _1542;
  float _1543;
  float _1544;
  bool _1605;
  float _1622;
  float _1623;
  float _1624;
  float _1634;
  float _1830;
  float _1831;
  float _1832;
  float _1966;
  float _1967;
  float _1968;
  float _1969;
  float _1970;
  float _2107;
  float _2358;
  float _2359;
  float _2360;
  float _2408;
  float _2409;
  float _2410;
  float _2467;
  float _2672;
  float _2673;
  float _2674;
  float _2767;
  float _2768;
  float _2769;
  float _2823;
  float _2824;
  float _2825;
  float _2844;
  float _2845;
  float _2846;
  float _2876;
  float _2877;
  float _2878;
  float _2892;
  float _2893;
  float _2894;
  int _52;
  float _59;
  float _60;
  int _63;
  float _70;
  float _71;
  float _74;
  float _76;
  float _79;
  float _80;
  float _81;
  float _82;
  int _83;
  float _90;
  float _91;
  int _92;
  float _99;
  float _100;
  float _101;
  float _105;
  float _110;
  float _114;
  float _123;
  float _129;
  float _134;
  float _149;
  float _150;
  float _159;
  float _162;
  float _163;
  float4 _171;
  float _184;
  float _185;
  float _186;
  float _188;
  float _189;
  float _190;
  float _191;
  float _193;
  float _195;
  float _196;
  float _198;
  float _199;
  float _200;
  float _201;
  float _203;
  float _204;
  float _205;
  float _206;
  float _208;
  float _209;
  float _210;
  float _211;
  float _213;
  float _214;
  float _215;
  float _216;
  float _232;
  float _233;
  float _234;
  float _235;
  float _237;
  float _238;
  float _239;
  float _240;
  float _242;
  float _243;
  float _244;
  float _245;
  float _247;
  float _248;
  float _249;
  float _250;
  float _252;
  float _253;
  float _254;
  float _255;
  float _271;
  float _272;
  float _273;
  float _274;
  float _276;
  float _277;
  float _278;
  float _279;
  float4 _282;
  float _292;
  float _293;
  float _294;
  float _319;
  float _320;
  float _321;
  int _323;
  float _330;
  float _331;
  float _334;
  float _335;
  float _336;
  int _337;
  float _344;
  float _345;
  float _356;
  int _357;
  float _364;
  float _365;
  float _370;
  float _371;
  float _372;
  float _375;
  float _379;
  float _380;
  float _381;
  float _391;
  float _395;
  float _400;
  float _404;
  float _409;
  float _413;
  float _421;
  float _422;
  float _423;
  float _424;
  float _425;
  float _426;
  float _436;
  float _440;
  int _441;
  float _448;
  float _449;
  float _450;
  float _451;
  float _455;
  float _460;
  float _464;
  float _469;
  float _473;
  float _481;
  float _482;
  float _483;
  float _484;
  float _485;
  float _486;
  float _487;
  float _488;
  float _489;
  float _490;
  float _493;
  float _496;
  float _498;
  float _502;
  float _508;
  float _509;
  float _517;
  float _521;
  float _527;
  float _528;
  float _537;
  float _541;
  float _547;
  float _548;
  float _556;
  float _558;
  float _560;
  float _562;
  float _567;
  float _568;
  float _569;
  float _570;
  float _571;
  float _572;
  float _574;
  float _578;
  float _581;
  float _585;
  float _588;
  float _589;
  float _592;
  float _593;
  float _594;
  float _595;
  float _596;
  int _603;
  float _610;
  float _611;
  float _629;
  int _630;
  float _637;
  float _638;
  float _639;
  float _640;
  float _641;
  float _642;
  float _658;
  float _659;
  float _660;
  float _661;
  float _662;
  float _663;
  float _664;
  float _665;
  float _667;
  int _670;
  int _677;
  int _678;
  float4 _685;
  int _691;
  float _698;
  float _699;
  float _700;
  uint2 _706;
  int _723;
  int _724;
  float _731;
  float _732;
  int _733;
  float _740;
  float _741;
  float _744;
  float _747;
  float _748;
  float _749;
  float _750;
  float _751;
  float _752;
  float _753;
  float _754;
  float _755;
  float _756;
  float _759;
  float _762;
  float _765;
  float _768;
  float _771;
  float _774;
  float _781;
  float _782;
  float _783;
  float _790;
  float _791;
  float _792;
  float _795;
  float _798;
  float _801;
  int _806;
  float _813;
  float _814;
  float _815;
  float _816;
  float _817;
  float _818;
  float _819;
  float _820;
  int _828;
  int _837;
  float _845;
  float _846;
  float _847;
  float _851;
  float _852;
  float _853;
  float _867;
  float _868;
  float _875;
  float _876;
  float _877;
  float _888;
  bool _889;
  float _890;
  float _891;
  float _892;
  float _893;
  int _894;
  float _904;
  float _905;
  float _906;
  float _908;
  float _909;
  float _910;
  float _912;
  float _913;
  float _914;
  float _916;
  float _917;
  float _918;
  float _920;
  float _921;
  float _922;
  float _934;
  float _939;
  float _940;
  float _942;
  float _943;
  float _944;
  float _945;
  float _946;
  float _947;
  float _956;
  float _958;
  float _959;
  float _961;
  float _963;
  float _964;
  float _965;
  float _971;
  float _972;
  float _984;
  float _985;
  float _986;
  float _987;
  float _988;
  float4 _993;
  float4 _997;
  float _1007;
  float _1008;
  float _1009;
  int _1037;
  float _1044;
  float _1045;
  float _1047;
  float _1054;
  float _1055;
  float _1056;
  float _1059;
  float _1060;
  float4 _1065;
  float4 _1069;
  float _1079;
  float _1080;
  float _1081;
  int _1109;
  float _1116;
  float _1117;
  float _1119;
  float _1126;
  float _1127;
  float _1128;
  float _1131;
  float _1132;
  float4 _1137;
  float4 _1141;
  float _1151;
  float _1152;
  float _1153;
  int _1181;
  float _1188;
  float _1189;
  float _1191;
  float _1198;
  float _1199;
  float _1200;
  float _1203;
  float _1204;
  float4 _1209;
  float4 _1213;
  float _1223;
  float _1224;
  float _1225;
  int _1253;
  float _1260;
  float _1261;
  float _1263;
  float _1270;
  float _1271;
  float _1272;
  float _1275;
  float _1276;
  float4 _1281;
  float4 _1285;
  float _1295;
  float _1296;
  float _1297;
  int _1325;
  float _1332;
  float _1333;
  float _1335;
  float4 _1352;
  float _1362;
  float _1363;
  float _1364;
  int _1392;
  float _1399;
  float _1400;
  float _1402;
  int _1416;
  float _1423;
  float _1424;
  int _1425;
  float _1432;
  float _1433;
  int _1442;
  int _1446;
  int _1448;
  int _1452;
  float _1459;
  float _1460;
  int _1463;
  int _1466;
  float _1473;
  float _1474;
  int _1477;
  float _1484;
  float _1485;
  float _1489;
  int _1493;
  int _1497;
  int _1501;
  int _1503;
  float _1508;
  int _1513;
  int _1520;
  int _1521;
  float4 _1528;
  float _1531;
  float _1533;
  float _1536;
  float _1549;
  float _1550;
  float _1551;
  float _1552;
  float _1561;
  float _1562;
  float _1564;
  float4 _1572;
  float _1581;
  float _1582;
  float _1583;
  float _1584;
  float _1591;
  int _1598;
  int _1602;
  float _1611;
  float _1613;
  float _1614;
  int _1626;
  int _1630;
  float _1638;
  float _1639;
  float _1640;
  int _1642;
  float _1646;
  float _1647;
  float _1655;
  float _1657;
  float _1658;
  float _1659;
  float _1660;
  float _1662;
  float _1663;
  float _1664;
  float _1665;
  float _1667;
  float _1668;
  float _1669;
  float _1670;
  float _1672;
  float _1673;
  float _1674;
  float _1675;
  float _1691;
  float _1692;
  float _1694;
  float _1698;
  int _1703;
  int _1710;
  int _1711;
  float4 _1718;
  float _1721;
  float _1722;
  float _1736;
  float _1737;
  int _1740;
  int _1747;
  int _1748;
  float4 _1755;
  float _1760;
  float _1761;
  float _1762;
  float _1766;
  float _1770;
  float _1773;
  float _1776;
  float _1785;
  float _1788;
  float _1794;
  float _1796;
  float _1798;
  float _1815;
  float _1816;
  int _1833;
  float _1840;
  float _1841;
  float _1845;
  float _1846;
  float _1847;
  float _1848;
  float _1849;
  float _1850;
  float _1858;
  float _1859;
  float _1861;
  float _1862;
  int _1872;
  float _1874;
  float _1875;
  float _1884;
  int _1894;
  int _1901;
  int _1902;
  float4 _1909;
  float _1914;
  float _1915;
  float _1921;
  float _1922;
  float _1923;
  float _1930;
  float _1931;
  float _1932;
  float _1938;
  float _1940;
  float _1941;
  float _1947;
  float _1962;
  int _1975;
  float _1985;
  float _1986;
  uint _1991;
  uint _1992;
  uint4 _1994;
  float4 _1997;
  float _2015;
  float _2016;
  float _2017;
  float _2019;
  float _2020;
  float _2021;
  float _2022;
  float _2025;
  float _2026;
  float _2029;
  float _2030;
  float _2034;
  float _2036;
  float _2037;
  float _2038;
  float _2039;
  float _2041;
  float _2044;
  float _2045;
  float _2046;
  float _2047;
  float _2056;
  float _2060;
  float _2064;
  float _2066;
  float _2071;
  float _2072;
  float _2073;
  float _2078;
  float _2079;
  float _2081;
  float _2082;
  float _2087;
  int _2092;
  int _2096;
  int _2103;
  float _2121;
  float _2130;
  float _2131;
  float _2132;
  float _2133;
  float _2134;
  float _2135;
  float _2146;
  float _2147;
  float _2148;
  float _2149;
  float _2150;
  float _2151;
  float _2158;
  float _2162;
  float4 _2169;
  float _2174;
  float _2175;
  float _2177;
  float _2182;
  float _2186;
  float _2187;
  float _2188;
  float _2196;
  float _2205;
  float _2214;
  float _2217;
  float _2224;
  float _2231;
  float _2235;
  float _2239;
  int _2243;
  bool _2245;
  int _2249;
  float _2260;
  float _2261;
  float _2262;
  float _2263;
  float _2264;
  float _2265;
  float _2267;
  float _2268;
  float _2269;
  float _2271;
  float _2272;
  float _2273;
  float _2275;
  float _2276;
  float _2277;
  float _2279;
  float _2280;
  float _2281;
  float _2293;
  float _2294;
  float _2298;
  float _2300;
  float _2302;
  float _2304;
  float _2308;
  float _2309;
  float _2310;
  float _2322;
  float _2328;
  float _2330;
  float _2337;
  float _2338;
  float _2346;
  float _2351;
  int _2362;
  float4 _2367;
  float _2372;
  float _2377;
  float _2383;
  float _2384;
  float _2385;
  int _2395;
  float _2402;
  float _2403;
  float _2411;
  float _2412;
  float _2419;
  int _2424;
  float _2431;
  float _2432;
  int _2434;
  float _2441;
  float _2442;
  float _2444;
  float _2451;
  float _2452;
  float _2453;
  uint _2454;
  float _2456;
  float _2469;
  bool _2470;
  float _2473;
  float _2475;
  float _2476;
  float _2499;
  float _2500;
  float _2501;
  float _2503;
  float _2504;
  float _2505;
  float _2507;
  float _2508;
  float _2509;
  float _2525;
  float _2526;
  float _2527;
  float _2528;
  float _2529;
  float _2536;
  float _2537;
  float _2538;
  float _2557;
  float _2558;
  float _2559;
  float _2560;
  float _2561;
  float _2562;
  float _2563;
  float _2564;
  float _2565;
  float _2611;
  float _2612;
  float _2613;
  float _2614;
  float _2615;
  float _2616;
  float _2617;
  float _2619;
  int _2621;
  float _2625;
  float _2634;
  float _2635;
  float _2636;
  float _2637;
  float _2643;
  float _2646;
  float _2653;
  float _2654;
  float _2655;
  float _2684;
  float _2709;
  float _2710;
  float _2711;
  float _2730;
  float _2731;
  float _2732;
  float _2733;
  float _2736;
  float _2738;
  float _2742;
  float _2743;
  float _2744;
  float _2745;
  float _2747;
  float _2750;
  float _2770;
  float _2771;
  float _2775;
  float _2779;
  float _2780;
  float _2781;
  float _2782;
  float _2784;
  float _2785;
  float _2786;
  float _2788;
  float _2789;
  float _2790;
  float _2792;
  float _2793;
  float _2794;
  float _2807;
  float _2812;
  float _2834;
  float _2835;
  float _2839;
  float _2847;
  float _2882;
  float _2883;
  float _2887;
  float _2904;
  float _2905;
  float _2906;
  int __loop_jump_target = -1;
  _31 = _materialIndex;
  _33 = _srcTargetSizeAndInv.x;
  _34 = _srcTargetSizeAndInv.y;
  _35 = _33 / _34;
  _37 = _srcTargetSizeAndInv.x;
  _39 = _srcTargetSizeAndInv.y;
  _41 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _48 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_41 < (uint)170000), _41, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._fishEyeMaxPower;
  _49 = WaveReadLaneFirst(_48);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  bool __branch_chain_0;
  if (_49 > 0.001f) {
    __branch_chain_0 = true;
  } else {
    _52 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
    _59 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_52 < (uint)170000), _52, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._fishEyeMaxPower;
    _60 = WaveReadLaneFirst(_59);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
    if (_60 < -0.001f) {
      __branch_chain_0 = true;
    } else {
      _144 = TEXCOORD.x;
      _145 = TEXCOORD.y;
      __branch_chain_0 = false;
    }
  }
  if (__branch_chain_0) {
    _63 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
    _70 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_63 < (uint)170000), _63, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._memoryReadProgress;
    _71 = WaveReadLaneFirst(_70);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
    [branch]
    if (!(!(_71 >= 0.001f))) {
      _74 = 0.5f / _35;
      _76 = _srcTargetSizeAndInv.x;
      _79 = ((_37 * TEXCOORD.x) / _76) + -0.5f;
      _80 = ((_39 * TEXCOORD.y) / _76) - _74;
      _81 = dot(float2(_79, _80), float2(_79, _80));
      _82 = sqrt(_81);
      _83 = WaveReadLaneFirst(_31);
      // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
      _90 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_83 < (uint)170000), _83, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._fishEyeMaxPower;
      _91 = WaveReadLaneFirst(_90);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
      _92 = WaveReadLaneFirst(_31);
      // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
      _99 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_92 < (uint)170000), _92, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._memoryReadProgress;
      _100 = WaveReadLaneFirst(_99);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
      _101 = _100 * _91;
      if (_101 > 0.0f) {
        _105 = sqrt(dot(float2(0.5f, _74), float2(0.5f, _74)));
        _110 = tan(_101 * _82) * (rsqrt(_81) * _105);
        _114 = tan(_105 * _101);
        _140 = (((_110 * _79) / _114) + 0.5f);
        _141 = (((_110 * _80) / _114) + _74);
      } else {
        if (_101 < 0.0f) {
          _123 = select((_35 < 1.0f), 0.5f, _74);
          _129 = atan((_101 * _82) * -10.0f) * (rsqrt(_81) * _123);
          _134 = atan((_101 * -10.0f) * _123);
          _140 = (((_129 * _79) / _134) + 0.5f);
          _141 = (((_129 * _80) / _134) + _74);
        } else {
          _140 = 0.0f;
          _141 = 0.0f;
        }
      }
      _144 = _140;
      _145 = (_141 * _35);
    } else {
      _144 = TEXCOORD.x;
      _145 = TEXCOORD.y;
    }
  }
  _149 = _bufferSizeAndInvSize.x;
  _150 = _bufferSizeAndInvSize.y;
  _159 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_144, _145));  // [sem: _3__36__0__0__g_depth_sample]
  _162 = _bufferSizeAndInvSize.x;
  _163 = _bufferSizeAndInvSize.y;
  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _171 = __3__36__0__0__g_gbufferNormal.Load(int3(((int)((uint)((_162 * _144) + -0.5f))), ((int)((uint)((_163 * _145) + -0.5f))), 0));
  _184 = (saturate(_171.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _185 = (saturate(_171.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _186 = (saturate(_171.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _188 = rsqrt(dot(float3(_184, _185, _186), float3(_184, _185, _186)));  // [sem: invLength]
  _189 = _188 * _184;
  _190 = _188 * _185;
  _191 = _186 * _188;
  _193 = (_144 * 2.0f) + -1.0f;
  _195 = 1.0f - (_145 * 2.0f);
  _196 = max(1e-07f, _159.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
  _198 = _invViewProj[0].x;
  _199 = _invViewProj[1].x;
  _200 = _invViewProj[2].x;
  _201 = _invViewProj[3].x;
  _203 = _invViewProj[0].y;
  _204 = _invViewProj[1].y;
  _205 = _invViewProj[2].y;
  _206 = _invViewProj[3].y;
  _208 = _invViewProj[0].z;
  _209 = _invViewProj[1].z;
  _210 = _invViewProj[2].z;
  _211 = _invViewProj[3].z;
  _213 = _invViewProj[0].w;
  _214 = _invViewProj[1].w;
  _215 = _invViewProj[2].w;
  _216 = _invViewProj[3].w;
  _232 = mad(_211, _196, mad(_206, _195, (_201 * _193))) + _216;
  _233 = (mad(_208, _196, mad(_203, _195, (_198 * _193))) + _213) / _232;
  _234 = (mad(_209, _196, mad(_204, _195, (_199 * _193))) + _214) / _232;
  _235 = (mad(_210, _196, mad(_205, _195, (_200 * _193))) + _215) / _232;
  _237 = _invViewProjRelative[0].x;
  _238 = _invViewProjRelative[1].x;
  _239 = _invViewProjRelative[2].x;
  _240 = _invViewProjRelative[3].x;
  _242 = _invViewProjRelative[0].y;
  _243 = _invViewProjRelative[1].y;
  _244 = _invViewProjRelative[2].y;
  _245 = _invViewProjRelative[3].y;
  _247 = _invViewProjRelative[0].z;
  _248 = _invViewProjRelative[1].z;
  _249 = _invViewProjRelative[2].z;
  _250 = _invViewProjRelative[3].z;
  _252 = _invViewProjRelative[0].w;
  _253 = _invViewProjRelative[1].w;
  _254 = _invViewProjRelative[2].w;
  _255 = _invViewProjRelative[3].w;
  _271 = mad(_250, _196, mad(_245, _195, (_240 * _193))) + _255;
  _272 = (mad(_247, _196, mad(_242, _195, (_237 * _193))) + _252) / _271;
  _273 = (mad(_248, _196, mad(_243, _195, (_238 * _193))) + _253) / _271;
  _274 = (mad(_249, _196, mad(_244, _195, (_239 * _193))) + _254) / _271;
  _276 = rsqrt(dot(float3(_272, _273, _274), float3(_272, _273, _274)));  // [sem: invLength]
  _277 = _276 * _272;
  _278 = _276 * _273;
  _279 = _276 * _274;
  _282 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_144, _145));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _292 = (pow(_282.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _293 = (pow(_282.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _294 = (pow(_282.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _319 = exp2(log2(max(0.0f, (_292 + -0.8359375f)) / (18.851562f - (_292 * 18.6875f))) * 6.277395f) * 10000.0f;
  _320 = exp2(log2(max(0.0f, (_293 + -0.8359375f)) / (18.851562f - (_293 * 18.6875f))) * 6.277395f) * 10000.0f;
  _321 = exp2(log2(max(0.0f, (_294 + -0.8359375f)) / (18.851562f - (_294 * 18.6875f))) * 6.277395f) * 10000.0f;
  _323 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _330 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_323 < (uint)170000), _323, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._cubeSpaceEffectRatio;
  _331 = WaveReadLaneFirst(_330);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  if (!(!(_331 >= 0.001f))) {
    _334 = _viewPosPrev.z;
    _335 = _viewPosPrev.y;
    _336 = _viewPosPrev.x;
    _337 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
    _344 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_337 < (uint)170000), _337, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._cubeSpaceGradientRatio;
    _345 = WaveReadLaneFirst(_344);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
    _356 = _time.x;
    _357 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
    _364 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_357 < (uint)170000), _357, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._cubeSpaceSpeedRatio;
    _365 = WaveReadLaneFirst(_364);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
    _370 = _viewDir.x;
    _371 = _viewDir.y;
    _372 = _viewDir.z;
    _375 = rsqrt(dot(float3(_370, _371, _372), float3(_370, _371, _372))) * frac((_365 * _356) + -0.005f);  // [sem: invLength]
    _379 = (frac(_336 * 0.01f) + 2000.0f) + (_375 * _370);
    _380 = (frac(_335 * 0.01f) + 2000.0f) + (_375 * _371);
    _381 = (frac(_334 * 0.01f) + 2000.0f) + (_375 * _372);
    _383 = 1.0f;
    _384 = 0;
    while(true) {
      _391 = ((_383 * _277) + _379) * 4.0f;
      _395 = frac(abs(_391));
      _400 = ((_383 * _278) + _380) * 4.0f;
      _404 = frac(abs(_400));
      _409 = ((_383 * _279) + _381) * 4.0f;
      _413 = frac(abs(_409));
      _421 = abs((select((_391 >= (-0.0f - _391)), _395, (-0.0f - _395)) * 0.25f) + -0.125f) + -0.0005f;
      _422 = abs((select((_400 >= (-0.0f - _400)), _404, (-0.0f - _404)) * 0.25f) + -0.125f) + -0.0005f;
      _423 = abs((select((_409 >= (-0.0f - _409)), _413, (-0.0f - _413)) * 0.25f) + -0.125f) + -0.0005f;
      _424 = max(_421, 0.0f);
      _425 = max(_422, 0.0f);
      _426 = max(_423, 0.0f);
      _436 = min(max(_421, max(_422, _423)), 0.0f) + sqrt(((_425 * _425) + (_424 * _424)) + (_426 * _426));
      if (!(_436 < (_383 * 0.001f))) {
        _440 = _436 + _383;
        _441 = (int)(_384) + (int)(1);
        if ((int)_441 < (int)50) {
          _383 = _440;
          _384 = _441;
          continue;
        } else {
          _444 = _440;
        }
      } else {
        _444 = _383;
      }
      break;
      break;
    }
    _448 = (_444 * _277) + _379;
    _449 = (_444 * _278) + _380;
    _450 = (_444 * _279) + _381;
    _451 = _448 * 4.0f;
    _455 = frac(abs(_451));
    _460 = _449 * 4.0f;
    _464 = frac(abs(_460));
    _469 = _450 * 4.0f;
    _473 = frac(abs(_469));
    _481 = abs((select((_451 >= (-0.0f - _451)), _455, (-0.0f - _455)) * 0.25f) + -0.125f) + -0.0005f;
    _482 = abs((select((_460 >= (-0.0f - _460)), _464, (-0.0f - _464)) * 0.25f) + -0.125f) + -0.0005f;
    _483 = abs((select((_469 >= (-0.0f - _469)), _473, (-0.0f - _473)) * 0.25f) + -0.125f) + -0.0005f;
    _484 = max(_481, 0.0f);
    _485 = max(_482, 0.0f);
    _486 = max(_483, 0.0f);
    _487 = _484 * _484;
    _488 = _485 * _485;
    _489 = _488 + _487;
    _490 = _486 * _486;
    _493 = max(_482, _483);
    _496 = min(max(_481, _493), 0.0f) + sqrt(_489 + _490);
    _498 = (_448 + 0.001f) * 4.0f;
    _502 = frac(abs(_498));
    _508 = abs((select((_498 >= (-0.0f - _498)), _502, (-0.0f - _502)) * 0.25f) + -0.125f) + -0.0005f;
    _509 = max(_508, 0.0f);
    _517 = (_449 + 0.001f) * 4.0f;
    _521 = frac(abs(_517));
    _527 = abs((select((_517 >= (-0.0f - _517)), _521, (-0.0f - _521)) * 0.25f) + -0.125f) + -0.0005f;
    _528 = max(_527, 0.0f);
    _537 = (_450 + 0.001f) * 4.0f;
    _541 = frac(abs(_537));
    _547 = abs((select((_537 >= (-0.0f - _537)), _541, (-0.0f - _541)) * 0.25f) + -0.125f) + -0.0005f;
    _548 = max(_547, 0.0f);
    _556 = min(max(_508, _493), 0.0f) + (sqrt((_490 + _488) + (_509 * _509)) - _496);
    _558 = min(max(_481, max(_527, _483)), 0.0f) + (sqrt((_490 + _487) + (_528 * _528)) - _496);
    _560 = min(max(_481, max(_482, _547)), 0.0f) + (sqrt((_548 * _548) + _489) - _496);
    _562 = rsqrt(dot(float3(_556, _558, _560), float3(_556, _558, _560)));  // [sem: invLength]
    _567 = _sunDirection.x;
    _568 = _sunDirection.y;
    _569 = _sunDirection.z;
    _570 = -0.0f - _567;
    _571 = -0.0f - _568;
    _572 = -0.0f - _569;
    _574 = rsqrt(dot(float3(_570, _571, _572), float3(_570, _571, _572)));  // [sem: invLength]
    _578 = dot(float3((_562 * _556), (_562 * _558), (_562 * _560)), float3((_574 * _570), (_574 * _571), (_574 * _572)));
    _581 = saturate((_444 * 0.22222224f) + -0.11111112f);  // [sem: expr_sat]
    _585 = (_581 * _581) * (3.0f - (_581 * 2.0f));
    _588 = 1.0f - (_578 - (_585 * _578));
    _589 = _588 * _588;
    _592 = ((_589 * _589) * 0.2f) + 0.1f;
    _593 = _592 * _592;
    _594 = _593 * 0.7f;
    _595 = _593 * 0.4f;
    _596 = _593 * 0.1f;
    _603 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
    _610 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_603 < (uint)170000), _603, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._cubeSpaceEffectRatio;
    _611 = WaveReadLaneFirst(_610);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
    _619 = saturate((_594 - (_594 * _585)) * _611);  // [sem: expr_sat]
    _620 = saturate((_595 - (_595 * _585)) * _611);  // [sem: expr_sat]
    _621 = saturate((_596 - (_596 * _585)) * _611);  // [sem: expr_sat]
  } else {
    _619 = 0.0f;  // [sem: expr_sat]
    _620 = 0.0f;  // [sem: expr_sat]
    _621 = 0.0f;  // [sem: expr_sat]
  }
  if (or((_159.x < 1e-07f), (_159.x == 1.0f))) {
    _629 = exp2(log2(abs(_278)) * 0.5f);
    _630 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
    _637 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_630 < (uint)170000), _630, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._cubeSpaceSkyColor.x;
    // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
    _638 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_630 < (uint)170000), _630, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._cubeSpaceSkyColor.y;
    // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
    _639 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_630 < (uint)170000), _630, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._cubeSpaceSkyColor.z;
    _640 = WaveReadLaneFirst(_637);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
    _641 = WaveReadLaneFirst(_638);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
    _642 = WaveReadLaneFirst(_639);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
    _653 = false;
    _654 = (lerp(_619, _640, _629));  // [sem: blended]
    _655 = (lerp(_620, _641, _629));  // [sem: blended]
    _656 = (lerp(_621, _642, _629));  // [sem: blended]
  } else {
    _653 = true;
    _654 = _619;  // [sem: blended]
    _655 = _620;  // [sem: blended]
    _656 = _621;  // [sem: blended]
  }
  _658 = _exposure0.x;
  _659 = max(0.001f, _658);
  _660 = _654 / _659;
  _661 = _655 / _659;
  _662 = _656 / _659;
  _663 = 4.0f / _35;
  _664 = _663 * _144;
  _665 = _663 * _145;
  _667 = _time.x;
  _670 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _677 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_670 < (uint)170000), _670, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._noiseTex;
  _678 = WaveReadLaneFirst(_677);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  _685 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_678 < (uint)65000), _678, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_664, ((_667 * 0.1f) + _665)));
  _691 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _698 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_691 < (uint)170000), _691, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._memoryReadProgress;
  _699 = WaveReadLaneFirst(_698);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  _700 = _699 * (_685.y + -0.3f);
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_706.x, _706.y);
  _723 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_706.x))))))) + 0.5f) * ((_700 * 0.001f) + _144))), ((int)((((float)((int)((int)((float)((int)((int)(_706.y))))))) + 0.5f) * ((_700 * 0.02f) + _145))), 0)))).x) & 255;
  _724 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _731 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_724 < (uint)170000), _724, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._radius;
  _732 = WaveReadLaneFirst(_731);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  _733 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _740 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_733 < (uint)170000), _733, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._memoryReadProgress;
  _741 = WaveReadLaneFirst(_740);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  _744 = saturate(1.0f - _741) * _732;
  [branch]
  if (!(!(_744 >= 0.001f))) {
    _747 = ddx_coarse(_277);
    _748 = ddx_coarse(_278);
    _749 = ddx_coarse(_279);
    _750 = ddy_coarse(_277);
    _751 = ddy_coarse(_278);
    _752 = ddy_coarse(_279);
    _753 = ddx_coarse(_144);
    _754 = ddx_coarse(_145);
    _755 = ddy_coarse(_144);
    _756 = ddy_coarse(_145);
    _759 = (_751 * _191) - (_752 * _190);
    _762 = (_752 * _189) - (_750 * _191);
    _765 = (_750 * _190) - (_751 * _189);
    _768 = (_749 * _190) - (_748 * _191);
    _771 = (_747 * _191) - (_749 * _189);
    _774 = (_748 * _189) - (_747 * _190);
    _781 = (_755 * _768) + (_759 * _753);
    _782 = (_755 * _771) + (_762 * _753);
    _783 = (_755 * _774) + (_765 * _753);
    _790 = (_756 * _768) + (_759 * _754);
    _791 = (_756 * _771) + (_762 * _754);
    _792 = (_756 * _774) + (_754 * _765);
    _795 = max(dot(float3(_781, _782, _783), float3(_781, _782, _783)), dot(float3(_790, _791, _792), float3(_790, _791, _792)));
    _798 = rsqrt(select((!(_795 == 0.0f)), _795, 0.1f));  // [sem: rsqrt_val]
    _801 = _798 * _277;
    _806 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
    _813 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_806 < (uint)170000), _806, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._squareSize;
    _814 = WaveReadLaneFirst(_813);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
    _815 = _814 * _233;
    _816 = _814 * _234;
    _817 = _814 * _235;
    _818 = floor(_815);
    _819 = floor(_816);
    _820 = floor(_817);
    _822 = 10.0f;
    _823 = 0.0f;
    _824 = 0.0f;
    _825 = 0.0f;
    _826 = -1;
    while(true) {
      _831 = _822;
      _832 = _823;
      _833 = _824;
      _834 = _825;
      _835 = -1;
      while(true) {
        _840 = _831;
        _841 = _832;
        _842 = _833;
        _843 = _834;
        _844 = -1;
        while(true) {
          _845 = (float)((int)(_844));
          _846 = (float)((int)(_835));
          _847 = (float)((int)(_826));
          _851 = sin(_845 + _818);
          _852 = sin(_846 + _819);
          _853 = sin(_847 + _820);
          _867 = _time.x;
          _868 = _867 * 0.2f;
          _875 = sin(_868 * frac(sin(dot(float3(_851, _852, _853), float3(12.989f, 78.233f, 37.719f))) * 143758.55f)) + _845;
          _876 = sin(_868 * frac(sin(dot(float3(_851, _852, _853), float3(39.346f, 11.135f, 83.155f))) * 143758.55f)) + _846;
          _877 = sin(_868 * frac(sin(dot(float3(_851, _852, _853), float3(73.156f, 52.235f, 9.151f))) * 143758.55f)) + _847;
          _888 = max(abs((_818 - _815) + _875), max(abs((_819 - _816) + _876), abs((_820 - _817) + _877)));
          _889 = (_888 < _840);
          _890 = select(_889, _888, _840);
          _891 = select(_889, _875, _841);
          _892 = select(_889, _876, _842);
          _893 = select(_889, _877, _843);
          _894 = (int)(_844) + (int)(1);
          if (!(_894 == 2)) {
            _840 = _890;
            _841 = _891;
            _842 = _892;
            _843 = _893;
            _844 = _894;
            continue;
          }
          break;
          break;
        }
        _837 = (int)(_835) + (int)(1);
        if (!(_837 == 2)) {
          _831 = _890;
          _832 = _891;
          _833 = _892;
          _834 = _893;
          _835 = _837;
          continue;
        }
        break;
        break;
      }
      _828 = (int)(_826) + (int)(1);
      if (!(_828 == 2)) {
        _822 = _890;
        _823 = _891;
        _824 = _892;
        _825 = _893;
        _826 = _828;
        continue;
      }
      break;
      break;
    }
    _904 = (_891 + _818) / _814;
    _905 = (_892 + _819) / _814;
    _906 = (_893 + _820) / _814;
    _908 = _viewProj[0].x;
    _909 = _viewProj[1].x;
    _910 = _viewProj[3].x;
    _912 = _viewProj[0].y;
    _913 = _viewProj[1].y;
    _914 = _viewProj[3].y;
    _916 = _viewProj[0].z;
    _917 = _viewProj[1].z;
    _918 = _viewProj[3].z;
    _920 = _viewProj[0].w;
    _921 = _viewProj[1].w;
    _922 = _viewProj[3].w;
    _934 = mad(_918, _906, mad(_914, _905, (_910 * _904))) + _922;
    _939 = (((mad(_916, _906, mad(_912, _905, (_908 * _904))) + _920) / _934) * 0.5f) + 0.5f;
    _940 = 0.5f - (((mad(_917, _906, mad(_913, _905, (_909 * _904))) + _921) / _934) * 0.5f);
    _942 = _mainPosition.x;
    _943 = _mainPosition.y;
    _944 = _mainPosition.z;
    _945 = _904 - _942;
    _946 = _905 - _943;
    _947 = _906 - _944;
    // [sem: expr_sat]
    _956 = saturate(1.0f - ((1.0f - ((1.0f / max(1e-05f, _744)) * sqrt(dot(float3(_945, _946, _947), float3(_945, _946, _947))))) * 1.0152284f));
    _958 = 1.0f - saturate(_956);
    _959 = _956 * 0.5f;
    _961 = (_144 - _939) / _958;
    _963 = (_145 - _940) / _958;
    _964 = sin(_959);
    _965 = cos(_959);
    _971 = mad((-0.0f - _964), _963, (_965 * _961)) + _939;
    _972 = mad(_965, _963, (_964 * _961)) + _940;
    _984 = (saturate(_159.x * 1.5f) * 0.5f) * saturate(frac(sin(dot(float2(((float)((int)((int)((_149 + -1.0f) * saturate(_144))))), ((float)((int)((int)((_150 + -1.0f) * saturate(_145)))))), float2(12.9898f, 78.233f))) * 43758.547f) + 0.5f);
    _985 = _984 * mad((_798 * _783), _279, mad((_798 * _782), _278, (_801 * _781)));
    _986 = _985 * 0.8333334f;
    _987 = _984 * mad((_798 * _792), _279, mad((_798 * _791), _278, (_801 * _790)));
    _988 = _987 * 0.8333334f;
    // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _993 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_986 + _144), (_988 + _145)));
    // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _997 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_971 + _986), (_972 + _988)));
    _1007 = (pow(_997.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _1008 = (pow(_997.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _1009 = (pow(_997.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _1037 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
    _1044 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_1037 < (uint)170000), _1037, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._maskThreshold;
    _1045 = WaveReadLaneFirst(_1044);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
    _1047 = (float)((bool)(_993.w < _1045));
    _1054 = (_1047 * ((exp2(log2(max(0.0f, (_1007 + -0.8359375f)) / (18.851562f - (_1007 * 18.6875f))) * 6.277395f) * 4000.0f) - _660)) + _660;
    _1055 = (_1047 * ((exp2(log2(max(0.0f, (_1008 + -0.8359375f)) / (18.851562f - (_1008 * 18.6875f))) * 6.277395f) * 4000.0f) - _661)) + _661;
    _1056 = (_1047 * ((exp2(log2(max(0.0f, (_1009 + -0.8359375f)) / (18.851562f - (_1009 * 18.6875f))) * 6.277395f) * 4000.0f) - _662)) + _662;
    if (!(_993.w > 0.9f)) {
      _1059 = _985 * 0.6666667f;
      _1060 = _987 * 0.6666667f;
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _1065 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1059 + _144), (_1060 + _145)));
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _1069 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_971 + _1059), (_972 + _1060)));
      _1079 = (pow(_1069.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _1080 = (pow(_1069.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _1081 = (pow(_1069.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _1109 = WaveReadLaneFirst(_31);
      // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
      _1116 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_1109 < (uint)170000), _1109, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._maskThreshold;
      _1117 = WaveReadLaneFirst(_1116);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
      _1119 = (float)((bool)(_1065.w < _1117));
      _1126 = (_1119 * ((exp2(log2(max(0.0f, (_1079 + -0.8359375f)) / (18.851562f - (_1079 * 18.6875f))) * 6.277395f) * 4000.0f) - _1054)) + _1054;
      _1127 = (_1119 * ((exp2(log2(max(0.0f, (_1080 + -0.8359375f)) / (18.851562f - (_1080 * 18.6875f))) * 6.277395f) * 4000.0f) - _1055)) + _1055;
      _1128 = (_1119 * ((exp2(log2(max(0.0f, (_1081 + -0.8359375f)) / (18.851562f - (_1081 * 18.6875f))) * 6.277395f) * 4000.0f) - _1056)) + _1056;
      if (!(_1065.w > 0.9f)) {
        _1131 = _985 * 0.5f;
        _1132 = _987 * 0.5f;
        // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
        _1137 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1131 + _144), (_1132 + _145)));
        // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
        _1141 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_971 + _1131), (_972 + _1132)));
        _1151 = (pow(_1141.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
        _1152 = (pow(_1141.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
        _1153 = (pow(_1141.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
        _1181 = WaveReadLaneFirst(_31);
        // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
        _1188 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_1181 < (uint)170000), _1181, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._maskThreshold;
        _1189 = WaveReadLaneFirst(_1188);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
        _1191 = (float)((bool)(_1137.w < _1189));
        _1198 = (_1191 * ((exp2(log2(max(0.0f, (_1151 + -0.8359375f)) / (18.851562f - (_1151 * 18.6875f))) * 6.277395f) * 4000.0f) - _1126)) + _1126;
        _1199 = (_1191 * ((exp2(log2(max(0.0f, (_1152 + -0.8359375f)) / (18.851562f - (_1152 * 18.6875f))) * 6.277395f) * 4000.0f) - _1127)) + _1127;
        _1200 = (_1191 * ((exp2(log2(max(0.0f, (_1153 + -0.8359375f)) / (18.851562f - (_1153 * 18.6875f))) * 6.277395f) * 4000.0f) - _1128)) + _1128;
        if (!(_1137.w > 0.9f)) {
          _1203 = _985 * 0.33333334f;
          _1204 = _987 * 0.33333334f;
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1209 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1203 + _144), (_1204 + _145)));
          // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
          _1213 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_971 + _1203), (_972 + _1204)));
          _1223 = (pow(_1213.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1224 = (pow(_1213.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1225 = (pow(_1213.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
          _1253 = WaveReadLaneFirst(_31);
          // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
          _1260 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_1253 < (uint)170000), _1253, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._maskThreshold;
          _1261 = WaveReadLaneFirst(_1260);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
          _1263 = (float)((bool)(_1209.w < _1261));
          _1270 = (_1263 * ((exp2(log2(max(0.0f, (_1223 + -0.8359375f)) / (18.851562f - (_1223 * 18.6875f))) * 6.277395f) * 4000.0f) - _1198)) + _1198;
          _1271 = (_1263 * ((exp2(log2(max(0.0f, (_1224 + -0.8359375f)) / (18.851562f - (_1224 * 18.6875f))) * 6.277395f) * 4000.0f) - _1199)) + _1199;
          _1272 = (_1263 * ((exp2(log2(max(0.0f, (_1225 + -0.8359375f)) / (18.851562f - (_1225 * 18.6875f))) * 6.277395f) * 4000.0f) - _1200)) + _1200;
          if (!(_1209.w > 0.9f)) {
            _1275 = _985 * 0.16666667f;
            _1276 = _987 * 0.16666667f;
            // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
            _1281 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1275 + _144), (_1276 + _145)));
            // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
            _1285 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_971 + _1275), (_972 + _1276)));
            _1295 = (pow(_1285.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
            _1296 = (pow(_1285.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
            _1297 = (pow(_1285.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
            _1325 = WaveReadLaneFirst(_31);
            // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
            _1332 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_1325 < (uint)170000), _1325, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._maskThreshold;
            _1333 = WaveReadLaneFirst(_1332);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
            _1335 = (float)((bool)(_1281.w < _1333));
            _1346 = ((_1335 * ((exp2(log2(max(0.0f, (_1297 + -0.8359375f)) / (18.851562f - (_1297 * 18.6875f))) * 6.277395f) * 4000.0f) - _1272)) + _1272);
            _1347 = ((_1335 * ((exp2(log2(max(0.0f, (_1296 + -0.8359375f)) / (18.851562f - (_1296 * 18.6875f))) * 6.277395f) * 4000.0f) - _1271)) + _1271);
            _1348 = ((_1335 * ((exp2(log2(max(0.0f, (_1295 + -0.8359375f)) / (18.851562f - (_1295 * 18.6875f))) * 6.277395f) * 4000.0f) - _1270)) + _1270);
            _1349 = _1281.w;
          } else {
            _1346 = _1272;
            _1347 = _1271;
            _1348 = _1270;
            _1349 = _1209.w;
          }
        } else {
          _1346 = _1200;
          _1347 = _1199;
          _1348 = _1198;
          _1349 = _1137.w;
        }
      } else {
        _1346 = _1128;
        _1347 = _1127;
        _1348 = _1126;
        _1349 = _1065.w;
      }
    } else {
      _1346 = _1056;
      _1347 = _1055;
      _1348 = _1054;
      _1349 = _993.w;
    }
    _1352 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(_971, _972));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _1362 = (pow(_1352.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _1363 = (pow(_1352.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _1364 = (pow(_1352.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _1392 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
    _1399 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_1392 < (uint)170000), _1392, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._maskThreshold;
    _1400 = WaveReadLaneFirst(_1399);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
    _1402 = (float)((bool)(_1349 < _1400));
    _1413 = ((_1402 * ((exp2(log2(max(0.0f, (_1362 + -0.8359375f)) / (18.851562f - (_1362 * 18.6875f))) * 6.277395f) * 10000.0f) - _1348)) + _1348);
    _1414 = ((_1402 * ((exp2(log2(max(0.0f, (_1363 + -0.8359375f)) / (18.851562f - (_1363 * 18.6875f))) * 6.277395f) * 10000.0f) - _1347)) + _1347);
    _1415 = ((_1402 * ((exp2(log2(max(0.0f, (_1364 + -0.8359375f)) / (18.851562f - (_1364 * 18.6875f))) * 6.277395f) * 10000.0f) - _1346)) + _1346);
  } else {
    _1413 = _660;
    _1414 = _661;
    _1415 = _662;
  }
  _1416 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _1423 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_1416 < (uint)170000), _1416, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._memoryReadProgress;
  _1424 = WaveReadLaneFirst(_1423);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  _1425 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _1432 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_1425 < (uint)170000), _1425, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._tempCubeSpaceRatio;
  _1433 = WaveReadLaneFirst(_1432);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  _1442 = _renderPassMemoryBackground;
  if ((_723 == _1442) || ((!(_723 == _1442)) && (or((_723 == (_renderPassDetectRemoteCatch)), (_723 == (_renderPassDetectPickedRemoteCatch)))))) {
    _1452 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
    _1459 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_1452 < (uint)170000), _1452, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._memoryOpacity;
    _1460 = WaveReadLaneFirst(_1459);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
    _1476 = _1460;
  } else {
    _1463 = _renderPassEnemyBoss;
    if (_723 == _1463) {
      _1466 = WaveReadLaneFirst(_31);
      // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
      _1473 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_1466 < (uint)170000), _1466, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._enemyBossOpacity;
      _1474 = WaveReadLaneFirst(_1473);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
      _1476 = _1474;
    } else {
      _1476 = 1.0f;
    }
  }
  _1477 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _1484 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_1477 < (uint)170000), _1477, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._memoryReadProgress;
  _1485 = WaveReadLaneFirst(_1484);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  _1489 = saturate((_1485 * 100.0f) + -99.0f) * _1476;
  if (!(!(_1489 >= 0.001f))) {
    _1493 = _renderPassSelfPlayer;
    bool __defer_1491_1506 = false;
    if ((_723 == _1493) || (_723 == (_renderPassTest)) || (or((_723 == (_renderPassDetectRemoteCatch)), (_723 == (_renderPassDetectPickedRemoteCatch))))) {
      __defer_1491_1506 = true;
    } else {
      _1622 = 0.0f;
      _1623 = 0.0f;
      _1624 = 0.0f;
    }
    if (__defer_1491_1506) {
      _1508 = _time.x;
      _1513 = WaveReadLaneFirst(_31);
      // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
      _1520 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_1513 < (uint)170000), _1513, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._noiseTex;
      _1521 = WaveReadLaneFirst(_1520);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
      _1528 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1521 < (uint)65000), _1521, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_664 - (_1508 * 0.22f)), (_665 - (_1508 * 0.18f))));
      _1531 = _1528.x + -0.3f;
      _1533 = ((_1528.x + -0.4f) * 10.471975f) + -1.5707964f;
      _1536 = _1531 * 0.006f;
      _1538 = _1536;
      _1539 = _1536;
      _1540 = 0.0f;
      _1541 = 0.0f;
      _1542 = 0.0f;
      _1543 = 0.0f;
      _1544 = -1.0f;
      while(true) {
        _1549 = _144 - ((_1538 * sin(_1533)) * _1544);
        _1550 = _145 - ((_1539 * cos(_1533)) * _1544);
        _1551 = _1549 + -0.5f;
        _1552 = _1550 + -0.5f;
        // [sem: invLength]
        _1561 = rsqrt(dot(float2(_1551, _1552), float2(_1551, _1552))) * ((_1531 * 0.06f) * sqrt((_1551 * _1551) + (_1552 * _1552)));
        _1562 = _1561 * _1551;
        _1564 = _1561 * _1552;
        _1572 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_1549, _1550));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
        _1581 = ((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_1549 - _1562), (_1550 - _1564))))).x) * 0.2f) + _1540;
        _1582 = (_1572.y * 0.2f) + _1541;
        _1583 = ((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_1562 + _1549), (_1564 + _1550))))).z) * 0.2f) + _1542;
        _1584 = (_1572.w * 0.2f) + _1543;
        _1591 = _1544 + 0.2f;
        if (!(!(_1591 <= 1.0f))) {
          _1538 = (_1538 * 1.01f);
          _1539 = (_1539 * 1.01f);
          _1540 = (_1581 * 0.9f);
          _1541 = (_1582 * 0.9f);
          _1542 = (_1583 * 0.9f);
          _1543 = (_1584 * 0.9f);
          _1544 = _1591;
          continue;
        }
        break;
        break;
      }
      _1598 = _renderPassSelfPlayer;
      if (!(_723 == _1598)) {
        _1602 = _renderPassTest;
        _1605 = (_723 == _1602);
      } else {
        _1605 = true;
      }
      _1611 = saturate(_1584 * 1.08f);  // [sem: expr_sat]
      _1613 = _exposure0.x;
      _1614 = max(0.001f, _1613);
      _1622 = ((((_1581 * 0.54f) * select(_1605, 0.55f, 0.5f)) / _1614) * _1611);
      _1623 = ((((_1582 * 0.54f) * select(_1605, 0.7f, 0.8f)) / _1614) * _1611);
      _1624 = (((_1583 * 0.54f) / _1614) * _1611);
    }
  } else {
    _1622 = 0.0f;
    _1623 = 0.0f;
    _1624 = 0.0f;
  }
  _1626 = _renderPassSelfPlayer;
  if ((_723 == _1626) || (_723 == (_renderPassTest))) {
    _1634 = _1489;  // [sem: expr_sat]
  } else {
    _1634 = saturate(saturate(_1433 * 2.0f) * _1424);  // [sem: expr_sat]
  }
  _1638 = _321 + (_1634 * (_1415 - _321));
  _1639 = _320 + (_1634 * (_1414 - _320));
  _1640 = _319 + (_1634 * (_1413 - _319));
  _1642 = _renderPassMemoryBackground;
  if (_723 == _1642) {
    _1646 = _customRenderPassSizeInvSize.x;
    _1647 = _customRenderPassSizeInvSize.y;
    _1655 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_1646 * _144)), ((int)(_1647 * _145)), 0)))).x));
    _1657 = _invViewProj[0].x;
    _1658 = _invViewProj[1].x;
    _1659 = _invViewProj[2].x;
    _1660 = _invViewProj[3].x;
    _1662 = _invViewProj[0].y;
    _1663 = _invViewProj[1].y;
    _1664 = _invViewProj[2].y;
    _1665 = _invViewProj[3].y;
    _1667 = _invViewProj[0].z;
    _1668 = _invViewProj[1].z;
    _1669 = _invViewProj[2].z;
    _1670 = _invViewProj[3].z;
    _1672 = _invViewProj[0].w;
    _1673 = _invViewProj[1].w;
    _1674 = _invViewProj[2].w;
    _1675 = _invViewProj[3].w;
    _1691 = mad(_1670, _1655, mad(_1665, _195, (_1660 * _193))) + _1675;
    _1692 = (mad(_1667, _1655, mad(_1662, _195, (_1657 * _193))) + _1672) / _1691;
    _1694 = (mad(_1669, _1655, mad(_1664, _195, (_1659 * _193))) + _1674) / _1691;
    _1698 = _time.x;
    _1703 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
    _1710 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_1703 < (uint)170000), _1703, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._noiseTex;
    _1711 = WaveReadLaneFirst(_1710);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
    _1718 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1711 < (uint)65000), _1711, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_1698 * 0.01f) + (_1692 * 0.7f)), ((_1694 * 0.7f) - (_1698 * 0.04f))));
    _1721 = _1718.w + -0.5f;
    _1722 = _1718.z + -0.5f;
    _1736 = _time.x;
    _1737 = _1736 * 0.02f;
    _1740 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
    _1747 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_1740 < (uint)170000), _1740, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._auraTex;
    _1748 = WaveReadLaneFirst(_1747);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
    _1755 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1748 < (uint)65000), _1748, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((((_1692 * 1.1f) - ((_685.y + -0.5f) * 0.1f)) + (_1721 * 0.3f)) - _1737), ((((_1694 * 1.1f) - ((_685.w + -0.5f) * 0.1f)) + (_1722 * 0.3f)) - _1737)));
    _1760 = _mainPosition.x;
    _1761 = _mainPosition.y;
    _1762 = _mainPosition.z;
    _1766 = _1721 * 2.0f;
    _1770 = (((0.5f - _685.w) + _1692) + _1766) - _1760;
    _1773 = (((0.5f - _685.x) + ((mad(_1668, _1655, mad(_1663, _195, (_1658 * _193))) + _1673) / _1691)) + (_1722 * 2.0f)) - _1761;
    _1776 = (((0.5f - _685.z) + _1694) + _1766) - _1762;
    _1785 = 1.0f - saturate(sqrt(((_1770 * _1770) + (_1773 * _1773)) + (_1776 * _1776)) * 0.125f);
    _1788 = _time.x;
    _1794 = ((sin((_1788 * 5.0f) + (_1785 * 60.0f)) + 1.0f) * 0.25f) + 0.5f;
    _1796 = _1785 * (_1794 * _1794);
    _1798 = (_1796 * _1796) * _685.x;
    _1815 = _exposure0.x;
    _1816 = max(0.001f, _1815);
    _1830 = (((((((_1785 * 0.010000001f) + ((_1755.x * _1755.x) * _1798)) * _1755.x) / _1816) - _1640) * _1489) + _1640);
    _1831 = (((((((_1785 * 0.035f) + ((_1755.y * _1755.y) * _1798)) * _1755.y) / _1816) - _1639) * _1489) + _1639);
    _1832 = (((((((_1785 * 0.05f) + ((_1755.z * _1755.z) * _1798)) * _1755.z) / _1816) - _1638) * _1489) + _1638);
  } else {
    _1830 = _1640;
    _1831 = _1639;
    _1832 = _1638;
  }
  _1833 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _1840 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_1833 < (uint)170000), _1833, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._memoryReadBackgroundOpacity;
  _1841 = WaveReadLaneFirst(_1840);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  if (!(!(_1841 >= 0.001f))) {
    _1845 = _mainPosition.x;
    _1846 = _mainPosition.y;
    _1847 = _mainPosition.z;
    _1848 = _233 - _1845;
    _1849 = _234 - _1846;
    _1850 = _235 - _1847;
    _1858 = saturate(sqrt(((_1848 * _1848) + (_1849 * _1849)) + (_1850 * _1850)) * 0.033333335f);  // [sem: expr_sat]
    _1859 = 1.0f - _1858;
    _1861 = _bufferSizeAndInvSize.x;
    _1862 = _bufferSizeAndInvSize.y;
    _1872 = (((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_1861 * _144) + -0.5f))), ((int)((uint)((_1862 * _145) + -0.5f))), 0)))).x) & 127;
    _1874 = _customRenderPassSizeInvSize.x;
    _1875 = _customRenderPassSizeInvSize.y;
    _1884 = _nearFarProj.x;
    if (and(_653, (_1859 > 0.0f))) {
      _1894 = WaveReadLaneFirst(_31);
      // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
      _1901 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_1894 < (uint)170000), _1894, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._glitchTex;
      _1902 = WaveReadLaneFirst(_1901);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
      _1909 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1902 < (uint)65000), _1902, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_233 * 0.1f), (_235 * 0.1f)));
      _1914 = (_1909.x * 2.0f) + -0.99607843f;
      _1915 = (_1909.y * 2.0f) + -0.99607843f;
      _1921 = _viewPos.x;
      _1922 = _viewPos.y;
      _1923 = _viewPos.z;
      _1930 = ((_1914 + _233) - _1921) * 0.06f;
      _1931 = ((_1915 + _234) - _1922) * 0.06f;
      _1932 = ((sqrt(saturate(1.0f - dot(float2(_1914, _1915), float2(_1914, _1915)))) + _235) - _1923) * 0.06f;
      _1938 = sqrt(((_1930 * _1930) + (_1931 * _1931)) + (_1932 * _1932));
      _1940 = _time.x;
      _1941 = _1940 * 0.3f;
      _1947 = exp2(log2(frac(_1938 - _1941)) * 15.0f) * _1859;
      _1962 = exp2(log2(saturate(1.0f - abs((frac((_1938 + 0.5f) - _1941) * 2.0f) + -1.0f))) * 30.0f) * (_1859 * 0.015f);
      _1966 = (_1962 * _1914);
      _1967 = (_1962 * _1915);
      _1968 = (_1947 * 0.2f);
      _1969 = (_1947 * 0.5f);
      _1970 = _1947;
    } else {
      _1966 = 0.0f;
      _1967 = 0.0f;
      _1968 = 0.0f;
      _1969 = 0.0f;
      _1970 = 0.0f;
    }
    bool __defer_1965_1979 = false;
    if (((uint)((int)(_1872) + (int)(-51)) < (uint)17) || ((!((uint)((int)(_1872) + (int)(-51)) < (uint)17)) && (and((((_1884 / _196) - (_1884 / max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_1874 * _144)), ((int)(_1875 * _145)), 0)))).x)))) > 0.2f), (_723 == (_renderPassMemory)))))) {
      __defer_1965_1979 = true;
    } else {
      _2130 = _mainPosition.x;
      _2131 = _mainPosition.y;
      _2132 = _mainPosition.z;
      _2133 = _233 - _2130;
      _2134 = _234 - _2131;
      _2135 = _235 - _2132;
      _2146 = _aimHighlightPosition.x;
      _2147 = _aimHighlightPosition.y;
      _2148 = _aimHighlightPosition.z;
      _2149 = _233 - _2146;
      _2150 = _234 - _2147;
      _2151 = _235 - _2148;
      _2158 = _aimHighlightPosition.w;
      _2162 = 1.0f - saturate(sqrt(((_2149 * _2149) + (_2150 * _2150)) + (_2151 * _2151)) / (_2158 * 5.0f));
      // [sem: _3__36__0__0__g_specularAO_sampleLod]
      _2169 = __3__36__0__0__g_specularAO.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_1966 + _144), (_1967 + _145)), 0.0f);
      _2174 = _2169.w * saturate(((_2162 * _2162) * _2162) + ((1.0f - saturate(sqrt(((_2133 * _2133) + (_2134 * _2134)) + (_2135 * _2135)) * 0.5f)) * 0.1f));
      _2175 = _2174 * 5.0f;
      _2177 = (_2169.w * _2169.w) * _1859;
      _2182 = ((_2177 * _2177) * 49.96f) + 0.04f;
      _2186 = _2174 * 1.75f;
      _2187 = _2174 * 3.25f;
      _2188 = _2174 * 120.0f;
      _2196 = ((1.0f - saturate(_2188 + -3.0f)) * saturate(_2188 + -2.0f)) * (0.35f - _2186);
      _2205 = ((0.65f - _2187) * saturate(_2188 + -2.5f)) * (1.0f - saturate(_2188 + -4.0f));
      _2214 = (saturate(_2188 + -3.5f) * (1.0f - _2175)) * (1.0f - saturate(_2188 + -5.0f));
      _2217 = saturate(_2188 + -8.0f);  // [sem: expr_sat]
      _2224 = 1.0f - _2177;
      _2231 = ((_2182 * _1968) + _1830) + (((((_2196 + _2186) - (_2196 * _2217)) * _2224) + (_2177 * 0.35f)) * _1841);
      _2235 = ((_2182 * _1969) + _1831) + (((((_2205 + _2187) - (_2205 * _2217)) * _2224) + (_2177 * 0.65f)) * _1841);
      _2239 = ((_2182 * _1970) + _1832) + (((((_2214 + _2175) - (_2214 * _2217)) * _2224) + _2177) * _1841);
      if (_1872 == 7) {
        _2243 = _isPhotosensitiveMode_isAllolwBlood;
        _2245 = ((_2243 & 1) != 0);
        _2358 = select(_2245, 0.015f, 0.007f);
        _2359 = 0.0f;
        _2360 = select(_2245, 0.0f, 0.015f);
      } else {
        _2249 = (int)(_1872) + (int)(-105);
        if (or((_1872 == 107), or((_1872 == 26), or(((uint)((int)(_1872) + (int)(-27)) < (uint)2), ((uint)_2249 < (uint)2))))) {
          _2260 = _viewPos.x;
          _2261 = _viewPos.y;
          _2262 = _viewPos.z;
          _2263 = _2130 - _2260;
          _2264 = _2131 - _2261;
          _2265 = _2132 - _2262;
          _2267 = _viewProjRelative[0].x;
          _2268 = _viewProjRelative[1].x;
          _2269 = _viewProjRelative[3].x;
          _2271 = _viewProjRelative[0].y;
          _2272 = _viewProjRelative[1].y;
          _2273 = _viewProjRelative[3].y;
          _2275 = _viewProjRelative[0].z;
          _2276 = _viewProjRelative[1].z;
          _2277 = _viewProjRelative[3].z;
          _2279 = _viewProjRelative[0].w;
          _2280 = _viewProjRelative[1].w;
          _2281 = _viewProjRelative[3].w;
          _2293 = mad(_2277, _2265, mad(_2273, _2264, (_2269 * _2263))) + _2281;
          _2294 = (mad(_2275, _2265, mad(_2271, _2264, (_2267 * _2263))) + _2279) / _2293;
          _2298 = 0.5f - (((mad(_2276, _2265, mad(_2272, _2264, (_2268 * _2263))) + _2280) / _2293) * 0.5f);
          _2300 = _view[0].x;
          _2302 = _view[0].y;
          _2304 = _view[0].z;
          _2308 = (_2300 * 5.0f) + _2263;
          _2309 = (_2302 * 5.0f) + _2264;
          _2310 = (_2304 * 5.0f) + _2265;
          _2322 = mad(_2277, _2310, mad(_2273, _2309, (_2308 * _2269))) + _2281;
          _2328 = (0.5f - (((mad(_2276, _2310, mad(_2272, _2309, (_2308 * _2268))) + _2280) / _2322) * 0.5f)) - _2298;
          _2330 = (_35 * 0.5f) * (((mad(_2275, _2310, mad(_2271, _2309, (_2308 * _2267))) + _2279) / _2322) - _2294);
          _2337 = _145 - _2298;
          _2338 = ((_144 + -0.5f) - (_2294 * 0.5f)) * _35;
          _2346 = 1.0f - saturate(sqrt((_2337 * _2337) + (_2338 * _2338)) / max(0.001f, sqrt((_2328 * _2328) + (_2330 * _2330))));
          _2351 = (_2346 * _2346) * (select(((uint)_2249 < (uint)3), 0.1f, 0.015f) * _1841);
          _2358 = ((_2351 * 0.35f) + _2231);
          _2359 = ((_2351 * 0.65f) + _2235);
          _2360 = (_2351 + _2239);
        } else {
          _2358 = _2231;
          _2359 = _2235;
          _2360 = _2239;
        }
      }
    }
    if (__defer_1965_1979) {
      _1985 = _bufferSizeAndInvSize.x;
      _1986 = _bufferSizeAndInvSize.y;
      _1991 = (uint)((_1985 * ((_700 * 0.0005f) + _144)) + -0.5f);
      _1992 = (uint)((_1986 * ((_700 * 0.01f) + _145)) + -0.5f);
      _1994 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_1991, _1992, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
      _1997 = __3__36__0__0__g_gbufferNormal.Load(int3(_1991, _1992, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
      _2015 = (saturate(_1997.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
      _2016 = (saturate(_1997.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
      _2017 = (saturate(_1997.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
      _2019 = rsqrt(dot(float3(_2015, _2016, _2017), float3(_2015, _2016, _2017)));  // [sem: invLength]
      _2020 = _2019 * _2015;
      _2021 = _2019 * _2016;
      _2022 = _2017 * _2019;
      _2025 = (((float)((uint)((uint)(((uint)((uint)(_1994.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
      _2026 = (((float)((uint)((uint)(_1994.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
      _2029 = (_2025 + _2026) * 0.5f;
      _2030 = (_2025 - _2026) * 0.5f;
      _2034 = (1.0f - abs(_2029)) - abs(_2030);
      _2036 = rsqrt(dot(float3(_2029, _2030, _2034), float3(_2029, _2030, _2034)));  // [sem: invLength]
      _2037 = _2036 * _2029;
      _2038 = _2036 * _2030;
      _2039 = _2036 * _2034;
      _2041 = select((_2022 >= 0.0f), 1.0f, -1.0f);
      _2044 = -0.0f - (1.0f / (_2041 + _2022));
      _2045 = _2021 * _2044;
      _2046 = _2045 * _2020;
      _2047 = _2041 * _2020;
      _2056 = mad(_2039, _2020, mad(_2038, _2046, ((((_2047 * _2020) * _2044) + 1.0f) * _2037)));
      _2060 = mad(_2039, _2021, mad(_2038, (_2041 + (_2045 * _2021)), ((_2037 * _2041) * _2046)));
      _2064 = mad(_2039, _2022, mad(_2038, (-0.0f - _2021), (-0.0f - (_2047 * _2037))));
      _2066 = rsqrt(dot(float3(_2056, _2060, _2064), float3(_2056, _2060, _2064)));  // [sem: invLength]
      _2071 = _viewDir.x;
      _2072 = _viewDir.y;
      _2073 = _viewDir.z;
      // [sem: expr_sat]
      _2078 = saturate(dot(float3((_2066 * _2056), (_2066 * _2060), (_2066 * _2064)), float3((-0.0f - _2071), (-0.0f - _2072), (-0.0f - _2073))));
      _2079 = 1.0f - _2078;
      _2081 = _exposure0.x;
      _2082 = max(0.001f, _2081);
      _2087 = (_2079 * _2079) * _1859;
      _2092 = _renderPassSelfPlayer;
      if ((_723 == _2092) || ((!(_723 == _2092)) && (_723 == (_renderPassTest)))) {
        _2107 = ((_2079 * 0.05f) + 0.1f);
      } else {
        _2103 = _renderPassMemory;
        _2107 = select((_723 == _2103), 1.1f, 0.1f);
      }
      _2121 = (pow(_1858, 1.5f)) * ((pow(_2078, 5.0f)) * 0.8f);
      _2358 = ((((_2087 * (0.4f / _2082)) * _2107) + _1830) + (_2121 * _1968));
      _2359 = ((((_2087 * (0.7f / _2082)) * _2107) + _1831) + (_2121 * _1969));
      _2360 = ((((_2087 * (1.0f / _2082)) * _2107) + _1832) + (_2121 * _1970));
    }
  } else {
    _2358 = _1830;
    _2359 = _1831;
    _2360 = _1832;
  }
  _2362 = _renderPassEnemyBoss;
  if (_723 == _2362) {
    _2367 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_144, _145));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _2372 = saturate(_2367.z * 2.0f);  // [sem: expr_sat]
    _2377 = _exposure0.x;
    _2383 = saturate((_2367.x * 3.0f) * ((1.0f / max(0.001f, _2377)) - _2367.z));  // [sem: expr_sat]
    _2384 = _2383 * 0.6f;
    _2385 = _2383 * 0.65f;
    _2395 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
    _2402 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_2395 < (uint)170000), _2395, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._enemyBossOpacity;
    _2403 = WaveReadLaneFirst(_2402);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
    _2408 = (_2403 * ((((_2367.y * 0.225f) - _2384) * _2372) + _2384));
    _2409 = (_2403 * ((((_2367.y * 0.325f) - _2385) * _2372) + _2385));
    _2410 = (_2403 * ((((_2367.y * 0.5f) - _2383) * _2372) + _2383));
  } else {
    _2408 = _2358;
    _2409 = _2359;
    _2410 = _2360;
  }
  _2411 = _144 + -0.5f;
  _2412 = _145 + -0.5f;
  _2419 = saturate((sqrt((_2412 * _2412) + (_2411 * _2411)) + -0.01f) * 1.010101f);  // [sem: expr_sat]
  _2424 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _2431 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_2424 < (uint)170000), _2424, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._vignetteIntensity;
  _2432 = WaveReadLaneFirst(_2431);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  _2434 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load]
  _2441 = BindlessParameters_PostProcessMemoryRead_CD[((int)((uint)((uint)(select(((uint)_2434 < (uint)170000), _2434, 0))) + (uint)(0)))].BindlessParameters_PostProcessMemoryRead_CD._memoryReadProgress;
  _2442 = WaveReadLaneFirst(_2441);  // [sem: bindlessParameters_PostProcessMemoryRead_CD_load_derived]
  _2444 = 1.0f - ((((_2419 * _2419) * (3.0f - (_2419 * 2.0f))) * _2432) * _2442);
  _2451 = max(0.0f, (_2444 * (_2408 + _1622)));
  _2452 = max(0.0f, (_2444 * (_2409 + _1623)));
  _2453 = max(0.0f, (_2444 * (_2410 + _1624)));
  _2454 = (uint)(SV_Position.y);
  _2456 = _etcParams.y;
  if (_2456 == 1.0f) {
    _2467 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _2454, 0)))).x) & 127)))) + 0.5f);
  } else {
    _2467 = 1.0f;
  }
  _2469 = _localToneMappingParams.w;
  _2470 = (_2469 > 0.0f);
  if (_2470) {
    _2473 = _exposure0.x;
    _2475 = _userImageAdjust.z;
    _2476 = _2475 * _2473;
    _2499 = _slopeParams.x;
    _2500 = _slopeParams.y;
    _2501 = _slopeParams.z;
    _2503 = _offsetParams.x;
    _2504 = _offsetParams.y;
    _2505 = _offsetParams.z;
    _2507 = _powerParams.x;
    _2508 = _powerParams.y;
    _2509 = _powerParams.z;
    _2525 = exp2(log2(max(0.0f, (((_2476 * max(0.0f, (((_2451 * 1.70505f) - (_2452 * 0.62179f)) - (_2453 * 0.08326f)))) * _2499) + _2503))) * _2507);
    _2526 = exp2(log2(max(0.0f, (((max(0.0f, (((_2452 * 1.1408f) - (_2451 * 0.13026f)) - (_2453 * 0.01055f))) * _2476) * _2500) + _2504))) * _2508);
    _2527 = exp2(log2(max(0.0f, (((max(0.0f, (((_2451 * -0.024f) - (_2452 * 0.12897f)) + (_2453 * 1.15297f))) * _2476) * _2501) + _2505))) * _2509);
    _2528 = _powerParams.w;
    _2529 = dot(float3(_2525, _2526, _2527), float3(0.212671f, 0.71516f, 0.072169f));
    _2536 = ((_2525 - _2529) * _2528) + _2529;
    _2537 = ((_2526 - _2529) * _2528) + _2529;
    _2538 = ((_2527 - _2529) * _2528) + _2529;
    _2557 = min(max(log2(mad(_2538, 0.079223745f, mad(_2537, 0.0784336f, (_2536 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _2558 = min(max(log2(mad(_2538, 0.07916613f, mad(_2537, 0.87846863f, (_2536 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _2559 = min(max(log2(mad(_2538, 0.879143f, mad(_2537, 0.0784336f, (_2536 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _2560 = _2557 * 0.060606062f;
    _2561 = _2558 * 0.060606062f;
    _2562 = _2559 * 0.060606062f;
    _2563 = _2560 * _2560;
    _2564 = _2561 * _2561;
    _2565 = _2562 * _2562;
    _2611 = min(0.0f, (-0.0f - (((_2557 * 0.0072181816f) + ((_2563 * 0.4298f) + (((_2563 * _2563) * ((31.96f - (_2557 * 2.4327273f)) + (_2563 * 15.5f))) - ((_2557 * 0.41624245f) * _2563)))) + -0.00232f)));
    _2612 = min(0.0f, (-0.0f - (((_2558 * 0.0072181816f) + ((_2564 * 0.4298f) + (((_2564 * _2564) * ((31.96f - (_2558 * 2.4327273f)) + (_2564 * 15.5f))) - ((_2558 * 0.41624245f) * _2564)))) + -0.00232f)));
    _2613 = min(0.0f, (-0.0f - (((_2559 * 0.0072181816f) + ((_2565 * 0.4298f) + (((_2565 * _2565) * ((31.96f - (_2559 * 2.4327273f)) + (_2565 * 15.5f))) - ((_2559 * 0.41624245f) * _2565)))) + -0.00232f)));
    _2614 = -0.0f - _2611;
    _2615 = -0.0f - _2612;
    _2616 = -0.0f - _2613;
    _2617 = dot(float3(_2614, _2615, _2616), float3(0.2126f, 0.7152f, 0.0722f));
    _2619 = _exposure2.x;
    _2621 = _nightToneParm;
    if (_2621 == 1) {
      _2625 = _time.w;
      _2634 = exp2(exp2(log2(abs((_2625 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _2635 = -0.79999995f / _2634;
      _2636 = -1.2f / _2634;
      _2637 = 0.20000005f / _2634;
      _2643 = saturate((_2619 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _2646 = saturate((_2619 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _2653 = (_2635 + 1.4f) + (_2646 * (-0.39999998f - _2635));
      _2654 = (_2636 + 1.6f) + (_2646 * (-0.6f - _2636));
      _2655 = (_2637 + 0.9f) + (_2646 * (0.5f - _2637));
      _2672 = (lerp(_2654, 1.2f, _2643));  // [sem: blended]
      _2673 = (lerp(_2653, 1.0f, _2643));  // [sem: blended]
      _2674 = (lerp(_2655, 1.4f, _2643));  // [sem: blended]
    } else {
      _2672 = ((saturate((_2619 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _2673 = 1.0f;  // [sem: blended]
      _2674 = 1.4f;  // [sem: blended]
    }
    _2684 = 1.0f - _2672;
    _2709 = ((exp2(log2(((saturate((_2611 * _2611) * _2614) * _2684) + _2672) * _2614) * _2673) - _2617) * _2674) + _2617;
    _2710 = ((exp2(log2(((saturate((_2612 * _2612) * _2615) * _2684) + _2672) * _2615) * _2673) - _2617) * _2674) + _2617;
    _2711 = ((exp2(log2(((saturate((_2613 * _2613) * _2616) * _2684) + _2672) * _2616) * _2673) - _2617) * _2674) + _2617;
    _2730 = saturate(exp2(log2(mad(_2711, -0.09902974f, mad(_2710, -0.09802088f, (_2709 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _2731 = saturate(exp2(log2(mad(_2711, -0.098961174f, mad(_2710, 1.1519032f, (_2709 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _2732 = saturate(exp2(log2(mad(_2711, 1.1510737f, mad(_2710, -0.09804345f, (_2709 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _2733 = _etcParams.z;
    if (_2733 == 0.0f) {
      _2736 = _etcParams.w;
      _2738 = 1.0f - abs(_2736);
      _2742 = saturate(_2736);  // [sem: _2736_sat]
      _2743 = (_2738 * _2730) + _2742;
      _2744 = (_2738 * _2731) + _2742;
      _2745 = (_2738 * _2732) + _2742;
      _2747 = _colorGradingParams.w;
      if (_2747 > 0.0f) {
        _2750 = saturate(_2747);  // [sem: _2747_sat]
        _2767 = (((max(0.0f, (1.0f - _2743)) - _2743) * _2750) + _2743);
        _2768 = (((max(0.0f, (1.0f - _2744)) - _2744) * _2750) + _2744);
        _2769 = (((max(0.0f, (1.0f - _2745)) - _2745) * _2750) + _2745);
      } else {
        _2767 = _2743;
        _2768 = _2744;
        _2769 = _2745;
      }
      _2770 = _userImageAdjust.x;
      _2771 = _userImageAdjust.y;
      _2775 = _2771 + 1.0f;
      _2779 = _2770 + 0.5f;
      _2780 = ((_2767 + -0.5f) * _2775) + _2779;
      _2781 = ((_2768 + -0.5f) * _2775) + _2779;
      _2782 = ((_2769 + -0.5f) * _2775) + _2779;
      _2784 = _colorBlind0.x;
      _2785 = _colorBlind0.y;
      _2786 = _colorBlind0.z;
      _2788 = _colorBlind1.x;
      _2789 = _colorBlind1.y;
      _2790 = _colorBlind1.z;
      _2792 = _colorBlind2.x;
      _2793 = _colorBlind2.y;
      _2794 = _colorBlind2.z;
      _2807 = _userImageAdjust.w;
      _2812 = 2.2f / ((min(max(_2807, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _2823 = exp2(log2(saturate(mad(_2786, _2782, mad(_2785, _2781, (_2784 * _2780))))) * _2812);
      _2824 = exp2(log2(saturate(mad(_2790, _2782, mad(_2789, _2781, (_2788 * _2780))))) * _2812);
      _2825 = exp2(log2(saturate(mad(_2794, _2782, mad(_2793, _2781, (_2792 * _2780))))) * _2812);
    } else {
      _2823 = _2730;
      _2824 = _2731;
      _2825 = _2732;
    }
  } else {
    _2823 = _2451;
    _2824 = _2452;
    _2825 = _2453;
  }
  if (_2456 > 1.0f) {
    _2834 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _2835 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _2839 = saturate(1.0f - (dot(float2(_2834, _2835), float2(_2834, _2835)) * saturate(_2456 + -1.0f)));  // [sem: expr_sat]
    _2844 = (_2839 * _2823);
    _2845 = (_2839 * _2824);
    _2846 = (_2839 * _2825);
  } else {
    _2844 = _2823;
    _2845 = _2824;
    _2846 = _2825;
  }
  _2847 = _etcParams.z;
  if (and(_2470, (_2847 > 0.0f))) {
    _2876 = select((_2844 <= 0.0031308f), (_2844 * 12.92f), (((pow(_2844, 0.41666666f)) * 1.055f) + -0.055f));
    _2877 = select((_2845 <= 0.0031308f), (_2845 * 12.92f), (((pow(_2845, 0.41666666f)) * 1.055f) + -0.055f));
    _2878 = select((_2846 <= 0.0031308f), (_2846 * 12.92f), (((pow(_2846, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _2876 = _2844;
    _2877 = _2845;
    _2878 = _2846;
  }
  if (!(!(_2456 >= 1.0f))) {
    _2882 = _viewDir.w;
    _2883 = (float)((uint)((uint)(_2454)));
    if (!(_2883 < _2882)) {
      _2887 = _screenSizeAndInvSize.y;
      if (!(_2883 >= (_2887 - _2882))) {
        _2892 = _2876;
        _2893 = _2877;
        _2894 = _2878;
      } else {
        _2892 = 0.0f;
        _2893 = 0.0f;
        _2894 = 0.0f;
      }
    } else {
      _2892 = 0.0f;
      _2893 = 0.0f;
      _2894 = 0.0f;
    }
  } else {
    _2892 = _2876;
    _2893 = _2877;
    _2894 = _2878;
  }
  _2904 = exp2(log2(_2892 * 0.0001f) * 0.15930176f);
  _2905 = exp2(log2(_2893 * 0.0001f) * 0.15930176f);
  _2906 = exp2(log2(_2894 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_2904 * 18.6875f) + 1.0f)) * ((_2904 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_2905 * 18.6875f) + 1.0f)) * ((_2905 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_2906 * 18.6875f) + 1.0f)) * ((_2906 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _2467;
  return SV_Target;
}
