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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b31, space35) {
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

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b47, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};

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
  float _42;
  float _43;
  float _44;
  float _69;
  float _70;
  float _71;
  uint2 _73;
  uint _88;
  int _90;
  float _98;
  float _99;
  float _101;
  float _102;
  float _103;
  float _114;
  float _115;
  bool _527;
  float _594;
  float _737;
  float _738;
  float _739;
  float _753;
  float _958;
  float _959;
  float _960;
  float _1053;
  float _1054;
  float _1055;
  float _1109;
  float _1110;
  float _1111;
  float _1130;
  float _1131;
  float _1132;
  float _1162;
  float _1163;
  float _1164;
  float _1178;
  float _1179;
  float _1180;
  float _117;
  float _118;
  float _119;
  float _120;
  float _122;
  uint _133;
  uint _134;
  uint4 _136;
  float4 _139;
  float _157;
  float _158;
  float _159;
  float _161;
  float _162;
  float _163;
  float _164;
  float _167;
  float _168;
  float _171;
  float _172;
  float _176;
  float _178;
  float _179;
  float _180;
  float _181;
  float _183;
  float _186;
  float _187;
  float _188;
  float _189;
  float _198;
  float _202;
  float _206;
  float _208;
  float _209;
  float _210;
  float _211;
  float _230;
  int _231;
  int _239;
  float _242;
  float _245;
  float _247;
  float _272;
  float _273;
  float _274;
  int _275;
  int _283;
  float _286;
  float _289;
  float _291;
  float _316;
  float _317;
  float _318;
  float _324;
  int _325;
  float _333;
  float _336;
  float _354;
  float _358;
  float _374;
  float _378;
  float _394;
  float _399;
  float _411;
  float _413;
  float _414;
  float _450;
  float _452;
  int _454;
  float _464;
  float _465;
  float _466;
  int _467;
  float _477;
  float _478;
  float _479;
  int _480;
  float _490;
  float _491;
  float _492;
  int _493;
  float _501;
  float _502;
  float _503;
  float _504;
  float _505;
  float _506;
  float _512;
  float _514;
  float _547;
  float _548;
  float _553;
  float _554;
  float _555;
  float _557;
  float _560;
  float _562;
  float _566;
  float _567;
  float _568;
  float _569;
  int _582;
  float _590;
  float _608;
  float _609;
  float _610;
  float _611;
  float _612;
  int _624;
  float _632;
  float _661;
  float _662;
  float _663;
  uint2 _667;
  float _676;
  float _677;
  int _680;
  int _681;
  int _689;
  int _690;
  int _715;
  float _723;
  float _726;
  uint _740;
  bool _756;
  float _762;
  float _811;
  float _812;
  float _813;
  float _815;
  float _822;
  float _823;
  float _824;
  float _843;
  float _844;
  float _845;
  float _846;
  float _847;
  float _848;
  float _849;
  float _850;
  float _851;
  float _897;
  float _898;
  float _899;
  float _900;
  float _901;
  float _902;
  float _903;
  float _920;
  float _921;
  float _922;
  float _923;
  float _929;
  float _932;
  float _939;
  float _940;
  float _941;
  float _970;
  float _995;
  float _996;
  float _997;
  float _1016;
  float _1017;
  float _1018;
  float _1024;
  float _1028;
  float _1029;
  float _1030;
  float _1031;
  float _1036;
  float _1061;
  float _1065;
  float _1066;
  float _1067;
  float _1068;
  float _1098;
  float _1120;
  float _1121;
  float _1125;
  float _1169;
  float _1190;
  float _1191;
  float _1192;
  _32 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _42 = (pow(_32.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _43 = (pow(_32.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _44 = (pow(_32.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _69 = exp2(log2(max(0.0f, (_42 + -0.8359375f)) / (18.851562f - (_42 * 18.6875f))) * 6.277395f) * 10000.0f;
  _70 = exp2(log2(max(0.0f, (_43 + -0.8359375f)) / (18.851562f - (_43 * 18.6875f))) * 6.277395f) * 10000.0f;
  _71 = exp2(log2(max(0.0f, (_44 + -0.8359375f)) / (18.851562f - (_44 * 18.6875f))) * 6.277395f) * 10000.0f;
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_73.x, _73.y);
  // [sem: _3__36__0__0__g_CustomRenderPassValue_load]
  _88 = __3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_73.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_73.y))))))) + 0.5f) * TEXCOORD.y)), 0));
  _90 = _88.x & 255;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _98 = (((float)((uint)((uint)((uint)((uint)(_88.x)) >> 20)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _99 = (((float)((uint)((uint)(((uint)((uint)(_88.x)) >> 8) & 4095)))) * 0.0004884005f) + -1.0f;  // [sem: _3__36__0__0__g_CustomRenderPassValue_load_derived]
  _101 = 1.0f - abs(_98);
  _102 = abs(_99);
  _103 = _101 - _102;
  if (!(_103 >= 0.0f)) {
    _114 = (select((_98 >= 0.0f), 1.0f, -1.0f) * (1.0f - _102));
    _115 = (select((_99 >= 0.0f), 1.0f, -1.0f) * _101);
  } else {
    _114 = _98;
    _115 = _99;
  }
  _117 = rsqrt(dot(float3(_114, _115, _103), float3(_114, _115, _103)));  // [sem: invLength]
  _118 = _117 * _114;
  _119 = _117 * _115;
  _120 = _117 * _103;
  _122 = rsqrt(dot(float3(_118, _119, _120), float3(_118, _119, _120)));  // [sem: invLength]
  _133 = (uint)((_bufferSizeAndInvSize.x * TEXCOORD.x) + -0.5f);
  _134 = (uint)((_bufferSizeAndInvSize.y * TEXCOORD.y) + -0.5f);
  _136 = __3__36__0__0__g_gbufferBaseColor.Load(int3(_133, _134, 0));  // [sem: _3__36__0__0__g_gbufferBaseColor_load]
  _139 = __3__36__0__0__g_gbufferNormal.Load(int3(_133, _134, 0));  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _157 = (saturate(_139.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _158 = (saturate(_139.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _159 = (saturate(_139.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _161 = rsqrt(dot(float3(_157, _158, _159), float3(_157, _158, _159)));  // [sem: invLength]
  _162 = _161 * _157;
  _163 = _161 * _158;
  _164 = _159 * _161;
  _167 = (((float)((uint)((uint)(((uint)((uint)(_136.w)) >> 8) & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _168 = (((float)((uint)((uint)(_136.w & 255)))) * 0.007843138f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferBaseColor_load_derived]
  _171 = (_167 + _168) * 0.5f;
  _172 = (_167 - _168) * 0.5f;
  _176 = (1.0f - abs(_171)) - abs(_172);
  _178 = rsqrt(dot(float3(_171, _172, _176), float3(_171, _172, _176)));  // [sem: invLength]
  _179 = _178 * _171;
  _180 = _178 * _172;
  _181 = _178 * _176;
  _183 = select((_164 >= 0.0f), 1.0f, -1.0f);
  _186 = -0.0f - (1.0f / (_183 + _164));
  _187 = _163 * _186;
  _188 = _187 * _162;
  _189 = _183 * _162;
  _198 = mad(_181, _162, mad(_180, _188, ((((_189 * _162) * _186) + 1.0f) * _179)));
  _202 = mad(_181, _163, mad(_180, (_183 + (_187 * _163)), ((_179 * _183) * _188)));
  _206 = mad(_181, _164, mad(_180, (-0.0f - _163), (-0.0f - (_189 * _179))));
  _208 = rsqrt(dot(float3(_198, _202, _206), float3(_198, _202, _206)));  // [sem: invLength]
  _209 = _208 * _198;
  _210 = _208 * _202;
  _211 = _208 * _206;
  _230 = 1.0f - abs(dot(float3(((((_122 * _118) - _209) * 0.5f) + _209), ((((_122 * _119) - _210) * 0.5f) + _210), ((((_122 * _120) - _211) * 0.5f) + _211)), float3((-0.0f - _viewDir.x), (-0.0f - _viewDir.y), (-0.0f - _viewDir.z))));
  _231 = WaveReadLaneFirst(_materialIndex);
  _239 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_231 < (uint)170000), _231, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingValidColor);
  _242 = (float)((uint)((uint)(((uint)((uint)(_239)) >> 16) & 255)));
  _245 = (float)((uint)((uint)(((uint)((uint)(_239)) >> 8) & 255)));
  _247 = (float)((uint)((uint)(_239 & 255)));
  _272 = select(((_242 * 0.003921569f) < 0.04045f), (_242 * 0.000303527f), exp2(log2((_242 * 0.003717127f) + 0.052132703f) * 2.4f));
  _273 = select(((_245 * 0.003921569f) < 0.04045f), (_245 * 0.000303527f), exp2(log2((_245 * 0.003717127f) + 0.052132703f) * 2.4f));
  _274 = select(((_247 * 0.003921569f) < 0.04045f), (_247 * 0.000303527f), exp2(log2((_247 * 0.003717127f) + 0.052132703f) * 2.4f));
  _275 = WaveReadLaneFirst(_materialIndex);
  _283 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_275 < (uint)170000), _275, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingInvalidColor);
  _286 = (float)((uint)((uint)(((uint)((uint)(_283)) >> 16) & 255)));
  _289 = (float)((uint)((uint)(((uint)((uint)(_283)) >> 8) & 255)));
  _291 = (float)((uint)((uint)(_283 & 255)));
  _316 = select(((_286 * 0.003921569f) < 0.04045f), (_286 * 0.000303527f), exp2(log2((_286 * 0.003717127f) + 0.052132703f) * 2.4f));
  _317 = select(((_289 * 0.003921569f) < 0.04045f), (_289 * 0.000303527f), exp2(log2((_289 * 0.003717127f) + 0.052132703f) * 2.4f));
  _318 = select(((_291 * 0.003921569f) < 0.04045f), (_291 * 0.000303527f), exp2(log2((_291 * 0.003717127f) + 0.052132703f) * 2.4f));
  _324 = (sin(_time.x * 3.1415927f) * 0.3f) + 0.70000005f;
  _325 = WaveReadLaneFirst(_materialIndex);
  _333 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_325 < (uint)170000), _325, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio);
  _336 = ((_230 * 0.1f) * _324) * _333;
  if (_90 == _renderPassHousing) {
    _354 = max(0.001f, _exposure0.x);
    _358 = saturate(_336);  // [sem: _336_sat]
    _737 = ((_358 * ((((_housingPreviewState * (_316 - _272)) + _272) / _354) - _69)) + _69);
    _738 = ((_358 * ((((_housingPreviewState * (_317 - _273)) + _273) / _354) - _70)) + _70);
    _739 = ((_358 * ((((_housingPreviewState * (_318 - _274)) + _274) / _354) - _71)) + _71);
  } else {
    if (_90 == _renderPassHousingSelected) {
      _374 = max(0.001f, _exposure0.x);
      _378 = saturate(_336);  // [sem: _336_sat]
      _737 = ((_378 * ((_272 / _374) - _69)) + _69);
      _738 = ((_378 * ((_273 / _374) - _70)) + _70);
      _739 = ((_378 * ((_274 / _374) - _71)) + _71);
    } else {
      if (_90 == _renderPassHousingHover) {
        _394 = max(0.001f, _exposure0.x);
        _399 = saturate(_336) * 0.35f;
        _737 = ((_399 * ((_272 / _394) - _69)) + _69);
        _738 = ((_399 * ((_273 / _394) - _70)) + _70);
        _739 = ((_399 * ((_274 / _394) - _71)) + _71);
      } else {
        _411 = (TEXCOORD.x * 2.0f) + -1.0f;
        _413 = 1.0f - (TEXCOORD.y * 2.0f);
        _414 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
        _450 = mad((_invViewProj[3].z), _414, mad((_invViewProj[3].y), _413, ((_invViewProj[3].x) * _411))) + (_invViewProj[3].w);
        _452 = (mad((_invViewProj[1].z), _414, mad((_invViewProj[1].y), _413, ((_invViewProj[1].x) * _411))) + (_invViewProj[1].w)) / _450;
        _454 = WaveReadLaneFirst(_materialIndex);
        _464 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_454 < (uint)170000), _454, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMin.x);
        _465 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_454 < (uint)170000), _454, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMin.y);
        _466 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_454 < (uint)170000), _454, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMin.z);
        _467 = WaveReadLaneFirst(_materialIndex);
        _477 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_467 < (uint)170000), _467, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMax.x);
        _478 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_467 < (uint)170000), _467, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMax.y);
        _479 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_467 < (uint)170000), _467, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMax.z);
        _480 = WaveReadLaneFirst(_materialIndex);
        _490 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_480 < (uint)170000), _480, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x);
        _491 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_480 < (uint)170000), _480, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y);
        _492 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_480 < (uint)170000), _480, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z);
        _493 = WaveReadLaneFirst(_materialIndex);
        _501 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_493 < (uint)170000), _493, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionYaw);
        _502 = _501 * 0.017453292f;
        _503 = sin(_502);
        _504 = cos(_502);
        _505 = ((mad((_invViewProj[0].z), _414, mad((_invViewProj[0].y), _413, ((_invViewProj[0].x) * _411))) + (_invViewProj[0].w)) / _450) - _490;
        _506 = ((mad((_invViewProj[2].z), _414, mad((_invViewProj[2].y), _413, ((_invViewProj[2].x) * _411))) + (_invViewProj[2].w)) / _450) - _492;
        _512 = ((_504 * _505) - (_503 * _506)) + _490;
        _514 = ((_503 * _505) + _492) + (_504 * _506);
        if ((_452 < _478) && ((_512 < _477) && (_512 > _464))) {
          _527 = ((_514 > _466) && ((_452 > _465) && (_514 < _479)));
        } else {
          _527 = false;
        }
        if (_527) {
          _547 = saturate((1.0f - abs(_477 - _464)) + (abs(_512 - ((_477 + _464) * 0.5f)) * 2.0f));  // [sem: expr_sat]
          _548 = saturate((1.0f - abs(_479 - _466)) + (abs(_514 - ((_479 + _466) * 0.5f)) * 2.0f));  // [sem: expr_sat]
          _553 = -0.0f - _502;
          _554 = sin(_553);
          _555 = cos(_553);
          _557 = rsqrt(dot(float3(_555, 0.0f, _554), float3(_555, 0.0f, _554)));  // [sem: invLength]
          _560 = -0.0f - _554;
          _562 = rsqrt(dot(float3(_560, 0.0f, _555), float3(_560, 0.0f, _555)));  // [sem: invLength]
          _566 = rsqrt(dot(float3(_162, _163, _164), float3(_162, _163, _164)));  // [sem: invLength]
          _567 = _566 * _162;
          _568 = _566 * _163;
          _569 = _566 * _164;
          _582 = WaveReadLaneFirst(_materialIndex);
          _590 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_582 < (uint)170000), _582, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio);
          _594 = (((_230 * 0.5f) * max((((_547 * _547) * _547) * select((abs(dot(float3(_567, _568, _569), float3((_557 * _555), 0.0f, (_557 * _554)))) < 0.97f), 1.0f, 0.0f)), (((_548 * _548) * _548) * select((abs(dot(float3(_567, _568, _569), float3((_562 * _560), 0.0f, (_562 * _555)))) < 0.97f), 1.0f, 0.0f)))) * _590);
        } else {
          _594 = 0.0f;
        }
        _608 = max(0.001f, _exposure0.x);
        _609 = ((_housingPreviewState * (_316 - _272)) + _272) / _608;
        _610 = ((_housingPreviewState * (_317 - _273)) + _273) / _608;
        _611 = ((_housingPreviewState * (_318 - _274)) + _274) / _608;
        _612 = saturate(_594);  // [sem: _594_sat]
        _624 = WaveReadLaneFirst(_materialIndex);
        _632 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_624 < (uint)170000), _624, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio);
        _661 = min(max((10.0f / max(abs(mad((_viewProjRelative[3].z), (_492 - _viewPos.z), mad((_viewProjRelative[3].y), (_491 - _viewPos.y), ((_viewProjRelative[3].x) * (_490 - _viewPos.x)))) + (_viewProjRelative[3].w)), 0.001f)), 0.25f), 1.0f) * 1.4f;
        _662 = _661 * _screenSizeAndInvSize.z;
        _663 = _661 * _screenSizeAndInvSize.w;
        __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_667.x, _667.y);
        _676 = ((float)((int)((int)((float)((int)((int)(_667.x))))))) + 0.5f;
        _677 = ((float)((int)((int)((float)((int)((int)(_667.y))))))) + 0.5f;
        _680 = (int)(_676 * (_662 + TEXCOORD.x));
        _681 = (int)(_677 * (TEXCOORD.y - _663));
        _689 = (int)(_676 * (TEXCOORD.x - _662));
        _690 = (int)(_677 * (_663 + TEXCOORD.y));
        _715 = WaveReadLaneFirst(_materialIndex);
        _723 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_715 < (uint)170000), _715, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio);
        _726 = ((select(((((select((((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(_689, _690, 0)))).x) & 255) == _renderPassHousing), 1.0f, 0.0f) + select((((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(_680, _681, 0)))).x) & 255) == _renderPassHousing), 1.0f, 0.0f)) + select((((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(_680, _690, 0)))).x) & 255) == _renderPassHousing), 1.0f, 0.0f)) + select((((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(_689, _681, 0)))).x) & 255) == _renderPassHousing), 1.0f, 0.0f)) < 1.0f), 0.0f, 1.0f) * _723) + (((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y)))).w) * 0.8f) * _632)) * _324;
        _737 = (((_612 * (_609 - _69)) + _69) + (_726 * _609));
        _738 = (((_612 * (_610 - _70)) + _70) + (_726 * _610));
        _739 = (((_612 * (_611 - _71)) + _71) + (_726 * _611));
      }
    }
  }
  _740 = (uint)(SV_Position.y);
  if (_etcParams.y == 1.0f) {
    _753 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _740, 0)))).x) & 127)))) + 0.5f);
  } else {
    _753 = 1.0f;
  }
  _756 = (_localToneMappingParams.w > 0.0f);
  if (_756) {
    _762 = _userImageAdjust.z * _exposure0.x;
    _811 = exp2(log2(max(0.0f, (((_762 * max(0.0f, (((_737 * 1.70505f) - (_738 * 0.62179f)) - (_739 * 0.08326f)))) * _slopeParams.x) + _offsetParams.x))) * _powerParams.x);
    _812 = exp2(log2(max(0.0f, (((max(0.0f, (((_738 * 1.1408f) - (_737 * 0.13026f)) - (_739 * 0.01055f))) * _762) * _slopeParams.y) + _offsetParams.y))) * _powerParams.y);
    _813 = exp2(log2(max(0.0f, (((max(0.0f, (((_737 * -0.024f) - (_738 * 0.12897f)) + (_739 * 1.15297f))) * _762) * _slopeParams.z) + _offsetParams.z))) * _powerParams.z);
    _815 = dot(float3(_811, _812, _813), float3(0.212671f, 0.71516f, 0.072169f));
    _822 = ((_811 - _815) * _powerParams.w) + _815;
    _823 = ((_812 - _815) * _powerParams.w) + _815;
    _824 = ((_813 - _815) * _powerParams.w) + _815;
    _843 = min(max(log2(mad(_824, 0.079223745f, mad(_823, 0.0784336f, (_822 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _844 = min(max(log2(mad(_824, 0.07916613f, mad(_823, 0.87846863f, (_822 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _845 = min(max(log2(mad(_824, 0.879143f, mad(_823, 0.0784336f, (_822 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _846 = _843 * 0.060606062f;
    _847 = _844 * 0.060606062f;
    _848 = _845 * 0.060606062f;
    _849 = _846 * _846;
    _850 = _847 * _847;
    _851 = _848 * _848;
    _897 = min(0.0f, (-0.0f - (((_843 * 0.0072181816f) + ((_849 * 0.4298f) + (((_849 * _849) * ((31.96f - (_843 * 2.4327273f)) + (_849 * 15.5f))) - ((_843 * 0.41624245f) * _849)))) + -0.00232f)));
    _898 = min(0.0f, (-0.0f - (((_844 * 0.0072181816f) + ((_850 * 0.4298f) + (((_850 * _850) * ((31.96f - (_844 * 2.4327273f)) + (_850 * 15.5f))) - ((_844 * 0.41624245f) * _850)))) + -0.00232f)));
    _899 = min(0.0f, (-0.0f - (((_845 * 0.0072181816f) + ((_851 * 0.4298f) + (((_851 * _851) * ((31.96f - (_845 * 2.4327273f)) + (_851 * 15.5f))) - ((_845 * 0.41624245f) * _851)))) + -0.00232f)));
    _900 = -0.0f - _897;
    _901 = -0.0f - _898;
    _902 = -0.0f - _899;
    _903 = dot(float3(_900, _901, _902), float3(0.2126f, 0.7152f, 0.0722f));
    if (_nightToneParm == 1) {
      _920 = exp2(exp2(log2(abs((_time.w * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _921 = -0.79999995f / _920;
      _922 = -1.2f / _920;
      _923 = 0.20000005f / _920;
      _929 = saturate((_exposure2.x + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _932 = saturate((_exposure2.x + -0.1f) * 2.0f);  // [sem: expr_sat]
      _939 = (_921 + 1.4f) + (_932 * (-0.39999998f - _921));
      _940 = (_922 + 1.6f) + (_932 * (-0.6f - _922));
      _941 = (_923 + 0.9f) + (_932 * (0.5f - _923));
      _958 = (lerp(_940, 1.2f, _929));  // [sem: blended]
      _959 = (lerp(_939, 1.0f, _929));  // [sem: blended]
      _960 = (lerp(_941, 1.4f, _929));  // [sem: blended]
    } else {
      _958 = ((saturate((_exposure2.x + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _959 = 1.0f;  // [sem: blended]
      _960 = 1.4f;  // [sem: blended]
    }
    _970 = 1.0f - _958;
    _995 = ((exp2(log2(((saturate((_897 * _897) * _900) * _970) + _958) * _900) * _959) - _903) * _960) + _903;
    _996 = ((exp2(log2(((saturate((_898 * _898) * _901) * _970) + _958) * _901) * _959) - _903) * _960) + _903;
    _997 = ((exp2(log2(((saturate((_899 * _899) * _902) * _970) + _958) * _902) * _959) - _903) * _960) + _903;
    _1016 = saturate(exp2(log2(mad(_997, -0.09902974f, mad(_996, -0.09802088f, (_995 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _1017 = saturate(exp2(log2(mad(_997, -0.098961174f, mad(_996, 1.1519032f, (_995 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _1018 = saturate(exp2(log2(mad(_997, 1.1510737f, mad(_996, -0.09804345f, (_995 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    if (_etcParams.z == 0.0f) {
      _1024 = 1.0f - abs(_etcParams.w);
      _1028 = saturate(_etcParams.w);  // [sem: expr_sat]
      _1029 = (_1024 * _1016) + _1028;
      _1030 = (_1024 * _1017) + _1028;
      _1031 = (_1024 * _1018) + _1028;
      if (_colorGradingParams.w > 0.0f) {
        _1036 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
        _1053 = (((max(0.0f, (1.0f - _1029)) - _1029) * _1036) + _1029);
        _1054 = (((max(0.0f, (1.0f - _1030)) - _1030) * _1036) + _1030);
        _1055 = (((max(0.0f, (1.0f - _1031)) - _1031) * _1036) + _1031);
      } else {
        _1053 = _1029;
        _1054 = _1030;
        _1055 = _1031;
      }
      _1061 = _userImageAdjust.y + 1.0f;
      _1065 = _userImageAdjust.x + 0.5f;
      _1066 = ((_1053 + -0.5f) * _1061) + _1065;
      _1067 = ((_1054 + -0.5f) * _1061) + _1065;
      _1068 = ((_1055 + -0.5f) * _1061) + _1065;
      _1098 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _1109 = exp2(log2(saturate(mad(_colorBlind0.z, _1068, mad(_colorBlind0.y, _1067, (_colorBlind0.x * _1066))))) * _1098);
      _1110 = exp2(log2(saturate(mad(_colorBlind1.z, _1068, mad(_colorBlind1.y, _1067, (_colorBlind1.x * _1066))))) * _1098);
      _1111 = exp2(log2(saturate(mad(_colorBlind2.z, _1068, mad(_colorBlind2.y, _1067, (_colorBlind2.x * _1066))))) * _1098);
    } else {
      _1109 = _1016;
      _1110 = _1017;
      _1111 = _1018;
    }
  } else {
    _1109 = _737;
    _1110 = _738;
    _1111 = _739;
  }
  if (_etcParams.y > 1.0f) {
    _1120 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _1121 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _1125 = saturate(1.0f - (dot(float2(_1120, _1121), float2(_1120, _1121)) * saturate(_etcParams.y + -1.0f)));  // [sem: expr_sat]
    _1130 = (_1125 * _1109);
    _1131 = (_1125 * _1110);
    _1132 = (_1125 * _1111);
  } else {
    _1130 = _1109;
    _1131 = _1110;
    _1132 = _1111;
  }
  if (_756 && (_etcParams.z > 0.0f)) {
    _1162 = select((_1130 <= 0.0031308f), (_1130 * 12.92f), (((pow(_1130, 0.41666666f)) * 1.055f) + -0.055f));
    _1163 = select((_1131 <= 0.0031308f), (_1131 * 12.92f), (((pow(_1131, 0.41666666f)) * 1.055f) + -0.055f));
    _1164 = select((_1132 <= 0.0031308f), (_1132 * 12.92f), (((pow(_1132, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _1162 = _1130;
    _1163 = _1131;
    _1164 = _1132;
  }
  if (!(!(_etcParams.y >= 1.0f))) {
    _1169 = (float)((uint)((uint)(_740)));
    if (!(_1169 < _viewDir.w)) {
      if (!(_1169 >= (_screenSizeAndInvSize.y - _viewDir.w))) {
        _1178 = _1162;
        _1179 = _1163;
        _1180 = _1164;
      } else {
        _1178 = 0.0f;
        _1179 = 0.0f;
        _1180 = 0.0f;
      }
    } else {
      _1178 = 0.0f;
      _1179 = 0.0f;
      _1180 = 0.0f;
    }
  } else {
    _1178 = _1162;
    _1179 = _1163;
    _1180 = _1164;
  }
  _1190 = exp2(log2(_1178 * 0.0001f) * 0.15930176f);
  _1191 = exp2(log2(_1179 * 0.0001f) * 0.15930176f);
  _1192 = exp2(log2(_1180 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_1190 * 18.6875f) + 1.0f)) * ((_1190 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_1191 * 18.6875f) + 1.0f)) * ((_1191 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_1192 * 18.6875f) + 1.0f)) * ((_1192 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _753;
  return SV_Target;
}
