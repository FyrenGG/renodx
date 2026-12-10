struct PostProcessFlashbackStruct {
  float _blendingRatio;
  float _flickeringIntensity;
  float _contrastRatio;
  float _depthFadingContrast;
  float _depthFadingDistance;
  float _vignetteRatio;
  float _vignetteWidth;
  float _vignetteShape;
  float _lensDirtIntensity;
  float _lensDirtTexScale;
  uint _lensDirtTex;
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

struct BindlessParameters_PostProcessFlashback {
  PostProcessFlashbackStruct BindlessParameters_PostProcessFlashback;
};

typedef BindlessParameters_PostProcessFlashback BindlessParameters_PostProcessFlashback_t;
ConstantBuffer<BindlessParameters_PostProcessFlashback_t> BindlessParameters_PostProcessFlashback[] : register(b0, space100);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _17;
  int _18;
  float _25;
  float _26;
  float _27;
  int _28;
  float _35;
  float _36;
  float _37;
  int _38;
  float _45;
  float _46;
  float _47;
  int _48;
  float _55;
  float _56;
  float _57;
  float _134;
  float _177;
  float _207;
  float _208;
  float _209;
  float _223;
  float _428;
  float _429;
  float _430;
  float _523;
  float _524;
  float _525;
  float _579;
  float _580;
  float _581;
  float _600;
  float _601;
  float _602;
  float _632;
  float _633;
  float _634;
  float _648;
  float _649;
  float _650;
  float _69;
  float _77;
  float _78;
  float _80;
  float _88;
  float _97;
  float _98;
  float _100;
  float _108;
  float _119;
  float _120;
  float _127;
  int _137;
  float _144;
  float _145;
  int _147;
  float _154;
  float _155;
  float _165;
  float _168;
  float _169;
  float _181;
  float _187;
  float _194;
  float _197;
  float _198;
  float _204;
  uint _210;
  float _212;
  float _225;
  bool _226;
  float _229;
  float _231;
  float _232;
  float _255;
  float _256;
  float _257;
  float _259;
  float _260;
  float _261;
  float _263;
  float _264;
  float _265;
  float _281;
  float _282;
  float _283;
  float _284;
  float _285;
  float _292;
  float _293;
  float _294;
  float _313;
  float _314;
  float _315;
  float _316;
  float _317;
  float _318;
  float _319;
  float _320;
  float _321;
  float _367;
  float _368;
  float _369;
  float _370;
  float _371;
  float _372;
  float _373;
  float _375;
  int _377;
  float _381;
  float _390;
  float _391;
  float _392;
  float _393;
  float _399;
  float _402;
  float _409;
  float _410;
  float _411;
  float _440;
  float _465;
  float _466;
  float _467;
  float _486;
  float _487;
  float _488;
  float _489;
  float _492;
  float _494;
  float _498;
  float _499;
  float _500;
  float _501;
  float _503;
  float _506;
  float _526;
  float _527;
  float _531;
  float _535;
  float _536;
  float _537;
  float _538;
  float _540;
  float _541;
  float _542;
  float _544;
  float _545;
  float _546;
  float _548;
  float _549;
  float _550;
  float _563;
  float _568;
  float _590;
  float _591;
  float _595;
  float _603;
  float _638;
  float _639;
  float _643;
  _17 = _materialIndex;
  _18 = WaveReadLaneFirst(_17);
  // [sem: bindlessParameters_PostProcessFlashback_load]
  _25 = BindlessParameters_PostProcessFlashback[((int)((uint)((uint)(select(((uint)_18 < (uint)170000), _18, 0))) + (uint)(0)))].BindlessParameters_PostProcessFlashback._blendingRatio;
  _26 = WaveReadLaneFirst(_25);  // [sem: bindlessParameters_PostProcessFlashback_load_derived]
  _27 = saturate(_26);  // [sem: bindlessParameters_PostProcessFlashback_load_derived_sat]
  _28 = WaveReadLaneFirst(_17);
  // [sem: bindlessParameters_PostProcessFlashback_load]
  _35 = BindlessParameters_PostProcessFlashback[((int)((uint)((uint)(select(((uint)_28 < (uint)170000), _28, 0))) + (uint)(0)))].BindlessParameters_PostProcessFlashback._flickeringIntensity;
  _36 = WaveReadLaneFirst(_35);  // [sem: bindlessParameters_PostProcessFlashback_load_derived]
  _37 = saturate(_36);  // [sem: bindlessParameters_PostProcessFlashback_load_derived_sat]
  _38 = WaveReadLaneFirst(_17);
  // [sem: bindlessParameters_PostProcessFlashback_load]
  _45 = BindlessParameters_PostProcessFlashback[((int)((uint)((uint)(select(((uint)_38 < (uint)170000), _38, 0))) + (uint)(0)))].BindlessParameters_PostProcessFlashback._vignetteRatio;
  _46 = WaveReadLaneFirst(_45);  // [sem: bindlessParameters_PostProcessFlashback_load_derived]
  _47 = saturate(_46);  // [sem: bindlessParameters_PostProcessFlashback_load_derived_sat]
  _48 = WaveReadLaneFirst(_17);
  // [sem: bindlessParameters_PostProcessFlashback_load]
  _55 = BindlessParameters_PostProcessFlashback[((int)((uint)((uint)(select(((uint)_48 < (uint)170000), _48, 0))) + (uint)(0)))].BindlessParameters_PostProcessFlashback._lensDirtIntensity;
  _56 = WaveReadLaneFirst(_55);  // [sem: bindlessParameters_PostProcessFlashback_load_derived]
  _57 = saturate(_56);  // [sem: bindlessParameters_PostProcessFlashback_load_derived_sat]
  if (!and(and(and((_27 < 0.0001f), (_37 < 0.0001f)), (_47 < 0.0001f)), (_57 < 0.0001f))) {
    [branch]
    if (!(!(_37 >= 0.001f))) {
      _69 = _time.x;
      _77 = (frac(sin(dot(float2(floor(_69 * 0.37f), 41.0f), float2(127.1f, 311.7f))) * 437.545f) + 3.0f) * _69;
      _78 = floor(_77);
      _80 = frac(_77);
      _88 = frac(sin(dot(float2(53.0f, _78), float2(127.1f, 311.7f))) * 437.545f);
      _97 = (((((_80 * _80) * (3.0f - (_80 * 2.0f))) * (frac(sin(dot(float2(53.0f, (_78 + 1.0f)), float2(127.1f, 311.7f))) * 437.545f) - _88)) + _88) * 3.17f) + _77;
      _98 = floor(_97);
      _100 = frac(_97);
      _108 = frac(sin(dot(float2(97.0f, _98), float2(127.1f, 311.7f))) * 437.545f);
      _119 = TEXCOORD.x + -0.5f;
      _120 = TEXCOORD.y + -0.5f;
      _127 = saturate((sqrt((_120 * _120) + (_119 * _119)) + -0.075f) * 2.0f);  // [sem: expr_sat]
      _134 = (((_127 * _127) * saturate(((_108 + -0.3f) + (((_100 * _100) * (3.0f - (_100 * 2.0f))) * (frac(sin(dot(float2(97.0f, (_98 + 1.0f)), float2(127.1f, 311.7f))) * 437.545f) - _108))) * 1.4285715f)) * (3.0f - (_127 * 2.0f)));
    } else {
      _134 = 0.0f;
    }
    [branch]
    if (!(!(_47 >= 0.001f))) {
      _137 = WaveReadLaneFirst(_17);
      // [sem: bindlessParameters_PostProcessFlashback_load]
      _144 = BindlessParameters_PostProcessFlashback[((int)((uint)((uint)(select(((uint)_137 < (uint)170000), _137, 0))) + (uint)(0)))].BindlessParameters_PostProcessFlashback._vignetteShape;
      _145 = WaveReadLaneFirst(_144);  // [sem: bindlessParameters_PostProcessFlashback_load_derived]
      _147 = WaveReadLaneFirst(_17);
      // [sem: bindlessParameters_PostProcessFlashback_load]
      _154 = BindlessParameters_PostProcessFlashback[((int)((uint)((uint)(select(((uint)_147 < (uint)170000), _147, 0))) + (uint)(0)))].BindlessParameters_PostProcessFlashback._vignetteWidth;
      _155 = WaveReadLaneFirst(_154);  // [sem: bindlessParameters_PostProcessFlashback_load_derived]
      _165 = (5.0f - ((_155 + 4.0f) * _27)) * 0.5f;
      _168 = max((abs(TEXCOORD.x + -0.5f) - _165), 0.0f);
      _169 = max((abs((TEXCOORD.y + -0.5f) / max(0.0001f, (_145 * 3.1415927f))) - _165), 0.0f);
      _177 = saturate(sqrt((_169 * _169) + (_168 * _168)) * 0.5f);  // [sem: expr_sat]
    } else {
      _177 = 0.0f;  // [sem: expr_sat]
    }
    [branch]
    if (!(!(_57 >= 0.0001f))) {
      _181 = _exposure0.x;
      _187 = saturate(1.0f / max(0.001f, abs(_181)));  // [sem: expr_sat]
      _194 = -0.25f - (_187 * 0.25f);
      _197 = max((abs(TEXCOORD.x + -0.5f) - _194), 0.0f);
      _198 = max((abs((TEXCOORD.y + -0.5f) * 1.5303359f) - _194), 0.0f);
      _204 = saturate(sqrt((_198 * _198) + (_197 * _197)) / ((_187 * 0.70000005f) + 1.3f));  // [sem: expr_sat]
      _207 = _134;
      _208 = _177;
      _209 = (_204 * _204);
    } else {
      _207 = _134;
      _208 = _177;
      _209 = 0.0f;
    }
  } else {
    _207 = 0.0f;
    _208 = 0.0f;
    _209 = 0.0f;
  }
  _210 = (uint)(SV_Position.y);
  _212 = _etcParams.y;
  if (_212 == 1.0f) {
    _223 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _210, 0)))).x) & 127)))) + 0.5f);
  } else {
    _223 = 1.0f;
  }
  _225 = _localToneMappingParams.w;
  _226 = (_225 > 0.0f);
  if (_226) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_207, _208, _209));
    _486 = _rndx_tonemapped_color.x;
    _487 = _rndx_tonemapped_color.y;
    _488 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _489 = _etcParams.z;
    if (_489 == 0.0f) {
      _492 = _etcParams.w;
      _494 = 1.0f - abs(_492);
      _498 = saturate(_492);  // [sem: _492_sat]
      _499 = (_494 * _486) + _498;
      _500 = (_494 * _487) + _498;
      _501 = (_494 * _488) + _498;
      _503 = _colorGradingParams.w;
      if (_503 > 0.0f) {
        _506 = saturate(_503);  // [sem: _503_sat]
        _523 = (((max(0.0f, (1.0f - _499)) - _499) * _506) + _499);
        _524 = (((max(0.0f, (1.0f - _500)) - _500) * _506) + _500);
        _525 = (((max(0.0f, (1.0f - _501)) - _501) * _506) + _501);
      } else {
        _523 = _499;
        _524 = _500;
        _525 = _501;
      }
      _526 = _userImageAdjust.x;
      _527 = _userImageAdjust.y;
      _531 = _527 + 1.0f;
      _535 = _526 + 0.5f;
      _536 = ((_523 + -0.5f) * _531) + _535;
      _537 = ((_524 + -0.5f) * _531) + _535;
      _538 = ((_525 + -0.5f) * _531) + _535;
      _540 = _colorBlind0.x;
      _541 = _colorBlind0.y;
      _542 = _colorBlind0.z;
      _544 = _colorBlind1.x;
      _545 = _colorBlind1.y;
      _546 = _colorBlind1.z;
      _548 = _colorBlind2.x;
      _549 = _colorBlind2.y;
      _550 = _colorBlind2.z;
      _563 = _userImageAdjust.w;
      _568 = 2.2f / ((min(max(_563, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _579 = exp2(log2(saturate(mad(_542, _538, mad(_541, _537, (_540 * _536))))) * _568);
      _580 = exp2(log2(saturate(mad(_546, _538, mad(_545, _537, (_544 * _536))))) * _568);
      _581 = exp2(log2(saturate(mad(_550, _538, mad(_549, _537, (_548 * _536))))) * _568);
    } else {
      _579 = _486;
      _580 = _487;
      _581 = _488;
    }
  } else {
    _579 = _207;
    _580 = _208;
    _581 = _209;
  }
  if (_212 > 1.0f) {
    _590 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _591 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_212 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _595 = saturate(1.0f - (dot(float2(_590, _591), float2(_590, _591)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _600 = (_595 * _579);
    _601 = (_595 * _580);
    _602 = (_595 * _581);
  } else {
    _600 = _579;
    _601 = _580;
    _602 = _581;
  }
  _603 = _etcParams.z;
  if (and(_226, (_603 > 0.0f))) {
    _632 = select((_600 <= 0.0031308f), (_600 * 12.92f), (((pow(_600, 0.41666666f)) * 1.055f) + -0.055f));
    _633 = select((_601 <= 0.0031308f), (_601 * 12.92f), (((pow(_601, 0.41666666f)) * 1.055f) + -0.055f));
    _634 = select((_602 <= 0.0031308f), (_602 * 12.92f), (((pow(_602, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _632 = _600;
    _633 = _601;
    _634 = _602;
  }
  if (!(!(_212 >= 1.0f))) {
    _638 = _viewDir.w;
    _639 = (float)((uint)((uint)(_210)));
    if (!(_639 < _638)) {
      _643 = _screenSizeAndInvSize.y;
      if (!(_639 >= (_643 - _638))) {
        _648 = _632;
        _649 = _633;
        _650 = _634;
      } else {
        _648 = 0.0f;
        _649 = 0.0f;
        _650 = 0.0f;
      }
    } else {
      _648 = 0.0f;
      _649 = 0.0f;
      _650 = 0.0f;
    }
  } else {
    _648 = _632;
    _649 = _633;
    _650 = _634;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_648, _649, _650), _sunDirection.y, _moonDirection.y);
    _648 = _rndx_final_color.x;
    _649 = _rndx_final_color.y;
    _650 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _648;
  SV_Target.y = _649;
  SV_Target.z = _650;
  SV_Target.w = _223;
  return SV_Target;
}
