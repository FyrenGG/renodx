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
  float _373;
  float _374;
  float _375;
  float _613;
  float _614;
  float _615;
  float _860;
  float _861;
  float _862;
  float _963;
  float _1141;
  float _1142;
  float _1143;
  float _1240;
  float _1241;
  float _1242;
  float _1343;
  float _1365;
  float _1366;
  float _1367;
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
  float _238;
  float _239;
  float _258;
  float _259;
  float _260;
  float _261;
  float _262;
  float _263;
  float _264;
  float _265;
  float _266;
  float _312;
  float _313;
  float _314;
  float _315;
  float _316;
  float _317;
  float _318;
  float _320;
  int _322;
  bool _323;
  float _326;
  float _335;
  float _336;
  float _337;
  float _338;
  float _344;
  float _347;
  float _354;
  float _355;
  float _356;
  float _385;
  float _410;
  float _411;
  float _412;
  float _431;
  float _432;
  float _433;
  float _435;
  float _436;
  float _437;
  float _438;
  float _472;
  float _473;
  float _474;
  float _475;
  float _482;
  float _483;
  float _484;
  float _503;
  float _504;
  float _505;
  float _506;
  float _507;
  float _508;
  float _509;
  float _510;
  float _511;
  float _557;
  float _558;
  float _559;
  float _560;
  float _561;
  float _562;
  float _563;
  float _566;
  float _575;
  float _576;
  float _577;
  float _578;
  float _584;
  float _587;
  float _594;
  float _595;
  float _596;
  float _625;
  float _650;
  float _651;
  float _652;
  float _677;
  float _681;
  float _682;
  float _683;
  float _684;
  float _685;
  float _719;
  float _720;
  float _721;
  float _722;
  float _729;
  float _730;
  float _731;
  float _750;
  float _751;
  float _752;
  float _753;
  float _754;
  float _755;
  float _756;
  float _757;
  float _758;
  float _804;
  float _805;
  float _806;
  float _807;
  float _808;
  float _809;
  float _810;
  float _813;
  float _822;
  float _823;
  float _824;
  float _825;
  float _831;
  float _834;
  float _841;
  float _842;
  float _843;
  float _872;
  float _897;
  float _898;
  float _899;
  float _924;
  float _925;
  float _926;
  float _927;
  float _928;
  float _929;
  float _936;
  float _937;
  float _938;
  float _940;
  float _952;
  float _954;
  float _964;
  float _965;
  float _966;
  float _1000;
  float _1001;
  float _1002;
  float _1003;
  float _1010;
  float _1011;
  float _1012;
  float _1031;
  float _1032;
  float _1033;
  float _1034;
  float _1035;
  float _1036;
  float _1037;
  float _1038;
  float _1039;
  float _1085;
  float _1086;
  float _1087;
  float _1088;
  float _1089;
  float _1090;
  float _1091;
  float _1094;
  float _1103;
  float _1104;
  float _1105;
  float _1106;
  float _1112;
  float _1115;
  float _1122;
  float _1123;
  float _1124;
  float _1153;
  float _1178;
  float _1179;
  float _1180;
  float _1209;
  float _1211;
  float _1215;
  float _1216;
  float _1217;
  float _1218;
  float _1220;
  float _1223;
  float _1243;
  float _1244;
  float _1248;
  float _1252;
  float _1253;
  float _1254;
  float _1255;
  float _1257;
  float _1258;
  float _1259;
  float _1261;
  float _1262;
  float _1263;
  float _1265;
  float _1266;
  float _1267;
  float _1280;
  float _1285;
  float _1296;
  float _1297;
  float _1298;
  float _1300;
  float _1301;
  float _1302;
  float _1304;
  float _1305;
  float _1306;
  float _1308;
  float _1309;
  float _1310;
  float _1312;
  float _1313;
  float _1314;
  float _1326;
  float _1329;
  float _1330;
  float _1331;
  float _1332;
  float _1346;
  float _1347;
  float _1351;
  float _1356;
  float _1360;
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
  _238 = ((_227 - _230) * _229) + _230;
  _239 = ((_228 - _230) * _229) + _230;
  _258 = min(max(log2(mad(_239, 0.079223745f, mad(_238, 0.0784336f, (_237 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
  _259 = min(max(log2(mad(_239, 0.07916613f, mad(_238, 0.87846863f, (_237 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
  _260 = min(max(log2(mad(_239, 0.879143f, mad(_238, 0.0784336f, (_237 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
  _261 = _258 * 0.060606062f;
  _262 = _259 * 0.060606062f;
  _263 = _260 * 0.060606062f;
  _264 = _261 * _261;
  _265 = _262 * _262;
  _266 = _263 * _263;
  _312 = min(0.0f, (-0.0f - (((_258 * 0.0072181816f) + ((_264 * 0.4298f) + (((_264 * _264) * ((31.96f - (_258 * 2.4327273f)) + (_264 * 15.5f))) - ((_258 * 0.41624245f) * _264)))) + -0.00232f)));
  _313 = min(0.0f, (-0.0f - (((_259 * 0.0072181816f) + ((_265 * 0.4298f) + (((_265 * _265) * ((31.96f - (_259 * 2.4327273f)) + (_265 * 15.5f))) - ((_259 * 0.41624245f) * _265)))) + -0.00232f)));
  _314 = min(0.0f, (-0.0f - (((_260 * 0.0072181816f) + ((_266 * 0.4298f) + (((_266 * _266) * ((31.96f - (_260 * 2.4327273f)) + (_266 * 15.5f))) - ((_260 * 0.41624245f) * _266)))) + -0.00232f)));
  _315 = -0.0f - _312;
  _316 = -0.0f - _313;
  _317 = -0.0f - _314;
  _318 = dot(float3(_315, _316, _317), float3(0.2126f, 0.7152f, 0.0722f));
  _320 = _exposure2.x;
  _322 = _nightToneParm;
  _323 = (_322 == 1);
  if (_323) {
    _326 = _time.w;
    _335 = exp2(exp2(log2(abs((_326 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
    _336 = -0.79999995f / _335;
    _337 = -1.2f / _335;
    _338 = 0.20000005f / _335;
    _344 = saturate((_320 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
    _347 = saturate((_320 + -0.1f) * 2.0f);  // [sem: expr_sat]
    _354 = (_336 + 1.4f) + (_347 * (-0.39999998f - _336));
    _355 = (_337 + 1.6f) + (_347 * (-0.6f - _337));
    _356 = (_338 + 0.9f) + (_347 * (0.5f - _338));
    _373 = (lerp(_355, 1.2f, _344));  // [sem: blended]
    _374 = (lerp(_354, 1.0f, _344));  // [sem: blended]
    _375 = (lerp(_356, 1.4f, _344));  // [sem: blended]
  } else {
    _373 = ((saturate((_320 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
    _374 = 1.0f;  // [sem: blended]
    _375 = 1.4f;  // [sem: blended]
  }
  _385 = 1.0f - _373;
  _410 = ((exp2(log2(((saturate((_312 * _312) * _315) * _385) + _373) * _315) * _374) - _318) * _375) + _318;
  _411 = ((exp2(log2(((saturate((_313 * _313) * _316) * _385) + _373) * _316) * _374) - _318) * _375) + _318;
  _412 = ((exp2(log2(((saturate((_314 * _314) * _317) * _385) + _373) * _317) * _374) - _318) * _375) + _318;
  _431 = saturate(exp2(log2(mad(_412, -0.09902974f, mad(_411, -0.09802088f, (_410 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
  _432 = saturate(exp2(log2(mad(_412, -0.098961174f, mad(_411, 1.1519032f, (_410 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
  _433 = saturate(exp2(log2(mad(_412, 1.1510737f, mad(_411, -0.09804345f, (_410 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
  _435 = _localToneMappingParams.x;
  _436 = _435 * _170;
  _437 = _435 * _171;
  _438 = _435 * _172;
  _472 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_436 * 1.70505f) - (_437 * 0.62179f)) - (_438 * 0.08326f)))) + _201))) * _205);
  _473 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_437 * 1.1408f) - (_436 * 0.13026f)) - (_438 * 0.01055f)))) + _202))) * _206);
  _474 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_436 * -0.024f) - (_437 * 0.12897f)) + (_438 * 1.15297f)))) + _203))) * _207);
  _475 = dot(float3(_472, _473, _474), float3(0.212671f, 0.71516f, 0.072169f));
  _482 = ((_472 - _475) * _229) + _475;
  _483 = ((_473 - _475) * _229) + _475;
  _484 = ((_474 - _475) * _229) + _475;
  _503 = min(max(log2(mad(_484, 0.079223745f, mad(_483, 0.0784336f, (_482 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
  _504 = min(max(log2(mad(_484, 0.07916613f, mad(_483, 0.87846863f, (_482 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
  _505 = min(max(log2(mad(_484, 0.879143f, mad(_483, 0.0784336f, (_482 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
  _506 = _503 * 0.060606062f;
  _507 = _504 * 0.060606062f;
  _508 = _505 * 0.060606062f;
  _509 = _506 * _506;
  _510 = _507 * _507;
  _511 = _508 * _508;
  _557 = min(0.0f, (-0.0f - (((_503 * 0.0072181816f) + ((_509 * 0.4298f) + (((_509 * _509) * ((31.96f - (_503 * 2.4327273f)) + (_509 * 15.5f))) - ((_503 * 0.41624245f) * _509)))) + -0.00232f)));
  _558 = min(0.0f, (-0.0f - (((_504 * 0.0072181816f) + ((_510 * 0.4298f) + (((_510 * _510) * ((31.96f - (_504 * 2.4327273f)) + (_510 * 15.5f))) - ((_504 * 0.41624245f) * _510)))) + -0.00232f)));
  _559 = min(0.0f, (-0.0f - (((_505 * 0.0072181816f) + ((_511 * 0.4298f) + (((_511 * _511) * ((31.96f - (_505 * 2.4327273f)) + (_511 * 15.5f))) - ((_505 * 0.41624245f) * _511)))) + -0.00232f)));
  _560 = -0.0f - _557;
  _561 = -0.0f - _558;
  _562 = -0.0f - _559;
  _563 = dot(float3(_560, _561, _562), float3(0.2126f, 0.7152f, 0.0722f));
  if (_323) {
    _566 = _time.w;
    _575 = exp2(exp2(log2(abs((_566 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
    _576 = -0.79999995f / _575;
    _577 = -1.2f / _575;
    _578 = 0.20000005f / _575;
    _584 = saturate((_320 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
    _587 = saturate((_320 + -0.1f) * 2.0f);  // [sem: expr_sat]
    _594 = (_576 + 1.4f) + (_587 * (-0.39999998f - _576));
    _595 = (_577 + 1.6f) + (_587 * (-0.6f - _577));
    _596 = (_578 + 0.9f) + (_587 * (0.5f - _578));
    _613 = (lerp(_595, 1.2f, _584));  // [sem: blended]
    _614 = (lerp(_594, 1.0f, _584));  // [sem: blended]
    _615 = (lerp(_596, 1.4f, _584));  // [sem: blended]
  } else {
    _613 = ((saturate((_320 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
    _614 = 1.0f;  // [sem: blended]
    _615 = 1.4f;  // [sem: blended]
  }
  _625 = 1.0f - _613;
  _650 = ((exp2(log2(((saturate((_557 * _557) * _560) * _625) + _613) * _560) * _614) - _563) * _615) + _563;
  _651 = ((exp2(log2(((saturate((_558 * _558) * _561) * _625) + _613) * _561) * _614) - _563) * _615) + _563;
  _652 = ((exp2(log2(((saturate((_559 * _559) * _562) * _625) + _613) * _562) * _614) - _563) * _615) + _563;
  _677 = dot(float3(saturate(saturate(exp2(log2(mad(_652, -0.09902974f, mad(_651, -0.09802088f, (_650 * 1.196879f)))) * 2.2f))), saturate(saturate(exp2(log2(mad(_652, -0.098961174f, mad(_651, 1.1519032f, (_650 * -0.052896854f)))) * 2.2f))), saturate(saturate(exp2(log2(mad(_652, 1.1510737f, mad(_651, -0.09804345f, (_650 * -0.052971635f)))) * 2.2f)))), float3(0.1f, 0.7f, 0.2f));
  _681 = dot(float3(saturate(_431), saturate(_432), saturate(_433)), float3(0.1f, 0.7f, 0.2f));
  _682 = _localToneMappingParams.y;
  _683 = _682 * _170;
  _684 = _682 * _171;
  _685 = _682 * _172;
  _719 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_683 * 1.70505f) - (_684 * 0.62179f)) - (_685 * 0.08326f)))) + _201))) * _205);
  _720 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_684 * 1.1408f) - (_683 * 0.13026f)) - (_685 * 0.01055f)))) + _202))) * _206);
  _721 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_683 * -0.024f) - (_684 * 0.12897f)) + (_685 * 1.15297f)))) + _203))) * _207);
  _722 = dot(float3(_719, _720, _721), float3(0.212671f, 0.71516f, 0.072169f));
  _729 = ((_719 - _722) * _229) + _722;
  _730 = ((_720 - _722) * _229) + _722;
  _731 = ((_721 - _722) * _229) + _722;
  _750 = min(max(log2(mad(_731, 0.079223745f, mad(_730, 0.0784336f, (_729 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
  _751 = min(max(log2(mad(_731, 0.07916613f, mad(_730, 0.87846863f, (_729 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
  _752 = min(max(log2(mad(_731, 0.879143f, mad(_730, 0.0784336f, (_729 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
  _753 = _750 * 0.060606062f;
  _754 = _751 * 0.060606062f;
  _755 = _752 * 0.060606062f;
  _756 = _753 * _753;
  _757 = _754 * _754;
  _758 = _755 * _755;
  _804 = min(0.0f, (-0.0f - (((_750 * 0.0072181816f) + ((_756 * 0.4298f) + (((_756 * _756) * ((31.96f - (_750 * 2.4327273f)) + (_756 * 15.5f))) - ((_750 * 0.41624245f) * _756)))) + -0.00232f)));
  _805 = min(0.0f, (-0.0f - (((_751 * 0.0072181816f) + ((_757 * 0.4298f) + (((_757 * _757) * ((31.96f - (_751 * 2.4327273f)) + (_757 * 15.5f))) - ((_751 * 0.41624245f) * _757)))) + -0.00232f)));
  _806 = min(0.0f, (-0.0f - (((_752 * 0.0072181816f) + ((_758 * 0.4298f) + (((_758 * _758) * ((31.96f - (_752 * 2.4327273f)) + (_758 * 15.5f))) - ((_752 * 0.41624245f) * _758)))) + -0.00232f)));
  _807 = -0.0f - _804;
  _808 = -0.0f - _805;
  _809 = -0.0f - _806;
  _810 = dot(float3(_807, _808, _809), float3(0.2126f, 0.7152f, 0.0722f));
  if (_323) {
    _813 = _time.w;
    _822 = exp2(exp2(log2(abs((_813 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
    _823 = -0.79999995f / _822;
    _824 = -1.2f / _822;
    _825 = 0.20000005f / _822;
    _831 = saturate((_320 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
    _834 = saturate((_320 + -0.1f) * 2.0f);  // [sem: expr_sat]
    _841 = (_823 + 1.4f) + (_834 * (-0.39999998f - _823));
    _842 = (_824 + 1.6f) + (_834 * (-0.6f - _824));
    _843 = (_825 + 0.9f) + (_834 * (0.5f - _825));
    _860 = (lerp(_842, 1.2f, _831));  // [sem: blended]
    _861 = (lerp(_841, 1.0f, _831));  // [sem: blended]
    _862 = (lerp(_843, 1.4f, _831));  // [sem: blended]
  } else {
    _860 = ((saturate((_320 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
    _861 = 1.0f;  // [sem: blended]
    _862 = 1.4f;  // [sem: blended]
  }
  _872 = 1.0f - _860;
  _897 = ((exp2(log2(((saturate((_804 * _804) * _807) * _872) + _860) * _807) * _861) - _810) * _862) + _810;
  _898 = ((exp2(log2(((saturate((_805 * _805) * _808) * _872) + _860) * _808) * _861) - _810) * _862) + _810;
  _899 = ((exp2(log2(((saturate((_806 * _806) * _809) * _872) + _860) * _809) * _861) - _810) * _862) + _810;
  _924 = dot(float3(saturate(saturate(exp2(log2(mad(_899, -0.09902974f, mad(_898, -0.09802088f, (_897 * 1.196879f)))) * 2.2f))), saturate(saturate(exp2(log2(mad(_899, -0.098961174f, mad(_898, 1.1519032f, (_897 * -0.052896854f)))) * 2.2f))), saturate(saturate(exp2(log2(mad(_899, 1.1510737f, mad(_898, -0.09804345f, (_897 * -0.052971635f)))) * 2.2f)))), float3(0.1f, 0.7f, 0.2f));
  _925 = _677 + -0.5f;
  _926 = _681 + -0.5f;
  _927 = _924 + -0.5f;
  _928 = _localToneMappingParams.z;
  _929 = _928 * -0.7213475f;
  _936 = exp2((_925 * _925) * _929);
  _937 = exp2((_926 * _926) * _929);
  _938 = exp2((_927 * _927) * _929);
  _940 = dot(float3(_936, _937, _938), float3(1.0f, 1.0f, 1.0f)) + 1e-05f;
  _952 = dot(float3(max(_431, 0.0f), max(_432, 0.0f), max(_433, 0.0f)), float3(0.1f, 0.7f, 0.2f)) + 1e-05f;
  _954 = max(dot(float3(((_936 / _940) * _677), ((_937 / _940) * _681), ((_938 / _940) * _924)), float3(1.0f, 1.0f, 1.0f)), 0.0f) / _952;
  if (!(_952 > 0.007f)) {
    _963 = ((((_952 * _952) * 20408.16f) * (_954 + -1.0f)) + 1.0f);
  } else {
    _963 = _954;
  }
  _964 = _963 * _170;
  _965 = _963 * _171;
  _966 = _963 * _172;
  _1000 = exp2(log2(max(0.0f, ((_208 * max(0.0f, (((_964 * 1.70505f) - (_965 * 0.62179f)) - (_966 * 0.08326f)))) + _201))) * _205);
  _1001 = exp2(log2(max(0.0f, ((_210 * max(0.0f, (((_965 * 1.1408f) - (_964 * 0.13026f)) - (_966 * 0.01055f)))) + _202))) * _206);
  _1002 = exp2(log2(max(0.0f, ((_212 * max(0.0f, (((_964 * -0.024f) - (_965 * 0.12897f)) + (_966 * 1.15297f)))) + _203))) * _207);
  _1003 = dot(float3(_1000, _1001, _1002), float3(0.212671f, 0.71516f, 0.072169f));
  _1010 = ((_1000 - _1003) * _229) + _1003;
  _1011 = ((_1001 - _1003) * _229) + _1003;
  _1012 = ((_1002 - _1003) * _229) + _1003;
  _1031 = min(max(log2(mad(_1012, 0.079223745f, mad(_1011, 0.0784336f, (_1010 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
  _1032 = min(max(log2(mad(_1012, 0.07916613f, mad(_1011, 0.87846863f, (_1010 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
  _1033 = min(max(log2(mad(_1012, 0.879143f, mad(_1011, 0.0784336f, (_1010 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
  _1034 = _1031 * 0.060606062f;
  _1035 = _1032 * 0.060606062f;
  _1036 = _1033 * 0.060606062f;
  _1037 = _1034 * _1034;
  _1038 = _1035 * _1035;
  _1039 = _1036 * _1036;
  _1085 = min(0.0f, (-0.0f - (((_1031 * 0.0072181816f) + ((_1037 * 0.4298f) + (((_1037 * _1037) * ((31.96f - (_1031 * 2.4327273f)) + (_1037 * 15.5f))) - ((_1031 * 0.41624245f) * _1037)))) + -0.00232f)));
  _1086 = min(0.0f, (-0.0f - (((_1032 * 0.0072181816f) + ((_1038 * 0.4298f) + (((_1038 * _1038) * ((31.96f - (_1032 * 2.4327273f)) + (_1038 * 15.5f))) - ((_1032 * 0.41624245f) * _1038)))) + -0.00232f)));
  _1087 = min(0.0f, (-0.0f - (((_1033 * 0.0072181816f) + ((_1039 * 0.4298f) + (((_1039 * _1039) * ((31.96f - (_1033 * 2.4327273f)) + (_1039 * 15.5f))) - ((_1033 * 0.41624245f) * _1039)))) + -0.00232f)));
  _1088 = -0.0f - _1085;
  _1089 = -0.0f - _1086;
  _1090 = -0.0f - _1087;
  _1091 = dot(float3(_1088, _1089, _1090), float3(0.2126f, 0.7152f, 0.0722f));
  if (_323) {
    _1094 = _time.w;
    _1103 = exp2(exp2(log2(abs((_1094 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
    _1104 = -0.79999995f / _1103;
    _1105 = -1.2f / _1103;
    _1106 = 0.20000005f / _1103;
    _1112 = saturate((_320 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
    _1115 = saturate((_320 + -0.1f) * 2.0f);  // [sem: expr_sat]
    _1122 = (_1104 + 1.4f) + (_1115 * (-0.39999998f - _1104));
    _1123 = (_1105 + 1.6f) + (_1115 * (-0.6f - _1105));
    _1124 = (_1106 + 0.9f) + (_1115 * (0.5f - _1106));
    _1141 = (lerp(_1124, 1.4f, _1112));  // [sem: blended]
    _1142 = (lerp(_1122, 1.0f, _1112));  // [sem: blended]
    _1143 = (lerp(_1123, 1.2f, _1112));  // [sem: blended]
  } else {
    _1141 = 1.4f;  // [sem: blended]
    _1142 = 1.0f;  // [sem: blended]
    _1143 = ((saturate((_320 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
  }
  _1153 = 1.0f - _1143;
  _1178 = ((exp2(log2(((saturate((_1085 * _1085) * _1088) * _1153) + _1143) * _1088) * _1142) - _1091) * _1141) + _1091;
  _1179 = ((exp2(log2(((saturate((_1086 * _1086) * _1089) * _1153) + _1143) * _1089) * _1142) - _1091) * _1141) + _1091;
  _1180 = ((exp2(log2(((saturate((_1087 * _1087) * _1090) * _1153) + _1143) * _1090) * _1142) - _1091) * _1141) + _1091;
  _1209 = _etcParams.w;
  _1211 = 1.0f - abs(_1209);
  _1215 = saturate(_1209);  // [sem: _1209_sat]
  _1216 = (_1211 * saturate(max(saturate(exp2(log2(mad(_1180, -0.09902974f, mad(_1179, -0.09802088f, (_1178 * 1.196879f)))) * 2.2f)), 0.0f))) + _1215;
  _1217 = (_1211 * saturate(max(saturate(exp2(log2(mad(_1180, -0.098961174f, mad(_1179, 1.1519032f, (_1178 * -0.052896854f)))) * 2.2f)), 0.0f))) + _1215;
  _1218 = (_1211 * saturate(max(saturate(exp2(log2(mad(_1180, 1.1510737f, mad(_1179, -0.09804345f, (_1178 * -0.052971635f)))) * 2.2f)), 0.0f))) + _1215;
  _1220 = _colorGradingParams.w;
  if (_1220 > 0.0f) {
    _1223 = saturate(_1220);  // [sem: _1220_sat]
    _1240 = (((max(0.0f, (1.0f - _1216)) - _1216) * _1223) + _1216);
    _1241 = (((max(0.0f, (1.0f - _1217)) - _1217) * _1223) + _1217);
    _1242 = (((max(0.0f, (1.0f - _1218)) - _1218) * _1223) + _1218);
  } else {
    _1240 = _1216;
    _1241 = _1217;
    _1242 = _1218;
  }
  _1243 = _userImageAdjust.x;
  _1244 = _userImageAdjust.y;
  _1248 = _1244 + 1.0f;
  _1252 = _1243 + 0.5f;
  _1253 = ((_1240 + -0.5f) * _1248) + _1252;
  _1254 = ((_1241 + -0.5f) * _1248) + _1252;
  _1255 = ((_1242 + -0.5f) * _1248) + _1252;
  _1257 = _colorBlind0.x;
  _1258 = _colorBlind0.y;
  _1259 = _colorBlind0.z;
  _1261 = _colorBlind1.x;
  _1262 = _colorBlind1.y;
  _1263 = _colorBlind1.z;
  _1265 = _colorBlind2.x;
  _1266 = _colorBlind2.y;
  _1267 = _colorBlind2.z;
  _1280 = _userImageAdjust.w;
  _1285 = 2.2f / ((min(max(_1280, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _1296 = (TEXCOORD.x * 2.0f) + -1.0f;
  _1297 = TEXCOORD.y * 2.0f;
  _1298 = 1.0f - _1297;
  _1300 = _projToPrevProj[0].x;
  _1301 = _projToPrevProj[1].x;
  _1302 = _projToPrevProj[3].x;
  _1304 = _projToPrevProj[0].y;
  _1305 = _projToPrevProj[1].y;
  _1306 = _projToPrevProj[3].y;
  _1308 = _projToPrevProj[0].z;
  _1309 = _projToPrevProj[1].z;
  _1310 = _projToPrevProj[3].z;
  _1312 = _projToPrevProj[0].w;
  _1313 = _projToPrevProj[1].w;
  _1314 = _projToPrevProj[3].w;
  _1326 = mad(_1310, 1e-07f, mad(_1306, _1298, (_1302 * _1296))) + _1314;
  _1329 = ((mad(_1308, 1e-07f, mad(_1304, _1298, (_1300 * _1296))) + _1312) / _1326) - _1296;
  _1330 = ((mad(_1309, 1e-07f, mad(_1305, _1298, (_1301 * _1296))) + _1313) / _1326) - _1298;
  _1331 = _postProcessParams.x;
  _1332 = _localToneMappingParams.w;
  if (_1332 > 0.0f) {
    _1343 = saturate(1.0f - (sqrt((_1330 * _1330) + (_1329 * _1329)) * 2.0f));  // [sem: expr_sat]
  } else {
    _1343 = 1.0f;  // [sem: expr_sat]
  }
  _1346 = abs(_1296);
  _1347 = abs(_1297 + -1.0f);
  _1351 = saturate(1.0f - ((_1343 * _1331) * dot(float2(_1346, _1347), float2(_1346, _1347))));  // [sem: expr_sat]
  _1356 = _viewDir.w;
  if (!(SV_Position.y < _1356)) {
    _1360 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_1360 - _1356))) {
      _1365 = (_1351 * exp2(log2(saturate(mad(_1259, _1255, mad(_1258, _1254, (_1257 * _1253))))) * _1285));
      _1366 = (_1351 * exp2(log2(saturate(mad(_1263, _1255, mad(_1262, _1254, (_1261 * _1253))))) * _1285));
      _1367 = (_1351 * exp2(log2(saturate(mad(_1267, _1255, mad(_1266, _1254, (_1265 * _1253))))) * _1285));
    } else {
      _1365 = 0.0f;
      _1366 = 0.0f;
      _1367 = 0.0f;
    }
  } else {
    _1365 = 0.0f;
    _1366 = 0.0f;
    _1367 = 0.0f;
  }
  SV_Target.x = _1365;
  SV_Target.y = _1366;
  SV_Target.z = _1367;
  SV_Target.w = _105;
  return SV_Target;
}
