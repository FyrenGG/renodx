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
  float _169;
  float _178;
  float _204;
  float _205;
  float _206;
  int _352;
  float _359;
  float _374;
  float _375;
  float _376;
  float _377;
  float _378;
  float _379;
  int _380;
  float _381;
  float _382;
  float _383;
  int _384;
  int _385;
  float _573;
  float _574;
  float _575;
  float _576;
  float _577;
  int _578;
  int _579;
  float _580;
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
  bool _156;
  int _158;
  int _159;
  float _161;
  float _164;
  int _170;
  float _197;
  float _199;
  float _207;
  float _209;
  uint _219;
  uint _227;
  uint _235;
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
  float _355;
  float _360;
  float _364;
  float _371;
  float _388;
  float _393;
  float _394;
  float _418;
  float _419;
  float _422;
  float _425;
  float _426;
  float _428;
  float _431;
  float _432;
  float _433;
  float _434;
  float _443;
  float _447;
  float _451;
  uint _452;
  float _458;
  float _459;
  float _460;
  float _461;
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
  float _488;
  float _492;
  float _496;
  float _497;
  float _498;
  float _514;
  float _515;
  float _516;
  float _517;
  float _521;
  float _522;
  float _525;
  float _534;
  float _535;
  float _541;
  float _542;
  float _552;
  float _554;
  float _556;
  float _557;
  float _564;
  uint _586;
  float _591;
  int _592;
  float _594;
  float _595;
  float _597;
  float _599;
  float _600;
  float _603;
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
    _156 = (_65 == 65);
    _158 = select(_156, 32, select(and(_149, (_103 < 4.0f)), 8, 4));
    _159 = select(_149, 8, 6);
    _161 = _screenPercentage.x;
    _164 = ((_53 * 16.0f) * _103) * _161;
    if (_149) {
      _169 = max(0.05f, _164);
    } else {
      _169 = (_164 * 4.0f);
    }
    _170 = _61 & 126;
    if (or(((_61 & 124) == 64), (_65 == 52))) {
      _178 = max(0.02f, _169);
    } else {
      _178 = _169;
    }
    if (and(or((_65 == 107), or((_65 == 18), or((_170 == 16), or((_170 == 12), or((_65 == 40), ((uint)((int)(_65) + (int)(-19)) < (uint)2)))))), (!_149))) {
      _197 = saturate(_103 * 0.02f) + _86;
      _199 = rsqrt(dot(float3(_85, _197, _87), float3(_85, _197, _87)));  // [sem: invLength]
      _204 = (_199 * _85);
      _205 = (_199 * _197);
      _206 = (_199 * _87);
    } else {
      _204 = _85;
      _205 = _86;
      _206 = _87;
    }
    _207 = (float)((uint)((uint)(_56)));
    _209 = (float)((uint)((uint)(_55)));
    _219 = (uint)((uint)((_152 * _207) + _209)) + (uint)((uint)((((int)((uint)((uint)((uint)(_40)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_40)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_40)) >> 5) + (int)(-939442524))));
    _227 = (uint)((uint)((((int)((uint)((uint)((uint)(_219)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_219)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_219)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_40));
    _235 = (uint)((uint)((((int)((uint)((uint)((uint)(_227)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_227)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_227)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_219));
    _243 = (uint)((uint)((((int)((uint)((uint)((uint)(_235)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_235)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_235)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_227));
    _251 = (uint)((uint)((((int)((uint)((uint)((uint)(_243)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_243)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_243)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_235));
    _259 = (uint)((uint)((((int)((uint)((uint)((uint)(_251)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_251)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_251)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_243));
    _267 = (uint)((uint)((((int)((uint)((uint)((uint)(_259)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_259)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_259)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_251));
    _275 = (uint)((uint)((((int)((uint)((uint)((uint)(_267)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_267)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_267)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_259));
    _283 = (uint)((uint)((((int)((uint)((uint)((uint)(_275)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_275)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_275)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_267));
    _291 = (uint)((uint)((((int)((uint)((uint)((uint)(_283)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_283)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_283)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_275));
    _299 = (uint)((uint)((((int)((uint)((uint)((uint)(_291)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_291)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_291)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_283));
    _307 = (uint)((uint)((((int)((uint)((uint)((uint)(_299)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_299)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_299)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_291));
    _315 = (uint)((uint)((((int)((uint)((uint)((uint)(_307)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_307)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_307)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_299));
    _323 = (uint)((uint)((((int)((uint)((uint)((uint)(_315)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_315)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_315)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_307));
    _331 = (uint)((uint)((((int)((uint)((uint)((uint)(_323)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_323)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_323)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_315));
    _339 = (uint)((uint)((((int)((uint)((uint)((uint)(_331)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_331)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_331)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_323));
    if ((_331 & 16777215) == 0) {
      _352 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_339)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_339)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_339)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_331))));
    } else {
      _352 = _331;
    }
    if (!_149) {
      _355 = (float)((uint)((uint)(_159)));
      _359 = (_355 / (_355 + -1.5f));
    } else {
      _359 = 1.0f;
    }
    _360 = _359 * select(_156, 0.02f, _178);
    _374 = 0.0f;
    _375 = 0.0f;
    _376 = 0.0f;
    _377 = 0.0f;
    _378 = 0.0f;
    _379 = 0.0f;
    _380 = ((int)((uint)((uint)(_352)) * (uint)(48271)));
    _381 = 0.0f;
    _382 = 0.0f;
    _383 = 0.0f;
    _384 = 0;
    _385 = 0;
    while(true) {
      _388 = (float)((uint)((uint)(_40 & 63)));
      _393 = _209 + (_388 * 32.665f);
      _394 = _207 + (_388 * 11.815f);
      _418 = frac((frac(frac(dot(float2(_393, _394), float2(0.06711056f, 0.00583715f))) * 52.982918f) + ((float)((uint)((uint)(_385 & 3))))) * 0.25f) * 6.2831855f;
      _419 = sqrt(frac((frac(frac(dot(float2(((_393 + 17.0f) + (_388 * 5.588238f)), ((_394 + 31.0f) + (_388 * 3.173156f))), float2(0.06711056f, 0.00583715f))) * 52.982918f) + ((float)((uint)((uint)((_385 ^ ((int)((uint)((uint)(_45)) + (uint)((uint)(_37))))) & 3))))) * 0.25f));
      _422 = sqrt(1.0f - (_419 * _419));
      _425 = cos(_418) * _422;
      _426 = sin(_418) * _422;
      _428 = select((_206 >= 0.0f), 1.0f, -1.0f);
      _431 = -0.0f - (1.0f / (_428 + _206));
      _432 = _205 * _431;
      _433 = _432 * _204;
      _434 = _428 * _204;
      _443 = mad(_419, _204, mad(_426, _433, ((((_434 * _204) * _431) + 1.0f) * _425)));
      _447 = mad(_419, _205, mad(_426, (_428 + (_432 * _205)), ((_425 * _428) * _433)));
      _451 = mad(_419, _206, mad(_426, (-0.0f - _205), (-0.0f - (_434 * _425))));
      _452 = (uint)((uint)(_380)) * (uint)(48271);
      _458 = _viewProjRelative[0].x;
      _459 = _viewProjRelative[1].x;
      _460 = _viewProjRelative[2].x;
      _461 = _viewProjRelative[3].x;
      _463 = _viewProjRelative[0].y;
      _464 = _viewProjRelative[1].y;
      _465 = _viewProjRelative[2].y;
      _466 = _viewProjRelative[3].y;
      _468 = _viewProjRelative[0].z;
      _469 = _viewProjRelative[1].z;
      _470 = _viewProjRelative[2].z;
      _471 = _viewProjRelative[3].z;
      _473 = _viewProjRelative[0].w;
      _474 = _viewProjRelative[1].w;
      _475 = _viewProjRelative[2].w;
      _476 = _viewProjRelative[3].w;
      _488 = mad(_470, _142, mad(_465, _141, (_460 * _140))) + _475;
      _492 = mad(_471, _142, mad(_466, _141, (_461 * _140))) + _476;
      _496 = (_443 * _360) + _140;
      _497 = (_447 * _360) + _141;
      _498 = (_451 * _360) + _142;
      _514 = mad(_471, _498, mad(_466, _497, (_461 * _496))) + _476;
      _515 = (mad(_468, _142, mad(_463, _141, (_458 * _140))) + _473) / _492;
      _516 = (mad(_469, _142, mad(_464, _141, (_459 * _140))) + _474) / _492;
      _517 = _488 / _492;
      _521 = ((mad(_468, _498, mad(_463, _497, (_458 * _496))) + _473) / _514) - _515;
      _522 = ((mad(_469, _498, mad(_464, _497, (_459 * _496))) + _474) / _514) - _516;
      _525 = 1.0f / ((float)((uint)((uint)(_159))));
      _534 = max(_525, (1.0f / min(1.0f, (max((abs(_521) * _152), (abs(_522) * _153)) * _525))));
      _535 = _534 * (((mad(_470, _498, mad(_465, _497, (_460 * _496))) + _475) / _514) - _517);
      _541 = _proj[2].z;
      _542 = _proj[3].z;
      _552 = _534 * _525;
      _554 = (_521 * 0.5f) * _552;
      _556 = (_522 * -0.5f) * _552;
      _557 = _535 * _525;
      _564 = max(((((float)((uint)((uint)(_452 & 16777215)))) * 1.4901161e-08f) + 0.01f), (1.0f / max((abs(_554) * _152), (abs(_556) * _153))));
      _573 = (((_515 * 0.5f) + 0.5f) + (_564 * _554));
      _574 = ((0.5f - (_516 * 0.5f)) + (_564 * _556));
      _575 = ((_564 * _557) + _517);
      _576 = 0.0f;
      _577 = 0.25f;
      _578 = 0;
      _579 = 0;
      _580 = 0.0f;
      while(true) {
        _586 = __3__36__0__0__g_depthStencilHalf.Load(int3(((int)(_573 * _152)), ((int)(_574 * _153)), 0));  // [sem: _3__36__0__0__g_depthStencilHalf_load]
        _591 = ((float)((uint)((uint)(_586.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencilHalf_load_derived]
        _592 = ((uint)((uint)(_586.x)) >> 24) & 127;  // [sem: _3__36__0__0__g_depthStencilHalf_load_derived]
        _594 = select((_578 == 2), 1.2f, _577);
        _595 = _575 - _591;
        _597 = _nearFarProj.x;
        _599 = _597 / max(1e-07f, _591);
        _600 = (_525 * _360) * _594;
        _603 = _599 - (_597 / max(1e-07f, _575));
        _605 = (max(abs(_535), (_517 - ((mad(_541, _103, 0.0f) + _488) / (mad(_542, _103, 0.0f) + _492)))) * 0.34f) * max(0.0625f, _525);
        bool __branch_chain_572;
        if (!(abs(_595 + _605) < _605)) {
          _621 = 0;
          __branch_chain_572 = true;
        } else {
          _618 = (_603 > select((_592 == 5), -0.08f, (-0.0f - max(0.03f, min((_599 * 0.5f), ((_599 * _599) * 0.01f))))));
          _619 = (int)(uint)(_618);
          if (!_618) {
            _621 = _619;
            __branch_chain_572 = true;
          } else {
            _639 = _619;
            _640 = _576;
            __branch_chain_572 = false;
          }
        }
        if (__branch_chain_572) {
          if (and((_576 == 0.0f), (_595 < 0.0f))) {
            _639 = _621;
            _640 = (-0.0f - _603);
          } else {
            if (_576 > 0.0f) {
              _631 = _600 * 1.5f;
              if (or((_576 < _631), (_595 > 0.0f))) {
                _639 = ((int)(uint)((int)((_576 - _631) < 0.0f)));
                _640 = 0.0f;
              } else {
                _639 = _621;
                _640 = _576;
              }
            } else {
              _639 = _621;
              _640 = _576;
            }
          }
        }
        if (!(_639 == 0)) {
          if (!(_592 == 66)) {
            _651 = _terrainNormalParams.z;
            _653 = select((_651 > 0.0f), 0.2f, 0.6f);
            if (or((_592 == 40), or((_592 == 19), (_592 == 107)))) {
              _664 = _653;
              _665 = max(0.1f, (1.0f - (_599 * 0.01f)));
            } else {
              _664 = _653;
              _665 = 1.0f;
            }
          } else {
            _664 = 0.6f;
            _665 = 1.0f;
          }
          _686 = ((int)((int)(uint)((int)((uint)((int)(_592) + (int)(-51)) < (uint)17))) | (int)(_579));
          // RenoDX: >>> [Patch: FoliageAORange] [Version: 1.16.00]
          // Description: Foliage stencil pixels can retain scene AO farther into the mid-distance. The feature-off and non-foliage paths route the exact native distance fade into the otherwise unchanged AO expression.
          float _renodxAODistanceFade = 1.0f - saturate(max((_599 + -100.0f), 0.0f) * 0.05f);
          if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_65 - 12) < 7u)) {
            _renodxAODistanceFade = 1.0f - saturate(max((_599 + -200.0f), 0.0f) * 0.005f);
          }
          _687 = saturate((saturate(1.0f - exp2(log2(_664) * max(_665, (((_600 * 20.0f) * (_renodxAODistanceFade)) / ((_599 * 0.2f) + 1.0f))))) * (1.0f - _580)) + _580);
          // RenoDX: <<< [Patch: FoliageAORange]
        } else {
          _686 = _579;
          _687 = _580;  // [sem: expr_sat]
        }
        [branch]
        if (!(_687 > 0.75f)) {
          _691 = (int)(uint)((int)(_686 != 0));
          _695 = (_594 * _554) + _573;
          _696 = (_594 * _556) + _574;
          _697 = (_594 * _557) + _575;
          _698 = _594 * 1.1f;
          _699 = (int)(_578) + (int)(1);
          if ((uint)_699 < (uint)_159) {
            _573 = _695;
            _574 = _696;
            _575 = _697;
            _576 = _640;
            _577 = _698;
            _578 = _699;
            _579 = _691;
            _580 = _687;
            continue;
          } else {
            _702 = 0;
          }
        } else {
          _702 = _592;
        }
        break;
        break;
      }
      _703 = _443 + _377;
      _704 = _447 + _378;
      _705 = _451 + _379;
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
      _728 = (_724 * _443) + _374;
      _729 = (_724 * _447) + _375;
      _730 = (_724 * _451) + _376;
      _731 = _381 + 1.0f;
      _732 = _443 - (_144 * _140);
      _733 = _447 - (_144 * _141);
      _734 = _451 - (_144 * _142);
      _736 = rsqrt(dot(float3(_732, _733, _734), float3(_732, _733, _734)));  // [sem: invLength]
      _741 = saturate(dot(float3(_204, _205, _206), float3((_736 * _732), (_736 * _733), (_736 * _734))));  // [sem: expr_sat]
      _744 = 1.0f - ((_741 * _741) * 0.35999995f);
      _746 = 0.20371833f / (_744 * _744);
      _748 = (_746 * _719) + _382;
      _749 = _746 + _383;
      _752 = or((((int)(_686) | (int)(_384)) != 0), _722);
      _753 = (int)(uint)(_752);
      _754 = (int)(_385) + (int)(1);
      if ((uint)_754 < (uint)_158) {
        _374 = _728;
        _375 = _729;
        _376 = _730;
        _377 = _703;
        _378 = _704;
        _379 = _705;
        _380 = _452;
        _381 = _731;
        _382 = _748;
        _383 = _749;
        _384 = _753;
        _385 = _754;
        continue;
      }
      break;
      break;
    }
    _364 = saturate(_748 / max(1e-06f, _749));  // [sem: expr_sat]
    _371 = sqrt(((_704 * _704) + (_703 * _703)) + (_705 * _705)) * _731;
    if (!(_371 == 0.0f)) {
      _758 = ((float)((uint)((uint)(_158)))) / _371;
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
      _780 = _204;
      _781 = _205;
      _782 = _206;
    }
    if (!_149) {
      _791 = (1.0f - (saturate(select(_752, 0.0f, 1.0f)) * saturate(1.0f - _364)));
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
    _806 = _364;
  }
  __3__38__0__1__g_sceneAOResultUAV[int2(_37, _38)] = float2(_805, _806);
}
