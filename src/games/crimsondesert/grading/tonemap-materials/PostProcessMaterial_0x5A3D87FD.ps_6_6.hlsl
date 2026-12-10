struct TemplatePostProcessStruct {
  float _parameter;
};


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

struct BindlessParameters_TemplatePostProcess {
  TemplatePostProcessStruct BindlessParameters_TemplatePostProcess;
};

typedef BindlessParameters_TemplatePostProcess BindlessParameters_TemplatePostProcess_t;
ConstantBuffer<BindlessParameters_TemplatePostProcess_t> BindlessParameters_TemplatePostProcess[] : register(b0, space100);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _16;
  int _17;
  float _24;
  float _25;
  float _27;
  uint _30;
  float _32;
  float _44;
  float _236;
  float _237;
  float _238;
  float _331;
  float _332;
  float _333;
  float _387;
  float _388;
  float _389;
  float _408;
  float _409;
  float _410;
  float _440;
  float _441;
  float _442;
  float _456;
  float _457;
  float _458;
  float _46;
  bool _47;
  float _50;
  float _52;
  float _53;
  float _63;
  float _64;
  float _65;
  float _67;
  float _68;
  float _69;
  float _71;
  float _72;
  float _73;
  float _89;
  float _90;
  float _91;
  float _92;
  float _93;
  float _100;
  float _101;
  float _102;
  float _121;
  float _122;
  float _123;
  float _124;
  float _125;
  float _126;
  float _127;
  float _128;
  float _129;
  float _175;
  float _176;
  float _177;
  float _178;
  float _179;
  float _180;
  float _181;
  float _183;
  int _185;
  float _189;
  float _198;
  float _199;
  float _200;
  float _201;
  float _207;
  float _210;
  float _217;
  float _218;
  float _219;
  float _248;
  float _273;
  float _274;
  float _275;
  float _294;
  float _295;
  float _296;
  float _297;
  float _300;
  float _302;
  float _306;
  float _307;
  float _308;
  float _309;
  float _311;
  float _314;
  float _334;
  float _335;
  float _339;
  float _343;
  float _344;
  float _345;
  float _346;
  float _348;
  float _349;
  float _350;
  float _352;
  float _353;
  float _354;
  float _356;
  float _357;
  float _358;
  float _371;
  float _376;
  float _398;
  float _399;
  float _403;
  float _411;
  float _446;
  float _447;
  float _451;
  _16 = _materialIndex;
  _17 = WaveReadLaneFirst(_16);
  // [sem: bindlessParameters_TemplatePostProcess_load]
  _24 = BindlessParameters_TemplatePostProcess[((int)((uint)((uint)(select(((uint)_17 < (uint)170000), _17, 0))) + (uint)(0)))].BindlessParameters_TemplatePostProcess._parameter;
  _25 = WaveReadLaneFirst(_24);  // [sem: bindlessParameters_TemplatePostProcess_load_derived]
  _27 = _postProcessParams.x;
  _30 = (uint)(SV_Position.y);
  _32 = _etcParams.y;
  if (_32 == 1.0f) {
    _44 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _30, 0)))).x) & 127)))) + 0.5f);
  } else {
    _44 = select(isnan(_27), 0.0f, 1.0f);
  }
  _46 = _localToneMappingParams.w;
  _47 = (_46 > 0.0f);
  if (_47) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_25, _25, _25));
    _294 = _rndx_tonemapped_color.x;
    _295 = _rndx_tonemapped_color.y;
    _296 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _297 = _etcParams.z;
    if (_297 == 0.0f) {
      _300 = _etcParams.w;
      _302 = 1.0f - abs(_300);
      _306 = saturate(_300);  // [sem: _300_sat]
      _307 = (_302 * _294) + _306;
      _308 = (_302 * _295) + _306;
      _309 = (_302 * _296) + _306;
      _311 = _colorGradingParams.w;
      if (_311 > 0.0f) {
        _314 = saturate(_311);  // [sem: _311_sat]
        _331 = (((max(0.0f, (1.0f - _307)) - _307) * _314) + _307);
        _332 = (((max(0.0f, (1.0f - _308)) - _308) * _314) + _308);
        _333 = (((max(0.0f, (1.0f - _309)) - _309) * _314) + _309);
      } else {
        _331 = _307;
        _332 = _308;
        _333 = _309;
      }
      _334 = _userImageAdjust.x;
      _335 = _userImageAdjust.y;
      _339 = _335 + 1.0f;
      _343 = _334 + 0.5f;
      _344 = ((_331 + -0.5f) * _339) + _343;
      _345 = ((_332 + -0.5f) * _339) + _343;
      _346 = ((_333 + -0.5f) * _339) + _343;
      _348 = _colorBlind0.x;
      _349 = _colorBlind0.y;
      _350 = _colorBlind0.z;
      _352 = _colorBlind1.x;
      _353 = _colorBlind1.y;
      _354 = _colorBlind1.z;
      _356 = _colorBlind2.x;
      _357 = _colorBlind2.y;
      _358 = _colorBlind2.z;
      _371 = _userImageAdjust.w;
      _376 = 2.2f / ((min(max(_371, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _387 = exp2(log2(saturate(mad(_350, _346, mad(_349, _345, (_348 * _344))))) * _376);
      _388 = exp2(log2(saturate(mad(_354, _346, mad(_353, _345, (_352 * _344))))) * _376);
      _389 = exp2(log2(saturate(mad(_358, _346, mad(_357, _345, (_356 * _344))))) * _376);
    } else {
      _387 = _294;
      _388 = _295;
      _389 = _296;
    }
  } else {
    _387 = _25;
    _388 = _25;
    _389 = _25;
  }
  if (_32 > 1.0f) {
    _398 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _399 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_32 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _403 = saturate(1.0f - (dot(float2(_398, _399), float2(_398, _399)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _408 = (_403 * _387);
    _409 = (_403 * _388);
    _410 = (_403 * _389);
  } else {
    _408 = _387;
    _409 = _388;
    _410 = _389;
  }
  _411 = _etcParams.z;
  if (and(_47, (_411 > 0.0f))) {
    _440 = select((_408 <= 0.0031308f), (_408 * 12.92f), (((pow(_408, 0.41666666f)) * 1.055f) + -0.055f));
    _441 = select((_409 <= 0.0031308f), (_409 * 12.92f), (((pow(_409, 0.41666666f)) * 1.055f) + -0.055f));
    _442 = select((_410 <= 0.0031308f), (_410 * 12.92f), (((pow(_410, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _440 = _408;
    _441 = _409;
    _442 = _410;
  }
  if (!(!(_32 >= 1.0f))) {
    _446 = _viewDir.w;
    _447 = (float)((uint)((uint)(_30)));
    if (!(_447 < _446)) {
      _451 = _screenSizeAndInvSize.y;
      if (!(_447 >= (_451 - _446))) {
        _456 = _440;
        _457 = _441;
        _458 = _442;
      } else {
        _456 = 0.0f;
        _457 = 0.0f;
        _458 = 0.0f;
      }
    } else {
      _456 = 0.0f;
      _457 = 0.0f;
      _458 = 0.0f;
    }
  } else {
    _456 = _440;
    _457 = _441;
    _458 = _442;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_456, _457, _458), _sunDirection.y, _moonDirection.y);
    _456 = _rndx_final_color.x;
    _457 = _rndx_final_color.y;
    _458 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _456;
  SV_Target.y = _457;
  SV_Target.z = _458;
  SV_Target.w = _44;
  return SV_Target;
}
