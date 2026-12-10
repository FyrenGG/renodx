struct PostProcessDamageStruct {
  uint _bloodColor;
  float _bloodRatio;
  uint _dirtTexture;
  uint _dirtMaskTexture;
  float _dirtRatio1;
  float _dirtRatio2;
  float _dirtRatio3;
  uint _waterNormalTexture;
  uint _waterMaskTexture;
  float _waterRatio1;
  float _waterRatio2;
  float _waterRatio3;
  float _isDead;
  float _isBloodEffect;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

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

cbuffer __3__1__0__0__PostProcessMaterialIndex : register(b2, space1) {
  int _materialIndex : packoffset(c000.x);
  int _passIndex : packoffset(c000.y);
};

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b45, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};

struct BindlessParameters_PostProcessDamage {
  PostProcessDamageStruct BindlessParameters_PostProcessDamage;
};

typedef BindlessParameters_PostProcessDamage BindlessParameters_PostProcessDamage_t;
ConstantBuffer<BindlessParameters_PostProcessDamage_t> BindlessParameters_PostProcessDamage[] : register(b0, space100);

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
  float _19;
  int _21;
  int _22;
  int _29;
  int _30;
  float4 _37;
  int _40;
  int _47;
  int _48;
  float4 _55;
  int _59;
  float _66;
  float _67;
  int _68;
  float _75;
  float _76;
  int _77;
  float _84;
  float _85;
  float _86;
  float4 _99;
  float _109;
  float _110;
  float _111;
  float _136;
  float _137;
  float _138;
  int _139;
  float _146;
  float _147;
  float _148;
  float _155;
  float _156;
  float _157;
  float _160;
  float _163;
  int _167;
  int _174;
  int _175;
  float _178;
  float _181;
  float _183;
  float _208;
  int _211;
  float _218;
  float _219;
  int _221;
  bool _225;
  float _226;
  int _230;
  int _237;
  int _238;
  float4 _245;
  int _250;
  int _257;
  int _258;
  float4 _265;
  int _269;
  float _276;
  float _277;
  int _278;
  float _285;
  float _286;
  int _287;
  float _294;
  float _295;
  float _297;
  float _304;
  float _305;
  float _306;
  int _307;
  float _314;
  float _315;
  float _316;
  float _326;
  float _327;
  float _328;
  uint _329;
  float _331;
  float _343;
  float _548;
  float _549;
  float _550;
  float _643;
  float _644;
  float _645;
  float _699;
  float _700;
  float _701;
  float _714;
  float _715;
  float _716;
  float _746;
  float _747;
  float _748;
  float _762;
  float _763;
  float _764;
  float _345;
  bool _346;
  float _349;
  float _351;
  float _352;
  float _375;
  float _376;
  float _377;
  float _379;
  float _380;
  float _381;
  float _383;
  float _384;
  float _385;
  float _401;
  float _402;
  float _403;
  float _404;
  float _405;
  float _412;
  float _413;
  float _414;
  float _433;
  float _434;
  float _435;
  float _436;
  float _437;
  float _438;
  float _439;
  float _440;
  float _441;
  float _487;
  float _488;
  float _489;
  float _490;
  float _491;
  float _492;
  float _493;
  float _495;
  int _497;
  float _501;
  float _510;
  float _511;
  float _512;
  float _513;
  float _519;
  float _522;
  float _529;
  float _530;
  float _531;
  float _560;
  float _585;
  float _586;
  float _587;
  float _606;
  float _607;
  float _608;
  float _609;
  float _612;
  float _614;
  float _618;
  float _619;
  float _620;
  float _621;
  float _623;
  float _626;
  float _646;
  float _647;
  float _651;
  float _655;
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
  float _683;
  float _688;
  float _709;
  float _717;
  float _752;
  float _753;
  float _757;
  float _774;
  float _775;
  float _776;
  _19 = _postProcessParams.x;
  _21 = _materialIndex;
  _22 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessDamage_load]
  _29 = BindlessParameters_PostProcessDamage[((int)((uint)((uint)(select(((uint)_22 < (uint)170000), _22, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamage._waterNormalTexture;
  _30 = WaveReadLaneFirst(_29);  // [sem: bindlessParameters_PostProcessDamage_load_derived]
  _37 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_30 < (uint)65000), _30, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
  _40 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessDamage_load]
  _47 = BindlessParameters_PostProcessDamage[((int)((uint)((uint)(select(((uint)_40 < (uint)170000), _40, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamage._waterMaskTexture;
  _48 = WaveReadLaneFirst(_47);  // [sem: bindlessParameters_PostProcessDamage_load_derived]
  _55 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_48 < (uint)65000), _48, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
  _59 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessDamage_load]
  _66 = BindlessParameters_PostProcessDamage[((int)((uint)((uint)(select(((uint)_59 < (uint)170000), _59, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamage._waterRatio1;
  _67 = WaveReadLaneFirst(_66);  // [sem: bindlessParameters_PostProcessDamage_load_derived]
  _68 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessDamage_load]
  _75 = BindlessParameters_PostProcessDamage[((int)((uint)((uint)(select(((uint)_68 < (uint)170000), _68, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamage._waterRatio2;
  _76 = WaveReadLaneFirst(_75);  // [sem: bindlessParameters_PostProcessDamage_load_derived]
  _77 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessDamage_load]
  _84 = BindlessParameters_PostProcessDamage[((int)((uint)((uint)(select(((uint)_77 < (uint)170000), _77, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamage._waterRatio3;
  _85 = WaveReadLaneFirst(_84);  // [sem: bindlessParameters_PostProcessDamage_load_derived]
  _86 = dot(float3(_55.x, _55.y, _55.z), float3(_67, _76, _85));
  // [sem: _3__36__0__0__g_sceneColor_sample]
  _99 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2(abs((_86 * ((_37.x * 0.2f) + -0.09960785f)) + TEXCOORD.x), abs(TEXCOORD.y - (_86 * ((_37.y * 0.2f) + -0.09960785f)))));
  _109 = (pow(_99.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _110 = (pow(_99.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _111 = (pow(_99.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _136 = exp2(log2(max(0.0f, (_109 + -0.8359375f)) / (18.851562f - (_109 * 18.6875f))) * 6.277395f) * 10000.0f;
  _137 = exp2(log2(max(0.0f, (_110 + -0.8359375f)) / (18.851562f - (_110 * 18.6875f))) * 6.277395f) * 10000.0f;
  _138 = exp2(log2(max(0.0f, (_111 + -0.8359375f)) / (18.851562f - (_111 * 18.6875f))) * 6.277395f) * 10000.0f;
  _139 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessDamage_load]
  _146 = BindlessParameters_PostProcessDamage[((int)((uint)((uint)(select(((uint)_139 < (uint)170000), _139, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamage._isDead;
  _147 = WaveReadLaneFirst(_146);  // [sem: bindlessParameters_PostProcessDamage_load_derived]
  _148 = dot(float3(_136, _137, _138), float3(0.2627f, 0.678f, 0.0593f));
  _155 = ((_148 - _136) * _147) + _136;
  _156 = ((_148 - _137) * _147) + _137;
  _157 = ((_148 - _138) * _147) + _138;
  _160 = abs((TEXCOORD.x * 2.0f) + -1.0f);
  _163 = abs((TEXCOORD.y * 2.0f) + -1.0f);
  _167 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessDamage_load]
  _174 = BindlessParameters_PostProcessDamage[((int)((uint)((uint)(select(((uint)_167 < (uint)170000), _167, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamage._bloodColor;
  _175 = WaveReadLaneFirst(_174);  // [sem: bindlessParameters_PostProcessDamage_load_derived]
  _178 = (float)((uint)((uint)(((uint)((uint)(_175)) >> 16) & 255)));
  _181 = (float)((uint)((uint)(((uint)((uint)(_175)) >> 8) & 255)));
  _183 = (float)((uint)((uint)(_175 & 255)));
  _208 = select(((_178 * 0.003921569f) < 0.04045f), (_178 * 0.000303527f), exp2(log2((_178 * 0.003717127f) + 0.052132703f) * 2.4f));
  _211 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessDamage_load]
  _218 = BindlessParameters_PostProcessDamage[((int)((uint)((uint)(select(((uint)_211 < (uint)170000), _211, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamage._isBloodEffect;
  _219 = WaveReadLaneFirst(_218);  // [sem: bindlessParameters_PostProcessDamage_load_derived]
  _221 = _isPhotosensitiveMode_isAllolwBlood;
  _225 = and((_219 > 0.001f), ((_221 & 1) == 0));
  _226 = _208 * 0.4f;
  _230 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessDamage_load]
  _237 = BindlessParameters_PostProcessDamage[((int)((uint)((uint)(select(((uint)_230 < (uint)170000), _230, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamage._dirtTexture;
  _238 = WaveReadLaneFirst(_237);  // [sem: bindlessParameters_PostProcessDamage_load_derived]
  _245 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_238 < (uint)65000), _238, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
  _250 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessDamage_load]
  _257 = BindlessParameters_PostProcessDamage[((int)((uint)((uint)(select(((uint)_250 < (uint)170000), _250, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamage._dirtMaskTexture;
  _258 = WaveReadLaneFirst(_257);  // [sem: bindlessParameters_PostProcessDamage_load_derived]
  _265 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_258 < (uint)65000), _258, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
  _269 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessDamage_load]
  _276 = BindlessParameters_PostProcessDamage[((int)((uint)((uint)(select(((uint)_269 < (uint)170000), _269, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamage._dirtRatio1;
  _277 = WaveReadLaneFirst(_276);  // [sem: bindlessParameters_PostProcessDamage_load_derived]
  _278 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessDamage_load]
  _285 = BindlessParameters_PostProcessDamage[((int)((uint)((uint)(select(((uint)_278 < (uint)170000), _278, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamage._dirtRatio2;
  _286 = WaveReadLaneFirst(_285);  // [sem: bindlessParameters_PostProcessDamage_load_derived]
  _287 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessDamage_load]
  _294 = BindlessParameters_PostProcessDamage[((int)((uint)((uint)(select(((uint)_287 < (uint)170000), _287, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamage._dirtRatio3;
  _295 = WaveReadLaneFirst(_294);  // [sem: bindlessParameters_PostProcessDamage_load_derived]
  _297 = dot(float3(_265.x, _265.y, _265.z), float3(_277, _286, _295)) * _245.w;
  _304 = (_297 * (_245.x - _155)) + _155;
  _305 = (_297 * (_245.y - _156)) + _156;
  _306 = (_297 * (_245.z - _157)) + _157;
  _307 = WaveReadLaneFirst(_21);
  // [sem: bindlessParameters_PostProcessDamage_load]
  _314 = BindlessParameters_PostProcessDamage[((int)((uint)((uint)(select(((uint)_307 < (uint)170000), _307, 0))) + (uint)(0)))].BindlessParameters_PostProcessDamage._bloodRatio;
  _315 = WaveReadLaneFirst(_314);  // [sem: bindlessParameters_PostProcessDamage_load_derived]
  _316 = _315 * max((_160 * _160), (_163 * _163));
  _326 = _304 - ((_304 * (1.0f - select(_225, _226, _208))) * _316);
  _327 = _305 - ((_305 * (1.0f - select(_225, _226, select(((_181 * 0.003921569f) < 0.04045f), (_181 * 0.000303527f), exp2(log2((_181 * 0.003717127f) + 0.052132703f) * 2.4f))))) * _316);
  _328 = _306 - ((_306 * (1.0f - select(_225, _226, select(((_183 * 0.003921569f) < 0.04045f), (_183 * 0.000303527f), exp2(log2((_183 * 0.003717127f) + 0.052132703f) * 2.4f))))) * _316);
  _329 = (uint)(SV_Position.y);
  _331 = _etcParams.y;
  if (_331 == 1.0f) {
    _343 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _329, 0)))).x) & 127)))) + 0.5f);
  } else {
    _343 = _19;
  }
  _345 = _localToneMappingParams.w;
  _346 = (_345 > 0.0f);
  if (_346) {
    _349 = _exposure0.x;
    _351 = _userImageAdjust.z;
    _352 = _351 * _349;
    _375 = _slopeParams.x;
    _376 = _slopeParams.y;
    _377 = _slopeParams.z;
    _379 = _offsetParams.x;
    _380 = _offsetParams.y;
    _381 = _offsetParams.z;
    _383 = _powerParams.x;
    _384 = _powerParams.y;
    _385 = _powerParams.z;
    _401 = exp2(log2(max(0.0f, (((_352 * max(0.0f, (((_326 * 1.70505f) - (_327 * 0.62179f)) - (_328 * 0.08326f)))) * _375) + _379))) * _383);
    _402 = exp2(log2(max(0.0f, (((max(0.0f, (((_327 * 1.1408f) - (_326 * 0.13026f)) - (_328 * 0.01055f))) * _352) * _376) + _380))) * _384);
    _403 = exp2(log2(max(0.0f, (((max(0.0f, (((_326 * -0.024f) - (_327 * 0.12897f)) + (_328 * 1.15297f))) * _352) * _377) + _381))) * _385);
    _404 = _powerParams.w;
    _405 = dot(float3(_401, _402, _403), float3(0.212671f, 0.71516f, 0.072169f));
    _412 = ((_401 - _405) * _404) + _405;
    _413 = ((_402 - _405) * _404) + _405;
    _414 = ((_403 - _405) * _404) + _405;
    _433 = min(max(log2(mad(_414, 0.079223745f, mad(_413, 0.0784336f, (_412 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _434 = min(max(log2(mad(_414, 0.07916613f, mad(_413, 0.87846863f, (_412 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _435 = min(max(log2(mad(_414, 0.879143f, mad(_413, 0.0784336f, (_412 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _436 = _433 * 0.060606062f;
    _437 = _434 * 0.060606062f;
    _438 = _435 * 0.060606062f;
    _439 = _436 * _436;
    _440 = _437 * _437;
    _441 = _438 * _438;
    _487 = min(0.0f, (-0.0f - (((_433 * 0.0072181816f) + ((_439 * 0.4298f) + (((_439 * _439) * ((31.96f - (_433 * 2.4327273f)) + (_439 * 15.5f))) - ((_433 * 0.41624245f) * _439)))) + -0.00232f)));
    _488 = min(0.0f, (-0.0f - (((_434 * 0.0072181816f) + ((_440 * 0.4298f) + (((_440 * _440) * ((31.96f - (_434 * 2.4327273f)) + (_440 * 15.5f))) - ((_434 * 0.41624245f) * _440)))) + -0.00232f)));
    _489 = min(0.0f, (-0.0f - (((_435 * 0.0072181816f) + ((_441 * 0.4298f) + (((_441 * _441) * ((31.96f - (_435 * 2.4327273f)) + (_441 * 15.5f))) - ((_435 * 0.41624245f) * _441)))) + -0.00232f)));
    _490 = -0.0f - _487;
    _491 = -0.0f - _488;
    _492 = -0.0f - _489;
    _493 = dot(float3(_490, _491, _492), float3(0.2126f, 0.7152f, 0.0722f));
    _495 = _exposure2.x;
    _497 = _nightToneParm;
    if (_497 == 1) {
      _501 = _time.w;
      _510 = exp2(exp2(log2(abs((_501 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _511 = -0.79999995f / _510;
      _512 = -1.2f / _510;
      _513 = 0.20000005f / _510;
      _519 = saturate((_495 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _522 = saturate((_495 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _529 = (_511 + 1.4f) + (_522 * (-0.39999998f - _511));
      _530 = (_512 + 1.6f) + (_522 * (-0.6f - _512));
      _531 = (_513 + 0.9f) + (_522 * (0.5f - _513));
      _548 = (lerp(_530, 1.2f, _519));  // [sem: blended]
      _549 = (lerp(_529, 1.0f, _519));  // [sem: blended]
      _550 = (lerp(_531, 1.4f, _519));  // [sem: blended]
    } else {
      _548 = ((saturate((_495 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _549 = 1.0f;  // [sem: blended]
      _550 = 1.4f;  // [sem: blended]
    }
    _560 = 1.0f - _548;
    _585 = ((exp2(log2(((saturate((_487 * _487) * _490) * _560) + _548) * _490) * _549) - _493) * _550) + _493;
    _586 = ((exp2(log2(((saturate((_488 * _488) * _491) * _560) + _548) * _491) * _549) - _493) * _550) + _493;
    _587 = ((exp2(log2(((saturate((_489 * _489) * _492) * _560) + _548) * _492) * _549) - _493) * _550) + _493;
    _606 = saturate(exp2(log2(mad(_587, -0.09902974f, mad(_586, -0.09802088f, (_585 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _607 = saturate(exp2(log2(mad(_587, -0.098961174f, mad(_586, 1.1519032f, (_585 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _608 = saturate(exp2(log2(mad(_587, 1.1510737f, mad(_586, -0.09804345f, (_585 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _609 = _etcParams.z;
    if (_609 == 0.0f) {
      _612 = _etcParams.w;
      _614 = 1.0f - abs(_612);
      _618 = saturate(_612);  // [sem: _612_sat]
      _619 = (_614 * _606) + _618;
      _620 = (_614 * _607) + _618;
      _621 = (_614 * _608) + _618;
      _623 = _colorGradingParams.w;
      if (_623 > 0.0f) {
        _626 = saturate(_623);  // [sem: _623_sat]
        _643 = (((max(0.0f, (1.0f - _619)) - _619) * _626) + _619);
        _644 = (((max(0.0f, (1.0f - _620)) - _620) * _626) + _620);
        _645 = (((max(0.0f, (1.0f - _621)) - _621) * _626) + _621);
      } else {
        _643 = _619;
        _644 = _620;
        _645 = _621;
      }
      _646 = _userImageAdjust.x;
      _647 = _userImageAdjust.y;
      _651 = _647 + 1.0f;
      _655 = _646 + 0.5f;
      _656 = ((_643 + -0.5f) * _651) + _655;
      _657 = ((_644 + -0.5f) * _651) + _655;
      _658 = ((_645 + -0.5f) * _651) + _655;
      _660 = _colorBlind0.x;
      _661 = _colorBlind0.y;
      _662 = _colorBlind0.z;
      _664 = _colorBlind1.x;
      _665 = _colorBlind1.y;
      _666 = _colorBlind1.z;
      _668 = _colorBlind2.x;
      _669 = _colorBlind2.y;
      _670 = _colorBlind2.z;
      _683 = _userImageAdjust.w;
      _688 = 2.2f / ((min(max(_683, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _699 = exp2(log2(saturate(mad(_662, _658, mad(_661, _657, (_660 * _656))))) * _688);
      _700 = exp2(log2(saturate(mad(_666, _658, mad(_665, _657, (_664 * _656))))) * _688);
      _701 = exp2(log2(saturate(mad(_670, _658, mad(_669, _657, (_668 * _656))))) * _688);
    } else {
      _699 = _606;
      _700 = _607;
      _701 = _608;
    }
  } else {
    _699 = _326;
    _700 = _327;
    _701 = _328;
  }
  if (_331 > 1.0f) {
    _709 = saturate(1.0f - (dot(float2(_160, _163), float2(_160, _163)) * saturate(_331 + -1.0f)));  // [sem: expr_sat]
    _714 = (_709 * _699);
    _715 = (_709 * _700);
    _716 = (_709 * _701);
  } else {
    _714 = _699;
    _715 = _700;
    _716 = _701;
  }
  _717 = _etcParams.z;
  if (and(_346, (_717 > 0.0f))) {
    _746 = select((_714 <= 0.0031308f), (_714 * 12.92f), (((pow(_714, 0.41666666f)) * 1.055f) + -0.055f));
    _747 = select((_715 <= 0.0031308f), (_715 * 12.92f), (((pow(_715, 0.41666666f)) * 1.055f) + -0.055f));
    _748 = select((_716 <= 0.0031308f), (_716 * 12.92f), (((pow(_716, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _746 = _714;
    _747 = _715;
    _748 = _716;
  }
  if (!(!(_331 >= 1.0f))) {
    _752 = _viewDir.w;
    _753 = (float)((uint)((uint)(_329)));
    if (!(_753 < _752)) {
      _757 = _screenSizeAndInvSize.y;
      if (!(_753 >= (_757 - _752))) {
        _762 = _746;
        _763 = _747;
        _764 = _748;
      } else {
        _762 = 0.0f;
        _763 = 0.0f;
        _764 = 0.0f;
      }
    } else {
      _762 = 0.0f;
      _763 = 0.0f;
      _764 = 0.0f;
    }
  } else {
    _762 = _746;
    _763 = _747;
    _764 = _748;
  }
  _774 = exp2(log2(_762 * 0.0001f) * 0.15930176f);
  _775 = exp2(log2(_763 * 0.0001f) * 0.15930176f);
  _776 = exp2(log2(_764 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_774 * 18.6875f) + 1.0f)) * ((_774 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_775 * 18.6875f) + 1.0f)) * ((_775 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_776 * 18.6875f) + 1.0f)) * ((_776 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _343;
  return SV_Target;
}
