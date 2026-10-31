// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports "../shared.h" for the effective RenoDX option gates and injected constants used below; Imports "../local-direct-lighting/local_light_common.hlsl" for the local-light color and attenuation helpers used below; Imports "../lighting/diffuse_brdf.hlsli" for the shared diffuse-BRDF helpers used below.
#include "../shared.h"
#include "../local-direct-lighting/local_light_common.hlsl"
#include "../lighting/diffuse_brdf.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]
struct ManyLightsData {
  float4 _position;
  float4 _color;
  uint2 _up;
  uint2 _look;
};


Texture2D<float4> __3__36__0__0__g_puddleMask : register(t136, space36);

Texture2D<float> __3__36__0__0__g_lightProfile : register(t58, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t155, space36);

StructuredBuffer<ManyLightsData> __3__37__0__0__g_manyLightsDataBuffer : register(t6, space37);

Texture2D<uint2> __3__36__0__0__g_manyLightsHitData : register(t193, space36);

Texture2D<uint> __3__36__0__0__g_tiledManyLightsMasks : register(t19, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t23, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t24, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t62, space36);

RWTexture2D<float4> __3__38__0__1__g_sceneDiffuseUAV : register(u4, space38);

RWTexture2D<float4> __3__38__0__1__g_specularResultUAV : register(u7, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b18, space35) {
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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b29, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__TileConstantBuffer : register(b28, space35) {
  struct {
    uint4 g_tileIndex[4096];
  } __3__35__0__0__TileConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__TileConstantBuffer_raw[4096] : packoffset(c0);
  uint4 __3__35__0__0__TileConstantBuffer_raw_uint[4096] : packoffset(c0);
};

cbuffer __3__1__0__0__RenderVoxelConstants : register(b0, space1) {
  float4 _lightingParams : packoffset(c000.x);
  float4 _tiledRadianceCacheParams : packoffset(c001.x);
};

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

[numthreads(16, 16, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  int _24;
  int _25;
  int4 _33;
  int _43;
  int _47;
  uint _53;
  uint _55;
  half _328;
  half _332;
  bool _333;
  bool _338;
  half _339;
  bool _342;
  half _343;
  bool _344;
  float _355;
  half _366;
  float _416;
  float _417;
  float _418;
  float _539;
  float _540;
  float _541;
  float _681;
  float _682;
  float _683;
  float _684;
  float _738;
  float _739;
  float _740;
  float _763;
  float _794;
  float _795;
  float _796;
  uint _70;
  float _74;
  int _79;
  int _80;
  float _83;
  float _92;
  float _93;
  float _95;
  float _97;
  float _133;
  float _134;
  float _135;
  float _136;
  float _143;
  uint4 _145;
  float4 _151;
  half _160;
  half _164;
  half _169;
  half _178;
  uint _190;
  float _201;
  float _202;
  float _203;
  float _205;
  half _209;
  half _210;
  half _211;
  half _214;
  half _215;
  float _220;
  float _221;
  float _225;
  float _227;
  float _234;
  float _235;
  float _236;
  float _238;
  float _241;
  float _242;
  float _243;
  float _244;
  float _251;
  float _252;
  float _253;
  half _265;
  half _266;
  half _267;
  half _269;
  half _276;
  half _277;
  half _278;
  half _297;
  half _298;
  half _299;
  half _300;
  half _301;
  int _303;
  half _308;
  int _312;
  bool _329;
  bool _346;
  bool _348;
  float _356;
  float _357;
  float _358;
  half _372;
  float _385;
  float _386;
  float _387;
  float _396;
  float _397;
  float _398;
  float _399;
  float _402;
  float _407;
  float _408;
  float _409;
  float _411;
  float _419;
  float _420;
  float _421;
  float _423;
  float _424;
  float _425;
  uint2 _427;
  int _437;
  float _440;
  float _441;
  float _442;
  float _444;
  float _445;
  float _446;
  float _447;
  int _449;
  int _450;
  int _452;
  int _453;
  float _456;
  float _457;
  float _458;
  float _464;
  float _465;
  float _466;
  float _467;
  float _468;
  float _473;
  float _474;
  float _475;
  float _476;
  float _478;
  float _482;
  float _483;
  float _484;
  float _486;
  float _487;
  float _488;
  float _489;
  float _499;
  float _502;
  float _510;
  bool _513;
  bool _514;
  bool _515;
  bool _516;
  float _533;
  float _559;
  float _560;
  float _563;
  float _565;
  float _570;
  float _577;
  float _578;
  float _579;
  float _580;
  float _581;
  float _582;
  float _583;
  float _584;
  float _585;
  float _586;
  float _587;
  float _591;
  float _592;
  float _593;
  float _594;
  float _598;
  float _599;
  float _600;
  float _608;
  float _612;
  float _613;
  float _614;
  float _616;
  float _617;
  float _618;
  float _619;
  float _620;
  float _621;
  float _622;
  float _624;
  float _625;
  float _626;
  float _627;
  float _628;
  float _629;
  float _631;
  float _633;
  float _634;
  float _638;
  float _639;
  float _641;
  float _644;
  float _645;
  float _653;
  float _654;
  float _666;
  float _670;
  float _692;
  float _693;
  float _695;
  float _698;
  float _699;
  float _707;
  float _719;
  float _723;
  float _730;
  float _742;
  float _743;
  float _744;
  float _745;
  float _749;
  float _766;
  float _767;
  float _768;
  float _769;
  float _770;
  float _776;
  float _786;
  float _787;
  float _788;
  float2 _801;
  float _813;
  float _814;
  float _815;
  float _816;
  float _822;
  float _825;
  float _838;
  float _839;
  float _840;
  float _853;
  float _854;
  float _855;
  float _856;
  int _17[4];
  _24 = (int)(SV_GroupID.x) & 3;
  _25 = (uint)((uint)(_24)) >> 1;
  _33 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 5))]);
  _17[0] = _33.x;
  _17[1] = _33.y;
  _17[2] = _33.z;
  _17[3] = _33.w;
  _43 = _17[(((uint)(SV_GroupID.x) >> 3) & 3)];
  _47 = select((((int)(SV_GroupID.x) & 4) == 0), _43, ((uint)((uint)(_43)) >> 16));
  _53 = (uint)((uint)((uint)((int)((int)(_24) - (int)((int)(_25) << 1)) << 4)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_47)) << 5)) & 8160));
  _55 = (uint)((uint)((uint)((int)(_25) << 4)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_47)) >> 3) & 8160));
  [branch]
  if (!(((((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((uint)((uint)(_53)) >> 5), ((uint)((uint)(_55)) >> 5), 0)))).x) & 1) == 0)) {
    if (_lightingParams.z > 0.0f) {
      _70 = __3__36__0__0__g_depthStencil.Load(int3(_53, _55, 0));  // [sem: _3__36__0__0__g_depthStencil_load]
      _74 = ((float)((uint)((uint)(_70.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
      if (!((_74 < 1e-07f) || (_74 == 1.0f))) {
        _79 = (uint)((uint)(_70.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _80 = _79 & 127;
        _83 = max(1e-07f, _74);
        _92 = _bufferSizeAndInvSize.z * (((float)((uint)((uint)(_53)))) + 0.5f);
        _93 = _bufferSizeAndInvSize.w * (((float)((uint)((uint)(_55)))) + 0.5f);
        _95 = (_92 * 2.0f) + -1.0f;
        _97 = 1.0f - (_93 * 2.0f);
        _133 = mad((_invViewProjRelative[3].z), _83, mad((_invViewProjRelative[3].y), _97, (_95 * (_invViewProjRelative[3].x)))) + (_invViewProjRelative[3].w);
        _134 = (mad((_invViewProjRelative[0].z), _83, mad((_invViewProjRelative[0].y), _97, (_95 * (_invViewProjRelative[0].x)))) + (_invViewProjRelative[0].w)) / _133;
        _135 = (mad((_invViewProjRelative[1].z), _83, mad((_invViewProjRelative[1].y), _97, (_95 * (_invViewProjRelative[1].x)))) + (_invViewProjRelative[1].w)) / _133;
        _136 = (mad((_invViewProjRelative[2].z), _83, mad((_invViewProjRelative[2].y), _97, (_95 * (_invViewProjRelative[2].x)))) + (_invViewProjRelative[2].w)) / _133;
        _143 = 1.0f / sqrt(((_135 * _135) + (_134 * _134)) + (_136 * _136));
        _145 = __3__36__0__0__g_baseColor.Load(int3(_53, _55, 0));  // [sem: _3__36__0__0__g_baseColor_load]
        _151 = __3__36__0__0__g_normal.Load(int3(_53, _55, 0));  // [sem: _3__36__0__0__g_normal_load]
        _160 = half(((float)((uint)((uint)(((uint)((uint)(_145.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _164 = half(((float)((uint)((uint)(_145.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _169 = half(((float)((uint)((uint)(((uint)((uint)(_145.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _178 = half(((float)((uint)((uint)(((uint)((uint)(_145.z)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _190 = (uint)((_151.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
        _201 = (saturate(_151.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
        _202 = (saturate(_151.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
        _203 = (saturate(_151.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
        _205 = rsqrt(dot(float3(_201, _202, _203), float3(_201, _202, _203)));  // [sem: invLength]
        _209 = half(_205 * _201);
        _210 = half(_205 * _202);
        _211 = half(_203 * _205);
        // [sem: _3__36__0__0__g_baseColor_load_derived]
        _214 = ((half)((half)(half(((float)((uint)((uint)(((uint)((uint)(_145.w)) >> 8) & 255)))) * 0.003921569f)) * 2.0h)) + -1.0h;
        _215 = ((half)((half)(half(((float)((uint)((uint)(_145.w & 255)))) * 0.003921569f)) * 2.0h)) + -1.0h;  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _220 = float(_214 + _215) * 0.5f;
        _221 = float(_214 - _215) * 0.5f;
        _225 = (1.0f - abs(_220)) - abs(_221);
        _227 = rsqrt(dot(float3(_220, _221, _225), float3(_220, _221, _225)));  // [sem: invLength]
        _234 = float(_209);
        _235 = float(_210);
        _236 = float(_211);
        _238 = select((_211 >= 0.0h), 1.0f, -1.0f);
        _241 = -0.0f - (1.0f / (_238 + _236));
        _242 = _235 * _241;
        _243 = _242 * _234;
        _244 = _238 * _234;
        _251 = float(half(_227 * _220));
        _252 = float(half(_227 * _221));
        _253 = float(half(_227 * _225));
        _265 = half(mad(_253, _234, mad(_252, _243, (_251 * (((_244 * _234) * _241) + 1.0f)))));
        _266 = half(mad(_253, _235, mad(_252, ((_242 * _235) + _238), ((_251 * _238) * _243))));
        _267 = half(mad(_253, _236, mad(_252, (-0.0f - _235), (-0.0f - (_244 * _251)))));
        _269 = rsqrt((half)(dot(half3(_265, _266, _267), half3(_265, _266, _267))));  // [sem: invLength]
        _276 = saturate((half)(_160 * _160));  // [sem: expr_sat]
        _277 = saturate((half)(_164 * _164));  // [sem: expr_sat]
        _278 = saturate((half)(_169 * _169));  // [sem: expr_sat]
        // [sem: expr_sat]
        _297 = saturate((half)(saturate((half)(((half)(((half)(_277 * 0.3395996h)) + ((half)(_276 * 0.61328125h)))) + ((half)(_278 * 0.04736328h))))));
        // [sem: expr_sat]
        _298 = saturate((half)(saturate((half)(((half)(((half)(_277 * 0.9165039h)) + ((half)(_276 * 0.07019043h)))) + ((half)(_278 * 0.013450623h))))));
        // [sem: expr_sat]
        _299 = saturate((half)(saturate((half)(((half)(((half)(_277 * 0.109558105h)) + ((half)(_276 * 0.020614624h)))) + ((half)(_278 * 0.8696289h))))));
        _300 = max(0.020004272h, _178);
        _301 = saturate((half)(half(((float)((uint)((uint)(_145.y & 255)))) * 0.003921569f)));  // [sem: expr_sat]
        _303 = _79 & 126;
        if ((uint)_80 > (uint)10) {
          _308 = select((((uint)_80 < (uint)20) || (_80 == 107)), 0.0f, _301);
          _312 = (int)(_80) + (int)(-105);
          if (!((_303 == 96) || (_80 == 98))) {
            if ((uint)_312 < (uint)2) {
              if (_190 == 1) {
                _328 = 0.0h;
              } else {
                _328 = _308;
              }
              _329 = (_80 == 40);
              if (!((uint)_312 < (uint)2)) {
                _332 = _328;
                _333 = _329;
                if (!((_303 == 26) || (_80 == 28))) {
                  _338 = _333;
                  _339 = _332;
                  _342 = _338;
                  _343 = _339;
                  _344 = (_80 == 107);
                } else {
                  _342 = _333;
                  _343 = _332;
                  _344 = true;
                }
              } else {
                _342 = _329;
                _343 = _328;
                _344 = true;
              }
            } else {
              if (_80 == 65) {
                _328 = 0.0h;
                _329 = (_80 == 40);
                if (!((uint)_312 < (uint)2)) {
                  _332 = _328;
                  _333 = _329;
                  if (!((_303 == 26) || (_80 == 28))) {
                    _338 = _333;
                    _339 = _332;
                    _342 = _338;
                    _343 = _339;
                    _344 = (_80 == 107);
                  } else {
                    _342 = _333;
                    _343 = _332;
                    _344 = true;
                  }
                } else {
                  _342 = _329;
                  _343 = _328;
                  _344 = true;
                }
              } else {
                if ((_80 == 24) || (_80 == 29)) {
                  _332 = 0.0h;
                  _333 = (_80 == 40);
                  if (!((_303 == 26) || (_80 == 28))) {
                    _338 = _333;
                    _339 = _332;
                    _342 = _338;
                    _343 = _339;
                    _344 = (_80 == 107);
                  } else {
                    _342 = _333;
                    _343 = _332;
                    _344 = true;
                  }
                } else {
                  if (_80 == 19) {
                    _338 = true;
                    _339 = _308;
                    _342 = _338;
                    _343 = _339;
                    _344 = (_80 == 107);
                  } else {
                    _328 = _308;
                    _329 = (_80 == 40);
                    if (!((uint)_312 < (uint)2)) {
                      _332 = _328;
                      _333 = _329;
                      if (!((_303 == 26) || (_80 == 28))) {
                        _338 = _333;
                        _339 = _332;
                        _342 = _338;
                        _343 = _339;
                        _344 = (_80 == 107);
                      } else {
                        _342 = _333;
                        _343 = _332;
                        _344 = true;
                      }
                    } else {
                      _342 = _329;
                      _343 = _328;
                      _344 = true;
                    }
                  }
                }
              }
            }
          } else {
            _328 = 0.0h;
            _329 = (_80 == 40);
            if (!((uint)_312 < (uint)2)) {
              _332 = _328;
              _333 = _329;
              if (!((_303 == 26) || (_80 == 28))) {
                _338 = _333;
                _339 = _332;
                _342 = _338;
                _343 = _339;
                _344 = (_80 == 107);
              } else {
                _342 = _333;
                _343 = _332;
                _344 = true;
              }
            } else {
              _342 = _329;
              _343 = _328;
              _344 = true;
            }
          }
        } else {
          _338 = false;
          _339 = _301;
          _342 = _338;
          _343 = _339;
          _344 = (_80 == 107);
        }
        _346 = (_303 == 64);
        _348 = (_lightingParams.x > 0.5f);
        if (_348) {
          _355 = (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_92, _93), 0.0f))).y);
        } else {
          _355 = 0.0f;
        }
        _356 = float(_269 * _265);
        _357 = float(_269 * _266);
        _358 = float(_269 * _267);
        if (_80 == 52) {
          _366 = (half)(saturate((half)(((half)(((half)(_298 + _297)) + _299)) * 1.2001953h)));
        } else {
          _366 = 1.0h;
        }
        _372 = ((half)(0.7001953h / (half)(min((half)(max((half)(max((half)(max(_297, _298)), _299)), 0.010002136h)), 0.7001953h)))) * _366;
        _385 = float(((half)(((half)(((half)(_372 * _297)) + -0.040008545h)) * _343)) + 0.040008545h);
        _386 = float(((half)(((half)(((half)(_372 * _298)) + -0.040008545h)) * _343)) + 0.040008545h);
        _387 = float(((half)(((half)(((half)(_372 * _299)) + -0.040008545h)) * _343)) + 0.040008545h);
        if (_348) {
          _396 = float(saturate((half)((half)(rsqrt((half)(dot(half3(_209, _210, _211), half3(_209, _210, _211))))) * _210)));
          _397 = _396 * _396;
          _398 = _397 * _397;
          _399 = _398 * _398;
          _402 = (_399 * _399) * (_355 * select(((_80 == 29) || (_342 || _344)), 0.0f, 1.0f));
          _407 = _356 - (_402 * _356);
          _408 = (_402 * (1.0f - _357)) + _357;
          _409 = _358 - (_402 * _358);
          _411 = rsqrt(dot(float3(_407, _408, _409), float3(_407, _408, _409)));  // [sem: invLength]
          _416 = (_407 * _411);
          _417 = (_408 * _411);
          _418 = (_409 * _411);
        } else {
          _416 = _356;
          _417 = _357;
          _418 = _358;
        }
        _419 = float(_300);
        _420 = _419 * _419;
        _421 = _420 * _420;
        _423 = float(_300 * 0.60009766h);
        _424 = _423 * _423;
        _425 = _424 * _424;
        _427 = __3__36__0__0__g_manyLightsHitData.Load(int3(_53, _55, 0));  // [sem: _3__36__0__0__g_manyLightsHitData_load]
        _437 = select((((int)(_427.x) | (int)(_427.y)) != 0), (((uint)((uint)(_427.x)) >> 16) & 32767), 32767);
        _440 = __3__37__0__0__g_manyLightsDataBuffer[_437]._position.x;
        _441 = __3__37__0__0__g_manyLightsDataBuffer[_437]._position.y;
        _442 = __3__37__0__0__g_manyLightsDataBuffer[_437]._position.z;
        _444 = __3__37__0__0__g_manyLightsDataBuffer[_437]._color.x;
        _445 = __3__37__0__0__g_manyLightsDataBuffer[_437]._color.y;
        _446 = __3__37__0__0__g_manyLightsDataBuffer[_437]._color.z;
        // RenoDX: >>> [Patch: LocalLightHueCorrection] [Version: 1.16.00]
        // Description: Corrects the resolved local-light RGB toward the configured warm-fire hue and saturation before
        //              the color reaches its alpha, geometry, or scene-composite consumers. Only the already-resolved
        //              X/Y/Z color channels are rewritten; the W channel and resource index remain untouched.
        //              The explicit neutral-settings gate performs no helper call or RGB write when hue is 0 and
        //              saturation is 1, so the disabled path is the exact successor-A dataflow.
        if (LOCAL_LIGHT_HUE_CORRECTION > 0.0f || abs(LOCAL_LIGHT_SATURATION - 1.0f) > 1e-6f) {
          float3 _rndx_local_light_corrected = ApplyLocalLightHueCorrection(
              float3(_444, _445, _446),
              LOCAL_LIGHT_HUE_CORRECTION,
              LOCAL_LIGHT_SATURATION);
          _444 = _rndx_local_light_corrected.x;
          _445 = _rndx_local_light_corrected.y;
          _446 = _rndx_local_light_corrected.z;
        }
        // RenoDX: <<< [Patch: LocalLightHueCorrection]
        _447 = __3__37__0__0__g_manyLightsDataBuffer[_437]._color.w;
        _449 = __3__37__0__0__g_manyLightsDataBuffer[_437]._up.x;
        _450 = __3__37__0__0__g_manyLightsDataBuffer[_437]._up.y;
        _452 = __3__37__0__0__g_manyLightsDataBuffer[_437]._look.x;
        _453 = __3__37__0__0__g_manyLightsDataBuffer[_437]._look.y;
        _456 = _440 - _134;
        _457 = _441 - _135;
        _458 = _442 - _136;
        _464 = sqrt(((_456 * _456) + (_457 * _457)) + (_458 * _458));
        _465 = 1.0f / _464;
        _466 = _465 * _456;
        _467 = _465 * _457;
        _468 = _465 * _458;
        _473 = f16tof32(((uint)(_449 & 65535)));
        _474 = f16tof32(((uint)((uint)((uint)(_449)) >> 16)));
        _475 = f16tof32(((uint)(_450 & 65535)));
        _476 = f16tof32(((uint)((uint)((uint)(_450)) >> 16)));
        _478 = rsqrt(dot(float3(_473, _474, _475), float3(_473, _474, _475)));  // [sem: invLength]
        _482 = f16tof32(((uint)(_452 & 65535)));
        _483 = f16tof32(((uint)((uint)((uint)(_452)) >> 16)));
        _484 = f16tof32(((uint)(_453 & 65535)));
        _486 = rsqrt(dot(float3(_482, _483, _484), float3(_482, _483, _484)));  // [sem: invLength]
        _487 = _486 * _482;
        _488 = _486 * _483;
        _489 = _486 * _484;
        if (!(!(_476 >= 0.0f))) {
          _499 = mad(_468, (_478 * _475), mad(_467, (_478 * _474), ((_466 * _473) * _478)));
          _502 = mad(_468, _489, mad(_467, _488, (_487 * _466)));
          _510 = atan((-0.0f - _502) / (-0.0f - _499));
          _513 = (_499 > -0.0f);
          _514 = (_499 == -0.0f);
          _515 = (_502 <= -0.0f);
          _516 = (_502 > -0.0f);
          // [sem: _3__36__0__0__g_lightProfile_sampleLod]
          _533 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_466, _467, _468), float3(_487, _488, _489))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_453)) >> 16)))) * saturate(abs(select((_514 && _515), 0.5f, select((_514 && _516), -0.5f, (select((_513 && _516), (_510 + -3.1415927f), select((_513 && _515), (_510 + 3.1415927f), _510)) * 0.31830987f)))))) + _476)), 0.0f);
          _539 = (_533.x * _444);
          _540 = (_533.x * _445);
          _541 = (_533.x * _446);
        } else {
          _539 = _444;
          _540 = _445;
          _541 = _446;
        }
        _559 = min(min(512.0f, ((_cavityParams.w * 192.0f) + 128.0f)), ((((min(0.6f, ((_cavityParams.w * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_exposure2.x * 8.0f))) * dot(float3(_444, _445, _446), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        _560 = abs(_447);
        _563 = max((_560 * _560), (_464 * _464));
        _565 = _559 * _559;
        _570 = saturate(1.0f - ((_563 * _563) / (_565 * _565)));  // [sem: expr_sat]
        _577 = _143 * _134;
        _578 = _143 * _135;
        _579 = _143 * _136;
        _580 = _466 * _464;
        _581 = _467 * _464;
        _582 = _468 * _464;
        _583 = -0.0f - _577;
        _584 = -0.0f - _578;
        _585 = -0.0f - _579;
        _586 = dot(float3(_583, _584, _585), float3(_416, _417, _418));
        _587 = _586 * 2.0f;
        _591 = _583 - (_587 * _416);
        _592 = _584 - (_587 * _417);
        _593 = _585 - (_587 * _418);
        _594 = dot(float3(_580, _581, _582), float3(_591, _592, _593));
        _598 = (_591 * _594) - _580;
        _599 = (_592 * _594) - _581;
        _600 = (_593 * _594) - _582;
        _608 = saturate(select((_447 > 99999.0f), 0.0f, _560) / sqrt(((_598 * _598) + (_599 * _599)) + (_600 * _600)));  // [sem: expr_sat]
        _612 = (_598 * _608) + _580;
        _613 = (_599 * _608) + _581;
        _614 = (_600 * _608) + _582;
        _616 = rsqrt(dot(float3(_612, _613, _614), float3(_612, _613, _614)));  // [sem: invLength]
        _617 = _612 * _616;
        _618 = _613 * _616;
        _619 = _614 * _616;
        _620 = _617 - _577;
        _621 = _618 - _578;
        _622 = _619 - _579;
        _624 = rsqrt(dot(float3(_620, _621, _622), float3(_620, _621, _622)));  // [sem: invLength]
        _625 = _620 * _624;
        _626 = _621 * _624;
        _627 = _622 * _624;
        _628 = dot(float3(_356, _357, _358), float3(_617, _618, _619));
        _629 = dot(float3(_416, _417, _418), float3(_617, _618, _619));
        _631 = saturate(dot(float3(_416, _417, _418), float3(_583, _584, _585)));  // [sem: expr_sat]
        _633 = saturate(dot(float3(_416, _417, _418), float3(_625, _626, _627)));  // [sem: expr_sat]
        _634 = dot(float3(_583, _584, _585), float3(_625, _626, _627));
        if (!(_628 <= 0.0f)) {
          _638 = saturate(1.0f - _634);  // [sem: expr_sat]
          _639 = _638 * _638;
          _641 = (_639 * _639) * _638;
          _644 = _641 * saturate(_386 * 50.0f);
          _645 = 1.0f - _641;
          _653 = saturate(_629);  // [sem: _629_sat]
          _654 = 1.0f - _420;
          _666 = (((_633 * _421) - _633) * _633) + 1.0f;
          _670 = (_421 / ((_666 * _666) * 3.1415927f)) * (0.5f / ((((_631 * _654) + _420) * _629) + (_631 * ((_629 * _654) + _420))));
          _681 = (max((((_645 * _385) + _644) * _670), 0.0f) * _653);
          _682 = (max((((_645 * _386) + _644) * _670), 0.0f) * _653);
          _683 = (max((((_645 * _387) + _644) * _670), 0.0f) * _653);
          // RenoDX: >>> [Patch: MaterialDiffuseBRDF] [Version: 1.16.00]
          // Description: The native punctual-light diffuse term is a plain Lambert lobe (NdotL / pi), which loses the
          //              retro-reflection and rough-surface energy that microfacet diffuse models reproduce, so rough
          //              dielectrics lit by local lights look flat. This block optionally substitutes a physically based
          //              diffuse scalar (EON at mode 2, Hammon at mode 1) evaluated from the same NdotL, NdotV, LdotV/
          //              VdotH and roughness inputs the native lobe uses. Mode 0 is the default and keeps the exact
          //              native Lambert expression.
          if (DIFFUSE_BRDF_MODE >= 2.0f) {
            float _rndx_sNdotL = saturate(_628);
            float _rndx_LdotV = dot(float3(_617, _618, _619), float3(_583, _584, _585));
            _684 = _rndx_sNdotL * EON_DiffuseScalar(_rndx_sNdotL, _631, _rndx_LdotV, _419);
          } else if (DIFFUSE_BRDF_MODE >= 1.0f) {
            float _rndx_sNdotL = saturate(_628);
            _684 = _rndx_sNdotL * HammonDiffuseScalar(_rndx_sNdotL, _631, _633, _634, _419);
          } else {
            _684 = (_628 * 0.31830987f);
          }
          // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
        } else {
          _681 = 0.0f;
          _682 = 0.0f;
          _683 = 0.0f;
          _684 = 0.0f;
        }
        if ((_80 != 65) && _346) {
          _692 = saturate(1.0f - _634);  // [sem: expr_sat]
          _693 = _692 * _692;
          _695 = (_693 * _693) * _692;
          _698 = _695 * saturate(_386 * 50.0f);
          _699 = 1.0f - _695;
          _707 = 1.0f - _424;
          _719 = (((_633 * _425) - _633) * _633) + 1.0f;
          _723 = (_425 / ((_719 * _719) * 3.1415927f)) * (0.5f / ((((_631 * _707) + _424) * _629) + (_631 * ((_629 * _707) + _424))));
          _730 = saturate(_629) * 0.39990234f;
          _738 = ((max((((_699 * _385) + _698) * _723), 0.0f) * _730) + (_681 * 0.60009766f));
          _739 = ((max((((_699 * _386) + _698) * _723), 0.0f) * _730) + (_682 * 0.60009766f));
          _740 = ((max((((_699 * _387) + _698) * _723), 0.0f) * _730) + (_683 * 0.60009766f));
        } else {
          _738 = _681;
          _739 = _682;
          _740 = _683;
        }
        // RenoDX: >>> [Patch: MaterialDiffraction] [Version: 1.16.00]
        // Description: Smooth conductive and coated surfaces show a wavelength-dependent colour shift and fine
        //              speckle when lit by a small bright source; the native specular lobe is achromatic and cannot
        //              produce it. This block multiplies the local-light specular RGB by a per-channel diffraction
        //              tint derived from the half-vector geometry, roughness and screen position, weighted by the
        //              material gate so only materials flagged for it are affected. The multiplier is
        //              lerp(1, shift, DIFFRACTION * gate), so at strength 0 the specular is left exactly as native.
        if (DIFFRACTION > 0.0f && float(_343) > 0.0f) {
          float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
              _633, _631, _419,
              float2(_92, _93), (_nearFarProj.x / _83),
              float3(_625, _626, _627),
              float3(_416, _417, _418),
              float3(_385, _386, _387));
          float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * float(_343));
          _738 *= _rndx_dMod.x;
          _739 *= _rndx_dMod.y;
          _740 *= _rndx_dMod.z;
        }
        // RenoDX: <<< [Patch: MaterialDiffraction]
        // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
        // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
        //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
        //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
        //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
        if (SMOOTH_TERMINATOR > 0.0f) {
          float _rndx_st = CallistoSmoothTerminator(_628, _634, _633, SMOOTH_TERMINATOR, 0.5f);
          _684 *= _rndx_st;
          _738 *= _rndx_st;
          _739 *= _rndx_st;
          _740 *= _rndx_st;
        }
        // RenoDX: <<< [Patch: MaterialSmoothTerminator]
        // [sem: expr_sat]
        _742 = saturate((_570 * _570) * (1.0f / _563)) * (((float)((bool)((((float)((uint)((uint)(_427.x & 65535)))) * 0.01560998f) >= 1000.0f))) * asfloat(_427.y));
        _743 = _742 * _539;
        _744 = _742 * _540;
        _745 = _742 * _541;
        _749 = float(_178);
        if ((_190 != 3) && _346) {
          _763 = select((_cavityParams.z > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
        } else {
          _763 = saturate(exp2((_749 * _749) * ((_nearFarProj.x / _83) * -0.00577078f)));  // [sem: expr_sat]
        }
        _766 = select((_cavityParams.x == 0.0f), 1.0f, _763);
        _767 = float(_343);
        _768 = float(_297);
        _769 = float(_298);
        _770 = float(_299);
        _776 = 0.7f / min(max(max(max(_768, _769), _770), 0.01f), 0.7f);
        _786 = (((_776 * _768) + -0.04f) * _767) + 0.04f;
        _787 = (((_776 * _769) + -0.04f) * _767) + 0.04f;
        _788 = (((_776 * _770) + -0.04f) * _767) + 0.04f;
        if (_346) {
          _794 = (_786 * _766);
          _795 = (_787 * _766);
          _796 = (_788 * _766);
        } else {
          _794 = _786;
          _795 = _787;
          _796 = _788;
        }
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _801 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, saturate(_586)), (1.0f - _419)), 0.0f);
        _813 = (_738 * _743) / max(0.01f, ((_801.x * _794) + _801.y));
        _814 = (_739 * _744) / max(0.01f, ((_801.x * _795) + _801.y));
        _815 = (_740 * _745) / max(0.01f, ((_801.x * _796) + _801.y));
        _816 = dot(float3(_813, _814, _815), float3(0.212671f, 0.71516f, 0.072169f));
        _822 = min((_exposure3.w * 8192.0f), _816) / max(1e-06f, _816);
        _825 = _exposure4.x * _684;
        _838 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_813 * _822)))));
        _839 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_814 * _822)))));
        _840 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_815 * _822)))));
        _853 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_743 * _825)))));
        _854 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_744 * _825)))));
        _855 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_745 * _825)))));
        _856 = dot(float3(_853, _854, _855), float3(0.212671f, 0.71516f, 0.072169f));
        __3__38__0__1__g_sceneDiffuseUAV[int2(_53, _55)] = float4(_853, _854, _855, 0.0f);
        [branch]
        if ((((_838 > 0.0f) || (_839 > 0.0f)) || (_840 > 0.0f)) || (_856 > 0.0f)) {
          __3__38__0__1__g_specularResultUAV[int2(_53, _55)] = float4(_838, _839, _840, _856);
        }
      }
    }
  }
}
