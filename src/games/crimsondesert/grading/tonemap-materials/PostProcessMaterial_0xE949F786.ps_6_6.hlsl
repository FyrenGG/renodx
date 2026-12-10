struct PostProcessZoneStruct {
  float3 _mainPosition;
  float _radius;
  float _ratio;
  float _progress;
  float _edgeSmoothness;
  float _edgeWidth;
  uint _maskColor;
  uint _noiseTex;
};


Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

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

struct BindlessParameters_PostProcessZone {
  PostProcessZoneStruct BindlessParameters_PostProcessZone;
};

typedef BindlessParameters_PostProcessZone BindlessParameters_PostProcessZone_t;
ConstantBuffer<BindlessParameters_PostProcessZone_t> BindlessParameters_PostProcessZone[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _16;
  float4 _19;
  float _26;
  float _27;
  float _47;
  float _48;
  float _49;
  float _50;
  float _52;
  float _53;
  float _54;
  float _55;
  float _57;
  float _58;
  float _59;
  float _60;
  float _62;
  float _63;
  float _64;
  float _65;
  float _67;
  float _68;
  float _69;
  float _70;
  float _86;
  int _90;
  float _97;
  float _98;
  float _99;
  float _100;
  float _101;
  float _102;
  float _103;
  float _105;
  float _106;
  int _109;
  float _116;
  float _117;
  int _118;
  float _125;
  float _126;
  int _129;
  float _136;
  float _137;
  int _145;
  float _152;
  float _153;
  float _194;
  float _398;
  float _399;
  float _400;
  float _493;
  float _494;
  float _495;
  float _549;
  float _550;
  float _551;
  float _567;
  float _568;
  float _569;
  float _599;
  float _600;
  float _601;
  float _615;
  float _616;
  float _617;
  float _165;
  float _177;
  float _178;
  float _179;
  float _180;
  uint _181;
  float _183;
  float _196;
  bool _197;
  float _200;
  float _202;
  float _203;
  float _226;
  float _227;
  float _228;
  float _230;
  float _231;
  float _232;
  float _234;
  float _235;
  float _236;
  float _252;
  float _253;
  float _254;
  float _255;
  float _256;
  float _263;
  float _264;
  float _265;
  float _284;
  float _285;
  float _286;
  float _287;
  float _288;
  float _289;
  float _290;
  float _291;
  float _292;
  float _338;
  float _339;
  float _340;
  float _341;
  float _342;
  float _343;
  float _344;
  float _346;
  int _348;
  float _351;
  float _360;
  float _361;
  float _362;
  float _363;
  float _369;
  float _372;
  float _379;
  float _380;
  float _381;
  float _410;
  float _435;
  float _436;
  float _437;
  float _456;
  float _457;
  float _458;
  float _459;
  float _462;
  float _464;
  float _468;
  float _469;
  float _470;
  float _471;
  float _473;
  float _476;
  float _496;
  float _497;
  float _501;
  float _505;
  float _506;
  float _507;
  float _508;
  float _510;
  float _511;
  float _512;
  float _514;
  float _515;
  float _516;
  float _518;
  float _519;
  float _520;
  float _533;
  float _538;
  float _557;
  float _558;
  float _562;
  float _570;
  float _605;
  float _606;
  float _610;
  float _627;
  float _628;
  float _629;
  _16 = _materialIndex;
  _19 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _26 = (pow(_19.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _27 = (pow(_19.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _47 = (TEXCOORD.x * 2.0f) + -1.0f;
  _48 = TEXCOORD.y * 2.0f;
  _49 = 1.0f - _48;
  _50 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
  _52 = _invViewProj[0].x;
  _53 = _invViewProj[1].x;
  _54 = _invViewProj[2].x;
  _55 = _invViewProj[3].x;
  _57 = _invViewProj[0].y;
  _58 = _invViewProj[1].y;
  _59 = _invViewProj[2].y;
  _60 = _invViewProj[3].y;
  _62 = _invViewProj[0].z;
  _63 = _invViewProj[1].z;
  _64 = _invViewProj[2].z;
  _65 = _invViewProj[3].z;
  _67 = _invViewProj[0].w;
  _68 = _invViewProj[1].w;
  _69 = _invViewProj[2].w;
  _70 = _invViewProj[3].w;
  _86 = mad(_65, _50, mad(_60, _49, (_55 * _47))) + _70;
  _90 = WaveReadLaneFirst(_16);
  // [sem: bindlessParameters_PostProcessZone_load]
  _97 = BindlessParameters_PostProcessZone[((int)((uint)((uint)(select(((uint)_90 < (uint)170000), _90, 0))) + (uint)(0)))].BindlessParameters_PostProcessZone._mainPosition.x;
  // [sem: bindlessParameters_PostProcessZone_load]
  _98 = BindlessParameters_PostProcessZone[((int)((uint)((uint)(select(((uint)_90 < (uint)170000), _90, 0))) + (uint)(0)))].BindlessParameters_PostProcessZone._mainPosition.y;
  // [sem: bindlessParameters_PostProcessZone_load]
  _99 = BindlessParameters_PostProcessZone[((int)((uint)((uint)(select(((uint)_90 < (uint)170000), _90, 0))) + (uint)(0)))].BindlessParameters_PostProcessZone._mainPosition.z;
  _100 = WaveReadLaneFirst(_97);  // [sem: bindlessParameters_PostProcessZone_load_derived]
  _101 = WaveReadLaneFirst(_98);  // [sem: bindlessParameters_PostProcessZone_load_derived]
  _102 = WaveReadLaneFirst(_99);  // [sem: bindlessParameters_PostProcessZone_load_derived]
  _103 = _100 - ((mad(_62, _50, mad(_57, _49, (_52 * _47))) + _67) / _86);
  _105 = _102 - ((mad(_64, _50, mad(_59, _49, (_54 * _47))) + _69) / _86);
  _106 = (_101 - ((mad(_63, _50, mad(_58, _49, (_53 * _47))) + _68) / _86)) + 1.6f;
  _109 = WaveReadLaneFirst(_16);
  // [sem: bindlessParameters_PostProcessZone_load]
  _116 = BindlessParameters_PostProcessZone[((int)((uint)((uint)(select(((uint)_109 < (uint)170000), _109, 0))) + (uint)(0)))].BindlessParameters_PostProcessZone._radius;
  _117 = WaveReadLaneFirst(_116);  // [sem: bindlessParameters_PostProcessZone_load_derived]
  _118 = WaveReadLaneFirst(_16);
  // [sem: bindlessParameters_PostProcessZone_load]
  _125 = BindlessParameters_PostProcessZone[((int)((uint)((uint)(select(((uint)_118 < (uint)170000), _118, 0))) + (uint)(0)))].BindlessParameters_PostProcessZone._progress;
  _126 = WaveReadLaneFirst(_125);  // [sem: bindlessParameters_PostProcessZone_load_derived]
  _129 = WaveReadLaneFirst(_16);
  // [sem: bindlessParameters_PostProcessZone_load]
  _136 = BindlessParameters_PostProcessZone[((int)((uint)((uint)(select(((uint)_129 < (uint)170000), _129, 0))) + (uint)(0)))].BindlessParameters_PostProcessZone._edgeSmoothness;
  _137 = WaveReadLaneFirst(_136);  // [sem: bindlessParameters_PostProcessZone_load_derived]
  _145 = WaveReadLaneFirst(_16);
  // [sem: bindlessParameters_PostProcessZone_load]
  _152 = BindlessParameters_PostProcessZone[((int)((uint)((uint)(select(((uint)_145 < (uint)170000), _145, 0))) + (uint)(0)))].BindlessParameters_PostProcessZone._ratio;
  _153 = WaveReadLaneFirst(_152);  // [sem: bindlessParameters_PostProcessZone_load_derived]
  _165 = (pow(_19.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _177 = saturate((_153 * (min(max((1.0f - saturate(exp2(log2(sqrt(dot(float3(_103, _106, _105), float3(_103, _106, _105))) - (_126 * _117)) * _137))), 0.0f), 1.0f) + -1.0f)) + 1.0f) * 10000.0f;
  _178 = _177 * exp2(log2(max(0.0f, (_165 + -0.8359375f)) / (18.851562f - (_165 * 18.6875f))) * 6.277395f);
  _179 = _177 * exp2(log2(max(0.0f, (_26 + -0.8359375f)) / (18.851562f - (_26 * 18.6875f))) * 6.277395f);
  _180 = _177 * exp2(log2(max(0.0f, (_27 + -0.8359375f)) / (18.851562f - (_27 * 18.6875f))) * 6.277395f);
  _181 = (uint)(SV_Position.y);
  _183 = _etcParams.y;
  if (_183 == 1.0f) {
    _194 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _181, 0)))).x) & 127)))) + 0.5f);
  } else {
    _194 = 1.0f;
  }
  _196 = _localToneMappingParams.w;
  _197 = (_196 > 0.0f);
  if (_197) {
    _200 = _exposure0.x;
    _202 = _userImageAdjust.z;
    _203 = _202 * _200;
    _226 = _slopeParams.x;
    _227 = _slopeParams.y;
    _228 = _slopeParams.z;
    _230 = _offsetParams.x;
    _231 = _offsetParams.y;
    _232 = _offsetParams.z;
    _234 = _powerParams.x;
    _235 = _powerParams.y;
    _236 = _powerParams.z;
    _252 = exp2(log2(max(0.0f, (((_203 * max(0.0f, (((_178 * 1.70505f) - (_179 * 0.62179f)) - (_180 * 0.08326f)))) * _226) + _230))) * _234);
    _253 = exp2(log2(max(0.0f, (((max(0.0f, (((_179 * 1.1408f) - (_178 * 0.13026f)) - (_180 * 0.01055f))) * _203) * _227) + _231))) * _235);
    _254 = exp2(log2(max(0.0f, (((max(0.0f, (((_178 * -0.024f) - (_179 * 0.12897f)) + (_180 * 1.15297f))) * _203) * _228) + _232))) * _236);
    _255 = _powerParams.w;
    _256 = dot(float3(_252, _253, _254), float3(0.212671f, 0.71516f, 0.072169f));
    _263 = ((_252 - _256) * _255) + _256;
    _264 = ((_253 - _256) * _255) + _256;
    _265 = ((_254 - _256) * _255) + _256;
    _284 = min(max(log2(mad(_265, 0.079223745f, mad(_264, 0.0784336f, (_263 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _285 = min(max(log2(mad(_265, 0.07916613f, mad(_264, 0.87846863f, (_263 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _286 = min(max(log2(mad(_265, 0.879143f, mad(_264, 0.0784336f, (_263 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _287 = _284 * 0.060606062f;
    _288 = _285 * 0.060606062f;
    _289 = _286 * 0.060606062f;
    _290 = _287 * _287;
    _291 = _288 * _288;
    _292 = _289 * _289;
    _338 = min(0.0f, (-0.0f - (((_284 * 0.0072181816f) + ((_290 * 0.4298f) + (((_290 * _290) * ((31.96f - (_284 * 2.4327273f)) + (_290 * 15.5f))) - ((_284 * 0.41624245f) * _290)))) + -0.00232f)));
    _339 = min(0.0f, (-0.0f - (((_285 * 0.0072181816f) + ((_291 * 0.4298f) + (((_291 * _291) * ((31.96f - (_285 * 2.4327273f)) + (_291 * 15.5f))) - ((_285 * 0.41624245f) * _291)))) + -0.00232f)));
    _340 = min(0.0f, (-0.0f - (((_286 * 0.0072181816f) + ((_292 * 0.4298f) + (((_292 * _292) * ((31.96f - (_286 * 2.4327273f)) + (_292 * 15.5f))) - ((_286 * 0.41624245f) * _292)))) + -0.00232f)));
    _341 = -0.0f - _338;
    _342 = -0.0f - _339;
    _343 = -0.0f - _340;
    _344 = dot(float3(_341, _342, _343), float3(0.2126f, 0.7152f, 0.0722f));
    _346 = _exposure2.x;
    _348 = _nightToneParm;
    if (_348 == 1) {
      _351 = _time.w;
      _360 = exp2(exp2(log2(abs((_351 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _361 = -0.79999995f / _360;
      _362 = -1.2f / _360;
      _363 = 0.20000005f / _360;
      _369 = saturate((_346 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _372 = saturate((_346 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _379 = (_361 + 1.4f) + (_372 * (-0.39999998f - _361));
      _380 = (_362 + 1.6f) + (_372 * (-0.6f - _362));
      _381 = (_363 + 0.9f) + (_372 * (0.5f - _363));
      _398 = (lerp(_380, 1.2f, _369));  // [sem: blended]
      _399 = (lerp(_379, 1.0f, _369));  // [sem: blended]
      _400 = (lerp(_381, 1.4f, _369));  // [sem: blended]
    } else {
      _398 = ((saturate((_346 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _399 = 1.0f;  // [sem: blended]
      _400 = 1.4f;  // [sem: blended]
    }
    _410 = 1.0f - _398;
    _435 = ((exp2(log2(((saturate((_338 * _338) * _341) * _410) + _398) * _341) * _399) - _344) * _400) + _344;
    _436 = ((exp2(log2(((saturate((_339 * _339) * _342) * _410) + _398) * _342) * _399) - _344) * _400) + _344;
    _437 = ((exp2(log2(((saturate((_340 * _340) * _343) * _410) + _398) * _343) * _399) - _344) * _400) + _344;
    _456 = saturate(exp2(log2(mad(_437, -0.09902974f, mad(_436, -0.09802088f, (_435 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _457 = saturate(exp2(log2(mad(_437, -0.098961174f, mad(_436, 1.1519032f, (_435 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _458 = saturate(exp2(log2(mad(_437, 1.1510737f, mad(_436, -0.09804345f, (_435 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _459 = _etcParams.z;
    if (_459 == 0.0f) {
      _462 = _etcParams.w;
      _464 = 1.0f - abs(_462);
      _468 = saturate(_462);  // [sem: _462_sat]
      _469 = (_464 * _456) + _468;
      _470 = (_464 * _457) + _468;
      _471 = (_464 * _458) + _468;
      _473 = _colorGradingParams.w;
      if (_473 > 0.0f) {
        _476 = saturate(_473);  // [sem: _473_sat]
        _493 = (((max(0.0f, (1.0f - _469)) - _469) * _476) + _469);
        _494 = (((max(0.0f, (1.0f - _470)) - _470) * _476) + _470);
        _495 = (((max(0.0f, (1.0f - _471)) - _471) * _476) + _471);
      } else {
        _493 = _469;
        _494 = _470;
        _495 = _471;
      }
      _496 = _userImageAdjust.x;
      _497 = _userImageAdjust.y;
      _501 = _497 + 1.0f;
      _505 = _496 + 0.5f;
      _506 = ((_493 + -0.5f) * _501) + _505;
      _507 = ((_494 + -0.5f) * _501) + _505;
      _508 = ((_495 + -0.5f) * _501) + _505;
      _510 = _colorBlind0.x;
      _511 = _colorBlind0.y;
      _512 = _colorBlind0.z;
      _514 = _colorBlind1.x;
      _515 = _colorBlind1.y;
      _516 = _colorBlind1.z;
      _518 = _colorBlind2.x;
      _519 = _colorBlind2.y;
      _520 = _colorBlind2.z;
      _533 = _userImageAdjust.w;
      _538 = 2.2f / ((min(max(_533, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _549 = exp2(log2(saturate(mad(_512, _508, mad(_511, _507, (_510 * _506))))) * _538);
      _550 = exp2(log2(saturate(mad(_516, _508, mad(_515, _507, (_514 * _506))))) * _538);
      _551 = exp2(log2(saturate(mad(_520, _508, mad(_519, _507, (_518 * _506))))) * _538);
    } else {
      _549 = _456;
      _550 = _457;
      _551 = _458;
    }
  } else {
    _549 = _178;
    _550 = _179;
    _551 = _180;
  }
  if (_183 > 1.0f) {
    _557 = abs(_47);
    _558 = abs(_48 + -1.0f);
    _562 = saturate(1.0f - (dot(float2(_557, _558), float2(_557, _558)) * saturate(_183 + -1.0f)));  // [sem: expr_sat]
    _567 = (_562 * _549);
    _568 = (_562 * _550);
    _569 = (_562 * _551);
  } else {
    _567 = _549;
    _568 = _550;
    _569 = _551;
  }
  _570 = _etcParams.z;
  if (and(_197, (_570 > 0.0f))) {
    _599 = select((_567 <= 0.0031308f), (_567 * 12.92f), (((pow(_567, 0.41666666f)) * 1.055f) + -0.055f));
    _600 = select((_568 <= 0.0031308f), (_568 * 12.92f), (((pow(_568, 0.41666666f)) * 1.055f) + -0.055f));
    _601 = select((_569 <= 0.0031308f), (_569 * 12.92f), (((pow(_569, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _599 = _567;
    _600 = _568;
    _601 = _569;
  }
  if (!(!(_183 >= 1.0f))) {
    _605 = _viewDir.w;
    _606 = (float)((uint)((uint)(_181)));
    if (!(_606 < _605)) {
      _610 = _screenSizeAndInvSize.y;
      if (!(_606 >= (_610 - _605))) {
        _615 = _599;
        _616 = _600;
        _617 = _601;
      } else {
        _615 = 0.0f;
        _616 = 0.0f;
        _617 = 0.0f;
      }
    } else {
      _615 = 0.0f;
      _616 = 0.0f;
      _617 = 0.0f;
    }
  } else {
    _615 = _599;
    _616 = _600;
    _617 = _601;
  }
  _627 = exp2(log2(_615 * 0.0001f) * 0.15930176f);
  _628 = exp2(log2(_616 * 0.0001f) * 0.15930176f);
  _629 = exp2(log2(_617 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_627 * 18.6875f) + 1.0f)) * ((_627 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_628 * 18.6875f) + 1.0f)) * ((_628 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_629 * 18.6875f) + 1.0f)) * ((_629 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _194;
  return SV_Target;
}
