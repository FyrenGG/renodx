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

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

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
  float _132;
  float _334;
  float _339;
  float _353;
  float _522;
  float _523;
  float _524;
  float _617;
  float _618;
  float _619;
  float _674;
  float _675;
  float _676;
  float _695;
  float _696;
  float _697;
  float _727;
  float _728;
  float _729;
  float _743;
  float _744;
  float _745;
  float _38;
  float _39;
  uint2 _41;
  int _58;
  int _60;
  int _62;
  int _65;
  int _69;
  float _76;
  float _77;
  float _78;
  float _79;
  float _80;
  float _81;
  float _86;
  float _87;
  float _96;
  float _98;
  float _99;
  float _101;
  float _102;
  float _104;
  float _105;
  float _107;
  float _108;
  float _110;
  float _111;
  int _124;
  float _128;
  float _130;
  float _141;
  float _148;
  float _170;
  float _177;
  float _199;
  float _206;
  float _228;
  float _235;
  uint2 _250;
  int _267;
  int _269;
  int _271;
  int _274;
  int _278;
  float _285;
  float _286;
  float _287;
  float _288;
  float _289;
  float _290;
  float _295;
  float _296;
  float _305;
  float _307;
  float _308;
  float _310;
  float _311;
  float _313;
  float _314;
  float _316;
  float _317;
  float _319;
  float _320;
  uint _340;
  float _342;
  float _355;
  bool _356;
  float _359;
  float _360;
  float _361;
  float _363;
  float _364;
  float _365;
  float _375;
  float _376;
  float _377;
  float _378;
  float _379;
  float _386;
  float _387;
  float _388;
  float _407;
  float _408;
  float _409;
  float _410;
  float _411;
  float _412;
  float _413;
  float _414;
  float _415;
  float _461;
  float _462;
  float _463;
  float _464;
  float _465;
  float _466;
  float _467;
  float _469;
  int _471;
  float _475;
  float _484;
  float _485;
  float _486;
  float _487;
  float _493;
  float _496;
  float _503;
  float _504;
  float _505;
  float _534;
  float _559;
  float _560;
  float _561;
  float _580;
  float _581;
  float _582;
  float _583;
  float _586;
  float _588;
  float _592;
  float _593;
  float _594;
  float _595;
  float _597;
  float _600;
  float _621;
  float _622;
  float _626;
  float _630;
  float _631;
  float _632;
  float _633;
  float _635;
  float _636;
  float _637;
  float _639;
  float _640;
  float _641;
  float _643;
  float _644;
  float _645;
  float _658;
  float _663;
  float _685;
  float _686;
  float _690;
  float _698;
  float _733;
  float _734;
  float _738;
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
      _58 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_41.x))))))) + 0.5f) * _38)), ((int)((((float)((int)((int)((float)((int)((int)(_41.y))))))) + 0.5f) * _39)), 0)))).x) & 255;
      _60 = _renderPassHousing;
      _62 = _renderPassHousingSelected;
      _65 = _renderPassHousingHover;
      bool __defer_30_123 = false;
      if (or(or((_58 == _60), (_58 == _62)), (_58 == _65))) {
        _69 = WaveReadLaneFirst(_23);
        // [sem: bindlessParameters_PostProcessHousing_CD_load]
        _76 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_69 < (uint)170000), _69, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x;
        // [sem: bindlessParameters_PostProcessHousing_CD_load]
        _77 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_69 < (uint)170000), _69, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y;
        // [sem: bindlessParameters_PostProcessHousing_CD_load]
        _78 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_69 < (uint)170000), _69, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z;
        _79 = WaveReadLaneFirst(_76);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
        _80 = WaveReadLaneFirst(_77);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
        _81 = WaveReadLaneFirst(_78);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
        if (!(dot(float3(_79, _80, _81), float3(_79, _80, _81)) < 1e-06f)) {
          _86 = _customRenderPassSizeInvSize.x;
          _87 = _customRenderPassSizeInvSize.y;
          _96 = (_38 * 2.0f) + -1.0f;
          _98 = 1.0f - (_39 * 2.0f);
          _99 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_86 * _38)), ((int)(_87 * _39)), 0)))).x));
          _101 = _invViewProj[1].x;
          _102 = _invViewProj[3].x;
          _104 = _invViewProj[1].y;
          _105 = _invViewProj[3].y;
          _107 = _invViewProj[1].z;
          _108 = _invViewProj[3].z;
          _110 = _invViewProj[1].w;
          _111 = _invViewProj[3].w;
          if (!((((mad(_107, _99, mad(_104, _98, (_101 * _96))) + _110) / (mad(_108, _99, mad(_105, _98, (_102 * _96))) + _111)) - _80) >= -0.05f)) {
            __defer_30_123 = true;
          } else {
            _132 = 1.0f;
          }
        } else {
          _132 = 1.0f;
        }
      } else {
        __defer_30_123 = true;
      }
      if (__defer_30_123) {
        _124 = (int)(_33) + (int)(1);
        if ((int)_124 < (int)4) {
          _128 = _global_0[min((uint)(_124), 3u)];
          _130 = _global_1[min((uint)(_124), 3u)];
          _31 = _130;
          _32 = _128;
          _33 = _124;
          continue;
        } else {
          _132 = 0.0f;
        }
      }
      _339 = _132;  // [sem: expr_sat]
      break;
    }
  } else {
    if (_24 == 1) {
      _141 = _26 * 1.1076924f;
      _148 = _26 * 2.5846155f;
      // [sem: expr_sat]
      _339 = saturate(((((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2((TEXCOORD.x - _141), TEXCOORD.y)))).w) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2((_141 + TEXCOORD.x), TEXCOORD.y)))).w)) * 0.31621623f) + ((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y)))).w) * 0.22702703f)) + (((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2((TEXCOORD.x - _148), TEXCOORD.y)))).w) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2((_148 + TEXCOORD.x), TEXCOORD.y)))).w)) * 0.07027027f));
    } else {
      if (_24 == 2) {
        _170 = _27 * 1.1076924f;
        _177 = _27 * 2.5846155f;
        // [sem: expr_sat]
        _339 = saturate(((((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, (TEXCOORD.y - _170))))).w) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, (_170 + TEXCOORD.y))))).w)) * 0.31621623f) + ((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y)))).w) * 0.22702703f)) + (((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, (TEXCOORD.y - _177))))).w) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, (_177 + TEXCOORD.y))))).w)) * 0.07027027f));
      } else {
        if (_24 == 3) {
          _199 = _26 * 2.2153847f;
          _206 = _26 * 5.169231f;
          // [sem: expr_sat]
          _339 = saturate(((((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2((TEXCOORD.x - _199), TEXCOORD.y)))).w) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2((_199 + TEXCOORD.x), TEXCOORD.y)))).w)) * 0.31621623f) + ((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y)))).w) * 0.22702703f)) + (((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2((TEXCOORD.x - _206), TEXCOORD.y)))).w) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2((_206 + TEXCOORD.x), TEXCOORD.y)))).w)) * 0.07027027f));
        } else {
          if (_24 == 4) {
            _228 = _27 * 2.2153847f;
            _235 = _27 * 5.169231f;
            __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_250.x, _250.y);
            _267 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_250.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_250.y))))))) + 0.5f) * TEXCOORD.y)), 0)))).x) & 255;
            _269 = _renderPassHousing;
            _271 = _renderPassHousingSelected;
            _274 = _renderPassHousingHover;
            if (or(or((_267 == _269), (_267 == _271)), (_267 == _274))) {
              _278 = WaveReadLaneFirst(_23);
              // [sem: bindlessParameters_PostProcessHousing_CD_load]
              _285 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_278 < (uint)170000), _278, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x;
              // [sem: bindlessParameters_PostProcessHousing_CD_load]
              _286 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_278 < (uint)170000), _278, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y;
              // [sem: bindlessParameters_PostProcessHousing_CD_load]
              _287 = BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_278 < (uint)170000), _278, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z;
              _288 = WaveReadLaneFirst(_285);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
              _289 = WaveReadLaneFirst(_286);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
              _290 = WaveReadLaneFirst(_287);  // [sem: bindlessParameters_PostProcessHousing_CD_load_derived]
              if (dot(float3(_288, _289, _290), float3(_288, _289, _290)) < 1e-06f) {
                _334 = 1.0f;
              } else {
                _295 = _customRenderPassSizeInvSize.x;
                _296 = _customRenderPassSizeInvSize.y;
                _305 = (TEXCOORD.x * 2.0f) + -1.0f;
                _307 = 1.0f - (TEXCOORD.y * 2.0f);
                _308 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_295 * TEXCOORD.x)), ((int)(_296 * TEXCOORD.y)), 0)))).x));
                _310 = _invViewProj[1].x;
                _311 = _invViewProj[3].x;
                _313 = _invViewProj[1].y;
                _314 = _invViewProj[3].y;
                _316 = _invViewProj[1].z;
                _317 = _invViewProj[3].z;
                _319 = _invViewProj[1].w;
                _320 = _invViewProj[3].w;
                if (!(!((((mad(_316, _308, mad(_313, _307, (_310 * _305))) + _319) / (mad(_317, _308, mad(_314, _307, (_311 * _305))) + _320)) - _289) >= -0.05f))) {
                  _334 = 1.0f;
                } else {
                  _334 = 0.0f;
                }
              }
            } else {
              _334 = 0.0f;
            }
            // [sem: expr_sat]
            _339 = (saturate(1.0f - _334) * saturate(((((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, (TEXCOORD.y - _228))))).w) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, (_228 + TEXCOORD.y))))).w)) * 0.31621623f) + ((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y)))).w) * 0.22702703f)) + (((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, (TEXCOORD.y - _235))))).w) + (((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, (_235 + TEXCOORD.y))))).w)) * 0.07027027f)));
          } else {
            _339 = 0.0f;  // [sem: expr_sat]
          }
        }
      }
    }
  }
  _340 = (uint)(SV_Position.y);
  _342 = _etcParams.y;
  if (_342 == 1.0f) {
    _353 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _340, 0)))).x) & 127)))) + 0.5f);
  } else {
    _353 = _339;
  }
  _355 = _localToneMappingParams.w;
  _356 = (_355 > 0.0f);
  if (_356) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(0.0f, 0.0f, 0.0f));
    _580 = _rndx_tonemapped_color.x;
    _581 = _rndx_tonemapped_color.y;
    _582 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _583 = _etcParams.z;
    if (_583 == 0.0f) {
      _586 = _etcParams.w;
      _588 = 1.0f - abs(_586);
      _592 = saturate(_586);  // [sem: _586_sat]
      _593 = (_588 * _580) + _592;
      _594 = (_588 * _581) + _592;
      _595 = (_588 * _582) + _592;
      _597 = _colorGradingParams.w;
      if (_597 > 0.0f) {
        _600 = saturate(_597);  // [sem: _597_sat]
        _617 = (((max(0.0f, (1.0f - _593)) - _593) * _600) + _593);
        _618 = (((max(0.0f, (1.0f - _594)) - _594) * _600) + _594);
        _619 = (((max(0.0f, (1.0f - _595)) - _595) * _600) + _595);
      } else {
        _617 = _593;
        _618 = _594;
        _619 = _595;
      }
      _621 = _userImageAdjust.x;
      _622 = _userImageAdjust.y;
      _626 = _622 + 1.0f;
      _630 = _621 + 0.5f;
      _631 = (_626 * (_617 + -0.5f)) + _630;
      _632 = (_626 * (_618 + -0.5f)) + _630;
      _633 = (_626 * (_619 + -0.5f)) + _630;
      _635 = _colorBlind0.x;
      _636 = _colorBlind0.y;
      _637 = _colorBlind0.z;
      _639 = _colorBlind1.x;
      _640 = _colorBlind1.y;
      _641 = _colorBlind1.z;
      _643 = _colorBlind2.x;
      _644 = _colorBlind2.y;
      _645 = _colorBlind2.z;
      _658 = _userImageAdjust.w;
      _663 = 2.2f / ((min(max(_658, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _674 = exp2(log2(saturate(mad(_637, _633, mad(_636, _632, (_631 * _635))))) * _663);
      _675 = exp2(log2(saturate(mad(_641, _633, mad(_640, _632, (_631 * _639))))) * _663);
      _676 = exp2(log2(saturate(mad(_645, _633, mad(_644, _632, (_631 * _643))))) * _663);
    } else {
      _674 = _580;
      _675 = _581;
      _676 = _582;
    }
  } else {
    _674 = 0.0f;
    _675 = 0.0f;
    _676 = 0.0f;
  }
  if (_342 > 1.0f) {
    _685 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _686 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_342 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _690 = saturate(1.0f - (dot(float2(_685, _686), float2(_685, _686)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _695 = (_690 * _674);
    _696 = (_690 * _675);
    _697 = (_690 * _676);
  } else {
    _695 = _674;
    _696 = _675;
    _697 = _676;
  }
  _698 = _etcParams.z;
  if (and(_356, (_698 > 0.0f))) {
    _727 = select((_695 <= 0.0031308f), (_695 * 12.92f), (((pow(_695, 0.41666666f)) * 1.055f) + -0.055f));
    _728 = select((_696 <= 0.0031308f), (_696 * 12.92f), (((pow(_696, 0.41666666f)) * 1.055f) + -0.055f));
    _729 = select((_697 <= 0.0031308f), (_697 * 12.92f), (((pow(_697, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _727 = _695;
    _728 = _696;
    _729 = _697;
  }
  if (!(!(_342 >= 1.0f))) {
    _733 = _viewDir.w;
    _734 = (float)((uint)((uint)(_340)));
    if (!(_734 < _733)) {
      _738 = _screenSizeAndInvSize.y;
      if (!(_734 >= (_738 - _733))) {
        _743 = _727;
        _744 = _728;
        _745 = _729;
      } else {
        _743 = 0.0f;
        _744 = 0.0f;
        _745 = 0.0f;
      }
    } else {
      _743 = 0.0f;
      _744 = 0.0f;
      _745 = 0.0f;
    }
  } else {
    _743 = _727;
    _744 = _728;
    _745 = _729;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_743, _744, _745), _sunDirection.y, _moonDirection.y);
    _743 = _rndx_final_color.x;
    _744 = _rndx_final_color.y;
    _745 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _743;
  SV_Target.y = _744;
  SV_Target.z = _745;
  SV_Target.w = _353;
  return SV_Target;
}
