struct PostProcessOutlineStruct {
  float _outlineColorR;
  float _outlineColorG;
  float _outlineColorB;
};


Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

Texture2D<uint> __3__36__0__0__g_CustomRenderPassValue : register(t55, space36);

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

cbuffer __3__1__0__0__PostProcessMaterialIndex : register(b2, space1) {
  int _materialIndex : packoffset(c000.x);
  int _passIndex : packoffset(c000.y);
};

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Begins suppressing the native ColorBlindConstantBuffer because tonemap.hlsli provides the ABI-compatible live declaration used by the material grading path.
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
cbuffer __3__35__0__0__ColorBlindConstantBuffer : register(b45, space35) {
  float4 _colorBlind0 : packoffset(c000.x);
  float4 _colorBlind1 : packoffset(c001.x);
  float4 _colorBlind2 : packoffset(c002.x);
};
// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Closes suppression of the native ColorBlindConstantBuffer so all following native declarations compile normally.
#endif
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

struct BindlessParameters_PostProcessOutline {
  PostProcessOutlineStruct BindlessParameters_PostProcessOutline;
};

typedef BindlessParameters_PostProcessOutline BindlessParameters_PostProcessOutline_t;
ConstantBuffer<BindlessParameters_PostProcessOutline_t> BindlessParameters_PostProcessOutline[] : register(b0, space100);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _18;
  float _20;
  float _21;
  uint2 _29;
  float _77;
  float _78;
  float _79;
  float _93;
  float _298;
  float _299;
  float _300;
  float _393;
  float _394;
  float _395;
  float _449;
  float _450;
  float _451;
  float _470;
  float _471;
  float _472;
  float _502;
  float _503;
  float _504;
  float _518;
  float _519;
  float _520;
  int _49;
  float _56;
  float _57;
  int _58;
  float _65;
  float _66;
  int _67;
  float _74;
  float _75;
  uint _80;
  float _82;
  float _95;
  bool _96;
  float _99;
  float _101;
  float _102;
  float _125;
  float _126;
  float _127;
  float _129;
  float _130;
  float _131;
  float _133;
  float _134;
  float _135;
  float _151;
  float _152;
  float _153;
  float _154;
  float _155;
  float _162;
  float _163;
  float _164;
  float _183;
  float _184;
  float _185;
  float _186;
  float _187;
  float _188;
  float _189;
  float _190;
  float _191;
  float _237;
  float _238;
  float _239;
  float _240;
  float _241;
  float _242;
  float _243;
  float _245;
  int _247;
  float _251;
  float _260;
  float _261;
  float _262;
  float _263;
  float _269;
  float _272;
  float _279;
  float _280;
  float _281;
  float _310;
  float _335;
  float _336;
  float _337;
  float _356;
  float _357;
  float _358;
  float _359;
  float _362;
  float _364;
  float _368;
  float _369;
  float _370;
  float _371;
  float _373;
  float _376;
  float _396;
  float _397;
  float _401;
  float _405;
  float _406;
  float _407;
  float _408;
  float _410;
  float _411;
  float _412;
  float _414;
  float _415;
  float _416;
  float _418;
  float _419;
  float _420;
  float _433;
  float _438;
  float _460;
  float _461;
  float _465;
  float _473;
  float _508;
  float _509;
  float _513;
  _18 = _materialIndex;
  _20 = _bufferSizeAndInvSize.x;
  _21 = _bufferSizeAndInvSize.y;
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_29.x, _29.y);
  if (((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_29.x))))))) + 0.5f) * ((float)((int)((int)(_20 * TEXCOORD.x)))))), ((int)((((float)((int)((int)((float)((int)((int)(_29.y))))))) + 0.5f) * ((float)((int)((int)(_21 * TEXCOORD.y)))))), 0)))).x) & 255) == 30) {
    _49 = WaveReadLaneFirst(_18);
    // [sem: bindlessParameters_PostProcessOutline_load]
    _56 = BindlessParameters_PostProcessOutline[((int)((uint)((uint)(select(((uint)_49 < (uint)170000), _49, 0))) + (uint)(0)))].BindlessParameters_PostProcessOutline._outlineColorR;
    _57 = WaveReadLaneFirst(_56);  // [sem: bindlessParameters_PostProcessOutline_load_derived]
    _58 = WaveReadLaneFirst(_18);
    // [sem: bindlessParameters_PostProcessOutline_load]
    _65 = BindlessParameters_PostProcessOutline[((int)((uint)((uint)(select(((uint)_58 < (uint)170000), _58, 0))) + (uint)(0)))].BindlessParameters_PostProcessOutline._outlineColorB;
    _66 = WaveReadLaneFirst(_65);  // [sem: bindlessParameters_PostProcessOutline_load_derived]
    _67 = WaveReadLaneFirst(_18);
    // [sem: bindlessParameters_PostProcessOutline_load]
    _74 = BindlessParameters_PostProcessOutline[((int)((uint)((uint)(select(((uint)_67 < (uint)170000), _67, 0))) + (uint)(0)))].BindlessParameters_PostProcessOutline._outlineColorG;
    _75 = WaveReadLaneFirst(_74);  // [sem: bindlessParameters_PostProcessOutline_load_derived]
    _77 = _57;
    _78 = _66;
    _79 = _75;
  } else {
    _77 = 0.0f;
    _78 = 0.0f;
    _79 = 0.0f;
  }
  _80 = (uint)(SV_Position.y);
  _82 = _etcParams.y;
  if (_82 == 1.0f) {
    _93 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _80, 0)))).x) & 127)))) + 0.5f);
  } else {
    _93 = 1.0f;
  }
  _95 = _localToneMappingParams.w;
  _96 = (_95 > 0.0f);
  if (_96) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_77, _78, _79));
    _356 = _rndx_tonemapped_color.x;
    _357 = _rndx_tonemapped_color.y;
    _358 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _359 = _etcParams.z;
    if (_359 == 0.0f) {
      _362 = _etcParams.w;
      _364 = 1.0f - abs(_362);
      _368 = saturate(_362);  // [sem: _362_sat]
      _369 = (_364 * _356) + _368;
      _370 = (_364 * _357) + _368;
      _371 = (_364 * _358) + _368;
      _373 = _colorGradingParams.w;
      if (_373 > 0.0f) {
        _376 = saturate(_373);  // [sem: _373_sat]
        _393 = (((max(0.0f, (1.0f - _369)) - _369) * _376) + _369);
        _394 = (((max(0.0f, (1.0f - _370)) - _370) * _376) + _370);
        _395 = (((max(0.0f, (1.0f - _371)) - _371) * _376) + _371);
      } else {
        _393 = _369;
        _394 = _370;
        _395 = _371;
      }
      _396 = _userImageAdjust.x;
      _397 = _userImageAdjust.y;
      _401 = _397 + 1.0f;
      _405 = _396 + 0.5f;
      _406 = ((_393 + -0.5f) * _401) + _405;
      _407 = ((_394 + -0.5f) * _401) + _405;
      _408 = ((_395 + -0.5f) * _401) + _405;
      _410 = _colorBlind0.x;
      _411 = _colorBlind0.y;
      _412 = _colorBlind0.z;
      _414 = _colorBlind1.x;
      _415 = _colorBlind1.y;
      _416 = _colorBlind1.z;
      _418 = _colorBlind2.x;
      _419 = _colorBlind2.y;
      _420 = _colorBlind2.z;
      _433 = _userImageAdjust.w;
      _438 = 2.2f / ((min(max(_433, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _449 = exp2(log2(saturate(mad(_412, _408, mad(_411, _407, (_410 * _406))))) * _438);
      _450 = exp2(log2(saturate(mad(_416, _408, mad(_415, _407, (_414 * _406))))) * _438);
      _451 = exp2(log2(saturate(mad(_420, _408, mad(_419, _407, (_418 * _406))))) * _438);
    } else {
      _449 = _356;
      _450 = _357;
      _451 = _358;
    }
  } else {
    _449 = _77;
    _450 = _78;
    _451 = _79;
  }
  if (_82 > 1.0f) {
    _460 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _461 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_82 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _465 = saturate(1.0f - (dot(float2(_460, _461), float2(_460, _461)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _470 = (_465 * _449);
    _471 = (_465 * _450);
    _472 = (_465 * _451);
  } else {
    _470 = _449;
    _471 = _450;
    _472 = _451;
  }
  _473 = _etcParams.z;
  if (and(_96, (_473 > 0.0f))) {
    _502 = select((_470 <= 0.0031308f), (_470 * 12.92f), (((pow(_470, 0.41666666f)) * 1.055f) + -0.055f));
    _503 = select((_471 <= 0.0031308f), (_471 * 12.92f), (((pow(_471, 0.41666666f)) * 1.055f) + -0.055f));
    _504 = select((_472 <= 0.0031308f), (_472 * 12.92f), (((pow(_472, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _502 = _470;
    _503 = _471;
    _504 = _472;
  }
  if (!(!(_82 >= 1.0f))) {
    _508 = _viewDir.w;
    _509 = (float)((uint)((uint)(_80)));
    if (!(_509 < _508)) {
      _513 = _screenSizeAndInvSize.y;
      if (!(_509 >= (_513 - _508))) {
        _518 = _502;
        _519 = _503;
        _520 = _504;
      } else {
        _518 = 0.0f;
        _519 = 0.0f;
        _520 = 0.0f;
      }
    } else {
      _518 = 0.0f;
      _519 = 0.0f;
      _520 = 0.0f;
    }
  } else {
    _518 = _502;
    _519 = _503;
    _520 = _504;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_518, _519, _520), _sunDirection.y, _moonDirection.y);
    _518 = _rndx_final_color.x;
    _519 = _rndx_final_color.y;
    _520 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _518;
  SV_Target.y = _519;
  SV_Target.z = _520;
  SV_Target.w = _93;
  return SV_Target;
}
