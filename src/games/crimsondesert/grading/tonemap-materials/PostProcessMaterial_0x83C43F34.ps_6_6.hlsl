struct PostProcessDrugStruct {
  float _panningSpeed;
  float _changeSpeed;
  float _panningWidth;
  float _distortionScale;
  float _distortionSpeed;
  float _distortionDensity;
  float _blendBias;
  float3 _colorTint;
  float _drugPPIntensity;
  float _centerMaskRadius;
  float _centerMaskHardness;
};


Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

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

cbuffer __3__1__0__0__PostProcessSizeConstant : register(b1, space1) {
  float4 _srcTargetSizeAndInv : packoffset(c000.x);
  float4 _destTargetSizAndInv : packoffset(c001.x);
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

struct BindlessParameters_PostProcessDrug {
  PostProcessDrugStruct BindlessParameters_PostProcessDrug;
};

typedef BindlessParameters_PostProcessDrug BindlessParameters_PostProcessDrug_t;
ConstantBuffer<BindlessParameters_PostProcessDrug_t> BindlessParameters_PostProcessDrug[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  float _21;
  int _23;
  float _25;
  float _26;
  float _27;
  float _28;
  float _37;
  float4 _40;
  int _44;
  float _51;
  float _52;
  int _53;
  float _60;
  float _61;
  float _64;
  float _67;
  float _68;
  int _72;
  float _79;
  float _80;
  int _89;
  float _96;
  float _97;
  int _98;
  float _105;
  float _106;
  int _107;
  float _114;
  float _115;
  float _117;
  float _118;
  float _121;
  float4 _126;
  float4 _137;
  float _142;
  int _143;
  float _150;
  float _151;
  float _156;
  float _157;
  float _164;
  float _165;
  float _166;
  float4 _173;
  float _180;
  int _190;
  float _197;
  float _198;
  float _199;
  float _200;
  float _201;
  float _202;
  int _227;
  float _234;
  float _235;
  int _240;
  float _247;
  float _248;
  int _250;
  float _257;
  float _258;
  int _259;
  float _266;
  float _267;
  float _274;
  float _284;
  float _285;
  float _286;
  uint _287;
  float _289;
  float _301;
  float _506;
  float _507;
  float _508;
  float _601;
  float _602;
  float _603;
  float _657;
  float _658;
  float _659;
  float _678;
  float _679;
  float _680;
  float _710;
  float _711;
  float _712;
  float _726;
  float _727;
  float _728;
  float _303;
  bool _304;
  float _307;
  float _309;
  float _310;
  float _333;
  float _334;
  float _335;
  float _337;
  float _338;
  float _339;
  float _341;
  float _342;
  float _343;
  float _359;
  float _360;
  float _361;
  float _362;
  float _363;
  float _370;
  float _371;
  float _372;
  float _391;
  float _392;
  float _393;
  float _394;
  float _395;
  float _396;
  float _397;
  float _398;
  float _399;
  float _445;
  float _446;
  float _447;
  float _448;
  float _449;
  float _450;
  float _451;
  float _453;
  int _455;
  float _459;
  float _468;
  float _469;
  float _470;
  float _471;
  float _477;
  float _480;
  float _487;
  float _488;
  float _489;
  float _518;
  float _543;
  float _544;
  float _545;
  float _564;
  float _565;
  float _566;
  float _567;
  float _570;
  float _572;
  float _576;
  float _577;
  float _578;
  float _579;
  float _581;
  float _584;
  float _604;
  float _605;
  float _609;
  float _613;
  float _614;
  float _615;
  float _616;
  float _618;
  float _619;
  float _620;
  float _622;
  float _623;
  float _624;
  float _626;
  float _627;
  float _628;
  float _641;
  float _646;
  float _668;
  float _669;
  float _673;
  float _681;
  float _716;
  float _717;
  float _721;
  _21 = _postProcessParams.x;
  _23 = _materialIndex;
  _25 = _srcTargetSizeAndInv.x;
  _26 = _srcTargetSizeAndInv.y;
  _27 = TEXCOORD.x + -0.5f;
  _28 = TEXCOORD.y + -0.5f;
  _37 = saturate(min(((0.5f - abs(_27)) * _25), ((0.5f - abs(_28)) * _26)) * 0.05f);  // [sem: expr_sat]
  _40 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _44 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _51 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_44 < (uint)170000), _44, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._distortionDensity;
  _52 = WaveReadLaneFirst(_51);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _53 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _60 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_53 < (uint)170000), _53, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._distortionScale;
  _61 = WaveReadLaneFirst(_60);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _64 = _time.x;
  _67 = _61 * 0.01f;
  _68 = cos(_64 + (_52 * TEXCOORD.x)) * _67;
  _72 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _79 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_72 < (uint)170000), _72, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._distortionSpeed;
  _80 = WaveReadLaneFirst(_79);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _89 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _96 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_89 < (uint)170000), _89, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._panningWidth;
  _97 = WaveReadLaneFirst(_96);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _98 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _105 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_98 < (uint)170000), _98, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._blendBias;
  _106 = WaveReadLaneFirst(_105);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _107 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _114 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_107 < (uint)170000), _107, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._panningSpeed;
  _115 = WaveReadLaneFirst(_114);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _117 = _time.x;
  _118 = _117 * _115;
  _121 = _97 * -0.01f;
  // [sem: _3__36__0__0__g_sceneColor_sample]
  _126 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, ((sin(_118 * 0.8975979f) * _121) + TEXCOORD.y)));
  // [sem: _3__36__0__0__g_sceneColor_sample]
  _137 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (((_97 * 0.01f) * sin(_118 * 2.0943952f)) + TEXCOORD.y)));
  _142 = _time.x;
  _143 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _150 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_143 < (uint)170000), _143, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._changeSpeed;
  _151 = WaveReadLaneFirst(_150);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _156 = min(max((sin(_151 * _142) * 2.0f), 0.0f), 1.0f);
  _157 = _156 * _106;
  _164 = (_157 * (_137.x - _126.x)) + _126.x;
  _165 = (_157 * (_137.y - _126.y)) + _126.y;
  _166 = (_157 * (_137.z - _126.z)) + _126.z;
  // [sem: _3__36__0__0__g_sceneColor_sample]
  _173 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2(((sin(_118 * 1.2566371f) * _121) + ((_68 * _37) + TEXCOORD.x)), (((_67 * _37) * sin((_80 * _64) + (((TEXCOORD.y + TEXCOORD.x) + _68) * _52))) + TEXCOORD.y)));
  _180 = min(max((1.0f - _156), 0.0f), 1.0f) * _106;
  _190 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _197 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_190 < (uint)170000), _190, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._colorTint.x;
  // [sem: bindlessParameters_PostProcessDrug_load]
  _198 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_190 < (uint)170000), _190, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._colorTint.y;
  // [sem: bindlessParameters_PostProcessDrug_load]
  _199 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_190 < (uint)170000), _190, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._colorTint.z;
  _200 = WaveReadLaneFirst(_197);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _201 = WaveReadLaneFirst(_198);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _202 = WaveReadLaneFirst(_199);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _227 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _234 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_227 < (uint)170000), _227, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._drugPPIntensity;
  _235 = WaveReadLaneFirst(_234);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _240 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _247 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_240 < (uint)170000), _240, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._centerMaskRadius;
  _248 = WaveReadLaneFirst(_247);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _250 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _257 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_250 < (uint)170000), _250, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._centerMaskHardness;
  _258 = WaveReadLaneFirst(_257);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _259 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _266 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_259 < (uint)170000), _259, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._centerMaskRadius;
  _267 = WaveReadLaneFirst(_266);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _274 = saturate((sqrt((_28 * _28) + (_27 * _27)) - _248) / max(0.001f, (saturate(_267 * 2.0f) * _258))) * _37;
  _284 = (_274 * ((select((_200 < 0.04045f), (_200 * 0.07739938f), exp2(log2((_200 + 0.055f) * 0.94786733f) * 2.4f)) * ((_180 * (_173.x - _164)) + _164)) - _40.x)) + _40.x;
  _285 = (_274 * ((select((_201 < 0.04045f), (_201 * 0.07739938f), exp2(log2((_201 + 0.055f) * 0.94786733f) * 2.4f)) * ((_180 * (_173.y - _165)) + _165)) - _40.y)) + _40.y;
  _286 = (_274 * ((select((_202 < 0.04045f), (_202 * 0.07739938f), exp2(log2((_202 + 0.055f) * 0.94786733f) * 2.4f)) * ((_180 * (_173.z - _166)) + _166)) - _40.z)) + _40.z;
  _287 = (uint)(SV_Position.y);
  _289 = _etcParams.y;
  if (_289 == 1.0f) {
    _301 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _287, 0)))).x) & 127)))) + 0.5f);
  } else {
    _301 = _21;
  }
  _303 = _localToneMappingParams.w;
  _304 = (_303 > 0.0f);
  if (_304) {
    _307 = _exposure0.x;
    _309 = _userImageAdjust.z;
    _310 = _309 * _307;
    _333 = _slopeParams.x;
    _334 = _slopeParams.y;
    _335 = _slopeParams.z;
    _337 = _offsetParams.x;
    _338 = _offsetParams.y;
    _339 = _offsetParams.z;
    _341 = _powerParams.x;
    _342 = _powerParams.y;
    _343 = _powerParams.z;
    _359 = exp2(log2(max(0.0f, (((_310 * max(0.0f, (((_284 * 1.70505f) - (_285 * 0.62179f)) - (_286 * 0.08326f)))) * _333) + _337))) * _341);
    _360 = exp2(log2(max(0.0f, (((max(0.0f, (((_285 * 1.1408f) - (_284 * 0.13026f)) - (_286 * 0.01055f))) * _310) * _334) + _338))) * _342);
    _361 = exp2(log2(max(0.0f, (((max(0.0f, (((_284 * -0.024f) - (_285 * 0.12897f)) + (_286 * 1.15297f))) * _310) * _335) + _339))) * _343);
    _362 = _powerParams.w;
    _363 = dot(float3(_359, _360, _361), float3(0.212671f, 0.71516f, 0.072169f));
    _370 = ((_359 - _363) * _362) + _363;
    _371 = ((_360 - _363) * _362) + _363;
    _372 = ((_361 - _363) * _362) + _363;
    _391 = min(max(log2(mad(_372, 0.079223745f, mad(_371, 0.0784336f, (_370 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _392 = min(max(log2(mad(_372, 0.07916613f, mad(_371, 0.87846863f, (_370 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _393 = min(max(log2(mad(_372, 0.879143f, mad(_371, 0.0784336f, (_370 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _394 = _391 * 0.060606062f;
    _395 = _392 * 0.060606062f;
    _396 = _393 * 0.060606062f;
    _397 = _394 * _394;
    _398 = _395 * _395;
    _399 = _396 * _396;
    _445 = min(0.0f, (-0.0f - (((_391 * 0.0072181816f) + ((_397 * 0.4298f) + (((_397 * _397) * ((31.96f - (_391 * 2.4327273f)) + (_397 * 15.5f))) - ((_391 * 0.41624245f) * _397)))) + -0.00232f)));
    _446 = min(0.0f, (-0.0f - (((_392 * 0.0072181816f) + ((_398 * 0.4298f) + (((_398 * _398) * ((31.96f - (_392 * 2.4327273f)) + (_398 * 15.5f))) - ((_392 * 0.41624245f) * _398)))) + -0.00232f)));
    _447 = min(0.0f, (-0.0f - (((_393 * 0.0072181816f) + ((_399 * 0.4298f) + (((_399 * _399) * ((31.96f - (_393 * 2.4327273f)) + (_399 * 15.5f))) - ((_393 * 0.41624245f) * _399)))) + -0.00232f)));
    _448 = -0.0f - _445;
    _449 = -0.0f - _446;
    _450 = -0.0f - _447;
    _451 = dot(float3(_448, _449, _450), float3(0.2126f, 0.7152f, 0.0722f));
    _453 = _exposure2.x;
    _455 = _nightToneParm;
    if (_455 == 1) {
      _459 = _time.w;
      _468 = exp2(exp2(log2(abs((_459 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _469 = -0.79999995f / _468;
      _470 = -1.2f / _468;
      _471 = 0.20000005f / _468;
      _477 = saturate((_453 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _480 = saturate((_453 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _487 = (_469 + 1.4f) + (_480 * (-0.39999998f - _469));
      _488 = (_470 + 1.6f) + (_480 * (-0.6f - _470));
      _489 = (_471 + 0.9f) + (_480 * (0.5f - _471));
      _506 = (lerp(_488, 1.2f, _477));  // [sem: blended]
      _507 = (lerp(_487, 1.0f, _477));  // [sem: blended]
      _508 = (lerp(_489, 1.4f, _477));  // [sem: blended]
    } else {
      _506 = ((saturate((_453 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _507 = 1.0f;  // [sem: blended]
      _508 = 1.4f;  // [sem: blended]
    }
    _518 = 1.0f - _506;
    _543 = ((exp2(log2(((saturate((_445 * _445) * _448) * _518) + _506) * _448) * _507) - _451) * _508) + _451;
    _544 = ((exp2(log2(((saturate((_446 * _446) * _449) * _518) + _506) * _449) * _507) - _451) * _508) + _451;
    _545 = ((exp2(log2(((saturate((_447 * _447) * _450) * _518) + _506) * _450) * _507) - _451) * _508) + _451;
    _564 = saturate(exp2(log2(mad(_545, -0.09902974f, mad(_544, -0.09802088f, (_543 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _565 = saturate(exp2(log2(mad(_545, -0.098961174f, mad(_544, 1.1519032f, (_543 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _566 = saturate(exp2(log2(mad(_545, 1.1510737f, mad(_544, -0.09804345f, (_543 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _567 = _etcParams.z;
    if (_567 == 0.0f) {
      _570 = _etcParams.w;
      _572 = 1.0f - abs(_570);
      _576 = saturate(_570);  // [sem: _570_sat]
      _577 = (_572 * _564) + _576;
      _578 = (_572 * _565) + _576;
      _579 = (_572 * _566) + _576;
      _581 = _colorGradingParams.w;
      if (_581 > 0.0f) {
        _584 = saturate(_581);  // [sem: _581_sat]
        _601 = (((max(0.0f, (1.0f - _577)) - _577) * _584) + _577);
        _602 = (((max(0.0f, (1.0f - _578)) - _578) * _584) + _578);
        _603 = (((max(0.0f, (1.0f - _579)) - _579) * _584) + _579);
      } else {
        _601 = _577;
        _602 = _578;
        _603 = _579;
      }
      _604 = _userImageAdjust.x;
      _605 = _userImageAdjust.y;
      _609 = _605 + 1.0f;
      _613 = _604 + 0.5f;
      _614 = ((_601 + -0.5f) * _609) + _613;
      _615 = ((_602 + -0.5f) * _609) + _613;
      _616 = ((_603 + -0.5f) * _609) + _613;
      _618 = _colorBlind0.x;
      _619 = _colorBlind0.y;
      _620 = _colorBlind0.z;
      _622 = _colorBlind1.x;
      _623 = _colorBlind1.y;
      _624 = _colorBlind1.z;
      _626 = _colorBlind2.x;
      _627 = _colorBlind2.y;
      _628 = _colorBlind2.z;
      _641 = _userImageAdjust.w;
      _646 = 2.2f / ((min(max(_641, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _657 = exp2(log2(saturate(mad(_620, _616, mad(_619, _615, (_618 * _614))))) * _646);
      _658 = exp2(log2(saturate(mad(_624, _616, mad(_623, _615, (_622 * _614))))) * _646);
      _659 = exp2(log2(saturate(mad(_628, _616, mad(_627, _615, (_626 * _614))))) * _646);
    } else {
      _657 = _564;
      _658 = _565;
      _659 = _566;
    }
  } else {
    _657 = _284;
    _658 = _285;
    _659 = _286;
  }
  if (_289 > 1.0f) {
    _668 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _669 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _673 = saturate(1.0f - (dot(float2(_668, _669), float2(_668, _669)) * saturate(_289 + -1.0f)));  // [sem: expr_sat]
    _678 = (_673 * _657);
    _679 = (_673 * _658);
    _680 = (_673 * _659);
  } else {
    _678 = _657;
    _679 = _658;
    _680 = _659;
  }
  _681 = _etcParams.z;
  if (and(_304, (_681 > 0.0f))) {
    _710 = select((_678 <= 0.0031308f), (_678 * 12.92f), (((pow(_678, 0.41666666f)) * 1.055f) + -0.055f));
    _711 = select((_679 <= 0.0031308f), (_679 * 12.92f), (((pow(_679, 0.41666666f)) * 1.055f) + -0.055f));
    _712 = select((_680 <= 0.0031308f), (_680 * 12.92f), (((pow(_680, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _710 = _678;
    _711 = _679;
    _712 = _680;
  }
  if (!(!(_289 >= 1.0f))) {
    _716 = _viewDir.w;
    _717 = (float)((uint)((uint)(_287)));
    if (!(_717 < _716)) {
      _721 = _screenSizeAndInvSize.y;
      if (!(_717 >= (_721 - _716))) {
        _726 = _710;
        _727 = _711;
        _728 = _712;
      } else {
        _726 = 0.0f;
        _727 = 0.0f;
        _728 = 0.0f;
      }
    } else {
      _726 = 0.0f;
      _727 = 0.0f;
      _728 = 0.0f;
    }
  } else {
    _726 = _710;
    _727 = _711;
    _728 = _712;
  }
  SV_Target.x = _726;
  SV_Target.y = _727;
  SV_Target.z = _728;
  SV_Target.w = _301;
  return SV_Target;
}
