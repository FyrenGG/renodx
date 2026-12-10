struct PostProcessAbyssCommon_CDStruct {
  float _fogDepth;
  float _chromaticShiftValue;
  uint _noiseTex;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_CustomRenderPassDepth : register(t56, space36);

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

struct BindlessParameters_PostProcessAbyssCommon_CD {
  PostProcessAbyssCommon_CDStruct BindlessParameters_PostProcessAbyssCommon_CD;
};

typedef BindlessParameters_PostProcessAbyssCommon_CD BindlessParameters_PostProcessAbyssCommon_CD_t;
ConstantBuffer<BindlessParameters_PostProcessAbyssCommon_CD_t> BindlessParameters_PostProcessAbyssCommon_CD[] : register(b0, space100);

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
  int _19;
  float _21;
  float _22;
  float _23;
  float _26;
  float _28;
  float _30;
  float _31;
  float _32;
  float _33;
  float _35;
  float _36;
  float _37;
  float _38;
  float _40;
  float _41;
  float _42;
  float _43;
  float _45;
  float _46;
  float _47;
  float _48;
  float _64;
  float _68;
  float _69;
  float _70;
  float _72;
  float _73;
  float _74;
  float _75;
  int _76;
  int _83;
  int _84;
  float4 _91;
  float _95;
  int _98;
  int _105;
  int _106;
  float4 _113;
  float _117;
  int _122;
  int _129;
  int _130;
  float4 _137;
  float _140;
  float _141;
  float _143;
  int _146;
  int _153;
  int _154;
  float4 _161;
  float _165;
  int _170;
  int _177;
  int _178;
  float4 _185;
  float _191;
  float _193;
  float _198;
  float _199;
  float _204;
  float _205;
  float _207;
  float _209;
  int _214;
  int _221;
  int _222;
  float4 _229;
  float _236;
  float4 _246;
  float _253;
  float _254;
  float _275;
  float _276;
  float _283;
  float _284;
  float _286;
  float _287;
  float4 _293;
  float _296;
  float _297;
  float _298;
  float _300;
  float _301;
  float _302;
  float _304;
  float _305;
  float _306;
  float _308;
  float _309;
  float _310;
  float _322;
  float _337;
  float _341;
  float _344;
  float _354;
  float _355;
  float _356;
  float _357;
  float _358;
  int _359;
  float _426;
  float _631;
  float _632;
  float _633;
  float _726;
  float _727;
  float _728;
  float _782;
  float _783;
  float _784;
  float _800;
  float _801;
  float _802;
  float _832;
  float _833;
  float _834;
  float _848;
  float _849;
  float _850;
  float _360;
  float4 _369;
  float _376;
  float _377;
  float _378;
  int _381;
  float _391;
  float _403;
  float _410;
  float _411;
  float _412;
  uint _413;
  float _415;
  float _428;
  bool _429;
  float _432;
  float _434;
  float _435;
  float _458;
  float _459;
  float _460;
  float _462;
  float _463;
  float _464;
  float _466;
  float _467;
  float _468;
  float _484;
  float _485;
  float _486;
  float _487;
  float _488;
  float _495;
  float _496;
  float _497;
  float _516;
  float _517;
  float _518;
  float _519;
  float _520;
  float _521;
  float _522;
  float _523;
  float _524;
  float _570;
  float _571;
  float _572;
  float _573;
  float _574;
  float _575;
  float _576;
  float _578;
  int _580;
  float _584;
  float _593;
  float _594;
  float _595;
  float _596;
  float _602;
  float _605;
  float _612;
  float _613;
  float _614;
  float _643;
  float _668;
  float _669;
  float _670;
  float _689;
  float _690;
  float _691;
  float _692;
  float _695;
  float _697;
  float _701;
  float _702;
  float _703;
  float _704;
  float _706;
  float _709;
  float _729;
  float _730;
  float _734;
  float _738;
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
  float _766;
  float _771;
  float _790;
  float _791;
  float _795;
  float _803;
  float _838;
  float _839;
  float _843;
  float _860;
  float _861;
  float _862;
  int __loop_jump_target = -1;
  _19 = _materialIndex;
  _21 = (TEXCOORD.x * 2.0f) + -1.0f;
  _22 = TEXCOORD.y * 2.0f;
  _23 = 1.0f - _22;
  _26 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_depth_sample]
  _28 = max(1e-07f, _26.x);  // [sem: _3__36__0__0__g_depth_sample_derived]
  _30 = _invViewProjRelative[0].x;
  _31 = _invViewProjRelative[1].x;
  _32 = _invViewProjRelative[2].x;
  _33 = _invViewProjRelative[3].x;
  _35 = _invViewProjRelative[0].y;
  _36 = _invViewProjRelative[1].y;
  _37 = _invViewProjRelative[2].y;
  _38 = _invViewProjRelative[3].y;
  _40 = _invViewProjRelative[0].z;
  _41 = _invViewProjRelative[1].z;
  _42 = _invViewProjRelative[2].z;
  _43 = _invViewProjRelative[3].z;
  _45 = _invViewProjRelative[0].w;
  _46 = _invViewProjRelative[1].w;
  _47 = _invViewProjRelative[2].w;
  _48 = _invViewProjRelative[3].w;
  _64 = mad(_43, _28, mad(_38, _23, (_33 * _21))) + _48;
  _68 = -0.0f - ((mad(_40, _28, mad(_35, _23, (_30 * _21))) + _45) / _64);
  _69 = -0.0f - ((mad(_41, _28, mad(_36, _23, (_31 * _21))) + _46) / _64);
  _70 = -0.0f - ((mad(_42, _28, mad(_37, _23, (_32 * _21))) + _47) / _64);
  _72 = rsqrt(dot(float3(_68, _69, _70), float3(_68, _69, _70)));  // [sem: invLength]
  _73 = _72 * _68;
  _74 = _72 * _69;
  _75 = _72 * _70;
  _76 = WaveReadLaneFirst(_19);
  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load]
  _83 = BindlessParameters_PostProcessAbyssCommon_CD[((int)((uint)((uint)(select(((uint)_76 < (uint)170000), _76, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssCommon_CD._noiseTex;
  _84 = WaveReadLaneFirst(_83);  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load_derived]
  _91 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_84 < (uint)65000), _84, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_75, _73));
  _95 = _time.x;
  _98 = WaveReadLaneFirst(_19);
  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load]
  _105 = BindlessParameters_PostProcessAbyssCommon_CD[((int)((uint)((uint)(select(((uint)_98 < (uint)170000), _98, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssCommon_CD._noiseTex;
  _106 = WaveReadLaneFirst(_105);  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load_derived]
  _113 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_106 < (uint)65000), _106, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(_75, ((_95 * 0.05f) + _74)));
  _117 = _time.x;
  _122 = WaveReadLaneFirst(_19);
  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load]
  _129 = BindlessParameters_PostProcessAbyssCommon_CD[((int)((uint)((uint)(select(((uint)_122 < (uint)170000), _122, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssCommon_CD._noiseTex;
  _130 = WaveReadLaneFirst(_129);  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load_derived]
  _137 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_130 < (uint)65000), _130, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_75 * 2.0f), ((_74 - (_117 * 0.1f)) * 2.0f)));
  _140 = _137.x + _113.x;
  _141 = _137.y + _113.y;
  _143 = _time.x;
  _146 = WaveReadLaneFirst(_19);
  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load]
  _153 = BindlessParameters_PostProcessAbyssCommon_CD[((int)((uint)((uint)(select(((uint)_146 < (uint)170000), _146, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssCommon_CD._noiseTex;
  _154 = WaveReadLaneFirst(_153);  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load_derived]
  _161 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_154 < (uint)65000), _154, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2(((_143 * 0.13f) + _74), _73));
  _165 = _time.x;
  _170 = WaveReadLaneFirst(_19);
  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load]
  _177 = BindlessParameters_PostProcessAbyssCommon_CD[((int)((uint)((uint)(select(((uint)_170 < (uint)170000), _170, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssCommon_CD._noiseTex;
  _178 = WaveReadLaneFirst(_177);  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load_derived]
  _185 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_178 < (uint)65000), _178, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((((_165 * 0.1f) + _74) * 2.0f), (_73 * 2.0f)));
  _191 = abs(dot(float3(_73, _74, _75), float3(0.0f, 1.0f, 0.0f)));
  _193 = abs(dot(float3(_73, _74, _75), float3(0.0f, 0.0f, 1.0f)));
  _198 = (_191 * (_91.x - _140)) + _140;
  _199 = (_191 * (_91.y - _141)) + _141;
  _204 = (((_185.x + _161.x) - _198) * _193) + _198;
  _205 = (((_185.y + _161.y) - _199) * _193) + _199;
  _207 = saturate(_26.x * 35.0f);  // [sem: expr_sat]
  _209 = _time.x;
  _214 = WaveReadLaneFirst(_19);
  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load]
  _221 = BindlessParameters_PostProcessAbyssCommon_CD[((int)((uint)((uint)(select(((uint)_214 < (uint)170000), _214, 0))) + (uint)(0)))].BindlessParameters_PostProcessAbyssCommon_CD._noiseTex;
  _222 = WaveReadLaneFirst(_221);  // [sem: bindlessParameters_PostProcessAbyssCommon_CD_load_derived]
  _229 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_222 < (uint)65000), _222, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((TEXCOORD.x - (_209 * 0.01f)), ((_209 * 0.1f) + TEXCOORD.y)));
  _236 = ((_229.x - _204) * _207) + _204;
  // [sem: _3__36__0__0__g_sceneColor_sample]
  _246 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(((TEXCOORD.x + -0.001992157f) + (_236 * 0.004f)), ((TEXCOORD.y + -0.001992157f) + ((lerp(_205, _229.y, _207)) * 0.004f))));
  _253 = (pow(_246.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _254 = (pow(_246.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _275 = _bufferSizeAndInvSize.x;
  _276 = _bufferSizeAndInvSize.y;
  _283 = (float)((int)((int)((_275 + -1.0f) * saturate(TEXCOORD.x))));
  _284 = (float)((int)((int)((_276 + -1.0f) * saturate(TEXCOORD.y))));
  _286 = _customRenderPassSizeInvSize.x;
  _287 = _customRenderPassSizeInvSize.y;
  _293 = __3__36__0__0__g_CustomRenderPassDepth.Load(int3(((int)(_283 * _286)), ((int)(_284 * _287)), 0));  // [sem: _3__36__0__0__g_CustomRenderPassDepth_load]
  _296 = _projToPrevProj[0].x;
  _297 = _projToPrevProj[1].x;
  _298 = _projToPrevProj[3].x;
  _300 = _projToPrevProj[0].y;
  _301 = _projToPrevProj[1].y;
  _302 = _projToPrevProj[3].y;
  _304 = _projToPrevProj[0].z;
  _305 = _projToPrevProj[1].z;
  _306 = _projToPrevProj[3].z;
  _308 = _projToPrevProj[0].w;
  _309 = _projToPrevProj[1].w;
  _310 = _projToPrevProj[3].w;
  _322 = mad(_306, _293.x, mad(_302, _23, (_298 * _21))) + _310;
  _337 = _236 + -0.4f;
  _341 = min(max(((_337 * 6.666667f) + -1.0f), -1.0f), 1.0f);
  _344 = (_337 * 0.020000001f) + -0.003f;
  _354 = _344;
  _355 = _344;
  _356 = 0.0f;
  _357 = 0.0f;
  _358 = 0.0f;
  _359 = 1;
  while(true) {
    _360 = (float)((int)(_359));
    // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _369 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2((TEXCOORD.x - ((_354 * (((((((mad(_304, _293.x, mad(_300, _23, (_296 * _21))) + _308) / _322) - _21) * 2.5f) + -0.5f) + frac(frac(dot(float2(_283, _284), float2(0.06711056f, 0.00583715f))) * 52.982918f)) - (_341 * 8.742278e-08f))) * _360)), (TEXCOORD.y - ((_355 * (((((((mad(_305, _293.x, mad(_301, _23, (_297 * _21))) + _309) / _322) - _23) * 2.5f) + -0.5f) + frac(frac(dot(float2((_283 + 32.665f), (_284 + 11.815f)), float2(0.06711056f, 0.00583715f))) * 52.982918f)) - _341)) * _360))));
    _376 = (_369.x * 0.125f) + _356;
    _377 = (_369.y * 0.125f) + _357;
    _378 = (_369.z * 0.125f) + _358;
    _381 = (int)(_359) + (int)(1);
    if (!(_381 == 8)) {
      _354 = (_354 * 0.9f);
      _355 = (_355 * 0.9f);
      _356 = _376;
      _357 = _377;
      _358 = _378;
      _359 = _381;
      continue;
    }
    break;
    break;
  }
  _391 = (pow(_246.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _403 = dot(float3((exp2(log2(max(0.0f, (_391 + -0.8359375f)) / (18.851562f - (_391 * 18.6875f))) * 6.277395f) * 10000.0f), (exp2(log2(max(0.0f, (_253 + -0.8359375f)) / (18.851562f - (_253 * 18.6875f))) * 6.277395f) * 10000.0f), (exp2(log2(max(0.0f, (_254 + -0.8359375f)) / (18.851562f - (_254 * 18.6875f))) * 6.277395f) * 10000.0f)), float3(0.2126f, 0.7152f, 0.0722f)) * 0.3f;
  _410 = ((_403 - _376) * 0.2f) + _376;
  _411 = ((_403 - _377) * 0.2f) + _377;
  _412 = ((_403 - _378) * 0.2f) + _378;
  _413 = (uint)(SV_Position.y);
  _415 = _etcParams.y;
  if (_415 == 1.0f) {
    _426 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _413, 0)))).x) & 127)))) + 0.5f);
  } else {
    _426 = 0.0f;
  }
  _428 = _localToneMappingParams.w;
  _429 = (_428 > 0.0f);
  if (_429) {
    _432 = _exposure0.x;
    _434 = _userImageAdjust.z;
    _435 = _434 * _432;
    _458 = _slopeParams.x;
    _459 = _slopeParams.y;
    _460 = _slopeParams.z;
    _462 = _offsetParams.x;
    _463 = _offsetParams.y;
    _464 = _offsetParams.z;
    _466 = _powerParams.x;
    _467 = _powerParams.y;
    _468 = _powerParams.z;
    _484 = exp2(log2(max(0.0f, (((_435 * max(0.0f, (((_410 * 1.70505f) - (_411 * 0.62179f)) - (_412 * 0.08326f)))) * _458) + _462))) * _466);
    _485 = exp2(log2(max(0.0f, (((max(0.0f, (((_411 * 1.1408f) - (_410 * 0.13026f)) - (_412 * 0.01055f))) * _435) * _459) + _463))) * _467);
    _486 = exp2(log2(max(0.0f, (((max(0.0f, (((_410 * -0.024f) - (_411 * 0.12897f)) + (_412 * 1.15297f))) * _435) * _460) + _464))) * _468);
    _487 = _powerParams.w;
    _488 = dot(float3(_484, _485, _486), float3(0.212671f, 0.71516f, 0.072169f));
    _495 = ((_484 - _488) * _487) + _488;
    _496 = ((_485 - _488) * _487) + _488;
    _497 = ((_486 - _488) * _487) + _488;
    _516 = min(max(log2(mad(_497, 0.079223745f, mad(_496, 0.0784336f, (_495 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _517 = min(max(log2(mad(_497, 0.07916613f, mad(_496, 0.87846863f, (_495 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _518 = min(max(log2(mad(_497, 0.879143f, mad(_496, 0.0784336f, (_495 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _519 = _516 * 0.060606062f;
    _520 = _517 * 0.060606062f;
    _521 = _518 * 0.060606062f;
    _522 = _519 * _519;
    _523 = _520 * _520;
    _524 = _521 * _521;
    _570 = min(0.0f, (-0.0f - (((_516 * 0.0072181816f) + ((_522 * 0.4298f) + (((_522 * _522) * ((31.96f - (_516 * 2.4327273f)) + (_522 * 15.5f))) - ((_516 * 0.41624245f) * _522)))) + -0.00232f)));
    _571 = min(0.0f, (-0.0f - (((_517 * 0.0072181816f) + ((_523 * 0.4298f) + (((_523 * _523) * ((31.96f - (_517 * 2.4327273f)) + (_523 * 15.5f))) - ((_517 * 0.41624245f) * _523)))) + -0.00232f)));
    _572 = min(0.0f, (-0.0f - (((_518 * 0.0072181816f) + ((_524 * 0.4298f) + (((_524 * _524) * ((31.96f - (_518 * 2.4327273f)) + (_524 * 15.5f))) - ((_518 * 0.41624245f) * _524)))) + -0.00232f)));
    _573 = -0.0f - _570;
    _574 = -0.0f - _571;
    _575 = -0.0f - _572;
    _576 = dot(float3(_573, _574, _575), float3(0.2126f, 0.7152f, 0.0722f));
    _578 = _exposure2.x;
    _580 = _nightToneParm;
    if (_580 == 1) {
      _584 = _time.w;
      _593 = exp2(exp2(log2(abs((_584 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _594 = -0.79999995f / _593;
      _595 = -1.2f / _593;
      _596 = 0.20000005f / _593;
      _602 = saturate((_578 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _605 = saturate((_578 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _612 = (_594 + 1.4f) + (_605 * (-0.39999998f - _594));
      _613 = (_595 + 1.6f) + (_605 * (-0.6f - _595));
      _614 = (_596 + 0.9f) + (_605 * (0.5f - _596));
      _631 = (lerp(_613, 1.2f, _602));  // [sem: blended]
      _632 = (lerp(_612, 1.0f, _602));  // [sem: blended]
      _633 = (lerp(_614, 1.4f, _602));  // [sem: blended]
    } else {
      _631 = ((saturate((_578 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _632 = 1.0f;  // [sem: blended]
      _633 = 1.4f;  // [sem: blended]
    }
    _643 = 1.0f - _631;
    _668 = ((exp2(log2(((saturate((_570 * _570) * _573) * _643) + _631) * _573) * _632) - _576) * _633) + _576;
    _669 = ((exp2(log2(((saturate((_571 * _571) * _574) * _643) + _631) * _574) * _632) - _576) * _633) + _576;
    _670 = ((exp2(log2(((saturate((_572 * _572) * _575) * _643) + _631) * _575) * _632) - _576) * _633) + _576;
    _689 = saturate(exp2(log2(mad(_670, -0.09902974f, mad(_669, -0.09802088f, (_668 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _690 = saturate(exp2(log2(mad(_670, -0.098961174f, mad(_669, 1.1519032f, (_668 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _691 = saturate(exp2(log2(mad(_670, 1.1510737f, mad(_669, -0.09804345f, (_668 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _692 = _etcParams.z;
    if (_692 == 0.0f) {
      _695 = _etcParams.w;
      _697 = 1.0f - abs(_695);
      _701 = saturate(_695);  // [sem: _695_sat]
      _702 = (_697 * _689) + _701;
      _703 = (_697 * _690) + _701;
      _704 = (_697 * _691) + _701;
      _706 = _colorGradingParams.w;
      if (_706 > 0.0f) {
        _709 = saturate(_706);  // [sem: _706_sat]
        _726 = (((max(0.0f, (1.0f - _702)) - _702) * _709) + _702);
        _727 = (((max(0.0f, (1.0f - _703)) - _703) * _709) + _703);
        _728 = (((max(0.0f, (1.0f - _704)) - _704) * _709) + _704);
      } else {
        _726 = _702;
        _727 = _703;
        _728 = _704;
      }
      _729 = _userImageAdjust.x;
      _730 = _userImageAdjust.y;
      _734 = _730 + 1.0f;
      _738 = _729 + 0.5f;
      _739 = ((_726 + -0.5f) * _734) + _738;
      _740 = ((_727 + -0.5f) * _734) + _738;
      _741 = ((_728 + -0.5f) * _734) + _738;
      _743 = _colorBlind0.x;
      _744 = _colorBlind0.y;
      _745 = _colorBlind0.z;
      _747 = _colorBlind1.x;
      _748 = _colorBlind1.y;
      _749 = _colorBlind1.z;
      _751 = _colorBlind2.x;
      _752 = _colorBlind2.y;
      _753 = _colorBlind2.z;
      _766 = _userImageAdjust.w;
      _771 = 2.2f / ((min(max(_766, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _782 = exp2(log2(saturate(mad(_745, _741, mad(_744, _740, (_743 * _739))))) * _771);
      _783 = exp2(log2(saturate(mad(_749, _741, mad(_748, _740, (_747 * _739))))) * _771);
      _784 = exp2(log2(saturate(mad(_753, _741, mad(_752, _740, (_751 * _739))))) * _771);
    } else {
      _782 = _689;
      _783 = _690;
      _784 = _691;
    }
  } else {
    _782 = _410;
    _783 = _411;
    _784 = _412;
  }
  if (_415 > 1.0f) {
    _790 = abs(_21);
    _791 = abs(_22 + -1.0f);
    _795 = saturate(1.0f - (dot(float2(_790, _791), float2(_790, _791)) * saturate(_415 + -1.0f)));  // [sem: expr_sat]
    _800 = (_795 * _782);
    _801 = (_795 * _783);
    _802 = (_795 * _784);
  } else {
    _800 = _782;
    _801 = _783;
    _802 = _784;
  }
  _803 = _etcParams.z;
  if (and(_429, (_803 > 0.0f))) {
    _832 = select((_800 <= 0.0031308f), (_800 * 12.92f), (((pow(_800, 0.41666666f)) * 1.055f) + -0.055f));
    _833 = select((_801 <= 0.0031308f), (_801 * 12.92f), (((pow(_801, 0.41666666f)) * 1.055f) + -0.055f));
    _834 = select((_802 <= 0.0031308f), (_802 * 12.92f), (((pow(_802, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _832 = _800;
    _833 = _801;
    _834 = _802;
  }
  if (!(!(_415 >= 1.0f))) {
    _838 = _viewDir.w;
    _839 = (float)((uint)((uint)(_413)));
    if (!(_839 < _838)) {
      _843 = _screenSizeAndInvSize.y;
      if (!(_839 >= (_843 - _838))) {
        _848 = _832;
        _849 = _833;
        _850 = _834;
      } else {
        _848 = 0.0f;
        _849 = 0.0f;
        _850 = 0.0f;
      }
    } else {
      _848 = 0.0f;
      _849 = 0.0f;
      _850 = 0.0f;
    }
  } else {
    _848 = _832;
    _849 = _833;
    _850 = _834;
  }
  _860 = exp2(log2(_848 * 0.0001f) * 0.15930176f);
  _861 = exp2(log2(_849 * 0.0001f) * 0.15930176f);
  _862 = exp2(log2(_850 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_860 * 18.6875f) + 1.0f)) * ((_860 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_861 * 18.6875f) + 1.0f)) * ((_861 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_862 * 18.6875f) + 1.0f)) * ((_862 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _426;
  return SV_Target;
}
