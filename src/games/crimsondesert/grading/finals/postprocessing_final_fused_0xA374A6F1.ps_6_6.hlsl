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
  float _542;
  float _767;
  float _768;
  float _769;
  float _805;
  float _806;
  float _807;
  float _908;
  float _930;
  float _931;
  float _932;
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
  float _241;
  float _242;
  float _245;
  float _248;
  float _251;
  float _273;
  float _274;
  float _275;
  float _288;
  float _289;
  float _290;
  float _292;
  float _293;
  float _294;
  float _295;
  float _329;
  float _330;
  float _331;
  float _332;
  float _339;
  float _342;
  float _343;
  float _346;
  float _349;
  float _352;
  float _374;
  float _375;
  float _376;
  float _395;
  float _399;
  float _400;
  float _401;
  float _402;
  float _403;
  float _437;
  float _438;
  float _439;
  float _440;
  float _447;
  float _450;
  float _451;
  float _454;
  float _457;
  float _460;
  float _482;
  float _483;
  float _484;
  float _503;
  float _504;
  float _505;
  float _506;
  float _507;
  float _508;
  float _515;
  float _516;
  float _517;
  float _519;
  float _531;
  float _533;
  float _543;
  float _544;
  float _545;
  float _579;
  float _580;
  float _581;
  float _582;
  float _589;
  float _592;
  float _593;
  float _596;
  float _599;
  float _602;
  float _624;
  float _625;
  float _626;
  float _642;
  float _643;
  float _644;
  float _647;
  float _653;
  float _655;
  float _670;
  float _671;
  float _672;
  float _673;
  float _680;
  float _683;
  float _684;
  float _687;
  float _690;
  float _693;
  float _715;
  float _716;
  float _717;
  float _731;
  float _740;
  float _747;
  float _750;
  float _774;
  float _776;
  float _780;
  float _781;
  float _782;
  float _783;
  float _785;
  float _788;
  float _808;
  float _809;
  float _813;
  float _817;
  float _818;
  float _819;
  float _820;
  float _822;
  float _823;
  float _824;
  float _826;
  float _827;
  float _828;
  float _830;
  float _831;
  float _832;
  float _845;
  float _850;
  float _861;
  float _862;
  float _863;
  float _865;
  float _866;
  float _867;
  float _869;
  float _870;
  float _871;
  float _873;
  float _874;
  float _875;
  float _877;
  float _878;
  float _879;
  float _891;
  float _894;
  float _895;
  float _896;
  float _897;
  float _911;
  float _912;
  float _916;
  float _921;
  float _925;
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
  _241 = (lerp(_231, _228, _230)) * 1.6666666f;  // [sem: blended]
  _242 = (lerp(_231, _229, _230)) * 1.6666666f;  // [sem: blended]
  _245 = mad(0.04823f, _242, mad(0.35458f, _241, (_238 * 0.9953167f)));
  _248 = mad(0.01566f, _242, mad(0.90834f, _241, (_238 * 0.12666667f)));
  _251 = mad(0.83777f, _242, mad(0.13383f, _241, (_238 * 0.047333334f)));
  _273 = (((_245 + 0.0245786f) * _245) + -9.0537e-05f) / ((((_245 * 0.983729f) + 0.432951f) * _245) + 0.238081f);
  _274 = (((_248 + 0.0245786f) * _248) + -9.0537e-05f) / ((((_248 * 0.983729f) + 0.432951f) * _248) + 0.238081f);
  _275 = (((_251 + 0.0245786f) * _251) + -9.0537e-05f) / ((((_251 * 0.983729f) + 0.432951f) * _251) + 0.238081f);
  _288 = saturate(saturate(mad(-0.07367f, _275, mad(-0.53108f, _274, (_273 * 1.60475f)))));  // [sem: expr_sat]
  _289 = saturate(saturate(mad(-0.00605f, _275, mad(1.10813f, _274, (_273 * -0.10208f)))));  // [sem: expr_sat]
  _290 = saturate(saturate(mad(1.07602f, _275, mad(-0.07276f, _274, (_273 * -0.00327f)))));  // [sem: expr_sat]
  _292 = _localToneMappingParams.x;
  _293 = _292 * _171;
  _294 = _292 * _172;
  _295 = _292 * _173;
  _329 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_293 * 1.70505f) - (_294 * 0.62179f)) - (_295 * 0.08326f)))) + _202))) * _206);
  _330 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_294 * 1.1408f) - (_293 * 0.13026f)) - (_295 * 0.01055f)))) + _203))) * _207);
  _331 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_293 * -0.024f) - (_294 * 0.12897f)) + (_295 * 1.15297f)))) + _204))) * _208);
  _332 = dot(float3(_329, _330, _331), float3(0.212671f, 0.71516f, 0.072169f));
  _339 = ((_329 - _332) * _230) + _332;
  _342 = (lerp(_332, _330, _230)) * 1.6666666f;  // [sem: blended]
  _343 = (lerp(_332, _331, _230)) * 1.6666666f;  // [sem: blended]
  _346 = mad(0.04823f, _343, mad(0.35458f, _342, (_339 * 0.9953167f)));
  _349 = mad(0.01566f, _343, mad(0.90834f, _342, (_339 * 0.12666667f)));
  _352 = mad(0.83777f, _343, mad(0.13383f, _342, (_339 * 0.047333334f)));
  _374 = (((_346 + 0.0245786f) * _346) + -9.0537e-05f) / ((((_346 * 0.983729f) + 0.432951f) * _346) + 0.238081f);
  _375 = (((_349 + 0.0245786f) * _349) + -9.0537e-05f) / ((((_349 * 0.983729f) + 0.432951f) * _349) + 0.238081f);
  _376 = (((_352 + 0.0245786f) * _352) + -9.0537e-05f) / ((((_352 * 0.983729f) + 0.432951f) * _352) + 0.238081f);
  _395 = dot(float3(saturate(saturate(saturate(mad(-0.07367f, _376, mad(-0.53108f, _375, (_374 * 1.60475f)))))), saturate(saturate(saturate(mad(-0.00605f, _376, mad(1.10813f, _375, (_374 * -0.10208f)))))), saturate(saturate(saturate(mad(1.07602f, _376, mad(-0.07276f, _375, (_374 * -0.00327f))))))), float3(0.1f, 0.7f, 0.2f));
  _399 = dot(float3(saturate(_288), saturate(_289), saturate(_290)), float3(0.1f, 0.7f, 0.2f));
  _400 = _localToneMappingParams.y;
  _401 = _400 * _171;
  _402 = _400 * _172;
  _403 = _400 * _173;
  _437 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_401 * 1.70505f) - (_402 * 0.62179f)) - (_403 * 0.08326f)))) + _202))) * _206);
  _438 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_402 * 1.1408f) - (_401 * 0.13026f)) - (_403 * 0.01055f)))) + _203))) * _207);
  _439 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_401 * -0.024f) - (_402 * 0.12897f)) + (_403 * 1.15297f)))) + _204))) * _208);
  _440 = dot(float3(_437, _438, _439), float3(0.212671f, 0.71516f, 0.072169f));
  _447 = ((_437 - _440) * _230) + _440;
  _450 = (lerp(_440, _438, _230)) * 1.6666666f;  // [sem: blended]
  _451 = (lerp(_440, _439, _230)) * 1.6666666f;  // [sem: blended]
  _454 = mad(0.04823f, _451, mad(0.35458f, _450, (_447 * 0.9953167f)));
  _457 = mad(0.01566f, _451, mad(0.90834f, _450, (_447 * 0.12666667f)));
  _460 = mad(0.83777f, _451, mad(0.13383f, _450, (_447 * 0.047333334f)));
  _482 = (((_454 + 0.0245786f) * _454) + -9.0537e-05f) / ((((_454 * 0.983729f) + 0.432951f) * _454) + 0.238081f);
  _483 = (((_457 + 0.0245786f) * _457) + -9.0537e-05f) / ((((_457 * 0.983729f) + 0.432951f) * _457) + 0.238081f);
  _484 = (((_460 + 0.0245786f) * _460) + -9.0537e-05f) / ((((_460 * 0.983729f) + 0.432951f) * _460) + 0.238081f);
  _503 = dot(float3(saturate(saturate(saturate(mad(-0.07367f, _484, mad(-0.53108f, _483, (_482 * 1.60475f)))))), saturate(saturate(saturate(mad(-0.00605f, _484, mad(1.10813f, _483, (_482 * -0.10208f)))))), saturate(saturate(saturate(mad(1.07602f, _484, mad(-0.07276f, _483, (_482 * -0.00327f))))))), float3(0.1f, 0.7f, 0.2f));
  _504 = _395 + -0.5f;
  _505 = _399 + -0.5f;
  _506 = _503 + -0.5f;
  _507 = _localToneMappingParams.z;
  _508 = _507 * -0.7213475f;
  _515 = exp2((_504 * _504) * _508);
  _516 = exp2((_505 * _505) * _508);
  _517 = exp2((_506 * _506) * _508);
  _519 = dot(float3(_515, _516, _517), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _531 = dot(float3(max(_288, 0.0f), max(_289, 0.0f), max(_290, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _533 = max(dot(float3(((_515 / _519) * _395), ((_516 / _519) * _399), ((_517 / _519) * _503)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _531;
  if (!(_531 > 0.007f)) {
    _542 = ((((_531 * _531) * 20408.16f) * (_533 + -1.0f)) + 1.0f);
  } else {
    _542 = _533;
  }
  _543 = _542 * _171;
  _544 = _542 * _172;
  _545 = _542 * _173;
  _579 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_543 * 1.70505f) - (_544 * 0.62179f)) - (_545 * 0.08326f)))) + _202))) * _206);
  _580 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_544 * 1.1408f) - (_543 * 0.13026f)) - (_545 * 0.01055f)))) + _203))) * _207);
  _581 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_543 * -0.024f) - (_544 * 0.12897f)) + (_545 * 1.15297f)))) + _204))) * _208);
  _582 = dot(float3(_579, _580, _581), float3(0.212671f, 0.71516f, 0.072169f));
  _589 = ((_579 - _582) * _230) + _582;
  _592 = (lerp(_582, _580, _230)) * 1.6666666f;  // [sem: blended]
  _593 = (lerp(_582, _581, _230)) * 1.6666666f;  // [sem: blended]
  _596 = mad(0.04823f, _593, mad(0.35458f, _592, (_589 * 0.9953167f)));
  _599 = mad(0.01566f, _593, mad(0.90834f, _592, (_589 * 0.12666667f)));
  _602 = mad(0.83777f, _593, mad(0.13383f, _592, (_589 * 0.047333334f)));
  _624 = (((_596 + 0.0245786f) * _596) + -9.0537e-05f) / ((((_596 * 0.983729f) + 0.432951f) * _596) + 0.238081f);
  _625 = (((_599 + 0.0245786f) * _599) + -9.0537e-05f) / ((((_599 * 0.983729f) + 0.432951f) * _599) + 0.238081f);
  _626 = (((_602 + 0.0245786f) * _602) + -9.0537e-05f) / ((((_602 * 0.983729f) + 0.432951f) * _602) + 0.238081f);
  _642 = max(saturate(saturate(mad(-0.07367f, _626, mad(-0.53108f, _625, (_624 * 1.60475f))))), 0.0f);
  _643 = max(saturate(saturate(mad(-0.00605f, _626, mad(1.10813f, _625, (_624 * -0.10208f))))), 0.0f);
  _644 = max(saturate(saturate(mad(1.07602f, _626, mad(-0.07276f, _625, (_624 * -0.00327f))))), 0.0f);
  _647 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_101, _102));  // [sem: _3__36__0__0__g_depth_sample]
  if (!or((_647.x < 1e-07f), (_647.x == 1.0f))) {
    _653 = _postProcessParams.z;
    _655 = select((_653 >= 1.0f), 1.0f, 0.25f);
    _670 = exp2(log2(max(0.0f, _202)) * _206);
    _671 = exp2(log2(max(0.0f, _203)) * _207);
    _672 = exp2(log2(max(0.0f, _204)) * _208);
    _673 = dot(float3(_670, _671, _672), float3(0.212671f, 0.71516f, 0.072169f));
    _680 = ((_670 - _673) * _230) + _673;
    _683 = (lerp(_673, _671, _230)) * 1.6666666f;  // [sem: blended]
    _684 = (lerp(_673, _672, _230)) * 1.6666666f;  // [sem: blended]
    _687 = mad(0.04823f, _684, mad(0.35458f, _683, (_680 * 0.9953167f)));
    _690 = mad(0.01566f, _684, mad(0.90834f, _683, (_680 * 0.12666667f)));
    _693 = mad(0.83777f, _684, mad(0.13383f, _683, (_680 * 0.047333334f)));
    _715 = (((_687 + 0.0245786f) * _687) + -9.0537e-05f) / ((((_687 * 0.983729f) + 0.432951f) * _687) + 0.238081f);
    _716 = (((_690 + 0.0245786f) * _690) + -9.0537e-05f) / ((((_690 * 0.983729f) + 0.432951f) * _690) + 0.238081f);
    _717 = (((_693 + 0.0245786f) * _693) + -9.0537e-05f) / ((((_693 * 0.983729f) + 0.432951f) * _693) + 0.238081f);
    _731 = saturate(saturate(mad(-0.00605f, _717, mad(1.10813f, _716, (_715 * -0.10208f)))));  // [sem: expr_sat]
    _740 = max(max(_643, _731), max(max(_731, _731), _731));
    _747 = sqrt(saturate(min(min(min(_643, _731), min(min(_731, _731), _731)), (1.0f - _740)) * (1.0f / _740))) * (-1.0f / (((1.0f - _655) * 8.0f) + (_655 * 5.0f)));
    _750 = 1.0f / ((_747 * 4.0f) + 1.0f);
    // [sem: expr_sat]
    _767 = saturate((((saturate(saturate(mad(-0.07367f, _717, mad(-0.53108f, _716, (_715 * 1.60475f))))) * 4.0f) * _747) + _642) * _750);
    _768 = saturate((((_731 * 4.0f) * _747) + _643) * _750);  // [sem: expr_sat]
    // [sem: expr_sat]
    _769 = saturate((((saturate(saturate(mad(1.07602f, _717, mad(-0.07276f, _716, (_715 * -0.00327f))))) * 4.0f) * _747) + _644) * _750);
  } else {
    _767 = _642;  // [sem: expr_sat]
    _768 = _643;  // [sem: expr_sat]
    _769 = _644;  // [sem: expr_sat]
  }
  _774 = _etcParams.w;
  _776 = 1.0f - abs(_774);
  _780 = saturate(_774);  // [sem: _774_sat]
  _781 = (_776 * saturate(_767)) + _780;
  _782 = (_776 * saturate(_768)) + _780;
  _783 = (_776 * saturate(_769)) + _780;
  _785 = _colorGradingParams.w;
  if (_785 > 0.0f) {
    _788 = saturate(_785);  // [sem: _785_sat]
    _805 = (((max(0.0f, (1.0f - _781)) - _781) * _788) + _781);
    _806 = (((max(0.0f, (1.0f - _782)) - _782) * _788) + _782);
    _807 = (((max(0.0f, (1.0f - _783)) - _783) * _788) + _783);
  } else {
    _805 = _781;
    _806 = _782;
    _807 = _783;
  }
  _808 = _userImageAdjust.x;
  _809 = _userImageAdjust.y;
  _813 = _809 + 1.0f;
  _817 = _808 + 0.5f;
  _818 = ((_805 + -0.5f) * _813) + _817;
  _819 = ((_806 + -0.5f) * _813) + _817;
  _820 = ((_807 + -0.5f) * _813) + _817;
  _822 = _colorBlind0.x;
  _823 = _colorBlind0.y;
  _824 = _colorBlind0.z;
  _826 = _colorBlind1.x;
  _827 = _colorBlind1.y;
  _828 = _colorBlind1.z;
  _830 = _colorBlind2.x;
  _831 = _colorBlind2.y;
  _832 = _colorBlind2.z;
  _845 = _userImageAdjust.w;
  _850 = 2.2f / ((min(max(_845, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _861 = (TEXCOORD.x * 2.0f) + -1.0f;
  _862 = TEXCOORD.y * 2.0f;
  _863 = 1.0f - _862;
  _865 = _projToPrevProj[0].x;
  _866 = _projToPrevProj[1].x;
  _867 = _projToPrevProj[3].x;
  _869 = _projToPrevProj[0].y;
  _870 = _projToPrevProj[1].y;
  _871 = _projToPrevProj[3].y;
  _873 = _projToPrevProj[0].z;
  _874 = _projToPrevProj[1].z;
  _875 = _projToPrevProj[3].z;
  _877 = _projToPrevProj[0].w;
  _878 = _projToPrevProj[1].w;
  _879 = _projToPrevProj[3].w;
  _891 = mad(_875, 1e-07f, mad(_871, _863, (_867 * _861))) + _879;
  _894 = ((mad(_873, 1e-07f, mad(_869, _863, (_865 * _861))) + _877) / _891) - _861;
  _895 = ((mad(_874, 1e-07f, mad(_870, _863, (_866 * _861))) + _878) / _891) - _863;
  _896 = _postProcessParams.x;
  _897 = _localToneMappingParams.w;
  if (_897 > 0.0f) {
    _908 = saturate(1.0f - (sqrt((_895 * _895) + (_894 * _894)) * 2.0f));  // [sem: expr_sat]
  } else {
    _908 = 1.0f;  // [sem: expr_sat]
  }
  _911 = abs(_861);
  _912 = abs(_862 + -1.0f);
  _916 = saturate(1.0f - ((_908 * _896) * dot(float2(_911, _912), float2(_911, _912))));  // [sem: expr_sat]
  _921 = _viewDir.w;
  if (!(SV_Position.y < _921)) {
    _925 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_925 - _921))) {
      _930 = (_916 * exp2(log2(saturate(mad(_824, _820, mad(_823, _819, (_822 * _818))))) * _850));
      _931 = (_916 * exp2(log2(saturate(mad(_828, _820, mad(_827, _819, (_826 * _818))))) * _850));
      _932 = (_916 * exp2(log2(saturate(mad(_832, _820, mad(_831, _819, (_830 * _818))))) * _850));
    } else {
      _930 = 0.0f;
      _931 = 0.0f;
      _932 = 0.0f;
    }
  } else {
    _930 = 0.0f;
    _931 = 0.0f;
    _932 = 0.0f;
  }
  SV_Target.x = _930;
  SV_Target.y = _931;
  SV_Target.z = _932;
  SV_Target.w = _106;
  return SV_Target;
}
