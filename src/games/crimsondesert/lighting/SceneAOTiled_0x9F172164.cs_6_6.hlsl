// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<uint> __3__36__0__0__g_depthStencilHalf : register(t127, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepth : register(t71, space36);

RWTexture2D<float2> __3__38__0__1__g_sceneAOResultUAV : register(u39, space38);

RWTexture2D<float4> __3__38__0__1__g_bentConeResultUAV : register(u40, space38);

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

cbuffer __3__35__0__0__TileConstantBuffer : register(b38, space35) {
  struct {
    uint4 g_tileIndex[4096];
  } __3__35__0__0__TileConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__TileConstantBuffer_raw[4096] : packoffset(c0);
  uint4 __3__35__0__0__TileConstantBuffer_raw_uint[4096] : packoffset(c0);
};

cbuffer __3__1__0__0__GlobalPushConstants : register(b0, space1) {
  float4 _shadowAOParams : packoffset(c000.x);
  float4 _tiledRadianceCacheParams : packoffset(c001.x);
};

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
  int4 _18;
  int _19;
  int _20;
  int _21;
  int _22;
  int _28;
  int _32;
  uint _37;
  uint _38;
  int _40;
  float _53;
  float _54;
  int _55;
  int _56;
  uint2 _58;
  int _61;
  float _64;
  int _65;
  float _80;
  float _81;
  float _82;
  float _84;
  float _85;
  float _86;
  float _87;
  float _90;
  float _93;
  bool _95;
  float _196;
  float _205;
  float _231;
  float _232;
  float _233;
  int _377;
  float _388;
  float _403;
  float _404;
  float _405;
  float _406;
  float _407;
  float _408;
  int _409;
  float _410;
  float _411;
  float _412;
  int _413;
  int _414;
  float _584;
  float _585;
  float _586;
  float _587;
  float _588;
  int _589;
  int _590;
  float _591;
  int _632;
  int _650;
  float _651;
  float _675;
  float _676;
  int _697;
  float _698;
  int _713;
  float _729;
  float _774;
  float _775;
  float _776;
  float _791;
  float _792;
  float _793;
  float _802;
  float _816;
  float _817;
  float _98;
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
  float _115;
  float _116;
  float _117;
  float _118;
  float _120;
  float _121;
  float _122;
  float _123;
  float _139;
  float _140;
  float _141;
  float _142;
  float _144;
  int _148;
  bool _149;
  float _150;
  float _151;
  float _152;
  float _153;
  float _154;
  float _155;
  float _156;
  float _167;
  float _168;
  float _173;
  bool _179;
  bool _180;
  int _182;
  int _186;
  float _188;
  float _191;
  int _197;
  float _224;
  float _226;
  uint _244;
  uint _252;
  uint _260;
  uint _268;
  uint _276;
  uint _284;
  uint _292;
  uint _300;
  uint _308;
  uint _316;
  uint _324;
  uint _332;
  uint _340;
  uint _348;
  uint _356;
  uint _364;
  uint _378;
  float _384;
  float _389;
  float _393;
  float _400;
  int _417;
  float _429;
  float _430;
  float _433;
  float _436;
  float _437;
  float _439;
  float _442;
  float _443;
  float _444;
  float _445;
  float _454;
  float _458;
  float _462;
  uint _463;
  float _469;
  float _470;
  float _471;
  float _472;
  float _474;
  float _475;
  float _476;
  float _477;
  float _479;
  float _480;
  float _481;
  float _482;
  float _484;
  float _485;
  float _486;
  float _487;
  float _499;
  float _503;
  float _507;
  float _508;
  float _509;
  float _525;
  float _526;
  float _527;
  float _528;
  float _532;
  float _533;
  float _536;
  float _545;
  float _546;
  float _552;
  float _553;
  float _563;
  float _565;
  float _567;
  float _568;
  float _575;
  uint _597;
  float _602;
  int _603;
  float _605;
  float _606;
  float _608;
  float _610;
  float _611;
  float _614;
  float _616;
  bool _629;
  int _630;
  float _642;
  float _662;
  float _664;
  int _702;
  float _706;
  float _707;
  float _708;
  float _709;
  int _710;
  float _714;
  float _715;
  float _716;
  float _719;
  float _723;
  float _730;
  bool _733;
  float _735;
  float _739;
  float _740;
  float _741;
  float _742;
  float _743;
  float _744;
  float _745;
  float _747;
  float _752;
  float _755;
  float _757;
  float _759;
  float _760;
  bool _763;
  int _764;
  int _765;
  float _769;
  float _782;
  float _804;
  int __loop_jump_target = -1;
  int _8[4];
  _18 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 3))]);
  _19 = _18.x;
  _20 = _18.y;
  _21 = _18.z;
  _22 = _18.w;
  _8[0] = _19;
  _8[1] = _20;
  _8[2] = _21;
  _8[3] = _22;
  _28 = _8[(((uint)(SV_GroupID.x) >> 1) & 3)];
  _32 = select((((int)(SV_GroupID.x) & 1) == 0), _28, ((uint)((uint)(_28)) >> 16));
  _37 = (uint)((uint)(((int)((uint)((uint)(_32)) << 4)) & 4080)) + (uint)(SV_GroupThreadID.x);
  _38 = (uint)((uint)(((uint)((uint)(_32)) >> 4) & 4080)) + (uint)(SV_GroupThreadID.y);
  _40 = _frameNumber.x;
  _53 = _bufferSizeAndInvSize.z;
  _54 = _bufferSizeAndInvSize.w;
  _55 = _37 & 2147483647;
  _56 = _38 & 2147483647;
  _58 = __3__36__0__0__g_normalDepth.Load(int3(_55, _56, 0));  // [sem: _3__36__0__0__g_normalDepth_load]
  _61 = (uint)((uint)(_58.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _64 = ((float)((uint)((uint)(_58.y & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _65 = _61 & 127;
  _80 = min(1.0f, ((((float)((uint)((uint)(_58.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _81 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_58.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _82 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_58.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _84 = rsqrt(dot(float3(_80, _81, _82), float3(_80, _81, _82)));  // [sem: invLength]
  _85 = _84 * _80;
  _86 = _84 * _81;
  _87 = _84 * _82;
  _90 = ((_53 * 2.0f) * (((float)((uint)((uint)((int)((int)((uint)((uint)(_37)) << 1)) | (int)(_40 & 1))))) + 0.5f)) + -1.0f;
  _93 = 1.0f - ((_54 * 2.0f) * (((float)((uint)((uint)((int)((int)((uint)((uint)(_38)) << 1)) | (int)(((uint)((uint)(_40)) >> 1) & 1))))) + 0.5f));
  _95 = (_64 == 1.0f);
  if (or((_64 < 1e-07f), _95)) {
    _98 = select(_95, 0.0f, 1.0f);
    _816 = _98;
    _817 = _98;
  } else {
    _101 = _nearFarProj.x;
    _102 = max(1e-07f, _64);
    _103 = _101 / _102;
    _105 = _invViewProjRelative[0].x;
    _106 = _invViewProjRelative[1].x;
    _107 = _invViewProjRelative[2].x;
    _108 = _invViewProjRelative[3].x;
    _110 = _invViewProjRelative[0].y;
    _111 = _invViewProjRelative[1].y;
    _112 = _invViewProjRelative[2].y;
    _113 = _invViewProjRelative[3].y;
    _115 = _invViewProjRelative[0].z;
    _116 = _invViewProjRelative[1].z;
    _117 = _invViewProjRelative[2].z;
    _118 = _invViewProjRelative[3].z;
    _120 = _invViewProjRelative[0].w;
    _121 = _invViewProjRelative[1].w;
    _122 = _invViewProjRelative[2].w;
    _123 = _invViewProjRelative[3].w;
    _139 = mad(_118, _102, mad(_113, _93, (_108 * _90))) + _123;
    _140 = (mad(_115, _102, mad(_110, _93, (_105 * _90))) + _120) / _139;
    _141 = (mad(_116, _102, mad(_111, _93, (_106 * _90))) + _121) / _139;
    _142 = (mad(_117, _102, mad(_112, _93, (_107 * _90))) + _122) / _139;
    _144 = rsqrt(dot(float3(_140, _141, _142), float3(_140, _141, _142)));  // [sem: invLength]
    _148 = (int)(_65) + (int)(-51);
    _149 = ((uint)_148 < (uint)17);
    _150 = _bufferSizeAndInvSize.x;
    _151 = _bufferSizeAndInvSize.y;
    _152 = _150 * 0.5f;
    _153 = _151 * 0.5f;
    _154 = (float)((uint)((uint)(_55)));
    _155 = (float)((uint)((uint)(_56)));
    _156 = (float)((uint)((uint)(_40)));
    _167 = (frac((_154 + (_156 * 92.0f)) * 0.0078125f) * 128.0f) + -64.34062f;
    _168 = (frac((_155 + (_156 * 71.0f)) * 0.0078125f) * 128.0f) + -72.46562f;
    _173 = frac(dot(float3((_167 * _167), (_168 * _168), (_168 * _167)), float3(20.390625f, 60.703125f, 2.4281209f)));
    _179 = and(_149, (_103 < 4.0f));
    _180 = (_65 == 65);
    _182 = select(_180, 32, select(_179, 8, 4));
    _186 = select(_149, 8, 6);
    _188 = _screenPercentage.x;
    _191 = ((_53 * 16.0f) * _103) * _188;
    if (_149) {
      _196 = max(0.05f, _191);
    } else {
      _196 = (_191 * 4.0f);
    }
    _197 = _61 & 126;
    if (or(((_61 & 124) == 64), (_65 == 52))) {
      _205 = max(0.02f, _196);
    } else {
      _205 = _196;
    }
    if (and(or((_65 == 107), or((_65 == 18), or((_197 == 16), or((_197 == 12), or((_65 == 40), ((uint)((int)(_65) + (int)(-19)) < (uint)2)))))), (!_149))) {
      _224 = saturate(_103 * 0.02f) + _86;
      _226 = rsqrt(dot(float3(_85, _224, _87), float3(_85, _224, _87)));  // [sem: invLength]
      _231 = (_226 * _85);
      _232 = (_226 * _224);
      _233 = (_226 * _87);
    } else {
      _231 = _85;
      _232 = _86;
      _233 = _87;
    }
    _244 = (uint)((uint)((_152 * _155) + _154)) + (uint)((uint)((((int)((uint)((uint)((uint)(_40)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_40)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_40)) >> 5) + (int)(-939442524))));
    _252 = (uint)((uint)((((int)((uint)((uint)((uint)(_244)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_244)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_244)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_40));
    _260 = (uint)((uint)((((int)((uint)((uint)((uint)(_252)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_252)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_252)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_244));
    _268 = (uint)((uint)((((int)((uint)((uint)((uint)(_260)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_260)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_260)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_252));
    _276 = (uint)((uint)((((int)((uint)((uint)((uint)(_268)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_268)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_268)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_260));
    _284 = (uint)((uint)((((int)((uint)((uint)((uint)(_276)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_276)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_276)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_268));
    _292 = (uint)((uint)((((int)((uint)((uint)((uint)(_284)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_284)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_284)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_276));
    _300 = (uint)((uint)((((int)((uint)((uint)((uint)(_292)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_292)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_292)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_284));
    _308 = (uint)((uint)((((int)((uint)((uint)((uint)(_300)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_300)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_300)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_292));
    _316 = (uint)((uint)((((int)((uint)((uint)((uint)(_308)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_308)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_308)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_300));
    _324 = (uint)((uint)((((int)((uint)((uint)((uint)(_316)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_316)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_316)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_308));
    _332 = (uint)((uint)((((int)((uint)((uint)((uint)(_324)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_324)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_324)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_316));
    _340 = (uint)((uint)((((int)((uint)((uint)((uint)(_332)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_332)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_332)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_324));
    _348 = (uint)((uint)((((int)((uint)((uint)((uint)(_340)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_340)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_340)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_332));
    _356 = (uint)((uint)((((int)((uint)((uint)((uint)(_348)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_348)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_348)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_340));
    _364 = (uint)((uint)((((int)((uint)((uint)((uint)(_356)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_356)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_356)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_348));
    if ((_356 & 16777215) == 0) {
      _377 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_364)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_364)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_364)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_356))));
    } else {
      _377 = _356;
    }
    _378 = (uint)((uint)(_377)) * (uint)(48271);
    if (!_149) {
      _384 = (float)((uint)((uint)(_186)));
      _388 = (_384 / (_384 + -1.5f));
    } else {
      _388 = 1.0f;
    }
    _389 = _388 * select(_180, 0.02f, _205);
    _403 = 0.0f;
    _404 = 0.0f;
    _405 = 0.0f;
    _406 = 0.0f;
    _407 = 0.0f;
    _408 = 0.0f;
    _409 = _378;
    _410 = 0.0f;
    _411 = 0.0f;
    _412 = 0.0f;
    _413 = 0;
    _414 = 0;
    while(true) {
      _417 = ((int)((uint)((uint)((uint)(_414)) * (uint)((uint)((int)max((uint)(1), (uint)(select(_180, 0, select(_179, 3, 7))))))) + (uint)((uint)(((float)((uint)((uint)(_378 & 16777215)))) * 1.5258193e-05f)))) & 31;
      _429 = frac((((float)((uint)((uint)(_417)))) * 0.03125f) + (((float)((uint)((uint)(((int)((uint)(_173 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f)) * 6.2831855f;
      _430 = sqrt(((float)((uint)((uint)(reversebits(_417) ^ ((int)((uint)(_173 * 2.8747837e+08f))))))) * 2.3283064e-10f);
      _433 = sqrt(1.0f - (_430 * _430));
      _436 = cos(_429) * _433;
      _437 = sin(_429) * _433;
      _439 = select((_233 >= 0.0f), 1.0f, -1.0f);
      _442 = -0.0f - (1.0f / (_439 + _233));
      _443 = _232 * _442;
      _444 = _443 * _231;
      _445 = _439 * _231;
      _454 = mad(_430, _231, mad(_437, _444, ((((_445 * _231) * _442) + 1.0f) * _436)));
      _458 = mad(_430, _232, mad(_437, (_439 + (_443 * _232)), ((_436 * _439) * _444)));
      _462 = mad(_430, _233, mad(_437, (-0.0f - _232), (-0.0f - (_445 * _436))));
      _463 = (uint)((uint)(_409)) * (uint)(48271);
      _469 = _viewProjRelative[0].x;
      _470 = _viewProjRelative[1].x;
      _471 = _viewProjRelative[2].x;
      _472 = _viewProjRelative[3].x;
      _474 = _viewProjRelative[0].y;
      _475 = _viewProjRelative[1].y;
      _476 = _viewProjRelative[2].y;
      _477 = _viewProjRelative[3].y;
      _479 = _viewProjRelative[0].z;
      _480 = _viewProjRelative[1].z;
      _481 = _viewProjRelative[2].z;
      _482 = _viewProjRelative[3].z;
      _484 = _viewProjRelative[0].w;
      _485 = _viewProjRelative[1].w;
      _486 = _viewProjRelative[2].w;
      _487 = _viewProjRelative[3].w;
      _499 = mad(_481, _142, mad(_476, _141, (_471 * _140))) + _486;
      _503 = mad(_482, _142, mad(_477, _141, (_472 * _140))) + _487;
      _507 = (_454 * _389) + _140;
      _508 = (_458 * _389) + _141;
      _509 = (_462 * _389) + _142;
      _525 = mad(_482, _509, mad(_477, _508, (_472 * _507))) + _487;
      _526 = (mad(_479, _142, mad(_474, _141, (_469 * _140))) + _484) / _503;
      _527 = (mad(_480, _142, mad(_475, _141, (_470 * _140))) + _485) / _503;
      _528 = _499 / _503;
      _532 = ((mad(_479, _509, mad(_474, _508, (_469 * _507))) + _484) / _525) - _526;
      _533 = ((mad(_480, _509, mad(_475, _508, (_470 * _507))) + _485) / _525) - _527;
      _536 = 1.0f / ((float)((uint)((uint)(_186))));
      _545 = max(_536, (1.0f / min(1.0f, (max((abs(_532) * _152), (abs(_533) * _153)) * _536))));
      _546 = _545 * (((mad(_481, _509, mad(_476, _508, (_471 * _507))) + _486) / _525) - _528);
      _552 = _proj[2].z;
      _553 = _proj[3].z;
      _563 = _545 * _536;
      _565 = (_532 * 0.5f) * _563;
      _567 = (_533 * -0.5f) * _563;
      _568 = _546 * _536;
      _575 = max(((((float)((uint)((uint)(_463 & 16777215)))) * 1.4901161e-08f) + 0.01f), (1.0f / max((abs(_565) * _152), (abs(_567) * _153))));
      _584 = (((_526 * 0.5f) + 0.5f) + (_575 * _565));
      _585 = ((0.5f - (_527 * 0.5f)) + (_575 * _567));
      _586 = ((_575 * _568) + _528);
      _587 = 0.0f;
      _588 = 0.25f;
      _589 = 0;
      _590 = 0;
      _591 = 0.0f;
      while(true) {
        _597 = __3__36__0__0__g_depthStencilHalf.Load(int3(((int)(_584 * _152)), ((int)(_585 * _153)), 0));  // [sem: _3__36__0__0__g_depthStencilHalf_load]
        _602 = ((float)((uint)((uint)(_597.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencilHalf_load_derived]
        _603 = ((uint)((uint)(_597.x)) >> 24) & 127;  // [sem: _3__36__0__0__g_depthStencilHalf_load_derived]
        _605 = select((_589 == 2), 1.2f, _588);
        _606 = _586 - _602;
        _608 = _nearFarProj.x;
        _610 = _608 / max(1e-07f, _602);
        _611 = (_536 * _389) * _605;
        _614 = _610 - (_608 / max(1e-07f, _586));
        _616 = (max(abs(_546), (_528 - ((mad(_552, _103, 0.0f) + _499) / (mad(_553, _103, 0.0f) + _503)))) * 0.34f) * max(0.0625f, _536);
        bool __branch_chain_583;
        if (!(abs(_606 + _616) < _616)) {
          _632 = 0;
          __branch_chain_583 = true;
        } else {
          _629 = (_614 > select((_603 == 5), -0.08f, (-0.0f - max(0.03f, min((_610 * 0.5f), ((_610 * _610) * 0.01f))))));
          _630 = (int)(uint)(_629);
          if (!_629) {
            _632 = _630;
            __branch_chain_583 = true;
          } else {
            _650 = _630;
            _651 = _587;
            __branch_chain_583 = false;
          }
        }
        if (__branch_chain_583) {
          if (and((_587 == 0.0f), (_606 < 0.0f))) {
            _650 = _632;
            _651 = (-0.0f - _614);
          } else {
            if (_587 > 0.0f) {
              _642 = _611 * 1.5f;
              if (or((_587 < _642), (_606 > 0.0f))) {
                _650 = ((int)(uint)((int)((_587 - _642) < 0.0f)));
                _651 = 0.0f;
              } else {
                _650 = _632;
                _651 = _587;
              }
            } else {
              _650 = _632;
              _651 = _587;
            }
          }
        }
        if (!(_650 == 0)) {
          if (!(_603 == 66)) {
            _662 = _terrainNormalParams.z;
            _664 = select((_662 > 0.0f), 0.2f, 0.6f);
            if (or((_603 == 40), or((_603 == 19), (_603 == 107)))) {
              _675 = _664;
              _676 = max(0.1f, (1.0f - (_610 * 0.01f)));
            } else {
              _675 = _664;
              _676 = 1.0f;
            }
          } else {
            _675 = 0.6f;
            _676 = 1.0f;
          }
          _697 = ((int)((int)(uint)((int)((uint)((int)(_603) + (int)(-51)) < (uint)17))) | (int)(_590));
          // [sem: expr_sat]
          // RenoDX: >>> [Patch: FoliageAORange] [Version: 1.16.00]
          // Description: Foliage stencil pixels can retain scene AO farther into the mid-distance. The feature-off and non-foliage paths route the exact native distance fade into the otherwise unchanged AO expression.
          float _renodxAODistanceFade = 1.0f - saturate(max((_610 + -100.0f), 0.0f) * 0.05f);
          if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_65 - 12) < 7u)) {
            _renodxAODistanceFade = 1.0f - saturate(max((_610 + -200.0f), 0.0f) * 0.005f);
          }
          _698 = saturate((saturate(1.0f - exp2(log2(_675) * max(_676, (((_611 * 20.0f) * (_renodxAODistanceFade)) / ((_610 * 0.2f) + 1.0f))))) * (1.0f - _591)) + _591);
          // RenoDX: <<< [Patch: FoliageAORange]
        } else {
          _697 = _590;
          _698 = _591;  // [sem: expr_sat]
        }
        [branch]
        if (!(_698 > 0.75f)) {
          _702 = (int)(uint)((int)(_697 != 0));
          _706 = (_605 * _565) + _584;
          _707 = (_605 * _567) + _585;
          _708 = (_605 * _568) + _586;
          _709 = _605 * 1.1f;
          _710 = (int)(_589) + (int)(1);
          if ((uint)_710 < (uint)_186) {
            _584 = _706;
            _585 = _707;
            _586 = _708;
            _587 = _651;
            _588 = _709;
            _589 = _710;
            _590 = _702;
            _591 = _698;
            continue;
          } else {
            _713 = 0;
          }
        } else {
          _713 = _603;
        }
        break;
        break;
      }
      _714 = _454 + _406;
      _715 = _458 + _407;
      _716 = _462 + _408;
      _719 = saturate(saturate(_698 * 1.1f));  // [sem: expr_sat]
      _723 = select(((uint)((int)(_713) + (int)(-97)) < (uint)2), (_719 * 0.33f), _719);
      if (_65 == 15) {
        _729 = saturate(_723 * 2.0f);  // [sem: expr_sat]
      } else {
        _729 = _723;  // [sem: expr_sat]
      }
      _730 = 1.0f - _729;
      _733 = ((uint)((int)(_713) + (int)(-51)) < (uint)17);
      _735 = select(and(((uint)_148 > (uint)16), _733), 0.3f, _730);
      _739 = (_735 * _454) + _403;
      _740 = (_735 * _458) + _404;
      _741 = (_735 * _462) + _405;
      _742 = _410 + 1.0f;
      _743 = _454 - (_144 * _140);
      _744 = _458 - (_144 * _141);
      _745 = _462 - (_144 * _142);
      _747 = rsqrt(dot(float3(_743, _744, _745), float3(_743, _744, _745)));  // [sem: invLength]
      _752 = saturate(dot(float3(_231, _232, _233), float3((_747 * _743), (_747 * _744), (_747 * _745))));  // [sem: expr_sat]
      _755 = 1.0f - ((_752 * _752) * 0.35999995f);
      _757 = 0.20371833f / (_755 * _755);
      _759 = (_757 * _730) + _411;
      _760 = _757 + _412;
      _763 = or((((int)(_697) | (int)(_413)) != 0), _733);
      _764 = (int)(uint)(_763);
      _765 = (int)(_414) + (int)(1);
      if ((uint)_765 < (uint)_182) {
        _403 = _739;
        _404 = _740;
        _405 = _741;
        _406 = _714;
        _407 = _715;
        _408 = _716;
        _409 = _463;
        _410 = _742;
        _411 = _759;
        _412 = _760;
        _413 = _764;
        _414 = _765;
        continue;
      }
      break;
      break;
    }
    _393 = saturate(_759 / max(1e-06f, _760));  // [sem: expr_sat]
    _400 = sqrt(((_715 * _715) + (_714 * _714)) + (_716 * _716)) * _742;
    if (!(_400 == 0.0f)) {
      _769 = ((float)((uint)((uint)(_182)))) / _400;
      _774 = (_769 * _739);
      _775 = (_769 * _740);
      _776 = (_769 * _741);
    } else {
      _774 = _739;
      _775 = _740;
      _776 = _741;
    }
    _782 = sqrt(((_775 * _775) + (_774 * _774)) + (_776 * _776));
    if (!(_782 == 0.0f)) {
      _791 = (_774 / _782);
      _792 = (_775 / _782);
      _793 = (_776 / _782);
    } else {
      _791 = _231;
      _792 = _232;
      _793 = _233;
    }
    if (!_149) {
      _802 = (1.0f - (saturate(select(_763, 0.0f, 1.0f)) * saturate(1.0f - _393)));
    } else {
      _802 = 1.0f;
    }
    _804 = _shadowAOParams.w;
    __3__38__0__1__g_bentConeResultUAV[int2(_55, _56)] = float4(((_791 * 0.5f) + 0.5f), ((_792 * 0.5f) + 0.5f), ((_793 * 0.5f) + 0.5f), saturate(1.0f - _782));
    _816 = ((_804 + _802) - (_804 * _802));
    // RenoDX: >>> [Patch: FoliageAOBentConeVisibility] [Version: 1.16.00]
    // Description: After the AO solve, the native code softens bent-cone visibility toward white by blending with the global AO strength parameter, which washes out the contact occlusion that foliage relies on. When the foliage AO feature is enabled, this block blends foliage stencil pixels (stencil ids 12-18) back toward the unsoftened bent-cone visibility so downstream diffuse lighting receives stronger leaf and grass occlusion. The blend weight is the feature strength, so at strength 0 the value is the native softened result and non-foliage stencil ids are never touched.
    if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_65 - 12) < 7u)) {
      _816 = lerp(_816, _802, FOLIAGE_AO_STRENGTH);
    }
    // RenoDX: <<< [Patch: FoliageAOBentConeVisibility]
    _817 = _393;
  }
  __3__38__0__1__g_sceneAOResultUAV[int2(_37, _38)] = float2(_816, _817);
}
