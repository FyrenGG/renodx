struct PostProcessWorldLoadingStruct {
  float _radius;
  float _squareSize;
  float _maskThreshold;
  float _ringRatio;
  float _cubeSpaceGradientRatio;
  float _cubeSpaceEffectRatio;
  float _depthOuterMaskRadius;
  uint _invertDepthMask;
  float _depthIntensity;
  float _depthContrast;
  float _voronoiDotDensity;
  float _voronoiMovementSpeed;
  float _voronoiOffset;
  float3 _voronoiScrollSpeed;
  float _voronoiDotThreshold;
  float _voronoiDotRatio;
  float _rippleIntensity;
  float _rippleWidth;
  float _rippleCount;
  float _rippleContrast;
  float _rippleSpeed;
  float3 _ripplePosOffset;
  uint _noiseTex;
  float _bigRippleIntensity;
  float _bigRippleWidth;
  float _bigRipplePhaseOffset;
  float _bigRippleSpeed;
  float _bigRippleDistortionIntensity;
  float _bigRippleContrast;
  float _starburstIntensity;
  float _vignetteIntensity;
  uint _excludePlayer;
  float _ppWorldLoadingRatio;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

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

struct BindlessParameters_PostProcessWorldLoading {
  PostProcessWorldLoadingStruct BindlessParameters_PostProcessWorldLoading;
};

typedef BindlessParameters_PostProcessWorldLoading BindlessParameters_PostProcessWorldLoading_t;
ConstantBuffer<BindlessParameters_PostProcessWorldLoading_t> BindlessParameters_PostProcessWorldLoading[] : register(b0, space100);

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
  int _26;
  float _28;
  float _30;
  uint2 _32;
  float _53;
  float _54;
  int _62;
  float _65;
  float _66;
  float _67;
  float _76;
  float _85;
  float _88;
  float _89;
  float4 _97;
  float _110;
  float _111;
  float _112;
  float _114;
  float _115;
  float _116;
  float _117;
  float _119;
  float _120;
  float _121;
  float _122;
  float _124;
  float _125;
  float _126;
  float _127;
  float _129;
  float _130;
  float _131;
  float _132;
  float _134;
  float _135;
  float _136;
  float _137;
  float _139;
  float _140;
  float _141;
  float _142;
  float _158;
  float _159;
  float _160;
  float _161;
  float _163;
  float _164;
  float _165;
  float _166;
  float _168;
  float _169;
  float _170;
  float _171;
  float _173;
  float _174;
  float _175;
  float _176;
  float _178;
  float _179;
  float _180;
  float _181;
  float _197;
  float _198;
  float _199;
  float _200;
  float _202;
  float _203;
  float _204;
  float _205;
  float4 _208;
  float _218;
  float _219;
  float _220;
  float _245;
  float _246;
  float _247;
  bool _250;
  float _252;
  float _253;
  float _254;
  float _255;
  float _256;
  float _257;
  float _265;
  float _266;
  float _267;
  float _268;
  float _269;
  float _270;
  float _272;
  float _273;
  float _274;
  int _278;
  float _285;
  float _286;
  float _287;
  float _297;
  float _298;
  float _301;
  float _306;
  float _308;
  int _309;
  float _383;
  float _585;
  float _586;
  float _587;
  float _802;
  float _803;
  float _928;
  float _929;
  float _930;
  float _1053;
  float _1119;
  float _1120;
  float _1121;
  float _1122;
  int _1123;
  float _1128;
  float _1129;
  float _1130;
  float _1131;
  int _1132;
  float _1137;
  float _1138;
  float _1139;
  float _1140;
  int _1141;
  float _1333;
  float _1334;
  float _1335;
  float _1336;
  float _1337;
  float _1338;
  float _1444;
  float _1445;
  float _1446;
  float _1447;
  int _1448;
  float _1453;
  float _1454;
  float _1455;
  float _1456;
  int _1457;
  float _1462;
  float _1463;
  float _1464;
  float _1465;
  int _1466;
  float _1611;
  float _1612;
  float _1613;
  int _1614;
  float _1757;
  float _1758;
  float _1759;
  float _1796;
  float _1797;
  float _1798;
  float _2368;
  float _2369;
  float _2370;
  float _2417;
  float _2622;
  float _2623;
  float _2624;
  float _2717;
  float _2718;
  float _2719;
  float _2773;
  float _2774;
  float _2775;
  float _2791;
  float _2792;
  float _2793;
  float _2823;
  float _2824;
  float _2825;
  float _2839;
  float _2840;
  float _2841;
  float _316;
  float _320;
  float _324;
  float _325;
  float _329;
  float _333;
  float _334;
  float _338;
  float _342;
  float _344;
  float _345;
  float _346;
  float _347;
  float _348;
  float _352;
  float _360;
  float _361;
  float _362;
  float _363;
  float _364;
  float _365;
  float _375;
  float _379;
  int _380;
  float _387;
  float _388;
  float _389;
  float _390;
  float _394;
  float _398;
  float _399;
  float _403;
  float _407;
  float _408;
  float _412;
  float _416;
  float _417;
  float _419;
  float _420;
  float _421;
  float _423;
  float _428;
  float _429;
  float _430;
  float _431;
  float _432;
  float _433;
  float _435;
  float _443;
  float _445;
  float _449;
  float _453;
  float _460;
  float _461;
  float _462;
  float _463;
  float _473;
  float _477;
  float _481;
  float _485;
  float _491;
  float _492;
  float _493;
  float _494;
  float _495;
  float _496;
  float _507;
  float _511;
  float _515;
  float _517;
  float _523;
  float _524;
  float _525;
  float _526;
  float _527;
  float _528;
  float _539;
  float _541;
  float _543;
  float _545;
  float _550;
  float _551;
  float _552;
  float _553;
  float _554;
  float _555;
  float _557;
  float _561;
  float _564;
  float _568;
  float _580;
  float _592;
  float _593;
  float _594;
  float _595;
  int _605;
  float _612;
  float _613;
  int _623;
  float _630;
  float _631;
  int _634;
  float _641;
  float _642;
  float _644;
  float _645;
  float _646;
  float _647;
  float _648;
  float _649;
  int _657;
  int _664;
  int _665;
  float _668;
  int _671;
  float _678;
  float _679;
  int _680;
  float _687;
  float _688;
  int _694;
  float _701;
  float _702;
  float _706;
  float _707;
  float _710;
  float _711;
  float _713;
  bool _716;
  bool _717;
  bool _718;
  bool _719;
  float _729;
  float _732;
  float _734;
  int _737;
  int _744;
  int _745;
  float _757;
  int _760;
  int _767;
  int _768;
  float _781;
  int _784;
  int _791;
  int _792;
  int _804;
  float _811;
  float _812;
  float _816;
  int _817;
  float _824;
  float _825;
  int _827;
  float _834;
  float _835;
  int _838;
  float _845;
  float _846;
  float _848;
  float _849;
  float _850;
  int _854;
  float _861;
  float _862;
  float _863;
  float _864;
  float _865;
  float _866;
  float _867;
  float _868;
  float _869;
  int _879;
  float _886;
  float _887;
  int _890;
  float _897;
  float _898;
  int _902;
  float _909;
  float _910;
  int _915;
  float _922;
  float _923;
  float _924;
  int _931;
  float _938;
  float _939;
  float _941;
  float _942;
  float _943;
  int _947;
  float _954;
  float _955;
  float _956;
  float _957;
  float _958;
  float _959;
  float _960;
  float _961;
  float _962;
  int _971;
  float _978;
  float _979;
  int _980;
  float _987;
  float _988;
  float _989;
  float _990;
  float _991;
  float _992;
  int _993;
  float _1000;
  float _1001;
  float _1006;
  int _1009;
  float _1016;
  float _1017;
  int _1032;
  float _1039;
  float _1040;
  int _1042;
  float _1049;
  float _1050;
  int _1054;
  float _1061;
  float _1062;
  float _1063;
  float _1064;
  float _1065;
  float _1066;
  int _1067;
  float _1074;
  float _1075;
  int _1076;
  float _1083;
  float _1084;
  float _1085;
  float _1092;
  float _1097;
  float _1106;
  float _1107;
  float _1108;
  float _1115;
  float _1116;
  float _1117;
  int _1125;
  int _1134;
  float _1142;
  float _1143;
  float _1144;
  uint _1151;
  uint _1154;
  uint _1159;
  uint _1162;
  uint _1167;
  uint _1170;
  float _1181;
  float _1182;
  float _1183;
  float _1184;
  float _1185;
  float _1186;
  float _1187;
  float _1193;
  bool _1194;
  float _1195;
  float _1196;
  float _1197;
  float _1198;
  int _1199;
  float _1205;
  float _1206;
  float _1207;
  float _1209;
  float _1210;
  float _1211;
  float _1213;
  float _1214;
  float _1215;
  float _1217;
  float _1218;
  float _1219;
  float _1221;
  float _1222;
  float _1223;
  float _1235;
  float4 _1244;
  float _1254;
  float _1255;
  float _1256;
  int _1288;
  float _1295;
  float _1296;
  int _1298;
  float _1305;
  float _1306;
  float _1311;
  float _1315;
  int _1322;
  float _1329;
  float _1330;
  float _1346;
  float _1348;
  float _1351;
  float _1354;
  float _1357;
  int _1358;
  float _1365;
  float _1366;
  float _1369;
  float _1370;
  float _1371;
  float _1372;
  float _1373;
  float _1374;
  float _1375;
  float _1376;
  float _1377;
  float _1378;
  float _1381;
  float _1384;
  float _1387;
  float _1390;
  float _1393;
  float _1396;
  float _1403;
  float _1404;
  float _1405;
  float _1412;
  float _1413;
  float _1414;
  float _1417;
  float _1420;
  float _1423;
  int _1428;
  float _1435;
  float _1436;
  float _1437;
  float _1438;
  float _1439;
  float _1440;
  float _1441;
  float _1442;
  int _1450;
  int _1459;
  float _1467;
  float _1468;
  float _1469;
  float _1473;
  float _1474;
  float _1475;
  float _1489;
  float _1490;
  float _1497;
  float _1498;
  float _1499;
  float _1510;
  bool _1511;
  float _1512;
  float _1513;
  float _1514;
  float _1515;
  int _1516;
  float _1526;
  float _1527;
  float _1528;
  float _1530;
  float _1531;
  float _1532;
  float _1534;
  float _1535;
  float _1536;
  float _1538;
  float _1539;
  float _1540;
  float _1542;
  float _1543;
  float _1544;
  float _1556;
  float _1561;
  float _1562;
  int _1563;
  float _1570;
  float _1571;
  float _1573;
  float _1574;
  float _1575;
  float _1576;
  float _1577;
  float _1578;
  float _1587;
  float _1589;
  float _1590;
  float _1592;
  float _1594;
  float _1595;
  float _1596;
  float _1602;
  float _1603;
  float _1618;
  float _1619;
  float _1620;
  float4 _1625;
  float4 _1629;
  float _1639;
  float _1640;
  float _1641;
  int _1669;
  float _1676;
  float _1677;
  float _1679;
  float _1686;
  float _1687;
  float _1688;
  int _1691;
  float4 _1696;
  float _1706;
  float _1707;
  float _1708;
  int _1736;
  float _1743;
  float _1744;
  float _1746;
  int _1760;
  float _1767;
  float _1768;
  float _1775;
  float _1776;
  float _1777;
  int _1778;
  int _1785;
  int _1786;
  int _1790;
  bool _1791;
  int _1799;
  float _1806;
  float _1807;
  float _1811;
  float _1812;
  float _1813;
  float _1814;
  float _1816;
  float _1817;
  float _1818;
  float _1820;
  float _1821;
  float _1822;
  float _1824;
  float _1825;
  float _1826;
  float _1828;
  float _1829;
  float _1830;
  float _1842;
  float _1847;
  float _1848;
  int _1849;
  int _1856;
  int _1857;
  float _1858;
  float _1861;
  float _1862;
  float _1864;
  float _1865;
  float _1866;
  float _1867;
  float _1871;
  float _1874;
  float _1876;
  bool _1879;
  bool _1880;
  bool _1881;
  bool _1882;
  float _1891;
  float _1892;
  float _1893;
  float _1894;
  float _1901;
  float _1902;
  float _1906;
  float _1908;
  float _1910;
  float _1916;
  float _1918;
  float _1920;
  float _1933;
  float _1934;
  float _1936;
  float _1941;
  float _1943;
  float _1945;
  float _1956;
  float _1975;
  bool _1978;
  bool _1979;
  bool _1980;
  bool _1981;
  float _1990;
  float _2001;
  float _2050;
  float _2053;
  float _2055;
  bool _2058;
  bool _2059;
  bool _2060;
  bool _2061;
  float _2070;
  float _2071;
  float _2073;
  float _2078;
  float _2085;
  float _2091;
  float _2102;
  float _2121;
  bool _2124;
  bool _2125;
  bool _2126;
  bool _2127;
  float _2136;
  float _2146;
  float _2192;
  float _2193;
  float _2197;
  float _2200;
  float _2202;
  bool _2205;
  bool _2206;
  bool _2207;
  bool _2208;
  float _2217;
  float _2218;
  float _2224;
  float _2231;
  float _2237;
  float _2248;
  float _2267;
  bool _2270;
  bool _2271;
  bool _2272;
  bool _2273;
  float _2282;
  float _2292;
  int _2349;
  float _2356;
  float _2357;
  float _2371;
  float _2372;
  float _2379;
  int _2384;
  float _2391;
  float _2392;
  float _2394;
  float _2401;
  float _2402;
  float _2403;
  uint _2404;
  float _2406;
  float _2419;
  bool _2420;
  float _2423;
  float _2425;
  float _2426;
  float _2449;
  float _2450;
  float _2451;
  float _2453;
  float _2454;
  float _2455;
  float _2457;
  float _2458;
  float _2459;
  float _2475;
  float _2476;
  float _2477;
  float _2478;
  float _2479;
  float _2486;
  float _2487;
  float _2488;
  float _2507;
  float _2508;
  float _2509;
  float _2510;
  float _2511;
  float _2512;
  float _2513;
  float _2514;
  float _2515;
  float _2561;
  float _2562;
  float _2563;
  float _2564;
  float _2565;
  float _2566;
  float _2567;
  float _2569;
  int _2571;
  float _2575;
  float _2584;
  float _2585;
  float _2586;
  float _2587;
  float _2593;
  float _2596;
  float _2603;
  float _2604;
  float _2605;
  float _2634;
  float _2659;
  float _2660;
  float _2661;
  float _2680;
  float _2681;
  float _2682;
  float _2683;
  float _2686;
  float _2688;
  float _2692;
  float _2693;
  float _2694;
  float _2695;
  float _2697;
  float _2700;
  float _2720;
  float _2721;
  float _2725;
  float _2729;
  float _2730;
  float _2731;
  float _2732;
  float _2734;
  float _2735;
  float _2736;
  float _2738;
  float _2739;
  float _2740;
  float _2742;
  float _2743;
  float _2744;
  float _2757;
  float _2762;
  float _2781;
  float _2782;
  float _2786;
  float _2794;
  float _2829;
  float _2830;
  float _2834;
  float _2851;
  float _2852;
  float _2853;
  int __loop_jump_target = -1;
  _26 = _materialIndex;
  _28 = _exposure0.x;
  _30 = 1.0f / max(0.001f, _28);
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_32.x, _32.y);
  _53 = _bufferSizeAndInvSize.x;
  _54 = _bufferSizeAndInvSize.y;
  _62 = _frameNumber.x;
  _65 = (float)((uint)((uint)(((int)((uint)((uint)(_62)) * (uint)(1551))) & 15)));
  _66 = (float)((int)((int)((_53 + -1.0f) * saturate(TEXCOORD.x))));
  _67 = (float)((int)((int)((_54 + -1.0f) * saturate(TEXCOORD.y))));
  _76 = -0.0f - frac(frac(dot(float2(((_65 * 32.665f) + _66), ((_65 * 11.815f) + _67)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
  _85 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_depth_sample]
  _88 = _bufferSizeAndInvSize.x;
  _89 = _bufferSizeAndInvSize.y;
  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _97 = __3__36__0__0__g_gbufferNormal.Load(int3(((int)((uint)((_88 * TEXCOORD.x) + -0.5f))), ((int)((uint)((_89 * TEXCOORD.y) + -0.5f))), 0));
  _110 = (saturate(_97.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _111 = (saturate(_97.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _112 = (saturate(_97.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _114 = rsqrt(dot(float3(_110, _111, _112), float3(_110, _111, _112)));  // [sem: invLength]
  _115 = _114 * _110;
  _116 = _114 * _111;
  _117 = _112 * _114;
  _119 = (TEXCOORD.x * 2.0f) + -1.0f;
  _120 = TEXCOORD.y * 2.0f;
  _121 = 1.0f - _120;
  _122 = max(1e-07f, _85.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
  _124 = _invViewProj[0].x;
  _125 = _invViewProj[1].x;
  _126 = _invViewProj[2].x;
  _127 = _invViewProj[3].x;
  _129 = _invViewProj[0].y;
  _130 = _invViewProj[1].y;
  _131 = _invViewProj[2].y;
  _132 = _invViewProj[3].y;
  _134 = _invViewProj[0].z;
  _135 = _invViewProj[1].z;
  _136 = _invViewProj[2].z;
  _137 = _invViewProj[3].z;
  _139 = _invViewProj[0].w;
  _140 = _invViewProj[1].w;
  _141 = _invViewProj[2].w;
  _142 = _invViewProj[3].w;
  _158 = mad(_137, _122, mad(_132, _121, (_127 * _119))) + _142;
  _159 = (mad(_134, _122, mad(_129, _121, (_124 * _119))) + _139) / _158;
  _160 = (mad(_135, _122, mad(_130, _121, (_125 * _119))) + _140) / _158;
  _161 = (mad(_136, _122, mad(_131, _121, (_126 * _119))) + _141) / _158;
  _163 = _invViewProjRelative[0].x;
  _164 = _invViewProjRelative[1].x;
  _165 = _invViewProjRelative[2].x;
  _166 = _invViewProjRelative[3].x;
  _168 = _invViewProjRelative[0].y;
  _169 = _invViewProjRelative[1].y;
  _170 = _invViewProjRelative[2].y;
  _171 = _invViewProjRelative[3].y;
  _173 = _invViewProjRelative[0].z;
  _174 = _invViewProjRelative[1].z;
  _175 = _invViewProjRelative[2].z;
  _176 = _invViewProjRelative[3].z;
  _178 = _invViewProjRelative[0].w;
  _179 = _invViewProjRelative[1].w;
  _180 = _invViewProjRelative[2].w;
  _181 = _invViewProjRelative[3].w;
  _197 = mad(_176, _122, mad(_171, _121, (_166 * _119))) + _181;
  _198 = (mad(_173, _122, mad(_168, _121, (_163 * _119))) + _178) / _197;
  _199 = (mad(_174, _122, mad(_169, _121, (_164 * _119))) + _179) / _197;
  _200 = (mad(_175, _122, mad(_170, _121, (_165 * _119))) + _180) / _197;
  _202 = rsqrt(dot(float3(_198, _199, _200), float3(_198, _199, _200)));  // [sem: invLength]
  _203 = _202 * _198;
  _204 = _202 * _199;
  _205 = _202 * _200;
  _208 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _218 = (pow(_208.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _219 = (pow(_208.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _220 = (pow(_208.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _245 = exp2(log2(max(0.0f, (_218 + -0.8359375f)) / (18.851562f - (_218 * 18.6875f))) * 6.277395f) * 10000.0f;
  _246 = exp2(log2(max(0.0f, (_219 + -0.8359375f)) / (18.851562f - (_219 * 18.6875f))) * 6.277395f) * 10000.0f;
  _247 = exp2(log2(max(0.0f, (_220 + -0.8359375f)) / (18.851562f - (_220 * 18.6875f))) * 6.277395f) * 10000.0f;
  _250 = or((_85.x < 1e-07f), (_85.x == 1.0f));
  _252 = _viewPos.x;
  _253 = _viewPos.y;
  _254 = _viewPos.z;
  _255 = _159 - _252;
  _256 = _160 - _253;
  _257 = _161 - _254;
  _265 = _viewPosPrev.x;
  _266 = _viewPosPrev.y;
  _267 = _viewPosPrev.z;
  _268 = _252 - _265;
  _269 = _253 - _266;
  _270 = _254 - _267;
  _272 = _viewPos.x;
  _273 = _viewPos.y;
  _274 = _viewPos.z;
  _278 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessWorldLoading_load]
  _285 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_278 < (uint)170000), _278, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._cubeSpaceGradientRatio;
  _286 = WaveReadLaneFirst(_285);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
  _287 = _76 * 0.01f;
  _297 = frac((_272 * 0.01f) - (_268 * _287)) + 2000.0f;
  _298 = frac((_273 * 0.01f) - (_269 * _287)) + 2000.0f;
  _301 = _time.x;
  _306 = (frac((_274 * 0.01f) - (_270 * _287)) + 2000.0f) + (frac(_301 * 0.1f) - (_76 * 0.005f));
  _308 = 0.0f;
  _309 = 0;
  while(true) {
    _316 = ((_308 * _203) + _297) * 4.0f;
    _320 = frac(abs(_316));
    _324 = (select((_316 >= (-0.0f - _316)), _320, (-0.0f - _320)) * 0.25f) + -0.125f;
    _325 = ((_308 * _204) + _298) * 4.0f;
    _329 = frac(abs(_325));
    _333 = (select((_325 >= (-0.0f - _325)), _329, (-0.0f - _329)) * 0.25f) + -0.125f;
    _334 = ((_308 * _205) + _306) * 4.0f;
    _338 = frac(abs(_334));
    _342 = (select((_334 >= (-0.0f - _334)), _338, (-0.0f - _338)) * 0.25f) + -0.125f;
    _344 = _time.x;
    _345 = _344 * 0.5f;
    _346 = cos(_345);
    _347 = sin(_345);
    _348 = -0.0f - _347;
    _352 = mad(_342, _346, (_347 * _333));
    _360 = abs(mad(_352, _348, (_346 * _324))) + -0.0005f;
    _361 = abs(mad(_342, _348, (_346 * _333))) + -0.0005f;
    _362 = abs(mad(_352, _346, (_347 * _324))) + -0.0005f;
    _363 = max(_360, 0.0f);
    _364 = max(_361, 0.0f);
    _365 = max(_362, 0.0f);
    _375 = min(max(_360, max(_361, _362)), 0.0f) + sqrt(((_364 * _364) + (_363 * _363)) + (_365 * _365));
    if (!(_375 < (_308 * 0.001f))) {
      _379 = _375 + _308;
      _380 = (int)(_309) + (int)(1);
      if ((int)_380 < (int)80) {
        _308 = _379;
        _309 = _380;
        continue;
      } else {
        _383 = _379;
      }
    } else {
      _383 = _308;
    }
    break;
    break;
  }
  _387 = (_383 * _203) + _297;
  _388 = (_383 * _204) + _298;
  _389 = (_383 * _205) + _306;
  _390 = _387 * 4.0f;
  _394 = frac(abs(_390));
  _398 = (select((_390 >= (-0.0f - _390)), _394, (-0.0f - _394)) * 0.25f) + -0.125f;
  _399 = _388 * 4.0f;
  _403 = frac(abs(_399));
  _407 = (select((_399 >= (-0.0f - _399)), _403, (-0.0f - _403)) * 0.25f) + -0.125f;
  _408 = _389 * 4.0f;
  _412 = frac(abs(_408));
  _416 = (select((_408 >= (-0.0f - _408)), _412, (-0.0f - _412)) * 0.25f) + -0.125f;
  _417 = _407 * _346;
  _419 = _407 * _347;
  _420 = mad(_416, _346, _419);
  _421 = _398 * _346;
  _423 = _398 * _347;
  _428 = abs(mad(_420, _348, _421)) + -0.0005f;
  _429 = abs(mad(_416, _348, _417)) + -0.0005f;
  _430 = abs(mad(_420, _346, _423)) + -0.0005f;
  _431 = max(_428, 0.0f);
  _432 = max(_429, 0.0f);
  _433 = max(_430, 0.0f);
  _435 = _432 * _432;
  _443 = min(max(_428, max(_429, _430)), 0.0f) + sqrt((_435 + (_431 * _431)) + (_433 * _433));
  _445 = (_387 + 0.001f) * 4.0f;
  _449 = frac(abs(_445));
  _453 = (select((_445 >= (-0.0f - _445)), _449, (-0.0f - _449)) * 0.25f) + -0.125f;
  _460 = abs(mad(_420, _348, (_453 * _346))) + -0.0005f;
  _461 = abs(mad(_420, _346, (_453 * _347))) + -0.0005f;
  _462 = max(_460, 0.0f);
  _463 = max(_461, 0.0f);
  _473 = (_388 + 0.001f) * 4.0f;
  _477 = frac(abs(_473));
  _481 = (select((_473 >= (-0.0f - _473)), _477, (-0.0f - _477)) * 0.25f) + -0.125f;
  _485 = mad(_416, _346, (_481 * _347));
  _491 = abs(mad(_485, _348, _421)) + -0.0005f;
  _492 = abs(mad(_416, _348, (_481 * _346))) + -0.0005f;
  _493 = abs(mad(_485, _346, _423)) + -0.0005f;
  _494 = max(_491, 0.0f);
  _495 = max(_492, 0.0f);
  _496 = max(_493, 0.0f);
  _507 = (_389 + 0.001f) * 4.0f;
  _511 = frac(abs(_507));
  _515 = (select((_507 >= (-0.0f - _507)), _511, (-0.0f - _511)) * 0.25f) + -0.125f;
  _517 = mad(_515, _346, _419);
  _523 = abs(mad(_517, _348, _421)) + -0.0005f;
  _524 = abs(mad(_515, _348, _417)) + -0.0005f;
  _525 = abs(mad(_517, _346, _423)) + -0.0005f;
  _526 = max(_523, 0.0f);
  _527 = max(_524, 0.0f);
  _528 = max(_525, 0.0f);
  _539 = min(max(_460, max(_429, _461)), 0.0f) + (sqrt(((_462 * _462) + _435) + (_463 * _463)) - _443);
  _541 = min(max(_491, max(_492, _493)), 0.0f) + (sqrt(((_495 * _495) + (_494 * _494)) + (_496 * _496)) - _443);
  _543 = min(max(_523, max(_524, _525)), 0.0f) + (sqrt(((_527 * _527) + (_526 * _526)) + (_528 * _528)) - _443);
  _545 = rsqrt(dot(float3(_539, _541, _543), float3(_539, _541, _543)));  // [sem: invLength]
  _550 = _sunDirection.x;
  _551 = _sunDirection.y;
  _552 = _sunDirection.z;
  _553 = -0.0f - _550;
  _554 = -0.0f - _551;
  _555 = -0.0f - _552;
  _557 = rsqrt(dot(float3(_553, _554, _555), float3(_553, _554, _555)));  // [sem: invLength]
  _561 = dot(float3((_545 * _539), (_545 * _541), (_545 * _543)), float3((_557 * _553), (_557 * _554), (_557 * _555)));
  _564 = saturate((_383 * 0.25f) + -0.25f);  // [sem: expr_sat]
  _568 = (_564 * _564) * (3.0f - (_564 * 2.0f));
  if (_250) {
    _580 = exp2(log2(abs(_204)) * 0.5f) * _286;
    _585 = (_580 * 0.03f);
    _586 = (_580 * 0.05f);
    _587 = (_580 * 0.08f);
  } else {
    _585 = 0.0f;
    _586 = 0.0f;
    _587 = 0.0f;
  }
  _592 = exp2(log2((exp2(log2((1.0f - _561) + (_568 * _561)) * 4.0f) * 0.2f) + 0.1f) * 1.5f);
  _593 = _592 * 0.7f;
  _594 = _592 * 0.4f;
  _595 = _592 * 0.1f;
  _605 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessWorldLoading_load]
  _612 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_605 < (uint)170000), _605, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._cubeSpaceEffectRatio;
  _613 = WaveReadLaneFirst(_612);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
  _623 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessWorldLoading_load]
  _630 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_623 < (uint)170000), _623, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._voronoiDotRatio;
  _631 = WaveReadLaneFirst(_630);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
  if (_631 > 0.0f) {
    _634 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _641 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_634 < (uint)170000), _634, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._depthOuterMaskRadius;
    _642 = WaveReadLaneFirst(_641);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _644 = _mainPosition.x;
    _645 = _mainPosition.y;
    _646 = _mainPosition.z;
    _647 = _159 - _644;
    _648 = _160 - _645;
    _649 = _161 - _646;
    _657 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _664 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_657 < (uint)170000), _657, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._invertDepthMask;
    _665 = WaveReadLaneFirst(_664);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _668 = saturate(_85.x);  // [sem: expr_sat]
    _671 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _678 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_671 < (uint)170000), _671, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._depthContrast;
    _679 = WaveReadLaneFirst(_678);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _680 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _687 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_680 < (uint)170000), _680, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._depthIntensity;
    _688 = WaveReadLaneFirst(_687);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _694 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _701 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_694 < (uint)170000), _694, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._bigRippleDistortionIntensity;
    _702 = WaveReadLaneFirst(_701);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    if (_702 > 0.0f) {
      _706 = _mainPosition.x;
      _707 = _mainPosition.z;
      _710 = (_159 - _706) * 0.02f;
      _711 = (_161 - _707) * 0.02f;
      _713 = atan(_711 / _710);
      _716 = (_710 < 0.0f);
      _717 = (_710 == 0.0f);
      _718 = (_711 >= 0.0f);
      _719 = (_711 < 0.0f);
      _729 = sqrt((_710 * _710) + (_711 * _711));
      _732 = select(and(_717, _718), 1.5f, select(and(_717, _719), -1.5f, (select(and(_716, _719), (_713 + -3.1415927f), select(and(_716, _718), (_713 + 3.1415927f), _713)) * 0.9549296f)));
      _734 = _time.x;
      _737 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessWorldLoading_load]
      _744 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_737 < (uint)170000), _737, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._noiseTex;
      _745 = WaveReadLaneFirst(_744);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
      _757 = _time.x;
      _760 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessWorldLoading_load]
      _767 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_760 < (uint)170000), _760, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._noiseTex;
      _768 = WaveReadLaneFirst(_767);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
      _781 = _time.x;
      _784 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessWorldLoading_load]
      _791 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_784 < (uint)170000), _784, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._noiseTex;
      _792 = WaveReadLaneFirst(_791);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
      _802 = (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_792 < (uint)65000), _792, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_732 * 0.16666667f), ((_729 * 0.16666667f) - (_781 * 0.05f)))))).x);
      _803 = ((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_768 < (uint)65000), _768, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_732 * 0.5f), ((_729 * 0.5f) - (_757 * 0.1f)))))).x) + (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_745 < (uint)65000), _745, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_732, (_729 - (_734 * 0.05f)))))).x));
    } else {
      _802 = 0.0f;
      _803 = 0.0f;
    }
    _804 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _811 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_804 < (uint)170000), _804, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._bigRippleIntensity;
    _812 = WaveReadLaneFirst(_811);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    if (_812 > 0.0f) {
      _816 = _time.x;
      _817 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessWorldLoading_load]
      _824 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_817 < (uint)170000), _817, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._bigRippleSpeed;
      _825 = WaveReadLaneFirst(_824);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
      _827 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessWorldLoading_load]
      _834 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_827 < (uint)170000), _827, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._bigRipplePhaseOffset;
      _835 = WaveReadLaneFirst(_834);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
      _838 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessWorldLoading_load]
      _845 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_838 < (uint)170000), _838, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._bigRippleWidth;
      _846 = WaveReadLaneFirst(_845);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
      _848 = _mainPosition.x;
      _849 = _mainPosition.y;
      _850 = _mainPosition.z;
      _854 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessWorldLoading_load]
      _861 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_854 < (uint)170000), _854, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._ripplePosOffset.x;
      // [sem: bindlessParameters_PostProcessWorldLoading_load]
      _862 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_854 < (uint)170000), _854, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._ripplePosOffset.y;
      // [sem: bindlessParameters_PostProcessWorldLoading_load]
      _863 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_854 < (uint)170000), _854, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._ripplePosOffset.z;
      _864 = WaveReadLaneFirst(_861);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
      _865 = WaveReadLaneFirst(_862);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
      _866 = WaveReadLaneFirst(_863);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
      _867 = _864 + (_159 - _848);
      _868 = _865 + (_160 - _849);
      _869 = _866 + (_161 - _850);
      _879 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessWorldLoading_load]
      _886 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_879 < (uint)170000), _879, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._rippleCount;
      _887 = WaveReadLaneFirst(_886);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
      _890 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessWorldLoading_load]
      _897 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_890 < (uint)170000), _890, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._bigRippleDistortionIntensity;
      _898 = WaveReadLaneFirst(_897);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
      _902 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessWorldLoading_load]
      _909 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_902 < (uint)170000), _902, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._bigRippleContrast;
      _910 = WaveReadLaneFirst(_909);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
      _915 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessWorldLoading_load]
      _922 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_915 < (uint)170000), _915, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._bigRippleIntensity;
      _923 = WaveReadLaneFirst(_922);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
      _924 = _923 * saturate(exp2(log2(frac(((((1.0f / max(1e-05f, _846)) * exp2(log2(sqrt(sqrt(dot(float3(_867, _868, _869), float3(_867, _868, _869))))) * 1.2f)) * _887) - frac(_835 + (_825 * _816))) - (_898 * _802))) * _910));
      _928 = _924;
      _929 = (_924 * 0.033104755f);
      _930 = (_924 * 0.043233637f);
    } else {
      _928 = 0.0f;
      _929 = 0.0f;
      _930 = 0.0f;
    }
    _931 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _938 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_931 < (uint)170000), _931, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._rippleWidth;
    _939 = WaveReadLaneFirst(_938);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _941 = _mainPosition.x;
    _942 = _mainPosition.y;
    _943 = _mainPosition.z;
    _947 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _954 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_947 < (uint)170000), _947, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._ripplePosOffset.x;
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _955 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_947 < (uint)170000), _947, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._ripplePosOffset.y;
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _956 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_947 < (uint)170000), _947, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._ripplePosOffset.z;
    _957 = WaveReadLaneFirst(_954);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _958 = WaveReadLaneFirst(_955);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _959 = WaveReadLaneFirst(_956);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _960 = _957 + (_159 - _941);
    _961 = _958 + (_160 - _942);
    _962 = _959 + (_161 - _943);
    _971 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _978 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_971 < (uint)170000), _971, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._rippleWidth;
    _979 = WaveReadLaneFirst(_978);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _980 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _987 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_980 < (uint)170000), _980, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._ripplePosOffset.x;
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _988 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_980 < (uint)170000), _980, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._ripplePosOffset.y;
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _989 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_980 < (uint)170000), _980, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._ripplePosOffset.z;
    _990 = WaveReadLaneFirst(_987);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _991 = WaveReadLaneFirst(_988);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _992 = WaveReadLaneFirst(_989);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _993 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _1000 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_993 < (uint)170000), _993, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._rippleCount;
    _1001 = WaveReadLaneFirst(_1000);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _1006 = _time.x;
    _1009 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _1016 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1009 < (uint)170000), _1009, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._rippleSpeed;
    _1017 = WaveReadLaneFirst(_1016);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    if ((sqrt(((_255 * _255) + (_256 * _256)) + (_257 * _257)) + -1500.0f) < 1.0f) {
      _1032 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessWorldLoading_load]
      _1039 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1032 < (uint)170000), _1032, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._voronoiDotDensity;
      _1040 = WaveReadLaneFirst(_1039);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
      _1053 = _1040;
    } else {
      _1042 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessWorldLoading_load]
      _1049 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1042 < (uint)170000), _1042, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._voronoiDotDensity;
      _1050 = WaveReadLaneFirst(_1049);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
      _1053 = (_1050 * 0.25f);
    }
    _1054 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _1061 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1054 < (uint)170000), _1054, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._voronoiScrollSpeed.x;
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _1062 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1054 < (uint)170000), _1054, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._voronoiScrollSpeed.y;
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _1063 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1054 < (uint)170000), _1054, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._voronoiScrollSpeed.z;
    _1064 = WaveReadLaneFirst(_1061);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _1065 = WaveReadLaneFirst(_1062);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _1066 = WaveReadLaneFirst(_1063);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _1067 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _1074 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1067 < (uint)170000), _1067, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._voronoiOffset;
    _1075 = WaveReadLaneFirst(_1074);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _1076 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _1083 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1076 < (uint)170000), _1076, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._voronoiMovementSpeed;
    _1084 = WaveReadLaneFirst(_1083);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _1085 = _76 * 1.5f;
    _1092 = _928 * 3.0f;
    _1097 = _time.x;
    _1106 = (_1097 * _1064) + (_1053 * ((_159 - (_268 * _1085)) - _1092));
    _1107 = (_1097 * _1065) + (_1053 * ((_160 - (_269 * _1085)) - _1092));
    _1108 = (_1097 * _1066) + (_1053 * ((_161 - (_270 * _1085)) - _1092));
    _1115 = floor(_1106);
    _1116 = floor(_1107);
    _1117 = floor(_1108);
    _1119 = 1e+14f;
    _1120 = 0.0f;
    _1121 = 0.0f;
    _1122 = 0.0f;
    _1123 = -1;
    while(true) {
      _1128 = _1119;
      _1129 = _1120;
      _1130 = _1121;
      _1131 = _1122;
      _1132 = -1;
      while(true) {
        _1137 = _1128;
        _1138 = _1129;
        _1139 = _1130;
        _1140 = _1131;
        _1141 = -1;
        while(true) {
          _1142 = (float)((int)(_1123));
          _1143 = (float)((int)(_1132));
          _1144 = (float)((int)(_1141));
          _1151 = (uint)((uint)(asint((_1143 + _1116)))) * (uint)(1025);
          _1154 = (uint)((uint)(((uint)((uint)(_1151)) >> 6) ^ _1151)) * (uint)(9);
          _1159 = (uint)((uint)(asint((_1144 + _1117)))) * (uint)(1025);
          _1162 = (uint)((uint)(((uint)((uint)(_1159)) >> 6) ^ _1159)) * (uint)(9);
          _1167 = (uint)((uint)((((int)((uint)((uint)(((uint)((uint)(_1154)) >> 11) ^ _1154)) * (uint)(32769))) ^ asint((_1142 + _1115))) ^ ((int)((uint)((uint)(((uint)((uint)(_1162)) >> 11) ^ _1162)) * (uint)(32769))))) * (uint)(1025);
          _1170 = (uint)((uint)(((uint)((uint)(_1167)) >> 6) ^ _1167)) * (uint)(9);
          _1181 = sin(((((_1097 + 1000.0f) * _1084) + _1075) * 2.0f) * (asfloat(((int)(((int)((uint)((uint)(((uint)((uint)(_1170)) >> 11) ^ _1170)) * (uint)(32769))) & 8388607) | (int)(1065353216))) + -1.0f));
          _1182 = _1181 + _1142;
          _1183 = _1181 + _1143;
          _1184 = _1181 + _1144;
          _1185 = (frac(_1106) + -0.5f) - _1182;
          _1186 = (frac(_1107) + -0.5f) - _1183;
          _1187 = (frac(_1108) + -0.5f) - _1184;
          _1193 = sqrt(((_1186 * _1186) + (_1185 * _1185)) + (_1187 * _1187));
          _1194 = (_1193 < _1137);
          _1195 = select(_1194, _1193, _1137);
          _1196 = select(_1194, _1182, _1138);
          _1197 = select(_1194, _1183, _1139);
          _1198 = select(_1194, _1184, _1140);
          _1199 = (int)(_1141) + (int)(1);
          if (!(_1199 == 2)) {
            _1137 = _1195;
            _1138 = _1196;
            _1139 = _1197;
            _1140 = _1198;
            _1141 = _1199;
            continue;
          }
          break;
          break;
        }
        _1134 = (int)(_1132) + (int)(1);
        if (!(_1134 == 2)) {
          _1128 = _1195;
          _1129 = _1196;
          _1130 = _1197;
          _1131 = _1198;
          _1132 = _1134;
          continue;
        }
        break;
        break;
      }
      _1125 = (int)(_1123) + (int)(1);
      if (!(_1125 == 2)) {
        _1119 = _1195;
        _1120 = _1196;
        _1121 = _1197;
        _1122 = _1198;
        _1123 = _1125;
        continue;
      }
      break;
      break;
    }
    _1205 = (_1196 + _1115) / _1053;
    _1206 = (_1197 + _1116) / _1053;
    _1207 = (_1198 + _1117) / _1053;
    _1209 = _viewProj[0].x;
    _1210 = _viewProj[1].x;
    _1211 = _viewProj[3].x;
    _1213 = _viewProj[0].y;
    _1214 = _viewProj[1].y;
    _1215 = _viewProj[3].y;
    _1217 = _viewProj[0].z;
    _1218 = _viewProj[1].z;
    _1219 = _viewProj[3].z;
    _1221 = _viewProj[0].w;
    _1222 = _viewProj[1].w;
    _1223 = _viewProj[3].w;
    _1235 = mad(_1219, _1207, mad(_1215, _1206, (_1211 * _1205))) + _1223;
    // [sem: _3__36__0__0__g_sceneColor_sample]
    _1244 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(((((mad(_1217, _1207, mad(_1213, _1206, (_1209 * _1205))) + _1221) / _1235) * 0.5f) + 0.5f), (0.5f - (((mad(_1218, _1207, mad(_1214, _1206, (_1210 * _1205))) + _1222) / _1235) * 0.5f))));
    _1254 = (pow(_1244.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _1255 = (pow(_1244.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _1256 = (pow(_1244.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _1288 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _1295 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1288 < (uint)170000), _1288, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._voronoiDotThreshold;
    _1296 = WaveReadLaneFirst(_1295);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _1298 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _1305 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1298 < (uint)170000), _1298, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._rippleIntensity;
    _1306 = WaveReadLaneFirst(_1305);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _1311 = ((_1296 * select(_250, 0.0f, _1195)) - (_1306 * (((_928 * 0.5f) + 1.0f) - ((frac((((exp2(log2(sqrt(sqrt(dot(float3(_960, _961, _962), float3(_960, _961, _962))))) * 1.2f) * 40.0f) * (1.0f / max(1e-05f, _939))) * _1001) - (_1017 * (_1006 + (_803 * 1.5f)))) + (_803 * 0.3f)) * max(0.0f, (1.0f - ((1.0f - ((1.0f / max(1e-05f, _642)) * sqrt(dot(float3(_647, _648, _649), float3(_647, _648, _649))))) * 2.0f))))))) + min(max(saturate(exp2(log2(_688 * select((((float)((uint)((uint)(_665)))) == 1.0f), (1.0f - _668), _668)) * _679)), 0.0f), 1.0f);
    _1315 = saturate(_1311 / max((0.1f / _1311), 0.0f));  // [sem: expr_sat]
    _1322 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _1329 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1322 < (uint)170000), _1322, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._voronoiDotRatio;
    _1330 = WaveReadLaneFirst(_1329);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _1333 = (_1330 * (1.0f - floor((_1315 * _1315) * (3.0f - (_1315 * 2.0f)))));
    _1334 = select(_250, 0.0f, (exp2(log2(max(0.0f, (_1254 + -0.8359375f)) / (18.851562f - (_1254 * 18.6875f))) * 6.277395f) * 10000.0f));
    _1335 = select(_250, 0.0f, (exp2(log2(max(0.0f, (_1255 + -0.8359375f)) / (18.851562f - (_1255 * 18.6875f))) * 6.277395f) * 10000.0f));
    _1336 = select(_250, 0.0f, (exp2(log2(max(0.0f, (_1256 + -0.8359375f)) / (18.851562f - (_1256 * 18.6875f))) * 6.277395f) * 10000.0f));
    _1337 = _929;
    _1338 = _930;
  } else {
    _1333 = 0.0f;
    _1334 = 0.0f;
    _1335 = 0.0f;
    _1336 = 0.0f;
    _1337 = 0.0f;
    _1338 = 0.0f;
  }
  _1346 = _exposure0.x;
  _1348 = 0.001f / max(0.001f, _1346);
  _1351 = (((_1334 * _1333) + (saturate(_613 * (lerp(_593, _585, _568))) * _30)) + (_1337 * 0.01f)) + _1348;
  _1354 = (((_1335 * _1333) + (saturate(_613 * (lerp(_594, _586, _568))) * _30)) + (_1337 * 0.01f)) + _1348;
  _1357 = (((_1336 * _1333) + (saturate(_613 * (lerp(_595, _587, _568))) * _30)) + (_1338 * 0.01f)) + _1348;
  _1358 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessWorldLoading_load]
  _1365 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1358 < (uint)170000), _1358, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._radius;
  _1366 = WaveReadLaneFirst(_1365);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
  if (_1366 > 0.001f) {
    _1369 = ddx_coarse(_203);
    _1370 = ddx_coarse(_204);
    _1371 = ddx_coarse(_205);
    _1372 = ddy_coarse(_203);
    _1373 = ddy_coarse(_204);
    _1374 = ddy_coarse(_205);
    _1375 = ddx_coarse(TEXCOORD.x);
    _1376 = ddx_coarse(TEXCOORD.y);
    _1377 = ddy_coarse(TEXCOORD.x);
    _1378 = ddy_coarse(TEXCOORD.y);
    _1381 = (_1373 * _117) - (_1374 * _116);
    _1384 = (_1374 * _115) - (_1372 * _117);
    _1387 = (_1372 * _116) - (_1373 * _115);
    _1390 = (_1371 * _116) - (_1370 * _117);
    _1393 = (_1369 * _117) - (_1371 * _115);
    _1396 = (_1370 * _115) - (_1369 * _116);
    _1403 = (_1377 * _1390) + (_1381 * _1375);
    _1404 = (_1377 * _1393) + (_1384 * _1375);
    _1405 = (_1377 * _1396) + (_1387 * _1375);
    _1412 = (_1378 * _1390) + (_1381 * _1376);
    _1413 = (_1378 * _1393) + (_1384 * _1376);
    _1414 = (_1378 * _1396) + (_1376 * _1387);
    _1417 = max(dot(float3(_1403, _1404, _1405), float3(_1403, _1404, _1405)), dot(float3(_1412, _1413, _1414), float3(_1412, _1413, _1414)));
    _1420 = rsqrt(select((!(_1417 == 0.0f)), _1417, 0.1f));  // [sem: rsqrt_val]
    _1423 = _1420 * _203;
    _1428 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _1435 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1428 < (uint)170000), _1428, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._squareSize;
    _1436 = WaveReadLaneFirst(_1435);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _1437 = _1436 * _159;
    _1438 = _1436 * _160;
    _1439 = _1436 * _161;
    _1440 = floor(_1437);
    _1441 = floor(_1438);
    _1442 = floor(_1439);
    _1444 = 10.0f;
    _1445 = 0.0f;
    _1446 = 0.0f;
    _1447 = 0.0f;
    _1448 = -1;
    while(true) {
      _1453 = _1444;
      _1454 = _1445;
      _1455 = _1446;
      _1456 = _1447;
      _1457 = -1;
      while(true) {
        _1462 = _1453;
        _1463 = _1454;
        _1464 = _1455;
        _1465 = _1456;
        _1466 = -1;
        while(true) {
          _1467 = (float)((int)(_1466));
          _1468 = (float)((int)(_1457));
          _1469 = (float)((int)(_1448));
          _1473 = sin(_1467 + _1440);
          _1474 = sin(_1468 + _1441);
          _1475 = sin(_1469 + _1442);
          _1489 = _time.x;
          _1490 = _1489 * 0.2f;
          _1497 = sin(_1490 * frac(sin(dot(float3(_1473, _1474, _1475), float3(12.989f, 78.233f, 37.719f))) * 143758.55f)) + _1467;
          _1498 = sin(_1490 * frac(sin(dot(float3(_1473, _1474, _1475), float3(39.346f, 11.135f, 83.155f))) * 143758.55f)) + _1468;
          _1499 = sin(_1490 * frac(sin(dot(float3(_1473, _1474, _1475), float3(73.156f, 52.235f, 9.151f))) * 143758.55f)) + _1469;
          _1510 = max(abs((_1440 - _1437) + _1497), max(abs((_1441 - _1438) + _1498), abs((_1442 - _1439) + _1499)));
          _1511 = (_1510 < _1462);
          _1512 = select(_1511, _1510, _1462);
          _1513 = select(_1511, _1497, _1463);
          _1514 = select(_1511, _1498, _1464);
          _1515 = select(_1511, _1499, _1465);
          _1516 = (int)(_1466) + (int)(1);
          if (!(_1516 == 2)) {
            _1462 = _1512;
            _1463 = _1513;
            _1464 = _1514;
            _1465 = _1515;
            _1466 = _1516;
            continue;
          }
          break;
          break;
        }
        _1459 = (int)(_1457) + (int)(1);
        if (!(_1459 == 2)) {
          _1453 = _1512;
          _1454 = _1513;
          _1455 = _1514;
          _1456 = _1515;
          _1457 = _1459;
          continue;
        }
        break;
        break;
      }
      _1450 = (int)(_1448) + (int)(1);
      if (!(_1450 == 2)) {
        _1444 = _1512;
        _1445 = _1513;
        _1446 = _1514;
        _1447 = _1515;
        _1448 = _1450;
        continue;
      }
      break;
      break;
    }
    _1526 = (_1513 + _1440) / _1436;
    _1527 = (_1514 + _1441) / _1436;
    _1528 = (_1515 + _1442) / _1436;
    _1530 = _viewProj[0].x;
    _1531 = _viewProj[1].x;
    _1532 = _viewProj[3].x;
    _1534 = _viewProj[0].y;
    _1535 = _viewProj[1].y;
    _1536 = _viewProj[3].y;
    _1538 = _viewProj[0].z;
    _1539 = _viewProj[1].z;
    _1540 = _viewProj[3].z;
    _1542 = _viewProj[0].w;
    _1543 = _viewProj[1].w;
    _1544 = _viewProj[3].w;
    _1556 = mad(_1540, _1528, mad(_1536, _1527, (_1532 * _1526))) + _1544;
    _1561 = (((mad(_1538, _1528, mad(_1534, _1527, (_1530 * _1526))) + _1542) / _1556) * 0.5f) + 0.5f;
    _1562 = 0.5f - (((mad(_1539, _1528, mad(_1535, _1527, (_1531 * _1526))) + _1543) / _1556) * 0.5f);
    _1563 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _1570 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1563 < (uint)170000), _1563, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._radius;
    _1571 = WaveReadLaneFirst(_1570);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _1573 = _mainPosition.x;
    _1574 = _mainPosition.y;
    _1575 = _mainPosition.z;
    _1576 = _1526 - _1573;
    _1577 = _1527 - _1574;
    _1578 = _1528 - _1575;
    // [sem: expr_sat]
    _1587 = saturate(1.0f - ((1.0f - ((1.0f / max(1e-05f, _1571)) * sqrt(dot(float3(_1576, _1577, _1578), float3(_1576, _1577, _1578))))) * 1.0152284f));
    _1589 = 1.0f - saturate(_1587);
    _1590 = _1587 * 0.5f;
    _1592 = (TEXCOORD.x - _1561) / _1589;
    _1594 = (TEXCOORD.y - _1562) / _1589;
    _1595 = sin(_1590);
    _1596 = cos(_1590);
    _1602 = mad((-0.0f - _1595), _1594, (_1596 * _1592)) + _1561;
    _1603 = mad(_1596, _1594, (_1595 * _1592)) + _1562;
    _1611 = _1351;
    _1612 = _1354;
    _1613 = _1357;
    _1614 = 1;
    while(true) {
      _1618 = (((float)((int)((int)(6) - (int)(_1614)))) * 0.16666667f) * ((saturate(_85.x * 1.5f) * 0.5f) * saturate(frac(frac(dot(float2((_66 + 32.665f), (_67 + 11.815f)), float2(0.06711056f, 0.00583715f))) * 52.982918f) + 0.5f));
      _1619 = _1618 * mad((_1420 * _1405), _205, mad((_1420 * _1404), _204, (_1423 * _1403)));
      _1620 = _1618 * mad((_1420 * _1414), _205, mad((_1420 * _1413), _204, (_1423 * _1412)));
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _1625 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1619 + TEXCOORD.x), (_1620 + TEXCOORD.y)));
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _1629 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((_1619 + _1602), (_1620 + _1603)));
      _1639 = (pow(_1629.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _1640 = (pow(_1629.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _1641 = (pow(_1629.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _1669 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessWorldLoading_load]
      _1676 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1669 < (uint)170000), _1669, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._maskThreshold;
      _1677 = WaveReadLaneFirst(_1676);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
      _1679 = (float)((bool)(_1625.w < _1677));
      _1686 = (_1679 * ((exp2(log2(max(0.0f, (_1639 + -0.8359375f)) / (18.851562f - (_1639 * 18.6875f))) * 6.277395f) * 4000.0f) - _1611)) + _1611;
      _1687 = (_1679 * ((exp2(log2(max(0.0f, (_1640 + -0.8359375f)) / (18.851562f - (_1640 * 18.6875f))) * 6.277395f) * 4000.0f) - _1612)) + _1612;
      _1688 = (_1679 * ((exp2(log2(max(0.0f, (_1641 + -0.8359375f)) / (18.851562f - (_1641 * 18.6875f))) * 6.277395f) * 4000.0f) - _1613)) + _1613;
      if (!(_1625.w > 0.9f)) {
        _1691 = (int)(_1614) + (int)(1);
        if ((int)_1691 < (int)6) {
          _1611 = _1686;
          _1612 = _1687;
          _1613 = _1688;
          _1614 = _1691;
          continue;
        }
      }
      break;
      break;
    }
    _1696 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(_1602, _1603));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _1706 = (pow(_1696.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _1707 = (pow(_1696.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _1708 = (pow(_1696.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _1736 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _1743 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1736 < (uint)170000), _1736, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._maskThreshold;
    _1744 = WaveReadLaneFirst(_1743);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _1746 = (float)((bool)(_1625.w < _1744));
    _1757 = ((_1746 * ((exp2(log2(max(0.0f, (_1706 + -0.8359375f)) / (18.851562f - (_1706 * 18.6875f))) * 6.277395f) * 10000.0f) - _1686)) + _1686);
    _1758 = ((_1746 * ((exp2(log2(max(0.0f, (_1707 + -0.8359375f)) / (18.851562f - (_1707 * 18.6875f))) * 6.277395f) * 10000.0f) - _1687)) + _1687);
    _1759 = ((_1746 * ((exp2(log2(max(0.0f, (_1708 + -0.8359375f)) / (18.851562f - (_1708 * 18.6875f))) * 6.277395f) * 10000.0f) - _1688)) + _1688);
  } else {
    _1757 = _1351;
    _1758 = _1354;
    _1759 = _1357;
  }
  _1760 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessWorldLoading_load]
  _1767 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1760 < (uint)170000), _1760, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._ppWorldLoadingRatio;
  _1768 = WaveReadLaneFirst(_1767);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
  _1775 = (_1768 * (_1757 - _245)) + _245;
  _1776 = (_1768 * (_1758 - _246)) + _246;
  _1777 = (_1768 * (_1759 - _247)) + _247;
  _1778 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessWorldLoading_load]
  _1785 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1778 < (uint)170000), _1778, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._excludePlayer;
  _1786 = WaveReadLaneFirst(_1785);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
  if (_1786 == 1) {
    _1790 = _renderPassSelfPlayer;
    _1791 = (((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_32.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_32.y))))))) + 0.5f) * TEXCOORD.y)), 0)))).x) & 255) == _1790);
    _1796 = select(_1791, _245, _1775);
    _1797 = select(_1791, _246, _1776);
    _1798 = select(_1791, _247, _1777);
  } else {
    _1796 = _1775;
    _1797 = _1776;
    _1798 = _1777;
  }
  _1799 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessWorldLoading_load]
  _1806 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1799 < (uint)170000), _1799, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._starburstIntensity;
  _1807 = WaveReadLaneFirst(_1806);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
  if (_1807 > 0.0f) {
    _1811 = _mainPosition.x;
    _1812 = _mainPosition.y;
    _1813 = _mainPosition.z;
    _1814 = _1812 + 1.5f;
    _1816 = _viewProj[0].x;
    _1817 = _viewProj[1].x;
    _1818 = _viewProj[3].x;
    _1820 = _viewProj[0].y;
    _1821 = _viewProj[1].y;
    _1822 = _viewProj[3].y;
    _1824 = _viewProj[0].z;
    _1825 = _viewProj[1].z;
    _1826 = _viewProj[3].z;
    _1828 = _viewProj[0].w;
    _1829 = _viewProj[1].w;
    _1830 = _viewProj[3].w;
    _1842 = mad(_1826, _1813, mad(_1822, _1814, (_1818 * _1811))) + _1830;
    _1847 = (((mad(_1824, _1813, mad(_1820, _1814, (_1816 * _1811))) + _1828) / _1842) * 0.5f) + 0.5f;
    _1848 = 0.5f - (((mad(_1825, _1813, mad(_1821, _1814, (_1817 * _1811))) + _1829) / _1842) * 0.5f);
    _1849 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _1856 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_1849 < (uint)170000), _1849, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._noiseTex;
    _1857 = WaveReadLaneFirst(_1856);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _1858 = TEXCOORD.x - _1847;
    _1861 = _bufferSizeAndInvSize.y;
    _1862 = _bufferSizeAndInvSize.x;
    _1864 = (_1861 / _1862) * (TEXCOORD.y - _1848);
    _1865 = _1858 * 1.1f;
    _1866 = _1864 * 1.1f;
    _1867 = dot(float2(_1847, _1848), float2(0.25f, 0.25f));
    _1871 = sqrt((_1866 * _1866) + (_1865 * _1865));
    _1874 = (pow(_1871, 3.0f));
    _1876 = atan(_1866 / _1865);
    _1879 = (_1865 < 0.0f);
    _1880 = (_1865 == 0.0f);
    _1881 = (_1866 >= 0.0f);
    _1882 = (_1866 < 0.0f);
    _1891 = select(and(_1880, _1881), 15.707964f, select(and(_1880, _1882), -15.707964f, (select(and(_1879, _1882), (_1876 + -3.1415927f), select(and(_1879, _1881), (_1876 + 3.1415927f), _1876)) * 10.0f)));
    _1892 = _1874 * 5.0f;
    _1893 = _1867 * 0.007957747f;
    _1894 = _1867 * 4.774648f;
    _1901 = frac(abs(_1893));
    _1902 = frac(abs(_1894));
    _1906 = select((_1894 >= (-0.0f - _1894)), _1902, (-0.0f - _1902));
    _1908 = sin(select((_1893 >= (-0.0f - _1893)), _1901, (-0.0f - _1901)) * 6.2831855f);
    _1910 = 12.3456f - _1908;
    _1916 = ((_1892 + 2.3456f) - _1908) * 0.015625f;
    _1918 = _time.x;
    _1920 = frac(_1918 * 0.05f);
    // [sem: expr_sat]
    _1933 = saturate(exp2(log2(((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1857 < (uint)65000), _1857, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_1910 + _1891) * 0.015625f) - _1920), (_1916 - _1920))))).x) * 1.5f) * 1.2f);
    _1934 = _1908 + 3.4567f;
    _1936 = _1908 + 45.6789f;
    _1941 = _time.x;
    _1943 = frac(_1941 * 0.05f);
    _1945 = ((_1936 + _1892) * 0.015625f) - _1943;
    _1956 = (_1874 * 0.078125f) - _1943;
    _1975 = atan((-0.0f - _1866) / (-0.0f - _1865));
    _1978 = (_1865 > -0.0f);
    _1979 = (_1865 == -0.0f);
    _1980 = (_1866 <= -0.0f);
    _1981 = (_1866 > -0.0f);
    _1990 = select(and(_1979, _1980), 15.707964f, select(and(_1979, _1981), -15.707964f, (select(and(_1978, _1981), (_1975 + -3.1415927f), select(and(_1978, _1980), (_1975 + 3.1415927f), _1975)) * 10.0f)));
    // [sem: expr_sat]
    _2001 = saturate(exp2(log2(((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1857 < (uint)65000), _1857, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_1990 + _1910) * 0.015625f) - _1943), (_1916 - _1943))))).x) * 1.5f) * 1.2f);
    _2050 = sqrt((_1864 * _1864) + (_1858 * _1858));
    _2053 = (pow(_2050, 3.0f));
    _2055 = atan(_1864 / _1858);
    _2058 = (_1858 < 0.0f);
    _2059 = (_1858 == 0.0f);
    _2060 = (_1864 >= 0.0f);
    _2061 = (_1864 < 0.0f);
    _2070 = select(and(_2059, _2060), 15.707964f, select(and(_2059, _2061), -15.707964f, (select(and(_2058, _2061), (_2055 + -3.1415927f), select(and(_2058, _2060), (_2055 + 3.1415927f), _2055)) * 10.0f)));
    _2071 = _2053 * 5.0f;
    _2073 = 2.3456f - _1908;
    _2078 = ((_2073 + _2071) * 0.015625f) - _1943;
    // [sem: expr_sat]
    _2085 = saturate(exp2(log2(((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1857 < (uint)65000), _1857, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_2070 + _1910) * 0.015625f) - _1943), _2078)))).x) * 1.5f) * 1.2f);
    _2091 = ((_1936 + _2071) * 0.015625f) - _1943;
    _2102 = (_2053 * 0.078125f) - _1943;
    _2121 = atan((-0.0f - _1864) / (-0.0f - _1858));
    _2124 = (_1858 > -0.0f);
    _2125 = (_1858 == -0.0f);
    _2126 = (_1864 <= -0.0f);
    _2127 = (_1864 > -0.0f);
    _2136 = select(and(_2125, _2126), 15.707964f, select(and(_2125, _2127), -15.707964f, (select(and(_2124, _2127), (_2121 + -3.1415927f), select(and(_2124, _2126), (_2121 + 3.1415927f), _2121)) * 10.0f)));
    // [sem: expr_sat]
    _2146 = saturate(exp2(log2(((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1857 < (uint)65000), _1857, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_2136 + _1910) * 0.015625f) - _1943), _2078)))).x) * 1.5f) * 1.2f);
    _2192 = _1858 * 0.9f;
    _2193 = _1864 * 0.9f;
    _2197 = sqrt((_2193 * _2193) + (_2192 * _2192));
    _2200 = (pow(_2197, 3.0f));
    _2202 = atan(_2193 / _2192);
    _2205 = (_2192 < 0.0f);
    _2206 = (_2192 == 0.0f);
    _2207 = (_2193 >= 0.0f);
    _2208 = (_2193 < 0.0f);
    _2217 = select(and(_2206, _2207), 15.707964f, select(and(_2206, _2208), -15.707964f, (select(and(_2205, _2208), (_2202 + -3.1415927f), select(and(_2205, _2207), (_2202 + 3.1415927f), _2202)) * 10.0f)));
    _2218 = _2200 * 5.0f;
    _2224 = ((_2073 + _2218) * 0.015625f) - _1943;
    // [sem: expr_sat]
    _2231 = saturate(exp2(log2(((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1857 < (uint)65000), _1857, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_2217 + _1910) * 0.015625f) - _1943), _2224)))).x) * 1.5f) * 1.2f);
    _2237 = ((_1936 + _2218) * 0.015625f) - _1943;
    _2248 = (_2200 * 0.078125f) - _1943;
    _2267 = atan((-0.0f - _2193) / (-0.0f - _2192));
    _2270 = (_2192 > -0.0f);
    _2271 = (_2192 == -0.0f);
    _2272 = (_2193 <= -0.0f);
    _2273 = (_2193 > -0.0f);
    _2282 = select(and(_2271, _2272), 15.707964f, select(and(_2271, _2273), -15.707964f, (select(and(_2270, _2273), (_2267 + -3.1415927f), select(and(_2270, _2272), (_2267 + 3.1415927f), _2267)) * 10.0f)));
    // [sem: expr_sat]
    _2292 = saturate(exp2(log2(((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1857 < (uint)65000), _1857, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_2282 + _1910) * 0.015625f) - _1943), _2224)))).x) * 1.5f) * 1.2f);
    _2349 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessWorldLoading_load]
    _2356 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_2349 < (uint)170000), _2349, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._starburstIntensity;
    _2357 = WaveReadLaneFirst(_2356);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
    _2368 = (saturate(_2357 * exp2(log2(exp2(log2(saturate(1.1f - (_1871 * 24.0f))) * 10.2f) + (exp2(log2(saturate(1.0f - (_1871 * 2.0f))) * 12.2f) * exp2(log2(max(((((sin((saturate(exp2(log2(((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1857 < (uint)65000), _1857, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_1891 * 0.015625f) - _1943), _1956)))).x) * 1.5f) * 1.2f) + _1906) * 6.2831855f) * 0.5f) + 0.5f) * (saturate(exp2(log2(((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1857 < (uint)65000), _1857, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_1934 + _1891) * 0.015625f) - _1943), _1945)))).x) * 1.5f) * 1.2f) - _1933)) + _1933), ((((sin((saturate(exp2(log2(((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1857 < (uint)65000), _1857, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_1990 * 0.015625f) - _1943), _1956)))).x) * 1.5f) * 1.2f) + _1906) * 6.2831855f) * 0.5f) + 0.5f) * (saturate(exp2(log2(((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1857 < (uint)65000), _1857, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_1990 + _1934) * 0.015625f) - _1943), _1945)))).x) * 1.5f) * 1.2f) - _2001)) + _2001))) * 3.0f))) * 1.4f)) * _30);
    _2369 = (saturate(_2357 * exp2(log2((exp2(log2(saturate(1.1f - (_2050 * 24.0f))) * 10.2f) + (exp2(log2(saturate(1.0f - (_2050 * 2.0f))) * 12.2f) * exp2(log2(max(((((sin((saturate(exp2(log2(((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1857 < (uint)65000), _1857, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_2070 * 0.015625f) - _1943), _2102)))).x) * 1.5f) * 1.2f) + _1906) * 6.2831855f) * 0.5f) + 0.5f) * (saturate(exp2(log2(((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1857 < (uint)65000), _1857, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_2070 + _1934) * 0.015625f) - _1943), _2091)))).x) * 1.5f) * 1.2f) - _2085)) + _2085), ((((sin((saturate(exp2(log2(((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1857 < (uint)65000), _1857, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_2136 * 0.015625f) - _1943), _2102)))).x) * 1.5f) * 1.2f) + _1906) * 6.2831855f) * 0.5f) + 0.5f) * (saturate(exp2(log2(((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1857 < (uint)65000), _1857, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_2136 + _1934) * 0.015625f) - _1943), _2091)))).x) * 1.5f) * 1.2f) - _2146)) + _2146))) * 3.0f))) * 0.6038274f) * 1.4f)) * _30);
    _2370 = (saturate(_2357 * exp2(log2((exp2(log2(saturate(1.1f - (_2197 * 24.0f))) * 10.2f) + (exp2(log2(saturate(1.0f - (_2197 * 2.0f))) * 12.2f) * exp2(log2(max(((((sin((saturate(exp2(log2(((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1857 < (uint)65000), _1857, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_2217 * 0.015625f) - _1943), _2248)))).x) * 1.5f) * 1.2f) + _1906) * 6.2831855f) * 0.5f) + 0.5f) * (saturate(exp2(log2(((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1857 < (uint)65000), _1857, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_2217 + _1934) * 0.015625f) - _1943), _2237)))).x) * 1.5f) * 1.2f) - _2231)) + _2231), ((((sin((saturate(exp2(log2(((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1857 < (uint)65000), _1857, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_2282 * 0.015625f) - _1943), _2248)))).x) * 1.5f) * 1.2f) + _1906) * 6.2831855f) * 0.5f) + 0.5f) * (saturate(exp2(log2(((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_1857 < (uint)65000), _1857, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_2282 + _1934) * 0.015625f) - _1943), _2237)))).x) * 1.5f) * 1.2f) - _2292)) + _2292))) * 3.0f))) * 0.44798842f) * 1.4f)) * _30);
  } else {
    _2368 = 0.0f;
    _2369 = 0.0f;
    _2370 = 0.0f;
  }
  _2371 = TEXCOORD.x + -0.5f;
  _2372 = TEXCOORD.y + -0.5f;
  _2379 = saturate((sqrt((_2372 * _2372) + (_2371 * _2371)) + -0.01f) * 1.010101f);  // [sem: expr_sat]
  _2384 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessWorldLoading_load]
  _2391 = BindlessParameters_PostProcessWorldLoading[((int)((uint)((uint)(select(((uint)_2384 < (uint)170000), _2384, 0))) + (uint)(0)))].BindlessParameters_PostProcessWorldLoading._vignetteIntensity;
  _2392 = WaveReadLaneFirst(_2391);  // [sem: bindlessParameters_PostProcessWorldLoading_load_derived]
  _2394 = 1.0f - (((_2379 * _2379) * (3.0f - (_2379 * 2.0f))) * _2392);
  _2401 = max(0.0f, (_2394 * (_2368 + _1796)));
  _2402 = max(0.0f, (_2394 * (_2369 + _1797)));
  _2403 = max(0.0f, (_2394 * (_2370 + _1798)));
  _2404 = (uint)(SV_Position.y);
  _2406 = _etcParams.y;
  if (_2406 == 1.0f) {
    _2417 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _2404, 0)))).x) & 127)))) + 0.5f);
  } else {
    _2417 = 1.0f;
  }
  _2419 = _localToneMappingParams.w;
  _2420 = (_2419 > 0.0f);
  if (_2420) {
    _2423 = _exposure0.x;
    _2425 = _userImageAdjust.z;
    _2426 = _2425 * _2423;
    _2449 = _slopeParams.x;
    _2450 = _slopeParams.y;
    _2451 = _slopeParams.z;
    _2453 = _offsetParams.x;
    _2454 = _offsetParams.y;
    _2455 = _offsetParams.z;
    _2457 = _powerParams.x;
    _2458 = _powerParams.y;
    _2459 = _powerParams.z;
    _2475 = exp2(log2(max(0.0f, (((_2426 * max(0.0f, (((_2401 * 1.70505f) - (_2402 * 0.62179f)) - (_2403 * 0.08326f)))) * _2449) + _2453))) * _2457);
    _2476 = exp2(log2(max(0.0f, (((max(0.0f, (((_2402 * 1.1408f) - (_2401 * 0.13026f)) - (_2403 * 0.01055f))) * _2426) * _2450) + _2454))) * _2458);
    _2477 = exp2(log2(max(0.0f, (((max(0.0f, (((_2401 * -0.024f) - (_2402 * 0.12897f)) + (_2403 * 1.15297f))) * _2426) * _2451) + _2455))) * _2459);
    _2478 = _powerParams.w;
    _2479 = dot(float3(_2475, _2476, _2477), float3(0.212671f, 0.71516f, 0.072169f));
    _2486 = ((_2475 - _2479) * _2478) + _2479;
    _2487 = ((_2476 - _2479) * _2478) + _2479;
    _2488 = ((_2477 - _2479) * _2478) + _2479;
    _2507 = min(max(log2(mad(_2488, 0.079223745f, mad(_2487, 0.0784336f, (_2486 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _2508 = min(max(log2(mad(_2488, 0.07916613f, mad(_2487, 0.87846863f, (_2486 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _2509 = min(max(log2(mad(_2488, 0.879143f, mad(_2487, 0.0784336f, (_2486 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _2510 = _2507 * 0.060606062f;
    _2511 = _2508 * 0.060606062f;
    _2512 = _2509 * 0.060606062f;
    _2513 = _2510 * _2510;
    _2514 = _2511 * _2511;
    _2515 = _2512 * _2512;
    _2561 = min(0.0f, (-0.0f - (((_2507 * 0.0072181816f) + ((_2513 * 0.4298f) + (((_2513 * _2513) * ((31.96f - (_2507 * 2.4327273f)) + (_2513 * 15.5f))) - ((_2507 * 0.41624245f) * _2513)))) + -0.00232f)));
    _2562 = min(0.0f, (-0.0f - (((_2508 * 0.0072181816f) + ((_2514 * 0.4298f) + (((_2514 * _2514) * ((31.96f - (_2508 * 2.4327273f)) + (_2514 * 15.5f))) - ((_2508 * 0.41624245f) * _2514)))) + -0.00232f)));
    _2563 = min(0.0f, (-0.0f - (((_2509 * 0.0072181816f) + ((_2515 * 0.4298f) + (((_2515 * _2515) * ((31.96f - (_2509 * 2.4327273f)) + (_2515 * 15.5f))) - ((_2509 * 0.41624245f) * _2515)))) + -0.00232f)));
    _2564 = -0.0f - _2561;
    _2565 = -0.0f - _2562;
    _2566 = -0.0f - _2563;
    _2567 = dot(float3(_2564, _2565, _2566), float3(0.2126f, 0.7152f, 0.0722f));
    _2569 = _exposure2.x;
    _2571 = _nightToneParm;
    if (_2571 == 1) {
      _2575 = _time.w;
      _2584 = exp2(exp2(log2(abs((_2575 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _2585 = -0.79999995f / _2584;
      _2586 = -1.2f / _2584;
      _2587 = 0.20000005f / _2584;
      _2593 = saturate((_2569 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _2596 = saturate((_2569 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _2603 = (_2585 + 1.4f) + (_2596 * (-0.39999998f - _2585));
      _2604 = (_2586 + 1.6f) + (_2596 * (-0.6f - _2586));
      _2605 = (_2587 + 0.9f) + (_2596 * (0.5f - _2587));
      _2622 = (lerp(_2604, 1.2f, _2593));  // [sem: blended]
      _2623 = (lerp(_2603, 1.0f, _2593));  // [sem: blended]
      _2624 = (lerp(_2605, 1.4f, _2593));  // [sem: blended]
    } else {
      _2622 = ((saturate((_2569 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _2623 = 1.0f;  // [sem: blended]
      _2624 = 1.4f;  // [sem: blended]
    }
    _2634 = 1.0f - _2622;
    _2659 = ((exp2(log2(((saturate((_2561 * _2561) * _2564) * _2634) + _2622) * _2564) * _2623) - _2567) * _2624) + _2567;
    _2660 = ((exp2(log2(((saturate((_2562 * _2562) * _2565) * _2634) + _2622) * _2565) * _2623) - _2567) * _2624) + _2567;
    _2661 = ((exp2(log2(((saturate((_2563 * _2563) * _2566) * _2634) + _2622) * _2566) * _2623) - _2567) * _2624) + _2567;
    _2680 = saturate(exp2(log2(mad(_2661, -0.09902974f, mad(_2660, -0.09802088f, (_2659 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _2681 = saturate(exp2(log2(mad(_2661, -0.098961174f, mad(_2660, 1.1519032f, (_2659 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _2682 = saturate(exp2(log2(mad(_2661, 1.1510737f, mad(_2660, -0.09804345f, (_2659 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _2683 = _etcParams.z;
    if (_2683 == 0.0f) {
      _2686 = _etcParams.w;
      _2688 = 1.0f - abs(_2686);
      _2692 = saturate(_2686);  // [sem: _2686_sat]
      _2693 = (_2688 * _2680) + _2692;
      _2694 = (_2688 * _2681) + _2692;
      _2695 = (_2688 * _2682) + _2692;
      _2697 = _colorGradingParams.w;
      if (_2697 > 0.0f) {
        _2700 = saturate(_2697);  // [sem: _2697_sat]
        _2717 = (((max(0.0f, (1.0f - _2693)) - _2693) * _2700) + _2693);
        _2718 = (((max(0.0f, (1.0f - _2694)) - _2694) * _2700) + _2694);
        _2719 = (((max(0.0f, (1.0f - _2695)) - _2695) * _2700) + _2695);
      } else {
        _2717 = _2693;
        _2718 = _2694;
        _2719 = _2695;
      }
      _2720 = _userImageAdjust.x;
      _2721 = _userImageAdjust.y;
      _2725 = _2721 + 1.0f;
      _2729 = _2720 + 0.5f;
      _2730 = ((_2717 + -0.5f) * _2725) + _2729;
      _2731 = ((_2718 + -0.5f) * _2725) + _2729;
      _2732 = ((_2719 + -0.5f) * _2725) + _2729;
      _2734 = _colorBlind0.x;
      _2735 = _colorBlind0.y;
      _2736 = _colorBlind0.z;
      _2738 = _colorBlind1.x;
      _2739 = _colorBlind1.y;
      _2740 = _colorBlind1.z;
      _2742 = _colorBlind2.x;
      _2743 = _colorBlind2.y;
      _2744 = _colorBlind2.z;
      _2757 = _userImageAdjust.w;
      _2762 = 2.2f / ((min(max(_2757, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _2773 = exp2(log2(saturate(mad(_2736, _2732, mad(_2735, _2731, (_2734 * _2730))))) * _2762);
      _2774 = exp2(log2(saturate(mad(_2740, _2732, mad(_2739, _2731, (_2738 * _2730))))) * _2762);
      _2775 = exp2(log2(saturate(mad(_2744, _2732, mad(_2743, _2731, (_2742 * _2730))))) * _2762);
    } else {
      _2773 = _2680;
      _2774 = _2681;
      _2775 = _2682;
    }
  } else {
    _2773 = _2401;
    _2774 = _2402;
    _2775 = _2403;
  }
  if (_2406 > 1.0f) {
    _2781 = abs(_119);
    _2782 = abs(_120 + -1.0f);
    _2786 = saturate(1.0f - (dot(float2(_2781, _2782), float2(_2781, _2782)) * saturate(_2406 + -1.0f)));  // [sem: expr_sat]
    _2791 = (_2786 * _2773);
    _2792 = (_2786 * _2774);
    _2793 = (_2786 * _2775);
  } else {
    _2791 = _2773;
    _2792 = _2774;
    _2793 = _2775;
  }
  _2794 = _etcParams.z;
  if (and(_2420, (_2794 > 0.0f))) {
    _2823 = select((_2791 <= 0.0031308f), (_2791 * 12.92f), (((pow(_2791, 0.41666666f)) * 1.055f) + -0.055f));
    _2824 = select((_2792 <= 0.0031308f), (_2792 * 12.92f), (((pow(_2792, 0.41666666f)) * 1.055f) + -0.055f));
    _2825 = select((_2793 <= 0.0031308f), (_2793 * 12.92f), (((pow(_2793, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _2823 = _2791;
    _2824 = _2792;
    _2825 = _2793;
  }
  if (!(!(_2406 >= 1.0f))) {
    _2829 = _viewDir.w;
    _2830 = (float)((uint)((uint)(_2404)));
    if (!(_2830 < _2829)) {
      _2834 = _screenSizeAndInvSize.y;
      if (!(_2830 >= (_2834 - _2829))) {
        _2839 = _2823;
        _2840 = _2824;
        _2841 = _2825;
      } else {
        _2839 = 0.0f;
        _2840 = 0.0f;
        _2841 = 0.0f;
      }
    } else {
      _2839 = 0.0f;
      _2840 = 0.0f;
      _2841 = 0.0f;
    }
  } else {
    _2839 = _2823;
    _2840 = _2824;
    _2841 = _2825;
  }
  _2851 = exp2(log2(_2839 * 0.0001f) * 0.15930176f);
  _2852 = exp2(log2(_2840 * 0.0001f) * 0.15930176f);
  _2853 = exp2(log2(_2841 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_2851 * 18.6875f) + 1.0f)) * ((_2851 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_2852 * 18.6875f) + 1.0f)) * ((_2852 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_2853 * 18.6875f) + 1.0f)) * ((_2853 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _2417;
  return SV_Target;
}
