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
  float _419;
  float _562;
  float _563;
  float _564;
  float _600;
  float _601;
  float _602;
  float _703;
  float _725;
  float _726;
  float _727;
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
  float _175;
  float _178;
  float _179;
  float _198;
  float _199;
  float _200;
  float _202;
  float _203;
  float _204;
  float _206;
  float _207;
  float _208;
  float _209;
  float _211;
  float _213;
  float _227;
  float _228;
  float _229;
  float _230;
  float _231;
  float _238;
  float _239;
  float _240;
  float _247;
  float _248;
  float _249;
  float _251;
  float _252;
  float _253;
  float _254;
  float _288;
  float _289;
  float _290;
  float _291;
  float _298;
  float _299;
  float _300;
  float _313;
  float _317;
  float _318;
  float _319;
  float _320;
  float _321;
  float _355;
  float _356;
  float _357;
  float _358;
  float _365;
  float _366;
  float _367;
  float _380;
  float _381;
  float _382;
  float _383;
  float _384;
  float _385;
  float _392;
  float _393;
  float _394;
  float _396;
  float _408;
  float _410;
  float _420;
  float _421;
  float _422;
  float _456;
  float _457;
  float _458;
  float _459;
  float _466;
  float _467;
  float _468;
  float _478;
  float _479;
  float _480;
  float _483;
  float _489;
  float _491;
  float _506;
  float _507;
  float _508;
  float _509;
  float _516;
  float _517;
  float _518;
  float _526;
  float _535;
  float _542;
  float _545;
  float _569;
  float _571;
  float _575;
  float _576;
  float _577;
  float _578;
  float _580;
  float _583;
  float _603;
  float _604;
  float _608;
  float _612;
  float _613;
  float _614;
  float _615;
  float _617;
  float _618;
  float _619;
  float _621;
  float _622;
  float _623;
  float _625;
  float _626;
  float _627;
  float _640;
  float _645;
  float _656;
  float _657;
  float _658;
  float _660;
  float _661;
  float _662;
  float _664;
  float _665;
  float _666;
  float _668;
  float _669;
  float _670;
  float _672;
  float _673;
  float _674;
  float _686;
  float _689;
  float _690;
  float _691;
  float _692;
  float _706;
  float _707;
  float _711;
  float _716;
  float _720;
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
  _175 = _exposure0.x;
  _178 = _userImageAdjust.z;
  _179 = (_175 * 0.65f) * _178;
  _198 = _slopeParams.x;
  _199 = _slopeParams.y;
  _200 = _slopeParams.z;
  _202 = _offsetParams.x;
  _203 = _offsetParams.y;
  _204 = _offsetParams.z;
  _206 = _powerParams.x;
  _207 = _powerParams.y;
  _208 = _powerParams.z;
  _209 = _179 * _198;
  _211 = _179 * _199;
  _213 = _179 * _200;
  _227 = exp2(log2(max(0.0f, (_202 + (_209 * max(0.0f, (((_171 * 1.70505f) - (_172 * 0.62179f)) - (_173 * 0.08326f))))))) * _206);
  _228 = exp2(log2(max(0.0f, (_203 + (_211 * max(0.0f, (((_172 * 1.1408f) - (_171 * 0.13026f)) - (_173 * 0.01055f))))))) * _207);
  _229 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_171 * -0.024f) - (_172 * 0.12897f)) + (_173 * 1.15297f)))) + _204))) * _208);
  _230 = _powerParams.w;
  _231 = dot(float3(_227, _228, _229), float3(0.212671f, 0.71516f, 0.072169f));
  _238 = ((_227 - _231) * _230) + _231;
  _239 = ((_228 - _231) * _230) + _231;
  _240 = ((_229 - _231) * _230) + _231;
  _247 = saturate(_238 / (_238 + 1.0f));  // [sem: expr_sat]
  _248 = saturate(_239 / (_239 + 1.0f));  // [sem: expr_sat]
  _249 = saturate(_240 / (_240 + 1.0f));  // [sem: expr_sat]
  _251 = _localToneMappingParams.x;
  _252 = _251 * _171;
  _253 = _251 * _172;
  _254 = _251 * _173;
  _288 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_252 * 1.70505f) - (_253 * 0.62179f)) - (_254 * 0.08326f)))) + _202))) * _206);
  _289 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_253 * 1.1408f) - (_252 * 0.13026f)) - (_254 * 0.01055f)))) + _203))) * _207);
  _290 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_252 * -0.024f) - (_253 * 0.12897f)) + (_254 * 1.15297f)))) + _204))) * _208);
  _291 = dot(float3(_288, _289, _290), float3(0.212671f, 0.71516f, 0.072169f));
  _298 = ((_288 - _291) * _230) + _291;
  _299 = ((_289 - _291) * _230) + _291;
  _300 = ((_290 - _291) * _230) + _291;
  _313 = dot(float3(saturate(saturate(_298 / (_298 + 1.0f))), saturate(saturate(_299 / (_299 + 1.0f))), saturate(saturate(_300 / (_300 + 1.0f)))), float3(0.1f, 0.7f, 0.2f));
  _317 = dot(float3(saturate(_247), saturate(_248), saturate(_249)), float3(0.1f, 0.7f, 0.2f));
  _318 = _localToneMappingParams.y;
  _319 = _318 * _171;
  _320 = _318 * _172;
  _321 = _318 * _173;
  _355 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_319 * 1.70505f) - (_320 * 0.62179f)) - (_321 * 0.08326f)))) + _202))) * _206);
  _356 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_320 * 1.1408f) - (_319 * 0.13026f)) - (_321 * 0.01055f)))) + _203))) * _207);
  _357 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_319 * -0.024f) - (_320 * 0.12897f)) + (_321 * 1.15297f)))) + _204))) * _208);
  _358 = dot(float3(_355, _356, _357), float3(0.212671f, 0.71516f, 0.072169f));
  _365 = ((_355 - _358) * _230) + _358;
  _366 = ((_356 - _358) * _230) + _358;
  _367 = ((_357 - _358) * _230) + _358;
  _380 = dot(float3(saturate(saturate(_365 / (_365 + 1.0f))), saturate(saturate(_366 / (_366 + 1.0f))), saturate(saturate(_367 / (_367 + 1.0f)))), float3(0.1f, 0.7f, 0.2f));
  _381 = _313 + -0.5f;
  _382 = _317 + -0.5f;
  _383 = _380 + -0.5f;
  _384 = _localToneMappingParams.z;
  _385 = _384 * -0.7213475f;
  _392 = exp2((_381 * _381) * _385);
  _393 = exp2((_382 * _382) * _385);
  _394 = exp2((_383 * _383) * _385);
  _396 = dot(float3(_392, _393, _394), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _408 = dot(float3(max(_247, 0.0f), max(_248, 0.0f), max(_249, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _410 = max(dot(float3(((_392 / _396) * _313), ((_393 / _396) * _317), ((_394 / _396) * _380)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _408;
  if (!(_408 > 0.007f)) {
    _419 = ((((_408 * _408) * 20408.16f) * (_410 + -1.0f)) + 1.0f);
  } else {
    _419 = _410;
  }
  _420 = _419 * _171;
  _421 = _419 * _172;
  _422 = _419 * _173;
  _456 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_420 * 1.70505f) - (_421 * 0.62179f)) - (_422 * 0.08326f)))) + _202))) * _206);
  _457 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_421 * 1.1408f) - (_420 * 0.13026f)) - (_422 * 0.01055f)))) + _203))) * _207);
  _458 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_420 * -0.024f) - (_421 * 0.12897f)) + (_422 * 1.15297f)))) + _204))) * _208);
  _459 = dot(float3(_456, _457, _458), float3(0.212671f, 0.71516f, 0.072169f));
  _466 = ((_456 - _459) * _230) + _459;
  _467 = ((_457 - _459) * _230) + _459;
  _468 = ((_458 - _459) * _230) + _459;
  _478 = max(saturate(_466 / (_466 + 1.0f)), 0.0f);
  _479 = max(saturate(_467 / (_467 + 1.0f)), 0.0f);
  _480 = max(saturate(_468 / (_468 + 1.0f)), 0.0f);
  _483 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_101, _102));  // [sem: _3__36__0__0__g_depth_sample]
  if (!or((_483.x < 1e-07f), (_483.x == 1.0f))) {
    _489 = _postProcessParams.z;
    _491 = select((_489 >= 1.0f), 1.0f, 0.25f);
    _506 = exp2(log2(max(0.0f, _202)) * _206);
    _507 = exp2(log2(max(0.0f, _203)) * _207);
    _508 = exp2(log2(max(0.0f, _204)) * _208);
    _509 = dot(float3(_506, _507, _508), float3(0.212671f, 0.71516f, 0.072169f));
    _516 = ((_506 - _509) * _230) + _509;
    _517 = ((_507 - _509) * _230) + _509;
    _518 = ((_508 - _509) * _230) + _509;
    _526 = saturate(_517 / (_517 + 1.0f));  // [sem: expr_sat]
    _535 = max(max(_479, _526), max(max(_526, _526), _526));
    _542 = sqrt(saturate(min(min(min(_479, _526), min(min(_526, _526), _526)), (1.0f - _535)) * (1.0f / _535))) * (-1.0f / (((1.0f - _491) * 8.0f) + (_491 * 5.0f)));
    _545 = 1.0f / ((_542 * 4.0f) + 1.0f);
    _562 = saturate((((saturate(_516 / (_516 + 1.0f)) * 4.0f) * _542) + _478) * _545);  // [sem: expr_sat]
    _563 = saturate((((_526 * 4.0f) * _542) + _479) * _545);  // [sem: expr_sat]
    _564 = saturate((((saturate(_518 / (_518 + 1.0f)) * 4.0f) * _542) + _480) * _545);  // [sem: expr_sat]
  } else {
    _562 = _478;  // [sem: expr_sat]
    _563 = _479;  // [sem: expr_sat]
    _564 = _480;  // [sem: expr_sat]
  }
  _569 = _etcParams.w;
  _571 = 1.0f - abs(_569);
  _575 = saturate(_569);  // [sem: _569_sat]
  _576 = (_571 * saturate(_562)) + _575;
  _577 = (_571 * saturate(_563)) + _575;
  _578 = (_571 * saturate(_564)) + _575;
  _580 = _colorGradingParams.w;
  if (_580 > 0.0f) {
    _583 = saturate(_580);  // [sem: _580_sat]
    _600 = (((max(0.0f, (1.0f - _576)) - _576) * _583) + _576);
    _601 = (((max(0.0f, (1.0f - _577)) - _577) * _583) + _577);
    _602 = (((max(0.0f, (1.0f - _578)) - _578) * _583) + _578);
  } else {
    _600 = _576;
    _601 = _577;
    _602 = _578;
  }
  _603 = _userImageAdjust.x;
  _604 = _userImageAdjust.y;
  _608 = _604 + 1.0f;
  _612 = _603 + 0.5f;
  _613 = ((_600 + -0.5f) * _608) + _612;
  _614 = ((_601 + -0.5f) * _608) + _612;
  _615 = ((_602 + -0.5f) * _608) + _612;
  _617 = _colorBlind0.x;
  _618 = _colorBlind0.y;
  _619 = _colorBlind0.z;
  _621 = _colorBlind1.x;
  _622 = _colorBlind1.y;
  _623 = _colorBlind1.z;
  _625 = _colorBlind2.x;
  _626 = _colorBlind2.y;
  _627 = _colorBlind2.z;
  _640 = _userImageAdjust.w;
  _645 = 2.2f / ((min(max(_640, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _656 = (TEXCOORD.x * 2.0f) + -1.0f;
  _657 = TEXCOORD.y * 2.0f;
  _658 = 1.0f - _657;
  _660 = _projToPrevProj[0].x;
  _661 = _projToPrevProj[1].x;
  _662 = _projToPrevProj[3].x;
  _664 = _projToPrevProj[0].y;
  _665 = _projToPrevProj[1].y;
  _666 = _projToPrevProj[3].y;
  _668 = _projToPrevProj[0].z;
  _669 = _projToPrevProj[1].z;
  _670 = _projToPrevProj[3].z;
  _672 = _projToPrevProj[0].w;
  _673 = _projToPrevProj[1].w;
  _674 = _projToPrevProj[3].w;
  _686 = mad(_670, 1e-07f, mad(_666, _658, (_662 * _656))) + _674;
  _689 = ((mad(_668, 1e-07f, mad(_664, _658, (_660 * _656))) + _672) / _686) - _656;
  _690 = ((mad(_669, 1e-07f, mad(_665, _658, (_661 * _656))) + _673) / _686) - _658;
  _691 = _postProcessParams.x;
  _692 = _localToneMappingParams.w;
  if (_692 > 0.0f) {
    _703 = saturate(1.0f - (sqrt((_690 * _690) + (_689 * _689)) * 2.0f));  // [sem: expr_sat]
  } else {
    _703 = 1.0f;  // [sem: expr_sat]
  }
  _706 = abs(_656);
  _707 = abs(_657 + -1.0f);
  _711 = saturate(1.0f - ((_703 * _691) * dot(float2(_706, _707), float2(_706, _707))));  // [sem: expr_sat]
  _716 = _viewDir.w;
  if (!(SV_Position.y < _716)) {
    _720 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_720 - _716))) {
      _725 = (_711 * exp2(log2(saturate(mad(_619, _615, mad(_618, _614, (_617 * _613))))) * _645));
      _726 = (_711 * exp2(log2(saturate(mad(_623, _615, mad(_622, _614, (_621 * _613))))) * _645));
      _727 = (_711 * exp2(log2(saturate(mad(_627, _615, mad(_626, _614, (_625 * _613))))) * _645));
    } else {
      _725 = 0.0f;
      _726 = 0.0f;
      _727 = 0.0f;
    }
  } else {
    _725 = 0.0f;
    _726 = 0.0f;
    _727 = 0.0f;
  }
  SV_Target.x = _725;
  SV_Target.y = _726;
  SV_Target.z = _727;
  SV_Target.w = _106;
  return SV_Target;
}
