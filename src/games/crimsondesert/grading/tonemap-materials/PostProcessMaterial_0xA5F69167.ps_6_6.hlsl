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

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Reuses this shader's native SceneConstantBuffer time field, imports the shared tonemap declarations consumed by the material grading path, and begins suppressing the duplicate native exposure declaration.
#define RENODX_TONEMAP_EXTERNAL_SCENE_CONSTANT_BUFFER 1
#define RENODX_TONEMAP_SCENE_TIME_W _time.w
#include "../tonemap.hlsli"
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b30, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of the native ExposureConstantBuffer so any intervening unrelated native declarations remain live.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Begins suppressing native GlobalPushConstants because tonemap.hlsli provides the ABI-compatible live declaration consumed by the material grading path.
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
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
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of native GlobalPushConstants so the following unrelated native declarations remain live.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

cbuffer __3__1__0__0__PostProcessSizeConstant : register(b1, space1) {
  float4 _srcTargetSizeAndInv : packoffset(c000.x);
  float4 _destTargetSizAndInv : packoffset(c001.x);
};

cbuffer __3__1__0__0__PostProcessMaterialIndex : register(b2, space1) {
  int _materialIndex : packoffset(c000.x);
  int _passIndex : packoffset(c000.y);
};

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Begins suppressing the native ColorBlindConstantBuffer because tonemap.hlsli provides the ABI-compatible live declaration used by the material grading path.
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b45, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of the native ColorBlindConstantBuffer so all following native declarations compile normally.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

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
  float _367;
  float _368;
  float _369;
  float _414;
  float _522;
  float _523;
  float _524;
  float _545;
  float _546;
  float _547;
  float _1054;
  float _1055;
  float _1056;
  float _1057;
  float _1058;
  float _1076;
  float _1077;
  float _1078;
  float _1079;
  float _1080;
  float _1081;
  float _1082;
  float _1083;
  float _1084;
  float _1149;
  float _1354;
  float _1355;
  float _1356;
  float _1449;
  float _1450;
  float _1451;
  float _1505;
  float _1506;
  float _1507;
  float _1526;
  float _1527;
  float _1528;
  float _1558;
  float _1559;
  float _1560;
  float _1574;
  float _1575;
  float _1576;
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
  int _230;
  float _237;
  float _238;
  float _239;
  float _250;
  float _253;
  float _254;
  float _255;
  float _256;
  float _260;
  float _261;
  float _268;
  float _271;
  float _274;
  float _281;
  float _282;
  int _285;
  int _292;
  int _293;
  float4 _300;
  int _305;
  int _312;
  int _313;
  float4 _320;
  float _323;
  float _324;
  float _326;
  float _328;
  float _329;
  float _330;
  float _335;
  int _341;
  float _348;
  float _349;
  float4 _352;
  float4 _362;
  float _373;
  float _374;
  float _386;
  int _392;
  float _399;
  float _400;
  float _404;
  float _420;
  float _431;
  int _433;
  int _440;
  int _441;
  float4 _448;
  float _451;
  float _452;
  int _456;
  int _463;
  int _464;
  int _476;
  int _483;
  int _484;
  int _496;
  float _503;
  float _504;
  float _507;
  float _513;
  float _517;
  int _525;
  float _532;
  float _533;
  float _537;
  float _541;
  float _549;
  float _550;
  uint _555;
  uint _556;
  uint4 _558;
  float4 _561;
  float _579;
  float _580;
  float _581;
  float _583;
  float _584;
  float _585;
  float _586;
  float _589;
  float _590;
  float _593;
  float _594;
  float _598;
  float _600;
  float _601;
  float _602;
  float _603;
  float _605;
  float _608;
  float _609;
  float _610;
  float _611;
  float _620;
  float _624;
  float _628;
  float _630;
  int _633;
  int _640;
  int _641;
  float _647;
  float _648;
  float _649;
  float _656;
  float4 _659;
  float _665;
  float _666;
  float _669;
  int _674;
  int _681;
  int _682;
  float _690;
  float _691;
  float _692;
  float _699;
  float4 _702;
  float _710;
  float _714;
  float _715;
  float _721;
  float _722;
  float _723;
  float _724;
  float _725;
  float _726;
  float _735;
  float _738;
  int _741;
  float _748;
  float _749;
  float _751;
  float _752;
  float _753;
  float _754;
  float _755;
  float _756;
  int _765;
  float _772;
  float _773;
  int _778;
  float _785;
  float _786;
  float _788;
  float _789;
  float _790;
  float _791;
  float _792;
  float _793;
  int _801;
  float _808;
  float _809;
  int _812;
  float _819;
  float _820;
  float _824;
  float _833;
  int _836;
  int _843;
  int _844;
  float _853;
  uint2 _856;
  int _875;
  float _877;
  float _881;
  float _882;
  uint _887;
  uint _888;
  uint4 _890;
  float4 _893;
  float _911;
  float _912;
  float _913;
  float _915;
  float _916;
  float _917;
  float _918;
  float _921;
  float _922;
  float _925;
  float _926;
  float _930;
  float _932;
  float _933;
  float _934;
  float _935;
  float _937;
  float _940;
  float _941;
  float _942;
  float _943;
  float _952;
  float _956;
  float _960;
  float _962;
  float _963;
  float _964;
  float _965;
  float _967;
  float _968;
  float _969;
  float _970;
  float _971;
  float _972;
  float _977;
  float _980;
  float _981;
  float _982;
  int _988;
  int _995;
  int _996;
  float _999;
  float _1002;
  float _1004;
  float _1051;
  float _1060;
  float _1061;
  float _1062;
  float _1070;
  int _1085;
  float _1092;
  float _1093;
  float _1113;
  float _1133;
  float _1134;
  float _1135;
  uint _1136;
  float _1138;
  float _1151;
  bool _1152;
  float _1155;
  float _1157;
  float _1158;
  float _1181;
  float _1182;
  float _1183;
  float _1185;
  float _1186;
  float _1187;
  float _1189;
  float _1190;
  float _1191;
  float _1207;
  float _1208;
  float _1209;
  float _1210;
  float _1211;
  float _1218;
  float _1219;
  float _1220;
  float _1239;
  float _1240;
  float _1241;
  float _1242;
  float _1243;
  float _1244;
  float _1245;
  float _1246;
  float _1247;
  float _1293;
  float _1294;
  float _1295;
  float _1296;
  float _1297;
  float _1298;
  float _1299;
  float _1301;
  int _1303;
  float _1307;
  float _1316;
  float _1317;
  float _1318;
  float _1319;
  float _1325;
  float _1328;
  float _1335;
  float _1336;
  float _1337;
  float _1366;
  float _1391;
  float _1392;
  float _1393;
  float _1412;
  float _1413;
  float _1414;
  float _1415;
  float _1418;
  float _1420;
  float _1424;
  float _1425;
  float _1426;
  float _1427;
  float _1429;
  float _1432;
  float _1452;
  float _1453;
  float _1457;
  float _1461;
  float _1462;
  float _1463;
  float _1464;
  float _1466;
  float _1467;
  float _1468;
  float _1470;
  float _1471;
  float _1472;
  float _1474;
  float _1475;
  float _1476;
  float _1489;
  float _1494;
  float _1516;
  float _1517;
  float _1521;
  float _1529;
  float _1564;
  float _1565;
  float _1569;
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
  _230 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _237 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_230 < (uint)170000), _230, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._centerMaskWidth;
  _238 = WaveReadLaneFirst(_237);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _239 = ((((1.0f - TEXCOORD.x) * TEXCOORD.x) * TEXCOORD.y) * (1.0f - TEXCOORD.y)) * _238;
  _250 = _239 * 25.0f;
  _253 = TEXCOORD.x + -0.5f;
  _254 = TEXCOORD.y + -0.5f;
  _255 = abs(_253);
  _256 = abs(_254);
  _260 = min(_255, _256) / max(max(_255, _256), 1e-08f);
  _261 = _260 * _260;
  _268 = ((_261 * _260) * (((0.15931422f - (_261 * 0.046496473f)) * _261) + -0.32762277f)) + _260;
  _271 = select((_256 > _255), (1.5707964f - _268), _268);
  _274 = select((_253 < 0.0f), (3.1415927f - _271), _271);
  _281 = sqrt((_254 * _254) + (_253 * _253));
  _282 = select((_254 < 0.0f), (-0.0f - _274), _274) * 0.9549296f;
  _285 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _292 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_285 < (uint)170000), _285, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._noiseTex;
  _293 = WaveReadLaneFirst(_292);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _300 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_293 < (uint)65000), _293, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_219, (_218 + (_31 * 0.05f))));
  _305 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _312 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_305 < (uint)170000), _305, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._noiseTex;
  _313 = WaveReadLaneFirst(_312);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _320 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_313 < (uint)65000), _313, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_218 + (_31 * 0.15f)), _217));
  _323 = _320.x + _300.x;
  _324 = _320.y + _300.y;
  _326 = abs(dot(float3(_217, _218, _219), float3(0.0f, 1.0f, 0.0f)));
  _328 = abs(dot(float3(_217, _218, _219), float3(0.0f, 0.0f, 1.0f)));
  _329 = _323 * _326;
  _330 = _324 * _326;
  _335 = (_329 * _328) + (_323 - _329);
  _341 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _348 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_341 < (uint)170000), _341, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._sceneColorDistortionIntensity;
  _349 = WaveReadLaneFirst(_348);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _352 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_110, _111));  // [sem: _3__36__0__0__g_sceneColor_sample]
  if (_349 > 0.0001f) {
    // [sem: _3__36__0__0__g_sceneColor_sample]
    _362 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(((_349 * ((_335 * 2.0f) + -0.99607843f)) + _110), ((_349 * ((((_330 * _328) + (_324 - _330)) * 2.0f) + -0.99607843f)) + _111)));
    _367 = _362.x;
    _368 = _362.y;
    _369 = _362.z;
  } else {
    _367 = _352.x;
    _368 = _352.y;
    _369 = _352.z;
  }
  _373 = _bufferSizeAndInvSize.x;
  _374 = _bufferSizeAndInvSize.y;
  _386 = frac(frac(dot(float2(((float)((int)((int)((_373 + -1.0f) * saturate(_110))))), ((float)((int)((int)((_374 + -1.0f) * saturate(_111)))))), float2(0.06711056f, 0.00583715f))) * 52.982918f);
  _392 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _399 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_392 < (uint)170000), _392, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._fireIntensity;
  _400 = WaveReadLaneFirst(_399);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  if (_400 > 0.0001f) {
    _404 = _400 * ((((_335 + -0.4f) * 6.666667f) + -1.0f) * 0.2f);
    _414 = (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_404 * (_386 + -0.5f)) + _110), ((_404 * (0.5f - _386)) + _111))))).x);
  } else {
    _414 = _221.x;
  }
  _420 = ((dot(float3(_367, _368, _369), float3(0.2126f, 0.7152f, 0.0722f)) - _221.y) * saturate(_250 * _250)) + _221.y;
  _431 = _31 * 0.125f;
  _433 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _440 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_433 < (uint)170000), _433, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._distortionTex;
  _441 = WaveReadLaneFirst(_440);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _448 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_441 < (uint)65000), _441, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_282, (_281 + _431)));
  _451 = _448.x * 0.2f;
  _452 = _448.y * 0.2f;
  _456 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _463 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_456 < (uint)170000), _456, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._marbleCrackTex;
  _464 = WaveReadLaneFirst(_463);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _476 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _483 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_476 < (uint)170000), _476, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._marbleCrackTex;
  _484 = WaveReadLaneFirst(_483);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _496 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _503 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_496 < (uint)170000), _496, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._auraIntensity;
  _504 = WaveReadLaneFirst(_503);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _507 = saturate((_221.w + -0.1f) * 1.1111112f);  // [sem: expr_sat]
  _513 = ((_507 * _507) * (1.0f - saturate(exp2(log2(_239 * 15.0f) * 0.07f)))) * (3.0f - (_507 * 2.0f));
  if (_504 > 0.0001f) {
    _517 = _513 * (_504 * _38);
    _522 = (_517 * 0.3185468f);
    _523 = (_517 * 0.033104755f);
    _524 = (_517 * 0.0100228265f);
  } else {
    _522 = 0.0f;
    _523 = 0.0f;
    _524 = 0.0f;
  }
  _525 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _532 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_525 < (uint)170000), _525, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._bloodLineIntensity;
  _533 = WaveReadLaneFirst(_532);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _537 = saturate(saturate(((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_484 < (uint)65000), _484, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_452 + _282), ((_281 - _431) + _452))))).y) * 1.2f) + (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_464 < (uint)65000), _464, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_451 + _282), ((_281 - (_31 * 0.25f)) + _451))))).x)) - (_239 * 14.0f)) * _513;
  if (_533 > 0.0001f) {
    _541 = _537 * (_533 * _38);
    _545 = (_541 * 2.5371556f);
    _546 = (_541 * 0.44798842f);
    _547 = 0.0f;
  } else {
    _545 = _537;
    _546 = _537;
    _547 = _537;
  }
  _549 = _bufferSizeAndInvSize.x;
  _550 = _bufferSizeAndInvSize.y;
  _555 = (uint)((_549 * _110) + -0.5f);
  _556 = (uint)((_550 * _111) + -0.5f);
  _558 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_555, _556, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
  _561 = __3__36__0__0__g_gbufferNormal.Load(int3(_555, _556, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _579 = (saturate(_561.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _580 = (saturate(_561.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _581 = (saturate(_561.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _583 = rsqrt(dot(float3(_579, _580, _581), float3(_579, _580, _581)));  // [sem: invLength]
  _584 = _583 * _579;
  _585 = _583 * _580;
  _586 = _581 * _583;
  _589 = (((float)((uint)((uint)(((uint)((uint)(_558.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _590 = (((float)((uint)((uint)(_558.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _593 = (_589 + _590) * 0.5f;
  _594 = (_589 - _590) * 0.5f;
  _598 = (1.0f - abs(_593)) - abs(_594);
  _600 = rsqrt(dot(float3(_593, _594, _598), float3(_593, _594, _598)));  // [sem: invLength]
  _601 = _600 * _593;
  _602 = _600 * _594;
  _603 = _600 * _598;
  _605 = select((_586 >= 0.0f), 1.0f, -1.0f);
  _608 = -0.0f - (1.0f / (_605 + _586));
  _609 = _585 * _608;
  _610 = _609 * _584;
  _611 = _605 * _584;
  _620 = mad(_603, _584, mad(_602, _610, ((((_611 * _584) * _608) + 1.0f) * _601)));
  _624 = mad(_603, _585, mad(_602, (_605 + (_609 * _585)), ((_601 * _605) * _610)));
  _628 = mad(_603, _586, mad(_602, (-0.0f - _585), (-0.0f - (_611 * _601))));
  _630 = rsqrt(dot(float3(_620, _624, _628), float3(_620, _624, _628)));  // [sem: invLength]
  _633 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _640 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_633 < (uint)170000), _633, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._noiseTex;
  _641 = WaveReadLaneFirst(_640);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _647 = _31 * -0.01f;
  _648 = (_157 * 0.02f) + _647;
  _649 = (_159 * 0.02f) + _647;
  _656 = (_158 * 0.02f) + _647;
  _659 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_641 < (uint)65000), _641, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_649, _656));
  _665 = abs(_630 * _624);
  _666 = abs(_630 * _628);
  _669 = (_665 * ((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_641 < (uint)65000), _641, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_648, _649)))).x) - _659.x)) + _659.x;
  _674 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _681 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_674 < (uint)170000), _674, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._noiseTex2;
  _682 = WaveReadLaneFirst(_681);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _690 = (saturate((((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_641 < (uint)65000), _641, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_656, _648)))).x) - _669) * _666) + _669) * 0.3f) + (_31 * 0.1f);
  _691 = _690 + (_157 * 0.1f);
  _692 = _690 + (_159 * 0.1f);
  _699 = _690 + (_158 * 0.1f);
  _702 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_682 < (uint)65000), _682, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_692, _699));
  _710 = (((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_682 < (uint)65000), _682, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_691, _692)))).w) - _702.w) * _665) + _702.w;
  // [sem: expr_sat]
  _714 = saturate((((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_682 < (uint)65000), _682, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_699, _691)))).w) - _710) * _666) + _710);
  _715 = _714 * 3.0f;
  _721 = _mainPosition.x;
  _722 = _mainPosition.y;
  _723 = _mainPosition.z;
  _724 = _157 - _721;
  _725 = _158 - _722;
  _726 = _159 - _723;
  _735 = 1.0f - saturate(sqrt(((_724 * _724) + (_725 * _725)) + (_726 * _726)) * 0.002f);
  _738 = (_735 * _735) * (exp2(log2(saturate(_715)) * 5.4f) * _38);
  _741 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _748 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_741 < (uint)170000), _741, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._scanRadius;
  _749 = WaveReadLaneFirst(_748);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _751 = _mainPosition.x;
  _752 = _mainPosition.y;
  _753 = _mainPosition.z;
  _754 = _751 - _157;
  _755 = _752 - _158;
  _756 = _753 - _159;
  _765 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _772 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_765 < (uint)170000), _765, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._sphereMaskRatio;
  _773 = WaveReadLaneFirst(_772);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _778 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _785 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_778 < (uint)170000), _778, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._scanRadiusEnd;
  _786 = WaveReadLaneFirst(_785);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _788 = _mainPosition.x;
  _789 = _mainPosition.y;
  _790 = _mainPosition.z;
  _791 = _788 - _157;
  _792 = _789 - _158;
  _793 = _790 - _159;
  _801 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _808 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_801 < (uint)170000), _801, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._sphereMaskEndNoiseIntensity;
  _809 = WaveReadLaneFirst(_808);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _812 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _819 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_812 < (uint)170000), _812, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._sphereMaskEndRatio;
  _820 = WaveReadLaneFirst(_819);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  // [sem: expr_sat]
  _824 = saturate((_820 * (((saturate(((1.0f - ((1.0f / max(1e-05f, _749)) * sqrt(dot(float3(_754, _755, _756), float3(_754, _755, _756))))) * 2.5000002f) - _715) + -1.0f) * _773) + 1.0f)) * saturate((_809 * _714) - ((1.0f - ((1.0f / max(1e-05f, _786)) * sqrt(dot(float3(_791, _792, _793), float3(_791, _792, _793))))) * 1.4285715f)));
  if ((uint)((int)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_200 * _110) + -0.5f))), ((int)((uint)((_201 * _111) + -0.5f))), 0)))).x) & 127) + (int)(-51)) < (uint)17) {
    _833 = _221.w * 0.5f;  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _836 = WaveReadLaneFirst(_29);
    // [sem: bindlessParameters_PostProcessBerserk_CD_load]
    _843 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_836 < (uint)170000), _836, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._noiseTex;
    _844 = WaveReadLaneFirst(_843);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
    _853 = (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_844 < (uint)65000), _844, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_833 + ((TEXCOORD.x * 2.0f) * _39)), (_833 + (((_31 * 0.2f) + TEXCOORD.y) * 2.0f)))))).x) + -0.2f;
    __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_856.x, _856.y);
    _875 = _renderPassEnemy;
    _877 = _853 * 0.018749999f;
    _881 = _bufferSizeAndInvSize.x;
    _882 = _bufferSizeAndInvSize.y;
    _887 = (uint)((_881 * (_877 + _110)) + -0.5f);
    _888 = (uint)((_882 * (_877 + _111)) + -0.5f);
    _890 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_887, _888, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
    _893 = __3__36__0__0__g_gbufferNormal.Load(int3(_887, _888, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
    _911 = (saturate(_893.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
    _912 = (saturate(_893.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
    _913 = (saturate(_893.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
    _915 = rsqrt(dot(float3(_911, _912, _913), float3(_911, _912, _913)));  // [sem: invLength]
    _916 = _915 * _911;
    _917 = _915 * _912;
    _918 = _913 * _915;
    _921 = (((float)((uint)((uint)(((uint)((uint)(_890.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
    _922 = (((float)((uint)((uint)(_890.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
    _925 = (_921 + _922) * 0.5f;
    _926 = (_921 - _922) * 0.5f;
    _930 = (1.0f - abs(_925)) - abs(_926);
    _932 = rsqrt(dot(float3(_925, _926, _930), float3(_925, _926, _930)));  // [sem: invLength]
    _933 = _932 * _925;
    _934 = _932 * _926;
    _935 = _932 * _930;
    _937 = select((_918 >= 0.0f), 1.0f, -1.0f);
    _940 = -0.0f - (1.0f / (_937 + _918));
    _941 = _917 * _940;
    _942 = _941 * _916;
    _943 = _937 * _916;
    _952 = mad(_935, _916, mad(_934, _942, ((((_943 * _916) * _940) + 1.0f) * _933)));
    _956 = mad(_935, _917, mad(_934, (_937 + (_941 * _917)), ((_933 * _937) * _942)));
    _960 = mad(_935, _918, mad(_934, (-0.0f - _917), (-0.0f - (_943 * _933))));
    _962 = rsqrt(dot(float3(_952, _956, _960), float3(_952, _956, _960)));  // [sem: invLength]
    _963 = _962 * _952;
    _964 = _962 * _956;
    _965 = _962 * _960;
    _967 = _mainPosition.x;
    _968 = _mainPosition.y;
    _969 = _mainPosition.z;
    _970 = _967 - _157;
    _971 = _968 - _158;
    _972 = _969 - _159;
    _977 = saturate(5.0000005f - (sqrt(dot(float3(_970, _971, _972), float3(_970, _971, _972))) * 0.12500001f));  // [sem: expr_sat]
    if (((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_856.x))))))) + 0.5f) * _110)), ((int)((((float)((int)((int)((float)((int)((int)(_856.y))))))) + 0.5f) * _111)), 0)))).x) & 255) == _875) {
      _980 = _viewDir.x;
      _981 = _viewDir.y;
      _982 = _viewDir.z;
      _988 = WaveReadLaneFirst(_29);
      // [sem: bindlessParameters_PostProcessBerserk_CD_load]
      _995 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_988 < (uint)170000), _988, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._enemyMaskColor;
      _996 = WaveReadLaneFirst(_995);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
      _999 = (float)((uint)((uint)(((uint)((uint)(_996)) >> 16) & 255)));
      _1002 = (float)((uint)((uint)(((uint)((uint)(_996)) >> 8) & 255)));
      _1004 = (float)((uint)((uint)(_996 & 255)));
      _1051 = exp2(log2(saturate(_335 * 0.5f)) * 2.4f) * (((((_853 * 3.25f) + 1.3f) * _38) * _977) * exp2(log2(abs(dot(float3(_963, _964, _965), float3(_980, _981, _982)))) * 5.0f));
      _1054 = (((select(((_999 * 0.003921569f) < 0.04045f), (_999 * 0.000303527f), exp2(log2((_999 * 0.003717127f) + 0.052132703f) * 2.4f)) + -1.0f) * _977) + 1.0f);
      _1055 = (((select(((_1002 * 0.003921569f) < 0.04045f), (_1002 * 0.000303527f), exp2(log2((_1002 * 0.003717127f) + 0.052132703f) * 2.4f)) + -1.0f) * _977) + 1.0f);
      _1056 = (((select(((_1004 * 0.003921569f) < 0.04045f), (_1004 * 0.000303527f), exp2(log2((_1004 * 0.003717127f) + 0.052132703f) * 2.4f)) + -1.0f) * _977) + 1.0f);
      _1057 = _1051;
      _1058 = (_1051 * 0.15f);
    } else {
      _1054 = 1.0f;
      _1055 = 1.0f;
      _1056 = 1.0f;
      _1057 = 0.0f;
      _1058 = 0.0f;
    }
    _1060 = _viewDir.x;
    _1061 = _viewDir.y;
    _1062 = _viewDir.z;
    _1070 = ((_853 * 1.25f) * exp2(log2(1.0f - abs(dot(float3(_963, _964, _965), float3(_1060, _1061, _1062)))) * 5.0f)) * _38;
    _1076 = 0.0f;
    _1077 = 0.0f;
    _1078 = 0.0f;
    _1079 = 0.0f;
    _1080 = _1054;
    _1081 = _1055;
    _1082 = _1056;
    _1083 = (_1057 + (_1070 * 0.3185468f));
    _1084 = (_1058 + (_1070 * 0.033104755f));
  } else {
    _1076 = (_414 * 0.26327342f);
    _1077 = (_414 * 0.050876092f);
    _1078 = (_738 * 0.07323897f);
    _1079 = (_738 * 0.0039359396f);
    _1080 = 1.0f;
    _1081 = 1.0f;
    _1082 = 1.0f;
    _1083 = 0.0f;
    _1084 = 0.0f;
  }
  _1085 = WaveReadLaneFirst(_29);
  // [sem: bindlessParameters_PostProcessBerserk_CD_load]
  _1092 = BindlessParameters_PostProcessBerserk_CD[((int)((uint)((uint)(select(((uint)_1085 < (uint)170000), _1085, 0))) + (uint)(0)))].BindlessParameters_PostProcessBerserk_CD._fogIntensity;
  _1093 = WaveReadLaneFirst(_1092);  // [sem: bindlessParameters_PostProcessBerserk_CD_load_derived]
  _1113 = saturate(saturate(exp2(log2(_239 * 20.0f) * 0.5f)));  // [sem: expr_sat]
  _1133 = ((((((_522 - _367) + _545) + _1078) + _1083) + ((((_1093 * (((lerp(_367, _420, 0.5f)) * 0.8f) - _1076)) + _1076) * saturate(_1080 + 0.2f)) * _1113)) * _824) + _367;
  _1134 = ((((((_523 - _368) + _546) + _1079) + _1084) + ((((_1093 * (((lerp(_368, _420, 0.5f)) * 0.8f) - _1077)) + _1077) * saturate(_1081 + 0.2f)) * _1113)) * _824) + _368;
  _1135 = ((((_524 - _369) + _547) + (((((lerp(_369, _420, 0.5f)) * 0.8f) * _1093) * saturate(_1082 + 0.2f)) * _1113)) * _824) + _369;
  _1136 = (uint)(SV_Position.y);
  _1138 = _etcParams.y;
  if (_1138 == 1.0f) {
    _1149 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _1136, 0)))).x) & 127)))) + 0.5f);
  } else {
    _1149 = 0.0f;
  }
  _1151 = _localToneMappingParams.w;
  _1152 = (_1151 > 0.0f);
  if (_1152) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_1133, _1134, _1135));
    _1412 = _rndx_tonemapped_color.x;
    _1413 = _rndx_tonemapped_color.y;
    _1414 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _1415 = _etcParams.z;
    if (_1415 == 0.0f) {
      _1418 = _etcParams.w;
      _1420 = 1.0f - abs(_1418);
      _1424 = saturate(_1418);  // [sem: _1418_sat]
      _1425 = (_1420 * _1412) + _1424;
      _1426 = (_1420 * _1413) + _1424;
      _1427 = (_1420 * _1414) + _1424;
      _1429 = _colorGradingParams.w;
      if (_1429 > 0.0f) {
        _1432 = saturate(_1429);  // [sem: _1429_sat]
        _1449 = (((max(0.0f, (1.0f - _1425)) - _1425) * _1432) + _1425);
        _1450 = (((max(0.0f, (1.0f - _1426)) - _1426) * _1432) + _1426);
        _1451 = (((max(0.0f, (1.0f - _1427)) - _1427) * _1432) + _1427);
      } else {
        _1449 = _1425;
        _1450 = _1426;
        _1451 = _1427;
      }
      _1452 = _userImageAdjust.x;
      _1453 = _userImageAdjust.y;
      _1457 = _1453 + 1.0f;
      _1461 = _1452 + 0.5f;
      _1462 = ((_1449 + -0.5f) * _1457) + _1461;
      _1463 = ((_1450 + -0.5f) * _1457) + _1461;
      _1464 = ((_1451 + -0.5f) * _1457) + _1461;
      _1466 = _colorBlind0.x;
      _1467 = _colorBlind0.y;
      _1468 = _colorBlind0.z;
      _1470 = _colorBlind1.x;
      _1471 = _colorBlind1.y;
      _1472 = _colorBlind1.z;
      _1474 = _colorBlind2.x;
      _1475 = _colorBlind2.y;
      _1476 = _colorBlind2.z;
      _1489 = _userImageAdjust.w;
      _1494 = 2.2f / ((min(max(_1489, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1505 = exp2(log2(saturate(mad(_1468, _1464, mad(_1467, _1463, (_1466 * _1462))))) * _1494);
      _1506 = exp2(log2(saturate(mad(_1472, _1464, mad(_1471, _1463, (_1470 * _1462))))) * _1494);
      _1507 = exp2(log2(saturate(mad(_1476, _1464, mad(_1475, _1463, (_1474 * _1462))))) * _1494);
    } else {
      _1505 = _1412;
      _1506 = _1413;
      _1507 = _1414;
    }
  } else {
    _1505 = _1133;
    _1506 = _1134;
    _1507 = _1135;
  }
  if (_1138 > 1.0f) {
    _1516 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _1517 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_1138 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _1521 = saturate(1.0f - (dot(float2(_1516, _1517), float2(_1516, _1517)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _1526 = (_1521 * _1505);
    _1527 = (_1521 * _1506);
    _1528 = (_1521 * _1507);
  } else {
    _1526 = _1505;
    _1527 = _1506;
    _1528 = _1507;
  }
  _1529 = _etcParams.z;
  if (and(_1152, (_1529 > 0.0f))) {
    _1558 = select((_1526 <= 0.0031308f), (_1526 * 12.92f), (((pow(_1526, 0.41666666f)) * 1.055f) + -0.055f));
    _1559 = select((_1527 <= 0.0031308f), (_1527 * 12.92f), (((pow(_1527, 0.41666666f)) * 1.055f) + -0.055f));
    _1560 = select((_1528 <= 0.0031308f), (_1528 * 12.92f), (((pow(_1528, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1558 = _1526;
    _1559 = _1527;
    _1560 = _1528;
  }
  if (!(!(_1138 >= 1.0f))) {
    _1564 = _viewDir.w;
    _1565 = (float)((uint)((uint)(_1136)));
    if (!(_1565 < _1564)) {
      _1569 = _screenSizeAndInvSize.y;
      if (!(_1565 >= (_1569 - _1564))) {
        _1574 = _1558;
        _1575 = _1559;
        _1576 = _1560;
      } else {
        _1574 = 0.0f;
        _1575 = 0.0f;
        _1576 = 0.0f;
      }
    } else {
      _1574 = 0.0f;
      _1575 = 0.0f;
      _1576 = 0.0f;
    }
  } else {
    _1574 = _1558;
    _1575 = _1559;
    _1576 = _1560;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_1574, _1575, _1576), _sunDirection.y, _moonDirection.y);
    _1574 = _rndx_final_color.x;
    _1575 = _rndx_final_color.y;
    _1576 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _1574;
  SV_Target.y = _1575;
  SV_Target.z = _1576;
  SV_Target.w = _1149;
  return SV_Target;
}
