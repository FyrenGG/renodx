struct PostProcessAimHighlight_CDStruct {
  float _aimHighlightProgress;
  float _aimHighlightBackground;
  uint _noiseTex;
  uint _auraTex;
  float _radius;
  float _squareSize;
  float _maskThreshold;
  uint _aimGimmickColor;
  uint _aimHighlightColor;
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

struct BindlessParameters_PostProcessAimHighlight_CD {
  PostProcessAimHighlight_CDStruct BindlessParameters_PostProcessAimHighlight_CD;
};

typedef BindlessParameters_PostProcessAimHighlight_CD BindlessParameters_PostProcessAimHighlight_CD_t;
ConstantBuffer<BindlessParameters_PostProcessAimHighlight_CD_t> BindlessParameters_PostProcessAimHighlight_CD[] : register(b0, space100);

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
  float _139;
  float _140;
  float _143;
  float _144;
  float _404;
  float _405;
  float _514;
  float _515;
  float _516;
  float _517;
  int _518;
  float _523;
  float _524;
  float _525;
  float _526;
  int _527;
  float _532;
  float _533;
  float _534;
  float _535;
  int _536;
  float _678;
  float _679;
  float _680;
  int _681;
  float _824;
  float _825;
  float _826;
  float _901;
  float _902;
  float _903;
  float _904;
  float _905;
  float _906;
  float _907;
  bool _968;
  float _985;
  float _986;
  float _987;
  float _997;
  float _1366;
  float _1367;
  float _1368;
  float _1369;
  float _1468;
  float _1469;
  float _1770;
  float _1771;
  float _1772;
  float _1813;
  float _1814;
  float _1815;
  float _1816;
  float _1867;
  float _2072;
  float _2073;
  float _2074;
  float _2167;
  float _2168;
  float _2169;
  float _2223;
  float _2224;
  float _2225;
  float _2244;
  float _2245;
  float _2246;
  float _2276;
  float _2277;
  float _2278;
  float _2292;
  float _2293;
  float _2294;
  int _52;
  float _59;
  float _60;
  int _63;
  float _70;
  float _71;
  int _74;
  float _81;
  float _82;
  int _83;
  float _90;
  float _91;
  float _92;
  float _94;
  float _97;
  float _98;
  float _99;
  float _100;
  float _101;
  float _105;
  float _110;
  float _114;
  float _123;
  float _125;
  float _129;
  float _133;
  float _148;
  float _149;
  float _158;
  float _161;
  float _162;
  float4 _170;
  float _183;
  float _184;
  float _185;
  float _187;
  float _188;
  float _189;
  float _190;
  float _192;
  float _194;
  float _195;
  float _197;
  float _198;
  float _199;
  float _200;
  float _202;
  float _203;
  float _204;
  float _205;
  float _207;
  float _208;
  float _209;
  float _210;
  float _212;
  float _213;
  float _214;
  float _215;
  float _231;
  float _232;
  float _233;
  float _234;
  float _236;
  float _237;
  float _238;
  float _239;
  float _241;
  float _242;
  float _243;
  float _244;
  float _246;
  float _247;
  float _248;
  float _249;
  float _251;
  float _252;
  float _253;
  float _254;
  float _270;
  float _271;
  float _272;
  float _273;
  float _275;
  float _276;
  float _277;
  float _278;
  float4 _281;
  float _291;
  float _292;
  float _293;
  float _318;
  float _319;
  float _320;
  float _321;
  float _322;
  float _323;
  float _325;
  int _328;
  int _335;
  int _336;
  float4 _343;
  int _348;
  float _355;
  float _356;
  float _357;
  float _360;
  float _361;
  uint2 _363;
  uint _378;
  int _380;
  float _388;
  float _389;
  float _391;
  float _392;
  float _393;
  float _407;
  float _408;
  float _409;
  float _410;
  float _412;
  int _416;
  float _423;
  float _424;
  int _425;
  float _432;
  float _433;
  float _436;
  float _439;
  float _440;
  float _441;
  float _442;
  float _443;
  float _444;
  float _445;
  float _446;
  float _447;
  float _448;
  float _451;
  float _454;
  float _457;
  float _460;
  float _463;
  float _466;
  float _473;
  float _474;
  float _475;
  float _482;
  float _483;
  float _484;
  float _487;
  float _490;
  float _493;
  int _498;
  float _505;
  float _506;
  float _507;
  float _508;
  float _509;
  float _510;
  float _511;
  float _512;
  int _520;
  int _529;
  float _537;
  float _538;
  float _539;
  float _543;
  float _544;
  float _545;
  float _559;
  float _560;
  float _567;
  float _568;
  float _569;
  float _580;
  bool _581;
  float _582;
  float _583;
  float _584;
  float _585;
  int _586;
  float _596;
  float _597;
  float _598;
  float _600;
  float _601;
  float _602;
  float _604;
  float _605;
  float _606;
  float _608;
  float _609;
  float _610;
  float _612;
  float _613;
  float _614;
  float _626;
  float _631;
  float _632;
  float _634;
  float _635;
  float _636;
  float _637;
  float _638;
  float _639;
  float _648;
  float _650;
  float _651;
  float _653;
  float _655;
  float _656;
  float _657;
  float _663;
  float _664;
  float _685;
  float _686;
  float _687;
  float4 _692;
  float4 _696;
  float _706;
  float _707;
  float _708;
  int _736;
  float _743;
  float _744;
  float _746;
  float _753;
  float _754;
  float _755;
  int _758;
  float4 _763;
  float _773;
  float _774;
  float _775;
  int _803;
  float _810;
  float _811;
  float _813;
  int _827;
  float _834;
  float _835;
  int _841;
  float _848;
  float _849;
  float _852;
  int _856;
  int _860;
  int _864;
  int _866;
  float _871;
  int _876;
  int _883;
  int _884;
  float4 _891;
  float _894;
  float _896;
  float _899;
  float _912;
  float _913;
  float _914;
  float _915;
  float _924;
  float _925;
  float _927;
  float4 _935;
  float _944;
  float _945;
  float _946;
  float _947;
  float _954;
  int _961;
  int _965;
  float _974;
  float _976;
  float _977;
  int _989;
  int _993;
  float _1001;
  float _1002;
  float _1003;
  float4 _1006;
  int _1008;
  float _1015;
  float _1016;
  int _1020;
  int _1024;
  float _1028;
  float _1029;
  float _1030;
  float _1031;
  float _1032;
  float _1033;
  float _1039;
  float _1042;
  float _1044;
  float _1045;
  int _1055;
  uint _1063;
  uint _1064;
  uint4 _1066;
  float4 _1069;
  float _1087;
  float _1088;
  float _1089;
  float _1091;
  float _1092;
  float _1093;
  float _1094;
  float _1097;
  float _1098;
  float _1101;
  float _1102;
  float _1106;
  float _1108;
  float _1109;
  float _1110;
  float _1111;
  float _1113;
  float _1116;
  float _1117;
  float _1118;
  float _1119;
  float _1128;
  float _1132;
  float _1136;
  float _1138;
  float _1143;
  float _1144;
  float _1145;
  float _1151;
  float _1153;
  float _1154;
  float _1160;
  float _1172;
  float _1173;
  float _1174;
  float _1175;
  float _1176;
  float _1177;
  float _1184;
  float _1188;
  float _1194;
  float _1197;
  float _1200;
  float _1201;
  float _1202;
  float _1203;
  float _1212;
  float _1221;
  float _1230;
  float _1232;
  float _1244;
  float _1250;
  float _1253;
  float _1256;
  int _1257;
  float _1268;
  float _1269;
  float _1270;
  float _1271;
  float _1272;
  float _1273;
  float _1275;
  float _1276;
  float _1277;
  float _1279;
  float _1280;
  float _1281;
  float _1283;
  float _1284;
  float _1285;
  float _1287;
  float _1288;
  float _1289;
  float _1301;
  float _1302;
  float _1306;
  float _1308;
  float _1310;
  float _1312;
  float _1316;
  float _1317;
  float _1318;
  float _1330;
  float _1336;
  float _1338;
  float _1345;
  float _1346;
  float _1354;
  float _1359;
  float _1372;
  float _1373;
  float _1388;
  float _1389;
  float _1390;
  float _1406;
  float _1407;
  float _1408;
  float _1419;
  float _1424;
  float _1425;
  uint2 _1427;
  uint _1442;
  float _1452;
  float _1453;
  float _1455;
  float _1456;
  float _1457;
  float _1471;
  float _1472;
  float _1473;
  float _1474;
  float _1476;
  float _1477;
  float _1478;
  float _1479;
  int _1480;
  int _1487;
  int _1488;
  float _1491;
  float _1494;
  float _1496;
  float _1521;
  float _1522;
  float _1523;
  int _1524;
  int _1531;
  int _1532;
  float _1535;
  float _1538;
  float _1540;
  float _1541;
  float _1542;
  float _1546;
  int _1553;
  float _1588;
  int _1597;
  int _1604;
  int _1605;
  float4 _1612;
  float _1617;
  float _1618;
  float _1626;
  float _1628;
  float _1629;
  float _1630;
  float _1631;
  float _1633;
  float _1634;
  float _1635;
  float _1636;
  float _1638;
  float _1639;
  float _1640;
  float _1641;
  float _1643;
  float _1644;
  float _1645;
  float _1646;
  float _1662;
  float _1667;
  float _1668;
  float _1669;
  float _1679;
  float _1680;
  float _1681;
  float _1688;
  float _1691;
  float _1694;
  float _1700;
  float _1701;
  float _1711;
  float _1714;
  float _1719;
  float _1735;
  float _1736;
  float _1737;
  float _1743;
  float _1744;
  float _1746;
  float _1791;
  float _1792;
  float _1801;
  float _1808;
  float _1819;
  int _1824;
  float _1831;
  float _1832;
  int _1834;
  float _1841;
  float _1842;
  float _1844;
  float _1851;
  float _1852;
  float _1853;
  uint _1854;
  float _1856;
  float _1869;
  bool _1870;
  float _1873;
  float _1875;
  float _1876;
  float _1899;
  float _1900;
  float _1901;
  float _1903;
  float _1904;
  float _1905;
  float _1907;
  float _1908;
  float _1909;
  float _1925;
  float _1926;
  float _1927;
  float _1928;
  float _1929;
  float _1936;
  float _1937;
  float _1938;
  float _1957;
  float _1958;
  float _1959;
  float _1960;
  float _1961;
  float _1962;
  float _1963;
  float _1964;
  float _1965;
  float _2011;
  float _2012;
  float _2013;
  float _2014;
  float _2015;
  float _2016;
  float _2017;
  float _2019;
  int _2021;
  float _2025;
  float _2034;
  float _2035;
  float _2036;
  float _2037;
  float _2043;
  float _2046;
  float _2053;
  float _2054;
  float _2055;
  float _2084;
  float _2109;
  float _2110;
  float _2111;
  float _2130;
  float _2131;
  float _2132;
  float _2133;
  float _2136;
  float _2138;
  float _2142;
  float _2143;
  float _2144;
  float _2145;
  float _2147;
  float _2150;
  float _2170;
  float _2171;
  float _2175;
  float _2179;
  float _2180;
  float _2181;
  float _2182;
  float _2184;
  float _2185;
  float _2186;
  float _2188;
  float _2189;
  float _2190;
  float _2192;
  float _2193;
  float _2194;
  float _2207;
  float _2212;
  float _2234;
  float _2235;
  float _2239;
  float _2247;
  float _2282;
  float _2283;
  float _2287;
  float _2304;
  float _2305;
  float _2306;
  int __loop_jump_target = -1;
  _31 = _materialIndex;
  _33 = _srcTargetSizeAndInv.x;
  _34 = _srcTargetSizeAndInv.y;
  _35 = _33 / _34;
  _37 = _srcTargetSizeAndInv.x;
  _39 = _srcTargetSizeAndInv.y;
  _41 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _48 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_41 < (uint)170000), _41, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._fishEyeMaxPower;
  _49 = WaveReadLaneFirst(_48);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  bool __branch_chain_0;
  if (_49 > 0.001f) {
    __branch_chain_0 = true;
  } else {
    _52 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
    _59 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_52 < (uint)170000), _52, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._fishEyeMaxPower;
    _60 = WaveReadLaneFirst(_59);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
    if (_60 < -0.001f) {
      __branch_chain_0 = true;
    } else {
      _143 = TEXCOORD.x;
      _144 = TEXCOORD.y;
      __branch_chain_0 = false;
    }
  }
  if (__branch_chain_0) {
    _63 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
    _70 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_63 < (uint)170000), _63, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimHighlightProgress;
    _71 = WaveReadLaneFirst(_70);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
    if (!(!(_71 >= 0.001f))) {
      _74 = WaveReadLaneFirst(_31);
      // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
      _81 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_74 < (uint)170000), _74, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._fishEyeMaxPower;
      _82 = WaveReadLaneFirst(_81);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
      _83 = WaveReadLaneFirst(_31);
      // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
      _90 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_83 < (uint)170000), _83, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimHighlightProgress;
      _91 = WaveReadLaneFirst(_90);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
      _92 = _91 * _82;
      _94 = _srcTargetSizeAndInv.x;
      _97 = 0.5f / _35;
      _98 = ((_37 * TEXCOORD.x) / _94) + -0.5f;
      _99 = ((_39 * TEXCOORD.y) / _94) - _97;
      _100 = dot(float2(_98, _99), float2(_98, _99));
      _101 = sqrt(_100);
      if (_92 > 0.0f) {
        _105 = sqrt(dot(float2(0.5f, _97), float2(0.5f, _97)));
        _110 = tan(_101 * _92) * (rsqrt(_100) * _105);
        _114 = tan(_105 * _92);
        _139 = (((_110 * _98) / _114) + 0.5f);
        _140 = (((_110 * _99) / _114) + _97);
      } else {
        if (_92 < 0.0f) {
          _123 = select((_35 < 1.0f), 0.5f, _97);
          _125 = _92 * -10.0f;
          _129 = atan(_101 * _125) * (rsqrt(_100) * _123);
          _133 = atan(_123 * _125);
          _139 = (((_129 * _98) / _133) + 0.5f);
          _140 = (((_129 * _99) / _133) + _97);
        } else {
          _139 = 0.0f;
          _140 = 0.0f;
        }
      }
      _143 = _139;
      _144 = (_140 * _35);
    } else {
      _143 = TEXCOORD.x;
      _144 = TEXCOORD.y;
    }
  }
  _148 = _bufferSizeAndInvSize.x;
  _149 = _bufferSizeAndInvSize.y;
  _158 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_143, _144));  // [sem: _3__36__0__0__g_depth_sample]
  _161 = _bufferSizeAndInvSize.x;
  _162 = _bufferSizeAndInvSize.y;
  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _170 = __3__36__0__0__g_gbufferNormal.Load(int3(((int)((uint)((_161 * _143) + -0.5f))), ((int)((uint)((_162 * _144) + -0.5f))), 0));
  _183 = (saturate(_170.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _184 = (saturate(_170.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _185 = (saturate(_170.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _187 = rsqrt(dot(float3(_183, _184, _185), float3(_183, _184, _185)));  // [sem: invLength]
  _188 = _187 * _183;
  _189 = _187 * _184;
  _190 = _185 * _187;
  _192 = (_143 * 2.0f) + -1.0f;
  _194 = 1.0f - (_144 * 2.0f);
  _195 = max(1e-07f, _158.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
  _197 = _invViewProj[0].x;
  _198 = _invViewProj[1].x;
  _199 = _invViewProj[2].x;
  _200 = _invViewProj[3].x;
  _202 = _invViewProj[0].y;
  _203 = _invViewProj[1].y;
  _204 = _invViewProj[2].y;
  _205 = _invViewProj[3].y;
  _207 = _invViewProj[0].z;
  _208 = _invViewProj[1].z;
  _209 = _invViewProj[2].z;
  _210 = _invViewProj[3].z;
  _212 = _invViewProj[0].w;
  _213 = _invViewProj[1].w;
  _214 = _invViewProj[2].w;
  _215 = _invViewProj[3].w;
  _231 = mad(_210, _195, mad(_205, _194, (_200 * _192))) + _215;
  _232 = (mad(_207, _195, mad(_202, _194, (_197 * _192))) + _212) / _231;
  _233 = (mad(_208, _195, mad(_203, _194, (_198 * _192))) + _213) / _231;
  _234 = (mad(_209, _195, mad(_204, _194, (_199 * _192))) + _214) / _231;
  _236 = _invViewProjRelative[0].x;
  _237 = _invViewProjRelative[1].x;
  _238 = _invViewProjRelative[2].x;
  _239 = _invViewProjRelative[3].x;
  _241 = _invViewProjRelative[0].y;
  _242 = _invViewProjRelative[1].y;
  _243 = _invViewProjRelative[2].y;
  _244 = _invViewProjRelative[3].y;
  _246 = _invViewProjRelative[0].z;
  _247 = _invViewProjRelative[1].z;
  _248 = _invViewProjRelative[2].z;
  _249 = _invViewProjRelative[3].z;
  _251 = _invViewProjRelative[0].w;
  _252 = _invViewProjRelative[1].w;
  _253 = _invViewProjRelative[2].w;
  _254 = _invViewProjRelative[3].w;
  _270 = mad(_249, _195, mad(_244, _194, (_239 * _192))) + _254;
  _271 = (mad(_246, _195, mad(_241, _194, (_236 * _192))) + _251) / _270;
  _272 = (mad(_247, _195, mad(_242, _194, (_237 * _192))) + _252) / _270;
  _273 = (mad(_248, _195, mad(_243, _194, (_238 * _192))) + _253) / _270;
  _275 = rsqrt(dot(float3(_271, _272, _273), float3(_271, _272, _273)));  // [sem: invLength]
  _276 = _275 * _271;
  _277 = _275 * _272;
  _278 = _275 * _273;
  _281 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_143, _144));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _291 = (pow(_281.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _292 = (pow(_281.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _293 = (pow(_281.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _318 = exp2(log2(max(0.0f, (_291 + -0.8359375f)) / (18.851562f - (_291 * 18.6875f))) * 6.277395f) * 10000.0f;
  _319 = exp2(log2(max(0.0f, (_292 + -0.8359375f)) / (18.851562f - (_292 * 18.6875f))) * 6.277395f) * 10000.0f;
  _320 = exp2(log2(max(0.0f, (_293 + -0.8359375f)) / (18.851562f - (_293 * 18.6875f))) * 6.277395f) * 10000.0f;
  _321 = 4.0f / _35;
  _322 = _321 * _143;
  _323 = _321 * _144;
  _325 = _time.x;
  _328 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _335 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_328 < (uint)170000), _328, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._noiseTex;
  _336 = WaveReadLaneFirst(_335);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  _343 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_336 < (uint)65000), _336, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_322, ((_325 * 0.1f) + _323)));
  _348 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _355 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_348 < (uint)170000), _348, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimHighlightProgress;
  _356 = WaveReadLaneFirst(_355);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  _357 = _356 * (_343.y + -0.3f);
  _360 = (_357 * 0.001f) + _143;
  _361 = (_357 * 0.02f) + _144;
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_363.x, _363.y);
  // [sem: _3__36__0__0__g_CustomRenderPassValue_load]
  _378 = __3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_363.x))))))) + 0.5f) * _360)), ((int)((((float)((int)((int)((float)((int)((int)(_363.y))))))) + 0.5f) * _361)), 0));
  _380 = _378.x & 255;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _388 = (((float)((uint)((uint)((uint)((uint)(_378.x)) >> 20)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _389 = (((float)((uint)((uint)(((uint)((uint)(_378.x)) >> 8) & 4095)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _391 = 1.0f - abs(_388);
  _392 = abs(_389);
  _393 = _391 - _392;
  if (!(_393 >= 0.0f)) {
    _404 = (select((_388 >= 0.0f), 1.0f, -1.0f) * (1.0f - _392));
    _405 = (select((_389 >= 0.0f), 1.0f, -1.0f) * _391);
  } else {
    _404 = _388;
    _405 = _389;
  }
  _407 = rsqrt(dot(float3(_404, _405, _393), float3(_404, _405, _393)));  // [sem: invLength]
  _408 = _407 * _404;
  _409 = _407 * _405;
  _410 = _407 * _393;
  _412 = rsqrt(dot(float3(_408, _409, _410), float3(_408, _409, _410)));  // [sem: invLength]
  _416 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _423 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_416 < (uint)170000), _416, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._radius;
  _424 = WaveReadLaneFirst(_423);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  _425 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _432 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_425 < (uint)170000), _425, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimHighlightProgress;
  _433 = WaveReadLaneFirst(_432);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  _436 = saturate(1.0f - _433) * _424;
  if (!(!(_436 >= 0.001f))) {
    _439 = ddx_coarse(_276);
    _440 = ddx_coarse(_277);
    _441 = ddx_coarse(_278);
    _442 = ddy_coarse(_276);
    _443 = ddy_coarse(_277);
    _444 = ddy_coarse(_278);
    _445 = ddx_coarse(_143);
    _446 = ddx_coarse(_144);
    _447 = ddy_coarse(_143);
    _448 = ddy_coarse(_144);
    _451 = (_443 * _190) - (_444 * _189);
    _454 = (_444 * _188) - (_442 * _190);
    _457 = (_442 * _189) - (_443 * _188);
    _460 = (_441 * _189) - (_440 * _190);
    _463 = (_439 * _190) - (_441 * _188);
    _466 = (_440 * _188) - (_439 * _189);
    _473 = (_447 * _460) + (_451 * _445);
    _474 = (_447 * _463) + (_454 * _445);
    _475 = (_447 * _466) + (_457 * _445);
    _482 = (_448 * _460) + (_451 * _446);
    _483 = (_448 * _463) + (_454 * _446);
    _484 = (_448 * _466) + (_446 * _457);
    _487 = max(dot(float3(_473, _474, _475), float3(_473, _474, _475)), dot(float3(_482, _483, _484), float3(_482, _483, _484)));
    _490 = rsqrt(select((!(_487 == 0.0f)), _487, 0.1f));  // [sem: rsqrt_val]
    _493 = _490 * _276;
    _498 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
    _505 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_498 < (uint)170000), _498, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._squareSize;
    _506 = WaveReadLaneFirst(_505);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
    _507 = _506 * _232;
    _508 = _506 * _233;
    _509 = _506 * _234;
    _510 = floor(_507);
    _511 = floor(_508);
    _512 = floor(_509);
    _514 = 10.0f;
    _515 = 0.0f;
    _516 = 0.0f;
    _517 = 0.0f;
    _518 = -1;
    while(true) {
      _523 = _514;
      _524 = _515;
      _525 = _516;
      _526 = _517;
      _527 = -1;
      while(true) {
        _532 = _523;
        _533 = _524;
        _534 = _525;
        _535 = _526;
        _536 = -1;
        while(true) {
          _537 = (float)((int)(_536));
          _538 = (float)((int)(_527));
          _539 = (float)((int)(_518));
          _543 = sin(_537 + _510);
          _544 = sin(_538 + _511);
          _545 = sin(_539 + _512);
          _559 = _time.x;
          _560 = _559 * 0.2f;
          _567 = sin(_560 * frac(sin(dot(float3(_543, _544, _545), float3(12.989f, 78.233f, 37.719f))) * 143758.55f)) + _537;
          _568 = sin(_560 * frac(sin(dot(float3(_543, _544, _545), float3(39.346f, 11.135f, 83.155f))) * 143758.55f)) + _538;
          _569 = sin(_560 * frac(sin(dot(float3(_543, _544, _545), float3(73.156f, 52.235f, 9.151f))) * 143758.55f)) + _539;
          _580 = max(abs((_510 - _507) + _567), max(abs((_511 - _508) + _568), abs((_512 - _509) + _569)));
          _581 = (_580 < _532);
          _582 = select(_581, _580, _532);
          _583 = select(_581, _567, _533);
          _584 = select(_581, _568, _534);
          _585 = select(_581, _569, _535);
          _586 = (int)(_536) + (int)(1);
          if (!(_586 == 2)) {
            _532 = _582;
            _533 = _583;
            _534 = _584;
            _535 = _585;
            _536 = _586;
            continue;
          }
          break;
          break;
        }
        _529 = (int)(_527) + (int)(1);
        if (!(_529 == 2)) {
          _523 = _582;
          _524 = _583;
          _525 = _584;
          _526 = _585;
          _527 = _529;
          continue;
        }
        break;
        break;
      }
      _520 = (int)(_518) + (int)(1);
      if (!(_520 == 2)) {
        _514 = _582;
        _515 = _583;
        _516 = _584;
        _517 = _585;
        _518 = _520;
        continue;
      }
      break;
      break;
    }
    _596 = (_583 + _510) / _506;
    _597 = (_584 + _511) / _506;
    _598 = (_585 + _512) / _506;
    _600 = _viewProj[0].x;
    _601 = _viewProj[1].x;
    _602 = _viewProj[3].x;
    _604 = _viewProj[0].y;
    _605 = _viewProj[1].y;
    _606 = _viewProj[3].y;
    _608 = _viewProj[0].z;
    _609 = _viewProj[1].z;
    _610 = _viewProj[3].z;
    _612 = _viewProj[0].w;
    _613 = _viewProj[1].w;
    _614 = _viewProj[3].w;
    _626 = mad(_610, _598, mad(_606, _597, (_602 * _596))) + _614;
    _631 = (((mad(_608, _598, mad(_604, _597, (_600 * _596))) + _612) / _626) * 0.5f) + 0.5f;
    _632 = 0.5f - (((mad(_609, _598, mad(_605, _597, (_601 * _596))) + _613) / _626) * 0.5f);
    _634 = _mainPosition.x;
    _635 = _mainPosition.y;
    _636 = _mainPosition.z;
    _637 = _596 - _634;
    _638 = _597 - _635;
    _639 = _598 - _636;
    // [sem: expr_sat]
    _648 = saturate(1.0f - ((1.0f - ((1.0f / max(1e-05f, _436)) * sqrt(dot(float3(_637, _638, _639), float3(_637, _638, _639))))) * 1.0152284f));
    _650 = 1.0f - saturate(_648);
    _651 = _648 * 0.5f;
    _653 = (_143 - _631) / _650;
    _655 = (_144 - _632) / _650;
    _656 = sin(_651);
    _657 = cos(_651);
    _663 = mad((-0.0f - _656), _655, (_657 * _653)) + _631;
    _664 = mad(_657, _655, (_656 * _653)) + _632;
    _678 = 0.0f;
    _679 = 0.0f;
    _680 = 0.0f;
    _681 = 1;
    while(true) {
      _685 = (((float)((int)((int)(6) - (int)(_681)))) * 0.16666667f) * ((saturate(_158.x * 1.5f) * 0.5f) * saturate(frac(sin(dot(float2(((float)((int)((int)((_148 + -1.0f) * saturate(_143))))), ((float)((int)((int)((_149 + -1.0f) * saturate(_144)))))), float2(12.9898f, 78.233f))) * 43758.547f) + 0.5f));
      _686 = _685 * mad((_490 * _475), _278, mad((_490 * _474), _277, (_493 * _473)));
      _687 = _685 * mad((_490 * _484), _278, mad((_490 * _483), _277, (_493 * _482)));
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _692 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_686 + _143), (_687 + _144)));
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _696 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_686 + _663), (_687 + _664)));
      _706 = (pow(_696.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _707 = (pow(_696.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _708 = (pow(_696.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _736 = WaveReadLaneFirst(_31);
      // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
      _743 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_736 < (uint)170000), _736, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._maskThreshold;
      _744 = WaveReadLaneFirst(_743);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
      _746 = (float)((bool)(_692.w < _744));
      _753 = (_746 * ((exp2(log2(max(0.0f, (_706 + -0.8359375f)) / (18.851562f - (_706 * 18.6875f))) * 6.277395f) * 4000.0f) - _678)) + _678;
      _754 = (_746 * ((exp2(log2(max(0.0f, (_707 + -0.8359375f)) / (18.851562f - (_707 * 18.6875f))) * 6.277395f) * 4000.0f) - _679)) + _679;
      _755 = (_746 * ((exp2(log2(max(0.0f, (_708 + -0.8359375f)) / (18.851562f - (_708 * 18.6875f))) * 6.277395f) * 4000.0f) - _680)) + _680;
      if (!(_692.w > 0.9f)) {
        _758 = (int)(_681) + (int)(1);
        if ((int)_758 < (int)6) {
          _678 = _753;
          _679 = _754;
          _680 = _755;
          _681 = _758;
          continue;
        }
      }
      break;
      break;
    }
    _763 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(_663, _664));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _773 = (pow(_763.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _774 = (pow(_763.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _775 = (pow(_763.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _803 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
    _810 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_803 < (uint)170000), _803, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._maskThreshold;
    _811 = WaveReadLaneFirst(_810);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
    _813 = (float)((bool)(_692.w < _811));
    _824 = ((_813 * ((exp2(log2(max(0.0f, (_773 + -0.8359375f)) / (18.851562f - (_773 * 18.6875f))) * 6.277395f) * 10000.0f) - _753)) + _753);
    _825 = ((_813 * ((exp2(log2(max(0.0f, (_774 + -0.8359375f)) / (18.851562f - (_774 * 18.6875f))) * 6.277395f) * 10000.0f) - _754)) + _754);
    _826 = ((_813 * ((exp2(log2(max(0.0f, (_775 + -0.8359375f)) / (18.851562f - (_775 * 18.6875f))) * 6.277395f) * 10000.0f) - _755)) + _755);
  } else {
    _824 = 0.0f;
    _825 = 0.0f;
    _826 = 0.0f;
  }
  _827 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _834 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_827 < (uint)170000), _827, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimHighlightProgress;
  _835 = WaveReadLaneFirst(_834);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  _841 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _848 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_841 < (uint)170000), _841, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimHighlightProgress;
  _849 = WaveReadLaneFirst(_848);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  _852 = saturate((_849 * 100.0f) + -99.0f);  // [sem: expr_sat]
  if (!(!(_852 >= 0.001f))) {
    _856 = _renderPassSelfPlayer;
    bool __defer_854_869 = false;
    if ((_380 == _856) || (_380 == (_renderPassTest)) || (or((_380 == (_renderPassDetectRemoteCatch)), (_380 == (_renderPassDetectPickedRemoteCatch))))) {
      __defer_854_869 = true;
    } else {
      _985 = 0.0f;
      _986 = 0.0f;
      _987 = 0.0f;
    }
    if (__defer_854_869) {
      _871 = _time.x;
      _876 = WaveReadLaneFirst(_31);
      // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
      _883 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_876 < (uint)170000), _876, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._noiseTex;
      _884 = WaveReadLaneFirst(_883);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
      _891 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_884 < (uint)65000), _884, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_322 - (_871 * 0.22f)), (_323 - (_871 * 0.18f))));
      _894 = _891.x + -0.3f;
      _896 = ((_891.x + -0.4f) * 10.471975f) + -1.5707964f;
      _899 = _894 * 0.006f;
      _901 = _899;
      _902 = _899;
      _903 = 0.0f;
      _904 = 0.0f;
      _905 = 0.0f;
      _906 = 0.0f;
      _907 = -1.0f;
      while(true) {
        _912 = _143 - ((_901 * sin(_896)) * _907);
        _913 = _144 - ((_902 * cos(_896)) * _907);
        _914 = _912 + -0.5f;
        _915 = _913 + -0.5f;
        // [sem: invLength]
        _924 = rsqrt(dot(float2(_914, _915), float2(_914, _915))) * ((_894 * 0.06f) * sqrt((_914 * _914) + (_915 * _915)));
        _925 = _924 * _914;
        _927 = _924 * _915;
        _935 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_912, _913));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
        _944 = ((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_912 - _925), (_913 - _927))))).x) * 0.2f) + _903;
        _945 = (_935.y * 0.2f) + _904;
        _946 = ((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_925 + _912), (_927 + _913))))).z) * 0.2f) + _905;
        _947 = (_935.w * 0.2f) + _906;
        _954 = _907 + 0.2f;
        if (!(!(_954 <= 1.0f))) {
          _901 = (_901 * 1.01f);
          _902 = (_902 * 1.01f);
          _903 = (_944 * 0.9f);
          _904 = (_945 * 0.9f);
          _905 = (_946 * 0.9f);
          _906 = (_947 * 0.9f);
          _907 = _954;
          continue;
        }
        break;
        break;
      }
      _961 = _renderPassSelfPlayer;
      if (!(_380 == _961)) {
        _965 = _renderPassTest;
        _968 = (_380 == _965);
      } else {
        _968 = true;
      }
      _974 = saturate(_947 * 1.08f);  // [sem: expr_sat]
      _976 = _exposure0.x;
      _977 = max(0.001f, _976);
      _985 = ((((_944 * 0.54f) * select(_968, 0.55f, 0.5f)) / _977) * _974);
      _986 = ((((_945 * 0.54f) * select(_968, 0.7f, 0.8f)) / _977) * _974);
      _987 = (((_946 * 0.54f) / _977) * _974);
    }
  } else {
    _985 = 0.0f;
    _986 = 0.0f;
    _987 = 0.0f;
  }
  _989 = _renderPassSelfPlayer;
  if ((_380 == _989) || (_380 == (_renderPassTest))) {
    _997 = _852;  // [sem: expr_sat]
  } else {
    _997 = saturate(_835 * 2.0f);  // [sem: expr_sat]
  }
  _1001 = _320 + (_997 * (_826 - _320));
  _1002 = _319 + (_997 * (_825 - _319));
  _1003 = _318 + (_997 * (_824 - _318));
  _1006 = __3__36__0__0__g_specularAO.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_143, _144), 0.0f);  // [sem: _3__36__0__0__g_specularAO_sampleLod]
  _1008 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _1015 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_1008 < (uint)170000), _1008, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimHighlightBackground;
  _1016 = WaveReadLaneFirst(_1015);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  if (!(!(_1016 >= 0.001f))) {
    _1020 = _renderPassSelfPlayer;
    if (!(_380 == _1020)) {
      _1024 = _renderPassTest;
      if (!(_380 == _1024)) {
        _1028 = _mainPosition.x;
        _1029 = _mainPosition.y;
        _1030 = _mainPosition.z;
        _1031 = _232 - _1028;
        _1032 = _233 - _1029;
        _1033 = _234 - _1030;
        _1039 = sqrt(((_1031 * _1031) + (_1032 * _1032)) + (_1033 * _1033));
        _1042 = 1.0f - saturate(_1039 * 0.033333335f);
        _1044 = _bufferSizeAndInvSize.x;
        _1045 = _bufferSizeAndInvSize.y;
        _1055 = (((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_1044 * _143) + -0.5f))), ((int)((uint)((_1045 * _144) + -0.5f))), 0)))).x) & 127;
        if ((uint)((int)(_1055) + (int)(-51)) < (uint)17) {
          _1063 = (uint)((_1044 * _360) + -0.5f);
          _1064 = (uint)((_1045 * _361) + -0.5f);
          _1066 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_1063, _1064, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
          _1069 = __3__36__0__0__g_gbufferNormal.Load(int3(_1063, _1064, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
          _1087 = (saturate(_1069.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
          _1088 = (saturate(_1069.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
          _1089 = (saturate(_1069.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
          _1091 = rsqrt(dot(float3(_1087, _1088, _1089), float3(_1087, _1088, _1089)));  // [sem: invLength]
          _1092 = _1091 * _1087;
          _1093 = _1091 * _1088;
          _1094 = _1089 * _1091;
          _1097 = (((float)((uint)((uint)(((uint)((uint)(_1066.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
          _1098 = (((float)((uint)((uint)(_1066.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
          _1101 = (_1097 + _1098) * 0.5f;
          _1102 = (_1097 - _1098) * 0.5f;
          _1106 = (1.0f - abs(_1101)) - abs(_1102);
          _1108 = rsqrt(dot(float3(_1101, _1102, _1106), float3(_1101, _1102, _1106)));  // [sem: invLength]
          _1109 = _1108 * _1101;
          _1110 = _1108 * _1102;
          _1111 = _1108 * _1106;
          _1113 = select((_1094 >= 0.0f), 1.0f, -1.0f);
          _1116 = -0.0f - (1.0f / (_1113 + _1094));
          _1117 = _1093 * _1116;
          _1118 = _1117 * _1092;
          _1119 = _1113 * _1092;
          _1128 = mad(_1111, _1092, mad(_1110, _1118, ((((_1119 * _1092) * _1116) + 1.0f) * _1109)));
          _1132 = mad(_1111, _1093, mad(_1110, (_1113 + (_1117 * _1093)), ((_1109 * _1113) * _1118)));
          _1136 = mad(_1111, _1094, mad(_1110, (-0.0f - _1093), (-0.0f - (_1119 * _1109))));
          _1138 = rsqrt(dot(float3(_1128, _1132, _1136), float3(_1128, _1132, _1136)));  // [sem: invLength]
          _1143 = _viewDir.x;
          _1144 = _viewDir.y;
          _1145 = _viewDir.z;
          _1151 = 1.0f - saturate(dot(float3((_1138 * _1128), (_1138 * _1132), (_1138 * _1136)), float3((-0.0f - _1143), (-0.0f - _1144), (-0.0f - _1145))));
          _1153 = _exposure0.x;
          _1154 = max(0.001f, _1153);
          _1160 = (_1151 * _1151) * (_1042 * _1016);
          _1366 = (((0.05f / _1154) * _1160) + _1003);
          _1367 = (((0.08f / _1154) * _1160) + _1002);
          _1368 = (((0.1f / _1154) * _1160) + _1001);
          _1369 = _1006.w;
        } else {
          _1172 = _aimHighlightPosition.x;
          _1173 = _aimHighlightPosition.y;
          _1174 = _aimHighlightPosition.z;
          _1175 = _232 - _1172;
          _1176 = _233 - _1173;
          _1177 = _234 - _1174;
          _1184 = _aimHighlightPosition.w;
          _1188 = 1.0f - saturate(sqrt(((_1175 * _1175) + (_1176 * _1176)) + (_1177 * _1177)) / (_1184 * 5.0f));
          _1194 = saturate(((_1188 * _1188) * _1188) + ((1.0f - saturate(_1039 * 0.5f)) * 0.1f)) * _1006.w;
          _1197 = (_1006.w * _1006.w) * _1042;
          _1200 = _1194 * 0.875f;
          _1201 = _1194 * 1.625f;
          _1202 = _1194 * 2.5f;
          _1203 = _1194 * 60.0f;
          _1212 = (((1.0f - saturate(_1203 + -2.0f)) * saturate(_1203 + -1.5f)) * (0.35f - _1200)) + _1200;
          _1221 = (((0.65f - _1201) * saturate(_1203 + -1.7f)) * (1.0f - saturate(_1203 + -3.0f))) + _1201;
          _1230 = ((saturate(_1203 + -2.2f) * (1.0f - _1202)) * (1.0f - saturate(_1203 + -6.0f))) + _1202;
          _1232 = saturate(_1203 + -7.0f);  // [sem: expr_sat]
          _1244 = 1.0f - _1197;
          _1250 = (((((_1232 * ((_1194 * 1.75f) - _1212)) + _1212) * _1244) + (_1197 * 0.35f)) * _1016) + _1003;
          _1253 = (((((((_1194 * 3.25f) - _1221) * _1232) + _1221) * _1244) + (_1197 * 0.65f)) * _1016) + _1002;
          _1256 = (((((((_1194 * 5.0f) - _1230) * _1232) + _1230) * _1244) + _1197) * _1016) + _1001;
          _1257 = (int)(_1055) + (int)(-105);
          if (or((_1055 == 107), or((_1055 == 26), or(((uint)((int)(_1055) + (int)(-27)) < (uint)2), ((uint)_1257 < (uint)2))))) {
            _1268 = _viewPos.x;
            _1269 = _viewPos.y;
            _1270 = _viewPos.z;
            _1271 = _1028 - _1268;
            _1272 = _1029 - _1269;
            _1273 = _1030 - _1270;
            _1275 = _viewProjRelative[0].x;
            _1276 = _viewProjRelative[1].x;
            _1277 = _viewProjRelative[3].x;
            _1279 = _viewProjRelative[0].y;
            _1280 = _viewProjRelative[1].y;
            _1281 = _viewProjRelative[3].y;
            _1283 = _viewProjRelative[0].z;
            _1284 = _viewProjRelative[1].z;
            _1285 = _viewProjRelative[3].z;
            _1287 = _viewProjRelative[0].w;
            _1288 = _viewProjRelative[1].w;
            _1289 = _viewProjRelative[3].w;
            _1301 = mad(_1285, _1273, mad(_1281, _1272, (_1277 * _1271))) + _1289;
            _1302 = (mad(_1283, _1273, mad(_1279, _1272, (_1275 * _1271))) + _1287) / _1301;
            _1306 = 0.5f - (((mad(_1284, _1273, mad(_1280, _1272, (_1276 * _1271))) + _1288) / _1301) * 0.5f);
            _1308 = _view[0].x;
            _1310 = _view[0].y;
            _1312 = _view[0].z;
            _1316 = (_1308 * 5.0f) + _1271;
            _1317 = (_1310 * 5.0f) + _1272;
            _1318 = (_1312 * 5.0f) + _1273;
            _1330 = mad(_1285, _1318, mad(_1281, _1317, (_1316 * _1277))) + _1289;
            _1336 = (0.5f - (((mad(_1284, _1318, mad(_1280, _1317, (_1316 * _1276))) + _1288) / _1330) * 0.5f)) - _1306;
            _1338 = (_35 * 0.5f) * (((mad(_1283, _1318, mad(_1279, _1317, (_1316 * _1275))) + _1287) / _1330) - _1302);
            _1345 = _144 - _1306;
            _1346 = ((_143 + -0.5f) - (_1302 * 0.5f)) * _35;
            _1354 = 1.0f - saturate(sqrt((_1345 * _1345) + (_1346 * _1346)) / max(0.001f, sqrt((_1336 * _1336) + (_1338 * _1338))));
            _1359 = (_1354 * _1354) * (select(((uint)_1257 < (uint)3), 0.05f, 0.005f) * _1016);
            _1366 = ((_1359 * 0.35f) + _1250);
            _1367 = ((_1359 * 0.65f) + _1253);
            _1368 = (_1359 + _1256);
            _1369 = _1197;
          } else {
            _1366 = _1250;
            _1367 = _1253;
            _1368 = _1256;
            _1369 = _1197;
          }
        }
      } else {
        _1366 = _1003;
        _1367 = _1002;
        _1368 = _1001;
        _1369 = _1006.w;
      }
    } else {
      _1366 = _1003;
      _1367 = _1002;
      _1368 = _1001;
      _1369 = _1006.w;
    }
  } else {
    _1366 = _1003;
    _1367 = _1002;
    _1368 = _1001;
    _1369 = _1006.w;
  }
  if (_852 > 0.0f) {
    _1388 = ((float)((int)((int)(_232 * 2000.0f)))) * 0.0005f;
    _1389 = ((float)((int)((int)(_233 * 2000.0f)))) * 0.0005f;
    _1390 = ((float)((int)((int)(_234 * 2000.0f)))) * 0.0005f;
    _1406 = saturate(frac(sin(dot(float3(_1388, _1389, _1390), float3(127.1f, 311.7f, 74.7f))) * 43758.547f) + -0.5f);  // [sem: expr_sat]
    _1407 = saturate(frac(sin(dot(float3(_1388, _1389, _1390), float3(269.5f, 183.3f, 246.1f))) * 43758.547f) + -0.5f);  // [sem: expr_sat]
    _1408 = saturate(frac(sin(dot(float3(_1388, _1389, _1390), float3(113.5f, 271.9f, 124.6f))) * 43758.547f) + -0.5f);  // [sem: expr_sat]
    _1419 = frac(sin(dot(float2(_143, _144), float2(127.1f, 311.7f))) * 437.545f) * 0.5f;
    _1424 = ((frac((_1407 + _1406) - _1408) - _1419) * 0.025f) + _143;
    _1425 = ((frac((_1407 - _1406) + _1408) - _1419) * 0.025f) + _144;
    __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_1427.x, _1427.y);
    // [sem: _3__36__0__0__g_CustomRenderPassValue_load]
    _1442 = __3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_1427.x))))))) + 0.5f) * _1424)), ((int)((((float)((int)((int)((float)((int)((int)(_1427.y))))))) + 0.5f) * _1425)), 0));
    _1452 = (((float)((uint)((uint)((uint)((uint)(_1442.x)) >> 20)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _1453 = (((float)((uint)((uint)(((uint)((uint)(_1442.x)) >> 8) & 4095)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
    _1455 = 1.0f - abs(_1452);
    _1456 = abs(_1453);
    _1457 = _1455 - _1456;
    if (!(_1457 >= 0.0f)) {
      _1468 = (select((_1452 >= 0.0f), 1.0f, -1.0f) * (1.0f - _1456));
      _1469 = (select((_1453 >= 0.0f), 1.0f, -1.0f) * _1455);
    } else {
      _1468 = _1452;
      _1469 = _1453;
    }
    _1471 = rsqrt(dot(float3(_1468, _1469, _1457), float3(_1468, _1469, _1457)));  // [sem: invLength]
    _1472 = _1471 * _1468;
    _1473 = _1471 * _1469;
    _1474 = _1471 * _1457;
    _1476 = rsqrt(dot(float3(_1472, _1473, _1474), float3(_1472, _1473, _1474)));  // [sem: invLength]
    _1477 = _1476 * _1472;
    _1478 = _1476 * _1473;
    _1479 = _1476 * _1474;
    _1480 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
    _1487 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_1480 < (uint)170000), _1480, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimGimmickColor;
    _1488 = WaveReadLaneFirst(_1487);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
    _1491 = (float)((uint)((uint)(((uint)((uint)(_1488)) >> 16) & 255)));
    _1494 = (float)((uint)((uint)(((uint)((uint)(_1488)) >> 8) & 255)));
    _1496 = (float)((uint)((uint)(_1488 & 255)));
    _1521 = select(((_1491 * 0.003921569f) < 0.04045f), (_1491 * 0.000303527f), exp2(log2((_1491 * 0.003717127f) + 0.052132703f) * 2.4f));
    _1522 = select(((_1494 * 0.003921569f) < 0.04045f), (_1494 * 0.000303527f), exp2(log2((_1494 * 0.003717127f) + 0.052132703f) * 2.4f));
    _1523 = select(((_1496 * 0.003921569f) < 0.04045f), (_1496 * 0.000303527f), exp2(log2((_1496 * 0.003717127f) + 0.052132703f) * 2.4f));
    _1524 = WaveReadLaneFirst(_31);
    // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
    _1531 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_1524 < (uint)170000), _1524, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimHighlightColor;
    _1532 = WaveReadLaneFirst(_1531);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
    _1535 = (float)((uint)((uint)(((uint)((uint)(_1532)) >> 16) & 255)));
    _1538 = (float)((uint)((uint)(((uint)((uint)(_1532)) >> 8) & 255)));
    _1540 = (float)((uint)((uint)(_1532 & 255)));
    _1541 = _143 + -0.5f;
    _1542 = _144 + -0.5f;
    _1546 = sqrt((_1542 * _1542) + (_1541 * _1541));
    _1553 = _renderPassAimHighlight;
    if (_380 == _1553) {
      _1588 = _time.x;
      _1597 = WaveReadLaneFirst(_31);
      // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
      _1604 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_1597 < (uint)170000), _1597, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._auraTex;
      _1605 = WaveReadLaneFirst(_1604);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
      _1612 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1605 < (uint)65000), _1605, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((8.0f / _35) * _143) + ((_343.w + -0.5f) * 0.1f)), ((((5.0f / _35) * _144) + ((_343.z + -0.5f) * 0.1f)) - (_1588 * 0.02f))));
      _1617 = _customRenderPassSizeInvSize.x;
      _1618 = _customRenderPassSizeInvSize.y;
      _1626 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_1617 * _143)), ((int)(_1618 * _144)), 0)))).x));
      _1628 = _invViewProj[0].x;
      _1629 = _invViewProj[1].x;
      _1630 = _invViewProj[2].x;
      _1631 = _invViewProj[3].x;
      _1633 = _invViewProj[0].y;
      _1634 = _invViewProj[1].y;
      _1635 = _invViewProj[2].y;
      _1636 = _invViewProj[3].y;
      _1638 = _invViewProj[0].z;
      _1639 = _invViewProj[1].z;
      _1640 = _invViewProj[2].z;
      _1641 = _invViewProj[3].z;
      _1643 = _invViewProj[0].w;
      _1644 = _invViewProj[1].w;
      _1645 = _invViewProj[2].w;
      _1646 = _invViewProj[3].w;
      _1662 = mad(_1641, _1626, mad(_1636, _194, (_1631 * _192))) + _1646;
      _1667 = _aimHighlightPosition.x;
      _1668 = _aimHighlightPosition.y;
      _1669 = _aimHighlightPosition.z;
      _1679 = (((mad(_1638, _1626, mad(_1633, _194, (_1628 * _192))) + _1643) / _1662) - _1667) - ((_1612.x + -0.5f) * 0.4f);
      _1680 = (((mad(_1639, _1626, mad(_1634, _194, (_1629 * _192))) + _1644) / _1662) - _1668) - ((_1612.y + -0.5f) * 0.4f);
      _1681 = (((mad(_1640, _1626, mad(_1635, _194, (_1630 * _192))) + _1645) / _1662) - _1669) - ((_1612.z + -0.5f) * 0.4f);
      _1688 = _aimHighlightPosition.w;
      _1691 = 1.0f - saturate(sqrt(((_1679 * _1679) + (_1680 * _1680)) + (_1681 * _1681)) / _1688);
      _1694 = _time.x;
      _1700 = _1691 * ((sin((_1694 * 10.0f) + (_1691 * 20.0f)) + 1.5f) * 0.3333f);
      _1701 = _1700 * _1700;
      _1711 = _exposure0.x;
      _1714 = (((((_1701 * _1701) * ((pow(_1691, 5.0f)) * 7.999999e+06f)) * _1701) + 1.0f) / max(0.001f, _1711)) * _1701;
      _1719 = _nearFarProj.x;
      if (((_1719 / _195) + 0.05f) < (_1719 / _1626)) {
        _1735 = _viewDir.x;
        _1736 = _viewDir.y;
        _1737 = _viewDir.z;
        _1743 = 1.0f - saturate(dot(float3(((((_412 * _408) - _1477) * 0.75f) + _1477), ((((_412 * _409) - _1478) * 0.75f) + _1478), ((((_412 * _410) - _1479) * 0.75f) + _1479)), float3((-0.0f - _1735), (-0.0f - _1736), (-0.0f - _1737))));
        _1744 = _1743 * _1743;
        _1746 = (_1744 * _1744) * _1743;
        _1770 = ((_1746 * (lerp(_1521, 0.35f, 0.3f))) + (_1366 * 4.0f));
        _1771 = ((_1746 * (lerp(_1522, 0.65f, 0.3f))) + (_1367 * 4.0f));
        _1772 = ((_1746 * (lerp(_1523, 1.0f, 0.3f))) + (_1368 * 4.0f));
      } else {
        _1770 = (_1521 * _1369);
        _1771 = (_1522 * _1369);
        _1772 = (_1523 * _1369);
      }
      _1813 = _1546;
      _1814 = (((((_1714 * select(((_1535 * 0.003921569f) < 0.04045f), (_1535 * 0.000303527f), exp2(log2((_1535 * 0.003717127f) + 0.052132703f) * 2.4f))) - _1366) + _1770) * _852) + _1366);
      _1815 = (((((_1714 * select(((_1538 * 0.003921569f) < 0.04045f), (_1538 * 0.000303527f), exp2(log2((_1538 * 0.003717127f) + 0.052132703f) * 2.4f))) - _1367) + _1771) * _852) + _1367);
      _1816 = (((((_1714 * select(((_1540 * 0.003921569f) < 0.04045f), (_1540 * 0.000303527f), exp2(log2((_1540 * 0.003717127f) + 0.052132703f) * 2.4f))) - _1368) + _1772) * _852) + _1368);
    } else {
      if (((float)((uint)((uint)(_1442.x & 255)))) == ((float)((uint)((uint)(_1553))))) {
        _1791 = _customRenderPassSizeInvSize.x;
        _1792 = _customRenderPassSizeInvSize.y;
        _1801 = _nearFarProj.x;
        if (((_1801 / _195) + 0.05f) < (_1801 / max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_1791 * _1424)), ((int)(_1792 * _1425)), 0)))).x)))) {
          _1808 = min(max(saturate(1.0f - (_1546 * 2.0f)), 0.1f), 1.0f) * 0.05f;
          _1813 = _1546;
          _1814 = (_1808 * _1521);
          _1815 = (_1808 * _1522);
          _1816 = (_1808 * _1523);
        } else {
          _1813 = _1546;
          _1814 = _1366;
          _1815 = _1367;
          _1816 = _1368;
        }
      } else {
        _1813 = _1546;
        _1814 = _1366;
        _1815 = _1367;
        _1816 = _1368;
      }
    }
  } else {
    _1372 = _143 + -0.5f;
    _1373 = _144 + -0.5f;
    _1813 = sqrt((_1373 * _1373) + (_1372 * _1372));
    _1814 = _1366;
    _1815 = _1367;
    _1816 = _1368;
  }
  _1819 = saturate((_1813 + -0.01f) * 1.010101f);  // [sem: expr_sat]
  _1824 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _1831 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_1824 < (uint)170000), _1824, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._vignetteIntensity;
  _1832 = WaveReadLaneFirst(_1831);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  _1834 = WaveReadLaneFirst(_31);
  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load]
  _1841 = BindlessParameters_PostProcessAimHighlight_CD[((int)((uint)((uint)(select(((uint)_1834 < (uint)170000), _1834, 0))) + (uint)(0)))].BindlessParameters_PostProcessAimHighlight_CD._aimHighlightProgress;
  _1842 = WaveReadLaneFirst(_1841);  // [sem: bindlessParameters_PostProcessAimHighlight_CD_load_derived]
  _1844 = 1.0f - ((((_1819 * _1819) * (3.0f - (_1819 * 2.0f))) * _1832) * _1842);
  _1851 = max(0.0f, (_1844 * (_1814 + _985)));
  _1852 = max(0.0f, (_1844 * (_1815 + _986)));
  _1853 = max(0.0f, (_1844 * (_1816 + _987)));
  _1854 = (uint)(SV_Position.y);
  _1856 = _etcParams.y;
  if (_1856 == 1.0f) {
    _1867 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _1854, 0)))).x) & 127)))) + 0.5f);
  } else {
    _1867 = 1.0f;
  }
  _1869 = _localToneMappingParams.w;
  _1870 = (_1869 > 0.0f);
  if (_1870) {
    _1873 = _exposure0.x;
    _1875 = _userImageAdjust.z;
    _1876 = _1875 * _1873;
    _1899 = _slopeParams.x;
    _1900 = _slopeParams.y;
    _1901 = _slopeParams.z;
    _1903 = _offsetParams.x;
    _1904 = _offsetParams.y;
    _1905 = _offsetParams.z;
    _1907 = _powerParams.x;
    _1908 = _powerParams.y;
    _1909 = _powerParams.z;
    _1925 = exp2(log2(max(0.0f, (((_1876 * max(0.0f, (((_1851 * 1.70505f) - (_1852 * 0.62179f)) - (_1853 * 0.08326f)))) * _1899) + _1903))) * _1907);
    _1926 = exp2(log2(max(0.0f, (((max(0.0f, (((_1852 * 1.1408f) - (_1851 * 0.13026f)) - (_1853 * 0.01055f))) * _1876) * _1900) + _1904))) * _1908);
    _1927 = exp2(log2(max(0.0f, (((max(0.0f, (((_1851 * -0.024f) - (_1852 * 0.12897f)) + (_1853 * 1.15297f))) * _1876) * _1901) + _1905))) * _1909);
    _1928 = _powerParams.w;
    _1929 = dot(float3(_1925, _1926, _1927), float3(0.212671f, 0.71516f, 0.072169f));
    _1936 = ((_1925 - _1929) * _1928) + _1929;
    _1937 = ((_1926 - _1929) * _1928) + _1929;
    _1938 = ((_1927 - _1929) * _1928) + _1929;
    _1957 = min(max(log2(mad(_1938, 0.079223745f, mad(_1937, 0.0784336f, (_1936 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1958 = min(max(log2(mad(_1938, 0.07916613f, mad(_1937, 0.87846863f, (_1936 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1959 = min(max(log2(mad(_1938, 0.879143f, mad(_1937, 0.0784336f, (_1936 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1960 = _1957 * 0.060606062f;
    _1961 = _1958 * 0.060606062f;
    _1962 = _1959 * 0.060606062f;
    _1963 = _1960 * _1960;
    _1964 = _1961 * _1961;
    _1965 = _1962 * _1962;
    _2011 = min(0.0f, (-0.0f - (((_1957 * 0.0072181816f) + ((_1963 * 0.4298f) + (((_1963 * _1963) * ((31.96f - (_1957 * 2.4327273f)) + (_1963 * 15.5f))) - ((_1957 * 0.41624245f) * _1963)))) + -0.00232f)));
    _2012 = min(0.0f, (-0.0f - (((_1958 * 0.0072181816f) + ((_1964 * 0.4298f) + (((_1964 * _1964) * ((31.96f - (_1958 * 2.4327273f)) + (_1964 * 15.5f))) - ((_1958 * 0.41624245f) * _1964)))) + -0.00232f)));
    _2013 = min(0.0f, (-0.0f - (((_1959 * 0.0072181816f) + ((_1965 * 0.4298f) + (((_1965 * _1965) * ((31.96f - (_1959 * 2.4327273f)) + (_1965 * 15.5f))) - ((_1959 * 0.41624245f) * _1965)))) + -0.00232f)));
    _2014 = -0.0f - _2011;
    _2015 = -0.0f - _2012;
    _2016 = -0.0f - _2013;
    _2017 = dot(float3(_2014, _2015, _2016), float3(0.2126f, 0.7152f, 0.0722f));
    _2019 = _exposure2.x;
    _2021 = _nightToneParm;
    if (_2021 == 1) {
      _2025 = _time.w;
      _2034 = exp2(exp2(log2(abs((_2025 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _2035 = -0.79999995f / _2034;
      _2036 = -1.2f / _2034;
      _2037 = 0.20000005f / _2034;
      _2043 = saturate((_2019 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _2046 = saturate((_2019 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _2053 = (_2035 + 1.4f) + (_2046 * (-0.39999998f - _2035));
      _2054 = (_2036 + 1.6f) + (_2046 * (-0.6f - _2036));
      _2055 = (_2037 + 0.9f) + (_2046 * (0.5f - _2037));
      _2072 = (lerp(_2054, 1.2f, _2043));  // [sem: blended]
      _2073 = (lerp(_2053, 1.0f, _2043));  // [sem: blended]
      _2074 = (lerp(_2055, 1.4f, _2043));  // [sem: blended]
    } else {
      _2072 = ((saturate((_2019 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _2073 = 1.0f;  // [sem: blended]
      _2074 = 1.4f;  // [sem: blended]
    }
    _2084 = 1.0f - _2072;
    _2109 = ((exp2(log2(((saturate((_2011 * _2011) * _2014) * _2084) + _2072) * _2014) * _2073) - _2017) * _2074) + _2017;
    _2110 = ((exp2(log2(((saturate((_2012 * _2012) * _2015) * _2084) + _2072) * _2015) * _2073) - _2017) * _2074) + _2017;
    _2111 = ((exp2(log2(((saturate((_2013 * _2013) * _2016) * _2084) + _2072) * _2016) * _2073) - _2017) * _2074) + _2017;
    _2130 = saturate(exp2(log2(mad(_2111, -0.09902974f, mad(_2110, -0.09802088f, (_2109 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _2131 = saturate(exp2(log2(mad(_2111, -0.098961174f, mad(_2110, 1.1519032f, (_2109 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _2132 = saturate(exp2(log2(mad(_2111, 1.1510737f, mad(_2110, -0.09804345f, (_2109 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _2133 = _etcParams.z;
    if (_2133 == 0.0f) {
      _2136 = _etcParams.w;
      _2138 = 1.0f - abs(_2136);
      _2142 = saturate(_2136);  // [sem: _2136_sat]
      _2143 = (_2138 * _2130) + _2142;
      _2144 = (_2138 * _2131) + _2142;
      _2145 = (_2138 * _2132) + _2142;
      _2147 = _colorGradingParams.w;
      if (_2147 > 0.0f) {
        _2150 = saturate(_2147);  // [sem: _2147_sat]
        _2167 = (((max(0.0f, (1.0f - _2143)) - _2143) * _2150) + _2143);
        _2168 = (((max(0.0f, (1.0f - _2144)) - _2144) * _2150) + _2144);
        _2169 = (((max(0.0f, (1.0f - _2145)) - _2145) * _2150) + _2145);
      } else {
        _2167 = _2143;
        _2168 = _2144;
        _2169 = _2145;
      }
      _2170 = _userImageAdjust.x;
      _2171 = _userImageAdjust.y;
      _2175 = _2171 + 1.0f;
      _2179 = _2170 + 0.5f;
      _2180 = ((_2167 + -0.5f) * _2175) + _2179;
      _2181 = ((_2168 + -0.5f) * _2175) + _2179;
      _2182 = ((_2169 + -0.5f) * _2175) + _2179;
      _2184 = _colorBlind0.x;
      _2185 = _colorBlind0.y;
      _2186 = _colorBlind0.z;
      _2188 = _colorBlind1.x;
      _2189 = _colorBlind1.y;
      _2190 = _colorBlind1.z;
      _2192 = _colorBlind2.x;
      _2193 = _colorBlind2.y;
      _2194 = _colorBlind2.z;
      _2207 = _userImageAdjust.w;
      _2212 = 2.2f / ((min(max(_2207, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _2223 = exp2(log2(saturate(mad(_2186, _2182, mad(_2185, _2181, (_2184 * _2180))))) * _2212);
      _2224 = exp2(log2(saturate(mad(_2190, _2182, mad(_2189, _2181, (_2188 * _2180))))) * _2212);
      _2225 = exp2(log2(saturate(mad(_2194, _2182, mad(_2193, _2181, (_2192 * _2180))))) * _2212);
    } else {
      _2223 = _2130;
      _2224 = _2131;
      _2225 = _2132;
    }
  } else {
    _2223 = _1851;
    _2224 = _1852;
    _2225 = _1853;
  }
  if (_1856 > 1.0f) {
    _2234 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _2235 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _2239 = saturate(1.0f - (dot(float2(_2234, _2235), float2(_2234, _2235)) * saturate(_1856 + -1.0f)));  // [sem: expr_sat]
    _2244 = (_2239 * _2223);
    _2245 = (_2239 * _2224);
    _2246 = (_2239 * _2225);
  } else {
    _2244 = _2223;
    _2245 = _2224;
    _2246 = _2225;
  }
  _2247 = _etcParams.z;
  if (and(_1870, (_2247 > 0.0f))) {
    _2276 = select((_2244 <= 0.0031308f), (_2244 * 12.92f), (((pow(_2244, 0.41666666f)) * 1.055f) + -0.055f));
    _2277 = select((_2245 <= 0.0031308f), (_2245 * 12.92f), (((pow(_2245, 0.41666666f)) * 1.055f) + -0.055f));
    _2278 = select((_2246 <= 0.0031308f), (_2246 * 12.92f), (((pow(_2246, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _2276 = _2244;
    _2277 = _2245;
    _2278 = _2246;
  }
  if (!(!(_1856 >= 1.0f))) {
    _2282 = _viewDir.w;
    _2283 = (float)((uint)((uint)(_1854)));
    if (!(_2283 < _2282)) {
      _2287 = _screenSizeAndInvSize.y;
      if (!(_2283 >= (_2287 - _2282))) {
        _2292 = _2276;
        _2293 = _2277;
        _2294 = _2278;
      } else {
        _2292 = 0.0f;
        _2293 = 0.0f;
        _2294 = 0.0f;
      }
    } else {
      _2292 = 0.0f;
      _2293 = 0.0f;
      _2294 = 0.0f;
    }
  } else {
    _2292 = _2276;
    _2293 = _2277;
    _2294 = _2278;
  }
  _2304 = exp2(log2(_2292 * 0.0001f) * 0.15930176f);
  _2305 = exp2(log2(_2293 * 0.0001f) * 0.15930176f);
  _2306 = exp2(log2(_2294 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_2304 * 18.6875f) + 1.0f)) * ((_2304 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_2305 * 18.6875f) + 1.0f)) * ((_2305 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_2306 * 18.6875f) + 1.0f)) * ((_2306 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _1867;
  return SV_Target;
}
