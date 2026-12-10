struct PostProcessCameraLensRainStruct {
  float _rainSpeed;
  float _rainUTiling;
  float _rainVTiling;
  float _streakUTiling;
  float _streakVTiling;
  uint _rainNormalTexture;
  uint _rainMaskTexture;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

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

struct BindlessParameters_PostProcessCameraLensRain {
  PostProcessCameraLensRainStruct BindlessParameters_PostProcessCameraLensRain;
};

typedef BindlessParameters_PostProcessCameraLensRain BindlessParameters_PostProcessCameraLensRain_t;
ConstantBuffer<BindlessParameters_PostProcessCameraLensRain_t> BindlessParameters_PostProcessCameraLensRain[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

static const float _global_0[5] = { 0.054712083f, 0.05641284f, 0.056991428f, 0.05641284f, 0.054712083f };

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  float4 _23;
  float _26;
  float _27;
  float _35;
  float _36;
  float _45;
  float _46;
  float _47;
  float _49;
  float _50;
  float _51;
  int _52;
  float _54;
  float _55;
  float _56;
  int _57;
  float _160;
  float _365;
  float _366;
  float _367;
  float _460;
  float _461;
  float _462;
  float _516;
  float _517;
  float _518;
  float _537;
  float _538;
  float _539;
  float _569;
  float _570;
  float _571;
  float _585;
  float _586;
  float _587;
  float _64;
  float4 _75;
  float _82;
  float _83;
  float _84;
  int _85;
  int _88;
  int _95;
  int _101;
  float _108;
  float _109;
  int _111;
  float _118;
  float _119;
  int _121;
  int _128;
  int _129;
  float4 _136;
  float _144;
  float _145;
  float _146;
  uint _147;
  float _149;
  float _162;
  bool _163;
  float _166;
  float _168;
  float _169;
  float _192;
  float _193;
  float _194;
  float _196;
  float _197;
  float _198;
  float _200;
  float _201;
  float _202;
  float _218;
  float _219;
  float _220;
  float _221;
  float _222;
  float _229;
  float _230;
  float _231;
  float _250;
  float _251;
  float _252;
  float _253;
  float _254;
  float _255;
  float _256;
  float _257;
  float _258;
  float _304;
  float _305;
  float _306;
  float _307;
  float _308;
  float _309;
  float _310;
  float _312;
  int _314;
  float _318;
  float _327;
  float _328;
  float _329;
  float _330;
  float _336;
  float _339;
  float _346;
  float _347;
  float _348;
  float _377;
  float _402;
  float _403;
  float _404;
  float _423;
  float _424;
  float _425;
  float _426;
  float _429;
  float _431;
  float _435;
  float _436;
  float _437;
  float _438;
  float _440;
  float _443;
  float _463;
  float _464;
  float _468;
  float _472;
  float _473;
  float _474;
  float _475;
  float _477;
  float _478;
  float _479;
  float _481;
  float _482;
  float _483;
  float _485;
  float _486;
  float _487;
  float _500;
  float _505;
  float _527;
  float _528;
  float _532;
  float _540;
  float _575;
  float _576;
  float _580;
  int __loop_jump_target = -1;
  _23 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _26 = _srcTargetSizeAndInv.x;
  _27 = _srcTargetSizeAndInv.y;
  _35 = _customRenderPassSizeInvSize.x;
  _36 = _customRenderPassSizeInvSize.y;
  _45 = _destTargetSizAndInv.z;
  _46 = _destTargetSizAndInv.w;
  _47 = 1.0f - (((float4)(__3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(((float)((int)((int)(_26 * TEXCOORD.x)))) * _35)), ((int)(((float)((int)((int)(_27 * TEXCOORD.y)))) * _36)), 0)))).x);
  _49 = 0.0f;
  _50 = 0.0f;
  _51 = 0.0f;
  _52 = -2;
  while(true) {
    _54 = _49;
    _55 = _50;
    _56 = _51;
    _57 = -2;
    while(true) {
      _64 = (_global_0[min((uint)(((int)(_52) + (int)(2))), 4u)]) * (_global_0[min((uint)(((int)(_57) + (int)(2))), 4u)]);
      // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _75 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((((_47 * _45) * ((float)((int)(_52)))) + TEXCOORD.x), (((_47 * _46) * ((float)((int)(_57)))) + TEXCOORD.y)));
      _82 = (_75.x * _64) + _54;
      _83 = (_75.y * _64) + _55;
      _84 = (_75.z * _64) + _56;
      _85 = (int)(_57) + (int)(1);
      if (!(_85 == 3)) {
        _54 = _82;
        _55 = _83;
        _56 = _84;
        _57 = _85;
        continue;
      }
      break;
      break;
    }
    _88 = (int)(_52) + (int)(1);
    if (!(_88 == 3)) {
      _49 = _82;
      _50 = _83;
      _51 = _84;
      _52 = _88;
      continue;
    }
    break;
    break;
  }
  _95 = _materialIndex;
  _101 = WaveReadLaneFirst(_95);
  // [sem: bindlessParameters_PostProcessCameraLensRain_load]
  _108 = BindlessParameters_PostProcessCameraLensRain[((int)((uint)((uint)(select(((uint)_101 < (uint)170000), _101, 0))) + (uint)(0)))].BindlessParameters_PostProcessCameraLensRain._rainUTiling;
  _109 = WaveReadLaneFirst(_108);  // [sem: bindlessParameters_PostProcessCameraLensRain_load_derived]
  _111 = WaveReadLaneFirst(_95);
  // [sem: bindlessParameters_PostProcessCameraLensRain_load]
  _118 = BindlessParameters_PostProcessCameraLensRain[((int)((uint)((uint)(select(((uint)_111 < (uint)170000), _111, 0))) + (uint)(0)))].BindlessParameters_PostProcessCameraLensRain._rainVTiling;
  _119 = WaveReadLaneFirst(_118);  // [sem: bindlessParameters_PostProcessCameraLensRain_load_derived]
  _121 = WaveReadLaneFirst(_95);
  // [sem: bindlessParameters_PostProcessCameraLensRain_load]
  _128 = BindlessParameters_PostProcessCameraLensRain[((int)((uint)((uint)(select(((uint)_121 < (uint)170000), _121, 0))) + (uint)(0)))].BindlessParameters_PostProcessCameraLensRain._rainMaskTexture;
  _129 = WaveReadLaneFirst(_128);  // [sem: bindlessParameters_PostProcessCameraLensRain_load_derived]
  _136 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_129 < (uint)65000), _129, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_109 * TEXCOORD.x), (_119 * TEXCOORD.y)));
  _144 = (_136.y * ((_82 * 12.824511f) - _23.x)) + _23.x;
  _145 = (_136.y * ((_83 * 12.824511f) - _23.y)) + _23.y;
  _146 = (_136.y * ((_84 * 12.824511f) - _23.z)) + _23.z;
  _147 = (uint)(SV_Position.y);
  _149 = _etcParams.y;
  if (_149 == 1.0f) {
    _160 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _147, 0)))).x) & 127)))) + 0.5f);
  } else {
    _160 = 1.0f;
  }
  _162 = _localToneMappingParams.w;
  _163 = (_162 > 0.0f);
  if (_163) {
    _166 = _exposure0.x;
    _168 = _userImageAdjust.z;
    _169 = _168 * _166;
    _192 = _slopeParams.x;
    _193 = _slopeParams.y;
    _194 = _slopeParams.z;
    _196 = _offsetParams.x;
    _197 = _offsetParams.y;
    _198 = _offsetParams.z;
    _200 = _powerParams.x;
    _201 = _powerParams.y;
    _202 = _powerParams.z;
    _218 = exp2(log2(max(0.0f, (((_169 * max(0.0f, (((_144 * 1.70505f) - (_145 * 0.62179f)) - (_146 * 0.08326f)))) * _192) + _196))) * _200);
    _219 = exp2(log2(max(0.0f, (((max(0.0f, (((_145 * 1.1408f) - (_144 * 0.13026f)) - (_146 * 0.01055f))) * _169) * _193) + _197))) * _201);
    _220 = exp2(log2(max(0.0f, (((max(0.0f, (((_144 * -0.024f) - (_145 * 0.12897f)) + (_146 * 1.15297f))) * _169) * _194) + _198))) * _202);
    _221 = _powerParams.w;
    _222 = dot(float3(_218, _219, _220), float3(0.212671f, 0.71516f, 0.072169f));
    _229 = ((_218 - _222) * _221) + _222;
    _230 = ((_219 - _222) * _221) + _222;
    _231 = ((_220 - _222) * _221) + _222;
    _250 = min(max(log2(mad(_231, 0.079223745f, mad(_230, 0.0784336f, (_229 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _251 = min(max(log2(mad(_231, 0.07916613f, mad(_230, 0.87846863f, (_229 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _252 = min(max(log2(mad(_231, 0.879143f, mad(_230, 0.0784336f, (_229 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _253 = _250 * 0.060606062f;
    _254 = _251 * 0.060606062f;
    _255 = _252 * 0.060606062f;
    _256 = _253 * _253;
    _257 = _254 * _254;
    _258 = _255 * _255;
    _304 = min(0.0f, (-0.0f - (((_250 * 0.0072181816f) + ((_256 * 0.4298f) + (((_256 * _256) * ((31.96f - (_250 * 2.4327273f)) + (_256 * 15.5f))) - ((_250 * 0.41624245f) * _256)))) + -0.00232f)));
    _305 = min(0.0f, (-0.0f - (((_251 * 0.0072181816f) + ((_257 * 0.4298f) + (((_257 * _257) * ((31.96f - (_251 * 2.4327273f)) + (_257 * 15.5f))) - ((_251 * 0.41624245f) * _257)))) + -0.00232f)));
    _306 = min(0.0f, (-0.0f - (((_252 * 0.0072181816f) + ((_258 * 0.4298f) + (((_258 * _258) * ((31.96f - (_252 * 2.4327273f)) + (_258 * 15.5f))) - ((_252 * 0.41624245f) * _258)))) + -0.00232f)));
    _307 = -0.0f - _304;
    _308 = -0.0f - _305;
    _309 = -0.0f - _306;
    _310 = dot(float3(_307, _308, _309), float3(0.2126f, 0.7152f, 0.0722f));
    _312 = _exposure2.x;
    _314 = _nightToneParm;
    if (_314 == 1) {
      _318 = _time.w;
      _327 = exp2(exp2(log2(abs((_318 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _328 = -0.79999995f / _327;
      _329 = -1.2f / _327;
      _330 = 0.20000005f / _327;
      _336 = saturate((_312 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _339 = saturate((_312 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _346 = (_328 + 1.4f) + (_339 * (-0.39999998f - _328));
      _347 = (_329 + 1.6f) + (_339 * (-0.6f - _329));
      _348 = (_330 + 0.9f) + (_339 * (0.5f - _330));
      _365 = (lerp(_347, 1.2f, _336));  // [sem: blended]
      _366 = (lerp(_346, 1.0f, _336));  // [sem: blended]
      _367 = (lerp(_348, 1.4f, _336));  // [sem: blended]
    } else {
      _365 = ((saturate((_312 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _366 = 1.0f;  // [sem: blended]
      _367 = 1.4f;  // [sem: blended]
    }
    _377 = 1.0f - _365;
    _402 = ((exp2(log2(((saturate((_304 * _304) * _307) * _377) + _365) * _307) * _366) - _310) * _367) + _310;
    _403 = ((exp2(log2(((saturate((_305 * _305) * _308) * _377) + _365) * _308) * _366) - _310) * _367) + _310;
    _404 = ((exp2(log2(((saturate((_306 * _306) * _309) * _377) + _365) * _309) * _366) - _310) * _367) + _310;
    _423 = saturate(exp2(log2(mad(_404, -0.09902974f, mad(_403, -0.09802088f, (_402 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _424 = saturate(exp2(log2(mad(_404, -0.098961174f, mad(_403, 1.1519032f, (_402 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _425 = saturate(exp2(log2(mad(_404, 1.1510737f, mad(_403, -0.09804345f, (_402 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _426 = _etcParams.z;
    if (_426 == 0.0f) {
      _429 = _etcParams.w;
      _431 = 1.0f - abs(_429);
      _435 = saturate(_429);  // [sem: _429_sat]
      _436 = (_431 * _423) + _435;
      _437 = (_431 * _424) + _435;
      _438 = (_431 * _425) + _435;
      _440 = _colorGradingParams.w;
      if (_440 > 0.0f) {
        _443 = saturate(_440);  // [sem: _440_sat]
        _460 = (((max(0.0f, (1.0f - _436)) - _436) * _443) + _436);
        _461 = (((max(0.0f, (1.0f - _437)) - _437) * _443) + _437);
        _462 = (((max(0.0f, (1.0f - _438)) - _438) * _443) + _438);
      } else {
        _460 = _436;
        _461 = _437;
        _462 = _438;
      }
      _463 = _userImageAdjust.x;
      _464 = _userImageAdjust.y;
      _468 = _464 + 1.0f;
      _472 = _463 + 0.5f;
      _473 = ((_460 + -0.5f) * _468) + _472;
      _474 = ((_461 + -0.5f) * _468) + _472;
      _475 = ((_462 + -0.5f) * _468) + _472;
      _477 = _colorBlind0.x;
      _478 = _colorBlind0.y;
      _479 = _colorBlind0.z;
      _481 = _colorBlind1.x;
      _482 = _colorBlind1.y;
      _483 = _colorBlind1.z;
      _485 = _colorBlind2.x;
      _486 = _colorBlind2.y;
      _487 = _colorBlind2.z;
      _500 = _userImageAdjust.w;
      _505 = 2.2f / ((min(max(_500, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _516 = exp2(log2(saturate(mad(_479, _475, mad(_478, _474, (_477 * _473))))) * _505);
      _517 = exp2(log2(saturate(mad(_483, _475, mad(_482, _474, (_481 * _473))))) * _505);
      _518 = exp2(log2(saturate(mad(_487, _475, mad(_486, _474, (_485 * _473))))) * _505);
    } else {
      _516 = _423;
      _517 = _424;
      _518 = _425;
    }
  } else {
    _516 = _144;
    _517 = _145;
    _518 = _146;
  }
  if (_149 > 1.0f) {
    _527 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _528 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _532 = saturate(1.0f - (dot(float2(_527, _528), float2(_527, _528)) * saturate(_149 + -1.0f)));  // [sem: expr_sat]
    _537 = (_532 * _516);
    _538 = (_532 * _517);
    _539 = (_532 * _518);
  } else {
    _537 = _516;
    _538 = _517;
    _539 = _518;
  }
  _540 = _etcParams.z;
  if (and(_163, (_540 > 0.0f))) {
    _569 = select((_537 <= 0.0031308f), (_537 * 12.92f), (((pow(_537, 0.41666666f)) * 1.055f) + -0.055f));
    _570 = select((_538 <= 0.0031308f), (_538 * 12.92f), (((pow(_538, 0.41666666f)) * 1.055f) + -0.055f));
    _571 = select((_539 <= 0.0031308f), (_539 * 12.92f), (((pow(_539, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _569 = _537;
    _570 = _538;
    _571 = _539;
  }
  if (!(!(_149 >= 1.0f))) {
    _575 = _viewDir.w;
    _576 = (float)((uint)((uint)(_147)));
    if (!(_576 < _575)) {
      _580 = _screenSizeAndInvSize.y;
      if (!(_576 >= (_580 - _575))) {
        _585 = _569;
        _586 = _570;
        _587 = _571;
      } else {
        _585 = 0.0f;
        _586 = 0.0f;
        _587 = 0.0f;
      }
    } else {
      _585 = 0.0f;
      _586 = 0.0f;
      _587 = 0.0f;
    }
  } else {
    _585 = _569;
    _586 = _570;
    _587 = _571;
  }
  SV_Target.x = _585;
  SV_Target.y = _586;
  SV_Target.z = _587;
  SV_Target.w = _160;
  return SV_Target;
}
