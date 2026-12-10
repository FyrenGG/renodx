// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared RenoDX option macros required by Contact Micro Shadows; this declaration changes no native output by itself.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture3D<float2> __3__36__0__0__g_FASTNoise3D : register(t231, space36);

Texture2D<float4> __3__36__0__0__g_terrainShadowDepth : register(t47, space36);

Texture2DArray<float4> __3__36__0__0__g_dynamicShadowDepthArray : register(t247, space36);

Texture2DArray<uint2> __3__36__0__0__g_dynamicShadowStencilArray : register(t248, space36);

Texture2DArray<half4> __3__36__0__0__g_dynamicShadowColorArray : register(t249, space36);

Texture2DArray<float4> __3__36__0__0__g_shadowDepthArray : register(t250, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t25, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t63, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t64, space36);

Texture2D<float> __3__36__0__0__g_raytracedShadow : register(t133, space36);

RWTexture2D<half4> __3__38__0__1__g_shadowColorResultUAV : register(u42, space38);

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

cbuffer __3__35__0__0__ShadowConstantBuffer : register(b37, space35) {
  struct {
    float4 _shadowDepthRanges;
    float4 _massiveShadowSizeAndInvSize;
    uint4 _shadowParam;
    int4 _updateIndex;
    float4 _jitterOffset[8];
    float4 _shadowRelativePosition;
    float4 _dynmaicShadowSizeAndInvSize;
    column_major float4x4 _dynamicShadowProjTexScale[2];
    column_major float4x4 _dynamicShadowProjRelativeTexScale[2];
    float4 _dynamicShadowFrustumPlanes0[6];
    float4 _dynamicShadowFrustumPlanes1[6];
    column_major float4x4 _dynamicShadowViewProj[2];
    column_major float4x4 _dynamicShadowViewProjPrev[2];
    column_major float4x4 _invDynamicShadowViewProj[2];
    column_major float4x4 _invDynamicShadowViewProjPrev[2];
    float4 _dynamicShadowPosition[2];
    float4 _shadowSizeAndInvSize;
    column_major float4x4 _shadowProjTexScale[2];
    column_major float4x4 _shadowProjRelativeTexScale[2];
    float4 _staticShadowPosition[2];
    column_major float4x4 _shadowViewProj[2];
    column_major float4x4 _shadowViewProjRelative[2];
    column_major float4x4 _invShadowViewProj[2];
    float4 _currShadowFrustumPlanes[6];
    column_major float4x4 _currShadowViewProjRelative;
    column_major float4x4 _currInvShadowViewProjRelative;
    float4 _currStaticShadowPosition;
    float4 _currTerrainShadowFrustumPlanes[6];
    column_major float4x4 _terrainShadowProjTexScale;
    column_major float4x4 _terrainShadowProjRelativeTexScale;
    column_major float4x4 _terrainShadowViewProj;
    column_major float4x4 _nearFieldShadowViewProj;
    float4 _nearFieldShadowFlag;
    float4 _nearFieldShadowFrustumPlanes[6];
  } __3__35__0__0__ShadowConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__ShadowConstantBuffer_raw[163] : packoffset(c0);
  uint4 __3__35__0__0__ShadowConstantBuffer_raw_uint[163] : packoffset(c0);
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

SamplerState __0__4__0__0__g_staticBilinearClamp : register(s3, space4);

SamplerState __0__4__0__0__g_staticPointClamp : register(s10, space4);

SamplerComparisonState __3__40__0__0__g_samplerShadow : register(s0, space40);

// DXIL FirstbitHi: returns bit position counting from MSB (leading zeros count)
uint firstbithigh_msb(int value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
uint firstbithigh_msb(uint value) { return (value == 0) ? 0xFFFFFFFF : (31u - firstbithigh(value)); }
// RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
// Description: Pulls in the shared depth-bias micro detail shadow helper used by the contact
//              shadow region later in this shader. The include sits here rather than at the top
//              of the file because the helper references the shader-local resource and cbuffer
//              declarations above it. The helper returns its input unchanged when Contact Micro
//              Shadows is Off, so pulling it in adds no behavior on the vanilla path.
#include "micro_detail_shadows.hlsli"
#include "micro_detail_shadows_previous.hlsli"
// RenoDX: <<< [Patch: ContactMicroShadowsFamily]

[numthreads(8, 8, 1)]
void main(
  uint3 SV_DispatchThreadID : SV_DispatchThreadID,
  uint3 SV_GroupID : SV_GroupID,
  uint3 SV_GroupThreadID : SV_GroupThreadID,
  uint SV_GroupIndex : SV_GroupIndex
) {
  // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
  // Description: Carrier variables for the contact-shadow ray direction and ray origin. The micro
  //              detail shadow pass that runs at the very end of this shader needs the same light
  //              direction and world-space start point the native contact march used, but those are
  //              produced deep inside the shadow-evaluation block. Holding copies in dedicated
  //              variables keeps them readable at the end of the shader. They are zero-initialized
  //              because the seeding site runs only inside the native shadow-evaluation gate while
  //              the declarations are function-scope: without initializers the gate's skip edge
  //              carries undefined values into the compiled shader (phi-undef in DXIL), even though
  //              the micro detail helper call is itself gated on the same condition. These are
  //              storage only and do not affect any native computation.
  float _rndxMicroDirX = 0.0f;
  float _rndxMicroDirY = 0.0f;
  float _rndxMicroDirZ = 0.0f;
  float _rndxMicroWorldPosX = 0.0f;
  float _rndxMicroWorldPosY = 0.0f;
  float _rndxMicroWorldPosZ = 0.0f;
  // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
  int4 _33;
  int _34;
  int _35;
  int _36;
  int _37;
  int _43;
  int _47;
  uint _59;
  uint _60;
  float _61;
  float _62;
  float _66;
  float _67;
  float _70;
  float _73;
  uint _75;
  int _77;
  float _80;
  int _81;
  uint _83;
  float _99;
  float _100;
  float _101;
  float _103;
  float _104;
  float _105;
  float _106;
  bool _108;
  int _376;
  float _555;
  float _568;
  float _569;
  float _570;
  float _644;
  int _645;
  float _646;
  float _710;
  int _711;
  int _712;
  float _713;
  float _775;
  int _776;
  int _777;
  float _826;
  int _827;
  int _828;
  float _1094;
  float _1095;
  bool _1096;
  half _1097;
  half _1098;
  half _1099;
  float _1343;
  float _1344;
  bool _1345;
  half _1346;
  half _1347;
  half _1348;
  half _1357;
  half _1358;
  half _1359;
  float _1360;
  float _1361;
  float _1362;
  float _1600;
  float _1601;
  bool _1602;
  half _1603;
  half _1604;
  half _1605;
  half _1614;
  half _1615;
  half _1616;
  float _1617;
  float _1618;
  float _1619;
  float _1857;
  float _1858;
  bool _1859;
  half _1860;
  half _1861;
  half _1862;
  half _1871;
  half _1872;
  half _1873;
  float _1874;
  float _1875;
  float _1876;
  float _2114;
  float _2115;
  bool _2116;
  half _2117;
  half _2118;
  half _2119;
  half _2128;
  half _2129;
  half _2130;
  float _2131;
  float _2132;
  float _2133;
  float _2371;
  float _2372;
  bool _2373;
  half _2374;
  half _2375;
  half _2376;
  half _2385;
  half _2386;
  half _2387;
  float _2388;
  float _2389;
  float _2390;
  float _2628;
  float _2629;
  bool _2630;
  half _2631;
  half _2632;
  half _2633;
  half _2642;
  half _2643;
  half _2644;
  float _2645;
  float _2646;
  float _2647;
  float _2885;
  float _2886;
  bool _2887;
  half _2888;
  half _2889;
  half _2890;
  half _2899;
  half _2900;
  half _2901;
  float _2902;
  float _2903;
  float _2904;
  float _3142;
  float _3143;
  bool _3144;
  half _3145;
  half _3146;
  half _3147;
  half _3156;
  half _3157;
  half _3158;
  float _3159;
  float _3160;
  float _3161;
  float _3399;
  float _3400;
  bool _3401;
  half _3402;
  half _3403;
  half _3404;
  half _3413;
  half _3414;
  half _3415;
  float _3416;
  float _3417;
  float _3418;
  float _3656;
  float _3657;
  bool _3658;
  half _3659;
  half _3660;
  half _3661;
  half _3670;
  half _3671;
  half _3672;
  float _3673;
  float _3674;
  float _3675;
  float _3913;
  float _3914;
  bool _3915;
  half _3916;
  half _3917;
  half _3918;
  half _3927;
  half _3928;
  half _3929;
  float _3930;
  float _3931;
  float _3932;
  float _4170;
  float _4171;
  bool _4172;
  half _4173;
  half _4174;
  half _4175;
  half _4184;
  half _4185;
  half _4186;
  float _4187;
  float _4188;
  float _4189;
  float _4427;
  float _4428;
  bool _4429;
  half _4430;
  half _4431;
  half _4432;
  half _4441;
  half _4442;
  half _4443;
  float _4444;
  float _4445;
  float _4446;
  float _4684;
  float _4685;
  bool _4686;
  half _4687;
  half _4688;
  half _4689;
  half _4698;
  half _4699;
  half _4700;
  float _4701;
  float _4702;
  float _4703;
  float _4941;
  float _4942;
  bool _4943;
  half _4944;
  half _4945;
  half _4946;
  half _4955;
  half _4956;
  half _4957;
  float _4958;
  float _4959;
  float _4960;
  half _4998;
  half _4999;
  half _5000;
  float _5151;
  float _5152;
  half _5153;
  half _5154;
  half _5155;
  float _5207;
  float _5208;
  float _5209;
  float _5307;
  float _5323;
  int _5493;
  float _5499;
  float _5511;
  float _5520;
  float _5521;
  float _5522;
  float _5668;
  float _5669;
  float _5670;
  float _5671;
  float _5672;
  int _5673;
  int _5674;
  float _5675;
  float _5676;
  bool _5743;
  int _5750;
  float _5775;
  int _5795;
  float _5796;
  float _5820;
  float _5821;
  float _5822;
  float _5823;
  float _5824;
  float _5828;
  float _5837;
  float _5838;
  float _5839;
  float _5840;
  int _5841;
  float _5902;
  float _5904;
  float _5928;
  float _6001;
  float _6004;
  float _6008;
  float _6026;
  float _6027;
  float _6028;
  float _6029;
  float _111;
  float _114;
  float _115;
  float _116;
  float _118;
  float _119;
  float _120;
  float _121;
  float _123;
  float _124;
  float _125;
  float _126;
  float _128;
  float _129;
  float _130;
  float _131;
  float _133;
  float _134;
  float _135;
  float _136;
  float _152;
  float _153;
  float _154;
  float _155;
  float _157;
  int _168;
  int _170;
  bool _171;
  float _173;
  float _174;
  float _175;
  float _177;
  float _178;
  float _179;
  float _181;
  float _182;
  float _183;
  float _185;
  float _186;
  float _187;
  float _191;
  float _195;
  float _199;
  float _210;
  float _221;
  float _222;
  float _227;
  float _232;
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
  uint _347;
  uint _355;
  uint _363;
  uint _381;
  float _388;
  float _394;
  float _395;
  float _397;
  float _400;
  float _401;
  float _404;
  float _406;
  float _408;
  float _409;
  float _414;
  float4 _418;
  float _423;
  float _428;
  float _430;
  float _437;
  float _443;
  float _444;
  float _447;
  float _448;
  float _453;
  float4 _455;
  float _464;
  float _466;
  float _473;
  float _480;
  float _481;
  float _484;
  float _485;
  float _490;
  float4 _492;
  float _501;
  float _503;
  float _510;
  float _517;
  float _518;
  float _521;
  float _522;
  float _527;
  float4 _529;
  float _538;
  float _540;
  float _547;
  float _558;
  bool _559;
  float _572;
  float _578;
  float _580;
  float _581;
  float _582;
  float _584;
  float _585;
  float _586;
  float _588;
  float _589;
  float _590;
  float _592;
  float _593;
  float _594;
  float _598;
  float _602;
  float _606;
  float _607;
  float _608;
  float _633;
  float _634;
  float _640;
  float _648;
  float _649;
  float _650;
  float _652;
  float _653;
  float _654;
  float _656;
  float _657;
  float _658;
  float _660;
  float _661;
  float _662;
  float _666;
  float _670;
  float _674;
  float _699;
  float _700;
  float _706;
  bool _714;
  float _717;
  float _719;
  float _720;
  float _721;
  float _722;
  float _723;
  float _724;
  float _726;
  float _727;
  float _728;
  float _729;
  float _730;
  float _731;
  float _733;
  float _734;
  float _735;
  float _737;
  float _738;
  float _739;
  float _741;
  float _742;
  float _743;
  float _745;
  float _746;
  float _747;
  float _751;
  float _755;
  float _759;
  float _760;
  float _761;
  float _779;
  float _780;
  float _781;
  float _782;
  float _783;
  float _784;
  float _786;
  float _787;
  float _788;
  float _790;
  float _791;
  float _792;
  float _794;
  float _795;
  float _796;
  float _798;
  float _799;
  float _800;
  float _804;
  float _808;
  float _812;
  float _829;
  float _830;
  float _836;
  float _837;
  float _838;
  float _839;
  float _840;
  float _841;
  float _843;
  float _846;
  float _847;
  float _848;
  uint _849;
  uint _850;
  int _852;
  float2 _861;
  float _864;
  float _866;
  float _871;
  float _873;
  float _874;
  float _875;
  float _878;
  float _879;
  float _880;
  float _881;
  int _884;
  int _885;
  uint _886;
  uint _887;
  uint _888;
  uint _889;
  float4 _895;
  float4 _897;
  float4 _899;
  float4 _901;
  half4 _904;
  float _912;
  float _914;
  float _928;
  float _930;
  float _940;
  float _941;
  int _970;
  float4 _972;
  float _973;
  float _974;
  float _975;
  float4 _977;
  float _978;
  float _979;
  float _980;
  float4 _982;
  float _983;
  float _984;
  float _985;
  float4 _987;
  float _988;
  float _989;
  float _990;
  float _992;
  float _994;
  float _996;
  float _998;
  float _1000;
  float _1002;
  float _1003;
  float _1021;
  float _1023;
  float _1025;
  float _1043;
  float _1045;
  float _1047;
  float _1065;
  float _1067;
  float _1069;
  half _1100;
  half _1101;
  half _1102;
  float _1103;
  float _1104;
  float _1105;
  uint _1107;
  int _1109;
  float2 _1118;
  float _1125;
  float _1126;
  float _1129;
  float _1130;
  float _1131;
  float _1132;
  int _1135;
  int _1136;
  uint _1137;
  uint _1138;
  float4 _1144;
  float4 _1146;
  float4 _1148;
  float4 _1150;
  half4 _1153;
  float _1161;
  float _1163;
  float _1177;
  float _1179;
  float _1189;
  float _1190;
  int _1219;
  float4 _1221;
  float _1222;
  float _1223;
  float _1224;
  float4 _1226;
  float _1227;
  float _1228;
  float _1229;
  float4 _1231;
  float _1232;
  float _1233;
  float _1234;
  float4 _1236;
  float _1237;
  float _1238;
  float _1239;
  float _1241;
  float _1243;
  float _1245;
  float _1247;
  float _1249;
  float _1251;
  float _1252;
  float _1270;
  float _1272;
  float _1274;
  float _1292;
  float _1294;
  float _1296;
  float _1314;
  float _1316;
  float _1318;
  uint _1364;
  int _1366;
  float2 _1375;
  float _1382;
  float _1383;
  float _1386;
  float _1387;
  float _1388;
  float _1389;
  int _1392;
  int _1393;
  uint _1394;
  uint _1395;
  float4 _1401;
  float4 _1403;
  float4 _1405;
  float4 _1407;
  half4 _1410;
  float _1418;
  float _1420;
  float _1434;
  float _1436;
  float _1446;
  float _1447;
  int _1476;
  float4 _1478;
  float _1479;
  float _1480;
  float _1481;
  float4 _1483;
  float _1484;
  float _1485;
  float _1486;
  float4 _1488;
  float _1489;
  float _1490;
  float _1491;
  float4 _1493;
  float _1494;
  float _1495;
  float _1496;
  float _1498;
  float _1500;
  float _1502;
  float _1504;
  float _1506;
  float _1508;
  float _1509;
  float _1527;
  float _1529;
  float _1531;
  float _1549;
  float _1551;
  float _1553;
  float _1571;
  float _1573;
  float _1575;
  uint _1621;
  int _1623;
  float2 _1632;
  float _1639;
  float _1640;
  float _1643;
  float _1644;
  float _1645;
  float _1646;
  int _1649;
  int _1650;
  uint _1651;
  uint _1652;
  float4 _1658;
  float4 _1660;
  float4 _1662;
  float4 _1664;
  half4 _1667;
  float _1675;
  float _1677;
  float _1691;
  float _1693;
  float _1703;
  float _1704;
  int _1733;
  float4 _1735;
  float _1736;
  float _1737;
  float _1738;
  float4 _1740;
  float _1741;
  float _1742;
  float _1743;
  float4 _1745;
  float _1746;
  float _1747;
  float _1748;
  float4 _1750;
  float _1751;
  float _1752;
  float _1753;
  float _1755;
  float _1757;
  float _1759;
  float _1761;
  float _1763;
  float _1765;
  float _1766;
  float _1784;
  float _1786;
  float _1788;
  float _1806;
  float _1808;
  float _1810;
  float _1828;
  float _1830;
  float _1832;
  uint _1878;
  int _1880;
  float2 _1889;
  float _1896;
  float _1897;
  float _1900;
  float _1901;
  float _1902;
  float _1903;
  int _1906;
  int _1907;
  uint _1908;
  uint _1909;
  float4 _1915;
  float4 _1917;
  float4 _1919;
  float4 _1921;
  half4 _1924;
  float _1932;
  float _1934;
  float _1948;
  float _1950;
  float _1960;
  float _1961;
  int _1990;
  float4 _1992;
  float _1993;
  float _1994;
  float _1995;
  float4 _1997;
  float _1998;
  float _1999;
  float _2000;
  float4 _2002;
  float _2003;
  float _2004;
  float _2005;
  float4 _2007;
  float _2008;
  float _2009;
  float _2010;
  float _2012;
  float _2014;
  float _2016;
  float _2018;
  float _2020;
  float _2022;
  float _2023;
  float _2041;
  float _2043;
  float _2045;
  float _2063;
  float _2065;
  float _2067;
  float _2085;
  float _2087;
  float _2089;
  uint _2135;
  int _2137;
  float2 _2146;
  float _2153;
  float _2154;
  float _2157;
  float _2158;
  float _2159;
  float _2160;
  int _2163;
  int _2164;
  uint _2165;
  uint _2166;
  float4 _2172;
  float4 _2174;
  float4 _2176;
  float4 _2178;
  half4 _2181;
  float _2189;
  float _2191;
  float _2205;
  float _2207;
  float _2217;
  float _2218;
  int _2247;
  float4 _2249;
  float _2250;
  float _2251;
  float _2252;
  float4 _2254;
  float _2255;
  float _2256;
  float _2257;
  float4 _2259;
  float _2260;
  float _2261;
  float _2262;
  float4 _2264;
  float _2265;
  float _2266;
  float _2267;
  float _2269;
  float _2271;
  float _2273;
  float _2275;
  float _2277;
  float _2279;
  float _2280;
  float _2298;
  float _2300;
  float _2302;
  float _2320;
  float _2322;
  float _2324;
  float _2342;
  float _2344;
  float _2346;
  uint _2392;
  int _2394;
  float2 _2403;
  float _2410;
  float _2411;
  float _2414;
  float _2415;
  float _2416;
  float _2417;
  int _2420;
  int _2421;
  uint _2422;
  uint _2423;
  float4 _2429;
  float4 _2431;
  float4 _2433;
  float4 _2435;
  half4 _2438;
  float _2446;
  float _2448;
  float _2462;
  float _2464;
  float _2474;
  float _2475;
  int _2504;
  float4 _2506;
  float _2507;
  float _2508;
  float _2509;
  float4 _2511;
  float _2512;
  float _2513;
  float _2514;
  float4 _2516;
  float _2517;
  float _2518;
  float _2519;
  float4 _2521;
  float _2522;
  float _2523;
  float _2524;
  float _2526;
  float _2528;
  float _2530;
  float _2532;
  float _2534;
  float _2536;
  float _2537;
  float _2555;
  float _2557;
  float _2559;
  float _2577;
  float _2579;
  float _2581;
  float _2599;
  float _2601;
  float _2603;
  uint _2649;
  int _2651;
  float2 _2660;
  float _2667;
  float _2668;
  float _2671;
  float _2672;
  float _2673;
  float _2674;
  int _2677;
  int _2678;
  uint _2679;
  uint _2680;
  float4 _2686;
  float4 _2688;
  float4 _2690;
  float4 _2692;
  half4 _2695;
  float _2703;
  float _2705;
  float _2719;
  float _2721;
  float _2731;
  float _2732;
  int _2761;
  float4 _2763;
  float _2764;
  float _2765;
  float _2766;
  float4 _2768;
  float _2769;
  float _2770;
  float _2771;
  float4 _2773;
  float _2774;
  float _2775;
  float _2776;
  float4 _2778;
  float _2779;
  float _2780;
  float _2781;
  float _2783;
  float _2785;
  float _2787;
  float _2789;
  float _2791;
  float _2793;
  float _2794;
  float _2812;
  float _2814;
  float _2816;
  float _2834;
  float _2836;
  float _2838;
  float _2856;
  float _2858;
  float _2860;
  uint _2906;
  int _2908;
  float2 _2917;
  float _2924;
  float _2925;
  float _2928;
  float _2929;
  float _2930;
  float _2931;
  int _2934;
  int _2935;
  uint _2936;
  uint _2937;
  float4 _2943;
  float4 _2945;
  float4 _2947;
  float4 _2949;
  half4 _2952;
  float _2960;
  float _2962;
  float _2976;
  float _2978;
  float _2988;
  float _2989;
  int _3018;
  float4 _3020;
  float _3021;
  float _3022;
  float _3023;
  float4 _3025;
  float _3026;
  float _3027;
  float _3028;
  float4 _3030;
  float _3031;
  float _3032;
  float _3033;
  float4 _3035;
  float _3036;
  float _3037;
  float _3038;
  float _3040;
  float _3042;
  float _3044;
  float _3046;
  float _3048;
  float _3050;
  float _3051;
  float _3069;
  float _3071;
  float _3073;
  float _3091;
  float _3093;
  float _3095;
  float _3113;
  float _3115;
  float _3117;
  uint _3163;
  int _3165;
  float2 _3174;
  float _3181;
  float _3182;
  float _3185;
  float _3186;
  float _3187;
  float _3188;
  int _3191;
  int _3192;
  uint _3193;
  uint _3194;
  float4 _3200;
  float4 _3202;
  float4 _3204;
  float4 _3206;
  half4 _3209;
  float _3217;
  float _3219;
  float _3233;
  float _3235;
  float _3245;
  float _3246;
  int _3275;
  float4 _3277;
  float _3278;
  float _3279;
  float _3280;
  float4 _3282;
  float _3283;
  float _3284;
  float _3285;
  float4 _3287;
  float _3288;
  float _3289;
  float _3290;
  float4 _3292;
  float _3293;
  float _3294;
  float _3295;
  float _3297;
  float _3299;
  float _3301;
  float _3303;
  float _3305;
  float _3307;
  float _3308;
  float _3326;
  float _3328;
  float _3330;
  float _3348;
  float _3350;
  float _3352;
  float _3370;
  float _3372;
  float _3374;
  uint _3420;
  int _3422;
  float2 _3431;
  float _3438;
  float _3439;
  float _3442;
  float _3443;
  float _3444;
  float _3445;
  int _3448;
  int _3449;
  uint _3450;
  uint _3451;
  float4 _3457;
  float4 _3459;
  float4 _3461;
  float4 _3463;
  half4 _3466;
  float _3474;
  float _3476;
  float _3490;
  float _3492;
  float _3502;
  float _3503;
  int _3532;
  float4 _3534;
  float _3535;
  float _3536;
  float _3537;
  float4 _3539;
  float _3540;
  float _3541;
  float _3542;
  float4 _3544;
  float _3545;
  float _3546;
  float _3547;
  float4 _3549;
  float _3550;
  float _3551;
  float _3552;
  float _3554;
  float _3556;
  float _3558;
  float _3560;
  float _3562;
  float _3564;
  float _3565;
  float _3583;
  float _3585;
  float _3587;
  float _3605;
  float _3607;
  float _3609;
  float _3627;
  float _3629;
  float _3631;
  uint _3677;
  int _3679;
  float2 _3688;
  float _3695;
  float _3696;
  float _3699;
  float _3700;
  float _3701;
  float _3702;
  int _3705;
  int _3706;
  uint _3707;
  uint _3708;
  float4 _3714;
  float4 _3716;
  float4 _3718;
  float4 _3720;
  half4 _3723;
  float _3731;
  float _3733;
  float _3747;
  float _3749;
  float _3759;
  float _3760;
  int _3789;
  float4 _3791;
  float _3792;
  float _3793;
  float _3794;
  float4 _3796;
  float _3797;
  float _3798;
  float _3799;
  float4 _3801;
  float _3802;
  float _3803;
  float _3804;
  float4 _3806;
  float _3807;
  float _3808;
  float _3809;
  float _3811;
  float _3813;
  float _3815;
  float _3817;
  float _3819;
  float _3821;
  float _3822;
  float _3840;
  float _3842;
  float _3844;
  float _3862;
  float _3864;
  float _3866;
  float _3884;
  float _3886;
  float _3888;
  uint _3934;
  int _3936;
  float2 _3945;
  float _3952;
  float _3953;
  float _3956;
  float _3957;
  float _3958;
  float _3959;
  int _3962;
  int _3963;
  uint _3964;
  uint _3965;
  float4 _3971;
  float4 _3973;
  float4 _3975;
  float4 _3977;
  half4 _3980;
  float _3988;
  float _3990;
  float _4004;
  float _4006;
  float _4016;
  float _4017;
  int _4046;
  float4 _4048;
  float _4049;
  float _4050;
  float _4051;
  float4 _4053;
  float _4054;
  float _4055;
  float _4056;
  float4 _4058;
  float _4059;
  float _4060;
  float _4061;
  float4 _4063;
  float _4064;
  float _4065;
  float _4066;
  float _4068;
  float _4070;
  float _4072;
  float _4074;
  float _4076;
  float _4078;
  float _4079;
  float _4097;
  float _4099;
  float _4101;
  float _4119;
  float _4121;
  float _4123;
  float _4141;
  float _4143;
  float _4145;
  uint _4191;
  int _4193;
  float2 _4202;
  float _4209;
  float _4210;
  float _4213;
  float _4214;
  float _4215;
  float _4216;
  int _4219;
  int _4220;
  uint _4221;
  uint _4222;
  float4 _4228;
  float4 _4230;
  float4 _4232;
  float4 _4234;
  half4 _4237;
  float _4245;
  float _4247;
  float _4261;
  float _4263;
  float _4273;
  float _4274;
  int _4303;
  float4 _4305;
  float _4306;
  float _4307;
  float _4308;
  float4 _4310;
  float _4311;
  float _4312;
  float _4313;
  float4 _4315;
  float _4316;
  float _4317;
  float _4318;
  float4 _4320;
  float _4321;
  float _4322;
  float _4323;
  float _4325;
  float _4327;
  float _4329;
  float _4331;
  float _4333;
  float _4335;
  float _4336;
  float _4354;
  float _4356;
  float _4358;
  float _4376;
  float _4378;
  float _4380;
  float _4398;
  float _4400;
  float _4402;
  uint _4448;
  int _4450;
  float2 _4459;
  float _4466;
  float _4467;
  float _4470;
  float _4471;
  float _4472;
  float _4473;
  int _4476;
  int _4477;
  uint _4478;
  uint _4479;
  float4 _4485;
  float4 _4487;
  float4 _4489;
  float4 _4491;
  half4 _4494;
  float _4502;
  float _4504;
  float _4518;
  float _4520;
  float _4530;
  float _4531;
  int _4560;
  float4 _4562;
  float _4563;
  float _4564;
  float _4565;
  float4 _4567;
  float _4568;
  float _4569;
  float _4570;
  float4 _4572;
  float _4573;
  float _4574;
  float _4575;
  float4 _4577;
  float _4578;
  float _4579;
  float _4580;
  float _4582;
  float _4584;
  float _4586;
  float _4588;
  float _4590;
  float _4592;
  float _4593;
  float _4611;
  float _4613;
  float _4615;
  float _4633;
  float _4635;
  float _4637;
  float _4655;
  float _4657;
  float _4659;
  uint _4705;
  int _4707;
  float2 _4716;
  float _4723;
  float _4724;
  float _4727;
  float _4728;
  float _4729;
  float _4730;
  int _4733;
  int _4734;
  uint _4735;
  uint _4736;
  float4 _4742;
  float4 _4744;
  float4 _4746;
  float4 _4748;
  half4 _4751;
  float _4759;
  float _4761;
  float _4775;
  float _4777;
  float _4787;
  float _4788;
  int _4817;
  float4 _4819;
  float _4820;
  float _4821;
  float _4822;
  float4 _4824;
  float _4825;
  float _4826;
  float _4827;
  float4 _4829;
  float _4830;
  float _4831;
  float _4832;
  float4 _4834;
  float _4835;
  float _4836;
  float _4837;
  float _4839;
  float _4841;
  float _4843;
  float _4845;
  float _4847;
  float _4849;
  float _4850;
  float _4868;
  float _4870;
  float _4872;
  float _4890;
  float _4892;
  float _4894;
  float _4912;
  float _4914;
  float _4916;
  float _4962;
  float _4972;
  half _4976;
  half _4977;
  half _4978;
  float _4981;
  float _4982;
  float _4983;
  float _4984;
  float _5008;
  float _5009;
  float _5010;
  float _5011;
  float _5012;
  float _5013;
  float _5014;
  uint _5015;
  uint _5016;
  int _5018;
  float2 _5027;
  float _5030;
  float _5032;
  float _5036;
  float _5037;
  float _5038;
  float _5045;
  uint _5052;
  int _5054;
  float2 _5063;
  float _5070;
  float _5071;
  uint _5083;
  int _5085;
  float2 _5094;
  float _5101;
  float _5102;
  uint _5114;
  int _5116;
  float2 _5125;
  float _5132;
  float _5133;
  float _5144;
  float _5145;
  bool _5156;
  float _5158;
  float _5162;
  float _5174;
  float _5177;
  int _5187;
  bool _5188;
  bool _5189;
  bool _5190;
  float _5191;
  float _5194;
  float _5198;
  float _5201;
  float _5202;
  float _5204;
  float _5205;
  int _5210;
  int _5214;
  uint _5220;
  int _5225;
  int _5230;
  float _5231;
  float _5242;
  float _5243;
  float _5248;
  float _5263;
  float _5264;
  float _5268;
  float _5271;
  float _5274;
  float _5275;
  float _5277;
  float _5280;
  float _5281;
  float _5282;
  float _5283;
  float _5292;
  float _5296;
  float _5300;
  int _5301;
  float _5313;
  float _5335;
  bool _5336;
  float _5340;
  uint _5360;
  uint _5368;
  uint _5376;
  uint _5384;
  uint _5392;
  uint _5400;
  uint _5408;
  uint _5416;
  uint _5424;
  uint _5432;
  uint _5440;
  uint _5448;
  uint _5456;
  uint _5464;
  uint _5472;
  uint _5480;
  float _5515;
  float _5523;
  float _5524;
  float _5525;
  float _5527;
  float _5529;
  float _5531;
  float _5533;
  float _5537;
  float _5540;
  float _5546;
  float _5548;
  float _5549;
  float _5550;
  float _5551;
  float _5553;
  float _5554;
  float _5555;
  float _5556;
  float _5558;
  float _5559;
  float _5560;
  float _5561;
  float _5563;
  float _5564;
  float _5565;
  float _5566;
  float _5578;
  float _5582;
  float _5586;
  float _5587;
  float _5588;
  float _5604;
  float _5605;
  float _5606;
  float _5607;
  float _5611;
  float _5612;
  float _5615;
  float _5626;
  float _5627;
  float _5633;
  float _5634;
  float _5646;
  float _5647;
  float _5649;
  float _5651;
  float _5652;
  float _5659;
  float _5666;
  uint _5685;
  int _5687;
  float _5690;
  int _5691;
  bool _5692;
  float _5693;
  float _5695;
  float _5697;
  float _5700;
  bool _5704;
  int _5705;
  float _5777;
  float _5780;
  int _5825;
  bool _5845;
  float _5859;
  float _5860;
  float _5876;
  bool _5893;
  float _5929;
  int _5930;
  uint4 _5956;
  float _5962;
  float _5965;
  float _5969;
  float _5970;
  float _5971;
  float _5972;
  float _6009;
  int __loop_jump_target = -1;
  int _19[4];
  float _27[2];
  float _28[2];
  float _29[2];
  _33 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _34 = _33.x;
  _35 = _33.y;
  _36 = _33.z;
  _37 = _33.w;
  _19[0] = _34;
  _19[1] = _35;
  _19[2] = _36;
  _19[3] = _37;
  _43 = _19[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _47 = select((((int)(SV_GroupID.x) & 16) == 0), _43, ((uint)((uint)(_43)) >> 16));
  _59 = (uint)((uint)((int)((int)(((int)((uint)((uint)(_47)) << 2)) & 1020) | (int)((int)(SV_GroupID.x) & 3)) << 3)) + (uint)(SV_GroupThreadID.x);
  _60 = (uint)((uint)((int)((int)(((uint)((uint)(_47)) >> 6) & 1020) | (int)(((uint)(SV_GroupID.x) >> 2) & 3)) << 3)) + (uint)(SV_GroupThreadID.y);
  _61 = (float)((uint)((uint)(_59)));
  _62 = (float)((uint)((uint)(_60)));
  _66 = _bufferSizeAndInvSize.z;
  _67 = _bufferSizeAndInvSize.w;
  _70 = ((_66 * 2.0f) * (_61 + 0.5f)) + -1.0f;
  _73 = 1.0f - ((_67 * 2.0f) * (_62 + 0.5f));
  _75 = __3__36__0__0__g_depthStencil.Load(int3(_59, _60, 0));  // [sem: _3__36__0__0__g_depthStencil_load]
  _77 = (uint)((uint)(_75.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _80 = ((float)((uint)((uint)(_75.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _81 = _77 & 127;
  // RenoDX: >>> [Patch: ConnectedPatchEnvelope] [Version: 1.16.00]
  // Description: Per-pixel connected-patch relief state. Evaluated lazily at most once, and only
  // if the far march produces a suppression candidate, so pixels without one pay nothing.
  bool _rndxCpeReady = false;
  bool _rndxCpeEst = false;
  float _rndxCpeE = 0.0f;
  // RenoDX: <<< [Patch: ConnectedPatchEnvelope]
  _83 = __3__36__0__0__g_sceneNormal.Load(int3(_59, _60, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
  _99 = min(1.0f, ((((float)((uint)((uint)(_83.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _100 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_83.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _101 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_83.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _103 = rsqrt(dot(float3(_99, _100, _101), float3(_99, _100, _101)));  // [sem: invLength]
  _104 = _103 * _99;
  _105 = _103 * _100;
  _106 = _103 * _101;
  _108 = (_80 == 1.0f);
  if (or((_80 < 1e-07f), _108)) {
    _111 = select(_108, 0.0f, 1.0f);
    _6026 = _111;
    _6027 = _111;
    _6028 = _111;
    _6029 = _111;  // [sem: expr_sat]
  } else {
    _114 = _nearFarProj.x;
    _115 = max(1e-07f, _80);
    _116 = _114 / _115;
    _118 = _invViewProjRelative[0].x;
    _119 = _invViewProjRelative[1].x;
    _120 = _invViewProjRelative[2].x;
    _121 = _invViewProjRelative[3].x;
    _123 = _invViewProjRelative[0].y;
    _124 = _invViewProjRelative[1].y;
    _125 = _invViewProjRelative[2].y;
    _126 = _invViewProjRelative[3].y;
    _128 = _invViewProjRelative[0].z;
    _129 = _invViewProjRelative[1].z;
    _130 = _invViewProjRelative[2].z;
    _131 = _invViewProjRelative[3].z;
    _133 = _invViewProjRelative[0].w;
    _134 = _invViewProjRelative[1].w;
    _135 = _invViewProjRelative[2].w;
    _136 = _invViewProjRelative[3].w;
    _152 = mad(_131, _115, mad(_126, _73, (_121 * _70))) + _136;
    _153 = (mad(_128, _115, mad(_123, _73, (_118 * _70))) + _133) / _152;
    _154 = (mad(_129, _115, mad(_124, _73, (_119 * _70))) + _134) / _152;
    _155 = (mad(_130, _115, mad(_125, _73, (_120 * _70))) + _135) / _152;
    _157 = rsqrt(dot(float3(_153, _154, _155), float3(_153, _154, _155)));  // [sem: invLength]
    _27[0] = 0.0f;
    _28[0] = 0.0f;
    _29[0] = 0.0f;
    _27[1] = 0.0f;
    _28[1] = 0.0f;
    _29[1] = 0.0f;
    _168 = _frameNumber.x;
    _170 = (int)(_81) + (int)(-51);
    _171 = ((uint)_170 < (uint)17);
    _173 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x;
    _174 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x;
    _175 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x;
    _177 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y;
    _178 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y;
    _179 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y;
    _181 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z;
    _182 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z;
    _183 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z;
    _185 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w;
    _186 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w;
    _187 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w;
    _191 = mad(_181, _155, mad(_177, _154, (_173 * _153))) + _185;
    _195 = mad(_182, _155, mad(_178, _154, (_174 * _153))) + _186;
    _199 = mad(_183, _155, mad(_179, _154, (_175 * _153))) + _187;
    if (saturate(_191) == _191) {
      if (and((_199 >= 0.0001f), and((_199 <= 1.0f), (saturate(_195) == _195)))) {
        _210 = (float)((uint)((uint)(_168)));
        _221 = (frac(((_210 * 92.0f) + _61) * 0.0078125f) * 128.0f) + -64.34062f;
        _222 = (frac(((_210 * 71.0f) + _62) * 0.0078125f) * 128.0f) + -72.46562f;
        _227 = frac(dot(float3((_221 * _221), (_222 * _222), (_222 * _221)), float3(20.390625f, 60.703125f, 2.4281209f)));
        _232 = _bufferSizeAndInvSize.x;
        _243 = (uint)((uint)((((int)((uint)((uint)((uint)(_168)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_168)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_168)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_62 * _232) + _61));
        _251 = (uint)((uint)((((int)((uint)((uint)((uint)(_243)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_243)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_243)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_168));
        _259 = (uint)((uint)((((int)((uint)((uint)((uint)(_251)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_251)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_251)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_243));
        _267 = (uint)((uint)((((int)((uint)((uint)((uint)(_259)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_259)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_259)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_251));
        _275 = (uint)((uint)((((int)((uint)((uint)((uint)(_267)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_267)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_267)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_259));
        _283 = (uint)((uint)((((int)((uint)((uint)((uint)(_275)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_275)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_275)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_267));
        _291 = (uint)((uint)((((int)((uint)((uint)((uint)(_283)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_283)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_283)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_275));
        _299 = (uint)((uint)((((int)((uint)((uint)((uint)(_291)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_291)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_291)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_283));
        _307 = (uint)((uint)((((int)((uint)((uint)((uint)(_299)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_299)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_299)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_291));
        _315 = (uint)((uint)((((int)((uint)((uint)((uint)(_307)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_307)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_307)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_299));
        _323 = (uint)((uint)((((int)((uint)((uint)((uint)(_315)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_315)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_315)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_307));
        _331 = (uint)((uint)((((int)((uint)((uint)((uint)(_323)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_323)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_323)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_315));
        _339 = (uint)((uint)((((int)((uint)((uint)((uint)(_331)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_331)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_331)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_323));
        _347 = (uint)((uint)((((int)((uint)((uint)((uint)(_339)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_339)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_339)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_331));
        _355 = (uint)((uint)((((int)((uint)((uint)((uint)(_347)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_347)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_347)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_339));
        _363 = (uint)((uint)((((int)((uint)((uint)((uint)(_355)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_355)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_355)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_347));
        if ((_355 & 16777215) == 0) {
          _376 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_363)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_363)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_363)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_355))));
        } else {
          _376 = _355;
        }
        _381 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_376)) * (uint)(48271))) & 16777215)))) * 3.8146377e-06f);
        _388 = frac((((float)((uint)((uint)(_381)))) * 0.015625f) + (((float)((uint)((uint)(((int)((uint)(_227 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f));
        _394 = (_388 * 2.0f) + -1.0f;
        _395 = (((float)((uint)((uint)(reversebits(_381) ^ ((int)((uint)(_227 * 2.8747837e+08f))))))) * 4.656613e-10f) + -1.0f;
        _397 = rsqrt(dot(float2(_394, _395), float2(_394, _395)));  // [sem: invLength]
        _400 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[0].x;
        _401 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[0].y;
        _404 = ((_388 * 0.0009765625f) + -0.00048828125f) * _397;
        _406 = (_395 * _397) * 0.00048828125f;
        _408 = (_404 * _400) + _191;
        _409 = (_406 * _401) + _195;
        _414 = frac((_408 * 1024.0f) + -0.5f);
        _418 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_408, _409));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _423 = _199 + -0.005f;
        _428 = select((_418.w > _423), 1.0f, 0.0f);
        _430 = select((_418.x > _423), 1.0f, 0.0f);
        _437 = ((select((_418.z > _423), 1.0f, 0.0f) - _428) * _414) + _428;
        _443 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[1].x;
        _444 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[1].y;
        _447 = (_443 * _404) + _191;
        _448 = (_444 * _406) + _195;
        _453 = frac((_447 * 1024.0f) + -0.5f);
        _455 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_447, _448));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _464 = select((_455.w > _423), 1.0f, 0.0f);
        _466 = select((_455.x > _423), 1.0f, 0.0f);
        _473 = ((select((_455.z > _423), 1.0f, 0.0f) - _464) * _453) + _464;
        _480 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[2].x;
        _481 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[2].y;
        _484 = (_480 * _404) + _191;
        _485 = (_481 * _406) + _195;
        _490 = frac((_484 * 1024.0f) + -0.5f);
        _492 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_484, _485));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _501 = select((_492.w > _423), 1.0f, 0.0f);
        _503 = select((_492.x > _423), 1.0f, 0.0f);
        _510 = ((select((_492.z > _423), 1.0f, 0.0f) - _501) * _490) + _501;
        _517 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[3].x;
        _518 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[3].y;
        _521 = (_517 * _404) + _191;
        _522 = (_518 * _406) + _195;
        _527 = frac((_521 * 1024.0f) + -0.5f);
        _529 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_521, _522));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _538 = select((_529.w > _423), 1.0f, 0.0f);
        _540 = select((_529.x > _423), 1.0f, 0.0f);
        _547 = ((select((_529.z > _423), 1.0f, 0.0f) - _538) * _527) + _538;
        _555 = ((((saturate((((((select((_455.y > _423), 1.0f, 0.0f) - _466) * _453) + _466) - _473) * frac((_448 * 1024.0f) + -0.5f)) + _473) + saturate((((((select((_418.y > _423), 1.0f, 0.0f) - _430) * _414) + _430) - _437) * frac((_409 * 1024.0f) + -0.5f)) + _437)) + saturate((((((select((_492.y > _423), 1.0f, 0.0f) - _503) * _490) + _503) - _510) * frac((_485 * 1024.0f) + -0.5f)) + _510)) + saturate((((((select((_529.y > _423), 1.0f, 0.0f) - _540) * _527) + _540) - _547) * frac((_522 * 1024.0f) + -0.5f)) + _547)) * 0.25f);
      } else {
        _555 = 1.0f;
      }
    } else {
      _555 = 1.0f;
    }
    _558 = min(max((_116 * 0.002f), 0.005f), 0.5f);
    _559 = ((uint)_170 > (uint)16);
    if (_559) {
      _568 = ((_558 * _104) + _153);
      _569 = ((_558 * _105) + _154);
      _570 = ((_558 * _106) + _155);
    } else {
      _568 = _153;
      _569 = _154;
      _570 = _155;
    }
    _572 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
    _578 = sqrt(((_154 * _154) + (_153 * _153)) + (_155 * _155));
    _580 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x;
    _581 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x;
    _582 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x;
    _584 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y;
    _585 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y;
    _586 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y;
    _588 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z;
    _589 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z;
    _590 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z;
    _592 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w;
    _593 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w;
    _594 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w;
    _598 = mad(_588, _570, mad(_584, _569, (_580 * _568))) + _592;
    _602 = mad(_589, _570, mad(_585, _569, (_581 * _568))) + _593;
    _606 = mad(_590, _570, mad(_586, _569, (_582 * _568))) + _594;
    _607 = 4.0f / _572;
    _608 = 1.0f - _607;
    if (!or(or((!(_598 <= _608)), (!(_598 >= _607))), (!(_602 <= _608)))) {
      if (and((_578 < 128.0f), and((_606 >= -1.0f), and((_606 <= 1.0f), (_602 >= _607))))) {
        _633 = max(0.0f, ((abs((_598 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _634 = max(0.0f, ((abs((_602 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _27[1] = _598;
        _28[1] = _602;
        _29[1] = _606;
        _640 = _terrainNormalParams.y;
        _644 = select((_640 > 0.0f), 2e-05f, 8e-05f);
        _645 = 1;
        _646 = sqrt((_634 * _634) + (_633 * _633));
      } else {
        _644 = 0.0f;
        _645 = 0;
        _646 = 0.0f;
      }
    } else {
      _644 = 0.0f;
      _645 = 0;
      _646 = 0.0f;
    }
    _648 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x;
    _649 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x;
    _650 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x;
    _652 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y;
    _653 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y;
    _654 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y;
    _656 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z;
    _657 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z;
    _658 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z;
    _660 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w;
    _661 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w;
    _662 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w;
    _666 = mad(_656, _570, mad(_652, _569, (_648 * _568))) + _660;
    _670 = mad(_657, _570, mad(_653, _569, (_649 * _568))) + _661;
    _674 = mad(_658, _570, mad(_654, _569, (_650 * _568))) + _662;
    if (!or(or((!(_666 >= _607)), (!(_666 <= _608))), (!(_670 <= _608)))) {
      if (and((_578 < 128.0f), and((_674 >= -1.0f), and((_670 >= _607), (_674 <= 1.0f))))) {
        _699 = max(0.0f, ((abs((_666 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _700 = max(0.0f, ((abs((_670 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _27[0] = _666;
        _28[0] = _670;
        _29[0] = _674;
        _706 = _terrainNormalParams.y;
        _710 = select((_706 > 0.0f), 5e-06f, 2e-05f);
        _711 = 1;
        _712 = 0;
        _713 = sqrt((_700 * _700) + (_699 * _699));
      } else {
        _710 = _644;
        _711 = _645;
        _712 = _645;
        _713 = _646;
      }
    } else {
      _710 = _644;
      _711 = _645;
      _712 = _645;
      _713 = _646;
    }
    _714 = (_711 == 0);
    [branch]
    if (_714) {
      _717 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
      _719 = _viewPos.x;
      _720 = _viewPos.y;
      _721 = _viewPos.z;
      _722 = _719 + _568;
      _723 = _720 + _569;
      _724 = _721 + _570;
      _726 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x;
      _727 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y;
      _728 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z;
      _729 = _722 - _726;
      _730 = _723 - _727;
      _731 = _724 - _728;
      _733 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x;
      _734 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x;
      _735 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x;
      _737 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y;
      _738 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y;
      _739 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y;
      _741 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z;
      _742 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z;
      _743 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z;
      _745 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w;
      _746 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w;
      _747 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w;
      _751 = mad(_741, _731, mad(_737, _730, (_733 * _729))) + _745;
      _755 = mad(_742, _731, mad(_738, _730, (_734 * _729))) + _746;
      _759 = mad(_743, _731, mad(_739, _730, (_735 * _729))) + _747;
      _760 = 2.0f / _717;
      _761 = 1.0f - _760;
      if (!or(or((!(_751 <= _761)), (!(_751 >= _760))), (!(_755 <= _761)))) {
        if (and((_759 >= 0.0001f), and((_759 <= 1.0f), (_755 >= _760)))) {
          _27[1] = _751;
          _28[1] = _755;
          _29[1] = _759;
          _775 = 0.0002f;
          _776 = 1;
          _777 = 1;
        } else {
          _775 = _710;
          _776 = 0;
          _777 = _712;
        }
      } else {
        _775 = _710;
        _776 = 0;
        _777 = _712;
      }
      _779 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x;
      _780 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y;
      _781 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z;
      _782 = _722 - _779;
      _783 = _723 - _780;
      _784 = _724 - _781;
      _786 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x;
      _787 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x;
      _788 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x;
      _790 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y;
      _791 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y;
      _792 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y;
      _794 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z;
      _795 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z;
      _796 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z;
      _798 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w;
      _799 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w;
      _800 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w;
      _804 = mad(_794, _784, mad(_790, _783, (_786 * _782))) + _798;
      _808 = mad(_795, _784, mad(_791, _783, (_787 * _782))) + _799;
      _812 = mad(_796, _784, mad(_792, _783, (_788 * _782))) + _800;
      if (!or(or((!(_804 >= _760)), (!(_804 <= _761))), (!(_808 <= _761)))) {
        if (and((_812 >= 0.0001f), and((_808 >= _760), (_812 <= 1.0f)))) {
          _27[0] = _804;
          _28[0] = _808;
          _29[0] = _812;
          _826 = 0.0002f;
          _827 = 1;
          _828 = 0;
        } else {
          _826 = _775;
          _827 = _776;
          _828 = _777;
        }
      } else {
        _826 = _775;
        _827 = _776;
        _828 = _777;
      }
    } else {
      _826 = _710;
      _827 = 1;
      _828 = _712;
    }
    _829 = _bufferSizeAndInvSize.x;
    _830 = _bufferSizeAndInvSize.y;
    [branch]
    if (_714) {
      _5008 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
      _5009 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
      _5010 = _27[min((uint)(_828), 1u)];
      _5011 = _28[min((uint)(_828), 1u)];
      _5012 = _29[min((uint)(_828), 1u)];
      _5013 = _5008 * 2.0f;
      _5014 = _5009 * 2.0f;
      _5015 = (uint)((uint)(_168)) << 2;
      _5016 = (uint)((uint)(_5015)) + (uint)(51);
      _5018 = (uint)((uint)(_5016)) >> 5;
      _5027 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_5018)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_5018)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_5016 & 31), 0));
      _5030 = _5008 * 4.0f;
      _5032 = _5009 * 4.0f;
      _5036 = ((_5027.x * _5030) - _5013) + _5010;
      _5037 = ((_5027.y * _5032) - _5014) + _5011;
      _5038 = (float)((uint)((uint)(_828)));
      _5045 = _5012 - _826;
      _5052 = (uint)((uint)((int)(_5015) | (int)(1))) + (uint)(51);
      _5054 = (uint)((uint)(_5052)) >> 5;
      _5063 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_5054)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_5054)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_5052 & 28), 0));
      _5070 = ((_5063.x * _5030) - _5013) + _5010;
      _5071 = ((_5063.y * _5032) - _5014) + _5011;
      _5083 = (uint)((uint)((int)(_5015) | (int)(2))) + (uint)(51);
      _5085 = (uint)((uint)(_5083)) >> 5;
      _5094 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_5085)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_5085)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_5083 & 29), 0));
      _5101 = ((_5094.x * _5030) - _5013) + _5010;
      _5102 = ((_5094.y * _5032) - _5014) + _5011;
      _5114 = (uint)((uint)((int)(_5015) | (int)(3))) + (uint)(51);
      _5116 = (uint)((uint)(_5114)) >> 5;
      _5125 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_5116)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_5116)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_5114 & 30), 0));
      _5132 = ((_5125.x * _5030) - _5013) + _5010;
      _5133 = ((_5125.y * _5032) - _5014) + _5011;
      // RenoDX: >>> [Patch: PcssSoftShadows] [Version: 2.04.08]
      // Description: Contact-hardening penumbra (PCSS) for the static-cascade PCF. The native path
      //              filters with a fixed 2-texel kernel, so every static-cascade shadow edge has one
      //              softness. On, a golden-angle blocker search estimates the receiver-blocker gap
      //              along the light - cascade depth is orthographic, so a stored-depth delta
      //              converts to meters through the z column of the slice's bound inverse matrix -
      //              and the sun's angular diameter (0.533 deg, tan(theta/2) = 0.004651) casts that
      //              gap into a penumbra radius through the same slice's bound texture transform, so
      //              the width is continuous across cascade boundaries by construction. Every tap's
      //              comparison depth is lifted toward the light along the sun cone through the
      //              receiver (same angle; capped at a quarter of the estimated gap in the filter),
      //              which is what lets wide kernels avoid both acne and peter-panning with no bias
      //              table; the search's cone lift also keeps occluders outside the sun cone from
      //              entering the average. The kernel is floored at the native 2-texel radius so
      //              shadows only ever soften outward, occluders farther than 64 m along the light
      //              contribute no penumbra, the rotation seeds from the stabilised sampling phase
      //              (spatial-only while the flicker fix pins the phase), and the 4-tap
      //              blocker-delta export beside this site keeps its native taps untouched. Off
      //              search that finds no blocker leaves the native average exactly in place, and the
      //              kernel may also narrow toward one texel where the geometry is genuinely a
      //              contact, which is the hardening half of the effect. Off keeps the site
      //              bit-identical to vanilla.
      if (MICRO_SHADOW_LAB_SOFT != 0.f) {
        const float _pcssTanHalf = 0.004651f;
        uint _pcssSlice = min((uint)(_828), 1u);
        float _pcssUvPerMeterU = length((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[_pcssSlice][0]).xyz);
        float _pcssUvPerMeterV = length((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[_pcssSlice][1]).xyz);
        float _pcssMetersPerCode = length(float3(
            (__3__35__0__0__ShadowConstantBuffer_view._invShadowViewProj[_pcssSlice][0]).z,
            (__3__35__0__0__ShadowConstantBuffer_view._invShadowViewProj[_pcssSlice][1]).z,
            (__3__35__0__0__ShadowConstantBuffer_view._invShadowViewProj[_pcssSlice][2]).z));
        float _pcssDistToLightM = _5012 * _pcssMetersPerCode;
        float _pcssSearchRm = _pcssTanHalf * min(_pcssDistToLightM, 64.0f);
        float _pcssMaxGapCode = min(_pcssDistToLightM, 64.0f) / max(_pcssMetersPerCode, 1e-12f);
        // Taps stay inside the slice's valid region; the native 2-texel radius floor is applied
        // after the border cap so the kernel never drops below vanilla's own excursion.
        float _pcssBorderU = max(0.0f, min(_5010, 1.0f - _5010) - _5013);
        float _pcssBorderV = max(0.0f, min(_5011, 1.0f - _5011) - _5014);
        float _pcssSearchRu = max(min(_pcssSearchRm * _pcssUvPerMeterU, _pcssBorderU), _5013);
        float _pcssSearchRv = max(min(_pcssSearchRm * _pcssUvPerMeterV, _pcssBorderV), _5014);
        float _pcssRot = 6.2831853f * frac(frac(52.9829189f * frac((0.06711056f * ((float)(_61))) + (0.00583715f * ((float)(_62))))) + (((float)((uint)(_frameNumber.x) & 63u)) * 0.3819660f));
        float _pcssBlockerSum = 0.0f;
        float _pcssBlockerCount = 0.0f;
        [unroll]
        for (int _pcssK = 0; _pcssK < 24; _pcssK++) {
          float _pcssFrac = ((float)(_pcssK)) * 0.041666668f;
          float _pcssAng = _pcssRot + (((float)(_pcssK)) * 2.3999632f);
          float _pcssTapU = _5010 + (cos(_pcssAng) * (_pcssSearchRu * _pcssFrac));
          float _pcssTapV = _5011 + (sin(_pcssAng) * (_pcssSearchRv * _pcssFrac));
          float _pcssLift = min((((_pcssSearchRu * _pcssFrac) / max(_pcssUvPerMeterU, 1e-12f)) / _pcssTanHalf) / max(_pcssMetersPerCode, 1e-12f), _pcssMaxGapCode);
          float _pcssDepth = (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_pcssTapU, _pcssTapV, _5038), 0.0f))).x);
          if (_pcssDepth < (_5045 - _pcssLift)) {
            _pcssBlockerSum += _pcssDepth;
            _pcssBlockerCount += 1.0f;
          }
        }
        if (_pcssBlockerCount <= 0.0f) {
          _5144 = (((saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_5070, _5071, _5038), _5045)).x)) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_5036, _5037, _5038), _5045)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_5101, _5102, _5038), _5045)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_5132, _5133, _5038), _5045)).x))) * 0.25f;
        } else {
          float _pcssGapCode = max(0.0f, _5045 - (_pcssBlockerSum / _pcssBlockerCount));
          float _pcssFilterRm = _pcssTanHalf * min(_pcssGapCode * _pcssMetersPerCode, 64.0f);
          float _pcssFilterRu = max(min(min(_pcssFilterRm * _pcssUvPerMeterU, _pcssSearchRu), _pcssBorderU), _5013 * 0.5f);
          float _pcssFilterRv = max(min(min(_pcssFilterRm * _pcssUvPerMeterV, _pcssSearchRv), _pcssBorderV), _5014 * 0.5f);
          float _pcssLiftCap = 0.25f * _pcssGapCode;
          float _pcssVisSum = 0.0f;
          [unroll]
          for (int _pcssJ = 0; _pcssJ < 16; _pcssJ++) {
            float _pcssFr = sqrt((((float)(_pcssJ)) + 0.5f) * 0.0625f);
            float _pcssAn = _pcssRot + (((float)(_pcssJ)) * 2.3999632f);
            float _pcssU = _5010 + (cos(_pcssAn) * (_pcssFilterRu * _pcssFr));
            float _pcssV = _5011 + (sin(_pcssAn) * (_pcssFilterRv * _pcssFr));
            float _pcssTapLift = min((((_pcssFilterRu * _pcssFr) / max(_pcssUvPerMeterU, 1e-12f)) / _pcssTanHalf) / max(_pcssMetersPerCode, 1e-12f), _pcssLiftCap);
            _pcssVisSum += saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_pcssU, _pcssV, _5038), (_5045 - _pcssTapLift))).x));
          }
          _5144 = _pcssVisSum * 0.0625f;
        }
      } else {
        _5144 = (((saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_5070, _5071, _5038), _5045)).x)) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_5036, _5037, _5038), _5045)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_5101, _5102, _5038), _5045)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_5132, _5133, _5038), _5045)).x))) * 0.25f;
      }
      // RenoDX: <<< [Patch: PcssSoftShadows]
      _5145 = (((max(0.0f, (_5012 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_5070, _5071, _5038), 0.0f))).x))) + max(0.0f, (_5012 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_5036, _5037, _5038), 0.0f))).x)))) + max(0.0f, (_5012 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_5101, _5102, _5038), 0.0f))).x)))) + max(0.0f, (_5012 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_5132, _5133, _5038), 0.0f))).x)))) * 0.25f;
      _5151 = saturate(_5144 * _5144);  // [sem: expr_sat]
      // RenoDX: >>> [Patch: FarRayTracedShadowLab]
      // Description: Past the per-frame shadow maps the game uses its cached shadow maps alone: coarse,
      //              and without anything that moves. The ray traced sun shadow is combined in here as the near
      //              branch combines it with its own maps. The game's ray generation shader leaves this term
      //              lit past the per-frame cascades; with the row on, the add-on replaces that shader at launch
      //              so it traces every pixel, and the term then holds shadows as far as the ray tracing world
      //              reaches (about 200 units, measured).
      if (MICRO_SHADOW_LAB_FAR_RT != 0.f) {
        _5151 = min(_5151, (__3__36__0__0__g_raytracedShadow.Load(int3(_59, _60, 0))).x);
      }
      // RenoDX: <<< [Patch: FarRayTracedShadowLab]
      _5152 = saturate(_5145 * _5145);  // [sem: expr_sat]
      _5153 = 1.0h;
      _5154 = 1.0h;
      _5155 = 1.0h;
    } else {
      _836 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
      _837 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.z;
      _838 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.w;
      _839 = _27[min((uint)(_828), 1u)];
      _840 = _28[min((uint)(_828), 1u)];
      _841 = _29[min((uint)(_828), 1u)];
      _843 = select((_828 == 0), 2.5f, 1.0f);
      _846 = select(_171, (_843 * 0.75f), _843) * 0.66f;
      _847 = _846 * _837;
      _848 = _846 * _838;
      _849 = (uint)((uint)(_168)) << 4;
      _850 = (uint)((uint)(_849)) + (uint)(51);
      _852 = (uint)((uint)(_850)) >> 5;
      _861 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_852)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_852)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_850 & 19), 0));
      _864 = _847 * 2.0f;
      _866 = _848 * 2.0f;
      _871 = _shadowAOParams.y;
      _873 = min(100.0f, _871) * 0.85f;
      // RenoDX: >>> [Patch: ShadowMapStart] [Version: 2.05.01]
      // Description: Where the per-frame shadow maps take over from ray tracing. The game leaves every caster inside
      //              a box of this size to ray tracing alone, so bodies that are not ray traced cast nothing there.
      //              Past the row's distance from the camera (_116 is the pixel's view depth) the box closes to
      //              nothing and every caster in the maps counts; at Vanilla the game's own value is kept.
      if (SHADOW_MAP_START_STEP != 0.f) {
        _873 = lerp(_873, -12.0f, SHADOW_MAP_HAND_OVER(_116));
      }
      // RenoDX: <<< [Patch: ShadowMapStart]
      _874 = ((_861.x * _864) - _847) + _839;
      _875 = ((_861.y * _866) - _848) + _840;
      _878 = (_874 * _836) + -0.5f;
      _879 = (_875 * _572) + -0.5f;
      _880 = frac(_878);
      _881 = frac(_879);
      _884 = (int)(floor(_878));
      _885 = (int)(floor(_879));
      _886 = (uint)(_836);
      _887 = (uint)(_572);
      _888 = (uint)((uint)(_884)) + (uint)(1);
      _889 = (uint)((uint)(_885)) + (uint)(1);
      if (!or(((uint)_884 > (uint)_886), ((uint)_885 > (uint)_887))) {
        _895 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_884, _885, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _897 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_888, _885, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _899 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_884, _889, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _901 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_888, _889, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _904 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_884, _885, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _912 = max(0.0f, (_841 - _895.x));
        _914 = max(0.0f, (_841 - _899.x));
        _928 = saturate(exp2((_895.x - _841) * 432808.5f));  // [sem: expr_sat]
        _930 = saturate(exp2((_899.x - _841) * 432808.5f));  // [sem: expr_sat]
        _940 = ((saturate(exp2((_897.x - _841) * 432808.5f)) - _928) * _880) + _928;
        _941 = ((max(0.0f, (_841 - _897.x)) - _912) * _880) + _912;
        _970 = (int)(_828) << 2;
        _972 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_970) + (int)(58)))];
        _973 = _972.x;
        _974 = _972.y;
        _975 = _972.z;
        _977 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_970) + (int)(59)))];
        _978 = _977.x;
        _979 = _977.y;
        _980 = _977.z;
        _982 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_970) + (int)(60)))];
        _983 = _982.x;
        _984 = _982.y;
        _985 = _982.z;
        _987 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_970) + (int)(61)))];
        _988 = _987.x;
        _989 = _987.y;
        _990 = _987.z;
        _992 = mad(_978, _875, (_973 * _874));
        _994 = mad(_983, _895.x, _992) + _988;
        _996 = mad(_979, _875, (_974 * _874));
        _998 = mad(_984, _895.x, _996) + _989;
        _1000 = mad(_980, _875, (_975 * _874));
        _1002 = mad(_985, _895.x, _1000) + _990;
        _1003 = -4.0f - _873;
        _1021 = mad(_983, _897.x, _992) + _988;
        _1023 = mad(_984, _897.x, _996) + _989;
        _1025 = mad(_985, _897.x, _1000) + _990;
        _1043 = mad(_983, _899.x, _992) + _988;
        _1045 = mad(_984, _899.x, _996) + _989;
        _1047 = mad(_985, _899.x, _1000) + _990;
        _1065 = mad(_983, _901.x, _992) + _988;
        _1067 = mad(_984, _901.x, _996) + _989;
        _1069 = mad(_985, _901.x, _1000) + _990;
        _1094 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_884, _885, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_994 + _1003), (_1003 - _994)) * 0.25f), (max((_998 + _1003), (_1003 - _998)) * 0.25f)), (max((_1002 + _1003), (_1003 - _1002)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_888, _885, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1021 + _1003), (_1003 - _1021)) * 0.25f), (max((_1023 + _1003), (_1003 - _1023)) * 0.25f)), (max((_1025 + _1003), (_1003 - _1025)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_884, _889, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1043 + _1003), (_1003 - _1043)) * 0.25f), (max((_1045 + _1003), (_1003 - _1045)) * 0.25f)), (max((_1047 + _1003), (_1003 - _1047)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_888, _889, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1065 + _1003), (_1003 - _1065)) * 0.25f), (max((_1067 + _1003), (_1003 - _1067)) * 0.25f)), (max((_1069 + _1003), (_1003 - _1069)) * 0.25f)))))) * ((_940 + -1.0f) + (((_930 - _940) + ((saturate(exp2((_901.x - _841) * 432808.5f)) - _930) * _880)) * _881))) + 1.0f);
        _1095 = ((((_914 - _941) + ((max(0.0f, (_841 - _901.x)) - _914) * _880)) * _881) + _941);
        _1096 = false;
        _1097 = (half)(_904.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1098 = (half)(_904.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1099 = (half)(_904.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _1094 = 1.0f;
        _1095 = 0.0f;
        _1096 = true;
        _1097 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1098 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1099 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      _1100 = select(_1096, 0.0f, _1097);
      _1101 = select(_1096, 0.0f, _1098);
      _1102 = select(_1096, 0.0f, _1099);
      _1103 = select(_1096, 0.0f, _1094);
      _1104 = select(_1096, 0.0f, _1095);
      _1105 = select(_1096, 0.0f, 1.0f);
      _1107 = (uint)((uint)((int)(_849) | (int)(1))) + (uint)(51);
      _1109 = (uint)((uint)(_1107)) >> 5;
      _1118 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1109)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1109)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_1107 & 20), 0));
      _1125 = ((_1118.x * _864) - _847) + _839;
      _1126 = ((_1118.y * _866) - _848) + _840;
      _1129 = (_1125 * _836) + -0.5f;
      _1130 = (_1126 * _572) + -0.5f;
      _1131 = frac(_1129);
      _1132 = frac(_1130);
      _1135 = (int)(floor(_1129));
      _1136 = (int)(floor(_1130));
      _1137 = (uint)((uint)(_1135)) + (uint)(1);
      _1138 = (uint)((uint)(_1136)) + (uint)(1);
      if (!or(((uint)_1135 > (uint)_886), ((uint)_1136 > (uint)_887))) {
        _1144 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1135, _1136, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1146 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1137, _1136, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1148 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1135, _1138, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1150 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1137, _1138, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1153 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_1135, _1136, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _1161 = max(0.0f, (_841 - _1144.x));
        _1163 = max(0.0f, (_841 - _1148.x));
        _1177 = saturate(exp2((_1144.x - _841) * 432808.5f));  // [sem: expr_sat]
        _1179 = saturate(exp2((_1148.x - _841) * 432808.5f));  // [sem: expr_sat]
        _1189 = ((saturate(exp2((_1146.x - _841) * 432808.5f)) - _1177) * _1131) + _1177;
        _1190 = ((max(0.0f, (_841 - _1146.x)) - _1161) * _1131) + _1161;
        _1219 = (int)(_828) << 2;
        _1221 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1219) + (int)(58)))];
        _1222 = _1221.x;
        _1223 = _1221.y;
        _1224 = _1221.z;
        _1226 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1219) + (int)(59)))];
        _1227 = _1226.x;
        _1228 = _1226.y;
        _1229 = _1226.z;
        _1231 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1219) + (int)(60)))];
        _1232 = _1231.x;
        _1233 = _1231.y;
        _1234 = _1231.z;
        _1236 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1219) + (int)(61)))];
        _1237 = _1236.x;
        _1238 = _1236.y;
        _1239 = _1236.z;
        _1241 = mad(_1227, _1126, (_1222 * _1125));
        _1243 = mad(_1232, _1144.x, _1241) + _1237;
        _1245 = mad(_1228, _1126, (_1223 * _1125));
        _1247 = mad(_1233, _1144.x, _1245) + _1238;
        _1249 = mad(_1229, _1126, (_1224 * _1125));
        _1251 = mad(_1234, _1144.x, _1249) + _1239;
        _1252 = -4.0f - _873;
        _1270 = mad(_1232, _1146.x, _1241) + _1237;
        _1272 = mad(_1233, _1146.x, _1245) + _1238;
        _1274 = mad(_1234, _1146.x, _1249) + _1239;
        _1292 = mad(_1232, _1148.x, _1241) + _1237;
        _1294 = mad(_1233, _1148.x, _1245) + _1238;
        _1296 = mad(_1234, _1148.x, _1249) + _1239;
        _1314 = mad(_1232, _1150.x, _1241) + _1237;
        _1316 = mad(_1233, _1150.x, _1245) + _1238;
        _1318 = mad(_1234, _1150.x, _1249) + _1239;
        _1343 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1135, _1136, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1243 + _1252), (_1252 - _1243)) * 0.25f), (max((_1247 + _1252), (_1252 - _1247)) * 0.25f)), (max((_1251 + _1252), (_1252 - _1251)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1137, _1136, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1270 + _1252), (_1252 - _1270)) * 0.25f), (max((_1272 + _1252), (_1252 - _1272)) * 0.25f)), (max((_1274 + _1252), (_1252 - _1274)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1135, _1138, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1292 + _1252), (_1252 - _1292)) * 0.25f), (max((_1294 + _1252), (_1252 - _1294)) * 0.25f)), (max((_1296 + _1252), (_1252 - _1296)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1137, _1138, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1314 + _1252), (_1252 - _1314)) * 0.25f), (max((_1316 + _1252), (_1252 - _1316)) * 0.25f)), (max((_1318 + _1252), (_1252 - _1318)) * 0.25f)))))) * ((_1189 + -1.0f) + (((_1179 - _1189) + ((saturate(exp2((_1150.x - _841) * 432808.5f)) - _1179) * _1131)) * _1132))) + 1.0f);
        _1344 = ((((_1163 - _1190) + ((max(0.0f, (_841 - _1150.x)) - _1163) * _1131)) * _1132) + _1190);
        _1345 = false;
        _1346 = (half)(_1153.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1347 = (half)(_1153.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1348 = (half)(_1153.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _1343 = 1.0f;
        _1344 = 0.0f;
        _1345 = true;
        _1346 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1347 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1348 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_1345) {
        _1357 = ((half)(_1346 + _1100));
        _1358 = ((half)(_1347 + _1101));
        _1359 = ((half)(_1348 + _1102));
        _1360 = (_1343 + _1103);
        _1361 = (_1344 + _1104);
        _1362 = (_1105 + 1.0f);
      } else {
        _1357 = _1100;
        _1358 = _1101;
        _1359 = _1102;
        _1360 = _1103;
        _1361 = _1104;
        _1362 = _1105;
      }
      _1364 = (uint)((uint)((int)(_849) | (int)(2))) + (uint)(51);
      _1366 = (uint)((uint)(_1364)) >> 5;
      _1375 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1366)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1366)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_1364 & 21), 0));
      _1382 = ((_1375.x * _864) - _847) + _839;
      _1383 = ((_1375.y * _866) - _848) + _840;
      _1386 = (_1382 * _836) + -0.5f;
      _1387 = (_1383 * _572) + -0.5f;
      _1388 = frac(_1386);
      _1389 = frac(_1387);
      _1392 = (int)(floor(_1386));
      _1393 = (int)(floor(_1387));
      _1394 = (uint)((uint)(_1392)) + (uint)(1);
      _1395 = (uint)((uint)(_1393)) + (uint)(1);
      if (!or(((uint)_1392 > (uint)_886), ((uint)_1393 > (uint)_887))) {
        _1401 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1392, _1393, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1403 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1394, _1393, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1405 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1392, _1395, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1407 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1394, _1395, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1410 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_1392, _1393, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _1418 = max(0.0f, (_841 - _1401.x));
        _1420 = max(0.0f, (_841 - _1405.x));
        _1434 = saturate(exp2((_1401.x - _841) * 432808.5f));  // [sem: expr_sat]
        _1436 = saturate(exp2((_1405.x - _841) * 432808.5f));  // [sem: expr_sat]
        _1446 = ((saturate(exp2((_1403.x - _841) * 432808.5f)) - _1434) * _1388) + _1434;
        _1447 = ((max(0.0f, (_841 - _1403.x)) - _1418) * _1388) + _1418;
        _1476 = (int)(_828) << 2;
        _1478 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1476) + (int)(58)))];
        _1479 = _1478.x;
        _1480 = _1478.y;
        _1481 = _1478.z;
        _1483 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1476) + (int)(59)))];
        _1484 = _1483.x;
        _1485 = _1483.y;
        _1486 = _1483.z;
        _1488 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1476) + (int)(60)))];
        _1489 = _1488.x;
        _1490 = _1488.y;
        _1491 = _1488.z;
        _1493 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1476) + (int)(61)))];
        _1494 = _1493.x;
        _1495 = _1493.y;
        _1496 = _1493.z;
        _1498 = mad(_1484, _1383, (_1479 * _1382));
        _1500 = mad(_1489, _1401.x, _1498) + _1494;
        _1502 = mad(_1485, _1383, (_1480 * _1382));
        _1504 = mad(_1490, _1401.x, _1502) + _1495;
        _1506 = mad(_1486, _1383, (_1481 * _1382));
        _1508 = mad(_1491, _1401.x, _1506) + _1496;
        _1509 = -4.0f - _873;
        _1527 = mad(_1489, _1403.x, _1498) + _1494;
        _1529 = mad(_1490, _1403.x, _1502) + _1495;
        _1531 = mad(_1491, _1403.x, _1506) + _1496;
        _1549 = mad(_1489, _1405.x, _1498) + _1494;
        _1551 = mad(_1490, _1405.x, _1502) + _1495;
        _1553 = mad(_1491, _1405.x, _1506) + _1496;
        _1571 = mad(_1489, _1407.x, _1498) + _1494;
        _1573 = mad(_1490, _1407.x, _1502) + _1495;
        _1575 = mad(_1491, _1407.x, _1506) + _1496;
        _1600 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1392, _1393, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1500 + _1509), (_1509 - _1500)) * 0.25f), (max((_1504 + _1509), (_1509 - _1504)) * 0.25f)), (max((_1508 + _1509), (_1509 - _1508)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1394, _1393, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1527 + _1509), (_1509 - _1527)) * 0.25f), (max((_1529 + _1509), (_1509 - _1529)) * 0.25f)), (max((_1531 + _1509), (_1509 - _1531)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1392, _1395, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1549 + _1509), (_1509 - _1549)) * 0.25f), (max((_1551 + _1509), (_1509 - _1551)) * 0.25f)), (max((_1553 + _1509), (_1509 - _1553)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1394, _1395, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1571 + _1509), (_1509 - _1571)) * 0.25f), (max((_1573 + _1509), (_1509 - _1573)) * 0.25f)), (max((_1575 + _1509), (_1509 - _1575)) * 0.25f)))))) * ((_1446 + -1.0f) + (((_1436 - _1446) + ((saturate(exp2((_1407.x - _841) * 432808.5f)) - _1436) * _1388)) * _1389))) + 1.0f);
        _1601 = ((((_1420 - _1447) + ((max(0.0f, (_841 - _1407.x)) - _1420) * _1388)) * _1389) + _1447);
        _1602 = false;
        _1603 = (half)(_1410.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1604 = (half)(_1410.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1605 = (half)(_1410.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _1600 = 1.0f;
        _1601 = 0.0f;
        _1602 = true;
        _1603 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1604 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1605 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_1602) {
        _1614 = ((half)(_1603 + _1357));
        _1615 = ((half)(_1604 + _1358));
        _1616 = ((half)(_1605 + _1359));
        _1617 = (_1600 + _1360);
        _1618 = (_1601 + _1361);
        _1619 = (_1362 + 1.0f);
      } else {
        _1614 = _1357;
        _1615 = _1358;
        _1616 = _1359;
        _1617 = _1360;
        _1618 = _1361;
        _1619 = _1362;
      }
      _1621 = (uint)((uint)((int)(_849) | (int)(3))) + (uint)(51);
      _1623 = (uint)((uint)(_1621)) >> 5;
      _1632 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1623)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1623)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_1621 & 22), 0));
      _1639 = ((_1632.x * _864) - _847) + _839;
      _1640 = ((_1632.y * _866) - _848) + _840;
      _1643 = (_1639 * _836) + -0.5f;
      _1644 = (_1640 * _572) + -0.5f;
      _1645 = frac(_1643);
      _1646 = frac(_1644);
      _1649 = (int)(floor(_1643));
      _1650 = (int)(floor(_1644));
      _1651 = (uint)((uint)(_1649)) + (uint)(1);
      _1652 = (uint)((uint)(_1650)) + (uint)(1);
      if (!or(((uint)_1649 > (uint)_886), ((uint)_1650 > (uint)_887))) {
        _1658 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1649, _1650, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1660 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1651, _1650, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1662 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1649, _1652, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1664 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1651, _1652, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1667 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_1649, _1650, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _1675 = max(0.0f, (_841 - _1658.x));
        _1677 = max(0.0f, (_841 - _1662.x));
        _1691 = saturate(exp2((_1658.x - _841) * 432808.5f));  // [sem: expr_sat]
        _1693 = saturate(exp2((_1662.x - _841) * 432808.5f));  // [sem: expr_sat]
        _1703 = ((saturate(exp2((_1660.x - _841) * 432808.5f)) - _1691) * _1645) + _1691;
        _1704 = ((max(0.0f, (_841 - _1660.x)) - _1675) * _1645) + _1675;
        _1733 = (int)(_828) << 2;
        _1735 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1733) + (int)(58)))];
        _1736 = _1735.x;
        _1737 = _1735.y;
        _1738 = _1735.z;
        _1740 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1733) + (int)(59)))];
        _1741 = _1740.x;
        _1742 = _1740.y;
        _1743 = _1740.z;
        _1745 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1733) + (int)(60)))];
        _1746 = _1745.x;
        _1747 = _1745.y;
        _1748 = _1745.z;
        _1750 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1733) + (int)(61)))];
        _1751 = _1750.x;
        _1752 = _1750.y;
        _1753 = _1750.z;
        _1755 = mad(_1741, _1640, (_1736 * _1639));
        _1757 = mad(_1746, _1658.x, _1755) + _1751;
        _1759 = mad(_1742, _1640, (_1737 * _1639));
        _1761 = mad(_1747, _1658.x, _1759) + _1752;
        _1763 = mad(_1743, _1640, (_1738 * _1639));
        _1765 = mad(_1748, _1658.x, _1763) + _1753;
        _1766 = -4.0f - _873;
        _1784 = mad(_1746, _1660.x, _1755) + _1751;
        _1786 = mad(_1747, _1660.x, _1759) + _1752;
        _1788 = mad(_1748, _1660.x, _1763) + _1753;
        _1806 = mad(_1746, _1662.x, _1755) + _1751;
        _1808 = mad(_1747, _1662.x, _1759) + _1752;
        _1810 = mad(_1748, _1662.x, _1763) + _1753;
        _1828 = mad(_1746, _1664.x, _1755) + _1751;
        _1830 = mad(_1747, _1664.x, _1759) + _1752;
        _1832 = mad(_1748, _1664.x, _1763) + _1753;
        _1857 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1649, _1650, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1757 + _1766), (_1766 - _1757)) * 0.25f), (max((_1761 + _1766), (_1766 - _1761)) * 0.25f)), (max((_1765 + _1766), (_1766 - _1765)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1651, _1650, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1784 + _1766), (_1766 - _1784)) * 0.25f), (max((_1786 + _1766), (_1766 - _1786)) * 0.25f)), (max((_1788 + _1766), (_1766 - _1788)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1649, _1652, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1806 + _1766), (_1766 - _1806)) * 0.25f), (max((_1808 + _1766), (_1766 - _1808)) * 0.25f)), (max((_1810 + _1766), (_1766 - _1810)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1651, _1652, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_1828 + _1766), (_1766 - _1828)) * 0.25f), (max((_1830 + _1766), (_1766 - _1830)) * 0.25f)), (max((_1832 + _1766), (_1766 - _1832)) * 0.25f)))))) * ((_1703 + -1.0f) + (((_1693 - _1703) + ((saturate(exp2((_1664.x - _841) * 432808.5f)) - _1693) * _1645)) * _1646))) + 1.0f);
        _1858 = ((((_1677 - _1704) + ((max(0.0f, (_841 - _1664.x)) - _1677) * _1645)) * _1646) + _1704);
        _1859 = false;
        _1860 = (half)(_1667.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1861 = (half)(_1667.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1862 = (half)(_1667.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _1857 = 1.0f;
        _1858 = 0.0f;
        _1859 = true;
        _1860 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1861 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1862 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_1859) {
        _1871 = ((half)(_1860 + _1614));
        _1872 = ((half)(_1861 + _1615));
        _1873 = ((half)(_1862 + _1616));
        _1874 = (_1857 + _1617);
        _1875 = (_1858 + _1618);
        _1876 = (_1619 + 1.0f);
      } else {
        _1871 = _1614;
        _1872 = _1615;
        _1873 = _1616;
        _1874 = _1617;
        _1875 = _1618;
        _1876 = _1619;
      }
      _1878 = (uint)((uint)((int)(_849) | (int)(4))) + (uint)(51);
      _1880 = (uint)((uint)(_1878)) >> 5;
      _1889 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_1880)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_1880)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_1878 & 23), 0));
      _1896 = ((_1889.x * _864) - _847) + _839;
      _1897 = ((_1889.y * _866) - _848) + _840;
      _1900 = (_1896 * _836) + -0.5f;
      _1901 = (_1897 * _572) + -0.5f;
      _1902 = frac(_1900);
      _1903 = frac(_1901);
      _1906 = (int)(floor(_1900));
      _1907 = (int)(floor(_1901));
      _1908 = (uint)((uint)(_1906)) + (uint)(1);
      _1909 = (uint)((uint)(_1907)) + (uint)(1);
      if (!or(((uint)_1906 > (uint)_886), ((uint)_1907 > (uint)_887))) {
        _1915 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1906, _1907, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1917 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1908, _1907, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1919 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1906, _1909, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1921 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1908, _1909, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1924 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_1906, _1907, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _1932 = max(0.0f, (_841 - _1915.x));
        _1934 = max(0.0f, (_841 - _1919.x));
        _1948 = saturate(exp2((_1915.x - _841) * 432808.5f));  // [sem: expr_sat]
        _1950 = saturate(exp2((_1919.x - _841) * 432808.5f));  // [sem: expr_sat]
        _1960 = ((saturate(exp2((_1917.x - _841) * 432808.5f)) - _1948) * _1902) + _1948;
        _1961 = ((max(0.0f, (_841 - _1917.x)) - _1932) * _1902) + _1932;
        _1990 = (int)(_828) << 2;
        _1992 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1990) + (int)(58)))];
        _1993 = _1992.x;
        _1994 = _1992.y;
        _1995 = _1992.z;
        _1997 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1990) + (int)(59)))];
        _1998 = _1997.x;
        _1999 = _1997.y;
        _2000 = _1997.z;
        _2002 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1990) + (int)(60)))];
        _2003 = _2002.x;
        _2004 = _2002.y;
        _2005 = _2002.z;
        _2007 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1990) + (int)(61)))];
        _2008 = _2007.x;
        _2009 = _2007.y;
        _2010 = _2007.z;
        _2012 = mad(_1998, _1897, (_1993 * _1896));
        _2014 = mad(_2003, _1915.x, _2012) + _2008;
        _2016 = mad(_1999, _1897, (_1994 * _1896));
        _2018 = mad(_2004, _1915.x, _2016) + _2009;
        _2020 = mad(_2000, _1897, (_1995 * _1896));
        _2022 = mad(_2005, _1915.x, _2020) + _2010;
        _2023 = -4.0f - _873;
        _2041 = mad(_2003, _1917.x, _2012) + _2008;
        _2043 = mad(_2004, _1917.x, _2016) + _2009;
        _2045 = mad(_2005, _1917.x, _2020) + _2010;
        _2063 = mad(_2003, _1919.x, _2012) + _2008;
        _2065 = mad(_2004, _1919.x, _2016) + _2009;
        _2067 = mad(_2005, _1919.x, _2020) + _2010;
        _2085 = mad(_2003, _1921.x, _2012) + _2008;
        _2087 = mad(_2004, _1921.x, _2016) + _2009;
        _2089 = mad(_2005, _1921.x, _2020) + _2010;
        _2114 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1906, _1907, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_2014 + _2023), (_2023 - _2014)) * 0.25f), (max((_2018 + _2023), (_2023 - _2018)) * 0.25f)), (max((_2022 + _2023), (_2023 - _2022)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1908, _1907, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_2041 + _2023), (_2023 - _2041)) * 0.25f), (max((_2043 + _2023), (_2023 - _2043)) * 0.25f)), (max((_2045 + _2023), (_2023 - _2045)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1906, _1909, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_2063 + _2023), (_2023 - _2063)) * 0.25f), (max((_2065 + _2023), (_2023 - _2065)) * 0.25f)), (max((_2067 + _2023), (_2023 - _2067)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1908, _1909, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_2085 + _2023), (_2023 - _2085)) * 0.25f), (max((_2087 + _2023), (_2023 - _2087)) * 0.25f)), (max((_2089 + _2023), (_2023 - _2089)) * 0.25f)))))) * ((_1960 + -1.0f) + (((_1950 - _1960) + ((saturate(exp2((_1921.x - _841) * 432808.5f)) - _1950) * _1902)) * _1903))) + 1.0f);
        _2115 = ((((_1934 - _1961) + ((max(0.0f, (_841 - _1921.x)) - _1934) * _1902)) * _1903) + _1961);
        _2116 = false;
        _2117 = (half)(_1924.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2118 = (half)(_1924.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2119 = (half)(_1924.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _2114 = 1.0f;
        _2115 = 0.0f;
        _2116 = true;
        _2117 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2118 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2119 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_2116) {
        _2128 = ((half)(_2117 + _1871));
        _2129 = ((half)(_2118 + _1872));
        _2130 = ((half)(_2119 + _1873));
        _2131 = (_2114 + _1874);
        _2132 = (_2115 + _1875);
        _2133 = (_1876 + 1.0f);
      } else {
        _2128 = _1871;
        _2129 = _1872;
        _2130 = _1873;
        _2131 = _1874;
        _2132 = _1875;
        _2133 = _1876;
      }
      _2135 = (uint)((uint)((int)(_849) | (int)(5))) + (uint)(51);
      _2137 = (uint)((uint)(_2135)) >> 5;
      _2146 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_2137)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_2137)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_2135 & 24), 0));
      _2153 = ((_2146.x * _864) - _847) + _839;
      _2154 = ((_2146.y * _866) - _848) + _840;
      _2157 = (_2153 * _836) + -0.5f;
      _2158 = (_2154 * _572) + -0.5f;
      _2159 = frac(_2157);
      _2160 = frac(_2158);
      _2163 = (int)(floor(_2157));
      _2164 = (int)(floor(_2158));
      _2165 = (uint)((uint)(_2163)) + (uint)(1);
      _2166 = (uint)((uint)(_2164)) + (uint)(1);
      if (!or(((uint)_2163 > (uint)_886), ((uint)_2164 > (uint)_887))) {
        _2172 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2163, _2164, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2174 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2165, _2164, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2176 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2163, _2166, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2178 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2165, _2166, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2181 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_2163, _2164, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _2189 = max(0.0f, (_841 - _2172.x));
        _2191 = max(0.0f, (_841 - _2176.x));
        _2205 = saturate(exp2((_2172.x - _841) * 432808.5f));  // [sem: expr_sat]
        _2207 = saturate(exp2((_2176.x - _841) * 432808.5f));  // [sem: expr_sat]
        _2217 = ((saturate(exp2((_2174.x - _841) * 432808.5f)) - _2205) * _2159) + _2205;
        _2218 = ((max(0.0f, (_841 - _2174.x)) - _2189) * _2159) + _2189;
        _2247 = (int)(_828) << 2;
        _2249 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2247) + (int)(58)))];
        _2250 = _2249.x;
        _2251 = _2249.y;
        _2252 = _2249.z;
        _2254 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2247) + (int)(59)))];
        _2255 = _2254.x;
        _2256 = _2254.y;
        _2257 = _2254.z;
        _2259 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2247) + (int)(60)))];
        _2260 = _2259.x;
        _2261 = _2259.y;
        _2262 = _2259.z;
        _2264 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2247) + (int)(61)))];
        _2265 = _2264.x;
        _2266 = _2264.y;
        _2267 = _2264.z;
        _2269 = mad(_2255, _2154, (_2250 * _2153));
        _2271 = mad(_2260, _2172.x, _2269) + _2265;
        _2273 = mad(_2256, _2154, (_2251 * _2153));
        _2275 = mad(_2261, _2172.x, _2273) + _2266;
        _2277 = mad(_2257, _2154, (_2252 * _2153));
        _2279 = mad(_2262, _2172.x, _2277) + _2267;
        _2280 = -4.0f - _873;
        _2298 = mad(_2260, _2174.x, _2269) + _2265;
        _2300 = mad(_2261, _2174.x, _2273) + _2266;
        _2302 = mad(_2262, _2174.x, _2277) + _2267;
        _2320 = mad(_2260, _2176.x, _2269) + _2265;
        _2322 = mad(_2261, _2176.x, _2273) + _2266;
        _2324 = mad(_2262, _2176.x, _2277) + _2267;
        _2342 = mad(_2260, _2178.x, _2269) + _2265;
        _2344 = mad(_2261, _2178.x, _2273) + _2266;
        _2346 = mad(_2262, _2178.x, _2277) + _2267;
        _2371 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2163, _2164, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_2271 + _2280), (_2280 - _2271)) * 0.25f), (max((_2275 + _2280), (_2280 - _2275)) * 0.25f)), (max((_2279 + _2280), (_2280 - _2279)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2165, _2164, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_2298 + _2280), (_2280 - _2298)) * 0.25f), (max((_2300 + _2280), (_2280 - _2300)) * 0.25f)), (max((_2302 + _2280), (_2280 - _2302)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2163, _2166, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_2320 + _2280), (_2280 - _2320)) * 0.25f), (max((_2322 + _2280), (_2280 - _2322)) * 0.25f)), (max((_2324 + _2280), (_2280 - _2324)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2165, _2166, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_2342 + _2280), (_2280 - _2342)) * 0.25f), (max((_2344 + _2280), (_2280 - _2344)) * 0.25f)), (max((_2346 + _2280), (_2280 - _2346)) * 0.25f)))))) * ((_2217 + -1.0f) + (((_2207 - _2217) + ((saturate(exp2((_2178.x - _841) * 432808.5f)) - _2207) * _2159)) * _2160))) + 1.0f);
        _2372 = ((((_2191 - _2218) + ((max(0.0f, (_841 - _2178.x)) - _2191) * _2159)) * _2160) + _2218);
        _2373 = false;
        _2374 = (half)(_2181.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2375 = (half)(_2181.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2376 = (half)(_2181.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _2371 = 1.0f;
        _2372 = 0.0f;
        _2373 = true;
        _2374 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2375 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2376 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_2373) {
        _2385 = ((half)(_2374 + _2128));
        _2386 = ((half)(_2375 + _2129));
        _2387 = ((half)(_2376 + _2130));
        _2388 = (_2371 + _2131);
        _2389 = (_2372 + _2132);
        _2390 = (_2133 + 1.0f);
      } else {
        _2385 = _2128;
        _2386 = _2129;
        _2387 = _2130;
        _2388 = _2131;
        _2389 = _2132;
        _2390 = _2133;
      }
      _2392 = (uint)((uint)((int)(_849) | (int)(6))) + (uint)(51);
      _2394 = (uint)((uint)(_2392)) >> 5;
      _2403 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_2394)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_2394)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_2392 & 25), 0));
      _2410 = ((_2403.x * _864) - _847) + _839;
      _2411 = ((_2403.y * _866) - _848) + _840;
      _2414 = (_2410 * _836) + -0.5f;
      _2415 = (_2411 * _572) + -0.5f;
      _2416 = frac(_2414);
      _2417 = frac(_2415);
      _2420 = (int)(floor(_2414));
      _2421 = (int)(floor(_2415));
      _2422 = (uint)((uint)(_2420)) + (uint)(1);
      _2423 = (uint)((uint)(_2421)) + (uint)(1);
      if (!or(((uint)_2420 > (uint)_886), ((uint)_2421 > (uint)_887))) {
        _2429 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2420, _2421, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2431 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2422, _2421, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2433 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2420, _2423, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2435 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2422, _2423, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2438 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_2420, _2421, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _2446 = max(0.0f, (_841 - _2429.x));
        _2448 = max(0.0f, (_841 - _2433.x));
        _2462 = saturate(exp2((_2429.x - _841) * 432808.5f));  // [sem: expr_sat]
        _2464 = saturate(exp2((_2433.x - _841) * 432808.5f));  // [sem: expr_sat]
        _2474 = ((saturate(exp2((_2431.x - _841) * 432808.5f)) - _2462) * _2416) + _2462;
        _2475 = ((max(0.0f, (_841 - _2431.x)) - _2446) * _2416) + _2446;
        _2504 = (int)(_828) << 2;
        _2506 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2504) + (int)(58)))];
        _2507 = _2506.x;
        _2508 = _2506.y;
        _2509 = _2506.z;
        _2511 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2504) + (int)(59)))];
        _2512 = _2511.x;
        _2513 = _2511.y;
        _2514 = _2511.z;
        _2516 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2504) + (int)(60)))];
        _2517 = _2516.x;
        _2518 = _2516.y;
        _2519 = _2516.z;
        _2521 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2504) + (int)(61)))];
        _2522 = _2521.x;
        _2523 = _2521.y;
        _2524 = _2521.z;
        _2526 = mad(_2512, _2411, (_2507 * _2410));
        _2528 = mad(_2517, _2429.x, _2526) + _2522;
        _2530 = mad(_2513, _2411, (_2508 * _2410));
        _2532 = mad(_2518, _2429.x, _2530) + _2523;
        _2534 = mad(_2514, _2411, (_2509 * _2410));
        _2536 = mad(_2519, _2429.x, _2534) + _2524;
        _2537 = -4.0f - _873;
        _2555 = mad(_2517, _2431.x, _2526) + _2522;
        _2557 = mad(_2518, _2431.x, _2530) + _2523;
        _2559 = mad(_2519, _2431.x, _2534) + _2524;
        _2577 = mad(_2517, _2433.x, _2526) + _2522;
        _2579 = mad(_2518, _2433.x, _2530) + _2523;
        _2581 = mad(_2519, _2433.x, _2534) + _2524;
        _2599 = mad(_2517, _2435.x, _2526) + _2522;
        _2601 = mad(_2518, _2435.x, _2530) + _2523;
        _2603 = mad(_2519, _2435.x, _2534) + _2524;
        _2628 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2420, _2421, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_2528 + _2537), (_2537 - _2528)) * 0.25f), (max((_2532 + _2537), (_2537 - _2532)) * 0.25f)), (max((_2536 + _2537), (_2537 - _2536)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2422, _2421, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_2555 + _2537), (_2537 - _2555)) * 0.25f), (max((_2557 + _2537), (_2537 - _2557)) * 0.25f)), (max((_2559 + _2537), (_2537 - _2559)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2420, _2423, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_2577 + _2537), (_2537 - _2577)) * 0.25f), (max((_2579 + _2537), (_2537 - _2579)) * 0.25f)), (max((_2581 + _2537), (_2537 - _2581)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2422, _2423, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_2599 + _2537), (_2537 - _2599)) * 0.25f), (max((_2601 + _2537), (_2537 - _2601)) * 0.25f)), (max((_2603 + _2537), (_2537 - _2603)) * 0.25f)))))) * ((_2474 + -1.0f) + (((_2464 - _2474) + ((saturate(exp2((_2435.x - _841) * 432808.5f)) - _2464) * _2416)) * _2417))) + 1.0f);
        _2629 = ((((_2448 - _2475) + ((max(0.0f, (_841 - _2435.x)) - _2448) * _2416)) * _2417) + _2475);
        _2630 = false;
        _2631 = (half)(_2438.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2632 = (half)(_2438.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2633 = (half)(_2438.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _2628 = 1.0f;
        _2629 = 0.0f;
        _2630 = true;
        _2631 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2632 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2633 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_2630) {
        _2642 = ((half)(_2631 + _2385));
        _2643 = ((half)(_2632 + _2386));
        _2644 = ((half)(_2633 + _2387));
        _2645 = (_2628 + _2388);
        _2646 = (_2629 + _2389);
        _2647 = (_2390 + 1.0f);
      } else {
        _2642 = _2385;
        _2643 = _2386;
        _2644 = _2387;
        _2645 = _2388;
        _2646 = _2389;
        _2647 = _2390;
      }
      _2649 = (uint)((uint)((int)(_849) | (int)(7))) + (uint)(51);
      _2651 = (uint)((uint)(_2649)) >> 5;
      _2660 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_2651)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_2651)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_2649 & 26), 0));
      _2667 = ((_2660.x * _864) - _847) + _839;
      _2668 = ((_2660.y * _866) - _848) + _840;
      _2671 = (_2667 * _836) + -0.5f;
      _2672 = (_2668 * _572) + -0.5f;
      _2673 = frac(_2671);
      _2674 = frac(_2672);
      _2677 = (int)(floor(_2671));
      _2678 = (int)(floor(_2672));
      _2679 = (uint)((uint)(_2677)) + (uint)(1);
      _2680 = (uint)((uint)(_2678)) + (uint)(1);
      if (!or(((uint)_2677 > (uint)_886), ((uint)_2678 > (uint)_887))) {
        _2686 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2677, _2678, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2688 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2679, _2678, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2690 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2677, _2680, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2692 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2679, _2680, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2695 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_2677, _2678, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _2703 = max(0.0f, (_841 - _2686.x));
        _2705 = max(0.0f, (_841 - _2690.x));
        _2719 = saturate(exp2((_2686.x - _841) * 432808.5f));  // [sem: expr_sat]
        _2721 = saturate(exp2((_2690.x - _841) * 432808.5f));  // [sem: expr_sat]
        _2731 = ((saturate(exp2((_2688.x - _841) * 432808.5f)) - _2719) * _2673) + _2719;
        _2732 = ((max(0.0f, (_841 - _2688.x)) - _2703) * _2673) + _2703;
        _2761 = (int)(_828) << 2;
        _2763 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2761) + (int)(58)))];
        _2764 = _2763.x;
        _2765 = _2763.y;
        _2766 = _2763.z;
        _2768 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2761) + (int)(59)))];
        _2769 = _2768.x;
        _2770 = _2768.y;
        _2771 = _2768.z;
        _2773 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2761) + (int)(60)))];
        _2774 = _2773.x;
        _2775 = _2773.y;
        _2776 = _2773.z;
        _2778 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2761) + (int)(61)))];
        _2779 = _2778.x;
        _2780 = _2778.y;
        _2781 = _2778.z;
        _2783 = mad(_2769, _2668, (_2764 * _2667));
        _2785 = mad(_2774, _2686.x, _2783) + _2779;
        _2787 = mad(_2770, _2668, (_2765 * _2667));
        _2789 = mad(_2775, _2686.x, _2787) + _2780;
        _2791 = mad(_2771, _2668, (_2766 * _2667));
        _2793 = mad(_2776, _2686.x, _2791) + _2781;
        _2794 = -4.0f - _873;
        _2812 = mad(_2774, _2688.x, _2783) + _2779;
        _2814 = mad(_2775, _2688.x, _2787) + _2780;
        _2816 = mad(_2776, _2688.x, _2791) + _2781;
        _2834 = mad(_2774, _2690.x, _2783) + _2779;
        _2836 = mad(_2775, _2690.x, _2787) + _2780;
        _2838 = mad(_2776, _2690.x, _2791) + _2781;
        _2856 = mad(_2774, _2692.x, _2783) + _2779;
        _2858 = mad(_2775, _2692.x, _2787) + _2780;
        _2860 = mad(_2776, _2692.x, _2791) + _2781;
        _2885 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2677, _2678, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_2785 + _2794), (_2794 - _2785)) * 0.25f), (max((_2789 + _2794), (_2794 - _2789)) * 0.25f)), (max((_2793 + _2794), (_2794 - _2793)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2679, _2678, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_2812 + _2794), (_2794 - _2812)) * 0.25f), (max((_2814 + _2794), (_2794 - _2814)) * 0.25f)), (max((_2816 + _2794), (_2794 - _2816)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2677, _2680, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_2834 + _2794), (_2794 - _2834)) * 0.25f), (max((_2836 + _2794), (_2794 - _2836)) * 0.25f)), (max((_2838 + _2794), (_2794 - _2838)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2679, _2680, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_2856 + _2794), (_2794 - _2856)) * 0.25f), (max((_2858 + _2794), (_2794 - _2858)) * 0.25f)), (max((_2860 + _2794), (_2794 - _2860)) * 0.25f)))))) * ((_2731 + -1.0f) + (((_2721 - _2731) + ((saturate(exp2((_2692.x - _841) * 432808.5f)) - _2721) * _2673)) * _2674))) + 1.0f);
        _2886 = ((((_2705 - _2732) + ((max(0.0f, (_841 - _2692.x)) - _2705) * _2673)) * _2674) + _2732);
        _2887 = false;
        _2888 = (half)(_2695.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2889 = (half)(_2695.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2890 = (half)(_2695.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _2885 = 1.0f;
        _2886 = 0.0f;
        _2887 = true;
        _2888 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2889 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2890 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_2887) {
        _2899 = ((half)(_2888 + _2642));
        _2900 = ((half)(_2889 + _2643));
        _2901 = ((half)(_2890 + _2644));
        _2902 = (_2885 + _2645);
        _2903 = (_2886 + _2646);
        _2904 = (_2647 + 1.0f);
      } else {
        _2899 = _2642;
        _2900 = _2643;
        _2901 = _2644;
        _2902 = _2645;
        _2903 = _2646;
        _2904 = _2647;
      }
      _2906 = (uint)((uint)((int)(_849) | (int)(8))) + (uint)(51);
      _2908 = (uint)((uint)(_2906)) >> 5;
      _2917 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_2908)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_2908)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_2906 & 27), 0));
      _2924 = ((_2917.x * _864) - _847) + _839;
      _2925 = ((_2917.y * _866) - _848) + _840;
      _2928 = (_2924 * _836) + -0.5f;
      _2929 = (_2925 * _572) + -0.5f;
      _2930 = frac(_2928);
      _2931 = frac(_2929);
      _2934 = (int)(floor(_2928));
      _2935 = (int)(floor(_2929));
      _2936 = (uint)((uint)(_2934)) + (uint)(1);
      _2937 = (uint)((uint)(_2935)) + (uint)(1);
      if (!or(((uint)_2934 > (uint)_886), ((uint)_2935 > (uint)_887))) {
        _2943 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2934, _2935, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2945 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2936, _2935, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2947 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2934, _2937, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2949 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2936, _2937, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2952 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_2934, _2935, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _2960 = max(0.0f, (_841 - _2943.x));
        _2962 = max(0.0f, (_841 - _2947.x));
        _2976 = saturate(exp2((_2943.x - _841) * 432808.5f));  // [sem: expr_sat]
        _2978 = saturate(exp2((_2947.x - _841) * 432808.5f));  // [sem: expr_sat]
        _2988 = ((saturate(exp2((_2945.x - _841) * 432808.5f)) - _2976) * _2930) + _2976;
        _2989 = ((max(0.0f, (_841 - _2945.x)) - _2960) * _2930) + _2960;
        _3018 = (int)(_828) << 2;
        _3020 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3018) + (int)(58)))];
        _3021 = _3020.x;
        _3022 = _3020.y;
        _3023 = _3020.z;
        _3025 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3018) + (int)(59)))];
        _3026 = _3025.x;
        _3027 = _3025.y;
        _3028 = _3025.z;
        _3030 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3018) + (int)(60)))];
        _3031 = _3030.x;
        _3032 = _3030.y;
        _3033 = _3030.z;
        _3035 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3018) + (int)(61)))];
        _3036 = _3035.x;
        _3037 = _3035.y;
        _3038 = _3035.z;
        _3040 = mad(_3026, _2925, (_3021 * _2924));
        _3042 = mad(_3031, _2943.x, _3040) + _3036;
        _3044 = mad(_3027, _2925, (_3022 * _2924));
        _3046 = mad(_3032, _2943.x, _3044) + _3037;
        _3048 = mad(_3028, _2925, (_3023 * _2924));
        _3050 = mad(_3033, _2943.x, _3048) + _3038;
        _3051 = -4.0f - _873;
        _3069 = mad(_3031, _2945.x, _3040) + _3036;
        _3071 = mad(_3032, _2945.x, _3044) + _3037;
        _3073 = mad(_3033, _2945.x, _3048) + _3038;
        _3091 = mad(_3031, _2947.x, _3040) + _3036;
        _3093 = mad(_3032, _2947.x, _3044) + _3037;
        _3095 = mad(_3033, _2947.x, _3048) + _3038;
        _3113 = mad(_3031, _2949.x, _3040) + _3036;
        _3115 = mad(_3032, _2949.x, _3044) + _3037;
        _3117 = mad(_3033, _2949.x, _3048) + _3038;
        _3142 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2934, _2935, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_3042 + _3051), (_3051 - _3042)) * 0.25f), (max((_3046 + _3051), (_3051 - _3046)) * 0.25f)), (max((_3050 + _3051), (_3051 - _3050)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2936, _2935, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_3069 + _3051), (_3051 - _3069)) * 0.25f), (max((_3071 + _3051), (_3051 - _3071)) * 0.25f)), (max((_3073 + _3051), (_3051 - _3073)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2934, _2937, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_3091 + _3051), (_3051 - _3091)) * 0.25f), (max((_3093 + _3051), (_3051 - _3093)) * 0.25f)), (max((_3095 + _3051), (_3051 - _3095)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2936, _2937, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_3113 + _3051), (_3051 - _3113)) * 0.25f), (max((_3115 + _3051), (_3051 - _3115)) * 0.25f)), (max((_3117 + _3051), (_3051 - _3117)) * 0.25f)))))) * ((_2988 + -1.0f) + (((_2978 - _2988) + ((saturate(exp2((_2949.x - _841) * 432808.5f)) - _2978) * _2930)) * _2931))) + 1.0f);
        _3143 = ((((_2962 - _2989) + ((max(0.0f, (_841 - _2949.x)) - _2962) * _2930)) * _2931) + _2989);
        _3144 = false;
        _3145 = (half)(_2952.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3146 = (half)(_2952.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3147 = (half)(_2952.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _3142 = 1.0f;
        _3143 = 0.0f;
        _3144 = true;
        _3145 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3146 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3147 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_3144) {
        _3156 = ((half)(_3145 + _2899));
        _3157 = ((half)(_3146 + _2900));
        _3158 = ((half)(_3147 + _2901));
        _3159 = (_3142 + _2902);
        _3160 = (_3143 + _2903);
        _3161 = (_2904 + 1.0f);
      } else {
        _3156 = _2899;
        _3157 = _2900;
        _3158 = _2901;
        _3159 = _2902;
        _3160 = _2903;
        _3161 = _2904;
      }
      _3163 = (uint)((uint)((int)(_849) | (int)(9))) + (uint)(51);
      _3165 = (uint)((uint)(_3163)) >> 5;
      _3174 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_3165)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_3165)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_3163 & 28), 0));
      _3181 = ((_3174.x * _864) - _847) + _839;
      _3182 = ((_3174.y * _866) - _848) + _840;
      _3185 = (_3181 * _836) + -0.5f;
      _3186 = (_3182 * _572) + -0.5f;
      _3187 = frac(_3185);
      _3188 = frac(_3186);
      _3191 = (int)(floor(_3185));
      _3192 = (int)(floor(_3186));
      _3193 = (uint)((uint)(_3191)) + (uint)(1);
      _3194 = (uint)((uint)(_3192)) + (uint)(1);
      if (!or(((uint)_3191 > (uint)_886), ((uint)_3192 > (uint)_887))) {
        _3200 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3191, _3192, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3202 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3193, _3192, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3204 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3191, _3194, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3206 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3193, _3194, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3209 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_3191, _3192, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _3217 = max(0.0f, (_841 - _3200.x));
        _3219 = max(0.0f, (_841 - _3204.x));
        _3233 = saturate(exp2((_3200.x - _841) * 432808.5f));  // [sem: expr_sat]
        _3235 = saturate(exp2((_3204.x - _841) * 432808.5f));  // [sem: expr_sat]
        _3245 = ((saturate(exp2((_3202.x - _841) * 432808.5f)) - _3233) * _3187) + _3233;
        _3246 = ((max(0.0f, (_841 - _3202.x)) - _3217) * _3187) + _3217;
        _3275 = (int)(_828) << 2;
        _3277 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3275) + (int)(58)))];
        _3278 = _3277.x;
        _3279 = _3277.y;
        _3280 = _3277.z;
        _3282 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3275) + (int)(59)))];
        _3283 = _3282.x;
        _3284 = _3282.y;
        _3285 = _3282.z;
        _3287 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3275) + (int)(60)))];
        _3288 = _3287.x;
        _3289 = _3287.y;
        _3290 = _3287.z;
        _3292 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3275) + (int)(61)))];
        _3293 = _3292.x;
        _3294 = _3292.y;
        _3295 = _3292.z;
        _3297 = mad(_3283, _3182, (_3278 * _3181));
        _3299 = mad(_3288, _3200.x, _3297) + _3293;
        _3301 = mad(_3284, _3182, (_3279 * _3181));
        _3303 = mad(_3289, _3200.x, _3301) + _3294;
        _3305 = mad(_3285, _3182, (_3280 * _3181));
        _3307 = mad(_3290, _3200.x, _3305) + _3295;
        _3308 = -4.0f - _873;
        _3326 = mad(_3288, _3202.x, _3297) + _3293;
        _3328 = mad(_3289, _3202.x, _3301) + _3294;
        _3330 = mad(_3290, _3202.x, _3305) + _3295;
        _3348 = mad(_3288, _3204.x, _3297) + _3293;
        _3350 = mad(_3289, _3204.x, _3301) + _3294;
        _3352 = mad(_3290, _3204.x, _3305) + _3295;
        _3370 = mad(_3288, _3206.x, _3297) + _3293;
        _3372 = mad(_3289, _3206.x, _3301) + _3294;
        _3374 = mad(_3290, _3206.x, _3305) + _3295;
        _3399 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3191, _3192, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_3299 + _3308), (_3308 - _3299)) * 0.25f), (max((_3303 + _3308), (_3308 - _3303)) * 0.25f)), (max((_3307 + _3308), (_3308 - _3307)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3193, _3192, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_3326 + _3308), (_3308 - _3326)) * 0.25f), (max((_3328 + _3308), (_3308 - _3328)) * 0.25f)), (max((_3330 + _3308), (_3308 - _3330)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3191, _3194, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_3348 + _3308), (_3308 - _3348)) * 0.25f), (max((_3350 + _3308), (_3308 - _3350)) * 0.25f)), (max((_3352 + _3308), (_3308 - _3352)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3193, _3194, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_3370 + _3308), (_3308 - _3370)) * 0.25f), (max((_3372 + _3308), (_3308 - _3372)) * 0.25f)), (max((_3374 + _3308), (_3308 - _3374)) * 0.25f)))))) * ((_3245 + -1.0f) + (((_3235 - _3245) + ((saturate(exp2((_3206.x - _841) * 432808.5f)) - _3235) * _3187)) * _3188))) + 1.0f);
        _3400 = ((((_3219 - _3246) + ((max(0.0f, (_841 - _3206.x)) - _3219) * _3187)) * _3188) + _3246);
        _3401 = false;
        _3402 = (half)(_3209.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3403 = (half)(_3209.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3404 = (half)(_3209.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _3399 = 1.0f;
        _3400 = 0.0f;
        _3401 = true;
        _3402 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3403 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3404 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_3401) {
        _3413 = ((half)(_3402 + _3156));
        _3414 = ((half)(_3403 + _3157));
        _3415 = ((half)(_3404 + _3158));
        _3416 = (_3399 + _3159);
        _3417 = (_3400 + _3160);
        _3418 = (_3161 + 1.0f);
      } else {
        _3413 = _3156;
        _3414 = _3157;
        _3415 = _3158;
        _3416 = _3159;
        _3417 = _3160;
        _3418 = _3161;
      }
      _3420 = (uint)((uint)((int)(_849) | (int)(10))) + (uint)(51);
      _3422 = (uint)((uint)(_3420)) >> 5;
      _3431 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_3422)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_3422)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_3420 & 29), 0));
      _3438 = ((_3431.x * _864) - _847) + _839;
      _3439 = ((_3431.y * _866) - _848) + _840;
      _3442 = (_3438 * _836) + -0.5f;
      _3443 = (_3439 * _572) + -0.5f;
      _3444 = frac(_3442);
      _3445 = frac(_3443);
      _3448 = (int)(floor(_3442));
      _3449 = (int)(floor(_3443));
      _3450 = (uint)((uint)(_3448)) + (uint)(1);
      _3451 = (uint)((uint)(_3449)) + (uint)(1);
      if (!or(((uint)_3448 > (uint)_886), ((uint)_3449 > (uint)_887))) {
        _3457 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3448, _3449, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3459 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3450, _3449, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3461 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3448, _3451, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3463 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3450, _3451, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3466 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_3448, _3449, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _3474 = max(0.0f, (_841 - _3457.x));
        _3476 = max(0.0f, (_841 - _3461.x));
        _3490 = saturate(exp2((_3457.x - _841) * 432808.5f));  // [sem: expr_sat]
        _3492 = saturate(exp2((_3461.x - _841) * 432808.5f));  // [sem: expr_sat]
        _3502 = ((saturate(exp2((_3459.x - _841) * 432808.5f)) - _3490) * _3444) + _3490;
        _3503 = ((max(0.0f, (_841 - _3459.x)) - _3474) * _3444) + _3474;
        _3532 = (int)(_828) << 2;
        _3534 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3532) + (int)(58)))];
        _3535 = _3534.x;
        _3536 = _3534.y;
        _3537 = _3534.z;
        _3539 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3532) + (int)(59)))];
        _3540 = _3539.x;
        _3541 = _3539.y;
        _3542 = _3539.z;
        _3544 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3532) + (int)(60)))];
        _3545 = _3544.x;
        _3546 = _3544.y;
        _3547 = _3544.z;
        _3549 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3532) + (int)(61)))];
        _3550 = _3549.x;
        _3551 = _3549.y;
        _3552 = _3549.z;
        _3554 = mad(_3540, _3439, (_3535 * _3438));
        _3556 = mad(_3545, _3457.x, _3554) + _3550;
        _3558 = mad(_3541, _3439, (_3536 * _3438));
        _3560 = mad(_3546, _3457.x, _3558) + _3551;
        _3562 = mad(_3542, _3439, (_3537 * _3438));
        _3564 = mad(_3547, _3457.x, _3562) + _3552;
        _3565 = -4.0f - _873;
        _3583 = mad(_3545, _3459.x, _3554) + _3550;
        _3585 = mad(_3546, _3459.x, _3558) + _3551;
        _3587 = mad(_3547, _3459.x, _3562) + _3552;
        _3605 = mad(_3545, _3461.x, _3554) + _3550;
        _3607 = mad(_3546, _3461.x, _3558) + _3551;
        _3609 = mad(_3547, _3461.x, _3562) + _3552;
        _3627 = mad(_3545, _3463.x, _3554) + _3550;
        _3629 = mad(_3546, _3463.x, _3558) + _3551;
        _3631 = mad(_3547, _3463.x, _3562) + _3552;
        _3656 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3448, _3449, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_3556 + _3565), (_3565 - _3556)) * 0.25f), (max((_3560 + _3565), (_3565 - _3560)) * 0.25f)), (max((_3564 + _3565), (_3565 - _3564)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3450, _3449, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_3583 + _3565), (_3565 - _3583)) * 0.25f), (max((_3585 + _3565), (_3565 - _3585)) * 0.25f)), (max((_3587 + _3565), (_3565 - _3587)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3448, _3451, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_3605 + _3565), (_3565 - _3605)) * 0.25f), (max((_3607 + _3565), (_3565 - _3607)) * 0.25f)), (max((_3609 + _3565), (_3565 - _3609)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3450, _3451, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_3627 + _3565), (_3565 - _3627)) * 0.25f), (max((_3629 + _3565), (_3565 - _3629)) * 0.25f)), (max((_3631 + _3565), (_3565 - _3631)) * 0.25f)))))) * ((_3502 + -1.0f) + (((_3492 - _3502) + ((saturate(exp2((_3463.x - _841) * 432808.5f)) - _3492) * _3444)) * _3445))) + 1.0f);
        _3657 = ((((_3476 - _3503) + ((max(0.0f, (_841 - _3463.x)) - _3476) * _3444)) * _3445) + _3503);
        _3658 = false;
        _3659 = (half)(_3466.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3660 = (half)(_3466.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3661 = (half)(_3466.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _3656 = 1.0f;
        _3657 = 0.0f;
        _3658 = true;
        _3659 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3660 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3661 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_3658) {
        _3670 = ((half)(_3659 + _3413));
        _3671 = ((half)(_3660 + _3414));
        _3672 = ((half)(_3661 + _3415));
        _3673 = (_3656 + _3416);
        _3674 = (_3657 + _3417);
        _3675 = (_3418 + 1.0f);
      } else {
        _3670 = _3413;
        _3671 = _3414;
        _3672 = _3415;
        _3673 = _3416;
        _3674 = _3417;
        _3675 = _3418;
      }
      _3677 = (uint)((uint)((int)(_849) | (int)(11))) + (uint)(51);
      _3679 = (uint)((uint)(_3677)) >> 5;
      _3688 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_3679)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_3679)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_3677 & 30), 0));
      _3695 = ((_3688.x * _864) - _847) + _839;
      _3696 = ((_3688.y * _866) - _848) + _840;
      _3699 = (_3695 * _836) + -0.5f;
      _3700 = (_3696 * _572) + -0.5f;
      _3701 = frac(_3699);
      _3702 = frac(_3700);
      _3705 = (int)(floor(_3699));
      _3706 = (int)(floor(_3700));
      _3707 = (uint)((uint)(_3705)) + (uint)(1);
      _3708 = (uint)((uint)(_3706)) + (uint)(1);
      if (!or(((uint)_3705 > (uint)_886), ((uint)_3706 > (uint)_887))) {
        _3714 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3705, _3706, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3716 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3707, _3706, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3718 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3705, _3708, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3720 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3707, _3708, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3723 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_3705, _3706, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _3731 = max(0.0f, (_841 - _3714.x));
        _3733 = max(0.0f, (_841 - _3718.x));
        _3747 = saturate(exp2((_3714.x - _841) * 432808.5f));  // [sem: expr_sat]
        _3749 = saturate(exp2((_3718.x - _841) * 432808.5f));  // [sem: expr_sat]
        _3759 = ((saturate(exp2((_3716.x - _841) * 432808.5f)) - _3747) * _3701) + _3747;
        _3760 = ((max(0.0f, (_841 - _3716.x)) - _3731) * _3701) + _3731;
        _3789 = (int)(_828) << 2;
        _3791 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3789) + (int)(58)))];
        _3792 = _3791.x;
        _3793 = _3791.y;
        _3794 = _3791.z;
        _3796 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3789) + (int)(59)))];
        _3797 = _3796.x;
        _3798 = _3796.y;
        _3799 = _3796.z;
        _3801 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3789) + (int)(60)))];
        _3802 = _3801.x;
        _3803 = _3801.y;
        _3804 = _3801.z;
        _3806 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3789) + (int)(61)))];
        _3807 = _3806.x;
        _3808 = _3806.y;
        _3809 = _3806.z;
        _3811 = mad(_3797, _3696, (_3792 * _3695));
        _3813 = mad(_3802, _3714.x, _3811) + _3807;
        _3815 = mad(_3798, _3696, (_3793 * _3695));
        _3817 = mad(_3803, _3714.x, _3815) + _3808;
        _3819 = mad(_3799, _3696, (_3794 * _3695));
        _3821 = mad(_3804, _3714.x, _3819) + _3809;
        _3822 = -4.0f - _873;
        _3840 = mad(_3802, _3716.x, _3811) + _3807;
        _3842 = mad(_3803, _3716.x, _3815) + _3808;
        _3844 = mad(_3804, _3716.x, _3819) + _3809;
        _3862 = mad(_3802, _3718.x, _3811) + _3807;
        _3864 = mad(_3803, _3718.x, _3815) + _3808;
        _3866 = mad(_3804, _3718.x, _3819) + _3809;
        _3884 = mad(_3802, _3720.x, _3811) + _3807;
        _3886 = mad(_3803, _3720.x, _3815) + _3808;
        _3888 = mad(_3804, _3720.x, _3819) + _3809;
        _3913 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3705, _3706, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_3813 + _3822), (_3822 - _3813)) * 0.25f), (max((_3817 + _3822), (_3822 - _3817)) * 0.25f)), (max((_3821 + _3822), (_3822 - _3821)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3707, _3706, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_3840 + _3822), (_3822 - _3840)) * 0.25f), (max((_3842 + _3822), (_3822 - _3842)) * 0.25f)), (max((_3844 + _3822), (_3822 - _3844)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3705, _3708, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_3862 + _3822), (_3822 - _3862)) * 0.25f), (max((_3864 + _3822), (_3822 - _3864)) * 0.25f)), (max((_3866 + _3822), (_3822 - _3866)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3707, _3708, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_3884 + _3822), (_3822 - _3884)) * 0.25f), (max((_3886 + _3822), (_3822 - _3886)) * 0.25f)), (max((_3888 + _3822), (_3822 - _3888)) * 0.25f)))))) * ((_3759 + -1.0f) + (((_3749 - _3759) + ((saturate(exp2((_3720.x - _841) * 432808.5f)) - _3749) * _3701)) * _3702))) + 1.0f);
        _3914 = ((((_3733 - _3760) + ((max(0.0f, (_841 - _3720.x)) - _3733) * _3701)) * _3702) + _3760);
        _3915 = false;
        _3916 = (half)(_3723.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3917 = (half)(_3723.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3918 = (half)(_3723.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _3913 = 1.0f;
        _3914 = 0.0f;
        _3915 = true;
        _3916 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3917 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3918 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_3915) {
        _3927 = ((half)(_3916 + _3670));
        _3928 = ((half)(_3917 + _3671));
        _3929 = ((half)(_3918 + _3672));
        _3930 = (_3913 + _3673);
        _3931 = (_3914 + _3674);
        _3932 = (_3675 + 1.0f);
      } else {
        _3927 = _3670;
        _3928 = _3671;
        _3929 = _3672;
        _3930 = _3673;
        _3931 = _3674;
        _3932 = _3675;
      }
      _3934 = (uint)((uint)((int)(_849) | (int)(12))) + (uint)(51);
      _3936 = (uint)((uint)(_3934)) >> 5;
      _3945 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_3936)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_3936)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_3934 & 31), 0));
      _3952 = ((_3945.x * _864) - _847) + _839;
      _3953 = ((_3945.y * _866) - _848) + _840;
      _3956 = (_3952 * _836) + -0.5f;
      _3957 = (_3953 * _572) + -0.5f;
      _3958 = frac(_3956);
      _3959 = frac(_3957);
      _3962 = (int)(floor(_3956));
      _3963 = (int)(floor(_3957));
      _3964 = (uint)((uint)(_3962)) + (uint)(1);
      _3965 = (uint)((uint)(_3963)) + (uint)(1);
      if (!or(((uint)_3962 > (uint)_886), ((uint)_3963 > (uint)_887))) {
        _3971 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3962, _3963, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3973 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3964, _3963, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3975 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3962, _3965, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3977 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3964, _3965, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3980 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_3962, _3963, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _3988 = max(0.0f, (_841 - _3971.x));
        _3990 = max(0.0f, (_841 - _3975.x));
        _4004 = saturate(exp2((_3971.x - _841) * 432808.5f));  // [sem: expr_sat]
        _4006 = saturate(exp2((_3975.x - _841) * 432808.5f));  // [sem: expr_sat]
        _4016 = ((saturate(exp2((_3973.x - _841) * 432808.5f)) - _4004) * _3958) + _4004;
        _4017 = ((max(0.0f, (_841 - _3973.x)) - _3988) * _3958) + _3988;
        _4046 = (int)(_828) << 2;
        _4048 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4046) + (int)(58)))];
        _4049 = _4048.x;
        _4050 = _4048.y;
        _4051 = _4048.z;
        _4053 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4046) + (int)(59)))];
        _4054 = _4053.x;
        _4055 = _4053.y;
        _4056 = _4053.z;
        _4058 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4046) + (int)(60)))];
        _4059 = _4058.x;
        _4060 = _4058.y;
        _4061 = _4058.z;
        _4063 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4046) + (int)(61)))];
        _4064 = _4063.x;
        _4065 = _4063.y;
        _4066 = _4063.z;
        _4068 = mad(_4054, _3953, (_4049 * _3952));
        _4070 = mad(_4059, _3971.x, _4068) + _4064;
        _4072 = mad(_4055, _3953, (_4050 * _3952));
        _4074 = mad(_4060, _3971.x, _4072) + _4065;
        _4076 = mad(_4056, _3953, (_4051 * _3952));
        _4078 = mad(_4061, _3971.x, _4076) + _4066;
        _4079 = -4.0f - _873;
        _4097 = mad(_4059, _3973.x, _4068) + _4064;
        _4099 = mad(_4060, _3973.x, _4072) + _4065;
        _4101 = mad(_4061, _3973.x, _4076) + _4066;
        _4119 = mad(_4059, _3975.x, _4068) + _4064;
        _4121 = mad(_4060, _3975.x, _4072) + _4065;
        _4123 = mad(_4061, _3975.x, _4076) + _4066;
        _4141 = mad(_4059, _3977.x, _4068) + _4064;
        _4143 = mad(_4060, _3977.x, _4072) + _4065;
        _4145 = mad(_4061, _3977.x, _4076) + _4066;
        _4170 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3962, _3963, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_4070 + _4079), (_4079 - _4070)) * 0.25f), (max((_4074 + _4079), (_4079 - _4074)) * 0.25f)), (max((_4078 + _4079), (_4079 - _4078)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3964, _3963, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_4097 + _4079), (_4079 - _4097)) * 0.25f), (max((_4099 + _4079), (_4079 - _4099)) * 0.25f)), (max((_4101 + _4079), (_4079 - _4101)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3962, _3965, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_4119 + _4079), (_4079 - _4119)) * 0.25f), (max((_4121 + _4079), (_4079 - _4121)) * 0.25f)), (max((_4123 + _4079), (_4079 - _4123)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3964, _3965, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_4141 + _4079), (_4079 - _4141)) * 0.25f), (max((_4143 + _4079), (_4079 - _4143)) * 0.25f)), (max((_4145 + _4079), (_4079 - _4145)) * 0.25f)))))) * ((_4016 + -1.0f) + (((_4006 - _4016) + ((saturate(exp2((_3977.x - _841) * 432808.5f)) - _4006) * _3958)) * _3959))) + 1.0f);
        _4171 = ((((_3990 - _4017) + ((max(0.0f, (_841 - _3977.x)) - _3990) * _3958)) * _3959) + _4017);
        _4172 = false;
        _4173 = (half)(_3980.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4174 = (half)(_3980.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4175 = (half)(_3980.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _4170 = 1.0f;
        _4171 = 0.0f;
        _4172 = true;
        _4173 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4174 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4175 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_4172) {
        _4184 = ((half)(_4173 + _3927));
        _4185 = ((half)(_4174 + _3928));
        _4186 = ((half)(_4175 + _3929));
        _4187 = (_4170 + _3930);
        _4188 = (_4171 + _3931);
        _4189 = (_3932 + 1.0f);
      } else {
        _4184 = _3927;
        _4185 = _3928;
        _4186 = _3929;
        _4187 = _3930;
        _4188 = _3931;
        _4189 = _3932;
      }
      _4191 = (uint)((uint)((int)(_849) | (int)(13))) + (uint)(51);
      _4193 = (uint)((uint)(_4191)) >> 5;
      _4202 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_4193)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_4193)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_4191 & 16), 0));
      _4209 = ((_4202.x * _864) - _847) + _839;
      _4210 = ((_4202.y * _866) - _848) + _840;
      _4213 = (_4209 * _836) + -0.5f;
      _4214 = (_4210 * _572) + -0.5f;
      _4215 = frac(_4213);
      _4216 = frac(_4214);
      _4219 = (int)(floor(_4213));
      _4220 = (int)(floor(_4214));
      _4221 = (uint)((uint)(_4219)) + (uint)(1);
      _4222 = (uint)((uint)(_4220)) + (uint)(1);
      if (!or(((uint)_4219 > (uint)_886), ((uint)_4220 > (uint)_887))) {
        _4228 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4219, _4220, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4230 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4221, _4220, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4232 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4219, _4222, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4234 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4221, _4222, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4237 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_4219, _4220, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _4245 = max(0.0f, (_841 - _4228.x));
        _4247 = max(0.0f, (_841 - _4232.x));
        _4261 = saturate(exp2((_4228.x - _841) * 432808.5f));  // [sem: expr_sat]
        _4263 = saturate(exp2((_4232.x - _841) * 432808.5f));  // [sem: expr_sat]
        _4273 = ((saturate(exp2((_4230.x - _841) * 432808.5f)) - _4261) * _4215) + _4261;
        _4274 = ((max(0.0f, (_841 - _4230.x)) - _4245) * _4215) + _4245;
        _4303 = (int)(_828) << 2;
        _4305 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4303) + (int)(58)))];
        _4306 = _4305.x;
        _4307 = _4305.y;
        _4308 = _4305.z;
        _4310 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4303) + (int)(59)))];
        _4311 = _4310.x;
        _4312 = _4310.y;
        _4313 = _4310.z;
        _4315 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4303) + (int)(60)))];
        _4316 = _4315.x;
        _4317 = _4315.y;
        _4318 = _4315.z;
        _4320 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4303) + (int)(61)))];
        _4321 = _4320.x;
        _4322 = _4320.y;
        _4323 = _4320.z;
        _4325 = mad(_4311, _4210, (_4306 * _4209));
        _4327 = mad(_4316, _4228.x, _4325) + _4321;
        _4329 = mad(_4312, _4210, (_4307 * _4209));
        _4331 = mad(_4317, _4228.x, _4329) + _4322;
        _4333 = mad(_4313, _4210, (_4308 * _4209));
        _4335 = mad(_4318, _4228.x, _4333) + _4323;
        _4336 = -4.0f - _873;
        _4354 = mad(_4316, _4230.x, _4325) + _4321;
        _4356 = mad(_4317, _4230.x, _4329) + _4322;
        _4358 = mad(_4318, _4230.x, _4333) + _4323;
        _4376 = mad(_4316, _4232.x, _4325) + _4321;
        _4378 = mad(_4317, _4232.x, _4329) + _4322;
        _4380 = mad(_4318, _4232.x, _4333) + _4323;
        _4398 = mad(_4316, _4234.x, _4325) + _4321;
        _4400 = mad(_4317, _4234.x, _4329) + _4322;
        _4402 = mad(_4318, _4234.x, _4333) + _4323;
        _4427 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4219, _4220, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_4327 + _4336), (_4336 - _4327)) * 0.25f), (max((_4331 + _4336), (_4336 - _4331)) * 0.25f)), (max((_4335 + _4336), (_4336 - _4335)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4221, _4220, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_4354 + _4336), (_4336 - _4354)) * 0.25f), (max((_4356 + _4336), (_4336 - _4356)) * 0.25f)), (max((_4358 + _4336), (_4336 - _4358)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4219, _4222, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_4376 + _4336), (_4336 - _4376)) * 0.25f), (max((_4378 + _4336), (_4336 - _4378)) * 0.25f)), (max((_4380 + _4336), (_4336 - _4380)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4221, _4222, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_4398 + _4336), (_4336 - _4398)) * 0.25f), (max((_4400 + _4336), (_4336 - _4400)) * 0.25f)), (max((_4402 + _4336), (_4336 - _4402)) * 0.25f)))))) * ((_4273 + -1.0f) + (((_4263 - _4273) + ((saturate(exp2((_4234.x - _841) * 432808.5f)) - _4263) * _4215)) * _4216))) + 1.0f);
        _4428 = ((((_4247 - _4274) + ((max(0.0f, (_841 - _4234.x)) - _4247) * _4215)) * _4216) + _4274);
        _4429 = false;
        _4430 = (half)(_4237.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4431 = (half)(_4237.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4432 = (half)(_4237.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _4427 = 1.0f;
        _4428 = 0.0f;
        _4429 = true;
        _4430 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4431 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4432 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_4429) {
        _4441 = ((half)(_4430 + _4184));
        _4442 = ((half)(_4431 + _4185));
        _4443 = ((half)(_4432 + _4186));
        _4444 = (_4427 + _4187);
        _4445 = (_4428 + _4188);
        _4446 = (_4189 + 1.0f);
      } else {
        _4441 = _4184;
        _4442 = _4185;
        _4443 = _4186;
        _4444 = _4187;
        _4445 = _4188;
        _4446 = _4189;
      }
      _4448 = (uint)((uint)((int)(_849) | (int)(14))) + (uint)(51);
      _4450 = (uint)((uint)(_4448)) >> 5;
      _4459 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_4450)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_4450)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_4448 & 17), 0));
      _4466 = ((_4459.x * _864) - _847) + _839;
      _4467 = ((_4459.y * _866) - _848) + _840;
      _4470 = (_4466 * _836) + -0.5f;
      _4471 = (_4467 * _572) + -0.5f;
      _4472 = frac(_4470);
      _4473 = frac(_4471);
      _4476 = (int)(floor(_4470));
      _4477 = (int)(floor(_4471));
      _4478 = (uint)((uint)(_4476)) + (uint)(1);
      _4479 = (uint)((uint)(_4477)) + (uint)(1);
      if (!or(((uint)_4476 > (uint)_886), ((uint)_4477 > (uint)_887))) {
        _4485 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4476, _4477, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4487 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4478, _4477, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4489 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4476, _4479, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4491 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4478, _4479, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4494 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_4476, _4477, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _4502 = max(0.0f, (_841 - _4485.x));
        _4504 = max(0.0f, (_841 - _4489.x));
        _4518 = saturate(exp2((_4485.x - _841) * 432808.5f));  // [sem: expr_sat]
        _4520 = saturate(exp2((_4489.x - _841) * 432808.5f));  // [sem: expr_sat]
        _4530 = ((saturate(exp2((_4487.x - _841) * 432808.5f)) - _4518) * _4472) + _4518;
        _4531 = ((max(0.0f, (_841 - _4487.x)) - _4502) * _4472) + _4502;
        _4560 = (int)(_828) << 2;
        _4562 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4560) + (int)(58)))];
        _4563 = _4562.x;
        _4564 = _4562.y;
        _4565 = _4562.z;
        _4567 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4560) + (int)(59)))];
        _4568 = _4567.x;
        _4569 = _4567.y;
        _4570 = _4567.z;
        _4572 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4560) + (int)(60)))];
        _4573 = _4572.x;
        _4574 = _4572.y;
        _4575 = _4572.z;
        _4577 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4560) + (int)(61)))];
        _4578 = _4577.x;
        _4579 = _4577.y;
        _4580 = _4577.z;
        _4582 = mad(_4568, _4467, (_4563 * _4466));
        _4584 = mad(_4573, _4485.x, _4582) + _4578;
        _4586 = mad(_4569, _4467, (_4564 * _4466));
        _4588 = mad(_4574, _4485.x, _4586) + _4579;
        _4590 = mad(_4570, _4467, (_4565 * _4466));
        _4592 = mad(_4575, _4485.x, _4590) + _4580;
        _4593 = -4.0f - _873;
        _4611 = mad(_4573, _4487.x, _4582) + _4578;
        _4613 = mad(_4574, _4487.x, _4586) + _4579;
        _4615 = mad(_4575, _4487.x, _4590) + _4580;
        _4633 = mad(_4573, _4489.x, _4582) + _4578;
        _4635 = mad(_4574, _4489.x, _4586) + _4579;
        _4637 = mad(_4575, _4489.x, _4590) + _4580;
        _4655 = mad(_4573, _4491.x, _4582) + _4578;
        _4657 = mad(_4574, _4491.x, _4586) + _4579;
        _4659 = mad(_4575, _4491.x, _4590) + _4580;
        _4684 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4476, _4477, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_4584 + _4593), (_4593 - _4584)) * 0.25f), (max((_4588 + _4593), (_4593 - _4588)) * 0.25f)), (max((_4592 + _4593), (_4593 - _4592)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4478, _4477, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_4611 + _4593), (_4593 - _4611)) * 0.25f), (max((_4613 + _4593), (_4593 - _4613)) * 0.25f)), (max((_4615 + _4593), (_4593 - _4615)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4476, _4479, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_4633 + _4593), (_4593 - _4633)) * 0.25f), (max((_4635 + _4593), (_4593 - _4635)) * 0.25f)), (max((_4637 + _4593), (_4593 - _4637)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4478, _4479, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_4655 + _4593), (_4593 - _4655)) * 0.25f), (max((_4657 + _4593), (_4593 - _4657)) * 0.25f)), (max((_4659 + _4593), (_4593 - _4659)) * 0.25f)))))) * ((_4530 + -1.0f) + (((_4520 - _4530) + ((saturate(exp2((_4491.x - _841) * 432808.5f)) - _4520) * _4472)) * _4473))) + 1.0f);
        _4685 = ((((_4504 - _4531) + ((max(0.0f, (_841 - _4491.x)) - _4504) * _4472)) * _4473) + _4531);
        _4686 = false;
        _4687 = (half)(_4494.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4688 = (half)(_4494.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4689 = (half)(_4494.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _4684 = 1.0f;
        _4685 = 0.0f;
        _4686 = true;
        _4687 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4688 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4689 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_4686) {
        _4698 = ((half)(_4687 + _4441));
        _4699 = ((half)(_4688 + _4442));
        _4700 = ((half)(_4689 + _4443));
        _4701 = (_4684 + _4444);
        _4702 = (_4685 + _4445);
        _4703 = (_4446 + 1.0f);
      } else {
        _4698 = _4441;
        _4699 = _4442;
        _4700 = _4443;
        _4701 = _4444;
        _4702 = _4445;
        _4703 = _4446;
      }
      _4705 = (uint)((uint)((int)(_849) | (int)(15))) + (uint)(51);
      _4707 = (uint)((uint)(_4705)) >> 5;
      _4716 = __3__36__0__0__g_FASTNoise3D.Load(int4((((int)((uint)((uint)((uint)((uint)((uint)(_4707)) * (uint)(-1052792407)) >> 25)) + (uint)((uint)(_59)))) & 127), (((int)((uint)((uint)((uint)((uint)((uint)(_4707)) * (uint)(-1847521883)) >> 25)) + (uint)((uint)(_60)))) & 127), (_4705 & 18), 0));
      _4723 = ((_4716.x * _864) - _847) + _839;
      _4724 = ((_4716.y * _866) - _848) + _840;
      _4727 = (_4723 * _836) + -0.5f;
      _4728 = (_4724 * _572) + -0.5f;
      _4729 = frac(_4727);
      _4730 = frac(_4728);
      _4733 = (int)(floor(_4727));
      _4734 = (int)(floor(_4728));
      _4735 = (uint)((uint)(_4733)) + (uint)(1);
      _4736 = (uint)((uint)(_4734)) + (uint)(1);
      if (!or(((uint)_4733 > (uint)_886), ((uint)_4734 > (uint)_887))) {
        _4742 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4733, _4734, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4744 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4735, _4734, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4746 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4733, _4736, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4748 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4735, _4736, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4751 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_4733, _4734, _828, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _4759 = max(0.0f, (_841 - _4742.x));
        _4761 = max(0.0f, (_841 - _4746.x));
        _4775 = saturate(exp2((_4742.x - _841) * 432808.5f));  // [sem: expr_sat]
        _4777 = saturate(exp2((_4746.x - _841) * 432808.5f));  // [sem: expr_sat]
        _4787 = ((saturate(exp2((_4744.x - _841) * 432808.5f)) - _4775) * _4729) + _4775;
        _4788 = ((max(0.0f, (_841 - _4744.x)) - _4759) * _4729) + _4759;
        _4817 = (int)(_828) << 2;
        _4819 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4817) + (int)(58)))];
        _4820 = _4819.x;
        _4821 = _4819.y;
        _4822 = _4819.z;
        _4824 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4817) + (int)(59)))];
        _4825 = _4824.x;
        _4826 = _4824.y;
        _4827 = _4824.z;
        _4829 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4817) + (int)(60)))];
        _4830 = _4829.x;
        _4831 = _4829.y;
        _4832 = _4829.z;
        _4834 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4817) + (int)(61)))];
        _4835 = _4834.x;
        _4836 = _4834.y;
        _4837 = _4834.z;
        _4839 = mad(_4825, _4724, (_4820 * _4723));
        _4841 = mad(_4830, _4742.x, _4839) + _4835;
        _4843 = mad(_4826, _4724, (_4821 * _4723));
        _4845 = mad(_4831, _4742.x, _4843) + _4836;
        _4847 = mad(_4827, _4724, (_4822 * _4723));
        _4849 = mad(_4832, _4742.x, _4847) + _4837;
        _4850 = -4.0f - _873;
        _4868 = mad(_4830, _4744.x, _4839) + _4835;
        _4870 = mad(_4831, _4744.x, _4843) + _4836;
        _4872 = mad(_4832, _4744.x, _4847) + _4837;
        _4890 = mad(_4830, _4746.x, _4839) + _4835;
        _4892 = mad(_4831, _4746.x, _4843) + _4836;
        _4894 = mad(_4832, _4746.x, _4847) + _4837;
        _4912 = mad(_4830, _4748.x, _4839) + _4835;
        _4914 = mad(_4831, _4748.x, _4843) + _4836;
        _4916 = mad(_4832, _4748.x, _4847) + _4837;
        _4941 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4733, _4734, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_4841 + _4850), (_4850 - _4841)) * 0.25f), (max((_4845 + _4850), (_4850 - _4845)) * 0.25f)), (max((_4849 + _4850), (_4850 - _4849)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4735, _4734, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_4868 + _4850), (_4850 - _4868)) * 0.25f), (max((_4870 + _4850), (_4850 - _4870)) * 0.25f)), (max((_4872 + _4850), (_4850 - _4872)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4733, _4736, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_4890 + _4850), (_4850 - _4890)) * 0.25f), (max((_4892 + _4850), (_4850 - _4892)) * 0.25f)), (max((_4894 + _4850), (_4850 - _4894)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4735, _4736, _828, 0)))).x) & 1) != 0))), saturate(max(max((max((_4912 + _4850), (_4850 - _4912)) * 0.25f), (max((_4914 + _4850), (_4850 - _4914)) * 0.25f)), (max((_4916 + _4850), (_4850 - _4916)) * 0.25f)))))) * ((_4787 + -1.0f) + (((_4777 - _4787) + ((saturate(exp2((_4748.x - _841) * 432808.5f)) - _4777) * _4729)) * _4730))) + 1.0f);
        _4942 = ((((_4761 - _4788) + ((max(0.0f, (_841 - _4748.x)) - _4761) * _4729)) * _4730) + _4788);
        _4943 = false;
        _4944 = (half)(_4751.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4945 = (half)(_4751.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4946 = (half)(_4751.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _4941 = 1.0f;
        _4942 = 0.0f;
        _4943 = true;
        _4944 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4945 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4946 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_4943) {
        _4955 = ((half)(_4944 + _4698));
        _4956 = ((half)(_4945 + _4699));
        _4957 = ((half)(_4946 + _4700));
        _4958 = (_4941 + _4701);
        _4959 = (_4942 + _4702);
        _4960 = (_4703 + 1.0f);
      } else {
        _4955 = _4698;
        _4956 = _4699;
        _4957 = _4700;
        _4958 = _4701;
        _4959 = _4702;
        _4960 = _4703;
      }
      _4962 = 1.0f / max(_4960, 1.0f);
      _4972 = max((_4960 + 1.0f), 1.0f);
      _4976 = half(float(_4955 + _4944) / _4972);
      _4977 = half(float(_4956 + _4945) / _4972);
      _4978 = half(float(_4957 + _4946) / _4972);
      if (_828 == 1) {
        _4981 = float(_4976);
        _4982 = float(_4977);
        _4983 = float(_4978);
        _4984 = -0.0f - _713;
        _4998 = (half)(half((_4981 + _713) + (_4981 * _4984)));
        _4999 = (half)(half((_4982 + _713) + (_4982 * _4984)));
        _5000 = (half)(half((_4983 + _713) + (_4983 * _4984)));
      } else {
        _4998 = _4976;
        _4999 = _4977;
        _5000 = _4978;
      }
      _5151 = min(_555, min((_4962 * _4958), ((__3__36__0__0__g_raytracedShadow.Load(int3(_59, _60, 0))).x)));  // [sem: expr_sat]
      _5152 = (_4962 * _4959);  // [sem: expr_sat]
      _5153 = _4998;
      _5154 = _4999;
      _5155 = _5000;
    }
    _5156 = (_827 != 0);
    _5158 = min(_555, select(_5156, _5151, 1.0f));
    _5162 = select((_711 != 0), select(_5156, (_5152 * 400.0f), 4e+06f), 1.0f);
    _5174 = _shadowAOParams.x;
    _5177 = (_5158 - (_5174 * _5158)) + _5174;
    [branch]
    if (_5177 > 0.0f) {
      _5187 = _77 & 126;
      _5188 = (_5187 == 64);
      _5189 = (_81 == 66);
      _5190 = or(_5188, _5189);
      _5191 = select(_5190, 2.0f, 4.0f);
      _5194 = _sunDirection.y;
      bool __branch_chain_5186;
      if (_5194 > 0.0f) {
        __branch_chain_5186 = true;
      } else {
        _5198 = _moonDirection.y;
        if (_5194 > _5198) {
          __branch_chain_5186 = true;
        } else {
          __branch_chain_5186 = false;
        }
      }
      if (__branch_chain_5186) {
        _5201 = _sunDirection.x;
        _5202 = _sunDirection.z;
        _5207 = _5201;
        _5208 = _5194;
        _5209 = _5202;
      } else {
        _5204 = _moonDirection.x;
        _5205 = _moonDirection.z;
        _5207 = _5204;
        _5208 = _5198;
        _5209 = _5205;
      }
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Seeds the contact-shadow ray carriers with the unrotated sun/moon direction and the
      //              shaded world-space position. Doing it here, immediately after the dominant light is
      //              chosen, covers every path inside this shadow-evaluation gate, including ones that
      //              skip the later refinement. Paths that skip this gate entirely never run the micro
      //              detail helper (its call is gated on the same condition) and the carriers fall back
      //              to their zero initializers. This block only copies values and changes no native
      //              result.
      _rndxMicroDirX = _5207;
      _rndxMicroDirY = _5208;
      _rndxMicroDirZ = _5209;
      _rndxMicroWorldPosX = _153;
      _rndxMicroWorldPosY = _154;
      _rndxMicroWorldPosZ = _155;
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _5210 = _59 & 3;
      _5214 = _60 & 3;
      _5220 = (uint)((uint)((uint)(_168)) * (uint)(1551)) + (uint)((uint)((int)(((int)((int)((int)(_5214) << 1) | (int)(_5214)) << 1) & 10) | (int)(((int)((int)(_5210) << 1) | (int)(_5210)) & 5)));
      _5225 = (int)(((int)((uint)((uint)(_5220)) << 2)) & -858993460) | (int)(((uint)((uint)(_5220)) >> 2) & 858993459);
      _5230 = (int)(((int)((uint)((uint)(_5225)) << 1)) & 10) | (int)(((uint)((uint)(_5225)) >> 1) & 21);
      _5231 = (float)((uint)((uint)(_168)));
      _5242 = (frac(((_5231 * 92.0f) + _61) * 0.0078125f) * 128.0f) + -64.34062f;
      _5243 = (frac(((_5231 * 71.0f) + _62) * 0.0078125f) * 128.0f) + -72.46562f;
      _5248 = frac(dot(float3((_5242 * _5242), (_5243 * _5243), (_5243 * _5242)), float3(20.390625f, 60.703125f, 2.4281209f)));
      _5263 = _shadowAOParams.z;
      _5264 = frac((((float)((uint)((uint)(((int)((uint)(_5248 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_5230)))) * 0.03125f)) * 6.2831855f;
      _5268 = (((1.0f - _5263) * 2.3283064e-10f) * ((float)((uint)((uint)(reversebits(_5230) ^ ((int)((uint)(_5248 * 2.8747837e+08f)))))))) + _5263;
      _5271 = sqrt(1.0f - (_5268 * _5268));
      _5274 = cos(_5264) * _5271;
      _5275 = sin(_5264) * _5271;
      _5277 = select((_5209 >= 0.0f), 1.0f, -1.0f);
      _5280 = -0.0f - (1.0f / (_5277 + _5209));
      _5281 = _5208 * _5280;
      _5282 = _5281 * _5207;
      _5283 = _5277 * _5207;
      _5292 = mad(_5268, _5207, mad(_5275, _5282, ((((_5283 * _5207) * _5280) + 1.0f) * _5274)));
      _5296 = mad(_5268, _5208, mad(_5275, (_5277 + (_5281 * _5208)), ((_5274 * _5277) * _5282)));
      _5300 = mad(_5268, _5209, mad(_5275, (-0.0f - _5208), (-0.0f - (_5283 * _5274))));
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla contact-shadow ray direction is the sun/moon direction rotated onto a
      //              randomly sampled cone that changes every frame, which the shadow denoiser is expected
      //              to resolve. Contact Micro Shadows adds extra sub-pixel occlusion on top of this march,
      //              and the per-frame cone wobble makes that added detail crawl and shimmer between frames.
      //              While any Contact Micro Shadows quality level is active this substitutes the unrotated
      //              light direction so the added detail is temporally stable; with the feature Off the
      //              vanilla jittered direction is left untouched.
      if (CONTACT_SHADOW_STABLE_DIRECTION == 1.f) {
        _5292 = _5207;
        _5296 = _5208;
        _5300 = _5209;
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _5301 = select(_5188, 10, 8);
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      // Description: The game's sample count is also its unit for the ray's shortest length (a step is never under
      //              one pixel), the first sample's distance and the hit fade. With the raised count those units
      //              shrank: rays shorter than the count were stretched to it and every pixel's first sample sat
      //              on its neighbouring texel, a one-pixel depth test that the per-frame jitter flips on stone
      //              relief. The raised count now only adds samples between the game's own, at most one per
      //              pixel of ray, and the start and fade stay in the game's steps. Off with Displaced Surface
      //              Flicker Fix off; with the tuning off the count is the game's and nothing changes.
      int _rndxMarchNativeCount = _5301;
      float _rndxMarchUnit = 1.0f;
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla screen-space contact-shadow ray takes only 8 or 10 march steps depending
      //              on the material class, which undersamples thin and small occluders and leaves gaps in
      //              the contact darkening. While a Contact Micro Shadows quality level is active this
      //              raises the step count toward the quality-dependent ray-traced-lane target; at the Off
      //              value the tuning weight is 0 and the vanilla step count is used unchanged.
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f) {
        _5301 = (int)(lerp(float(_5301), CONTACT_SHADOW_RT_MARCH_SAMPLES, CONTACT_SHADOW_RT_TUNING) + 0.5f);
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      // RenoDX: >>> [Patch: FarContactMarchLab]
      // Description: The game's long contact march takes 8 or 10 samples over a reach of 3% of the
      //              view depth, about 50 pixels at any distance, so a caster a few pixels wide is stepped over
      //              in most frames. Inside the ray traced range that costs little: the trace and the per-frame
      //              shadow maps hold what the march misses. Past it (128 units) the march is the only layer
      //              that sees people, animals and carts. From half that range outward the sample count rises
      //              to the count the previous tuning used everywhere; the near field stays the game's own.
      float _labFarMarch = (MICRO_SHADOW_LAB_MARCH >= 2.f) ? smoothstep(64.0f, 128.0f, 1.0f / _157) : 0.0f;
      if (_labFarMarch > 0.0f) {
        _5301 = (int)(lerp(float(_5301), max(float(_5301), MICRO_SHADOW_LAB_MARCH_SAMPLES), _labFarMarch) + 0.5f);
      }
      // RenoDX: <<< [Patch: FarContactMarchLab]
      if (!_171) {
        _5307 = min(0.5f, ((_116 * 0.0025f) + 0.25f));
      } else {
        _5307 = 1.0f;
      }
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Sets how far along the light direction the contact shadow is allowed to march.
      //              Vanilla caps this path at a 0.01 world-space reach, which is too short to pick up
      //              contact occlusion from anything larger than immediate sub-pixel detail. The lerp
      //              extends the reach toward the quality-dependent ray-traced-lane target; at the Off
      //              value the tuning weight is 0 and the lerp returns the vanilla 0.01 exactly.
      _5313 = ((abs(_5208) * (select(_5190, 12.0f, 2.0f) - _5191)) + _5191) * select(_171, lerp(0.01f, CONTACT_SHADOW_RT_REACH_TARGET, CONTACT_SHADOW_RT_TUNING), 0.1f);
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_171) {
        _5323 = max((_116 * select(or((_81 == 40), ((uint)((int)(_81) + (int)(-11)) < (uint)9)), 0.008f, 0.03f)), _5313);
      } else {
        _5323 = _5313;
      }
      // RenoDX: >>> [Patch: FarContactMarchLab]
      // Description: How far along the light a caster lies is its height over the receiver divided
      //              by the sine of the light's elevation; the game's reach knows only the view depth. With a
      //              low sun it ends at a figure's feet. Over the same distance band the reach grows to what a
      //              rider needs, and the sample count with it so the step, and with it the depth window, stay
      //              as they were. Receivers that are figures keep the game's short reach.
      if (MICRO_SHADOW_LAB_MARCH >= 3.f && _labFarMarch > 0.0f && !_171) {
        float _labNativeReach = _5323;
        float _labSunReach = MICRO_SHADOW_LAB_CASTER_HEIGHT / max(abs(_5208), 0.12f);
        _5323 = lerp(_labNativeReach, max(_labNativeReach, _labSunReach), _labFarMarch);
        _5301 = min((int)(float(_5301) * _5323 / max(_labNativeReach, 1e-4f) + 0.5f), 48);
      }
      // RenoDX: <<< [Patch: FarContactMarchLab]
      _5335 = _terrainNormalParams.z;
      _5336 = (_5335 > 0.0f);
      if (_5336) {
        _5340 = (float)((uint)((uint)(((int)((uint)((uint)(_168)) * (uint)(73))) & 255)));
        _5499 = frac(frac(dot(float2(((_5340 * 32.665f) + _61), ((_5340 * 11.815f) + _62)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
      } else {
        _5360 = (uint)((uint)((((int)((uint)((uint)((uint)(_168)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_168)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_168)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_62 * _829) + _61));
        _5368 = (uint)((uint)((((int)((uint)((uint)((uint)(_5360)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_5360)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_5360)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_168));
        _5376 = (uint)((uint)((((int)((uint)((uint)((uint)(_5368)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_5368)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_5368)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_5360));
        _5384 = (uint)((uint)((((int)((uint)((uint)((uint)(_5376)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_5376)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_5376)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_5368));
        _5392 = (uint)((uint)((((int)((uint)((uint)((uint)(_5384)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_5384)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_5384)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_5376));
        _5400 = (uint)((uint)((((int)((uint)((uint)((uint)(_5392)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_5392)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_5392)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_5384));
        _5408 = (uint)((uint)((((int)((uint)((uint)((uint)(_5400)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_5400)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_5400)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_5392));
        _5416 = (uint)((uint)((((int)((uint)((uint)((uint)(_5408)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_5408)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_5408)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_5400));
        _5424 = (uint)((uint)((((int)((uint)((uint)((uint)(_5416)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_5416)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_5416)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_5408));
        _5432 = (uint)((uint)((((int)((uint)((uint)((uint)(_5424)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_5424)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_5424)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_5416));
        _5440 = (uint)((uint)((((int)((uint)((uint)((uint)(_5432)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_5432)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_5432)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_5424));
        _5448 = (uint)((uint)((((int)((uint)((uint)((uint)(_5440)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_5440)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_5440)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_5432));
        _5456 = (uint)((uint)((((int)((uint)((uint)((uint)(_5448)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_5448)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_5448)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_5440));
        _5464 = (uint)((uint)((((int)((uint)((uint)((uint)(_5456)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_5456)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_5456)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_5448));
        _5472 = (uint)((uint)((((int)((uint)((uint)((uint)(_5464)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_5464)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_5464)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_5456));
        _5480 = (uint)((uint)((((int)((uint)((uint)((uint)(_5472)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_5472)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_5472)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_5464));
        if ((_5472 & 16777215) == 0) {
          _5493 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_5480)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_5480)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_5480)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_5472))));
        } else {
          _5493 = _5472;
        }
        _5499 = (((float)((uint)((uint)(((int)((uint)((uint)(_5493)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f);
      }
      if (and((_81 == 15), (!or(_5189, and((_81 != 15), ((uint)((int)(_81) + (int)(-12)) < (uint)7)))))) {
        // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
        // Description: The contact ray's first sample is offset by a per-pixel random value scaled by this
        //              factor, so neighbouring pixels start at different distances and the march dithers
        //              instead of banding. On this depth-faded material branch vanilla scales the random by
        //              up to 10 units, which pushes the first sample past small nearby occluders and loses
        //              their contact darkening entirely. The lerp pulls the start scale toward the
        //              quality-dependent ray-traced-lane target; at the Off value the tuning weight is 0 and
        //              the vanilla scale is returned exactly.
        _5511 = ((lerp((10.0f - (saturate(_116 * 0.001f) * 9.0f)), CONTACT_SHADOW_RT_START_TARGET, CONTACT_SHADOW_RT_TUNING)) * _5499);
        // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      } else {
        _5511 = _5499;
      }
      if (!_5336) {
        _5515 = saturate(_116 * 0.0625f) * 0.05f;
        _5520 = (_5515 * _104);
        _5521 = (_5515 * _105);
        _5522 = (_5515 * _106);
      } else {
        _5520 = 0.0f;
        _5521 = 0.0f;
        _5522 = 0.0f;
      }
      _5523 = _5520 + _153;
      _5524 = _5521 + _154;
      _5525 = _5522 + _155;
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Refreshes the ray-direction carrier with the direction the native contact march
      //              actually walks along, which at this point is the cone-jittered direction (or the
      //              unrotated light direction when stabilisation is active). Only the direction is
      //              refreshed here; the world-position carrier keeps the shaded surface position seeded
      //              earlier. Note this is a per-shader choice, not a family invariant: the sibling
      //              variants that do carry a world-position carrier seed it from the native march's
      //              normal-nudged origin, so do not "align" them to this one without re-testing - the
      //              two forms shift the ray start by the nudge distance and change contact onset on
      //              grazing surfaces. This block only copies values and changes no native result.
      _rndxMicroDirX = _5292;
      _rndxMicroDirY = _5296;
      _rndxMicroDirZ = _5300;
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _5527 = _viewRelative[2].x;
      _5529 = _viewRelative[2].y;
      _5531 = _viewRelative[2].z;
      _5533 = _viewRelative[2].w;
      _5537 = mad(_5531, _5525, mad(_5529, _5524, (_5527 * _5523))) + _5533;
      _5540 = mad(_5531, _5300, mad(_5529, _5296, (_5527 * _5292)));
      _5546 = select((((_5540 * _5323) + _5537) < _114), ((_114 - _5537) / _5540), _5323);
      _5548 = _viewProjRelative[0].x;
      _5549 = _viewProjRelative[1].x;
      _5550 = _viewProjRelative[2].x;
      _5551 = _viewProjRelative[3].x;
      _5553 = _viewProjRelative[0].y;
      _5554 = _viewProjRelative[1].y;
      _5555 = _viewProjRelative[2].y;
      _5556 = _viewProjRelative[3].y;
      _5558 = _viewProjRelative[0].z;
      _5559 = _viewProjRelative[1].z;
      _5560 = _viewProjRelative[2].z;
      _5561 = _viewProjRelative[3].z;
      _5563 = _viewProjRelative[0].w;
      _5564 = _viewProjRelative[1].w;
      _5565 = _viewProjRelative[2].w;
      _5566 = _viewProjRelative[3].w;
      _5578 = mad(_5560, _5525, mad(_5555, _5524, (_5550 * _5523))) + _5565;
      _5582 = mad(_5561, _5525, mad(_5556, _5524, (_5551 * _5523))) + _5566;
      _5586 = (_5546 * _5292) + _5523;
      _5587 = (_5546 * _5296) + _5524;
      _5588 = (_5546 * _5300) + _5525;
      _5604 = mad(_5561, _5588, mad(_5556, _5587, (_5551 * _5586))) + _5566;
      _5605 = (mad(_5558, _5525, mad(_5553, _5524, (_5548 * _5523))) + _5563) / _5582;
      _5606 = (mad(_5559, _5525, mad(_5554, _5524, (_5549 * _5523))) + _5564) / _5582;
      _5607 = _5578 / _5582;
      _5611 = ((mad(_5558, _5588, mad(_5553, _5587, (_5548 * _5586))) + _5563) / _5604) - _5605;
      _5612 = ((mad(_5559, _5588, mad(_5554, _5587, (_5549 * _5586))) + _5564) / _5604) - _5606;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      if (DISPLACED_DEPTH_FLICKER_FIX != 0.f && _5301 > _rndxMarchNativeCount) {
        float _rndxRayPx = max(((_829 * 0.5f) * abs(_5611)), ((_830 * 0.5f) * abs(_5612)));
        _5301 = (int)clamp(floor(_rndxRayPx), float(_rndxMarchNativeCount), float(_5301));
        _rndxMarchUnit = float(_rndxMarchNativeCount) / float(_5301);
      }
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _5615 = 1.0f / ((float)((uint)((uint)(_5301))));
      _5626 = max(_5615, (1.0f / min(1.0f, (max(((_829 * 0.5f) * abs(_5611)), ((_830 * 0.5f) * abs(_5612))) * _5615))));
      _5627 = _5626 * (((mad(_5560, _5588, mad(_5555, _5587, (_5550 * _5586))) + _5565) / _5604) - _5607);
      _5633 = _proj[2].z;
      _5634 = _proj[3].z;
      _5646 = ((_5307 * 0.5f) * max(abs(_5627), (_5607 - ((mad(_5633, _116, 0.0f) + _5578) / (mad(_5634, _116, 0.0f) + _5582))))) * max(0.0625f, _5615);
      _5647 = _5626 * _5615;
      _5649 = (_5611 * 0.5f) * _5647;
      _5651 = (_5612 * -0.5f) * _5647;
      _5652 = _5627 * _5615;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      _5659 = max(_5511 / _rndxMarchUnit, (1.0f / max((abs(_5649) * _829), (abs(_5651) * _830))));
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _5666 = 0.5f / _829;
      _5668 = (((_5605 * 0.5f) + 0.5f) + (_5659 * _5649));
      _5669 = ((0.5f - (_5606 * 0.5f)) + (_5659 * _5651));
      _5670 = ((_5659 * _5652) + _5607);
      _5671 = _5511;
      _5672 = saturate(((_116 * 0.01f) * (1.0f - saturate(dot(float3(_104, _105, _106), float3((-0.0f - (_153 * _157)), (-0.0f - (_154 * _157)), (-0.0f - (_155 * _157))))))) + 0.01f);
      _5673 = 0;
      _5674 = 0;
      _5675 = 0.0f;
      _5676 = 0.0f;
      // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
      // Description: Builds camera- and light-facing receiver tangent-plane slopes once for the far contact
      // march. The plane is anchored to the receiver's stored device depth, making receiver identity exact
      // while leaving cross-class and degenerate-plane samples on the native path.
      // This body reconstructs position as M . v (row dots), so the plane is transformed with the
      // transpose - column dots. Verify this against the native position reconstruction after any
      // decompiler change; the two conventions are silent mirror images of each other.
      float _rndxSiPlaneW = -mad(_106, _155, mad(_105, _154, (_104 * _153)));
      float _rndxSiPlaneA = mad(_rndxSiPlaneW, (_invViewProjRelative[3].x), mad(_106, (_invViewProjRelative[2].x), mad(_105, (_invViewProjRelative[1].x), (_104 * (_invViewProjRelative[0].x)))));
      float _rndxSiPlaneB = mad(_rndxSiPlaneW, (_invViewProjRelative[3].y), mad(_106, (_invViewProjRelative[2].y), mad(_105, (_invViewProjRelative[1].y), (_104 * (_invViewProjRelative[0].y)))));
      float _rndxSiPlaneC = mad(_rndxSiPlaneW, (_invViewProjRelative[3].z), mad(_106, (_invViewProjRelative[2].z), mad(_105, (_invViewProjRelative[1].z), (_104 * (_invViewProjRelative[0].z)))));
      bool _rndxSiReceiverVulnerable = (((uint)(_81 - 1) < 3u) || (_81 == 15) || (_81 == 97));
      // 2.04.00 port: the game folded the near (< 8 m) and far contact marches into one loop. This
      // guard and the connected-patch envelope below only ever ran in the far march, so the old
      // branch condition is carried here explicitly to keep their coverage unchanged (depth >= 8 m).
      bool _rndxFarMarch = !(_116 < 8.0f);
      float _rndxSiNdotL = mad(_106, _5300, mad(_105, _5296, (_104 * _5292)));
      bool _rndxSiPlaneValid = _rndxSiReceiverVulnerable && _rndxFarMarch && (_rndxSiNdotL > 0.0f) && (_rndxSiPlaneW > 0.0f) && (abs(_rndxSiPlaneC) >= 1.1754943508222875e-38f);
      float _rndxSiInvC = select(_rndxSiPlaneValid, rcp(_rndxSiPlaneC), 0.0f);
      float _rndxSiQx = -_rndxSiPlaneA * _rndxSiInvC;
      float _rndxSiQy = -_rndxSiPlaneB * _rndxSiInvC;
      float _rndxSiPlaneSide = select((_rndxSiPlaneC >= 0.0f), 1.0f, -1.0f);
      // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
      int __loop_exit_5667 = -1;
      while(true) {
        // RenoDX: >>> [Patch: ShadowEdgeNoiseFix] [Version: 1.16.00]
        // Description: Replaces the vanilla X clamp at this contact-shadow depth load. Vanilla clamps the
        //              sampled X coordinate to the first/last half texel while leaving Y unclamped, so a ray
        //              that walks off the left or right edge of the screen keeps re-reading the same border
        //              column and smears or flickers the shadow it produces there. The macro keeps the
        //              vanilla clamp when the fix is off and passes X through unclamped when it is on, so the
        //              out-of-bounds sample fails instead of stretching the edge column.
        // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
        // Description: Materializes the exact integer texel used by the far depth load so the
        // receiver-plane test evaluates that raster sample rather than the continuous march coordinate.
        int2 _rndxSiSampleTexel = int2(((int)(SHADOW_CONTACT_SAMPLE_X(_5668, _5666) * _bufferSizeAndInvSize.x)), ((int)(_5669 * _bufferSizeAndInvSize.y)));
        // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
        _5685 = __3__36__0__0__g_depthStencil.Load(int3(_rndxSiSampleTexel, 0));
        // RenoDX: <<< [Patch: ShadowEdgeNoiseFix]
        _5687 = (uint)((uint)(_5685.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _5690 = ((float)((uint)((uint)(_5685.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _5691 = _5687 & 127;
        _5692 = (_5673 == 0);
        _5693 = select(_5692, 1.0f, _5672);
        _5695 = _nearFarProj.x;
        _5697 = _5695 / max(1e-07f, _5690);
        _5700 = _5697 - (_5695 / max(1e-07f, _5670));
        _5704 = (abs((_5670 + _5646) - _5690) < _5646);
        _5705 = (int)(uint)(_5704);
        if (_5704) {
          bool __defer_5706_5742 = false;
          if (or((_5691 == 7), or((_5691 == 52), or(((_5687 & 126) == 66), or(((uint)((int)(_5691) + (int)(-5)) < (uint)2), or((_5691 == 107), or((_5691 == 26), or(((uint)((int)(_5691) + (int)(-27)) < (uint)2), or((_5691 == 106), or(((_5687 & 125) == 105), or((_5691 == 18), or((_5691 == 40), ((uint)((int)(_5691) + (int)(-19)) < (uint)2))))))))))))) {
            _5743 = true;
            __defer_5706_5742 = true;
          } else {
            if (and((_5691 != 67), ((uint)((int)(_5691) + (int)(-51)) < (uint)17))) {
              _5743 = (_5697 < 32.0f);
              __defer_5706_5742 = true;
            } else {
              _5750 = _5705;
            }
          }
          if (__defer_5706_5742) {
            _5750 = ((int)(uint)((int)(and((_5700 < 0.0f), (_5700 > select(_5743, -0.08f, -1.0f))))));
          }
        } else {
          _5750 = _5705;
        }
        // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
        // Description: Only a natively accepted sample can be reclassified as a self-intersection miss.
        bool _rndxSiReject = false;
        // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
        if (!(_5750 == 0)) {
          if ((uint)_5691 > (uint)11) {
            if (!((uint)_5691 < (uint)16)) {
              if (!(_5691 == 17)) {
                if (!(_5691 == 16)) {
                  if (!or((_5691 == 18), or((_5691 == 107), ((uint)((int)(_5691) + (int)(-19)) < (uint)2)))) {
                    if (!(_5691 == 66)) {
                      if (!(_5691 == 40)) {
                        _5775 = 0.0f;
                      } else {
                        _5775 = 0.15f;
                      }
                    } else {
                      _5775 = 0.1f;
                    }
                  } else {
                    _5775 = 0.15f;
                  }
                } else {
                  _5775 = 0.1f;
                }
              } else {
                _5775 = 0.7f;
              }
            } else {
              _5775 = 0.9f;
            }
          } else {
            if (!(_5691 == 11)) {
              _5775 = 0.0f;
            } else {
              _5775 = 0.1f;
            }
          }
          _5777 = saturate(_5697 * 0.015625f);  // [sem: expr_sat]
          _5780 = (1.0f - _5777) + (_5777 * _5775);
          // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
          // Description: Reclassifies only strict same-class samples that are not provably in front of the
          // anchored receiver plane. The finite envelope is fixed by the D24 depth and 10-bit normal
          // representation; a rejected sample takes the native miss state and preserves the previous owner.
          if (_rndxSiPlaneValid && (_5691 == _81)) {
            float _rndxSiNdcX = mad(2.0f, (float(_rndxSiSampleTexel.x) + 0.5f) * _bufferSizeAndInvSize.z, -1.0f);
            float _rndxSiNdcY = mad(-2.0f, (float(_rndxSiSampleTexel.y) + 0.5f) * _bufferSizeAndInvSize.w, 1.0f);
            float _rndxSiPlaneZ = mad(_rndxSiQy, (_rndxSiNdcY - _73), mad(_rndxSiQx, (_rndxSiNdcX - _70), _115));
            float _rndxSiEps = 1.7881395564245394e-07f + (0.001956947147846222f * abs(_rndxSiPlaneZ - _115));
            float _rndxSiFront = _rndxSiPlaneSide * (_5690 - _rndxSiPlaneZ);
            _rndxSiReject = (SHADOW_BAND_FIX != 0.f) && isfinite(_rndxSiPlaneZ) && (_rndxSiPlaneZ >= 0.0f) && (_rndxSiPlaneZ <= 1.0f) && (_rndxSiFront <= _rndxSiEps);
          }
          // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
          // RenoDX: >>> [Patch: BandFixSoftStart] [Version: 2.05.01]
          // Description: The guard above acts from 8 m of view depth on, the range the band fix was
          //              written for. So that it does not come in as a step there, it stays off up
          //              to 16 m: the banding it removes grows with distance and is negligible
          //              that close.
          if (((_116 - 8.0f) * 0.125f) < 1.0f) {
            _rndxSiReject = false;
          }
          // RenoDX: <<< [Patch: BandFixSoftStart]
          // RenoDX: >>> [Patch: ConnectedPatchEnvelope] [Version: 1.16.00]
          // Description: Suppresses far contact hits finer than the receiver surface's own measured relief.
          // E is the maximum nearer-side deviation, in unorm24 depth codes, of the depth-continuous
          // same-class pixel run along the march direction from that run's fitted slope; a per-step code
          // jump above the window-span bound is a real discontinuity and ends the run, so crests and
          // silhouettes bound E instead of inflating it. A surface cannot cast contact shadows finer than
          // its own representable relief, so hits within E plus one quantization code are LOD/quantization
          // self-structure while genuine occluders sit far outside it. Scope is deliberately narrow: only
          // vulnerable receivers, only same-class samples the native march accepts with no linear
          // separation bound, and only when the run establishes a connected surface - depth-chaotic
          // geometry such as foliage yields no surface evidence and stays fully native. A fully suppressed
          // sample takes the native miss path, preserving the previous owner and accumulator and never
          // terminalizing.
          float _rndxCpeFactor = 1.0f;
          if ((SHADOW_BAND_FIX != 0.f) && (!_rndxSiReject)) {
            bool _rndxCpeListA = ((uint)((int)(_5691) + (int)(-19)) < (uint)2) || ((_5691 == 18) || (((_5687 & 125) == 105) || ((_5691 == 106) || (((uint)((int)(_5691) + (int)(-27)) < (uint)2) || ((_5691 == 26) || ((_5691 == 107) || (((uint)((int)(_5691) + (int)(-5)) < (uint)2) || (((_5687 & 126) == 66) || ((_5691 == 7) || (_5691 == 52))))))))));
            bool _rndxCpeTerrain = (_5691 != 67) && ((uint)((int)(_5691) + (int)(-51)) < (uint)17);
            // The connected relief model is not valid for layered, alpha-tested foliage. Class 15 is
            // both in the measured vulnerable set and in the project's foliage family, so distant leaf
            // cards can form a short depth-continuous run and be mistaken for receiver relief. Keep
            // foliage on the earlier receiver-plane path instead of attenuating real leaf-on-leaf shadow.
            bool _rndxCpeFoliage = (_81 == 15);
            if ((_rndxSiReceiverVulnerable && _rndxFarMarch) && ((!_rndxCpeFoliage) && ((_5691 == _81) && ((!_rndxCpeListA) && (!_rndxCpeTerrain))))) {
              if (!_rndxCpeReady) {
                _rndxCpeReady = true;
                float2 _rndxCpeDirPx = float2((_5649) * _bufferSizeAndInvSize.x, (_5651) * _bufferSizeAndInvSize.y);
                float _rndxCpeLen = max(abs(_rndxCpeDirPx.x), abs(_rndxCpeDirPx.y));
                float2 _rndxCpeStep = select((_rndxCpeLen > 9.999999974752427e-07f), (_rndxCpeDirPx / _rndxCpeLen), float2(1.0f, 0.0f));
                float _rndxCpeC0 = (float)((uint)(_75.x & 16777215));
                int _rndxCpeW = ((int)(_bufferSizeAndInvSize.x)) - 1;
                int _rndxCpeH = ((int)(_bufferSizeAndInvSize.y)) - 1;
                float _rndxCpePlaneStep = (mad(((_rndxSiQy * -2.0f) * _bufferSizeAndInvSize.w), _rndxCpeStep.y, (((_rndxSiQx * 2.0f) * _bufferSizeAndInvSize.z) * _rndxCpeStep.x))) * 16777216.0f;
                float _rndxCpePlaneMag = select((_rndxSiPlaneValid && isfinite(_rndxCpePlaneStep)), abs(_rndxCpePlaneStep), 0.0f);
                float _rndxCpeCm2 = _rndxCpeC0;
                float _rndxCpeCp2 = _rndxCpeC0;
                bool _rndxCpeVm2 = false;
                bool _rndxCpeVp2 = false;
                {
                  int _rndxCpeRx = ((int)(_59)) - ((int)(round(_rndxCpeStep.x * 2.0f)));
                  int _rndxCpeRy = ((int)(_60)) - ((int)(round(_rndxCpeStep.y * 2.0f)));
                  bool _rndxCpeOn = ((_rndxCpeRx >= 0) && ((_rndxCpeRx <= _rndxCpeW) && ((_rndxCpeRy >= 0) && (_rndxCpeRy <= _rndxCpeH))));
                  uint _rndxCpeWd = __3__36__0__0__g_depthStencil.Load(int3(min(max(_rndxCpeRx, 0), _rndxCpeW), min(max(_rndxCpeRy, 0), _rndxCpeH), 0)).x;
                  if ((_rndxCpeOn) && ((((int)((_rndxCpeWd >> 24) & 127)) == _81))) {
                    _rndxCpeCm2 = (float)((uint)(_rndxCpeWd & 16777215));
                    _rndxCpeVm2 = true;
                  }
                }
                {
                  int _rndxCpeRx = ((int)(_59)) + ((int)(round(_rndxCpeStep.x * 2.0f)));
                  int _rndxCpeRy = ((int)(_60)) + ((int)(round(_rndxCpeStep.y * 2.0f)));
                  bool _rndxCpeOn = ((_rndxCpeRx >= 0) && ((_rndxCpeRx <= _rndxCpeW) && ((_rndxCpeRy >= 0) && (_rndxCpeRy <= _rndxCpeH))));
                  uint _rndxCpeWd = __3__36__0__0__g_depthStencil.Load(int3(min(max(_rndxCpeRx, 0), _rndxCpeW), min(max(_rndxCpeRy, 0), _rndxCpeH), 0)).x;
                  if ((_rndxCpeOn) && ((((int)((_rndxCpeWd >> 24) & 127)) == _81))) {
                    _rndxCpeCp2 = (float)((uint)(_rndxCpeWd & 16777215));
                    _rndxCpeVp2 = true;
                  }
                }
                float _rndxCpeSp = (_rndxCpeCp2 - _rndxCpeC0) * 0.5f;
                float _rndxCpeSm = (_rndxCpeC0 - _rndxCpeCm2) * 0.5f;
                float _rndxCpeSaneCap = mad(4.0f, _rndxCpePlaneMag, 2.0f);
                bool _rndxCpeVp2s = (_rndxCpeVp2) && (abs(_rndxCpeSp) <= _rndxCpeSaneCap);
                bool _rndxCpeVm2s = (_rndxCpeVm2) && (abs(_rndxCpeSm) <= _rndxCpeSaneCap);
                float _rndxCpeSmag;
                float _rndxCpeSfit;
                if ((_rndxCpeVp2s) && (_rndxCpeVm2s)) {
                  _rndxCpeSmag = min(abs(_rndxCpeSp), abs(_rndxCpeSm));
                  _rndxCpeSfit = (_rndxCpeCp2 - _rndxCpeCm2) * 0.25f;
                } else {
                  if (_rndxCpeVp2s) {
                    _rndxCpeSmag = abs(_rndxCpeSp);
                    _rndxCpeSfit = _rndxCpeSp;
                  } else {
                    if (_rndxCpeVm2s) {
                      _rndxCpeSmag = abs(_rndxCpeSm);
                      _rndxCpeSfit = _rndxCpeSm;
                    } else {
                      _rndxCpeSmag = _rndxCpePlaneMag;
                      _rndxCpeSfit = select(_rndxSiPlaneValid, _rndxCpePlaneStep, 0.0f);
                    }
                  }
                }
                float _rndxCpeSref = max(_rndxCpeSmag, _rndxCpePlaneMag);
                float _rndxCpeSlim = _rndxCpeSref + 2.0f;
                _rndxCpeSfit = min(max(_rndxCpeSfit, (-0.0f - _rndxCpeSlim)), _rndxCpeSlim);
                float _rndxCpeB = mad(8.0f, _rndxCpeSref, 2.0f);
                float _rndxCpePrev = _rndxCpeC0;
                bool _rndxCpeRun = true;
                {
                  int _rndxCpeRx = ((int)(_59)) + ((int)(round(_rndxCpeStep.x * 1.0f)));
                  int _rndxCpeRy = ((int)(_60)) + ((int)(round(_rndxCpeStep.y * 1.0f)));
                  bool _rndxCpeOn = ((_rndxCpeRx >= 0) && ((_rndxCpeRx <= _rndxCpeW) && ((_rndxCpeRy >= 0) && (_rndxCpeRy <= _rndxCpeH))));
                  uint _rndxCpeWd = __3__36__0__0__g_depthStencil.Load(int3(min(max(_rndxCpeRx, 0), _rndxCpeW), min(max(_rndxCpeRy, 0), _rndxCpeH), 0)).x;
                  float _rndxCpeC = (float)((uint)(_rndxCpeWd & 16777215));
                  if ((_rndxCpeOn) && ((((int)((_rndxCpeWd >> 24) & 127)) == _81) && (abs(_rndxCpeC - _rndxCpePrev) <= _rndxCpeB))) {
                    _rndxCpeE = max(_rndxCpeE, (_rndxCpeC - (_rndxCpeC0 + (_rndxCpeSfit * 1.0f))));
                    _rndxCpePrev = _rndxCpeC;
                  } else {
                    _rndxCpeRun = false;
                  }
                }
                if (_rndxCpeRun) {
                  if ((_rndxCpeVp2) && (abs(_rndxCpeCp2 - _rndxCpePrev) <= _rndxCpeB)) {
                    _rndxCpeE = max(_rndxCpeE, (_rndxCpeCp2 - (_rndxCpeC0 + (_rndxCpeSfit * 2.0f))));
                    _rndxCpePrev = _rndxCpeCp2;
                    _rndxCpeEst = true;
                  } else {
                    _rndxCpeRun = false;
                  }
                }
                [unroll] for (int _rndxCpeK = 0; _rndxCpeK < 4; _rndxCpeK++) {
                  if (!_rndxCpeRun) { break; }
                  float _rndxCpeD = ((_rndxCpeK == 0) ? 3.0f : ((_rndxCpeK == 1) ? 4.0f : ((_rndxCpeK == 2) ? 6.0f : 8.0f)));
                  int _rndxCpeRx = ((int)(_59)) + ((int)(round(_rndxCpeStep.x * _rndxCpeD)));
                  int _rndxCpeRy = ((int)(_60)) + ((int)(round(_rndxCpeStep.y * _rndxCpeD)));
                  bool _rndxCpeOn = ((_rndxCpeRx >= 0) && ((_rndxCpeRx <= _rndxCpeW) && ((_rndxCpeRy >= 0) && (_rndxCpeRy <= _rndxCpeH))));
                  uint _rndxCpeWd = __3__36__0__0__g_depthStencil.Load(int3(min(max(_rndxCpeRx, 0), _rndxCpeW), min(max(_rndxCpeRy, 0), _rndxCpeH), 0)).x;
                  float _rndxCpeC = (float)((uint)(_rndxCpeWd & 16777215));
                  if ((_rndxCpeOn) && ((((int)((_rndxCpeWd >> 24) & 127)) == _81) && (abs(_rndxCpeC - _rndxCpePrev) <= _rndxCpeB))) {
                    _rndxCpeE = max(_rndxCpeE, (_rndxCpeC - (_rndxCpeC0 + (_rndxCpeSfit * _rndxCpeD))));
                    _rndxCpePrev = _rndxCpeC;
                  } else {
                    _rndxCpeRun = false;
                  }
                }
              }
              if (_rndxCpeEst) {
                float _rndxCpeCodeLin = ((_5697) * (_5697)) / (_nearFarProj.x * 16777216.0f);
                float _rndxCpeSepCodes = abs(_5700) / max(_rndxCpeCodeLin, 9.999999960041972e-13f);
                float _rndxCpeHalfW = _rndxCpeE + 1.0f;
                float _rndxCpeT = saturate((_rndxCpeSepCodes - _rndxCpeHalfW) / _rndxCpeHalfW);
                _rndxCpeFactor = ((_rndxCpeT * _rndxCpeT) * (3.0f - (2.0f * _rndxCpeT)));
              }
            }
          }
          // RenoDX: >>> [Patch: BandFixSoftStart] [Version: 2.05.01]
          // Description: The envelope acts from 8 m of view depth on. Its effect comes in evenly
          //              between 8 and 16 m instead of at full strength at 8 m. Applied before the
          //              full-suppression test, so a faded sample is never rejected harder than an
          //              unfaded one.
          _rndxCpeFactor = lerp(1.0f, _rndxCpeFactor, saturate((_116 - 8.0f) * 0.125f));
          // RenoDX: <<< [Patch: BandFixSoftStart]
          if (_rndxCpeFactor <= 0.0f) {
            _rndxSiReject = true;
          }
          // RenoDX: <<< [Patch: ConnectedPatchEnvelope]
          // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
          // Description: A suppressed sample keeps the previous owner class instead of claiming ownership.
          _5795 = select(_rndxSiReject, _5674, _5691);
          // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
          // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
          // Description: Rewrites the contact-shadow accumulation so the occlusion term can be scaled
          //              without disturbing the base shadow it is added to. The vanilla expression is
          //              saturate(((saturate(1 - d*d*s) * (1 - base)) * fade) + base): d*d*s is the
          //              accumulated ray occlusion, (1 - base) limits the contribution to the light that is
          //              still unshadowed, and fade is an occluder thickness/penetration confidence ramp
          //              that discards hits whose depth delta is too large to be a real contact. The whole
          //              product is hoisted into a named value and multiplied by a quality-dependent gain so
          //              the ray-traced lane can deepen its own coarse contact term to match the finer
          //              sub-pixel detail composited later. At the Off value the tuning weight is 0, the gain
          //              is exactly 1.0, and the expression reduces to the vanilla one bit for bit.
          //              With the Micro Shadow Flicker Fix on, each hit is additionally weighted by its
          //              classification margin inside the thickness window divided by the sample's
          //              jitter-uncertainty band - the measured along-ray depth gradient per screen pixel
          //              times one texel of jitter envelope while jitter is live. A hit is trusted exactly in
          //              proportion to how far its classification sits from what one jitter step can
          //              overturn: stable flat content weighs 1, a texel that swaps surfaces between
          //              frames collapses in both frames, so sub-pixel alternation loses its amplitude
          //              instead of flipping the pixel's whole contact term. With the fix off the weight
          //              is exactly 1 and the expression is unchanged.
          float _rndxEvidenceW = 1.0f;
          if (MICRO_SHADOW_FLICKER_FIX != 0.f && !_5692) {
            float _rndxJitterPx = (length(_temporalAAJitter.xy - _temporalAAJitter.zw) > 0.0f) ? 1.0f : 0.0f;
            float _rndxStepPx = max(length(float2((_5672 * _5649) * _bufferSizeAndInvSize.x, (_5672 * _5651) * _bufferSizeAndInvSize.y)), 1.0f);
            float _rndxGradPerPx = abs(_5690 - _5675) / _rndxStepPx;
            float _rndxBand = _rndxGradPerPx * _rndxJitterPx;
            float _rndxMargin = _5646 - abs((_5670 + _5646) - _5690);
            _rndxEvidenceW = (_rndxBand > 0.0f) ? saturate(_rndxMargin / _rndxBand) : 1.0f;
          }
          // RenoDX: >>> [Patch: ConnectedPatchEnvelope] [Version: 1.16.00]
          // Description: Scales this accepted sample's occlusion by the connected-patch envelope factor.
          // Every native factor already in the product is carried through unchanged and the envelope
          // factor is appended, never substituted. A suppressed sample carries the prior accumulation.
          if (!_rndxSiReject) {
            float _microFarAccum = (saturate(1.0f - ((_5780 * _5780) * _5775)) * (1.0f - _5676)) * saturate((-0.0f - _5700) / (_5671 * 0.0046548597f)) * _rndxCpeFactor * _rndxEvidenceW;
            _5796 = saturate((_microFarAccum * lerp(1.0f, CONTACT_SHADOW_RT_ACCUM_STRENGTH, CONTACT_SHADOW_RT_TUNING)) + _5676);
          } else {
            _5796 = _5676;  // [sem: expr_sat]
          }
          // RenoDX: <<< [Patch: ConnectedPatchEnvelope]
          // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
        } else {
          _5795 = _5674;
          _5796 = _5676;  // [sem: expr_sat]
        }
        // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
        // Description: Prevents a suppressed sample from terminalizing on carried accumulation.
        // Native-rejected, cross-class and genuine samples keep the original exit test.
        if ((!_rndxSiReject) && ((_5691 != 0) && (_5796 > 0.95f))) {
        // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
          __loop_exit_5667 = 0;
          break;
        } else {
          if ((uint)_5673 < (uint)((int)(_5301) + (int)(-1))) {
            _5820 = ((_5693 * _5649) + _5668);
            _5821 = ((_5693 * _5651) + _5669);
            _5822 = ((_5693 * _5652) + _5670);
            // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
            _5823 = ((_5693 * _rndxMarchUnit) + _5671);
            // RenoDX: <<< [Patch: ContactMarchNativeUnits]
            _5824 = _5690;
          } else {
            _5820 = _5668;
            _5821 = _5669;
            _5822 = _5670;
            _5823 = _5671;
            _5824 = _5675;
          }
          _5825 = (int)(_5673) + (int)(1);
          if ((uint)_5825 < (uint)_5301) {
            _5668 = _5820;
            _5669 = _5821;
            _5670 = _5822;
            _5671 = _5823;
            _5672 = _5693;  // [sem: expr_sat]
            _5673 = _5825;
            _5674 = _5795;
            _5675 = _5824;
            _5676 = _5796;
            continue;
          } else {
            _5837 = 0.0f;
            _5838 = 0.0f;
            _5839 = -1.0f;
            _5840 = 0.0f;
            _5841 = _5795;
          }
        }
        __loop_exit_5667 = 1;
        break;
        break;
      }
      if (__loop_exit_5667 == 0) {
        if (!_5692) {
          // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
          _5828 = (saturate((_5675 - _5690) / (_5675 - _5670)) - min(_5671 / _rndxMarchUnit, _5693));
          // RenoDX: <<< [Patch: ContactMarchNativeUnits]
        } else {
          _5828 = 0.0f;
        }
        _5837 = ((_5828 * _5649) + _5668);
        _5838 = ((_5828 * _5651) + _5669);
        _5839 = ((_5828 * _5652) + _5670);
        _5840 = _5690;
        _5841 = _5691;
      }
      _5845 = (_5796 > 0.0f);
      bool __defer_5836_5856 = false;
      if (_5839 > 0.0f) {
        if (or(_5845, and(and((_5837 >= 0.0f), (_5837 <= 1.0f)), and((_5838 >= 0.0f), (_5838 <= 1.0f))))) {
          __defer_5836_5856 = true;
        } else {
          _6004 = 0.0f;
        }
      } else {
        if (_5845) {
          __defer_5836_5856 = true;
        } else {
          _6004 = 0.0f;
        }
      }
      if (__defer_5836_5856) {
        _5859 = (_5837 * 2.0f) + -1.0f;
        _5860 = 1.0f - (_5838 * 2.0f);
        _5876 = mad(_131, _5839, mad(_126, _5860, (_5859 * _121))) + _136;
        if (!(_5841 == 19)) {
          if (_5841 == 2) {
            if (!(_81 == 2)) {
              _5902 = 0.0f;
              _5904 = _5902;
            } else {
              _5904 = 20.0f;
            }
          } else {
            if (_5841 == 3) {
              _5902 = 0.0f;
              _5904 = _5902;
            } else {
              if (_5841 == 21) {
                if (!(_81 == 21)) {
                  _5902 = 0.0f;
                  _5904 = _5902;
                } else {
                  _5904 = 20.0f;
                }
              } else {
                _5893 = (_5841 == 22);
                if (!and((_81 == 22), _5893)) {
                  _5902 = select(_5893, 0.0f, 1.0f);
                  _5904 = _5902;
                } else {
                  _5904 = 20.0f;
                }
              }
            }
          }
        } else {
          _5902 = 1.0f;
          _5904 = _5902;
        }
        if (and(_559, (_5796 == 1.0f))) {
          _5928 = saturate(((((_5323 * 0.9375f) - max(0.0f, dot(float3(_5292, _5296, _5300), float3((((mad(_128, _5839, mad(_123, _5860, (_5859 * _118))) + _133) / _5876) - _5523), (((mad(_129, _5839, mad(_124, _5860, (_5859 * _119))) + _134) / _5876) - _5524), (((mad(_130, _5839, mad(_125, _5860, (_5859 * _120))) + _135) / _5876) - _5525))))) * ((_116 * 0.015625f) + 1.5f)) / _5323) * 0.9375f);
        } else {
          _5928 = _5796;  // [sem: expr_sat]
        }
        _5929 = _5928 * saturate(exp2(min(0.0f, (((_116 * 0.019f) + 0.1f) + (_5904 * ((_5695 / max(1e-07f, _5840)) - (_5695 / max(1e-07f, _5839)))))) * 1.442695f));
        _5930 = _5841 & -2;
        bool __defer_5927_5940 = false;
        if (!(_5930 == 6)) {
          bool __defer_5932_5942 = false;
          if ((((_81 == 33) && (_5841 == 33)) || (!(_81 == 33) && (and((_81 == 53), (_5841 == 53)))))) {
            __defer_5927_5940 = true;
          } else {
            __defer_5932_5942 = true;
          }
          if (__defer_5932_5942) {
            bool __defer_5942_5993 = false;
            if (!(or((_5841 == 52), (_5930 == 66))) || ((or((_5841 == 52), (_5930 == 66))) && (!(or((_5187 == 66), (_81 == 52)))))) {
              __defer_5942_5993 = true;
            } else {
              _5956 = __3__36__0__0__g_baseColor.Load(int3(((int)(_5837 * _829)), ((int)(_5838 * _830)), 0));  // [sem: _3__36__0__0__g_baseColor_load]
              _5962 = ((float)((uint)((uint)(((uint)((uint)(_5956.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _5965 = ((float)((uint)((uint)(_5956.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _5969 = ((float)((uint)((uint)(((uint)((uint)(_5956.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _5970 = _5962 * _5962;
              _5971 = _5965 * _5965;
              _5972 = _5969 * _5969;
              _6004 = (saturate(1.0f - (dot(float3((((_5970 * 0.61312f) + (_5971 * 0.33951f)) + (_5972 * 0.04737f)), (((_5970 * 0.0702f) + (_5971 * 0.91636f)) + (_5972 * 0.01345f)), (((_5970 * 0.02062f) + (_5971 * 0.10958f)) + (_5972 * 0.8698f))), float3(0.212671f, 0.71516f, 0.072169f)) * 0.875f)) * _5929);
            }
            if (__defer_5942_5993) {
              if (!_171) {
                if ((uint)((int)((uint)((uint)(_5841)) + (uint)(-51))) < (uint)17) {
                  _6001 = saturate(_116 * 0.03125f);  // [sem: expr_sat]
                } else {
                  _6001 = 1.0f;  // [sem: expr_sat]
                }
                _6004 = (_6001 * _5929);
              } else {
                _6004 = _5929;
              }
            }
          }
        } else {
          __defer_5927_5940 = true;
        }
        if (__defer_5927_5940) {
          _6004 = (_5929 * 0.01f);
        }
      }
      _6008 = saturate(1.0f - _6004);  // [sem: expr_sat]
    } else {
      _6008 = 1.0f;  // [sem: expr_sat]
    }
    // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
    // Description: The native contact-shadow march is a short ray with very few steps, so it misses
    //              sub-pixel and small-scale occluders and leaves surface detail such as ground litter,
    //              pebbles, cloth folds and foliage sitting on the ground without any contact darkening.
    //              The pre-helper value is captured first so a later block can weigh the helper result
    //              against the unaided one. The shared depth-bias micro detail shadow helper re-marches
    //              the depth buffer with a continuous thickness window instead of a binary hit test and
    //              returns a darkened contact value; it returns its input unchanged when Contact Micro
    //              Shadows is Off, so the vanilla shadow value is preserved. The whole region is gated
    //              on the same native shadow-evaluation condition that seeds the ray carriers: when
    //              that gate is skipped the carriers were never given real values, and the final native
    //              composite takes min(gateValue, contactValue). On that edge the native else-branch sets
    //              contactValue to exactly 1.0 and gateValue is <= 0, so the min returns the gate value and
    //              the helper result could not affect the output there. The same holds if gateValue is NaN:
    //              the native if/else still yields 1.0 and the min resolves to the non-NaN operand, so gating
    //              actually restores vanilla for that pixel, where the un-gated form would have marched with
    //              unseeded carriers and could have returned less than 1.0.
    if (_5177 > 0.0f) {
      float _rndxMicroBaseContact = _6008;
      _6008 = ApplyContactMicroDetailShadowPrevious(
          _6008,
          float2(_61, _62),
          _116,
          _81,
          float3(_rndxMicroDirX, _rndxMicroDirY, _rndxMicroDirZ),
          float3(_rndxMicroWorldPosX, _rndxMicroWorldPosY, _rndxMicroWorldPosZ),
          (MICRO_SHADOW_LAB_PREVIOUS != 0.f ? CONTACT_MICRO_DETAIL_STRENGTH_RT : 0.f),
          (CONTACT_SHADOW_IS_FULL ? CONTACT_MICRO_FADE_SLOPE_RT_FULL : -0.025f),
          (CONTACT_SHADOW_IS_FULL ? CONTACT_MICRO_FADE_OFFSET_RT_FULL : 3.0f),
          CONTACT_MICRO_RANGE_NEAR_RT,
          CONTACT_MICRO_RANGE_FAR_RT,
          CONTACT_MICRO_THICKNESS_MULTIPLIER_RT,
          CONTACT_MICRO_OCCLUSION_SCALE_RT,
          CONTACT_MICRO_SELF_REJECT_PIXELS_RT,
          CONTACT_MICRO_SELF_FADE_PIXELS_RT,
          CONTACT_MICRO_FOLIAGE_THICKNESS_BOOST_RT,
          CONTACT_MICRO_FOLIAGE_OCCLUSION_BOOST_RT);
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Final compositing step for the ray-traced contact lane. Both the unaided native
      //              contact value and the micro-detail-assisted value are deepened by the same
      //              quality-dependent final-strength gain, applied in occlusion space (1 - value) so the
      //              fully lit case stays fully lit. The two are then blended by distance to the frame
      //              border: the micro detail helper marches in screen space, so near the edges its ray
      //              walks out of the depth buffer, loses occluders and would otherwise leave an abrupt
      //              brightness seam, so the border falls back to the unaided value. The whole block is
      //              gated on the ray-traced tuning weight, which is 0 when Contact Micro Shadows is Off,
      //              leaving the vanilla value untouched.
      if (CONTACT_SHADOW_RT_TUNING > 0.f) {
        float _rndxMicroWithHelper = _6008;
        float _rndxMicroBaseBoosted = _rndxMicroBaseContact;
        float _rndxMicroHelperBoosted = _rndxMicroWithHelper;
        if (_rndxMicroBaseBoosted < 1.0f) {
          _rndxMicroBaseBoosted = saturate(1.0f - ((1.0f - _rndxMicroBaseBoosted) * lerp(1.0f, CONTACT_SHADOW_RT_FINAL_STRENGTH, CONTACT_SHADOW_RT_TUNING)));
        }
        if (_rndxMicroHelperBoosted < 1.0f) {
          _rndxMicroHelperBoosted = saturate(1.0f - ((1.0f - _rndxMicroHelperBoosted) * lerp(1.0f, CONTACT_SHADOW_RT_FINAL_STRENGTH, CONTACT_SHADOW_RT_TUNING)));
        }
        if (CONTACT_SHADOW_DETAIL_PATH == 1.f && _rndxMicroHelperBoosted < _rndxMicroBaseBoosted) {
          float2 _rndxMicroScreenUV = float2((_61 + 0.5f) * _bufferSizeAndInvSize.z,
                                             (_62 + 0.5f) * _bufferSizeAndInvSize.w);
          float2 _rndxMicroEdgeDist = min(_rndxMicroScreenUV, 1.0f - _rndxMicroScreenUV);
          float _rndxMicroEdgeFade = saturate(min(_rndxMicroEdgeDist.x, _rndxMicroEdgeDist.y) * 10.0f);
          _6008 = lerp(_rndxMicroBaseBoosted, _rndxMicroHelperBoosted, _rndxMicroEdgeFade);
        } else {
          _6008 = _rndxMicroHelperBoosted;
        }
      }
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
    // RenoDX: >>> [Patch: ContactMicroShadowsLab]
    // Description: The previous code above runs when it is selected; otherwise its tuning is off
    //              and the rebuilt helper adds its shadow here, per colour channel.
    float3 _labMicro = _6008;
    if (MICRO_SHADOW_LAB_PREVIOUS == 0.f && _5177 > 0.0f) {
      float4 _labColor = ApplyContactMicroDetailShadowColor(_6008, _5177, float2(_61, _62), _116, _81);
      _labMicro = _labColor.rgb;
      _6008 = _labColor.a;
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsLab]
    // RenoDX: >>> [Patch: PeopleCastShadowsLab]
    // Description: Cast shadows of people past the range where the game ray traces them.
    if (MICRO_SHADOW_LAB_PEOPLE_RANGE != 0.f && _5177 > 0.0f) {
      float _labFigure = ApplyFigureCastShadow(1.0f, _5177, float2(_61, _62), _81);
      _labMicro = min(_labMicro, _labFigure);
      _6008 = min(_6008, _labFigure);
    }
    // RenoDX: <<< [Patch: PeopleCastShadowsLab]
    _6009 = min(_5177, _6008);
    _6026 = float(saturate((half)(half(min(_5177, _labMicro.r) * float(_5153)))));
    _6027 = float(saturate((half)(half(min(_5177, _labMicro.g) * float(_5154)))));
    _6028 = float(saturate((half)(half(min(_5177, _labMicro.b) * float(_5155)))));
    _6029 = saturate((1.0f - _555) + (exp2(log2(saturate(select(_171, (_5162 + 0.98f), _5162))) * 0.45454544f) * _555));  // [sem: expr_sat]
  }
  __3__38__0__1__g_shadowColorResultUAV[int2(_59, _60)] = float4((half)(half(_6026)), (half)(half(_6027)), (half)(half(_6028)), (half)(half(_6029)));
}
