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
  uint _44;
  uint _46;
  float _47;
  float _48;
  float _52;
  float _53;
  uint _55;
  int _57;
  float _60;
  int _61;
  uint _63;
  float _79;
  float _80;
  float _81;
  float _83;
  float _84;
  float _85;
  float _86;
  float _89;
  float _92;
  bool _94;
  float _168;
  float _177;
  float _203;
  float _204;
  float _205;
  int _349;
  float _356;
  float _371;
  float _372;
  float _373;
  float _374;
  float _375;
  float _376;
  int _377;
  float _378;
  float _379;
  float _380;
  int _381;
  int _382;
  float _571;
  float _572;
  float _573;
  float _574;
  float _575;
  int _576;
  int _577;
  float _578;
  int _619;
  int _637;
  float _638;
  float _662;
  float _663;
  int _684;
  float _685;
  int _700;
  float _716;
  float _761;
  float _762;
  float _763;
  float _778;
  float _779;
  float _780;
  float _789;
  float _803;
  float _804;
  float _97;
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
  float _119;
  float _120;
  float _121;
  float _122;
  float _138;
  float _139;
  float _140;
  float _141;
  float _143;
  int _148;
  int _149;
  bool _150;
  float _151;
  float _152;
  bool _155;
  int _157;
  int _158;
  float _160;
  float _163;
  int _169;
  float _196;
  float _198;
  uint _216;
  uint _224;
  uint _232;
  uint _240;
  uint _248;
  uint _256;
  uint _264;
  uint _272;
  uint _280;
  uint _288;
  uint _296;
  uint _304;
  uint _312;
  uint _320;
  uint _328;
  uint _336;
  float _352;
  float _357;
  float _361;
  float _368;
  float _385;
  float _390;
  float _391;
  float _416;
  float _417;
  float _420;
  float _423;
  float _424;
  float _426;
  float _429;
  float _430;
  float _431;
  float _432;
  float _441;
  float _445;
  float _449;
  uint _450;
  float _456;
  float _457;
  float _458;
  float _459;
  float _461;
  float _462;
  float _463;
  float _464;
  float _466;
  float _467;
  float _468;
  float _469;
  float _471;
  float _472;
  float _473;
  float _474;
  float _486;
  float _490;
  float _494;
  float _495;
  float _496;
  float _512;
  float _513;
  float _514;
  float _515;
  float _519;
  float _520;
  float _523;
  float _532;
  float _533;
  float _539;
  float _540;
  float _550;
  float _552;
  float _554;
  float _555;
  float _562;
  uint _584;
  float _589;
  int _590;
  float _592;
  float _593;
  float _595;
  float _597;
  float _598;
  float _601;
  float _603;
  bool _616;
  int _617;
  float _629;
  float _649;
  float _651;
  int _689;
  float _693;
  float _694;
  float _695;
  float _696;
  int _697;
  float _701;
  float _702;
  float _703;
  float _706;
  float _710;
  float _717;
  bool _720;
  float _722;
  float _726;
  float _727;
  float _728;
  float _729;
  float _730;
  float _731;
  float _732;
  float _734;
  float _739;
  float _742;
  float _744;
  float _746;
  float _747;
  bool _750;
  int _751;
  int _752;
  float _756;
  float _769;
  float _791;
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
  _44 = (uint)((uint)((uint)((int)((int)(_15) - (int)((int)(_16) << 1)) << 4)) + (uint)(SV_GroupThreadID.x)) + (uint)((uint)(((int)((uint)((uint)(_38)) << 5)) & 8160));
  _46 = (uint)((uint)((uint)((int)(_16) << 4)) + (uint)(SV_GroupThreadID.y)) + (uint)((uint)(((uint)((uint)(_38)) >> 3) & 8160));
  _47 = (float)((uint)((uint)(_44)));
  _48 = (float)((uint)((uint)(_46)));
  _52 = _bufferSizeAndInvSize.z;
  _53 = _bufferSizeAndInvSize.w;
  _55 = __3__36__0__0__g_depthStencil.Load(int3(_44, _46, 0));  // [sem: _3__36__0__0__g_depthStencil_load]
  _57 = (uint)((uint)(_55.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _60 = ((float)((uint)((uint)(_55.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _61 = _57 & 127;
  _63 = __3__36__0__0__g_sceneNormal.Load(int3(_44, _46, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
  _79 = min(1.0f, ((((float)((uint)((uint)(_63.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _80 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_63.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _81 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_63.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _83 = rsqrt(dot(float3(_79, _80, _81), float3(_79, _80, _81)));  // [sem: invLength]
  _84 = _83 * _79;
  _85 = _83 * _80;
  _86 = _83 * _81;
  _89 = ((_52 * 2.0f) * (_47 + 0.5f)) + -1.0f;
  _92 = 1.0f - ((_53 * 2.0f) * (_48 + 0.5f));
  _94 = (_60 == 1.0f);
  if (or((_60 < 1e-07f), _94)) {
    _97 = select(_94, 0.0f, 1.0f);
    _803 = _97;
    _804 = _97;
  } else {
    _100 = _nearFarProj.x;
    _101 = max(1e-07f, _60);
    _102 = _100 / _101;
    _104 = _invViewProjRelative[0].x;
    _105 = _invViewProjRelative[1].x;
    _106 = _invViewProjRelative[2].x;
    _107 = _invViewProjRelative[3].x;
    _109 = _invViewProjRelative[0].y;
    _110 = _invViewProjRelative[1].y;
    _111 = _invViewProjRelative[2].y;
    _112 = _invViewProjRelative[3].y;
    _114 = _invViewProjRelative[0].z;
    _115 = _invViewProjRelative[1].z;
    _116 = _invViewProjRelative[2].z;
    _117 = _invViewProjRelative[3].z;
    _119 = _invViewProjRelative[0].w;
    _120 = _invViewProjRelative[1].w;
    _121 = _invViewProjRelative[2].w;
    _122 = _invViewProjRelative[3].w;
    _138 = mad(_117, _101, mad(_112, _92, (_107 * _89))) + _122;
    _139 = (mad(_114, _101, mad(_109, _92, (_104 * _89))) + _119) / _138;
    _140 = (mad(_115, _101, mad(_110, _92, (_105 * _89))) + _120) / _138;
    _141 = (mad(_116, _101, mad(_111, _92, (_106 * _89))) + _121) / _138;
    _143 = rsqrt(dot(float3(_139, _140, _141), float3(_139, _140, _141)));  // [sem: invLength]
    _148 = _frameNumber.x;
    _149 = (int)(_61) + (int)(-51);
    _150 = ((uint)_149 < (uint)17);
    _151 = _bufferSizeAndInvSize.x;
    _152 = _bufferSizeAndInvSize.y;
    _155 = (_61 == 65);
    _157 = select(_155, 32, select(and(_150, (_102 < 4.0f)), 8, 4));
    _158 = select(_150, 8, 6);
    _160 = _screenPercentage.x;
    _163 = ((_52 * 16.0f) * _102) * _160;
    if (_150) {
      _168 = max(0.05f, _163);
    } else {
      _168 = (_163 * 4.0f);
    }
    _169 = _57 & 126;
    if (or(((_57 & 124) == 64), (_61 == 52))) {
      _177 = max(0.02f, _168);
    } else {
      _177 = _168;
    }
    if (and(or((_61 == 107), or((_61 == 18), or((_169 == 16), or((_169 == 12), or((_61 == 40), ((uint)((int)(_61) + (int)(-19)) < (uint)2)))))), (!_150))) {
      _196 = saturate(_102 * 0.02f) + _85;
      _198 = rsqrt(dot(float3(_84, _196, _86), float3(_84, _196, _86)));  // [sem: invLength]
      _203 = (_198 * _84);
      _204 = (_198 * _196);
      _205 = (_198 * _86);
    } else {
      _203 = _84;
      _204 = _85;
      _205 = _86;
    }
    _216 = (uint)((uint)((((int)((uint)((uint)((uint)(_148)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_148)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_148)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_48 * _151) + _47));
    _224 = (uint)((uint)((((int)((uint)((uint)((uint)(_216)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_216)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_216)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_148));
    _232 = (uint)((uint)((((int)((uint)((uint)((uint)(_224)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_224)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_224)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_216));
    _240 = (uint)((uint)((((int)((uint)((uint)((uint)(_232)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_232)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_232)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_224));
    _248 = (uint)((uint)((((int)((uint)((uint)((uint)(_240)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_240)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_240)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_232));
    _256 = (uint)((uint)((((int)((uint)((uint)((uint)(_248)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_248)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_248)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_240));
    _264 = (uint)((uint)((((int)((uint)((uint)((uint)(_256)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_256)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_256)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_248));
    _272 = (uint)((uint)((((int)((uint)((uint)((uint)(_264)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_264)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_264)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_256));
    _280 = (uint)((uint)((((int)((uint)((uint)((uint)(_272)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_272)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_272)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_264));
    _288 = (uint)((uint)((((int)((uint)((uint)((uint)(_280)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_280)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_280)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_272));
    _296 = (uint)((uint)((((int)((uint)((uint)((uint)(_288)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_288)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_288)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_280));
    _304 = (uint)((uint)((((int)((uint)((uint)((uint)(_296)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_296)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_296)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_288));
    _312 = (uint)((uint)((((int)((uint)((uint)((uint)(_304)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_304)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_304)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_296));
    _320 = (uint)((uint)((((int)((uint)((uint)((uint)(_312)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_312)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_312)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_304));
    _328 = (uint)((uint)((((int)((uint)((uint)((uint)(_320)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_320)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_320)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_312));
    _336 = (uint)((uint)((((int)((uint)((uint)((uint)(_328)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_328)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_328)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_320));
    if ((_328 & 16777215) == 0) {
      _349 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_336)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_336)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_336)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_328))));
    } else {
      _349 = _328;
    }
    if (!_150) {
      _352 = (float)((uint)((uint)(_158)));
      _356 = (_352 / (_352 + -1.5f));
    } else {
      _356 = 1.0f;
    }
    _357 = _356 * select(_155, 0.02f, _177);
    _371 = 0.0f;
    _372 = 0.0f;
    _373 = 0.0f;
    _374 = 0.0f;
    _375 = 0.0f;
    _376 = 0.0f;
    _377 = ((int)((uint)((uint)(_349)) * (uint)(48271)));
    _378 = 0.0f;
    _379 = 0.0f;
    _380 = 0.0f;
    _381 = 0;
    _382 = 0;
    while(true) {
      _385 = (float)((uint)((uint)(_148 & 63)));
      _390 = (_385 * 32.665f) + _47;
      _391 = (_385 * 11.815f) + _48;
      _416 = frac((frac(frac(dot(float2(_390, _391), float2(0.06711056f, 0.00583715f))) * 52.982918f) + ((float)((uint)((uint)(_382 & 3))))) * 0.25f) * 6.2831855f;
      _417 = sqrt(frac((frac(frac(dot(float2(((_390 + 17.0f) + (_385 * 5.588238f)), ((_391 + 31.0f) + (_385 * 3.173156f))), float2(0.06711056f, 0.00583715f))) * 52.982918f) + ((float)((uint)((uint)((_382 ^ ((int)((uint)((uint)((uint)(_46)) << 1) + (uint)((uint)(_44))))) & 3))))) * 0.25f));
      _420 = sqrt(1.0f - (_417 * _417));
      _423 = cos(_416) * _420;
      _424 = sin(_416) * _420;
      _426 = select((_205 >= 0.0f), 1.0f, -1.0f);
      _429 = -0.0f - (1.0f / (_426 + _205));
      _430 = _204 * _429;
      _431 = _430 * _203;
      _432 = _426 * _203;
      _441 = mad(_417, _203, mad(_424, _431, ((((_432 * _203) * _429) + 1.0f) * _423)));
      _445 = mad(_417, _204, mad(_424, (_426 + (_430 * _204)), ((_423 * _426) * _431)));
      _449 = mad(_417, _205, mad(_424, (-0.0f - _204), (-0.0f - (_432 * _423))));
      _450 = (uint)((uint)(_377)) * (uint)(48271);
      _456 = _viewProjRelative[0].x;
      _457 = _viewProjRelative[1].x;
      _458 = _viewProjRelative[2].x;
      _459 = _viewProjRelative[3].x;
      _461 = _viewProjRelative[0].y;
      _462 = _viewProjRelative[1].y;
      _463 = _viewProjRelative[2].y;
      _464 = _viewProjRelative[3].y;
      _466 = _viewProjRelative[0].z;
      _467 = _viewProjRelative[1].z;
      _468 = _viewProjRelative[2].z;
      _469 = _viewProjRelative[3].z;
      _471 = _viewProjRelative[0].w;
      _472 = _viewProjRelative[1].w;
      _473 = _viewProjRelative[2].w;
      _474 = _viewProjRelative[3].w;
      _486 = mad(_468, _141, mad(_463, _140, (_458 * _139))) + _473;
      _490 = mad(_469, _141, mad(_464, _140, (_459 * _139))) + _474;
      _494 = (_441 * _357) + _139;
      _495 = (_445 * _357) + _140;
      _496 = (_449 * _357) + _141;
      _512 = mad(_469, _496, mad(_464, _495, (_459 * _494))) + _474;
      _513 = (mad(_466, _141, mad(_461, _140, (_456 * _139))) + _471) / _490;
      _514 = (mad(_467, _141, mad(_462, _140, (_457 * _139))) + _472) / _490;
      _515 = _486 / _490;
      _519 = ((mad(_466, _496, mad(_461, _495, (_456 * _494))) + _471) / _512) - _513;
      _520 = ((mad(_467, _496, mad(_462, _495, (_457 * _494))) + _472) / _512) - _514;
      _523 = 1.0f / ((float)((uint)((uint)(_158))));
      _532 = max(_523, (1.0f / min(1.0f, (max((abs(_519) * _151), (abs(_520) * _152)) * _523))));
      _533 = _532 * (((mad(_468, _496, mad(_463, _495, (_458 * _494))) + _473) / _512) - _515);
      _539 = _proj[2].z;
      _540 = _proj[3].z;
      _550 = _532 * _523;
      _552 = (_519 * 0.5f) * _550;
      _554 = (_520 * -0.5f) * _550;
      _555 = _533 * _523;
      _562 = max(((((float)((uint)((uint)(_450 & 16777215)))) * 1.4901161e-08f) + 0.01f), (1.0f / max((abs(_552) * _151), (abs(_554) * _152))));
      _571 = (((_513 * 0.5f) + 0.5f) + (_562 * _552));
      _572 = ((0.5f - (_514 * 0.5f)) + (_562 * _554));
      _573 = ((_562 * _555) + _515);
      _574 = 0.0f;
      _575 = 0.25f;
      _576 = 0;
      _577 = 0;
      _578 = 0.0f;
      while(true) {
        _584 = __3__36__0__0__g_depthStencil.Load(int3(((int)(_571 * _151)), ((int)(_572 * _152)), 0));  // [sem: _3__36__0__0__g_depthStencil_load]
        _589 = ((float)((uint)((uint)(_584.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _590 = ((uint)((uint)(_584.x)) >> 24) & 127;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _592 = select((_576 == 2), 1.2f, _575);
        _593 = _573 - _589;
        _595 = _nearFarProj.x;
        _597 = _595 / max(1e-07f, _589);
        _598 = (_523 * _357) * _592;
        _601 = _597 - (_595 / max(1e-07f, _573));
        _603 = (max(abs(_533), (_515 - ((mad(_539, _102, 0.0f) + _486) / (mad(_540, _102, 0.0f) + _490)))) * 0.34f) * max(0.0625f, _523);
        bool __branch_chain_570;
        if (!(abs(_593 + _603) < _603)) {
          _619 = 0;
          __branch_chain_570 = true;
        } else {
          _616 = (_601 > select((_590 == 5), -0.08f, (-0.0f - max(0.03f, min((_597 * 0.5f), ((_597 * _597) * 0.01f))))));
          _617 = (int)(uint)(_616);
          if (!_616) {
            _619 = _617;
            __branch_chain_570 = true;
          } else {
            _637 = _617;
            _638 = _574;
            __branch_chain_570 = false;
          }
        }
        if (__branch_chain_570) {
          if (and((_574 == 0.0f), (_593 < 0.0f))) {
            _637 = _619;
            _638 = (-0.0f - _601);
          } else {
            if (_574 > 0.0f) {
              _629 = _598 * 1.5f;
              if (or((_574 < _629), (_593 > 0.0f))) {
                _637 = ((int)(uint)((int)((_574 - _629) < 0.0f)));
                _638 = 0.0f;
              } else {
                _637 = _619;
                _638 = _574;
              }
            } else {
              _637 = _619;
              _638 = _574;
            }
          }
        }
        if (!(_637 == 0)) {
          if (!(_590 == 66)) {
            _649 = _terrainNormalParams.z;
            _651 = select((_649 > 0.0f), 0.2f, 0.6f);
            if (or((_590 == 40), or((_590 == 19), (_590 == 107)))) {
              _662 = _651;
              _663 = max(0.1f, (1.0f - (_597 * 0.01f)));
            } else {
              _662 = _651;
              _663 = 1.0f;
            }
          } else {
            _662 = 0.6f;
            _663 = 1.0f;
          }
          _684 = ((int)((int)(uint)((int)((uint)((int)(_590) + (int)(-51)) < (uint)17))) | (int)(_577));
          // RenoDX: >>> [Patch: FoliageAORange] [Version: 1.16.00]
          // Description: Foliage stencil pixels can retain scene AO farther into the mid-distance. The feature-off and non-foliage paths route the exact native distance fade into the otherwise unchanged AO expression.
          float _renodxAODistanceFade = 1.0f - saturate(max((_597 + -100.0f), 0.0f) * 0.05f);
          if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_61 - 12) < 7u)) {
            _renodxAODistanceFade = 1.0f - saturate(max((_597 + -200.0f), 0.0f) * 0.005f);
          }
          _685 = saturate((saturate(1.0f - exp2(log2(_662) * max(_663, (((_598 * 20.0f) * (_renodxAODistanceFade)) / ((_597 * 0.2f) + 1.0f))))) * (1.0f - _578)) + _578);
          // RenoDX: <<< [Patch: FoliageAORange]
        } else {
          _684 = _577;
          _685 = _578;  // [sem: expr_sat]
        }
        [branch]
        if (!(_685 > 0.75f)) {
          _689 = (int)(uint)((int)(_684 != 0));
          _693 = (_592 * _552) + _571;
          _694 = (_592 * _554) + _572;
          _695 = (_592 * _555) + _573;
          _696 = _592 * 1.1f;
          _697 = (int)(_576) + (int)(1);
          if ((uint)_697 < (uint)_158) {
            _571 = _693;
            _572 = _694;
            _573 = _695;
            _574 = _638;
            _575 = _696;
            _576 = _697;
            _577 = _689;
            _578 = _685;
            continue;
          } else {
            _700 = 0;
          }
        } else {
          _700 = _590;
        }
        break;
        break;
      }
      _701 = _441 + _374;
      _702 = _445 + _375;
      _703 = _449 + _376;
      _706 = saturate(saturate(_685 * 1.1f));  // [sem: expr_sat]
      _710 = select(((uint)((int)(_700) + (int)(-97)) < (uint)2), (_706 * 0.33f), _706);
      if (_61 == 15) {
        _716 = saturate(_710 * 2.0f);  // [sem: expr_sat]
      } else {
        _716 = _710;  // [sem: expr_sat]
      }
      _717 = 1.0f - _716;
      _720 = ((uint)((int)(_700) + (int)(-51)) < (uint)17);
      _722 = select(and(((uint)_149 > (uint)16), _720), 0.3f, _717);
      _726 = (_722 * _441) + _371;
      _727 = (_722 * _445) + _372;
      _728 = (_722 * _449) + _373;
      _729 = _378 + 1.0f;
      _730 = _441 - (_143 * _139);
      _731 = _445 - (_143 * _140);
      _732 = _449 - (_143 * _141);
      _734 = rsqrt(dot(float3(_730, _731, _732), float3(_730, _731, _732)));  // [sem: invLength]
      _739 = saturate(dot(float3(_203, _204, _205), float3((_734 * _730), (_734 * _731), (_734 * _732))));  // [sem: expr_sat]
      _742 = 1.0f - ((_739 * _739) * 0.35999995f);
      _744 = 0.20371833f / (_742 * _742);
      _746 = (_744 * _717) + _379;
      _747 = _744 + _380;
      _750 = or((((int)(_684) | (int)(_381)) != 0), _720);
      _751 = (int)(uint)(_750);
      _752 = (int)(_382) + (int)(1);
      if ((uint)_752 < (uint)_157) {
        _371 = _726;
        _372 = _727;
        _373 = _728;
        _374 = _701;
        _375 = _702;
        _376 = _703;
        _377 = _450;
        _378 = _729;
        _379 = _746;
        _380 = _747;
        _381 = _751;
        _382 = _752;
        continue;
      }
      break;
      break;
    }
    _361 = saturate(_746 / max(1e-06f, _747));  // [sem: expr_sat]
    _368 = sqrt(((_702 * _702) + (_701 * _701)) + (_703 * _703)) * _729;
    if (!(_368 == 0.0f)) {
      _756 = ((float)((uint)((uint)(_157)))) / _368;
      _761 = (_756 * _726);
      _762 = (_756 * _727);
      _763 = (_756 * _728);
    } else {
      _761 = _726;
      _762 = _727;
      _763 = _728;
    }
    _769 = sqrt(((_762 * _762) + (_761 * _761)) + (_763 * _763));
    if (!(_769 == 0.0f)) {
      _778 = (_761 / _769);
      _779 = (_762 / _769);
      _780 = (_763 / _769);
    } else {
      _778 = _203;
      _779 = _204;
      _780 = _205;
    }
    if (!_150) {
      _789 = (1.0f - (saturate(select(_750, 0.0f, 1.0f)) * saturate(1.0f - _361)));
    } else {
      _789 = 1.0f;
    }
    _791 = _shadowAOParams.w;
    __3__38__0__1__g_bentConeResultUAV[int2(_44, _46)] = float4(((_778 * 0.5f) + 0.5f), ((_779 * 0.5f) + 0.5f), ((_780 * 0.5f) + 0.5f), saturate(1.0f - _769));
    _803 = ((_791 + _789) - (_791 * _789));
    // RenoDX: >>> [Patch: FoliageAOBentConeVisibility] [Version: 1.16.00]
    // Description: After the AO solve, the native code softens bent-cone visibility toward white by blending with the global AO strength parameter, which washes out the contact occlusion that foliage relies on. When the foliage AO feature is enabled, this block blends foliage stencil pixels (stencil ids 12-18) back toward the unsoftened bent-cone visibility so downstream diffuse lighting receives stronger leaf and grass occlusion. The blend weight is the feature strength, so at strength 0 the value is the native softened result and non-foliage stencil ids are never touched.
    if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_61 - 12) < 7u)) {
      _803 = lerp(_803, _789, FOLIAGE_AO_STRENGTH);
    }
    // RenoDX: <<< [Patch: FoliageAOBentConeVisibility]
    _804 = _361;
  }
  __3__38__0__1__g_sceneAOResultUAV[int2(_44, _46)] = float2(_803, _804);
}
