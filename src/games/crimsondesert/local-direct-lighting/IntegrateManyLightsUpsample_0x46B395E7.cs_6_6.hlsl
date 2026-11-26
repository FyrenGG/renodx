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

Texture2D<float> __3__36__0__0__g_lightProfile : register(t54, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t151, space36);

StructuredBuffer<ManyLightsData> __3__37__0__0__g_manyLightsDataBuffer : register(t2, space37);

Texture2D<uint2> __3__36__0__0__g_manyLightsHitData : register(t14, space36);

Texture2D<uint> __3__36__0__0__g_tiledManyLightsMasks : register(t16, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t20, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t21, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t24, space36);

RWTexture2D<float4> __3__38__0__1__g_sceneDiffuseUAV : register(u4, space38);

RWTexture2D<float4> __3__38__0__1__g_specularResultUAV : register(u6, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b17, space35) {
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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b46, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__TileConstantBuffer : register(b38, space35) {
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
  int _34;
  int _35;
  int _36;
  int _37;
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
  half _367;
  float _417;
  float _418;
  float _419;
  float _540;
  float _541;
  float _542;
  float _682;
  float _683;
  float _684;
  float _685;
  float _739;
  float _740;
  float _741;
  float _764;
  float _795;
  float _796;
  float _797;
  float _66;
  uint _70;
  float _74;
  int _79;
  int _80;
  float _82;
  float _83;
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
  float _347;
  bool _348;
  float _356;
  float _357;
  float _358;
  half _373;
  float _386;
  float _387;
  float _388;
  float _397;
  float _398;
  float _399;
  float _400;
  float _403;
  float _408;
  float _409;
  float _410;
  float _412;
  float _420;
  float _421;
  float _422;
  float _424;
  float _425;
  float _426;
  uint2 _428;
  int _438;
  float _441;
  float _442;
  float _443;
  float _445;
  float _446;
  float _447;
  float _448;
  int _450;
  int _451;
  int _453;
  int _454;
  float _457;
  float _458;
  float _459;
  float _465;
  float _466;
  float _467;
  float _468;
  float _469;
  float _474;
  float _475;
  float _476;
  float _477;
  float _479;
  float _483;
  float _484;
  float _485;
  float _487;
  float _488;
  float _489;
  float _490;
  float _500;
  float _503;
  float _511;
  bool _514;
  bool _515;
  bool _516;
  bool _517;
  float _534;
  float _544;
  float _547;
  float _560;
  float _561;
  float _564;
  float _566;
  float _571;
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
  float _588;
  float _592;
  float _593;
  float _594;
  float _595;
  float _599;
  float _600;
  float _601;
  float _609;
  float _613;
  float _614;
  float _615;
  float _617;
  float _618;
  float _619;
  float _620;
  float _621;
  float _622;
  float _623;
  float _625;
  float _626;
  float _627;
  float _628;
  float _629;
  float _630;
  float _632;
  float _634;
  float _635;
  float _639;
  float _640;
  float _642;
  float _645;
  float _646;
  float _654;
  float _655;
  float _667;
  float _671;
  float _693;
  float _694;
  float _696;
  float _699;
  float _700;
  float _708;
  float _720;
  float _724;
  float _731;
  float _743;
  float _744;
  float _745;
  float _746;
  float _750;
  float _754;
  float _765;
  float _767;
  float _768;
  float _769;
  float _770;
  float _771;
  float _777;
  float _787;
  float _788;
  float _789;
  float2 _802;
  float _814;
  float _815;
  float _816;
  float _817;
  float _819;
  float _823;
  float _825;
  float _826;
  float _839;
  float _840;
  float _841;
  float _854;
  float _855;
  float _856;
  float _857;
  int _17[4];
  _24 = (int)(SV_GroupID.x) & 3;
  _25 = (uint)((uint)(_24)) >> 1;
  _33 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 5))]);
  _34 = _33.x;
  _35 = _33.y;
  _36 = _33.z;
  _37 = _33.w;
  _17[0] = _34;
  _17[1] = _35;
  _17[2] = _36;
  _17[3] = _37;
  _43 = _17[(((uint)(SV_GroupID.x) >> 3) & 3)];
  _47 = select((((int)(SV_GroupID.x) & 4) == 0), _43, ((uint)((uint)(_43)) >> 16));
  _53 = (uint)((uint)((uint)((int)((int)(_24) - (int)((int)(_25) << 1)) << 4)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_47)) << 5)) & 8160));
  _55 = (uint)((uint)((uint)((int)(_25) << 4)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_47)) >> 3) & 8160));
  [branch]
  if (!(((((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((uint)((uint)(_53)) >> 5), ((uint)((uint)(_55)) >> 5), 0)))).x) & 1) == 0)) {
    _66 = _lightingParams.z;
    if (_66 > 0.0f) {
      _70 = __3__36__0__0__g_depthStencil.Load(int3(_53, _55, 0));  // [sem: _3__36__0__0__g_depthStencil_load]
      _74 = ((float)((uint)((uint)(_70.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
      if (!or((_74 < 1e-07f), (_74 == 1.0f))) {
        _79 = (uint)((uint)(_70.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _80 = _79 & 127;
        _82 = _nearFarProj.x;
        _83 = max(1e-07f, _74);
        _90 = _bufferSizeAndInvSize.z;
        _91 = _bufferSizeAndInvSize.w;
        _92 = _90 * (((float)((uint)((uint)(_53)))) + 0.5f);
        _93 = _91 * (((float)((uint)((uint)(_55)))) + 0.5f);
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
        _133 = mad(_112, _83, mad(_107, _97, (_95 * _102))) + _117;
        _134 = (mad(_109, _83, mad(_104, _97, (_95 * _99))) + _114) / _133;
        _135 = (mad(_110, _83, mad(_105, _97, (_95 * _100))) + _115) / _133;
        _136 = (mad(_111, _83, mad(_106, _97, (_95 * _101))) + _116) / _133;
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
        bool __defer_78_337 = false;
        if ((uint)_80 > (uint)10) {
          _308 = select(or(((uint)_80 < (uint)20), (_80 == 107)), 0.0f, _301);
          _312 = (int)(_80) + (int)(-105);
          bool __defer_304_331 = false;
          bool __defer_304_327 = false;
          bool __defer_304_318 = false;
          if (!or((_303 == 96), (_80 == 98))) {
            if ((uint)_312 < (uint)2) {
              if (_190 == 1) {
                __defer_304_318 = true;
              } else {
                _328 = _308;
              }
              __defer_304_327 = true;
            } else {
              if (_80 == 65) {
                __defer_304_318 = true;
              } else {
                if (or((_80 == 24), (_80 == 29))) {
                  _332 = 0.0h;
                  _333 = (_80 == 40);
                  __defer_304_331 = true;
                } else {
                  if (_80 == 19) {
                    _338 = true;
                    _339 = _308;
                    __defer_78_337 = true;
                  } else {
                    _328 = _308;
                    __defer_304_327 = true;
                  }
                }
              }
            }
          } else {
            __defer_304_318 = true;
          }
          if (__defer_304_318) {
            _328 = 0.0h;
            __defer_304_327 = true;
          }
          if (__defer_304_327) {
            _329 = (_80 == 40);
            if (!((uint)_312 < (uint)2)) {
              _332 = _328;
              _333 = _329;
              __defer_304_331 = true;
            } else {
              _342 = _329;
              _343 = _328;
              _344 = true;
            }
          }
          if (__defer_304_331) {
            if (!or((_303 == 26), (_80 == 28))) {
              _338 = _333;
              _339 = _332;
              __defer_78_337 = true;
            } else {
              _342 = _333;
              _343 = _332;
              _344 = true;
            }
          }
        } else {
          _338 = false;
          _339 = _301;
          __defer_78_337 = true;
        }
        if (__defer_78_337) {
          _342 = _338;
          _343 = _339;
          _344 = (_80 == 107);
        }
        _346 = (_303 == 64);
        _347 = _lightingParams.x;
        _348 = (_347 > 0.5f);
        if (_348) {
          _355 = (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_92, _93), 0.0f))).y);
        } else {
          _355 = 0.0f;
        }
        _356 = float(_269 * _265);
        _357 = float(_269 * _266);
        _358 = float(_269 * _267);
        if ((_79 & 123) == 51) {
          _367 = (half)(saturate((half)(((half)(((half)(_298 + _297)) + _299)) * 1.2001953h)));
        } else {
          _367 = 1.0h;
        }
        _373 = ((half)(0.7001953h / (half)(min((half)(max((half)(max((half)(max(_297, _298)), _299)), 0.010002136h)), 0.7001953h)))) * _367;
        _386 = float(((half)(((half)(((half)(_373 * _297)) + -0.040008545h)) * _343)) + 0.040008545h);
        _387 = float(((half)(((half)(((half)(_373 * _298)) + -0.040008545h)) * _343)) + 0.040008545h);
        _388 = float(((half)(((half)(((half)(_373 * _299)) + -0.040008545h)) * _343)) + 0.040008545h);
        if (_348) {
          _397 = float(saturate((half)((half)(rsqrt((half)(dot(half3(_209, _210, _211), half3(_209, _210, _211))))) * _210)));
          _398 = _397 * _397;
          _399 = _398 * _398;
          _400 = _399 * _399;
          _403 = (_400 * _400) * (_355 * select(or((_80 == 29), or(_342, _344)), 0.0f, 1.0f));
          _408 = _356 - (_403 * _356);
          _409 = (_403 * (1.0f - _357)) + _357;
          _410 = _358 - (_403 * _358);
          _412 = rsqrt(dot(float3(_408, _409, _410), float3(_408, _409, _410)));  // [sem: invLength]
          _417 = (_408 * _412);
          _418 = (_409 * _412);
          _419 = (_410 * _412);
        } else {
          _417 = _356;
          _418 = _357;
          _419 = _358;
        }
        _420 = float(_300);
        _421 = _420 * _420;
        _422 = _421 * _421;
        _424 = float(_300 * 0.60009766h);
        _425 = _424 * _424;
        _426 = _425 * _425;
        _428 = __3__36__0__0__g_manyLightsHitData.Load(int3(_53, _55, 0));  // [sem: _3__36__0__0__g_manyLightsHitData_load]
        _438 = select((((int)(_428.x) | (int)(_428.y)) != 0), (((uint)((uint)(_428.x)) >> 16) & 32767), 32767);
        _441 = __3__37__0__0__g_manyLightsDataBuffer[_438]._position.x;
        _442 = __3__37__0__0__g_manyLightsDataBuffer[_438]._position.y;
        _443 = __3__37__0__0__g_manyLightsDataBuffer[_438]._position.z;
        _445 = __3__37__0__0__g_manyLightsDataBuffer[_438]._color.x;
        _446 = __3__37__0__0__g_manyLightsDataBuffer[_438]._color.y;
        _447 = __3__37__0__0__g_manyLightsDataBuffer[_438]._color.z;
        // RenoDX: >>> [Patch: LocalLightHueCorrection] [Version: 1.16.00]
        // Description: Corrects the resolved local-light RGB toward the configured warm-fire hue and saturation before
        //              the color reaches its alpha, geometry, or scene-composite consumers. Only the already-resolved
        //              X/Y/Z color channels are rewritten; the W channel and resource index remain untouched.
        //              The explicit neutral-settings gate performs no helper call or RGB write when hue is 0 and
        //              saturation is 1, so the disabled path is the exact successor-A dataflow.
        if (LOCAL_LIGHT_HUE_CORRECTION > 0.0f || abs(LOCAL_LIGHT_SATURATION - 1.0f) > 1e-6f) {
          float3 _rndx_local_light_corrected = ApplyLocalLightHueCorrection(
              float3(_445, _446, _447),
              LOCAL_LIGHT_HUE_CORRECTION,
              LOCAL_LIGHT_SATURATION);
          _445 = _rndx_local_light_corrected.x;
          _446 = _rndx_local_light_corrected.y;
          _447 = _rndx_local_light_corrected.z;
        }
        // RenoDX: <<< [Patch: LocalLightHueCorrection]
        _448 = __3__37__0__0__g_manyLightsDataBuffer[_438]._color.w;
        _450 = __3__37__0__0__g_manyLightsDataBuffer[_438]._up.x;
        _451 = __3__37__0__0__g_manyLightsDataBuffer[_438]._up.y;
        _453 = __3__37__0__0__g_manyLightsDataBuffer[_438]._look.x;
        _454 = __3__37__0__0__g_manyLightsDataBuffer[_438]._look.y;
        _457 = _441 - _134;
        _458 = _442 - _135;
        _459 = _443 - _136;
        _465 = sqrt(((_457 * _457) + (_458 * _458)) + (_459 * _459));
        _466 = 1.0f / _465;
        _467 = _466 * _457;
        _468 = _466 * _458;
        _469 = _466 * _459;
        _474 = f16tof32(((uint)(_450 & 65535)));
        _475 = f16tof32(((uint)((uint)((uint)(_450)) >> 16)));
        _476 = f16tof32(((uint)(_451 & 65535)));
        _477 = f16tof32(((uint)((uint)((uint)(_451)) >> 16)));
        _479 = rsqrt(dot(float3(_474, _475, _476), float3(_474, _475, _476)));  // [sem: invLength]
        _483 = f16tof32(((uint)(_453 & 65535)));
        _484 = f16tof32(((uint)((uint)((uint)(_453)) >> 16)));
        _485 = f16tof32(((uint)(_454 & 65535)));
        _487 = rsqrt(dot(float3(_483, _484, _485), float3(_483, _484, _485)));  // [sem: invLength]
        _488 = _487 * _483;
        _489 = _487 * _484;
        _490 = _487 * _485;
        if (!(!(_477 >= 0.0f))) {
          _500 = mad(_469, (_479 * _476), mad(_468, (_479 * _475), ((_467 * _474) * _479)));
          _503 = mad(_469, _490, mad(_468, _489, (_488 * _467)));
          _511 = atan((-0.0f - _503) / (-0.0f - _500));
          _514 = (_500 > -0.0f);
          _515 = (_500 == -0.0f);
          _516 = (_503 <= -0.0f);
          _517 = (_503 > -0.0f);
          // [sem: _3__36__0__0__g_lightProfile_sampleLod]
          _534 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_467, _468, _469), float3(_488, _489, _490))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_454)) >> 16)))) * saturate(abs(select(and(_515, _516), 0.5f, select(and(_515, _517), -0.5f, (select(and(_514, _517), (_511 + -3.1415927f), select(and(_514, _516), (_511 + 3.1415927f), _511)) * 0.31830987f)))))) + _477)), 0.0f);
          _540 = (_534.x * _445);
          _541 = (_534.x * _446);
          _542 = (_534.x * _447);
        } else {
          _540 = _445;
          _541 = _446;
          _542 = _447;
        }
        _544 = _exposure2.x;
        _547 = _cavityParams.w;
        _560 = min(min(512.0f, ((_547 * 192.0f) + 128.0f)), ((((min(0.6f, ((_547 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_544 * 8.0f))) * dot(float3(_445, _446, _447), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        _561 = abs(_448);
        _564 = max((_561 * _561), (_465 * _465));
        _566 = _560 * _560;
        _571 = saturate(1.0f - ((_564 * _564) / (_566 * _566)));  // [sem: expr_sat]
        _578 = _143 * _134;
        _579 = _143 * _135;
        _580 = _143 * _136;
        _581 = _467 * _465;
        _582 = _468 * _465;
        _583 = _469 * _465;
        _584 = -0.0f - _578;
        _585 = -0.0f - _579;
        _586 = -0.0f - _580;
        _587 = dot(float3(_584, _585, _586), float3(_417, _418, _419));
        _588 = _587 * 2.0f;
        _592 = _584 - (_588 * _417);
        _593 = _585 - (_588 * _418);
        _594 = _586 - (_588 * _419);
        _595 = dot(float3(_581, _582, _583), float3(_592, _593, _594));
        _599 = (_592 * _595) - _581;
        _600 = (_593 * _595) - _582;
        _601 = (_594 * _595) - _583;
        _609 = saturate(select((_448 > 99999.0f), 0.0f, _561) / sqrt(((_599 * _599) + (_600 * _600)) + (_601 * _601)));  // [sem: expr_sat]
        _613 = (_599 * _609) + _581;
        _614 = (_600 * _609) + _582;
        _615 = (_601 * _609) + _583;
        _617 = rsqrt(dot(float3(_613, _614, _615), float3(_613, _614, _615)));  // [sem: invLength]
        _618 = _613 * _617;
        _619 = _614 * _617;
        _620 = _615 * _617;
        _621 = _618 - _578;
        _622 = _619 - _579;
        _623 = _620 - _580;
        _625 = rsqrt(dot(float3(_621, _622, _623), float3(_621, _622, _623)));  // [sem: invLength]
        _626 = _621 * _625;
        _627 = _622 * _625;
        _628 = _623 * _625;
        _629 = dot(float3(_356, _357, _358), float3(_618, _619, _620));
        _630 = dot(float3(_417, _418, _419), float3(_618, _619, _620));
        _632 = saturate(dot(float3(_417, _418, _419), float3(_584, _585, _586)));  // [sem: expr_sat]
        _634 = saturate(dot(float3(_417, _418, _419), float3(_626, _627, _628)));  // [sem: expr_sat]
        _635 = dot(float3(_584, _585, _586), float3(_626, _627, _628));
        if (!(_629 <= 0.0f)) {
          _639 = saturate(1.0f - _635);  // [sem: expr_sat]
          _640 = _639 * _639;
          _642 = (_640 * _640) * _639;
          _645 = _642 * saturate(_387 * 50.0f);
          _646 = 1.0f - _642;
          _654 = saturate(_630);  // [sem: _630_sat]
          _655 = 1.0f - _421;
          _667 = (((_634 * _422) - _634) * _634) + 1.0f;
          _671 = (_422 / ((_667 * _667) * 3.1415927f)) * (0.5f / ((((_632 * _655) + _421) * _630) + (_632 * ((_630 * _655) + _421))));
          _682 = (max((((_646 * _386) + _645) * _671), 0.0f) * _654);
          _683 = (max((((_646 * _387) + _645) * _671), 0.0f) * _654);
          _684 = (max((((_646 * _388) + _645) * _671), 0.0f) * _654);
          // RenoDX: >>> [Patch: MaterialDiffuseBRDF] [Version: 1.16.00]
          // Description: The native punctual-light diffuse term is a plain Lambert lobe (NdotL / pi), which loses the
          //              retro-reflection and rough-surface energy that microfacet diffuse models reproduce, so rough
          //              dielectrics lit by local lights look flat. This block optionally substitutes a physically based
          //              diffuse scalar (EON at mode 2, Hammon at mode 1) evaluated from the same NdotL, NdotV, LdotV/
          //              VdotH and roughness inputs the native lobe uses. Mode 0 is the default and keeps the exact
          //              native Lambert expression.
          if (DIFFUSE_BRDF_MODE >= 2.0f) {
            float _rndx_sNdotL = saturate(_629);
            float _rndx_LdotV = dot(float3(_618, _619, _620), float3(_584, _585, _586));
            _685 = _rndx_sNdotL * EON_DiffuseScalar(_rndx_sNdotL, _632, _rndx_LdotV, _420);
          } else if (DIFFUSE_BRDF_MODE >= 1.0f) {
            float _rndx_sNdotL = saturate(_629);
            _685 = _rndx_sNdotL * HammonDiffuseScalar(_rndx_sNdotL, _632, _634, _635, _420);
          } else {
            _685 = (_629 * 0.31830987f);
          }
          // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
        } else {
          _682 = 0.0f;
          _683 = 0.0f;
          _684 = 0.0f;
          _685 = 0.0f;
        }
        if (and((_80 != 65), _346)) {
          _693 = saturate(1.0f - _635);  // [sem: expr_sat]
          _694 = _693 * _693;
          _696 = (_694 * _694) * _693;
          _699 = _696 * saturate(_387 * 50.0f);
          _700 = 1.0f - _696;
          _708 = 1.0f - _425;
          _720 = (((_634 * _426) - _634) * _634) + 1.0f;
          _724 = (_426 / ((_720 * _720) * 3.1415927f)) * (0.5f / ((((_632 * _708) + _425) * _630) + (_632 * ((_630 * _708) + _425))));
          _731 = saturate(_630) * 0.39990234f;
          _739 = ((max((((_700 * _386) + _699) * _724), 0.0f) * _731) + (_682 * 0.60009766f));
          _740 = ((max((((_700 * _387) + _699) * _724), 0.0f) * _731) + (_683 * 0.60009766f));
          _741 = ((max((((_700 * _388) + _699) * _724), 0.0f) * _731) + (_684 * 0.60009766f));
        } else {
          _739 = _682;
          _740 = _683;
          _741 = _684;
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
              _634, _632, _420,
              float2(_92, _93), (_nearFarProj.x / _83),
              float3(_626, _627, _628),
              float3(_417, _418, _419),
              float3(_386, _387, _388));
          float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * float(_343));
          _739 *= _rndx_dMod.x;
          _740 *= _rndx_dMod.y;
          _741 *= _rndx_dMod.z;
        }
        // RenoDX: <<< [Patch: MaterialDiffraction]
        // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
        // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
        //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
        //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
        //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
        if (SMOOTH_TERMINATOR > 0.0f) {
          float _rndx_st = CallistoSmoothTerminator(_629, _635, _634, SMOOTH_TERMINATOR, 0.5f);
          _685 *= _rndx_st;
          _739 *= _rndx_st;
          _740 *= _rndx_st;
          _741 *= _rndx_st;
        }
        // RenoDX: <<< [Patch: MaterialSmoothTerminator]
        // [sem: expr_sat]
        _743 = saturate((_571 * _571) * (1.0f / _564)) * (((float)((bool)((((float)((uint)((uint)(_428.x & 65535)))) * 0.01560998f) >= 1000.0f))) * asfloat(_428.y));
        _744 = _743 * _540;
        _745 = _743 * _541;
        _746 = _743 * _542;
        _750 = float(_178);
        if (and((_190 != 3), _346)) {
          _754 = _cavityParams.z;
          _764 = select((_754 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
        } else {
          _764 = saturate(exp2((_750 * _750) * ((_82 / _83) * -0.00577078f)));  // [sem: expr_sat]
        }
        _765 = _cavityParams.x;
        _767 = select((_765 == 0.0f), 1.0f, _764);
        _768 = float(_343);
        _769 = float(_297);
        _770 = float(_298);
        _771 = float(_299);
        _777 = 0.7f / min(max(max(max(_769, _770), _771), 0.01f), 0.7f);
        _787 = (((_777 * _769) + -0.04f) * _768) + 0.04f;
        _788 = (((_777 * _770) + -0.04f) * _768) + 0.04f;
        _789 = (((_777 * _771) + -0.04f) * _768) + 0.04f;
        if (_346) {
          _795 = (_787 * _767);
          _796 = (_788 * _767);
          _797 = (_789 * _767);
        } else {
          _795 = _787;
          _796 = _788;
          _797 = _789;
        }
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _802 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, saturate(_587)), (1.0f - _420)), 0.0f);
        _814 = (_739 * _744) / max(0.01f, ((_802.x * _795) + _802.y));
        _815 = (_740 * _745) / max(0.01f, ((_802.x * _796) + _802.y));
        _816 = (_741 * _746) / max(0.01f, ((_802.x * _797) + _802.y));
        _817 = dot(float3(_814, _815, _816), float3(0.212671f, 0.71516f, 0.072169f));
        _819 = _exposure3.w;
        _823 = min((_819 * 8192.0f), _817) / max(1e-06f, _817);
        _825 = _exposure4.x;
        _826 = _825 * _685;
        _839 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_814 * _823)))));
        _840 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_815 * _823)))));
        _841 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_816 * _823)))));
        _854 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_744 * _826)))));
        _855 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_745 * _826)))));
        _856 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_746 * _826)))));
        _857 = dot(float3(_854, _855, _856), float3(0.212671f, 0.71516f, 0.072169f));
        __3__38__0__1__g_sceneDiffuseUAV[int2(_53, _55)] = float4(_854, _855, _856, 0.0f);
        [branch]
        if (or(or(or((_839 > 0.0f), (_840 > 0.0f)), (_841 > 0.0f)), (_857 > 0.0f))) {
          __3__38__0__1__g_specularResultUAV[int2(_53, _55)] = float4(_839, _840, _841, _857);
        }
      }
    }
  }
}
