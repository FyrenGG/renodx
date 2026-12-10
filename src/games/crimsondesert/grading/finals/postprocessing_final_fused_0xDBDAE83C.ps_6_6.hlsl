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
  float _673;
  float _983;
  float _984;
  float _985;
  float _1021;
  float _1022;
  float _1023;
  float _1125;
  float _1147;
  float _1148;
  float _1149;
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
  float _176;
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
  float _242;
  float _243;
  float _245;
  float _246;
  float _247;
  float _248;
  float _251;
  float _255;
  float _259;
  float _260;
  float _261;
  float _262;
  float _263;
  float _264;
  float _272;
  float _274;
  float _276;
  float _280;
  float _284;
  float _285;
  float _286;
  float _305;
  float _307;
  float _309;
  float _311;
  float _345;
  float _346;
  float _347;
  float _349;
  float _350;
  float _351;
  float _352;
  float _386;
  float _387;
  float _388;
  float _389;
  float _396;
  float _397;
  float _398;
  float _399;
  float _400;
  float _401;
  float _402;
  float _403;
  float _404;
  float _412;
  float _414;
  float _416;
  float _423;
  float _424;
  float _425;
  float _444;
  float _446;
  float _448;
  float _489;
  float _493;
  float _494;
  float _495;
  float _496;
  float _497;
  float _531;
  float _532;
  float _533;
  float _534;
  float _541;
  float _542;
  float _543;
  float _544;
  float _545;
  float _546;
  float _547;
  float _548;
  float _549;
  float _557;
  float _559;
  float _561;
  float _568;
  float _569;
  float _570;
  float _589;
  float _591;
  float _593;
  float _634;
  float _635;
  float _636;
  float _637;
  float _638;
  float _639;
  float _646;
  float _647;
  float _648;
  float _650;
  float _662;
  float _664;
  float _674;
  float _675;
  float _676;
  float _678;
  float _679;
  float _702;
  float _703;
  float _704;
  float _720;
  float _721;
  float _722;
  float _723;
  float _730;
  float _731;
  float _732;
  float _733;
  float _734;
  float _735;
  float _736;
  float _737;
  float _738;
  float _746;
  float _748;
  float _750;
  float _757;
  float _758;
  float _759;
  float _778;
  float _780;
  float _782;
  float _820;
  float _821;
  float _822;
  float _825;
  float _832;
  float _834;
  float _849;
  float _850;
  float _851;
  float _852;
  float _859;
  float _860;
  float _861;
  float _862;
  float _863;
  float _864;
  float _865;
  float _866;
  float _867;
  float _875;
  float _877;
  float _879;
  float _886;
  float _887;
  float _888;
  float _907;
  float _909;
  float _911;
  float _947;
  float _956;
  float _963;
  float _966;
  float _990;
  float _992;
  float _996;
  float _997;
  float _998;
  float _999;
  float _1001;
  float _1004;
  float _1024;
  float _1025;
  float _1029;
  float _1033;
  float _1034;
  float _1035;
  float _1036;
  float _1038;
  float _1039;
  float _1040;
  float _1042;
  float _1043;
  float _1044;
  float _1046;
  float _1047;
  float _1048;
  float _1061;
  float _1066;
  float _1077;
  float _1078;
  float _1079;
  float _1081;
  float _1082;
  float _1083;
  float _1085;
  float _1086;
  float _1087;
  float _1089;
  float _1090;
  float _1091;
  float _1093;
  float _1094;
  float _1095;
  float _1107;
  float _1110;
  float _1111;
  float _1113;
  float _1114;
  float _1128;
  float _1129;
  float _1133;
  float _1138;
  float _1142;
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
  _176 = _175 * 0.65f;
  _178 = _userImageAdjust.z;
  _179 = _176 * _178;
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
  _242 = _toneMapParams1.y;
  _243 = _toneMapParams1.x;
  _245 = _toneMapParams0.w;
  _246 = _toneMapParams0.z;
  _247 = _toneMapParams0.y;
  _248 = _toneMapParams0.x;
  _251 = ((_248 - _246) * _245) / _247;
  _255 = (_248 - _246) - (_251 * _247);
  _259 = _238 / _246;
  _260 = _239 / _246;
  _261 = _240 / _246;
  _262 = saturate(_259);  // [sem: _259_sat]
  _263 = saturate(_260);  // [sem: _260_sat]
  _264 = saturate(_261);  // [sem: _261_sat]
  _272 = (_262 * _262) * (3.0f - (_262 * 2.0f));
  _274 = (_263 * _263) * (3.0f - (_263 * 2.0f));
  _276 = (_264 * _264) * (3.0f - (_264 * 2.0f));
  _280 = _251 + _246;
  _284 = select((_238 < _280), 0.0f, 1.0f);
  _285 = select((_239 < _280), 0.0f, 1.0f);
  _286 = select((_240 < _280), 0.0f, 1.0f);
  _305 = _238 - _246;
  _307 = _239 - _246;
  _309 = _240 - _246;
  _311 = ((-0.0f - ((_248 * _247) / _255)) / _248) * 1.442695f;
  // [sem: expr_sat]
  _345 = saturate((((((pow(_259, _243)) * _246) + _242) * (1.0f - _272)) + ((_272 - _284) * ((_305 * _247) + _246))) + ((_248 - (exp2(_311 * (_305 - _251)) * _255)) * _284));
  // [sem: expr_sat]
  _346 = saturate((((((pow(_260, _243)) * _246) + _242) * (1.0f - _274)) + ((_274 - _285) * ((_307 * _247) + _246))) + ((_248 - (exp2(_311 * (_307 - _251)) * _255)) * _285));
  // [sem: expr_sat]
  _347 = saturate((((((pow(_261, _243)) * _246) + _242) * (1.0f - _276)) + ((_276 - _286) * ((_309 * _247) + _246))) + ((_248 - (exp2(_311 * (_309 - _251)) * _255)) * _286));
  _349 = _localToneMappingParams.x;
  _350 = _349 * _171;
  _351 = _349 * _172;
  _352 = _349 * _173;
  _386 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_350 * 1.70505f) - (_351 * 0.62179f)) - (_352 * 0.08326f)))) + _202))) * _206);
  _387 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_351 * 1.1408f) - (_350 * 0.13026f)) - (_352 * 0.01055f)))) + _203))) * _207);
  _388 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_350 * -0.024f) - (_351 * 0.12897f)) + (_352 * 1.15297f)))) + _204))) * _208);
  _389 = dot(float3(_386, _387, _388), float3(0.212671f, 0.71516f, 0.072169f));
  _396 = ((_386 - _389) * _230) + _389;
  _397 = ((_387 - _389) * _230) + _389;
  _398 = ((_388 - _389) * _230) + _389;
  _399 = _396 / _246;
  _400 = _397 / _246;
  _401 = _398 / _246;
  _402 = saturate(_399);  // [sem: _399_sat]
  _403 = saturate(_400);  // [sem: _400_sat]
  _404 = saturate(_401);  // [sem: _401_sat]
  _412 = (_402 * _402) * (3.0f - (_402 * 2.0f));
  _414 = (_403 * _403) * (3.0f - (_403 * 2.0f));
  _416 = (_404 * _404) * (3.0f - (_404 * 2.0f));
  _423 = select((_396 < _280), 0.0f, 1.0f);
  _424 = select((_397 < _280), 0.0f, 1.0f);
  _425 = select((_398 < _280), 0.0f, 1.0f);
  _444 = _396 - _246;
  _446 = _397 - _246;
  _448 = _398 - _246;
  _489 = dot(float3(saturate(saturate((((((pow(_399, _243)) * _246) + _242) * (1.0f - _412)) + ((_412 - _423) * ((_444 * _247) + _246))) + ((_248 - (exp2(_311 * (_444 - _251)) * _255)) * _423))), saturate(saturate((((((pow(_400, _243)) * _246) + _242) * (1.0f - _414)) + ((_414 - _424) * ((_446 * _247) + _246))) + ((_248 - (exp2(_311 * (_446 - _251)) * _255)) * _424))), saturate(saturate((((((pow(_401, _243)) * _246) + _242) * (1.0f - _416)) + ((_416 - _425) * ((_448 * _247) + _246))) + ((_248 - (exp2(_311 * (_448 - _251)) * _255)) * _425)))), float3(0.1f, 0.7f, 0.2f));
  _493 = dot(float3(saturate(_345), saturate(_346), saturate(_347)), float3(0.1f, 0.7f, 0.2f));
  _494 = _localToneMappingParams.y;
  _495 = _494 * _171;
  _496 = _494 * _172;
  _497 = _494 * _173;
  _531 = exp2(log2(max(0.0f, ((_209 * max(0.0f, (((_495 * 1.70505f) - (_496 * 0.62179f)) - (_497 * 0.08326f)))) + _202))) * _206);
  _532 = exp2(log2(max(0.0f, ((_211 * max(0.0f, (((_496 * 1.1408f) - (_495 * 0.13026f)) - (_497 * 0.01055f)))) + _203))) * _207);
  _533 = exp2(log2(max(0.0f, ((_213 * max(0.0f, (((_495 * -0.024f) - (_496 * 0.12897f)) + (_497 * 1.15297f)))) + _204))) * _208);
  _534 = dot(float3(_531, _532, _533), float3(0.212671f, 0.71516f, 0.072169f));
  _541 = ((_531 - _534) * _230) + _534;
  _542 = ((_532 - _534) * _230) + _534;
  _543 = ((_533 - _534) * _230) + _534;
  _544 = _541 / _246;
  _545 = _542 / _246;
  _546 = _543 / _246;
  _547 = saturate(_544);  // [sem: _544_sat]
  _548 = saturate(_545);  // [sem: _545_sat]
  _549 = saturate(_546);  // [sem: _546_sat]
  _557 = (_547 * _547) * (3.0f - (_547 * 2.0f));
  _559 = (_548 * _548) * (3.0f - (_548 * 2.0f));
  _561 = (_549 * _549) * (3.0f - (_549 * 2.0f));
  _568 = select((_541 < _280), 0.0f, 1.0f);
  _569 = select((_542 < _280), 0.0f, 1.0f);
  _570 = select((_543 < _280), 0.0f, 1.0f);
  _589 = _541 - _246;
  _591 = _542 - _246;
  _593 = _543 - _246;
  _634 = dot(float3(saturate(saturate((((((pow(_544, _243)) * _246) + _242) * (1.0f - _557)) + ((_557 - _568) * ((_589 * _247) + _246))) + ((_248 - (exp2(_311 * (_589 - _251)) * _255)) * _568))), saturate(saturate((((((pow(_545, _243)) * _246) + _242) * (1.0f - _559)) + ((_559 - _569) * ((_591 * _247) + _246))) + ((_248 - (exp2(_311 * (_591 - _251)) * _255)) * _569))), saturate(saturate((((((pow(_546, _243)) * _246) + _242) * (1.0f - _561)) + ((_561 - _570) * ((_593 * _247) + _246))) + ((_248 - (exp2(_311 * (_593 - _251)) * _255)) * _570)))), float3(0.1f, 0.7f, 0.2f));
  _635 = _489 + -0.5f;
  _636 = _493 + -0.5f;
  _637 = _634 + -0.5f;
  _638 = _localToneMappingParams.z;
  _639 = _638 * -0.7213475f;
  _646 = exp2((_635 * _635) * _639);
  _647 = exp2((_636 * _636) * _639);
  _648 = exp2((_637 * _637) * _639);
  _650 = dot(float3(_646, _647, _648), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _662 = dot(float3(max(_345, 0.0f), max(_346, 0.0f), max(_347, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _664 = max(dot(float3(((_646 / _650) * _489), ((_647 / _650) * _493), ((_648 / _650) * _634)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _662;
  if (!(_662 > 0.007f)) {
    _673 = ((((_662 * _662) * 20408.16f) * (_664 + -1.0f)) + 1.0f);
  } else {
    _673 = _664;
  }
  _674 = _673 * _171;
  _675 = _673 * _172;
  _676 = _673 * _173;
  _678 = _userImageAdjust.z;
  _679 = _678 * _176;
  _702 = _slopeParams.x;
  _703 = _slopeParams.y;
  _704 = _slopeParams.z;
  _720 = exp2(log2(max(0.0f, (((_679 * max(0.0f, (((_674 * 1.70505f) - (_675 * 0.62179f)) - (_676 * 0.08326f)))) * _702) + _202))) * _206);
  _721 = exp2(log2(max(0.0f, (((max(0.0f, (((_675 * 1.1408f) - (_674 * 0.13026f)) - (_676 * 0.01055f))) * _679) * _703) + _203))) * _207);
  _722 = exp2(log2(max(0.0f, (((max(0.0f, (((_674 * -0.024f) - (_675 * 0.12897f)) + (_676 * 1.15297f))) * _679) * _704) + _204))) * _208);
  _723 = dot(float3(_720, _721, _722), float3(0.212671f, 0.71516f, 0.072169f));
  _730 = ((_720 - _723) * _230) + _723;
  _731 = ((_721 - _723) * _230) + _723;
  _732 = ((_722 - _723) * _230) + _723;
  _733 = _730 / _246;
  _734 = _731 / _246;
  _735 = _732 / _246;
  _736 = saturate(_733);  // [sem: _733_sat]
  _737 = saturate(_734);  // [sem: _734_sat]
  _738 = saturate(_735);  // [sem: _735_sat]
  _746 = (_736 * _736) * (3.0f - (_736 * 2.0f));
  _748 = (_737 * _737) * (3.0f - (_737 * 2.0f));
  _750 = (_738 * _738) * (3.0f - (_738 * 2.0f));
  _757 = select((_730 < _280), 0.0f, 1.0f);
  _758 = select((_731 < _280), 0.0f, 1.0f);
  _759 = select((_732 < _280), 0.0f, 1.0f);
  _778 = _730 - _246;
  _780 = _731 - _246;
  _782 = _732 - _246;
  _820 = max(saturate((((((pow(_733, _243)) * _246) + _242) * (1.0f - _746)) + ((_746 - _757) * ((_778 * _247) + _246))) + ((_248 - (exp2(_311 * (_778 - _251)) * _255)) * _757)), 0.0f);
  _821 = max(saturate((((((pow(_734, _243)) * _246) + _242) * (1.0f - _748)) + ((_748 - _758) * ((_780 * _247) + _246))) + ((_248 - (exp2(_311 * (_780 - _251)) * _255)) * _758)), 0.0f);
  _822 = max(saturate((((((pow(_735, _243)) * _246) + _242) * (1.0f - _750)) + ((_750 - _759) * ((_782 * _247) + _246))) + ((_248 - (exp2(_311 * (_782 - _251)) * _255)) * _759)), 0.0f);
  _825 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_101, _102));  // [sem: _3__36__0__0__g_depth_sample]
  if (!or((_825.x < 1e-07f), (_825.x == 1.0f))) {
    _832 = _postProcessParams.z;
    _834 = select((_832 >= 1.0f), 1.0f, 0.25f);
    _849 = exp2(log2(max(0.0f, _202)) * _206);
    _850 = exp2(log2(max(0.0f, _203)) * _207);
    _851 = exp2(log2(max(0.0f, _204)) * _208);
    _852 = dot(float3(_849, _850, _851), float3(0.212671f, 0.71516f, 0.072169f));
    _859 = ((_849 - _852) * _230) + _852;
    _860 = ((_850 - _852) * _230) + _852;
    _861 = ((_851 - _852) * _230) + _852;
    _862 = _859 / _246;
    _863 = _860 / _246;
    _864 = _861 / _246;
    _865 = saturate(_862);  // [sem: _862_sat]
    _866 = saturate(_863);  // [sem: _863_sat]
    _867 = saturate(_864);  // [sem: _864_sat]
    _875 = (_865 * _865) * (3.0f - (_865 * 2.0f));
    _877 = (_866 * _866) * (3.0f - (_866 * 2.0f));
    _879 = (_867 * _867) * (3.0f - (_867 * 2.0f));
    _886 = select((_859 < _280), 0.0f, 1.0f);
    _887 = select((_860 < _280), 0.0f, 1.0f);
    _888 = select((_861 < _280), 0.0f, 1.0f);
    _907 = _859 - _246;
    _909 = _860 - _246;
    _911 = _861 - _246;
    // [sem: expr_sat]
    _947 = saturate((((((pow(_863, _243)) * _246) + _242) * (1.0f - _877)) + ((_877 - _887) * ((_909 * _247) + _246))) + ((_248 - (exp2(_311 * (_909 - _251)) * _255)) * _887));
    _956 = max(max(_821, _947), max(max(_947, _947), _947));
    _963 = sqrt(saturate(min(min(min(_821, _947), min(min(_947, _947), _947)), (1.0f - _956)) * (1.0f / _956))) * (-1.0f / (((1.0f - _834) * 8.0f) + (_834 * 5.0f)));
    _966 = 1.0f / ((_963 * 4.0f) + 1.0f);
    // [sem: expr_sat]
    _983 = saturate((((saturate((((((pow(_862, _243)) * _246) + _242) * (1.0f - _875)) + ((_875 - _886) * ((_907 * _247) + _246))) + ((_248 - (exp2(_311 * (_907 - _251)) * _255)) * _886)) * 4.0f) * _963) + _820) * _966);
    _984 = saturate((((_947 * 4.0f) * _963) + _821) * _966);  // [sem: expr_sat]
    // [sem: expr_sat]
    _985 = saturate((((saturate((((((pow(_864, _243)) * _246) + _242) * (1.0f - _879)) + ((_879 - _888) * ((_911 * _247) + _246))) + ((_248 - (exp2(_311 * (_911 - _251)) * _255)) * _888)) * 4.0f) * _963) + _822) * _966);
  } else {
    _983 = _820;  // [sem: expr_sat]
    _984 = _821;  // [sem: expr_sat]
    _985 = _822;  // [sem: expr_sat]
  }
  _990 = _etcParams.w;
  _992 = 1.0f - abs(_990);
  _996 = saturate(_990);  // [sem: _990_sat]
  _997 = (_992 * saturate(_983)) + _996;
  _998 = (_992 * saturate(_984)) + _996;
  _999 = (_992 * saturate(_985)) + _996;
  _1001 = _colorGradingParams.w;
  if (_1001 > 0.0f) {
    _1004 = saturate(_1001);  // [sem: _1001_sat]
    _1021 = (((max(0.0f, (1.0f - _997)) - _997) * _1004) + _997);
    _1022 = (((max(0.0f, (1.0f - _998)) - _998) * _1004) + _998);
    _1023 = (((max(0.0f, (1.0f - _999)) - _999) * _1004) + _999);
  } else {
    _1021 = _997;
    _1022 = _998;
    _1023 = _999;
  }
  _1024 = _userImageAdjust.x;
  _1025 = _userImageAdjust.y;
  _1029 = _1025 + 1.0f;
  _1033 = _1024 + 0.5f;
  _1034 = ((_1021 + -0.5f) * _1029) + _1033;
  _1035 = ((_1022 + -0.5f) * _1029) + _1033;
  _1036 = ((_1023 + -0.5f) * _1029) + _1033;
  _1038 = _colorBlind0.x;
  _1039 = _colorBlind0.y;
  _1040 = _colorBlind0.z;
  _1042 = _colorBlind1.x;
  _1043 = _colorBlind1.y;
  _1044 = _colorBlind1.z;
  _1046 = _colorBlind2.x;
  _1047 = _colorBlind2.y;
  _1048 = _colorBlind2.z;
  _1061 = _userImageAdjust.w;
  _1066 = 2.2f / ((min(max(_1061, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _1077 = (TEXCOORD.x * 2.0f) + -1.0f;
  _1078 = TEXCOORD.y * 2.0f;
  _1079 = 1.0f - _1078;
  _1081 = _projToPrevProj[0].x;
  _1082 = _projToPrevProj[1].x;
  _1083 = _projToPrevProj[3].x;
  _1085 = _projToPrevProj[0].y;
  _1086 = _projToPrevProj[1].y;
  _1087 = _projToPrevProj[3].y;
  _1089 = _projToPrevProj[0].z;
  _1090 = _projToPrevProj[1].z;
  _1091 = _projToPrevProj[3].z;
  _1093 = _projToPrevProj[0].w;
  _1094 = _projToPrevProj[1].w;
  _1095 = _projToPrevProj[3].w;
  _1107 = mad(_1091, 1e-07f, mad(_1087, _1079, (_1083 * _1077))) + _1095;
  _1110 = ((mad(_1089, 1e-07f, mad(_1085, _1079, (_1081 * _1077))) + _1093) / _1107) - _1077;
  _1111 = ((mad(_1090, 1e-07f, mad(_1086, _1079, (_1082 * _1077))) + _1094) / _1107) - _1079;
  _1113 = _postProcessParams.x;
  _1114 = _localToneMappingParams.w;
  if (_1114 > 0.0f) {
    _1125 = saturate(1.0f - (sqrt((_1111 * _1111) + (_1110 * _1110)) * 2.0f));  // [sem: expr_sat]
  } else {
    _1125 = 1.0f;  // [sem: expr_sat]
  }
  _1128 = abs(_1077);
  _1129 = abs(_1078 + -1.0f);
  _1133 = saturate(1.0f - ((_1125 * _1113) * dot(float2(_1128, _1129), float2(_1128, _1129))));  // [sem: expr_sat]
  _1138 = _viewDir.w;
  if (!(SV_Position.y < _1138)) {
    _1142 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_1142 - _1138))) {
      _1147 = (_1133 * exp2(log2(saturate(mad(_1040, _1036, mad(_1039, _1035, (_1038 * _1034))))) * _1066));
      _1148 = (_1133 * exp2(log2(saturate(mad(_1044, _1036, mad(_1043, _1035, (_1042 * _1034))))) * _1066));
      _1149 = (_1133 * exp2(log2(saturate(mad(_1048, _1036, mad(_1047, _1035, (_1046 * _1034))))) * _1066));
    } else {
      _1147 = 0.0f;
      _1148 = 0.0f;
      _1149 = 0.0f;
    }
  } else {
    _1147 = 0.0f;
    _1148 = 0.0f;
    _1149 = 0.0f;
  }
  SV_Target.x = _1147;
  SV_Target.y = _1148;
  SV_Target.z = _1149;
  SV_Target.w = _106;
  return SV_Target;
}
