// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Read the RenoDX graphics settings and include the sampling helpers shared by the diffuse-lighting shaders.
#include "../shared.h"
#include "rr_ladder_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture3D<float2> __3__36__0__0__g_FASTNoise3D : register(t231, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepthHalf : register(t65, space36);

Texture2D<float4> __3__36__0__0__g_tiledRadianceCachePlanePrev : register(t88, space36);

Texture2D<float> __3__36__0__0__g_tiledRadianceCachePDFPrev : register(t89, space36);

RWTexture2D<float4> __3__38__0__1__g_raytracingHitResultUAV : register(u39, space38);

RWTexture2D<float> __3__38__0__1__g_raytracingDiffuseRayInversePDFUAV : register(u40, space38);

cbuffer __1__3__0__0__PipelineProperty : register(b0, space3) {
  float2 g_screenSpaceScale : packoffset(c000.x);
  float2 __padding : packoffset(c000.z);
};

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
  int _16;
  int _17;
  int _54;
  float _56;
  float _58;
  uint2 _60;
  int _63;
  float _66;
  int _67;
  float _82;
  float _83;
  float _84;
  float _86;
  float _87;
  float _88;
  float _89;
  float _90;
  float _91;
  float _94;
  float _95;
  float _96;
  float _97;
  float _101;
  float _102;
  float _103;
  bool _165;
  int _446;
  int _661;
  int _873;
  int _1085;
  int _1451;
  int _1666;
  float _1674;
  int _1675;
  float _1680;
  int _1681;
  float _1732;
  int _1733;
  float _1734;
  int _1735;
  int _1736;
  int _1739;
  float _1740;
  bool _1797;
  int _1798;
  int _1799;
  float _1800;
  int _1987;
  int _2015;
  float _2055;
  float _2056;
  float _2057;
  float _2058;
  float _2085;
  float _2086;
  float _2087;
  float _2088;
  float _112;
  float _114;
  float _116;
  float _117;
  float _118;
  float _119;
  float _121;
  float _122;
  float _123;
  float _124;
  float _126;
  float _127;
  float _128;
  float _129;
  float _131;
  float _132;
  float _133;
  float _134;
  float _150;
  float _151;
  float _152;
  float _153;
  float _166;
  float _177;
  float _178;
  float _183;
  float _189;
  float _190;
  float _191;
  float _193;
  float _194;
  float _195;
  float _197;
  float _198;
  float _199;
  float _201;
  float _202;
  float _203;
  float _215;
  float _221;
  float _222;
  float _223;
  float _224;
  float _225;
  float _226;
  float _237;
  uint _240;
  uint _241;
  int _243;
  float _264;
  float _265;
  int _268;
  int _269;
  float _272;
  float _273;
  float _274;
  float _275;
  int _280;
  int _281;
  int _282;
  int _283;
  float _284;
  float _285;
  float _286;
  float _287;
  float _297;
  float _298;
  float _299;
  float _300;
  uint _301;
  int _311;
  uint _312;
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
  uint _425;
  uint _433;
  int _453;
  int _466;
  int _467;
  float _475;
  float _476;
  float _479;
  float _482;
  float _483;
  float _485;
  float _486;
  float _487;
  float _488;
  float _490;
  float _491;
  float _492;
  float _493;
  float _495;
  float _496;
  float _497;
  float _498;
  float _500;
  float _501;
  float _502;
  float _503;
  float _519;
  float _523;
  uint _527;
  uint _528;
  uint _536;
  uint _544;
  uint _552;
  uint _560;
  uint _568;
  uint _576;
  uint _584;
  uint _592;
  uint _600;
  uint _608;
  uint _616;
  uint _624;
  uint _632;
  uint _640;
  uint _648;
  int _668;
  int _680;
  float _688;
  float _689;
  float _692;
  float _695;
  float _696;
  float _698;
  float _699;
  float _700;
  float _701;
  float _703;
  float _704;
  float _705;
  float _706;
  float _708;
  float _709;
  float _710;
  float _711;
  float _713;
  float _714;
  float _715;
  float _716;
  float _732;
  float _736;
  uint _740;
  uint _748;
  uint _756;
  uint _764;
  uint _772;
  uint _780;
  uint _788;
  uint _796;
  uint _804;
  uint _812;
  uint _820;
  uint _828;
  uint _836;
  uint _844;
  uint _852;
  uint _860;
  int _880;
  float _900;
  float _901;
  float _904;
  float _907;
  float _908;
  float _910;
  float _911;
  float _912;
  float _913;
  float _915;
  float _916;
  float _917;
  float _918;
  float _920;
  float _921;
  float _922;
  float _923;
  float _925;
  float _926;
  float _927;
  float _928;
  float _944;
  float _948;
  uint _952;
  uint _960;
  uint _968;
  uint _976;
  uint _984;
  uint _992;
  uint _1000;
  uint _1008;
  uint _1016;
  uint _1024;
  uint _1032;
  uint _1040;
  uint _1048;
  uint _1056;
  uint _1064;
  uint _1072;
  int _1092;
  float _1112;
  float _1113;
  float _1116;
  float _1119;
  float _1120;
  float _1122;
  float _1123;
  float _1124;
  float _1125;
  float _1127;
  float _1128;
  float _1129;
  float _1130;
  float _1132;
  float _1133;
  float _1134;
  float _1135;
  float _1137;
  float _1138;
  float _1139;
  float _1140;
  float _1156;
  float _1160;
  float _1163;
  float _1165;
  float _1166;
  float _1167;
  float _1171;
  float _1172;
  float _1173;
  float _1180;
  float _1181;
  float _1182;
  float _1189;
  float _1190;
  float _1191;
  float _1198;
  float _1199;
  float _1200;
  bool _1208;
  bool _1209;
  bool _1214;
  float _1227;
  float _1232;
  float _1233;
  float _1234;
  float _1235;
  float _1244;
  float _1245;
  float _1246;
  float _1247;
  float _1248;
  float _1249;
  float _1250;
  float _1251;
  float _1272;
  float _1301;
  float _1302;
  float _1303;
  float _1304;
  float _1307;
  int _1316;
  int _1318;
  uint _1326;
  uint _1334;
  uint _1342;
  uint _1350;
  uint _1358;
  uint _1366;
  uint _1374;
  uint _1382;
  uint _1390;
  uint _1398;
  uint _1406;
  uint _1414;
  uint _1422;
  uint _1430;
  uint _1438;
  float _1458;
  float _1459;
  float _1460;
  float _1461;
  int _1464;
  uint _1465;
  int _1470;
  float _1487;
  float _1488;
  float _1492;
  float _1494;
  float _1495;
  float _1500;
  float _1501;
  float _1503;
  float _1504;
  float _1505;
  float _1506;
  float _1509;
  float _1512;
  float _1514;
  float _1521;
  bool _1522;
  float _1523;
  float _1524;
  float _1525;
  float _1526;
  uint _1533;
  uint _1541;
  uint _1549;
  uint _1557;
  uint _1565;
  uint _1573;
  uint _1581;
  uint _1589;
  uint _1597;
  uint _1605;
  uint _1613;
  uint _1621;
  uint _1629;
  uint _1637;
  uint _1645;
  uint _1653;
  int _1677;
  float _1728;
  int _1729;
  float _1786;
  float _1787;
  int _1790;
  int _1801;
  uint _1809;
  int _1829;
  uint _1830;
  float _1833;
  float _1834;
  float _1838;
  float _1840;
  float _1841;
  float _1846;
  float _1847;
  int _1854;
  uint _1862;
  uint _1870;
  uint _1878;
  uint _1886;
  uint _1894;
  uint _1902;
  uint _1910;
  uint _1918;
  uint _1926;
  uint _1934;
  uint _1942;
  uint _1950;
  uint _1958;
  uint _1966;
  uint _1974;
  float _1994;
  float _1995;
  float _1996;
  float _1997;
  float _1999;
  float _2000;
  float _2001;
  float _2002;
  float _2005;
  float _2008;
  float _2010;
  float2 _2026;
  float _2031;
  float _2034;
  float _2036;
  float _2039;
  float _2045;
  float _2046;
  float _2049;
  float _2060;
  float _2063;
  float _2064;
  float _2065;
  float _2066;
  int __loop_jump_target = -1;
  _16 = (int)(SV_GroupIndex) & 7;
  _17 = (uint)(SV_GroupIndex) >> 3;
  _global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_16)) + (uint)((uint)((uint)(_17)) * (uint)(8))) * (uint)(4))))), 255u)] = 0.0f;
  _global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_16)) + (uint)((uint)((uint)(_17)) * (uint)(8))) * (uint)(4))))), 255u)] = 0.0f;
  _global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_16)) + (uint)((uint)((uint)(_17)) * (uint)(8))) * (uint)(4))))), 255u)] = 0.0f;
  _global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_16)) + (uint)((uint)((uint)(_17)) * (uint)(8))) * (uint)(4))))), 255u)] = 0.0f;
  _global_2[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_16)) + (uint)((uint)((uint)(_17)) * (uint)(8))) * (uint)(3))))), 191u)] = 0.0f;
  _global_2[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_16)) + (uint)((uint)((uint)(_17)) * (uint)(8))) * (uint)(3))))), 191u)] = 0.0f;
  _global_2[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_16)) + (uint)((uint)((uint)(_17)) * (uint)(8))) * (uint)(3))))), 191u)] = 0.0f;
  GroupMemoryBarrierWithGroupSync();
  _54 = _frameNumber.x;
  _56 = _bufferSizeAndInvSize.x;
  _58 = g_screenSpaceScale.x;
  _60 = __3__36__0__0__g_normalDepthHalf.Load(int3((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y), 0));  // [sem: _3__36__0__0__g_normalDepthHalf_load]
  _63 = (uint)((uint)(_60.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepthHalf_load_derived]
  _66 = ((float)((uint)((uint)(_60.y & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_normalDepthHalf_load_derived]
  _67 = _63 & 127;
  _82 = min(1.0f, ((((float)((uint)((uint)(_60.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_load_derived]
  _83 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_60.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_load_derived]
  _84 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_60.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepthHalf_load_derived]
  _86 = rsqrt(dot(float3(_82, _83, _84), float3(_82, _83, _84)));  // [sem: invLength]
  _87 = _86 * _82;
  _88 = _86 * _83;
  _89 = _86 * _84;
  _90 = (float)((uint)(SV_DispatchThreadID.x));
  _91 = (float)((uint)(SV_DispatchThreadID.y));
  _94 = _bufferSizeAndInvSize.z;
  _95 = _bufferSizeAndInvSize.w;
  _96 = _94 * (_90 + 0.5f);
  _97 = _95 * (_91 + 0.5f);
  _101 = _nearFarProj.x;
  _102 = max(1e-07f, _66);
  _103 = _101 / _102;
  if (and((!(_66 < 1e-07f)), (!(_66 == 1.0f)))) {
    _112 = (_96 * 4.0f) + -1.0f;
    _114 = 1.0f - (_97 * 4.0f);
    _116 = _invViewProjRelative[0].x;
    _117 = _invViewProjRelative[1].x;
    _118 = _invViewProjRelative[2].x;
    _119 = _invViewProjRelative[3].x;
    _121 = _invViewProjRelative[0].y;
    _122 = _invViewProjRelative[1].y;
    _123 = _invViewProjRelative[2].y;
    _124 = _invViewProjRelative[3].y;
    _126 = _invViewProjRelative[0].z;
    _127 = _invViewProjRelative[1].z;
    _128 = _invViewProjRelative[2].z;
    _129 = _invViewProjRelative[3].z;
    _131 = _invViewProjRelative[0].w;
    _132 = _invViewProjRelative[1].w;
    _133 = _invViewProjRelative[2].w;
    _134 = _invViewProjRelative[3].w;
    _150 = mad(_129, _102, mad(_124, _114, (_119 * _112))) + _134;
    _151 = (mad(_126, _102, mad(_121, _114, (_116 * _112))) + _131) / _150;
    _152 = (mad(_127, _102, mad(_122, _114, (_117 * _112))) + _132) / _150;
    _153 = (mad(_128, _102, mad(_123, _114, (_118 * _112))) + _133) / _150;
    bool __defer_110_162 = false;
    if ((uint)_67 > (uint)11) {
      if (!or(((uint)_67 < (uint)21), (_67 == 107))) {
        __defer_110_162 = true;
      } else {
        _165 = true;
      }
    } else {
      if (!((_63 & 126) == 6)) {
        __defer_110_162 = true;
      } else {
        _165 = true;
      }
    }
    if (__defer_110_162) {
      _165 = (_67 == 40);
    }
    _166 = (float)((uint)((uint)(_54)));
    _177 = (frac(((_166 * 92.0f) + _90) * 0.0078125f) * 128.0f) + -64.34062f;
    _178 = (frac(((_166 * 71.0f) + _91) * 0.0078125f) * 128.0f) + -72.46562f;
    _183 = frac(dot(float3((_177 * _177), (_178 * _178), (_178 * _177)), float3(20.390625f, 60.703125f, 2.4281209f)));
    // RenoDX: >>> [Patch: SPMISDecorrelation] [Version: 2.07.00]
    // Description: Use independent per-pixel, per-frame scramble keys for the two Hammersley dimensions on the ray reconstruction quality tiers.
    uint2 scrambleKeys = uint2((uint)(_183 * 5.1540816e+07f), (uint)(_183 * 2.8747837e+08f));
    if (RR_ENABLED == 1.f && (RT_QUALITY == 1.f || RT_QUALITY == 2.f || RT_QUALITY == 3.f)) {
      scrambleKeys = RRLadder_TeaSecondExtraction(uint((_bufferSizeAndInvSize.x * g_screenSpaceScale.x) * float(SV_DispatchThreadID.y) + float(SV_DispatchThreadID.x)), _frameNumber.x, 0u);
    }
    // RenoDX: <<< [Patch: SPMISDecorrelation]
    _189 = _projToPrevProj[0].x;
    _190 = _projToPrevProj[1].x;
    _191 = _projToPrevProj[3].x;
    _193 = _projToPrevProj[0].y;
    _194 = _projToPrevProj[1].y;
    _195 = _projToPrevProj[3].y;
    _197 = _projToPrevProj[0].z;
    _198 = _projToPrevProj[1].z;
    _199 = _projToPrevProj[3].z;
    _201 = _projToPrevProj[0].w;
    _202 = _projToPrevProj[1].w;
    _203 = _projToPrevProj[3].w;
    _215 = mad(_199, _66, mad(_195, _114, (_191 * _112))) + _203;
    _221 = _tiledRadianceCacheParams.z;
    _222 = _tiledRadianceCacheParams.w;
    _223 = (((mad(_197, _66, mad(_193, _114, (_189 * _112))) + _201) / _215) - _112) * 0.5f;
    _224 = (((mad(_198, _66, mad(_194, _114, (_190 * _112))) + _202) / _215) - _114) * 0.5f;
    _225 = _223 + (_96 * 2.0f);
    _226 = (_97 * 2.0f) - _224;
    bool __defer_164_2014 = false;
    if (and(and((_225 >= 0.0f), (_225 <= 1.0f)), and((_226 >= 0.0f), (_226 <= 1.0f)))) {
      _237 = _tiledRadianceCacheParams.y;
      _240 = (uint)((uint)((int)(_221))) + (uint)(-1);
      _241 = (uint)((uint)((int)(_222))) + (uint)(-1);
      _243 = ((int)((uint)(_237))) & 31;
      _264 = ((((((float)((uint)((uint)((int)((int)((uint)((uint)(min((int)(max((int)(((uint)(SV_DispatchThreadID.x) >> _243)), (int)(0))), (int)(_240)))) << 5)) | (int)(16))))) + 0.5f) * _94) + _223) * _221) + -0.5f;
      _265 = ((((((float)((uint)((uint)((int)((int)((uint)((uint)(min((int)(max((int)(((uint)(SV_DispatchThreadID.y) >> _243)), (int)(0))), (int)(_241)))) << 5)) | (int)(16))))) + 0.5f) * _95) - _224) * _222) + -0.5f;
      _268 = (int)(floor(_264));
      _269 = (int)(floor(_265));
      _272 = _264 - ((float)((int)(_268)));
      _273 = _265 - ((float)((int)(_269)));
      _274 = 1.0f - _272;
      _275 = 1.0f - _273;
      _280 = min((int)(max((int)(((int)((uint)((uint)(_268)) + (uint)(1)))), (int)(0))), (int)(_240));
      _281 = min((int)(max((int)(((int)((uint)((uint)(_269)) + (uint)(1)))), (int)(0))), (int)(_241));
      _282 = max((int)(0), (int)(_268));
      _283 = max((int)(0), (int)(_269));
      _284 = _275 * _274;
      _285 = _275 * _272;
      _286 = _274 * _273;
      _287 = _273 * _272;
      _297 = _101 / (((float4)(__3__36__0__0__g_tiledRadianceCachePlanePrev.Load(int3(_282, _281, 0)))).w);
      _298 = _101 / (((float4)(__3__36__0__0__g_tiledRadianceCachePlanePrev.Load(int3(_280, _281, 0)))).w);
      _299 = _101 / (((float4)(__3__36__0__0__g_tiledRadianceCachePlanePrev.Load(int3(_280, _269, 0)))).w);
      _300 = _101 / (((float4)(__3__36__0__0__g_tiledRadianceCachePlanePrev.Load(int3(_282, _283, 0)))).w);
      _301 = (uint)((uint)(_54)) + (uint)(-1);
      _311 = (((int)((uint)((uint)((uint)(_301)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_54)) + (uint)(-1640531528)))) ^ ((int)((uint)((uint)(_301)) >> 5) + (int)(-939442524));
      _312 = (uint)((uint)(_282)) + (uint)((uint)(_311));
      _313 = (uint)((uint)(_312)) + (uint)((uint)((uint)(_281)) * (uint)((uint)((uint)((uint)(_56)) >> 5)));
      _321 = (uint)((uint)((((int)((uint)((uint)((uint)(_313)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_313)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_313)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_301));
      _329 = (uint)((uint)((((int)((uint)((uint)((uint)(_321)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_321)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_321)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_313));
      _337 = (uint)((uint)((((int)((uint)((uint)((uint)(_329)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_329)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_329)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_321));
      _345 = (uint)((uint)((((int)((uint)((uint)((uint)(_337)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_337)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_337)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_329));
      _353 = (uint)((uint)((((int)((uint)((uint)((uint)(_345)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_345)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_345)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_337));
      _361 = (uint)((uint)((((int)((uint)((uint)((uint)(_353)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_353)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_353)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_345));
      _369 = (uint)((uint)((((int)((uint)((uint)((uint)(_361)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_361)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_361)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_353));
      _377 = (uint)((uint)((((int)((uint)((uint)((uint)(_369)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_369)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_369)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_361));
      _385 = (uint)((uint)((((int)((uint)((uint)((uint)(_377)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_377)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_377)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_369));
      _393 = (uint)((uint)((((int)((uint)((uint)((uint)(_385)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_385)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_385)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_377));
      _401 = (uint)((uint)((((int)((uint)((uint)((uint)(_393)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_393)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_393)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_385));
      _409 = (uint)((uint)((((int)((uint)((uint)((uint)(_401)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_401)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_401)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_393));
      _417 = (uint)((uint)((((int)((uint)((uint)((uint)(_409)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_409)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_409)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_401));
      _425 = (uint)((uint)((((int)((uint)((uint)((uint)(_417)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_417)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_417)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_409));
      _433 = (uint)((uint)((((int)((uint)((uint)((uint)(_425)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_425)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_425)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_417));
      if ((_425 & 16777215) == 0) {
        _446 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_433)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_433)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_433)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_425))));
      } else {
        _446 = _425;
      }
      _453 = ((int)((uint)(floor(((float)((uint)((uint)(((int)((uint)((uint)(_446)) * (uint)(48271))) & 16777215)))) * 9.536147e-07f)))) & 15;
      _466 = (int)((int)((uint)((uint)(_282)) << 5)) | (int)(16);
      _467 = (int)((int)((uint)((uint)(_281)) << 5)) | (int)(16);
      _475 = _bufferSizeAndInvSize.z;
      _476 = _bufferSizeAndInvSize.w;
      _479 = ((_475 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_453)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_466))))) + 0.5f)) + -1.0f;
      _482 = 1.0f - ((_476 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_453)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_467))))) + 0.5f));
      _483 = max(1e-07f, _297);
      _485 = _invViewProjRelative[0].x;
      _486 = _invViewProjRelative[1].x;
      _487 = _invViewProjRelative[2].x;
      _488 = _invViewProjRelative[3].x;
      _490 = _invViewProjRelative[0].y;
      _491 = _invViewProjRelative[1].y;
      _492 = _invViewProjRelative[2].y;
      _493 = _invViewProjRelative[3].y;
      _495 = _invViewProjRelative[0].z;
      _496 = _invViewProjRelative[1].z;
      _497 = _invViewProjRelative[2].z;
      _498 = _invViewProjRelative[3].z;
      _500 = _invViewProjRelative[0].w;
      _501 = _invViewProjRelative[1].w;
      _502 = _invViewProjRelative[2].w;
      _503 = _invViewProjRelative[3].w;
      _519 = mad(_498, _483, mad(_493, _482, (_479 * _488))) + _503;
      _523 = _bufferSizeAndInvSize.x;
      _527 = (uint)((uint)(_280)) + (uint)((uint)(_311));
      _528 = (uint)((uint)((uint)((uint)((uint)(_523)) >> 5)) * (uint)((uint)(_281))) + (uint)((uint)(_527));
      _536 = (uint)((uint)((((int)((uint)((uint)((uint)(_528)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_528)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_528)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_301));
      _544 = (uint)((uint)((((int)((uint)((uint)((uint)(_536)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_536)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_536)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_528));
      _552 = (uint)((uint)((((int)((uint)((uint)((uint)(_544)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_544)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_544)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_536));
      _560 = (uint)((uint)((((int)((uint)((uint)((uint)(_552)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_552)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_552)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_544));
      _568 = (uint)((uint)((((int)((uint)((uint)((uint)(_560)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_560)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_560)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_552));
      _576 = (uint)((uint)((((int)((uint)((uint)((uint)(_568)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_568)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_568)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_560));
      _584 = (uint)((uint)((((int)((uint)((uint)((uint)(_576)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_576)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_576)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_568));
      _592 = (uint)((uint)((((int)((uint)((uint)((uint)(_584)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_584)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_584)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_576));
      _600 = (uint)((uint)((((int)((uint)((uint)((uint)(_592)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_592)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_592)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_584));
      _608 = (uint)((uint)((((int)((uint)((uint)((uint)(_600)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_600)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_600)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_592));
      _616 = (uint)((uint)((((int)((uint)((uint)((uint)(_608)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_608)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_608)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_600));
      _624 = (uint)((uint)((((int)((uint)((uint)((uint)(_616)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_616)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_616)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_608));
      _632 = (uint)((uint)((((int)((uint)((uint)((uint)(_624)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_624)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_624)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_616));
      _640 = (uint)((uint)((((int)((uint)((uint)((uint)(_632)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_632)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_632)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_624));
      _648 = (uint)((uint)((((int)((uint)((uint)((uint)(_640)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_640)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_640)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_632));
      if ((_640 & 16777215) == 0) {
        _661 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_648)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_648)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_648)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_640))));
      } else {
        _661 = _640;
      }
      _668 = ((int)((uint)(floor(((float)((uint)((uint)(((int)((uint)((uint)(_661)) * (uint)(48271))) & 16777215)))) * 9.536147e-07f)))) & 15;
      _680 = (int)((int)((uint)((uint)(_280)) << 5)) | (int)(16);
      _688 = _bufferSizeAndInvSize.z;
      _689 = _bufferSizeAndInvSize.w;
      _692 = ((_688 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_668)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_680))))) + 0.5f)) + -1.0f;
      _695 = 1.0f - ((_689 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_668)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_467))))) + 0.5f));
      _696 = max(1e-07f, _298);
      _698 = _invViewProjRelative[0].x;
      _699 = _invViewProjRelative[1].x;
      _700 = _invViewProjRelative[2].x;
      _701 = _invViewProjRelative[3].x;
      _703 = _invViewProjRelative[0].y;
      _704 = _invViewProjRelative[1].y;
      _705 = _invViewProjRelative[2].y;
      _706 = _invViewProjRelative[3].y;
      _708 = _invViewProjRelative[0].z;
      _709 = _invViewProjRelative[1].z;
      _710 = _invViewProjRelative[2].z;
      _711 = _invViewProjRelative[3].z;
      _713 = _invViewProjRelative[0].w;
      _714 = _invViewProjRelative[1].w;
      _715 = _invViewProjRelative[2].w;
      _716 = _invViewProjRelative[3].w;
      _732 = mad(_711, _696, mad(_706, _695, (_692 * _701))) + _716;
      _736 = _bufferSizeAndInvSize.x;
      _740 = (uint)((uint)((uint)((uint)((uint)(_736)) >> 5)) * (uint)((uint)(_269))) + (uint)((uint)(_527));
      _748 = (uint)((uint)((((int)((uint)((uint)((uint)(_740)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_740)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_740)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_301));
      _756 = (uint)((uint)((((int)((uint)((uint)((uint)(_748)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_748)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_748)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_740));
      _764 = (uint)((uint)((((int)((uint)((uint)((uint)(_756)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_756)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_756)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_748));
      _772 = (uint)((uint)((((int)((uint)((uint)((uint)(_764)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_764)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_764)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_756));
      _780 = (uint)((uint)((((int)((uint)((uint)((uint)(_772)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_772)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_772)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_764));
      _788 = (uint)((uint)((((int)((uint)((uint)((uint)(_780)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_780)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_780)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_772));
      _796 = (uint)((uint)((((int)((uint)((uint)((uint)(_788)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_788)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_788)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_780));
      _804 = (uint)((uint)((((int)((uint)((uint)((uint)(_796)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_796)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_796)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_788));
      _812 = (uint)((uint)((((int)((uint)((uint)((uint)(_804)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_804)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_804)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_796));
      _820 = (uint)((uint)((((int)((uint)((uint)((uint)(_812)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_812)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_812)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_804));
      _828 = (uint)((uint)((((int)((uint)((uint)((uint)(_820)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_820)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_820)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_812));
      _836 = (uint)((uint)((((int)((uint)((uint)((uint)(_828)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_828)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_828)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_820));
      _844 = (uint)((uint)((((int)((uint)((uint)((uint)(_836)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_836)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_836)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_828));
      _852 = (uint)((uint)((((int)((uint)((uint)((uint)(_844)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_844)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_844)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_836));
      _860 = (uint)((uint)((((int)((uint)((uint)((uint)(_852)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_852)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_852)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_844));
      if ((_852 & 16777215) == 0) {
        _873 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_860)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_860)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_860)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_852))));
      } else {
        _873 = _852;
      }
      _880 = ((int)((uint)(floor(((float)((uint)((uint)(((int)((uint)((uint)(_873)) * (uint)(48271))) & 16777215)))) * 9.536147e-07f)))) & 15;
      _900 = _bufferSizeAndInvSize.z;
      _901 = _bufferSizeAndInvSize.w;
      _904 = ((_900 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_880)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_680))))) + 0.5f)) + -1.0f;
      _907 = 1.0f - ((_901 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_880)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)((int)((int)((uint)((uint)(_269)) << 5)) | (int)(16)))))) + 0.5f));
      _908 = max(1e-07f, _299);
      _910 = _invViewProjRelative[0].x;
      _911 = _invViewProjRelative[1].x;
      _912 = _invViewProjRelative[2].x;
      _913 = _invViewProjRelative[3].x;
      _915 = _invViewProjRelative[0].y;
      _916 = _invViewProjRelative[1].y;
      _917 = _invViewProjRelative[2].y;
      _918 = _invViewProjRelative[3].y;
      _920 = _invViewProjRelative[0].z;
      _921 = _invViewProjRelative[1].z;
      _922 = _invViewProjRelative[2].z;
      _923 = _invViewProjRelative[3].z;
      _925 = _invViewProjRelative[0].w;
      _926 = _invViewProjRelative[1].w;
      _927 = _invViewProjRelative[2].w;
      _928 = _invViewProjRelative[3].w;
      _944 = mad(_923, _908, mad(_918, _907, (_904 * _913))) + _928;
      _948 = _bufferSizeAndInvSize.x;
      _952 = (uint)((uint)((uint)((uint)((uint)(_948)) >> 5)) * (uint)((uint)(_283))) + (uint)((uint)(_312));
      _960 = (uint)((uint)((((int)((uint)((uint)((uint)(_952)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_952)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_952)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_301));
      _968 = (uint)((uint)((((int)((uint)((uint)((uint)(_960)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_960)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_960)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_952));
      _976 = (uint)((uint)((((int)((uint)((uint)((uint)(_968)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_968)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_968)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_960));
      _984 = (uint)((uint)((((int)((uint)((uint)((uint)(_976)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_976)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_976)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_968));
      _992 = (uint)((uint)((((int)((uint)((uint)((uint)(_984)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_984)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_984)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_976));
      _1000 = (uint)((uint)((((int)((uint)((uint)((uint)(_992)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_992)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_992)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_984));
      _1008 = (uint)((uint)((((int)((uint)((uint)((uint)(_1000)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1000)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1000)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_992));
      _1016 = (uint)((uint)((((int)((uint)((uint)((uint)(_1008)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1008)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1008)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1000));
      _1024 = (uint)((uint)((((int)((uint)((uint)((uint)(_1016)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1016)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1016)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1008));
      _1032 = (uint)((uint)((((int)((uint)((uint)((uint)(_1024)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1024)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1024)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1016));
      _1040 = (uint)((uint)((((int)((uint)((uint)((uint)(_1032)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1032)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1032)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1024));
      _1048 = (uint)((uint)((((int)((uint)((uint)((uint)(_1040)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1040)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1040)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1032));
      _1056 = (uint)((uint)((((int)((uint)((uint)((uint)(_1048)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1048)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1048)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1040));
      _1064 = (uint)((uint)((((int)((uint)((uint)((uint)(_1056)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1056)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1056)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1048));
      _1072 = (uint)((uint)((((int)((uint)((uint)((uint)(_1064)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1064)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1064)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1056));
      if ((_1064 & 16777215) == 0) {
        _1085 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1072)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1072)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1072)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1064))));
      } else {
        _1085 = _1064;
      }
      _1092 = ((int)((uint)(floor(((float)((uint)((uint)(((int)((uint)((uint)(_1085)) * (uint)(48271))) & 16777215)))) * 9.536147e-07f)))) & 15;
      _1112 = _bufferSizeAndInvSize.z;
      _1113 = _bufferSizeAndInvSize.w;
      _1116 = ((_1112 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1092)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_466))))) + 0.5f)) + -1.0f;
      _1119 = 1.0f - ((_1113 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1092)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)((int)((int)((uint)((uint)(_283)) << 5)) | (int)(16)))))) + 0.5f));
      _1120 = max(1e-07f, _300);
      _1122 = _invViewProjRelative[0].x;
      _1123 = _invViewProjRelative[1].x;
      _1124 = _invViewProjRelative[2].x;
      _1125 = _invViewProjRelative[3].x;
      _1127 = _invViewProjRelative[0].y;
      _1128 = _invViewProjRelative[1].y;
      _1129 = _invViewProjRelative[2].y;
      _1130 = _invViewProjRelative[3].y;
      _1132 = _invViewProjRelative[0].z;
      _1133 = _invViewProjRelative[1].z;
      _1134 = _invViewProjRelative[2].z;
      _1135 = _invViewProjRelative[3].z;
      _1137 = _invViewProjRelative[0].w;
      _1138 = _invViewProjRelative[1].w;
      _1139 = _invViewProjRelative[2].w;
      _1140 = _invViewProjRelative[3].w;
      _1156 = mad(_1135, _1120, mad(_1130, _1119, (_1116 * _1125))) + _1140;
      _1160 = _103 * _103;
      _1163 = (_1160 * 0.01f) + 0.25f;
      _1165 = _diffViewPosAccurate.x;
      _1166 = _diffViewPosAccurate.y;
      _1167 = _diffViewPosAccurate.z;
      _1171 = _1165 + (_151 - ((mad(_495, _483, mad(_490, _482, (_479 * _485))) + _500) / _519));
      _1172 = _1166 + (_152 - ((mad(_496, _483, mad(_491, _482, (_479 * _486))) + _501) / _519));
      _1173 = _1167 + (_153 - ((mad(_497, _483, mad(_492, _482, (_479 * _487))) + _502) / _519));
      _1180 = _1165 + (_151 - ((mad(_708, _696, mad(_703, _695, (_692 * _698))) + _713) / _732));
      _1181 = _1166 + (_152 - ((mad(_709, _696, mad(_704, _695, (_692 * _699))) + _714) / _732));
      _1182 = _1167 + (_153 - ((mad(_710, _696, mad(_705, _695, (_692 * _700))) + _715) / _732));
      _1189 = _1165 + (_151 - ((mad(_920, _908, mad(_915, _907, (_904 * _910))) + _925) / _944));
      _1190 = _1166 + (_152 - ((mad(_921, _908, mad(_916, _907, (_904 * _911))) + _926) / _944));
      _1191 = _1167 + (_153 - ((mad(_922, _908, mad(_917, _907, (_904 * _912))) + _927) / _944));
      _1198 = _1165 + (_151 - ((mad(_1132, _1120, mad(_1127, _1119, (_1116 * _1122))) + _1137) / _1156));
      _1199 = _1166 + (_152 - ((mad(_1133, _1120, mad(_1128, _1119, (_1116 * _1123))) + _1138) / _1156));
      _1200 = _1167 + (_153 - ((mad(_1134, _1120, mad(_1129, _1119, (_1116 * _1124))) + _1139) / _1156));
      _1208 = or(((int)_282 < (int)0), ((int)_282 >= (int)_240));
      _1209 = or(((int)_281 < (int)0), ((int)_281 >= (int)_241));
      _1214 = or(((int)_280 < (int)0), ((int)_280 >= (int)_240));
      _1227 = _103 * 0.05f;
      _1232 = max(0.0f, (select(or(_1209, _1208), 0.0f, dot(float3(_1171, _1172, _1173), float3(_1171, _1172, _1173))) - _1227));
      _1233 = max(0.0f, (select(or(_1214, _1209), 0.0f, dot(float3(_1180, _1181, _1182), float3(_1180, _1181, _1182))) - _1227));
      _1234 = max(0.0f, (select(or(or(((int)_269 < (int)0), ((int)_269 >= (int)_241)), _1214), 0.0f, dot(float3(_1189, _1190, _1191), float3(_1189, _1190, _1191))) - _1227));
      _1235 = max(0.0f, (select(or(_1208, or(((int)_283 < (int)0), ((int)_283 >= (int)_241))), 0.0f, dot(float3(_1198, _1199, _1200), float3(_1198, _1199, _1200))) - _1227));
      _1244 = min(0.0f, (-0.0f - (abs(dot(float3(_87, _88, _89), float3(_1171, _1172, _1173))) - _1227)));
      _1245 = min(0.0f, (-0.0f - (abs(dot(float3(_87, _88, _89), float3(_1180, _1181, _1182))) - _1227)));
      _1246 = min(0.0f, (-0.0f - (abs(dot(float3(_87, _88, _89), float3(_1189, _1190, _1191))) - _1227)));
      _1247 = min(0.0f, (-0.0f - (abs(dot(float3(_87, _88, _89), float3(_1198, _1199, _1200))) - _1227)));
      _1248 = _1244 * _1244;
      _1249 = _1245 * _1245;
      _1250 = _1246 * _1246;
      _1251 = _1247 * _1247;
      _1272 = 1.442695f / (_1160 + 1.0f);
      _1301 = min((select((_1232 > _1163), 0.0f, exp2(((max(0.0f, (_1232 - _1248)) * -5.0f) - (_1248 * 50.0f)) * _1272)) * ((float)((bool)(_297 > 4e-07f)))), _286);
      _1302 = min((select((_1233 > _1163), 0.0f, exp2(((max(0.0f, (_1233 - _1249)) * -5.0f) - (_1249 * 50.0f)) * _1272)) * ((float)((bool)(_298 > 4e-07f)))), _287);
      _1303 = min((select((_1234 > _1163), 0.0f, exp2(((max(0.0f, (_1234 - _1250)) * -5.0f) - (_1250 * 50.0f)) * _1272)) * ((float)((bool)(_299 > 4e-07f)))), _285);
      _1304 = min((select((_1235 > _1163), 0.0f, exp2(((max(0.0f, (_1235 - _1251)) * -5.0f) - (_1251 * 50.0f)) * _1272)) * ((float)((bool)(_300 > 4e-07f)))), _284);
      _1307 = 1.0f / max(1e-06f, dot(float4(_1301, _1302, _1303, _1304), float4(1.0f, 1.0f, 1.0f, 1.0f)));
      _1316 = (uint)((uint)(_54)) >> 5;
      _1318 = (((int)((uint)((uint)((uint)(_54)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_54)) + (uint)(-1640531527)))) ^ ((int)(_1316) + (int)(-939442524));
      _1326 = (uint)((uint)((((int)((uint)((uint)((uint)(_1318)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1318)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1318)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_54));
      _1334 = (uint)((uint)((((int)((uint)((uint)((uint)(_1326)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1326)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1326)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1318));
      _1342 = (uint)((uint)((((int)((uint)((uint)((uint)(_1334)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1334)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1334)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1326));
      _1350 = (uint)((uint)((((int)((uint)((uint)((uint)(_1342)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1342)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1342)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1334));
      _1358 = (uint)((uint)((((int)((uint)((uint)((uint)(_1350)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1350)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1350)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1342));
      _1366 = (uint)((uint)((((int)((uint)((uint)((uint)(_1358)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1358)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1358)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1350));
      _1374 = (uint)((uint)((((int)((uint)((uint)((uint)(_1366)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1366)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1366)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1358));
      _1382 = (uint)((uint)((((int)((uint)((uint)((uint)(_1374)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1374)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1374)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1366));
      _1390 = (uint)((uint)((((int)((uint)((uint)((uint)(_1382)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1382)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1382)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1374));
      _1398 = (uint)((uint)((((int)((uint)((uint)((uint)(_1390)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1390)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1390)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1382));
      _1406 = (uint)((uint)((((int)((uint)((uint)((uint)(_1398)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1398)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1398)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1390));
      _1414 = (uint)((uint)((((int)((uint)((uint)((uint)(_1406)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1406)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1406)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1398));
      _1422 = (uint)((uint)((((int)((uint)((uint)((uint)(_1414)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1414)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1414)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1406));
      _1430 = (uint)((uint)((((int)((uint)((uint)((uint)(_1422)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1422)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1422)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1414));
      _1438 = (uint)((uint)((((int)((uint)((uint)((uint)(_1430)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1430)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1430)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1422));
      if ((_1430 & 16777215) == 0) {
        _1451 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1438)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1438)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1438)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1430))));
      } else {
        _1451 = _1430;
      }
      _1458 = _terrainNormalParams.z;
      _1459 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1451)) * (uint)(48271))) & 16777215)))) * 5.8516725e-09f) + -0.049087387f) * _1458;
      _1460 = sin(_1459);
      _1461 = cos(_1459);
      _1464 = (int)((int)((uint)((uint)(_282)) << 3)) | (int)(_16);
      _1465 = (uint)((uint)((uint)(_281)) << 3) + (uint)((uint)(_17));
      _1470 = (int)((int)((uint)((uint)(_280)) << 3)) | (int)(_16);
      _global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_16)) + (uint)((uint)((uint)(_17)) * (uint)(8))) * (uint)(4))))), 255u)] = ((__3__36__0__0__g_tiledRadianceCachePDFPrev.Load(int3(_1464, _1465, 0))).x);
      _global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_16)) + (uint)((uint)((uint)(_17)) * (uint)(8))) * (uint)(4))))), 255u)] = ((__3__36__0__0__g_tiledRadianceCachePDFPrev.Load(int3(_1470, _1465, 0))).x);
      _global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_16)) + (uint)((uint)((uint)(_17)) * (uint)(8))) * (uint)(4))))), 255u)] = ((__3__36__0__0__g_tiledRadianceCachePDFPrev.Load(int3(_1470, ((int)((uint)((uint)((uint)(_269)) << 3) + (uint)((uint)(_17)))), 0))).x);
      _global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_16)) + (uint)((uint)((uint)(_17)) * (uint)(8))) * (uint)(4))))), 255u)] = ((__3__36__0__0__g_tiledRadianceCachePDFPrev.Load(int3(_1464, ((int)((uint)((uint)((uint)(_283)) << 3) + (uint)((uint)(_17)))), 0))).x);
      _1487 = ((((float)((uint)((uint)(_16)))) + 0.5f) * 0.25f) + -1.0f;
      _1488 = ((((float)((uint)((uint)(_17)))) + 0.5f) * 0.25f) + -1.0f;
      _1492 = (1.0f - abs(_1487)) - abs(_1488);
      _1494 = saturate(-0.0f - _1492);  // [sem: expr_sat]
      _1495 = -0.0f - _1494;
      _1500 = select((_1487 >= 0.0f), _1495, _1494) + _1487;
      _1501 = select((_1488 >= 0.0f), _1495, _1494) + _1488;
      _1503 = rsqrt(dot(float3(_1500, _1492, _1501), float3(_1500, _1492, _1501)));  // [sem: invLength]
      _1504 = _1500 * _1503;
      _1505 = _1503 * _1492;
      _1506 = _1501 * _1503;
      _1509 = (_1504 * _1461) + (_1506 * _1460);
      _1512 = (_1506 * _1461) - (_1504 * _1460);
      _1514 = rsqrt(dot(float3(_1509, _1505, _1512), float3(_1509, _1505, _1512)));  // [sem: invLength]
      _global_2[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_16)) + (uint)((uint)((uint)(_17)) * (uint)(8))) * (uint)(3))))), 191u)] = (_1509 * _1514);
      _global_2[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_16)) + (uint)((uint)((uint)(_17)) * (uint)(8))) * (uint)(3))))), 191u)] = (_1514 * _1505);
      _global_2[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_16)) + (uint)((uint)((uint)(_17)) * (uint)(8))) * (uint)(3))))), 191u)] = (_1512 * _1514);
      GroupMemoryBarrierWithGroupSync();
      _1521 = _1307 * (((_1302 + _1301) + _1303) + _1304);
      _1522 = (_1521 > 1.0f);
      _1523 = select(_1522, _286, (_1307 * _1301));
      _1524 = select(_1522, _287, (_1307 * _1302));
      _1525 = select(_1522, _285, (_1307 * _1303));
      _1526 = select(_1522, _284, (_1307 * _1304));
      if (!(_1521 >= 0.03125f)) {
        _2015 = _1316;
        __defer_164_2014 = true;
      } else {
        _1533 = (uint)((uint)(((_56 * _91) * _58) + _90)) + (uint)((uint)(_1318));
        _1541 = (uint)((uint)((((int)((uint)((uint)((uint)(_1533)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1533)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1533)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_54));
        _1549 = (uint)((uint)((((int)((uint)((uint)((uint)(_1541)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1541)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1541)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1533));
        _1557 = (uint)((uint)((((int)((uint)((uint)((uint)(_1549)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1549)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1549)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1541));
        _1565 = (uint)((uint)((((int)((uint)((uint)((uint)(_1557)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1557)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1557)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1549));
        _1573 = (uint)((uint)((((int)((uint)((uint)((uint)(_1565)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1565)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1565)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1557));
        _1581 = (uint)((uint)((((int)((uint)((uint)((uint)(_1573)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1573)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1573)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1565));
        _1589 = (uint)((uint)((((int)((uint)((uint)((uint)(_1581)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1581)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1581)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1573));
        _1597 = (uint)((uint)((((int)((uint)((uint)((uint)(_1589)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1589)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1589)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1581));
        _1605 = (uint)((uint)((((int)((uint)((uint)((uint)(_1597)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1597)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1597)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1589));
        _1613 = (uint)((uint)((((int)((uint)((uint)((uint)(_1605)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1605)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1605)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1597));
        _1621 = (uint)((uint)((((int)((uint)((uint)((uint)(_1613)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1613)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1613)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1605));
        _1629 = (uint)((uint)((((int)((uint)((uint)((uint)(_1621)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1621)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1621)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1613));
        _1637 = (uint)((uint)((((int)((uint)((uint)((uint)(_1629)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1629)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1629)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1621));
        _1645 = (uint)((uint)((((int)((uint)((uint)((uint)(_1637)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1637)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1637)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1629));
        _1653 = (uint)((uint)((((int)((uint)((uint)((uint)(_1645)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1645)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1645)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1637));
        if ((_1645 & 16777215) == 0) {
          _1666 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1653)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1653)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1653)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1645))));
        } else {
          _1666 = _1645;
        }
        _1674 = 0.0f;
        _1675 = 0;
        while(true) {
          _1680 = _1674;
          _1681 = 0;
          while(true) {
            _1728 = (saturate(dot(float3(_87, _88, _89), float3((_global_2[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_1681)) + (uint)((uint)((uint)(_1675)) * (uint)(8))) * (uint)(3))))), 191u)]), (_global_2[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_1681)) + (uint)((uint)((uint)(_1675)) * (uint)(8))) * (uint)(3))))), 191u)]), (_global_2[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_1681)) + (uint)((uint)((uint)(_1675)) * (uint)(8))) * (uint)(3))))), 191u)])))) * dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_1681)) + (uint)((uint)((uint)(_1675)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_1681)) + (uint)((uint)((uint)(_1675)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_1681)) + (uint)((uint)((uint)(_1675)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_1681)) + (uint)((uint)((uint)(_1675)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1523, _1524, _1525, _1526))) + _1680;
            _1729 = (int)(_1681) + (int)(1);
            if (!(_1729 == 8)) {
              _1680 = _1728;
              _1681 = _1729;
              continue;
            }
            break;
            break;
          }
          _1677 = (int)(_1675) + (int)(1);
          if (!(_1677 == 8)) {
            _1674 = _1728;
            _1675 = _1677;
            continue;
          }
          _1732 = 1.0f;
          _1733 = 0;
          _1734 = 0.0f;
          _1735 = 0;
          _1736 = 0;
          break;
          break;
        }
        while(true) {
          _1739 = 0;
          _1740 = _1734;
          int __loop_exit_1738 = -1;
          while(true) {
            // [sem: expr_sat]
            _1786 = saturate(dot(float3(_87, _88, _89), float3((_global_2[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_1739)) + (uint)((uint)((uint)(_1733)) * (uint)(8))) * (uint)(3))))), 191u)]), (_global_2[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_1739)) + (uint)((uint)((uint)(_1733)) * (uint)(8))) * (uint)(3))))), 191u)]), (_global_2[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_1739)) + (uint)((uint)((uint)(_1733)) * (uint)(8))) * (uint)(3))))), 191u)])))) * dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_1739)) + (uint)((uint)((uint)(_1733)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_1739)) + (uint)((uint)((uint)(_1733)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_1739)) + (uint)((uint)((uint)(_1733)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_1739)) + (uint)((uint)((uint)(_1733)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1523, _1524, _1525, _1526));
            _1787 = _1786 + _1740;
            if (((((float)((uint)((uint)(((int)((uint)((uint)(_1666)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f) * _1728) < _1787) {
              __loop_exit_1738 = 0;
              break;
            } else {
              _1790 = (int)(_1739) + (int)(1);
              if ((uint)_1790 < (uint)8) {
                _1739 = _1790;
                _1740 = _1787;
                continue;
              } else {
                _1797 = true;
                _1798 = _1736;
                _1799 = _1735;
                _1800 = _1732;
              }
            }
            __loop_exit_1738 = 1;
            break;
            break;
          }
          if (__loop_exit_1738 == 0) {
            _1797 = false;
            _1798 = _1739;
            _1799 = _1733;
            _1800 = ((_1786 * 32.0f) / _1728);
          }
          _1801 = (int)(_1733) + (int)(1);
          if (and(((uint)_1801 < (uint)8), _1797)) {
            _1732 = _1800;
            _1733 = _1801;
            _1734 = _1787;
            _1735 = _1799;
            _1736 = _1798;
            continue;
          }
          break;
          break;
        }
        if (_1797) {
          _2015 = _1316;
          __defer_164_2014 = true;
        } else {
          _1809 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_1666)) * (uint)(-1964877855))) & 16777215)))) * 3.8141013e-06f);
          _1829 = _frameNumber.x;
          _1830 = (uint)((uint)(_1829)) + (uint)(-1);
          _1833 = ((frac((((float)((uint)((uint)(_1809)))) * 0.015625f) + (((float)((uint)((uint)(((int)scrambleKeys.x) & 65535)))) * 1.5258789e-05f)) + ((float)((uint)((uint)(_1798))))) * 0.25f) + -1.0f;
          _1834 = (((((((float)((uint)((uint)(_1799)))) + 0.5f) * 0.125f) + -0.0625f) + (((float)((uint)((uint)(reversebits(_1809) ^ ((int)scrambleKeys.y))))) * 2.910383e-11f)) * 2.0f) + -1.0f;
          _1838 = (1.0f - abs(_1833)) - abs(_1834);
          _1840 = saturate(-0.0f - _1838);  // [sem: expr_sat]
          _1841 = -0.0f - _1840;
          _1846 = select((_1833 >= 0.0f), _1841, _1840) + _1833;
          _1847 = select((_1834 >= 0.0f), _1841, _1840) + _1834;
          _1854 = (((int)((uint)((uint)((uint)(_1830)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1829)) + (uint)(-1640531528)))) ^ ((int)((uint)((uint)(_1830)) >> 5) + (int)(-939442524));
          _1862 = (uint)((uint)((((int)((uint)((uint)((uint)(_1854)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1854)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1854)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1830));
          _1870 = (uint)((uint)((((int)((uint)((uint)((uint)(_1862)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1862)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1862)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1854));
          _1878 = (uint)((uint)((((int)((uint)((uint)((uint)(_1870)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1870)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1870)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1862));
          _1886 = (uint)((uint)((((int)((uint)((uint)((uint)(_1878)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1878)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1878)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1870));
          _1894 = (uint)((uint)((((int)((uint)((uint)((uint)(_1886)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1886)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1886)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1878));
          _1902 = (uint)((uint)((((int)((uint)((uint)((uint)(_1894)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1894)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1894)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1886));
          _1910 = (uint)((uint)((((int)((uint)((uint)((uint)(_1902)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1902)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1902)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1894));
          _1918 = (uint)((uint)((((int)((uint)((uint)((uint)(_1910)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1910)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1910)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1902));
          _1926 = (uint)((uint)((((int)((uint)((uint)((uint)(_1918)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1918)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1918)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1910));
          _1934 = (uint)((uint)((((int)((uint)((uint)((uint)(_1926)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1926)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1926)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1918));
          _1942 = (uint)((uint)((((int)((uint)((uint)((uint)(_1934)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1934)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1934)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1926));
          _1950 = (uint)((uint)((((int)((uint)((uint)((uint)(_1942)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1942)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1942)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1934));
          _1958 = (uint)((uint)((((int)((uint)((uint)((uint)(_1950)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1950)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1950)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1942));
          _1966 = (uint)((uint)((((int)((uint)((uint)((uint)(_1958)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1958)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1958)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1950));
          _1974 = (uint)((uint)((((int)((uint)((uint)((uint)(_1966)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1966)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1966)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1958));
          if ((_1966 & 16777215) == 0) {
            _1987 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1974)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1974)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1974)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1966))));
          } else {
            _1987 = _1966;
          }
          _1994 = _terrainNormalParams.z;
          _1995 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1987)) * (uint)(48271))) & 16777215)))) * 5.8516725e-09f) + -0.049087387f) * _1994;
          _1996 = sin(_1995);
          _1997 = cos(_1995);
          _1999 = rsqrt(dot(float3(_1846, _1838, _1847), float3(_1846, _1838, _1847)));  // [sem: invLength]
          _2000 = _1999 * _1846;
          _2001 = _1999 * _1838;
          _2002 = _1999 * _1847;
          _2005 = (_2000 * _1997) + (_2002 * _1996);
          _2008 = (_2002 * _1997) - (_2000 * _1996);
          _2010 = rsqrt(dot(float3(_2005, _2001, _2008), float3(_2005, _2001, _2008)));  // [sem: invLength]
          if (_165) {
            _2015 = _1316;
            __defer_164_2014 = true;
          } else {
            _2085 = (_2005 * _2010);
            _2086 = (_2010 * _2001);
            _2087 = (_2008 * _2010);
            _2088 = _1800;
          }
        }
      }
    } else {
      _2015 = ((uint)((uint)(_54)) >> 5);
      __defer_164_2014 = true;
    }
    if (__defer_164_2014) {
      // [sem: _3__36__0__0__g_FASTNoise3D_load]
      _2026 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_2015)) * (uint)(-1052792407)) >> 25)) + (uint)(SV_DispatchThreadID.x))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_2015)) * (uint)(-1847521883)) >> 25)) + (uint)(SV_DispatchThreadID.y))) & 127), (_54 & 31), 0));
      if (!(_165) || ((_165) && (!((_renderParams.w) == 0.0f)))) {
        _2045 = _2026.x * 6.2831855f;  // [sem: _3__36__0__0__g_FASTNoise3D_load_derived]
        _2046 = sqrt(_2026.y);  // [sem: _3__36__0__0__g_FASTNoise3D_load_derived]
        _2049 = sqrt(1.0f - (_2046 * _2046));
        _2055 = 1.0f;
        _2056 = (cos(_2045) * _2049);
        _2057 = (sin(_2045) * _2049);
        _2058 = _2046;
      } else {
        _2034 = _2026.x * 6.2831855f;  // [sem: _3__36__0__0__g_FASTNoise3D_load_derived]
        _2036 = 1.0f - (_2026.y * 2.0f);  // [sem: _3__36__0__0__g_FASTNoise3D_load_derived]
        _2039 = sqrt(1.0f - (_2036 * _2036));
        _2055 = 0.5f;
        _2056 = (cos(_2034) * _2039);
        _2057 = (sin(_2034) * _2039);
        _2058 = _2036;
      }
      _2060 = select((_89 >= 0.0f), 1.0f, -1.0f);
      _2063 = -0.0f - (1.0f / (_2060 + _89));
      _2064 = _88 * _2063;
      _2065 = _2064 * _87;
      _2066 = _2060 * _87;
      _2085 = mad(_2058, _87, mad(_2057, _2065, ((((_2066 * _87) * _2063) + 1.0f) * _2056)));
      _2086 = mad(_2058, _88, mad(_2057, (_2060 + (_2064 * _88)), ((_2056 * _2060) * _2065)));
      _2087 = mad(_2058, _89, mad(_2057, (-0.0f - _88), (-0.0f - (_2066 * _2056))));
      _2088 = _2055;
    }
    __3__38__0__1__g_raytracingHitResultUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_2085, _2086, _2087, 0.0f);
    __3__38__0__1__g_raytracingDiffuseRayInversePDFUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = (1.0f / max(0.01f, _2088));
  } else {
    __3__38__0__1__g_raytracingHitResultUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(-1.0f, -1.0f, -1.0f, -1.0f);
    __3__38__0__1__g_raytracingDiffuseRayInversePDFUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = 0.0f;
  }
}
