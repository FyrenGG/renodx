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
  float _12;
  float _78;
  float _79;
  float _96;
  float _97;
  float _98;
  float _99;
  float _100;
  float _101;
  float _121;
  float _122;
  float _166;
  float _167;
  float _168;
  float _225;
  float _226;
  float _227;
  float _310;
  float _368;
  float _369;
  float _370;
  float _16;
  float _17;
  float _18;
  float _21;
  float _22;
  float _23;
  float _24;
  float _25;
  float _39;
  float _57;
  float _58;
  float4 _82;
  float4 _90;
  float _103;
  float _124;
  float _131;
  float _132;
  float _133;
  float _137;
  float _142;
  float _146;
  float _151;
  float _155;
  float _161;
  float _194;
  float _196;
  float _200;
  float _201;
  float _202;
  float _203;
  float _205;
  float _208;
  float _234;
  float _235;
  float _236;
  float _262;
  float _263;
  float _264;
  float _266;
  float _267;
  float _268;
  float _270;
  float _271;
  float _272;
  float _274;
  float _275;
  float _276;
  float _278;
  float _279;
  float _280;
  float _292;
  float _295;
  float _296;
  float _297;
  float _299;
  float _313;
  float _314;
  float _318;
  float _328;
  float _329;
  float _330;
  float _359;
  float _363;
  _12 = _postProcessParams1.z;
  if (_12 > 0.0f) {
    _16 = _screenSizeAndInvSize.y;
    _17 = _screenSizeAndInvSize.z;
    _18 = _postProcessParams1.x;
    _21 = ((_18 * 0.5f) * _16) * _17;
    _22 = _postProcessParams1.y;
    _23 = _22 * -0.5f;
    _24 = _screenSizeAndInvSize.w;
    _25 = _postProcessParams1.w;
    [branch]
    if (_25 > 0.5f) {
      _39 = 1.0f - (max(max(max((abs(_21) - (_17 * 4.0f)), 0.0f), max((abs(_23) - (_24 * 4.0f)), 0.0f)), 0.004f) * 2.0f);
      _78 = min(max(((0.5f - _21) + (_39 * (TEXCOORD.x + -0.5f))), _17), (1.0f - _17));
      _79 = min(max(((0.5f - _23) + (_39 * (TEXCOORD.y + -0.5f))), _24), (1.0f - _24));
    } else {
      _57 = 1.0f - (_17 * 2.0f);
      _58 = 1.0f - (_24 * 2.0f);
      _78 = (((1.0f - abs(1.0f - abs(((TEXCOORD.x - _17) - _21) / _57))) * _57) + _17);
      _79 = (((1.0f - abs(1.0f - abs(((TEXCOORD.y - _23) - _24) / _58))) * _58) + _24);
    }
    _82 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_78, _79), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
    _96 = _78;
    _97 = _79;
    _98 = _82.x;
    _99 = _82.y;
    _100 = _82.z;
    _101 = _82.w;
  } else {
    _90 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointBlackBorder, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
    _96 = TEXCOORD.x;
    _97 = TEXCOORD.y;
    _98 = _90.x;
    _99 = _90.y;
    _100 = _90.z;
    _101 = _90.w;
  }
  _103 = _postProcessParams.w;
  if (_103 > 0.0f) {
    _121 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((_103 * ((TEXCOORD.x * 0.003f) + -0.0015f)) + _96), _97), 0.0f))).x);
    _122 = (((float4)(__3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_96, ((_103 * ((TEXCOORD.y * 0.003f) + -0.0015f)) + _97)), 0.0f))).z);
  } else {
    _121 = _98;
    _122 = _100;
  }
  // RenoDX: >>> [Patch: FinalChromaticAberration] [Version: 1.16.00]
  // Description: Scales only the native red/blue chromatic-aberration offsets between the unchanged center sample and native shifted samples. The effective scalar is 1 when RenoDX is Off, preserving the native offsets.
  _121 = lerp(_98, _121, CUSTOM_CHROMATIC_ABERRATION);
  _122 = lerp(_100, _122, CUSTOM_CHROMATIC_ABERRATION);
  // RenoDX: <<< [Patch: FinalChromaticAberration]

  _124 = _slopeParams.w;
  // RenoDX: >>> [Patch: CustomFilmGrainGate] [Version: 1.16.00]
  // Description: Keeps the native film-grain branch enabled only when its native strength is positive and RenoDX custom film grain is not selected. RenoDX Off clears the custom type flag, restoring the native condition.
  bool vanilla_film_grain = (_slopeParams.w > 0.0f) && CUSTOM_FILM_GRAIN_TYPE == 0;
  if (vanilla_film_grain) {
  // RenoDX: <<< [Patch: CustomFilmGrainGate]
    _131 = _time.x;
    _132 = ((TEXCOORD.y + 4.0f) * (TEXCOORD.x + 4.0f)) * _131;
    _133 = _132 * 0.7692308f;
    _137 = frac(abs(_133));
    _142 = _132 * 0.08130081f;
    _146 = frac(abs(_142));
    _151 = ((select((_142 >= (-0.0f - _142)), _146, (-0.0f - _146)) * 1230.0f) + 10.0f) * ((select((_133 >= (-0.0f - _133)), _137, (-0.0f - _137)) * 13.0f) + 1.0f);
    _155 = frac(abs(_151));
    _161 = ((0.0075000525f - (select((_151 >= (-0.0f - _151)), _155, (-0.0f - _155)) * 0.15f)) * _124) + 1.0f;
    _166 = (_161 * _121);
    _167 = (_161 * _99);
    _168 = (_161 * _122);
  } else {
    _166 = _121;
    _167 = _99;
    _168 = _122;
  }
  // RenoDX: >>> [Patch: FinalCustomPostProcessingHDR] [Version: 1.13.00]
  // Description: When custom film grain or sharpening is selected, decodes the HDR intermediate with the matching native/custom luminance scale, applies the shared post-process once in BT.709, and restores the PQ intermediate. RenoDX Off clears both type flags, so this block does not execute. The neighbor taps are centered on the native screen-shift UV float2(_96, _97), the UV the center color was sampled at, so the taps stay aligned with the center while the shift is active (the UV equals TEXCOORD when it is not).
  if (CUSTOM_FILM_GRAIN_TYPE != 0 || CUSTOM_SHARPENING_TYPE != 0) {
    float3 color_pq = float3(_166, _167, _168);

    float scaling = RENODX_TONE_MAP_TYPE == 0 ? 100.0f : RENODX_DIFFUSE_WHITE_NITS;
    float3 color_bt2020 = renodx::color::pq::DecodeSafe(color_pq, scaling);
    float3 color_bt709 = renodx::color::bt709::from::BT2020(color_bt2020);
    color_bt709 = CustomPostProcessing(color_bt709, float2(_96, _97), __3__36__0__0__g_sceneColor, __0__4__0__0__g_staticBilinearClamp, 0, scaling);
    color_bt2020 = renodx::color::bt2020::from::BT709(color_bt709);
    color_pq = renodx::color::pq::EncodeSafe(color_bt2020, scaling);

    _166 = color_pq.x;
    _167 = color_pq.y;
    _168 = color_pq.z;
  }
  // RenoDX: <<< [Patch: FinalCustomPostProcessingHDR]

  _194 = _etcParams.w;
  _196 = 1.0f - abs(_194);
  _200 = saturate(_194);  // [sem: _194_sat]
  // RenoDX: >>> [Patch: RemoveFinalSrgbDecodeHDR] [Version: 1.16.00]
  // Description: The paired HDR tonemap writer stores raw PQ, so the final pass must blend those three channels directly instead of applying vanilla's sRGB decode and corrupting the coordinated intermediate.
  _201 = (_196 * _166) + _200;
  _202 = (_196 * _167) + _200;
  _203 = (_196 * _168) + _200;
  // RenoDX: <<< [Patch: RemoveFinalSrgbDecodeHDR]
  _205 = _colorGradingParams.w;
  if (_205 > 0.0f) {
    _208 = saturate(_205);  // [sem: _205_sat]
    _225 = (((max(0.0f, (1.0f - _201)) - _201) * _208) + _201);
    _226 = (((max(0.0f, (1.0f - _202)) - _202) * _208) + _202);
    _227 = (((max(0.0f, (1.0f - _203)) - _203) * _208) + _203);
  } else {
    _225 = _201;
    _226 = _202;
    _227 = _203;
  }
  _234 = (pow(_225, 0.012683313f));
  _235 = (pow(_226, 0.012683313f));
  _236 = (pow(_227, 0.012683313f));
  _262 = (TEXCOORD.x * 2.0f) + -1.0f;
  _263 = TEXCOORD.y * 2.0f;
  _264 = 1.0f - _263;
  _266 = _projToPrevProj[0].x;
  _267 = _projToPrevProj[1].x;
  _268 = _projToPrevProj[3].x;
  _270 = _projToPrevProj[0].y;
  _271 = _projToPrevProj[1].y;
  _272 = _projToPrevProj[3].y;
  _274 = _projToPrevProj[0].z;
  _275 = _projToPrevProj[1].z;
  _276 = _projToPrevProj[3].z;
  _278 = _projToPrevProj[0].w;
  _279 = _projToPrevProj[1].w;
  _280 = _projToPrevProj[3].w;
  _292 = mad(_276, 1e-07f, mad(_272, _264, (_268 * _262))) + _280;
  _295 = ((mad(_274, 1e-07f, mad(_270, _264, (_266 * _262))) + _278) / _292) - _262;
  _296 = ((mad(_275, 1e-07f, mad(_271, _264, (_267 * _262))) + _279) / _292) - _264;
  _297 = _postProcessParams.x;
  _299 = _localToneMappingParams.w;
  if (_299 > 0.0f) {
    _310 = saturate(1.0f - (sqrt((_296 * _296) + (_295 * _295)) * 2.0f));  // [sem: expr_sat]
  } else {
    _310 = 1.0f;  // [sem: expr_sat]
  }
  _313 = abs(_262);
  _314 = abs(_263 + -1.0f);
  // RenoDX: >>> [Patch: FinalVignetteStrength] [Version: 1.16.00]
  // Description: The native final pass derives its vignette attenuation from _postProcessParams.x and the squared screen-space radius. This block multiplies only that native coefficient by CUSTOM_VIGNETTE so the control scales the existing vignette without changing its center, falloff equation, saturation, or output routing. CUSTOM_VIGNETTE resolves to 1 when RenoDX is Off, restoring the native expression.
  _318 = saturate(1.0f - ((_310 * _297 * CUSTOM_VIGNETTE) * dot(float2(_313, _314), float2(_313, _314))));  // [sem: expr_sat]
  // RenoDX: <<< [Patch: FinalVignetteStrength]
  _328 = exp2(log2(_318 * exp2(log2(max(0.0f, (_234 + -0.8359375f)) / (18.851562f - (_234 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _329 = exp2(log2(_318 * exp2(log2(max(0.0f, (_235 + -0.8359375f)) / (18.851562f - (_235 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _330 = exp2(log2(_318 * exp2(log2(max(0.0f, (_236 + -0.8359375f)) / (18.851562f - (_236 * 18.6875f))) * 6.277395f)) * 0.15930176f);
  _359 = _viewDir.w;
  if (!(SV_Position.y < _359)) {
    _363 = _screenSizeAndInvSize.y;
    if (!(SV_Position.y >= (_363 - _359))) {
      _368 = exp2(log2((1.0f / ((_328 * 18.6875f) + 1.0f)) * ((_328 * 18.851562f) + 0.8359375f)) * 78.84375f);
      _369 = exp2(log2((1.0f / ((_329 * 18.6875f) + 1.0f)) * ((_329 * 18.851562f) + 0.8359375f)) * 78.84375f);
      _370 = exp2(log2((1.0f / ((_330 * 18.6875f) + 1.0f)) * ((_330 * 18.851562f) + 0.8359375f)) * 78.84375f);
    } else {
      _368 = 0.0f;
      _369 = 0.0f;
      _370 = 0.0f;
    }
  } else {
    _368 = 0.0f;
    _369 = 0.0f;
    _370 = 0.0f;
  }
  SV_Target.x = _368;
  SV_Target.y = _369;
  SV_Target.z = _370;
  SV_Target.w = _101;

  // RenoDX: >>> [Patch: FinalizePostProcessHDR] [Version: 1.13.00]
  // Description: Runs the shared HDR finalizer after the native output has been assembled so enabled RenoDX display adjustments are applied once. Its effective controls are neutral when RenoDX is Off.
  SV_Target.xyz = FinalizeHDR(SV_Target.xyz, _sunDirection.y, _moonDirection.y);
  // RenoDX: <<< [Patch: FinalizePostProcessHDR]
  return SV_Target;
}
