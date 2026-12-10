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
  int _36;
  float _43;
  float _44;
  float _45;
  float _46;
  float _47;
  float _48;
  int _49;
  float _56;
  float _57;
  float _58;
  float _59;
  float _60;
  float _61;
  int _62;
  float _69;
  float _70;
  float _71;
  float _72;
  float _73;
  float _74;
  uint2 _76;
  int _93;
  float _95;
  float _96;
  float4 _104;
  float _117;
  float _118;
  float _119;
  float _121;
  float _122;
  float _123;
  float _124;
  float _126;
  float _127;
  float _128;
  float _134;
  int _135;
  int _142;
  int _143;
  float _146;
  float _149;
  float _151;
  float _176;
  float _177;
  float _178;
  int _179;
  int _186;
  int _187;
  float _190;
  float _193;
  float _195;
  float _224;
  float _235;
  float _236;
  float _237;
  float _238;
  float _239;
  float _241;
  float _245;
  float _247;
  float _248;
  float _249;
  float _250;
  float _252;
  float _253;
  float _254;
  float _255;
  float _257;
  float _258;
  float _259;
  float _260;
  float _262;
  float _263;
  float _264;
  float _265;
  float _267;
  float _268;
  float _269;
  float _270;
  float _276;
  float _284;
  float _286;
  float _288;
  float _291;
  float _292;
  float _300;
  bool _307;
  float _312;
  int _313;
  float _320;
  float _321;
  float _325;
  int _326;
  float _333;
  float _334;
  float _335;
  float _336;
  float _337;
  float _338;
  float _339;
  float _345;
  float _347;
  bool _360;
  float _427;
  float _526;
  float _531;
  float _532;
  int _533;
  float _632;
  float _692;
  float _693;
  int _694;
  float _742;
  float _762;
  float _763;
  float _764;
  float _839;
  float _840;
  float _841;
  float _883;
  float _1088;
  float _1089;
  float _1090;
  float _1183;
  float _1184;
  float _1185;
  float _1239;
  float _1240;
  float _1241;
  float _1257;
  float _1258;
  float _1259;
  float _1289;
  float _1290;
  float _1291;
  float _1305;
  float _1306;
  float _1307;
  float _381;
  float _382;
  float _387;
  float _388;
  float _389;
  float _391;
  float _394;
  float _396;
  float _400;
  float _401;
  float _402;
  float _403;
  int _415;
  float _422;
  float _423;
  float _428;
  float _429;
  float _430;
  float _431;
  float _439;
  float _440;
  uint2 _446;
  int _463;
  int _465;
  int _467;
  int _470;
  int _474;
  float _481;
  float _482;
  float _483;
  float _484;
  float _485;
  float _486;
  float _491;
  float _492;
  float _500;
  float _502;
  float _503;
  float _505;
  float _506;
  float _508;
  float _509;
  float _511;
  float _512;
  float _538;
  float _539;
  uint2 _541;
  int _558;
  int _560;
  int _562;
  int _565;
  int _569;
  float _576;
  float _577;
  float _578;
  float _579;
  float _580;
  float _581;
  float _586;
  float _587;
  float _596;
  float _598;
  float _599;
  float _601;
  float _602;
  float _604;
  float _605;
  float _607;
  float _608;
  float _610;
  float _611;
  int _624;
  float _628;
  float _630;
  int _636;
  int _639;
  int _646;
  int _647;
  float _650;
  float _653;
  float _655;
  float _684;
  float _685;
  float _686;
  float _687;
  float _688;
  uint2 _702;
  int _719;
  int _721;
  int _725;
  int _727;
  int _730;
  int _734;
  float _738;
  float _740;
  float _749;
  float _750;
  float _751;
  int _766;
  float _769;
  float _773;
  float _774;
  float _775;
  float _779;
  int _790;
  float _793;
  float _797;
  float _798;
  float _799;
  float _803;
  int _814;
  float _818;
  float _822;
  float _823;
  float _824;
  float _828;
  int _842;
  float _849;
  float _850;
  int _852;
  float _859;
  float _860;
  float _863;
  float _865;
  float _867;
  float _869;
  uint _870;
  float _872;
  float _885;
  bool _886;
  float _889;
  float _891;
  float _892;
  float _915;
  float _916;
  float _917;
  float _919;
  float _920;
  float _921;
  float _923;
  float _924;
  float _925;
  float _941;
  float _942;
  float _943;
  float _944;
  float _945;
  float _952;
  float _953;
  float _954;
  float _973;
  float _974;
  float _975;
  float _976;
  float _977;
  float _978;
  float _979;
  float _980;
  float _981;
  float _1027;
  float _1028;
  float _1029;
  float _1030;
  float _1031;
  float _1032;
  float _1033;
  float _1035;
  int _1037;
  float _1041;
  float _1050;
  float _1051;
  float _1052;
  float _1053;
  float _1059;
  float _1062;
  float _1069;
  float _1070;
  float _1071;
  float _1100;
  float _1125;
  float _1126;
  float _1127;
  float _1146;
  float _1147;
  float _1148;
  float _1149;
  float _1152;
  float _1154;
  float _1158;
  float _1159;
  float _1160;
  float _1161;
  float _1163;
  float _1166;
  float _1186;
  float _1187;
  float _1191;
  float _1195;
  float _1196;
  float _1197;
  float _1198;
  float _1200;
  float _1201;
  float _1202;
  float _1204;
  float _1205;
  float _1206;
  float _1208;
  float _1209;
  float _1210;
  float _1223;
  float _1228;
  float _1247;
  float _1248;
  float _1252;
  float _1260;
  float _1295;
  float _1296;
  float _1300;
  int __loop_jump_target = -1;
  _26 = _materialIndex;
  _32 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _36 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _43 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_36 < (uint)170000), _36, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMin.x;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _44 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_36 < (uint)170000), _36, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMin.y;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _45 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_36 < (uint)170000), _36, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMin.z;
  _46 = WaveReadLaneFirst(_43);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _47 = WaveReadLaneFirst(_44);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _48 = WaveReadLaneFirst(_45);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _49 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _56 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_49 < (uint)170000), _49, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMax.x;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _57 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_49 < (uint)170000), _49, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMax.y;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _58 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_49 < (uint)170000), _49, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMax.z;
  _59 = WaveReadLaneFirst(_56);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _60 = WaveReadLaneFirst(_57);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _61 = WaveReadLaneFirst(_58);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _62 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _69 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_62 < (uint)170000), _62, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _70 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_62 < (uint)170000), _62, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _71 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_62 < (uint)170000), _62, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z;
  _72 = WaveReadLaneFirst(_69);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _73 = WaveReadLaneFirst(_70);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _74 = WaveReadLaneFirst(_71);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_76.x, _76.y);
  _93 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_76.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_76.y))))))) + 0.5f) * TEXCOORD.y)), 0)))).x) & 255;
  _95 = _bufferSizeAndInvSize.x;
  _96 = _bufferSizeAndInvSize.y;
  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _104 = __3__36__0__0__g_gbufferNormal.Load(int3(((int)((uint)((_95 * TEXCOORD.x) + -0.5f))), ((int)((uint)((_96 * TEXCOORD.y) + -0.5f))), 0));
  _117 = (saturate(_104.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _118 = (saturate(_104.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _119 = (saturate(_104.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _121 = rsqrt(dot(float3(_117, _118, _119), float3(_117, _118, _119)));  // [sem: invLength]
  _122 = _121 * _117;
  _123 = _121 * _118;
  _124 = _119 * _121;
  _126 = _viewDir.x;
  _127 = _viewDir.y;
  _128 = _viewDir.z;
  _134 = 1.0f - abs(dot(float3(_122, _123, _124), float3((-0.0f - _126), (-0.0f - _127), (-0.0f - _128))));
  _135 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _142 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_135 < (uint)170000), _135, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingValidColor;
  _143 = WaveReadLaneFirst(_142);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _146 = (float)((uint)((uint)(((uint)((uint)(_143)) >> 16) & 255)));
  _149 = (float)((uint)((uint)(((uint)((uint)(_143)) >> 8) & 255)));
  _151 = (float)((uint)((uint)(_143 & 255)));
  _176 = select(((_146 * 0.003921569f) < 0.04045f), (_146 * 0.000303527f), exp2(log2((_146 * 0.003717127f) + 0.052132703f) * 2.4f));
  _177 = select(((_149 * 0.003921569f) < 0.04045f), (_149 * 0.000303527f), exp2(log2((_149 * 0.003717127f) + 0.052132703f) * 2.4f));
  _178 = select(((_151 * 0.003921569f) < 0.04045f), (_151 * 0.000303527f), exp2(log2((_151 * 0.003717127f) + 0.052132703f) * 2.4f));
  _179 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _186 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_179 < (uint)170000), _179, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingInvalidColor;
  _187 = WaveReadLaneFirst(_186);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _190 = (float)((uint)((uint)(((uint)((uint)(_187)) >> 16) & 255)));
  _193 = (float)((uint)((uint)(((uint)((uint)(_187)) >> 8) & 255)));
  _195 = (float)((uint)((uint)(_187 & 255)));
  _224 = _housingPreviewState;
  _235 = _exposure0.x;
  _236 = max(0.001f, _235);
  _237 = ((_224 * (select(((_190 * 0.003921569f) < 0.04045f), (_190 * 0.000303527f), exp2(log2((_190 * 0.003717127f) + 0.052132703f) * 2.4f)) - _176)) + _176) / _236;
  _238 = ((_224 * (select(((_193 * 0.003921569f) < 0.04045f), (_193 * 0.000303527f), exp2(log2((_193 * 0.003717127f) + 0.052132703f) * 2.4f)) - _177)) + _177) / _236;
  _239 = ((_224 * (select(((_195 * 0.003921569f) < 0.04045f), (_195 * 0.000303527f), exp2(log2((_195 * 0.003717127f) + 0.052132703f) * 2.4f)) - _178)) + _178) / _236;
  _241 = _time.x;
  _245 = (sin(_241 * 3.1415927f) * 0.3f) + 0.70000005f;
  _247 = (TEXCOORD.x * 2.0f) + -1.0f;
  _248 = TEXCOORD.y * 2.0f;
  _249 = 1.0f - _248;
  _250 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
  _252 = _invViewProj[0].x;
  _253 = _invViewProj[1].x;
  _254 = _invViewProj[2].x;
  _255 = _invViewProj[3].x;
  _257 = _invViewProj[0].y;
  _258 = _invViewProj[1].y;
  _259 = _invViewProj[2].y;
  _260 = _invViewProj[3].y;
  _262 = _invViewProj[0].z;
  _263 = _invViewProj[1].z;
  _264 = _invViewProj[2].z;
  _265 = _invViewProj[3].z;
  _267 = _invViewProj[0].w;
  _268 = _invViewProj[1].w;
  _269 = _invViewProj[2].w;
  _270 = _invViewProj[3].w;
  _276 = mad(_258, _249, (_253 * _247));
  _284 = mad(_260, _249, (_255 * _247));
  _286 = mad(_265, _250, _284) + _270;
  _288 = (mad(_263, _250, _276) + _268) / _286;
  _291 = _customRenderPassSizeInvSize.x;
  _292 = _customRenderPassSizeInvSize.y;
  _300 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_291 * TEXCOORD.x)), ((int)(_292 * TEXCOORD.y)), 0)))).x));
  _307 = (dot(float3(_72, _73, _74), float3(_72, _73, _74)) >= 1e-06f);
  // [sem: expr_sat]
  _312 = saturate(select(_307, (((0.05f - _73) + ((mad(_263, _300, _276) + _268) / (mad(_265, _300, _284) + _270))) * 10.0f), 999990.44f));
  _313 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _320 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_313 < (uint)170000), _313, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio;
  _321 = WaveReadLaneFirst(_320);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _325 = _321 * (((_134 * 0.02f) * _245) + 0.025f);
  _326 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _333 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_326 < (uint)170000), _326, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionYaw;
  _334 = WaveReadLaneFirst(_333);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _335 = _334 * 0.017453292f;
  _336 = sin(_335);
  _337 = cos(_335);
  _338 = ((mad(_262, _250, mad(_257, _249, (_252 * _247))) + _267) / _286) - _72;
  _339 = ((mad(_264, _250, mad(_259, _249, (_254 * _247))) + _269) / _286) - _74;
  _345 = ((_337 * _338) - (_336 * _339)) + _72;
  _347 = ((_336 * _338) + _74) + (_337 * _339);
  if (and((_288 < _60), and((_345 < _59), (_345 > _46)))) {
    _360 = and((_347 > _48), and((_288 > _47), (_347 < _61)));
  } else {
    _360 = false;
  }
  if (and(_307, _360)) {
    _381 = saturate((1.0f - abs(_59 - _46)) + (abs(_345 - ((_59 + _46) * 0.5f)) * 2.0f));  // [sem: expr_sat]
    _382 = saturate((1.0f - abs(_61 - _48)) + (abs(_347 - ((_61 + _48) * 0.5f)) * 2.0f));  // [sem: expr_sat]
    _387 = -0.0f - _335;
    _388 = sin(_387);
    _389 = cos(_387);
    _391 = rsqrt(dot(float3(_389, 0.0f, _388), float3(_389, 0.0f, _388)));  // [sem: invLength]
    _394 = -0.0f - _388;
    _396 = rsqrt(dot(float3(_394, 0.0f, _389), float3(_394, 0.0f, _389)));  // [sem: invLength]
    _400 = rsqrt(dot(float3(_122, _123, _124), float3(_122, _123, _124)));  // [sem: invLength]
    _401 = _400 * _122;
    _402 = _400 * _123;
    _403 = _400 * _124;
    _415 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessHousing_CD_load]
    _422 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_415 < (uint)170000), _415, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio;
    _423 = WaveReadLaneFirst(_422);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
    _427 = ((max((((_381 * _381) * _381) * select((abs(dot(float3(_401, _402, _403), float3((_391 * _389), 0.0f, (_391 * _388)))) < 0.97f), 1.0f, 0.0f)), (((_382 * _382) * _382) * select((abs(dot(float3(_401, _402, _403), float3((_396 * _394), 0.0f, (_396 * _389)))) < 0.97f), 1.0f, 0.0f))) * _134) * _423);
  } else {
    _427 = 0.0f;
  }
  _428 = saturate(_427);  // [sem: _427_sat]
  _429 = _237 - _32.x;
  _430 = _238 - _32.y;
  _431 = _239 - _32.z;
  _439 = _screenSizeAndInvSize.z;
  _440 = _screenSizeAndInvSize.w;
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_446.x, _446.y);
  _463 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_446.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_446.y))))))) + 0.5f) * TEXCOORD.y)), 0)))).x) & 255;
  _465 = _renderPassHousing;
  _467 = _renderPassHousingSelected;
  _470 = _renderPassHousingHover;
  if (or(or((_463 == _465), (_463 == _467)), (_463 == _470))) {
    _474 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessHousing_CD_load]
    _481 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_474 < (uint)170000), _474, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x;
    // [sem: bindlessParameters_PostProcessHousing_CD_load]
    _482 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_474 < (uint)170000), _474, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y;
    // [sem: bindlessParameters_PostProcessHousing_CD_load]
    _483 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_474 < (uint)170000), _474, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z;
    _484 = WaveReadLaneFirst(_481);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
    _485 = WaveReadLaneFirst(_482);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
    _486 = WaveReadLaneFirst(_483);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
    if (dot(float3(_484, _485, _486), float3(_484, _485, _486)) < 1e-06f) {
      _526 = 1.0f;
    } else {
      _491 = _customRenderPassSizeInvSize.x;
      _492 = _customRenderPassSizeInvSize.y;
      _500 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_491 * TEXCOORD.x)), ((int)(_492 * TEXCOORD.y)), 0)))).x));
      _502 = _invViewProj[1].x;
      _503 = _invViewProj[3].x;
      _505 = _invViewProj[1].y;
      _506 = _invViewProj[3].y;
      _508 = _invViewProj[1].z;
      _509 = _invViewProj[3].z;
      _511 = _invViewProj[1].w;
      _512 = _invViewProj[3].w;
      if (!(!((((mad(_508, _500, mad(_505, _249, (_502 * _247))) + _511) / (mad(_509, _500, mad(_506, _249, (_503 * _247))) + _512)) - _485) >= -0.05f))) {
        _526 = 1.0f;
      } else {
        _526 = 0.0f;
      }
    }
  } else {
    _526 = 0.0f;
  }
  _531 = -1.0f;
  _532 = 1.0f;
  _533 = 0;
  while(true) {
    _538 = saturate((_532 * _439) + TEXCOORD.x);  // [sem: expr_sat]
    _539 = saturate((_531 * _440) + TEXCOORD.y);  // [sem: expr_sat]
    __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_541.x, _541.y);
    _558 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_541.x))))))) + 0.5f) * _538)), ((int)((((float)((int)((int)((float)((int)((int)(_541.y))))))) + 0.5f) * _539)), 0)))).x) & 255;
    _560 = _renderPassHousing;
    _562 = _renderPassHousingSelected;
    _565 = _renderPassHousingHover;
    bool __defer_530_623 = false;
    if (or(or((_558 == _560), (_558 == _562)), (_558 == _565))) {
      _569 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessHousing_CD_load]
      _576 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_569 < (uint)170000), _569, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x;
      // [sem: bindlessParameters_PostProcessHousing_CD_load]
      _577 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_569 < (uint)170000), _569, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y;
      // [sem: bindlessParameters_PostProcessHousing_CD_load]
      _578 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_569 < (uint)170000), _569, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z;
      _579 = WaveReadLaneFirst(_576);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
      _580 = WaveReadLaneFirst(_577);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
      _581 = WaveReadLaneFirst(_578);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
      if (!(dot(float3(_579, _580, _581), float3(_579, _580, _581)) < 1e-06f)) {
        _586 = _customRenderPassSizeInvSize.x;
        _587 = _customRenderPassSizeInvSize.y;
        _596 = (_538 * 2.0f) + -1.0f;
        _598 = 1.0f - (_539 * 2.0f);
        _599 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_586 * _538)), ((int)(_587 * _539)), 0)))).x));
        _601 = _invViewProj[1].x;
        _602 = _invViewProj[3].x;
        _604 = _invViewProj[1].y;
        _605 = _invViewProj[3].y;
        _607 = _invViewProj[1].z;
        _608 = _invViewProj[3].z;
        _610 = _invViewProj[1].w;
        _611 = _invViewProj[3].w;
        if (!((((mad(_607, _599, mad(_604, _598, (_601 * _596))) + _610) / (mad(_608, _599, mad(_605, _598, (_602 * _596))) + _611)) - _580) >= -0.05f)) {
          __defer_530_623 = true;
        } else {
          _632 = 1.0f;
        }
      } else {
        _632 = 1.0f;
      }
    } else {
      __defer_530_623 = true;
    }
    if (__defer_530_623) {
      _624 = (int)(_533) + (int)(1);
      if ((int)_624 < (int)4) {
        _628 = _global_0[min((uint)(_624), 3u)];
        _630 = _global_1[min((uint)(_624), 3u)];
        _531 = _630;
        _532 = _628;
        _533 = _624;
        continue;
      } else {
        _632 = 0.0f;
      }
    }
    break;
    break;
  }
  _636 = _renderPassHousingEdited;
  if (_93 == _636) {
    _639 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessHousing_CD_load]
    _646 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_639 < (uint)170000), _639, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingEditedColor;
    _647 = WaveReadLaneFirst(_646);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
    _650 = (float)((uint)((uint)(((uint)((uint)(_647)) >> 16) & 255)));
    _653 = (float)((uint)((uint)(((uint)((uint)(_647)) >> 8) & 255)));
    _655 = (float)((uint)((uint)(_647 & 255)));
    _684 = _exposure0.x;
    _685 = max(0.001f, _684);
    _686 = select(((_650 * 0.003921569f) < 0.04045f), (_650 * 0.000303527f), exp2(log2((_650 * 0.003717127f) + 0.052132703f) * 2.4f)) / _685;
    _687 = select(((_653 * 0.003921569f) < 0.04045f), (_653 * 0.000303527f), exp2(log2((_653 * 0.003717127f) + 0.052132703f) * 2.4f)) / _685;
    _688 = select(((_655 * 0.003921569f) < 0.04045f), (_655 * 0.000303527f), exp2(log2((_655 * 0.003717127f) + 0.052132703f) * 2.4f)) / _685;
    _692 = 0.0f;
    _693 = 1.0f;
    _694 = 0;
    while(true) {
      __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_702.x, _702.y);
      _719 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_702.x))))))) + 0.5f) * saturate(((_439 * 2.0f) * _693) + TEXCOORD.x))), ((int)((((float)((int)((int)((float)((int)((int)(_702.y))))))) + 0.5f) * saturate(((_440 * 2.0f) * _692) + TEXCOORD.y))), 0)))).x) & 255;
      _721 = _renderPassHousingEdited;
      bool __defer_691_733 = false;
      if ((_719 == _721) || (or(or((_719 == (_renderPassHousing)), (_719 == (_renderPassHousingSelected))), (_719 == (_renderPassHousingHover))))) {
        __defer_691_733 = true;
      } else {
        _742 = 1.0f;
      }
      if (__defer_691_733) {
        _734 = (int)(_694) + (int)(1);
        if ((int)_734 < (int)4) {
          _738 = _global_2[min((uint)(_734), 3u)];
          _740 = _global_3[min((uint)(_734), 3u)];
          _692 = _740;
          _693 = _738;
          _694 = _734;
          continue;
        } else {
          _742 = 0.0f;
        }
      }
      break;
      break;
    }
    _749 = ((_686 - _32.x) * _325) + _32.x;
    _750 = ((_687 - _32.y) * _325) + _32.y;
    _751 = ((_688 - _32.z) * _325) + _32.z;
    _762 = ((_742 * (_686 - _749)) + _749);
    _763 = ((_742 * (_687 - _750)) + _750);
    _764 = ((_742 * (_688 - _751)) + _751);
  } else {
    _762 = ((_428 * _429) + _32.x);
    _763 = ((_428 * _430) + _32.y);
    _764 = ((_428 * _431) + _32.z);
  }
  _766 = _renderPassHousing;
  if (_93 == _766) {
    _769 = _325 * _312;
    _773 = (_769 * _429) + _32.x;
    _774 = (_769 * _430) + _32.y;
    _775 = (_769 * _431) + _32.z;
    _779 = _427 * select(((1.0f - _312) < 0.001f), 0.0f, 1.0f);
    _839 = ((_779 * (_237 - _773)) + _773);
    _840 = ((_779 * (_238 - _774)) + _774);
    _841 = ((_779 * (_239 - _775)) + _775);
  } else {
    _790 = _renderPassHousingSelected;
    if (_93 == _790) {
      _793 = _325 * _312;
      _797 = (_793 * _429) + _32.x;
      _798 = (_793 * _430) + _32.y;
      _799 = (_793 * _431) + _32.z;
      _803 = _427 * select(((1.0f - _312) < 0.001f), 0.0f, 1.0f);
      _839 = ((_803 * (_237 - _797)) + _797);
      _840 = ((_803 * (_238 - _798)) + _798);
      _841 = ((_803 * (_239 - _799)) + _799);
    } else {
      _814 = _renderPassHousingHover;
      if (_93 == _814) {
        _818 = (_325 * _312) * 0.35f;
        _822 = (_818 * _429) + _32.x;
        _823 = (_818 * _430) + _32.y;
        _824 = (_818 * _431) + _32.z;
        _828 = _427 * select(((1.0f - _312) < 0.001f), 0.0f, 1.0f);
        _839 = ((_828 * (_237 - _822)) + _822);
        _840 = ((_828 * (_238 - _823)) + _823);
        _841 = ((_828 * (_239 - _824)) + _824);
      } else {
        _839 = _762;
        _840 = _763;
        _841 = _764;
      }
    }
  }
  _842 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _849 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_842 < (uint)170000), _842, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio;
  _850 = WaveReadLaneFirst(_849);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _852 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _859 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_852 < (uint)170000), _852, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio;
  _860 = WaveReadLaneFirst(_859);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _863 = ((_860 * saturate(((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y)))).w) * 0.4f) - _526)) + (_850 * saturate(_632 - _526))) * _245;
  _865 = (_863 * _237) + _839;
  _867 = (_863 * _238) + _840;
  _869 = (_863 * _239) + _841;
  _870 = (uint)(SV_Position.y);
  _872 = _etcParams.y;
  if (_872 == 1.0f) {
    _883 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _870, 0)))).x) & 127)))) + 0.5f);
  } else {
    _883 = 1.0f;
  }
  _885 = _localToneMappingParams.w;
  _886 = (_885 > 0.0f);
  if (_886) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_865, _867, _869));
    _1146 = _rndx_tonemapped_color.x;
    _1147 = _rndx_tonemapped_color.y;
    _1148 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _1149 = _etcParams.z;
    if (_1149 == 0.0f) {
      _1152 = _etcParams.w;
      _1154 = 1.0f - abs(_1152);
      _1158 = saturate(_1152);  // [sem: _1152_sat]
      _1159 = (_1154 * _1146) + _1158;
      _1160 = (_1154 * _1147) + _1158;
      _1161 = (_1154 * _1148) + _1158;
      _1163 = _colorGradingParams.w;
      if (_1163 > 0.0f) {
        _1166 = saturate(_1163);  // [sem: _1163_sat]
        _1183 = (((max(0.0f, (1.0f - _1159)) - _1159) * _1166) + _1159);
        _1184 = (((max(0.0f, (1.0f - _1160)) - _1160) * _1166) + _1160);
        _1185 = (((max(0.0f, (1.0f - _1161)) - _1161) * _1166) + _1161);
      } else {
        _1183 = _1159;
        _1184 = _1160;
        _1185 = _1161;
      }
      _1186 = _userImageAdjust.x;
      _1187 = _userImageAdjust.y;
      _1191 = _1187 + 1.0f;
      _1195 = _1186 + 0.5f;
      _1196 = ((_1183 + -0.5f) * _1191) + _1195;
      _1197 = ((_1184 + -0.5f) * _1191) + _1195;
      _1198 = ((_1185 + -0.5f) * _1191) + _1195;
      _1200 = _colorBlind0.x;
      _1201 = _colorBlind0.y;
      _1202 = _colorBlind0.z;
      _1204 = _colorBlind1.x;
      _1205 = _colorBlind1.y;
      _1206 = _colorBlind1.z;
      _1208 = _colorBlind2.x;
      _1209 = _colorBlind2.y;
      _1210 = _colorBlind2.z;
      _1223 = _userImageAdjust.w;
      _1228 = 2.2f / ((min(max(_1223, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1239 = exp2(log2(saturate(mad(_1202, _1198, mad(_1201, _1197, (_1200 * _1196))))) * _1228);
      _1240 = exp2(log2(saturate(mad(_1206, _1198, mad(_1205, _1197, (_1204 * _1196))))) * _1228);
      _1241 = exp2(log2(saturate(mad(_1210, _1198, mad(_1209, _1197, (_1208 * _1196))))) * _1228);
    } else {
      _1239 = _1146;
      _1240 = _1147;
      _1241 = _1148;
    }
  } else {
    _1239 = _865;
    _1240 = _867;
    _1241 = _869;
  }
  if (_872 > 1.0f) {
    _1247 = abs(_247);
    _1248 = abs(_248 + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_872 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _1252 = saturate(1.0f - (dot(float2(_1247, _1248), float2(_1247, _1248)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _1257 = (_1252 * _1239);
    _1258 = (_1252 * _1240);
    _1259 = (_1252 * _1241);
  } else {
    _1257 = _1239;
    _1258 = _1240;
    _1259 = _1241;
  }
  _1260 = _etcParams.z;
  if (and(_886, (_1260 > 0.0f))) {
    _1289 = select((_1257 <= 0.0031308f), (_1257 * 12.92f), (((pow(_1257, 0.41666666f)) * 1.055f) + -0.055f));
    _1290 = select((_1258 <= 0.0031308f), (_1258 * 12.92f), (((pow(_1258, 0.41666666f)) * 1.055f) + -0.055f));
    _1291 = select((_1259 <= 0.0031308f), (_1259 * 12.92f), (((pow(_1259, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1289 = _1257;
    _1290 = _1258;
    _1291 = _1259;
  }
  if (!(!(_872 >= 1.0f))) {
    _1295 = _viewDir.w;
    _1296 = (float)((uint)((uint)(_870)));
    if (!(_1296 < _1295)) {
      _1300 = _screenSizeAndInvSize.y;
      if (!(_1296 >= (_1300 - _1295))) {
        _1305 = _1289;
        _1306 = _1290;
        _1307 = _1291;
      } else {
        _1305 = 0.0f;
        _1306 = 0.0f;
        _1307 = 0.0f;
      }
    } else {
      _1305 = 0.0f;
      _1306 = 0.0f;
      _1307 = 0.0f;
    }
  } else {
    _1305 = _1289;
    _1306 = _1290;
    _1307 = _1291;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_1305, _1306, _1307), _sunDirection.y, _moonDirection.y);
    _1305 = _rndx_final_color.x;
    _1306 = _rndx_final_color.y;
    _1307 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _1305;
  SV_Target.y = _1306;
  SV_Target.z = _1307;
  SV_Target.w = _883;
  return SV_Target;
}
