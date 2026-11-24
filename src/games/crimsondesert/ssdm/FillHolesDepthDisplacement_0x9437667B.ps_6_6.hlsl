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
  float _217;
  float _226;
  float _234;
  float _243;
  float _273;
  float _299;
  float _320;
  float _348;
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
  float _79;
  float _80;
  float _81;
  float _83;
  float _84;
  float _85;
  float _86;
  float _87;
  float _88;
  float _90;
  float _91;
  float _92;
  float _93;
  float _95;
  float _97;
  float _99;
  float _100;
  float _101;
  float _102;
  float _104;
  float _105;
  float _106;
  float _107;
  float _109;
  float _110;
  float _111;
  float _112;
  float _114;
  float _115;
  float _116;
  float _117;
  float _133;
  float _134;
  float _135;
  float _136;
  float _138;
  float _140;
  float _142;
  float _144;
  float _146;
  float _147;
  float _148;
  bool _154;
  float _158;
  float _159;
  float _160;
  float _162;
  float _163;
  float _164;
  float _166;
  float _167;
  float _168;
  float _170;
  float _171;
  float _172;
  float _184;
  float _188;
  float _189;
  float _190;
  float _202;
  float _203;
  float _204;
  float _207;
  float _208;
  float _209;
  float _210;
  float _245;
  float _283;
  float _287;
  float _300;
  float _310;
  float _311;
  float _312;
  float _316;
  int _321;
  int _322;
  int _339;
  int _340;
  int _342;
  int _344;
  _16 = (uint)(SV_Position.x);
  _17 = (uint)(SV_Position.y);
  _19 = __3__36__0__0__g_depth.Load(int3(_16, _17, 0));  // [sem: _3__36__0__0__g_depth_load]
  if ((_19.x < 1e-07f) || (_19.x == 1.0f)) {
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
  _50 = WaveActiveAnyTrue((_35 < _45) && (!(_42 || _41)));
  _52 = __3__36__0__0__g_baseColor.Load(int3(_16, _17, 0));  // [sem: _3__36__0__0__g_baseColor_load]
  _58 = __3__36__0__0__g_normal.Load(int3(_16, _17, 0));  // [sem: _3__36__0__0__g_normal_load]
  if (_50) {
    _79 = (saturate(_58.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _80 = (saturate(_58.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _81 = (saturate(_58.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
    _83 = rsqrt(dot(float3(_79, _80, _81), float3(_79, _80, _81)));  // [sem: invLength]
    _84 = _83 * _79;
    _85 = _83 * _80;
    _86 = _81 * _83;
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
      _79 = (saturate(_rndxNormalIn.x * 1.0009785f) * 2.0f) + -1.0f;
      _80 = (saturate(_rndxNormalIn.y * 1.0009785f) * 2.0f) + -1.0f;
      _81 = (saturate(_rndxNormalIn.z * 1.0009785f) * 2.0f) + -1.0f;
      _83 = rsqrt(dot(float3(_79, _80, _81), float3(_79, _80, _81)));
      _84 = _83 * _79;
      _85 = _83 * _80;
      _86 = _81 * _83;
      _rndxRateByte = (float)((uint)(((__3__36__0__0__g_baseColor.Load(int3(_rndxStableX, _rndxStableY, 0))).z) & 255));
      _rndxFadeLinearZ = _nearFarProj.x / max(1e-07f, ((__3__36__0__0__g_depth.Load(int3(_rndxStableX, _rndxStableY, 0))).x));
    }
    // RenoDX: <<< [Patch: SsdmJitterStableFillHoles]
    _87 = (float)((uint)((uint)(_16)));
    _88 = (float)((uint)((uint)(_17)));
    _90 = _bufferSizeAndInvSize.z;
    _91 = _bufferSizeAndInvSize.w;
    _92 = _90 * _87;
    _93 = _91 * _88;
    _95 = (_92 * 2.0f) + -1.0f;
    _97 = 1.0f - (_93 * 2.0f);
    _99 = _invViewProjRelative[0].x;
    _100 = _invViewProjRelative[1].x;
    _101 = _invViewProjRelative[2].x;
    _102 = _invViewProjRelative[3].x;
    _104 = _invViewProjRelative[0].y;
    _105 = _invViewProjRelative[1].y;
    _106 = _invViewProjRelative[2].y;
    _107 = _invViewProjRelative[3].y;
    _109 = _invViewProjRelative[0].z;
    _110 = _invViewProjRelative[1].z;
    _111 = _invViewProjRelative[2].z;
    _112 = _invViewProjRelative[3].z;
    _114 = _invViewProjRelative[0].w;
    _115 = _invViewProjRelative[1].w;
    _116 = _invViewProjRelative[2].w;
    _117 = _invViewProjRelative[3].w;
    _133 = mad(_112, _34, mad(_107, _97, (_95 * _102))) + _117;
    _134 = (mad(_109, _34, mad(_104, _97, (_95 * _99))) + _114) / _133;
    _135 = (mad(_110, _34, mad(_105, _97, (_95 * _100))) + _115) / _133;
    _136 = (mad(_111, _34, mad(_106, _97, (_95 * _101))) + _116) / _133;
    _138 = rsqrt(dot(float3(_134, _135, _136), float3(_134, _135, _136)));  // [sem: invLength]
    _140 = -0.0f - (_134 * _138);
    _142 = -0.0f - (_135 * _138);
    _144 = -0.0f - (_136 * _138);
    _146 = _deformBlurParam.y;
    _147 = _146 * 0.2f;
    _148 = _deformBlurParam.x;
    _154 = (_39 != 2);
    if (!(_154 && ((_39 != 8) && ((_39 != 1) && (_148 > 0.0f))))) {
      _158 = _viewProjRelative[0].x;
      _159 = _viewProjRelative[1].x;
      _160 = _viewProjRelative[3].x;
      _162 = _viewProjRelative[0].y;
      _163 = _viewProjRelative[1].y;
      _164 = _viewProjRelative[3].y;
      _166 = _viewProjRelative[0].z;
      _167 = _viewProjRelative[1].z;
      _168 = _viewProjRelative[3].z;
      _170 = _viewProjRelative[0].w;
      _171 = _viewProjRelative[1].w;
      _172 = _viewProjRelative[3].w;
      _184 = mad(_168, _136, mad(_164, _135, (_160 * _134))) + _172;
      _188 = (_147 * _84) + _134;
      _189 = (_147 * _85) + _135;
      _190 = (_147 * _86) + _136;
      _202 = mad(_168, _190, mad(_164, _189, (_160 * _188))) + _172;
      _203 = (mad(_166, _136, mad(_162, _135, (_158 * _134))) + _170) / _184;
      _204 = (mad(_167, _136, mad(_163, _135, (_159 * _134))) + _171) / _184;
      _207 = ((mad(_166, _190, mad(_162, _189, (_158 * _188))) + _170) / _202) - _203;
      _208 = ((mad(_167, _190, mad(_163, _189, (_159 * _188))) + _171) / _202) - _204;
      _209 = _203 - _207;
      _210 = _204 - _208;
      if (_209 < -1.0f) {
        _217 = ((-1.0f - _209) / max(1e-06f, _207));
      } else {
        _217 = 0.0f;
      }
      if (_209 > 1.0f) {
        _226 = max(_217, ((_209 + -1.0f) / max(1e-06f, (-0.0f - _207))));
      } else {
        _226 = _217;
      }
      if (_210 < -1.0f) {
        _234 = max(_226, ((-1.0f - _210) / max(1e-06f, _208)));
      } else {
        _234 = _226;
      }
      if (_210 > 1.0f) {
        _243 = max(_234, ((_210 + -1.0f) / max(1e-06f, (-0.0f - _208))));
      } else {
        _243 = _234;
      }
      _245 = saturate(1.0f - _243);  // [sem: expr_sat]
      if (!(((int)((uint)((_58.w * 3.0f) + 0.5f))) == 2)) {
        _273 = (min(min(min(min(((__3__36__0__0__g_ssdmPuddleRate.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_92, _93), 0.0f)).x), ((__3__36__0__0__g_ssdmPuddleRate.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_92, (_91 * (_88 + -4.0f))), 0.0f)).x)), ((__3__36__0__0__g_ssdmPuddleRate.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_90 * (_87 + -4.0f)), _93), 0.0f)).x)), ((__3__36__0__0__g_ssdmPuddleRate.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_90 * (_87 + 4.0f)), _93), 0.0f)).x)), ((__3__36__0__0__g_ssdmPuddleRate.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_92, (_91 * (_88 + 4.0f))), 0.0f)).x)) * _245);
      } else {
        _273 = _245;
      }
    } else {
      _273 = 1.0f;
    }
    _283 = _terrainNormalParams.x;
    // [sem: expr_sat]
    _287 = saturate((_283 - _35) * 0.125f) * (((_273 * _147) * saturate(((float)((uint)((uint)(_52.z & 255)))) * 0.0050980393f)) / max(0.125f, saturate(dot(float3(_140, _142, _144), float3(_84, _85, _86)))));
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
      float3 _rndxNormalSum = float3(_84, _85, _86);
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
      float _rndxGrazing = 1.0f / max(0.125f, saturate(dot(float3(_140, _142, _144), _rndxMeanDir)));
      float _rndxAmp = ((_rndxGrazing - 1.0f) * _rndxCoherence) + 1.0f;
      _287 = saturate((_terrainNormalParams.x - _rndxFadeLinearZ) * 0.125f) * (((_273 * _147) * saturate(_rndxRateByte * 0.0050980393f)) * _rndxAmp);
    }
    // RenoDX: <<< [Patch: SsdmJitterStableFillHoles]
    if (((uint)((int)(_39) + (int)(-97)) < (uint)2) || (((_37.x & 126) == 2) || (_39 == 20))) {
      _299 = min(0.3f, (_287 * 1.5f));
    } else {
      _299 = _287;
    }
    _300 = select((_42 || _41), 0.0f, _299);
    if (_300 > 0.0f) {
      _310 = _viewDir.x;
      _311 = _viewDir.y;
      _312 = _viewDir.z;
      _316 = _nearFarProj.x;
      _320 = max(_19.x, (_316 / (dot(float3(_310, _311, _312), float3(((_300 * _140) + _134), ((_300 * _142) + _135), ((_300 * _144) + _136))) * 0.999999f)));
    } else {
      _320 = _19.x;
    }
    _321 = (uint)((uint)(_16)) >> 1;
    _322 = (uint)((uint)(_17)) >> 1;
    if ((_39 != 3) && ((_39 != 20) && (_154 && ((_35 < 16.0f) && (_300 > (_35 * 0.02f)))))) {
      __3__38__0__1__g_behindReconstructMaskUAV[int2(_321, _322)] = saturate((16.0f - _35) * 0.25f);
      _339 = (int)((int)(_321) + (int)(-3)) >> 3;
      _340 = (int)((int)(_322) + (int)(-3)) >> 3;
      __3__38__0__1__g_behindReconstructTileMaskUAV[int2(_339, _340)] = 1;
      _342 = (int)(_339) + (int)(1);
      __3__38__0__1__g_behindReconstructTileMaskUAV[int2(_342, _340)] = 1;
      _344 = (int)(_340) + (int)(1);
      __3__38__0__1__g_behindReconstructTileMaskUAV[int2(_339, _344)] = 1;
      __3__38__0__1__g_behindReconstructTileMaskUAV[int2(_342, _344)] = 1;
      _348 = _320;
    } else {
      _348 = _320;
    }
  } else {
    _348 = _19.x;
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
  SV_DepthGreaterEqual = _348;
  OutputSignature output_signature = { SV_Target, SV_Target_1, SV_Target_2, SV_DepthGreaterEqual };
  return output_signature;
}
