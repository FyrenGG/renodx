// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared options and helpers used by this shader's RenoDX patches. This dependency-only prefix adds no native executable statement; removing it restores the native shader body byte-for-byte.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t24, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t23, space36);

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
  float _192;
  float _201;
  float _227;
  float _228;
  float _229;
  int _373;
  float _394;
  float _395;
  float _396;
  float _397;
  float _398;
  float _399;
  int _400;
  float _401;
  float _402;
  float _403;
  int _404;
  int _405;
  float _571;
  float _572;
  float _573;
  float _574;
  float _575;
  int _576;
  int _577;
  float _578;
  int _618;
  int _636;
  float _637;
  float _661;
  float _662;
  int _683;
  float _684;
  int _699;
  float _715;
  float _760;
  float _761;
  float _762;
  float _777;
  float _778;
  float _779;
  float _788;
  float _802;
  float _803;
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
  float _153;
  float _164;
  float _165;
  float _170;
  bool _176;
  bool _177;
  int _179;
  float _184;
  float _187;
  int _193;
  float _220;
  float _222;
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
  uint _344;
  uint _352;
  uint _360;
  uint _374;
  float _380;
  float _384;
  float _391;
  int _408;
  float _420;
  float _421;
  float _424;
  float _427;
  float _428;
  float _430;
  float _433;
  float _434;
  float _435;
  float _436;
  float _445;
  float _449;
  float _453;
  uint _454;
  float _460;
  float _461;
  float _462;
  float _463;
  float _465;
  float _466;
  float _467;
  float _468;
  float _470;
  float _471;
  float _472;
  float _473;
  float _475;
  float _476;
  float _477;
  float _478;
  float _490;
  float _494;
  float _498;
  float _499;
  float _500;
  float _516;
  float _517;
  float _518;
  float _519;
  float _523;
  float _524;
  float _534;
  float _535;
  float _541;
  float _542;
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
  float _602;
  bool _615;
  int _616;
  float _628;
  float _648;
  float _650;
  int _688;
  float _692;
  float _693;
  float _694;
  float _695;
  int _696;
  float _700;
  float _701;
  float _702;
  float _705;
  float _709;
  float _716;
  bool _719;
  float _721;
  float _725;
  float _726;
  float _727;
  float _728;
  float _729;
  float _730;
  float _731;
  float _733;
  float _738;
  float _741;
  float _743;
  float _745;
  float _746;
  bool _749;
  int _750;
  int _751;
  float _755;
  float _768;
  float _790;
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
    _802 = _97;
    _803 = _97;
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
    _153 = (float)((uint)((uint)(_148)));
    _164 = (frac(((_153 * 92.0f) + _47) * 0.0078125f) * 128.0f) + -64.34062f;
    _165 = (frac(((_153 * 71.0f) + _48) * 0.0078125f) * 128.0f) + -72.46562f;
    _170 = frac(dot(float3((_164 * _164), (_165 * _165), (_165 * _164)), float3(20.390625f, 60.703125f, 2.4281209f)));
    _176 = and(_150, (_102 < 4.0f));
    _177 = (_61 == 65);
    _179 = select(_177, 32, select(_176, 8, 4));
    _184 = _screenPercentage.x;
    _187 = ((_52 * 16.0f) * _102) * _184;
    if (_150) {
      _192 = max(0.05f, _187);
    } else {
      _192 = (_187 * 4.0f);
    }
    _193 = _57 & 126;
    if (or(((_57 & 124) == 64), (_61 == 52))) {
      _201 = max(0.02f, _192);
    } else {
      _201 = _192;
    }
    if (and(or((_61 == 107), or((_61 == 18), or((_193 == 16), or((_193 == 12), or((_61 == 40), ((uint)((int)(_61) + (int)(-19)) < (uint)2)))))), (!_150))) {
      _220 = saturate(_102 * 0.02f) + _85;
      _222 = rsqrt(dot(float3(_84, _220, _86), float3(_84, _220, _86)));  // [sem: invLength]
      _227 = (_222 * _84);
      _228 = (_222 * _220);
      _229 = (_222 * _86);
    } else {
      _227 = _84;
      _228 = _85;
      _229 = _86;
    }
    _240 = (uint)((uint)((((int)((uint)((uint)((uint)(_148)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_148)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_148)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_48 * _151) + _47));
    _248 = (uint)((uint)((((int)((uint)((uint)((uint)(_240)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_240)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_240)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_148));
    _256 = (uint)((uint)((((int)((uint)((uint)((uint)(_248)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_248)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_248)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_240));
    _264 = (uint)((uint)((((int)((uint)((uint)((uint)(_256)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_256)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_256)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_248));
    _272 = (uint)((uint)((((int)((uint)((uint)((uint)(_264)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_264)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_264)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_256));
    _280 = (uint)((uint)((((int)((uint)((uint)((uint)(_272)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_272)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_272)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_264));
    _288 = (uint)((uint)((((int)((uint)((uint)((uint)(_280)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_280)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_280)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_272));
    _296 = (uint)((uint)((((int)((uint)((uint)((uint)(_288)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_288)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_288)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_280));
    _304 = (uint)((uint)((((int)((uint)((uint)((uint)(_296)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_296)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_296)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_288));
    _312 = (uint)((uint)((((int)((uint)((uint)((uint)(_304)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_304)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_304)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_296));
    _320 = (uint)((uint)((((int)((uint)((uint)((uint)(_312)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_312)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_312)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_304));
    _328 = (uint)((uint)((((int)((uint)((uint)((uint)(_320)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_320)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_320)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_312));
    _336 = (uint)((uint)((((int)((uint)((uint)((uint)(_328)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_328)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_328)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_320));
    _344 = (uint)((uint)((((int)((uint)((uint)((uint)(_336)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_336)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_336)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_328));
    _352 = (uint)((uint)((((int)((uint)((uint)((uint)(_344)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_344)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_344)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_336));
    _360 = (uint)((uint)((((int)((uint)((uint)((uint)(_352)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_352)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_352)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_344));
    if ((_352 & 16777215) == 0) {
      _373 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_360)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_360)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_360)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_352))));
    } else {
      _373 = _352;
    }
    _374 = (uint)((uint)(_373)) * (uint)(48271);
    _380 = select(_177, 0.02f, _201) * select(_150, 1.0f, 1.2307693f);
    _394 = 0.0f;
    _395 = 0.0f;
    _396 = 0.0f;
    _397 = 0.0f;
    _398 = 0.0f;
    _399 = 0.0f;
    _400 = _374;
    _401 = 0.0f;
    _402 = 0.0f;
    _403 = 0.0f;
    _404 = 0;
    _405 = 0;
    while(true) {
      _408 = ((int)((uint)((uint)((uint)(_405)) * (uint)((uint)((int)max((uint)(1), (uint)(select(_177, 0, select(_176, 3, 7))))))) + (uint)((uint)(((float)((uint)((uint)(_374 & 16777215)))) * 1.5258193e-05f)))) & 31;
      _420 = frac((((float)((uint)((uint)(_408)))) * 0.03125f) + (((float)((uint)((uint)(((int)((uint)(_170 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f)) * 6.2831855f;
      _421 = sqrt(((float)((uint)((uint)(reversebits(_408) ^ ((int)((uint)(_170 * 2.8747837e+08f))))))) * 2.3283064e-10f);
      _424 = sqrt(1.0f - (_421 * _421));
      _427 = cos(_420) * _424;
      _428 = sin(_420) * _424;
      _430 = select((_229 >= 0.0f), 1.0f, -1.0f);
      _433 = -0.0f - (1.0f / (_430 + _229));
      _434 = _228 * _433;
      _435 = _434 * _227;
      _436 = _430 * _227;
      _445 = mad(_421, _227, mad(_428, _435, ((((_436 * _227) * _433) + 1.0f) * _427)));
      _449 = mad(_421, _228, mad(_428, (_430 + (_434 * _228)), ((_427 * _430) * _435)));
      _453 = mad(_421, _229, mad(_428, (-0.0f - _228), (-0.0f - (_436 * _427))));
      _454 = (uint)((uint)(_400)) * (uint)(48271);
      _460 = _viewProjRelative[0].x;
      _461 = _viewProjRelative[1].x;
      _462 = _viewProjRelative[2].x;
      _463 = _viewProjRelative[3].x;
      _465 = _viewProjRelative[0].y;
      _466 = _viewProjRelative[1].y;
      _467 = _viewProjRelative[2].y;
      _468 = _viewProjRelative[3].y;
      _470 = _viewProjRelative[0].z;
      _471 = _viewProjRelative[1].z;
      _472 = _viewProjRelative[2].z;
      _473 = _viewProjRelative[3].z;
      _475 = _viewProjRelative[0].w;
      _476 = _viewProjRelative[1].w;
      _477 = _viewProjRelative[2].w;
      _478 = _viewProjRelative[3].w;
      _490 = mad(_472, _141, mad(_467, _140, (_462 * _139))) + _477;
      _494 = mad(_473, _141, mad(_468, _140, (_463 * _139))) + _478;
      _498 = (_445 * _380) + _139;
      _499 = (_449 * _380) + _140;
      _500 = (_453 * _380) + _141;
      _516 = mad(_473, _500, mad(_468, _499, (_463 * _498))) + _478;
      _517 = (mad(_470, _141, mad(_465, _140, (_460 * _139))) + _475) / _494;
      _518 = (mad(_471, _141, mad(_466, _140, (_461 * _139))) + _476) / _494;
      _519 = _490 / _494;
      _523 = ((mad(_470, _500, mad(_465, _499, (_460 * _498))) + _475) / _516) - _517;
      _524 = ((mad(_471, _500, mad(_466, _499, (_461 * _498))) + _476) / _516) - _518;
      _534 = max(0.125f, (1.0f / min(1.0f, (max((abs(_523) * _151), (abs(_524) * _152)) * 0.125f))));
      _535 = _534 * (((mad(_472, _500, mad(_467, _499, (_462 * _498))) + _477) / _516) - _519);
      _541 = _proj[2].z;
      _542 = _proj[3].z;
      _552 = (_523 * 0.0625f) * _534;
      _554 = (_524 * -0.0625f) * _534;
      _555 = _535 * 0.125f;
      _562 = max(((((float)((uint)((uint)(_454 & 16777215)))) * 1.4901161e-08f) + 0.01f), (1.0f / max((abs(_552) * _151), (abs(_554) * _152))));
      _571 = (((_517 * 0.5f) + 0.5f) + (_562 * _552));
      _572 = ((0.5f - (_518 * 0.5f)) + (_562 * _554));
      _573 = ((_562 * _555) + _519);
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
        _598 = (_380 * 0.125f) * _592;
        _601 = _597 - (_595 / max(1e-07f, _573));
        _602 = max(abs(_535), (_519 - ((mad(_541, _102, 0.0f) + _490) / (mad(_542, _102, 0.0f) + _494)))) * 0.0425f;
        bool __branch_chain_570;
        if (!(abs(_593 + _602) < _602)) {
          _618 = 0;
          __branch_chain_570 = true;
        } else {
          _615 = (_601 > select((_590 == 5), -0.08f, (-0.0f - max(0.03f, min((_597 * 0.5f), ((_597 * _597) * 0.01f))))));
          _616 = (int)(uint)(_615);
          if (!_615) {
            _618 = _616;
            __branch_chain_570 = true;
          } else {
            _636 = _616;
            _637 = _574;
            __branch_chain_570 = false;
          }
        }
        if (__branch_chain_570) {
          if (and((_574 == 0.0f), (_593 < 0.0f))) {
            _636 = _618;
            _637 = (-0.0f - _601);
          } else {
            if (_574 > 0.0f) {
              _628 = _598 * 1.5f;
              if (or((_574 < _628), (_593 > 0.0f))) {
                _636 = ((int)(uint)((int)((_574 - _628) < 0.0f)));
                _637 = 0.0f;
              } else {
                _636 = _618;
                _637 = _574;
              }
            } else {
              _636 = _618;
              _637 = _574;
            }
          }
        }
        if (!(_636 == 0)) {
          if (!(_590 == 66)) {
            _648 = _terrainNormalParams.z;
            _650 = select((_648 > 0.0f), 0.2f, 0.6f);
            if (or((_590 == 40), or((_590 == 19), (_590 == 107)))) {
              _661 = _650;
              _662 = max(0.1f, (1.0f - (_597 * 0.01f)));
            } else {
              _661 = _650;
              _662 = 1.0f;
            }
          } else {
            _661 = 0.6f;
            _662 = 1.0f;
          }
          _683 = ((int)((int)(uint)((int)((uint)((int)(_590) + (int)(-51)) < (uint)17))) | (int)(_577));
          // [sem: expr_sat]
          // RenoDX: >>> [Patch: FoliageAORange] [Version: 1.16.00]
          // Description: Foliage stencil pixels can retain scene AO farther into the mid-distance. The feature-off and non-foliage paths route the exact native distance fade into the otherwise unchanged AO expression.
          float _renodxAODistanceFade = 1.0f - saturate(max((_597 + -100.0f), 0.0f) * 0.05f);
          if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_61 - 12) < 7u)) {
            _renodxAODistanceFade = 1.0f - saturate(max((_597 + -200.0f), 0.0f) * 0.005f);
          }
          _684 = saturate((saturate(1.0f - exp2(log2(_661) * max(_662, (((_598 * 20.0f) * (_renodxAODistanceFade)) / ((_597 * 0.2f) + 1.0f))))) * (1.0f - _578)) + _578);
          // RenoDX: <<< [Patch: FoliageAORange]
        } else {
          _683 = _577;
          _684 = _578;  // [sem: expr_sat]
        }
        [branch]
        if (!(_684 > 0.75f)) {
          _688 = (int)(uint)((int)(_683 != 0));
          _692 = (_592 * _552) + _571;
          _693 = (_592 * _554) + _572;
          _694 = (_592 * _555) + _573;
          _695 = _592 * 1.1f;
          _696 = (int)(_576) + (int)(1);
          if ((uint)_696 < (uint)8) {
            _571 = _692;
            _572 = _693;
            _573 = _694;
            _574 = _637;
            _575 = _695;
            _576 = _696;
            _577 = _688;
            _578 = _684;
            continue;
          } else {
            _699 = 0;
          }
        } else {
          _699 = _590;
        }
        break;
        break;
      }
      _700 = _445 + _397;
      _701 = _449 + _398;
      _702 = _453 + _399;
      _705 = saturate(saturate(_684 * 1.1f));  // [sem: expr_sat]
      _709 = select(((uint)((int)(_699) + (int)(-97)) < (uint)2), (_705 * 0.33f), _705);
      if (_61 == 15) {
        _715 = saturate(_709 * 2.0f);  // [sem: expr_sat]
      } else {
        _715 = _709;  // [sem: expr_sat]
      }
      _716 = 1.0f - _715;
      _719 = ((uint)((int)(_699) + (int)(-51)) < (uint)17);
      _721 = select(and(((uint)_149 > (uint)16), _719), 0.3f, _716);
      _725 = (_721 * _445) + _394;
      _726 = (_721 * _449) + _395;
      _727 = (_721 * _453) + _396;
      _728 = _401 + 1.0f;
      _729 = _445 - (_143 * _139);
      _730 = _449 - (_143 * _140);
      _731 = _453 - (_143 * _141);
      _733 = rsqrt(dot(float3(_729, _730, _731), float3(_729, _730, _731)));  // [sem: invLength]
      _738 = saturate(dot(float3(_227, _228, _229), float3((_733 * _729), (_733 * _730), (_733 * _731))));  // [sem: expr_sat]
      _741 = 1.0f - ((_738 * _738) * 0.35999995f);
      _743 = 0.20371833f / (_741 * _741);
      _745 = (_743 * _716) + _402;
      _746 = _743 + _403;
      _749 = or((((int)(_683) | (int)(_404)) != 0), _719);
      _750 = (int)(uint)(_749);
      _751 = (int)(_405) + (int)(1);
      if ((uint)_751 < (uint)_179) {
        _394 = _725;
        _395 = _726;
        _396 = _727;
        _397 = _700;
        _398 = _701;
        _399 = _702;
        _400 = _454;
        _401 = _728;
        _402 = _745;
        _403 = _746;
        _404 = _750;
        _405 = _751;
        continue;
      }
      break;
      break;
    }
    _384 = saturate(_745 / max(1e-06f, _746));  // [sem: expr_sat]
    _391 = sqrt(((_701 * _701) + (_700 * _700)) + (_702 * _702)) * _728;
    if (!(_391 == 0.0f)) {
      _755 = ((float)((uint)((uint)(_179)))) / _391;
      _760 = (_755 * _725);
      _761 = (_755 * _726);
      _762 = (_755 * _727);
    } else {
      _760 = _725;
      _761 = _726;
      _762 = _727;
    }
    _768 = sqrt(((_761 * _761) + (_760 * _760)) + (_762 * _762));
    if (!(_768 == 0.0f)) {
      _777 = (_760 / _768);
      _778 = (_761 / _768);
      _779 = (_762 / _768);
    } else {
      _777 = _227;
      _778 = _228;
      _779 = _229;
    }
    if (!_150) {
      _788 = (1.0f - (saturate(select(_749, 0.0f, 1.0f)) * saturate(1.0f - _384)));
    } else {
      _788 = 1.0f;
    }
    _790 = _shadowAOParams.w;
    __3__38__0__1__g_bentConeResultUAV[int2(_44, _46)] = float4(((_777 * 0.5f) + 0.5f), ((_778 * 0.5f) + 0.5f), ((_779 * 0.5f) + 0.5f), saturate(1.0f - _768));
    _802 = ((_790 + _788) - (_790 * _788));
    // RenoDX: >>> [Patch: FoliageAOBentConeVisibility] [Version: 1.16.00]
    // Description: After the AO solve, the native code softens bent-cone visibility toward white by blending with the global AO strength parameter, which washes out the contact occlusion that foliage relies on. When the foliage AO feature is enabled, this block blends foliage stencil pixels (stencil ids 12-18) back toward the unsoftened bent-cone visibility so downstream diffuse lighting receives stronger leaf and grass occlusion. The blend weight is the feature strength, so at strength 0 the value is the native softened result and non-foliage stencil ids are never touched.
    if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_61 - 12) < 7u)) {
      _802 = lerp(_802, _788, FOLIAGE_AO_STRENGTH);
    }
    // RenoDX: <<< [Patch: FoliageAOBentConeVisibility]
    _803 = _384;
  }
  __3__38__0__1__g_sceneAOResultUAV[int2(_44, _46)] = float2(_802, _803);
}
