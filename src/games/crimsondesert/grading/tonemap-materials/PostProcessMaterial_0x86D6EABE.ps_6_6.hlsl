struct PostProcessWeatherBlendStruct {
  float _blendRatio;
  float _enableBlend;
  uint _noiseTex;
  uint _berserkColor;
  uint _berserkEndColor;
  float _borderRatio;
  float _borderWidth;
  float _borderSmoothness;
  float _borderEdgeNoiseRatio;
  float2 _borderEdgeNoiseOffset;
  float2 _borderEdgeNoiseTile;
  uint _borderColor;
  uint _borderEdgeNoiseTexture;
  float _borderFlickerSpeed;
  float _borderFlickerIntensity;
  float2 _borderFlickerOpacityMinMax;
  float _contrast;
  float3 _saturation;
  float _chromaticAberrationRatio;
  float _chromaticAberrationShiftValue;
  float2 _chromaticAberrationShiftPosition;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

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

struct BindlessParameters_PostProcessWeatherBlend {
  PostProcessWeatherBlendStruct BindlessParameters_PostProcessWeatherBlend;
};

typedef BindlessParameters_PostProcessWeatherBlend BindlessParameters_PostProcessWeatherBlend_t;
ConstantBuffer<BindlessParameters_PostProcessWeatherBlend_t> BindlessParameters_PostProcessWeatherBlend[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _21;
  int _22;
  float _29;
  float _30;
  int _31;
  float _38;
  float _39;
  float _445;
  float _446;
  float _447;
  float _448;
  float _463;
  float _668;
  float _669;
  float _670;
  float _763;
  float _764;
  float _765;
  float _819;
  float _820;
  float _821;
  float _840;
  float _841;
  float _842;
  float _872;
  float _873;
  float _874;
  float _888;
  float _889;
  float _890;
  float _46;
  float _47;
  float _48;
  int _49;
  int _56;
  int _57;
  float _61;
  float _63;
  int _69;
  int _76;
  int _77;
  float4 _84;
  float _87;
  float _88;
  float _89;
  float _91;
  bool _94;
  bool _95;
  bool _96;
  bool _97;
  float _106;
  float _108;
  float _110;
  float _115;
  float _116;
  int _119;
  int _126;
  int _127;
  float4 _134;
  float _136;
  float _138;
  float _150;
  float _153;
  float _157;
  int _162;
  int _169;
  int _170;
  float4 _177;
  float _187;
  float _200;
  float _203;
  float _205;
  float4 _211;
  float _221;
  float _222;
  float _223;
  float4 _252;
  float _262;
  float _263;
  float _264;
  float4 _296;
  float _306;
  float _307;
  float _308;
  float _336;
  float _337;
  float _338;
  float _339;
  int _349;
  int _356;
  int _357;
  float _360;
  float _363;
  float _365;
  float _390;
  float _391;
  float _392;
  float _402;
  float _403;
  float _404;
  float _412;
  float _416;
  float _423;
  float _424;
  float _425;
  float _428;
  float _430;
  float _431;
  uint _450;
  float _452;
  float _465;
  bool _466;
  float _469;
  float _471;
  float _472;
  float _495;
  float _496;
  float _497;
  float _499;
  float _500;
  float _501;
  float _503;
  float _504;
  float _505;
  float _521;
  float _522;
  float _523;
  float _524;
  float _525;
  float _532;
  float _533;
  float _534;
  float _553;
  float _554;
  float _555;
  float _556;
  float _557;
  float _558;
  float _559;
  float _560;
  float _561;
  float _607;
  float _608;
  float _609;
  float _610;
  float _611;
  float _612;
  float _613;
  float _615;
  int _617;
  float _621;
  float _630;
  float _631;
  float _632;
  float _633;
  float _639;
  float _642;
  float _649;
  float _650;
  float _651;
  float _680;
  float _705;
  float _706;
  float _707;
  float _726;
  float _727;
  float _728;
  float _729;
  float _732;
  float _734;
  float _738;
  float _739;
  float _740;
  float _741;
  float _743;
  float _746;
  float _766;
  float _767;
  float _771;
  float _775;
  float _776;
  float _777;
  float _778;
  float _780;
  float _781;
  float _782;
  float _784;
  float _785;
  float _786;
  float _788;
  float _789;
  float _790;
  float _803;
  float _808;
  float _830;
  float _831;
  float _835;
  float _843;
  float _878;
  float _879;
  float _883;
  float _900;
  float _901;
  float _902;
  _21 = _materialIndex;
  _22 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessWeatherBlend_load]
  _29 = BindlessParameters_PostProcessWeatherBlend[((int)((uint)((uint)(select(((uint)_22 < (uint)170000), _22, 0))) + (uint)(0)))].BindlessParameters_PostProcessWeatherBlend._blendRatio;
  _30 = WaveReadLaneFirst(_29);  // [sem: bindlessParameters_PostProcessWeatherBlend_load_derived]
  _31 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessWeatherBlend_load]
  _38 = BindlessParameters_PostProcessWeatherBlend[((int)((uint)((uint)(select(((uint)_31 < (uint)170000), _31, 0))) + (uint)(0)))].BindlessParameters_PostProcessWeatherBlend._enableBlend;
  _39 = WaveReadLaneFirst(_38);  // [sem: bindlessParameters_PostProcessWeatherBlend_load_derived]
  if (and((_30 < 0.001f), (_39 < 0.001f))) {
    if (true) discard;
  }
  _46 = _screenSizeAndInvSize.x;
  _47 = _screenSizeAndInvSize.y;
  _48 = _46 / _47;
  _49 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessWeatherBlend_load]
  _56 = BindlessParameters_PostProcessWeatherBlend[((int)((uint)((uint)(select(((uint)_49 < (uint)170000), _49, 0))) + (uint)(0)))].BindlessParameters_PostProcessWeatherBlend._noiseTex;
  _57 = WaveReadLaneFirst(_56);  // [sem: bindlessParameters_PostProcessWeatherBlend_load_derived]
  if (_30 > 0.0f) {
    _61 = saturate(_30 * 2.0f);  // [sem: expr_sat]
    _63 = _time.x;
    _69 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessWeatherBlend_load]
    _76 = BindlessParameters_PostProcessWeatherBlend[((int)((uint)((uint)(select(((uint)_69 < (uint)170000), _69, 0))) + (uint)(0)))].BindlessParameters_PostProcessWeatherBlend._noiseTex;
    _77 = WaveReadLaneFirst(_76);  // [sem: bindlessParameters_PostProcessWeatherBlend_load_derived]
    _84 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_77 < (uint)65000), _77, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((TEXCOORD.x * 2.0f) * _48), ((_63 * 0.02f) + (TEXCOORD.y * 2.0f))));
    _87 = TEXCOORD.x + -0.5f;
    _88 = TEXCOORD.y + -0.5f;
    _89 = _48 * _87;
    _91 = atan(_88 / _89);
    _94 = (_89 < 0.0f);
    _95 = (_89 == 0.0f);
    _96 = (_88 >= 0.0f);
    _97 = (_88 < 0.0f);
    _106 = select(and(_96, _95), 0.5f, select(and(_97, _95), -0.5f, (select(and(_97, _94), (_91 + -3.1415927f), select(and(_96, _94), (_91 + 3.1415927f), _91)) * 0.31830987f)));
    _108 = _88 * _88;
    _110 = sqrt((_89 * _89) + _108);
    _115 = _time.x;
    _116 = _115 * 0.2f;
    _119 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessWeatherBlend_load]
    _126 = BindlessParameters_PostProcessWeatherBlend[((int)((uint)((uint)(select(((uint)_119 < (uint)170000), _119, 0))) + (uint)(0)))].BindlessParameters_PostProcessWeatherBlend._noiseTex;
    _127 = WaveReadLaneFirst(_126);  // [sem: bindlessParameters_PostProcessWeatherBlend_load_derived]
    _134 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_127 < (uint)65000), _127, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_48 * 2.0f) * _106) - _116), ((_110 * 0.5f) - _116)));
    _136 = 1.0f - _61;
    _138 = (_61 * 2.0f) + -1.0f;
    // [sem: expr_sat]
    _150 = saturate((_110 - ((_136 * 1.5f) * ((((_134.x + -1.0f) + ((_84.w - _134.x) * saturate(_138))) * _61) + 1.0f))) / _136);
    _153 = saturate(1.5f - abs(_138));  // [sem: expr_sat]
    _157 = _time.x;
    _162 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessWeatherBlend_load]
    _169 = BindlessParameters_PostProcessWeatherBlend[((int)((uint)((uint)(select(((uint)_162 < (uint)170000), _162, 0))) + (uint)(0)))].BindlessParameters_PostProcessWeatherBlend._noiseTex;
    _170 = WaveReadLaneFirst(_169);  // [sem: bindlessParameters_PostProcessWeatherBlend_load_derived]
    _177 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_170 < (uint)65000), _170, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_106 * _48) * 6.0f) - (_157 * 0.2f)), ((_110 - _157) * 0.5f)));
    _187 = saturate(sqrt(_108 + (_87 * _87))) * (_153 * 4.0f);  // [sem: expr_sat]
    _200 = ((saturate(1.5f - abs((_150 * 2.0f) + -1.0f)) * 4.0f) * saturate((1.0f - _150) * 5.0f)) + _153;
    _203 = (_200 + (_187 * (_177.x + -0.5f))) * _87;
    _205 = (_200 + (_187 * (_177.y + -0.5f))) * _88;
    // [sem: _3__36__0__0__g_sceneColor_sample]
    _211 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - (_203 * 0.033333335f)), (TEXCOORD.y - (_205 * 0.033333335f))));
    _221 = (pow(_211.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _222 = (pow(_211.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _223 = (pow(_211.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    // [sem: _3__36__0__0__g_sceneColor_sample]
    _252 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - (_203 * 0.06666667f)), (TEXCOORD.y - (_205 * 0.06666667f))));
    _262 = (pow(_252.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _263 = (pow(_252.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _264 = (pow(_252.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    // [sem: _3__36__0__0__g_sceneColor_sample]
    _296 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - (_203 * 0.1f)), (TEXCOORD.y - (_205 * 0.1f))));
    _306 = (pow(_296.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _307 = (pow(_296.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _308 = (pow(_296.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _336 = ((exp2(log2(max(0.0f, (_262 + -0.8359375f)) / (18.851562f - (_262 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_221 + -0.8359375f)) / (18.851562f - (_221 * 18.6875f))) * 6.277395f)) + exp2(log2(max(0.0f, (_306 + -0.8359375f)) / (18.851562f - (_306 * 18.6875f))) * 6.277395f)) * 2500.0f;
    _337 = ((exp2(log2(max(0.0f, (_263 + -0.8359375f)) / (18.851562f - (_263 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_222 + -0.8359375f)) / (18.851562f - (_222 * 18.6875f))) * 6.277395f)) + exp2(log2(max(0.0f, (_307 + -0.8359375f)) / (18.851562f - (_307 * 18.6875f))) * 6.277395f)) * 2500.0f;
    _338 = ((exp2(log2(max(0.0f, (_264 + -0.8359375f)) / (18.851562f - (_264 * 18.6875f))) * 6.277395f) + exp2(log2(max(0.0f, (_223 + -0.8359375f)) / (18.851562f - (_223 * 18.6875f))) * 6.277395f)) + exp2(log2(max(0.0f, (_308 + -0.8359375f)) / (18.851562f - (_308 * 18.6875f))) * 6.277395f)) * 2500.0f;
    _339 = dot(float3(_336, _337, _338), float3(0.2126f, 0.7152f, 0.0722f));
    _349 = WaveReadLaneFirst(_21);
    // [sem: bindlessParameters_PostProcessWeatherBlend_load]
    _356 = BindlessParameters_PostProcessWeatherBlend[((int)((uint)((uint)(select(((uint)_349 < (uint)170000), _349, 0))) + (uint)(0)))].BindlessParameters_PostProcessWeatherBlend._berserkColor;
    _357 = WaveReadLaneFirst(_356);  // [sem: bindlessParameters_PostProcessWeatherBlend_load_derived]
    _360 = (float)((uint)((uint)(((uint)((uint)(_357)) >> 16) & 255)));
    _363 = (float)((uint)((uint)(((uint)((uint)(_357)) >> 8) & 255)));
    _365 = (float)((uint)((uint)(_357 & 255)));
    _390 = select(((_360 * 0.003921569f) < 0.04045f), (_360 * 0.000303527f), exp2(log2((_360 * 0.003717127f) + 0.052132703f) * 2.4f));
    _391 = select(((_363 * 0.003921569f) < 0.04045f), (_363 * 0.000303527f), exp2(log2((_363 * 0.003717127f) + 0.052132703f) * 2.4f));
    _392 = select(((_365 * 0.003921569f) < 0.04045f), (_365 * 0.000303527f), exp2(log2((_365 * 0.003717127f) + 0.052132703f) * 2.4f));
    _402 = (((_390 + -1.0f) * 0.8f) + 1.0f) * _336;
    _403 = (((_391 + -1.0f) * 0.8f) + 1.0f) * _337;
    _404 = (((_392 + -1.0f) * 0.8f) + 1.0f) * _338;
    // [sem: expr_sat]
    _412 = saturate((((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y))).x) + (_84.z * 0.025f)) * 12.5f);
    _416 = (_412 * _412) * (3.0f - (_412 * 2.0f));
    _423 = (_416 * ((lerp(_336, _339, 0.8f)) - _402)) + _402;
    _424 = (_416 * ((lerp(_337, _339, 0.8f)) - _403)) + _403;
    _425 = (_416 * ((lerp(_338, _339, 0.8f)) - _404)) + _404;
    _428 = saturate((_30 + -0.5f) * 2.0f);  // [sem: expr_sat]
    _430 = _exposure0.x;
    _431 = max(0.001f, _430);
    _445 = _150;
    _446 = ((((_390 / _431) - _423) * _428) + _423);
    _447 = ((((_391 / _431) - _424) * _428) + _424);
    _448 = ((((_392 / _431) - _425) * _428) + _425);
  } else {
    _445 = 0.0f;
    _446 = 0.0f;
    _447 = 0.0f;
    _448 = 0.0f;
  }
  _450 = (uint)(SV_Position.y);
  _452 = _etcParams.y;
  if (_452 == 1.0f) {
    // [sem: _445_sat]
    _463 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _450, 0)))).x) & 127)))) + 0.5f);
  } else {
    _463 = saturate(_445);  // [sem: _445_sat]
  }
  _465 = _localToneMappingParams.w;
  _466 = (_465 > 0.0f);
  if (_466) {
    _469 = _exposure0.x;
    _471 = _userImageAdjust.z;
    _472 = _471 * _469;
    _495 = _slopeParams.x;
    _496 = _slopeParams.y;
    _497 = _slopeParams.z;
    _499 = _offsetParams.x;
    _500 = _offsetParams.y;
    _501 = _offsetParams.z;
    _503 = _powerParams.x;
    _504 = _powerParams.y;
    _505 = _powerParams.z;
    _521 = exp2(log2(max(0.0f, (((_472 * max(0.0f, (((_446 * 1.70505f) - (_447 * 0.62179f)) - (_448 * 0.08326f)))) * _495) + _499))) * _503);
    _522 = exp2(log2(max(0.0f, (((max(0.0f, (((_447 * 1.1408f) - (_446 * 0.13026f)) - (_448 * 0.01055f))) * _472) * _496) + _500))) * _504);
    _523 = exp2(log2(max(0.0f, (((max(0.0f, (((_446 * -0.024f) - (_447 * 0.12897f)) + (_448 * 1.15297f))) * _472) * _497) + _501))) * _505);
    _524 = _powerParams.w;
    _525 = dot(float3(_521, _522, _523), float3(0.212671f, 0.71516f, 0.072169f));
    _532 = ((_521 - _525) * _524) + _525;
    _533 = ((_522 - _525) * _524) + _525;
    _534 = ((_523 - _525) * _524) + _525;
    _553 = min(max(log2(mad(_534, 0.079223745f, mad(_533, 0.0784336f, (_532 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _554 = min(max(log2(mad(_534, 0.07916613f, mad(_533, 0.87846863f, (_532 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _555 = min(max(log2(mad(_534, 0.879143f, mad(_533, 0.0784336f, (_532 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _556 = _553 * 0.060606062f;
    _557 = _554 * 0.060606062f;
    _558 = _555 * 0.060606062f;
    _559 = _556 * _556;
    _560 = _557 * _557;
    _561 = _558 * _558;
    _607 = min(0.0f, (-0.0f - (((_553 * 0.0072181816f) + ((_559 * 0.4298f) + (((_559 * _559) * ((31.96f - (_553 * 2.4327273f)) + (_559 * 15.5f))) - ((_553 * 0.41624245f) * _559)))) + -0.00232f)));
    _608 = min(0.0f, (-0.0f - (((_554 * 0.0072181816f) + ((_560 * 0.4298f) + (((_560 * _560) * ((31.96f - (_554 * 2.4327273f)) + (_560 * 15.5f))) - ((_554 * 0.41624245f) * _560)))) + -0.00232f)));
    _609 = min(0.0f, (-0.0f - (((_555 * 0.0072181816f) + ((_561 * 0.4298f) + (((_561 * _561) * ((31.96f - (_555 * 2.4327273f)) + (_561 * 15.5f))) - ((_555 * 0.41624245f) * _561)))) + -0.00232f)));
    _610 = -0.0f - _607;
    _611 = -0.0f - _608;
    _612 = -0.0f - _609;
    _613 = dot(float3(_610, _611, _612), float3(0.2126f, 0.7152f, 0.0722f));
    _615 = _exposure2.x;
    _617 = _nightToneParm;
    if (_617 == 1) {
      _621 = _time.w;
      _630 = exp2(exp2(log2(abs((_621 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _631 = -0.79999995f / _630;
      _632 = -1.2f / _630;
      _633 = 0.20000005f / _630;
      _639 = saturate((_615 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _642 = saturate((_615 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _649 = (_631 + 1.4f) + (_642 * (-0.39999998f - _631));
      _650 = (_632 + 1.6f) + (_642 * (-0.6f - _632));
      _651 = (_633 + 0.9f) + (_642 * (0.5f - _633));
      _668 = (lerp(_650, 1.2f, _639));  // [sem: blended]
      _669 = (lerp(_649, 1.0f, _639));  // [sem: blended]
      _670 = (lerp(_651, 1.4f, _639));  // [sem: blended]
    } else {
      _668 = ((saturate((_615 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _669 = 1.0f;  // [sem: blended]
      _670 = 1.4f;  // [sem: blended]
    }
    _680 = 1.0f - _668;
    _705 = ((exp2(log2(((saturate((_607 * _607) * _610) * _680) + _668) * _610) * _669) - _613) * _670) + _613;
    _706 = ((exp2(log2(((saturate((_608 * _608) * _611) * _680) + _668) * _611) * _669) - _613) * _670) + _613;
    _707 = ((exp2(log2(((saturate((_609 * _609) * _612) * _680) + _668) * _612) * _669) - _613) * _670) + _613;
    _726 = saturate(exp2(log2(mad(_707, -0.09902974f, mad(_706, -0.09802088f, (_705 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _727 = saturate(exp2(log2(mad(_707, -0.098961174f, mad(_706, 1.1519032f, (_705 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _728 = saturate(exp2(log2(mad(_707, 1.1510737f, mad(_706, -0.09804345f, (_705 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _729 = _etcParams.z;
    if (_729 == 0.0f) {
      _732 = _etcParams.w;
      _734 = 1.0f - abs(_732);
      _738 = saturate(_732);  // [sem: _732_sat]
      _739 = (_734 * _726) + _738;
      _740 = (_734 * _727) + _738;
      _741 = (_734 * _728) + _738;
      _743 = _colorGradingParams.w;
      if (_743 > 0.0f) {
        _746 = saturate(_743);  // [sem: _743_sat]
        _763 = (((max(0.0f, (1.0f - _739)) - _739) * _746) + _739);
        _764 = (((max(0.0f, (1.0f - _740)) - _740) * _746) + _740);
        _765 = (((max(0.0f, (1.0f - _741)) - _741) * _746) + _741);
      } else {
        _763 = _739;
        _764 = _740;
        _765 = _741;
      }
      _766 = _userImageAdjust.x;
      _767 = _userImageAdjust.y;
      _771 = _767 + 1.0f;
      _775 = _766 + 0.5f;
      _776 = ((_763 + -0.5f) * _771) + _775;
      _777 = ((_764 + -0.5f) * _771) + _775;
      _778 = ((_765 + -0.5f) * _771) + _775;
      _780 = _colorBlind0.x;
      _781 = _colorBlind0.y;
      _782 = _colorBlind0.z;
      _784 = _colorBlind1.x;
      _785 = _colorBlind1.y;
      _786 = _colorBlind1.z;
      _788 = _colorBlind2.x;
      _789 = _colorBlind2.y;
      _790 = _colorBlind2.z;
      _803 = _userImageAdjust.w;
      _808 = 2.2f / ((min(max(_803, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _819 = exp2(log2(saturate(mad(_782, _778, mad(_781, _777, (_780 * _776))))) * _808);
      _820 = exp2(log2(saturate(mad(_786, _778, mad(_785, _777, (_784 * _776))))) * _808);
      _821 = exp2(log2(saturate(mad(_790, _778, mad(_789, _777, (_788 * _776))))) * _808);
    } else {
      _819 = _726;
      _820 = _727;
      _821 = _728;
    }
  } else {
    _819 = _446;
    _820 = _447;
    _821 = _448;
  }
  if (_452 > 1.0f) {
    _830 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _831 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _835 = saturate(1.0f - (dot(float2(_830, _831), float2(_830, _831)) * saturate(_452 + -1.0f)));  // [sem: expr_sat]
    _840 = (_835 * _819);
    _841 = (_835 * _820);
    _842 = (_835 * _821);
  } else {
    _840 = _819;
    _841 = _820;
    _842 = _821;
  }
  _843 = _etcParams.z;
  if (and(_466, (_843 > 0.0f))) {
    _872 = select((_840 <= 0.0031308f), (_840 * 12.92f), (((pow(_840, 0.41666666f)) * 1.055f) + -0.055f));
    _873 = select((_841 <= 0.0031308f), (_841 * 12.92f), (((pow(_841, 0.41666666f)) * 1.055f) + -0.055f));
    _874 = select((_842 <= 0.0031308f), (_842 * 12.92f), (((pow(_842, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _872 = _840;
    _873 = _841;
    _874 = _842;
  }
  if (!(!(_452 >= 1.0f))) {
    _878 = _viewDir.w;
    _879 = (float)((uint)((uint)(_450)));
    if (!(_879 < _878)) {
      _883 = _screenSizeAndInvSize.y;
      if (!(_879 >= (_883 - _878))) {
        _888 = _872;
        _889 = _873;
        _890 = _874;
      } else {
        _888 = 0.0f;
        _889 = 0.0f;
        _890 = 0.0f;
      }
    } else {
      _888 = 0.0f;
      _889 = 0.0f;
      _890 = 0.0f;
    }
  } else {
    _888 = _872;
    _889 = _873;
    _890 = _874;
  }
  _900 = exp2(log2(_888 * 0.0001f) * 0.15930176f);
  _901 = exp2(log2(_889 * 0.0001f) * 0.15930176f);
  _902 = exp2(log2(_890 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_900 * 18.6875f) + 1.0f)) * ((_900 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_901 * 18.6875f) + 1.0f)) * ((_901 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_902 * 18.6875f) + 1.0f)) * ((_902 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _463;
  return SV_Target;
}
