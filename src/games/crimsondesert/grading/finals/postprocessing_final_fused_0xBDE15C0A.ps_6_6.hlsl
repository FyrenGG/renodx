Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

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

SamplerState __0__4__0__0__g_staticPointBlackBorder : register(s11, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  float _17;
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
  float _525;
  float _526;
  float _527;
  float _563;
  float _564;
  float _565;
  float _667;
  float _21;
  float _22;
  float _23;
  float _26;
  float _27;
  float _28;
  float _29;
  float _30;
  float _44;
  float _62;
  float _63;
  float4 _87;
  float4 _95;
  float _108;
  float _129;
  float _136;
  float _137;
  float _138;
  float _142;
  float _147;
  float _151;
  float _156;
  float _160;
  float _166;
  float _177;
  float _178;
  uint _181;
  uint _182;
  float _184;
  float _186;
  float _187;
  float _206;
  float _207;
  float _208;
  float _210;
  float _211;
  float _212;
  float _214;
  float _215;
  float _216;
  float _217;
  float _219;
  float _221;
  float _235;
  float _236;
  float _237;
  float _238;
  float _239;
  float _249;
  float _250;
  float _251;
  float _254;
  float _260;
  float _262;
  float4 _270;
  float4 _275;
  float4 _280;
  float4 _285;
  float _322;
  float _323;
  float _324;
  float _325;
  float _336;
  float _371;
  float _372;
  float _373;
  float _374;
  float _385;
  float _420;
  float _421;
  float _422;
  float _423;
  float _434;
  float _469;
  float _470;
  float _471;
  float _472;
  float _483;
  float _492;
  float _499;
  float _502;
  float _532;
  float _534;
  float _538;
  float _539;
  float _540;
  float _541;
  float _543;
  float _546;
  float _566;
  float _567;
  float _571;
  float _575;
  float _576;
  float _577;
  float _578;
  float _580;
  float _581;
  float _582;
  float _584;
  float _585;
  float _586;
  float _588;
  float _589;
  float _590;
  float _603;
  float _608;
  float _619;
  float _620;
  float _621;
  float _623;
  float _624;
  float _625;
  float _627;
  float _628;
  float _629;
  float _631;
  float _632;
  float _633;
  float _635;
  float _636;
  float _637;
  float _649;
  float _652;
  float _653;
  float _654;
  float _656;
  float _670;
  float _671;
  float _675;
  float _680;
  bool _684;
  _17 = _postProcessParams1.z;
  if (_17 > 0.0f) {
    _21 = _screenSizeAndInvSize.y;
    _22 = _screenSizeAndInvSize.z;
    _23 = _postProcessParams1.x;
    _26 = ((_23 * 0.5f) * _21) * _22;
    _27 = _postProcessParams1.y;
    _28 = _27 * -0.5f;
    _29 = _screenSizeAndInvSize.w;
    _30 = _postProcessParams1.w;
    [branch]
    if (_30 > 0.5f) {
      _44 = 1.0f - (max(max(max((abs(_26) - (_22 * 4.0f)), 0.0f), max((abs(_28) - (_29 * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _83 = min(max(((0.5f - _26) + (_44 * (TEXCOORD.x + -0.5f))), _22), (1.0f - _22));
      _84 = min(max(((0.5f - _28) + (_44 * (TEXCOORD.y + -0.5f))), _29), (1.0f - _29));
    } else {
      _62 = 1.0f - (_22 * 2.0f);
      _63 = 1.0f - (_29 * 2.0f);
      _83 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _22) - _26) / _62))) * _62) + _22);
      _84 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _28) - _29) / _63))) * _63) + _29);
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
  _108 = _postProcessParams.w;
  if (_108 > 0.0f) {
    _126 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_108 * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _101), _102), 0.0f))).x);
    _127 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_101, ((_108 * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _102)), 0.0f))).z);
  } else {
    _126 = _103;
    _127 = _105;
  }
  _129 = _slopeParams.w;
  if (_129 > 0.0f) {
    _136 = _time.x;
    _137 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _136;
    _138 = _137 * 0.7692308f;
    _142 = frac(abs(_138));
    _147 = _137 * 0.08130081f;
    _151 = frac(abs(_147));
    _156 = ((select((_147 >= (-0.0f - _147)), _151, (-0.0f - _151)) * 1230.0f) + 10.0f) * ((select((_138 >= (-0.0f - _138)), _142, (-0.0f - _142)) * 13.0f) + 1.0f);
    _160 = frac(abs(_156));
    _166 = ((0.0075000525f - (select((_156 >= (-0.0f - _156)), _160, (-0.0f - _160)) * 0.15f)) * _129) + 1.0f;
    _171 = (_166 * _126);
    _172 = (_166 * _104);
    _173 = (_166 * _127);
  } else {
    _171 = _126;
    _172 = _104;
    _173 = _127;
  }
  _177 = _screenSizeAndInvSize.x;
  _178 = _screenSizeAndInvSize.y;
  _181 = (uint)(_177 * saturate(_101));
  _182 = (uint)(_178 * saturate(_102));
  _184 = _exposure0.x;
  _186 = _userImageAdjust.z;
  _187 = _186 * _184;
  _206 = _slopeParams.x;
  _207 = _slopeParams.y;
  _208 = _slopeParams.z;
  _210 = _offsetParams.x;
  _211 = _offsetParams.y;
  _212 = _offsetParams.z;
  _214 = _powerParams.x;
  _215 = _powerParams.y;
  _216 = _powerParams.z;
  _217 = _187 * _206;
  _219 = _187 * _207;
  _221 = _187 * _208;
  _235 = exp2(log2(max(0.0f, (_210 + (_217 * max(0.0f, (((_171 * 1.70505f) - (_172 * 0.62179f)) - (_173 * 0.08326f))))))) * _214);
  _236 = exp2(log2(max(0.0f, (_211 + (_219 * max(0.0f, (((_172 * 1.1408f) - (_171 * 0.13026f)) - (_173 * 0.01055f))))))) * _215);
  _237 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_171 * -0.024f) - (_172 * 0.12897f)) + (_173 * 1.15297f)))) + _212))) * _216);
  _238 = _powerParams.w;
  _239 = dot(float3(_235, _236, _237), float3(0.212671f, 0.71516f, 0.072169f));
  _249 = saturate(lerp(_239, _235, _238));  // [sem: expr_sat]
  _250 = saturate(lerp(_239, _236, _238));  // [sem: expr_sat]
  _251 = saturate(lerp(_239, _237, _238));  // [sem: expr_sat]
  _254 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_101, _102));  // [sem: _3__36__0__0__g_depth_sample]
  if (!or((_254.x < 1e-07f), (_254.x == 1.0f))) {
    _260 = _postProcessParams.z;
    _262 = select((_260 >= 1.0f), 1.0f, 0.25f);
    _270 = __3__36__0__0__g_sceneColor.Load(int3(_181, ((int)((uint)((uint)(_182)) + (uint)(-1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _275 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_181)) + (uint)(-1))), _182, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _280 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_181)) + (uint)(1))), _182, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _285 = __3__36__0__0__g_sceneColor.Load(int3(_181, ((int)((uint)((uint)(_182)) + (uint)(1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _322 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_270.x * 1.70505f) - (_270.y * 0.62179f)) - (_270.z * 0.08326f)))) + _210))) * _214);
    _323 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_270.y * 1.1408f) - (_270.x * 0.13026f)) - (_270.z * 0.01055f)))) + _211))) * _215);
    _324 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_270.x * -0.024f) - (_270.y * 0.12897f)) + (_270.z * 1.15297f)))) + _212))) * _216);
    _325 = dot(float3(_322, _323, _324), float3(0.212671f, 0.71516f, 0.072169f));
    _336 = saturate(lerp(_325, _323, _238));  // [sem: expr_sat]
    _371 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_275.x * 1.70505f) - (_275.y * 0.62179f)) - (_275.z * 0.08326f)))) + _210))) * _214);
    _372 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_275.y * 1.1408f) - (_275.x * 0.13026f)) - (_275.z * 0.01055f)))) + _211))) * _215);
    _373 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_275.x * -0.024f) - (_275.y * 0.12897f)) + (_275.z * 1.15297f)))) + _212))) * _216);
    _374 = dot(float3(_371, _372, _373), float3(0.212671f, 0.71516f, 0.072169f));
    _385 = saturate(lerp(_374, _372, _238));  // [sem: expr_sat]
    _420 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_280.x * 1.70505f) - (_280.y * 0.62179f)) - (_280.z * 0.08326f)))) + _210))) * _214);
    _421 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_280.y * 1.1408f) - (_280.x * 0.13026f)) - (_280.z * 0.01055f)))) + _211))) * _215);
    _422 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_280.x * -0.024f) - (_280.y * 0.12897f)) + (_280.z * 1.15297f)))) + _212))) * _216);
    _423 = dot(float3(_420, _421, _422), float3(0.212671f, 0.71516f, 0.072169f));
    _434 = saturate(lerp(_423, _421, _238));  // [sem: expr_sat]
    _469 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_285.x * 1.70505f) - (_285.y * 0.62179f)) - (_285.z * 0.08326f)))) + _210))) * _214);
    _470 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_285.y * 1.1408f) - (_285.x * 0.13026f)) - (_285.z * 0.01055f)))) + _211))) * _215);
    _471 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_285.x * -0.024f) - (_285.y * 0.12897f)) + (_285.z * 1.15297f)))) + _212))) * _216);
    _472 = dot(float3(_469, _470, _471), float3(0.212671f, 0.71516f, 0.072169f));
    _483 = saturate(lerp(_472, _470, _238));  // [sem: expr_sat]
    _492 = max(max(_250, _336), max(max(_385, _434), _483));
    _499 = sqrt(saturate(min(min(min(_250, _336), min(min(_385, _434), _483)), (1.0f - _492)) * (1.0f / _492))) * (-1.0f / (((1.0f - _262) * 8.0f) + (_262 * 5.0f)));
    _502 = 1.0f / ((_499 * 4.0f) + 1.0f);
    // [sem: expr_sat]
    _525 = saturate(((_499 * (((saturate(lerp(_374, _371, _238)) + saturate(lerp(_325, _322, _238))) + saturate(lerp(_423, _420, _238))) + saturate(lerp(_472, _469, _238)))) + _249) * _502);
    _526 = saturate(((_499 * (((_385 + _336) + _434) + _483)) + _250) * _502);  // [sem: expr_sat]
    // [sem: expr_sat]
    _527 = saturate(((_499 * (((saturate(lerp(_374, _373, _238)) + saturate(lerp(_325, _324, _238))) + saturate(lerp(_423, _422, _238))) + saturate(lerp(_472, _471, _238)))) + _251) * _502);
  } else {
    _525 = _249;  // [sem: expr_sat]
    _526 = _250;  // [sem: expr_sat]
    _527 = _251;  // [sem: expr_sat]
  }
  _532 = _etcParams.w;
  _534 = 1.0f - abs(_532);
  _538 = saturate(_532);  // [sem: _532_sat]
  _539 = (_534 * saturate(_525)) + _538;
  _540 = (_534 * saturate(_526)) + _538;
  _541 = (_534 * saturate(_527)) + _538;
  _543 = _colorGradingParams.w;
  if (_543 > 0.0f) {
    _546 = saturate(_543);  // [sem: _543_sat]
    _563 = (((max(0.0f, (1.0f - _539)) - _539) * _546) + _539);
    _564 = (((max(0.0f, (1.0f - _540)) - _540) * _546) + _540);
    _565 = (((max(0.0f, (1.0f - _541)) - _541) * _546) + _541);
  } else {
    _563 = _539;
    _564 = _540;
    _565 = _541;
  }
  _566 = _userImageAdjust.x;
  _567 = _userImageAdjust.y;
  _571 = _567 + 1.0f;
  _575 = _566 + 0.5f;
  _576 = ((_563 + -0.5f) * _571) + _575;
  _577 = ((_564 + -0.5f) * _571) + _575;
  _578 = ((_565 + -0.5f) * _571) + _575;
  _580 = _colorBlind0.x;
  _581 = _colorBlind0.y;
  _582 = _colorBlind0.z;
  _584 = _colorBlind1.x;
  _585 = _colorBlind1.y;
  _586 = _colorBlind1.z;
  _588 = _colorBlind2.x;
  _589 = _colorBlind2.y;
  _590 = _colorBlind2.z;
  _603 = _userImageAdjust.w;
  _608 = 2.2f / ((min(max(_603, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _619 = (TEXCOORD.x * 2.0f) + -1.0f;
  _620 = TEXCOORD.y * 2.0f;
  _621 = 1.0f - _620;
  _623 = _projToPrevProj[0].x;
  _624 = _projToPrevProj[1].x;
  _625 = _projToPrevProj[3].x;
  _627 = _projToPrevProj[0].y;
  _628 = _projToPrevProj[1].y;
  _629 = _projToPrevProj[3].y;
  _631 = _projToPrevProj[0].z;
  _632 = _projToPrevProj[1].z;
  _633 = _projToPrevProj[3].z;
  _635 = _projToPrevProj[0].w;
  _636 = _projToPrevProj[1].w;
  _637 = _projToPrevProj[3].w;
  _649 = mad(_633, 1e-07f, mad(_629, _621, (_625 * _619))) + _637;
  _652 = ((mad(_631, 1e-07f, mad(_627, _621, (_623 * _619))) + _635) / _649) - _619;
  _653 = ((mad(_632, 1e-07f, mad(_628, _621, (_624 * _619))) + _636) / _649) - _621;
  _654 = _postProcessParams.x;
  _656 = _localToneMappingParams.w;
  if (_656 > 0.0f) {
    _667 = saturate(1.0f - (sqrt((_653 * _653) + (_652 * _652)) * 2.0f));  // [sem: expr_sat]
  } else {
    _667 = 1.0f;  // [sem: expr_sat]
  }
  _670 = abs(_619);
  _671 = abs(_620 + -1.0f);
  _675 = saturate(1.0f - ((_667 * _654) * dot(float2(_670, _671), float2(_670, _671))));  // [sem: expr_sat]
  _680 = _viewDir.w;
  _684 = and((!(SV_Position.y < _680)), (!(SV_Position.y >= (_178 - _680))));
  SV_Target.x = select(_684, (_675 * exp2(log2(saturate(mad(_582, _578, mad(_581, _577, (_580 * _576))))) * _608)), 0.0f);
  SV_Target.y = select(_684, (_675 * exp2(log2(saturate(mad(_586, _578, mad(_585, _577, (_584 * _576))))) * _608)), 0.0f);
  SV_Target.z = select(_684, (_675 * exp2(log2(saturate(mad(_590, _578, mad(_589, _577, (_588 * _576))))) * _608)), 0.0f);
  SV_Target.w = _106;
  return SV_Target;
}
