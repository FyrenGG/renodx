struct PostProcessAfterImageStruct {
  float _afterImageRatio;
  float _afterImageVerticalBlur;
  uint _afterImageColor;
  uint _afterImageNoiseTex;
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

struct BindlessParameters_PostProcessAfterImage {
  PostProcessAfterImageStruct BindlessParameters_PostProcessAfterImage;
};

typedef BindlessParameters_PostProcessAfterImage BindlessParameters_PostProcessAfterImage_t;
ConstantBuffer<BindlessParameters_PostProcessAfterImage_t> BindlessParameters_PostProcessAfterImage[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _20;
  float4 _23;
  int _27;
  float _34;
  float _35;
  float _103;
  float _104;
  float _105;
  float _119;
  float _324;
  float _325;
  float _326;
  float _419;
  float _420;
  float _421;
  float _475;
  float _476;
  float _477;
  float _496;
  float _497;
  float _498;
  float _528;
  float _529;
  float _530;
  float _544;
  float _545;
  float _546;
  float4 _41;
  int _46;
  int _53;
  int _54;
  float _57;
  float _60;
  float _62;
  uint _106;
  float _108;
  float _121;
  bool _122;
  float _125;
  float _127;
  float _128;
  float _151;
  float _152;
  float _153;
  float _155;
  float _156;
  float _157;
  float _159;
  float _160;
  float _161;
  float _177;
  float _178;
  float _179;
  float _180;
  float _181;
  float _188;
  float _189;
  float _190;
  float _209;
  float _210;
  float _211;
  float _212;
  float _213;
  float _214;
  float _215;
  float _216;
  float _217;
  float _263;
  float _264;
  float _265;
  float _266;
  float _267;
  float _268;
  float _269;
  float _271;
  int _273;
  float _277;
  float _286;
  float _287;
  float _288;
  float _289;
  float _295;
  float _298;
  float _305;
  float _306;
  float _307;
  float _336;
  float _361;
  float _362;
  float _363;
  float _382;
  float _383;
  float _384;
  float _385;
  float _388;
  float _390;
  float _394;
  float _395;
  float _396;
  float _397;
  float _399;
  float _402;
  float _422;
  float _423;
  float _427;
  float _431;
  float _432;
  float _433;
  float _434;
  float _436;
  float _437;
  float _438;
  float _440;
  float _441;
  float _442;
  float _444;
  float _445;
  float _446;
  float _459;
  float _464;
  float _486;
  float _487;
  float _491;
  float _499;
  float _534;
  float _535;
  float _539;
  _20 = _materialIndex;
  _23 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _27 = WaveReadLaneFirst(_20);
  // [sem: bindlessParameters_PostProcessAfterImage_load]
  _34 = BindlessParameters_PostProcessAfterImage[((int)((uint)((uint)(select(((uint)_27 < (uint)170000), _27, 0))) + (uint)(0)))].BindlessParameters_PostProcessAfterImage._afterImageRatio;
  _35 = WaveReadLaneFirst(_34);  // [sem: bindlessParameters_PostProcessAfterImage_load_derived]
  [branch]
  if (!(saturate(_35) < 0.0001f)) {
    // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _41 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
    _46 = WaveReadLaneFirst(_20);
    // [sem: bindlessParameters_PostProcessAfterImage_load]
    _53 = BindlessParameters_PostProcessAfterImage[((int)((uint)((uint)(select(((uint)_46 < (uint)170000), _46, 0))) + (uint)(0)))].BindlessParameters_PostProcessAfterImage._afterImageColor;
    _54 = WaveReadLaneFirst(_53);  // [sem: bindlessParameters_PostProcessAfterImage_load_derived]
    _57 = (float)((uint)((uint)(((uint)((uint)(_54)) >> 16) & 255)));
    _60 = (float)((uint)((uint)(((uint)((uint)(_54)) >> 8) & 255)));
    _62 = (float)((uint)((uint)(_54 & 255)));
    _103 = ((((select(((_57 * 0.003921569f) < 0.04045f), (_57 * 0.000303527f), exp2(log2((_57 * 0.003717127f) + 0.052132703f) * 2.4f)) * _41.x) - _23.x) * _41.w) + _23.x);
    _104 = ((((select(((_60 * 0.003921569f) < 0.04045f), (_60 * 0.000303527f), exp2(log2((_60 * 0.003717127f) + 0.052132703f) * 2.4f)) * _41.y) - _23.y) * _41.w) + _23.y);
    _105 = ((((select(((_62 * 0.003921569f) < 0.04045f), (_62 * 0.000303527f), exp2(log2((_62 * 0.003717127f) + 0.052132703f) * 2.4f)) * _41.z) - _23.z) * _41.w) + _23.z);
  } else {
    _103 = _23.x;
    _104 = _23.y;
    _105 = _23.z;
  }
  _106 = (uint)(SV_Position.y);
  _108 = _etcParams.y;
  if (_108 == 1.0f) {
    _119 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _106, 0)))).x) & 127)))) + 0.5f);
  } else {
    _119 = 1.0f;
  }
  _121 = _localToneMappingParams.w;
  _122 = (_121 > 0.0f);
  if (_122) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_103, _104, _105));
    _382 = _rndx_tonemapped_color.x;
    _383 = _rndx_tonemapped_color.y;
    _384 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _385 = _etcParams.z;
    if (_385 == 0.0f) {
      _388 = _etcParams.w;
      _390 = 1.0f - abs(_388);
      _394 = saturate(_388);  // [sem: _388_sat]
      _395 = (_390 * _382) + _394;
      _396 = (_390 * _383) + _394;
      _397 = (_390 * _384) + _394;
      _399 = _colorGradingParams.w;
      if (_399 > 0.0f) {
        _402 = saturate(_399);  // [sem: _399_sat]
        _419 = (((max(0.0f, (1.0f - _395)) - _395) * _402) + _395);
        _420 = (((max(0.0f, (1.0f - _396)) - _396) * _402) + _396);
        _421 = (((max(0.0f, (1.0f - _397)) - _397) * _402) + _397);
      } else {
        _419 = _395;
        _420 = _396;
        _421 = _397;
      }
      _422 = _userImageAdjust.x;
      _423 = _userImageAdjust.y;
      _427 = _423 + 1.0f;
      _431 = _422 + 0.5f;
      _432 = ((_419 + -0.5f) * _427) + _431;
      _433 = ((_420 + -0.5f) * _427) + _431;
      _434 = ((_421 + -0.5f) * _427) + _431;
      _436 = _colorBlind0.x;
      _437 = _colorBlind0.y;
      _438 = _colorBlind0.z;
      _440 = _colorBlind1.x;
      _441 = _colorBlind1.y;
      _442 = _colorBlind1.z;
      _444 = _colorBlind2.x;
      _445 = _colorBlind2.y;
      _446 = _colorBlind2.z;
      _459 = _userImageAdjust.w;
      _464 = 2.2f / ((min(max(_459, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _475 = exp2(log2(saturate(mad(_438, _434, mad(_437, _433, (_436 * _432))))) * _464);
      _476 = exp2(log2(saturate(mad(_442, _434, mad(_441, _433, (_440 * _432))))) * _464);
      _477 = exp2(log2(saturate(mad(_446, _434, mad(_445, _433, (_444 * _432))))) * _464);
    } else {
      _475 = _382;
      _476 = _383;
      _477 = _384;
    }
  } else {
    _475 = _103;
    _476 = _104;
    _477 = _105;
  }
  if (_108 > 1.0f) {
    _486 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _487 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_108 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _491 = saturate(1.0f - (dot(float2(_486, _487), float2(_486, _487)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _496 = (_491 * _475);
    _497 = (_491 * _476);
    _498 = (_491 * _477);
  } else {
    _496 = _475;
    _497 = _476;
    _498 = _477;
  }
  _499 = _etcParams.z;
  if (and(_122, (_499 > 0.0f))) {
    _528 = select((_496 <= 0.0031308f), (_496 * 12.92f), (((pow(_496, 0.41666666f)) * 1.055f) + -0.055f));
    _529 = select((_497 <= 0.0031308f), (_497 * 12.92f), (((pow(_497, 0.41666666f)) * 1.055f) + -0.055f));
    _530 = select((_498 <= 0.0031308f), (_498 * 12.92f), (((pow(_498, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _528 = _496;
    _529 = _497;
    _530 = _498;
  }
  if (!(!(_108 >= 1.0f))) {
    _534 = _viewDir.w;
    _535 = (float)((uint)((uint)(_106)));
    if (!(_535 < _534)) {
      _539 = _screenSizeAndInvSize.y;
      if (!(_535 >= (_539 - _534))) {
        _544 = _528;
        _545 = _529;
        _546 = _530;
      } else {
        _544 = 0.0f;
        _545 = 0.0f;
        _546 = 0.0f;
      }
    } else {
      _544 = 0.0f;
      _545 = 0.0f;
      _546 = 0.0f;
    }
  } else {
    _544 = _528;
    _545 = _529;
    _546 = _530;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_544, _545, _546), _sunDirection.y, _moonDirection.y);
    _544 = _rndx_final_color.x;
    _545 = _rndx_final_color.y;
    _546 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _544;
  SV_Target.y = _545;
  SV_Target.z = _546;
  SV_Target.w = _119;
  return SV_Target;
}
