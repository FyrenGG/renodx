// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<uint> __3__36__0__0__g_depthStencilHalf : register(t130, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepth : register(t81, space36);

RWTexture2D<float2> __3__38__0__1__g_sceneAOResultUAV : register(u37, space38);

RWTexture2D<float4> __3__38__0__1__g_bentConeResultUAV : register(u38, space38);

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

groupshared half _global_0[1024];
groupshared half _global_1[1024];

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
  int _40;
  int _42;
  float _46;
  float _47;
  uint _52;
  uint _53;
  uint _58;
  float _65;
  float _66;
  uint2 _108;
  int _111;
  float _114;
  int _115;
  float _130;
  float _131;
  float _132;
  float _134;
  float _135;
  float _136;
  float _137;
  float _140;
  float _143;
  bool _145;
  float _222;
  float _231;
  float _257;
  float _258;
  float _259;
  int _405;
  float _422;
  float _423;
  float _424;
  float _425;
  float _426;
  float _427;
  int _428;
  float _429;
  float _430;
  float _431;
  int _432;
  int _433;
  float _617;
  float _618;
  float _619;
  float _620;
  float _621;
  int _622;
  int _623;
  float _624;
  int _664;
  int _682;
  float _683;
  float _707;
  float _708;
  int _729;
  float _730;
  int _745;
  float _761;
  float _806;
  float _807;
  float _808;
  float _837;
  float _838;
  float _839;
  float _840;
  float _841;
  float _842;
  float _850;
  float _851;
  float _852;
  float _853;
  float _854;
  float _855;
  int _856;
  float _861;
  float _862;
  float _863;
  float _864;
  float _865;
  float _866;
  float _870;
  float _871;
  float _872;
  float _873;
  float _874;
  float _875;
  int _876;
  float _965;
  float _966;
  float _967;
  float _968;
  float _969;
  float _970;
  float _974;
  float _975;
  float _976;
  float _977;
  float _978;
  float _993;
  float _994;
  float _995;
  float _1004;
  float _1018;
  float _1019;
  float _148;
  float _151;
  float _152;
  float _153;
  float _155;
  float _156;
  float _157;
  float _158;
  float _160;
  float _161;
  float _162;
  float _163;
  float _165;
  float _166;
  float _167;
  float _168;
  float _170;
  float _171;
  float _172;
  float _173;
  float _189;
  float _190;
  float _191;
  float _192;
  float _194;
  int _199;
  int _200;
  bool _201;
  float _203;
  float _204;
  float _205;
  float _206;
  bool _209;
  int _211;
  float _212;
  float _214;
  float _217;
  int _223;
  float _250;
  float _252;
  float _260;
  float _262;
  uint _272;
  uint _280;
  uint _288;
  uint _296;
  uint _304;
  uint _312;
  uint _320;
  uint _328;
  uint _336;
  uint _344;
  uint _352;
  uint _360;
  uint _368;
  uint _376;
  uint _384;
  uint _392;
  float _408;
  float _412;
  float _419;
  float _436;
  float _441;
  float _442;
  float _466;
  float _467;
  float _470;
  float _473;
  float _474;
  float _476;
  float _479;
  float _480;
  float _481;
  float _482;
  float _491;
  float _495;
  float _499;
  uint _500;
  float _506;
  float _507;
  float _508;
  float _509;
  float _511;
  float _512;
  float _513;
  float _514;
  float _516;
  float _517;
  float _518;
  float _519;
  float _521;
  float _522;
  float _523;
  float _524;
  float _536;
  float _540;
  float _544;
  float _545;
  float _546;
  float _562;
  float _563;
  float _564;
  float _565;
  float _569;
  float _570;
  float _580;
  float _581;
  float _587;
  float _588;
  float _598;
  float _600;
  float _601;
  float _608;
  uint _630;
  float _635;
  int _636;
  float _638;
  float _639;
  float _641;
  float _643;
  float _644;
  float _647;
  float _648;
  bool _661;
  int _662;
  float _674;
  float _694;
  float _696;
  int _734;
  float _738;
  float _739;
  float _740;
  float _741;
  int _742;
  float _746;
  float _747;
  float _748;
  float _751;
  float _755;
  float _762;
  bool _763;
  bool _765;
  float _767;
  float _771;
  float _772;
  float _773;
  float _774;
  float _775;
  float _776;
  float _777;
  float _779;
  float _784;
  float _787;
  float _789;
  float _791;
  float _792;
  bool _795;
  int _796;
  int _797;
  float _801;
  float _809;
  float _823;
  int _827;
  int _828;
  int _831;
  int _832;
  float _843;
  int _867;
  half _886;
  float _932;
  float _946;
  int _971;
  float _984;
  float _1006;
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
  _40 = _frameNumber.x;
  _42 = ((int)((uint)((uint)(_40)) * (uint)(19))) & 15;
  _46 = _bufferSizeAndInvSize.x;
  _47 = _bufferSizeAndInvSize.y;
  _52 = (uint)((uint)((uint)((uint)(((int)((uint)((uint)(_32)) << 4)) & 4080)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(_42))) % (uint)((uint)((uint)((uint)(_46)) >> 1));
  _53 = (uint)((uint)((uint)((uint)(((uint)((uint)(_32)) >> 4) & 4080)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(_42))) % (uint)((uint)((uint)((uint)(_47)) >> 1));
  _58 = (uint)((uint)(_53)) << 1;
  _65 = _bufferSizeAndInvSize.z;
  _66 = _bufferSizeAndInvSize.w;
  _global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = 0.0h;
  _global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = 0.0h;
  _global_0[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = 0.0h;
  _global_0[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = 0.0h;
  _global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = 0.0h;
  _global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = 0.0h;
  _global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = 0.0h;
  _global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = 0.0h;
  GroupMemoryBarrierWithGroupSync();
  _108 = __3__36__0__0__g_normalDepth.Load(int3(_52, _53, 0));  // [sem: _3__36__0__0__g_normalDepth_load]
  _111 = (uint)((uint)(_108.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _114 = ((float)((uint)((uint)(_108.y & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _115 = _111 & 127;
  _130 = min(1.0f, ((((float)((uint)((uint)(_108.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _131 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_108.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _132 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_108.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _134 = rsqrt(dot(float3(_130, _131, _132), float3(_130, _131, _132)));  // [sem: invLength]
  _135 = _134 * _130;
  _136 = _134 * _131;
  _137 = _134 * _132;
  _140 = ((_65 * 2.0f) * (((float)((uint)((uint)((int)((int)((uint)((uint)(_52)) << 1)) | (int)(_40 & 1))))) + 0.5f)) + -1.0f;
  _143 = 1.0f - ((_66 * 2.0f) * (((float)((uint)((uint)((int)(_58) | (int)(((uint)((uint)(_40)) >> 1) & 1))))) + 0.5f));
  _145 = (_114 == 1.0f);
  if (or((_114 < 1e-07f), _145)) {
    _148 = select(_145, 0.0f, 1.0f);
    _1018 = _148;
    _1019 = _148;
  } else {
    _151 = _nearFarProj.x;
    _152 = max(1e-07f, _114);
    _153 = _151 / _152;
    _155 = _invViewProjRelative[0].x;
    _156 = _invViewProjRelative[1].x;
    _157 = _invViewProjRelative[2].x;
    _158 = _invViewProjRelative[3].x;
    _160 = _invViewProjRelative[0].y;
    _161 = _invViewProjRelative[1].y;
    _162 = _invViewProjRelative[2].y;
    _163 = _invViewProjRelative[3].y;
    _165 = _invViewProjRelative[0].z;
    _166 = _invViewProjRelative[1].z;
    _167 = _invViewProjRelative[2].z;
    _168 = _invViewProjRelative[3].z;
    _170 = _invViewProjRelative[0].w;
    _171 = _invViewProjRelative[1].w;
    _172 = _invViewProjRelative[2].w;
    _173 = _invViewProjRelative[3].w;
    _189 = mad(_168, _152, mad(_163, _143, (_158 * _140))) + _173;
    _190 = (mad(_165, _152, mad(_160, _143, (_155 * _140))) + _170) / _189;
    _191 = (mad(_166, _152, mad(_161, _143, (_156 * _140))) + _171) / _189;
    _192 = (mad(_167, _152, mad(_162, _143, (_157 * _140))) + _172) / _189;
    _194 = rsqrt(dot(float3(_190, _191, _192), float3(_190, _191, _192)));  // [sem: invLength]
    _199 = _frameNumber.x;
    _200 = (int)(_115) + (int)(-51);
    _201 = ((uint)_200 < (uint)17);
    _203 = _bufferSizeAndInvSize.x;
    _204 = _bufferSizeAndInvSize.y;
    _205 = _203 * 0.5f;
    _206 = _204 * 0.5f;
    _209 = (_115 == 65);
    _211 = select(_209, 32, select(and(_201, (_153 < 4.0f)), 8, 4));
    _212 = _bufferSizeAndInvSize.z;
    _214 = _screenPercentage.x;
    _217 = ((_153 * 16.0f) * _212) * _214;
    if (_201) {
      _222 = max(0.05f, _217);
    } else {
      _222 = (_217 * 4.0f);
    }
    _223 = _111 & 126;
    if (or(((_111 & 124) == 64), (_115 == 52))) {
      _231 = max(0.02f, _222);
    } else {
      _231 = _222;
    }
    if (and(or((_115 == 107), or((_115 == 18), or((_223 == 16), or((_223 == 12), or((_115 == 40), ((uint)((int)(_115) + (int)(-19)) < (uint)2)))))), (!_201))) {
      _250 = saturate(_153 * 0.02f) + _136;
      _252 = rsqrt(dot(float3(_135, _250, _137), float3(_135, _250, _137)));  // [sem: invLength]
      _257 = (_252 * _135);
      _258 = (_252 * _250);
      _259 = (_252 * _137);
    } else {
      _257 = _135;
      _258 = _136;
      _259 = _137;
    }
    _260 = (float)((uint)((uint)(_53)));
    _262 = (float)((uint)((uint)(_52)));
    _272 = (uint)((uint)((((int)((uint)((uint)((uint)(_199)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_199)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_199)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_205 * _260) + _262));
    _280 = (uint)((uint)((((int)((uint)((uint)((uint)(_272)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_272)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_272)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_199));
    _288 = (uint)((uint)((((int)((uint)((uint)((uint)(_280)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_280)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_280)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_272));
    _296 = (uint)((uint)((((int)((uint)((uint)((uint)(_288)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_288)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_288)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_280));
    _304 = (uint)((uint)((((int)((uint)((uint)((uint)(_296)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_296)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_296)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_288));
    _312 = (uint)((uint)((((int)((uint)((uint)((uint)(_304)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_304)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_304)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_296));
    _320 = (uint)((uint)((((int)((uint)((uint)((uint)(_312)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_312)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_312)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_304));
    _328 = (uint)((uint)((((int)((uint)((uint)((uint)(_320)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_320)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_320)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_312));
    _336 = (uint)((uint)((((int)((uint)((uint)((uint)(_328)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_328)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_328)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_320));
    _344 = (uint)((uint)((((int)((uint)((uint)((uint)(_336)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_336)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_336)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_328));
    _352 = (uint)((uint)((((int)((uint)((uint)((uint)(_344)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_344)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_344)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_336));
    _360 = (uint)((uint)((((int)((uint)((uint)((uint)(_352)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_352)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_352)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_344));
    _368 = (uint)((uint)((((int)((uint)((uint)((uint)(_360)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_360)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_360)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_352));
    _376 = (uint)((uint)((((int)((uint)((uint)((uint)(_368)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_368)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_368)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_360));
    _384 = (uint)((uint)((((int)((uint)((uint)((uint)(_376)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_376)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_376)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_368));
    _392 = (uint)((uint)((((int)((uint)((uint)((uint)(_384)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_384)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_384)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_376));
    if ((_384 & 16777215) == 0) {
      _405 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_392)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_392)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_392)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_384))));
    } else {
      _405 = _384;
    }
    _408 = select(_209, 0.02f, _231) * select(_201, 1.0f, 1.2307693f);
    _422 = 0.0f;
    _423 = 0.0f;
    _424 = 0.0f;
    _425 = 0.0f;
    _426 = 0.0f;
    _427 = 0.0f;
    _428 = ((int)((uint)((uint)(_405)) * (uint)(48271)));
    _429 = 0.0f;
    _430 = 0.0f;
    _431 = 0.0f;
    _432 = 0;
    _433 = 0;
    while(true) {
      _436 = (float)((uint)((uint)(_199 & 63)));
      _441 = (_436 * 32.665f) + _262;
      _442 = (_436 * 11.815f) + _260;
      _466 = frac((frac(frac(dot(float2(_441, _442), float2(0.06711056f, 0.00583715f))) * 52.982918f) + ((float)((uint)((uint)(_433 & 3))))) * 0.25f) * 6.2831855f;
      _467 = sqrt(frac((frac(frac(dot(float2(((_441 + 17.0f) + (_436 * 5.588238f)), ((_442 + 31.0f) + (_436 * 3.173156f))), float2(0.06711056f, 0.00583715f))) * 52.982918f) + ((float)((uint)((uint)((_433 ^ ((int)((uint)((uint)(_58)) + (uint)((uint)(_52))))) & 3))))) * 0.25f));
      _470 = sqrt(1.0f - (_467 * _467));
      _473 = cos(_466) * _470;
      _474 = sin(_466) * _470;
      _476 = select((_259 >= 0.0f), 1.0f, -1.0f);
      _479 = -0.0f - (1.0f / (_476 + _259));
      _480 = _258 * _479;
      _481 = _480 * _257;
      _482 = _476 * _257;
      _491 = mad(_467, _257, mad(_474, _481, ((((_482 * _257) * _479) + 1.0f) * _473)));
      _495 = mad(_467, _258, mad(_474, (_476 + (_480 * _258)), ((_473 * _476) * _481)));
      _499 = mad(_467, _259, mad(_474, (-0.0f - _258), (-0.0f - (_482 * _473))));
      _500 = (uint)((uint)(_428)) * (uint)(48271);
      _506 = _viewProjRelative[0].x;
      _507 = _viewProjRelative[1].x;
      _508 = _viewProjRelative[2].x;
      _509 = _viewProjRelative[3].x;
      _511 = _viewProjRelative[0].y;
      _512 = _viewProjRelative[1].y;
      _513 = _viewProjRelative[2].y;
      _514 = _viewProjRelative[3].y;
      _516 = _viewProjRelative[0].z;
      _517 = _viewProjRelative[1].z;
      _518 = _viewProjRelative[2].z;
      _519 = _viewProjRelative[3].z;
      _521 = _viewProjRelative[0].w;
      _522 = _viewProjRelative[1].w;
      _523 = _viewProjRelative[2].w;
      _524 = _viewProjRelative[3].w;
      _536 = mad(_518, _192, mad(_513, _191, (_508 * _190))) + _523;
      _540 = mad(_519, _192, mad(_514, _191, (_509 * _190))) + _524;
      _544 = (_491 * _408) + _190;
      _545 = (_495 * _408) + _191;
      _546 = (_499 * _408) + _192;
      _562 = mad(_519, _546, mad(_514, _545, (_509 * _544))) + _524;
      _563 = (mad(_516, _192, mad(_511, _191, (_506 * _190))) + _521) / _540;
      _564 = (mad(_517, _192, mad(_512, _191, (_507 * _190))) + _522) / _540;
      _565 = _536 / _540;
      _569 = ((mad(_516, _546, mad(_511, _545, (_506 * _544))) + _521) / _562) - _563;
      _570 = ((mad(_517, _546, mad(_512, _545, (_507 * _544))) + _522) / _562) - _564;
      _580 = max(0.125f, (1.0f / min(1.0f, (max((abs(_569) * _205), (abs(_570) * _206)) * 0.125f))));
      _581 = _580 * (((mad(_518, _546, mad(_513, _545, (_508 * _544))) + _523) / _562) - _565);
      _587 = _proj[2].z;
      _588 = _proj[3].z;
      _598 = (_569 * 0.0625f) * _580;
      _600 = (_570 * -0.0625f) * _580;
      _601 = _581 * 0.125f;
      _608 = max(((((float)((uint)((uint)(_500 & 16777215)))) * 1.4901161e-08f) + 0.01f), (1.0f / max((abs(_598) * _205), (abs(_600) * _206))));
      _617 = (((_563 * 0.5f) + 0.5f) + (_608 * _598));
      _618 = ((0.5f - (_564 * 0.5f)) + (_608 * _600));
      _619 = ((_608 * _601) + _565);
      _620 = 0.0f;
      _621 = 0.25f;
      _622 = 0;
      _623 = 0;
      _624 = 0.0f;
      while(true) {
        _630 = __3__36__0__0__g_depthStencilHalf.Load(int3(((int)(_617 * _205)), ((int)(_618 * _206)), 0));  // [sem: _3__36__0__0__g_depthStencilHalf_load]
        _635 = ((float)((uint)((uint)(_630.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencilHalf_load_derived]
        _636 = ((uint)((uint)(_630.x)) >> 24) & 127;  // [sem: _3__36__0__0__g_depthStencilHalf_load_derived]
        _638 = select((_622 == 2), 1.2f, _621);
        _639 = _619 - _635;
        _641 = _nearFarProj.x;
        _643 = _641 / max(1e-07f, _635);
        _644 = (_408 * 0.125f) * _638;
        _647 = _643 - (_641 / max(1e-07f, _619));
        _648 = max(abs(_581), (_565 - ((mad(_587, _153, 0.0f) + _536) / (mad(_588, _153, 0.0f) + _540)))) * 0.0425f;
        bool __branch_chain_616;
        if (!(abs(_639 + _648) < _648)) {
          _664 = 0;
          __branch_chain_616 = true;
        } else {
          _661 = (_647 > select((_636 == 5), -0.08f, (-0.0f - max(0.03f, min((_643 * 0.5f), ((_643 * _643) * 0.01f))))));
          _662 = (int)(uint)(_661);
          if (!_661) {
            _664 = _662;
            __branch_chain_616 = true;
          } else {
            _682 = _662;
            _683 = _620;
            __branch_chain_616 = false;
          }
        }
        if (__branch_chain_616) {
          if (and((_620 == 0.0f), (_639 < 0.0f))) {
            _682 = _664;
            _683 = (-0.0f - _647);
          } else {
            if (_620 > 0.0f) {
              _674 = _644 * 1.5f;
              if (or((_620 < _674), (_639 > 0.0f))) {
                _682 = ((int)(uint)((int)((_620 - _674) < 0.0f)));
                _683 = 0.0f;
              } else {
                _682 = _664;
                _683 = _620;
              }
            } else {
              _682 = _664;
              _683 = _620;
            }
          }
        }
        if (!(_682 == 0)) {
          if (!(_636 == 66)) {
            _694 = _terrainNormalParams.z;
            _696 = select((_694 > 0.0f), 0.2f, 0.6f);
            if (or((_636 == 40), or((_636 == 19), (_636 == 107)))) {
              _707 = _696;
              _708 = max(0.1f, (1.0f - (_643 * 0.01f)));
            } else {
              _707 = _696;
              _708 = 1.0f;
            }
          } else {
            _707 = 0.6f;
            _708 = 1.0f;
          }
          _729 = ((int)((int)(uint)((int)((uint)((int)(_636) + (int)(-51)) < (uint)17))) | (int)(_623));
          // RenoDX: >>> [Patch: FoliageAORange] [Version: 1.16.00]
          // Description: Foliage stencil pixels can retain scene AO farther into the mid-distance. The feature-off and non-foliage paths route the exact native distance fade into the otherwise unchanged AO expression.
          float _renodxAODistanceFade = 1.0f - saturate(max((_643 + -100.0f), 0.0f) * 0.05f);
          if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_115 - 12) < 7u)) {
            _renodxAODistanceFade = 1.0f - saturate(max((_643 + -200.0f), 0.0f) * 0.005f);
          }
          _730 = saturate((saturate(1.0f - exp2(log2(_707) * max(_708, (((_644 * 20.0f) * (_renodxAODistanceFade)) / ((_643 * 0.2f) + 1.0f))))) * (1.0f - _624)) + _624);
          // RenoDX: <<< [Patch: FoliageAORange]
        } else {
          _729 = _623;
          _730 = _624;  // [sem: expr_sat]
        }
        [branch]
        if (!(_730 > 0.75f)) {
          _734 = (int)(uint)((int)(_729 != 0));
          _738 = (_638 * _598) + _617;
          _739 = (_638 * _600) + _618;
          _740 = (_638 * _601) + _619;
          _741 = _638 * 1.1f;
          _742 = (int)(_622) + (int)(1);
          if ((uint)_742 < (uint)8) {
            _617 = _738;
            _618 = _739;
            _619 = _740;
            _620 = _683;
            _621 = _741;
            _622 = _742;
            _623 = _734;
            _624 = _730;
            continue;
          } else {
            _745 = 0;
          }
        } else {
          _745 = _636;
        }
        break;
        break;
      }
      _746 = _491 + _425;
      _747 = _495 + _426;
      _748 = _499 + _427;
      _751 = saturate(saturate(_730 * 1.1f));  // [sem: expr_sat]
      _755 = select(((uint)((int)(_745) + (int)(-97)) < (uint)2), (_751 * 0.33f), _751);
      if (_115 == 15) {
        _761 = saturate(_755 * 2.0f);  // [sem: expr_sat]
      } else {
        _761 = _755;  // [sem: expr_sat]
      }
      _762 = 1.0f - _761;
      _763 = ((uint)_200 > (uint)16);
      _765 = ((uint)((int)(_745) + (int)(-51)) < (uint)17);
      _767 = select(and(_763, _765), 0.3f, _762);
      _771 = (_767 * _491) + _422;
      _772 = (_767 * _495) + _423;
      _773 = (_767 * _499) + _424;
      _774 = _429 + 1.0f;
      _775 = _491 - (_194 * _190);
      _776 = _495 - (_194 * _191);
      _777 = _499 - (_194 * _192);
      _779 = rsqrt(dot(float3(_775, _776, _777), float3(_775, _776, _777)));  // [sem: invLength]
      _784 = saturate(dot(float3(_257, _258, _259), float3((_779 * _775), (_779 * _776), (_779 * _777))));  // [sem: expr_sat]
      _787 = 1.0f - ((_784 * _784) * 0.35999995f);
      _789 = 0.20371833f / (_787 * _787);
      _791 = (_789 * _762) + _430;
      _792 = _789 + _431;
      _795 = or((((int)(_729) | (int)(_432)) != 0), _765);
      _796 = (int)(uint)(_795);
      _797 = (int)(_433) + (int)(1);
      if ((uint)_797 < (uint)_211) {
        _422 = _771;
        _423 = _772;
        _424 = _773;
        _425 = _746;
        _426 = _747;
        _427 = _748;
        _428 = _500;
        _429 = _774;
        _430 = _791;
        _431 = _792;
        _432 = _796;
        _433 = _797;
        continue;
      }
      break;
      break;
    }
    _412 = saturate(_791 / max(1e-06f, _792));  // [sem: expr_sat]
    _419 = sqrt(((_747 * _747) + (_746 * _746)) + (_748 * _748)) * _774;
    if (!(_419 == 0.0f)) {
      _801 = ((float)((uint)((uint)(_211)))) / _419;
      _806 = (_801 * _771);
      _807 = (_801 * _772);
      _808 = (_801 * _773);
    } else {
      _806 = _771;
      _807 = _772;
      _808 = _773;
    }
    _809 = select(_795, 1.0f, 0.0f);
    _global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(select(_795, (-0.0f - _153), _153)));
    _global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_806));
    _global_0[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_807));
    _global_0[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_808));
    _global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_257));
    _global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_258));
    _global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_259));
    _global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_412));
    GroupMemoryBarrierWithGroupSync();
    if (_763) {
      _823 = 1.0f / ((_153 * 0.05f) + 1.0f);
      _827 = max((int)(0), (int)(((int)((uint)(SV_GroupThreadID.x) + (uint)(-2)))));
      _828 = max((int)(0), (int)(((int)((uint)(SV_GroupThreadID.y) + (uint)(-2)))));
      _831 = min((int)(15), (int)(((int)((uint)(SV_GroupThreadID.x) + (uint)(2)))));
      _832 = min((int)(15), (int)(((int)((uint)(SV_GroupThreadID.y) + (uint)(2)))));
      if (!((int)_828 > (int)_832)) {
        _850 = _412;
        _851 = _806;
        _852 = _807;
        _853 = _808;
        _854 = _809;
        _855 = 1.0f;
        _856 = _828;
        while(true) {
          _861 = _850;
          _862 = _851;
          _863 = _852;
          _864 = _853;
          _865 = _854;
          _866 = _855;
          if (!((int)_827 > (int)_831)) {
            _870 = _850;
            _871 = _851;
            _872 = _852;
            _873 = _853;
            _874 = _854;
            _875 = _855;
            _876 = _827;
            while(true) {
              _965 = _870;
              _966 = _871;
              _967 = _872;
              _968 = _873;
              _969 = _874;
              _970 = _875;
              if (and((_856 != (int)(SV_GroupThreadID.y)), (_876 != (int)(SV_GroupThreadID.x)))) {
                _886 = _global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_876)) + (uint)((uint)((uint)(_856)) * (uint)(16))) * (uint)(4))))), 1023u)];
                _932 = abs(_153 - float(abs(_886)));
                _946 = exp2((_823 * 32.0f) * log2(saturate(dot(float3(_257, _258, _259), float3(float(_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_876)) + (uint)((uint)((uint)(_856)) * (uint)(16))) * (uint)(4))))), 1023u)]), float(_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_876)) + (uint)((uint)((uint)(_856)) * (uint)(16))) * (uint)(4))))), 1023u)]), float(_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_876)) + (uint)((uint)((uint)(_856)) * (uint)(16))) * (uint)(4))))), 1023u)])))))) * exp2((_932 * _932) * select(_209, -1.442695e+06f, (_823 * -288.539f)));
                _965 = ((_946 * float(_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_876)) + (uint)((uint)((uint)(_856)) * (uint)(16))) * (uint)(4))))), 1023u)])) + _870);
                _966 = ((_946 * float(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_876)) + (uint)((uint)((uint)(_856)) * (uint)(16))) * (uint)(4))))), 1023u)])) + _871);
                _967 = ((_946 * float(_global_0[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_876)) + (uint)((uint)((uint)(_856)) * (uint)(16))) * (uint)(4))))), 1023u)])) + _872);
                _968 = ((_946 * float(_global_0[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_876)) + (uint)((uint)((uint)(_856)) * (uint)(16))) * (uint)(4))))), 1023u)])) + _873);
                _969 = ((_946 * ((float)((bool)(_886 < 0.0h)))) + _874);
                _970 = (_946 + _875);
              } else {
                _965 = _870;
                _966 = _871;
                _967 = _872;
                _968 = _873;
                _969 = _874;
                _970 = _875;
              }
              _971 = (int)(_876) + (int)(1);
              if ((int)_876 < (int)_831) {
                _870 = _965;
                _871 = _966;
                _872 = _967;
                _873 = _968;
                _874 = _969;
                _875 = _970;
                _876 = _971;
                continue;
              }
              _861 = _965;
              _862 = _966;
              _863 = _967;
              _864 = _968;
              _865 = _969;
              _866 = _970;
              break;
            }
          } else {
            _861 = _850;
            _862 = _851;
            _863 = _852;
            _864 = _853;
            _865 = _854;
            _866 = _855;
          }
          _867 = (int)(_856) + (int)(1);
          if ((int)_856 < (int)_832) {
            _850 = _861;
            _851 = _862;
            _852 = _863;
            _853 = _864;
            _854 = _865;
            _855 = _866;
            _856 = _867;
            continue;
          }
          _837 = _861;
          _838 = _862;
          _839 = _863;
          _840 = _864;
          _841 = _865;
          _842 = _866;
          break;
        }
      } else {
        _837 = _412;
        _838 = _806;
        _839 = _807;
        _840 = _808;
        _841 = _809;
        _842 = 1.0f;
      }
      _843 = 1.0f / _842;
      _974 = (_843 * _837);
      _975 = (_843 * _838);
      _976 = (_843 * _839);
      _977 = (_843 * _840);
      _978 = (_843 * _841);
    } else {
      _974 = _412;
      _975 = _806;
      _976 = _807;
      _977 = _808;
      _978 = _809;
    }
    _984 = sqrt(((_976 * _976) + (_975 * _975)) + (_977 * _977));
    if (!(_984 == 0.0f)) {
      _993 = (_975 / _984);
      _994 = (_976 / _984);
      _995 = (_977 / _984);
    } else {
      _993 = _257;
      _994 = _258;
      _995 = _259;
    }
    if (!_201) {
      _1004 = (1.0f - (saturate(1.0f - _978) * saturate(1.0f - _974)));
    } else {
      _1004 = 1.0f;
    }
    _1006 = _shadowAOParams.w;
    __3__38__0__1__g_bentConeResultUAV[int2(_52, _53)] = float4(((_993 * 0.5f) + 0.5f), ((_994 * 0.5f) + 0.5f), ((_995 * 0.5f) + 0.5f), saturate(1.0f - _984));
    _1018 = ((_1006 + _1004) - (_1006 * _1004));
    // RenoDX: >>> [Patch: FoliageAOBentConeVisibility] [Version: 1.16.00]
    // Description: After the AO solve, the native code softens bent-cone visibility toward white by blending with the global AO strength parameter, which washes out the contact occlusion that foliage relies on. When the foliage AO feature is enabled, this block blends foliage stencil pixels (stencil ids 12-18) back toward the unsoftened bent-cone visibility so downstream diffuse lighting receives stronger leaf and grass occlusion. The blend weight is the feature strength, so at strength 0 the value is the native softened result and non-foliage stencil ids are never touched.
    if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_115 - 12) < 7u)) {
      _1018 = lerp(_1018, _1004, FOLIAGE_AO_STRENGTH);
    }
    // RenoDX: <<< [Patch: FoliageAOBentConeVisibility]
    _1019 = _974;
  }
  __3__38__0__1__g_sceneAOResultUAV[int2(_52, _53)] = float2(_1018, _1019);
}
