// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t63, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t64, space36);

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
  int _15;
  int _16;
  int4 _24;
  int _25;
  int _26;
  int _27;
  int _28;
  int _34;
  int _38;
  int _44;
  int _46;
  float _54;
  float _55;
  uint _58;
  uint _59;
  float _60;
  float _61;
  float _64;
  float _65;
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
  float _221;
  float _230;
  float _256;
  float _257;
  float _258;
  int _402;
  float _419;
  float _420;
  float _421;
  float _422;
  float _423;
  float _424;
  int _425;
  float _426;
  float _427;
  float _428;
  int _429;
  int _430;
  float _615;
  float _616;
  float _617;
  float _618;
  float _619;
  int _620;
  int _621;
  float _622;
  int _662;
  int _680;
  float _681;
  float _705;
  float _706;
  int _727;
  float _728;
  int _743;
  float _759;
  float _804;
  float _805;
  float _806;
  float _835;
  float _836;
  float _837;
  float _838;
  float _839;
  float _840;
  float _848;
  float _849;
  float _850;
  float _851;
  float _852;
  float _853;
  int _854;
  float _859;
  float _860;
  float _861;
  float _862;
  float _863;
  float _864;
  float _868;
  float _869;
  float _870;
  float _871;
  float _872;
  float _873;
  int _874;
  float _963;
  float _964;
  float _965;
  float _966;
  float _967;
  float _968;
  float _972;
  float _973;
  float _974;
  float _975;
  float _976;
  float _991;
  float _992;
  float _993;
  float _1002;
  float _1016;
  float _1017;
  float _149;
  float _152;
  float _153;
  float _154;
  float _156;
  float _157;
  float _158;
  float _159;
  float _161;
  float _162;
  float _163;
  float _164;
  float _166;
  float _167;
  float _168;
  float _169;
  float _171;
  float _172;
  float _173;
  float _174;
  float _190;
  float _191;
  float _192;
  float _193;
  float _195;
  int _200;
  int _201;
  bool _202;
  float _204;
  float _205;
  bool _208;
  int _210;
  float _211;
  float _213;
  float _216;
  int _222;
  float _249;
  float _251;
  uint _269;
  uint _277;
  uint _285;
  uint _293;
  uint _301;
  uint _309;
  uint _317;
  uint _325;
  uint _333;
  uint _341;
  uint _349;
  uint _357;
  uint _365;
  uint _373;
  uint _381;
  uint _389;
  float _405;
  float _409;
  float _416;
  float _433;
  float _438;
  float _439;
  float _464;
  float _465;
  float _468;
  float _471;
  float _472;
  float _474;
  float _477;
  float _478;
  float _479;
  float _480;
  float _489;
  float _493;
  float _497;
  uint _498;
  float _504;
  float _505;
  float _506;
  float _507;
  float _509;
  float _510;
  float _511;
  float _512;
  float _514;
  float _515;
  float _516;
  float _517;
  float _519;
  float _520;
  float _521;
  float _522;
  float _534;
  float _538;
  float _542;
  float _543;
  float _544;
  float _560;
  float _561;
  float _562;
  float _563;
  float _567;
  float _568;
  float _578;
  float _579;
  float _585;
  float _586;
  float _596;
  float _598;
  float _599;
  float _606;
  uint _628;
  float _633;
  int _634;
  float _636;
  float _637;
  float _639;
  float _641;
  float _642;
  float _645;
  float _646;
  bool _659;
  int _660;
  float _672;
  float _692;
  float _694;
  int _732;
  float _736;
  float _737;
  float _738;
  float _739;
  int _740;
  float _744;
  float _745;
  float _746;
  float _749;
  float _753;
  float _760;
  bool _761;
  bool _763;
  float _765;
  float _769;
  float _770;
  float _771;
  float _772;
  float _773;
  float _774;
  float _775;
  float _777;
  float _782;
  float _785;
  float _787;
  float _789;
  float _790;
  bool _793;
  int _794;
  int _795;
  float _799;
  float _807;
  float _821;
  int _825;
  int _826;
  int _829;
  int _830;
  float _841;
  int _865;
  half _884;
  float _930;
  float _944;
  int _969;
  float _982;
  float _1004;
  int __loop_jump_target = -1;
  int _8[4];
  _15 = (int)(SV_GroupID.x) & 3;
  _16 = (uint)((uint)(_15)) >> 1;
  _24 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 5))]);
  _25 = _24.x;
  _26 = _24.y;
  _27 = _24.z;
  _28 = _24.w;
  _8[0] = _25;
  _8[1] = _26;
  _8[2] = _27;
  _8[3] = _28;
  _34 = _8[(((uint)(SV_GroupID.x) >> 3) & 3)];
  _38 = select((((int)(SV_GroupID.x) & 4) == 0), _34, ((uint)((uint)(_34)) >> 16));
  _44 = _frameNumber.x;
  _46 = ((int)((uint)((uint)(_44)) * (uint)(19))) & 15;
  _54 = _bufferSizeAndInvSize.x;
  _55 = _bufferSizeAndInvSize.y;
  _58 = (uint)((uint)((uint)((uint)((uint)((int)((int)(_15) - (int)((int)(_16) << 1)) << 4)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_38)) << 5)) & 8160))) + (uint)((uint)(_46))) % (uint)((uint)(_54));
  _59 = (uint)((uint)((uint)((uint)((uint)((int)(_16) << 4)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_38)) >> 3) & 8160))) + (uint)((uint)(_46))) % (uint)((uint)(_55));
  _60 = (float)((uint)((uint)(_58)));
  _61 = (float)((uint)((uint)(_59)));
  _64 = _bufferSizeAndInvSize.z;
  _65 = _bufferSizeAndInvSize.w;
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
  _141 = ((_64 * 2.0f) * (_60 + 0.5f)) + -1.0f;
  _144 = 1.0f - ((_65 * 2.0f) * (_61 + 0.5f));
  _146 = (_112 == 1.0f);
  if (or((_112 < 1e-07f), _146)) {
    _149 = select(_146, 0.0f, 1.0f);
    _1016 = _149;
    _1017 = _149;
  } else {
    _152 = _nearFarProj.x;
    _153 = max(1e-07f, _112);
    _154 = _152 / _153;
    _156 = _invViewProjRelative[0].x;
    _157 = _invViewProjRelative[1].x;
    _158 = _invViewProjRelative[2].x;
    _159 = _invViewProjRelative[3].x;
    _161 = _invViewProjRelative[0].y;
    _162 = _invViewProjRelative[1].y;
    _163 = _invViewProjRelative[2].y;
    _164 = _invViewProjRelative[3].y;
    _166 = _invViewProjRelative[0].z;
    _167 = _invViewProjRelative[1].z;
    _168 = _invViewProjRelative[2].z;
    _169 = _invViewProjRelative[3].z;
    _171 = _invViewProjRelative[0].w;
    _172 = _invViewProjRelative[1].w;
    _173 = _invViewProjRelative[2].w;
    _174 = _invViewProjRelative[3].w;
    _190 = mad(_169, _153, mad(_164, _144, (_159 * _141))) + _174;
    _191 = (mad(_166, _153, mad(_161, _144, (_156 * _141))) + _171) / _190;
    _192 = (mad(_167, _153, mad(_162, _144, (_157 * _141))) + _172) / _190;
    _193 = (mad(_168, _153, mad(_163, _144, (_158 * _141))) + _173) / _190;
    _195 = rsqrt(dot(float3(_191, _192, _193), float3(_191, _192, _193)));  // [sem: invLength]
    _200 = _frameNumber.x;
    _201 = (int)(_113) + (int)(-51);
    _202 = ((uint)_201 < (uint)17);
    _204 = _bufferSizeAndInvSize.x;
    _205 = _bufferSizeAndInvSize.y;
    _208 = (_113 == 65);
    _210 = select(_208, 32, select(and(_202, (_154 < 4.0f)), 8, 4));
    _211 = _bufferSizeAndInvSize.z;
    _213 = _screenPercentage.x;
    _216 = ((_154 * 16.0f) * _211) * _213;
    if (_202) {
      _221 = max(0.05f, _216);
    } else {
      _221 = (_216 * 4.0f);
    }
    _222 = _109 & 126;
    if (or(((_109 & 124) == 64), (_113 == 52))) {
      _230 = max(0.02f, _221);
    } else {
      _230 = _221;
    }
    if (and(or((_113 == 107), or((_113 == 18), or((_222 == 16), or((_222 == 12), or((_113 == 40), ((uint)((int)(_113) + (int)(-19)) < (uint)2)))))), (!_202))) {
      _249 = saturate(_154 * 0.02f) + _137;
      _251 = rsqrt(dot(float3(_136, _249, _138), float3(_136, _249, _138)));  // [sem: invLength]
      _256 = (_251 * _136);
      _257 = (_251 * _249);
      _258 = (_251 * _138);
    } else {
      _256 = _136;
      _257 = _137;
      _258 = _138;
    }
    _269 = (uint)((uint)((_204 * _61) + _60)) + (uint)((uint)((((int)((uint)((uint)((uint)(_200)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_200)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_200)) >> 5) + (int)(-939442524))));
    _277 = (uint)((uint)((((int)((uint)((uint)((uint)(_269)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_269)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_269)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_200));
    _285 = (uint)((uint)((((int)((uint)((uint)((uint)(_277)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_277)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_277)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_269));
    _293 = (uint)((uint)((((int)((uint)((uint)((uint)(_285)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_285)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_285)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_277));
    _301 = (uint)((uint)((((int)((uint)((uint)((uint)(_293)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_293)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_293)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_285));
    _309 = (uint)((uint)((((int)((uint)((uint)((uint)(_301)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_301)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_301)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_293));
    _317 = (uint)((uint)((((int)((uint)((uint)((uint)(_309)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_309)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_309)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_301));
    _325 = (uint)((uint)((((int)((uint)((uint)((uint)(_317)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_317)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_317)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_309));
    _333 = (uint)((uint)((((int)((uint)((uint)((uint)(_325)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_325)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_325)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_317));
    _341 = (uint)((uint)((((int)((uint)((uint)((uint)(_333)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_333)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_333)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_325));
    _349 = (uint)((uint)((((int)((uint)((uint)((uint)(_341)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_341)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_341)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_333));
    _357 = (uint)((uint)((((int)((uint)((uint)((uint)(_349)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_349)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_349)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_341));
    _365 = (uint)((uint)((((int)((uint)((uint)((uint)(_357)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_357)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_357)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_349));
    _373 = (uint)((uint)((((int)((uint)((uint)((uint)(_365)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_365)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_365)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_357));
    _381 = (uint)((uint)((((int)((uint)((uint)((uint)(_373)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_373)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_373)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_365));
    _389 = (uint)((uint)((((int)((uint)((uint)((uint)(_381)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_381)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_381)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_373));
    if ((_381 & 16777215) == 0) {
      _402 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_389)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_389)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_389)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_381))));
    } else {
      _402 = _381;
    }
    _405 = select(_208, 0.02f, _230) * select(_202, 1.0f, 1.2307693f);
    _419 = 0.0f;
    _420 = 0.0f;
    _421 = 0.0f;
    _422 = 0.0f;
    _423 = 0.0f;
    _424 = 0.0f;
    _425 = ((int)((uint)((uint)(_402)) * (uint)(48271)));
    _426 = 0.0f;
    _427 = 0.0f;
    _428 = 0.0f;
    _429 = 0;
    _430 = 0;
    while(true) {
      _433 = (float)((uint)((uint)(_200 & 63)));
      _438 = (_433 * 32.665f) + _60;
      _439 = (_433 * 11.815f) + _61;
      _464 = frac((frac(frac(dot(float2(_438, _439), float2(0.06711056f, 0.00583715f))) * 52.982918f) + ((float)((uint)((uint)(_430 & 3))))) * 0.25f) * 6.2831855f;
      _465 = sqrt(frac((frac(frac(dot(float2(((_438 + 17.0f) + (_433 * 5.588238f)), ((_439 + 31.0f) + (_433 * 3.173156f))), float2(0.06711056f, 0.00583715f))) * 52.982918f) + ((float)((uint)((uint)((_430 ^ ((int)((uint)((uint)((uint)(_59)) << 1) + (uint)((uint)(_58))))) & 3))))) * 0.25f));
      _468 = sqrt(1.0f - (_465 * _465));
      _471 = cos(_464) * _468;
      _472 = sin(_464) * _468;
      _474 = select((_258 >= 0.0f), 1.0f, -1.0f);
      _477 = -0.0f - (1.0f / (_474 + _258));
      _478 = _257 * _477;
      _479 = _478 * _256;
      _480 = _474 * _256;
      _489 = mad(_465, _256, mad(_472, _479, ((((_480 * _256) * _477) + 1.0f) * _471)));
      _493 = mad(_465, _257, mad(_472, (_474 + (_478 * _257)), ((_471 * _474) * _479)));
      _497 = mad(_465, _258, mad(_472, (-0.0f - _257), (-0.0f - (_480 * _471))));
      _498 = (uint)((uint)(_425)) * (uint)(48271);
      _504 = _viewProjRelative[0].x;
      _505 = _viewProjRelative[1].x;
      _506 = _viewProjRelative[2].x;
      _507 = _viewProjRelative[3].x;
      _509 = _viewProjRelative[0].y;
      _510 = _viewProjRelative[1].y;
      _511 = _viewProjRelative[2].y;
      _512 = _viewProjRelative[3].y;
      _514 = _viewProjRelative[0].z;
      _515 = _viewProjRelative[1].z;
      _516 = _viewProjRelative[2].z;
      _517 = _viewProjRelative[3].z;
      _519 = _viewProjRelative[0].w;
      _520 = _viewProjRelative[1].w;
      _521 = _viewProjRelative[2].w;
      _522 = _viewProjRelative[3].w;
      _534 = mad(_516, _193, mad(_511, _192, (_506 * _191))) + _521;
      _538 = mad(_517, _193, mad(_512, _192, (_507 * _191))) + _522;
      _542 = (_489 * _405) + _191;
      _543 = (_493 * _405) + _192;
      _544 = (_497 * _405) + _193;
      _560 = mad(_517, _544, mad(_512, _543, (_507 * _542))) + _522;
      _561 = (mad(_514, _193, mad(_509, _192, (_504 * _191))) + _519) / _538;
      _562 = (mad(_515, _193, mad(_510, _192, (_505 * _191))) + _520) / _538;
      _563 = _534 / _538;
      _567 = ((mad(_514, _544, mad(_509, _543, (_504 * _542))) + _519) / _560) - _561;
      _568 = ((mad(_515, _544, mad(_510, _543, (_505 * _542))) + _520) / _560) - _562;
      _578 = max(0.125f, (1.0f / min(1.0f, (max((abs(_567) * _204), (abs(_568) * _205)) * 0.125f))));
      _579 = _578 * (((mad(_516, _544, mad(_511, _543, (_506 * _542))) + _521) / _560) - _563);
      _585 = _proj[2].z;
      _586 = _proj[3].z;
      _596 = (_567 * 0.0625f) * _578;
      _598 = (_568 * -0.0625f) * _578;
      _599 = _579 * 0.125f;
      _606 = max(((((float)((uint)((uint)(_498 & 16777215)))) * 1.4901161e-08f) + 0.01f), (1.0f / max((abs(_596) * _204), (abs(_598) * _205))));
      _615 = (((_561 * 0.5f) + 0.5f) + (_606 * _596));
      _616 = ((0.5f - (_562 * 0.5f)) + (_606 * _598));
      _617 = ((_606 * _599) + _563);
      _618 = 0.0f;
      _619 = 0.25f;
      _620 = 0;
      _621 = 0;
      _622 = 0.0f;
      while(true) {
        _628 = __3__36__0__0__g_depthStencil.Load(int3(((int)(_615 * _204)), ((int)(_616 * _205)), 0));  // [sem: _3__36__0__0__g_depthStencil_load]
        _633 = ((float)((uint)((uint)(_628.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _634 = ((uint)((uint)(_628.x)) >> 24) & 127;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _636 = select((_620 == 2), 1.2f, _619);
        _637 = _617 - _633;
        _639 = _nearFarProj.x;
        _641 = _639 / max(1e-07f, _633);
        _642 = (_405 * 0.125f) * _636;
        _645 = _641 - (_639 / max(1e-07f, _617));
        _646 = max(abs(_579), (_563 - ((mad(_585, _154, 0.0f) + _534) / (mad(_586, _154, 0.0f) + _538)))) * 0.0425f;
        bool __branch_chain_614;
        if (!(abs(_637 + _646) < _646)) {
          _662 = 0;
          __branch_chain_614 = true;
        } else {
          _659 = (_645 > select((_634 == 5), -0.08f, (-0.0f - max(0.03f, min((_641 * 0.5f), ((_641 * _641) * 0.01f))))));
          _660 = (int)(uint)(_659);
          if (!_659) {
            _662 = _660;
            __branch_chain_614 = true;
          } else {
            _680 = _660;
            _681 = _618;
            __branch_chain_614 = false;
          }
        }
        if (__branch_chain_614) {
          if (and((_618 == 0.0f), (_637 < 0.0f))) {
            _680 = _662;
            _681 = (-0.0f - _645);
          } else {
            if (_618 > 0.0f) {
              _672 = _642 * 1.5f;
              if (or((_618 < _672), (_637 > 0.0f))) {
                _680 = ((int)(uint)((int)((_618 - _672) < 0.0f)));
                _681 = 0.0f;
              } else {
                _680 = _662;
                _681 = _618;
              }
            } else {
              _680 = _662;
              _681 = _618;
            }
          }
        }
        if (!(_680 == 0)) {
          if (!(_634 == 66)) {
            _692 = _terrainNormalParams.z;
            _694 = select((_692 > 0.0f), 0.2f, 0.6f);
            if (or((_634 == 40), or((_634 == 19), (_634 == 107)))) {
              _705 = _694;
              _706 = max(0.1f, (1.0f - (_641 * 0.01f)));
            } else {
              _705 = _694;
              _706 = 1.0f;
            }
          } else {
            _705 = 0.6f;
            _706 = 1.0f;
          }
          _727 = ((int)((int)(uint)((int)((uint)((int)(_634) + (int)(-51)) < (uint)17))) | (int)(_621));
          // RenoDX: >>> [Patch: FoliageAORange] [Version: 1.16.00]
          // Description: Foliage stencil pixels can retain scene AO farther into the mid-distance. The feature-off and non-foliage paths route the exact native distance fade into the otherwise unchanged AO expression.
          float _renodxAODistanceFade = 1.0f - saturate(max((_641 + -100.0f), 0.0f) * 0.05f);
          if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_113 - 12) < 7u)) {
            _renodxAODistanceFade = 1.0f - saturate(max((_641 + -200.0f), 0.0f) * 0.005f);
          }
          _728 = saturate((saturate(1.0f - exp2(log2(_705) * max(_706, (((_642 * 20.0f) * (_renodxAODistanceFade)) / ((_641 * 0.2f) + 1.0f))))) * (1.0f - _622)) + _622);
          // RenoDX: <<< [Patch: FoliageAORange]
        } else {
          _727 = _621;
          _728 = _622;  // [sem: expr_sat]
        }
        [branch]
        if (!(_728 > 0.75f)) {
          _732 = (int)(uint)((int)(_727 != 0));
          _736 = (_636 * _596) + _615;
          _737 = (_636 * _598) + _616;
          _738 = (_636 * _599) + _617;
          _739 = _636 * 1.1f;
          _740 = (int)(_620) + (int)(1);
          if ((uint)_740 < (uint)8) {
            _615 = _736;
            _616 = _737;
            _617 = _738;
            _618 = _681;
            _619 = _739;
            _620 = _740;
            _621 = _732;
            _622 = _728;
            continue;
          } else {
            _743 = 0;
          }
        } else {
          _743 = _634;
        }
        break;
        break;
      }
      _744 = _489 + _422;
      _745 = _493 + _423;
      _746 = _497 + _424;
      _749 = saturate(saturate(_728 * 1.1f));  // [sem: expr_sat]
      _753 = select(((uint)((int)(_743) + (int)(-97)) < (uint)2), (_749 * 0.33f), _749);
      if (_113 == 15) {
        _759 = saturate(_753 * 2.0f);  // [sem: expr_sat]
      } else {
        _759 = _753;  // [sem: expr_sat]
      }
      _760 = 1.0f - _759;
      _761 = ((uint)_201 > (uint)16);
      _763 = ((uint)((int)(_743) + (int)(-51)) < (uint)17);
      _765 = select(and(_761, _763), 0.3f, _760);
      _769 = (_765 * _489) + _419;
      _770 = (_765 * _493) + _420;
      _771 = (_765 * _497) + _421;
      _772 = _426 + 1.0f;
      _773 = _489 - (_195 * _191);
      _774 = _493 - (_195 * _192);
      _775 = _497 - (_195 * _193);
      _777 = rsqrt(dot(float3(_773, _774, _775), float3(_773, _774, _775)));  // [sem: invLength]
      _782 = saturate(dot(float3(_256, _257, _258), float3((_777 * _773), (_777 * _774), (_777 * _775))));  // [sem: expr_sat]
      _785 = 1.0f - ((_782 * _782) * 0.35999995f);
      _787 = 0.20371833f / (_785 * _785);
      _789 = (_787 * _760) + _427;
      _790 = _787 + _428;
      _793 = or((((int)(_727) | (int)(_429)) != 0), _763);
      _794 = (int)(uint)(_793);
      _795 = (int)(_430) + (int)(1);
      if ((uint)_795 < (uint)_210) {
        _419 = _769;
        _420 = _770;
        _421 = _771;
        _422 = _744;
        _423 = _745;
        _424 = _746;
        _425 = _498;
        _426 = _772;
        _427 = _789;
        _428 = _790;
        _429 = _794;
        _430 = _795;
        continue;
      }
      break;
      break;
    }
    _409 = saturate(_789 / max(1e-06f, _790));  // [sem: expr_sat]
    _416 = sqrt(((_745 * _745) + (_744 * _744)) + (_746 * _746)) * _772;
    if (!(_416 == 0.0f)) {
      _799 = ((float)((uint)((uint)(_210)))) / _416;
      _804 = (_799 * _769);
      _805 = (_799 * _770);
      _806 = (_799 * _771);
    } else {
      _804 = _769;
      _805 = _770;
      _806 = _771;
    }
    _807 = select(_793, 1.0f, 0.0f);
    _global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(select(_793, (-0.0f - _154), _154)));
    _global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_804));
    _global_0[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_805));
    _global_0[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_806));
    _global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_256));
    _global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_257));
    _global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_258));
    _global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(SV_GroupThreadID.x) + (uint)((uint)(SV_GroupThreadID.y) * (uint)(16))) * (uint)(4))))), 1023u)] = (half)(half(_409));
    GroupMemoryBarrierWithGroupSync();
    if (_761) {
      _821 = 1.0f / ((_154 * 0.05f) + 1.0f);
      _825 = max((int)(0), (int)(((int)((uint)(SV_GroupThreadID.x) + (uint)(-2)))));
      _826 = max((int)(0), (int)(((int)((uint)(SV_GroupThreadID.y) + (uint)(-2)))));
      _829 = min((int)(15), (int)(((int)((uint)(SV_GroupThreadID.x) + (uint)(2)))));
      _830 = min((int)(15), (int)(((int)((uint)(SV_GroupThreadID.y) + (uint)(2)))));
      if (!((int)_826 > (int)_830)) {
        _848 = _409;
        _849 = _804;
        _850 = _805;
        _851 = _806;
        _852 = _807;
        _853 = 1.0f;
        _854 = _826;
        while(true) {
          _859 = _848;
          _860 = _849;
          _861 = _850;
          _862 = _851;
          _863 = _852;
          _864 = _853;
          if (!((int)_825 > (int)_829)) {
            _868 = _848;
            _869 = _849;
            _870 = _850;
            _871 = _851;
            _872 = _852;
            _873 = _853;
            _874 = _825;
            while(true) {
              _963 = _868;
              _964 = _869;
              _965 = _870;
              _966 = _871;
              _967 = _872;
              _968 = _873;
              if (and((_854 != (int)(SV_GroupThreadID.y)), (_874 != (int)(SV_GroupThreadID.x)))) {
                _884 = _global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_874)) + (uint)((uint)((uint)(_854)) * (uint)(16))) * (uint)(4))))), 1023u)];
                _930 = abs(_154 - float(abs(_884)));
                _944 = exp2((_821 * 32.0f) * log2(saturate(dot(float3(_256, _257, _258), float3(float(_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_874)) + (uint)((uint)((uint)(_854)) * (uint)(16))) * (uint)(4))))), 1023u)]), float(_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_874)) + (uint)((uint)((uint)(_854)) * (uint)(16))) * (uint)(4))))), 1023u)]), float(_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_874)) + (uint)((uint)((uint)(_854)) * (uint)(16))) * (uint)(4))))), 1023u)])))))) * exp2((_930 * _930) * select(_208, -1.442695e+06f, (_821 * -288.539f)));
                _963 = ((_944 * float(_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_874)) + (uint)((uint)((uint)(_854)) * (uint)(16))) * (uint)(4))))), 1023u)])) + _868);
                _964 = ((_944 * float(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_874)) + (uint)((uint)((uint)(_854)) * (uint)(16))) * (uint)(4))))), 1023u)])) + _869);
                _965 = ((_944 * float(_global_0[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_874)) + (uint)((uint)((uint)(_854)) * (uint)(16))) * (uint)(4))))), 1023u)])) + _870);
                _966 = ((_944 * float(_global_0[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_874)) + (uint)((uint)((uint)(_854)) * (uint)(16))) * (uint)(4))))), 1023u)])) + _871);
                _967 = ((_944 * ((float)((bool)(_884 < 0.0h)))) + _872);
                _968 = (_944 + _873);
              } else {
                _963 = _868;
                _964 = _869;
                _965 = _870;
                _966 = _871;
                _967 = _872;
                _968 = _873;
              }
              _969 = (int)(_874) + (int)(1);
              if ((int)_874 < (int)_829) {
                _868 = _963;
                _869 = _964;
                _870 = _965;
                _871 = _966;
                _872 = _967;
                _873 = _968;
                _874 = _969;
                continue;
              }
              _859 = _963;
              _860 = _964;
              _861 = _965;
              _862 = _966;
              _863 = _967;
              _864 = _968;
              break;
            }
          } else {
            _859 = _848;
            _860 = _849;
            _861 = _850;
            _862 = _851;
            _863 = _852;
            _864 = _853;
          }
          _865 = (int)(_854) + (int)(1);
          if ((int)_854 < (int)_830) {
            _848 = _859;
            _849 = _860;
            _850 = _861;
            _851 = _862;
            _852 = _863;
            _853 = _864;
            _854 = _865;
            continue;
          }
          _835 = _859;
          _836 = _860;
          _837 = _861;
          _838 = _862;
          _839 = _863;
          _840 = _864;
          break;
        }
      } else {
        _835 = _409;
        _836 = _804;
        _837 = _805;
        _838 = _806;
        _839 = _807;
        _840 = 1.0f;
      }
      _841 = 1.0f / _840;
      _972 = (_841 * _835);
      _973 = (_841 * _836);
      _974 = (_841 * _837);
      _975 = (_841 * _838);
      _976 = (_841 * _839);
    } else {
      _972 = _409;
      _973 = _804;
      _974 = _805;
      _975 = _806;
      _976 = _807;
    }
    _982 = sqrt(((_974 * _974) + (_973 * _973)) + (_975 * _975));
    if (!(_982 == 0.0f)) {
      _991 = (_973 / _982);
      _992 = (_974 / _982);
      _993 = (_975 / _982);
    } else {
      _991 = _256;
      _992 = _257;
      _993 = _258;
    }
    if (!_202) {
      _1002 = (1.0f - (saturate(1.0f - _976) * saturate(1.0f - _972)));
    } else {
      _1002 = 1.0f;
    }
    _1004 = _shadowAOParams.w;
    __3__38__0__1__g_bentConeResultUAV[int2(_58, _59)] = float4(((_991 * 0.5f) + 0.5f), ((_992 * 0.5f) + 0.5f), ((_993 * 0.5f) + 0.5f), saturate(1.0f - _982));
    _1016 = ((_1004 + _1002) - (_1004 * _1002));
    // RenoDX: >>> [Patch: FoliageAOBentConeVisibility] [Version: 1.16.00]
    // Description: After the AO solve, the native code softens bent-cone visibility toward white by blending with the global AO strength parameter, which washes out the contact occlusion that foliage relies on. When the foliage AO feature is enabled, this block blends foliage stencil pixels (stencil ids 12-18) back toward the unsoftened bent-cone visibility so downstream diffuse lighting receives stronger leaf and grass occlusion. The blend weight is the feature strength, so at strength 0 the value is the native softened result and non-foliage stencil ids are never touched.
    if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_113 - 12) < 7u)) {
      _1016 = lerp(_1016, _1002, FOLIAGE_AO_STRENGTH);
    }
    // RenoDX: <<< [Patch: FoliageAOBentConeVisibility]
    _1017 = _972;
  }
  __3__38__0__1__g_sceneAOResultUAV[int2(_58, _59)] = float2(_1016, _1017);
}
