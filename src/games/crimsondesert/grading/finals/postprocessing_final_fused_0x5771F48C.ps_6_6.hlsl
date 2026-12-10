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
  float _713;
  float _714;
  float _715;
  float _751;
  float _752;
  float _753;
  float _855;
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
  float _250;
  float _251;
  float _252;
  float _254;
  float _255;
  float _256;
  float _257;
  float _258;
  float _259;
  float _260;
  float _263;
  float _267;
  float _270;
  float _271;
  float _272;
  float _273;
  float _274;
  float _275;
  float _276;
  float _277;
  float _305;
  float _306;
  float _307;
  float _310;
  float _316;
  float _318;
  float4 _326;
  float4 _331;
  float4 _336;
  float4 _341;
  float _378;
  float _379;
  float _380;
  float _381;
  float _391;
  float _392;
  float _393;
  float _394;
  float _395;
  float _396;
  float _425;
  float _460;
  float _461;
  float _462;
  float _463;
  float _473;
  float _474;
  float _475;
  float _476;
  float _477;
  float _478;
  float _507;
  float _542;
  float _543;
  float _544;
  float _545;
  float _555;
  float _556;
  float _557;
  float _558;
  float _559;
  float _560;
  float _589;
  float _624;
  float _625;
  float _626;
  float _627;
  float _637;
  float _638;
  float _639;
  float _640;
  float _641;
  float _642;
  float _671;
  float _680;
  float _687;
  float _690;
  float _720;
  float _722;
  float _726;
  float _727;
  float _728;
  float _729;
  float _731;
  float _734;
  float _754;
  float _755;
  float _759;
  float _763;
  float _764;
  float _765;
  float _766;
  float _768;
  float _769;
  float _770;
  float _772;
  float _773;
  float _774;
  float _776;
  float _777;
  float _778;
  float _791;
  float _796;
  float _807;
  float _808;
  float _809;
  float _811;
  float _812;
  float _813;
  float _815;
  float _816;
  float _817;
  float _819;
  float _820;
  float _821;
  float _823;
  float _824;
  float _825;
  float _837;
  float _840;
  float _841;
  float _842;
  float _844;
  float _858;
  float _859;
  float _863;
  float _868;
  bool _872;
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
  _250 = _toneMapParams1.w;
  _251 = _toneMapParams1.y;
  _252 = _toneMapParams1.x;
  _254 = _toneMapParams0.w;
  _255 = _toneMapParams0.z;
  _256 = _toneMapParams0.y;
  _257 = _toneMapParams0.x;
  _258 = _toneMapParams1.z;
  _259 = _257 * _258;
  _260 = _256 * _255;
  _263 = _254 * _252;
  _267 = _254 * _251;
  _270 = _252 / _251;
  _271 = ((((_259 + _260) * _258) + _263) / (((_259 + _256) * _258) + _267)) - _270;
  _272 = (lerp(_239, _235, _238)) * _250;  // [sem: blended]
  _273 = (lerp(_239, _236, _238)) * _250;  // [sem: blended]
  _274 = (lerp(_239, _237, _238)) * _250;  // [sem: blended]
  _275 = _272 * _257;
  _276 = _273 * _257;
  _277 = _274 * _257;
  _305 = saturate((((((_275 + _260) * _272) + _263) / (((_275 + _256) * _272) + _267)) - _270) / _271);  // [sem: expr_sat]
  _306 = saturate((((((_276 + _260) * _273) + _263) / (((_276 + _256) * _273) + _267)) - _270) / _271);  // [sem: expr_sat]
  _307 = saturate((((((_277 + _260) * _274) + _263) / (((_277 + _256) * _274) + _267)) - _270) / _271);  // [sem: expr_sat]
  _310 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_101, _102));  // [sem: _3__36__0__0__g_depth_sample]
  if (!or((_310.x < 1e-07f), (_310.x == 1.0f))) {
    _316 = _postProcessParams.z;
    _318 = select((_316 >= 1.0f), 1.0f, 0.25f);
    _326 = __3__36__0__0__g_sceneColor.Load(int3(_181, ((int)((uint)((uint)(_182)) + (uint)(-1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _331 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_181)) + (uint)(-1))), _182, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _336 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_181)) + (uint)(1))), _182, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _341 = __3__36__0__0__g_sceneColor.Load(int3(_181, ((int)((uint)((uint)(_182)) + (uint)(1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _378 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_326.x * 1.70505f) - (_326.y * 0.62179f)) - (_326.z * 0.08326f)))) + _210))) * _214);
    _379 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_326.y * 1.1408f) - (_326.x * 0.13026f)) - (_326.z * 0.01055f)))) + _211))) * _215);
    _380 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_326.x * -0.024f) - (_326.y * 0.12897f)) + (_326.z * 1.15297f)))) + _212))) * _216);
    _381 = dot(float3(_378, _379, _380), float3(0.212671f, 0.71516f, 0.072169f));
    _391 = (lerp(_381, _378, _238)) * _250;  // [sem: blended]
    _392 = (lerp(_381, _379, _238)) * _250;  // [sem: blended]
    _393 = (lerp(_381, _380, _238)) * _250;  // [sem: blended]
    _394 = _391 * _257;
    _395 = _392 * _257;
    _396 = _393 * _257;
    _425 = saturate((((((_395 + _260) * _392) + _263) / (((_395 + _256) * _392) + _267)) - _270) / _271);  // [sem: expr_sat]
    _460 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_331.x * 1.70505f) - (_331.y * 0.62179f)) - (_331.z * 0.08326f)))) + _210))) * _214);
    _461 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_331.y * 1.1408f) - (_331.x * 0.13026f)) - (_331.z * 0.01055f)))) + _211))) * _215);
    _462 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_331.x * -0.024f) - (_331.y * 0.12897f)) + (_331.z * 1.15297f)))) + _212))) * _216);
    _463 = dot(float3(_460, _461, _462), float3(0.212671f, 0.71516f, 0.072169f));
    _473 = (lerp(_463, _460, _238)) * _250;  // [sem: blended]
    _474 = (lerp(_463, _461, _238)) * _250;  // [sem: blended]
    _475 = (lerp(_463, _462, _238)) * _250;  // [sem: blended]
    _476 = _473 * _257;
    _477 = _474 * _257;
    _478 = _475 * _257;
    _507 = saturate((((((_477 + _260) * _474) + _263) / (((_477 + _256) * _474) + _267)) - _270) / _271);  // [sem: expr_sat]
    _542 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_336.x * 1.70505f) - (_336.y * 0.62179f)) - (_336.z * 0.08326f)))) + _210))) * _214);
    _543 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_336.y * 1.1408f) - (_336.x * 0.13026f)) - (_336.z * 0.01055f)))) + _211))) * _215);
    _544 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_336.x * -0.024f) - (_336.y * 0.12897f)) + (_336.z * 1.15297f)))) + _212))) * _216);
    _545 = dot(float3(_542, _543, _544), float3(0.212671f, 0.71516f, 0.072169f));
    _555 = (lerp(_545, _542, _238)) * _250;  // [sem: blended]
    _556 = (lerp(_545, _543, _238)) * _250;  // [sem: blended]
    _557 = (lerp(_545, _544, _238)) * _250;  // [sem: blended]
    _558 = _555 * _257;
    _559 = _556 * _257;
    _560 = _557 * _257;
    _589 = saturate((((((_559 + _260) * _556) + _263) / (((_559 + _256) * _556) + _267)) - _270) / _271);  // [sem: expr_sat]
    _624 = exp2(log2(max(0.0f, ((_217 * max(0.0f, (((_341.x * 1.70505f) - (_341.y * 0.62179f)) - (_341.z * 0.08326f)))) + _210))) * _214);
    _625 = exp2(log2(max(0.0f, ((_219 * max(0.0f, (((_341.y * 1.1408f) - (_341.x * 0.13026f)) - (_341.z * 0.01055f)))) + _211))) * _215);
    _626 = exp2(log2(max(0.0f, ((_221 * max(0.0f, (((_341.x * -0.024f) - (_341.y * 0.12897f)) + (_341.z * 1.15297f)))) + _212))) * _216);
    _627 = dot(float3(_624, _625, _626), float3(0.212671f, 0.71516f, 0.072169f));
    _637 = (lerp(_627, _624, _238)) * _250;  // [sem: blended]
    _638 = (lerp(_627, _625, _238)) * _250;  // [sem: blended]
    _639 = (lerp(_627, _626, _238)) * _250;  // [sem: blended]
    _640 = _637 * _257;
    _641 = _638 * _257;
    _642 = _639 * _257;
    _671 = saturate((((((_641 + _260) * _638) + _263) / (((_641 + _256) * _638) + _267)) - _270) / _271);  // [sem: expr_sat]
    _680 = max(max(_306, _425), max(max(_507, _589), _671));
    _687 = sqrt(saturate(min(min(min(_306, _425), min(min(_507, _589), _671)), (1.0f - _680)) * (1.0f / _680))) * (-1.0f / (((1.0f - _318) * 8.0f) + (_318 * 5.0f)));
    _690 = 1.0f / ((_687 * 4.0f) + 1.0f);
    // [sem: expr_sat]
    _713 = saturate(((_687 * (((saturate((((((_476 + _260) * _473) + _263) / (((_476 + _256) * _473) + _267)) - _270) / _271) + saturate((((((_394 + _260) * _391) + _263) / (((_394 + _256) * _391) + _267)) - _270) / _271)) + saturate((((((_558 + _260) * _555) + _263) / (((_558 + _256) * _555) + _267)) - _270) / _271)) + saturate((((((_640 + _260) * _637) + _263) / (((_640 + _256) * _637) + _267)) - _270) / _271))) + _305) * _690);
    _714 = saturate(((_687 * (((_507 + _425) + _589) + _671)) + _306) * _690);  // [sem: expr_sat]
    // [sem: expr_sat]
    _715 = saturate(((_687 * (((saturate((((((_478 + _260) * _475) + _263) / (((_478 + _256) * _475) + _267)) - _270) / _271) + saturate((((((_396 + _260) * _393) + _263) / (((_396 + _256) * _393) + _267)) - _270) / _271)) + saturate((((((_560 + _260) * _557) + _263) / (((_560 + _256) * _557) + _267)) - _270) / _271)) + saturate((((((_642 + _260) * _639) + _263) / (((_642 + _256) * _639) + _267)) - _270) / _271))) + _307) * _690);
  } else {
    _713 = _305;  // [sem: expr_sat]
    _714 = _306;  // [sem: expr_sat]
    _715 = _307;  // [sem: expr_sat]
  }
  _720 = _etcParams.w;
  _722 = 1.0f - abs(_720);
  _726 = saturate(_720);  // [sem: _720_sat]
  _727 = (_722 * saturate(_713)) + _726;
  _728 = (_722 * saturate(_714)) + _726;
  _729 = (_722 * saturate(_715)) + _726;
  _731 = _colorGradingParams.w;
  if (_731 > 0.0f) {
    _734 = saturate(_731);  // [sem: _731_sat]
    _751 = (((max(0.0f, (1.0f - _727)) - _727) * _734) + _727);
    _752 = (((max(0.0f, (1.0f - _728)) - _728) * _734) + _728);
    _753 = (((max(0.0f, (1.0f - _729)) - _729) * _734) + _729);
  } else {
    _751 = _727;
    _752 = _728;
    _753 = _729;
  }
  _754 = _userImageAdjust.x;
  _755 = _userImageAdjust.y;
  _759 = _755 + 1.0f;
  _763 = _754 + 0.5f;
  _764 = ((_751 + -0.5f) * _759) + _763;
  _765 = ((_752 + -0.5f) * _759) + _763;
  _766 = ((_753 + -0.5f) * _759) + _763;
  _768 = _colorBlind0.x;
  _769 = _colorBlind0.y;
  _770 = _colorBlind0.z;
  _772 = _colorBlind1.x;
  _773 = _colorBlind1.y;
  _774 = _colorBlind1.z;
  _776 = _colorBlind2.x;
  _777 = _colorBlind2.y;
  _778 = _colorBlind2.z;
  _791 = _userImageAdjust.w;
  _796 = 2.2f / ((min(max(_791, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _807 = (TEXCOORD.x * 2.0f) + -1.0f;
  _808 = TEXCOORD.y * 2.0f;
  _809 = 1.0f - _808;
  _811 = _projToPrevProj[0].x;
  _812 = _projToPrevProj[1].x;
  _813 = _projToPrevProj[3].x;
  _815 = _projToPrevProj[0].y;
  _816 = _projToPrevProj[1].y;
  _817 = _projToPrevProj[3].y;
  _819 = _projToPrevProj[0].z;
  _820 = _projToPrevProj[1].z;
  _821 = _projToPrevProj[3].z;
  _823 = _projToPrevProj[0].w;
  _824 = _projToPrevProj[1].w;
  _825 = _projToPrevProj[3].w;
  _837 = mad(_821, 1e-07f, mad(_817, _809, (_813 * _807))) + _825;
  _840 = ((mad(_819, 1e-07f, mad(_815, _809, (_811 * _807))) + _823) / _837) - _807;
  _841 = ((mad(_820, 1e-07f, mad(_816, _809, (_812 * _807))) + _824) / _837) - _809;
  _842 = _postProcessParams.x;
  _844 = _localToneMappingParams.w;
  if (_844 > 0.0f) {
    _855 = saturate(1.0f - (sqrt((_841 * _841) + (_840 * _840)) * 2.0f));  // [sem: expr_sat]
  } else {
    _855 = 1.0f;  // [sem: expr_sat]
  }
  _858 = abs(_807);
  _859 = abs(_808 + -1.0f);
  _863 = saturate(1.0f - ((_855 * _842) * dot(float2(_858, _859), float2(_858, _859))));  // [sem: expr_sat]
  _868 = _viewDir.w;
  _872 = and((!(SV_Position.y < _868)), (!(SV_Position.y >= (_178 - _868))));
  SV_Target.x = select(_872, (_863 * exp2(log2(saturate(mad(_770, _766, mad(_769, _765, (_768 * _764))))) * _796)), 0.0f);
  SV_Target.y = select(_872, (_863 * exp2(log2(saturate(mad(_774, _766, mad(_773, _765, (_772 * _764))))) * _796)), 0.0f);
  SV_Target.z = select(_872, (_863 * exp2(log2(saturate(mad(_778, _766, mad(_777, _765, (_776 * _764))))) * _796)), 0.0f);
  SV_Target.w = _106;
  return SV_Target;
}
