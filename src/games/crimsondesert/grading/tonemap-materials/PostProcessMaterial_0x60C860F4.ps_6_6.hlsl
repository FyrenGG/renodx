Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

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

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b45, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  float4 _17;
  float _27;
  float _28;
  float _29;
  float _51;
  float _52;
  float _53;
  uint _57;
  float _59;
  float _71;
  float _276;
  float _277;
  float _278;
  float _371;
  float _372;
  float _373;
  float _427;
  float _428;
  float _429;
  float _448;
  float _449;
  float _450;
  float _480;
  float _481;
  float _482;
  float _496;
  float _497;
  float _498;
  float _73;
  bool _74;
  float _77;
  float _79;
  float _80;
  float _103;
  float _104;
  float _105;
  float _107;
  float _108;
  float _109;
  float _111;
  float _112;
  float _113;
  float _129;
  float _130;
  float _131;
  float _132;
  float _133;
  float _140;
  float _141;
  float _142;
  float _161;
  float _162;
  float _163;
  float _164;
  float _165;
  float _166;
  float _167;
  float _168;
  float _169;
  float _215;
  float _216;
  float _217;
  float _218;
  float _219;
  float _220;
  float _221;
  float _223;
  int _225;
  float _229;
  float _238;
  float _239;
  float _240;
  float _241;
  float _247;
  float _250;
  float _257;
  float _258;
  float _259;
  float _288;
  float _313;
  float _314;
  float _315;
  float _334;
  float _335;
  float _336;
  float _337;
  float _340;
  float _342;
  float _346;
  float _347;
  float _348;
  float _349;
  float _351;
  float _354;
  float _374;
  float _375;
  float _379;
  float _383;
  float _384;
  float _385;
  float _386;
  float _388;
  float _389;
  float _390;
  float _392;
  float _393;
  float _394;
  float _396;
  float _397;
  float _398;
  float _411;
  float _416;
  float _438;
  float _439;
  float _443;
  float _451;
  float _486;
  float _487;
  float _491;
  float _508;
  float _509;
  float _510;
  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
  _17 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
  _27 = (pow(_17.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  _28 = (pow(_17.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  _29 = (pow(_17.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  _51 = exp2(log2(max(0.0f, (_27 + -0.8359375f)) / (18.851562f - (_27 * 18.6875f))) * 6.277395f);
  _52 = exp2(log2(max(0.0f, (_28 + -0.8359375f)) / (18.851562f - (_28 * 18.6875f))) * 6.277395f);
  _53 = exp2(log2(max(0.0f, (_29 + -0.8359375f)) / (18.851562f - (_29 * 18.6875f))) * 6.277395f);
  _57 = (uint)(SV_Position.y);
  _59 = _etcParams.y;
  if (_59 == 1.0f) {
    _71 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _57, 0)))).x) & 127)))) + 0.5f);
  } else {
    _71 = 1.0f;
  }
  _73 = _localToneMappingParams.w;
  _74 = (_73 > 0.0f);
  if (_74) {
    _77 = _exposure0.x;
    _79 = _userImageAdjust.z;
    _80 = _79 * _77;
    _103 = _slopeParams.x;
    _104 = _slopeParams.y;
    _105 = _slopeParams.z;
    _107 = _offsetParams.x;
    _108 = _offsetParams.y;
    _109 = _offsetParams.z;
    _111 = _powerParams.x;
    _112 = _powerParams.y;
    _113 = _powerParams.z;
    _129 = exp2(log2(max(0.0f, (((_80 * max(0.0f, (((_51 * 17050.5f) - (_52 * 6217.9f)) - (_53 * 832.6f)))) * _103) + _107))) * _111);
    _130 = exp2(log2(max(0.0f, (((max(0.0f, (((_52 * 11408.0f) - (_51 * 1302.6001f)) - (_53 * 105.5f))) * _80) * _104) + _108))) * _112);
    _131 = exp2(log2(max(0.0f, (((max(0.0f, (((_51 * -240.0f) - (_52 * 1289.7f)) + (_53 * 11529.699f))) * _80) * _105) + _109))) * _113);
    _132 = _powerParams.w;
    _133 = dot(float3(_129, _130, _131), float3(0.212671f, 0.71516f, 0.072169f));
    _140 = ((_129 - _133) * _132) + _133;
    _141 = ((_130 - _133) * _132) + _133;
    _142 = ((_131 - _133) * _132) + _133;
    _161 = min(max(log2(mad(_142, 0.079223745f, mad(_141, 0.0784336f, (_140 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _162 = min(max(log2(mad(_142, 0.07916613f, mad(_141, 0.87846863f, (_140 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _163 = min(max(log2(mad(_142, 0.879143f, mad(_141, 0.0784336f, (_140 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _164 = _161 * 0.060606062f;
    _165 = _162 * 0.060606062f;
    _166 = _163 * 0.060606062f;
    _167 = _164 * _164;
    _168 = _165 * _165;
    _169 = _166 * _166;
    _215 = min(0.0f, (-0.0f - (((_161 * 0.0072181816f) + ((_167 * 0.4298f) + (((_167 * _167) * ((31.96f - (_161 * 2.4327273f)) + (_167 * 15.5f))) - ((_161 * 0.41624245f) * _167)))) + -0.00232f)));
    _216 = min(0.0f, (-0.0f - (((_162 * 0.0072181816f) + ((_168 * 0.4298f) + (((_168 * _168) * ((31.96f - (_162 * 2.4327273f)) + (_168 * 15.5f))) - ((_162 * 0.41624245f) * _168)))) + -0.00232f)));
    _217 = min(0.0f, (-0.0f - (((_163 * 0.0072181816f) + ((_169 * 0.4298f) + (((_169 * _169) * ((31.96f - (_163 * 2.4327273f)) + (_169 * 15.5f))) - ((_163 * 0.41624245f) * _169)))) + -0.00232f)));
    _218 = -0.0f - _215;
    _219 = -0.0f - _216;
    _220 = -0.0f - _217;
    _221 = dot(float3(_218, _219, _220), float3(0.2126f, 0.7152f, 0.0722f));
    _223 = _exposure2.x;
    _225 = _nightToneParm;
    if (_225 == 1) {
      _229 = _time.w;
      _238 = exp2(exp2(log2(abs((_229 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _239 = -0.79999995f / _238;
      _240 = -1.2f / _238;
      _241 = 0.20000005f / _238;
      _247 = saturate((_223 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _250 = saturate((_223 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _257 = (_239 + 1.4f) + (_250 * (-0.39999998f - _239));
      _258 = (_240 + 1.6f) + (_250 * (-0.6f - _240));
      _259 = (_241 + 0.9f) + (_250 * (0.5f - _241));
      _276 = (lerp(_258, 1.2f, _247));  // [sem: blended]
      _277 = (lerp(_257, 1.0f, _247));  // [sem: blended]
      _278 = (lerp(_259, 1.4f, _247));  // [sem: blended]
    } else {
      _276 = ((saturate((_223 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _277 = 1.0f;  // [sem: blended]
      _278 = 1.4f;  // [sem: blended]
    }
    _288 = 1.0f - _276;
    _313 = ((exp2(log2(((saturate((_215 * _215) * _218) * _288) + _276) * _218) * _277) - _221) * _278) + _221;
    _314 = ((exp2(log2(((saturate((_216 * _216) * _219) * _288) + _276) * _219) * _277) - _221) * _278) + _221;
    _315 = ((exp2(log2(((saturate((_217 * _217) * _220) * _288) + _276) * _220) * _277) - _221) * _278) + _221;
    _334 = saturate(exp2(log2(mad(_315, -0.09902974f, mad(_314, -0.09802088f, (_313 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _335 = saturate(exp2(log2(mad(_315, -0.098961174f, mad(_314, 1.1519032f, (_313 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _336 = saturate(exp2(log2(mad(_315, 1.1510737f, mad(_314, -0.09804345f, (_313 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _337 = _etcParams.z;
    if (_337 == 0.0f) {
      _340 = _etcParams.w;
      _342 = 1.0f - abs(_340);
      _346 = saturate(_340);  // [sem: _340_sat]
      _347 = (_342 * _334) + _346;
      _348 = (_342 * _335) + _346;
      _349 = (_342 * _336) + _346;
      _351 = _colorGradingParams.w;
      if (_351 > 0.0f) {
        _354 = saturate(_351);  // [sem: _351_sat]
        _371 = (((max(0.0f, (1.0f - _347)) - _347) * _354) + _347);
        _372 = (((max(0.0f, (1.0f - _348)) - _348) * _354) + _348);
        _373 = (((max(0.0f, (1.0f - _349)) - _349) * _354) + _349);
      } else {
        _371 = _347;
        _372 = _348;
        _373 = _349;
      }
      _374 = _userImageAdjust.x;
      _375 = _userImageAdjust.y;
      _379 = _375 + 1.0f;
      _383 = _374 + 0.5f;
      _384 = ((_371 + -0.5f) * _379) + _383;
      _385 = ((_372 + -0.5f) * _379) + _383;
      _386 = ((_373 + -0.5f) * _379) + _383;
      _388 = _colorBlind0.x;
      _389 = _colorBlind0.y;
      _390 = _colorBlind0.z;
      _392 = _colorBlind1.x;
      _393 = _colorBlind1.y;
      _394 = _colorBlind1.z;
      _396 = _colorBlind2.x;
      _397 = _colorBlind2.y;
      _398 = _colorBlind2.z;
      _411 = _userImageAdjust.w;
      _416 = 2.2f / ((min(max(_411, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _427 = exp2(log2(saturate(mad(_390, _386, mad(_389, _385, (_388 * _384))))) * _416);
      _428 = exp2(log2(saturate(mad(_394, _386, mad(_393, _385, (_392 * _384))))) * _416);
      _429 = exp2(log2(saturate(mad(_398, _386, mad(_397, _385, (_396 * _384))))) * _416);
    } else {
      _427 = _334;
      _428 = _335;
      _429 = _336;
    }
  } else {
    _427 = (_51 * 10000.0f);
    _428 = (_52 * 10000.0f);
    _429 = (_53 * 10000.0f);
  }
  if (_59 > 1.0f) {
    _438 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _439 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _443 = saturate(1.0f - (dot(float2(_438, _439), float2(_438, _439)) * saturate(_59 + -1.0f)));  // [sem: expr_sat]
    _448 = (_443 * _427);
    _449 = (_443 * _428);
    _450 = (_443 * _429);
  } else {
    _448 = _427;
    _449 = _428;
    _450 = _429;
  }
  _451 = _etcParams.z;
  if (and(_74, (_451 > 0.0f))) {
    _480 = select((_448 <= 0.0031308f), (_448 * 12.92f), (((pow(_448, 0.41666666f)) * 1.055f) + -0.055f));
    _481 = select((_449 <= 0.0031308f), (_449 * 12.92f), (((pow(_449, 0.41666666f)) * 1.055f) + -0.055f));
    _482 = select((_450 <= 0.0031308f), (_450 * 12.92f), (((pow(_450, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _480 = _448;
    _481 = _449;
    _482 = _450;
  }
  if (!(!(_59 >= 1.0f))) {
    _486 = _viewDir.w;
    _487 = (float)((uint)((uint)(_57)));
    if (!(_487 < _486)) {
      _491 = _screenSizeAndInvSize.y;
      if (!(_487 >= (_491 - _486))) {
        _496 = _480;
        _497 = _481;
        _498 = _482;
      } else {
        _496 = 0.0f;
        _497 = 0.0f;
        _498 = 0.0f;
      }
    } else {
      _496 = 0.0f;
      _497 = 0.0f;
      _498 = 0.0f;
    }
  } else {
    _496 = _480;
    _497 = _481;
    _498 = _482;
  }
  _508 = exp2(log2(_496 * 0.0001f) * 0.15930176f);
  _509 = exp2(log2(_497 * 0.0001f) * 0.15930176f);
  _510 = exp2(log2(_498 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_508 * 18.6875f) + 1.0f)) * ((_508 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_509 * 18.6875f) + 1.0f)) * ((_509 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_510 * 18.6875f) + 1.0f)) * ((_510 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _71;
  return SV_Target;
}
