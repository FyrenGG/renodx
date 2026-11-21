struct PostProcessHousing_CDStruct {
  float _housingPreviewRatio;
  uint _housingValidColor;
  uint _housingInvalidColor;
  float3 _housingCollisionBBoxMin;
  float3 _housingCollisionBBoxMax;
  float3 _housingCollisionPivot;
  float _housingCollisionYaw;
};


Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t79, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t17, space36);

Texture2D<float4> __3__36__0__0__g_gbufferNormal : register(t56, space36);

Texture2D<uint> __3__36__0__0__g_CustomRenderPassValue : register(t50, space36);

Texture2D<float4> __3__36__0__0__g_CustomRenderPassDepth : register(t35, space36);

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
  float _264;
  float _266;
  float _267;
  float _268;
  float _269;
  float _271;
  float _272;
  float _273;
  float _274;
  float _276;
  float _277;
  float _278;
  float _279;
  float _281;
  float _282;
  float _283;
  float _284;
  float _286;
  float _287;
  float _288;
  float _289;
  float _295;
  float _303;
  float _305;
  float _307;
  float _310;
  float _311;
  float _319;
  float _325;
  float _345;
  float _346;
  bool _381;
  float _447;
  float _484;
  float _485;
  int _486;
  float _576;
  float _752;
  float _753;
  float _754;
  float _755;
  float _756;
  float _757;
  float _799;
  float _1004;
  float _1005;
  float _1006;
  float _1099;
  float _1100;
  float _1101;
  float _1155;
  float _1156;
  float _1157;
  float _1173;
  float _1174;
  float _1175;
  float _1205;
  float _1206;
  float _1207;
  float _1221;
  float _1222;
  float _1223;
  float _330;
  int _331;
  float _338;
  float _339;
  int _347;
  float _354;
  float _355;
  float _356;
  float _357;
  float _358;
  float _359;
  float _360;
  float _366;
  float _368;
  float _401;
  float _402;
  float _407;
  float _408;
  float _409;
  float _411;
  float _414;
  float _416;
  float _420;
  float _421;
  float _422;
  float _423;
  int _435;
  float _442;
  float _443;
  float _449;
  float _450;
  float _451;
  float _452;
  float _460;
  float _461;
  float _462;
  float _463;
  float _464;
  float _465;
  float _476;
  float _477;
  float _491;
  float _492;
  uint2 _494;
  int _513;
  int _516;
  float _523;
  float _524;
  float _525;
  float _526;
  float _527;
  float _528;
  float _530;
  float _531;
  float _540;
  float _542;
  float _543;
  float _545;
  float _546;
  float _548;
  float _549;
  float _551;
  float _552;
  float _554;
  float _555;
  int _568;
  float _572;
  float _574;
  int _577;
  float _584;
  float _585;
  float _586;
  float _587;
  float _588;
  float _589;
  float _591;
  float _592;
  float _600;
  float _602;
  float _603;
  float _605;
  float _606;
  float _608;
  float _609;
  float _611;
  float _612;
  uint2 _624;
  int _643;
  float _652;
  float _660;
  float _661;
  float _662;
  float _663;
  float _664;
  float _671;
  float _672;
  float _673;
  float _677;
  int _688;
  float _692;
  float _693;
  float _694;
  float _695;
  float _696;
  float _703;
  float _704;
  float _705;
  float _709;
  int _720;
  float _724;
  float _725;
  float _726;
  float _727;
  float _728;
  float _735;
  float _736;
  float _737;
  float _741;
  int _758;
  float _765;
  float _766;
  int _768;
  float _775;
  float _776;
  float _779;
  float _781;
  float _783;
  float _785;
  uint _786;
  float _788;
  float _801;
  bool _802;
  float _805;
  float _807;
  float _808;
  float _831;
  float _832;
  float _833;
  float _835;
  float _836;
  float _837;
  float _839;
  float _840;
  float _841;
  float _857;
  float _858;
  float _859;
  float _860;
  float _861;
  float _868;
  float _869;
  float _870;
  float _889;
  float _890;
  float _891;
  float _892;
  float _893;
  float _894;
  float _895;
  float _896;
  float _897;
  float _943;
  float _944;
  float _945;
  float _946;
  float _947;
  float _948;
  float _949;
  float _951;
  int _953;
  float _957;
  float _966;
  float _967;
  float _968;
  float _969;
  float _975;
  float _978;
  float _985;
  float _986;
  float _987;
  float _1016;
  float _1041;
  float _1042;
  float _1043;
  float _1062;
  float _1063;
  float _1064;
  float _1065;
  float _1068;
  float _1070;
  float _1074;
  float _1075;
  float _1076;
  float _1077;
  float _1079;
  float _1082;
  float _1102;
  float _1103;
  float _1107;
  float _1111;
  float _1112;
  float _1113;
  float _1114;
  float _1116;
  float _1117;
  float _1118;
  float _1120;
  float _1121;
  float _1122;
  float _1124;
  float _1125;
  float _1126;
  float _1139;
  float _1144;
  float _1163;
  float _1164;
  float _1168;
  float _1176;
  float _1211;
  float _1212;
  float _1216;
  float _1233;
  float _1234;
  float _1235;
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
  _260 = _time.x;
  _264 = (sin(_260 * 3.1415927f) * 0.3f) + 0.70000005f;
  _266 = (TEXCOORD.x * 2.0f) + -1.0f;
  _267 = TEXCOORD.y * 2.0f;
  _268 = 1.0f - _267;
  _269 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
  _271 = _invViewProj[0].x;
  _272 = _invViewProj[1].x;
  _273 = _invViewProj[2].x;
  _274 = _invViewProj[3].x;
  _276 = _invViewProj[0].y;
  _277 = _invViewProj[1].y;
  _278 = _invViewProj[2].y;
  _279 = _invViewProj[3].y;
  _281 = _invViewProj[0].z;
  _282 = _invViewProj[1].z;
  _283 = _invViewProj[2].z;
  _284 = _invViewProj[3].z;
  _286 = _invViewProj[0].w;
  _287 = _invViewProj[1].w;
  _288 = _invViewProj[2].w;
  _289 = _invViewProj[3].w;
  _295 = mad(_277, _268, (_272 * _266));
  _303 = mad(_279, _268, (_274 * _266));
  _305 = mad(_284, _269, _303) + _289;
  _307 = (mad(_282, _269, _295) + _287) / _305;
  _310 = _customRenderPassSizeInvSize.x;
  _311 = _customRenderPassSizeInvSize.y;
  _319 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_310 * TEXCOORD.x)), ((int)(_311 * TEXCOORD.y)), 0)))).x));
  _325 = ((mad(_282, _319, _295) + _287) / (mad(_284, _319, _303) + _289)) - _109;
  if (_325 > -0.05f) {
    _330 = saturate((_325 + 0.05f) * 10.0f);  // [sem: expr_sat]
    _331 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessHousing_CD_load]
    _338 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_331 < (uint)170000), _331, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio;
    _339 = WaveReadLaneFirst(_338);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
    _345 = ((((_170 * 0.1f) * _264) * _330) * _339);
    _346 = _330;
  } else {
    _345 = 0.0f;
    _346 = _325;
  }
  _347 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _354 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_347 < (uint)170000), _347, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionYaw;
  _355 = WaveReadLaneFirst(_354);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _356 = _355 * 0.017453292f;
  _357 = sin(_356);
  _358 = cos(_356);
  _359 = ((mad(_281, _269, mad(_276, _268, (_271 * _266))) + _286) / _305) - _108;
  _360 = ((mad(_283, _269, mad(_278, _268, (_273 * _266))) + _288) / _305) - _110;
  _366 = ((_358 * _359) - (_357 * _360)) + _108;
  _368 = ((_357 * _359) + _110) + (_358 * _360);
  if (and((_307 < _96), and((_366 < _95), (_366 > _82)))) {
    _381 = and((_368 > _84), and((_307 > _83), (_368 < _97)));
  } else {
    _381 = false;
  }
  if (_381) {
    _401 = saturate((1.0f - abs(_95 - _82)) + (abs(_366 - ((_95 + _82) * 0.5f)) * 2.0f));  // [sem: expr_sat]
    _402 = saturate((1.0f - abs(_97 - _84)) + (abs(_368 - ((_97 + _84) * 0.5f)) * 2.0f));  // [sem: expr_sat]
    _407 = -0.0f - _356;
    _408 = sin(_407);
    _409 = cos(_407);
    _411 = rsqrt(dot(float3(_409, 0.0f, _408), float3(_409, 0.0f, _408)));  // [sem: invLength]
    _414 = -0.0f - _408;
    _416 = rsqrt(dot(float3(_414, 0.0f, _409), float3(_414, 0.0f, _409)));  // [sem: invLength]
    _420 = rsqrt(dot(float3(_158, _159, _160), float3(_158, _159, _160)));  // [sem: invLength]
    _421 = _420 * _158;
    _422 = _420 * _159;
    _423 = _420 * _160;
    _435 = WaveReadLaneFirst(_26);
    // [sem: bindlessParameters_PostProcessHousing_CD_load]
    _442 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_435 < (uint)170000), _435, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio;
    _443 = WaveReadLaneFirst(_442);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
    _447 = ((max((((_401 * _401) * _401) * select((abs(dot(float3(_421, _422, _423), float3((_411 * _409), 0.0f, (_411 * _408)))) < 0.97f), 1.0f, 0.0f)), (((_402 * _402) * _402) * select((abs(dot(float3(_421, _422, _423), float3((_416 * _414), 0.0f, (_416 * _409)))) < 0.97f), 1.0f, 0.0f))) * _170) * _443);
  } else {
    _447 = 0.0f;
  }
  _449 = _housingPreviewState;
  _450 = select(((_226 * 0.003921569f) < 0.04045f), (_226 * 0.000303527f), exp2(log2((_226 * 0.003717127f) + 0.052132703f) * 2.4f)) - _212;
  _451 = select(((_229 * 0.003921569f) < 0.04045f), (_229 * 0.000303527f), exp2(log2((_229 * 0.003717127f) + 0.052132703f) * 2.4f)) - _213;
  _452 = select(((_231 * 0.003921569f) < 0.04045f), (_231 * 0.000303527f), exp2(log2((_231 * 0.003717127f) + 0.052132703f) * 2.4f)) - _214;
  _460 = _exposure0.x;
  _461 = max(0.001f, _460);
  _462 = ((_449 * _450) + _212) / _461;
  _463 = ((_449 * _451) + _213) / _461;
  _464 = ((_449 * _452) + _214) / _461;
  _465 = saturate(_447);  // [sem: _447_sat]
  _476 = _screenSizeAndInvSize.z;
  _477 = _screenSizeAndInvSize.w;
  _484 = -1.0f;
  _485 = 1.0f;
  _486 = 0;
  while(true) {
    _491 = saturate((_485 * _476) + TEXCOORD.x);  // [sem: expr_sat]
    _492 = saturate((_484 * _477) + TEXCOORD.y);  // [sem: expr_sat]
    __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_494.x, _494.y);
    _513 = _renderPassHousing;
    bool __branch_chain_483;
    if (!(((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_494.x))))))) + 0.5f) * _491)), ((int)((((float)((int)((int)((float)((int)((int)(_494.y))))))) + 0.5f) * _492)), 0)))).x) & 255) == _513)) {
      __branch_chain_483 = true;
    } else {
      _516 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessHousing_CD_load]
      _523 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_516 < (uint)170000), _516, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x;
      // [sem: bindlessParameters_PostProcessHousing_CD_load]
      _524 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_516 < (uint)170000), _516, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y;
      // [sem: bindlessParameters_PostProcessHousing_CD_load]
      _525 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_516 < (uint)170000), _516, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z;
      _526 = WaveReadLaneFirst(_523);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
      _527 = WaveReadLaneFirst(_524);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
      _528 = WaveReadLaneFirst(_525);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
      _530 = _customRenderPassSizeInvSize.x;
      _531 = _customRenderPassSizeInvSize.y;
      _540 = (_491 * 2.0f) + -1.0f;
      _542 = 1.0f - (_492 * 2.0f);
      _543 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_530 * _491)), ((int)(_531 * _492)), 0)))).x));
      _545 = _invViewProj[1].x;
      _546 = _invViewProj[3].x;
      _548 = _invViewProj[1].y;
      _549 = _invViewProj[3].y;
      _551 = _invViewProj[1].z;
      _552 = _invViewProj[3].z;
      _554 = _invViewProj[1].w;
      _555 = _invViewProj[3].w;
      if (!((((mad(_551, _543, mad(_548, _542, (_545 * _540))) + _554) / (mad(_552, _543, mad(_549, _542, (_546 * _540))) + _555)) - _527) >= -0.05f)) {
        __branch_chain_483 = true;
      } else {
        _576 = 1.0f;
        __branch_chain_483 = false;
      }
    }
    if (__branch_chain_483) {
      _568 = (int)(_486) + (int)(1);
      if ((int)_568 < (int)4) {
        _572 = _global_0[min((uint)(_568), 3u)];
        _574 = _global_1[min((uint)(_568), 3u)];
        _484 = _574;
        _485 = _572;
        _486 = _568;
        continue;
      } else {
        _576 = 0.0f;
      }
    }
    break;
    break;
  }
  _577 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _584 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_577 < (uint)170000), _577, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _585 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_577 < (uint)170000), _577, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y;
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _586 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_577 < (uint)170000), _577, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z;
  _587 = WaveReadLaneFirst(_584);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _588 = WaveReadLaneFirst(_585);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _589 = WaveReadLaneFirst(_586);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _591 = _customRenderPassSizeInvSize.x;
  _592 = _customRenderPassSizeInvSize.y;
  _600 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_591 * TEXCOORD.x)), ((int)(_592 * TEXCOORD.y)), 0)))).x));
  _602 = _invViewProj[1].x;
  _603 = _invViewProj[3].x;
  _605 = _invViewProj[1].y;
  _606 = _invViewProj[3].y;
  _608 = _invViewProj[1].z;
  _609 = _invViewProj[3].z;
  _611 = _invViewProj[1].w;
  _612 = _invViewProj[3].w;
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_624.x, _624.y);
  _643 = _renderPassHousing;
  if (_129 == _643) {
    _652 = _housingPreviewState;
    _660 = _exposure0.x;
    _661 = max(0.001f, _660);
    _662 = ((_652 * _450) + _212) / _661;
    _663 = ((_652 * _451) + _213) / _661;
    _664 = ((_652 * _452) + _214) / _661;
    _671 = ((_662 - _69) * _345) + _69;
    _672 = ((_663 - _70) * _345) + _70;
    _673 = ((_664 - _71) * _345) + _71;
    _677 = _447 * select(((1.0f - _346) < 0.001f), 0.0f, 1.0f);
    _752 = _662;
    _753 = _663;
    _754 = _664;
    _755 = (lerp(_671, _662, _677));  // [sem: blended]
    _756 = (lerp(_672, _663, _677));  // [sem: blended]
    _757 = (lerp(_673, _664, _677));  // [sem: blended]
  } else {
    _688 = _renderPassHousingSelected;
    if (_129 == _688) {
      _692 = _exposure0.x;
      _693 = max(0.001f, _692);
      _694 = _212 / _693;
      _695 = _213 / _693;
      _696 = _214 / _693;
      _703 = ((_694 - _69) * _345) + _69;
      _704 = ((_695 - _70) * _345) + _70;
      _705 = ((_696 - _71) * _345) + _71;
      _709 = _447 * select(((1.0f - _346) < 0.001f), 0.0f, 1.0f);
      _752 = _694;
      _753 = _695;
      _754 = _696;
      _755 = (lerp(_703, _694, _709));  // [sem: blended]
      _756 = (lerp(_704, _695, _709));  // [sem: blended]
      _757 = (lerp(_705, _696, _709));  // [sem: blended]
    } else {
      _720 = _renderPassHousingHover;
      if (_129 == _720) {
        _724 = _exposure0.x;
        _725 = max(0.001f, _724);
        _726 = _212 / _725;
        _727 = _213 / _725;
        _728 = _214 / _725;
        _735 = ((_726 - _69) * _345) + _69;
        _736 = ((_727 - _70) * _345) + _70;
        _737 = ((_728 - _71) * _345) + _71;
        _741 = _447 * select(((1.0f - _346) < 0.001f), 0.0f, 1.0f);
        _752 = _726;
        _753 = _727;
        _754 = _728;
        _755 = (lerp(_735, _726, _741));  // [sem: blended]
        _756 = (lerp(_736, _727, _741));  // [sem: blended]
        _757 = (lerp(_737, _728, _741));  // [sem: blended]
      } else {
        _752 = _462;
        _753 = _463;
        _754 = _464;
        _755 = ((_465 * (_462 - _69)) + _69);  // [sem: blended]
        _756 = ((_465 * (_463 - _70)) + _70);  // [sem: blended]
        _757 = ((_465 * (_464 - _71)) + _71);  // [sem: blended]
      }
    }
  }
  _758 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _765 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_758 < (uint)170000), _758, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio;
  _766 = WaveReadLaneFirst(_765);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _768 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessHousing_CD_load]
  _775 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_768 < (uint)170000), _768, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio;
  _776 = WaveReadLaneFirst(_775);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
  _779 = ((((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y)))).w) * 0.4f) * _776) + (_766 * (_576 - select(and(((((mad(_608, _600, mad(_605, _268, (_602 * _266))) + _611) / (mad(_609, _600, mad(_606, _268, (_603 * _266))) + _612)) - _588) >= -0.05f), (((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_624.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_624.y))))))) + 0.5f) * TEXCOORD.y)), 0)))).x) & 255) == _643)), 1.0f, 0.0f)))) * _264;
  _781 = (_779 * _752) + _755;
  _783 = (_779 * _753) + _756;
  _785 = (_779 * _754) + _757;
  _786 = (uint)(SV_Position.y);
  _788 = _etcParams.y;
  if (_788 == 1.0f) {
    _799 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _786, 0)))).x) & 127)))) + 0.5f);
  } else {
    _799 = 1.0f;
  }
  _801 = _localToneMappingParams.w;
  _802 = (_801 > 0.0f);
  if (_802) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_781, _783, _785));
    _1062 = _rndx_tonemapped_color.x;
    _1063 = _rndx_tonemapped_color.y;
    _1064 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _1065 = _etcParams.z;
    if (_1065 == 0.0f) {
      _1068 = _etcParams.w;
      _1070 = 1.0f - abs(_1068);
      _1074 = saturate(_1068);  // [sem: _1068_sat]
      _1075 = (_1070 * _1062) + _1074;
      _1076 = (_1070 * _1063) + _1074;
      _1077 = (_1070 * _1064) + _1074;
      _1079 = _colorGradingParams.w;
      if (_1079 > 0.0f) {
        _1082 = saturate(_1079);  // [sem: _1079_sat]
        _1099 = (((max(0.0f, (1.0f - _1075)) - _1075) * _1082) + _1075);
        _1100 = (((max(0.0f, (1.0f - _1076)) - _1076) * _1082) + _1076);
        _1101 = (((max(0.0f, (1.0f - _1077)) - _1077) * _1082) + _1077);
      } else {
        _1099 = _1075;
        _1100 = _1076;
        _1101 = _1077;
      }
      _1102 = _userImageAdjust.x;
      _1103 = _userImageAdjust.y;
      _1107 = _1103 + 1.0f;
      _1111 = _1102 + 0.5f;
      _1112 = ((_1099 + -0.5f) * _1107) + _1111;
      _1113 = ((_1100 + -0.5f) * _1107) + _1111;
      _1114 = ((_1101 + -0.5f) * _1107) + _1111;
      _1116 = _colorBlind0.x;
      _1117 = _colorBlind0.y;
      _1118 = _colorBlind0.z;
      _1120 = _colorBlind1.x;
      _1121 = _colorBlind1.y;
      _1122 = _colorBlind1.z;
      _1124 = _colorBlind2.x;
      _1125 = _colorBlind2.y;
      _1126 = _colorBlind2.z;
      _1139 = _userImageAdjust.w;
      _1144 = 2.2f / ((min(max(_1139, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1155 = exp2(log2(saturate(mad(_1118, _1114, mad(_1117, _1113, (_1116 * _1112))))) * _1144);
      _1156 = exp2(log2(saturate(mad(_1122, _1114, mad(_1121, _1113, (_1120 * _1112))))) * _1144);
      _1157 = exp2(log2(saturate(mad(_1126, _1114, mad(_1125, _1113, (_1124 * _1112))))) * _1144);
    } else {
      _1155 = _1062;
      _1156 = _1063;
      _1157 = _1064;
    }
  } else {
    _1155 = _781;
    _1156 = _783;
    _1157 = _785;
  }
  if (_788 > 1.0f) {
    _1163 = abs(_266);
    _1164 = abs(_267 + -1.0f);
    _1168 = saturate(1.0f - (dot(float2(_1163, _1164), float2(_1163, _1164)) * saturate(_788 + -1.0f)));  // [sem: expr_sat]
    _1173 = (_1168 * _1155);
    _1174 = (_1168 * _1156);
    _1175 = (_1168 * _1157);
  } else {
    _1173 = _1155;
    _1174 = _1156;
    _1175 = _1157;
  }
  _1176 = _etcParams.z;
  if (and(_802, (_1176 > 0.0f))) {
    _1205 = select((_1173 <= 0.0031308f), (_1173 * 12.92f), (((pow(_1173, 0.41666666f)) * 1.055f) + -0.055f));
    _1206 = select((_1174 <= 0.0031308f), (_1174 * 12.92f), (((pow(_1174, 0.41666666f)) * 1.055f) + -0.055f));
    _1207 = select((_1175 <= 0.0031308f), (_1175 * 12.92f), (((pow(_1175, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1205 = _1173;
    _1206 = _1174;
    _1207 = _1175;
  }
  if (!(!(_788 >= 1.0f))) {
    _1211 = _viewDir.w;
    _1212 = (float)((uint)((uint)(_786)));
    if (!(_1212 < _1211)) {
      _1216 = _screenSizeAndInvSize.y;
      if (!(_1212 >= (_1216 - _1211))) {
        _1221 = _1205;
        _1222 = _1206;
        _1223 = _1207;
      } else {
        _1221 = 0.0f;
        _1222 = 0.0f;
        _1223 = 0.0f;
      }
    } else {
      _1221 = 0.0f;
      _1222 = 0.0f;
      _1223 = 0.0f;
    }
  } else {
    _1221 = _1205;
    _1222 = _1206;
    _1223 = _1207;
  }
  _1233 = exp2(log2(_1221 * 0.0001f) * 0.15930176f);
  _1234 = exp2(log2(_1222 * 0.0001f) * 0.15930176f);
  _1235 = exp2(log2(_1223 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_1233 * 18.6875f) + 1.0f)) * ((_1233 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_1234 * 18.6875f) + 1.0f)) * ((_1234 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_1235 * 18.6875f) + 1.0f)) * ((_1235 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _799;
  return SV_Target;
}
