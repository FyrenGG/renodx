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
cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b47, space35) {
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
  int _39;
  float _47;
  int _455;
  int _456;
  int _457;
  float _458;
  float _459;
  float _460;
  float _461;
  int _462;
  float _559;
  float _560;
  float _561;
  float _562;
  float _993;
  float _994;
  float _995;
  float _1022;
  float _1023;
  float _1024;
  float _1025;
  float _1039;
  float _1244;
  float _1245;
  float _1246;
  float _1339;
  float _1340;
  float _1341;
  float _1395;
  float _1396;
  float _1397;
  float _1416;
  float _1417;
  float _1418;
  float _1448;
  float _1449;
  float _1450;
  float _1464;
  float _1465;
  float _1466;
  float _52;
  float _55;
  float _57;
  float _58;
  float _94;
  float _95;
  float _96;
  float _97;
  int _98;
  float _106;
  int _107;
  float _117;
  float _118;
  float _119;
  float _120;
  float _121;
  float _122;
  int _129;
  float _137;
  float _139;
  int _142;
  float _152;
  float _153;
  float _154;
  int _155;
  float _165;
  float _166;
  float _167;
  int _180;
  float _188;
  float _189;
  float _190;
  float _191;
  float _192;
  float _193;
  float _204;
  float _205;
  float _206;
  float _207;
  float _208;
  float _209;
  float _226;
  float _230;
  int _237;
  float _245;
  float _283;
  float _284;
  float _285;
  float _286;
  float _288;
  float _289;
  float _290;
  float _291;
  float _307;
  float _308;
  float _309;
  float _310;
  int _317;
  float _325;
  float _331;
  float _341;
  float _342;
  float _343;
  bool _344;
  bool _345;
  bool _346;
  bool _347;
  bool _348;
  bool _349;
  int _356;
  int _357;
  int _358;
  float _359;
  float _360;
  float _361;
  float _365;
  float _366;
  float _367;
  float _371;
  float _372;
  float _373;
  float _374;
  float _375;
  float _376;
  float _377;
  float _378;
  float _379;
  float _383;
  float _384;
  float _385;
  float _393;
  float _395;
  float _399;
  float _402;
  int _424;
  int _425;
  int _426;
  float _474;
  float _478;
  float _480;
  float _482;
  float _489;
  float _490;
  float _491;
  float _498;
  float _499;
  float _500;
  float _508;
  float _510;
  float _518;
  float _522;
  float _523;
  float _524;
  uint _531;
  uint _532;
  uint _533;
  float _537;
  float _538;
  float _539;
  int _540;
  float _546;
  float _550;
  float _566;
  float _567;
  float _568;
  float _569;
  int _579;
  float _587;
  int _604;
  int _607;
  int _615;
  float4 _622;
  float _627;
  float _628;
  float _643;
  float _644;
  float _645;
  float _651;
  float _654;
  float _655;
  float _656;
  float _657;
  uint _668;
  uint _669;
  uint4 _671;
  float4 _674;
  float _692;
  float _693;
  float _694;
  float _696;
  float _697;
  float _698;
  float _699;
  float _702;
  float _703;
  float _706;
  float _707;
  float _711;
  float _713;
  float _714;
  float _715;
  float _716;
  float _718;
  float _721;
  float _722;
  float _723;
  float _724;
  float _733;
  float _737;
  float _741;
  float _743;
  float _756;
  float _757;
  float _788;
  float _795;
  float _796;
  float _797;
  float _808;
  float4 _815;
  float _817;
  float _818;
  float _819;
  float _825;
  float _831;
  float _832;
  float _833;
  float _841;
  float _850;
  float _859;
  float _862;
  float _869;
  float _873;
  float _874;
  float _875;
  bool _881;
  int _885;
  float _899;
  float _900;
  float _901;
  float _929;
  float _930;
  float _934;
  float _944;
  float _945;
  float _946;
  float _958;
  float _964;
  float _966;
  float _973;
  float _974;
  float _982;
  float _986;
  float _998;
  int _1002;
  float _1010;
  float _1011;
  uint _1026;
  bool _1042;
  float _1048;
  float _1097;
  float _1098;
  float _1099;
  float _1101;
  float _1108;
  float _1109;
  float _1110;
  float _1129;
  float _1130;
  float _1131;
  float _1132;
  float _1133;
  float _1134;
  float _1135;
  float _1136;
  float _1137;
  float _1183;
  float _1184;
  float _1185;
  float _1186;
  float _1187;
  float _1188;
  float _1189;
  float _1206;
  float _1207;
  float _1208;
  float _1209;
  float _1215;
  float _1218;
  float _1225;
  float _1226;
  float _1227;
  float _1256;
  float _1281;
  float _1282;
  float _1283;
  float _1302;
  float _1303;
  float _1304;
  float _1310;
  float _1314;
  float _1315;
  float _1316;
  float _1317;
  float _1322;
  float _1347;
  float _1351;
  float _1352;
  float _1353;
  float _1354;
  float _1384;
  float _1406;
  float _1407;
  float _1411;
  float _1455;
  int __loop_jump_target = -1;
  _32 = _srcTargetSizeAndInv.x / _srcTargetSizeAndInv.y;
  _35 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _39 = WaveReadLaneFirst(_materialIndex);
  _47 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_39 < (uint)170000), _39, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._areaLockRatio);
  if (!(_47 < 0.001f)) {
    _52 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_depth_sample]
    _55 = (TEXCOORD.x * 2.0f) + -1.0f;
    _57 = 1.0f - (TEXCOORD.y * 2.0f);
    _58 = max(1e-07f, _52.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
    _94 = mad((_invViewProj[3].z), _58, mad((_invViewProj[3].y), _57, ((_invViewProj[3].x) * _55))) + (_invViewProj[3].w);
    _95 = (mad((_invViewProj[0].z), _58, mad((_invViewProj[0].y), _57, ((_invViewProj[0].x) * _55))) + (_invViewProj[0].w)) / _94;
    _96 = (mad((_invViewProj[1].z), _58, mad((_invViewProj[1].y), _57, ((_invViewProj[1].x) * _55))) + (_invViewProj[1].w)) / _94;
    _97 = (mad((_invViewProj[2].z), _58, mad((_invViewProj[2].y), _57, ((_invViewProj[2].x) * _55))) + (_invViewProj[2].w)) / _94;
    _98 = WaveReadLaneFirst(_materialIndex);
    _106 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_98 < (uint)170000), _98, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfMarginWidth);
    _107 = WaveReadLaneFirst(_materialIndex);
    _117 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_107 < (uint)170000), _107, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfSphereCenterPos.x);
    _118 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_107 < (uint)170000), _107, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfSphereCenterPos.y);
    _119 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_107 < (uint)170000), _107, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfSphereCenterPos.z);
    _120 = _95 - _117;
    _121 = _96 - _118;
    _122 = _97 - _119;
    _129 = WaveReadLaneFirst(_materialIndex);
    _137 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_129 < (uint)170000), _129, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfSphereRadius);
    _139 = max(0.001f, _106);
    _142 = WaveReadLaneFirst(_materialIndex);
    _152 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_142 < (uint)170000), _142, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfBoxMinPos.x);
    _153 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_142 < (uint)170000), _142, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfBoxMinPos.y);
    _154 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_142 < (uint)170000), _142, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfBoxMinPos.z);
    _155 = WaveReadLaneFirst(_materialIndex);
    _165 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_155 < (uint)170000), _155, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfBoxMaxPos.x);
    _166 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_155 < (uint)170000), _155, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfBoxMaxPos.y);
    _167 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_155 < (uint)170000), _155, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfBoxMaxPos.z);
    _180 = WaveReadLaneFirst(_materialIndex);
    _188 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_180 < (uint)170000), _180, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._sdfBoxYaw);
    _189 = _188 * 0.017453292f;
    _190 = sin(_189);
    _191 = cos(_189);
    _192 = _95 - ((_165 + _152) * 0.5f);
    _193 = _97 - ((_167 + _154) * 0.5f);
    _204 = abs((_191 * _192) - (_190 * _193)) - ((_165 - _152) * 0.5f);
    _205 = abs(_96 - ((_166 + _153) * 0.5f)) - ((_166 - _153) * 0.5f);
    _206 = abs((_191 * _193) + (_190 * _192)) - ((_167 - _154) * 0.5f);
    _207 = max(_204, 0.0f);
    _208 = max(_205, 0.0f);
    _209 = max(_206, 0.0f);
    // [sem: expr_sat]
    _226 = saturate(exp2(log2(min(saturate((sqrt(((_121 * _121) + (_120 * _120)) + (_122 * _122)) - _137) / _139), saturate((min(max(_204, max(_205, _206)), 0.0f) + sqrt(((_208 * _208) + (_207 * _207)) + (_209 * _209))) / _139))) * 0.2f));
    _230 = (_226 * _226) * (3.0f - (_226 * 2.0f));
    if (!(_230 < 0.001f)) {
      if ((_52.x < 1e-07f) || (_52.x == 1.0f)) {
        _237 = WaveReadLaneFirst(_materialIndex);
        _245 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_237 < (uint)170000), _237, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._cubeSpaceEffectRatio);
        if (_245 > 0.0f) {
          _283 = mad((_invViewProjRelative[3].z), _58, mad((_invViewProjRelative[3].y), _57, ((_invViewProjRelative[3].x) * _55))) + (_invViewProjRelative[3].w);
          _284 = (mad((_invViewProjRelative[0].z), _58, mad((_invViewProjRelative[0].y), _57, ((_invViewProjRelative[0].x) * _55))) + (_invViewProjRelative[0].w)) / _283;
          _285 = (mad((_invViewProjRelative[1].z), _58, mad((_invViewProjRelative[1].y), _57, ((_invViewProjRelative[1].x) * _55))) + (_invViewProjRelative[1].w)) / _283;
          _286 = (mad((_invViewProjRelative[2].z), _58, mad((_invViewProjRelative[2].y), _57, ((_invViewProjRelative[2].x) * _55))) + (_invViewProjRelative[2].w)) / _283;
          _288 = rsqrt(dot(float3(_284, _285, _286), float3(_284, _285, _286)));  // [sem: invLength]
          _289 = _288 * _284;
          _290 = _288 * _285;
          _291 = _288 * _286;
          _307 = rsqrt(dot(float3(_289, _290, _291), float3(_289, _290, _291)));  // [sem: invLength]
          _308 = _307 * _289;
          _309 = _307 * _290;
          _310 = _307 * _291;
          _317 = WaveReadLaneFirst(_materialIndex);
          _325 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_317 < (uint)170000), _317, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._cubeSpaceSpeedRatio);
          _331 = frac(_time.x * _325) * (rsqrt(dot(float3(_viewDir.x, _viewDir.y, _viewDir.z), float3(_viewDir.x, _viewDir.y, _viewDir.z))) * 200.0f);
          _341 = ((_331 * _viewDir.x) - (_viewPos.x * 0.01f)) - ((_viewPos.x - _viewPosPrev.x) * 0.01f);
          _342 = ((_331 * _viewDir.y) - (_viewPos.y * 0.01f)) - ((_viewPos.y - _viewPosPrev.y) * 0.01f);
          _343 = ((_331 * _viewDir.z) - (_viewPos.z * 0.01f)) - ((_viewPos.z - _viewPosPrev.z) * 0.01f);
          _344 = (_308 > 0.0f);
          _345 = (_309 > 0.0f);
          _346 = (_310 > 0.0f);
          _347 = (_308 < 0.0f);
          _348 = (_309 < 0.0f);
          _349 = (_310 < 0.0f);
          _356 = (int)((int)(uint)(_344)) - (int)((int)(uint)(_347));
          _357 = (int)((int)(uint)(_345)) - (int)((int)(uint)(_348));
          _358 = (int)((int)(uint)(_346)) - (int)((int)(uint)(_349));
          _359 = (float)((int)(_356));
          _360 = (float)((int)(_357));
          _361 = (float)((int)(_358));
          _365 = max(abs(_308), 1e-06f);
          _366 = max(abs(_309), 1e-06f);
          _367 = max(abs(_310), 1e-06f);
          _371 = 1.0f / (_365 * _359);
          _372 = 1.0f / (_366 * _360);
          _373 = 1.0f / (_367 * _361);
          _374 = -5000.0f - _341;
          _375 = -5000.0f - _342;
          _376 = -5000.0f - _343;
          _377 = _371 * _374;
          _378 = _372 * _375;
          _379 = _373 * _376;
          _383 = _371 * (5000.0f - _341);
          _384 = _372 * (5000.0f - _342);
          _385 = _373 * (5000.0f - _343);
          _393 = max(min(_377, _383), max(min(_378, _384), min(_379, _385)));
          _395 = min(max(_377, _383), min(max(_378, _384), max(_379, _385)));
          if (!(!(_395 >= max(_393, 0.0f)))) {
            _399 = max(_393, 200.0f);
            if (!(_395 <= _399)) {
              _402 = _399 + 0.0001f;
              _424 = min((int)(max((int)(((int)(floor(((_341 + 5000.0f) + (_402 * _308)) * 0.005f)))), (int)(0))), (int)(49));
              _425 = min((int)(max((int)(((int)(floor(((_342 + 5000.0f) + (_402 * _309)) * 0.005f)))), (int)(0))), (int)(49));
              _426 = min((int)(max((int)(((int)(floor(((_343 + 5000.0f) + (_402 * _310)) * 0.005f)))), (int)(0))), (int)(49));
              _455 = _424;
              _456 = _425;
              _457 = _426;
              _458 = select((_344 ^ _347), ((((max(_359, 0.0f) + ((float)((int)(_424)))) * 200.0f) + _374) / _308), 1e+20f);
              _459 = select((_345 ^ _348), ((((max(_360, 0.0f) + ((float)((int)(_425)))) * 200.0f) + _375) / _309), 1e+20f);
              _460 = select((_346 ^ _349), ((((max(_361, 0.0f) + ((float)((int)(_426)))) * 200.0f) + _376) / _310), 1e+20f);
              _461 = _399;
              _462 = 0;
              while(true) {
                if (!((int)((int)((int)(_456) | (int)(_455)) | (int)(_457)) < (int)0)) {
                  if ((((int)_455 > (int)49) || ((int)_456 > (int)49)) || ((int)_457 > (int)49)) {
                    _559 = 0.0f;
                    _560 = 0.0f;
                    _561 = 0.0f;
                    _562 = 0.0f;
                  } else {
                    _474 = min(_458, min(_459, _460));
                    if (!(_474 >= _395)) {
                      _478 = ((float)((int)(_457))) * 200.0f;
                      _480 = ((float)((int)(_456))) * 200.0f;
                      _482 = ((float)((int)(_455))) * 200.0f;
                      _489 = ((-4900.5f - _341) + _482) * _371;
                      _490 = ((-4900.5f - _342) + _480) * _372;
                      _491 = ((-4900.5f - _343) + _478) * _373;
                      _498 = ((-4899.5f - _341) + _482) * _371;
                      _499 = ((-4899.5f - _342) + _480) * _372;
                      _500 = ((-4899.5f - _343) + _478) * _373;
                      _508 = max(min(_489, _498), max(min(_490, _499), min(_491, _500)));
                      _510 = min(max(_489, _498), min(max(_490, _499), max(_491, _500)));
                      if ((_508 <= _474) && ((_510 >= _461) && (_510 >= max(_508, 0.0f)))) {
                        _546 = saturate((max(_508, _461) + -400.0f) * 0.00041666668f);  // [sem: expr_sat]
                        _550 = (_546 * _546) * (3.0f - (_546 * 2.0f));
                        _559 = (0.7f - (_550 * 0.7f));
                        _560 = (0.4f - (_550 * 0.4f));
                        _561 = (0.1f - (_550 * 0.1f));
                        _562 = 1.0f;
                      } else {
                        _518 = _474 + 0.0001f;
                        _522 = select((_518 < _458), 0.0f, 1.0f);
                        _523 = select((_518 < _459), 0.0f, 1.0f);
                        _524 = select((_518 < _460), 0.0f, 1.0f);
                        _531 = (uint)((uint)((uint)((int)(_522))) * (uint)((uint)(_356))) + (uint)((uint)(_455));
                        _532 = (uint)((uint)((uint)((int)(_523))) * (uint)((uint)(_357))) + (uint)((uint)(_456));
                        _533 = (uint)((uint)((uint)((int)(_524))) * (uint)((uint)(_358))) + (uint)((uint)(_457));
                        _537 = (_522 * (200.0f / _365)) + _458;
                        _538 = (_523 * (200.0f / _366)) + _459;
                        _539 = (_524 * (200.0f / _367)) + _460;
                        _540 = (int)(_462) + (int)(1);
                        if ((int)_540 < (int)14) {
                          _455 = _531;
                          _456 = _532;
                          _457 = _533;
                          _458 = _537;
                          _459 = _538;
                          _460 = _539;
                          _461 = _518;
                          _462 = _540;
                          continue;
                        } else {
                          _559 = 0.0f;
                          _560 = 0.0f;
                          _561 = 0.0f;
                          _562 = 0.0f;
                        }
                      }
                    } else {
                      _559 = 0.0f;
                      _560 = 0.0f;
                      _561 = 0.0f;
                      _562 = 0.0f;
                    }
                  }
                } else {
                  _559 = 0.0f;
                  _560 = 0.0f;
                  _561 = 0.0f;
                  _562 = 0.0f;
                }
                break;
              }
            } else {
              _559 = 0.0f;
              _560 = 0.0f;
              _561 = 0.0f;
              _562 = 0.0f;
            }
          } else {
            _559 = 0.0f;
            _560 = 0.0f;
            _561 = 0.0f;
            _562 = 0.0f;
          }
          _566 = exp2(log2(abs(_290)) * 0.5f);
          _567 = _562 * _559;
          _568 = _562 * _560;
          _569 = _562 * _561;
          _579 = WaveReadLaneFirst(_materialIndex);
          _587 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_579 < (uint)170000), _579, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._cubeSpaceEffectRatio);
          _993 = (_587 * ((_566 * (0.003f - _567)) + _567));
          _994 = (_587 * ((_566 * (0.005f - _568)) + _568));
          _995 = (_587 * ((_566 * (0.008f - _569)) + _569));
        } else {
          _604 = (((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_bufferSizeAndInvSize.x * TEXCOORD.x) + -0.5f))), ((int)((uint)((_bufferSizeAndInvSize.y * TEXCOORD.y) + -0.5f))), 0)))).x) & 127;
          _607 = WaveReadLaneFirst(_materialIndex);
          _615 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_607 < (uint)170000), _607, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._glitchTex);
          _622 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_615 < (uint)65000), _615, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_95 * 0.1f), (_97 * 0.1f)));
          _627 = (_622.x * 2.0f) + -0.99607843f;
          _628 = (_622.y * 2.0f) + -0.99607843f;
          _643 = ((_627 + _95) - _viewPos.x) * 0.06f;
          _644 = ((_628 + _96) - _viewPos.y) * 0.06f;
          _645 = ((sqrt(saturate(1.0f - dot(float2(_627, _628), float2(_627, _628)))) + _97) - _viewPos.z) * 0.06f;
          _651 = sqrt(((_643 * _643) + (_644 * _644)) + (_645 * _645));
          _654 = _time.x * 0.3f;
          _655 = _95 - _viewPos.x;
          _656 = _96 - _viewPos.y;
          _657 = _97 - _viewPos.z;
          if ((uint)((int)(_604) + (int)(-52)) < (uint)16) {
            _668 = (uint)((_bufferSizeAndInvSize.x * TEXCOORD.x) + -0.5f);
            _669 = (uint)((_bufferSizeAndInvSize.y * TEXCOORD.y) + -0.5f);
            _671 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_668, _669, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
            _674 = __3__36__0__0__g_gbufferNormal.Load(int3(_668, _669, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
            _692 = (saturate(_674.x * 1.0009785f) * 2.0f) + -1.0f;
            _693 = (saturate(_674.y * 1.0009785f) * 2.0f) + -1.0f;
            _694 = (saturate(_674.z * 1.0009785f) * 2.0f) + -1.0f;
            _696 = rsqrt(dot(float3(_692, _693, _694), float3(_692, _693, _694)));  // [sem: invLength]
            _697 = _696 * _692;
            _698 = _696 * _693;
            _699 = _694 * _696;
            _702 = (((float)((uint)((uint)(((uint)((uint)(_671.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;
            _703 = (((float)((uint)((uint)(_671.w & 255)))) * 0.007843138f) + -1.0f;
            _706 = (_702 + _703) * 0.5f;
            _707 = (_702 - _703) * 0.5f;
            _711 = (1.0f - abs(_706)) - abs(_707);
            _713 = rsqrt(dot(float3(_706, _707, _711), float3(_706, _707, _711)));  // [sem: invLength]
            _714 = _713 * _706;
            _715 = _713 * _707;
            _716 = _713 * _711;
            _718 = select((_699 >= 0.0f), 1.0f, -1.0f);
            _721 = -0.0f - (1.0f / (_718 + _699));
            _722 = _698 * _721;
            _723 = _722 * _697;
            _724 = _718 * _697;
            _733 = mad(_716, _697, mad(_715, _723, ((((_724 * _697) * _721) + 1.0f) * _714)));
            _737 = mad(_716, _698, mad(_715, (_718 + (_722 * _698)), ((_714 * _718) * _723)));
            _741 = mad(_716, _699, mad(_715, (-0.0f - _698), (-0.0f - (_724 * _714))));
            _743 = rsqrt(dot(float3(_733, _737, _741), float3(_733, _737, _741)));  // [sem: invLength]
            _756 = 1.0f - saturate(dot(float3((_743 * _733), (_743 * _737), (_743 * _741)), float3((-0.0f - _viewDir.x), (-0.0f - _viewDir.y), (-0.0f - _viewDir.z))));
            _757 = _756 * _756;
            _993 = (_757 * 0.55f);
            _994 = (_757 * 0.84999996f);
            _995 = _757;
          } else {
            _788 = exp2(log2(saturate(1.0f - abs((frac((_651 + 0.5f) - _654) * 2.0f) + -1.0f))) * 30.0f) * 0.015f;
            _795 = _95 - _aimHighlightPosition.x;
            _796 = _96 - _aimHighlightPosition.y;
            _797 = _97 - _aimHighlightPosition.z;
            _808 = 1.0f - saturate(sqrt(((_795 * _795) + (_796 * _796)) + (_797 * _797)) / (_aimHighlightPosition.w * 5.0f));
            // [sem: _3__36__0__0__g_specularAO_sampleLod]
            _815 = __3__36__0__0__g_specularAO.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_788 * _627) + TEXCOORD.x), ((_788 * _628) + TEXCOORD.y)), 0.0f);
            _817 = ((_808 * _808) * _808) * _815.w;
            _818 = _817 * 5.0f;
            _819 = _815.w * _815.w;
            _825 = (((_819 * _819) * 49.96f) + 0.04f) * ((1.0f - saturate((sqrt(((_655 * _655) + (_656 * _656)) + (_657 * _657)) + -100.0f) * 0.01f)) * exp2(log2(frac(_651 - _654)) * 15.0f));
            _831 = _817 * 1.75f;
            _832 = _817 * 3.25f;
            _833 = _817 * 120.0f;
            _841 = ((1.0f - saturate(_833 + -3.0f)) * saturate(_833 + -2.0f)) * (0.35f - _831);
            _850 = ((0.65f - _832) * saturate(_833 + -2.5f)) * (1.0f - saturate(_833 + -4.0f));
            _859 = (saturate(_833 + -3.5f) * (1.0f - _818)) * (1.0f - saturate(_833 + -5.0f));
            _862 = saturate(_833 + -8.0f);  // [sem: expr_sat]
            _869 = 1.0f - _819;
            _873 = ((_819 * 0.35f) + (_825 * 0.2f)) + (((_841 + _831) - (_841 * _862)) * _869);
            _874 = ((_819 * 0.65f) + (_825 * 0.5f)) + (((_850 + _832) - (_850 * _862)) * _869);
            _875 = (_825 + _819) + (((_859 + _818) - (_859 * _862)) * _869);
            if (_604 == 7) {
              _881 = ((_isPhotosensitiveMode_isAllolwBlood & 1) != 0);
              _993 = select(_881, 0.015f, 0.007f);
              _994 = 0.0f;
              _995 = select(_881, 0.0f, 0.015f);
            } else {
              _885 = (int)(_604) + (int)(-105);
              if ((_604 == 107) || ((_604 == 26) || (((uint)((int)(_604) + (int)(-27)) < (uint)2) || ((uint)_885 < (uint)2)))) {
                _899 = _mainPosition.x - _viewPos.x;
                _900 = _mainPosition.y - _viewPos.y;
                _901 = _mainPosition.z - _viewPos.z;
                _929 = mad((_viewProjRelative[3].z), _901, mad((_viewProjRelative[3].y), _900, ((_viewProjRelative[3].x) * _899))) + (_viewProjRelative[3].w);
                _930 = (mad((_viewProjRelative[0].z), _901, mad((_viewProjRelative[0].y), _900, ((_viewProjRelative[0].x) * _899))) + (_viewProjRelative[0].w)) / _929;
                _934 = 0.5f - (((mad((_viewProjRelative[1].z), _901, mad((_viewProjRelative[1].y), _900, ((_viewProjRelative[1].x) * _899))) + (_viewProjRelative[1].w)) / _929) * 0.5f);
                _944 = ((_view[0].x) * 5.0f) + _899;
                _945 = ((_view[0].y) * 5.0f) + _900;
                _946 = ((_view[0].z) * 5.0f) + _901;
                _958 = mad((_viewProjRelative[3].z), _946, mad((_viewProjRelative[3].y), _945, (_944 * (_viewProjRelative[3].x)))) + (_viewProjRelative[3].w);
                _964 = (0.5f - (((mad((_viewProjRelative[1].z), _946, mad((_viewProjRelative[1].y), _945, (_944 * (_viewProjRelative[1].x)))) + (_viewProjRelative[1].w)) / _958) * 0.5f)) - _934;
                _966 = (_32 * 0.5f) * (((mad((_viewProjRelative[0].z), _946, mad((_viewProjRelative[0].y), _945, (_944 * (_viewProjRelative[0].x)))) + (_viewProjRelative[0].w)) / _958) - _930);
                _973 = TEXCOORD.y - _934;
                _974 = ((TEXCOORD.x + -0.5f) - (_930 * 0.5f)) * _32;
                _982 = 1.0f - saturate(sqrt((_973 * _973) + (_974 * _974)) / max(0.001f, sqrt((_964 * _964) + (_966 * _966))));
                _986 = (_982 * _982) * select(((uint)_885 < (uint)3), 0.1f, 0.015f);
                _993 = ((_986 * 0.35f) + _873);
                _994 = ((_986 * 0.65f) + _874);
                _995 = (_986 + _875);
              } else {
                _993 = _873;
                _994 = _874;
                _995 = _875;
              }
            }
          }
        }
      } else {
        _604 = (((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)((_bufferSizeAndInvSize.x * TEXCOORD.x) + -0.5f))), ((int)((uint)((_bufferSizeAndInvSize.y * TEXCOORD.y) + -0.5f))), 0)))).x) & 127;
        _607 = WaveReadLaneFirst(_materialIndex);
        _615 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_607 < (uint)170000), _607, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._glitchTex);
        _622 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_615 < (uint)65000), _615, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_95 * 0.1f), (_97 * 0.1f)));
        _627 = (_622.x * 2.0f) + -0.99607843f;
        _628 = (_622.y * 2.0f) + -0.99607843f;
        _643 = ((_627 + _95) - _viewPos.x) * 0.06f;
        _644 = ((_628 + _96) - _viewPos.y) * 0.06f;
        _645 = ((sqrt(saturate(1.0f - dot(float2(_627, _628), float2(_627, _628)))) + _97) - _viewPos.z) * 0.06f;
        _651 = sqrt(((_643 * _643) + (_644 * _644)) + (_645 * _645));
        _654 = _time.x * 0.3f;
        _655 = _95 - _viewPos.x;
        _656 = _96 - _viewPos.y;
        _657 = _97 - _viewPos.z;
        if ((uint)((int)(_604) + (int)(-52)) < (uint)16) {
          _668 = (uint)((_bufferSizeAndInvSize.x * TEXCOORD.x) + -0.5f);
          _669 = (uint)((_bufferSizeAndInvSize.y * TEXCOORD.y) + -0.5f);
          _671 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_668, _669, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
          _674 = __3__36__0__0__g_gbufferNormal.Load(int3(_668, _669, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
          _692 = (saturate(_674.x * 1.0009785f) * 2.0f) + -1.0f;
          _693 = (saturate(_674.y * 1.0009785f) * 2.0f) + -1.0f;
          _694 = (saturate(_674.z * 1.0009785f) * 2.0f) + -1.0f;
          _696 = rsqrt(dot(float3(_692, _693, _694), float3(_692, _693, _694)));  // [sem: invLength]
          _697 = _696 * _692;
          _698 = _696 * _693;
          _699 = _694 * _696;
          _702 = (((float)((uint)((uint)(((uint)((uint)(_671.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;
          _703 = (((float)((uint)((uint)(_671.w & 255)))) * 0.007843138f) + -1.0f;
          _706 = (_702 + _703) * 0.5f;
          _707 = (_702 - _703) * 0.5f;
          _711 = (1.0f - abs(_706)) - abs(_707);
          _713 = rsqrt(dot(float3(_706, _707, _711), float3(_706, _707, _711)));  // [sem: invLength]
          _714 = _713 * _706;
          _715 = _713 * _707;
          _716 = _713 * _711;
          _718 = select((_699 >= 0.0f), 1.0f, -1.0f);
          _721 = -0.0f - (1.0f / (_718 + _699));
          _722 = _698 * _721;
          _723 = _722 * _697;
          _724 = _718 * _697;
          _733 = mad(_716, _697, mad(_715, _723, ((((_724 * _697) * _721) + 1.0f) * _714)));
          _737 = mad(_716, _698, mad(_715, (_718 + (_722 * _698)), ((_714 * _718) * _723)));
          _741 = mad(_716, _699, mad(_715, (-0.0f - _698), (-0.0f - (_724 * _714))));
          _743 = rsqrt(dot(float3(_733, _737, _741), float3(_733, _737, _741)));  // [sem: invLength]
          _756 = 1.0f - saturate(dot(float3((_743 * _733), (_743 * _737), (_743 * _741)), float3((-0.0f - _viewDir.x), (-0.0f - _viewDir.y), (-0.0f - _viewDir.z))));
          _757 = _756 * _756;
          _993 = (_757 * 0.55f);
          _994 = (_757 * 0.84999996f);
          _995 = _757;
        } else {
          _788 = exp2(log2(saturate(1.0f - abs((frac((_651 + 0.5f) - _654) * 2.0f) + -1.0f))) * 30.0f) * 0.015f;
          _795 = _95 - _aimHighlightPosition.x;
          _796 = _96 - _aimHighlightPosition.y;
          _797 = _97 - _aimHighlightPosition.z;
          _808 = 1.0f - saturate(sqrt(((_795 * _795) + (_796 * _796)) + (_797 * _797)) / (_aimHighlightPosition.w * 5.0f));
          // [sem: _3__36__0__0__g_specularAO_sampleLod]
          _815 = __3__36__0__0__g_specularAO.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_788 * _627) + TEXCOORD.x), ((_788 * _628) + TEXCOORD.y)), 0.0f);
          _817 = ((_808 * _808) * _808) * _815.w;
          _818 = _817 * 5.0f;
          _819 = _815.w * _815.w;
          _825 = (((_819 * _819) * 49.96f) + 0.04f) * ((1.0f - saturate((sqrt(((_655 * _655) + (_656 * _656)) + (_657 * _657)) + -100.0f) * 0.01f)) * exp2(log2(frac(_651 - _654)) * 15.0f));
          _831 = _817 * 1.75f;
          _832 = _817 * 3.25f;
          _833 = _817 * 120.0f;
          _841 = ((1.0f - saturate(_833 + -3.0f)) * saturate(_833 + -2.0f)) * (0.35f - _831);
          _850 = ((0.65f - _832) * saturate(_833 + -2.5f)) * (1.0f - saturate(_833 + -4.0f));
          _859 = (saturate(_833 + -3.5f) * (1.0f - _818)) * (1.0f - saturate(_833 + -5.0f));
          _862 = saturate(_833 + -8.0f);  // [sem: expr_sat]
          _869 = 1.0f - _819;
          _873 = ((_819 * 0.35f) + (_825 * 0.2f)) + (((_841 + _831) - (_841 * _862)) * _869);
          _874 = ((_819 * 0.65f) + (_825 * 0.5f)) + (((_850 + _832) - (_850 * _862)) * _869);
          _875 = (_825 + _819) + (((_859 + _818) - (_859 * _862)) * _869);
          if (_604 == 7) {
            _881 = ((_isPhotosensitiveMode_isAllolwBlood & 1) != 0);
            _993 = select(_881, 0.015f, 0.007f);
            _994 = 0.0f;
            _995 = select(_881, 0.0f, 0.015f);
          } else {
            _885 = (int)(_604) + (int)(-105);
            if ((_604 == 107) || ((_604 == 26) || (((uint)((int)(_604) + (int)(-27)) < (uint)2) || ((uint)_885 < (uint)2)))) {
              _899 = _mainPosition.x - _viewPos.x;
              _900 = _mainPosition.y - _viewPos.y;
              _901 = _mainPosition.z - _viewPos.z;
              _929 = mad((_viewProjRelative[3].z), _901, mad((_viewProjRelative[3].y), _900, ((_viewProjRelative[3].x) * _899))) + (_viewProjRelative[3].w);
              _930 = (mad((_viewProjRelative[0].z), _901, mad((_viewProjRelative[0].y), _900, ((_viewProjRelative[0].x) * _899))) + (_viewProjRelative[0].w)) / _929;
              _934 = 0.5f - (((mad((_viewProjRelative[1].z), _901, mad((_viewProjRelative[1].y), _900, ((_viewProjRelative[1].x) * _899))) + (_viewProjRelative[1].w)) / _929) * 0.5f);
              _944 = ((_view[0].x) * 5.0f) + _899;
              _945 = ((_view[0].y) * 5.0f) + _900;
              _946 = ((_view[0].z) * 5.0f) + _901;
              _958 = mad((_viewProjRelative[3].z), _946, mad((_viewProjRelative[3].y), _945, (_944 * (_viewProjRelative[3].x)))) + (_viewProjRelative[3].w);
              _964 = (0.5f - (((mad((_viewProjRelative[1].z), _946, mad((_viewProjRelative[1].y), _945, (_944 * (_viewProjRelative[1].x)))) + (_viewProjRelative[1].w)) / _958) * 0.5f)) - _934;
              _966 = (_32 * 0.5f) * (((mad((_viewProjRelative[0].z), _946, mad((_viewProjRelative[0].y), _945, (_944 * (_viewProjRelative[0].x)))) + (_viewProjRelative[0].w)) / _958) - _930);
              _973 = TEXCOORD.y - _934;
              _974 = ((TEXCOORD.x + -0.5f) - (_930 * 0.5f)) * _32;
              _982 = 1.0f - saturate(sqrt((_973 * _973) + (_974 * _974)) / max(0.001f, sqrt((_964 * _964) + (_966 * _966))));
              _986 = (_982 * _982) * select(((uint)_885 < (uint)3), 0.1f, 0.015f);
              _993 = ((_986 * 0.35f) + _873);
              _994 = ((_986 * 0.65f) + _874);
              _995 = (_986 + _875);
            } else {
              _993 = _873;
              _994 = _874;
              _995 = _875;
            }
          }
        }
      }
      _998 = max(0.001f, _exposure0.x);
      _1002 = WaveReadLaneFirst(_materialIndex);
      _1010 = WaveReadLaneFirst(BindlessParameters_PostProcessAreaRestriction_CD[((int)((uint)((uint)(select(((uint)_1002 < (uint)170000), _1002, 0))) + (uint)(0)))].BindlessParameters_PostProcessAreaRestriction_CD._areaLockRatio);
      _1011 = _1010 * _230;
      _1022 = ((_1011 * ((_993 / _998) - _35.x)) + _35.x);
      _1023 = ((_1011 * ((_994 / _998) - _35.y)) + _35.y);
      _1024 = ((_1011 * ((_995 / _998) - _35.z)) + _35.z);
      _1025 = 1.0f;
    } else {
      _1022 = _35.x;
      _1023 = _35.y;
      _1024 = _35.z;
      _1025 = 0.0f;
    }
  } else {
    _1022 = _35.x;
    _1023 = _35.y;
    _1024 = _35.z;
    _1025 = 0.0f;
  }
  _1026 = (uint)(SV_Position.y);
  if (_etcParams.y == 1.0f) {
    _1039 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _1026, 0)))).x) & 127)))) + 0.5f);
  } else {
    _1039 = _1025;
  }
  _1042 = (_localToneMappingParams.w > 0.0f);
  if (_1042) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_1022, _1023, _1024));
    _1302 = _rndx_tonemapped_color.x;
    _1303 = _rndx_tonemapped_color.y;
    _1304 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    if (_etcParams.z == 0.0f) {
      _1310 = 1.0f - abs(_etcParams.w);
      _1314 = saturate(_etcParams.w);  // [sem: expr_sat]
      _1315 = (_1310 * _1302) + _1314;
      _1316 = (_1310 * _1303) + _1314;
      _1317 = (_1310 * _1304) + _1314;
      if (_colorGradingParams.w > 0.0f) {
        _1322 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
        _1339 = (((max(0.0f, (1.0f - _1315)) - _1315) * _1322) + _1315);
        _1340 = (((max(0.0f, (1.0f - _1316)) - _1316) * _1322) + _1316);
        _1341 = (((max(0.0f, (1.0f - _1317)) - _1317) * _1322) + _1317);
      } else {
        _1339 = _1315;
        _1340 = _1316;
        _1341 = _1317;
      }
      _1347 = _userImageAdjust.y + 1.0f;
      _1351 = _userImageAdjust.x + 0.5f;
      _1352 = ((_1339 + -0.5f) * _1347) + _1351;
      _1353 = ((_1340 + -0.5f) * _1347) + _1351;
      _1354 = ((_1341 + -0.5f) * _1347) + _1351;
      _1384 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1395 = exp2(log2(saturate(mad(_colorBlind0.z, _1354, mad(_colorBlind0.y, _1353, (_colorBlind0.x * _1352))))) * _1384);
      _1396 = exp2(log2(saturate(mad(_colorBlind1.z, _1354, mad(_colorBlind1.y, _1353, (_colorBlind1.x * _1352))))) * _1384);
      _1397 = exp2(log2(saturate(mad(_colorBlind2.z, _1354, mad(_colorBlind2.y, _1353, (_colorBlind2.x * _1352))))) * _1384);
    } else {
      _1395 = _1302;
      _1396 = _1303;
      _1397 = _1304;
    }
  } else {
    _1395 = _1022;
    _1396 = _1023;
    _1397 = _1024;
  }
  if (_etcParams.y > 1.0f) {
    _1406 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _1407 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_etcParams.y + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _1411 = saturate(1.0f - (dot(float2(_1406, _1407), float2(_1406, _1407)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _1416 = (_1411 * _1395);
    _1417 = (_1411 * _1396);
    _1418 = (_1411 * _1397);
  } else {
    _1416 = _1395;
    _1417 = _1396;
    _1418 = _1397;
  }
  if (_1042 && (_etcParams.z > 0.0f)) {
    _1448 = select((_1416 <= 0.0031308f), (_1416 * 12.92f), (((pow(_1416, 0.41666666f)) * 1.055f) + -0.055f));
    _1449 = select((_1417 <= 0.0031308f), (_1417 * 12.92f), (((pow(_1417, 0.41666666f)) * 1.055f) + -0.055f));
    _1450 = select((_1418 <= 0.0031308f), (_1418 * 12.92f), (((pow(_1418, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1448 = _1416;
    _1449 = _1417;
    _1450 = _1418;
  }
  if (!(!(_etcParams.y >= 1.0f))) {
    _1455 = (float)((uint)((uint)(_1026)));
    if (!(_1455 < _viewDir.w)) {
      if (!(_1455 >= (_screenSizeAndInvSize.y - _viewDir.w))) {
        _1464 = _1448;
        _1465 = _1449;
        _1466 = _1450;
      } else {
        _1464 = 0.0f;
        _1465 = 0.0f;
        _1466 = 0.0f;
      }
    } else {
      _1464 = 0.0f;
      _1465 = 0.0f;
      _1466 = 0.0f;
    }
  } else {
    _1464 = _1448;
    _1465 = _1449;
    _1466 = _1450;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 1.13.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when _etcParams.z == 0 and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_1464, _1465, _1466), _sunDirection.y, _moonDirection.y);
    _1464 = _rndx_final_color.x;
    _1465 = _rndx_final_color.y;
    _1466 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _1464;
  SV_Target.y = _1465;
  SV_Target.z = _1466;
  SV_Target.w = _1039;
  return SV_Target;
}
