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
  float4 _32;
  float _42;
  float _43;
  float _44;
  float _69;
  float _70;
  float _71;
  int _72;
  float _82;
  float _83;
  float _84;
  int _85;
  float _95;
  float _96;
  float _97;
  int _98;
  float _108;
  float _109;
  float _110;
  uint2 _112;
  int _129;
  float4 _140;
  float _153;
  float _154;
  float _155;
  float _157;
  float _158;
  float _159;
  float _160;
  float _170;
  int _171;
  int _179;
  float _182;
  float _185;
  float _187;
  float _212;
  float _213;
  float _214;
  int _215;
  int _223;
  float _226;
  float _229;
  float _231;
  float _264;
  float _266;
  float _267;
  float _268;
  float _269;
  float _295;
  float _303;
  float _305;
  float _307;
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
  float _339;
  int _347;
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
  float _443;
  float _450;
  float _451;
  float _452;
  float _461;
  float _462;
  float _463;
  float _464;
  float _465;
  float _491;
  float _492;
  uint2 _494;
  int _516;
  float _526;
  float _527;
  float _528;
  float _540;
  float _542;
  float _543;
  int _568;
  float _572;
  float _574;
  int _577;
  float _587;
  float _588;
  float _589;
  float _600;
  uint2 _624;
  float _661;
  float _662;
  float _663;
  float _664;
  float _671;
  float _672;
  float _673;
  float _677;
  float _693;
  float _694;
  float _695;
  float _696;
  float _703;
  float _704;
  float _705;
  float _709;
  float _725;
  float _726;
  float _727;
  float _728;
  float _735;
  float _736;
  float _737;
  float _741;
  int _758;
  float _766;
  int _768;
  float _776;
  float _779;
  float _781;
  float _783;
  float _785;
  uint _786;
  bool _802;
  float _808;
  float _857;
  float _858;
  float _859;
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
  float _1070;
  float _1074;
  float _1075;
  float _1076;
  float _1077;
  float _1082;
  float _1107;
  float _1111;
  float _1112;
  float _1113;
  float _1114;
  float _1144;
  float _1163;
  float _1164;
  float _1168;
  float _1212;
  float _1233;
  float _1234;
  float _1235;
  int __loop_jump_target = -1;
  _32 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _42 = (pow(_32.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _43 = (pow(_32.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _44 = (pow(_32.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _69 = exp2(log2(max(0.0f, (_42 + -0.8359375f)) / (18.851562f - (_42 * 18.6875f))) * 6.277395f) * 10000.0f;
  _70 = exp2(log2(max(0.0f, (_43 + -0.8359375f)) / (18.851562f - (_43 * 18.6875f))) * 6.277395f) * 10000.0f;
  _71 = exp2(log2(max(0.0f, (_44 + -0.8359375f)) / (18.851562f - (_44 * 18.6875f))) * 6.277395f) * 10000.0f;
  _72 = WaveReadLaneFirst(_materialIndex);
  _82 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_72 < (uint)170000), _72, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMin.x);
  _83 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_72 < (uint)170000), _72, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMin.y);
  _84 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_72 < (uint)170000), _72, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMin.z);
  _85 = WaveReadLaneFirst(_materialIndex);
  _95 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_85 < (uint)170000), _85, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMax.x);
  _96 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_85 < (uint)170000), _85, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMax.y);
  _97 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_85 < (uint)170000), _85, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionBBoxMax.z);
  _98 = WaveReadLaneFirst(_materialIndex);
  _108 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_98 < (uint)170000), _98, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x);
  _109 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_98 < (uint)170000), _98, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y);
  _110 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_98 < (uint)170000), _98, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z);
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_112.x, _112.y);
  _129 = (((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_112.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_112.y))))))) + 0.5f) * TEXCOORD.y)), 0)))).x) & 255;
  // [sem: _3__36__0__0__g_gbufferNormal_load]
  _140 = __3__36__0__0__g_gbufferNormal.Load(int3(((int)((uint)((_bufferSizeAndInvSize.x * TEXCOORD.x) + -0.5f))), ((int)((uint)((_bufferSizeAndInvSize.y * TEXCOORD.y) + -0.5f))), 0));
  _153 = (saturate(_140.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _154 = (saturate(_140.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _155 = (saturate(_140.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_gbufferNormal_load_derived]
  _157 = rsqrt(dot(float3(_153, _154, _155), float3(_153, _154, _155)));  // [sem: invLength]
  _158 = _157 * _153;
  _159 = _157 * _154;
  _160 = _155 * _157;
  _170 = 1.0f - abs(dot(float3(_158, _159, _160), float3((-0.0f - _viewDir.x), (-0.0f - _viewDir.y), (-0.0f - _viewDir.z))));
  _171 = WaveReadLaneFirst(_materialIndex);
  _179 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_171 < (uint)170000), _171, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingValidColor);
  _182 = (float)((uint)((uint)(((uint)((uint)(_179)) >> 16) & 255)));
  _185 = (float)((uint)((uint)(((uint)((uint)(_179)) >> 8) & 255)));
  _187 = (float)((uint)((uint)(_179 & 255)));
  _212 = select(((_182 * 0.003921569f) < 0.04045f), (_182 * 0.000303527f), exp2(log2((_182 * 0.003717127f) + 0.052132703f) * 2.4f));
  _213 = select(((_185 * 0.003921569f) < 0.04045f), (_185 * 0.000303527f), exp2(log2((_185 * 0.003717127f) + 0.052132703f) * 2.4f));
  _214 = select(((_187 * 0.003921569f) < 0.04045f), (_187 * 0.000303527f), exp2(log2((_187 * 0.003717127f) + 0.052132703f) * 2.4f));
  _215 = WaveReadLaneFirst(_materialIndex);
  _223 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_215 < (uint)170000), _215, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingInvalidColor);
  _226 = (float)((uint)((uint)(((uint)((uint)(_223)) >> 16) & 255)));
  _229 = (float)((uint)((uint)(((uint)((uint)(_223)) >> 8) & 255)));
  _231 = (float)((uint)((uint)(_223 & 255)));
  _264 = (sin(_time.x * 3.1415927f) * 0.3f) + 0.70000005f;
  _266 = (TEXCOORD.x * 2.0f) + -1.0f;
  _267 = TEXCOORD.y * 2.0f;
  _268 = 1.0f - _267;
  _269 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
  _295 = mad((_invViewProj[1].y), _268, ((_invViewProj[1].x) * _266));
  _303 = mad((_invViewProj[3].y), _268, ((_invViewProj[3].x) * _266));
  _305 = mad((_invViewProj[3].z), _269, _303) + (_invViewProj[3].w);
  _307 = (mad((_invViewProj[1].z), _269, _295) + (_invViewProj[1].w)) / _305;
  _319 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_customRenderPassSizeInvSize.x * TEXCOORD.x)), ((int)(_customRenderPassSizeInvSize.y * TEXCOORD.y)), 0)))).x));
  _325 = ((mad((_invViewProj[1].z), _319, _295) + (_invViewProj[1].w)) / (mad((_invViewProj[3].z), _319, _303) + (_invViewProj[3].w))) - _109;
  if (_325 > -0.05f) {
    _330 = saturate((_325 + 0.05f) * 10.0f);  // [sem: expr_sat]
    _331 = WaveReadLaneFirst(_materialIndex);
    _339 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_331 < (uint)170000), _331, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio);
    _345 = ((((_170 * 0.1f) * _264) * _330) * _339);
    _346 = _330;
  } else {
    _345 = 0.0f;
    _346 = _325;
  }
  _347 = WaveReadLaneFirst(_materialIndex);
  _355 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_347 < (uint)170000), _347, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionYaw);
  _356 = _355 * 0.017453292f;
  _357 = sin(_356);
  _358 = cos(_356);
  _359 = ((mad((_invViewProj[0].z), _269, mad((_invViewProj[0].y), _268, ((_invViewProj[0].x) * _266))) + (_invViewProj[0].w)) / _305) - _108;
  _360 = ((mad((_invViewProj[2].z), _269, mad((_invViewProj[2].y), _268, ((_invViewProj[2].x) * _266))) + (_invViewProj[2].w)) / _305) - _110;
  _366 = ((_358 * _359) - (_357 * _360)) + _108;
  _368 = ((_357 * _359) + _110) + (_358 * _360);
  if ((_307 < _96) && ((_366 < _95) && (_366 > _82))) {
    _381 = ((_368 > _84) && ((_307 > _83) && (_368 < _97)));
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
    _435 = WaveReadLaneFirst(_materialIndex);
    _443 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_435 < (uint)170000), _435, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio);
    _447 = ((max((((_401 * _401) * _401) * select((abs(dot(float3(_421, _422, _423), float3((_411 * _409), 0.0f, (_411 * _408)))) < 0.97f), 1.0f, 0.0f)), (((_402 * _402) * _402) * select((abs(dot(float3(_421, _422, _423), float3((_416 * _414), 0.0f, (_416 * _409)))) < 0.97f), 1.0f, 0.0f))) * _170) * _443);
  } else {
    _447 = 0.0f;
  }
  _450 = select(((_226 * 0.003921569f) < 0.04045f), (_226 * 0.000303527f), exp2(log2((_226 * 0.003717127f) + 0.052132703f) * 2.4f)) - _212;
  _451 = select(((_229 * 0.003921569f) < 0.04045f), (_229 * 0.000303527f), exp2(log2((_229 * 0.003717127f) + 0.052132703f) * 2.4f)) - _213;
  _452 = select(((_231 * 0.003921569f) < 0.04045f), (_231 * 0.000303527f), exp2(log2((_231 * 0.003717127f) + 0.052132703f) * 2.4f)) - _214;
  _461 = max(0.001f, _exposure0.x);
  _462 = ((_housingPreviewState * _450) + _212) / _461;
  _463 = ((_housingPreviewState * _451) + _213) / _461;
  _464 = ((_housingPreviewState * _452) + _214) / _461;
  _465 = saturate(_447);  // [sem: _447_sat]
  _484 = -1.0f;
  _485 = 1.0f;
  _486 = 0;
  while(true) {
    _491 = saturate((_485 * _screenSizeAndInvSize.z) + TEXCOORD.x);  // [sem: expr_sat]
    _492 = saturate((_484 * _screenSizeAndInvSize.w) + TEXCOORD.y);  // [sem: expr_sat]
    __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_494.x, _494.y);
    bool __branch_chain_483;
    if (!(((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_494.x))))))) + 0.5f) * _491)), ((int)((((float)((int)((int)((float)((int)((int)(_494.y))))))) + 0.5f) * _492)), 0)))).x) & 255) == _renderPassHousing)) {
      __branch_chain_483 = true;
    } else {
      _516 = WaveReadLaneFirst(_materialIndex);
      _526 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_516 < (uint)170000), _516, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x);
      _527 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_516 < (uint)170000), _516, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y);
      _528 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_516 < (uint)170000), _516, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z);
      _540 = (_491 * 2.0f) + -1.0f;
      _542 = 1.0f - (_492 * 2.0f);
      _543 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_customRenderPassSizeInvSize.x * _491)), ((int)(_customRenderPassSizeInvSize.y * _492)), 0)))).x));
      if (!((((mad((_invViewProj[1].z), _543, mad((_invViewProj[1].y), _542, ((_invViewProj[1].x) * _540))) + (_invViewProj[1].w)) / (mad((_invViewProj[3].z), _543, mad((_invViewProj[3].y), _542, ((_invViewProj[3].x) * _540))) + (_invViewProj[3].w))) - _527) >= -0.05f)) {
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
    _577 = WaveReadLaneFirst(_materialIndex);
    _587 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_577 < (uint)170000), _577, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.x);
    _588 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_577 < (uint)170000), _577, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.y);
    _589 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_577 < (uint)170000), _577, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingCollisionPivot.z);
    _600 = max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_customRenderPassSizeInvSize.x * TEXCOORD.x)), ((int)(_customRenderPassSizeInvSize.y * TEXCOORD.y)), 0)))).x));
    __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_624.x, _624.y);
    if (_129 == _renderPassHousing) {
      _661 = max(0.001f, _exposure0.x);
      _662 = ((_housingPreviewState * _450) + _212) / _661;
      _663 = ((_housingPreviewState * _451) + _213) / _661;
      _664 = ((_housingPreviewState * _452) + _214) / _661;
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
      if (_129 == _renderPassHousingSelected) {
        _693 = max(0.001f, _exposure0.x);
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
        if (_129 == _renderPassHousingHover) {
          _725 = max(0.001f, _exposure0.x);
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
    _758 = WaveReadLaneFirst(_materialIndex);
    _766 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_758 < (uint)170000), _758, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio);
    _768 = WaveReadLaneFirst(_materialIndex);
    _776 = WaveReadLaneFirst(BindlessParameters_PostProcessHousing_CD[((int)((uint)((uint)(select(((uint)_768 < (uint)170000), _768, 0))) + (uint)(0)))].BindlessParameters_PostProcessHousing_CD._housingPreviewRatio);
    _779 = ((((((float4)(__3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y)))).w) * 0.4f) * _776) + (_766 * (_576 - select((((((mad((_invViewProj[1].z), _600, mad((_invViewProj[1].y), _268, ((_invViewProj[1].x) * _266))) + (_invViewProj[1].w)) / (mad((_invViewProj[3].z), _600, mad((_invViewProj[3].y), _268, ((_invViewProj[3].x) * _266))) + (_invViewProj[3].w))) - _588) >= -0.05f) && (((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_624.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_624.y))))))) + 0.5f) * TEXCOORD.y)), 0)))).x) & 255) == _renderPassHousing)), 1.0f, 0.0f)))) * _264;
    _781 = (_779 * _752) + _755;
    _783 = (_779 * _753) + _756;
    _785 = (_779 * _754) + _757;
    _786 = (uint)(SV_Position.y);
    if (_etcParams.y == 1.0f) {
      _799 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _786, 0)))).x) & 127)))) + 0.5f);
    } else {
      _799 = 1.0f;
    }
    _802 = (_localToneMappingParams.w > 0.0f);
    if (_802) {
      _808 = _userImageAdjust.z * _exposure0.x;
      _857 = exp2(log2(max(0.0f, (((_808 * max(0.0f, (((_781 * 1.70505f) - (_783 * 0.62179f)) - (_785 * 0.08326f)))) * _slopeParams.x) + _offsetParams.x))) * _powerParams.x);
      _858 = exp2(log2(max(0.0f, (((max(0.0f, (((_783 * 1.1408f) - (_781 * 0.13026f)) - (_785 * 0.01055f))) * _808) * _slopeParams.y) + _offsetParams.y))) * _powerParams.y);
      _859 = exp2(log2(max(0.0f, (((max(0.0f, (((_781 * -0.024f) - (_783 * 0.12897f)) + (_785 * 1.15297f))) * _808) * _slopeParams.z) + _offsetParams.z))) * _powerParams.z);
      _861 = dot(float3(_857, _858, _859), float3(0.212671f, 0.71516f, 0.072169f));
      _868 = ((_857 - _861) * _powerParams.w) + _861;
      _869 = ((_858 - _861) * _powerParams.w) + _861;
      _870 = ((_859 - _861) * _powerParams.w) + _861;
      _889 = min(max(log2(mad(_870, 0.079223745f, mad(_869, 0.0784336f, (_868 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
      _890 = min(max(log2(mad(_870, 0.07916613f, mad(_869, 0.87846863f, (_868 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
      _891 = min(max(log2(mad(_870, 0.879143f, mad(_869, 0.0784336f, (_868 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
      _892 = _889 * 0.060606062f;
      _893 = _890 * 0.060606062f;
      _894 = _891 * 0.060606062f;
      _895 = _892 * _892;
      _896 = _893 * _893;
      _897 = _894 * _894;
      _943 = min(0.0f, (-0.0f - (((_889 * 0.0072181816f) + ((_895 * 0.4298f) + (((_895 * _895) * ((31.96f - (_889 * 2.4327273f)) + (_895 * 15.5f))) - ((_889 * 0.41624245f) * _895)))) + -0.00232f)));
      _944 = min(0.0f, (-0.0f - (((_890 * 0.0072181816f) + ((_896 * 0.4298f) + (((_896 * _896) * ((31.96f - (_890 * 2.4327273f)) + (_896 * 15.5f))) - ((_890 * 0.41624245f) * _896)))) + -0.00232f)));
      _945 = min(0.0f, (-0.0f - (((_891 * 0.0072181816f) + ((_897 * 0.4298f) + (((_897 * _897) * ((31.96f - (_891 * 2.4327273f)) + (_897 * 15.5f))) - ((_891 * 0.41624245f) * _897)))) + -0.00232f)));
      _946 = -0.0f - _943;
      _947 = -0.0f - _944;
      _948 = -0.0f - _945;
      _949 = dot(float3(_946, _947, _948), float3(0.2126f, 0.7152f, 0.0722f));
      if (_nightToneParm == 1) {
        _966 = exp2(exp2(log2(abs((_time.w * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
        _967 = -0.79999995f / _966;
        _968 = -1.2f / _966;
        _969 = 0.20000005f / _966;
        _975 = saturate((_exposure2.x + -0.6f) * 0.10638298f);  // [sem: expr_sat]
        _978 = saturate((_exposure2.x + -0.1f) * 2.0f);  // [sem: expr_sat]
        _985 = (_967 + 1.4f) + (_978 * (-0.39999998f - _967));
        _986 = (_968 + 1.6f) + (_978 * (-0.6f - _968));
        _987 = (_969 + 0.9f) + (_978 * (0.5f - _969));
        _1004 = (lerp(_986, 1.2f, _975));  // [sem: blended]
        _1005 = (lerp(_985, 1.0f, _975));  // [sem: blended]
        _1006 = (lerp(_987, 1.4f, _975));  // [sem: blended]
      } else {
        _1004 = ((saturate((_exposure2.x + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
        _1005 = 1.0f;  // [sem: blended]
        _1006 = 1.4f;  // [sem: blended]
      }
      _1016 = 1.0f - _1004;
      _1041 = ((exp2(log2(((saturate((_943 * _943) * _946) * _1016) + _1004) * _946) * _1005) - _949) * _1006) + _949;
      _1042 = ((exp2(log2(((saturate((_944 * _944) * _947) * _1016) + _1004) * _947) * _1005) - _949) * _1006) + _949;
      _1043 = ((exp2(log2(((saturate((_945 * _945) * _948) * _1016) + _1004) * _948) * _1005) - _949) * _1006) + _949;
      _1062 = saturate(exp2(log2(mad(_1043, -0.09902974f, mad(_1042, -0.09802088f, (_1041 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
      _1063 = saturate(exp2(log2(mad(_1043, -0.098961174f, mad(_1042, 1.1519032f, (_1041 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
      _1064 = saturate(exp2(log2(mad(_1043, 1.1510737f, mad(_1042, -0.09804345f, (_1041 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
      if (_etcParams.z == 0.0f) {
        _1070 = 1.0f - abs(_etcParams.w);
        _1074 = saturate(_etcParams.w);  // [sem: expr_sat]
        _1075 = (_1070 * _1062) + _1074;
        _1076 = (_1070 * _1063) + _1074;
        _1077 = (_1070 * _1064) + _1074;
        if (_colorGradingParams.w > 0.0f) {
          _1082 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
          _1099 = (((max(0.0f, (1.0f - _1075)) - _1075) * _1082) + _1075);
          _1100 = (((max(0.0f, (1.0f - _1076)) - _1076) * _1082) + _1076);
          _1101 = (((max(0.0f, (1.0f - _1077)) - _1077) * _1082) + _1077);
        } else {
          _1099 = _1075;
          _1100 = _1076;
          _1101 = _1077;
        }
        _1107 = _userImageAdjust.y + 1.0f;
        _1111 = _userImageAdjust.x + 0.5f;
        _1112 = ((_1099 + -0.5f) * _1107) + _1111;
        _1113 = ((_1100 + -0.5f) * _1107) + _1111;
        _1114 = ((_1101 + -0.5f) * _1107) + _1111;
        _1144 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
        _1155 = exp2(log2(saturate(mad(_colorBlind0.z, _1114, mad(_colorBlind0.y, _1113, (_colorBlind0.x * _1112))))) * _1144);
        _1156 = exp2(log2(saturate(mad(_colorBlind1.z, _1114, mad(_colorBlind1.y, _1113, (_colorBlind1.x * _1112))))) * _1144);
        _1157 = exp2(log2(saturate(mad(_colorBlind2.z, _1114, mad(_colorBlind2.y, _1113, (_colorBlind2.x * _1112))))) * _1144);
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
    if (_etcParams.y > 1.0f) {
      _1163 = abs(_266);
      _1164 = abs(_267 + -1.0f);
      _1168 = saturate(1.0f - (dot(float2(_1163, _1164), float2(_1163, _1164)) * saturate(_etcParams.y + -1.0f)));  // [sem: expr_sat]
      _1173 = (_1168 * _1155);
      _1174 = (_1168 * _1156);
      _1175 = (_1168 * _1157);
    } else {
      _1173 = _1155;
      _1174 = _1156;
      _1175 = _1157;
    }
    if (_802 && (_etcParams.z > 0.0f)) {
      _1205 = select((_1173 <= 0.0031308f), (_1173 * 12.92f), (((pow(_1173, 0.41666666f)) * 1.055f) + -0.055f));
      _1206 = select((_1174 <= 0.0031308f), (_1174 * 12.92f), (((pow(_1174, 0.41666666f)) * 1.055f) + -0.055f));
      _1207 = select((_1175 <= 0.0031308f), (_1175 * 12.92f), (((pow(_1175, 0.41666666f)) * 1.055f) + -0.055f));
    } else {
      _1205 = _1173;
      _1206 = _1174;
      _1207 = _1175;
    }
    if (!(!(_etcParams.y >= 1.0f))) {
      _1212 = (float)((uint)((uint)(_786)));
      if (!(_1212 < _viewDir.w)) {
        if (!(_1212 >= (_screenSizeAndInvSize.y - _viewDir.w))) {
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
    break;
  }
  return SV_Target;
}
