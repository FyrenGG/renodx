struct PostProcessZoneStruct {
  float3 _mainPosition;
  float _radius;
  float _ratio;
  float _progress;
  float _edgeSmoothness;
  float _edgeWidth;
  uint _maskColor;
  uint _noiseTex;
};


Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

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

struct BindlessParameters_PostProcessZone {
  PostProcessZoneStruct BindlessParameters_PostProcessZone;
};

typedef BindlessParameters_PostProcessZone BindlessParameters_PostProcessZone_t;
ConstantBuffer<BindlessParameters_PostProcessZone_t> BindlessParameters_PostProcessZone[] : register(b0, space100);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

float4 main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) : SV_Target {
  float4 SV_Target;
  int _16;
  float4 _19;
  float _25;
  float _26;
  float _27;
  float _28;
  float _30;
  float _31;
  float _32;
  float _33;
  float _35;
  float _36;
  float _37;
  float _38;
  float _40;
  float _41;
  float _42;
  float _43;
  float _45;
  float _46;
  float _47;
  float _48;
  float _64;
  int _68;
  float _75;
  float _76;
  float _77;
  float _78;
  float _79;
  float _80;
  float _81;
  float _83;
  float _84;
  int _87;
  float _94;
  float _95;
  int _96;
  float _103;
  float _104;
  int _107;
  float _114;
  float _115;
  int _123;
  float _130;
  float _131;
  float _160;
  float _364;
  float _365;
  float _366;
  float _459;
  float _460;
  float _461;
  float _515;
  float _516;
  float _517;
  float _533;
  float _534;
  float _535;
  float _565;
  float _566;
  float _567;
  float _581;
  float _582;
  float _583;
  float _143;
  float _144;
  float _145;
  float _146;
  uint _147;
  float _149;
  float _162;
  bool _163;
  float _166;
  float _168;
  float _169;
  float _192;
  float _193;
  float _194;
  float _196;
  float _197;
  float _198;
  float _200;
  float _201;
  float _202;
  float _218;
  float _219;
  float _220;
  float _221;
  float _222;
  float _229;
  float _230;
  float _231;
  float _250;
  float _251;
  float _252;
  float _253;
  float _254;
  float _255;
  float _256;
  float _257;
  float _258;
  float _304;
  float _305;
  float _306;
  float _307;
  float _308;
  float _309;
  float _310;
  float _312;
  int _314;
  float _317;
  float _326;
  float _327;
  float _328;
  float _329;
  float _335;
  float _338;
  float _345;
  float _346;
  float _347;
  float _376;
  float _401;
  float _402;
  float _403;
  float _422;
  float _423;
  float _424;
  float _425;
  float _428;
  float _430;
  float _434;
  float _435;
  float _436;
  float _437;
  float _439;
  float _442;
  float _462;
  float _463;
  float _467;
  float _471;
  float _472;
  float _473;
  float _474;
  float _476;
  float _477;
  float _478;
  float _480;
  float _481;
  float _482;
  float _484;
  float _485;
  float _486;
  float _499;
  float _504;
  float _523;
  float _524;
  float _528;
  float _536;
  float _571;
  float _572;
  float _576;
  _16 = _materialIndex;
  _19 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _25 = (TEXCOORD.x * 2.0f) + -1.0f;
  _26 = TEXCOORD.y * 2.0f;
  _27 = 1.0f - _26;
  _28 = max(1e-07f, ((__3__36__0__0__g_depth.Sample(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, TEXCOORD.y))).x));
  _30 = _invViewProj[0].x;
  _31 = _invViewProj[1].x;
  _32 = _invViewProj[2].x;
  _33 = _invViewProj[3].x;
  _35 = _invViewProj[0].y;
  _36 = _invViewProj[1].y;
  _37 = _invViewProj[2].y;
  _38 = _invViewProj[3].y;
  _40 = _invViewProj[0].z;
  _41 = _invViewProj[1].z;
  _42 = _invViewProj[2].z;
  _43 = _invViewProj[3].z;
  _45 = _invViewProj[0].w;
  _46 = _invViewProj[1].w;
  _47 = _invViewProj[2].w;
  _48 = _invViewProj[3].w;
  _64 = mad(_43, _28, mad(_38, _27, (_33 * _25))) + _48;
  _68 = WaveReadLaneFirst(_16);
  // [sem: bindlessParameters_PostProcessZone_load]
  _75 = BindlessParameters_PostProcessZone[((int)((uint)((uint)(select(((uint)_68 < (uint)170000), _68, 0))) + (uint)(0)))].BindlessParameters_PostProcessZone._mainPosition.x;
  // [sem: bindlessParameters_PostProcessZone_load]
  _76 = BindlessParameters_PostProcessZone[((int)((uint)((uint)(select(((uint)_68 < (uint)170000), _68, 0))) + (uint)(0)))].BindlessParameters_PostProcessZone._mainPosition.y;
  // [sem: bindlessParameters_PostProcessZone_load]
  _77 = BindlessParameters_PostProcessZone[((int)((uint)((uint)(select(((uint)_68 < (uint)170000), _68, 0))) + (uint)(0)))].BindlessParameters_PostProcessZone._mainPosition.z;
  _78 = WaveReadLaneFirst(_75);  // [sem: bindlessParameters_PostProcessZone_load_derived]
  _79 = WaveReadLaneFirst(_76);  // [sem: bindlessParameters_PostProcessZone_load_derived]
  _80 = WaveReadLaneFirst(_77);  // [sem: bindlessParameters_PostProcessZone_load_derived]
  _81 = _78 - ((mad(_40, _28, mad(_35, _27, (_30 * _25))) + _45) / _64);
  _83 = _80 - ((mad(_42, _28, mad(_37, _27, (_32 * _25))) + _47) / _64);
  _84 = (_79 - ((mad(_41, _28, mad(_36, _27, (_31 * _25))) + _46) / _64)) + 1.6f;
  _87 = WaveReadLaneFirst(_16);
  // [sem: bindlessParameters_PostProcessZone_load]
  _94 = BindlessParameters_PostProcessZone[((int)((uint)((uint)(select(((uint)_87 < (uint)170000), _87, 0))) + (uint)(0)))].BindlessParameters_PostProcessZone._radius;
  _95 = WaveReadLaneFirst(_94);  // [sem: bindlessParameters_PostProcessZone_load_derived]
  _96 = WaveReadLaneFirst(_16);
  // [sem: bindlessParameters_PostProcessZone_load]
  _103 = BindlessParameters_PostProcessZone[((int)((uint)((uint)(select(((uint)_96 < (uint)170000), _96, 0))) + (uint)(0)))].BindlessParameters_PostProcessZone._progress;
  _104 = WaveReadLaneFirst(_103);  // [sem: bindlessParameters_PostProcessZone_load_derived]
  _107 = WaveReadLaneFirst(_16);
  // [sem: bindlessParameters_PostProcessZone_load]
  _114 = BindlessParameters_PostProcessZone[((int)((uint)((uint)(select(((uint)_107 < (uint)170000), _107, 0))) + (uint)(0)))].BindlessParameters_PostProcessZone._edgeSmoothness;
  _115 = WaveReadLaneFirst(_114);  // [sem: bindlessParameters_PostProcessZone_load_derived]
  _123 = WaveReadLaneFirst(_16);
  // [sem: bindlessParameters_PostProcessZone_load]
  _130 = BindlessParameters_PostProcessZone[((int)((uint)((uint)(select(((uint)_123 < (uint)170000), _123, 0))) + (uint)(0)))].BindlessParameters_PostProcessZone._ratio;
  _131 = WaveReadLaneFirst(_130);  // [sem: bindlessParameters_PostProcessZone_load_derived]
  // [sem: expr_sat]
  _143 = saturate((_131 * (min(max((1.0f - saturate(exp2(log2(sqrt(dot(float3(_81, _84, _83), float3(_81, _84, _83))) - (_104 * _95)) * _115))), 0.0f), 1.0f) + -1.0f)) + 1.0f);
  _144 = _143 * _19.x;
  _145 = _143 * _19.y;
  _146 = _143 * _19.z;
  _147 = (uint)(SV_Position.y);
  _149 = _etcParams.y;
  if (_149 == 1.0f) {
    _160 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _147, 0)))).x) & 127)))) + 0.5f);
  } else {
    _160 = 1.0f;
  }
  _162 = _localToneMappingParams.w;
  _163 = (_162 > 0.0f);
  if (_163) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_144, _145, _146));
    _422 = _rndx_tonemapped_color.x;
    _423 = _rndx_tonemapped_color.y;
    _424 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _425 = _etcParams.z;
    if (_425 == 0.0f) {
      _428 = _etcParams.w;
      _430 = 1.0f - abs(_428);
      _434 = saturate(_428);  // [sem: _428_sat]
      _435 = (_430 * _422) + _434;
      _436 = (_430 * _423) + _434;
      _437 = (_430 * _424) + _434;
      _439 = _colorGradingParams.w;
      if (_439 > 0.0f) {
        _442 = saturate(_439);  // [sem: _439_sat]
        _459 = (((max(0.0f, (1.0f - _435)) - _435) * _442) + _435);
        _460 = (((max(0.0f, (1.0f - _436)) - _436) * _442) + _436);
        _461 = (((max(0.0f, (1.0f - _437)) - _437) * _442) + _437);
      } else {
        _459 = _435;
        _460 = _436;
        _461 = _437;
      }
      _462 = _userImageAdjust.x;
      _463 = _userImageAdjust.y;
      _467 = _463 + 1.0f;
      _471 = _462 + 0.5f;
      _472 = ((_459 + -0.5f) * _467) + _471;
      _473 = ((_460 + -0.5f) * _467) + _471;
      _474 = ((_461 + -0.5f) * _467) + _471;
      _476 = _colorBlind0.x;
      _477 = _colorBlind0.y;
      _478 = _colorBlind0.z;
      _480 = _colorBlind1.x;
      _481 = _colorBlind1.y;
      _482 = _colorBlind1.z;
      _484 = _colorBlind2.x;
      _485 = _colorBlind2.y;
      _486 = _colorBlind2.z;
      _499 = _userImageAdjust.w;
      _504 = 2.2f / ((min(max(_499, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _515 = exp2(log2(saturate(mad(_478, _474, mad(_477, _473, (_476 * _472))))) * _504);
      _516 = exp2(log2(saturate(mad(_482, _474, mad(_481, _473, (_480 * _472))))) * _504);
      _517 = exp2(log2(saturate(mad(_486, _474, mad(_485, _473, (_484 * _472))))) * _504);
    } else {
      _515 = _422;
      _516 = _423;
      _517 = _424;
    }
  } else {
    _515 = _144;
    _516 = _145;
    _517 = _146;
  }
  if (_149 > 1.0f) {
    _523 = abs(_25);
    _524 = abs(_26 + -1.0f);
    // RenoDX: >>> [Patch: PostProcessMaterialVignette] [Version: 1.13.00]
    // Description: When this SDR PostProcessMaterial permutation is the visible final output (_etcParams.z == 0, the display target's sRGB view encodes in hardware), scale the shader's native vignette strength by the RenoDX Vignette setting so vignette intensity matches the standalone-final arrangement instead of snapping to full native strength while the effect draws. Intermediate draws (_etcParams.z > 0) keep the native strength.
    float _rndx_vignette_strength = saturate(_149 + -1.0f);
    if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && !(_etcParams.z > 0.0f)) {
      _rndx_vignette_strength *= CUSTOM_VIGNETTE;
    }
    _528 = saturate(1.0f - (dot(float2(_523, _524), float2(_523, _524)) * _rndx_vignette_strength));  // [sem: expr_sat]
    // RenoDX: <<< [Patch: PostProcessMaterialVignette]
    _533 = (_528 * _515);
    _534 = (_528 * _516);
    _535 = (_528 * _517);
  } else {
    _533 = _515;
    _534 = _516;
    _535 = _517;
  }
  _536 = _etcParams.z;
  if (and(_163, (_536 > 0.0f))) {
    _565 = select((_533 <= 0.0031308f), (_533 * 12.92f), (((pow(_533, 0.41666666f)) * 1.055f) + -0.055f));
    _566 = select((_534 <= 0.0031308f), (_534 * 12.92f), (((pow(_534, 0.41666666f)) * 1.055f) + -0.055f));
    _567 = select((_535 <= 0.0031308f), (_535 * 12.92f), (((pow(_535, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _565 = _533;
    _566 = _534;
    _567 = _535;
  }
  if (!(!(_149 >= 1.0f))) {
    _571 = _viewDir.w;
    _572 = (float)((uint)((uint)(_147)));
    if (!(_572 < _571)) {
      _576 = _screenSizeAndInvSize.y;
      if (!(_572 >= (_576 - _571))) {
        _581 = _565;
        _582 = _566;
        _583 = _567;
      } else {
        _581 = 0.0f;
        _582 = 0.0f;
        _583 = 0.0f;
      }
    } else {
      _581 = 0.0f;
      _582 = 0.0f;
      _583 = 0.0f;
    }
  } else {
    _581 = _565;
    _582 = _566;
    _583 = _567;
  }
  // RenoDX: >>> [Patch: PostProcessMaterialFinalizeSDR] [Version: 2.05.00]
  // Description: For SDR output, this PostProcessMaterial permutation can be the visible final output while its effect draws: it writes the display target directly when its tonemap branch runs (_localToneMappingParams.w > 0) with _etcParams.z == 0, the condition of the vanilla final-output suite above, and no standalone SDR final pass draws after it. Without this block, the RenoDX white point/color-temperature adjustment, Purkinje night handling, and SDR gamma finalization are skipped for the duration of the effect and return when it stops drawing. Applies FinalizeSDR to the post-letterbox color in the same pipeline position where the standalone SDR final pass finalizes. Draws with the tonemap branch off pass scene-linear HDR color on to a later pass that tonemaps it, so they are left alone: FinalizeSDR there would run the Purkinje and black crush steps twice, and with a White Point other than 6500K its black crush gamma turns the channels that the white point shift pushes below zero into NaN, which the later passes spread into black blocks.
  if (CUSTOM_BASIC_POSTPROCESS_FINAL == 1.f && _localToneMappingParams.w > 0.0f && !(_etcParams.z > 0.0f)) {
    float3 _rndx_final_color = FinalizeSDR(float3(_581, _582, _583), _sunDirection.y, _moonDirection.y);
    _581 = _rndx_final_color.x;
    _582 = _rndx_final_color.y;
    _583 = _rndx_final_color.z;
  }
  // RenoDX: <<< [Patch: PostProcessMaterialFinalizeSDR]
  SV_Target.x = _581;
  SV_Target.y = _582;
  SV_Target.z = _583;
  SV_Target.w = _160;
  return SV_Target;
}
