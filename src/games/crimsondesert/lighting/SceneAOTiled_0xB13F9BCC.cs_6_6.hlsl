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
  float _193;
  float _202;
  float _228;
  float _229;
  float _230;
  int _374;
  float _385;
  float _400;
  float _401;
  float _402;
  float _403;
  float _404;
  float _405;
  int _406;
  float _407;
  float _408;
  float _409;
  int _410;
  int _411;
  float _581;
  float _582;
  float _583;
  float _584;
  float _585;
  int _586;
  int _587;
  float _588;
  int _629;
  int _647;
  float _648;
  float _672;
  float _673;
  int _694;
  float _695;
  int _710;
  float _726;
  float _771;
  float _772;
  float _773;
  float _788;
  float _789;
  float _790;
  float _799;
  float _813;
  float _814;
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
  int _183;
  float _185;
  float _188;
  int _194;
  float _221;
  float _223;
  uint _241;
  uint _249;
  uint _257;
  uint _265;
  uint _273;
  uint _281;
  uint _289;
  uint _297;
  uint _305;
  uint _313;
  uint _321;
  uint _329;
  uint _337;
  uint _345;
  uint _353;
  uint _361;
  uint _375;
  float _381;
  float _386;
  float _390;
  float _397;
  int _414;
  float _426;
  float _427;
  float _430;
  float _433;
  float _434;
  float _436;
  float _439;
  float _440;
  float _441;
  float _442;
  float _451;
  float _455;
  float _459;
  uint _460;
  float _466;
  float _467;
  float _468;
  float _469;
  float _471;
  float _472;
  float _473;
  float _474;
  float _476;
  float _477;
  float _478;
  float _479;
  float _481;
  float _482;
  float _483;
  float _484;
  float _496;
  float _500;
  float _504;
  float _505;
  float _506;
  float _522;
  float _523;
  float _524;
  float _525;
  float _529;
  float _530;
  float _533;
  float _542;
  float _543;
  float _549;
  float _550;
  float _560;
  float _562;
  float _564;
  float _565;
  float _572;
  uint _594;
  float _599;
  int _600;
  float _602;
  float _603;
  float _605;
  float _607;
  float _608;
  float _611;
  float _613;
  bool _626;
  int _627;
  float _639;
  float _659;
  float _661;
  int _699;
  float _703;
  float _704;
  float _705;
  float _706;
  int _707;
  float _711;
  float _712;
  float _713;
  float _716;
  float _720;
  float _727;
  bool _730;
  float _732;
  float _736;
  float _737;
  float _738;
  float _739;
  float _740;
  float _741;
  float _742;
  float _744;
  float _749;
  float _752;
  float _754;
  float _756;
  float _757;
  bool _760;
  int _761;
  int _762;
  float _766;
  float _779;
  float _801;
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
    _813 = _97;
    _814 = _97;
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
    _183 = select(_150, 8, 6);
    _185 = _screenPercentage.x;
    _188 = ((_52 * 16.0f) * _102) * _185;
    if (_150) {
      _193 = max(0.05f, _188);
    } else {
      _193 = (_188 * 4.0f);
    }
    _194 = _57 & 126;
    if (or(((_57 & 124) == 64), (_61 == 52))) {
      _202 = max(0.02f, _193);
    } else {
      _202 = _193;
    }
    if (and(or((_61 == 107), or((_61 == 18), or((_194 == 16), or((_194 == 12), or((_61 == 40), ((uint)((int)(_61) + (int)(-19)) < (uint)2)))))), (!_150))) {
      _221 = saturate(_102 * 0.02f) + _85;
      _223 = rsqrt(dot(float3(_84, _221, _86), float3(_84, _221, _86)));  // [sem: invLength]
      _228 = (_223 * _84);
      _229 = (_223 * _221);
      _230 = (_223 * _86);
    } else {
      _228 = _84;
      _229 = _85;
      _230 = _86;
    }
    _241 = (uint)((uint)((((int)((uint)((uint)((uint)(_148)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_148)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_148)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_48 * _151) + _47));
    _249 = (uint)((uint)((((int)((uint)((uint)((uint)(_241)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_241)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_241)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_148));
    _257 = (uint)((uint)((((int)((uint)((uint)((uint)(_249)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_249)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_249)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_241));
    _265 = (uint)((uint)((((int)((uint)((uint)((uint)(_257)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_257)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_257)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_249));
    _273 = (uint)((uint)((((int)((uint)((uint)((uint)(_265)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_265)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_265)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_257));
    _281 = (uint)((uint)((((int)((uint)((uint)((uint)(_273)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_273)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_273)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_265));
    _289 = (uint)((uint)((((int)((uint)((uint)((uint)(_281)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_281)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_281)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_273));
    _297 = (uint)((uint)((((int)((uint)((uint)((uint)(_289)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_289)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_289)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_281));
    _305 = (uint)((uint)((((int)((uint)((uint)((uint)(_297)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_297)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_297)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_289));
    _313 = (uint)((uint)((((int)((uint)((uint)((uint)(_305)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_305)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_305)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_297));
    _321 = (uint)((uint)((((int)((uint)((uint)((uint)(_313)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_313)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_313)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_305));
    _329 = (uint)((uint)((((int)((uint)((uint)((uint)(_321)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_321)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_321)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_313));
    _337 = (uint)((uint)((((int)((uint)((uint)((uint)(_329)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_329)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_329)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_321));
    _345 = (uint)((uint)((((int)((uint)((uint)((uint)(_337)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_337)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_337)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_329));
    _353 = (uint)((uint)((((int)((uint)((uint)((uint)(_345)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_345)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_345)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_337));
    _361 = (uint)((uint)((((int)((uint)((uint)((uint)(_353)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_353)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_353)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_345));
    if ((_353 & 16777215) == 0) {
      _374 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_361)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_361)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_361)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_353))));
    } else {
      _374 = _353;
    }
    _375 = (uint)((uint)(_374)) * (uint)(48271);
    if (!_150) {
      _381 = (float)((uint)((uint)(_183)));
      _385 = (_381 / (_381 + -1.5f));
    } else {
      _385 = 1.0f;
    }
    _386 = _385 * select(_177, 0.02f, _202);
    _400 = 0.0f;
    _401 = 0.0f;
    _402 = 0.0f;
    _403 = 0.0f;
    _404 = 0.0f;
    _405 = 0.0f;
    _406 = _375;
    _407 = 0.0f;
    _408 = 0.0f;
    _409 = 0.0f;
    _410 = 0;
    _411 = 0;
    while(true) {
      _414 = ((int)((uint)((uint)((uint)(_411)) * (uint)((uint)((int)max((uint)(1), (uint)(select(_177, 0, select(_176, 3, 7))))))) + (uint)((uint)(((float)((uint)((uint)(_375 & 16777215)))) * 1.5258193e-05f)))) & 31;
      _426 = frac((((float)((uint)((uint)(_414)))) * 0.03125f) + (((float)((uint)((uint)(((int)((uint)(_170 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f)) * 6.2831855f;
      _427 = sqrt(((float)((uint)((uint)(reversebits(_414) ^ ((int)((uint)(_170 * 2.8747837e+08f))))))) * 2.3283064e-10f);
      _430 = sqrt(1.0f - (_427 * _427));
      _433 = cos(_426) * _430;
      _434 = sin(_426) * _430;
      _436 = select((_230 >= 0.0f), 1.0f, -1.0f);
      _439 = -0.0f - (1.0f / (_436 + _230));
      _440 = _229 * _439;
      _441 = _440 * _228;
      _442 = _436 * _228;
      _451 = mad(_427, _228, mad(_434, _441, ((((_442 * _228) * _439) + 1.0f) * _433)));
      _455 = mad(_427, _229, mad(_434, (_436 + (_440 * _229)), ((_433 * _436) * _441)));
      _459 = mad(_427, _230, mad(_434, (-0.0f - _229), (-0.0f - (_442 * _433))));
      _460 = (uint)((uint)(_406)) * (uint)(48271);
      _466 = _viewProjRelative[0].x;
      _467 = _viewProjRelative[1].x;
      _468 = _viewProjRelative[2].x;
      _469 = _viewProjRelative[3].x;
      _471 = _viewProjRelative[0].y;
      _472 = _viewProjRelative[1].y;
      _473 = _viewProjRelative[2].y;
      _474 = _viewProjRelative[3].y;
      _476 = _viewProjRelative[0].z;
      _477 = _viewProjRelative[1].z;
      _478 = _viewProjRelative[2].z;
      _479 = _viewProjRelative[3].z;
      _481 = _viewProjRelative[0].w;
      _482 = _viewProjRelative[1].w;
      _483 = _viewProjRelative[2].w;
      _484 = _viewProjRelative[3].w;
      _496 = mad(_478, _141, mad(_473, _140, (_468 * _139))) + _483;
      _500 = mad(_479, _141, mad(_474, _140, (_469 * _139))) + _484;
      _504 = (_451 * _386) + _139;
      _505 = (_455 * _386) + _140;
      _506 = (_459 * _386) + _141;
      _522 = mad(_479, _506, mad(_474, _505, (_469 * _504))) + _484;
      _523 = (mad(_476, _141, mad(_471, _140, (_466 * _139))) + _481) / _500;
      _524 = (mad(_477, _141, mad(_472, _140, (_467 * _139))) + _482) / _500;
      _525 = _496 / _500;
      _529 = ((mad(_476, _506, mad(_471, _505, (_466 * _504))) + _481) / _522) - _523;
      _530 = ((mad(_477, _506, mad(_472, _505, (_467 * _504))) + _482) / _522) - _524;
      _533 = 1.0f / ((float)((uint)((uint)(_183))));
      _542 = max(_533, (1.0f / min(1.0f, (max((abs(_529) * _151), (abs(_530) * _152)) * _533))));
      _543 = _542 * (((mad(_478, _506, mad(_473, _505, (_468 * _504))) + _483) / _522) - _525);
      _549 = _proj[2].z;
      _550 = _proj[3].z;
      _560 = _542 * _533;
      _562 = (_529 * 0.5f) * _560;
      _564 = (_530 * -0.5f) * _560;
      _565 = _543 * _533;
      _572 = max(((((float)((uint)((uint)(_460 & 16777215)))) * 1.4901161e-08f) + 0.01f), (1.0f / max((abs(_562) * _151), (abs(_564) * _152))));
      _581 = (((_523 * 0.5f) + 0.5f) + (_572 * _562));
      _582 = ((0.5f - (_524 * 0.5f)) + (_572 * _564));
      _583 = ((_572 * _565) + _525);
      _584 = 0.0f;
      _585 = 0.25f;
      _586 = 0;
      _587 = 0;
      _588 = 0.0f;
      while(true) {
        _594 = __3__36__0__0__g_depthStencil.Load(int3(((int)(_581 * _151)), ((int)(_582 * _152)), 0));  // [sem: _3__36__0__0__g_depthStencil_load]
        _599 = ((float)((uint)((uint)(_594.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _600 = ((uint)((uint)(_594.x)) >> 24) & 127;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _602 = select((_586 == 2), 1.2f, _585);
        _603 = _583 - _599;
        _605 = _nearFarProj.x;
        _607 = _605 / max(1e-07f, _599);
        _608 = (_533 * _386) * _602;
        _611 = _607 - (_605 / max(1e-07f, _583));
        _613 = (max(abs(_543), (_525 - ((mad(_549, _102, 0.0f) + _496) / (mad(_550, _102, 0.0f) + _500)))) * 0.34f) * max(0.0625f, _533);
        bool __branch_chain_580;
        if (!(abs(_603 + _613) < _613)) {
          _629 = 0;
          __branch_chain_580 = true;
        } else {
          _626 = (_611 > select((_600 == 5), -0.08f, (-0.0f - max(0.03f, min((_607 * 0.5f), ((_607 * _607) * 0.01f))))));
          _627 = (int)(uint)(_626);
          if (!_626) {
            _629 = _627;
            __branch_chain_580 = true;
          } else {
            _647 = _627;
            _648 = _584;
            __branch_chain_580 = false;
          }
        }
        if (__branch_chain_580) {
          if (and((_584 == 0.0f), (_603 < 0.0f))) {
            _647 = _629;
            _648 = (-0.0f - _611);
          } else {
            if (_584 > 0.0f) {
              _639 = _608 * 1.5f;
              if (or((_584 < _639), (_603 > 0.0f))) {
                _647 = ((int)(uint)((int)((_584 - _639) < 0.0f)));
                _648 = 0.0f;
              } else {
                _647 = _629;
                _648 = _584;
              }
            } else {
              _647 = _629;
              _648 = _584;
            }
          }
        }
        if (!(_647 == 0)) {
          if (!(_600 == 66)) {
            _659 = _terrainNormalParams.z;
            _661 = select((_659 > 0.0f), 0.2f, 0.6f);
            if (or((_600 == 40), or((_600 == 19), (_600 == 107)))) {
              _672 = _661;
              _673 = max(0.1f, (1.0f - (_607 * 0.01f)));
            } else {
              _672 = _661;
              _673 = 1.0f;
            }
          } else {
            _672 = 0.6f;
            _673 = 1.0f;
          }
          _694 = ((int)((int)(uint)((int)((uint)((int)(_600) + (int)(-51)) < (uint)17))) | (int)(_587));
          // [sem: expr_sat]
          // RenoDX: >>> [Patch: FoliageAORange] [Version: 1.16.00]
          // Description: Foliage stencil pixels can retain scene AO farther into the mid-distance. The feature-off and non-foliage paths route the exact native distance fade into the otherwise unchanged AO expression.
          float _renodxAODistanceFade = 1.0f - saturate(max((_607 + -100.0f), 0.0f) * 0.05f);
          if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_61 - 12) < 7u)) {
            _renodxAODistanceFade = 1.0f - saturate(max((_607 + -200.0f), 0.0f) * 0.005f);
          }
          _695 = saturate((saturate(1.0f - exp2(log2(_672) * max(_673, (((_608 * 20.0f) * (_renodxAODistanceFade)) / ((_607 * 0.2f) + 1.0f))))) * (1.0f - _588)) + _588);
          // RenoDX: <<< [Patch: FoliageAORange]
        } else {
          _694 = _587;
          _695 = _588;  // [sem: expr_sat]
        }
        [branch]
        if (!(_695 > 0.75f)) {
          _699 = (int)(uint)((int)(_694 != 0));
          _703 = (_602 * _562) + _581;
          _704 = (_602 * _564) + _582;
          _705 = (_602 * _565) + _583;
          _706 = _602 * 1.1f;
          _707 = (int)(_586) + (int)(1);
          if ((uint)_707 < (uint)_183) {
            _581 = _703;
            _582 = _704;
            _583 = _705;
            _584 = _648;
            _585 = _706;
            _586 = _707;
            _587 = _699;
            _588 = _695;
            continue;
          } else {
            _710 = 0;
          }
        } else {
          _710 = _600;
        }
        break;
        break;
      }
      _711 = _451 + _403;
      _712 = _455 + _404;
      _713 = _459 + _405;
      _716 = saturate(saturate(_695 * 1.1f));  // [sem: expr_sat]
      _720 = select(((uint)((int)(_710) + (int)(-97)) < (uint)2), (_716 * 0.33f), _716);
      if (_61 == 15) {
        _726 = saturate(_720 * 2.0f);  // [sem: expr_sat]
      } else {
        _726 = _720;  // [sem: expr_sat]
      }
      _727 = 1.0f - _726;
      _730 = ((uint)((int)(_710) + (int)(-51)) < (uint)17);
      _732 = select(and(((uint)_149 > (uint)16), _730), 0.3f, _727);
      _736 = (_732 * _451) + _400;
      _737 = (_732 * _455) + _401;
      _738 = (_732 * _459) + _402;
      _739 = _407 + 1.0f;
      _740 = _451 - (_143 * _139);
      _741 = _455 - (_143 * _140);
      _742 = _459 - (_143 * _141);
      _744 = rsqrt(dot(float3(_740, _741, _742), float3(_740, _741, _742)));  // [sem: invLength]
      _749 = saturate(dot(float3(_228, _229, _230), float3((_744 * _740), (_744 * _741), (_744 * _742))));  // [sem: expr_sat]
      _752 = 1.0f - ((_749 * _749) * 0.35999995f);
      _754 = 0.20371833f / (_752 * _752);
      _756 = (_754 * _727) + _408;
      _757 = _754 + _409;
      _760 = or((((int)(_694) | (int)(_410)) != 0), _730);
      _761 = (int)(uint)(_760);
      _762 = (int)(_411) + (int)(1);
      if ((uint)_762 < (uint)_179) {
        _400 = _736;
        _401 = _737;
        _402 = _738;
        _403 = _711;
        _404 = _712;
        _405 = _713;
        _406 = _460;
        _407 = _739;
        _408 = _756;
        _409 = _757;
        _410 = _761;
        _411 = _762;
        continue;
      }
      break;
      break;
    }
    _390 = saturate(_756 / max(1e-06f, _757));  // [sem: expr_sat]
    _397 = sqrt(((_712 * _712) + (_711 * _711)) + (_713 * _713)) * _739;
    if (!(_397 == 0.0f)) {
      _766 = ((float)((uint)((uint)(_179)))) / _397;
      _771 = (_766 * _736);
      _772 = (_766 * _737);
      _773 = (_766 * _738);
    } else {
      _771 = _736;
      _772 = _737;
      _773 = _738;
    }
    _779 = sqrt(((_772 * _772) + (_771 * _771)) + (_773 * _773));
    if (!(_779 == 0.0f)) {
      _788 = (_771 / _779);
      _789 = (_772 / _779);
      _790 = (_773 / _779);
    } else {
      _788 = _228;
      _789 = _229;
      _790 = _230;
    }
    if (!_150) {
      _799 = (1.0f - (saturate(select(_760, 0.0f, 1.0f)) * saturate(1.0f - _390)));
    } else {
      _799 = 1.0f;
    }
    _801 = _shadowAOParams.w;
    __3__38__0__1__g_bentConeResultUAV[int2(_44, _46)] = float4(((_788 * 0.5f) + 0.5f), ((_789 * 0.5f) + 0.5f), ((_790 * 0.5f) + 0.5f), saturate(1.0f - _779));
    _813 = ((_801 + _799) - (_801 * _799));
    // RenoDX: >>> [Patch: FoliageAOBentConeVisibility] [Version: 1.16.00]
    // Description: After the AO solve, the native code softens bent-cone visibility toward white by blending with the global AO strength parameter, which washes out the contact occlusion that foliage relies on. When the foliage AO feature is enabled, this block blends foliage stencil pixels (stencil ids 12-18) back toward the unsoftened bent-cone visibility so downstream diffuse lighting receives stronger leaf and grass occlusion. The blend weight is the feature strength, so at strength 0 the value is the native softened result and non-foliage stencil ids are never touched.
    if (FOLIAGE_AO_STRENGTH > 0.0f && ((uint)(_61 - 12) < 7u)) {
      _813 = lerp(_813, _799, FOLIAGE_AO_STRENGTH);
    }
    // RenoDX: <<< [Patch: FoliageAOBentConeVisibility]
    _814 = _390;
  }
  __3__38__0__1__g_sceneAOResultUAV[int2(_44, _46)] = float2(_813, _814);
}
