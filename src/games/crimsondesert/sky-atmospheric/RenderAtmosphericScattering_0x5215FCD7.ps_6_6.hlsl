// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 2.03.00]
// Description: Uses the existing injected feature flags to toggle atmospheric foliage validation.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_texSkyInscatter : register(t32, space36);

Texture2D<float4> __3__36__0__0__g_texSkyExtinction : register(t41, space36);

Texture3D<float4> __3__36__0__0__g_texFroxel : register(t77, space36);

Texture2D<float> __3__36__0__0__g_depth : register(t24, space36);

Texture2D<float> __3__36__0__0__g_depthHalf : register(t26, space36);

Texture2D<uint2> __3__36__0__0__g_depthOpaqueTintColorRefracted : register(t38, space36);

Texture2D<uint2> __3__36__0__0__g_stencil : register(t28, space36);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b3, space35) {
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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b15, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__1__0__0__GlobalPushConstants : register(b0, space1) {
  float4 _renderFlags : packoffset(c000.x);
  float4 _skyColor : packoffset(c001.x);
  float4 _volumeSize : packoffset(c002.x);
};

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

struct OutputSignature {
  float4 SV_Target : SV_Target;
  float4 SV_Target_1 : SV_Target1;
};

OutputSignature main(
  precise noperspective float4 SV_Position : SV_Position,
  linear float2 TEXCOORD : TEXCOORD,
  linear float3 TEXCOORD_1 : TEXCOORD1
) {
  float4 SV_Target;
  float4 SV_Target_1;
  int _20;
  int _21;
  float _23;
  float _67;
  float _68;
  float _69;
  float _70;
  int _142;
  float _143;
  float _144;
  float _145;
  int _146;
  int _147;
  int _148;
  float _246;
  float _247;
  float _284;
  float _285;
  float _286;
  float _287;
  float _288;
  float _289;
  int _290;
  float _312;
  float _313;
  float _314;
  float _449;
  int _32;
  uint2 _39;
  float _44;
  float _56;
  float _57;
  float _58;
  float _59;
  float _60;
  float _61;
  float _72;
  float _74;
  float _75;
  float _111;
  float _112;
  float _113;
  float _114;
  float _120;
  uint _123;
  uint _124;
  float _127;
  bool _128;
  float _133;
  float _134;
  int _139;
  int _149;
  float _152;
  float _155;
  float _160;
  float _164;
  bool _165;
  float _169;
  float _174;
  float _177;
  float _178;
  float _179;
  float _181;
  bool _182;
  int _185;
  int _187;
  int _189;
  int _190;
  uint _214;
  int _215;
  int _217;
  float _229;
  float _232;
  float _237;
  float _238;
  float _250;
  float _251;
  float4 _253;
  float4 _258;
  float _291;
  float _292;
  float _293;
  float _297;
  float _315;
  float _316;
  float _327;
  float _329;
  float _331;
  float _334;
  float _337;
  float _340;
  float _342;
  float _343;
  float _344;
  float _345;
  float _346;
  float _350;
  float _353;
  float _356;
  float _358;
  float _362;
  float _367;
  uint _387;
  int _388;
  int _390;
  float _402;
  float _405;
  float _410;
  float _411;
  float _415;
  float _427;
  float _428;
  float4 _481;
  float _486;
  float _514;
  float _517;
  float _518;
  float _524;
  float _527;
  float _539;
  float _540;
  float _541;
  float _542;
  float _543;
  float _544;
  float _545;
  int __loop_jump_target = -1;
  _20 = (int)(SV_Position.x);
  _21 = (int)(SV_Position.y);
  _23 = __3__36__0__0__g_depth.Load(int3(_20, _21, 0));  // [sem: _3__36__0__0__g_depth_load]
  if ((!(_23.x < 1e-07f)) && (!(_23.x == 1.0f))) {
    _32 = (((uint2)(__3__36__0__0__g_stencil.Load(int3(_20, _21, 0)))).x) & 127;
    [branch]
    if (_32 == 10) {
      if (true) discard;
      _67 = 1.0f;
      _68 = 1.0f;
      _69 = 1.0f;
      _70 = _23.x;
    } else {
      [branch]
      if (_32 == 24) {
        _39 = __3__36__0__0__g_depthOpaqueTintColorRefracted.Load(int3(_20, _21, 0));  // [sem: _3__36__0__0__g_depthOpaqueTintColorRefracted_load]
        _44 = ((float)((uint)((uint)(_39.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthOpaqueTintColorRefracted_load_derived]
        _56 = saturate(((float)((uint)((uint)(((uint)((uint)(_39.y)) >> 16) & 255)))) * 0.003921569f);  // [sem: expr_sat]
        _57 = saturate(((float)((uint)((uint)(((uint)((uint)(_39.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: expr_sat]
        _58 = saturate(((float)((uint)((uint)(_39.y & 255)))) * 0.003921569f);  // [sem: expr_sat]
        _59 = _56 * _56;
        _60 = _57 * _57;
        _61 = _58 * _58;
        if ((_44 < 1e-07f) || (_44 == 1.0f)) {
          if (true) discard;
          _67 = _59;
          _68 = _60;
          _69 = _61;
          _70 = _44;
        } else {
          _67 = _59;
          _68 = _60;
          _69 = _61;
          _70 = _44;
        }
      } else {
        _67 = 1.0f;
        _68 = 1.0f;
        _69 = 1.0f;
        _70 = _23.x;
      }
    }
  } else {
    _67 = 1.0f;
    _68 = 1.0f;
    _69 = 1.0f;
    _70 = _23.x;
  }
  _72 = (TEXCOORD.x * 2.0f) + -1.0f;
  _74 = 1.0f - (TEXCOORD.y * 2.0f);
  _75 = max(1e-07f, _70);
  _111 = mad((_invViewProjRelative[3].z), _75, mad((_invViewProjRelative[3].y), _74, ((_invViewProjRelative[3].x) * _72))) + (_invViewProjRelative[3].w);
  _112 = (mad((_invViewProjRelative[0].z), _75, mad((_invViewProjRelative[0].y), _74, ((_invViewProjRelative[0].x) * _72))) + (_invViewProjRelative[0].w)) / _111;
  _113 = (mad((_invViewProjRelative[1].z), _75, mad((_invViewProjRelative[1].y), _74, ((_invViewProjRelative[1].x) * _72))) + (_invViewProjRelative[1].w)) / _111;
  _114 = (mad((_invViewProjRelative[2].z), _75, mad((_invViewProjRelative[2].y), _74, ((_invViewProjRelative[2].x) * _72))) + (_invViewProjRelative[2].w)) / _111;
  _120 = sqrt(((_113 * _113) + (_112 * _112)) + (_114 * _114));
  if (_120 > 128.0f) {
    _123 = (uint)(SV_Position.x);
    _124 = (uint)(SV_Position.y);
    _127 = _nearFarProj.x / _75;
    _128 = (_70 < 1e-07f);
    _133 = 2.0f / _bufferSizeAndInvSize.x;
    _134 = 2.0f / _bufferSizeAndInvSize.y;
    _139 = (int)((int)((int)(_123) % (int)(2)) << 1) + (int)(-1);
    _142 = ((int)(uint)(_128));
    _143 = _127;
    _144 = _127;
    _145 = _127;
    _146 = 0;
    _147 = 0;
    _148 = 0;
    while(true) {
      _149 = (int)(_148) * (int)((int)((int)((int)(_124) % (int)(2)) << 1) + (int)(-1));
      _152 = (((float)((int)(_149))) * _134) + TEXCOORD.y;
      _155 = __3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, _152), 0.0f);  // [sem: _3__36__0__0__g_depthHalf_sampleLod]
      _160 = _nearFarProj.x / max(1e-07f, _155.x);  // [sem: _3__36__0__0__g_depthHalf_sampleLod_derived]
      _164 = abs(_160 - _127);
      _165 = (_164 < _145);
      _169 = select(_165, _164, _145);
      // [sem: _3__36__0__0__g_depthHalf_sampleLod]
      _174 = __3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((((float)((int)(_139))) * _133) + TEXCOORD.x), _152), 0.0f);
      _177 = _nearFarProj.x / max(1e-07f, _174.x);  // [sem: _3__36__0__0__g_depthHalf_sampleLod_derived]
      _178 = min(min(_143, _160), _177);
      _179 = max(max(_144, _160), _177);
      _181 = abs(_177 - _127);
      _182 = (_181 < _169);
      _185 = select(_182, ((int)(uint)((int)(_174.x < 1e-07f))), select(_165, ((int)(uint)((int)(_155.x < 1e-07f))), _142));
      _187 = select(_182, _139, select(_165, 0, _146));
      _189 = select((_182 || _165), _149, _147);
      _190 = (int)(_148) + (int)(1);
      if (!(_190 == 2)) {
        _142 = _185;
        _143 = _178;
        _144 = _179;
        _145 = select(_182, _181, _169);
        _146 = _187;
        _147 = _189;
        _148 = _190;
        continue;
      }
      if (((_179 - _178) / _179) > ((max(0.0f, (_178 + -20000.0f)) * 0.0001f) + 0.1f)) {
        _246 = ((float)((int)(_187)));
        _247 = ((float)((int)(_189)));
      } else {
        _214 = (uint)(((_bufferSizeAndInvSize.x * ((float)((uint)((uint)(_124))))) + ((float)((uint)((uint)(_123))))) + ((float)((uint)((uint)(((int)((uint)((uint)(_frameNumber.x)) * (uint)(11))) & 1023)))));
        _215 = (uint)((uint)(_214)) >> 1;
        _217 = (uint)((uint)(_214)) >> 3;
        _229 = (float)((uint)((uint)(_214)));
        _232 = 0.33676624f / sqrt(_229 + -0.3f);
        _237 = ((((float)((uint)((uint)(((int)((uint)((uint)(_215)) * (uint)(-1029531031))) ^ _217)))) * 2.3283064e-10f) + -0.5f) * ((_229 * 0.7548776f) + _232);
        _238 = ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_215)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _217)))) * 2.3283064e-10f) + -0.5f) * ((_229 * 0.56984025f) + _232);
        _246 = ((-0.5f - floor(_237)) + _237);
        _247 = ((-0.5f - floor(_238)) + _238);
      }
      _250 = (_246 * _133) + TEXCOORD.x;
      _251 = (_247 * _134) + TEXCOORD.y;
      _253 = __3__36__0__0__g_texSkyInscatter.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_250, _251), 0.0f);  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod]
      _258 = __3__36__0__0__g_texSkyExtinction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_250, _251), 0.0f);  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod]
      // RenoDX: >>> [Patch: AtmospherePairedDepthValidation] [Version: 2.03.00]
      // Description: Keeps the native atmospheric selection when its stored depth supports
      // the foreground pixel. Unsupported selections search the existing parity-directed
      // footprint for a paired-depth match. If none exists, retain the native selection
      // rather than treating missing support as an atmosphere-free foreground pixel.
      // Native sky selection, froxel composition and refraction tint remain unchanged.
      if (ATMOSPHERIC_FOLIAGE_FLICKER_FIX != 0.0f && _70 >= 1e-07f && _70 != 1.0f) {
        bool renodx_selected_valid = false;
        if (isfinite(_253.a) && _253.a >= 1e-07f) {
          const float renodx_selected_depth = _nearFarProj.x / max(1e-07f, _253.a);
          const float renodx_minimum_depth = min(_127, renodx_selected_depth);
          const float renodx_maximum_depth = max(_127, renodx_selected_depth);
          const float renodx_tolerance = 0.1f + max(0.0f, renodx_minimum_depth - 20000.0f) * 0.0001f;
          renodx_selected_valid =
              (renodx_maximum_depth - renodx_minimum_depth) / renodx_maximum_depth <= renodx_tolerance;
        }
        if (!renodx_selected_valid) {
          const int2 renodx_direction = (int2(SV_Position.xy) % 2) * 2 - 1;
          const float2 renodx_texel_step = 2.0f / _bufferSizeAndInvSize.xy;
          float3 renodx_radiance = 0.0f;
          float3 renodx_transmittance = 1.0f;
          float renodx_best_depth_error = 3.4028235e+38f;
          bool renodx_valid = false;
          [unroll] for (int renodx_y = 0; renodx_y < 2; ++renodx_y) {
            [unroll] for (int renodx_x = 0; renodx_x < 2; ++renodx_x) {
              const float2 renodx_uv = TEXCOORD.xy
                  + float2(renodx_x * renodx_direction.x, renodx_y * renodx_direction.y) * renodx_texel_step;
              const float4 renodx_pair = __3__36__0__0__g_texSkyInscatter.SampleLevel(
                  __0__4__0__0__g_staticPointClamp, renodx_uv, 0.0f);
              if (isfinite(renodx_pair.a) && renodx_pair.a >= 1e-07f) {
                const float renodx_sample_depth = _nearFarProj.x / max(1e-07f, renodx_pair.a);
                const float renodx_minimum_depth = min(_127, renodx_sample_depth);
                const float renodx_maximum_depth = max(_127, renodx_sample_depth);
                const float renodx_relative_error = (renodx_maximum_depth - renodx_minimum_depth) / renodx_maximum_depth;
                const float renodx_tolerance = 0.1f + max(0.0f, renodx_minimum_depth - 20000.0f) * 0.0001f;
                const float renodx_depth_error = abs(renodx_sample_depth - _127);
                if (renodx_relative_error <= renodx_tolerance
                    && (!renodx_valid || renodx_depth_error < renodx_best_depth_error)) {
                  renodx_valid = true;
                  renodx_best_depth_error = renodx_depth_error;
                  renodx_radiance = renodx_pair.rgb;
                  renodx_transmittance = __3__36__0__0__g_texSkyExtinction.SampleLevel(
                      __0__4__0__0__g_staticPointClamp, renodx_uv, 0.0f).rgb;
                }
              }
            }
          }
          if (renodx_valid) {
            _253 = float4(renodx_radiance, 0.0f);
            _258 = float4(renodx_transmittance, 0.0f);
          }
        }
      }
      // RenoDX: <<< [Patch: AtmospherePairedDepthValidation]
      _284 = (-0.0f - min(0.0f, (-0.0f - _253.x)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _285 = (-0.0f - min(0.0f, (-0.0f - _253.y)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _286 = (-0.0f - min(0.0f, (-0.0f - _253.z)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
      _287 = (-0.0f - min(0.0f, (-0.0f - _258.x)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      _288 = (-0.0f - min(0.0f, (-0.0f - _258.y)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      _289 = (-0.0f - min(0.0f, (-0.0f - _258.z)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
      _290 = ((int)(uint)((int)(_128 && (_185 == 0))));
      break;
    }
  } else {
    _284 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
    _285 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
    _286 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
    _287 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
    _288 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
    _289 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
    _290 = 0;
  }
  _291 = _112 / _120;
  _292 = _113 / _120;
  _293 = _114 / _120;
  _297 = _renderFlags.z * 0.017453292f;
  if ((_sunDirection.y > 0.0f) || ((!(_sunDirection.y > 0.0f)) && (_sunDirection.y > _moonDirection.y))) {
    _312 = _sunDirection.x;
    _313 = _sunDirection.y;
    _314 = _sunDirection.z;
  } else {
    _312 = _moonDirection.x;
    _313 = _moonDirection.y;
    _314 = _moonDirection.z;
  }
  _315 = sin(_297);
  _316 = cos(_297);
  _327 = mad(_316, (_viewRelative[1].x), ((_viewRelative[0].x) * _315));
  _329 = mad(_316, (_viewRelative[1].y), ((_viewRelative[0].y) * _315));
  _331 = mad(_316, (_viewRelative[1].z), ((_viewRelative[0].z) * _315));
  _334 = (_313 * _293) - (_314 * _292);
  _337 = (_314 * _291) - (_312 * _293);
  _340 = (_312 * _292) - (_313 * _291);
  _342 = rsqrt(dot(float3(_334, _337, _340), float3(_334, _337, _340)));  // [sem: invLength]
  _343 = _342 * _334;
  _344 = _342 * _337;
  _345 = _342 * _340;
  _346 = dot(float3(_327, _329, _331), float3(_343, _344, _345));
  _350 = (_344 * _293) - (_345 * _292);
  _353 = (_345 * _291) - (_343 * _293);
  _356 = (_343 * _292) - (_344 * _291);
  _358 = rsqrt(dot(float3(_350, _353, _356), float3(_350, _353, _356)));  // [sem: invLength]
  _362 = dot(float3(_327, _329, _331), float3((_350 * _358), (_353 * _358), (_356 * _358)));
  _367 = ((((_362 * _362) + (_346 * _346)) * 0.5f) + -1.0f) * _renderFlags.y;
  _387 = (uint)(((_bufferSizeAndInvSize.x * SV_Position.y) + SV_Position.x) + ((float)((uint)((uint)(((int)((uint)((uint)(_frameNumber.x)) * (uint)(101))) & 1023)))));
  _388 = (uint)((uint)(_387)) >> 1;
  _390 = (uint)((uint)(_387)) >> 3;
  _402 = (float)((uint)((uint)(_387)));
  _405 = 0.33676624f / sqrt(_402 + -0.3f);
  _410 = ((((float)((uint)((uint)(((int)((uint)((uint)(_388)) * (uint)(-1029531031))) ^ _390)))) * 2.3283064e-10f) + -0.5f) * ((_402 * 0.7548776f) + _405);
  _411 = ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_388)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _390)))) * 2.3283064e-10f) + -0.5f) * ((_402 * 0.56984025f) + _405);
  _415 = (float)((uint)((uint)(_frameNumber.x & 1023)));
  _427 = max(0.0f, (_volumeSize.z + -48.0f));
  _428 = max(0.0f, _120);
  if (!(_428 <= 128.0f)) {
    if (!(_427 <= 0.0f)) {
      _449 = ((log2((((_428 + -128.0f) * 0.0078125f) * (exp2(_427 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
    } else {
      _449 = 48.0f;
    }
  } else {
    _449 = (log2((_428 * 0.04351966f) + 1.0f) * 17.673004f);
  }
  // [sem: _3__36__0__0__g_texFroxel_sampleLod]
  _481 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(min((1.0f - ((((float)((bool)((_bufferSizeAndInvSize.x - (_volumeSize.x * 4.0f)) > 0.0f))) + 0.5f) / _volumeSize.x)), ((((-0.5f - floor(_410)) + _410) / _volumeSize.x) + TEXCOORD.x)), min((1.0f - ((((float)((bool)((_bufferSizeAndInvSize.y - (_volumeSize.y * 4.0f)) > 0.0f))) + 0.5f) / _volumeSize.y)), ((((-0.5f - floor(_411)) + _411) / _volumeSize.y) + TEXCOORD.y)), ((_449 - frac(frac(dot(float2(((_415 * 32.665f) + SV_Position.x), ((_415 * 11.815f) + SV_Position.y)), float2(0.06711056f, 0.00583715f))) * 52.982918f)) / _volumeSize.z)), 0.0f);
  _486 = max(0.01f, _70);
  _514 = mad((_projToPrevProj[3].z), _486, mad((_projToPrevProj[3].y), _74, ((_projToPrevProj[3].x) * _72))) + (_projToPrevProj[3].w);
  _517 = ((mad((_projToPrevProj[0].z), _486, mad((_projToPrevProj[0].y), _74, ((_projToPrevProj[0].x) * _72))) + (_projToPrevProj[0].w)) / _514) - _72;
  _518 = ((mad((_projToPrevProj[1].z), _486, mad((_projToPrevProj[1].y), _74, ((_projToPrevProj[1].x) * _72))) + (_projToPrevProj[1].w)) / _514) - _74;
  _524 = dot(float3(_287, _288, _289), float3(0.212671f, 0.71516f, 0.072169f)) * _481.w;
  _527 = saturate(1.0f - (sqrt((_518 * _518) + (_517 * _517)) * 20.0f));  // [sem: expr_sat]
  _539 = _481.w * select((_290 != 0), 0.0f, 1.0f);
  _540 = _539 * _287;
  _541 = _539 * _288;
  _542 = _539 * _289;
  _543 = (((((_367 * _287) + 1.0f) * _284) * _481.w) + _481.x) * _67;
  _544 = (((((_367 * _288) + 1.0f) * _285) * _481.w) + _481.y) * _68;
  _545 = (((((_367 * _289) + 1.0f) * _286) * _481.w) + _481.z) * _69;
  if (dot(float3(_543, _544, _545), float3(0.212671f, 0.71516f, 0.072169f)) < (_exposure2.x * 0.005f)) {
    if (dot(float3(_540, _541, _542), float3(0.212671f, 0.71516f, 0.072169f)) > 0.99f) {
      if (true) discard;
    }
  }
  SV_Target.x = _543;
  SV_Target.y = _544;
  SV_Target.z = _545;
  SV_Target.w = ((_527 + _524) - (_527 * _524));
  SV_Target_1.x = _540;
  SV_Target_1.y = _541;
  SV_Target_1.z = _542;
  SV_Target_1.w = 0.0f;
  OutputSignature output_signature = { SV_Target, SV_Target_1 };
  return output_signature;
}
