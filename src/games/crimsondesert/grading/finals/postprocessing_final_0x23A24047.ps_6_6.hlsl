// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports "../../common.hlsl" for the common RenoDX color and shader-injection declarations used below.
#include "../../common.hlsl"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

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
  float _13;
  float _79;
  float _80;
  float _97;
  float _98;
  float _99;
  float _100;
  float _101;
  float _102;
  float _122;
  float _123;
  float _167;
  float _168;
  float _169;
  float _273;
  float _274;
  float _275;
  float _332;
  float _333;
  float _334;
  float _417;
  float _17;
  float _18;
  float _19;
  float _22;
  float _23;
  float _24;
  float _25;
  float _26;
  float _40;
  float _58;
  float _59;
  float4 _83;
  float4 _91;
  float _104;
  float _125;
  float _132;
  float _133;
  float _134;
  float _138;
  float _143;
  float _147;
  float _152;
  float _156;
  float _162;
  float _173;
  float _174;
  uint _177;
  uint _178;
  float _181;
  float _187;
  float _189;
  float4 _197;
  float4 _202;
  float4 _207;
  float4 _212;
  float _223;
  float _230;
  float _233;
  float _255;
  float _256;
  float _257;
  float _262;
  float _263;
  float _264;
  float _265;
  float _301;
  float _303;
  float _307;
  float _308;
  float _309;
  float _310;
  float _312;
  float _315;
  float _341;
  float _342;
  float _343;
  float _369;
  float _370;
  float _371;
  float _373;
  float _374;
  float _375;
  float _377;
  float _378;
  float _379;
  float _381;
  float _382;
  float _383;
  float _385;
  float _386;
  float _387;
  float _399;
  float _402;
  float _403;
  float _404;
  float _406;
  float _420;
  float _421;
  float _425;
  float _435;
  float _436;
  float _437;
  float _466;
  bool _470;
  _13 = _postProcessParams1.z;
  if (_13 > 0.0f) {
    _17 = _screenSizeAndInvSize.y;
    _18 = _screenSizeAndInvSize.z;
    _19 = _postProcessParams1.x;
    _22 = ((_19 * 0.5f) * _17) * _18;
    _23 = _postProcessParams1.y;
    _24 = _23 * -0.5f;
    _25 = _screenSizeAndInvSize.w;
    _26 = _postProcessParams1.w;
    [branch]
    if (_26 > 0.5f) {
      _40 = 1.0f - (max(max(max((abs(_22) - (_18 * 4.0f)), 0.0f), max((abs(_24) - (_25 * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _79 = min(max(((0.5f - _22) + (_40 * (TEXCOORD.x + -0.5f))), _18), (1.0f - _18));
      _80 = min(max(((0.5f - _24) + (_40 * (TEXCOORD.y + -0.5f))), _25), (1.0f - _25));
    } else {
      _58 = 1.0f - (_18 * 2.0f);
      _59 = 1.0f - (_25 * 2.0f);
      _79 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _18) - _22) / _58))) * _58) + _18);
      _80 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _24) - _25) / _59))) * _59) + _25);
    }
    _83 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_79, _80), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _97 = _79;
    _98 = _80;
    _99 = _83.x;
    _100 = _83.y;
    _101 = _83.z;
    _102 = _83.w;
  } else {
    _91 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _97 = TEXCOORD.x;
    _98 = TEXCOORD.y;
    _99 = _91.x;
    _100 = _91.y;
    _101 = _91.z;
    _102 = _91.w;
  }
  _104 = _postProcessParams.w;
  if (_104 > 0.0f) {
    _122 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_104 * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _97), _98), 0.0f))).x);
    _123 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_97, ((_104 * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _98)), 0.0f))).z);
  } else {
    _122 = _99;
    _123 = _101;
  }
  // RenoDX: >>> [Patch: FinalChromaticAberration] [Version: 1.16.00]
  // Description: Scales only the native red/blue chromatic-aberration offsets between the unchanged center sample and native shifted samples. The effective scalar is 1 when RenoDX is Off, preserving the native offsets.
  _122 = lerp(_99, _122, CUSTOM_CHROMATIC_ABERRATION);
  _123 = lerp(_101, _123, CUSTOM_CHROMATIC_ABERRATION);
  // RenoDX: <<< [Patch: FinalChromaticAberration]

  _125 = _slopeParams.w;
  // RenoDX: >>> [Patch: CustomFilmGrainGate] [Version: 1.16.00]
  // Description: Keeps the native film-grain branch enabled only when its native strength is positive and RenoDX custom film grain is not selected. RenoDX Off clears the custom type flag, restoring the native condition.
  bool vanilla_film_grain = (_slopeParams.w > 0.0f) && CUSTOM_FILM_GRAIN_TYPE == 0;
  if (vanilla_film_grain) {
  // RenoDX: <<< [Patch: CustomFilmGrainGate]
    _132 = _time.x;
    _133 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _132;
    _134 = _133 * 0.7692308f;
    _138 = frac(abs(_134));
    _143 = _133 * 0.08130081f;
    _147 = frac(abs(_143));
    _152 = ((select((_143 >= (-0.0f - _143)), _147, (-0.0f - _147)) * 1230.0f) + 10.0f) * ((select((_134 >= (-0.0f - _134)), _138, (-0.0f - _138)) * 13.0f) + 1.0f);
    _156 = frac(abs(_152));
    _162 = ((0.0075000525f - (select((_152 >= (-0.0f - _152)), _156, (-0.0f - _156)) * 0.15f)) * _125) + 1.0f;
    _167 = (_162 * _122);
    _168 = (_162 * _100);
    _169 = (_162 * _123);
  } else {
    _167 = _122;
    _168 = _100;
    _169 = _123;
  }
  // RenoDX: >>> [Patch: FinalCustomPostProcessingHDR] [Version: 1.13.00]
  // Description: When custom film grain or sharpening is selected, decodes the HDR intermediate with the matching native/custom luminance scale, applies the shared post-process once in BT.709, and restores the PQ intermediate. RenoDX Off clears both type flags, so this block does not execute. The neighbor taps are centered on the native screen-shift UV float2(_97, _98), the UV the center color was sampled at, so the taps stay aligned with the center while the shift is active (the UV equals TEXCOORD when it is not).
  if (CUSTOM_FILM_GRAIN_TYPE != 0 || CUSTOM_SHARPENING_TYPE != 0) {
    float3 color_pq = float3(_167, _168, _169);

    float scaling = RENODX_TONE_MAP_TYPE == 0 ? 100.0f : RENODX_DIFFUSE_WHITE_NITS;
    float3 color_bt2020 = renodx::color::pq::DecodeSafe(color_pq, scaling);
    float3 color_bt709 = renodx::color::bt709::from::BT2020(color_bt2020);
    color_bt709 = CustomPostProcessing(color_bt709, float2(_97, _98), __3__36__0__0__g_sceneColor, __0__4__0__0__g_staticBilinearClamp, 0, scaling);
    color_bt2020 = renodx::color::bt2020::from::BT709(color_bt709);
    color_pq = renodx::color::pq::EncodeSafe(color_bt2020, scaling);

    _167 = color_pq.x;
    _168 = color_pq.y;
    _169 = color_pq.z;
  }
  // RenoDX: <<< [Patch: FinalCustomPostProcessingHDR]

  _173 = _screenSizeAndInvSize.x;
  _174 = _screenSizeAndInvSize.y;
  _177 = (uint)(_173 * saturate(_97));
  _178 = (uint)(_174 * saturate(_98));
  _181 = __3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(_97, _98));  // [sem: _3__36__0__0__g_depth_sample]
  // RenoDX: >>> [Patch: FinalVanillaSharpeningGate] [Version: 1.16.00]
  // Description: The native depth-qualified sharpener would otherwise run before the RenoDX custom sharpening pass and apply two sharpeners to the same pixel. This block adds CUSTOM_SHARPENING_TYPE == 0 to the unchanged native depth condition so the native path runs only when custom sharpening is not selected. CUSTOM_SHARPENING_TYPE resolves to 0 when RenoDX is Off, restoring the native condition.
  if (CUSTOM_SHARPENING_TYPE == 0 && !or((_181.x < 1e-07f), (_181.x == 1.0f))) {
  // RenoDX: <<< [Patch: FinalVanillaSharpeningGate]
    _187 = _postProcessParams.z;
    _189 = select((_187 >= 1.0f), 1.0f, 0.25f);
    _197 = __3__36__0__0__g_sceneColor.Load(int3(_177, ((int)((uint)((uint)(_178)) + (uint)(-1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _202 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_177)) + (uint)(-1))), _178, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _207 = __3__36__0__0__g_sceneColor.Load(int3(((int)((uint)((uint)(_177)) + (uint)(1))), _178, 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _212 = __3__36__0__0__g_sceneColor.Load(int3(_177, ((int)((uint)((uint)(_178)) + (uint)(1))), 0));  // [sem: _3__36__0__0__g_sceneColor_load]
    _223 = max(max(_168, _197.y), max(max(_202.y, _207.y), _212.y));
    _230 = sqrt(saturate(min(min(min(_168, _197.y), min(min(_202.y, _207.y), _212.y)), (1.0f - _223)) * (1.0f / _223))) * (-1.0f / (((1.0f - _189) * 8.0f) + (_189 * 5.0f)));
    _233 = 1.0f / ((_230 * 4.0f) + 1.0f);
    _255 = saturate(((_230 * (((_202.x + _197.x) + _207.x) + _212.x)) + _167) * _233) - _167;
    _256 = saturate(((_230 * (((_202.y + _197.y) + _207.y) + _212.y)) + _168) * _233) - _168;
    _257 = saturate(((_230 * (((_202.z + _197.z) + _207.z) + _212.z)) + _169) * _233) - _169;
    _262 = 1.0f - dot(float3(abs(_255), abs(_256), abs(_257)), float3(0.212671f, 0.71516f, 0.072169f));
    _263 = _262 * _262;
    _264 = _263 * _263;
    _265 = _264 * _264;
    // RenoDX: >>> [Patch: FinalSharpeningStrength] [Version: 1.16.00]
    // Description: The native HDR final computes one sharpening delta per RGB channel and adds each delta back to its original center color. This block multiplies only those three native deltas by CUSTOM_SHARPENING while preserving the native center additions and channel order. CUSTOM_SHARPENING resolves to 1 when RenoDX is Off, restoring all three native equations.
    _273 = ((_265 * _255 * CUSTOM_SHARPENING) + _167);
    _274 = ((_265 * _256 * CUSTOM_SHARPENING) + _168);
    _275 = ((_265 * _257 * CUSTOM_SHARPENING) + _169);
    // RenoDX: <<< [Patch: FinalSharpeningStrength]
  } else {
    _273 = _167;
    _274 = _168;
    _275 = _169;
  }
  _301 = _etcParams.w;
  _303 = 1.0f - abs(_301);
  _307 = saturate(_301);  // [sem: _301_sat]
  // RenoDX: >>> [Patch: RemoveFinalSrgbDecodeHDR] [Version: 1.16.00]
  // Description: The paired HDR tonemap writer stores raw PQ, so the final pass must blend those three channels directly instead of applying vanilla's sRGB decode and corrupting the coordinated intermediate.
  _308 = (_303 * _273) + _307;
  _309 = (_303 * _274) + _307;
  _310 = (_303 * _275) + _307;
  // RenoDX: <<< [Patch: RemoveFinalSrgbDecodeHDR]
  _312 = _colorGradingParams.w;
  if (_312 > 0.0f) {
    _315 = saturate(_312);  // [sem: _312_sat]
    _332 = (((max(0.0f, (1.0f - _308)) - _308) * _315) + _308);
    _333 = (((max(0.0f, (1.0f - _309)) - _309) * _315) + _309);
    _334 = (((max(0.0f, (1.0f - _310)) - _310) * _315) + _310);
  } else {
    _332 = _308;
    _333 = _309;
    _334 = _310;
  }
  _341 = (pow(_332, 0.012683313f));
  _342 = (pow(_333, 0.012683313f));
  _343 = (pow(_334, 0.012683313f));
  _369 = (TEXCOORD.x * 2.0f) + -1.0f;
  _370 = TEXCOORD.y * 2.0f;
  _371 = 1.0f - _370;
  _373 = _projToPrevProj[0].x;
  _374 = _projToPrevProj[1].x;
  _375 = _projToPrevProj[3].x;
  _377 = _projToPrevProj[0].y;
  _378 = _projToPrevProj[1].y;
  _379 = _projToPrevProj[3].y;
  _381 = _projToPrevProj[0].z;
  _382 = _projToPrevProj[1].z;
  _383 = _projToPrevProj[3].z;
  _385 = _projToPrevProj[0].w;
  _386 = _projToPrevProj[1].w;
  _387 = _projToPrevProj[3].w;
  _399 = mad(_383, 1e-07f, mad(_379, _371, (_375 * _369))) + _387;
  _402 = ((mad(_381, 1e-07f, mad(_377, _371, (_373 * _369))) + _385) / _399) - _369;
  _403 = ((mad(_382, 1e-07f, mad(_378, _371, (_374 * _369))) + _386) / _399) - _371;
  _404 = _postProcessParams.x;
  _406 = _localToneMappingParams.w;
  if (_406 > 0.0f) {
    _417 = saturate(1.0f - (sqrt((_403 * _403) + (_402 * _402)) * 2.0f));  // [sem: expr_sat]
  } else {
    _417 = 1.0f;  // [sem: expr_sat]
  }
  _420 = abs(_369);
  _421 = abs(_370 + -1.0f);
  // RenoDX: >>> [Patch: FinalVignetteStrength] [Version: 1.16.00]
  // Description: The native final pass derives its vignette attenuation from _postProcessParams.x and the squared screen-space radius. This block multiplies only that native coefficient by CUSTOM_VIGNETTE so the control scales the existing vignette without changing its center, falloff equation, saturation, or output routing. CUSTOM_VIGNETTE resolves to 1 when RenoDX is Off, restoring the native expression.
  _425 = saturate(1.0f - ((_417 * _404 * CUSTOM_VIGNETTE) * dot(float2(_420, _421), float2(_420, _421))));  // [sem: expr_sat]
  // RenoDX: <<< [Patch: FinalVignetteStrength]
  _435 = exp2(log2(_425 * exp2(log2(max(0.0f, (_341 + -0.8359375f)) / (18.851562f - (_341 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _436 = exp2(log2(_425 * exp2(log2(max(0.0f, (_342 + -0.8359375f)) / (18.851562f - (_342 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _437 = exp2(log2(_425 * exp2(log2(max(0.0f, (_343 + -0.8359375f)) / (18.851562f - (_343 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _466 = _viewDir.w;
  _470 = and((!(SV_Position.y < _466)), (!(SV_Position.y >= (_174 - _466))));
  SV_Target.x = select(_470, exp2(log2((1.0f / ((_435 * 18.6875f) + 1.0f)) * ((_435 * 18.851562f) + 0.8359375f)) * 78.84375f), 0.0f);
  SV_Target.y = select(_470, exp2(log2((1.0f / ((_436 * 18.6875f) + 1.0f)) * ((_436 * 18.851562f) + 0.8359375f)) * 78.84375f), 0.0f);
  SV_Target.z = select(_470, exp2(log2((1.0f / ((_437 * 18.6875f) + 1.0f)) * ((_437 * 18.851562f) + 0.8359375f)) * 78.84375f), 0.0f);
  SV_Target.w = _102;

  // RenoDX: >>> [Patch: FinalizePostProcessHDR] [Version: 1.13.00]
  // Description: Runs the shared HDR finalizer after the native output has been assembled so enabled RenoDX display adjustments are applied once. Its effective controls are neutral when RenoDX is Off.
  SV_Target.xyz = FinalizeHDR(SV_Target.xyz, _sunDirection.y, _moonDirection.y);
  // RenoDX: <<< [Patch: FinalizePostProcessHDR]
  return SV_Target;
}
