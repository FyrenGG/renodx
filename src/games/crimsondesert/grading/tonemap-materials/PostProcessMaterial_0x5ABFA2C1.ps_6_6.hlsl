struct PostProcessHousing_CDStruct {
  float _housingPreviewRatio;
  uint _housingValidColor;
  uint _housingInvalidColor;
  float3 _housingCollisionBBoxMin;
  float3 _housingCollisionBBoxMax;
  float3 _housingCollisionPivot;
  float _housingCollisionYaw;
};


Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t63, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t12, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t22, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t18, space36);

Texture2D<uint4> __3__36__0__0__g_gbufferBaseColor : register(t36, space36);

Texture2D<float4> __3__36__0__0__g_gbufferNormal : register(t69, space36);

Texture2D<uint> __3__36__0__0__g_CustomRenderPassValue : register(t70, space36);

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
  float2 _sceneConstantDummy : packoffset(c172.z);
};

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Reuses this shader's native SceneConstantBuffer time field, imports the shared tonemap declarations consumed by the material grading path, and begins suppressing the duplicate native exposure declaration.
#define RENODX_TONEMAP_EXTERNAL_SCENE_CONSTANT_BUFFER 1
#define RENODX_TONEMAP_SCENE_TIME_W _time.w
#include "../tonemap.hlsli"
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b31, space35) {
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
  float _hpPercentage : packoffset(c003.w);
  uint _skinnedMeshNoiseTexture : packoffset(c004.x);
  float _highLightForVision : packoffset(c004.y);
  float _highLightForVisionRemoteCatch : packoffset(c004.z);
  float _characterHighlight : packoffset(c004.w);
  uint _specialModeType : packoffset(c005.x);
  float _visionRadius : packoffset(c005.y);
  float _interactionTime : packoffset(c005.z);
  float3 _questGuideWorldPosition : packoffset(c006.x);
  float3 _detectModeUp : packoffset(c007.x);
  float3 _detectModeLook : packoffset(c008.x);
  float3 _detectModePosition : packoffset(c009.x);
  float2 _detectModeLightProfileOffset : packoffset(c010.x);
  uint _detectModeLightProfileIndex : packoffset(c010.z);
  float _detectModeAngle : packoffset(c010.w);
  float _detectModeRadius : packoffset(c011.x);
  uint _useHatMode : packoffset(c011.y);
  uint4 _oreVeinBitMask : packoffset(c012.x);
  uint _oreVeinDissolveIndex : packoffset(c013.x);
  float _oreVeinDissolveRatio : packoffset(c013.y);
  float _hideStateRatio : packoffset(c013.z);
  float3 _hazardAlertPosition : packoffset(c014.x);
  float _wantedRegionRatio : packoffset(c014.w);
  float _wantedRegionOpacity : packoffset(c015.x);
  float _wantedRegionRadius : packoffset(c015.y);
  float3 _wantedRegionPosition : packoffset(c016.x);
  float _elementActivateDuration : packoffset(c016.w);
  float _temperatureWarning : packoffset(c017.x);
  float _electrocutionWarning : packoffset(c017.y);
  float _fleeCount : packoffset(c017.z);
  float _followLearning : packoffset(c017.w);
  float4 _enemyAlert1 : packoffset(c018.x);
  float4 _enemyAlert2 : packoffset(c019.x);
  float _pullingEffectAttractionOffRadius : packoffset(c020.x);
  float _pullingEffectPushFromCharacter : packoffset(c020.y);
  float _pullingEffectPushScale : packoffset(c020.z);
  float _pullingEffectAttractionScale : packoffset(c020.w);
  float _pullingEffectExternalScale : packoffset(c021.x);
  float _pullingEffectVectorFieldScale : packoffset(c021.y);
  float _pullingEffectHeightOffset : packoffset(c021.z);
  float _housingPreviewState : packoffset(c021.w);
  float _customEffectOpacity : packoffset(c022.x);
  uint _renderPassInteraction : packoffset(c022.y);
  uint _renderPassSelfPlayer : packoffset(c022.z);
  uint _renderPassEnemy : packoffset(c022.w);
  uint _renderPassTargetFocus : packoffset(c023.x);
  uint _renderPassLearning : packoffset(c023.y);
  uint _renderPassTest : packoffset(c023.z);
  uint _enableChromaticAberration : packoffset(c023.w);
  uint _renderPassDetectObjective : packoffset(c024.x);
  uint _renderPassDetectItem : packoffset(c024.y);
  uint _renderPassDetectGimmick : packoffset(c024.z);
  uint _renderPassDetectRemoteCatch : packoffset(c024.w);
  uint _renderPassDetectPickedRemoteCatch : packoffset(c025.x);
  uint _renderPassDetectLift : packoffset(c025.y);
  uint _renderPassKnowledgeNPC : packoffset(c025.z);
  uint _renderPassKnowledgeGain : packoffset(c025.w);
  uint _renderPassAnamorphicMural : packoffset(c026.x);
  uint _renderPassMemoryBackground : packoffset(c026.y);
  uint _renderPassMemory : packoffset(c026.z);
  uint _renderPassEnemyBoss : packoffset(c026.w);
  uint _renderPassAimHighlight : packoffset(c027.x);
  float4 _aimHighlightPosition : packoffset(c028.x);
  uint _renderPassNPCGhost : packoffset(c029.x);
  uint _renderPassHousing : packoffset(c029.y);
  uint _renderPassHousingHover : packoffset(c029.z);
  uint _renderPassHousingSelected : packoffset(c029.w);
  uint _characterMeshEffectType : packoffset(c030.x);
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

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  float4 _32;
  uint2 _37;
  uint _52;
  int _54;
  float _62;
  float _63;
  float _65;
  float _66;
  float _67;
  float _78;
  float _79;
  bool _491;
  float _558;
  float _701;
  float _702;
  float _703;
  float _717;
  float _922;
  float _923;
  float _924;
  float _1017;
  float _1018;
  float _1019;
  float _1073;
  float _1074;
  float _1075;
  float _1094;
  float _1095;
  float _1096;
  float _1126;
  float _1127;
  float _1128;
  float _1142;
  float _1143;
  float _1144;
  float _81;
  float _82;
  float _83;
  float _84;
  float _86;
  uint _97;
  uint _98;
  uint4 _100;
  float4 _103;
  float _121;
  float _122;
  float _123;
  float _125;
  float _126;
  float _127;
  float _128;
  float _131;
  float _132;
  float _135;
  float _136;
  float _140;
  float _142;
  float _143;
  float _144;
  float _145;
  float _147;
  float _150;
  float _151;
  float _152;
  float _153;
  float _162;
  float _166;
  float _170;
  float _172;
  float _173;
  float _174;
  float _175;
  float _194;
  int _195;
  int _203;
  float _206;
  float _209;
  float _211;
  float _236;
  float _237;
  float _238;
  int _239;
  int _247;
  float _250;
  float _253;
  float _255;
  float _280;
  float _281;
  float _282;
  float _288;
  int _289;
  float _297;
  float _300;
  float _318;
  float _322;
  float _338;
  float _342;
  float _358;
  float _363;
  float _375;
  float _377;
  float _378;
  float _414;
  float _416;
  int _418;
  float _428;
  float _429;
  float _430;
  int _431;
  float _441;
  float _442;
  float _443;
  int _444;
  float _454;
  float _455;
  float _456;
  int _457;
  float _465;
  float _466;
  float _467;
  float _468;
  float _469;
  float _470;
  float _476;
  float _478;
  float _511;
  float _512;
  float _517;
  float _518;
  float _519;
  float _521;
  float _524;
  float _526;
  float _530;
  float _531;
  float _532;
  float _533;
  int _546;
  float _554;
  float _572;
  float _573;
  float _574;
  float _575;
  float _576;
  int _588;
  float _596;
  float _625;
  float _626;
  float _627;
  uint2 _631;
  float _640;
  float _641;
  int _644;
  int _645;
  int _653;
  int _654;
  int _679;
  float _687;
  float _690;
  uint _704;
  bool _720;
  float _726;
  float _775;
  float _776;
  float _777;
  float _779;
  float _786;
  float _787;
  float _788;
  float _807;
  float _808;
  float _809;
  float _810;
  float _811;
  float _812;
  float _813;
  float _814;
  float _815;
  float _861;
  float _862;
  float _863;
  float _864;
  float _865;
  float _866;
  float _867;
  float _884;
  float _885;
  float _886;
  float _887;
  float _893;
  float _896;
  float _903;
  float _904;
  float _905;
  float _934;
  float _959;
  float _960;
  float _961;
  float _980;
  float _981;
  float _982;
  float _988;
  float _992;
  float _993;
  float _994;
  float _995;
  float _1000;
  float _1025;
  float _1029;
  float _1030;
  float _1031;
  float _1032;
  float _1062;
  float _1084;
  float _1085;
  float _1089;
  float _1133;
  _32 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_37.x, _37.y);
  // [sem: _3__36__0__0__g_CustomRenderPassValue_load]
  _52 = __3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_37.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_37.y))))))) + 0.5f) * TEXCOORD.y)), 0));
  _54 = _52.x & 255;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _62 = (((float)((uint)((uint)((uint)((uint)(_52.x)) >> 20)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _63 = (((float)((uint)((uint)(((uint)((uint)(_52.x)) >> 8) & 4095)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _65 = 1.0f - abs(_62);
  _66 = abs(_63);
  _67 = _65 - _66;
  if (!(_67 >= 0.0f)) {
    _78 = (select((_62 >= 0.0f), 1.0f, -1.0f) * (1.0f - _66));
    _79 = (select((_63 >= 0.0f), 1.0f, -1.0f) * _65);
  } else {
    _78 = _62;
    _79 = _63;
  }
  _81 = rsqrt(dot(float3(_78, _79, _67), float3(_78, _79, _67)));  // [sem: invLength]
  _82 = _81 * _78;
  _83 = _81 * _79;
  _84 = _81 * _67;
  _86 = rsqrt(dot(float3(_82, _83, _84), float3(_82, _83, _84)));  // [sem: invLength]
  _97 = (uint)((_bufferSizeAndInvSize.x * TEXCOORD.x) + -0.5f);
  _98 = (uint)((_bufferSizeAndInvSize.y * TEXCOORD.y) + -0.5f);
  _100 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_97, _98, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
  _103 = __3__36__0__0__g_gbufferNormal.Load(int3(_97, _98, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _121 = (saturate(_103.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _122 = (saturate(_103.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _123 = (saturate(_103.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _125 = rsqrt(dot(float3(_121, _122, _123), float3(_121, _122, _123)));  // [sem: invLength]
  _126 = _125 * _121;
  _127 = _125 * _122;
  _128 = _123 * _125;
  _131 = (((float)((uint)((uint)(((uint)((uint)(_100.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _132 = (((float)((uint)((uint)(_100.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _135 = (_131 + _132) * 0.5f;
  _136 = (_131 - _132) * 0.5f;
  _140 = (1.0f - abs(_135)) - abs(_136);
  _142 = rsqrt(dot(float3(_135, _136, _140), float3(_135, _136, _140)));  // [sem: invLength]
  _143 = _142 * _135;
  _144 = _142 * _136;
  _145 = _142 * _140;
  _147 = select((_128 >= 0.0f), 1.0f, -1.0f);
  _150 = -0.0f - (1.0f / (_147 + _128));
  _151 = _127 * _150;
  _152 = _151 * _126;
  _153 = _147 * _126;
  _162 = mad(_145, _126, mad(_144, _152, ((((_153 * _126) * _150) + 1.0f) * _143)));
  _166 = mad(_145, _127, mad(_144, (_147 + (_151 * _127)), ((_143 * _147) * _152)));
  _170 = mad(_145, _128, mad(_144, (-0.0f - _127), (-0.0f - (_153 * _143))));
  _172 = rsqrt(dot(float3(_162, _166, _170), float3(_162, _166, _170)));  // [sem: invLength]
  _173 = _172 * _162;
  _174 = _172 * _166;
  _175 = _172 * _170;
  _194 = 1.0f - abs(dot(float3(((((_86 * _82) - _173) * 0.5f) + _173), ((((_86 * _83) - _174) * 0.5f) + _174), ((((_86 * _84) - _175) * 0.5f) + _175)), float3((-0.0f - _viewDir.x), (-0.0f - _viewDir.y), (-0.0f - _viewDir.z))));
  _195 = WaveReadLaneFirst(_materialIndex);
  _203 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_195 < (uint)170000), _195, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingValidColor);
  _206 = (float)((uint)((uint)(((uint)((uint)(_203)) >> 16) & 255)));
  _209 = (float)((uint)((uint)(((uint)((uint)(_203)) >> 8) & 255)));
  _211 = (float)((uint)((uint)(_203 & 255)));
  _236 = select(((_206 * 0.003921569f) < 0.04045f), (_206 * 0.000303527f), exp2(log2((_206 * 0.003717127f) + 0.052132703f) * 2.4f));
  _237 = select(((_209 * 0.003921569f) < 0.04045f), (_209 * 0.000303527f), exp2(log2((_209 * 0.003717127f) + 0.052132703f) * 2.4f));
  _238 = select(((_211 * 0.003921569f) < 0.04045f), (_211 * 0.000303527f), exp2(log2((_211 * 0.003717127f) + 0.052132703f) * 2.4f));
  _239 = WaveReadLaneFirst(_materialIndex);
  _247 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_239 < (uint)170000), _239, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingInvalidColor);
  _250 = (float)((uint)((uint)(((uint)((uint)(_247)) >> 16) & 255)));
  _253 = (float)((uint)((uint)(((uint)((uint)(_247)) >> 8) & 255)));
  _255 = (float)((uint)((uint)(_247 & 255)));
  _280 = select(((_250 * 0.003921569f) < 0.04045f), (_250 * 0.000303527f), exp2(log2((_250 * 0.003717127f) + 0.052132703f) * 2.4f));
  _281 = select(((_253 * 0.003921569f) < 0.04045f), (_253 * 0.000303527f), exp2(log2((_253 * 0.003717127f) + 0.052132703f) * 2.4f));
  _282 = select(((_255 * 0.003921569f) < 0.04045f), (_255 * 0.000303527f), exp2(log2((_255 * 0.003717127f) + 0.052132703f) * 2.4f));
  _288 = (sin(_time.x * 3.1415927f) * 0.3f) + 0.70000005f;
  _289 = WaveReadLaneFirst(_materialIndex);
  _297 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_289 < (uint)170000), _289, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio);
  _300 = ((_194 * 0.1f) * _288) * _297;
  if (_54 == _renderPassHousing) {
    _318 = max(0.001f, _exposure0.x);
    _322 = saturate(_300);  // [sem: _300_sat]
    _701 = ((_322 * ((((_housingPreviewState * (_280 - _236)) + _236) / _318) - _32.x)) + _32.x);
    _702 = ((_322 * ((((_housingPreviewState * (_281 - _237)) + _237) / _318) - _32.y)) + _32.y);
    _703 = ((_322 * ((((_housingPreviewState * (_282 - _238)) + _238) / _318) - _32.z)) + _32.z);
  } else {
    if (_54 == _renderPassHousingSelected) {
      _338 = max(0.001f, _exposure0.x);
      _342 = saturate(_300);  // [sem: _300_sat]
      _701 = ((_342 * ((_236 / _338) - _32.x)) + _32.x);
      _702 = ((_342 * ((_237 / _338) - _32.y)) + _32.y);
      _703 = ((_342 * ((_238 / _338) - _32.z)) + _32.z);
    } else {
      if (_54 == _renderPassHousingHover) {
        _358 = max(0.001f, _exposure0.x);
        _363 = saturate(_300) * 0.35f;
        _701 = ((_363 * ((_236 / _358) - _32.x)) + _32.x);
        _702 = ((_363 * ((_237 / _358) - _32.y)) + _32.y);
        _703 = ((_363 * ((_238 / _358) - _32.z)) + _32.z);
      } else {
        _375 = (TEXCOORD.x * 2.0f) + -1.0f;
        _377 = 1.0f - (TEXCOORD.y * 2.0f);
        _378 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
        _414 = mad((_invViewProj[3].z), _378, mad((_invViewProj[3].y), _377, ((_invViewProj[3].x) * _375))) + (_invViewProj[3].w);
        _416 = (mad((_invViewProj[1].z), _378, mad((_invViewProj[1].y), _377, ((_invViewProj[1].x) * _375))) + (_invViewProj[1].w)) / _414;
        _418 = WaveReadLaneFirst(_materialIndex);
        _428 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_418 < (uint)170000), _418, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMin.x);
        _429 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_418 < (uint)170000), _418, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMin.y);
        _430 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_418 < (uint)170000), _418, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMin.z);
        _431 = WaveReadLaneFirst(_materialIndex);
        _441 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_431 < (uint)170000), _431, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMax.x);
        _442 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_431 < (uint)170000), _431, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMax.y);
        _443 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_431 < (uint)170000), _431, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMax.z);
        _444 = WaveReadLaneFirst(_materialIndex);
        _454 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_444 < (uint)170000), _444, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x);
        _455 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_444 < (uint)170000), _444, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y);
        _456 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_444 < (uint)170000), _444, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z);
        _457 = WaveReadLaneFirst(_materialIndex);
        _465 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_457 < (uint)170000), _457, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionYaw);
        _466 = _465 * 0.017453292f;
        _467 = sin(_466);
        _468 = cos(_466);
        _469 = ((mad((_invViewProj[0].z), _378, mad((_invViewProj[0].y), _377, ((_invViewProj[0].x) * _375))) + (_invViewProj[0].w)) / _414) - _454;
        _470 = ((mad((_invViewProj[2].z), _378, mad((_invViewProj[2].y), _377, ((_invViewProj[2].x) * _375))) + (_invViewProj[2].w)) / _414) - _456;
        _476 = ((_468 * _469) - (_467 * _470)) + _454;
        _478 = ((_467 * _469) + _456) + (_468 * _470);
        if ((_416 < _442) && ((_476 < _441) && (_476 > _428))) {
          _491 = ((_478 > _430) && ((_416 > _429) && (_478 < _443)));
        } else {
          _491 = false;
        }
        if (_491) {
          _511 = saturate((1.0f - abs(_441 - _428)) + (abs(_476 - ((_441 + _428) * 0.5f)) * 2.0f));  // [sem: expr_sat]
          _512 = saturate((1.0f - abs(_443 - _430)) + (abs(_478 - ((_443 + _430) * 0.5f)) * 2.0f));  // [sem: expr_sat]
          _517 = -0.0f - _466;
          _518 = sin(_517);
          _519 = cos(_517);
          _521 = rsqrt(dot(float3(_519, 0.0f, _518), float3(_519, 0.0f, _518)));  // [sem: invLength]
          _524 = -0.0f - _518;
          _526 = rsqrt(dot(float3(_524, 0.0f, _519), float3(_524, 0.0f, _519)));  // [sem: invLength]
          _530 = rsqrt(dot(float3(_126, _127, _128), float3(_126, _127, _128)));  // [sem: invLength]
          _531 = _530 * _126;
          _532 = _530 * _127;
          _533 = _530 * _128;
          _546 = WaveReadLaneFirst(_materialIndex);
          _554 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_546 < (uint)170000), _546, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio);
          _558 = (((_194 * 0.5f) * max((((_511 * _511) * _511) * select((abs(dot(float3(_531, _532, _533), float3((_521 * _519), 0.0f, (_521 * _518)))) < 0.97f), 1.0f, 0.0f)), (((_512 * _512) * _512) * select((abs(dot(float3(_531, _532, _533), float3((_526 * _524), 0.0f, (_526 * _519)))) < 0.97f), 1.0f, 0.0f)))) * _554);
        } else {
          _558 = 0.0f;
        }
        _572 = max(0.001f, _exposure0.x);
        _573 = ((_housingPreviewState * (_280 - _236)) + _236) / _572;
        _574 = ((_housingPreviewState * (_281 - _237)) + _237) / _572;
        _575 = ((_housingPreviewState * (_282 - _238)) + _238) / _572;
        _576 = saturate(_558);  // [sem: _558_sat]
        _588 = WaveReadLaneFirst(_materialIndex);
        _596 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_588 < (uint)170000), _588, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio);
        _625 = min(max((10.0f / max(abs(mad((_viewProjRelative[3].z), (_456 - _viewPos.z), mad((_viewProjRelative[3].y), (_455 - _viewPos.y), ((_viewProjRelative[3].x) * (_454 - _viewPos.x)))) + (_viewProjRelative[3].w)), 0.001f)), 0.25f), 1.0f) * 1.4f;
        _626 = _625 * _screenSizeAndInvSize.z;
        _627 = _625 * _screenSizeAndInvSize.w;
        __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_631.x, _631.y);
        _640 = ((float)((int)((int)((float)((int)((int)(_631.x))))))) + 0.5f;
        _641 = ((float)((int)((int)((float)((int)((int)(_631.y))))))) + 0.5f;
        _644 = (int)(_640 * (_626 + TEXCOORD.x));
        _645 = (int)(_641 * (TEXCOORD.y - _627));
        _653 = (int)(_640 * (TEXCOORD.x - _626));
        _654 = (int)(_641 * (_627 + TEXCOORD.y));
        _679 = WaveReadLaneFirst(_materialIndex);
        _687 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_679 < (uint)170000), _679, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio);
        _690 = ((select(((((select((((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(_653, _654, 0)))).x) & 255) == _renderPassHousing), 1.0f, 0.0f) + select((((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(_644, _645, 0)))).x) & 255) == _renderPassHousing), 1.0f, 0.0f)) + select((((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(_644, _654, 0)))).x) & 255) == _renderPassHousing), 1.0f, 0.0f)) + select((((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(_653, _645, 0)))).x) & 255) == _renderPassHousing), 1.0f, 0.0f)) < 1.0f), 0.0f, 1.0f) * _687) + (((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y)))).w) * 0.8f) * _596)) * _288;
        _701 = (((_576 * (_573 - _32.x)) + _32.x) + (_690 * _573));
        _702 = (((_576 * (_574 - _32.y)) + _32.y) + (_690 * _574));
        _703 = (((_576 * (_575 - _32.z)) + _32.z) + (_690 * _575));
      }
    }
  }
  _704 = (uint)(SV_Position.y);
  if (_etcParams.y == 1.0f) {
    _717 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _704, 0)))).x) & 127)))) + 0.5f);
  } else {
    _717 = 1.0f;
  }
  _720 = (_localToneMappingParams.w > 0.0f);
  if (_720) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_701, _702, _703));
    _980 = _rndx_tonemapped_color.x;
    _981 = _rndx_tonemapped_color.y;
    _982 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    if (_etcParams.z == 0.0f) {
      _988 = 1.0f - abs(_etcParams.w);
      _992 = saturate(_etcParams.w);  // [sem: expr_sat]
      _993 = (_988 * _980) + _992;
      _994 = (_988 * _981) + _992;
      _995 = (_988 * _982) + _992;
      if (_colorGradingParams.w > 0.0f) {
        _1000 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
        _1017 = (((max(0.0f, (1.0f - _993)) - _993) * _1000) + _993);
        _1018 = (((max(0.0f, (1.0f - _994)) - _994) * _1000) + _994);
        _1019 = (((max(0.0f, (1.0f - _995)) - _995) * _1000) + _995);
      } else {
        _1017 = _993;
        _1018 = _994;
        _1019 = _995;
      }
      _1025 = _userImageAdjust.y + 1.0f;
      _1029 = _userImageAdjust.x + 0.5f;
      _1030 = ((_1017 + -0.5f) * _1025) + _1029;
      _1031 = ((_1018 + -0.5f) * _1025) + _1029;
      _1032 = ((_1019 + -0.5f) * _1025) + _1029;
      _1062 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1073 = exp2(log2(saturate(mad(_colorBlind0.z, _1032, mad(_colorBlind0.y, _1031, (_colorBlind0.x * _1030))))) * _1062);
      _1074 = exp2(log2(saturate(mad(_colorBlind1.z, _1032, mad(_colorBlind1.y, _1031, (_colorBlind1.x * _1030))))) * _1062);
      _1075 = exp2(log2(saturate(mad(_colorBlind2.z, _1032, mad(_colorBlind2.y, _1031, (_colorBlind2.x * _1030))))) * _1062);
    } else {
      _1073 = _980;
      _1074 = _981;
      _1075 = _982;
    }
  } else {
    _1073 = _701;
    _1074 = _702;
    _1075 = _703;
  }
  if (_etcParams.y > 1.0f) {
    _1084 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _1085 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_etcParams.y + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _1089 = saturate(1.0f - (dot(float2(_1084, _1085), float2(_1084, _1085)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _1094 = (_1089 * _1073);
    _1095 = (_1089 * _1074);
    _1096 = (_1089 * _1075);
  } else {
    _1094 = _1073;
    _1095 = _1074;
    _1096 = _1075;
  }
  if (_720 && (_etcParams.z > 0.0f)) {
    _1126 = select((_1094 <= 0.0031308f), (_1094 * 12.92f), (((pow(_1094, 0.41666666f)) * 1.055f) + -0.055f));
    _1127 = select((_1095 <= 0.0031308f), (_1095 * 12.92f), (((pow(_1095, 0.41666666f)) * 1.055f) + -0.055f));
    _1128 = select((_1096 <= 0.0031308f), (_1096 * 12.92f), (((pow(_1096, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1126 = _1094;
    _1127 = _1095;
    _1128 = _1096;
  }
  if (!(!(_etcParams.y >= 1.0f))) {
    _1133 = (float)((uint)((uint)(_704)));
    if (!(_1133 < _viewDir.w)) {
      if (!(_1133 >= (_screenSizeAndInvSize.y - _viewDir.w))) {
        _1142 = _1126;
        _1143 = _1127;
        _1144 = _1128;
      } else {
        _1142 = 0.0f;
        _1143 = 0.0f;
        _1144 = 0.0f;
      }
    } else {
      _1142 = 0.0f;
      _1143 = 0.0f;
      _1144 = 0.0f;
    }
  } else {
    _1142 = _1126;
    _1143 = _1127;
    _1144 = _1128;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 1.13.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when _etcParams.z == 0 and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_1142, _1143, _1144), _sunDirection.y, _moonDirection.y);
    _1142 = _rndx_final_color.x;
    _1143 = _rndx_final_color.y;
    _1144 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _1142;
  SV_Target.y = _1143;
  SV_Target.z = _1144;
  SV_Target.w = _717;
  return SV_Target;
}
