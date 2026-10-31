struct PostProcessActionStruct {
  float _contrast;
  float3 _saturation;
  float _gaussianBlurIntensity;
  float2 _gaussianBlurPosition;
  float _gaussianBlurClampInnerRadius;
  float _gaussianBlurClampHardness;
  float2 _radialBlurPosition;
  float _radialBlurIntensity;
  float _radialBlurClampInnerRadius;
  float _radialBlurClampHardness;
  float _borderRatio;
  float _borderWidth;
  float _borderSmoothness;
  float _borderEdgeNoiseRatio;
  float2 _borderEdgeNoiseOffset;
  float2 _borderEdgeNoiseTile;
  uint _borderColor;
  uint _borderEdgeNoiseTexture;
  float _borderFlickerSpeed;
  float _borderFlickerIntensity;
  float2 _borderFlickerOpacityMinMax;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t17, space36);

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

cbuffer __3__1__0__0__PostProcessSizeConstant : register(b1, space1) {
  float4 _srcTargetSizeAndInv : packoffset(c000.x);
  float4 _destTargetSizAndInv : packoffset(c001.x);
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

struct BindlessParameters_PostProcessAction {
  PostProcessActionStruct BindlessParameters_PostProcessAction;
};

typedef BindlessParameters_PostProcessAction BindlessParameters_PostProcessAction_t;
ConstantBuffer<BindlessParameters_PostProcessAction_t> BindlessParameters_PostProcessAction[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

static const float _global_0[11] = { 0.048393868f, 0.05793798f, 0.066644534f, 0.0736536f, 0.07820809f, 0.079788f, 0.07820809f, 0.0736536f, 0.066644534f, 0.05793798f, 0.048393868f };

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _23;
  float _31;
  int _32;
  float _40;
  int _41;
  float _49;
  float _57;
  float _58;
  float _59;
  int _60;
  float _62;
  float _63;
  float _64;
  int _65;
  float _181;
  float _182;
  float _183;
  float _307;
  float _325;
  float _339;
  float _544;
  float _545;
  float _546;
  float _639;
  float _640;
  float _641;
  float _695;
  float _696;
  float _697;
  float _716;
  float _717;
  float _718;
  float _748;
  float _749;
  float _750;
  float _764;
  float _765;
  float _766;
  float4 _86;
  float _96;
  float _97;
  float _98;
  float _123;
  float _127;
  float _128;
  float _129;
  int _130;
  int _133;
  float4 _140;
  float _150;
  float _151;
  float _152;
  int _186;
  float _195;
  float _196;
  int _199;
  float _208;
  float _209;
  int _212;
  int _220;
  int _229;
  float _237;
  int _238;
  float _246;
  float _252;
  float _255;
  float _256;
  float _265;
  int _266;
  float _274;
  int _277;
  float _286;
  float _287;
  int _295;
  float _303;
  int _309;
  float _317;
  uint _326;
  bool _342;
  float _348;
  float _397;
  float _398;
  float _399;
  float _401;
  float _408;
  float _409;
  float _410;
  float _429;
  float _430;
  float _431;
  float _432;
  float _433;
  float _434;
  float _435;
  float _436;
  float _437;
  float _483;
  float _484;
  float _485;
  float _486;
  float _487;
  float _488;
  float _489;
  float _506;
  float _507;
  float _508;
  float _509;
  float _515;
  float _518;
  float _525;
  float _526;
  float _527;
  float _556;
  float _581;
  float _582;
  float _583;
  float _602;
  float _603;
  float _604;
  float _610;
  float _614;
  float _615;
  float _616;
  float _617;
  float _622;
  float _647;
  float _651;
  float _652;
  float _653;
  float _654;
  float _684;
  float _706;
  float _707;
  float _711;
  float _755;
  float _776;
  float _777;
  float _778;
  int __loop_jump_target = -1;
  _23 = WaveReadLaneFirst(_materialIndex);
  _31 = WaveReadLaneFirst(BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_23 < (uint)170000), _23, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._gaussianBlurIntensity);
  _32 = WaveReadLaneFirst(_materialIndex);
  _40 = WaveReadLaneFirst(BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_32 < (uint)170000), _32, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._radialBlurIntensity);
  _41 = WaveReadLaneFirst(_materialIndex);
  _49 = WaveReadLaneFirst(BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_41 < (uint)170000), _41, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._borderRatio);
  if (_31 > 0.0f) {
    _57 = 0.0f;
    _58 = 0.0f;
    _59 = 0.0f;
    _60 = -5;
    while(true) {
      _62 = _57;
      _63 = _58;
      _64 = _59;
      _65 = -5;
      while(true) {
        // [sem: _3__36__0__0__g_sceneColor_sample]
        _86 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((((((float)((int)(_60))) * _31) * _srcTargetSizeAndInv.z) + TEXCOORD.x), (((((float)((int)(_65))) * _31) * _srcTargetSizeAndInv.w) + TEXCOORD.y)));
        _96 = (pow(_86.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _97 = (pow(_86.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _98 = (pow(_86.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
        _123 = ((_global_0[min((uint)(((int)(_60) + (int)(5))), 10u)]) * (_global_0[min((uint)(((int)(_65) + (int)(5))), 10u)])) * 10000.0f;
        _127 = (exp2(log2(max(0.0f, (_96 + -0.8359375f)) / (18.851562f - (_96 * 18.6875f))) * 6.277395f) * _123) + _62;
        _128 = (exp2(log2(max(0.0f, (_97 + -0.8359375f)) / (18.851562f - (_97 * 18.6875f))) * 6.277395f) * _123) + _63;
        _129 = (exp2(log2(max(0.0f, (_98 + -0.8359375f)) / (18.851562f - (_98 * 18.6875f))) * 6.277395f) * _123) + _64;
        _130 = (int)(_65) + (int)(1);
        if (!(_130 == 6)) {
          _62 = _127;
          _63 = _128;
          _64 = _129;
          _65 = _130;
          continue;
        }
        _133 = (int)(_60) + (int)(1);
        if (!(_133 == 6)) {
          _57 = _127;
          _58 = _128;
          _59 = _129;
          _60 = _133;
          __loop_jump_target = 56;
          break;
        }
        while(true) {
          _181 = (_127 * 1.8792827f);
          _182 = (_128 * 1.8792827f);
          _183 = (_129 * 1.8792827f);
          break;
        }
        break;
      }
      if (__loop_jump_target == 56) {
        __loop_jump_target = -1;
        continue;
      }
      if (__loop_jump_target != -1) {
        break;
      }
      break;
    }
  } else {
    if (_40 > 0.0f) {
      _140 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
      _150 = (pow(_140.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _151 = (pow(_140.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _152 = (pow(_140.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
      _181 = (exp2(log2(max(0.0f, (_150 + -0.8359375f)) / (18.851562f - (_150 * 18.6875f))) * 6.277395f) * 10000.0f);
      _182 = (exp2(log2(max(0.0f, (_151 + -0.8359375f)) / (18.851562f - (_151 * 18.6875f))) * 6.277395f) * 10000.0f);
      _183 = (exp2(log2(max(0.0f, (_152 + -0.8359375f)) / (18.851562f - (_152 * 18.6875f))) * 6.277395f) * 10000.0f);
    } else {
      _181 = 0.0f;
      _182 = 0.0f;
      _183 = 0.0f;
    }
  }
  if (_49 > 0.0f) {
    _186 = WaveReadLaneFirst(_materialIndex);
    _195 = WaveReadLaneFirst(BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_186 < (uint)170000), _186, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._borderEdgeNoiseTile.x);
    _196 = WaveReadLaneFirst(BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_186 < (uint)170000), _186, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._borderEdgeNoiseTile.y);
    _199 = WaveReadLaneFirst(_materialIndex);
    _208 = WaveReadLaneFirst(BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_199 < (uint)170000), _199, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._borderEdgeNoiseOffset.x);
    _209 = WaveReadLaneFirst(BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_199 < (uint)170000), _199, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._borderEdgeNoiseOffset.y);
    _212 = WaveReadLaneFirst(_materialIndex);
    _220 = WaveReadLaneFirst(BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_212 < (uint)170000), _212, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._borderEdgeNoiseTexture);
    _229 = WaveReadLaneFirst(_materialIndex);
    _237 = WaveReadLaneFirst(BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_229 < (uint)170000), _229, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._borderSmoothness);
    _238 = WaveReadLaneFirst(_materialIndex);
    _246 = WaveReadLaneFirst(BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_238 < (uint)170000), _238, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._borderWidth);
    _252 = (1.0f - _246) * 0.5f;
    _255 = max((abs(TEXCOORD.x + -0.5f) - _252), 0.0f);
    _256 = max((abs(TEXCOORD.y + -0.5f) - _252), 0.0f);
    _265 = 1.0f - ((1.0f - saturate(sqrt((_256 * _256) + (_255 * _255)) / _237)) * 2.0f);
    _266 = WaveReadLaneFirst(_materialIndex);
    _274 = WaveReadLaneFirst(BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_266 < (uint)170000), _266, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._borderFlickerSpeed);
    if (_274 > 0.0f) {
      _277 = WaveReadLaneFirst(_materialIndex);
      _286 = WaveReadLaneFirst(BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_277 < (uint)170000), _277, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._borderFlickerOpacityMinMax.x);
      _287 = WaveReadLaneFirst(BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_277 < (uint)170000), _277, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._borderFlickerOpacityMinMax.y);
      _295 = WaveReadLaneFirst(_materialIndex);
      _303 = WaveReadLaneFirst(BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_295 < (uint)170000), _295, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._borderFlickerIntensity);
      _307 = ((min(max(sin((_274 * 3.1415927f) * _time.x), _286), _287) * _265) * _303);
    } else {
      _307 = _265;
    }
    _309 = WaveReadLaneFirst(_materialIndex);
    _317 = WaveReadLaneFirst(BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_309 < (uint)170000), _309, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._borderEdgeNoiseRatio);
    _325 = (min(max(_49, 0.0f), 1.0f) * saturate(saturate(_307) - (_317 * (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_220 < (uint)65000), _220, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_208 + (_195 * TEXCOORD.x)), (_209 + (_196 * TEXCOORD.y)))))).x))));
  } else {
    _325 = 1.0f;
  }
  _326 = (uint)(SV_Position.y);
  if (_etcParams.y == 1.0f) {
    _339 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _326, 0)))).x) & 127)))) + 0.5f);
  } else {
    _339 = _325;
  }
  _342 = (_localToneMappingParams.w > 0.0f);
  if (_342) {
    _348 = _userImageAdjust.z * _exposure0.x;
    _397 = exp2(log2(max(0.0f, (((_348 * max(0.0f, (((_181 * 1.70505f) - (_182 * 0.62179f)) - (_183 * 0.08326f)))) * _slopeParams.x) + _offsetParams.x))) * _powerParams.x);
    _398 = exp2(log2(max(0.0f, (((max(0.0f, (((_182 * 1.1408f) - (_181 * 0.13026f)) - (_183 * 0.01055f))) * _348) * _slopeParams.y) + _offsetParams.y))) * _powerParams.y);
    _399 = exp2(log2(max(0.0f, (((max(0.0f, (((_181 * -0.024f) - (_182 * 0.12897f)) + (_183 * 1.15297f))) * _348) * _slopeParams.z) + _offsetParams.z))) * _powerParams.z);
    _401 = dot(float3(_397, _398, _399), float3(0.212671f, 0.71516f, 0.072169f));
    _408 = ((_397 - _401) * _powerParams.w) + _401;
    _409 = ((_398 - _401) * _powerParams.w) + _401;
    _410 = ((_399 - _401) * _powerParams.w) + _401;
    _429 = min(max(log2(mad(_410, 0.079223745f, mad(_409, 0.0784336f, (_408 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _430 = min(max(log2(mad(_410, 0.07916613f, mad(_409, 0.87846863f, (_408 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _431 = min(max(log2(mad(_410, 0.879143f, mad(_409, 0.0784336f, (_408 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _432 = _429 * 0.060606062f;
    _433 = _430 * 0.060606062f;
    _434 = _431 * 0.060606062f;
    _435 = _432 * _432;
    _436 = _433 * _433;
    _437 = _434 * _434;
    _483 = min(0.0f, (-0.0f - (((_429 * 0.0072181816f) + ((_435 * 0.4298f) + (((_435 * _435) * ((31.96f - (_429 * 2.4327273f)) + (_435 * 15.5f))) - ((_429 * 0.41624245f) * _435)))) + -0.00232f)));
    _484 = min(0.0f, (-0.0f - (((_430 * 0.0072181816f) + ((_436 * 0.4298f) + (((_436 * _436) * ((31.96f - (_430 * 2.4327273f)) + (_436 * 15.5f))) - ((_430 * 0.41624245f) * _436)))) + -0.00232f)));
    _485 = min(0.0f, (-0.0f - (((_431 * 0.0072181816f) + ((_437 * 0.4298f) + (((_437 * _437) * ((31.96f - (_431 * 2.4327273f)) + (_437 * 15.5f))) - ((_431 * 0.41624245f) * _437)))) + -0.00232f)));
    _486 = -0.0f - _483;
    _487 = -0.0f - _484;
    _488 = -0.0f - _485;
    _489 = dot(float3(_486, _487, _488), float3(0.2126f, 0.7152f, 0.0722f));
    if (_nightToneParm == 1) {
      _506 = exp2(exp2(log2(abs((_time.w * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _507 = -0.79999995f / _506;
      _508 = -1.2f / _506;
      _509 = 0.20000005f / _506;
      _515 = saturate((_exposure2.x + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _518 = saturate((_exposure2.x + -0.1f) * 2.0f);  // [sem: expr_sat]
      _525 = (_507 + 1.4f) + (_518 * (-0.39999998f - _507));
      _526 = (_508 + 1.6f) + (_518 * (-0.6f - _508));
      _527 = (_509 + 0.9f) + (_518 * (0.5f - _509));
      _544 = (lerp(_526, 1.2f, _515));  // [sem: blended]
      _545 = (lerp(_525, 1.0f, _515));  // [sem: blended]
      _546 = (lerp(_527, 1.4f, _515));  // [sem: blended]
    } else {
      _544 = ((saturate((_exposure2.x + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _545 = 1.0f;  // [sem: blended]
      _546 = 1.4f;  // [sem: blended]
    }
    _556 = 1.0f - _544;
    _581 = ((exp2(log2(((saturate((_483 * _483) * _486) * _556) + _544) * _486) * _545) - _489) * _546) + _489;
    _582 = ((exp2(log2(((saturate((_484 * _484) * _487) * _556) + _544) * _487) * _545) - _489) * _546) + _489;
    _583 = ((exp2(log2(((saturate((_485 * _485) * _488) * _556) + _544) * _488) * _545) - _489) * _546) + _489;
    _602 = saturate(exp2(log2(mad(_583, -0.09902974f, mad(_582, -0.09802088f, (_581 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _603 = saturate(exp2(log2(mad(_583, -0.098961174f, mad(_582, 1.1519032f, (_581 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _604 = saturate(exp2(log2(mad(_583, 1.1510737f, mad(_582, -0.09804345f, (_581 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    if (_etcParams.z == 0.0f) {
      _610 = 1.0f - abs(_etcParams.w);
      _614 = saturate(_etcParams.w);  // [sem: expr_sat]
      _615 = (_610 * _602) + _614;
      _616 = (_610 * _603) + _614;
      _617 = (_610 * _604) + _614;
      if (_colorGradingParams.w > 0.0f) {
        _622 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
        _639 = (((max(0.0f, (1.0f - _615)) - _615) * _622) + _615);
        _640 = (((max(0.0f, (1.0f - _616)) - _616) * _622) + _616);
        _641 = (((max(0.0f, (1.0f - _617)) - _617) * _622) + _617);
      } else {
        _639 = _615;
        _640 = _616;
        _641 = _617;
      }
      _647 = _userImageAdjust.y + 1.0f;
      _651 = _userImageAdjust.x + 0.5f;
      _652 = ((_639 + -0.5f) * _647) + _651;
      _653 = ((_640 + -0.5f) * _647) + _651;
      _654 = ((_641 + -0.5f) * _647) + _651;
      _684 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _695 = exp2(log2(saturate(mad(_colorBlind0.z, _654, mad(_colorBlind0.y, _653, (_colorBlind0.x * _652))))) * _684);
      _696 = exp2(log2(saturate(mad(_colorBlind1.z, _654, mad(_colorBlind1.y, _653, (_colorBlind1.x * _652))))) * _684);
      _697 = exp2(log2(saturate(mad(_colorBlind2.z, _654, mad(_colorBlind2.y, _653, (_colorBlind2.x * _652))))) * _684);
    } else {
      _695 = _602;
      _696 = _603;
      _697 = _604;
    }
  } else {
    _695 = _181;
    _696 = _182;
    _697 = _183;
  }
  if (_etcParams.y > 1.0f) {
    _706 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _707 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _711 = saturate(1.0f - (dot(float2(_706, _707), float2(_706, _707)) * saturate(_etcParams.y + -1.0f)));  // [sem: expr_sat]
    _716 = (_711 * _695);
    _717 = (_711 * _696);
    _718 = (_711 * _697);
  } else {
    _716 = _695;
    _717 = _696;
    _718 = _697;
  }
  if (_342 && (_etcParams.z > 0.0f)) {
    _748 = select((_716 <= 0.0031308f), (_716 * 12.92f), (((pow(_716, 0.41666666f)) * 1.055f) + -0.055f));
    _749 = select((_717 <= 0.0031308f), (_717 * 12.92f), (((pow(_717, 0.41666666f)) * 1.055f) + -0.055f));
    _750 = select((_718 <= 0.0031308f), (_718 * 12.92f), (((pow(_718, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _748 = _716;
    _749 = _717;
    _750 = _718;
  }
  if (!(!(_etcParams.y >= 1.0f))) {
    _755 = (float)((uint)((uint)(_326)));
    if (!(_755 < _viewDir.w)) {
      if (!(_755 >= (_screenSizeAndInvSize.y - _viewDir.w))) {
        _764 = _748;
        _765 = _749;
        _766 = _750;
      } else {
        _764 = 0.0f;
        _765 = 0.0f;
        _766 = 0.0f;
      }
    } else {
      _764 = 0.0f;
      _765 = 0.0f;
      _766 = 0.0f;
    }
  } else {
    _764 = _748;
    _765 = _749;
    _766 = _750;
  }
  _776 = exp2(log2(_764 * 0.0001f) * 0.15930176f);
  _777 = exp2(log2(_765 * 0.0001f) * 0.15930176f);
  _778 = exp2(log2(_766 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_776 * 18.6875f) + 1.0f)) * ((_776 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_777 * 18.6875f) + 1.0f)) * ((_777 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_778 * 18.6875f) + 1.0f)) * ((_778 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _339;
  return SV_Target;
}
