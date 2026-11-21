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

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Reuses this shader's native SceneConstantBuffer time field, imports the shared tonemap declarations consumed by the fused final grading path, and begins suppressing the duplicate native exposure declaration.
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
// Description: Begins suppressing native GlobalPushConstants because tonemap.hlsli provides the ABI-compatible live declaration consumed by the fused final grading path.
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
  float _15;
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
  float _516;
  float _517;
  float _518;
  float _551;
  float _552;
  float _553;
  float _636;
  float _19;
  float _20;
  float _21;
  float _24;
  float _25;
  float _26;
  float _27;
  float _28;
  float _42;
  float _60;
  float _61;
  float4 _85;
  float4 _93;
  float _106;
  float _127;
  float _134;
  float _135;
  float _136;
  float _140;
  float _145;
  float _149;
  float _154;
  float _158;
  float _164;
  float _175;
  float _176;
  uint _179;
  uint _180;
  float _182;
  float _184;
  float _185;
  float _204;
  float _205;
  float _206;
  float _208;
  float _209;
  float _210;
  float _212;
  float _213;
  float _214;
  float _215;
  float _217;
  float _219;
  float _233;
  float _234;
  float _235;
  float _236;
  float _237;
  float _244;
  float _245;
  float _246;
  float _249;
  float _255;
  float _257;
  float4 _265;
  float4 _270;
  float4 _275;
  float4 _280;
  float _317;
  float _318;
  float _319;
  float _320;
  float _325;
  float _359;
  float _360;
  float _361;
  float _362;
  float _367;
  float _401;
  float _402;
  float _403;
  float _404;
  float _409;
  float _443;
  float _444;
  float _445;
  float _446;
  float _451;
  float _459;
  float _466;
  float _469;
  float _478;
  float _498;
  float _499;
  float _500;
  float _505;
  float _506;
  float _507;
  float _508;
  float _520;
  float _522;
  float _526;
  float _527;
  float _528;
  float _529;
  float _531;
  float _534;
  float _560;
  float _561;
  float _562;
  float _588;
  float _589;
  float _590;
  float _592;
  float _593;
  float _594;
  float _596;
  float _597;
  float _598;
  float _600;
  float _601;
  float _602;
  float _604;
  float _605;
  float _606;
  float _618;
  float _621;
  float _622;
  float _623;
  float _625;
  float _639;
  float _640;
  float _644;
  float _654;
  float _655;
  float _656;
  float _685;
  bool _689;
  _15 = _postProcessParams1.z;
  if (_15 > 0.0f) {
    _19 = _screenSizeAndInvSize.y;
    _20 = _screenSizeAndInvSize.z;
    _21 = _postProcessParams1.x;
    _24 = ((_21 * 0.5f) * _19) * _20;
    _25 = _postProcessParams1.y;
    _26 = _25 * -0.5f;
    _27 = _screenSizeAndInvSize.w;
    _28 = _postProcessParams1.w;
    [branch]
    if (_28 > 0.5f) {
      _42 = 1.0f - (max(max(max((abs(_24) - (_20 * 4.0f)), 0.0f), max((abs(_26) - (_27 * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _81 = min(max(((0.5f - _24) + (_42 * (TEXCOORD.x + -0.5f))), _20), (1.0f - _20));
      _82 = min(max(((0.5f - _26) + (_42 * (TEXCOORD.y + -0.5f))), _27), (1.0f - _27));
    } else {
      _60 = 1.0f - (_20 * 2.0f);
      _61 = 1.0f - (_27 * 2.0f);
      _81 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _20) - _24) / _60))) * _60) + _20);
      _82 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _26) - _27) / _61))) * _61) + _27);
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
  _106 = _postProcessParams.w;
  if (_106 > 0.0f) {
    _124 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_106 * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _99), _100), 0.0f))).x);
    _125 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_99, ((_106 * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _100)), 0.0f))).z);
  } else {
    _124 = _101;
    _125 = _103;
  }
  // RenoDX: >>> [Patch: FinalChromaticAberration] [Version: 1.16.00]
  // Description: Scales only the native red/blue chromatic-aberration offsets between the unchanged center sample and native shifted samples. The effective scalar is 1 when RenoDX is Off, preserving the native offsets.
  _124 = lerp(_101, _124, CUSTOM_CHROMATIC_ABERRATION);
  _125 = lerp(_103, _125, CUSTOM_CHROMATIC_ABERRATION);
  // RenoDX: <<< [Patch: FinalChromaticAberration]

  _127 = _slopeParams.w;
  // RenoDX: >>> [Patch: CustomFilmGrainGate] [Version: 1.16.00]
  // Description: Keeps the native film-grain branch enabled only when its native strength is positive and RenoDX custom film grain is not selected. RenoDX Off clears the custom type flag, restoring the native condition.
  bool vanilla_film_grain = (_slopeParams.w > 0.0f) && CUSTOM_FILM_GRAIN_TYPE == 0;
  if (vanilla_film_grain) {
  // RenoDX: <<< [Patch: CustomFilmGrainGate]
    _134 = _time.x;
    _135 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _134;
    _136 = _135 * 0.7692308f;
    _140 = frac(abs(_136));
    _145 = _135 * 0.08130081f;
    _149 = frac(abs(_145));
    _154 = ((select((_145 >= (-0.0f - _145)), _149, (-0.0f - _149)) * 1230.0f) + 10.0f) * ((select((_136 >= (-0.0f - _136)), _140, (-0.0f - _140)) * 13.0f) + 1.0f);
    _158 = frac(abs(_154));
    _164 = ((0.0075000525f - (select((_154 >= (-0.0f - _154)), _158, (-0.0f - _158)) * 0.15f)) * _127) + 1.0f;
    _169 = (_164 * _124);
    _170 = (_164 * _102);
    _171 = (_164 * _125);
  } else {
    _169 = _124;
    _170 = _102;
    _171 = _125;
  }
  _175 = _screenSizeAndInvSize.x;
  _176 = _screenSizeAndInvSize.y;
  _179 = (uint)(_175 * saturate(_99));
  _180 = (uint)(_176 * saturate(_100));
  _182 = _exposure0.x;
  _184 = _userImageAdjust.z;
  _185 = _184 * _182;
  _204 = _slopeParams.x;
  _205 = _slopeParams.y;
  _206 = _slopeParams.z;
  _208 = _offsetParams.x;
  _209 = _offsetParams.y;
  _210 = _offsetParams.z;
  _212 = _powerParams.x;
  _213 = _powerParams.y;
  _214 = _powerParams.z;
  _215 = _185 * _204;
  _217 = _185 * _205;
  _219 = _185 * _206;
  // RenoDX: >>> [Patch: FusedFinalTonemapReplace] [Version: 1.13.00]
  // Description: This standalone-final permutation inlines the vanilla tonemap pipeline directly in the final pass and runs it unconditionally on the raw scene color, so an unreplaced permutation renders the whole screen with the vanilla look whenever the game selects it. This block replaces everything from the color-matrix grade through the per-permutation tone curve and output transform with the shared TonemapReplacer. The vanilla screen fade that was fused with the curve output is re-emitted below so the untouched downstream suite - wash, user brightness and contrast, user gamma, color-blind matrix where present, vignette, letterbox, and the alpha passthrough - keeps running unchanged on the replaced color.
  float3 _rndx_tonemapped_color = TonemapReplacer(float3(_169, _170, _171));
  // RenoDX: <<< [Patch: FusedFinalTonemapReplace]
  // RenoDX: >>> [Patch: FusedFinalSharpening] [Version: 1.13.00]
  // Description: The standalone final pass is where RenoDX RCAS sharpening runs, but this fused permutation tonemaps inside the final pass itself, so no completed final-color texture exists to sample neighbor pixels from. Reconstruct the four RCAS neighbor taps by sampling the raw scene color one texel away in each direction and pass each tap through the same TonemapReplacer applied to the center pixel, then run the shared RCAS resolve. The fused vanilla sharpener, where this permutation carried one, was removed together with the replaced tonemap segment above. The neighbor taps are centered on the native screen-shift UV float2(_99, _100), the UV the center color was sampled at, so the taps stay aligned with the center while the shift is active (the UV equals TEXCOORD when it is not).
  if (CUSTOM_SHARPENING_TYPE == 1 && CUSTOM_SHARPENING > 0.f) {
    uint _rndx_scene_w, _rndx_scene_h;
    __3__36__0__0__g_sceneColor.GetDimensions(_rndx_scene_w, _rndx_scene_h);
    float2 _rndx_texel = 1.0f / float2(_rndx_scene_w, _rndx_scene_h);
    float3 _rndx_tap_b = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_99, _100) + float2(0.0f, -_rndx_texel.y), 0).rgb);
    float3 _rndx_tap_d = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_99, _100) + float2(-_rndx_texel.x, 0.0f), 0).rgb);
    float3 _rndx_tap_f = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_99, _100) + float2(_rndx_texel.x, 0.0f), 0).rgb);
    float3 _rndx_tap_h = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_99, _100) + float2(0.0f, _rndx_texel.y), 0).rgb);
    _rndx_tonemapped_color = ApplyRCASTaps(_rndx_tonemapped_color, _rndx_tap_b, _rndx_tap_d, _rndx_tap_f, _rndx_tap_h);
  }
  // RenoDX: <<< [Patch: FusedFinalSharpening]
  // RenoDX: >>> [Patch: FusedFinalFilmGrain] [Version: 1.13.00]
  // Description: The standalone final pass is where RenoDX custom film grain runs. This fused permutation is the visible final output whenever it draws, so apply the custom film grain to the tonemapped color here, in the same pipeline position the slim standalone finals apply it. The vanilla film grain earlier in this shader stays under the CustomFilmGrainGate patch and only runs when custom grain is off.
  if (CUSTOM_FILM_GRAIN_TYPE != 0) {
    _rndx_tonemapped_color = renodx::effects::ApplyFilmGrain(_rndx_tonemapped_color, TEXCOORD, CUSTOM_RANDOM, CUSTOM_FILM_GRAIN_STRENGTH * 0.03f);
  }
  // RenoDX: <<< [Patch: FusedFinalFilmGrain]
  // RenoDX: >>> [Patch: FusedFinalFadeRestore] [Version: 1.13.00]
  // Description: Re-emits the vanilla screen-fade lines that were fused with the replaced tone curve so the downstream final-output suite consumes the replaced color through the original variables.
  _522 = 1.0f - abs(_etcParams.w);
  _526 = saturate(_etcParams.w);
  _527 = (_522 * saturate(_rndx_tonemapped_color.x)) + _526;
  _528 = (_522 * saturate(_rndx_tonemapped_color.y)) + _526;
  _529 = (_522 * saturate(_rndx_tonemapped_color.z)) + _526;
  // RenoDX: <<< [Patch: FusedFinalFadeRestore]
  _531 = _colorGradingParams.w;
  if (_531 > 0.0f) {
    _534 = saturate(_531);  // [sem: _531_sat]
    _551 = (((max(0.0f, (1.0f - _527)) - _527) * _534) + _527);
    _552 = (((max(0.0f, (1.0f - _528)) - _528) * _534) + _528);
    _553 = (((max(0.0f, (1.0f - _529)) - _529) * _534) + _529);
  } else {
    _551 = _527;
    _552 = _528;
    _553 = _529;
  }
  _560 = (pow(_551, 0.012683313f));
  _561 = (pow(_552, 0.012683313f));
  _562 = (pow(_553, 0.012683313f));
  _588 = (TEXCOORD.x * 2.0f) + -1.0f;
  _589 = TEXCOORD.y * 2.0f;
  _590 = 1.0f - _589;
  _592 = _projToPrevProj[0].x;
  _593 = _projToPrevProj[1].x;
  _594 = _projToPrevProj[3].x;
  _596 = _projToPrevProj[0].y;
  _597 = _projToPrevProj[1].y;
  _598 = _projToPrevProj[3].y;
  _600 = _projToPrevProj[0].z;
  _601 = _projToPrevProj[1].z;
  _602 = _projToPrevProj[3].z;
  _604 = _projToPrevProj[0].w;
  _605 = _projToPrevProj[1].w;
  _606 = _projToPrevProj[3].w;
  _618 = mad(_602, 1e-07f, mad(_598, _590, (_594 * _588))) + _606;
  _621 = ((mad(_600, 1e-07f, mad(_596, _590, (_592 * _588))) + _604) / _618) - _588;
  _622 = ((mad(_601, 1e-07f, mad(_597, _590, (_593 * _588))) + _605) / _618) - _590;
  _623 = _postProcessParams.x;
  _625 = _localToneMappingParams.w;
  if (_625 > 0.0f) {
    _636 = saturate(1.0f - (sqrt((_622 * _622) + (_621 * _621)) * 2.0f));  // [sem: expr_sat]
  } else {
    _636 = 1.0f;  // [sem: expr_sat]
  }
  _639 = abs(_588);
  _640 = abs(_589 + -1.0f);
  // RenoDX: >>> [Patch: FinalVignetteStrength] [Version: 1.16.00]
  // Description: The native final pass derives its vignette attenuation from _postProcessParams.x and the squared screen-space radius. This block multiplies only that native coefficient by CUSTOM_VIGNETTE so the control scales the existing vignette without changing its center, falloff equation, saturation, or output routing. CUSTOM_VIGNETTE resolves to 1 when RenoDX is Off, restoring the native expression.
  _644 = saturate(1.0f - ((_636 * _623 * CUSTOM_VIGNETTE) * dot(float2(_639, _640), float2(_639, _640))));  // [sem: expr_sat]
  // RenoDX: <<< [Patch: FinalVignetteStrength]
  _654 = exp2(log2(_644 * exp2(log2(max(0.0f, (_560 + -0.8359375f)) / (18.851562f - (_560 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _655 = exp2(log2(_644 * exp2(log2(max(0.0f, (_561 + -0.8359375f)) / (18.851562f - (_561 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _656 = exp2(log2(_644 * exp2(log2(max(0.0f, (_562 + -0.8359375f)) / (18.851562f - (_562 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _685 = _viewDir.w;
  _689 = and((!(SV_Position.y < _685)), (!(SV_Position.y >= (_176 - _685))));
  SV_Target.x = select(_689, exp2(log2((1.0f / ((_654 * 18.6875f) + 1.0f)) * ((_654 * 18.851562f) + 0.8359375f)) * 78.84375f), 0.0f);
  SV_Target.y = select(_689, exp2(log2((1.0f / ((_655 * 18.6875f) + 1.0f)) * ((_655 * 18.851562f) + 0.8359375f)) * 78.84375f), 0.0f);
  SV_Target.z = select(_689, exp2(log2((1.0f / ((_656 * 18.6875f) + 1.0f)) * ((_656 * 18.851562f) + 0.8359375f)) * 78.84375f), 0.0f);
  SV_Target.w = _104;

  // RenoDX: >>> [Patch: FinalizePostProcessHDR] [Version: 1.13.00]
  // Description: Runs the shared HDR finalizer after the native output has been assembled so enabled RenoDX display adjustments are applied once. Its effective controls are neutral when RenoDX is Off.
  SV_Target.xyz = FinalizeHDR(SV_Target.xyz, _sunDirection.y, _moonDirection.y);
  // RenoDX: <<< [Patch: FinalizePostProcessHDR]
  return SV_Target;
}
