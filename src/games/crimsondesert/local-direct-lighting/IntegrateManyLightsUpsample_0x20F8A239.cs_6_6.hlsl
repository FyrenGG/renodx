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


Texture2D<float4> __3__36__0__0__g_puddleMask : register(t144, space36);

Texture2D<float> __3__36__0__0__g_lightProfile : register(t61, space36);

Texture2D<float2> __3__36__0__0__g_iblBrdfLookup : register(t175, space36);

StructuredBuffer<ManyLightsData> __3__37__0__0__g_manyLightsDataBuffer : register(t7, space37);

Texture2D<uint2> __3__36__0__0__g_manyLightsHitData : register(t200, space36);

Texture2D<uint> __3__36__0__0__g_tiledManyLightsMasks : register(t25, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t27, space36);

Texture2D<float4> __3__36__0__0__g_normal : register(t62, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t80, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t29, space36);

Texture2D<uint> __3__36__0__0__g_depthStencilPrev : register(t120, space36);

RWTexture2D<float4> __3__38__0__1__g_sceneDiffuseUAV : register(u5, space38);

RWTexture2D<float4> __3__38__0__1__g_specularResultUAV : register(u8, space38);

RWTexture2D<float3> __3__38__0__1__g_glareManyLightsSpecularUAV : register(u9, space38);

cbuffer __3__35__0__0__SceneConstantBuffer : register(b22, space35) {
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

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b36, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
};

cbuffer __3__35__0__0__TileConstantBuffer : register(b35, space35) {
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
  half _516;
  float _566;
  float _567;
  float _568;
  float _689;
  float _690;
  float _691;
  float _831;
  float _832;
  float _833;
  float _834;
  float _888;
  float _889;
  float _890;
  float _913;
  float _944;
  float _945;
  float _946;
  float _1041;
  float _1060;
  float _1061;
  float _1062;
  float _1063;
  float _1111;
  float _1122;
  float _1123;
  float _1124;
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
  half _522;
  float _535;
  float _536;
  float _537;
  float _546;
  float _547;
  float _548;
  float _549;
  float _552;
  float _557;
  float _558;
  float _559;
  float _561;
  float _569;
  float _570;
  float _571;
  float _573;
  float _574;
  float _575;
  uint2 _577;
  int _587;
  float _590;
  float _591;
  float _592;
  float _594;
  float _595;
  float _596;
  float _597;
  int _599;
  int _600;
  int _602;
  int _603;
  float _606;
  float _607;
  float _608;
  float _614;
  float _615;
  float _616;
  float _617;
  float _618;
  float _623;
  float _624;
  float _625;
  float _626;
  float _628;
  float _632;
  float _633;
  float _634;
  float _636;
  float _637;
  float _638;
  float _639;
  float _649;
  float _652;
  float _660;
  bool _663;
  bool _664;
  bool _665;
  bool _666;
  float _683;
  float _693;
  float _696;
  float _709;
  float _710;
  float _713;
  float _715;
  float _720;
  float _727;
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
  float _741;
  float _742;
  float _743;
  float _744;
  float _748;
  float _749;
  float _750;
  float _758;
  float _762;
  float _763;
  float _764;
  float _766;
  float _767;
  float _768;
  float _769;
  float _770;
  float _771;
  float _772;
  float _774;
  float _775;
  float _776;
  float _777;
  float _778;
  float _779;
  float _781;
  float _783;
  float _784;
  float _788;
  float _789;
  float _791;
  float _794;
  float _795;
  float _803;
  float _804;
  float _816;
  float _820;
  float _842;
  float _843;
  float _845;
  float _848;
  float _849;
  float _857;
  float _869;
  float _873;
  float _880;
  float _892;
  float _893;
  float _894;
  float _895;
  float _899;
  float _903;
  float _914;
  float _916;
  float _917;
  float _918;
  float _919;
  float _920;
  float _926;
  float _936;
  float _937;
  float _938;
  float2 _951;
  float _960;
  float _961;
  float _962;
  float _963;
  float _964;
  float _965;
  float _966;
  float _968;
  float _972;
  float _973;
  float _974;
  float _975;
  int _977;
  int _978;
  float _979;
  float _980;
  int _985;
  int _986;
  float _1004;
  float _1017;
  float _1018;
  float _1019;
  float _1022;
  float _1024;
  float _1026;
  float _1028;
  float _1032;
  float _1042;
  float _1043;
  float _1052;
  float _1056;
  float2 _1098;
  float _1101;
  float _1102;
  float _1115;
  float _1116;
  float _1117;
  float _1131;
  float _1132;
  float _1133;
  float _1146;
  float _1147;
  float _1148;
  bool _1176;
  float _1183;
  float _1184;
  float _1194;
  float _1195;
  float _1196;
  float _1209;
  float _1210;
  float _1211;
  float _1212;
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
      if (!((_82 < 1e-07f) || (_82 == 1.0f))) {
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
          _458 = select((((uint)_87 < (uint)20) || (_87 == 107)), 0.0f, _451);
          _462 = (int)(_87) + (int)(-105);
          bool __defer_454_481 = false;
          bool __defer_454_477 = false;
          bool __defer_454_468 = false;
          if (!((_453 == 96) || (_87 == 98))) {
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
                if ((_87 == 24) || (_87 == 29)) {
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
            if (!((_453 == 26) || (_87 == 28))) {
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
        if (_87 == 52) {
          _516 = (half)(saturate((half)(((half)(((half)(_448 + _447)) + _449)) * 1.2001953h)));
        } else {
          _516 = 1.0h;
        }
        _522 = ((half)(0.7001953h / (half)(min((half)(max((half)(max((half)(max(_447, _448)), _449)), 0.010002136h)), 0.7001953h)))) * _516;
        _535 = float(((half)(((half)(((half)(_522 * _447)) + -0.040008545h)) * _493)) + 0.040008545h);
        _536 = float(((half)(((half)(((half)(_522 * _448)) + -0.040008545h)) * _493)) + 0.040008545h);
        _537 = float(((half)(((half)(((half)(_522 * _449)) + -0.040008545h)) * _493)) + 0.040008545h);
        if (_498) {
          _546 = float(saturate((half)((half)(rsqrt((half)(dot(half3(_359, _360, _361), half3(_359, _360, _361))))) * _360)));
          _547 = _546 * _546;
          _548 = _547 * _547;
          _549 = _548 * _548;
          _552 = (_549 * _549) * (_505 * select(((_87 == 29) || (_492 || _494)), 0.0f, 1.0f));
          _557 = _506 - (_552 * _506);
          _558 = (_552 * (1.0f - _507)) + _507;
          _559 = _508 - (_552 * _508);
          _561 = rsqrt(dot(float3(_557, _558, _559), float3(_557, _558, _559)));  // [sem: invLength]
          _566 = (_557 * _561);
          _567 = (_558 * _561);
          _568 = (_559 * _561);
        } else {
          _566 = _506;
          _567 = _507;
          _568 = _508;
        }
        _569 = float(_450);
        _570 = _569 * _569;
        _571 = _570 * _570;
        _573 = float(_450 * 0.60009766h);
        _574 = _573 * _573;
        _575 = _574 * _574;
        _577 = __3__36__0__0__g_manyLightsHitData.Load(int3(_61, _63, 0));  // [sem: _3__36__0__0__g_manyLightsHitData_load]
        _587 = select((((int)(_577.x) | (int)(_577.y)) != 0), (((uint)((uint)(_577.x)) >> 16) & 32767), 32767);
        _590 = __3__37__0__0__g_manyLightsDataBuffer[_587]._position.x;
        _591 = __3__37__0__0__g_manyLightsDataBuffer[_587]._position.y;
        _592 = __3__37__0__0__g_manyLightsDataBuffer[_587]._position.z;
        _594 = __3__37__0__0__g_manyLightsDataBuffer[_587]._color.x;
        _595 = __3__37__0__0__g_manyLightsDataBuffer[_587]._color.y;
        _596 = __3__37__0__0__g_manyLightsDataBuffer[_587]._color.z;
        // RenoDX: >>> [Patch: LocalLightHueCorrection] [Version: 1.16.00]
        // Description: Corrects the resolved local-light RGB toward the configured warm-fire hue and saturation before
        //              the color reaches its alpha, geometry, or scene-composite consumers. Only the already-resolved
        //              X/Y/Z color channels are rewritten; the W channel and resource index remain untouched.
        //              The explicit neutral-settings gate performs no helper call or RGB write when hue is 0 and
        //              saturation is 1, so the disabled path is the exact successor-A dataflow.
        if (LOCAL_LIGHT_HUE_CORRECTION > 0.0f || abs(LOCAL_LIGHT_SATURATION - 1.0f) > 1e-6f) {
          float3 _rndx_local_light_corrected = ApplyLocalLightHueCorrection(
              float3(_594, _595, _596),
              LOCAL_LIGHT_HUE_CORRECTION,
              LOCAL_LIGHT_SATURATION);
          _594 = _rndx_local_light_corrected.x;
          _595 = _rndx_local_light_corrected.y;
          _596 = _rndx_local_light_corrected.z;
        }
        // RenoDX: <<< [Patch: LocalLightHueCorrection]
        _597 = __3__37__0__0__g_manyLightsDataBuffer[_587]._color.w;
        _599 = __3__37__0__0__g_manyLightsDataBuffer[_587]._up.x;
        _600 = __3__37__0__0__g_manyLightsDataBuffer[_587]._up.y;
        _602 = __3__37__0__0__g_manyLightsDataBuffer[_587]._look.x;
        _603 = __3__37__0__0__g_manyLightsDataBuffer[_587]._look.y;
        _606 = _590 - _138;
        _607 = _591 - _139;
        _608 = _592 - _140;
        _614 = sqrt(((_606 * _606) + (_607 * _607)) + (_608 * _608));
        _615 = 1.0f / _614;
        _616 = _615 * _606;
        _617 = _615 * _607;
        _618 = _615 * _608;
        _623 = f16tof32(((uint)(_599 & 65535)));
        _624 = f16tof32(((uint)((uint)((uint)(_599)) >> 16)));
        _625 = f16tof32(((uint)(_600 & 65535)));
        _626 = f16tof32(((uint)((uint)((uint)(_600)) >> 16)));
        _628 = rsqrt(dot(float3(_623, _624, _625), float3(_623, _624, _625)));  // [sem: invLength]
        _632 = f16tof32(((uint)(_602 & 65535)));
        _633 = f16tof32(((uint)((uint)((uint)(_602)) >> 16)));
        _634 = f16tof32(((uint)(_603 & 65535)));
        _636 = rsqrt(dot(float3(_632, _633, _634), float3(_632, _633, _634)));  // [sem: invLength]
        _637 = _636 * _632;
        _638 = _636 * _633;
        _639 = _636 * _634;
        if (!(!(_626 >= 0.0f))) {
          _649 = mad(_618, (_628 * _625), mad(_617, (_628 * _624), ((_616 * _623) * _628)));
          _652 = mad(_618, _639, mad(_617, _638, (_637 * _616)));
          _660 = atan((-0.0f - _652) / (-0.0f - _649));
          _663 = (_649 > -0.0f);
          _664 = (_649 == -0.0f);
          _665 = (_652 <= -0.0f);
          _666 = (_652 > -0.0f);
          // [sem: _3__36__0__0__g_lightProfile_sampleLod]
          _683 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_616, _617, _618), float3(_637, _638, _639))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_603)) >> 16)))) * saturate(abs(select((_664 && _665), 0.5f, select((_664 && _666), -0.5f, (select((_663 && _666), (_660 + -3.1415927f), select((_663 && _665), (_660 + 3.1415927f), _660)) * 0.31830987f)))))) + _626)), 0.0f);
          _689 = (_683.x * _594);
          _690 = (_683.x * _595);
          _691 = (_683.x * _596);
        } else {
          _689 = _594;
          _690 = _595;
          _691 = _596;
        }
        _693 = _exposure2.x;
        _696 = _cavityParams.w;
        _709 = min(min(512.0f, ((_696 * 192.0f) + 128.0f)), ((((min(0.6f, ((_696 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_693 * 8.0f))) * dot(float3(_594, _595, _596), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        _710 = abs(_597);
        _713 = max((_710 * _710), (_614 * _614));
        _715 = _709 * _709;
        _720 = saturate(1.0f - ((_713 * _713) / (_715 * _715)));  // [sem: expr_sat]
        _727 = _147 * _138;
        _728 = _147 * _139;
        _729 = _147 * _140;
        _730 = _616 * _614;
        _731 = _617 * _614;
        _732 = _618 * _614;
        _733 = -0.0f - _727;
        _734 = -0.0f - _728;
        _735 = -0.0f - _729;
        _736 = dot(float3(_733, _734, _735), float3(_566, _567, _568));
        _737 = _736 * 2.0f;
        _741 = _733 - (_737 * _566);
        _742 = _734 - (_737 * _567);
        _743 = _735 - (_737 * _568);
        _744 = dot(float3(_730, _731, _732), float3(_741, _742, _743));
        _748 = (_741 * _744) - _730;
        _749 = (_742 * _744) - _731;
        _750 = (_743 * _744) - _732;
        _758 = saturate(select((_597 > 99999.0f), 0.0f, _710) / sqrt(((_748 * _748) + (_749 * _749)) + (_750 * _750)));  // [sem: expr_sat]
        _762 = (_748 * _758) + _730;
        _763 = (_749 * _758) + _731;
        _764 = (_750 * _758) + _732;
        _766 = rsqrt(dot(float3(_762, _763, _764), float3(_762, _763, _764)));  // [sem: invLength]
        _767 = _762 * _766;
        _768 = _763 * _766;
        _769 = _764 * _766;
        _770 = _767 - _727;
        _771 = _768 - _728;
        _772 = _769 - _729;
        _774 = rsqrt(dot(float3(_770, _771, _772), float3(_770, _771, _772)));  // [sem: invLength]
        _775 = _770 * _774;
        _776 = _771 * _774;
        _777 = _772 * _774;
        _778 = dot(float3(_506, _507, _508), float3(_767, _768, _769));
        _779 = dot(float3(_566, _567, _568), float3(_767, _768, _769));
        _781 = saturate(dot(float3(_566, _567, _568), float3(_733, _734, _735)));  // [sem: expr_sat]
        _783 = saturate(dot(float3(_566, _567, _568), float3(_775, _776, _777)));  // [sem: expr_sat]
        _784 = dot(float3(_733, _734, _735), float3(_775, _776, _777));
        if (!(_778 <= 0.0f)) {
          _788 = saturate(1.0f - _784);  // [sem: expr_sat]
          _789 = _788 * _788;
          _791 = (_789 * _789) * _788;
          _794 = _791 * saturate(_536 * 50.0f);
          _795 = 1.0f - _791;
          _803 = saturate(_779);  // [sem: _779_sat]
          _804 = 1.0f - _570;
          _816 = (((_783 * _571) - _783) * _783) + 1.0f;
          _820 = (_571 / ((_816 * _816) * 3.1415927f)) * (0.5f / ((((_781 * _804) + _570) * _779) + (_781 * ((_779 * _804) + _570))));
          _831 = (max((((_795 * _535) + _794) * _820), 0.0f) * _803);
          _832 = (max((((_795 * _536) + _794) * _820), 0.0f) * _803);
          _833 = (max((((_795 * _537) + _794) * _820), 0.0f) * _803);
          // RenoDX: >>> [Patch: MaterialDiffuseBRDF] [Version: 1.16.00]
          // Description: The native punctual-light diffuse term is a plain Lambert lobe (NdotL / pi), which loses the
          //              retro-reflection and rough-surface energy that microfacet diffuse models reproduce, so rough
          //              dielectrics lit by local lights look flat. This block optionally substitutes a physically based
          //              diffuse scalar (EON at mode 2, Hammon at mode 1) evaluated from the same NdotL, NdotV, LdotV/
          //              VdotH and roughness inputs the native lobe uses. Mode 0 is the default and keeps the exact
          //              native Lambert expression.
          if (DIFFUSE_BRDF_MODE >= 2.0f) {
            float _rndx_sNdotL = saturate(_778);
            float _rndx_LdotV = dot(float3(_767, _768, _769), float3(_733, _734, _735));
            _834 = _rndx_sNdotL * EON_DiffuseScalar(_rndx_sNdotL, _781, _rndx_LdotV, _569);
          } else if (DIFFUSE_BRDF_MODE >= 1.0f) {
            float _rndx_sNdotL = saturate(_778);
            _834 = _rndx_sNdotL * HammonDiffuseScalar(_rndx_sNdotL, _781, _783, _784, _569);
          } else {
            _834 = (_778 * 0.31830987f);
          }
          // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
        } else {
          _831 = 0.0f;
          _832 = 0.0f;
          _833 = 0.0f;
          _834 = 0.0f;
        }
        if ((_87 != 65) && _496) {
          _842 = saturate(1.0f - _784);  // [sem: expr_sat]
          _843 = _842 * _842;
          _845 = (_843 * _843) * _842;
          _848 = _845 * saturate(_536 * 50.0f);
          _849 = 1.0f - _845;
          _857 = 1.0f - _574;
          _869 = (((_783 * _575) - _783) * _783) + 1.0f;
          _873 = (_575 / ((_869 * _869) * 3.1415927f)) * (0.5f / ((((_781 * _857) + _574) * _779) + (_781 * ((_779 * _857) + _574))));
          _880 = saturate(_779) * 0.39990234f;
          _888 = ((max((((_849 * _535) + _848) * _873), 0.0f) * _880) + (_831 * 0.60009766f));
          _889 = ((max((((_849 * _536) + _848) * _873), 0.0f) * _880) + (_832 * 0.60009766f));
          _890 = ((max((((_849 * _537) + _848) * _873), 0.0f) * _880) + (_833 * 0.60009766f));
        } else {
          _888 = _831;
          _889 = _832;
          _890 = _833;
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
              _783, _781, _569,
              float2(_96, _97), (_nearFarProj.x / _90),
              float3(_775, _776, _777),
              float3(_566, _567, _568),
              float3(_535, _536, _537));
          float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * float(_493));
          _888 *= _rndx_dMod.x;
          _889 *= _rndx_dMod.y;
          _890 *= _rndx_dMod.z;
        }
        // RenoDX: <<< [Patch: MaterialDiffraction]
        // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
        // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
        //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
        //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
        //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
        if (SMOOTH_TERMINATOR > 0.0f) {
          float _rndx_st = CallistoSmoothTerminator(_778, _784, _783, SMOOTH_TERMINATOR, 0.5f);
          _834 *= _rndx_st;
          _888 *= _rndx_st;
          _889 *= _rndx_st;
          _890 *= _rndx_st;
        }
        // RenoDX: <<< [Patch: MaterialSmoothTerminator]
        // [sem: expr_sat]
        _892 = saturate((_720 * _720) * (1.0f / _713)) * (((float)((bool)((((float)((uint)((uint)(_577.x & 65535)))) * 0.01560998f) >= 1000.0f))) * asfloat(_577.y));
        _893 = _892 * _689;
        _894 = _892 * _690;
        _895 = _892 * _691;
        _899 = float(_328);
        if ((_340 != 3) && _496) {
          _903 = _cavityParams.z;
          _913 = select((_903 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
        } else {
          _913 = saturate(exp2((_899 * _899) * (_91 * -0.00577078f)));  // [sem: expr_sat]
        }
        _914 = _cavityParams.x;
        _916 = select((_914 == 0.0f), 1.0f, _913);
        _917 = float(_493);
        _918 = float(_447);
        _919 = float(_448);
        _920 = float(_449);
        _926 = 0.7f / min(max(max(max(_918, _919), _920), 0.01f), 0.7f);
        _936 = (((_926 * _918) + -0.04f) * _917) + 0.04f;
        _937 = (((_926 * _919) + -0.04f) * _917) + 0.04f;
        _938 = (((_926 * _920) + -0.04f) * _917) + 0.04f;
        if (_496) {
          _944 = (_936 * _916);
          _945 = (_937 * _916);
          _946 = (_938 * _916);
        } else {
          _944 = _936;
          _945 = _937;
          _946 = _938;
        }
        // [sem: _3__36__0__0__g_iblBrdfLookup_sampleLod]
        _951 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, saturate(_736)), (1.0f - _569)), 0.0f);
        _960 = max(0.01f, ((_951.x * _944) + _951.y));
        _961 = max(0.01f, ((_951.x * _945) + _951.y));
        _962 = max(0.01f, ((_951.x * _946) + _951.y));
        _963 = (_888 * _893) / _960;
        _964 = (_889 * _894) / _961;
        _965 = (_890 * _895) / _962;
        _966 = dot(float3(_963, _964, _965), float3(0.212671f, 0.71516f, 0.072169f));
        _968 = _exposure3.w;
        _972 = min((_968 * 8192.0f), _966) / max(1e-06f, _966);
        _973 = _972 * _963;
        _974 = _972 * _964;
        _975 = _972 * _965;
        _977 = _glareManyLightsSpecularSize.x;
        _978 = _glareManyLightsSpecularSize.y;
        _979 = (float)((uint)((uint)(_977)));
        _980 = (float)((uint)((uint)(_978)));
        _985 = (int)(floor(_979 * _96));
        _986 = (int)(floor(_980 * _97));
        [branch]
        if ((_985 != ((int)(floor(((_92 + -0.5f) * _30) * _979)))) && (_986 != ((int)(floor(((_93 + -0.5f) * _31) * _980))))) {
          _1004 = select((((uint)(_79 & 24) > (uint)23) || _496), 1.0f, _916);
          _1017 = exp2(log2((_960 * _1004) * _973) * 1.5f);
          _1018 = exp2(log2((_961 * _1004) * _974) * 1.5f);
          _1019 = exp2(log2((_962 * _1004) * _975) * 1.5f);
          _1022 = _exposure0.y;
          _1024 = min(_1022, 20.0f) * dot(float3(_1017, _1018, _1019), float3(0.212671f, 0.71516f, 0.072169f));
          _1026 = _glareManyLightsSpecularAccumulation.w;
          _1028 = _glareManyLightsSpecularAccumulation.z;
          if (_1026 > 0.0f) {
            _1032 = saturate((_1024 - _1028) / _1026);  // [sem: expr_sat]
            _1041 = ((_1032 * _1032) * (3.0f - (_1032 * 2.0f)));
          } else {
            _1041 = select((_1024 >= _1028), 1.0f, 0.0f);
          }
          _1042 = _glareManyLightsSpecularAccumulation.y;
          _1043 = _1041 * _1042;
          if (!_496) {
            _1052 = max(0.125f, (_91 * 0.125f));
            _1056 = _glareManyLightsSpecularAccumulation.x;
            _1060 = (_1052 * min(60000.0f, (_1043 * _1017)));
            _1061 = (_1052 * min(60000.0f, (_1043 * _1018)));
            _1062 = (_1052 * min(60000.0f, (_1043 * _1019)));
            _1063 = saturate(_1056 * 3.0f);  // [sem: expr_sat]
          } else {
            _1060 = 0.0f;
            _1061 = 0.0f;
            _1062 = 0.0f;
            _1063 = 1.0f;  // [sem: expr_sat]
          }
          bool __defer_1059_1096 = false;
          if ((_79 & 128) == 0) {
            if ((uint)_87 > (uint)51) {
              if ((_87 == 98) || (((_79 & 125) == 105) || ((uint)_87 < (uint)68))) {
                __defer_1059_1096 = true;
              } else {
                _1111 = 1.0f;  // [sem: expr_sat]
              }
            } else {
              if (_452) {
                if ((uint)_87 < (uint)20) {
                  if (!(_453 == 14)) {
                    __defer_1059_1096 = true;
                  } else {
                    _1111 = 1.0f;  // [sem: expr_sat]
                  }
                } else {
                  if ((_79 & 125) == 105) {
                    __defer_1059_1096 = true;
                  } else {
                    _1111 = 1.0f;  // [sem: expr_sat]
                  }
                }
              } else {
                _1111 = 1.0f;  // [sem: expr_sat]
              }
            }
          } else {
            __defer_1059_1096 = true;
          }
          if (__defer_1059_1096) {
            _1098 = __3__36__0__0__g_velocity.Load(int3(_61, _63, 0));  // [sem: _3__36__0__0__g_velocity_load]
            _1101 = _1098.x * _979;
            _1102 = _1098.y * _980;
            _1111 = saturate(1.0f - (sqrt((_1101 * _1101) + (_1102 * _1102)) * 2.0f));  // [sem: expr_sat]
          }
          if (!(abs(_91 - (_89 / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthStencilPrev.Load(int3(_61, _63, 0)))).x) & 16777215)))) * 5.960465e-08f)))) > max(0.125f, (_91 * 0.05f)))) {
            _1115 = __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_985, _986)].x;
            _1116 = __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_985, _986)].y;
            _1117 = __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_985, _986)].z;
            _1122 = (_1115 * _1111);
            _1123 = (_1116 * _1111);
            _1124 = (_1117 * _1111);
          } else {
            _1122 = 0.0f;
            _1123 = 0.0f;
            _1124 = 0.0f;
          }
          _1131 = ((_1060 - _1122) * _1063) + _1122;
          _1132 = ((_1061 - _1123) * _1063) + _1123;
          _1133 = ((_1062 - _1124) * _1063) + _1124;
          _1146 = exp2(floor(log2(max(_1131, 1e-06f))) + -6.0f);
          _1147 = exp2(floor(log2(max(_1132, 1e-06f))) + -6.0f);
          _1148 = exp2(floor(log2(max(_1133, 1e-06f))) + -5.0f);
          _1176 = (_1063 >= 1.0f);
          __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_985, _986)] = float3(select(_1176, _1060, min((floor((_1131 / _1146) + (((float)((uint)((uint)(((int)((uint)((uint)(_293)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f)) * _1146), 60000.0f)), select(_1176, _1061, min((floor((_1132 / _1147) + (((float)((uint)((uint)(((int)((uint)((uint)(_293)) * (uint)(-1964877855))) & 16777215)))) * 5.9604645e-08f)) * _1147), 60000.0f)), select(_1176, _1062, min((floor((_1133 / _1148) + (((float)((uint)((uint)(((int)((uint)((uint)(_293)) * (uint)(-856141137))) & 16777215)))) * 5.9604645e-08f)) * _1148), 60000.0f)));
        }
        _1183 = _exposure4.x;
        _1184 = _1183 * _834;
        _1194 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - _973))));
        _1195 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - _974))));
        _1196 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - _975))));
        _1209 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_893 * _1184)))));
        _1210 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_894 * _1184)))));
        _1211 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_895 * _1184)))));
        _1212 = dot(float3(_1209, _1210, _1211), float3(0.212671f, 0.71516f, 0.072169f));
        __3__38__0__1__g_sceneDiffuseUAV[int2(_61, _63)] = float4(_1209, _1210, _1211, 0.0f);
        [branch]
        if ((((_1194 > 0.0f) || (_1195 > 0.0f)) || (_1196 > 0.0f)) || (_1212 > 0.0f)) {
          __3__38__0__1__g_specularResultUAV[int2(_61, _63)] = float4(_1194, _1195, _1196, _1212);
        }
      }
    }
  }
}
