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
  float _70;
  float _71;
  float _72;
  bool _73;
  float _74;
  float _75;
  int _169;
  float _170;
  float _171;
  float _172;
  int _173;
  int _174;
  int _175;
  float _273;
  float _274;
  float _311;
  float _312;
  float _313;
  float _314;
  float _315;
  float _316;
  int _317;
  float _339;
  float _340;
  float _341;
  float _473;
  float _532;
  float _553;
  float _554;
  float _555;
  float _556;
  int _32;
  uint2 _39;
  float _44;
  float _58;
  float _59;
  float _60;
  float _61;
  float _62;
  float _63;
  float _64;
  float _77;
  float _79;
  float _80;
  float _82;
  float _83;
  float _84;
  float _85;
  float _87;
  float _88;
  float _89;
  float _90;
  float _92;
  float _93;
  float _94;
  float _95;
  float _97;
  float _98;
  float _99;
  float _100;
  float _102;
  float _106;
  float _110;
  float _114;
  float _116;
  float _117;
  float _118;
  float _119;
  float _125;
  float _126;
  float _134;
  float _135;
  float _136;
  float _137;
  float _143;
  uint _150;
  uint _151;
  float _153;
  float _154;
  bool _155;
  float _158;
  float _159;
  float _160;
  float _161;
  int _166;
  int _176;
  float _179;
  float _182;
  float _185;
  float _187;
  float _191;
  bool _192;
  float _196;
  float _201;
  float _204;
  float _205;
  float _206;
  float _208;
  bool _209;
  int _212;
  int _214;
  int _216;
  int _217;
  int _236;
  uint _241;
  int _242;
  int _244;
  float _256;
  float _259;
  float _264;
  float _265;
  float _277;
  float _278;
  float4 _280;
  float4 _285;
  float _318;
  float _319;
  float _320;
  float _322;
  float _323;
  float _324;
  float _326;
  float _330;
  float _333;
  float _334;
  float _336;
  float _337;
  float _342;
  float _343;
  float _345;
  float _346;
  float _348;
  float _349;
  float _351;
  float _352;
  float _354;
  float _356;
  float _358;
  float _361;
  float _364;
  float _367;
  float _369;
  float _370;
  float _371;
  float _372;
  float _373;
  float _377;
  float _380;
  float _383;
  float _385;
  float _389;
  float _394;
  float _402;
  int _406;
  uint _411;
  int _412;
  int _414;
  float _426;
  float _429;
  float _434;
  float _435;
  float _439;
  float _447;
  float _449;
  float _451;
  float _452;
  float _479;
  float _480;
  float _486;
  float _501;
  float _502;
  float4 _505;
  float _511;
  float4 _535;
  float _557;
  float _559;
  float _560;
  float _561;
  float _563;
  float _564;
  float _565;
  float _567;
  float _568;
  float _569;
  float _571;
  float _572;
  float _573;
  float _585;
  float _588;
  float _589;
  float _595;
  float _598;
  float _614;
  float _615;
  float _616;
  float _619;
  float _620;
  float _621;
  float _622;
  float _624;
  int __loop_jump_target = -1;
  _20 = (int)(SV_Position.x);
  _21 = (int)(SV_Position.y);
  _23 = __3__36__0__0__g_depth.Load(int3(_20, _21, 0));  // [sem: _3__36__0__0__g_depth_load]
  if ((!(_23.x < 1e-07f)) && (!(_23.x == 1.0f))) {
    _32 = (((uint2)(__3__36__0__0__g_stencil.Load(int3(_20, _21, 0)))).x) & 127;
    [branch]
    if (_32 == 10) {
      if (true) discard;
      _70 = 1.0f;
      _71 = 1.0f;
      _72 = 1.0f;
      _73 = false;
      _74 = 0.0f;
      _75 = _23.x;
    } else {
      [branch]
      if (_32 == 24) {
        _39 = __3__36__0__0__g_depthOpaqueTintColorRefracted.Load(int3(_20, _21, 0));  // [sem: _3__36__0__0__g_depthOpaqueTintColorRefracted_load]
        _44 = ((float)((uint)((uint)(_39.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthOpaqueTintColorRefracted_load_derived]
        _58 = ((float)((uint)((uint)((uint)((uint)(_39.y)) >> 24)))) * 0.003921569f;  // [sem: _3__36__0__0__g_depthOpaqueTintColorRefracted_load_derived]
        _59 = saturate(((float)((uint)((uint)(((uint)((uint)(_39.y)) >> 16) & 255)))) * 0.003921569f);  // [sem: expr_sat]
        _60 = saturate(((float)((uint)((uint)(((uint)((uint)(_39.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: expr_sat]
        _61 = saturate(((float)((uint)((uint)(_39.y & 255)))) * 0.003921569f);  // [sem: expr_sat]
        _62 = _59 * _59;
        _63 = _60 * _60;
        _64 = _61 * _61;
        if ((_44 < 1e-07f) || (_44 == 1.0f)) {
          if (true) discard;
          _70 = _62;
          _71 = _63;
          _72 = _64;
          _73 = true;
          _74 = _58;
          _75 = _44;
        } else {
          _70 = _62;
          _71 = _63;
          _72 = _64;
          _73 = true;
          _74 = _58;
          _75 = _44;
        }
      } else {
        _70 = 1.0f;
        _71 = 1.0f;
        _72 = 1.0f;
        _73 = false;
        _74 = 0.0f;
        _75 = _23.x;
      }
    }
  } else {
    _70 = 1.0f;
    _71 = 1.0f;
    _72 = 1.0f;
    _73 = false;
    _74 = 0.0f;
    _75 = _23.x;
  }
  _77 = (TEXCOORD.x * 2.0f) + -1.0f;
  _79 = 1.0f - (TEXCOORD.y * 2.0f);
  _80 = max(1e-07f, _75);
  _82 = _invViewProjRelative[0].x;
  _83 = _invViewProjRelative[1].x;
  _84 = _invViewProjRelative[2].x;
  _85 = _invViewProjRelative[3].x;
  _87 = _invViewProjRelative[0].y;
  _88 = _invViewProjRelative[1].y;
  _89 = _invViewProjRelative[2].y;
  _90 = _invViewProjRelative[3].y;
  _92 = _invViewProjRelative[0].z;
  _93 = _invViewProjRelative[1].z;
  _94 = _invViewProjRelative[2].z;
  _95 = _invViewProjRelative[3].z;
  _97 = _invViewProjRelative[0].w;
  _98 = _invViewProjRelative[1].w;
  _99 = _invViewProjRelative[2].w;
  _100 = _invViewProjRelative[3].w;
  _102 = mad(_87, _79, (_82 * _77));
  _106 = mad(_88, _79, (_83 * _77));
  _110 = mad(_89, _79, (_84 * _77));
  _114 = mad(_90, _79, (_85 * _77));
  _116 = mad(_95, _80, _114) + _100;
  _117 = (mad(_92, _80, _102) + _97) / _116;
  _118 = (mad(_93, _80, _106) + _98) / _116;
  _119 = (mad(_94, _80, _110) + _99) / _116;
  _125 = sqrt(((_118 * _118) + (_117 * _117)) + (_119 * _119));
  _126 = max(1e-07f, _23.x);  // [sem: _3__36__0__0__g_depth_load_derived]
  _134 = mad(_95, _126, _114) + _100;
  _135 = (mad(_92, _126, _102) + _97) / _134;
  _136 = (mad(_93, _126, _106) + _98) / _134;
  _137 = (mad(_94, _126, _110) + _99) / _134;
  _143 = sqrt(((_136 * _136) + (_135 * _135)) + (_137 * _137));
  if ((_125 > 128.0f) && ((_143 > 128.0f) || (!_73))) {
    _150 = (uint)(SV_Position.x);
    _151 = (uint)(SV_Position.y);
    _153 = _nearFarProj.x;
    _154 = _153 / _80;
    _155 = (_75 < 1e-07f);
    _158 = _bufferSizeAndInvSize.x;
    _159 = _bufferSizeAndInvSize.y;
    _160 = 2.0f / _158;
    _161 = 2.0f / _159;
    _166 = (int)((int)((int)(_150) % (int)(2)) << 1) + (int)(-1);
    _169 = ((int)(uint)(_155));
    _170 = _154;
    _171 = _154;
    _172 = _154;
    _173 = 0;
    _174 = 0;
    _175 = 0;
    while(true) {
      _176 = (int)(_175) * (int)((int)((int)((int)(_151) % (int)(2)) << 1) + (int)(-1));
      _179 = (((float)((int)(_176))) * _161) + TEXCOORD.y;
      _182 = __3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(TEXCOORD.x, _179), 0.0f);  // [sem: _3__36__0__0__g_depthHalf_sampleLod]
      _185 = _nearFarProj.x;
      _187 = _185 / max(1e-07f, _182.x);
      _191 = abs(_187 - _154);
      _192 = (_191 < _172);
      _196 = select(_192, _191, _172);
      // [sem: _3__36__0__0__g_depthHalf_sampleLod]
      _201 = __3__36__0__0__g_depthHalf.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(((((float)((int)(_166))) * _160) + TEXCOORD.x), _179), 0.0f);
      _204 = _185 / max(1e-07f, _201.x);
      _205 = min(min(_170, _187), _204);
      _206 = max(max(_171, _187), _204);
      _208 = abs(_204 - _154);
      _209 = (_208 < _196);
      _212 = select(_209, ((int)(uint)((int)(_201.x < 1e-07f))), select(_192, ((int)(uint)((int)(_182.x < 1e-07f))), _169));
      _214 = select(_209, _166, select(_192, 0, _173));
      _216 = select((_209 || _192), _176, _174);
      _217 = (int)(_175) + (int)(1);
      if (!(_217 == 2)) {
        _169 = _212;
        _170 = _205;
        _171 = _206;
        _172 = select(_209, _208, _196);
        _173 = _214;
        _174 = _216;
        _175 = _217;
        continue;
      }
      break;
      break;
    }
    if (((_206 - _205) / _206) > ((max(0.0f, (_205 + -20000.0f)) * 0.0001f) + 0.1f)) {
      _273 = ((float)((int)(_214)));
      _274 = ((float)((int)(_216)));
    } else {
      _236 = _frameNumber.x;
      _241 = (uint)(((_158 * ((float)((uint)((uint)(_151))))) + ((float)((uint)((uint)(_150))))) + ((float)((uint)((uint)(((int)((uint)((uint)(_236)) * (uint)(11))) & 1023)))));
      _242 = (uint)((uint)(_241)) >> 1;
      _244 = (uint)((uint)(_241)) >> 3;
      _256 = (float)((uint)((uint)(_241)));
      _259 = 0.33676624f / sqrt(_256 + -0.3f);
      _264 = ((((float)((uint)((uint)(((int)((uint)((uint)(_242)) * (uint)(-1029531031))) ^ _244)))) * 2.3283064e-10f) + -0.5f) * ((_256 * 0.7548776f) + _259);
      _265 = ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_242)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _244)))) * 2.3283064e-10f) + -0.5f) * ((_256 * 0.56984025f) + _259);
      _273 = ((-0.5f - floor(_264)) + _264);
      _274 = ((-0.5f - floor(_265)) + _265);
    }
    _277 = (_273 * _160) + TEXCOORD.x;
    _278 = (_274 * _161) + TEXCOORD.y;
    _280 = __3__36__0__0__g_texSkyInscatter.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_277, _278), 0.0f);  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod]
    _285 = __3__36__0__0__g_texSkyExtinction.SampleLevel(__0__4__0__0__g_staticPointClamp, float2(_277, _278), 0.0f);  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod]
    // RenoDX: >>> [Patch: AtmospherePairedDepthValidation] [Version: 2.03.00]
    // Description: Keeps the native atmospheric selection when its stored depth supports
    // the foreground pixel. Unsupported selections search the existing parity-directed
    // footprint for a paired-depth match. If none exists, retain the native selection
    // rather than treating missing support as an atmosphere-free foreground pixel.
    // A zero (sky) tag maps to the game's sky distance, so far geometry keeps a sky
    // pair where the game's own far tolerance already mixes them (beyond about 29 km).
    // Native sky selection, froxel composition and refraction tint remain unchanged.
    if (ATMOSPHERIC_FOLIAGE_FLICKER_FIX != 0.0f && _75 >= 1e-07f && _75 != 1.0f) {
      bool renodx_selected_valid = false;
      if (isfinite(_280.a) && _280.a >= 0.0f) {
        const float renodx_selected_depth = _nearFarProj.x / max(1e-07f, _280.a);
        const float renodx_minimum_depth = min(_154, renodx_selected_depth);
        const float renodx_maximum_depth = max(_154, renodx_selected_depth);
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
            if (isfinite(renodx_pair.a) && renodx_pair.a >= 0.0f) {
              const float renodx_sample_depth = _nearFarProj.x / max(1e-07f, renodx_pair.a);
              const float renodx_minimum_depth = min(_154, renodx_sample_depth);
              const float renodx_maximum_depth = max(_154, renodx_sample_depth);
              const float renodx_relative_error = (renodx_maximum_depth - renodx_minimum_depth) / renodx_maximum_depth;
              const float renodx_tolerance = 0.1f + max(0.0f, renodx_minimum_depth - 20000.0f) * 0.0001f;
              const float renodx_depth_error = abs(renodx_sample_depth - _154);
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
          _280 = float4(renodx_radiance, 0.0f);
          _285 = float4(renodx_transmittance, 0.0f);
        }
      }
    }
    // RenoDX: <<< [Patch: AtmospherePairedDepthValidation]
    _311 = (-0.0f - min(0.0f, (-0.0f - _280.x)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
    _312 = (-0.0f - min(0.0f, (-0.0f - _280.y)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
    _313 = (-0.0f - min(0.0f, (-0.0f - _280.z)));  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
    _314 = (-0.0f - min(0.0f, (-0.0f - _285.x)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
    _315 = (-0.0f - min(0.0f, (-0.0f - _285.y)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
    _316 = (-0.0f - min(0.0f, (-0.0f - _285.z)));  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
    _317 = ((int)(uint)((int)(_155 && (_212 == 0))));
  } else {
    _311 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
    _312 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
    _313 = 0.0f;  // [sem: _3__36__0__0__g_texSkyInscatter_sampleLod_derived]
    _314 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
    _315 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
    _316 = 1.0f;  // [sem: _3__36__0__0__g_texSkyExtinction_sampleLod_derived]
    _317 = 0;
  }
  _318 = _117 / _125;
  _319 = _118 / _125;
  _320 = _119 / _125;
  _322 = _renderFlags.y;
  _323 = _renderFlags.z;
  _324 = _323 * 0.017453292f;
  _326 = _sunDirection.y;
  bool __branch_chain_310;
  if (_326 > 0.0f) {
    __branch_chain_310 = true;
  } else {
    _330 = _moonDirection.y;
    if (_326 > _330) {
      __branch_chain_310 = true;
    } else {
      __branch_chain_310 = false;
    }
  }
  if (__branch_chain_310) {
    _333 = _sunDirection.x;
    _334 = _sunDirection.z;
    _339 = _333;
    _340 = _326;
    _341 = _334;
  } else {
    _336 = _moonDirection.x;
    _337 = _moonDirection.z;
    _339 = _336;
    _340 = _330;
    _341 = _337;
  }
  _342 = sin(_324);
  _343 = cos(_324);
  _345 = _viewRelative[0].x;
  _346 = _viewRelative[1].x;
  _348 = _viewRelative[0].y;
  _349 = _viewRelative[1].y;
  _351 = _viewRelative[0].z;
  _352 = _viewRelative[1].z;
  _354 = mad(_343, _346, (_345 * _342));
  _356 = mad(_343, _349, (_348 * _342));
  _358 = mad(_343, _352, (_351 * _342));
  _361 = (_340 * _320) - (_341 * _319);
  _364 = (_341 * _318) - (_339 * _320);
  _367 = (_339 * _319) - (_340 * _318);
  _369 = rsqrt(dot(float3(_361, _364, _367), float3(_361, _364, _367)));  // [sem: invLength]
  _370 = _369 * _361;
  _371 = _369 * _364;
  _372 = _369 * _367;
  _373 = dot(float3(_354, _356, _358), float3(_370, _371, _372));
  _377 = (_371 * _320) - (_372 * _319);
  _380 = (_372 * _318) - (_370 * _320);
  _383 = (_370 * _319) - (_371 * _318);
  _385 = rsqrt(dot(float3(_377, _380, _383), float3(_377, _380, _383)));  // [sem: invLength]
  _389 = dot(float3(_354, _356, _358), float3((_377 * _385), (_380 * _385), (_383 * _385)));
  _394 = ((((_389 * _389) + (_373 * _373)) * 0.5f) + -1.0f) * _322;
  _402 = _bufferSizeAndInvSize.x;
  _406 = _frameNumber.x;
  _411 = (uint)(((_402 * SV_Position.y) + SV_Position.x) + ((float)((uint)((uint)(((int)((uint)((uint)(_406)) * (uint)(101))) & 1023)))));
  _412 = (uint)((uint)(_411)) >> 1;
  _414 = (uint)((uint)(_411)) >> 3;
  _426 = (float)((uint)((uint)(_411)));
  _429 = 0.33676624f / sqrt(_426 + -0.3f);
  _434 = ((((float)((uint)((uint)(((int)((uint)((uint)(_412)) * (uint)(-1029531031))) ^ _414)))) * 2.3283064e-10f) + -0.5f) * ((_426 * 0.7548776f) + _429);
  _435 = ((((float)((uint)((uint)(((int)((uint)((uint)(((int)((uint)((uint)(_412)) * (uint)(1103515245))) ^ 1)) * (uint)(1103515245))) ^ _414)))) * 2.3283064e-10f) + -0.5f) * ((_426 * 0.56984025f) + _429);
  _439 = (float)((uint)((uint)(_406 & 1023)));
  _447 = frac(frac(dot(float2(((_439 * 32.665f) + SV_Position.x), ((_439 * 11.815f) + SV_Position.y)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
  _449 = _volumeSize.z;
  _451 = max(0.0f, (_449 + -48.0f));
  _452 = max(0.0f, _143);
  if (!(_452 <= 128.0f)) {
    if (!(_451 <= 0.0f)) {
      _473 = ((log2((((_452 + -128.0f) * 0.0078125f) * (exp2(_451 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
    } else {
      _473 = 48.0f;
    }
  } else {
    _473 = (log2((_452 * 0.04351966f) + 1.0f) * 17.673004f);
  }
  _479 = _volumeSize.x;
  _480 = _volumeSize.y;
  _486 = _bufferSizeAndInvSize.y;
  _501 = min((1.0f - ((((float)((bool)((_402 - (_479 * 4.0f)) > 0.0f))) + 0.5f) / _479)), ((((-0.5f - floor(_434)) + _434) / _479) + TEXCOORD.x));
  _502 = min((1.0f - ((((float)((bool)((_486 - (_480 * 4.0f)) > 0.0f))) + 0.5f) / _480)), ((((-0.5f - floor(_435)) + _435) / _480) + TEXCOORD.y));
  // [sem: _3__36__0__0__g_texFroxel_sampleLod]
  _505 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_501, _502, ((_473 - _447) / _449)), 0.0f);
  [branch]
  if (_73) {
    _511 = max(0.0f, _125);
    if (!(_511 <= 128.0f)) {
      if (!(_451 <= 0.0f)) {
        _532 = ((log2((((_511 + -128.0f) * 0.0078125f) * (exp2(_451 * 0.056583475f) + -1.0f)) + 1.0f) * 17.673004f) + 48.0f);
      } else {
        _532 = 48.0f;
      }
    } else {
      _532 = (log2((_511 * 0.04351966f) + 1.0f) * 17.673004f);
    }
    // [sem: _3__36__0__0__g_texFroxel_sampleLod]
    _535 = __3__36__0__0__g_texFroxel.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_501, _502, ((_532 - _447) / _449)), 0.0f);
    _553 = _535.w;
    _554 = ((_74 * _70) * max(0.0f, (_535.x - _505.x)));
    _555 = ((_74 * _71) * max(0.0f, (_535.y - _505.y)));
    _556 = ((_74 * _72) * max(0.0f, (_535.z - _505.z)));
  } else {
    _553 = _505.w;
    _554 = 0.0f;
    _555 = 0.0f;
    _556 = 0.0f;
  }
  _557 = max(0.01f, _75);
  _559 = _projToPrevProj[0].x;
  _560 = _projToPrevProj[1].x;
  _561 = _projToPrevProj[3].x;
  _563 = _projToPrevProj[0].y;
  _564 = _projToPrevProj[1].y;
  _565 = _projToPrevProj[3].y;
  _567 = _projToPrevProj[0].z;
  _568 = _projToPrevProj[1].z;
  _569 = _projToPrevProj[3].z;
  _571 = _projToPrevProj[0].w;
  _572 = _projToPrevProj[1].w;
  _573 = _projToPrevProj[3].w;
  _585 = mad(_569, _557, mad(_565, _79, (_561 * _77))) + _573;
  _588 = ((mad(_567, _557, mad(_563, _79, (_559 * _77))) + _571) / _585) - _77;
  _589 = ((mad(_568, _557, mad(_564, _79, (_560 * _77))) + _572) / _585) - _79;
  _595 = dot(float3(_314, _315, _316), float3(0.212671f, 0.71516f, 0.072169f)) * _505.w;
  _598 = saturate(1.0f - (sqrt((_589 * _589) + (_588 * _588)) * 20.0f));  // [sem: expr_sat]
  _614 = ((((_311 * _70) * ((_394 * _314) + 1.0f)) * _553) + _505.x) + _554;
  _615 = ((((_312 * _71) * ((_394 * _315) + 1.0f)) * _553) + _505.y) + _555;
  _616 = ((((_313 * _72) * ((_394 * _316) + 1.0f)) * _553) + _505.z) + _556;
  _619 = _505.w * select((_317 != 0), 0.0f, 1.0f);
  _620 = _619 * _314;
  _621 = _619 * _315;
  _622 = _619 * _316;
  _624 = _exposure2.x;
  if (dot(float3(_614, _615, _616), float3(0.212671f, 0.71516f, 0.072169f)) < (_624 * 0.005f)) {
    if (dot(float3(_620, _621, _622), float3(0.212671f, 0.71516f, 0.072169f)) > 0.99f) {
      if (true) discard;
    }
  }
  SV_Target.x = _614;
  SV_Target.y = _615;
  SV_Target.z = _616;
  SV_Target.w = ((_598 + _595) - (_598 * _595));
  SV_Target_1.x = _620;
  SV_Target_1.y = _621;
  SV_Target_1.z = _622;
  SV_Target_1.w = 0.0f;
  OutputSignature output_signature = { SV_Target, SV_Target_1 };
  return output_signature;
}
