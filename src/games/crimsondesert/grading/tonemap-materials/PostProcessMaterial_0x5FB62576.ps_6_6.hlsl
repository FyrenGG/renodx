struct PostProcessOutlineExampleStruct {
  uint _outlineColor;
  float _outlineSize;
};


Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<uint> __3__36__0__0__g_depthOpaque : register(t36, space36);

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

struct BindlessParameters_PostProcessOutlineExample {
  PostProcessOutlineExampleStruct BindlessParameters_PostProcessOutlineExample;
};

typedef BindlessParameters_PostProcessOutlineExample BindlessParameters_PostProcessOutlineExample_t;
ConstantBuffer<BindlessParameters_PostProcessOutlineExample_t> BindlessParameters_PostProcessOutlineExample[] : register(b0, space100);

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
  uint2 _30;
  float _123;
  float _124;
  float _125;
  float _139;
  float _344;
  float _345;
  float _346;
  float _439;
  float _440;
  float _441;
  float _495;
  float _496;
  float _497;
  float _516;
  float _517;
  float _518;
  float _548;
  float _549;
  float _550;
  float _564;
  float _565;
  float _566;
  float _51;
  float _52;
  float4 _66;
  int _71;
  int _78;
  int _79;
  float _82;
  float _85;
  float _87;
  float _115;
  uint _126;
  float _128;
  float _141;
  bool _142;
  float _145;
  float _147;
  float _148;
  float _171;
  float _172;
  float _173;
  float _175;
  float _176;
  float _177;
  float _179;
  float _180;
  float _181;
  float _197;
  float _198;
  float _199;
  float _200;
  float _201;
  float _208;
  float _209;
  float _210;
  float _229;
  float _230;
  float _231;
  float _232;
  float _233;
  float _234;
  float _235;
  float _236;
  float _237;
  float _283;
  float _284;
  float _285;
  float _286;
  float _287;
  float _288;
  float _289;
  float _291;
  int _293;
  float _297;
  float _306;
  float _307;
  float _308;
  float _309;
  float _315;
  float _318;
  float _325;
  float _326;
  float _327;
  float _356;
  float _381;
  float _382;
  float _383;
  float _402;
  float _403;
  float _404;
  float _405;
  float _408;
  float _410;
  float _414;
  float _415;
  float _416;
  float _417;
  float _419;
  float _422;
  float _442;
  float _443;
  float _447;
  float _451;
  float _452;
  float _453;
  float _454;
  float _456;
  float _457;
  float _458;
  float _460;
  float _461;
  float _462;
  float _464;
  float _465;
  float _466;
  float _479;
  float _484;
  float _506;
  float _507;
  float _511;
  float _519;
  float _554;
  float _555;
  float _559;
  _22 = _materialIndex;
  _25 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  __3__36__0__0__g_CustomRenderPassValue.GetDimensions(_30.x, _30.y);
  if (!(((((uint)(__3__36__0__0__g_CustomRenderPassValue.Load(int3(((int)((((float)((int)((int)((float)((int)((int)(_30.x))))))) + 0.5f) * TEXCOORD.x)), ((int)((((float)((int)((int)((float)((int)((int)(_30.y))))))) + 0.5f) * TEXCOORD.y)), 0)))).x) & 255) == 30)) {
    _51 = _bufferSizeAndInvSize.x;
    _52 = _bufferSizeAndInvSize.y;
    // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _66 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
    if (!(!((((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthOpaque.Load(int3(((int)((uint)((_51 * TEXCOORD.x) + -0.5f))), ((int)((uint)((_52 * TEXCOORD.y) + -0.5f))), 0)))).x) & 16777215)))) * 5.960465e-08f) <= _66.y))) {
      _71 = WaveReadLaneFirst(_22);
      // [sem: bindlessParameters_PostProcessOutlineExample_load]
      _78 = BindlessParameters_PostProcessOutlineExample[((int)((uint)((uint)(select(((uint)_71 < (uint)170000), _71, 0))) + (uint)(0)))].BindlessParameters_PostProcessOutlineExample._outlineColor;
      _79 = WaveReadLaneFirst(_78);  // [sem: bindlessParameters_PostProcessOutlineExample_load_derived]
      _82 = (float)((uint)((uint)(((uint)((uint)(_79)) >> 16) & 255)));
      _85 = (float)((uint)((uint)(((uint)((uint)(_79)) >> 8) & 255)));
      _87 = (float)((uint)((uint)(_79 & 255)));
      _115 = _66.x * 100.0f;  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
      _123 = ((select(((_82 * 0.003921569f) < 0.04045f), (_82 * 0.000303527f), exp2(log2((_82 * 0.003717127f) + 0.052132703f) * 2.4f)) * _115) + _25.x);
      _124 = ((select(((_85 * 0.003921569f) < 0.04045f), (_85 * 0.000303527f), exp2(log2((_85 * 0.003717127f) + 0.052132703f) * 2.4f)) * _115) + _25.y);
      _125 = ((select(((_87 * 0.003921569f) < 0.04045f), (_87 * 0.000303527f), exp2(log2((_87 * 0.003717127f) + 0.052132703f) * 2.4f)) * _115) + _25.z);
    } else {
      _123 = _25.x;
      _124 = _25.y;
      _125 = _25.z;
    }
  } else {
    _123 = _25.x;
    _124 = _25.y;
    _125 = _25.z;
  }
  _126 = (uint)(SV_Position.y);
  _128 = _etcParams.y;
  if (_128 == 1.0f) {
    _139 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _126, 0)))).x) & 127)))) + 0.5f);
  } else {
    _139 = 1.0f;
  }
  _141 = _localToneMappingParams.w;
  _142 = (_141 > 0.0f);
  if (_142) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_123, _124, _125));
    _402 = _rndx_tonemapped_color.x;
    _403 = _rndx_tonemapped_color.y;
    _404 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _405 = _etcParams.z;
    if (_405 == 0.0f) {
      _408 = _etcParams.w;
      _410 = 1.0f - abs(_408);
      _414 = saturate(_408);  // [sem: _408_sat]
      _415 = (_410 * _402) + _414;
      _416 = (_410 * _403) + _414;
      _417 = (_410 * _404) + _414;
      _419 = _colorGradingParams.w;
      if (_419 > 0.0f) {
        _422 = saturate(_419);  // [sem: _419_sat]
        _439 = (((max(0.0f, (1.0f - _415)) - _415) * _422) + _415);
        _440 = (((max(0.0f, (1.0f - _416)) - _416) * _422) + _416);
        _441 = (((max(0.0f, (1.0f - _417)) - _417) * _422) + _417);
      } else {
        _439 = _415;
        _440 = _416;
        _441 = _417;
      }
      _442 = _userImageAdjust.x;
      _443 = _userImageAdjust.y;
      _447 = _443 + 1.0f;
      _451 = _442 + 0.5f;
      _452 = ((_439 + -0.5f) * _447) + _451;
      _453 = ((_440 + -0.5f) * _447) + _451;
      _454 = ((_441 + -0.5f) * _447) + _451;
      _456 = _colorBlind0.x;
      _457 = _colorBlind0.y;
      _458 = _colorBlind0.z;
      _460 = _colorBlind1.x;
      _461 = _colorBlind1.y;
      _462 = _colorBlind1.z;
      _464 = _colorBlind2.x;
      _465 = _colorBlind2.y;
      _466 = _colorBlind2.z;
      _479 = _userImageAdjust.w;
      _484 = 2.2f / ((min(max(_479, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _495 = exp2(log2(saturate(mad(_458, _454, mad(_457, _453, (_456 * _452))))) * _484);
      _496 = exp2(log2(saturate(mad(_462, _454, mad(_461, _453, (_460 * _452))))) * _484);
      _497 = exp2(log2(saturate(mad(_466, _454, mad(_465, _453, (_464 * _452))))) * _484);
    } else {
      _495 = _402;
      _496 = _403;
      _497 = _404;
    }
  } else {
    _495 = _123;
    _496 = _124;
    _497 = _125;
  }
  if (_128 > 1.0f) {
    _506 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _507 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_128 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _511 = saturate(1.0f - (dot(float2(_506, _507), float2(_506, _507)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _516 = (_511 * _495);
    _517 = (_511 * _496);
    _518 = (_511 * _497);
  } else {
    _516 = _495;
    _517 = _496;
    _518 = _497;
  }
  _519 = _etcParams.z;
  if (and(_142, (_519 > 0.0f))) {
    _548 = select((_516 <= 0.0031308f), (_516 * 12.92f), (((pow(_516, 0.41666666f)) * 1.055f) + -0.055f));
    _549 = select((_517 <= 0.0031308f), (_517 * 12.92f), (((pow(_517, 0.41666666f)) * 1.055f) + -0.055f));
    _550 = select((_518 <= 0.0031308f), (_518 * 12.92f), (((pow(_518, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _548 = _516;
    _549 = _517;
    _550 = _518;
  }
  if (!(!(_128 >= 1.0f))) {
    _554 = _viewDir.w;
    _555 = (float)((uint)((uint)(_126)));
    if (!(_555 < _554)) {
      _559 = _screenSizeAndInvSize.y;
      if (!(_555 >= (_559 - _554))) {
        _564 = _548;
        _565 = _549;
        _566 = _550;
      } else {
        _564 = 0.0f;
        _565 = 0.0f;
        _566 = 0.0f;
      }
    } else {
      _564 = 0.0f;
      _565 = 0.0f;
      _566 = 0.0f;
    }
  } else {
    _564 = _548;
    _565 = _549;
    _566 = _550;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_564, _565, _566), _sunDirection.y, _moonDirection.y);
    _564 = _rndx_final_color.x;
    _565 = _rndx_final_color.y;
    _566 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _564;
  SV_Target.y = _565;
  SV_Target.z = _566;
  SV_Target.w = _139;
  return SV_Target;
}
