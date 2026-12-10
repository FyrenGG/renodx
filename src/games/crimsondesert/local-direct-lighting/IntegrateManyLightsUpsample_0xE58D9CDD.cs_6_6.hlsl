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

Texture2D<float2> __3__36__0__0__g_velocity : register(t79, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t63, space36);

Texture2D<uint> __3__36__0__0__g_depthStencilPrev : register(t26, space36);

RWTexture2D<float4> __3__38__0__1__g_sceneDiffuseUAV : register(u6, space38);

RWTexture2D<float4> __3__38__0__1__g_specularResultUAV : register(u9, space38);

RWTexture2D<float3> __3__38__0__1__g_glareManyLightsSpecularUAV : register(u12, space38);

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
  half _480;
  half _484;
  bool _485;
  bool _490;
  half _491;
  bool _494;
  half _495;
  bool _496;
  float _507;
  half _519;
  float _569;
  float _570;
  float _571;
  float _707;
  float _708;
  float _709;
  float _938;
  float _939;
  float _940;
  float _941;
  float _942;
  float _943;
  float _944;
  float _1014;
  float _1015;
  float _1016;
  float _1017;
  float _1071;
  float _1072;
  float _1073;
  float _1096;
  float _1127;
  float _1128;
  float _1129;
  float _1224;
  float _1242;
  float _1290;
  float _1301;
  float _1302;
  float _1303;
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
  int _464;
  bool _481;
  bool _498;
  float _499;
  bool _500;
  float _508;
  float _509;
  float _510;
  half _525;
  float _538;
  float _539;
  float _540;
  float _549;
  float _550;
  float _551;
  float _552;
  float _555;
  float _560;
  float _561;
  float _562;
  float _564;
  float _572;
  float _573;
  float _574;
  float _576;
  float _577;
  float _578;
  uint2 _580;
  int _590;
  float _593;
  float _594;
  float _595;
  float _596;
  float _598;
  float _599;
  float _600;
  float _601;
  int _603;
  int _604;
  int _606;
  int _607;
  float _610;
  float _611;
  float _612;
  float _618;
  float _619;
  float _620;
  float _621;
  float _622;
  float _627;
  float _628;
  float _629;
  float _630;
  float _632;
  float _633;
  float _634;
  float _635;
  float _639;
  float _640;
  float _641;
  float _643;
  float _644;
  float _645;
  float _646;
  float _649;
  float _652;
  float _655;
  float _657;
  float _658;
  float _659;
  float _660;
  float _667;
  float _670;
  float _678;
  bool _681;
  bool _682;
  bool _683;
  bool _684;
  float _701;
  float _711;
  float _714;
  float _727;
  float _728;
  float _731;
  float _733;
  float _738;
  float _744;
  float _745;
  float _746;
  float _747;
  float _748;
  float _749;
  float _750;
  float _751;
  float _752;
  float _753;
  float _754;
  float _755;
  float _759;
  float _760;
  float _761;
  float _763;
  float _764;
  float _766;
  float _773;
  float _783;
  float _784;
  float _785;
  float _790;
  float _794;
  float _795;
  float _796;
  float _800;
  float _801;
  float _807;
  float _811;
  float _812;
  float _813;
  float _815;
  float _821;
  float _836;
  float _840;
  float _844;
  float _845;
  float _846;
  float _848;
  float _857;
  float _861;
  float _871;
  float _872;
  float _875;
  float _882;
  float _885;
  float _889;
  float _890;
  float _891;
  float _893;
  float _899;
  float _908;
  float _916;
  float _920;
  float _921;
  float _922;
  float _930;
  float _946;
  float _947;
  float _948;
  float _949;
  float _950;
  float _951;
  float _952;
  float _954;
  float _955;
  float _956;
  float _957;
  float _960;
  float _962;
  float _964;
  float _966;
  float _967;
  float _971;
  float _972;
  float _974;
  float _977;
  float _978;
  float _986;
  float _987;
  float _999;
  float _1003;
  float _1025;
  float _1026;
  float _1028;
  float _1031;
  float _1032;
  float _1040;
  float _1052;
  float _1056;
  float _1063;
  float _1075;
  float _1076;
  float _1077;
  float _1078;
  float _1082;
  float _1086;
  float _1097;
  float _1099;
  float _1100;
  float _1101;
  float _1102;
  float _1103;
  float _1109;
  float _1119;
  float _1120;
  float _1121;
  float2 _1134;
  float _1143;
  float _1144;
  float _1145;
  float _1146;
  float _1147;
  float _1148;
  float _1149;
  float _1151;
  float _1155;
  float _1156;
  float _1157;
  float _1158;
  int _1160;
  int _1161;
  float _1162;
  float _1163;
  int _1168;
  int _1169;
  float _1187;
  float _1200;
  float _1201;
  float _1202;
  float _1205;
  float _1207;
  float _1209;
  float _1211;
  float _1215;
  float _1225;
  float _1226;
  float _1233;
  float _1234;
  float _1235;
  float _1236;
  float _1238;
  float2 _1277;
  float _1280;
  float _1281;
  float _1294;
  float _1295;
  float _1296;
  float _1310;
  float _1311;
  float _1312;
  float _1325;
  float _1326;
  float _1327;
  bool _1355;
  float _1362;
  float _1363;
  float _1373;
  float _1374;
  float _1375;
  float _1388;
  float _1389;
  float _1390;
  float _1391;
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
        _447 = saturate((half)(saturate((half)(((half)(((half)(_427 * 0.3395996h)) + ((half)(_426 * 0.61328125h)))) + ((half)(_428 * 0.04736328h))))));
        _448 = saturate((half)(saturate((half)(((half)(((half)(_427 * 0.9165039h)) + ((half)(_426 * 0.07019043h)))) + ((half)(_428 * 0.013450623h))))));
        _449 = saturate((half)(saturate((half)(((half)(((half)(_427 * 0.109558105h)) + ((half)(_426 * 0.020614624h)))) + ((half)(_428 * 0.8696289h))))));
        _450 = max(0.020004272h, _328);
        _451 = saturate((half)(half(((float)((uint)((uint)(_295.y & 255)))) * 0.003921569f)));  // [sem: expr_sat]
        _452 = ((uint)_87 > (uint)10);
        _453 = _79 & 126;
        bool __defer_292_489 = false;
        if (_452) {
          _458 = select(or(((uint)_87 < (uint)20), (_87 == 107)), 0.0f, _451);
          _464 = (int)(_87) + (int)(-105);
          bool __defer_454_483 = false;
          bool __defer_454_479 = false;
          bool __defer_454_470 = false;
          if (!or((_87 == 98), or((_453 == 96), (_87 == 108)))) {
            if ((uint)_464 < (uint)2) {
              if (_340 == 1) {
                __defer_454_470 = true;
              } else {
                _480 = _458;
              }
              __defer_454_479 = true;
            } else {
              if (_87 == 65) {
                __defer_454_470 = true;
              } else {
                if (or((_87 == 24), (_87 == 29))) {
                  _484 = 0.0h;
                  _485 = (_87 == 40);
                  __defer_454_483 = true;
                } else {
                  if (_87 == 19) {
                    _490 = true;
                    _491 = _458;
                    __defer_292_489 = true;
                  } else {
                    _480 = _458;
                    __defer_454_479 = true;
                  }
                }
              }
            }
          } else {
            __defer_454_470 = true;
          }
          if (__defer_454_470) {
            _480 = 0.0h;
            __defer_454_479 = true;
          }
          if (__defer_454_479) {
            _481 = (_87 == 40);
            if (!((uint)_464 < (uint)2)) {
              _484 = _480;
              _485 = _481;
              __defer_454_483 = true;
            } else {
              _494 = _481;
              _495 = _480;
              _496 = true;
            }
          }
          if (__defer_454_483) {
            if (!or((_453 == 26), (_87 == 28))) {
              _490 = _485;
              _491 = _484;
              __defer_292_489 = true;
            } else {
              _494 = _485;
              _495 = _484;
              _496 = true;
            }
          }
        } else {
          _490 = false;
          _491 = _451;
          __defer_292_489 = true;
        }
        if (__defer_292_489) {
          _494 = _490;
          _495 = _491;
          _496 = (_87 == 107);
        }
        _498 = (_453 == 64);
        _499 = _lightingParams.x;
        _500 = (_499 > 0.5f);
        if (_500) {
          _507 = (((float4)(__3__36__0__0__g_puddleMask.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(_96, _97), 0.0f))).y);
        } else {
          _507 = 0.0f;
        }
        _508 = float(_419 * _415);
        _509 = float(_419 * _416);
        _510 = float(_419 * _417);
        if ((_79 & 123) == 51) {
          _519 = (half)(saturate((half)(((half)(((half)(_448 + _447)) + _449)) * 1.2001953h)));
        } else {
          _519 = 1.0h;
        }
        _525 = ((half)(0.7001953h / (half)(min((half)(max((half)(max((half)(max(_447, _448)), _449)), 0.010002136h)), 0.7001953h)))) * _519;
        _538 = float(((half)(((half)(((half)(_525 * _447)) + -0.040008545h)) * _495)) + 0.040008545h);
        _539 = float(((half)(((half)(((half)(_525 * _448)) + -0.040008545h)) * _495)) + 0.040008545h);
        _540 = float(((half)(((half)(((half)(_525 * _449)) + -0.040008545h)) * _495)) + 0.040008545h);
        if (_500) {
          _549 = float(saturate((half)((half)(rsqrt((half)(dot(half3(_359, _360, _361), half3(_359, _360, _361))))) * _360)));
          _550 = _549 * _549;
          _551 = _550 * _550;
          _552 = _551 * _551;
          _555 = (_552 * _552) * (_507 * select(or((_87 == 29), or(_494, _496)), 0.0f, 1.0f));
          _560 = _508 - (_555 * _508);
          _561 = (_555 * (1.0f - _509)) + _509;
          _562 = _510 - (_555 * _510);
          _564 = rsqrt(dot(float3(_560, _561, _562), float3(_560, _561, _562)));  // [sem: invLength]
          _569 = (_560 * _564);
          _570 = (_561 * _564);
          _571 = (_562 * _564);
        } else {
          _569 = _508;
          _570 = _509;
          _571 = _510;
        }
        _572 = float(_450);
        _573 = _572 * _572;
        _574 = _573 * _573;
        _576 = float(_450 * 0.60009766h);
        _577 = _576 * _576;
        _578 = _577 * _577;
        _580 = __3__36__0__0__g_manyLightsHitData.Load(int3(_61, _63, 0));  // [sem: _3__36__0__0__g_manyLightsHitData_load]
        _590 = select((((int)(_580.x) | (int)(_580.y)) != 0), (((uint)((uint)(_580.x)) >> 16) & 32767), 32767);
        _593 = __3__37__0__0__g_manyLightsDataBuffer[_590]._position.x;
        _594 = __3__37__0__0__g_manyLightsDataBuffer[_590]._position.y;
        _595 = __3__37__0__0__g_manyLightsDataBuffer[_590]._position.z;
        _596 = __3__37__0__0__g_manyLightsDataBuffer[_590]._position.w;
        _598 = __3__37__0__0__g_manyLightsDataBuffer[_590]._color.x;
        _599 = __3__37__0__0__g_manyLightsDataBuffer[_590]._color.y;
        _600 = __3__37__0__0__g_manyLightsDataBuffer[_590]._color.z;
        // RenoDX: >>> [Patch: LocalLightHueCorrection] [Version: 1.16.00]
        // Description: Corrects the resolved local-light RGB toward the configured warm-fire hue and saturation before
        //              the color reaches its alpha, geometry, or scene-composite consumers. Only the already-resolved
        //              X/Y/Z color channels are rewritten; the W channel and resource index remain untouched.
        //              The explicit neutral-settings gate performs no helper call or RGB write when hue is 0 and
        //              saturation is 1, so the disabled path is the exact successor-A dataflow.
        if (LOCAL_LIGHT_HUE_CORRECTION > 0.0f || abs(LOCAL_LIGHT_SATURATION - 1.0f) > 1e-6f) {
          float3 _rndx_local_light_corrected = ApplyLocalLightHueCorrection(
              float3(_598, _599, _600),
              LOCAL_LIGHT_HUE_CORRECTION,
              LOCAL_LIGHT_SATURATION);
          _598 = _rndx_local_light_corrected.x;
          _599 = _rndx_local_light_corrected.y;
          _600 = _rndx_local_light_corrected.z;
        }
        // RenoDX: <<< [Patch: LocalLightHueCorrection]
        _601 = __3__37__0__0__g_manyLightsDataBuffer[_590]._color.w;
        _603 = __3__37__0__0__g_manyLightsDataBuffer[_590]._up.x;
        _604 = __3__37__0__0__g_manyLightsDataBuffer[_590]._up.y;
        _606 = __3__37__0__0__g_manyLightsDataBuffer[_590]._look.x;
        _607 = __3__37__0__0__g_manyLightsDataBuffer[_590]._look.y;
        _610 = _593 - _138;
        _611 = _594 - _139;
        _612 = _595 - _140;
        _618 = sqrt(((_610 * _610) + (_611 * _611)) + (_612 * _612));
        _619 = 1.0f / _618;
        _620 = _619 * _610;
        _621 = _619 * _611;
        _622 = _619 * _612;
        _627 = f16tof32(((uint)(_603 & 65535)));
        _628 = f16tof32(((uint)((uint)((uint)(_603)) >> 16)));
        _629 = f16tof32(((uint)(_604 & 65535)));
        _630 = f16tof32(((uint)((uint)((uint)(_604)) >> 16)));
        _632 = rsqrt(dot(float3(_627, _628, _629), float3(_627, _628, _629)));  // [sem: invLength]
        _633 = _632 * _627;
        _634 = _632 * _628;
        _635 = _632 * _629;
        _639 = f16tof32(((uint)(_606 & 65535)));
        _640 = f16tof32(((uint)((uint)((uint)(_606)) >> 16)));
        _641 = f16tof32(((uint)(_607 & 65535)));
        _643 = rsqrt(dot(float3(_639, _640, _641), float3(_639, _640, _641)));  // [sem: invLength]
        _644 = _643 * _639;
        _645 = _643 * _640;
        _646 = _643 * _641;
        _649 = (_645 * _635) - (_646 * _634);
        _652 = (_646 * _633) - (_644 * _635);
        _655 = (_644 * _634) - (_645 * _633);
        _657 = rsqrt(dot(float3(_649, _652, _655), float3(_649, _652, _655)));  // [sem: invLength]
        _658 = _649 * _657;
        _659 = _652 * _657;
        _660 = _655 * _657;
        if (!(!(_630 >= 0.0f))) {
          _667 = mad(_622, _635, mad(_621, _634, (_633 * _620)));
          _670 = mad(_622, _646, mad(_621, _645, (_644 * _620)));
          _678 = atan((-0.0f - _670) / (-0.0f - _667));
          _681 = (_667 > -0.0f);
          _682 = (_667 == -0.0f);
          _683 = (_670 <= -0.0f);
          _684 = (_670 > -0.0f);
          _701 = __3__36__0__0__g_lightProfile.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(((asin(dot(float3(_620, _621, _622), float3(_644, _645, _646))) * 0.31830987f) + 0.5f), ((abs(f16tof32(((uint)((uint)((uint)(_607)) >> 16)))) * saturate(abs(select(and(_682, _683), 0.5f, select(and(_682, _684), -0.5f, (select(and(_681, _684), (_678 + -3.1415927f), select(and(_681, _683), (_678 + 3.1415927f), _678)) * 0.31830987f)))))) + _630)), 0.0f);
          _707 = (_701.x * _598);
          _708 = (_701.x * _599);
          _709 = (_701.x * _600);
        } else {
          _707 = _598;
          _708 = _599;
          _709 = _600;
        }
        _711 = _exposure2.x;
        _714 = _cavityParams.w;
        _727 = min(min(512.0f, ((_714 * 192.0f) + 128.0f)), ((((min(0.6f, ((_714 * 0.2f) + 0.2f)) * 0.25f) / max(1e-06f, (_711 * 8.0f))) * dot(float3(_598, _599, _600), float3(0.212671f, 0.71516f, 0.072169f))) + 8.0f));
        _728 = abs(_601);
        _731 = max((_728 * _728), (_618 * _618));
        _733 = _727 * _727;
        _738 = saturate(1.0f - ((_731 * _731) / (_733 * _733)));  // [sem: expr_sat]
        _744 = select((_601 > 99999.0f), 0.0f, _728);
        _745 = _147 * _138;
        _746 = _147 * _139;
        _747 = _147 * _140;
        _748 = _620 * _618;
        _749 = _621 * _618;
        _750 = _622 * _618;
        _751 = -0.0f - _745;
        _752 = -0.0f - _746;
        _753 = -0.0f - _747;
        _754 = dot(float3(_751, _752, _753), float3(_569, _570, _571));
        _755 = _754 * 2.0f;
        _759 = _751 - (_755 * _569);
        _760 = _752 - (_755 * _570);
        _761 = _753 - (_755 * _571);
        _763 = dot(float3(_644, _645, _646), float3(_748, _749, _750));
        _764 = -0.0f - _763;
        _766 = (float)((bool)(_763 < -0.0f));
        _773 = dot(float3(_508, _509, _510), float3(_644, _645, _646));
        _783 = ((_508 - (_773 * _644)) * _764) + ((_763 * _644) - _748);
        _784 = ((_509 - (_773 * _645)) * _764) + ((_763 * _645) - _749);
        _785 = ((_510 - (_773 * _646)) * _764) + ((_763 * _646) - _750);
        _790 = max(1e-09f, dot(float3(_644, _645, _646), float3(_759, _760, _761)));
        _794 = ((_759 * _763) / _790) - _748;
        _795 = ((_760 * _763) / _790) - _749;
        _796 = ((_761 * _763) / _790) - _750;
        if (_596 < -200.0f) {
          _800 = max(0.0f, (-200.0f - _596));
          _801 = -0.0f - _800;
          _807 = min(max(dot(float3(_633, _634, _635), float3((-0.0f - _748), (-0.0f - _749), (-0.0f - _750))), _801), _800);
          _811 = (_807 * _633) + _748;
          _812 = (_807 * _634) + _749;
          _813 = (_807 * _635) + _750;
          _815 = rsqrt(dot(float3(_811, _812, _813), float3(_811, _812, _813)));  // [sem: invLength]
          _821 = min(max(dot(float3(_633, _634, _635), float3(_794, _795, _796)), _801), _800);
          _938 = (_811 * _815);
          _939 = (_812 * _815);
          _940 = (_813 * _815);
          _941 = 1.0f;
          _942 = ((_821 * _633) + _748);
          _943 = ((_821 * _634) + _749);
          _944 = ((_821 * _635) + _750);
        } else {
          if (_596 < -100.0f) {
            _836 = sqrt(((_783 * _783) + (_784 * _784)) + (_785 * _785));
            _840 = min(_744, _836);
            _844 = (_840 * (_783 / _836)) + _748;
            _845 = (_840 * (_784 / _836)) + _749;
            _846 = (_840 * (_785 / _836)) + _750;
            _848 = rsqrt(dot(float3(_844, _845, _846), float3(_844, _845, _846)));  // [sem: invLength]
            _857 = sqrt(((_795 * _795) + (_794 * _794)) + (_796 * _796));
            _861 = min(_744, _857);
            _938 = (_844 * _848);
            _939 = (_845 * _848);
            _940 = (_846 * _848);
            _941 = _766;
            _942 = ((_861 * (_794 / _857)) + _748);
            _943 = ((_861 * (_795 / _857)) + _749);
            _944 = ((_861 * (_796 / _857)) + _750);
          } else {
            if (_596 < -0.0f) {
              _871 = abs(_596);
              _872 = -0.0f - _744;
              _875 = min(max(dot(float3(_658, _659, _660), float3(_783, _784, _785)), _872), _744);
              _882 = -0.0f - _871;
              _885 = min(max(dot(float3(_633, _634, _635), float3(_783, _784, _785)), _882), _871);
              _889 = ((_875 * _658) + _748) + (_885 * _633);
              _890 = ((_875 * _659) + _749) + (_885 * _634);
              _891 = ((_875 * _660) + _750) + (_885 * _635);
              _893 = rsqrt(dot(float3(_889, _890, _891), float3(_889, _890, _891)));  // [sem: invLength]
              _899 = min(max(dot(float3(_658, _659, _660), float3(_794, _795, _796)), _872), _744);
              _908 = min(max(dot(float3(_633, _634, _635), float3(_794, _795, _796)), _882), _871);
              _938 = (_889 * _893);
              _939 = (_890 * _893);
              _940 = (_891 * _893);
              _941 = _766;
              _942 = (((_899 * _658) + _748) + (_908 * _633));
              _943 = (((_899 * _659) + _749) + (_908 * _634));
              _944 = (((_899 * _660) + _750) + (_908 * _635));
            } else {
              _916 = dot(float3(_748, _749, _750), float3(_759, _760, _761));
              _920 = (_916 * _759) - _748;
              _921 = (_916 * _760) - _749;
              _922 = (_916 * _761) - _750;
              _930 = saturate(_744 / sqrt(((_920 * _920) + (_921 * _921)) + (_922 * _922)));  // [sem: expr_sat]
              _938 = _620;
              _939 = _621;
              _940 = _622;
              _941 = 1.0f;
              _942 = ((_930 * _920) + _748);
              _943 = ((_930 * _921) + _749);
              _944 = ((_930 * _922) + _750);
            }
          }
        }
        _946 = rsqrt(dot(float3(_942, _943, _944), float3(_942, _943, _944)));  // [sem: invLength]
        _947 = _946 * _942;
        _948 = _946 * _943;
        _949 = _946 * _944;
        _950 = _947 - _745;
        _951 = _948 - _746;
        _952 = _949 - _747;
        _954 = rsqrt(dot(float3(_950, _951, _952), float3(_950, _951, _952)));  // [sem: invLength]
        _955 = _950 * _954;
        _956 = _951 * _954;
        _957 = _952 * _954;
        _960 = max(dot(float3(_508, _509, _510), float3(_620, _621, _622)), dot(float3(_508, _509, _510), float3(_938, _939, _940))) * _941;
        _962 = dot(float3(_569, _570, _571), float3(_947, _948, _949)) * _941;
        _964 = saturate(dot(float3(_569, _570, _571), float3(_751, _752, _753)));  // [sem: expr_sat]
        _966 = saturate(dot(float3(_569, _570, _571), float3(_955, _956, _957)));  // [sem: expr_sat]
        _967 = dot(float3(_751, _752, _753), float3(_955, _956, _957));
        if (!(_960 <= 0.0f)) {
          _971 = saturate(1.0f - _967);  // [sem: expr_sat]
          _972 = _971 * _971;
          _974 = (_972 * _972) * _971;
          _977 = _974 * saturate(_539 * 50.0f);
          _978 = 1.0f - _974;
          _986 = saturate(_962);  // [sem: _962_sat]
          _987 = 1.0f - _573;
          _999 = (((_966 * _574) - _966) * _966) + 1.0f;
          _1003 = (_574 / ((_999 * _999) * 3.1415927f)) * (0.5f / ((((_964 * _987) + _573) * _962) + (((_962 * _987) + _573) * _964)));
          _1014 = (max((((_978 * _538) + _977) * _1003), 0.0f) * _986);
          _1015 = (max((((_978 * _539) + _977) * _1003), 0.0f) * _986);
          _1016 = (max((((_978 * _540) + _977) * _1003), 0.0f) * _986);
          // RenoDX: >>> [Patch: MaterialDiffuseBRDF] [Version: 1.16.00]
          // Description: The native punctual-light diffuse term is a plain Lambert lobe (NdotL / pi), which loses the
          //              retro-reflection and rough-surface energy that microfacet diffuse models reproduce, so rough
          //              dielectrics lit by local lights look flat. This block optionally substitutes a physically based
          //              diffuse scalar (EON at mode 2, Hammon at mode 1) evaluated from the same NdotL, NdotV, LdotV/
          //              VdotH and roughness inputs the native lobe uses. Mode 0 is the default and keeps the exact
          //              native Lambert expression.
          if (DIFFUSE_BRDF_MODE >= 2.0f) {
            float _rndx_sNdotL = saturate(_960);
            float _rndx_LdotV = dot(float3(_947, _948, _949), float3(_751, _752, _753));
            _1017 = _rndx_sNdotL * EON_DiffuseScalar(_rndx_sNdotL, _964, _rndx_LdotV, _572);
          } else if (DIFFUSE_BRDF_MODE >= 1.0f) {
            float _rndx_sNdotL = saturate(_960);
            _1017 = _rndx_sNdotL * HammonDiffuseScalar(_rndx_sNdotL, _964, _966, _967, _572);
          } else {
            _1017 = (_960 * 0.31830987f);
          }
          // RenoDX: <<< [Patch: MaterialDiffuseBRDF]
        } else {
          _1014 = 0.0f;
          _1015 = 0.0f;
          _1016 = 0.0f;
          _1017 = 0.0f;
        }
        if (and((_87 != 65), _498)) {
          _1025 = saturate(1.0f - _967);  // [sem: expr_sat]
          _1026 = _1025 * _1025;
          _1028 = (_1026 * _1026) * _1025;
          _1031 = _1028 * saturate(_539 * 50.0f);
          _1032 = 1.0f - _1028;
          _1040 = 1.0f - _577;
          _1052 = (((_966 * _578) - _966) * _966) + 1.0f;
          _1056 = (_578 / ((_1052 * _1052) * 3.1415927f)) * (0.5f / ((((_964 * _1040) + _577) * _962) + (((_962 * _1040) + _577) * _964)));
          _1063 = saturate(_962) * 0.39990234f;
          _1071 = ((max((((_1032 * _538) + _1031) * _1056), 0.0f) * _1063) + (_1014 * 0.60009766f));
          _1072 = ((max((((_1032 * _539) + _1031) * _1056), 0.0f) * _1063) + (_1015 * 0.60009766f));
          _1073 = ((max((((_1032 * _540) + _1031) * _1056), 0.0f) * _1063) + (_1016 * 0.60009766f));
        } else {
          _1071 = _1014;
          _1072 = _1015;
          _1073 = _1016;
        }
        // RenoDX: >>> [Patch: MaterialDiffraction] [Version: 1.16.00]
        // Description: Smooth conductive and coated surfaces show a wavelength-dependent colour shift and fine
        //              speckle when lit by a small bright source; the native specular lobe is achromatic and cannot
        //              produce it. This block multiplies the local-light specular RGB by a per-channel diffraction
        //              tint derived from the half-vector geometry, roughness and screen position, weighted by the
        //              material gate so only materials flagged for it are affected. The multiplier is
        //              lerp(1, shift, DIFFRACTION * gate), so at strength 0 the specular is left exactly as native.
        if (DIFFRACTION > 0.0f && float(_495) > 0.0f) {
          float3 _rndx_dShift = DiffractionShiftAndSpeckleCS(
              _966, _964, _572,
              float2(_96, _97), (_nearFarProj.x / _90),
              float3(_955, _956, _957),
              float3(_569, _570, _571),
              float3(_538, _539, _540));
          float3 _rndx_dMod = lerp(1.0f, _rndx_dShift, DIFFRACTION * float(_495));
          _1071 *= _rndx_dMod.x;
          _1072 *= _rndx_dMod.y;
          _1073 *= _rndx_dMod.z;
        }
        // RenoDX: <<< [Patch: MaterialDiffraction]
        // RenoDX: >>> [Patch: MaterialSmoothTerminator] [Version: 1.16.00]
        // Description: Softens the geometric shadow terminator after this branch has resolved its diffuse
        //              scalar and specular RGB. The factor is derived from the matched N.L, V.H, and N.H
        //              roles and multiplies all four resolved outputs at their shared post-branch boundary.
        //              The entire mutation is inside the SMOOTH_TERMINATOR gate; at 0 no output is written.
        if (SMOOTH_TERMINATOR > 0.0f) {
          float _rndx_st = CallistoSmoothTerminator(_960, _967, _966, SMOOTH_TERMINATOR, 0.5f);
          _1017 *= _rndx_st;
          _1071 *= _rndx_st;
          _1072 *= _rndx_st;
          _1073 *= _rndx_st;
        }
        // RenoDX: <<< [Patch: MaterialSmoothTerminator]
        _1075 = saturate((_738 * _738) * (1.0f / _731)) * (((float)((bool)((((float)((uint)((uint)(_580.x & 65535)))) * 0.01560998f) >= 1000.0f))) * asfloat(_580.y));
        _1076 = _1075 * _707;
        _1077 = _1075 * _708;
        _1078 = _1075 * _709;
        _1082 = float(_328);
        if (and((_340 != 3), _498)) {
          _1086 = _cavityParams.z;
          _1096 = select((_1086 > 0.0f), 0.0f, 1.0f);  // [sem: expr_sat]
        } else {
          _1096 = saturate(exp2((_1082 * _1082) * (_91 * -0.00577078f)));  // [sem: expr_sat]
        }
        _1097 = _cavityParams.x;
        _1099 = select((_1097 == 0.0f), 1.0f, _1096);
        _1100 = float(_495);
        _1101 = float(_447);
        _1102 = float(_448);
        _1103 = float(_449);
        _1109 = 0.7f / min(max(max(max(_1101, _1102), _1103), 0.01f), 0.7f);
        _1119 = (((_1109 * _1101) + -0.04f) * _1100) + 0.04f;
        _1120 = (((_1109 * _1102) + -0.04f) * _1100) + 0.04f;
        _1121 = (((_1109 * _1103) + -0.04f) * _1100) + 0.04f;
        if (_498) {
          _1127 = (_1119 * _1099);
          _1128 = (_1120 * _1099);
          _1129 = (_1121 * _1099);
        } else {
          _1127 = _1119;
          _1128 = _1120;
          _1129 = _1121;
        }
        _1134 = __3__36__0__0__g_iblBrdfLookup.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float2(min(0.99f, saturate(_754)), (1.0f - _572)), 0.0f);
        _1143 = max(0.01f, ((_1134.x * _1127) + _1134.y));
        _1144 = max(0.01f, ((_1134.x * _1128) + _1134.y));
        _1145 = max(0.01f, ((_1134.x * _1129) + _1134.y));
        _1146 = (_1071 * _1076) / _1143;
        _1147 = (_1072 * _1077) / _1144;
        _1148 = (_1073 * _1078) / _1145;
        _1149 = dot(float3(_1146, _1147, _1148), float3(0.212671f, 0.71516f, 0.072169f));
        _1151 = _exposure3.w;
        _1155 = min((_1151 * 8192.0f), _1149) / max(1e-06f, _1149);
        _1156 = _1155 * _1146;
        _1157 = _1155 * _1147;
        _1158 = _1155 * _1148;
        _1160 = _glareManyLightsSpecularSize.x;
        _1161 = _glareManyLightsSpecularSize.y;
        _1162 = (float)((uint)((uint)(_1160)));
        _1163 = (float)((uint)((uint)(_1161)));
        _1168 = (int)(floor(_1162 * _96));
        _1169 = (int)(floor(_1163 * _97));
        [branch]
        if (and((_1168 != ((int)(floor(((_92 + -0.5f) * _30) * _1162)))), (_1169 != ((int)(floor(((_93 + -0.5f) * _31) * _1163)))))) {
          _1187 = select(or(((uint)(_79 & 24) > (uint)23), _498), 1.0f, _1099);
          _1200 = exp2(log2((_1143 * _1187) * _1156) * 1.5f);
          _1201 = exp2(log2((_1144 * _1187) * _1157) * 1.5f);
          _1202 = exp2(log2((_1145 * _1187) * _1158) * 1.5f);
          _1205 = _exposure0.y;
          _1207 = min(_1205, 20.0f) * dot(float3(_1200, _1201, _1202), float3(0.212671f, 0.71516f, 0.072169f));
          _1209 = _glareManyLightsSpecularAccumulation.w;
          _1211 = _glareManyLightsSpecularAccumulation.z;
          if (_1209 > 0.0f) {
            _1215 = saturate((_1207 - _1211) / _1209);  // [sem: expr_sat]
            _1224 = ((_1215 * _1215) * (3.0f - (_1215 * 2.0f)));
          } else {
            _1224 = select((_1207 >= _1211), 1.0f, 0.0f);
          }
          _1225 = _glareManyLightsSpecularAccumulation.y;
          _1226 = _1224 * _1225;
          _1233 = select(_498, 0.0f, 0.2f);
          _1234 = min(60000.0f, (_1226 * _1200)) * _1233;
          _1235 = min(60000.0f, (_1226 * _1201)) * _1233;
          _1236 = min(60000.0f, (_1226 * _1202)) * _1233;
          if (!_498) {
            _1238 = _glareManyLightsSpecularAccumulation.x;
            _1242 = saturate(_1238 * 3.0f);  // [sem: expr_sat]
          } else {
            _1242 = 1.0f;  // [sem: expr_sat]
          }
          bool __defer_1241_1275 = false;
          if ((_79 & 128) == 0) {
            if ((uint)_87 > (uint)50) {
              if (or((_87 == 98), or(((_79 & 125) == 105), ((uint)_87 < (uint)68)))) {
                __defer_1241_1275 = true;
              } else {
                _1290 = 1.0f;  // [sem: expr_sat]
              }
            } else {
              if (_452) {
                if ((uint)_87 < (uint)20) {
                  if (!(_453 == 14)) {
                    __defer_1241_1275 = true;
                  } else {
                    _1290 = 1.0f;  // [sem: expr_sat]
                  }
                } else {
                  if ((_79 & 125) == 105) {
                    __defer_1241_1275 = true;
                  } else {
                    _1290 = 1.0f;  // [sem: expr_sat]
                  }
                }
              } else {
                _1290 = 1.0f;  // [sem: expr_sat]
              }
            }
          } else {
            __defer_1241_1275 = true;
          }
          if (__defer_1241_1275) {
            _1277 = __3__36__0__0__g_velocity.Load(int3(_61, _63, 0));  // [sem: _3__36__0__0__g_velocity_load]
            _1280 = _1277.x * _1162;
            _1281 = _1277.y * _1163;
            _1290 = saturate(1.0f - (sqrt((_1280 * _1280) + (_1281 * _1281)) * 2.0f));  // [sem: expr_sat]
          }
          if (!(abs(_91 - (_89 / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthStencilPrev.Load(int3(_61, _63, 0)))).x) & 16777215)))) * 5.960465e-08f)))) > max(0.125f, (_91 * 0.05f)))) {
            _1294 = __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_1168, _1169)].x;
            _1295 = __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_1168, _1169)].y;
            _1296 = __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_1168, _1169)].z;
            _1301 = (_1294 * _1290);
            _1302 = (_1295 * _1290);
            _1303 = (_1296 * _1290);
          } else {
            _1301 = 0.0f;
            _1302 = 0.0f;
            _1303 = 0.0f;
          }
          _1310 = ((_1234 - _1301) * _1242) + _1301;
          _1311 = ((_1235 - _1302) * _1242) + _1302;
          _1312 = ((_1236 - _1303) * _1242) + _1303;
          _1325 = exp2(floor(log2(max(_1310, 1e-06f))) + -6.0f);
          _1326 = exp2(floor(log2(max(_1311, 1e-06f))) + -6.0f);
          _1327 = exp2(floor(log2(max(_1312, 1e-06f))) + -5.0f);
          _1355 = (_1242 >= 1.0f);
          __3__38__0__1__g_glareManyLightsSpecularUAV[int2(_1168, _1169)] = float3(select(_1355, _1234, min((floor((_1310 / _1325) + (((float)((uint)((uint)(((int)((uint)((uint)(_293)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f)) * _1325), 60000.0f)), select(_1355, _1235, min((floor((_1311 / _1326) + (((float)((uint)((uint)(((int)((uint)((uint)(_293)) * (uint)(-1964877855))) & 16777215)))) * 5.9604645e-08f)) * _1326), 60000.0f)), select(_1355, _1236, min((floor((_1312 / _1327) + (((float)((uint)((uint)(((int)((uint)((uint)(_293)) * (uint)(-856141137))) & 16777215)))) * 5.9604645e-08f)) * _1327), 60000.0f)));
        }
        _1362 = _exposure4.x;
        _1363 = _1362 * _1017;
        _1373 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - _1156))));
        _1374 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - _1157))));
        _1375 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - _1158))));
        _1388 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_1076 * _1363)))));
        _1389 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_1077 * _1363)))));
        _1390 = min(30000.0f, (-0.0f - min(0.0f, (-0.0f - (_1078 * _1363)))));
        _1391 = dot(float3(_1388, _1389, _1390), float3(0.212671f, 0.71516f, 0.072169f));
        __3__38__0__1__g_sceneDiffuseUAV[int2(_61, _63)] = float4(_1388, _1389, _1390, 0.0f);
        [branch]
        if (or(or(or((_1373 > 0.0f), (_1374 > 0.0f)), (_1375 > 0.0f)), (_1391 > 0.0f))) {
          __3__38__0__1__g_specularResultUAV[int2(_61, _63)] = float4(_1373, _1374, _1375, _1391);
        }
      }
    }
  }
}
