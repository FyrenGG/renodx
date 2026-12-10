struct PostProcessDirectionalBlurStruct {
  float _intensity;
  float _noiseStrength;
  float _direction;
  float _noiseScale;
  uint _noiseTexture;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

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

struct BindlessParameters_PostProcessDirectionalBlur {
  PostProcessDirectionalBlurStruct BindlessParameters_PostProcessDirectionalBlur;
};

typedef BindlessParameters_PostProcessDirectionalBlur BindlessParameters_PostProcessDirectionalBlur_t;
ConstantBuffer<BindlessParameters_PostProcessDirectionalBlur_t> BindlessParameters_PostProcessDirectionalBlur[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _17;
  int _18;
  float _25;
  float _26;
  int _29;
  int _36;
  int _37;
  int _46;
  float _53;
  float _54;
  int _58;
  float _65;
  float _66;
  int _67;
  float _74;
  float _75;
  float _77;
  float _78;
  float _79;
  int _80;
  float _133;
  float _338;
  float _339;
  float _340;
  float _433;
  float _434;
  float _435;
  float _489;
  float _490;
  float _491;
  float _510;
  float _511;
  float _512;
  float _542;
  float _543;
  float _544;
  float _558;
  float _559;
  float _560;
  float _83;
  float _84;
  float _87;
  float _88;
  float4 _93;
  float4 _102;
  float _106;
  float _107;
  float _108;
  int _109;
  float _116;
  uint _120;
  float _122;
  float _135;
  bool _136;
  float _139;
  float _141;
  float _142;
  float _165;
  float _166;
  float _167;
  float _169;
  float _170;
  float _171;
  float _173;
  float _174;
  float _175;
  float _191;
  float _192;
  float _193;
  float _194;
  float _195;
  float _202;
  float _203;
  float _204;
  float _223;
  float _224;
  float _225;
  float _226;
  float _227;
  float _228;
  float _229;
  float _230;
  float _231;
  float _277;
  float _278;
  float _279;
  float _280;
  float _281;
  float _282;
  float _283;
  float _285;
  int _287;
  float _291;
  float _300;
  float _301;
  float _302;
  float _303;
  float _309;
  float _312;
  float _319;
  float _320;
  float _321;
  float _350;
  float _375;
  float _376;
  float _377;
  float _396;
  float _397;
  float _398;
  float _399;
  float _402;
  float _404;
  float _408;
  float _409;
  float _410;
  float _411;
  float _413;
  float _416;
  float _436;
  float _437;
  float _441;
  float _445;
  float _446;
  float _447;
  float _448;
  float _450;
  float _451;
  float _452;
  float _454;
  float _455;
  float _456;
  float _458;
  float _459;
  float _460;
  float _473;
  float _478;
  float _500;
  float _501;
  float _505;
  float _513;
  float _548;
  float _549;
  float _553;
  int __loop_jump_target = -1;
  _17 = _materialIndex;
  _18 = WaveReadLaneFirst(_17);
  // [sem: bindlessParameters_PostProcessDirectionalBlur_load]
  _25 = BindlessParameters_PostProcessDirectionalBlur[((int)((uint)((uint)(select(((uint)_18 < (uint)170000), _18, 0))) + (uint)(0)))].BindlessParameters_PostProcessDirectionalBlur._noiseScale;
  _26 = WaveReadLaneFirst(_25);  // [sem: bindlessParameters_PostProcessDirectionalBlur_load_derived]
  _29 = WaveReadLaneFirst(_17);
  // [sem: bindlessParameters_PostProcessDirectionalBlur_load]
  _36 = BindlessParameters_PostProcessDirectionalBlur[((int)((uint)((uint)(select(((uint)_29 < (uint)170000), _29, 0))) + (uint)(0)))].BindlessParameters_PostProcessDirectionalBlur._noiseTexture;
  _37 = WaveReadLaneFirst(_36);  // [sem: bindlessParameters_PostProcessDirectionalBlur_load_derived]
  _46 = WaveReadLaneFirst(_17);
  // [sem: bindlessParameters_PostProcessDirectionalBlur_load]
  _53 = BindlessParameters_PostProcessDirectionalBlur[((int)((uint)((uint)(select(((uint)_46 < (uint)170000), _46, 0))) + (uint)(0)))].BindlessParameters_PostProcessDirectionalBlur._direction;
  _54 = WaveReadLaneFirst(_53);  // [sem: bindlessParameters_PostProcessDirectionalBlur_load_derived]
  _58 = WaveReadLaneFirst(_17);
  // [sem: bindlessParameters_PostProcessDirectionalBlur_load]
  _65 = BindlessParameters_PostProcessDirectionalBlur[((int)((uint)((uint)(select(((uint)_58 < (uint)170000), _58, 0))) + (uint)(0)))].BindlessParameters_PostProcessDirectionalBlur._intensity;
  _66 = WaveReadLaneFirst(_65);  // [sem: bindlessParameters_PostProcessDirectionalBlur_load_derived]
  _67 = WaveReadLaneFirst(_17);
  // [sem: bindlessParameters_PostProcessDirectionalBlur_load]
  _74 = BindlessParameters_PostProcessDirectionalBlur[((int)((uint)((uint)(select(((uint)_67 < (uint)170000), _67, 0))) + (uint)(0)))].BindlessParameters_PostProcessDirectionalBlur._noiseStrength;
  _75 = WaveReadLaneFirst(_74);  // [sem: bindlessParameters_PostProcessDirectionalBlur_load_derived]
  _77 = 0.0f;
  _78 = 0.0f;
  _79 = 0.0f;
  _80 = 1;
  while(true) {
    _83 = (_66 * 0.03125f) * ((float)((int)(_80)));
    _84 = _75 * (((float4)(__0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_37 < (uint)65000), _37, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_26 * TEXCOORD.x), (_26 * TEXCOORD.y))))).x);
    _87 = _83 * (_84 + (-0.0f - sin(_54)));
    _88 = _83 * (_84 + cos(_54));
    // [sem: _3__36__0__0__g_sceneColor_sample]
    _93 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2((_87 + TEXCOORD.x), (_88 + TEXCOORD.y)));
    // [sem: _3__36__0__0__g_sceneColor_sample]
    _102 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2((TEXCOORD.x - _87), (TEXCOORD.y - _88)));
    _106 = (_93.x + _77) + _102.x;
    _107 = (_93.y + _78) + _102.y;
    _108 = (_93.z + _79) + _102.z;
    _109 = (int)(_80) + (int)(1);
    if (!(_109 == 33)) {
      _77 = _106;
      _78 = _107;
      _79 = _108;
      _80 = _109;
      continue;
    }
    break;
    break;
  }
  _116 = _postProcessParams.x;
  _120 = (uint)(SV_Position.y);
  _122 = _etcParams.y;
  if (_122 == 1.0f) {
    _133 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _120, 0)))).x) & 127)))) + 0.5f);
  } else {
    _133 = _116;
  }
  _135 = _localToneMappingParams.w;
  _136 = (_135 > 0.0f);
  if (_136) {
    _139 = _exposure0.x;
    _141 = _userImageAdjust.z;
    _142 = _141 * _139;
    _165 = _slopeParams.x;
    _166 = _slopeParams.y;
    _167 = _slopeParams.z;
    _169 = _offsetParams.x;
    _170 = _offsetParams.y;
    _171 = _offsetParams.z;
    _173 = _powerParams.x;
    _174 = _powerParams.y;
    _175 = _powerParams.z;
    _191 = exp2(log2(max(0.0f, (((_142 * max(0.0f, (((_106 * 0.026641406f) - (_107 * 0.009715469f)) - (_108 * 0.0013009375f)))) * _165) + _169))) * _173);
    _192 = exp2(log2(max(0.0f, (((max(0.0f, (((_107 * 0.017825f) - (_106 * 0.0020353126f)) - (_108 * 0.00016484375f))) * _142) * _166) + _170))) * _174);
    _193 = exp2(log2(max(0.0f, (((max(0.0f, (((_106 * -0.000375f) - (_107 * 0.0020151562f)) + (_108 * 0.018015156f))) * _142) * _167) + _171))) * _175);
    _194 = _powerParams.w;
    _195 = dot(float3(_191, _192, _193), float3(0.212671f, 0.71516f, 0.072169f));
    _202 = ((_191 - _195) * _194) + _195;
    _203 = ((_192 - _195) * _194) + _195;
    _204 = ((_193 - _195) * _194) + _195;
    _223 = min(max(log2(mad(_204, 0.079223745f, mad(_203, 0.0784336f, (_202 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _224 = min(max(log2(mad(_204, 0.07916613f, mad(_203, 0.87846863f, (_202 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _225 = min(max(log2(mad(_204, 0.879143f, mad(_203, 0.0784336f, (_202 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _226 = _223 * 0.060606062f;
    _227 = _224 * 0.060606062f;
    _228 = _225 * 0.060606062f;
    _229 = _226 * _226;
    _230 = _227 * _227;
    _231 = _228 * _228;
    _277 = min(0.0f, (-0.0f - (((_223 * 0.0072181816f) + ((_229 * 0.4298f) + (((_229 * _229) * ((31.96f - (_223 * 2.4327273f)) + (_229 * 15.5f))) - ((_223 * 0.41624245f) * _229)))) + -0.00232f)));
    _278 = min(0.0f, (-0.0f - (((_224 * 0.0072181816f) + ((_230 * 0.4298f) + (((_230 * _230) * ((31.96f - (_224 * 2.4327273f)) + (_230 * 15.5f))) - ((_224 * 0.41624245f) * _230)))) + -0.00232f)));
    _279 = min(0.0f, (-0.0f - (((_225 * 0.0072181816f) + ((_231 * 0.4298f) + (((_231 * _231) * ((31.96f - (_225 * 2.4327273f)) + (_231 * 15.5f))) - ((_225 * 0.41624245f) * _231)))) + -0.00232f)));
    _280 = -0.0f - _277;
    _281 = -0.0f - _278;
    _282 = -0.0f - _279;
    _283 = dot(float3(_280, _281, _282), float3(0.2126f, 0.7152f, 0.0722f));
    _285 = _exposure2.x;
    _287 = _nightToneParm;
    if (_287 == 1) {
      _291 = _time.w;
      _300 = exp2(exp2(log2(abs((_291 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _301 = -0.79999995f / _300;
      _302 = -1.2f / _300;
      _303 = 0.20000005f / _300;
      _309 = saturate((_285 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _312 = saturate((_285 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _319 = (_301 + 1.4f) + (_312 * (-0.39999998f - _301));
      _320 = (_302 + 1.6f) + (_312 * (-0.6f - _302));
      _321 = (_303 + 0.9f) + (_312 * (0.5f - _303));
      _338 = (lerp(_320, 1.2f, _309));  // [sem: blended]
      _339 = (lerp(_319, 1.0f, _309));  // [sem: blended]
      _340 = (lerp(_321, 1.4f, _309));  // [sem: blended]
    } else {
      _338 = ((saturate((_285 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _339 = 1.0f;  // [sem: blended]
      _340 = 1.4f;  // [sem: blended]
    }
    _350 = 1.0f - _338;
    _375 = ((exp2(log2(((saturate((_277 * _277) * _280) * _350) + _338) * _280) * _339) - _283) * _340) + _283;
    _376 = ((exp2(log2(((saturate((_278 * _278) * _281) * _350) + _338) * _281) * _339) - _283) * _340) + _283;
    _377 = ((exp2(log2(((saturate((_279 * _279) * _282) * _350) + _338) * _282) * _339) - _283) * _340) + _283;
    _396 = saturate(exp2(log2(mad(_377, -0.09902974f, mad(_376, -0.09802088f, (_375 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _397 = saturate(exp2(log2(mad(_377, -0.098961174f, mad(_376, 1.1519032f, (_375 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _398 = saturate(exp2(log2(mad(_377, 1.1510737f, mad(_376, -0.09804345f, (_375 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _399 = _etcParams.z;
    if (_399 == 0.0f) {
      _402 = _etcParams.w;
      _404 = 1.0f - abs(_402);
      _408 = saturate(_402);  // [sem: _402_sat]
      _409 = (_404 * _396) + _408;
      _410 = (_404 * _397) + _408;
      _411 = (_404 * _398) + _408;
      _413 = _colorGradingParams.w;
      if (_413 > 0.0f) {
        _416 = saturate(_413);  // [sem: _413_sat]
        _433 = (((max(0.0f, (1.0f - _409)) - _409) * _416) + _409);
        _434 = (((max(0.0f, (1.0f - _410)) - _410) * _416) + _410);
        _435 = (((max(0.0f, (1.0f - _411)) - _411) * _416) + _411);
      } else {
        _433 = _409;
        _434 = _410;
        _435 = _411;
      }
      _436 = _userImageAdjust.x;
      _437 = _userImageAdjust.y;
      _441 = _437 + 1.0f;
      _445 = _436 + 0.5f;
      _446 = ((_433 + -0.5f) * _441) + _445;
      _447 = ((_434 + -0.5f) * _441) + _445;
      _448 = ((_435 + -0.5f) * _441) + _445;
      _450 = _colorBlind0.x;
      _451 = _colorBlind0.y;
      _452 = _colorBlind0.z;
      _454 = _colorBlind1.x;
      _455 = _colorBlind1.y;
      _456 = _colorBlind1.z;
      _458 = _colorBlind2.x;
      _459 = _colorBlind2.y;
      _460 = _colorBlind2.z;
      _473 = _userImageAdjust.w;
      _478 = 2.2f / ((min(max(_473, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _489 = exp2(log2(saturate(mad(_452, _448, mad(_451, _447, (_450 * _446))))) * _478);
      _490 = exp2(log2(saturate(mad(_456, _448, mad(_455, _447, (_454 * _446))))) * _478);
      _491 = exp2(log2(saturate(mad(_460, _448, mad(_459, _447, (_458 * _446))))) * _478);
    } else {
      _489 = _396;
      _490 = _397;
      _491 = _398;
    }
  } else {
    _489 = (_106 * 0.015625f);
    _490 = (_107 * 0.015625f);
    _491 = (_108 * 0.015625f);
  }
  if (_122 > 1.0f) {
    _500 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _501 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _505 = saturate(1.0f - (dot(float2(_500, _501), float2(_500, _501)) * saturate(_122 + -1.0f)));  // [sem: expr_sat]
    _510 = (_505 * _489);
    _511 = (_505 * _490);
    _512 = (_505 * _491);
  } else {
    _510 = _489;
    _511 = _490;
    _512 = _491;
  }
  _513 = _etcParams.z;
  if (and(_136, (_513 > 0.0f))) {
    _542 = select((_510 <= 0.0031308f), (_510 * 12.92f), (((pow(_510, 0.41666666f)) * 1.055f) + -0.055f));
    _543 = select((_511 <= 0.0031308f), (_511 * 12.92f), (((pow(_511, 0.41666666f)) * 1.055f) + -0.055f));
    _544 = select((_512 <= 0.0031308f), (_512 * 12.92f), (((pow(_512, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _542 = _510;
    _543 = _511;
    _544 = _512;
  }
  if (!(!(_122 >= 1.0f))) {
    _548 = _viewDir.w;
    _549 = (float)((uint)((uint)(_120)));
    if (!(_549 < _548)) {
      _553 = _screenSizeAndInvSize.y;
      if (!(_549 >= (_553 - _548))) {
        _558 = _542;
        _559 = _543;
        _560 = _544;
      } else {
        _558 = 0.0f;
        _559 = 0.0f;
        _560 = 0.0f;
      }
    } else {
      _558 = 0.0f;
      _559 = 0.0f;
      _560 = 0.0f;
    }
  } else {
    _558 = _542;
    _559 = _543;
    _560 = _544;
  }
  SV_Target.x = _558;
  SV_Target.y = _559;
  SV_Target.z = _560;
  SV_Target.w = _133;
  return SV_Target;
}
