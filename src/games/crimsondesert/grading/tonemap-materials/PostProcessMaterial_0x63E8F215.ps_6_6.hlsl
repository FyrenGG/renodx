struct PostProcessVHSNoiseStruct {
  float _VHSNoiseProgress;
  float _timeSpeed;
  float _largeNoiseThreshold;
  float _largeNoiseDarkness;
  float _smallNoiseAmplitude;
  float _randomJitterThreshold;
  float _scanlineDarkness;
  float _vignetteRatio;
  float _vignetteWidth;
  float3 _slopeRGB;
  float _saturationRatio;
  float _chromaticAberrationRatio;
  uint _noiseTexture;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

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

cbuffer __3__1__0__0__PostProcessSizeConstant : register(b1, space1) {
  float4 _srcTargetSizeAndInv : packoffset(c000.x);
  float4 _destTargetSizAndInv : packoffset(c001.x);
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

struct BindlessParameters_PostProcessVHSNoise {
  PostProcessVHSNoiseStruct BindlessParameters_PostProcessVHSNoise;
};

typedef BindlessParameters_PostProcessVHSNoise BindlessParameters_PostProcessVHSNoise_t;
ConstantBuffer<BindlessParameters_PostProcessVHSNoise_t> BindlessParameters_PostProcessVHSNoise[] : register(b0, space100);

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
  int _24;
  float4 _27;
  float _37;
  float _38;
  float _39;
  float _64;
  float _65;
  float _66;
  int _67;
  float _74;
  float _75;
  float _260;
  float _261;
  float _262;
  float _474;
  float _475;
  float _476;
  float _490;
  float _695;
  float _696;
  float _697;
  float _790;
  float _791;
  float _792;
  float _846;
  float _847;
  float _848;
  float _867;
  float _868;
  float _869;
  float _899;
  float _900;
  float _901;
  float _915;
  float _916;
  float _917;
  int _79;
  float _86;
  float _87;
  float _89;
  float4 _92;
  float _103;
  float _104;
  float _105;
  float _127;
  float _131;
  float _134;
  float4 _136;
  float _146;
  float _147;
  float _148;
  float _170;
  float _171;
  float _172;
  float _173;
  float _174;
  float _175;
  int _176;
  float _183;
  float _184;
  float _185;
  int _189;
  float _192;
  float _193;
  float _201;
  float _202;
  float _204;
  float _214;
  float _227;
  float _240;
  float _252;
  float _264;
  int _267;
  int _274;
  int _275;
  float _286;
  float _287;
  float _294;
  int _308;
  float _315;
  float _316;
  float _317;
  int _318;
  float _325;
  float _326;
  float _334;
  float _344;
  float _345;
  float _346;
  int _347;
  float _354;
  float _355;
  float _356;
  float _357;
  float _358;
  float _359;
  float _369;
  float _370;
  float _371;
  int _372;
  float _379;
  float _380;
  float _381;
  float _397;
  float _398;
  float _399;
  float _403;
  int _406;
  int _413;
  int _414;
  int _422;
  float _429;
  float _430;
  float _432;
  int _433;
  float _440;
  float _441;
  float _450;
  float _453;
  float _454;
  float _466;
  uint _477;
  float _479;
  float _492;
  bool _493;
  float _496;
  float _498;
  float _499;
  float _522;
  float _523;
  float _524;
  float _526;
  float _527;
  float _528;
  float _530;
  float _531;
  float _532;
  float _548;
  float _549;
  float _550;
  float _551;
  float _552;
  float _559;
  float _560;
  float _561;
  float _580;
  float _581;
  float _582;
  float _583;
  float _584;
  float _585;
  float _586;
  float _587;
  float _588;
  float _634;
  float _635;
  float _636;
  float _637;
  float _638;
  float _639;
  float _640;
  float _642;
  int _644;
  float _648;
  float _657;
  float _658;
  float _659;
  float _660;
  float _666;
  float _669;
  float _676;
  float _677;
  float _678;
  float _707;
  float _732;
  float _733;
  float _734;
  float _753;
  float _754;
  float _755;
  float _756;
  float _759;
  float _761;
  float _765;
  float _766;
  float _767;
  float _768;
  float _770;
  float _773;
  float _793;
  float _794;
  float _798;
  float _802;
  float _803;
  float _804;
  float _805;
  float _807;
  float _808;
  float _809;
  float _811;
  float _812;
  float _813;
  float _815;
  float _816;
  float _817;
  float _830;
  float _835;
  float _857;
  float _858;
  float _862;
  float _870;
  float _905;
  float _906;
  float _910;
  float _927;
  float _928;
  float _929;
  _24 = _materialIndex;
  _27 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _37 = (pow(_27.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _38 = (pow(_27.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _39 = (pow(_27.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _64 = exp2(log2(max(0.0f, (_37 + -0.8359375f)) / (18.851562f - (_37 * 18.6875f))) * 6.277395f) * 10000.0f;
  _65 = exp2(log2(max(0.0f, (_38 + -0.8359375f)) / (18.851562f - (_38 * 18.6875f))) * 6.277395f) * 10000.0f;
  _66 = exp2(log2(max(0.0f, (_39 + -0.8359375f)) / (18.851562f - (_39 * 18.6875f))) * 6.277395f) * 10000.0f;
  _67 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessVHSNoise_load]
  _74 = BindlessParameters_PostProcessVHSNoise[((int)((uint)((uint)(select(((uint)_67 < (uint)170000), _67, 0))) + (uint)(0)))].BindlessParameters_PostProcessVHSNoise._VHSNoiseProgress;
  _75 = WaveReadLaneFirst(_74);  // [sem: bindlessParameters_PostProcessVHSNoise_load_derived]
  [branch]
  if (!(_75 < 0.001f)) {
    _79 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessVHSNoise_load]
    _86 = BindlessParameters_PostProcessVHSNoise[((int)((uint)((uint)(select(((uint)_79 < (uint)170000), _79, 0))) + (uint)(0)))].BindlessParameters_PostProcessVHSNoise._timeSpeed;
    _87 = WaveReadLaneFirst(_86);  // [sem: bindlessParameters_PostProcessVHSNoise_load_derived]
    _89 = _srcTargetSizeAndInv.y;
    // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _92 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
    _103 = (pow(_92.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _104 = (pow(_92.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _105 = (pow(_92.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _127 = exp2(log2(max(0.0f, (_103 + -0.8359375f)) / (18.851562f - (_103 * 18.6875f))) * 6.277395f);
    _131 = (exp2(log2(max(0.0f, (_104 + -0.8359375f)) / (18.851562f - (_104 * 18.6875f))) * 6.277395f) + _127) + exp2(log2(max(0.0f, (_105 + -0.8359375f)) / (18.851562f - (_105 * 18.6875f))) * 6.277395f);
    _134 = TEXCOORD.x - ((_131 * _131) * 1e+06f);
    _136 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_134, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _146 = (pow(_136.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _147 = (pow(_136.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _148 = (pow(_136.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _170 = exp2(log2(max(0.0f, (_146 + -0.8359375f)) / (18.851562f - (_146 * 18.6875f))) * 6.277395f);
    _171 = exp2(log2(max(0.0f, (_147 + -0.8359375f)) / (18.851562f - (_147 * 18.6875f))) * 6.277395f);
    _172 = exp2(log2(max(0.0f, (_148 + -0.8359375f)) / (18.851562f - (_148 * 18.6875f))) * 6.277395f);
    _173 = _170 * 10000.0f;
    _174 = _171 * 10000.0f;
    _175 = _172 * 10000.0f;
    _176 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessVHSNoise_load]
    _183 = BindlessParameters_PostProcessVHSNoise[((int)((uint)((uint)(select(((uint)_176 < (uint)170000), _176, 0))) + (uint)(0)))].BindlessParameters_PostProcessVHSNoise._chromaticAberrationRatio;
    _184 = WaveReadLaneFirst(_183);  // [sem: bindlessParameters_PostProcessVHSNoise_load_derived]
    _185 = saturate(_184);  // [sem: bindlessParameters_PostProcessVHSNoise_load_derived_sat]
    if (!(!(_185 >= 0.001f))) {
      _189 = _enableChromaticAberration;
      [branch]
      if (!(_189 == 0)) {
        _192 = _134 + -0.5f;
        _193 = TEXCOORD.y + -0.5f;
        _201 = rsqrt(dot(float2(_192, _193), float2(_192, _193))) * (sqrt((_192 * _192) + (_193 * _193)) * 0.01f);  // [sem: invLength]
        _202 = _201 * _192;
        _204 = _201 * _193;
        _214 = exp2(log2(((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_134 - _202), (TEXCOORD.y - _204))))).x) * 0.012683313f);
        _227 = exp2(log2(((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_134, TEXCOORD.y)))).y) * 0.012683313f);
        _240 = exp2(log2(((float4)(__3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((_202 + _134), (_204 + TEXCOORD.y))))).z) * 0.012683313f);
        _252 = _185 * 10000.0f;
        _260 = (((exp2(log2(max(0.0f, (_214 + -0.8359375f)) / (18.851562f - (_214 * 18.6875f))) * 6.277395f) - _170) * _252) + _173);
        _261 = (((exp2(log2(max(0.0f, (_227 + -0.8359375f)) / (18.851562f - (_227 * 18.6875f))) * 6.277395f) - _171) * _252) + _174);
        _262 = (((exp2(log2(max(0.0f, (_240 + -0.8359375f)) / (18.851562f - (_240 * 18.6875f))) * 6.277395f) - _172) * _252) + _175);
      } else {
        _260 = _173;
        _261 = _174;
        _262 = _175;
      }
    } else {
      _260 = _173;
      _261 = _174;
      _262 = _175;
    }
    _264 = _time.x;
    _267 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessVHSNoise_load]
    _274 = BindlessParameters_PostProcessVHSNoise[((int)((uint)((uint)(select(((uint)_267 < (uint)170000), _267, 0))) + (uint)(0)))].BindlessParameters_PostProcessVHSNoise._noiseTexture;
    _275 = WaveReadLaneFirst(_274);  // [sem: bindlessParameters_PostProcessVHSNoise_load_derived]
    _286 = _time.x;
    _287 = _286 * 0.02f;
    _294 = ((sin(_287) * (sin(_287 + 7.13f) + 0.5f)) + TEXCOORD.y) * _89;
    _308 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessVHSNoise_load]
    _315 = BindlessParameters_PostProcessVHSNoise[((int)((uint)((uint)(select(((uint)_308 < (uint)170000), _308, 0))) + (uint)(0)))].BindlessParameters_PostProcessVHSNoise._scanlineDarkness;
    _316 = WaveReadLaneFirst(_315);  // [sem: bindlessParameters_PostProcessVHSNoise_load_derived]
    _317 = ((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_275 < (uint)65000), _275, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(TEXCOORD.x, (TEXCOORD.y - (_264 * 0.025f)))))).x) * 0.5f) * _316;
    _318 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessVHSNoise_load]
    _325 = BindlessParameters_PostProcessVHSNoise[((int)((uint)((uint)(select(((uint)_318 < (uint)170000), _318, 0))) + (uint)(0)))].BindlessParameters_PostProcessVHSNoise._largeNoiseDarkness;
    _326 = WaveReadLaneFirst(_325);  // [sem: bindlessParameters_PostProcessVHSNoise_load_derived]
    _334 = 1.0f - (((saturate((_92.w * 10000.0f) * _127) * (_326 - _317)) + _317) * (1.0f - abs(sin((_294 * 3.1415927f) * ((frac(sin(dot(float2(floor(_294 * 0.06f), 17.0f), float2(127.1f, 311.7f))) * 437.545f) * 0.072f) + 0.048f)))));
    _344 = (((_334 * _260) - _64) * _75) + _64;
    _345 = (((_334 * _261) - _65) * _75) + _65;
    _346 = (((_334 * _262) - _66) * _75) + _66;
    _347 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessVHSNoise_load]
    _354 = BindlessParameters_PostProcessVHSNoise[((int)((uint)((uint)(select(((uint)_347 < (uint)170000), _347, 0))) + (uint)(0)))].BindlessParameters_PostProcessVHSNoise._slopeRGB.x;
    // [sem: bindlessParameters_PostProcessVHSNoise_load]
    _355 = BindlessParameters_PostProcessVHSNoise[((int)((uint)((uint)(select(((uint)_347 < (uint)170000), _347, 0))) + (uint)(0)))].BindlessParameters_PostProcessVHSNoise._slopeRGB.y;
    // [sem: bindlessParameters_PostProcessVHSNoise_load]
    _356 = BindlessParameters_PostProcessVHSNoise[((int)((uint)((uint)(select(((uint)_347 < (uint)170000), _347, 0))) + (uint)(0)))].BindlessParameters_PostProcessVHSNoise._slopeRGB.z;
    _357 = WaveReadLaneFirst(_354);  // [sem: bindlessParameters_PostProcessVHSNoise_load_derived]
    _358 = WaveReadLaneFirst(_355);  // [sem: bindlessParameters_PostProcessVHSNoise_load_derived]
    _359 = WaveReadLaneFirst(_356);  // [sem: bindlessParameters_PostProcessVHSNoise_load_derived]
    _369 = (((_344 * _357) - _344) * _75) + _344;
    _370 = (((_345 * _358) - _345) * _75) + _345;
    _371 = (((_346 * _359) - _346) * _75) + _346;
    _372 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessVHSNoise_load]
    _379 = BindlessParameters_PostProcessVHSNoise[((int)((uint)((uint)(select(((uint)_372 < (uint)170000), _372, 0))) + (uint)(0)))].BindlessParameters_PostProcessVHSNoise._saturationRatio;
    _380 = WaveReadLaneFirst(_379);  // [sem: bindlessParameters_PostProcessVHSNoise_load_derived]
    _381 = dot(float3(_369, _370, _371), float3(0.2126f, 0.7152f, 0.0722f));
    _397 = (((_381 - _369) + ((_369 - _381) * _380)) * _75) + _369;
    _398 = (((_381 - _370) + ((_370 - _381) * _380)) * _75) + _370;
    _399 = (((_381 - _371) + ((_371 - _381) * _380)) * _75) + _371;
    _403 = _time.x;
    _406 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessVHSNoise_load]
    _413 = BindlessParameters_PostProcessVHSNoise[((int)((uint)((uint)(select(((uint)_406 < (uint)170000), _406, 0))) + (uint)(0)))].BindlessParameters_PostProcessVHSNoise._noiseTexture;
    _414 = WaveReadLaneFirst(_413);  // [sem: bindlessParameters_PostProcessVHSNoise_load_derived]
    _422 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessVHSNoise_load]
    _429 = BindlessParameters_PostProcessVHSNoise[((int)((uint)((uint)(select(((uint)_422 < (uint)170000), _422, 0))) + (uint)(0)))].BindlessParameters_PostProcessVHSNoise._vignetteRatio;
    _430 = WaveReadLaneFirst(_429);  // [sem: bindlessParameters_PostProcessVHSNoise_load_derived]
    _432 = saturate(_430 * _75);  // [sem: expr_sat]
    _433 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessVHSNoise_load]
    _440 = BindlessParameters_PostProcessVHSNoise[((int)((uint)((uint)(select(((uint)_433 < (uint)170000), _433, 0))) + (uint)(0)))].BindlessParameters_PostProcessVHSNoise._vignetteWidth;
    _441 = WaveReadLaneFirst(_440);  // [sem: bindlessParameters_PostProcessVHSNoise_load_derived]
    [branch]
    if (!(!(_432 >= 0.001f))) {
      _450 = (1.0f - _441) * 0.5f;
      _453 = max((abs(TEXCOORD.x + -0.5f) - _450), 0.0f);
      _454 = max((abs(TEXCOORD.y + -0.5f) - _450), 0.0f);
      _466 = saturate(saturate(saturate(sqrt((_454 * _454) + (_453 * _453)) * 1.25f) * 2.0f) - ((((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_414 < (uint)65000), _414, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((TEXCOORD.x * 4.0f), ((_403 * 0.02f) + (TEXCOORD.y * 4.0f)))))).x) * 0.1f)) * _432;
      _474 = (_397 - (_466 * _397));
      _475 = (_398 - (_466 * _398));
      _476 = (_399 - (_466 * _399));
    } else {
      _474 = _397;
      _475 = _398;
      _476 = _399;
    }
  } else {
    _474 = _64;
    _475 = _65;
    _476 = _66;
  }
  _477 = (uint)(SV_Position.y);
  _479 = _etcParams.y;
  if (_479 == 1.0f) {
    _490 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _477, 0)))).x) & 127)))) + 0.5f);
  } else {
    _490 = 1.0f;
  }
  _492 = _localToneMappingParams.w;
  _493 = (_492 > 0.0f);
  if (_493) {
    _496 = _exposure0.x;
    _498 = _userImageAdjust.z;
    _499 = _498 * _496;
    _522 = _slopeParams.x;
    _523 = _slopeParams.y;
    _524 = _slopeParams.z;
    _526 = _offsetParams.x;
    _527 = _offsetParams.y;
    _528 = _offsetParams.z;
    _530 = _powerParams.x;
    _531 = _powerParams.y;
    _532 = _powerParams.z;
    _548 = exp2(log2(max(0.0f, (((_499 * max(0.0f, (((_474 * 1.70505f) - (_475 * 0.62179f)) - (_476 * 0.08326f)))) * _522) + _526))) * _530);
    _549 = exp2(log2(max(0.0f, (((max(0.0f, (((_475 * 1.1408f) - (_474 * 0.13026f)) - (_476 * 0.01055f))) * _499) * _523) + _527))) * _531);
    _550 = exp2(log2(max(0.0f, (((max(0.0f, (((_474 * -0.024f) - (_475 * 0.12897f)) + (_476 * 1.15297f))) * _499) * _524) + _528))) * _532);
    _551 = _powerParams.w;
    _552 = dot(float3(_548, _549, _550), float3(0.212671f, 0.71516f, 0.072169f));
    _559 = ((_548 - _552) * _551) + _552;
    _560 = ((_549 - _552) * _551) + _552;
    _561 = ((_550 - _552) * _551) + _552;
    _580 = min(max(log2(mad(_561, 0.079223745f, mad(_560, 0.0784336f, (_559 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _581 = min(max(log2(mad(_561, 0.07916613f, mad(_560, 0.87846863f, (_559 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _582 = min(max(log2(mad(_561, 0.879143f, mad(_560, 0.0784336f, (_559 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _583 = _580 * 0.060606062f;
    _584 = _581 * 0.060606062f;
    _585 = _582 * 0.060606062f;
    _586 = _583 * _583;
    _587 = _584 * _584;
    _588 = _585 * _585;
    _634 = min(0.0f, (-0.0f - (((_580 * 0.0072181816f) + ((_586 * 0.4298f) + (((_586 * _586) * ((31.96f - (_580 * 2.4327273f)) + (_586 * 15.5f))) - ((_580 * 0.41624245f) * _586)))) + -0.00232f)));
    _635 = min(0.0f, (-0.0f - (((_581 * 0.0072181816f) + ((_587 * 0.4298f) + (((_587 * _587) * ((31.96f - (_581 * 2.4327273f)) + (_587 * 15.5f))) - ((_581 * 0.41624245f) * _587)))) + -0.00232f)));
    _636 = min(0.0f, (-0.0f - (((_582 * 0.0072181816f) + ((_588 * 0.4298f) + (((_588 * _588) * ((31.96f - (_582 * 2.4327273f)) + (_588 * 15.5f))) - ((_582 * 0.41624245f) * _588)))) + -0.00232f)));
    _637 = -0.0f - _634;
    _638 = -0.0f - _635;
    _639 = -0.0f - _636;
    _640 = dot(float3(_637, _638, _639), float3(0.2126f, 0.7152f, 0.0722f));
    _642 = _exposure2.x;
    _644 = _nightToneParm;
    if (_644 == 1) {
      _648 = _time.w;
      _657 = exp2(exp2(log2(abs((_648 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _658 = -0.79999995f / _657;
      _659 = -1.2f / _657;
      _660 = 0.20000005f / _657;
      _666 = saturate((_642 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _669 = saturate((_642 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _676 = (_658 + 1.4f) + (_669 * (-0.39999998f - _658));
      _677 = (_659 + 1.6f) + (_669 * (-0.6f - _659));
      _678 = (_660 + 0.9f) + (_669 * (0.5f - _660));
      _695 = (lerp(_677, 1.2f, _666));  // [sem: blended]
      _696 = (lerp(_676, 1.0f, _666));  // [sem: blended]
      _697 = (lerp(_678, 1.4f, _666));  // [sem: blended]
    } else {
      _695 = ((saturate((_642 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _696 = 1.0f;  // [sem: blended]
      _697 = 1.4f;  // [sem: blended]
    }
    _707 = 1.0f - _695;
    _732 = ((exp2(log2(((saturate((_634 * _634) * _637) * _707) + _695) * _637) * _696) - _640) * _697) + _640;
    _733 = ((exp2(log2(((saturate((_635 * _635) * _638) * _707) + _695) * _638) * _696) - _640) * _697) + _640;
    _734 = ((exp2(log2(((saturate((_636 * _636) * _639) * _707) + _695) * _639) * _696) - _640) * _697) + _640;
    _753 = saturate(exp2(log2(mad(_734, -0.09902974f, mad(_733, -0.09802088f, (_732 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _754 = saturate(exp2(log2(mad(_734, -0.098961174f, mad(_733, 1.1519032f, (_732 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _755 = saturate(exp2(log2(mad(_734, 1.1510737f, mad(_733, -0.09804345f, (_732 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _756 = _etcParams.z;
    if (_756 == 0.0f) {
      _759 = _etcParams.w;
      _761 = 1.0f - abs(_759);
      _765 = saturate(_759);  // [sem: _759_sat]
      _766 = (_761 * _753) + _765;
      _767 = (_761 * _754) + _765;
      _768 = (_761 * _755) + _765;
      _770 = _colorGradingParams.w;
      if (_770 > 0.0f) {
        _773 = saturate(_770);  // [sem: _770_sat]
        _790 = (((max(0.0f, (1.0f - _766)) - _766) * _773) + _766);
        _791 = (((max(0.0f, (1.0f - _767)) - _767) * _773) + _767);
        _792 = (((max(0.0f, (1.0f - _768)) - _768) * _773) + _768);
      } else {
        _790 = _766;
        _791 = _767;
        _792 = _768;
      }
      _793 = _userImageAdjust.x;
      _794 = _userImageAdjust.y;
      _798 = _794 + 1.0f;
      _802 = _793 + 0.5f;
      _803 = ((_790 + -0.5f) * _798) + _802;
      _804 = ((_791 + -0.5f) * _798) + _802;
      _805 = ((_792 + -0.5f) * _798) + _802;
      _807 = _colorBlind0.x;
      _808 = _colorBlind0.y;
      _809 = _colorBlind0.z;
      _811 = _colorBlind1.x;
      _812 = _colorBlind1.y;
      _813 = _colorBlind1.z;
      _815 = _colorBlind2.x;
      _816 = _colorBlind2.y;
      _817 = _colorBlind2.z;
      _830 = _userImageAdjust.w;
      _835 = 2.2f / ((min(max(_830, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _846 = exp2(log2(saturate(mad(_809, _805, mad(_808, _804, (_807 * _803))))) * _835);
      _847 = exp2(log2(saturate(mad(_813, _805, mad(_812, _804, (_811 * _803))))) * _835);
      _848 = exp2(log2(saturate(mad(_817, _805, mad(_816, _804, (_815 * _803))))) * _835);
    } else {
      _846 = _753;
      _847 = _754;
      _848 = _755;
    }
  } else {
    _846 = _474;
    _847 = _475;
    _848 = _476;
  }
  if (_479 > 1.0f) {
    _857 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _858 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _862 = saturate(1.0f - (dot(float2(_857, _858), float2(_857, _858)) * saturate(_479 + -1.0f)));  // [sem: expr_sat]
    _867 = (_862 * _846);
    _868 = (_862 * _847);
    _869 = (_862 * _848);
  } else {
    _867 = _846;
    _868 = _847;
    _869 = _848;
  }
  _870 = _etcParams.z;
  if (and(_493, (_870 > 0.0f))) {
    _899 = select((_867 <= 0.0031308f), (_867 * 12.92f), (((pow(_867, 0.41666666f)) * 1.055f) + -0.055f));
    _900 = select((_868 <= 0.0031308f), (_868 * 12.92f), (((pow(_868, 0.41666666f)) * 1.055f) + -0.055f));
    _901 = select((_869 <= 0.0031308f), (_869 * 12.92f), (((pow(_869, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _899 = _867;
    _900 = _868;
    _901 = _869;
  }
  if (!(!(_479 >= 1.0f))) {
    _905 = _viewDir.w;
    _906 = (float)((uint)((uint)(_477)));
    if (!(_906 < _905)) {
      _910 = _screenSizeAndInvSize.y;
      if (!(_906 >= (_910 - _905))) {
        _915 = _899;
        _916 = _900;
        _917 = _901;
      } else {
        _915 = 0.0f;
        _916 = 0.0f;
        _917 = 0.0f;
      }
    } else {
      _915 = 0.0f;
      _916 = 0.0f;
      _917 = 0.0f;
    }
  } else {
    _915 = _899;
    _916 = _900;
    _917 = _901;
  }
  _927 = exp2(log2(_915 * 0.0001f) * 0.15930176f);
  _928 = exp2(log2(_916 * 0.0001f) * 0.15930176f);
  _929 = exp2(log2(_917 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_927 * 18.6875f) + 1.0f)) * ((_927 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_928 * 18.6875f) + 1.0f)) * ((_928 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_929 * 18.6875f) + 1.0f)) * ((_929 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _490;
  return SV_Target;
}
