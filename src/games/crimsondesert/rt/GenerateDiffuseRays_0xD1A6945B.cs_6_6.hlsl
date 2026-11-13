// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Read the RenoDX graphics settings and include the sampling helpers shared by the diffuse-lighting shaders.
#include "../shared.h"
#include "rr_ladder_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<uint2> __3__36__0__0__g_normalDepthHalf : register(t66, space36);

Texture2D<float4> __3__36__0__0__g_tiledRadianceCachePlanePrev : register(t89, space36);

Texture2D<float> __3__36__0__0__g_tiledRadianceCachePDFPrev : register(t118, space36);

RWTexture2D<float4> __3__38__0__1__g_raytracingHitResultUAV : register(u43, space38);

RWTexture2D<float> __3__38__0__1__g_raytracingDiffuseRayInversePDFUAV : register(u44, space38);

cbuffer __1__3__0__0__PipelineProperty : register(b0, space3) {
  float2 g_screenSpaceScale : packoffset(c000.x);
  float2 __padding : packoffset(c000.z);
};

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

cbuffer __3__1__0__0__RenderVoxelConstants : register(b0, space1) {
  float4 _renderParams : packoffset(c000.x);
  float4 _renderParams2 : packoffset(c001.x);
  float4 _cubemapViewPosRelative : packoffset(c002.x);
  float4 _lightingParams : packoffset(c003.x);
  float4 _tiledRadianceCacheParams : packoffset(c004.x);
  float _rtaoIntensity : packoffset(c005.x);
  uint _enableSpecularBlur : packoffset(c005.y);
};

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }

static const int _global_0[32] = { -7, -8, 0, -7, -4, -6, 3, -5, 7, -4, -1, -3, -5, -2, 4, -1, -8, 0, 1, 1, -3, 2, 5, 3, -6, 4, 2, 5, -2, 6, 6, 7 };
groupshared float _global_1[256];
groupshared float _global_2[192];

[numthreads(8, 8, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  int _15;
  int _16;
  float _56;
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
  float _88;
  float _89;
  float _94;
  float _95;
  float _100;
  float _101;
  bool _163;
  int _452;
  int _667;
  int _879;
  int _1091;
  int _1457;
  int _1671;
  float _1679;
  int _1680;
  float _1685;
  int _1686;
  float _1737;
  int _1738;
  float _1739;
  int _1740;
  int _1741;
  int _1744;
  float _1745;
  bool _1802;
  int _1803;
  int _1804;
  float _1805;
  int _1992;
  int _2020;
  int _2157;
  float _2200;
  float _2201;
  float _2202;
  float _2203;
  float _2230;
  float _2231;
  float _2232;
  float _2233;
  float _110;
  float _112;
  float _148;
  float _149;
  float _150;
  float _151;
  float _166;
  float _177;
  float _178;
  float _183;
  uint _186;
  uint _187;
  float _215;
  float _223;
  float _224;
  float _225;
  float _226;
  uint _246;
  uint _247;
  int _249;
  float _270;
  float _271;
  int _274;
  int _275;
  float _278;
  float _279;
  float _280;
  float _281;
  int _286;
  int _287;
  int _288;
  int _289;
  float _290;
  float _291;
  float _292;
  float _293;
  float _303;
  float _304;
  float _305;
  float _306;
  uint _307;
  int _317;
  uint _318;
  uint _319;
  uint _327;
  uint _335;
  uint _343;
  uint _351;
  uint _359;
  uint _367;
  uint _375;
  uint _383;
  uint _391;
  uint _399;
  uint _407;
  uint _415;
  uint _423;
  uint _431;
  uint _439;
  int _459;
  int _472;
  int _473;
  float _485;
  float _488;
  float _489;
  float _525;
  uint _533;
  uint _534;
  uint _542;
  uint _550;
  uint _558;
  uint _566;
  uint _574;
  uint _582;
  uint _590;
  uint _598;
  uint _606;
  uint _614;
  uint _622;
  uint _630;
  uint _638;
  uint _646;
  uint _654;
  int _674;
  int _686;
  float _698;
  float _701;
  float _702;
  float _738;
  uint _746;
  uint _754;
  uint _762;
  uint _770;
  uint _778;
  uint _786;
  uint _794;
  uint _802;
  uint _810;
  uint _818;
  uint _826;
  uint _834;
  uint _842;
  uint _850;
  uint _858;
  uint _866;
  int _886;
  float _910;
  float _913;
  float _914;
  float _950;
  uint _958;
  uint _966;
  uint _974;
  uint _982;
  uint _990;
  uint _998;
  uint _1006;
  uint _1014;
  uint _1022;
  uint _1030;
  uint _1038;
  uint _1046;
  uint _1054;
  uint _1062;
  uint _1070;
  uint _1078;
  int _1098;
  float _1122;
  float _1125;
  float _1126;
  float _1162;
  float _1166;
  float _1169;
  float _1177;
  float _1178;
  float _1179;
  float _1186;
  float _1187;
  float _1188;
  float _1195;
  float _1196;
  float _1197;
  float _1204;
  float _1205;
  float _1206;
  bool _1214;
  bool _1215;
  bool _1220;
  float _1233;
  float _1238;
  float _1239;
  float _1240;
  float _1241;
  float _1250;
  float _1251;
  float _1252;
  float _1253;
  float _1254;
  float _1255;
  float _1256;
  float _1257;
  float _1278;
  float _1307;
  float _1308;
  float _1309;
  float _1310;
  float _1313;
  int _1324;
  uint _1332;
  uint _1340;
  uint _1348;
  uint _1356;
  uint _1364;
  uint _1372;
  uint _1380;
  uint _1388;
  uint _1396;
  uint _1404;
  uint _1412;
  uint _1420;
  uint _1428;
  uint _1436;
  uint _1444;
  float _1465;
  float _1466;
  float _1467;
  int _1470;
  uint _1471;
  int _1476;
  float _1493;
  float _1494;
  float _1498;
  float _1500;
  float _1501;
  float _1506;
  float _1507;
  float _1509;
  float _1510;
  float _1511;
  float _1512;
  float _1515;
  float _1518;
  float _1520;
  float _1527;
  bool _1528;
  float _1529;
  float _1530;
  float _1531;
  float _1532;
  uint _1538;
  uint _1546;
  uint _1554;
  uint _1562;
  uint _1570;
  uint _1578;
  uint _1586;
  uint _1594;
  uint _1602;
  uint _1610;
  uint _1618;
  uint _1626;
  uint _1634;
  uint _1642;
  uint _1650;
  uint _1658;
  int _1682;
  float _1733;
  int _1734;
  float _1791;
  float _1792;
  int _1795;
  int _1806;
  uint _1814;
  uint _1835;
  float _1838;
  float _1839;
  float _1843;
  float _1845;
  float _1846;
  float _1851;
  float _1852;
  int _1859;
  uint _1867;
  uint _1875;
  uint _1883;
  uint _1891;
  uint _1899;
  uint _1907;
  uint _1915;
  uint _1923;
  uint _1931;
  uint _1939;
  uint _1947;
  uint _1955;
  uint _1963;
  uint _1971;
  uint _1979;
  float _2000;
  float _2001;
  float _2002;
  float _2004;
  float _2005;
  float _2006;
  float _2007;
  float _2010;
  float _2013;
  float _2015;
  uint _2024;
  uint _2032;
  uint _2040;
  uint _2048;
  uint _2056;
  uint _2064;
  uint _2072;
  uint _2080;
  uint _2088;
  uint _2096;
  uint _2104;
  uint _2112;
  uint _2120;
  uint _2128;
  uint _2136;
  uint _2144;
  uint _2162;
  float _2169;
  float _2172;
  float _2179;
  float _2181;
  float _2184;
  float _2190;
  float _2191;
  float _2194;
  float _2205;
  float _2208;
  float _2209;
  float _2210;
  float _2211;
  int __loop_jump_target = -1;
  _15 = (int)(SV_GroupIndex) & 7;
  _16 = (uint)(SV_GroupIndex) >> 3;
  _global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_15)) + (uint)((uint)((uint)(_16)) * (uint)(8))) * (uint)(4))))), 255u)] = 0.0f;
  _global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_15)) + (uint)((uint)((uint)(_16)) * (uint)(8))) * (uint)(4))))), 255u)] = 0.0f;
  _global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_15)) + (uint)((uint)((uint)(_16)) * (uint)(8))) * (uint)(4))))), 255u)] = 0.0f;
  _global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_15)) + (uint)((uint)((uint)(_16)) * (uint)(8))) * (uint)(4))))), 255u)] = 0.0f;
  _global_2[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_15)) + (uint)((uint)((uint)(_16)) * (uint)(8))) * (uint)(3))))), 191u)] = 0.0f;
  _global_2[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_15)) + (uint)((uint)((uint)(_16)) * (uint)(8))) * (uint)(3))))), 191u)] = 0.0f;
  _global_2[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_15)) + (uint)((uint)((uint)(_16)) * (uint)(8))) * (uint)(3))))), 191u)] = 0.0f;
  GroupMemoryBarrierWithGroupSync();
  _56 = g_screenSpaceScale.x * _bufferSizeAndInvSize.x;
  _58 = __3__36__0__0__g_normalDepthHalf.Load(int3((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y), 0));  // [sem: _3__36__0__0__g_normalDepthHalf_load]
  _61 = (uint)((uint)(_58.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_load_derived]
  _64 = ((float)((uint)((uint)(_58.y & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_normalDepthHalf_load_derived]
  _65 = _61 & 127;
  _80 = min(1.0f, ((((float)((uint)((uint)(_58.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_load_derived]
  _81 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_58.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_load_derived]
  _82 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_58.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_load_derived]
  _84 = rsqrt(dot(float3(_80, _81, _82), float3(_80, _81, _82)));  // [sem: invLength]
  _85 = _84 * _80;
  _86 = _84 * _81;
  _87 = _84 * _82;
  _88 = (float)((uint)(SV_DispatchThreadID.x));
  _89 = (float)((uint)(SV_DispatchThreadID.y));
  _94 = _bufferSizeAndInvSize.z * (_88 + 0.5f);
  _95 = _bufferSizeAndInvSize.w * (_89 + 0.5f);
  _100 = max(1e-07f, _64);
  _101 = _nearFarProj.x / _100;
  if ((!(_64 < 1e-07f)) && (!(_64 == 1.0f))) {
    _110 = (_94 * 4.0f) + -1.0f;
    _112 = 1.0f - (_95 * 4.0f);
    _148 = mad((_invViewProjRelative[3].z), _100, mad((_invViewProjRelative[3].y), _112, ((_invViewProjRelative[3].x) * _110))) + (_invViewProjRelative[3].w);
    _149 = (mad((_invViewProjRelative[0].z), _100, mad((_invViewProjRelative[0].y), _112, ((_invViewProjRelative[0].x) * _110))) + (_invViewProjRelative[0].w)) / _148;
    _150 = (mad((_invViewProjRelative[1].z), _100, mad((_invViewProjRelative[1].y), _112, ((_invViewProjRelative[1].x) * _110))) + (_invViewProjRelative[1].w)) / _148;
    _151 = (mad((_invViewProjRelative[2].z), _100, mad((_invViewProjRelative[2].y), _112, ((_invViewProjRelative[2].x) * _110))) + (_invViewProjRelative[2].w)) / _148;
    if ((uint)_65 > (uint)11) {
      if (!(((uint)_65 < (uint)21) || (_65 == 107))) {
        _163 = (_65 == 40);
      } else {
        _163 = true;
      }
    } else {
      if (!((_61 & 126) == 6)) {
        _163 = (_65 == 40);
      } else {
        _163 = true;
      }
    }
    _166 = (float)((uint)((uint)(_frameNumber.x)));
    _177 = (frac(((_166 * 92.0f) + _88) * 0.0078125f) * 128.0f) + -64.34062f;
    _178 = (frac(((_166 * 71.0f) + _89) * 0.0078125f) * 128.0f) + -72.46562f;
    _183 = frac(dot(float3((_177 * _177), (_178 * _178), (_178 * _177)), float3(20.390625f, 60.703125f, 2.4281209f)));
    // RenoDX: >>> [Patch: SPMISDecorrelation] [Version: 1.13.00]
    // Description: Decorrelates the Hammersley sample-scrambling keys at the point where
    // this raygen shader derives its Cranley-Patterson rotation key (_186, 16 bits used)
    // and its radical-inverse XOR-scramble key (_187, 32 bits used). The native keys come
    // from a quadratic frac-hash of ((92*frame + x) mod 128, (71*frame + y) mod 128), so
    // the scramble lattice repeats every 128 pixels across the screen and cycles with
    // 32/128-frame temporal periods - a shared sampling pattern that violates the
    // independent-samples assumption DLSS Ray Reconstruction is trained for (NVIDIA
    // DLSS-RR Integration Guide section 3.5). This scramble decorrelation is part of the
    // shared conditioning that runs on every exposed SPMIS tier and the unexposed RT_QUALITY==1
    // conditioning baseline (RT_QUALITY==2 "SPMIS Balanced", ==3 "SPMIS Boosted"); it changes no light energy, only the
    // cross-pixel/cross-frame sampling correlation, so it is safe on the noise-only RT_QUALITY==1
    // tier. Off (RT_QUALITY==0) keeps this raygen fully native.
    // The keys are instead drawn from a second, independent extraction of the
    // shader's own per-pixel per-frame TEA hash (same Zafar/Olano key schedule and
    // (pixel_index, frame) seeding as the sampling stream already inlined below; extended
    // rounds + stream salt keep the keys structurally distinct from and statistically
    // independent of the sampling stream - no shared seed within any realistic run, and
    // residual chance collisions of ~2^-32 per word are harmless). Both key
    // words stay uniformly distributed, so the Hammersley stratification and every
    // downstream use are distribution-identical; only the cross-pixel/cross-frame
    // correlation is removed. With the lane off, the native key derivation is executed
    // unchanged.
    if (RR_ENABLED == 1.f && (RT_QUALITY == 1.f || RT_QUALITY == 2.f || RT_QUALITY == 3.f)) {
      const uint2 rr_ladder_keys = RRLadder_TeaSecondExtraction(uint((_56 * _89) + _88), _frameNumber.x, 0u);
      _186 = rr_ladder_keys.x;
      _187 = rr_ladder_keys.y;
    } else {
      _186 = (uint)(_183 * 5.1540816e+07f);
      _187 = (uint)(_183 * 2.8747837e+08f);
    }
    // RenoDX: <<< [Patch: SPMISDecorrelation]
    _215 = mad((_projToPrevProj[3].z), _64, mad((_projToPrevProj[3].y), _112, ((_projToPrevProj[3].x) * _110))) + (_projToPrevProj[3].w);
    _223 = (((mad((_projToPrevProj[0].z), _64, mad((_projToPrevProj[0].y), _112, ((_projToPrevProj[0].x) * _110))) + (_projToPrevProj[0].w)) / _215) - _110) * 0.5f;
    _224 = (((mad((_projToPrevProj[1].z), _64, mad((_projToPrevProj[1].y), _112, ((_projToPrevProj[1].x) * _110))) + (_projToPrevProj[1].w)) / _215) - _112) * 0.5f;
    _225 = _223 + (_94 * 2.0f);
    _226 = (_95 * 2.0f) - _224;
    if (((_225 >= 0.0f) && (_225 <= 1.0f)) && ((_226 >= 0.0f) && (_226 <= 1.0f))) {
      _246 = (uint)((uint)((int)(_tiledRadianceCacheParams.z))) + (uint)(-1);
      _247 = (uint)((uint)((int)(_tiledRadianceCacheParams.w))) + (uint)(-1);
      _249 = ((int)((uint)(_tiledRadianceCacheParams.y))) & 31;
      _270 = ((((((float)((uint)((uint)((int)((int)((uint)((uint)(min((int)(max((int)(((uint)(SV_DispatchThreadID.x) >> _249)), (int)(0))), (int)(_246)))) << 5)) | (int)(16))))) + 0.5f) * _bufferSizeAndInvSize.z) + _223) * _tiledRadianceCacheParams.z) + -0.5f;
      _271 = ((((((float)((uint)((uint)((int)((int)((uint)((uint)(min((int)(max((int)(((uint)(SV_DispatchThreadID.y) >> _249)), (int)(0))), (int)(_247)))) << 5)) | (int)(16))))) + 0.5f) * _bufferSizeAndInvSize.w) - _224) * _tiledRadianceCacheParams.w) + -0.5f;
      _274 = (int)(floor(_270));
      _275 = (int)(floor(_271));
      _278 = _270 - ((float)((int)(_274)));
      _279 = _271 - ((float)((int)(_275)));
      _280 = 1.0f - _278;
      _281 = 1.0f - _279;
      _286 = min((int)(max((int)(((int)((uint)((uint)(_274)) + (uint)(1)))), (int)(0))), (int)(_246));
      _287 = min((int)(max((int)(((int)((uint)((uint)(_275)) + (uint)(1)))), (int)(0))), (int)(_247));
      _288 = max((int)(0), (int)(_274));
      _289 = max((int)(0), (int)(_275));
      _290 = _281 * _280;
      _291 = _281 * _278;
      _292 = _280 * _279;
      _293 = _279 * _278;
      _303 = _nearFarProj.x / (((float4)(__3__36__0__0__g_tiledRadianceCachePlanePrev.Load(int3(_288, _287, 0)))).w);
      _304 = _nearFarProj.x / (((float4)(__3__36__0__0__g_tiledRadianceCachePlanePrev.Load(int3(_286, _287, 0)))).w);
      _305 = _nearFarProj.x / (((float4)(__3__36__0__0__g_tiledRadianceCachePlanePrev.Load(int3(_286, _275, 0)))).w);
      _306 = _nearFarProj.x / (((float4)(__3__36__0__0__g_tiledRadianceCachePlanePrev.Load(int3(_288, _289, 0)))).w);
      _307 = (uint)((uint)(_frameNumber.x)) + (uint)(-1);
      _317 = (((int)((uint)((uint)((uint)(_307)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531528)))) ^ ((int)((uint)((uint)(_307)) >> 5) + (int)(-939442524));
      _318 = (uint)((uint)(_288)) + (uint)((uint)(_317));
      _319 = (uint)((uint)(_318)) + (uint)((uint)((uint)(_287)) * (uint)((uint)((uint)((uint)(_bufferSizeAndInvSize.x)) >> 5)));
      _327 = (uint)((uint)((((int)((uint)((uint)((uint)(_319)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_319)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_319)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_307));
      _335 = (uint)((uint)((((int)((uint)((uint)((uint)(_327)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_327)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_327)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_319));
      _343 = (uint)((uint)((((int)((uint)((uint)((uint)(_335)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_335)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_335)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_327));
      _351 = (uint)((uint)((((int)((uint)((uint)((uint)(_343)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_343)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_343)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_335));
      _359 = (uint)((uint)((((int)((uint)((uint)((uint)(_351)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_351)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_351)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_343));
      _367 = (uint)((uint)((((int)((uint)((uint)((uint)(_359)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_359)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_359)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_351));
      _375 = (uint)((uint)((((int)((uint)((uint)((uint)(_367)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_367)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_367)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_359));
      _383 = (uint)((uint)((((int)((uint)((uint)((uint)(_375)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_375)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_375)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_367));
      _391 = (uint)((uint)((((int)((uint)((uint)((uint)(_383)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_383)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_383)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_375));
      _399 = (uint)((uint)((((int)((uint)((uint)((uint)(_391)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_391)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_391)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_383));
      _407 = (uint)((uint)((((int)((uint)((uint)((uint)(_399)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_399)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_399)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_391));
      _415 = (uint)((uint)((((int)((uint)((uint)((uint)(_407)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_407)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_407)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_399));
      _423 = (uint)((uint)((((int)((uint)((uint)((uint)(_415)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_415)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_415)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_407));
      _431 = (uint)((uint)((((int)((uint)((uint)((uint)(_423)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_423)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_423)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_415));
      _439 = (uint)((uint)((((int)((uint)((uint)((uint)(_431)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_431)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_431)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_423));
      if ((_431 & 16777215) == 0) {
        _452 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_439)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_439)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_439)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_431))));
      } else {
        _452 = _431;
      }
      _459 = ((int)((uint)(floor(((float)((uint)((uint)(((int)((uint)((uint)(_452)) * (uint)(48271))) & 16777215)))) * 9.536147e-07f)))) & 15;
      _472 = (int)((int)((uint)((uint)(_288)) << 5)) | (int)(16);
      _473 = (int)((int)((uint)((uint)(_287)) << 5)) | (int)(16);
      _485 = ((_bufferSizeAndInvSize.z * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_459)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_472))))) + 0.5f)) + -1.0f;
      _488 = 1.0f - ((_bufferSizeAndInvSize.w * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_459)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_473))))) + 0.5f));
      _489 = max(1e-07f, _303);
      _525 = mad((_invViewProjRelative[3].z), _489, mad((_invViewProjRelative[3].y), _488, (_485 * (_invViewProjRelative[3].x)))) + (_invViewProjRelative[3].w);
      _533 = (uint)((uint)(_286)) + (uint)((uint)(_317));
      _534 = (uint)((uint)((uint)((uint)((uint)(_bufferSizeAndInvSize.x)) >> 5)) * (uint)((uint)(_287))) + (uint)((uint)(_533));
      _542 = (uint)((uint)((((int)((uint)((uint)((uint)(_534)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_534)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_534)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_307));
      _550 = (uint)((uint)((((int)((uint)((uint)((uint)(_542)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_542)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_542)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_534));
      _558 = (uint)((uint)((((int)((uint)((uint)((uint)(_550)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_550)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_550)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_542));
      _566 = (uint)((uint)((((int)((uint)((uint)((uint)(_558)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_558)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_558)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_550));
      _574 = (uint)((uint)((((int)((uint)((uint)((uint)(_566)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_566)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_566)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_558));
      _582 = (uint)((uint)((((int)((uint)((uint)((uint)(_574)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_574)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_574)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_566));
      _590 = (uint)((uint)((((int)((uint)((uint)((uint)(_582)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_582)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_582)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_574));
      _598 = (uint)((uint)((((int)((uint)((uint)((uint)(_590)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_590)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_590)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_582));
      _606 = (uint)((uint)((((int)((uint)((uint)((uint)(_598)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_598)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_598)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_590));
      _614 = (uint)((uint)((((int)((uint)((uint)((uint)(_606)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_606)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_606)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_598));
      _622 = (uint)((uint)((((int)((uint)((uint)((uint)(_614)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_614)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_614)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_606));
      _630 = (uint)((uint)((((int)((uint)((uint)((uint)(_622)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_622)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_622)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_614));
      _638 = (uint)((uint)((((int)((uint)((uint)((uint)(_630)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_630)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_630)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_622));
      _646 = (uint)((uint)((((int)((uint)((uint)((uint)(_638)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_638)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_638)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_630));
      _654 = (uint)((uint)((((int)((uint)((uint)((uint)(_646)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_646)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_646)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_638));
      if ((_646 & 16777215) == 0) {
        _667 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_654)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_654)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_654)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_646))));
      } else {
        _667 = _646;
      }
      _674 = ((int)((uint)(floor(((float)((uint)((uint)(((int)((uint)((uint)(_667)) * (uint)(48271))) & 16777215)))) * 9.536147e-07f)))) & 15;
      _686 = (int)((int)((uint)((uint)(_286)) << 5)) | (int)(16);
      _698 = ((_bufferSizeAndInvSize.z * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_674)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_686))))) + 0.5f)) + -1.0f;
      _701 = 1.0f - ((_bufferSizeAndInvSize.w * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_674)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_473))))) + 0.5f));
      _702 = max(1e-07f, _304);
      _738 = mad((_invViewProjRelative[3].z), _702, mad((_invViewProjRelative[3].y), _701, (_698 * (_invViewProjRelative[3].x)))) + (_invViewProjRelative[3].w);
      _746 = (uint)((uint)((uint)((uint)((uint)(_bufferSizeAndInvSize.x)) >> 5)) * (uint)((uint)(_275))) + (uint)((uint)(_533));
      _754 = (uint)((uint)((((int)((uint)((uint)((uint)(_746)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_746)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_746)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_307));
      _762 = (uint)((uint)((((int)((uint)((uint)((uint)(_754)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_754)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_754)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_746));
      _770 = (uint)((uint)((((int)((uint)((uint)((uint)(_762)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_762)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_762)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_754));
      _778 = (uint)((uint)((((int)((uint)((uint)((uint)(_770)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_770)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_770)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_762));
      _786 = (uint)((uint)((((int)((uint)((uint)((uint)(_778)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_778)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_778)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_770));
      _794 = (uint)((uint)((((int)((uint)((uint)((uint)(_786)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_786)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_786)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_778));
      _802 = (uint)((uint)((((int)((uint)((uint)((uint)(_794)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_794)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_794)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_786));
      _810 = (uint)((uint)((((int)((uint)((uint)((uint)(_802)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_802)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_802)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_794));
      _818 = (uint)((uint)((((int)((uint)((uint)((uint)(_810)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_810)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_810)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_802));
      _826 = (uint)((uint)((((int)((uint)((uint)((uint)(_818)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_818)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_818)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_810));
      _834 = (uint)((uint)((((int)((uint)((uint)((uint)(_826)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_826)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_826)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_818));
      _842 = (uint)((uint)((((int)((uint)((uint)((uint)(_834)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_834)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_834)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_826));
      _850 = (uint)((uint)((((int)((uint)((uint)((uint)(_842)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_842)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_842)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_834));
      _858 = (uint)((uint)((((int)((uint)((uint)((uint)(_850)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_850)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_850)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_842));
      _866 = (uint)((uint)((((int)((uint)((uint)((uint)(_858)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_858)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_858)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_850));
      if ((_858 & 16777215) == 0) {
        _879 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_866)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_866)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_866)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_858))));
      } else {
        _879 = _858;
      }
      _886 = ((int)((uint)(floor(((float)((uint)((uint)(((int)((uint)((uint)(_879)) * (uint)(48271))) & 16777215)))) * 9.536147e-07f)))) & 15;
      _910 = ((_bufferSizeAndInvSize.z * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_886)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_686))))) + 0.5f)) + -1.0f;
      _913 = 1.0f - ((_bufferSizeAndInvSize.w * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_886)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)((int)((int)((uint)((uint)(_275)) << 5)) | (int)(16)))))) + 0.5f));
      _914 = max(1e-07f, _305);
      _950 = mad((_invViewProjRelative[3].z), _914, mad((_invViewProjRelative[3].y), _913, (_910 * (_invViewProjRelative[3].x)))) + (_invViewProjRelative[3].w);
      _958 = (uint)((uint)((uint)((uint)((uint)(_bufferSizeAndInvSize.x)) >> 5)) * (uint)((uint)(_289))) + (uint)((uint)(_318));
      _966 = (uint)((uint)((((int)((uint)((uint)((uint)(_958)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_958)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_958)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_307));
      _974 = (uint)((uint)((((int)((uint)((uint)((uint)(_966)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_966)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_966)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_958));
      _982 = (uint)((uint)((((int)((uint)((uint)((uint)(_974)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_974)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_974)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_966));
      _990 = (uint)((uint)((((int)((uint)((uint)((uint)(_982)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_982)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_982)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_974));
      _998 = (uint)((uint)((((int)((uint)((uint)((uint)(_990)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_990)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_990)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_982));
      _1006 = (uint)((uint)((((int)((uint)((uint)((uint)(_998)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_998)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_998)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_990));
      _1014 = (uint)((uint)((((int)((uint)((uint)((uint)(_1006)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1006)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1006)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_998));
      _1022 = (uint)((uint)((((int)((uint)((uint)((uint)(_1014)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1014)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1014)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1006));
      _1030 = (uint)((uint)((((int)((uint)((uint)((uint)(_1022)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1022)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1022)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1014));
      _1038 = (uint)((uint)((((int)((uint)((uint)((uint)(_1030)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1030)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1030)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1022));
      _1046 = (uint)((uint)((((int)((uint)((uint)((uint)(_1038)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1038)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1038)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1030));
      _1054 = (uint)((uint)((((int)((uint)((uint)((uint)(_1046)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1046)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1046)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1038));
      _1062 = (uint)((uint)((((int)((uint)((uint)((uint)(_1054)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1054)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1054)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1046));
      _1070 = (uint)((uint)((((int)((uint)((uint)((uint)(_1062)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1062)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1062)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1054));
      _1078 = (uint)((uint)((((int)((uint)((uint)((uint)(_1070)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1070)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1070)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1062));
      if ((_1070 & 16777215) == 0) {
        _1091 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1078)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1078)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1078)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1070))));
      } else {
        _1091 = _1070;
      }
      _1098 = ((int)((uint)(floor(((float)((uint)((uint)(((int)((uint)((uint)(_1091)) * (uint)(48271))) & 16777215)))) * 9.536147e-07f)))) & 15;
      _1122 = ((_bufferSizeAndInvSize.z * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1098)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_472))))) + 0.5f)) + -1.0f;
      _1125 = 1.0f - ((_bufferSizeAndInvSize.w * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1098)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)((int)((int)((uint)((uint)(_289)) << 5)) | (int)(16)))))) + 0.5f));
      _1126 = max(1e-07f, _306);
      _1162 = mad((_invViewProjRelative[3].z), _1126, mad((_invViewProjRelative[3].y), _1125, (_1122 * (_invViewProjRelative[3].x)))) + (_invViewProjRelative[3].w);
      _1166 = _101 * _101;
      _1169 = (_1166 * 0.01f) + 0.25f;
      _1177 = _diffViewPosAccurate.x + (_149 - ((mad((_invViewProjRelative[0].z), _489, mad((_invViewProjRelative[0].y), _488, (_485 * (_invViewProjRelative[0].x)))) + (_invViewProjRelative[0].w)) / _525));
      _1178 = _diffViewPosAccurate.y + (_150 - ((mad((_invViewProjRelative[1].z), _489, mad((_invViewProjRelative[1].y), _488, (_485 * (_invViewProjRelative[1].x)))) + (_invViewProjRelative[1].w)) / _525));
      _1179 = _diffViewPosAccurate.z + (_151 - ((mad((_invViewProjRelative[2].z), _489, mad((_invViewProjRelative[2].y), _488, (_485 * (_invViewProjRelative[2].x)))) + (_invViewProjRelative[2].w)) / _525));
      _1186 = _diffViewPosAccurate.x + (_149 - ((mad((_invViewProjRelative[0].z), _702, mad((_invViewProjRelative[0].y), _701, (_698 * (_invViewProjRelative[0].x)))) + (_invViewProjRelative[0].w)) / _738));
      _1187 = _diffViewPosAccurate.y + (_150 - ((mad((_invViewProjRelative[1].z), _702, mad((_invViewProjRelative[1].y), _701, (_698 * (_invViewProjRelative[1].x)))) + (_invViewProjRelative[1].w)) / _738));
      _1188 = _diffViewPosAccurate.z + (_151 - ((mad((_invViewProjRelative[2].z), _702, mad((_invViewProjRelative[2].y), _701, (_698 * (_invViewProjRelative[2].x)))) + (_invViewProjRelative[2].w)) / _738));
      _1195 = _diffViewPosAccurate.x + (_149 - ((mad((_invViewProjRelative[0].z), _914, mad((_invViewProjRelative[0].y), _913, (_910 * (_invViewProjRelative[0].x)))) + (_invViewProjRelative[0].w)) / _950));
      _1196 = _diffViewPosAccurate.y + (_150 - ((mad((_invViewProjRelative[1].z), _914, mad((_invViewProjRelative[1].y), _913, (_910 * (_invViewProjRelative[1].x)))) + (_invViewProjRelative[1].w)) / _950));
      _1197 = _diffViewPosAccurate.z + (_151 - ((mad((_invViewProjRelative[2].z), _914, mad((_invViewProjRelative[2].y), _913, (_910 * (_invViewProjRelative[2].x)))) + (_invViewProjRelative[2].w)) / _950));
      _1204 = _diffViewPosAccurate.x + (_149 - ((mad((_invViewProjRelative[0].z), _1126, mad((_invViewProjRelative[0].y), _1125, (_1122 * (_invViewProjRelative[0].x)))) + (_invViewProjRelative[0].w)) / _1162));
      _1205 = _diffViewPosAccurate.y + (_150 - ((mad((_invViewProjRelative[1].z), _1126, mad((_invViewProjRelative[1].y), _1125, (_1122 * (_invViewProjRelative[1].x)))) + (_invViewProjRelative[1].w)) / _1162));
      _1206 = _diffViewPosAccurate.z + (_151 - ((mad((_invViewProjRelative[2].z), _1126, mad((_invViewProjRelative[2].y), _1125, (_1122 * (_invViewProjRelative[2].x)))) + (_invViewProjRelative[2].w)) / _1162));
      _1214 = ((int)_288 < (int)0) || ((int)_288 >= (int)_246);
      _1215 = ((int)_287 < (int)0) || ((int)_287 >= (int)_247);
      _1220 = ((int)_286 < (int)0) || ((int)_286 >= (int)_246);
      _1233 = _101 * 0.05f;
      _1238 = max(0.0f, (select((_1215 || _1214), 0.0f, dot(float3(_1177, _1178, _1179), float3(_1177, _1178, _1179))) - _1233));
      _1239 = max(0.0f, (select((_1220 || _1215), 0.0f, dot(float3(_1186, _1187, _1188), float3(_1186, _1187, _1188))) - _1233));
      _1240 = max(0.0f, (select(((((int)_275 < (int)0) || ((int)_275 >= (int)_247)) || _1220), 0.0f, dot(float3(_1195, _1196, _1197), float3(_1195, _1196, _1197))) - _1233));
      _1241 = max(0.0f, (select((_1214 || (((int)_289 < (int)0) || ((int)_289 >= (int)_247))), 0.0f, dot(float3(_1204, _1205, _1206), float3(_1204, _1205, _1206))) - _1233));
      _1250 = min(0.0f, (-0.0f - (abs(dot(float3(_85, _86, _87), float3(_1177, _1178, _1179))) - _1233)));
      _1251 = min(0.0f, (-0.0f - (abs(dot(float3(_85, _86, _87), float3(_1186, _1187, _1188))) - _1233)));
      _1252 = min(0.0f, (-0.0f - (abs(dot(float3(_85, _86, _87), float3(_1195, _1196, _1197))) - _1233)));
      _1253 = min(0.0f, (-0.0f - (abs(dot(float3(_85, _86, _87), float3(_1204, _1205, _1206))) - _1233)));
      _1254 = _1250 * _1250;
      _1255 = _1251 * _1251;
      _1256 = _1252 * _1252;
      _1257 = _1253 * _1253;
      _1278 = 1.442695f / (_1166 + 1.0f);
      _1307 = min((select((_1238 > _1169), 0.0f, exp2(((max(0.0f, (_1238 - _1254)) * -5.0f) - (_1254 * 50.0f)) * _1278)) * ((float)((bool)(_303 > 4e-07f)))), _292);
      _1308 = min((select((_1239 > _1169), 0.0f, exp2(((max(0.0f, (_1239 - _1255)) * -5.0f) - (_1255 * 50.0f)) * _1278)) * ((float)((bool)(_304 > 4e-07f)))), _293);
      _1309 = min((select((_1240 > _1169), 0.0f, exp2(((max(0.0f, (_1240 - _1256)) * -5.0f) - (_1256 * 50.0f)) * _1278)) * ((float)((bool)(_305 > 4e-07f)))), _291);
      _1310 = min((select((_1241 > _1169), 0.0f, exp2(((max(0.0f, (_1241 - _1257)) * -5.0f) - (_1257 * 50.0f)) * _1278)) * ((float)((bool)(_306 > 4e-07f)))), _290);
      _1313 = 1.0f / max(1e-06f, dot(float4(_1307, _1308, _1309, _1310), float4(1.0f, 1.0f, 1.0f, 1.0f)));
      _1324 = (((int)((uint)((uint)((uint)(_frameNumber.x)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_frameNumber.x)) >> 5) + (int)(-939442524));
      _1332 = (uint)((uint)((((int)((uint)((uint)((uint)(_1324)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1324)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1324)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
      _1340 = (uint)((uint)((((int)((uint)((uint)((uint)(_1332)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1332)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1332)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1324));
      _1348 = (uint)((uint)((((int)((uint)((uint)((uint)(_1340)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1340)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1340)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1332));
      _1356 = (uint)((uint)((((int)((uint)((uint)((uint)(_1348)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1348)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1348)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1340));
      _1364 = (uint)((uint)((((int)((uint)((uint)((uint)(_1356)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1356)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1356)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1348));
      _1372 = (uint)((uint)((((int)((uint)((uint)((uint)(_1364)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1364)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1364)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1356));
      _1380 = (uint)((uint)((((int)((uint)((uint)((uint)(_1372)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1372)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1372)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1364));
      _1388 = (uint)((uint)((((int)((uint)((uint)((uint)(_1380)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1380)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1380)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1372));
      _1396 = (uint)((uint)((((int)((uint)((uint)((uint)(_1388)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1388)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1388)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1380));
      _1404 = (uint)((uint)((((int)((uint)((uint)((uint)(_1396)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1396)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1396)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1388));
      _1412 = (uint)((uint)((((int)((uint)((uint)((uint)(_1404)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1404)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1404)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1396));
      _1420 = (uint)((uint)((((int)((uint)((uint)((uint)(_1412)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1412)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1412)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1404));
      _1428 = (uint)((uint)((((int)((uint)((uint)((uint)(_1420)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1420)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1420)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1412));
      _1436 = (uint)((uint)((((int)((uint)((uint)((uint)(_1428)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1428)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1428)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1420));
      _1444 = (uint)((uint)((((int)((uint)((uint)((uint)(_1436)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1436)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1436)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1428));
      if ((_1436 & 16777215) == 0) {
        _1457 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1444)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1444)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1444)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1436))));
      } else {
        _1457 = _1436;
      }
      _1465 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1457)) * (uint)(48271))) & 16777215)))) * 5.8516725e-09f) + -0.049087387f) * _terrainNormalParams.z;
      _1466 = sin(_1465);
      _1467 = cos(_1465);
      _1470 = (int)((int)((uint)((uint)(_288)) << 3)) | (int)(_15);
      _1471 = (uint)((uint)((uint)(_287)) << 3) + (uint)((uint)(_16));
      _1476 = (int)((int)((uint)((uint)(_286)) << 3)) | (int)(_15);
      _global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_15)) + (uint)((uint)((uint)(_16)) * (uint)(8))) * (uint)(4))))), 255u)] = ((__3__36__0__0__g_tiledRadianceCachePDFPrev.Load(int3(_1470, _1471, 0))).x);
      _global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_15)) + (uint)((uint)((uint)(_16)) * (uint)(8))) * (uint)(4))))), 255u)] = ((__3__36__0__0__g_tiledRadianceCachePDFPrev.Load(int3(_1476, _1471, 0))).x);
      _global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_15)) + (uint)((uint)((uint)(_16)) * (uint)(8))) * (uint)(4))))), 255u)] = ((__3__36__0__0__g_tiledRadianceCachePDFPrev.Load(int3(_1476, ((int)((uint)((uint)((uint)(_275)) << 3) + (uint)((uint)(_16)))), 0))).x);
      _global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_15)) + (uint)((uint)((uint)(_16)) * (uint)(8))) * (uint)(4))))), 255u)] = ((__3__36__0__0__g_tiledRadianceCachePDFPrev.Load(int3(_1470, ((int)((uint)((uint)((uint)(_289)) << 3) + (uint)((uint)(_16)))), 0))).x);
      _1493 = ((((float)((uint)((uint)(_15)))) + 0.5f) * 0.25f) + -1.0f;
      _1494 = ((((float)((uint)((uint)(_16)))) + 0.5f) * 0.25f) + -1.0f;
      _1498 = (1.0f - abs(_1493)) - abs(_1494);
      _1500 = saturate(-0.0f - _1498);  // [sem: expr_sat]
      _1501 = -0.0f - _1500;
      _1506 = select((_1493 >= 0.0f), _1501, _1500) + _1493;
      _1507 = select((_1494 >= 0.0f), _1501, _1500) + _1494;
      _1509 = rsqrt(dot(float3(_1506, _1498, _1507), float3(_1506, _1498, _1507)));  // [sem: invLength]
      _1510 = _1506 * _1509;
      _1511 = _1509 * _1498;
      _1512 = _1507 * _1509;
      _1515 = (_1510 * _1467) + (_1512 * _1466);
      _1518 = (_1512 * _1467) - (_1510 * _1466);
      _1520 = rsqrt(dot(float3(_1515, _1511, _1518), float3(_1515, _1511, _1518)));  // [sem: invLength]
      _global_2[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_15)) + (uint)((uint)((uint)(_16)) * (uint)(8))) * (uint)(3))))), 191u)] = (_1515 * _1520);
      _global_2[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_15)) + (uint)((uint)((uint)(_16)) * (uint)(8))) * (uint)(3))))), 191u)] = (_1520 * _1511);
      _global_2[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_15)) + (uint)((uint)((uint)(_16)) * (uint)(8))) * (uint)(3))))), 191u)] = (_1518 * _1520);
      GroupMemoryBarrierWithGroupSync();
      _1527 = _1313 * (((_1308 + _1307) + _1309) + _1310);
      _1528 = (_1527 > 1.0f);
      _1529 = select(_1528, _292, (_1313 * _1307));
      _1530 = select(_1528, _293, (_1313 * _1308));
      _1531 = select(_1528, _291, (_1313 * _1309));
      _1532 = select(_1528, _290, (_1313 * _1310));
      if (!(_1527 >= 0.03125f)) {
        _2020 = _1324;
        _2024 = (uint)((uint)(_2020)) + (uint)((uint)((_56 * _89) + _88));
        _2032 = (uint)((uint)((((int)((uint)((uint)((uint)(_2024)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2024)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_2024)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
        _2040 = (uint)((uint)((((int)((uint)((uint)((uint)(_2032)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2032)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_2032)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2024));
        _2048 = (uint)((uint)((((int)((uint)((uint)((uint)(_2040)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2040)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_2040)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2032));
        _2056 = (uint)((uint)((((int)((uint)((uint)((uint)(_2048)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2048)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_2048)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2040));
        _2064 = (uint)((uint)((((int)((uint)((uint)((uint)(_2056)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2056)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_2056)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2048));
        _2072 = (uint)((uint)((((int)((uint)((uint)((uint)(_2064)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2064)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_2064)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2056));
        _2080 = (uint)((uint)((((int)((uint)((uint)((uint)(_2072)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2072)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_2072)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2064));
        _2088 = (uint)((uint)((((int)((uint)((uint)((uint)(_2080)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2080)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_2080)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2072));
        _2096 = (uint)((uint)((((int)((uint)((uint)((uint)(_2088)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2088)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_2088)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2080));
        _2104 = (uint)((uint)((((int)((uint)((uint)((uint)(_2096)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2096)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_2096)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2088));
        _2112 = (uint)((uint)((((int)((uint)((uint)((uint)(_2104)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2104)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_2104)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2096));
        _2120 = (uint)((uint)((((int)((uint)((uint)((uint)(_2112)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2112)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_2112)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2104));
        _2128 = (uint)((uint)((((int)((uint)((uint)((uint)(_2120)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2120)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_2120)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2112));
        _2136 = (uint)((uint)((((int)((uint)((uint)((uint)(_2128)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2128)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_2128)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2120));
        _2144 = (uint)((uint)((((int)((uint)((uint)((uint)(_2136)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2136)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_2136)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2128));
        if ((_2136 & 16777215) == 0) {
          _2157 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_2144)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2144)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_2144)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2136))));
        } else {
          _2157 = _2136;
        }
        _2162 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_2157)) * (uint)(48271))) & 16777215)))) * 3.8146914e-06f);
        _2169 = frac((((float)((uint)((uint)(_2162)))) * 0.015625f) + (((float)((uint)((uint)(_186 & 65535)))) * 1.5258789e-05f));
        _2172 = (float)((uint)((uint)(reversebits(_2162) ^ _187)));
        if (!(_163) || ((_163) && (!(_renderParams.w == 0.0f)))) {
          _2190 = _2169 * 6.2831855f;
          _2191 = sqrt(_2172 * 2.3283064e-10f);
          _2194 = sqrt(1.0f - (_2191 * _2191));
          _2200 = 1.0f;
          _2201 = (cos(_2190) * _2194);
          _2202 = (sin(_2190) * _2194);
          _2203 = _2191;
        } else {
          _2179 = _2169 * 6.2831855f;
          _2181 = 1.0f - (_2172 * 4.656613e-10f);
          _2184 = sqrt(1.0f - (_2181 * _2181));
          _2200 = 0.5f;
          _2201 = (cos(_2179) * _2184);
          _2202 = (sin(_2179) * _2184);
          _2203 = _2181;
        }
        _2205 = select((_87 >= 0.0f), 1.0f, -1.0f);
        _2208 = -0.0f - (1.0f / (_2205 + _87));
        _2209 = _86 * _2208;
        _2210 = _2209 * _85;
        _2211 = _2205 * _85;
        _2230 = mad(_2203, _85, mad(_2202, _2210, ((((_2211 * _85) * _2208) + 1.0f) * _2201)));
        _2231 = mad(_2203, _86, mad(_2202, (_2205 + (_2209 * _86)), ((_2201 * _2205) * _2210)));
        _2232 = mad(_2203, _87, mad(_2202, (-0.0f - _86), (-0.0f - (_2211 * _2201))));
        _2233 = _2200;
      } else {
        _1538 = (uint)((uint)(_1324)) + (uint)((uint)((_56 * _89) + _88));
        _1546 = (uint)((uint)((((int)((uint)((uint)((uint)(_1538)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1538)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1538)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
        _1554 = (uint)((uint)((((int)((uint)((uint)((uint)(_1546)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1546)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1546)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1538));
        _1562 = (uint)((uint)((((int)((uint)((uint)((uint)(_1554)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1554)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1554)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1546));
        _1570 = (uint)((uint)((((int)((uint)((uint)((uint)(_1562)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1562)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1562)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1554));
        _1578 = (uint)((uint)((((int)((uint)((uint)((uint)(_1570)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1570)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1570)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1562));
        _1586 = (uint)((uint)((((int)((uint)((uint)((uint)(_1578)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1578)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1578)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1570));
        _1594 = (uint)((uint)((((int)((uint)((uint)((uint)(_1586)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1586)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1586)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1578));
        _1602 = (uint)((uint)((((int)((uint)((uint)((uint)(_1594)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1594)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1594)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1586));
        _1610 = (uint)((uint)((((int)((uint)((uint)((uint)(_1602)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1602)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1602)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1594));
        _1618 = (uint)((uint)((((int)((uint)((uint)((uint)(_1610)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1610)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1610)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1602));
        _1626 = (uint)((uint)((((int)((uint)((uint)((uint)(_1618)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1618)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1618)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1610));
        _1634 = (uint)((uint)((((int)((uint)((uint)((uint)(_1626)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1626)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1626)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1618));
        _1642 = (uint)((uint)((((int)((uint)((uint)((uint)(_1634)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1634)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1634)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1626));
        _1650 = (uint)((uint)((((int)((uint)((uint)((uint)(_1642)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1642)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1642)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1634));
        _1658 = (uint)((uint)((((int)((uint)((uint)((uint)(_1650)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1650)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1650)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1642));
        if ((_1650 & 16777215) == 0) {
          _1671 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1658)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1658)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1658)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1650))));
        } else {
          _1671 = _1650;
        }
        _1679 = 0.0f;
        _1680 = 0;
        while(true) {
          _1685 = _1679;
          _1686 = 0;
          while(true) {
            _1733 = (saturate(dot(float3(_85, _86, _87), float3((_global_2[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_1686)) + (uint)((uint)((uint)(_1680)) * (uint)(8))) * (uint)(3))))), 191u)]), (_global_2[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_1686)) + (uint)((uint)((uint)(_1680)) * (uint)(8))) * (uint)(3))))), 191u)]), (_global_2[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_1686)) + (uint)((uint)((uint)(_1680)) * (uint)(8))) * (uint)(3))))), 191u)])))) * dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_1686)) + (uint)((uint)((uint)(_1680)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_1686)) + (uint)((uint)((uint)(_1680)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_1686)) + (uint)((uint)((uint)(_1680)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_1686)) + (uint)((uint)((uint)(_1680)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1529, _1530, _1531, _1532))) + _1685;
            _1734 = (int)(_1686) + (int)(1);
            if (!(_1734 == 8)) {
              _1685 = _1733;
              _1686 = _1734;
              continue;
            }
            while(true) {
              _1682 = (int)(_1680) + (int)(1);
              if (!(_1682 == 8)) {
                _1679 = _1733;
                _1680 = _1682;
                __loop_jump_target = 1678;
                break;
              }
              while(true) {
                _1737 = 1.0f;
                _1738 = 0;
                _1739 = 0.0f;
                _1740 = 0;
                _1741 = 0;
                while(true) {
                  _1744 = 0;
                  _1745 = _1739;
                  while(true) {
                    // [sem: expr_sat]
                    _1791 = saturate(dot(float3(_85, _86, _87), float3((_global_2[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_1744)) + (uint)((uint)((uint)(_1738)) * (uint)(8))) * (uint)(3))))), 191u)]), (_global_2[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_1744)) + (uint)((uint)((uint)(_1738)) * (uint)(8))) * (uint)(3))))), 191u)]), (_global_2[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_1744)) + (uint)((uint)((uint)(_1738)) * (uint)(8))) * (uint)(3))))), 191u)])))) * dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_1744)) + (uint)((uint)((uint)(_1738)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_1744)) + (uint)((uint)((uint)(_1738)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_1744)) + (uint)((uint)((uint)(_1738)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_1744)) + (uint)((uint)((uint)(_1738)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1529, _1530, _1531, _1532));
                    _1792 = _1791 + _1745;
                    if (((((float)((uint)((uint)(((int)((uint)((uint)(_1671)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f) * _1733) < _1792) {
                      _1802 = false;
                      _1803 = _1744;
                      _1804 = _1738;
                      _1805 = ((_1791 * 32.0f) / _1733);
                    } else {
                      _1795 = (int)(_1744) + (int)(1);
                      if ((uint)_1795 < (uint)8) {
                        _1744 = _1795;
                        _1745 = _1792;
                        continue;
                      } else {
                        _1802 = true;
                        _1803 = _1741;
                        _1804 = _1740;
                        _1805 = _1737;
                      }
                    }
                    _1806 = (int)(_1738) + (int)(1);
                    if (((uint)_1806 < (uint)8) && _1802) {
                      _1737 = _1805;
                      _1738 = _1806;
                      _1739 = _1792;
                      _1740 = _1804;
                      _1741 = _1803;
                      __loop_jump_target = 1736;
                      break;
                    }
                    while(true) {
                      if (_1802) {
                        _2020 = _1324;
                        _2024 = (uint)((uint)(_2020)) + (uint)((uint)((_56 * _89) + _88));
                        _2032 = (uint)((uint)((((int)((uint)((uint)((uint)(_2024)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2024)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_2024)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
                        _2040 = (uint)((uint)((((int)((uint)((uint)((uint)(_2032)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2032)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_2032)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2024));
                        _2048 = (uint)((uint)((((int)((uint)((uint)((uint)(_2040)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2040)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_2040)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2032));
                        _2056 = (uint)((uint)((((int)((uint)((uint)((uint)(_2048)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2048)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_2048)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2040));
                        _2064 = (uint)((uint)((((int)((uint)((uint)((uint)(_2056)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2056)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_2056)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2048));
                        _2072 = (uint)((uint)((((int)((uint)((uint)((uint)(_2064)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2064)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_2064)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2056));
                        _2080 = (uint)((uint)((((int)((uint)((uint)((uint)(_2072)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2072)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_2072)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2064));
                        _2088 = (uint)((uint)((((int)((uint)((uint)((uint)(_2080)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2080)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_2080)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2072));
                        _2096 = (uint)((uint)((((int)((uint)((uint)((uint)(_2088)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2088)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_2088)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2080));
                        _2104 = (uint)((uint)((((int)((uint)((uint)((uint)(_2096)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2096)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_2096)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2088));
                        _2112 = (uint)((uint)((((int)((uint)((uint)((uint)(_2104)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2104)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_2104)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2096));
                        _2120 = (uint)((uint)((((int)((uint)((uint)((uint)(_2112)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2112)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_2112)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2104));
                        _2128 = (uint)((uint)((((int)((uint)((uint)((uint)(_2120)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2120)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_2120)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2112));
                        _2136 = (uint)((uint)((((int)((uint)((uint)((uint)(_2128)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2128)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_2128)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2120));
                        _2144 = (uint)((uint)((((int)((uint)((uint)((uint)(_2136)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2136)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_2136)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2128));
                        if ((_2136 & 16777215) == 0) {
                          _2157 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_2144)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2144)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_2144)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2136))));
                        } else {
                          _2157 = _2136;
                        }
                        _2162 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_2157)) * (uint)(48271))) & 16777215)))) * 3.8146914e-06f);
                        _2169 = frac((((float)((uint)((uint)(_2162)))) * 0.015625f) + (((float)((uint)((uint)(_186 & 65535)))) * 1.5258789e-05f));
                        _2172 = (float)((uint)((uint)(reversebits(_2162) ^ _187)));
                        if (!(_163) || ((_163) && (!(_renderParams.w == 0.0f)))) {
                          _2190 = _2169 * 6.2831855f;
                          _2191 = sqrt(_2172 * 2.3283064e-10f);
                          _2194 = sqrt(1.0f - (_2191 * _2191));
                          _2200 = 1.0f;
                          _2201 = (cos(_2190) * _2194);
                          _2202 = (sin(_2190) * _2194);
                          _2203 = _2191;
                        } else {
                          _2179 = _2169 * 6.2831855f;
                          _2181 = 1.0f - (_2172 * 4.656613e-10f);
                          _2184 = sqrt(1.0f - (_2181 * _2181));
                          _2200 = 0.5f;
                          _2201 = (cos(_2179) * _2184);
                          _2202 = (sin(_2179) * _2184);
                          _2203 = _2181;
                        }
                        _2205 = select((_87 >= 0.0f), 1.0f, -1.0f);
                        _2208 = -0.0f - (1.0f / (_2205 + _87));
                        _2209 = _86 * _2208;
                        _2210 = _2209 * _85;
                        _2211 = _2205 * _85;
                        _2230 = mad(_2203, _85, mad(_2202, _2210, ((((_2211 * _85) * _2208) + 1.0f) * _2201)));
                        _2231 = mad(_2203, _86, mad(_2202, (_2205 + (_2209 * _86)), ((_2201 * _2205) * _2210)));
                        _2232 = mad(_2203, _87, mad(_2202, (-0.0f - _86), (-0.0f - (_2211 * _2201))));
                        _2233 = _2200;
                      } else {
                        _1814 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_1671)) * (uint)(-1964877855))) & 16777215)))) * 3.8141013e-06f);
                        _1835 = (uint)((uint)(_frameNumber.x)) + (uint)(-1);
                        _1838 = ((frac((((float)((uint)((uint)(_1814)))) * 0.015625f) + (((float)((uint)((uint)(_186 & 65535)))) * 1.5258789e-05f)) + ((float)((uint)((uint)(_1803))))) * 0.25f) + -1.0f;
                        _1839 = (((((((float)((uint)((uint)(_1804)))) + 0.5f) * 0.125f) + -0.0625f) + (((float)((uint)((uint)(reversebits(_1814) ^ _187)))) * 2.910383e-11f)) * 2.0f) + -1.0f;
                        _1843 = (1.0f - abs(_1838)) - abs(_1839);
                        _1845 = saturate(-0.0f - _1843);  // [sem: expr_sat]
                        _1846 = -0.0f - _1845;
                        _1851 = select((_1838 >= 0.0f), _1846, _1845) + _1838;
                        _1852 = select((_1839 >= 0.0f), _1846, _1845) + _1839;
                        _1859 = (((int)((uint)((uint)((uint)(_1835)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531528)))) ^ ((int)((uint)((uint)(_1835)) >> 5) + (int)(-939442524));
                        _1867 = (uint)((uint)((((int)((uint)((uint)((uint)(_1859)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1859)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1859)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1835));
                        _1875 = (uint)((uint)((((int)((uint)((uint)((uint)(_1867)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1867)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1867)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1859));
                        _1883 = (uint)((uint)((((int)((uint)((uint)((uint)(_1875)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1875)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1875)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1867));
                        _1891 = (uint)((uint)((((int)((uint)((uint)((uint)(_1883)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1883)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1883)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1875));
                        _1899 = (uint)((uint)((((int)((uint)((uint)((uint)(_1891)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1891)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1891)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1883));
                        _1907 = (uint)((uint)((((int)((uint)((uint)((uint)(_1899)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1899)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1899)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1891));
                        _1915 = (uint)((uint)((((int)((uint)((uint)((uint)(_1907)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1907)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1907)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1899));
                        _1923 = (uint)((uint)((((int)((uint)((uint)((uint)(_1915)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1915)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1915)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1907));
                        _1931 = (uint)((uint)((((int)((uint)((uint)((uint)(_1923)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1923)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1923)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1915));
                        _1939 = (uint)((uint)((((int)((uint)((uint)((uint)(_1931)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1931)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1931)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1923));
                        _1947 = (uint)((uint)((((int)((uint)((uint)((uint)(_1939)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1939)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1939)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1931));
                        _1955 = (uint)((uint)((((int)((uint)((uint)((uint)(_1947)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1947)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1947)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1939));
                        _1963 = (uint)((uint)((((int)((uint)((uint)((uint)(_1955)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1955)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1955)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1947));
                        _1971 = (uint)((uint)((((int)((uint)((uint)((uint)(_1963)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1963)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1963)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1955));
                        _1979 = (uint)((uint)((((int)((uint)((uint)((uint)(_1971)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1971)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1971)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1963));
                        if ((_1971 & 16777215) == 0) {
                          _1992 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1979)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1979)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1979)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1971))));
                        } else {
                          _1992 = _1971;
                        }
                        _2000 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1992)) * (uint)(48271))) & 16777215)))) * 5.8516725e-09f) + -0.049087387f) * _terrainNormalParams.z;
                        _2001 = sin(_2000);
                        _2002 = cos(_2000);
                        _2004 = rsqrt(dot(float3(_1851, _1843, _1852), float3(_1851, _1843, _1852)));  // [sem: invLength]
                        _2005 = _2004 * _1851;
                        _2006 = _2004 * _1843;
                        _2007 = _2004 * _1852;
                        _2010 = (_2005 * _2002) + (_2007 * _2001);
                        _2013 = (_2007 * _2002) - (_2005 * _2001);
                        _2015 = rsqrt(dot(float3(_2010, _2006, _2013), float3(_2010, _2006, _2013)));  // [sem: invLength]
                        if (_163) {
                          _2020 = _1324;
                          _2024 = (uint)((uint)(_2020)) + (uint)((uint)((_56 * _89) + _88));
                          _2032 = (uint)((uint)((((int)((uint)((uint)((uint)(_2024)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2024)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_2024)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
                          _2040 = (uint)((uint)((((int)((uint)((uint)((uint)(_2032)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2032)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_2032)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2024));
                          _2048 = (uint)((uint)((((int)((uint)((uint)((uint)(_2040)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2040)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_2040)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2032));
                          _2056 = (uint)((uint)((((int)((uint)((uint)((uint)(_2048)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2048)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_2048)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2040));
                          _2064 = (uint)((uint)((((int)((uint)((uint)((uint)(_2056)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2056)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_2056)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2048));
                          _2072 = (uint)((uint)((((int)((uint)((uint)((uint)(_2064)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2064)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_2064)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2056));
                          _2080 = (uint)((uint)((((int)((uint)((uint)((uint)(_2072)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2072)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_2072)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2064));
                          _2088 = (uint)((uint)((((int)((uint)((uint)((uint)(_2080)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2080)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_2080)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2072));
                          _2096 = (uint)((uint)((((int)((uint)((uint)((uint)(_2088)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2088)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_2088)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2080));
                          _2104 = (uint)((uint)((((int)((uint)((uint)((uint)(_2096)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2096)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_2096)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2088));
                          _2112 = (uint)((uint)((((int)((uint)((uint)((uint)(_2104)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2104)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_2104)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2096));
                          _2120 = (uint)((uint)((((int)((uint)((uint)((uint)(_2112)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2112)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_2112)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2104));
                          _2128 = (uint)((uint)((((int)((uint)((uint)((uint)(_2120)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2120)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_2120)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2112));
                          _2136 = (uint)((uint)((((int)((uint)((uint)((uint)(_2128)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2128)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_2128)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2120));
                          _2144 = (uint)((uint)((((int)((uint)((uint)((uint)(_2136)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2136)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_2136)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2128));
                          if ((_2136 & 16777215) == 0) {
                            _2157 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_2144)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2144)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_2144)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2136))));
                          } else {
                            _2157 = _2136;
                          }
                          _2162 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_2157)) * (uint)(48271))) & 16777215)))) * 3.8146914e-06f);
                          _2169 = frac((((float)((uint)((uint)(_2162)))) * 0.015625f) + (((float)((uint)((uint)(_186 & 65535)))) * 1.5258789e-05f));
                          _2172 = (float)((uint)((uint)(reversebits(_2162) ^ _187)));
                          if (_renderParams.w == 0.0f) {
                            _2179 = _2169 * 6.2831855f;
                            _2181 = 1.0f - (_2172 * 4.656613e-10f);
                            _2184 = sqrt(1.0f - (_2181 * _2181));
                            _2200 = 0.5f;
                            _2201 = (cos(_2179) * _2184);
                            _2202 = (sin(_2179) * _2184);
                            _2203 = _2181;
                          } else {
                            _2190 = _2169 * 6.2831855f;
                            _2191 = sqrt(_2172 * 2.3283064e-10f);
                            _2194 = sqrt(1.0f - (_2191 * _2191));
                            _2200 = 1.0f;
                            _2201 = (cos(_2190) * _2194);
                            _2202 = (sin(_2190) * _2194);
                            _2203 = _2191;
                          }
                          _2205 = select((_87 >= 0.0f), 1.0f, -1.0f);
                          _2208 = -0.0f - (1.0f / (_2205 + _87));
                          _2209 = _86 * _2208;
                          _2210 = _2209 * _85;
                          _2211 = _2205 * _85;
                          _2230 = mad(_2203, _85, mad(_2202, _2210, ((((_2211 * _85) * _2208) + 1.0f) * _2201)));
                          _2231 = mad(_2203, _86, mad(_2202, (_2205 + (_2209 * _86)), ((_2201 * _2205) * _2210)));
                          _2232 = mad(_2203, _87, mad(_2202, (-0.0f - _86), (-0.0f - (_2211 * _2201))));
                          _2233 = _2200;
                        } else {
                          _2230 = (_2010 * _2015);
                          _2231 = (_2015 * _2006);
                          _2232 = (_2013 * _2015);
                          _2233 = _1805;
                        }
                      }
                      break;
                    }
                    break;
                  }
                  if (__loop_jump_target == 1736) {
                    __loop_jump_target = -1;
                    continue;
                  }
                  if (__loop_jump_target != -1) {
                    break;
                  }
                  break;
                }
                break;
              }
              break;
            }
            if (__loop_jump_target != -1) {
              break;
            }
            break;
          }
          if (__loop_jump_target == 1678) {
            __loop_jump_target = -1;
            continue;
          }
          if (__loop_jump_target != -1) {
            break;
          }
          break;
        }
      }
    } else {
      _2020 = ((((int)((uint)((uint)((uint)(_frameNumber.x)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_frameNumber.x)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_frameNumber.x)) >> 5) + (int)(-939442524)));
      _2024 = (uint)((uint)(_2020)) + (uint)((uint)((_56 * _89) + _88));
      _2032 = (uint)((uint)((((int)((uint)((uint)((uint)(_2024)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2024)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_2024)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_frameNumber.x));
      _2040 = (uint)((uint)((((int)((uint)((uint)((uint)(_2032)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2032)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_2032)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2024));
      _2048 = (uint)((uint)((((int)((uint)((uint)((uint)(_2040)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2040)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_2040)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2032));
      _2056 = (uint)((uint)((((int)((uint)((uint)((uint)(_2048)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2048)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_2048)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2040));
      _2064 = (uint)((uint)((((int)((uint)((uint)((uint)(_2056)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2056)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_2056)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2048));
      _2072 = (uint)((uint)((((int)((uint)((uint)((uint)(_2064)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2064)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_2064)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2056));
      _2080 = (uint)((uint)((((int)((uint)((uint)((uint)(_2072)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2072)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_2072)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2064));
      _2088 = (uint)((uint)((((int)((uint)((uint)((uint)(_2080)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2080)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_2080)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2072));
      _2096 = (uint)((uint)((((int)((uint)((uint)((uint)(_2088)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2088)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_2088)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2080));
      _2104 = (uint)((uint)((((int)((uint)((uint)((uint)(_2096)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2096)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_2096)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2088));
      _2112 = (uint)((uint)((((int)((uint)((uint)((uint)(_2104)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2104)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_2104)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2096));
      _2120 = (uint)((uint)((((int)((uint)((uint)((uint)(_2112)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2112)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_2112)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2104));
      _2128 = (uint)((uint)((((int)((uint)((uint)((uint)(_2120)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2120)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_2120)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2112));
      _2136 = (uint)((uint)((((int)((uint)((uint)((uint)(_2128)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2128)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_2128)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2120));
      _2144 = (uint)((uint)((((int)((uint)((uint)((uint)(_2136)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2136)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_2136)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2128));
      if ((_2136 & 16777215) == 0) {
        _2157 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_2144)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2144)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_2144)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2136))));
      } else {
        _2157 = _2136;
      }
      _2162 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_2157)) * (uint)(48271))) & 16777215)))) * 3.8146914e-06f);
      _2169 = frac((((float)((uint)((uint)(_2162)))) * 0.015625f) + (((float)((uint)((uint)(_186 & 65535)))) * 1.5258789e-05f));
      _2172 = (float)((uint)((uint)(reversebits(_2162) ^ _187)));
      if (!(_163) || ((_163) && (!(_renderParams.w == 0.0f)))) {
        _2190 = _2169 * 6.2831855f;
        _2191 = sqrt(_2172 * 2.3283064e-10f);
        _2194 = sqrt(1.0f - (_2191 * _2191));
        _2200 = 1.0f;
        _2201 = (cos(_2190) * _2194);
        _2202 = (sin(_2190) * _2194);
        _2203 = _2191;
      } else {
        _2179 = _2169 * 6.2831855f;
        _2181 = 1.0f - (_2172 * 4.656613e-10f);
        _2184 = sqrt(1.0f - (_2181 * _2181));
        _2200 = 0.5f;
        _2201 = (cos(_2179) * _2184);
        _2202 = (sin(_2179) * _2184);
        _2203 = _2181;
      }
      _2205 = select((_87 >= 0.0f), 1.0f, -1.0f);
      _2208 = -0.0f - (1.0f / (_2205 + _87));
      _2209 = _86 * _2208;
      _2210 = _2209 * _85;
      _2211 = _2205 * _85;
      _2230 = mad(_2203, _85, mad(_2202, _2210, ((((_2211 * _85) * _2208) + 1.0f) * _2201)));
      _2231 = mad(_2203, _86, mad(_2202, (_2205 + (_2209 * _86)), ((_2201 * _2205) * _2210)));
      _2232 = mad(_2203, _87, mad(_2202, (-0.0f - _86), (-0.0f - (_2211 * _2201))));
      _2233 = _2200;
    }
    __3__38__0__1__g_raytracingHitResultUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_2230, _2231, _2232, 0.0f);
    __3__38__0__1__g_raytracingDiffuseRayInversePDFUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = (1.0f / max(0.01f, _2233));
  } else {
    __3__38__0__1__g_raytracingHitResultUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(-1.0f, -1.0f, -1.0f, -1.0f);
    __3__38__0__1__g_raytracingDiffuseRayInversePDFUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = 0.0f;
  }
}
