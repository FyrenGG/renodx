// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports "../../common.hlsl" for the common RenoDX color and shader-injection declarations used below.
#include "../../common.hlsl"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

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

cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b45, space35) {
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
  float _14;
  float _80;
  float _81;
  float _98;
  float _99;
  float _100;
  float _101;
  float _102;
  float _103;
  float _123;
  float _124;
  float _168;
  float _169;
  float _170;
  float _230;
  float _231;
  float _232;
  float _335;
  float _357;
  float _358;
  float _359;
  float _18;
  float _19;
  float _20;
  float _23;
  float _24;
  float _25;
  float _26;
  float _27;
  float _41;
  float _59;
  float _60;
  float4 _84;
  float4 _92;
  float _105;
  float _126;
  float _133;
  float _134;
  float _135;
  float _139;
  float _144;
  float _148;
  float _153;
  float _157;
  float _163;
  float _199;
  float _201;
  float _205;
  float _206;
  float _207;
  float _208;
  float _210;
  float _213;
  float _234;
  float _235;
  float _239;
  float _243;
  float _244;
  float _245;
  float _246;
  float _248;
  float _249;
  float _250;
  float _252;
  float _253;
  float _254;
  float _256;
  float _257;
  float _258;
  float _271;
  float _276;
  float _287;
  float _288;
  float _289;
  float _291;
  float _292;
  float _293;
  float _295;
  float _296;
  float _297;
  float _299;
  float _300;
  float _301;
  float _303;
  float _304;
  float _305;
  float _317;
  float _320;
  float _321;
  float _322;
  float _324;
  float _338;
  float _339;
  float _343;
  float _348;
  float _352;
  _14 = _postProcessParams1.z;
  if (_14 > 0.0f) {
    _18 = _screenSizeAndInvSize.y;
    _19 = _screenSizeAndInvSize.z;
    _20 = _postProcessParams1.x;
    _23 = ((_20 * 0.5f) * _18) * _19;
    _24 = _postProcessParams1.y;
    _25 = _24 * -0.5f;
    _26 = _screenSizeAndInvSize.w;
    _27 = _postProcessParams1.w;
    [branch]
    if (_27 > 0.5f) {
      _41 = 1.0f - (max(max(max((abs(_23) - (_19 * 4.0f)), 0.0f), max((abs(_25) - (_26 * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _80 = min(max(((0.5f - _23) + (_41 * (TEXCOORD.x + -0.5f))), _19), (1.0f - _19));
      _81 = min(max(((0.5f - _25) + (_41 * (TEXCOORD.y + -0.5f))), _26), (1.0f - _26));
    } else {
      _59 = 1.0f - (_19 * 2.0f);
      _60 = 1.0f - (_26 * 2.0f);
      _80 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _19) - _23) / _59))) * _59) + _19);
      _81 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _25) - _26) / _60))) * _60) + _26);
    }
    _84 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_80, _81), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _98 = _80;
    _99 = _81;
    _100 = _84.x;
    _101 = _84.y;
    _102 = _84.z;
    _103 = _84.w;
  } else {
    _92 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _98 = TEXCOORD.x;
    _99 = TEXCOORD.y;
    _100 = _92.x;
    _101 = _92.y;
    _102 = _92.z;
    _103 = _92.w;
  }
  _105 = _postProcessParams.w;
  if (_105 > 0.0f) {
    _123 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_105 * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _98), _99), 0.0f))).x);
    _124 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_98, ((_105 * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _99)), 0.0f))).z);
  } else {
    _123 = _100;
    _124 = _102;
  }
  // RenoDX: >>> [Patch: FinalChromaticAberration] [Version: 1.16.00]
  // Description: Scales only the native red/blue chromatic-aberration offsets between the unchanged center sample and native shifted samples. The effective scalar is 1 when RenoDX is Off, preserving the native offsets.
  _123 = lerp(_100, _123, CUSTOM_CHROMATIC_ABERRATION);
  _124 = lerp(_102, _124, CUSTOM_CHROMATIC_ABERRATION);
  // RenoDX: <<< [Patch: FinalChromaticAberration]

  _126 = _slopeParams.w;
  // RenoDX: >>> [Patch: CustomFilmGrainGate] [Version: 1.16.00]
  // Description: Keeps the native film-grain branch enabled only when its native strength is positive and RenoDX custom film grain is not selected. RenoDX Off clears the custom type flag, restoring the native condition.
  bool vanilla_film_grain = (_slopeParams.w > 0.0f) && CUSTOM_FILM_GRAIN_TYPE == 0;
  if (vanilla_film_grain) {
  // RenoDX: <<< [Patch: CustomFilmGrainGate]
    _133 = _time.x;
    _134 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _133;
    _135 = _134 * 0.7692308f;
    _139 = frac(abs(_135));
    _144 = _134 * 0.08130081f;
    _148 = frac(abs(_144));
    _153 = ((select((_144 >= (-0.0f - _144)), _148, (-0.0f - _148)) * 1230.0f) + 10.0f) * ((select((_135 >= (-0.0f - _135)), _139, (-0.0f - _139)) * 13.0f) + 1.0f);
    _157 = frac(abs(_153));
    _163 = ((0.0075000525f - (select((_153 >= (-0.0f - _153)), _157, (-0.0f - _157)) * 0.15f)) * _126) + 1.0f;
    _168 = (_163 * _123);
    _169 = (_163 * _101);
    _170 = (_163 * _124);
  } else {
    _168 = _123;
    _169 = _101;
    _170 = _124;
  }
  // RenoDX: >>> [Patch: FinalCustomPostProcessingSDR] [Version: 1.13.00]
  // Description: When custom film grain or sharpening is selected, decodes the native sRGB-domain color, applies the shared post-process once, and restores the native sRGB storage encoding. RenoDX Off clears both type flags, so this block does not execute. The neighbor taps are centered on the native screen-shift UV float2(_98, _99), the UV the center color was sampled at, so the taps stay aligned with the center while the shift is active (the UV equals TEXCOORD when it is not).
  if (CUSTOM_FILM_GRAIN_TYPE != 0 || CUSTOM_SHARPENING_TYPE != 0) {
    float3 color_bt709 = renodx::color::srgb::Decode(float3(_168, _169, _170));
    color_bt709 = CustomPostProcessing(color_bt709, float2(_98, _99), __3__36__0__0__g_sceneColor, __0__4__0__0__g_staticBilinearClamp, 1);
    color_bt709 = renodx::color::srgb::Encode(color_bt709);
    _168 = color_bt709.x;
    _169 = color_bt709.y;
    _170 = color_bt709.z;
  }
  // RenoDX: <<< [Patch: FinalCustomPostProcessingSDR]

  _199 = _etcParams.w;
  _201 = 1.0f - abs(_199);
  _205 = saturate(_199);  // [sem: _199_sat]
  _206 = (_201 * saturate(select((_168 < 0.04045f), (_168 * 0.07739938f), exp2(log2((_168 + 0.055f) * 0.94786733f) * 2.4f)))) + _205;
  _207 = (_201 * saturate(select((_169 < 0.04045f), (_169 * 0.07739938f), exp2(log2((_169 + 0.055f) * 0.94786733f) * 2.4f)))) + _205;
  _208 = (_201 * saturate(select((_170 < 0.04045f), (_170 * 0.07739938f), exp2(log2((_170 + 0.055f) * 0.94786733f) * 2.4f)))) + _205;
  _210 = _colorGradingParams.w;
  if (_210 > 0.0f) {
    _213 = saturate(_210);  // [sem: _210_sat]
    _230 = (((max(0.0f, (1.0f - _206)) - _206) * _213) + _206);
    _231 = (((max(0.0f, (1.0f - _207)) - _207) * _213) + _207);
    _232 = (((max(0.0f, (1.0f - _208)) - _208) * _213) + _208);
  } else {
    _230 = _206;
    _231 = _207;
    _232 = _208;
  }
  _234 = _userImageAdjust.x;
  _235 = _userImageAdjust.y;
  _239 = _235 + 1.0f;
  _243 = _234 + 0.5f;
  _244 = (_239 * (_230 + -0.5f)) + _243;
  _245 = (_239 * (_231 + -0.5f)) + _243;
  _246 = (_239 * (_232 + -0.5f)) + _243;
  _248 = _colorBlind0.x;
  _249 = _colorBlind0.y;
  _250 = _colorBlind0.z;
  _252 = _colorBlind1.x;
  _253 = _colorBlind1.y;
  _254 = _colorBlind1.z;
  _256 = _colorBlind2.x;
  _257 = _colorBlind2.y;
  _258 = _colorBlind2.z;
  _271 = _userImageAdjust.w;
  _276 = 2.2f / ((min(max(_271, -1.0f), 1.0f) * 0.8f) + 2.2f);
  _287 = (TEXCOORD.x * 2.0f) + -1.0f;
  _288 = TEXCOORD.y * 2.0f;
  _289 = 1.0f - _288;
  _291 = _projToPrevProj[0].x;
  _292 = _projToPrevProj[1].x;
  _293 = _projToPrevProj[3].x;
  _295 = _projToPrevProj[0].y;
  _296 = _projToPrevProj[1].y;
  _297 = _projToPrevProj[3].y;
  _299 = _projToPrevProj[0].z;
  _300 = _projToPrevProj[1].z;
  _301 = _projToPrevProj[3].z;
  _303 = _projToPrevProj[0].w;
  _304 = _projToPrevProj[1].w;
  _305 = _projToPrevProj[3].w;
  _317 = mad(_301, 1e-07f, mad(_297, _289, (_293 * _287))) + _305;
  _320 = ((mad(_299, 1e-07f, mad(_295, _289, (_291 * _287))) + _303) / _317) - _287;
  _321 = ((mad(_300, 1e-07f, mad(_296, _289, (_292 * _287))) + _304) / _317) - _289;
  _322 = _postProcessParams.x;
  _324 = _localToneMappingParams.w;
  if (_324 > 0.0f) {
    _335 = saturate(1.0f - (sqrt((_321 * _321) + (_320 * _320)) * 2.0f));  // [sem: expr_sat]
  } else {
    _335 = 1.0f;  // [sem: expr_sat]
  }
  _338 = abs(_287);
  _339 = abs(_288 + -1.0f);
  // RenoDX: >>> [Patch: FinalVignetteStrength] [Version: 1.16.00]
  // Description: The native final pass derives its vignette attenuation from _postProcessParams.x and the squared screen-space radius. This block multiplies only that native coefficient by CUSTOM_VIGNETTE so the control scales the existing vignette without changing its center, falloff equation, saturation, or output routing. CUSTOM_VIGNETTE resolves to 1 when RenoDX is Off, restoring the native expression.
  _343 = saturate(1.0f - ((_335 * _322 * CUSTOM_VIGNETTE) * dot(float2(_338, _339), float2(_338, _339))));  // [sem: expr_sat]
  // RenoDX: <<< [Patch: FinalVignetteStrength]
  _348 = _viewDir.w;
  if (!(SV_Position.y < _348)) {
    _352 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_352 - _348))) {
      _357 = (_343 * exp2(log2(saturate(mad(_250, _246, mad(_249, _245, (_244 * _248))))) * _276));
      _358 = (_343 * exp2(log2(saturate(mad(_254, _246, mad(_253, _245, (_244 * _252))))) * _276));
      _359 = (_343 * exp2(log2(saturate(mad(_258, _246, mad(_257, _245, (_244 * _256))))) * _276));
    } else {
      _357 = 0.0f;
      _358 = 0.0f;
      _359 = 0.0f;
    }
  } else {
    _357 = 0.0f;
    _358 = 0.0f;
    _359 = 0.0f;
  }
  SV_Target.x = _357;
  SV_Target.y = _358;
  SV_Target.z = _359;
  SV_Target.w = _103;

  // RenoDX: >>> [Patch: FinalizePostProcessSDR] [Version: 1.13.00]
  // Description: Runs the shared SDR finalizer after the native output has been assembled so enabled RenoDX display adjustments are applied once. Its effective controls are neutral when RenoDX is Off.
  SV_Target.xyz = FinalizeSDR(SV_Target.xyz, _sunDirection.y, _moonDirection.y);
  // RenoDX: <<< [Patch: FinalizePostProcessSDR]
  return SV_Target;
}
