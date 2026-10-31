// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports "../../common.hlsl" for the common RenoDX color and shader-injection declarations used below.
#include "../../common.hlsl"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t16, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t79, space36);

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

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b47, space35) {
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
  float _81;
  float _82;
  float _99;
  float _100;
  float _101;
  float _102;
  float _103;
  float _104;
  float _124;
  float _125;
  float _169;
  float _170;
  float _171;
  float _258;
  float _259;
  float _260;
  float _320;
  float _321;
  float _322;
  float _425;
  float _24;
  float _26;
  float _42;
  float _60;
  float _61;
  float4 _85;
  float4 _93;
  float _135;
  float _136;
  float _140;
  float _145;
  float _149;
  float _154;
  float _158;
  float _164;
  uint _179;
  uint _180;
  float _183;
  float _191;
  float4 _199;
  float4 _204;
  float4 _209;
  float4 _214;
  float _225;
  float _232;
  float _235;
  float _291;
  float _295;
  float _296;
  float _297;
  float _298;
  float _303;
  float _329;
  float _333;
  float _334;
  float _335;
  float _336;
  float _366;
  float _377;
  float _378;
  float _379;
  float _407;
  float _410;
  float _411;
  float _428;
  float _429;
  float _433;
  bool _442;
  if (_postProcessParams1.z > 0.0f) {
    _24 = ((_postProcessParams1.x * 0.5f) * _screenSizeAndInvSize.y) * _screenSizeAndInvSize.z;
    _26 = _postProcessParams1.y * -0.5f;
    [branch]
    if (_postProcessParams1.w > 0.5f) {
      _42 = 1.0f - (max(max(max((abs(_24) - (_screenSizeAndInvSize.z * 4.0f)), 0.0f), max((abs(_26) - (_screenSizeAndInvSize.w * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _81 = min(max(((0.5f - _24) + (_42 * (TEXCOORD.x + -0.5f))), _screenSizeAndInvSize.z), (1.0f - _screenSizeAndInvSize.z));
      _82 = min(max(((0.5f - _26) + (_42 * (TEXCOORD.y + -0.5f))), _screenSizeAndInvSize.w), (1.0f - _screenSizeAndInvSize.w));
    } else {
      _60 = 1.0f - (_screenSizeAndInvSize.z * 2.0f);
      _61 = 1.0f - (_screenSizeAndInvSize.w * 2.0f);
      _81 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _screenSizeAndInvSize.z) - _24) / _60))) * _60) + _screenSizeAndInvSize.z);
      _82 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _26) - _screenSizeAndInvSize.w) / _61))) * _61) + _screenSizeAndInvSize.w);
    }
    _85 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_81, _82), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _99 = _81;
    _100 = _82;
    _101 = _85.x;
    _102 = _85.y;
    _103 = _85.z;
    _104 = _85.w;
  } else {
    _93 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _99 = TEXCOORD.x;
    _100 = TEXCOORD.y;
    _101 = _93.x;
    _102 = _93.y;
    _103 = _93.z;
    _104 = _93.w;
  }
  if (_postProcessParams.w > 0.0f) {
    _124 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_postProcessParams.w * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _99), _100), 0.0f))).x);
    _125 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_99, ((_postProcessParams.w * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _100)), 0.0f))).z);
  } else {
    _124 = _101;
    _125 = _103;
  }
  // RenoDX: >>> [Patch: FinalChromaticAberration] [Version: 1.16.00]
  // Description: Scales only the native red/blue chromatic-aberration offsets between the unchanged center sample and native shifted samples. The effective scalar is 1 when RenoDX is Off, preserving the native offsets.
  _124 = lerp(_101, _124, CUSTOM_CHROMATIC_ABERRATION);
  _125 = lerp(_103, _125, CUSTOM_CHROMATIC_ABERRATION);
  // RenoDX: <<< [Patch: FinalChromaticAberration]

  // RenoDX: >>> [Patch: CustomFilmGrainGate] [Version: 1.16.00]
  // Description: Keeps the native film-grain branch enabled only when its native strength is positive and RenoDX custom film grain is not selected. RenoDX Off clears the custom type flag, restoring the native condition.
  bool vanilla_film_grain = (_slopeParams.w > 0.0f) && CUSTOM_FILM_GRAIN_TYPE == 0;
  if (vanilla_film_grain) {
  // RenoDX: <<< [Patch: CustomFilmGrainGate]
    _135 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _time.x;
    _136 = _135 * 0.7692308f;
    _140 = frac(abs(_136));
    _145 = _135 * 0.08130081f;
    _149 = frac(abs(_145));
    _154 = ((select((_145 >= (-0.0f - _145)), _149, (-0.0f - _149)) * 1230.0f) + 10.0f) * ((select((_136 >= (-0.0f - _136)), _140, (-0.0f - _140)) * 13.0f) + 1.0f);
    _158 = frac(abs(_154));
    _164 = ((0.0075000525f - (select((_154 >= (-0.0f - _154)), _158, (-0.0f - _158)) * 0.15f)) * _slopeParams.w) + 1.0f;
    _169 = (_164 * _124);
    _170 = (_164 * _102);
    _171 = (_164 * _125);
  } else {
    _169 = _124;
    _170 = _102;
    _171 = _125;
  }
  // RenoDX: >>> [Patch: FinalCustomPostProcessingSDR] [Version: 1.13.00]
  // Description: When custom film grain or sharpening is selected, decodes the native sRGB-domain color, applies the shared post-process once, and restores the native sRGB storage encoding. RenoDX Off clears both type flags, so this block does not execute. The neighbor taps are centered on the native screen-shift UV float2(_99, _100), the UV the center color was sampled at, so the taps stay aligned with the center while the shift is active (the UV equals TEXCOORD when it is not).
  if (CUSTOM_FILM_GRAIN_TYPE != 0 || CUSTOM_SHARPENING_TYPE != 0) {
    float3 color_bt709 = renodx::color::srgb::Decode(float3(_169, _170, _171));
    color_bt709 = CustomPostProcessing(color_bt709, float2(_99, _100), __3__36__0__0__g_sceneColor, __0__4__0__0__g_staticBilinearClamp, 1);
    color_bt709 = renodx::color::srgb::Encode(color_bt709);
    _169 = color_bt709.x;
    _170 = color_bt709.y;
    _171 = color_bt709.z;
  }
  // RenoDX: <<< [Patch: FinalCustomPostProcessingSDR]

  _179 = (uint)(_screenSizeAndInvSize.x * saturate(_99));
  _180 = (uint)(_screenSizeAndInvSize.y * saturate(_100));
  _183 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_99, _100));  // [sem: _3__36__0__0__g_depth_sample]
  // RenoDX: >>> [Patch: FinalVanillaSharpeningGate] [Version: 1.16.00]
  // Description: The native depth-qualified sharpener would otherwise run before the RenoDX custom sharpening pass and apply two sharpeners to the same pixel. This block adds CUSTOM_SHARPENING_TYPE == 0 to the unchanged native depth condition so the native path runs only when custom sharpening is not selected. CUSTOM_SHARPENING_TYPE resolves to 0 when RenoDX is Off, restoring the native condition.
  if (CUSTOM_SHARPENING_TYPE == 0 && !((_183.x < 1e-07f) || (_183.x == 1.0f))) {
  // RenoDX: <<< [Patch: FinalVanillaSharpeningGate]
    _191 = select((_postProcessParams.z >= 1.0f), 1.0f, 0.25f);
    _199 = __3__36__0__0__g_sceneColor.Load(int3(_179, ((int)((uint)((uint)(_180)) + (uint)(-1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _204 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_179)) + (uint)(-1))), _180, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _209 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_179)) + (uint)(1))), _180, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _214 = __3__36__0__0__g_sceneColor.Load(int3(_179, ((int)((uint)((uint)(_180)) + (uint)(1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _225 = max(max(_170, _199.y), max(max(_204.y, _209.y), _214.y));
    _232 = sqrt(saturate(min(min(min(_170, _199.y), min(min(_204.y, _209.y), _214.y)), (1.0f - _225)) * (1.0f / _225))) * (-1.0f / (((1.0f - _191) * 8.0f) + (_191 * 5.0f)));
    _235 = 1.0f / ((_232 * 4.0f) + 1.0f);
    _258 = saturate(((_232 * (((_204.x + _199.x) + _209.x) + _214.x)) + _169) * _235);  // [sem: expr_sat]
    _259 = saturate(((_232 * (((_204.y + _199.y) + _209.y) + _214.y)) + _170) * _235);  // [sem: expr_sat]
    _260 = saturate(((_232 * (((_204.z + _199.z) + _209.z) + _214.z)) + _171) * _235);  // [sem: expr_sat]

    // RenoDX: >>> [Patch: FinalSharpeningStrength] [Version: 1.16.00]
    // Description: Scales only the native per-channel sharpening deltas before they are added back to the unchanged center color. The effective strength is 1 when RenoDX is Off, restoring the native equations.
    _258 = lerp(_169, _258, CUSTOM_SHARPENING);
    _259 = lerp(_170, _259, CUSTOM_SHARPENING);
    _260 = lerp(_171, _260, CUSTOM_SHARPENING);
    // RenoDX: <<< [Patch: FinalSharpeningStrength]
  } else {
    _258 = _169;  // [sem: expr_sat]
    _259 = _170;  // [sem: expr_sat]
    _260 = _171;  // [sem: expr_sat]
  }
  _291 = 1.0f - abs(_etcParams.w);
  _295 = saturate(_etcParams.w);  // [sem: expr_sat]
  _296 = (_291 * saturate(select((_258 < 0.04045f), (_258 * 0.07739938f), exp2(log2((_258 + 0.055f) * 0.94786733f) * 2.4f)))) + _295;
  _297 = (_291 * saturate(select((_259 < 0.04045f), (_259 * 0.07739938f), exp2(log2((_259 + 0.055f) * 0.94786733f) * 2.4f)))) + _295;
  _298 = (_291 * saturate(select((_260 < 0.04045f), (_260 * 0.07739938f), exp2(log2((_260 + 0.055f) * 0.94786733f) * 2.4f)))) + _295;
  if (_colorGradingParams.w > 0.0f) {
    _303 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
    _320 = (((max(0.0f, (1.0f - _296)) - _296) * _303) + _296);
    _321 = (((max(0.0f, (1.0f - _297)) - _297) * _303) + _297);
    _322 = (((max(0.0f, (1.0f - _298)) - _298) * _303) + _298);
  } else {
    _320 = _296;
    _321 = _297;
    _322 = _298;
  }
  _329 = _userImageAdjust.y + 1.0f;
  _333 = _userImageAdjust.x + 0.5f;
  _334 = (_329 * (_320 + -0.5f)) + _333;
  _335 = (_329 * (_321 + -0.5f)) + _333;
  _336 = (_329 * (_322 + -0.5f)) + _333;
  _366 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _377 = (TEXCOORD.x * 2.0f) + -1.0f;
  _378 = TEXCOORD.y * 2.0f;
  _379 = 1.0f - _378;
  _407 = mad((_projToPrevProj[3].z), 1e-07f, mad((_projToPrevProj[3].y), _379, ((_projToPrevProj[3].x) * _377))) + (_projToPrevProj[3].w);
  _410 = ((mad((_projToPrevProj[0].z), 1e-07f, mad((_projToPrevProj[0].y), _379, ((_projToPrevProj[0].x) * _377))) + (_projToPrevProj[0].w)) / _407) - _377;
  _411 = ((mad((_projToPrevProj[1].z), 1e-07f, mad((_projToPrevProj[1].y), _379, ((_projToPrevProj[1].x) * _377))) + (_projToPrevProj[1].w)) / _407) - _379;
  if (_localToneMappingParams.w > 0.0f) {
    _425 = saturate(1.0f - (sqrt((_411 * _411) + (_410 * _410)) * 2.0f));  // [sem: expr_sat]
  } else {
    _425 = 1.0f;  // [sem: expr_sat]
  }
  _428 = abs(_377);
  _429 = abs(_378 + -1.0f);
  // RenoDX: >>> [Patch: FinalVignetteStrength] [Version: 1.16.00]
  // Description: The native final pass derives its vignette attenuation from _postProcessParams.x and the squared screen-space radius. This block multiplies only that native coefficient by CUSTOM_VIGNETTE so the control scales the existing vignette without changing its center, falloff equation, saturation, or output routing. CUSTOM_VIGNETTE resolves to 1 when RenoDX is Off, restoring the native expression.
  _433 = saturate(1.0f - ((_425 * _postProcessParams.x * CUSTOM_VIGNETTE) * dot(float2(_428, _429), float2(_428, _429))));  // [sem: expr_sat]
  // RenoDX: <<< [Patch: FinalVignetteStrength]
  _442 = (!(SV_Position.y < _viewDir.w)) && (!(SV_Position.y >= (_screenSizeAndInvSize.y - _viewDir.w)));
  SV_Target.x = select(_442, (_433 * exp2(log2(saturate(mad(_colorBlind0.z, _336, mad(_colorBlind0.y, _335, (_334 * _colorBlind0.x))))) * _366)), 0.0f);
  SV_Target.y = select(_442, (_433 * exp2(log2(saturate(mad(_colorBlind1.z, _336, mad(_colorBlind1.y, _335, (_334 * _colorBlind1.x))))) * _366)), 0.0f);
  SV_Target.z = select(_442, (_433 * exp2(log2(saturate(mad(_colorBlind2.z, _336, mad(_colorBlind2.y, _335, (_334 * _colorBlind2.x))))) * _366)), 0.0f);
  SV_Target.w = _104;

  // RenoDX: >>> [Patch: FinalizePostProcessSDR] [Version: 1.13.00]
  // Description: Runs the shared SDR finalizer after the native output has been assembled so enabled RenoDX display adjustments are applied once. Its effective controls are neutral when RenoDX is Off.
  SV_Target.xyz = FinalizeSDR(SV_Target.xyz, _sunDirection.y, _moonDirection.y);
  // RenoDX: <<< [Patch: FinalizePostProcessSDR]
  return SV_Target;
}
