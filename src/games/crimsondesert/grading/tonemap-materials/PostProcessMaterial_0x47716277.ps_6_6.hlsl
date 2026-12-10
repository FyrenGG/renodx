struct PostProcessEdgeBlur_CDStruct {
  float _edgeBlurRatio;
  float _edgeBlurShiftValue;
  float _edgeBlurBrightness;
  float _fishEyeMaxPower;
  uint _edgeBlurNoiseTex;
  float _edgeBlurNoiseIntensity;
  float _edgeBlurNoiseOffset;
  float2 _edgeBlurNoiseScale;
  float2 _edgeBlurNoiseSpeed;
  float _edgeBlurNoiseDissolve;
  float _useTargetFocusDir;
  float3 _targetFocusPositionOffset;
  uint _debugMode;
  float _targetFocusCenterMask;
  float _targetFocusCenterMaskEdgeThickness;
  float _targetFocusCenterMaskPower;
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

struct BindlessParameters_PostProcessEdgeBlur_CD {
  PostProcessEdgeBlur_CDStruct BindlessParameters_PostProcessEdgeBlur_CD;
};

typedef BindlessParameters_PostProcessEdgeBlur_CD BindlessParameters_PostProcessEdgeBlur_CD_t;
ConstantBuffer<BindlessParameters_PostProcessEdgeBlur_CD_t> BindlessParameters_PostProcessEdgeBlur_CD[] : register(b0, space100);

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
  float _26;
  float _27;
  float _28;
  int _29;
  float _36;
  float _37;
  float _92;
  float _93;
  float _96;
  float _97;
  float _400;
  float _401;
  float _485;
  float _492;
  float _512;
  float _515;
  float _516;
  float _543;
  float _546;
  float _547;
  float _548;
  float _549;
  float _550;
  float _551;
  float _575;
  float _780;
  float _781;
  float _782;
  float _875;
  float _876;
  float _877;
  float _931;
  float _932;
  float _933;
  float _952;
  float _953;
  float _954;
  float _984;
  float _985;
  float _986;
  float _1000;
  float _1001;
  float _1002;
  float _44;
  float _46;
  float _48;
  float _51;
  float _52;
  float _53;
  float _54;
  float _58;
  float _63;
  float _67;
  float _76;
  float _78;
  float _82;
  float _86;
  float4 _100;
  float _110;
  float _111;
  float _112;
  float _134;
  float _135;
  float _136;
  float _137;
  float _138;
  float _139;
  int _140;
  float _147;
  float _148;
  int _149;
  float _156;
  float _157;
  float4 _164;
  float _175;
  float _176;
  float _177;
  int _203;
  float _210;
  float _211;
  float _212;
  float _229;
  float _230;
  float _231;
  int _232;
  float _239;
  float _240;
  float _241;
  float _242;
  float _243;
  float _244;
  float _249;
  float _250;
  float _251;
  float _252;
  float _253;
  float _254;
  float _256;
  float _257;
  float _259;
  float _261;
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
  float _300;
  float _301;
  float _302;
  float _303;
  float _305;
  float _306;
  float _307;
  float _308;
  float _309;
  float _311;
  float _312;
  float _313;
  float _314;
  float _315;
  float _316;
  float _317;
  float _318;
  float _327;
  float _331;
  float _335;
  float _337;
  float _338;
  float _340;
  float _342;
  bool _343;
  bool _344;
  bool _345;
  bool _346;
  float _347;
  int _348;
  float _355;
  float _356;
  float _357;
  float _358;
  int _362;
  float _369;
  float _370;
  int _386;
  float _393;
  float _394;
  float _395;
  float _396;
  float _403;
  int _404;
  float _411;
  float _412;
  float _413;
  float _414;
  int _419;
  int _426;
  int _427;
  float4 _434;
  float _439;
  float _440;
  int _445;
  float _452;
  float _453;
  int _454;
  float _461;
  float _462;
  float _463;
  int _464;
  float _471;
  float _472;
  bool _486;
  int _494;
  int _501;
  int _502;
  int _517;
  float _524;
  float _525;
  int _528;
  float _535;
  float _536;
  float _552;
  float _559;
  float _560;
  float _561;
  uint _562;
  float _564;
  float _577;
  bool _578;
  float _581;
  float _583;
  float _584;
  float _607;
  float _608;
  float _609;
  float _611;
  float _612;
  float _613;
  float _615;
  float _616;
  float _617;
  float _633;
  float _634;
  float _635;
  float _636;
  float _637;
  float _644;
  float _645;
  float _646;
  float _665;
  float _666;
  float _667;
  float _668;
  float _669;
  float _670;
  float _671;
  float _672;
  float _673;
  float _719;
  float _720;
  float _721;
  float _722;
  float _723;
  float _724;
  float _725;
  float _727;
  int _729;
  float _733;
  float _742;
  float _743;
  float _744;
  float _745;
  float _751;
  float _754;
  float _761;
  float _762;
  float _763;
  float _792;
  float _817;
  float _818;
  float _819;
  float _838;
  float _839;
  float _840;
  float _841;
  float _844;
  float _846;
  float _850;
  float _851;
  float _852;
  float _853;
  float _855;
  float _858;
  float _878;
  float _879;
  float _883;
  float _887;
  float _888;
  float _889;
  float _890;
  float _892;
  float _893;
  float _894;
  float _896;
  float _897;
  float _898;
  float _900;
  float _901;
  float _902;
  float _915;
  float _920;
  float _942;
  float _943;
  float _947;
  float _955;
  float _990;
  float _991;
  float _995;
  float _1012;
  float _1013;
  float _1014;
  _24 = _materialIndex;
  _26 = _screenSizeAndInvSize.x;
  _27 = _screenSizeAndInvSize.y;
  _28 = _26 / _27;
  _29 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
  _36 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_29 < (uint)170000), _29, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._fishEyeMaxPower;
  _37 = WaveReadLaneFirst(_36);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
  if (or((_37 > 0.001f), (_37 < -0.001f))) {
    _44 = _destTargetSizAndInv.x;
    _46 = _destTargetSizAndInv.y;
    _48 = 0.5f / _28;
    _51 = ((_44 * TEXCOORD.x) / _44) + -0.5f;
    _52 = ((_46 * TEXCOORD.y) / _44) - _48;
    _53 = dot(float2(_51, _52), float2(_51, _52));
    _54 = sqrt(_53);
    if (_37 > 0.0f) {
      _58 = sqrt(dot(float2(0.5f, _48), float2(0.5f, _48)));
      _63 = tan(_54 * _37) * (rsqrt(_53) * _58);
      _67 = tan(_58 * _37);
      _92 = (((_63 * _51) / _67) + 0.5f);
      _93 = (((_63 * _52) / _67) + _48);
    } else {
      if (_37 < 0.0f) {
        _76 = select((_28 < 1.0f), 0.5f, _48);
        _78 = _37 * -10.0f;
        _82 = atan(_54 * _78) * (rsqrt(_53) * _76);
        _86 = atan(_76 * _78);
        _92 = (((_82 * _51) / _86) + 0.5f);
        _93 = (((_82 * _52) / _86) + _48);
      } else {
        _92 = 0.0f;
        _93 = 0.0f;
      }
    }
    _96 = _92;
    _97 = (_93 * _28);
  } else {
    _96 = TEXCOORD.x;
    _97 = TEXCOORD.y;
  }
  _100 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_96, _97));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _110 = (pow(_100.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _111 = (pow(_100.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _112 = (pow(_100.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _134 = exp2(log2(max(0.0f, (_110 + -0.8359375f)) / (18.851562f - (_110 * 18.6875f))) * 6.277395f);
  _135 = exp2(log2(max(0.0f, (_111 + -0.8359375f)) / (18.851562f - (_111 * 18.6875f))) * 6.277395f);
  _136 = exp2(log2(max(0.0f, (_112 + -0.8359375f)) / (18.851562f - (_112 * 18.6875f))) * 6.277395f);
  _137 = _134 * 10000.0f;
  _138 = _135 * 10000.0f;
  _139 = _136 * 10000.0f;
  _140 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
  _147 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_140 < (uint)170000), _140, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._edgeBlurRatio;
  _148 = WaveReadLaneFirst(_147);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
  _149 = WaveReadLaneFirst(_24);
  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
  _156 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_149 < (uint)170000), _149, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._edgeBlurShiftValue;
  _157 = WaveReadLaneFirst(_156);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
  if (and((_148 > 0.0f), (_157 > 0.0f))) {
    _164 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_96, _97));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _175 = (pow(_164.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _176 = (pow(_164.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _177 = (pow(_164.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _203 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
    _210 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_203 < (uint)170000), _203, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._edgeBlurBrightness;
    _211 = WaveReadLaneFirst(_210);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
    _212 = _211 * (1.0f - _164.w);
    _229 = _targetFocusPosition.x;
    _230 = _targetFocusPosition.y;
    _231 = _targetFocusPosition.z;
    _232 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
    _239 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_232 < (uint)170000), _232, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._targetFocusPositionOffset.x;
    // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
    _240 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_232 < (uint)170000), _232, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._targetFocusPositionOffset.y;
    // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
    _241 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_232 < (uint)170000), _232, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._targetFocusPositionOffset.z;
    _242 = WaveReadLaneFirst(_239);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
    _243 = WaveReadLaneFirst(_240);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
    _244 = WaveReadLaneFirst(_241);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
    _249 = _viewPos.x;
    _250 = _viewPos.y;
    _251 = _viewPos.z;
    _252 = (_242 + _229) - _249;
    _253 = (_243 + _230) - _250;
    _254 = (_244 + _231) - _251;
    _256 = rsqrt(dot(float3(_252, _253, _254), float3(_252, _253, _254)));  // [sem: invLength]
    _257 = _252 * _256;
    _259 = _254 * _256;
    _261 = (TEXCOORD.x * 2.0f) + -1.0f;
    _264 = ((1.0f - TEXCOORD.y) * 2.0f) + -1.0f;
    _266 = _invViewProjRelative[0].x;
    _267 = _invViewProjRelative[1].x;
    _268 = _invViewProjRelative[2].x;
    _269 = _invViewProjRelative[3].x;
    _271 = _invViewProjRelative[0].y;
    _272 = _invViewProjRelative[1].y;
    _273 = _invViewProjRelative[2].y;
    _274 = _invViewProjRelative[3].y;
    _276 = _invViewProjRelative[0].z;
    _277 = _invViewProjRelative[1].z;
    _278 = _invViewProjRelative[2].z;
    _279 = _invViewProjRelative[3].z;
    _281 = _invViewProjRelative[0].w;
    _282 = _invViewProjRelative[1].w;
    _283 = _invViewProjRelative[2].w;
    _284 = _invViewProjRelative[3].w;
    _300 = (_284 + _279) + mad(_274, _264, (_269 * _261));
    _301 = ((mad(_271, _264, (_266 * _261)) + _276) + _281) / _300;
    _302 = ((_282 + _277) + mad(_272, _264, (_267 * _261))) / _300;
    _303 = ((_283 + _278) + mad(_273, _264, (_268 * _261))) / _300;
    _305 = rsqrt(dot(float3(_301, _302, _303), float3(_301, _302, _303)));  // [sem: invLength]
    _306 = _305 * _301;
    _307 = _305 * _302;
    _308 = _305 * _303;
    _309 = -0.0f - _257;
    _311 = acos(dot(float3(0.0f, 1.0f, 0.0f), float3(_257, (_253 * _256), _259)));
    _312 = sin(_311);
    _313 = cos(_311);
    _314 = 1.0f - _313;
    _315 = _314 * _259;
    _316 = _314 * _309;
    _317 = _312 * _259;
    _318 = _312 * _309;
    _327 = mad((_316 * _259), _308, mad(_318, _307, (((_315 * _259) + _313) * _306)));
    _331 = mad(_317, _308, mad(_313, _307, (-0.0f - (_306 * _318))));
    _335 = mad(((_316 * _309) + _313), _308, mad((-0.0f - _317), _307, ((_306 * _309) * _315)));
    _337 = rsqrt(dot(float3(_327, _331, _335), float3(_327, _331, _335)));  // [sem: invLength]
    _338 = _337 * _327;
    _340 = _337 * _335;
    _342 = atan(_340 / _338);
    _343 = (_338 < 0.0f);
    _344 = (_338 == 0.0f);
    _345 = (_340 >= 0.0f);
    _346 = (_340 < 0.0f);
    _347 = acos(_337 * _331);
    _348 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
    _355 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_348 < (uint)170000), _348, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._edgeBlurNoiseScale.x;
    // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
    _356 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_348 < (uint)170000), _348, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._edgeBlurNoiseScale.y;
    _357 = WaveReadLaneFirst(_355);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
    _358 = WaveReadLaneFirst(_356);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
    _362 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
    _369 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_362 < (uint)170000), _362, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._useTargetFocusDir;
    _370 = WaveReadLaneFirst(_369);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
    if (_370 > 0.001f) {
      _386 = WaveReadLaneFirst(_24);
      // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
      _393 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_386 < (uint)170000), _386, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._edgeBlurNoiseScale.x;
      // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
      _394 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_386 < (uint)170000), _386, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._edgeBlurNoiseScale.y;
      _395 = WaveReadLaneFirst(_393);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
      _396 = WaveReadLaneFirst(_394);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
      _400 = (_395 * select(and(_344, _345), 0.75f, select(and(_344, _346), 0.25f, ((select(and(_343, _346), (_342 + -3.1415927f), select(and(_343, _345), (_342 + 3.1415927f), _342)) * 0.15915494f) + 0.5f))));
      _401 = ((_347 * 0.31830987f) * _396);
    } else {
      _400 = ((_96 * _28) * _357);
      _401 = (_358 * _97);
    }
    _403 = _time.x;
    _404 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
    _411 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_404 < (uint)170000), _404, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._edgeBlurNoiseSpeed.x;
    // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
    _412 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_404 < (uint)170000), _404, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._edgeBlurNoiseSpeed.y;
    _413 = WaveReadLaneFirst(_411);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
    _414 = WaveReadLaneFirst(_412);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
    _419 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
    _426 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_419 < (uint)170000), _419, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._edgeBlurNoiseTex;
    _427 = WaveReadLaneFirst(_426);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
    _434 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_427 < (uint)65000), _427, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_413 * _403) + _400), ((_414 * _403) + _401)));
    _439 = (_434.x * 2.0f) + -0.99607843f;
    _440 = (_434.y * 2.0f) + -0.99607843f;
    _445 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
    _452 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_445 < (uint)170000), _445, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._targetFocusCenterMask;
    _453 = WaveReadLaneFirst(_452);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
    _454 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
    _461 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_454 < (uint)170000), _454, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._targetFocusCenterMaskEdgeThickness;
    _462 = WaveReadLaneFirst(_461);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
    _463 = _462 * _453;
    _464 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
    _471 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_464 < (uint)170000), _464, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._targetFocusCenterMaskPower;
    _472 = WaveReadLaneFirst(_471);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
    if (!(_453 < 0.001f)) {
      _485 = saturate((((1.0f - _453) + _463) - abs((_347 * 0.63661975f) + -1.0f)) / max(0.001f, _463));  // [sem: expr_sat]
    } else {
      _485 = 1.0f;  // [sem: expr_sat]
    }
    _486 = (_472 < 0.001f);
    if (!_486) {
      _492 = (pow(_485, _472));
    } else {
      _492 = 1.0f;
    }
    _494 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
    _501 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_494 < (uint)170000), _494, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._debugMode;
    _502 = WaveReadLaneFirst(_501);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
    if (_502 == 1) {
      if (!_486) {
        _512 = (pow(_485, _472));
      } else {
        _512 = 1.0f;
      }
      _515 = (_512 * _485);
      _516 = floor(1.0f - _485);
    } else {
      _515 = _137;
      _516 = _138;
    }
    _517 = WaveReadLaneFirst(_24);
    // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
    _524 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_517 < (uint)170000), _517, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._edgeBlurNoiseDissolve;
    _525 = WaveReadLaneFirst(_524);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
    if (_525 > 0.001f) {
      _528 = WaveReadLaneFirst(_24);
      // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load]
      _535 = BindlessParameters_PostProcessEdgeBlur_CD[((int)((uint)((uint)(select(((uint)_528 < (uint)170000), _528, 0))) + (uint)(0)))].BindlessParameters_PostProcessEdgeBlur_CD._edgeBlurNoiseDissolve;
      _536 = WaveReadLaneFirst(_535);  // [sem: bindlessParameters_PostProcessEdgeBlur_CD_load_derived]
      // [sem: expr_sat]
      _543 = saturate(((sqrt(saturate(1.0f - dot(float2(_439, _440), float2(_439, _440)))) - (_536 * 0.75f)) * 2.0f) + -0.5f);
    } else {
      _543 = 1.0f;  // [sem: expr_sat]
    }
    _546 = _515;
    _547 = _516;
    _548 = (((_212 * _134) + exp2(log2(max(0.0f, (_175 + -0.8359375f)) / (18.851562f - (_175 * 18.6875f))) * 6.277395f)) * 10000.0f);
    _549 = (((_212 * _135) + exp2(log2(max(0.0f, (_176 + -0.8359375f)) / (18.851562f - (_176 * 18.6875f))) * 6.277395f)) * 10000.0f);
    _550 = (((_212 * _136) + exp2(log2(max(0.0f, (_177 + -0.8359375f)) / (18.851562f - (_177 * 18.6875f))) * 6.277395f)) * 10000.0f);
    _551 = ((_492 * saturate((1.0f - abs((_164.w * 2.0f) + -1.0f)) * 4.0f)) * _543);
  } else {
    _546 = _137;
    _547 = _138;
    _548 = _137;
    _549 = _138;
    _550 = _139;
    _551 = 0.0f;
  }
  _552 = _551 * _148;
  _559 = (_552 * (_548 - _546)) + _546;
  _560 = (_552 * (_549 - _547)) + _547;
  _561 = (_552 * (_550 - _139)) + _139;
  _562 = (uint)(SV_Position.y);
  _564 = _etcParams.y;
  if (_564 == 1.0f) {
    _575 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _562, 0)))).x) & 127)))) + 0.5f);
  } else {
    _575 = 1.0f;
  }
  _577 = _localToneMappingParams.w;
  _578 = (_577 > 0.0f);
  if (_578) {
    _581 = _exposure0.x;
    _583 = _userImageAdjust.z;
    _584 = _583 * _581;
    _607 = _slopeParams.x;
    _608 = _slopeParams.y;
    _609 = _slopeParams.z;
    _611 = _offsetParams.x;
    _612 = _offsetParams.y;
    _613 = _offsetParams.z;
    _615 = _powerParams.x;
    _616 = _powerParams.y;
    _617 = _powerParams.z;
    _633 = exp2(log2(max(0.0f, (((_584 * max(0.0f, (((_559 * 1.70505f) - (_560 * 0.62179f)) - (_561 * 0.08326f)))) * _607) + _611))) * _615);
    _634 = exp2(log2(max(0.0f, (((max(0.0f, (((_560 * 1.1408f) - (_559 * 0.13026f)) - (_561 * 0.01055f))) * _584) * _608) + _612))) * _616);
    _635 = exp2(log2(max(0.0f, (((max(0.0f, (((_559 * -0.024f) - (_560 * 0.12897f)) + (_561 * 1.15297f))) * _584) * _609) + _613))) * _617);
    _636 = _powerParams.w;
    _637 = dot(float3(_633, _634, _635), float3(0.212671f, 0.71516f, 0.072169f));
    _644 = ((_633 - _637) * _636) + _637;
    _645 = ((_634 - _637) * _636) + _637;
    _646 = ((_635 - _637) * _636) + _637;
    _665 = min(max(log2(mad(_646, 0.079223745f, mad(_645, 0.0784336f, (_644 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _666 = min(max(log2(mad(_646, 0.07916613f, mad(_645, 0.87846863f, (_644 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _667 = min(max(log2(mad(_646, 0.879143f, mad(_645, 0.0784336f, (_644 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _668 = _665 * 0.060606062f;
    _669 = _666 * 0.060606062f;
    _670 = _667 * 0.060606062f;
    _671 = _668 * _668;
    _672 = _669 * _669;
    _673 = _670 * _670;
    _719 = min(0.0f, (-0.0f - (((_665 * 0.0072181816f) + ((_671 * 0.4298f) + (((_671 * _671) * ((31.96f - (_665 * 2.4327273f)) + (_671 * 15.5f))) - ((_665 * 0.41624245f) * _671)))) + -0.00232f)));
    _720 = min(0.0f, (-0.0f - (((_666 * 0.0072181816f) + ((_672 * 0.4298f) + (((_672 * _672) * ((31.96f - (_666 * 2.4327273f)) + (_672 * 15.5f))) - ((_666 * 0.41624245f) * _672)))) + -0.00232f)));
    _721 = min(0.0f, (-0.0f - (((_667 * 0.0072181816f) + ((_673 * 0.4298f) + (((_673 * _673) * ((31.96f - (_667 * 2.4327273f)) + (_673 * 15.5f))) - ((_667 * 0.41624245f) * _673)))) + -0.00232f)));
    _722 = -0.0f - _719;
    _723 = -0.0f - _720;
    _724 = -0.0f - _721;
    _725 = dot(float3(_722, _723, _724), float3(0.2126f, 0.7152f, 0.0722f));
    _727 = _exposure2.x;
    _729 = _nightToneParm;
    if (_729 == 1) {
      _733 = _time.w;
      _742 = exp2(exp2(log2(abs((_733 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _743 = -0.79999995f / _742;
      _744 = -1.2f / _742;
      _745 = 0.20000005f / _742;
      _751 = saturate((_727 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _754 = saturate((_727 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _761 = (_743 + 1.4f) + (_754 * (-0.39999998f - _743));
      _762 = (_744 + 1.6f) + (_754 * (-0.6f - _744));
      _763 = (_745 + 0.9f) + (_754 * (0.5f - _745));
      _780 = (lerp(_762, 1.2f, _751));  // [sem: blended]
      _781 = (lerp(_761, 1.0f, _751));  // [sem: blended]
      _782 = (lerp(_763, 1.4f, _751));  // [sem: blended]
    } else {
      _780 = ((saturate((_727 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _781 = 1.0f;  // [sem: blended]
      _782 = 1.4f;  // [sem: blended]
    }
    _792 = 1.0f - _780;
    _817 = ((exp2(log2(((saturate((_719 * _719) * _722) * _792) + _780) * _722) * _781) - _725) * _782) + _725;
    _818 = ((exp2(log2(((saturate((_720 * _720) * _723) * _792) + _780) * _723) * _781) - _725) * _782) + _725;
    _819 = ((exp2(log2(((saturate((_721 * _721) * _724) * _792) + _780) * _724) * _781) - _725) * _782) + _725;
    _838 = saturate(exp2(log2(mad(_819, -0.09902974f, mad(_818, -0.09802088f, (_817 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _839 = saturate(exp2(log2(mad(_819, -0.098961174f, mad(_818, 1.1519032f, (_817 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _840 = saturate(exp2(log2(mad(_819, 1.1510737f, mad(_818, -0.09804345f, (_817 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _841 = _etcParams.z;
    if (_841 == 0.0f) {
      _844 = _etcParams.w;
      _846 = 1.0f - abs(_844);
      _850 = saturate(_844);  // [sem: _844_sat]
      _851 = (_846 * _838) + _850;
      _852 = (_846 * _839) + _850;
      _853 = (_846 * _840) + _850;
      _855 = _colorGradingParams.w;
      if (_855 > 0.0f) {
        _858 = saturate(_855);  // [sem: _855_sat]
        _875 = (((max(0.0f, (1.0f - _851)) - _851) * _858) + _851);
        _876 = (((max(0.0f, (1.0f - _852)) - _852) * _858) + _852);
        _877 = (((max(0.0f, (1.0f - _853)) - _853) * _858) + _853);
      } else {
        _875 = _851;
        _876 = _852;
        _877 = _853;
      }
      _878 = _userImageAdjust.x;
      _879 = _userImageAdjust.y;
      _883 = _879 + 1.0f;
      _887 = _878 + 0.5f;
      _888 = ((_875 + -0.5f) * _883) + _887;
      _889 = ((_876 + -0.5f) * _883) + _887;
      _890 = ((_877 + -0.5f) * _883) + _887;
      _892 = _colorBlind0.x;
      _893 = _colorBlind0.y;
      _894 = _colorBlind0.z;
      _896 = _colorBlind1.x;
      _897 = _colorBlind1.y;
      _898 = _colorBlind1.z;
      _900 = _colorBlind2.x;
      _901 = _colorBlind2.y;
      _902 = _colorBlind2.z;
      _915 = _userImageAdjust.w;
      _920 = 2.2f / ((min(max(_915, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _931 = exp2(log2(saturate(mad(_894, _890, mad(_893, _889, (_892 * _888))))) * _920);
      _932 = exp2(log2(saturate(mad(_898, _890, mad(_897, _889, (_896 * _888))))) * _920);
      _933 = exp2(log2(saturate(mad(_902, _890, mad(_901, _889, (_900 * _888))))) * _920);
    } else {
      _931 = _838;
      _932 = _839;
      _933 = _840;
    }
  } else {
    _931 = _559;
    _932 = _560;
    _933 = _561;
  }
  if (_564 > 1.0f) {
    _942 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _943 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _947 = saturate(1.0f - (dot(float2(_942, _943), float2(_942, _943)) * saturate(_564 + -1.0f)));  // [sem: expr_sat]
    _952 = (_947 * _931);
    _953 = (_947 * _932);
    _954 = (_947 * _933);
  } else {
    _952 = _931;
    _953 = _932;
    _954 = _933;
  }
  _955 = _etcParams.z;
  if (and(_578, (_955 > 0.0f))) {
    _984 = select((_952 <= 0.0031308f), (_952 * 12.92f), (((pow(_952, 0.41666666f)) * 1.055f) + -0.055f));
    _985 = select((_953 <= 0.0031308f), (_953 * 12.92f), (((pow(_953, 0.41666666f)) * 1.055f) + -0.055f));
    _986 = select((_954 <= 0.0031308f), (_954 * 12.92f), (((pow(_954, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _984 = _952;
    _985 = _953;
    _986 = _954;
  }
  if (!(!(_564 >= 1.0f))) {
    _990 = _viewDir.w;
    _991 = (float)((uint)((uint)(_562)));
    if (!(_991 < _990)) {
      _995 = _screenSizeAndInvSize.y;
      if (!(_991 >= (_995 - _990))) {
        _1000 = _984;
        _1001 = _985;
        _1002 = _986;
      } else {
        _1000 = 0.0f;
        _1001 = 0.0f;
        _1002 = 0.0f;
      }
    } else {
      _1000 = 0.0f;
      _1001 = 0.0f;
      _1002 = 0.0f;
    }
  } else {
    _1000 = _984;
    _1001 = _985;
    _1002 = _986;
  }
  _1012 = exp2(log2(_1000 * 0.0001f) * 0.15930176f);
  _1013 = exp2(log2(_1001 * 0.0001f) * 0.15930176f);
  _1014 = exp2(log2(_1002 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_1012 * 18.6875f) + 1.0f)) * ((_1012 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_1013 * 18.6875f) + 1.0f)) * ((_1013 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_1014 * 18.6875f) + 1.0f)) * ((_1014 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _575;
  return SV_Target;
}
