// RenoDX: >>> [Patch: NativeDisplacementEntryPoint] [Version: 2.03.00]
// Description: Preserves the native entry point so vkd3d-proton applies the
// depth synchronization barrier required by displacement hole filling.
// RENODX_ENTRY_POINT SSDM_FillHolesDepthDisplacementPS
// RenoDX: <<< [Patch: NativeDisplacementEntryPoint]

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.18.00]
// Description: Imports the shared RenoDX option macros required by the Microshadow Flicker Fix; this declaration changes no native output by itself.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t15, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t24, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t27, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t32, space36);

Texture2D<uint2> __3__36__0__0__g_materialId : register(t33, space36);

Texture2D<float> __3__36__0__0__g_ssdmPuddleRate : register(t39, space36);

RWTexture2D<float> __3__38__0__1__g_behindReconstructMaskUAV : register(u13, space38);

RWTexture2D<uint> __3__38__0__1__g_behindReconstructTileMaskUAV : register(u14, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b13, space35) {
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

cbuffer __3__1__0__0__DeformedPushConstants : register(b0, space1) {
  float4 _deformedLocationAndScale : packoffset(c000.x);
  float4 _deformedTextureSize : packoffset(c001.x);
  float4 _textureSizeAndInvSize : packoffset(c002.x);
  float4 _deformBlurParam : packoffset(c003.x);
  int4 _interactionParams : packoffset(c004.x);
  float2 _invTextureResolution : packoffset(c005.x);
  float4 _seaBaseLineParam : packoffset(c006.x);
};

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

struct OutputSignature {
  uint4 SV_Target : SV_Target;
  float4 SV_Target_1 : SV_Target1;
  uint2 SV_Target_2 : SV_Target2;
  float SV_DepthGreaterEqual : SV_DepthGreaterEqual;
};

OutputSignature main(
  precise noperspective centroid float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD
) {
  uint4 SV_Target;
  float4 SV_Target_1;
  uint2 SV_Target_2;
  float SV_DepthGreaterEqual;
  uint _16;
  uint _17;
  float _19;
  float _215;
  float _224;
  float _232;
  float _241;
  float _271;
  float _297;
  float _318;
  float _346;
  float _33;
  float _34;
  float _35;
  uint2 _37;
  int _39;
  bool _41;
  bool _42;
  float _45;
  bool _50;
  uint4 _52;
  float4 _58;
  float _75;
  float _76;
  float _77;
  float _79;
  float _80;
  float _81;
  float _82;
  float _83;
  float _84;
  float _86;
  float _87;
  float _88;
  float _89;
  float _91;
  float _93;
  float _95;
  float _96;
  float _97;
  float _98;
  float _100;
  float _101;
  float _102;
  float _103;
  float _105;
  float _106;
  float _107;
  float _108;
  float _110;
  float _111;
  float _112;
  float _113;
  float _129;
  float _130;
  float _131;
  float _132;
  float _134;
  float _136;
  float _138;
  float _140;
  float _142;
  float _143;
  float _144;
  bool _150;
  float _156;
  float _157;
  float _158;
  float _160;
  float _161;
  float _162;
  float _164;
  float _165;
  float _166;
  float _168;
  float _169;
  float _170;
  float _182;
  float _186;
  float _187;
  float _188;
  float _200;
  float _201;
  float _202;
  float _205;
  float _206;
  float _207;
  float _208;
  float _243;
  float _281;
  float _285;
  float _298;
  float _308;
  float _309;
  float _310;
  float _314;
  int _319;
  int _320;
  int _337;
  int _338;
  int _340;
  int _342;
  _16 = (uint)(SV_Position.x);
  _17 = (uint)(SV_Position.y);
  _19 = __3__36__0__0__g_depth.Load(int3(_16, _17, 0));  // [sem: _3__36__0__0__g_depth_load]
  if (or((_19.x < 1e-07f), (_19.x == 1.0f))) {
    if (true) discard;
  }
  if ((((uint2)(__3__36__0__0__g_stencil.Load(int3(_16, _17, 0)))).x) == 101) {
    if (true) discard;
  }
  _33 = _nearFarProj.x;
  _34 = max(1e-07f, _19.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _35 = _33 / _34;
  _37 = __3__36__0__0__g_materialId.Load(int3(_16, _17, 0));  // [sem: _3__36__0__0__g_materialId_load]
  _39 = _37.x & 127;  // [sem: _3__36__0__0__g_materialId_load_derived]
  _41 = ((uint)((int)(_39) + (int)(-11)) < (uint)9);
  _42 = (_39 == 107);
  _45 = _terrainNormalParams.x;
  _50 = WaveActiveAnyTrue(and((_35 < _45), (!or(_42, _41))));
  _52 = __3__36__0__0__g_baseColor.Load(int3(_16, _17, 0));  // [sem: _3__36__0__0__g_baseColor_load]
  _58 = __3__36__0__0__g_normal.Load(int3(_16, _17, 0));  // [sem: _3__36__0__0__g_normal_load]
  if (_50) {
    _75 = (saturate(_58.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _76 = (saturate(_58.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _77 = (saturate(_58.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _79 = rsqrt(dot(float3(_75, _76, _77), float3(_75, _76, _77)));  // [sem: invLength]
    _80 = _79 * _75;
    _81 = _79 * _76;
    _82 = _77 * _79;
    // RenoDX: >>> [Patch: SsdmJitterStableFillHoles] [Version: 1.18.00]
    // Description: The displacement inputs (the surface normal that sets the displacement direction
    //              and grazing divisor, the base-colour displacement-rate byte, and the linear depth
    //              behind the distance fade) are read at this pixel's raw index from a G-buffer that
    //              is rasterised with a different sub-pixel temporal-AA jitter every frame, so a
    //              pixel on a surface boundary alternates between the two adjacent surfaces and the
    //              displaced depth it writes alternates with it; nothing downstream integrates that.
    //              With the Microshadow Flicker Fix enabled these inputs are read at the
    //              jitter-compensated texel, the raster sample nearest the pixel's stable centre, so
    //              the same world feature feeds the displacement every frame. The discard tests,
    //              material classification, position reconstruction, passthrough outputs, and the
    //              depth-write reference keep the raw pixel so the raster convention is untouched.
    //              Zero jitter or Off reduces to the raw texel exactly.
    int _rndxStableX = (int)(_16);
    int _rndxStableY = (int)(_17);
    float _rndxRateByte = (float)((uint)((uint)(_52.z & 255)));
    float _rndxFadeLinearZ = _35;
    if (DISPLACED_DEPTH_FLICKER_FIX != 0.f) {
      _rndxStableX = clamp((int)((((float)((uint)((uint)(_16)))) - _temporalAAJitter.x) + 0.5f), 0, (int)(_bufferSizeAndInvSize.x) - 1);
      _rndxStableY = clamp((int)((((float)((uint)((uint)(_17)))) - _temporalAAJitter.y) + 0.5f), 0, (int)(_bufferSizeAndInvSize.y) - 1);
      float4 _rndxNormalIn = __3__36__0__0__g_normal.Load(int3(_rndxStableX, _rndxStableY, 0));
      _75 = (saturate(_rndxNormalIn.x * 1.0009785f) * 2.0f) + -1.0f;
      _76 = (saturate(_rndxNormalIn.y * 1.0009785f) * 2.0f) + -1.0f;
      _77 = (saturate(_rndxNormalIn.z * 1.0009785f) * 2.0f) + -1.0f;
      _79 = rsqrt(dot(float3(_75, _76, _77), float3(_75, _76, _77)));
      _80 = _79 * _75;
      _81 = _79 * _76;
      _82 = _77 * _79;
      _rndxRateByte = (float)((uint)(((__3__36__0__0__g_baseColor.Load(int3(_rndxStableX, _rndxStableY, 0))).z) & 255));
      _rndxFadeLinearZ = _nearFarProj.x / max(1e-07f, ((__3__36__0__0__g_depth.Load(int3(_rndxStableX, _rndxStableY, 0))).x));
    }
    // RenoDX: <<< [Patch: SsdmJitterStableFillHoles]
    _83 = (float)((uint)((uint)(_16)));
    _84 = (float)((uint)((uint)(_17)));
    _86 = _bufferSizeAndInvSize.z;
    _87 = _bufferSizeAndInvSize.w;
    _88 = _86 * _83;
    _89 = _87 * _84;
    _91 = (_88 * 2.0f) + -1.0f;
    _93 = 1.0f - (_89 * 2.0f);
    _95 = _invViewProjRelative[0].x;
    _96 = _invViewProjRelative[1].x;
    _97 = _invViewProjRelative[2].x;
    _98 = _invViewProjRelative[3].x;
    _100 = _invViewProjRelative[0].y;
    _101 = _invViewProjRelative[1].y;
    _102 = _invViewProjRelative[2].y;
    _103 = _invViewProjRelative[3].y;
    _105 = _invViewProjRelative[0].z;
    _106 = _invViewProjRelative[1].z;
    _107 = _invViewProjRelative[2].z;
    _108 = _invViewProjRelative[3].z;
    _110 = _invViewProjRelative[0].w;
    _111 = _invViewProjRelative[1].w;
    _112 = _invViewProjRelative[2].w;
    _113 = _invViewProjRelative[3].w;
    _129 = mad(_108, _34, mad(_103, _93, (_91 * _98))) + _113;
    _130 = (mad(_105, _34, mad(_100, _93, (_91 * _95))) + _110) / _129;
    _131 = (mad(_106, _34, mad(_101, _93, (_91 * _96))) + _111) / _129;
    _132 = (mad(_107, _34, mad(_102, _93, (_91 * _97))) + _112) / _129;
    _134 = rsqrt(dot(float3(_130, _131, _132), float3(_130, _131, _132)));  // [sem: invLength]
    _136 = -0.0f - (_130 * _134);
    _138 = -0.0f - (_131 * _134);
    _140 = -0.0f - (_132 * _134);
    _142 = _deformBlurParam.y;
    _143 = _142 * 0.2f;
    _144 = _deformBlurParam.x;
    _150 = (_39 != 2);
    if (!and(_150, and((_39 != 8), and((_39 != 1), (_144 > 0.0f))))) {
      _156 = _viewProjRelative[0].x;
      _157 = _viewProjRelative[1].x;
      _158 = _viewProjRelative[3].x;
      _160 = _viewProjRelative[0].y;
      _161 = _viewProjRelative[1].y;
      _162 = _viewProjRelative[3].y;
      _164 = _viewProjRelative[0].z;
      _165 = _viewProjRelative[1].z;
      _166 = _viewProjRelative[3].z;
      _168 = _viewProjRelative[0].w;
      _169 = _viewProjRelative[1].w;
      _170 = _viewProjRelative[3].w;
      _182 = mad(_166, _132, mad(_162, _131, (_158 * _130))) + _170;
      _186 = (_143 * _80) + _130;
      _187 = (_143 * _81) + _131;
      _188 = (_143 * _82) + _132;
      _200 = mad(_166, _188, mad(_162, _187, (_158 * _186))) + _170;
      _201 = (mad(_164, _132, mad(_160, _131, (_156 * _130))) + _168) / _182;
      _202 = (mad(_165, _132, mad(_161, _131, (_157 * _130))) + _169) / _182;
      _205 = ((mad(_164, _188, mad(_160, _187, (_156 * _186))) + _168) / _200) - _201;
      _206 = ((mad(_165, _188, mad(_161, _187, (_157 * _186))) + _169) / _200) - _202;
      _207 = _201 - _205;
      _208 = _202 - _206;
      if (_207 < -1.0f) {
        _215 = ((-1.0f - _207) / max(1e-06f, _205));
      } else {
        _215 = 0.0f;
      }
      if (_207 > 1.0f) {
        _224 = max(_215, ((_207 + -1.0f) / max(1e-06f, (-0.0f - _205))));
      } else {
        _224 = _215;
      }
      if (_208 < -1.0f) {
        _232 = max(_224, ((-1.0f - _208) / max(1e-06f, _206)));
      } else {
        _232 = _224;
      }
      if (_208 > 1.0f) {
        _241 = max(_232, ((_208 + -1.0f) / max(1e-06f, (-0.0f - _206))));
      } else {
        _241 = _232;
      }
      _243 = saturate(1.0f - _241);  // [sem: expr_sat]
      if (!((uint)((int)(_39) + (int)(-51)) < (uint)17)) {
        _271 = (min(min(min(min(((__3__36__0__0__g_ssdmPuddleRate.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_88, _89), 0.0f)).x), ((__3__36__0__0__g_ssdmPuddleRate.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_88, (_87 * (_84 + -4.0f))), 0.0f)).x)), ((__3__36__0__0__g_ssdmPuddleRate.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_86 * (_83 + -4.0f)), _89), 0.0f)).x)), ((__3__36__0__0__g_ssdmPuddleRate.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_86 * (_83 + 4.0f)), _89), 0.0f)).x)), ((__3__36__0__0__g_ssdmPuddleRate.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_88, (_87 * (_84 + 4.0f))), 0.0f)).x)) * _243);
      } else {
        _271 = _243;
      }
    } else {
      _271 = 1.0f;
    }
    _281 = _terrainNormalParams.x;
    // [sem: expr_sat]
    _285 = saturate((_281 - _35) * 0.125f) * (((_271 * _143) * saturate(((float)((uint)((uint)(_52.z & 255)))) * 0.0050980393f)) / max(0.125f, saturate(dot(float3(_136, _138, _140), float3(_80, _81, _82)))));
    // RenoDX: >>> [Patch: SsdmJitterStableFillHoles] [Version: 1.18.00]
    // Description: The grazing amplifier divides by N dot V from a single texel, so on silhouette
    //              texels the jitter-driven surface alternation is amplified up to 8x into the
    //              displaced depth. The displacement field is a low-frequency material deform rate,
    //              so with the Microshadow Flicker Fix enabled the divisor direction comes from the
    //              mean of the five decoded unit normals in a one-texel cross around the stable
    //              texel, and the amplifier's excess over 1 is scaled by that mean vector's length:
    //              unit normals that agree keep length 1 (smooth surface, full amplifier), while
    //              normals from different surfaces cancel toward 0 (surface boundary, amplifier
    //              withdrawn). The bound is structural - a mean of unit vectors cannot exceed
    //              length 1 - so smooth surfaces reproduce the native value and no new threshold is
    //              introduced. The fade and rate factors use the jitter-stable inputs prepared
    //              above. Off keeps the native single-texel division directly above this block.
    if (DISPLACED_DEPTH_FLICKER_FIX != 0.f) {
      const int2 _rndxTapOffsets[4] = { int2(1, 0), int2(-1, 0), int2(0, 1), int2(0, -1) };
      float3 _rndxNormalSum = float3(_80, _81, _82);
      [unroll]
      for (int _rndxTap = 0; _rndxTap < 4; _rndxTap++) {
        int _rndxTapX = clamp((int)(_rndxStableX) + (int)(_rndxTapOffsets[_rndxTap].x), 0, (int)(_bufferSizeAndInvSize.x) - 1);
        int _rndxTapY = clamp((int)(_rndxStableY) + (int)(_rndxTapOffsets[_rndxTap].y), 0, (int)(_bufferSizeAndInvSize.y) - 1);
        float4 _rndxTapTexel = __3__36__0__0__g_normal.Load(int3(_rndxTapX, _rndxTapY, 0));
        float3 _rndxTapN = float3(
            (saturate(_rndxTapTexel.x * 1.0009785f) * 2.0f) + -1.0f,
            (saturate(_rndxTapTexel.y * 1.0009785f) * 2.0f) + -1.0f,
            (saturate(_rndxTapTexel.z * 1.0009785f) * 2.0f) + -1.0f);
        _rndxNormalSum += _rndxTapN * rsqrt(max(1e-12f, dot(_rndxTapN, _rndxTapN)));
      }
      float3 _rndxNormalMean = _rndxNormalSum * 0.2f;
      float _rndxMeanLenSq = dot(_rndxNormalMean, _rndxNormalMean);
      float _rndxCoherence = min(1.0f, sqrt(_rndxMeanLenSq));
      float3 _rndxMeanDir = _rndxNormalMean * rsqrt(max(1e-12f, _rndxMeanLenSq));
      float _rndxGrazing = 1.0f / max(0.125f, saturate(dot(float3(_136, _138, _140), _rndxMeanDir)));
      float _rndxAmp = ((_rndxGrazing - 1.0f) * _rndxCoherence) + 1.0f;
      _285 = saturate((_terrainNormalParams.x - _rndxFadeLinearZ) * 0.125f) * (((_271 * _143) * saturate(_rndxRateByte * 0.0050980393f)) * _rndxAmp);
    }
    // RenoDX: <<< [Patch: SsdmJitterStableFillHoles]
    if (or(((uint)((int)(_39) + (int)(-97)) < (uint)2), or(((_37.x & 126) == 2), (_39 == 20)))) {
      _297 = min(0.3f, (_285 * 1.5f));
    } else {
      _297 = _285;
    }
    _298 = select(or(_42, _41), 0.0f, _297);
    if (_298 > 0.0f) {
      _308 = _viewDir.x;
      _309 = _viewDir.y;
      _310 = _viewDir.z;
      _314 = _nearFarProj.x;
      _318 = max(_19.x, (_314 / (dot(float3(_308, _309, _310), float3(((_298 * _136) + _130), ((_298 * _138) + _131), ((_298 * _140) + _132))) * 0.999999f)));
    } else {
      _318 = _19.x;
    }
    _319 = (uint)((uint)(_16)) >> 1;
    _320 = (uint)((uint)(_17)) >> 1;
    if (and((_39 != 3), and((_39 != 20), and(_150, and((_35 < 16.0f), (_298 > (_35 * 0.02f))))))) {
      __3__38__0__1__g_behindReconstructMaskUAV[int2(_319, _320)] = saturate((16.0f - _35) * 0.25f);
      _337 = (int)((int)(_319) + (int)(-3)) >> 3;
      _338 = (int)((int)(_320) + (int)(-3)) >> 3;
      __3__38__0__1__g_behindReconstructTileMaskUAV[int2(_337, _338)] = 1;
      _340 = (int)(_337) + (int)(1);
      __3__38__0__1__g_behindReconstructTileMaskUAV[int2(_340, _338)] = 1;
      _342 = (int)(_338) + (int)(1);
      __3__38__0__1__g_behindReconstructTileMaskUAV[int2(_337, _342)] = 1;
      __3__38__0__1__g_behindReconstructTileMaskUAV[int2(_340, _342)] = 1;
      _346 = _318;
    } else {
      _346 = _318;
    }
  } else {
    _346 = _19.x;
  }
  SV_Target.x = (uint)(_52.x);
  SV_Target.y = (uint)(_52.y);
  SV_Target.z = (uint)(_52.z);
  SV_Target.w = (uint)(_52.w);
  SV_Target_1.x = _58.x;
  SV_Target_1.y = _58.y;
  SV_Target_1.z = _58.z;
  SV_Target_1.w = _58.w;
  SV_Target_2.x = (uint)(_37.x);
  SV_Target_2.y = 101u;
  SV_DepthGreaterEqual = _346;
  OutputSignature output_signature = { SV_Target, SV_Target_1, SV_Target_2, SV_DepthGreaterEqual };
  return output_signature;
}
