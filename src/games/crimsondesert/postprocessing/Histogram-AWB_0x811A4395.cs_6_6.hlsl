struct GlareInstanceData {
  float4 _uv;
  float4 _position;
  float4 _luminance;
  float4 _vertexNormal;
};


// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports "../shared.h" for the effective RenoDX option gates and injected constants used below.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
Texture2D<float4> __3__36__0__0__g_sceneColor : register(t17, space36);

Texture2D<float4> __3__36__0__0__g_sceneColorLightingOnlyForAwb : register(t80, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_vertexNormal : register(t65, space36);

Texture2D<float3> __3__36__0__0__g_SpecularGlareSource : register(t18, space36);

RWStructuredBuffer<uint> __3__39__0__1__g_histogramUAV : register(u9, space39);

RWStructuredBuffer<uint> __3__39__0__1__g_histogram2UAV : register(u10, space39);

RWStructuredBuffer<uint> __3__39__0__1__g_histogramRUAV : register(u11, space39);

RWStructuredBuffer<uint> __3__39__0__1__g_histogramGUAV : register(u12, space39);

RWStructuredBuffer<uint> __3__39__0__1__g_histogramBUAV : register(u13, space39);

RWTexture2D<float3> __3__38__0__1__g_glareSourceUAV : register(u23, space38);

RWTexture2D<float3> __3__38__0__1__g_colorAdatationSourceUAV : register(u24, space38);

RWStructuredBuffer<GlareInstanceData> __3__39__0__1__g_glareInstanceUAV : register(u5, space39);

RWByteAddressBuffer __3__39__0__1__g_glareInstanceCounterUAV : register(u1, space39);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b15, space35) {
  float4 _time;
  float4 _timeNoScale;
  uint4 _frameNumber;
  float4 _screenSizeAndInvSize;
  float4 _bufferSizeAndInvSize;
  float4 _hiZUVScaleAndInvScale;
  float4 _resolutionScale;
  float4 _temporalReprojectionParams;
  float4 _viewPos;
  float4 _viewDir;
  column_major float4x4 _viewProj;
  column_major float4x4 _viewProjNoJitter;
  column_major float4x4 _viewProjRelative;
  column_major float4x4 _viewProjRelativeNoJitter;
  column_major float4x4 _invViewProj;
  column_major float4x4 _invViewProjRelative;
  column_major float4x4 _invViewProjRelativeNoJitter;
  column_major float4x4 _viewProjRelativeOrtho;
  float4 _sunDirection;
  float4 _moonDirection;
  float4 _moonRight;
  float4 _moonUp;
  float4 _ssaoRandomDirection[16];
  column_major float4x4 _view;
  column_major float4x4 _viewRelative;
  column_major float4x4 _viewRelativePrev;
  column_major float4x4 _proj;
  column_major float4x4 _projNoJitter;
  float4 _viewPosPrev;
  column_major float4x4 _viewProjNoJitterPrev;
  column_major float4x4 _viewProjRelativePrev;
  column_major float4x4 _viewProjRelativeNoJitterPrev;
  column_major float4x4 _invViewProjPrev;
  column_major float4x4 _invViewProjRelativePrev;
  column_major float4x4 _projToPrevProj;
  column_major float4x4 _projToPrevProjNoTranslation;
  column_major float4x4 _viewProjectionTexScale;
  float4 _temporalAAJitter;
  float4 _temporalAAJitterParams;
  float4 _frustumPlanes[6];
  float4 _frustumPlanesPrev[6];
  float4 _frustumCornerDirs[4];
  float4 _screenPercentage;
  float4 _nearFarProj;
  float4 _renderingOriginPos;
  float4 _renderingOriginPosPrev;
  float4 _lodMaskRenderRate;
  float4 _terrainNormalParams;
  int4 _hiZMapInfo;
  int4 _hiZMapInfoCurrent;
  float4 _treeParams;
  uint4 _clusterSize;
  uint4 _globalLightParams;
  float4 _bevelParams;
  float4 _variableRateShadingParams;
  float4 _cavityParams;
  float4 _customRenderPassSizeInvSize;
  uint4 _impostorParams;
  float4 _clusterDecalSizeAndInvSize;
  uint4 _globalWindParams;
  float4 _windFluidVolumeParams;
  float4 _windFluidTextureParams;
  float4 _raytracingAccelerationStructureOrigin;
  float4 _debugBaseColor;
  float4 _debugNormal;
  float4 _debugMaterial;
  float4 _debugMultiplier;
  half4 _debugBaseColor16;
  half4 _debugNormal16;
  half4 _debugMaterial16;
  half4 _debugMultiplier16;
  float4 _debugCursorWorldPos;
  uint4 _debugRenderToggle01;
  uint4 _debugTreeShapeVariation;
  float4 _positionBasedDynamicsParameter;
  float _effectiveMetallicForVelvet;
  float _debugCharacterSnowRate;
  uint _systemRandomSeed;
  uint _skinnedMeshDebugFlag;
  float4 _viewPosShifted;
  float4 _viewPosShiftedPrev;
  float4 _viewTileRelativePos;
  float4 _viewTileRelativePosPrev;
  int2 _viewTileIndex;
  int2 _viewTileIndexPrev;
  float4 _worldVolume;
  float3 _diffViewPosAccurate;
  uint _isPhotosensitiveMode_isAllolwBlood;
  float _earthRadius;
  float _scaleInTransition;
  uint _sceneVisibilityLayerMask;
  float _sceneConstantDummy;
};

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b30, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__AtmosphereConstantBuffer : register(b25, space35) {
  float _sunLightIntensity : packoffset(c000.x);
  float _sunLightPreset : packoffset(c000.y);
  float _sunSizeAngle : packoffset(c000.z);
  float _sunSizeAngleCosine : packoffset(c000.w);
  float _sunDirY : packoffset(c001.x);
  float _moonLightIntensity : packoffset(c001.y);
  float _moonLightPreset : packoffset(c001.z);
  float _moonSizeAngle : packoffset(c001.w);
  float _moonSizeAngleCosine : packoffset(c002.x);
  float _moonDirY : packoffset(c002.y);
  float _earthAxisTilt : packoffset(c002.z);
  float _latitude : packoffset(c002.w);
  float _atmosphereSeaBaseline : packoffset(c003.x);
  float _atmosphereThickness : packoffset(c003.y);
  float _rayleighScaledHeight : packoffset(c003.z);
  uint _rayleighScatteringColor : packoffset(c003.w);
  float _mieScaledHeight : packoffset(c004.x);
  float _mieAerosolDensity : packoffset(c004.y);
  float _mieAerosolAbsorption : packoffset(c004.z);
  float _miePhaseConst : packoffset(c004.w);
  float _ozoneRatio : packoffset(c005.x);
  float _directionalLightLuminanceScale : packoffset(c005.y);
  float _distanceScale : packoffset(c005.z);
  float _heightFogDensity : packoffset(c005.w);
  float _heightFogBaseline : packoffset(c006.x);
  float _heightFogFalloff : packoffset(c006.y);
  float _heightFogScale : packoffset(c006.z);
  float _cloudBaseDensity : packoffset(c006.w);
  float _cloudBaseContrast : packoffset(c007.x);
  float _cloudBaseScale : packoffset(c007.y);
  float _cloudAlpha : packoffset(c007.z);
  float _cloudScrollMultiplier : packoffset(c007.w);
  float _cloudScatteringCoefficient : packoffset(c008.x);
  float _cloudPhaseConstFront : packoffset(c008.y);
  float _cloudPhaseConstBack : packoffset(c008.z);
  float _cloudAltitude : packoffset(c008.w);
  float _cloudThickness : packoffset(c009.x);
  float _cloudVisibleRange : packoffset(c009.y);
  float _cloudNear : packoffset(c009.z);
  float _cloudFadeRange : packoffset(c009.w);
  float _cloudDetailRatio : packoffset(c010.x);
  float _cloudDetailScale : packoffset(c010.y);
  float _cloudMultiRatio : packoffset(c010.z);
  float _cloudBeerPowderRatio : packoffset(c010.w);
  float _cloudCirrusAltitude : packoffset(c011.x);
  float _cloudCirrusDensity : packoffset(c011.y);
  float _cloudCirrusScale : packoffset(c011.z);
  float _cloudCirrusWeightR : packoffset(c011.w);
  float _cloudCirrusWeightG : packoffset(c012.x);
  float _cloudCirrusWeightB : packoffset(c012.y);
  float _cloudFlow : packoffset(c012.z);
  float _cloudSeed : packoffset(c012.w);
  float4 _volumeFogScatterColor : packoffset(c013.x);
  float4 _mieScatterColor : packoffset(c014.x);
  float _underwaterExtinctionStartDepth : packoffset(c015.x);
  float _underwaterExtinctionEndDepth : packoffset(c015.y);
  float _underwaterLightExtinction : packoffset(c015.z);
  float _inverseExposureBoostMax : packoffset(c015.w);
  float4 _underwatertExtinctionScale : packoffset(c016.x);
  float4 _heightFogNoiseRange_reserved : packoffset(c017.x);
};

cbuffer __3__1__0__0__GlobalPushConstants : register(b0, space1) {
  float4 _textureSizeAndInvSize : packoffset(c000.x);
  float4 _blurParam : packoffset(c001.x);
  float4 _glareParam : packoffset(c002.x);
  float4 _renderParam : packoffset(c003.x);
  float4 _exposureParam : packoffset(c004.x);
  float4 _histogramParam : packoffset(c005.x);
  float4 _whiteBalance : packoffset(c006.x);
  float4 _glareBlurParam : packoffset(c007.x);
  float4 _preFrameViewPosition : packoffset(c008.x);
};

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticBilinearBlackBorder : register(s4, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

groupshared uint _global_0[256];
groupshared uint _global_1[256];
groupshared uint _global_2[256];
groupshared uint _global_3[256];
groupshared uint _global_4[256];
groupshared uint _global_5;
groupshared uint _global_6;
groupshared uint _global_7;

[numthreads(16, 16, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  float _29;
  float _30;
  float _34;
  float _35;
  float _36;
  float _37;
  float _40;
  float _42;
  float4 _45;
  float _50;
  float _51;
  float _52;
  float _53;
  uint2 _57;
  int _59;
  float _61;
  float _62;
  float _63;
  float _64;
  float _66;
  float _67;
  float _68;
  float _69;
  float _71;
  float _72;
  float _73;
  float _74;
  float _76;
  float _77;
  float _78;
  float _79;
  float _95;
  float _96;
  float _97;
  float _98;
  float _100;
  bool _101;
  bool _120;
  bool _123;
  bool _124;
  float _185;
  float _268;
  float _413;
  float _414;
  float _415;
  float _108;
  float _109;
  float _110;
  float _113;
  float4 _128;
  bool _136;
  float _138;
  float _148;
  float _149;
  float _150;
  float _152;
  float _157;
  float _160;
  float _161;
  float _162;
  float _165;
  float _167;
  float _175;
  float _186;
  float _187;
  float4 _189;
  float _194;
  float4 _195;
  float _200;
  float4 _201;
  float4 _205;
  float _214;
  float _216;
  float _218;
  float _220;
  float _223;
  float _254;
  float _255;
  float _256;
  bool _257;
  float _259;
  float _269;
  float _270;
  float _271;
  float _272;
  float _279;
  float _280;
  float _281;
  float _282;
  int _284;
  float _287;
  float _290;
  float _294;
  float _295;
  float _296;
  float3 _311;
  float _315;
  float _316;
  float _330;
  float _331;
  float _332;
  float _333;
  float _339;
  bool _340;
  bool _343;
  float _345;
  float _346;
  float _350;
  float _357;
  float _358;
  float _359;
  float _368;
  float _371;
  float _372;
  float _373;
  float _374;
  float _381;
  float _382;
  float _383;
  int _385;
  float _391;
  float _392;
  float _393;
  float _394;
  float _405;
  float _406;
  float _408;
  uint _425;
  uint _427;
  uint _429;
  float _434;
  float _438;
  float _440;
  float _441;
  bool _445;
  float _449;
  float4 _452;
  bool _454;
  bool _455;
  int _458;
  float _460;
  float _461;
  uint _476;
  uint _478;
  bool _481;
  int _483;
  float _494;
  float _495;
  uint _515;
  uint _517;
  uint _519;
  int _523;
  int _526;
  int _531;
  int _535;
  int _539;
  float _543;
  int _566;
  float _570;
  float _571;
  float _572;
  float _573;
  float _575;
  float _576;
  float _577;
  float _578;
  float _580;
  float _581;
  float _582;
  float _583;
  float _585;
  float _586;
  float _587;
  float _588;
  float _604;
  _global_5 = 0;
  _global_6 = 0;
  _global_7 = 0;
  GroupMemoryBarrierWithGroupSync();
  _29 = (float)((uint)(SV_DispatchThreadID.x));
  _30 = (float)((uint)(SV_DispatchThreadID.y));
  _34 = _textureSizeAndInvSize.z;
  _35 = _textureSizeAndInvSize.w;
  _36 = _34 * (_29 + 0.5f);
  _37 = _35 * (_30 + 0.5f);
  _40 = (_36 * 2.0f) + -1.0f;
  _42 = -0.0f - ((_37 * 2.0f) + -1.0f);
  _45 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_36, _37), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _50 = _bufferSizeAndInvSize.x;
  _51 = _bufferSizeAndInvSize.y;
  _52 = _50 * _36;
  _53 = _51 * _37;
  _57 = __3__36__0__0__g_stencil.Load(int3(((int)(_52)), ((int)(_53)), 0));  // [sem: _3__36__0__0__g_stencil_load]
  _59 = _57.x & 127;  // [sem: _3__36__0__0__g_stencil_load_derived]
  _61 = _invViewProjRelative[0].x;
  _62 = _invViewProjRelative[1].x;
  _63 = _invViewProjRelative[2].x;
  _64 = _invViewProjRelative[3].x;
  _66 = _invViewProjRelative[0].y;
  _67 = _invViewProjRelative[1].y;
  _68 = _invViewProjRelative[2].y;
  _69 = _invViewProjRelative[3].y;
  _71 = _invViewProjRelative[0].z;
  _72 = _invViewProjRelative[1].z;
  _73 = _invViewProjRelative[2].z;
  _74 = _invViewProjRelative[3].z;
  _76 = _invViewProjRelative[0].w;
  _77 = _invViewProjRelative[1].w;
  _78 = _invViewProjRelative[2].w;
  _79 = _invViewProjRelative[3].w;
  _95 = mad(_74, 1e-07f, mad(_69, _42, (_64 * _40))) + _79;
  _96 = (mad(_71, 1e-07f, mad(_66, _42, (_61 * _40))) + _76) / _95;
  _97 = (mad(_72, 1e-07f, mad(_67, _42, (_62 * _40))) + _77) / _95;
  _98 = (mad(_73, 1e-07f, mad(_68, _42, (_63 * _40))) + _78) / _95;
  _100 = rsqrt(dot(float3(_96, _97, _98), float3(_96, _97, _98)));  // [sem: invLength]
  _101 = (_59 == 0);
  // RenoDX: >>> [Patch: SunBloomExclusion] [Version: 1.16.00]
  // Description: Declares the wider sun-disk test used further down to keep the sun out of the
  //              bloom/glare extraction input. The stock test only covers the sun disk itself
  //              (angle < _sunSizeAngle); the visible corona and near-disk glow extend well beyond
  //              it, so the bloom pyramid still picks the sun up and smears a large halo over the
  //              sky. This flag marks any sky pixel whose angle to the sun direction is within 2.5x
  //              the sun's angular radius, matching the radius the sky material uses for the sun's
  //              own corona falloff. It is only computed here; it is consumed at the glare-source
  //              store.
  bool _sunBloomExclude = false;
  // RenoDX: <<< [Patch: SunBloomExclusion]
  bool __defer_0_119 = false;
  if (_101) {
    _108 = _sunDirection.x;
    _109 = _sunDirection.y;
    _110 = _sunDirection.z;
    _113 = _sunSizeAngleCosine;
    _120 = (dot(float3((_100 * _96), (_100 * _97), (_100 * _98)), float3(_108, _109, _110)) > _113);
    // RenoDX: >>> [Patch: SunBloomExclusion] [Version: 1.16.00]
    // Description: Evaluates the widened sun-disk test for sky pixels. _sunSizeAngle is the sun's
    //              angular radius in degrees, so it is converted to radians and compared against the
    //              angle between the view ray and the sun direction. The 2.5x multiplier widens the
    //              disk to also cover the corona and near-disk glow, which the stock
    //              _sunSizeAngleCosine test excludes.
    {
      float _sunAngleRadius = _sunSizeAngle * 0.01745329238474369f;
      // The dot product is clamped to acos's valid domain: both operands are only approximately unit
      // length, so rounding can push the product a few ULP past 1.0, and acos outside [-1, 1] returns
      // NaN. Every comparison against NaN is false, so an overshoot would silently report "not the
      // sun" for the pixel pointing most directly at it - exactly the pixel this test exists to
      // exclude. Clamping costs nothing and changes no in-domain result.
      float _sunCosAngle = clamp(dot(float3((_100 * _96), (_100 * _97), (_100 * _98)), float3(_108, _109, _110)), -1.0f, 1.0f);
      _sunBloomExclude = (acos(_sunCosAngle) < (_sunAngleRadius * 2.5f));
    }
    // RenoDX: <<< [Patch: SunBloomExclusion]
    __defer_0_119 = true;
  } else {
    if (!or((_59 == 26), (_59 == 28))) {
      _120 = false;
      __defer_0_119 = true;
    } else {
      _123 = false;
      _124 = true;
    }
  }
  if (__defer_0_119) {
    _123 = _120;
    _124 = (_59 == 27);
  }
  _128 = __3__36__0__0__g_vertexNormal.Load(int3(((int)((uint)(_52))), ((int)((uint)(_53))), 0));  // [sem: _3__36__0__0__g_vertexNormal_load]
  _136 = (((int)((uint)((_128.w * 3.0f) + 0.5f))) == 3);  // [sem: _3__36__0__0__g_vertexNormal_load_derived]
  _138 = select(_124, 0.5f, select(_136, 1.0f, 0.0f));
  _148 = (saturate(_128.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_vertexNormal_load_derived]
  _149 = (saturate(_128.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_vertexNormal_load_derived]
  _150 = (saturate(_128.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_vertexNormal_load_derived]
  _152 = rsqrt(dot(float3(_148, _149, _150), float3(_148, _149, _150)));  // [sem: invLength]
  _157 = __3__36__0__0__g_depth.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_36, _37), 0.0f);  // [sem: _3__36__0__0__g_depth_sampleLod]
  _160 = _nearFarProj.x;
  _161 = max(1e-07f, _157.x);  // [sem: _3__36__0__0__g_depth_sampleLod_derived]
  _162 = _160 / _161;
  // RenoDX: >>> [Patch: GlareSourceFilteredExposure] [Version: 2.07.00]
  // Description: Use the slowly filtered exposure for glare while preserving the native material-specific multipliers.
  float _glareExposure = IMPROVED_AUTO_EXPOSURE >= 1 ? max(_exposure4.z, 0.001f) : _exposure0.y;
  // RenoDX: <<< [Patch: GlareSourceFilteredExposure]
  if (_123) {
    _165 = _glareParam.w;
    _167 = _exposure2.x;
    _185 = (max(min(_167, 2.0f), 0.5f) * _165);
  } else {
    if (_59 == 28) {
      // RenoDX: >>> [Patch: GlareSourceFilteredExposure] [Version: 2.07.00]
      // Description: Use the same filtered value for this material's glare multiplier.
      _175 = _glareExposure;
      // RenoDX: <<< [Patch: GlareSourceFilteredExposure]
      _185 = (120.0f / max(0.2f, min(_175, 0.4f)));
    } else {
      if (!(_59 == 56)) {
        _185 = select((_59 == 108), 10.0f, 1.0f);
      } else {
        _185 = 300.0f;
      }
    }
  }
  _186 = _34 * _29;
  _187 = _35 * _30;
  _189 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_186, _187), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _194 = _34 * (_29 + 1.0f);
  _195 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_194, _187), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _200 = _35 * (_30 + 1.0f);
  _201 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_186, _200), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _205 = __3__36__0__0__g_sceneColor.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_194, _200), 0.0f);  // [sem: _3__36__0__0__g_sceneColor_sampleLod]
  _214 = 1.0f / (dot(float3(_189.x, _189.y, _189.z), float3(0.212671f, 0.71516f, 0.072169f)) + 10.0f);
  _216 = 1.0f / (dot(float3(_195.x, _195.y, _195.z), float3(0.212671f, 0.71516f, 0.072169f)) + 10.0f);
  _218 = 1.0f / (dot(float3(_201.x, _201.y, _201.z), float3(0.212671f, 0.71516f, 0.072169f)) + 10.0f);
  _220 = 1.0f / (dot(float3(_205.x, _205.y, _205.z), float3(0.212671f, 0.71516f, 0.072169f)) + 10.0f);
  _223 = ((_216 + _214) + _218) + _220;
  _254 = -0.0f - min(0.0f, (-0.0f - (((((_216 * _195.x) + (_214 * _189.x)) + (_218 * _201.x)) + (_220 * _205.x)) / _223)));
  _255 = -0.0f - min(0.0f, (-0.0f - (((((_216 * _195.y) + (_214 * _189.y)) + (_218 * _201.y)) + (_220 * _205.y)) / _223)));
  _256 = -0.0f - min(0.0f, (-0.0f - (((((_216 * _195.z) + (_214 * _189.z)) + (_218 * _201.z)) + (_220 * _205.z)) / _223)));
  _257 = (_138 > 0.0f);
  // RenoDX: >>> [Patch: GlareSourceFilteredExposure] [Version: 2.07.00]
  // Description: Apply the filtered exposure to the glare source.
  _259 = _exposure0.y;
  if (_257) {
    _268 = ((_138 * 0.004f) * min(_glareExposure, 20.0f));
  } else {
    _268 = (min(_glareExposure, 25.0f) * 0.001f);
  }
  // RenoDX: <<< [Patch: GlareSourceFilteredExposure]
  _269 = _268 * _185;
  _270 = _269 * _254;
  _271 = _269 * _255;
  _272 = _269 * _256;
  _279 = _138 * 48.5203f;
  _280 = log2(_270 + 1.0f) * _279;
  _281 = log2(_271 + 1.0f) * _279;
  _282 = log2(_272 + 1.0f) * _279;
  _284 = _isPhotosensitiveMode_isAllolwBlood;
  _287 = select(((_284 & 2) != 0), 0.02f, 1.0f);
  _290 = saturate(dot(float3(_270, _271, _272), float3(0.212671f, 0.71516f, 0.072169f)) * 50.0f);  // [sem: expr_sat]
  _294 = select(_257, (_280 * _280), _270);
  _295 = select(_257, (_281 * _281), _271);
  _296 = select(_257, (_282 * _282), _272);
  _311 = __3__36__0__0__g_SpecularGlareSource.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float2(_36, _37), 0.0f);
  _315 = _36 + -0.5f;
  _316 = _37 + -0.5f;
  _330 = (1.0f - saturate(_162 * 0.001f)) * (exp2(log2(1.0f - saturate(sqrt((_315 * _315) + (_316 * _316)) * 2.0f))) * 0.125f);
  _331 = _330 * _311.x;
  _332 = _330 * _311.y;
  _333 = _330 * _311.z;
  // RenoDX: >>> [Patch: SunBloomExclusion] [Version: 1.16.00]
  // Description: Zeroes the glare/bloom extraction source for sky pixels that fall inside the
  //              widened sun disk. The sun is by far the brightest thing in the frame, so feeding it
  //              into the bloom pyramid produces an oversized, low-frequency halo that washes out
  //              the sky and hides cloud detail. Bloom for every other bright source (emissives,
  //              particles, specular highlights, the moon) is untouched because only the sun-disk
  //              mask is applied here. The sun's own appearance - disk, corona and Mie halo - is
  //              produced by the sky material and composited into scene colour, so it is unaffected;
  //              this only removes the sun from the bloom extraction input. The mask is 1.0
  //              (no change) unless the sun improvements feature is enabled.
  //              Specular-glare build: the stored value also carries the native specular-glare addend
  //              (_331/_332/_333, the distance-faded g_SpecularGlareSource sample). The mask is applied
  //              to the whole stored value, as it was through 2.03, so the extraction source is zero at
  //              masked sky pixels; _331/_332/_333 themselves are not written and still feed the native
  //              glare-instance record below.
  float _sunBloomMask = (_sunBloomExclude && SUN_IMPROVEMENTS == 1.f) ? 0.0f : 1.0f;
  __3__38__0__1__g_glareSourceUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float3(((_331 + (((_290 * (_270 - _294)) + _294) * _287)) * _sunBloomMask), ((_332 + ((lerp(_295, _271, _290)) * _287)) * _sunBloomMask), ((_333 + ((lerp(_296, _272, _290)) * _287)) * _sunBloomMask));
  // RenoDX: <<< [Patch: SunBloomExclusion]
  _339 = _whiteBalance.w;
  _340 = (_339 > 0.001f);
  _343 = or(((uint)((int)(_59) + (int)(-105)) < (uint)2), _124);
  _345 = (_45.x + _45.y) + _45.z;
  _346 = _345 * 0.33333334f;
  _350 = 1.5f - (saturate(_345 * 0.00033333333f) * 0.5f);
  _357 = (_350 * (_45.x - _346)) + _346;
  _358 = (_350 * (_45.y - _346)) + _346;
  _359 = (_350 * (_45.z - _346)) + _346;
  if (or(_343, _136)) {
    _368 = _exposure0.y;
    // RenoDX: >>> [Patch: GlareSourceFilteredExposure] [Version: 1.16.00]
    // Description: Same exposure-source substitution applied to the colour-adaptation source buffer.
    //              Vanilla scales it by the fast per-frame exposure (_exposure0.y), which carries the
    //              metering jitter into the adaptation input and makes the white-balance/adaptation
    //              result wobble frame to frame. _glareExposure resolves to the slow filtered
    //              exposure when the improved auto-exposure path is enabled and to the untouched
    //              vanilla _exposure0.y otherwise.
    _371 = ((_346 / max((((_357 + _358) + _359) * 0.33333334f), 0.0001f)) * 0.002f) * min(_glareExposure, 20.0f);
    // RenoDX: <<< [Patch: GlareSourceFilteredExposure]
    _372 = _371 * _357;
    _373 = _371 * _358;
    _374 = _371 * _359;
    _381 = log2(_372 + 1.0f) * 24.26015f;
    _382 = log2(_373 + 1.0f) * 24.26015f;
    _383 = log2(_374 + 1.0f) * 24.26015f;
    _385 = _isPhotosensitiveMode_isAllolwBlood;
    _391 = saturate(dot(float3(_372, _373, _374), float3(0.212671f, 0.71516f, 0.072169f)) * 50.0f);  // [sem: expr_sat]
    _392 = _381 * _381;
    _393 = _382 * _382;
    _394 = _383 * _383;
    _405 = _renderParam.z;
    _406 = _renderParam.w;
    _408 = select(_343, _405, _406) * select(((_385 & 2) != 0), 0.02f, 1.0f);
    _413 = (_408 * ((_391 * (_372 - _392)) + _392));
    _414 = (_408 * ((_391 * (_373 - _393)) + _393));
    _415 = (_408 * ((_391 * (_374 - _394)) + _394));
  } else {
    _413 = 0.0f;
    _414 = 0.0f;
    _415 = 0.0f;
  }
  __3__38__0__1__g_colorAdatationSourceUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float3(_413, _414, _415);
  _global_0[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
  _global_1[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
  if (_340) {
    _global_2[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
    _global_3[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
    _global_4[min((uint)((int)(SV_GroupIndex)), 255u)] = 0;
  }
  InterlockedMax(_global_5, (uint)((uint)((int)(uint)(_101))), _425);
  InterlockedMax(_global_6, (uint)((uint)((int)(uint)(_136))), _427);
  InterlockedMax(_global_7, (uint)((uint)((int)(uint)(_343))), _429);
  GroupMemoryBarrierWithGroupSync();
  _434 = _bufferSizeAndInvSize.y;
  _438 = _viewPos.w;
  _440 = max(0.0f, (_438 + -16.0f));
  _441 = (float)((int)((int)((uint)(_434 * _37))));
  _445 = and((!(_441 <= _440)), (!(_441 >= (_434 - _440))));
  _449 = dot(float3(select(_445, _45.x, 0.0f), select(_445, _45.y, 0.0f), select(_445, _45.z, 0.0f)), float3(0.212671f, 0.71516f, 0.072169f));
  _452 = __3__36__0__0__g_sceneColorLightingOnlyForAwb.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_36, _37), 0.0f);
  _454 = (_452.w > 0.0f);  // [sem: _3__36__0__0__g_sceneColorLightingOnlyForAwb_sampleLod_derived]
  _455 = (_157.x < 1e-07f);  // [sem: _3__36__0__0__g_depth_sampleLod_derived]
  _458 = select(or(_455, (_157.x == 1.0f)), 1, 4);
  // RenoDX: >>> [Patch: PerceptualAEHistogramMetering] [Version: 1.16.00]
  // Description: Replaces the metering rule that feeds the luminance histogram when the perceptual
  //              auto-exposure mode is selected. Vanilla meters only a horizontal centre strip of the
  //              frame (_445 zeroes everything outside it inside _449) and bins Rec.709 luminance
  //              with a flat per-pixel weight. That crop makes exposure lurch whenever bright or
  //              dark content crosses the strip boundary, and Rec.709 luminance under-weights
  //              saturated colours relative to how bright they actually look. This block instead
  //              meters the whole frame, bins a perceptual luminance (Yf) and applies a gaussian
  //              centre weight (sigma 0.25 in normalised screen space, up to 4x the base sample
  //              weight) so the centre of the frame still dominates adaptation without a hard
  //              cutoff. 2.04.00: the game inlined the cropped scene-colour locals into the _449
  //              dot product, so the metered luminance is overwritten directly from the uncropped
  //              scene colour _45. Through 2.03 the same overwrite also removed the centre-strip
  //              crop from the glare-instance brightness test, which read the cropped locals; in
  //              this specular-glare build the glare-instance test below thresholds the
  //              distance-faded specular glare source (_543) and never reads the cropped colour,
  //              so it is uncropped natively and this block does not touch it.
  //              Only active when the perceptual auto-exposure mode is selected.
  [branch]
  if (IMPROVED_AUTO_EXPOSURE == 2) {
    _449 = renodx::color::yf::from::BT709(float3(_45.x, _45.y, _45.z));
    float _psychov17_du = _36 - 0.5f;
    float _psychov17_dv = _37 - 0.5f;
    float _psychov17_sigma = 0.25f;
    float _psychov17_radius2 = (_psychov17_du * _psychov17_du) + (_psychov17_dv * _psychov17_dv);
    float _psychov17_gaussian = exp((-0.5f * _psychov17_radius2) / (_psychov17_sigma * _psychov17_sigma));
    _458 = max(_458, (int)(round((float)(_458) * _psychov17_gaussian * 4.0f)));
  }
  // RenoDX: <<< [Patch: PerceptualAEHistogramMetering]
  _460 = _histogramParam.x;
  _461 = _histogramParam.y;
  InterlockedAdd(_global_1[min((uint)(((int)((uint)(saturate((log2(dot(float3(_254, _255, _256), float3(0.212671f, 0.71516f, 0.072169f))) * _460) + _461) * 255.0f)))), 255u)], (uint)((uint)(_458)), _476);
  InterlockedAdd(_global_0[min((uint)(((int)((uint)(saturate((log2(_449) * _460) + _461) * 255.0f)))), 255u)], (uint)((uint)(_458)), _478);
  _481 = !(_157.x == 1.0f);  // [sem: _3__36__0__0__g_depth_sampleLod_derived]
  _483 = (int)(_59) + (int)(-51);
  if (and(((uint)_483 > (uint)16), and(_481, and((!(_157.x < 1e-07f)), _340)))) {
    _494 = _histogramParam.x;
    _495 = _histogramParam.y;
    // RenoDX: >>> [Patch: AWBNeutralHistogramFallback] [Version: 1.16.00]
    // Description: Keeps the per-channel R/G/B histograms populated when automatic white balance is
    //              switched off. A later pass packs the R/G/B histogram result into a colour
    //              correction stored in _exposure1.z, and the many-lights bounds pass uses that
    //              correction to decide which lights survive. Hero lights and character fill lights
    //              are authored with negative raw channel values that only become positive once the
    //              white-balance matrix is applied, so an all-zero correction silently drops them and
    //              those lights go dark. Writing the neutral luminance bin into all three channels
    //              gives the three histograms an identical distribution, which packs to a neutral
    //              (1,1,1) correction and leaves those lights intact while still disabling any actual
    //              white-balance shift. If hero/fill lights are deliberately disabled as well, the
    //              write is skipped so the histograms stay zero and those lights are excluded as
    //              intended. With automatic white balance enabled the original per-channel path runs
    //              unchanged.
    if (DISABLE_AWB > 0.0f) {
      if (DISABLE_HERO_LIGHTS < 0.5f) {
        InterlockedAdd(_global_2[min((uint)(((int)((uint)(saturate((log2(_449) * _494) + _495) * 255.0f)))), 255u)], (uint)((uint)(_458)), _515);
        InterlockedAdd(_global_3[min((uint)(((int)((uint)(saturate((log2(_449) * _494) + _495) * 255.0f)))), 255u)], (uint)((uint)(_458)), _517);
        InterlockedAdd(_global_4[min((uint)(((int)((uint)(saturate((log2(_449) * _494) + _495) * 255.0f)))), 255u)], (uint)((uint)(_458)), _519);
      }
    } else {
      // Original per-channel white-balance histogram writes, unchanged.
      InterlockedAdd(_global_2[min((uint)(((int)((uint)(saturate((log2(select(_454, _452.x, _449)) * _494) + _495) * 255.0f)))), 255u)], (uint)((uint)(_458)), _515);
      InterlockedAdd(_global_3[min((uint)(((int)((uint)(saturate((log2(select(_454, _452.y, _449)) * _494) + _495) * 255.0f)))), 255u)], (uint)((uint)(_458)), _517);
      InterlockedAdd(_global_4[min((uint)(((int)((uint)(saturate((log2(select(_454, _452.z, _449)) * _494) + _495) * 255.0f)))), 255u)], (uint)((uint)(_458)), _519);
    }
    // RenoDX: <<< [Patch: AWBNeutralHistogramFallback]
  }
  GroupMemoryBarrierWithGroupSync();
  InterlockedAdd(__3__39__0__1__g_histogram2UAV[(int)(SV_GroupIndex)], (_global_1[min((uint)((int)(SV_GroupIndex)), 255u)]), _523);
  InterlockedAdd(__3__39__0__1__g_histogramUAV[(int)(SV_GroupIndex)], (_global_0[min((uint)((int)(SV_GroupIndex)), 255u)]), _526);
  if (_340) {
    InterlockedAdd(__3__39__0__1__g_histogramRUAV[(int)(SV_GroupIndex)], (_global_2[min((uint)((int)(SV_GroupIndex)), 255u)]), _531);
    InterlockedAdd(__3__39__0__1__g_histogramGUAV[(int)(SV_GroupIndex)], (_global_3[min((uint)((int)(SV_GroupIndex)), 255u)]), _535);
    InterlockedAdd(__3__39__0__1__g_histogramBUAV[(int)(SV_GroupIndex)], (_global_4[min((uint)((int)(SV_GroupIndex)), 255u)]), _539);
  }
  // Vanilla, unmodified. _543 is the brightness a pixel must exceed (0.5 in the test below) to
  // register as a glare (lens-flare) instance. Through 2.03.00 this threshold was derived from the
  // fast per-frame clamped histogram ARITHMETIC MEAN luminance (_exposure2.x, slot 8 - large in
  // bright scenes) and compared against the centre-strip-cropped scene colour sum, so the
  // PerceptualAEHistogramMetering overwrite above also uncropped it, and no exposure slot carried a
  // temporally filtered copy of that quantity: slot 18 is the exposure SCALAR (~1/luminance, small
  // in bright scenes, inverts the daylight behaviour) and slot 19 is the perceptual-mode TRIMMED
  // GEOMETRIC mean (several-fold below the arithmetic mean with the sun in frame). Either one
  // collapsed the 2.03 threshold, whose 0.1x creature-stencil multiplier then admitted
  // retro-reflective eye glints, which rendered as a magenta flare at the eye. In this
  // 2.04.00 specular-glare build the test is the distance-faded specular glare source itself
  // (_330 * g_SpecularGlareSource), with no exposure term and no scene-colour term, so neither
  // the filtered exposure locals above nor the perceptual metering block reach it. Keep it vanilla;
  // any change must be validated in a sun-in-frame scene against g_glareInstanceCounterUAV holding
  // vanilla counts.
  _543 = _330 * ((_311.z + _311.x) + _311.y);
  if (and(_481, (!or(_455, or((!(_543 > 0.5f)), (((int)((int)(_global_6) | (int)(_global_5)) | (int)(_global_7)) != 0)))))) {
    __3__39__0__1__g_glareInstanceCounterUAV.InterlockedAdd(0, 1, _566);
    if ((uint)_566 < (uint)999) {
      _570 = _invViewProj[0].x;
      _571 = _invViewProj[1].x;
      _572 = _invViewProj[2].x;
      _573 = _invViewProj[3].x;
      _575 = _invViewProj[0].y;
      _576 = _invViewProj[1].y;
      _577 = _invViewProj[2].y;
      _578 = _invViewProj[3].y;
      _580 = _invViewProj[0].z;
      _581 = _invViewProj[1].z;
      _582 = _invViewProj[2].z;
      _583 = _invViewProj[3].z;
      _585 = _invViewProj[0].w;
      _586 = _invViewProj[1].w;
      _587 = _invViewProj[2].w;
      _588 = _invViewProj[3].w;
      _604 = mad(_583, _161, mad(_578, _42, (_573 * _40))) + _588;
      GlareInstanceData __struct_store_0;
      __struct_store_0._uv = float4(_36, _37, 0.0f, _162);
      __struct_store_0._position = float4(((mad(_580, _161, mad(_575, _42, (_570 * _40))) + _585) / _604), ((mad(_581, _161, mad(_576, _42, (_571 * _40))) + _586) / _604), ((mad(_582, _161, mad(_577, _42, (_572 * _40))) + _587) / _604), select(((uint)_483 < (uint)17), 1.0f, 0.0f));
      __struct_store_0._luminance = float4(_331, _332, _333, _543);
      __struct_store_0._vertexNormal = float4((_152 * _148), (_152 * _149), (_150 * _152), select(or((_59 == 11), or(((_57.x & 126) == 12), or(((_57.x & 125) == 17), (_59 == 18)))), 1.0f, 0.0f));
      __3__39__0__1__g_glareInstanceUAV[_566] = __struct_store_0;
    }
  }
}
