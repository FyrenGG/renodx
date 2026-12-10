struct PostProcessMirrorStruct {
  float _ratio;
};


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

struct BindlessParameters_PostProcessMirror {
  PostProcessMirrorStruct BindlessParameters_PostProcessMirror;
};

typedef BindlessParameters_PostProcessMirror BindlessParameters_PostProcessMirror_t;
ConstantBuffer<BindlessParameters_PostProcessMirror_t> BindlessParameters_PostProcessMirror[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  float _18;
  int _20;
  int _21;
  float _28;
  float _29;
  float4 _35;
  float _45;
  float _46;
  float _47;
  float _69;
  float _70;
  float _71;
  uint _75;
  float _77;
  float _89;
  float _294;
  float _295;
  float _296;
  float _389;
  float _390;
  float _391;
  float _445;
  float _446;
  float _447;
  float _466;
  float _467;
  float _468;
  float _498;
  float _499;
  float _500;
  float _514;
  float _515;
  float _516;
  float _91;
  bool _92;
  float _95;
  float _97;
  float _98;
  float _121;
  float _122;
  float _123;
  float _125;
  float _126;
  float _127;
  float _129;
  float _130;
  float _131;
  float _147;
  float _148;
  float _149;
  float _150;
  float _151;
  float _158;
  float _159;
  float _160;
  float _179;
  float _180;
  float _181;
  float _182;
  float _183;
  float _184;
  float _185;
  float _186;
  float _187;
  float _233;
  float _234;
  float _235;
  float _236;
  float _237;
  float _238;
  float _239;
  float _241;
  int _243;
  float _247;
  float _256;
  float _257;
  float _258;
  float _259;
  float _265;
  float _268;
  float _275;
  float _276;
  float _277;
  float _306;
  float _331;
  float _332;
  float _333;
  float _352;
  float _353;
  float _354;
  float _355;
  float _358;
  float _360;
  float _364;
  float _365;
  float _366;
  float _367;
  float _369;
  float _372;
  float _392;
  float _393;
  float _397;
  float _401;
  float _402;
  float _403;
  float _404;
  float _406;
  float _407;
  float _408;
  float _410;
  float _411;
  float _412;
  float _414;
  float _415;
  float _416;
  float _429;
  float _434;
  float _456;
  float _457;
  float _461;
  float _469;
  float _504;
  float _505;
  float _509;
  float _526;
  float _527;
  float _528;
  _18 = _postProcessParams.x;
  _20 = _materialIndex;
  _21 = WaveReadLaneFirst(_20);
  // [sem: bindlessParameters_PostProcessMirror_load]
  _28 = BindlessParameters_PostProcessMirror[((int)((uint)((uint)(select(((uint)_21 < (uint)170000), _21, 0))) + (uint)(0)))].BindlessParameters_PostProcessMirror._ratio;
  _29 = WaveReadLaneFirst(_28);  // [sem: bindlessParameters_PostProcessMirror_load_derived]
  // [sem: _3__36__0__0__g_sceneColor_sample]
  _35 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2(select((_29 > 0.5f), (1.0f - TEXCOORD.x), TEXCOORD.x), TEXCOORD.y));
  _45 = (pow(_35.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _46 = (pow(_35.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _47 = (pow(_35.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _69 = exp2(log2(max(0.0f, (_45 + -0.8359375f)) / (18.851562f - (_45 * 18.6875f))) * 6.277395f);
  _70 = exp2(log2(max(0.0f, (_46 + -0.8359375f)) / (18.851562f - (_46 * 18.6875f))) * 6.277395f);
  _71 = exp2(log2(max(0.0f, (_47 + -0.8359375f)) / (18.851562f - (_47 * 18.6875f))) * 6.277395f);
  _75 = (uint)(SV_Position.y);
  _77 = _etcParams.y;
  if (_77 == 1.0f) {
    _89 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _75, 0)))).x) & 127)))) + 0.5f);
  } else {
    _89 = _18;
  }
  _91 = _localToneMappingParams.w;
  _92 = (_91 > 0.0f);
  if (_92) {
    _95 = _exposure0.x;
    _97 = _userImageAdjust.z;
    _98 = _97 * _95;
    _121 = _slopeParams.x;
    _122 = _slopeParams.y;
    _123 = _slopeParams.z;
    _125 = _offsetParams.x;
    _126 = _offsetParams.y;
    _127 = _offsetParams.z;
    _129 = _powerParams.x;
    _130 = _powerParams.y;
    _131 = _powerParams.z;
    _147 = exp2(log2(max(0.0f, (((_98 * max(0.0f, (((_69 * 17050.5f) - (_70 * 6217.9f)) - (_71 * 832.6f)))) * _121) + _125))) * _129);
    _148 = exp2(log2(max(0.0f, (((max(0.0f, (((_70 * 11408.0f) - (_69 * 1302.6001f)) - (_71 * 105.5f))) * _98) * _122) + _126))) * _130);
    _149 = exp2(log2(max(0.0f, (((max(0.0f, (((_69 * -240.0f) - (_70 * 1289.7f)) + (_71 * 11529.699f))) * _98) * _123) + _127))) * _131);
    _150 = _powerParams.w;
    _151 = dot(float3(_147, _148, _149), float3(0.212671f, 0.71516f, 0.072169f));
    _158 = ((_147 - _151) * _150) + _151;
    _159 = ((_148 - _151) * _150) + _151;
    _160 = ((_149 - _151) * _150) + _151;
    _179 = min(max(log2(mad(_160, 0.079223745f, mad(_159, 0.0784336f, (_158 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _180 = min(max(log2(mad(_160, 0.07916613f, mad(_159, 0.87846863f, (_158 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _181 = min(max(log2(mad(_160, 0.879143f, mad(_159, 0.0784336f, (_158 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _182 = _179 * 0.060606062f;
    _183 = _180 * 0.060606062f;
    _184 = _181 * 0.060606062f;
    _185 = _182 * _182;
    _186 = _183 * _183;
    _187 = _184 * _184;
    _233 = min(0.0f, (-0.0f - (((_179 * 0.0072181816f) + ((_185 * 0.4298f) + (((_185 * _185) * ((31.96f - (_179 * 2.4327273f)) + (_185 * 15.5f))) - ((_179 * 0.41624245f) * _185)))) + -0.00232f)));
    _234 = min(0.0f, (-0.0f - (((_180 * 0.0072181816f) + ((_186 * 0.4298f) + (((_186 * _186) * ((31.96f - (_180 * 2.4327273f)) + (_186 * 15.5f))) - ((_180 * 0.41624245f) * _186)))) + -0.00232f)));
    _235 = min(0.0f, (-0.0f - (((_181 * 0.0072181816f) + ((_187 * 0.4298f) + (((_187 * _187) * ((31.96f - (_181 * 2.4327273f)) + (_187 * 15.5f))) - ((_181 * 0.41624245f) * _187)))) + -0.00232f)));
    _236 = -0.0f - _233;
    _237 = -0.0f - _234;
    _238 = -0.0f - _235;
    _239 = dot(float3(_236, _237, _238), float3(0.2126f, 0.7152f, 0.0722f));
    _241 = _exposure2.x;
    _243 = _nightToneParm;
    if (_243 == 1) {
      _247 = _time.w;
      _256 = exp2(exp2(log2(abs((_247 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _257 = -0.79999995f / _256;
      _258 = -1.2f / _256;
      _259 = 0.20000005f / _256;
      _265 = saturate((_241 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _268 = saturate((_241 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _275 = (_257 + 1.4f) + (_268 * (-0.39999998f - _257));
      _276 = (_258 + 1.6f) + (_268 * (-0.6f - _258));
      _277 = (_259 + 0.9f) + (_268 * (0.5f - _259));
      _294 = (lerp(_276, 1.2f, _265));  // [sem: blended]
      _295 = (lerp(_275, 1.0f, _265));  // [sem: blended]
      _296 = (lerp(_277, 1.4f, _265));  // [sem: blended]
    } else {
      _294 = ((saturate((_241 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _295 = 1.0f;  // [sem: blended]
      _296 = 1.4f;  // [sem: blended]
    }
    _306 = 1.0f - _294;
    _331 = ((exp2(log2(((saturate((_233 * _233) * _236) * _306) + _294) * _236) * _295) - _239) * _296) + _239;
    _332 = ((exp2(log2(((saturate((_234 * _234) * _237) * _306) + _294) * _237) * _295) - _239) * _296) + _239;
    _333 = ((exp2(log2(((saturate((_235 * _235) * _238) * _306) + _294) * _238) * _295) - _239) * _296) + _239;
    _352 = saturate(exp2(log2(mad(_333, -0.09902974f, mad(_332, -0.09802088f, (_331 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _353 = saturate(exp2(log2(mad(_333, -0.098961174f, mad(_332, 1.1519032f, (_331 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _354 = saturate(exp2(log2(mad(_333, 1.1510737f, mad(_332, -0.09804345f, (_331 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _355 = _etcParams.z;
    if (_355 == 0.0f) {
      _358 = _etcParams.w;
      _360 = 1.0f - abs(_358);
      _364 = saturate(_358);  // [sem: _358_sat]
      _365 = (_360 * _352) + _364;
      _366 = (_360 * _353) + _364;
      _367 = (_360 * _354) + _364;
      _369 = _colorGradingParams.w;
      if (_369 > 0.0f) {
        _372 = saturate(_369);  // [sem: _369_sat]
        _389 = (((max(0.0f, (1.0f - _365)) - _365) * _372) + _365);
        _390 = (((max(0.0f, (1.0f - _366)) - _366) * _372) + _366);
        _391 = (((max(0.0f, (1.0f - _367)) - _367) * _372) + _367);
      } else {
        _389 = _365;
        _390 = _366;
        _391 = _367;
      }
      _392 = _userImageAdjust.x;
      _393 = _userImageAdjust.y;
      _397 = _393 + 1.0f;
      _401 = _392 + 0.5f;
      _402 = ((_389 + -0.5f) * _397) + _401;
      _403 = ((_390 + -0.5f) * _397) + _401;
      _404 = ((_391 + -0.5f) * _397) + _401;
      _406 = _colorBlind0.x;
      _407 = _colorBlind0.y;
      _408 = _colorBlind0.z;
      _410 = _colorBlind1.x;
      _411 = _colorBlind1.y;
      _412 = _colorBlind1.z;
      _414 = _colorBlind2.x;
      _415 = _colorBlind2.y;
      _416 = _colorBlind2.z;
      _429 = _userImageAdjust.w;
      _434 = 2.2f / ((min(max(_429, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _445 = exp2(log2(saturate(mad(_408, _404, mad(_407, _403, (_406 * _402))))) * _434);
      _446 = exp2(log2(saturate(mad(_412, _404, mad(_411, _403, (_410 * _402))))) * _434);
      _447 = exp2(log2(saturate(mad(_416, _404, mad(_415, _403, (_414 * _402))))) * _434);
    } else {
      _445 = _352;
      _446 = _353;
      _447 = _354;
    }
  } else {
    _445 = (_69 * 10000.0f);
    _446 = (_70 * 10000.0f);
    _447 = (_71 * 10000.0f);
  }
  if (_77 > 1.0f) {
    _456 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _457 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _461 = saturate(1.0f - (dot(float2(_456, _457), float2(_456, _457)) * saturate(_77 + -1.0f)));  // [sem: expr_sat]
    _466 = (_461 * _445);
    _467 = (_461 * _446);
    _468 = (_461 * _447);
  } else {
    _466 = _445;
    _467 = _446;
    _468 = _447;
  }
  _469 = _etcParams.z;
  if (and(_92, (_469 > 0.0f))) {
    _498 = select((_466 <= 0.0031308f), (_466 * 12.92f), (((pow(_466, 0.41666666f)) * 1.055f) + -0.055f));
    _499 = select((_467 <= 0.0031308f), (_467 * 12.92f), (((pow(_467, 0.41666666f)) * 1.055f) + -0.055f));
    _500 = select((_468 <= 0.0031308f), (_468 * 12.92f), (((pow(_468, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _498 = _466;
    _499 = _467;
    _500 = _468;
  }
  if (!(!(_77 >= 1.0f))) {
    _504 = _viewDir.w;
    _505 = (float)((uint)((uint)(_75)));
    if (!(_505 < _504)) {
      _509 = _screenSizeAndInvSize.y;
      if (!(_505 >= (_509 - _504))) {
        _514 = _498;
        _515 = _499;
        _516 = _500;
      } else {
        _514 = 0.0f;
        _515 = 0.0f;
        _516 = 0.0f;
      }
    } else {
      _514 = 0.0f;
      _515 = 0.0f;
      _516 = 0.0f;
    }
  } else {
    _514 = _498;
    _515 = _499;
    _516 = _500;
  }
  _526 = exp2(log2(_514 * 0.0001f) * 0.15930176f);
  _527 = exp2(log2(_515 * 0.0001f) * 0.15930176f);
  _528 = exp2(log2(_516 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_526 * 18.6875f) + 1.0f)) * ((_526 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_527 * 18.6875f) + 1.0f)) * ((_527 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_528 * 18.6875f) + 1.0f)) * ((_528 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _89;
  return SV_Target;
}
