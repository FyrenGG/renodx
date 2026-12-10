struct PostProcessGhost_CDStruct {
  float _ghostFXRatio;
  uint _ghostNoiseTex;
  float _ghostNoiseIntensity;
  float _ghostFXColorInnerBrightness;
  uint _ghostFXColor1;
  uint _ghostFXColor2;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t36, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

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

struct BindlessParameters_PostProcessGhost_CD {
  PostProcessGhost_CDStruct BindlessParameters_PostProcessGhost_CD;
};

typedef BindlessParameters_PostProcessGhost_CD BindlessParameters_PostProcessGhost_CD_t;
ConstantBuffer<BindlessParameters_PostProcessGhost_CD_t> BindlessParameters_PostProcessGhost_CD[] : register(b0, space100);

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
  int _25;
  float _27;
  float _28;
  float4 _32;
  int _36;
  float _43;
  float _44;
  float _157;
  float _158;
  float _159;
  float _173;
  float _378;
  float _379;
  float _380;
  float _473;
  float _474;
  float _475;
  float _529;
  float _530;
  float _531;
  float _550;
  float _551;
  float _552;
  float _582;
  float _583;
  float _584;
  float _598;
  float _599;
  float _600;
  float _48;
  float _52;
  int _55;
  int _62;
  int _63;
  int _72;
  float _79;
  float _80;
  int _81;
  float _88;
  float _89;
  float _91;
  float _94;
  float _95;
  float _97;
  float _98;
  float _107;
  float _108;
  float _122;
  int _131;
  float _138;
  float _139;
  float _140;
  float4 _143;
  uint _160;
  float _162;
  float _175;
  bool _176;
  float _179;
  float _181;
  float _182;
  float _205;
  float _206;
  float _207;
  float _209;
  float _210;
  float _211;
  float _213;
  float _214;
  float _215;
  float _231;
  float _232;
  float _233;
  float _234;
  float _235;
  float _242;
  float _243;
  float _244;
  float _263;
  float _264;
  float _265;
  float _266;
  float _267;
  float _268;
  float _269;
  float _270;
  float _271;
  float _317;
  float _318;
  float _319;
  float _320;
  float _321;
  float _322;
  float _323;
  float _325;
  int _327;
  float _331;
  float _340;
  float _341;
  float _342;
  float _343;
  float _349;
  float _352;
  float _359;
  float _360;
  float _361;
  float _390;
  float _415;
  float _416;
  float _417;
  float _436;
  float _437;
  float _438;
  float _439;
  float _442;
  float _444;
  float _448;
  float _449;
  float _450;
  float _451;
  float _453;
  float _456;
  float _476;
  float _477;
  float _481;
  float _485;
  float _486;
  float _487;
  float _488;
  float _490;
  float _491;
  float _492;
  float _494;
  float _495;
  float _496;
  float _498;
  float _499;
  float _500;
  float _513;
  float _518;
  float _540;
  float _541;
  float _545;
  float _553;
  float _588;
  float _589;
  float _593;
  _25 = _materialIndex;
  _27 = _srcTargetSizeAndInv.x;
  _28 = _srcTargetSizeAndInv.y;
  _32 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _36 = WaveReadLaneFirst(_25);
  // [sem: bindlessParameters_PostProcessGhost_CD_load]
  _43 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_36 < (uint)170000), _36, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostFXRatio;
  _44 = WaveReadLaneFirst(_43);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
  if (!(!(_44 >= 0.001f))) {
    _48 = 4.0f / (_27 / _28);
    _52 = _time.x;
    _55 = WaveReadLaneFirst(_25);
    // [sem: bindlessParameters_PostProcessGhost_CD_load]
    _62 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_55 < (uint)170000), _55, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostNoiseTex;
    _63 = WaveReadLaneFirst(_62);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
    _72 = WaveReadLaneFirst(_25);
    // [sem: bindlessParameters_PostProcessGhost_CD_load]
    _79 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_72 < (uint)170000), _72, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostFXRatio;
    _80 = WaveReadLaneFirst(_79);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
    _81 = WaveReadLaneFirst(_25);
    // [sem: bindlessParameters_PostProcessGhost_CD_load]
    _88 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_81 < (uint)170000), _81, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostNoiseIntensity;
    _89 = WaveReadLaneFirst(_88);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
    _91 = _89 * (_80 * (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_63 < (uint)65000), _63, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((TEXCOORD.x * 3.0f) * _48), ((_52 * 0.3f) + (_48 * TEXCOORD.y)))))).y));
    _94 = (_91 * 0.01f) + TEXCOORD.x;
    _95 = (_91 * 0.05f) + TEXCOORD.y;
    _97 = _customRenderPassSizeInvSize.x;
    _98 = _customRenderPassSizeInvSize.y;
    _107 = _bufferSizeAndInvSize.x;
    _108 = _bufferSizeAndInvSize.y;
    _122 = _nearFarProj.x;
    _131 = WaveReadLaneFirst(_25);
    // [sem: bindlessParameters_PostProcessGhost_CD_load]
    _138 = BindlessParameters_PostProcessGhost_CD[((int)((uint)((uint)(select(((uint)_131 < (uint)170000), _131, 0))) + (uint)(0)))].BindlessParameters_PostProcessGhost_CD._ghostFXRatio;
    _139 = WaveReadLaneFirst(_138);  // [sem: bindlessParameters_PostProcessGhost_CD_load_derived]
    _140 = _139 * saturate(ceil(((_122 / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)((uint)((_107 * _94) + -0.5f))), ((int)((uint)((_108 * _95) + -0.5f))), 0)))).x) & 16777215)))) * 5.960465e-08f))) + 0.05f) - (_122 / max(1e-07f, (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_97 * _94)), ((int)(_98 * _95)), 0)))).x)))));
    // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _143 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
    _157 = (lerp(_32.x, _143.x, _140));  // [sem: blended]
    _158 = (lerp(_32.y, _143.y, _140));  // [sem: blended]
    _159 = (lerp(_32.z, _143.z, _140));  // [sem: blended]
  } else {
    _157 = _32.x;  // [sem: blended]
    _158 = _32.y;  // [sem: blended]
    _159 = _32.z;  // [sem: blended]
  }
  _160 = (uint)(SV_Position.y);
  _162 = _etcParams.y;
  if (_162 == 1.0f) {
    _173 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _160, 0)))).x) & 127)))) + 0.5f);
  } else {
    _173 = 1.0f;
  }
  _175 = _localToneMappingParams.w;
  _176 = (_175 > 0.0f);
  if (_176) {
    _179 = _exposure0.x;
    _181 = _userImageAdjust.z;
    _182 = _181 * _179;
    _205 = _slopeParams.x;
    _206 = _slopeParams.y;
    _207 = _slopeParams.z;
    _209 = _offsetParams.x;
    _210 = _offsetParams.y;
    _211 = _offsetParams.z;
    _213 = _powerParams.x;
    _214 = _powerParams.y;
    _215 = _powerParams.z;
    _231 = exp2(log2(max(0.0f, (((_182 * max(0.0f, (((_157 * 1.70505f) - (_158 * 0.62179f)) - (_159 * 0.08326f)))) * _205) + _209))) * _213);
    _232 = exp2(log2(max(0.0f, (((max(0.0f, (((_158 * 1.1408f) - (_157 * 0.13026f)) - (_159 * 0.01055f))) * _182) * _206) + _210))) * _214);
    _233 = exp2(log2(max(0.0f, (((max(0.0f, (((_157 * -0.024f) - (_158 * 0.12897f)) + (_159 * 1.15297f))) * _182) * _207) + _211))) * _215);
    _234 = _powerParams.w;
    _235 = dot(float3(_231, _232, _233), float3(0.212671f, 0.71516f, 0.072169f));
    _242 = ((_231 - _235) * _234) + _235;
    _243 = ((_232 - _235) * _234) + _235;
    _244 = ((_233 - _235) * _234) + _235;
    _263 = min(max(log2(mad(_244, 0.079223745f, mad(_243, 0.0784336f, (_242 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _264 = min(max(log2(mad(_244, 0.07916613f, mad(_243, 0.87846863f, (_242 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _265 = min(max(log2(mad(_244, 0.879143f, mad(_243, 0.0784336f, (_242 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _266 = _263 * 0.060606062f;
    _267 = _264 * 0.060606062f;
    _268 = _265 * 0.060606062f;
    _269 = _266 * _266;
    _270 = _267 * _267;
    _271 = _268 * _268;
    _317 = min(0.0f, (-0.0f - (((_263 * 0.0072181816f) + ((_269 * 0.4298f) + (((_269 * _269) * ((31.96f - (_263 * 2.4327273f)) + (_269 * 15.5f))) - ((_263 * 0.41624245f) * _269)))) + -0.00232f)));
    _318 = min(0.0f, (-0.0f - (((_264 * 0.0072181816f) + ((_270 * 0.4298f) + (((_270 * _270) * ((31.96f - (_264 * 2.4327273f)) + (_270 * 15.5f))) - ((_264 * 0.41624245f) * _270)))) + -0.00232f)));
    _319 = min(0.0f, (-0.0f - (((_265 * 0.0072181816f) + ((_271 * 0.4298f) + (((_271 * _271) * ((31.96f - (_265 * 2.4327273f)) + (_271 * 15.5f))) - ((_265 * 0.41624245f) * _271)))) + -0.00232f)));
    _320 = -0.0f - _317;
    _321 = -0.0f - _318;
    _322 = -0.0f - _319;
    _323 = dot(float3(_320, _321, _322), float3(0.2126f, 0.7152f, 0.0722f));
    _325 = _exposure2.x;
    _327 = _nightToneParm;
    if (_327 == 1) {
      _331 = _time.w;
      _340 = exp2(exp2(log2(abs((_331 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _341 = -0.79999995f / _340;
      _342 = -1.2f / _340;
      _343 = 0.20000005f / _340;
      _349 = saturate((_325 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _352 = saturate((_325 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _359 = (_341 + 1.4f) + (_352 * (-0.39999998f - _341));
      _360 = (_342 + 1.6f) + (_352 * (-0.6f - _342));
      _361 = (_343 + 0.9f) + (_352 * (0.5f - _343));
      _378 = (lerp(_360, 1.2f, _349));  // [sem: blended]
      _379 = (lerp(_359, 1.0f, _349));  // [sem: blended]
      _380 = (lerp(_361, 1.4f, _349));  // [sem: blended]
    } else {
      _378 = ((saturate((_325 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _379 = 1.0f;  // [sem: blended]
      _380 = 1.4f;  // [sem: blended]
    }
    _390 = 1.0f - _378;
    _415 = ((exp2(log2(((saturate((_317 * _317) * _320) * _390) + _378) * _320) * _379) - _323) * _380) + _323;
    _416 = ((exp2(log2(((saturate((_318 * _318) * _321) * _390) + _378) * _321) * _379) - _323) * _380) + _323;
    _417 = ((exp2(log2(((saturate((_319 * _319) * _322) * _390) + _378) * _322) * _379) - _323) * _380) + _323;
    _436 = saturate(exp2(log2(mad(_417, -0.09902974f, mad(_416, -0.09802088f, (_415 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _437 = saturate(exp2(log2(mad(_417, -0.098961174f, mad(_416, 1.1519032f, (_415 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _438 = saturate(exp2(log2(mad(_417, 1.1510737f, mad(_416, -0.09804345f, (_415 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _439 = _etcParams.z;
    if (_439 == 0.0f) {
      _442 = _etcParams.w;
      _444 = 1.0f - abs(_442);
      _448 = saturate(_442);  // [sem: _442_sat]
      _449 = (_444 * _436) + _448;
      _450 = (_444 * _437) + _448;
      _451 = (_444 * _438) + _448;
      _453 = _colorGradingParams.w;
      if (_453 > 0.0f) {
        _456 = saturate(_453);  // [sem: _453_sat]
        _473 = (((max(0.0f, (1.0f - _449)) - _449) * _456) + _449);
        _474 = (((max(0.0f, (1.0f - _450)) - _450) * _456) + _450);
        _475 = (((max(0.0f, (1.0f - _451)) - _451) * _456) + _451);
      } else {
        _473 = _449;
        _474 = _450;
        _475 = _451;
      }
      _476 = _userImageAdjust.x;
      _477 = _userImageAdjust.y;
      _481 = _477 + 1.0f;
      _485 = _476 + 0.5f;
      _486 = ((_473 + -0.5f) * _481) + _485;
      _487 = ((_474 + -0.5f) * _481) + _485;
      _488 = ((_475 + -0.5f) * _481) + _485;
      _490 = _colorBlind0.x;
      _491 = _colorBlind0.y;
      _492 = _colorBlind0.z;
      _494 = _colorBlind1.x;
      _495 = _colorBlind1.y;
      _496 = _colorBlind1.z;
      _498 = _colorBlind2.x;
      _499 = _colorBlind2.y;
      _500 = _colorBlind2.z;
      _513 = _userImageAdjust.w;
      _518 = 2.2f / ((min(max(_513, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _529 = exp2(log2(saturate(mad(_492, _488, mad(_491, _487, (_490 * _486))))) * _518);
      _530 = exp2(log2(saturate(mad(_496, _488, mad(_495, _487, (_494 * _486))))) * _518);
      _531 = exp2(log2(saturate(mad(_500, _488, mad(_499, _487, (_498 * _486))))) * _518);
    } else {
      _529 = _436;
      _530 = _437;
      _531 = _438;
    }
  } else {
    _529 = _157;
    _530 = _158;
    _531 = _159;
  }
  if (_162 > 1.0f) {
    _540 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _541 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _545 = saturate(1.0f - (dot(float2(_540, _541), float2(_540, _541)) * saturate(_162 + -1.0f)));  // [sem: expr_sat]
    _550 = (_545 * _529);
    _551 = (_545 * _530);
    _552 = (_545 * _531);
  } else {
    _550 = _529;
    _551 = _530;
    _552 = _531;
  }
  _553 = _etcParams.z;
  if (and(_176, (_553 > 0.0f))) {
    _582 = select((_550 <= 0.0031308f), (_550 * 12.92f), (((pow(_550, 0.41666666f)) * 1.055f) + -0.055f));
    _583 = select((_551 <= 0.0031308f), (_551 * 12.92f), (((pow(_551, 0.41666666f)) * 1.055f) + -0.055f));
    _584 = select((_552 <= 0.0031308f), (_552 * 12.92f), (((pow(_552, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _582 = _550;
    _583 = _551;
    _584 = _552;
  }
  if (!(!(_162 >= 1.0f))) {
    _588 = _viewDir.w;
    _589 = (float)((uint)((uint)(_160)));
    if (!(_589 < _588)) {
      _593 = _screenSizeAndInvSize.y;
      if (!(_589 >= (_593 - _588))) {
        _598 = _582;
        _599 = _583;
        _600 = _584;
      } else {
        _598 = 0.0f;
        _599 = 0.0f;
        _600 = 0.0f;
      }
    } else {
      _598 = 0.0f;
      _599 = 0.0f;
      _600 = 0.0f;
    }
  } else {
    _598 = _582;
    _599 = _583;
    _600 = _584;
  }
  SV_Target.x = _598;
  SV_Target.y = _599;
  SV_Target.z = _600;
  SV_Target.w = _173;
  return SV_Target;
}
