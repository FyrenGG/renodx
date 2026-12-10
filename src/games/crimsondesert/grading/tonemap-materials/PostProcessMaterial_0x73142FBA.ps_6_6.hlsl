struct PostProcessAfterImageStruct {
  float _afterImageRatio;
  float _afterImageVerticalBlur;
  uint _afterImageColor;
  uint _afterImageNoiseTex;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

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

struct BindlessParameters_PostProcessAfterImage {
  PostProcessAfterImageStruct BindlessParameters_PostProcessAfterImage;
};

typedef BindlessParameters_PostProcessAfterImage BindlessParameters_PostProcessAfterImage_t;
ConstantBuffer<BindlessParameters_PostProcessAfterImage_t> BindlessParameters_PostProcessAfterImage[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointWrap : register(s8, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _26;
  int _27;
  int _28;
  float _35;
  float _36;
  bool _37;
  int _38;
  float _45;
  float _46;
  float _47;
  float _49;
  float _50;
  float _51;
  float _53;
  float _54;
  float _55;
  float _56;
  float _57;
  float _58;
  float _73;
  float _74;
  float _75;
  float _143;
  float _144;
  float _192;
  float _193;
  float _194;
  float _195;
  float _196;
  float _197;
  float _216;
  float _217;
  float _218;
  float _219;
  float _233;
  float _438;
  float _439;
  float _440;
  float _533;
  float _534;
  float _535;
  float _589;
  float _590;
  float _591;
  float _610;
  float _611;
  float _612;
  float _642;
  float _643;
  float _644;
  float _658;
  float _659;
  float _660;
  float4 _80;
  uint2 _85;
  int _102;
  float _104;
  float _105;
  float _117;
  float _125;
  int _127;
  int _131;
  bool _135;
  int _147;
  int _154;
  int _155;
  float _166;
  float _169;
  float _170;
  float4 _175;
  float4 _182;
  float4 _200;
  float _205;
  float _206;
  float _207;
  uint _220;
  float _222;
  float _235;
  bool _236;
  float _239;
  float _241;
  float _242;
  float _265;
  float _266;
  float _267;
  float _269;
  float _270;
  float _271;
  float _273;
  float _274;
  float _275;
  float _291;
  float _292;
  float _293;
  float _294;
  float _295;
  float _302;
  float _303;
  float _304;
  float _323;
  float _324;
  float _325;
  float _326;
  float _327;
  float _328;
  float _329;
  float _330;
  float _331;
  float _377;
  float _378;
  float _379;
  float _380;
  float _381;
  float _382;
  float _383;
  float _385;
  int _387;
  float _391;
  float _400;
  float _401;
  float _402;
  float _403;
  float _409;
  float _412;
  float _419;
  float _420;
  float _421;
  float _450;
  float _475;
  float _476;
  float _477;
  float _496;
  float _497;
  float _498;
  float _499;
  float _502;
  float _504;
  float _508;
  float _509;
  float _510;
  float _511;
  float _513;
  float _516;
  float _536;
  float _537;
  float _541;
  float _545;
  float _546;
  float _547;
  float _548;
  float _550;
  float _551;
  float _552;
  float _554;
  float _555;
  float _556;
  float _558;
  float _559;
  float _560;
  float _573;
  float _578;
  float _600;
  float _601;
  float _605;
  float _613;
  float _648;
  float _649;
  float _653;
  _26 = _materialIndex;
  _27 = _passIndex;
  _28 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessAfterImage_load]
  _35 = BindlessParameters_PostProcessAfterImage[((int)((uint)((uint)(select(((uint)_28 < (uint)170000), _28, 0))) + (uint)(0)))].BindlessParameters_PostProcessAfterImage._afterImageVerticalBlur;
  _36 = WaveReadLaneFirst(_35);  // [sem: bindlessParameters_PostProcessAfterImage_load_derived]
  _37 = (_36 > 0.5f);
  _38 = WaveReadLaneFirst(_26);
  // [sem: bindlessParameters_PostProcessAfterImage_load]
  _45 = BindlessParameters_PostProcessAfterImage[((int)((uint)((uint)(select(((uint)_38 < (uint)170000), _38, 0))) + (uint)(0)))].BindlessParameters_PostProcessAfterImage._afterImageRatio;
  _46 = WaveReadLaneFirst(_45);  // [sem: bindlessParameters_PostProcessAfterImage_load_derived]
  _47 = saturate(_46);  // [sem: bindlessParameters_PostProcessAfterImage_load_derived_sat]
  _49 = _viewPos.x;
  _50 = _viewPos.y;
  _51 = _viewPos.z;
  _53 = _mainPosition.x;
  _54 = _mainPosition.y;
  _55 = _mainPosition.z;
  _56 = _53 - _49;
  _57 = _54 - _50;
  _58 = _55 - _51;
  _73 = (_47 * 0.00052083336f) * (((1.0f - saturate((sqrt(((_56 * _56) + (_57 * _57)) + (_58 * _58)) + -0.5f) * 0.08f)) * select(_37, 89.0f, 59.0f)) + 1.0f);
  _74 = select(_37, 0.0f, _73);
  _75 = select(_37, _73, 0.0f);
  if (_27 == 0) {
    _80 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_85.x, _85.y);
    _102 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_85.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_85.y))))))) + 0.5f) * TEXCOORD.y)), 0)))).x) & 255;
    _104 = _customRenderPassSizeInvSize.x;
    _105 = _customRenderPassSizeInvSize.y;
    _117 = _nearFarProj.x;
    // [sem: expr_sat]
    _125 = saturate(ceil(((_117 / max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x))) + 0.05f) - (_117 / max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_104 * TEXCOORD.x)), ((int)(_105 * TEXCOORD.y)), 0)))).x)))));
    _127 = _renderPassSelfPlayer;
    if (!(_102 == _127)) {
      _131 = _renderPassTest;
      _216 = _80.x;
      _217 = _80.y;
      _218 = _80.z;
      _219 = select((_102 == _131), _125, 0.0f);
    } else {
      _216 = _80.x;
      _217 = _80.y;
      _218 = _80.z;
      _219 = _125;
    }
  } else {
    _135 = (_27 == 1);
    if (_135) {
      if (_37) {
        _143 = ((TEXCOORD.x * 3.1391647e-07f) + TEXCOORD.y);
        _144 = ((TEXCOORD.y * 3.1391647e-07f) - TEXCOORD.x);
      } else {
        _143 = TEXCOORD.x;
        _144 = TEXCOORD.y;
      }
      _147 = WaveReadLaneFirst(_26);
      // [sem: bindlessParameters_PostProcessAfterImage_load]
      _154 = BindlessParameters_PostProcessAfterImage[((int)((uint)((uint)(select(((uint)_147 < (uint)170000), _147, 0))) + (uint)(0)))].BindlessParameters_PostProcessAfterImage._afterImageNoiseTex;
      _155 = WaveReadLaneFirst(_154);  // [sem: bindlessParameters_PostProcessAfterImage_load_derived]
      _166 = (((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_155 < (uint)65000), _155, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticPointWrap, float2((_143 * 0.5f), (_144 * 4.0f))))).x) * 0.04f) + -0.02f) * _47;
      _169 = select(_37, 0.0f, _166) + TEXCOORD.x;
      _170 = select(_37, _166, 0.0f) + TEXCOORD.y;
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _175 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_169 + _74), (_170 + _75)));
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _182 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_169 - _74), (_170 - _75)));
      _192 = max(_175.w, _182.w);
      _193 = _169;
      _194 = _170;
      _195 = (_182.x + _175.x);
      _196 = (_182.y + _175.y);
      _197 = (_182.z + _175.z);
    } else {
      _192 = 0.0f;
      _193 = TEXCOORD.x;
      _194 = TEXCOORD.y;
      _195 = 0.0f;
      _196 = 0.0f;
      _197 = 0.0f;
    }
    _200 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_193, _194));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _205 = _200.x + _195;
    _206 = _200.y + _196;
    _207 = _200.z + _197;
    _216 = select(_135, (_205 * 0.33333334f), _205);
    _217 = select(_135, (_206 * 0.33333334f), _206);
    _218 = select(_135, (_207 * 0.33333334f), _207);
    _219 = max(_200.w, _192);
  }
  _220 = (uint)(SV_Position.y);
  _222 = _etcParams.y;
  if (_222 == 1.0f) {
    _233 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _220, 0)))).x) & 127)))) + 0.5f);
  } else {
    _233 = _219;
  }
  _235 = _localToneMappingParams.w;
  _236 = (_235 > 0.0f);
  if (_236) {
    _239 = _exposure0.x;
    _241 = _userImageAdjust.z;
    _242 = _241 * _239;
    _265 = _slopeParams.x;
    _266 = _slopeParams.y;
    _267 = _slopeParams.z;
    _269 = _offsetParams.x;
    _270 = _offsetParams.y;
    _271 = _offsetParams.z;
    _273 = _powerParams.x;
    _274 = _powerParams.y;
    _275 = _powerParams.z;
    _291 = exp2(log2(max(0.0f, (((_242 * max(0.0f, (((_216 * 1.70505f) - (_217 * 0.62179f)) - (_218 * 0.08326f)))) * _265) + _269))) * _273);
    _292 = exp2(log2(max(0.0f, (((max(0.0f, (((_217 * 1.1408f) - (_216 * 0.13026f)) - (_218 * 0.01055f))) * _242) * _266) + _270))) * _274);
    _293 = exp2(log2(max(0.0f, (((max(0.0f, (((_216 * -0.024f) - (_217 * 0.12897f)) + (_218 * 1.15297f))) * _242) * _267) + _271))) * _275);
    _294 = _powerParams.w;
    _295 = dot(float3(_291, _292, _293), float3(0.212671f, 0.71516f, 0.072169f));
    _302 = ((_291 - _295) * _294) + _295;
    _303 = ((_292 - _295) * _294) + _295;
    _304 = ((_293 - _295) * _294) + _295;
    _323 = min(max(log2(mad(_304, 0.079223745f, mad(_303, 0.0784336f, (_302 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _324 = min(max(log2(mad(_304, 0.07916613f, mad(_303, 0.87846863f, (_302 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _325 = min(max(log2(mad(_304, 0.879143f, mad(_303, 0.0784336f, (_302 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _326 = _323 * 0.060606062f;
    _327 = _324 * 0.060606062f;
    _328 = _325 * 0.060606062f;
    _329 = _326 * _326;
    _330 = _327 * _327;
    _331 = _328 * _328;
    _377 = min(0.0f, (-0.0f - (((_323 * 0.0072181816f) + ((_329 * 0.4298f) + (((_329 * _329) * ((31.96f - (_323 * 2.4327273f)) + (_329 * 15.5f))) - ((_323 * 0.41624245f) * _329)))) + -0.00232f)));
    _378 = min(0.0f, (-0.0f - (((_324 * 0.0072181816f) + ((_330 * 0.4298f) + (((_330 * _330) * ((31.96f - (_324 * 2.4327273f)) + (_330 * 15.5f))) - ((_324 * 0.41624245f) * _330)))) + -0.00232f)));
    _379 = min(0.0f, (-0.0f - (((_325 * 0.0072181816f) + ((_331 * 0.4298f) + (((_331 * _331) * ((31.96f - (_325 * 2.4327273f)) + (_331 * 15.5f))) - ((_325 * 0.41624245f) * _331)))) + -0.00232f)));
    _380 = -0.0f - _377;
    _381 = -0.0f - _378;
    _382 = -0.0f - _379;
    _383 = dot(float3(_380, _381, _382), float3(0.2126f, 0.7152f, 0.0722f));
    _385 = _exposure2.x;
    _387 = _nightToneParm;
    if (_387 == 1) {
      _391 = _time.w;
      _400 = exp2(exp2(log2(abs((_391 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _401 = -0.79999995f / _400;
      _402 = -1.2f / _400;
      _403 = 0.20000005f / _400;
      _409 = saturate((_385 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _412 = saturate((_385 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _419 = (_401 + 1.4f) + (_412 * (-0.39999998f - _401));
      _420 = (_402 + 1.6f) + (_412 * (-0.6f - _402));
      _421 = (_403 + 0.9f) + (_412 * (0.5f - _403));
      _438 = (lerp(_420, 1.2f, _409));  // [sem: blended]
      _439 = (lerp(_419, 1.0f, _409));  // [sem: blended]
      _440 = (lerp(_421, 1.4f, _409));  // [sem: blended]
    } else {
      _438 = ((saturate((_385 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _439 = 1.0f;  // [sem: blended]
      _440 = 1.4f;  // [sem: blended]
    }
    _450 = 1.0f - _438;
    _475 = ((exp2(log2(((saturate((_377 * _377) * _380) * _450) + _438) * _380) * _439) - _383) * _440) + _383;
    _476 = ((exp2(log2(((saturate((_378 * _378) * _381) * _450) + _438) * _381) * _439) - _383) * _440) + _383;
    _477 = ((exp2(log2(((saturate((_379 * _379) * _382) * _450) + _438) * _382) * _439) - _383) * _440) + _383;
    _496 = saturate(exp2(log2(mad(_477, -0.09902974f, mad(_476, -0.09802088f, (_475 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _497 = saturate(exp2(log2(mad(_477, -0.098961174f, mad(_476, 1.1519032f, (_475 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _498 = saturate(exp2(log2(mad(_477, 1.1510737f, mad(_476, -0.09804345f, (_475 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _499 = _etcParams.z;
    if (_499 == 0.0f) {
      _502 = _etcParams.w;
      _504 = 1.0f - abs(_502);
      _508 = saturate(_502);  // [sem: _502_sat]
      _509 = (_504 * _496) + _508;
      _510 = (_504 * _497) + _508;
      _511 = (_504 * _498) + _508;
      _513 = _colorGradingParams.w;
      if (_513 > 0.0f) {
        _516 = saturate(_513);  // [sem: _513_sat]
        _533 = (((max(0.0f, (1.0f - _509)) - _509) * _516) + _509);
        _534 = (((max(0.0f, (1.0f - _510)) - _510) * _516) + _510);
        _535 = (((max(0.0f, (1.0f - _511)) - _511) * _516) + _511);
      } else {
        _533 = _509;
        _534 = _510;
        _535 = _511;
      }
      _536 = _userImageAdjust.x;
      _537 = _userImageAdjust.y;
      _541 = _537 + 1.0f;
      _545 = _536 + 0.5f;
      _546 = ((_533 + -0.5f) * _541) + _545;
      _547 = ((_534 + -0.5f) * _541) + _545;
      _548 = ((_535 + -0.5f) * _541) + _545;
      _550 = _colorBlind0.x;
      _551 = _colorBlind0.y;
      _552 = _colorBlind0.z;
      _554 = _colorBlind1.x;
      _555 = _colorBlind1.y;
      _556 = _colorBlind1.z;
      _558 = _colorBlind2.x;
      _559 = _colorBlind2.y;
      _560 = _colorBlind2.z;
      _573 = _userImageAdjust.w;
      _578 = 2.2f / ((min(max(_573, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _589 = exp2(log2(saturate(mad(_552, _548, mad(_551, _547, (_550 * _546))))) * _578);
      _590 = exp2(log2(saturate(mad(_556, _548, mad(_555, _547, (_554 * _546))))) * _578);
      _591 = exp2(log2(saturate(mad(_560, _548, mad(_559, _547, (_558 * _546))))) * _578);
    } else {
      _589 = _496;
      _590 = _497;
      _591 = _498;
    }
  } else {
    _589 = _216;
    _590 = _217;
    _591 = _218;
  }
  if (_222 > 1.0f) {
    _600 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _601 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _605 = saturate(1.0f - (dot(float2(_600, _601), float2(_600, _601)) * saturate(_222 + -1.0f)));  // [sem: expr_sat]
    _610 = (_605 * _589);
    _611 = (_605 * _590);
    _612 = (_605 * _591);
  } else {
    _610 = _589;
    _611 = _590;
    _612 = _591;
  }
  _613 = _etcParams.z;
  if (and(_236, (_613 > 0.0f))) {
    _642 = select((_610 <= 0.0031308f), (_610 * 12.92f), (((pow(_610, 0.41666666f)) * 1.055f) + -0.055f));
    _643 = select((_611 <= 0.0031308f), (_611 * 12.92f), (((pow(_611, 0.41666666f)) * 1.055f) + -0.055f));
    _644 = select((_612 <= 0.0031308f), (_612 * 12.92f), (((pow(_612, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _642 = _610;
    _643 = _611;
    _644 = _612;
  }
  if (!(!(_222 >= 1.0f))) {
    _648 = _viewDir.w;
    _649 = (float)((uint)((uint)(_220)));
    if (!(_649 < _648)) {
      _653 = _screenSizeAndInvSize.y;
      if (!(_649 >= (_653 - _648))) {
        _658 = _642;
        _659 = _643;
        _660 = _644;
      } else {
        _658 = 0.0f;
        _659 = 0.0f;
        _660 = 0.0f;
      }
    } else {
      _658 = 0.0f;
      _659 = 0.0f;
      _660 = 0.0f;
    }
  } else {
    _658 = _642;
    _659 = _643;
    _660 = _644;
  }
  SV_Target.x = _658;
  SV_Target.y = _659;
  SV_Target.z = _660;
  SV_Target.w = _233;
  return SV_Target;
}
