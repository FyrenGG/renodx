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
  float _50;
  float _51;
  float _52;
  float _77;
  float _78;
  float _79;
  int _80;
  float _87;
  float _88;
  int _89;
  float _96;
  float _97;
  float _100;
  float _103;
  float _104;
  int _108;
  float _115;
  float _116;
  int _125;
  float _132;
  float _133;
  int _134;
  float _141;
  float _142;
  int _143;
  float _150;
  float _151;
  float _153;
  float _154;
  float _157;
  float4 _162;
  float4 _173;
  float _178;
  int _179;
  float _186;
  float _187;
  float _192;
  float _193;
  float _200;
  float _201;
  float _202;
  float4 _209;
  float _219;
  float _220;
  float _221;
  float _252;
  int _262;
  float _269;
  float _270;
  float _271;
  float _272;
  float _273;
  float _274;
  int _299;
  float _306;
  float _307;
  int _312;
  float _319;
  float _320;
  int _322;
  float _329;
  float _330;
  int _331;
  float _338;
  float _339;
  float _346;
  float _356;
  float _357;
  float _358;
  uint _359;
  float _361;
  float _373;
  float _578;
  float _579;
  float _580;
  float _673;
  float _674;
  float _675;
  float _729;
  float _730;
  float _731;
  float _750;
  float _751;
  float _752;
  float _782;
  float _783;
  float _784;
  float _798;
  float _799;
  float _800;
  float _375;
  bool _376;
  float _379;
  float _381;
  float _382;
  float _405;
  float _406;
  float _407;
  float _409;
  float _410;
  float _411;
  float _413;
  float _414;
  float _415;
  float _431;
  float _432;
  float _433;
  float _434;
  float _435;
  float _442;
  float _443;
  float _444;
  float _463;
  float _464;
  float _465;
  float _466;
  float _467;
  float _468;
  float _469;
  float _470;
  float _471;
  float _517;
  float _518;
  float _519;
  float _520;
  float _521;
  float _522;
  float _523;
  float _525;
  int _527;
  float _531;
  float _540;
  float _541;
  float _542;
  float _543;
  float _549;
  float _552;
  float _559;
  float _560;
  float _561;
  float _590;
  float _615;
  float _616;
  float _617;
  float _636;
  float _637;
  float _638;
  float _639;
  float _642;
  float _644;
  float _648;
  float _649;
  float _650;
  float _651;
  float _653;
  float _656;
  float _676;
  float _677;
  float _681;
  float _685;
  float _686;
  float _687;
  float _688;
  float _690;
  float _691;
  float _692;
  float _694;
  float _695;
  float _696;
  float _698;
  float _699;
  float _700;
  float _713;
  float _718;
  float _740;
  float _741;
  float _745;
  float _753;
  float _788;
  float _789;
  float _793;
  float _810;
  float _811;
  float _812;
  _21 = _postProcessParams.x;
  _23 = _materialIndex;
  _25 = _srcTargetSizeAndInv.x;
  _26 = _srcTargetSizeAndInv.y;
  _27 = TEXCOORD.x + -0.5f;
  _28 = TEXCOORD.y + -0.5f;
  _37 = saturate(min(((0.5f - abs(_27)) * _25), ((0.5f - abs(_28)) * _26)) * 0.05f);  // [sem: expr_sat]
  _40 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _50 = (pow(_40.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _51 = (pow(_40.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _52 = (pow(_40.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _77 = exp2(log2(max(0.0f, (_50 + -0.8359375f)) / (18.851562f - (_50 * 18.6875f))) * 6.277395f) * 10000.0f;
  _78 = exp2(log2(max(0.0f, (_51 + -0.8359375f)) / (18.851562f - (_51 * 18.6875f))) * 6.277395f) * 10000.0f;
  _79 = exp2(log2(max(0.0f, (_52 + -0.8359375f)) / (18.851562f - (_52 * 18.6875f))) * 6.277395f) * 10000.0f;
  _80 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _87 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_80 < (uint)170000), _80, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._distortionDensity;
  _88 = WaveReadLaneFirst(_87);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _89 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _96 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_89 < (uint)170000), _89, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._distortionScale;
  _97 = WaveReadLaneFirst(_96);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _100 = _time.x;
  _103 = _97 * 0.01f;
  _104 = cos(_100 + (_88 * TEXCOORD.x)) * _103;
  _108 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _115 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_108 < (uint)170000), _108, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._distortionSpeed;
  _116 = WaveReadLaneFirst(_115);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _125 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _132 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_125 < (uint)170000), _125, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._panningWidth;
  _133 = WaveReadLaneFirst(_132);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _134 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _141 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_134 < (uint)170000), _134, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._blendBias;
  _142 = WaveReadLaneFirst(_141);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _143 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _150 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_143 < (uint)170000), _143, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._panningSpeed;
  _151 = WaveReadLaneFirst(_150);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _153 = _time.x;
  _154 = _153 * _151;
  _157 = _133 * -0.01f;
  // [sem: _3__36__0__0__g_sceneColor_sample]
  _162 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, ((sin(_154 * 0.8975979f) * _157) + TEXCOORD.y)));
  // [sem: _3__36__0__0__g_sceneColor_sample]
  _173 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, (((_133 * 0.01f) * sin(_154 * 2.0943952f)) + TEXCOORD.y)));
  _178 = _time.x;
  _179 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _186 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_179 < (uint)170000), _179, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._changeSpeed;
  _187 = WaveReadLaneFirst(_186);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _192 = min(max((sin(_187 * _178) * 2.0f), 0.0f), 1.0f);
  _193 = _192 * _142;
  _200 = (_193 * (_173.x - _162.x)) + _162.x;
  _201 = (_193 * (_173.y - _162.y)) + _162.y;
  _202 = (_193 * (_173.z - _162.z)) + _162.z;
  // [sem: _3__36__0__0__g_sceneColor_sample]
  _209 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2(((sin(_154 * 1.2566371f) * _157) + ((_104 * _37) + TEXCOORD.x)), (((_103 * _37) * sin((_116 * _100) + (((TEXCOORD.y + TEXCOORD.x) + _104) * _88))) + TEXCOORD.y)));
  _219 = (pow(_209.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _220 = (pow(_209.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _221 = (pow(_209.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _252 = min(max((1.0f - _192), 0.0f), 1.0f) * _142;
  _262 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _269 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_262 < (uint)170000), _262, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._colorTint.x;
  // [sem: bindlessParameters_PostProcessDrug_load]
  _270 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_262 < (uint)170000), _262, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._colorTint.y;
  // [sem: bindlessParameters_PostProcessDrug_load]
  _271 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_262 < (uint)170000), _262, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._colorTint.z;
  _272 = WaveReadLaneFirst(_269);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _273 = WaveReadLaneFirst(_270);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _274 = WaveReadLaneFirst(_271);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _299 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _306 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_299 < (uint)170000), _299, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._drugPPIntensity;
  _307 = WaveReadLaneFirst(_306);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _312 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _319 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_312 < (uint)170000), _312, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._centerMaskRadius;
  _320 = WaveReadLaneFirst(_319);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _322 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _329 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_322 < (uint)170000), _322, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._centerMaskHardness;
  _330 = WaveReadLaneFirst(_329);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _331 = WaveReadLaneFirst(_23);
  // [sem: bindlessParameters_PostProcessDrug_load]
  _338 = BindlessParameters_PostProcessDrug[((int)((uint)((uint)(select(((uint)_331 < (uint)170000), _331, 0))) + (uint)(0)))].BindlessParameters_PostProcessDrug._centerMaskRadius;
  _339 = WaveReadLaneFirst(_338);  // [sem: bindlessParameters_PostProcessDrug_load_derived]
  _346 = saturate((sqrt((_28 * _28) + (_27 * _27)) - _320) / max(0.001f, (saturate(_339 * 2.0f) * _330))) * _37;
  _356 = (_346 * ((select((_272 < 0.04045f), (_272 * 0.07739938f), exp2(log2((_272 + 0.055f) * 0.94786733f) * 2.4f)) * ((_252 * ((exp2(log2(max(0.0f, (_219 + -0.8359375f)) / (18.851562f - (_219 * 18.6875f))) * 6.277395f) * 10000.0f) - _200)) + _200)) - _77)) + _77;
  _357 = (_346 * ((select((_273 < 0.04045f), (_273 * 0.07739938f), exp2(log2((_273 + 0.055f) * 0.94786733f) * 2.4f)) * ((_252 * ((exp2(log2(max(0.0f, (_220 + -0.8359375f)) / (18.851562f - (_220 * 18.6875f))) * 6.277395f) * 10000.0f) - _201)) + _201)) - _78)) + _78;
  _358 = (_346 * ((select((_274 < 0.04045f), (_274 * 0.07739938f), exp2(log2((_274 + 0.055f) * 0.94786733f) * 2.4f)) * ((_252 * ((exp2(log2(max(0.0f, (_221 + -0.8359375f)) / (18.851562f - (_221 * 18.6875f))) * 6.277395f) * 10000.0f) - _202)) + _202)) - _79)) + _79;
  _359 = (uint)(SV_Position.y);
  _361 = _etcParams.y;
  if (_361 == 1.0f) {
    _373 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _359, 0)))).x) & 127)))) + 0.5f);
  } else {
    _373 = _21;
  }
  _375 = _localToneMappingParams.w;
  _376 = (_375 > 0.0f);
  if (_376) {
    _379 = _exposure0.x;
    _381 = _userImageAdjust.z;
    _382 = _381 * _379;
    _405 = _slopeParams.x;
    _406 = _slopeParams.y;
    _407 = _slopeParams.z;
    _409 = _offsetParams.x;
    _410 = _offsetParams.y;
    _411 = _offsetParams.z;
    _413 = _powerParams.x;
    _414 = _powerParams.y;
    _415 = _powerParams.z;
    _431 = exp2(log2(max(0.0f, (((_382 * max(0.0f, (((_356 * 1.70505f) - (_357 * 0.62179f)) - (_358 * 0.08326f)))) * _405) + _409))) * _413);
    _432 = exp2(log2(max(0.0f, (((max(0.0f, (((_357 * 1.1408f) - (_356 * 0.13026f)) - (_358 * 0.01055f))) * _382) * _406) + _410))) * _414);
    _433 = exp2(log2(max(0.0f, (((max(0.0f, (((_356 * -0.024f) - (_357 * 0.12897f)) + (_358 * 1.15297f))) * _382) * _407) + _411))) * _415);
    _434 = _powerParams.w;
    _435 = dot(float3(_431, _432, _433), float3(0.212671f, 0.71516f, 0.072169f));
    _442 = ((_431 - _435) * _434) + _435;
    _443 = ((_432 - _435) * _434) + _435;
    _444 = ((_433 - _435) * _434) + _435;
    _463 = min(max(log2(mad(_444, 0.079223745f, mad(_443, 0.0784336f, (_442 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _464 = min(max(log2(mad(_444, 0.07916613f, mad(_443, 0.87846863f, (_442 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _465 = min(max(log2(mad(_444, 0.879143f, mad(_443, 0.0784336f, (_442 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _466 = _463 * 0.060606062f;
    _467 = _464 * 0.060606062f;
    _468 = _465 * 0.060606062f;
    _469 = _466 * _466;
    _470 = _467 * _467;
    _471 = _468 * _468;
    _517 = min(0.0f, (-0.0f - (((_463 * 0.0072181816f) + ((_469 * 0.4298f) + (((_469 * _469) * ((31.96f - (_463 * 2.4327273f)) + (_469 * 15.5f))) - ((_463 * 0.41624245f) * _469)))) + -0.00232f)));
    _518 = min(0.0f, (-0.0f - (((_464 * 0.0072181816f) + ((_470 * 0.4298f) + (((_470 * _470) * ((31.96f - (_464 * 2.4327273f)) + (_470 * 15.5f))) - ((_464 * 0.41624245f) * _470)))) + -0.00232f)));
    _519 = min(0.0f, (-0.0f - (((_465 * 0.0072181816f) + ((_471 * 0.4298f) + (((_471 * _471) * ((31.96f - (_465 * 2.4327273f)) + (_471 * 15.5f))) - ((_465 * 0.41624245f) * _471)))) + -0.00232f)));
    _520 = -0.0f - _517;
    _521 = -0.0f - _518;
    _522 = -0.0f - _519;
    _523 = dot(float3(_520, _521, _522), float3(0.2126f, 0.7152f, 0.0722f));
    _525 = _exposure2.x;
    _527 = _nightToneParm;
    if (_527 == 1) {
      _531 = _time.w;
      _540 = exp2(exp2(log2(abs((_531 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _541 = -0.79999995f / _540;
      _542 = -1.2f / _540;
      _543 = 0.20000005f / _540;
      _549 = saturate((_525 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _552 = saturate((_525 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _559 = (_541 + 1.4f) + (_552 * (-0.39999998f - _541));
      _560 = (_542 + 1.6f) + (_552 * (-0.6f - _542));
      _561 = (_543 + 0.9f) + (_552 * (0.5f - _543));
      _578 = (lerp(_560, 1.2f, _549));  // [sem: blended]
      _579 = (lerp(_559, 1.0f, _549));  // [sem: blended]
      _580 = (lerp(_561, 1.4f, _549));  // [sem: blended]
    } else {
      _578 = ((saturate((_525 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _579 = 1.0f;  // [sem: blended]
      _580 = 1.4f;  // [sem: blended]
    }
    _590 = 1.0f - _578;
    _615 = ((exp2(log2(((saturate((_517 * _517) * _520) * _590) + _578) * _520) * _579) - _523) * _580) + _523;
    _616 = ((exp2(log2(((saturate((_518 * _518) * _521) * _590) + _578) * _521) * _579) - _523) * _580) + _523;
    _617 = ((exp2(log2(((saturate((_519 * _519) * _522) * _590) + _578) * _522) * _579) - _523) * _580) + _523;
    _636 = saturate(exp2(log2(mad(_617, -0.09902974f, mad(_616, -0.09802088f, (_615 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _637 = saturate(exp2(log2(mad(_617, -0.098961174f, mad(_616, 1.1519032f, (_615 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _638 = saturate(exp2(log2(mad(_617, 1.1510737f, mad(_616, -0.09804345f, (_615 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _639 = _etcParams.z;
    if (_639 == 0.0f) {
      _642 = _etcParams.w;
      _644 = 1.0f - abs(_642);
      _648 = saturate(_642);  // [sem: _642_sat]
      _649 = (_644 * _636) + _648;
      _650 = (_644 * _637) + _648;
      _651 = (_644 * _638) + _648;
      _653 = _colorGradingParams.w;
      if (_653 > 0.0f) {
        _656 = saturate(_653);  // [sem: _653_sat]
        _673 = (((max(0.0f, (1.0f - _649)) - _649) * _656) + _649);
        _674 = (((max(0.0f, (1.0f - _650)) - _650) * _656) + _650);
        _675 = (((max(0.0f, (1.0f - _651)) - _651) * _656) + _651);
      } else {
        _673 = _649;
        _674 = _650;
        _675 = _651;
      }
      _676 = _userImageAdjust.x;
      _677 = _userImageAdjust.y;
      _681 = _677 + 1.0f;
      _685 = _676 + 0.5f;
      _686 = ((_673 + -0.5f) * _681) + _685;
      _687 = ((_674 + -0.5f) * _681) + _685;
      _688 = ((_675 + -0.5f) * _681) + _685;
      _690 = _colorBlind0.x;
      _691 = _colorBlind0.y;
      _692 = _colorBlind0.z;
      _694 = _colorBlind1.x;
      _695 = _colorBlind1.y;
      _696 = _colorBlind1.z;
      _698 = _colorBlind2.x;
      _699 = _colorBlind2.y;
      _700 = _colorBlind2.z;
      _713 = _userImageAdjust.w;
      _718 = 2.2f / ((min(max(_713, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _729 = exp2(log2(saturate(mad(_692, _688, mad(_691, _687, (_690 * _686))))) * _718);
      _730 = exp2(log2(saturate(mad(_696, _688, mad(_695, _687, (_694 * _686))))) * _718);
      _731 = exp2(log2(saturate(mad(_700, _688, mad(_699, _687, (_698 * _686))))) * _718);
    } else {
      _729 = _636;
      _730 = _637;
      _731 = _638;
    }
  } else {
    _729 = _356;
    _730 = _357;
    _731 = _358;
  }
  if (_361 > 1.0f) {
    _740 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _741 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _745 = saturate(1.0f - (dot(float2(_740, _741), float2(_740, _741)) * saturate(_361 + -1.0f)));  // [sem: expr_sat]
    _750 = (_745 * _729);
    _751 = (_745 * _730);
    _752 = (_745 * _731);
  } else {
    _750 = _729;
    _751 = _730;
    _752 = _731;
  }
  _753 = _etcParams.z;
  if (and(_376, (_753 > 0.0f))) {
    _782 = select((_750 <= 0.0031308f), (_750 * 12.92f), (((pow(_750, 0.41666666f)) * 1.055f) + -0.055f));
    _783 = select((_751 <= 0.0031308f), (_751 * 12.92f), (((pow(_751, 0.41666666f)) * 1.055f) + -0.055f));
    _784 = select((_752 <= 0.0031308f), (_752 * 12.92f), (((pow(_752, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _782 = _750;
    _783 = _751;
    _784 = _752;
  }
  if (!(!(_361 >= 1.0f))) {
    _788 = _viewDir.w;
    _789 = (float)((uint)((uint)(_359)));
    if (!(_789 < _788)) {
      _793 = _screenSizeAndInvSize.y;
      if (!(_789 >= (_793 - _788))) {
        _798 = _782;
        _799 = _783;
        _800 = _784;
      } else {
        _798 = 0.0f;
        _799 = 0.0f;
        _800 = 0.0f;
      }
    } else {
      _798 = 0.0f;
      _799 = 0.0f;
      _800 = 0.0f;
    }
  } else {
    _798 = _782;
    _799 = _783;
    _800 = _784;
  }
  _810 = exp2(log2(_798 * 0.0001f) * 0.15930176f);
  _811 = exp2(log2(_799 * 0.0001f) * 0.15930176f);
  _812 = exp2(log2(_800 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_810 * 18.6875f) + 1.0f)) * ((_810 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_811 * 18.6875f) + 1.0f)) * ((_811 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_812 * 18.6875f) + 1.0f)) * ((_812 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _373;
  return SV_Target;
}
