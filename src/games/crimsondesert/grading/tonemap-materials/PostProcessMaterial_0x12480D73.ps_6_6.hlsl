struct PostProcessHousing_CDStruct {
  float _housingPreviewRatio;
  uint _housingValidColor;
  uint _housingInvalidColor;
  uint _housingEditedColor;
  float3 _housingCollisionBBoxMin;
  float3 _housingCollisionBBoxMax;
  float3 _housingCollisionPivot;
  float _housingCollisionYaw;
};


Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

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

struct BindlessParameters_PostProcessHousing_CD {
  PostProcessHousing_CDStruct BindlessParameters_PostProcessHousing_CD;
};

typedef BindlessParameters_PostProcessHousing_CD BindlessParameters_PostProcessHousing_CD_t;
ConstantBuffer<BindlessParameters_PostProcessHousing_CD_t> BindlessParameters_PostProcessHousing_CD[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

static const float _global_0[4] = { 1.0f, -1.0f, 1.0f, -1.0f };
static const float _global_1[4] = { -1.0f, 1.0f, 1.0f, -1.0f };
static const float _global_2[4] = { 1.0f, -1.0f, 0.0f, 0.0f };
static const float _global_3[4] = { 0.0f, 0.0f, 1.0f, -1.0f };

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _26;
  float4 _32;
  float _42;
  float _43;
  float _44;
  float _69;
  float _70;
  float _71;
  int _72;
  float _79;
  float _80;
  float _81;
  float _82;
  float _83;
  float _84;
  int _85;
  float _92;
  float _93;
  float _94;
  float _95;
  float _96;
  float _97;
  int _98;
  float _105;
  float _106;
  float _107;
  float _108;
  float _109;
  float _110;
  uint2 _112;
  int _129;
  float _131;
  float _132;
  float4 _140;
  float _153;
  float _154;
  float _155;
  float _157;
  float _158;
  float _159;
  float _160;
  float _162;
  float _163;
  float _164;
  float _170;
  int _171;
  int _178;
  int _179;
  float _182;
  float _185;
  float _187;
  float _212;
  float _213;
  float _214;
  int _215;
  int _222;
  int _223;
  float _226;
  float _229;
  float _231;
  float _260;
  float _271;
  float _272;
  float _273;
  float _274;
  float _275;
  float _277;
  float _281;
  float _283;
  float _284;
  float _285;
  float _286;
  float _288;
  float _289;
  float _290;
  float _291;
  float _293;
  float _294;
  float _295;
  float _296;
  float _298;
  float _299;
  float _300;
  float _301;
  float _303;
  float _304;
  float _305;
  float _306;
  float _312;
  float _320;
  float _322;
  float _324;
  float _327;
  float _328;
  float _336;
  bool _343;
  float _348;
  int _349;
  float _356;
  float _357;
  float _361;
  int _362;
  float _369;
  float _370;
  float _371;
  float _372;
  float _373;
  float _374;
  float _375;
  float _381;
  float _383;
  bool _396;
  float _463;
  float _562;
  float _567;
  float _568;
  int _569;
  float _668;
  float _728;
  float _729;
  int _730;
  float _778;
  float _798;
  float _799;
  float _800;
  float _875;
  float _876;
  float _877;
  float _919;
  float _1124;
  float _1125;
  float _1126;
  float _1219;
  float _1220;
  float _1221;
  float _1275;
  float _1276;
  float _1277;
  float _1293;
  float _1294;
  float _1295;
  float _1325;
  float _1326;
  float _1327;
  float _1341;
  float _1342;
  float _1343;
  float _417;
  float _418;
  float _423;
  float _424;
  float _425;
  float _427;
  float _430;
  float _432;
  float _436;
  float _437;
  float _438;
  float _439;
  int _451;
  float _458;
  float _459;
  float _464;
  float _465;
  float _466;
  float _467;
  float _475;
  float _476;
  uint2 _482;
  int _499;
  int _501;
  int _503;
  int _506;
  int _510;
  float _517;
  float _518;
  float _519;
  float _520;
  float _521;
  float _522;
  float _527;
  float _528;
  float _536;
  float _538;
  float _539;
  float _541;
  float _542;
  float _544;
  float _545;
  float _547;
  float _548;
  float _574;
  float _575;
  uint2 _577;
  int _594;
  int _596;
  int _598;
  int _601;
  int _605;
  float _612;
  float _613;
  float _614;
  float _615;
  float _616;
  float _617;
  float _622;
  float _623;
  float _632;
  float _634;
  float _635;
  float _637;
  float _638;
  float _640;
  float _641;
  float _643;
  float _644;
  float _646;
  float _647;
  int _660;
  float _664;
  float _666;
  int _672;
  int _675;
  int _682;
  int _683;
  float _686;
  float _689;
  float _691;
  float _720;
  float _721;
  float _722;
  float _723;
  float _724;
  uint2 _738;
  int _755;
  int _757;
  int _761;
  int _763;
  int _766;
  int _770;
  float _774;
  float _776;
  float _785;
  float _786;
  float _787;
  int _802;
  float _805;
  float _809;
  float _810;
  float _811;
  float _815;
  int _826;
  float _829;
  float _833;
  float _834;
  float _835;
  float _839;
  int _850;
  float _854;
  float _858;
  float _859;
  float _860;
  float _864;
  int _878;
  float _885;
  float _886;
  int _888;
  float _895;
  float _896;
  float _899;
  float _901;
  float _903;
  float _905;
  uint _906;
  float _908;
  float _921;
  bool _922;
  float _925;
  float _927;
  float _928;
  float _951;
  float _952;
  float _953;
  float _955;
  float _956;
  float _957;
  float _959;
  float _960;
  float _961;
  float _977;
  float _978;
  float _979;
  float _980;
  float _981;
  float _988;
  float _989;
  float _990;
  float _1009;
  float _1010;
  float _1011;
  float _1012;
  float _1013;
  float _1014;
  float _1015;
  float _1016;
  float _1017;
  float _1063;
  float _1064;
  float _1065;
  float _1066;
  float _1067;
  float _1068;
  float _1069;
  float _1071;
  int _1073;
  float _1077;
  float _1086;
  float _1087;
  float _1088;
  float _1089;
  float _1095;
  float _1098;
  float _1105;
  float _1106;
  float _1107;
  float _1136;
  float _1161;
  float _1162;
  float _1163;
  float _1182;
  float _1183;
  float _1184;
  float _1185;
  float _1188;
  float _1190;
  float _1194;
  float _1195;
  float _1196;
  float _1197;
  float _1199;
  float _1202;
  float _1222;
  float _1223;
  float _1227;
  float _1231;
  float _1232;
  float _1233;
  float _1234;
  float _1236;
  float _1237;
  float _1238;
  float _1240;
  float _1241;
  float _1242;
  float _1244;
  float _1245;
  float _1246;
  float _1259;
  float _1264;
  float _1283;
  float _1284;
  float _1288;
  float _1296;
  float _1331;
  float _1332;
  float _1336;
  float _1353;
  float _1354;
  float _1355;
  int __loop_jump_target = -1;
  _26 = _materialIndex;
  _32 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _42 = (pow(_32.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _43 = (pow(_32.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _44 = (pow(_32.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _69 = exp2(log2(max(0.0f, (_42 + -0.8359375f)) / (18.851562f - (_42 * 18.6875f))) * 6.277395f) * 10000.0f;
  _70 = exp2(log2(max(0.0f, (_43 + -0.8359375f)) / (18.851562f - (_43 * 18.6875f))) * 6.277395f) * 10000.0f;
  _71 = exp2(log2(max(0.0f, (_44 + -0.8359375f)) / (18.851562f - (_44 * 18.6875f))) * 6.277395f) * 10000.0f;
  _72 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _79 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_72 < (uint)170000), _72, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMin.x;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _80 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_72 < (uint)170000), _72, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMin.y;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _81 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_72 < (uint)170000), _72, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMin.z;
  _82 = WaveReadLaneFirst(_79);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _83 = WaveReadLaneFirst(_80);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _84 = WaveReadLaneFirst(_81);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _85 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _92 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_85 < (uint)170000), _85, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMax.x;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _93 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_85 < (uint)170000), _85, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMax.y;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _94 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_85 < (uint)170000), _85, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMax.z;
  _95 = WaveReadLaneFirst(_92);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _96 = WaveReadLaneFirst(_93);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _97 = WaveReadLaneFirst(_94);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _98 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _105 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_98 < (uint)170000), _98, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _106 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_98 < (uint)170000), _98, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _107 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_98 < (uint)170000), _98, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z;
  _108 = WaveReadLaneFirst(_105);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _109 = WaveReadLaneFirst(_106);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _110 = WaveReadLaneFirst(_107);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_112.x, _112.y);
  _129 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_112.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_112.y))))))) + 0.5f) * TEXCOORD.y)), 0)))).x) & 255;
  _131 = _bufferSizeAndInvSize.x;
  _132 = _bufferSizeAndInvSize.y;
  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _140 = __3__36__0__0__g_gbufferNormal.Load(int3(((int)((uint)((_131 * TEXCOORD.x) + -0.5f))), ((int)((uint)((_132 * TEXCOORD.y) + -0.5f))), 0));
  _153 = (saturate(_140.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _154 = (saturate(_140.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _155 = (saturate(_140.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _157 = rsqrt(dot(float3(_153, _154, _155), float3(_153, _154, _155)));  // [sem: invLength]
  _158 = _157 * _153;
  _159 = _157 * _154;
  _160 = _155 * _157;
  _162 = _viewDir.x;
  _163 = _viewDir.y;
  _164 = _viewDir.z;
  _170 = 1.0f - abs(dot(float3(_158, _159, _160), float3((-0.0f - _162), (-0.0f - _163), (-0.0f - _164))));
  _171 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _178 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_171 < (uint)170000), _171, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingValidColor;
  _179 = WaveReadLaneFirst(_178);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _182 = (float)((uint)((uint)(((uint)((uint)(_179)) >> 16) & 255)));
  _185 = (float)((uint)((uint)(((uint)((uint)(_179)) >> 8) & 255)));
  _187 = (float)((uint)((uint)(_179 & 255)));
  _212 = select(((_182 * 0.003921569f) < 0.04045f), (_182 * 0.000303527f), exp2(log2((_182 * 0.003717127f) + 0.052132703f) * 2.4f));
  _213 = select(((_185 * 0.003921569f) < 0.04045f), (_185 * 0.000303527f), exp2(log2((_185 * 0.003717127f) + 0.052132703f) * 2.4f));
  _214 = select(((_187 * 0.003921569f) < 0.04045f), (_187 * 0.000303527f), exp2(log2((_187 * 0.003717127f) + 0.052132703f) * 2.4f));
  _215 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _222 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_215 < (uint)170000), _215, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingInvalidColor;
  _223 = WaveReadLaneFirst(_222);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _226 = (float)((uint)((uint)(((uint)((uint)(_223)) >> 16) & 255)));
  _229 = (float)((uint)((uint)(((uint)((uint)(_223)) >> 8) & 255)));
  _231 = (float)((uint)((uint)(_223 & 255)));
  _260 = _housingPreviewState;
  _271 = _exposure0.x;
  _272 = max(0.001f, _271);
  _273 = ((_260 * (select(((_226 * 0.003921569f) < 0.04045f), (_226 * 0.000303527f), exp2(log2((_226 * 0.003717127f) + 0.052132703f) * 2.4f)) - _212)) + _212) / _272;
  _274 = ((_260 * (select(((_229 * 0.003921569f) < 0.04045f), (_229 * 0.000303527f), exp2(log2((_229 * 0.003717127f) + 0.052132703f) * 2.4f)) - _213)) + _213) / _272;
  _275 = ((_260 * (select(((_231 * 0.003921569f) < 0.04045f), (_231 * 0.000303527f), exp2(log2((_231 * 0.003717127f) + 0.052132703f) * 2.4f)) - _214)) + _214) / _272;
  _277 = _time.x;
  _281 = (sin(_277 * 3.1415927f) * 0.3f) + 0.70000005f;
  _283 = (TEXCOORD.x * 2.0f) + -1.0f;
  _284 = TEXCOORD.y * 2.0f;
  _285 = 1.0f - _284;
  _286 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
  _288 = _invViewProj[0].x;
  _289 = _invViewProj[1].x;
  _290 = _invViewProj[2].x;
  _291 = _invViewProj[3].x;
  _293 = _invViewProj[0].y;
  _294 = _invViewProj[1].y;
  _295 = _invViewProj[2].y;
  _296 = _invViewProj[3].y;
  _298 = _invViewProj[0].z;
  _299 = _invViewProj[1].z;
  _300 = _invViewProj[2].z;
  _301 = _invViewProj[3].z;
  _303 = _invViewProj[0].w;
  _304 = _invViewProj[1].w;
  _305 = _invViewProj[2].w;
  _306 = _invViewProj[3].w;
  _312 = mad(_294, _285, (_289 * _283));
  _320 = mad(_296, _285, (_291 * _283));
  _322 = mad(_301, _286, _320) + _306;
  _324 = (mad(_299, _286, _312) + _304) / _322;
  _327 = _customRenderPassSizeInvSize.x;
  _328 = _customRenderPassSizeInvSize.y;
  _336 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_327 * TEXCOORD.x)), ((int)(_328 * TEXCOORD.y)), 0)))).x));
  _343 = (dot(float3(_108, _109, _110), float3(_108, _109, _110)) >= 1e-06f);
  // [sem: expr_sat]
  _348 = saturate(select(_343, (((0.05f - _109) + ((mad(_299, _336, _312) + _304) / (mad(_301, _336, _320) + _306))) * 10.0f), 999990.44f));
  _349 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _356 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_349 < (uint)170000), _349, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio;
  _357 = WaveReadLaneFirst(_356);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _361 = _357 * (((_170 * 0.02f) * _281) + 0.025f);
  _362 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _369 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_362 < (uint)170000), _362, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionYaw;
  _370 = WaveReadLaneFirst(_369);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _371 = _370 * 0.017453292f;
  _372 = sin(_371);
  _373 = cos(_371);
  _374 = ((mad(_298, _286, mad(_293, _285, (_288 * _283))) + _303) / _322) - _108;
  _375 = ((mad(_300, _286, mad(_295, _285, (_290 * _283))) + _305) / _322) - _110;
  _381 = ((_373 * _374) - (_372 * _375)) + _108;
  _383 = ((_372 * _374) + _110) + (_373 * _375);
  if (and((_324 < _96), and((_381 < _95), (_381 > _82)))) {
    _396 = and((_383 > _84), and((_324 > _83), (_383 < _97)));
  } else {
    _396 = false;
  }
  if (and(_343, _396)) {
    _417 = saturate((1.0f - abs(_95 - _82)) + (abs(_381 - ((_95 + _82) * 0.5f)) * 2.0f));  // [sem: expr_sat]
    _418 = saturate((1.0f - abs(_97 - _84)) + (abs(_383 - ((_97 + _84) * 0.5f)) * 2.0f));  // [sem: expr_sat]
    _423 = -0.0f - _371;
    _424 = sin(_423);
    _425 = cos(_423);
    _427 = rsqrt(dot(float3(_425, 0.0f, _424), float3(_425, 0.0f, _424)));  // [sem: invLength]
    _430 = -0.0f - _424;
    _432 = rsqrt(dot(float3(_430, 0.0f, _425), float3(_430, 0.0f, _425)));  // [sem: invLength]
    _436 = rsqrt(dot(float3(_158, _159, _160), float3(_158, _159, _160)));  // [sem: invLength]
    _437 = _436 * _158;
    _438 = _436 * _159;
    _439 = _436 * _160;
    _451 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessHousing_CD_load]
    _458 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_451 < (uint)170000), _451, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio;
    _459 = WaveReadLaneFirst(_458);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
    _463 = ((max((((_417 * _417) * _417) * select((abs(dot(float3(_437, _438, _439), float3((_427 * _425), 0.0f, (_427 * _424)))) < 0.97f), 1.0f, 0.0f)), (((_418 * _418) * _418) * select((abs(dot(float3(_437, _438, _439), float3((_432 * _430), 0.0f, (_432 * _425)))) < 0.97f), 1.0f, 0.0f))) * _170) * _459);
  } else {
    _463 = 0.0f;
  }
  _464 = saturate(_463);  // [sem: _463_sat]
  _465 = _273 - _69;
  _466 = _274 - _70;
  _467 = _275 - _71;
  _475 = _screenSizeAndInvSize.z;
  _476 = _screenSizeAndInvSize.w;
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_482.x, _482.y);
  _499 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_482.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_482.y))))))) + 0.5f) * TEXCOORD.y)), 0)))).x) & 255;
  _501 = _renderPassHousing;
  _503 = _renderPassHousingSelected;
  _506 = _renderPassHousingHover;
  if (or(or((_499 == _501), (_499 == _503)), (_499 == _506))) {
    _510 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessHousing_CD_load]
    _517 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_510 < (uint)170000), _510, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x;
    // [sem: bindlessParameters_PostProcessHousing_CD_load]
    _518 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_510 < (uint)170000), _510, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y;
    // [sem: bindlessParameters_PostProcessHousing_CD_load]
    _519 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_510 < (uint)170000), _510, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z;
    _520 = WaveReadLaneFirst(_517);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
    _521 = WaveReadLaneFirst(_518);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
    _522 = WaveReadLaneFirst(_519);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
    if (dot(float3(_520, _521, _522), float3(_520, _521, _522)) < 1e-06f) {
      _562 = 1.0f;
    } else {
      _527 = _customRenderPassSizeInvSize.x;
      _528 = _customRenderPassSizeInvSize.y;
      _536 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_527 * TEXCOORD.x)), ((int)(_528 * TEXCOORD.y)), 0)))).x));
      _538 = _invViewProj[1].x;
      _539 = _invViewProj[3].x;
      _541 = _invViewProj[1].y;
      _542 = _invViewProj[3].y;
      _544 = _invViewProj[1].z;
      _545 = _invViewProj[3].z;
      _547 = _invViewProj[1].w;
      _548 = _invViewProj[3].w;
      if (!(!((((mad(_544, _536, mad(_541, _285, (_538 * _283))) + _547) / (mad(_545, _536, mad(_542, _285, (_539 * _283))) + _548)) - _521) >= -0.05f))) {
        _562 = 1.0f;
      } else {
        _562 = 0.0f;
      }
    }
  } else {
    _562 = 0.0f;
  }
  _567 = -1.0f;
  _568 = 1.0f;
  _569 = 0;
  while(true) {
    _574 = saturate((_568 * _475) + TEXCOORD.x);  // [sem: expr_sat]
    _575 = saturate((_567 * _476) + TEXCOORD.y);  // [sem: expr_sat]
    __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_577.x, _577.y);
    _594 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_577.x))))))) + 0.5f) * _574)), ((int)((((float)((int)((int)((float)((int)((int)(_577.y))))))) + 0.5f) * _575)), 0)))).x) & 255;
    _596 = _renderPassHousing;
    _598 = _renderPassHousingSelected;
    _601 = _renderPassHousingHover;
    bool __defer_566_659 = false;
    if (or(or((_594 == _596), (_594 == _598)), (_594 == _601))) {
      _605 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessHousing_CD_load]
      _612 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_605 < (uint)170000), _605, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x;
      // [sem: bindlessParameters_PostProcessHousing_CD_load]
      _613 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_605 < (uint)170000), _605, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y;
      // [sem: bindlessParameters_PostProcessHousing_CD_load]
      _614 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_605 < (uint)170000), _605, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z;
      _615 = WaveReadLaneFirst(_612);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
      _616 = WaveReadLaneFirst(_613);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
      _617 = WaveReadLaneFirst(_614);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
      if (!(dot(float3(_615, _616, _617), float3(_615, _616, _617)) < 1e-06f)) {
        _622 = _customRenderPassSizeInvSize.x;
        _623 = _customRenderPassSizeInvSize.y;
        _632 = (_574 * 2.0f) + -1.0f;
        _634 = 1.0f - (_575 * 2.0f);
        _635 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_622 * _574)), ((int)(_623 * _575)), 0)))).x));
        _637 = _invViewProj[1].x;
        _638 = _invViewProj[3].x;
        _640 = _invViewProj[1].y;
        _641 = _invViewProj[3].y;
        _643 = _invViewProj[1].z;
        _644 = _invViewProj[3].z;
        _646 = _invViewProj[1].w;
        _647 = _invViewProj[3].w;
        if (!((((mad(_643, _635, mad(_640, _634, (_637 * _632))) + _646) / (mad(_644, _635, mad(_641, _634, (_638 * _632))) + _647)) - _616) >= -0.05f)) {
          __defer_566_659 = true;
        } else {
          _668 = 1.0f;
        }
      } else {
        _668 = 1.0f;
      }
    } else {
      __defer_566_659 = true;
    }
    if (__defer_566_659) {
      _660 = (int)(_569) + (int)(1);
      if ((int)_660 < (int)4) {
        _664 = _global_0[min((uint)(_660), 3u)];
        _666 = _global_1[min((uint)(_660), 3u)];
        _567 = _666;
        _568 = _664;
        _569 = _660;
        continue;
      } else {
        _668 = 0.0f;
      }
    }
    break;
    break;
  }
  _672 = _renderPassHousingEdited;
  if (_129 == _672) {
    _675 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessHousing_CD_load]
    _682 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_675 < (uint)170000), _675, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingEditedColor;
    _683 = WaveReadLaneFirst(_682);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
    _686 = (float)((uint)((uint)(((uint)((uint)(_683)) >> 16) & 255)));
    _689 = (float)((uint)((uint)(((uint)((uint)(_683)) >> 8) & 255)));
    _691 = (float)((uint)((uint)(_683 & 255)));
    _720 = _exposure0.x;
    _721 = max(0.001f, _720);
    _722 = select(((_686 * 0.003921569f) < 0.04045f), (_686 * 0.000303527f), exp2(log2((_686 * 0.003717127f) + 0.052132703f) * 2.4f)) / _721;
    _723 = select(((_689 * 0.003921569f) < 0.04045f), (_689 * 0.000303527f), exp2(log2((_689 * 0.003717127f) + 0.052132703f) * 2.4f)) / _721;
    _724 = select(((_691 * 0.003921569f) < 0.04045f), (_691 * 0.000303527f), exp2(log2((_691 * 0.003717127f) + 0.052132703f) * 2.4f)) / _721;
    _728 = 0.0f;
    _729 = 1.0f;
    _730 = 0;
    while(true) {
      __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_738.x, _738.y);
      _755 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_738.x))))))) + 0.5f) * saturate(((_475 * 2.0f) * _729) + TEXCOORD.x))), ((int)((((float)((int)((int)((float)((int)((int)(_738.y))))))) + 0.5f) * saturate(((_476 * 2.0f) * _728) + TEXCOORD.y))), 0)))).x) & 255;
      _757 = _renderPassHousingEdited;
      bool __defer_727_769 = false;
      if ((_755 == _757) || (or(or((_755 == (_renderPassHousing)), (_755 == (_renderPassHousingSelected))), (_755 == (_renderPassHousingHover))))) {
        __defer_727_769 = true;
      } else {
        _778 = 1.0f;
      }
      if (__defer_727_769) {
        _770 = (int)(_730) + (int)(1);
        if ((int)_770 < (int)4) {
          _774 = _global_2[min((uint)(_770), 3u)];
          _776 = _global_3[min((uint)(_770), 3u)];
          _728 = _776;
          _729 = _774;
          _730 = _770;
          continue;
        } else {
          _778 = 0.0f;
        }
      }
      break;
      break;
    }
    _785 = ((_722 - _69) * _361) + _69;
    _786 = ((_723 - _70) * _361) + _70;
    _787 = ((_724 - _71) * _361) + _71;
    _798 = ((_778 * (_722 - _785)) + _785);
    _799 = ((_778 * (_723 - _786)) + _786);
    _800 = ((_778 * (_724 - _787)) + _787);
  } else {
    _798 = ((_464 * _465) + _69);
    _799 = ((_464 * _466) + _70);
    _800 = ((_464 * _467) + _71);
  }
  _802 = _renderPassHousing;
  if (_129 == _802) {
    _805 = _361 * _348;
    _809 = (_805 * _465) + _69;
    _810 = (_805 * _466) + _70;
    _811 = (_805 * _467) + _71;
    _815 = _463 * select(((1.0f - _348) < 0.001f), 0.0f, 1.0f);
    _875 = ((_815 * (_273 - _809)) + _809);
    _876 = ((_815 * (_274 - _810)) + _810);
    _877 = ((_815 * (_275 - _811)) + _811);
  } else {
    _826 = _renderPassHousingSelected;
    if (_129 == _826) {
      _829 = _361 * _348;
      _833 = (_829 * _465) + _69;
      _834 = (_829 * _466) + _70;
      _835 = (_829 * _467) + _71;
      _839 = _463 * select(((1.0f - _348) < 0.001f), 0.0f, 1.0f);
      _875 = ((_839 * (_273 - _833)) + _833);
      _876 = ((_839 * (_274 - _834)) + _834);
      _877 = ((_839 * (_275 - _835)) + _835);
    } else {
      _850 = _renderPassHousingHover;
      if (_129 == _850) {
        _854 = (_361 * _348) * 0.35f;
        _858 = (_854 * _465) + _69;
        _859 = (_854 * _466) + _70;
        _860 = (_854 * _467) + _71;
        _864 = _463 * select(((1.0f - _348) < 0.001f), 0.0f, 1.0f);
        _875 = ((_864 * (_273 - _858)) + _858);
        _876 = ((_864 * (_274 - _859)) + _859);
        _877 = ((_864 * (_275 - _860)) + _860);
      } else {
        _875 = _798;
        _876 = _799;
        _877 = _800;
      }
    }
  }
  _878 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _885 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_878 < (uint)170000), _878, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio;
  _886 = WaveReadLaneFirst(_885);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _888 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _895 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_888 < (uint)170000), _888, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio;
  _896 = WaveReadLaneFirst(_895);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _899 = ((_896 * saturate(((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y)))).w) * 0.4f) - _562)) + (_886 * saturate(_668 - _562))) * _281;
  _901 = (_899 * _273) + _875;
  _903 = (_899 * _274) + _876;
  _905 = (_899 * _275) + _877;
  _906 = (uint)(SV_Position.y);
  _908 = _etcParams.y;
  if (_908 == 1.0f) {
    _919 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _906, 0)))).x) & 127)))) + 0.5f);
  } else {
    _919 = 1.0f;
  }
  _921 = _localToneMappingParams.w;
  _922 = (_921 > 0.0f);
  if (_922) {
    _925 = _exposure0.x;
    _927 = _userImageAdjust.z;
    _928 = _927 * _925;
    _951 = _slopeParams.x;
    _952 = _slopeParams.y;
    _953 = _slopeParams.z;
    _955 = _offsetParams.x;
    _956 = _offsetParams.y;
    _957 = _offsetParams.z;
    _959 = _powerParams.x;
    _960 = _powerParams.y;
    _961 = _powerParams.z;
    _977 = exp2(log2(max(0.0f, (((_928 * max(0.0f, (((_901 * 1.70505f) - (_903 * 0.62179f)) - (_905 * 0.08326f)))) * _951) + _955))) * _959);
    _978 = exp2(log2(max(0.0f, (((max(0.0f, (((_903 * 1.1408f) - (_901 * 0.13026f)) - (_905 * 0.01055f))) * _928) * _952) + _956))) * _960);
    _979 = exp2(log2(max(0.0f, (((max(0.0f, (((_901 * -0.024f) - (_903 * 0.12897f)) + (_905 * 1.15297f))) * _928) * _953) + _957))) * _961);
    _980 = _powerParams.w;
    _981 = dot(float3(_977, _978, _979), float3(0.212671f, 0.71516f, 0.072169f));
    _988 = ((_977 - _981) * _980) + _981;
    _989 = ((_978 - _981) * _980) + _981;
    _990 = ((_979 - _981) * _980) + _981;
    _1009 = min(max(log2(mad(_990, 0.079223745f, mad(_989, 0.0784336f, (_988 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1010 = min(max(log2(mad(_990, 0.07916613f, mad(_989, 0.87846863f, (_988 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1011 = min(max(log2(mad(_990, 0.879143f, mad(_989, 0.0784336f, (_988 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _1012 = _1009 * 0.060606062f;
    _1013 = _1010 * 0.060606062f;
    _1014 = _1011 * 0.060606062f;
    _1015 = _1012 * _1012;
    _1016 = _1013 * _1013;
    _1017 = _1014 * _1014;
    _1063 = min(0.0f, (-0.0f - (((_1009 * 0.0072181816f) + ((_1015 * 0.4298f) + (((_1015 * _1015) * ((31.96f - (_1009 * 2.4327273f)) + (_1015 * 15.5f))) - ((_1009 * 0.41624245f) * _1015)))) + -0.00232f)));
    _1064 = min(0.0f, (-0.0f - (((_1010 * 0.0072181816f) + ((_1016 * 0.4298f) + (((_1016 * _1016) * ((31.96f - (_1010 * 2.4327273f)) + (_1016 * 15.5f))) - ((_1010 * 0.41624245f) * _1016)))) + -0.00232f)));
    _1065 = min(0.0f, (-0.0f - (((_1011 * 0.0072181816f) + ((_1017 * 0.4298f) + (((_1017 * _1017) * ((31.96f - (_1011 * 2.4327273f)) + (_1017 * 15.5f))) - ((_1011 * 0.41624245f) * _1017)))) + -0.00232f)));
    _1066 = -0.0f - _1063;
    _1067 = -0.0f - _1064;
    _1068 = -0.0f - _1065;
    _1069 = dot(float3(_1066, _1067, _1068), float3(0.2126f, 0.7152f, 0.0722f));
    _1071 = _exposure2.x;
    _1073 = _nightToneParm;
    if (_1073 == 1) {
      _1077 = _time.w;
      _1086 = exp2(exp2(log2(abs((_1077 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _1087 = -0.79999995f / _1086;
      _1088 = -1.2f / _1086;
      _1089 = 0.20000005f / _1086;
      _1095 = saturate((_1071 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _1098 = saturate((_1071 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _1105 = (_1087 + 1.4f) + (_1098 * (-0.39999998f - _1087));
      _1106 = (_1088 + 1.6f) + (_1098 * (-0.6f - _1088));
      _1107 = (_1089 + 0.9f) + (_1098 * (0.5f - _1089));
      _1124 = (lerp(_1106, 1.2f, _1095));  // [sem: blended]
      _1125 = (lerp(_1105, 1.0f, _1095));  // [sem: blended]
      _1126 = (lerp(_1107, 1.4f, _1095));  // [sem: blended]
    } else {
      _1124 = ((saturate((_1071 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _1125 = 1.0f;  // [sem: blended]
      _1126 = 1.4f;  // [sem: blended]
    }
    _1136 = 1.0f - _1124;
    _1161 = ((exp2(log2(((saturate((_1063 * _1063) * _1066) * _1136) + _1124) * _1066) * _1125) - _1069) * _1126) + _1069;
    _1162 = ((exp2(log2(((saturate((_1064 * _1064) * _1067) * _1136) + _1124) * _1067) * _1125) - _1069) * _1126) + _1069;
    _1163 = ((exp2(log2(((saturate((_1065 * _1065) * _1068) * _1136) + _1124) * _1068) * _1125) - _1069) * _1126) + _1069;
    _1182 = saturate(exp2(log2(mad(_1163, -0.09902974f, mad(_1162, -0.09802088f, (_1161 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _1183 = saturate(exp2(log2(mad(_1163, -0.098961174f, mad(_1162, 1.1519032f, (_1161 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _1184 = saturate(exp2(log2(mad(_1163, 1.1510737f, mad(_1162, -0.09804345f, (_1161 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _1185 = _etcParams.z;
    if (_1185 == 0.0f) {
      _1188 = _etcParams.w;
      _1190 = 1.0f - abs(_1188);
      _1194 = saturate(_1188);  // [sem: _1188_sat]
      _1195 = (_1190 * _1182) + _1194;
      _1196 = (_1190 * _1183) + _1194;
      _1197 = (_1190 * _1184) + _1194;
      _1199 = _colorGradingParams.w;
      if (_1199 > 0.0f) {
        _1202 = saturate(_1199);  // [sem: _1199_sat]
        _1219 = (((max(0.0f, (1.0f - _1195)) - _1195) * _1202) + _1195);
        _1220 = (((max(0.0f, (1.0f - _1196)) - _1196) * _1202) + _1196);
        _1221 = (((max(0.0f, (1.0f - _1197)) - _1197) * _1202) + _1197);
      } else {
        _1219 = _1195;
        _1220 = _1196;
        _1221 = _1197;
      }
      _1222 = _userImageAdjust.x;
      _1223 = _userImageAdjust.y;
      _1227 = _1223 + 1.0f;
      _1231 = _1222 + 0.5f;
      _1232 = ((_1219 + -0.5f) * _1227) + _1231;
      _1233 = ((_1220 + -0.5f) * _1227) + _1231;
      _1234 = ((_1221 + -0.5f) * _1227) + _1231;
      _1236 = _colorBlind0.x;
      _1237 = _colorBlind0.y;
      _1238 = _colorBlind0.z;
      _1240 = _colorBlind1.x;
      _1241 = _colorBlind1.y;
      _1242 = _colorBlind1.z;
      _1244 = _colorBlind2.x;
      _1245 = _colorBlind2.y;
      _1246 = _colorBlind2.z;
      _1259 = _userImageAdjust.w;
      _1264 = 2.2f / ((min(max(_1259, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1275 = exp2(log2(saturate(mad(_1238, _1234, mad(_1237, _1233, (_1236 * _1232))))) * _1264);
      _1276 = exp2(log2(saturate(mad(_1242, _1234, mad(_1241, _1233, (_1240 * _1232))))) * _1264);
      _1277 = exp2(log2(saturate(mad(_1246, _1234, mad(_1245, _1233, (_1244 * _1232))))) * _1264);
    } else {
      _1275 = _1182;
      _1276 = _1183;
      _1277 = _1184;
    }
  } else {
    _1275 = _901;
    _1276 = _903;
    _1277 = _905;
  }
  if (_908 > 1.0f) {
    _1283 = abs(_283);
    _1284 = abs(_284 + -1.0f);
    _1288 = saturate(1.0f - (dot(float2(_1283, _1284), float2(_1283, _1284)) * saturate(_908 + -1.0f)));  // [sem: expr_sat]
    _1293 = (_1288 * _1275);
    _1294 = (_1288 * _1276);
    _1295 = (_1288 * _1277);
  } else {
    _1293 = _1275;
    _1294 = _1276;
    _1295 = _1277;
  }
  _1296 = _etcParams.z;
  if (and(_922, (_1296 > 0.0f))) {
    _1325 = select((_1293 <= 0.0031308f), (_1293 * 12.92f), (((pow(_1293, 0.41666666f)) * 1.055f) + -0.055f));
    _1326 = select((_1294 <= 0.0031308f), (_1294 * 12.92f), (((pow(_1294, 0.41666666f)) * 1.055f) + -0.055f));
    _1327 = select((_1295 <= 0.0031308f), (_1295 * 12.92f), (((pow(_1295, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1325 = _1293;
    _1326 = _1294;
    _1327 = _1295;
  }
  if (!(!(_908 >= 1.0f))) {
    _1331 = _viewDir.w;
    _1332 = (float)((uint)((uint)(_906)));
    if (!(_1332 < _1331)) {
      _1336 = _screenSizeAndInvSize.y;
      if (!(_1332 >= (_1336 - _1331))) {
        _1341 = _1325;
        _1342 = _1326;
        _1343 = _1327;
      } else {
        _1341 = 0.0f;
        _1342 = 0.0f;
        _1343 = 0.0f;
      }
    } else {
      _1341 = 0.0f;
      _1342 = 0.0f;
      _1343 = 0.0f;
    }
  } else {
    _1341 = _1325;
    _1342 = _1326;
    _1343 = _1327;
  }
  _1353 = exp2(log2(_1341 * 0.0001f) * 0.15930176f);
  _1354 = exp2(log2(_1342 * 0.0001f) * 0.15930176f);
  _1355 = exp2(log2(_1343 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_1353 * 18.6875f) + 1.0f)) * ((_1353 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_1354 * 18.6875f) + 1.0f)) * ((_1354 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_1355 * 18.6875f) + 1.0f)) * ((_1355 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _919;
  return SV_Target;
}
