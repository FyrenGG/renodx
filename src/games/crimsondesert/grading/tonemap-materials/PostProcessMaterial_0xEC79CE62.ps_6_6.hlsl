struct PostProcessActionStruct {
  float _contrast;
  float3 _saturation;
  float _gaussianBlurIntensity;
  float2 _gaussianBlurPosition;
  float _gaussianBlurClampInnerRadius;
  float _gaussianBlurClampHardness;
  float2 _radialBlurPosition;
  float _radialBlurIntensity;
  float _radialBlurClampInnerRadius;
  float _radialBlurClampHardness;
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
};


Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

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

struct BindlessParameters_PostProcessAction {
  PostProcessActionStruct BindlessParameters_PostProcessAction;
};

typedef BindlessParameters_PostProcessAction BindlessParameters_PostProcessAction_t;
ConstantBuffer<BindlessParameters_PostProcessAction_t> BindlessParameters_PostProcessAction[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _22;
  float4 _25;
  float _35;
  float _36;
  float _37;
  float _62;
  float _63;
  float _64;
  float _66;
  float _67;
  float _68;
  int _69;
  float _76;
  float _77;
  int _78;
  float _85;
  float _86;
  int _87;
  float _94;
  float _95;
  bool _96;
  bool _97;
  float _144;
  float _145;
  float _146;
  float _147;
  float _193;
  float _194;
  float _195;
  float _323;
  float _324;
  float _325;
  float _326;
  float _327;
  float _328;
  int _329;
  float _382;
  float _383;
  float _384;
  float _508;
  float _509;
  float _510;
  float _524;
  float _729;
  float _730;
  float _731;
  float _824;
  float _825;
  float _826;
  float _880;
  float _881;
  float _882;
  float _901;
  float _902;
  float _903;
  float _933;
  float _934;
  float _935;
  float _949;
  float _950;
  float _951;
  float4 _102;
  float _113;
  float _114;
  float _115;
  int _149;
  float _156;
  float _157;
  int _158;
  float _165;
  float _166;
  float _167;
  float _168;
  float _170;
  float _171;
  float _182;
  float _197;
  float _199;
  int _201;
  float _208;
  float _209;
  int _212;
  float _219;
  float _220;
  float _221;
  float _222;
  float _224;
  float _225;
  float _226;
  float _227;
  float4 _230;
  float _240;
  float _241;
  float _242;
  float _272;
  float _278;
  float _279;
  float _280;
  int _281;
  float _288;
  float _289;
  int _290;
  float _297;
  float _298;
  float _300;
  float _301;
  float _312;
  float _330;
  float _331;
  float4 _334;
  float _344;
  float _345;
  float _346;
  float _371;
  float _375;
  float _376;
  float _377;
  int _379;
  int _385;
  float _392;
  float _393;
  float _394;
  float _395;
  float _396;
  float _397;
  float _401;
  float _403;
  float _405;
  float _410;
  int _415;
  float _422;
  float _423;
  int _427;
  float _434;
  float _435;
  float _436;
  float _443;
  float _444;
  float _445;
  int _447;
  int _454;
  int _455;
  float _458;
  float _461;
  float _463;
  float _492;
  float _494;
  uint _511;
  float _513;
  float _526;
  bool _527;
  float _530;
  float _532;
  float _533;
  float _556;
  float _557;
  float _558;
  float _560;
  float _561;
  float _562;
  float _564;
  float _565;
  float _566;
  float _582;
  float _583;
  float _584;
  float _585;
  float _586;
  float _593;
  float _594;
  float _595;
  float _614;
  float _615;
  float _616;
  float _617;
  float _618;
  float _619;
  float _620;
  float _621;
  float _622;
  float _668;
  float _669;
  float _670;
  float _671;
  float _672;
  float _673;
  float _674;
  float _676;
  int _678;
  float _682;
  float _691;
  float _692;
  float _693;
  float _694;
  float _700;
  float _703;
  float _710;
  float _711;
  float _712;
  float _741;
  float _766;
  float _767;
  float _768;
  float _787;
  float _788;
  float _789;
  float _790;
  float _793;
  float _795;
  float _799;
  float _800;
  float _801;
  float _802;
  float _804;
  float _807;
  float _827;
  float _828;
  float _832;
  float _836;
  float _837;
  float _838;
  float _839;
  float _841;
  float _842;
  float _843;
  float _845;
  float _846;
  float _847;
  float _849;
  float _850;
  float _851;
  float _864;
  float _869;
  float _891;
  float _892;
  float _896;
  float _904;
  float _939;
  float _940;
  float _944;
  float _961;
  float _962;
  float _963;
  int __loop_jump_target = -1;
  _22 = _materialIndex;
  _25 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _35 = (pow(_25.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _36 = (pow(_25.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _37 = (pow(_25.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _62 = exp2(log2(max(0.0f, (_35 + -0.8359375f)) / (18.851562f - (_35 * 18.6875f))) * 6.277395f) * 10000.0f;
  _63 = exp2(log2(max(0.0f, (_36 + -0.8359375f)) / (18.851562f - (_36 * 18.6875f))) * 6.277395f) * 10000.0f;
  _64 = exp2(log2(max(0.0f, (_37 + -0.8359375f)) / (18.851562f - (_37 * 18.6875f))) * 6.277395f) * 10000.0f;
  _66 = _srcTargetSizeAndInv.x;
  _67 = _srcTargetSizeAndInv.y;
  _68 = _66 / _67;
  _69 = WaveReadLaneFirst(_22);
  // [sem: bindlessParameters_PostProcessAction_load]
  _76 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_69 < (uint)170000), _69, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._gaussianBlurIntensity;
  _77 = WaveReadLaneFirst(_76);  // [sem: bindlessParameters_PostProcessAction_load_derived]
  _78 = WaveReadLaneFirst(_22);
  // [sem: bindlessParameters_PostProcessAction_load]
  _85 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_78 < (uint)170000), _78, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._gaussianBlurClampInnerRadius;
  _86 = WaveReadLaneFirst(_85);  // [sem: bindlessParameters_PostProcessAction_load_derived]
  _87 = WaveReadLaneFirst(_22);
  // [sem: bindlessParameters_PostProcessAction_load]
  _94 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_87 < (uint)170000), _87, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._borderRatio;
  _95 = WaveReadLaneFirst(_94);  // [sem: bindlessParameters_PostProcessAction_load_derived]
  _96 = (_77 > 0.0f);
  _97 = (_95 > 0.0f);
  if (or(_96, _97)) {
    // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _102 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
    _113 = (pow(_102.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _114 = (pow(_102.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _115 = (pow(_102.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _144 = (exp2(log2(max(0.0f, (_113 + -0.8359375f)) / (18.851562f - (_113 * 18.6875f))) * 6.277395f) * 10000.0f);
    _145 = (exp2(log2(max(0.0f, (_114 + -0.8359375f)) / (18.851562f - (_114 * 18.6875f))) * 6.277395f) * 10000.0f);
    _146 = (exp2(log2(max(0.0f, (_115 + -0.8359375f)) / (18.851562f - (_115 * 18.6875f))) * 6.277395f) * 10000.0f);
    _147 = _102.w;  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  } else {
    _144 = 0.0f;
    _145 = 0.0f;
    _146 = 0.0f;
    _147 = 0.0f;  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  }
  if (_96) {
    _149 = WaveReadLaneFirst(_22);
    // [sem: bindlessParameters_PostProcessAction_load]
    _156 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_149 < (uint)170000), _149, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._gaussianBlurClampHardness;
    _157 = WaveReadLaneFirst(_156);  // [sem: bindlessParameters_PostProcessAction_load_derived]
    _158 = WaveReadLaneFirst(_22);
    // [sem: bindlessParameters_PostProcessAction_load]
    _165 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_158 < (uint)170000), _158, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._gaussianBlurPosition.x;
    // [sem: bindlessParameters_PostProcessAction_load]
    _166 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_158 < (uint)170000), _158, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._gaussianBlurPosition.y;
    _167 = WaveReadLaneFirst(_165);  // [sem: bindlessParameters_PostProcessAction_load_derived]
    _168 = WaveReadLaneFirst(_166);  // [sem: bindlessParameters_PostProcessAction_load_derived]
    _170 = (TEXCOORD.x - _167) * _68;
    _171 = TEXCOORD.y - _168;
    // [sem: expr_sat]
    _182 = saturate((1.0f - ((1.0f / max(1e-05f, _86)) * sqrt(dot(float2(_170, _171), float2(_170, _171))))) * (1.0f / max((1.0f - _157), 1e-05f)));
    _193 = ((_182 * (_62 - _144)) + _144);
    _194 = ((_182 * (_63 - _145)) + _145);
    _195 = ((_182 * (_64 - _146)) + _146);
  } else {
    _193 = _62;
    _194 = _63;
    _195 = _64;
  }
  _197 = _srcTargetSizeAndInv.x;
  _199 = _srcTargetSizeAndInv.y;
  _201 = WaveReadLaneFirst(_22);
  // [sem: bindlessParameters_PostProcessAction_load]
  _208 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_201 < (uint)170000), _201, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._radialBlurIntensity;
  _209 = WaveReadLaneFirst(_208);  // [sem: bindlessParameters_PostProcessAction_load_derived]
  if (_209 > 0.0f) {
    _212 = WaveReadLaneFirst(_22);
    // [sem: bindlessParameters_PostProcessAction_load]
    _219 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_212 < (uint)170000), _212, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._radialBlurPosition.x;
    // [sem: bindlessParameters_PostProcessAction_load]
    _220 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_212 < (uint)170000), _212, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._radialBlurPosition.y;
    _221 = WaveReadLaneFirst(_219);  // [sem: bindlessParameters_PostProcessAction_load_derived]
    _222 = WaveReadLaneFirst(_220);  // [sem: bindlessParameters_PostProcessAction_load_derived]
    _224 = _srcTargetSizeAndInv.x;
    _225 = _srcTargetSizeAndInv.y;
    _226 = (_197 * TEXCOORD.x) / _224;
    _227 = (_199 * TEXCOORD.y) / _225;
    _230 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_226, _227));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _240 = (pow(_230.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _241 = (pow(_230.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _242 = (pow(_230.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _272 = 32.0f / _209;
    _323 = _226;
    _324 = _227;
    _325 = (exp2(log2(max(0.0f, (_240 + -0.8359375f)) / (18.851562f - (_240 * 18.6875f))) * 6.277395f) * 10000.0f);
    _326 = (exp2(log2(max(0.0f, (_241 + -0.8359375f)) / (18.851562f - (_241 * 18.6875f))) * 6.277395f) * 10000.0f);
    _327 = (exp2(log2(max(0.0f, (_242 + -0.8359375f)) / (18.851562f - (_242 * 18.6875f))) * 6.277395f) * 10000.0f);
    _328 = 1.0f;
    _329 = 0;
    while(true) {
      _330 = _323 + (((_221 - _226) / _272) * 0.1f);
      _331 = _324 + (((_222 - _227) / _272) * 0.1f);
      _334 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_330, _331));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _344 = (pow(_334.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _345 = (pow(_334.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _346 = (pow(_334.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _371 = _328 * 9000.0f;
      _375 = (exp2(log2(max(0.0f, (_344 + -0.8359375f)) / (18.851562f - (_344 * 18.6875f))) * 6.277395f) * _371) + _325;
      _376 = (exp2(log2(max(0.0f, (_345 + -0.8359375f)) / (18.851562f - (_345 * 18.6875f))) * 6.277395f) * _371) + _326;
      _377 = (exp2(log2(max(0.0f, (_346 + -0.8359375f)) / (18.851562f - (_346 * 18.6875f))) * 6.277395f) * _371) + _327;
      _379 = (int)(_329) + (int)(1);
      if (!(_379 == 10)) {
        _323 = _330;
        _324 = _331;
        _325 = _375;
        _326 = _376;
        _327 = _377;
        _328 = (_328 * 0.99f);
        _329 = _379;
        continue;
      }
      break;
      break;
    }
    _278 = _375 * 0.1f;
    _279 = _376 * 0.1f;
    _280 = _377 * 0.1f;
    _281 = WaveReadLaneFirst(_22);
    // [sem: bindlessParameters_PostProcessAction_load]
    _288 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_281 < (uint)170000), _281, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._radialBlurClampInnerRadius;
    _289 = WaveReadLaneFirst(_288);  // [sem: bindlessParameters_PostProcessAction_load_derived]
    _290 = WaveReadLaneFirst(_22);
    // [sem: bindlessParameters_PostProcessAction_load]
    _297 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_290 < (uint)170000), _290, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._radialBlurClampHardness;
    _298 = WaveReadLaneFirst(_297);  // [sem: bindlessParameters_PostProcessAction_load_derived]
    _300 = (TEXCOORD.x - _221) * _68;
    _301 = TEXCOORD.y - _222;
    // [sem: expr_sat]
    _312 = saturate((1.0f - ((1.0f / max(1e-05f, _289)) * sqrt(dot(float2(_300, _301), float2(_300, _301))))) * (1.0f / max((1.0f - _298), 1e-05f)));
    _382 = ((_312 * (_193 - _278)) + _278);
    _383 = ((_312 * (_194 - _279)) + _279);
    _384 = ((_312 * (_195 - _280)) + _280);
  } else {
    _382 = _193;
    _383 = _194;
    _384 = _195;
  }
  _385 = WaveReadLaneFirst(_22);
  // [sem: bindlessParameters_PostProcessAction_load]
  _392 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_385 < (uint)170000), _385, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._saturation.x;
  // [sem: bindlessParameters_PostProcessAction_load]
  _393 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_385 < (uint)170000), _385, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._saturation.y;
  // [sem: bindlessParameters_PostProcessAction_load]
  _394 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_385 < (uint)170000), _385, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._saturation.z;
  _395 = WaveReadLaneFirst(_392);  // [sem: bindlessParameters_PostProcessAction_load_derived]
  _396 = WaveReadLaneFirst(_393);  // [sem: bindlessParameters_PostProcessAction_load_derived]
  _397 = WaveReadLaneFirst(_394);  // [sem: bindlessParameters_PostProcessAction_load_derived]
  _401 = (1.0f - _395) * 0.3086f;
  _403 = (1.0f - _396) * 0.6094f;
  _405 = (1.0f - _397) * 0.082f;
  _410 = _401 * _382;
  _415 = WaveReadLaneFirst(_22);
  // [sem: bindlessParameters_PostProcessAction_load]
  _422 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_415 < (uint)170000), _415, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._contrast;
  _423 = WaveReadLaneFirst(_422);  // [sem: bindlessParameters_PostProcessAction_load_derived]
  _427 = WaveReadLaneFirst(_22);
  // [sem: bindlessParameters_PostProcessAction_load]
  _434 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_427 < (uint)170000), _427, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._contrast;
  _435 = WaveReadLaneFirst(_434);  // [sem: bindlessParameters_PostProcessAction_load_derived]
  _436 = max(_435, 0.0f);
  _443 = max(0.0f, ((_436 * (mad(_384, _405, mad(_383, _403, ((_401 + _395) * _382))) + -0.5f)) + 0.5f));
  _444 = max(0.0f, ((_436 * (mad(_384, _405, mad(_383, (_403 + _396), _410)) + -0.5f)) + 0.5f));
  _445 = max(0.0f, ((_436 * (mad(_384, (_405 + _397), mad(_383, _403, _410)) + -0.5f)) + 0.5f));
  if (_97) {
    _447 = WaveReadLaneFirst(_22);
    // [sem: bindlessParameters_PostProcessAction_load]
    _454 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_447 < (uint)170000), _447, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._borderColor;
    _455 = WaveReadLaneFirst(_454);  // [sem: bindlessParameters_PostProcessAction_load_derived]
    _458 = (float)((uint)((uint)(((uint)((uint)(_455)) >> 16) & 255)));
    _461 = (float)((uint)((uint)(((uint)((uint)(_455)) >> 8) & 255)));
    _463 = (float)((uint)((uint)(_455 & 255)));
    _492 = _exposure0.x;
    _494 = 1.0f / max(0.001f, _492);
    _508 = ((((_494 * select(((_458 * 0.003921569f) < 0.04045f), (_458 * 0.000303527f), exp2(log2((_458 * 0.003717127f) + 0.052132703f) * 2.4f))) - _443) * _147) + _443);
    _509 = ((((_494 * select(((_461 * 0.003921569f) < 0.04045f), (_461 * 0.000303527f), exp2(log2((_461 * 0.003717127f) + 0.052132703f) * 2.4f))) - _444) * _147) + _444);
    _510 = ((((_494 * select(((_463 * 0.003921569f) < 0.04045f), (_463 * 0.000303527f), exp2(log2((_463 * 0.003717127f) + 0.052132703f) * 2.4f))) - _445) * _147) + _445);
  } else {
    _508 = _443;
    _509 = _444;
    _510 = _445;
  }
  _511 = (uint)(SV_Position.y);
  _513 = _etcParams.y;
  if (_513 == 1.0f) {
    _524 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _511, 0)))).x) & 127)))) + 0.5f);
  } else {
    _524 = 1.0f;
  }
  _526 = _localToneMappingParams.w;
  _527 = (_526 > 0.0f);
  if (_527) {
    _530 = _exposure0.x;
    _532 = _userImageAdjust.z;
    _533 = _532 * _530;
    _556 = _slopeParams.x;
    _557 = _slopeParams.y;
    _558 = _slopeParams.z;
    _560 = _offsetParams.x;
    _561 = _offsetParams.y;
    _562 = _offsetParams.z;
    _564 = _powerParams.x;
    _565 = _powerParams.y;
    _566 = _powerParams.z;
    _582 = exp2(log2(max(0.0f, (((_533 * max(0.0f, (((_508 * 1.70505f) - (_509 * 0.62179f)) - (_510 * 0.08326f)))) * _556) + _560))) * _564);
    _583 = exp2(log2(max(0.0f, (((max(0.0f, (((_509 * 1.1408f) - (_508 * 0.13026f)) - (_510 * 0.01055f))) * _533) * _557) + _561))) * _565);
    _584 = exp2(log2(max(0.0f, (((max(0.0f, (((_508 * -0.024f) - (_509 * 0.12897f)) + (_510 * 1.15297f))) * _533) * _558) + _562))) * _566);
    _585 = _powerParams.w;
    _586 = dot(float3(_582, _583, _584), float3(0.212671f, 0.71516f, 0.072169f));
    _593 = ((_582 - _586) * _585) + _586;
    _594 = ((_583 - _586) * _585) + _586;
    _595 = ((_584 - _586) * _585) + _586;
    _614 = min(max(log2(mad(_595, 0.079223745f, mad(_594, 0.0784336f, (_593 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _615 = min(max(log2(mad(_595, 0.07916613f, mad(_594, 0.87846863f, (_593 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _616 = min(max(log2(mad(_595, 0.879143f, mad(_594, 0.0784336f, (_593 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _617 = _614 * 0.060606062f;
    _618 = _615 * 0.060606062f;
    _619 = _616 * 0.060606062f;
    _620 = _617 * _617;
    _621 = _618 * _618;
    _622 = _619 * _619;
    _668 = min(0.0f, (-0.0f - (((_614 * 0.0072181816f) + ((_620 * 0.4298f) + (((_620 * _620) * ((31.96f - (_614 * 2.4327273f)) + (_620 * 15.5f))) - ((_614 * 0.41624245f) * _620)))) + -0.00232f)));
    _669 = min(0.0f, (-0.0f - (((_615 * 0.0072181816f) + ((_621 * 0.4298f) + (((_621 * _621) * ((31.96f - (_615 * 2.4327273f)) + (_621 * 15.5f))) - ((_615 * 0.41624245f) * _621)))) + -0.00232f)));
    _670 = min(0.0f, (-0.0f - (((_616 * 0.0072181816f) + ((_622 * 0.4298f) + (((_622 * _622) * ((31.96f - (_616 * 2.4327273f)) + (_622 * 15.5f))) - ((_616 * 0.41624245f) * _622)))) + -0.00232f)));
    _671 = -0.0f - _668;
    _672 = -0.0f - _669;
    _673 = -0.0f - _670;
    _674 = dot(float3(_671, _672, _673), float3(0.2126f, 0.7152f, 0.0722f));
    _676 = _exposure2.x;
    _678 = _nightToneParm;
    if (_678 == 1) {
      _682 = _time.w;
      _691 = exp2(exp2(log2(abs((_682 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _692 = -0.79999995f / _691;
      _693 = -1.2f / _691;
      _694 = 0.20000005f / _691;
      _700 = saturate((_676 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _703 = saturate((_676 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _710 = (_692 + 1.4f) + (_703 * (-0.39999998f - _692));
      _711 = (_693 + 1.6f) + (_703 * (-0.6f - _693));
      _712 = (_694 + 0.9f) + (_703 * (0.5f - _694));
      _729 = (lerp(_711, 1.2f, _700));  // [sem: blended]
      _730 = (lerp(_710, 1.0f, _700));  // [sem: blended]
      _731 = (lerp(_712, 1.4f, _700));  // [sem: blended]
    } else {
      _729 = ((saturate((_676 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _730 = 1.0f;  // [sem: blended]
      _731 = 1.4f;  // [sem: blended]
    }
    _741 = 1.0f - _729;
    _766 = ((exp2(log2(((saturate((_668 * _668) * _671) * _741) + _729) * _671) * _730) - _674) * _731) + _674;
    _767 = ((exp2(log2(((saturate((_669 * _669) * _672) * _741) + _729) * _672) * _730) - _674) * _731) + _674;
    _768 = ((exp2(log2(((saturate((_670 * _670) * _673) * _741) + _729) * _673) * _730) - _674) * _731) + _674;
    _787 = saturate(exp2(log2(mad(_768, -0.09902974f, mad(_767, -0.09802088f, (_766 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _788 = saturate(exp2(log2(mad(_768, -0.098961174f, mad(_767, 1.1519032f, (_766 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _789 = saturate(exp2(log2(mad(_768, 1.1510737f, mad(_767, -0.09804345f, (_766 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _790 = _etcParams.z;
    if (_790 == 0.0f) {
      _793 = _etcParams.w;
      _795 = 1.0f - abs(_793);
      _799 = saturate(_793);  // [sem: _793_sat]
      _800 = (_795 * _787) + _799;
      _801 = (_795 * _788) + _799;
      _802 = (_795 * _789) + _799;
      _804 = _colorGradingParams.w;
      if (_804 > 0.0f) {
        _807 = saturate(_804);  // [sem: _804_sat]
        _824 = (((max(0.0f, (1.0f - _800)) - _800) * _807) + _800);
        _825 = (((max(0.0f, (1.0f - _801)) - _801) * _807) + _801);
        _826 = (((max(0.0f, (1.0f - _802)) - _802) * _807) + _802);
      } else {
        _824 = _800;
        _825 = _801;
        _826 = _802;
      }
      _827 = _userImageAdjust.x;
      _828 = _userImageAdjust.y;
      _832 = _828 + 1.0f;
      _836 = _827 + 0.5f;
      _837 = ((_824 + -0.5f) * _832) + _836;
      _838 = ((_825 + -0.5f) * _832) + _836;
      _839 = ((_826 + -0.5f) * _832) + _836;
      _841 = _colorBlind0.x;
      _842 = _colorBlind0.y;
      _843 = _colorBlind0.z;
      _845 = _colorBlind1.x;
      _846 = _colorBlind1.y;
      _847 = _colorBlind1.z;
      _849 = _colorBlind2.x;
      _850 = _colorBlind2.y;
      _851 = _colorBlind2.z;
      _864 = _userImageAdjust.w;
      _869 = 2.2f / ((min(max(_864, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _880 = exp2(log2(saturate(mad(_843, _839, mad(_842, _838, (_841 * _837))))) * _869);
      _881 = exp2(log2(saturate(mad(_847, _839, mad(_846, _838, (_845 * _837))))) * _869);
      _882 = exp2(log2(saturate(mad(_851, _839, mad(_850, _838, (_849 * _837))))) * _869);
    } else {
      _880 = _787;
      _881 = _788;
      _882 = _789;
    }
  } else {
    _880 = _508;
    _881 = _509;
    _882 = _510;
  }
  if (_513 > 1.0f) {
    _891 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _892 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _896 = saturate(1.0f - (dot(float2(_891, _892), float2(_891, _892)) * saturate(_513 + -1.0f)));  // [sem: expr_sat]
    _901 = (_896 * _880);
    _902 = (_896 * _881);
    _903 = (_896 * _882);
  } else {
    _901 = _880;
    _902 = _881;
    _903 = _882;
  }
  _904 = _etcParams.z;
  if (and(_527, (_904 > 0.0f))) {
    _933 = select((_901 <= 0.0031308f), (_901 * 12.92f), (((pow(_901, 0.41666666f)) * 1.055f) + -0.055f));
    _934 = select((_902 <= 0.0031308f), (_902 * 12.92f), (((pow(_902, 0.41666666f)) * 1.055f) + -0.055f));
    _935 = select((_903 <= 0.0031308f), (_903 * 12.92f), (((pow(_903, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _933 = _901;
    _934 = _902;
    _935 = _903;
  }
  if (!(!(_513 >= 1.0f))) {
    _939 = _viewDir.w;
    _940 = (float)((uint)((uint)(_511)));
    if (!(_940 < _939)) {
      _944 = _screenSizeAndInvSize.y;
      if (!(_940 >= (_944 - _939))) {
        _949 = _933;
        _950 = _934;
        _951 = _935;
      } else {
        _949 = 0.0f;
        _950 = 0.0f;
        _951 = 0.0f;
      }
    } else {
      _949 = 0.0f;
      _950 = 0.0f;
      _951 = 0.0f;
    }
  } else {
    _949 = _933;
    _950 = _934;
    _951 = _935;
  }
  _961 = exp2(log2(_949 * 0.0001f) * 0.15930176f);
  _962 = exp2(log2(_950 * 0.0001f) * 0.15930176f);
  _963 = exp2(log2(_951 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_961 * 18.6875f) + 1.0f)) * ((_961 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_962 * 18.6875f) + 1.0f)) * ((_962 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_963 * 18.6875f) + 1.0f)) * ((_963 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _524;
  return SV_Target;
}
