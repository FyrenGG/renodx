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
  float _167;
  float _176;
  float _202;
  float _203;
  float _204;
  int _348;
  float _365;
  float _366;
  float _367;
  float _368;
  float _369;
  float _370;
  int _371;
  float _372;
  float _373;
  float _374;
  int _375;
  int _376;
  float _561;
  float _562;
  float _563;
  float _564;
  float _565;
  int _566;
  int _567;
  float _568;
  int _608;
  int _626;
  float _627;
  float _651;
  float _652;
  int _673;
  float _674;
  int _689;
  float _705;
  float _750;
  float _751;
  float _752;
  float _767;
  float _768;
  float _769;
  float _778;
  float _792;
  float _793;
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
  float _159;
  float _162;
  int _168;
  float _195;
  float _197;
  uint _215;
  uint _223;
  uint _231;
  uint _239;
  uint _247;
  uint _255;
  uint _263;
  uint _271;
  uint _279;
  uint _287;
  uint _295;
  uint _303;
  uint _311;
  uint _319;
  uint _327;
  uint _335;
  float _351;
  float _355;
  float _362;
  float _379;
  float _384;
  float _385;
  float _410;
  float _411;
  float _414;
  float _417;
  float _418;
  float _420;
  float _423;
  float _424;
  float _425;
  float _426;
  float _435;
  float _439;
  float _443;
  uint _444;
  float _450;
  float _451;
  float _452;
  float _453;
  float _455;
  float _456;
  float _457;
  float _458;
  float _460;
  float _461;
  float _462;
  float _463;
  float _465;
  float _466;
  float _467;
  float _468;
  float _480;
  float _484;
  float _488;
  float _489;
  float _490;
  float _506;
  float _507;
  float _508;
  float _509;
  float _513;
  float _514;
  float _524;
  float _525;
  float _531;
  float _532;
  float _542;
  float _544;
  float _545;
  float _552;
  uint _574;
  float _579;
  int _580;
  float _582;
  float _583;
  float _585;
  float _587;
  float _588;
  float _591;
  float _592;
  bool _605;
  int _606;
  float _618;
  float _638;
  float _640;
  int _678;
  float _682;
  float _683;
  float _684;
  float _685;
  int _686;
  float _690;
  float _691;
  float _692;
  float _695;
  float _699;
  float _706;
  bool _709;
  float _711;
  float _715;
  float _716;
  float _717;
  float _718;
  float _719;
  float _720;
  float _721;
  float _723;
  float _728;
  float _731;
  float _733;
  float _735;
  float _736;
  bool _739;
  int _740;
  int _741;
  float _745;
  float _758;
  float _780;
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
    _792 = _97;
    _793 = _97;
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
    _159 = _screenPercentage.x;
    _162 = ((_52 * 16.0f) * _102) * _159;
    if (_150) {
      _167 = max(0.05f, _162);
    } else {
      _167 = (_162 * 4.0f);
    }
    _168 = _57 & 126;
    if (or(((_57 & 124) == 64), (_61 == 52))) {
      _176 = max(0.02f, _167);
    } else {
      _176 = _167;
    }
    if (and(or((_61 == 107), or((_61 == 18), or((_168 == 16), or((_168 == 12), or((_61 == 40), ((uint)((int)(_61) + (int)(-19)) < (uint)2)))))), (!_150))) {
      _195 = saturate(_102 * 0.02f) + _85;
      _197 = rsqrt(dot(float3(_84, _195, _86), float3(_84, _195, _86)));  // [sem: invLength]
      _202 = (_197 * _84);
      _203 = (_197 * _195);
      _204 = (_197 * _86);
    } else {
      _202 = _84;
      _203 = _85;
      _204 = _86;
    }
    _215 = (uint)((uint)((((int)((uint)((uint)((uint)(_148)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_148)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_148)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_48 * _151) + _47));
    _223 = (uint)((uint)((((int)((uint)((uint)((uint)(_215)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_215)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_215)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_148));
    _231 = (uint)((uint)((((int)((uint)((uint)((uint)(_223)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_223)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_223)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_215));
    _239 = (uint)((uint)((((int)((uint)((uint)((uint)(_231)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_231)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_231)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_223));
    _247 = (uint)((uint)((((int)((uint)((uint)((uint)(_239)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_239)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_239)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_231));
    _255 = (uint)((uint)((((int)((uint)((uint)((uint)(_247)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_247)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_247)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_239));
    _263 = (uint)((uint)((((int)((uint)((uint)((uint)(_255)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_255)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_255)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_247));
    _271 = (uint)((uint)((((int)((uint)((uint)((uint)(_263)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_263)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_263)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_255));
    _279 = (uint)((uint)((((int)((uint)((uint)((uint)(_271)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_271)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_271)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_263));
    _287 = (uint)((uint)((((int)((uint)((uint)((uint)(_279)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_279)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_279)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_271));
    _295 = (uint)((uint)((((int)((uint)((uint)((uint)(_287)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_287)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_287)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_279));
    _303 = (uint)((uint)((((int)((uint)((uint)((uint)(_295)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_295)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_295)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_287));
    _311 = (uint)((uint)((((int)((uint)((uint)((uint)(_303)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_303)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_303)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_295));
    _319 = (uint)((uint)((((int)((uint)((uint)((uint)(_311)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_311)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_311)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_303));
    _327 = (uint)((uint)((((int)((uint)((uint)((uint)(_319)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_319)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_319)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_311));
    _335 = (uint)((uint)((((int)((uint)((uint)((uint)(_327)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_327)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_327)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_319));
    if ((_327 & 16777215) == 0) {
      _348 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_335)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_335)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_335)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_327))));
    } else {
      _348 = _327;
    }
    _351 = select(_155, 0.02f, _176) * select(_150, 1.0f, 1.2307693f);
    _365 = 0.0f;
    _366 = 0.0f;
    _367 = 0.0f;
    _368 = 0.0f;
    _369 = 0.0f;
    _370 = 0.0f;
    _371 = ((int)((uint)((uint)(_348)) * (uint)(48271)));
    _372 = 0.0f;
    _373 = 0.0f;
    _374 = 0.0f;
    _375 = 0;
    _376 = 0;
    while(true) {
      _379 = (float)((uint)((uint)(_148 & 63)));
      _384 = (_379 * 32.665f) + _47;
      _385 = (_379 * 11.815f) + _48;
      _410 = frac((frac(frac(dot(float2(_384, _385), float2(0.06711056f, 0.00583715f))) * 52.982918f) + ((float)((uint)((uint)(_376 & 3))))) * 0.25f) * 6.2831855f;
      _411 = sqrt(frac((frac(frac(dot(float2(((_384 + 17.0f) + (_379 * 5.588238f)), ((_385 + 31.0f) + (_379 * 3.173156f))), float2(0.06711056f, 0.00583715f))) * 52.982918f) + ((float)((uint)((uint)((_376 ^ ((int)((uint)((uint)((uint)(_46)) << 1) + (uint)((uint)(_44))))) & 3))))) * 0.25f));
      _414 = sqrt(1.0f - (_411 * _411));
      _417 = cos(_410) * _414;
      _418 = sin(_410) * _414;
      _420 = select((_204 >= 0.0f), 1.0f, -1.0f);
      _423 = -0.0f - (1.0f / (_420 + _204));
      _424 = _203 * _423;
      _425 = _424 * _202;
      _426 = _420 * _202;
      _435 = mad(_411, _202, mad(_418, _425, ((((_426 * _202) * _423) + 1.0f) * _417)));
      _439 = mad(_411, _203, mad(_418, (_420 + (_424 * _203)), ((_417 * _420) * _425)));
      _443 = mad(_411, _204, mad(_418, (-0.0f - _203), (-0.0f - (_426 * _417))));
      _444 = (uint)((uint)(_371)) * (uint)(48271);
      _450 = _viewProjRelative[0].x;
      _451 = _viewProjRelative[1].x;
      _452 = _viewProjRelative[2].x;
      _453 = _viewProjRelative[3].x;
      _455 = _viewProjRelative[0].y;
      _456 = _viewProjRelative[1].y;
      _457 = _viewProjRelative[2].y;
      _458 = _viewProjRelative[3].y;
      _460 = _viewProjRelative[0].z;
      _461 = _viewProjRelative[1].z;
      _462 = _viewProjRelative[2].z;
      _463 = _viewProjRelative[3].z;
      _465 = _viewProjRelative[0].w;
      _466 = _viewProjRelative[1].w;
      _467 = _viewProjRelative[2].w;
      _468 = _viewProjRelative[3].w;
      _480 = mad(_462, _141, mad(_457, _140, (_452 * _139))) + _467;
      _484 = mad(_463, _141, mad(_458, _140, (_453 * _139))) + _468;
      _488 = (_435 * _351) + _139;
      _489 = (_439 * _351) + _140;
      _490 = (_443 * _351) + _141;
      _506 = mad(_463, _490, mad(_458, _489, (_453 * _488))) + _468;
      _507 = (mad(_460, _141, mad(_455, _140, (_450 * _139))) + _465) / _484;
      _508 = (mad(_461, _141, mad(_456, _140, (_451 * _139))) + _466) / _484;
      _509 = _480 / _484;
      _513 = ((mad(_460, _490, mad(_455, _489, (_450 * _488))) + _465) / _506) - _507;
      _514 = ((mad(_461, _490, mad(_456, _489, (_451 * _488))) + _466) / _506) - _508;
      _524 = max(0.125f, (1.0f / min(1.0f, (max((abs(_513) * _151), (abs(_514) * _152)) * 0.125f))));
      _525 = _524 * (((mad(_462, _490, mad(_457, _489, (_452 * _488))) + _467) / _506) - _509);
      _531 = _proj[2].z;
      _532 = _proj[3].z;
      _542 = (_513 * 0.0625f) * _524;
      _544 = (_514 * -0.0625f) * _524;
      _545 = _525 * 0.125f;
      _552 = max(((((float)((uint)((uint)(_444 & 16777215)))) * 1.4901161e-08f) + 0.01f), (1.0f / max((abs(_542) * _151), (abs(_544) * _152))));
      _561 = (((_507 * 0.5f) + 0.5f) + (_552 * _542));
      _562 = ((0.5f - (_508 * 0.5f)) + (_552 * _544));
      _563 = ((_552 * _545) + _509);
      _564 = 0.0f;
      _565 = 0.25f;
      _566 = 0;
      _567 = 0;
      _568 = 0.0f;
      while(true) {
        _574 = __3__36__0__0__g_depthStencil.Load(int3(((int)(_561 * _151)), ((int)(_562 * _152)), 0));  // [sem: _3__36__0__0__g_depthStencil_load]
        _579 = ((float)((uint)((uint)(_574.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _580 = ((uint)((uint)(_574.x)) >> 24) & 127;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _582 = select((_566 == 2), 1.2f, _565);
        _583 = _563 - _579;
        _585 = _nearFarProj.x;
        _587 = _585 / max(1e-07f, _579);
        _588 = (_351 * 0.125f) * _582;
        _591 = _587 - (_585 / max(1e-07f, _563));
        _592 = max(abs(_525), (_509 - ((mad(_531, _102, 0.0f) + _480) / (mad(_532, _102, 0.0f) + _484)))) * 0.0425f;
        bool __branch_chain_560;
        if (!(abs(_583 + _592) < _592)) {
          _608 = 0;
          __branch_chain_560 = true;
        } else {
          _605 = (_591 > select((_580 == 5), -0.08f, (-0.0f - max(0.03f, min((_587 * 0.5f), ((_587 * _587) * 0.01f))))));
          _606 = (int)(uint)(_605);
          if (!_605) {
            _608 = _606;
            __branch_chain_560 = true;
          } else {
            _626 = _606;
            _627 = _564;
            __branch_chain_560 = false;
          }
        }
        if (__branch_chain_560) {
          if (and((_564 == 0.0f), (_583 < 0.0f))) {
            _626 = _608;
            _627 = (-0.0f - _591);
          } else {
            if (_564 > 0.0f) {
              _618 = _588 * 1.5f;
              if (or((_564 < _618), (_583 > 0.0f))) {
                _626 = ((int)(uint)((int)((_564 - _618) < 0.0f)));
                _627 = 0.0f;
              } else {
                _626 = _608;
                _627 = _564;
              }
            } else {
              _626 = _608;
              _627 = _564;
            }
          }
        }
        if (!(_626 == 0)) {
          if (!(_580 == 66)) {
            _638 = _terrainNormalParams.z;
            _640 = select((_638 > 0.0f), 0.2f, 0.6f);
            if (or((_580 == 40), or((_580 == 19), (_580 == 107)))) {
              _651 = _640;
              _652 = max(0.1f, (1.0f - (_587 * 0.01f)));
            } else {
              _651 = _640;
              _652 = 1.0f;
            }
          } else {
            _651 = 0.6f;
            _652 = 1.0f;
          }
          _673 = ((int)((int)(uint)((int)((uint)((int)(_580) + (int)(-51)) < (uint)17))) | (int)(_567));
          // RenoDX: >>> [Patch: FoliageAORange] [Version: 1.16.00]
          // Description: Foliage stencil pixels can retain scene AO farther into the mid-distance. The feature-off and non-foliage paths route the exact native distance fade into the otherwise unchanged AO expression.
          float _renodxAODistanceFade = 1.0f - saturate(max((_587 + -100.0f), 0.0f) * 0.05f);
          if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_61 - 12) < 7u)) {
            _renodxAODistanceFade = 1.0f - saturate(max((_587 + -200.0f), 0.0f) * 0.005f);
          }
          _674 = saturate((saturate(1.0f - exp2(log2(_651) * max(_652, (((_588 * 20.0f) * (_renodxAODistanceFade)) / ((_587 * 0.2f) + 1.0f))))) * (1.0f - _568)) + _568);
          // RenoDX: <<< [Patch: FoliageAORange]
        } else {
          _673 = _567;
          _674 = _568;  // [sem: expr_sat]
        }
        [branch]
        if (!(_674 > 0.75f)) {
          _678 = (int)(uint)((int)(_673 != 0));
          _682 = (_582 * _542) + _561;
          _683 = (_582 * _544) + _562;
          _684 = (_582 * _545) + _563;
          _685 = _582 * 1.1f;
          _686 = (int)(_566) + (int)(1);
          if ((uint)_686 < (uint)8) {
            _561 = _682;
            _562 = _683;
            _563 = _684;
            _564 = _627;
            _565 = _685;
            _566 = _686;
            _567 = _678;
            _568 = _674;
            continue;
          } else {
            _689 = 0;
          }
        } else {
          _689 = _580;
        }
        break;
        break;
      }
      _690 = _435 + _368;
      _691 = _439 + _369;
      _692 = _443 + _370;
      _695 = saturate(saturate(_674 * 1.1f));  // [sem: expr_sat]
      _699 = select(((uint)((int)(_689) + (int)(-97)) < (uint)2), (_695 * 0.33f), _695);
      if (_61 == 15) {
        _705 = saturate(_699 * 2.0f);  // [sem: expr_sat]
      } else {
        _705 = _699;  // [sem: expr_sat]
      }
      _706 = 1.0f - _705;
      _709 = ((uint)((int)(_689) + (int)(-51)) < (uint)17);
      _711 = select(and(((uint)_149 > (uint)16), _709), 0.3f, _706);
      _715 = (_711 * _435) + _365;
      _716 = (_711 * _439) + _366;
      _717 = (_711 * _443) + _367;
      _718 = _372 + 1.0f;
      _719 = _435 - (_143 * _139);
      _720 = _439 - (_143 * _140);
      _721 = _443 - (_143 * _141);
      _723 = rsqrt(dot(float3(_719, _720, _721), float3(_719, _720, _721)));  // [sem: invLength]
      _728 = saturate(dot(float3(_202, _203, _204), float3((_723 * _719), (_723 * _720), (_723 * _721))));  // [sem: expr_sat]
      _731 = 1.0f - ((_728 * _728) * 0.35999995f);
      _733 = 0.20371833f / (_731 * _731);
      _735 = (_733 * _706) + _373;
      _736 = _733 + _374;
      _739 = or((((int)(_673) | (int)(_375)) != 0), _709);
      _740 = (int)(uint)(_739);
      _741 = (int)(_376) + (int)(1);
      if ((uint)_741 < (uint)_157) {
        _365 = _715;
        _366 = _716;
        _367 = _717;
        _368 = _690;
        _369 = _691;
        _370 = _692;
        _371 = _444;
        _372 = _718;
        _373 = _735;
        _374 = _736;
        _375 = _740;
        _376 = _741;
        continue;
      }
      break;
      break;
    }
    _355 = saturate(_735 / max(1e-06f, _736));  // [sem: expr_sat]
    _362 = sqrt(((_691 * _691) + (_690 * _690)) + (_692 * _692)) * _718;
    if (!(_362 == 0.0f)) {
      _745 = ((float)((uint)((uint)(_157)))) / _362;
      _750 = (_745 * _715);
      _751 = (_745 * _716);
      _752 = (_745 * _717);
    } else {
      _750 = _715;
      _751 = _716;
      _752 = _717;
    }
    _758 = sqrt(((_751 * _751) + (_750 * _750)) + (_752 * _752));
    if (!(_758 == 0.0f)) {
      _767 = (_750 / _758);
      _768 = (_751 / _758);
      _769 = (_752 / _758);
    } else {
      _767 = _202;
      _768 = _203;
      _769 = _204;
    }
    if (!_150) {
      _778 = (1.0f - (saturate(select(_739, 0.0f, 1.0f)) * saturate(1.0f - _355)));
    } else {
      _778 = 1.0f;
    }
    _780 = _shadowAOParams.w;
    __3__38__0__1__g_bentConeResultUAV[int2(_44, _46)] = float4(((_767 * 0.5f) + 0.5f), ((_768 * 0.5f) + 0.5f), ((_769 * 0.5f) + 0.5f), saturate(1.0f - _758));
    _792 = ((_780 + _778) - (_780 * _778));
    // RenoDX: >>> [Patch: FoliageAOBentConeVisibility] [Version: 1.16.00]
    // Description: After the AO solve, the native code softens bent-cone visibility toward white by blending with the global AO strength parameter, which washes out the contact occlusion that foliage relies on. When the foliage AO feature is enabled, this block blends foliage stencil pixels (stencil ids 12-18) back toward the unsoftened bent-cone visibility so downstream diffuse lighting receives stronger leaf and grass occlusion. The blend weight is the feature strength, so at strength 0 the value is the native softened result and non-foliage stencil ids are never touched.
    if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_61 - 12) < 7u)) {
      _792 = lerp(_792, _778, FOLIAGE_AO_STRENGTH);
    }
    // RenoDX: <<< [Patch: FoliageAOBentConeVisibility]
    _793 = _355;
  }
  __3__38__0__1__g_sceneAOResultUAV[int2(_44, _46)] = float2(_792, _793);
}
