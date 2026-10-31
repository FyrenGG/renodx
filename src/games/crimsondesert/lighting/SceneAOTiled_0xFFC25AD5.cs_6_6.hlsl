// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t62, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t26, space36);

RWTexture2D<float2> __3__38__0__1__g_sceneAOResultUAV : register(u40, space38);

RWTexture2D<float4> __3__38__0__1__g_bentConeResultUAV : register(u41, space38);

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

cbuffer __3__35__0__0__TileConstantBuffer : register(b28, space35) {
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
  int _15;
  int _16;
  int4 _24;
  int _34;
  int _38;
  int _46;
  uint _58;
  uint _59;
  float _60;
  float _61;
  uint _107;
  int _109;
  float _112;
  int _113;
  uint _115;
  float _131;
  float _132;
  float _133;
  float _135;
  float _136;
  float _137;
  float _138;
  float _141;
  float _144;
  bool _146;
  float _246;
  float _255;
  float _281;
  float _282;
  float _283;
  int _427;
  float _448;
  float _449;
  float _450;
  float _451;
  float _452;
  float _453;
  int _454;
  float _455;
  float _456;
  float _457;
  int _458;
  int _459;
  float _625;
  float _626;
  float _627;
  float _628;
  float _629;
  int _630;
  int _631;
  float _632;
  int _672;
  int _690;
  float _691;
  float _715;
  float _716;
  int _737;
  float _738;
  int _753;
  float _769;
  float _814;
  float _815;
  float _816;
  float _845;
  float _846;
  float _847;
  float _848;
  float _849;
  float _850;
  float _858;
  float _859;
  float _860;
  float _861;
  float _862;
  float _863;
  int _864;
  float _869;
  float _870;
  float _871;
  float _872;
  float _873;
  float _874;
  float _878;
  float _879;
  float _880;
  float _881;
  float _882;
  float _883;
  int _884;
  float _973;
  float _974;
  float _975;
  float _976;
  float _977;
  float _978;
  float _982;
  float _983;
  float _984;
  float _985;
  float _986;
  float _1001;
  float _1002;
  float _1003;
  float _1012;
  float _1026;
  float _1027;
  float _149;
  float _153;
  float _154;
  float _190;
  float _191;
  float _192;
  float _193;
  float _195;
  int _201;
  bool _202;
  float _206;
  float _217;
  float _218;
  float _223;
  bool _229;
  bool _230;
  int _232;
  float _241;
  int _247;
  float _274;
  float _276;
  uint _294;
  uint _302;
  uint _310;
  uint _318;
  uint _326;
  uint _334;
  uint _342;
  uint _350;
  uint _358;
  uint _366;
  uint _374;
  uint _382;
  uint _390;
  uint _398;
  uint _406;
  uint _414;
  uint _428;
  float _434;
  float _438;
  float _445;
  int _462;
  float _474;
  float _475;
  float _478;
  float _481;
  float _482;
  float _484;
  float _487;
  float _488;
  float _489;
  float _490;
  float _499;
  float _503;
  float _507;
  uint _508;
  float _544;
  float _548;
  float _552;
  float _553;
  float _554;
  float _570;
  float _571;
  float _572;
  float _573;
  float _577;
  float _578;
  float _588;
  float _589;
  float _606;
  float _608;
  float _609;
  float _616;
  uint _638;
  float _643;
  int _644;
  float _646;
  float _647;
  float _651;
  float _652;
  float _655;
  float _656;
  bool _669;
  int _670;
  float _682;
  float _704;
  int _742;
  float _746;
  float _747;
  float _748;
  float _749;
  int _750;
  float _754;
  float _755;
  float _756;
  float _759;
  float _763;
  float _770;
  bool _771;
  bool _773;
  float _775;
  float _779;
  float _780;
  float _781;
  float _782;
  float _783;
  float _784;
  float _785;
  float _787;
  float _792;
  float _795;
  float _797;
  float _799;
  float _800;
  bool _803;
  int _804;
  int _805;
  float _809;
  float _817;
  float _831;
  int _835;
  int _836;
  int _839;
  int _840;
  float _851;
  int _875;
  half _894;
  float _940;
  float _954;
  int _979;
  float _992;
  int __loop_jump_target = -1;
  int _8[4];
  _15 = (int)(SV_GroupID.x) & 3;
  _16 = (uint)((uint)(_15)) >> 1;
  _24 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 5))]);
  _8[0] = _24.x;
  _8[1] = _24.y;
  _8[2] = _24.z;
  _8[3] = _24.w;
  _34 = _8[(((uint)(SV_GroupID.x) >> 3) & 3)];
  _38 = select((((int)(SV_GroupID.x) & 4) == 0), _34, ((uint)((uint)(_34)) >> 16));
  _46 = ((int)((uint)((uint)(_frameNumber.x)) * (uint)(19))) & 15;
  _58 = (uint)((uint)((uint)((uint)((uint)((int)((int)(_15) - (int)((int)(_16) << 1)) << 4)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_38)) << 5)) & 8160))) + (uint)((uint)(_46))) % (uint)((uint)(_bufferSizeAndInvSize.x));
  _59 = (uint)((uint)((uint)((uint)((uint)((int)(_16) << 4)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_38)) >> 3) & 8160))) + (uint)((uint)(_46))) % (uint)((uint)(_bufferSizeAndInvSize.y));
  _60 = (float)((uint)((uint)(_58)));
  _61 = (float)((uint)((uint)(_59)));
  _global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = 0.0h;
  _global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = 0.0h;
  _global_0[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = 0.0h;
  _global_0[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = 0.0h;
  _global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = 0.0h;
  _global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = 0.0h;
  _global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = 0.0h;
  _global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = 0.0h;
  GroupMemoryBarrierWithGroupSync();
  _107 = __3__36__0__0__g_depthStencil.Load(int3(_58, _59, 0));  // [sem: _3__36__0__0__g_depthStencil_load]
  _109 = (uint)((uint)(_107.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _112 = ((float)((uint)((uint)(_107.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _113 = _109 & 127;
  _115 = __3__36__0__0__g_sceneNormal.Load(int3(_58, _59, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
  _131 = min(1.0f, ((((float)((uint)((uint)(_115.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _132 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_115.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _133 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_115.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _135 = rsqrt(dot(float3(_131, _132, _133), float3(_131, _132, _133)));  // [sem: invLength]
  _136 = _135 * _131;
  _137 = _135 * _132;
  _138 = _135 * _133;
  _141 = ((_bufferSizeAndInvSize.z * 2.0f) * (_60 + 0.5f)) + -1.0f;
  _144 = 1.0f - ((_bufferSizeAndInvSize.w * 2.0f) * (_61 + 0.5f));
  _146 = (_112 == 1.0f);
  if ((_112 < 1e-07f) || _146) {
    _149 = select(_146, 0.0f, 1.0f);
    _1026 = _149;
    _1027 = _149;
  } else {
    _153 = max(1e-07f, _112);
    _154 = _nearFarProj.x / _153;
    _190 = mad((_invViewProjRelative[3].z), _153, mad((_invViewProjRelative[3].y), _144, ((_invViewProjRelative[3].x) * _141))) + (_invViewProjRelative[3].w);
    _191 = (mad((_invViewProjRelative[0].z), _153, mad((_invViewProjRelative[0].y), _144, ((_invViewProjRelative[0].x) * _141))) + (_invViewProjRelative[0].w)) / _190;
    _192 = (mad((_invViewProjRelative[1].z), _153, mad((_invViewProjRelative[1].y), _144, ((_invViewProjRelative[1].x) * _141))) + (_invViewProjRelative[1].w)) / _190;
    _193 = (mad((_invViewProjRelative[2].z), _153, mad((_invViewProjRelative[2].y), _144, ((_invViewProjRelative[2].x) * _141))) + (_invViewProjRelative[2].w)) / _190;
    _195 = rsqrt(dot(float3(_191, _192, _193), float3(_191, _192, _193)));  // [sem: invLength]
    _201 = (int)(_113) + (int)(-52);
    _202 = ((uint)_201 < (uint)16);
    _206 = (float)((uint)((uint)(_frameNumber.x)));
    _217 = (frac(((_206 * 92.0f) + _60) * 0.0078125f) * 128.0f) + -64.34062f;
    _218 = (frac(((_206 * 71.0f) + _61) * 0.0078125f) * 128.0f) + -72.46562f;
    _223 = frac(dot(float3((_217 * _217), (_218 * _218), (_218 * _217)), float3(20.390625f, 60.703125f, 2.4281209f)));
    _229 = _202 && (_154 < 4.0f);
    _230 = (_113 == 65);
    _232 = select(_230, 32, select(_229, 8, 4));
    _241 = ((_154 * 16.0f) * _bufferSizeAndInvSize.z) * _screenPercentage.x;
    if (_202) {
      _246 = max(0.05f, _241);
    } else {
      _246 = (_241 * 4.0f);
    }
    _247 = _109 & 126;
    if (((_109 & 124) == 64) || (_113 == 53)) {
      _255 = max(0.02f, _246);
    } else {
      _255 = _246;
    }
    if (((_113 == 107) || ((_113 == 18) || ((_247 == 16) || ((_247 == 12) || ((_113 == 40) || ((uint)((int)(_113) + (int)(-19)) < (uint)2)))))) && (!_202)) {
      _274 = saturate(_154 * 0.02f) + _137;
      _276 = rsqrt(dot(float3(_136, _274, _138), float3(_136, _274, _138)));  // [sem: invLength]
      _281 = (_276 * _136);
      _282 = (_276 * _274);
      _283 = (_276 * _138);
    } else {
      _281 = _136;
      _282 = _137;
      _283 = _138;
    }
    _294 = (uint)((uint)((_bufferSizeAndInvSize.x * _61) + _60)) + (uint)((uint)((((int)((uint)((uint)((uint)(_frameNumber.x)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_frameNumber.x)) >> 5) + (int)(-939442524))));
    _302 = (uint)((uint)((((int)((uint)((uint)((uint)(_294)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_294)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_294)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
    _310 = (uint)((uint)((((int)((uint)((uint)((uint)(_302)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_302)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_302)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_294));
    _318 = (uint)((uint)((((int)((uint)((uint)((uint)(_310)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_310)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_310)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_302));
    _326 = (uint)((uint)((((int)((uint)((uint)((uint)(_318)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_318)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_318)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_310));
    _334 = (uint)((uint)((((int)((uint)((uint)((uint)(_326)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_326)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_326)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_318));
    _342 = (uint)((uint)((((int)((uint)((uint)((uint)(_334)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_334)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_334)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_326));
    _350 = (uint)((uint)((((int)((uint)((uint)((uint)(_342)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_342)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_342)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_334));
    _358 = (uint)((uint)((((int)((uint)((uint)((uint)(_350)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_350)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_350)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_342));
    _366 = (uint)((uint)((((int)((uint)((uint)((uint)(_358)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_358)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_358)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_350));
    _374 = (uint)((uint)((((int)((uint)((uint)((uint)(_366)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_366)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_366)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_358));
    _382 = (uint)((uint)((((int)((uint)((uint)((uint)(_374)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_374)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_374)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_366));
    _390 = (uint)((uint)((((int)((uint)((uint)((uint)(_382)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_382)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_382)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_374));
    _398 = (uint)((uint)((((int)((uint)((uint)((uint)(_390)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_390)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_390)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_382));
    _406 = (uint)((uint)((((int)((uint)((uint)((uint)(_398)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_398)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_398)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_390));
    _414 = (uint)((uint)((((int)((uint)((uint)((uint)(_406)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_406)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_406)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_398));
    if ((_406 & 16777215) == 0) {
      _427 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_414)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_414)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_414)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_406))));
    } else {
      _427 = _406;
    }
    _428 = (uint)((uint)(_427)) * (uint)(48271);
    _434 = select(_230, 0.02f, _255) * select(_202, 1.0f, 1.2307693f);
    _448 = 0.0f;
    _449 = 0.0f;
    _450 = 0.0f;
    _451 = 0.0f;
    _452 = 0.0f;
    _453 = 0.0f;
    _454 = _428;
    _455 = 0.0f;
    _456 = 0.0f;
    _457 = 0.0f;
    _458 = 0;
    _459 = 0;
    while(true) {
      _462 = ((int)((uint)((uint)((uint)(_459)) * (uint)((uint)((int)max((uint)(1), (uint)(select(_230, 0, select(_229, 3, 7))))))) + (uint)((uint)(((float)((uint)((uint)(_428 & 16777215)))) * 1.5258193e-05f)))) & 31;
      _474 = frac((((float)((uint)((uint)(_462)))) * 0.03125f) + (((float)((uint)((uint)(((int)((uint)(_223 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f)) * 6.2831855f;
      _475 = sqrt(((float)((uint)((uint)(reversebits(_462) ^ ((int)((uint)(_223 * 2.8747837e+08f))))))) * 2.3283064e-10f);
      _478 = sqrt(1.0f - (_475 * _475));
      _481 = cos(_474) * _478;
      _482 = sin(_474) * _478;
      _484 = select((_283 >= 0.0f), 1.0f, -1.0f);
      _487 = -0.0f - (1.0f / (_484 + _283));
      _488 = _282 * _487;
      _489 = _488 * _281;
      _490 = _484 * _281;
      _499 = mad(_475, _281, mad(_482, _489, ((((_490 * _281) * _487) + 1.0f) * _481)));
      _503 = mad(_475, _282, mad(_482, (_484 + (_488 * _282)), ((_481 * _484) * _489)));
      _507 = mad(_475, _283, mad(_482, (-0.0f - _282), (-0.0f - (_490 * _481))));
      _508 = (uint)((uint)(_454)) * (uint)(48271);
      _544 = mad((_viewProjRelative[2].z), _193, mad((_viewProjRelative[2].y), _192, ((_viewProjRelative[2].x) * _191))) + (_viewProjRelative[2].w);
      _548 = mad((_viewProjRelative[3].z), _193, mad((_viewProjRelative[3].y), _192, ((_viewProjRelative[3].x) * _191))) + (_viewProjRelative[3].w);
      _552 = (_499 * _434) + _191;
      _553 = (_503 * _434) + _192;
      _554 = (_507 * _434) + _193;
      _570 = mad((_viewProjRelative[3].z), _554, mad((_viewProjRelative[3].y), _553, ((_viewProjRelative[3].x) * _552))) + (_viewProjRelative[3].w);
      _571 = (mad((_viewProjRelative[0].z), _193, mad((_viewProjRelative[0].y), _192, ((_viewProjRelative[0].x) * _191))) + (_viewProjRelative[0].w)) / _548;
      _572 = (mad((_viewProjRelative[1].z), _193, mad((_viewProjRelative[1].y), _192, ((_viewProjRelative[1].x) * _191))) + (_viewProjRelative[1].w)) / _548;
      _573 = _544 / _548;
      _577 = ((mad((_viewProjRelative[0].z), _554, mad((_viewProjRelative[0].y), _553, ((_viewProjRelative[0].x) * _552))) + (_viewProjRelative[0].w)) / _570) - _571;
      _578 = ((mad((_viewProjRelative[1].z), _554, mad((_viewProjRelative[1].y), _553, ((_viewProjRelative[1].x) * _552))) + (_viewProjRelative[1].w)) / _570) - _572;
      _588 = max(0.125f, (1.0f / min(1.0f, (max((abs(_577) * _bufferSizeAndInvSize.x), (abs(_578) * _bufferSizeAndInvSize.y)) * 0.125f))));
      _589 = _588 * (((mad((_viewProjRelative[2].z), _554, mad((_viewProjRelative[2].y), _553, ((_viewProjRelative[2].x) * _552))) + (_viewProjRelative[2].w)) / _570) - _573);
      _606 = (_577 * 0.0625f) * _588;
      _608 = (_578 * -0.0625f) * _588;
      _609 = _589 * 0.125f;
      _616 = max(((((float)((uint)((uint)(_508 & 16777215)))) * 1.4901161e-08f) + 0.01f), (1.0f / max((abs(_606) * _bufferSizeAndInvSize.x), (abs(_608) * _bufferSizeAndInvSize.y))));
      _625 = (((_571 * 0.5f) + 0.5f) + (_616 * _606));
      _626 = ((0.5f - (_572 * 0.5f)) + (_616 * _608));
      _627 = ((_616 * _609) + _573);
      _628 = 0.0f;
      _629 = 0.25f;
      _630 = 0;
      _631 = 0;
      _632 = 0.0f;
      while(true) {
        // [sem: _3__36__0__0__g_depthStencil_load]
        _638 = __3__36__0__0__g_depthStencil.Load(int3(((int)(_625 * _bufferSizeAndInvSize.x)), ((int)(_626 * _bufferSizeAndInvSize.y)), 0));
        _643 = ((float)((uint)((uint)(_638.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _644 = ((uint)((uint)(_638.x)) >> 24) & 127;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _646 = select((_630 == 2), 1.2f, _629);
        _647 = _627 - _643;
        _651 = _nearFarProj.x / max(1e-07f, _643);
        _652 = (_434 * 0.125f) * _646;
        _655 = _651 - (_nearFarProj.x / max(1e-07f, _627));
        _656 = max(abs(_589), (_573 - ((mad((_proj[2].z), _154, 0.0f) + _544) / (mad((_proj[3].z), _154, 0.0f) + _548)))) * 0.0425f;
        bool __branch_chain_624;
        if (!(abs(_647 + _656) < _656)) {
          _672 = 0;
          __branch_chain_624 = true;
        } else {
          _669 = (_655 > select((_644 == 5), -0.08f, (-0.0f - max(0.03f, min((_651 * 0.5f), ((_651 * _651) * 0.01f))))));
          _670 = (int)(uint)(_669);
          if (!_669) {
            _672 = _670;
            __branch_chain_624 = true;
          } else {
            _690 = _670;
            _691 = _628;
            __branch_chain_624 = false;
          }
        }
        if (__branch_chain_624) {
          if ((_628 == 0.0f) && (_647 < 0.0f)) {
            _690 = _672;
            _691 = (-0.0f - _655);
          } else {
            if (_628 > 0.0f) {
              _682 = _652 * 1.5f;
              if ((_628 < _682) || (_647 > 0.0f)) {
                _690 = ((int)(uint)((int)((_628 - _682) < 0.0f)));
                _691 = 0.0f;
              } else {
                _690 = _672;
                _691 = _628;
              }
            } else {
              _690 = _672;
              _691 = _628;
            }
          }
        }
        if (!(_690 == 0)) {
          if (!(_644 == 66)) {
            _704 = select((_terrainNormalParams.z > 0.0f), 0.2f, 0.6f);
            if ((_644 == 40) || ((_644 == 19) || (_644 == 107))) {
              _715 = _704;
              _716 = max(0.1f, (1.0f - (_651 * 0.01f)));
            } else {
              _715 = _704;
              _716 = 1.0f;
            }
          } else {
            _715 = 0.6f;
            _716 = 1.0f;
          }
          _737 = ((int)((int)(uint)((int)((uint)((int)(_644) + (int)(-52)) < (uint)16))) | (int)(_631));
          // [sem: expr_sat]
          // RenoDX: >>> [Patch: FoliageAORange] [Version: 1.16.00]
          // Description: Foliage stencil pixels can retain scene AO farther into the mid-distance. The feature-off and non-foliage paths route the exact native distance fade into the otherwise unchanged AO expression.
          float _renodxAODistanceFade = 1.0f - saturate(max((_651 + -100.0f), 0.0f) * 0.05f);
          if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_113 - 12) < 7u)) {
            _renodxAODistanceFade = 1.0f - saturate(max((_651 + -200.0f), 0.0f) * 0.005f);
          }
          _738 = saturate((saturate(1.0f - exp2(log2(_715) * max(_716, (((_652 * 20.0f) * (_renodxAODistanceFade)) / ((_651 * 0.2f) + 1.0f))))) * (1.0f - _632)) + _632);
          // RenoDX: <<< [Patch: FoliageAORange]
        } else {
          _737 = _631;
          _738 = _632;  // [sem: expr_sat]
        }
        [branch]
        if (!(_738 > 0.75f)) {
          _742 = (int)(uint)((int)(_737 != 0));
          _746 = (_646 * _606) + _625;
          _747 = (_646 * _608) + _626;
          _748 = (_646 * _609) + _627;
          _749 = _646 * 1.1f;
          _750 = (int)(_630) + (int)(1);
          if ((uint)_750 < (uint)8) {
            _625 = _746;
            _626 = _747;
            _627 = _748;
            _628 = _691;
            _629 = _749;
            _630 = _750;
            _631 = _742;
            _632 = _738;
            continue;
          } else {
            _753 = 0;
          }
        } else {
          _753 = _644;
        }
        _754 = _499 + _451;
        _755 = _503 + _452;
        _756 = _507 + _453;
        _759 = saturate(saturate(_738 * 1.1f));  // [sem: expr_sat]
        _763 = select(((uint)((int)(_753) + (int)(-97)) < (uint)2), (_759 * 0.33f), _759);
        if (_113 == 15) {
          _769 = saturate(_763 * 2.0f);  // [sem: expr_sat]
        } else {
          _769 = _763;  // [sem: expr_sat]
        }
        _770 = 1.0f - _769;
        _771 = ((uint)_201 > (uint)15);
        _773 = ((uint)((int)(_753) + (int)(-52)) < (uint)16);
        _775 = select((_771 && _773), 0.3f, _770);
        _779 = (_775 * _499) + _448;
        _780 = (_775 * _503) + _449;
        _781 = (_775 * _507) + _450;
        _782 = _455 + 1.0f;
        _783 = _499 - (_195 * _191);
        _784 = _503 - (_195 * _192);
        _785 = _507 - (_195 * _193);
        _787 = rsqrt(dot(float3(_783, _784, _785), float3(_783, _784, _785)));  // [sem: invLength]
        _792 = saturate(dot(float3(_281, _282, _283), float3((_787 * _783), (_787 * _784), (_787 * _785))));  // [sem: expr_sat]
        _795 = 1.0f - ((_792 * _792) * 0.35999995f);
        _797 = 0.20371833f / (_795 * _795);
        _799 = (_797 * _770) + _456;
        _800 = _797 + _457;
        _803 = (((int)(_737) | (int)(_458)) != 0) || _773;
        _804 = (int)(uint)(_803);
        _805 = (int)(_459) + (int)(1);
        if ((uint)_805 < (uint)_232) {
          _448 = _779;
          _449 = _780;
          _450 = _781;
          _451 = _754;
          _452 = _755;
          _453 = _756;
          _454 = _508;
          _455 = _782;
          _456 = _799;
          _457 = _800;
          _458 = _804;
          _459 = _805;
          __loop_jump_target = 447;
          break;
        }
        while(true) {
          _438 = saturate(_799 / max(1e-06f, _800));  // [sem: expr_sat]
          _445 = sqrt(((_755 * _755) + (_754 * _754)) + (_756 * _756)) * _782;
          if (!(_445 == 0.0f)) {
            _809 = ((float)((uint)((uint)(_232)))) / _445;
            _814 = (_809 * _779);
            _815 = (_809 * _780);
            _816 = (_809 * _781);
          } else {
            _814 = _779;
            _815 = _780;
            _816 = _781;
          }
          _817 = select(_803, 1.0f, 0.0f);
          _global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(select(_803, (-0.0f - _154), _154)));
          _global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_814));
          _global_0[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_815));
          _global_0[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_816));
          _global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_281));
          _global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_282));
          _global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_283));
          _global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_438));
          GroupMemoryBarrierWithGroupSync();
          if (_771) {
            _831 = 1.0f / ((_154 * 0.05f) + 1.0f);
            _835 = max((int)(0), (int)(((int)((uint)(SV_GroupThreadID.x) + (uint)(-2)))));
            _836 = max((int)(0), (int)(((int)((uint)(SV_GroupThreadID.y) + (uint)(-2)))));
            _839 = min((int)(15), (int)(((int)((uint)(SV_GroupThreadID.x) + (uint)(2)))));
            _840 = min((int)(15), (int)(((int)((uint)(SV_GroupThreadID.y) + (uint)(2)))));
            if (!((int)_836 > (int)_840)) {
              _858 = _438;
              _859 = _814;
              _860 = _815;
              _861 = _816;
              _862 = _817;
              _863 = 1.0f;
              _864 = _836;
              while(true) {
                _869 = _858;
                _870 = _859;
                _871 = _860;
                _872 = _861;
                _873 = _862;
                _874 = _863;
                if (!((int)_835 > (int)_839)) {
                  _878 = _858;
                  _879 = _859;
                  _880 = _860;
                  _881 = _861;
                  _882 = _862;
                  _883 = _863;
                  _884 = _835;
                  while(true) {
                    _973 = _878;
                    _974 = _879;
                    _975 = _880;
                    _976 = _881;
                    _977 = _882;
                    _978 = _883;
                    if ((_864 != (int)(SV_GroupThreadID.y)) && (_884 != (int)(SV_GroupThreadID.x))) {
                      _894 = _global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_884)) + (uint)((uint)((uint)(_864)) * (uint)(16))) * (uint)(4))))), 1023u)];
                      _940 = abs(_154 - float(abs(_894)));
                      _954 = exp2((_831 * 32.0f) * log2(saturate(dot(float3(_281, _282, _283), float3(float(_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_884)) + (uint)((uint)((uint)(_864)) * (uint)(16))) * (uint)(4))))), 1023u)]), float(_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_884)) + (uint)((uint)((uint)(_864)) * (uint)(16))) * (uint)(4))))), 1023u)]), float(_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_884)) + (uint)((uint)((uint)(_864)) * (uint)(16))) * (uint)(4))))), 1023u)])))))) * exp2((_940 * _940) * select(_230, -1.442695e+06f, (_831 * -288.539f)));
                      _973 = ((_954 * float(_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_884)) + (uint)((uint)((uint)(_864)) * (uint)(16))) * (uint)(4))))), 1023u)])) + _878);
                      _974 = ((_954 * float(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_884)) + (uint)((uint)((uint)(_864)) * (uint)(16))) * (uint)(4))))), 1023u)])) + _879);
                      _975 = ((_954 * float(_global_0[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_884)) + (uint)((uint)((uint)(_864)) * (uint)(16))) * (uint)(4))))), 1023u)])) + _880);
                      _976 = ((_954 * float(_global_0[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_884)) + (uint)((uint)((uint)(_864)) * (uint)(16))) * (uint)(4))))), 1023u)])) + _881);
                      _977 = ((_954 * ((float)((bool)(_894 < 0.0h)))) + _882);
                      _978 = (_954 + _883);
                    } else {
                      _973 = _878;
                      _974 = _879;
                      _975 = _880;
                      _976 = _881;
                      _977 = _882;
                      _978 = _883;
                    }
                    _979 = (int)(_884) + (int)(1);
                    if ((int)_884 < (int)_839) {
                      _878 = _973;
                      _879 = _974;
                      _880 = _975;
                      _881 = _976;
                      _882 = _977;
                      _883 = _978;
                      _884 = _979;
                      continue;
                    }
                    while(true) {
                      _869 = _973;
                      _870 = _974;
                      _871 = _975;
                      _872 = _976;
                      _873 = _977;
                      _874 = _978;
                      break;
                    }
                    break;
                  }
                } else {
                  _869 = _858;
                  _870 = _859;
                  _871 = _860;
                  _872 = _861;
                  _873 = _862;
                  _874 = _863;
                }
                _875 = (int)(_864) + (int)(1);
                if ((int)_864 < (int)_840) {
                  _858 = _869;
                  _859 = _870;
                  _860 = _871;
                  _861 = _872;
                  _862 = _873;
                  _863 = _874;
                  _864 = _875;
                  continue;
                }
                while(true) {
                  _845 = _869;
                  _846 = _870;
                  _847 = _871;
                  _848 = _872;
                  _849 = _873;
                  _850 = _874;
                  break;
                }
                break;
              }
            } else {
              _845 = _438;
              _846 = _814;
              _847 = _815;
              _848 = _816;
              _849 = _817;
              _850 = 1.0f;
            }
            _851 = 1.0f / _850;
            _982 = (_851 * _845);
            _983 = (_851 * _846);
            _984 = (_851 * _847);
            _985 = (_851 * _848);
            _986 = (_851 * _849);
          } else {
            _982 = _438;
            _983 = _814;
            _984 = _815;
            _985 = _816;
            _986 = _817;
          }
          _992 = sqrt(((_984 * _984) + (_983 * _983)) + (_985 * _985));
          if (!(_992 == 0.0f)) {
            _1001 = (_983 / _992);
            _1002 = (_984 / _992);
            _1003 = (_985 / _992);
          } else {
            _1001 = _281;
            _1002 = _282;
            _1003 = _283;
          }
          if (!_202) {
            _1012 = (1.0f - (saturate(1.0f - _986) * saturate(1.0f - _982)));
          } else {
            _1012 = 1.0f;
          }
          __3__38__0__1__g_bentConeResultUAV[int2(_58, _59)] = float4(((_1001 * 0.5f) + 0.5f), ((_1002 * 0.5f) + 0.5f), ((_1003 * 0.5f) + 0.5f), saturate(1.0f - _992));
          _1026 = ((_shadowAOParams.w + _1012) - (_shadowAOParams.w * _1012));
          // RenoDX: >>> [Patch: FoliageAOBentConeVisibility] [Version: 1.16.00]
          // Description: After the AO solve, the native code softens bent-cone visibility toward white by blending with the global AO strength parameter, which washes out the contact occlusion that foliage relies on. When the foliage AO feature is enabled, this block blends foliage stencil pixels (stencil ids 12-18) back toward the unsoftened bent-cone visibility so downstream diffuse lighting receives stronger leaf and grass occlusion. The blend weight is the feature strength, so at strength 0 the value is the native softened result and non-foliage stencil ids are never touched.
          if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_113 - 12) < 7u)) {
            _1026 = lerp(_1026, _1012, FOLIAGE_AO_STRENGTH);
          }
          // RenoDX: <<< [Patch: FoliageAOBentConeVisibility]
          _1027 = _982;
          break;
        }
        break;
      }
      if (__loop_jump_target == 447) {
        __loop_jump_target = -1;
        continue;
      }
      if (__loop_jump_target != -1) {
        break;
      }
      break;
    }
  }
  __3__38__0__1__g_sceneAOResultUAV[int2(_58, _59)] = float2(_1026, _1027);
}
