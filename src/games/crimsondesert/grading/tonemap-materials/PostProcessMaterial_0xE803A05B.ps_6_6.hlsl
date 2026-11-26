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

Texture2D<uint2> __3__36__0__0__g_stencil : register(t17, space36);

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

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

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
  int _23;
  int _24;
  float _26;
  float _27;
  float _31;
  float _32;
  int _33;
  float _123;
  float _318;
  float _332;
  float _501;
  float _502;
  float _503;
  float _596;
  float _597;
  float _598;
  float _653;
  float _654;
  float _655;
  float _674;
  float _675;
  float _676;
  float _706;
  float _707;
  float _708;
  float _722;
  float _723;
  float _724;
  float _38;
  float _39;
  uint2 _41;
  int _60;
  int _63;
  float _70;
  float _71;
  float _72;
  float _73;
  float _74;
  float _75;
  float _77;
  float _78;
  float _87;
  float _89;
  float _90;
  float _92;
  float _93;
  float _95;
  float _96;
  float _98;
  float _99;
  float _101;
  float _102;
  int _115;
  float _119;
  float _121;
  float _132;
  float _139;
  float _161;
  float _168;
  float _190;
  float _197;
  float _219;
  float _226;
  int _240;
  float _247;
  float _248;
  float _249;
  float _250;
  float _251;
  float _252;
  float _254;
  float _255;
  float _264;
  float _266;
  float _267;
  float _269;
  float _270;
  float _272;
  float _273;
  float _275;
  float _276;
  float _278;
  float _279;
  uint2 _291;
  int _310;
  uint _319;
  float _321;
  float _334;
  bool _335;
  float _338;
  float _339;
  float _340;
  float _342;
  float _343;
  float _344;
  float _354;
  float _355;
  float _356;
  float _357;
  float _358;
  float _365;
  float _366;
  float _367;
  float _386;
  float _387;
  float _388;
  float _389;
  float _390;
  float _391;
  float _392;
  float _393;
  float _394;
  float _440;
  float _441;
  float _442;
  float _443;
  float _444;
  float _445;
  float _446;
  float _448;
  int _450;
  float _454;
  float _463;
  float _464;
  float _465;
  float _466;
  float _472;
  float _475;
  float _482;
  float _483;
  float _484;
  float _513;
  float _538;
  float _539;
  float _540;
  float _559;
  float _560;
  float _561;
  float _562;
  float _565;
  float _567;
  float _571;
  float _572;
  float _573;
  float _574;
  float _576;
  float _579;
  float _600;
  float _601;
  float _605;
  float _609;
  float _610;
  float _611;
  float _612;
  float _614;
  float _615;
  float _616;
  float _618;
  float _619;
  float _620;
  float _622;
  float _623;
  float _624;
  float _637;
  float _642;
  float _664;
  float _665;
  float _669;
  float _677;
  float _712;
  float _713;
  float _717;
  int __loop_jump_target = -1;
  _23 = _materialIndex;
  _24 = _passIndex;
  _26 = _screenSizeAndInvSize.z;
  _27 = _screenSizeAndInvSize.w;
  if (_24 == 0) {
    _31 = -1.0f;
    _32 = 1.0f;
    _33 = 0;
    while(true) {
      _38 = saturate((_32 * _26) + TEXCOORD.x);  // [sem: expr_sat]
      _39 = saturate((_31 * _27) + TEXCOORD.y);  // [sem: expr_sat]
      __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_41.x, _41.y);
      _60 = _renderPassHousing;
      bool __branch_chain_30;
      if (!(((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_41.x))))))) + 0.5f) * _38)), ((int)((((float)((int)((int)((float)((int)((int)(_41.y))))))) + 0.5f) * _39)), 0)))).x) & 255) == _60)) {
        __branch_chain_30 = true;
      } else {
        _63 = WaveReadLaneFirst(_23);
        // [sem: bindlessParameters_PostProcessHousing_CD_load]
        _70 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_63 < (uint)170000), _63, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x;
        // [sem: bindlessParameters_PostProcessHousing_CD_load]
        _71 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_63 < (uint)170000), _63, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y;
        // [sem: bindlessParameters_PostProcessHousing_CD_load]
        _72 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_63 < (uint)170000), _63, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z;
        _73 = WaveReadLaneFirst(_70);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
        _74 = WaveReadLaneFirst(_71);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
        _75 = WaveReadLaneFirst(_72);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
        _77 = _customRenderPassSizeInvSize.x;
        _78 = _customRenderPassSizeInvSize.y;
        _87 = (_38 * 2.0f) + -1.0f;
        _89 = 1.0f - (_39 * 2.0f);
        _90 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_77 * _38)), ((int)(_78 * _39)), 0)))).x));
        _92 = _invViewProj[1].x;
        _93 = _invViewProj[3].x;
        _95 = _invViewProj[1].y;
        _96 = _invViewProj[3].y;
        _98 = _invViewProj[1].z;
        _99 = _invViewProj[3].z;
        _101 = _invViewProj[1].w;
        _102 = _invViewProj[3].w;
        if (!((((mad(_98, _90, mad(_95, _89, (_92 * _87))) + _101) / (mad(_99, _90, mad(_96, _89, (_93 * _87))) + _102)) - _74) >= -0.05f)) {
          __branch_chain_30 = true;
        } else {
          _123 = 1.0f;
          __branch_chain_30 = false;
        }
      }
      if (__branch_chain_30) {
        _115 = (int)(_33) + (int)(1);
        if ((int)_115 < (int)4) {
          _119 = _global_0[min((uint)(_115), 3u)];
          _121 = _global_1[min((uint)(_115), 3u)];
          _31 = _121;
          _32 = _119;
          _33 = _115;
          continue;
        } else {
          _123 = 0.0f;
        }
      }
      _318 = _123;  // [sem: expr_sat]
      break;
    }
  } else {
    if (_24 == 1) {
      _132 = _26 * 1.1076924f;
      _139 = _26 * 2.5846155f;
      // [sem: expr_sat]
      _318 = saturate(((((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2((TEXCOORD.x - _132), TEXCOORD.y)))).w) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2((_132 + TEXCOORD.x), TEXCOORD.y)))).w)) * 0.31621623f) + ((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y)))).w) * 0.22702703f)) + (((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2((TEXCOORD.x - _139), TEXCOORD.y)))).w) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2((_139 + TEXCOORD.x), TEXCOORD.y)))).w)) * 0.07027027f));
    } else {
      if (_24 == 2) {
        _161 = _27 * 1.1076924f;
        _168 = _27 * 2.5846155f;
        // [sem: expr_sat]
        _318 = saturate(((((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, (TEXCOORD.y - _161))))).w) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, (_161 + TEXCOORD.y))))).w)) * 0.31621623f) + ((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y)))).w) * 0.22702703f)) + (((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, (TEXCOORD.y - _168))))).w) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, (_168 + TEXCOORD.y))))).w)) * 0.07027027f));
      } else {
        if (_24 == 3) {
          _190 = _26 * 2.2153847f;
          _197 = _26 * 5.169231f;
          // [sem: expr_sat]
          _318 = saturate(((((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2((TEXCOORD.x - _190), TEXCOORD.y)))).w) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2((_190 + TEXCOORD.x), TEXCOORD.y)))).w)) * 0.31621623f) + ((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y)))).w) * 0.22702703f)) + (((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2((TEXCOORD.x - _197), TEXCOORD.y)))).w) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2((_197 + TEXCOORD.x), TEXCOORD.y)))).w)) * 0.07027027f));
        } else {
          if (_24 == 4) {
            _219 = _27 * 2.2153847f;
            _226 = _27 * 5.169231f;
            _240 = WaveReadLaneFirst(_23);
            // [sem: bindlessParameters_PostProcessHousing_CD_load]
            _247 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_240 < (uint)170000), _240, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x;
            // [sem: bindlessParameters_PostProcessHousing_CD_load]
            _248 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_240 < (uint)170000), _240, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y;
            // [sem: bindlessParameters_PostProcessHousing_CD_load]
            _249 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_240 < (uint)170000), _240, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z;
            _250 = WaveReadLaneFirst(_247);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
            _251 = WaveReadLaneFirst(_248);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
            _252 = WaveReadLaneFirst(_249);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
            _254 = _customRenderPassSizeInvSize.x;
            _255 = _customRenderPassSizeInvSize.y;
            _264 = (TEXCOORD.x * 2.0f) + -1.0f;
            _266 = 1.0f - (TEXCOORD.y * 2.0f);
            _267 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_254 * TEXCOORD.x)), ((int)(_255 * TEXCOORD.y)), 0)))).x));
            _269 = _invViewProj[1].x;
            _270 = _invViewProj[3].x;
            _272 = _invViewProj[1].y;
            _273 = _invViewProj[3].y;
            _275 = _invViewProj[1].z;
            _276 = _invViewProj[3].z;
            _278 = _invViewProj[1].w;
            _279 = _invViewProj[3].w;
            __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_291.x, _291.y);
            _310 = _renderPassHousing;
            // [sem: expr_sat]
            _318 = (saturate(select(and(((((mad(_275, _267, mad(_272, _266, (_269 * _264))) + _278) / (mad(_276, _267, mad(_273, _266, (_270 * _264))) + _279)) - _251) >= -0.05f), (((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_291.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_291.y))))))) + 0.5f) * TEXCOORD.y)), 0)))).x) & 255) == _310)), 0.0f, 1.0f)) * saturate(((((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, (TEXCOORD.y - _219))))).w) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, (_219 + TEXCOORD.y))))).w)) * 0.31621623f) + ((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y)))).w) * 0.22702703f)) + (((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, (TEXCOORD.y - _226))))).w) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, (_226 + TEXCOORD.y))))).w)) * 0.07027027f)));
          } else {
            _318 = 0.0f;  // [sem: expr_sat]
          }
        }
      }
    }
  }
  _319 = (uint)(SV_Position.y);
  _321 = _etcParams.y;
  if (_321 == 1.0f) {
    _332 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _319, 0)))).x) & 127)))) + 0.5f);
  } else {
    _332 = _318;
  }
  _334 = _localToneMappingParams.w;
  _335 = (_334 > 0.0f);
  if (_335) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(0.0f, 0.0f, 0.0f));
    _559 = _rndx_tonemapped_color.x;
    _560 = _rndx_tonemapped_color.y;
    _561 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _562 = _etcParams.z;
    if (_562 == 0.0f) {
      _565 = _etcParams.w;
      _567 = 1.0f - abs(_565);
      _571 = saturate(_565);  // [sem: _565_sat]
      _572 = (_567 * _559) + _571;
      _573 = (_567 * _560) + _571;
      _574 = (_567 * _561) + _571;
      _576 = _colorGradingParams.w;
      if (_576 > 0.0f) {
        _579 = saturate(_576);  // [sem: _576_sat]
        _596 = (((max(0.0f, (1.0f - _572)) - _572) * _579) + _572);
        _597 = (((max(0.0f, (1.0f - _573)) - _573) * _579) + _573);
        _598 = (((max(0.0f, (1.0f - _574)) - _574) * _579) + _574);
      } else {
        _596 = _572;
        _597 = _573;
        _598 = _574;
      }
      _600 = _userImageAdjust.x;
      _601 = _userImageAdjust.y;
      _605 = _601 + 1.0f;
      _609 = _600 + 0.5f;
      _610 = (_605 * (_596 + -0.5f)) + _609;
      _611 = (_605 * (_597 + -0.5f)) + _609;
      _612 = (_605 * (_598 + -0.5f)) + _609;
      _614 = _colorBlind0.x;
      _615 = _colorBlind0.y;
      _616 = _colorBlind0.z;
      _618 = _colorBlind1.x;
      _619 = _colorBlind1.y;
      _620 = _colorBlind1.z;
      _622 = _colorBlind2.x;
      _623 = _colorBlind2.y;
      _624 = _colorBlind2.z;
      _637 = _userImageAdjust.w;
      _642 = 2.2f / ((min(max(_637, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _653 = exp2(log2(saturate(mad(_616, _612, mad(_615, _611, (_610 * _614))))) * _642);
      _654 = exp2(log2(saturate(mad(_620, _612, mad(_619, _611, (_610 * _618))))) * _642);
      _655 = exp2(log2(saturate(mad(_624, _612, mad(_623, _611, (_610 * _622))))) * _642);
    } else {
      _653 = _559;
      _654 = _560;
      _655 = _561;
    }
  } else {
    _653 = 0.0f;
    _654 = 0.0f;
    _655 = 0.0f;
  }
  if (_321 > 1.0f) {
    _664 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _665 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_321 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _669 = saturate(1.0f - (dot(float2(_664, _665), float2(_664, _665)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _674 = (_669 * _653);
    _675 = (_669 * _654);
    _676 = (_669 * _655);
  } else {
    _674 = _653;
    _675 = _654;
    _676 = _655;
  }
  _677 = _etcParams.z;
  if (and(_335, (_677 > 0.0f))) {
    _706 = select((_674 <= 0.0031308f), (_674 * 12.92f), (((pow(_674, 0.41666666f)) * 1.055f) + -0.055f));
    _707 = select((_675 <= 0.0031308f), (_675 * 12.92f), (((pow(_675, 0.41666666f)) * 1.055f) + -0.055f));
    _708 = select((_676 <= 0.0031308f), (_676 * 12.92f), (((pow(_676, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _706 = _674;
    _707 = _675;
    _708 = _676;
  }
  if (!(!(_321 >= 1.0f))) {
    _712 = _viewDir.w;
    _713 = (float)((uint)((uint)(_319)));
    if (!(_713 < _712)) {
      _717 = _screenSizeAndInvSize.y;
      if (!(_713 >= (_717 - _712))) {
        _722 = _706;
        _723 = _707;
        _724 = _708;
      } else {
        _722 = 0.0f;
        _723 = 0.0f;
        _724 = 0.0f;
      }
    } else {
      _722 = 0.0f;
      _723 = 0.0f;
      _724 = 0.0f;
    }
  } else {
    _722 = _706;
    _723 = _707;
    _724 = _708;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_722, _723, _724), _sunDirection.y, _moonDirection.y);
    _722 = _rndx_final_color.x;
    _723 = _rndx_final_color.y;
    _724 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _722;
  SV_Target.y = _723;
  SV_Target.z = _724;
  SV_Target.w = _332;
  return SV_Target;
}
