Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t79, space36);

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

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b47, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointBlackBorder : register(s11, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  float _83;
  float _84;
  float _101;
  float _102;
  float _103;
  float _104;
  float _105;
  float _106;
  float _126;
  float _127;
  float _171;
  float _172;
  float _173;
  float _760;
  float _761;
  float _762;
  float _798;
  float _799;
  float _800;
  float _902;
  float _26;
  float _28;
  float _44;
  float _62;
  float _63;
  float4 _87;
  float4 _95;
  float _137;
  float _138;
  float _142;
  float _147;
  float _151;
  float _156;
  float _160;
  float _166;
  uint _181;
  uint _182;
  float _187;
  float _217;
  float _219;
  float _221;
  float _235;
  float _236;
  float _237;
  float _239;
  float _246;
  float _249;
  float _250;
  float _253;
  float _256;
  float _259;
  float _281;
  float _282;
  float _283;
  float _296;
  float _297;
  float _298;
  float _301;
  float _309;
  float4 _317;
  float4 _322;
  float4 _327;
  float4 _332;
  float _369;
  float _370;
  float _371;
  float _372;
  float _379;
  float _382;
  float _383;
  float _386;
  float _389;
  float _392;
  float _414;
  float _415;
  float _416;
  float _430;
  float _465;
  float _466;
  float _467;
  float _468;
  float _475;
  float _478;
  float _479;
  float _482;
  float _485;
  float _488;
  float _510;
  float _511;
  float _512;
  float _526;
  float _561;
  float _562;
  float _563;
  float _564;
  float _571;
  float _574;
  float _575;
  float _578;
  float _581;
  float _584;
  float _606;
  float _607;
  float _608;
  float _622;
  float _657;
  float _658;
  float _659;
  float _660;
  float _667;
  float _670;
  float _671;
  float _674;
  float _677;
  float _680;
  float _702;
  float _703;
  float _704;
  float _718;
  float _727;
  float _734;
  float _737;
  float _769;
  float _773;
  float _774;
  float _775;
  float _776;
  float _781;
  float _806;
  float _810;
  float _811;
  float _812;
  float _813;
  float _843;
  float _854;
  float _855;
  float _856;
  float _884;
  float _887;
  float _888;
  float _905;
  float _906;
  float _910;
  bool _919;
  if (_postProcessParams1.z > 0.0f) {
    _26 = ((_postProcessParams1.x * 0.5f) * _screenSizeAndInvSize.y) * _screenSizeAndInvSize.z;
    _28 = _postProcessParams1.y * -0.5f;
    [branch]
    if (_postProcessParams1.w > 0.5f) {
      _44 = 1.0f - (max(max(max((abs(_26) - (_screenSizeAndInvSize.z * 4.0f)), 0.0f), max((abs(_28) - (_screenSizeAndInvSize.w * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _83 = min(max(((0.5f - _26) + (_44 * (TEXCOORD.x + -0.5f))), _screenSizeAndInvSize.z), (1.0f - _screenSizeAndInvSize.z));
      _84 = min(max(((0.5f - _28) + (_44 * (TEXCOORD.y + -0.5f))), _screenSizeAndInvSize.w), (1.0f - _screenSizeAndInvSize.w));
    } else {
      _62 = 1.0f - (_screenSizeAndInvSize.z * 2.0f);
      _63 = 1.0f - (_screenSizeAndInvSize.w * 2.0f);
      _83 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _screenSizeAndInvSize.z) - _26) / _62))) * _62) + _screenSizeAndInvSize.z);
      _84 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _28) - _screenSizeAndInvSize.w) / _63))) * _63) + _screenSizeAndInvSize.w);
    }
    _87 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_83, _84), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _101 = _83;
    _102 = _84;
    _103 = _87.x;
    _104 = _87.y;
    _105 = _87.z;
    _106 = _87.w;
  } else {
    _95 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _101 = TEXCOORD.x;
    _102 = TEXCOORD.y;
    _103 = _95.x;
    _104 = _95.y;
    _105 = _95.z;
    _106 = _95.w;
  }
  if (_postProcessParams.w > 0.0f) {
    _126 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_postProcessParams.w * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _101), _102), 0.0f))).x);
    _127 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, ((_postProcessParams.w * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _102)), 0.0f))).z);
  } else {
    _126 = _103;
    _127 = _105;
  }
  if (_slopeParams.w > 0.0f) {
    _137 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _time.x;
    _138 = _137 * 0.7692308f;
    _142 = frac(abs(_138));
    _147 = _137 * 0.08130081f;
    _151 = frac(abs(_147));
    _156 = ((select((_147 >= (-0.0f - _147)), _151, (-0.0f - _151)) * 1230.0f) + 10.0f) * ((select((_138 >= (-0.0f - _138)), _142, (-0.0f - _142)) * 13.0f) + 1.0f);
    _160 = frac(abs(_156));
    _166 = ((0.0075000525f - (select((_156 >= (-0.0f - _156)), _160, (-0.0f - _160)) * 0.15f)) * _slopeParams.w) + 1.0f;
    _171 = (_166 * _126);
    _172 = (_166 * _104);
    _173 = (_166 * _127);
  } else {
    _171 = _126;
    _172 = _104;
    _173 = _127;
  }
  _181 = (uint)(_screenSizeAndInvSize.x * saturate(_101));
  _182 = (uint)(_screenSizeAndInvSize.y * saturate(_102));
  _187 = _userImageAdjust.z * _exposure0.x;
  _217 = _187 * _slopeParams.x;
  _219 = _187 * _slopeParams.y;
  _221 = _187 * _slopeParams.z;
  _235 = exp2(log2(max(0.0f, (_offsetParams.x + (_217 * max(0.0f, (((_171 * 1.70505f) - (_172 * 0.62179f)) - (_173 * 0.08326f))))))) * _powerParams.x);
  _236 = exp2(log2(max(0.0f, (_offsetParams.y + (_219 * max(0.0f, (((_172 * 1.1408f) - (_171 * 0.13026f)) - (_173 * 0.01055f))))))) * _powerParams.y);
  _237 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_171 * -0.024f) - (_172 * 0.12897f)) + (_173 * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
  _239 = dot(float3(_235, _236, _237), float3(0.212671f, 0.71516f, 0.072169f));
  _246 = ((_235 - _239) * _powerParams.w) + _239;
  _249 = (lerp(_239, _236, _powerParams.w)) * 1.6666666f;  // [sem: blended]
  _250 = (lerp(_239, _237, _powerParams.w)) * 1.6666666f;  // [sem: blended]
  _253 = mad(0.04823f, _250, mad(0.35458f, _249, (_246 * 0.9953167f)));
  _256 = mad(0.01566f, _250, mad(0.90834f, _249, (_246 * 0.12666667f)));
  _259 = mad(0.83777f, _250, mad(0.13383f, _249, (_246 * 0.047333334f)));
  _281 = (((_253 + 0.0245786f) * _253) + -9.0537e-05f) / ((((_253 * 0.983729f) + 0.432951f) * _253) + 0.238081f);
  _282 = (((_256 + 0.0245786f) * _256) + -9.0537e-05f) / ((((_256 * 0.983729f) + 0.432951f) * _256) + 0.238081f);
  _283 = (((_259 + 0.0245786f) * _259) + -9.0537e-05f) / ((((_259 * 0.983729f) + 0.432951f) * _259) + 0.238081f);
  _296 = saturate(saturate(mad(-0.07367f, _283, mad(-0.53108f, _282, (_281 * 1.60475f)))));  // [sem: expr_sat]
  _297 = saturate(saturate(mad(-0.00605f, _283, mad(1.10813f, _282, (_281 * -0.10208f)))));  // [sem: expr_sat]
  _298 = saturate(saturate(mad(1.07602f, _283, mad(-0.07276f, _282, (_281 * -0.00327f)))));  // [sem: expr_sat]
  _301 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_101, _102));  // [sem: _3__36__0__0__g_depth_sample]
  if (!((_301.x < 1e-07f) || (_301.x == 1.0f))) {
    _309 = select((_postProcessParams.z >= 1.0f), 1.0f, 0.25f);
    _317 = __3__36__0__0__g_sceneColor.Load(int3(_181, ((int)((uint)((uint)(_182)) + (uint)(-1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _322 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_181)) + (uint)(-1))), _182, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _327 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_181)) + (uint)(1))), _182, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _332 = __3__36__0__0__g_sceneColor.Load(int3(_181, ((int)((uint)((uint)(_182)) + (uint)(1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _369 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_317.x * 1.70505f) - (_317.y * 0.62179f)) - (_317.z * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
    _370 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_317.y * 1.1408f) - (_317.x * 0.13026f)) - (_317.z * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
    _371 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_317.x * -0.024f) - (_317.y * 0.12897f)) + (_317.z * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
    _372 = dot(float3(_369, _370, _371), float3(0.212671f, 0.71516f, 0.072169f));
    _379 = ((_369 - _372) * _powerParams.w) + _372;
    _382 = (lerp(_372, _370, _powerParams.w)) * 1.6666666f;  // [sem: blended]
    _383 = (lerp(_372, _371, _powerParams.w)) * 1.6666666f;  // [sem: blended]
    _386 = mad(0.04823f, _383, mad(0.35458f, _382, (_379 * 0.9953167f)));
    _389 = mad(0.01566f, _383, mad(0.90834f, _382, (_379 * 0.12666667f)));
    _392 = mad(0.83777f, _383, mad(0.13383f, _382, (_379 * 0.047333334f)));
    _414 = (((_386 + 0.0245786f) * _386) + -9.0537e-05f) / ((((_386 * 0.983729f) + 0.432951f) * _386) + 0.238081f);
    _415 = (((_389 + 0.0245786f) * _389) + -9.0537e-05f) / ((((_389 * 0.983729f) + 0.432951f) * _389) + 0.238081f);
    _416 = (((_392 + 0.0245786f) * _392) + -9.0537e-05f) / ((((_392 * 0.983729f) + 0.432951f) * _392) + 0.238081f);
    _430 = saturate(saturate(mad(-0.00605f, _416, mad(1.10813f, _415, (_414 * -0.10208f)))));  // [sem: expr_sat]
    _465 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_322.x * 1.70505f) - (_322.y * 0.62179f)) - (_322.z * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
    _466 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_322.y * 1.1408f) - (_322.x * 0.13026f)) - (_322.z * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
    _467 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_322.x * -0.024f) - (_322.y * 0.12897f)) + (_322.z * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
    _468 = dot(float3(_465, _466, _467), float3(0.212671f, 0.71516f, 0.072169f));
    _475 = ((_465 - _468) * _powerParams.w) + _468;
    _478 = (lerp(_468, _466, _powerParams.w)) * 1.6666666f;  // [sem: blended]
    _479 = (lerp(_468, _467, _powerParams.w)) * 1.6666666f;  // [sem: blended]
    _482 = mad(0.04823f, _479, mad(0.35458f, _478, (_475 * 0.9953167f)));
    _485 = mad(0.01566f, _479, mad(0.90834f, _478, (_475 * 0.12666667f)));
    _488 = mad(0.83777f, _479, mad(0.13383f, _478, (_475 * 0.047333334f)));
    _510 = (((_482 + 0.0245786f) * _482) + -9.0537e-05f) / ((((_482 * 0.983729f) + 0.432951f) * _482) + 0.238081f);
    _511 = (((_485 + 0.0245786f) * _485) + -9.0537e-05f) / ((((_485 * 0.983729f) + 0.432951f) * _485) + 0.238081f);
    _512 = (((_488 + 0.0245786f) * _488) + -9.0537e-05f) / ((((_488 * 0.983729f) + 0.432951f) * _488) + 0.238081f);
    _526 = saturate(saturate(mad(-0.00605f, _512, mad(1.10813f, _511, (_510 * -0.10208f)))));  // [sem: expr_sat]
    _561 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_327.x * 1.70505f) - (_327.y * 0.62179f)) - (_327.z * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
    _562 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_327.y * 1.1408f) - (_327.x * 0.13026f)) - (_327.z * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
    _563 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_327.x * -0.024f) - (_327.y * 0.12897f)) + (_327.z * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
    _564 = dot(float3(_561, _562, _563), float3(0.212671f, 0.71516f, 0.072169f));
    _571 = ((_561 - _564) * _powerParams.w) + _564;
    _574 = (lerp(_564, _562, _powerParams.w)) * 1.6666666f;  // [sem: blended]
    _575 = (lerp(_564, _563, _powerParams.w)) * 1.6666666f;  // [sem: blended]
    _578 = mad(0.04823f, _575, mad(0.35458f, _574, (_571 * 0.9953167f)));
    _581 = mad(0.01566f, _575, mad(0.90834f, _574, (_571 * 0.12666667f)));
    _584 = mad(0.83777f, _575, mad(0.13383f, _574, (_571 * 0.047333334f)));
    _606 = (((_578 + 0.0245786f) * _578) + -9.0537e-05f) / ((((_578 * 0.983729f) + 0.432951f) * _578) + 0.238081f);
    _607 = (((_581 + 0.0245786f) * _581) + -9.0537e-05f) / ((((_581 * 0.983729f) + 0.432951f) * _581) + 0.238081f);
    _608 = (((_584 + 0.0245786f) * _584) + -9.0537e-05f) / ((((_584 * 0.983729f) + 0.432951f) * _584) + 0.238081f);
    _622 = saturate(saturate(mad(-0.00605f, _608, mad(1.10813f, _607, (_606 * -0.10208f)))));  // [sem: expr_sat]
    _657 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_332.x * 1.70505f) - (_332.y * 0.62179f)) - (_332.z * 0.08326f)))) + _offsetParams.x))) * _powerParams.x);
    _658 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_332.y * 1.1408f) - (_332.x * 0.13026f)) - (_332.z * 0.01055f)))) + _offsetParams.y))) * _powerParams.y);
    _659 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_332.x * -0.024f) - (_332.y * 0.12897f)) + (_332.z * 1.15297f)))) + _offsetParams.z))) * _powerParams.z);
    _660 = dot(float3(_657, _658, _659), float3(0.212671f, 0.71516f, 0.072169f));
    _667 = ((_657 - _660) * _powerParams.w) + _660;
    _670 = (lerp(_660, _658, _powerParams.w)) * 1.6666666f;  // [sem: blended]
    _671 = (lerp(_660, _659, _powerParams.w)) * 1.6666666f;  // [sem: blended]
    _674 = mad(0.04823f, _671, mad(0.35458f, _670, (_667 * 0.9953167f)));
    _677 = mad(0.01566f, _671, mad(0.90834f, _670, (_667 * 0.12666667f)));
    _680 = mad(0.83777f, _671, mad(0.13383f, _670, (_667 * 0.047333334f)));
    _702 = (((_674 + 0.0245786f) * _674) + -9.0537e-05f) / ((((_674 * 0.983729f) + 0.432951f) * _674) + 0.238081f);
    _703 = (((_677 + 0.0245786f) * _677) + -9.0537e-05f) / ((((_677 * 0.983729f) + 0.432951f) * _677) + 0.238081f);
    _704 = (((_680 + 0.0245786f) * _680) + -9.0537e-05f) / ((((_680 * 0.983729f) + 0.432951f) * _680) + 0.238081f);
    _718 = saturate(saturate(mad(-0.00605f, _704, mad(1.10813f, _703, (_702 * -0.10208f)))));  // [sem: expr_sat]
    _727 = max(max(_297, _430), max(max(_526, _622), _718));
    _734 = sqrt(saturate(min(min(min(_297, _430), min(min(_526, _622), _718)), (1.0f - _727)) * (1.0f / _727))) * (-1.0f / (((1.0f - _309) * 8.0f) + (_309 * 5.0f)));
    _737 = 1.0f / ((_734 * 4.0f) + 1.0f);
    // [sem: expr_sat]
    _760 = saturate(((_734 * (((saturate(saturate(mad(-0.07367f, _512, mad(-0.53108f, _511, (_510 * 1.60475f))))) + saturate(saturate(mad(-0.07367f, _416, mad(-0.53108f, _415, (_414 * 1.60475f)))))) + saturate(saturate(mad(-0.07367f, _608, mad(-0.53108f, _607, (_606 * 1.60475f)))))) + saturate(saturate(mad(-0.07367f, _704, mad(-0.53108f, _703, (_702 * 1.60475f))))))) + _296) * _737);
    _761 = saturate(((_734 * (((_526 + _430) + _622) + _718)) + _297) * _737);  // [sem: expr_sat]
    // [sem: expr_sat]
    _762 = saturate(((_734 * (((saturate(saturate(mad(1.07602f, _512, mad(-0.07276f, _511, (_510 * -0.00327f))))) + saturate(saturate(mad(1.07602f, _416, mad(-0.07276f, _415, (_414 * -0.00327f)))))) + saturate(saturate(mad(1.07602f, _608, mad(-0.07276f, _607, (_606 * -0.00327f)))))) + saturate(saturate(mad(1.07602f, _704, mad(-0.07276f, _703, (_702 * -0.00327f))))))) + _298) * _737);
  } else {
    _760 = _296;  // [sem: expr_sat]
    _761 = _297;  // [sem: expr_sat]
    _762 = _298;  // [sem: expr_sat]
  }
  _769 = 1.0f - abs(_etcParams.w);
  _773 = saturate(_etcParams.w);  // [sem: expr_sat]
  _774 = (_769 * saturate(_760)) + _773;
  _775 = (_769 * saturate(_761)) + _773;
  _776 = (_769 * saturate(_762)) + _773;
  if (_colorGradingParams.w > 0.0f) {
    _781 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
    _798 = (((max(0.0f, (1.0f - _774)) - _774) * _781) + _774);
    _799 = (((max(0.0f, (1.0f - _775)) - _775) * _781) + _775);
    _800 = (((max(0.0f, (1.0f - _776)) - _776) * _781) + _776);
  } else {
    _798 = _774;
    _799 = _775;
    _800 = _776;
  }
  _806 = _userImageAdjust.y + 1.0f;
  _810 = _userImageAdjust.x + 0.5f;
  _811 = ((_798 + -0.5f) * _806) + _810;
  _812 = ((_799 + -0.5f) * _806) + _810;
  _813 = ((_800 + -0.5f) * _806) + _810;
  _843 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _854 = (TEXCOORD.x * 2.0f) + -1.0f;
  _855 = TEXCOORD.y * 2.0f;
  _856 = 1.0f - _855;
  _884 = mad((_projToPrevProj[3].z), 1e-07f, mad((_projToPrevProj[3].y), _856, ((_projToPrevProj[3].x) * _854))) + (_projToPrevProj[3].w);
  _887 = ((mad((_projToPrevProj[0].z), 1e-07f, mad((_projToPrevProj[0].y), _856, ((_projToPrevProj[0].x) * _854))) + (_projToPrevProj[0].w)) / _884) - _854;
  _888 = ((mad((_projToPrevProj[1].z), 1e-07f, mad((_projToPrevProj[1].y), _856, ((_projToPrevProj[1].x) * _854))) + (_projToPrevProj[1].w)) / _884) - _856;
  if (_localToneMappingParams.w > 0.0f) {
    _902 = saturate(1.0f - (sqrt((_888 * _888) + (_887 * _887)) * 2.0f));  // [sem: expr_sat]
  } else {
    _902 = 1.0f;  // [sem: expr_sat]
  }
  _905 = abs(_854);
  _906 = abs(_855 + -1.0f);
  _910 = saturate(1.0f - ((_902 * _postProcessParams.x) * dot(float2(_905, _906), float2(_905, _906))));  // [sem: expr_sat]
  _919 = (!(SV_Position.y < _viewDir.w)) && (!(SV_Position.y >= (_screenSizeAndInvSize.y - _viewDir.w)));
  SV_Target.x = select(_919, (_910 * exp2(log2(saturate(mad(_colorBlind0.z, _813, mad(_colorBlind0.y, _812, (_colorBlind0.x * _811))))) * _843)), 0.0f);
  SV_Target.y = select(_919, (_910 * exp2(log2(saturate(mad(_colorBlind1.z, _813, mad(_colorBlind1.y, _812, (_colorBlind1.x * _811))))) * _843)), 0.0f);
  SV_Target.z = select(_919, (_910 * exp2(log2(saturate(mad(_colorBlind2.z, _813, mad(_colorBlind2.y, _812, (_colorBlind2.x * _811))))) * _843)), 0.0f);
  SV_Target.w = _106;
  return SV_Target;
}
