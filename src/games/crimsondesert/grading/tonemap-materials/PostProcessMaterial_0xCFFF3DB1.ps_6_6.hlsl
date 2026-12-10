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
  float _30;
  float _31;
  float _32;
  int _33;
  float _40;
  float _41;
  int _42;
  float _49;
  float _50;
  int _51;
  float _58;
  float _59;
  bool _60;
  bool _61;
  float _72;
  float _73;
  float _74;
  float _75;
  float _121;
  float _122;
  float _123;
  float _215;
  float _216;
  float _217;
  float _218;
  float _219;
  float _220;
  int _221;
  float _241;
  float _242;
  float _243;
  float _367;
  float _368;
  float _369;
  float _383;
  float _588;
  float _589;
  float _590;
  float _683;
  float _684;
  float _685;
  float _739;
  float _740;
  float _741;
  float _760;
  float _761;
  float _762;
  float _792;
  float _793;
  float _794;
  float _808;
  float _809;
  float _810;
  float4 _66;
  int _77;
  float _84;
  float _85;
  int _86;
  float _93;
  float _94;
  float _95;
  float _96;
  float _98;
  float _99;
  float _110;
  float _125;
  float _127;
  int _129;
  float _136;
  float _137;
  int _140;
  float _147;
  float _148;
  float _149;
  float _150;
  float _152;
  float _153;
  float _154;
  float _155;
  float4 _158;
  float _164;
  float _170;
  float _171;
  float _172;
  int _173;
  float _180;
  float _181;
  int _182;
  float _189;
  float _190;
  float _192;
  float _193;
  float _204;
  float _222;
  float _223;
  float4 _226;
  float _230;
  float _234;
  float _235;
  float _236;
  int _238;
  int _244;
  float _251;
  float _252;
  float _253;
  float _254;
  float _255;
  float _256;
  float _260;
  float _262;
  float _264;
  float _269;
  int _274;
  float _281;
  float _282;
  int _286;
  float _293;
  float _294;
  float _295;
  float _302;
  float _303;
  float _304;
  int _306;
  int _313;
  int _314;
  float _317;
  float _320;
  float _322;
  float _351;
  float _353;
  uint _370;
  float _372;
  float _385;
  bool _386;
  float _389;
  float _391;
  float _392;
  float _415;
  float _416;
  float _417;
  float _419;
  float _420;
  float _421;
  float _423;
  float _424;
  float _425;
  float _441;
  float _442;
  float _443;
  float _444;
  float _445;
  float _452;
  float _453;
  float _454;
  float _473;
  float _474;
  float _475;
  float _476;
  float _477;
  float _478;
  float _479;
  float _480;
  float _481;
  float _527;
  float _528;
  float _529;
  float _530;
  float _531;
  float _532;
  float _533;
  float _535;
  int _537;
  float _541;
  float _550;
  float _551;
  float _552;
  float _553;
  float _559;
  float _562;
  float _569;
  float _570;
  float _571;
  float _600;
  float _625;
  float _626;
  float _627;
  float _646;
  float _647;
  float _648;
  float _649;
  float _652;
  float _654;
  float _658;
  float _659;
  float _660;
  float _661;
  float _663;
  float _666;
  float _686;
  float _687;
  float _691;
  float _695;
  float _696;
  float _697;
  float _698;
  float _700;
  float _701;
  float _702;
  float _704;
  float _705;
  float _706;
  float _708;
  float _709;
  float _710;
  float _723;
  float _728;
  float _750;
  float _751;
  float _755;
  float _763;
  float _798;
  float _799;
  float _803;
  int __loop_jump_target = -1;
  _22 = _materialIndex;
  _25 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _30 = _srcTargetSizeAndInv.x;
  _31 = _srcTargetSizeAndInv.y;
  _32 = _30 / _31;
  _33 = WaveReadLaneFirst(_22);
  // [sem: bindlessParameters_PostProcessAction_load]
  _40 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_33 < (uint)170000), _33, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._gaussianBlurIntensity;
  _41 = WaveReadLaneFirst(_40);  // [sem: bindlessParameters_PostProcessAction_load_derived]
  _42 = WaveReadLaneFirst(_22);
  // [sem: bindlessParameters_PostProcessAction_load]
  _49 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_42 < (uint)170000), _42, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._gaussianBlurClampInnerRadius;
  _50 = WaveReadLaneFirst(_49);  // [sem: bindlessParameters_PostProcessAction_load_derived]
  _51 = WaveReadLaneFirst(_22);
  // [sem: bindlessParameters_PostProcessAction_load]
  _58 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_51 < (uint)170000), _51, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._borderRatio;
  _59 = WaveReadLaneFirst(_58);  // [sem: bindlessParameters_PostProcessAction_load_derived]
  _60 = (_41 > 0.0f);
  _61 = (_59 > 0.0f);
  if (or(_60, _61)) {
    // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _66 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
    _72 = _66.x;  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _73 = _66.y;  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _74 = _66.z;  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _75 = _66.w;  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  } else {
    _72 = 0.0f;  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _73 = 0.0f;  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _74 = 0.0f;  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _75 = 0.0f;  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
  }
  if (_60) {
    _77 = WaveReadLaneFirst(_22);
    // [sem: bindlessParameters_PostProcessAction_load]
    _84 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_77 < (uint)170000), _77, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._gaussianBlurClampHardness;
    _85 = WaveReadLaneFirst(_84);  // [sem: bindlessParameters_PostProcessAction_load_derived]
    _86 = WaveReadLaneFirst(_22);
    // [sem: bindlessParameters_PostProcessAction_load]
    _93 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_86 < (uint)170000), _86, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._gaussianBlurPosition.x;
    // [sem: bindlessParameters_PostProcessAction_load]
    _94 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_86 < (uint)170000), _86, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._gaussianBlurPosition.y;
    _95 = WaveReadLaneFirst(_93);  // [sem: bindlessParameters_PostProcessAction_load_derived]
    _96 = WaveReadLaneFirst(_94);  // [sem: bindlessParameters_PostProcessAction_load_derived]
    _98 = (TEXCOORD.x - _95) * _32;
    _99 = TEXCOORD.y - _96;
    // [sem: expr_sat]
    _110 = saturate((1.0f - ((1.0f / max(1e-05f, _50)) * sqrt(dot(float2(_98, _99), float2(_98, _99))))) * (1.0f / max((1.0f - _85), 1e-05f)));
    _121 = ((_110 * (_25.x - _72)) + _72);
    _122 = ((_110 * (_25.y - _73)) + _73);
    _123 = ((_110 * (_25.z - _74)) + _74);
  } else {
    _121 = _25.x;
    _122 = _25.y;
    _123 = _25.z;
  }
  _125 = _srcTargetSizeAndInv.x;
  _127 = _srcTargetSizeAndInv.y;
  _129 = WaveReadLaneFirst(_22);
  // [sem: bindlessParameters_PostProcessAction_load]
  _136 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_129 < (uint)170000), _129, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._radialBlurIntensity;
  _137 = WaveReadLaneFirst(_136);  // [sem: bindlessParameters_PostProcessAction_load_derived]
  if (_137 > 0.0f) {
    _140 = WaveReadLaneFirst(_22);
    // [sem: bindlessParameters_PostProcessAction_load]
    _147 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_140 < (uint)170000), _140, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._radialBlurPosition.x;
    // [sem: bindlessParameters_PostProcessAction_load]
    _148 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_140 < (uint)170000), _140, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._radialBlurPosition.y;
    _149 = WaveReadLaneFirst(_147);  // [sem: bindlessParameters_PostProcessAction_load_derived]
    _150 = WaveReadLaneFirst(_148);  // [sem: bindlessParameters_PostProcessAction_load_derived]
    _152 = _srcTargetSizeAndInv.x;
    _153 = _srcTargetSizeAndInv.y;
    _154 = (_125 * TEXCOORD.x) / _152;
    _155 = (_127 * TEXCOORD.y) / _153;
    _158 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_154, _155));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _164 = 32.0f / _137;
    _215 = _154;
    _216 = _155;
    _217 = _158.x;
    _218 = _158.y;
    _219 = _158.z;
    _220 = 1.0f;
    _221 = 0;
    while(true) {
      _222 = _215 + (((_149 - _154) / _164) * 0.1f);
      _223 = _216 + (((_150 - _155) / _164) * 0.1f);
      _226 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(_222, _223));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
      _230 = _220 * 0.9f;
      _234 = (_226.x * _230) + _217;
      _235 = (_226.y * _230) + _218;
      _236 = (_226.z * _230) + _219;
      _238 = (int)(_221) + (int)(1);
      if (!(_238 == 10)) {
        _215 = _222;
        _216 = _223;
        _217 = _234;
        _218 = _235;
        _219 = _236;
        _220 = (_220 * 0.99f);
        _221 = _238;
        continue;
      }
      break;
      break;
    }
    _170 = _234 * 0.1f;
    _171 = _235 * 0.1f;
    _172 = _236 * 0.1f;
    _173 = WaveReadLaneFirst(_22);
    // [sem: bindlessParameters_PostProcessAction_load]
    _180 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_173 < (uint)170000), _173, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._radialBlurClampInnerRadius;
    _181 = WaveReadLaneFirst(_180);  // [sem: bindlessParameters_PostProcessAction_load_derived]
    _182 = WaveReadLaneFirst(_22);
    // [sem: bindlessParameters_PostProcessAction_load]
    _189 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_182 < (uint)170000), _182, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._radialBlurClampHardness;
    _190 = WaveReadLaneFirst(_189);  // [sem: bindlessParameters_PostProcessAction_load_derived]
    _192 = (TEXCOORD.x - _149) * _32;
    _193 = TEXCOORD.y - _150;
    // [sem: expr_sat]
    _204 = saturate((1.0f - ((1.0f / max(1e-05f, _181)) * sqrt(dot(float2(_192, _193), float2(_192, _193))))) * (1.0f / max((1.0f - _190), 1e-05f)));
    _241 = ((_204 * (_121 - _170)) + _170);
    _242 = ((_204 * (_122 - _171)) + _171);
    _243 = ((_204 * (_123 - _172)) + _172);
  } else {
    _241 = _121;
    _242 = _122;
    _243 = _123;
  }
  _244 = WaveReadLaneFirst(_22);
  // [sem: bindlessParameters_PostProcessAction_load]
  _251 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_244 < (uint)170000), _244, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._saturation.x;
  // [sem: bindlessParameters_PostProcessAction_load]
  _252 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_244 < (uint)170000), _244, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._saturation.y;
  // [sem: bindlessParameters_PostProcessAction_load]
  _253 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_244 < (uint)170000), _244, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._saturation.z;
  _254 = WaveReadLaneFirst(_251);  // [sem: bindlessParameters_PostProcessAction_load_derived]
  _255 = WaveReadLaneFirst(_252);  // [sem: bindlessParameters_PostProcessAction_load_derived]
  _256 = WaveReadLaneFirst(_253);  // [sem: bindlessParameters_PostProcessAction_load_derived]
  _260 = (1.0f - _254) * 0.3086f;
  _262 = (1.0f - _255) * 0.6094f;
  _264 = (1.0f - _256) * 0.082f;
  _269 = _260 * _241;
  _274 = WaveReadLaneFirst(_22);
  // [sem: bindlessParameters_PostProcessAction_load]
  _281 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_274 < (uint)170000), _274, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._contrast;
  _282 = WaveReadLaneFirst(_281);  // [sem: bindlessParameters_PostProcessAction_load_derived]
  _286 = WaveReadLaneFirst(_22);
  // [sem: bindlessParameters_PostProcessAction_load]
  _293 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_286 < (uint)170000), _286, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._contrast;
  _294 = WaveReadLaneFirst(_293);  // [sem: bindlessParameters_PostProcessAction_load_derived]
  _295 = max(_294, 0.0f);
  _302 = max(0.0f, ((_295 * (mad(_243, _264, mad(_242, _262, ((_260 + _254) * _241))) + -0.5f)) + 0.5f));
  _303 = max(0.0f, ((_295 * (mad(_243, _264, mad(_242, (_262 + _255), _269)) + -0.5f)) + 0.5f));
  _304 = max(0.0f, ((_295 * (mad(_243, (_264 + _256), mad(_242, _262, _269)) + -0.5f)) + 0.5f));
  if (_61) {
    _306 = WaveReadLaneFirst(_22);
    // [sem: bindlessParameters_PostProcessAction_load]
    _313 = BindlessParameters_PostProcessAction[((int)((uint)((uint)(select(((uint)_306 < (uint)170000), _306, 0))) + (uint)(0)))].BindlessParameters_PostProcessAction._borderColor;
    _314 = WaveReadLaneFirst(_313);  // [sem: bindlessParameters_PostProcessAction_load_derived]
    _317 = (float)((uint)((uint)(((uint)((uint)(_314)) >> 16) & 255)));
    _320 = (float)((uint)((uint)(((uint)((uint)(_314)) >> 8) & 255)));
    _322 = (float)((uint)((uint)(_314 & 255)));
    _351 = _exposure0.x;
    _353 = 1.0f / max(0.001f, _351);
    _367 = ((((_353 * select(((_317 * 0.003921569f) < 0.04045f), (_317 * 0.000303527f), exp2(log2((_317 * 0.003717127f) + 0.052132703f) * 2.4f))) - _302) * _75) + _302);
    _368 = ((((_353 * select(((_320 * 0.003921569f) < 0.04045f), (_320 * 0.000303527f), exp2(log2((_320 * 0.003717127f) + 0.052132703f) * 2.4f))) - _303) * _75) + _303);
    _369 = ((((_353 * select(((_322 * 0.003921569f) < 0.04045f), (_322 * 0.000303527f), exp2(log2((_322 * 0.003717127f) + 0.052132703f) * 2.4f))) - _304) * _75) + _304);
  } else {
    _367 = _302;
    _368 = _303;
    _369 = _304;
  }
  _370 = (uint)(SV_Position.y);
  _372 = _etcParams.y;
  if (_372 == 1.0f) {
    _383 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _370, 0)))).x) & 127)))) + 0.5f);
  } else {
    _383 = 1.0f;
  }
  _385 = _localToneMappingParams.w;
  _386 = (_385 > 0.0f);
  if (_386) {
    _389 = _exposure0.x;
    _391 = _userImageAdjust.z;
    _392 = _391 * _389;
    _415 = _slopeParams.x;
    _416 = _slopeParams.y;
    _417 = _slopeParams.z;
    _419 = _offsetParams.x;
    _420 = _offsetParams.y;
    _421 = _offsetParams.z;
    _423 = _powerParams.x;
    _424 = _powerParams.y;
    _425 = _powerParams.z;
    _441 = exp2(log2(max(0.0f, (((_392 * max(0.0f, (((_367 * 1.70505f) - (_368 * 0.62179f)) - (_369 * 0.08326f)))) * _415) + _419))) * _423);
    _442 = exp2(log2(max(0.0f, (((max(0.0f, (((_368 * 1.1408f) - (_367 * 0.13026f)) - (_369 * 0.01055f))) * _392) * _416) + _420))) * _424);
    _443 = exp2(log2(max(0.0f, (((max(0.0f, (((_367 * -0.024f) - (_368 * 0.12897f)) + (_369 * 1.15297f))) * _392) * _417) + _421))) * _425);
    _444 = _powerParams.w;
    _445 = dot(float3(_441, _442, _443), float3(0.212671f, 0.71516f, 0.072169f));
    _452 = ((_441 - _445) * _444) + _445;
    _453 = ((_442 - _445) * _444) + _445;
    _454 = ((_443 - _445) * _444) + _445;
    _473 = min(max(log2(mad(_454, 0.079223745f, mad(_453, 0.0784336f, (_452 * 0.84247905f)))), -12.47393f), 4.026069f) + 12.47393f;
    _474 = min(max(log2(mad(_454, 0.07916613f, mad(_453, 0.87846863f, (_452 * 0.042328242f)))), -12.47393f), 4.026069f) + 12.47393f;
    _475 = min(max(log2(mad(_454, 0.879143f, mad(_453, 0.0784336f, (_452 * 0.042375654f)))), -12.47393f), 4.026069f) + 12.47393f;
    _476 = _473 * 0.060606062f;
    _477 = _474 * 0.060606062f;
    _478 = _475 * 0.060606062f;
    _479 = _476 * _476;
    _480 = _477 * _477;
    _481 = _478 * _478;
    _527 = min(0.0f, (-0.0f - (((_473 * 0.0072181816f) + ((_479 * 0.4298f) + (((_479 * _479) * ((31.96f - (_473 * 2.4327273f)) + (_479 * 15.5f))) - ((_473 * 0.41624245f) * _479)))) + -0.00232f)));
    _528 = min(0.0f, (-0.0f - (((_474 * 0.0072181816f) + ((_480 * 0.4298f) + (((_480 * _480) * ((31.96f - (_474 * 2.4327273f)) + (_480 * 15.5f))) - ((_474 * 0.41624245f) * _480)))) + -0.00232f)));
    _529 = min(0.0f, (-0.0f - (((_475 * 0.0072181816f) + ((_481 * 0.4298f) + (((_481 * _481) * ((31.96f - (_475 * 2.4327273f)) + (_481 * 15.5f))) - ((_475 * 0.41624245f) * _481)))) + -0.00232f)));
    _530 = -0.0f - _527;
    _531 = -0.0f - _528;
    _532 = -0.0f - _529;
    _533 = dot(float3(_530, _531, _532), float3(0.2126f, 0.7152f, 0.0722f));
    _535 = _exposure2.x;
    _537 = _nightToneParm;
    if (_537 == 1) {
      _541 = _time.w;
      _550 = exp2(exp2(log2(abs((_541 * 0.11666667f) + -1.4f)) * 8.0f) * -1.442695f) + 1.0f;
      _551 = -0.79999995f / _550;
      _552 = -1.2f / _550;
      _553 = 0.20000005f / _550;
      _559 = saturate((_535 + -0.6f) * 0.10638298f);  // [sem: expr_sat]
      _562 = saturate((_535 + -0.1f) * 2.0f);  // [sem: expr_sat]
      _569 = (_551 + 1.4f) + (_562 * (-0.39999998f - _551));
      _570 = (_552 + 1.6f) + (_562 * (-0.6f - _552));
      _571 = (_553 + 0.9f) + (_562 * (0.5f - _553));
      _588 = (lerp(_570, 1.2f, _559));  // [sem: blended]
      _589 = (lerp(_569, 1.0f, _559));  // [sem: blended]
      _590 = (lerp(_571, 1.4f, _559));  // [sem: blended]
    } else {
      _588 = ((saturate((_535 + -3.0f) * 0.14285715f) * 0.20000005f) + 1.0f);  // [sem: blended]
      _589 = 1.0f;  // [sem: blended]
      _590 = 1.4f;  // [sem: blended]
    }
    _600 = 1.0f - _588;
    _625 = ((exp2(log2(((saturate((_527 * _527) * _530) * _600) + _588) * _530) * _589) - _533) * _590) + _533;
    _626 = ((exp2(log2(((saturate((_528 * _528) * _531) * _600) + _588) * _531) * _589) - _533) * _590) + _533;
    _627 = ((exp2(log2(((saturate((_529 * _529) * _532) * _600) + _588) * _532) * _589) - _533) * _590) + _533;
    _646 = saturate(exp2(log2(mad(_627, -0.09902974f, mad(_626, -0.09802088f, (_625 * 1.196879f)))) * 2.2f));  // [sem: expr_sat]
    _647 = saturate(exp2(log2(mad(_627, -0.098961174f, mad(_626, 1.1519032f, (_625 * -0.052896854f)))) * 2.2f));  // [sem: expr_sat]
    _648 = saturate(exp2(log2(mad(_627, 1.1510737f, mad(_626, -0.09804345f, (_625 * -0.052971635f)))) * 2.2f));  // [sem: expr_sat]
    _649 = _etcParams.z;
    if (_649 == 0.0f) {
      _652 = _etcParams.w;
      _654 = 1.0f - abs(_652);
      _658 = saturate(_652);  // [sem: _652_sat]
      _659 = (_654 * _646) + _658;
      _660 = (_654 * _647) + _658;
      _661 = (_654 * _648) + _658;
      _663 = _colorGradingParams.w;
      if (_663 > 0.0f) {
        _666 = saturate(_663);  // [sem: _663_sat]
        _683 = (((max(0.0f, (1.0f - _659)) - _659) * _666) + _659);
        _684 = (((max(0.0f, (1.0f - _660)) - _660) * _666) + _660);
        _685 = (((max(0.0f, (1.0f - _661)) - _661) * _666) + _661);
      } else {
        _683 = _659;
        _684 = _660;
        _685 = _661;
      }
      _686 = _userImageAdjust.x;
      _687 = _userImageAdjust.y;
      _691 = _687 + 1.0f;
      _695 = _686 + 0.5f;
      _696 = ((_683 + -0.5f) * _691) + _695;
      _697 = ((_684 + -0.5f) * _691) + _695;
      _698 = ((_685 + -0.5f) * _691) + _695;
      _700 = _colorBlind0.x;
      _701 = _colorBlind0.y;
      _702 = _colorBlind0.z;
      _704 = _colorBlind1.x;
      _705 = _colorBlind1.y;
      _706 = _colorBlind1.z;
      _708 = _colorBlind2.x;
      _709 = _colorBlind2.y;
      _710 = _colorBlind2.z;
      _723 = _userImageAdjust.w;
      _728 = 2.2f / ((min(max(_723, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _739 = exp2(log2(saturate(mad(_702, _698, mad(_701, _697, (_700 * _696))))) * _728);
      _740 = exp2(log2(saturate(mad(_706, _698, mad(_705, _697, (_704 * _696))))) * _728);
      _741 = exp2(log2(saturate(mad(_710, _698, mad(_709, _697, (_708 * _696))))) * _728);
    } else {
      _739 = _646;
      _740 = _647;
      _741 = _648;
    }
  } else {
    _739 = _367;
    _740 = _368;
    _741 = _369;
  }
  if (_372 > 1.0f) {
    _750 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _751 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _755 = saturate(1.0f - (dot(float2(_750, _751), float2(_750, _751)) * saturate(_372 + -1.0f)));  // [sem: expr_sat]
    _760 = (_755 * _739);
    _761 = (_755 * _740);
    _762 = (_755 * _741);
  } else {
    _760 = _739;
    _761 = _740;
    _762 = _741;
  }
  _763 = _etcParams.z;
  if (and(_386, (_763 > 0.0f))) {
    _792 = select((_760 <= 0.0031308f), (_760 * 12.92f), (((pow(_760, 0.41666666f)) * 1.055f) + -0.055f));
    _793 = select((_761 <= 0.0031308f), (_761 * 12.92f), (((pow(_761, 0.41666666f)) * 1.055f) + -0.055f));
    _794 = select((_762 <= 0.0031308f), (_762 * 12.92f), (((pow(_762, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _792 = _760;
    _793 = _761;
    _794 = _762;
  }
  if (!(!(_372 >= 1.0f))) {
    _798 = _viewDir.w;
    _799 = (float)((uint)((uint)(_370)));
    if (!(_799 < _798)) {
      _803 = _screenSizeAndInvSize.y;
      if (!(_799 >= (_803 - _798))) {
        _808 = _792;
        _809 = _793;
        _810 = _794;
      } else {
        _808 = 0.0f;
        _809 = 0.0f;
        _810 = 0.0f;
      }
    } else {
      _808 = 0.0f;
      _809 = 0.0f;
      _810 = 0.0f;
    }
  } else {
    _808 = _792;
    _809 = _793;
    _810 = _794;
  }
  SV_Target.x = _808;
  SV_Target.y = _809;
  SV_Target.z = _810;
  SV_Target.w = _383;
  return SV_Target;
}
