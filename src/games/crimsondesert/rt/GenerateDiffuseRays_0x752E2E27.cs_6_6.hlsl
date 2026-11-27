// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: 1.16.00]
// Description: Read the RenoDX graphics settings and include the sampling helpers shared by the diffuse-lighting shaders.
#include "../shared.h"
#include "rr_ladder_common.hlsli"
// RenoDX: <<< [Patch: RenoDXDependencyBindings]

Texture3D<float4> __3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav : register(t237, space36);

Texture3D<float> __3__36__0__1__g_indirectCacheVisibilityVoxelsTexturesLikeUav : register(t238, space36);

Texture3D<float4> __3__36__0__1__g_indirectCacheRadianceVoxelsTexturesLikeUav : register(t239, space36);

Texture2D<float2> __3__36__0__0__g_velocity : register(t22, space36);

Texture2D<uint2> __3__36__0__0__g_normalDepth : register(t71, space36);

Texture2D<uint> __3__36__0__0__g_depthStencil : register(t24, space36);

Texture2D<float4> __3__36__0__0__g_tiledRadianceCachePlanePrev : register(t79, space36);

Texture2D<float> __3__36__0__0__g_tiledRadianceCachePDFPrev : register(t80, space36);

RWTexture2D<float4> __3__38__0__1__g_raytracingHitResultUAV : register(u43, space38);

RWTexture2D<float> __3__38__0__1__g_raytracingDiffuseRayInversePDFUAV : register(u44, space38);

RWTexture2D<half4> __3__38__0__1__g_diffuseResultUAV : register(u12, space38);

RWTexture3D<uint> __3__38__0__1__g_indirectCacheUpdateMaskVoxelClipmapsUAV : register(u51, space38);

cbuffer __1__3__0__0__PipelineProperty : register(b0, space3) {
  float2 g_screenSpaceScale : packoffset(c000.x);
  float2 __padding : packoffset(c000.z);
};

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

cbuffer __3__35__0__0__VoxelGlobalIlluminationConstantBuffer : register(b2, space35) {
  struct {
    float4 _voxelParams;
    float4 _invClipmapExtent;
    float4 _wrappedViewPosForInject;
    float4 _clipmapOffsetsForInject[8];
    float4 _clipmapRelativeIndexOffsetsForInject[8];
    float4 _wrappedViewPos;
    float4 _clipmapOffsets[8];
    float4 _clipmapOffsetsPrev[8];
    float4 _clipmapRelativeIndexOffsets[8];
    float4 _clipmapUVParams[2];
    float4 _clipmapUVRelativeOffset;
    uint4 _surfelTimestamps;
  } __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view : packoffset(c000.x);

  // Raw views preserve dynamic cbufferLoadLegacy.f32/i32 access.
  float4 __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[48] : packoffset(c0);
  uint4 __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw_uint[48] : packoffset(c0);
};

cbuffer __3__35__0__0__ExposureConstantBuffer : register(b46, space35) {
  float4 _exposure0 : packoffset(c000.x);
  float4 _exposure1 : packoffset(c001.x);
  float4 _exposure2 : packoffset(c002.x);
  float4 _exposure3 : packoffset(c003.x);
  float4 _exposure4 : packoffset(c004.x);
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

SamplerState __0__4__0__0__g_staticBilinearBlackBorder : register(s4, space4);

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
  int _27;
  int _28;
  float _65;
  float _67;
  uint2 _69;
  int _72;
  float _75;
  int _76;
  float _91;
  float _92;
  float _93;
  float _95;
  float _96;
  float _97;
  float _98;
  float _99;
  float _100;
  float _103;
  float _104;
  float _105;
  float _106;
  float _110;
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
  float _125;
  float _126;
  float _127;
  float _128;
  float _130;
  float _131;
  float _132;
  float _133;
  float _149;
  float _150;
  float _151;
  float _152;
  float _154;
  float _155;
  int _309;
  int _311;
  int _369;
  int _377;
  int _435;
  bool _510;
  int _767;
  int _982;
  int _1194;
  int _1406;
  int _1765;
  int _1979;
  float _1987;
  int _1988;
  float _2200;
  int _2201;
  float _2202;
  int _2203;
  int _2204;
  int _2207;
  float _2208;
  bool _2244;
  int _2245;
  int _2246;
  float _2247;
  int _2431;
  float _2472;
  float _2473;
  float _2474;
  float _2510;
  float _2511;
  float _2512;
  float _2513;
  float _2536;
  float _2537;
  float _2582;
  float _2722;
  float _2723;
  float _2724;
  float _2725;
  float _2726;
  int _2727;
  float _2728;
  float _2729;
  float _2795;
  bool _2798;
  float _2799;
  bool _2820;
  float _2824;
  int _2846;
  float _2864;
  int _2865;
  float _2869;
  int _2870;
  float _2896;
  float _2897;
  float _2905;
  float _2919;
  float _2935;
  float _2936;
  float _2963;
  float _2972;
  float _2973;
  float _2974;
  float _2975;
  int _2976;
  float _3034;
  int _3050;
  float _3051;
  float _3052;
  float _3053;
  float _3054;
  float _3055;
  float _3056;
  float _3057;
  int _3062;
  float _3063;
  float _3064;
  float _3065;
  float _3066;
  float _3067;
  float _3068;
  float _3069;
  int _3074;
  float _3075;
  float _3076;
  float _3077;
  float _3078;
  float _3079;
  float _3080;
  float _3081;
  int _3094;
  int _3169;
  int _3170;
  int _3171;
  int _3172;
  float _3214;
  float _3215;
  float _3216;
  float _3259;
  float _3260;
  float _3332;
  float _3333;
  float _3334;
  float _3335;
  int _3336;
  float _3417;
  float _3426;
  float _3500;
  float _3501;
  float _3502;
  float _3503;
  float _3504;
  float _3505;
  float _3506;
  float _3510;
  float _3511;
  float _3512;
  float _3513;
  float _3514;
  float _3515;
  float _3516;
  float _3517;
  float _3538;
  float _3539;
  float _3540;
  float _3541;
  int _3549;
  int _3624;
  float _3630;
  float _3631;
  float _3632;
  float _3633;
  int _3634;
  int _165;
  float _166;
  int _175;
  uint _176;
  uint _184;
  uint _192;
  uint _200;
  uint _208;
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
  float4 _313;
  float _314;
  float _315;
  float _316;
  float _317;
  float _331;
  float _332;
  float _333;
  float4 _341;
  float _342;
  float _343;
  float _344;
  int _351;
  int _352;
  int _353;
  int _366;
  float _371;
  float _375;
  float4 _379;
  float _380;
  float _381;
  float _382;
  float _383;
  float _397;
  float _398;
  float _399;
  float4 _407;
  float _408;
  float _409;
  float _410;
  int _417;
  int _418;
  int _419;
  int _432;
  float _436;
  float _442;
  float _448;
  float _454;
  float _455;
  float _459;
  float _470;
  float _471;
  float _476;
  uint _480;
  uint _485;
  float _490;
  float _495;
  float _497;
  bool _498;
  float _512;
  float _513;
  float _514;
  float _516;
  float _517;
  float _518;
  float _520;
  float _521;
  float _522;
  float _524;
  float _525;
  float _526;
  float _538;
  float _544;
  float _545;
  float _546;
  float _547;
  float _548;
  float _549;
  float _558;
  uint _561;
  uint _562;
  int _564;
  float _585;
  float _586;
  int _589;
  int _590;
  float _593;
  float _594;
  float _595;
  float _596;
  int _601;
  int _602;
  int _603;
  int _604;
  float _605;
  float _606;
  float _607;
  float _608;
  float _618;
  float _619;
  float _620;
  float _621;
  uint _622;
  int _632;
  uint _633;
  uint _634;
  uint _642;
  uint _650;
  uint _658;
  uint _666;
  uint _674;
  uint _682;
  uint _690;
  uint _698;
  uint _706;
  uint _714;
  uint _722;
  uint _730;
  uint _738;
  uint _746;
  uint _754;
  int _774;
  int _787;
  int _788;
  float _796;
  float _797;
  float _800;
  float _803;
  float _804;
  float _806;
  float _807;
  float _808;
  float _809;
  float _811;
  float _812;
  float _813;
  float _814;
  float _816;
  float _817;
  float _818;
  float _819;
  float _821;
  float _822;
  float _823;
  float _824;
  float _840;
  float _844;
  uint _848;
  uint _849;
  uint _857;
  uint _865;
  uint _873;
  uint _881;
  uint _889;
  uint _897;
  uint _905;
  uint _913;
  uint _921;
  uint _929;
  uint _937;
  uint _945;
  uint _953;
  uint _961;
  uint _969;
  int _989;
  int _1001;
  float _1009;
  float _1010;
  float _1013;
  float _1016;
  float _1017;
  float _1019;
  float _1020;
  float _1021;
  float _1022;
  float _1024;
  float _1025;
  float _1026;
  float _1027;
  float _1029;
  float _1030;
  float _1031;
  float _1032;
  float _1034;
  float _1035;
  float _1036;
  float _1037;
  float _1053;
  float _1057;
  uint _1061;
  uint _1069;
  uint _1077;
  uint _1085;
  uint _1093;
  uint _1101;
  uint _1109;
  uint _1117;
  uint _1125;
  uint _1133;
  uint _1141;
  uint _1149;
  uint _1157;
  uint _1165;
  uint _1173;
  uint _1181;
  int _1201;
  float _1221;
  float _1222;
  float _1225;
  float _1228;
  float _1229;
  float _1231;
  float _1232;
  float _1233;
  float _1234;
  float _1236;
  float _1237;
  float _1238;
  float _1239;
  float _1241;
  float _1242;
  float _1243;
  float _1244;
  float _1246;
  float _1247;
  float _1248;
  float _1249;
  float _1265;
  float _1269;
  uint _1273;
  uint _1281;
  uint _1289;
  uint _1297;
  uint _1305;
  uint _1313;
  uint _1321;
  uint _1329;
  uint _1337;
  uint _1345;
  uint _1353;
  uint _1361;
  uint _1369;
  uint _1377;
  uint _1385;
  uint _1393;
  int _1413;
  float _1433;
  float _1434;
  float _1437;
  float _1440;
  float _1441;
  float _1443;
  float _1444;
  float _1445;
  float _1446;
  float _1448;
  float _1449;
  float _1450;
  float _1451;
  float _1453;
  float _1454;
  float _1455;
  float _1456;
  float _1458;
  float _1459;
  float _1460;
  float _1461;
  float _1477;
  float _1481;
  float _1484;
  float _1486;
  float _1487;
  float _1488;
  float _1492;
  float _1493;
  float _1494;
  float _1501;
  float _1502;
  float _1503;
  float _1510;
  float _1511;
  float _1512;
  float _1519;
  float _1520;
  float _1521;
  bool _1529;
  bool _1530;
  bool _1535;
  float _1548;
  float _1553;
  float _1554;
  float _1555;
  float _1556;
  float _1565;
  float _1566;
  float _1567;
  float _1568;
  float _1569;
  float _1570;
  float _1571;
  float _1572;
  float _1593;
  float _1622;
  float _1623;
  float _1624;
  float _1625;
  float _1628;
  uint _1640;
  uint _1648;
  uint _1656;
  uint _1664;
  uint _1672;
  uint _1680;
  uint _1688;
  uint _1696;
  uint _1704;
  uint _1712;
  uint _1720;
  uint _1728;
  uint _1736;
  uint _1744;
  uint _1752;
  float _1772;
  float _1773;
  float _1774;
  float _1775;
  int _1778;
  uint _1779;
  int _1784;
  float _1801;
  float _1802;
  float _1806;
  float _1808;
  float _1809;
  float _1814;
  float _1815;
  float _1817;
  float _1818;
  float _1819;
  float _1820;
  float _1823;
  float _1826;
  float _1828;
  float _1835;
  bool _1836;
  float _1837;
  float _1838;
  float _1839;
  float _1840;
  uint _1846;
  uint _1854;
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
  float _2196;
  int _2197;
  float _2233;
  float _2234;
  int _2237;
  int _2248;
  uint _2256;
  int _2273;
  uint _2274;
  float _2277;
  float _2278;
  float _2282;
  float _2284;
  float _2285;
  float _2290;
  float _2291;
  int _2298;
  uint _2306;
  uint _2314;
  uint _2322;
  uint _2330;
  uint _2338;
  uint _2346;
  uint _2354;
  uint _2362;
  uint _2370;
  uint _2378;
  uint _2386;
  uint _2394;
  uint _2402;
  uint _2410;
  uint _2418;
  float _2438;
  float _2439;
  float _2440;
  float _2441;
  float _2443;
  float _2444;
  float _2445;
  float _2446;
  float _2449;
  float _2452;
  float _2454;
  float _2460;
  float _2465;
  float _2469;
  float _2476;
  float _2477;
  float _2478;
  float _2480;
  float _2483;
  float _2484;
  float _2485;
  float _2486;
  float _2495;
  float _2499;
  float _2503;
  float _2505;
  float _2519;
  float _2520;
  float _2522;
  float _2550;
  float _2560;
  float _2561;
  float _2562;
  float _2563;
  float _2567;
  float _2569;
  float _2584;
  float _2586;
  float _2588;
  float _2590;
  float _2594;
  float _2597;
  float _2601;
  float _2605;
  float _2607;
  float _2608;
  float _2609;
  float _2610;
  float _2612;
  float _2613;
  float _2614;
  float _2615;
  float _2617;
  float _2618;
  float _2619;
  float _2620;
  float _2622;
  float _2623;
  float _2624;
  float _2625;
  float _2637;
  float _2641;
  float _2645;
  float _2646;
  float _2647;
  float _2663;
  float _2664;
  float _2665;
  float _2666;
  float _2670;
  float _2671;
  float _2683;
  float _2684;
  float _2690;
  float _2691;
  float _2701;
  float _2703;
  float _2705;
  float _2706;
  float _2713;
  float _2720;
  uint _2738;
  int _2740;
  float _2743;
  int _2744;
  float _2746;
  float _2748;
  float _2749;
  bool _2754;
  float _2755;
  float _2758;
  bool _2843;
  int _2844;
  float _2856;
  float _2899;
  bool _2950;
  float _2955;
  float _2956;
  float _2957;
  float _2958;
  float _2959;
  int _2960;
  float _2981;
  float _2982;
  float _2984;
  float _2985;
  float _2986;
  float _2987;
  float _2989;
  float _2990;
  float _2991;
  float _2992;
  float _2994;
  float _2995;
  float _2996;
  float _2997;
  float _2999;
  float _3000;
  float _3001;
  float _3002;
  float _3018;
  float _3022;
  float _3023;
  float _3024;
  float _3031;
  float _3039;
  float _3044;
  float _3045;
  int _3059;
  int _3071;
  float4 _3096;
  float _3097;
  float _3098;
  float _3099;
  float _3100;
  float _3114;
  float _3115;
  float _3116;
  float4 _3133;
  float _3134;
  float _3135;
  float _3136;
  int _3143;
  int _3144;
  int _3145;
  int _3158;
  float _3179;
  float _3180;
  float4 _3182;
  float _3183;
  float _3184;
  float _3185;
  float _3218;
  float _3219;
  float _3220;
  float _3221;
  float _3222;
  float _3223;
  float _3224;
  float _3225;
  float _3226;
  float _3228;
  float _3229;
  float _3230;
  float _3231;
  uint _3234;
  float _3235;
  float _3236;
  float _3237;
  float _3242;
  float _3243;
  float _3245;
  float _3269;
  float _3270;
  float _3277;
  float _3280;
  float _3322;
  float _3328;
  float _3340;
  float _3341;
  float _3342;
  float _3344;
  float _3345;
  float _3346;
  float _3348;
  float _3349;
  float _3350;
  float _3352;
  float _3353;
  float _3354;
  float _3356;
  float _3357;
  float _3358;
  float _3370;
  float _3371;
  float _3372;
  float _3376;
  float _3377;
  float _3392;
  float _3394;
  int _3418;
  float _3430;
  float _3440;
  float _3441;
  float _3444;
  float4 _3447;
  float _3453;
  float _3454;
  float _3455;
  float _3456;
  float _3457;
  float _3458;
  float _3459;
  float _3460;
  float _3461;
  float _3463;
  float _3464;
  float _3465;
  float _3466;
  float _3472;
  float _3480;
  int _3507;
  float _3522;
  float _3523;
  float _3524;
  float _3526;
  bool _3546;
  int _3547;
  float _3553;
  float _3554;
  float _3555;
  float _3558;
  float _3559;
  float _3569;
  float _3570;
  float2 _3578;
  float _3584;
  float _3585;
  float _3586;
  float _3588;
  float _3589;
  float _3590;
  float _3592;
  float _3593;
  float _3594;
  float _3596;
  float _3597;
  float _3598;
  float _3610;
  float _3615;
  float _3616;
  float _3636;
  float _3640;
  int __loop_jump_target = -1;
  _27 = (int)(SV_GroupIndex) & 7;
  _28 = (uint)(SV_GroupIndex) >> 3;
  _global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_27)) + (uint)((uint)((uint)(_28)) * (uint)(8))) * (uint)(4))))), 255u)] = 0.0f;
  _global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_27)) + (uint)((uint)((uint)(_28)) * (uint)(8))) * (uint)(4))))), 255u)] = 0.0f;
  _global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_27)) + (uint)((uint)((uint)(_28)) * (uint)(8))) * (uint)(4))))), 255u)] = 0.0f;
  _global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_27)) + (uint)((uint)((uint)(_28)) * (uint)(8))) * (uint)(4))))), 255u)] = 0.0f;
  _global_2[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_27)) + (uint)((uint)((uint)(_28)) * (uint)(8))) * (uint)(3))))), 191u)] = 0.0f;
  _global_2[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_27)) + (uint)((uint)((uint)(_28)) * (uint)(8))) * (uint)(3))))), 191u)] = 0.0f;
  _global_2[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_27)) + (uint)((uint)((uint)(_28)) * (uint)(8))) * (uint)(3))))), 191u)] = 0.0f;
  GroupMemoryBarrierWithGroupSync();
  _65 = _bufferSizeAndInvSize.x;
  _67 = g_screenSpaceScale.x;
  _69 = __3__36__0__0__g_normalDepth.Load(int3((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y), 0));  // [sem: _3__36__0__0__g_normalDepth_load]
  _72 = (uint)((uint)(_69.y)) >> 24;  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _75 = ((float)((uint)((uint)(_69.y & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _76 = _72 & 127;
  _91 = min(1.0f, ((((float)((uint)((uint)(_69.x & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _92 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_69.x)) >> 10) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _93 = min(1.0f, ((((float)((uint)((uint)(((uint)((uint)(_69.x)) >> 20) & 1023)))) * 0.0019569471f) + -1.0f));  // [sem: _3__36__0__0__g_normalDepth_load_derived]
  _95 = rsqrt(dot(float3(_91, _92, _93), float3(_91, _92, _93)));  // [sem: invLength]
  _96 = _95 * _91;
  _97 = _95 * _92;
  _98 = _95 * _93;
  _99 = (float)((uint)(SV_DispatchThreadID.x));
  _100 = (float)((uint)(SV_DispatchThreadID.y));
  _103 = _bufferSizeAndInvSize.z;
  _104 = _bufferSizeAndInvSize.w;
  _105 = _103 * (_99 + 0.5f);
  _106 = _104 * (_100 + 0.5f);
  _110 = (_105 * 4.0f) + -1.0f;
  _112 = 1.0f - (_106 * 4.0f);
  _113 = max(1e-07f, _75);
  _115 = _invViewProjRelative[0].x;
  _116 = _invViewProjRelative[1].x;
  _117 = _invViewProjRelative[2].x;
  _118 = _invViewProjRelative[3].x;
  _120 = _invViewProjRelative[0].y;
  _121 = _invViewProjRelative[1].y;
  _122 = _invViewProjRelative[2].y;
  _123 = _invViewProjRelative[3].y;
  _125 = _invViewProjRelative[0].z;
  _126 = _invViewProjRelative[1].z;
  _127 = _invViewProjRelative[2].z;
  _128 = _invViewProjRelative[3].z;
  _130 = _invViewProjRelative[0].w;
  _131 = _invViewProjRelative[1].w;
  _132 = _invViewProjRelative[2].w;
  _133 = _invViewProjRelative[3].w;
  _149 = mad(_128, _113, mad(_123, _112, (_118 * _110))) + _133;
  _150 = (mad(_125, _113, mad(_120, _112, (_115 * _110))) + _130) / _149;
  _151 = (mad(_126, _113, mad(_121, _112, (_116 * _110))) + _131) / _149;
  _152 = (mad(_127, _113, mad(_122, _112, (_117 * _110))) + _132) / _149;
  _154 = _nearFarProj.x;
  _155 = _154 / _113;
  if (or((_75 < 1e-07f), (_75 == 1.0f))) {
    __3__38__0__1__g_diffuseResultUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = 0.0f;
    __3__38__0__1__g_raytracingHitResultUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(-1.0f, -1.0f, -1.0f, -1.0f);
    __3__38__0__1__g_raytracingDiffuseRayInversePDFUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = 0.0f;
  } else {
    _165 = _frameNumber.x;
    _166 = _65 * _100;
    _175 = (((int)((uint)((uint)((uint)(_165)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_165)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)(_165)) >> 5) + (int)(-939442524));
    _176 = (uint)((uint)(_175)) + (uint)((uint)(_166 + _99));
    _184 = (uint)((uint)((((int)((uint)((uint)((uint)(_176)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_176)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_176)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_165));
    _192 = (uint)((uint)((((int)((uint)((uint)((uint)(_184)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_184)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_184)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_176));
    _200 = (uint)((uint)((((int)((uint)((uint)((uint)(_192)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_192)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_192)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_184));
    _208 = (uint)((uint)((((int)((uint)((uint)((uint)(_200)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_200)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_200)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_192));
    _216 = (uint)((uint)((((int)((uint)((uint)((uint)(_208)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_208)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_208)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_200));
    _224 = (uint)((uint)((((int)((uint)((uint)((uint)(_216)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_216)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_216)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_208));
    _232 = (uint)((uint)((((int)((uint)((uint)((uint)(_224)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_224)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_224)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_216));
    _240 = (uint)((uint)((((int)((uint)((uint)((uint)(_232)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_232)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_232)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_224));
    _248 = (uint)((uint)((((int)((uint)((uint)((uint)(_240)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_240)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_240)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_232));
    _256 = (uint)((uint)((((int)((uint)((uint)((uint)(_248)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_248)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_248)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_240));
    _264 = (uint)((uint)((((int)((uint)((uint)((uint)(_256)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_256)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_256)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_248));
    _272 = (uint)((uint)((((int)((uint)((uint)((uint)(_264)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_264)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_264)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_256));
    _280 = (uint)((uint)((((int)((uint)((uint)((uint)(_272)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_272)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_272)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_264));
    _288 = (uint)((uint)((((int)((uint)((uint)((uint)(_280)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_280)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_280)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_272));
    _296 = (uint)((uint)((((int)((uint)((uint)((uint)(_288)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_288)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_288)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_280));
    if ((_288 & 16777215) == 0) {
      _309 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_296)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_296)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_296)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_288))));
    } else {
      _309 = _288;
    }
    _311 = 0;
    while(true) {
      _313 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_311) + (int)(20)))];
      _314 = _313.x;
      _315 = _313.y;
      _316 = _313.z;
      _317 = _313.w;
      _331 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _332 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _333 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _341 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_311) + (int)(36)))];
      _342 = _341.x;
      _343 = _341.y;
      _344 = _341.z;
      _351 = (int)(floor(((_331 + _150) * _317) + _342));
      _352 = (int)(floor(((_332 + _151) * _317) + _343));
      _353 = (int)(floor(((_333 + _152) * _317) + _344));
      if (!and(and(and(((int)_351 >= (int)((int)(_314 + -63.0f))), ((int)_351 < (int)((int)(_314 + 63.0f)))), and(((int)_352 >= (int)((int)(_315 + -31.0f))), ((int)_352 < (int)((int)(_315 + 31.0f))))), and(((int)_353 >= (int)((int)(_316 + -63.0f))), ((int)_353 < (int)((int)(_316 + 63.0f)))))) {
        _366 = (int)(_311) + (int)(1);
        if ((uint)_366 < (uint)8) {
          _311 = _366;
          continue;
        } else {
          _369 = -10000;
        }
      } else {
        _369 = _311;
      }
      break;
      break;
    }
    _371 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
    _375 = ((float)((int)((int)((uint)(2) << (_369 & 31))))) * _371;
    _377 = 0;
    while(true) {
      _379 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_377) + (int)(20)))];
      _380 = _379.x;
      _381 = _379.y;
      _382 = _379.z;
      _383 = _379.w;
      _397 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
      _398 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
      _399 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
      _407 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((int)((int)(_377) + (int)(36)))];
      _408 = _407.x;
      _409 = _407.y;
      _410 = _407.z;
      _417 = (int)(floor(((_397 + _150) * _383) + _408));
      _418 = (int)(floor(((_398 + _151) * _383) + _409));
      _419 = (int)(floor(((_399 + _152) * _383) + _410));
      if (!and(and(and(((int)_417 >= (int)((int)(_380 + -63.0f))), ((int)_417 < (int)((int)(_380 + 63.0f)))), and(((int)_418 >= (int)((int)(_381 + -31.0f))), ((int)_418 < (int)((int)(_381 + 31.0f))))), and(((int)_419 >= (int)((int)(_382 + -63.0f))), ((int)_419 < (int)((int)(_382 + 63.0f)))))) {
        _432 = (int)(_377) + (int)(1);
        if ((uint)_432 < (uint)8) {
          _377 = _432;
          continue;
        } else {
          _435 = -10000;
        }
      } else {
        _435 = _377;
      }
      break;
      break;
    }
    _436 = _375 * 2.0f;
    _442 = _436 * ((((float)((uint)((uint)(((int)((uint)((uint)(_309)) * (uint)(48271))) & 16777215)))) * 1.1920929e-07f) + -1.0f);
    _448 = _436 * ((((float)((uint)((uint)(((int)((uint)((uint)(_309)) * (uint)(-1964877855))) & 16777215)))) * 1.1920929e-07f) + -1.0f);
    _454 = _436 * ((((float)((uint)((uint)(((int)((uint)((uint)(_309)) * (uint)(-856141137))) & 16777215)))) * 1.1920929e-07f) + -1.0f);
    _455 = dot(float3(_96, _97, _98), float3(_442, _448, _454));
    _459 = (float)((uint)((uint)(_165)));
    _470 = (frac(((_459 * 92.0f) + _99) * 0.0078125f) * 128.0f) + -64.34062f;
    _471 = (frac(((_459 * 71.0f) + _100) * 0.0078125f) * 128.0f) + -72.46562f;
    _476 = frac(dot(float3((_470 * _470), (_471 * _471), (_471 * _470)), float3(20.390625f, 60.703125f, 2.4281209f)));
    // RenoDX: >>> [Patch: SPMISDecorrelation] [Version: 1.13.00]
    // Description: Decorrelates the Hammersley sample-scrambling keys at the point where
    // this raygen shader derives its Cranley-Patterson rotation key (_rr_spmis_cp_key, 16 bits used)
    // and its radical-inverse XOR-scramble key (_480, 32 bits used). The native keys come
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
    // (pixel_index, frame) seeding as the sampling stream already inlined above; extended
    // rounds + stream salt keep the keys structurally distinct from and statistically
    // independent of the sampling stream - no shared seed within any realistic run, and
    // residual chance collisions of ~2^-32 per word are harmless). Both key
    // words stay uniformly distributed, so the Hammersley stratification and every
    // downstream use are distribution-identical; only the cross-pixel/cross-frame
    // correlation is removed. With the lane off, the native key derivation is executed
    // unchanged.
    // This shader folds the 16-bit key straight into _490, so the block also carries the
    // native _485 statement between them and rebuilds _490 from _rr_spmis_cp_key.
    uint _rr_spmis_cp_key;
    if (RR_ENABLED == 1.f && (RT_QUALITY == 1.f || RT_QUALITY == 2.f || RT_QUALITY == 3.f)) {
      const uint2 rr_ladder_keys = RRLadder_TeaSecondExtraction(uint((_65 * _100) + _99), _frameNumber.x, 0u);
      _rr_spmis_cp_key = rr_ladder_keys.x;
      _480 = rr_ladder_keys.y;
    } else {
      _rr_spmis_cp_key = (uint)(_476 * 5.1540816e+07f);
      _480 = (uint)(_476 * 2.8747837e+08f);
    }
    _485 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_309)) * (uint)(-613502015))) & 16777215)))) * 3.8146914e-06f);
    _490 = ((float)((uint)((uint)(((int)(_rr_spmis_cp_key)) & 65535)))) * 1.5258789e-05f;
    // RenoDX: <<< [Patch: SPMISDecorrelation]
    _495 = (float)((uint)((uint)(reversebits(_485) ^ _480)));
    _497 = _renderParams.x;
    _498 = (_497 > 0.0f);
    bool __defer_434_507 = false;
    if ((uint)_76 > (uint)11) {
      if (!or(((uint)_76 < (uint)21), (_76 == 107))) {
        __defer_434_507 = true;
      } else {
        _510 = true;
      }
    } else {
      if (!((_72 & 126) == 6)) {
        __defer_434_507 = true;
      } else {
        _510 = true;
      }
    }
    if (__defer_434_507) {
      _510 = (_76 == 40);
    }
    _512 = _projToPrevProj[0].x;
    _513 = _projToPrevProj[1].x;
    _514 = _projToPrevProj[3].x;
    _516 = _projToPrevProj[0].y;
    _517 = _projToPrevProj[1].y;
    _518 = _projToPrevProj[3].y;
    _520 = _projToPrevProj[0].z;
    _521 = _projToPrevProj[1].z;
    _522 = _projToPrevProj[3].z;
    _524 = _projToPrevProj[0].w;
    _525 = _projToPrevProj[1].w;
    _526 = _projToPrevProj[3].w;
    _538 = mad(_522, _75, mad(_518, _112, (_514 * _110))) + _526;
    _544 = _tiledRadianceCacheParams.z;
    _545 = _tiledRadianceCacheParams.w;
    _546 = (((mad(_520, _75, mad(_516, _112, (_512 * _110))) + _524) / _538) - _110) * 0.5f;
    _547 = (((mad(_521, _75, mad(_517, _112, (_513 * _110))) + _525) / _538) - _112) * 0.5f;
    _548 = _546 + (_105 * 2.0f);
    _549 = (_106 * 2.0f) - _547;
    bool __defer_509_2458 = false;
    if (and(and((_548 >= 0.0f), (_548 <= 1.0f)), and((_549 >= 0.0f), (_549 <= 1.0f)))) {
      _558 = _tiledRadianceCacheParams.y;
      _561 = (uint)((uint)((int)(_544))) + (uint)(-1);
      _562 = (uint)((uint)((int)(_545))) + (uint)(-1);
      _564 = ((int)((uint)(_558))) & 31;
      _585 = ((((((float)((uint)((uint)((int)((int)((uint)((uint)(min((int)(max((int)(((uint)(SV_DispatchThreadID.x) >> _564)), (int)(0))), (int)(_561)))) << 5)) | (int)(16))))) + 0.5f) * _103) + _546) * _544) + -0.5f;
      _586 = ((((((float)((uint)((uint)((int)((int)((uint)((uint)(min((int)(max((int)(((uint)(SV_DispatchThreadID.y) >> _564)), (int)(0))), (int)(_562)))) << 5)) | (int)(16))))) + 0.5f) * _104) - _547) * _545) + -0.5f;
      _589 = (int)(floor(_585));
      _590 = (int)(floor(_586));
      _593 = _585 - ((float)((int)(_589)));
      _594 = _586 - ((float)((int)(_590)));
      _595 = 1.0f - _593;
      _596 = 1.0f - _594;
      _601 = min((int)(max((int)(((int)((uint)((uint)(_589)) + (uint)(1)))), (int)(0))), (int)(_561));
      _602 = min((int)(max((int)(((int)((uint)((uint)(_590)) + (uint)(1)))), (int)(0))), (int)(_562));
      _603 = max((int)(0), (int)(_589));
      _604 = max((int)(0), (int)(_590));
      _605 = _596 * _595;
      _606 = _596 * _593;
      _607 = _595 * _594;
      _608 = _594 * _593;
      _618 = _154 / (((float4)(__3__36__0__0__g_tiledRadianceCachePlanePrev.Load(int3(_603, _602, 0)))).w);
      _619 = _154 / (((float4)(__3__36__0__0__g_tiledRadianceCachePlanePrev.Load(int3(_601, _602, 0)))).w);
      _620 = _154 / (((float4)(__3__36__0__0__g_tiledRadianceCachePlanePrev.Load(int3(_601, _590, 0)))).w);
      _621 = _154 / (((float4)(__3__36__0__0__g_tiledRadianceCachePlanePrev.Load(int3(_603, _604, 0)))).w);
      _622 = (uint)((uint)(_165)) + (uint)(-1);
      _632 = (((int)((uint)((uint)((uint)(_622)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_165)) + (uint)(-1640531528)))) ^ ((int)((uint)((uint)(_622)) >> 5) + (int)(-939442524));
      _633 = (uint)((uint)(_603)) + (uint)((uint)(_632));
      _634 = (uint)((uint)(_633)) + (uint)((uint)((uint)(_602)) * (uint)((uint)((uint)((uint)(_65)) >> 5)));
      _642 = (uint)((uint)((((int)((uint)((uint)((uint)(_634)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_634)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_634)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_622));
      _650 = (uint)((uint)((((int)((uint)((uint)((uint)(_642)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_642)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_642)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_634));
      _658 = (uint)((uint)((((int)((uint)((uint)((uint)(_650)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_650)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_650)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_642));
      _666 = (uint)((uint)((((int)((uint)((uint)((uint)(_658)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_658)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_658)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_650));
      _674 = (uint)((uint)((((int)((uint)((uint)((uint)(_666)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_666)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_666)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_658));
      _682 = (uint)((uint)((((int)((uint)((uint)((uint)(_674)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_674)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_674)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_666));
      _690 = (uint)((uint)((((int)((uint)((uint)((uint)(_682)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_682)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_682)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_674));
      _698 = (uint)((uint)((((int)((uint)((uint)((uint)(_690)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_690)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_690)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_682));
      _706 = (uint)((uint)((((int)((uint)((uint)((uint)(_698)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_698)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_698)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_690));
      _714 = (uint)((uint)((((int)((uint)((uint)((uint)(_706)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_706)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_706)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_698));
      _722 = (uint)((uint)((((int)((uint)((uint)((uint)(_714)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_714)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_714)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_706));
      _730 = (uint)((uint)((((int)((uint)((uint)((uint)(_722)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_722)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_722)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_714));
      _738 = (uint)((uint)((((int)((uint)((uint)((uint)(_730)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_730)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_730)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_722));
      _746 = (uint)((uint)((((int)((uint)((uint)((uint)(_738)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_738)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_738)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_730));
      _754 = (uint)((uint)((((int)((uint)((uint)((uint)(_746)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_746)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_746)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_738));
      if ((_746 & 16777215) == 0) {
        _767 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_754)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_754)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_754)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_746))));
      } else {
        _767 = _746;
      }
      _774 = ((int)((uint)(floor(((float)((uint)((uint)(((int)((uint)((uint)(_767)) * (uint)(48271))) & 16777215)))) * 9.536147e-07f)))) & 15;
      _787 = (int)((int)((uint)((uint)(_603)) << 5)) | (int)(16);
      _788 = (int)((int)((uint)((uint)(_602)) << 5)) | (int)(16);
      _796 = _bufferSizeAndInvSize.z;
      _797 = _bufferSizeAndInvSize.w;
      _800 = ((_796 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_774)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_787))))) + 0.5f)) + -1.0f;
      _803 = 1.0f - ((_797 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_774)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_788))))) + 0.5f));
      _804 = max(1e-07f, _618);
      _806 = _invViewProjRelative[0].x;
      _807 = _invViewProjRelative[1].x;
      _808 = _invViewProjRelative[2].x;
      _809 = _invViewProjRelative[3].x;
      _811 = _invViewProjRelative[0].y;
      _812 = _invViewProjRelative[1].y;
      _813 = _invViewProjRelative[2].y;
      _814 = _invViewProjRelative[3].y;
      _816 = _invViewProjRelative[0].z;
      _817 = _invViewProjRelative[1].z;
      _818 = _invViewProjRelative[2].z;
      _819 = _invViewProjRelative[3].z;
      _821 = _invViewProjRelative[0].w;
      _822 = _invViewProjRelative[1].w;
      _823 = _invViewProjRelative[2].w;
      _824 = _invViewProjRelative[3].w;
      _840 = mad(_819, _804, mad(_814, _803, (_800 * _809))) + _824;
      _844 = _bufferSizeAndInvSize.x;
      _848 = (uint)((uint)(_601)) + (uint)((uint)(_632));
      _849 = (uint)((uint)((uint)((uint)((uint)(_844)) >> 5)) * (uint)((uint)(_602))) + (uint)((uint)(_848));
      _857 = (uint)((uint)((((int)((uint)((uint)((uint)(_849)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_849)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_849)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_622));
      _865 = (uint)((uint)((((int)((uint)((uint)((uint)(_857)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_857)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_857)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_849));
      _873 = (uint)((uint)((((int)((uint)((uint)((uint)(_865)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_865)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_865)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_857));
      _881 = (uint)((uint)((((int)((uint)((uint)((uint)(_873)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_873)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_873)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_865));
      _889 = (uint)((uint)((((int)((uint)((uint)((uint)(_881)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_881)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_881)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_873));
      _897 = (uint)((uint)((((int)((uint)((uint)((uint)(_889)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_889)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_889)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_881));
      _905 = (uint)((uint)((((int)((uint)((uint)((uint)(_897)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_897)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_897)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_889));
      _913 = (uint)((uint)((((int)((uint)((uint)((uint)(_905)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_905)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_905)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_897));
      _921 = (uint)((uint)((((int)((uint)((uint)((uint)(_913)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_913)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_913)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_905));
      _929 = (uint)((uint)((((int)((uint)((uint)((uint)(_921)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_921)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_921)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_913));
      _937 = (uint)((uint)((((int)((uint)((uint)((uint)(_929)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_929)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_929)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_921));
      _945 = (uint)((uint)((((int)((uint)((uint)((uint)(_937)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_937)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_937)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_929));
      _953 = (uint)((uint)((((int)((uint)((uint)((uint)(_945)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_945)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_945)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_937));
      _961 = (uint)((uint)((((int)((uint)((uint)((uint)(_953)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_953)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_953)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_945));
      _969 = (uint)((uint)((((int)((uint)((uint)((uint)(_961)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_961)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_961)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_953));
      if ((_961 & 16777215) == 0) {
        _982 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_969)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_969)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_969)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_961))));
      } else {
        _982 = _961;
      }
      _989 = ((int)((uint)(floor(((float)((uint)((uint)(((int)((uint)((uint)(_982)) * (uint)(48271))) & 16777215)))) * 9.536147e-07f)))) & 15;
      _1001 = (int)((int)((uint)((uint)(_601)) << 5)) | (int)(16);
      _1009 = _bufferSizeAndInvSize.z;
      _1010 = _bufferSizeAndInvSize.w;
      _1013 = ((_1009 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_989)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_1001))))) + 0.5f)) + -1.0f;
      _1016 = 1.0f - ((_1010 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_989)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_788))))) + 0.5f));
      _1017 = max(1e-07f, _619);
      _1019 = _invViewProjRelative[0].x;
      _1020 = _invViewProjRelative[1].x;
      _1021 = _invViewProjRelative[2].x;
      _1022 = _invViewProjRelative[3].x;
      _1024 = _invViewProjRelative[0].y;
      _1025 = _invViewProjRelative[1].y;
      _1026 = _invViewProjRelative[2].y;
      _1027 = _invViewProjRelative[3].y;
      _1029 = _invViewProjRelative[0].z;
      _1030 = _invViewProjRelative[1].z;
      _1031 = _invViewProjRelative[2].z;
      _1032 = _invViewProjRelative[3].z;
      _1034 = _invViewProjRelative[0].w;
      _1035 = _invViewProjRelative[1].w;
      _1036 = _invViewProjRelative[2].w;
      _1037 = _invViewProjRelative[3].w;
      _1053 = mad(_1032, _1017, mad(_1027, _1016, (_1013 * _1022))) + _1037;
      _1057 = _bufferSizeAndInvSize.x;
      _1061 = (uint)((uint)((uint)((uint)((uint)(_1057)) >> 5)) * (uint)((uint)(_590))) + (uint)((uint)(_848));
      _1069 = (uint)((uint)((((int)((uint)((uint)((uint)(_1061)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1061)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1061)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_622));
      _1077 = (uint)((uint)((((int)((uint)((uint)((uint)(_1069)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1069)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1069)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1061));
      _1085 = (uint)((uint)((((int)((uint)((uint)((uint)(_1077)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1077)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1077)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1069));
      _1093 = (uint)((uint)((((int)((uint)((uint)((uint)(_1085)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1085)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1085)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1077));
      _1101 = (uint)((uint)((((int)((uint)((uint)((uint)(_1093)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1093)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1093)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1085));
      _1109 = (uint)((uint)((((int)((uint)((uint)((uint)(_1101)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1101)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1101)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1093));
      _1117 = (uint)((uint)((((int)((uint)((uint)((uint)(_1109)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1109)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1109)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1101));
      _1125 = (uint)((uint)((((int)((uint)((uint)((uint)(_1117)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1117)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1117)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1109));
      _1133 = (uint)((uint)((((int)((uint)((uint)((uint)(_1125)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1125)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1125)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1117));
      _1141 = (uint)((uint)((((int)((uint)((uint)((uint)(_1133)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1133)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1133)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1125));
      _1149 = (uint)((uint)((((int)((uint)((uint)((uint)(_1141)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1141)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1141)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1133));
      _1157 = (uint)((uint)((((int)((uint)((uint)((uint)(_1149)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1149)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1149)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1141));
      _1165 = (uint)((uint)((((int)((uint)((uint)((uint)(_1157)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1157)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1157)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1149));
      _1173 = (uint)((uint)((((int)((uint)((uint)((uint)(_1165)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1165)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1165)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1157));
      _1181 = (uint)((uint)((((int)((uint)((uint)((uint)(_1173)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1173)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1173)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1165));
      if ((_1173 & 16777215) == 0) {
        _1194 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1181)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1181)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1181)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1173))));
      } else {
        _1194 = _1173;
      }
      _1201 = ((int)((uint)(floor(((float)((uint)((uint)(((int)((uint)((uint)(_1194)) * (uint)(48271))) & 16777215)))) * 9.536147e-07f)))) & 15;
      _1221 = _bufferSizeAndInvSize.z;
      _1222 = _bufferSizeAndInvSize.w;
      _1225 = ((_1221 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1201)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_1001))))) + 0.5f)) + -1.0f;
      _1228 = 1.0f - ((_1222 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1201)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)((int)((int)((uint)((uint)(_590)) << 5)) | (int)(16)))))) + 0.5f));
      _1229 = max(1e-07f, _620);
      _1231 = _invViewProjRelative[0].x;
      _1232 = _invViewProjRelative[1].x;
      _1233 = _invViewProjRelative[2].x;
      _1234 = _invViewProjRelative[3].x;
      _1236 = _invViewProjRelative[0].y;
      _1237 = _invViewProjRelative[1].y;
      _1238 = _invViewProjRelative[2].y;
      _1239 = _invViewProjRelative[3].y;
      _1241 = _invViewProjRelative[0].z;
      _1242 = _invViewProjRelative[1].z;
      _1243 = _invViewProjRelative[2].z;
      _1244 = _invViewProjRelative[3].z;
      _1246 = _invViewProjRelative[0].w;
      _1247 = _invViewProjRelative[1].w;
      _1248 = _invViewProjRelative[2].w;
      _1249 = _invViewProjRelative[3].w;
      _1265 = mad(_1244, _1229, mad(_1239, _1228, (_1225 * _1234))) + _1249;
      _1269 = _bufferSizeAndInvSize.x;
      _1273 = (uint)((uint)((uint)((uint)((uint)(_1269)) >> 5)) * (uint)((uint)(_604))) + (uint)((uint)(_633));
      _1281 = (uint)((uint)((((int)((uint)((uint)((uint)(_1273)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1273)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1273)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_622));
      _1289 = (uint)((uint)((((int)((uint)((uint)((uint)(_1281)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1281)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1281)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1273));
      _1297 = (uint)((uint)((((int)((uint)((uint)((uint)(_1289)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1289)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1289)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1281));
      _1305 = (uint)((uint)((((int)((uint)((uint)((uint)(_1297)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1297)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1297)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1289));
      _1313 = (uint)((uint)((((int)((uint)((uint)((uint)(_1305)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1305)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1305)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1297));
      _1321 = (uint)((uint)((((int)((uint)((uint)((uint)(_1313)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1313)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1313)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1305));
      _1329 = (uint)((uint)((((int)((uint)((uint)((uint)(_1321)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1321)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1321)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1313));
      _1337 = (uint)((uint)((((int)((uint)((uint)((uint)(_1329)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1329)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1329)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1321));
      _1345 = (uint)((uint)((((int)((uint)((uint)((uint)(_1337)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1337)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1337)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1329));
      _1353 = (uint)((uint)((((int)((uint)((uint)((uint)(_1345)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1345)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1345)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1337));
      _1361 = (uint)((uint)((((int)((uint)((uint)((uint)(_1353)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1353)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1353)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1345));
      _1369 = (uint)((uint)((((int)((uint)((uint)((uint)(_1361)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1361)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1361)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1353));
      _1377 = (uint)((uint)((((int)((uint)((uint)((uint)(_1369)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1369)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1369)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1361));
      _1385 = (uint)((uint)((((int)((uint)((uint)((uint)(_1377)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1377)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1377)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1369));
      _1393 = (uint)((uint)((((int)((uint)((uint)((uint)(_1385)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1385)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1385)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1377));
      if ((_1385 & 16777215) == 0) {
        _1406 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1393)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1393)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1393)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1385))));
      } else {
        _1406 = _1385;
      }
      _1413 = ((int)((uint)(floor(((float)((uint)((uint)(((int)((uint)((uint)(_1406)) * (uint)(48271))) & 16777215)))) * 9.536147e-07f)))) & 15;
      _1433 = _bufferSizeAndInvSize.z;
      _1434 = _bufferSizeAndInvSize.w;
      _1437 = ((_1433 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(_1413)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)(_787))))) + 0.5f)) + -1.0f;
      _1440 = 1.0f - ((_1434 * 2.0f) * (((float)((uint)((uint)((uint)((uint)(_global_0[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(_1413)) * (uint)(2))))), 31u)])) << 1) + (uint)((uint)((int)((int)((uint)((uint)(_604)) << 5)) | (int)(16)))))) + 0.5f));
      _1441 = max(1e-07f, _621);
      _1443 = _invViewProjRelative[0].x;
      _1444 = _invViewProjRelative[1].x;
      _1445 = _invViewProjRelative[2].x;
      _1446 = _invViewProjRelative[3].x;
      _1448 = _invViewProjRelative[0].y;
      _1449 = _invViewProjRelative[1].y;
      _1450 = _invViewProjRelative[2].y;
      _1451 = _invViewProjRelative[3].y;
      _1453 = _invViewProjRelative[0].z;
      _1454 = _invViewProjRelative[1].z;
      _1455 = _invViewProjRelative[2].z;
      _1456 = _invViewProjRelative[3].z;
      _1458 = _invViewProjRelative[0].w;
      _1459 = _invViewProjRelative[1].w;
      _1460 = _invViewProjRelative[2].w;
      _1461 = _invViewProjRelative[3].w;
      _1477 = mad(_1456, _1441, mad(_1451, _1440, (_1437 * _1446))) + _1461;
      _1481 = _155 * _155;
      _1484 = (_1481 * 0.01f) + 0.25f;
      _1486 = _diffViewPosAccurate.x;
      _1487 = _diffViewPosAccurate.y;
      _1488 = _diffViewPosAccurate.z;
      _1492 = _1486 + (_150 - ((mad(_816, _804, mad(_811, _803, (_800 * _806))) + _821) / _840));
      _1493 = _1487 + (_151 - ((mad(_817, _804, mad(_812, _803, (_800 * _807))) + _822) / _840));
      _1494 = _1488 + (_152 - ((mad(_818, _804, mad(_813, _803, (_800 * _808))) + _823) / _840));
      _1501 = _1486 + (_150 - ((mad(_1029, _1017, mad(_1024, _1016, (_1013 * _1019))) + _1034) / _1053));
      _1502 = _1487 + (_151 - ((mad(_1030, _1017, mad(_1025, _1016, (_1013 * _1020))) + _1035) / _1053));
      _1503 = _1488 + (_152 - ((mad(_1031, _1017, mad(_1026, _1016, (_1013 * _1021))) + _1036) / _1053));
      _1510 = _1486 + (_150 - ((mad(_1241, _1229, mad(_1236, _1228, (_1225 * _1231))) + _1246) / _1265));
      _1511 = _1487 + (_151 - ((mad(_1242, _1229, mad(_1237, _1228, (_1225 * _1232))) + _1247) / _1265));
      _1512 = _1488 + (_152 - ((mad(_1243, _1229, mad(_1238, _1228, (_1225 * _1233))) + _1248) / _1265));
      _1519 = _1486 + (_150 - ((mad(_1453, _1441, mad(_1448, _1440, (_1437 * _1443))) + _1458) / _1477));
      _1520 = _1487 + (_151 - ((mad(_1454, _1441, mad(_1449, _1440, (_1437 * _1444))) + _1459) / _1477));
      _1521 = _1488 + (_152 - ((mad(_1455, _1441, mad(_1450, _1440, (_1437 * _1445))) + _1460) / _1477));
      _1529 = or(((int)_603 < (int)0), ((int)_603 >= (int)_561));
      _1530 = or(((int)_602 < (int)0), ((int)_602 >= (int)_562));
      _1535 = or(((int)_601 < (int)0), ((int)_601 >= (int)_561));
      _1548 = _155 * 0.05f;
      _1553 = max(0.0f, (select(or(_1530, _1529), 0.0f, dot(float3(_1492, _1493, _1494), float3(_1492, _1493, _1494))) - _1548));
      _1554 = max(0.0f, (select(or(_1535, _1530), 0.0f, dot(float3(_1501, _1502, _1503), float3(_1501, _1502, _1503))) - _1548));
      _1555 = max(0.0f, (select(or(or(((int)_590 < (int)0), ((int)_590 >= (int)_562)), _1535), 0.0f, dot(float3(_1510, _1511, _1512), float3(_1510, _1511, _1512))) - _1548));
      _1556 = max(0.0f, (select(or(_1529, or(((int)_604 < (int)0), ((int)_604 >= (int)_562))), 0.0f, dot(float3(_1519, _1520, _1521), float3(_1519, _1520, _1521))) - _1548));
      _1565 = min(0.0f, (-0.0f - (abs(dot(float3(_96, _97, _98), float3(_1492, _1493, _1494))) - _1548)));
      _1566 = min(0.0f, (-0.0f - (abs(dot(float3(_96, _97, _98), float3(_1501, _1502, _1503))) - _1548)));
      _1567 = min(0.0f, (-0.0f - (abs(dot(float3(_96, _97, _98), float3(_1510, _1511, _1512))) - _1548)));
      _1568 = min(0.0f, (-0.0f - (abs(dot(float3(_96, _97, _98), float3(_1519, _1520, _1521))) - _1548)));
      _1569 = _1565 * _1565;
      _1570 = _1566 * _1566;
      _1571 = _1567 * _1567;
      _1572 = _1568 * _1568;
      _1593 = 1.442695f / (_1481 + 1.0f);
      _1622 = min((select((_1553 > _1484), 0.0f, exp2(((max(0.0f, (_1553 - _1569)) * -5.0f) - (_1569 * 50.0f)) * _1593)) * ((float)((bool)(_618 > 4e-07f)))), _607);
      _1623 = min((select((_1554 > _1484), 0.0f, exp2(((max(0.0f, (_1554 - _1570)) * -5.0f) - (_1570 * 50.0f)) * _1593)) * ((float)((bool)(_619 > 4e-07f)))), _608);
      _1624 = min((select((_1555 > _1484), 0.0f, exp2(((max(0.0f, (_1555 - _1571)) * -5.0f) - (_1571 * 50.0f)) * _1593)) * ((float)((bool)(_620 > 4e-07f)))), _606);
      _1625 = min((select((_1556 > _1484), 0.0f, exp2(((max(0.0f, (_1556 - _1572)) * -5.0f) - (_1572 * 50.0f)) * _1593)) * ((float)((bool)(_621 > 4e-07f)))), _605);
      _1628 = 1.0f / max(1e-06f, dot(float4(_1622, _1623, _1624, _1625), float4(1.0f, 1.0f, 1.0f, 1.0f)));
      _1640 = (uint)((uint)((((int)((uint)((uint)((uint)(_175)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_175)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_175)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_165));
      _1648 = (uint)((uint)((((int)((uint)((uint)((uint)(_1640)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1640)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1640)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_175));
      _1656 = (uint)((uint)((((int)((uint)((uint)((uint)(_1648)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1648)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1648)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1640));
      _1664 = (uint)((uint)((((int)((uint)((uint)((uint)(_1656)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1656)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1656)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1648));
      _1672 = (uint)((uint)((((int)((uint)((uint)((uint)(_1664)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1664)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1664)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1656));
      _1680 = (uint)((uint)((((int)((uint)((uint)((uint)(_1672)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1672)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1672)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1664));
      _1688 = (uint)((uint)((((int)((uint)((uint)((uint)(_1680)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1680)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1680)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1672));
      _1696 = (uint)((uint)((((int)((uint)((uint)((uint)(_1688)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1688)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1688)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1680));
      _1704 = (uint)((uint)((((int)((uint)((uint)((uint)(_1696)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1696)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1696)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1688));
      _1712 = (uint)((uint)((((int)((uint)((uint)((uint)(_1704)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1704)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1704)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1696));
      _1720 = (uint)((uint)((((int)((uint)((uint)((uint)(_1712)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1712)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1712)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1704));
      _1728 = (uint)((uint)((((int)((uint)((uint)((uint)(_1720)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1720)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1720)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1712));
      _1736 = (uint)((uint)((((int)((uint)((uint)((uint)(_1728)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1728)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1728)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1720));
      _1744 = (uint)((uint)((((int)((uint)((uint)((uint)(_1736)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1736)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1736)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1728));
      _1752 = (uint)((uint)((((int)((uint)((uint)((uint)(_1744)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1744)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1744)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1736));
      if ((_1744 & 16777215) == 0) {
        _1765 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1752)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1752)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1752)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1744))));
      } else {
        _1765 = _1744;
      }
      _1772 = _terrainNormalParams.z;
      _1773 = ((((float)((uint)((uint)(((int)((uint)((uint)(_1765)) * (uint)(48271))) & 16777215)))) * 5.8516725e-09f) + -0.049087387f) * _1772;
      _1774 = sin(_1773);
      _1775 = cos(_1773);
      _1778 = (int)((int)((uint)((uint)(_603)) << 3)) | (int)(_27);
      _1779 = (uint)((uint)((uint)(_602)) << 3) + (uint)((uint)(_28));
      _1784 = (int)((int)((uint)((uint)(_601)) << 3)) | (int)(_27);
      _global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_27)) + (uint)((uint)((uint)(_28)) * (uint)(8))) * (uint)(4))))), 255u)] = ((__3__36__0__0__g_tiledRadianceCachePDFPrev.Load(int3(_1778, _1779, 0))).x);
      _global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_27)) + (uint)((uint)((uint)(_28)) * (uint)(8))) * (uint)(4))))), 255u)] = ((__3__36__0__0__g_tiledRadianceCachePDFPrev.Load(int3(_1784, _1779, 0))).x);
      _global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_27)) + (uint)((uint)((uint)(_28)) * (uint)(8))) * (uint)(4))))), 255u)] = ((__3__36__0__0__g_tiledRadianceCachePDFPrev.Load(int3(_1784, ((int)((uint)((uint)((uint)(_590)) << 3) + (uint)((uint)(_28)))), 0))).x);
      _global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_27)) + (uint)((uint)((uint)(_28)) * (uint)(8))) * (uint)(4))))), 255u)] = ((__3__36__0__0__g_tiledRadianceCachePDFPrev.Load(int3(_1778, ((int)((uint)((uint)((uint)(_604)) << 3) + (uint)((uint)(_28)))), 0))).x);
      _1801 = ((((float)((uint)((uint)(_27)))) + 0.5f) * 0.25f) + -1.0f;
      _1802 = ((((float)((uint)((uint)(_28)))) + 0.5f) * 0.25f) + -1.0f;
      _1806 = (1.0f - abs(_1801)) - abs(_1802);
      _1808 = saturate(-0.0f - _1806);  // [sem: expr_sat]
      _1809 = -0.0f - _1808;
      _1814 = select((_1801 >= 0.0f), _1809, _1808) + _1801;
      _1815 = select((_1802 >= 0.0f), _1809, _1808) + _1802;
      _1817 = rsqrt(dot(float3(_1814, _1806, _1815), float3(_1814, _1806, _1815)));  // [sem: invLength]
      _1818 = _1814 * _1817;
      _1819 = _1817 * _1806;
      _1820 = _1815 * _1817;
      _1823 = (_1818 * _1775) + (_1820 * _1774);
      _1826 = (_1820 * _1775) - (_1818 * _1774);
      _1828 = rsqrt(dot(float3(_1823, _1819, _1826), float3(_1823, _1819, _1826)));  // [sem: invLength]
      _global_2[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_27)) + (uint)((uint)((uint)(_28)) * (uint)(8))) * (uint)(3))))), 191u)] = (_1823 * _1828);
      _global_2[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_27)) + (uint)((uint)((uint)(_28)) * (uint)(8))) * (uint)(3))))), 191u)] = (_1828 * _1819);
      _global_2[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_27)) + (uint)((uint)((uint)(_28)) * (uint)(8))) * (uint)(3))))), 191u)] = (_1826 * _1828);
      GroupMemoryBarrierWithGroupSync();
      _1835 = _1628 * (((_1623 + _1622) + _1624) + _1625);
      _1836 = (_1835 > 1.0f);
      _1837 = select(_1836, _607, (_1628 * _1622));
      _1838 = select(_1836, _608, (_1628 * _1623));
      _1839 = select(_1836, _606, (_1628 * _1624));
      _1840 = select(_1836, _605, (_1628 * _1625));
      if (!(_1835 >= 0.03125f)) {
        __defer_509_2458 = true;
      } else {
        _1846 = (uint)((uint)(_175)) + (uint)((uint)((_166 * _67) + _99));
        _1854 = (uint)((uint)((((int)((uint)((uint)((uint)(_1846)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1846)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_1846)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_165));
        _1862 = (uint)((uint)((((int)((uint)((uint)((uint)(_1854)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1854)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_1854)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1846));
        _1870 = (uint)((uint)((((int)((uint)((uint)((uint)(_1862)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1862)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_1862)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1854));
        _1878 = (uint)((uint)((((int)((uint)((uint)((uint)(_1870)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1870)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_1870)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1862));
        _1886 = (uint)((uint)((((int)((uint)((uint)((uint)(_1878)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1878)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_1878)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1870));
        _1894 = (uint)((uint)((((int)((uint)((uint)((uint)(_1886)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1886)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_1886)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1878));
        _1902 = (uint)((uint)((((int)((uint)((uint)((uint)(_1894)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1894)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_1894)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1886));
        _1910 = (uint)((uint)((((int)((uint)((uint)((uint)(_1902)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1902)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_1902)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1894));
        _1918 = (uint)((uint)((((int)((uint)((uint)((uint)(_1910)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1910)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_1910)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1902));
        _1926 = (uint)((uint)((((int)((uint)((uint)((uint)(_1918)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1918)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_1918)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1910));
        _1934 = (uint)((uint)((((int)((uint)((uint)((uint)(_1926)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1926)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_1926)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1918));
        _1942 = (uint)((uint)((((int)((uint)((uint)((uint)(_1934)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1934)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_1934)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1926));
        _1950 = (uint)((uint)((((int)((uint)((uint)((uint)(_1942)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1942)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_1942)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1934));
        _1958 = (uint)((uint)((((int)((uint)((uint)((uint)(_1950)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1950)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_1950)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1942));
        _1966 = (uint)((uint)((((int)((uint)((uint)((uint)(_1958)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_1958)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_1958)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_1950));
        if ((_1958 & 16777215) == 0) {
          _1979 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_1966)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_1966)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_1966)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_1958))));
        } else {
          _1979 = _1958;
        }
        _1987 = 0.0f;
        _1988 = 0;
        while(true) {
          _2196 = (((((((dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(0) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(0) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(0) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(0) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1837, _1838, _1839, _1840)) + _1987) + dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(1) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(1) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(1) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(1) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1837, _1838, _1839, _1840))) + dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(2) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(2) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(2) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(2) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1837, _1838, _1839, _1840))) + dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(3) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(3) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(3) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(3) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1837, _1838, _1839, _1840))) + dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(4) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(4) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(4) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(4) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1837, _1838, _1839, _1840))) + dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(5) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(5) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(5) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(5) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1837, _1838, _1839, _1840))) + dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(6) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(6) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(6) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(6) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1837, _1838, _1839, _1840))) + dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)(7) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)(7) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)(7) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)(7) + (uint)((uint)((uint)(_1988)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1837, _1838, _1839, _1840));
          _2197 = (int)(_1988) + (int)(1);
          if (!(_2197 == 8)) {
            _1987 = _2196;
            _1988 = _2197;
            continue;
          }
          _2200 = 1.0f;
          _2201 = 0;
          _2202 = 0.0f;
          _2203 = 0;
          _2204 = 0;
          break;
          break;
        }
        while(true) {
          _2207 = 0;
          _2208 = _2202;
          int __loop_exit_2206 = -1;
          while(true) {
            _2233 = dot(float4((_global_1[min((uint)(((int)((uint)(0) + (uint)((uint)((uint)((uint)(_2207)) + (uint)((uint)((uint)(_2201)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(1) + (uint)((uint)((uint)((uint)(_2207)) + (uint)((uint)((uint)(_2201)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(2) + (uint)((uint)((uint)((uint)(_2207)) + (uint)((uint)((uint)(_2201)) * (uint)(8))) * (uint)(4))))), 255u)]), (_global_1[min((uint)(((int)((uint)(3) + (uint)((uint)((uint)((uint)(_2207)) + (uint)((uint)((uint)(_2201)) * (uint)(8))) * (uint)(4))))), 255u)])), float4(_1837, _1838, _1839, _1840));
            _2234 = _2233 + _2208;
            if (((((float)((uint)((uint)(((int)((uint)((uint)(_1979)) * (uint)(48271))) & 16777215)))) * 5.9604645e-08f) * _2196) < _2234) {
              __loop_exit_2206 = 0;
              break;
            } else {
              _2237 = (int)(_2207) + (int)(1);
              if ((uint)_2237 < (uint)8) {
                _2207 = _2237;
                _2208 = _2234;
                continue;
              } else {
                _2244 = true;
                _2245 = _2204;
                _2246 = _2203;
                _2247 = _2200;
              }
            }
            __loop_exit_2206 = 1;
            break;
            break;
          }
          if (__loop_exit_2206 == 0) {
            _2244 = false;
            _2245 = _2207;
            _2246 = _2201;
            _2247 = ((_2233 * 32.0f) / _2196);
          }
          _2248 = (int)(_2201) + (int)(1);
          if (and(((uint)_2248 < (uint)8), _2244)) {
            _2200 = _2247;
            _2201 = _2248;
            _2202 = _2234;
            _2203 = _2246;
            _2204 = _2245;
            continue;
          }
          break;
          break;
        }
        if (_2244) {
          __defer_509_2458 = true;
        } else {
          _2256 = (uint)(((float)((uint)((uint)(((int)((uint)((uint)(_1979)) * (uint)(-1964877855))) & 16777215)))) * 3.8141013e-06f);
          _2273 = _frameNumber.x;
          _2274 = (uint)((uint)(_2273)) + (uint)(-1);
          _2277 = ((frac((((float)((uint)((uint)(_2256)))) * 0.015625f) + _490) + ((float)((uint)((uint)(_2245))))) * 0.25f) + -1.0f;
          _2278 = (((((((float)((uint)((uint)(_2246)))) + 0.5f) * 0.125f) + -0.0625f) + (((float)((uint)((uint)(reversebits(_2256) ^ _480)))) * 2.910383e-11f)) * 2.0f) + -1.0f;
          _2282 = (1.0f - abs(_2277)) - abs(_2278);
          _2284 = saturate(-0.0f - _2282);  // [sem: expr_sat]
          _2285 = -0.0f - _2284;
          _2290 = select((_2277 >= 0.0f), _2285, _2284) + _2277;
          _2291 = select((_2278 >= 0.0f), _2285, _2284) + _2278;
          _2298 = (((int)((uint)((uint)((uint)(_2274)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2273)) + (uint)(-1640531528)))) ^ ((int)((uint)((uint)(_2274)) >> 5) + (int)(-939442524));
          _2306 = (uint)((uint)((((int)((uint)((uint)((uint)(_2298)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2298)) + (uint)(-1640531527)))) ^ ((int)((uint)((uint)((uint)((uint)(_2298)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2274));
          _2314 = (uint)((uint)((((int)((uint)((uint)((uint)(_2306)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2306)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)(_2306)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2298));
          _2322 = (uint)((uint)((((int)((uint)((uint)((uint)(_2314)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2314)) + (uint)(1013904242)))) ^ ((int)((uint)((uint)((uint)((uint)(_2314)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2306));
          _2330 = (uint)((uint)((((int)((uint)((uint)((uint)(_2322)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2322)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)(_2322)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2314));
          _2338 = (uint)((uint)((((int)((uint)((uint)((uint)(_2330)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2330)) + (uint)(-626627285)))) ^ ((int)((uint)((uint)((uint)((uint)(_2330)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2322));
          _2346 = (uint)((uint)((((int)((uint)((uint)((uint)(_2338)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2338)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)(_2338)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2330));
          _2354 = (uint)((uint)((((int)((uint)((uint)((uint)(_2346)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2346)) + (uint)(2027808484)))) ^ ((int)((uint)((uint)((uint)((uint)(_2346)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2338));
          _2362 = (uint)((uint)((((int)((uint)((uint)((uint)(_2354)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2354)) + (uint)(387276957)))) ^ ((int)((uint)((uint)(_2354)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2346));
          _2370 = (uint)((uint)((((int)((uint)((uint)((uint)(_2362)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2362)) + (uint)(387276957)))) ^ ((int)((uint)((uint)((uint)((uint)(_2362)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2354));
          _2378 = (uint)((uint)((((int)((uint)((uint)((uint)(_2370)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2370)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)(_2370)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2362));
          _2386 = (uint)((uint)((((int)((uint)((uint)((uint)(_2378)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2378)) + (uint)(-1253254570)))) ^ ((int)((uint)((uint)((uint)((uint)(_2378)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2370));
          _2394 = (uint)((uint)((((int)((uint)((uint)((uint)(_2386)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2386)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)(_2386)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2378));
          _2402 = (uint)((uint)((((int)((uint)((uint)((uint)(_2394)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2394)) + (uint)(1401181199)))) ^ ((int)((uint)((uint)((uint)((uint)(_2394)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2386));
          _2410 = (uint)((uint)((((int)((uint)((uint)((uint)(_2402)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2402)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)(_2402)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2394));
          _2418 = (uint)((uint)((((int)((uint)((uint)((uint)(_2410)) << 4) + (uint)(-1383041155))) ^ ((int)((uint)((uint)(_2410)) + (uint)(-239350328)))) ^ ((int)((uint)((uint)((uint)((uint)(_2410)) >> 5)) + (uint)(2123724318))))) + (uint)((uint)(_2402));
          if ((_2410 & 16777215) == 0) {
            _2431 = ((int)((uint)((uint)((((int)((uint)((uint)((uint)(_2418)) << 4) + (uint)(-1556008596))) ^ ((int)((uint)((uint)(_2418)) + (uint)(-1879881855)))) ^ ((int)((uint)((uint)(_2418)) >> 5) + (int)(-939442524)))) + (uint)((uint)(_2410))));
          } else {
            _2431 = _2410;
          }
          _2438 = _terrainNormalParams.z;
          _2439 = ((((float)((uint)((uint)(((int)((uint)((uint)(_2431)) * (uint)(48271))) & 16777215)))) * 5.8516725e-09f) + -0.049087387f) * _2438;
          _2440 = sin(_2439);
          _2441 = cos(_2439);
          _2443 = rsqrt(dot(float3(_2290, _2282, _2291), float3(_2290, _2282, _2291)));  // [sem: invLength]
          _2444 = _2443 * _2290;
          _2445 = _2443 * _2282;
          _2446 = _2443 * _2291;
          _2449 = (_2444 * _2441) + (_2446 * _2440);
          _2452 = (_2446 * _2441) - (_2444 * _2440);
          _2454 = rsqrt(dot(float3(_2449, _2445, _2452), float3(_2449, _2445, _2452)));  // [sem: invLength]
          if (_510) {
            __defer_509_2458 = true;
          } else {
            _2510 = (_2449 * _2454);
            _2511 = (_2454 * _2445);
            _2512 = (_2452 * _2454);
            _2513 = _2247;
          }
        }
      }
    } else {
      __defer_509_2458 = true;
    }
    if (__defer_509_2458) {
      _2460 = frac(_490 + (((float)((uint)((uint)(_485)))) * 0.015625f)) * 6.2831855f;
      if (and(_498, _510)) {
        _2465 = 1.0f - (_495 * 4.656613e-10f);
        _2472 = (_2465 * _2465);
        _2473 = 0.5f;
        _2474 = _2465;
      } else {
        _2469 = sqrt(_495 * 2.2118911e-10f);
        _2472 = (_2469 * _2469);
        _2473 = 1.0f;
        _2474 = _2469;
      }
      _2476 = sqrt(1.0f - _2472);
      _2477 = _2476 * sin(_2460);
      _2478 = _2476 * cos(_2460);
      _2480 = select((_98 >= 0.0f), 1.0f, -1.0f);
      _2483 = -0.0f - (1.0f / (_2480 + _98));
      _2484 = _97 * _2483;
      _2485 = _2484 * _96;
      _2486 = _2480 * _96;
      _2495 = mad(_2474, _96, mad(_2477, _2485, ((((_2486 * _96) * _2483) + 1.0f) * _2478)));
      _2499 = mad(_2474, _97, mad(_2477, (_2480 + (_2484 * _97)), ((_2478 * _2480) * _2485)));
      _2503 = mad(_2474, _98, mad(_2477, (-0.0f - _97), (-0.0f - (_2486 * _2478))));
      _2505 = rsqrt(dot(float3(_2495, _2499, _2503), float3(_2495, _2499, _2503)));  // [sem: invLength]
      _2510 = (_2505 * _2495);
      _2511 = (_2505 * _2499);
      _2512 = (_2505 * _2503);
      _2513 = _2473;
    }
    _2519 = (abs(_2511) + abs(_2510)) + abs(_2512);
    _2520 = _2510 / _2519;
    _2522 = _2512 / _2519;
    if (!((_2511 / _2519) >= 0.0f)) {
      _2536 = ((1.0f - abs(_2522)) * select((_2520 >= 0.0f), 1.0f, -1.0f));
      _2537 = ((1.0f - abs(_2520)) * select((_2522 >= 0.0f), 1.0f, -1.0f));
    } else {
      _2536 = _2520;
      _2537 = _2522;
    }
    _2550 = (float)((uint)((uint)(((int)((uint)((uint)(_165)) * (uint)(71))) & 31)));
    _2560 = _bufferSizeAndInvSize.x;
    _2561 = _bufferSizeAndInvSize.y;
    _2562 = _2560 * 0.5f;
    _2563 = _2561 * 0.5f;
    _2567 = ((_155 * 0.0001f) + 0.001f) + (frac(frac(dot(float2(((_2550 * 32.665f) + _99), ((_2550 * 11.815f) + _100)), float2(0.06711056f, 0.00583715f))) * 52.982918f) * 0.5f);
    _2569 = (_155 * 0.02f) + 0.2f;
    if ((_72 & 126) == 64) {
      _2582 = (((saturate(_155 * 0.1f) * 0.9375f) + 0.0625f) * _2567);
    } else {
      _2582 = _2567;
    }
    _2584 = _viewRelative[2].x;
    _2586 = _viewRelative[2].y;
    _2588 = _viewRelative[2].z;
    _2590 = _viewRelative[2].w;
    _2594 = mad(_2588, _152, mad(_2586, _151, (_2584 * _150))) + _2590;
    _2597 = mad(_2588, _2512, mad(_2586, _2511, (_2584 * _2510)));
    _2601 = _nearFarProj.x;
    _2605 = select((((_2597 * _2569) + _2594) < _2601), ((_2601 - _2594) / _2597), _2569);
    _2607 = _viewProjRelative[0].x;
    _2608 = _viewProjRelative[1].x;
    _2609 = _viewProjRelative[2].x;
    _2610 = _viewProjRelative[3].x;
    _2612 = _viewProjRelative[0].y;
    _2613 = _viewProjRelative[1].y;
    _2614 = _viewProjRelative[2].y;
    _2615 = _viewProjRelative[3].y;
    _2617 = _viewProjRelative[0].z;
    _2618 = _viewProjRelative[1].z;
    _2619 = _viewProjRelative[2].z;
    _2620 = _viewProjRelative[3].z;
    _2622 = _viewProjRelative[0].w;
    _2623 = _viewProjRelative[1].w;
    _2624 = _viewProjRelative[2].w;
    _2625 = _viewProjRelative[3].w;
    _2637 = mad(_2619, _152, mad(_2614, _151, (_2609 * _150))) + _2624;
    _2641 = mad(_2620, _152, mad(_2615, _151, (_2610 * _150))) + _2625;
    _2645 = (_2605 * _2510) + _150;
    _2646 = (_2605 * _2511) + _151;
    _2647 = (_2605 * _2512) + _152;
    _2663 = mad(_2620, _2647, mad(_2615, _2646, (_2610 * _2645))) + _2625;
    _2664 = (mad(_2617, _152, mad(_2612, _151, (_2607 * _150))) + _2622) / _2641;
    _2665 = (mad(_2618, _152, mad(_2613, _151, (_2608 * _150))) + _2623) / _2641;
    _2666 = _2637 / _2641;
    _2670 = ((mad(_2617, _2647, mad(_2612, _2646, (_2607 * _2645))) + _2622) / _2663) - _2664;
    _2671 = ((mad(_2618, _2647, mad(_2613, _2646, (_2608 * _2645))) + _2623) / _2663) - _2665;
    _2683 = max(0.0625f, (1.0f / min(1.0f, (max(((_2560 * 0.25f) * abs(_2670)), ((_2561 * 0.25f) * abs(_2671))) * 0.0625f))));
    _2684 = _2683 * (((mad(_2619, _2647, mad(_2614, _2646, (_2609 * _2645))) + _2624) / _2663) - _2666);
    _2690 = _proj[2].z;
    _2691 = _proj[3].z;
    _2701 = ((saturate(_155 * 0.01f) + 8.0f) * 0.0625f) * max(abs(_2684), (_2666 - ((mad(_2690, _155, 0.0f) + _2637) / (mad(_2691, _155, 0.0f) + _2641))));
    _2703 = (_2670 * 0.03125f) * _2683;
    _2705 = (_2671 * -0.03125f) * _2683;
    _2706 = _2684 * 0.0625f;
    _2713 = max(_2582, (1.0f / max((abs(_2703) * _2562), (abs(_2705) * _2563))));
    _2720 = 1.0f / _2560;
    _2722 = (((_2664 * 0.5f) + 0.5f) + (_2713 * _2703));
    _2723 = ((0.5f - (_2665 * 0.5f)) + (_2713 * _2705));
    _2724 = ((_2713 * _2706) + _2666);
    _2725 = _2582;
    _2726 = 0.0f;
    _2727 = 0;
    _2728 = 0.0f;
    _2729 = 0.0f;
    int __loop_exit_2721 = -1;
    while(true) {
      // [sem: _3__36__0__0__g_depthStencil_load]
      _2738 = __3__36__0__0__g_depthStencil.Load(int3(((int)(min(max(_2722, _2720), (1.0f - _2720)) * _2562)), ((int)(_2723 * _2563)), 0));
      _2740 = (uint)((uint)(_2738.x)) >> 24;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
      _2743 = ((float)((uint)((uint)(_2738.x & 16777215)))) * 5.960465e-08f;  // [sem: _3__36__0__0__g_depthStencil_load_derived]
      _2744 = _2740 & 127;
      _2746 = _nearFarProj.x;
      _2748 = _2746 / max(1e-07f, _2743);
      _2749 = _2724 - _2743;
      _2754 = (_2744 == 5);
      _2755 = select(_2754, 0.2f, min((((_2748 * _2748) * 0.001f) + 0.5f), _2605));
      _2758 = _2748 - (_2746 / max(1e-07f, _2724));
      bool __defer_2721_2868 = false;
      bool __defer_2721_2823 = false;
      bool __defer_2721_2805 = false;
      bool __defer_2721_2797 = false;
      bool __defer_2721_2794 = false;
      bool __defer_2721_2770 = false;
      if ((uint)_2744 > (uint)50) {
        if ((uint)_2744 < (uint)67) {
          _2795 = 0.2f;
          __defer_2721_2794 = true;
        } else {
          __defer_2721_2770 = true;
        }
      } else {
        if (_2744 == 19) {
          __defer_2721_2805 = true;
        } else {
          if (or((_2744 == 18), or((_2744 == 40), (_2744 == 20)))) {
            _2795 = _2755;
            __defer_2721_2794 = true;
          } else {
            __defer_2721_2770 = true;
          }
        }
      }
      if (__defer_2721_2770) {
        if (or(((_2740 & 126) == 66), or(_2754, or((_2744 == 107), or((_2744 == 26), or(((uint)((int)(_2744) + (int)(-27)) < (uint)2), or(((_2740 & 125) == 105), (_2744 == 106)))))))) {
          _2795 = _2755;
          __defer_2721_2794 = true;
        } else {
          if (_2744 == 7) {
            _2824 = _2755;
            __defer_2721_2823 = true;
          } else {
            _2798 = or((_2744 == 33), and((_2744 == 6), (_2748 < 16.0f)));
            _2799 = _2755;
            __defer_2721_2797 = true;
          }
        }
      }
      if (__defer_2721_2794) {
        if (_2744 == 20) {
          __defer_2721_2805 = true;
        } else {
          _2798 = true;
          _2799 = _2795;
          __defer_2721_2797 = true;
        }
      }
      if (__defer_2721_2797) {
        if (or((_2744 == 40), or((_2744 == 12), (_2744 == 107)))) {
          __defer_2721_2805 = true;
        } else {
          if (_2744 == 66) {
            if (_2758 < 0.0f) {
              _2820 = (_2758 > min(max((_2725 * -0.003f), -0.3f), -0.05f));
            } else {
              _2820 = false;
            }
            _2869 = _2726;
            _2870 = ((int)(uint)(_2820));
            __defer_2721_2868 = true;
          } else {
            if (_2798) {
              _2824 = _2799;
              __defer_2721_2823 = true;
            } else {
              if (!and(((uint)(_2740 & 24) > (uint)23), (_2744 != 29))) {
                bool __branch_chain_2837;
                if (!(abs(_2749 + _2701) < _2701)) {
                  _2846 = 0;
                  __branch_chain_2837 = true;
                } else {
                  _2843 = (_2758 > (-0.0f - _2799));
                  _2844 = (int)(uint)(_2843);
                  if (!_2843) {
                    _2846 = _2844;
                    __branch_chain_2837 = true;
                  } else {
                    _2864 = _2726;
                    _2865 = _2844;
                    __branch_chain_2837 = false;
                  }
                }
                if (__branch_chain_2837) {
                  if (and((_2726 == 0.0f), (_2749 < 0.0f))) {
                    _2864 = (-0.0f - _2758);
                    _2865 = _2846;
                  } else {
                    if (_2726 > 0.0f) {
                      _2856 = _2605 * 0.09375f;
                      if (or((_2726 < _2856), (_2749 > 0.0f))) {
                        _2864 = 0.0f;
                        _2865 = ((int)(uint)((int)((_2726 - _2856) < 0.0f)));
                      } else {
                        _2864 = _2726;
                        _2865 = _2846;
                      }
                    } else {
                      _2864 = _2726;
                      _2865 = _2846;
                    }
                  }
                }
                _2869 = _2864;
                _2870 = ((int)(uint)((int)(_2865 != 0)));
                __defer_2721_2868 = true;
              } else {
                _2935 = _2726;
                _2936 = _2728;  // [sem: expr_sat]
              }
            }
          }
        }
      }
      if (__defer_2721_2805) {
        _2869 = _2726;
        _2870 = ((int)(uint)((int)(and((_2758 < 0.0f), (_2758 > -0.05f)))));
        __defer_2721_2868 = true;
      }
      if (__defer_2721_2823) {
        _2869 = _2726;
        _2870 = ((int)(uint)((int)(and((_2758 > (-0.0f - _2824)), (abs(_2749 + _2701) < _2701)))));
        __defer_2721_2868 = true;
      }
      if (__defer_2721_2868) {
        if (!(_2870 == 0)) {
          if (!(_2744 == 16)) {
            if ((uint)_2744 > (uint)11) {
              if (!((uint)_2744 < (uint)16)) {
                if (!(_2744 == 17)) {
                  if (!or((_2744 == 18), or((_2744 == 107), ((uint)((int)(_2744) + (int)(-19)) < (uint)2)))) {
                    if (!(_2744 == 66)) {
                      if (!(_2744 == 40)) {
                        _2896 = 0.0f;
                        _2897 = 1.0f;
                      } else {
                        _2896 = 0.15f;
                        _2897 = 10.0f;
                      }
                    } else {
                      _2896 = 0.1f;
                      _2897 = 1000.0f;
                    }
                  } else {
                    _2896 = 0.15f;
                    _2897 = 10.0f;
                  }
                } else {
                  _2896 = 0.7f;
                  _2897 = 10.0f;
                }
              } else {
                _2896 = 0.9f;
                _2897 = 10.0f;
              }
            } else {
              if (!(_2744 == 11)) {
                _2896 = 0.0f;
                _2897 = 1.0f;
              } else {
                _2896 = 0.1f;
                _2897 = 10.0f;
              }
            }
          } else {
            _2896 = 0.5f;
            _2897 = 10.0f;
          }
          _2899 = _terrainNormalParams.z;
          if (!(_2899 > 0.0f)) {
            _2905 = saturate(_2896 * 8.0f);  // [sem: expr_sat]
          } else {
            _2905 = _2896;  // [sem: expr_sat]
          }
          if ((uint)_2744 > (uint)17) {
            if (or((_2744 == 40), or(((uint)_2744 < (uint)20), (_2744 == 107)))) {
              _2919 = max(0.01f, (1.0f / ((_2748 * 0.1f) + 1.0f)));
            } else {
              _2919 = 1.0f;
            }
          } else {
            _2919 = 1.0f;
          }
          _2935 = _2869;
          // [sem: expr_sat]
          _2936 = saturate((saturate(1.0f - exp2(log2(_2905) * max(_2919, (((_2605 * 0.125f) * _2897) / ((_2748 * 0.2f) + 1.0f))))) * (1.0f - _2728)) + _2728);
        } else {
          _2935 = _2869;
          _2936 = _2728;  // [sem: expr_sat]
        }
      }
      if (and((_2744 != 0), (_2936 > 0.95f))) {
        __loop_exit_2721 = 0;
        break;
      } else {
        _2950 = ((uint)_2727 < (uint)15);
        _2955 = select(_2950, (_2722 + _2703), _2722);
        _2956 = select(_2950, (_2723 + _2705), _2723);
        _2957 = select(_2950, (_2724 + _2706), _2724);
        _2958 = select(_2950, (_2725 + 1.0f), _2725);
        _2959 = select(_2950, _2743, _2729);
        _2960 = (int)(_2727) + (int)(1);
        if ((uint)_2960 < (uint)16) {
          _2722 = _2955;
          _2723 = _2956;
          _2724 = _2957;
          _2725 = _2958;
          _2726 = _2935;
          _2727 = _2960;
          _2728 = _2936;
          _2729 = _2959;
          continue;
        } else {
          _2972 = 0.0f;
          _2973 = 0.0f;
          _2974 = -1.0f;
          _2975 = 0.0f;
          _2976 = 0;
        }
      }
      __loop_exit_2721 = 1;
      break;
      break;
    }
    if (__loop_exit_2721 == 0) {
      if (!(_2727 == 0)) {
        _2963 = (saturate((_2729 - _2743) / (_2729 - _2724)) - min(_2725, 1.0f));
      } else {
        _2963 = 0.0f;
      }
      _2972 = ((_2963 * _2703) + _2722);
      _2973 = ((_2963 * _2705) + _2723);
      _2974 = ((_2963 * _2706) + _2724);
      _2975 = _2743;
      _2976 = _2740;
    }
    bool __branch_chain_2971;
    if (!(_2974 > 0.0f)) {
      _3034 = 0.0f;
      __branch_chain_2971 = true;
    } else {
      _2981 = (_2972 * 2.0f) + -1.0f;
      _2982 = 1.0f - (_2973 * 2.0f);
      _2984 = _invViewProjRelative[0].x;
      _2985 = _invViewProjRelative[1].x;
      _2986 = _invViewProjRelative[2].x;
      _2987 = _invViewProjRelative[3].x;
      _2989 = _invViewProjRelative[0].y;
      _2990 = _invViewProjRelative[1].y;
      _2991 = _invViewProjRelative[2].y;
      _2992 = _invViewProjRelative[3].y;
      _2994 = _invViewProjRelative[0].z;
      _2995 = _invViewProjRelative[1].z;
      _2996 = _invViewProjRelative[2].z;
      _2997 = _invViewProjRelative[3].z;
      _2999 = _invViewProjRelative[0].w;
      _3000 = _invViewProjRelative[1].w;
      _3001 = _invViewProjRelative[2].w;
      _3002 = _invViewProjRelative[3].w;
      _3018 = mad(_2997, _2974, mad(_2992, _2982, (_2987 * _2981))) + _3002;
      _3022 = ((mad(_2994, _2974, mad(_2989, _2982, (_2984 * _2981))) + _2999) / _3018) - _150;
      _3023 = ((mad(_2995, _2974, mad(_2990, _2982, (_2985 * _2981))) + _3000) / _3018) - _151;
      _3024 = ((mad(_2996, _2974, mad(_2991, _2982, (_2986 * _2981))) + _3001) / _3018) - _152;
      _3031 = max(1e-06f, sqrt(((_3023 * _3023) + (_3022 * _3022)) + (_3024 * _3024)));
      if (_3031 == 0.0f) {
        _3034 = _3031;
        __branch_chain_2971 = true;
      } else {
        _3510 = _3031;
        _3511 = 0.0f;
        _3512 = 0.0f;
        _3513 = 0.0f;
        _3514 = 0.0f;
        _3515 = 0.0f;
        _3516 = 0.0f;
        _3517 = 0.0f;
        __branch_chain_2971 = false;
      }
    }
    if (__branch_chain_2971) {
      if ((uint)_435 < (uint)4) {
        _3050 = 0;
        _3051 = 0.0f;
        _3052 = 0.0f;
        _3053 = 0.0f;
        _3054 = 0.0f;
        _3055 = 0.0f;
        _3056 = 0.0f;
        _3057 = 0.0f;
        while(true) {
          _3062 = 0;
          _3063 = _3051;
          _3064 = _3052;
          _3065 = _3053;
          _3066 = _3054;
          _3067 = _3055;
          _3068 = _3056;
          _3069 = _3057;
          while(true) {
            _3074 = 0;
            _3075 = _3063;
            _3076 = _3064;
            _3077 = _3065;
            _3078 = _3066;
            _3079 = _3067;
            _3080 = _3068;
            _3081 = _3069;
            while(true) {
              if ((uint)_435 < (uint)8) {
                _3094 = _435;
                int __loop_exit_3093 = -1;
                while(true) {
                  _3096 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_3094)) + (uint)(20)))];
                  _3097 = _3096.x;
                  _3098 = _3096.y;
                  _3099 = _3096.z;
                  _3100 = _3096.w;
                  _3114 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.x;
                  _3115 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.y;
                  _3116 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._wrappedViewPos.z;
                  _3133 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_3094)) + (uint)(36)))];
                  _3134 = _3133.x;
                  _3135 = _3133.y;
                  _3136 = _3133.z;
                  _3143 = (int)(floor((((((_442 + _150) - (_455 * _96)) + ((((float)((int)(_3074))) + -0.5f) * _375)) + _3114) * _3100) + _3134));
                  _3144 = (int)(floor((((((_448 + _151) - (_455 * _97)) + ((((float)((int)(_3062))) + -0.5f) * _375)) + _3115) * _3100) + _3135));
                  _3145 = (int)(floor((((((_454 + _152) - (_455 * _98)) + ((((float)((int)(_3050))) + -0.5f) * _375)) + _3116) * _3100) + _3136));
                  if (and(and(and(((int)_3143 >= (int)((int)(_3097 + -63.0f))), ((int)_3143 < (int)((int)(_3097 + 63.0f)))), and(((int)_3144 >= (int)((int)(_3098 + -31.0f))), ((int)_3144 < (int)((int)(_3098 + 31.0f))))), and(((int)_3145 >= (int)((int)(_3099 + -63.0f))), ((int)_3145 < (int)((int)(_3099 + 63.0f)))))) {
                    __loop_exit_3093 = 0;
                    break;
                  } else {
                    _3158 = (int)(_3094) + (int)(1);
                    if ((uint)_3158 < (uint)8) {
                      _3094 = _3158;
                      continue;
                    } else {
                      _3169 = -10000;
                      _3170 = -10000;
                      _3171 = -10000;
                      _3172 = -10000;
                    }
                  }
                  break;
                }
                if (__loop_exit_3093 == 0) {
                  _3169 = (((uint)((uint)(_3143)) >> 1) & 63);
                  _3170 = (((uint)((uint)(_3144)) >> 1) & 31);
                  _3171 = (((uint)((uint)(_3145)) >> 1) & 63);
                  _3172 = _3094;
                }
              } else {
                _3169 = -10000;
                _3170 = -10000;
                _3171 = -10000;
                _3172 = -10000;
              }
              if (!((uint)_3172 > (uint)7)) {
                _3179 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_view._voxelParams.x;
                _3180 = _3179 * ((float)((int)((int)((uint)(1) << (_3172 & 31)))));
                _3182 = __3__35__0__0__VoxelGlobalIlluminationConstantBuffer_raw[((uint)((uint)((uint)(_3172)) + (uint)(20)))];
                _3183 = _3182.x;
                _3184 = _3182.y;
                _3185 = _3182.z;
                _3214 = (((_3183 + -63.0f) + ((float)((int)(((int)((uint)((uint)((int)((int)(_3169) << 1) + (int)(64))) - (uint)((uint)((int)(_3183))))) & 127)))) * _3180);
                _3215 = (((_3184 + -31.0f) + ((float)((int)(((int)((uint)((uint)((int)((int)(_3170) << 1) + (int)(32))) - (uint)((uint)((int)(_3184))))) & 63)))) * _3180);
                _3216 = (((_3185 + -63.0f) + ((float)((int)(((int)((uint)((uint)((int)((int)(_3171) << 1) + (int)(64))) - (uint)((uint)((int)(_3185))))) & 127)))) * _3180);
              } else {
                _3214 = 0.0f;
                _3215 = 0.0f;
                _3216 = 0.0f;
              }
              _3218 = _viewPos.x;
              _3219 = _viewPos.y;
              _3220 = _viewPos.z;
              _3221 = _3214 - _3218;
              _3222 = _3215 - _3219;
              _3223 = _3216 - _3220;
              _3224 = _3221 - _150;
              _3225 = _3222 - _151;
              _3226 = _3223 - _152;
              _3228 = rsqrt(dot(float3(_3224, _3225, _3226), float3(_3224, _3225, _3226)));  // [sem: invLength]
              _3229 = _3224 * _3228;
              _3230 = _3225 * _3228;
              _3231 = _3226 * _3228;
              _3234 = (uint)((uint)((int)((int)((uint)((uint)(_3172)) * (uint)(66))) | (int)(1))) + (uint)((uint)(_3171));
              _3235 = -0.0f - _3229;
              _3236 = -0.0f - _3230;
              _3237 = -0.0f - _3231;
              _3242 = (abs(_3236) + abs(_3235)) + abs(_3237);
              _3243 = _3235 / _3242;
              _3245 = _3237 / _3242;
              if (!((_3236 / _3242) >= 0.0f)) {
                _3259 = ((1.0f - abs(_3245)) * select((_3243 >= 0.0f), 1.0f, -1.0f));
                _3260 = ((1.0f - abs(_3243)) * select((_3245 >= 0.0f), 1.0f, -1.0f));
              } else {
                _3259 = _3243;
                _3260 = _3245;
              }
              _3269 = (float)((int)(_3169));
              _3270 = (float)((int)(_3170));
              _3277 = (((float)((int)(_3234))) + 0.5f) * 0.003787879f;
              // [sem: _3__36__0__1__g_indirectCacheVisibilityVoxels_sampleLod]
              _3280 = __3__36__0__1__g_indirectCacheVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float3(((min(max(((_3259 * 0.5f) + 0.5f), 0.0625f), 0.9375f) + _3269) * 0.015625f), ((min(max(((_3260 * 0.5f) + 0.5f), 0.0625f), 0.9375f) + _3270) * 0.03125f), _3277), 0.0f);
              __3__38__0__1__g_indirectCacheUpdateMaskVoxelClipmapsUAV[int3(((int)(_3169) >> 1), ((int)(_3170) >> 1), ((int)((uint)((uint)((int)(_3171) >> 1)) + (uint)((uint)((uint)(_435)) << 5))))] = -1;
              if (!(_3280.x == 0.0f)) {
                if (!(dot(float3(_96, _97, _98), float3(_3229, _3230, _3231)) < 0.0f)) {
                  _3322 = sqrt(((_3224 * _3224) + (_3225 * _3225)) + (_3226 * _3226));
                  _3328 = _3322 * 0.25f;
                  _3332 = _150;
                  _3333 = _151;
                  _3334 = _152;
                  _3335 = 1.0f;
                  _3336 = 0;
                  int __loop_exit_3331 = -1;
                  while(true) {
                    _3340 = _3332 + (_3328 * _3229);
                    _3341 = _3333 + (_3328 * _3230);
                    _3342 = _3334 + (_3328 * _3231);
                    _3344 = _viewProjRelative[0].x;
                    _3345 = _viewProjRelative[1].x;
                    _3346 = _viewProjRelative[3].x;
                    _3348 = _viewProjRelative[0].y;
                    _3349 = _viewProjRelative[1].y;
                    _3350 = _viewProjRelative[3].y;
                    _3352 = _viewProjRelative[0].z;
                    _3353 = _viewProjRelative[1].z;
                    _3354 = _viewProjRelative[3].z;
                    _3356 = _viewProjRelative[0].w;
                    _3357 = _viewProjRelative[1].w;
                    _3358 = _viewProjRelative[3].w;
                    _3370 = mad(_3354, _3342, mad(_3350, _3341, (_3346 * _3340))) + _3358;
                    _3371 = (mad(_3352, _3342, mad(_3348, _3341, (_3344 * _3340))) + _3356) / _3370;
                    _3372 = (mad(_3353, _3342, mad(_3349, _3341, (_3345 * _3340))) + _3357) / _3370;
                    _3376 = _bufferSizeAndInvSize.x;
                    _3377 = _bufferSizeAndInvSize.y;
                    _3392 = _nearFarProj.x;
                    _3394 = _3392 / max(1e-07f, (((float)((uint)((uint)((((uint)(__3__36__0__0__g_depthStencil.Load(int3(((int)(_3376 * ((_3371 * 0.25f) + 0.25f))), ((int)((_3377 * 0.5f) * (0.5f - (_3372 * 0.5f)))), 0)))).x) & 16777215)))) * 5.960465e-08f));
                    bool __defer_3331_3416 = false;
                    bool __defer_3331_3405 = false;
                    if ((_3394 + 0.01f) < _3370) {
                      __defer_3331_3405 = true;
                    } else {
                      bool __branch_chain_3397;
                      if (!or(or((_3371 < -1.0f), (_3371 > 1.0f)), or((_3372 < -1.0f), (_3372 > 1.0f)))) {
                        _3417 = _3335;
                        __branch_chain_3397 = true;
                      } else {
                        if (!and(and(and((_3371 > -1.0f), (_3371 < 1.0f)), and((_3372 > -1.0f), (_3372 < 1.0f))), (_3394 > (_3370 - max(0.5f, (_155 * 0.2f)))))) {
                          _3417 = 0.0f;
                          __branch_chain_3397 = true;
                        } else {
                          __branch_chain_3397 = false;
                        }
                      }
                      if (__branch_chain_3397) {
                        __defer_3331_3416 = true;
                      } else {
                        _3426 = 0.0f;  // [sem: expr_sat]
                      }
                    }
                    if (__defer_3331_3405) {
                      if (and(and(and((_3371 > -1.0f), (_3371 < 1.0f)), and((_3372 > -1.0f), (_3372 < 1.0f))), (_3394 > (_3370 - max(0.5f, (_155 * 0.2f)))))) {
                        _3426 = 0.0f;  // [sem: expr_sat]
                      } else {
                        _3417 = 0.0f;
                        __defer_3331_3416 = true;
                      }
                    }
                    if (__defer_3331_3416) {
                      _3418 = (int)(_3336) + (int)(1);
                      if (((float)((uint)((uint)(_3418)))) < 4.0f) {
                        _3332 = _3340;
                        _3333 = _3341;
                        _3334 = _3342;
                        _3335 = _3417;
                        _3336 = _3418;
                        continue;
                      } else {
                        __loop_exit_3331 = 0;
                        break;
                      }
                    }
                    __loop_exit_3331 = 1;
                    break;
                    break;
                  }
                  if (__loop_exit_3331 == 0) {
                    if (_3417 > 0.0f) {
                      _3426 = 1.0f;  // [sem: expr_sat]
                    } else {
                      _3426 = saturate(((_3280.x + (_375 * 0.25f)) - _3322) / _375);  // [sem: expr_sat]
                    }
                  }
                  // [sem: expr_sat]
                  _3430 = saturate((((1.0f / ((abs((abs(_151 - _3222) / _375) + -0.5f) * 7.0f) + 1.0f)) * (1.0f / ((abs((abs(_150 - _3221) / _375) + -0.5f) * 7.0f) + 1.0f))) * (1.0f / ((abs((abs(_152 - _3223) / _375) + -0.5f) * 7.0f) + 1.0f))) * _3426);
                  if (!(_3430 == 0.0f)) {
                    if (!((((float4)(__3__36__0__1__g_indirectCacheChromaVoxelsTexturesLikeUav.Load(int4(_3169, _3170, _3234, 0)))).w) < 0.75f)) {
                      _3440 = (_3269 + min(max(((_2536 * 0.5f) + 0.5f), 0.0625f), 0.9375f)) * 0.015625f;
                      _3441 = (_3270 + min(max(((_2537 * 0.5f) + 0.5f), 0.0625f), 0.9375f)) * 0.03125f;
                      // [sem: _3__36__0__1__g_indirectCacheVisibilityVoxels_sampleLod]
                      _3444 = __3__36__0__1__g_indirectCacheVisibilityVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float3(_3440, _3441, _3277), 0.0f);
                      // [sem: _3__36__0__1__g_indirectCacheRadianceVoxels_sampleLod]
                      _3447 = __3__36__0__1__g_indirectCacheRadianceVoxelsTexturesLikeUav.SampleLevel(__0__4__0__0__g_staticBilinearBlackBorder, float3(_3440, _3441, _3277), 0.0f);
                      if (!(_3444.x < 1e-05f)) {
                        _3453 = _3444.x * _2510;
                        _3454 = _3444.x * _2511;
                        _3455 = _3444.x * _2512;
                        _3456 = _3453 + _3221;
                        _3457 = _3454 + _3222;
                        _3458 = _3455 + _3223;
                        _3459 = _3456 - _150;
                        _3460 = _3457 - _151;
                        _3461 = _3458 - _152;
                        _3463 = rsqrt(dot(float3(_3459, _3460, _3461), float3(_3459, _3460, _3461)));  // [sem: invLength]
                        _3464 = _3463 * _3459;
                        _3465 = _3463 * _3460;
                        _3466 = _3463 * _3461;
                        _3472 = rsqrt(dot(float3(_3453, _3454, _3455), float3(_3453, _3454, _3455)));  // [sem: invLength]
                        _3480 = saturate((dot(float3(_3464, _3465, _3466), float3((_3472 * _3453), (_3472 * _3454), (_3472 * _3455))) * 0.5f) + 0.5f) * _3430;
                        if (!((((dot(float3(_3447.x, _3447.y, _3447.z), float3(0.212671f, 0.71516f, 0.072169f)) * 0.31830987f) * max(0.1f, saturate(dot(float3(_96, _97, _98), float3(_3464, _3465, _3466))))) * _3480) == 0.0f)) {
                          _3500 = (_3480 + _3075);
                          _3501 = ((_3480 * _3456) + _3076);
                          _3502 = ((_3480 * _3457) + _3077);
                          _3503 = ((_3480 * _3458) + _3078);
                          _3504 = ((_3480 * _3447.x) + _3079);
                          _3505 = ((_3480 * _3447.y) + _3080);
                          _3506 = ((_3480 * _3447.z) + _3081);
                        } else {
                          _3500 = _3075;
                          _3501 = _3076;
                          _3502 = _3077;
                          _3503 = _3078;
                          _3504 = _3079;
                          _3505 = _3080;
                          _3506 = _3081;
                        }
                      } else {
                        _3500 = _3075;
                        _3501 = _3076;
                        _3502 = _3077;
                        _3503 = _3078;
                        _3504 = _3079;
                        _3505 = _3080;
                        _3506 = _3081;
                      }
                    } else {
                      _3500 = _3075;
                      _3501 = _3076;
                      _3502 = _3077;
                      _3503 = _3078;
                      _3504 = _3079;
                      _3505 = _3080;
                      _3506 = _3081;
                    }
                  } else {
                    _3500 = _3075;
                    _3501 = _3076;
                    _3502 = _3077;
                    _3503 = _3078;
                    _3504 = _3079;
                    _3505 = _3080;
                    _3506 = _3081;
                  }
                } else {
                  _3500 = _3075;
                  _3501 = _3076;
                  _3502 = _3077;
                  _3503 = _3078;
                  _3504 = _3079;
                  _3505 = _3080;
                  _3506 = _3081;
                }
              } else {
                _3500 = _3075;
                _3501 = _3076;
                _3502 = _3077;
                _3503 = _3078;
                _3504 = _3079;
                _3505 = _3080;
                _3506 = _3081;
              }
              _3507 = (int)(_3074) + (int)(1);
              if (!(_3507 == 2)) {
                _3074 = _3507;
                _3075 = _3500;
                _3076 = _3501;
                _3077 = _3502;
                _3078 = _3503;
                _3079 = _3504;
                _3080 = _3505;
                _3081 = _3506;
                continue;
              }
              break;
              break;
            }
            _3071 = (int)(_3062) + (int)(1);
            if (!(_3071 == 2)) {
              _3062 = _3071;
              _3063 = _3500;
              _3064 = _3501;
              _3065 = _3502;
              _3066 = _3503;
              _3067 = _3504;
              _3068 = _3505;
              _3069 = _3506;
              continue;
            }
            break;
            break;
          }
          _3059 = (int)(_3050) + (int)(1);
          if (!(_3059 == 2)) {
            _3050 = _3059;
            _3051 = _3500;
            _3052 = _3501;
            _3053 = _3502;
            _3054 = _3503;
            _3055 = _3504;
            _3056 = _3505;
            _3057 = _3506;
            continue;
          }
          break;
          break;
        }
        _3039 = 1.0f / max(0.001f, _3500);
        _3044 = _renderParams.z;
        _3045 = _3044 * _3039;
        _3510 = _3034;
        _3511 = (_3045 * _3504);
        _3512 = (_3045 * _3505);
        _3513 = (_3045 * _3506);
        _3514 = _3500;
        _3515 = (_3039 * _3501);
        _3516 = (_3039 * _3502);
        _3517 = (_3039 * _3503);
      } else {
        _3510 = _3034;
        _3511 = 0.0f;
        _3512 = 0.0f;
        _3513 = 0.0f;
        _3514 = 0.0f;
        _3515 = 0.0f;
        _3516 = 0.0f;
        _3517 = 0.0f;
      }
    }
    if (and((_3510 <= 0.0f), (_3514 > 0.0f))) {
      _3522 = _3515 - _150;
      _3523 = _3516 - _151;
      _3524 = _3517 - _152;
      _3526 = rsqrt(dot(float3(_3522, _3523, _3524), float3(_3522, _3523, _3524)));  // [sem: invLength]
      _3538 = (_3526 * _3522);
      _3539 = (_3526 * _3523);
      _3540 = (_3526 * _3524);
      _3541 = max(0.001f, sqrt(((_3523 * _3523) + (_3522 * _3522)) + (_3524 * _3524)));
    } else {
      _3538 = _2510;
      _3539 = _2511;
      _3540 = _2512;
      _3541 = _3510;
    }
    [branch]
    if (_3510 > 0.0f) {
      bool __branch_chain_3543;
      if (!((uint)_2976 > (uint)50)) {
        _3549 = 0;
        __branch_chain_3543 = true;
      } else {
        _3546 = ((uint)_2976 < (uint)68);
        _3547 = (int)(uint)(_3546);
        if (!_3546) {
          _3549 = _3547;
          __branch_chain_3543 = true;
        } else {
          _3624 = _3547;
          __branch_chain_3543 = false;
        }
      }
      if (__branch_chain_3543) {
        if (!((_2976 & 128) == 0)) {
          _3553 = _2972 / _2975;
          _3554 = _2973 / _2975;
          _3555 = _2974 / _2975;
          _3558 = (_3553 * 0.5f) + 0.5f;
          _3559 = 0.5f - (_3554 * 0.5f);
          if (and(and((_3558 >= 0.0f), (_3558 <= 1.0f)), and((_3559 >= 0.0f), (_3559 <= 1.0f)))) {
            _3569 = _bufferSizeAndInvSize.x;
            _3570 = _bufferSizeAndInvSize.y;
            // [sem: _3__36__0__0__g_velocity_load]
            _3578 = __3__36__0__0__g_velocity.Load(int3(((int)((uint)((_3569 * _3558) + 0.5f))), ((int)((uint)((_3570 * _3559) + 0.5f))), 0));
            _3584 = _projToPrevProj[0].x;
            _3585 = _projToPrevProj[1].x;
            _3586 = _projToPrevProj[3].x;
            _3588 = _projToPrevProj[0].y;
            _3589 = _projToPrevProj[1].y;
            _3590 = _projToPrevProj[3].y;
            _3592 = _projToPrevProj[0].z;
            _3593 = _projToPrevProj[1].z;
            _3594 = _projToPrevProj[3].z;
            _3596 = _projToPrevProj[0].w;
            _3597 = _projToPrevProj[1].w;
            _3598 = _projToPrevProj[3].w;
            _3610 = mad(_3594, _3555, mad(_3590, _3554, (_3586 * _3553))) + _3598;
            _3615 = (_3578.x * 2.0f) - (((mad(_3592, _3555, mad(_3588, _3554, (_3584 * _3553))) + _3596) / _3610) - _3553);
            _3616 = (_3578.y * 2.0f) - (((mad(_3593, _3555, mad(_3589, _3554, (_3585 * _3553))) + _3597) / _3610) - _3554);
            _3624 = ((int)(uint)((int)(sqrt((_3616 * _3616) + (_3615 * _3615)) > 0.01f)));
          } else {
            _3624 = _3549;
          }
        } else {
          _3624 = _3549;
        }
      }
      _3630 = 0.0f;
      _3631 = 0.0f;
      _3632 = 0.0f;
      _3633 = max(0.001f, select((_2976 == 10), -0.0f, (-0.0f - _3510)));
      _3634 = _3624;
    } else {
      _3630 = _3511;
      _3631 = _3512;
      _3632 = _3513;
      _3633 = _3541;
      _3634 = 0;
    }
    _3636 = _exposure4.x;
    _3640 = abs(_3633);
    __3__38__0__1__g_diffuseResultUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4((half)(half(_3636 * _3630)), (half)(half(_3636 * _3631)), (half)(half(_3636 * _3632)), (half)(half(select((_3634 != 0), (-0.0f - _3640), _3640))));
    __3__38__0__1__g_raytracingHitResultUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = float4(_3538, _3539, _3540, _3633);
    __3__38__0__1__g_raytracingDiffuseRayInversePDFUAV[int2((int)(SV_DispatchThreadID.x), (int)(SV_DispatchThreadID.y))] = (1.0f / max(0.01f, select(_498, _2513, 1.0f)));
  }
}
