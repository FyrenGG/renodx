struct PostProcessTransition_CDStruct {
  uint _chapterNoiseTex;
  uint _chapterCardTex;
  uint _lensDirtTex;
  float _chapterTransition;
  uint _sceneTintColor;
  uint _chapterCardColor;
  uint _chapterBackgroundColor;
};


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

struct BindlessParameters_PostProcessTransition_CD {
  PostProcessTransition_CDStruct BindlessParameters_PostProcessTransition_CD;
};

typedef BindlessParameters_PostProcessTransition_CD BindlessParameters_PostProcessTransition_CD_t;
ConstantBuffer<BindlessParameters_PostProcessTransition_CD_t> BindlessParameters_PostProcessTransition_CD[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _19;
  int _20;
  float _27;
  float _28;
  float _38;
  float _39;
  float _40;
  float _54;
  float _259;
  float _260;
  float _261;
  float _354;
  float _355;
  float _356;
  float _410;
  float _411;
  float _412;
  float _431;
  float _432;
  float _433;
  float _463;
  float _464;
  float _465;
  float _479;
  float _480;
  float _481;
  float4 _33;
  uint _41;
  float _43;
  float _56;
  bool _57;
  float _60;
  float _62;
  float _63;
  float _86;
  float _87;
  float _88;
  float _90;
  float _91;
  float _92;
  float _94;
  float _95;
  float _96;
  float _112;
  float _113;
  float _114;
  float _115;
  float _116;
  float _123;
  float _124;
  float _125;
  float _144;
  float _145;
  float _146;
  float _147;
  float _148;
  float _149;
  float _150;
  float _151;
  float _152;
  float _198;
  float _199;
  float _200;
  float _201;
  float _202;
  float _203;
  float _204;
  float _206;
  int _208;
  float _212;
  float _221;
  float _222;
  float _223;
  float _224;
  float _230;
  float _233;
  float _240;
  float _241;
  float _242;
  float _271;
  float _296;
  float _297;
  float _298;
  float _317;
  float _318;
  float _319;
  float _320;
  float _323;
  float _325;
  float _329;
  float _330;
  float _331;
  float _332;
  float _334;
  float _337;
  float _357;
  float _358;
  float _362;
  float _366;
  float _367;
  float _368;
  float _369;
  float _371;
  float _372;
  float _373;
  float _375;
  float _376;
  float _377;
  float _379;
  float _380;
  float _381;
  float _394;
  float _399;
  float _421;
  float _422;
  float _426;
  float _434;
  float _469;
  float _470;
  float _474;
  _19 = _materialIndex;
  _20 = WaveReadLaneFirst(_19);
  // [sem: bindlessParameters_PostProcessTransition_CD_load]
  _27 = BindlessParameters_PostProcessTransition_CD[((int)((uint)((uint)(select(((uint)_20 < (uint)170000), _20, 0))) + (uint)(0)))].BindlessParameters_PostProcessTransition_CD._chapterTransition;
  _28 = WaveReadLaneFirst(_27);  // [sem: bindlessParameters_PostProcessTransition_CD_load_derived]
  if (_28 > 0.0f) {
    _33 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _38 = _33.x;  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _39 = _33.y;  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _40 = _33.z;  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  } else {
    _38 = 0.0f;  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _39 = 0.0f;  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
    _40 = 0.0f;  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  }
  _41 = (uint)(SV_Position.y);
  _43 = _etcParams.y;
  if (_43 == 1.0f) {
    _54 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _41, 0)))).x) & 127)))) + 0.5f);
  } else {
    _54 = 0.0f;
  }
  _56 = _localToneMappingParams.w;
  _57 = (_56 > 0.0f);
  if (_57) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_38, _39, _40));
    _317 = _rndx_tonemapped_color.x;
    _318 = _rndx_tonemapped_color.y;
    _319 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _320 = _etcParams.z;
    if (_320 == 0.0f) {
      _323 = _etcParams.w;
      _325 = 1.0f - abs(_323);
      _329 = saturate(_323);  // [sem: _323_sat]
      _330 = (_325 * _317) + _329;
      _331 = (_325 * _318) + _329;
      _332 = (_325 * _319) + _329;
      _334 = _colorGradingParams.w;
      if (_334 > 0.0f) {
        _337 = saturate(_334);  // [sem: _334_sat]
        _354 = (((max(0.0f, (1.0f - _330)) - _330) * _337) + _330);
        _355 = (((max(0.0f, (1.0f - _331)) - _331) * _337) + _331);
        _356 = (((max(0.0f, (1.0f - _332)) - _332) * _337) + _332);
      } else {
        _354 = _330;
        _355 = _331;
        _356 = _332;
      }
      _357 = _userImageAdjust.x;
      _358 = _userImageAdjust.y;
      _362 = _358 + 1.0f;
      _366 = _357 + 0.5f;
      _367 = ((_354 + -0.5f) * _362) + _366;
      _368 = ((_355 + -0.5f) * _362) + _366;
      _369 = ((_356 + -0.5f) * _362) + _366;
      _371 = _colorBlind0.x;
      _372 = _colorBlind0.y;
      _373 = _colorBlind0.z;
      _375 = _colorBlind1.x;
      _376 = _colorBlind1.y;
      _377 = _colorBlind1.z;
      _379 = _colorBlind2.x;
      _380 = _colorBlind2.y;
      _381 = _colorBlind2.z;
      _394 = _userImageAdjust.w;
      _399 = 2.2f / ((min(max(_394, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _410 = exp2(log2(saturate(mad(_373, _369, mad(_372, _368, (_371 * _367))))) * _399);
      _411 = exp2(log2(saturate(mad(_377, _369, mad(_376, _368, (_375 * _367))))) * _399);
      _412 = exp2(log2(saturate(mad(_381, _369, mad(_380, _368, (_379 * _367))))) * _399);
    } else {
      _410 = _317;
      _411 = _318;
      _412 = _319;
    }
  } else {
    _410 = _38;
    _411 = _39;
    _412 = _40;
  }
  if (_43 > 1.0f) {
    _421 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _422 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_43 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _426 = saturate(1.0f - (dot(float2(_421, _422), float2(_421, _422)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _431 = (_426 * _410);
    _432 = (_426 * _411);
    _433 = (_426 * _412);
  } else {
    _431 = _410;
    _432 = _411;
    _433 = _412;
  }
  _434 = _etcParams.z;
  if (and(_57, (_434 > 0.0f))) {
    _463 = select((_431 <= 0.0031308f), (_431 * 12.92f), (((pow(_431, 0.41666666f)) * 1.055f) + -0.055f));
    _464 = select((_432 <= 0.0031308f), (_432 * 12.92f), (((pow(_432, 0.41666666f)) * 1.055f) + -0.055f));
    _465 = select((_433 <= 0.0031308f), (_433 * 12.92f), (((pow(_433, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _463 = _431;
    _464 = _432;
    _465 = _433;
  }
  if (!(!(_43 >= 1.0f))) {
    _469 = _viewDir.w;
    _470 = (float)((uint)((uint)(_41)));
    if (!(_470 < _469)) {
      _474 = _screenSizeAndInvSize.y;
      if (!(_470 >= (_474 - _469))) {
        _479 = _463;
        _480 = _464;
        _481 = _465;
      } else {
        _479 = 0.0f;
        _480 = 0.0f;
        _481 = 0.0f;
      }
    } else {
      _479 = 0.0f;
      _480 = 0.0f;
      _481 = 0.0f;
    }
  } else {
    _479 = _463;
    _480 = _464;
    _481 = _465;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_479, _480, _481), _sunDirection.y, _moonDirection.y);
    _479 = _rndx_final_color.x;
    _480 = _rndx_final_color.y;
    _481 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _479;
  SV_Target.y = _480;
  SV_Target.z = _481;
  SV_Target.w = _54;
  return SV_Target;
}
