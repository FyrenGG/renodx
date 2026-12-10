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

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  uint _13;
  float _15;
  float _27;
  float _196;
  float _197;
  float _198;
  float _292;
  float _293;
  float _294;
  float _349;
  float _350;
  float _351;
  float _372;
  float _373;
  float _374;
  float _404;
  float _405;
  float _406;
  float _420;
  float _421;
  float _422;
  float _29;
  bool _30;
  float _33;
  float _34;
  float _35;
  float _37;
  float _38;
  float _39;
  float _49;
  float _50;
  float _51;
  float _52;
  float _53;
  float _60;
  float _61;
  float _62;
  float _81;
  float _82;
  float _83;
  float _84;
  float _85;
  float _86;
  float _87;
  float _88;
  float _89;
  float _135;
  float _136;
  float _137;
  float _138;
  float _139;
  float _140;
  float _141;
  float _143;
  int _145;
  float _149;
  float _158;
  float _159;
  float _160;
  float _161;
  float _167;
  float _170;
  float _177;
  float _178;
  float _179;
  float _208;
  float _233;
  float _234;
  float _235;
  float _254;
  float _255;
  float _256;
  float _258;
  float _261;
  float _263;
  float _267;
  float _268;
  float _269;
  float _270;
  float _272;
  float _275;
  float _296;
  float _297;
  float _301;
  float _305;
  float _306;
  float _307;
  float _308;
  float _310;
  float _311;
  float _312;
  float _314;
  float _315;
  float _316;
  float _318;
  float _319;
  float _320;
  float _333;
  float _338;
  float _353;
  float _362;
  float _363;
  float _367;
  float _375;
  float _410;
  float _411;
  float _415;
  _13 = (uint)(SV_Position.y);
  _15 = _etcParams.y;
  if (_15 == 1.0f) {
    _27 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _13, 0)))).x) & 127)))) + 0.5f);
  } else {
    _27 = 0.0f;
  }
  _29 = _localToneMappingParams.w;
  _30 = (_29 > 0.0f);
  if (_30) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(0.0f, 0.0f, 0.0f));
    _254 = _rndx_tonemapped_color.x;
    _255 = _rndx_tonemapped_color.y;
    _256 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _258 = _etcParams.z;
    if (_258 == 0.0f) {
      _261 = _etcParams.w;
      _263 = 1.0f - abs(_261);
      _267 = saturate(_261);  // [sem: _261_sat]
      _268 = (_263 * _254) + _267;
      _269 = (_263 * _255) + _267;
      _270 = (_263 * _256) + _267;
      _272 = _colorGradingParams.w;
      if (_272 > 0.0f) {
        _275 = saturate(_272);  // [sem: _272_sat]
        _292 = (((max(0.0f, (1.0f - _268)) - _268) * _275) + _268);
        _293 = (((max(0.0f, (1.0f - _269)) - _269) * _275) + _269);
        _294 = (((max(0.0f, (1.0f - _270)) - _270) * _275) + _270);
      } else {
        _292 = _268;
        _293 = _269;
        _294 = _270;
      }
      _296 = _userImageAdjust.x;
      _297 = _userImageAdjust.y;
      _301 = _297 + 1.0f;
      _305 = _296 + 0.5f;
      _306 = (_301 * (_292 + -0.5f)) + _305;
      _307 = (_301 * (_293 + -0.5f)) + _305;
      _308 = (_301 * (_294 + -0.5f)) + _305;
      _310 = _colorBlind0.x;
      _311 = _colorBlind0.y;
      _312 = _colorBlind0.z;
      _314 = _colorBlind1.x;
      _315 = _colorBlind1.y;
      _316 = _colorBlind1.z;
      _318 = _colorBlind2.x;
      _319 = _colorBlind2.y;
      _320 = _colorBlind2.z;
      _333 = _userImageAdjust.w;
      _338 = 2.2f / ((min(max(_333, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _349 = exp2(log2(saturate(mad(_312, _308, mad(_311, _307, (_306 * _310))))) * _338);
      _350 = exp2(log2(saturate(mad(_316, _308, mad(_315, _307, (_306 * _314))))) * _338);
      _351 = exp2(log2(saturate(mad(_320, _308, mad(_319, _307, (_306 * _318))))) * _338);
    } else {
      _349 = _254;
      _350 = _255;
      _351 = _256;
    }
  } else {
    _349 = 0.0f;
    _350 = 0.0f;
    _351 = 0.0f;
  }
  _353 = _etcParams.y;
  if (_353 > 1.0f) {
    _362 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _363 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_353 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _367 = saturate(1.0f - (dot(float2(_362, _363), float2(_362, _363)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _372 = (_367 * _349);
    _373 = (_367 * _350);
    _374 = (_367 * _351);
  } else {
    _372 = _349;
    _373 = _350;
    _374 = _351;
  }
  _375 = _etcParams.z;
  if (and(_30, (_375 > 0.0f))) {
    _404 = select((_372 <= 0.0031308f), (_372 * 12.92f), (((pow(_372, 0.41666666f)) * 1.055f) + -0.055f));
    _405 = select((_373 <= 0.0031308f), (_373 * 12.92f), (((pow(_373, 0.41666666f)) * 1.055f) + -0.055f));
    _406 = select((_374 <= 0.0031308f), (_374 * 12.92f), (((pow(_374, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _404 = _372;
    _405 = _373;
    _406 = _374;
  }
  if (!(!(_353 >= 1.0f))) {
    _410 = _viewDir.w;
    _411 = (float)((uint)((uint)(_13)));
    if (!(_411 < _410)) {
      _415 = _screenSizeAndInvSize.y;
      if (!(_411 >= (_415 - _410))) {
        _420 = _404;
        _421 = _405;
        _422 = _406;
      } else {
        _420 = 0.0f;
        _421 = 0.0f;
        _422 = 0.0f;
      }
    } else {
      _420 = 0.0f;
      _421 = 0.0f;
      _422 = 0.0f;
    }
  } else {
    _420 = _404;
    _421 = _405;
    _422 = _406;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_420, _421, _422), _sunDirection.y, _moonDirection.y);
    _420 = _rndx_final_color.x;
    _421 = _rndx_final_color.y;
    _422 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _420;
  SV_Target.y = _421;
  SV_Target.z = _422;
  SV_Target.w = _27;
  return SV_Target;
}
