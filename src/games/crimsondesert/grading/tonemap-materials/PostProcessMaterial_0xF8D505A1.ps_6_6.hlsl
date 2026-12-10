struct PostProcessAfterImageStruct {
  float _afterImageRatio;
  float _afterImageVerticalBlur;
  uint _afterImageColor;
  uint _afterImageNoiseTex;
};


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

cbuffer __3__1__0__0__PostProcessMaterialIndex : register(b2, space1) {
  int _materialIndex : packoffset(c000.x);
  int _passIndex : packoffset(c000.y);
};

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b45, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};

struct BindlessParameters_PostProcessAfterImage {
  PostProcessAfterImageStruct BindlessParameters_PostProcessAfterImage;
};

typedef BindlessParameters_PostProcessAfterImage BindlessParameters_PostProcessAfterImage_t;
ConstantBuffer<BindlessParameters_PostProcessAfterImage_t> BindlessParameters_PostProcessAfterImage[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _20;
  float4 _23;
  int _27;
  float _34;
  float _35;
  float _103;
  float _104;
  float _105;
  float _119;
  float _324;
  float _325;
  float _326;
  float _419;
  float _420;
  float _421;
  float _475;
  float _476;
  float _477;
  float _496;
  float _497;
  float _498;
  float _528;
  float _529;
  float _530;
  float _544;
  float _545;
  float _546;
  float4 _41;
  int _46;
  int _53;
  int _54;
  float _57;
  float _60;
  float _62;
  uint _106;
  float _108;
  float _121;
  bool _122;
  float _125;
  float _127;
  float _128;
  float _151;
  float _152;
  float _153;
  float _155;
  float _156;
  float _157;
  float _159;
  float _160;
  float _161;
  float _177;
  float _178;
  float _179;
  float _180;
  float _181;
  float _188;
  float _189;
  float _190;
  float _209;
  float _210;
  float _211;
  float _212;
  float _213;
  float _214;
  float _215;
  float _216;
  float _217;
  float _263;
  float _264;
  float _265;
  float _266;
  float _267;
  float _268;
  float _269;
  float _271;
  int _273;
  float _277;
  float _286;
  float _287;
  float _288;
  float _289;
  float _295;
  float _298;
  float _305;
  float _306;
  float _307;
  float _336;
  float _361;
  float _362;
  float _363;
  float _382;
  float _383;
  float _384;
  float _385;
  float _388;
  float _390;
  float _394;
  float _395;
  float _396;
  float _397;
  float _399;
  float _402;
  float _422;
  float _423;
  float _427;
  float _431;
  float _432;
  float _433;
  float _434;
  float _436;
  float _437;
  float _438;
  float _440;
  float _441;
  float _442;
  float _444;
  float _445;
  float _446;
  float _459;
  float _464;
  float _486;
  float _487;
  float _491;
  float _499;
  float _534;
  float _535;
  float _539;
  _20 = _materialIndex;
  _23 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _27 = WaveReadLaneFirst(_20);
  // [sem: bindlessParameters_PostProcessAfterImage_load]
  _34 = BindlessParameters_PostProcessAfterImage[((int)((uint)((uint)(select(((uint)_27 < (uint)170000), _27, 0))) + (uint)(0)))].BindlessParameters_PostProcessAfterImage._afterImageRatio;
  _35 = WaveReadLaneFirst(_34);  // [sem: bindlessParameters_PostProcessAfterImage_load_derived]
  [branch]
  if (!(saturate(_35) < 0.0001f)) {
    // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _41 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
    _46 = WaveReadLaneFirst(_20);
    // [sem: bindlessParameters_PostProcessAfterImage_load]
    _53 = BindlessParameters_PostProcessAfterImage[((int)((uint)((uint)(select(((uint)_46 < (uint)170000), _46, 0))) + (uint)(0)))].BindlessParameters_PostProcessAfterImage._afterImageColor;
    _54 = WaveReadLaneFirst(_53);  // [sem: bindlessParameters_PostProcessAfterImage_load_derived]
    _57 = (float)((uint)((uint)(((uint)((uint)(_54)) >> 16) & 255)));
    _60 = (float)((uint)((uint)(((uint)((uint)(_54)) >> 8) & 255)));
    _62 = (float)((uint)((uint)(_54 & 255)));
    _103 = ((((select(((_57 * 0.003921569f) < 0.04045f), (_57 * 0.000303527f), exp2(log2((_57 * 0.003717127f) + 0.052132703f) * 2.4f)) * _41.x) - _23.x) * _41.w) + _23.x);
    _104 = ((((select(((_60 * 0.003921569f) < 0.04045f), (_60 * 0.000303527f), exp2(log2((_60 * 0.003717127f) + 0.052132703f) * 2.4f)) * _41.y) - _23.y) * _41.w) + _23.y);
    _105 = ((((select(((_62 * 0.003921569f) < 0.04045f), (_62 * 0.000303527f), exp2(log2((_62 * 0.003717127f) + 0.052132703f) * 2.4f)) * _41.z) - _23.z) * _41.w) + _23.z);
  } else {
    _103 = _23.x;
    _104 = _23.y;
    _105 = _23.z;
  }
  _106 = (uint)(SV_Position.y);
  _108 = _etcParams.y;
  if (_108 == 1.0f) {
    _119 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _106, 0)))).x) & 127)))) + 0.5f);
  } else {
    _119 = 1.0f;
  }
  _121 = _localToneMappingParams.w;
  _122 = (_121 > 0.0f);
  if (_122) {
    _125 = _exposure0.x;
    _127 = _userImageAdjust.z;
    _128 = _127 * _125;
    _151 = _slopeParams.x;
    _152 = _slopeParams.y;
    _153 = _slopeParams.z;
    _155 = _offsetParams.x;
    _156 = _offsetParams.y;
    _157 = _offsetParams.z;
    _159 = _powerParams.x;
    _160 = _powerParams.y;
    _161 = _powerParams.z;
    _177 = exp2(log2(max(0.0f, (((_128 * max(0.0f, (((_103 * 1.70505f) - (_104 * 0.62179f)) - (_105 * 0.08326f)))) * _151) + _155))) * _159);
    _178 = exp2(log2(max(0.0f, (((max(0.0f, (((_104 * 1.1408f) - (_103 * 0.13026f)) - (_105 * 0.01055f))) * _128) * _152) + _156))) * _160);
    _179 = exp2(log2(max(0.0f, (((max(0.0f, (((_103 * -0.024f) - (_104 * 0.12897f)) + (_105 * 1.15297f))) * _128) * _153) + _157))) * _161);
    _180 = _powerParams.w;
    _181 = dot(float3(_177, _178, _179), float3(0.212671f, 0.71516f, 0.072169f));
    _188 = ((_177 - _181) * _180) + _181;
    _189 = ((_178 - _181) * _180) + _181;
    _190 = ((_179 - _181) * _180) + _181;
    _209 = min(max(log2(mad(_190, 0.079223745f, mad(_189, 0.0784336f, (_188 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _210 = min(max(log2(mad(_190, 0.07916613f, mad(_189, 0.87846863f, (_188 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _211 = min(max(log2(mad(_190, 0.879143f, mad(_189, 0.0784336f, (_188 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _212 = _209 * 0.060606062f;
    _213 = _210 * 0.060606062f;
    _214 = _211 * 0.060606062f;
    _215 = _212 * _212;
    _216 = _213 * _213;
    _217 = _214 * _214;
    _263 = min(0.0f, (-0.0f - (((_209 * 0.0072181816f) + ((_215 * 0.4298f) + (((_215 * _215) * ((31.96f - (_209 * 2.4327273f)) + (_215 * 15.5f))) - ((_209 * 0.41624245f) * _215)))) + -0.00232f)));
    _264 = min(0.0f, (-0.0f - (((_210 * 0.0072181816f) + ((_216 * 0.4298f) + (((_216 * _216) * ((31.96f - (_210 * 2.4327273f)) + (_216 * 15.5f))) - ((_210 * 0.41624245f) * _216)))) + -0.00232f)));
    _265 = min(0.0f, (-0.0f - (((_211 * 0.0072181816f) + ((_217 * 0.4298f) + (((_217 * _217) * ((31.96f - (_211 * 2.4327273f)) + (_217 * 15.5f))) - ((_211 * 0.41624245f) * _217)))) + -0.00232f)));
    _266 = -0.0f - _263;
    _267 = -0.0f - _264;
    _268 = -0.0f - _265;
    _269 = dot(float3(_266, _267, _268), float3(0.2126f, 0.7152f, 0.0722f));
    _271 = _exposure2.x;
    _273 = _nightToneParm;
    if (_273 == 1) {
      _277 = _time.w;
      _286 = exp2(exp2(log2(abs((_277 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _287 = -0.79999995f / _286;
      _288 = -1.2f / _286;
      _289 = 0.20000005f / _286;
      _295 = saturate((_271 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _298 = saturate((_271 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _305 = (_287 + 1.4f) + (_298 * (-0.39999998f - _287));
      _306 = (_288 + 1.6f) + (_298 * (-0.6f - _288));
      _307 = (_289 + 0.9f) + (_298 * (0.5f - _289));
      _324 = (lerp(_306, 1.2f, _295));  // [sem: blended]
      _325 = (lerp(_305, 1.0f, _295));  // [sem: blended]
      _326 = (lerp(_307, 1.4f, _295));  // [sem: blended]
    } else {
      _324 = ((saturate((_271 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _325 = 1.0f;  // [sem: blended]
      _326 = 1.4f;  // [sem: blended]
    }
    _336 = 1.0f - _324;
    _361 = ((exp2(log2(((saturate((_263 * _263) * _266) * _336) + _324) * _266) * _325) - _269) * _326) + _269;
    _362 = ((exp2(log2(((saturate((_264 * _264) * _267) * _336) + _324) * _267) * _325) - _269) * _326) + _269;
    _363 = ((exp2(log2(((saturate((_265 * _265) * _268) * _336) + _324) * _268) * _325) - _269) * _326) + _269;
    _382 = saturate(exp2(log2(mad(_363, -0.09902974f, mad(_362, -0.09802088f, (_361 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _383 = saturate(exp2(log2(mad(_363, -0.098961174f, mad(_362, 1.1519032f, (_361 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _384 = saturate(exp2(log2(mad(_363, 1.1510737f, mad(_362, -0.09804345f, (_361 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _385 = _etcParams.z;
    if (_385 == 0.0f) {
      _388 = _etcParams.w;
      _390 = 1.0f - abs(_388);
      _394 = saturate(_388);  // [sem: _388_sat]
      _395 = (_390 * _382) + _394;
      _396 = (_390 * _383) + _394;
      _397 = (_390 * _384) + _394;
      _399 = _colorGradingParams.w;
      if (_399 > 0.0f) {
        _402 = saturate(_399);  // [sem: _399_sat]
        _419 = (((max(0.0f, (1.0f - _395)) - _395) * _402) + _395);
        _420 = (((max(0.0f, (1.0f - _396)) - _396) * _402) + _396);
        _421 = (((max(0.0f, (1.0f - _397)) - _397) * _402) + _397);
      } else {
        _419 = _395;
        _420 = _396;
        _421 = _397;
      }
      _422 = _userImageAdjust.x;
      _423 = _userImageAdjust.y;
      _427 = _423 + 1.0f;
      _431 = _422 + 0.5f;
      _432 = ((_419 + -0.5f) * _427) + _431;
      _433 = ((_420 + -0.5f) * _427) + _431;
      _434 = ((_421 + -0.5f) * _427) + _431;
      _436 = _colorBlind0.x;
      _437 = _colorBlind0.y;
      _438 = _colorBlind0.z;
      _440 = _colorBlind1.x;
      _441 = _colorBlind1.y;
      _442 = _colorBlind1.z;
      _444 = _colorBlind2.x;
      _445 = _colorBlind2.y;
      _446 = _colorBlind2.z;
      _459 = _userImageAdjust.w;
      _464 = 2.2f / ((min(max(_459, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _475 = exp2(log2(saturate(mad(_438, _434, mad(_437, _433, (_436 * _432))))) * _464);
      _476 = exp2(log2(saturate(mad(_442, _434, mad(_441, _433, (_440 * _432))))) * _464);
      _477 = exp2(log2(saturate(mad(_446, _434, mad(_445, _433, (_444 * _432))))) * _464);
    } else {
      _475 = _382;
      _476 = _383;
      _477 = _384;
    }
  } else {
    _475 = _103;
    _476 = _104;
    _477 = _105;
  }
  if (_108 > 1.0f) {
    _486 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _487 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _491 = saturate(1.0f - (dot(float2(_486, _487), float2(_486, _487)) * saturate(_108 + -1.0f)));  // [sem: expr_sat]
    _496 = (_491 * _475);
    _497 = (_491 * _476);
    _498 = (_491 * _477);
  } else {
    _496 = _475;
    _497 = _476;
    _498 = _477;
  }
  _499 = _etcParams.z;
  if (and(_122, (_499 > 0.0f))) {
    _528 = select((_496 <= 0.0031308f), (_496 * 12.92f), (((pow(_496, 0.41666666f)) * 1.055f) + -0.055f));
    _529 = select((_497 <= 0.0031308f), (_497 * 12.92f), (((pow(_497, 0.41666666f)) * 1.055f) + -0.055f));
    _530 = select((_498 <= 0.0031308f), (_498 * 12.92f), (((pow(_498, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _528 = _496;
    _529 = _497;
    _530 = _498;
  }
  if (!(!(_108 >= 1.0f))) {
    _534 = _viewDir.w;
    _535 = (float)((uint)((uint)(_106)));
    if (!(_535 < _534)) {
      _539 = _screenSizeAndInvSize.y;
      if (!(_535 >= (_539 - _534))) {
        _544 = _528;
        _545 = _529;
        _546 = _530;
      } else {
        _544 = 0.0f;
        _545 = 0.0f;
        _546 = 0.0f;
      }
    } else {
      _544 = 0.0f;
      _545 = 0.0f;
      _546 = 0.0f;
    }
  } else {
    _544 = _528;
    _545 = _529;
    _546 = _530;
  }
  SV_Target.x = _544;
  SV_Target.y = _545;
  SV_Target.z = _546;
  SV_Target.w = _119;
  return SV_Target;
}
