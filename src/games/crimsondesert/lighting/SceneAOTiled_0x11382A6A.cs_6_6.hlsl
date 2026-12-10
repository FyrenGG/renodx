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
  uint _45;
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
  float _168;
  float _177;
  float _203;
  float _204;
  float _205;
  int _351;
  float _368;
  float _369;
  float _370;
  float _371;
  float _372;
  float _373;
  int _374;
  float _375;
  float _376;
  float _377;
  int _378;
  int _379;
  float _563;
  float _564;
  float _565;
  float _566;
  float _567;
  int _568;
  int _569;
  float _570;
  int _610;
  int _628;
  float _629;
  float _653;
  float _654;
  int _675;
  float _676;
  int _691;
  float _707;
  float _752;
  float _753;
  float _754;
  float _769;
  float _770;
  float _771;
  float _780;
  float _794;
  float _795;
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
  bool _156;
  int _158;
  float _160;
  float _163;
  int _169;
  float _196;
  float _198;
  float _206;
  float _208;
  uint _218;
  uint _226;
  uint _234;
  uint _242;
  uint _250;
  uint _258;
  uint _266;
  uint _274;
  uint _282;
  uint _290;
  uint _298;
  uint _306;
  uint _314;
  uint _322;
  uint _330;
  uint _338;
  float _354;
  float _358;
  float _365;
  float _382;
  float _387;
  float _388;
  float _412;
  float _413;
  float _416;
  float _419;
  float _420;
  float _422;
  float _425;
  float _426;
  float _427;
  float _428;
  float _437;
  float _441;
  float _445;
  uint _446;
  float _452;
  float _453;
  float _454;
  float _455;
  float _457;
  float _458;
  float _459;
  float _460;
  float _462;
  float _463;
  float _464;
  float _465;
  float _467;
  float _468;
  float _469;
  float _470;
  float _482;
  float _486;
  float _490;
  float _491;
  float _492;
  float _508;
  float _509;
  float _510;
  float _511;
  float _515;
  float _516;
  float _526;
  float _527;
  float _533;
  float _534;
  float _544;
  float _546;
  float _547;
  float _554;
  uint _576;
  float _581;
  int _582;
  float _584;
  float _585;
  float _587;
  float _589;
  float _590;
  float _593;
  float _594;
  bool _607;
  int _608;
  float _620;
  float _640;
  float _642;
  int _680;
  float _684;
  float _685;
  float _686;
  float _687;
  int _688;
  float _692;
  float _693;
  float _694;
  float _697;
  float _701;
  float _708;
  bool _711;
  float _713;
  float _717;
  float _718;
  float _719;
  float _720;
  float _721;
  float _722;
  float _723;
  float _725;
  float _730;
  float _733;
  float _735;
  float _737;
  float _738;
  bool _741;
  int _742;
  int _743;
  float _747;
  float _760;
  float _782;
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
  _45 = (uint)((uint)(_38)) << 1;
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
  _93 = 1.0f - ((_54 * 2.0f) * (((float)((uint)((uint)((int)(_45) | (int)(((uint)((uint)(_40)) >> 1) & 1))))) + 0.5f));
  _95 = (_64 == 1.0f);
  if (or((_64 < 1e-07f), _95)) {
    _98 = select(_95, 0.0f, 1.0f);
    _794 = _98;
    _795 = _98;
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
    _156 = (_65 == 65);
    _158 = select(_156, 32, select(and(_149, (_103 < 4.0f)), 8, 4));
    _160 = _screenPercentage.x;
    _163 = ((_53 * 16.0f) * _103) * _160;
    if (_149) {
      _168 = max(0.05f, _163);
    } else {
      _168 = (_163 * 4.0f);
    }
    _169 = _61 & 126;
    if (or(((_61 & 124) == 64), (_65 == 52))) {
      _177 = max(0.02f, _168);
    } else {
      _177 = _168;
    }
    if (and(or((_65 == 107), or((_65 == 18), or((_169 == 16), or((_169 == 12), or((_65 == 40), ((uint)((int)(_65) + (int)(-19)) < (uint)2)))))), (!_149))) {
      _196 = saturate(_103 * 0.02f) + _86;
      _198 = rsqrt(dot(float3(_85, _196, _87), float3(_85, _196, _87)));  // [sem: invLength]
      _203 = (_198 * _85);
      _204 = (_198 * _196);
      _205 = (_198 * _87);
    } else {
      _203 = _85;
      _204 = _86;
      _205 = _87;
    }
    _206 = (float)((uint)((uint)(_56)));
    _208 = (float)((uint)((uint)(_55)));
    _218 = (uint)((uint)((_152 * _206) + _208)) + (uint)((uint)((((int)((uint)((uint)((uint)(_40)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_40)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_40)) >> 5) + (int)(-939442524))));
    _226 = (uint)((uint)((((int)((uint)((uint)((uint)(_218)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_218)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_218)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_40));
    _234 = (uint)((uint)((((int)((uint)((uint)((uint)(_226)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_226)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_226)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_218));
    _242 = (uint)((uint)((((int)((uint)((uint)((uint)(_234)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_234)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_234)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_226));
    _250 = (uint)((uint)((((int)((uint)((uint)((uint)(_242)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_242)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_242)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_234));
    _258 = (uint)((uint)((((int)((uint)((uint)((uint)(_250)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_250)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_250)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_242));
    _266 = (uint)((uint)((((int)((uint)((uint)((uint)(_258)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_258)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_258)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_250));
    _274 = (uint)((uint)((((int)((uint)((uint)((uint)(_266)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_266)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_266)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_258));
    _282 = (uint)((uint)((((int)((uint)((uint)((uint)(_274)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_274)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_274)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_266));
    _290 = (uint)((uint)((((int)((uint)((uint)((uint)(_282)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_282)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_282)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_274));
    _298 = (uint)((uint)((((int)((uint)((uint)((uint)(_290)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_290)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_290)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_282));
    _306 = (uint)((uint)((((int)((uint)((uint)((uint)(_298)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_298)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_298)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_290));
    _314 = (uint)((uint)((((int)((uint)((uint)((uint)(_306)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_306)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_306)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_298));
    _322 = (uint)((uint)((((int)((uint)((uint)((uint)(_314)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_314)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_314)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_306));
    _330 = (uint)((uint)((((int)((uint)((uint)((uint)(_322)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_322)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_322)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_314));
    _338 = (uint)((uint)((((int)((uint)((uint)((uint)(_330)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_330)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_330)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_322));
    if ((_330 & 16777215) == 0) {
      _351 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_338)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_338)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_338)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_330))));
    } else {
      _351 = _330;
    }
    _354 = select(_156, 0.02f, _177) * select(_149, 1.0f, 1.2307693f);
    _368 = 0.0f;
    _369 = 0.0f;
    _370 = 0.0f;
    _371 = 0.0f;
    _372 = 0.0f;
    _373 = 0.0f;
    _374 = ((int)((uint)((uint)(_351)) * (uint)(48271)));
    _375 = 0.0f;
    _376 = 0.0f;
    _377 = 0.0f;
    _378 = 0;
    _379 = 0;
    while(true) {
      _382 = (float)((uint)((uint)(_40 & 63)));
      _387 = _208 + (_382 * 32.665f);
      _388 = _206 + (_382 * 11.815f);
      _412 = frac((frac(frac(dot(float2(_387, _388), float2(0.06711056f, 0.00583715f))) * 52.982918f) + ((float)((uint)((uint)(_379 & 3))))) * 0.25f) * 6.2831855f;
      _413 = sqrt(frac((frac(frac(dot(float2(((_387 + 17.0f) + (_382 * 5.588238f)), ((_388 + 31.0f) + (_382 * 3.173156f))), float2(0.06711056f, 0.00583715f))) * 52.982918f) + ((float)((uint)((uint)((_379 ^ ((int)((uint)((uint)(_45)) + (uint)((uint)(_37))))) & 3))))) * 0.25f));
      _416 = sqrt(1.0f - (_413 * _413));
      _419 = cos(_412) * _416;
      _420 = sin(_412) * _416;
      _422 = select((_205 >= 0.0f), 1.0f, -1.0f);
      _425 = -0.0f - (1.0f / (_422 + _205));
      _426 = _204 * _425;
      _427 = _426 * _203;
      _428 = _422 * _203;
      _437 = mad(_413, _203, mad(_420, _427, ((((_428 * _203) * _425) + 1.0f) * _419)));
      _441 = mad(_413, _204, mad(_420, (_422 + (_426 * _204)), ((_419 * _422) * _427)));
      _445 = mad(_413, _205, mad(_420, (-0.0f - _204), (-0.0f - (_428 * _419))));
      _446 = (uint)((uint)(_374)) * (uint)(48271);
      _452 = _viewProjRelative[0].x;
      _453 = _viewProjRelative[1].x;
      _454 = _viewProjRelative[2].x;
      _455 = _viewProjRelative[3].x;
      _457 = _viewProjRelative[0].y;
      _458 = _viewProjRelative[1].y;
      _459 = _viewProjRelative[2].y;
      _460 = _viewProjRelative[3].y;
      _462 = _viewProjRelative[0].z;
      _463 = _viewProjRelative[1].z;
      _464 = _viewProjRelative[2].z;
      _465 = _viewProjRelative[3].z;
      _467 = _viewProjRelative[0].w;
      _468 = _viewProjRelative[1].w;
      _469 = _viewProjRelative[2].w;
      _470 = _viewProjRelative[3].w;
      _482 = mad(_464, _142, mad(_459, _141, (_454 * _140))) + _469;
      _486 = mad(_465, _142, mad(_460, _141, (_455 * _140))) + _470;
      _490 = (_437 * _354) + _140;
      _491 = (_441 * _354) + _141;
      _492 = (_445 * _354) + _142;
      _508 = mad(_465, _492, mad(_460, _491, (_455 * _490))) + _470;
      _509 = (mad(_462, _142, mad(_457, _141, (_452 * _140))) + _467) / _486;
      _510 = (mad(_463, _142, mad(_458, _141, (_453 * _140))) + _468) / _486;
      _511 = _482 / _486;
      _515 = ((mad(_462, _492, mad(_457, _491, (_452 * _490))) + _467) / _508) - _509;
      _516 = ((mad(_463, _492, mad(_458, _491, (_453 * _490))) + _468) / _508) - _510;
      _526 = max(0.125f, (1.0f / min(1.0f, (max((abs(_515) * _152), (abs(_516) * _153)) * 0.125f))));
      _527 = _526 * (((mad(_464, _492, mad(_459, _491, (_454 * _490))) + _469) / _508) - _511);
      _533 = _proj[2].z;
      _534 = _proj[3].z;
      _544 = (_515 * 0.0625f) * _526;
      _546 = (_516 * -0.0625f) * _526;
      _547 = _527 * 0.125f;
      _554 = max(((((float)((uint)((uint)(_446 & 16777215)))) * 1.4901161e-08f) + 0.01f), (1.0f / max((abs(_544) * _152), (abs(_546) * _153))));
      _563 = (((_509 * 0.5f) + 0.5f) + (_554 * _544));
      _564 = ((0.5f - (_510 * 0.5f)) + (_554 * _546));
      _565 = ((_554 * _547) + _511);
      _566 = 0.0f;
      _567 = 0.25f;
      _568 = 0;
      _569 = 0;
      _570 = 0.0f;
      while(true) {
        _576 = __3__36__0__0__g_depthStencilHalf.Load(int3(((int)(_563 * _152)), ((int)(_564 * _153)), 0));  // [sem: _3__36__0__0__g_depthStencilHalf_load]
        _581 = ((float)((uint)((uint)(_576.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencilHalf_load_derived]
        _582 = ((uint)((uint)(_576.x)) >> 24) & 127;  // [sem: _3__36__0__0__g_depthStencilHalf_load_derived]
        _584 = select((_568 == 2), 1.2f, _567);
        _585 = _565 - _581;
        _587 = _nearFarProj.x;
        _589 = _587 / max(1e-07f, _581);
        _590 = (_354 * 0.125f) * _584;
        _593 = _589 - (_587 / max(1e-07f, _565));
        _594 = max(abs(_527), (_511 - ((mad(_533, _103, 0.0f) + _482) / (mad(_534, _103, 0.0f) + _486)))) * 0.0425f;
        bool __branch_chain_562;
        if (!(abs(_585 + _594) < _594)) {
          _610 = 0;
          __branch_chain_562 = true;
        } else {
          _607 = (_593 > select((_582 == 5), -0.08f, (-0.0f - max(0.03f, min((_589 * 0.5f), ((_589 * _589) * 0.01f))))));
          _608 = (int)(uint)(_607);
          if (!_607) {
            _610 = _608;
            __branch_chain_562 = true;
          } else {
            _628 = _608;
            _629 = _566;
            __branch_chain_562 = false;
          }
        }
        if (__branch_chain_562) {
          if (and((_566 == 0.0f), (_585 < 0.0f))) {
            _628 = _610;
            _629 = (-0.0f - _593);
          } else {
            if (_566 > 0.0f) {
              _620 = _590 * 1.5f;
              if (or((_566 < _620), (_585 > 0.0f))) {
                _628 = ((int)(uint)((int)((_566 - _620) < 0.0f)));
                _629 = 0.0f;
              } else {
                _628 = _610;
                _629 = _566;
              }
            } else {
              _628 = _610;
              _629 = _566;
            }
          }
        }
        if (!(_628 == 0)) {
          if (!(_582 == 66)) {
            _640 = _terrainNormalParams.z;
            _642 = select((_640 > 0.0f), 0.2f, 0.6f);
            if (or((_582 == 40), or((_582 == 19), (_582 == 107)))) {
              _653 = _642;
              _654 = max(0.1f, (1.0f - (_589 * 0.01f)));
            } else {
              _653 = _642;
              _654 = 1.0f;
            }
          } else {
            _653 = 0.6f;
            _654 = 1.0f;
          }
          _675 = ((int)((int)(uint)((int)((uint)((int)(_582) + (int)(-51)) < (uint)17))) | (int)(_569));
          // RenoDX: >>> [Patch: FoliageAORange] [Version: 1.16.00]
          // Description: Foliage stencil pixels can retain scene AO farther into the mid-distance. The feature-off and non-foliage paths route the exact native distance fade into the otherwise unchanged AO expression.
          float _renodxAODistanceFade = 1.0f - saturate(max((_589 + -100.0f), 0.0f) * 0.05f);
          if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_65 - 12) < 7u)) {
            _renodxAODistanceFade = 1.0f - saturate(max((_589 + -200.0f), 0.0f) * 0.005f);
          }
          _676 = saturate((saturate(1.0f - exp2(log2(_653) * max(_654, (((_590 * 20.0f) * (_renodxAODistanceFade)) / ((_589 * 0.2f) + 1.0f))))) * (1.0f - _570)) + _570);
          // RenoDX: <<< [Patch: FoliageAORange]
        } else {
          _675 = _569;
          _676 = _570;  // [sem: expr_sat]
        }
        [branch]
        if (!(_676 > 0.75f)) {
          _680 = (int)(uint)((int)(_675 != 0));
          _684 = (_584 * _544) + _563;
          _685 = (_584 * _546) + _564;
          _686 = (_584 * _547) + _565;
          _687 = _584 * 1.1f;
          _688 = (int)(_568) + (int)(1);
          if ((uint)_688 < (uint)8) {
            _563 = _684;
            _564 = _685;
            _565 = _686;
            _566 = _629;
            _567 = _687;
            _568 = _688;
            _569 = _680;
            _570 = _676;
            continue;
          } else {
            _691 = 0;
          }
        } else {
          _691 = _582;
        }
        break;
        break;
      }
      _692 = _437 + _371;
      _693 = _441 + _372;
      _694 = _445 + _373;
      _697 = saturate(saturate(_676 * 1.1f));  // [sem: expr_sat]
      _701 = select(((uint)((int)(_691) + (int)(-97)) < (uint)2), (_697 * 0.33f), _697);
      if (_65 == 15) {
        _707 = saturate(_701 * 2.0f);  // [sem: expr_sat]
      } else {
        _707 = _701;  // [sem: expr_sat]
      }
      _708 = 1.0f - _707;
      _711 = ((uint)((int)(_691) + (int)(-51)) < (uint)17);
      _713 = select(and(((uint)_148 > (uint)16), _711), 0.3f, _708);
      _717 = (_713 * _437) + _368;
      _718 = (_713 * _441) + _369;
      _719 = (_713 * _445) + _370;
      _720 = _375 + 1.0f;
      _721 = _437 - (_144 * _140);
      _722 = _441 - (_144 * _141);
      _723 = _445 - (_144 * _142);
      _725 = rsqrt(dot(float3(_721, _722, _723), float3(_721, _722, _723)));  // [sem: invLength]
      _730 = saturate(dot(float3(_203, _204, _205), float3((_725 * _721), (_725 * _722), (_725 * _723))));  // [sem: expr_sat]
      _733 = 1.0f - ((_730 * _730) * 0.35999995f);
      _735 = 0.20371833f / (_733 * _733);
      _737 = (_735 * _708) + _376;
      _738 = _735 + _377;
      _741 = or((((int)(_675) | (int)(_378)) != 0), _711);
      _742 = (int)(uint)(_741);
      _743 = (int)(_379) + (int)(1);
      if ((uint)_743 < (uint)_158) {
        _368 = _717;
        _369 = _718;
        _370 = _719;
        _371 = _692;
        _372 = _693;
        _373 = _694;
        _374 = _446;
        _375 = _720;
        _376 = _737;
        _377 = _738;
        _378 = _742;
        _379 = _743;
        continue;
      }
      break;
      break;
    }
    _358 = saturate(_737 / max(1e-06f, _738));  // [sem: expr_sat]
    _365 = sqrt(((_693 * _693) + (_692 * _692)) + (_694 * _694)) * _720;
    if (!(_365 == 0.0f)) {
      _747 = ((float)((uint)((uint)(_158)))) / _365;
      _752 = (_747 * _717);
      _753 = (_747 * _718);
      _754 = (_747 * _719);
    } else {
      _752 = _717;
      _753 = _718;
      _754 = _719;
    }
    _760 = sqrt(((_753 * _753) + (_752 * _752)) + (_754 * _754));
    if (!(_760 == 0.0f)) {
      _769 = (_752 / _760);
      _770 = (_753 / _760);
      _771 = (_754 / _760);
    } else {
      _769 = _203;
      _770 = _204;
      _771 = _205;
    }
    if (!_149) {
      _780 = (1.0f - (saturate(select(_741, 0.0f, 1.0f)) * saturate(1.0f - _358)));
    } else {
      _780 = 1.0f;
    }
    _782 = _shadowAOParams.w;
    __3__38__0__1__g_bentConeResultUAV[int2(_55, _56)] = float4(((_769 * 0.5f) + 0.5f), ((_770 * 0.5f) + 0.5f), ((_771 * 0.5f) + 0.5f), saturate(1.0f - _760));
    _794 = ((_782 + _780) - (_782 * _780));
    // RenoDX: >>> [Patch: FoliageAOBentConeVisibility] [Version: 1.16.00]
    // Description: After the AO solve, the native code softens bent-cone visibility toward white by blending with the global AO strength parameter, which washes out the contact occlusion that foliage relies on. When the foliage AO feature is enabled, this block blends foliage stencil pixels (stencil ids 12-18) back toward the unsoftened bent-cone visibility so downstream diffuse lighting receives stronger leaf and grass occlusion. The blend weight is the feature strength, so at strength 0 the value is the native softened result and non-foliage stencil ids are never touched.
    if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_65 - 12) < 7u)) {
      _794 = lerp(_794, _780, FOLIAGE_AO_STRENGTH);
    }
    // RenoDX: <<< [Patch: FoliageAOBentConeVisibility]
    _795 = _358;
  }
  __3__38__0__1__g_sceneAOResultUAV[int2(_37, _38)] = float2(_794, _795);
}
