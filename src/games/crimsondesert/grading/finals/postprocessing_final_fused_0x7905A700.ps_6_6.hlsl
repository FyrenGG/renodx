Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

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
  float _541;
  float _679;
  float _680;
  float _681;
  float _782;
  float _804;
  float _805;
  float _806;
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
  float _174;
  float _177;
  float _178;
  float _197;
  float _198;
  float _199;
  float _201;
  float _202;
  float _203;
  float _205;
  float _206;
  float _207;
  float _208;
  float _210;
  float _212;
  float _226;
  float _227;
  float _228;
  float _229;
  float _230;
  float _237;
  float _240;
  float _241;
  float _244;
  float _247;
  float _250;
  float _272;
  float _273;
  float _274;
  float _287;
  float _288;
  float _289;
  float _291;
  float _292;
  float _293;
  float _294;
  float _328;
  float _329;
  float _330;
  float _331;
  float _338;
  float _341;
  float _342;
  float _345;
  float _348;
  float _351;
  float _373;
  float _374;
  float _375;
  float _394;
  float _398;
  float _399;
  float _400;
  float _401;
  float _402;
  float _436;
  float _437;
  float _438;
  float _439;
  float _446;
  float _449;
  float _450;
  float _453;
  float _456;
  float _459;
  float _481;
  float _482;
  float _483;
  float _502;
  float _503;
  float _504;
  float _505;
  float _506;
  float _507;
  float _514;
  float _515;
  float _516;
  float _518;
  float _530;
  float _532;
  float _542;
  float _543;
  float _544;
  float _578;
  float _579;
  float _580;
  float _581;
  float _588;
  float _591;
  float _592;
  float _595;
  float _598;
  float _601;
  float _623;
  float _624;
  float _625;
  float _648;
  float _650;
  float _654;
  float _655;
  float _656;
  float _657;
  float _659;
  float _662;
  float _682;
  float _683;
  float _687;
  float _691;
  float _692;
  float _693;
  float _694;
  float _696;
  float _697;
  float _698;
  float _700;
  float _701;
  float _702;
  float _704;
  float _705;
  float _706;
  float _719;
  float _724;
  float _735;
  float _736;
  float _737;
  float _739;
  float _740;
  float _741;
  float _743;
  float _744;
  float _745;
  float _747;
  float _748;
  float _749;
  float _751;
  float _752;
  float _753;
  float _765;
  float _768;
  float _769;
  float _770;
  float _771;
  float _785;
  float _786;
  float _790;
  float _795;
  float _799;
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
  _174 = _exposure0.x;
  _177 = _userImageAdjust.z;
  _178 = (_174 * 0.65f) * _177;
  _197 = _slopeParams.x;
  _198 = _slopeParams.y;
  _199 = _slopeParams.z;
  _201 = _offsetParams.x;
  _202 = _offsetParams.y;
  _203 = _offsetParams.z;
  _205 = _powerParams.x;
  _206 = _powerParams.y;
  _207 = _powerParams.z;
  _208 = _178 * _197;
  _210 = _178 * _198;
  _212 = _178 * _199;
  _226 = exp2(log2(max(0.0f, (_201 + (_208 * max(0.0f, (((_170 * 1.70505f) - (_171 * 0.62179f)) - (_172 * 0.08326f))))))) * _205);
  _227 = exp2(log2(max(0.0f, (_202 + (_210 * max(0.0f, (((_171 * 1.1408f) - (_170 * 0.13026f)) - (_172 * 0.01055f))))))) * _206);
  _228 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_170 * -0.024f) - (_171 * 0.12897f)) + (_172 * 1.15297f)))) + _203))) * _207);
  _229 = _powerParams.w;
  _230 = dot(float3(_226, _227, _228), float3(0.212671f, 0.71516f, 0.072169f));
  _237 = ((_226 - _230) * _229) + _230;
  _240 = (lerp(_230, _227, _229)) * 1.6666666f;  // [sem: blended]
  _241 = (lerp(_230, _228, _229)) * 1.6666666f;  // [sem: blended]
  _244 = mad(0.04823f, _241, mad(0.35458f, _240, (_237 * 0.9953167f)));
  _247 = mad(0.01566f, _241, mad(0.90834f, _240, (_237 * 0.12666667f)));
  _250 = mad(0.83777f, _241, mad(0.13383f, _240, (_237 * 0.047333334f)));
  _272 = (((_244 + 0.0245786f) * _244) + -9.0537e-05f) / ((((_244 * 0.983729f) + 0.432951f) * _244) + 0.238081f);
  _273 = (((_247 + 0.0245786f) * _247) + -9.0537e-05f) / ((((_247 * 0.983729f) + 0.432951f) * _247) + 0.238081f);
  _274 = (((_250 + 0.0245786f) * _250) + -9.0537e-05f) / ((((_250 * 0.983729f) + 0.432951f) * _250) + 0.238081f);
  _287 = saturate(saturate(mad(-0.07367f, _274, mad(-0.53108f, _273, (_272 * 1.60475f)))));  // [sem: expr_sat]
  _288 = saturate(saturate(mad(-0.00605f, _274, mad(1.10813f, _273, (_272 * -0.10208f)))));  // [sem: expr_sat]
  _289 = saturate(saturate(mad(1.07602f, _274, mad(-0.07276f, _273, (_272 * -0.00327f)))));  // [sem: expr_sat]
  _291 = _localToneMappingParams.x;
  _292 = _291 * _170;
  _293 = _291 * _171;
  _294 = _291 * _172;
  _328 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_292 * 1.70505f) - (_293 * 0.62179f)) - (_294 * 0.08326f)))) + _201))) * _205);
  _329 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_293 * 1.1408f) - (_292 * 0.13026f)) - (_294 * 0.01055f)))) + _202))) * _206);
  _330 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_292 * -0.024f) - (_293 * 0.12897f)) + (_294 * 1.15297f)))) + _203))) * _207);
  _331 = dot(float3(_328, _329, _330), float3(0.212671f, 0.71516f, 0.072169f));
  _338 = ((_328 - _331) * _229) + _331;
  _341 = (lerp(_331, _329, _229)) * 1.6666666f;  // [sem: blended]
  _342 = (lerp(_331, _330, _229)) * 1.6666666f;  // [sem: blended]
  _345 = mad(0.04823f, _342, mad(0.35458f, _341, (_338 * 0.9953167f)));
  _348 = mad(0.01566f, _342, mad(0.90834f, _341, (_338 * 0.12666667f)));
  _351 = mad(0.83777f, _342, mad(0.13383f, _341, (_338 * 0.047333334f)));
  _373 = (((_345 + 0.0245786f) * _345) + -9.0537e-05f) / ((((_345 * 0.983729f) + 0.432951f) * _345) + 0.238081f);
  _374 = (((_348 + 0.0245786f) * _348) + -9.0537e-05f) / ((((_348 * 0.983729f) + 0.432951f) * _348) + 0.238081f);
  _375 = (((_351 + 0.0245786f) * _351) + -9.0537e-05f) / ((((_351 * 0.983729f) + 0.432951f) * _351) + 0.238081f);
  _394 = dot(float3(saturate(saturate(saturate(mad(-0.07367f, _375, mad(-0.53108f, _374, (_373 * 1.60475f)))))), saturate(saturate(saturate(mad(-0.00605f, _375, mad(1.10813f, _374, (_373 * -0.10208f)))))), saturate(saturate(saturate(mad(1.07602f, _375, mad(-0.07276f, _374, (_373 * -0.00327f))))))), float3(0.1f, 0.7f, 0.2f));
  _398 = dot(float3(saturate(_287), saturate(_288), saturate(_289)), float3(0.1f, 0.7f, 0.2f));
  _399 = _localToneMappingParams.y;
  _400 = _399 * _170;
  _401 = _399 * _171;
  _402 = _399 * _172;
  _436 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_400 * 1.70505f) - (_401 * 0.62179f)) - (_402 * 0.08326f)))) + _201))) * _205);
  _437 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_401 * 1.1408f) - (_400 * 0.13026f)) - (_402 * 0.01055f)))) + _202))) * _206);
  _438 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_400 * -0.024f) - (_401 * 0.12897f)) + (_402 * 1.15297f)))) + _203))) * _207);
  _439 = dot(float3(_436, _437, _438), float3(0.212671f, 0.71516f, 0.072169f));
  _446 = ((_436 - _439) * _229) + _439;
  _449 = (lerp(_439, _437, _229)) * 1.6666666f;  // [sem: blended]
  _450 = (lerp(_439, _438, _229)) * 1.6666666f;  // [sem: blended]
  _453 = mad(0.04823f, _450, mad(0.35458f, _449, (_446 * 0.9953167f)));
  _456 = mad(0.01566f, _450, mad(0.90834f, _449, (_446 * 0.12666667f)));
  _459 = mad(0.83777f, _450, mad(0.13383f, _449, (_446 * 0.047333334f)));
  _481 = (((_453 + 0.0245786f) * _453) + -9.0537e-05f) / ((((_453 * 0.983729f) + 0.432951f) * _453) + 0.238081f);
  _482 = (((_456 + 0.0245786f) * _456) + -9.0537e-05f) / ((((_456 * 0.983729f) + 0.432951f) * _456) + 0.238081f);
  _483 = (((_459 + 0.0245786f) * _459) + -9.0537e-05f) / ((((_459 * 0.983729f) + 0.432951f) * _459) + 0.238081f);
  _502 = dot(float3(saturate(saturate(saturate(mad(-0.07367f, _483, mad(-0.53108f, _482, (_481 * 1.60475f)))))), saturate(saturate(saturate(mad(-0.00605f, _483, mad(1.10813f, _482, (_481 * -0.10208f)))))), saturate(saturate(saturate(mad(1.07602f, _483, mad(-0.07276f, _482, (_481 * -0.00327f))))))), float3(0.1f, 0.7f, 0.2f));
  _503 = _394 + -0.5f;
  _504 = _398 + -0.5f;
  _505 = _502 + -0.5f;
  _506 = _localToneMappingParams.z;
  _507 = _506 * -0.7213475f;
  _514 = exp2((_503 * _503) * _507);
  _515 = exp2((_504 * _504) * _507);
  _516 = exp2((_505 * _505) * _507);
  _518 = dot(float3(_514, _515, _516), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _530 = dot(float3(max(_287, 0.0f), max(_288, 0.0f), max(_289, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _532 = max(dot(float3(((_514 / _518) * _394), ((_515 / _518) * _398), ((_516 / _518) * _502)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _530;
  if (!(_530 > 0.007f)) {
    _541 = ((((_530 * _530) * 20408.16f) * (_532 + -1.0f)) + 1.0f);
  } else {
    _541 = _532;
  }
  _542 = _541 * _170;
  _543 = _541 * _171;
  _544 = _541 * _172;
  _578 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_542 * 1.70505f) - (_543 * 0.62179f)) - (_544 * 0.08326f)))) + _201))) * _205);
  _579 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_543 * 1.1408f) - (_542 * 0.13026f)) - (_544 * 0.01055f)))) + _202))) * _206);
  _580 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_542 * -0.024f) - (_543 * 0.12897f)) + (_544 * 1.15297f)))) + _203))) * _207);
  _581 = dot(float3(_578, _579, _580), float3(0.212671f, 0.71516f, 0.072169f));
  _588 = ((_578 - _581) * _229) + _581;
  _591 = (lerp(_581, _579, _229)) * 1.6666666f;  // [sem: blended]
  _592 = (lerp(_581, _580, _229)) * 1.6666666f;  // [sem: blended]
  _595 = mad(0.04823f, _592, mad(0.35458f, _591, (_588 * 0.9953167f)));
  _598 = mad(0.01566f, _592, mad(0.90834f, _591, (_588 * 0.12666667f)));
  _601 = mad(0.83777f, _592, mad(0.13383f, _591, (_588 * 0.047333334f)));
  _623 = (((_595 + 0.0245786f) * _595) + -9.0537e-05f) / ((((_595 * 0.983729f) + 0.432951f) * _595) + 0.238081f);
  _624 = (((_598 + 0.0245786f) * _598) + -9.0537e-05f) / ((((_598 * 0.983729f) + 0.432951f) * _598) + 0.238081f);
  _625 = (((_601 + 0.0245786f) * _601) + -9.0537e-05f) / ((((_601 * 0.983729f) + 0.432951f) * _601) + 0.238081f);
  _648 = _etcParams.w;
  _650 = 1.0f - abs(_648);
  _654 = saturate(_648);  // [sem: _648_sat]
  _655 = (_650 * saturate(max(saturate(saturate(mad(-0.07367f, _625, mad(-0.53108f, _624, (_623 * 1.60475f))))), 0.0f))) + _654;
  _656 = (_650 * saturate(max(saturate(saturate(mad(-0.00605f, _625, mad(1.10813f, _624, (_623 * -0.10208f))))), 0.0f))) + _654;
  _657 = (_650 * saturate(max(saturate(saturate(mad(1.07602f, _625, mad(-0.07276f, _624, (_623 * -0.00327f))))), 0.0f))) + _654;
  _659 = _colorGradingParams.w;
  if (_659 > 0.0f) {
    _662 = saturate(_659);  // [sem: _659_sat]
    _679 = (((max(0.0f, (1.0f - _655)) - _655) * _662) + _655);
    _680 = (((max(0.0f, (1.0f - _656)) - _656) * _662) + _656);
    _681 = (((max(0.0f, (1.0f - _657)) - _657) * _662) + _657);
  } else {
    _679 = _655;
    _680 = _656;
    _681 = _657;
  }
  _682 = _userImageAdjust.x;
  _683 = _userImageAdjust.y;
  _687 = _683 + 1.0f;
  _691 = _682 + 0.5f;
  _692 = ((_679 + -0.5f) * _687) + _691;
  _693 = ((_680 + -0.5f) * _687) + _691;
  _694 = ((_681 + -0.5f) * _687) + _691;
  _696 = _colorBlind0.x;
  _697 = _colorBlind0.y;
  _698 = _colorBlind0.z;
  _700 = _colorBlind1.x;
  _701 = _colorBlind1.y;
  _702 = _colorBlind1.z;
  _704 = _colorBlind2.x;
  _705 = _colorBlind2.y;
  _706 = _colorBlind2.z;
  _719 = _userImageAdjust.w;
  _724 = 2.2f / ((min(max(_719, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _735 = (TEXCOORD.x * 2.0f) + -1.0f;
  _736 = TEXCOORD.y * 2.0f;
  _737 = 1.0f - _736;
  _739 = _projToPrevProj[0].x;
  _740 = _projToPrevProj[1].x;
  _741 = _projToPrevProj[3].x;
  _743 = _projToPrevProj[0].y;
  _744 = _projToPrevProj[1].y;
  _745 = _projToPrevProj[3].y;
  _747 = _projToPrevProj[0].z;
  _748 = _projToPrevProj[1].z;
  _749 = _projToPrevProj[3].z;
  _751 = _projToPrevProj[0].w;
  _752 = _projToPrevProj[1].w;
  _753 = _projToPrevProj[3].w;
  _765 = mad(_749, 1e-07f, mad(_745, _737, (_741 * _735))) + _753;
  _768 = ((mad(_747, 1e-07f, mad(_743, _737, (_739 * _735))) + _751) / _765) - _735;
  _769 = ((mad(_748, 1e-07f, mad(_744, _737, (_740 * _735))) + _752) / _765) - _737;
  _770 = _postProcessParams.x;
  _771 = _localToneMappingParams.w;
  if (_771 > 0.0f) {
    _782 = saturate(1.0f - (sqrt((_769 * _769) + (_768 * _768)) * 2.0f));  // [sem: expr_sat]
  } else {
    _782 = 1.0f;  // [sem: expr_sat]
  }
  _785 = abs(_735);
  _786 = abs(_736 + -1.0f);
  _790 = saturate(1.0f - ((_782 * _770) * dot(float2(_785, _786), float2(_785, _786))));  // [sem: expr_sat]
  _795 = _viewDir.w;
  if (!(SV_Position.y < _795)) {
    _799 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_799 - _795))) {
      _804 = (_790 * exp2(log2(saturate(mad(_698, _694, mad(_697, _693, (_696 * _692))))) * _724));
      _805 = (_790 * exp2(log2(saturate(mad(_702, _694, mad(_701, _693, (_700 * _692))))) * _724));
      _806 = (_790 * exp2(log2(saturate(mad(_706, _694, mad(_705, _693, (_704 * _692))))) * _724));
    } else {
      _804 = 0.0f;
      _805 = 0.0f;
      _806 = 0.0f;
    }
  } else {
    _804 = 0.0f;
    _805 = 0.0f;
    _806 = 0.0f;
  }
  SV_Target.x = _804;
  SV_Target.y = _805;
  SV_Target.z = _806;
  SV_Target.w = _105;
  return SV_Target;
}
