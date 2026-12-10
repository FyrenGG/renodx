Texture3D<float4> __3__36__0__0__g_displayRenderingTransformLUT : register(t145, space36);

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
  float _16;
  float _82;
  float _83;
  float _100;
  float _101;
  float _102;
  float _103;
  float _104;
  float _105;
  float _125;
  float _126;
  float _170;
  float _171;
  float _172;
  float _743;
  float _744;
  float _745;
  float _778;
  float _779;
  float _780;
  float _863;
  float _20;
  float _21;
  float _22;
  float _25;
  float _26;
  float _27;
  float _28;
  float _29;
  float _43;
  float _61;
  float _62;
  float4 _86;
  float4 _94;
  float _107;
  float _128;
  float _135;
  float _136;
  float _137;
  float _141;
  float _146;
  float _150;
  float _155;
  float _159;
  float _165;
  float _176;
  float _177;
  uint _180;
  uint _181;
  float _183;
  float _185;
  float _186;
  float _205;
  float _206;
  float _207;
  float _209;
  float _210;
  float _211;
  float _213;
  float _214;
  float _215;
  float _216;
  float _218;
  float _220;
  float _234;
  float _235;
  float _236;
  float _237;
  float _238;
  float _257;
  float _258;
  float _259;
  float4 _289;
  float _295;
  float _301;
  float _303;
  float4 _311;
  float4 _316;
  float4 _321;
  float4 _326;
  float _363;
  float _364;
  float _365;
  float _366;
  float _385;
  float _386;
  float _387;
  float4 _415;
  float _452;
  float _453;
  float _454;
  float _455;
  float _474;
  float _475;
  float _476;
  float4 _504;
  float _541;
  float _542;
  float _543;
  float _544;
  float _563;
  float _564;
  float _565;
  float4 _593;
  float _630;
  float _631;
  float _632;
  float _633;
  float _652;
  float _653;
  float _654;
  float4 _682;
  float _693;
  float _700;
  float _703;
  float _725;
  float _726;
  float _727;
  float _732;
  float _733;
  float _734;
  float _735;
  float _747;
  float _749;
  float _753;
  float _754;
  float _755;
  float _756;
  float _758;
  float _761;
  float _787;
  float _788;
  float _789;
  float _815;
  float _816;
  float _817;
  float _819;
  float _820;
  float _821;
  float _823;
  float _824;
  float _825;
  float _827;
  float _828;
  float _829;
  float _831;
  float _832;
  float _833;
  float _845;
  float _848;
  float _849;
  float _850;
  float _852;
  float _866;
  float _867;
  float _871;
  float _881;
  float _882;
  float _883;
  float _912;
  bool _916;
  _16 = _postProcessParams1.z;
  if (_16 > 0.0f) {
    _20 = _screenSizeAndInvSize.y;
    _21 = _screenSizeAndInvSize.z;
    _22 = _postProcessParams1.x;
    _25 = ((_22 * 0.5f) * _20) * _21;
    _26 = _postProcessParams1.y;
    _27 = _26 * -0.5f;
    _28 = _screenSizeAndInvSize.w;
    _29 = _postProcessParams1.w;
    [branch]
    if (_29 > 0.5f) {
      _43 = 1.0f - (max(max(max((abs(_25) - (_21 * 4.0f)), 0.0f), max((abs(_27) - (_28 * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _82 = min(max(((0.5f - _25) + (_43 * (TEXCOORD.x + -0.5f))), _21), (1.0f - _21));
      _83 = min(max(((0.5f - _27) + (_43 * (TEXCOORD.y + -0.5f))), _28), (1.0f - _28));
    } else {
      _61 = 1.0f - (_21 * 2.0f);
      _62 = 1.0f - (_28 * 2.0f);
      _82 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _21) - _25) / _61))) * _61) + _21);
      _83 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _27) - _28) / _62))) * _62) + _28);
    }
    _86 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_82, _83), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _100 = _82;
    _101 = _83;
    _102 = _86.x;
    _103 = _86.y;
    _104 = _86.z;
    _105 = _86.w;
  } else {
    _94 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _100 = TEXCOORD.x;
    _101 = TEXCOORD.y;
    _102 = _94.x;
    _103 = _94.y;
    _104 = _94.z;
    _105 = _94.w;
  }
  _107 = _postProcessParams.w;
  if (_107 > 0.0f) {
    _125 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_107 * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _100), _101), 0.0f))).x);
    _126 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_100, ((_107 * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _101)), 0.0f))).z);
  } else {
    _125 = _102;
    _126 = _104;
  }
  _128 = _slopeParams.w;
  if (_128 > 0.0f) {
    _135 = _time.x;
    _136 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _135;
    _137 = _136 * 0.7692308f;
    _141 = frac(abs(_137));
    _146 = _136 * 0.08130081f;
    _150 = frac(abs(_146));
    _155 = ((select((_146 >= (-0.0f - _146)), _150, (-0.0f - _150)) * 1230.0f) + 10.0f) * ((select((_137 >= (-0.0f - _137)), _141, (-0.0f - _141)) * 13.0f) + 1.0f);
    _159 = frac(abs(_155));
    _165 = ((0.0075000525f - (select((_155 >= (-0.0f - _155)), _159, (-0.0f - _159)) * 0.15f)) * _128) + 1.0f;
    _170 = (_165 * _125);
    _171 = (_165 * _103);
    _172 = (_165 * _126);
  } else {
    _170 = _125;
    _171 = _103;
    _172 = _126;
  }
  _176 = _screenSizeAndInvSize.x;
  _177 = _screenSizeAndInvSize.y;
  _180 = (uint)(_176 * saturate(_100));
  _181 = (uint)(_177 * saturate(_101));
  _183 = _exposure0.x;
  _185 = _userImageAdjust.z;
  _186 = _185 * _183;
  _205 = _slopeParams.x;
  _206 = _slopeParams.y;
  _207 = _slopeParams.z;
  _209 = _offsetParams.x;
  _210 = _offsetParams.y;
  _211 = _offsetParams.z;
  _213 = _powerParams.x;
  _214 = _powerParams.y;
  _215 = _powerParams.z;
  _216 = _186 * _205;
  _218 = _186 * _206;
  _220 = _186 * _207;
  _234 = exp2(log2(max(0.0f, (_209 + (_216 * max(0.0f, (((_170 * 1.70505f) - (_171 * 0.62179f)) - (_172 * 0.08326f))))))) * _213);
  _235 = exp2(log2(max(0.0f, (_210 + (_218 * max(0.0f, (((_171 * 1.1408f) - (_170 * 0.13026f)) - (_172 * 0.01055f))))))) * _214);
  _236 = exp2(log2(max(0.0f, ((_220 * max(0.0f, (((_170 * -0.024f) - (_171 * 0.12897f)) + (_172 * 1.15297f)))) + _211))) * _215);
  _237 = _powerParams.w;
  _238 = dot(float3(_234, _235, _236), float3(0.212671f, 0.71516f, 0.072169f));
  _257 = exp2(log2((lerp(_238, _234, _237)) * 0.00035099997f) * 0.15930176f);
  _258 = exp2(log2((lerp(_238, _235, _237)) * 0.00035099997f) * 0.15930176f);
  _259 = exp2(log2((lerp(_238, _236, _237)) * 0.00035099997f) * 0.15930176f);
  // [sem: _3__36__0__0__g_displayRenderingTransformLUT_sampleLod]
  _289 = __3__36__0__0__g_displayRenderingTransformLUT.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(exp2(log2((1.0f / ((_257 * 18.6875f) + 1.0f)) * ((_257 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_258 * 18.6875f) + 1.0f)) * ((_258 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_259 * 18.6875f) + 1.0f)) * ((_259 * 18.851562f) + 0.8359375f)) * 78.84375f)), 0.0f);
  _295 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_100, _101));  // [sem: _3__36__0__0__g_depth_sample]
  if (!or((_295.x < 1e-07f), (_295.x == 1.0f))) {
    _301 = _postProcessParams.z;
    _303 = select((_301 >= 1.0f), 1.0f, 0.25f);
    _311 = __3__36__0__0__g_sceneColor.Load(int3(_180, ((int)((uint)((uint)(_181)) + (uint)(-1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _316 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_180)) + (uint)(-1))), _181, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _321 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_180)) + (uint)(1))), _181, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _326 = __3__36__0__0__g_sceneColor.Load(int3(_180, ((int)((uint)((uint)(_181)) + (uint)(1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _363 = exp2(log2(max(0.0f, ((_216 * max(0.0f, (((_311.x * 1.70505f) - (_311.y * 0.62179f)) - (_311.z * 0.08326f)))) + _209))) * _213);
    _364 = exp2(log2(max(0.0f, ((_218 * max(0.0f, (((_311.y * 1.1408f) - (_311.x * 0.13026f)) - (_311.z * 0.01055f)))) + _210))) * _214);
    _365 = exp2(log2(max(0.0f, ((_220 * max(0.0f, (((_311.x * -0.024f) - (_311.y * 0.12897f)) + (_311.z * 1.15297f)))) + _211))) * _215);
    _366 = dot(float3(_363, _364, _365), float3(0.212671f, 0.71516f, 0.072169f));
    _385 = exp2(log2((lerp(_366, _363, _237)) * 0.00035099997f) * 0.15930176f);
    _386 = exp2(log2((lerp(_366, _364, _237)) * 0.00035099997f) * 0.15930176f);
    _387 = exp2(log2((lerp(_366, _365, _237)) * 0.00035099997f) * 0.15930176f);
    // [sem: _3__36__0__0__g_displayRenderingTransformLUT_sampleLod]
    _415 = __3__36__0__0__g_displayRenderingTransformLUT.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(exp2(log2((1.0f / ((_385 * 18.6875f) + 1.0f)) * ((_385 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_386 * 18.6875f) + 1.0f)) * ((_386 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_387 * 18.6875f) + 1.0f)) * ((_387 * 18.851562f) + 0.8359375f)) * 78.84375f)), 0.0f);
    _452 = exp2(log2(max(0.0f, ((_216 * max(0.0f, (((_316.x * 1.70505f) - (_316.y * 0.62179f)) - (_316.z * 0.08326f)))) + _209))) * _213);
    _453 = exp2(log2(max(0.0f, ((_218 * max(0.0f, (((_316.y * 1.1408f) - (_316.x * 0.13026f)) - (_316.z * 0.01055f)))) + _210))) * _214);
    _454 = exp2(log2(max(0.0f, ((_220 * max(0.0f, (((_316.x * -0.024f) - (_316.y * 0.12897f)) + (_316.z * 1.15297f)))) + _211))) * _215);
    _455 = dot(float3(_452, _453, _454), float3(0.212671f, 0.71516f, 0.072169f));
    _474 = exp2(log2((lerp(_455, _452, _237)) * 0.00035099997f) * 0.15930176f);
    _475 = exp2(log2((lerp(_455, _453, _237)) * 0.00035099997f) * 0.15930176f);
    _476 = exp2(log2((lerp(_455, _454, _237)) * 0.00035099997f) * 0.15930176f);
    // [sem: _3__36__0__0__g_displayRenderingTransformLUT_sampleLod]
    _504 = __3__36__0__0__g_displayRenderingTransformLUT.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(exp2(log2((1.0f / ((_474 * 18.6875f) + 1.0f)) * ((_474 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_475 * 18.6875f) + 1.0f)) * ((_475 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_476 * 18.6875f) + 1.0f)) * ((_476 * 18.851562f) + 0.8359375f)) * 78.84375f)), 0.0f);
    _541 = exp2(log2(max(0.0f, ((_216 * max(0.0f, (((_321.x * 1.70505f) - (_321.y * 0.62179f)) - (_321.z * 0.08326f)))) + _209))) * _213);
    _542 = exp2(log2(max(0.0f, ((_218 * max(0.0f, (((_321.y * 1.1408f) - (_321.x * 0.13026f)) - (_321.z * 0.01055f)))) + _210))) * _214);
    _543 = exp2(log2(max(0.0f, ((_220 * max(0.0f, (((_321.x * -0.024f) - (_321.y * 0.12897f)) + (_321.z * 1.15297f)))) + _211))) * _215);
    _544 = dot(float3(_541, _542, _543), float3(0.212671f, 0.71516f, 0.072169f));
    _563 = exp2(log2((lerp(_544, _541, _237)) * 0.00035099997f) * 0.15930176f);
    _564 = exp2(log2((lerp(_544, _542, _237)) * 0.00035099997f) * 0.15930176f);
    _565 = exp2(log2((lerp(_544, _543, _237)) * 0.00035099997f) * 0.15930176f);
    // [sem: _3__36__0__0__g_displayRenderingTransformLUT_sampleLod]
    _593 = __3__36__0__0__g_displayRenderingTransformLUT.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(exp2(log2((1.0f / ((_563 * 18.6875f) + 1.0f)) * ((_563 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_564 * 18.6875f) + 1.0f)) * ((_564 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_565 * 18.6875f) + 1.0f)) * ((_565 * 18.851562f) + 0.8359375f)) * 78.84375f)), 0.0f);
    _630 = exp2(log2(max(0.0f, ((_216 * max(0.0f, (((_326.x * 1.70505f) - (_326.y * 0.62179f)) - (_326.z * 0.08326f)))) + _209))) * _213);
    _631 = exp2(log2(max(0.0f, ((_218 * max(0.0f, (((_326.y * 1.1408f) - (_326.x * 0.13026f)) - (_326.z * 0.01055f)))) + _210))) * _214);
    _632 = exp2(log2(max(0.0f, ((_220 * max(0.0f, (((_326.x * -0.024f) - (_326.y * 0.12897f)) + (_326.z * 1.15297f)))) + _211))) * _215);
    _633 = dot(float3(_630, _631, _632), float3(0.212671f, 0.71516f, 0.072169f));
    _652 = exp2(log2((lerp(_633, _630, _237)) * 0.00035099997f) * 0.15930176f);
    _653 = exp2(log2((lerp(_633, _631, _237)) * 0.00035099997f) * 0.15930176f);
    _654 = exp2(log2((lerp(_633, _632, _237)) * 0.00035099997f) * 0.15930176f);
    // [sem: _3__36__0__0__g_displayRenderingTransformLUT_sampleLod]
    _682 = __3__36__0__0__g_displayRenderingTransformLUT.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(exp2(log2((1.0f / ((_652 * 18.6875f) + 1.0f)) * ((_652 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_653 * 18.6875f) + 1.0f)) * ((_653 * 18.851562f) + 0.8359375f)) * 78.84375f), exp2(log2((1.0f / ((_654 * 18.6875f) + 1.0f)) * ((_654 * 18.851562f) + 0.8359375f)) * 78.84375f)), 0.0f);
    _693 = max(max(_289.y, _415.y), max(max(_504.y, _593.y), _682.y));
    _700 = sqrt(saturate(min(min(min(_289.y, _415.y), min(min(_504.y, _593.y), _682.y)), (1.0f - _693)) * (1.0f / _693))) * (-1.0f / (((1.0f - _303) * 8.0f) + (_303 * 5.0f)));
    _703 = 1.0f / ((_700 * 4.0f) + 1.0f);
    _725 = saturate(((_700 * (((_504.x + _415.x) + _593.x) + _682.x)) + _289.x) * _703) - _289.x;
    _726 = saturate(((_700 * (((_504.y + _415.y) + _593.y) + _682.y)) + _289.y) * _703) - _289.y;
    _727 = saturate(((_700 * (((_504.z + _415.z) + _593.z) + _682.z)) + _289.z) * _703) - _289.z;
    _732 = 1.0f - dot(float3(abs(_725), abs(_726), abs(_727)), float3(0.212671f, 0.71516f, 0.072169f));
    _733 = _732 * _732;
    _734 = _733 * _733;
    _735 = _734 * _734;
    _743 = ((_735 * _725) + _289.x);
    _744 = ((_735 * _726) + _289.y);
    _745 = ((_735 * _727) + _289.z);
  } else {
    _743 = _289.x;
    _744 = _289.y;
    _745 = _289.z;
  }
  _747 = _etcParams.w;
  _749 = 1.0f - abs(_747);
  _753 = saturate(_747);  // [sem: _747_sat]
  _754 = (_749 * _743) + _753;
  _755 = (_749 * _744) + _753;
  _756 = (_749 * _745) + _753;
  _758 = _colorGradingParams.w;
  if (_758 > 0.0f) {
    _761 = saturate(_758);  // [sem: _758_sat]
    _778 = (((max(0.0f, (1.0f - _754)) - _754) * _761) + _754);
    _779 = (((max(0.0f, (1.0f - _755)) - _755) * _761) + _755);
    _780 = (((max(0.0f, (1.0f - _756)) - _756) * _761) + _756);
  } else {
    _778 = _754;
    _779 = _755;
    _780 = _756;
  }
  _787 = (pow(_778, 0.012683313f));
  _788 = (pow(_779, 0.012683313f));
  _789 = (pow(_780, 0.012683313f));
  _815 = (TEXCOORD.x * 2.0f) + -1.0f;
  _816 = TEXCOORD.y * 2.0f;
  _817 = 1.0f - _816;
  _819 = _projToPrevProj[0].x;
  _820 = _projToPrevProj[1].x;
  _821 = _projToPrevProj[3].x;
  _823 = _projToPrevProj[0].y;
  _824 = _projToPrevProj[1].y;
  _825 = _projToPrevProj[3].y;
  _827 = _projToPrevProj[0].z;
  _828 = _projToPrevProj[1].z;
  _829 = _projToPrevProj[3].z;
  _831 = _projToPrevProj[0].w;
  _832 = _projToPrevProj[1].w;
  _833 = _projToPrevProj[3].w;
  _845 = mad(_829, 1e-07f, mad(_825, _817, (_821 * _815))) + _833;
  _848 = ((mad(_827, 1e-07f, mad(_823, _817, (_819 * _815))) + _831) / _845) - _815;
  _849 = ((mad(_828, 1e-07f, mad(_824, _817, (_820 * _815))) + _832) / _845) - _817;
  _850 = _postProcessParams.x;
  _852 = _localToneMappingParams.w;
  if (_852 > 0.0f) {
    _863 = saturate(1.0f - (sqrt((_849 * _849) + (_848 * _848)) * 2.0f));  // [sem: expr_sat]
  } else {
    _863 = 1.0f;  // [sem: expr_sat]
  }
  _866 = abs(_815);
  _867 = abs(_816 + -1.0f);
  _871 = saturate(1.0f - ((_863 * _850) * dot(float2(_866, _867), float2(_866, _867))));  // [sem: expr_sat]
  _881 = exp2(log2(_871 * exp2(log2(max(0.0f, (_787 + -0.8359375f)) / (18.851562f - (_787 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _882 = exp2(log2(_871 * exp2(log2(max(0.0f, (_788 + -0.8359375f)) / (18.851562f - (_788 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _883 = exp2(log2(_871 * exp2(log2(max(0.0f, (_789 + -0.8359375f)) / (18.851562f - (_789 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _912 = _viewDir.w;
  _916 = and((!(SV_Position.y < _912)), (!(SV_Position.y >= (_177 - _912))));
  SV_Target.x = select(_916, exp2(log2((1.0f / ((_881 * 18.6875f) + 1.0f)) * ((_881 * 18.851562f) + 0.8359375f)) * 78.84375f), 0.0f);
  SV_Target.y = select(_916, exp2(log2((1.0f / ((_882 * 18.6875f) + 1.0f)) * ((_882 * 18.851562f) + 0.8359375f)) * 78.84375f), 0.0f);
  SV_Target.z = select(_916, exp2(log2((1.0f / ((_883 * 18.6875f) + 1.0f)) * ((_883 * 18.851562f) + 0.8359375f)) * 78.84375f), 0.0f);
  SV_Target.w = _105;
  return SV_Target;
}
