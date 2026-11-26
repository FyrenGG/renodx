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

Texture2D<float2> __3__36__0__0__g_velocity : register(t22, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t24, space36);

Texture2D<uint> __3__36__0__0__g_depthStencilPrev : register(t88, space36);

RWTexture2D<float4> __3__38__0__1__g_sceneDiffuseUAV : register(u4, space38);

RWTexture2D<float4> __3__38__0__1__g_specularResultUAV : register(u6, space38);

RWTexture2D<float3> __3__38__0__1__g_glareManyLightsSpecularUAV : register(u11, space38);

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
  uint2 _glareManyLightsSpecularSize : packoffset(c002.x);
  float4 _glareManyLightsSpecularAccumulation : packoffset(c003.x);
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
  float _29;
  float _30;
  float _31;
  int _32;
  int _33;
  int4 _41;
  int _42;
  int _43;
  int _44;
  int _45;
  int _51;
  int _55;
  uint _61;
  uint _63;
  int _293;
  half _478;
  half _482;
  bool _483;
  bool _488;
  half _489;
  bool _492;
  half _493;
  bool _494;
  float _505;
  half _517;
  float _567;
  float _568;
  float _569;
  float _690;
  float _691;
  float _692;
  float _832;
  float _833;
  float _834;
  float _835;
  float _889;
  float _890;
  float _891;
  float _914;
  float _945;
  float _946;
  float _947;
  float _1042;
  float _1061;
  float _1062;
  float _1063;
  float _1064;
  float _1112;
  float _1123;
  float _1124;
  float _1125;
  float _73;
  uint _77;
  int _79;
  float _82;
  int _87;
  float _89;
  float _90;
  float _91;
  float _92;
  float _93;
  float _96;
  float _97;
  float _99;
  float _101;
  float _103;
  float _104;
  float _105;
  float _106;
  float _108;
  float _109;
  float _110;
  float _111;
  float _113;
  float _114;
  float _115;
  float _116;
  float _118;
  float _119;
  float _120;
  float _121;
  float _137;
  float _138;
  float _139;
  float _140;
  float _147;
  int _149;
  uint _160;
  uint _168;
  uint _176;
  uint _184;
  uint _192;
  uint _200;
  uint _208;
  uint _216;
  uint _224;
  uint _232;
  uint _240;
  uint _248;
  uint _256;
  uint _264;
  uint _272;
  uint _280;
  uint4 _295;
  float4 _301;
  half _310;
  half _314;
  half _319;
  half _328;
  uint _340;
  float _351;
  float _352;
  float _353;
  float _355;
  half _359;
  half _360;
  half _361;
  half _364;
  half _365;
  float _370;
  float _371;
  float _375;
  float _377;
  float _384;
  float _385;
  float _386;
  float _388;
  float _391;
  float _392;
  float _393;
  float _394;
  float _401;
  float _402;
  float _403;
  half _415;
  half _416;
  half _417;
  half _419;
  half _426;
  half _427;
  half _428;
  half _447;
  half _448;
  half _449;
  half _450;
  half _451;
  bool _452;
  int _453;
  half _458;
  int _462;
  bool _479;
  bool _496;
  float _497;
  bool _498;
  float _506;
  float _507;
  float _508;
  half _523;
  float _536;
  float _537;
  float _538;
  float _547;
  float _548;
  float _549;
  float _550;
  float _553;
  float _558;
  float _559;
  float _560;
  float _562;
  float _570;
  float _571;
  float _572;
  float _574;
  float _575;
  float _576;
  uint2 _578;
  int _588;
  float _591;
  float _592;
  float _593;
  float _595;
  float _596;
  float _597;
  float _598;
  int _600;
  int _601;
  int _603;
  int _604;
  float _607;
  float _608;
  float _609;
  float _615;
  float _616;
  float _617;
  float _618;
  float _619;
  float _624;
  float _625;
  float _626;
  float _627;
  float _629;
  float _633;
  float _634;
  float _635;
  float _637;
  float _638;
  float _639;
  float _640;
  float _650;
  float _653;
  float _661;
  bool _664;
  bool _665;
  bool _666;
  bool _667;
  float _684;
  float _694;
  float _697;
  float _710;
  float _711;
  float _714;
  float _716;
  float _721;
  float _728;
  float _729;
  float _730;
  float _731;
  float _732;
  float _733;
  float _734;
  float _735;
  float _736;
  float _737;
  float _738;
  float _742;
  float _743;
  float _744;
  float _745;
  float _749;
  float _750;
  float _751;
  float _759;
  float _763;
  float _764;
  float _765;
  float _767;
  float _768;
  float _769;
  float _770;
  float _771;
  float _772;
  float _773;
  float _775;
  float _776;
  float _777;
  float _778;
  float _779;
  float _780;
  float _782;
  float _784;
  float _785;
  float _789;
  float _790;
  float _792;
  float _795;
  float _796;
  float _804;
  float _805;
  float _817;
  float _821;
  float _843;
  float _844;
  float _846;
  float _849;
  float _850;
  float _858;
  float _870;
  float _874;
  float _881;
  float _893;
  float _894;
  float _895;
  float _896;
  float _900;
  float _904;
  float _915;
  float _917;
  float _918;
  float _919;
  float _920;
  float _921;
  float _927;
  float _937;
  float _938;
  float _939;
  float2 _952;
  float _961;
  float _962;
  float _963;
  float _964;
  float _965;
  float _966;
  float _967;
  float _969;
  float _973;
  float _974;
  float _975;
  float _976;
  int _978;
  int _979;
  float _980;
  float _981;
  int _986;
  int _987;
  float _1005;
  float _1018;
  float _1019;
  float _1020;
  float _1023;
  float _1025;
  float _1027;
  float _1029;
  float _1033;
  float _1043;
  float _1044;
  float _1053;
  float _1057;
  float2 _1099;
  float _1102;
  float _1103;
  float _1116;
  float _1117;
  float _1118;
  float _1132;
  float _1133;
  float _1134;
  float _1147;
  float _1148;
  float _1149;
  bool _1177;
  float _1184;
  float _1185;
  float _1195;
  float _1196;
  float _1197;
  float _1210;
  float _1211;
  float _1212;
  float _1213;
  int _20[4];
  _29 = _bufferSizeAndInvSize.x;
  _30 = _bufferSizeAndInvSize.z;
  _31 = _bufferSizeAndInvSize.w;
  _32 = (int)(SV_GroupID.x) & 3;
  _33 = (uint)((uint)(_32)) >> 1;
  _41 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 5))]);
  _42 = _41.x;
  _43 = _41.y;
  _44 = _41.z;
  _45 = _41.w;
  _20[0] = _42;
  _20[1] = _43;
  _20[2] = _44;
  _20[3] = _45;
  _51 = _20[(((uint)(SV_GroupID.x) >> 3) & 3)];
  _55 = select((((int)(SV_GroupID.x) & 4) == 0), _51, ((uint)((uint)(_51)) >> 16));
  _61 = (uint)((uint)((uint)((int)((int)(_32) - (int)((int)(_33) << 1)) << 4)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_55)) << 5)) & 8160));
  _63 = (uint)((uint)((uint)((int)(_33) << 4)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_55)) >> 3) & 8160));
  [branch]
  if (!(((((uint)(__3__36__0__0__g_tiledManyLightsMasks.Load(int3(((uint)((uint)(_61)) >> 5), ((uint)((uint)(_63)) >> 5), 0)))).x) & 1) == 0)) {
    _73 = _lightingParams.z;
    if (_73 > 0.0f) {
      _77 = __3__36__0__0__g_depthStencil.Load(int3(_61, _63, 0));  // [sem: _3__36__0__0__g_depthStencil_load]
      _79 = (uint)((uint)(_77.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
      _82 = ((float)((uint)((uint)(_77.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
      if (!or((_82 < 1e-07f), (_82 == 1.0f))) {
        _87 = _79 & 127;
        _89 = _nearFarProj.x;
        _90 = max(1e-07f, _82);
        _91 = _89 / _90;
        _92 = (float)((uint)((uint)(_61)));
        _93 = (float)((uint)((uint)(_63)));
        _96 = (_92 + 0.5f) * _30;
        _97 = (_93 + 0.5f) * _31;
        _99 = (_96 * 2.0f) + -1.0f;
        _101 = 1.0f - (_97 * 2.0f);
        _103 = _invViewProjRelative[0].x;
        _104 = _invViewProjRelative[1].x;
        _105 = _invViewProjRelative[2].x;
        _106 = _invViewProjRelative[3].x;
        _108 = _invViewProjRelative[0].y;
        _109 = _invViewProjRelative[1].y;
        _110 = _invViewProjRelative[2].y;
        _111 = _invViewProjRelative[3].y;
        _113 = _invViewProjRelative[0].z;
        _114 = _invViewProjRelative[1].z;
        _115 = _invViewProjRelative[2].z;
        _116 = _invViewProjRelative[3].z;
        _118 = _invViewProjRelative[0].w;
        _119 = _invViewProjRelative[1].w;
        _120 = _invViewProjRelative[2].w;
        _121 = _invViewProjRelative[3].w;
        _137 = mad(_116, _90, mad(_111, _101, (_106 * _99))) + _121;
        _138 = (mad(_113, _90, mad(_108, _101, (_103 * _99))) + _118) / _137;
        _139 = (mad(_114, _90, mad(_109, _101, (_104 * _99))) + _119) / _137;
        _140 = (mad(_115, _90, mad(_110, _101, (_105 * _99))) + _120) / _137;
        _147 = 1.0f / sqrt(((_139 * _139) + (_138 * _138)) + (_140 * _140));
        _149 = _frameNumber.x;
        _160 = (uint)((uint)((((int)((uint)((uint)((uint)(_149)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_149)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_149)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_93 * _29) + _92));
        _168 = (uint)((uint)((((int)((uint)((uint)((uint)(_160)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_160)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_160)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_149));
        _176 = (uint)((uint)((((int)((uint)((uint)((uint)(_168)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_168)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_168)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_160));
        _184 = (uint)((uint)((((int)((uint)((uint)((uint)(_176)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_176)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_176)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_168));
        _192 = (uint)((uint)((((int)((uint)((uint)((uint)(_184)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_184)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_184)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_176));
        _200 = (uint)((uint)((((int)((uint)((uint)((uint)(_192)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_192)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_192)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_184));
        _208 = (uint)((uint)((((int)((uint)((uint)((uint)(_200)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_200)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_200)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_192));
        _216 = (uint)((uint)((((int)((uint)((uint)((uint)(_208)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_208)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_208)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_200));
        _224 = (uint)((uint)((((int)((uint)((uint)((uint)(_216)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_216)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_216)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_208));
        _232 = (uint)((uint)((((int)((uint)((uint)((uint)(_224)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_224)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_224)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_216));
        _240 = (uint)((uint)((((int)((uint)((uint)((uint)(_232)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_232)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_232)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_224));
        _248 = (uint)((uint)((((int)((uint)((uint)((uint)(_240)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_240)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_240)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_232));
        _256 = (uint)((uint)((((int)((uint)((uint)((uint)(_248)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_248)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_248)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_240));
        _264 = (uint)((uint)((((int)((uint)((uint)((uint)(_256)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_256)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_256)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_248));
        _272 = (uint)((uint)((((int)((uint)((uint)((uint)(_264)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_264)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_264)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_256));
        _280 = (uint)((uint)((((int)((uint)((uint)((uint)(_272)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_272)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_272)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_264));
        if ((_272 & 16777215) == 0) {
          _293 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_280)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_280)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_280)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_272))));
        } else {
          _293 = _272;
        }
        _295 = __3__36__0__0__g_baseColor.Load(int3(_61, _63, 0));  // [sem: _3__36__0__0__g_baseColor_load]
        _301 = __3__36__0__0__g_normal.Load(int3(_61, _63, 0));  // [sem: _3__36__0__0__g_normal_load]
        _310 = half(((float)((uint)((uint)(((uint)((uint)(_295.x)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _314 = half(((float)((uint)((uint)(_295.x & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _319 = half(((float)((uint)((uint)(((uint)((uint)(_295.y)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _328 = half(((float)((uint)((uint)(((uint)((uint)(_295.z)) >> 8) & 255)))) * 0.003921569f);  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _340 = (uint)((_301.w * 3.0f) + 0.5f);  // [sem: _3__36__0__0__g_normal_load_derived]
        _351 = (saturate(_301.x * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
        _352 = (saturate(_301.y * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
        _353 = (saturate(_301.z * 1.0009785f) * 2.0f) + -1.0f;  // [sem: _3__36__0__0__g_normal_load_derived]
        _355 = rsqrt(dot(float3(_351, _352, _353), float3(_351, _352, _353)));  // [sem: invLength]
        _359 = half(_355 * _351);
        _360 = half(_355 * _352);
        _361 = half(_353 * _355);
        // [sem: _3__36__0__0__g_baseColor_load_derived]
        _364 = ((half)((half)(half(((float)((uint)((uint)(((uint)((uint)(_295.w)) >> 8) & 255)))) * 0.003921569f)) * 2.0h)) + -1.0h;
        _365 = ((half)((half)(half(((float)((uint)((uint)(_295.w & 255)))) * 0.003921569f)) * 2.0h)) + -1.0h;  // [sem: _3__36__0__0__g_baseColor_load_derived]
        _370 = float(_364 + _365) * 0.5f;
        _371 = float(_364 - _365) * 0.5f;
        _375 = (1.0f - abs(_370)) - abs(_371);
        _377 = rsqrt(dot(float3(_370, _371, _375), float3(_370, _371, _375)));  // [sem: invLength]
        _384 = float(_359);
        _385 = float(_360);
        _386 = float(_361);
        _388 = select((_361 >= 0.0h), 1.0f, -1.0f);
        _391 = -0.0f - (1.0f / (_388 + _386));
        _392 = _385 * _391;
        _393 = _392 * _384;
        _394 = _388 * _384;
        _401 = float(half(_377 * _370));
        _402 = float(half(_377 * _371));
        _403 = float(half(_377 * _375));
        _415 = half(mad(_403, _384, mad(_402, _393, (_401 * (((_394 * _384) * _391) + 1.0f)))));
        _416 = half(mad(_403, _385, mad(_402, ((_392 * _385) + _388), ((_401 * _388) * _393))));
        _417 = half(mad(_403, _386, mad(_402, (-0.0f - _385), (-0.0f - (_394 * _401)))));
        _419 = rsqrt((half)(dot(half3(_415, _416, _417), half3(_415, _416, _417))));  // [sem: invLength]
        _426 = saturate((half)(_310 * _310));  // [sem: expr_sat]
        _427 = saturate((half)(_314 * _314));  // [sem: expr_sat]
        _428 = saturate((half)(_319 * _319));  // [sem: expr_sat]
        // [sem: expr_sat]
        _447 = saturate((half)(saturate((half)(((half)(((half)(_427 * 0.3395996h)) + ((half)(_426 * 0.61328125h)))) + ((half)(_428 * 0.04736328h))))));
        // [sem: expr_sat]
        _448 = saturate((half)(saturate((half)(((half)(((half)(_427 * 0.9165039h)) + ((half)(_426 * 0.07019043h)))) + ((half)(_428 * 0.013450623h))))));
        // [sem: expr_sat]
        _449 = saturate((half)(saturate((half)(((half)(((half)(_427 * 0.109558105h)) + ((half)(_426 * 0.020614624h)))) + ((half)(_428 * 0.8696289h))))));
        _450 = max(0.020004272h, _328);
        _451 = saturate((half)(half(((float)((uint)((uint)(_295.y & 255)))) * 0.003921569f)));  // [sem: expr_sat]
        _452 = ((uint)_87 > (uint)10);
        _453 = _79 & 126;
        bool __defer_292_487 = false;
        if (_452) {
          _458 = select(or(((uint)_87 < (uint)20), (_87 == 107)), 0.0f, _451);
          _462 = (int)(_87) + (int)(-105);
          bool __defer_454_481 = false;
          bool __defer_454_477 = false;
          bool __defer_454_468 = false;
          if (!or((_453 == 96), (_87 == 98))) {
            if ((uint)_462 < (uint)2) {
              if (_340 == 1) {
                __defer_454_468 = true;
              } else {
                _478 = _458;
              }
              __defer_454_477 = true;
            } else {
              if (_87 == 65) {
                __defer_454_468 = true;
              } else {
                if (or((_87 == 24), (_87 == 29))) {
                  _482 = 0.0h;
                  _483 = (_87 == 40);
                  __defer_454_481 = true;
                } else {
                  if (_87 == 19) {
                    _488 = true;
                    _489 = _458;
                    __defer_292_487 = true;
                  } else {
                    _478 = _458;
                    __defer_454_477 = true;
                  }
                }
              }
            }
          } else {
            __defer_454_468 = true;
          }
          if (__defer_454_468) {
            _478 = 0.0h;
            __defer_454_477 = true;
          }
          if (__defer_454_477) {
            _479 = (_87 == 40);
            if (!((uint)_462 < (uint)2)) {
              _482 = _478;
              _483 = _479;
              __defer_454_481 = true;
            } else {
              _492 = _479;
              _493 = _478;
              _494 = true;
            }
          }
          if (__defer_454_481) {
            if (!or((_453 == 26), (_87 == 28))) {
              _488 = _483;
              _489 = _482;
              __defer_292_487 = true;
            } else {
              _492 = _483;
              _493 = _482;
              _494 = true;
            }
          }
        } else {
          _488 = false;
          _489 = _451;
          __defer_292_487 = true;
        }
        if (__defer_292_487) {
          _492 = _488;
          _493 = _489;
          _494 = (_87 == 107);
        }
        _496 = (_453 == 64);
        _497 = _lightingParams.x;
        _498 = (_497 > 0.5f);
        if (_498) {
          _505 = (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_96, _97), 0.0f))).y);
        } else {
          _505 = 0.0f;
        }
        _506 = float(_419 * _415);
        _507 = float(_419 * _416);
        _508 = float(_419 * _417);
        if ((_79 & 123) == 51) {
          _517 = (half)(saturate((half)(((half)(((half)(_448 + _447)) + _449)) * 1.2001953h)));
        } else {
          _517 = 1.0h;
        }
        _523 = ((half)(0.7001953h / (half)(min((half)(max((half)(max((half)(max(_447, _448)), _449)), 0.010002136h)), 0.7001953h)))) * _517;
        _536 = float(((half)(((half)(((half)(_523 * _447)) + -0.040008545h)) * _493)) + 0.040008545h);
        _537 = float(((half)(((half)(((half)(_523 * _448)) + -0.040008545h)) * _493)) + 0.040008545h);
        _538 = float(((half)(((half)(((half)(_523 * _449)) + -0.040008545h)) * _493)) + 0.040008545h);
        if (_498) {
          _547 = float(saturate((half)((half)(rsqrt((half)(dot(half3(_359, _360, _361), half3(_359, _360, _361))))) * _360)));
          _548 = _547 * _547;
          _549 = _548 * _548;
          _550 = _549 * _549;
          _553 = (_550 * _550) * (_505 * select(or((_87 == 29), or(_492, _494)), 0.0f, 1.0f));
          _558 = _506 - (_553 * _506);
          _559 = (_553 * (1.0f - _507)) + _507;
          _560 = _508 - (_553 * _508);
          _562 = rsqrt(dot(float3(_558, _559, _560), float3(_558, _559, _560)));  // [sem: invLength]
          _567 = (_558 * _562);
          _568 = (_559 * _562);
          _569 = (_560 * _562);
        } else {
          _567 = _506;
          _568 = _507;
          _569 = _508;
        }
        _570 = float(_450);
        _571 = _570 * _570;
        _572 = _571 * _571;
        _574 = float(_450 * 0.60009766h);
        _575 = _574 * _574;
        _576 = _575 * _575;
        _578 = __3__36__0__0__g_manyLightsHitData.Load(int3(_61, _63, 0));  // [sem: _3__36__0__0__g_manyLightsHitData_load]
        _588 = select((((int)(_578.x) | (int)(_578.y)) != 0), (((uint)((uint)(_578.x)) >> 16) & 32767), 32767);
        _591 = __3__37__0__0__g_manyLightsDataBuffer[_588]._position.x;
        _592 = __3__37__0__0__g_manyLightsDataBuffer[_588]._position.y;
        _593 = __3__37__0__0__g_manyLightsDataBuffer[_588]._position.z;
        _595 = __3__37__0__0__g_manyLightsDataBuffer[_588]._color.x;
        _596 = __3__37__0__0__g_manyLightsDataBuffer[_588]._color.y;
        _597 = __3__37__0__0__g_manyLightsDataBuffer[_588]._color.z;
        // RenoDX: >>> [Patch: LocalLightHueCorrection] [Version: 1.16.00]
        // Description: Corrects the resolved local-light RGB toward the configured warm-fire hue and saturation before
        //              the color reaches its alpha, geometry, or scene-composite consumers. Only the already-resolved
        //              X/Y/Z color channels are rewritten; the W channel and resource index remain untouched.
        //              The explicit neutral-settings gate performs no helper call or RGB write when hue is 0 and
        //              saturation is 1, so the disabled path is the exact successor-A dataflow.
        if (LOCAL_LIGHT_HUE_CORRECTION > 0.0f || abs(LOCAL_LIGHT_SATURATION - 1.0f) > 1e-6f) {
          float3 _rndx_local_light_corrected = ApplyLocalLightHueCorrection(
              float3(_595, _596, _597),
              LOCAL_LIGHT_HUE_CORRECTION,
              LOCAL_LIGHT_SATURATION);
          _595 = _rndx_local_light_corrected.x;
          _596 = _rndx_local_light_corrected.y;
          _597 = _rndx_local_light_corrected.z;
        }
        // RenoDX: <<< [Patch: LocalLightHueCorrection]
        _598 = __3__37__0__0__g_manyLightsDataBuffer[_588]._color.w;
        _600 = __3__37__0__0__g_manyLightsDataBuffer[_588]._up.x;
        _601 = __3__37__0__0__g_manyLightsDataBuffer[_588]._up.y;
        _603 = __3__37__0__0__g_manyLightsDataBuffer[_588]._look.x;
        _604 = __3__37__0__0__g_manyLightsDataBuffer[_588]._look.y;
        _607 = _591 - _138;
        _608 = _592 - _139;
        _609 = _593 - _140;
        _615 = sqrt(((_607 * _607) + (_608 * _608)) + (_609 * _609));
        _616 = 1.0f / _615;
        _617 = _616 * _607;
        _618 = _616 * _608;
        _619 = _616 * _609;
        _624 = f16tof32(((uint)(_600 & 65535)));
        _625 = f16tof32(((uint)((uint)((uint)(_600)) >> 16)));
        _626 = f16tof32(((uint)(_601 & 65535)));
        _627 = f16tof32(((uint)((uint)((uint)(_601)) >> 16)));
        _629 = rsqrt(dot(float3(_624, _625, _626), float3(_624, _625, _626)));  // [sem: invLength]
        _633 = f16tof32(((uint)(_603 & 65535)));
        _634 = f16tof32(((uint)((uint)((uint)(_603)) >> 16)));
        _635 = f16tof32(((uint)(_604 & 65535)));
        _637 = rsqrt(dot(float3(_633, _634, _635), float3(_633, _634, _635)));  // [sem: invLength]
        _638 = _637 * _633;
        _639 = _637 * _634;
        _640 = _637 * _635;
        if (!(!(_627 >= 0.0f))) {
          _650 = mad(_619, (_629 * _626), mad(_618, (_629 * _625), ((_617 * _624) * _629)));
          _653 = mad(_619, _640, mad(_618, _639, (_638 * _617)));
          _661 = atan((-0.0f - _653) / (-0.0f - _650));
          _664 = (_650 > -0.0f);
          _665 = (_650 == -0.0f);
          _666 = (_653 <= -0.0f);
          _667 = (_653 > -0.0f);
          // [sem: _3__36__0__0__g_lightProfile_sampleLod]
          _684 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_617, _618, _619), float3(_638, _639, _640))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_604)) >> 16)))) * saturate(abs(select(and(_665, _666), 0.5f, select(and(_665, _667), -0.5f, (select(and(_664, _667), (_661 + -3.1415927f), select(and(_664, _666), (_661 + 3.1415927f), _661)) * 0.31830987f)))))) + _627)), 0.0f);
          _690 = (_684.x * _595);
          _691 = (_684.x * _596);
          _692 = (_684.x * _597);
        } else {
          _690 = _595;
          _691 = _596;
          _692 = _597;
        }
        _694 = _exposure2.x;
        _697 = _cavityParams.w;
        _710 = min(min(512.0f, ((_697 * 192.0f) + 128.0f)), ((((min(0.6f, ((_697 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_694 * 8.0f))) * dot(float3(_595, _596, _597), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        _711 = abs(_598);
        _714 = max((_711 * _711), (_615 * _615));
        _716 = _710 * _710;
        _721 = saturate(1.0f - ((_714 * _714) / (_716 * _716)));  // [sem: expr_sat]
        _728 = _147 * _138;
        _729 = _147 * _139;
        _730 = _147 * _140;
        _731 = _617 * _615;
        _732 = _618 * _615;
        _733 = _619 * _615;
        _734 = -0.0f - _728;
        _735 = -0.0f - _729;
        _736 = -0.0f - _730;
        _737 = dot(float3(_734, _735, _736), float3(_567, _568, _569));
        _738 = _737 * 2.0f;
        _742 = _734 - (_738 * _567);
        _743 = _735 - (_738 * _568);
        _744 = _736 - (_738 * _569);
        _745 = dot(float3(_731, _732, _733), float3(_742, _743, _744));
        _749 = (_742 * _745) - _731;
        _750 = (_743 * _745) - _732;
        _751 = (_744 * _745) - _733;
        _759 = saturate(select((_598 > 99999.0f), 0.0f, _711) / sqrt(((_749 * _749) + (_750 * _750)) + (_751 * _751)));  // [sem: expr_sat]
        _763 = (_749 * _759) + _731;
        _764 = (_750 * _759) + _732;
        _765 = (_751 * _759) + _733;
        _767 = rsqrt(dot(float3(_763, _764, _765), float3(_763, _764, _765)));  // [sem: invLength]
        _768 = _763 * _767;
        _769 = _764 * _767;
        _770 = _765 * _767;
        _771 = _768 - _728;
        _772 = _769 - _729;
        _773 = _770 - _730;
        _775 = rsqrt(dot(float3(_771, _772, _773), float3(_771, _772, _773)));  // [sem: invLength]
        _776 = _771 * _775;
        _777 = _772 * _775;
        _778 = _773 * _775;
        _779 = dot(float3(_506, _507, _508), float3(_768, _769, _770));
        _780 = dot(float3(_567, _568, _569), float3(_768, _769, _770));
        _782 = saturate(dot(float3(_567, _568, _569), float3(_734, _735, _736)));  // [sem: expr_sat]
        _784 = saturate(dot(float3(_567, _568, _569), float3(_776, _777, _778)));  // [sem: expr_sat]
        _785 = dot(float3(_734, _735, _736), float3(_776, _777, _778));
        if (!(_779 <= 0.0f)) {
          _789 = saturate(1.0f - _785);  // [sem: expr_sat]
          _790 = _789 * _789;
          _792 = (_790 * _790) * _789;
          _795 = _792 * saturate(_537 * 50.0f);
          _796 = 1.0f - _792;
          _804 = saturate(_780);  // [sem: _780_sat]
          _805 = 1.0f - _571;
          _817 = (((_784 * _572) - _784) * _784) + 1.0f;
          _821 = (_572 / ((_817 * _817) * 3.1415927f)) * (0.5f / ((((_782 * _805) + _571) * _780) + (_782 * ((_780 * _805) + _571))));
          _832 = (max((((_796 * _536) + _795) * _821), 0.0f) * _804);
          _833 = (max((((_796 * _537) + _795) * _821), 0.0f) * _804);
          _834 = (max((((_796 * _538) + _795) * _821), 0.0f) * _804);
          // RenoDX: >>> [Patch: MaterialDiffuseBRDF] [Version: 1.16.00]
          // Description: The native punctual-light diffuse term is a plain Lambert lobe (NdotL / pi), which loses the
          //              retro-reflection and rough-surface energy that microfacet diffuse models reproduce, so rough
          //              dielectrics lit by local lights look flat. This block optionally substitutes a physically based
          //              diffuse scalar (EON at mode 2, Hammon at mode 1) evaluated from the same NdotL, NdotV, LdotV/
          //              VdotH and roughness inputs the native lobe uses. Mode 0 is the default and keeps the exact
          //              native Lambert expression.
          if (DIFFUSE_BRDF_MODE >= 2.0f) {
            float _rndx_sNdotL = saturate(_779);
            float _rndx_LdotV = dot(float3(_768, _769, _770), float3(_734, _735, _736));
            _835 = _rndx_sNdotL * EON_DiffuseScalar(_rndx_sNdotL, _782, _rndx_LdotV, _570);
          } else if (DIFFUSE_BRDF_MODE >= 1.0f) {
            float _rndx_sNdotL = saturate(_779);
            _835 = _rndx_sNdotL * HammonDiffuseScalar(_rndx_sNdotL, _782, _784, _785, _570);
          } else {
            _835 = (_779 * 0.31830987f);
          }
          // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
        } else {
          _832 = 0.0f;
          _833 = 0.0f;
          _834 = 0.0f;
          _835 = 0.0f;
        }
        if (and((_87 != 65), _496)) {
          _843 = saturate(1.0f - _785);  // [sem: expr_sat]
          _844 = _843 * _843;
          _846 = (_844 * _844) * _843;
          _849 = _846 * saturate(_537 * 50.0f);
          _850 = 1.0f - _846;
          _858 = 1.0f - _575;
          _870 = (((_784 * _576) - _784) * _784) + 1.0f;
          _874 = (_576 / ((_870 * _870) * 3.1415927f)) * (0.5f / ((((_782 * _858) + _575) * _780) + (_782 * ((_780 * _858) + _575))));
          _881 = saturate(_780) * 0.39990234f;
          _889 = ((max((((_850 * _536) + _849) * _874), 0.0f) * _881) + (_832 * 0.60009766f));
          _890 = ((max((((_850 * _537) + _849) * _874), 0.0f) * _881) + (_833 * 0.60009766f));
          _891 = ((max((((_850 * _538) + _849) * _874), 0.0f) * _881) + (_834 * 0.60009766f));
        } else {
          _889 = _832;
          _890 = _833;
          _891 = _834;
        }
        // RenoDX: >>> [Patch: MaterialDiffraction] [Version: 1.16.00]
        // Description: Smooth conductive and coated surfaces show a wavelength-dependent colour shift and fine
        //              speckle when lit by a small bright source; the native specular lobe is achromatic and cannot
        //              produce it. This block multiplies the local-light specular RGB by a per-channel diffraction
        //              tint derived from the half-vector geometry, roughness and screen position, weighted by the
        //              material gate so only materials flagged for it are affected. The multiplier is
        //              lerp(1, shift, DIFFRACTION * gate), so at strength 0 the specular is left exactly as native.
        if (DIFFRACTION > 0.0f && float(_493) > 0.0f) {
          float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
              _784, _782, _570,
              float2(_96, _97), (_nearFarProj.x / _90),
              float3(_776, _777, _778),
              float3(_567, _568, _569),
              float3(_536, _537, _538));
          float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * float(_493));
          _889 *= _rndx_dMod.x;
          _890 *= _rndx_dMod.y;
          _891 *= _rndx_dMod.z;
        }
        // RenoDX: <<< [Patch: MaterialDiffraction]
        // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
        // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
        //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
        //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
        //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
        if (SMOOTH_TERMINATOR > 0.0f) {
          float _rndx_st = CallistoSmoothTerminator(_779, _785, _784, SMOOTH_TERMINATOR, 0.5f);
          _835 *= _rndx_st;
          _889 *= _rndx_st;
          _890 *= _rndx_st;
          _891 *= _rndx_st;
        }
        // RenoDX: <<< [Patch: MaterialSmoothTerminator]
        // [sem: expr_sat]
        _893 = saturate((_721 * _721) * (1.0f / _714)) * (((float)((bool)((((float)((uint)((uint)(_578.x & 65535)))) * 0.01560998f) >= 1000.0f))) * asfloat(_578.y));
        _894 = _893 * _690;
        _895 = _893 * _691;
        _896 = _893 * _692;
        _900 = float(_328);
        if (and((_340 != 3), _496)) {
          _904 = _cavityParams.z;
          _914 = select((_904 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
        } else {
          _914 = saturate(exp2((_900 * _900) * (_91 * -0.00577078f)));  // [sem: expr_sat]
        }
        _915 = _cavityParams.x;
        _917 = select((_915 == 0.0f), 1.0f, _914);
        _918 = float(_493);
        _919 = float(_447);
        _920 = float(_448);
        _921 = float(_449);
        _927 = 0.7f / min(max(max(max(_919, _920), _921), 0.01f), 0.7f);
        _937 = (((_927 * _919) + -0.04f) * _918) + 0.04f;
        _938 = (((_927 * _920) + -0.04f) * _918) + 0.04f;
        _939 = (((_927 * _921) + -0.04f) * _918) + 0.04f;
        if (_496) {
          _945 = (_937 * _917);
          _946 = (_938 * _917);
          _947 = (_939 * _917);
        } else {
          _945 = _937;
          _946 = _938;
          _947 = _939;
        }
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _952 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, saturate(_737)), (1.0f - _570)), 0.0f);
        _961 = max(0.01f, ((_952.x * _945) + _952.y));
        _962 = max(0.01f, ((_952.x * _946) + _952.y));
        _963 = max(0.01f, ((_952.x * _947) + _952.y));
        _964 = (_889 * _894) / _961;
        _965 = (_890 * _895) / _962;
        _966 = (_891 * _896) / _963;
        _967 = dot(float3(_964, _965, _966), float3(0.212671f, 0.71516f, 0.072169f));
        _969 = _exposure3.w;
        _973 = min((_969 * 8192.0f), _967) / max(1e-06f, _967);
        _974 = _973 * _964;
        _975 = _973 * _965;
        _976 = _973 * _966;
        _978 = _glareManyLightsSpecularSize.x;
        _979 = _glareManyLightsSpecularSize.y;
        _980 = (float)((uint)((uint)(_978)));
        _981 = (float)((uint)((uint)(_979)));
        _986 = (int)(floor(_980 * _96));
        _987 = (int)(floor(_981 * _97));
        [branch]
        if (and((_986 != ((int)(floor(((_92 + -0.5f) * _30) * _980)))), (_987 != ((int)(floor(((_93 + -0.5f) * _31) * _981)))))) {
          _1005 = select(or(((uint)(_79 & 24) > (uint)23), _496), 1.0f, _917);
          _1018 = exp2(log2((_961 * _1005) * _974) * 1.5f);
          _1019 = exp2(log2((_962 * _1005) * _975) * 1.5f);
          _1020 = exp2(log2((_963 * _1005) * _976) * 1.5f);
          _1023 = _exposure0.y;
          _1025 = min(_1023, 20.0f) * dot(float3(_1018, _1019, _1020), float3(0.212671f, 0.71516f, 0.072169f));
          _1027 = _glareManyLightsSpecularAccumulation.w;
          _1029 = _glareManyLightsSpecularAccumulation.z;
          if (_1027 > 0.0f) {
            _1033 = saturate((_1025 - _1029) / _1027);  // [sem: expr_sat]
            _1042 = ((_1033 * _1033) * (3.0f - (_1033 * 2.0f)));
          } else {
            _1042 = select((_1025 >= _1029), 1.0f, 0.0f);
          }
          _1043 = _glareManyLightsSpecularAccumulation.y;
          _1044 = _1042 * _1043;
          if (!_496) {
            _1053 = max(0.125f, (_91 * 0.125f));
            _1057 = _glareManyLightsSpecularAccumulation.x;
            _1061 = (_1053 * min(60000.0f, (_1044 * _1018)));
            _1062 = (_1053 * min(60000.0f, (_1044 * _1019)));
            _1063 = (_1053 * min(60000.0f, (_1044 * _1020)));
            _1064 = saturate(_1057 * 3.0f);  // [sem: expr_sat]
          } else {
            _1061 = 0.0f;
            _1062 = 0.0f;
            _1063 = 0.0f;
            _1064 = 1.0f;  // [sem: expr_sat]
          }
          bool __defer_1060_1097 = false;
          if ((_79 & 128) == 0) {
            if ((uint)_87 > (uint)50) {
              if (or((_87 == 98), or(((_79 & 125) == 105), ((uint)_87 < (uint)68)))) {
                __defer_1060_1097 = true;
              } else {
                _1112 = 1.0f;  // [sem: expr_sat]
              }
            } else {
              if (_452) {
                if ((uint)_87 < (uint)20) {
                  if (!(_453 == 14)) {
                    __defer_1060_1097 = true;
                  } else {
                    _1112 = 1.0f;  // [sem: expr_sat]
                  }
                } else {
                  if ((_79 & 125) == 105) {
                    __defer_1060_1097 = true;
                  } else {
                    _1112 = 1.0f;  // [sem: expr_sat]
                  }
                }
              } else {
                _1112 = 1.0f;  // [sem: expr_sat]
              }
            }
          } else {
            __defer_1060_1097 = true;
          }
          if (__defer_1060_1097) {
            _1099 = __3__36__0__0__g_velocity.Load(int3(_61, _63, 0));  // [sem: _3__36__0__0__g_velocity_load]
            _1102 = _1099.x * _980;
            _1103 = _1099.y * _981;
            _1112 = saturate(1.0f - (sqrt((_1102 * _1102) + (_1103 * _1103)) * 2.0f));  // [sem: expr_sat]
          }
          if (!(abs(_91 - (_89 / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthStencilPrev.Load(int3(_61, _63, 0)))).x) & 16777215)))) * 5.960465e-08f)))) > max(0.125f, (_91 * 0.05f)))) {
            _1116 = __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_986, _987)].x;
            _1117 = __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_986, _987)].y;
            _1118 = __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_986, _987)].z;
            _1123 = (_1116 * _1112);
            _1124 = (_1117 * _1112);
            _1125 = (_1118 * _1112);
          } else {
            _1123 = 0.0f;
            _1124 = 0.0f;
            _1125 = 0.0f;
          }
          _1132 = ((_1061 - _1123) * _1064) + _1123;
          _1133 = ((_1062 - _1124) * _1064) + _1124;
          _1134 = ((_1063 - _1125) * _1064) + _1125;
          _1147 = exp2(floor(log2(max(_1132, 1e-06f))) + -6.0f);
          _1148 = exp2(floor(log2(max(_1133, 1e-06f))) + -6.0f);
          _1149 = exp2(floor(log2(max(_1134, 1e-06f))) + -5.0f);
          _1177 = (_1064 >= 1.0f);
          __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_986, _987)] = float3(select(_1177, _1061, min((floor((_1132 / _1147) + (((float)((uint)((uint)(((int)((uint)((uint)(_293)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f)) * _1147), 60000.0f)), select(_1177, _1062, min((floor((_1133 / _1148) + (((float)((uint)((uint)(((int)((uint)((uint)(_293)) * (uint)(-1964877855))) & 16777215)))) * 5.9604645e-08f)) * _1148), 60000.0f)), select(_1177, _1063, min((floor((_1134 / _1149) + (((float)((uint)((uint)(((int)((uint)((uint)(_293)) * (uint)(-856141137))) & 16777215)))) * 5.9604645e-08f)) * _1149), 60000.0f)));
        }
        _1184 = _exposure4.x;
        _1185 = _1184 * _835;
        _1195 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - _974))));
        _1196 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - _975))));
        _1197 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - _976))));
        _1210 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_894 * _1185)))));
        _1211 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_895 * _1185)))));
        _1212 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_896 * _1185)))));
        _1213 = dot(float3(_1210, _1211, _1212), float3(0.212671f, 0.71516f, 0.072169f));
        __3__38__0__1__g_sceneDiffuseUAV[int2(_61, _63)] = float4(_1210, _1211, _1212, 0.0f);
        [branch]
        if (or(or(or((_1195 > 0.0f), (_1196 > 0.0f)), (_1197 > 0.0f)), (_1213 > 0.0f))) {
          __3__38__0__1__g_specularResultUAV[int2(_61, _63)] = float4(_1195, _1196, _1197, _1213);
        }
      }
    }
  }
}
