// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<uint> __3__36__0__0__g_depthStencilHalf : register(t140, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepth : register(t82, space36);

RWTexture2D<float2> __3__38__0__1__g_sceneAOResultUAV : register(u38, space38);

RWTexture2D<float4> __3__38__0__1__g_bentConeResultUAV : register(u39, space38);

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

cbuffer __3__35__0__0__TileConstantBuffer : register(b35, space35) {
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
  int _28;
  int _32;
  int _42;
  uint _52;
  uint _53;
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
  float _249;
  float _258;
  float _284;
  float _285;
  float _286;
  int _430;
  float _451;
  float _452;
  float _453;
  float _454;
  float _455;
  float _456;
  int _457;
  float _458;
  float _459;
  float _460;
  int _461;
  int _462;
  float _628;
  float _629;
  float _630;
  float _631;
  float _632;
  int _633;
  int _634;
  float _635;
  int _675;
  int _693;
  float _694;
  float _718;
  float _719;
  int _740;
  float _741;
  int _756;
  float _772;
  float _817;
  float _818;
  float _819;
  float _848;
  float _849;
  float _850;
  float _851;
  float _852;
  float _853;
  float _861;
  float _862;
  float _863;
  float _864;
  float _865;
  float _866;
  int _867;
  float _872;
  float _873;
  float _874;
  float _875;
  float _876;
  float _877;
  float _881;
  float _882;
  float _883;
  float _884;
  float _885;
  float _886;
  int _887;
  float _976;
  float _977;
  float _978;
  float _979;
  float _980;
  float _981;
  float _985;
  float _986;
  float _987;
  float _988;
  float _989;
  float _1004;
  float _1005;
  float _1006;
  float _1015;
  float _1029;
  float _1030;
  float _148;
  float _152;
  float _153;
  float _189;
  float _190;
  float _191;
  float _192;
  float _194;
  int _200;
  bool _201;
  float _205;
  float _206;
  float _207;
  float _208;
  float _209;
  float _220;
  float _221;
  float _226;
  bool _232;
  bool _233;
  int _235;
  float _244;
  int _250;
  float _277;
  float _279;
  uint _297;
  uint _305;
  uint _313;
  uint _321;
  uint _329;
  uint _337;
  uint _345;
  uint _353;
  uint _361;
  uint _369;
  uint _377;
  uint _385;
  uint _393;
  uint _401;
  uint _409;
  uint _417;
  uint _431;
  float _437;
  float _441;
  float _448;
  int _465;
  float _477;
  float _478;
  float _481;
  float _484;
  float _485;
  float _487;
  float _490;
  float _491;
  float _492;
  float _493;
  float _502;
  float _506;
  float _510;
  uint _511;
  float _547;
  float _551;
  float _555;
  float _556;
  float _557;
  float _573;
  float _574;
  float _575;
  float _576;
  float _580;
  float _581;
  float _591;
  float _592;
  float _609;
  float _611;
  float _612;
  float _619;
  uint _641;
  float _646;
  int _647;
  float _649;
  float _650;
  float _654;
  float _655;
  float _658;
  float _659;
  bool _672;
  int _673;
  float _685;
  float _707;
  int _745;
  float _749;
  float _750;
  float _751;
  float _752;
  int _753;
  float _757;
  float _758;
  float _759;
  float _762;
  float _766;
  float _773;
  bool _774;
  bool _776;
  float _778;
  float _782;
  float _783;
  float _784;
  float _785;
  float _786;
  float _787;
  float _788;
  float _790;
  float _795;
  float _798;
  float _800;
  float _802;
  float _803;
  bool _806;
  int _807;
  int _808;
  float _812;
  float _820;
  float _834;
  int _838;
  int _839;
  int _842;
  int _843;
  float _854;
  int _878;
  half _897;
  float _943;
  float _957;
  int _982;
  float _995;
  int __loop_jump_target = -1;
  int _8[4];
  _18 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 3))]);
  _8[0] = _18.x;
  _8[1] = _18.y;
  _8[2] = _18.z;
  _8[3] = _18.w;
  _28 = _8[(((uint)(SV_GroupID.x) >> 1) & 3)];
  _32 = select((((int)(SV_GroupID.x) & 1) == 0), _28, ((uint)((uint)(_28)) >> 16));
  _42 = ((int)((uint)((uint)(_frameNumber.x)) * (uint)(19))) & 15;
  _52 = (uint)((uint)((uint)((uint)(((int)((uint)((uint)(_32)) << 4)) & 4080)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(_42))) % (uint)((uint)((uint)((uint)(_bufferSizeAndInvSize.x)) >> 1));
  _53 = (uint)((uint)((uint)((uint)(((uint)((uint)(_32)) >> 4) & 4080)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(_42))) % (uint)((uint)((uint)((uint)(_bufferSizeAndInvSize.y)) >> 1));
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
  _140 = ((_bufferSizeAndInvSize.z * 2.0f) * (((float)((uint)((uint)((int)((int)((uint)((uint)(_52)) << 1)) | (int)(_frameNumber.x & 1))))) + 0.5f)) + -1.0f;
  _143 = 1.0f - ((_bufferSizeAndInvSize.w * 2.0f) * (((float)((uint)((uint)((int)((int)((uint)((uint)(_53)) << 1)) | (int)(((uint)((uint)(_frameNumber.x)) >> 1) & 1))))) + 0.5f));
  _145 = (_114 == 1.0f);
  if ((_114 < 1e-07f) || _145) {
    _148 = select(_145, 0.0f, 1.0f);
    _1029 = _148;
    _1030 = _148;
  } else {
    _152 = max(1e-07f, _114);
    _153 = _nearFarProj.x / _152;
    _189 = mad((_invViewProjRelative[3].z), _152, mad((_invViewProjRelative[3].y), _143, ((_invViewProjRelative[3].x) * _140))) + (_invViewProjRelative[3].w);
    _190 = (mad((_invViewProjRelative[0].z), _152, mad((_invViewProjRelative[0].y), _143, ((_invViewProjRelative[0].x) * _140))) + (_invViewProjRelative[0].w)) / _189;
    _191 = (mad((_invViewProjRelative[1].z), _152, mad((_invViewProjRelative[1].y), _143, ((_invViewProjRelative[1].x) * _140))) + (_invViewProjRelative[1].w)) / _189;
    _192 = (mad((_invViewProjRelative[2].z), _152, mad((_invViewProjRelative[2].y), _143, ((_invViewProjRelative[2].x) * _140))) + (_invViewProjRelative[2].w)) / _189;
    _194 = rsqrt(dot(float3(_190, _191, _192), float3(_190, _191, _192)));  // [sem: invLength]
    _200 = (int)(_115) + (int)(-52);
    _201 = ((uint)_200 < (uint)16);
    _205 = _bufferSizeAndInvSize.x * 0.5f;
    _206 = _bufferSizeAndInvSize.y * 0.5f;
    _207 = (float)((uint)((uint)(_52)));
    _208 = (float)((uint)((uint)(_53)));
    _209 = (float)((uint)((uint)(_frameNumber.x)));
    _220 = (frac(((_209 * 92.0f) + _207) * 0.0078125f) * 128.0f) + -64.34062f;
    _221 = (frac(((_209 * 71.0f) + _208) * 0.0078125f) * 128.0f) + -72.46562f;
    _226 = frac(dot(float3((_220 * _220), (_221 * _221), (_221 * _220)), float3(20.390625f, 60.703125f, 2.4281209f)));
    _232 = _201 && (_153 < 4.0f);
    _233 = (_115 == 65);
    _235 = select(_233, 32, select(_232, 8, 4));
    _244 = ((_153 * 16.0f) * _bufferSizeAndInvSize.z) * _screenPercentage.x;
    if (_201) {
      _249 = max(0.05f, _244);
    } else {
      _249 = (_244 * 4.0f);
    }
    _250 = _111 & 126;
    if (((_111 & 124) == 64) || (_115 == 53)) {
      _258 = max(0.02f, _249);
    } else {
      _258 = _249;
    }
    if (((_115 == 107) || ((_115 == 18) || ((_250 == 16) || ((_250 == 12) || ((_115 == 40) || ((uint)((int)(_115) + (int)(-19)) < (uint)2)))))) && (!_201)) {
      _277 = saturate(_153 * 0.02f) + _136;
      _279 = rsqrt(dot(float3(_135, _277, _137), float3(_135, _277, _137)));  // [sem: invLength]
      _284 = (_279 * _135);
      _285 = (_279 * _277);
      _286 = (_279 * _137);
    } else {
      _284 = _135;
      _285 = _136;
      _286 = _137;
    }
    _297 = (uint)((uint)((((int)((uint)((uint)((uint)(_frameNumber.x)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_frameNumber.x)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_205 * _208) + _207));
    _305 = (uint)((uint)((((int)((uint)((uint)((uint)(_297)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_297)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_297)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
    _313 = (uint)((uint)((((int)((uint)((uint)((uint)(_305)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_305)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_305)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_297));
    _321 = (uint)((uint)((((int)((uint)((uint)((uint)(_313)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_313)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_313)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_305));
    _329 = (uint)((uint)((((int)((uint)((uint)((uint)(_321)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_321)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_321)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_313));
    _337 = (uint)((uint)((((int)((uint)((uint)((uint)(_329)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_329)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_329)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_321));
    _345 = (uint)((uint)((((int)((uint)((uint)((uint)(_337)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_337)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_337)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_329));
    _353 = (uint)((uint)((((int)((uint)((uint)((uint)(_345)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_345)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_345)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_337));
    _361 = (uint)((uint)((((int)((uint)((uint)((uint)(_353)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_353)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_353)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_345));
    _369 = (uint)((uint)((((int)((uint)((uint)((uint)(_361)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_361)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_361)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_353));
    _377 = (uint)((uint)((((int)((uint)((uint)((uint)(_369)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_369)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_369)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_361));
    _385 = (uint)((uint)((((int)((uint)((uint)((uint)(_377)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_377)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_377)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_369));
    _393 = (uint)((uint)((((int)((uint)((uint)((uint)(_385)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_385)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_385)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_377));
    _401 = (uint)((uint)((((int)((uint)((uint)((uint)(_393)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_393)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_393)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_385));
    _409 = (uint)((uint)((((int)((uint)((uint)((uint)(_401)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_401)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_401)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_393));
    _417 = (uint)((uint)((((int)((uint)((uint)((uint)(_409)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_409)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_409)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_401));
    if ((_409 & 16777215) == 0) {
      _430 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_417)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_417)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_417)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_409))));
    } else {
      _430 = _409;
    }
    _431 = (uint)((uint)(_430)) * (uint)(48271);
    _437 = select(_233, 0.02f, _258) * select(_201, 1.0f, 1.2307693f);
    _451 = 0.0f;
    _452 = 0.0f;
    _453 = 0.0f;
    _454 = 0.0f;
    _455 = 0.0f;
    _456 = 0.0f;
    _457 = _431;
    _458 = 0.0f;
    _459 = 0.0f;
    _460 = 0.0f;
    _461 = 0;
    _462 = 0;
    while(true) {
      _465 = ((int)((uint)((uint)((uint)(_462)) * (uint)((uint)((int)max((uint)(1), (uint)(select(_233, 0, select(_232, 3, 7))))))) + (uint)((uint)(((float)((uint)((uint)(_431 & 16777215)))) * 1.5258193e-05f)))) & 31;
      _477 = frac((((float)((uint)((uint)(_465)))) * 0.03125f) + (((float)((uint)((uint)(((int)((uint)(_226 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f)) * 6.2831855f;
      _478 = sqrt(((float)((uint)((uint)(reversebits(_465) ^ ((int)((uint)(_226 * 2.8747837e+08f))))))) * 2.3283064e-10f);
      _481 = sqrt(1.0f - (_478 * _478));
      _484 = cos(_477) * _481;
      _485 = sin(_477) * _481;
      _487 = select((_286 >= 0.0f), 1.0f, -1.0f);
      _490 = -0.0f - (1.0f / (_487 + _286));
      _491 = _285 * _490;
      _492 = _491 * _284;
      _493 = _487 * _284;
      _502 = mad(_478, _284, mad(_485, _492, ((((_493 * _284) * _490) + 1.0f) * _484)));
      _506 = mad(_478, _285, mad(_485, (_487 + (_491 * _285)), ((_484 * _487) * _492)));
      _510 = mad(_478, _286, mad(_485, (-0.0f - _285), (-0.0f - (_493 * _484))));
      _511 = (uint)((uint)(_457)) * (uint)(48271);
      _547 = mad((_viewProjRelative[2].z), _192, mad((_viewProjRelative[2].y), _191, ((_viewProjRelative[2].x) * _190))) + (_viewProjRelative[2].w);
      _551 = mad((_viewProjRelative[3].z), _192, mad((_viewProjRelative[3].y), _191, ((_viewProjRelative[3].x) * _190))) + (_viewProjRelative[3].w);
      _555 = (_502 * _437) + _190;
      _556 = (_506 * _437) + _191;
      _557 = (_510 * _437) + _192;
      _573 = mad((_viewProjRelative[3].z), _557, mad((_viewProjRelative[3].y), _556, ((_viewProjRelative[3].x) * _555))) + (_viewProjRelative[3].w);
      _574 = (mad((_viewProjRelative[0].z), _192, mad((_viewProjRelative[0].y), _191, ((_viewProjRelative[0].x) * _190))) + (_viewProjRelative[0].w)) / _551;
      _575 = (mad((_viewProjRelative[1].z), _192, mad((_viewProjRelative[1].y), _191, ((_viewProjRelative[1].x) * _190))) + (_viewProjRelative[1].w)) / _551;
      _576 = _547 / _551;
      _580 = ((mad((_viewProjRelative[0].z), _557, mad((_viewProjRelative[0].y), _556, ((_viewProjRelative[0].x) * _555))) + (_viewProjRelative[0].w)) / _573) - _574;
      _581 = ((mad((_viewProjRelative[1].z), _557, mad((_viewProjRelative[1].y), _556, ((_viewProjRelative[1].x) * _555))) + (_viewProjRelative[1].w)) / _573) - _575;
      _591 = max(0.125f, (1.0f / min(1.0f, (max((abs(_580) * _205), (abs(_581) * _206)) * 0.125f))));
      _592 = _591 * (((mad((_viewProjRelative[2].z), _557, mad((_viewProjRelative[2].y), _556, ((_viewProjRelative[2].x) * _555))) + (_viewProjRelative[2].w)) / _573) - _576);
      _609 = (_580 * 0.0625f) * _591;
      _611 = (_581 * -0.0625f) * _591;
      _612 = _592 * 0.125f;
      _619 = max(((((float)((uint)((uint)(_511 & 16777215)))) * 1.4901161e-08f) + 0.01f), (1.0f / max((abs(_609) * _205), (abs(_611) * _206))));
      _628 = (((_574 * 0.5f) + 0.5f) + (_619 * _609));
      _629 = ((0.5f - (_575 * 0.5f)) + (_619 * _611));
      _630 = ((_619 * _612) + _576);
      _631 = 0.0f;
      _632 = 0.25f;
      _633 = 0;
      _634 = 0;
      _635 = 0.0f;
      while(true) {
        _641 = __3__36__0__0__g_depthStencilHalf.Load(int3(((int)(_628 * _205)), ((int)(_629 * _206)), 0));  // [sem: _3__36__0__0__g_depthStencilHalf_load]
        _646 = ((float)((uint)((uint)(_641.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencilHalf_load_derived]
        _647 = ((uint)((uint)(_641.x)) >> 24) & 127;  // [sem: _3__36__0__0__g_depthStencilHalf_load_derived]
        _649 = select((_633 == 2), 1.2f, _632);
        _650 = _630 - _646;
        _654 = _nearFarProj.x / max(1e-07f, _646);
        _655 = (_437 * 0.125f) * _649;
        _658 = _654 - (_nearFarProj.x / max(1e-07f, _630));
        _659 = max(abs(_592), (_576 - ((mad((_proj[2].z), _153, 0.0f) + _547) / (mad((_proj[3].z), _153, 0.0f) + _551)))) * 0.0425f;
        bool __branch_chain_627;
        if (!(abs(_650 + _659) < _659)) {
          _675 = 0;
          __branch_chain_627 = true;
        } else {
          _672 = (_658 > select((_647 == 5), -0.08f, (-0.0f - max(0.03f, min((_654 * 0.5f), ((_654 * _654) * 0.01f))))));
          _673 = (int)(uint)(_672);
          if (!_672) {
            _675 = _673;
            __branch_chain_627 = true;
          } else {
            _693 = _673;
            _694 = _631;
            __branch_chain_627 = false;
          }
        }
        if (__branch_chain_627) {
          if ((_631 == 0.0f) && (_650 < 0.0f)) {
            _693 = _675;
            _694 = (-0.0f - _658);
          } else {
            if (_631 > 0.0f) {
              _685 = _655 * 1.5f;
              if ((_631 < _685) || (_650 > 0.0f)) {
                _693 = ((int)(uint)((int)((_631 - _685) < 0.0f)));
                _694 = 0.0f;
              } else {
                _693 = _675;
                _694 = _631;
              }
            } else {
              _693 = _675;
              _694 = _631;
            }
          }
        }
        if (!(_693 == 0)) {
          if (!(_647 == 66)) {
            _707 = select((_terrainNormalParams.z > 0.0f), 0.2f, 0.6f);
            if ((_647 == 40) || ((_647 == 19) || (_647 == 107))) {
              _718 = _707;
              _719 = max(0.1f, (1.0f - (_654 * 0.01f)));
            } else {
              _718 = _707;
              _719 = 1.0f;
            }
          } else {
            _718 = 0.6f;
            _719 = 1.0f;
          }
          _740 = ((int)((int)(uint)((int)((uint)((int)(_647) + (int)(-52)) < (uint)16))) | (int)(_634));
          // [sem: expr_sat]
          // RenoDX: >>> [Patch: FoliageAORange] [Version: 1.16.00]
          // Description: Foliage stencil pixels can retain scene AO farther into the mid-distance. The feature-off and non-foliage paths route the exact native distance fade into the otherwise unchanged AO expression.
          float _renodxAODistanceFade = 1.0f - saturate(max((_654 + -100.0f), 0.0f) * 0.05f);
          if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_115 - 12) < 7u)) {
            _renodxAODistanceFade = 1.0f - saturate(max((_654 + -200.0f), 0.0f) * 0.005f);
          }
          _741 = saturate((saturate(1.0f - exp2(log2(_718) * max(_719, (((_655 * 20.0f) * (_renodxAODistanceFade)) / ((_654 * 0.2f) + 1.0f))))) * (1.0f - _635)) + _635);
          // RenoDX: <<< [Patch: FoliageAORange]
        } else {
          _740 = _634;
          _741 = _635;  // [sem: expr_sat]
        }
        [branch]
        if (!(_741 > 0.75f)) {
          _745 = (int)(uint)((int)(_740 != 0));
          _749 = (_649 * _609) + _628;
          _750 = (_649 * _611) + _629;
          _751 = (_649 * _612) + _630;
          _752 = _649 * 1.1f;
          _753 = (int)(_633) + (int)(1);
          if ((uint)_753 < (uint)8) {
            _628 = _749;
            _629 = _750;
            _630 = _751;
            _631 = _694;
            _632 = _752;
            _633 = _753;
            _634 = _745;
            _635 = _741;
            continue;
          } else {
            _756 = 0;
          }
        } else {
          _756 = _647;
        }
        _757 = _502 + _454;
        _758 = _506 + _455;
        _759 = _510 + _456;
        _762 = saturate(saturate(_741 * 1.1f));  // [sem: expr_sat]
        _766 = select(((uint)((int)(_756) + (int)(-97)) < (uint)2), (_762 * 0.33f), _762);
        if (_115 == 15) {
          _772 = saturate(_766 * 2.0f);  // [sem: expr_sat]
        } else {
          _772 = _766;  // [sem: expr_sat]
        }
        _773 = 1.0f - _772;
        _774 = ((uint)_200 > (uint)15);
        _776 = ((uint)((int)(_756) + (int)(-52)) < (uint)16);
        _778 = select((_774 && _776), 0.3f, _773);
        _782 = (_778 * _502) + _451;
        _783 = (_778 * _506) + _452;
        _784 = (_778 * _510) + _453;
        _785 = _458 + 1.0f;
        _786 = _502 - (_194 * _190);
        _787 = _506 - (_194 * _191);
        _788 = _510 - (_194 * _192);
        _790 = rsqrt(dot(float3(_786, _787, _788), float3(_786, _787, _788)));  // [sem: invLength]
        _795 = saturate(dot(float3(_284, _285, _286), float3((_790 * _786), (_790 * _787), (_790 * _788))));  // [sem: expr_sat]
        _798 = 1.0f - ((_795 * _795) * 0.35999995f);
        _800 = 0.20371833f / (_798 * _798);
        _802 = (_800 * _773) + _459;
        _803 = _800 + _460;
        _806 = (((int)(_740) | (int)(_461)) != 0) || _776;
        _807 = (int)(uint)(_806);
        _808 = (int)(_462) + (int)(1);
        if ((uint)_808 < (uint)_235) {
          _451 = _782;
          _452 = _783;
          _453 = _784;
          _454 = _757;
          _455 = _758;
          _456 = _759;
          _457 = _511;
          _458 = _785;
          _459 = _802;
          _460 = _803;
          _461 = _807;
          _462 = _808;
          __loop_jump_target = 450;
          break;
        }
        while(true) {
          _441 = saturate(_802 / max(1e-06f, _803));  // [sem: expr_sat]
          _448 = sqrt(((_758 * _758) + (_757 * _757)) + (_759 * _759)) * _785;
          if (!(_448 == 0.0f)) {
            _812 = ((float)((uint)((uint)(_235)))) / _448;
            _817 = (_812 * _782);
            _818 = (_812 * _783);
            _819 = (_812 * _784);
          } else {
            _817 = _782;
            _818 = _783;
            _819 = _784;
          }
          _820 = select(_806, 1.0f, 0.0f);
          _global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(select(_806, (-0.0f - _153), _153)));
          _global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_817));
          _global_0[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_818));
          _global_0[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_819));
          _global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_284));
          _global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_285));
          _global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_286));
          _global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_441));
          GroupMemoryBarrierWithGroupSync();
          if (_774) {
            _834 = 1.0f / ((_153 * 0.05f) + 1.0f);
            _838 = max((int)(0), (int)(((int)((uint)(SV_GroupThreadID.x) + (uint)(-2)))));
            _839 = max((int)(0), (int)(((int)((uint)(SV_GroupThreadID.y) + (uint)(-2)))));
            _842 = min((int)(15), (int)(((int)((uint)(SV_GroupThreadID.x) + (uint)(2)))));
            _843 = min((int)(15), (int)(((int)((uint)(SV_GroupThreadID.y) + (uint)(2)))));
            if (!((int)_839 > (int)_843)) {
              _861 = _441;
              _862 = _817;
              _863 = _818;
              _864 = _819;
              _865 = _820;
              _866 = 1.0f;
              _867 = _839;
              while(true) {
                _872 = _861;
                _873 = _862;
                _874 = _863;
                _875 = _864;
                _876 = _865;
                _877 = _866;
                if (!((int)_838 > (int)_842)) {
                  _881 = _861;
                  _882 = _862;
                  _883 = _863;
                  _884 = _864;
                  _885 = _865;
                  _886 = _866;
                  _887 = _838;
                  while(true) {
                    _976 = _881;
                    _977 = _882;
                    _978 = _883;
                    _979 = _884;
                    _980 = _885;
                    _981 = _886;
                    if ((_867 != (int)(SV_GroupThreadID.y)) && (_887 != (int)(SV_GroupThreadID.x))) {
                      _897 = _global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_887)) + (uint)((uint)((uint)(_867)) * (uint)(16))) * (uint)(4))))), 1023u)];
                      _943 = abs(_153 - float(abs(_897)));
                      _957 = exp2((_834 * 32.0f) * log2(saturate(dot(float3(_284, _285, _286), float3(float(_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_887)) + (uint)((uint)((uint)(_867)) * (uint)(16))) * (uint)(4))))), 1023u)]), float(_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_887)) + (uint)((uint)((uint)(_867)) * (uint)(16))) * (uint)(4))))), 1023u)]), float(_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_887)) + (uint)((uint)((uint)(_867)) * (uint)(16))) * (uint)(4))))), 1023u)])))))) * exp2((_943 * _943) * select(_233, -1.442695e+06f, (_834 * -288.539f)));
                      _976 = ((_957 * float(_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_887)) + (uint)((uint)((uint)(_867)) * (uint)(16))) * (uint)(4))))), 1023u)])) + _881);
                      _977 = ((_957 * float(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_887)) + (uint)((uint)((uint)(_867)) * (uint)(16))) * (uint)(4))))), 1023u)])) + _882);
                      _978 = ((_957 * float(_global_0[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_887)) + (uint)((uint)((uint)(_867)) * (uint)(16))) * (uint)(4))))), 1023u)])) + _883);
                      _979 = ((_957 * float(_global_0[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_887)) + (uint)((uint)((uint)(_867)) * (uint)(16))) * (uint)(4))))), 1023u)])) + _884);
                      _980 = ((_957 * ((float)((bool)(_897 < 0.0h)))) + _885);
                      _981 = (_957 + _886);
                    } else {
                      _976 = _881;
                      _977 = _882;
                      _978 = _883;
                      _979 = _884;
                      _980 = _885;
                      _981 = _886;
                    }
                    _982 = (int)(_887) + (int)(1);
                    if ((int)_887 < (int)_842) {
                      _881 = _976;
                      _882 = _977;
                      _883 = _978;
                      _884 = _979;
                      _885 = _980;
                      _886 = _981;
                      _887 = _982;
                      continue;
                    }
                    while(true) {
                      _872 = _976;
                      _873 = _977;
                      _874 = _978;
                      _875 = _979;
                      _876 = _980;
                      _877 = _981;
                      break;
                    }
                    break;
                  }
                } else {
                  _872 = _861;
                  _873 = _862;
                  _874 = _863;
                  _875 = _864;
                  _876 = _865;
                  _877 = _866;
                }
                _878 = (int)(_867) + (int)(1);
                if ((int)_867 < (int)_843) {
                  _861 = _872;
                  _862 = _873;
                  _863 = _874;
                  _864 = _875;
                  _865 = _876;
                  _866 = _877;
                  _867 = _878;
                  continue;
                }
                while(true) {
                  _848 = _872;
                  _849 = _873;
                  _850 = _874;
                  _851 = _875;
                  _852 = _876;
                  _853 = _877;
                  break;
                }
                break;
              }
            } else {
              _848 = _441;
              _849 = _817;
              _850 = _818;
              _851 = _819;
              _852 = _820;
              _853 = 1.0f;
            }
            _854 = 1.0f / _853;
            _985 = (_854 * _848);
            _986 = (_854 * _849);
            _987 = (_854 * _850);
            _988 = (_854 * _851);
            _989 = (_854 * _852);
          } else {
            _985 = _441;
            _986 = _817;
            _987 = _818;
            _988 = _819;
            _989 = _820;
          }
          _995 = sqrt(((_987 * _987) + (_986 * _986)) + (_988 * _988));
          if (!(_995 == 0.0f)) {
            _1004 = (_986 / _995);
            _1005 = (_987 / _995);
            _1006 = (_988 / _995);
          } else {
            _1004 = _284;
            _1005 = _285;
            _1006 = _286;
          }
          if (!_201) {
            _1015 = (1.0f - (saturate(1.0f - _989) * saturate(1.0f - _985)));
          } else {
            _1015 = 1.0f;
          }
          __3__38__0__1__g_bentConeResultUAV[int2(_52, _53)] = float4(((_1004 * 0.5f) + 0.5f), ((_1005 * 0.5f) + 0.5f), ((_1006 * 0.5f) + 0.5f), saturate(1.0f - _995));
          _1029 = ((_shadowAOParams.w + _1015) - (_shadowAOParams.w * _1015));
          // RenoDX: >>> [Patch: FoliageAOBentConeVisibility] [Version: 1.16.00]
          // Description: After the AO solve, the native code softens bent-cone visibility toward white by blending with the global AO strength parameter, which washes out the contact occlusion that foliage relies on. When the foliage AO feature is enabled, this block blends foliage stencil pixels (stencil ids 12-18) back toward the unsoftened bent-cone visibility so downstream diffuse lighting receives stronger leaf and grass occlusion. The blend weight is the feature strength, so at strength 0 the value is the native softened result and non-foliage stencil ids are never touched.
          if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_115 - 12) < 7u)) {
            _1029 = lerp(_1029, _1015, FOLIAGE_AO_STRENGTH);
          }
          // RenoDX: <<< [Patch: FoliageAOBentConeVisibility]
          _1030 = _985;
          break;
        }
        break;
      }
      if (__loop_jump_target == 450) {
        __loop_jump_target = -1;
        continue;
      }
      if (__loop_jump_target != -1) {
        break;
      }
      break;
    }
  }
  __3__38__0__1__g_sceneAOResultUAV[int2(_52, _53)] = float2(_1029, _1030);
}
