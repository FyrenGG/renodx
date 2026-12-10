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


Texture2D<float4> __3__36__0__0__g_puddleMask : register(t140, space36);

Texture2D<float> __3__36__0__0__g_lightProfile : register(t58, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t155, space36);

StructuredBuffer<ManyLightsData> __3__37__0__0__g_manyLightsDataBuffer : register(t11, space37);

Texture2D<uint2> __3__36__0__0__g_manyLightsHitData : register(t17, space36);

Texture2D<uint> __3__36__0__0__g_tiledManyLightsMasks : register(t21, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t25, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t59, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t63, space36);

RWTexture2D<float4> __3__38__0__1__g_sceneDiffuseUAV : register(u6, space38);

RWTexture2D<float4> __3__38__0__1__g_specularResultUAV : register(u9, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b36, space35) {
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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b39, space35) {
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
  half _330;
  half _334;
  bool _335;
  bool _340;
  half _341;
  bool _344;
  half _345;
  bool _346;
  float _357;
  half _369;
  float _419;
  float _420;
  float _421;
  float _557;
  float _558;
  float _559;
  float _788;
  float _789;
  float _790;
  float _791;
  float _792;
  float _793;
  float _794;
  float _864;
  float _865;
  float _866;
  float _867;
  float _921;
  float _922;
  float _923;
  float _946;
  float _977;
  float _978;
  float _979;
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
  int _314;
  bool _331;
  bool _348;
  float _349;
  bool _350;
  float _358;
  float _359;
  float _360;
  half _375;
  float _388;
  float _389;
  float _390;
  float _399;
  float _400;
  float _401;
  float _402;
  float _405;
  float _410;
  float _411;
  float _412;
  float _414;
  float _422;
  float _423;
  float _424;
  float _426;
  float _427;
  float _428;
  uint2 _430;
  int _440;
  float _443;
  float _444;
  float _445;
  float _446;
  float _448;
  float _449;
  float _450;
  float _451;
  int _453;
  int _454;
  int _456;
  int _457;
  float _460;
  float _461;
  float _462;
  float _468;
  float _469;
  float _470;
  float _471;
  float _472;
  float _477;
  float _478;
  float _479;
  float _480;
  float _482;
  float _483;
  float _484;
  float _485;
  float _489;
  float _490;
  float _491;
  float _493;
  float _494;
  float _495;
  float _496;
  float _499;
  float _502;
  float _505;
  float _507;
  float _508;
  float _509;
  float _510;
  float _517;
  float _520;
  float _528;
  bool _531;
  bool _532;
  bool _533;
  bool _534;
  float _551;
  float _561;
  float _564;
  float _577;
  float _578;
  float _581;
  float _583;
  float _588;
  float _594;
  float _595;
  float _596;
  float _597;
  float _598;
  float _599;
  float _600;
  float _601;
  float _602;
  float _603;
  float _604;
  float _605;
  float _609;
  float _610;
  float _611;
  float _613;
  float _614;
  float _616;
  float _623;
  float _633;
  float _634;
  float _635;
  float _640;
  float _644;
  float _645;
  float _646;
  float _650;
  float _651;
  float _657;
  float _661;
  float _662;
  float _663;
  float _665;
  float _671;
  float _686;
  float _690;
  float _694;
  float _695;
  float _696;
  float _698;
  float _707;
  float _711;
  float _721;
  float _722;
  float _725;
  float _732;
  float _735;
  float _739;
  float _740;
  float _741;
  float _743;
  float _749;
  float _758;
  float _766;
  float _770;
  float _771;
  float _772;
  float _780;
  float _796;
  float _797;
  float _798;
  float _799;
  float _800;
  float _801;
  float _802;
  float _804;
  float _805;
  float _806;
  float _807;
  float _810;
  float _812;
  float _814;
  float _816;
  float _817;
  float _821;
  float _822;
  float _824;
  float _827;
  float _828;
  float _836;
  float _837;
  float _849;
  float _853;
  float _875;
  float _876;
  float _878;
  float _881;
  float _882;
  float _890;
  float _902;
  float _906;
  float _913;
  float _925;
  float _926;
  float _927;
  float _928;
  float _932;
  float _936;
  float _947;
  float _949;
  float _950;
  float _951;
  float _952;
  float _953;
  float _959;
  float _969;
  float _970;
  float _971;
  float2 _984;
  float _996;
  float _997;
  float _998;
  float _999;
  float _1001;
  float _1005;
  float _1007;
  float _1008;
  float _1021;
  float _1022;
  float _1023;
  float _1036;
  float _1037;
  float _1038;
  float _1039;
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
        _297 = saturate((half)(saturate((half)(((half)(((half)(_277 * 0.3395996h)) + ((half)(_276 * 0.61328125h)))) + ((half)(_278 * 0.04736328h))))));
        _298 = saturate((half)(saturate((half)(((half)(((half)(_277 * 0.9165039h)) + ((half)(_276 * 0.07019043h)))) + ((half)(_278 * 0.013450623h))))));
        _299 = saturate((half)(saturate((half)(((half)(((half)(_277 * 0.109558105h)) + ((half)(_276 * 0.020614624h)))) + ((half)(_278 * 0.8696289h))))));
        _300 = max(0.020004272h, _178);
        _301 = saturate((half)(half(((float)((uint)((uint)(_145.y & 255)))) * 0.003921569f)));  // [sem: expr_sat]
        _303 = _79 & 126;
        bool __defer_78_339 = false;
        if ((uint)_80 > (uint)10) {
          _308 = select(or(((uint)_80 < (uint)20), (_80 == 107)), 0.0f, _301);
          _314 = (int)(_80) + (int)(-105);
          bool __defer_304_333 = false;
          bool __defer_304_329 = false;
          bool __defer_304_320 = false;
          if (!or((_80 == 98), or((_303 == 96), (_80 == 108)))) {
            if ((uint)_314 < (uint)2) {
              if (_190 == 1) {
                __defer_304_320 = true;
              } else {
                _330 = _308;
              }
              __defer_304_329 = true;
            } else {
              if (_80 == 65) {
                __defer_304_320 = true;
              } else {
                if (or((_80 == 24), (_80 == 29))) {
                  _334 = 0.0h;
                  _335 = (_80 == 40);
                  __defer_304_333 = true;
                } else {
                  if (_80 == 19) {
                    _340 = true;
                    _341 = _308;
                    __defer_78_339 = true;
                  } else {
                    _330 = _308;
                    __defer_304_329 = true;
                  }
                }
              }
            }
          } else {
            __defer_304_320 = true;
          }
          if (__defer_304_320) {
            _330 = 0.0h;
            __defer_304_329 = true;
          }
          if (__defer_304_329) {
            _331 = (_80 == 40);
            if (!((uint)_314 < (uint)2)) {
              _334 = _330;
              _335 = _331;
              __defer_304_333 = true;
            } else {
              _344 = _331;
              _345 = _330;
              _346 = true;
            }
          }
          if (__defer_304_333) {
            if (!or((_303 == 26), (_80 == 28))) {
              _340 = _335;
              _341 = _334;
              __defer_78_339 = true;
            } else {
              _344 = _335;
              _345 = _334;
              _346 = true;
            }
          }
        } else {
          _340 = false;
          _341 = _301;
          __defer_78_339 = true;
        }
        if (__defer_78_339) {
          _344 = _340;
          _345 = _341;
          _346 = (_80 == 107);
        }
        _348 = (_303 == 64);
        _349 = _lightingParams.x;
        _350 = (_349 > 0.5f);
        if (_350) {
          _357 = (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_92, _93), 0.0f))).y);
        } else {
          _357 = 0.0f;
        }
        _358 = float(_269 * _265);
        _359 = float(_269 * _266);
        _360 = float(_269 * _267);
        if ((_79 & 123) == 51) {
          _369 = (half)(saturate((half)(((half)(((half)(_298 + _297)) + _299)) * 1.2001953h)));
        } else {
          _369 = 1.0h;
        }
        _375 = ((half)(0.7001953h / (half)(min((half)(max((half)(max((half)(max(_297, _298)), _299)), 0.010002136h)), 0.7001953h)))) * _369;
        _388 = float(((half)(((half)(((half)(_375 * _297)) + -0.040008545h)) * _345)) + 0.040008545h);
        _389 = float(((half)(((half)(((half)(_375 * _298)) + -0.040008545h)) * _345)) + 0.040008545h);
        _390 = float(((half)(((half)(((half)(_375 * _299)) + -0.040008545h)) * _345)) + 0.040008545h);
        if (_350) {
          _399 = float(saturate((half)((half)(rsqrt((half)(dot(half3(_209, _210, _211), half3(_209, _210, _211))))) * _210)));
          _400 = _399 * _399;
          _401 = _400 * _400;
          _402 = _401 * _401;
          _405 = (_402 * _402) * (_357 * select(or((_80 == 29), or(_344, _346)), 0.0f, 1.0f));
          _410 = _358 - (_405 * _358);
          _411 = (_405 * (1.0f - _359)) + _359;
          _412 = _360 - (_405 * _360);
          _414 = rsqrt(dot(float3(_410, _411, _412), float3(_410, _411, _412)));  // [sem: invLength]
          _419 = (_410 * _414);
          _420 = (_411 * _414);
          _421 = (_412 * _414);
        } else {
          _419 = _358;
          _420 = _359;
          _421 = _360;
        }
        _422 = float(_300);
        _423 = _422 * _422;
        _424 = _423 * _423;
        _426 = float(_300 * 0.60009766h);
        _427 = _426 * _426;
        _428 = _427 * _427;
        _430 = __3__36__0__0__g_manyLightsHitData.Load(int3(_53, _55, 0));  // [sem: _3__36__0__0__g_manyLightsHitData_load]
        _440 = select((((int)(_430.x) | (int)(_430.y)) != 0), (((uint)((uint)(_430.x)) >> 16) & 32767), 32767);
        _443 = __3__37__0__0__g_manyLightsDataBuffer[_440]._position.x;
        _444 = __3__37__0__0__g_manyLightsDataBuffer[_440]._position.y;
        _445 = __3__37__0__0__g_manyLightsDataBuffer[_440]._position.z;
        _446 = __3__37__0__0__g_manyLightsDataBuffer[_440]._position.w;
        _448 = __3__37__0__0__g_manyLightsDataBuffer[_440]._color.x;
        _449 = __3__37__0__0__g_manyLightsDataBuffer[_440]._color.y;
        _450 = __3__37__0__0__g_manyLightsDataBuffer[_440]._color.z;
        // RenoDX: >>> [Patch: LocalLightHueCorrection] [Version: 1.16.00]
        // Description: Corrects the resolved local-light RGB toward the configured warm-fire hue and saturation before
        //              the color reaches its alpha, geometry, or scene-composite consumers. Only the already-resolved
        //              X/Y/Z color channels are rewritten; the W channel and resource index remain untouched.
        //              The explicit neutral-settings gate performs no helper call or RGB write when hue is 0 and
        //              saturation is 1, so the disabled path is the exact successor-A dataflow.
        if (LOCAL_LIGHT_HUE_CORRECTION > 0.0f || abs(LOCAL_LIGHT_SATURATION - 1.0f) > 1e-6f) {
          float3 _rndx_local_light_corrected = ApplyLocalLightHueCorrection(
              float3(_448, _449, _450),
              LOCAL_LIGHT_HUE_CORRECTION,
              LOCAL_LIGHT_SATURATION);
          _448 = _rndx_local_light_corrected.x;
          _449 = _rndx_local_light_corrected.y;
          _450 = _rndx_local_light_corrected.z;
        }
        // RenoDX: <<< [Patch: LocalLightHueCorrection]
        _451 = __3__37__0__0__g_manyLightsDataBuffer[_440]._color.w;
        _453 = __3__37__0__0__g_manyLightsDataBuffer[_440]._up.x;
        _454 = __3__37__0__0__g_manyLightsDataBuffer[_440]._up.y;
        _456 = __3__37__0__0__g_manyLightsDataBuffer[_440]._look.x;
        _457 = __3__37__0__0__g_manyLightsDataBuffer[_440]._look.y;
        _460 = _443 - _134;
        _461 = _444 - _135;
        _462 = _445 - _136;
        _468 = sqrt(((_460 * _460) + (_461 * _461)) + (_462 * _462));
        _469 = 1.0f / _468;
        _470 = _469 * _460;
        _471 = _469 * _461;
        _472 = _469 * _462;
        _477 = f16tof32(((uint)(_453 & 65535)));
        _478 = f16tof32(((uint)((uint)((uint)(_453)) >> 16)));
        _479 = f16tof32(((uint)(_454 & 65535)));
        _480 = f16tof32(((uint)((uint)((uint)(_454)) >> 16)));
        _482 = rsqrt(dot(float3(_477, _478, _479), float3(_477, _478, _479)));  // [sem: invLength]
        _483 = _482 * _477;
        _484 = _482 * _478;
        _485 = _482 * _479;
        _489 = f16tof32(((uint)(_456 & 65535)));
        _490 = f16tof32(((uint)((uint)((uint)(_456)) >> 16)));
        _491 = f16tof32(((uint)(_457 & 65535)));
        _493 = rsqrt(dot(float3(_489, _490, _491), float3(_489, _490, _491)));  // [sem: invLength]
        _494 = _493 * _489;
        _495 = _493 * _490;
        _496 = _493 * _491;
        _499 = (_495 * _485) - (_496 * _484);
        _502 = (_496 * _483) - (_494 * _485);
        _505 = (_494 * _484) - (_495 * _483);
        _507 = rsqrt(dot(float3(_499, _502, _505), float3(_499, _502, _505)));  // [sem: invLength]
        _508 = _499 * _507;
        _509 = _502 * _507;
        _510 = _505 * _507;
        if (!(!(_480 >= 0.0f))) {
          _517 = mad(_472, _485, mad(_471, _484, (_483 * _470)));
          _520 = mad(_472, _496, mad(_471, _495, (_494 * _470)));
          _528 = atan((-0.0f - _520) / (-0.0f - _517));
          _531 = (_517 > -0.0f);
          _532 = (_517 == -0.0f);
          _533 = (_520 <= -0.0f);
          _534 = (_520 > -0.0f);
          _551 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_470, _471, _472), float3(_494, _495, _496))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_457)) >> 16)))) * saturate(abs(select(and(_532, _533), 0.5f, select(and(_532, _534), -0.5f, (select(and(_531, _534), (_528 + -3.1415927f), select(and(_531, _533), (_528 + 3.1415927f), _528)) * 0.31830987f)))))) + _480)), 0.0f);
          _557 = (_551.x * _448);
          _558 = (_551.x * _449);
          _559 = (_551.x * _450);
        } else {
          _557 = _448;
          _558 = _449;
          _559 = _450;
        }
        _561 = _exposure2.x;
        _564 = _cavityParams.w;
        _577 = min(min(512.0f, ((_564 * 192.0f) + 128.0f)), ((((min(0.6f, ((_564 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_561 * 8.0f))) * dot(float3(_448, _449, _450), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        _578 = abs(_451);
        _581 = max((_578 * _578), (_468 * _468));
        _583 = _577 * _577;
        _588 = saturate(1.0f - ((_581 * _581) / (_583 * _583)));  // [sem: expr_sat]
        _594 = select((_451 > 99999.0f), 0.0f, _578);
        _595 = _143 * _134;
        _596 = _143 * _135;
        _597 = _143 * _136;
        _598 = _470 * _468;
        _599 = _471 * _468;
        _600 = _472 * _468;
        _601 = -0.0f - _595;
        _602 = -0.0f - _596;
        _603 = -0.0f - _597;
        _604 = dot(float3(_601, _602, _603), float3(_419, _420, _421));
        _605 = _604 * 2.0f;
        _609 = _601 - (_605 * _419);
        _610 = _602 - (_605 * _420);
        _611 = _603 - (_605 * _421);
        _613 = dot(float3(_494, _495, _496), float3(_598, _599, _600));
        _614 = -0.0f - _613;
        _616 = (float)((bool)(_613 < -0.0f));
        _623 = dot(float3(_358, _359, _360), float3(_494, _495, _496));
        _633 = ((_358 - (_623 * _494)) * _614) + ((_613 * _494) - _598);
        _634 = ((_359 - (_623 * _495)) * _614) + ((_613 * _495) - _599);
        _635 = ((_360 - (_623 * _496)) * _614) + ((_613 * _496) - _600);
        _640 = max(1e-09f, dot(float3(_494, _495, _496), float3(_609, _610, _611)));
        _644 = ((_609 * _613) / _640) - _598;
        _645 = ((_610 * _613) / _640) - _599;
        _646 = ((_611 * _613) / _640) - _600;
        if (_446 < -200.0f) {
          _650 = max(0.0f, (-200.0f - _446));
          _651 = -0.0f - _650;
          _657 = min(max(dot(float3(_483, _484, _485), float3((-0.0f - _598), (-0.0f - _599), (-0.0f - _600))), _651), _650);
          _661 = (_657 * _483) + _598;
          _662 = (_657 * _484) + _599;
          _663 = (_657 * _485) + _600;
          _665 = rsqrt(dot(float3(_661, _662, _663), float3(_661, _662, _663)));  // [sem: invLength]
          _671 = min(max(dot(float3(_483, _484, _485), float3(_644, _645, _646)), _651), _650);
          _788 = (_661 * _665);
          _789 = (_662 * _665);
          _790 = (_663 * _665);
          _791 = 1.0f;
          _792 = ((_671 * _483) + _598);
          _793 = ((_671 * _484) + _599);
          _794 = ((_671 * _485) + _600);
        } else {
          if (_446 < -100.0f) {
            _686 = sqrt(((_633 * _633) + (_634 * _634)) + (_635 * _635));
            _690 = min(_594, _686);
            _694 = (_690 * (_633 / _686)) + _598;
            _695 = (_690 * (_634 / _686)) + _599;
            _696 = (_690 * (_635 / _686)) + _600;
            _698 = rsqrt(dot(float3(_694, _695, _696), float3(_694, _695, _696)));  // [sem: invLength]
            _707 = sqrt(((_645 * _645) + (_644 * _644)) + (_646 * _646));
            _711 = min(_594, _707);
            _788 = (_694 * _698);
            _789 = (_695 * _698);
            _790 = (_696 * _698);
            _791 = _616;
            _792 = ((_711 * (_644 / _707)) + _598);
            _793 = ((_711 * (_645 / _707)) + _599);
            _794 = ((_711 * (_646 / _707)) + _600);
          } else {
            if (_446 < -0.0f) {
              _721 = abs(_446);
              _722 = -0.0f - _594;
              _725 = min(max(dot(float3(_508, _509, _510), float3(_633, _634, _635)), _722), _594);
              _732 = -0.0f - _721;
              _735 = min(max(dot(float3(_483, _484, _485), float3(_633, _634, _635)), _732), _721);
              _739 = ((_725 * _508) + _598) + (_735 * _483);
              _740 = ((_725 * _509) + _599) + (_735 * _484);
              _741 = ((_725 * _510) + _600) + (_735 * _485);
              _743 = rsqrt(dot(float3(_739, _740, _741), float3(_739, _740, _741)));  // [sem: invLength]
              _749 = min(max(dot(float3(_508, _509, _510), float3(_644, _645, _646)), _722), _594);
              _758 = min(max(dot(float3(_483, _484, _485), float3(_644, _645, _646)), _732), _721);
              _788 = (_739 * _743);
              _789 = (_740 * _743);
              _790 = (_741 * _743);
              _791 = _616;
              _792 = (((_749 * _508) + _598) + (_758 * _483));
              _793 = (((_749 * _509) + _599) + (_758 * _484));
              _794 = (((_749 * _510) + _600) + (_758 * _485));
            } else {
              _766 = dot(float3(_598, _599, _600), float3(_609, _610, _611));
              _770 = (_766 * _609) - _598;
              _771 = (_766 * _610) - _599;
              _772 = (_766 * _611) - _600;
              _780 = saturate(_594 / sqrt(((_770 * _770) + (_771 * _771)) + (_772 * _772)));  // [sem: expr_sat]
              _788 = _470;
              _789 = _471;
              _790 = _472;
              _791 = 1.0f;
              _792 = ((_780 * _770) + _598);
              _793 = ((_780 * _771) + _599);
              _794 = ((_780 * _772) + _600);
            }
          }
        }
        _796 = rsqrt(dot(float3(_792, _793, _794), float3(_792, _793, _794)));  // [sem: invLength]
        _797 = _796 * _792;
        _798 = _796 * _793;
        _799 = _796 * _794;
        _800 = _797 - _595;
        _801 = _798 - _596;
        _802 = _799 - _597;
        _804 = rsqrt(dot(float3(_800, _801, _802), float3(_800, _801, _802)));  // [sem: invLength]
        _805 = _800 * _804;
        _806 = _801 * _804;
        _807 = _802 * _804;
        _810 = max(dot(float3(_358, _359, _360), float3(_470, _471, _472)), dot(float3(_358, _359, _360), float3(_788, _789, _790))) * _791;
        _812 = dot(float3(_419, _420, _421), float3(_797, _798, _799)) * _791;
        _814 = saturate(dot(float3(_419, _420, _421), float3(_601, _602, _603)));  // [sem: expr_sat]
        _816 = saturate(dot(float3(_419, _420, _421), float3(_805, _806, _807)));  // [sem: expr_sat]
        _817 = dot(float3(_601, _602, _603), float3(_805, _806, _807));
        if (!(_810 <= 0.0f)) {
          _821 = saturate(1.0f - _817);  // [sem: expr_sat]
          _822 = _821 * _821;
          _824 = (_822 * _822) * _821;
          _827 = _824 * saturate(_389 * 50.0f);
          _828 = 1.0f - _824;
          _836 = saturate(_812);  // [sem: _812_sat]
          _837 = 1.0f - _423;
          _849 = (((_816 * _424) - _816) * _816) + 1.0f;
          _853 = (_424 / ((_849 * _849) * 3.1415927f)) * (0.5f / ((((_814 * _837) + _423) * _812) + (((_812 * _837) + _423) * _814)));
          _864 = (max((((_828 * _388) + _827) * _853), 0.0f) * _836);
          _865 = (max((((_828 * _389) + _827) * _853), 0.0f) * _836);
          _866 = (max((((_828 * _390) + _827) * _853), 0.0f) * _836);
          // RenoDX: >>> [Patch: MaterialDiffuseBRDF] [Version: 1.16.00]
          // Description: The native punctual-light diffuse term is a plain Lambert lobe (NdotL / pi), which loses the
          //              retro-reflection and rough-surface energy that microfacet diffuse models reproduce, so rough
          //              dielectrics lit by local lights look flat. This block optionally substitutes a physically based
          //              diffuse scalar (EON at mode 2, Hammon at mode 1) evaluated from the same NdotL, NdotV, LdotV/
          //              VdotH and roughness inputs the native lobe uses. Mode 0 is the default and keeps the exact
          //              native Lambert expression.
          if (DIFFUSE_BRDF_MODE >= 2.0f) {
            float _rndx_sNdotL = saturate(_810);
            float _rndx_LdotV = dot(float3(_797, _798, _799), float3(_601, _602, _603));
            _867 = _rndx_sNdotL * EON_DiffuseScalar(_rndx_sNdotL, _814, _rndx_LdotV, _422);
          } else if (DIFFUSE_BRDF_MODE >= 1.0f) {
            float _rndx_sNdotL = saturate(_810);
            _867 = _rndx_sNdotL * HammonDiffuseScalar(_rndx_sNdotL, _814, _816, _817, _422);
          } else {
            _867 = (_810 * 0.31830987f);
          }
          // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
        } else {
          _864 = 0.0f;
          _865 = 0.0f;
          _866 = 0.0f;
          _867 = 0.0f;
        }
        if (and((_80 != 65), _348)) {
          _875 = saturate(1.0f - _817);  // [sem: expr_sat]
          _876 = _875 * _875;
          _878 = (_876 * _876) * _875;
          _881 = _878 * saturate(_389 * 50.0f);
          _882 = 1.0f - _878;
          _890 = 1.0f - _427;
          _902 = (((_816 * _428) - _816) * _816) + 1.0f;
          _906 = (_428 / ((_902 * _902) * 3.1415927f)) * (0.5f / ((((_814 * _890) + _427) * _812) + (((_812 * _890) + _427) * _814)));
          _913 = saturate(_812) * 0.39990234f;
          _921 = ((max((((_882 * _388) + _881) * _906), 0.0f) * _913) + (_864 * 0.60009766f));
          _922 = ((max((((_882 * _389) + _881) * _906), 0.0f) * _913) + (_865 * 0.60009766f));
          _923 = ((max((((_882 * _390) + _881) * _906), 0.0f) * _913) + (_866 * 0.60009766f));
        } else {
          _921 = _864;
          _922 = _865;
          _923 = _866;
        }
        // RenoDX: >>> [Patch: MaterialDiffraction] [Version: 1.16.00]
        // Description: Smooth conductive and coated surfaces show a wavelength-dependent colour shift and fine
        //              speckle when lit by a small bright source; the native specular lobe is achromatic and cannot
        //              produce it. This block multiplies the local-light specular RGB by a per-channel diffraction
        //              tint derived from the half-vector geometry, roughness and screen position, weighted by the
        //              material gate so only materials flagged for it are affected. The multiplier is
        //              lerp(1, shift, DIFFRACTION * gate), so at strength 0 the specular is left exactly as native.
        if (DIFFRACTION > 0.0f && float(_345) > 0.0f) {
          float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
              _816, _814, _422,
              float2(_92, _93), (_nearFarProj.x / _83),
              float3(_805, _806, _807),
              float3(_419, _420, _421),
              float3(_388, _389, _390));
          float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * float(_345));
          _921 *= _rndx_dMod.x;
          _922 *= _rndx_dMod.y;
          _923 *= _rndx_dMod.z;
        }
        // RenoDX: <<< [Patch: MaterialDiffraction]
        // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
        // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
        //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
        //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
        //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
        if (SMOOTH_TERMINATOR > 0.0f) {
          float _rndx_st = CallistoSmoothTerminator(_810, _817, _816, SMOOTH_TERMINATOR, 0.5f);
          _867 *= _rndx_st;
          _921 *= _rndx_st;
          _922 *= _rndx_st;
          _923 *= _rndx_st;
        }
        // RenoDX: <<< [Patch: MaterialSmoothTerminator]
        _925 = saturate((_588 * _588) * (1.0f / _581)) * (((float)((bool)((((float)((uint)((uint)(_430.x & 65535)))) * 0.01560998f) >= 1000.0f))) * asfloat(_430.y));
        _926 = _925 * _557;
        _927 = _925 * _558;
        _928 = _925 * _559;
        _932 = float(_178);
        if (and((_190 != 3), _348)) {
          _936 = _cavityParams.z;
          _946 = select((_936 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
        } else {
          _946 = saturate(exp2((_932 * _932) * ((_82 / _83) * -0.00577078f)));  // [sem: expr_sat]
        }
        _947 = _cavityParams.x;
        _949 = select((_947 == 0.0f), 1.0f, _946);
        _950 = float(_345);
        _951 = float(_297);
        _952 = float(_298);
        _953 = float(_299);
        _959 = 0.7f / min(max(max(max(_951, _952), _953), 0.01f), 0.7f);
        _969 = (((_959 * _951) + -0.04f) * _950) + 0.04f;
        _970 = (((_959 * _952) + -0.04f) * _950) + 0.04f;
        _971 = (((_959 * _953) + -0.04f) * _950) + 0.04f;
        if (_348) {
          _977 = (_969 * _949);
          _978 = (_970 * _949);
          _979 = (_971 * _949);
        } else {
          _977 = _969;
          _978 = _970;
          _979 = _971;
        }
        _984 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, saturate(_604)), (1.0f - _422)), 0.0f);
        _996 = (_921 * _926) / max(0.01f, ((_984.x * _977) + _984.y));
        _997 = (_922 * _927) / max(0.01f, ((_984.x * _978) + _984.y));
        _998 = (_923 * _928) / max(0.01f, ((_984.x * _979) + _984.y));
        _999 = dot(float3(_996, _997, _998), float3(0.212671f, 0.71516f, 0.072169f));
        _1001 = _exposure3.w;
        _1005 = min((_1001 * 8192.0f), _999) / max(1e-06f, _999);
        _1007 = _exposure4.x;
        _1008 = _1007 * _867;
        _1021 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_996 * _1005)))));
        _1022 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_997 * _1005)))));
        _1023 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_998 * _1005)))));
        _1036 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_926 * _1008)))));
        _1037 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_927 * _1008)))));
        _1038 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_928 * _1008)))));
        _1039 = dot(float3(_1036, _1037, _1038), float3(0.212671f, 0.71516f, 0.072169f));
        __3__38__0__1__g_sceneDiffuseUAV[int2(_53, _55)] = float4(_1036, _1037, _1038, 0.0f);
        [branch]
        if (or(or(or((_1021 > 0.0f), (_1022 > 0.0f)), (_1023 > 0.0f)), (_1039 > 0.0f))) {
          __3__38__0__1__g_specularResultUAV[int2(_53, _55)] = float4(_1021, _1022, _1023, _1039);
        }
      }
    }
  }
}
