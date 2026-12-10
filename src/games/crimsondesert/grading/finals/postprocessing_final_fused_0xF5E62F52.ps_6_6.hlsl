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
  float _389;
  float _474;
  float _475;
  float _476;
  float _558;
  float _616;
  float _617;
  float _618;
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
  float _172;
  float _175;
  float _176;
  float _195;
  float _196;
  float _197;
  float _199;
  float _200;
  float _201;
  float _203;
  float _204;
  float _205;
  float _206;
  float _208;
  float _210;
  float _224;
  float _225;
  float _226;
  float _227;
  float _228;
  float _235;
  float _236;
  float _237;
  float _239;
  float _240;
  float _241;
  float _242;
  float _276;
  float _277;
  float _278;
  float _279;
  float _292;
  float _296;
  float _297;
  float _298;
  float _299;
  float _300;
  float _334;
  float _335;
  float _336;
  float _337;
  float _350;
  float _351;
  float _352;
  float _353;
  float _354;
  float _355;
  float _362;
  float _363;
  float _364;
  float _366;
  float _378;
  float _380;
  float _390;
  float _391;
  float _392;
  float _426;
  float _427;
  float _428;
  float _429;
  float _443;
  float _445;
  float _449;
  float _450;
  float _451;
  float _452;
  float _454;
  float _457;
  float _483;
  float _484;
  float _485;
  float _511;
  float _512;
  float _513;
  float _515;
  float _516;
  float _517;
  float _519;
  float _520;
  float _521;
  float _523;
  float _524;
  float _525;
  float _527;
  float _528;
  float _529;
  float _541;
  float _544;
  float _545;
  float _546;
  float _547;
  float _561;
  float _562;
  float _566;
  float _576;
  float _577;
  float _578;
  float _607;
  float _611;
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
  _172 = _exposure0.x;
  _175 = _userImageAdjust.z;
  _176 = (_172 * 0.65f) * _175;
  _195 = _slopeParams.x;
  _196 = _slopeParams.y;
  _197 = _slopeParams.z;
  _199 = _offsetParams.x;
  _200 = _offsetParams.y;
  _201 = _offsetParams.z;
  _203 = _powerParams.x;
  _204 = _powerParams.y;
  _205 = _powerParams.z;
  _206 = _176 * _195;
  _208 = _176 * _196;
  _210 = _176 * _197;
  // RenoDX: >>> [Patch: FusedFinalTonemapReplace] [Version: 1.13.00]
  // Description: This standalone-final permutation inlines the vanilla tonemap pipeline directly in the final pass and runs it unconditionally on the raw scene color, so an unreplaced permutation renders the whole screen with the vanilla look whenever the game selects it. This block replaces everything from the color-matrix grade through the per-permutation tone curve and output transform with the shared TonemapReplacer. The vanilla screen fade that was fused with the curve output is re-emitted below so the untouched downstream suite - wash, user brightness and contrast, user gamma, color-blind matrix where present, vignette, letterbox, and the alpha passthrough - keeps running unchanged on the replaced color.
  float3 _rndx_tonemapped_color = TonemapReplacer(float3(_168, _169, _170));
  // RenoDX: <<< [Patch: FusedFinalTonemapReplace]
  // RenoDX: >>> [Patch: FusedFinalSharpening] [Version: 1.13.00]
  // Description: The standalone final pass is where RenoDX RCAS sharpening runs, but this fused permutation tonemaps inside the final pass itself, so no completed final-color texture exists to sample neighbor pixels from. Reconstruct the four RCAS neighbor taps by sampling the raw scene color one texel away in each direction and pass each tap through the same TonemapReplacer applied to the center pixel, then run the shared RCAS resolve. The fused vanilla sharpener, where this permutation carried one, was removed together with the replaced tonemap segment above. The neighbor taps are centered on the native screen-shift UV float2(_98, _99), the UV the center color was sampled at, so the taps stay aligned with the center while the shift is active (the UV equals TEXCOORD when it is not).
  if (CUSTOM_SHARPENING_TYPE == 1 && CUSTOM_SHARPENING > 0.f) {
    uint _rndx_scene_w, _rndx_scene_h;
    __3__36__0__0__g_sceneColor.GetDimensions(_rndx_scene_w, _rndx_scene_h);
    float2 _rndx_texel = 1.0f / float2(_rndx_scene_w, _rndx_scene_h);
    float3 _rndx_tap_b = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_98, _99) + float2(0.0f, -_rndx_texel.y), 0).rgb);
    float3 _rndx_tap_d = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_98, _99) + float2(-_rndx_texel.x, 0.0f), 0).rgb);
    float3 _rndx_tap_f = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_98, _99) + float2(_rndx_texel.x, 0.0f), 0).rgb);
    float3 _rndx_tap_h = TonemapReplacer(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_98, _99) + float2(0.0f, _rndx_texel.y), 0).rgb);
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
  _445 = 1.0f - abs(_etcParams.w);
  _449 = saturate(_etcParams.w);
  _450 = (_445 * saturate(_rndx_tonemapped_color.x)) + _449;
  _451 = (_445 * saturate(_rndx_tonemapped_color.y)) + _449;
  _452 = (_445 * saturate(_rndx_tonemapped_color.z)) + _449;
  // RenoDX: <<< [Patch: FusedFinalFadeRestore]
  _454 = _colorGradingParams.w;
  if (_454 > 0.0f) {
    _457 = saturate(_454);  // [sem: _454_sat]
    _474 = (((max(0.0f, (1.0f - _450)) - _450) * _457) + _450);
    _475 = (((max(0.0f, (1.0f - _451)) - _451) * _457) + _451);
    _476 = (((max(0.0f, (1.0f - _452)) - _452) * _457) + _452);
  } else {
    _474 = _450;
    _475 = _451;
    _476 = _452;
  }
  _483 = (pow(_474, 0.012683313f));
  _484 = (pow(_475, 0.012683313f));
  _485 = (pow(_476, 0.012683313f));
  _511 = (TEXCOORD.x * 2.0f) + -1.0f;
  _512 = TEXCOORD.y * 2.0f;
  _513 = 1.0f - _512;
  _515 = _projToPrevProj[0].x;
  _516 = _projToPrevProj[1].x;
  _517 = _projToPrevProj[3].x;
  _519 = _projToPrevProj[0].y;
  _520 = _projToPrevProj[1].y;
  _521 = _projToPrevProj[3].y;
  _523 = _projToPrevProj[0].z;
  _524 = _projToPrevProj[1].z;
  _525 = _projToPrevProj[3].z;
  _527 = _projToPrevProj[0].w;
  _528 = _projToPrevProj[1].w;
  _529 = _projToPrevProj[3].w;
  _541 = mad(_525, 1e-07f, mad(_521, _513, (_517 * _511))) + _529;
  _544 = ((mad(_523, 1e-07f, mad(_519, _513, (_515 * _511))) + _527) / _541) - _511;
  _545 = ((mad(_524, 1e-07f, mad(_520, _513, (_516 * _511))) + _528) / _541) - _513;
  _546 = _postProcessParams.x;
  _547 = _localToneMappingParams.w;
  if (_547 > 0.0f) {
    _558 = saturate(1.0f - (sqrt((_545 * _545) + (_544 * _544)) * 2.0f));  // [sem: expr_sat]
  } else {
    _558 = 1.0f;  // [sem: expr_sat]
  }
  _561 = abs(_511);
  _562 = abs(_512 + -1.0f);
  // RenoDX: >>> [Patch: FinalVignetteStrength] [Version: 1.16.00]
  // Description: The native final pass derives its vignette attenuation from _postProcessParams.x and the squared screen-space radius. This block multiplies only that native coefficient by CUSTOM_VIGNETTE so the control scales the existing vignette without changing its center, falloff equation, saturation, or output routing. CUSTOM_VIGNETTE resolves to 1 when RenoDX is Off, restoring the native expression.
  _566 = saturate(1.0f - ((_558 * _546 * CUSTOM_VIGNETTE) * dot(float2(_561, _562), float2(_561, _562))));  // [sem: expr_sat]
  // RenoDX: <<< [Patch: FinalVignetteStrength]
  _576 = exp2(log2(_566 * exp2(log2(max(0.0f, (_483 + -0.8359375f)) / (18.851562f - (_483 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _577 = exp2(log2(_566 * exp2(log2(max(0.0f, (_484 + -0.8359375f)) / (18.851562f - (_484 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _578 = exp2(log2(_566 * exp2(log2(max(0.0f, (_485 + -0.8359375f)) / (18.851562f - (_485 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _607 = _viewDir.w;
  if (!(SV_Position.y < _607)) {
    _611 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_611 - _607))) {
      _616 = exp2(log2((1.0f / ((_576 * 18.6875f) + 1.0f)) * ((_576 * 18.851562f) + 0.8359375f)) * 78.84375f);
      _617 = exp2(log2((1.0f / ((_577 * 18.6875f) + 1.0f)) * ((_577 * 18.851562f) + 0.8359375f)) * 78.84375f);
      _618 = exp2(log2((1.0f / ((_578 * 18.6875f) + 1.0f)) * ((_578 * 18.851562f) + 0.8359375f)) * 78.84375f);
    } else {
      _616 = 0.0f;
      _617 = 0.0f;
      _618 = 0.0f;
    }
  } else {
    _616 = 0.0f;
    _617 = 0.0f;
    _618 = 0.0f;
  }
  SV_Target.x = _616;
  SV_Target.y = _617;
  SV_Target.z = _618;
  SV_Target.w = _103;

  // RenoDX: >>> [Patch: FinalizePostProcessHDR] [Version: 1.13.00]
  // Description: Runs the shared HDR finalizer after the native output has been assembled so enabled RenoDX display adjustments are applied once. Its effective controls are neutral when RenoDX is Off.
  SV_Target.xyz = FinalizeHDR(SV_Target.xyz, _sunDirection.y, _moonDirection.y);
  // RenoDX: <<< [Patch: FinalizePostProcessHDR]
  return SV_Target;
}
