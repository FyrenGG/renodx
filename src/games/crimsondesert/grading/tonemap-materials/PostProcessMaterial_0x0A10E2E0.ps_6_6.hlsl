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


Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t17, space36);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b16, space35) {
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

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Reuses this shader's native SceneConstantBuffer time field, imports the shared tonemap declarations consumed by the material grading path, and begins suppressing the duplicate native exposure declaration.
#define RENODX_TONEMAP_EXTERNAL_SCENE_CONSTANT_BUFFER 1
#define RENODX_TONEMAP_SCENE_TIME_W _time.w
#include "../tonemap.hlsli"
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b30, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of the native ExposureConstantBuffer so any intervening unrelated native declarations remain live.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Begins suppressing native GlobalPushConstants because tonemap.hlsli provides the ABI-compatible live declaration consumed by the material grading path.
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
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
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of native GlobalPushConstants so the following unrelated native declarations remain live.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

cbuffer __3__1__0__0__PostProcessSizeConstant : register(b1, space1) {
  float4 _srcTargetSizeAndInv : packoffset(c000.x);
  float4 _destTargetSizAndInv : packoffset(c001.x);
};

cbuffer __3__1__0__0__PostProcessMaterialIndex : register(b2, space1) {
  int _materialIndex : packoffset(c000.x);
  int _passIndex : packoffset(c000.y);
};

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Begins suppressing the native ColorBlindConstantBuffer because tonemap.hlsli provides the ABI-compatible live declaration used by the material grading path.
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b47, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of the native ColorBlindConstantBuffer so all following native declarations compile normally.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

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
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_367, _368, _369));
    _646 = _rndx_tonemapped_color.x;
    _647 = _rndx_tonemapped_color.y;
    _648 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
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
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_372 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _755 = saturate(1.0f - (dot(float2(_750, _751), float2(_750, _751)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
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
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_808, _809, _810), _sunDirection.y, _moonDirection.y);
    _808 = _rndx_final_color.x;
    _809 = _rndx_final_color.y;
    _810 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _808;
  SV_Target.y = _809;
  SV_Target.z = _810;
  SV_Target.w = _383;
  return SV_Target;
}
