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
  float _133;
  float _134;
  float _135;
  float _157;
  float _158;
  float _159;
  uint _166;
  float _180;
  float _385;
  float _386;
  float _387;
  float _480;
  float _481;
  float _482;
  float _536;
  float _537;
  float _538;
  float _555;
  float _556;
  float _557;
  float _587;
  float _588;
  float _589;
  float _603;
  float _604;
  float _605;
  bool _183;
  float _189;
  float _238;
  float _239;
  float _240;
  float _242;
  float _249;
  float _250;
  float _251;
  float _270;
  float _271;
  float _272;
  float _273;
  float _274;
  float _275;
  float _276;
  float _277;
  float _278;
  float _324;
  float _325;
  float _326;
  float _327;
  float _328;
  float _329;
  float _330;
  float _347;
  float _348;
  float _349;
  float _350;
  float _356;
  float _359;
  float _366;
  float _367;
  float _368;
  float _397;
  float _422;
  float _423;
  float _424;
  float _443;
  float _444;
  float _445;
  float _451;
  float _455;
  float _456;
  float _457;
  float _458;
  float _463;
  float _488;
  float _492;
  float _493;
  float _494;
  float _495;
  float _525;
  float _545;
  float _546;
  float _550;
  float _594;
  float _615;
  float _616;
  float _617;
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
  _133 = (pow(_123.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _134 = (pow(_123.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _135 = (pow(_123.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _157 = exp2(log2(max(0.0f, (_133 + -0.8359375f)) / (18.851562f - (_133 * 18.6875f))) * 6.277395f);
  _158 = exp2(log2(max(0.0f, (_134 + -0.8359375f)) / (18.851562f - (_134 * 18.6875f))) * 6.277395f);
  _159 = exp2(log2(max(0.0f, (_135 + -0.8359375f)) / (18.851562f - (_135 * 18.6875f))) * 6.277395f);
  _166 = (uint)(SV_Position.y);
  if (_etcParams.y == 1.0f) {
    // [sem: expr_sat]
    _180 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _166, 0)))).x) & 127)))) + 0.5f);
  } else {
    _180 = saturate((_62 + _60) + _94);  // [sem: expr_sat]
  }
  _183 = (_localToneMappingParams.w > 0.0f);
  if (_183) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_157, _158, _159));
    _443 = _rndx_tonemapped_color.x;
    _444 = _rndx_tonemapped_color.y;
    _445 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    if (_etcParams.z == 0.0f) {
      _451 = 1.0f - abs(_etcParams.w);
      _455 = saturate(_etcParams.w);  // [sem: expr_sat]
      _456 = (_451 * _443) + _455;
      _457 = (_451 * _444) + _455;
      _458 = (_451 * _445) + _455;
      if (_colorGradingParams.w > 0.0f) {
        _463 = saturate(_colorGradingParams.w);  // [sem: expr_sat]
        _480 = (((max(0.0f, (1.0f - _456)) - _456) * _463) + _456);
        _481 = (((max(0.0f, (1.0f - _457)) - _457) * _463) + _457);
        _482 = (((max(0.0f, (1.0f - _458)) - _458) * _463) + _458);
      } else {
        _480 = _456;
        _481 = _457;
        _482 = _458;
      }
      _488 = _userImageAdjust.y + 1.0f;
      _492 = _userImageAdjust.x + 0.5f;
      _493 = ((_480 + -0.5f) * _488) + _492;
      _494 = ((_481 + -0.5f) * _488) + _492;
      _495 = ((_482 + -0.5f) * _488) + _492;
      _525 = 2.2f / ((min(max(_userImageAdjust.w, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _536 = exp2(log2(saturate(mad(_colorBlind0.z, _495, mad(_colorBlind0.y, _494, (_colorBlind0.x * _493))))) * _525);
      _537 = exp2(log2(saturate(mad(_colorBlind1.z, _495, mad(_colorBlind1.y, _494, (_colorBlind1.x * _493))))) * _525);
      _538 = exp2(log2(saturate(mad(_colorBlind2.z, _495, mad(_colorBlind2.y, _494, (_colorBlind2.x * _493))))) * _525);
    } else {
      _536 = _443;
      _537 = _444;
      _538 = _445;
    }
  } else {
    _536 = (_157 * 10000.0f);
    _537 = (_158 * 10000.0f);
    _538 = (_159 * 10000.0f);
  }
  if (_etcParams.y > 1.0f) {
    _545 = abs(_63 + -1.0f);
    _546 = abs(_65 + -1.0f);
    _550 = saturate(1.0f - (dot(float2(_545, _546), float2(_545, _546)) * saturate(_etcParams.y + -1.0f)));  // [sem: expr_sat]
    _555 = (_550 * _536);
    _556 = (_550 * _537);
    _557 = (_550 * _538);
  } else {
    _555 = _536;
    _556 = _537;
    _557 = _538;
  }
  if (_183 && (_etcParams.z > 0.0f)) {
    _587 = select((_555 <= 0.0031308f), (_555 * 12.92f), (((pow(_555, 0.41666666f)) * 1.055f) + -0.055f));
    _588 = select((_556 <= 0.0031308f), (_556 * 12.92f), (((pow(_556, 0.41666666f)) * 1.055f) + -0.055f));
    _589 = select((_557 <= 0.0031308f), (_557 * 12.92f), (((pow(_557, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _587 = _555;
    _588 = _556;
    _589 = _557;
  }
  if (!(!(_etcParams.y >= 1.0f))) {
    _594 = (float)((uint)((uint)(_166)));
    if (!(_594 < _viewDir.w)) {
      if (!(_594 >= (_screenSizeAndInvSize.y - _viewDir.w))) {
        _603 = _587;
        _604 = _588;
        _605 = _589;
      } else {
        _603 = 0.0f;
        _604 = 0.0f;
        _605 = 0.0f;
      }
    } else {
      _603 = 0.0f;
      _604 = 0.0f;
      _605 = 0.0f;
    }
  } else {
    _603 = _587;
    _604 = _588;
    _605 = _589;
  }
  _615 = exp2(log2(_603 * 0.0001f) * 0.15930176f);
  _616 = exp2(log2(_604 * 0.0001f) * 0.15930176f);
  _617 = exp2(log2(_605 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_615 * 18.6875f) + 1.0f)) * ((_615 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_616 * 18.6875f) + 1.0f)) * ((_616 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_617 * 18.6875f) + 1.0f)) * ((_617 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _180;
  return SV_Target;
}
