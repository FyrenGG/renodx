struct PostProcessAfterImageStruct {
  float _afterImageRatio;
  float _afterImageVerticalBlur;
  uint _afterImageColor;
  uint _afterImageNoiseTex;
};


Texture2D<float4> __3__36__0__0__g_postProcessSizeColor : register(t34, space36);

Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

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
  float _33;
  float _34;
  float _35;
  float _60;
  float _61;
  float _62;
  int _63;
  float _70;
  float _71;
  float _175;
  float _176;
  float _177;
  float _191;
  float _396;
  float _397;
  float _398;
  float _491;
  float _492;
  float _493;
  float _547;
  float _548;
  float _549;
  float _568;
  float _569;
  float _570;
  float _600;
  float _601;
  float _602;
  float _616;
  float _617;
  float _618;
  float4 _77;
  float _88;
  float _89;
  float _90;
  int _118;
  int _125;
  int _126;
  float _129;
  float _132;
  float _134;
  uint _178;
  float _180;
  float _193;
  bool _194;
  float _197;
  float _199;
  float _200;
  float _223;
  float _224;
  float _225;
  float _227;
  float _228;
  float _229;
  float _231;
  float _232;
  float _233;
  float _249;
  float _250;
  float _251;
  float _252;
  float _253;
  float _260;
  float _261;
  float _262;
  float _281;
  float _282;
  float _283;
  float _284;
  float _285;
  float _286;
  float _287;
  float _288;
  float _289;
  float _335;
  float _336;
  float _337;
  float _338;
  float _339;
  float _340;
  float _341;
  float _343;
  int _345;
  float _349;
  float _358;
  float _359;
  float _360;
  float _361;
  float _367;
  float _370;
  float _377;
  float _378;
  float _379;
  float _408;
  float _433;
  float _434;
  float _435;
  float _454;
  float _455;
  float _456;
  float _457;
  float _460;
  float _462;
  float _466;
  float _467;
  float _468;
  float _469;
  float _471;
  float _474;
  float _494;
  float _495;
  float _499;
  float _503;
  float _504;
  float _505;
  float _506;
  float _508;
  float _509;
  float _510;
  float _512;
  float _513;
  float _514;
  float _516;
  float _517;
  float _518;
  float _531;
  float _536;
  float _558;
  float _559;
  float _563;
  float _571;
  float _606;
  float _607;
  float _611;
  float _628;
  float _629;
  float _630;
  _20 = _materialIndex;
  _23 = __3__36__0__0__g_sceneColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));  // [sem: _3__36__0__0__g_sceneColor_sample]
  _33 = (pow(_23.x, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _34 = (pow(_23.y, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _35 = (pow(_23.z, 0.012683313f));  // [sem: _3__36__0__0__g_sceneColor_sample_derived]
  _60 = exp2(log2(max(0.0f, (_33 + -0.8359375f)) / (18.851562f - (_33 * 18.6875f))) * 6.277395f) * 10000.0f;
  _61 = exp2(log2(max(0.0f, (_34 + -0.8359375f)) / (18.851562f - (_34 * 18.6875f))) * 6.277395f) * 10000.0f;
  _62 = exp2(log2(max(0.0f, (_35 + -0.8359375f)) / (18.851562f - (_35 * 18.6875f))) * 6.277395f) * 10000.0f;
  _63 = WaveReadLaneFirst(_20);
  // [sem: bindlessParameters_PostProcessAfterImage_load]
  _70 = BindlessParameters_PostProcessAfterImage[((int)((uint)((uint)(select(((uint)_63 < (uint)170000), _63, 0))) + (uint)(0)))].BindlessParameters_PostProcessAfterImage._afterImageRatio;
  _71 = WaveReadLaneFirst(_70);  // [sem: bindlessParameters_PostProcessAfterImage_load_derived]
  [branch]
  if (!(saturate(_71) < 0.0001f)) {
    // [sem: _3__36__0__0__g_postProcessSizeColor_sample]
    _77 = __3__36__0__0__g_postProcessSizeColor.Sample(__0__4__0__0__g_staticBilinearClamp, float2(TEXCOORD.x, TEXCOORD.y));
    _88 = (pow(_77.x, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _89 = (pow(_77.y, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _90 = (pow(_77.z, 0.012683313f));  // [sem: _3__36__0__0__g_postProcessSizeColor_sample_derived]
    _118 = WaveReadLaneFirst(_20);
    // [sem: bindlessParameters_PostProcessAfterImage_load]
    _125 = BindlessParameters_PostProcessAfterImage[((int)((uint)((uint)(select(((uint)_118 < (uint)170000), _118, 0))) + (uint)(0)))].BindlessParameters_PostProcessAfterImage._afterImageColor;
    _126 = WaveReadLaneFirst(_125);  // [sem: bindlessParameters_PostProcessAfterImage_load_derived]
    _129 = (float)((uint)((uint)(((uint)((uint)(_126)) >> 16) & 255)));
    _132 = (float)((uint)((uint)(((uint)((uint)(_126)) >> 8) & 255)));
    _134 = (float)((uint)((uint)(_126 & 255)));
    _175 = (((((exp2(log2(max(0.0f, (_88 + -0.8359375f)) / (18.851562f - (_88 * 18.6875f))) * 6.277395f) * 10000.0f) * select(((_129 * 0.003921569f) < 0.04045f), (_129 * 0.000303527f), exp2(log2((_129 * 0.003717127f) + 0.052132703f) * 2.4f))) - _60) * _77.w) + _60);
    _176 = (((((exp2(log2(max(0.0f, (_89 + -0.8359375f)) / (18.851562f - (_89 * 18.6875f))) * 6.277395f) * 10000.0f) * select(((_132 * 0.003921569f) < 0.04045f), (_132 * 0.000303527f), exp2(log2((_132 * 0.003717127f) + 0.052132703f) * 2.4f))) - _61) * _77.w) + _61);
    _177 = (((((exp2(log2(max(0.0f, (_90 + -0.8359375f)) / (18.851562f - (_90 * 18.6875f))) * 6.277395f) * 10000.0f) * select(((_134 * 0.003921569f) < 0.04045f), (_134 * 0.000303527f), exp2(log2((_134 * 0.003717127f) + 0.052132703f) * 2.4f))) - _62) * _77.w) + _62);
  } else {
    _175 = _60;
    _176 = _61;
    _177 = _62;
  }
  _178 = (uint)(SV_Position.y);
  _180 = _etcParams.y;
  if (_180 == 1.0f) {
    _191 = (((float)((uint)((uint)((((uint2)(__3__36__0__0__g_stencil.Load(int3(((int)((uint)(SV_Position.x))), _178, 0)))).x) & 127)))) + 0.5f);
  } else {
    _191 = 1.0f;
  }
  _193 = _localToneMappingParams.w;
  _194 = (_193 > 0.0f);
  if (_194) {
    // RenoDX: >>> [Patch: PostProcessMaterialTonemapReplace] [Version: 1.13.00]
    // Description: Every PostProcessMaterial permutation statically inlines the full vanilla tonemap pipeline and can own the visible final output while its effect draws: the game skips this shader's manual sRGB encode and writes the display target directly when _etcParams.z == 0. An unreplaced curve renders the whole screen with the vanilla look for the duration of that effect. This block replaces the vanilla slope/offset/power grade, log-space tone curve, night tone adjustment, and output matrix with the shared TonemapReplacer while preserving the vanilla _etcParams.z == 0 final-output suite below (screen fade, fade-to-inverse wash, user brightness/contrast, user gamma, color-blind matrix), which must keep running when this draw is the visible final.
    float3 _rndx_tonemapped_color = TonemapReplacer(float3(_175, _176, _177));
    _454 = _rndx_tonemapped_color.x;
    _455 = _rndx_tonemapped_color.y;
    _456 = _rndx_tonemapped_color.z;
    // RenoDX: <<< [Patch: PostProcessMaterialTonemapReplace]
    _457 = _etcParams.z;
    if (_457 == 0.0f) {
      _460 = _etcParams.w;
      _462 = 1.0f - abs(_460);
      _466 = saturate(_460);  // [sem: _460_sat]
      _467 = (_462 * _454) + _466;
      _468 = (_462 * _455) + _466;
      _469 = (_462 * _456) + _466;
      _471 = _colorGradingParams.w;
      if (_471 > 0.0f) {
        _474 = saturate(_471);  // [sem: _471_sat]
        _491 = (((max(0.0f, (1.0f - _467)) - _467) * _474) + _467);
        _492 = (((max(0.0f, (1.0f - _468)) - _468) * _474) + _468);
        _493 = (((max(0.0f, (1.0f - _469)) - _469) * _474) + _469);
      } else {
        _491 = _467;
        _492 = _468;
        _493 = _469;
      }
      _494 = _userImageAdjust.x;
      _495 = _userImageAdjust.y;
      _499 = _495 + 1.0f;
      _503 = _494 + 0.5f;
      _504 = ((_491 + -0.5f) * _499) + _503;
      _505 = ((_492 + -0.5f) * _499) + _503;
      _506 = ((_493 + -0.5f) * _499) + _503;
      _508 = _colorBlind0.x;
      _509 = _colorBlind0.y;
      _510 = _colorBlind0.z;
      _512 = _colorBlind1.x;
      _513 = _colorBlind1.y;
      _514 = _colorBlind1.z;
      _516 = _colorBlind2.x;
      _517 = _colorBlind2.y;
      _518 = _colorBlind2.z;
      _531 = _userImageAdjust.w;
      _536 = 2.2f / ((min(max(_531, -1.0f), 1.0f) * 0.8f) + 2.2f);
      _547 = exp2(log2(saturate(mad(_510, _506, mad(_509, _505, (_508 * _504))))) * _536);
      _548 = exp2(log2(saturate(mad(_514, _506, mad(_513, _505, (_512 * _504))))) * _536);
      _549 = exp2(log2(saturate(mad(_518, _506, mad(_517, _505, (_516 * _504))))) * _536);
    } else {
      _547 = _454;
      _548 = _455;
      _549 = _456;
    }
  } else {
    _547 = _175;
    _548 = _176;
    _549 = _177;
  }
  if (_180 > 1.0f) {
    _558 = abs((TEXCOORD.x * 2.0f) + -1.0f);
    _559 = abs((TEXCOORD.y * 2.0f) + -1.0f);
    _563 = saturate(1.0f - (dot(float2(_558, _559), float2(_558, _559)) * saturate(_180 + -1.0f)));  // [sem: expr_sat]
    _568 = (_563 * _547);
    _569 = (_563 * _548);
    _570 = (_563 * _549);
  } else {
    _568 = _547;
    _569 = _548;
    _570 = _549;
  }
  _571 = _etcParams.z;
  if (and(_194, (_571 > 0.0f))) {
    _600 = select((_568 <= 0.0031308f), (_568 * 12.92f), (((pow(_568, 0.41666666f)) * 1.055f) + -0.055f));
    _601 = select((_569 <= 0.0031308f), (_569 * 12.92f), (((pow(_569, 0.41666666f)) * 1.055f) + -0.055f));
    _602 = select((_570 <= 0.0031308f), (_570 * 12.92f), (((pow(_570, 0.41666666f)) * 1.055f) + -0.055f));
  } else {
    _600 = _568;
    _601 = _569;
    _602 = _570;
  }
  if (!(!(_180 >= 1.0f))) {
    _606 = _viewDir.w;
    _607 = (float)((uint)((uint)(_178)));
    if (!(_607 < _606)) {
      _611 = _screenSizeAndInvSize.y;
      if (!(_607 >= (_611 - _606))) {
        _616 = _600;
        _617 = _601;
        _618 = _602;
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
  } else {
    _616 = _600;
    _617 = _601;
    _618 = _602;
  }
  _628 = exp2(log2(_616 * 0.0001f) * 0.15930176f);
  _629 = exp2(log2(_617 * 0.0001f) * 0.15930176f);
  _630 = exp2(log2(_618 * 0.0001f) * 0.15930176f);
  SV_Target.x = exp2(log2((1.0f / ((_628 * 18.6875f) + 1.0f)) * ((_628 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.y = exp2(log2((1.0f / ((_629 * 18.6875f) + 1.0f)) * ((_629 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.z = exp2(log2((1.0f / ((_630 * 18.6875f) + 1.0f)) * ((_630 * 18.851562f) + 0.8359375f)) * 78.84375f);
  SV_Target.w = _191;
  return SV_Target;
}
