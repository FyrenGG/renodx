// RenoDX: >>> [Patch: NativeDisplacementEntryPoint] [Version: 2.03.00]
// Description: Preserves the native entry point so vkd3d-proton applies the
// depth synchronization barrier required by displacement hole filling.
// RENODX_ENTRY_POINT SSDM_FillHolesDepthDisplacementPS
// RenoDX: <<< [Patch: NativeDisplacementEntryPoint]

// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.18.00]
// Description: Imports the shared RenoDX option macros required by the Microshadow Flicker Fix; this declaration changes no native output by itself.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t31, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t32, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t35, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t38, space36);

Texture2D<uint2> __3__36__0__0__g_materialId : register(t0, space36);

Texture2D<float> __3__36__0__0__g_ssdmPuddleRate : register(t49, space36);

RWTexture2D<float> __3__38__0__1__g_behindReconstructMaskUAV : register(u13, space38);

RWTexture2D<uint> __3__38__0__1__g_behindReconstructTileMaskUAV : register(u14, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b14, space35) {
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
  float _212;
  float _221;
  float _229;
  float _238;
  float _268;
  float _294;
  float _315;
  float _344;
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
  float _153;
  float _154;
  float _155;
  float _157;
  float _158;
  float _159;
  float _161;
  float _162;
  float _163;
  float _165;
  float _166;
  float _167;
  float _179;
  float _183;
  float _184;
  float _185;
  float _197;
  float _198;
  float _199;
  float _202;
  float _203;
  float _204;
  float _205;
  float _240;
  float _278;
  float _282;
  float _295;
  float _305;
  float _306;
  float _307;
  float _311;
  int _316;
  int _317;
  int _335;
  int _336;
  int _338;
  int _340;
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
      _79 = rsqrt(dot(float3(_75, _76, _77), float3(_75, _76, _77)));  // [sem: invLength]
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
    if (!and(((uint)((int)(_39) + (int)(-1)) > (uint)1), (_144 > 0.0f))) {
      _153 = _viewProjRelative[0].x;
      _154 = _viewProjRelative[1].x;
      _155 = _viewProjRelative[3].x;
      _157 = _viewProjRelative[0].y;
      _158 = _viewProjRelative[1].y;
      _159 = _viewProjRelative[3].y;
      _161 = _viewProjRelative[0].z;
      _162 = _viewProjRelative[1].z;
      _163 = _viewProjRelative[3].z;
      _165 = _viewProjRelative[0].w;
      _166 = _viewProjRelative[1].w;
      _167 = _viewProjRelative[3].w;
      _179 = mad(_163, _132, mad(_159, _131, (_155 * _130))) + _167;
      _183 = (_143 * _80) + _130;
      _184 = (_143 * _81) + _131;
      _185 = (_143 * _82) + _132;
      _197 = mad(_163, _185, mad(_159, _184, (_155 * _183))) + _167;
      _198 = (mad(_161, _132, mad(_157, _131, (_153 * _130))) + _165) / _179;
      _199 = (mad(_162, _132, mad(_158, _131, (_154 * _130))) + _166) / _179;
      _202 = ((mad(_161, _185, mad(_157, _184, (_153 * _183))) + _165) / _197) - _198;
      _203 = ((mad(_162, _185, mad(_158, _184, (_154 * _183))) + _166) / _197) - _199;
      _204 = _198 - _202;
      _205 = _199 - _203;
      if (_204 < -1.0f) {
        _212 = ((-1.0f - _204) / max(1e-06f, _202));
      } else {
        _212 = 0.0f;
      }
      if (_204 > 1.0f) {
        _221 = max(_212, ((_204 + -1.0f) / max(1e-06f, (-0.0f - _202))));
      } else {
        _221 = _212;
      }
      if (_205 < -1.0f) {
        _229 = max(_221, ((-1.0f - _205) / max(1e-06f, _203)));
      } else {
        _229 = _221;
      }
      if (_205 > 1.0f) {
        _238 = max(_229, ((_205 + -1.0f) / max(1e-06f, (-0.0f - _203))));
      } else {
        _238 = _229;
      }
      _240 = saturate(1.0f - _238);  // [sem: expr_sat]
      if (!((uint)((int)(_39) + (int)(-51)) < (uint)17)) {
        _268 = (min(min(min(min(((__3__36__0__0__g_ssdmPuddleRate.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_88, _89), 0.0f)).x), ((__3__36__0__0__g_ssdmPuddleRate.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_88, (_87 * (_84 + -4.0f))), 0.0f)).x)), ((__3__36__0__0__g_ssdmPuddleRate.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_86 * (_83 + -4.0f)), _89), 0.0f)).x)), ((__3__36__0__0__g_ssdmPuddleRate.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2((_86 * (_83 + 4.0f)), _89), 0.0f)).x)), ((__3__36__0__0__g_ssdmPuddleRate.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_88, (_87 * (_84 + 4.0f))), 0.0f)).x)) * _240);
      } else {
        _268 = _240;
      }
    } else {
      _268 = 1.0f;
    }
    _278 = _terrainNormalParams.x;
    _282 = saturate((_278 - _35) * 0.125f) * (((_268 * _143) * saturate(((float)((uint)((uint)(_52.z & 255)))) * 0.0050980393f)) / max(0.125f, saturate(dot(float3(_136, _138, _140), float3(_80, _81, _82)))));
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
      _282 = saturate((_terrainNormalParams.x - _rndxFadeLinearZ) * 0.125f) * (((_268 * _143) * saturate(_rndxRateByte * 0.0050980393f)) * _rndxAmp);
    }
    // RenoDX: <<< [Patch: SsdmJitterStableFillHoles]
    if (or(((uint)((int)(_39) + (int)(-97)) < (uint)2), or(((_37.x & 126) == 2), (_39 == 20)))) {
      _294 = min(0.3f, (_282 * 1.5f));
    } else {
      _294 = _282;
    }
    _295 = select(or(_42, _41), 0.0f, _294);
    if (_295 > 0.0f) {
      _305 = _viewDir.x;
      _306 = _viewDir.y;
      _307 = _viewDir.z;
      _311 = _nearFarProj.x;
      _315 = max(_19.x, (_311 / (dot(float3(_305, _306, _307), float3(((_295 * _136) + _130), ((_295 * _138) + _131), ((_295 * _140) + _132))) * 0.999999f)));
    } else {
      _315 = _19.x;
    }
    _316 = (uint)((uint)(_16)) >> 1;
    _317 = (uint)((uint)(_17)) >> 1;
    if (and((_39 != 3), and((_39 != 20), and((_39 != 2), and((_35 < 16.0f), (_295 > (_35 * 0.02f))))))) {
      __3__38__0__1__g_behindReconstructMaskUAV[int2(_316, _317)] = saturate((16.0f - _35) * 0.25f);
      _335 = (int)((int)(_316) + (int)(-3)) >> 3;
      _336 = (int)((int)(_317) + (int)(-3)) >> 3;
      __3__38__0__1__g_behindReconstructTileMaskUAV[int2(_335, _336)] = 1;
      _338 = (int)(_335) + (int)(1);
      __3__38__0__1__g_behindReconstructTileMaskUAV[int2(_338, _336)] = 1;
      _340 = (int)(_336) + (int)(1);
      __3__38__0__1__g_behindReconstructTileMaskUAV[int2(_335, _340)] = 1;
      __3__38__0__1__g_behindReconstructTileMaskUAV[int2(_338, _340)] = 1;
      _344 = _315;
    } else {
      _344 = _315;
    }
  } else {
    _344 = _19.x;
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
  SV_DepthGreaterEqual = _344;
  OutputSignature output_signature = { SV_Target, SV_Target_1, SV_Target_2, SV_DepthGreaterEqual };
  return output_signature;
}
