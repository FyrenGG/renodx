struct PostProcessWaterExitStruct {
  float _waterStreakProgress;
  float _waterDropletProgress;
  uint _waterTexture;
};


Texture2D<float4> __0__7__0__0__g_bindlessTextures[] : register(t0, space7);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t12, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t18, space36);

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
  float2 _sceneConstantDummy : packoffset(c172.z);
};

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Reuses this shader's native SceneConstantBuffer time field, imports the shared tonemap declarations consumed by the material grading path, and begins suppressing the duplicate native exposure declaration.
#define RENODX_TONEMAP_EXTERNAL_SCENE_CONSTANT_BUFFER 1
#define RENODX_TONEMAP_SCENE_TIME_W _time.w
#include "../tonemap.hlsli"
#if 0 // Provided by tonemap.hlsli
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b31, space35) {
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

struct BindlessParameters_PostProcessWaterExit {
  PostProcessWaterExitStruct BindlessParameters_PostProcessWaterExit;
};

typedef BindlessParameters_PostProcessWaterExit BindlessParameters_PostProcessWaterExit_t;
ConstantBuffer<BindlessParameters_PostProcessWaterExit_t> BindlessParameters_PostProcessWaterExit[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticBilinearWrap : register(s0, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  float _22;
  int _23;
  float _31;
  float _32;
  int _38;
  int _46;
  float4 _53;
  float _60;
  float _61;
  float _62;
  float _63;
  float _65;
  float _66;
  int _69;
  int _77;
  float4 _84;
  float _94;
  float _97;
  float _99;
  int _102;
  float _110;
  float _116;
  float4 _123;
  uint _130;
  float _144;
  float _349;
  float _350;
  float _351;
  float _444;
  float _445;
  float _446;
  float _500;
  float _501;
  float _502;
  float _519;
  float _520;
  float _521;
  float _551;
  float _552;
  float _553;
  float _567;
  float _568;
  float _569;
  bool _147;
  float _153;
  float _202;
  float _203;
  float _204;
  float _206;
  float _213;
  float _214;
  float _215;
  float _234;
  float _235;
  float _236;
  float _237;
  float _238;
  float _239;
  float _240;
  float _241;
  float _242;
  float _288;
  float _289;
  float _290;
  float _291;
  float _292;
  float _293;
  float _294;
  float _311;
  float _312;
  float _313;
  float _314;
  float _320;
  float _323;
  float _330;
  float _331;
  float _332;
  float _361;
  float _386;
  float _387;
  float _388;
  float _407;
  float _408;
  float _409;
  float _415;
  float _419;
  float _420;
  float _421;
  float _422;
  float _427;
  float _452;
  float _456;
  float _457;
  float _458;
  float _459;
  float _489;
  float _509;
  float _510;
  float _514;
  float _558;
  _22 = _screenSizeAndInvSize.x / _screenSizeAndInvSize.y;
  _23 = WaveReadLaneFirst(_materialIndex);
  _31 = WaveReadLaneFirst(BindlessParameters_PostProcessWaterExit[((int)((uint)((uint)(select(((uint)_23 < (uint)170000), _23, 0))) + (uint)(0)))].BindlessParameters_PostProcessWaterExit._waterStreakProgress);
  _32 = 1.0f - _31;
  _38 = WaveReadLaneFirst(_materialIndex);
  _46 = WaveReadLaneFirst(BindlessParameters_PostProcessWaterExit[((int)((uint)((uint)(select(((uint)_38 < (uint)170000), _38, 0))) + (uint)(0)))].BindlessParameters_PostProcessWaterExit._waterTexture);
  _53 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_46 < (uint)65000), _46, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_22 * TEXCOORD.x), (((TEXCOORD.y * 0.5f) + 0.01f) + (_32 * 0.25f))));
  _60 = saturate((((0.99f - TEXCOORD.y) - _31) + _53.x) * 8.0f);  // [sem: expr_sat]
  _61 = 1.0f - _60;
  _62 = _61 * _60;
  _63 = TEXCOORD.x * 2.0f;
  _65 = TEXCOORD.y * 2.0f;
  _66 = _53.y * 0.2f;
  _69 = WaveReadLaneFirst(_materialIndex);
  _77 = WaveReadLaneFirst(BindlessParameters_PostProcessWaterExit[((int)((uint)((uint)(select(((uint)_69 < (uint)170000), _69, 0))) + (uint)(0)))].BindlessParameters_PostProcessWaterExit._waterTexture);
  _84 = __0__7__0__0__g_bindlessTextures[((int)((uint)((uint)(select(((uint)_77 < (uint)65000), _77, 0))) + (uint)(0)))].Sample(__0__4__0__0__g_staticBilinearWrap, float2((_22 * _63), ((_66 * _32) + _65)));
  _94 = ((round(_84.y + 0.1f) * _61) * _84.z) * (pow(TEXCOORD.y, 0.5f));
  _97 = _62 * 0.2f;
  _99 = _94 * 0.3f;
  _102 = WaveReadLaneFirst(_materialIndex);
  _110 = WaveReadLaneFirst(BindlessParameters_PostProcessWaterExit[((int)((uint)((uint)(select(((uint)_102 < (uint)170000), _102, 0))) + (uint)(0)))].BindlessParameters_PostProcessWaterExit._waterStreakProgress);
  _116 = saturate((1.0f - abs((_110 * 2.0f) + -1.0f)) * 2.0f);  // [sem: expr_sat]
  // [sem: _3__36__0__0__g_sceneColor_sample]
  _123 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearWrap, float2((TEXCOORD.x - (_116 * (_97 - _99))), (TEXCOORD.y - (_116 * ((((_60 * TEXCOORD.y) * _66) + _97) - _99)))));
  _130 = (uint)(SV_Position.y);
  if (_etcParams.y == 1.0f) {
    // [sem: expr_sat]
    _144 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _130, 0)))).x) & 127)))) + 0.5f);
  } else {
    _144 = saturate((_62 + _60) + _94);  // [sem: expr_sat]
  }
  _147 = (_localToneMappingParams.w > 0.0f);
  if (_147) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_123.x, _123.y, _123.z));
    _407 = _rndx_tonemapped_color.x;
    _408 = _rndx_tonemapped_color.y;
    _409 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    if (_etcParams.z == 0.0f) {
      _415 = 1.0f - abs(_etcParams.w);
      _419 = saturate(_etcParams.w);  // [sem: expr_sat]
      _420 = (_415 * _407) + _419;
      _421 = (_415 * _408) + _419;
      _422 = (_415 * _409) + _419;
      if (_colorGradingParams.w > 0.0f) {
        _427 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
        _444 = (((max(0.0f, (1.0f - _420)) - _420) * _427) + _420);
        _445 = (((max(0.0f, (1.0f - _421)) - _421) * _427) + _421);
        _446 = (((max(0.0f, (1.0f - _422)) - _422) * _427) + _422);
      } else {
        _444 = _420;
        _445 = _421;
        _446 = _422;
      }
      _452 = _userImageAdjust.y + 1.0f;
      _456 = _userImageAdjust.x + 0.5f;
      _457 = ((_444 + -0.5f) * _452) + _456;
      _458 = ((_445 + -0.5f) * _452) + _456;
      _459 = ((_446 + -0.5f) * _452) + _456;
      _489 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _500 = exp2(log2(saturate(mad(_colorBlind0.z, _459, mad(_colorBlind0.y, _458, (_colorBlind0.x * _457))))) * _489);
      _501 = exp2(log2(saturate(mad(_colorBlind1.z, _459, mad(_colorBlind1.y, _458, (_colorBlind1.x * _457))))) * _489);
      _502 = exp2(log2(saturate(mad(_colorBlind2.z, _459, mad(_colorBlind2.y, _458, (_colorBlind2.x * _457))))) * _489);
    } else {
      _500 = _407;
      _501 = _408;
      _502 = _409;
    }
  } else {
    _500 = _123.x;
    _501 = _123.y;
    _502 = _123.z;
  }
  if (_etcParams.y > 1.0f) {
    _509 = abs(_63 + -1.0f);
    _510 = abs(_65 + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_etcParams.y + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _514 = saturate(1.0f - (dot(float2(_509, _510), float2(_509, _510)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _519 = (_514 * _500);
    _520 = (_514 * _501);
    _521 = (_514 * _502);
  } else {
    _519 = _500;
    _520 = _501;
    _521 = _502;
  }
  if (_147 && (_etcParams.z > 0.0f)) {
    _551 = select((_519 <= 0.0031308f), (_519 * 12.92f), (((pow(_519, 0.41666666f)) * 1.055f) + -0.055f));
    _552 = select((_520 <= 0.0031308f), (_520 * 12.92f), (((pow(_520, 0.41666666f)) * 1.055f) + -0.055f));
    _553 = select((_521 <= 0.0031308f), (_521 * 12.92f), (((pow(_521, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _551 = _519;
    _552 = _520;
    _553 = _521;
  }
  if (!(!(_etcParams.y >= 1.0f))) {
    _558 = (float)((uint)((uint)(_130)));
    if (!(_558 < _viewDir.w)) {
      if (!(_558 >= (_screenSizeAndInvSize.y - _viewDir.w))) {
        _567 = _551;
        _568 = _552;
        _569 = _553;
      } else {
        _567 = 0.0f;
        _568 = 0.0f;
        _569 = 0.0f;
      }
    } else {
      _567 = 0.0f;
      _568 = 0.0f;
      _569 = 0.0f;
    }
  } else {
    _567 = _551;
    _568 = _552;
    _569 = _553;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 1.13.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when _etcParams.z == 0 and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_567, _568, _569), _sunDirection.y, _moonDirection.y);
    _567 = _rndx_final_color.x;
    _568 = _rndx_final_color.y;
    _569 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _567;
  SV_Target.y = _568;
  SV_Target.z = _569;
  SV_Target.w = _144;
  return SV_Target;
}
