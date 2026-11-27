// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Imports the shared RenoDX option macros required by Contact Micro Shadows; this declaration changes no native output by itself.
#include "../shared.h"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture2D<float4> __3__36__0__0__g_terrainShadowDepth : register(t43, space36);

Texture2DArray<float4> __3__36__0__0__g_dynamicShadowDepthArray : register(t246, space36);

Texture2DArray<uint2> __3__36__0__0__g_dynamicShadowStencilArray : register(t247, space36);

Texture2DArray<half4> __3__36__0__0__g_dynamicShadowColorArray : register(t248, space36);

Texture2DArray<float4> __3__36__0__0__g_shadowDepthArray : register(t249, space36);

Texture2D<uint4> __3__36__0__0__g_baseColor : register(t20, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t24, space36);

Texture2D<uint> __3__36__0__0__g_sceneNormal : register(t23, space36);

Texture2D<float> __3__36__0__0__g_raytracedShadow : register(t112, space36);

RWTexture2D<half4> __3__38__0__1__g_shadowColorResultUAV : register(u41, space38);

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

cbuffer __3__35__0__0__ShadowConstantBuffer : register(b36, space35) {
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
  int4 _32;
  int _33;
  int _34;
  int _35;
  int _36;
  int _42;
  int _46;
  uint _58;
  uint _59;
  float _60;
  float _61;
  float _65;
  float _66;
  float _69;
  float _72;
  uint _74;
  int _76;
  float _79;
  int _80;
  uint _82;
  float _98;
  float _99;
  float _100;
  float _102;
  float _103;
  float _104;
  float _105;
  bool _107;
  int _375;
  float _554;
  float _567;
  float _568;
  float _569;
  float _643;
  int _644;
  float _645;
  float _709;
  int _710;
  int _711;
  float _712;
  float _774;
  int _775;
  int _776;
  float _825;
  int _826;
  int _827;
  int _987;
  float _1227;
  float _1228;
  bool _1229;
  half _1230;
  half _1231;
  half _1232;
  float _1467;
  float _1468;
  bool _1469;
  half _1470;
  half _1471;
  half _1472;
  half _1481;
  half _1482;
  half _1483;
  float _1484;
  float _1485;
  float _1486;
  float _1715;
  float _1716;
  bool _1717;
  half _1718;
  half _1719;
  half _1720;
  half _1729;
  half _1730;
  half _1731;
  float _1732;
  float _1733;
  float _1734;
  float _1963;
  float _1964;
  bool _1965;
  half _1966;
  half _1967;
  half _1968;
  half _1977;
  half _1978;
  half _1979;
  float _1980;
  float _1981;
  float _1982;
  float _2211;
  float _2212;
  bool _2213;
  half _2214;
  half _2215;
  half _2216;
  half _2225;
  half _2226;
  half _2227;
  float _2228;
  float _2229;
  float _2230;
  float _2459;
  float _2460;
  bool _2461;
  half _2462;
  half _2463;
  half _2464;
  half _2473;
  half _2474;
  half _2475;
  float _2476;
  float _2477;
  float _2478;
  float _2707;
  float _2708;
  bool _2709;
  half _2710;
  half _2711;
  half _2712;
  half _2721;
  half _2722;
  half _2723;
  float _2724;
  float _2725;
  float _2726;
  float _2955;
  float _2956;
  bool _2957;
  half _2958;
  half _2959;
  half _2960;
  half _2969;
  half _2970;
  half _2971;
  float _2972;
  float _2973;
  float _2974;
  float _3203;
  float _3204;
  bool _3205;
  half _3206;
  half _3207;
  half _3208;
  half _3217;
  half _3218;
  half _3219;
  float _3220;
  float _3221;
  float _3222;
  float _3451;
  float _3452;
  bool _3453;
  half _3454;
  half _3455;
  half _3456;
  half _3465;
  half _3466;
  half _3467;
  float _3468;
  float _3469;
  float _3470;
  float _3699;
  float _3700;
  bool _3701;
  half _3702;
  half _3703;
  half _3704;
  half _3713;
  half _3714;
  half _3715;
  float _3716;
  float _3717;
  float _3718;
  float _3947;
  float _3948;
  bool _3949;
  half _3950;
  half _3951;
  half _3952;
  half _3961;
  half _3962;
  half _3963;
  float _3964;
  float _3965;
  float _3966;
  float _4195;
  float _4196;
  bool _4197;
  half _4198;
  half _4199;
  half _4200;
  half _4209;
  half _4210;
  half _4211;
  float _4212;
  float _4213;
  float _4214;
  float _4443;
  float _4444;
  bool _4445;
  half _4446;
  half _4447;
  half _4448;
  half _4457;
  half _4458;
  half _4459;
  float _4460;
  float _4461;
  float _4462;
  float _4691;
  float _4692;
  bool _4693;
  half _4694;
  half _4695;
  half _4696;
  half _4705;
  half _4706;
  half _4707;
  float _4708;
  float _4709;
  float _4710;
  float _4939;
  float _4940;
  bool _4941;
  half _4942;
  half _4943;
  half _4944;
  half _4953;
  half _4954;
  half _4955;
  float _4956;
  float _4957;
  float _4958;
  half _4996;
  half _4997;
  half _4998;
  int _5021;
  float _5124;
  float _5125;
  half _5126;
  half _5127;
  half _5128;
  float _5180;
  float _5181;
  float _5182;
  float _5280;
  float _5296;
  int _5333;
  float _5339;
  float _5351;
  float _5360;
  float _5361;
  float _5362;
  float _5508;
  float _5509;
  float _5510;
  float _5511;
  float _5512;
  int _5513;
  int _5514;
  float _5515;
  float _5516;
  bool _5583;
  int _5590;
  float _5615;
  int _5635;
  float _5636;
  float _5660;
  float _5661;
  float _5662;
  float _5663;
  float _5664;
  float _5668;
  float _5677;
  float _5678;
  float _5679;
  float _5680;
  int _5681;
  float _5742;
  float _5744;
  float _5768;
  float _5841;
  float _5844;
  float _5848;
  float _5866;
  float _5867;
  float _5868;
  float _5869;
  float _110;
  float _113;
  float _114;
  float _115;
  float _117;
  float _118;
  float _119;
  float _120;
  float _122;
  float _123;
  float _124;
  float _125;
  float _127;
  float _128;
  float _129;
  float _130;
  float _132;
  float _133;
  float _134;
  float _135;
  float _151;
  float _152;
  float _153;
  float _154;
  float _156;
  int _167;
  int _169;
  bool _170;
  float _172;
  float _173;
  float _174;
  float _176;
  float _177;
  float _178;
  float _180;
  float _181;
  float _182;
  float _184;
  float _185;
  float _186;
  float _190;
  float _194;
  float _198;
  float _209;
  float _220;
  float _221;
  float _226;
  float _231;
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
  uint _346;
  uint _354;
  uint _362;
  uint _380;
  float _387;
  float _393;
  float _394;
  float _396;
  float _399;
  float _400;
  float _403;
  float _405;
  float _407;
  float _408;
  float _413;
  float4 _417;
  float _422;
  float _427;
  float _429;
  float _436;
  float _442;
  float _443;
  float _446;
  float _447;
  float _452;
  float4 _454;
  float _463;
  float _465;
  float _472;
  float _479;
  float _480;
  float _483;
  float _484;
  float _489;
  float4 _491;
  float _500;
  float _502;
  float _509;
  float _516;
  float _517;
  float _520;
  float _521;
  float _526;
  float4 _528;
  float _537;
  float _539;
  float _546;
  float _557;
  bool _558;
  float _571;
  float _577;
  float _579;
  float _580;
  float _581;
  float _583;
  float _584;
  float _585;
  float _587;
  float _588;
  float _589;
  float _591;
  float _592;
  float _593;
  float _597;
  float _601;
  float _605;
  float _606;
  float _607;
  float _632;
  float _633;
  float _639;
  float _647;
  float _648;
  float _649;
  float _651;
  float _652;
  float _653;
  float _655;
  float _656;
  float _657;
  float _659;
  float _660;
  float _661;
  float _665;
  float _669;
  float _673;
  float _698;
  float _699;
  float _705;
  bool _713;
  float _716;
  float _718;
  float _719;
  float _720;
  float _721;
  float _722;
  float _723;
  float _725;
  float _726;
  float _727;
  float _728;
  float _729;
  float _730;
  float _732;
  float _733;
  float _734;
  float _736;
  float _737;
  float _738;
  float _740;
  float _741;
  float _742;
  float _744;
  float _745;
  float _746;
  float _750;
  float _754;
  float _758;
  float _759;
  float _760;
  float _778;
  float _779;
  float _780;
  float _781;
  float _782;
  float _783;
  float _785;
  float _786;
  float _787;
  float _789;
  float _790;
  float _791;
  float _793;
  float _794;
  float _795;
  float _797;
  float _798;
  float _799;
  float _803;
  float _807;
  float _811;
  float _828;
  float _829;
  uint _843;
  uint _851;
  uint _859;
  uint _867;
  uint _875;
  uint _883;
  uint _891;
  uint _899;
  uint _907;
  uint _915;
  uint _923;
  uint _931;
  uint _939;
  uint _947;
  uint _955;
  uint _963;
  bool _965;
  float _967;
  float _968;
  float _969;
  float _970;
  float _971;
  float _972;
  float _974;
  float _988;
  float _989;
  float _990;
  float _997;
  float _999;
  float _1004;
  float _1006;
  float _1007;
  float _1008;
  float _1011;
  float _1012;
  float _1013;
  float _1014;
  int _1017;
  int _1018;
  uint _1019;
  uint _1020;
  uint _1021;
  uint _1022;
  float4 _1028;
  float4 _1030;
  float4 _1032;
  float4 _1034;
  half4 _1037;
  float _1045;
  float _1047;
  float _1061;
  float _1063;
  float _1073;
  float _1074;
  int _1103;
  float4 _1105;
  float _1106;
  float _1107;
  float _1108;
  float4 _1110;
  float _1111;
  float _1112;
  float _1113;
  float4 _1115;
  float _1116;
  float _1117;
  float _1118;
  float4 _1120;
  float _1121;
  float _1122;
  float _1123;
  float _1125;
  float _1127;
  float _1129;
  float _1131;
  float _1133;
  float _1135;
  float _1136;
  float _1154;
  float _1156;
  float _1158;
  float _1176;
  float _1178;
  float _1180;
  float _1198;
  float _1200;
  float _1202;
  half _1233;
  half _1234;
  half _1235;
  float _1236;
  float _1237;
  float _1238;
  float _1249;
  float _1250;
  float _1253;
  float _1254;
  float _1255;
  float _1256;
  int _1259;
  int _1260;
  uint _1261;
  uint _1262;
  float4 _1268;
  float4 _1270;
  float4 _1272;
  float4 _1274;
  half4 _1277;
  float _1285;
  float _1287;
  float _1301;
  float _1303;
  float _1313;
  float _1314;
  int _1343;
  float4 _1345;
  float _1346;
  float _1347;
  float _1348;
  float4 _1350;
  float _1351;
  float _1352;
  float _1353;
  float4 _1355;
  float _1356;
  float _1357;
  float _1358;
  float4 _1360;
  float _1361;
  float _1362;
  float _1363;
  float _1365;
  float _1367;
  float _1369;
  float _1371;
  float _1373;
  float _1375;
  float _1376;
  float _1394;
  float _1396;
  float _1398;
  float _1416;
  float _1418;
  float _1420;
  float _1438;
  float _1440;
  float _1442;
  float _1497;
  float _1498;
  float _1501;
  float _1502;
  float _1503;
  float _1504;
  int _1507;
  int _1508;
  uint _1509;
  uint _1510;
  float4 _1516;
  float4 _1518;
  float4 _1520;
  float4 _1522;
  half4 _1525;
  float _1533;
  float _1535;
  float _1549;
  float _1551;
  float _1561;
  float _1562;
  int _1591;
  float4 _1593;
  float _1594;
  float _1595;
  float _1596;
  float4 _1598;
  float _1599;
  float _1600;
  float _1601;
  float4 _1603;
  float _1604;
  float _1605;
  float _1606;
  float4 _1608;
  float _1609;
  float _1610;
  float _1611;
  float _1613;
  float _1615;
  float _1617;
  float _1619;
  float _1621;
  float _1623;
  float _1624;
  float _1642;
  float _1644;
  float _1646;
  float _1664;
  float _1666;
  float _1668;
  float _1686;
  float _1688;
  float _1690;
  float _1745;
  float _1746;
  float _1749;
  float _1750;
  float _1751;
  float _1752;
  int _1755;
  int _1756;
  uint _1757;
  uint _1758;
  float4 _1764;
  float4 _1766;
  float4 _1768;
  float4 _1770;
  half4 _1773;
  float _1781;
  float _1783;
  float _1797;
  float _1799;
  float _1809;
  float _1810;
  int _1839;
  float4 _1841;
  float _1842;
  float _1843;
  float _1844;
  float4 _1846;
  float _1847;
  float _1848;
  float _1849;
  float4 _1851;
  float _1852;
  float _1853;
  float _1854;
  float4 _1856;
  float _1857;
  float _1858;
  float _1859;
  float _1861;
  float _1863;
  float _1865;
  float _1867;
  float _1869;
  float _1871;
  float _1872;
  float _1890;
  float _1892;
  float _1894;
  float _1912;
  float _1914;
  float _1916;
  float _1934;
  float _1936;
  float _1938;
  float _1993;
  float _1994;
  float _1997;
  float _1998;
  float _1999;
  float _2000;
  int _2003;
  int _2004;
  uint _2005;
  uint _2006;
  float4 _2012;
  float4 _2014;
  float4 _2016;
  float4 _2018;
  half4 _2021;
  float _2029;
  float _2031;
  float _2045;
  float _2047;
  float _2057;
  float _2058;
  int _2087;
  float4 _2089;
  float _2090;
  float _2091;
  float _2092;
  float4 _2094;
  float _2095;
  float _2096;
  float _2097;
  float4 _2099;
  float _2100;
  float _2101;
  float _2102;
  float4 _2104;
  float _2105;
  float _2106;
  float _2107;
  float _2109;
  float _2111;
  float _2113;
  float _2115;
  float _2117;
  float _2119;
  float _2120;
  float _2138;
  float _2140;
  float _2142;
  float _2160;
  float _2162;
  float _2164;
  float _2182;
  float _2184;
  float _2186;
  float _2241;
  float _2242;
  float _2245;
  float _2246;
  float _2247;
  float _2248;
  int _2251;
  int _2252;
  uint _2253;
  uint _2254;
  float4 _2260;
  float4 _2262;
  float4 _2264;
  float4 _2266;
  half4 _2269;
  float _2277;
  float _2279;
  float _2293;
  float _2295;
  float _2305;
  float _2306;
  int _2335;
  float4 _2337;
  float _2338;
  float _2339;
  float _2340;
  float4 _2342;
  float _2343;
  float _2344;
  float _2345;
  float4 _2347;
  float _2348;
  float _2349;
  float _2350;
  float4 _2352;
  float _2353;
  float _2354;
  float _2355;
  float _2357;
  float _2359;
  float _2361;
  float _2363;
  float _2365;
  float _2367;
  float _2368;
  float _2386;
  float _2388;
  float _2390;
  float _2408;
  float _2410;
  float _2412;
  float _2430;
  float _2432;
  float _2434;
  float _2489;
  float _2490;
  float _2493;
  float _2494;
  float _2495;
  float _2496;
  int _2499;
  int _2500;
  uint _2501;
  uint _2502;
  float4 _2508;
  float4 _2510;
  float4 _2512;
  float4 _2514;
  half4 _2517;
  float _2525;
  float _2527;
  float _2541;
  float _2543;
  float _2553;
  float _2554;
  int _2583;
  float4 _2585;
  float _2586;
  float _2587;
  float _2588;
  float4 _2590;
  float _2591;
  float _2592;
  float _2593;
  float4 _2595;
  float _2596;
  float _2597;
  float _2598;
  float4 _2600;
  float _2601;
  float _2602;
  float _2603;
  float _2605;
  float _2607;
  float _2609;
  float _2611;
  float _2613;
  float _2615;
  float _2616;
  float _2634;
  float _2636;
  float _2638;
  float _2656;
  float _2658;
  float _2660;
  float _2678;
  float _2680;
  float _2682;
  float _2737;
  float _2738;
  float _2741;
  float _2742;
  float _2743;
  float _2744;
  int _2747;
  int _2748;
  uint _2749;
  uint _2750;
  float4 _2756;
  float4 _2758;
  float4 _2760;
  float4 _2762;
  half4 _2765;
  float _2773;
  float _2775;
  float _2789;
  float _2791;
  float _2801;
  float _2802;
  int _2831;
  float4 _2833;
  float _2834;
  float _2835;
  float _2836;
  float4 _2838;
  float _2839;
  float _2840;
  float _2841;
  float4 _2843;
  float _2844;
  float _2845;
  float _2846;
  float4 _2848;
  float _2849;
  float _2850;
  float _2851;
  float _2853;
  float _2855;
  float _2857;
  float _2859;
  float _2861;
  float _2863;
  float _2864;
  float _2882;
  float _2884;
  float _2886;
  float _2904;
  float _2906;
  float _2908;
  float _2926;
  float _2928;
  float _2930;
  float _2985;
  float _2986;
  float _2989;
  float _2990;
  float _2991;
  float _2992;
  int _2995;
  int _2996;
  uint _2997;
  uint _2998;
  float4 _3004;
  float4 _3006;
  float4 _3008;
  float4 _3010;
  half4 _3013;
  float _3021;
  float _3023;
  float _3037;
  float _3039;
  float _3049;
  float _3050;
  int _3079;
  float4 _3081;
  float _3082;
  float _3083;
  float _3084;
  float4 _3086;
  float _3087;
  float _3088;
  float _3089;
  float4 _3091;
  float _3092;
  float _3093;
  float _3094;
  float4 _3096;
  float _3097;
  float _3098;
  float _3099;
  float _3101;
  float _3103;
  float _3105;
  float _3107;
  float _3109;
  float _3111;
  float _3112;
  float _3130;
  float _3132;
  float _3134;
  float _3152;
  float _3154;
  float _3156;
  float _3174;
  float _3176;
  float _3178;
  float _3233;
  float _3234;
  float _3237;
  float _3238;
  float _3239;
  float _3240;
  int _3243;
  int _3244;
  uint _3245;
  uint _3246;
  float4 _3252;
  float4 _3254;
  float4 _3256;
  float4 _3258;
  half4 _3261;
  float _3269;
  float _3271;
  float _3285;
  float _3287;
  float _3297;
  float _3298;
  int _3327;
  float4 _3329;
  float _3330;
  float _3331;
  float _3332;
  float4 _3334;
  float _3335;
  float _3336;
  float _3337;
  float4 _3339;
  float _3340;
  float _3341;
  float _3342;
  float4 _3344;
  float _3345;
  float _3346;
  float _3347;
  float _3349;
  float _3351;
  float _3353;
  float _3355;
  float _3357;
  float _3359;
  float _3360;
  float _3378;
  float _3380;
  float _3382;
  float _3400;
  float _3402;
  float _3404;
  float _3422;
  float _3424;
  float _3426;
  float _3481;
  float _3482;
  float _3485;
  float _3486;
  float _3487;
  float _3488;
  int _3491;
  int _3492;
  uint _3493;
  uint _3494;
  float4 _3500;
  float4 _3502;
  float4 _3504;
  float4 _3506;
  half4 _3509;
  float _3517;
  float _3519;
  float _3533;
  float _3535;
  float _3545;
  float _3546;
  int _3575;
  float4 _3577;
  float _3578;
  float _3579;
  float _3580;
  float4 _3582;
  float _3583;
  float _3584;
  float _3585;
  float4 _3587;
  float _3588;
  float _3589;
  float _3590;
  float4 _3592;
  float _3593;
  float _3594;
  float _3595;
  float _3597;
  float _3599;
  float _3601;
  float _3603;
  float _3605;
  float _3607;
  float _3608;
  float _3626;
  float _3628;
  float _3630;
  float _3648;
  float _3650;
  float _3652;
  float _3670;
  float _3672;
  float _3674;
  float _3729;
  float _3730;
  float _3733;
  float _3734;
  float _3735;
  float _3736;
  int _3739;
  int _3740;
  uint _3741;
  uint _3742;
  float4 _3748;
  float4 _3750;
  float4 _3752;
  float4 _3754;
  half4 _3757;
  float _3765;
  float _3767;
  float _3781;
  float _3783;
  float _3793;
  float _3794;
  int _3823;
  float4 _3825;
  float _3826;
  float _3827;
  float _3828;
  float4 _3830;
  float _3831;
  float _3832;
  float _3833;
  float4 _3835;
  float _3836;
  float _3837;
  float _3838;
  float4 _3840;
  float _3841;
  float _3842;
  float _3843;
  float _3845;
  float _3847;
  float _3849;
  float _3851;
  float _3853;
  float _3855;
  float _3856;
  float _3874;
  float _3876;
  float _3878;
  float _3896;
  float _3898;
  float _3900;
  float _3918;
  float _3920;
  float _3922;
  float _3977;
  float _3978;
  float _3981;
  float _3982;
  float _3983;
  float _3984;
  int _3987;
  int _3988;
  uint _3989;
  uint _3990;
  float4 _3996;
  float4 _3998;
  float4 _4000;
  float4 _4002;
  half4 _4005;
  float _4013;
  float _4015;
  float _4029;
  float _4031;
  float _4041;
  float _4042;
  int _4071;
  float4 _4073;
  float _4074;
  float _4075;
  float _4076;
  float4 _4078;
  float _4079;
  float _4080;
  float _4081;
  float4 _4083;
  float _4084;
  float _4085;
  float _4086;
  float4 _4088;
  float _4089;
  float _4090;
  float _4091;
  float _4093;
  float _4095;
  float _4097;
  float _4099;
  float _4101;
  float _4103;
  float _4104;
  float _4122;
  float _4124;
  float _4126;
  float _4144;
  float _4146;
  float _4148;
  float _4166;
  float _4168;
  float _4170;
  float _4225;
  float _4226;
  float _4229;
  float _4230;
  float _4231;
  float _4232;
  int _4235;
  int _4236;
  uint _4237;
  uint _4238;
  float4 _4244;
  float4 _4246;
  float4 _4248;
  float4 _4250;
  half4 _4253;
  float _4261;
  float _4263;
  float _4277;
  float _4279;
  float _4289;
  float _4290;
  int _4319;
  float4 _4321;
  float _4322;
  float _4323;
  float _4324;
  float4 _4326;
  float _4327;
  float _4328;
  float _4329;
  float4 _4331;
  float _4332;
  float _4333;
  float _4334;
  float4 _4336;
  float _4337;
  float _4338;
  float _4339;
  float _4341;
  float _4343;
  float _4345;
  float _4347;
  float _4349;
  float _4351;
  float _4352;
  float _4370;
  float _4372;
  float _4374;
  float _4392;
  float _4394;
  float _4396;
  float _4414;
  float _4416;
  float _4418;
  float _4473;
  float _4474;
  float _4477;
  float _4478;
  float _4479;
  float _4480;
  int _4483;
  int _4484;
  uint _4485;
  uint _4486;
  float4 _4492;
  float4 _4494;
  float4 _4496;
  float4 _4498;
  half4 _4501;
  float _4509;
  float _4511;
  float _4525;
  float _4527;
  float _4537;
  float _4538;
  int _4567;
  float4 _4569;
  float _4570;
  float _4571;
  float _4572;
  float4 _4574;
  float _4575;
  float _4576;
  float _4577;
  float4 _4579;
  float _4580;
  float _4581;
  float _4582;
  float4 _4584;
  float _4585;
  float _4586;
  float _4587;
  float _4589;
  float _4591;
  float _4593;
  float _4595;
  float _4597;
  float _4599;
  float _4600;
  float _4618;
  float _4620;
  float _4622;
  float _4640;
  float _4642;
  float _4644;
  float _4662;
  float _4664;
  float _4666;
  float _4721;
  float _4722;
  float _4725;
  float _4726;
  float _4727;
  float _4728;
  int _4731;
  int _4732;
  uint _4733;
  uint _4734;
  float4 _4740;
  float4 _4742;
  float4 _4744;
  float4 _4746;
  half4 _4749;
  float _4757;
  float _4759;
  float _4773;
  float _4775;
  float _4785;
  float _4786;
  int _4815;
  float4 _4817;
  float _4818;
  float _4819;
  float _4820;
  float4 _4822;
  float _4823;
  float _4824;
  float _4825;
  float4 _4827;
  float _4828;
  float _4829;
  float _4830;
  float4 _4832;
  float _4833;
  float _4834;
  float _4835;
  float _4837;
  float _4839;
  float _4841;
  float _4843;
  float _4845;
  float _4847;
  float _4848;
  float _4866;
  float _4868;
  float _4870;
  float _4888;
  float _4890;
  float _4892;
  float _4910;
  float _4912;
  float _4914;
  float _4960;
  float _4970;
  half _4974;
  half _4975;
  half _4976;
  float _4979;
  float _4980;
  float _4981;
  float _4982;
  float _5006;
  float _5007;
  float _5008;
  float _5009;
  float _5010;
  float _5022;
  float _5023;
  float _5030;
  float _5032;
  float _5036;
  float _5037;
  float _5038;
  float _5045;
  float _5061;
  float _5062;
  float _5083;
  float _5084;
  float _5105;
  float _5106;
  float _5117;
  float _5118;
  bool _5129;
  float _5131;
  float _5135;
  float _5147;
  float _5150;
  int _5160;
  bool _5161;
  bool _5162;
  bool _5163;
  float _5164;
  float _5167;
  float _5171;
  float _5174;
  float _5175;
  float _5177;
  float _5178;
  int _5183;
  int _5187;
  uint _5193;
  int _5198;
  int _5203;
  float _5204;
  float _5215;
  float _5216;
  float _5221;
  float _5236;
  float _5237;
  float _5241;
  float _5244;
  float _5247;
  float _5248;
  float _5250;
  float _5253;
  float _5254;
  float _5255;
  float _5256;
  float _5265;
  float _5269;
  float _5273;
  int _5274;
  float _5286;
  float _5308;
  bool _5309;
  float _5313;
  float _5355;
  float _5363;
  float _5364;
  float _5365;
  float _5367;
  float _5369;
  float _5371;
  float _5373;
  float _5377;
  float _5380;
  float _5386;
  float _5388;
  float _5389;
  float _5390;
  float _5391;
  float _5393;
  float _5394;
  float _5395;
  float _5396;
  float _5398;
  float _5399;
  float _5400;
  float _5401;
  float _5403;
  float _5404;
  float _5405;
  float _5406;
  float _5418;
  float _5422;
  float _5426;
  float _5427;
  float _5428;
  float _5444;
  float _5445;
  float _5446;
  float _5447;
  float _5451;
  float _5452;
  float _5455;
  float _5466;
  float _5467;
  float _5473;
  float _5474;
  float _5486;
  float _5487;
  float _5489;
  float _5491;
  float _5492;
  float _5499;
  float _5506;
  uint _5525;
  int _5527;
  float _5530;
  int _5531;
  bool _5532;
  float _5533;
  float _5535;
  float _5537;
  float _5540;
  bool _5544;
  int _5545;
  float _5617;
  float _5620;
  int _5665;
  bool _5685;
  float _5699;
  float _5700;
  float _5716;
  bool _5733;
  float _5769;
  int _5770;
  uint4 _5796;
  float _5802;
  float _5805;
  float _5809;
  float _5810;
  float _5811;
  float _5812;
  float _5849;
  int __loop_jump_target = -1;
  int _18[4];
  float _26[2];
  float _27[2];
  float _28[2];
  _32 = asint(__3__35__0__0__TileConstantBuffer_raw_uint[((int)((uint)(SV_GroupID.x) >> 7))]);
  _33 = _32.x;
  _34 = _32.y;
  _35 = _32.z;
  _36 = _32.w;
  _18[0] = _33;
  _18[1] = _34;
  _18[2] = _35;
  _18[3] = _36;
  _42 = _18[(((uint)(SV_GroupID.x) >> 5) & 3)];
  _46 = select((((int)(SV_GroupID.x) & 16) == 0), _42, ((uint)((uint)(_42)) >> 16));
  _58 = (uint)((uint)((int)((int)(((int)((uint)((uint)(_46)) << 2)) & 1020) | (int)((int)(SV_GroupID.x) & 3)) << 3)) + (uint)(SV_GroupThreadID.x);
  _59 = (uint)((uint)((int)((int)(((uint)((uint)(_46)) >> 6) & 1020) | (int)(((uint)(SV_GroupID.x) >> 2) & 3)) << 3)) + (uint)(SV_GroupThreadID.y);
  _60 = (float)((uint)((uint)(_58)));
  _61 = (float)((uint)((uint)(_59)));
  _65 = _bufferSizeAndInvSize.z;
  _66 = _bufferSizeAndInvSize.w;
  _69 = ((_65 * 2.0f) * (_60 + 0.5f)) + -1.0f;
  _72 = 1.0f - ((_66 * 2.0f) * (_61 + 0.5f));
  _74 = __3__36__0__0__g_depthStencil.Load(int3(_58, _59, 0));  // [sem: _3__36__0__0__g_depthStencil_load]
  _76 = (uint)((uint)(_74.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _79 = ((float)((uint)((uint)(_74.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
  _80 = _76 & 127;
  // RenoDX: >>> [Patch: ConnectedPatchEnvelope] [Version: 1.16.00]
  // Description: Per-pixel connected-patch relief state. Evaluated lazily at most once, and only
  // if the far march produces a suppression candidate, so pixels without one pay nothing.
  bool _rndxCpeReady = false;
  bool _rndxCpeEst = false;
  float _rndxCpeE = 0.0f;
  // RenoDX: <<< [Patch: ConnectedPatchEnvelope]
  _82 = __3__36__0__0__g_sceneNormal.Load(int3(_58, _59, 0));  // [sem: _3__36__0__0__g_sceneNormal_load]
  _98 = min(1.0f, ((((float)((uint)((uint)(_82.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _99 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_82.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _100 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_82.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_sceneNormal_load_derived]
  _102 = rsqrt(dot(float3(_98, _99, _100), float3(_98, _99, _100)));  // [sem: invLength]
  _103 = _102 * _98;
  _104 = _102 * _99;
  _105 = _102 * _100;
  _107 = (_79 == 1.0f);
  if (or((_79 < 1e-07f), _107)) {
    _110 = select(_107, 0.0f, 1.0f);
    _5866 = _110;
    _5867 = _110;
    _5868 = _110;
    _5869 = _110;  // [sem: expr_sat]
  } else {
    _113 = _nearFarProj.x;
    _114 = max(1e-07f, _79);
    _115 = _113 / _114;
    _117 = _invViewProjRelative[0].x;
    _118 = _invViewProjRelative[1].x;
    _119 = _invViewProjRelative[2].x;
    _120 = _invViewProjRelative[3].x;
    _122 = _invViewProjRelative[0].y;
    _123 = _invViewProjRelative[1].y;
    _124 = _invViewProjRelative[2].y;
    _125 = _invViewProjRelative[3].y;
    _127 = _invViewProjRelative[0].z;
    _128 = _invViewProjRelative[1].z;
    _129 = _invViewProjRelative[2].z;
    _130 = _invViewProjRelative[3].z;
    _132 = _invViewProjRelative[0].w;
    _133 = _invViewProjRelative[1].w;
    _134 = _invViewProjRelative[2].w;
    _135 = _invViewProjRelative[3].w;
    _151 = mad(_130, _114, mad(_125, _72, (_120 * _69))) + _135;
    _152 = (mad(_127, _114, mad(_122, _72, (_117 * _69))) + _132) / _151;
    _153 = (mad(_128, _114, mad(_123, _72, (_118 * _69))) + _133) / _151;
    _154 = (mad(_129, _114, mad(_124, _72, (_119 * _69))) + _134) / _151;
    _156 = rsqrt(dot(float3(_152, _153, _154), float3(_152, _153, _154)));  // [sem: invLength]
    _26[0] = 0.0f;
    _27[0] = 0.0f;
    _28[0] = 0.0f;
    _26[1] = 0.0f;
    _27[1] = 0.0f;
    _28[1] = 0.0f;
    _167 = _frameNumber.x;
    _169 = (int)(_80) + (int)(-51);
    _170 = ((uint)_169 < (uint)17);
    _172 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].x;
    _173 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].x;
    _174 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].x;
    _176 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].y;
    _177 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].y;
    _178 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].y;
    _180 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].z;
    _181 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].z;
    _182 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].z;
    _184 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[0].w;
    _185 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[1].w;
    _186 = __3__35__0__0__ShadowConstantBuffer_view._terrainShadowProjRelativeTexScale[2].w;
    _190 = mad(_180, _154, mad(_176, _153, (_172 * _152))) + _184;
    _194 = mad(_181, _154, mad(_177, _153, (_173 * _152))) + _185;
    _198 = mad(_182, _154, mad(_178, _153, (_174 * _152))) + _186;
    if (saturate(_190) == _190) {
      if (and((_198 >= 0.0001f), and((_198 <= 1.0f), (saturate(_194) == _194)))) {
        _209 = (float)((uint)((uint)(_167)));
        _220 = (frac(((_209 * 92.0f) + _60) * 0.0078125f) * 128.0f) + -64.34062f;
        _221 = (frac(((_209 * 71.0f) + _61) * 0.0078125f) * 128.0f) + -72.46562f;
        _226 = frac(dot(float3((_220 * _220), (_221 * _221), (_221 * _220)), float3(20.390625f, 60.703125f, 2.4281209f)));
        _231 = _bufferSizeAndInvSize.x;
        _242 = (uint)((uint)((((int)((uint)((uint)((uint)(_167)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_167)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_167)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_61 * _231) + _60));
        _250 = (uint)((uint)((((int)((uint)((uint)((uint)(_242)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_242)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_242)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_167));
        _258 = (uint)((uint)((((int)((uint)((uint)((uint)(_250)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_250)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_250)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_242));
        _266 = (uint)((uint)((((int)((uint)((uint)((uint)(_258)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_258)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_258)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_250));
        _274 = (uint)((uint)((((int)((uint)((uint)((uint)(_266)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_266)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_266)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_258));
        _282 = (uint)((uint)((((int)((uint)((uint)((uint)(_274)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_274)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_274)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_266));
        _290 = (uint)((uint)((((int)((uint)((uint)((uint)(_282)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_282)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_282)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_274));
        _298 = (uint)((uint)((((int)((uint)((uint)((uint)(_290)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_290)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_290)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_282));
        _306 = (uint)((uint)((((int)((uint)((uint)((uint)(_298)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_298)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_298)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_290));
        _314 = (uint)((uint)((((int)((uint)((uint)((uint)(_306)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_306)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_306)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_298));
        _322 = (uint)((uint)((((int)((uint)((uint)((uint)(_314)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_314)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_314)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_306));
        _330 = (uint)((uint)((((int)((uint)((uint)((uint)(_322)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_322)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_322)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_314));
        _338 = (uint)((uint)((((int)((uint)((uint)((uint)(_330)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_330)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_330)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_322));
        _346 = (uint)((uint)((((int)((uint)((uint)((uint)(_338)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_338)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_338)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_330));
        _354 = (uint)((uint)((((int)((uint)((uint)((uint)(_346)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_346)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_346)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_338));
        _362 = (uint)((uint)((((int)((uint)((uint)((uint)(_354)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_354)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_354)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_346));
        if ((_354 & 16777215) == 0) {
          _375 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_362)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_362)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_362)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_354))));
        } else {
          _375 = _354;
        }
        _380 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_375)) * (uint)(48271))) & 16777215)))) * 3.8146377e-06f);
        _387 = frac((((float)((uint)((uint)(_380)))) * 0.015625f) + (((float)((uint)((uint)(((int)((uint)(_226 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f));
        _393 = (_387 * 2.0f) + -1.0f;
        _394 = (((float)((uint)((uint)(reversebits(_380) ^ ((int)((uint)(_226 * 2.8747837e+08f))))))) * 4.656613e-10f) + -1.0f;
        _396 = rsqrt(dot(float2(_393, _394), float2(_393, _394)));  // [sem: invLength]
        _399 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[0].x;
        _400 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[0].y;
        _403 = ((_387 * 0.0009765625f) + -0.00048828125f) * _396;
        _405 = (_394 * _396) * 0.00048828125f;
        _407 = (_403 * _399) + _190;
        _408 = (_405 * _400) + _194;
        _413 = frac((_407 * 1024.0f) + -0.5f);
        _417 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_407, _408));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _422 = _198 + -0.005f;
        _427 = select((_417.w > _422), 1.0f, 0.0f);
        _429 = select((_417.x > _422), 1.0f, 0.0f);
        _436 = ((select((_417.z > _422), 1.0f, 0.0f) - _427) * _413) + _427;
        _442 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[1].x;
        _443 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[1].y;
        _446 = (_442 * _403) + _190;
        _447 = (_443 * _405) + _194;
        _452 = frac((_446 * 1024.0f) + -0.5f);
        _454 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_446, _447));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _463 = select((_454.w > _422), 1.0f, 0.0f);
        _465 = select((_454.x > _422), 1.0f, 0.0f);
        _472 = ((select((_454.z > _422), 1.0f, 0.0f) - _463) * _452) + _463;
        _479 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[2].x;
        _480 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[2].y;
        _483 = (_479 * _403) + _190;
        _484 = (_480 * _405) + _194;
        _489 = frac((_483 * 1024.0f) + -0.5f);
        _491 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_483, _484));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _500 = select((_491.w > _422), 1.0f, 0.0f);
        _502 = select((_491.x > _422), 1.0f, 0.0f);
        _509 = ((select((_491.z > _422), 1.0f, 0.0f) - _500) * _489) + _500;
        _516 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[3].x;
        _517 = __3__35__0__0__ShadowConstantBuffer_view._jitterOffset[3].y;
        _520 = (_516 * _403) + _190;
        _521 = (_517 * _405) + _194;
        _526 = frac((_520 * 1024.0f) + -0.5f);
        _528 = __3__36__0__0__g_terrainShadowDepth.GatherRed(__0__4__0__0__g_staticPointClamp, float2(_520, _521));  // [sem: _3__36__0__0__g_terrainShadowDepth_gather]
        _537 = select((_528.w > _422), 1.0f, 0.0f);
        _539 = select((_528.x > _422), 1.0f, 0.0f);
        _546 = ((select((_528.z > _422), 1.0f, 0.0f) - _537) * _526) + _537;
        _554 = ((((saturate((((((select((_454.y > _422), 1.0f, 0.0f) - _465) * _452) + _465) - _472) * frac((_447 * 1024.0f) + -0.5f)) + _472) + saturate((((((select((_417.y > _422), 1.0f, 0.0f) - _429) * _413) + _429) - _436) * frac((_408 * 1024.0f) + -0.5f)) + _436)) + saturate((((((select((_491.y > _422), 1.0f, 0.0f) - _502) * _489) + _502) - _509) * frac((_484 * 1024.0f) + -0.5f)) + _509)) + saturate((((((select((_528.y > _422), 1.0f, 0.0f) - _539) * _526) + _539) - _546) * frac((_521 * 1024.0f) + -0.5f)) + _546)) * 0.25f);
      } else {
        _554 = 1.0f;
      }
    } else {
      _554 = 1.0f;
    }
    _557 = min(max((_115 * 0.002f), 0.005f), 0.5f);
    _558 = ((uint)_169 > (uint)16);
    if (_558) {
      _567 = ((_557 * _103) + _152);
      _568 = ((_557 * _104) + _153);
      _569 = ((_557 * _105) + _154);
    } else {
      _567 = _152;
      _568 = _153;
      _569 = _154;
    }
    _571 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.y;
    _577 = sqrt(((_153 * _153) + (_152 * _152)) + (_154 * _154));
    _579 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].x;
    _580 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].x;
    _581 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].x;
    _583 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].y;
    _584 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].y;
    _585 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].y;
    _587 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].z;
    _588 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].z;
    _589 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].z;
    _591 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][0].w;
    _592 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][1].w;
    _593 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[1][2].w;
    _597 = mad(_587, _569, mad(_583, _568, (_579 * _567))) + _591;
    _601 = mad(_588, _569, mad(_584, _568, (_580 * _567))) + _592;
    _605 = mad(_589, _569, mad(_585, _568, (_581 * _567))) + _593;
    _606 = 4.0f / _571;
    _607 = 1.0f - _606;
    if (!or(or((!(_597 <= _607)), (!(_597 >= _606))), (!(_601 <= _607)))) {
      if (and((_577 < 128.0f), and((_605 >= -1.0f), and((_605 <= 1.0f), (_601 >= _606))))) {
        _632 = max(0.0f, ((abs((_597 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _633 = max(0.0f, ((abs((_601 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _26[1] = _597;
        _27[1] = _601;
        _28[1] = _605;
        _639 = _terrainNormalParams.y;
        _643 = select((_639 > 0.0f), 2e-05f, 8e-05f);
        _644 = 1;
        _645 = sqrt((_633 * _633) + (_632 * _632));
      } else {
        _643 = 0.0f;
        _644 = 0;
        _645 = 0.0f;
      }
    } else {
      _643 = 0.0f;
      _644 = 0;
      _645 = 0.0f;
    }
    _647 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].x;
    _648 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].x;
    _649 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].x;
    _651 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].y;
    _652 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].y;
    _653 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].y;
    _655 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].z;
    _656 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].z;
    _657 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].z;
    _659 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][0].w;
    _660 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][1].w;
    _661 = __3__35__0__0__ShadowConstantBuffer_view._dynamicShadowProjRelativeTexScale[0][2].w;
    _665 = mad(_655, _569, mad(_651, _568, (_647 * _567))) + _659;
    _669 = mad(_656, _569, mad(_652, _568, (_648 * _567))) + _660;
    _673 = mad(_657, _569, mad(_653, _568, (_649 * _567))) + _661;
    if (!or(or((!(_665 >= _606)), (!(_665 <= _607))), (!(_669 <= _607)))) {
      if (and((_577 < 128.0f), and((_673 >= -1.0f), and((_669 >= _606), (_673 <= 1.0f))))) {
        _698 = max(0.0f, ((abs((_665 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _699 = max(0.0f, ((abs((_669 * 2.0f) + -1.0f) + -0.9f) * 10.0f));
        _26[0] = _665;
        _27[0] = _669;
        _28[0] = _673;
        _705 = _terrainNormalParams.y;
        _709 = select((_705 > 0.0f), 5e-06f, 2e-05f);
        _710 = 1;
        _711 = 0;
        _712 = sqrt((_699 * _699) + (_698 * _698));
      } else {
        _709 = _643;
        _710 = _644;
        _711 = _644;
        _712 = _645;
      }
    } else {
      _709 = _643;
      _710 = _644;
      _711 = _644;
      _712 = _645;
    }
    _713 = (_710 == 0);
    [branch]
    if (_713) {
      _716 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.y;
      _718 = _viewPos.x;
      _719 = _viewPos.y;
      _720 = _viewPos.z;
      _721 = _718 + _567;
      _722 = _719 + _568;
      _723 = _720 + _569;
      _725 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].x;
      _726 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].y;
      _727 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[1].z;
      _728 = _721 - _725;
      _729 = _722 - _726;
      _730 = _723 - _727;
      _732 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].x;
      _733 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].x;
      _734 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].x;
      _736 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].y;
      _737 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].y;
      _738 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].y;
      _740 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].z;
      _741 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].z;
      _742 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].z;
      _744 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][0].w;
      _745 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][1].w;
      _746 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[1][2].w;
      _750 = mad(_740, _730, mad(_736, _729, (_732 * _728))) + _744;
      _754 = mad(_741, _730, mad(_737, _729, (_733 * _728))) + _745;
      _758 = mad(_742, _730, mad(_738, _729, (_734 * _728))) + _746;
      _759 = 2.0f / _716;
      _760 = 1.0f - _759;
      if (!or(or((!(_750 <= _760)), (!(_750 >= _759))), (!(_754 <= _760)))) {
        if (and((_758 >= 0.0001f), and((_758 <= 1.0f), (_754 >= _759)))) {
          _26[1] = _750;
          _27[1] = _754;
          _28[1] = _758;
          _774 = 0.0002f;
          _775 = 1;
          _776 = 1;
        } else {
          _774 = _709;
          _775 = 0;
          _776 = _711;
        }
      } else {
        _774 = _709;
        _775 = 0;
        _776 = _711;
      }
      _778 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].x;
      _779 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].y;
      _780 = __3__35__0__0__ShadowConstantBuffer_view._staticShadowPosition[0].z;
      _781 = _721 - _778;
      _782 = _722 - _779;
      _783 = _723 - _780;
      _785 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].x;
      _786 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].x;
      _787 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].x;
      _789 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].y;
      _790 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].y;
      _791 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].y;
      _793 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].z;
      _794 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].z;
      _795 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].z;
      _797 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][0].w;
      _798 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][1].w;
      _799 = __3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[0][2].w;
      _803 = mad(_793, _783, mad(_789, _782, (_785 * _781))) + _797;
      _807 = mad(_794, _783, mad(_790, _782, (_786 * _781))) + _798;
      _811 = mad(_795, _783, mad(_791, _782, (_787 * _781))) + _799;
      if (!or(or((!(_803 >= _759)), (!(_803 <= _760))), (!(_807 <= _760)))) {
        if (and((_811 >= 0.0001f), and((_807 >= _759), (_811 <= 1.0f)))) {
          _26[0] = _803;
          _27[0] = _807;
          _28[0] = _811;
          _825 = 0.0002f;
          _826 = 1;
          _827 = 0;
        } else {
          _825 = _774;
          _826 = _775;
          _827 = _776;
        }
      } else {
        _825 = _774;
        _826 = _775;
        _827 = _776;
      }
    } else {
      _825 = _709;
      _826 = 1;
      _827 = _711;
    }
    _828 = _bufferSizeAndInvSize.x;
    _829 = _bufferSizeAndInvSize.y;
    _843 = (uint)((uint)((((int)((uint)((uint)((uint)(_167)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_167)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_167)) >> 5) + (int)(-939442524)))) + (uint)((uint)((_61 * _828) + _60));
    _851 = (uint)((uint)((((int)((uint)((uint)((uint)(_843)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_843)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_843)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_167));
    _859 = (uint)((uint)((((int)((uint)((uint)((uint)(_851)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_851)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_851)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_843));
    _867 = (uint)((uint)((((int)((uint)((uint)((uint)(_859)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_859)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_859)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_851));
    _875 = (uint)((uint)((((int)((uint)((uint)((uint)(_867)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_867)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_867)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_859));
    _883 = (uint)((uint)((((int)((uint)((uint)((uint)(_875)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_875)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_875)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_867));
    _891 = (uint)((uint)((((int)((uint)((uint)((uint)(_883)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_883)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_883)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_875));
    _899 = (uint)((uint)((((int)((uint)((uint)((uint)(_891)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_891)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_891)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_883));
    _907 = (uint)((uint)((((int)((uint)((uint)((uint)(_899)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_899)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_899)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_891));
    _915 = (uint)((uint)((((int)((uint)((uint)((uint)(_907)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_907)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_907)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_899));
    _923 = (uint)((uint)((((int)((uint)((uint)((uint)(_915)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_915)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_915)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_907));
    _931 = (uint)((uint)((((int)((uint)((uint)((uint)(_923)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_923)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_923)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_915));
    _939 = (uint)((uint)((((int)((uint)((uint)((uint)(_931)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_931)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_931)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_923));
    _947 = (uint)((uint)((((int)((uint)((uint)((uint)(_939)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_939)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_939)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_931));
    _955 = (uint)((uint)((((int)((uint)((uint)((uint)(_947)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_947)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_947)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_939));
    _963 = (uint)((uint)((((int)((uint)((uint)((uint)(_955)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_955)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_955)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_947));
    _965 = ((_955 & 16777215) == 0);
    [branch]
    if (_713) {
      _5006 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.z;
      _5007 = __3__35__0__0__ShadowConstantBuffer_view._shadowSizeAndInvSize.w;
      _5008 = _26[min((uint)(_827), 1u)];
      _5009 = _27[min((uint)(_827), 1u)];
      _5010 = _28[min((uint)(_827), 1u)];
      if (_965) {
        _5021 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_963)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_963)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_963)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_955))));
      } else {
        _5021 = _955;
      }
      _5022 = _5006 * 2.0f;
      _5023 = _5007 * 2.0f;
      _5030 = _5006 * 2.3841858e-07f;
      _5032 = _5007 * 2.3841858e-07f;
      _5036 = ((((float)((uint)((uint)(((int)((uint)((uint)(_5021)) * (uint)(48271))) & 16777215)))) * _5030) - _5022) + _5008;
      _5037 = ((((float)((uint)((uint)(((int)((uint)((uint)(_5021)) * (uint)(-1964877855))) & 16777215)))) * _5032) - _5023) + _5009;
      _5038 = (float)((uint)((uint)(_827)));
      _5045 = _5010 - _825;
      _5061 = ((((float)((uint)((uint)(((int)((uint)((uint)(_5021)) * (uint)(-856141137))) & 16777215)))) * _5030) - _5022) + _5008;
      _5062 = ((((float)((uint)((uint)(((int)((uint)((uint)(_5021)) * (uint)(-613502015))) & 16777215)))) * _5032) - _5023) + _5009;
      _5083 = ((((float)((uint)((uint)(((int)((uint)((uint)(_5021)) * (uint)(-556260145))) & 16777215)))) * _5030) - _5022) + _5008;
      _5084 = ((((float)((uint)((uint)(((int)((uint)((uint)(_5021)) * (uint)(902075297))) & 16777215)))) * _5032) - _5023) + _5009;
      _5105 = ((((float)((uint)((uint)(((int)((uint)((uint)(_5021)) * (uint)(1698214639))) & 16777215)))) * _5030) - _5022) + _5008;
      _5106 = ((((float)((uint)((uint)(((int)((uint)((uint)(_5021)) * (uint)(773027713))) & 16777215)))) * _5032) - _5023) + _5009;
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
        uint _pcssSlice = min((uint)(_827), 1u);
        float _pcssUvPerMeterU = length((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[_pcssSlice][0]).xyz);
        float _pcssUvPerMeterV = length((__3__35__0__0__ShadowConstantBuffer_view._shadowProjRelativeTexScale[_pcssSlice][1]).xyz);
        float _pcssMetersPerCode = length(float3(
            (__3__35__0__0__ShadowConstantBuffer_view._invShadowViewProj[_pcssSlice][0]).z,
            (__3__35__0__0__ShadowConstantBuffer_view._invShadowViewProj[_pcssSlice][1]).z,
            (__3__35__0__0__ShadowConstantBuffer_view._invShadowViewProj[_pcssSlice][2]).z));
        float _pcssDistToLightM = _5010 * _pcssMetersPerCode;
        float _pcssSearchRm = _pcssTanHalf * min(_pcssDistToLightM, 64.0f);
        float _pcssMaxGapCode = min(_pcssDistToLightM, 64.0f) / max(_pcssMetersPerCode, 1e-12f);
        // Taps stay inside the slice's valid region; the native 2-texel radius floor is applied
        // after the border cap so the kernel never drops below vanilla's own excursion.
        float _pcssBorderU = max(0.0f, min(_5008, 1.0f - _5008) - _5022);
        float _pcssBorderV = max(0.0f, min(_5009, 1.0f - _5009) - _5023);
        float _pcssSearchRu = max(min(_pcssSearchRm * _pcssUvPerMeterU, _pcssBorderU), _5022);
        float _pcssSearchRv = max(min(_pcssSearchRm * _pcssUvPerMeterV, _pcssBorderV), _5023);
        float _pcssRot = 6.2831853f * frac(frac(52.9829189f * frac((0.06711056f * ((float)(_60))) + (0.00583715f * ((float)(_61))))) + (((float)((uint)(_frameNumber.x) & 63u)) * 0.3819660f));
        float _pcssBlockerSum = 0.0f;
        float _pcssBlockerCount = 0.0f;
        [unroll]
        for (int _pcssK = 0; _pcssK < 24; _pcssK++) {
          float _pcssFrac = ((float)(_pcssK)) * 0.041666668f;
          float _pcssAng = _pcssRot + (((float)(_pcssK)) * 2.3999632f);
          float _pcssTapU = _5008 + (cos(_pcssAng) * (_pcssSearchRu * _pcssFrac));
          float _pcssTapV = _5009 + (sin(_pcssAng) * (_pcssSearchRv * _pcssFrac));
          float _pcssLift = min((((_pcssSearchRu * _pcssFrac) / max(_pcssUvPerMeterU, 1e-12f)) / _pcssTanHalf) / max(_pcssMetersPerCode, 1e-12f), _pcssMaxGapCode);
          float _pcssDepth = (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_pcssTapU, _pcssTapV, _5038), 0.0f))).x);
          if (_pcssDepth < (_5045 - _pcssLift)) {
            _pcssBlockerSum += _pcssDepth;
            _pcssBlockerCount += 1.0f;
          }
        }
        if (_pcssBlockerCount <= 0.0f) {
          _5117 = (((saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_5061, _5062, _5038), _5045)).x)) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_5036, _5037, _5038), _5045)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_5083, _5084, _5038), _5045)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_5105, _5106, _5038), _5045)).x))) * 0.25f;
        } else {
          float _pcssGapCode = max(0.0f, _5045 - (_pcssBlockerSum / _pcssBlockerCount));
          float _pcssFilterRm = _pcssTanHalf * min(_pcssGapCode * _pcssMetersPerCode, 64.0f);
          float _pcssFilterRu = max(min(min(_pcssFilterRm * _pcssUvPerMeterU, _pcssSearchRu), _pcssBorderU), _5022 * 0.5f);
          float _pcssFilterRv = max(min(min(_pcssFilterRm * _pcssUvPerMeterV, _pcssSearchRv), _pcssBorderV), _5023 * 0.5f);
          float _pcssLiftCap = 0.25f * _pcssGapCode;
          float _pcssVisSum = 0.0f;
          [unroll]
          for (int _pcssJ = 0; _pcssJ < 16; _pcssJ++) {
            float _pcssFr = sqrt((((float)(_pcssJ)) + 0.5f) * 0.0625f);
            float _pcssAn = _pcssRot + (((float)(_pcssJ)) * 2.3999632f);
            float _pcssU = _5008 + (cos(_pcssAn) * (_pcssFilterRu * _pcssFr));
            float _pcssV = _5009 + (sin(_pcssAn) * (_pcssFilterRv * _pcssFr));
            float _pcssTapLift = min((((_pcssFilterRu * _pcssFr) / max(_pcssUvPerMeterU, 1e-12f)) / _pcssTanHalf) / max(_pcssMetersPerCode, 1e-12f), _pcssLiftCap);
            _pcssVisSum += saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_pcssU, _pcssV, _5038), (_5045 - _pcssTapLift))).x));
          }
          _5117 = _pcssVisSum * 0.0625f;
        }
      } else {
        _5117 = (((saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_5061, _5062, _5038), _5045)).x)) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_5036, _5037, _5038), _5045)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_5083, _5084, _5038), _5045)).x))) + saturate(1.0f - ((__3__36__0__0__g_shadowDepthArray.SampleCmpLevelZero(__3__40__0__0__g_samplerShadow, float3(_5105, _5106, _5038), _5045)).x))) * 0.25f;
      }
      // RenoDX: <<< [Patch: PcssSoftShadows]
      _5118 = (((max(0.0f, (_5010 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_5061, _5062, _5038), 0.0f))).x))) + max(0.0f, (_5010 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_5036, _5037, _5038), 0.0f))).x)))) + max(0.0f, (_5010 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_5083, _5084, _5038), 0.0f))).x)))) + max(0.0f, (_5010 - (((float4)(__3__36__0__0__g_shadowDepthArray.SampleLevel(__0__4__0__0__g_staticBilinearClamp, float3(_5105, _5106, _5038), 0.0f))).x)))) * 0.25f;
      _5124 = saturate(_5117 * _5117);  // [sem: expr_sat]
      // RenoDX: >>> [Patch: FarRayTracedShadowLab]
      // Description: Past the per-frame shadow maps the game uses its cached shadow maps alone: coarse,
      //              and without anything that moves. The ray traced sun shadow is combined in here as the near
      //              branch combines it with its own maps. The game's ray generation shader leaves this term
      //              lit past the per-frame cascades; with the row on, the add-on replaces that shader at launch
      //              so it traces every pixel, and the term then holds shadows as far as the ray tracing world
      //              reaches (about 200 units, measured).
      if (MICRO_SHADOW_LAB_FAR_RT != 0.f) {
        _5124 = min(_5124, (__3__36__0__0__g_raytracedShadow.Load(int3(_58, _59, 0))).x);
      }
      // RenoDX: <<< [Patch: FarRayTracedShadowLab]
      _5125 = saturate(_5118 * _5118);  // [sem: expr_sat]
      _5126 = 1.0h;
      _5127 = 1.0h;
      _5128 = 1.0h;
    } else {
      _967 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.x;
      _968 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.z;
      _969 = __3__35__0__0__ShadowConstantBuffer_view._dynmaicShadowSizeAndInvSize.w;
      _970 = _26[min((uint)(_827), 1u)];
      _971 = _27[min((uint)(_827), 1u)];
      _972 = _28[min((uint)(_827), 1u)];
      _974 = select((_827 == 0), 2.5f, 1.0f);
      if (_965) {
        _987 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_963)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_963)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_963)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_955))));
      } else {
        _987 = _955;
      }
      _988 = select(_170, (_974 * 0.75f), _974) * 0.66f;
      _989 = _988 * _968;
      _990 = _988 * _969;
      _997 = _989 * 1.1920929e-07f;
      _999 = _990 * 1.1920929e-07f;
      _1004 = _shadowAOParams.y;
      _1006 = min(100.0f, _1004) * 0.85f;
      // RenoDX: >>> [Patch: ShadowMapStart] [Version: 2.05.01]
      // Description: Where the per-frame shadow maps take over from ray tracing. The game leaves every caster inside
      //              a box of this size to ray tracing alone, so bodies that are not ray traced cast nothing there.
      //              Past the row's distance from the camera (_115 is the pixel's view depth) the box closes to
      //              nothing and every caster in the maps counts; at Vanilla the game's own value is kept.
      if (SHADOW_MAP_START_STEP != 0.f) {
        _1006 = lerp(_1006, -12.0f, SHADOW_MAP_HAND_OVER(_115));
      }
      // RenoDX: <<< [Patch: ShadowMapStart]
      _1007 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(48271))) & 16777215)))) * _997) - _989) + _970;
      _1008 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1964877855))) & 16777215)))) * _999) - _990) + _971;
      _1011 = (_1007 * _967) + -0.5f;
      _1012 = (_1008 * _571) + -0.5f;
      _1013 = frac(_1011);
      _1014 = frac(_1012);
      _1017 = (int)(floor(_1011));
      _1018 = (int)(floor(_1012));
      _1019 = (uint)(_967);
      _1020 = (uint)(_571);
      _1021 = (uint)((uint)(_1017)) + (uint)(1);
      _1022 = (uint)((uint)(_1018)) + (uint)(1);
      if (!or(((uint)_1017 > (uint)_1019), ((uint)_1018 > (uint)_1020))) {
        _1028 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1017, _1018, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1030 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1021, _1018, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1032 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1017, _1022, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1034 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1021, _1022, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1037 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_1017, _1018, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _1045 = max(0.0f, (_972 - _1028.x));
        _1047 = max(0.0f, (_972 - _1032.x));
        _1061 = saturate(exp2((_1028.x - _972) * 432808.5f));  // [sem: expr_sat]
        _1063 = saturate(exp2((_1032.x - _972) * 432808.5f));  // [sem: expr_sat]
        _1073 = ((saturate(exp2((_1030.x - _972) * 432808.5f)) - _1061) * _1013) + _1061;
        _1074 = ((max(0.0f, (_972 - _1030.x)) - _1045) * _1013) + _1045;
        _1103 = (int)(_827) << 2;
        _1105 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1103) + (int)(58)))];
        _1106 = _1105.x;
        _1107 = _1105.y;
        _1108 = _1105.z;
        _1110 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1103) + (int)(59)))];
        _1111 = _1110.x;
        _1112 = _1110.y;
        _1113 = _1110.z;
        _1115 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1103) + (int)(60)))];
        _1116 = _1115.x;
        _1117 = _1115.y;
        _1118 = _1115.z;
        _1120 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1103) + (int)(61)))];
        _1121 = _1120.x;
        _1122 = _1120.y;
        _1123 = _1120.z;
        _1125 = mad(_1111, _1008, (_1106 * _1007));
        _1127 = mad(_1116, _1028.x, _1125) + _1121;
        _1129 = mad(_1112, _1008, (_1107 * _1007));
        _1131 = mad(_1117, _1028.x, _1129) + _1122;
        _1133 = mad(_1113, _1008, (_1108 * _1007));
        _1135 = mad(_1118, _1028.x, _1133) + _1123;
        _1136 = -4.0f - _1006;
        _1154 = mad(_1116, _1030.x, _1125) + _1121;
        _1156 = mad(_1117, _1030.x, _1129) + _1122;
        _1158 = mad(_1118, _1030.x, _1133) + _1123;
        _1176 = mad(_1116, _1032.x, _1125) + _1121;
        _1178 = mad(_1117, _1032.x, _1129) + _1122;
        _1180 = mad(_1118, _1032.x, _1133) + _1123;
        _1198 = mad(_1116, _1034.x, _1125) + _1121;
        _1200 = mad(_1117, _1034.x, _1129) + _1122;
        _1202 = mad(_1118, _1034.x, _1133) + _1123;
        _1227 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1017, _1018, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1127 + _1136), (_1136 - _1127)) * 0.25f), (max((_1131 + _1136), (_1136 - _1131)) * 0.25f)), (max((_1135 + _1136), (_1136 - _1135)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1021, _1018, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1154 + _1136), (_1136 - _1154)) * 0.25f), (max((_1156 + _1136), (_1136 - _1156)) * 0.25f)), (max((_1158 + _1136), (_1136 - _1158)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1017, _1022, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1176 + _1136), (_1136 - _1176)) * 0.25f), (max((_1178 + _1136), (_1136 - _1178)) * 0.25f)), (max((_1180 + _1136), (_1136 - _1180)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1021, _1022, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1198 + _1136), (_1136 - _1198)) * 0.25f), (max((_1200 + _1136), (_1136 - _1200)) * 0.25f)), (max((_1202 + _1136), (_1136 - _1202)) * 0.25f)))))) * ((_1073 + -1.0f) + (((_1063 - _1073) + ((saturate(exp2((_1034.x - _972) * 432808.5f)) - _1063) * _1013)) * _1014))) + 1.0f);
        _1228 = ((((_1047 - _1074) + ((max(0.0f, (_972 - _1034.x)) - _1047) * _1013)) * _1014) + _1074);
        _1229 = false;
        _1230 = (half)(_1037.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1231 = (half)(_1037.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1232 = (half)(_1037.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _1227 = 1.0f;
        _1228 = 0.0f;
        _1229 = true;
        _1230 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1231 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1232 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      _1233 = select(_1229, 0.0f, _1230);
      _1234 = select(_1229, 0.0f, _1231);
      _1235 = select(_1229, 0.0f, _1232);
      _1236 = select(_1229, 0.0f, _1227);
      _1237 = select(_1229, 0.0f, _1228);
      _1238 = select(_1229, 0.0f, 1.0f);
      _1249 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-856141137))) & 16777215)))) * _997) - _989) + _970;
      _1250 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-613502015))) & 16777215)))) * _999) - _990) + _971;
      _1253 = (_1249 * _967) + -0.5f;
      _1254 = (_1250 * _571) + -0.5f;
      _1255 = frac(_1253);
      _1256 = frac(_1254);
      _1259 = (int)(floor(_1253));
      _1260 = (int)(floor(_1254));
      _1261 = (uint)((uint)(_1259)) + (uint)(1);
      _1262 = (uint)((uint)(_1260)) + (uint)(1);
      if (!or(((uint)_1259 > (uint)_1019), ((uint)_1260 > (uint)_1020))) {
        _1268 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1259, _1260, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1270 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1261, _1260, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1272 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1259, _1262, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1274 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1261, _1262, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1277 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_1259, _1260, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _1285 = max(0.0f, (_972 - _1268.x));
        _1287 = max(0.0f, (_972 - _1272.x));
        _1301 = saturate(exp2((_1268.x - _972) * 432808.5f));  // [sem: expr_sat]
        _1303 = saturate(exp2((_1272.x - _972) * 432808.5f));  // [sem: expr_sat]
        _1313 = ((saturate(exp2((_1270.x - _972) * 432808.5f)) - _1301) * _1255) + _1301;
        _1314 = ((max(0.0f, (_972 - _1270.x)) - _1285) * _1255) + _1285;
        _1343 = (int)(_827) << 2;
        _1345 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1343) + (int)(58)))];
        _1346 = _1345.x;
        _1347 = _1345.y;
        _1348 = _1345.z;
        _1350 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1343) + (int)(59)))];
        _1351 = _1350.x;
        _1352 = _1350.y;
        _1353 = _1350.z;
        _1355 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1343) + (int)(60)))];
        _1356 = _1355.x;
        _1357 = _1355.y;
        _1358 = _1355.z;
        _1360 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1343) + (int)(61)))];
        _1361 = _1360.x;
        _1362 = _1360.y;
        _1363 = _1360.z;
        _1365 = mad(_1351, _1250, (_1346 * _1249));
        _1367 = mad(_1356, _1268.x, _1365) + _1361;
        _1369 = mad(_1352, _1250, (_1347 * _1249));
        _1371 = mad(_1357, _1268.x, _1369) + _1362;
        _1373 = mad(_1353, _1250, (_1348 * _1249));
        _1375 = mad(_1358, _1268.x, _1373) + _1363;
        _1376 = -4.0f - _1006;
        _1394 = mad(_1356, _1270.x, _1365) + _1361;
        _1396 = mad(_1357, _1270.x, _1369) + _1362;
        _1398 = mad(_1358, _1270.x, _1373) + _1363;
        _1416 = mad(_1356, _1272.x, _1365) + _1361;
        _1418 = mad(_1357, _1272.x, _1369) + _1362;
        _1420 = mad(_1358, _1272.x, _1373) + _1363;
        _1438 = mad(_1356, _1274.x, _1365) + _1361;
        _1440 = mad(_1357, _1274.x, _1369) + _1362;
        _1442 = mad(_1358, _1274.x, _1373) + _1363;
        _1467 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1259, _1260, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1367 + _1376), (_1376 - _1367)) * 0.25f), (max((_1371 + _1376), (_1376 - _1371)) * 0.25f)), (max((_1375 + _1376), (_1376 - _1375)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1261, _1260, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1394 + _1376), (_1376 - _1394)) * 0.25f), (max((_1396 + _1376), (_1376 - _1396)) * 0.25f)), (max((_1398 + _1376), (_1376 - _1398)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1259, _1262, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1416 + _1376), (_1376 - _1416)) * 0.25f), (max((_1418 + _1376), (_1376 - _1418)) * 0.25f)), (max((_1420 + _1376), (_1376 - _1420)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1261, _1262, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1438 + _1376), (_1376 - _1438)) * 0.25f), (max((_1440 + _1376), (_1376 - _1440)) * 0.25f)), (max((_1442 + _1376), (_1376 - _1442)) * 0.25f)))))) * ((_1313 + -1.0f) + (((_1303 - _1313) + ((saturate(exp2((_1274.x - _972) * 432808.5f)) - _1303) * _1255)) * _1256))) + 1.0f);
        _1468 = ((((_1287 - _1314) + ((max(0.0f, (_972 - _1274.x)) - _1287) * _1255)) * _1256) + _1314);
        _1469 = false;
        _1470 = (half)(_1277.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1471 = (half)(_1277.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1472 = (half)(_1277.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _1467 = 1.0f;
        _1468 = 0.0f;
        _1469 = true;
        _1470 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1471 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1472 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_1469) {
        _1481 = ((half)(_1470 + _1233));
        _1482 = ((half)(_1471 + _1234));
        _1483 = ((half)(_1472 + _1235));
        _1484 = (_1467 + _1236);
        _1485 = (_1468 + _1237);
        _1486 = (_1238 + 1.0f);
      } else {
        _1481 = _1233;
        _1482 = _1234;
        _1483 = _1235;
        _1484 = _1236;
        _1485 = _1237;
        _1486 = _1238;
      }
      _1497 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-556260145))) & 16777215)))) * _997) - _989) + _970;
      _1498 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(902075297))) & 16777215)))) * _999) - _990) + _971;
      _1501 = (_1497 * _967) + -0.5f;
      _1502 = (_1498 * _571) + -0.5f;
      _1503 = frac(_1501);
      _1504 = frac(_1502);
      _1507 = (int)(floor(_1501));
      _1508 = (int)(floor(_1502));
      _1509 = (uint)((uint)(_1507)) + (uint)(1);
      _1510 = (uint)((uint)(_1508)) + (uint)(1);
      if (!or(((uint)_1507 > (uint)_1019), ((uint)_1508 > (uint)_1020))) {
        _1516 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1507, _1508, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1518 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1509, _1508, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1520 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1507, _1510, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1522 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1509, _1510, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1525 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_1507, _1508, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _1533 = max(0.0f, (_972 - _1516.x));
        _1535 = max(0.0f, (_972 - _1520.x));
        _1549 = saturate(exp2((_1516.x - _972) * 432808.5f));  // [sem: expr_sat]
        _1551 = saturate(exp2((_1520.x - _972) * 432808.5f));  // [sem: expr_sat]
        _1561 = ((saturate(exp2((_1518.x - _972) * 432808.5f)) - _1549) * _1503) + _1549;
        _1562 = ((max(0.0f, (_972 - _1518.x)) - _1533) * _1503) + _1533;
        _1591 = (int)(_827) << 2;
        _1593 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1591) + (int)(58)))];
        _1594 = _1593.x;
        _1595 = _1593.y;
        _1596 = _1593.z;
        _1598 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1591) + (int)(59)))];
        _1599 = _1598.x;
        _1600 = _1598.y;
        _1601 = _1598.z;
        _1603 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1591) + (int)(60)))];
        _1604 = _1603.x;
        _1605 = _1603.y;
        _1606 = _1603.z;
        _1608 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1591) + (int)(61)))];
        _1609 = _1608.x;
        _1610 = _1608.y;
        _1611 = _1608.z;
        _1613 = mad(_1599, _1498, (_1594 * _1497));
        _1615 = mad(_1604, _1516.x, _1613) + _1609;
        _1617 = mad(_1600, _1498, (_1595 * _1497));
        _1619 = mad(_1605, _1516.x, _1617) + _1610;
        _1621 = mad(_1601, _1498, (_1596 * _1497));
        _1623 = mad(_1606, _1516.x, _1621) + _1611;
        _1624 = -4.0f - _1006;
        _1642 = mad(_1604, _1518.x, _1613) + _1609;
        _1644 = mad(_1605, _1518.x, _1617) + _1610;
        _1646 = mad(_1606, _1518.x, _1621) + _1611;
        _1664 = mad(_1604, _1520.x, _1613) + _1609;
        _1666 = mad(_1605, _1520.x, _1617) + _1610;
        _1668 = mad(_1606, _1520.x, _1621) + _1611;
        _1686 = mad(_1604, _1522.x, _1613) + _1609;
        _1688 = mad(_1605, _1522.x, _1617) + _1610;
        _1690 = mad(_1606, _1522.x, _1621) + _1611;
        _1715 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1507, _1508, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1615 + _1624), (_1624 - _1615)) * 0.25f), (max((_1619 + _1624), (_1624 - _1619)) * 0.25f)), (max((_1623 + _1624), (_1624 - _1623)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1509, _1508, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1642 + _1624), (_1624 - _1642)) * 0.25f), (max((_1644 + _1624), (_1624 - _1644)) * 0.25f)), (max((_1646 + _1624), (_1624 - _1646)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1507, _1510, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1664 + _1624), (_1624 - _1664)) * 0.25f), (max((_1666 + _1624), (_1624 - _1666)) * 0.25f)), (max((_1668 + _1624), (_1624 - _1668)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1509, _1510, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1686 + _1624), (_1624 - _1686)) * 0.25f), (max((_1688 + _1624), (_1624 - _1688)) * 0.25f)), (max((_1690 + _1624), (_1624 - _1690)) * 0.25f)))))) * ((_1561 + -1.0f) + (((_1551 - _1561) + ((saturate(exp2((_1522.x - _972) * 432808.5f)) - _1551) * _1503)) * _1504))) + 1.0f);
        _1716 = ((((_1535 - _1562) + ((max(0.0f, (_972 - _1522.x)) - _1535) * _1503)) * _1504) + _1562);
        _1717 = false;
        _1718 = (half)(_1525.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1719 = (half)(_1525.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1720 = (half)(_1525.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _1715 = 1.0f;
        _1716 = 0.0f;
        _1717 = true;
        _1718 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1719 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1720 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_1717) {
        _1729 = ((half)(_1718 + _1481));
        _1730 = ((half)(_1719 + _1482));
        _1731 = ((half)(_1720 + _1483));
        _1732 = (_1715 + _1484);
        _1733 = (_1716 + _1485);
        _1734 = (_1486 + 1.0f);
      } else {
        _1729 = _1481;
        _1730 = _1482;
        _1731 = _1483;
        _1732 = _1484;
        _1733 = _1485;
        _1734 = _1486;
      }
      _1745 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1698214639))) & 16777215)))) * _997) - _989) + _970;
      _1746 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(773027713))) & 16777215)))) * _999) - _990) + _971;
      _1749 = (_1745 * _967) + -0.5f;
      _1750 = (_1746 * _571) + -0.5f;
      _1751 = frac(_1749);
      _1752 = frac(_1750);
      _1755 = (int)(floor(_1749));
      _1756 = (int)(floor(_1750));
      _1757 = (uint)((uint)(_1755)) + (uint)(1);
      _1758 = (uint)((uint)(_1756)) + (uint)(1);
      if (!or(((uint)_1755 > (uint)_1019), ((uint)_1756 > (uint)_1020))) {
        _1764 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1755, _1756, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1766 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1757, _1756, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1768 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1755, _1758, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1770 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_1757, _1758, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _1773 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_1755, _1756, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _1781 = max(0.0f, (_972 - _1764.x));
        _1783 = max(0.0f, (_972 - _1768.x));
        _1797 = saturate(exp2((_1764.x - _972) * 432808.5f));  // [sem: expr_sat]
        _1799 = saturate(exp2((_1768.x - _972) * 432808.5f));  // [sem: expr_sat]
        _1809 = ((saturate(exp2((_1766.x - _972) * 432808.5f)) - _1797) * _1751) + _1797;
        _1810 = ((max(0.0f, (_972 - _1766.x)) - _1781) * _1751) + _1781;
        _1839 = (int)(_827) << 2;
        _1841 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1839) + (int)(58)))];
        _1842 = _1841.x;
        _1843 = _1841.y;
        _1844 = _1841.z;
        _1846 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1839) + (int)(59)))];
        _1847 = _1846.x;
        _1848 = _1846.y;
        _1849 = _1846.z;
        _1851 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1839) + (int)(60)))];
        _1852 = _1851.x;
        _1853 = _1851.y;
        _1854 = _1851.z;
        _1856 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_1839) + (int)(61)))];
        _1857 = _1856.x;
        _1858 = _1856.y;
        _1859 = _1856.z;
        _1861 = mad(_1847, _1746, (_1842 * _1745));
        _1863 = mad(_1852, _1764.x, _1861) + _1857;
        _1865 = mad(_1848, _1746, (_1843 * _1745));
        _1867 = mad(_1853, _1764.x, _1865) + _1858;
        _1869 = mad(_1849, _1746, (_1844 * _1745));
        _1871 = mad(_1854, _1764.x, _1869) + _1859;
        _1872 = -4.0f - _1006;
        _1890 = mad(_1852, _1766.x, _1861) + _1857;
        _1892 = mad(_1853, _1766.x, _1865) + _1858;
        _1894 = mad(_1854, _1766.x, _1869) + _1859;
        _1912 = mad(_1852, _1768.x, _1861) + _1857;
        _1914 = mad(_1853, _1768.x, _1865) + _1858;
        _1916 = mad(_1854, _1768.x, _1869) + _1859;
        _1934 = mad(_1852, _1770.x, _1861) + _1857;
        _1936 = mad(_1853, _1770.x, _1865) + _1858;
        _1938 = mad(_1854, _1770.x, _1869) + _1859;
        _1963 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1755, _1756, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1863 + _1872), (_1872 - _1863)) * 0.25f), (max((_1867 + _1872), (_1872 - _1867)) * 0.25f)), (max((_1871 + _1872), (_1872 - _1871)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1757, _1756, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1890 + _1872), (_1872 - _1890)) * 0.25f), (max((_1892 + _1872), (_1872 - _1892)) * 0.25f)), (max((_1894 + _1872), (_1872 - _1894)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1755, _1758, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1912 + _1872), (_1872 - _1912)) * 0.25f), (max((_1914 + _1872), (_1872 - _1914)) * 0.25f)), (max((_1916 + _1872), (_1872 - _1916)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_1757, _1758, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_1934 + _1872), (_1872 - _1934)) * 0.25f), (max((_1936 + _1872), (_1872 - _1936)) * 0.25f)), (max((_1938 + _1872), (_1872 - _1938)) * 0.25f)))))) * ((_1809 + -1.0f) + (((_1799 - _1809) + ((saturate(exp2((_1770.x - _972) * 432808.5f)) - _1799) * _1751)) * _1752))) + 1.0f);
        _1964 = ((((_1783 - _1810) + ((max(0.0f, (_972 - _1770.x)) - _1783) * _1751)) * _1752) + _1810);
        _1965 = false;
        _1966 = (half)(_1773.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1967 = (half)(_1773.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1968 = (half)(_1773.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _1963 = 1.0f;
        _1964 = 0.0f;
        _1965 = true;
        _1966 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1967 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _1968 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_1965) {
        _1977 = ((half)(_1966 + _1729));
        _1978 = ((half)(_1967 + _1730));
        _1979 = ((half)(_1968 + _1731));
        _1980 = (_1963 + _1732);
        _1981 = (_1964 + _1733);
        _1982 = (_1734 + 1.0f);
      } else {
        _1977 = _1729;
        _1978 = _1730;
        _1979 = _1731;
        _1980 = _1732;
        _1981 = _1733;
        _1982 = _1734;
      }
      _1993 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(144866575))) & 16777215)))) * _997) - _989) + _970;
      _1994 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(647683937))) & 16777215)))) * _999) - _990) + _971;
      _1997 = (_1993 * _967) + -0.5f;
      _1998 = (_1994 * _571) + -0.5f;
      _1999 = frac(_1997);
      _2000 = frac(_1998);
      _2003 = (int)(floor(_1997));
      _2004 = (int)(floor(_1998));
      _2005 = (uint)((uint)(_2003)) + (uint)(1);
      _2006 = (uint)((uint)(_2004)) + (uint)(1);
      if (!or(((uint)_2003 > (uint)_1019), ((uint)_2004 > (uint)_1020))) {
        _2012 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2003, _2004, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2014 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2005, _2004, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2016 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2003, _2006, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2018 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2005, _2006, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2021 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_2003, _2004, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _2029 = max(0.0f, (_972 - _2012.x));
        _2031 = max(0.0f, (_972 - _2016.x));
        _2045 = saturate(exp2((_2012.x - _972) * 432808.5f));  // [sem: expr_sat]
        _2047 = saturate(exp2((_2016.x - _972) * 432808.5f));  // [sem: expr_sat]
        _2057 = ((saturate(exp2((_2014.x - _972) * 432808.5f)) - _2045) * _1999) + _2045;
        _2058 = ((max(0.0f, (_972 - _2014.x)) - _2029) * _1999) + _2029;
        _2087 = (int)(_827) << 2;
        _2089 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2087) + (int)(58)))];
        _2090 = _2089.x;
        _2091 = _2089.y;
        _2092 = _2089.z;
        _2094 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2087) + (int)(59)))];
        _2095 = _2094.x;
        _2096 = _2094.y;
        _2097 = _2094.z;
        _2099 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2087) + (int)(60)))];
        _2100 = _2099.x;
        _2101 = _2099.y;
        _2102 = _2099.z;
        _2104 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2087) + (int)(61)))];
        _2105 = _2104.x;
        _2106 = _2104.y;
        _2107 = _2104.z;
        _2109 = mad(_2095, _1994, (_2090 * _1993));
        _2111 = mad(_2100, _2012.x, _2109) + _2105;
        _2113 = mad(_2096, _1994, (_2091 * _1993));
        _2115 = mad(_2101, _2012.x, _2113) + _2106;
        _2117 = mad(_2097, _1994, (_2092 * _1993));
        _2119 = mad(_2102, _2012.x, _2117) + _2107;
        _2120 = -4.0f - _1006;
        _2138 = mad(_2100, _2014.x, _2109) + _2105;
        _2140 = mad(_2101, _2014.x, _2113) + _2106;
        _2142 = mad(_2102, _2014.x, _2117) + _2107;
        _2160 = mad(_2100, _2016.x, _2109) + _2105;
        _2162 = mad(_2101, _2016.x, _2113) + _2106;
        _2164 = mad(_2102, _2016.x, _2117) + _2107;
        _2182 = mad(_2100, _2018.x, _2109) + _2105;
        _2184 = mad(_2101, _2018.x, _2113) + _2106;
        _2186 = mad(_2102, _2018.x, _2117) + _2107;
        _2211 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2003, _2004, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_2111 + _2120), (_2120 - _2111)) * 0.25f), (max((_2115 + _2120), (_2120 - _2115)) * 0.25f)), (max((_2119 + _2120), (_2120 - _2119)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2005, _2004, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_2138 + _2120), (_2120 - _2138)) * 0.25f), (max((_2140 + _2120), (_2120 - _2140)) * 0.25f)), (max((_2142 + _2120), (_2120 - _2142)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2003, _2006, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_2160 + _2120), (_2120 - _2160)) * 0.25f), (max((_2162 + _2120), (_2120 - _2162)) * 0.25f)), (max((_2164 + _2120), (_2120 - _2164)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2005, _2006, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_2182 + _2120), (_2120 - _2182)) * 0.25f), (max((_2184 + _2120), (_2120 - _2184)) * 0.25f)), (max((_2186 + _2120), (_2120 - _2186)) * 0.25f)))))) * ((_2057 + -1.0f) + (((_2047 - _2057) + ((saturate(exp2((_2018.x - _972) * 432808.5f)) - _2047) * _1999)) * _2000))) + 1.0f);
        _2212 = ((((_2031 - _2058) + ((max(0.0f, (_972 - _2018.x)) - _2031) * _1999)) * _2000) + _2058);
        _2213 = false;
        _2214 = (half)(_2021.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2215 = (half)(_2021.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2216 = (half)(_2021.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _2211 = 1.0f;
        _2212 = 0.0f;
        _2213 = true;
        _2214 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2215 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2216 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_2213) {
        _2225 = ((half)(_2214 + _1977));
        _2226 = ((half)(_2215 + _1978));
        _2227 = ((half)(_2216 + _1979));
        _2228 = (_2211 + _1980);
        _2229 = (_2212 + _1981);
        _2230 = (_1982 + 1.0f);
      } else {
        _2225 = _1977;
        _2226 = _1978;
        _2227 = _1979;
        _2228 = _1980;
        _2229 = _1981;
        _2230 = _1982;
      }
      _2241 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1284375343))) & 16777215)))) * _997) - _989) + _970;
      _2242 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(229264193))) & 16777215)))) * _999) - _990) + _971;
      _2245 = (_2241 * _967) + -0.5f;
      _2246 = (_2242 * _571) + -0.5f;
      _2247 = frac(_2245);
      _2248 = frac(_2246);
      _2251 = (int)(floor(_2245));
      _2252 = (int)(floor(_2246));
      _2253 = (uint)((uint)(_2251)) + (uint)(1);
      _2254 = (uint)((uint)(_2252)) + (uint)(1);
      if (!or(((uint)_2251 > (uint)_1019), ((uint)_2252 > (uint)_1020))) {
        _2260 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2251, _2252, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2262 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2253, _2252, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2264 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2251, _2254, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2266 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2253, _2254, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2269 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_2251, _2252, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _2277 = max(0.0f, (_972 - _2260.x));
        _2279 = max(0.0f, (_972 - _2264.x));
        _2293 = saturate(exp2((_2260.x - _972) * 432808.5f));  // [sem: expr_sat]
        _2295 = saturate(exp2((_2264.x - _972) * 432808.5f));  // [sem: expr_sat]
        _2305 = ((saturate(exp2((_2262.x - _972) * 432808.5f)) - _2293) * _2247) + _2293;
        _2306 = ((max(0.0f, (_972 - _2262.x)) - _2277) * _2247) + _2277;
        _2335 = (int)(_827) << 2;
        _2337 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2335) + (int)(58)))];
        _2338 = _2337.x;
        _2339 = _2337.y;
        _2340 = _2337.z;
        _2342 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2335) + (int)(59)))];
        _2343 = _2342.x;
        _2344 = _2342.y;
        _2345 = _2342.z;
        _2347 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2335) + (int)(60)))];
        _2348 = _2347.x;
        _2349 = _2347.y;
        _2350 = _2347.z;
        _2352 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2335) + (int)(61)))];
        _2353 = _2352.x;
        _2354 = _2352.y;
        _2355 = _2352.z;
        _2357 = mad(_2343, _2242, (_2338 * _2241));
        _2359 = mad(_2348, _2260.x, _2357) + _2353;
        _2361 = mad(_2344, _2242, (_2339 * _2241));
        _2363 = mad(_2349, _2260.x, _2361) + _2354;
        _2365 = mad(_2345, _2242, (_2340 * _2241));
        _2367 = mad(_2350, _2260.x, _2365) + _2355;
        _2368 = -4.0f - _1006;
        _2386 = mad(_2348, _2262.x, _2357) + _2353;
        _2388 = mad(_2349, _2262.x, _2361) + _2354;
        _2390 = mad(_2350, _2262.x, _2365) + _2355;
        _2408 = mad(_2348, _2264.x, _2357) + _2353;
        _2410 = mad(_2349, _2264.x, _2361) + _2354;
        _2412 = mad(_2350, _2264.x, _2365) + _2355;
        _2430 = mad(_2348, _2266.x, _2357) + _2353;
        _2432 = mad(_2349, _2266.x, _2361) + _2354;
        _2434 = mad(_2350, _2266.x, _2365) + _2355;
        _2459 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2251, _2252, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_2359 + _2368), (_2368 - _2359)) * 0.25f), (max((_2363 + _2368), (_2368 - _2363)) * 0.25f)), (max((_2367 + _2368), (_2368 - _2367)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2253, _2252, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_2386 + _2368), (_2368 - _2386)) * 0.25f), (max((_2388 + _2368), (_2368 - _2388)) * 0.25f)), (max((_2390 + _2368), (_2368 - _2390)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2251, _2254, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_2408 + _2368), (_2368 - _2408)) * 0.25f), (max((_2410 + _2368), (_2368 - _2410)) * 0.25f)), (max((_2412 + _2368), (_2368 - _2412)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2253, _2254, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_2430 + _2368), (_2368 - _2430)) * 0.25f), (max((_2432 + _2368), (_2368 - _2432)) * 0.25f)), (max((_2434 + _2368), (_2368 - _2434)) * 0.25f)))))) * ((_2305 + -1.0f) + (((_2295 - _2305) + ((saturate(exp2((_2266.x - _972) * 432808.5f)) - _2295) * _2247)) * _2248))) + 1.0f);
        _2460 = ((((_2279 - _2306) + ((max(0.0f, (_972 - _2266.x)) - _2279) * _2247)) * _2248) + _2306);
        _2461 = false;
        _2462 = (half)(_2269.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2463 = (half)(_2269.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2464 = (half)(_2269.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _2459 = 1.0f;
        _2460 = 0.0f;
        _2461 = true;
        _2462 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2463 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2464 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_2461) {
        _2473 = ((half)(_2462 + _2225));
        _2474 = ((half)(_2463 + _2226));
        _2475 = ((half)(_2464 + _2227));
        _2476 = (_2459 + _2228);
        _2477 = (_2460 + _2229);
        _2478 = (_2230 + 1.0f);
      } else {
        _2473 = _2225;
        _2474 = _2226;
        _2475 = _2227;
        _2476 = _2228;
        _2477 = _2229;
        _2478 = _2230;
      }
      _2489 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1318861489))) & 16777215)))) * _997) - _989) + _970;
      _2490 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1537293089))) & 16777215)))) * _999) - _990) + _971;
      _2493 = (_2489 * _967) + -0.5f;
      _2494 = (_2490 * _571) + -0.5f;
      _2495 = frac(_2493);
      _2496 = frac(_2494);
      _2499 = (int)(floor(_2493));
      _2500 = (int)(floor(_2494));
      _2501 = (uint)((uint)(_2499)) + (uint)(1);
      _2502 = (uint)((uint)(_2500)) + (uint)(1);
      if (!or(((uint)_2499 > (uint)_1019), ((uint)_2500 > (uint)_1020))) {
        _2508 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2499, _2500, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2510 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2501, _2500, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2512 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2499, _2502, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2514 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2501, _2502, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2517 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_2499, _2500, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _2525 = max(0.0f, (_972 - _2508.x));
        _2527 = max(0.0f, (_972 - _2512.x));
        _2541 = saturate(exp2((_2508.x - _972) * 432808.5f));  // [sem: expr_sat]
        _2543 = saturate(exp2((_2512.x - _972) * 432808.5f));  // [sem: expr_sat]
        _2553 = ((saturate(exp2((_2510.x - _972) * 432808.5f)) - _2541) * _2495) + _2541;
        _2554 = ((max(0.0f, (_972 - _2510.x)) - _2525) * _2495) + _2525;
        _2583 = (int)(_827) << 2;
        _2585 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2583) + (int)(58)))];
        _2586 = _2585.x;
        _2587 = _2585.y;
        _2588 = _2585.z;
        _2590 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2583) + (int)(59)))];
        _2591 = _2590.x;
        _2592 = _2590.y;
        _2593 = _2590.z;
        _2595 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2583) + (int)(60)))];
        _2596 = _2595.x;
        _2597 = _2595.y;
        _2598 = _2595.z;
        _2600 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2583) + (int)(61)))];
        _2601 = _2600.x;
        _2602 = _2600.y;
        _2603 = _2600.z;
        _2605 = mad(_2591, _2490, (_2586 * _2489));
        _2607 = mad(_2596, _2508.x, _2605) + _2601;
        _2609 = mad(_2592, _2490, (_2587 * _2489));
        _2611 = mad(_2597, _2508.x, _2609) + _2602;
        _2613 = mad(_2593, _2490, (_2588 * _2489));
        _2615 = mad(_2598, _2508.x, _2613) + _2603;
        _2616 = -4.0f - _1006;
        _2634 = mad(_2596, _2510.x, _2605) + _2601;
        _2636 = mad(_2597, _2510.x, _2609) + _2602;
        _2638 = mad(_2598, _2510.x, _2613) + _2603;
        _2656 = mad(_2596, _2512.x, _2605) + _2601;
        _2658 = mad(_2597, _2512.x, _2609) + _2602;
        _2660 = mad(_2598, _2512.x, _2613) + _2603;
        _2678 = mad(_2596, _2514.x, _2605) + _2601;
        _2680 = mad(_2597, _2514.x, _2609) + _2602;
        _2682 = mad(_2598, _2514.x, _2613) + _2603;
        _2707 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2499, _2500, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_2607 + _2616), (_2616 - _2607)) * 0.25f), (max((_2611 + _2616), (_2616 - _2611)) * 0.25f)), (max((_2615 + _2616), (_2616 - _2615)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2501, _2500, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_2634 + _2616), (_2616 - _2634)) * 0.25f), (max((_2636 + _2616), (_2616 - _2636)) * 0.25f)), (max((_2638 + _2616), (_2616 - _2638)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2499, _2502, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_2656 + _2616), (_2616 - _2656)) * 0.25f), (max((_2658 + _2616), (_2616 - _2658)) * 0.25f)), (max((_2660 + _2616), (_2616 - _2660)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2501, _2502, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_2678 + _2616), (_2616 - _2678)) * 0.25f), (max((_2680 + _2616), (_2616 - _2680)) * 0.25f)), (max((_2682 + _2616), (_2616 - _2682)) * 0.25f)))))) * ((_2553 + -1.0f) + (((_2543 - _2553) + ((saturate(exp2((_2514.x - _972) * 432808.5f)) - _2543) * _2495)) * _2496))) + 1.0f);
        _2708 = ((((_2527 - _2554) + ((max(0.0f, (_972 - _2514.x)) - _2527) * _2495)) * _2496) + _2554);
        _2709 = false;
        _2710 = (half)(_2517.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2711 = (half)(_2517.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2712 = (half)(_2517.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _2707 = 1.0f;
        _2708 = 0.0f;
        _2709 = true;
        _2710 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2711 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2712 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_2709) {
        _2721 = ((half)(_2710 + _2473));
        _2722 = ((half)(_2711 + _2474));
        _2723 = ((half)(_2712 + _2475));
        _2724 = (_2707 + _2476);
        _2725 = (_2708 + _2477);
        _2726 = (_2478 + 1.0f);
      } else {
        _2721 = _2473;
        _2722 = _2474;
        _2723 = _2475;
        _2724 = _2476;
        _2725 = _2477;
        _2726 = _2478;
      }
      _2737 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1770241169))) & 16777215)))) * _997) - _989) + _970;
      _2738 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1357852417))) & 16777215)))) * _999) - _990) + _971;
      _2741 = (_2737 * _967) + -0.5f;
      _2742 = (_2738 * _571) + -0.5f;
      _2743 = frac(_2741);
      _2744 = frac(_2742);
      _2747 = (int)(floor(_2741));
      _2748 = (int)(floor(_2742));
      _2749 = (uint)((uint)(_2747)) + (uint)(1);
      _2750 = (uint)((uint)(_2748)) + (uint)(1);
      if (!or(((uint)_2747 > (uint)_1019), ((uint)_2748 > (uint)_1020))) {
        _2756 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2747, _2748, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2758 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2749, _2748, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2760 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2747, _2750, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2762 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2749, _2750, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _2765 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_2747, _2748, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _2773 = max(0.0f, (_972 - _2756.x));
        _2775 = max(0.0f, (_972 - _2760.x));
        _2789 = saturate(exp2((_2756.x - _972) * 432808.5f));  // [sem: expr_sat]
        _2791 = saturate(exp2((_2760.x - _972) * 432808.5f));  // [sem: expr_sat]
        _2801 = ((saturate(exp2((_2758.x - _972) * 432808.5f)) - _2789) * _2743) + _2789;
        _2802 = ((max(0.0f, (_972 - _2758.x)) - _2773) * _2743) + _2773;
        _2831 = (int)(_827) << 2;
        _2833 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2831) + (int)(58)))];
        _2834 = _2833.x;
        _2835 = _2833.y;
        _2836 = _2833.z;
        _2838 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2831) + (int)(59)))];
        _2839 = _2838.x;
        _2840 = _2838.y;
        _2841 = _2838.z;
        _2843 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2831) + (int)(60)))];
        _2844 = _2843.x;
        _2845 = _2843.y;
        _2846 = _2843.z;
        _2848 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_2831) + (int)(61)))];
        _2849 = _2848.x;
        _2850 = _2848.y;
        _2851 = _2848.z;
        _2853 = mad(_2839, _2738, (_2834 * _2737));
        _2855 = mad(_2844, _2756.x, _2853) + _2849;
        _2857 = mad(_2840, _2738, (_2835 * _2737));
        _2859 = mad(_2845, _2756.x, _2857) + _2850;
        _2861 = mad(_2841, _2738, (_2836 * _2737));
        _2863 = mad(_2846, _2756.x, _2861) + _2851;
        _2864 = -4.0f - _1006;
        _2882 = mad(_2844, _2758.x, _2853) + _2849;
        _2884 = mad(_2845, _2758.x, _2857) + _2850;
        _2886 = mad(_2846, _2758.x, _2861) + _2851;
        _2904 = mad(_2844, _2760.x, _2853) + _2849;
        _2906 = mad(_2845, _2760.x, _2857) + _2850;
        _2908 = mad(_2846, _2760.x, _2861) + _2851;
        _2926 = mad(_2844, _2762.x, _2853) + _2849;
        _2928 = mad(_2845, _2762.x, _2857) + _2850;
        _2930 = mad(_2846, _2762.x, _2861) + _2851;
        _2955 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2747, _2748, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_2855 + _2864), (_2864 - _2855)) * 0.25f), (max((_2859 + _2864), (_2864 - _2859)) * 0.25f)), (max((_2863 + _2864), (_2864 - _2863)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2749, _2748, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_2882 + _2864), (_2864 - _2882)) * 0.25f), (max((_2884 + _2864), (_2864 - _2884)) * 0.25f)), (max((_2886 + _2864), (_2864 - _2886)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2747, _2750, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_2904 + _2864), (_2864 - _2904)) * 0.25f), (max((_2906 + _2864), (_2864 - _2906)) * 0.25f)), (max((_2908 + _2864), (_2864 - _2908)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2749, _2750, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_2926 + _2864), (_2864 - _2926)) * 0.25f), (max((_2928 + _2864), (_2864 - _2928)) * 0.25f)), (max((_2930 + _2864), (_2864 - _2930)) * 0.25f)))))) * ((_2801 + -1.0f) + (((_2791 - _2801) + ((saturate(exp2((_2762.x - _972) * 432808.5f)) - _2791) * _2743)) * _2744))) + 1.0f);
        _2956 = ((((_2775 - _2802) + ((max(0.0f, (_972 - _2762.x)) - _2775) * _2743)) * _2744) + _2802);
        _2957 = false;
        _2958 = (half)(_2765.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2959 = (half)(_2765.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2960 = (half)(_2765.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _2955 = 1.0f;
        _2956 = 0.0f;
        _2957 = true;
        _2958 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2959 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _2960 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_2957) {
        _2969 = ((half)(_2958 + _2721));
        _2970 = ((half)(_2959 + _2722));
        _2971 = ((half)(_2960 + _2723));
        _2972 = (_2955 + _2724);
        _2973 = (_2956 + _2725);
        _2974 = (_2726 + 1.0f);
      } else {
        _2969 = _2721;
        _2970 = _2722;
        _2971 = _2723;
        _2972 = _2724;
        _2973 = _2725;
        _2974 = _2726;
      }
      _2985 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-601883249))) & 16777215)))) * _997) - _989) + _970;
      _2986 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1947444961))) & 16777215)))) * _999) - _990) + _971;
      _2989 = (_2985 * _967) + -0.5f;
      _2990 = (_2986 * _571) + -0.5f;
      _2991 = frac(_2989);
      _2992 = frac(_2990);
      _2995 = (int)(floor(_2989));
      _2996 = (int)(floor(_2990));
      _2997 = (uint)((uint)(_2995)) + (uint)(1);
      _2998 = (uint)((uint)(_2996)) + (uint)(1);
      if (!or(((uint)_2995 > (uint)_1019), ((uint)_2996 > (uint)_1020))) {
        _3004 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2995, _2996, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3006 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2997, _2996, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3008 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2995, _2998, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3010 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_2997, _2998, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3013 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_2995, _2996, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _3021 = max(0.0f, (_972 - _3004.x));
        _3023 = max(0.0f, (_972 - _3008.x));
        _3037 = saturate(exp2((_3004.x - _972) * 432808.5f));  // [sem: expr_sat]
        _3039 = saturate(exp2((_3008.x - _972) * 432808.5f));  // [sem: expr_sat]
        _3049 = ((saturate(exp2((_3006.x - _972) * 432808.5f)) - _3037) * _2991) + _3037;
        _3050 = ((max(0.0f, (_972 - _3006.x)) - _3021) * _2991) + _3021;
        _3079 = (int)(_827) << 2;
        _3081 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3079) + (int)(58)))];
        _3082 = _3081.x;
        _3083 = _3081.y;
        _3084 = _3081.z;
        _3086 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3079) + (int)(59)))];
        _3087 = _3086.x;
        _3088 = _3086.y;
        _3089 = _3086.z;
        _3091 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3079) + (int)(60)))];
        _3092 = _3091.x;
        _3093 = _3091.y;
        _3094 = _3091.z;
        _3096 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3079) + (int)(61)))];
        _3097 = _3096.x;
        _3098 = _3096.y;
        _3099 = _3096.z;
        _3101 = mad(_3087, _2986, (_3082 * _2985));
        _3103 = mad(_3092, _3004.x, _3101) + _3097;
        _3105 = mad(_3088, _2986, (_3083 * _2985));
        _3107 = mad(_3093, _3004.x, _3105) + _3098;
        _3109 = mad(_3089, _2986, (_3084 * _2985));
        _3111 = mad(_3094, _3004.x, _3109) + _3099;
        _3112 = -4.0f - _1006;
        _3130 = mad(_3092, _3006.x, _3101) + _3097;
        _3132 = mad(_3093, _3006.x, _3105) + _3098;
        _3134 = mad(_3094, _3006.x, _3109) + _3099;
        _3152 = mad(_3092, _3008.x, _3101) + _3097;
        _3154 = mad(_3093, _3008.x, _3105) + _3098;
        _3156 = mad(_3094, _3008.x, _3109) + _3099;
        _3174 = mad(_3092, _3010.x, _3101) + _3097;
        _3176 = mad(_3093, _3010.x, _3105) + _3098;
        _3178 = mad(_3094, _3010.x, _3109) + _3099;
        _3203 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2995, _2996, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_3103 + _3112), (_3112 - _3103)) * 0.25f), (max((_3107 + _3112), (_3112 - _3107)) * 0.25f)), (max((_3111 + _3112), (_3112 - _3111)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2997, _2996, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_3130 + _3112), (_3112 - _3130)) * 0.25f), (max((_3132 + _3112), (_3112 - _3132)) * 0.25f)), (max((_3134 + _3112), (_3112 - _3134)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2995, _2998, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_3152 + _3112), (_3112 - _3152)) * 0.25f), (max((_3154 + _3112), (_3112 - _3154)) * 0.25f)), (max((_3156 + _3112), (_3112 - _3156)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_2997, _2998, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_3174 + _3112), (_3112 - _3174)) * 0.25f), (max((_3176 + _3112), (_3112 - _3176)) * 0.25f)), (max((_3178 + _3112), (_3112 - _3178)) * 0.25f)))))) * ((_3049 + -1.0f) + (((_3039 - _3049) + ((saturate(exp2((_3010.x - _972) * 432808.5f)) - _3039) * _2991)) * _2992))) + 1.0f);
        _3204 = ((((_3023 - _3050) + ((max(0.0f, (_972 - _3010.x)) - _3023) * _2991)) * _2992) + _3050);
        _3205 = false;
        _3206 = (half)(_3013.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3207 = (half)(_3013.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3208 = (half)(_3013.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _3203 = 1.0f;
        _3204 = 0.0f;
        _3205 = true;
        _3206 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3207 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3208 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_3205) {
        _3217 = ((half)(_3206 + _2969));
        _3218 = ((half)(_3207 + _2970));
        _3219 = ((half)(_3208 + _2971));
        _3220 = (_3203 + _2972);
        _3221 = (_3204 + _2973);
        _3222 = (_2974 + 1.0f);
      } else {
        _3217 = _2969;
        _3218 = _2970;
        _3219 = _2971;
        _3220 = _2972;
        _3221 = _2973;
        _3222 = _2974;
      }
      _3233 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1166504879))) & 16777215)))) * _997) - _989) + _970;
      _3234 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1335763649))) & 16777215)))) * _999) - _990) + _971;
      _3237 = (_3233 * _967) + -0.5f;
      _3238 = (_3234 * _571) + -0.5f;
      _3239 = frac(_3237);
      _3240 = frac(_3238);
      _3243 = (int)(floor(_3237));
      _3244 = (int)(floor(_3238));
      _3245 = (uint)((uint)(_3243)) + (uint)(1);
      _3246 = (uint)((uint)(_3244)) + (uint)(1);
      if (!or(((uint)_3243 > (uint)_1019), ((uint)_3244 > (uint)_1020))) {
        _3252 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3243, _3244, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3254 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3245, _3244, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3256 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3243, _3246, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3258 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3245, _3246, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3261 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_3243, _3244, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _3269 = max(0.0f, (_972 - _3252.x));
        _3271 = max(0.0f, (_972 - _3256.x));
        _3285 = saturate(exp2((_3252.x - _972) * 432808.5f));  // [sem: expr_sat]
        _3287 = saturate(exp2((_3256.x - _972) * 432808.5f));  // [sem: expr_sat]
        _3297 = ((saturate(exp2((_3254.x - _972) * 432808.5f)) - _3285) * _3239) + _3285;
        _3298 = ((max(0.0f, (_972 - _3254.x)) - _3269) * _3239) + _3269;
        _3327 = (int)(_827) << 2;
        _3329 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3327) + (int)(58)))];
        _3330 = _3329.x;
        _3331 = _3329.y;
        _3332 = _3329.z;
        _3334 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3327) + (int)(59)))];
        _3335 = _3334.x;
        _3336 = _3334.y;
        _3337 = _3334.z;
        _3339 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3327) + (int)(60)))];
        _3340 = _3339.x;
        _3341 = _3339.y;
        _3342 = _3339.z;
        _3344 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3327) + (int)(61)))];
        _3345 = _3344.x;
        _3346 = _3344.y;
        _3347 = _3344.z;
        _3349 = mad(_3335, _3234, (_3330 * _3233));
        _3351 = mad(_3340, _3252.x, _3349) + _3345;
        _3353 = mad(_3336, _3234, (_3331 * _3233));
        _3355 = mad(_3341, _3252.x, _3353) + _3346;
        _3357 = mad(_3337, _3234, (_3332 * _3233));
        _3359 = mad(_3342, _3252.x, _3357) + _3347;
        _3360 = -4.0f - _1006;
        _3378 = mad(_3340, _3254.x, _3349) + _3345;
        _3380 = mad(_3341, _3254.x, _3353) + _3346;
        _3382 = mad(_3342, _3254.x, _3357) + _3347;
        _3400 = mad(_3340, _3256.x, _3349) + _3345;
        _3402 = mad(_3341, _3256.x, _3353) + _3346;
        _3404 = mad(_3342, _3256.x, _3357) + _3347;
        _3422 = mad(_3340, _3258.x, _3349) + _3345;
        _3424 = mad(_3341, _3258.x, _3353) + _3346;
        _3426 = mad(_3342, _3258.x, _3357) + _3347;
        _3451 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3243, _3244, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_3351 + _3360), (_3360 - _3351)) * 0.25f), (max((_3355 + _3360), (_3360 - _3355)) * 0.25f)), (max((_3359 + _3360), (_3360 - _3359)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3245, _3244, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_3378 + _3360), (_3360 - _3378)) * 0.25f), (max((_3380 + _3360), (_3360 - _3380)) * 0.25f)), (max((_3382 + _3360), (_3360 - _3382)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3243, _3246, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_3400 + _3360), (_3360 - _3400)) * 0.25f), (max((_3402 + _3360), (_3360 - _3402)) * 0.25f)), (max((_3404 + _3360), (_3360 - _3404)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3245, _3246, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_3422 + _3360), (_3360 - _3422)) * 0.25f), (max((_3424 + _3360), (_3360 - _3424)) * 0.25f)), (max((_3426 + _3360), (_3360 - _3426)) * 0.25f)))))) * ((_3297 + -1.0f) + (((_3287 - _3297) + ((saturate(exp2((_3258.x - _972) * 432808.5f)) - _3287) * _3239)) * _3240))) + 1.0f);
        _3452 = ((((_3271 - _3298) + ((max(0.0f, (_972 - _3258.x)) - _3271) * _3239)) * _3240) + _3298);
        _3453 = false;
        _3454 = (half)(_3261.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3455 = (half)(_3261.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3456 = (half)(_3261.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _3451 = 1.0f;
        _3452 = 0.0f;
        _3453 = true;
        _3454 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3455 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3456 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_3453) {
        _3465 = ((half)(_3454 + _3217));
        _3466 = ((half)(_3455 + _3218));
        _3467 = ((half)(_3456 + _3219));
        _3468 = (_3451 + _3220);
        _3469 = (_3452 + _3221);
        _3470 = (_3222 + 1.0f);
      } else {
        _3465 = _3217;
        _3466 = _3218;
        _3467 = _3219;
        _3468 = _3220;
        _3469 = _3221;
        _3470 = _3222;
      }
      _3481 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1696913969))) & 16777215)))) * _997) - _989) + _970;
      _3482 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1882071713))) & 16777215)))) * _999) - _990) + _971;
      _3485 = (_3481 * _967) + -0.5f;
      _3486 = (_3482 * _571) + -0.5f;
      _3487 = frac(_3485);
      _3488 = frac(_3486);
      _3491 = (int)(floor(_3485));
      _3492 = (int)(floor(_3486));
      _3493 = (uint)((uint)(_3491)) + (uint)(1);
      _3494 = (uint)((uint)(_3492)) + (uint)(1);
      if (!or(((uint)_3491 > (uint)_1019), ((uint)_3492 > (uint)_1020))) {
        _3500 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3491, _3492, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3502 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3493, _3492, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3504 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3491, _3494, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3506 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3493, _3494, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3509 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_3491, _3492, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _3517 = max(0.0f, (_972 - _3500.x));
        _3519 = max(0.0f, (_972 - _3504.x));
        _3533 = saturate(exp2((_3500.x - _972) * 432808.5f));  // [sem: expr_sat]
        _3535 = saturate(exp2((_3504.x - _972) * 432808.5f));  // [sem: expr_sat]
        _3545 = ((saturate(exp2((_3502.x - _972) * 432808.5f)) - _3533) * _3487) + _3533;
        _3546 = ((max(0.0f, (_972 - _3502.x)) - _3517) * _3487) + _3517;
        _3575 = (int)(_827) << 2;
        _3577 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3575) + (int)(58)))];
        _3578 = _3577.x;
        _3579 = _3577.y;
        _3580 = _3577.z;
        _3582 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3575) + (int)(59)))];
        _3583 = _3582.x;
        _3584 = _3582.y;
        _3585 = _3582.z;
        _3587 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3575) + (int)(60)))];
        _3588 = _3587.x;
        _3589 = _3587.y;
        _3590 = _3587.z;
        _3592 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3575) + (int)(61)))];
        _3593 = _3592.x;
        _3594 = _3592.y;
        _3595 = _3592.z;
        _3597 = mad(_3583, _3482, (_3578 * _3481));
        _3599 = mad(_3588, _3500.x, _3597) + _3593;
        _3601 = mad(_3584, _3482, (_3579 * _3481));
        _3603 = mad(_3589, _3500.x, _3601) + _3594;
        _3605 = mad(_3585, _3482, (_3580 * _3481));
        _3607 = mad(_3590, _3500.x, _3605) + _3595;
        _3608 = -4.0f - _1006;
        _3626 = mad(_3588, _3502.x, _3597) + _3593;
        _3628 = mad(_3589, _3502.x, _3601) + _3594;
        _3630 = mad(_3590, _3502.x, _3605) + _3595;
        _3648 = mad(_3588, _3504.x, _3597) + _3593;
        _3650 = mad(_3589, _3504.x, _3601) + _3594;
        _3652 = mad(_3590, _3504.x, _3605) + _3595;
        _3670 = mad(_3588, _3506.x, _3597) + _3593;
        _3672 = mad(_3589, _3506.x, _3601) + _3594;
        _3674 = mad(_3590, _3506.x, _3605) + _3595;
        _3699 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3491, _3492, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_3599 + _3608), (_3608 - _3599)) * 0.25f), (max((_3603 + _3608), (_3608 - _3603)) * 0.25f)), (max((_3607 + _3608), (_3608 - _3607)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3493, _3492, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_3626 + _3608), (_3608 - _3626)) * 0.25f), (max((_3628 + _3608), (_3608 - _3628)) * 0.25f)), (max((_3630 + _3608), (_3608 - _3630)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3491, _3494, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_3648 + _3608), (_3608 - _3648)) * 0.25f), (max((_3650 + _3608), (_3608 - _3650)) * 0.25f)), (max((_3652 + _3608), (_3608 - _3652)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3493, _3494, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_3670 + _3608), (_3608 - _3670)) * 0.25f), (max((_3672 + _3608), (_3608 - _3672)) * 0.25f)), (max((_3674 + _3608), (_3608 - _3674)) * 0.25f)))))) * ((_3545 + -1.0f) + (((_3535 - _3545) + ((saturate(exp2((_3506.x - _972) * 432808.5f)) - _3535) * _3487)) * _3488))) + 1.0f);
        _3700 = ((((_3519 - _3546) + ((max(0.0f, (_972 - _3506.x)) - _3519) * _3487)) * _3488) + _3546);
        _3701 = false;
        _3702 = (half)(_3509.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3703 = (half)(_3509.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3704 = (half)(_3509.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _3699 = 1.0f;
        _3700 = 0.0f;
        _3701 = true;
        _3702 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3703 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3704 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_3701) {
        _3713 = ((half)(_3702 + _3465));
        _3714 = ((half)(_3703 + _3466));
        _3715 = ((half)(_3704 + _3467));
        _3716 = (_3699 + _3468);
        _3717 = (_3700 + _3469);
        _3718 = (_3470 + 1.0f);
      } else {
        _3713 = _3465;
        _3714 = _3466;
        _3715 = _3467;
        _3716 = _3468;
        _3717 = _3469;
        _3718 = _3470;
      }
      _3729 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1959554065))) & 16777215)))) * _997) - _989) + _970;
      _3730 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-1569511807))) & 16777215)))) * _999) - _990) + _971;
      _3733 = (_3729 * _967) + -0.5f;
      _3734 = (_3730 * _571) + -0.5f;
      _3735 = frac(_3733);
      _3736 = frac(_3734);
      _3739 = (int)(floor(_3733));
      _3740 = (int)(floor(_3734));
      _3741 = (uint)((uint)(_3739)) + (uint)(1);
      _3742 = (uint)((uint)(_3740)) + (uint)(1);
      if (!or(((uint)_3739 > (uint)_1019), ((uint)_3740 > (uint)_1020))) {
        _3748 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3739, _3740, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3750 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3741, _3740, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3752 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3739, _3742, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3754 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3741, _3742, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3757 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_3739, _3740, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _3765 = max(0.0f, (_972 - _3748.x));
        _3767 = max(0.0f, (_972 - _3752.x));
        _3781 = saturate(exp2((_3748.x - _972) * 432808.5f));  // [sem: expr_sat]
        _3783 = saturate(exp2((_3752.x - _972) * 432808.5f));  // [sem: expr_sat]
        _3793 = ((saturate(exp2((_3750.x - _972) * 432808.5f)) - _3781) * _3735) + _3781;
        _3794 = ((max(0.0f, (_972 - _3750.x)) - _3765) * _3735) + _3765;
        _3823 = (int)(_827) << 2;
        _3825 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3823) + (int)(58)))];
        _3826 = _3825.x;
        _3827 = _3825.y;
        _3828 = _3825.z;
        _3830 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3823) + (int)(59)))];
        _3831 = _3830.x;
        _3832 = _3830.y;
        _3833 = _3830.z;
        _3835 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3823) + (int)(60)))];
        _3836 = _3835.x;
        _3837 = _3835.y;
        _3838 = _3835.z;
        _3840 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_3823) + (int)(61)))];
        _3841 = _3840.x;
        _3842 = _3840.y;
        _3843 = _3840.z;
        _3845 = mad(_3831, _3730, (_3826 * _3729));
        _3847 = mad(_3836, _3748.x, _3845) + _3841;
        _3849 = mad(_3832, _3730, (_3827 * _3729));
        _3851 = mad(_3837, _3748.x, _3849) + _3842;
        _3853 = mad(_3833, _3730, (_3828 * _3729));
        _3855 = mad(_3838, _3748.x, _3853) + _3843;
        _3856 = -4.0f - _1006;
        _3874 = mad(_3836, _3750.x, _3845) + _3841;
        _3876 = mad(_3837, _3750.x, _3849) + _3842;
        _3878 = mad(_3838, _3750.x, _3853) + _3843;
        _3896 = mad(_3836, _3752.x, _3845) + _3841;
        _3898 = mad(_3837, _3752.x, _3849) + _3842;
        _3900 = mad(_3838, _3752.x, _3853) + _3843;
        _3918 = mad(_3836, _3754.x, _3845) + _3841;
        _3920 = mad(_3837, _3754.x, _3849) + _3842;
        _3922 = mad(_3838, _3754.x, _3853) + _3843;
        _3947 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3739, _3740, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_3847 + _3856), (_3856 - _3847)) * 0.25f), (max((_3851 + _3856), (_3856 - _3851)) * 0.25f)), (max((_3855 + _3856), (_3856 - _3855)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3741, _3740, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_3874 + _3856), (_3856 - _3874)) * 0.25f), (max((_3876 + _3856), (_3856 - _3876)) * 0.25f)), (max((_3878 + _3856), (_3856 - _3878)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3739, _3742, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_3896 + _3856), (_3856 - _3896)) * 0.25f), (max((_3898 + _3856), (_3856 - _3898)) * 0.25f)), (max((_3900 + _3856), (_3856 - _3900)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3741, _3742, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_3918 + _3856), (_3856 - _3918)) * 0.25f), (max((_3920 + _3856), (_3856 - _3920)) * 0.25f)), (max((_3922 + _3856), (_3856 - _3922)) * 0.25f)))))) * ((_3793 + -1.0f) + (((_3783 - _3793) + ((saturate(exp2((_3754.x - _972) * 432808.5f)) - _3783) * _3735)) * _3736))) + 1.0f);
        _3948 = ((((_3767 - _3794) + ((max(0.0f, (_972 - _3754.x)) - _3767) * _3735)) * _3736) + _3794);
        _3949 = false;
        _3950 = (half)(_3757.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3951 = (half)(_3757.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3952 = (half)(_3757.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _3947 = 1.0f;
        _3948 = 0.0f;
        _3949 = true;
        _3950 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3951 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _3952 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_3949) {
        _3961 = ((half)(_3950 + _3713));
        _3962 = ((half)(_3951 + _3714));
        _3963 = ((half)(_3952 + _3715));
        _3964 = (_3947 + _3716);
        _3965 = (_3948 + _3717);
        _3966 = (_3718 + 1.0f);
      } else {
        _3961 = _3713;
        _3962 = _3714;
        _3963 = _3715;
        _3964 = _3716;
        _3965 = _3717;
        _3966 = _3718;
      }
      _3977 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1318665743))) & 16777215)))) * _997) - _989) + _970;
      _3978 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1898753633))) & 16777215)))) * _999) - _990) + _971;
      _3981 = (_3977 * _967) + -0.5f;
      _3982 = (_3978 * _571) + -0.5f;
      _3983 = frac(_3981);
      _3984 = frac(_3982);
      _3987 = (int)(floor(_3981));
      _3988 = (int)(floor(_3982));
      _3989 = (uint)((uint)(_3987)) + (uint)(1);
      _3990 = (uint)((uint)(_3988)) + (uint)(1);
      if (!or(((uint)_3987 > (uint)_1019), ((uint)_3988 > (uint)_1020))) {
        _3996 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3987, _3988, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _3998 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3989, _3988, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4000 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3987, _3990, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4002 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_3989, _3990, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4005 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_3987, _3988, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _4013 = max(0.0f, (_972 - _3996.x));
        _4015 = max(0.0f, (_972 - _4000.x));
        _4029 = saturate(exp2((_3996.x - _972) * 432808.5f));  // [sem: expr_sat]
        _4031 = saturate(exp2((_4000.x - _972) * 432808.5f));  // [sem: expr_sat]
        _4041 = ((saturate(exp2((_3998.x - _972) * 432808.5f)) - _4029) * _3983) + _4029;
        _4042 = ((max(0.0f, (_972 - _3998.x)) - _4013) * _3983) + _4013;
        _4071 = (int)(_827) << 2;
        _4073 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4071) + (int)(58)))];
        _4074 = _4073.x;
        _4075 = _4073.y;
        _4076 = _4073.z;
        _4078 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4071) + (int)(59)))];
        _4079 = _4078.x;
        _4080 = _4078.y;
        _4081 = _4078.z;
        _4083 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4071) + (int)(60)))];
        _4084 = _4083.x;
        _4085 = _4083.y;
        _4086 = _4083.z;
        _4088 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4071) + (int)(61)))];
        _4089 = _4088.x;
        _4090 = _4088.y;
        _4091 = _4088.z;
        _4093 = mad(_4079, _3978, (_4074 * _3977));
        _4095 = mad(_4084, _3996.x, _4093) + _4089;
        _4097 = mad(_4080, _3978, (_4075 * _3977));
        _4099 = mad(_4085, _3996.x, _4097) + _4090;
        _4101 = mad(_4081, _3978, (_4076 * _3977));
        _4103 = mad(_4086, _3996.x, _4101) + _4091;
        _4104 = -4.0f - _1006;
        _4122 = mad(_4084, _3998.x, _4093) + _4089;
        _4124 = mad(_4085, _3998.x, _4097) + _4090;
        _4126 = mad(_4086, _3998.x, _4101) + _4091;
        _4144 = mad(_4084, _4000.x, _4093) + _4089;
        _4146 = mad(_4085, _4000.x, _4097) + _4090;
        _4148 = mad(_4086, _4000.x, _4101) + _4091;
        _4166 = mad(_4084, _4002.x, _4093) + _4089;
        _4168 = mad(_4085, _4002.x, _4097) + _4090;
        _4170 = mad(_4086, _4002.x, _4101) + _4091;
        _4195 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3987, _3988, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_4095 + _4104), (_4104 - _4095)) * 0.25f), (max((_4099 + _4104), (_4104 - _4099)) * 0.25f)), (max((_4103 + _4104), (_4104 - _4103)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3989, _3988, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_4122 + _4104), (_4104 - _4122)) * 0.25f), (max((_4124 + _4104), (_4104 - _4124)) * 0.25f)), (max((_4126 + _4104), (_4104 - _4126)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3987, _3990, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_4144 + _4104), (_4104 - _4144)) * 0.25f), (max((_4146 + _4104), (_4104 - _4146)) * 0.25f)), (max((_4148 + _4104), (_4104 - _4148)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_3989, _3990, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_4166 + _4104), (_4104 - _4166)) * 0.25f), (max((_4168 + _4104), (_4104 - _4168)) * 0.25f)), (max((_4170 + _4104), (_4104 - _4170)) * 0.25f)))))) * ((_4041 + -1.0f) + (((_4031 - _4041) + ((saturate(exp2((_4002.x - _972) * 432808.5f)) - _4031) * _3983)) * _3984))) + 1.0f);
        _4196 = ((((_4015 - _4042) + ((max(0.0f, (_972 - _4002.x)) - _4015) * _3983)) * _3984) + _4042);
        _4197 = false;
        _4198 = (half)(_4005.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4199 = (half)(_4005.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4200 = (half)(_4005.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _4195 = 1.0f;
        _4196 = 0.0f;
        _4197 = true;
        _4198 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4199 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4200 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_4197) {
        _4209 = ((half)(_4198 + _3961));
        _4210 = ((half)(_4199 + _3962));
        _4211 = ((half)(_4200 + _3963));
        _4212 = (_4195 + _3964);
        _4213 = (_4196 + _3965);
        _4214 = (_3966 + 1.0f);
      } else {
        _4209 = _3961;
        _4210 = _3962;
        _4211 = _3963;
        _4212 = _3964;
        _4213 = _3965;
        _4214 = _3966;
      }
      _4225 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(134521903))) & 16777215)))) * _997) - _989) + _970;
      _4226 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-483771839))) & 16777215)))) * _999) - _990) + _971;
      _4229 = (_4225 * _967) + -0.5f;
      _4230 = (_4226 * _571) + -0.5f;
      _4231 = frac(_4229);
      _4232 = frac(_4230);
      _4235 = (int)(floor(_4229));
      _4236 = (int)(floor(_4230));
      _4237 = (uint)((uint)(_4235)) + (uint)(1);
      _4238 = (uint)((uint)(_4236)) + (uint)(1);
      if (!or(((uint)_4235 > (uint)_1019), ((uint)_4236 > (uint)_1020))) {
        _4244 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4235, _4236, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4246 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4237, _4236, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4248 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4235, _4238, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4250 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4237, _4238, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4253 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_4235, _4236, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _4261 = max(0.0f, (_972 - _4244.x));
        _4263 = max(0.0f, (_972 - _4248.x));
        _4277 = saturate(exp2((_4244.x - _972) * 432808.5f));  // [sem: expr_sat]
        _4279 = saturate(exp2((_4248.x - _972) * 432808.5f));  // [sem: expr_sat]
        _4289 = ((saturate(exp2((_4246.x - _972) * 432808.5f)) - _4277) * _4231) + _4277;
        _4290 = ((max(0.0f, (_972 - _4246.x)) - _4261) * _4231) + _4261;
        _4319 = (int)(_827) << 2;
        _4321 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4319) + (int)(58)))];
        _4322 = _4321.x;
        _4323 = _4321.y;
        _4324 = _4321.z;
        _4326 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4319) + (int)(59)))];
        _4327 = _4326.x;
        _4328 = _4326.y;
        _4329 = _4326.z;
        _4331 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4319) + (int)(60)))];
        _4332 = _4331.x;
        _4333 = _4331.y;
        _4334 = _4331.z;
        _4336 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4319) + (int)(61)))];
        _4337 = _4336.x;
        _4338 = _4336.y;
        _4339 = _4336.z;
        _4341 = mad(_4327, _4226, (_4322 * _4225));
        _4343 = mad(_4332, _4244.x, _4341) + _4337;
        _4345 = mad(_4328, _4226, (_4323 * _4225));
        _4347 = mad(_4333, _4244.x, _4345) + _4338;
        _4349 = mad(_4329, _4226, (_4324 * _4225));
        _4351 = mad(_4334, _4244.x, _4349) + _4339;
        _4352 = -4.0f - _1006;
        _4370 = mad(_4332, _4246.x, _4341) + _4337;
        _4372 = mad(_4333, _4246.x, _4345) + _4338;
        _4374 = mad(_4334, _4246.x, _4349) + _4339;
        _4392 = mad(_4332, _4248.x, _4341) + _4337;
        _4394 = mad(_4333, _4248.x, _4345) + _4338;
        _4396 = mad(_4334, _4248.x, _4349) + _4339;
        _4414 = mad(_4332, _4250.x, _4341) + _4337;
        _4416 = mad(_4333, _4250.x, _4345) + _4338;
        _4418 = mad(_4334, _4250.x, _4349) + _4339;
        _4443 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4235, _4236, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_4343 + _4352), (_4352 - _4343)) * 0.25f), (max((_4347 + _4352), (_4352 - _4347)) * 0.25f)), (max((_4351 + _4352), (_4352 - _4351)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4237, _4236, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_4370 + _4352), (_4352 - _4370)) * 0.25f), (max((_4372 + _4352), (_4352 - _4372)) * 0.25f)), (max((_4374 + _4352), (_4352 - _4374)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4235, _4238, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_4392 + _4352), (_4352 - _4392)) * 0.25f), (max((_4394 + _4352), (_4352 - _4394)) * 0.25f)), (max((_4396 + _4352), (_4352 - _4396)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4237, _4238, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_4414 + _4352), (_4352 - _4414)) * 0.25f), (max((_4416 + _4352), (_4352 - _4416)) * 0.25f)), (max((_4418 + _4352), (_4352 - _4418)) * 0.25f)))))) * ((_4289 + -1.0f) + (((_4279 - _4289) + ((saturate(exp2((_4250.x - _972) * 432808.5f)) - _4279) * _4231)) * _4232))) + 1.0f);
        _4444 = ((((_4263 - _4290) + ((max(0.0f, (_972 - _4250.x)) - _4263) * _4231)) * _4232) + _4290);
        _4445 = false;
        _4446 = (half)(_4253.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4447 = (half)(_4253.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4448 = (half)(_4253.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _4443 = 1.0f;
        _4444 = 0.0f;
        _4445 = true;
        _4446 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4447 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4448 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_4445) {
        _4457 = ((half)(_4446 + _4209));
        _4458 = ((half)(_4447 + _4210));
        _4459 = ((half)(_4448 + _4211));
        _4460 = (_4443 + _4212);
        _4461 = (_4444 + _4213);
        _4462 = (_4214 + 1.0f);
      } else {
        _4457 = _4209;
        _4458 = _4210;
        _4459 = _4211;
        _4460 = _4212;
        _4461 = _4213;
        _4462 = _4214;
      }
      _4473 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(-413252017))) & 16777215)))) * _997) - _989) + _970;
      _4474 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(2034977313))) & 16777215)))) * _999) - _990) + _971;
      _4477 = (_4473 * _967) + -0.5f;
      _4478 = (_4474 * _571) + -0.5f;
      _4479 = frac(_4477);
      _4480 = frac(_4478);
      _4483 = (int)(floor(_4477));
      _4484 = (int)(floor(_4478));
      _4485 = (uint)((uint)(_4483)) + (uint)(1);
      _4486 = (uint)((uint)(_4484)) + (uint)(1);
      if (!or(((uint)_4483 > (uint)_1019), ((uint)_4484 > (uint)_1020))) {
        _4492 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4483, _4484, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4494 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4485, _4484, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4496 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4483, _4486, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4498 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4485, _4486, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4501 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_4483, _4484, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _4509 = max(0.0f, (_972 - _4492.x));
        _4511 = max(0.0f, (_972 - _4496.x));
        _4525 = saturate(exp2((_4492.x - _972) * 432808.5f));  // [sem: expr_sat]
        _4527 = saturate(exp2((_4496.x - _972) * 432808.5f));  // [sem: expr_sat]
        _4537 = ((saturate(exp2((_4494.x - _972) * 432808.5f)) - _4525) * _4479) + _4525;
        _4538 = ((max(0.0f, (_972 - _4494.x)) - _4509) * _4479) + _4509;
        _4567 = (int)(_827) << 2;
        _4569 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4567) + (int)(58)))];
        _4570 = _4569.x;
        _4571 = _4569.y;
        _4572 = _4569.z;
        _4574 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4567) + (int)(59)))];
        _4575 = _4574.x;
        _4576 = _4574.y;
        _4577 = _4574.z;
        _4579 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4567) + (int)(60)))];
        _4580 = _4579.x;
        _4581 = _4579.y;
        _4582 = _4579.z;
        _4584 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4567) + (int)(61)))];
        _4585 = _4584.x;
        _4586 = _4584.y;
        _4587 = _4584.z;
        _4589 = mad(_4575, _4474, (_4570 * _4473));
        _4591 = mad(_4580, _4492.x, _4589) + _4585;
        _4593 = mad(_4576, _4474, (_4571 * _4473));
        _4595 = mad(_4581, _4492.x, _4593) + _4586;
        _4597 = mad(_4577, _4474, (_4572 * _4473));
        _4599 = mad(_4582, _4492.x, _4597) + _4587;
        _4600 = -4.0f - _1006;
        _4618 = mad(_4580, _4494.x, _4589) + _4585;
        _4620 = mad(_4581, _4494.x, _4593) + _4586;
        _4622 = mad(_4582, _4494.x, _4597) + _4587;
        _4640 = mad(_4580, _4496.x, _4589) + _4585;
        _4642 = mad(_4581, _4496.x, _4593) + _4586;
        _4644 = mad(_4582, _4496.x, _4597) + _4587;
        _4662 = mad(_4580, _4498.x, _4589) + _4585;
        _4664 = mad(_4581, _4498.x, _4593) + _4586;
        _4666 = mad(_4582, _4498.x, _4597) + _4587;
        _4691 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4483, _4484, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_4591 + _4600), (_4600 - _4591)) * 0.25f), (max((_4595 + _4600), (_4600 - _4595)) * 0.25f)), (max((_4599 + _4600), (_4600 - _4599)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4485, _4484, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_4618 + _4600), (_4600 - _4618)) * 0.25f), (max((_4620 + _4600), (_4600 - _4620)) * 0.25f)), (max((_4622 + _4600), (_4600 - _4622)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4483, _4486, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_4640 + _4600), (_4600 - _4640)) * 0.25f), (max((_4642 + _4600), (_4600 - _4642)) * 0.25f)), (max((_4644 + _4600), (_4600 - _4644)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4485, _4486, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_4662 + _4600), (_4600 - _4662)) * 0.25f), (max((_4664 + _4600), (_4600 - _4664)) * 0.25f)), (max((_4666 + _4600), (_4600 - _4666)) * 0.25f)))))) * ((_4537 + -1.0f) + (((_4527 - _4537) + ((saturate(exp2((_4498.x - _972) * 432808.5f)) - _4527) * _4479)) * _4480))) + 1.0f);
        _4692 = ((((_4511 - _4538) + ((max(0.0f, (_972 - _4498.x)) - _4511) * _4479)) * _4480) + _4538);
        _4693 = false;
        _4694 = (half)(_4501.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4695 = (half)(_4501.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4696 = (half)(_4501.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _4691 = 1.0f;
        _4692 = 0.0f;
        _4693 = true;
        _4694 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4695 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4696 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_4693) {
        _4705 = ((half)(_4694 + _4457));
        _4706 = ((half)(_4695 + _4458));
        _4707 = ((half)(_4696 + _4459));
        _4708 = (_4691 + _4460);
        _4709 = (_4692 + _4461);
        _4710 = (_4462 + 1.0f);
      } else {
        _4705 = _4457;
        _4706 = _4458;
        _4707 = _4459;
        _4708 = _4460;
        _4709 = _4461;
        _4710 = _4462;
      }
      _4721 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(192849007))) & 16777215)))) * _997) - _989) + _970;
      _4722 = ((((float)((uint)((uint)(((int)((uint)((uint)(_987)) * (uint)(1820286465))) & 16777215)))) * _999) - _990) + _971;
      _4725 = (_4721 * _967) + -0.5f;
      _4726 = (_4722 * _571) + -0.5f;
      _4727 = frac(_4725);
      _4728 = frac(_4726);
      _4731 = (int)(floor(_4725));
      _4732 = (int)(floor(_4726));
      _4733 = (uint)((uint)(_4731)) + (uint)(1);
      _4734 = (uint)((uint)(_4732)) + (uint)(1);
      if (!or(((uint)_4731 > (uint)_1019), ((uint)_4732 > (uint)_1020))) {
        _4740 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4731, _4732, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4742 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4733, _4732, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4744 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4731, _4734, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4746 = __3__36__0__0__g_dynamicShadowDepthArray.Load(int4(_4733, _4734, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowDepthArray_load]
        _4749 = __3__36__0__0__g_dynamicShadowColorArray.Load(int4(_4731, _4732, _827, 0));  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load]
        _4757 = max(0.0f, (_972 - _4740.x));
        _4759 = max(0.0f, (_972 - _4744.x));
        _4773 = saturate(exp2((_4740.x - _972) * 432808.5f));  // [sem: expr_sat]
        _4775 = saturate(exp2((_4744.x - _972) * 432808.5f));  // [sem: expr_sat]
        _4785 = ((saturate(exp2((_4742.x - _972) * 432808.5f)) - _4773) * _4727) + _4773;
        _4786 = ((max(0.0f, (_972 - _4742.x)) - _4757) * _4727) + _4757;
        _4815 = (int)(_827) << 2;
        _4817 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4815) + (int)(58)))];
        _4818 = _4817.x;
        _4819 = _4817.y;
        _4820 = _4817.z;
        _4822 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4815) + (int)(59)))];
        _4823 = _4822.x;
        _4824 = _4822.y;
        _4825 = _4822.z;
        _4827 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4815) + (int)(60)))];
        _4828 = _4827.x;
        _4829 = _4827.y;
        _4830 = _4827.z;
        _4832 = __3__35__0__0__ShadowConstantBuffer_raw[((int)((int)(_4815) + (int)(61)))];
        _4833 = _4832.x;
        _4834 = _4832.y;
        _4835 = _4832.z;
        _4837 = mad(_4823, _4722, (_4818 * _4721));
        _4839 = mad(_4828, _4740.x, _4837) + _4833;
        _4841 = mad(_4824, _4722, (_4819 * _4721));
        _4843 = mad(_4829, _4740.x, _4841) + _4834;
        _4845 = mad(_4825, _4722, (_4820 * _4721));
        _4847 = mad(_4830, _4740.x, _4845) + _4835;
        _4848 = -4.0f - _1006;
        _4866 = mad(_4828, _4742.x, _4837) + _4833;
        _4868 = mad(_4829, _4742.x, _4841) + _4834;
        _4870 = mad(_4830, _4742.x, _4845) + _4835;
        _4888 = mad(_4828, _4744.x, _4837) + _4833;
        _4890 = mad(_4829, _4744.x, _4841) + _4834;
        _4892 = mad(_4830, _4744.x, _4845) + _4835;
        _4910 = mad(_4828, _4746.x, _4837) + _4833;
        _4912 = mad(_4829, _4746.x, _4841) + _4834;
        _4914 = mad(_4830, _4746.x, _4845) + _4835;
        _4939 = ((max(max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4731, _4732, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_4839 + _4848), (_4848 - _4839)) * 0.25f), (max((_4843 + _4848), (_4848 - _4843)) * 0.25f)), (max((_4847 + _4848), (_4848 - _4847)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4733, _4732, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_4866 + _4848), (_4848 - _4866)) * 0.25f), (max((_4868 + _4848), (_4848 - _4868)) * 0.25f)), (max((_4870 + _4848), (_4848 - _4870)) * 0.25f))))), max(max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4731, _4734, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_4888 + _4848), (_4848 - _4888)) * 0.25f), (max((_4890 + _4848), (_4848 - _4890)) * 0.25f)), (max((_4892 + _4848), (_4848 - _4892)) * 0.25f)))), max(((float)((bool)(((((uint2)(__3__36__0__0__g_dynamicShadowStencilArray.Load(int4(_4733, _4734, _827, 0)))).x) & 1) != 0))), saturate(max(max((max((_4910 + _4848), (_4848 - _4910)) * 0.25f), (max((_4912 + _4848), (_4848 - _4912)) * 0.25f)), (max((_4914 + _4848), (_4848 - _4914)) * 0.25f)))))) * ((_4785 + -1.0f) + (((_4775 - _4785) + ((saturate(exp2((_4746.x - _972) * 432808.5f)) - _4775) * _4727)) * _4728))) + 1.0f);
        _4940 = ((((_4759 - _4786) + ((max(0.0f, (_972 - _4746.x)) - _4759) * _4727)) * _4728) + _4786);
        _4941 = false;
        _4942 = (half)(_4749.x);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4943 = (half)(_4749.y);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4944 = (half)(_4749.z);  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      } else {
        _4939 = 1.0f;
        _4940 = 0.0f;
        _4941 = true;
        _4942 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4943 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
        _4944 = 1.0h;  // [sem: _3__36__0__0__g_dynamicShadowColorArray_load_derived]
      }
      if (!_4941) {
        _4953 = ((half)(_4942 + _4705));
        _4954 = ((half)(_4943 + _4706));
        _4955 = ((half)(_4944 + _4707));
        _4956 = (_4939 + _4708);
        _4957 = (_4940 + _4709);
        _4958 = (_4710 + 1.0f);
      } else {
        _4953 = _4705;
        _4954 = _4706;
        _4955 = _4707;
        _4956 = _4708;
        _4957 = _4709;
        _4958 = _4710;
      }
      _4960 = 1.0f / max(_4958, 1.0f);
      _4970 = max((_4958 + 1.0f), 1.0f);
      _4974 = half(float(_4953 + _4942) / _4970);
      _4975 = half(float(_4954 + _4943) / _4970);
      _4976 = half(float(_4955 + _4944) / _4970);
      if (_827 == 1) {
        _4979 = float(_4974);
        _4980 = float(_4975);
        _4981 = float(_4976);
        _4982 = -0.0f - _712;
        _4996 = (half)(half((_4979 + _712) + (_4979 * _4982)));
        _4997 = (half)(half((_4980 + _712) + (_4980 * _4982)));
        _4998 = (half)(half((_4981 + _712) + (_4981 * _4982)));
      } else {
        _4996 = _4974;
        _4997 = _4975;
        _4998 = _4976;
      }
      _5124 = min(_554, min((_4960 * _4956), ((__3__36__0__0__g_raytracedShadow.Load(int3(_58, _59, 0))).x)));  // [sem: expr_sat]
      _5125 = (_4960 * _4957);  // [sem: expr_sat]
      _5126 = _4996;
      _5127 = _4997;
      _5128 = _4998;
    }
    _5129 = (_826 != 0);
    _5131 = min(_554, select(_5129, _5124, 1.0f));
    _5135 = select((_710 != 0), select(_5129, (_5125 * 400.0f), 4e+06f), 1.0f);
    _5147 = _shadowAOParams.x;
    _5150 = (_5131 - (_5147 * _5131)) + _5147;
    [branch]
    if (_5150 > 0.0f) {
      _5160 = _76 & 126;
      _5161 = (_5160 == 64);
      _5162 = (_80 == 66);
      _5163 = or(_5161, _5162);
      _5164 = select(_5163, 2.0f, 4.0f);
      _5167 = _sunDirection.y;
      bool __branch_chain_5159;
      if (_5167 > 0.0f) {
        __branch_chain_5159 = true;
      } else {
        _5171 = _moonDirection.y;
        if (_5167 > _5171) {
          __branch_chain_5159 = true;
        } else {
          __branch_chain_5159 = false;
        }
      }
      if (__branch_chain_5159) {
        _5174 = _sunDirection.x;
        _5175 = _sunDirection.z;
        _5180 = _5174;
        _5181 = _5167;
        _5182 = _5175;
      } else {
        _5177 = _moonDirection.x;
        _5178 = _moonDirection.z;
        _5180 = _5177;
        _5181 = _5171;
        _5182 = _5178;
      }
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Seeds the contact-shadow ray carriers with the unrotated sun/moon direction and the
      //              shaded world-space position. Doing it here, immediately after the dominant light is
      //              chosen, covers every path inside this shadow-evaluation gate, including ones that
      //              skip the later refinement. Paths that skip this gate entirely never run the micro
      //              detail helper (its call is gated on the same condition) and the carriers fall back
      //              to their zero initializers. This block only copies values and changes no native
      //              result.
      _rndxMicroDirX = _5180;
      _rndxMicroDirY = _5181;
      _rndxMicroDirZ = _5182;
      _rndxMicroWorldPosX = _152;
      _rndxMicroWorldPosY = _153;
      _rndxMicroWorldPosZ = _154;
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _5183 = _58 & 3;
      _5187 = _59 & 3;
      _5193 = (uint)((uint)((uint)(_167)) * (uint)(1551)) + (uint)((uint)((int)(((int)((int)((int)(_5187) << 1) | (int)(_5187)) << 1) & 10) | (int)(((int)((int)(_5183) << 1) | (int)(_5183)) & 5)));
      _5198 = (int)(((int)((uint)((uint)(_5193)) << 2)) & -858993460) | (int)(((uint)((uint)(_5193)) >> 2) & 858993459);
      _5203 = (int)(((int)((uint)((uint)(_5198)) << 1)) & 10) | (int)(((uint)((uint)(_5198)) >> 1) & 21);
      _5204 = (float)((uint)((uint)(_167)));
      _5215 = (frac(((_5204 * 92.0f) + _60) * 0.0078125f) * 128.0f) + -64.34062f;
      _5216 = (frac(((_5204 * 71.0f) + _61) * 0.0078125f) * 128.0f) + -72.46562f;
      _5221 = frac(dot(float3((_5215 * _5215), (_5216 * _5216), (_5216 * _5215)), float3(20.390625f, 60.703125f, 2.4281209f)));
      _5236 = _shadowAOParams.z;
      _5237 = frac((((float)((uint)((uint)(((int)((uint)(_5221 * 5.1540816e+07f))) & 65535)))) * 1.5258789e-05f) + (((float)((uint)((uint)(_5203)))) * 0.03125f)) * 6.2831855f;
      _5241 = (((1.0f - _5236) * 2.3283064e-10f) * ((float)((uint)((uint)(reversebits(_5203) ^ ((int)((uint)(_5221 * 2.8747837e+08f)))))))) + _5236;
      _5244 = sqrt(1.0f - (_5241 * _5241));
      _5247 = cos(_5237) * _5244;
      _5248 = sin(_5237) * _5244;
      _5250 = select((_5182 >= 0.0f), 1.0f, -1.0f);
      _5253 = -0.0f - (1.0f / (_5250 + _5182));
      _5254 = _5181 * _5253;
      _5255 = _5254 * _5180;
      _5256 = _5250 * _5180;
      _5265 = mad(_5241, _5180, mad(_5248, _5255, ((((_5256 * _5180) * _5253) + 1.0f) * _5247)));
      _5269 = mad(_5241, _5181, mad(_5248, (_5250 + (_5254 * _5181)), ((_5247 * _5250) * _5255)));
      _5273 = mad(_5241, _5182, mad(_5248, (-0.0f - _5181), (-0.0f - (_5256 * _5247))));
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla contact-shadow ray direction is the sun/moon direction rotated onto a
      //              randomly sampled cone that changes every frame, which the shadow denoiser is expected
      //              to resolve. Contact Micro Shadows adds extra sub-pixel occlusion on top of this march,
      //              and the per-frame cone wobble makes that added detail crawl and shimmer between frames.
      //              While any Contact Micro Shadows quality level is active this substitutes the unrotated
      //              light direction so the added detail is temporally stable; with the feature Off the
      //              vanilla jittered direction is left untouched.
      if (CONTACT_SHADOW_STABLE_DIRECTION == 1.f) {
        _5265 = _5180;
        _5269 = _5181;
        _5273 = _5182;
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _5274 = select(_5161, 10, 8);
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      // Description: The game's sample count is also its unit for the ray's shortest length (a step is never under
      //              one pixel), the first sample's distance and the hit fade. With the raised count those units
      //              shrank: rays shorter than the count were stretched to it and every pixel's first sample sat
      //              on its neighbouring texel, a one-pixel depth test that the per-frame jitter flips on stone
      //              relief. The raised count now only adds samples between the game's own, at most one per
      //              pixel of ray, and the start and fade stay in the game's steps. Off with Displaced Surface
      //              Flicker Fix off; with the tuning off the count is the game's and nothing changes.
      int _rndxMarchNativeCount = _5274;
      float _rndxMarchUnit = 1.0f;
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: The vanilla screen-space contact-shadow ray takes only 8 or 10 march steps depending
      //              on the material class, which undersamples thin and small occluders and leaves gaps in
      //              the contact darkening. While a Contact Micro Shadows quality level is active this
      //              raises the step count toward the quality-dependent ray-traced-lane target; at the Off
      //              value the tuning weight is 0 and the vanilla step count is used unchanged.
      if (CONTACT_SHADOW_DETAIL_PATH == 1.f) {
        _5274 = (int)(lerp(float(_5274), CONTACT_SHADOW_RT_MARCH_SAMPLES, CONTACT_SHADOW_RT_TUNING) + 0.5f);
      }
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      // RenoDX: >>> [Patch: FarContactMarchLab]
      // Description: The game's long contact march takes 8 or 10 samples over a reach of 3% of the
      //              view depth, about 50 pixels at any distance, so a caster a few pixels wide is stepped over
      //              in most frames. Inside the ray traced range that costs little: the trace and the per-frame
      //              shadow maps hold what the march misses. Past it (128 units) the march is the only layer
      //              that sees people, animals and carts. From half that range outward the sample count rises
      //              to the count the previous tuning used everywhere; the near field stays the game's own.
      float _labFarMarch = (MICRO_SHADOW_LAB_MARCH >= 2.f) ? smoothstep(64.0f, 128.0f, 1.0f / _156) : 0.0f;
      if (_labFarMarch > 0.0f) {
        _5274 = (int)(lerp(float(_5274), max(float(_5274), MICRO_SHADOW_LAB_MARCH_SAMPLES), _labFarMarch) + 0.5f);
      }
      // RenoDX: <<< [Patch: FarContactMarchLab]
      if (!_170) {
        _5280 = min(0.5f, ((_115 * 0.0025f) + 0.25f));
      } else {
        _5280 = 1.0f;
      }
      // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
      // Description: Sets how far along the light direction the contact shadow is allowed to march.
      //              Vanilla caps this path at a 0.01 world-space reach, which is too short to pick up
      //              contact occlusion from anything larger than immediate sub-pixel detail. The lerp
      //              extends the reach toward the quality-dependent ray-traced-lane target; at the Off
      //              value the tuning weight is 0 and the lerp returns the vanilla 0.01 exactly.
      _5286 = ((abs(_5181) * (select(_5163, 12.0f, 2.0f) - _5164)) + _5164) * select(_170, lerp(0.01f, CONTACT_SHADOW_RT_REACH_TARGET, CONTACT_SHADOW_RT_TUNING), 0.1f);
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      if (!_170) {
        _5296 = max((_115 * select(or((_80 == 40), ((uint)((int)(_80) + (int)(-11)) < (uint)9)), 0.008f, 0.03f)), _5286);
      } else {
        _5296 = _5286;
      }
      // RenoDX: >>> [Patch: FarContactMarchLab]
      // Description: How far along the light a caster lies is its height over the receiver divided
      //              by the sine of the light's elevation; the game's reach knows only the view depth. With a
      //              low sun it ends at a figure's feet. Over the same distance band the reach grows to what a
      //              rider needs, and the sample count with it so the step, and with it the depth window, stay
      //              as they were. Receivers that are figures keep the game's short reach.
      if (MICRO_SHADOW_LAB_MARCH >= 3.f && _labFarMarch > 0.0f && !_170) {
        float _labNativeReach = _5296;
        float _labSunReach = MICRO_SHADOW_LAB_CASTER_HEIGHT / max(abs(_5181), 0.12f);
        _5296 = lerp(_labNativeReach, max(_labNativeReach, _labSunReach), _labFarMarch);
        _5274 = min((int)(float(_5274) * _5296 / max(_labNativeReach, 1e-4f) + 0.5f), 48);
      }
      // RenoDX: <<< [Patch: FarContactMarchLab]
      _5308 = _terrainNormalParams.z;
      _5309 = (_5308 > 0.0f);
      if (_5309) {
        _5313 = (float)((uint)((uint)(((int)((uint)((uint)(_167)) * (uint)(73))) & 255)));
        _5339 = frac(frac(dot(float2(((_5313 * 32.665f) + _60), ((_5313 * 11.815f) + _61)), float2(0.06711056f, 0.00583715f))) * 52.982918f);
      } else {
        if (_965) {
          _5333 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_963)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_963)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_963)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_955))));
        } else {
          _5333 = _955;
        }
        _5339 = (((float)((uint)((uint)(((int)((uint)((uint)(_5333)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f);
      }
      if (and((_80 == 15), (!or(_5162, and((_80 != 15), ((uint)((int)(_80) + (int)(-12)) < (uint)7)))))) {
        // RenoDX: >>> [Patch: ContactMicroShadowsFamily] [Version: 1.16.00]
        // Description: The contact ray's first sample is offset by a per-pixel random value scaled by this
        //              factor, so neighbouring pixels start at different distances and the march dithers
        //              instead of banding. On this depth-faded material branch vanilla scales the random by
        //              up to 10 units, which pushes the first sample past small nearby occluders and loses
        //              their contact darkening entirely. The lerp pulls the start scale toward the
        //              quality-dependent ray-traced-lane target; at the Off value the tuning weight is 0 and
        //              the vanilla scale is returned exactly.
        _5351 = ((lerp((10.0f - (saturate(_115 * 0.001f) * 9.0f)), CONTACT_SHADOW_RT_START_TARGET, CONTACT_SHADOW_RT_TUNING)) * _5339);
        // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      } else {
        _5351 = _5339;
      }
      if (!_5309) {
        _5355 = saturate(_115 * 0.0625f) * 0.05f;
        _5360 = (_5355 * _103);
        _5361 = (_5355 * _104);
        _5362 = (_5355 * _105);
      } else {
        _5360 = 0.0f;
        _5361 = 0.0f;
        _5362 = 0.0f;
      }
      _5363 = _5360 + _152;
      _5364 = _5361 + _153;
      _5365 = _5362 + _154;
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
      _rndxMicroDirX = _5265;
      _rndxMicroDirY = _5269;
      _rndxMicroDirZ = _5273;
      // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
      _5367 = _viewRelative[2].x;
      _5369 = _viewRelative[2].y;
      _5371 = _viewRelative[2].z;
      _5373 = _viewRelative[2].w;
      _5377 = mad(_5371, _5365, mad(_5369, _5364, (_5367 * _5363))) + _5373;
      _5380 = mad(_5371, _5273, mad(_5369, _5269, (_5367 * _5265)));
      _5386 = select((((_5380 * _5296) + _5377) < _113), ((_113 - _5377) / _5380), _5296);
      _5388 = _viewProjRelative[0].x;
      _5389 = _viewProjRelative[1].x;
      _5390 = _viewProjRelative[2].x;
      _5391 = _viewProjRelative[3].x;
      _5393 = _viewProjRelative[0].y;
      _5394 = _viewProjRelative[1].y;
      _5395 = _viewProjRelative[2].y;
      _5396 = _viewProjRelative[3].y;
      _5398 = _viewProjRelative[0].z;
      _5399 = _viewProjRelative[1].z;
      _5400 = _viewProjRelative[2].z;
      _5401 = _viewProjRelative[3].z;
      _5403 = _viewProjRelative[0].w;
      _5404 = _viewProjRelative[1].w;
      _5405 = _viewProjRelative[2].w;
      _5406 = _viewProjRelative[3].w;
      _5418 = mad(_5400, _5365, mad(_5395, _5364, (_5390 * _5363))) + _5405;
      _5422 = mad(_5401, _5365, mad(_5396, _5364, (_5391 * _5363))) + _5406;
      _5426 = (_5386 * _5265) + _5363;
      _5427 = (_5386 * _5269) + _5364;
      _5428 = (_5386 * _5273) + _5365;
      _5444 = mad(_5401, _5428, mad(_5396, _5427, (_5391 * _5426))) + _5406;
      _5445 = (mad(_5398, _5365, mad(_5393, _5364, (_5388 * _5363))) + _5403) / _5422;
      _5446 = (mad(_5399, _5365, mad(_5394, _5364, (_5389 * _5363))) + _5404) / _5422;
      _5447 = _5418 / _5422;
      _5451 = ((mad(_5398, _5428, mad(_5393, _5427, (_5388 * _5426))) + _5403) / _5444) - _5445;
      _5452 = ((mad(_5399, _5428, mad(_5394, _5427, (_5389 * _5426))) + _5404) / _5444) - _5446;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      if (DISPLACED_DEPTH_FLICKER_FIX != 0.f && _5274 > _rndxMarchNativeCount) {
        float _rndxRayPx = max(((_828 * 0.5f) * abs(_5451)), ((_829 * 0.5f) * abs(_5452)));
        _5274 = (int)clamp(floor(_rndxRayPx), float(_rndxMarchNativeCount), float(_5274));
        _rndxMarchUnit = float(_rndxMarchNativeCount) / float(_5274);
      }
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _5455 = 1.0f / ((float)((uint)((uint)(_5274))));
      _5466 = max(_5455, (1.0f / min(1.0f, (max(((_828 * 0.5f) * abs(_5451)), ((_829 * 0.5f) * abs(_5452))) * _5455))));
      _5467 = _5466 * (((mad(_5400, _5428, mad(_5395, _5427, (_5390 * _5426))) + _5405) / _5444) - _5447);
      _5473 = _proj[2].z;
      _5474 = _proj[3].z;
      _5486 = ((_5280 * 0.5f) * max(abs(_5467), (_5447 - ((mad(_5473, _115, 0.0f) + _5418) / (mad(_5474, _115, 0.0f) + _5422))))) * max(0.0625f, _5455);
      _5487 = _5466 * _5455;
      _5489 = (_5451 * 0.5f) * _5487;
      _5491 = (_5452 * -0.5f) * _5487;
      _5492 = _5467 * _5455;
      // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
      _5499 = max(_5351 / _rndxMarchUnit, (1.0f / max((abs(_5489) * _828), (abs(_5491) * _829))));
      // RenoDX: <<< [Patch: ContactMarchNativeUnits]
      _5506 = 0.5f / _828;
      _5508 = (((_5445 * 0.5f) + 0.5f) + (_5499 * _5489));
      _5509 = ((0.5f - (_5446 * 0.5f)) + (_5499 * _5491));
      _5510 = ((_5499 * _5492) + _5447);
      _5511 = _5351;
      // [sem: expr_sat]
      _5512 = saturate(((_115 * 0.01f) * (1.0f - saturate(dot(float3(_103, _104, _105), float3((-0.0f - (_152 * _156)), (-0.0f - (_153 * _156)), (-0.0f - (_154 * _156))))))) + 0.01f);
      _5513 = 0;
      _5514 = 0;
      _5515 = 0.0f;
      _5516 = 0.0f;
      // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
      // Description: Builds camera- and light-facing receiver tangent-plane slopes once for the far contact
      // march. The plane is anchored to the receiver's stored device depth, making receiver identity exact
      // while leaving cross-class and degenerate-plane samples on the native path.
      // This body reconstructs position as M . v (row dots), so the plane is transformed with the
      // transpose - column dots. Verify this against the native position reconstruction after any
      // decompiler change; the two conventions are silent mirror images of each other.
      float _rndxSiPlaneW = -mad(_105, _154, mad(_104, _153, (_103 * _152)));
      float _rndxSiPlaneA = mad(_rndxSiPlaneW, (_invViewProjRelative[3].x), mad(_105, (_invViewProjRelative[2].x), mad(_104, (_invViewProjRelative[1].x), (_103 * (_invViewProjRelative[0].x)))));
      float _rndxSiPlaneB = mad(_rndxSiPlaneW, (_invViewProjRelative[3].y), mad(_105, (_invViewProjRelative[2].y), mad(_104, (_invViewProjRelative[1].y), (_103 * (_invViewProjRelative[0].y)))));
      float _rndxSiPlaneC = mad(_rndxSiPlaneW, (_invViewProjRelative[3].z), mad(_105, (_invViewProjRelative[2].z), mad(_104, (_invViewProjRelative[1].z), (_103 * (_invViewProjRelative[0].z)))));
      bool _rndxSiReceiverVulnerable = (((uint)(_80 - 1) < 3u) || (_80 == 15) || (_80 == 97));
      // 2.04.00 port: the game folded the near (< 8 m) and far contact marches into one loop. This
      // guard and the connected-patch envelope below only ever ran in the far march, so the old
      // branch condition is carried here explicitly to keep their coverage unchanged (depth >= 8 m).
      bool _rndxFarMarch = !(_115 < 8.0f);
      float _rndxSiNdotL = mad(_105, _5273, mad(_104, _5269, (_103 * _5265)));
      bool _rndxSiPlaneValid = _rndxSiReceiverVulnerable && _rndxFarMarch && (_rndxSiNdotL > 0.0f) && (_rndxSiPlaneW > 0.0f) && (abs(_rndxSiPlaneC) >= 1.1754943508222875e-38f);
      float _rndxSiInvC = select(_rndxSiPlaneValid, rcp(_rndxSiPlaneC), 0.0f);
      float _rndxSiQx = -_rndxSiPlaneA * _rndxSiInvC;
      float _rndxSiQy = -_rndxSiPlaneB * _rndxSiInvC;
      float _rndxSiPlaneSide = select((_rndxSiPlaneC >= 0.0f), 1.0f, -1.0f);
      // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
      int __loop_exit_5507 = -1;
      while(true) {
        // [sem: _3__36__0__0__g_depthStencil_load]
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
        int2 _rndxSiSampleTexel = int2(((int)(SHADOW_CONTACT_SAMPLE_X(_5508, _5506) * _bufferSizeAndInvSize.x)), ((int)(_5509 * _bufferSizeAndInvSize.y)));
        // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
        _5525 = __3__36__0__0__g_depthStencil.Load(int3(_rndxSiSampleTexel, 0));
        // RenoDX: <<< [Patch: ShadowEdgeNoiseFix]
        _5527 = (uint)((uint)(_5525.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _5530 = ((float)((uint)((uint)(_5525.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
        _5531 = _5527 & 127;
        _5532 = (_5513 == 0);
        _5533 = select(_5532, 1.0f, _5512);
        _5535 = _nearFarProj.x;
        _5537 = _5535 / max(1e-07f, _5530);
        _5540 = _5537 - (_5535 / max(1e-07f, _5510));
        _5544 = (abs((_5510 + _5486) - _5530) < _5486);
        _5545 = (int)(uint)(_5544);
        if (_5544) {
          bool __defer_5546_5582 = false;
          if (or((_5531 == 7), or((_5531 == 52), or(((_5527 & 126) == 66), or(((uint)((int)(_5531) + (int)(-5)) < (uint)2), or((_5531 == 107), or((_5531 == 26), or(((uint)((int)(_5531) + (int)(-27)) < (uint)2), or((_5531 == 106), or(((_5527 & 125) == 105), or((_5531 == 18), or((_5531 == 40), ((uint)((int)(_5531) + (int)(-19)) < (uint)2))))))))))))) {
            _5583 = true;
            __defer_5546_5582 = true;
          } else {
            if (and((_5531 != 67), ((uint)((int)(_5531) + (int)(-51)) < (uint)17))) {
              _5583 = (_5537 < 32.0f);
              __defer_5546_5582 = true;
            } else {
              _5590 = _5545;
            }
          }
          if (__defer_5546_5582) {
            _5590 = ((int)(uint)((int)(and((_5540 < 0.0f), (_5540 > select(_5583, -0.08f, -1.0f))))));
          }
        } else {
          _5590 = _5545;
        }
        // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
        // Description: Only a natively accepted sample can be reclassified as a self-intersection miss.
        bool _rndxSiReject = false;
        // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
        if (!(_5590 == 0)) {
          if ((uint)_5531 > (uint)11) {
            if (!((uint)_5531 < (uint)16)) {
              if (!(_5531 == 17)) {
                if (!(_5531 == 16)) {
                  if (!or((_5531 == 18), or((_5531 == 107), ((uint)((int)(_5531) + (int)(-19)) < (uint)2)))) {
                    if (!(_5531 == 66)) {
                      if (!(_5531 == 40)) {
                        _5615 = 0.0f;
                      } else {
                        _5615 = 0.15f;
                      }
                    } else {
                      _5615 = 0.1f;
                    }
                  } else {
                    _5615 = 0.15f;
                  }
                } else {
                  _5615 = 0.1f;
                }
              } else {
                _5615 = 0.7f;
              }
            } else {
              _5615 = 0.9f;
            }
          } else {
            if (!(_5531 == 11)) {
              _5615 = 0.0f;
            } else {
              _5615 = 0.1f;
            }
          }
          _5617 = saturate(_5537 * 0.015625f);  // [sem: expr_sat]
          _5620 = (1.0f - _5617) + (_5617 * _5615);
          // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
          // Description: Reclassifies only strict same-class samples that are not provably in front of the
          // anchored receiver plane. The finite envelope is fixed by the D24 depth and 10-bit normal
          // representation; a rejected sample takes the native miss state and preserves the previous owner.
          if (_rndxSiPlaneValid && (_5531 == _80)) {
            float _rndxSiNdcX = mad(2.0f, (float(_rndxSiSampleTexel.x) + 0.5f) * _bufferSizeAndInvSize.z, -1.0f);
            float _rndxSiNdcY = mad(-2.0f, (float(_rndxSiSampleTexel.y) + 0.5f) * _bufferSizeAndInvSize.w, 1.0f);
            float _rndxSiPlaneZ = mad(_rndxSiQy, (_rndxSiNdcY - _72), mad(_rndxSiQx, (_rndxSiNdcX - _69), _114));
            float _rndxSiEps = 1.7881395564245394e-07f + (0.001956947147846222f * abs(_rndxSiPlaneZ - _114));
            float _rndxSiFront = _rndxSiPlaneSide * (_5530 - _rndxSiPlaneZ);
            _rndxSiReject = (SHADOW_BAND_FIX != 0.f) && isfinite(_rndxSiPlaneZ) && (_rndxSiPlaneZ >= 0.0f) && (_rndxSiPlaneZ <= 1.0f) && (_rndxSiFront <= _rndxSiEps);
          }
          // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
          // RenoDX: >>> [Patch: BandFixSoftStart] [Version: 2.05.01]
          // Description: The guard above acts from 8 m of view depth on, the range the band fix was
          //              written for. So that it does not come in as a step there, it stays off up
          //              to 16 m: the banding it removes grows with distance and is negligible
          //              that close.
          if (((_115 - 8.0f) * 0.125f) < 1.0f) {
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
            bool _rndxCpeListA = ((uint)((int)(_5531) + (int)(-19)) < (uint)2) || ((_5531 == 18) || (((_5527 & 125) == 105) || ((_5531 == 106) || (((uint)((int)(_5531) + (int)(-27)) < (uint)2) || ((_5531 == 26) || ((_5531 == 107) || (((uint)((int)(_5531) + (int)(-5)) < (uint)2) || (((_5527 & 126) == 66) || ((_5531 == 7) || (_5531 == 52))))))))));
            bool _rndxCpeTerrain = (_5531 != 67) && ((uint)((int)(_5531) + (int)(-51)) < (uint)17);
            // The connected relief model is not valid for layered, alpha-tested foliage. Class 15 is
            // both in the measured vulnerable set and in the project's foliage family, so distant leaf
            // cards can form a short depth-continuous run and be mistaken for receiver relief. Keep
            // foliage on the earlier receiver-plane path instead of attenuating real leaf-on-leaf shadow.
            bool _rndxCpeFoliage = (_80 == 15);
            if ((_rndxSiReceiverVulnerable && _rndxFarMarch) && ((!_rndxCpeFoliage) && ((_5531 == _80) && ((!_rndxCpeListA) && (!_rndxCpeTerrain))))) {
              if (!_rndxCpeReady) {
                _rndxCpeReady = true;
                float2 _rndxCpeDirPx = float2((_5489) * _bufferSizeAndInvSize.x, (_5491) * _bufferSizeAndInvSize.y);
                float _rndxCpeLen = max(abs(_rndxCpeDirPx.x), abs(_rndxCpeDirPx.y));
                float2 _rndxCpeStep = select((_rndxCpeLen > 9.999999974752427e-07f), (_rndxCpeDirPx / _rndxCpeLen), float2(1.0f, 0.0f));
                float _rndxCpeC0 = (float)((uint)(_74.x & 16777215));
                int _rndxCpeW = ((int)(_bufferSizeAndInvSize.x)) - 1;
                int _rndxCpeH = ((int)(_bufferSizeAndInvSize.y)) - 1;
                float _rndxCpePlaneStep = (mad(((_rndxSiQy * -2.0f) * _bufferSizeAndInvSize.w), _rndxCpeStep.y, (((_rndxSiQx * 2.0f) * _bufferSizeAndInvSize.z) * _rndxCpeStep.x))) * 16777216.0f;
                float _rndxCpePlaneMag = select((_rndxSiPlaneValid && isfinite(_rndxCpePlaneStep)), abs(_rndxCpePlaneStep), 0.0f);
                float _rndxCpeCm2 = _rndxCpeC0;
                float _rndxCpeCp2 = _rndxCpeC0;
                bool _rndxCpeVm2 = false;
                bool _rndxCpeVp2 = false;
                {
                  int _rndxCpeRx = ((int)(_58)) - ((int)(round(_rndxCpeStep.x * 2.0f)));
                  int _rndxCpeRy = ((int)(_59)) - ((int)(round(_rndxCpeStep.y * 2.0f)));
                  bool _rndxCpeOn = ((_rndxCpeRx >= 0) && ((_rndxCpeRx <= _rndxCpeW) && ((_rndxCpeRy >= 0) && (_rndxCpeRy <= _rndxCpeH))));
                  uint _rndxCpeWd = __3__36__0__0__g_depthStencil.Load(int3(min(max(_rndxCpeRx, 0), _rndxCpeW), min(max(_rndxCpeRy, 0), _rndxCpeH), 0)).x;
                  if ((_rndxCpeOn) && ((((int)((_rndxCpeWd >> 24) & 127)) == _80))) {
                    _rndxCpeCm2 = (float)((uint)(_rndxCpeWd & 16777215));
                    _rndxCpeVm2 = true;
                  }
                }
                {
                  int _rndxCpeRx = ((int)(_58)) + ((int)(round(_rndxCpeStep.x * 2.0f)));
                  int _rndxCpeRy = ((int)(_59)) + ((int)(round(_rndxCpeStep.y * 2.0f)));
                  bool _rndxCpeOn = ((_rndxCpeRx >= 0) && ((_rndxCpeRx <= _rndxCpeW) && ((_rndxCpeRy >= 0) && (_rndxCpeRy <= _rndxCpeH))));
                  uint _rndxCpeWd = __3__36__0__0__g_depthStencil.Load(int3(min(max(_rndxCpeRx, 0), _rndxCpeW), min(max(_rndxCpeRy, 0), _rndxCpeH), 0)).x;
                  if ((_rndxCpeOn) && ((((int)((_rndxCpeWd >> 24) & 127)) == _80))) {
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
                  int _rndxCpeRx = ((int)(_58)) + ((int)(round(_rndxCpeStep.x * 1.0f)));
                  int _rndxCpeRy = ((int)(_59)) + ((int)(round(_rndxCpeStep.y * 1.0f)));
                  bool _rndxCpeOn = ((_rndxCpeRx >= 0) && ((_rndxCpeRx <= _rndxCpeW) && ((_rndxCpeRy >= 0) && (_rndxCpeRy <= _rndxCpeH))));
                  uint _rndxCpeWd = __3__36__0__0__g_depthStencil.Load(int3(min(max(_rndxCpeRx, 0), _rndxCpeW), min(max(_rndxCpeRy, 0), _rndxCpeH), 0)).x;
                  float _rndxCpeC = (float)((uint)(_rndxCpeWd & 16777215));
                  if ((_rndxCpeOn) && ((((int)((_rndxCpeWd >> 24) & 127)) == _80) && (abs(_rndxCpeC - _rndxCpePrev) <= _rndxCpeB))) {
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
                  int _rndxCpeRx = ((int)(_58)) + ((int)(round(_rndxCpeStep.x * _rndxCpeD)));
                  int _rndxCpeRy = ((int)(_59)) + ((int)(round(_rndxCpeStep.y * _rndxCpeD)));
                  bool _rndxCpeOn = ((_rndxCpeRx >= 0) && ((_rndxCpeRx <= _rndxCpeW) && ((_rndxCpeRy >= 0) && (_rndxCpeRy <= _rndxCpeH))));
                  uint _rndxCpeWd = __3__36__0__0__g_depthStencil.Load(int3(min(max(_rndxCpeRx, 0), _rndxCpeW), min(max(_rndxCpeRy, 0), _rndxCpeH), 0)).x;
                  float _rndxCpeC = (float)((uint)(_rndxCpeWd & 16777215));
                  if ((_rndxCpeOn) && ((((int)((_rndxCpeWd >> 24) & 127)) == _80) && (abs(_rndxCpeC - _rndxCpePrev) <= _rndxCpeB))) {
                    _rndxCpeE = max(_rndxCpeE, (_rndxCpeC - (_rndxCpeC0 + (_rndxCpeSfit * _rndxCpeD))));
                    _rndxCpePrev = _rndxCpeC;
                  } else {
                    _rndxCpeRun = false;
                  }
                }
              }
              if (_rndxCpeEst) {
                float _rndxCpeCodeLin = ((_5537) * (_5537)) / (_nearFarProj.x * 16777216.0f);
                float _rndxCpeSepCodes = abs(_5540) / max(_rndxCpeCodeLin, 9.999999960041972e-13f);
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
          _rndxCpeFactor = lerp(1.0f, _rndxCpeFactor, saturate((_115 - 8.0f) * 0.125f));
          // RenoDX: <<< [Patch: BandFixSoftStart]
          if (_rndxCpeFactor <= 0.0f) {
            _rndxSiReject = true;
          }
          // RenoDX: <<< [Patch: ConnectedPatchEnvelope]
          // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
          // Description: A suppressed sample keeps the previous owner class instead of claiming ownership.
          _5635 = select(_rndxSiReject, _5514, _5531);
          // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
          // [sem: expr_sat]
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
          if (MICRO_SHADOW_FLICKER_FIX != 0.f && !_5532) {
            float _rndxJitterPx = (length(_temporalAAJitter.xy - _temporalAAJitter.zw) > 0.0f) ? 1.0f : 0.0f;
            float _rndxStepPx = max(length(float2((_5512 * _5489) * _bufferSizeAndInvSize.x, (_5512 * _5491) * _bufferSizeAndInvSize.y)), 1.0f);
            float _rndxGradPerPx = abs(_5530 - _5515) / _rndxStepPx;
            float _rndxBand = _rndxGradPerPx * _rndxJitterPx;
            float _rndxMargin = _5486 - abs((_5510 + _5486) - _5530);
            _rndxEvidenceW = (_rndxBand > 0.0f) ? saturate(_rndxMargin / _rndxBand) : 1.0f;
          }
          // RenoDX: >>> [Patch: ConnectedPatchEnvelope] [Version: 1.16.00]
          // Description: Scales this accepted sample's occlusion by the connected-patch envelope factor.
          // Every native factor already in the product is carried through unchanged and the envelope
          // factor is appended, never substituted. A suppressed sample carries the prior accumulation.
          if (!_rndxSiReject) {
            float _microFarAccum = (saturate(1.0f - ((_5620 * _5620) * _5615)) * (1.0f - _5516)) * saturate((-0.0f - _5540) / (_5511 * 0.0046548597f)) * _rndxCpeFactor * _rndxEvidenceW;
            _5636 = saturate((_microFarAccum * lerp(1.0f, CONTACT_SHADOW_RT_ACCUM_STRENGTH, CONTACT_SHADOW_RT_TUNING)) + _5516);
          } else {
            _5636 = _5516;
          }
          // RenoDX: <<< [Patch: ConnectedPatchEnvelope]
          // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
        } else {
          _5635 = _5514;
          _5636 = _5516;  // [sem: expr_sat]
        }
        // RenoDX: >>> [Patch: ContactSelfIntersectionGuard] [Version: 1.16.00]
        // Description: Prevents a suppressed sample from terminalizing on carried accumulation.
        // Native-rejected, cross-class and genuine samples keep the original exit test.
        if ((!_rndxSiReject) && ((_5531 != 0) && (_5636 > 0.95f))) {
        // RenoDX: <<< [Patch: ContactSelfIntersectionGuard]
          __loop_exit_5507 = 0;
          break;
        } else {
          if ((uint)_5513 < (uint)((int)(_5274) + (int)(-1))) {
            _5660 = ((_5533 * _5489) + _5508);
            _5661 = ((_5533 * _5491) + _5509);
            _5662 = ((_5533 * _5492) + _5510);
            // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
            _5663 = ((_5533 * _rndxMarchUnit) + _5511);
            // RenoDX: <<< [Patch: ContactMarchNativeUnits]
            _5664 = _5530;
          } else {
            _5660 = _5508;
            _5661 = _5509;
            _5662 = _5510;
            _5663 = _5511;
            _5664 = _5515;
          }
          _5665 = (int)(_5513) + (int)(1);
          if ((uint)_5665 < (uint)_5274) {
            _5508 = _5660;
            _5509 = _5661;
            _5510 = _5662;
            _5511 = _5663;
            _5512 = _5533;  // [sem: expr_sat]
            _5513 = _5665;
            _5514 = _5635;
            _5515 = _5664;
            _5516 = _5636;
            continue;
          } else {
            _5677 = 0.0f;
            _5678 = 0.0f;
            _5679 = -1.0f;
            _5680 = 0.0f;
            _5681 = _5635;
          }
        }
        __loop_exit_5507 = 1;
        break;
        break;
      }
      if (__loop_exit_5507 == 0) {
        if (!_5532) {
          // RenoDX: >>> [Patch: ContactMarchNativeUnits] [Version: 2.06.00]
          _5668 = (saturate((_5515 - _5530) / (_5515 - _5510)) - min(_5511 / _rndxMarchUnit, _5533));
          // RenoDX: <<< [Patch: ContactMarchNativeUnits]
        } else {
          _5668 = 0.0f;
        }
        _5677 = ((_5668 * _5489) + _5508);
        _5678 = ((_5668 * _5491) + _5509);
        _5679 = ((_5668 * _5492) + _5510);
        _5680 = _5530;
        _5681 = _5531;
      }
      _5685 = (_5636 > 0.0f);
      bool __defer_5676_5696 = false;
      if (_5679 > 0.0f) {
        if (or(_5685, and(and((_5677 >= 0.0f), (_5677 <= 1.0f)), and((_5678 >= 0.0f), (_5678 <= 1.0f))))) {
          __defer_5676_5696 = true;
        } else {
          _5844 = 0.0f;
        }
      } else {
        if (_5685) {
          __defer_5676_5696 = true;
        } else {
          _5844 = 0.0f;
        }
      }
      if (__defer_5676_5696) {
        _5699 = (_5677 * 2.0f) + -1.0f;
        _5700 = 1.0f - (_5678 * 2.0f);
        _5716 = mad(_130, _5679, mad(_125, _5700, (_5699 * _120))) + _135;
        if (!(_5681 == 19)) {
          if (_5681 == 2) {
            if (!(_80 == 2)) {
              _5742 = 0.0f;
              _5744 = _5742;
            } else {
              _5744 = 20.0f;
            }
          } else {
            if (_5681 == 3) {
              _5742 = 0.0f;
              _5744 = _5742;
            } else {
              if (_5681 == 21) {
                if (!(_80 == 21)) {
                  _5742 = 0.0f;
                  _5744 = _5742;
                } else {
                  _5744 = 20.0f;
                }
              } else {
                _5733 = (_5681 == 22);
                if (!and((_80 == 22), _5733)) {
                  _5742 = select(_5733, 0.0f, 1.0f);
                  _5744 = _5742;
                } else {
                  _5744 = 20.0f;
                }
              }
            }
          }
        } else {
          _5742 = 1.0f;
          _5744 = _5742;
        }
        if (and(_558, (_5636 == 1.0f))) {
          // [sem: expr_sat]
          _5768 = saturate(((((_5296 * 0.9375f) - max(0.0f, dot(float3(_5265, _5269, _5273), float3((((mad(_127, _5679, mad(_122, _5700, (_5699 * _117))) + _132) / _5716) - _5363), (((mad(_128, _5679, mad(_123, _5700, (_5699 * _118))) + _133) / _5716) - _5364), (((mad(_129, _5679, mad(_124, _5700, (_5699 * _119))) + _134) / _5716) - _5365))))) * ((_115 * 0.015625f) + 1.5f)) / _5296) * 0.9375f);
        } else {
          _5768 = _5636;  // [sem: expr_sat]
        }
        _5769 = _5768 * saturate(exp2(min(0.0f, (((_115 * 0.019f) + 0.1f) + (_5744 * ((_5535 / max(1e-07f, _5680)) - (_5535 / max(1e-07f, _5679)))))) * 1.442695f));
        _5770 = _5681 & -2;
        bool __defer_5767_5780 = false;
        if (!(_5770 == 6)) {
          bool __defer_5772_5782 = false;
          if ((((_80 == 33) && (_5681 == 33)) || (!(_80 == 33) && (and((_80 == 53), (_5681 == 53)))))) {
            __defer_5767_5780 = true;
          } else {
            __defer_5772_5782 = true;
          }
          if (__defer_5772_5782) {
            bool __defer_5782_5833 = false;
            if (!(or((_5681 == 52), (_5770 == 66))) || ((or((_5681 == 52), (_5770 == 66))) && (!(or((_5160 == 66), (_80 == 52)))))) {
              __defer_5782_5833 = true;
            } else {
              _5796 = __3__36__0__0__g_baseColor.Load(int3(((int)(_5677 * _828)), ((int)(_5678 * _829)), 0));  // [sem: _3__36__0__0__g_baseColor_load]
              _5802 = ((float)((uint)((uint)(((uint)((uint)(_5796.x)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _5805 = ((float)((uint)((uint)(_5796.x & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _5809 = ((float)((uint)((uint)(((uint)((uint)(_5796.y)) >> 8) & 255)))) * 0.003921569f;  // [sem: _3__36__0__0__g_baseColor_load_derived]
              _5810 = _5802 * _5802;
              _5811 = _5805 * _5805;
              _5812 = _5809 * _5809;
              _5844 = (saturate(1.0f - (dot(float3((((_5810 * 0.61312f) + (_5811 * 0.33951f)) + (_5812 * 0.04737f)), (((_5810 * 0.0702f) + (_5811 * 0.91636f)) + (_5812 * 0.01345f)), (((_5810 * 0.02062f) + (_5811 * 0.10958f)) + (_5812 * 0.8698f))), float3(0.212671f, 0.71516f, 0.072169f)) * 0.875f)) * _5769);
            }
            if (__defer_5782_5833) {
              if (!_170) {
                if ((uint)((int)((uint)((uint)(_5681)) + (uint)(-51))) < (uint)17) {
                  _5841 = saturate(_115 * 0.03125f);  // [sem: expr_sat]
                } else {
                  _5841 = 1.0f;  // [sem: expr_sat]
                }
                _5844 = (_5841 * _5769);
              } else {
                _5844 = _5769;
              }
            }
          }
        } else {
          __defer_5767_5780 = true;
        }
        if (__defer_5767_5780) {
          _5844 = (_5769 * 0.01f);
        }
      }
      _5848 = saturate(1.0f - _5844);  // [sem: expr_sat]
    } else {
      _5848 = 1.0f;  // [sem: expr_sat]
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
    if (_5150 > 0.0f) {
      float _rndxMicroBaseContact = _5848;
      _5848 = ApplyContactMicroDetailShadowPrevious(
          _5848,
          float2(_60, _61),
          _115,
          _80,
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
        float _rndxMicroWithHelper = _5848;
        float _rndxMicroBaseBoosted = _rndxMicroBaseContact;
        float _rndxMicroHelperBoosted = _rndxMicroWithHelper;
        if (_rndxMicroBaseBoosted < 1.0f) {
          _rndxMicroBaseBoosted = saturate(1.0f - ((1.0f - _rndxMicroBaseBoosted) * lerp(1.0f, CONTACT_SHADOW_RT_FINAL_STRENGTH, CONTACT_SHADOW_RT_TUNING)));
        }
        if (_rndxMicroHelperBoosted < 1.0f) {
          _rndxMicroHelperBoosted = saturate(1.0f - ((1.0f - _rndxMicroHelperBoosted) * lerp(1.0f, CONTACT_SHADOW_RT_FINAL_STRENGTH, CONTACT_SHADOW_RT_TUNING)));
        }
        if (CONTACT_SHADOW_DETAIL_PATH == 1.f && _rndxMicroHelperBoosted < _rndxMicroBaseBoosted) {
          float2 _rndxMicroScreenUV = float2((_60 + 0.5f) * _bufferSizeAndInvSize.z,
                                             (_61 + 0.5f) * _bufferSizeAndInvSize.w);
          float2 _rndxMicroEdgeDist = min(_rndxMicroScreenUV, 1.0f - _rndxMicroScreenUV);
          float _rndxMicroEdgeFade = saturate(min(_rndxMicroEdgeDist.x, _rndxMicroEdgeDist.y) * 10.0f);
          _5848 = lerp(_rndxMicroBaseBoosted, _rndxMicroHelperBoosted, _rndxMicroEdgeFade);
        } else {
          _5848 = _rndxMicroHelperBoosted;
        }
      }
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsFamily]
    // RenoDX: >>> [Patch: ContactMicroShadowsLab]
    // Description: The previous code above runs when it is selected; otherwise its tuning is off
    //              and the rebuilt helper adds its shadow here, per colour channel.
    float3 _labMicro = _5848;
    if (MICRO_SHADOW_LAB_PREVIOUS == 0.f && _5150 > 0.0f) {
      float4 _labColor = ApplyContactMicroDetailShadowColor(_5848, _5150, float2(_60, _61), _115, _80);
      _labMicro = _labColor.rgb;
      _5848 = _labColor.a;
    }
    // RenoDX: <<< [Patch: ContactMicroShadowsLab]
    // RenoDX: >>> [Patch: PeopleCastShadowsLab]
    // Description: Cast shadows of people past the range where the game ray traces them.
    if (MICRO_SHADOW_LAB_PEOPLE_RANGE != 0.f && _5150 > 0.0f) {
      float _labFigure = ApplyFigureCastShadow(1.0f, _5150, float2(_60, _61), _80);
      _labMicro = min(_labMicro, _labFigure);
      _5848 = min(_5848, _labFigure);
    }
    // RenoDX: <<< [Patch: PeopleCastShadowsLab]
    _5849 = min(_5150, _5848);
    _5866 = float(saturate((half)(half(min(_5150, _labMicro.r) * float(_5126)))));
    _5867 = float(saturate((half)(half(min(_5150, _labMicro.g) * float(_5127)))));
    _5868 = float(saturate((half)(half(min(_5150, _labMicro.b) * float(_5128)))));
    _5869 = saturate((1.0f - _554) + (exp2(log2(saturate(select(_170, (_5135 + 0.98f), _5135))) * 0.45454544f) * _554));  // [sem: expr_sat]
  }
  __3__38__0__1__g_shadowColorResultUAV[int2(_58, _59)] = float4((half)(half(_5866)), (half)(half(_5867)), (half)(half(_5868)), (half)(half(_5869)));
}
