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
  float _195;
  float _204;
  float _230;
  float _231;
  float _232;
  int _376;
  float _397;
  float _398;
  float _399;
  float _400;
  float _401;
  float _402;
  int _403;
  float _404;
  float _405;
  float _406;
  int _407;
  int _408;
  float _574;
  float _575;
  float _576;
  float _577;
  float _578;
  int _579;
  int _580;
  float _581;
  int _621;
  int _639;
  float _640;
  float _664;
  float _665;
  int _686;
  float _687;
  int _702;
  float _718;
  float _763;
  float _764;
  float _765;
  float _780;
  float _781;
  float _782;
  float _791;
  float _805;
  float _806;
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
  float _187;
  float _190;
  int _196;
  float _223;
  float _225;
  uint _243;
  uint _251;
  uint _259;
  uint _267;
  uint _275;
  uint _283;
  uint _291;
  uint _299;
  uint _307;
  uint _315;
  uint _323;
  uint _331;
  uint _339;
  uint _347;
  uint _355;
  uint _363;
  uint _377;
  float _383;
  float _387;
  float _394;
  int _411;
  float _423;
  float _424;
  float _427;
  float _430;
  float _431;
  float _433;
  float _436;
  float _437;
  float _438;
  float _439;
  float _448;
  float _452;
  float _456;
  uint _457;
  float _463;
  float _464;
  float _465;
  float _466;
  float _468;
  float _469;
  float _470;
  float _471;
  float _473;
  float _474;
  float _475;
  float _476;
  float _478;
  float _479;
  float _480;
  float _481;
  float _493;
  float _497;
  float _501;
  float _502;
  float _503;
  float _519;
  float _520;
  float _521;
  float _522;
  float _526;
  float _527;
  float _537;
  float _538;
  float _544;
  float _545;
  float _555;
  float _557;
  float _558;
  float _565;
  uint _587;
  float _592;
  int _593;
  float _595;
  float _596;
  float _598;
  float _600;
  float _601;
  float _604;
  float _605;
  bool _618;
  int _619;
  float _631;
  float _651;
  float _653;
  int _691;
  float _695;
  float _696;
  float _697;
  float _698;
  int _699;
  float _703;
  float _704;
  float _705;
  float _708;
  float _712;
  float _719;
  bool _722;
  float _724;
  float _728;
  float _729;
  float _730;
  float _731;
  float _732;
  float _733;
  float _734;
  float _736;
  float _741;
  float _744;
  float _746;
  float _748;
  float _749;
  bool _752;
  int _753;
  int _754;
  float _758;
  float _771;
  float _793;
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
    _805 = _98;
    _806 = _98;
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
    _187 = _screenPercentage.x;
    _190 = ((_53 * 16.0f) * _103) * _187;
    if (_149) {
      _195 = max(0.05f, _190);
    } else {
      _195 = (_190 * 4.0f);
    }
    _196 = _61 & 126;
    if (or(((_61 & 124) == 64), (_65 == 52))) {
      _204 = max(0.02f, _195);
    } else {
      _204 = _195;
    }
    if (and(or((_65 == 107), or((_65 == 18), or((_196 == 16), or((_196 == 12), or((_65 == 40), ((uint)((int)(_65) + (int)(-19)) < (uint)2)))))), (!_149))) {
      _223 = saturate(_103 * 0.02f) + _86;
      _225 = rsqrt(dot(float3(_85, _223, _87), float3(_85, _223, _87)));  // [sem: invLength]
      _230 = (_225 * _85);
      _231 = (_225 * _223);
      _232 = (_225 * _87);
    } else {
      _230 = _85;
      _231 = _86;
      _232 = _87;
    }
    _243 = (uint)((uint)((_152 * _155) + _154)) + (uint)((uint)((((int)((uint)((uint)((uint)(_40)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_40)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_40)) >> 5) + (int)(-939442524))));
    _251 = (uint)((uint)((((int)((uint)((uint)((uint)(_243)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_243)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_243)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_40));
    _259 = (uint)((uint)((((int)((uint)((uint)((uint)(_251)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_251)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_251)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_243));
    _267 = (uint)((uint)((((int)((uint)((uint)((uint)(_259)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_259)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_259)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_251));
    _275 = (uint)((uint)((((int)((uint)((uint)((uint)(_267)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_267)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_267)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_259));
    _283 = (uint)((uint)((((int)((uint)((uint)((uint)(_275)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_275)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_275)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_267));
    _291 = (uint)((uint)((((int)((uint)((uint)((uint)(_283)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_283)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_283)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_275));
    _299 = (uint)((uint)((((int)((uint)((uint)((uint)(_291)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_291)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_291)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_283));
    _307 = (uint)((uint)((((int)((uint)((uint)((uint)(_299)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_299)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_299)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_291));
    _315 = (uint)((uint)((((int)((uint)((uint)((uint)(_307)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_307)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_307)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_299));
    _323 = (uint)((uint)((((int)((uint)((uint)((uint)(_315)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_315)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_315)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_307));
    _331 = (uint)((uint)((((int)((uint)((uint)((uint)(_323)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_323)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_323)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_315));
    _339 = (uint)((uint)((((int)((uint)((uint)((uint)(_331)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_331)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_331)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_323));
    _347 = (uint)((uint)((((int)((uint)((uint)((uint)(_339)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_339)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_339)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_331));
    _355 = (uint)((uint)((((int)((uint)((uint)((uint)(_347)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_347)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_347)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_339));
    _363 = (uint)((uint)((((int)((uint)((uint)((uint)(_355)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_355)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_355)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_347));
    if ((_355 & 16777215) == 0) {
      _376 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_363)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_363)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_363)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_355))));
    } else {
      _376 = _355;
    }
    _377 = (uint)((uint)(_376)) * (uint)(48271);
    _383 = select(_180, 0.02f, _204) * select(_149, 1.0f, 1.2307693f);
    _397 = 0.0f;
    _398 = 0.0f;
    _399 = 0.0f;
    _400 = 0.0f;
    _401 = 0.0f;
    _402 = 0.0f;
    _403 = _377;
    _404 = 0.0f;
    _405 = 0.0f;
    _406 = 0.0f;
    _407 = 0;
    _408 = 0;
    while(true) {
      _411 = ((int)((uint)((uint)((uint)(_408)) * (uint)((uint)((int)max((uint)(1), (uint)(select(_180, 0, select(_179, 3, 7))))))) + (uint)((uint)(((float)((uint)((uint)(_377 & 16777215)))) * 1.5258193e-05f)))) & 31;
      _423 = frac((((float)((uint)((uint)(_411)))) * 0.03125f) + (((float)((uint)((uint)(((int)((uint)(_173 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f)) * 6.2831855f;
      _424 = sqrt(((float)((uint)((uint)(reversebits(_411) ^ ((int)((uint)(_173 * 2.8747837e+08f))))))) * 2.3283064e-10f);
      _427 = sqrt(1.0f - (_424 * _424));
      _430 = cos(_423) * _427;
      _431 = sin(_423) * _427;
      _433 = select((_232 >= 0.0f), 1.0f, -1.0f);
      _436 = -0.0f - (1.0f / (_433 + _232));
      _437 = _231 * _436;
      _438 = _437 * _230;
      _439 = _433 * _230;
      _448 = mad(_424, _230, mad(_431, _438, ((((_439 * _230) * _436) + 1.0f) * _430)));
      _452 = mad(_424, _231, mad(_431, (_433 + (_437 * _231)), ((_430 * _433) * _438)));
      _456 = mad(_424, _232, mad(_431, (-0.0f - _231), (-0.0f - (_439 * _430))));
      _457 = (uint)((uint)(_403)) * (uint)(48271);
      _463 = _viewProjRelative[0].x;
      _464 = _viewProjRelative[1].x;
      _465 = _viewProjRelative[2].x;
      _466 = _viewProjRelative[3].x;
      _468 = _viewProjRelative[0].y;
      _469 = _viewProjRelative[1].y;
      _470 = _viewProjRelative[2].y;
      _471 = _viewProjRelative[3].y;
      _473 = _viewProjRelative[0].z;
      _474 = _viewProjRelative[1].z;
      _475 = _viewProjRelative[2].z;
      _476 = _viewProjRelative[3].z;
      _478 = _viewProjRelative[0].w;
      _479 = _viewProjRelative[1].w;
      _480 = _viewProjRelative[2].w;
      _481 = _viewProjRelative[3].w;
      _493 = mad(_475, _142, mad(_470, _141, (_465 * _140))) + _480;
      _497 = mad(_476, _142, mad(_471, _141, (_466 * _140))) + _481;
      _501 = (_448 * _383) + _140;
      _502 = (_452 * _383) + _141;
      _503 = (_456 * _383) + _142;
      _519 = mad(_476, _503, mad(_471, _502, (_466 * _501))) + _481;
      _520 = (mad(_473, _142, mad(_468, _141, (_463 * _140))) + _478) / _497;
      _521 = (mad(_474, _142, mad(_469, _141, (_464 * _140))) + _479) / _497;
      _522 = _493 / _497;
      _526 = ((mad(_473, _503, mad(_468, _502, (_463 * _501))) + _478) / _519) - _520;
      _527 = ((mad(_474, _503, mad(_469, _502, (_464 * _501))) + _479) / _519) - _521;
      _537 = max(0.125f, (1.0f / min(1.0f, (max((abs(_526) * _152), (abs(_527) * _153)) * 0.125f))));
      _538 = _537 * (((mad(_475, _503, mad(_470, _502, (_465 * _501))) + _480) / _519) - _522);
      _544 = _proj[2].z;
      _545 = _proj[3].z;
      _555 = (_526 * 0.0625f) * _537;
      _557 = (_527 * -0.0625f) * _537;
      _558 = _538 * 0.125f;
      _565 = max(((((float)((uint)((uint)(_457 & 16777215)))) * 1.4901161e-08f) + 0.01f), (1.0f / max((abs(_555) * _152), (abs(_557) * _153))));
      _574 = (((_520 * 0.5f) + 0.5f) + (_565 * _555));
      _575 = ((0.5f - (_521 * 0.5f)) + (_565 * _557));
      _576 = ((_565 * _558) + _522);
      _577 = 0.0f;
      _578 = 0.25f;
      _579 = 0;
      _580 = 0;
      _581 = 0.0f;
      while(true) {
        _587 = __3__36__0__0__g_depthStencilHalf.Load(int3(((int)(_574 * _152)), ((int)(_575 * _153)), 0));  // [sem: _3__36__0__0__g_depthStencilHalf_load]
        _592 = ((float)((uint)((uint)(_587.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencilHalf_load_derived]
        _593 = ((uint)((uint)(_587.x)) >> 24) & 127;  // [sem: _3__36__0__0__g_depthStencilHalf_load_derived]
        _595 = select((_579 == 2), 1.2f, _578);
        _596 = _576 - _592;
        _598 = _nearFarProj.x;
        _600 = _598 / max(1e-07f, _592);
        _601 = (_383 * 0.125f) * _595;
        _604 = _600 - (_598 / max(1e-07f, _576));
        _605 = max(abs(_538), (_522 - ((mad(_544, _103, 0.0f) + _493) / (mad(_545, _103, 0.0f) + _497)))) * 0.0425f;
        bool __branch_chain_573;
        if (!(abs(_596 + _605) < _605)) {
          _621 = 0;
          __branch_chain_573 = true;
        } else {
          _618 = (_604 > select((_593 == 5), -0.08f, (-0.0f - max(0.03f, min((_600 * 0.5f), ((_600 * _600) * 0.01f))))));
          _619 = (int)(uint)(_618);
          if (!_618) {
            _621 = _619;
            __branch_chain_573 = true;
          } else {
            _639 = _619;
            _640 = _577;
            __branch_chain_573 = false;
          }
        }
        if (__branch_chain_573) {
          if (and((_577 == 0.0f), (_596 < 0.0f))) {
            _639 = _621;
            _640 = (-0.0f - _604);
          } else {
            if (_577 > 0.0f) {
              _631 = _601 * 1.5f;
              if (or((_577 < _631), (_596 > 0.0f))) {
                _639 = ((int)(uint)((int)((_577 - _631) < 0.0f)));
                _640 = 0.0f;
              } else {
                _639 = _621;
                _640 = _577;
              }
            } else {
              _639 = _621;
              _640 = _577;
            }
          }
        }
        if (!(_639 == 0)) {
          if (!(_593 == 66)) {
            _651 = _terrainNormalParams.z;
            _653 = select((_651 > 0.0f), 0.2f, 0.6f);
            if (or((_593 == 40), or((_593 == 19), (_593 == 107)))) {
              _664 = _653;
              _665 = max(0.1f, (1.0f - (_600 * 0.01f)));
            } else {
              _664 = _653;
              _665 = 1.0f;
            }
          } else {
            _664 = 0.6f;
            _665 = 1.0f;
          }
          _686 = ((int)((int)(uint)((int)((uint)((int)(_593) + (int)(-51)) < (uint)17))) | (int)(_580));
          // [sem: expr_sat]
          // RenoDX: >>> [Patch: FoliageAORange] [Version: 1.16.00]
          // Description: Foliage stencil pixels can retain scene AO farther into the mid-distance. The feature-off and non-foliage paths route the exact native distance fade into the otherwise unchanged AO expression.
          float _renodxAODistanceFade = 1.0f - saturate(max((_600 + -100.0f), 0.0f) * 0.05f);
          if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_65 - 12) < 7u)) {
            _renodxAODistanceFade = 1.0f - saturate(max((_600 + -200.0f), 0.0f) * 0.005f);
          }
          _687 = saturate((saturate(1.0f - exp2(log2(_664) * max(_665, (((_601 * 20.0f) * (_renodxAODistanceFade)) / ((_600 * 0.2f) + 1.0f))))) * (1.0f - _581)) + _581);
          // RenoDX: <<< [Patch: FoliageAORange]
        } else {
          _686 = _580;
          _687 = _581;  // [sem: expr_sat]
        }
        [branch]
        if (!(_687 > 0.75f)) {
          _691 = (int)(uint)((int)(_686 != 0));
          _695 = (_595 * _555) + _574;
          _696 = (_595 * _557) + _575;
          _697 = (_595 * _558) + _576;
          _698 = _595 * 1.1f;
          _699 = (int)(_579) + (int)(1);
          if ((uint)_699 < (uint)8) {
            _574 = _695;
            _575 = _696;
            _576 = _697;
            _577 = _640;
            _578 = _698;
            _579 = _699;
            _580 = _691;
            _581 = _687;
            continue;
          } else {
            _702 = 0;
          }
        } else {
          _702 = _593;
        }
        break;
        break;
      }
      _703 = _448 + _400;
      _704 = _452 + _401;
      _705 = _456 + _402;
      _708 = saturate(saturate(_687 * 1.1f));  // [sem: expr_sat]
      _712 = select(((uint)((int)(_702) + (int)(-97)) < (uint)2), (_708 * 0.33f), _708);
      if (_65 == 15) {
        _718 = saturate(_712 * 2.0f);  // [sem: expr_sat]
      } else {
        _718 = _712;  // [sem: expr_sat]
      }
      _719 = 1.0f - _718;
      _722 = ((uint)((int)(_702) + (int)(-51)) < (uint)17);
      _724 = select(and(((uint)_148 > (uint)16), _722), 0.3f, _719);
      _728 = (_724 * _448) + _397;
      _729 = (_724 * _452) + _398;
      _730 = (_724 * _456) + _399;
      _731 = _404 + 1.0f;
      _732 = _448 - (_144 * _140);
      _733 = _452 - (_144 * _141);
      _734 = _456 - (_144 * _142);
      _736 = rsqrt(dot(float3(_732, _733, _734), float3(_732, _733, _734)));  // [sem: invLength]
      _741 = saturate(dot(float3(_230, _231, _232), float3((_736 * _732), (_736 * _733), (_736 * _734))));  // [sem: expr_sat]
      _744 = 1.0f - ((_741 * _741) * 0.35999995f);
      _746 = 0.20371833f / (_744 * _744);
      _748 = (_746 * _719) + _405;
      _749 = _746 + _406;
      _752 = or((((int)(_686) | (int)(_407)) != 0), _722);
      _753 = (int)(uint)(_752);
      _754 = (int)(_408) + (int)(1);
      if ((uint)_754 < (uint)_182) {
        _397 = _728;
        _398 = _729;
        _399 = _730;
        _400 = _703;
        _401 = _704;
        _402 = _705;
        _403 = _457;
        _404 = _731;
        _405 = _748;
        _406 = _749;
        _407 = _753;
        _408 = _754;
        continue;
      }
      break;
      break;
    }
    _387 = saturate(_748 / max(1e-06f, _749));  // [sem: expr_sat]
    _394 = sqrt(((_704 * _704) + (_703 * _703)) + (_705 * _705)) * _731;
    if (!(_394 == 0.0f)) {
      _758 = ((float)((uint)((uint)(_182)))) / _394;
      _763 = (_758 * _728);
      _764 = (_758 * _729);
      _765 = (_758 * _730);
    } else {
      _763 = _728;
      _764 = _729;
      _765 = _730;
    }
    _771 = sqrt(((_764 * _764) + (_763 * _763)) + (_765 * _765));
    if (!(_771 == 0.0f)) {
      _780 = (_763 / _771);
      _781 = (_764 / _771);
      _782 = (_765 / _771);
    } else {
      _780 = _230;
      _781 = _231;
      _782 = _232;
    }
    if (!_149) {
      _791 = (1.0f - (saturate(select(_752, 0.0f, 1.0f)) * saturate(1.0f - _387)));
    } else {
      _791 = 1.0f;
    }
    _793 = _shadowAOParams.w;
    __3__38__0__1__g_bentConeResultUAV[int2(_55, _56)] = float4(((_780 * 0.5f) + 0.5f), ((_781 * 0.5f) + 0.5f), ((_782 * 0.5f) + 0.5f), saturate(1.0f - _771));
    _805 = ((_793 + _791) - (_793 * _791));
    // RenoDX: >>> [Patch: FoliageAOBentConeVisibility] [Version: 1.16.00]
    // Description: After the AO solve, the native code softens bent-cone visibility toward white by blending with the global AO strength parameter, which washes out the contact occlusion that foliage relies on. When the foliage AO feature is enabled, this block blends foliage stencil pixels (stencil ids 12-18) back toward the unsoftened bent-cone visibility so downstream diffuse lighting receives stronger leaf and grass occlusion. The blend weight is the feature strength, so at strength 0 the value is the native softened result and non-foliage stencil ids are never touched.
    if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_65 - 12) < 7u)) {
      _805 = lerp(_805, _791, FOLIAGE_AO_STRENGTH);
    }
    // RenoDX: <<< [Patch: FoliageAOBentConeVisibility]
    _806 = _387;
  }
  __3__38__0__1__g_sceneAOResultUAV[int2(_37, _38)] = float2(_805, _806);
}
